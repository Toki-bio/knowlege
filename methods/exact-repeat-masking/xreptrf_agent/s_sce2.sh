#!/bin/bash
# Sceloporus JALMGF010000098.1: TRF time vs piece length inside the period-10 array; stock vs patched; sequence look
export LC_ALL=C
set -euo pipefail
trap 'echo "ERR line $LINENO" >&2' ERR
W=/home/toki/tmp/xreptrf_agent/sce; cd $W || exit 1
export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
samtools faidx r.fa
mkdir -p fa out
cut(){ samtools faidx r.fa JALMGF010000098.1:$1-$2 | awk -v n=$3 'NR==1{print ">"n;next}{print}' > fa/$3.fa; }
for k in 128 256 512 960; do cut 1600001 $((1600000+k*1000)) a${k}k; done
run(){ n=$1; b=$2; tag=$3; d=$W/out/$n.$tag; mkdir -p $d; cd $d || exit 1
 l=$(awk '{print $1}' /proc/loadavg); t0=$(date +%s.%N)
 timeout 1200 $b $W/fa/$n.fa 2 7 7 80 10 50 2000 -h -ngs > r.ngs 2>/dev/null; rc=$?
 t1=$(date +%s.%N)
 echo -e "$n\t$tag\t$(awk -v a=$t0 -v b=$t1 'BEGIN{printf "%.1f",b-a}')\trc=$rc\trows=$(awk '!/^@/ && NF>=14' r.ngs | wc -l)\tload_start=$l\tload_end=$(awk '{print $1}' /proc/loadavg)" >> $W/times1.tsv; }
export -f run; export W
P=/home/toki/tmp/trf_study/build_patched/src/trf_patched
STOCK=/home/toki/tmp/trf_study/build/trf_o2
echo "stock binary: $STOCK"
{ for n in a128k a256k a512k a960k; do echo "$n $P patched"; done
  for n in a128k a256k; do echo "$n $STOCK stock"; done; } > jobs2.txt
set +e
xargs -P 6 -L 1 bash -c 'run "$@"' _ < jobs2.txt
echo done
