/* xrep2, default version since 2026-12-12 (owner: "make xrep2d the default xrep2"); this file was xrep2d.c. The previous
   xrep2 is kept as xrep2_orig.c; xrep2c.c (re-estimate without the identity rule) and xrep2b.c (rejected) are kept for the record.
   xrep2d (2026-12-12, from xrep2c): a call that exists only because of the period re-estimate (xrep2's own check at
   the chain period fails) is kept only if ident >= -I (default 0.80; read off the hedgehog new-only calls, then checked on
   jerboa, mouse T2T and human CHM13: over the four genomes kept 68 new rows, 69 % TRF-confirmed; dropped 214, 15 %).
   xrep2c (2026-12-12, from xrep2): for periods >= 400 the period is re-estimated (wide shift search, median best shift)
   before the unchanged narrow self-check; below 400 the output is identical to xrep2.
   xrep2: exact repeated k-mer masker + tandem-array finder, multithreaded, low memory.  (v1 = xrep.c, kept)

   Output (stdout), one row per interval, BED-like, 0-based half-open, coordinates inside each record:
     name  start  end  kind  count  period  ident  frac
   kind tandem : count = units in the array (length / period, one decimal); period = unit length; ident = mean best
                 identity of its 32-bp windows to the sequence one period away; frac = share of windows >= 50 %.
   kind disp   : count = genome-wide copies of the most frequent k-mer in the interval; period 0; ident, frac '.'.
   The union of all rows is the repeat mask; tandem rows alone are a tandem-array (satellite/microsatellite) list.
   Rows do not overlap. Use cut -f1-3 for a plain BED.

   Design choices (why, in order of the data flow)
   1. Input. FASTA is read once into one byte buffer without newlines (bytes = sequence length, about 2.7 GB for a
      mammal). Records keep name, offset, length; positions are 64-bit. -b reads any file as one record of bytes.
   2. Work units. Every record is cut into fixed chunks of -c positions (default 1 Mb). Threads take chunks from a
      shared counter; results are stored per chunk and stitched in chunk order, so the output does not depend on the
      number of threads or on which thread did what. Nothing crosses a record boundary: k-mers, runs, tandem state
      and chains all live inside one record.
   3. Counting without a slot per window (v1 used 16 B per window: 70 GB on a 2.7 Gb genome). The k-mer space is split
      into P parts by the top bits of a 64-bit bijective mix of the 2-bit k-mer. Round j scans the genome and inserts
      only k-mers of part j into a lock-free open-addressing table (12 B per slot, sized windows/P x 1.25). After the
      round, k-mers with count >= -t move into a small final table for part j and the round table is reused. Counts are
      exact (the mix is invertible for k <= 32, so a key is the k-mer itself), and the final tables hold only
      repeated k-mers. Cost: P scans of the genome instead of one; scanning is cheap compared with table inserts.
      P is the smallest power of two that keeps one round table under -M GB (default 4).
   4. Interval building (kind disp) is v1's rule: a window is repeated if its genome count >= -t; repeated windows
      whose starts are <= previous window end + -g are merged. Runs are built per chunk and stitched with the same
      rule, so the mask equals a single sequential scan (and v1 at the same -k -t -g).
   5. Tandem arrays need a local test that does not depend on the global k: monomers of real satellites differ by
      5-20 %, so 32-mers rarely recur inside one array. Each chunk is scanned with a short forward-strand seed
      (-s, default 12, direct table of 4^s last positions, warm-up of -d + s bases before the chunk). Forward-only
      means an inverted copy nearby gives no hit, so it is not called tandem. Every seed whose previous occurrence is
      within -d bases gives a hit (position i, distance d).
   6. Chains. A hit joins the chain of the same distance (tolerance d/50) if it lies < 2(d+s) after that chain's last
      hit (one substitution kills ~d+s seeds, so a stricter rule cut microsatellites into pieces). A chain with >= 3
      hits spanning >= -u units ([first hit - d, last hit + s) / d) is a tandem candidate: two same-strand copies with
      a spacer span < 2 units and are dropped.
   7. Arrays and period. Candidate chains whose spans overlap or are < 2s apart form one array. Hits of a diverged
      array fall at p, 2p, 3p (the nearest intact copy), so each candidate distance q is scored by the hit weight at
      distances near a multiple of q; the period is the largest q within 10 % of the best score (q = 1..3 divide
      everything), refined to the distance with most direct hits within tolerance of it.
      Then the array is checked against itself (unit_match below): ends trimmed, and kept only if >= -F (0.6) of
      its 32-bp windows are >= 50 % identical to the sequence one period away. This removes series of dispersed
      copies at near-equal spacing, which chains can bridge. units = length / period. Filters: --pmin --pmax -u -m.
   8. disp rows = repeated-k-mer intervals minus tandem arrays, so rows do not overlap.
   Limits: exact seeds only (diverged interspersed copies need t, k tuning or a real aligner); periods > -d are not
   seen as tandem; no consensus or alignment of units; nested periods (HOR) are reported as one period. */
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <pthread.h>
#include <sys/resource.h>
#include <sys/time.h>
#include <math.h>
typedef uint64_t u64; typedef uint32_t u32;

