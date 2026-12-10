#!/bin/bash
# xrep_trf.sh - tandem repeats of a genome in two passes (owner's design B, 2026-12-10):
#   1. xrep2 --tandem-only finds tandem arrays in seconds; long near-exact arrays are "settled" and reported from xrep2;
#   2. patched TRF scans every record with the settled arrays replaced by N, so short and impure arrays are still found.
# Usage: xrep_trf.sh GENOME.fa OUTDIR [THREADS]
#   MODE=full  -> skip xrep2, plain TRF on every record (the reference for testing)
# Env (defaults): XREP2, TRF, SET_MINLEN=5000 SET_IDENT=0.90 SET_FRAC=0.99 SET_MINUNITS=5, TRF_ARGS="2 7 7 80 10 50 2000"
# Output OUTDIR/tandem.tsv: chrom start end source period copies identity unit
#   source xrep2: copies = units, identity = xrep2 window identity x100, unit = first period bases of the array (not a consensus)
#   source trf  : TRF -ngs row (start-1), copies, percent match, TRF consensus
# OUTDIR/times.tsv: record length seconds masked_bp  (TRF wall time per record)
set -euo pipefail
trap 'echo "ERR line $LINENO" >&2' ERR
G=$(readlink -f "$1"); O=$2; P=${3:-32}
XREP2=${XREP2:-/home/toki/tmp/xrep2/xrep2}
TRF=${TRF:-/home/toki/tmp/trf_study/build_patched/src/trf_patched}
SET_MINLEN=${SET_MINLEN:-5000}; SET_IDENT=${SET_IDENT:-0.90}; SET_FRAC=${SET_FRAC:-0.99}; SET_MINUNITS=${SET_MINUNITS:-5}
SET_SHORT_P=${SET_SHORT_P:-0}; SET_SHORT_IDENT=${SET_SHORT_IDENT:-1.01}; SET_SHORT_FRAC=${SET_SHORT_FRAC:-0.98}   # agent: extra settle rule for short periods
XREP2_BED=${XREP2_BED:-}; RECS=${RECS:-}   # agent: reuse an xrep2 bed; run TRF only on the records listed in RECS
TRF_ARGS=${TRF_ARGS:-"2 7 7 80 10 50 2000"}
MODE=${MODE:-b}
mkdir -p "$O"; O=$(readlink -f "$O"); cd "$O" || exit 1
[ -s "$G.fai" ] || samtools faidx "$G"
: > settled.bed
if [ "$MODE" != full ]; then
  t0=$(date +%s.%N)
  if [ -n "$XREP2_BED" ]; then cp "$XREP2_BED" xrep2_tandem.bed; else
    "$XREP2" -p "$P" --tandem-only "$G" > xrep2_tandem.bed 2> xrep2.log
  fi
  awk -F'\t' -v L=$SET_MINLEN -v I=$SET_IDENT -v F=$SET_FRAC -v U=$SET_MINUNITS -v SP=$SET_SHORT_P -v SI=$SET_SHORT_IDENT -v SF=$SET_SHORT_FRAC 'BEGIN{OFS="\t"} $4=="tandem" && $3-$2>=L && $5>=U && (($7>=I && $8>=F) || ($6<=SP && $7>=SI && $8>=SF)) {print $1,$2,$3,$6,$5,$7}' xrep2_tandem.bed | sort -k1,1 -k2,2n > settled.bed
  echo -e "xrep2\t$(awk -v a=$t0 -v b=$(date +%s.%N) 'BEGIN{printf "%.1f",b-a}')" > xrep2_time.tsv
fi
mkdir -p rec tmp
export G TRF TRF_ARGS O
work(){
  c=$1; d=$O/tmp/$c; mkdir -p "$d"; cd "$d" || exit 1
  samtools faidx "$G" "$c" > r.fa
  awk -v c="$c" '$1==c' "$O/settled.bed" | cut -f1-3 > m.bed
  mbp=$(awk '{s+=$3-$2} END{print s+0}' m.bed)
  if [ -s m.bed ]; then bedtools maskfasta -fi r.fa -bed m.bed -fo r.m.fa; mv r.m.fa r.fa; fi
  t0=$(date +%s.%N)
  "$TRF" r.fa $TRF_ARGS -h -ngs 2>/dev/null > r.ngs || true
  t1=$(date +%s.%N)
  awk -v c="$c" 'BEGIN{OFS="\t"} !/^@/ && NF>=14 {print c,$1-1,$2,"trf",$3,$4,$6,$14}' r.ngs > "$O/rec/$c.tsv"
  echo -e "$c\t$(awk '/^>/{next}{n+=length($0)} END{print n}' r.fa)\t$(awk -v a=$t0 -v b=$t1 'BEGIN{printf "%.1f",b-a}')\t$mbp" > "$O/rec/$c.time"
  cd "$O" && rm -rf "$d"
}
export -f work
# longest records first, so the slowest start early
if [ -n "$RECS" ]; then awk 'NR==FNR{k[$1]=1;next} ($1 in k)' "$RECS" "$G.fai"; else cat "$G.fai"; fi | sort -k2,2nr | cut -f1 | xargs -P "$P" -I{} bash -c 'work "$@"' _ {}
# xrep2 rows: unit = first period bases
: > settled_units.tsv
if [ -s settled.bed ]; then
  awk 'BEGIN{OFS="\t"}{print $1":"$2+1"-"$2+$4}' settled.bed > units.reg
  samtools faidx "$G" -r units.reg | awk '/^>/{if(s!="")print s; s=""; next}{s=s $0} END{if(s!="")print s}' > units.seq
  paste settled.bed units.seq | awk -F'\t' 'BEGIN{OFS="\t"}{printf "%s\t%d\t%d\txrep2\t%d\t%s\t%.0f\t%s\n",$1,$2,$3,$4,$5,$6*100,toupper($7)}' > settled_units.tsv
  rm -f units.reg units.seq
fi
cat settled_units.tsv rec/*.tsv | sort -k1,1 -k2,2n > tandem.tsv
cat rec/*.time | sort -k3,3nr > times.tsv
rm -rf rec tmp
echo "rows: $(wc -l < tandem.tsv)  settled: $(wc -l < settled.bed)  TRF seconds summed: $(awk '{s+=$3} END{print s}' times.tsv)"
