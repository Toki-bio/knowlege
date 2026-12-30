---
name: megane
description: Internals of MEGAnE v1.0.1.beta (shohei-kojima/MEGAnE), the short-read caller and genotyper of polymorphic mobile element insertions (Alu, L1, SVA) and absences. Use when reading, running, debugging or explaining MEGAnE, its thresholds, its handling of insertions inside reference repeats, or when comparing it with another insertion caller.
---

# MEGAnE internals

> Type: reference (facts read in the pinned commit) with marked `notes`.

## Pinned source

| Field | Value |
|---|---|
| Repo | https://github.com/shohei-kojima/MEGAnE |
| Version / tag | v1.0.1.beta |
| Commit | `0f23d36cbc151968bed88abca6defa9b39a567af` (2022-04-12) |
| Newer upstream | master `478671a` (2023-03-07), not digested |
| Digested on | 2026-12-30 |
| Language / build | Python 3 + C++ (htslib), docker image `shoheikojima/megane:v1.0.1.beta` |
| License | MIT |

## What it does in three sentences

It takes a mapped BAM/CRAM and collects soft clips and distant mates, and finds which clips are mobile elements with blastn.
It pairs a left and a right breakpoint at most 50 bp apart, treats candidates inside a similar reference element separately, and sets the read threshold from the sample's own distribution.
It then genotypes each insertion from target-site duplication depth, reads spanning the empty site, and discordant reads.

## Where to look (read on demand)

| Question | File |
|---|---|
| Which script does what, in which order, with which cut-offs | `references/control-flow.md` |
| Non-obvious behaviour, failed runs, what is not covered | `references/pitfalls.md` |

## Ten facts worth knowing

1. Entry point for one sample: `1_indiv_call_genotype.py`; the stages are called in order at lines 185-299, genotyping from 364.
2. There is no mapping-quality test in the read extraction (`cpp/extract_discordant.cpp:816-1049`). Uniqueness is checked later, and only for candidates inside a similar reference element.
3. `XA` alternative hits are parsed by the code but switched off (`extract_discordant.cpp:877`, commented out "for compatibility"); `SA` is used.
4. Clip length minimum is 20 bp (`docs/parameter_settings.txt:1`), one breakpoint per alignment.
5. A poly(A) clip counts as one side of an insertion, so a pair can be "element + poly(A)".
6. Left and right breakpoints must be less than 50 bp apart either way (`scripts/pair_breakpoints.py:119`); one read per side is enough here.
7. Overlap with a reference repeat removes a candidate only if that repeat is *similar* to the inserted one (`pair_breakpoints.py:353-366`); similarity comes from a blastn of the repeat library against itself (`1_indiv_call_genotype.py:189-192`).
8. Those candidates get a second chance if the longest mapped flank is unique in the genome (`scripts/process_mapped_seq.py:129-150`).
9. The read-count cut-off is learned per sample: lower bound of a 99 % interval of a fitted Gaussian, or the 0.1 % percentile (`scripts/filter_candidates.py:42-46, 107, 205`).
10. Final PASS means only that the spanning-read and TSD-depth values are not outliers (`scripts/merge_allele_evidence_ins.py:868-880`).

## Open questions / unverified

- How the outlier limits themselves are fitted (`scripts/allele_count_ins.py`) was not read line by line.
- Joint calling, absent elements, L1 details and the imputation helper were not read.
- Whether master fixes the traps in `pitfalls.md` was not checked.

## Change log

- 2026-12-30: initial digest at `0f23d36`.
