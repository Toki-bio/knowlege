#!/bin/bash
set -uo pipefail
cd /home/toki/tmp/xrep2/eeu || exit 1
export PATH=/home/toki/tmp/satpipe_native_env/bin:$PATH
bp(){ awk '{s+=$3-$2}END{print s+0}' "$1"; }
ov(){ bedtools intersect -a "$1" -b "$2" | sort -k1,1 -k2,2n | bedtools merge -i - | awk '{s+=$3-$2}END{print s+0}'; }
echo "== WindowMasker check"; head -3 eeu.wm.int; grep -c . eeu.wm.int; cmp m.wm m.soft && echo "WM mask == soft-mask"
head -c 400 /home/toki/tmp/gymnure_keratin/genomes/EEU_pri.fa | tail -c 200; echo
echo "== TRF80 vs xrep2 period ratio (xrep2/TRF) for best-overlap rows"
sort -k1,1 -k2,2n /home/toki/satpipe_eeu/satmask2/trf_p80c5.bed | bedtools intersect -a - -b <(sort -k1,1 -k2,2n eeu.x2t.bed) -wao | awk '{k=$1 SUBSEP $2 SUBSEP $3; if(!(k in r)) r[k]=$4; if($NF>b[k]){b[k]=$NF;x[k]=$11}} END{for(k in r) if(x[k]>0){q=x[k]/r[k]; c=(q<0.3?"<0.3":q<0.45?"~1/3":q<0.7?"~1/2":q<=1.05?"~1":q<2.5?"~2":">2.5"); n[c]++} for(c in n) print c, n[c]}' | sort
echo "== TRF80 period vs consensus: first lines"; head -3 /home/toki/satpipe_eeu/satmask2/trf_p80c5.bed
echo "== full TRF 3 chr: recall by TRF row length and %match"
awk 'BEGIN{OFS="\t"}{L=$3-$2; lb=(L<50?"a<50":L<100?"b50-99":L<500?"c100-499":L<5000?"d500-5k":"e>=5k"); mb=($6<80?"m<80":$6<90?"m80-89":"m>=90"); print $1,$2,$3,lb"_"mb}' trf3.bed > trf3.cls
for c in $(cut -f4 trf3.cls | sort -u); do awk -v c=$c '$4==c' trf3.cls | cut -f1-3 | bedtools merge -i - > c.bed; t=$(bp c.bed); i=$(ov c.bed m.x2t3); printf "%s\t%d\t%.3f\n" $c $t $(awk -v i=$i -v t=$t 'BEGIN{print (t?i/t:0)}'); done
echo "== tantan / ULTRA (p100) on the same 3 chr vs TRF"
cat NC_08018[234].1.tantan.f4 | awk 'BEGIN{OFS="\t"}{print $1,$2,$3}' | sort -k1,1 -k2,2n | bedtools merge -i - > m.tantan3
cat NC_08018[234].1.ultra.bedx | awk 'BEGIN{OFS="\t"} !/^#/ && NF>=4{print $1,$2,$3}' | sort -k1,1 -k2,2n | bedtools merge -i - > m.ultra3
T=$(bp m.trf3)
for m in m.x2t3 m.tantan3 m.ultra3 3.eeu.sdust.bed 3.eeu.dust.bed; do b=$(bp $m); i=$(ov m.trf3 $m); echo "$m bp $b recall_of_TRF $(awk -v i=$i -v t=$T 'BEGIN{printf "%.3f",i/t}') inside_TRF $(awk -v i=$i -v b=$b 'BEGIN{printf "%.3f",i/b}')"; done
grep -h -E 'wall' ../tm.tantan_NC* ../tm.ultra_NC* 2>/dev/null; grep -E 'NC_' ../tr_times.txt
