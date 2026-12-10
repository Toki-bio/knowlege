# Paludamentum, proteins mode: answers for the squamate test (pinned 28d3b30a)

Pinned: Paludamentum 28d3b30a4a01022e81ab1a0907cbefc8a30fbbcd (2026-12-09, manifest version 0.7.1, nextflow.config:11).
Submodules: tiberius 59df0d5bf89b752a7a022535c80abd2b84841eb8 (v2.0.8-9), vipsania 4378c078cfb973e1fe36b76cd0118cd96595d05d (v1.0.2-2),
drusilla 4dca206a560c617d626465d38744c5b45e70f746 (v0.1.0-21). Pinned images: tiberius:2.0.9, vipsania:1.0.2, evidence:0.2.3 (conf/base.config:479,484,488,519).
Clone: C:\work\code_digests\paludamentum\. VERIFIED = read in code at that SHA. UNVERIFIED = inferred or from docs only.
Path convention: `lib/x.nf:N` is relative to the repo root.

## A. What matters most for our test (read first)

1. VERIFIED: Vipsania ALWAYS runs in proteins mode (no switch to turn it off). main.nf:157-160 errors if no vipsania model; proteins mode
   needs a Tiberius model or result AND a Vipsania model or result (main.nf:161-164, paludamentum/launcher.py:793-803). Only
   `vipsania.result` skips it. So "reuse the Tiberius result" does NOT remove the GPU job: Vipsania still runs.
2. VERIFIED: Vipsania fine-tuning is ON by default (conf/base.config:69 `finetune = true`; docs/vipsania.md:49 says `false`, the doc is stale).
   With finetune, ONE task annotates the WHOLE genome (subworkflows/genefinder.nf:41,77-83), no chunks (genefinder.nf:46). `vipsania.max_parallel`
   is then useless. Switch off with `vipsania.finetune: false` (then chunks of >= 20 Mb, at most 20 files: genefinder.nf:47-51, SPLIT_GENOME).
3. VERIFIED (Vipsania repo): finetune = 10 epochs, lr 1e-4, 100*gas steps per epoch, effective batch 64 (vipsania/vipsania/cli/annotate.py:86-88,185-203);
   for genomes >= 1e9 bp a repeat filter `drop_repeats_threshold = 0.25` is used (cli/annotate.py:168-171): both our genomes (1.43 and 2.29 Gb) take it.
   Docs: about 4 h on one A100 with 256 GB RAM requested for 11 insect genomes (docs/vipsania.md:89-90). No number for 1.4-2.3 Gb vertebrates: UNVERIFIED.
4. VERIFIED: RUN_VIPSANIA labels gpu+vipsania+bigmem (modules/vipsania.nf:46) -> memory 100 GB x attempt (conf/base.config:581-583). A site config that
   gives label gpu 64 GB (slurm_generic.config:25-30) competes with it; which wins is UNVERIFIED. `withName` beats `withLabel` (docs/hpc.md:127-128), so
   set `withName: 'RUN_VIPSANIA' { memory = '256 GB'; time = ... }` explicitly.
5. VERIFIED: the model download DOWNLOAD_VIPSANIA_MODEL has label local_only (modules/vipsania.nf:22): it runs on the host that runs `nextflow`.
   Monsoon login node has no internet -> run the Nextflow head job inside an sbatch job on a compute node, or pre-download
   (`vipsania download Vertebrata -d DIR`, then `vipsania.model_dir`, genefinder.nf:58-60). Image pulls: UNVERIFIED (Nextflow normally pulls docker://
   into singularity.cacheDir (base.config:680) from the launching host); pre-pull into NXF_SINGULARITY_CACHEDIR on a node with internet.
6. VERIFIED (cluster time limits): slurm_generic.config sets process cpus 4, memory 16 GB, time 8 h (lines 9-11). MINIPROT_ALIGN is one task on the whole
   genome with `-t task.cpus` (modules/proteins.nf:24) and label bigmem; with 4 CPUs and 8 h a 2.3 Gb genome is likely to time out (UNVERIFIED speed).
   A timeout is exit 140/143 -> retried twice with more memory but the same time (base.config:661-664). Set cpus/time per withName.
7. VERIFIED: `--tiberius_result` in README:404 is not an option of the launcher (I could not find it in paludamentum/cli.py or launcher.py; only the
   shared `--result`, cli.py:163). `--result` goes to the CHOSEN gene finder (launcher.py:502-509), and with `--model X` and no `--model_cfg` the chosen one
   is vipsania (launcher.py:465-466). Safe: use a params file with `tiberius: {result: ...}` and `vipsania: {model: Vertebrata}` (README:413-418),
   or give `--genefinder tiberius --result tib.gtf --model Vertebrata`.
