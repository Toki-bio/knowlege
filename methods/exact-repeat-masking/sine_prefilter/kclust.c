/* kclust.c - exact query-word hits chained along the query diagonal into candidate copies (2026-12-13; owner "yes, run the
   per-copy cluster test"; ChatGPT review: cluster on g - q, keep single-hit clusters, report recall / clusters / bases).
   usage: kclust K query.fa genome.fa BAND > clusters.bed
   A hit = genome position g whose k-mer equals the k-mer at query position q of consensus Q (forward: copy on + strand,
   diagonal d = g - q) or its reverse complement (copy on - strand, d = g + q). Hits of one (Q, strand) are taken in genome order
   and joined to a chain when |d - d_last| <= BAND and g - g_last <= length of Q. Each chain is projected onto the whole
   consensus: + strand [min(g - q), max(g - q) + len); - strand [min(d) - len + K... ) (see code). No flanks are added here.
   Output (0-based half-open): record start end query strand nhits first_g last_g
   Build: gcc -O2 -o kclust kclust.c */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef uint64_t u64;
static int K; static u64 MASK; static int code[256];
static u64 rcw(u64 f){ u64 r=0; for(int i=0;i<K;i++){ r=(r<<2)|(3-(f&3)); f>>=2; } return r; }
static void die(const char*m){ fprintf(stderr,"kclust: %s\n",m); exit(1); }
static u64 h64(u64 x){ x^=x>>33; x*=0xff51afd7ed558ccdULL; x^=x>>33; x*=0xc4ceb9fe1a85ec53ULL; x^=x>>33; return x; }
/* word table: canonical k-mer -> list of occurrences (query id, query pos, 1 if the query's forward k-mer is the canonical one) */
typedef struct { int q, pos, fw; } occ_t;
typedef struct { u64 key; int first, n; } slot_t;
static slot_t*tab; static u64 tsz; static occ_t*occ; static int nocc, cocc;
static slot_t*find(u64 c,int add){ u64 i=h64(c)&(tsz-1); while(tab[i].n || tab[i].key){ if(tab[i].key==c+1) return &tab[i]; i=(i+1)&(tsz-1);} if(!add) return NULL; tab[i].key=c+1; return &tab[i]; }
static char*name; static char*seq; static long slen,scap; static int peek=-2;
static int next_rec(FILE*f){ int c=(peek==-2)?fgetc(f):peek; while(c!=EOF&&c!='>') c=fgetc(f); if(c==EOF) return 0;
  char b[4096]; long n=0; while((c=fgetc(f))!=EOF&&c!='\n'&&c!=' '&&c!='\t'){ if(n<4095) b[n++]=c; } b[n]=0; while(c!=EOF&&c!='\n') c=fgetc(f);
  free(name); name=strdup(b); slen=0;
  while((c=fgetc(f))!=EOF&&c!='>'){ if(c=='\n'||c=='\r') continue; if(slen==scap){ scap=scap?scap*2:1<<20; seq=realloc(seq,scap); if(!seq) die("oom"); } seq[slen++]=c; }
  peek=c; return 1; }