/* ---------- options ---------- */
static int K=32, T=2, NTH=1, DNA=1, CANON=1, TANDEM=1, TONLY=0, S=12, PBITS=-1;
static long GAP=0, DMAX=2000, MINLEN=0, PMIN=1, PMAX=0, CHUNK=1<<20;
static double UMIN=2.0, MEMGB=4.0, MINFR=0.6, REIDENT=0.80;  /* xrep2d: REIDENT, option -I */
static const u32 MINHITS=3;   /* a tandem chain needs >= 3 seed hits */
static const char *NAME="seq";

static void die(const char*m){fprintf(stderr,"xrep2: %s\n",m);exit(1);}
static double now(void){struct timeval t;gettimeofday(&t,NULL);return t.tv_sec+t.tv_usec*1e-6;}
static u64 mix(u64 x){x^=x>>33;x*=0xff51afd7ed558ccdULL;x^=x>>33;x*=0xc4ceb9fe1a85ec53ULL;x^=x>>33;return x;} /* bijective, mix(0)=0 */
static unsigned char code[256];

/* ---------- input ---------- */
typedef struct {char*name; u64 off,len;} rec_t;
static unsigned char*buf; static u64 blen; static rec_t*recs; static int nrec;
static void load(const char*fn){
  FILE*f=fopen(fn,"rb"); if(!f){perror(fn);exit(1);}
  fseek(f,0,SEEK_END); u64 n=(u64)ftello(f); fseek(f,0,SEEK_SET);
  buf=malloc(n+1); if(!buf) die("out of memory for input");
  if(!DNA){ if(fread(buf,1,n,f)!=n) die("read"); fclose(f); blen=n;
    recs=malloc(sizeof(rec_t)); recs[0].name=(char*)NAME; recs[0].off=0; recs[0].len=n; nrec=1; return; }
  int cap=16; recs=malloc(cap*sizeof(rec_t)); nrec=0; blen=0;
  enum{SEQ,HEAD,SKIPLINE} st=SEQ; char nm[4096]; int nl=0;
  static unsigned char rb[1<<22]; size_t got;
  while((got=fread(rb,1,sizeof rb,f))>0){
    for(size_t i=0;i<got;i++){ unsigned char c=rb[i];
      if(st==HEAD){ if(c=='\n'||c=='\r'||c==' '||c=='\t'){ nm[nl]=0;
          if(nrec==cap){cap*=2;recs=realloc(recs,cap*sizeof(rec_t));}
          recs[nrec].name=strdup(nm); recs[nrec].off=blen; recs[nrec].len=0; nrec++;
          st=(c=='\n')?SEQ:SKIPLINE; } else if(nl<4095) nm[nl++]=c; continue; }
      if(st==SKIPLINE){ if(c=='\n') st=SEQ; continue; }
      if(c=='>'){ st=HEAD; nl=0; continue; }
      if(c=='\n'||c=='\r') continue;
      if(nrec==0){ recs[0].name=(char*)NAME; recs[0].off=0; recs[0].len=0; nrec=1; }
      buf[blen++]=c; recs[nrec-1].len++;
    }
  }
  if(st==HEAD){ nm[nl]=0; if(nrec==cap){cap*=2;recs=realloc(recs,cap*sizeof(rec_t));}
    recs[nrec].name=strdup(nm); recs[nrec].off=blen; recs[nrec].len=0; nrec++; }
  fclose(f);
}

/* ---------- chunks ---------- */
typedef struct {int r; u64 a,b;} chunk_t;          /* window/seed start positions [a,b) inside record r */
static chunk_t*chunks; static int nchunk;
static void make_chunks(void){
  int cap=1024; chunks=malloc(cap*sizeof(chunk_t)); nchunk=0;
  for(int r=0;r<nrec;r++) for(u64 a=0;a<recs[r].len;a+=(u64)CHUNK){
    if(nchunk==cap){cap*=2;chunks=realloc(chunks,cap*sizeof(chunk_t));}
    u64 b=a+(u64)CHUNK; if(b>recs[r].len)b=recs[r].len; chunks[nchunk++]=(chunk_t){r,a,b}; }
}
static int next_chunk; /* shared work counter */
static void run_threads(void*(*fn)(void*)){
  next_chunk=0; pthread_t th[256]; for(int t=0;t<NTH;t++) pthread_create(&th[t],NULL,fn,NULL);
  for(int t=0;t<NTH;t++) pthread_join(th[t],NULL);
}
static int grab(void){ return __atomic_fetch_add(&next_chunk,1,__ATOMIC_RELAXED); }

