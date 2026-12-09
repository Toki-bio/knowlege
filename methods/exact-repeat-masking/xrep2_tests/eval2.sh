# eval2.sh truth.bed mask.bed(6 col: name s e kind count period) -> per family recall (any row, tandem rows), tandem precision, period table
set -euo pipefail
export PATH=/home/toki/tmp/satpipe_native_env/bin:$PATH
T=$1; M=$2; tmp=$M.ev; mkdir -p $tmp
sort -k1,1 -k2,2n $T > $tmp/t.bed
awk 'BEGIN{OFS="\t"}{print $1,$2,$3}' $M | sort -k1,1 -k2,2n | bedtools merge -i - > $tmp/all.bed
awk 'BEGIN{OFS="\t"} $4=="tandem"{print $1,$2,$3,$6,$5,($7==""?".":$7),($8==""?".":$8)}' $M | sort -k1,1 -k2,2n > $tmp/tan.bed
awk 'BEGIN{OFS="\t"}{print $1,$2,$3}' $tmp/tan.bed | bedtools merge -i - > $tmp/tanm.bed
cov(){ bedtools intersect -a $tmp/t.bed -b $1 -wao | awk 'BEGIN{OFS="\t"}{k=$1 SUBSEP $2 SUBSEP $3; if(!(k in s)){s[k]=1; tot[$5]+=$3-$2; cls[$5]=$4} ov[$5]+=$NF} END{for(f in tot) printf "%s\t%s\t%d\t%.3f\n",cls[f],f,tot[f],ov[f]/tot[f]}' | sort; }
cov $tmp/all.bed > $tmp/c_all; cov $tmp/tanm.bed > $tmp/c_tan
echo "class family bp recall_any recall_tandem"
awk 'BEGIN{OFS="\t"} NR==FNR{a[$2]=$4; next}{print $1,$2,$3,$4,a[$2]}' $tmp/c_tan $tmp/c_all
awk '$4=="tandem"||$4=="tandem_div"' $tmp/t.bed | awk 'BEGIN{OFS="\t"}{print $1,$2,$3}' > $tmp/ttruth.bed
TB=$(awk '{s+=$3-$2}END{print s+0}' $tmp/tanm.bed)
IN=$(bedtools intersect -a $tmp/tanm.bed -b $tmp/ttruth.bed | awk '{s+=$3-$2}END{print s+0}')
ALLB=$(awk '{s+=$3-$2}END{print s+0}' $tmp/all.bed)
echo "tandem_rows_bp=$TB inside_planted_tandem=$IN tandem_precision=$(awk -v a=$IN -v b=$TB 'BEGIN{printf "%.3f", b?a/b:0}') mask_bp=$ALLB"
echo "== period per planted array: family truth_period truth_units called_period called_units overlap_frac"
bedtools intersect -a <(awk '$4=="tandem"||$4=="tandem_div"' $tmp/t.bed) -b $tmp/tan.bed -wao | awk 'BEGIN{OFS="\t"}{k=$5; if($NF>best[k]){best[k]=$NF; cp[k]=$11; cu[k]=$12; cc[k]=$13"/"$14} tp[k]=$6; tu[k]=$7; L[k]=$3-$2} END{for(k in tp) print k,tp[k],tu[k],(k in cp)?cp[k]:"-",(k in cu)?cu[k]:"-",(k in cc)?cc[k]:"-",sprintf("%.3f",best[k]/L[k])}' | sort
