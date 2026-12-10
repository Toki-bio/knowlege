# TOGA2 full text (Malovichko … Hiller, bioRxiv 2026) and the hillerlab/TOGA2 GitHub README, wiki and code: what the earlier notes (toga2.md) were missing

Compiled 2026-12-10. This file adds to `toga2.md` in the same folder and does not repeat it.

**How the sources were obtained**
- **Preprint PDF:** downloaded with curl from https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf. It is 24.6 MB and 112 pages: 50 pages of main text and methods, then 49 supplementary figure legends. Text was extracted with pdftotext. Line numbers below ("l.") are the preprint's own line numbers.
- **Supplementary tables S1–S17:** these are in a separate Excel file. The bioRxiv `media-N.xlsx` URLs returned 403, so the tables were not read. Figure panels are images, so numbers that appear only inside plots (for example absolute run times in Fig. 1C/D) could not be extracted.
- **GitHub:** the repository and wiki were cloned with git: `hillerlab/TOGA2` at commit 942b45c (2026-12-03), and `TOGA2.wiki` at commit 1dc2a47 (2026-11-21). README and changelog report v2.0.12.
- The PDF and repository are untrusted data and were treated as such.

**Squamates and lepidosaurs:** a full-text search of the preprint for "squamat", "lizard", "snake", "lepidosaur" and "reptil" found **no matches**. The wiki and README do not mention them either. The study covers mammals, birds, turtles and percomorph fishes only.

---

## 1. Benchmarks: TOGA2 vs TOGA1, vs RefSeq/Ensembl/ab initio; dependence on distance; turtles and fish

### Takeaway
The preprint has **no benchmark against BRAKER3, Tiberius, Liftoff, miniprot, GALBA or EGAPx**. Tiberius is only cited in the introduction. TOGA2 is compared with:
- **TOGA1:** exons that exactly match RefSeq exons
- **NCBI RefSeq, Ensembl and the ab initio deep-learning predictor Annevo:** compleasm/BUSCO odb12 completeness
- **IGDetective:** V(D)J segments
- **RefSeq/GENCODE UTRs and FANTOM5 CAGE:** UTRs and transcription start sites (TSSs)

Accuracy is not given as a function of neutral substitution distance; distance effects appear only qualitatively. Multi-reference TOGA2 was more complete than RefSeq in 70/70 mammals, 56/56 birds, 8/8 turtles and 52/58 percomorph fishes. Where it lost, the authors attribute the loss to missing references for deep lineages.

