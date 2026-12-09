---
title: "typesine: Control flow per mode (commit 39af1f6)"
type: reference
generated: true
---

> Part of the [typesine](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/typesine/references/control-flow.md)

{% raw %}
# Control flow per mode (commit 39af1f6)

Line numbers: `denovo_rip_finder.py` (D), `denovo_rip_refinder.py` (R), `reference_rip_finder.py` (F), `preprocessing.py` (P), `result_merger.py` (M), `pipeline_utils.py` (U). D/R numbers verified by grep; a few unmarked ones may be off by 1.

Shared bwa-mem2 flags: `-P` (skip pairing in the pairing step) `-S` (skip mate rescue); the read file is ONE file, so every read is treated as single-end (`cli.py:65-73`). `-k` min seed, `-T` min output score, `-B` mismatch penalty, `-O` gap-open. Default match score 1 (bwa-mem2 default).

## Mode `ref` (genotype loci that are IN the BED)  -- `cli.py:155`, `F:19-155`

Candidate loci = every row of the merged BED (`F:44-45`). Nothing is discovered.
1. ref_in: `bwa-mem2 mem -PS -k15 -T50 -B4 -O4 <joined.fa> reads | samtools view -F4 | bedtools bamtobed -cigar -tag AS:i` -> map record name to locus (`F:48-55`). Any read with AS>=50 on a 60 bp (30 flank + 30 TE) target = presence. (Score>=50 of max 60 forces the read to span the junction; interpretation.)
2. ref_del part 1: `bwa-mem2 mem -k15 -T20 -B4 -O4 <ups.fa> reads | awk '!($6 ~ /H/)' | samtools view -F4` (`F:59`); keep alignments whose BED end `$3 > 28` (reaches the end of the 30 bp flank) (`F:62`).
3. For those reads with `trailing_soft_clip > 20` (`F:74`): N-mask the aligned part, write FASTA (`F:69-80`).
4. Align masked reads to `<downs.fa>` (100 bp downstream): `-k15 -T20 -B5 -O5`, `!H` (`F:88`); keep only `strand == '+'` (`F:110`).
5. A read supports DELETION if it hits the same locus in both ups and downs and the query-interval overlap of the two alignments is in (-2,1) i.e. -1 or 0 (`F:116-125`, `U:290-299`).
6. Genotype (`F:141-152`): presence only -> `1/1`; presence and deletion -> `1/0`; deletion only -> `0/0`; neither -> `NA`. Any single read decides; no count threshold.
Output `<reads-basename-without-last-ext>.<bedprefix>.ref.genotype.tsv`, 7 cols no header.

## Mode `denovo` (discover non-reference insertions in ONE sample)  -- `cli.py:197`, `D:19-178`

