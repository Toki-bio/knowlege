# GALBA2: answers for the squamate head-to-head test (Python bivittatus, Hemicordylus capensis)

Pin: GALBA2 `e3eea898` (2026-12-09, tag v0.9.2-beta, version string 0.9.2-beta, Snakefile:13), clone `C:\work\code_digests\galba2`.
Paths without a prefix are in that repo. External code read, all shallow clones in `C:\work\code_digests\`:
`miniprothint/` = tomasbruna/miniprothint `07cc5abe` (MPH), `miniprot_v014/` = lh3/miniprot tag v0.14 `0fda6805` (MP),
`augustus_v360/` = Gaius-Augustus/Augustus tag v3.6.0 `ed9e443d` (AUG), `boundary_scorer/` = tomasbruna/miniprot-boundary-scorer `b0d103ef` (BS, NOT read).
Marks: VERIFIED = read in code (or executed, said so). UNVERIFIED = inferred or not readable.

## 0. Findings that matter most for our test (read first)

1. OPEN CONTRADICTION, check on the toy data before any big run. `scripts/normalize_gtf.py:192-199` discards every transcript whose CDS is
   not inside an `exon` line. AUGUSTUS 3.6.0 with `--UTR=off` (the GALBA2 command, `rules/augustus_predict/run_augustus_hints.smk:183`)
   prints no `exon` lines: `AUG src/gene.cc:2166` prints `exon` only if `utr_option_on`; the AUGUSTUS expected output
   `AUG tests/short/examples/expected_results/test_hints_MPE/aug_hints_MPE.gff` has gene/transcript/start_codon/CDS/stop_codon only.
   I ran `normalize_gtf.py` (python 3, biopython 1.85, Windows) on exactly that file with `AUG examples/example.fa`: result "0 genes in output,
   DISCARD g1.t1: CDS (966-1017) not contained in any exon". VERIFIED (executed). Against this, `RELEASE_NOTES_v0.8.0-beta.md:6-8,108-109` say the
   toy scenario gives 257-258 genes with AUGUSTUS 3.6.0, so exons must reach that step somewhere I could not find (I searched every rule and script for
   code that writes `exon` lines: none before normalize_cds). UNRESOLVED. Cheap test: run the toy scenario (`test_data/`, ~1 MB) on Monsoon and read
   `output/<sample>/normalize_cds.log` line "Genes in output:" (`scripts/normalize_gtf.py:506`) with `no_cleanup = 1`. If 0: all later steps fail at
   `postprocess_augustus.smk:137` ("contains no genes").
2. `min_contig` (config.ini.example:50, "Skip contigs shorter than this length") is parsed (`Snakefile:49,110`) and used nowhere else.
   I searched Snakefile, all rules and scripts. Contigs of any length are processed. VERIFIED (absence by search).
3. Cleanup: `collect_results` deletes everything in `output/<sample>/` except `results/` unless `no_cleanup = 1`
   (`rules/postprocessing/collect_results.smk:264-277`). Raw AUGUSTUS output, hints, miniprot files, logs of the chain vanish. Set `no_cleanup = 1`
   (or env `GALBA2_NO_CLEANUP=1`, `Snakefile:56`) for diagnosis.
4. Default target `results/.done` needs BUSCO (unless `skip_busco`) and compleasm on genome and proteins, with lineage data
   (`collect_results.smk:24-28`, `Snakefile:565-566`). Both need network or pre-downloaded lineages (README 566-628). For our scoring only
   `output/<sample>/galba.gtf` (or `galba.gff3`) is needed: ask Snakemake for that file as target; nothing is deleted then. VERIFIED (rule inputs).
5. `skip_optimize_augustus = 1` does NOT skip the second train/test split: the check that fails with fewer than 3 training genes sits before the skip
   branch (`optimize_augustus.smk:133-149` before `:212`). VERIFIED.
6. CDS of final `galba.gtf` excludes the stop codon (see Q3). The scoring needs "stop codon included": add the `stop_codon` rows or 3 bp.

## 1. Input handling

| Topic | Behaviour | Where | Mark |
|---|---|---|---|
| Header | cut at first space; leading `;` comment lines and blank lines before first `>` dropped | `rules/preprocessing/prepare_genome.smk:42-47` | VERIFIED |
| Duplicate names after cutting | rule stops with ERROR (names printed, max 5) | `prepare_genome.smk:51-56` (masked: `:111-116`) | VERIFIED |
| Dots, `__`, length limits | GALBA2 has no rule on them. Traps downstream: split files are renamed to `<header>.fa` (`run_augustus_hints.smk:113-117`), so `/` or very long names break; `createAugustusJoblist.pl` takes the locus as file name minus last extension and runs `grep "^$locus" hints` (`AUG scripts/createAugustusJoblist.pl:148-149`): prefix match, so `X__1000` also matches hint lines of `X__10000` (filtered afterwards only by coordinates). `CHROM__OFFSET` names are therefore safe for GALBA2 itself but cause prefix matches. | see left | VERIFIED code; effect on AUGUSTUS result UNVERIFIED |
| Lowercase (soft-mask) | miniprot ignores case (`MP nasw-tab.c:95`). AUGUSTUS prediction uses it: genome passed = `genome_masked.fa` (`run_augustus_hints.smk:48`), `Constant::softmasking = true` by default for FASTA (`AUG src/types.cc:95`, `augustus.cc:243-244` default false only for .gb), lowercase runs become `RM` nonexonpart hints (`AUG src/extrinsicinfo.cc:1697-1712`), `RM` is a source in `cfg/galba.cfg:17`. Training genes are cut from the UNmasked `genome.fa` (`convert_to_genbank.smk:23`). | | VERIFIED |
| `genome_masked` column | if set, no masking rule is included for that sample (`rules/common.smk:52`, `Snakefile:524-528`; the check is global: `needs_masking` is true if ANY sample lacks it). The masked genome only gets header cleaning (`prepare_genome.smk:85-116`). With it empty, RepeatModeler2+RepeatMasker (default) or Red runs. Our inputs are soft-masked: give `genome_masked` = same file as `genome` (the toy scenario does exactly this: `test_scenarios/scenario_01_toy_slurm/samples.csv`). | | VERIFIED |
| N runs | miniprot and AUGUSTUS read them as N; `getAnnoFastaFromJoingenes.py:155-160` turns every non-ACGTN base into N. No N-specific handling in GALBA2. | | VERIFIED |
| Short sequences | no minimum length in GALBA2 (see 0.2). Every contig becomes at least one AUGUSTUS job (one file per contig: `AUG scripts/splitMfasta.pl` with minsize 0; chunk loop `createAugustusJoblist.pl:114-125`). miniprot indexes ORFs of >= 30 aa (`MP options.c:15`). | | VERIFIED |
| Thousands of contigs | per contig: one split file, one job script, one `grep` over the WHOLE hints file (`--partitionHints`, `run_augustus_hints.smk:182`; grep at `createAugustusJoblist.pl:149`), one AUGUSTUS start. 2,341 or 9,341 contigs = that many greps over the full hintsfile (size UNVERIFIED, scales with 6-10 proteomes). Jobs run as background `bash` processes, at most `threads` at a time (`run_augustus_hints.smk:222-239`). The per-contig python scripts read the genome contig by contig (`getAnnoFastaFromJoingenes.py:158`) except `normalize_gtf.py:446` which loads the whole genome (`SeqIO.to_dict`) into memory (2.3 Gb genome = several GB RAM, UNVERIFIED size). | | VERIFIED code; cost UNVERIFIED |
| Proteins | colon-separated list or `.gz` allowed, merged to `proteins_merged.fa` with CR removed and blank lines dropped (`rules/preprocessing/merge_proteins.smk:36-39`); a single plain file is used as is (`rules/common.smk:164-177`). IDs must be unique across proteomes (README:162): no duplicate check in code (UNVERIFIED). | | VERIFIED |
| Sample name | becomes the AUGUSTUS species name with `-` and `.` replaced by `_` (`rules/common.smk:200-204`); AUGUSTUS config is ONE shared dir `augustus_config/` in the run directory (`Snakefile:91`). | | VERIFIED |

## 2. Genes at sequence ends (decides the cut-genome scores)

- miniprot: alignments may start/end anywhere in the contig and may cover only part of the protein; output kept if >= 10 % of the query aligned
  (`MP options.c:65`, `out_cov`), best 1 alignment per protein (`--outn=1`, `run_miniprot.smk:118`). VERIFIED.
- AUGUSTUS: default gene model is `partial` (`AUG src/properties.cc:327`), so incomplete genes at contig ends and chunk ends are allowed.
  `getAnnoFastaFromJoingenes.py:169-185` pads missing frame bases with N. VERIFIED code; actual end behaviour UNVERIFIED (no run).
- GALBA2 post-processing keeps them: non-ATG start only a WARNING, length not divisible by 3 only a WARNING ("this can happen with partial genes",
  `scripts/normalize_gtf.py:201-212`). No filter on completeness. VERIFIED.
- Training: flanks are clipped at contig ends (`AUG scripts/gff2gbSmallDNA.pl:358-364`), so end genes stay in the training set. `minContigLen` is set but
  unused (`gff2gbSmallDNA.pl:69`). VERIFIED.
- Chunking inside long contigs: 3 Mb chunks, 500 kb overlap (`config.ini.example:88-90`, `Snakefile:236-241`); overlapping predictions merged by
  `join_aug_pred.pl` (keeps one version of overlapping genes, `AUG scripts/join_aug_pred.pl:20-21`). Whole genomes have this; pieces of
  N50 0.53-1.44 Mb mostly have one chunk (contigs < 3 Mb), so no chunk-border artefacts for the cut genomes. VERIFIED.
- Consequence: a gene cut by a piece border is predicted as partial in both pieces if protein evidence covers it. Merging of adjacent pieces is
  yours to do (GALBA2 knows nothing about `CHROM__OFFSET`).

## 3. Output

- Final files (after `collect_results`): `output/<sample>/results/galba.gtf.gz`, `galba.gff3.gz`, `galba.aa.gz`, `galba.codingseq.gz`, `hintsfile.gff.gz`,
  `gene_support.tsv`, `galba_report.html` (`collect_results.smk:104-114,250-262`; README 633-649). Before cleanup the same files are in `output/<sample>/`.
- `galba.gtf` layout (from the code that builds it): bare-ID `gene` line (`g1`) and `transcript` line (`g1.t1`), then `CDS`, `start_codon`, `stop_codon`,
  `intron` lines with attributes `transcript_id "g1.t1"; gene_id "g1";`, source `AUGUSTUS`. `--exonnames=on` adds lines named
  `initial/internal/terminal/single` (`AUG src/gene.cc:2086-2112`). Exon lines: see 0.1. VERIFIED from AUGUSTUS source.
- Stop codon: AUGUSTUS prints CDS without the stop when the species has `stopCodonExcludedFromCDS true` (`AUG src/gene.cc:2141-2147`) and a separate
  `stop_codon` line (`gene.cc:2183-2186`). GALBA2 sets it true before etraining and flips to false only if >= 50 % of training genes fail with
  "exon doesn't end in stop codon" (`rules/augustus_training/train_augustus.smk:94-119`). Either way `normalize_gtf.py:160-181` trims a stop codon
  that is still inside the last CDS, so the final CDS never contains the stop; `stop_codon` rows stay. VERIFIED. Training genes from miniprothint
  are also written without stop in CDS (`scorer2gtf.py` called without `--stopsInCDS`, `MPH miniprothint.py:93-96`). VERIFIED.
- IDs: `g<N>` / `g<N>.t<M>`, renumbered globally over the whole run by `join_aug_pred.pl` (`AUG scripts/join_aug_pred.pl:24`); `normalize_gtf.py` may
  split a gene id used on several loci into `g1_2` (`normalize_gtf.py:272-352`). GFF3 comes from AGAT `agat_convert_sp_gxf2gxf.pl` twice
  (`rules/postprocessing/convert_to_gff3.smk:30,56`); transcripts with CDS are renamed `mRNA`, genes get `gene_biotype=protein_coding` (`:61-97`).
  What AGAT does with `stop_codon` rows: UNVERIFIED. Use `galba.gtf` for scoring.
- Isoforms: several. `--alternatives-from-evidence=true` (`run_augustus_hints.smk:183`); identical CDS chains are collapsed
  (`normalize_gtf.py:357-398`). `galba.longest.*` exist only if the BUSCO rule ran (`rules/quality_control/run_busco.smk:115-127`). For gene-level scoring
  collapse isoforms yourself.

## 4. Filters that remove genes silently (order = order of execution)

| # | Step | What goes | Where | Mark |
|---|---|---|---|---|
| 1 | miniprot | proteins with < 10 % aligned; all but the best alignment per protein | `MP options.c:65`, `run_miniprot.smk:118` | VERIFIED |
| 2 | AUGUSTUS | genes unsatisfiable by hints, per `cfg/galba.cfg` (C-source hints have weight 1e100 for CDSpart/intron; 1e20 for start/stop) | `cfg/galba.cfg:36-37,45-46` | VERIFIED text; effect = predictions follow miniprot alignments closely: UNVERIFIED |
| 3 | in-frame stop | transcripts with `*` followed by a letter are re-predicted by `fix_in_frame_stop_codon_genes.py` (AUGUSTUS MEA); remaining bad ones are removed WITH THE WHOLE GENE (a gene is kept only if all its transcripts are clean) | `fix_in_frame_stop_codons.smk:201-219`, `filter_stop_codons.smk:95,128`, `scripts/filter_gtf.py:76-79`, regex `getAnnoFastaFromJoingenes.py:209` | VERIFIED |
| 4 | normalize_cds | CDS not in an exon (see 0.1), CDS start > end after stop trimming, CDS made only of the stop codon; duplicate CDS chains | `normalize_gtf.py:171-199,357-398` | VERIFIED |
| 5 | sanity check | transcripts whose CDS overlap each other or sit on two strands; the whole gene is dropped | `postprocess_augustus.smk:55`, `scripts/gtf_sanity_check.py:92-102`, `filter_gtf_by_txid.py` (not read) | VERIFIED check; gene-level drop UNVERIFIED |
| 6 | DIAMOND filter | every transcript without ONE DIAMOND blastp hit in the given proteins; genes left without transcripts go | `postprocess_augustus.smk:94-98`, `scripts/filter_gtf_by_diamond_against_ref.py:92-98,115-148` | VERIFIED |
| 7 | final check | `check_gtf_loci.py` stops the pipeline on inconsistent models; stops if galba.gtf has no gene | `postprocess_augustus.smk:129-138` | VERIFIED |

DIAMOND filter details: command `diamond blastp -d <ref.fa> -q <pred.aa> --outfmt 6 ...` with NO sensitivity flag, NO e-value, NO coverage or identity
option (`filter_gtf_by_diamond_against_ref.py:92-97`), so DIAMOND defaults apply (fast mode, e-value 0.001: UNVERIFIED, DIAMOND source not read). Any hit
keeps the transcript. The script's own help warns it is "a poor approach" without close relatives (`:22-31`). The reference is the merged protein file
(`postprocess_augustus.smk:29,94-98`). It aborts if no transcript survives (`:180-185`). Disable: `disable_diamond_filter = 1`
(`config.ini.example:56`, `Snakefile:232`); then `galba.gtf` = normalized AUGUSTUS output (`postprocess_augustus.smk:120-121`). For distant donors (our
10 and 6 proteomes are other squamates, not the species) the first test should be filter on vs off; with it on, anything without a protein hit is gone,
which also hides false positives. Separate from this, the training set has its own DIAMOND redundancy filter (`aa2nonred.pl`, max identity 0.8,
`AUG scripts/aa2nonred.pl:31,48`; call at `redundancy_removal.smk:111`).

## 5. Training-gene selection and AUGUSTUS training (cost, thresholds)

Chain (all single contig-wide, one run per sample):
1. miniprot index `-t{threads} -d genome.mpi` (`run_miniprot.smk:39`), align `miniprot -I -ut{threads} --outn=1 --aln` (`:118`).
   `-I` sets max intron to 3.6*sqrt(index length), clamped to 10 kb to 300 kb (`MP main.c:196`, `options.c:35-36,50`): about 136 kb for the 1.43 Gb
   genome, about 172 kb for 2.29 Gb (arithmetic, UNVERIFIED by run). Splice model default `generic` (`MP options.c:77`); minisplice off by default.
2. `miniprot_boundary_scorer -o scored.gff -s blosum62.csv < miniprot.aln` (`:190`; BS not read).
3. `miniprothint.py scored.gff --workdir ... --ignoreCoverage --topNperSeed 10 --minScoreFraction 0.5` (`:258-262`). The file stops with ERROR if the
   training GTF has zero CDS lines (`:273-276`).
   - Training genes = the best-scoring alignment of every overlap cluster ("seed"), no coverage, identity or length filter:
     `selectRepresentativeAlignments.py ... --topNperSeed 0 --minSubCoverage 2` (`MPH miniprothint.py:87-91`); `--minSeedCoverage` default 0
     (`MPH selectRepresentativeAlignments.py:318-320`), seed loop `MPH AlignmentCluster.py:175-188`. So hundreds of thousands of partial models can enter.
   - Hints: introns need exon score >= 25 on both sides, alignment score >= 0.1; starts/stops >= 0.01 (`MPH miniprothint.py:22-25`); high-confidence set
     (`hc.gff`) needs coverage >= 4 unless most introns have coverage 1, then coverage 1 is accepted (`miniprothint.py:77-85,160-181`; `print_high_confidence.py:160-168`).
     With 6-10 related proteomes coverage > 1 is likely, so the strict set applies (UNVERIFIED). `miniprothint.py:174` divides by the number of reliable
     introns: zero introns = ZeroDivisionError (VERIFIED code, never triggered by us expected).
4. Hintsfile = training-gene CDSpart (shrunk 15 bp each end, src=C) + hc hints (src=C) + all miniprothint hints (src=P with `mult`)
   (`scripts/generate_galba_hints.py:41,45,69,88`).
5. etraining filter (`filter_genes_etraining.smk:81-99`) drops genes etraining rejects; random cap at 8,000 genes (`:110-117`); DIAMOND redundancy
   removal (identity 0.8); downsampling with Poisson lambda 2 by exon count, skipped if >= 80 % single-exon genes (`downsample_training_genes.smk:87-97`).
6. Split: test set = 1/3 if < 600 genes, 200 if <= 1000, else 300; error if < 3 genes (`split_training_set.smk:54-62`). etraining first pass, stop-codon
   flag logic, stop frequencies (`train_augustus.smk:94-181`).
7. `optimize_augustus.pl`: 5 rounds, k-fold k = largest k <= max(threads,8) with >= 200 genes per bucket; k = 2 if < 400 optimisation-training genes;
   `--cpus=$K_FOLD` (only k cores used!) (`optimize_augustus.smk:78,230-245,261-267`). Then final etraining and accuracy on the held-out set.
   Time cost: not measured in the repo. README says skipping "saves hours on large genomes" and costs "2-3 %" accuracy
   (`README:453`, `optimize_augustus.smk:214`). Needs 20 GB scratch (`:122`). `skip_optimize_augustus = 1` removes it (and the second accuracy run).
   Enough training genes = 3 total at the very least (6/7 above); practical need UNVERIFIED. If too few genes: the rule that notices stops the run
   with an ERROR (split, optimize, or miniprothint step); there is no fallback to a pretrained species.
8. A species snapshot makes retries of `optimize_augustus` idempotent (`train_augustus.smk:181`, `optimize_augustus.smk:102-116`; issue #6).

## 6. Resources and failure modes

- No GPU in the core pipeline (GPU only for optional FANTASIA, `config.ini.example:112-135`).
- Threads/memory: rules with `threads: cpus_per_task` and `mem_mb = mem_of_node` (miniprot index and align, redundancy removal, optimize_augustus,
  run_augustus_hints, fix_in_frame, DIAMOND filter, compleasm); single-thread rules get at least 8 GB (`Snakefile:158-164`). Defaults 48 CPUs,
  120000 MB, 4320 min (72 h) per rule (`config.ini.example:152-156`). Every rule has `runtime=max_runtime`: it is the Slurm time limit of EVERY job. VERIFIED.
- Scratch: AUGUSTUS prediction needs `3 x (genome + hints) + 5 GB`, optimize 20 GB, compleasm `5 x genome + 5 GB` on node-local disk, else falls back to
  `output/<sample>/` with a WARNING (README 262-279, `scripts/tmp_dir.sh:19-26`). No GB-scale file list in the repo; `miniprot.aln` and `miniprot_scored.gff`
  of 6-10 proteomes on 1.4-2.3 Gb are large (UNVERIFIED size).
- Network: containers are `docker://` URIs pulled by Snakemake into `.singularity_cache`; the Monsoon login node has no internet: put absolute `.sif` paths in
  `[containers]` (`config.ini.example:31-47`) after pulling elsewhere. BUSCO/compleasm lineages download at run time unless pre-downloaded (README 566-628).
  Bind paths: only `/home` by default (`profiles/slurm/config.yaml:3`); add `/scratch` etc. with `--singularity-args "-B ..."`.
