#!/bin/bash
# Share of unitig ends with no link in an r_utg graph (all unitigs, and unitigs >= 20 kb). Usage: deadends.sh r_utg.noseq.gfa LABEL
awk -F'\t' -v L="$2" '$1=="S"{len[$2]=substr($4,6)+0; n++} $1=="L"{e[$2 SUBSEP $3]=1; o=($5=="+")?"-":"+"; e[$4 SUBSEP o]=1}
 END{for(s in len){for(k=0;k<2;k++){o=(k==0)?"+":"-"; tot++; if(!((s SUBSEP o) in e)) d++; if(len[s]>=20000){tb++; if(!((s SUBSEP o) in e)) db++}}}
     printf "%s\tunitigs %d\tends without a link %d of %d (%.1f %%)\t>=20 kb: %d of %d (%.1f %%)\n", L, n, d, tot, 100*d/tot, db, tb, (tb?100*db/tb:0)}' "$1"
