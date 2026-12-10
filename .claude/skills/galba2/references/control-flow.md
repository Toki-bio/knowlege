# GALBA2 control flow (pin e3eea898, v0.9.2-beta)

Snakemake 8.18.2, Slurm executor plugin 2.6.0 (README, profiles/slurm/config.yaml). Inputs come from config.ini + samples sheet (rules/common.smk:50-53 flags: has_proteins, has_masked_genome, needs_masking, has_reference_gtf). VERIFIED (read).

Rule order (rules/ subfolders; includes at Snakefile:522-568):
1. preprocessing: prepare_genome, (masking only if no genome_masked; Snakefile:524-528), merge_proteins.
2. miniprot: index; align `-I -ut --outn=1 --aln`; boundary scorer; run_miniprothint; generate_galba_hints.
3. augustus_training: copy_augustus_config, create_new_species, compute_flanking_region, convert_to_genbank, filter_genes_etraining (cap 8000), redundancy_removal (aa2nonred, 0.8), downsample (Poisson lambda 2), split_training_set, train_augustus (stopCodonExcludedFromCDS true, flips to false if error rate >= 0.5: train_augustus.smk:94-121), optimize_augustus (K_FOLD=8 start, optimize_augustus.smk:230).
4. augustus_predict: run_augustus_hints (chunk jobs, silent failures; aborts only if zero genes: run_augustus_hints.smk:254-262), get_anno_fasta, fix_in_frame_stop_codons, filter_internal_stop_codons, normalize_cds.
5. postprocessing: DIAMOND sanity filter (postprocess_augustus.smk:94-98), final gene-count check (:129-138), AGAT fix_gtf/gff3, QC (compleasm, BUSCO unless skip_busco: collect_results.smk:24-28), collect_results (cleanup unless no_cleanup: :264-266).

Practical target: output/<sample>/galba.gtf. Default target also requires BUSCO and compleasm.
--cores below cpus_per_task caps every rule, Slurm jobs included (Snakefile:137-177).
See squamate-test-notes.md for behaviour claims with file:line.
