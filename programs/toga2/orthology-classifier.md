---
title: "toga2: Orthology classifier: models, features, training, long-distance model, retraining"
type: reference
generated: true
---

> Part of the [toga2](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/toga2/references/orthology-classifier.md)

{% raw %}
# Orthology classifier: models, features, training, long-distance model, retraining

> Type: reference (code at `942b45c`, counts measured on the shipped TSVs) + `notes`.

## What ships and what is built

- `models/` holds only `readme.md`, `train.tsv` (40,440 data rows) and `train_long_distance.tsv`
  (29,374 rows). No `.dat` model files are in git.
- `make` -> `train_models` -> `python3 src/python/train_model.py` (`Makefile:13, 101-103`) writes
  `models/se_model.dat`, `me_model.dat`, `ld_model.dat` (`src/python/train_model.py:26-33`).
- `run` retrains SE/ME automatically if either file is missing (`toga_main.py:2126-2128`), not LD.
- joblib pickles are tied to Python/joblib/XGBoost versions; a mismatch dies with "Probably, models were
  trained with a different version of XGBoost" (`classify_chains.py:232-246`; `train_model.py:82-84`).
  Pinned xgboost==3.0.2, scikit-learn==1.7.1 (`assets/requirements/requirements.txt`).

## Hyperparameters (`train_model.py:35-40, 168-194`)

XGBClassifier, 50 trees, max_depth 3 (LD: 4), learning_rate 0.1, random_state 777, 5-fold stratified CV
only for logging accuracy; final fit on all rows.

## Training data

| File | Rows | Labels (y=1 ortholog / 0 paralog) | Split | Notes |
|---|---|---|---|---|
| `train.tsv` | 40,440 | 20,220 / 20,220 | SE (`single_exon`==1): 2,548 rows (592 / 1,956); ME: 37,892 (19,628 / 18,264) | human ENST transcript IDs; readme: "default train dataset (human vs rat)" (`models/readme.md:5`) |
| `train_long_distance.tsv` | 29,374 | 11,359 / 18,015 | single model, `single_exon` is a feature | human ENST#SYMBOL; has a precomputed `score` column (default-model probability); query species not stated |

Columns of `train.tsv` and meaning: `models/readme.md:10-32` (gene, gene_overs, chain, synt, gl_score,
gl_exo, chain_len, loc_exo, exon_cover, intr_cover, gene_len, ex_num, ex_fract, intr_fract, flank_cov,
exon_perc, chain_len_log, synt_log, intr_perc, single_exon, y). Labels came from Ensembl BioMart
homology types (`models/readme.md:68-75`). The preprint: "TOGA2 uses the same classifier model and classification
features as TOGA1" (l.845-846). TOGA1 paper reports human-mouse training; the readme's "rat" is
unresolved.

## Features (what each measures)

Computed per projection in `src/rust/src/bin/feature_extraction.rs` and derived in `classify_chains.py:290-294`.

| Feature | Definition (code) | Used by |
|---|---|---|
| `synt` / `synt_log` | number of reference genes (isoform file given) or transcripts intersected by the chain (`feature_extraction.rs:577-596`); log10 | SE, ME, LD |
| `gl_exo` | CDS bases aligned by the whole chain / all aligned bases of the chain (`:597`) | SE, ME, LD |
| `loc_exo` | for this transcript: aligned CDS / (aligned CDS + aligned intron) (`:626-631`) | ME, LD |
| `flank_cov` | aligned bases in 10 kb up + 10 kb down flanks / 20,000 (`:345-361, 654-655`) | SE, ME, LD |
| `exon_perc` | exon_cover / ex_fract (fraction, not percent) (`classify_chains.py:290`) | SE, LD |
| `intr_perc` | intr_cover / intr_fract (`classify_chains.py:293`) | ME, LD |
| `exon_qlen` | CDS coverage / chain query span without UTR (multi-exon chains) (`:603`) | TOGA1 PP rule |
| `clipped_exon_qlen`, `clipped_intr_cover` | CDS-clipped analogues (preprint l.860-874) | TOGA2 PP rule |
| `score` | SE/ME probability | LD only |

