#!/bin/bash
# Owner 2026-12-13: "run the minimap2 and LAST test on one chromosome". One hedgehog chromosome, same 2.5-kb / 500-bp windows
# as sear; truth = the sear (ssearch36) copies on that chromosome from the full run. Tools: ssearch36 (sear's command, control),
# fasta36 ktup 6 (round 1 of sear --mode fast), minimap2 roles swapped k9 w1 (best of the 2026-10-12 sweep), minimap2 -x sr as
# Qwen proposed, LAST with the chromosome indexed (2026-10 settings) and with the consensuses indexed.
# One acceptance rule for every tool: identity >= 65 % and consensus span >= 0.8 x consensus length, either in one HSP (rule A)
# or in hits of one consensus/strand merged within 50 bp on the genome (rule B). Recall = truth copy >= 80 % covered.
# Work dir therioserver:/home/toki/tmp/sine_mm/.
set -euo pipefail
trap 'echo "ERR line $LINENO: $BASH_COMMAND" >&2' ERR
export LC_ALL=C
W=/home/toki/tmp/sine_mm; mkdir -p $W; cd $W || exit 1
R=/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858; O=$R/step2/step2_output; Q=$R/consensuses.clean.fa; G=$R/genome.clean.fa
CHR=${CHR:-NC@U@080169.1}; T=16
SB=/home/toki/miniforge3/envs/sinederella/bin
if [ ! -x /home/toki/miniforge3/envs/last/bin/lastal ]; then
  /home/toki/miniforge3/bin/mamba create -y -q -n last -c conda-forge -c bioconda last > mamba.log 2>&1
fi
LB=/home/toki/miniforge3/envs/last/bin
echo "versions: fasta3 $(ls -d /home/toki/miniforge3/pkgs/fasta3-* | awk -F/ '{print $NF}') | minimap2 $(minimap2 --version) | $($LB/lastal --version)"

samtools faidx $G "$CHR" > chr.fa; samtools faidx chr.fa; samtools faidx $Q
CL=$(awk '{print $2}' chr.fa.fai); echo "chromosome $CHR length $CL"
printf "%s\t%s\n" "$CHR" "$CL" > chr.sizes
# windows 2500 bp, step 2000; name = chr:offset (0-based)
# windows via bedtools (an awk string of the whole chromosome is quadratic in mawk: stalled 1 h 43 min on 127 Mb)
bedtools makewindows -g chr.sizes -w 2500 -s 2000 | awk -F"\t" "\$3-\$2>=100" > win.bed
bedtools getfasta -fi chr.fa -bed win.bed | awk '/^>/{split(substr($0,2),a,":"); split(a[2],b,"-"); print ">" a[1] ":" b[1]; next} {print}' > win.fa
awk '/^>/{n++}END{print "windows", n}' win.fa
# split windows in pieces of 20,000 (ssearch36 lists only ~50,000 library sequences per query)
awk '/^>/{if(n%20000==0){f=sprintf("wpart%02d.fa", n/20000)} n++} {print > f}' win.fa
awk -F'\t' -v c="$CHR" 'BEGIN{OFS="\t"} $1==c{print $1,$2,$3,$4}' /home/toki/tmp/sine_prefilter/copies.tsv | sort -k2,2n > truth.bed
echo "truth copies on $CHR: $(awk 'END{print NR}' truth.bed)"

tm() { local name=$1; shift; local t0=$(date +%s.%N); "$@"; local t1=$(date +%s.%N); awk -v n="$name" -v a=$t0 -v b=$t1 'BEGIN{printf "TIME %s %.1f s\n", n, b-a}' | tee -a times.txt; }

run_ssearch() { : > ss.tab; for p in wpart*.fa; do $SB/ssearch36 -g -3 -T $T -Q -n -z 3 -E 1e-6 -w 95 -W 70 -m 8C $Q $p 3 >> ss.tab; done; }
run_fasta()   { : > fa.tab; for p in wpart*.fa; do $SB/fasta36 -g -3 -T $T -Q -n -z 3 -E 1e-6 -w 95 -W 70 -m 8C $Q $p 6 >> fa.tab; done; }
run_mmswap()  { minimap2 -t $T -k 9 -w 1 -c -N 50 --secondary=yes -p 0.1 -n 1 -m 20 -s 30 $Q win.fa 2>/dev/null > mmswap.paf; }
run_mmsr()    { minimap2 -t $T -x sr -k 13 -w 5 -N 50 -c chr.fa $Q 2>/dev/null > mmsr.paf; }
idx_lastg()   { $LB/lastdb -P$T chrdb chr.fa; }
run_lastg()   { $LB/lastal -P$T -E1e-3 -m 1000 -D 1e9 -f BlastTab chrdb $Q > lastg.tab; }
idx_lastc()   { $LB/lastdb -P$T consdb $Q; }
run_lastc()   { $LB/lastal -P$T -E1e-3 -m 1000 -D 1e9 -f BlastTab consdb win.fa > lastc.tab; }

: > times.txt
tm ssearch36 run_ssearch
tm fasta36_k6 run_fasta
tm minimap2_swap_k9w1 run_mmswap
tm minimap2_sr_qwen run_mmsr
tm lastdb_chr idx_lastg; tm lastal_chr run_lastg
tm lastdb_cons idx_lastc; tm lastal_cons run_lastc

