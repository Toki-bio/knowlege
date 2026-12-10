#!/bin/bash
# xrep_trf_compare.sh FULL_DIR B_DIR : how much of plain TRF (MODE=full) the two-pass output (design B) keeps
set -euo pipefail
F=$1/tandem.tsv; B=$2/tandem.tsv
mg(){ cut -f1-3 "$1" | sort -k1,1 -k2,2n | bedtools merge; }
bp(){ awk '{s+=$3-$2} END{print s+0}' "$1"; }
mg $F > /tmp/xtc_f.$$; mg $B > /tmp/xtc_b.$$
fb=$(bp /tmp/xtc_f.$$); bb=$(bp /tmp/xtc_b.$$)
ib=$(bedtools intersect -a /tmp/xtc_f.$$ -b /tmp/xtc_b.$$ | awk '{s+=$3-$2} END{print s+0}')
echo -e "full_bp\t$fb\nB_bp\t$bb\nfull_bp_kept_by_B\t$ib\t$(awk -v i=$ib -v f=$fb 'BEGIN{printf "%.4f",i/f}')\nB_bp_outside_full\t$((bb-ib))"
# satpipe-style arrays (period >= 80, copies >= 5) of full TRF: share of each covered by B
awk -F'\t' '$5>=80 && $6>=5' $F | cut -f1-3 | sort -k1,1 -k2,2n | bedtools merge > /tmp/xtc_s.$$
bedtools coverage -a /tmp/xtc_s.$$ -b /tmp/xtc_b.$$ | awk '{n++; if($NF>=0.9)a++; else if($NF>=0.5)b++; else c++} END{printf "arrays_p80c5\t%d\tcovered>=90%%\t%d\t50-90%%\t%d\t<50%%\t%d\n",n,a,b,c}'
# records with nothing settled: TRF rows must be identical
cut -f1 $2/settled.bed | sort -u > /tmp/xtc_m.$$
awk -F'\t' 'NR==FNR{m[$1]=1;next} !($1 in m) && $4=="trf"' /tmp/xtc_m.$$ $F | md5sum | awk '{print "unmasked_records_full_md5\t"$1}'
awk -F'\t' 'NR==FNR{m[$1]=1;next} !($1 in m) && $4=="trf"' /tmp/xtc_m.$$ $B | md5sum | awk '{print "unmasked_records_B_md5\t"$1}'
echo -e "TRF_seconds_full\t$(awk '{s+=$3} END{print s}' $1/times.tsv)\tB\t$(awk '{s+=$3} END{print s}' $2/times.tsv)\tmax_record_full\t$(head -1 $1/times.tsv | cut -f1,3 | tr '\t' ' ')\tmax_record_B\t$(head -1 $2/times.tsv | cut -f1,3 | tr '\t' ' ')"
rm -f /tmp/xtc_*.$$
