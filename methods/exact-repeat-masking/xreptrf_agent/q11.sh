#!/bin/bash
# Solutions 1+2 together, whole genome: settled set of solution 1 (s1_<g>/pre/settled.bed) N-masked, then patched TRF on
# windows of 2 Mb + 10 kb overlap (records <= 2.01 Mb are one window), 8 jobs. Per-window times -> 32-slot simulation.
# Usage: q11.sh dar|eeu
export LC_ALL=C
set -euo pipefail
trap 'echo "ERR line $LINENO" >&2' ERR
g=$1
W=/home/toki/tmp/xreptrf_agent; cd $W || exit 1
export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH
S=/home/toki/tmp/xreptrf
[ $g = dar ] && G=/home/toki/satpipe_darevskia/genomes/GCA_032766555.1_D.uni.pHiFi.1.0_genomic.fna || G=/home/toki/tmp/gymnure_keratin/genomes/EEU_pri.fa
O=$W/s12_$g; mkdir -p $O/win; cd $O || exit 1
SET=$W/s1_$g/pre/settled.bed
awk -v W=2000000 -v O=10000 'BEGIN{OFS="\t"}{L=$2; for(s=0;s<L;s+=W){e=s+W+O; if(e>L)e=L; print $1,s,e; if(e==L)break}}' $G.fai > windows.bed
echo "$g windows: $(wc -l < windows.bed) load $(awk '{print $1}' /proc/loadavg) $(date)"
export G SET TRF=/home/toki/tmp/trf_study/build_patched/src/trf_patched O
win(){ c=$1; s=$2; e=$3; d=$O/win/$c.$s; mkdir -p $d; cd $d || exit 1
 samtools faidx $G $c:$((s+1))-$e | awk -v n=w 'NR==1{print ">w";next}{print}' > r.fa
 awk -v c=$c -v s=$s -v e=$e 'BEGIN{OFS="\t"} $1==c && $3>s && $2<e{a=($2>s?$2:s)-s; b=($3<e?$3:e)-s; print "w",a,b}' $SET > m.bed
 if [ -s m.bed ]; then bedtools maskfasta -fi r.fa -bed m.bed -fo r.m.fa; mv r.m.fa r.fa; fi
 t0=$(date +%s.%N); $TRF r.fa 2 7 7 80 10 50 2000 -h -ngs > r.ngs 2>/dev/null || true; t1=$(date +%s.%N)
 awk -v c=$c -v s=$s 'BEGIN{OFS="\t"} !/^@/ && NF>=14 {print c,$1-1+s,$2+s,"trf",$3,$4,$6,$14}' r.ngs > rows.tsv
 echo -e "$c\t$s\t$e\t$(awk -v a=$t0 -v b=$t1 'BEGIN{printf "%.1f",b-a}')" > time.tsv; rm -f r.fa r.ngs m.bed; }
export -f win
t0=$(date +%s)
sort -k3,3nr -k2,2n windows.bed | awk 'BEGIN{OFS="\t"}{print $1,$2,$3}' | xargs -P 8 -L 1 bash -c 'win "$@"' _
echo "$g wall $(( $(date +%s)-t0 )) s with 8 jobs; load $(awk '{print $1}' /proc/loadavg) $(date)"
cat win/*/time.tsv > times.tsv
( awk 'BEGIN{OFS="\t"}{print $1,$2,$3,"xrep2"}' $SET; cat win/*/rows.tsv ) | sort -k1,1 -k2,2n > tandem.tsv
rm -rf win
echo "window TRF seconds: sum $(awk '{s+=$4}END{print s}' times.tsv), max $(sort -k4,4nr times.tsv | head -1)"
sim(){ awk -v P=$1 '{best=1; for(i=2;i<=P;i++) if(f[i]<f[best]) best=i; f[best]+=$2} END{m=0; for(i=1;i<=P;i++) if(f[i]>m)m=f[i]; printf "%.0f", m}'; }
echo "simulated 32-slot wall: longest window first $(awk '{print $1":"$2, $4, $3-$2}' times.tsv | sort -k3,3nr | awk '{print $1,$2}' | sim 32) s; slowest first (oracle) $(sort -k4,4nr times.tsv | awk '{print $1,$4}' | sim 32) s"
# recall vs plain TRF, genome-wide
awk -F'\t' 'BEGIN{OFS="\t"} $4=="trf"{print $1,$2,$3}' $S/${g}_full/tandem.tsv | sort -k1,1 -k2,2n | bedtools merge > f.bed
cut -f1-3 tandem.tsv | bedtools merge > n.bed
cut -f1-3 $S/${g}_b/tandem.tsv | sort -k1,1 -k2,2n | bedtools merge > b.bed
bp(){ awk '{s+=$3-$2}END{print s+0}' $1; }
fb=$(bp f.bed); nb=$(bp n.bed); bb=$(bp b.bed)
ifn=$(bedtools intersect -a f.bed -b n.bed | awk '{s+=$3-$2}END{print s+0}')
ifb=$(bedtools intersect -a f.bed -b b.bed | awk '{s+=$3-$2}END{print s+0}')
echo "genome: plain TRF bp $fb; design B keeps $ifb ($(awk -v a=$ifb -v b=$fb 'BEGIN{printf "%.5f",a/b}')), outside plain $((bb-ifb)); solution 1+2 keeps $ifn ($(awk -v a=$ifn -v b=$fb 'BEGIN{printf "%.5f",a/b}')), outside plain $((nb-ifn))"
awk -F'\t' '$4=="trf" && $5>=80 && $6>=5' $S/${g}_full/tandem.tsv | cut -f1-3 | sort -k1,1 -k2,2n | bedtools merge > s.bed
bedtools coverage -a s.bed -b n.bed | awk '{n++; if($NF>=0.9)a++; else if($NF>=0.5)b++; else c++} END{printf "arrays p>=80 c>=5: %d, covered >=90%%: %d, 50-90%%: %d, <50%%: %d\n",n,a,b,c}'
rm -f f.bed n.bed b.bed s.bed
