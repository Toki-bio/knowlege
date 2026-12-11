---
title: Large genome projects (birds, vertebrates, mammals, UK/European biodiversity): what they sequenced, how they checked assemblies, what they compared
type: literature-digest
---

> Type: literature digest, published papers only. Started 2026-12-11. Each source was opened as full text (Europe PMC / PMC copy) unless the entry says otherwise; quotes are verbatim from the saved text. DOIs checked against Crossref.
> Use when the topic is: planning a multi-species genome project, assembly quality standards (contig N50, QV, BUSCO), annotation without RNA, whole-genome alignment of many species, how gene loss was called across many assemblies, data release.
> Related pages: [Finding genes across squamate genomes](squamate-gene-search-and-absence.md), [ab initio gene finders in squamates](ab-initio-gene-finders-squamates.md), [demographic inference from reptile genomes](../population-genetics/reptile-demographic-inference.md), [HiFi assembly at low coverage](hifi-assembly-low-coverage-combining-assemblers.md).

## 1. B10K phase II: 363 bird genomes (Feng et al. 2020)

DOI 10.1038/s41586-020-2873-9 (*Nature* 587, "Dense sampling of bird diversity increases power of comparative genomics"). Full text, PMC7759463.

Summary: 363 species from 218 families (92.4 % of bird families); 267 newly sequenced, all short-read (BGI), assembled with SOAPdenovo and ALLPATHS-LG, so very fragmented (mean contig N50 about 43 kb) but 35x-368x deep and about 96 % BUSCO complete. Genes annotated by homology only, from one uniform gene set. A 363-way Cactus whole-genome alignment is the main product; used to test gene loss, duplications and conserved sequences.

<details><summary>Broader coverage</summary>

- Scale and data. "Two hundred and sixty-seven of the 363 species represented in our genome data are newly released, comprising 18.4 trillion base pairs (bp) of raw data and 284 billion bp of assemblies." (Results, first section.)
- Quality admitted. "The assemblies are comparable in quality to previously published bird genomes, but vary in contiguity (average scaffold N50 = 1.42 megabases (Mb), contig N50 = 42.57 kilobases (kb) ...). The sequencing coverage ranged from 35x ... to 368x ... and genomic completeness was high (average 95.8%)."
- Sequencing and assembly. "B10K Project genomes were sequenced at BGI using the short-read sequencing strategy and assembled with SOAPdenovo v.2.04 and Allpaths-LG v.5.2 (if applicable). Supplementary Table 1 provides summaries of assembly quality and BUSCO completeness assessment." (Methods, "Sample selection, DNA extraction, sequencing and assembly".) Museum samples: "drawing on samples from 17 scientific collections".
- Species identity: "Species identity was confirmed with mitochondrial and nuclear barcodes" (same section).
- Mitogenomes: "We also assembled mitochondrial genomes for 336 species, with 216 species fully circularized" (NOVOPlasty, annotated with MitoZ).
- Gene annotation without RNA for most species: "homology-based method using a primary reference gene set containing 20,194 avian genes ... supplemented by non-redundant annotations from the 20,169 human gene set and the 5,257 transcriptomes set"; "to predict an average of 15,464 protein-coding genes for each species". Repeats: RepeatMasker (homology) plus RepeatModeler (de novo), tandem repeats by Tandem Repeats Finder (Methods, "Annotation of repeat and protein-coding genes").
- Whole-genome alignment: Cactus on AWS; guide tree built from ultraconserved elements of all 363 assemblies; "Chicken and zebra finch were marked as preferred outgroups ... to ensure that a high-quality assembly was almost always available as an outgroup"; outgroups alligator, green anole, green sea turtle (Methods, Cactus section).
- Gene loss and assembly quality. "Gene-loss inference is complicated by incomplete assemblies and can be unreliable with only a few species. We found that 142 genes previously considered to be absent in Aves were detected in at least one of the newly sequenced bird genomes ... which implies that these genes were either lost multiple times or missed in the assemblies of the 48 birds of B10K Project phase I. Nonetheless, 498 genes remained absent across all 363 bird species" (Results). Lesson: a gene called lost with few assemblies was rescued by dense sampling.
- Conserved sequence: neutral model from ancestral repeats; 53-way, 77-way and 363-way scores compared (Results, Figure on conservation).
- Release: "deposited in the NCBI SRA and GenBank under accession PRJNA545868"; annotation scripts at github.com/B10KGenomes/annotation (Data availability / Code availability).
</details>

Weaknesses / contradictions: contig N50 of 43 kb means most genes sit near contig ends; the paper itself says gene-loss calls are unreliable with incomplete assemblies. VGP (section 2) argues against this level of contiguity as a reference standard. The annotation is homology-only; no RNA for most species, so lineage-specific genes are invisible. Supplementary Tables (per-species coverage, BUSCO) not opened: source request.

## 2. VGP: 17 vertebrate reference assemblies and a quality standard (Rhie et al. 2021)

