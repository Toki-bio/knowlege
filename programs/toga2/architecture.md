---
title: "toga2: Architecture"
type: reference
generated: true
---

> Part of the [toga2](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/toga2/references/architecture.md)

{% raw %}
# Architecture

> Type: reference. All paths relative to the TOGA2 repo root at
> `942b45ca9ebcacbff931b34011f0b82192a67523` (v2.0.12, 2026-12-03).

## Directory map

| Path | Role | Key files |
|---|---|---|
| `toga2.py` | click CLI for every mode (3,018 lines) | `run` 190-1353, `from-config` 1355, `prepare-input` 1420-1743, `spliceai` 1745-1996, `merge` 1998, `integrate` 2020-2239, `sequence-alignment` 2241, `postoga` 2493, `cookbook` 2616, `summary` 2638, `test` 2698, orthogroups 2731, toga2agora 2899 |
| `src/python/modules/toga_main.py` | `run` orchestrator class (3,281 lines) | `run()` 701, steps 1852-3242 |
| `src/python/modules/constants.py` | project constants, rejection reasons, cookbook | loss symbols 103-114, resume steps 122-137, features 393-416, `RejectionReasons` 471-510 |
| `src/python/modules/cesar_wrapper_constants.py` | alignment/loss constants | exon thresholds 183-204, loss thresholds 289-312, classes 319-380 |
| `src/python/modules/defaults.py` | defaults for `from-config` (differ from CLI!) | 44, 97 |
| `src/rust/src/bin/feature_extraction.rs` | projection features (chaintools) | header 14-16, flank 10 kb 345-361, formulas 575-700 |
| `src/rust/src/bin/chain_filter.rs` | score filter of the chain file | 1-136 |
| `src/python/modules/chain_bst_index.py` + `src/c/chain_bst_lib.c` | chain-ID -> byte-offset index | 98-154; qsort 185 |
| `src/python/classify_chains.py` | XGBoost scoring + pseudogene rules | 261-503 |
| `src/python/train_model.py` | trains se/me/ld models at install | 26-194 |
| `src/python/cesar_preprocess.py` | per-projection preprocessing: exon loci, search spaces, memory, HDF5 | NO_EXONS_ALIGNED 1455-1485, 2120-2137 |
| `src/python/schedulers/cesar_job_scheduler.py` | memory-bin job lists | |
| `src/python/cesar_exec.py` + `modules/processed_segment.py` (4,587 lines) | CESAR2 runs, SpliceAI correction, mutations, loss status | `classify_projection` 2072-2242 |
| `src/python/modules/intron_gain_check.py` | SpliceAI-guided gained introns (`-ig`) | |
| `src/python/modules/infer_query_genes.py` | query genes from projections | 48-58 |
| `src/python/modules/conservation_summary.py` | transcript/gene loss roll-up | 366-460 |
| `src/python/modules/initial_orthology_resolver.py`, `fine_orthology_resolver.py`, `final_orthology_aggregator.py` | orthology graph, weak edges, gene trees | 1200, 1240-1272; IQ-TREE cmd 32 |
| `src/rust/src/bin/utr_projector.rs` | UTR projection | caps 44-68, 371 |
| `src/python/modules/integrate.py` | multi-reference merge | 386-407, 727-1186, 1511-1620 |
| `src/python/modules/input_producer.py`, `gxf.py` | `prepare-input` (GTF/GFF3/BED, filters, intronIC, CESAR profiles) | gxf tags 22-53; GFF loop 895-960 |
| `src/python/predict_with_spliceai.py`, `modules/spliceai_manager.py` | `spliceai` mode | 247-281; 37 |
| `src/python/modules/parallel_jobs_manager.py` | Nextflow / Parasol / custom strategies | config stub 24-36 |
| `models/` | training TSVs only (models built by `make`) | `readme.md`, `train.tsv`, `train_long_distance.tsv` |
| `reference_annotation/` | 16 prebuilt references (tar.gz) | `README.md` |
| `supply/` | BLOSUM62/80, CESAR2 human profiles, Apptainer defs, `project_args.tsv` (test config), toga2stats | |
| `nextflow_configs/` | boilerplate Nextflow configs, not read by TOGA2 | `README.md` |
| submodules | `CESAR2.0`, `postoga`, `bed2gtf`, `toga2kbpython` (`.gitmodules`) | |

