#!/bin/bash
# Recall of solution 1 on the changed records (vs plain TRF and vs design B), and what was given up.
export LC_ALL=C
set -euo pipefail
trap 'echo "ERR line $LINENO" >&2' ERR
W=/home/toki/tmp/xreptrf_agent; cd $W || exit 1
export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
S=/home/toki/tmp/xreptrf
uptime
for g in ${1:-dar eeu}; do
 R=s1_$g/recs.txt
 sel(){ awk -F'\t' 'BEGIN{OFS="\t"} NR==FNR{k[$1]=1;next} ($1 in k){print $1,$2,$3}' $R $1 | sort -k1,1 -k2,2n | bedtools merge; }
 sel <(awk -F'\t' '$4=="trf"' $S/${g}_full/tandem.tsv) > f.bed
 sel $S/${g}_b/tandem.tsv > b.bed
 sel s1_$g/run/tandem.tsv > n.bed
 bp(){ awk '{s+=$3-$2}END{print s+0}' $1; }
 fb=$(bp f.bed); bb=$(bp b.bed); nb=$(bp n.bed)
 ifn=$(bedtools intersect -a f.bed -b n.bed | awk '{s+=$3-$2}END{print s+0}')
 ifb=$(bedtools intersect -a f.bed -b b.bed | awk '{s+=$3-$2}END{print s+0}')
 echo "== $g, $(wc -l < $R) changed records: plain TRF bp $fb; design B bp $bb (keeps $ifb of plain = $(awk -v a=$ifb -v b=$fb 'BEGIN{printf "%.5f",a/b}')); solution 1 bp $nb (keeps $ifn = $(awk -v a=$ifn -v b=$fb 'BEGIN{printf "%.5f",a/b}')); solution-1 bp outside plain $((nb-ifn))"
 # lost plain bp: where, how big, which periods
 bedtools subtract -a f.bed -b n.bed > lost_$g.bed
 echo "lost pieces: $(wc -l < lost_$g.bed), largest:"; awk 'BEGIN{OFS="\t"}{print $0,$3-$2}' lost_$g.bed | sort -k4,4nr | head -5
 awk -F'\t' 'BEGIN{OFS="\t"} $4=="trf"{print $1,$2,$3,$5,$6,$7}' $S/${g}_full/tandem.tsv | sort -k1,1 -k2,2n > fr.bed
 echo "plain TRF rows overlapping the 3 largest lost pieces:"; awk 'BEGIN{OFS="\t"}{print $0,$3-$2}' lost_$g.bed | sort -k4,4nr | head -3 | cut -f1-3 | bedtools intersect -wa -u -a fr.bed -b - | head -12
 # satpipe-style arrays (p>=80, c>=5) on changed records
 awk -F'\t' 'BEGIN{OFS="\t"} NR==FNR{k[$1]=1;next} ($1 in k) && $4=="trf" && $5>=80 && $6>=5{print $1,$2,$3}' $R $S/${g}_full/tandem.tsv | sort -k1,1 -k2,2n | bedtools merge > s.bed
 [ -s s.bed ] && bedtools coverage -a s.bed -b n.bed | awk '{n++; if($NF>=0.9)a++; else if($NF>=0.5)b++; else c++} END{printf "arrays p>=80 c>=5: %d, covered >=90%%: %d, 50-90%%: %d, <50%%: %d\n",n,a,b,c}' || echo "no p>=80 arrays on these records"
 echo "new settled rows (period <= 6 rule): $(comm -23 s1_$g/new.s s1_$g/old.s | wc -l), bp $(comm -23 s1_$g/new.s s1_$g/old.s | awk -F'\t' '{s+=$3-$2}END{print s+0}')"
 # TRF time of changed records: B vs solution 1
 awk 'NR==FNR{b[$1]=$3;next}{sb+=b[$1]; sn+=$3} END{printf "TRF s on changed records: design B %.0f, solution 1 %.0f\n",sb,sn}' $S/${g}_b/times.tsv s1_$g/run/times.tsv
 echo "slowest changed records, solution 1 vs B:"; awk 'NR==FNR{b[$1]=$3;next}{print $1,$2,b[$1],$3}' $S/${g}_b/times.tsv s1_$g/run/times.tsv | sort -k3,3nr | head -8
done
rm -f f.bed b.bed n.bed fr.bed s.bed