DOI 10.1038/s41586-021-03451-0 (*Nature* 592, "Towards complete and error-free genome assemblies of all vertebrate species"). Full text, PMC8081667.

Summary: 16 new (17 counted) species from six lineages (mammals, birds, reptiles, amphibians, fish, sharks) assembled from PacBio CLR long reads plus linked reads, optical maps and Hi-C, then manually curated. Defines the "x.y.P.Q.C" assembly-quality notation (contig N50, scaffold N50, phase block N50, QV, % in chromosomes) and a minimum standard 6.7.P5.Q40.C90. Main message: automated pipelines leave false duplications and mis-joins; curation and haplotype phasing are required.

<details><summary>Broader coverage</summary>

- The metric. "we propose that assembly quality should be summarized using 14 metrics under 6 categories ... x = log10[contig NG50], y = log10[scaffold NG50], P = log10[haplotype phase block NG50], Q = QV base accuracy, and C = percentage of the assembly assigned to chromosomes (Table 1). Our current minimum VGP standard, for example, is 6.7.P5.Q40.C90." (Results, last section; Table 1.) Table 1 lists false duplications below 1 % and k-mer completeness above 95 % for VGP-2020, and B10k-2014 as "4.5.Q30", "Not required" for phasing.
- Matching quality to the question. "the short-read paired-end library-based assemblies of the B10K Phase 1 genomes in 2014 and the 10XG linked-read assembly of the Anna's hummingbird presented here would be categorized as a 4.5.P7.Q50 assembly, with low continuity but high base accuracy ... Such a genome would be suitable for use in phylogenomics and for population-scale SNP surveys. If, instead, a genome is to be used to study chromosomal evolution, then the VGP-2016 minimum metric 6.7.P5.Q40.C95 ... would be necessary." This is an explicit statement that lower-continuity assemblies serve gene-level and phylogenomic questions.
- Repeats limit contiguity. "contig NG50 decreased exponentially with increasing repeat content ... we observed a significant positive correlation between repeat content and number of gaps" (Results, section on the assembly pipeline).
- False duplications, the most common error. "one of the most common assembly errors was the introduction of false duplications, which can be misinterpreted as exon, whole-gene, or large segmental duplications. We observed two types ...: 1) heterotype duplications, which occurred in regions of increased sequence divergence between paternal and maternal haplotypes ...; and 2) homotype duplications, which occurred near contig boundaries or under-collapsed sequences caused by sequencing errors". "The extra duplication rate in the primary assembly, measured using k-mers or conserved vertebrate BUSCO genes, varied from 0.3% to 30%"; after Purge_Haplotigs / Purge_Dups the correlations with heterozygosity and repeat content "were also reduced or eliminated". Conclusion quoted: "it is essential to properly phase haplotypes and to obtain high consensus sequence accuracy in order to prevent false duplications and associated biologically false conclusions."
- Detecting them during curation: "using read coverage, self-, transcript-, optical map- and Hi-C-alignments, and k-mer profiles" (Results, false duplication section).
- Genome size and heterozygosity first: "canonical 31-mer counts were collected using Meryl. With the resulting 31-mer histogram, GenomeScope was used to estimate the haploid genome length, repeat content, and heterozygosity" (Methods).
- Base accuracy: "CLR-based assemblies required at least two rounds of short-read consensus polishing to reach 99.99% base-level accuracy (one error per 10 kb, Phred30 Q40). Before polishing, the per-base accuracy was Q30-35 (calculated using k-mers)." (Results, base accuracy section.)
- Trio binning as the phasing standard: the trio zebra finch assembly had "seven- to eightfold fewer false duplications" than the non-trio assembly of the same animal.
- Gene-level consequences of old assemblies: "beginning about 1.5 kb upstream of protein-coding genes ... there was a steady increase from about 6-20% to about 30-55% of genes having missing sequence in previous references ... directly proportional to GC content" (Results, Fig. 4a); "Mammals, birds, and reptiles had the highest increase (around 20%) in GC content near the start site".
- Synteny without whole-genome alignment: because of >430 Myr divergence, "we focused our initial analyses on 1,147 highly conserved BUSCO vertebrate genes" (Results).
- Curation scale: scaffolding steps "introduced tens to thousands of unique joins and breaks" and manual curation removed conflicts (Results, "Curation is needed").
- Release: "All raw data, intermediate and final assemblies are publicly available via GenomeArk, archived on NCBI/EBI BioProject under accession PRJNA489243" (Data availability). Naming: "Lineage/GenusSpecies/Individual#.Assembly#" (Methods).
</details>

Weaknesses / contradictions: the pipeline needs fresh-frozen high-molecular-weight tissue, Hi-C and optical maps; the paper does not give a path for degraded or low-input DNA. The quality thresholds were chosen as "what is achievable currently and what is aspirational" (the authors' words), not derived from an error model. The 2021 pipeline used CLR reads with Illumina polishing; later VGP work uses HiFi (see the 2025 VGP entry when added). B10K (section 1) shows 43 kb contigs were enough for a 363-species gene-loss study, but its own authors flagged incompleteness.
