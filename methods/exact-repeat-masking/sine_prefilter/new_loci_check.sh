#!/bin/bash
# Are the loci found with 1-kb windows but not with 2.5-kb windows real? Each such locus (+-50 bp) is searched alone with
# the same ssearch36 command; pass = one HSP id >= 65 and >= 0.8 consensus length (rule A) or rule B on its own hits.
# Control: the same for 1,608 random 2.5-kb loci (found by both). Run in therioserver:/home/toki/tmp/sine_win/full/.
set -euo pipefail
export LC_ALL=C PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
R=/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858; Q=$R/consensuses.clean.fa
cd /home/toki/tmp/sine_win/full || exit 1
samtools faidx $Q
samtools faidx $R/genome.clean.fa NC@U@080169.1 > chr.fa; samtools faidx chr.fa
n=$(awk 'END{print NR}' new.bed)
awk -F'\t' 'BEGIN{srand(7)} {print rand() "\t" $0}' acc_w2500s2000_B.bed | sort -k1,1g | awk -v n=$n 'NR<=n' | cut -f2- | sort -k1,1 -k2,2n > ctrl.bed
for set in new ctrl; do
  awk -F'\t' 'BEGIN{OFS="\t"}{s=$2-50; if(s<0)s=0; print $1,s,$3+50}' $set.bed > $set.slop.bed
  bedtools getfasta -fi chr.fa -bed $set.slop.bed > $set.fa
  ssearch36 -g -3 -T 16 -Q -n -z 3 -E 1e-6 -w 95 -W 70 -m 8C $Q $set.fa 3 > $set.tab
  awk -F'\t' 'NR==FNR{L[$1]=$2; next} /^#/||NF<12{next} {s=$2; if($3>=65 && ($8-$7+1)>=0.8*L[$1]) a[s]=1; h[s]=1} END{for(s in h){nh++; if(s in a) na++} printf "%s: %d loci, %d with any hit, %d pass one-HSP rule A\n", set, n, nh, na}' set=$set n=$(awk 'END{print NR}' $set.bed) $Q.fai $set.tab
done
rm -f chr.fa chr.fa.fai new.fa ctrl.fa
