#!/bin/bash
# xrep2d (ident >= 0.80 for re-estimate-only calls) acceptance tests, owner 2026-12-12. Work dir therioserver:/home/toki/tmp/xrep2d/
# A: same tests as xrep2c_test.sh (toy, hedgehog 3 chr vs TRF, set-R contigs, SINE bridging) + control xrep2d -I 0 == xrep2c.
# B: new-only rows vs xrep2 (c and d), TRF-confirmed share, hedgehog (where 0.80 was read off) and Jaculus jaculus mJacJac1 (independent).
set -euo pipefail
trap 'echo "ERR line $LINENO: $BASH_COMMAND" >&2' ERR
export PATH=/home/toki/tmp/satpipe_native_env/bin:$PATH LC_ALL=C
W=/home/toki/tmp/xrep2d; cd $W || exit 1
X1=/home/toki/tmp/xrep2/xrep2; TRF=/home/toki/tmp/trf_study/build_patched/src/trf_patched
gcc -O2 -pthread -o xrep2c xrep2c.c -lpthread -lm; gcc -O2 -pthread -o xrep2d xrep2d.c -lpthread -lm; XC=$W/xrep2c; XD=$W/xrep2d
bp(){ awk '{s+=$3-$2}END{print s+0}' "$1"; }
ov(){ bedtools intersect -a "$1" -b "$2" | sort -k1,1 -k2,2n | bedtools merge -i - | awk '{s+=$3-$2}END{print s+0}'; }
tm(){ local n=$1; shift; /usr/bin/time -o tm.$n -f "$n wall=%e user=%U maxrss_kb=%M" "$@"; cat tm.$n >> times.txt; }
: > times.txt
T=/home/toki/tmp/xrep2/toy.fa; G=/home/toki/tmp/gymnure_keratin/genomes/EEU_pri.fa
ln -sf /home/toki/genomes/Jaculus_jaculus/GCF_020740685.1_mJacJac1.mat.Y.cur_genomic.fna jac.fa; [ -s jac.fa.fai ] || samtools faidx jac.fa
[ -s eeu.fa.fai ] || { ln -sf $G eeu.fa; samtools faidx eeu.fa; }

echo "== A0. controls"
$XD -p 8 -I 0 $T 2>/dev/null > toy.dI0.bed; $XC -p 8 $T 2>/dev/null | cmp - toy.dI0.bed && echo "toy: xrep2d -I 0 == xrep2c"
$XD -p 8 $T 2>/dev/null > toy.d.bed; $XD -p 1 $T 2>/dev/null | cmp - toy.d.bed && echo "toy: xrep2d p1 == p8"
echo "== A1. planted toy"; for v in old d; do X=$X1; [ $v = d ] && X=$XD; $X -p 8 $T > toy.$v.bed 2>/dev/null; echo "#### $v"; bash /home/toki/tmp/xrep2/eval2.sh /home/toki/tmp/xrep2/toy.fa.truth.bed toy.$v.bed | awk '/tandem_precision|^P1000/'; done

run3(){ local lab=$1 fa=$2; tm old_$lab $X1 -p 32 --tandem-only $fa > $lab.old.bed 2>/dev/null; tm c_$lab $XC -p 32 --tandem-only $fa > $lab.c.bed 2>/dev/null; tm d_$lab $XD -p 32 --tandem-only $fa > $lab.d.bed 2>/dev/null
  $XD -p 32 -I 0 --tandem-only $fa 2>/dev/null | cmp - $lab.c.bed && echo "$lab: xrep2d -I 0 == xrep2c"; }
run3 eeu eeu.fa
echo "== A2. hedgehog 3 chromosomes vs patched TRF"
E=/home/toki/tmp/xrep2/eeu
for v in old c d; do awk -F'\t' 'BEGIN{OFS="\t"} $4=="tandem" && ($1=="NC_080182.1"||$1=="NC_080183.1"||$1=="NC_080184.1"){print $1,$2,$3}' eeu.$v.bed | sort -k1,1 -k2,2n | bedtools merge -i - > m3.$v
  t=$(bp $E/m.trf3); b=$(bp m3.$v); i=$(ov $E/m.trf3 m3.$v); echo "$v genome_tandem_bp $(awk -F'\t' '$4=="tandem"{s+=$3-$2}END{print s}' eeu.$v.bed) | 3chr recall $(awk -v i=$i -v t=$t 'BEGIN{printf "%.3f",i/t}') inside_TRF $(awk -v i=$i -v b=$b 'BEGIN{printf "%.3f",i/b}')"; done
echo "== A3. set-R satellite contigs"; for v in old d; do X=$X1; [ $v = d ] && X=$XD; $X -p 8 --tandem-only sat.fa 2>/dev/null | awk -F'\t' '$4=="tandem"' > sat_xrep2_$v.bed
  gawk -f trf_eval.awk contigs.tsv sat.fa own.bed sat_xrep2_$v.bed trf.dat | awk -F'\t' -v v=$v 'NR>1{print v, $2, "xrep2%", $5, "inTRF%", $8, "unmasked_own+xrep2", $10, "own+TRF", $11, $13}'; done
