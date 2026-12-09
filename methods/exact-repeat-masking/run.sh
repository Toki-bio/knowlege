set -euo pipefail
cd /home/toki/tmp/exact_repeats || exit 1
export PATH=/home/toki/tmp/satpipe_native_env/bin:/home/toki/miniforge3/envs/jf/bin:$PATH
exec > run.log 2>&1
gcc -O2 -o xrep xrep.c
echo "== gen dna 100MB"; /usr/bin/time -f "gen %e s" python3 gen.py 1e8 1 toy.fa
ls -l toy.fa; wc -l toy.fa.truth.bed
tm(){ /usr/bin/time -f "$1 wall=%e s user=%U s maxrss=%M KB" "${@:2}"; }
echo "== xrep k32 t2"; tm xrep_k32 ./xrep -k 32 -t 2 -g 0 toy.fa > m_k32.bed
echo "== xrep k24 t2 g8"; tm xrep_k24 ./xrep -k 24 -t 2 -g 8 toy.fa > m_k24.bed
echo "== xrep k20 t2 g8"; tm xrep_k20 ./xrep -k 20 -t 2 -g 8 toy.fa > m_k20.bed
echo "== xrep k32 g16 t2"; tm xrep_k32g16 ./xrep -k 32 -t 2 -g 16 toy.fa > m_k32g16.bed
echo "== xrep k24 t3 g8 (min 3 copies)"; tm xrep_k24t3 ./xrep -k 24 -t 3 -g 8 toy.fa > m_k24t3.bed
echo "== sdust"; tm sdust sdust toy.fa > m_sdust.bed
echo "== dustmasker"; tm dustmasker dustmasker -in toy.fa -outfmt interval > m_dust.int
echo "== windowmasker (counts then use)"; tm wm_counts windowmasker -mk_counts -in toy.fa -out wm.counts -infmt fasta
tm wm_mask windowmasker -ustat wm.counts -in toy.fa -outfmt interval -out m_wm.int
echo "== jellyfish k24 count only"; tm jf_count jellyfish count -m 24 -s 600M -t 16 -C -o jf24.jf toy.fa
tm jf_dump jellyfish dump -L 2 -c jf24.jf > jf24.dump; wc -l jf24.dump
echo "== EVAL"
for m in m_k32 m_k24 m_k20 m_k32g16 m_k24t3 m_sdust; do echo "-- $m"; awk -v n=toy 'BEGIN{OFS="\t"}{print n,$2,$3,"x","x"}' $m.bed > $m.e.bed 2>/dev/null || true; bash eval.sh toy.fa.truth.bed $m.e.bed; done
echo "-- dustmasker"; awk 'BEGIN{OFS="\t"} /^>/{next}{split($0,a," - ");print "toy",a[1],a[2]+1}' m_dust.int > m_dust.e.bed; bash eval.sh toy.fa.truth.bed m_dust.e.bed
echo "-- windowmasker"; awk 'BEGIN{OFS="\t"} /^>/{next}{split($0,a," - ");print "toy",a[1],a[2]+1}' m_wm.int > m_wm.e.bed; bash eval.sh toy.fa.truth.bed m_wm.e.bed
echo "== text"; python3 gentext.py text.txt 400000; ls -l text.txt; wc -l text.txt.truth.bed
for k in 32 50; do tm xrep_text$k ./xrep -b -k $k -t 2 -g 0 -n text text.txt > mt_$k.bed; echo "-- text k=$k"; bash eval.sh text.txt.truth.bed mt_$k.bed; done
echo "== text line-dedup awk"; tm awkdup awk '{c[$0]++} END{n=0;for(l in c)if(c[l]>1)n++;print n" duplicated distinct lines"}' text.txt
echo "== apply mask text"; ./xrep -b -a mt_32.bed -f 1 text.txt > text.masked; cmp -l text.txt text.masked | wc -l; ls -l text.masked
echo ALLDONE
