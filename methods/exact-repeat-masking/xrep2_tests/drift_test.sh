#!/bin/bash
# Drift-array toy (gen3.py: gen2 families + long-unit drift arrays, seeded background): xrep2 vs xrep2c vs xrep2d.
# Work dir therioserver:/home/toki/tmp/xrep2d/drift/. Owner 2026-12-12 "run ... the drift arrays".
set -euo pipefail
trap 'echo "ERR line $LINENO: $BASH_COMMAND" >&2' ERR
export PATH=/home/toki/tmp/satpipe_native_env/bin:$PATH LC_ALL=C
mkdir -p /home/toki/tmp/xrep2d/drift; cd /home/toki/tmp/xrep2d/drift || exit 1
python3 --version
python3 ../gen3.py 1e8 1 toy3.fa; python3 ../gen3.py 1e8 1 toy3b.fa; cmp toy3.fa toy3b.fa && echo "gen3 reproducible"; rm -f toy3b.fa toy3b.fa.truth.bed
X1=/home/toki/tmp/xrep2/xrep2; XC=../xrep2c; XD=../xrep2d
for v in old c d; do X=$X1; [ $v = c ] && X=$XC; [ $v = d ] && X=$XD
  $X -p 8 toy3.fa > toy3.$v.bed 2>/dev/null; bash /home/toki/tmp/xrep2/eval2.sh toy3.fa.truth.bed toy3.$v.bed > ev.$v.txt; done
echo "== precision"; for v in old c d; do echo "$v $(awk '/tandem_precision/' ev.$v.txt)"; done
echo "== per drift / P1000 array: family truth_p truth_units | xrep2: called_p units ident/frac overlap | xrep2c | xrep2d"
for v in old c d; do awk -v v=$v 'f && ($1~/^[WJ]/ || $1~/^P1000/){print $1"\t"v"\t"$4"\t"$5"\t"$6"\t"$7"\t"$2"\t"$3} /^== period/{f=1}' ev.$v.txt; done | sort -k1,1 -k2,2 | awk -F'\t' '{k=$1; if(k!=pk && pk!="") print line; if(k!=pk) line=k" p"$7" n"$8; line=line" | "$2": "$3" "$4" "$5" "$6; pk=k} END{print line}'
echo "== recall_tandem by family group (bp-weighted)"; for v in old c d; do awk -v v=$v 'NR>1 && $2~/^[WJ]/{split($2,a,"_"); g=a[1]; L[g]+=$3; R[g]+=$3*$5} END{for(g in L) printf "%s %s %.3f\n", v, g, R[g]/L[g]}' ev.$v.txt | sort; done
echo DONE $(date)
