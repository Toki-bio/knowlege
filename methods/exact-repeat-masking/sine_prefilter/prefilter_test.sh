#!/bin/bash
# Recall of an exact query-word SINE prefilter on the hedgehog bank11c copies (owner 2026-12-12: "yes, run the recall test on hedgehog copies").
# Truth: every copy SINEderella (ssearch36) found, step2_output/loci_verdict.tsv (1.79 M, all verdicts); divergence proxy sim_ratio
# (sim_scores.tsv: copy score vs its consensus / consensus self score; divergence AND truncation). Query: the 8 bank11c consensuses.
# Work dir therioserver:/home/toki/tmp/sine_prefilter/
set -euo pipefail
trap 'echo "ERR line $LINENO: $BASH_COMMAND" >&2' ERR
export PATH=/home/toki/tmp/satpipe_native_env/bin:$PATH LC_ALL=C
W=/home/toki/tmp/sine_prefilter; cd $W || exit 1
R=/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858; O=$R/step2/step2_output; Q=$R/consensuses.clean.fa; G=$R/genome.clean.fa
gcc -O2 -o kscan kscan.c
echo "== toy control: copies of the first consensus at 0/5/10/20/30 % substitutions (expect hits falling with divergence, 0 % = len-K+1)"
python3 toy.py $Q toy.fa toy.copies.tsv
for k in 12 16 32; do ./kscan $k $Q toy.fa toy.copies.tsv 2500 toy_k$k 2>/dev/null; echo "k=$k: $(awk '{printf "%s:%s ", $1, $3}' toy_k$k.copies.tsv) | random windows hits: $(awk '$4==0{s+=$3; n++} END{printf "%.2f per window", s/n}' toy_k$k.windows.tsv)"; done
cut -f1-4 /home/toki/tmp/xrep_bank11c/copies.bed > copies.tsv
echo "copies $(wc -l < copies.tsv); genome records $(wc -l < $G.fai)"
printf '%s\n' 12 14 16 20 24 32 | xargs -P 6 -I{} sh -c "/usr/bin/time -f 'k={} wall=%e s rss=%M kb' ./kscan {} $Q $G copies.tsv 2500 hh_k{} 2> hh_k{}.log; cat hh_k{}.log"
echo "== recall of copies by sim_ratio bin: share of copies with >= 1 / 2 / 3 / 5 exact query-word hits"
for k in 12 14 16 20 24 32; do
  awk -F'\t' -v k=$k 'FNR==NR{s[$1]=$4; next} FILENAME~/loci/{if(FNR>1) v[$1]=$4; next}
    {r=($1 in s)?s[$1]+0:-1; b=(r<0?"g_unassigned":r>=0.9?"a>=0.9":r>=0.8?"b0.8-0.9":r>=0.7?"c0.7-0.8":r>=0.6?"d0.6-0.7":r>=0.5?"e0.5-0.6":"f<0.5");
     for(t=0;t<2;t++){ key=(t?"all":b); n[key]++; if($3>=1)a1[key]++; if($3>=2)a2[key]++; if($3>=3)a3[key]++; if($3>=5)a5[key]++ } }
    END{for(key in n) printf "k=%d\t%s\t%d\t%.3f\t%.3f\t%.3f\t%.3f\n", k, key, n[key], a1[key]/n[key], a2[key]/n[key], a3[key]/n[key], a5[key]/n[key]}' \
    $O/sim_scores.tsv $O/loci_verdict.tsv hh_k$k.copies.tsv | sort -t$'\t' -k2,2
done | awk 'BEGIN{print "k\tsim_bin\tcopies\tge1\tge2\tge3\tge5"}1' | tee recall_by_sim.tsv
echo "== windows (2.5 kb, non-overlapping): share passed at >= 1/2/3/5 hits; window recall = passed among windows with a copy; empty passed = windows with no copy that pass"
for k in 12 14 16 20 24 32; do
  awk -F'\t' -v k=$k '{n++; c+=$4; for(i=1;i<=4;i++){t=(i==1?1:i==2?2:i==3?3:5); if($3>=t){p[i]++; if($4)pc[i]++; else pe[i]++}}}
    END{for(i=1;i<=4;i++){t=(i==1?1:i==2?2:i==3?3:5); printf "k=%d\t>=%d\twindows %d\twith_copy %d\tpassed %.3f\twindow_recall %.3f\tempty_passed %d (%.4f of empty)\n", k, t, n, c, p[i]/n, pc[i]/c, pe[i], pe[i]/(n-c)}}' hh_k$k.windows.tsv
done | tee windows.tsv
rm -f hh_k*.windows.tsv.gz; gzip -f hh_k*.windows.tsv hh_k*.copies.tsv
echo DONE $(date)
