#!/bin/bash
# sear_nopre test 1: can ssearch36 read the window bank from stdin / a FIFO, and what do -N and @C: do.
set -euo pipefail
trap 'echo "ERR at line $LINENO" >&2' ERR
export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
W=/home/toki/tmp/sear_nopre
mkdir -p "$W"
cd "$W" || exit 1
RUN=/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858
T=8
echo "== versions"
ssearch36 2>&1 | awk 'NR<=3' || true
seqkit version
seqkit split2 --help | awk '/by-part|round/'
echo "== inputs"
ls -la "$RUN/genome.clean.fa" "$RUN/consensuses.clean.fa" "$RUN"/genome.clean.fa.fai 2>&1 || true
CTG='NW@U@026647136.1'
if [[ ! -s ctg.fa ]]; then samtools faidx "$RUN/genome.clean.fa" "$CTG" > ctg.fa; fi
samtools faidx ctg.fa
awk '{print "contig", $1, $2}' ctg.fa.fai
awk '/^>/{print "query", substr($1,2)}' "$RUN/consensuses.clean.fa"
seqkit fx2tab -n -l "$RUN/consensuses.clean.fa"
# first query only for this test
awk '/^>/{n++} n==1' "$RUN/consensuses.clean.fa" > q1.fa
seqkit sliding -g -s 2000 -W 3000 ctg.fa > win.fa
awk '/^>/{n++} END{print "windows", n}' win.fa
awk 'NR<=1' win.fa
OPT="-g -3 -T $T -Q -n -z 3 -E 1e-6 -w 95 -W 70 -m 8C"
tm() { local s=$(date +%s.%N); "$@"; local e=$(date +%s.%N); awk -v s=$s -v e=$e -v n="$1" 'BEGIN{printf "time %.2f s\n", e-s}' >&2; }

echo "== T0 baseline: window file"
tm ssearch36 $OPT q1.fa win.fa 3 > t0.m8 2> t0.err
awk '/^[^#]/{n++} END{print "T0 rows", n+0}' t0.m8
awk '/^[^#]/' t0.m8 | awk 'NR<=3'

echo "== T1a stdin library '@'"
seqkit sliding -g -s 2000 -W 3000 ctg.fa | ssearch36 $OPT q1.fa @ 3 > t1a.m8 2> t1a.err || echo "T1a exit $?"
awk '/^[^#]/{n++} END{print "T1a rows", n+0}' t1a.m8
awk '/^[^#]/' t1a.m8 | awk 'NR<=3'
awk 'NR<=5' t1a.err

echo "== T1b stdin library '-'"
seqkit sliding -g -s 2000 -W 3000 ctg.fa | ssearch36 $OPT q1.fa - 3 > t1b.m8 2> t1b.err || echo "T1b exit $?"
awk '/^[^#]/{n++} END{print "T1b rows", n+0}' t1b.m8
awk '/^[^#]/' t1b.m8 | awk 'NR<=3'
awk 'NR<=5' t1b.err

echo "== T2 FIFO"
rm -f win.fifo; mkfifo win.fifo
( seqkit sliding -g -s 2000 -W 3000 ctg.fa > win.fifo ) &
ssearch36 $OPT q1.fa win.fifo 3 > t2.m8 2> t2.err || echo "T2 exit $?"
wait || true
rm -f win.fifo
awk '/^[^#]/{n++} END{print "T2 rows", n+0}' t2.m8
awk '/^[^#]/' t2.m8 | awk 'NR<=3'
awk 'NR<=5' t2.err

echo "== compare rows (columns 1,3-12) T0 vs T1a/T1b/T2"
for f in t1a t1b t2; do
  awk -F'\t' 'FNR==NR{if(/^[^#]/){k=$1; for(i=3;i<=12;i++) k=k"\t"$i; a[k]++}; next} /^[^#]/{k=$1; for(i=3;i<=12;i++) k=k"\t"$i; if(a[k]>0){a[k]--; same++} else diff++} END{for(k in a) left+=a[k]; print FILENAME, "same", same+0, "only_new", diff+0, "only_T0", left+0}' t0.m8 $f.m8
  awk -F'\t' '/^[^#]/{s[$2]++} END{for(k in s){n++}; print FILENAME, "distinct subject ids", n+0}' $f.m8
done

echo "== T3 @C: offset in window headers"
awk '/^>/{h=$1; s=h; sub(/.*_sliding:/,"",s); sub(/-.*/,"",s); print h " @C:" s; next} 1' win.fa > winC.fa
awk 'NR<=1' winC.fa
tm ssearch36 $OPT q1.fa winC.fa 3 > t3.m8 2> t3.err
awk '/^[^#]/{n++} END{print "T3 rows", n+0}' t3.m8
# T0 rows mapped to genome by hand (start of window - 1 added) vs T3 rows as printed
awk -F'\t' 'FNR==NR{if(/^[^#]/){s=$2; sub(/.*_sliding:/,"",s); sub(/-.*/,"",s); o=s-1; k=$2"\t"$3"\t"$7"\t"$8"\t"$9+o"\t"$10+o"\t"$12; a[k]++}; next} /^[^#]/{k=$2"\t"$3"\t"$7"\t"$8"\t"$9"\t"$10"\t"$12; if(a[k]>0){a[k]--; same++} else diff++} END{for(k in a) left+=a[k]; print "T3 vs T0+offset: same", same+0, "only_T3", diff+0, "only_T0", left+0}' t0.m8 t3.m8
awk '/^[^#]/' t3.m8 | awk 'NR<=3'
echo "done"
