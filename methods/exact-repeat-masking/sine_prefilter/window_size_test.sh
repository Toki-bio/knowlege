#!/bin/bash
# Owner 2026-12-13 "yes": do shorter windows cut ssearch36's re-alignment time on the hedgehog, with the same loci?
# Chromosome NC_080169.1, the 8 consensuses in one call per part of 20,000 windows, sear's ssearch36 command, 16 threads.
# Windows: 2.5 kb / 500-bp overlap (sear now), 1 kb / 300-bp overlap (2026-10 lizard test), 1 kb / 500-bp overlap.
# Same acceptance as mm_last_test.sh: rule A (one HSP, id >= 65, >= 0.8 consensus) and rule B (hits of one consensus and
# strand merged within 50 bp). Work dir therioserver:/home/toki/tmp/sine_win/.
set -euo pipefail
trap 'echo "ERR line $LINENO: $BASH_COMMAND" >&2' ERR
export LC_ALL=C PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
R=/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858; Q=$R/consensuses.clean.fa; O=$R/step2/step2_output
CHR=${CHR:-NC@U@080169.1}; W=/home/toki/tmp/sine_win/${TAG:-full}; mkdir -p $W; cd $W || exit 1
samtools faidx $R/genome.clean.fa "$CHR" > chr.fa; samtools faidx chr.fa; samtools faidx $Q
awk '{print $1"\t"$2}' chr.fa.fai > g
awk -F'\t' -v c="$CHR" 'BEGIN{OFS="\t"} $1==c{print $1,$2,$3,$4}' /home/toki/tmp/sine_prefilter/copies.tsv | sort -k2,2n > truth.bed
echo "chromosome $CHR $(awk '{print $2}' g) bp; truth copies $(awk 'END{print NR}' truth.bed)"

blasttab() { awk -F'\t' 'BEGIN{OFS="\t"} NR==FNR{L[$1]=$2; next} /^#/||NF<12{next}
    { st=(($7<=$8)==($9<=$10))?"+":"-"; cs=($7<$8?$7:$8); ce=($7<$8?$8:$7); gs=($9<$10?$9:$10)-1; ge=($9<$10?$10:$9)
      n=split($2,x,":"); off=x[n]; ch=substr($2,1,length($2)-length(x[n])-1)
      print ch, off+gs, off+ge, $1, st, $3, cs, ce, L[$1] }' $Q.fai $1; }
accept() { if [ $2 = A ]; then awk -F'\t' 'BEGIN{OFS="\t"} $6>=65 && ($8-$7+1)>=0.8*$9 {print $1,$2,$3}' $1
  else sort -t$'\t' -k4,4 -k5,5 -k1,1 -k2,2n $1 | awk -F'\t' 'BEGIN{OFS="\t"}
      function out(){ if(k!="" && (qe-qs+1)>=0.8*ql && mp>=65) print ch,gs,ge }
      { key=$4 SUBSEP $5 SUBSEP $1
        if(key!=k || $2>ge+50){ out(); k=key; ch=$1; gs=$2; ge=$3; qs=$7; qe=$8; ql=$9; mp=$6 }
        else { if($3>ge) ge=$3; if($7<qs) qs=$7; if($8>qe) qe=$8; if($6>mp) mp=$6 } } END{ out() }'
  fi | sort -k1,1 -k2,2n | bedtools merge -i -; }
cov() { bedtools coverage -a $1 -b $2 | awk -F'\t' -v l="$3" '{n++; if($NF>=0.8) y++} END{printf "%s %d of %d (%.4f)\n", l, y, n, y/n}'; }

VARS=${VARS:-2500:2000 1000:700 1000:500}; set -- $VARS; BASE=w${1%:*}s${1#*:}
for v in $VARS; do
  w=${v%:*}; s=${v#*:}; tg=w${w}s${s}
  bedtools makewindows -g g -w $w -s $s | awk -F'\t' '$3-$2>=100' > $tg.bed
  bedtools getfasta -fi chr.fa -bed $tg.bed | awk '/^>/{split(substr($0,2),a,":"); split(a[2],b,"-"); print ">" a[1] ":" b[1]; next} {print}' > $tg.fa
  rm -f part_*.fa; awk '/^>/{if(n%20000==0){f=sprintf("part_%03d.fa", n/20000)} n++} {print > f}' $tg.fa
  bp=$(awk '!/^>/{n+=length($0)}END{print n}' $tg.fa)
  t0=$(date +%s.%N)
  for p in part_*.fa; do ssearch36 -g -3 -T 16 -Q -n -z 3 -E 1e-6 -w 95 -W 70 -m 8C $Q $p 3; done > $tg.tab
  t1=$(date +%s.%N)
  awk -v n=$tg -v a=$t0 -v b=$t1 -v w=$(awk 'END{print NR}' $tg.bed) -v bp=$bp 'BEGIN{printf "TIME %s %.1f s (%d windows, %.0f Mb searched)\n", n, b-a, w, bp/1e6}' | tee -a times.txt
  echo "  alignment rows: $(awk '!/^#/ && NF>=12' $tg.tab | awk 'END{print NR}')"
  blasttab $tg.tab > n_$tg.tsv
  for r in A B; do accept n_$tg.tsv $r > acc_${tg}_$r.bed; echo "  rule $r loci: $(awk 'END{print NR}' acc_${tg}_$r.bed)"; done
  rm -f part_*.fa $tg.fa
done
# fair truth from the base run (first of VARS)
cov truth.bed acc_${BASE}_B.bed "T1 by base B:"
bedtools coverage -a truth.bed -b acc_${BASE}_B.bed | awk -F'\t' 'BEGIN{OFS="\t"} $NF>=0.8{print $1,$2,$3,$4}' > truth_ss.bed
for tg in $(for v in ${VARS#* }; do echo w${v%:*}s${v#*:}; done); do
  for r in A B; do
    cov truth_ss.bed acc_${tg}_$r.bed "T2 ($(awk 'END{print NR}' truth_ss.bed)) by $tg $r:"
    cov acc_${BASE}_$r.bed acc_${tg}_$r.bed "base $r loci kept by $tg:"
    cov acc_${tg}_$r.bed acc_${BASE}_$r.bed "$tg $r loci kept by base:"
  done
done
rm -f chr.fa chr.fa.fai
echo; cat times.txt; echo DONE $(date)
