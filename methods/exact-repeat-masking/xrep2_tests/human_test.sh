#!/bin/bash
#SBATCH --job-name=xrep2d_hs
#SBATCH --cpus-per-task=32
#SBATCH --mem=24G
#SBATCH --time=4:00:00
#SBATCH --output=/scratch/sk4386/xrep2d_human/run_%j.log
# Fourth-genome test of the xrep2d ident rule (owner 2026-12-12 "keep 0.80. run human test on monsoon"): human T2T-CHM13v2.0 (UCSC hs1)
# (monsoon:/scratch/sk4386/alu_audit/data/hs1.fa, 25 seqs, 3,117,292,070 bp; soft-masked, xrep2 ignores case). Same B part as xrep2d_test.sh: new rows vs xrep2 (c, d, dropped),
# patched TRF check (row +- 2 kb, confirmed = TRF rows >= 2 copies cover >= 50 % of the row), control = every 20th old p>=400 row.
set -euo pipefail
trap 'echo "ERR line $LINENO: $BASH_COMMAND" >&2' ERR
export PATH=/home/sk4386/.conda/envs/bioinfo/bin:$PATH LC_ALL=C
W=/scratch/sk4386/xrep2d_human; cd $W || exit 1
TRF=$W/trf_patched; chmod +x $TRF; $TRF 2>&1 | awk 'NR==1{print "TRF:", $0}' || true
for v in xrep2 xrep2c xrep2d; do gcc -O2 -pthread -o $v $v.c -lpthread -lm; done
[ -s mm.fa ] || ln -sf /scratch/sk4386/alu_audit/data/hs1.fa mm.fa; [ -s mm.fa.fai ] || samtools faidx mm.fa
tm(){ local n=$1; shift; /usr/bin/time -o tm.$n -f "$n wall=%e user=%U maxrss_kb=%M" "$@"; cat tm.$n >> times.txt; }
: > times.txt
tm old ./xrep2 -p 32 --tandem-only mm.fa > mm.old.bed 2>/dev/null
tm c ./xrep2c -p 32 --tandem-only mm.fa > mm.c.bed 2>/dev/null
tm d ./xrep2d -p 32 --tandem-only mm.fa > mm.d.bed 2>/dev/null
./xrep2d -p 32 -I 0 --tandem-only mm.fa 2>/dev/null | cmp - mm.c.bed && echo "mm: xrep2d -I 0 == xrep2c"
for v in old c d; do echo "$v tandem rows $(awk -F'\t' '$4=="tandem"' mm.$v.bed | wc -l), bp $(awk -F'\t' '$4=="tandem"{s+=$3-$2}END{print s}' mm.$v.bed), rows p>=400 $(awk -F'\t' '$4=="tandem" && $6>=400' mm.$v.bed | wc -l)"; done
check(){ local in=$1 lab=$2 fa=$3; : > $lab.res
  awk -F'\t' 'BEGIN{OFS="\t"}{s=$2-2000; if(s<0)s=0; print $1":"s+1"-"$3+2000, $2, $3, $6, s}' $in | while IFS=$'\t' read -r reg a b p s; do
    samtools faidx $fa "$reg" 2>/dev/null > r_$lab.fa; $TRF r_$lab.fa 2 7 7 80 10 50 2000 -h -ngs > r_$lab.dat 2>/dev/null || true
    awk -v a=$a -v b=$b -v s=$s -v p=$p -v reg=$reg '!/^@/ && $4>=2 {x=$1+s-1; y=$2+s; if(y>a && x<b){ for(i=(x>a?x:a); i<(y<b?y:b); i++) cov[i]=1 }} END{n=0; for(i in cov) n++; printf "%s\t%d\t%.2f\t%s\n", reg, p, n/(b-a), (n/(b-a)>=0.5?"TRF_yes":"TRF_no")}' r_$lab.dat >> $lab.res
  done; rm -f r_$lab.fa r_$lab.dat
  paste $in $lab.res | awk -F'\t' -v l=$lab '{n++; L+=$3-$2; if($12=="TRF_yes"){y++; Ly+=$3-$2}} END{printf "%s: rows %d (%d bp), TRF-confirmed %d (%.0f %%), confirmed bp %d\n", l, n, L, y, (n?100*y/n:0), Ly}'; }
newrows(){ awk -F'\t' 'BEGIN{OFS="\t"} $4=="tandem"' $1 | sort -k1,1 -k2,2n > $1.t; awk -F'\t' 'BEGIN{OFS="\t"} $4=="tandem"' $2 | sort -k1,1 -k2,2n > $2.t; bedtools intersect -a $1.t -b $2.t -v; }
bins(){ paste $1 $2 | awk -F"\t" '{b=($7<0.7?"a<0.70":$7<0.75?"b0.70-0.74":$7<0.8?"c0.75-0.79":$7<0.85?"d0.80-0.84":"e>=0.85"); n[b]++; if($12=="TRF_yes")y[b]++} END{for(k in n) printf "  %s %d/%d\n", k, y[k]+0, n[k]}' | sort; }
g=mm
echo "== B. $g: new rows vs xrep2, TRF check"
newrows $g.c.bed $g.old.bed > $g.cnew.bed; newrows $g.d.bed $g.old.bed > $g.dnew.bed
check $g.cnew.bed ${g}_c_new $g.fa; check $g.dnew.bed ${g}_d_new $g.fa
echo "$g xrep2c new rows by ident bin (TRF-confirmed/all)"; bins $g.cnew.bed ${g}_c_new.res
awk -F"\t" '$4=="tandem" && $6>=400' $g.old.bed | awk 'NR%20==1' | awk 'NR<=300' > $g.ctrl.bed; check $g.ctrl.bed ${g}_old_p400_control $g.fa
echo "$g control old p>=400 rows by ident bin"; bins $g.ctrl.bed ${g}_old_p400_control.res
echo "$g xrep2d dropped vs xrep2c (new rows in c not in d), TRF-confirmed:"; bedtools intersect -a $g.cnew.bed -b $g.dnew.bed -v -f 1 -r | awk -F"\t" '{print $1":"$2"-"$3}' > $g.drop.ids; paste $g.cnew.bed ${g}_c_new.res | awk -F"\t" 'NR==FNR{d[$1]=1;next} ($1":"$2"-"$3) in d {n++; if($12=="TRF_yes")y++} END{printf "  dropped %d, TRF-confirmed %d\n", n, y}' $g.drop.ids -
echo "== times"; cat times.txt
echo DONE $(date)