typedef struct { int q, st; long d, g; int qp; } hit_t;
static int cmph(const void*a,const void*b){ const hit_t*x=a,*y=b; if(x->q!=y->q) return x->q-y->q; if(x->st!=y->st) return x->st-y->st; return (x->g>y->g)-(x->g<y->g); }
int main(int argc,char**argv){
  if(argc!=5) die("usage: kclust K query.fa genome.fa BAND > clusters.bed");
  K=atoi(argv[1]); if(K<4||K>32) die("K 4..32"); MASK=(K==32)?~0ULL:((1ULL<<(2*K))-1); long BAND=atol(argv[4]);
  for(int i=0;i<256;i++) code[i]=4; code['A']=code['a']=0; code['C']=code['c']=1; code['G']=code['g']=2; code['T']=code['t']=3;
  /* queries: two passes over the words (count, then fill) via a simple list */
  FILE*qf=fopen(argv[2],"r"); if(!qf) die("query"); char**qn=NULL; int*ql=NULL; int nq=0;
  typedef struct { u64 c; int q,pos,fw; } tmp_t; tmp_t*tw=NULL; int ntw=0, ctw=0;
  while(next_rec(qf)){ qn=realloc(qn,(nq+1)*sizeof(char*)); ql=realloc(ql,(nq+1)*sizeof(int)); qn[nq]=strdup(name); ql[nq]=(int)slen;
    u64 f=0; int l=0; for(long i=0;i<slen;i++){ int c=code[(unsigned char)seq[i]]; if(c>3){l=0;f=0;continue;} f=((f<<2)|c)&MASK; if(++l>=K){ u64 r=rcw(f);
      if(ntw==ctw){ ctw=ctw?ctw*2:4096; tw=realloc(tw,ctw*sizeof(tmp_t)); } tw[ntw].c=f<r?f:r; tw[ntw].q=nq; tw[ntw].pos=(int)(i-K+1); tw[ntw].fw=(f<=r); ntw++; } }
    nq++; }
  fclose(qf); peek=-2;
  tsz=1; while(tsz<4*(u64)ntw+16) tsz<<=1; tab=calloc(tsz,sizeof(slot_t));
  for(int i=0;i<ntw;i++){ slot_t*s=find(tw[i].c,1); s->n++; }
  /* assign ranges */
  int acc=0; for(u64 i=0;i<tsz;i++) if(tab[i].key){ tab[i].first=acc; acc+=tab[i].n; tab[i].n=0; }
  occ=malloc((acc+1)*sizeof(occ_t)); nocc=acc;
  for(int i=0;i<ntw;i++){ slot_t*s=find(tw[i].c,0); occ_t*o=&occ[s->first+s->n]; o->q=tw[i].q; o->pos=tw[i].pos; o->fw=tw[i].fw; s->n++; }
  fprintf(stderr,"K=%d queries %d words %d\n",K,nq,ntw); free(tw);
  FILE*g=fopen(argv[3],"r"); if(!g) die("genome");
  hit_t*h=NULL; long nh=0, ch=0; long tot_hits=0, tot_cl=0;
  while(next_rec(g)){
    nh=0; u64 f=0; int l=0;
    for(long i=0;i<slen;i++){ int c=code[(unsigned char)seq[i]]; if(c>3){l=0;f=0;continue;} f=((f<<2)|c)&MASK; if(++l<K) continue;
      u64 r=rcw(f); u64 cc=f<r?f:r; slot_t*s=find(cc,0); if(!s) continue; int gfw=(f<=r); long gp=i-K+1;
      for(int j=0;j<s->n;j++){ occ_t*o=&occ[s->first+j]; int same=(o->fw==gfw); /* genome word == query word -> + strand */
        if(nh==ch){ ch=ch?ch*2:1<<20; h=realloc(h,ch*sizeof(hit_t)); if(!h) die("oom hits"); }
        h[nh].q=o->q; h[nh].st=same?0:1; h[nh].g=gp; h[nh].qp=o->pos; h[nh].d=same?(gp-o->pos):(gp+o->pos); nh++; } }
    tot_hits+=nh; qsort(h,nh,sizeof(hit_t),cmph);
    /* chain per (q, strand): active chains kept in a small array, dropped when g - g_last > len(q) */
    typedef struct { long dl, gl, s, e, g0; int n; } ch_t; ch_t act[4096]; int na=0;
    long i=0;
    while(i<nh){ long j=i; while(j<nh && h[j].q==h[i].q && h[j].st==h[i].st) j++;
      int q=h[i].q, st=h[i].st; long L=ql[q]; na=0;
      for(long t=i;t<=j;t++){
        /* flush chains that can no longer grow (or all at the end) */
        int w=0; for(int a=0;a<na;a++){ if(t==j || h[t].g-act[a].gl>L){ long s=act[a].s<0?0:act[a].s, e=act[a].e>slen?slen:act[a].e;
              printf("%s\t%ld\t%ld\t%s\t%c\t%d\t%ld\t%ld\n",name,s,e,qn[q],st?'-':'+',act[a].n,act[a].g0,act[a].gl); tot_cl++; }
            else act[w++]=act[a]; } na=w;
        if(t==j) break;
        long s,e; if(!st){ s=h[t].g-h[t].qp; e=s+L; } else { e=h[t].g+K+h[t].qp; s=e-L; }
        int best=-1; long bd=BAND+1; for(int a=0;a<na;a++){ long dd=labs(h[t].d-act[a].dl); if(dd<=BAND && dd<bd){ bd=dd; best=a; } }
        if(best>=0){ ch_t*c=&act[best]; c->dl=h[t].d; c->gl=h[t].g; if(s<c->s) c->s=s; if(e>c->e) c->e=e; c->n++; }
        else { if(na==4096) die("too many active chains"); act[na].dl=h[t].d; act[na].gl=h[t].g; act[na].s=s; act[na].e=e; act[na].g0=h[t].g; act[na].n=1; na++; }
      }
      i=j; }
  }
  fclose(g); fprintf(stderr,"hits %ld clusters %ld\n",tot_hits,tot_cl); return 0;
}
