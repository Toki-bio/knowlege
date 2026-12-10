#!/bin/bash
# Solution 2: split records into windows (W bp, overlap OV) so one record is not one job.
# (a) hedgehog NC_080170.1 (126.8 Mb, 456 s whole) in 2 Mb windows with 10 kb overlap, 8 jobs;
# (b) recall: window rows (shifted, merged) vs plain TRF rows of the same record; also for the 8 x 32 kb windows of JAWDKN010000180.1 (q4, no overlap)
export LC_ALL=C
set -euo pipefail
trap 'echo "ERR line $LINENO" >&2' ERR
W=/home/toki/tmp/xreptrf_agent; cd $W || exit 1
export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
S=/home/toki/tmp/xreptrf
TRF=/home/toki/tmp/trf_study/build_patched/src/trf_patched
G=/home/toki/tmp/gymnure_keratin/genomes/EEU_pri.fa
C=NC_080170.1; WS=2000000; OV=10000
O=$W/s2_eeu; mkdir -p $O/win; cd $O || exit 1
L=$(awk -v c=$C '$1==c{print $2}' $G.fai)
awk -v L=$L -v W=$WS -v O=$OV 'BEGIN{for(s=0;s<L;s+=W){e=s+W+O; if(e>L)e=L; print s"\t"e; if(e==L)break}}' > windows.tsv
echo "windows: $(wc -l < windows.tsv)  load $(awk '{print $1}' /proc/loadavg) $(date)"
export G C TRF O
win(){ s=$1; e=$2; d=$O/win/$s; mkdir -p $d; cd $d || exit 1
 samtools faidx $G $C:$((s+1))-$e > r.fa
 t0=$(date +%s.%N); $TRF r.fa 2 7 7 80 10 50 2000 -h -ngs > r.ngs 2>/dev/null || true; t1=$(date +%s.%N)
 awk -v c=$C -v s=$s 'BEGIN{OFS="\t"} !/^@/ && NF>=14 {print c,$1-1+s,$2+s,"trf",$3,$4,$6,$14}' r.ngs > rows.tsv
 echo -e "$s\t$e\t$(awk -v a=$t0 -v b=$t1 'BEGIN{printf "%.1f",b-a}')" > time.tsv; rm -f r.fa; }
export -f win
t0=$(date +%s)
xargs -P 8 -L 1 bash -c 'win "$@"' _ < windows.tsv
echo "wall $(( $(date +%s)-t0 )) s with 8 jobs; load $(awk '{print $1}' /proc/loadavg) $(date)"
cat win/*/time.tsv | sort -k3,3nr > times.tsv
awk '{s+=$3; if($3>m)m=$3} END{print "window seconds: sum "s"  max "m"  n "NR}' times.tsv
cat win/*/rows.tsv | sort -k1,1 -k2,2n > rows.tsv
rc(){ # plain rows file, new rows file, record
 awk -F'\t' -v c=$3 'BEGIN{OFS="\t"} $1==c && $4=="trf"{print $1,$2,$3}' $1 | sort -k1,1 -k2,2n | bedtools merge > p.bed
 awk -F'\t' -v c=$3 'BEGIN{OFS="\t"} $1==c{print $1,$2,$3}' $2 | sort -k1,1 -k2,2n | bedtools merge > n.bed
 pb=$(awk '{s+=$3-$2}END{print s+0}' p.bed); nb=$(awk '{s+=$3-$2}END{print s+0}' n.bed)
 ib=$(bedtools intersect -a p.bed -b n.bed | awk '{s+=$3-$2}END{print s+0}')
 # arrays p>=80 c>=5 of plain TRF covered >= 90 %
 awk -F'\t' -v c=$3 'BEGIN{OFS="\t"} $1==c && $4=="trf" && $5>=80 && $6>=5{print $1,$2,$3}' $1 | sort -k1,1 -k2,2n | bedtools merge > s.bed
 ac=$( [ -s s.bed ] && bedtools coverage -a s.bed -b n.bed | awk '{n++; if($NF>=0.9)a++} END{print a+0"/"n+0}' || echo 0/0)
 echo -e "$3\tplain_bp $pb\tnew_bp $nb\tplain_kept $ib ($(awk -v i=$ib -v p=$pb 'BEGIN{printf "%.5f",i/p}'))\tnew_outside_plain $((nb-ib))\tarrays_p80c5_covered90 $ac"; }
rc $S/eeu_full/tandem.tsv rows.tsv $C
# Darevskia 180.1, 8 windows of 32 kb from q4 (no overlap)
for i in 0 1 2 3 4 5 6 7; do awk -v s=$((i*32000)) 'BEGIN{OFS="\t"} !/^@/ && NF>=14 {print "JAWDKN010000180.1",$1-1+s,$2+s,"trf",$3,$4,$6,$14}' $W/q4/out/w180_$i.2000/r.ngs; done | sort -k1,1 -k2,2n > w180_rows.tsv
rc $S/dar_full/tandem.tsv w180_rows.tsv JAWDKN010000180.1
echo done