8. VERIFIED: the result must have the same sequence names as the genome FASTA of the run (README:397-398). Run on the cut FASTA (CHROM__OFFSET names)
   with a Tiberius result made on that same cut FASTA.

## B. The common questions

### B1. Input handling
- Sequence names: no rule in the pipeline code I read; names are the first word of the header (bin/split_genome_fasta.py:67, bin/gff3_lib.py:430,
  Vipsania `split_seqnames=True` cli/annotate.py:535, docs/annotate.md:16). `__` and `.` are not special in combine_genesets.py (the only `split('_')`
  is on DIAMOND SUBJECT ids, line 410). Paths must not contain spaces (docs/parameters.md:64, README:169). VERIFIED for the code read; Vipsania's
  FASTA reader is the external package bricks2marble (not in the repo): UNVERIFIED.
- Soft-masking: the pipeline has no masking step (I could not find RepeatMasker/windowmasker/dust in modules, subworkflows, main.nf, bin).
  Vipsania reads lowercase as a repeat track (`repeats_input="track"` cli/annotate.py:108, docs/vipsania.md:125, docs/annotate.md:52-62);
  Vipsania advises stripping masking if unsure (docs/annotate.md:58-62). The sanity filter upper-cases (gff3_lib.py:429). Tiberius vertebrates model:
  `softmasking: False` (tiberius/model_cfg/vertebrates.yaml:4). Genome gets used as given.
- N runs: no special handling in the pipeline code I read. Vipsania has an N token (`N_token="track"`, cli/annotate.py:109): UNVERIFIED beyond that.
- Short sequences: no minimum length in Paludamentum (I could not find one). Vipsania drops sequences < 1000 bp (docs/vipsania.md:124, docs only,
  not found in the Vipsania repo = UNVERIFIED); for Vipsania scratch training `train_min_contig` 20 kb applies only with translation_table != 1
  (modules/vipsania.nf:113). With a reused Tiberius result, nothing is skipped by Paludamentum itself; Vipsania silently has no genes on dropped pieces.
- Many sequences: SANITY_FILTER reads the genome into memory limited to the sequences in the annotation (gff3_lib.py:420-436). Chunking never splits a
  sequence (split_genome_fasta.py:5). 9,341 pieces: Vipsania doc says `--delta` "helps with genomes made up of many small sequences"
  (docs/annotate.md:69, cli/annotate.py:414-415); pipeline passes it only via `vipsania.extra_args` (modules/vipsania.nf:72).

### B2. Genes at sequence ends
- No code anywhere that tests for contig ends or flags partial genes (I could not find it in combine_genesets.py, merge_annotations.py, sanity_filter).
  Partial genes live or die by the sanity filter (bin/sanity_filter_gff3.py):
  - CDS length (minus first phase) not multiple of 3: REMOVED (`cds_length_mod3`, :54-55).
  - no stop and the next 3 bases are not a stop: KEPT, noted `no_stop` (:143-150).
  - first codon not ATG: kept, note (:151).
- VERIFIED trap: combine_genesets.py writes the first CDS phase as 0 always (frame = (3 - done%3)%3 starting at done=0, lines 1274-1277, 1303-1307),
  so a 5'-partial model whose CDS does not start in frame and is not a multiple of 3 is removed by `cds_length_mod3`. A 5'-partial model with length
  multiple of 3 stays.
- VERIFIED trap: `_cds_wo_stop` strips the last 3 nt of EVERY transcript and the writer calls them `stop_codon` (lines 1243-1262, 1273, 1302-1317);
  the sanity filter drops stop_codon rows and re-extends only if the next 3 bases are a stop (sanity_filter_gff3.py:67-98, 143-147). So a 3'-partial gene
  (no stop at the contig end) ends 3 nt (one codon) shorter than the input model. UNVERIFIED by a run; check with a toy.
- Adjacent pieces: no stitching of pieces. Genes cut by a piece border are separate models on each piece; our scorer must merge them.

