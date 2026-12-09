---
title: "typesine: Pitfalls and gotchas (commit 39af1f6)"
type: reference
generated: true
---

> Part of the [typesine](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/typesine/references/pitfalls.md)

{% raw %}
# Pitfalls and gotchas (commit 39af1f6)

All items verified by reading the code at the cited lines unless marked `interpretation`. Nothing was executed.

## Design limits that matter for discovering NON-REFERENCE insertions

- Only the SINE 5' junction is used; the seed is the first 30 bp of annotated SINEs (`preprocessing.py:234`; `denovo_rip_finder.py:62,75`). No 3' junction, polyA, TSD, soft-clip clusters from both sides, discordant pairs or depth. One side only, one read only (`:119` count never filtered).
- Seeds need an exactly identical 30-mer present more than 100 times in the BED (`preprocessing.py:234`). A young/small subfamily with <=100 copies, or one whose first 30 bp differ, gives no seed (new insertions of exactly the kind wanted). Seeds are taken from the reference annotation, so SINE families absent from the BED are invisible. `interpretation`: if the FASTA is soft-masked, getfasta keeps case, so lower-case and upper-case copies of the same 30-mer are counted separately and may each stay under 100.
- Junction must be exact: query overlap of seed and flank alignment must be exactly 0 (`denovo_rip_finder.py:116`, `pipeline_utils.py:301-310`); microhomology/ambiguity at the junction, or a mismatch near it, silently rejects the read. Reads whose seed sits at the very start of the read (no flank) cannot be used (`:75`, soft clip >29), so with 150 bp reads usable positions are limited and reads shorter than ~65 bp fail.
- No MAPQ or uniqueness filter on the flank mapping (`:84`): flanks in repeats map to an arbitrary copy and create a wrong locus. No filter against the reference's own unannotated SINEs except the seed test of the empty site (`:139`), which removes sites where the 30 bp after the junction matches a seed (diverged reference copies with a mutated 5' 30-mer pass and look like new insertions in `interpretation`).
- Read names are dict keys (`:93-105`): duplicate read names (R1 and R2 concatenated without /1 /2 suffix handling, or multiple alignments of one read) overwrite each other.
- Genotyping is presence/absence of >=1 read: `1/1` is called when ZERO empty-site reads exist (`:162-164`), so at 10x a heterozygote is often called `1/1`; there is no depth model, no minimum read count, no `0/0` from `denovo`. `refind` only adds `0` and never `1` (`denovo_rip_refinder.py:100`), so samples without a read stay `NA`, which the cohort stats exclude (`result_merger.py:61-63`). A sample whose individual lacks the insertion needs an empty-site read to be called `0/0`.
- Candidate list for the cohort is only loci that are `1/0` somewhere (`result_merger.py:215`): insertions homozygous in the discovery sample(s) are not carried into `refind`. Merged intervals >=6 bp are dropped (`:219`).
- Secondary: reference SINE copies missing in an individual: `ref` mode gives `0/0` only if a read links the 30 bp upstream flank to the 100 bp downstream flank with query offset -1 or 0 (`reference_rip_finder.py:125`); loci with other offsets, or with a repeat in the flanks, give `NA` or `1/0`. Presence also needs a read spanning the 5' junction, so low coverage gives many `NA`.

## Bugs / fragile code

- `denovo_rip_refinder.py:100`: `awk 'NR > 1'` on a headerless file drops the first hit of every sample (the same on `:26` is correct because that input has a header).
- `reference_rip_finder.py:82,85`: `log_error` used but not imported (`:7-16`) -> NameError instead of the intended message when samtools/bedtools fail.
- `merge`: `fillna('1/0')` for any genotype pair not in the map (`result_merger.py:303`), e.g. `1/1` + `0/0` becomes `1/0` silently; docstring says `<sample> <run_id>` order but code uses run_id first (`:84` vs `:66-74`).
- Every bwa-mem2 call has `2> /dev/null` and pipelines lack `pipefail`: an aligner crash inside a pipe can yield an empty result file with exit 0 (`interpretation`; `denovo_rip_finder.py:60,84,145`).
- Sample/file naming differs between modes (`splitext` vs `split('.')[0]`, `reference_rip_finder.py:26` vs `denovo_rip_refinder.py:89`): `s1.fq.gz` gives `s1.fq...` in `ref`/`denovo` but `s1...` in `refind`; sample names containing a dot are truncated at the merge (`result_merger.py:167`).
- Index compatibility is checked only by basenames (`preprocessing.py:72-106`).
- `--overwrite` removes `tmp/` files that may not exist (`denovo_rip_finder.py:~42-44`, `reference_rip_finder.py:36-38`) -> FileNotFoundError (`interpretation`).
- No tests, no example data, no CI in repo.

## Hard-coded values (species-specific?)

No pig-specific sequence or path in the code (checked by search for pig/path strings); a comment mentions `OcuSINE` (rabbit SINE) as a file-name example (`denovo_rip_finder.py:31`). The pig bias is in the DEFAULTS tuned on pig: 30 bp seed, seed count >100, scores T20/T29/T30/T50, soft-clip 20/30, flank 30/100 bp, merged width <6 bp, `-B4 -O4` (all in the lines cited in control-flow.md). Nothing is configurable from the command line except threads, overwrite and debug (`cli.py:50-107`).

## Defaults that surprise

| Parameter | Default | Why it matters |
|---|---|---|
| seed count | > 100 | excludes small subfamilies |
| support | 1 read | no error control |
| genotype 1/1 | no empty read | het under-call at low depth |
| refind | absence only | NA is not 0/0 |
| cohort candidates | 1/0 only | homozygous-in-all not re-found |

## Commit history / preprint

12 commits: 2025-05-10..16 (author NaisuYang, 9 commits, layout `TypeSINE.py` + `core/` + `utils/`), then 2026-07-31 two "release v1.0.0" commits (author mobilome) that delete that layout and add `typesine_modules/` (2301 insertions, 1121 deletions), and 2026-08-01 README update. The current code is therefore a rewrite made ~14 months after the 2025-05-26 preprint; whether it equals the pipeline used for the preprint's pig results cannot be established from the repo (`interpretation`; preprint full text not read, only abstract).
{% endraw %}