/* k-mer hashes of windows starting in [a,b) of chunk c; calls fn(arg,pos,h). DNA: canonical 2-bit k-mer, mixed;
   windows containing non-ACGT are skipped. Bytes: polynomial rolling hash, mixed (value depends only on content). */
#define FOR_KMERS(c, BODY) do{ \
  const unsigned char*s_=buf+recs[(c)->r].off; u64 L_=recs[(c)->r].len, a_=(c)->a, b_=(c)->b; \
  u64 e_=b_+(u64)K-1; if(e_>L_) e_=L_; \
  if(DNA){ u64 fw=0,rc=0,m_=(K==32)?~0ULL:((1ULL<<(2*K))-1); int v_=0; \
    for(u64 i_=a_;i_<e_;i_++){ int cc=code[s_[i_]]; if(cc>3){v_=0;fw=rc=0;continue;} \
      fw=((fw<<2)|(u64)cc)&m_; rc=(rc>>2)|((u64)(3-cc)<<(2*(K-1))); \
      if(++v_>=K){ u64 pos=i_+1-(u64)K; u64 h=mix(CANON&&rc<fw?rc:fw); BODY } } \
  } else { u64 B_=0x100000001b3ULL,hh=0,Bk=1; for(int j_=0;j_<K;j_++)Bk*=B_; \
    for(u64 i_=a_;i_<e_;i_++){ hh=hh*B_+s_[i_]+1; if(i_>=a_+(u64)K) hh-=Bk*(u64)(s_[i_-K]+1); \
      if(i_+1>=a_+(u64)K){ u64 pos=i_+1-(u64)K; u64 h=mix(hh); BODY } } } \
}while(0)

/* ---------- stage A: partitioned exact counting ---------- */
typedef struct {u64*key; u32*cnt; u64 mask;} tab_t;
static tab_t rt; static tab_t*ft; static u32 zero_cnt; static int cur_part;
static inline int part_of(u64 h){ return PBITS?(int)(h>>(64-PBITS)):0; }
static void tab_alloc(tab_t*t,u64 slots){ t->mask=slots-1; t->key=calloc(slots,8); t->cnt=calloc(slots,4);
  if(!t->key||!t->cnt) die("table allocation failed (lower -M or check RAM)"); }
static inline u64 tab_slot(tab_t*t,u64 h){ /* lock-free find-or-insert */
  u64 s=h&t->mask,n=0;
  for(;;){ u64 k=__atomic_load_n(&t->key[s],__ATOMIC_RELAXED);
    if(k==h) return s;
    if(k==0){ u64 ex=0; if(__atomic_compare_exchange_n(&t->key[s],&ex,h,0,__ATOMIC_RELAXED,__ATOMIC_RELAXED)||ex==h) return s; }
    s=(s+1)&t->mask; if(++n>t->mask) die("count table full: raise -M or parts -P"); }
}
static void*w_count(void*arg){ (void)arg; int c;
  while((c=grab())<nchunk){ chunk_t*ch=&chunks[c];
    FOR_KMERS(ch,{ (void)pos; if(part_of(h)==cur_part){
      if(!h) __atomic_fetch_add(&zero_cnt,1,__ATOMIC_RELAXED);
      else __atomic_fetch_add(&rt.cnt[tab_slot(&rt,h)],1,__ATOMIC_RELAXED); } }); }
  return NULL; }
/* move count>=T entries of the round table into ft[cur_part] (threads split the slot range) */
static u64 mv_lo_step; static int mv_next;
static void*w_move(void*arg){ (void)arg; tab_t*f=&ft[cur_part]; int c;
  while((c=__atomic_fetch_add(&mv_next,1,__ATOMIC_RELAXED))<NTH*8){
    u64 lo=(u64)c*mv_lo_step, hi=lo+mv_lo_step; if(hi>rt.mask+1) hi=rt.mask+1;
    for(u64 s=lo;s<hi;s++) if(rt.key[s]&&rt.cnt[s]>=(u32)T){ u64 d=tab_slot(f,rt.key[s]); f->cnt[d]=rt.cnt[s]; } }
  return NULL; }