# normalise to: chr gs ge cons strand pid cs ce clen   (gs 0-based, cs 1-based, cs<=ce)
QL=$Q.fai
blasttab() { # $1 file, $2 = "cq" (query=consensus, subject=window/chr) or "wq" (query=window, subject=consensus)
  awk -F'\t' -v m=$2 'BEGIN{OFS="\t"} NR==FNR{L[$1]=$2; next} /^#/||NF<12{next}
    { if(m=="cq"){c=$1; a1=$7; a2=$8; w=$2; b1=$9; b2=$10} else {w=$1; b1=$7; b2=$8; c=$2; a1=$9; a2=$10}
      st=((a1<=a2)==(b1<=b2))?"+":"-"; cs=(a1<a2?a1:a2); ce=(a1<a2?a2:a1); gs=(b1<b2?b1:b2)-1; ge=(b1<b2?b2:b1)
      n=split(w,x,":"); off=(n>1?x[n]:0); ch=(n>1?substr(w,1,length(w)-length(x[n])-1):w)
      print ch, off+gs, off+ge, c, st, $3, cs, ce, L[c] }' $QL $1; }
paf() { # $1 file, $2 = "wq" (query=window, target=consensus) or "cq" (query=consensus, target=chr)
  awk -F'\t' -v m=$2 'BEGIN{OFS="\t"} { pid=100*$10/$11
      if(m=="wq"){n=split($1,x,":"); off=x[n]; ch=substr($1,1,length($1)-length(x[n])-1); print ch, off+$3, off+$4, $6, $5, pid, $8+1, $9, $7}
      else {print $6, $8, $9, $1, $5, pid, $3+1, $4, $2} }' $1; }

blasttab ss.tab cq > n_ssearch36.tsv; blasttab fa.tab cq > n_fasta36_k6.tsv
paf mmswap.paf wq > n_minimap2_swap_k9w1.tsv; paf mmsr.paf cq > n_minimap2_sr_qwen.tsv
blasttab lastg.tab cq > n_LAST_chr_indexed.tsv; blasttab lastc.tab wq > n_LAST_cons_indexed.tsv

accept() { # $1 normalised file, $2 rule -> merged accepted loci on stdout
  if [ $2 = A ]; then
    awk -F'\t' 'BEGIN{OFS="\t"} $6>=65 && ($8-$7+1)>=0.8*$9 {print $1,$2,$3}' $1
  else
    sort -t$'\t' -k4,4 -k5,5 -k1,1 -k2,2n $1 | awk -F'\t' 'BEGIN{OFS="\t"}
      function out(){ if(k!="" && (qe-qs+1)>=0.8*ql && mp>=65) print ch,gs,ge }
      { key=$4 SUBSEP $5 SUBSEP $1
        if(key!=k || $2>ge+50){ out(); k=key; ch=$1; gs=$2; ge=$3; qs=$7; qe=$8; ql=$9; mp=$6 }
        else { if($3>ge) ge=$3; if($7<qs) qs=$7; if($8>qe) qe=$8; if($6>mp) mp=$6 } }
      END{ out() }'
  fi | sort -k1,1 -k2,2n | bedtools merge -i -
}
score() { # $1 truth bed, $2 accepted bed, $3 label -> recall line
  bedtools coverage -a $1 -b $2 > cov.tsv
  awk -F'\t' -v t="$3" 'NR==FNR{s[$1]=$4; next}
    {v=($4 in s)?s[$4]+0:-1; b=(v<0?"unassigned":v>=0.8?">=0.8":v>=0.6?"0.6-0.8":v>=0.5?"0.5-0.6":"<0.5"); for(i=0;i<2;i++){k=(i?"all":b); n[k]++; if($NF>=0.8) y[k]++}}
    END{printf "%s | all %.4f", t, y["all"]/n["all"]; split(">=0.8 0.6-0.8 0.5-0.6 <0.5 unassigned",o," "); for(j=1;j<=5;j++) if(n[o[j]]) printf " | %s %.4f (n %d)", o[j], y[o[j]]/n[o[j]], n[o[j]]; printf "\n"}' $O/sim_scores.tsv cov.tsv
}
# fair truth: the sear copies that the ssearch36 rerun itself finds on these windows under rule B
accept n_ssearch36.tsv B > acc_ss.bed
bedtools coverage -a truth.bed -b acc_ss.bed | awk -F'\t' 'BEGIN{OFS="\t"} $NF>=0.8{print $1,$2,$3,$4}' > truth_ss.bed
echo
echo "== recall (copy >= 80 % covered by accepted loci), by sim_ratio bin. T1 = all $(awk 'END{print NR}' truth.bed) sear copies on $CHR;"
echo "   T2 = the $(awk 'END{print NR}' truth_ss.bed) of them the ssearch36 rerun finds (rule B). extra = accepted loci touching no sear copy"
for f in n_*.tsv; do
  tool=${f#n_}; tool=${tool%.tsv}
  for rule in A B; do
    accept $f $rule > acc.bed
    nl=$(awk 'END{print NR}' acc.bed); ex=$(bedtools intersect -v -a acc.bed -b truth.bed | awk 'END{print NR}')
    score truth.bed acc.bed "$(printf '%-20s %s T1 loci %d extra %d' $tool $rule $nl $ex)"
    score truth_ss.bed acc.bed "$(printf '%-20s %s T2' $tool $rule)"
  done
done
rm -f acc.bed cov.tsv
echo; cat times.txt
echo DONE $(date)
