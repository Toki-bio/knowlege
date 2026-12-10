#!/bin/bash
# read-only look at the Sceloporus record on which the other session's plain TRF has run > 1 h: xrep2 tandem rows there
export LC_ALL=C
set -euo pipefail
W=/home/toki/tmp/xreptrf_agent; mkdir -p $W/sce; cd $W/sce || exit 1
export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
ls -la /home/toki/tmp/xreptrf/genomes/
G=$( (ls /home/toki/tmp/xreptrf/genomes/*.f*a 2>/dev/null || true) | awk '/GCA_023333645|rSceOcc|sce/' | head -1)
echo "genome: $G"
samtools faidx $G JALMGF010000098.1 > r.fa
/home/toki/tmp/xrep2/xrep2 -p 2 --tandem-only r.fa > x.bed 2> x.log
awk -F'\t' '$4=="tandem"{L=$3-$2; t+=L; c=($6<=6?"p1-6":($6<=20?"p7-20":($6<=100?"p21-100":"p>100"))); b[c]+=L; lo=($7<0.90?"id<0.90":"id>=0.90"); bl[c" "lo]+=L} END{print "tandem bp", t; for(k in b) print k, b[k]; for(k in bl) print k, bl[k]}' x.bed
echo "longest rows:"; awk -F'\t' '{print $0"\t"$3-$2}' x.bed | sort -k9,9nr | head -8
echo "other session's elapsed: $(ps -eo etimes,args | awk '/[J]ALMGF010000098|[t]rf_patched/ && $1>3600{print $1}' | head -1) s"