static inline u32 lookup(u64 h){
  if(!h) return zero_cnt; tab_t*t=&ft[part_of(h)]; u64 s=h&t->mask;
  for(;;){ u64 k=t->key[s]; if(k==h) return t->cnt[s]; if(!k) return 0; s=(s+1)&t->mask; } }

/* ---------- per-chunk results ---------- */
typedef struct {u64 s,e; u32 c;} run_t;                    /* repeated-k-mer run */
typedef struct {u64 i0,i1; u32 d,nh;} chain_t;               /* tandem chain: hits i0..i1 at distance d */
typedef struct {run_t*runs; long nr,cr; chain_t*ch; long nc,cc;} cres_t;
static cres_t*cres;
static void push_run(cres_t*r,run_t x){ if(r->nr==r->cr){r->cr=r->cr?r->cr*2:64;r->runs=realloc(r->runs,r->cr*sizeof(run_t));} r->runs[r->nr++]=x; }
static void push_chain(cres_t*r,chain_t x){ if(r->nc==r->cc){r->cc=r->cc?r->cc*2:64;r->ch=realloc(r->ch,r->cc*sizeof(chain_t));} r->ch[r->nc++]=x; }
static inline long tolf(long d){ return d/50; }
static inline double units_of(const chain_t*c){ return (double)(c->i1+(u64)S-(c->i0-c->d))/c->d; }

/* stage B + C worker */
static void*w_mark(void*arg){ (void)arg;
  u64 nseed=1ULL<<(2*S); u32*last=TANDEM?malloc(nseed*4):NULL;
  u64*bi0=calloc(DMAX+1,8),*bi1=calloc(DMAX+1,8); u32*bnh=calloc(DMAX+1,4);
  if(TANDEM&&!last) die("seed table allocation failed");
  int c;
  while((c=grab())<nchunk){ chunk_t*ch=&chunks[c]; cres_t*res=&cres[c];
    if(!TONLY){ int open=0; run_t cur={0,0,0};
      FOR_KMERS(ch,{ u32 n=lookup(h); if(n>=(u32)T){
        if(open&&pos<=cur.e+(u64)GAP){ cur.e=pos+K; if(n>cur.c)cur.c=n; }
        else { if(open) push_run(res,cur); open=1; cur.s=pos; cur.e=pos+K; cur.c=n; } } });
      if(open) push_run(res,cur); }
    if(TANDEM){
      const unsigned char*s=buf+recs[ch->r].off; u64 L=recs[ch->r].len, a=ch->a, b=ch->b;
      u64 W=(u64)DMAX+S, base=a>W?a-W:0, e=b+(u64)S-1; if(e>L)e=L;
      memset(last,0,nseed*4); memset(bnh,0,(DMAX+1)*4);
      u64 fw=0,m=nseed-1; int v=0;
#define EMIT(dd) do{ chain_t x={bi0[dd],bi1[dd],(u32)(dd),bnh[dd]}; \
        if((units_of(&x)>=UMIN&&x.nh>=MINHITS) || x.i0<a+2*((u64)DMAX+S) || x.i1+2*((u64)DMAX+S)>b) push_chain(res,x); }while(0)
      for(u64 i=base;i<e;i++){ int cc=code[s[i]]; if(cc>3){v=0;fw=0;continue;}
        fw=((fw<<2)|(u64)cc)&m; if(++v<S) continue;
        u64 st=i+1-(u64)S; u32 prev=last[fw]; last[fw]=(u32)(st-base+1);
        if(st<a||!prev) continue;
        u64 d=st-(prev-1+base); if(d>(u64)DMAX) continue;
        long tl=tolf((long)d); int done=0;
        for(long t=0;t<=tl&&!done;t++) for(int sg=0;sg<(t?2:1)&&!done;sg++){
          long dd=sg?(long)d-t:(long)d+t; if(dd<1||dd>DMAX) continue;
          if(bnh[dd]&&st-bi1[dd]<2*((u64)dd+S)){ bi1[dd]=st; bnh[dd]++; done=1; } }
        if(!done){ if(bnh[d]) EMIT(d); bi0[d]=bi1[d]=st; bnh[d]=1; }
      }
      for(long d=1;d<=DMAX;d++) if(bnh[d]) EMIT(d);
#undef EMIT
    }
  }
  free(last); free(bi0); free(bi1); free(bnh); return NULL; }

/* ---------- per-record assembly ---------- */
typedef struct {u64 s,e; double units; u32 p; double id,fr;} arr_t;
/* Check a candidate array against the sequence itself: cut [gs,ge) into 32-bp windows; a window matches if it is
   >= 50 % identical to the sequence one period back or forward (best shift within p +- min(tol+3,10), for indels).
   Ends are trimmed to the first and last pair of matching windows; fr = fraction of matching windows in between,
   id = their mean best identity. A same-strand series of dispersed copies with spacers (chains bridge the spacers)
   fails here: spacer windows match nothing one period away. Returns 0 if no window matches. */
