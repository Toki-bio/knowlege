#!/bin/bash
# Evaluate EEU outputs (run after eeu.sh). Writes eeu_eval.txt
set -euo pipefail
trap 'echo "ERR line $LINENO" >&2' ERR
cd /home/toki/tmp/xrep2/eeu || exit 1
export PATH=/home/toki/tmp/satpipe_native_env/bin:$PATH
V1=/home/toki/tmp/xrep_eeu/eeu.k32t2.bed; SOFT=/home/toki/tmp/xrep_eeu/soft.bed; TRF80=/home/toki/satpipe_eeu/satmask2/trf_p80c5.bed
GL=2720683831
mrg(){ awk 'BEGIN{OFS="\t"}{print $1,$2,$3}' "$1" | sort -k1,1 -k2,2n | bedtools merge -i -; }
bp(){ awk '{s+=$3-$2}END{print s+0}' "$1"; }
ov(){ bedtools intersect -a "$1" -b "$2" | sort -k1,1 -k2,2n | bedtools merge -i - | awk '{s+=$3-$2}END{print s+0}'; }
awk 'BEGIN{OFS="\t"} /^>/{n=substr($1,2);next}{split($0,a," - ");print n,a[1],a[2]+1}' eeu.dust.int > eeu.dust.bed
awk 'BEGIN{OFS="\t"} /^>/{n=substr($1,2);next}{split($0,a," - ");print n,a[1],a[2]+1}' eeu.wm.int > eeu.wm.bed
awk '$4=="tandem"' eeu.x2.p32.bed > eeu.x2t.bed
mrg $V1 > m.v1; mrg eeu.x2nt.bed > m.x2nt; mrg eeu.x2.p32.bed > m.x2; mrg eeu.x2t.bed > m.x2t; mrg eeu.sdust.bed > m.sdust
mrg eeu.dust.bed > m.dust; mrg eeu.wm.bed > m.wm; cp $SOFT m.soft
{
echo "== identity: v1 merged mask vs xrep2 --no-tandem merged mask"; cmp m.v1 m.x2nt && echo IDENTICAL || echo DIFFERENT
echo "== masks: name bp pct_genome bp_in_softmask pct_in_softmask pct_of_softmask_covered"
S=$(bp m.soft)
for m in v1 x2 x2nt x2t sdust dust wm soft; do b=$(bp m.$m); i=$(ov m.$m m.soft); awk -v n=$m -v b=$b -v i=$i -v g=$GL -v s=$S 'BEGIN{printf "%s\t%d\t%.2f\t%d\t%.1f\t%.1f\n",n,b,100*b/g,i,100*i/b,100*i/s}'; done
echo "== xrep2 rows by kind"; awk '{n[$4]++; b[$4]+=$3-$2}END{for(k in n) print k,n[k],b[k]}' eeu.x2.p32.bed
echo "== xrep2 tandem bp by period bin"; awk '{p=$6; k=(p<=6?"1-6":p<=20?"7-20":p<80?"21-79":p<=300?"80-300":"301-2000"); n[k]++; b[k]+=$3-$2}END{for(k in n) print k,n[k],b[k]}' eeu.x2t.bed | sort
echo "== TRF p>=80 c>=5 arrays (satpipe trf_p80c5.bed): coverage by xrep2 tandem rows, v1 tandem rows, any mask"
mrg $TRF80 > m.trf80; T=$(bp m.trf80)
awk '$4=="tandem"' $V1 > v1t.bed; mrg v1t.bed > m.v1t
awk '$6>=80 && $5>=5' eeu.x2t.bed > x2t80.bed; mrg x2t80.bed > m.x2t80
for m in x2t x2t80 v1t x2 v1 sdust dust wm; do i=$(ov m.trf80 m.$m); awk -v n=$m -v i=$i -v t=$T 'BEGIN{printf "TRF80 %d bp covered by %s: %.1f %%\n",t,n,100*i/t}'; done
b=$(bp m.x2t80); i=$(ov m.x2t80 m.trf80); awk -v b=$b -v i=$i 'BEGIN{printf "xrep2 tandem rows period>=80 units>=5: %d bp, inside TRF80 %.1f %%\n",b,100*i/b}'
echo "== period agreement, TRF80 arrays vs best-overlap xrep2 tandem row (same = within 5 %; multiple = one is m x the other within 5 %)"
sort -k1,1 -k2,2n $TRF80 | bedtools intersect -a - -b <(sort -k1,1 -k2,2n eeu.x2t.bed) -wao | awk -f /home/toki/tmp/xrep2/agree.awk -v PC=4 -v XC=11
} > eeu_eval.txt 2>&1
# full TRF on 3 chromosomes
{
echo "== full TRF (patched, 2 7 7 80 10 50 2000) on NC_080182.1 NC_080183.1 NC_080184.1 vs xrep2 tandem rows"
cat NC_080182.1.trf.ngs NC_080183.1.trf.ngs NC_080184.1.trf.ngs | awk 'BEGIN{OFS="\t"} /^@/{n=substr($1,2);next}{print n,$1-1,$2,$5,$4,$6}' | sort -k1,1 -k2,2n > trf3.bed
awk '$1=="NC_080182.1"||$1=="NC_080183.1"||$1=="NC_080184.1"' eeu.x2t.bed | sort -k1,1 -k2,2n > x2t3.bed
for f in eeu.sdust.bed eeu.dust.bed eeu.wm.bed m.soft; do awk '$1=="NC_080182.1"||$1=="NC_080183.1"||$1=="NC_080184.1"' $f | sort -k1,1 -k2,2n | bedtools merge -i - > 3.$(basename $f); done
mrg trf3.bed > m.trf3; mrg x2t3.bed > m.x2t3
T=$(bp m.trf3); X=$(bp m.x2t3); i=$(ov m.trf3 m.x2t3)
echo "TRF rows $(wc -l < trf3.bed), merged $T bp; xrep2 tandem rows $(wc -l < x2t3.bed), $X bp; overlap $i bp; recall $(awk -v i=$i -v t=$T 'BEGIN{printf "%.3f",i/t}') precision $(awk -v i=$i -v t=$X 'BEGIN{printf "%.3f",i/t}')"
for f in eeu.sdust.bed eeu.dust.bed eeu.wm.bed m.soft; do j=$(ov m.trf3 3.$(basename $f)); echo "TRF bp covered by $f: $(awk -v i=$j -v t=$T 'BEGIN{printf "%.3f",i/t}')"; done
echo "-- by TRF period bin (TRF rows merged within bin): bin TRF_bp recall_by_xrep2_tandem"
for bin in "1 6" "7 20" "21 79" "80 300" "301 2000"; do set -- $bin; awk -v a=$1 -v b=$2 '$4>=a&&$4<=b' trf3.bed | bedtools merge -i - > tb.bed; tb=$(bp tb.bed); ti=$(ov tb.bed m.x2t3); awk -v a=$1 -v b=$2 -v t=$tb -v i=$ti 'BEGIN{printf "%s-%s\t%d\t%.3f\n",a,b,t,(t?i/t:0)}'; done
echo "-- xrep2 tandem bp outside any TRF row, by xrep2 period bin"
bedtools subtract -a x2t3.bed -b m.trf3 | awk '{p=$6; k=(p<=6?"1-6":p<=20?"7-20":p<80?"21-79":p<=300?"80-300":"301-2000"); b[k]+=$3-$2}END{for(k in b) print k,b[k]}' | sort
echo "-- period agreement per TRF row (TRF consensus size vs best-overlap xrep2 row)"
bedtools intersect -a trf3.bed -b x2t3.bed -wao | awk -f /home/toki/tmp/xrep2/agree.awk -v PC=4 -v XC=12
echo "-- same, TRF rows >= 100 bp only"
awk '$3-$2>=100' trf3.bed | bedtools intersect -a - -b x2t3.bed -wao | awk -f /home/toki/tmp/xrep2/agree.awk -v PC=4 -v XC=12
} >> eeu_eval.txt 2>&1
echo EVALDONE >> eeu_eval.txt
