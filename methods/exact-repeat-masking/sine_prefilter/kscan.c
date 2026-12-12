/* kscan.c - exact query-word hits in a genome: recall test for a k-mer SINE prefilter (2026-12-12, owner: "run the recall
   test on hedgehog copies").
   usage: kscan K query.fa genome.fa copies.tsv W out_prefix
     query.fa  : SINE consensuses; every k-mer of either strand is a query word (canonical, k <= 32, words with non-ACGT skipped)
     copies.tsv: chrom<TAB>start0<TAB>end<TAB>name  (0-based half-open; any order)
     W         : window length for the genome tiling (non-overlapping windows, as a prefilter would pass whole windows)
   A "hit" is a genome position whose k-mer (canonical) is a query word.
   out_prefix.copies.tsv : name  len  hits   (hits = hit positions whose whole k-mer lies inside the copy)
   out_prefix.windows.tsv: chrom  start  hits  has_copy (1 if any copy overlaps the window)
   Build: gcc -O2 -o kscan kscan.c */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef uint64_t u64;
static int K; static u64 MASK;
static u64 *tab; static u64 tsz;              /* open addressing, key+1 stored (0 = empty) */
static u64 h64(u64 x){ x^=x>>33; x*=0xff51afd7ed558ccdULL; x^=x>>33; x*=0xc4ceb9fe1a85ec53ULL; x^=x>>33; return x; }
static void ins(u64 v){ u64 i=h64(v)&(tsz-1); while(tab[i]&&tab[i]!=v+1) i=(i+1)&(tsz-1); tab[i]=v+1; }
static int has(u64 v){ u64 i=h64(v)&(tsz-1); while(tab[i]){ if(tab[i]==v+1) return 1; i=(i+1)&(tsz-1);} return 0; }
static int code[256];
static u64 rcw(u64 f){ u64 r=0; for(int i=0;i<K;i++){ r=(r<<2)|(3-(f&3)); f>>=2; } return r; }
static void die(const char*m){ fprintf(stderr,"kscan: %s\n",m); exit(1); }

typedef struct { char*chrom; long s,e; char*name; } cp_t;
static cp_t*cp; static long ncp;
static int cmpcp(const void*a,const void*b){ const cp_t*x=a,*y=b; int c=strcmp(x->chrom,y->chrom); if(c) return c; return (x->s>y->s)-(x->s<y->s); }

/* read one FASTA record into *seq (uppercase not needed: code[] covers both cases) */
static char*name; static char*seq; static long slen, scap; static int peek=-2;
static int next_rec(FILE*f){
  int c; if(peek==-2) c=fgetc(f); else c=peek;
  while(c!=EOF && c!='>') c=fgetc(f);
  if(c==EOF) return 0;
  char buf[4096]; long n=0; while((c=fgetc(f))!=EOF && c!='\n' && c!=' ' && c!='\t'){ if(n<4095) buf[n++]=c; } buf[n]=0;
  while(c!=EOF && c!='\n') c=fgetc(f);
  free(name); name=strdup(buf); slen=0;
  while((c=fgetc(f))!=EOF && c!='>'){ if(c=='\n'||c=='\r') continue; if(slen==scap){ scap=scap?scap*2:1<<20; seq=realloc(seq,scap); if(!seq) die("oom"); } seq[slen++]=c; }
  peek=c; return 1;
}

