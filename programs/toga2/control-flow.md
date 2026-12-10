---
title: "toga2: Control flow of `toga2.py run`"
type: reference
generated: true
---

> Part of the [toga2](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/toga2/references/control-flow.md)

{% raw %}
# Control flow of `toga2.py run`

> Type: reference, `942b45c`. Step names are the `--resume_from` / `--halt_at` values
> (`src/python/modules/constants.py:122-137`). Each finished step writes a `.ok` marker
> (`constants.py:141`); resuming cleans the step's outputs listed in `CLEANUP_TARGETS` (`constants.py:143-246`).

## Startup (`toga_main.py:701-760`)

1. Create output dir, write `logs/project_args_*.tsv` (`write_project_meta`, 1109).
2. If `--input_directory`: check bundle layout (`check_input_dir`, 1637).
3. Check CESAR2 profiles (1753), arguments (1538), binaries (1587), SpliceAI dir has the four
   bigWigs `spliceAi{Donor,Acceptor}{Plus,Minus}.bw` (1791; names `constants.py:29-34`).
4. Generate the Nextflow master script from the stub (`constants.py:353-380`) unless
   `--nextflow_exec_script`; check `--nextflow_config_dir` (1812-1851).
5. `tmp/` is a symlink into `$TMPDIR` unless `--local_tmp` (changelog v2.0.9).

## setup

1. `filter_chain_file` (1852): Rust `chain_filter -s min_chain_score` writes an uncompressed copy;
   skipped (copied) when `--min_chain_score 0` (1922-1932).
2. `index_chains` (1899): `chain_bst_index.py` maps chain ID -> byte offset (`.bst` + txt).
3. `prepare_ref_bed_data` (1958): `filter_ref_bed.py` rejects illegal names (`filter_ref_bed.py:156`),
   non-coding (194) and out-of-frame CDS (219-221) -> status N; strips UTRs to a CDS BED.
4. U12 file parsing (2000), contig sizes (1863).

## feature_extraction (2021-2120)

Rust `feature_extraction` over all transcript-chain overlaps; output `meta/projection_features.tsv`
with columns transcript, gene_overs, chain, synt, gl_score, gl_exo, chain_len, exon_qlen, loc_exo,
exon_cover, intr_cover, gene_len, ex_num, ex_fract, intr_fract, flank_cov, clipped_exon_qlen,
clipped_intr_cover (`src/rust/src/bin/feature_extraction.rs:14-16`). Transcripts with no chain on their
chromosome / no overlapping chain are rejected as CHROM_UNALIGNED / TRANSCRIPT_UNALIGNED (status M,
`constants.py:484-485`).

## classification (2121-2181)

1. If SE/ME model files are missing, train them first (2127-2128).
2. `ChainClassifier` (`classify_chains.py:261-503`): spanning projections (exon_cover == 0) get
   pred -1; projections need exon_cover > 0 and synt > 0; SE/ME split by ex_num; optional LD model;
   PP rules -> pred -2; projections with gl_score < `--min_orthologous_chain_score` are dropped
   (INSUFFICIENT_CHAIN_SCORE, status L) unless PP (409-439). Details: `orthology-classifier.md`.
3. Outputs `orthology_scores.tsv`, `meta/trans_to_chain_classes.tsv`.

## preprocessing (2182-2303)

1. `recover_fragmented_projections` (2182): stitch orthologous chains on different contigs into one
   projection (off with `--disable_fragment_assembly`).
2. Jobs (`--preprocessing_jobs 300`) run `cesar_preprocess.py`: choose chains per transcript (max
   `--max_chains_per_transcript 100`), define exon loci with `--exon_locus_flank 100`, extrapolate
   unaligned termini (`--extrapolation_modifier 1.2`), store sequences and SpliceAI values in HDF5,
   estimate CESAR2 RAM (`cesar_wrapper_executables.py:3154-3175`).
3. Rejections here: CHAIN_LIMIT_EXCEEDED, EXCEEDS_MEMORY (> `--cesar_memory_limit 15`),
   EXCEEDS_SPACE (> `--max_search_space_size 1,000,000`), NO_EXONS_ALIGNED (L, or M if the query
   search space holds an N run >= `--assembly_gap_size 10`; `cesar_preprocess.py:1455-1485, 2120-2137`),
   SPANNING, ZERO_ORTHOLOGY, NO_CHAINS (`constants.py:249-282`).

## alignment (2357-2479)

`CesarScheduler` writes one job list per memory bin (`-b 3,5,7,10,15`, `-jb 500,20,20,10,5`); each job
runs `cesar_exec.py`, which aligns exons one by one with CESAR2, applies SpliceAI correction (`-scm`),
optional gained-intron search (`-ig`), calls mutations, masks them, and assigns the loss class
(`processed_segment.py:2072`). Arguments assembled at `toga_main.py:2363-2425`.

## aggregate_cesar_res -> ucsc_report

- `aggregate_cesar_results` (2480) concatenates per-batch BED/FASTA/meta files.
- `infer_query_genes` (2550): overlap graph of projections; paralogs kept only where no ortholog,
  at most 5 paralogs per locus with orthologs (`infer_query_genes.py:58, 995`).
- `loss_status_summary` (2601) -> `loss_summary.tsv`.
- `resolve_orthology_initial` (2644): orthology graph, weak-edge removal; many:many cliques <= 50 sent
  to gene-tree jobs unless `--skip_gene_trees` (`initial_orthology_resolver.py:1200`).
- `run_tree_jobs` (2746), `resolve_orthology_final` (2766), `gene_tree_summary` (2836).
- finalize: UTRs (3012), FASTA (2950), BED filtering (3062), loss-file filtering (3087), renaming
  (3105), GTF via bed2gtf (3134), postoga `toga.table` (3161), gzip (2996), summary (3242).

## Parallelism model

- Head process blocks on each parallel step (`_run_parallel_process` 1169, `_monitor_jobs` 1248).
- Nextflow config generated per step: executor = `--parallel_strategy`, queue = `-q batch`,
  time = `--max_parallel_time 24` h, memory = bin cap (3 GB default for other steps), cpus = 1,
  `executor.queueSize` 1000 (`parallel_jobs_manager.py:24-36, 98-140`).
- Failed batches abort the run unless `--ignore_crashed_parallel_batches`; then they are listed in
  `logs/failed_batches_*.tsv` and can be rerun with `--resume_from <step> -prep_b/-aln_b <list>`
  (`toga2.py:380-410, 1150-1158`).

## Error handling

Steps call `_die` (1077) on failure and optionally e-mail (`--email`, mailx). Sanity checks after
steps (`results_checks.py`) warn but do not stop.
{% endraw %}
