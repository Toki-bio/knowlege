#!/bin/bash
# xrep2b acceptance tests vs xrep2 (owner 2026-12-12). Work dir therioserver:/home/toki/tmp/xrep2b/
set -euo pipefail
trap 'echo "ERR line $LINENO: $BASH_COMMAND" >&2' ERR
export PATH=/home/toki/tmp/satpipe_native_env/bin:$PATH LC_ALL=C
W=/home/toki/tmp/xrep2b; cd $W || exit 1
X1=/home/toki/tmp/xrep2/xrep2
gcc -O2 -pthread -o xrep2b xrep2b.c -lpthread -lm; X2=$W/xrep2b
gcc -O2 -pthread -o xrep2_rebuilt xrep2.c -lpthread -lm
bp(){ awk '{s+=$3-$2}END{print s+0}' "$1"; }
ov(){ bedtools intersect -a "$1" -b "$2" | sort -k1,1 -k2,2n | bedtools merge -i - | awk '{s+=$3-$2}END{print s+0}'; }
tm(){ local n=$1; shift; /usr/bin/time -o tm.$n -f "$n wall=%e user=%U maxrss_kb=%M" "$@"; cat tm.$n >> times.txt; }   # never to stdout: callers redirect stdout

echo "== 0. build control: rebuilt xrep2.c == installed xrep2 on the toy"
T=/home/toki/tmp/xrep2/toy.fa
tm old_toy_p1 $X1 -p 1 $T > toy.old.bed 2>/dev/null
tm new_toy_p1 $X2 -p 1 $T > toy.new.bed 2>/dev/null
./xrep2_rebuilt -p 1 $T 2>/dev/null | cmp - toy.old.bed && echo "rebuilt == installed"
$X2 -p 8 $T 2>/dev/null | cmp - toy.new.bed && echo "xrep2b p1 == p8"

echo "== 1. planted toy (eval2.sh)"
for v in old new; do echo "#### $v"; bash /home/toki/tmp/xrep2/eval2.sh /home/toki/tmp/xrep2/toy.fa.truth.bed toy.$v.bed; done

echo "== 2. hedgehog: whole genome tandem-only, then 3 chromosomes vs patched TRF (m.trf3)"
G=/home/toki/tmp/gymnure_keratin/genomes/EEU_pri.fa; E=/home/toki/tmp/xrep2/eeu
tm old_eeu_p32 $X1 -p 32 --tandem-only $G > eeu.old.bed 2>/dev/null
tm new_eeu_p32 $X2 -p 32 --tandem-only $G > eeu.new.bed 2>/dev/null
for v in old new; do
  awk -F'\t' 'BEGIN{OFS="\t"} $4=="tandem"{print $1,$2,$3}' eeu.$v.bed | sort -k1,1 -k2,2n | bedtools merge -i - > m.$v.all
  awk -F'\t' 'BEGIN{OFS="\t"} $4=="tandem" && ($1=="NC_080182.1"||$1=="NC_080183.1"||$1=="NC_080184.1"){print $1,$2,$3}' eeu.$v.bed | sort -k1,1 -k2,2n | bedtools merge -i - > m.$v.3
  t=$(bp $E/m.trf3); b=$(bp m.$v.3); i=$(ov $E/m.trf3 m.$v.3)
  echo "$v genome_tandem_bp $(bp m.$v.all) rows $(awk -F'\t' '$4=="tandem"' eeu.$v.bed | wc -l) | 3chr bp $b recall_of_TRF $(awk -v i=$i -v t=$t 'BEGIN{printf "%.3f",i/t}') inside_TRF $(awk -v i=$i -v b=$b 'BEGIN{printf "%.3f",i/b}')"
done
echo "new-only tandem bp (genome): $(bedtools subtract -a m.new.all -b m.old.all | awk '{s+=$3-$2}END{print s+0}'); old-only: $(bedtools subtract -a m.old.all -b m.new.all | awk '{s+=$3-$2}END{print s+0}')"
echo "new-only bp inside TRF (3 chr): $(bedtools subtract -a m.new.3 -b m.old.3 | sort -k1,1 -k2,2n > n3.bed; echo $(bp n3.bed) bp, $(ov n3.bed $E/m.trf3) in TRF)"
echo "TRF recall by array class, new vs old (3 chr):"
for v in old new; do for c in $(cut -f4 $E/trf3.cls | sort -u); do awk -v c=$c '$4==c' $E/trf3.cls | cut -f1-3 | bedtools merge -i - > c.bed; t=$(bp c.bed); i=$(ov c.bed m.$v.3); printf "%s\t%s\t%d\t%.3f\n" $v $c $t $(awk -v i=$i -v t=$t 'BEGIN{print (t?i/t:0)}'); done; done

echo "== 3. the 9 squamate satellite contigs vs TRF"
for v in old new; do X=$X1; [ $v = new ] && X=$X2; $X -p 8 --tandem-only sat.fa 2>/dev/null | awk -F'\t' '$4=="tandem"' > sat.$v.tandem.bed
  gawk -f trf_eval.awk contigs.tsv sat.fa own.bed sat.$v.tandem.bed trf.dat > sat.$v.eval.tsv; echo "#### $v"; column -t -s$'\t' sat.$v.eval.tsv; done

echo "== 4. SINE bridging: bank11c SINE-verdict copies >= 50 % inside >= 5-unit arrays of period >= 20 (was 97 with xrep2)"
R=/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858; B=/home/toki/tmp/xrep_bank11c
for v in old new; do X=$X1; [ $v = new ] && X=$X2
  $X -p 32 --tandem-only $R/genome.clean.fa 2>/dev/null | awk -F'\t' 'BEGIN{OFS="\t"} $4=="tandem" && $5>=5' | sort -k1,1 -k2,2n > b11.$v.t5.bed
  n=$(bedtools intersect -a $B/copies.bed -b b11.$v.t5.bed -f 0.5 -wo | awk -F'\t' '$6=="SINE" && $12>=20 {k[$4]=1} END{print length(k)}')
  echo "$v SINE copies in arrays: $n"; done
echo "== times"; cat times.txt
echo DONE $(date)