Candidate loci come from READS. No BED coordinates are used except to make seeds.
1. Seed hit: `bwa-mem2 mem -PS -k15 -T30 -B1 -O1 <seed.rmdup.fa> reads | samtools view -F4 -> cand.bam` (`D:60`). Seeds are 30-mers, so a hit needs >=30 matched bases (low mismatch penalty 1).
2. `bedtools bamtobed -cigar -tag AS:i | awk '$2 < 3 && !($7 ~ /H/)'` -> only alignments starting within the first 2 bp of the seed (read covers seed 5' start) (`D:61-62`).
3. From the BAM: reads with `$4 < 3` and no hard clip, and `leading_soft_clip > 29` (>=30 bp of read before the seed) -> N-mask the seed-aligned part (`D:66-80`) and write FASTA.
4. Map masked reads to the REFERENCE: `bwa-mem2 mem -k15 -T29 -B1 -O1 <ref> mask.fa | samtools view -F4 | bedtools bamtobed ...| awk '!H'` (`D:84`). No MAPQ filter, no uniqueness filter.
5. Join per read name (a Python dict keyed on read name: later alignment of the same read name overwrites earlier, `D:93-105`): seed record needs `leading_soft_clip > 19` (`D:95`). Accept when `calculate_cigar_overlap2(...)` is exactly 0, i.e. `-1 < overlap < 1` (`D:116`, `U:301-310`): seed interval and flank interval must abut on the read with zero overlap AND zero gap; also returns 1000 (reject) if seed start < flank start (order check).
6. Cluster: `sort | bedtools merge -s -c 4,5,6 -o distinct,count,distinct` (`D:119`). The read count is computed but never used as a filter => 1 read = 1 locus.
7. Insertion point = 30 bp downstream of the mapped flank (`bedtools flank -r 30`, requires >=30 bp room `$3-$2>=30`, `D:123`), then 1 bp to its left (`flank -l 1`, `D:127`) -> 1-bp locus, written to `denovo_in_tsv` (`D:127`).
8. Empty-site test: take 30 bp left + 30 bp right of that point from the reference, pad `NNNNN` both sides (`D:135`); align those 60-mers to the SEEDS (`-k15 -T29 -B0 -O1`) and keep only those that do NOT align (`samtools fasta -f4`, `D:139`) => drops sites where the reference already has the seed (an existing reference SINE, annotated or not, whose 5' 30-mer matches).
9. Align ALL reads to this empty-site FASTA: `bwa-mem2 mem -PS -k15 -T50 -B4 -O4 ... | samtools view -F4` (`D:145`). Any hit = deletion/absence evidence.
10. Genotype (`D:152-164`): locus in empty-site hits -> `1/0`, else `1/1`. Never `0/0`. Strand empty -> `-` (`D:157-159`).
Output `<reads>.<seedprefix>.denovo.genotype.tsv`: `chrom start end genotype index strand`.

## Mode `refind` (absence evidence at cohort candidate loci)  -- `cli.py:226`, `R:46-100`

Input `-n merged.denovo.tsv` (produced by `merge`; header line, col1 = `chr:start-end(strand)`).
1. `--build-index`: rebuild the 60 bp empty-site sequences (30 left/30 right, `NNNNN` padding), filter against seeds with `-k10 -T29 -B0 -O1` keep unmapped (`R:26-36`), `bwa-mem2 index`.
2. Per sample: `bwa-mem2 mem -PS -k15 -T50 -B4 -O4 <newloci seed.fa> reads | samtools view -F4 | bedtools bamtobed` -> locus names (`R:93-96`).
3. Output: every locus with >=1 read gets genotype column `0` (`R:100`); NO presence evidence is gathered, loci without reads are simply absent from the file.
4. `awk 'NR > 1'` is applied to the headerless step-3 input: the FIRST hit line is dropped (`R:100`; the same `NR > 1` at `R:26` is correct because `merged.denovo.tsv` has a header).

## Mode `merge`  -- `cli.py:268`, `M:354-523`

1. Classify top-level `*.tsv` by suffix (`M:129-151`). Sample column name = filename up to first `.` (`M:167,253,271`).
2. denovo: concatenate per-sample files, keep rows with genotype `== "1/0"` ONLY (`M:215`), `bedtools merge -s` and keep merged intervals shorter than 6 bp (`M:219`, `awk '$3 - $2 < 6'`). Per sample `bedtools intersect -wo -s` to fetch genotype (`M:243`). Writes `merged.denovo.tsv`.
3. newloci merge: `M:264-281`. Combine denovo and newloci per sample: map table `M:12-18`; any unknown combination (e.g. `1/1|0/0`, `1/0|0/0`) becomes `1/0` (`M:303`); `0` -> `0/0` (`M:289`).
4. Stats: `count_1 = 2*n(1/1)+n(1/0)`, `count_0 = 2*n(0/0)+n(1/0)`, percentages (`M:25-34`, `M:183-188`). RIP filters: `0 < count_1_percent < 100` (`M:195,343,504`); denovo additionally needs more than 1 genotyped sample (`M:344`).
5. Combine ref and denovo tables by bedtools merge of coordinates (`M:431`).
{% endraw %}