#define WIN 32
static int cmp_long(const void*x,const void*y){ long a=*(const long*)x,b=*(const long*)y; return (a>b)-(a<b); }
/* xrep2c: for p >= 400 the chain period can be off by more than the 10-bp check range (a real 853-bp array was called
   842 and lost). Pass 1 searches p +- (tolf(p)+3) per window only to re-estimate the period (median best shift of the
   windows >= 50 % identical); pass 2 is the unchanged narrow check around that period. A wide range in the check itself
   (xrep2b) let random windows pass by chance (hedgehog: +3.4 Mb of p >= 400 rows, 8 % inside TRF). */
static u32 refine_period(const unsigned char*s,u64 L,u64 gs,u64 ge,u32 p){
  u64 len=ge-gs; int w=len<WIN?(int)len:WIN; long nw=(long)(len/w); long t=tolf(p)+3; long nb=0;
  long*bs=malloc((nw?nw:1)*sizeof(long));
  for(long k=0;k<nw;k++){ u64 x=gs+(u64)k*w; int best=0; long bsh=p;
    for(long dl=-t;dl<=t;dl++){ long sh=(long)p+dl; if(sh<1||x+sh+w>L) continue; u64 y=x+sh;
      int m=0; for(int j=0;j<w;j++){ int a=code[s[x+j]]; m+=(a<4&&a==code[s[y+j]]); } if(m>best){ best=m; bsh=sh; } }
    if(best*2>=w) bs[nb++]=bsh; }
  u32 r=p; if(nb>=3){ qsort(bs,nb,sizeof(long),cmp_long); r=(u32)bs[nb/2]; }
  free(bs); return r; }
static int unit_match(const unsigned char*s,u64 L,u64*gs,u64*ge,u32 p,double*id,double*fr){
  u64 len=*ge-*gs; int w=len<WIN?(int)len:WIN; long nw=(long)(len/w); long t=tolf(p)+3; if(t>10) t=10;
  long f=-1,l=-1,npass=0; double sum=0; double*sc=malloc(nw*sizeof(double));
  for(long k=0;k<nw;k++){ u64 x=*gs+(u64)k*w; int best=0;
    for(int dir=0;dir<2;dir++) for(long dl=-t;dl<=t;dl++){ long sh=(long)p+dl; if(sh<1) continue;
      u64 y; if(dir==0){ if(x<(u64)sh) continue; y=x-sh; } else { if(x+sh+w>L) continue; y=x+sh; }
      int m=0; for(int j=0;j<w;j++){ int a=code[s[x+j]]; m+=(a<4&&a==code[s[y+j]]); } if(m>best) best=m; }
    sc[k]=(double)best/w; }
  /* ends: first/last window that passes together with its inner neighbour (a lone random pass is ~3 %) */
  for(long k=0;k<nw;k++) if(sc[k]>=0.5&&(nw==1||(k+1<nw&&sc[k+1]>=0.5))){ f=k; break; }
  for(long k=nw-1;k>=0;k--) if(sc[k]>=0.5&&(nw==1||(k>0&&sc[k-1]>=0.5))){ l=k; break; }
  if(f<0||l<f){ free(sc); return 0; }
  for(long k=f;k<=l;k++){ if(sc[k]>=0.5) npass++; sum+=sc[k]; }
  *id=sum/(l-f+1); *fr=(double)npass/(l-f+1);
  u64 ns=*gs+(u64)f*w, ne=(l==nw-1)?*ge:*gs+(u64)(l+1)*w; *gs=ns; *ge=ne; free(sc); return 1; }
static int cmp_chain_d(const void*x,const void*y){ const chain_t*a=x,*b=y;
  if(a->d!=b->d) return a->d<b->d?-1:1; if(a->i0!=b->i0) return a->i0<b->i0?-1:1; return (a->i1>b->i1)-(a->i1<b->i1); }
static int cmp_chain_s(const void*x,const void*y){ const chain_t*a=x,*b=y; u64 sa=a->i0-a->d, sb=b->i0-b->d;
  if(sa!=sb) return sa<sb?-1:1; if(a->d!=b->d) return a->d<b->d?-1:1; return (a->i1>b->i1)-(a->i1<b->i1); }
typedef struct {u32 d; double w;} dw_t;
static int cmp_dw(const void*x,const void*y){ const dw_t*a=x,*b=y; return (a->d>b->d)-(a->d<b->d); }

