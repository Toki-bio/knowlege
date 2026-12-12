# Per contig, per base: own RepeatMasker (O), xrep2 tandem rows (X), patched TRF rows (T). BEDs 0-based half-open; TRF -ngs 1-based inclusive.
# Usage: gawk -f trf_eval.awk contigs.tsv sat.fa own.bed xrep2_tandem.bed trf.dat
FILENAME~/contigs.tsv/ { tg[$2]=$1; ord[++no]=$2; next }
FILENAME~/sat.fa/ { if(/^>/){c=substr($1,2); next} L[c]+=length($0); next }
FILENAME~/own.bed/ { for(i=$2;i<$3;i++) o[$1,i]=1; next }
FILENAME~/xrep2/ { for(i=$2;i<$3;i++) x[$1,i]=1; xp[$1,$6]+=$3-$2; next }
FILENAME~/trf.dat/ { if(/^@/){c=substr($1,2); next} for(i=$1-1;i<$2;i++) t[c,i]=1; tp[c,$3]+=$2-$1+1; next }
END{
 print "target\tcontig\tlen\town_pct\txrep2_tandem_pct\tTRF_pct\tTRF_bp_covered_by_xrep2_pct\txrep2_bp_inside_TRF_pct\tunmasked_own_pct\tunmasked_own+xrep2_pct\tunmasked_own+TRF_pct\ttop_TRF_period(bp)\ttop_xrep2_period(bp)"
 for(k=1;k<=no;k++){ c=ord[k]; n=L[c]; O=X=T=TX=OU=OX=OT=0
  for(i=0;i<n;i++){ a=((c,i) in o); b=((c,i) in x); d=((c,i) in t); O+=a; X+=b; T+=d; if(b&&d)TX++; if(!a)OU++; if(!a&&!b)OX++; if(!a&&!d)OT++ }
  bt=""; bm=0; for(z in tp){ split(z,q,SUBSEP); if(q[1]==c && tp[z]>bm){bm=tp[z]; bt=q[2]} }
  bx=""; bn=0; for(z in xp){ split(z,q,SUBSEP); if(q[1]==c && xp[z]>bn){bn=xp[z]; bx=q[2]} }
  printf "%s\t%s\t%d\t%.1f\t%.1f\t%.1f\t%.1f\t%.1f\t%.1f\t%.1f\t%.1f\t%s(%d)\t%s(%d)\n", tg[c], c, n, 100*O/n, 100*X/n, 100*T/n, (T?100*TX/T:0), (X?100*TX/X:0), 100*OU/n, 100*OX/n, 100*OT/n, bt, bm, bx, bn }
}
