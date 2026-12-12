#!/bin/bash
# Test 1 (owner "yes, run the per-copy cluster test"; ChatGPT review Test 1): chain k=12 exact query-word hits along the query
# diagonal (kclust.c), project each chain onto the whole consensus, and measure: clusters, candidate bases, and recall of the
# 1.79 M ssearch36 copies (copy >= 80 % covered by merged candidates). Work dir therioserver:/home/toki/tmp/sine_prefilter/.
set -euo pipefail
trap 'echo "ERR line $LINENO: $BASH_COMMAND" >&2' ERR
export PATH=/home/toki/tmp/satpipe_native_env/bin:$PATH LC_ALL=C
W=/home/toki/tmp/sine_prefilter; cd $W || exit 1
R=/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858; O=$R/step2/step2_output; Q=$R/consensuses.clean.fa; G=$R/genome.clean.fa
gcc -O2 -o kclust kclust.c
echo "== toy control (planted copies of consensus 1 at 0/5/10/20/30 %): clusters"
./kclust 12 $Q toy.fa 30 2>/dev/null | sort -k2,2n > toy_cl.bed; cat toy_cl.bed; echo "planted:"; cat toy.copies.tsv
awk 'BEGIN{OFS="\t"}{print $1,$2}' $G.fai > genome.sizes
awk -F'\t' 'BEGIN{OFS="\t"}{print $1,$2,$3,$4}' copies.tsv | sort -k1,1 -k2,2n > truth.bed
GB=$(awk '{s+=$2}END{print s}' genome.sizes)
for B in 15 40; do
  /usr/bin/time -f "kclust k12 band $B: wall=%e s rss=%M kb" ./kclust 12 $Q $G $B 2> kclust_b$B.log > cl_b$B.bed; cat kclust_b$B.log
  echo "== band $B: clusters by number of hits"
  awk -F'\t' '{n++; b=($6==1?"1":$6<=3?"2-3":$6<=10?"4-10":">10"); c[b]++} END{print "clusters", n; for(k in c) print "  hits", k, c[k]}' cl_b$B.bed
  for MIN in 1 2; do for F in 0 50 100; do
    awk -F'\t' -v m=$MIN 'BEGIN{OFS="\t"} $6>=m{print $1,$2,$3}' cl_b$B.bed | bedtools slop -i - -g genome.sizes -b $F | sort -k1,1 -k2,2n | bedtools merge -i - > cand.bed
    cb=$(awk '{s+=$3-$2}END{print s}' cand.bed)
    bedtools coverage -a truth.bed -b cand.bed > cov.tsv
    awk -F'\t' -v B=$B -v m=$MIN -v F=$F -v cb=$cb -v gb=$GB 'NR==FNR{s[$1]=$4; next}
      {r=($4 in s)?s[$4]+0:-1; b=(r<0?"unassigned":r>=0.8?">=0.8":r>=0.6?"0.6-0.8":r>=0.5?"0.5-0.6":"<0.5"); for(t=0;t<2;t++){k=(t?"all":b); n[k]++; if($NF>=0.8) y[k]++}}
      END{printf "band %d min_hits %d flank %d: candidate bases %.0f Mb (%.1f %% of genome); copies >= 80 %% covered:", B, m, F, cb/1e6, 100*cb/gb; for(k in n) printf " %s %.4f (%d)", k, y[k]/n[k], n[k]-y[k]; printf "\n"}' $O/sim_scores.tsv cov.tsv
    if [ $B = 15 ] && [ $MIN = 1 ] && [ $F = 50 ]; then
      echo "   missed copies (< 80 % covered) by exact 12-mer hits inside the copy (from the kscan run):"
      awk -F'\t' '$NF<0.8{print $4}' cov.tsv > missed.ids
      zcat hh_k12.copies.tsv.gz | awk -F'\t' 'NR==FNR{m[$1]=1; next} ($1 in m){c=($3==0?"no 12-mer hit":$3<3?"1-2 hits":"3+ hits"); n[c]++} END{for(k in n) print "     ", k, n[k]}' missed.ids -
      awk -F'\t' '$NF<0.8{b=($NF==0?"0":$NF<0.5?"0-0.5":"0.5-0.8"); n[b]++} END{for(k in n) print "      covered fraction", k, n[k]}' cov.tsv
    fi
  done; done
done
gzip -f cl_b15.bed cl_b40.bed; rm -f cov.tsv cand.bed
echo DONE $(date)