static u32 pick_period(chain_t*g,long n){
  /* hits of a diverged array fall at p, 2p, 3p ... (nearest intact copy), so score each candidate q by the weight of
     all distances near a multiple of q; q=1..3 score everything, so take the LARGEST q within 10 % of the best score */
  dw_t*v=malloc(n*sizeof(dw_t)); long m=0;
  for(long i=0;i<n;i++){ v[m].d=g[i].d; v[m].w=g[i].nh; m++; }
  qsort(v,m,sizeof(dw_t),cmp_dw); long u=0;
  for(long i=0;i<m;i++){ if(u&&v[u-1].d==v[i].d) v[u-1].w+=v[i].w; else v[u++]=v[i]; }
  double*sc=malloc(u*sizeof(double)), best=0;
  for(long i=0;i<u;i++){ double q=v[i].d, w=0;
    for(long j=0;j<u;j++){ double d=v[j].d; long mm=(long)(d/q+0.5); if(mm<1) continue;
      double tl=tolf(v[j].d)+2.0*sqrt((double)mm); if(tl>q/3) tl=q/3;
      if(fabs(d-mm*q)<=tl) w+=v[j].w; }
    sc[i]=w; if(w>best) best=w; }
  long qi=0; for(long i=0;i<u;i++) if(sc[i]>=0.9*best) qi=i;          /* largest near-best q */
  long bi=qi; for(long i=qi;i>=0&&(long)v[qi].d-(long)v[i].d<=tolf(v[qi].d)+2;i--)  /* its tolerance cluster: */
    if(sc[i]>=0.9*best&&v[i].w>v[bi].w) bi=i;                           /* take the distance with most direct hits */
  u32 p=v[bi].d;
  free(v); free(sc); return p;
}

static void assemble(int r){
  const char*nm=recs[r].name; const unsigned char*sq=buf+recs[r].off;
  /* gather this record's chunks */
  int c0=0; while(c0<nchunk&&chunks[c0].r!=r) c0++; int c1=c0; while(c1<nchunk&&chunks[c1].r==r) c1++;
  /* runs, stitched */
  run_t*runs=NULL; long nr=0,cr=0;
  if(!TONLY) for(int c=c0;c<c1;c++) for(long i=0;i<cres[c].nr;i++){ run_t x=cres[c].runs[i];
    if(nr&&x.s<=runs[nr-1].e+(u64)GAP){ if(x.e>runs[nr-1].e) runs[nr-1].e=x.e; if(x.c>runs[nr-1].c) runs[nr-1].c=x.c; }
    else { if(nr==cr){cr=cr?cr*2:1024;runs=realloc(runs,cr*sizeof(run_t));} runs[nr++]=x; } }
  /* chains: stitch same-distance chains whose spans overlap (only happens across chunk borders), keep units>=u */
  arr_t*arr=NULL; long na=0,ca=0;
  if(TANDEM){ long n=0; for(int c=c0;c<c1;c++) n+=cres[c].nc;
    chain_t*v=malloc((n?n:1)*sizeof(chain_t)); long k=0;
    for(int c=c0;c<c1;c++){ memcpy(v+k,cres[c].ch,cres[c].nc*sizeof(chain_t)); k+=cres[c].nc; }
    qsort(v,n,sizeof(chain_t),cmp_chain_d); long u=0;
    for(long i=0;i<n;i++){ if(u&&v[u-1].d==v[i].d&&v[i].i0-v[u-1].i1<2*((u64)v[i].d+S)){
        if(v[i].i1>v[u-1].i1) v[u-1].i1=v[i].i1; v[u-1].nh+=v[i].nh; } else v[u++]=v[i]; }
    long q=0; for(long i=0;i<u;i++) if(units_of(&v[i])>=UMIN&&v[i].nh>=MINHITS) v[q++]=v[i];
    qsort(v,q,sizeof(chain_t),cmp_chain_s);
    for(long i=0;i<q;){ u64 gs=v[i].i0-v[i].d, ge=v[i].i1+S; long j=i+1;
      while(j<q&&v[j].i0-v[j].d<ge+2*(u64)S){ /* small gap allowed: indels split short-period chains */ if(v[j].i1+S>ge) ge=v[j].i1+S; j++; }
      u32 p=pick_period(v+i,j-i); double id=0,fr=0;
      /* xrep2d: a call that passes only after the period re-estimate (the xrep2 check at the chain period fails) must have
         ident >= REIDENT (0.80). Calls that xrep2 already makes keep xrep2c's refined period and are not filtered. */
      int reonly=0;
      if(p>=400){ u64 g0=gs, e0=ge; double i0=0,f0=0;
        int old_ok=(p<=(u32)PMAX && unit_match(sq,recs[r].len,&g0,&e0,p,&i0,&f0) && (double)(e0-g0)/p>=UMIN && f0>=MINFR && (long)(e0-g0)>=MINLEN);
        u32 pr=refine_period(sq,recs[r].len,gs,ge,p); if(!old_ok) reonly=1; p=pr; }
      if(p>=(u32)PMIN&&p<=(u32)PMAX&&unit_match(sq,recs[r].len,&gs,&ge,p,&id,&fr)){ double un=(double)(ge-gs)/p;
        if(un>=UMIN&&fr>=MINFR&&(long)(ge-gs)>=MINLEN&&(!reonly||id>=REIDENT)){
          if(na==ca){ca=ca?ca*2:1024;arr=realloc(arr,ca*sizeof(arr_t));} arr[na++]=(arr_t){gs,ge,un,p,id,fr}; } }
      i=j; }
    free(v); }
  /* disp pieces = runs minus tandem arrays (both sorted; arrays are disjoint) */
  run_t*pc=NULL; long np=0,cp=0, aj=0;
#define PIECE(S_,E_,C_) do{ if((long)((E_)-(S_))>=MINLEN&&(E_)>(S_)){ if(np==cp){cp=cp?cp*2:1024;pc=realloc(pc,cp*sizeof(run_t));} pc[np++]=(run_t){S_,E_,C_}; } }while(0)
  for(long i=0;i<nr;i++){ u64 s=runs[i].s, e=runs[i].e;
    while(aj<na&&arr[aj].e<=s) aj++;
    for(long j=aj;j<na&&arr[j].s<e;j++){ if(arr[j].s>s) PIECE(s,arr[j].s,runs[i].c); if(arr[j].e>s) s=arr[j].e; }
    if(s<e) PIECE(s,e,runs[i].c); }
#undef PIECE
  /* print in start order */
  long pi=0, ai=0;
  while(pi<np||ai<na){
    if(ai<na&&(pi>=np||arr[ai].s<=pc[pi].s)){ printf("%s\t%lu\t%lu\ttandem\t%.1f\t%u\t%.2f\t%.2f\n",nm,(unsigned long)arr[ai].s,(unsigned long)arr[ai].e,arr[ai].units,arr[ai].p,arr[ai].id,arr[ai].fr); ai++; }
    else { printf("%s\t%lu\t%lu\tdisp\t%u\t0\t.\t.\n",nm,(unsigned long)pc[pi].s,(unsigned long)pc[pi].e,pc[pi].c); pi++; } }
  free(runs); free(arr); free(pc);
  for(int c=c0;c<c1;c++){ free(cres[c].runs); free(cres[c].ch); }
}

