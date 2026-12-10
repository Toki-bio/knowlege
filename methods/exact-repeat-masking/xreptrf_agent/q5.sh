#!/bin/bash
# gprof call counts (patched -pg build) on: real (TTCC)n 32 kb, synthetic pure GGAA 42 kb, CLsat1 32 kb control
set -euo pipefail
W=/home/toki/tmp/xreptrf_agent; cd $W/q4 || exit 1
export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
PG=/home/toki/tmp/trf_study/build_patched/src/trf_patched_pg
G=/home/toki/satpipe_darevskia/genomes/GCA_032766555.1_D.uni.pHiFi.1.0_genomic.fna
samtools faidx $G JAWDKN010000253.1:1-32000 | awk 'NR==1{print ">ctl253_32k";next}{print}' > fa/ctl253_32k.fa
uptime
for s in p251_32k syn_d0 ctl253_32k; do
 d=$W/q5/$s; mkdir -p $d; cd $d || exit 1
 t0=$(date +%s.%N)
 timeout 1200 $PG $W/q4/fa/$s.fa 2 7 7 80 10 50 2000 -h -ngs > out.ngs 2>/dev/null || true
 echo "== $s wall $(awk -v a=$t0 -v b=$(date +%s.%N) 'BEGIN{printf "%.1f",b-a}') load $(awk '{print $1}' /proc/loadavg)"
 gprof -b $PG gmon.out 2>/dev/null > full.txt || true
 awk 'NR<=14' full.txt
 cd $W/q4
done
