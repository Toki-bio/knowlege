#!/bin/bash
# gprof (patched -pg build) on the 256 kb and 512 kb pieces of the Sceloporus period-10 array, 2 jobs
set -uo pipefail
W=/home/toki/tmp/xreptrf_agent/sce; PG=/home/toki/tmp/trf_study/build_patched/src/trf_patched_pg
one(){ d=$W/gprof/$1; mkdir -p $d; cd $d || exit 1; t0=$(date +%s.%N)
 timeout 1500 $PG $W/fa/$1.fa 2 7 7 80 10 50 2000 -h -ngs > out.ngs 2>/dev/null
 echo "== $1.wall $(awk -v a=$t0 -v b=$(date +%s.%N) 'BEGIN{printf "%.1f",b-a}') load $(awk '{print $1}' /proc/loadavg)" > head.txt
 gprof -b -p $PG gmon.out 2>/dev/null | awk 'NR<=12' >> head.txt; }
one a256k & one a512k & wait
cat $W/gprof/a256k/head.txt $W/gprof/a512k/head.txt
