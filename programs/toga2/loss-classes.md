---
title: "toga2: Loss classes, exon presence, masking, PG/PP/retrogenes, gene trees"
type: reference
generated: true
---

> Part of the [toga2](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/toga2/references/loss-classes.md)

{% raw %}
# Loss classes, exon presence, masking, PG/PP/retrogenes, gene trees

> Type: reference (`942b45c`; wiki Loss-status-classification) + `notes`.

## Classes and ranks

`NUM_TO_CLASS` (`src/python/modules/cesar_wrapper_constants.py:368-380`):
N -1 < PP 0 < PG 1 < PM 2 < M 3 < L 4 < UL 5 < PI 6 < I 7 < FI 8. PM exists only for TOGA1 compatibility;
`classify_projection` never assigns it. Colors: FI 0,0,100; I 0,0,200; PI 0,200,255; UL 255,160,120;
L 255,50,50; M 130,130,130; PG 159,129,112; PP 250,50,200 (`cesar_wrapper_constants.py:338-366`).

## Projection classification (`processed_segment.py:2072-2242`), in order

Codon status string: I intact, L hit by an unmasked inactivating mutation, D deleted, M missing,
A alternative frame (`processed_segment.py:1952-2028`). Metrics (`:2030-2071`):
- `longest_fraction_strict` = longest run without L (M removed, D removed) / all codons;
- `longest_fraction_relaxed` = same with M counted as intact;
- `total_intact_fraction` = (I + A) / non-missing codons;
- `middle_is_intact` = no L in codons [0 or first10 : last10] - the first 10% is excluded only with
  `-m10m`; `middle_is_present` = no M in [first10 : last10].

