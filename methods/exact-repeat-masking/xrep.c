/* xrep: exact repeated k-mer masker. Two passes over the data, one hash table.
   dna mode : FASTA/plain; k<=32; canonical k-mers (reverse complement counts as same); windows with non-ACGT skipped.
   bytes mode: any file (text, logs, tables); k-byte windows, polynomial rolling hash.
   Output BED-like: name start end kind count period   (0-based, half-open; coordinates inside each record (dna) or file offsets (bytes))
   kind = tandem (repeat of the window at distance <= -d) or disp (dispersed). count = max copies of any k-mer in interval.
   apply: xrep -a mask.bed file  (bytes mode) writes file with masked ranges replaced by byte -f (default 1). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef uint64_t u64; typedef uint32_t u32;
static int K=32, T=2, GAP=0, DMAX=2000, DNA=1, CANON=1; static const char*NAME="seq";
static u64 mix(u64 x){x^=x>>33;x*=0xff51afd7ed558ccdULL;x^=x>>33;x*=0xc4ceb9fe1a85ec53ULL;x^=x>>33;return x?x:1;}
static u64 *keys; static u32 *cnt,*last; static u64 mask_; 
static inline u64 slot(u64 h){u64 s=h&mask_; while(keys[s]&&keys[s]!=h) s=(s+1)&mask_; return s;}
static unsigned char code[256];
typedef struct {char*name; size_t start,len;} rec_t;
static unsigned char*buf; static size_t blen; static rec_t*recs; static int nrec;
static void load(const char*fn){
  FILE*f=fopen(fn,"rb"); if(!f){perror(fn);exit(1);} fseek(f,0,SEEK_END); size_t n=ftell(f); fseek(f,0,SEEK_SET);
  unsigned char*raw=malloc(n+1); if(fread(raw,1,n,f)!=n){fprintf(stderr,"read\n");exit(1);} fclose(f);
  if(!DNA){buf=raw;blen=n;recs=malloc(sizeof(rec_t));recs[0].name=(char*)NAME;recs[0].start=0;recs[0].len=n;nrec=1;return;}
  buf=malloc(n+1); blen=0; recs=NULL; nrec=0; size_t i=0; int cap=0;
  while(i<n){
    if(raw[i]=='>'){ size_t j=i+1; while(j<n&&raw[j]!='\n'&&raw[j]!='\r'&&raw[j]!=' '&&raw[j]!='\t')j++;
      if(nrec==cap){cap=cap?cap*2:16;recs=realloc(recs,cap*sizeof(rec_t));}
      recs[nrec].name=strndup((char*)raw+i+1,j-i-1);recs[nrec].start=blen;recs[nrec].len=0;nrec++;
      while(j<n&&raw[j]!='\n')j++; i=j+1; continue;}
    if(nrec==0){recs=malloc(16*sizeof(rec_t));cap=16;recs[0].name=(char*)NAME;recs[0].start=0;recs[0].len=0;nrec=1;}
    while(i<n&&raw[i]!='\n'){ if(raw[i]!='\r'){buf[blen++]=raw[i];recs[nrec-1].len++;} i++;} i++;
  }
  free(raw);
}
/* iterate windows of record r calling fn(pos_in_record,hash) for valid windows */
typedef void (*cb_t)(size_t pos,u64 h);
static void scan(rec_t*r,cb_t fn){
  unsigned char*s=buf+r->start; size_t L=r->len; if(L<(size_t)K) return;
  if(DNA){
    u64 fw=0,rc=0,m=(K==32)?~0ULL:((1ULL<<(2*K))-1); int valid=0;
    for(size_t i=0;i<L;i++){ int c=code[s[i]]; if(c>3){valid=0;fw=rc=0;continue;}
      fw=((fw<<2)|c)&m; rc=(rc>>2)|((u64)(3-c)<<(2*(K-1))); if(++valid>=K){ u64 x=CANON&&rc<fw?rc:fw; fn(i+1-K,mix(x)); } }
  } else {
    u64 B=0x100000001b3ULL, h=0, Bk=1; for(int j=0;j<K;j++)Bk*=B;
    for(size_t i=0;i<L;i++){ h=h*B+s[i]+1; if(i>=(size_t)K) h-=Bk*(u64)(s[i-K]+1); if(i+1>=(size_t)K) fn(i+1-K,mix(h)); }
  }
}
static void p1(size_t pos,u64 h){(void)pos;u64 s=slot(h);keys[s]=h;cnt[s]++;}
/* pass 2 state */
static size_t goff; static size_t cur_s,cur_e,tandwin,totwin; static u32 maxc,per; static int open_=0; static const char*curname;
static void flush(void){ if(!open_)return; int t=(tandwin*2>totwin)&&per&&(size_t)per<(cur_e-cur_s); printf("%s\t%zu\t%zu\t%s\t%u\t%u\n",curname,cur_s,cur_e,t?"tandem":"disp",maxc,t?per:0); open_=0;}
static void p2(size_t pos,u64 h){
  u64 s=slot(h); u32 c=cnt[s]; u32 prev=last[s]; u32 gp=(u32)(goff+pos+1); last[s]=gp;
  if(c<(u32)T) return;
  int tand=(prev&&gp-prev<=(u32)DMAX);
  if(open_&&pos<=cur_e+GAP){ cur_e=pos+K; if(c>maxc)maxc=c; totwin++; if(tand){tandwin++; if(!per)per=gp-prev;} }
  else { flush(); open_=1;cur_s=pos;cur_e=pos+K;maxc=c;totwin=1;tandwin=tand;per=tand?gp-prev:0; }
}
int main(int argc,char**argv){
  const char*apply=NULL; int fill=1; int i;
  for(i=1;i<argc&&argv[i][0]=='-';i++){ char o=argv[i][1];
    if(o=='b'){DNA=0;continue;} if(o=='C'){CANON=0;continue;}
    const char*v=argv[i][2]?argv[i]+2:(i+1<argc?argv[++i]:"");
    switch(o){case 'k':K=atoi(v);break;case 't':T=atoi(v);break;case 'g':GAP=atoi(v);break;case 'd':DMAX=atoi(v);break;
      case 'n':NAME=v;break;case 'a':apply=v;break;case 'f':fill=atoi(v);break;}
  }
  if(i>=argc){fprintf(stderr,"usage: xrep [-k K] [-t MIN] [-g GAP] [-d DMAX] [-b bytes mode] [-C no canonical] [-n name] [-a mask.bed -f fill] file\n");return 1;}
  memset(code,4,256); code['A']=code['a']=0;code['C']=code['c']=1;code['G']=code['g']=2;code['T']=code['t']=3;
  load(argv[i]);
  if(apply){ FILE*b=fopen(apply,"r"); char nm[1024],kd[64]; size_t s,e; unsigned c,p; char line[4096];
    while(fgets(line,sizeof line,b)){ if(sscanf(line,"%1023s %zu %zu %63s %u %u",nm,&s,&e,kd,&c,&p)>=3) for(size_t j=s;j<e&&j<blen;j++) if(buf[j]!='\n') buf[j]=(unsigned char)fill; }
    fwrite(buf,1,blen,stdout); return 0; }
  size_t nw=0; for(int r=0;r<nrec;r++) if(recs[r].len>=(size_t)K) nw+=recs[r].len-K+1;
  size_t sz=1; while(sz<nw*3/2+16) sz<<=1; mask_=sz-1;
  keys=calloc(sz,8); cnt=calloc(sz,4); last=calloc(sz,4);
  if(!keys||!cnt||!last){fprintf(stderr,"alloc %zu slots failed\n",sz);return 1;}
  for(int r=0;r<nrec;r++) scan(&recs[r],p1);
  for(int r=0;r<nrec;r++){ curname=recs[r].name; goff=recs[r].start; scan(&recs[r],p2); flush(); }
  return 0;
}
