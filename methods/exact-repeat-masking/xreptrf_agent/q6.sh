#!/bin/bash
# settle-filter variants: rows, bp, records touched, plain-TRF seconds of touched records, loss upper bound
set -euo pipefail
W=/home/toki/tmp/xreptrf_agent; cd $W || exit 1
export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
S=/home/toki/tmp/xreptrf
uptime
for g in dar eeu; do
 for v in "0.90 0.99 100000 current" "0.75 0.98 6 A_p6" "0.75 0.98 100000 B_all" "0.80 0.98 6 C_p6_id80"; do
  set -- $v; I=$1; F=$2; PM=$3; n=$4
  awk -F'\t' -v I=$I -v F=$F -v PM=$PM 'BEGIN{OFS="\t"} $4=="tandem" && $3-$2>=5000 && $7>=I && $8>=F && $5>=5 && $6<=PM {print $1,$2,$3}' $S/${g}_b/xrep2_tandem.bed | sort -k1,1 -k2,2n > set_${g}_$n.bed
  rows=$(wc -l < set_${g}_$n.bed); bp=$(awk '{s+=$3-$2}END{print s+0}' set_${g}_$n.bed)
  sec=$(awk 'NR==FNR{t[$1]=1;next} ($1 in t){s+=$3} END{print s+0}' set_${g}_$n.bed $S/${g}_full/times.tsv)
  nrec=$(cut -f1 set_${g}_$n.bed | sort -u | wc -l)
  # plain TRF rows overlapping settled rows: their bp outside settled rows = upper bound of loss
  awk -F'\t' 'BEGIN{OFS="\t"} $4=="trf"{print $1,$2,$3}' $S/${g}_full/tandem.tsv | sort -k1,1 -k2,2n > trf_$g.bed
  if [ $rows -gt 0 ]; then
   ub=$(bedtools intersect -u -a trf_$g.bed -b set_${g}_$n.bed | bedtools merge | bedtools subtract -a - -b set_${g}_$n.bed | awk '{s+=$3-$2}END{print s+0}')
   inbp=$(bedtools merge -i trf_$g.bed | bedtools intersect -a - -b set_${g}_$n.bed | awk '{s+=$3-$2}END{print s+0}')
  else ub=0; inbp=0; fi
  echo -e "$g\t$n\trows=$rows\tbp=$bp\trecords=$nrec\tplainTRF_sec_of_those_records=$sec\tTRF_bp_inside_settled=$inbp\tloss_upper_bound_bp=$ub"
 done
done
