#!/bin/bash
# TRF rows in slow records; length rank; regressions of record time; control candidates
set -euo pipefail
W=/home/toki/tmp/xreptrf_agent; cd $W || exit 1
S=/home/toki/tmp/xreptrf
uptime
echo "== TRF rows in slow Darevskia records (chrom start end src period copies ident unit[0:40])"
awk -F'\t' 'BEGIN{OFS="\t"} $4=="trf" && ($1=="JAWDKN010000180.1"||$1=="JAWDKN010000173.1"||$1=="JAWDKN010000251.1"||$1=="JAWDKN010000245.1"||$1=="JAWDKN010000211.1"||$1=="JAWDKN010000241.1"){print $1,$2,$3,$3-$2,$5,$6,$7,substr($8,1,40)}' $S/dar_full/tandem.tsv
echo "== xrep2 rows there"
awk -F'\t' '($1=="JAWDKN010000180.1"||$1=="JAWDKN010000251.1"||$1=="JAWDKN010000245.1")' $S/dar_b/xrep2_tandem.bed | awk '$3-$2>=1000'
echo "== length rank (descending) of slow records among 347"
sort -k2,2nr $S/dar_full/times.tsv | awk '{r++} $1~/0000(180|173|251|245|211|241)\.1/{print r, $1, $2}'
for g in dar eeu; do
 echo "== $g least-squares: sec ~ a + b*len_Mb ; sec ~ a + b*len_Mb + c*trf_Mb ; and r^2"
 awk -F'\t' 'NR>1{n++; x=$2/1e6; z=$5/1e6; y=$3; X[n]=x;Z[n]=z;Y[n]=y}
  END{ # simple regression on x
   for(i=1;i<=n;i++){sx+=X[i];sy+=Y[i];sxx+=X[i]^2;sxy+=X[i]*Y[i]}
   b=(n*sxy-sx*sy)/(n*sxx-sx^2); a=(sy-b*sx)/n; my=sy/n
   for(i=1;i<=n;i++){e=Y[i]-a-b*X[i]; sse+=e^2; sst+=(Y[i]-my)^2}
   printf "len only: a=%.2f s  b=%.3f s/Mb  r2=%.3f  n=%d\n",a,b,1-sse/sst,n
   # two predictors via normal equations (centered)
   mx=sx/n; for(i=1;i<=n;i++)szz+=0; mz=0; for(i=1;i<=n;i++)mz+=Z[i]; mz/=n
   for(i=1;i<=n;i++){dx=X[i]-mx;dz=Z[i]-mz;dy=Y[i]-my; Sxx+=dx*dx;Szz+=dz*dz;Sxz+=dx*dz;Sxy+=dx*dy;Szy+=dz*dy}
   D=Sxx*Szz-Sxz^2; bx=(Sxy*Szz-Szy*Sxz)/D; bz=(Szy*Sxx-Sxy*Sxz)/D; a2=my-bx*mx-bz*mz; sse=0
   for(i=1;i<=n;i++){e=Y[i]-a2-bx*X[i]-bz*Z[i]; sse+=e^2}
   printf "len+trf: a=%.2f  b_len=%.3f s/Mb  b_trf=%.2f s/Mb_trf  r2=%.3f\n",a2,bx,bz,1-sse/sst }' rec_content_$g.tsv
 echo "== $g: s per Mb by class of record (len>=1Mb vs <1Mb) and by trf_frac>=0.9"
 awk -F'\t' 'NR>1{k=($2>=1e6?"len>=1Mb":"len<1Mb") (($6>=0.9)?",trf>=90%":",trf<90%"); n[k]++; L[k]+=$2; s[k]+=$3; T[k]+=$5}
  END{for(k in n) printf "%s\tn=%d\tMb=%.1f\tsec=%.0f\ts/Mb=%.2f\ts/Mb_trf=%.1f\n",k,n[k],L[k]/1e6,s[k],s[k]/L[k]*1e6,(T[k]>0?s[k]/T[k]*1e6:0)}' rec_content_$g.tsv
done
echo "== Darevskia: records with trf_frac>=0.9 and len 50-300kb (controls): record len sec s/Mb ident_w share_p6 x_maxrow_period x_maxrow_ident"
awk -F'\t' 'NR>1 && $6>=0.9 && $2>=50000 && $2<=300000{print $1,$2,$3,$4,$10,$12,$19,$20}' rec_content_dar.tsv | sort -k4,4n
echo "== Darevskia: s/Mb of trf-covered bp for records with trf_frac>=0.9, by TRF identity bin"
awk -F'\t' 'NR>1 && $6>=0.9{b=int($10/5)*5; n[b]++; s[b]+=$3; T[b]+=$5} END{for(b in n) printf "ident %d-%d: n=%d sec=%.0f Mb=%.2f s/Mb=%.0f\n",b,b+5,n[b],s[b],T[b]/1e6,s[b]/T[b]*1e6}' rec_content_dar.tsv | sort -k2,2n