static void usage(void){ fprintf(stderr,
  "usage: xrep2 [options] file > mask.bed\n"
  "  -k K       k-mer length for the copy count, <=32 (32)      -t N   min genome copies for a repeated k-mer (2)\n"
  "  -g G       merge repeated windows within G bases (0)      -m L   min row length (0)\n"
  "  -s S       tandem seed length 6..14 (12)                  -d D   max tandem period / seed distance (2000)\n"
  "  -u U       min units for a tandem array (2.0)             --pmin P, --pmax P   period range (1..D)\n"
  "  -F F       min share of array windows matching one period away (0.6)\n"
  "  -I I       min identity for a period >= 400 call that passes only after the period re-estimate (0.80)\n"
  "  --tandem-only   only tandem rows (no counting pass)        --no-tandem   only the k-mer mask (kind disp)\n"
  "  -p N       threads (1)      -M GB  RAM per counting round (4)      -P N  force 2^N parts\n"
  "  -c N       chunk size in bases (1048576); output depends on -c, never on -p\n"
  "  -b         any bytes (no FASTA, no tandem)    -C  no canonical k-mers    -n NAME  record name for -b\n"
  "  -a mask.bed -f BYTE   bytes mode: write file with masked ranges replaced by BYTE (1)\n"); exit(1); }