| Order | Condition | Status |
|---|---|---|
| 1 | no critical mutations and longest_fraction_strict > 0.6 | FI if no architecture-affecting (masked) mutation, else I (2086-2100) |
| 2 | all exons Deleted | L (2102-2105) |
| 3 | total_intact_fraction < 0.35 | L (2107-2110) |
| 4 | longest_fraction_relaxed < 0.2 | L (2112-2115) |
| 5 | all exons Missing, or query protein all X/* | M (2117-2127) |
| 6a | middle intact & total_intact_fraction < 0.49 | UL (2155-2160) |
| 6b | middle intact, no missing exon, or missing exons outside middle | I (2161-2169) |
| 6c | middle intact, missing in middle, missing < 50% of CDS | PI; else M (2170-2178) |
| 7 | single-exon with mutation in middle: >1 affecting mutation and strict < 0.6 | L, else UL (2183-2194) |
| 8 | multi-exon, strict < 0.6: affected exons >= threshold (1 exon->1; <=10 exons->2; >10 -> 20% of non-missing exons, `cesar_wrapper_executables.py:3076-3090`), or a >40%-of-CDS exon deleted or with >=2 mutations | L, else UL (2196-2236) |
| 9 | multi-exon, strict >= 0.6 | UL (2237-2242) |

L and M are turned into PG for paralogous and PP for processed-pseudogene projections
(`_alt_loss_status`, `processed_segment.py:3779-3784`). Thresholds: `cesar_wrapper_constants.py:289-303`.

notes: the wiki says PI requires ">= 50% present"; code tests "missing < 50%". Same thing. The wiki's
"Lost if >= 65% deleted by frame-preserving deletions" corresponds to rule 4 (relaxed < 0.2) and
`NON_DEL_LOSS_THRESHOLD` only indirectly; no 0.65 constant is in `classify_projection`.

## Exon presence (wiki + constants)

Present if overlap with chain locus, or nuc identity >= 45% and BLOSUM >= 20% (`MIN_ID_THRESHOLD`,
`MIN_BLOSUM_THRESHOLD`, `cesar_wrapper_constants.py:203-204`), or SpliceAI support at both sites.
Missing if outside chain or search space has assembly gaps, or alignment >= 90% N. Otherwise Deleted.
Assembly gap = N run >= `--assembly_gap_size` 10 (`toga2.py:629`; `cesar_wrapper_constants.py:194`).

## Masking (wiki Loss-status-classification "Inactivating mutations")

Masked: mutations in first 10% if an in-frame alternative ATG exists (any with `-m10m`); last 10%;
compensated frameshifts; frame-preserving exon deletions; stops matching reference stops
(selenocysteine/readthrough); non-canonical sites of U12 or reference-non-canonical U2 introns;
missing start/stop. Unmaskable reason/type lists: `cesar_wrapper_constants.py:261-284`. Indels >= 50 bp
are BIG_INS/BIG_DEL (`BIG_INDEL_SIZE`, `:308`). Masked mutations can still tip UL->L (TOGA2 change, wiki).

## Transcript and gene roll-up (`conservation_summary.py:366-460`)

Transcript = max status over non-rejected orthologous projections; else the most compact spanning chain;
else max over rejected non-second-best orthologs; else PG if any surviving paralog (M if all paralogs
discarded -> ALL_PARALOGS_REDUNDANT); PP-only -> M. Gene = max over transcripts, missing transcripts
count as N (449-458). PP never rescues a gene (wiki "Retrogenes do not rescue a gene loss").

## Status of rejected items (`constants.py:471-510`, wiki Rejection-reasons)

| Reason | Level | Status | Step |
|---|---|---|---|
| ILLEGAL_NAME, NON_CODING, OUT_OF_FRAME, SHORT_EXON, SHORT_INTRON, NMD, FISSION/FUSION, LENGTH_FILTER | transcript | N | setup / prepare-input |
| CHROM_UNALIGNED, TRANSCRIPT_UNALIGNED, NO_PROJ, PPGENE_ONLY, MULTIPLE_ORTHOLOGY, NO_CHAINS, ZERO_ORTHOLOGY | transcript | M | feature extraction / classification / preprocessing |
| INSUFFICIENT_CHAIN_SCORE | projection | L | classification |
| NO_EXONS_ALIGNED | projection | L, or M with gap in search space | preprocessing |
| CHAIN_LIMIT_EXCEEDED, CHIMERIC, HEAVY, REDUNDANT | projection | N | preprocessing / alignment |
| ALL_ORTHS_DISCARDED | transcript | best status of its projections or M (`initial_orthology_resolver.py:1248-1257`) | orthology |
| WEAK_EDGE, GENE_TREE_REJECTION, SECOND_BEST, REDUNDANT_PARALOG/PPGENE | projection | as computed | orthology / gene inference |

## Paralogs, processed pseudogenes, retrogenes

- PP calls: `orthology-classifier.md` (pred -2). By default PP projections are not aligned; a BED9
  `processed_pseudogenes.bed` of merged spans is written. With `--annotate_processed_pseudogenes/-pp`
  they are CESAR-aligned; FI/I ones become `#retro` projections and `retro_` query genes
  (`toga2.py:541-548`; wiki Top-level-files).
- Paralogous projections are used only when a transcript has no orthologous projection, unless
  `--annotate_paralogs` (v2.0.9: kept only with status >= UL, max 5 per locus;
  `infer_query_genes.py:55-58, 995`). FI/I/PI/UL paralogs get the `#paralog` suffix and `paralog_` genes.

## UTRs (`toga2.py:1016-1057`; `src/rust/src/bin/utr_projector.rs`)

Projected UTR exon dropped if longer than both 2.5x reference length and 3000 bp (`utr_projector.rs:371`);
non-adjacent UTR exons dropped if the query distance exceeds both relative and absolute distance caps
(`:428`). `--no_utr_boundary_extrapolation`, `--no_adjacent_utr_extra`, `--fixed_adjacent_utr_extra`,
`-no_utr` change this.

## Gene-tree resolution (orthology step)

- many:many cliques with <= `--max_clique_size` 50 members (`toga2.py:969`;
  `initial_orthology_resolver.py:1200`), skipped with `--skip_gene_trees/-st`.
- PRANK `-seed=12345 -protein` (`fine_orthology_resolver.py:352`), then IQ-TREE2
  `--seqtype AA -T AUTO --seed 12345 --alrt N -B N --keep-ident --mset JTT,WAG,JTTDCMut,Q.LG,Q.pfam,Q.pfam_gb,Q.mammal`
  with N = 5000 (`fine_orthology_resolver.py:32, 115-121`; `constants.py:755-765`), or RAxML
  `PROTGAMMAAUTO` with `-raxml`. Clades with bootstrap >= 90 are resolvable (`:124-129`). Midpoint
  rooting (preprint l.1205-1267). `--orthology_jobs` 100, `--tree_cpus` 1.
- notes: the model set includes Q.mammal and not Q.bird/Q.reptile (commented out); for squamates this
  only affects model choice, the bootstrap rule still applies.
{% endraw %}
