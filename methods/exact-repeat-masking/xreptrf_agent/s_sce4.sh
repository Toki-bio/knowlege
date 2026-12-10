#!/bin/bash
# Sceloporus: the two halves of the period-10 array region, patched TRF, 2 jobs, timeout 3600 s
set -uo pipefail
W=/home/toki/tmp/xreptrf_agent/sce; cd $W || exit 1
export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
TRF=/home/toki/tmp/trf_study/build_patched/src/trf_patched
samtools faidx r.fa JALMGF010000098.1:1168879-2569590 | awk 'NR==1{print ">h1";next}{print}' > fa/h1.fa
samtools faidx r.fa JALMGF010000098.1:2569591-4010459 | awk 'NR==1{print ">h2";next}{print}' > fa/h2.fa
one(){ n=$1; d=$W/out/$n.patched; mkdir -p $d; cd $d || exit 1; l=$(awk '{print $1}' /proc/loadavg); t0=$(date +%s.%N)
 timeout 3600 $TRF $W/fa/$n.fa 2 7 7 80 10 50 2000 -h -ngs > r.ngs 2>/dev/null; rc=$?; t1=$(date +%s.%N)
 echo -e "$n\tpatched\t$(awk -v a=$t0 -v b=$t1 'BEGIN{printf "%.1f",b-a}')\trc=$rc\trows=$(awk '!/^@/ && NF>=14' r.ngs | wc -l)\tload_start=$l\tload_end=$(awk '{print $1}' /proc/loadavg)" >> $W/times1.tsv; }
one h1 & one h2 & wait
echo done
