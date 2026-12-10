# Proteins mode: numbered trace (Paludamentum 28d3b30a)

Entry: `paludamentum` (paludamentum/cli.py, launcher.py) -> `nextflow run main.nf -params-file <outdir>/params.yaml -c conf/base.config -c <nf_config>`
(launcher.py:1302-1329). Mode is inferred "proteins" when proteins are given and there are no reads (launcher.py:721, main.nf:72-74).

## Launcher stage (before Nextflow)
1. Merge params: defaults + params file + CLI (launcher.py:886-964); `complete_models` adds the other gene finder's model when only one is given
   (Tiberius `vertebrates` <-> Vipsania `Vertebrata`; launcher.py:827-870, README:364-390). A given `result` counts as "given" (launcher.py:843-844).
2. `check_mode`: proteins mode needs proteins + Tiberius (model or result) + Vipsania (model or result) (launcher.py:793-803).
3. Validate input files, executables (singularity/apptainer, java >= 17, nextflow) (launcher.py:1386-1407); `--dry_run` stops before Nextflow (:1420-1422);
   version mismatch warnings submodule vs pinned image (:277-295).

## Nextflow stage (main.nf:441-466, MODE == 'proteins')
1. INPUTS (subworkflows/inputs.nf): genome (gz decompressed, :21-23), proteins (several files concatenated, :35-42), scoring matrix.
2. `GENEFINDER_TIBERIUS(genome, params, 'tiberius', false)` (main.nf:451): with `tiberius.result` -> no task, the file is used (genefinder.nf:66-68);
   else SPLIT_GENOME (>= 20 Mb per chunk, <= 20 files) + DOWNLOAD_TIBERIUS_WEIGHTS + RUN_TIBERIUS per chunk (genefinder.nf:84-109,
   modules/genefinder.nf:7-60). Then MERGE_GENEFINDER_EVI -> `intermediate/tiberius_ab_initio.gff3` (merge_annotations.py --mode full).
3. `PROTEIN_FROM_GFF('tiberius')` (main.nf:452): cap 10 isoforms/gene, drop malformed, `gffread -y -S`, warn if > 5 % internal stops
   (modules/genefinder.nf:178-207).
4. `PROTEIN_EVIDENCE` (subworkflows/protein_evidence.nf): PREPROCESS_PROTEINDB (sanitise headers; species reduction only > 1 M proteins) ->
   MINIPROT_ALIGN (whole genome, one task) -> MINIPROTHINT_CONVERT -> ALN2HINTS (modules/proteins.nf).
5. `HC_COMBINED(... transcripts=false, tiberius=true, vip_given=false ...)` (main.nf:454-458, subworkflows/hc_combined.nf):
   a. `GENEFINDER_VIPSANIA(genome, params, 'vipsania', false)` (hc_combined.nf:138): DOWNLOAD_VIPSANIA_MODEL (host) -> RUN_VIPSANIA on the whole genome
      with `--finetune` (default) (genefinder.nf:56-64, 77-83; modules/vipsania.nf:45-85) -> MERGE_GENEFINDER_EVI -> `intermediate/vipsania_ab_initio.gff3`.
   b. `PROT_VIP` proteins (hc_combined.nf:140).
   c. DIAMOND_MAKEDB on the preprocessed DB (:149), DIAMOND_TIB and DIAMOND_VIP (14-column, k 5) (:222-224, modules/diamond.nf:49-71).
   d. No StringTie / TD2 / Drusilla / BAM (placeholders, :209-216).
   e. Classifier = `combine.classifier_proteins` (:247). Options: `--unknown-clade` only if clade unknown (:259), no fragmented rule (:266), no rescues (:274),
      `--split-loci cds` (:277). With `combine.t_locus_auto` (default true) COMBINE_GENESETS_LADDER (run 1, writes ladder/) -> LOCUS_THRESHOLD_INTRONS ->
      COMBINE_GENESETS (run 2 with `--t-locus T --t-locus-source introns`) (:299-321, modules/combine.nf:53-193).
6. Post-processing (subworkflows/postprocess.nf): SANITY_FILTER -> (no UTRs) -> FINALIZE_ANNOTATION (gff3, gtf, proteins, cds) -> completeness only with
   `qc.busco_lineage` -> gene support, statistics, report (postprocess.nf:149-170). `hintsfile.gff` = protein hints (main.nf:466).

## combine_genesets.py stages (bin/combine_genesets.py)
1. Read each gene set (GTF or GFF3; CDS + stop_codon + exon rows, :147-183). `normalise`: CDS chain with stop always included (:197-205).
2. Structures = unique (contig, strand, CDS segments); tool set recorded (:1544-1555). Same CDS from Tiberius and Vipsania = one structure with both tools.
3. Features per structure: RNA (absent in proteins mode), DIAMOND (best hit, coverage, offsets, taxa), miniprot match (train/representative), protein hints
   (introns, start/stop, conflicts) (:417-612). Cluster by overlapping CDS span on the same strand (:733-745).
4. Classifier P = sigmoid(baseline + sum of tree leaves) over 41 features, numpy only (:959-985). `p_clf` per structure.
5. Per locus: sort by P; primary if P >= t_locus (else locus dropped), others isoforms if P >= t_iso; split of candidates sharing no CDS base
   (:1187-1230, 1121-1184). `--drop-lone-single-exon` only if the insect flag (:1642-1644).
6. Write gene set: GFF3 gene/mRNA/exon/CDS (stop stripped) + start/stop rows (:1263-1365). Report TSV with every candidate and `reason`
   (primary, primary_split, isoform_classifier, isoform_rejected, locus_below_min) (:1223-1230, 1683-1686). Settings TSV (:1688-1717).
7. With `--t-locus-ladder`: one gene set per threshold in ladder/ (:1661-1671).