### B3. Output layout
- Final: `<outdir>/paludamentum.gff3` (+ .gtf, _proteins.fa, _cds.fa) (modules/finalize.nf:81-107, README:317-345). Stem is the same in every mode.
- GFF3 gene -> mRNA -> exon/CDS (merge_annotations.py:449-537), ids `gene_000001`, `gene_000001.t1` (:466, :494). The reused Tiberius file is renamed this way
  (README:420-421); combine_genesets then renumbers `g1`, `g1.t1` (combine_genesets.py:1350, 1359) and the final file is again normalised by
  normalize_gff3.py (name scheme of the final ids: UNVERIFIED; read the final file).
- Stop codon: INSIDE the final CDS (docs/postprocessing.md:55-67; sanity_filter extend_stop :101-128). `start_codon`/`stop_codon` rows are dropped
  (gff3_lib.py:33-34, :282). Several isoforms per gene are possible (t1, t2, ...); the isoform rule is P >= t_iso (0.30 in proteins mode).
- Intermediate files to check first: `intermediate/combined.report.tsv` (every candidate with reason and p_classifier), `combined.settings.tsv`,
  `intermediate/tiberius_ab_initio.gff3`, `intermediate/vipsania_ab_initio.gff3`, `qc/sanity_filter.tsv`, `qc/locus_threshold.tsv` (README:332-340,
  docs/combined_flow.md:445-458).

### B4. Filters that silently remove genes (in this order)
1. Tiberius result enters via MERGE_GENEFINDER_EVI -> merge_annotations.py --mode full (genefinder.nf:114,168): transcripts with identical CDS collapse,
   transcripts sharing exon bases form one gene (:334-372). Only exon/CDS/UTR rows are read (:237).
2. PROTEIN_FROM_GFF: caps 10 isoforms per gene and DROPS malformed transcripts (overlapping CDS parts, start > end) only for protein extraction
   (genefinder.nf:204, bin/cap_isoforms_per_gene.py:13-17); `check_internal_stops.py` warns when > 5 % of proteins have an internal stop (:21,54-57),
   a hint for wrong phases in a reused result (`bin/fix_cds_phases.py` repairs, but it is not wired into any module: I found it only in a warning text).
3. combine_genesets.py selection (proteins mode): classifier `conf/combiner_classifier_protonly_v1.json`, locus P >= 0.20, isoform P >= 0.30
   (docs/combined_flow.md:146, docs/parameters.md:132); clade Vertebrata is a known clade (conf/hc_genes.yaml:31-34), so no 0.30 `--unknown-clade`.
   A locus whose best candidate is below the threshold is DROPPED with all candidates (`locus_below_min`, combine_genesets.py:1223-1224).
   In proteins mode the protein/DIAMOND/RNA rescues are OFF (hc_combined.nf:274 `rescueOpts(params_map, clfParam && transcripts)`), and the fragmented
   assembly rule is OFF (hc_combined.nf:266, needs transcripts); the locus split ('cds') is ON (hc_combined.nf:277).
4. Threshold ladder: `combine.t_locus_auto` default true (base.config:282) and applies to proteins mode (hc_combined.nf:286, byIntrons = transcripts || proteins);
   combine runs twice, ladder 0.2,0.15,0.1,0.05,0.03,0.02,0.01 (hc_combined.nf:300), but only thresholds BELOW the run's 0.20 are tried
   (combine_genesets.py:1375); choice by intron precision rule against miniprot hints (locus_threshold_introns.py, combine.nf:166-193). Final threshold is
   in `combined.settings.tsv` (`t_locus`, `t_locus_source`). The precision rule never measured on squamates (docs/combined_flow.md:386-394 vertebrates only).
5. Lone single-exon drop: only for Insecta/Lepidoptera (docs/combined_flow.md:480-484): not for squamates.
6. SANITY_FILTER (default on, base.config:356): removes no_cds, cds_length_mod3, cds_structure, cds_outside_exon, internal_stop (sanity_filter_gff3.py:5-14, 45).
   No minimum CDS length in Paludamentum; Vipsania itself removes CDS < 9 nt and in-frame stops (vipsania/vipsania/annotate.py:85-91).
7. ADD_UTRS is skipped in proteins mode (postprocess.nf:143,152); CDS never changes anyway.
- DIAMOND `taxa` feature: taxon = SUBJECT ID up to the first `_` (combine_genesets.py:410). RefSeq proteome ids `XP_123.1` all give taxon `XP`
  (and `NP`), so `dmd_n_taxa` is 1-2 for every candidate, a classifier input (CLF_PASS, :901-904). The benchmark used OrthoDB protein sets
  with ids `<taxid>_<n>:<hex>` (docs/parameters.md:132; id pattern docs/parameters.md:118). Effect on our 10 / 6 proteomes: UNVERIFIED but likely a degraded feature. Cheap fix to consider:
  prefix every protein id with a short species code and `_` before the run, e.g. `pbiv_XP_123.1` (taxon = `pbiv`); needs the owner's decision.
  DIAMOND hits k=5 per query (modules/diamond.nf:63).