- Slurm modes: (a) `--executor slurm` = Snakemake master in a screen on a node that can run `sbatch`, one job per rule; (b) single allocation: one
  `sbatch` script that runs `snakemake --cores $SLURM_CPUS_PER_TASK` without executor (README 408-446). Mode (b) is the documented fallback when
  `sbatch` does not work inside jobs; set `cpus_per_task` and `mem_of_node` to the allocation. `--cores` below `cpus_per_task` caps every rule
  (`Snakefile:139-177`). `profiles/slurm/config.yaml` sets `latency-wait: 120` and `--no-mount resolv-conf`.
- Resume: automatic by Snakemake (`--rerun-incomplete`); a locked directory needs `--unlock` (README 714). Failed jobs: look at the rule's stdout in `.snakemake/log/`
  and `output/<sample>/*.log`.
- AUGUSTUS errors per chunk go to `augustus_tmp/*.err` on scratch and are shown only when ZERO genes were predicted (`run_augustus_hints.smk:254-274`).
  A single failed contig job is silent: `bash $JOB_PATH &` results are never checked (`:222-239`), so a crashed chunk = missing genes without error. VERIFIED code.
- Species dir is shared: two samples in one run directory with the same cleaned name collide; `copy_augustus_config` validates the copy
  (>= 100 species, >= 500 files, `copy_augustus_config.smk:60-67,127-143`). Bind path must contain the run directory.
- Cleaned-up directories cannot be re-run partially (see 0.3).

## 7. Suggested settings for our test (recommendations, not facts)

- `genome_masked` = soft-masked FASTA, `masking_tool` irrelevant, `skip_busco = 1`, `no_cleanup = 1`, target `output/<sample>/galba.gtf`.
- First run `disable_diamond_filter = 0` and a copy with `1`; compare. First toy run on Monsoon to settle 0.1.
- Whole genome vs pieces: pieces give thousands of AUGUSTUS jobs and greps over the hintsfile; whole genome gives 3 Mb chunks. Time both.
