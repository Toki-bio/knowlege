# Annotation projection / liftover / homology-transfer tools other than TOGA, and how they compare with TOGA/TOGA2 (state as of Dec 2026)

Scope note: these notes cover approaches for annotating a new vertebrate (squamate) genome from annotated relatives. Distance bands used below: same genus (~<20 My, neutral distance well under 0.1 subs/site), ~100 My (e.g. human–mouse, ~90 My), ~280 My (e.g. squamate vs archosaur/turtle, or across Lepidosauria–Archelosauria). Where a claim is my reasoning rather than a source, it is in "Inferences".

---

## Q1. What each tool needs (DNA alignment vs protein), recommended divergence, speed

### Takeaway
Tools split into (a) DNA/WGA-based projectors (TOGA/TOGA2, CAT/transMap, Liftoff, LiftOn's DNA half, hal-based liftover). These are best from same species to roughly within-class distances (TOGA's design limit is set by whether *introns/intergenic* DNA still aligns, about ≤0.55 subs/neutral site). (b) Protein-to-genome aligners and homology predictors (miniprot, Spaln3, GeMoMa, GenomeThreader, exonerate, genBlastG, MetaEuk). These need only reference proteins (GeMoMa also uses reference gene structures) and are the workable route at ~280 My. miniprot is tens of times faster than the older tools. Spaln3 is slower but more accurate at the gene level.

