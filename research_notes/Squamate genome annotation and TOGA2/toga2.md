# TOGA and TOGA2 (Hiller lab): what they do, how they differ, performance, and use outside mammals/birds (esp. squamates)

Notes compiled 2026-12-10. Access notes: GitHub API access to hillerlab repos was blocked in this session, so READMEs and wiki pages were read through web fetch. The bioRxiv full text of the TOGA2 preprint (HTML, PDF and JATS XML) could not be retrieved: HTML/XML returned 403 and the PDF was over 10 MB. TOGA2 statements therefore come from the abstract, the ECCB 2026 poster abstract, the Hiller lab website, the Zenodo record, the UCSC track description, and the GitHub README and wiki. TOGA (v1) method details come from the full text of the bioRxiv v2 preprint (posted 2023-04-18), which is the accepted version of the Science paper.

---

## 1. TOGA (2023): algorithm, orthology types, loss classes, benchmarks, scale

### Takeaway
TOGA projects a reference annotation onto a query through pairwise alignment chains. It uses an XGBoost classifier on intronic and intergenic alignment features to separate orthologous loci from paralogs and processed pseudogenes. CESAR 2.0 then realigns the coding exons, and each transcript is classified as intact, lost and so on. It was published for 488 placental mammal assemblies (human and mouse references) and 501 bird assemblies (chicken reference). The authors describe its useful range as about 0.6 substitutions per neutral site or less.

