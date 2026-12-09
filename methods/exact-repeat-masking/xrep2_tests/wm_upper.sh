#!/bin/bash
# WindowMasker on the upper-cased genome (the soft-masked input gave a mask equal in bp to the soft-mask)
set -euo pipefail
trap 'echo "ERR line $LINENO" >&2' ERR
cd /home/toki/tmp/xrep2/eeu || exit 1
export PATH=/home/toki/tmp/satpipe_native_env/bin:$PATH
awk '/^>/{print;next}{print toupper($0)}' /home/toki/tmp/gymnure_keratin/genomes/EEU_pri.fa > EEU_upper.fa
/usr/bin/time -o tm.wmU_counts -f "wmU_counts wall=%e maxrss_kb=%M" windowmasker -mk_counts -in EEU_upper.fa -out eeu.wmU.counts -infmt fasta
/usr/bin/time -o tm.wmU_mask -f "wmU_mask wall=%e maxrss_kb=%M" windowmasker -ustat eeu.wmU.counts -in EEU_upper.fa -outfmt interval -out eeu.wmU.int
awk 'BEGIN{OFS="\t"} /^>/{n=substr($1,2);next}{split($0,a," - ");print n,a[1],a[2]+1}' eeu.wmU.int | sort -k1,1 -k2,2n | bedtools merge -i - > m.wmU
b=$(awk '{s+=$3-$2}END{print s}' m.wmU); i=$(bedtools intersect -a m.wmU -b m.soft | awk '{s+=$3-$2}END{print s}')
t=$(bedtools intersect -a m.trf80 -b m.wmU | sort -k1,1 -k2,2n | bedtools merge -i - | awk '{s+=$3-$2}END{print s}')
x=$(bedtools intersect -a m.wmU -b m.x2 | sort -k1,1 -k2,2n | bedtools merge -i - | awk '{s+=$3-$2}END{print s}')
echo "wmU bp $b pct_genome $(awk -v b=$b 'BEGIN{printf "%.2f",100*b/2720683831}') in_soft $(awk -v b=$b -v i=$i 'BEGIN{printf "%.1f",100*i/b}') of_soft $(awk -v i=$i 'BEGIN{printf "%.1f",100*i/1463928689}') TRF80_cov $(awk -v t=$t 'BEGIN{printf "%.1f",100*t/8932217}') overlap_with_xrep2 $x" > wmU.txt
cat tm.wmU_counts tm.wmU_mask >> wmU.txt
rm -f EEU_upper.fa
