# Tollis lab squamate genome project and the wider squamate genome landscape (as of Dec 2026)

Notes for planning a squamate-wide TOGA2 annotation and a possible collaboration with the Hiller lab. NCBI and TimeTree numbers were queried live on 2026-12-10. Scratch query outputs were not kept.

## Q1. What is the Tollis lab squamate genome project?

### Takeaway
The project is an NSF collaborative grant (DEB/EPP "Evolutionary Processes, Systematics & Biodiversity Science") titled "Collaborative Research: The Genomic Basis of Evolutionary Innovations in the Squamate Tree of Life". It runs from 1 Sep 2023 to 31 Aug 2027 and is worth about $1.5 M in total: NAU (Tollis, PI) plus AMNH (Frank Burbrink, PI; Tiago Simões of Princeton, co-PI). The stated aim is whole genomes for more than 90% of living squamate families: 100 newly sequenced species, and more than 200 species in total with existing genomes. I found no public statement of the sequencing technology, assembly level, RNA-seq, annotation method or data-release timing.

### Cited Findings
- NSF award 2323124 (Northern Arizona University, PI Marc Tollis): "Collaborative Research: The Genomic Basis of Evolutionary Innovations in the Squamate Tree of Life". Start 09/01/2023, expiry 08/31/2027, $820,808. Program: Evolutionary Processes, Systematics & Biodiversity Sci (BIO/DEB/EPP). — [NSF Awards API, award 2323124](https://api.nsf.gov/services/v1/awards/2323124.json)
- Sibling award 2323125 at the American Museum of Natural History: PI Frank T. Burbrink, co-PI Tiago R. Simões (simoes@princeton.edu), $679,192, same dates. Together the two awards make the roughly $1.5 M in the NAU press release. — [NSF Awards API, award 2323125](https://api.nsf.gov/services/v1/awards/2323125.json)
- Abstract goals:
  - compile phenotypic data for 370 living and fossil squamate species;
  - "build a database of complete genomes representing >90% of living squamate families";
  - produce "the first whole-genomic squamate tree of life with a precise timeline";
  - correlate genomic and phenomic rates across time to test whether protein-coding or non-coding regulatory changes drive innovations such as mobile snake skulls and body elongation.
  - [NSF award 2323124](https://api.nsf.gov/services/v1/awards/2323124.json)
- NAU press release (27 Sep 2023):
  - $1.5 M NSF-funded.
  - Partners: Princeton and AMNH.
  - Whole-genome data for more than 200 squamate species. Per the search summary of the same release, "the team will sequence the complete genome of 100 species" to reach more than 90% family coverage.
  - Analysis runs on NAU's Monsoon HPC cluster.
  - The release does not mention sequencing technology, annotation or data release.
  - [NAU Review: "Discovering the secrets in a 240M-year-old tree of life"](https://in.nau.edu/news/tollis-squamates/) (also at [news.nau.edu](https://news.nau.edu/?p=70112))
- Outputs credited to award 2323124 so far. None is a genome-release paper.
  - Gable et al. 2024, *GBE* 16:evae157, CR1 retrotransposons in squamates. This paper compared 113 squamate genomes with turtle, crocodilian and bird genomes.
  - Simões, Tollis & Burbrink 2025, *Annu Rev Ecol Evol Syst*, "Origin and Early Evolution of Squamates and Their Kin: From Fossils to Genomes".
  - Nikoonejad Fard & Tollis 2026, *Annu Rev Biomed Data Sci*, comparative oncology.
  - Matthews et al. 2025, *MBE*, mammalian cancer gene copy number.
  - Rubio et al. 2026, *BMC Genomics*, anuran genome size.
  - Sources: [NSF award 2323124 publication list](https://api.nsf.gov/services/v1/awards/2323124.json); [GBE CR1 paper](https://academic.oup.com/gbe/article/16/8/evae157/7717631)
- AMNH award outputs so far are Burbrink phylogeography and recombination-aware phylogenomics papers, for example Burbrink et al. 2025, *TREE*, "Recombination-aware phylogenomics". — [NSF award 2323125](https://api.nsf.gov/services/v1/awards/2323125.json)
- Earlier Tollis review: Gable, Mendez, Bushroe, Wilson, Byars & Tollis 2023, *Genes* 14:1387, "The State of Squamate Genomics".
  - In June 2023 GenBank held 90 squamate assemblies, covering 0.82% of species and 34.7% of families.
  - Missing groups: Dibamidae, scolecophidians, and (until June 2023) amphisbaenids.
  - Recommendations: long reads plus Hi-C or optical maps, haplotype-resolved assemblies, de novo repeat libraries, and a squamate genome consortium comparable to those for birds and mammals.
  - The review does not mention the NSF project.
  - [PMC10379679](https://pmc.ncbi.nlm.nih.gov/articles/PMC10379679/)
- Gila monster genome (Webster et al. 2024, *GBE*):
  - Led by the Melissa Wilson lab at ASU, Arizona.
  - 10X Genomics linked-read draft of a male, annotated with the Comparative Annotation Toolkit (CAT).
  - I could not confirm Tollis's authorship.
  - Tollis was the handling editor of the related *H. charlesbogerti* genome paper (Dyson et al. 2022).
  - [ASU dataset record](https://asu.elsevierpure.com/en/datasets/gila-monster-heloderma-suspectum-genome-assembly-and-annotation/); [PMC9713440](https://pmc.ncbi.nlm.nih.gov/articles/PMC9713440)
- The current chromosome-level Gila monster assembly with a RefSeq annotation (GCF_057233095.1, released 2026-05-06) was submitted by the Milwaukee Public Museum, not NAU. Contig N50 is 316.6 Mb, which means T2T-like contigs. — NCBI Datasets query (taxon 8509, assembly_level=chromosome)

### Inferences
- The Tollis/Burbrink/Simões project is phylogenomics- and macroevolution-driven: a whole-genome tree, rate shifts, and coding vs. regulatory change. A family-spanning, orthology-resolved gene set from TOGA2 is the input such a project needs for its protein-coding arm. That makes it a natural collaboration point with the Hiller lab, since TOGA comes from the Hiller lab. This is inference, not a stated plan.
- The budget is about $820 k at NAU for 100 genomes. That makes 100 VGP-grade (HiFi + Hi-C) chromosome-level assemblies unlikely. Short-read or modest long-read assemblies, possibly from museum tissues, are more plausible. This is inference only; no technology is stated.
- The 2023 Tollis review used 91 public assemblies and the 2024 CR1 paper used 113. "More than 200 species" probably means the roughly 100 new genomes plus public ones.

### Gaps
- Not found in any public source:
  - sequencing technology (HiFi, ONT or Hi-C);
  - whether assemblies will be chromosome-level;
  - RNA-seq generation;
  - the annotation method planned;
  - the BioProject accession;
  - a data release date for the 100 new genomes.
- An NCBI Datasets text search for "Northern Arizona" in Squamata returned no assemblies. Either NAU-submitted squamate genomes are not yet public, or they were submitted under another name or umbrella project. Not verified.
- I could not reach the Tollis lab website or Google Scholar within this pass. Tollis-led Sceloporus or Anolis genome papers from 2022–2026 were not checked.

## Q2. Other squamate-scale genome efforts and main players

### Takeaway
No formal squamate-wide consortium exists. Chromosome-level squamate genomes come mainly from:
- the Wellcome Sanger Institute / Darwin Tree of Life and ERGA (European lacertids, vipers, Natrix);
- VGP (deep lineages: *Dibamus*, *Rhineura*, *Bradypodion*, elapids);
- a few US museum and university groups (Milwaukee Public Museum, UCLA/CCGP, NC State);
- BGI and Chinese academies.

Two 2025–2026 comparative studies show what squamate-wide orthology currently looks like:
- Salve, Sonal & Vijay 2026 (*BMC Biology*, 261 genomes, IISER Bhopal);
- Xie, Hunter, Smout, Gaggiotti & Elmer 2025 (bioRxiv, 141 genomes, Glasgow).

### Cited Findings
- Salve BG, Sonal H, Vijay N. "Chromosomal rearrangements and segmental deletions contribute to gene loss in squamates". *BMC Biology* 24:72, published 13 Feb 2026; preprint bioRxiv 10.1101/2025.07.03.663111. — [PMC13005343](https://pmc.ncbi.nlm.nih.gov/articles/PMC13005343/); [Springer](https://link.springer.com/article/10.1186/s12915-026-02540-8)
  - Genomes: 261 chromosome- or scaffold-level squamate assemblies. Only 77 met VGP/EBP standards (contig N50 > 1 Mb and scaffold N50 > 10 Mb). The pilot used the 30 RefSeq-annotated squamates.
  - Method: human protein-coding genes (20,595) as the query set, chicken as the mapping and alignment reference, and outgroups frog, alligator, chicken, turtle and human.
  - Results: 53 genes unretrieved in squamates (IL34, STAP1, LAPTM5, TNIP2 and others). 36 were attributed to segmental deletion and 17 to rearrangement.
  - Code: GitHub CEGLAB-Buddhabhushan/Missing_genes_in_squamata.
- Conflict on TOGA use: a search-engine summary and the Springer community blog describe TOGA as used for annotation-independent detection of frame-disrupting changes. My fetch of the first ~100k characters of the PMC full text found no mention of TOGA. The methods may use TOGA only for part of the work. Check the methods before citing it as a TOGA study. — [Springer Nature community blog by N. Vijay, 27 Feb 2026](https://communities.springernature.com/posts/looking-for-what-isn-t-there-exploring-gene-loss-in-squamate-lineages); [PMC13005343](https://pmc.ncbi.nlm.nih.gov/articles/PMC13005343/)
- Xie H, Hunter D, Smout JL, Gaggiotti OE, Elmer KR (University of Glasgow), "Convergent molecular evolution of viviparity across squamate reptiles", bioRxiv 10.1101/2025.09.26.678543 (v1, 28 Sep 2025).
  - 141 squamate genomes, 42 of them viviparous, spanning more than 18 transitions; 14,096 protein-coding genes tested for convergent selection.
  - The bioRxiv API showed no journal publication.
  - The abstract does not name the orthology or annotation method. The full text returned 403, so TOGA use is unconfirmed here.
  - [bioRxiv API record](https://api.biorxiv.org/details/biorxiv/10.1101/2025.09.26.678543)
- Gable et al. 2024 (Tollis lab) built a 113-squamate-genome dataset for CR1 analysis. Elsewhere, I found Colston/Pirro/Pyron's "101 species of reptiles" short-read genomes (a separate group). — [GBE evae157](https://academic.oup.com/gbe/article/16/8/evae157/7717631); [NAU-related search result](https://par.nsf.gov/biblio/10253395)
- Top submitters of the 251 chromosome-level Squamata assemblies (NCBI Datasets, 2026-12-10):

  | Submitter | Assemblies |
  |---|---|
  | Wellcome Sanger Institute | 42 |
  | North Carolina State University (one *Spondylurus*/*Mabuya* skink BioProject, PRJNA1039818) | 40 |
  | Vertebrate Genomes Project | 36 |
  | BGI ("Sequencing and assembly of 19 gecko species") | 17 |
  | Milwaukee Public Museum | 11 |
  | UCLA | 7 |
  | CNAG | 5 |

  The rest are mainly Chinese institutes, AusARG/BioPlatforms Australia, CSIRO, and US universities (UT Arlington, LSU, Auburn, Buffalo). — NCBI Datasets v2 `genome/taxon/8509/dataset_report?filters.assembly_level=chromosome`
- VGP has filled deep gaps:
  - *Dibamus* cf. *smithi* (GCA_046126825.1 / GCA_046126795.1, 2024, contig N50 18–26 Mb), the only Dibamidae assemblies in NCBI;
  - *Rhineura floridana* (GCF_030035675.1);
  - *Bradypodion pumilum* (2025).
  - NCBI Datasets query (taxon Dibamidae, 8509)
- VGL now produces RefSeq-style annotations for European lacertids and vipers: 10 *Podarcis* species, *Vipera berus*, *V. ursinii* and *Natrix helvetica* list "Vertebrate Genome Laboratory" as annotation provider (2025). — NCBI Datasets RefSeq query

### Inferences
- Likely overlap with a Tollis 100+ project: both target family-level breadth. Public VGP, DToL and MPM chromosome-level assemblies already cover many families, so Tollis's new genomes are probably aimed at families still lacking assemblies. These include scolecophidians, many gekkotan, scincid and gymnophthalmid families, and amphisbaenids beyond *Rhineura*. This is inference.
- The NC State *Spondylurus* set (40 assemblies released 2024–2026) is a population or species-complex dataset. Its contig N50 is about 200 Mb, equal to scaffold N50, which suggests reference-guided or gap-free pseudo-chromosomes. It is redundant for a squamate-wide TOGA2 run; use one per species at most. This is inference from NCBI statistics only.
- The Vijay lab (IISER Bhopal) and the Elmer lab (Glasgow) are the groups most actively doing squamate-wide orthology right now. They are potential users or competitors for a TOGA2 squamate resource.

### Gaps
- Not checked in this pass:
  - SqCL (squamate UCE/AHE probe set; Singhal et al. 2017) and the status of a "squamate whole-genome phylogenomics" paper by Title, Burbrink, Simões or others;
  - EBP, ERGA and DToL reptile target lists;
  - Chinese reptile-genome consortium announcements.
- I could not confirm whether Xie et al. 2025 used TOGA.

## Q3. Chromosome-level and RefSeq-annotated squamate assemblies (NCBI Datasets, Squamata taxid 8509, queried 2026-12-10)

### Takeaway
NCBI holds:
- 421 reference squamate assemblies in total;
- 251 chromosome-level assemblies, from 139 unique species (207 GCA + 44 GCF);
- 47 RefSeq (GCF) assemblies, about 41 of them chromosome-level and annotated.

Every major clade now has at least one chromosome-level assembly, including Dibamia via VGP *Dibamus*. RefSeq annotation is missing for Dibamia, and is thin in Scincoidea and Anguimorpha.

### Cited Findings
All findings in this section come from the NCBI Datasets v2 API (`/genome/taxon/8509/dataset_report`).
- Chromosome-level assemblies: total_count = 251, unique organisms = 139. By release year: 2019: 8; 2021: 8; 2022: 10; 2023: 22; 2024: 45; 2025: 45; 2026 (to Dec 10): 109.
- RefSeq assemblies: total_count = 47. Annotation providers are NCBI RefSeq and the Vertebrate Genome Laboratory.
- RefSeq candidates by clade (accession, annotation date). Assemblies are chromosome-level unless marked otherwise.
  - **Gekkota:**
    - *Eublepharis macularius* GCF_028583425.1 (2023)
    - *Euleptes europaea* GCF_029931775.1 (2023)
    - *Heteronotia binoei* GCF_032191835.1 (2023)
    - *Paroedura picta* GCF_049243985.1 (2025)
    - *Sphaerodactylus townsendi* GCF_021028975.2 (2022)
    - *Gekko japonicus* GCF_001447785.1 (scaffold, 2016)
  - **Scincoidea:**
    - *Tiliqua scincoides* GCF_035046505.1 (2024)
    - *Hemicordylus capensis* GCF_027244095.1 (2023; Cordylidae)
  - **Lacertoidea:**
    - *Lacerta agilis* GCF_009819535.1 (2020)
    - *Zootoca vivipara* GCF_965207765.1 (2026)
    - 11 *Podarcis* species, 2023–2025, among them *P. muralis* GCF_964188315.1 and *P. raffonei* GCF_027172205.1
    - *Rhineura floridana* GCF_030035675.1 (2023; Amphisbaenia)
  - **Iguania:**
    - *Anolis carolinensis* GCF_035594765.1 (2024, rAnoCar3.1)
    - *Anolis sagrei* GCF_037176765.1 (2024)
    - *Sceloporus undulatus* GCF_019175285.1 (2021; contig N50 only 75 kb)
    - *Sceloporus occidentalis* GCF_023333645.1 (annotated 2026-10, scaffold-level in RefSeq; a newer chromosome-level GCA_023333645.2 was released 2026-11-30)
    - *Pogona vitticeps* GCF_051106095.1 (2025)
  - **Anguimorpha:**
    - *Heloderma suspectum* GCF_057233095.1 (2026, contig N50 317 Mb)
    - *Elgaria multicarinata webbii* GCF_023053635.1 (2024)
    - *Varanus komodoensis* GCF_004798865.1 (scaffold, 2021)
  - **Serpentes:**
    - *Python bivittatus* GCF_059951505.1 (2026, listed as contig-level with N50 57 Mb)
    - *Candoia aspera* GCF_035149785.1
    - *Thamnophis elegans* GCF_009769535.1
    - *Thamnophis sirtalis* GCF_051295495.1 (scaffold)
    - *Pantherophis guttatus* GCF_059756535.1 (2026)
    - *Ahaetulla prasina* GCF_028640845.1
    - *Erythrolamprus reginae* GCF_031021105.1
    - *Natrix helvetica* GCF_964273705.1
    - *Notechis scutatus* GCF_049901735.1 (2026)
    - *Pseudonaja textilis* GCF_049901715.1 (2026)
    - *Crotalus viridis* GCF_059756665.1 (2026-11)
    - *Vipera berus* GCF_964194415.1
    - *Vipera ursinii* GCF_947247035.1
    - *Crotalus tigris* (contig)
    - *Protobothrops mucrosquamatus* (scaffold)
    - *Pituophis catenifer annectens* (scaffold)
  - **Dibamia:** no RefSeq annotation. Chromosome-level GCA only: *Dibamus* cf. *smithi* GCA_046126825.1 / GCA_046126795.1 (VGP, 2024).
- Other chromosome-level, non-RefSeq assemblies useful for clade gaps:
  - *Xantusia vigilis*: MPM 2025 GCA_051940855.1, contig N50 121 Mb.
  - *Anniella stebbinsi*: UCLA 2026, GCA_051312515.2, contig N50 121 Mb.
  - *Shinisaurus crocodilurus*: GCA_021292165.1, 2021.
  - *Chamaeleo calyptratus*: GCA_043643385.1, 2024.
  - *Bradypodion pumilum*: VGP, GCA_047715955.2, 2025.
  - *Varanus acanthurus*: GCA_050042745.1, 2025.

### Inferences
Candidate TOGA2 reference set, one or two per clade, chosen for annotation quality and contiguity:
- **Iguania:** *Anolis carolinensis* (rAnoCar3.1).
- **Lacertoidea:** *Podarcis muralis* or *Lacerta agilis*.
- **Scincoidea:** *Tiliqua scincoides*.
- **Gekkota:** *Eublepharis macularius* or *Paroedura picta*.
- **Anguimorpha:** *Heloderma suspectum* (near-T2T, RefSeq 2026).
- **Serpentes:** *Pantherophis guttatus*, *Notechis scutatus* or *Python bivittatus*.
- **Dibamia:** no annotated reference exists. Dibamia would have to be a query only, or receive a de novo or projected annotation first.

Further notes:
- Gekkota versus the rest of Squamata is about 200 Myr (see Q4), so a gekkotan reference is needed for good gekkotan sensitivity.
- Human or chicken references at about 320 Myr are probably too distant for high sensitivity on their own. That is the setup Salve et al. used, which may contribute to their "unretrieved" genes.
- Counts from the Datasets API include GCA and GCF twins and haplotype assemblies. The 139 unique species is the meaningful number.

### Gaps
- I did not compute family-level coverage of the 139 chromosome-level species, because the dataset report lacks lineage. An NCBI Taxonomy join is needed.
- I did not separate "chromosome" from "complete genome" assembly levels. A complete-genome filter was not run.

## Q4. Divergence times among major squamate clades

### Takeaway
TimeTree 5 (public API, precomputed medians) places the deepest split, Gekkota versus other squamates, at about 200 Ma. Scincoidea versus Lacertoidea is about 180 Ma, Lacertoidea versus Toxicofera about 173 Ma, and the Iguania / Anguimorpha / Serpentes splits about 160–162 Ma. Every major clade is therefore separated by roughly 160–200 Myr. One TOGA2 reference per major clade is the minimum sensible spacing, plus within-Serpentes and within-Gekkota references.

### Cited Findings
| Pair | Lineages | TimeTree median (Ma) | 95% CI (Ma) | Studies |
|---|---|---|---|---|
| *Gekko japonicus* – *Anolis carolinensis* | Gekkota vs Unidentata | 200.1 | 191.6–208.7 | 36 |
| *Gekko japonicus* – *Podarcis muralis* | Gekkota vs Unidentata | 200.1 | — | — |
| *Podarcis muralis* – *Tiliqua scincoides* | Lacertoidea vs Scincoidea | 179.9 | 173.5–186.4 | 42 |
| *Anolis carolinensis* – *Podarcis muralis* | Toxicofera vs Lacertoidea | 172.9 | 166.3–179.4 | 37 |
| *Anolis carolinensis* – *Python bivittatus* | — | 162.2 | 155.1–169.4 | 46 |
| *Varanus komodoensis* – *Python bivittatus* | — | 162.2 | — | — |
| *Anolis carolinensis* – *Varanus komodoensis* | — | 159.7 | 149.3–170.1 | 23 |

- All pairs above come from the [TimeTree API pairwise endpoint](https://timetree.org/api/pairwise/146911/28377) (e.g. /api/pairwise/146911/28377), queried 2026-12-10.
- Older single-study estimates (source table not identified): crown Squamata about 193 Ma (176–213), crown Gekkota about 76 Ma (52–101), crown Serpentes about 110 Ma (81–137). — [PMC4016551 table T3](https://pmc.ncbi.nlm.nih.gov/articles/PMC4016551/table/T3)
- Total-evidence dating supports a Jurassic rather than Late Triassic origin of crown squamates. — [Royal Society Open Science 2023, via search result](https://pmc.ncbi.nlm.nih.gov/articles/PMC10565374)

### Inferences
- Toxicofera (Iguania + Anguimorpha + Serpentes) splits within about 3 Myr, at 159–162 Ma. That is a near-polytomy, so an *Anolis* reference sits at about the same distance from snakes as from *Varanus*.
- Snake crown age (about 100–110 Ma) and gekkotan crown age (about 76–100 Ma) are large enough to justify two references per clade: for example, booid/pythonid plus colubroid in Serpentes, and eublepharid plus gekkonid in Gekkota.

### Gaps
- Dibamia placement (sister to Bifurcata, or to all other squamates) and its age were not queried. TimeTree returned "no molecular data" for one taxon ID tried (taxid 8504, which may not be a valid TimeTree query).
- I did not find a 2024–2026 whole-genome dated squamate tree. The Tollis/Burbrink/Simões project promises one, but it is not yet published.
