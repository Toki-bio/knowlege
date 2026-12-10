---
title: "toga2: SpliceAI in TOGA2"
type: reference
generated: true
---

> Part of the [toga2](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/toga2/references/spliceai.md)

{% raw %}
# SpliceAI in TOGA2

> Type: reference (`942b45c`) + `notes`.

## Generating predictions: `toga2.py spliceai`

| Option | Default | Evidence |
|---|---|---|
| `--query_2bit` | required | `toga2.py:1750` |
| `--chunk_size/-c` | 6,000,000 bp per chunk | `toga2.py:1757` |
| `--flank_size/-f` | 50,000 bp overlap each side (capped at chunk size) | `toga2.py:1768`; `spliceai_manager.py:160-169` |
| `--min_contig_size/-m` | 500 bp | `toga2.py:1779` |
| `--round_to` | 4 decimals | `toga2.py:1788` |
| `--min_prob` | 0.001 (lower values not written to bigWig) | `toga2.py:1796` |
| `--job_number/-j` | 500 | `toga2.py:1805` |
| `--parallel_strategy/-s` | local (note: `-s` here, `-c` in `run`) | `toga2.py:1814` |
| `--memory_limit` | 5 GB per job | `toga2.py:1879`; `spliceai_manager.py:37` |
| `--nextflow_config_file/-nc` | single file (in `run` it is a directory) | `toga2.py:1849` |

Model: the five original SpliceAI Keras models `spliceai{1..5}.h5` from the `spliceai` 1.3.1 package,
averaged; context 10,000 nt (N-padded) (`src/python/predict_with_spliceai.py:238-281`). TensorFlow
2.20 (`assets/requirements/requirements.txt`); runs on CPU unless TF finds a GPU (no GPU option in TOGA2).
Output: four bigWigs `spliceAiDonorPlus.bw`, `spliceAiAcceptorPlus.bw`, `spliceAiDonorMinus.bw`,
`spliceAiAcceptorMinus.bw` (`constants.py:29-34`), checked by `run` (`toga_main.py:1791-1811`).
With `--input_directory` the SpliceAI dir is searched in the query bundle (wiki Input-files).

Preprint validation (l.175-218): human-trained SpliceAI at 0.02 recovers >=98.7% donors and
>=98.8% acceptors in 8 non-human vertebrates incl. slider turtle and chicken; only 0.64% of non-site GT
and 0.46% of non-site AG pass. No squamate was tested.

## Use in `run`

| Option | Default | Meaning | Evidence |
|---|---|---|---|
| `--spliceai_dir/-sai` or `--no_spliceai` | one is required | | `toga2.py:282-305` |
| `--spliceai_correction_mode/-scm` | **3** | 0 none; 1 missing/deleted exon boundaries; 2 mutated canonical U2 sites; 3 all canonical U2 sites when an alternative has higher support; 4 +mutated GT-AG U12; 5 +mutated/unsupported GT-AG U12; 6 all canonical U2 + all U12; 7 all U2 incl. non-canonical + U12 | `toga2.py:818-835` |
| `--min_splice_prob/-msp` | 0.02 | minimum probability to consider a site | `toga2.py:836` |
| `--splice_prob_margin/-spm` | 0.02 | for sites with 0 < x < msp, ignore alternatives below x + margin | `toga2.py:845` |
| `--intron_gain_check/-ig` | **False** | SpliceAI-guided query-specific introns | `toga2.py:855` |
| `--intron_gain_threshold/-igt` | 0.5 | (preprint: candidate intron may occupy at most 50% of the reference exon) | `toga2.py:863`; preprint l.1044-1049 |
| `--min_intron_prob_trusted/-mipt` | 0.1 | both support features (>=30 bp insertions; frameshift/stop inside) | `toga2.py:872` |
| `--min_intron_prob_supported/-mips` | 0.2 | one support feature | `toga2.py:882` |
| `--min_intron_prob_unsupported/-mipu` | 0.8 | no support feature | `toga2.py:892` |
| `-max_intron_number/-mnn` | 4 gained introns per exon (note single dash in long name) | | `toga2.py:902-910` |

Plumbing: `-msp/-spm` are passed to alignment jobs only if a SpliceAI dir exists; `-ig` and its
thresholds only if `-ig` and a SpliceAI dir (`toga_main.py:2399-2421`). `-scm` is always passed (2377).

Exon presence: an exon is Present if it overlaps its chain locus, or has >=45% nucleotide identity and
>=20% BLOSUM, or has SpliceAI support >= threshold at both splice sites (one for terminal exons)
(wiki Loss-status-classification "Exon presence"; constants `cesar_wrapper_constants.py:203-204`).
So SpliceAI can rescue highly diverged exons "regardless of their sequence similarity" (preprint l.992-995).
`MAX_DEV_FROM_SPLICEAI = 600` bp limits shifts (`cesar_wrapper_constants.py:199`).

## Discrepancies

- Help text of `-scm` says "0 - no correction [default ...]" while the coded default is 3
  (`toga2.py:822-829`, `show_default=False`); `from-config` really defaults to 0 (`defaults.py:97`).
  A config-file run without `spliceai_correction_mode: 3` silently uses no correction.
- `-ig` off in code; the preprint describes gained-intron identification as part of the method and
  only says it "can be disabled by the user" (l.1020-1027). To reproduce the paper, pass `-ig`.
- `intron_gain_check: False` also in `defaults.py:83`.

## Compute (notes)

- No published SpliceAI runtime. Cost is genome length x 5 models; with 6 Mb chunks a 2 Gb squamate
  genome is ~340 chunks plus overlaps; 500 CPU jobs at 5 GB. Run once per query and reuse for all
  references.
- SpliceAI needs only the query, so it can run while chains are being built.
- Sanity check for squamates: read probabilities at RefSeq splice sites of a squamate reference
  (bigWigToWig over known sites) before trusting 0.02.
{% endraw %}