### Cited Findings
**TOGA / TOGA2 (for comparison)**
- TOGA input = reference gene annotation + pairwise whole-genome alignment (chains). Orthology is inferred mainly from alignment of intronic/intergenic regions. The principle works because human–placental and chicken–bird distances are ≤0.55 substitutions per neutral site, so orthologous introns/intergenic regions partially align. Paralogs that duplicated before the clade split are often >1 subs/neutral site apart and do not align. — [Kirilenko et al. 2023 Science, PMC10193443](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- TOGA1: the number of annotated orthologs falls with evolutionary distance (subs/neutral site) and divergence time to the reference, and rises with contig/scaffold N50. Evolutionary distance matters more than divergence time (e.g. Perissodactyla get more orthologs than many rodents from a human reference). With mouse as reference, the 20 Muridae assemblies got a median of 20,918 orthologs vs 18,115 for the other 466 placentals. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- TOGA1 outside mammals and birds: tests with turtles, fish, sea urchin, hawkmoth and Brassicaceae gave "encouraging results". The authors say these may improve by retraining the classifier, adding features, and adjusting alignment parameters and CESAR splice profiles. All non-mammal runs used the human–mouse-trained classifier. With chicken as the reference, TOGA annotated a median of 14,058 orthologs across 501 bird assemblies. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- TOGA2 (Malovichko, …, VGP Consortium, Hiller; bioRxiv doi 10.64898/2026.06.30.735536, posted ~4 July 2026) adds:
  - exon-level orthology with exon-wise annotation (513-fold less memory, 6.1-fold faster);
  - human-trained deep-learning splice-site predictors that generalize across vertebrates;
  - gene-tree reconciliation and UTR annotation.
  It reports higher gene completeness than transcriptome-informed RefSeq in mammals, birds, turtles and percomorph fishes, and resources for 2,162 vertebrate assemblies. The author's announcement said 2,173 assemblies / 9,420 runs, a discrepancy between sources. — [Sciety/bioRxiv record](https://sciety.org/articles/activity/10.64898/2026.06.30.735536)
- TOGA2 GitHub: latest listed version v2.0.12. It has an `integrate` command that combines annotations from different references into one, a `merge` command that combines complementary runs for the same reference/query, and SpliceAI and postoga subcommands. The original TOGA is no longer maintained and users are told to switch to TOGA2. — [hillerlab/TOGA2](https://github.com/hillerlab/TOGA2); [hillerlab/TOGA](https://github.com/hillerlab/TOGA)
- UCSC TOGAv2 hub tracks use these references: human hg38, mouse mm10, cow, elephant, chicken galGal7, crow, zebra finch, kittiwake, emu. No squamate reference was listed on the hub page checked. Classes: fully intact (new in TOGA2), intact, partially intact, missing, uncertain loss, lost, paralogous; "#retro" marks retrogene candidates. — [UCSC hub TOGAv2 description](https://hgdownload.soe.ucsc.edu/hubs/GCA/004/027/415/GCA_004027415.1/contrib/TOGAv2/TOGAv2.html)

**CAT (Comparative Annotation Toolkit; Fiddes et al. 2018)**
- How it works: takes a Progressive Cactus multiple alignment (HAL) plus reference annotation and projects it with transMap. It then runs AUGUSTUS in up to four modes:
  - AugustusTMR: transMap-guided, with RNA-seq;
  - AugustusCGP: comparative ab initio over all aligned genomes;
  - AugustusPB: Iso-Seq-driven, finds novel isoforms;
  - plus homGeneMapping to project RNA-seq support.
  Classifiers then choose among the outputs. Cactus alignments are not reference-based and include duplications, which suits many-to-many orthology. — [Fiddes et al. 2018, PMC6028123](https://pmc.ncbi.nlm.nih.gov/articles/PMC6028123/)
- Cost:
  - Cactus alignment ~120 CPU-days (2,880 core-h) per internal node of the guide tree (varies 2–4×); some jobs need ~240 GB RAM.
  - CAT on the great-ape set: 7,030 core-h.
  - CAT on a 14-way mammal alignment: 24,122 core-h.
  - "CAT works best when provided RNA-seq data." Demonstrated on rat, great apes, a set of diverse mammals, and personal human genomes. — [Fiddes et al. 2018](https://pmc.ncbi.nlm.nih.gov/articles/PMC6028123/)
- Liftoff and CAT produced the initial annotation of T2T-CHM13 from GRCh38. — [Chao et al. 2025 LiftOn, PMC11874971](https://pmc.ncbi.nlm.nih.gov/articles/PMC11874971/)

**Liftoff (Shumate & Salzberg 2021, Bioinformatics)**
- The first standalone tool designed to transfer annotations between assemblies of the same or closely related species. — [LiftoffTools paper, PMC11137477](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11137477/)
- Transfers both coding and noncoding features; TOGA transfers only protein-coding genes. — [Freedman & Sackton 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC12047660/)
- DNA-based mapping "only transfers annotation between closely related species". At larger divergence, DNA lift-over gives invalid ORFs and wrong splice sites. — [Chao et al. 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC11874971/)

**LiftOn (Chao, Heinz, Hoh, Mao, Pertea, Salzberg; Genome Research 35:311, Feb 2025)**
- Method: combines Liftoff (DNA) and miniprot (protein) alignments with a two-step "protein-maximization" algorithm. Chaining picks exon–intron boundaries; an ORF search fixes truncated CDS. It also resolves overlapping loci and finds extra gene copies. — [Chao et al. 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC11874971/)
- Tested pairs:
  - within species: human, mouse, honeybee, rice, Arabidopsis;
  - between species: human→chimp, mouse→rat (Mash distance 0.12), D. melanogaster→D. erecta.
  The authors write that LiftOn's gain over Liftoff and miniprot grows with distance. — [Chao et al. 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC11874971/)
- Table 3: % of protein-coding transcripts with protein identity of 1 / ≥0.8 / ≥0.5. — [Chao et al. 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC11874971/)

  | Pair | LiftOn | Liftoff | miniprot |
  |---|---|---|---|
  | GRCh38→CHM13 | 64.4/84.3/84.6 | 64.3/84.2/84.3 | 49.7/82.5/83.4 |
  | Human→chimp | 17.8/83.5/84.6 | 17.8/82.5/83.2 | 13.4/80.7/82.0 |
  | Mouse→rat | 3.6/76.8/83.5 | 3.4/71.8/77.0 | 2.7/72.4/77.4 |
  | D. mel→D. erecta | 15.2/81.7/92.0 | 13.2/80.1/90.3 | 10.2/70.0/75.4 |

- Mouse→rat: LiftOn improved 15,420 transcripts vs Liftoff and 30,574 vs miniprot. Transcripts under 40% identity: LiftOn 2,492, Liftoff 9,574, miniprot 9,292. Gene mapping rate 94.3%. — [Chao et al. 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC11874971/)
- Runtime: ~23 min for human→human and ~4.5 h for human→chimp. Limitations: the protein side cannot transfer noncoding genes; tandem gene families cause problems. — [Chao et al. 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC11874971/)
- PyPI v1.0.14 notes a default-on rescue: reference coding genes that Liftoff misses entirely are filled in from miniprot models. — [LiftOn on PyPI](https://pypi.org/project/LiftOn/); [LiftOn docs](https://ccb.jhu.edu/lifton)

**miniprot (Li 2023, Bioinformatics 39:btad014)**
- Protein-to-genome spliced aligner: k-mer sketch plus vectorized DP, with splice models. Described as "tens of times faster than existing tools" at comparable accuracy, and >50× faster than GeneWise/Exonerate exact mode. — [Li 2023, PMC9869432](https://pmc.ncbi.nlm.nih.gov/articles/PMC9869432/)
- Of the aligners tried on a 1% zebrafish-protein subset, only miniprot-0.7, Spaln2, GeMoMa-1.9 and GenomeThreader-1.7.3 finished within an hour. GenomeThreader found <30% of the coding regions that Spaln2/miniprot found and was judged "not sensitive enough for the human–[zebrafish] divergence". — [Li 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC9869432/)
- Table 1, zebrafish proteins → human genome (~450 My): — [Li 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC9869432/)

  | Tool | Wall time | Peak RAM | Confirmed junctions | Base sensitivity | Base specificity |
  |---|---|---|---|---|---|
  | miniprot | 267 s | 21.8 GB | 92.2% | 63.1% | 95.4% |
  | Spaln2 | 10,708 s | — | 90.4% | 57.2% | — |
  | GeMoMa | 8,718 s | 146.9 GB | 75.1% | 67.0% | 88.7% |

  For mouse proteins → human (~90 My), miniprot reached 90.1% base sensitivity and 97.2% confirmed junctions in 164 s.
- Spaln2 is more sensitive to small exons and introns than miniprot; miniprot tends to merge them into neighbouring alignments. — [Li 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC9869432/)
- miniprot aligns each protein independently, cannot merge or resolve overlapping models, and "would not replace" BRAKER-type pipelines. — [Li 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC9869432/)

**Spaln3 (Gotoh et al. 2024, Bioinformatics 40:btae517)**
- About 7× faster than Spaln2 (mode A3). Still slower than miniprot, but all Spaln3 modes beat miniprot in gene-level accuracy (all exon boundaries plus start/stop correct). Banded DP helps most for distant genome/query pairs but is 1–2 orders of magnitude slower. — [Gotoh et al. 2024, PMC11361809](https://pmc.ncbi.nlm.nih.gov/articles/PMC11361809/)
- BRAKER2 and ProtHint use Spaln2 internally. — [Li 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC9869432/)

**GeMoMa (Keilwagen et al. 2016 NAR; 2018 BMC Bioinformatics; 2019 MMB)**
- Uses reference gene structures plus protein similarity and intron-position conservation. It aligns exons without splicing and then connects them, so it needs annotated source genomes, not just a protein set. — [Li 2023 description](https://pmc.ncbi.nlm.nih.gov/articles/PMC9869432/); [Keilwagen et al. 2018, PMC5975413](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5975413/)
- The 2018 version adds RNA-seq splice evidence and multiple reference organisms, with a filter (GAF) that merges redundant predictions across references and can require support from several references. The authors report that multiple references further improve performance and that GeMoMa outperformed BRAKER1, MAKER2, CodingQuarry and RNA-seq-only pipelines on plant, animal and fungal benchmarks. — [Keilwagen et al. 2018](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5975413/)

**Other protein aligners**
- Exonerate, GeneWise, GeneSeqer, genBlastG and ProSplign all do exact-splice protein-to-genome alignment but are impractical genome-wide; they are typically run in local regions after a fast localization step. Spaln2, GenomeThreader and GeMoMa manage "several hundred proteins per CPU hour". — [Li 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC9869432/)
- The TOGA paper used GenomeThreader (sensitive defaults) to align the human proteome to bat genomes as extra EVM evidence. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)

### Inferences
- Same genus or same species: Liftoff or LiftOn is the cheapest, keeps noncoding features and UTRs, and has near-complete mapping. TOGA2 adds orthology and loss calls but needs a chain file. CAT is heavy (thousands of core-h plus Cactus) and only worth it for many genomes at once or with Iso-Seq.
- ~100 My (human–mouse scale; within Squamata e.g. gecko vs snake, or Iguania vs Lacertidae, roughly 150–200 My): TOGA was designed and validated for this range (≤0.55 subs/neutral site). Liftoff degrades (mouse→rat already loses ~5–6 points at ≥0.5 identity vs LiftOn). Protein aligners stay solid (miniprot mouse→human base sensitivity 90%).
- ~280 My (e.g. chicken or turtle → squamate): neutral DNA, and hence TOGA's intron/intergenic orthology signal, is probably largely saturated. DNA chains will cover mostly coding exons. Protein-based tools (miniprot, Spaln3, GeMoMa with several references) plus ab initio/RNA-seq prediction are the realistic choice. Per the zebrafish→human data, expect ~60–67% of CDS bases covered from one distant proteome. TOGA2's exon-wise method and splice predictors may push its usable range further; the preprint text that would test this was not accessible (see Gaps).

### Gaps
- Could not get TOGA2 full text (bioRxiv returned 403). Unknown: whether TOGA2 benchmarks against Liftoff, LiftOn, CAT, GeMoMa or miniprot; its stated divergence limits; and whether squamates or a squamate reference are among the 2,162 assemblies.
- No published maximum-divergence figure for Liftoff beyond "same or closely related species". A community skill file quotes "<300 My" for reliable projection, which I could not verify.
- "CAT2" and HAL-based liftover (halLiftover / hal2maf) for annotation: no primary benchmark found in this session.
- MetaEuk and genBlastG: no head-to-head vertebrate benchmark found beyond the qualitative mentions above.

---

## Q2. Published head-to-head comparisons involving TOGA

### Takeaway
The main independent benchmark is Freedman & Sackton 2025 (Genome Research): 12 (final version 14) methods across 21 species. TOGA, BRAKER3 and StringTie were consistent top performers. TOGA had the highest BUSCO in birds and mammals, beat Liftoff in general, but lost to Liftoff and BRAKER3 in distant monocot comparisons. Transfer methods recovered fewer BUSCOs as reference distance grew. LiftOn's paper compares only against Liftoff and miniprot (not TOGA). The TOGA paper compares to Ensembl Compara orthology and to NCBI/Ensembl completeness, not to other projectors.

### Cited Findings
- Design: 12 methods, 21 species (lepidopterans, dipterans, mammals, birds, rosids, monocots). TOGA, BRAKER3 and StringTie were "consistently top performers" on BUSCO recovery, CDS length and false-positive rate. Exception: TOGA was weaker on BUSCO recovery in some monocots. — [Freedman & Sackton 2025, PMC12047660](https://pmc.ncbi.nlm.nih.gov/articles/PMC12047660/)
- Vertebrate sets: mammals (human reference; mouse, dog, macaque) and birds (chicken reference; quail, duck). No reptiles or squamates. — [Freedman & Sackton 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC12047660/)
- TOGA gave the highest BUSCO scores in birds and mammals; HMM-based BRAKER/CGP did better on dipterans, heliconiines and rosids. — [bioRxiv preprint summary](https://www.biorxiv.org/content/10.1101/2024.04.12.589245.full.pdf)
- In two of four monocots, Liftoff beat TOGA. "There was a tendency for liftover methods to recover fewer BUSCOs with increasing divergence from the reference species." The authors attribute this to distance plus the difficulty of plant WGA (rice and Brachypodium vs maize). — [Freedman & Sackton 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC12047660/)
- The authors filtered TOGA output to transcripts that have an orthology class in orthology_classification.tsv. Workflow: [harvardinformatics/GenomeAnnotation/TOGA](https://github.com/harvardinformatics/GenomeAnnotation/tree/master/TOGA) — [Freedman & Sackton 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC12047660/)
- Recommendations (Freedman & Sackton 2025):
  - If a well-annotated close-to-modestly divergent genome exists and protein-coding genes are the goal, use TOGA, and check proteome compleasm to catch WGA or divergence problems.
  - For noncoding and UTRs, consider Liftoff, and/or StringTie if RNA-seq exists.
  - With no TOGA and no RNA-seq, use BRAKER2.
  — [Freedman & Sackton 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC12047660/)
- Companion guide: TOGA outperformed Liftoff, and performance declines with divergence. — [Harvard FAS Informatics guide](https://informatics.fas.harvard.edu/resources/tutorials/how-to-annotate-a-genome)
- TOGA paper (2023) benchmarks:
  - Orthology: recovered 97.6%, 98.9% and 96.5% of Ensembl Compara human orthologs in rat, cow and elephant; same orthology type for >90% of these.
  - Chain sensitivity: sensitive make_lastz_chains-style chains gave 223, 120 and 114 more orthologs (mouse, cow, dog) than UCSC default chains.
  — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- LiftOn vs Liftoff vs miniprot: see Table 3 above. TOGA and CAT were not benchmarked in LiftOn. — [Chao et al. 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC11874971/)
- miniprot vs Spaln2 vs GeMoMa vs GenomeThreader: see Q1. — [Li 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC9869432/). Spaln3 vs miniprot: Spaln3 more accurate at gene level. — [Gotoh et al. 2024](https://pmc.ncbi.nlm.nih.gov/articles/PMC11361809/)
- TOGA2 vs RefSeq: higher gene completeness in mammals, birds, turtles and percomorph fishes. — [TOGA2 preprint record](https://sciety.org/articles/activity/10.64898/2026.06.30.735536)

### Inferences
- No published benchmark directly pits TOGA/TOGA2 against LiftOn, GeMoMa or miniprot on vertebrates at ~100–300 My, and none uses squamates. A user annotating a squamate would have to run their own comparison (e.g. compleasm/BUSCO, PSAURON, junction support from RNA-seq).

### Gaps
- TOGA2 preprint benchmark tables not accessible.
- No 2025–2026 independent benchmark including TOGA2 was found.

---

## Q3. Multi-reference projection and combining projection with de novo prediction

### Takeaway
Multi-reference projection is built into TOGA2 (`integrate`), GeMoMa (GAF filter), and CAT (Cactus multi-genome alignment plus AugustusCGP). The best-documented merge of TOGA with ab initio/RNA evidence is the TOGA paper's EVidenceModeler recipe, with explicit weights. The Freedman & Sackton guidance favors a simpler "base annotation + non-overlapping additions" over union merges.

### Cited Findings
- TOGA paper bat test, EVM (v1.1.1) weights:

  | Evidence | Weight |
  |---|---|
  | Augustus ab initio | 1 |
  | Augustus-CGP and aligned proteins/cDNA | 2 |
  | TOGA (intact, partially intact, uncertain loss; human reference) | 8 |
  | RNA-seq transcripts | 10 |
  | Iso-Seq | 12 |

  EVM ran on 1 Mb chunks with 150 kb overlap. TOGA transcripts were also added back to the final set, and adding TOGA improved BUSCO completeness for six bats. They also tested adding the GenomeThreader-aligned human proteome. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- TOGA2 `integrate` combines annotations from different references; `merge` combines complementary runs. — [hillerlab/TOGA2](https://github.com/hillerlab/TOGA2)
- TOGA paper: pooling human- and mouse-referenced TOGA protein sets was evaluated for completeness against NCBI and Ensembl. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- GeMoMa multi-reference with the GAF filter: redundant predictions from several references are merged and the filter can require multi-reference support. — [Keilwagen et al. 2018](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5975413/)
- Freedman & Sackton guidance:
  - A union of methods creates redundancy; prefer a base annotation plus non-overlapping genes from a second method (bedtools, gene by gene).
  - For the proteome with a close relative available, use StringTie-TransDecoder + TOGA.
  - BRAKER3 output needs heavy filtering of intergenic false positives.
  - Mikado scoring sometimes removed real transcripts and lowered BUSCO.
  — [Harvard FAS guide](https://informatics.fas.harvard.edu/resources/tutorials/how-to-annotate-a-genome); [Freedman & Sackton 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC12047660/)
- BRAKER3 merges GeneMark-ETP and AUGUSTUS with TSEBRA. The group notes that default TSEBRA settings may be too conservative when evidence is sparse. — [BRAKER3, Genome Research 34:769](https://genome.cshlp.org/content/34/5/769)
- Squamate example: Iberolacerta genomes used GeMoMa v1.9 with Podarcis, Lacerta agilis and Zootoca references, then TSEBRA, keeping all GeMoMa and GeneMarkS-T predictions. — [Iberolacerta preprint 2025](https://www.biorxiv.org/content/10.1101/2025.06.04.657811v1.full)
- Squamate example: Zootoca vivipara combined AUGUSTUS (15,637 models) with RNA-seq TransDecoder and GeMoMa (1.4.2) models via EVidenceModeler. — [Zootoca genome, GBE 2020](https://academic.oup.com/gbe/article/12/11/1953/5896527)

### Inferences
- Practical squamate recipe, by analogy with the TOGA bat test: run TOGA2 from the closest well-annotated squamate references and combine with `integrate`. Add miniprot or Spaln3 alignments of a broad vertebrate proteome and BRAKER3 (RNA-seq + OrthoDB), then EVM with projection weighted high (~8) relative to ab initio (1). An alternative is TSEBRA-style "keep all projection models, add non-overlapping de novo".

### Gaps
- No published TOGA2+BRAKER3 merge protocol found, and no VGP-standard projection+de novo recipe documented in sources reached.
- NCBI EGAPx (uses miniprot) and Ensembl's current vertebrate pipeline details not checked in this session.

---

## Q4. Whole-genome alignment tooling relevant to projection

### Takeaway
For TOGA-style projection, use sensitive LASTZ chains: make_lastz_chains (LASTZ → axtChain → RepeatFiller → chainCleaner), now Nextflow-based with optional GPU aligners (KegAlign, "hspz"). LASTZ keeps alignment coverage at high divergence where minimap2 (`asm20`) does not. KegAlign makes LASTZ-level human–mouse alignment feasible in <6 h on one GPU node. Progressive Cactus underlies CAT and AugustusCGP. Minimap2 asm presets suit only ≲several % divergence (same species or same genus).

### Cited Findings
- TOGA chain recipe: LASTZ 1.04.00/1.04.03 with K=2400, L=3000, H=2000, Y=9400 and default matrix → axtChain linearGap=loose → RepeatFiller → chainCleaner (minBrokenChainScore=75000, -doPairs). Chains with score <15,000 are not classified. Pipeline: [make_lastz_chains](https://github.com/hillerlab/make_lastz_chains). — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- make_lastz_chains (current):
  - Nextflow ≥25.04.6 and <26, with Docker or Apptainer.
  - Switched to chaintools at 3.1.0 and psltools at 3.1.5.
  - `--aligner lastz` is the default; `--aligner kegalign` and `--aligner hspz` are GPU options. The GPU gain is largest for many small queries and <1% for whole genomes with hspz.
  - Inputs should be soft-masked (RepeatModeler2 recommended; WindowMasker if LASTZ is slow), with no spaces or dots in scaffold names.
  — [hillerlab/make_lastz_chains](https://github.com/hillerlab/make_lastz_chains)
- KegAlign (Genome Biology, Nov 2025):
  - GPU LASTZ with diagonal partitioning; human/mouse in <6 h on one GPU node "maintaining lastZ-level sensitivity crucial for divergent genomes".
  - Largest speedup for close pairs (human–chimp); little to no gain for human–mouse or human–chicken.
  - Context: a mammal WGA costs ~2,700 CPU-h with LASTZ.
  — [KegAlign, PMC12621372](https://pmc.ncbi.nlm.nih.gov/articles/PMC12621372/)
- Divergence sensitivity: on simulated pairs at 0–40% divergence, LASTZ and LAST kept alignment coverage across all divergence levels (LASTZ slightly better at highest divergence). On hg38–mm39, LASTZ covered "the absolute majority" of human coding exons, more than minimap2 2.28 `-x asm20` and FastGA. Speed on chr1 hg38 vs mm39: LASTZ 208 min, minimap2 36 s, FastGA 1 min 8 s, LAST 24.5 min. — [KegAlign](https://pmc.ncbi.nlm.nih.gov/articles/PMC12621372/)
- minimap2 presets:
  - asm5: average divergence "not much higher than 0.1%", and won't extend into ≥5% divergence;
  - asm10: around 1%;
  - asm20: "around several percent".
  — [minimap2 manual (2.28)](https://lh3.github.io/minimap2/minimap2.html)
- Progressive Cactus: used for CAT and for AugustusCGP in Freedman & Sackton (hal2maf_split.pl). Cost ~2,880 core-h per internal node. — [Fiddes et al. 2018](https://pmc.ncbi.nlm.nih.gov/articles/PMC6028123/); [Freedman & Sackton 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC12047660/)

### Inferences
- Same genus: minimap2 asm10/asm20 (Liftoff uses minimap2 internally) is adequate and fast. ~100 My and beyond: use LASTZ chains (make_lastz_chains with KegAlign if a GPU is available) or Cactus. minimap2-based chains would miss many exons.
- Minigraph-Cactus targets within-species pangenomes and is not appropriate for cross-species projection. This is from background knowledge and was not verified in this session.

### Gaps
- No quantitative exon-coverage figure was extracted for LASTZ vs minimap2 (figure only).
- No ~280 My (e.g. chicken–lizard) chain-coverage benchmark found.

---

## Q5. Tools used for squamate genomes, and how

### Takeaway
In published squamate work found here, homology projection is dominated by GeMoMa (lacertids, Zootoca, anguimorph phylogenomics), usually multi-reference and merged with RNA-seq/ab initio via EVM or TSEBRA. DToL/Sanger squamate assemblies defer to Ensembl annotation. No published squamate TOGA/TOGA2, Liftoff or miniprot annotation study was found in this session, and no squamate reference appears on the TOGA2 UCSC hub page checked.

### Cited Findings
- Iberolacerta (2025 preprint): GeMoMa v1.9 with Podarcis, Lacerta agilis and Zootoca references, merged with TSEBRA. — [bioRxiv 2025.06.04.657811](https://www.biorxiv.org/content/10.1101/2025.06.04.657811v1.full)
- A Current Biology lacertid viviparity study used GeMoMa v1.9 with NCBI references (e.g. Podarcis muralis GCF_004329235.1). — [Current Biology 2026](https://www.cell.com/current-biology/fulltext/S0960-9822(26)00954-1)
- Zootoca vivipara: GeMoMa 1.4.2 + AUGUSTUS + RNA-seq/TransDecoder, combined with EVM. — [GBE 2020](https://academic.oup.com/gbe/article/12/11/1953/5896527)
- Lanthanotus borneensis (Toxicofera paper): all public squamate assemblies were (re)annotated with GeMoMa v1.7.1 from repository annotations for phylogenomics via the GeMoMa-to-Phylogeny wrapper. — [PMC12961865](https://pmc.ncbi.nlm.nih.gov/articles/PMC12961865/)
- Podarcis tiliguerta (DToL/VGP): annotation deferred to the Ensembl pipeline using RNA-seq. — [PMC12511862](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC12511862/)
- Pygopodid geckos (E. quadricolor, S. haddoni, R. doreensis) were annotated with BRAKER3, giving 20,454 / 18,948 / 17,056 genes. — [GBE 2024 evae157](https://academic.oup.com/gbe/article/16/8/evae157/7717631) (via search snippet; not verified in full text)
- TOGA paper cites Roscito et al. 2022 (limbless reptiles, Cell Rep), a Hiller-lab squamate comparative study. Whether it used TOGA was not checked. — [Kirilenko et al. 2023 refs](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)

### Inferences
- For a new squamate, the closest well-annotated squamate references (RefSeq Gnomon annotations such as Podarcis muralis, Anolis, snakes) are within ~100–200 My of most squamates. That is near or beyond TOGA's ≤0.55 subs/neutral-site design regime, so TOGA2 from a same-family reference (e.g. Lacertidae→Lacertidae) is the strongest DNA-projection case. Cross-infraorder references should be backed by protein methods (GeMoMa multi-reference, miniprot/Spaln3). Using chicken or human as reference (~280–320 My) would rely essentially on protein-level methods.

### Gaps
- No squamate-specific benchmark of TOGA/TOGA2 vs GeMoMa/LiftOn/miniprot found.
- Could not confirm whether the TOGA2 2,162-assembly resource includes squamates or a squamate reference.