## Pipeline (run mode) and entry points

| # | Step (`--resume_from` name, `constants.py:122-137`) | Entry | Parallel? |
|---|---|---|---|
| 0 | `setup`: checks, chain filter + index, ref BED filter, U12, contig sizes | `toga_main.py:1852-2020` | no |
| 1 | `feature_extraction`: Rust features per transcript-chain pair | `toga_main.py:2021-2120` | no (legacy Python version is parallel) |
| 2 | `classification`: XGBoost + PP rules | `toga_main.py:2121-2181` -> `classify_chains.py` | no |
| 3 | `preprocessing` (+ fragment recovery) | `toga_main.py:2182-2303` | yes (300 jobs) |
| 4 | `aggregate_preprocessing_res` | `toga_main.py:2304` | no |
| 5 | `alignment`: CESAR2 + SpliceAI + mutations + loss | `toga_main.py:2357-2479` | yes, memory bins |
| 6 | `aggregate_cesar_res` | `toga_main.py:2480-2549` | no |
| 7 | `gene_inference` | `toga_main.py:2550` | no |
| 8 | `loss_summary` | `toga_main.py:2601` | no |
| 9 | `orthology` (+ gene-tree jobs) | `toga_main.py:2644-2765` | tree jobs (100) |
| 10 | `summarize_trees` | `toga_main.py:2766-2853` | no |
| 11 | `finalize`: UTRs, renaming, GTF, FASTA, gzip, postoga | `toga_main.py:2950-3195` | no |
| 12 | `ucsc_report`: bigBed + decorations | `toga_main.py:2877` | no |

The head process runs the whole pipeline and launches Nextflow (or Parasol) once per parallel step.

## TOGA1 -> TOGA2 differences visible in code or paper

| Area | TOGA1 | TOGA2 | Evidence |
|---|---|---|---|
| Classifier | XGBoost SE/ME | same model and features; optional LD model; `--legacy` reproduces TOGA1 spanning definition | preprint l.845-846; `classify_chains.py:120-129, 276-283` |
| Processed pseudogenes | post hoc on non-orthologous chains, exon_qlen >= 0.95 | also clipped_exon_qlen > 0.3 & clipped_intr_cover < 0.1, applied to orthologs too | `classify_chains.py:362-404`; preprint l.848-876 |
| Feature extraction | Python, parallel | Rust single thread (~70 s human-mouse) | preprint l.839-846; `--legacy_chain_feature_extraction` `toga2.py:1185` |
| CESAR | multi-exon mode over whole locus | exon-wise, dynamic search space | preprint l.878-882; `--toga1_compatible` `toga2.py:1193` |
| Loss classes | I, PI, UL, L, M, PM | FI new, PM dropped, PP new (PM constant still exists, never assigned) | wiki Loss-status-classification; `cesar_wrapper_constants.py:319-329`; `processed_segment.py:2072-2242` |
| Splice sites | none | SpliceAI correction, diverged-exon rescue, gained introns | `toga2.py:818-910` |
| Orthology | graph | + weak-edge pruning + PRANK/IQ-TREE gene trees for many:many <= 50 | `initial_orthology_resolver.py:1200`; `toga2.py:953-1014` |
| UTRs | no | projected with caps | `utr_projector.rs` |
| Multi-reference | no | `integrate` | `integrate.py` |
| Memory | one big job per transcript | bins 3-15 GB; 513x less memory, 6.1x faster (single core) | preprint l.118-143 |

## Design decisions (stated)

- "Apart from TOGA1's machine-learning classifier ... all other parts ... newly implemented in Python
  and Rust" (preprint l.791-792).
- Fragmented projections may not use fragments on the same contig since v2.0.10
  (`--enable_same_contigs`, `toga2.py:559`; changelog v2.0.10).
- Gene names are attached to transcripts as `transcript#gene`; `#` and `$` are internal delimiters
  (wiki Input-files, BED checklist).
{% endraw %}
