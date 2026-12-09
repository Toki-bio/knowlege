---
title: "typesine: Input and output formats (commit 39af1f6)"
type: reference
generated: true
---

> Part of the [typesine](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/typesine/references/io-formats.md)

{% raw %}
# Input and output formats (commit 39af1f6)

## Inputs

| Input | Format | Notes |
|---|---|---|
| `-r/--ref` | FASTA | copied/symlinked into `--index-dir`; indexed with `samtools faidx` and `bwa-mem2 index` (`P:109-128`, `:272-280`) |
| `-b/--bed` | BED6 (chr, start, end, name, score, strand), 0-based half-open; strand must be + or - | `P:219`: sorted, `bedtools merge -s` (merged names: `distinct`); a BED without strand column would break `-s`; col4/col5 content irrelevant to the algorithm (col5 is overwritten by the running index, `P:219`) |
| `-f/--reads` | ONE FASTA/FASTQ(.gz) file | single-end only: no pair option, no `-p` (`cli.py:65-73`). Paired data must be concatenated (or interleaved: then mates are treated independently). Not BAM/CRAM |
| `-n/--newloci` (`refind`) | `merged.denovo.tsv` from `merge` | first column `chr:start-end(strand)` (`R:26`) |
| `merge -m` | 2-col whitespace file `run_id sample_name` | docstring in `M:84` says `<sample> <run_id>` but code uses col1 = run_id (`M:66-74`); README agrees with code |

## Per-sample outputs (tab-separated, no header)

| File | Columns |
|---|---|
| `<reads_noext>.<bedprefix>.ref.genotype.tsv` | chrom, start, end, genotype (`1/1 1/0 0/0 NA`), index, strand, TEname (`F:152`) |
| `<reads_noext>.<seedprefix>.denovo.genotype.tsv` | chrom, start, end, genotype (`1/1`/`1/0`), index, strand (`D:164-165`); start/end are a 1-bp interval at the insertion point (`D:123-127`) |
| `<sample>.<seedprefix>.newloci.tsv` | chrom, start, end, loci, `0`, strand (`R:100`) |

`<reads_noext>` = `os.path.splitext` of basename: `s1.fq.gz` -> `s1.fq` for ref/denovo (`F:26`, `D:30`) but `split('.')[0]` -> `s1` for refind (`R:89`); `<seedprefix>` = BED prefix up to the first `.` (`D:31`).
There are NO read-support columns (no read counts, no read names in the final per-sample denovo file), so evidence cannot be audited from the outputs. `tmp/` keeps `denovo_in_tsv` and `ref.in/del` files (`D:127`, `F:30-31`); their `ref.del.tsv` contains read names and CIGAR info (`F:128`).

## Cohort outputs (with header; `merge`)

`merged.ref.all.tsv`, `merged.ref.rip.tsv`, `merged.denovo.tsv`, `merged.newloci.tsv`, `merged.denovo.all.tsv`, `merged.denovo.rip.tsv`, `merged.all.tsv`, `merged.rip.tsv` (+ `.renamed`). Columns: loci, TEname, [loci_length], count_1_percent, count_0_percent, count_1, count_0, count_1/1, count_1/0, count_0/0, count_NA, then one genotype column per sample.
Coordinates of denovo loci: 1-bp interval, BED-style 0-based; `loci` strings print `chr:start-end(strand)` with the BED start (interpretation: consistent 0-based, but a downstream VCF conversion must add 1).
{% endraw %}
