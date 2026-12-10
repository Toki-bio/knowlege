#!/bin/bash
# Q2: time patched TRF on prefixes/windows of slow records, maxperiod variants, synthetic (GGAA)n at known divergence, control.
# Output: q4/times.tsv  (case seconds bp trf_rows load1)
set -euo pipefail
trap 'echo "ERR line $LINENO" >&2' ERR
W=/home/toki/tmp/xreptrf_agent; cd $W || exit 1
E=$( (ls -d /home/toki/miniforge3/envs/sinederella) | head -1); export PATH=$E/bin:$PATH
G=/home/toki/satpipe_darevskia/genomes/GCA_032766555.1_D.uni.pHiFi.1.0_genomic.fna
TRF=/home/toki/tmp/trf_study/build_patched/src/trf_patched
mkdir -p q4/fa q4/out; cd q4 || exit 1
one(){ samtools faidx $G "$1" | awk -v n="$2" 'NR==1{print ">"n;next}{print}' > fa/$2.fa; }
sub(){ samtools faidx $G "$1:$2-$3" | awk -v n="$4" 'NR==1{print ">"n;next}{print}' > fa/$4.fa; }
# 251.1 prefixes
for k in 8 16 32 64; do sub JAWDKN010000251.1 1 $((k*1000)) p251_${k}k; done
one JAWDKN010000251.1 p251_128k
# 180.1 windows of 32 kb
for i in 0 1 2 3 4 5 6 7; do s=$((i*32000+1)); e=$(( (i+1)*32000 )); [ $e -gt 258478 ] && e=258478; sub JAWDKN010000180.1 $s $e w180_$i; done
# control: CLsat1 scaffold of similar size
one JAWDKN010000253.1 ctl253
# synthetic: 5 kb random + 32 kb GGAA at divergence d (substitutions) + 5 kb random
for d in 0 5 10 15 20 25; do
 awk -v d=$d -v seed=$((100+d)) 'BEGIN{srand(seed); split("ACGT",B,""); u="GGAA"; s="";
   for(i=0;i<5000;i++) s=s B[int(rand()*4)+1];
   for(i=0;i<32000;i++){c=substr(u,i%4+1,1); if(rand()*100<d){do{x=B[int(rand()*4)+1]}while(x==c); c=x}; s=s c}
   for(i=0;i<5000;i++) s=s B[int(rand()*4)+1];
   print ">syn_ggaa_d" d; for(i=1;i<=length(s);i+=80) print substr(s,i,80)}' > fa/syn_d$d.fa
done
# jobs: name trf-args
: > jobs.txt
for f in fa/*.fa; do n=$(basename $f .fa); echo "$n 2000" >> jobs.txt; done
for m in 500 100; do echo "p251_32k $m" >> jobs.txt; done
run(){ n=$1; m=$2; cd /home/toki/tmp/xreptrf_agent/q4/out || exit 1; mkdir -p $n.$m; cd $n.$m || exit 1
 l=$(awk '{print $1}' /proc/loadavg); t0=$(date +%s.%N)
 timeout 1500 $TRF ../../fa/$n.fa 2 7 7 80 10 50 $m -h -ngs > r.ngs 2>/dev/null || true
 t1=$(date +%s.%N)
 echo -e "$n\t$m\t$(awk -v a=$t0 -v b=$t1 'BEGIN{printf "%.1f",b-a}')\t$(awk '!/^>/{n+=length($0)}END{print n}' ../../fa/$n.fa)\t$(awk '!/^@/ && NF>=14' r.ngs | wc -l)\t$l\t$(awk '{print $1}' /proc/loadavg)" >> ../../times.tsv; }
export -f run; export TRF
: > times.tsv
xargs -P 6 -L 1 bash -c 'run "$@"' _ < jobs.txt
echo done