### Cited Findings
- **Methods compared:**
  - Completeness: TOGA2 vs NCBI RefSeq (transcriptome-informed), Ensembl and Annevo (deep-learning ab initio). Proteins were scored with compleasm against BUSCO odb12: mammalia_odb12, aves_odb12, sauropsida_odb12 for turtles, actinopterygii_odb12 for fish.
  - Annevo was run with ANNEVO_Mammalia.pt for mammals and ANNEVO_Vertebrate_other.pt for birds, turtles and fish.
  - Combined TOGA2 means the union of completely detected genes across the single-reference annotations.
  - Only RefSeq-annotated GCF assemblies annotated after 2020, on which TOGA2 had been run, were used, with no other exclusions.
  — [preprint l.440–447, 1679–1704](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Mammals:**
  - 70 placental mammals, single references: TOGA2 beat RefSeq in 63 (90%) with human, 5 (7%) with mouse, 51 (73%) with cow and 9 (13%) with elephant.
  - Combining all four references beat RefSeq in **all 70 species**, adding 17–183 completely detected genes per species.
  — [preprint l.449–457](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Birds:**
  - 56 birds, single references: chicken, Hawaiian crow and kittiwake beat RefSeq in 26 (46%), 31 (55%) and 22 (39%) species. Zebra finch and emu alone did **not** outperform RefSeq, "likely reflecting the lower completeness of their input annotations".
  - Combining all 5 references beat RefSeq in all 56 species, adding up to 58 genes.
  — [preprint l.464–472](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Turtles (closest clade to squamates in the study):**
  - 8 turtles with RefSeq annotations, using European pond turtle (Cryptodira) and Murray River turtle (Pleurodira) as references for "the two major turtle suborders".
  - The combined annotation "consistently achieved higher completeness … than RefSeq", adding up to 31 completely detected genes.
  - Per-species numbers are in Supplementary Table 9 (not accessible).
  — [preprint l.474–479](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Percomorph fishes (long-distance case):**
  - 58 percomorphs that diverged about 115 Mya, include rapidly evolving lineages, and span more than fourfold genome sizes (0.427–1.89 Gb).
  - References: Pacific halibut, Boeseman's rainbowfish, turquoise killifish and three-spined stickleback, plus mandarinfish for the "highly divergent Syngnathiformes".
  - Multi-reference TOGA2 was more complete than RefSeq for 52/58 (90%), adding up to 85 genes.
  - RefSeq won for 6 species: mudskipper (−56 genes; no gobiiform reference used), Pacific saury (−11), and four Syngnathiformes (−15 to −1; the mandarinfish input annotation is less complete at 97.74%, against 98.63–99.72% for the other references).
  — [preprint l.481–498](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Fish references and paralogs:** "Because evolutionarily informed transcript selection removed relatively few transcripts in halibut and because TOGA2 annotated more genes as paralogs in the distantly related percomorph fish", the transcript-selection filter was not applied to the other four fish references. Only the basic validity filter was used for them. This is the clearest statement in the text that long distances push projections into the paralog class. — [preprint l.1626–1629](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Ensembl and Annevo:** Ensembl annotations for the same mammal and bird assemblies "consistently showed substantially lower completeness than both TOGA2 and RefSeq". Annevo "also achieved lower completeness for mammals, birds, turtles, and fish". — [preprint l.500–506](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Distance, stated qualitatively in the Discussion:** running with multiple references "generally achieves higher completeness, except for very divergent query species". — [preprint l.721–723](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Distance and UTRs/TSSs:**
  - UTR prediction accuracy was "often higher between more closely related species pairs, such as mouse–rat and cow–sheep". Across 45 reference–query pairs, mean 5′ UTR similarity was 0.75 (range 0.66–0.88) and mean 3′ UTR similarity 0.91 (range 0.76–0.995).
  - Mouse TSSs predicted from human overlapped CAGE peaks 57.1% of the time, about equal to curated RefSeq (57.2%). Predictions from cow and elephant overlapped 40.4% and 34.4%, and exact CAGE TSS matches fell to 5.2% and 1.1%, "likely reflecting the greater phylogenetic distance and differences in input annotation quality".
  - Using only curated cow RefSeq input raised the cow-based overlap to 59.7%.
  — [preprint l.378–408](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **TOGA2 vs TOGA1 (exons matching RefSeq at both boundaries, 4 placental queries):**
  - With human as reference, TOGA2 correctly annotated 1,177 (elephant) to 2,570 (mouse) more coding exons. With mouse as reference, the gain was 1,586 (elephant) to 2,381 (human).
  - The new input annotations alone added 781–5,081 exons when run with TOGA1.
  — [preprint l.307–327](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Feature-level gains in a human→mouse run:**
  - SpliceAI splice-site correction fixed 452 coding-exon boundaries, including shifts of more than 1 kb (for example a 1,377 bp donor shift).
  - SpliceAI-supported diverged-exon rescue recovered 275 more coding exons. Example: KLF17 exon 1 at 38.3% nucleotide identity and 17.6% protein similarity.
  — [preprint l.192–197, 288–292](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Orthology:** newly resolved 1:1 orthologs from gene-tree reconciliation were checked against Ensembl Genes 115 for human→chimp, macaque, mouse, rat, cow and horse. A "consistently high percentage" are also 1:1 in Ensembl; exact numbers are in Supplementary Table 5 and Supplementary Figure 21. — [preprint l.1269–1273; Supp. Fig. 21 legend](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Mouse exons missing from GENCODE:**
  - Using human, cow and elephant as references, TOGA2 found 4,564 exons with at least one splice site absent from GENCODE VM39.
  - 39.2% were supported by at least 2 references, 21.7% are annotated by RefSeq, and 78.2% (3,566) are supported by RNA-seq.
  — [preprint l.546–558](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Gene symbols for RefSeq "LOC" genes:**
  - In 70 mammals, TOGA2 assigned informative symbols to a mean of 3,496 RefSeq LOC genes per species.
  - Rat: 876 of 2,176 (40.3%). Pig-tailed macaque: 18,252 of 19,802 (92%).
  — [preprint l.582–591](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Scale of the resource:**
  - 9,376 TOGA2 runs over 2,162 assemblies: 1,069 mammal assemblies (788 placental and 20 non-placental species), 867 bird (800 species), 68 turtle (60 species) and 158 percomorph (156 species).
  - 230 of the assemblies are VGP Phase I genomes.
  - 9,373 pairwise alignments and SpliceAI bigWigs for all assemblies are distributed.
  — [preprint l.641–668](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Assembly contiguity:** in Figure 7, lower integrated completeness is "primarily associated with lower assembly contiguity" (contig N50). — [preprint l.675–679](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)

### Inferences
- The turtle (Cryptodira vs Pleurodira, roughly 200+ My crown age; outside knowledge, not from the paper) and percomorph (~115 My) results show that TOGA2 still beats RefSeq **when each query has a reasonably close, well-annotated reference**. They do not show that a single distant reference works. Every successful case used several in-clade references.
- The fish note ("more genes as paralogs in the distantly related percomorph fish") is the practical warning sign for squamates. If a single lacertid reference is used for snakes or distant iguanians, expect more paralogous projections and fewer 1:1 orthologs.
- Because there is no head-to-head with BRAKER3, Tiberius, Liftoff or miniprot, any squamate tool comparison has to rely on other benchmarks (for example the "comparative benchmark" the preprint cites as ref. 27, where TOGA1 was "top-performing"), or the user must run their own.

### Gaps
- Supplementary Tables 1–17 (per-species completeness, runtime table S1, orthology table S5) were not accessible (bioRxiv supplement download returned 403).
- No accuracy-versus-substitutions-per-site curve exists in the paper. There is no per-reference fish breakdown in the text.

---

## 2. Runtime, memory and cluster requirements

### Takeaway
The preprint reports **relative** gains and per-gene examples, not per-genome wall-clock or CPU-hour totals:
- 513-fold less memory and 6.1-fold less runtime than TOGA1 in a single-core benchmark of 67,036 transcripts (human→mouse).
- 2.7-fold faster than TOGA1 even with gene trees and SpliceAI enabled.
- Feature extraction takes about 70 s instead of 36.4 min.

The code shows how jobs are scheduled: Nextflow (local, SLURM or any Nextflow executor) or the lab's Parasol wrapper. CESAR jobs are binned into memory buckets of 3/5/7/10/15 GB with a 15 GB cap by default. SpliceAI precomputation is a separate parallel job array.

### Cited Findings
- **DMD (2.3 Mb locus in mouse):** TOGA1 needs 240 GB and 71 min; TOGA2's exon-wise mode needs 1.4 MB and 6 s. — [preprint l.118–123](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **TTN (362 exons, 108 kb CDS):** TOGA2 needs 2.85 GB and 1.7 min; TOGA1 needs 253 GB and 2.8 h. — [preprint l.123–125](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Genome-wide benchmark:** about 89% of exons are processed individually (human reference). The mean reduction is 513× in memory and 6.1× in runtime over 67,036 transcripts. Runtime was "determined in a sequential (single-core) setting" (Fig. 1C,D; Supplementary Table 1). — [preprint l.118–143](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **With all features on:** "Gene tree reconciliation and other new features, such as SpliceAI-based exon-intron structure correction, are computationally-intensive additions … TOGA2 remains substantially faster than TOGA1, achieving a 2.7-fold speedup." — [preprint l.360–363](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Feature extraction:** reimplemented in Rust (chaintools). It takes about 70 s for genome-wide human vs mouse against 36.4 min for TOGA1 (about 30× faster), and now runs in a single thread. — [preprint l.797–801, 839–846](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Parallel steps:**
  - Preprocessing extracts sequences and SpliceAI values into a temporary HDF5 file and estimates CESAR memory.
  - Alignment jobs are binned into memory buckets.
  - Gene-tree jobs run in parallel.
  - All other steps run in a single process.
  — [preprint l.795–835](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **`run` defaults (toga2.py):**
  - Memory and job settings: `--memory_bins 3,5,7,10,15` (GB), `--job_nums_per_bin 500,…`, `--cesar_memory_limit 15.0` GB (projections needing more are dropped unless `--allow_heavy_jobs`).
  - Job counts: `--preprocessing_jobs 300`, `--feature_jobs 100`, `--orthology_jobs 100`, `--tree_cpus 1`.
  - Scheduling: `--max_parallel_time 24` h, `--cluster_queue_name batch`, `--parallel_strategy local` (Nextflow executor name, or `para`/`custom`).
  - Nextflow tuning: `--nextflow_config_dir` holds per-bucket configs (`alignment_3.config`, `alignment_5.config`, …, `preprocessing.config`, `orthology.config`).
  — [hillerlab/TOGA2 toga2.py](https://github.com/hillerlab/TOGA2/blob/main/toga2.py); [nextflow_configs/README.md](https://github.com/hillerlab/TOGA2/blob/main/nextflow_configs/README.md)
- **`spliceai` mode defaults:**
  - Each contig is split into 6 Mb chunks with 50 kb flanks.
  - Contigs under 500 bp are skipped. Probabilities under 0.001 are not written.
  - 500 jobs, 5 GB per job, Nextflow/Parasol as in `run`. Output is four bigWigs.
  - SpliceAI needs A/C/G/T only; TOGA2 replaces other symbols.
  — [toga2.py](https://github.com/hillerlab/TOGA2/blob/main/toga2.py); [src/python/predict_with_spliceai.py](https://github.com/hillerlab/TOGA2/blob/main/src/python/predict_with_spliceai.py); [spliceai_manager.py](https://github.com/hillerlab/TOGA2/blob/main/src/python/modules/spliceai_manager.py)
- **`prepare-input` memory:** default memory limit is 24 GB (input_producer.py). — [input_producer.py](https://github.com/hillerlab/TOGA2/blob/main/src/python/modules/input_producer.py)
- **Installation:**
  - Requires awk, cargo and gcc. Nextflow, or Parasol over LSF/Slurm.
  - `make` installs Python packages globally, compiles C/Cython/Rust code and trains the XGBoost models.
  - The models are tied to the xgboost/joblib versions used at training.
  - Not available on conda.
  — [wiki: Installation](https://github.com/hillerlab/TOGA2/wiki/Installation)

### Inferences
- For a roughly 1.5–2.5 Gb squamate query against a squamate reference, the main costs are expected to be the make_lastz_chains alignment (usually the largest), the SpliceAI precompute (GPU or CPU; the hardware used is not stated), and then TOGA2 itself. TOGA2 is no longer the memory bottleneck. No per-genome hour figure is published, so plan by testing one pair.

### Gaps
- Absolute CPU hours per genome, SpliceAI runtime per genome and alignment cost per pair are not stated in the text (they may be in Supplementary Table 1 or Fig. 1C image).
- No statement of GPU vs CPU for SpliceAI.

---

## 3. Algorithms the earlier notes could not describe

### Takeaway
- **Classifier:** TOGA2 keeps **TOGA1's orthology classifier and features unchanged**; it was not retrained. Instead it adds a rule-based processed-pseudogene filter and an *optional, unrevised* "long-distance" XGBoost model, which the code describes as relevant at ≥1 substitution per site.
- **Gene-tree reconciliation:** PRANK, then IQ-TREE2, midpoint rooting, a bottom-up node-labelling algorithm and a 90% bootstrap threshold. It is applied only to many:many groups of at most 50 genes.
- **SpliceAI:** precomputed bigWigs with a 0.02 threshold. Default correction is limited to canonical U2 sites.
- **UTRs:** projected through the same chain, with length caps.
- **`integrate`:** builds a graph of overlapping projections, filters them by loss status, applies priority and "novelty" rules, and does **not** infer orthology or loss.

### Cited Findings
- **Classifier (not retrained):**
  - "Apart from TOGA1's machine-learning classifier for orthologous chain identification, all other parts of the TOGA2 pipeline have been newly implemented in Python and Rust." "TOGA2 uses the same classifier model and classification features as TOGA1." — [preprint l.791–792, 845–846](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
  - Repository detail: features are gl_exo, loc_exo, flank_cov, synt_log and intr_perc for multi-exon transcripts, and gl_exo, flank_cov, exon_perc and synt_log for single-exon. The shipped training set `models/train.tsv` has 40,440 rows (20,220 orthologs and 20,220 paralogs). The models readme still calls it the "default train dataset (human vs rat)", while the TOGA1 paper describes human→mouse training; the discrepancy is not resolved here. — [models/readme.md](https://github.com/hillerlab/TOGA2/blob/main/models/readme.md); [constants.py](https://github.com/hillerlab/TOGA2/blob/main/src/python/modules/constants.py)
- **Long-distance model (code only, not in the preprint):**
  - Option `--use_long_distance_model/-use_ld` (default off): "applies extra classifier for distantly related species; relevant at molecular distances >=1sps".
  - Features: gl_exo, flank_cov, exon_perc, synt_log, loc_exo, intr_perc, plus the default model "score" and single_exon. Trained from `models/train_long_distance.tsv` (29,374 rows: 11,359 orthologs and 18,015 paralogs; human ENST references; query species not stated).
  - Code comment: "taken from a standalone Jupyter notebook from TOGA1 dev branch. The model has not been revised for TOGA2 release, hence both the model predictors and model training code can change."
  — [toga2.py](https://github.com/hillerlab/TOGA2/blob/main/toga2.py); [src/python/train_model.py](https://github.com/hillerlab/TOGA2/blob/main/src/python/train_model.py)
- **New processed-pseudogene features:**
  - Clipped intron coverage i/S counts only introns between coding exons. Clipped exon coverage e/L is computed over all transcripts.
  - A projection is called a processed pseudogene when clipped intron coverage is below 0.1 and clipped exon coverage above 0.3.
  - Applied to multi-exon projections, both orthologous and non-orthologous.
  - This fixes TOGA1 errors in which UTR variants inflated intron or flank alignment (CDK2AP1, ENSA examples).
  - Retrogene candidates are processed-pseudogene copies with intact ORFs and are annotated as potential genes.
  — [preprint l.848–876; Supp. Fig. 17–18](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Exon-wise CESAR2:**
  - Each exon's position is inferred from the chain. A flank of 100 bp is added (`--exon_locus_flank`), extended further when part of the exon does not align.
  - Joint multi-exon CESAR runs are used for suspected precise intron deletions and for exons that do not align.
  - When terminal exons fall outside the chain, the search space is extended by 1.2× the estimated length (`--extrapolation_modifier`).
  - Chains with an "intron" at least 5× the reference length and over 500 kb are trimmed to the CDS-majority segment.
  — [preprint l.878–925](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **SpliceAI usage:**
  - Validated on 8 vertebrates: human, mouse, cow, pig, chicken, zebra finch, slider turtle and zebrafish (there are only 7 names in the list; a comma appears to be missing between "pig" and "chicken").
  - At threshold 0.02: ≥98.7% of donors and ≥98.8% of acceptors detected; only 0.64% of non-site GTs and 0.46% of non-site AGs pass. Mean probability at real sites is 86–94%.
  - U12 and non-canonical U2 sites are poorly predicted.
  — [preprint l.170–210, 213–219](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Splice-site correction modes:**
  - Additive modes 0–7. Code default `--spliceai_correction_mode 3`: "correct all canonical U2 splice sites in the presence of alternatives with higher SpliceAI support … Current recommendation (at least, for vertebrate queries) is 3".
  - Candidate-site rules:
    1. inside the adjacent exon's search space
    2. preserves the reading frame
    3. adds no in-frame stop
    4. does not delete the exon
    5. intron stays at least 10 nt
    6. beats the original probability by `--splice_prob_margin` 0.02
  — [preprint l.978–1018](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf); [toga2.py](https://github.com/hillerlab/TOGA2/blob/main/toga2.py)
- **Diverged exons:** internal exons with SpliceAI support on both sides, or terminal exons with support at their single splice site, are called present "regardless of their sequence similarity", overriding the ≥45% nucleotide / ≥20% protein filters. — [preprint l.279–286, 992–995](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Reference-absent ("gained") introns:**
  - Candidate donor–acceptor pairs must reach SpliceAI ≥0.8. The threshold drops to 0.2 with one supporting feature (insertions totalling ≥30 bp, or frameshift/stop codons inside the candidate) and to 0.1 with both.
  - The intron may take up at most 50% of the reference exon. At most 4 such introns per exon.
  - The exon is realigned with CESAR2. The candidate is rejected if identity falls by more than 10%.
  - The preprint says this step "can be disabled by the user". **In the CLI (v2.0.12), `--intron_gain_check` is a flag that defaults to False**, so it appears to be opt-in. Users should pass `-ig` explicitly to reproduce the paper.
  — [preprint l.1020–1063](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf); [toga2.py](https://github.com/hillerlab/TOGA2/blob/main/toga2.py)
- **Gene-tree reconciliation:**
  - Applied after the weak-edge graph reduction, only to many:many groups of at most 50 genes (`--max_clique_size 50`).
  - One protein per gene, chosen by loss status, length and chain score. Frameshifts are masked as X. Each sequence must be at least 50 aa, not a homopolymer, and at least 10% non-X. All genes in the group must pass, or the group is skipped.
  - Alignment with PRANK (defaults). Tree with IQ-TREE2 `--seqtype AA -T AUTO --seed 12345 --subsample-seed 12345 --keep-ident`, models limited to JTT, WAG, JTTDCMut, Q.LG, Q.pfam, Q.pfam_gb and Q.mammal, 5,000 UFBoot replicates, midpoint rooting.
  - Node labels: R/Q for leaves; Dr/Dq for reference/query duplications; S for speciation; P for "problematic" (speciation joined with a one-species subtree); M for mixed.
  - A new 1:1 pair needs an original graph edge, an S node joining two leaves, bootstrap ≥90%, and no P node on the path to the root.
  - Remaining genes are reclassified as 1:many, many:1 or 1:0.
  - `--skip_gene_trees` disables the step; `--use_raxml` is an alternative.
  — [preprint l.1205–1267; Supp. Fig. 19–20](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf); [toga2.py](https://github.com/hillerlab/TOGA2/blob/main/toga2.py)
- **Chain ranking and filter for false orthologs:**
  - Among projections with orthology probability ≥0.5, the best non-missing one is "reliable". Others are also reliable if their probability is equal or higher, or if the chain covers at least 60% of their CDS.
  - "Questionable" projections are removed if they overlap a reliable projection, or a questionable projection of another gene. Otherwise they are kept only if FI or I.
  - Reference genes that already overlap in the reference are kept as separate genes.
  — [preprint l.1181–1203](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **UTR annotation:**
  - UTRs are projected through the same orthologous chain and only when the terminal coding exon is annotated. Unaligned ends are extrapolated proportionally (can be disabled).
  - A UTR is discarded if it exceeds 3,000 bp or 2.5× the reference length. A UTR exon is discarded if it is more than 5,000 bp and more than 5× farther from the CDS than in the reference.
  - CLI: `--utr_abs_threshold 3000`, `--utr_rel_threshold 2.5`, `-no_utr`.
  — [preprint l.1275–1310](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Loss classes:**
  - New FI (fully intact) and PP (processed pseudogene) classes. PM (partially missing) has been removed. N means undefined.
  - Compensating frameshifts that span large regions are now treated as breakpoints.
  - "Unmasking": terminal or compensated mutations count once a transcript has at least one unmasked inactivating mutation.
  - An N-terminal mutation stays masked only if the next in-frame ATG lies within the first 10% of the reading frame.
  - Spanning chains are no longer CESAR-aligned. The "most nested spanning chain" decides missing vs lost.
  — [preprint l.1065–1158](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **`integrate` logic:**
  1. Build an overlap graph of projections from all references (same-strand CDS overlap with chain-aligned support).
  2. Drop retrogenes that overlap orthologs or paralogs from other references. Drop paralogs that overlap orthologs unless they are FI or I.
  3. Take connected components as candidate genes, separating reference-overlapping genes.
  4. Keep the highest-confidence loss status; if nothing is functional (FI/I/PI/UL), keep the best lost one.
  5. For identical CDS coordinates, keep the better status, then the higher-priority reference.
  6. Re-add dropped paralogous (FI/I) or orthologous projections if they add a new coding exon of at least 15 bp, or extend an exon by at least 15 bp and 30% (`-parabs/-parrel/-lostabs/-lostrel`).
  7. Split into components again.
  - Names are the concatenated reference gene names. Integration does **not** infer orthology or gene loss; those stay pairwise.
  - Output: BED12 (with UTRs if present) with the reference name as a prefix, FASTA files, gene BED files, and an optional bigBed.
  — [preprint l.1343–1396](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)

### Inferences
- The classifier is unchanged and was trained on placental pairs, so the TOGA2 orthology call has the same divergence limits as TOGA1 (about 0.6 substitutions per neutral site; see toga2.md). Most of TOGA2's gains apply *after* a chain is accepted (exon annotation and orthology clean-up).
- The undocumented `-use_ld` model is the only built-in tool aimed at distances of 1 substitution per site or more. It is explicitly unrevised; treat it as experimental and compare runs with and without it.

### Gaps
- Which species pair supplied the long-distance training set is not stated. There is no accuracy figure for the long-distance model.

---

## 4. Choosing references, divergence limits, non-model references, chain parameters

### Takeaway
The preprint gives **strategy, not thresholds**:
- Use several taxonomically representative references, including deep-diverging sub-lineages.
- Invest in the reference annotation quality, which sets the ceiling for query annotation.
- Use the same sensitive chain recipe as TOGA1 for every clade, including fish 115 My apart.

For a non-model squamate reference with an NCBI RefSeq annotation, `prepare-input` takes the RefSeq GFF3/GTF directly and produces the BED12, isoform table, U12/non-canonical intron BED and CESAR2 profiles. A separate GFF→BED12 conversion is therefore unnecessary; gxf2bed is the documented alternative. No distance-specific LASTZ parameters are given anywhere.

### Cited Findings
- **Reference choice:**
  - Percomorph failures "are partially explained by the choice of reference species and reference annotation quality … adding reference species from currently uncovered, deeply diverging percomorph lineages will further improve TOGA2 annotation completeness". — [preprint l.491–498](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
  - Discussion: "The quality of the reference annotation is a key determinant of TOGA2's performance … maximizing annotation quality within a lineage would benefit strongly from investing in generating highly accurate annotations for the reference species." — [preprint l.730–736](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
  - Weak single references: zebra finch and emu (incomplete input annotations) and mouse/elephant for mammals (5 and 9 of 70 species beat RefSeq). Single-reference performance therefore depends on annotation completeness as much as on phylogenetic position. — [preprint l.449–469](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Turtle references:** one reference per suborder (Cryptodira, Pleurodira), i.e. references chosen to span the deepest split of the clade. — [preprint l.474–476](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Building a reference annotation from RefSeq (the authors' recipe):**
  1. Start from NCBI RefSeq, plus GENCODE, Ensembl, MANE and APPRIS where available.
  2. Remove transcripts lacking a start or stop codon, with premature stops, NMD targets, CDS not divisible by 3, introns under 20 bp or exons under 3 bp, and fusion transcripts (curated by hand).
  3. Run TOGA2 against a query panel (101 mammals, 85 birds, 32 turtles).
  4. Pick a "winner" isoform per gene with the score 0.5×CDS length − 0.9×average mutations. Add isoforms that are FI in at least as many species and at least 60% of the winner's length.
  5. Re-add transcripts whose orthologs are missing in compleasm (sauropsida_odb12 for turtles), or that match curated RefSeq in other references. For turtles, RefSeq transcripts from 8 turtles were used.
  6. Prefer transcripts with UTRs, because missing UTRs make UTR alignments look intergenic and distort orthology features.
  - For four of the fish references the selection was skipped; only the validity filter was used.
  — [preprint l.1539–1635](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Prebuilt reference inputs:** the repository's `reference_annotation/` directory holds tarballs for all 16 references (hg38, mm10, HLbosTau10, HLeleMaxInd3A, HLgalGal7, HLcorHaw3, HLrisTri2, HLtaeGut5, HLdroNov3, HLemyOrbi1A, HLemyMacqMac1, HLFhipSten1, HLFmelBoes1, HLFnotFurz3, HLFgasAcul3A, HLFsynSple1). There is no squamate. — [reference_annotation/](https://github.com/hillerlab/TOGA2/tree/main/reference_annotation)
- **`prepare-input`:**
  - Accepts BED, GTF or GFF3 (`--annot_format gtf|gff`). "Running prepare-input with NCBI-style GTF/GFF3 input yields additional input files."
  - Steps: filter transcript-level artefacts; resolve gene fission and fusion; classify introns with intronIC; build CESAR2 profiles per intron class.
  - Outputs: `${prefix}.toga.transcripts.bed`, `.toga.isoforms.tsv`, `.toga.U12introns.bed`, `.toga.genes.bed`, `rejected_items.tsv`, `rename_map.tsv`, `fission_map.tsv`, `fusion_map.tsv`. Setting `--prefix` is "highly recommended".
  — [wiki: prepare-input](https://github.com/hillerlab/TOGA2/wiki/Automated-input-generation-with-%22prepare%E2%80%90input%22-mode)
- **`prepare-input` changes, v2.0.9–v2.0.11:** GFF3/GTF input added (v2.0.9).
  - Illegal characters in names are renamed rather than discarded.
  - "Soft" filters never remove a whole gene. These are internal exons under 3 bp (`--min_internal_exon_length 3`), coding introns under 30 bp (`--min_intron_length 30`) and NMD (`--nmd_filter_level`, 0 = off by default).
  - Other options: `--relative_length_threshold 0.8`, `--strip_versions`, `--contigs`/`--excluded_contigs`, `--disable_cesar_profiles` (falls back to the shipped "trusted CESAR2 profiles for selected mammal…" references).
  — [changelog](https://github.com/hillerlab/TOGA2/blob/main/assets/changelog/changelog.md); [toga2.py](https://github.com/hillerlab/TOGA2/blob/main/toga2.py)
- **Transcript names:** only letters, digits, ".", "-" and "#" are allowed. Use the `${transcript_id}#${gene_id}` format. The CDS must be a multiple of 3. `run` does not accept GTF/GFF; convert with `prepare-input` or gxf2bed. — [wiki: Input files](https://github.com/hillerlab/TOGA2/wiki/Input-files)
- **Chains:**
  - Recipe used for all clades: LASTZ v1.04.15 K=2400, L=3000, Y=9400, H=2000, default matrix ("sufficient sensitivity to align orthologous exons between placental mammals"); axtChain linearGap=loose; RepeatFiller defaults; chainCleaner minBrokenChainScore=75,000 with -doPairs. No clade-specific changes are reported for birds, turtles or fish.
  - Masking: RepeatModeler (-engine NCBI) then RepeatMasker 4.0.9 soft-masking. For tandem-repeat-rich genomes (rainbowfish, killifish), WindowMasker and Satellite Repeat Finder intervals were added to the soft-mask.
  — [preprint l.1488–1504](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Chain wiki guidance:**
  - make_lastz_chains is recommended. "Custom pipelines" and "HAL" sections are still "To be expanded".
  - `--min_chain_score` and `--min_orthologous_chain_score` default to 15,000. "If your chains are inherently fragmented and low-scored … default filters might lead to important orthology data being lost … There is currently no best recipe for optimal cutoff estimation, but generally lowering the threshold below 1000 is not recommended."
  - The V(D)J runs used 3,000 for both, with `--max_chains_per_transcript 1000`.
  — [wiki: Input files](https://github.com/hillerlab/TOGA2/wiki/Input-files); [preprint l.1413–1419](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **CESAR2 profiles:** the shipped profiles were trained on human introns (introns under 70 bp excluded), with a relaxed non-canonical U12 acceptor profile. `prepare-input` derives reference-specific profiles from intronIC classes, and equiprobable profiles for rare classes. — [preprint l.927–954](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)

### Inferences
- **Recipe for a lacertid or other squamate reference with RefSeq annotation:**
  1. Download the RefSeq GCF FASTA and `genomic.gff`. Convert FASTA to 2bit with faToTwoBit; use no dots or spaces in scaffold names, because make_lastz_chains requires that.
  2. Run `toga2.py prepare-input --ref_2bit ref.2bit --ref_annot genomic.gff --annot_format gff --prefix <ref> -o <dir>`, with intronIC installed so U12 classes and squamate-specific CESAR2 profiles are made.
  3. Optionally apply a light version of the authors' conservation filter: run TOGA2 once against a few squamate queries, then drop isoforms that are rarely intact.
- **Chain parameters:** for squamate pairs within a family or superfamily, the placental-tuned LASTZ settings are what the authors used even for fish about 115 My apart, so there is no published reason to change them. For more distant pairs (for example lacertid→snake), options are lowering `--min_chain_score` and `--min_orthologous_chain_score` (not below 1,000), trying `-use_ld`, and above all adding a closer reference. The authors give no specific numbers for these cases; this is inference.
- **Reference set:** following the turtle and percomorph logic, choose references that span the deepest squamate splits relevant to the project (for example one lacertid, one iguanian or anguimorph, one snake), each with the most complete annotation available, then run `integrate`. This is inference from the paper's design, not a stated rule.

### Gaps
- No numeric divergence limit for TOGA2 is stated in the preprint. The only number in code is "≥1 sps" for the long-distance model, and the earlier ~0.6 substitutions per neutral site comes from TOGA1.
- No LASTZ settings for distant pairs; the HAL/Cactus chain extraction docs are unwritten.

---

## 5. Practical command recipe (from README, wiki and code at v2.0.12)

### Takeaway
There are four steps: chains (make_lastz_chains), then `prepare-input` (reference), then `spliceai` (each query), then `run` (each reference–query pair), then `integrate` (each query, combining references). Isoform, U12 and SpliceAI inputs are "semi-mandatory": `run` refuses to start without them unless you pass the matching `--no_*` flag.

### Cited Findings
- **Install:**
  ```
  git clone --recurse-submodules https://github.com/hillerlab/TOGA2
  cd TOGA2
  make
  ```
  - Alternatives: `conda env create -f assets/venv/conda.yaml` before `make`, or an Apptainer image from `supply/containers/apptainer.def` (the image has no batch executor; see `apptainer_slurm.def`). Check with `toga2.py test`.
  — [README](https://github.com/hillerlab/TOGA2/blob/main/README.md)
- **Reference preparation:** `toga2.py prepare-input --ref_2bit my_ref.2bit --ref_annot my_ref.gff3 --annot_format gff` (or `.gtf --annot_format gtf`, or BED input). — [wiki: prepare-input](https://github.com/hillerlab/TOGA2/wiki/Automated-input-generation-with-%22prepare%E2%80%90input%22-mode)
- **SpliceAI for each query:** `toga2.py spliceai --query_2bit query.2bit -o <dir> [-s slurm -q <queue>]`, producing a directory of 4 bigWigs (donor/acceptor × +/− strands). The preprint says "running TOGA2 without SpliceAI data is not recommended". — [toga2.py](https://github.com/hillerlab/TOGA2/blob/main/toga2.py); [preprint l.770–773](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Run (named options):**
  ```
  toga2.py run --ref_2bit ref.2bit --query_2bit query.2bit --chain_file ref.query.allfilled.chain.gz \
    --ref_annotation <prefix>.toga.transcripts.bed -i <prefix>.toga.isoforms.tsv \
    -u12 <prefix>.toga.U12introns.bed -sai <spliceai_dir> [--cesar_profile_dir <dir>] \
    -c slurm -q <queue> -o <out> -name <project>
  ```
  - The positional form `toga2.py ref.2bit query.2bit chains.chain.gz ref_annotation.bed` appears in the built-in cookbook text.
  - Resume and halt: `--resume_from <step>` / `--halt_at <step>`, for example `alignment` or `loss_summary`.
  - Alternatively, `--input_directory` with `--ref_name` and `--query_name` reads a standard directory layout.
  — [toga2.py and constants.py BEST_PRACTICES](https://github.com/hillerlab/TOGA2/blob/main/src/python/modules/constants.py)
- **Other `run` defaults worth knowing:**
  - Projection limits: `--max_chains_per_transcript 100`, `--max_search_space_size 1,000,000` bp.
  - Classification: orthology threshold 0.5.
  - SpliceAI: `--min_splice_prob 0.02`, `--spliceai_correction_mode 3`, `--intron_gain_check` off.
  - Gene trees on unless `--skip_gene_trees`; `--tree_cpus 1`.
  - Opt-in annotation of extra loci: `--annotate_paralogs` (paralogs alongside orthologs, from v2.0.9) and `--annotate_processed_pseudogenes`.
  - Selenocysteine/readthrough genes are handled via the annotation; the paper says they are annotated correctly (Supplementary Figures 29–35).
  — [toga2.py](https://github.com/hillerlab/TOGA2/blob/main/toga2.py); [preprint l.458–462](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Integrate:**
  - Command: `toga2.py integrate --ref_data runs.json -o <out> --query_name <q> [--prefix HLTOGA2combined] [--chrom_sizes q.sizes]`.
  - Each JSON entry needs `query_bed` (`query_annotation.bed` or `query_annotation.with_utrs.bed`) and `exon_meta` (`meta/exon_meta.tsv.gz`).
  - Optional per entry: `reference_isoforms`, `protein_file`, `nucleotide_file`, `ucsc_bigbed`, `priority`. If no priority is given, the JSON order is used.
  - `--accepted_statuses` sets which loss statuses are preferred.
  — [toga2.py integrate docstring](https://github.com/hillerlab/TOGA2/blob/main/toga2.py)
- **Other modes:**
  - `merge`: complementary results for the same reference–query pair.
  - `sequence-alignment`: multi-species codon alignments.
  - `postoga`: summaries.
  - toga2orthogroups: Union-Find orthogroups, optional PANTHER, outputs for CAFE5, and FamZ/OrthoZ outlier diagnostics.
  - toga2agora: synteny files for AGORA.
  - toga2kbpython: kb-python/DESeq2 expression.
  - toga2stats: assembly QC on 15,196 ancestral placental genes; mammal-specific, so not applicable to squamates as-is.
  — [README](https://github.com/hillerlab/TOGA2/blob/main/README.md); [preprint l.683–705, 1744–1858](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Documentation state:** the Home page warns "TOGA2 documentation is currently in progress". The Parallel execution, Exon annotation, SpliceAI and pipeline-step wiki pages are stubs (27–52 bytes). The cookbook still contains placeholders ("HERE GOES SPLICEAI COMMAND EXAMPLE"). — [wiki Home](https://github.com/hillerlab/TOGA2/wiki); [constants.py](https://github.com/hillerlab/TOGA2/blob/main/src/python/modules/constants.py)
- **Internal inconsistency in the help text:** the `--spliceai_correction_mode` help says "0 - no correction [default…]", but the coded default is 3 and the same text says "Current recommendation … is 3". — [toga2.py](https://github.com/hillerlab/TOGA2/blob/main/toga2.py)

### Inferences
- For squamates, to reproduce the paper's full feature set, explicitly pass `-ig` (gained-intron check) and keep `-scm 3`. Supply prepare-input's U12 file and the SpliceAI directory rather than the `--no_*` flags.
- The human-trained SpliceAI was validated on slider turtle and chicken (both sauropsids), so it is plausible, though untested, for squamates. Checking SpliceAI probabilities at RefSeq splice sites of the squamate reference, as the paper did for 8 species, would be a quick validation.

### Gaps
- No worked end-to-end example in the wiki beyond `toga2.py test`. No documented HAL→chain route.
