---
title: "toga2 — digest"
type: reference
topic: Program digests
generated: true
---

> Type: reference · Claude Code skill `toga2` · [source on GitHub](https://github.com/Toki-bio/knowlege/tree/main/.claude/skills/toga2)

**When to use:** Internals of TOGA2 (hillerlab/TOGA2 v2.0.12, Hiller lab ortholog projection - Tool to infer Orthologs from Genome Alignments, successor of TOGA1). Use when reading, running, debugging or tuning TOGA2; interpreting its outputs and loss classes (FI/I/PI/UL/L/M/PG/PP/N) or rejection reasons; preparing references (prepare-input from RefSeq GFF3), chains (make_lastz_chains, or chains from a Cactus HAL) and SpliceAI input; running it at scale on squamates or other non-mammal clades with several references and `integrate`; judging the orthology classifier (models, features, --use_long_distance_model, retraining); or extracting 1:1 orthologs and codon/protein FASTA for phylogenomics.

---

{% raw %}
# TOGA2 internals

> Type: reference (facts verified against the pinned commit, `file:line`) with marked `notes` (interpretation).

## Pinned source

| Field | Value |
|---|---|
| Repo | https://github.com/hillerlab/TOGA2 (wiki: TOGA2.wiki `1dc2a47`, 2026-11-21) |
| Version | v2.0.12 (`README.md`, `assets/changelog/changelog.md:1`) |
| Commit | `942b45c` = `942b45ca9ebcacbff931b34011f0b82192a67523` (2026-12-03) |
| Digested on | 2026-12-10 |
| Language / build | Python 3.13+ (click, xgboost 3.0.2, tensorflow 2.20 + spliceai 1.3.1), Rust (feature extraction, chain filter, UTRs), C (chain index), Cython; `Makefile`; Nextflow for parallel steps |
| Paper | Malovichko ... Hiller, bioRxiv 10.64898/2026.06.30.735536 (text in research_notes) |
| License | MIT (`LICENSE`) |

## What it does in three sentences

For every reference coding transcript and every alignment chain that overlaps it ("projection" =
transcript#chain), TOGA2 extracts synteny/intron/flank features in Rust and scores orthology with
TOGA1's unchanged XGBoost classifier, plus new rule-based processed-pseudogene calls. Projections that
pass are aligned exon by exon with CESAR2 (memory-binned parallel jobs), exon boundaries are corrected
with precomputed SpliceAI bigWigs, inactivating mutations are called and each projection gets a loss
class, which is rolled up to transcripts and genes. Query genes, orthology classes (1:1 ... many:many,
optionally refined by PRANK+IQ-TREE gene trees), UTRs, FASTA, GTF and UCSC tracks follow; `integrate`
merges runs from several references for one query.

## Where to look (read on demand)

| Question | File |
|---|---|
| Directory map, modes, pipeline steps with entry points, TOGA1->TOGA2 differences | `references/architecture.md` |
| Step-by-step trace of `run` (resume points, files per step) | `references/control-flow.md` |
| Chain input: format, score cutoffs, chain IDs, 2bit; HAL/Cactus route and pitfalls | `references/chains-and-hal.md` |
| Orthology classifier: models, features, training data, `-use_ld`, retraining for squamates | `references/orthology-classifier.md` |
| SpliceAI: `spliceai` mode, thresholds, correction modes, intron gain `-ig` | `references/spliceai.md` |
| Exact loss-class rules, exon presence, masking, PG/PP/retro, rejection reasons, gene trees | `references/loss-classes.md` |
| Output files and which ones to use for phylogenomics / selection | `references/io-formats.md` |
| 100+ squamate genomes with several squamate references: plan, bins, Nextflow/SLURM, integrate | `references/scale-squamates.md` |
| Gotchas, surprising defaults, help-text bugs, non-mammal pitfalls | `references/pitfalls.md` |
| Install, test, debug, resume | `references/build-run-test.md` |
| Lessons from the user's Sicista betulina->trizona run (v2.0.10a) | `references/field-notes-sicista.md` |

Start with `architecture.md` if TOGA2 is unfamiliar; with `scale-squamates.md` for the squamate project.

## Ten facts worth knowing before touching it

1. Classifier = TOGA1 model, not retrained (preprint l.845-846). `models/` ships only training TSVs
   (`train.tsv` 40,440 rows, `train_long_distance.tsv` 29,374 rows); `make` trains `se_model.dat`,
   `me_model.dat`, `ld_model.dat` locally (`Makefile:101-103`, `src/python/train_model.py:26-40`).
   ME features gl_exo, loc_exo, flank_cov, synt_log, intr_perc; SE gl_exo, flank_cov, exon_perc,
   synt_log (`src/python/modules/constants.py:394-401`). Threshold 0.5 (`constants.py:415`).
2. `--use_long_distance_model/-use_ld` (off, `toga2.py:476`) stacks a second XGBoost on the first
   model's score; its trainer is "taken from a standalone Jupyter notebook from TOGA1 dev branch ...
   not revised for TOGA2" (`train_model.py:150-153`). No accuracy data anywhere.
3. Chains: UCSC chain format, reference = target (tName), gz allowed only with a `.gz` extension
   (`src/rust/src/bin/chain_filter.rs:51`); score must be an integer (`:109-121`); chain ID = last
   header field, parsed as int and binary-searched (`src/python/modules/chain_bst_index.py:116-117`,
   `src/c/chain_bst_lib.c:185-186`) so IDs must be unique. `--min_chain_score` and
   `--min_orthologous_chain_score` default 15000 in `run` (`toga2.py:419-438`) but
   `min_chain_score` is 5000 in `from-config` defaults (`src/python/modules/defaults.py:44`).
4. No HAL code at all (grep "hal"/"cactus": 0 hits); the wiki HAL section is "To be expanded".
5. SpliceAI: `spliceai` mode runs the 5 original spliceai Keras models (`src/python/predict_with_spliceai.py:247-281`),
   6 Mb chunks + 50 kb flanks, 500 jobs, 5 GB each (`toga2.py:1757-1880`, `spliceai_manager.py:37`).
   `--min_splice_prob 0.02`, `--spliceai_correction_mode 3` (help text wrongly says 0 is default,
   `toga2.py:818-835`; `from-config` default really is 0, `defaults.py:97`). Intron-gain check `-ig`
   is OFF (`toga2.py:855`), although the preprint describes it as a default feature.
6. Loss rules live in `ProcessedSegment.classify_projection` (`src/python/modules/processed_segment.py:2072-2242`);
   thresholds in `src/python/modules/cesar_wrapper_constants.py:289-303` (0.6 / 0.35 / 0.2 / 0.49 / 0.5).
   "Middle 80%" in code excludes only the last 10% unless `-m10m` (`processed_segment.py:2056-2061`).
7. Transcript status = best projection status, gene = best transcript, order
   FI>I>PI>UL>L>M>PG>PP>N (`cesar_wrapper_constants.py:368-380`, `conservation_summary.py:366-460`).
   No isoform file -> no GENE rows.
8. CESAR jobs are binned by estimated RAM: bins 3,5,7,10,15 GB with 500,20,20,10,5 jobs; projections
   >15 GB are dropped unless `--allow_heavy_jobs` (`toga2.py:649-692`; formula
   `cesar_wrapper_executables.py:3154-3175`, changed in v2.0.12).
9. `integrate` merges per-reference runs via a JSON map; per overlap cluster it keeps the best loss
   status among `-l FI,I,PI,UL`, ties by reference priority; paralog/lost projections are added only if
   they bring >=15 bp AND >=30% novel exon sequence (`toga2.py:2020-2110`, `integrate.py:1572`).
10. Reference annotations shipped (`reference_annotation/README.md`): 4 mammals, 5 birds, 2 turtles,
    5 percomorph fish. No squamate; the preprint never mentions squamates. SpliceAI and CESAR2
    profiles are human-trained; `prepare-input` makes reference-specific CESAR2 profiles via intronIC.

## Open questions / unverified

- Query species of `models/train.tsv`: readme says "human vs rat" (`models/readme.md:5`), TOGA1 paper
  human-mouse; columns hold human ENST only. Source species of `train_long_distance.tsv` unstated.
- `create_train.ipynb`, cited by `models/readme.md`, is not in the repo: there is no script that builds
  labelled training rows from a run.
- Whether `cactus-hal2chains` output (external tool) works unmodified with TOGA2 (integer scores,
  blank-line separation, unique IDs, target = reference) was not tested here.
- Real per-genome CPU-hours, SpliceAI runtime, and classifier accuracy at squamate distances: not
  published, not measured.
- Two field-note claims passed on by the coordinator (CycloneSEQ homopolymer frameshifts inflating
  UL/L; a TOGA2 rerun crash on 9 Oct) are not documented in gene_ortho_flanks at `f86e88f`.

## Change log

- 2026-12-10: initial digest at `942b45c` (v2.0.12), with Sicista v2.0.10a field notes.
{% endraw %}

## Reference pages

- [architecture](architecture/) — Architecture
- [build-run-test](build-run-test/) — Build, run, test
- [chains-and-hal](chains-and-hal/) — Chain input, 2bit, and chains from a Cactus HAL
- [control-flow](control-flow/) — Control flow of `toga2.py run`
- [field-notes-sicista](field-notes-sicista/) — Field notes from the Sicista run (betulina -> trizona, TOGA2 v2.0.10a)
- [io-formats](io-formats/) — Input and output formats
- [loss-classes](loss-classes/) — Loss classes, exon presence, masking, PG/PP/retrogenes, gene trees
- [orthology-classifier](orthology-classifier/) — Orthology classifier: models, features, training, long-distance model, retraining
- [pitfalls](pitfalls/) — Pitfalls and gotchas
- [scale-squamates](scale-squamates/) — Running TOGA2 on 100+ squamate genomes with several squamate references
- [spliceai](spliceai/) — SpliceAI in TOGA2
