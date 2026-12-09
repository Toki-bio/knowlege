---
title: "typesine — digest"
type: reference
topic: Program digests
generated: true
---

> Type: reference · Claude Code skill `typesine` · [source on GitHub](https://github.com/Toki-bio/knowlege/tree/main/.claude/skills/typesine)

**When to use:** Use when reading, running, evaluating or debugging TypeSINE (NaisuYang/TypeSINE, mobilome/TypeSINE) - short-read genotyping of SINE retrotransposon insertion polymorphisms (RIPs): what its modes really do, whether it discovers non-reference insertions, thresholds, evidence types, pitfalls. Digest of the code at v1.0.0, not of the README.

---

{% raw %}
# TypeSINE internals

> Type: reference (facts verified against the pinned commit; items marked `interpretation` are not verified by running anything). The code was only READ, never executed.

## Pinned source

| Field | Value |
|---|---|
| Repo | https://github.com/NaisuYang/TypeSINE (README says clone `mobilome/TypeSINE`; commits by `mobilome` after 2025-05) |
| Version / tag | v1.0.0 (`typesine_modules/__init__.py:3`) |
| Commit | `39af1f6` = `39af1f6f0f60dcccd629892f1dfb4714989ada91` (2026-08-01, "update README") |
| Digested on | 2026-12-02 |
| Language / build | Python 3.8+ (pandas) driving `bwa-mem2`, `samtools`, `bedtools`, awk via `subprocess(shell=True)` |
| License | MIT |
| Preprint | bioRxiv 10.1101/2025.05.21.653756 "TypeSINE: ... Body Size Variation in Pigs" (abstract only read; full text not read) |

## What it does in three sentences

It maps single (unpaired) short-read FASTA/FASTQ files with bwa-mem2 to tiny derived FASTA files (30 bp upstream + 30 bp of SINE start, upstream flank, downstream flank, seed sequences) and calls genotypes from the PRESENCE of at least one read that aligns to them; there is no read-depth model, no pair information, no statistics. `ref` genotypes loci given in the BED; `denovo` finds non-reference insertions by anchoring reads that start with a frequent 30-mer SINE 5' seed and whose remaining flank maps to the reference at the junction; `refind` re-checks those candidates in other samples for the EMPTY allele only. `merge` builds cohort tables.

## Where to look (read on demand)

| Question | File |
|---|---|
| Module layout, who calls what, index files | `references/architecture.md` |
| Step-by-step trace of ref / denovo / refind / merge with commands and thresholds | `references/control-flow.md` |
| Input / output formats and columns | `references/io-formats.md` |
| Bugs, hard-coded values, silent drops | `references/pitfalls.md` |

## Ten facts worth knowing before trusting it

1. There is NO "Pipeline A / Pipeline B" in the code; the modes are `ref`, `denovo`, `refind` (+ `index`, `merge`) (`cli.py:141-279`, `preprocessing.py:131-188` modes "1","2","3"). The code was fully restructured in the v1.0.0 release (commit 1d987a0, 2026-07-31); the 2025-05 commits were a different layout (`core/`, `utils/`).
2. `denovo` CAN find non-reference insertions: candidate loci come from reads (seed 30-mer then flank mapping to the reference), not from the BED (`denovo_rip_finder.py:60-139`). The BED only supplies the seed 30-mers.
3. Seeds = first 30 bp of annotated SINEs (strand-aware), only exact identical 30-mers occurring MORE THAN 100 times in the BED (`preprocessing.py:234`, `$1 > 100`). Rare/young subfamilies fall below this.
4. Only the 5' junction is used (read must start with the seed after >=30 bp of flank: `denovo_rip_finder.py:75`); no 3' end, no polyA, no TSD, no discordant pairs, no depth.
5. One supporting read is enough: the per-locus read count is computed (`bedtools merge ... count`, `:119`) but never thresholded.
6. `denovo` genotypes are only `1/1` or `1/0`; `1/0` = at least one read matches the 60 bp empty-site sequence (`:145-164`). `0/0` never comes from `denovo`.
7. Cohort candidate list (`merged.denovo.tsv`) keeps ONLY loci that are `1/0` in some sample (`result_merger.py:215`); a locus that is 1/1 in all samples is dropped from re-finding.
8. `refind` records only absence evidence (`"0"`); a sample with no evidence stays `NA`, not 0/0 or 1/1 (`denovo_rip_refinder.py:100`, `result_merger.py:289`).
9. `refind` drops the first hit line of every sample: `awk 'NR > 1'` on a headerless file (`denovo_rip_refinder.py:100`).
10. No tests, no example data, no CI in the repo (`git ls-files`).

## Open questions / unverified

- Whether the preprint's "Pipeline A/B" correspond to ref/denovo (preprint full text not read).
- Real sensitivity/FDR on non-pig data: nothing was run.
- Behaviour with soft-masked (lowercase) reference in the seed counting (`interpretation`, see pitfalls).

## Change log

- 2026-12-02: initial digest at `39af1f6`.
{% endraw %}

## Reference pages

- [architecture](architecture/) — Architecture (commit 39af1f6f0f60dcccd629892f1dfb4714989ada91)
- [control-flow](control-flow/) — Control flow per mode (commit 39af1f6)
- [io-formats](io-formats/) — Input and output formats (commit 39af1f6)
- [pitfalls](pitfalls/) — Pitfalls and gotchas (commit 39af1f6)
