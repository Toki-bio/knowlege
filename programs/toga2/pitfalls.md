---
title: "toga2: Pitfalls and gotchas"
type: reference
generated: true
---

> Part of the [toga2](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/toga2/references/pitfalls.md)

{% raw %}
# Pitfalls and gotchas

> Type: reference (evidence at `942b45c`) + `notes` where marked.

## Defaults that surprise

| Parameter | `run` CLI default | Surprise | Evidence |
|---|---|---|---|
| `--spliceai_correction_mode` | 3 | help text says "0 ... [default]"; `from-config` default is 0 | `toga2.py:818-835`; `defaults.py:97` |
| `--min_chain_score` | 15000 | `from-config` and the test config use 5000 | `toga2.py:419`; `defaults.py:44`; `supply/project_args.tsv` |
| `--intron_gain_check` | off | preprint presents it as part of the method | `toga2.py:855`; preprint l.1020-1027 |
| `--use_long_distance_model` | off | unrevised TOGA1-dev model | `train_model.py:150-153` |
| `--annotate_processed_pseudogenes` | off | retrogenes not aligned/annotated by default | `toga2.py:541` |
| `--enable_spanning_chains` | off | spanning chains only decide L vs M | `toga2.py:531` |
| `--mask_n_terminal_mutations` | off | without it, "middle 80%" check starts at codon 0 | `processed_segment.py:2056-2061` |
| `--disable_fragment_assembly` | off; same-contig fragments disabled since 2.0.10 | | `toga2.py:550-566` |
| `--cesar_memory_limit` | 15 GB | heavier projections silently become EXCEEDS_MEMORY (N) | `toga2.py:683` |
| `--max_chains_per_transcript` | 100 | extra chains -> CHAIN_LIMIT_EXCEEDED | `toga2.py:577` |
| `--accepted_loss_symbols` | FI,I,PI,UL | L/M projections never enter orthology resolution | `toga2.py:941`; `constants.py:114` |
| `--assembly_gap_size` | 10 N | decides M vs L for unaligned projections | `toga2.py:629`; `cesar_preprocess.py:1461` |
| `tmp/` | symlink into `$TMPDIR` | node-local TMPDIR breaks resume and cluster jobs; use `--local_tmp` | changelog v2.0.9; `toga2.py:1250` |

## Input format traps

- Chain file without `.gz`/any extension panics; non-integer score panics; duplicated chain IDs break the
  binary-searched index; `#` lines and missing blank lines confuse chaintools (`chains-and-hal.md`).
- Isoform file with a header: header becomes a fake gene (wiki Input-files).
- Reference names with characters outside `[A-Za-z0-9.-#:]` are renamed by `prepare-input` (2.0.11+,
  `rename_map.tsv`) but rejected (ILLEGAL_NAME, N) by `run` if you skip `prepare-input`.
- `reg_<n>` reference names collide with TOGA2 provisional query names (wiki Input-files).
- `--no_isoform_file` makes each transcript a gene: alternative isoforms on one locus become many2one.
- Using a TOGA2 query annotation as the next reference: projections with frameshifts have CDS length
  not divisible by 3 and are rejected OUT_OF_FRAME (N) (`filter_ref_bed.py:219-221`). Run
  `prepare-input` on it or keep only FI/I projections (`field-notes-sicista.md`).

## Code bugs / inconsistencies seen

- `classify_chains.py:484` (`!= 2.0` then `.difference` of itself) makes PPGENE_ONLY never reported;
  `:497` uses `-` instead of `=` (dead code).
- `--resume_from` help refers to "-st flag set" running gene trees; `-st` is `--skip_gene_trees`
  (`toga2.py:365-366, 953-959`).
- `-max_intron_number` has a single dash (`toga2.py:902-903`).
- `models/readme.md` says human vs rat; mentions `create_train.ipynb` which is absent.
- `cookbook` text uses an outdated positional syntax and placeholders "HERE GOES SPLICEAI COMMAND
  EXAMPLE" (`constants.py:720-750`).
- `--use_long_distance_model` help: ">=1sps"; classify_chains help: "~1sps".
- Wiki pages Parallel-execution, Exon-annotation, Using-SpliceAI, prepare-input sections 3-6 are stubs.

## Pitfalls for non-mammal clades (squamates in particular; mostly `notes`)

1. Classifier trained on human-vs-mouse/rat features only; synt (genes per chain) and 10 kb flank
   coverage depend on gene density and intergenic length, and chain continuity at squamate distances.
   Expect more PG/one2zero at deep splits; pilot and compare `-use_ld`.
2. SpliceAI is human-trained; validated in turtle/chicken but not squamates. Check probabilities at
   known squamate sites.
3. CESAR2 default profiles are human; generate reference-specific ones with `prepare-input` + intronIC.
4. IQ-TREE model set includes Q.mammal but not reptile/bird models (`constants.py:755-765`).
5. Squamate genomes have large microchromosome-rich, repeat-rich regions and many assemblies are
   scaffold-level with 100-N joins; N runs >= 10 turn L into M only when the gap lies in the search
   space of an unaligned projection. Exons in gaps still produce M/PI, not loss.
6. Long-read assemblies with homopolymer indel errors produce frameshifts -> UL/L at the projection
   level; TOGA2 has no read-level check. Polish or confirm with reads before calling losses.
7. IG/TR gene segments (V/D/J) and olfactory/vomeronasal receptor and other tandem families dominate
   apparent losses; `prepare-input` separates IG/TR into immunoglobulin files from GFF3 tags, but not
   tandem families.
8. Gene loss is assessed per assembly; a heterozygous deletion on the primary haplotype looks like a loss.
9. toga2stats (`supply/toga2stats`) uses a placental ancestral gene set - not applicable to squamates.
10. `integrate` priority decides ties; put the closest reference first in the JSON (or set `priority`).
{% endraw %}
