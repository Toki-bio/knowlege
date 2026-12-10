#!/bin/bash
set -euo pipefail
W=/home/toki/tmp/xreptrf_agent; mkdir -p $W; cd $W || exit 1
S=/home/toki/tmp/xreptrf
echo "== load"; uptime; nproc
ls -la $S $S/dar_full $S/dar_b $S/eeu_full | head -60
for g in dar eeu; do
 echo "== $g top 15 times (full | b)"
 head -15 $S/${g}_full/times.tsv
 echo "--"; head -15 $S/${g}_b/times.tsv
 echo "== $g totals: n, sum len, sum sec"
 awk '{n++; L+=$2; s+=$3} END{print n, L, s, s/L*1e3" s/kb"}' $S/${g}_full/times.tsv
done