Feature lists: `src/python/modules/constants.py:394-412` (duplicated in `classify_chains.py:36-54`).

## Classification rules (`classify_chains.py:261-503`)

1. Spanning projections: `exon_cover == 0` (TOGA1 `--legacy`: also `synt > 1`) -> pred -1 (276-283, 355).
2. Classified set: `exon_cover > 0 & synt > 0` (287); SE if `ex_num == 1`, ME if > 1 (297-298).
3. pred = P(ortholog); ORTH if >= `--orthology_threshold` 0.5, else PARA (467-470).
4. LD model (if `-use_ld`): rename pred -> score, add single_exon, re-predict, replace pred (318-352).
   It therefore overrides, not refines, the first model's call; the log prints before/after counts.
5. Processed pseudogenes (ME only) -> pred -2:
   - TOGA1 rule: synt == 1 & exon_qlen > 0.95 & pred < 0.5 & exon_perc > 0.65 (363-369);
   - TOGA2 rule: (pred < 0.5, or not the best of several orthologous chains) &
     clipped_exon_qlen > 0.3 & 0 <= clipped_intr_cover < 0.1 (373-404; constants 55-56).
6. `--min_orthologous_chain_score` drops non-PP projections with gl_score below it (409-439).
7. Transcripts with nothing classified -> NO_PROJ (status M) in `rejection_report.tsv` (482-503).

Bugs seen (harmless now): line 484 compares `!= 2.0` and takes `.difference` of the same set, so
`ppgene_only` is always empty; line 497 `rej_line: str - ...` is an annotation, not an assignment.

## `--use_long_distance_model` status

- Flag `-use_ld` default False (`toga2.py:476-484`); help: "relevant at molecular distances >=1sps";
  `classify_chains.py:96-107` says "~1sps".
- Trainer comment: "taken from a standalone Jupyter notebook from TOGA1 dev branch. The model has not
  been revised for TOGA2 release, hence both the model predictors and model training code can change"
  (`train_model.py:150-153`). Not mentioned in the preprint; no validation data.
- notes: for snake vs lizard or gekkotan vs other squamates (deep splits, likely >= 1 subst/site at
  neutral sites) it is the only built-in option; run with and without on one pair and compare one2one
  and FI/I counts before using it at scale.

## Retraining for squamates: what exists and what is missing

Exists:
- `train_model.py --default_dataset X.tsv --long_distance_dataset Y.tsv -o DIR` (`train_model.py:44-76`).
  For the default dataset it reads columns directly: needs `single_exon`, `y`, and the derived columns
  `exon_perc`, `synt_log`, `intr_perc` already computed (123-143). The LD path derives them itself
  (158-162). Training hyperparameters are hardcoded.
- Features for any pair: `meta/projection_features.tsv` from a TOGA2 run (raw columns; derive
  `exon_perc = exon_cover/ex_fract`, `synt_log = log10(synt)`, `intr_perc = intr_cover/intr_fract`,
  `single_exon = ex_num == 1`).
- Use the result with `--single_exon_model` / `--multi_exon_model` (`toga2.py:458-475`).

Missing:
- No labelling script; `create_train.ipynb` named in `models/readme.md` is not in the repo.
- No squamate truth set. Labels would need curated orthologs/paralogs per (transcript, chain), e.g.
  from Ensembl Compara for species pairs with Ensembl annotation (Anolis, Podarcis, Python?), or from
  conserved synteny + reciprocal best hits, with paralogous chains as negatives.

notes: minimal retraining plan
1. Pick 2-3 squamate pairs at the distances of interest with good RefSeq annotation on both sides.
2. Run TOGA2 to `--halt_at classification` to get `projection_features.tsv`.
3. Label transcript-chain rows: positive = chain whose query locus contains the RefSeq/Compara ortholog;
   negative = other chains overlapping a different paralog locus. Balance classes, keep SE separate.
4. Train with `train_model.py`, compare CV accuracy and one2one counts against the shipped models.
Synteny and flank features depend on gene density and intergenic length; squamate genomes differ from
human-mouse, which is the main reason a refit could matter.
{% endraw %}
