#!/bin/bash
# Sceloporus JALMGF010000098.1, solutions, 6 jobs:
#  ref  : patched TRF on 100 kb windows + 10 kb overlap over the whole record (= solution 2 with small windows; also the recall reference)
#  s1x  : settle xrep2 rows with period <= 20, len >= 5000, units >= 5, frac >= 0.90, ANY ident; TRF on the N-masked record (one job)
export LC_ALL=C
set -euo pipefail
trap 'echo "ERR line $LINENO" >&2' ERR
W=/home/toki/tmp/xreptrf_agent/sce; cd $W || exit 1
export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
TRF=/home/toki/tmp/trf_study/build_patched/src/trf_patched
C=JALMGF010000098.1; L=$(awk '{print $2}' r.fa.fai)
mkdir -p ref s1x
awk -v L=$L -v W=100000 -v O=10000 'BEGIN{OFS="\t"; for(s=0;s<L;s+=W){e=s+W+O; if(e>L)e=L; print s,e; if(e==L)break}}' > ref/windows.tsv
awk -F'\t' 'BEGIN{OFS="\t"} $4=="tandem" && $6<=20 && $3-$2>=5000 && $5>=5 && $8>=0.90 {print $1,$2,$3,$6,$5,$7,$8}' x.bed > s1x/settled.bed
echo "settled rows: $(wc -l < s1x/settled.bed), bp $(awk '{s+=$3-$2}END{print s}' s1x/settled.bed)"; cat s1x/settled.bed
export W TRF C
win(){ s=$1; e=$2; d=$W/ref/w$s; mkdir -p $d; cd $d || exit 1
 samtools faidx $W/r.fa $C:$((s+1))-$e > r.fa
 t0=$(date +%s.%N); timeout 1500 $TRF r.fa 2 7 7 80 10 50 2000 -h -ngs > r.ngs 2>/dev/null; rc=$?; t1=$(date +%s.%N)
 awk -v c=$C -v s=$s 'BEGIN{OFS="\t"} !/^@/ && NF>=14 {print c,$1-1+s,$2+s,"trf",$3,$4,$6,$14}' r.ngs > rows.tsv
 echo -e "$s\t$e\t$(awk -v a=$t0 -v b=$t1 'BEGIN{printf "%.1f",b-a}')\t$rc\t$(awk '{print $1}' /proc/loadavg)" > time.tsv; rm -f r.fa; }
s1x(){ cd $W/s1x || exit 1
 cut -f1-3 settled.bed > m.bed; bedtools maskfasta -fi $W/r.fa -bed m.bed -fo r.m.fa
 t0=$(date +%s.%N); timeout 3000 $TRF r.m.fa 2 7 7 80 10 50 2000 -h -ngs > r.ngs 2>/dev/null; rc=$?; t1=$(date +%s.%N)
 awk -v c=$C 'BEGIN{OFS="\t"} !/^@/ && NF>=14 {print c,$1-1,$2,"trf",$3,$4,$6,$14}' r.ngs > rows.tsv
 echo -e "s1x\t$(awk -v a=$t0 -v b=$t1 'BEGIN{printf "%.1f",b-a}')\t$rc\t$(awk '{print $1}' /proc/loadavg)" > time.tsv; }
export -f win s1x
set +e
t0=$(date +%s)
( echo "S1X"; awk '{print $1, $2}' ref/windows.tsv ) | xargs -P 6 -L 1 bash -c 'if [ "$1" = S1X ]; then s1x; else win "$1" "$2"; fi' _
echo "wall $(( $(date +%s)-t0 )) s with 6 jobs, load $(awk '{print $1}' /proc/loadavg)"
set -e
cat ref/w*/time.tsv | sort -k1,1n > ref/times.tsv; cat ref/w*/rows.tsv | sort -k1,1 -k2,2n > ref/rows.tsv
echo "ref windows: n $(wc -l < ref/times.tsv), sum s $(awk '{s+=$3}END{print s}' ref/times.tsv), max $(sort -k3,3nr ref/times.tsv | head -1), timeouts $(awk '$4!=0' ref/times.tsv | wc -l)"
cat s1x/time.tsv
bp(){ awk '{s+=$3-$2}END{print s+0}' $1; }
cut -f1-3 ref/rows.tsv | bedtools merge > r.bed
( cut -f1-3 s1x/settled.bed; cut -f1-3 s1x/rows.tsv ) | sort -k1,1 -k2,2n | bedtools merge > n.bed
rb=$(bp r.bed); nb=$(bp n.bed); i=$(bedtools intersect -a r.bed -b n.bed | awk '{s+=$3-$2}END{print s+0}')
echo "window-TRF bp $rb; settle+TRF bp $nb; keeps $i ($(awk -v a=$i -v b=$rb 'BEGIN{printf "%.5f",a/b}')); outside window-TRF $((nb-i))"
echo "window-TRF rows by period class (bp merged):"; awk -F'\t' 'BEGIN{OFS="\t"}{c=($5<=6?"p1-6":($5<=20?"p7-20":($5<=100?"p21-100":"p>100"))); print $1,$2,$3,c}' ref/rows.tsv | sort -k4,4 -k1,1 -k2,2n | awk '{print > ("cls_"$4".bed")}'
for f in cls_*.bed; do echo "$f $(cut -f1-3 $f | sort -k1,1 -k2,2n | bedtools merge | awk '{s+=$3-$2}END{print s}')"; done; rm -f cls_*.bed
echo "lost (window-TRF bp not in settle+TRF), largest:"; bedtools subtract -a r.bed -b n.bed | awk '{print $0"\t"$3-$2}' | sort -k4,4nr | head -5
echo done