echo "== A4. SINE bridging (was 97)"
R=/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858; B=/home/toki/tmp/xrep_bank11c
$XD -p 32 --tandem-only $R/genome.clean.fa 2>/dev/null | awk -F'\t' 'BEGIN{OFS="\t"} $4=="tandem" && $5>=5' | sort -k1,1 -k2,2n > b11.d.t5.bed
echo "d SINE copies in arrays: $(bedtools intersect -a $B/copies.bed -b b11.d.t5.bed -f 0.5 -wo | awk -F'\t' '$6=="SINE" && $12>=20 {k[$4]=1} END{print length(k)}')"

# B: new rows (no overlap with any xrep2 tandem row), TRF verdict per row (TRF rows >= 2 copies covering >= 50 % of the row, +-2 kb context)
check(){ local in=$1 lab=$2 fa=$3; : > $lab.res
  awk -F'\t' 'BEGIN{OFS="\t"}{s=$2-2000; if(s<0)s=0; print $1":"s+1"-"$3+2000, $2, $3, $6, s}' $in | while IFS=$'\t' read -r reg a b p s; do
    samtools faidx $fa "$reg" 2>/dev/null > r_$lab.fa; $TRF r_$lab.fa 2 7 7 80 10 50 2000 -h -ngs > r_$lab.dat 2>/dev/null || true
    awk -v a=$a -v b=$b -v s=$s -v p=$p -v reg=$reg '!/^@/ && $4>=2 {x=$1+s-1; y=$2+s; if(y>a && x<b){ for(i=(x>a?x:a); i<(y<b?y:b); i++) cov[i]=1 }} END{n=0; for(i in cov) n++; printf "%s\t%d\t%.2f\t%s\n", reg, p, n/(b-a), (n/(b-a)>=0.5?"TRF_yes":"TRF_no")}' r_$lab.dat >> $lab.res
  done; rm -f r_$lab.fa r_$lab.dat
  paste $in $lab.res | awk -F'\t' -v l=$lab '{n++; L+=$3-$2; if($12=="TRF_yes"){y++; Ly+=$3-$2}} END{printf "%s: rows %d (%d bp), TRF-confirmed %d (%.0f %%), confirmed bp %d\n", l, n, L, y, (n?100*y/n:0), Ly}'; }
newrows(){ awk -F'\t' 'BEGIN{OFS="\t"} $4=="tandem"' $1 | sort -k1,1 -k2,2n > $1.t; awk -F'\t' 'BEGIN{OFS="\t"} $4=="tandem"' $2 | sort -k1,1 -k2,2n > $2.t; bedtools intersect -a $1.t -b $2.t -v; }
bins(){ paste $1 $2 | awk -F"\t" '{b=($7<0.7?"a<0.70":$7<0.75?"b0.70-0.74":$7<0.8?"c0.75-0.79":$7<0.85?"d0.80-0.84":"e>=0.85"); n[b]++; if($12=="TRF_yes")y[b]++} END{for(k in n) printf "  %s %d/%d\n", k, y[k]+0, n[k]}' | sort; }
for g in eeu jac; do
  [ $g = jac ] && run3 jac jac.fa
  echo "== B. $g: new rows vs xrep2, TRF check"
  newrows $g.c.bed $g.old.bed > $g.cnew.bed; newrows $g.d.bed $g.old.bed > $g.dnew.bed
  check $g.cnew.bed ${g}_c_new $g.fa; check $g.dnew.bed ${g}_d_new $g.fa
  echo "$g xrep2c new rows by ident bin (TRF-confirmed/all)"; bins $g.cnew.bed ${g}_c_new.res
  awk -F"\t" '$4=="tandem" && $6>=400' $g.old.bed | awk 'NR%20==1' | awk 'NR<=300' > $g.ctrl.bed; check $g.ctrl.bed ${g}_old_p400_control $g.fa
  echo "$g control old p>=400 rows by ident bin"; bins $g.ctrl.bed ${g}_old_p400_control.res
  echo "$g xrep2d dropped vs xrep2c (new rows in c not in d), TRF-confirmed:"; bedtools intersect -a $g.cnew.bed -b $g.dnew.bed -v -f 1 -r | awk -F"\t" '{print $1":"$2"-"$3}' > $g.drop.ids; paste $g.cnew.bed ${g}_c_new.res | awk -F"\t" 'NR==FNR{d[$1]=1;next} ($1":"$2"-"$3) in d {n++; if($12=="TRF_yes")y++} END{printf "  dropped %d, TRF-confirmed %d\n", n, y}' $g.drop.ids -
done
echo "== times"; cat times.txt
echo DONE $(date)