int main(int argc,char**argv){
  const char*apply=NULL; int fill=1; int i;
  for(i=1;i<argc&&argv[i][0]=='-';i++){
    if(!strcmp(argv[i],"--tandem-only")){TONLY=1;continue;} if(!strcmp(argv[i],"--no-tandem")){TANDEM=0;continue;}
    if(!strcmp(argv[i],"--pmin")&&i+1<argc){PMIN=atol(argv[++i]);continue;}
    if(!strcmp(argv[i],"--pmax")&&i+1<argc){PMAX=atol(argv[++i]);continue;}
    char o=argv[i][1]; if(o=='b'){DNA=0;continue;} if(o=='C'){CANON=0;continue;}
    const char*v=argv[i][2]?argv[i]+2:(i+1<argc?argv[++i]:"");
    switch(o){case 'k':K=atoi(v);break;case 't':T=atoi(v);break;case 'g':GAP=atol(v);break;case 'd':DMAX=atol(v);break;
      case 's':S=atoi(v);break;case 'u':UMIN=atof(v);break;case 'F':MINFR=atof(v);break;case 'm':MINLEN=atol(v);break;case 'p':NTH=atoi(v);break;
      case 'M':MEMGB=atof(v);break;case 'I':REIDENT=atof(v);break;case 'P':PBITS=atoi(v);break;case 'c':CHUNK=atol(v);break;
      case 'n':NAME=v;break;case 'a':apply=v;break;case 'f':fill=atoi(v);break;default:usage();}
  }
  if(i>=argc) usage();
  if(K<1||K>32||S<6||S>14||NTH<1||NTH>256||DMAX<1||CHUNK<1000) die("parameter out of range");
  if(!DNA){ TANDEM=0; TONLY=0; } if(TONLY) TANDEM=1; if(!PMAX||PMAX>DMAX) PMAX=DMAX;
  memset(code,4,256); code['A']=code['a']=0;code['C']=code['c']=1;code['G']=code['g']=2;code['T']=code['t']=3;
  if(apply){ DNA=0; load(argv[i]); FILE*b=fopen(apply,"r"); if(!b){perror(apply);return 1;}
    char nm[1024],kd[64],line[4096]; unsigned long s,e;
    while(fgets(line,sizeof line,b)) if(sscanf(line,"%1023s %lu %lu %63s",nm,&s,&e,kd)>=3)
      for(u64 j=s;j<e&&j<blen;j++) if(buf[j]!='\n') buf[j]=(unsigned char)fill;
    fwrite(buf,1,blen,stdout); return 0; }
  double t0=now(); load(argv[i]); make_chunks(); double t1=now();
  fprintf(stderr,"xrep2: %d records, %lu bases, %d chunks, %d threads, load %.1f s\n",nrec,(unsigned long)blen,nchunk,NTH,t1-t0);
  if(!TONLY){
    u64 nw=0; for(int r=0;r<nrec;r++) if(recs[r].len>=(u64)K) nw+=recs[r].len-K+1;
    u64 need=nw+nw/4+16;
    if(PBITS<0){ PBITS=0; for(;;){ u64 sl=1; while(sl<(need>>PBITS)+16) sl<<=1; if((double)sl*12<=MEMGB*1073741824.0||PBITS>=12) break; PBITS++; } }
    int P=1<<PBITS; u64 sl=1; while(sl<(need>>PBITS)+16) sl<<=1;
    tab_alloc(&rt,sl); ft=calloc(P,sizeof(tab_t)); u64 kept=0;
    for(cur_part=0;cur_part<P;cur_part++){
      if(cur_part){ memset(rt.key,0,sl*8); memset(rt.cnt,0,sl*4); }
      run_threads(w_count);
      u64 R=0; for(u64 s=0;s<sl;s++) if(rt.key[s]&&rt.cnt[s]>=(u32)T) R++;
      u64 fs=16; while(fs<R+R/2+16) fs<<=1; tab_alloc(&ft[cur_part],fs); kept+=R;
      mv_lo_step=(sl+(u64)NTH*8-1)/((u64)NTH*8); mv_next=0;
      { pthread_t th[256]; for(int t=0;t<NTH;t++) pthread_create(&th[t],NULL,w_move,NULL); for(int t=0;t<NTH;t++) pthread_join(th[t],NULL); }
    }
    free(rt.key); free(rt.cnt);
    fprintf(stderr,"xrep2: counting k=%d in %d part(s), round table %.2f GB, %lu k-mers with >= %d copies, %.1f s\n",
      K,P,sl*12/1073741824.0,(unsigned long)(kept+(zero_cnt>=(u32)T)),T,now()-t1);
  }
  double t2=now(); cres=calloc(nchunk,sizeof(cres_t)); run_threads(w_mark); double t3=now();
  for(int r=0;r<nrec;r++) assemble(r);
  struct rusage ru; getrusage(RUSAGE_SELF,&ru);
  fprintf(stderr,"xrep2: mark+tandem %.1f s, assemble+print %.1f s, total %.1f s, peak RSS %.2f GB\n",
    t3-t2,now()-t3,now()-t0,ru.ru_maxrss/1048576.0);
  return 0;
}
