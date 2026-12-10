#!/bin/bash
# Look (read only) at the other session's long TRF process; then the scheduling simulation (32 slots).
export LC_ALL=C
set -euo pipefail
W=/home/toki/tmp/xreptrf_agent; cd $W || exit 1
S=/home/toki/tmp/xreptrf
echo "== other job (read only)"
cat $S/rep.log 2>/dev/null || true
for p in $(ps -eo pid,etimes,args | awk '/[t]rf_patched/ && $2>600{print $1}'); do d=$(readlink /proc/$p/cwd); echo "pid $p cwd $d etime $(ps -o etimes= -p $p)"; awk 'NR==1{print "header:",$0} !/^>/{n+=length($0)} END{print "bp", n}' $d/r.fa; done
# simulator: input lines "name seconds" in start order; P slots; prints wall
sim(){ awk -v P=$1 '{best=1; for(i=2;i<=P;i++) if(f[i]<f[best]) best=i; f[best]+=$2} END{m=0; for(i=1;i<=P;i++) if(f[i]>m)m=f[i]; printf "%.0f", m}'; }
for g in dar eeu; do
 B=$S/${g}_b/times.tsv; F=$S/${g}_full/times.tsv
 echo "== $g"
 echo "check: plain TRF, longest first, 32 slots, simulated wall $(sort -k2,2nr $F | awk '{print $1,$3}' | sim 32) s (measured wall: dar 262, eeu 476)"
 echo "design B as run: longest first $(sort -k2,2nr $B | awk '{print $1,$3}' | sim 32) s; slowest-first (oracle order) $(sort -k3,3nr $B | awk '{print $1,$3}' | sim 32) s; CPU/32 $(awk '{s+=$3}END{printf "%.0f",s/32}' $B) s"
 # predicted cost from xrep2 rows only (available before TRF): 2 s/Mb of record + 0.8 s/kb of unsettled tandem rows with period <= 6 and ident < 0.90
 awk -F'\t' '$4=="tandem" && $6<=6 && $7<0.90{b[$1]+=$3-$2} END{for(c in b) print c"\t"b[c]}' $S/${g}_b/xrep2_tandem.bed > pred_short_$g.tsv
 awk -F'\t' 'NR==FNR{b[$1]=$2;next}{print $1, $3, $2*2e-6 + (b[$1]+0)*0.8e-3}' pred_short_$g.tsv $B | sort -k3,3gr | awk '{print $1,$2}' > ord_pred_$g.txt
 echo "design B, ordered by predicted cost: $(sim 32 < ord_pred_$g.txt) s"
 if [ -s s1_$g/run/times.tsv ]; then
  awk 'NR==FNR{t[$1]=$3;next}{if($1 in t)$3=t[$1]; print}' s1_$g/run/times.tsv $B > times_s1_$g.tsv
  echo "solution 1 (short-period settle) CPU $(awk '{s+=$3}END{printf "%.0f",s}' times_s1_$g.tsv) s (design B $(awk '{s+=$3}END{printf "%.0f",s}' $B)); longest first $(sort -k2,2nr times_s1_$g.tsv | awk '{print $1,$3}' | sim 32) s; oracle order $(sort -k3,3nr times_s1_$g.tsv | awk '{print $1,$3}' | sim 32) s; slowest record $(sort -k3,3nr times_s1_$g.tsv | head -1)"
 fi
done
