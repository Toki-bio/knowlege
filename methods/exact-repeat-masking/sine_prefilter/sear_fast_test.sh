#!/bin/bash
# Owner 2026-12-13: "run sear fast mode on that chromosome". The real sear script, one hedgehog chromosome, every consensus
# of the run searched alone (as SINEderella step 1 does). Three runs:
#   fr = sear of branch fast-mode-2 (e20eb0b, 2026-11-01), --mode regular  (ssearch36 -z 11 every round)
#   ff = the same script, --mode fast  (fasta36 ktup 6 round 1, then one ssearch36 -z 1 round on the minus bank)
#   cur = sear of the run itself (b9228fc, 2026-12-09: ssearch36 -z 3 with its own shuffled cut, pieces of 25,000)
# fr vs ff differ only in the mode. Truth = the run's copies on this chromosome (T1) and those the plain ssearch36 rerun of
# the minimap2/LAST test finds (T2, ../sine_mm/full/truth_ss.bed). Work dir therioserver:/home/toki/tmp/sine_fast/<tag>.
set -euo pipefail
trap 'echo "ERR line $LINENO: $BASH_COMMAND" >&2' ERR
export LC_ALL=C
CHR=${CHR:-NC@U@080169.1}; TAG=${TAG:-full}; T=16
W=/home/toki/tmp/sine_fast/$TAG; mkdir -p $W; cd $W || exit 1
R=/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858; Q=$R/consensuses.clean.fa; G=$R/genome.clean.fa
export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH THREADS=$T
FS=/home/toki/SINEderella_fast_20261101/sear; CS=/home/toki/SINEderella_b9228fc/sear
samtools faidx $G "$CHR" > chr.fa
echo "chromosome $CHR $(awk '!/^>/{n+=length($0)}END{print n}' chr.fa) bp; $(which ssearch36 fasta36)"
awk '/^>/{f="q_" substr($1,2) ".fa"} {print > f}' $Q
ls q_*.fa | awk 'END{print NR " consensuses"}'
awk -F'\t' -v c="$CHR" 'BEGIN{OFS="\t"} $1==c{print $1,$2,$3,$4}' /home/toki/tmp/sine_prefilter/copies.tsv | sort -k2,2n > truth.bed
echo "truth copies T1: $(awk 'END{print NR}' truth.bed)"

run() { # $1 tag, $2 script, $3.. extra options
  local tg=$1 s=$2; shift 2; mkdir -p $tg; cd $tg
  ln -sf ../chr.fa chr.fa
  local t0=$(date +%s.%N)
  for q in ../q_*.fa; do "$s" "$@" "$q" chr.fa > log_$(basename $q .fa).txt 2>&1; done
  local t1=$(date +%s.%N); cd ..
  awk -v n="$tg" -v a=$t0 -v b=$t1 'BEGIN{printf "TIME %s %.1f s\n", n, b-a}' | tee -a times.txt
}
: > times.txt
run fr  $FS --mode regular
run ff  $FS --mode fast
run cur $CS

# loci per run: all consensuses' merged hits, chromosome name back to the genome's @U@ form, merged across consensuses
for tg in fr ff cur; do
  cat $tg/*-q_*.bed | awk -F'\t' 'BEGIN{OFS="\t"} {gsub(/_/,"@U@",$1); print $1,$2,$3}' | sort -k1,1 -k2,2n | bedtools merge -i - > loci_$tg.bed
  echo "$tg: $(cat $tg/*-q_*.bed | awk 'END{print NR}') merged hits over consensuses, $(awk 'END{print NR}' loci_$tg.bed) loci"
done
cp /home/toki/tmp/sine_mm/$TAG/truth_ss.bed truth_ss.bed 2>/dev/null || echo "no T2 file for $TAG"
cov() { bedtools coverage -a $1 -b $2 | awk -F'\t' -v l="$3" '{n++; if($NF>=0.8) y++} END{printf "%s %d of %d (%.4f)\n", l, y, n, y/n}'; }
echo; echo "== recall (copy/locus >= 80 % covered)"
for tg in fr ff cur; do
  cov truth.bed loci_$tg.bed "T1 by $tg:"
  if [ -s truth_ss.bed ]; then cov truth_ss.bed loci_$tg.bed "T2 by $tg:"; fi
done
cov loci_fr.bed loci_ff.bed "fr loci covered by ff:"
cov loci_ff.bed loci_fr.bed "ff loci covered by fr:"
cov loci_cur.bed loci_ff.bed "cur loci covered by ff:"
cov loci_cur.bed loci_fr.bed "cur loci covered by fr:"
echo "fr loci missed by ff (coverage < 0.8), first 20:"
bedtools coverage -a loci_fr.bed -b loci_ff.bed | awk -F'\t' '$NF<0.8' > fr_not_ff.tsv
awk 'NR<=20' fr_not_ff.tsv
echo; cat times.txt
echo DONE $(date)
