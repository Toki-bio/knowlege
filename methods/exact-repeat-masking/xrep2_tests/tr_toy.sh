#!/bin/bash
# tantan and ULTRA on the 100 Mb toy and on 3 EEU chromosomes; converted to the 8-column xrep2 layout for eval2.sh
set -uo pipefail
trap 'echo "ERR line $LINENO" >&2' ERR
cd /home/toki/tmp/xrep2 || exit 1
B=/home/toki/tmp/xrep2/env_tr/bin
tm(){ local n=$1; shift; echo "load: $(cut -d' ' -f1-3 /proc/loadavg)" >> tr_times.txt; /usr/bin/time -o tm.$n -f "$n wall=%e user=%U maxrss_kb=%M" timeout 3h "$@"; cat tm.$n >> tr_times.txt; }
: > tr_times.txt
tm tantan_w100 $B/tantan -f4 toy.fa > t.tantan100.f4
tm ultra_p100_t32 $B/ultra --bed -t 32 -p 100 toy.fa -o t.ultra100.bedx 2> ultra100.err
tm tantan_w2000 $B/tantan -f4 -w 2000 toy.fa > t.tantan2000.f4
tm ultra_p2000_t32 $B/ultra --bed -t 32 -p 2000 toy.fa -o t.ultra2000.bedx 2> ultra2000.err
for w in 100 2000; do
  [ -s t.tantan$w.f4 ] && awk 'BEGIN{OFS="\t"}{print $1,$2,$3,"tandem",$5,$4,1,1}' t.tantan$w.f4 > t.tantan$w.bed
  [ -s t.ultra$w.bedx ] && awk 'BEGIN{OFS="\t"} !/^#/ && NF>=4{print $1,$2,$3,"tandem",($3-$2)/length($4),length($4),1,1}' t.ultra$w.bedx > t.ultra$w.bed
done
for m in t.tantan100.bed t.tantan2000.bed t.ultra100.bed t.ultra2000.bed; do [ -s $m ] && { echo "######## $m"; bash eval2.sh toy.fa.truth.bed $m; }; done > eval_toy_tr.txt 2>&1
cd eeu || exit 1
for c in NC_080182.1 NC_080183.1 NC_080184.1; do
  tm tantan_$c $B/tantan -f4 $c.fa > $c.tantan.f4
  tm ultra_$c $B/ultra --bed -t 32 -p 100 $c.fa -o $c.ultra.bedx 2> $c.ultra.err
done
echo DONE >> ../tr_times.txt
