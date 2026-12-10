# Evidence-based, ab initio and deep-learning eukaryotic gene annotation pipelines for a new squamate genome (state as of Dec 2026)

Scope: structural annotation pipelines and QC. Liftover/TOGA is out of scope (another researcher covers it). This round used about 20 tool calls. Some sub-questions (Mikado, EVM 2.x, PASA, TAMA, funannotate versions, eggNOG-mapper, compleasm, sauropsida_odb12) were not verified with sources and are listed under Gaps.

## BRAKER3 / BRAKER2 / GALBA: versions, vertebrate benchmarks, known problems

### Takeaway
BRAKER3 (RNA-seq + proteins; GeneMark-ETP + AUGUSTUS + TSEBRA) is the most accurate fully automated evidence-based pipeline in independent and author benchmarks. On large vertebrate genomes it gains most over BRAKER1/2, but it is slow (tens of CPU-hours per Gb) and tuned for precision rather than sensitivity. When only proteins are available, the authors recommend GALBA (miniprot + AUGUSTUS) rather than BRAKER2 for large vertebrate genomes.

### Cited Findings
- BRAKER3 paper: Gabriel, Brůna, Hoff, Ebel, Lomsadze, Borodovsky, Stanke. Genome Research 34(5):769–777, June 2024, doi:10.1101/gr.278090.123. BRAKER3 combines GeneMark-ETP, AUGUSTUS and TSEBRA. Required inputs are the genome, short-read RNA-seq and a protein database. — [PubMed](https://pubmed.ncbi.nlm.nih.gov/38866550/); [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC10312602/)
- Benchmark of 11 species, including 3 vertebrates: chicken (*Gallus gallus*), mouse and zebrafish. No squamate or other reptile was included. — [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC10312602/)
- On large, complex genomes, BRAKER3 raised transcript-level F1 by about 20 percentage points on average over BRAKER1/BRAKER2. Chicken showed the largest gain: gene F1 up 55 points and transcript F1 up 48 points over TSEBRA-combined BRAKER1+BRAKER2. — [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC10312602/)
- Against Funannotate (8 species), BRAKER3 averaged +10.2 exon, +25.9 gene and +21.6 transcript F1 points. Funannotate beat MAKER2 by only 2.2, 3.8 and 4.4 points. Funannotate failed on mouse and MAKER2 failed on zebrafish, so both were dropped from that comparison. — [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC10312602/)
- Runtime ranged from 5 h 37 min (*Arabidopsis*) to 64 h 16 min (mouse). The authors' regression is runtime (h) ≈ 1.8 + 2.1 × (genome size in 100 Mb) + 3.1 if a large protein DB is used. That predicts roughly 40 h for a 1.8 Gb squamate genome. — [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC10312602/)
- Stated limitations:
  - BRAKER3 cannot run without RNA-seq; for protein-only input use BRAKER2, or GALBA for large vertebrate genomes.
  - Accuracy drops for weakly expressed transcripts.
  - Only protein-coding genes are predicted; no lncRNAs.
  - Single-exon genes are less accurate.
  - Start-codon F1 is about 70% vs about 76% for stop codons.
  - It favours precision: in large genomes AUGUSTUS alone was 6.6 BUSCO points more complete, while BRAKER3 was 30.5 points more precise.
  - The paper does not discuss UTRs.
  - [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC10312602/)
- BUSCO completeness of BRAKER3 output: 96% on well-annotated compact genomes and 83.6% on well-annotated large genomes (the group that includes the vertebrates). — [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC10312602/)
- In the Tiberius 2024 mammal benchmark (human, cow, beluga), mean F1 was:

  | Method | Exon F1 | Gene F1 |
  |---|---|---|
  | BRAKER3 | 83.2 | 53.7 |
  | GALBA | 86.2 | 41.8 |
  | BRAKER2 | 48.7 | 14.9 |

  BRAKER3 took 48:53 h on average (48 CPU threads). — [Tiberius, Bioinformatics 2024 (PMC)](https://pmc.ncbi.nlm.nih.gov/articles/PMC11645249/)
- GALBA: Brůna et al., BMC Bioinformatics 24:327 (Aug 2023). AUGUSTUS is trained on the best miniprot alignment per locus, scored by miniprothint. The authors report it is "particularly strong in the annotation of large vertebrate genomes". They argue that because miniprot handles vertebrate-sized genomes without problems, GALBA overcomes "the main shortcoming of BRAKER2 in terms of accuracy in large genomes". — [PMC10472564](https://pmc.ncbi.nlm.nih.gov/articles/PMC10472564/)
- A 2024 "route map" preprint from the same group explains when to use BRAKER, GALBA or TSEBRA. — [arXiv 2403.19416](https://arxiv.org/html/2403.19416v1)

### Inferences
- For a squamate genome with short-read RNA-seq, BRAKER3 is the reference evidence-based baseline. Without RNA-seq, GALBA with a sauropsid/vertebrate protein set should beat BRAKER2, which collapses on large vertebrate genomes (gene F1 about 15 in mammals).
- BRAKER2's weakness on large genomes, and the poorer results on "large" genomes generally, are consistent with long introns and repeat-rich, GC-heterogeneous vertebrate genomes. However, no source fetched here explicitly analyses GC-rich regions or long introns as failure modes. Treat this as plausible, not demonstrated.
- BRAKER3's single-best-isoform, CDS-focused, precision-biased output means UTRs and isoforms must come from elsewhere, for example long-read transcripts plus PASA or Mikado.

### Gaps
- Exact current BRAKER (v3.0.x) and GALBA release numbers as of Dec 2026 were not checked on GitHub.
- No squamate-specific BRAKER3 benchmark was found. The chicken per-species absolute F1 values are in supplementary tables I did not access.
- No source fetched explicitly documents GC-rich or long-intron failure modes.

## NCBI EGAPx and the RefSeq Eukaryotic Genome Annotation Pipeline (Gnomon): status 2026, taxa, how NCBI annotates reptiles

### Takeaway
EGAPx (current Docker tag ncbi/egapx:1.0.1, late 2025) is the user-runnable version of NCBI's Gnomon-based pipeline. It explicitly supports Sauropsida and was tested on a 1.7 Gb snake genome. It takes the genome, a taxid and RNA-seq (short and/or long reads), picks protein sets and HMMs from the taxid, and produces GenBank-submission-ready output with BUSCO. RefSeq's in-house pipeline (v10.6, June 2026) now selects protein evidence automatically "using the same logic as EGAPx".

### Cited Findings
- **Inputs and settings**
  - Required: genome FASTA and NCBI taxid. Short-read RNA-seq is "highly recommended", from SRA or local files. Long reads (PacBio/ONT) are accepted as local FASTA/FASTQ (not BAM) or SRA runs.
  - Protein alignment uses miniprot by default (10 protein sets); ProSplign is optional. Custom proteins can be added via `additional_proteins`.
  - rRNA is predicted via Rfam by default; tRNAscan and cmsearch are optional.
  - Prior repeat masking is not required. FCS contamination screening is recommended.
  - [ncbi/egapx GitHub](https://github.com/ncbi/egapx)
- **Supported taxa**: Chordata (Mammalia, Sauropsida, Actinopterygii, other vertebrates, tunicates), several arthropod orders, Echinodermata, Mollusca, Cnidaria, monocots and eudicots.
  - Amphibians are not listed.
  - Fungi, protists and nematodes are out of scope.
  - Unsupported taxa cause pipeline failure.
  - [ncbi/egapx GitHub](https://github.com/ncbi/egapx)
- **Compute**
  - Runs on Docker or Singularity under Nextflow 23.10.1, on AWS Batch, SLURM/UGE, or one r6a.4xlarge (32 CPU, 256 GB RAM).
  - Tested examples: a 1.7 Gb snake genome with 15 short-read SRA runs, and a 3 Gb human genome with 10 runs.
  - Reported cost: chicken (1.1 Gb, 10 short-read + 10 long-read runs) took 425 CPU-h and about 5.5 h wall clock.
  - [ncbi/egapx GitHub](https://github.com/ncbi/egapx)
- **Method**: Gnomon first chains protein and RNA alignments into models, then adds HMM ab initio predictions mainly to complete partial models. Per-model ab initio percentage is reported, and the best models have 0% ab initio. — [ncbi/egapx GitHub](https://github.com/ncbi/egapx)
- **Outputs**: ASN.1, GFF3, GTF, FASTA (CDS, transcripts, proteins), BUSCO (protein mode on the longest isoform, lineage picked from taxid), MultiQC report, and submission files. Functional names come from model type, quality and orthology. — [ncbi/egapx GitHub](https://github.com/ncbi/egapx)
- **Caveats**
  - The pipeline fails if about 5% or more of models have prokaryote/virus best hits.
  - More than 10% of protein-coding genes with major corrections suggests the assembly needs polishing.
  - Organelle annotation is unreliable.
  - The README states that SAST found "a small number of verified buffer overrun security vulnerabilities".
  - [ncbi/egapx GitHub](https://github.com/ncbi/egapx)
- **RefSeq pipeline release history**
  - 10.3 (20 Jun 2024): automatic max intron length; expression counts; Diamond; BUSCO 5.7.1.
  - 10.4 (29 May 2025): fastp adapter trimming.
  - 10.5 (21 Aug 2025): better long-read alignment for large read sets; readthrough separation; better lncRNA and processed-pseudogene annotation; BUSCO lineage chosen by taxid.
  - 10.6 (1 Jun 2026): automated protein evidence selection "using the same logic as EGAPx"; improved start codons and selenoproteins; ortholog info added to GFF3/GTF.
  - [NCBI release notes](https://www.ncbi.nlm.nih.gov/refseq/annotation_euk/release_notes/)
- **RefSeq core design**: Splign/ProSplign alignments plus Gnomon HMM prediction. Curated RefSeq transcripts take precedence over overlapping Gnomon models with the same splice pattern. — [NCBI EGAP process](https://ncbi.nlm.nih.gov/refseq/annotation_euk/process)

### Inferences
- NCBI annotates reptile genomes with the same Gnomon/EGAP workflow as other vertebrates: taxid-chosen protein sets, SRA RNA-seq including long reads, ab initio fill-in, and orthology-based naming. EGAPx brings this to user-run squamate assemblies, and the snake test case suggests squamate HMMs and protein sets exist.
- EGAPx is relatively cheap. The chicken figure (about 425 CPU-h) is in the same range as BRAKER3, but EGAPx also produces UTRs, lncRNAs, names and submission-ready output, which BRAKER3 does not.

### Gaps
- EGAPx version numbering after 1.0.1 and an exact release date were not confirmed.
- I did not retrieve a list of squamate species with RefSeq annotations, nor their BUSCO scores, from the NCBI status pages.

## Ensembl gene annotation (vertebrate pipeline; Rapid Release / DToL / ERGA / EBP)

### Takeaway
Ensembl annotates biodiversity genomes on its Rapid Release site, refreshed about every two weeks, using re-engineered versions of its Gene Annotation System. It has used BRAKER-based annotations for some non-vertebrate (e.g., DToL insect) assemblies. Details of the newer lightweight Ensembl pipeline ("anno") could not be verified this round.

### Cited Findings
- Ensembl Rapid Release serves newly sequenced biodiversity genomes and is updated every two weeks. It was "crucial for the timely release of annotations" for projects such as Darwin Tree of Life, with >1700 annotations from >1000 species. — [Ensembl 2024 (NAR)](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10767893/)
- As a DToL partner, Ensembl annotates protein-coding and ncRNA gene structures with re-engineered Gene Annotation System versions, optimised for vertebrates and for other groups. — [Ensembl DToL project page](https://projects.ensembl.org/darwin-tree-of-life)
- The Sanger Tree of Life download pipeline lists annotation methods on Rapid Release as `ensembl` (Ensembl's own pipeline), `braker` (BRAKER2) and `refseq`. Its example is a 2022_03 BRAKER annotation of a moth. — [Sanger ToL ensemblgenedownload](https://pipelines.tol.sanger.ac.uk/ensemblgenedownload)

### Inferences
- For vertebrates such as squamates, Ensembl's own evidence pipeline (protein and RNA-seq alignment based) is used rather than BRAKER. BRAKER was used mainly for non-vertebrates. This is moderately supported by the method list above.

### Gaps
- The Ensembl vertebrate annotation help page (ensembl.org/help/articles/vertebrate-genome-annotation) returned no body text.
- The `ensembl-anno` repository and the current 2025–2026 pipeline composition were not verified: whether it uses minimap2 for long reads, StringTie/Scallop, GenBlast/miniprot, and what BUSCO thresholds it applies. A follow-up should read the Ensembl GitHub (ensembl-anno, ensembl-genes) and the Ensembl 2025/2026 NAR database papers.

## MAKER and funannotate (older pipelines)

### Takeaway
MAKER2/3 and funannotate are still used and cited, but in BRAKER3's benchmark both lagged it by about 20–26 gene-F1 points. Each also failed on a vertebrate test genome (Funannotate on mouse, MAKER2 on zebrafish), so neither is the recommended first choice for a squamate genome.

### Cited Findings
- On *Drosophila*, MAKER2 took 2.1 h with a small protein DB and 16 h with a large one; BRAKER3 took 3.5 h and 2.5 h respectively. — [BRAKER3 PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC10312602/)
- The accuracy gaps and the vertebrate failures are documented in the BRAKER3 benchmark (see the BRAKER3 section). — [BRAKER3 PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC10312602/)

### Inferences
- Funannotate is a wrapper (PASA, EVM, AUGUSTUS and others) designed mainly for fungi. MAKER's main remaining value is iterative evidence integration and AED scores. For vertebrates, EGAPx, BRAKER3 and Tiberius-based routes are more accurate and better maintained. This is my assessment, not benchmarked beyond BRAKER3's paper.

### Gaps
- Current MAKER and funannotate versions and 2025–2026 maintenance status were not checked.

## Deep-learning ab initio predictors: Helixer, Tiberius, ANNEVO and others; do they work for reptiles?

### Takeaway
Tiberius (Gaius-Augustus; v2.0.0, April 2026) is the most accurate ab initio predictor in published benchmarks. Since v2 it ships a Vertebrata model (not Sauropsida-specific) alongside the Mammalia model, and it runs a vertebrate genome in about 1–2 h on a GPU. In mammals its gene F1 matches or beats evidence-based BRAKER3. In non-mammalian vertebrates, BRAKER3 still leads by about 19 gene-F1 points. Helixer (Nature Methods 2025; vertebrate_v0.3_m_0080 model) and ANNEVO (Nature Methods 2026) run out of the box on reptiles but are less accurate. All three predict one isoform per locus.

### Cited Findings
- **Tiberius v1** (Gabriel et al., Bioinformatics 40(12):btae685, 2024). It combines CNN, LSTM and a differentiable HMM layer and was trained on 37 mammal assemblies. On human, cow and beluga, mean F1 was:

  | Method | Exon F1 | Gene F1 |
  |---|---|---|
  | Tiberius ab initio | 89.7 | 55.1 |
  | Tiberius de novo, with ClaMSA comparative input (human) | 92.6 | 65.5 |
  | BRAKER3 | 83.2 | 53.7 |
  | Helixer | 72.9 | 19.3 |
  | AUGUSTUS | 67.3 | 12.4 |

  Runtime: Tiberius 1:39 h on GPU, Helixer 8:54 h, BRAKER3 48:53 h. — [PMC11645249](https://pmc.ncbi.nlm.nih.gov/articles/PMC11645249/)
- The mammal-trained Tiberius model also stayed strong on chicken, and on zebrafish at exon level only. Numbers are given only in Fig. 4. — [PMC11645249](https://pmc.ncbi.nlm.nih.gov/articles/PMC11645249/)
- **Tiberius multi-clade** (Gabriel et al. 2026, bioRxiv doi:10.64898/2026.04.24.720536, posted 28 Apr 2026). Search results also show a Scientific Reports article page (s41598-026-79789-0), but I did not verify it. New models cover Mesangiospermae, Fungi, Vertebrata, Insecta, Chlorophyta and Bacillariophyta.
  - Benchmark: 33 test species. Tiberius beat Helixer by 12–37 gene-F1 points per clade and ANNEVO by 10–22. Gains over Helixer were largest in Mammalia and non-mammalian Vertebrata.
  - Mean runtimes: Tiberius 26 min, ANNEVO 30 min, Helixer 178 min, BRAKER3 2170 min.
  - Fairness caveat: Helixer had 17 of the 33 test species in its training/validation data; Tiberius had none.
  - [PMC13142403](https://pmc.ncbi.nlm.nih.gov/articles/PMC13142403/); [bioRxiv v3](https://www.biorxiv.org/content/10.64898/2026.04.24.720536v3.full)
- In that multi-clade benchmark, BRAKER3 (RNA-seq + proteins) still beat Tiberius by about 12 gene and 9 transcript F1 points overall. In non-mammalian Vertebrata the gap was about 19 (gene) and 15 (transcript) points; exon level was similar. Tiberius predicts one isoform per locus and no UTRs. — [PMC13142403](https://pmc.ncbi.nlm.nih.gov/articles/PMC13142403/)
- **Tiberius GitHub (v2.0.0, April 2026)**:
  - Models: Mammalia, Vertebrates, Insecta, Angiosperms, Fungi, Diatoms, Chlorophyta. No Sauropsida-specific model.
  - About 30% faster than v1. Needs ≥8 GB GPU memory; CPU mode is "significantly slower".
  - Unmasked models are recommended as the safer default. Repeat-rich genomes may yield too few genes, so hardmasking is suggested.
  - Evidence (RNA-seq, IsoSeq, protein) is integrated via the separate Nextflow pipeline "Paludamentum".
  - [Tiberius GitHub](https://github.com/Gaius-Augustus/Tiberius)
- An independent comparison on *Camelina sativa* (JOBIM 2026 slides): ANNEVO and Tiberius beat Helixer, with a slight edge to Tiberius. Helixer predicted "numerous short and aberrant exons". — [JOBIM 2026 slides](https://pepi-ibis.inrae.fr/sites/pepi-ibis/files/PoleAnnotationGenome/JOBIM2026/05_JOBIM2026_Legeai-Chathuant.pdf)
- **Helixer** (Holst et al., Nature Methods 2025, doi:10.1038/s41592-025-02939-1; original Stiehler et al., Bioinformatics 2020).
  - Latest release 0.3.8. The vertebrate model `vertebrate_v0.3_m_0080.h5` dates from Dec 2022.
  - Recommended vertebrate subsequence length is 213,840 bp, with overlap offset 106,920.
  - Needs an 8–11 GB NVIDIA GPU.
  - Labels each base as intergenic, UTR, CDS or intron, so it does predict UTRs. It was not trained on introns shorter than about 20 bp.
  - [Helixer GitHub](https://github.com/weberlab-hhu/Helixer)
- Helixer's own press release (Jülich, 26 Jan 2026) says Helixer performs notably better for plants and concedes Tiberius is better for mammals. — [FZ Jülich](https://www.fz-juelich.de/en/news/archive/press-release/2026/ai-tool-helixer)
- **ANNEVO** (Zhang … Ning, Ye; Nature Methods 23:740–748, April 2026). A mixture-of-experts genomic language model with five clade-group models, benchmarked on 566 species, reported as comparable to state-of-the-art annotation pipelines. — [Springer Nature community post](https://communities.springernature.com/posts/closing-the-annotation-gap-with-annevo); [Research Square preprint](https://sciety.org/articles/activity/10.21203/rs.3.rs-6402260/v1)
- **Vipsania** (bioRxiv, Aug 2026), an unsupervised deep gene finder. Versus Tiberius, it was 3.8 points lower in locus F1 on species in Tiberius' training set, but 5.9 points higher on species Tiberius was not trained on. — [Vipsania bioRxiv](https://www.biorxiv.org/content/10.64898/2026.08.26.747235v1.full.pdf)

### Inferences
- For a squamate genome, Tiberius' Vertebrata model is the strongest ab initio option and should work out of the box. Squamates are neither mammals nor necessarily in its training set, and the non-mammal gap to BRAKER3 (about 19 gene F1) suggests using it as one evidence track rather than the final gene set. Candidate integrations: TSEBRA/EVM-style combination with BRAKER3/EGAPx, or Paludamentum.
- Helixer's vertebrate model is older (2022) and lower in gene-level accuracy. Its per-base UTR calls can still be a useful extra track.
- I found no published benchmark of any deep-learning tool on a squamate genome specifically. Unsupervised approaches like Vipsania may be attractive for clades poorly represented in training sets.

### Gaps
- Which species are in Tiberius' Vertebrata training and test sets (e.g., whether any squamate, turtle or crocodilian is included), and the per-species vertebrate F1, are in supplementary tables I did not access.
- The Helixer 2025 paper's vertebrate accuracy numbers could not be fetched (paywall/redirect).
- Status of genomic foundation-model annotators (e.g., SegmentNT-like) in 2026 was not researched.
- GeneMark-ETP updates after 2024 were not verified.

## Long-read transcriptome evidence (IsoSeq/Kinnex, ONT) and consolidation (Mikado, EVM, TSEBRA, PASA)

### Takeaway
The LRGASP consortium (Nature Methods 2024) and an independent benchmark (Nature Communications 2024) found IsoQuant the most effective general isoform-discovery tool, with Bambu and StringTie2 also strong. Pipelines tend to be strongly guided by reference annotation, which matters for a new species without one. EGAPx and RefSeq 10.5 natively ingest long reads, while BRAKER3 and Tiberius need a wrapper (Paludamentum) or external consolidation.

### Cited Findings
- LRGASP generated more than 427 M long reads (cDNA and direct RNA; human, mouse, manatee). It covered three challenges: isoform detection, quantification, and de novo transcript reconstruction without a reference annotation. Quantification accuracy varied widely by tool. — [LRGASP, PMC11543605](https://pmc.ncbi.nlm.nih.gov/articles/PMC11543605); [Nature Methods](https://link.springer.com/10.1038/s41592-024-02298-3)
- In LRGASP, Bambu and IsoQuant matched reference TSS/TTS well but had lower CAGE/QuantSeq support, indicating heavy reference guidance. Bambu reported the fewest novel (NIC/NNC) transcripts. FLAIR and Mandalorion produced about 20% NIC. — [PMC11543605](https://pmc.ncbi.nlm.nih.gov/articles/PMC11543605)
- Nature Communications 2024 benchmark of 9 tools across 13 methods: "IsoQuant emerged as a highly effective tool", with Bambu and StringTie2 also strong. — [PMC11087464](https://pmc.ncbi.nlm.nih.gov/articles/PMC11087464)
- Native long-read support:
  - EGAPx accepts PacBio/ONT FASTA/FASTQ or SRA runs. — [ncbi/egapx](https://github.com/ncbi/egapx)
  - RefSeq 10.5 improved long-read alignment for large read sets. — [NCBI release notes](https://www.ncbi.nlm.nih.gov/refseq/annotation_euk/release_notes/)
  - Tiberius takes IsoSeq evidence via Paludamentum. — [Tiberius GitHub](https://github.com/Gaius-Augustus/Tiberius)

### Inferences
- For a new squamate without a reference annotation, use reference-free or de novo modes (IsoQuant or StringTie2 de novo, or IsoSeq3/pbtranscript-style clustering, then collapse). Then derive ORFs and feed the result as transcript evidence into EGAPx, BRAKER3/TSEBRA, or an EVM/Mikado consolidation step. PASA-style updating can add UTRs and isoforms to CDS-only predictors such as BRAKER3 and Tiberius.

### Gaps
- No sources were fetched for:
  - Mikado (Venturini et al. 2018)
  - EVidenceModeler 2.x
  - PASA
  - TAMA
  - IsoSeq3/pbtranscript and Kinnex specifics
  - BRAKER's long-read protocol (GeneMark-ETP with long-read-derived hints)
  - TSEBRA's long-read mode

  These claims are therefore not verified here.

## Functional annotation (InterProScan, eggNOG-mapper, orthology naming)

### Takeaway
Not researched in depth this round. EGAPx/RefSeq assign names from model type, quality and orthology, which is the most "submission-ready" naming route.

### Cited Findings
- EGAPx adds functional annotation from model type, quality and orthology information. `prepare_submission` accepts regex name-cleanup files. — [ncbi/egapx](https://github.com/ncbi/egapx)
- RefSeq 10.6 adds ortholog information to the GFF3/GTF outputs. — [NCBI release notes](https://www.ncbi.nlm.nih.gov/refseq/annotation_euk/release_notes/)

### Inferences
- A common non-NCBI route is InterProScan (domains, GO) plus eggNOG-mapper (orthology-based names and GO/KEGG), with orthology to human, chicken or *Anolis* used for gene symbols. This is common practice, not sourced here.

### Gaps
- Current InterProScan (5.x/6) and eggNOG-mapper/eggNOG 6 versions and performance were not checked.

## QC metrics: BUSCO (sauropsida_odb10/odb12), compleasm, OMArk, GffCompare; typical values

### Takeaway
BUSCO v6.1.0 with OrthoDB v12.2-based datasets is current. OMArk (Nature Biotechnology 2024) adds consistency and contamination checks that BUSCO cannot provide. BUSCO alone does not penalise false-positive genes, which matters because pipelines differ mainly in precision.

### Cited Findings
- BUSCO v6.1.0 is the current stable version. The newest datasets are based on OrthoDB v12.2, with large coverage increases. A `vertebrata_odb12` lineage directory exists. Cite doi:10.1093/nar/gkae987 for odb12. — [BUSCO site](https://busco.ezlab.org/); [vertebrata_odb12 index](https://busco-archive.ezlab.org/data/lineages/vertebrata_odb12)
- RefSeq/EGAPx compute BUSCO in protein mode on the longest isoform per gene, with the lineage chosen by taxid (since RefSeq 10.5). — [NCBI release notes](https://www.ncbi.nlm.nih.gov/refseq/annotation_euk/release_notes/); [ncbi/egapx](https://github.com/ncbi/egapx)
- BRAKER3 authors: BUSCO is "a rough sensitivity measure" that does not penalise false positives. In large genomes, raw AUGUSTUS had higher BUSCO but far lower precision than BRAKER3. — [BRAKER3 PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC10312602/)
- OMArk (Nevers et al., Nature Biotechnology, published online 21 Feb 2024, doi:10.1038/s41587-024-02147-w).
  - Places proteins in gene families alignment-free (OMAmer), then compares them with the lineage's expected families.
  - Reports completeness and classifies every protein as consistent, inconsistent, contaminant or unknown, including structural consistency (fragments, partial genes).
  - Across 1,805 UniProt reference proteomes it found strong contamination evidence in 73. It also showed errors from a fragmented zebra finch proteome propagating into other avian annotations, a relevant warning for sauropsids.
  - [PMC11738984](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11738984/)
- Typical BUSCO completeness of BRAKER3 output: 83.6% on well-annotated large genomes (vertebrates and others) vs 96% on compact genomes. — [BRAKER3 PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC10312602/)

### Inferences
- A good squamate annotation should be judged on several axes:
  - BUSCO in protein mode, using vertebrata or sauropsida, with protein BUSCO close to the genome-mode BUSCO of the assembly.
  - OMArk consistency and contamination.
  - Gene count plausibility (roughly 18–25k protein-coding genes for squamates is common in published annotations, but this was not sourced here).
  - Where a related reference exists, GffCompare/Mikado-compare sensitivity and precision against it.

### Gaps
- Whether `sauropsida_odb12` (or odb12.2) exists, and its BUSCO count, was not confirmed; `sauropsida_odb10` exists in older releases (not re-verified).
- compleasm and GffCompare were not researched.
- Typical OMArk and BUSCO values for squamate RefSeq or Ensembl annotations were not retrieved.
