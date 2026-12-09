set -euo pipefail
trap 'echo ERR line $LINENO' ERR
cd /home/toki/tmp/xrep2 || exit 1
python3 gen2.py 1e7 3 small.fa
grep -c '>' small.fa; wc -l small.fa.truth.bed
for p in 1 8; do /usr/bin/time -f "p$p wall=%e maxrss=%M" ./xrep2 -p $p -c 200000 small.fa > s.p$p.bed; done
cmp s.p1.bed s.p8.bed && echo IDENTICAL_p1_p8
./xrep2 -p 4 -c 200000 -P 3 small.fa > s.P3.bed; cmp s.p1.bed s.P3.bed && echo IDENTICAL_parts
./xrep -k 32 -t 2 small.fa > s.v1.bed
./xrep2 -p 4 --no-tandem small.fa > s.nt.bed
export PATH=/home/toki/tmp/satpipe_native_env/bin:$PATH
for f in s.v1.bed s.nt.bed; do awk 'BEGIN{OFS="\t"}{print $1,$2,$3}' $f | sort -k1,1 -k2,2n | bedtools merge -i - > $f.m; done
cmp s.v1.bed.m s.nt.bed.m && echo V1_V2_MASK_IDENTICAL || { wc -l s.v1.bed.m s.nt.bed.m; diff s.v1.bed.m s.nt.bed.m | head; }
awk '{print $4}' s.p1.bed | sort | uniq -c
bash eval2.sh small.fa.truth.bed s.p1.bed
echo "== xrec rows v1 and v2"; awk '($1=="rec1"&&$3>2499000)||($1=="rec2"&&$2<1000)' s.v1.bed s.p1.bed