int main(int argc,char**argv){
  if(argc!=7) die("usage: kscan K query.fa genome.fa copies.tsv W out_prefix");
  K=atoi(argv[1]); if(K<4||K>32) die("K 4..32"); MASK=(K==32)?~0ULL:((1ULL<<(2*K))-1);
  long W=atol(argv[5]); if(W<100) die("W >= 100");
  for(int i=0;i<256;i++) code[i]=4; code['A']=code['a']=0; code['C']=code['c']=1; code['G']=code['g']=2; code['T']=code['t']=3;
  tsz=1<<20; tab=calloc(tsz,8);
  /* query words */
  FILE*q=fopen(argv[2],"r"); if(!q) die("query"); long nq=0;
  while(next_rec(q)){ u64 f=0; int l=0; for(long i=0;i<slen;i++){ int c=code[(unsigned char)seq[i]]; if(c>3){l=0;f=0;continue;} f=((f<<2)|c)&MASK; if(++l>=K){ u64 r=rcw(f); ins(f<r?f:r); nq++; } } }
  fclose(q); peek=-2;
  long nw=0; for(u64 i=0;i<tsz;i++) if(tab[i]) nw++;
  fprintf(stderr,"K=%d query k-mers %ld, distinct canonical %ld\n",K,nq,nw);
  /* copies */
  FILE*cf=fopen(argv[4],"r"); if(!cf) die("copies"); char line[8192]; long ccap=0;
  while(fgets(line,sizeof line,cf)){ char*t1=strtok(line,"\t\n"),*t2=strtok(NULL,"\t\n"),*t3=strtok(NULL,"\t\n"),*t4=strtok(NULL,"\t\n"); if(!t4) continue;
    if(ncp==ccap){ ccap=ccap?ccap*2:1<<20; cp=realloc(cp,ccap*sizeof(cp_t)); }
    cp[ncp].chrom=strdup(t1); cp[ncp].s=atol(t2); cp[ncp].e=atol(t3); cp[ncp].name=strdup(t4); ncp++; }
  fclose(cf); qsort(cp,ncp,sizeof(cp_t),cmpcp); fprintf(stderr,"copies %ld\n",ncp);
  char fn[4096]; snprintf(fn,sizeof fn,"%s.copies.tsv",argv[6]); FILE*oc=fopen(fn,"w");
  snprintf(fn,sizeof fn,"%s.windows.tsv",argv[6]); FILE*ow=fopen(fn,"w"); if(!oc||!ow) die("out");
  FILE*g=fopen(argv[3],"r"); if(!g) die("genome");
  unsigned char*hit=NULL; long hcap=0; long seen=0;
  while(next_rec(g)){
    if(slen>hcap){ hcap=slen; hit=realloc(hit,hcap); }
    memset(hit,0,slen); u64 f=0; int l=0;
    for(long i=0;i<slen;i++){ int c=code[(unsigned char)seq[i]]; if(c>3){l=0;f=0;continue;} f=((f<<2)|c)&MASK; if(++l>=K){ u64 r=rcw(f); if(has(f<r?f:r)) hit[i-K+1]=1; } }
    /* copies of this record (binary search for the first) */
    long lo=0,hi=ncp; while(lo<hi){ long m=(lo+hi)/2; if(strcmp(cp[m].chrom,name)<0) lo=m+1; else hi=m; }
    long first=lo, last=lo; while(last<ncp && !strcmp(cp[last].chrom,name)) last++;
    for(long j=first;j<last;j++){ long s=cp[j].s, e=cp[j].e; if(e>slen) e=slen; long h=0; for(long p=s;p+K<=e;p++) h+=hit[p]; fprintf(oc,"%s\t%ld\t%ld\n",cp[j].name,cp[j].e-cp[j].s,h); seen++; }
    /* windows; copies sorted by start, so walk a pointer */
    long ptr=first;
    for(long ws=0; ws<slen; ws+=W){ long we=ws+W; if(we>slen) we=slen; long h=0; for(long p=ws;p<we;p++) h+=hit[p];
      while(ptr<last && cp[ptr].s<ws-100000) ptr++;   /* copies are < 100 kb */
      int hc=0; for(long j=ptr;j<last && cp[j].s<we;j++) if(cp[j].e>ws){ hc=1; break; }
      fprintf(ow,"%s\t%ld\t%ld\t%d\n",name,ws,h,hc); }
  }
  fclose(g); fclose(oc); fclose(ow);
  fprintf(stderr,"copies written %ld of %ld\n",seen,ncp);
  return 0;
}