- Protein DB: <= 1,000,000 proteins -> used whole after sanitising headers to the first token (modules/proteins.nf:121-129); species reduction
  (top 13 species) only above 1 M proteins with OrthoDB/Genus_species ids (:121-131). Our 6-10 proteomes use the whole DB.
- miniprot: `miniprot -t cpus --aln genome proteins | miniprot_boundary_scorer` (proteins.nf:24-27), miniprothint `--ignoreCoverage --topNperSeed 10
  --minScoreFraction 0.5` (proteins.nf:49).

### B5. Resources, failure modes, resume, network
- GPU: Vipsania finetune task, `-B` and `--finetune_B` automatic from GPU memory (cli/annotate.py:138-155, 238); `vipsania.batch_size` and `finetune_epochs`,
  `finetune_B`, `finetune_lr` are forwarded (modules/vipsania.nf:64-71). Automatic sizing needs `nvidia-smi` (docs/vipsania.md:56). Image supports up to
  Blackwell; `--nv` comes from label gpu (base.config:643-645). If "no GPU found": check containerOptions `--nv` (docs/vipsania.md:114-116).
- Tiberius is NOT run when `tiberius.result` is set: no RUN_TIBERIUS task (genefinder.nf:66-68), no weights download (DOWNLOAD_TIBERIUS_WEIGHTS only in the
  run branch, :98-105). `--batch_size` of the Tiberius task is `tiberius.batch_size` (modules/genefinder.nf:30) and unused with a result.
- CPU: every tool uses `task.cpus`; default `params.threads` 48 (base.config:7,459) unless the site config sets cpus. Single-thread post-processing tasks 1 CPU
  (base.config:576-578).
- Temp/scratch: slurm_generic `scratch = true` (needs local $TMPDIR large enough, docs/hpc.md:83-93); work dir is NOT cleaned unless `--cleanup`
  (docs/hpc.md:95-105); the work dir keeps the finetuning checkpoint and intermediate files; Vipsania `finetuning_*` is also published to
  `intermediate/vipsania/` (modules/vipsania.nf:48). Sizes: UNVERIFIED.
- Errors/retry: only exit 137/140/143/247 retry (max 2, memory x attempt); any other error ends the run after running tasks finish
  (base.config:657-664, docs/hpc.md:131-135).
- Resume: `paludamentum --resume` passes `-resume` (cli.py:76, launcher.py:1318-1319); a changed combine setting reruns only COMBINE_GENESETS and later
  (docs/parameters.md:135, base.config:178-180).
- Network at run time: model download (Vipsania) and image pulls (see A5); BUSCO lineage and others only when `qc.busco_lineage` is set; all `download`
  label tasks run on the submitting host (base.config:599-604). With `qc.busco_lineage` unset, no completeness step (postprocess.nf:167-170).

## C. Reuse of an existing Tiberius result: exact behaviour
- Config: `tiberius.result` (params) / `--result` with `--genefinder tiberius` (cli.py:163, launcher.py:502-509). File must exist (genefinder.nf:31-32).
- GFF3 or GTF accepted, also `intermediate/tiberius_ab_initio.gff3` of an earlier run (README:394-398). Not `paludamentum.gff3`.
- The file goes through merge_annotations.py (renaming, duplicate collapsing) and proteins are made with gffread -S (main.nf:451-452, genefinder.nf:178-207).
- Tiberius CDS must INCLUDE the stop for the stop handling to be right: Paludamentum's own check on Tiberius output (docs/postprocessing.md:55-62) found
  41,297 of 41,299 transcripts end with a stop in the CDS (Tiberius image of Oct 2026). For our Tiberius 2.1.0 files: UNVERIFIED, check with a one-line awk on
  the first/last CDS codon before launching. If the stop were a separate stop_codon row, merge_annotations.py drops it (:237) and one codon would be lost.
- Tiberius 2.1.0 vs pinned 2.0.9 image: irrelevant for reuse (no Tiberius task), but `combine_genesets` classifiers were trained on the Tiberius of that time
  (docs/combined_flow.md:139-141: the models were trained on keep-all pools of 15 species): UNVERIFIED whether 2.1.0 output shifts the features.
