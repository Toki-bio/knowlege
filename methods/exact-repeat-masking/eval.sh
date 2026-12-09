# usage: eval.sh truth.bed mask.bed  -> per-family recall and precision
export PATH=/home/toki/tmp/satpipe_native_env/bin:$PATH
T=$1; M=$2
sort -k1,1 -k2,2n $M | cut -f1-3 | bedtools merge -i - > $M.m
sort -k1,1 -k2,2n $T | bedtools merge -i - > $T.m
bedtools intersect -a $T -b $M.m -wao | mawk '{fam=($4=="block_exact"||$4=="template_const")?$4:$5; if(!seen[$1,$2,$3]++) tot[fam]+=($3-$2); ov[fam]+=$NF} END{for(f in tot) printf "%s\t%d\t%.4f\n",f,tot[f],ov[f]/tot[f]}' | sort
bedtools intersect -a $M.m -b $T.m -wao | mawk '{L+=0; if(!seen[$1,$2,$3]++){ML+=$3-$2}; ov+=$NF} END{printf "MASK_total_bp=%d overlap_with_truth=%d precision=%.4f\n",ML,ov,(ML?ov/ML:0)}'
