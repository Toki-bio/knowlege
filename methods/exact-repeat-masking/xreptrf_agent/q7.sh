#!/bin/bash
# Solution 1: extra settle rule for short periods (period <= 6, ident >= 0.75, frac >= 0.98, len >= 5000, units >= 5).
# TRF rerun only on records whose settled set changes; xrep2 rows reused from the design-B runs.
export LC_ALL=C
set -euo pipefail
trap 'echo "ERR line $LINENO" >&2' ERR
W=/home/toki/tmp/xreptrf_agent; cd $W || exit 1
export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
S=/home/toki/tmp/xreptrf
export SET_SHORT_P=6 SET_SHORT_IDENT=0.75 SET_SHORT_FRAC=0.98
for g in dar eeu; do
 [ $g = dar ] && G=/home/toki/satpipe_darevskia/genomes/GCA_032766555.1_D.uni.pHiFi.1.0_genomic.fna || G=/home/toki/tmp/gymnure_keratin/genomes/EEU_pri.fa
 O=$W/s1_$g; mkdir -p $O; : > $O/none.txt
 XREP2_BED=$S/${g}_b/xrep2_tandem.bed RECS=$O/none.txt bash $W/xrep_trf_agent.sh $G $O/pre 8 > $O/pre.log 2>&1 || true   # fails at the end on an empty record list; settled.bed is written before that
 # records whose settled rows differ from the design-B run
 awk 'BEGIN{OFS="\t"}{print $1,$2,$3}' $O/pre/settled.bed | sort > $O/new.s
 awk 'BEGIN{OFS="\t"}{print $1,$2,$3}' $S/${g}_b/settled.bed | sort > $O/old.s
 comm -3 $O/new.s $O/old.s | awk '{print $1}' | sort -u > $O/recs.txt
 echo "$g changed records: $(wc -l < $O/recs.txt)  load $(awk '{print $1}' /proc/loadavg)  $(date)"
 t0=$(date +%s)
 XREP2_BED=$S/${g}_b/xrep2_tandem.bed RECS=$O/recs.txt bash $W/xrep_trf_agent.sh $G $O/run 8 > $O/run.log 2>&1
 echo "$g wall $(( $(date +%s)-t0 )) s (8 jobs) load $(awk '{print $1}' /proc/loadavg)  $(date)"
done
echo done
