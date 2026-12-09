#!/bin/bash
# 100 Mb planted-truth toy: xrep v1, xrep2 (1/8/32 threads), TRF patched, sdust, dustmasker, WindowMasker
set -euo pipefail
trap 'echo "ERR line $LINENO" >&2' ERR
cd /home/toki/tmp/xrep2 || exit 1
export PATH=/home/toki/tmp/satpipe_native_env/bin:$PATH
TRF=/home/toki/tmp/trf_study/build_patched/src/trf_patched
tm(){ local n=$1; shift; echo "load: $(cut -d' ' -f1-3 /proc/loadavg)" >> times.txt; /usr/bin/time -o tm.tmp -f "$n wall=%e user=%U maxrss_kb=%M" "$@"; cat tm.tmp >> times.txt; }
: > times.txt
[ -s toy.fa ] || python3 gen2.py 1e8 1 toy.fa
tm xrep_v1 ./xrep -k 32 -t 2 toy.fa > t.v1.bed
for p in 1 8 32; do tm xrep2_p$p ./xrep2 -p $p toy.fa > t.x2.p$p.bed 2> t.x2.p$p.log; done
cmp t.x2.p1.bed t.x2.p8.bed && cmp t.x2.p1.bed t.x2.p32.bed && echo "IDENTICAL p1 p8 p32" >> times.txt
tm xrep2_notandem_p32 ./xrep2 -p 32 --no-tandem toy.fa > t.x2nt.bed 2>/dev/null
tm xrep2_tandemonly_p32 ./xrep2 -p 32 --tandem-only toy.fa > t.x2to.bed 2>/dev/null
for f in t.v1.bed t.x2nt.bed; do awk 'BEGIN{OFS="\t"}{print $1,$2,$3}' $f | sort -k1,1 -k2,2n | bedtools merge -i - > $f.m; done
cmp t.v1.bed.m t.x2nt.bed.m && echo "V1 == V2 --no-tandem merged mask" >> times.txt
tm sdust sdust toy.fa > t.sdust.bed
tm dustmasker dustmasker -in toy.fa -outfmt interval -out t.dust.int
tm wm_counts windowmasker -mk_counts -in toy.fa -out t.wm.counts -infmt fasta
tm wm_mask windowmasker -ustat t.wm.counts -in toy.fa -outfmt interval -out t.wm.int
tm trf_patched $TRF toy.fa 2 7 7 80 10 50 2000 -h -ngs > t.trf.ngs
awk 'BEGIN{OFS="\t"} /^>/{n=substr($1,2);next}{split($0,a," - ");print n,a[1],a[2]+1,"x",0,0}' t.dust.int > t.dust.bed
awk 'BEGIN{OFS="\t"} /^>/{n=substr($1,2);next}{split($0,a," - ");print n,a[1],a[2]+1,"x",0,0}' t.wm.int > t.wm.bed
awk 'BEGIN{OFS="\t"}{print $1,$2,$3,"x",0,0}' t.sdust.bed > t.sdust6.bed
awk 'BEGIN{OFS="\t"} /^@/{n=substr($1,2);next}{print n,$1-1,$2,"tandem",$4,$5,$6/100,1}' t.trf.ngs > t.trf.bed
for m in t.v1.bed t.x2.p1.bed t.trf.bed t.sdust6.bed t.dust.bed t.wm.bed; do echo "######## $m"; bash eval2.sh toy.fa.truth.bed $m; done > eval_toy100.txt 2>&1
echo DONE >> times.txt