### Cited Findings
- Citation: Kirilenko BM, Munegowda C, Osipova E, et al. "Integrating gene annotation with orthology inference at scale." *Science* 380(6643): eabn3107 (2023); PMID 37104600; bioRxiv 10.1101/2022.09.08.507143 (v1 Sept 2022, v2 18 Apr 2023). — [Science](https://www.science.org/doi/10.1126/science.abn3107); [bioRxiv v2 PDF](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf); [PMC10193443](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- **Core principle:** intronic and flanking intergenic regions of orthologous loci are more similar to each other than to paralogous loci, "provided that the evolutionary distance between two species is short enough to retain sequence similarity in neutrally evolving regions". Human vs other placentals and chicken vs other birds are ≤0.55 substitutions per neutral site. Paralogs that duplicated before these clades diverged often exceed 1 substitution per site, so their introns and flanks do not align. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Inputs:** a reference gene annotation (BED12, coding transcripts) plus a whole-genome pairwise alignment in UCSC chain format. Chains capture orthologous loci, paralogs and processed pseudogenes alike. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Chain features:** for each gene–chain pair, TOGA intersects aligned blocks with coding exons, UTR exons, introns and flanking intergenic regions. The features include "local CDS fraction", "local intron fraction", "local CDS coverage", global measures and synteny (number of genes covered by the chain). Intronic and intergenic features are the most important. Synteny is the least important, because the training set was deliberately enriched with artificially "rearranged" orthologs. This lets TOGA detect translocated or inverted orthologs. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Classifier:**
  - XGBoost gradient boosting with 50 trees, maximum depth 3 and learning rate 0.1. There are two models, one for single-exon and one for multi-exon genes.
  - Training used human→mouse Ensembl Compara orthologs: 14,376 real plus 5,844 artificially rearranged positives, and 20,220 negatives.
  - 5-fold cross-validation accuracy was 99.41% (single-exon) and 99.23% (multi-exon). Independent tests on rat, dog and armadillo showed near-perfect classification.
  - Default TOGA applies these human–mouse-trained models to all clades, including non-mammals.
  — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **CESAR 2.0 step:**
  - For each (co-)orthologous locus, CESAR 2.0, an HMM-based, reading-frame- and splice-site-aware realigner, is run in multi-exon mode on the query locus, limited to at most 50 times the gene length.
  - In-frame TGA codons in the reference (selenocysteine) are replaced with NNN.
  - U12 introns are passed with special profiles. Any reference intron without canonical GT/GC–AG sites is treated as a putative U12 intron. For human and mouse, U12DB was used.
  - Exons are labelled present, missing or deleted using chain/CESAR agreement and identity thresholds (≥45% nucleotide identity, plus BLOSUM criteria).
  — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Inactivating mutations counted:** frameshifting indels, premature in-frame stops, disrupted canonical splice-site dinucleotides (U12-annotated sites excepted), and exon deletions that cause frameshifts. The loss call depends on mutations in the middle 80% of the CDS, because frameshifts and stops in conserved genes cluster in the first and last 10%. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Loss classes (TOGA1 README):**
  - I: intact
  - PI: partially intact
  - UL: uncertain loss
  - L: lost
  - M: missing (gaps mask more than 50% of the CDS)
  - PM: partially missing
  - PG: paralogous projection only
  - N: no data, e.g. CESAR memory limit
  - Haplotype merging uses the precedence I>PI>UL>L>M>PM>PG>absent.
  — [hillerlab/TOGA](https://github.com/hillerlab/TOGA)
- **"Paralogous projection":** if only a paralogous-classified chain exists, TOGA still annotates that locus (shown in brown). This happens when the ortholog is missing from the assembly or when "excessive divergence of intronic/intergenic regions" causes misclassification. This is a direct divergence failure mode. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Orthology types:** 1:1, 1:many, many:1 and many:many, from a bipartite graph of orthologous projections. Weakly supported many:many links are pruned using the classifier scores. The README lists one2one, one2many, many2one, many2many and one2zero. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf); [hillerlab/TOGA](https://github.com/hillerlab/TOGA)
- **Fragmented assemblies:** TOGA joins orthologous gene fragments across scaffolds. In a highly fragmented sperm whale assembly, the mean CDS length after joining was 97% of the full length, against 59% for the largest single fragment. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Benchmarks against Ensembl and NCBI:**
  - TOGA recovered 98.9% and 96.5% of Ensembl orthologs in the tested species. For Ensembl-only orthologs, TOGA still found an orthologous locus in more than 93% of cases.
  - Compared with existing Ensembl or NCBI annotations, TOGA (human reference) gave higher BUSCO completeness for most species: 70 Ensembl and 118 NCBI placental mammals were tested (completeness higher in the large majority of them).
  - Combining human- and mouse-reference TOGA annotations raised completeness further.
  — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Scale, mammals:**
  - With GENCODE 38 (19,464 genes) as reference on 488 assemblies of 427 placental species, median annotated orthologs were 19,192 for the 6 apes and 18,049 for the other 482 assemblies.
  - With mouse GENCODE M25 (22,257 genes) as reference, medians were 20,918 for 20 Muridae and 18,115 for the rest.
  - Ortholog count correlates positively with contig and scaffold N50 and negatively with distance to the reference. Substitutions per neutral site predict it better than divergence time in My; for example, Perissodactyla do better than many rodents.
  — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Scale, birds:** chicken RefSeq (18,039 genes, galGal6 plus APPRIS principal isoforms) as reference with default models and parameters, applied to 501 assemblies of 476 bird species. The median was 14,058 annotated orthologs. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Assembly quality metric:** a set of 18,430 ancestral placental genes. TOGA completeness correlates with BUSCO (r=0.73) but has a wider range. TOGA also separates base errors from missing sequence; for example, 14.2% of genes in *Bos gaurus* carry inactivating mutations, against 4.3% in cow. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Data:** the original TOGA resources (genome.senckenberg.de/download/TOGA/) now hold 517 placental mammal and 501 bird assemblies, with UCSC tracks on the Senckenberg browser mirror. — [Hiller lab Tools & Data](https://hillerlab.com/tools-and-data/)
- **Software status:** TOGA1 (MIT license, version badge 1.1.8.dev, no formal GitHub releases) is "no longer maintained", and the README recommends TOGA2. TOGA1 runs on Nextflow (default), the lab's "para" sbatch wrapper, or a custom executor, and provides SLURM configs. It needs Python 3.11 and Java. `configure.sh` trains the XGBoost models and fetches CESAR2.0. The human–mouse chr11 test takes about 20 minutes on a 500-core cluster. CESAR jobs mostly need less than 5 GB but some need more than 100 GB. — [hillerlab/TOGA](https://github.com/hillerlab/TOGA)
- **TOGA1 key options:**
  - `--min_score` (default 15000)
  - `--ms` to mask in-frame stops, e.g. selenoproteins
  - `--cesar_mem_limit`, `--u12`, `--o2o`, `--no_fpi`
  - Outputs: query_annotation.bed, orthology_classification.tsv, loss_summ_data.tsv, prot/codon/nucleotide FASTA, proc_pseudogenes.bed, genes_rejection_reason.tsv
  — [hillerlab/TOGA](https://github.com/hillerlab/TOGA)

### Inferences
- Because the classifier relies on non-coding alignment, TOGA's orthology signal weakens as neutral DNA saturates. Coding exons can still be found by CESAR, but the ortholog-vs-paralog decision becomes less reliable, and more loci end up as "paralogous projection", missing, or unassigned.

### Gaps
- Exact per-species accuracy figures for the human→mouse/rat/dog/armadillo test sets (Table S3) were not extracted.

---

## 2. TOGA2: publication, what is new, outputs, install, compute

### Takeaway
TOGA2 is described in a bioRxiv preprint by Malovichko … Hiller, posted 2026-07-04 and not peer-reviewed or in a journal as of this check. Its main changes:
- exon-wise annotation (513-fold less memory, 6.1-fold faster)
- SpliceAI splice-site predictions to handle exon-intron structure changes
- gene-tree reconciliation for orthology
- UTR annotation, retrogene and processed-pseudogene calls, V(D)J segment annotation

It was used to annotate 2,162 vertebrate assemblies with 16 references, spanning mammals, birds, turtles and percomorph fishes. No squamate reference was used.

### Cited Findings
- **Preprint:** "Accurate, comprehensive gene annotation and ortholog identification across thousands of vertebrate genomes with TOGA2"; DOI 10.64898/2026.06.30.735536; v1 posted 2026-07-04; category Genomics; license cc_no; journal DOI "NA". — [bioRxiv record via API](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1)
- **Authors:** Malovichko YV, Bein B, Gonzales-Irribarren A, Leushkin E, Hilgers L, Stephen A, Yi X, Albertini M, Stadager T, Zumpt M, Hoppach L, Goetz F, Himstedt N, Koch L, VGP consortium, Hiller M. Corresponding author: Michael Hiller (Senckenberg Research Institute / Goethe University Frankfurt). — [bioRxiv](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1)
- **Abstract claims:**
  - Exon-level orthology and exon-wise annotation reduce memory 513-fold and runtime 6.1-fold.
  - "human-trained deep learning models for splice site prediction generalize across vertebrates". Integrating them handles splice-site shifts, intron deletions and intron exonization.
  - A new gene-tree reconciliation step refines orthology. UTR annotation improves completeness.
  - "Across mammals, birds, turtles, and percomorph fishes, TOGA2 annotations generally achieve higher gene completeness than transcriptome-informed RefSeq annotations."
  - It finds unannotated mouse exons, assigns gene symbols, and annotates V(D)J segments.
  - It produced 2,162 vertebrate assemblies' worth of annotations, ortholog sets, losses and duplications, and retrogene candidates.
  — [bioRxiv](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1)
- **ECCB 2026 poster (A-G.36, presenter Malovichko):**
  - Reports 513-fold memory and about 6-fold runtime reductions, and better exon-level precision.
  - False-positive filters plus gene-tree reconciliation identify new 1:1 pairs.
  - Improves annotation of Ig/TCR segments, processed pseudogenes and functional retrogenes.
  - Synteny from orthologs supports ancestral chromosome reconstruction.
  - Resource: more than 900 mammal and more than 680 bird assemblies.
  — [ECCB 2026 poster](https://www.eccb.org/2026/posters/poster/a-g-36-toga2-delivers-scalable-and-precise-gene-annotation-and-ortholog-identification-across-vertebrate-genomes.html)
- **Figure 7 legend (search snippet only):** SpliceAI predictions are used to identify exons and correct splice sites; one example is a donor shifted by 285 bp. The authors advise against running TOGA2 without SpliceAI data. Not verified against the full text. — [bioRxiv PDF (snippet)](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)
- **Known limitation from the preprint:** TOGA2 "fails to correctly annotate several segments classified as functional by GENCODE… the short length and high sequence divergence of D segments limit whole-genome alignments". — [bioRxiv (search snippet)](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1)
- **UCSC TOGAv2 track description (TOGA2 classes and naming):**
  - Transcripts are named `transcriptID#geneID#chainID`, with `#retro` (retrogene candidate) and `#paralog` suffixes.
  - "Fully intact" is a new class: a complete ORF with no inactivating mutations. Intact means the middle 80% of the CDS is present and unmutated.
  - Partially intact means more than 50% of the CDS is present.
  - Missing means less than 50% present. Uncertain loss and lost are kept from TOGA1. Paralogous projections are kept only if no orthologous projection exists.
  - The track also lists TOGA2 references: mammals (hg38, mm10, cow HLbosTau10, elephant HLeleMaxInd3A) and birds (chicken HLgalGal7, crow, zebra finch, kittiwake, emu).
  — [UCSC hub TOGAv2 description](https://hgdownload.soe.ucsc.edu/hubs/GCF/000/747/805/GCF_000747805.1/contrib/TOGAv2/TOGAv2.html)
- **GitHub hillerlab/TOGA2:**
  - Status and requirements: MIT license; latest changelog entry v2.0.12 (CESAR2 memory calculation in `run` mode); Python ≥3.13, Cargo (Rust components) and Nextflow; submodules CESAR2.0, bed2gtf, postoga and toga2kbpython. Install via `make`, a conda env YAML, or an Apptainer definition.
  - Modes: `cookbook`, `from-config`, `integrate` (combine annotations from different references), `merge` (same reference/query pair), `postoga`, `prepare-input`, `run`, `sequence-alignment`, `spliceai`, `test`.
  - Parallelization is through Nextflow, with a SLURM example recipe. The container has no batch executor, and the "Parallel execution" wiki page was still "in development" (last edit 2025-08-28).
  — [hillerlab/TOGA2](https://github.com/hillerlab/TOGA2); [TOGA2 wiki](https://github.com/hillerlab/TOGA2/wiki/Parallel-execution)
- **TOGA2 inputs (wiki "Input files"):**
  - 2bit genomes and chain files, with make_lastz_chains recommended. Guidance for custom or HAL-derived chains is "to be expanded". Chains must be separated by blank lines with no `#` lines.
  - `--min_chain_score` and `--min_orthologous_chain_score` both default to 15,000, and the wiki advises against going below 1,000.
  - Reference BED12 only (GTF/GFF3 must be converted with `prepare-input` or gxf2bed). The recommended name format is `transcript_id#gene_id`. CDS length must be a multiple of 3; failing transcripts are marked N.
  - "Semi-mandatory" inputs need an explicit opt-out flag: the isoform table, the U12/non-canonical U2 intron BED6 (generated with intronIC by `prepare-input`; donor and acceptor assessed separately since v2.0.7), and a SpliceAI directory of 4 BigWigs for acceptor/donor on +/- strands (made by the `spliceai` mode).
  - Optional class-specific CESAR2 splice profiles (`--cesar_profile_dir`, v2.0.8+). `prepare-input` makes equiprobable profiles for rare intron classes.
  — [TOGA2 wiki: Input files](https://github.com/hillerlab/TOGA2/wiki/Input-files)
- **TOGA2 outputs (data README):** BED and GTF annotations, bigBed with UCSC decorators, orthologs, gene loss and duplication calls with inactivating mutations, processed pseudogenes and retrogene candidates, pairwise codon and protein alignments, CDS and protein sequences, and run metadata. Wiki pages also cover "toga2orthogroups", "ucsc_browser_files", "Chain artefact resolution" and "Rejection reasons". — [TOGA2 data README](https://genome.senckenberg.de/download/TOGA2/TOGA2/README.txt); [TOGA2 wiki index](https://github.com/hillerlab/TOGA2/wiki)
- **Hiller lab website summary:** TOGA2 precomputed data cover 883 placental mammal assemblies (4 references: human, mouse, cow, elephant) and 676 bird assemblies (5 references: chicken, crow, kittiwake, zebra finch, emu). Also provided: softmasked assemblies, SpliceAI data, and more than 3,000 pairwise alignments. — [Hiller lab Tools & Data](https://hillerlab.com/tools-and-data/)
- **Zenodo snapshot:** 10.5281/zenodo.22806746, v1 dated 2026-09-17, CC BY 4.0. It contains one tar.gz per reference (BED with UTRs, orthology/duplication TSV, loss summary, pseudogene/retrogene BED, query genes BED) and `assemblies_and_species.tsv`. There are 16 references: chicken, cow, crow, elephant, emu, halibut, human hg38, killifish, kittiwake, mandarinfish, mouse mm10, pond turtle, rainbowfish, river turtle, stickleback, zebra finch. — [Zenodo](https://zenodo.org/records/22806746)
- **Run time and memory:** besides the relative 513× and 6.1× numbers, no absolute per-genome runtime or CPU-hour figure was found in accessible sources. — (see Gaps)
- **Talks:** Hiller presented TOGA2 at the VGP conference (Nov 2025). — [batprotect.eu](https://batprotect.eu/2025/11/11/michael-hiller-speaking-about-toga2-at-the-vertebrate-genomes-project-vgp-conference/)

### Inferences
- The question listed a "C++/Rust reimplementation". The documentation shows Python plus Rust (Cargo; chaintools/psltools in the companion pipeline). No C++ rewrite is documented. The speedup is attributed to the exon-wise procedure, not to a language change.
- "Multi-reference support" means separate per-reference runs combined afterwards with `integrate`. There is no simultaneous multi-reference alignment.
- Selenoproteins: TOGA1 handled them through NNN masking or `--ms`. No TOGA2-specific selenoprotein documentation was found.

### Gaps
- The full TOGA2 text was not accessible, so the following are unverified: benchmarks against other tools (BRAKER, Liftoff, miniprot, EGAPx), accuracy versus divergence curves, absolute compute numbers, classifier or feature changes, how gene-tree reconciliation works, and the per-clade breakdown of the 2,162 assemblies.
- No GitHub release tags or dates could be read (API blocked). v2.0.12 is taken from the README changelog.

---

## 3. Inputs, chains, soft-masking, and divergence sensitivity (lizard and snake distances)

### Takeaway
TOGA and TOGA2 need sensitive chains from make_lastz_chains (LASTZ, axtChain, RepeatFiller, chainCleaner) on properly soft-masked genomes. The authors define the applicable range as "alignable" genomes, about ≤0.6 substitutions per neutral site. Human→marsupial (~0.8) and human→monotreme (~1.0) still gave orthologs, but the authors explicitly recommend a closer reference in such cases. Human→lizard or chicken→lizard (about 280–320 My) is far beyond this range, so a squamate reference is the documented recommendation.

### Cited Findings
- **Chain recipe used for all TOGA1 chains** (509 placental with hg38/mm10, 501 birds with galGal6, and other references):
  - LASTZ 1.04.00/1.04.03 with K=2400, L=3000, H=2000, Y=9400 and the default scoring matrix
  - axtChain with linearGap=loose
  - RepeatFiller with defaults
  - chainCleaner with minBrokenChainScore=75000 and -doPairs
  — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Sensitive chains versus UCSC browser chains:** the sensitive chains gave +223, +120 and +114 orthologs for mouse, cow and dog with hg38 as reference, so the authors recommend this workflow for new assemblies. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **make_lastz_chains (current README):**
  - GPL-3.0; a Nextflow pipeline (Nextflow ≥25.04.6 and <26) using Docker or Apptainer.
  - Rust chaintools (from v3.1.0) and psltools (from v3.1.5); optional GPU aligners hspZ and KegAlign; SLURM via a helper that submits job arrays.
  - Steps: genome prep, partition, LASTZ/KegAlign/hspZ, axtChain, chain_antirepeat, RepeatFiller/fill chains, clean_chains; the final output is `*.allfilled.chain.gz`.
  - Input is FASTA or 2bit, with no spaces or dots in scaffold names.
  - Both genomes must be **soft-masked** (not hard-masked). RepeatModeler2 is recommended, with WindowMasker if LASTZ runtimes become excessive. NCBI masking alone is not enough.
  - The README gives no guidance on distant species.
  — [hillerlab/make_lastz_chains](https://github.com/hillerlab/make_lastz_chains)
- **Applicable range:** "TOGA's application range comprises species with 'alignable' genomes… orthologous neutrally evolving regions partially align. In general, this holds for evolutionary distances of ~0.6 substitutions per neutral site." With human as reference, 18 marsupials (~0.8 subs/site) averaged 13,397 orthologs and 2 monotremes (~1.0) averaged 10,238, "primarily because gene order is conserved". The authors add: "human is not a powerful reference and a marsupial and a monotreme mammal should be used as the reference instead." — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Reference choice:** "For every 'alignable' clade of interest, one can select one, or ideally several, reference species… reference choice can be influenced by the evolutionary distance to focal query species. References can be defined for different taxonomic ranks, from the class to the family or genus level." Bat1K is the example: one reference per bat family. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **Reference annotation quality:** the reference annotation's BUSCO completeness is the upper bound for query annotation completeness (Fig. 5D legend). — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **TOGA2 reference strategy:** TOGA2 put the principle into practice with multiple within-clade references: 4 for mammals, 5 for birds, 2 turtles, and 5 percomorph fishes (halibut, killifish, mandarinfish, rainbowfish, stickleback). — [Zenodo](https://zenodo.org/records/22806746)

### Inferences
- A lizard–snake split (roughly 150–170 My within Toxicofera/Squamata) is likely to give neutral distances near or above the ~0.6 subs/site limit, given fast-evolving snake lineages. An Anolis–Pogona or Podarcis–Zootoca pair is likely within range.
  - Inference only: no published neutral-distance estimates for squamate pairs were found in this session.
  - Practical implication: use a reference within the same infraorder or family (for example a high-quality lacertid for lacertids, a colubroid for snakes), or several references combined with TOGA2 `integrate`.
- Human or chicken references for lizards (about 280–320 My) are well beyond the documented range. They would rely mainly on synteny and coding-exon alignment, and would likely give many paralogous projections, missing calls, and inflated "loss" calls.

### Gaps
- No published analysis of TOGA or TOGA2 accuracy as a function of distance within reptiles. No documented LASTZ parameter set for distant (more than 0.6 subs/site) pairs from the Hiller lab; the make_lastz_chains README defers to external docs.

---

## 4. Known limitations

### Takeaway
TOGA and TOGA2 annotate only genes present in the reference annotation. They cannot add lineage-specific genes or new family members absent from the reference. Results depend on reference annotation quality, assembly contiguity and base accuracy, and alignability.

### Cited Findings
- TOGA is "reference-based". The authors frame it as giving "an initial annotation of conserved genes" that should be "integrated together with available transcriptomics data and ab initio gene predictions to comprehensively annotate conserved and lineage-specific genes". — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- Classifier false positives are mostly partial or full duplications. Half of the false negatives may relate to faster X evolution. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- Alternative haplotypes in the reference create spurious 2:1 orthology, so only primary chromosomes were used for hg38 and mm10. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- From the TOGA1 README:
  - Reference annotation quality "strongly affects results".
  - Many-to-one orthologs cannot be filtered at the chain stage.
  - CESAR memory can exceed 100 GB for some genes; these are skipped and classified N.
  — [hillerlab/TOGA](https://github.com/hillerlab/TOGA)
- Assembly quality drives counts. Base errors appear as inactivating mutations, for example 56% of genes in the Antarctic fur seal assembly. Ortholog counts correlate with contig and scaffold N50. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- TOGA2: short, divergent antigen-receptor D segments are poorly captured by whole-genome alignments. — [bioRxiv (snippet)](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1)
- The make_lastz_chains README says inadequate repeat masking hurts alignments. — [hillerlab/make_lastz_chains](https://github.com/hillerlab/make_lastz_chains)

### Inferences
- Gene family expansions in the query, such as snake venom gene families, appear only as 1:many projections of reference members. Family members with no counterpart in the reference annotation are not annotated.
- Loss calls in distant or low-quality queries need independent validation with reads or raw-sequence checks.

### Gaps
- No documented quantitative behaviour for tandem-duplicated families such as olfactory receptors at long divergence.

---

## 5. Applications outside mammals and birds, especially reptiles and squamates; precomputed resources

### Takeaway
Hiller-lab precomputed TOGA and TOGA2 resources cover placental mammals, birds, turtles (2 references, 70 turtle and tortoise queries with the pond turtle reference) and percomorph fishes. Spot checks found **no squamate, crocodilian, tuatara or amphibian reference or query** in the TOGA2 download tree. The only squamate application of TOGA found is a 2025 preprint from the Elmer lab (University of Glasgow) on 141 squamate genomes. Its reference choice could not be verified.

### Cited Findings
- **TOGA1 (2023) non-mammal tests:** RefSeq annotations of green sea turtle and red-eared slider, perch-pike, sea urchin, tobacco hawkmoth and *Arabidopsis* were used as references. These ran with default parameters and the human–mouse-trained models and gave "encouraging results" that "may be further improved by retraining the machine learning classifier, defining new features, and adjusting genome alignment parameters and CESAR's splice site profiles". No squamate was tested. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **TOGA2 download tree:**
  - genome.senckenberg.de/download/TOGA2/TOGA2/ has 16 reference directories: human, mouse, cow, elephant, chicken, crow, zebra finch, kittiwake, emu, pond turtle (HLemyOrbi1A, GCF_028017835.1), river turtle (HLemyMacqMac1, GCF_026122565.2), halibut, killifish, mandarinfish, rainbowfish, stickleback.
  - The pond turtle reference has 70 query directories, all Testudines (sea turtles, tortoises, softshells, pleurodires and others).
  - Spot checks of the chicken directory (first ~100 kB of the listing, all birds) and the hg38 directory (first ~100 kB, all mammals) found no reptile entries, but those listings were truncated.
  - Changelog: on 2026-09-09 the *Podocnemis unifilis* GCA_050000005.1 assembly was removed (wrong species, uploader error); HLpodUni1 is to be used instead.
  — [TOGA2 reference list](https://genome.senckenberg.de/download/TOGA2/TOGA2/); [pond turtle queries](https://genome.senckenberg.de/download/TOGA2/TOGA2/reference_pondturtle_HLemyOrbi1A-GCF_028017835.1/); [README.updates.txt](https://genome.senckenberg.de/download/TOGA2/README.updates.txt)
- The Hiller lab Tools & Data page lists TOGA2 resources only for mammals and birds (turtle and fish data exist in Zenodo and the download tree). Reptiles, squamates and amphibians are not mentioned. — [Hiller lab Tools & Data](https://hillerlab.com/tools-and-data/)
- **Squamate application:** Xie H, Hunter D, Smout JL, Gaggiotti OE, Elmer KR, "Convergent molecular evolution of viviparity across squamate reptiles", bioRxiv 10.1101/2025.09.26.678543 (posted 2025-09-28, not peer-reviewed). The study uses 141 squamate genomes (42 viviparous, ≥18 transitions) and 14,096 protein-coding genes. — [bioRxiv record](https://www.biorxiv.org/content/10.1101/2025.09.26.678543v1)
  - According to a search-engine summary of its full text, which could not be fetched directly (403): genomes were annotated with TOGA v1.1.5, with a reference annotation of 34,175 transcripts from 20,456 protein-coding genes and stop-codon masking. Which species supplied the reference is unverified. — [bioRxiv full text](https://www.biorxiv.org/content/10.1101/2025.09.26.678543v1.full)
- **BMC Biology 2026, "Chromosomal rearrangements and segmental deletions contribute to gene loss in squamates"** (PMID 41688983): screened 261 squamate genomes and found 53 genes absent from all of them. TOGA is cited only as background ("annotation-independent… frameworks such as TOGA"); the methods used synteny, sensitive searches, HybPiper and transcriptomes, not TOGA. — [BMC Biology](https://link.springer.com/article/10.1186/s12915-026-02540-8); [blog post by N. Vijay](https://communities.springernature.com/posts/looking-for-what-isn-t-there-exploring-gene-loss-in-squamate-lineages)
- UCSC GenArk hubs host "TOGAv2" contrib tracks. The example page found is for GCF_000747805.1, a bird or mammal-clade assembly; species not stated on the page. — [UCSC TOGAv2 description](https://hgdownload.soe.ucsc.edu/hubs/GCF/000/747/805/GCF_000747805.1/contrib/TOGAv2/TOGAv2.html)

### Inferences
- For a squamate project there is no precomputed Hiller-lab TOGA/TOGA2 resource to reuse, as far as could be checked. The user would need to:
  1. choose one or more squamate references with good annotations (for example RefSeq-annotated *Anolis*, *Podarcis*, *Thamnophis*, *Python* or *Pogona*; which ones exist and their quality was not verified here);
  2. soft-mask genomes with RepeatModeler2;
  3. run make_lastz_chains;
  4. run TOGA2 `prepare-input` and `spliceai`, then `run`, and combine references with `integrate`.
- The TOGA2 claim that human-trained SpliceAI generalizes "across vertebrates" was shown for mammals, birds, turtles and fishes per the abstract. Squamates were not stated as tested.

### Gaps
- Could not verify the reference species used by Xie et al. 2025, or whether that preprint has since been published.
- Could not fully enumerate the chicken and human TOGA2 query lists (truncated), so a stray reptile query cannot be ruled out completely.
- No amphibian TOGA or TOGA2 application was found. No Zoonomia/B10K papers specifically using TOGA in reptiles were found in this session.
