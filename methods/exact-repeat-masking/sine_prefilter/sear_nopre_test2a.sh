#!/bin/bash
# sear_nopre test 2: /dev/stdin, piece-size dependence, ssearch36's own chunking (-N), cost of the pre-processing
set -euo pipefail
trap 'echo "ERR at line $LINENO" >&2' ERR
export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
W=/home/toki/tmp/sear_nopre
cd "$W" || exit 1
RUN=/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858
T=8
OPT="-g -3 -T $T -Q -n -z 3 -E 1e-6 -w 95 -W 70 -m 8C"
tm() { local s=$(date +%s.%N); "$@"; local e=$(date +%s.%N); awk -v s=$s -v e=$e 'BEGIN{printf "  time %.2f s\n", e-s}' >&2; }
rows() { awk '/^[^#]/{n++} END{print n+0}' "$1"; }

echo "== A /dev/stdin as library"
seqkit sliding -g -s 2000 -W 3000 ctg.fa | ssearch36 $OPT q1.fa /dev/stdin 3 > a.m8 2> a.err || echo "A exit $?"
echo "A rows $(rows a.m8)"; awk -F'\t' '/^[^#]/{s[$2]++} END{for(k in s) printf "subject id [%s] rows %d\n", k, s[k]}' a.m8 | awk 'NR<=3'

echo "== B piece-size dependence: the same 1,137 windows searched as 1 piece and as pieces of 200"
rm -rf pcs; mkdir pcs
awk -v m=200 '/^>/{if (n % m == 0) {if (f) close(f); f = sprintf("pcs/p%06d.fa", n / m)} n++} {print > f}' win.fa
for f in pcs/p*.fa; do ssearch36 $OPT q1.fa "$f" 3; done > b.m8 2> b.err
echo "B rows $(rows b.m8) (T0 $(rows t0.m8))"
# compare all columns except E (col 11)
awk -F'\t' 'FNR==NR{if(/^[^#]/){k=$1; for(i=2;i<=12;i++) if(i!=11) k=k"\t"$i; a[k]++}; next} /^[^#]/{k=$1; for(i=2;i<=12;i++) if(i!=11) k=k"\t"$i; if(a[k]>0){a[k]--; same++} else {diff++; if(diff<=3) print "only_B:", $0}} END{for(k in a) left+=a[k]; print "B vs T0 (E ignored): same", same+0, "only_B", diff+0, "only_T0", left+0}' t0.m8 b.m8
awk -F'\t' 'FNR==NR{if(/^[^#]/) e[$2"\t"$9"\t"$10"\t"$12]=$11; next} /^[^#]/{k=$2"\t"$9"\t"$10"\t"$12; if(k in e && e[k]!=$11){d++; if(d<=2) print "E differs:", e[k], "->", $11}} END{print "rows with a different E:", d+0}' t0.m8 b.m8

echo "== C ssearch36's own chunking on the whole contig, 2 queries"
awk '/^>/{p=($1==">e2-3longB")} p' "$RUN/consensuses.clean.fa" > q8.fa
for q in q1 q8; do
  qlen=$(awk '!/^>/{n+=length($0)} END{print n}' $q.fa)
  echo "-- $q ($qlen bp)"
  echo " C0 windows (sear)"; tm ssearch36 $OPT $q.fa win.fa 3 > c0_$q.m8 2>/dev/null
  echo " C1 -N 3000";        tm ssearch36 $OPT -N 3000 $q.fa ctg.fa 3 > c1_$q.m8 2>/dev/null
  echo " C2 whole contig (149,990-bp pieces)"; tm ssearch36 $OPT $q.fa ctg.fa 3 > c2_$q.m8 2>/dev/null
  echo " rows: C0 $(rows c0_$q.m8)  C1 $(rows c1_$q.m8)  C2 $(rows c2_$q.m8)"
  # long hits (>= 0.8 x query on the query) in genome coordinates; C0 windows mapped back by the window start
  awk -F'\t' -v ql=$qlen '/^[^#]/ && ($8-$7+1) >= 0.8*ql {s=$2; o=0; if (s ~ /_sliding:/) {sub(/.*_sliding:/,"",s); sub(/-.*/,"",s); o=s-1}; a=$9+o; b=$10+o; if(a>b){t=a;a=b;b=t}; print "c", a-1, b}' c0_$q.m8 | sort -k2,2n -k3,3n | bedtools merge > l0_$q.bed
  for c in c1 c2; do
    awk -F'\t' -v ql=$qlen '/^[^#]/ && ($8-$7+1) >= 0.8*ql {a=$9; b=$10; if(a>b){t=a;a=b;b=t}; print "c", a-1, b}' ${c}_$q.m8 | sort -k2,2n -k3,3n | bedtools merge > l_${c}_$q.bed
    n0=$(awk 'END{print NR}' l0_$q.bed); n1=$(awk 'END{print NR}' l_${c}_$q.bed)
    kept=$(bedtools intersect -u -f 0.5 -a l0_$q.bed -b l_${c}_$q.bed | awk 'END{print NR}')
    new=$(bedtools intersect -v -f 0.5 -a l_${c}_$q.bed -b l0_$q.bed | awk 'END{print NR}')
    echo " $c: long-hit loci $n1 vs windows $n0; window loci kept $kept; loci not in windows $new"
  done
  # where are the window loci that -N 3000 lost? distance of each to the nearest -N piece border (pieces start every 2840? print observed)
  bedtools intersect -v -f 0.5 -a l0_$q.bed -b l_c1_$q.bed > lost_c1_$q.bed
  awk 'NR<=5{print "  lost by -N 3000:", $0}' lost_c1_$q.bed
done

echo "== D cost of the pre-processing on the whole genome (2.77 Gb)"
df -h "$W" | awk 'NR==2{print "free on", $6, $4}'
free_kb=$(df -k "$W" | awk 'NR==2{print $4}')
if (( free_kb > 30000000 )); then
  rm -rf split.tmp; mkdir split.tmp
  s=$(date +%s.%N)
  seqkit sliding -g -s 2000 -W 3000 "$RUN/genome.clean.fa" | seqkit split2 -p 20 -O split.tmp 2>/dev/null
  e=$(date +%s.%N)
  awk -v s=$s -v e=$e 'BEGIN{printf "sliding + split2 -p 20, whole genome: %.1f s\n", e-s}'
  du -sb split.tmp | awk '{printf "window bank on disk: %.2f GB\n", $1/1e9}'
  ls split.tmp | awk 'END{print NR, "part files"}'
  rm -rf split.tmp
  echo "removed split.tmp"
else
  echo "not enough free space, skipped"
fi
rm -rf pcs
echo "== E step-1 timing in the real run (read only)"
ls "$RUN" | awk 'NR<=60'
echo done
