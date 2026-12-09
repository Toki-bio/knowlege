#!/bin/bash
# EEU genome: xrep2 timings (32/8/1 threads), identity vs v1, then sdust/dustmasker/WindowMasker/TRF(3 chr) for comparison
set -euo pipefail
trap 'echo "ERR line $LINENO" >&2' ERR
cd /home/toki/tmp/xrep2 || exit 1
mkdir -p eeu; cd eeu || exit 1
set +u; source ~/miniforge3/etc/profile.d/conda.sh; conda activate sinederella; set -u
export PATH=/home/toki/tmp/satpipe_native_env/bin:$PATH
G=/home/toki/tmp/gymnure_keratin/genomes/EEU_pri.fa
X=/home/toki/tmp/xrep2/xrep2
TRF=/home/toki/tmp/trf_study/build_patched/src/trf_patched
tm(){ local n=$1; shift; echo "load: $(cut -d' ' -f1-3 /proc/loadavg)" >> times.txt; /usr/bin/time -o tm.$n -f "$n wall=%e user=%U maxrss_kb=%M" "$@"; cat tm.$n >> times.txt; }
: > times.txt
tm x2_p32 $X -p 32 $G > eeu.x2.p32.bed 2> x2_p32.log
tm x2_p8 $X -p 8 $G > eeu.x2.p8.bed 2> x2_p8.log
cmp eeu.x2.p32.bed eeu.x2.p8.bed && echo "IDENTICAL p32 p8" >> times.txt
tm x2_nt_p32 $X -p 32 --no-tandem $G > eeu.x2nt.bed 2> x2_nt.log
tm x2_to_p32 $X -p 32 --tandem-only $G > eeu.x2to.bed 2> x2_to.log
# background comparison tools (single-threaded) + TRF on 3 chromosomes
for c in NC_080182.1 NC_080183.1 NC_080184.1; do samtools faidx $G $c > $c.fa; done
( tm sdust sdust $G > eeu.sdust.bed ) &
( tm dustmasker dustmasker -in $G -outfmt interval -out eeu.dust.int ) &
( tm wm_counts windowmasker -mk_counts -in $G -out eeu.wm.counts -infmt fasta && tm wm_mask windowmasker -ustat eeu.wm.counts -in $G -outfmt interval -out eeu.wm.int ) &
for c in NC_080182.1 NC_080183.1 NC_080184.1; do ( tm trf_$c $TRF $c.fa 2 7 7 80 10 50 2000 -h -ngs > $c.trf.ngs ) & done
tm x2_p1 $X -p 1 $G > eeu.x2.p1.bed 2> x2_p1.log
cmp eeu.x2.p32.bed eeu.x2.p1.bed && echo "IDENTICAL p32 p1" >> times.txt
wait
echo DONE >> times.txt
