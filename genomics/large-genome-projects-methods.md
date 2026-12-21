---
title: Large genome projects (birds, vertebrates, mammals, UK/European biodiversity): what they sequenced, how they checked assemblies, what they compared
type: literature-digest
---

> Type: literature digest, published papers only. Started 2026-12-11, 26 sources (23 read in full or as PMC author manuscript; 3 abstract only: the 2018 preprint in section 7, section 17, and section 18b). Section 18 (Zoonomia 2023 companion papers) added 2026-12-21. Each source was opened as full text (Europe PMC / PMC copy) unless the entry says otherwise; quotes are verbatim from the saved text. DOIs checked against Crossref.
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

## 3. Zoonomia 2020: 240 mammal genomes in one alignment (Zoonomia Consortium, Genereux et al.)

DOI 10.1038/s41586-020-2876-6 (*Nature* 587, "A comparative genomics multitool for scientific discovery and conservation"). Full text, PMC7759459. The 2023 *Science* package is a separate entry once opened.

Summary: 131 new short-read assemblies from one standard recipe (one lane, 2x250 bp, PCR-free libraries, DISCOVAR de novo), 10 upgraded to chromosome-scale by Hi-C-type proximity ligation, plus existing assemblies, all put into one reference-free Cactus alignment (240 species). One protocol for all genomes was chosen on purpose so that heterozygosity could be compared between species. Authors state the contiguity limits.

<details><summary>Broader coverage</summary>

- Recipe. "for 131 genomes we generated assemblies by performing a single lane of sequencing (2x 250-bp reads) on PCR-free libraries and assembling with DISCOVAR de novo ... This method does not require intact cells and uses less than two micrograms of medium-quality DNA (most fragments are over 5 kilobases (kb) in size), which allowed us to include species that are difficult to access ... (median contig N50 of 46.8 kb, compared to 47.9 kb for Refseq genome assemblies)." (Results, "genome assemblies" paragraph.) Mean coverage "40.1x (s.d. +- 14x)" (Methods, Assembly and validation).
- Selection logic: "we sought to maximize evolutionary branch length, to include at least one species from each eutherian family" (49 % to 82 % of families covered).
- Completeness check: BUSCO with mammalia_odb9 (4,104 genes), default parameters (Methods, Assembly and validation). Contig N50 of the 118 RefSeq eutherian assemblies was used as the yardstick for "comparable" quality.
- Upgrading selectively: Dovetail Chicago/HiRise on nine DISCOVAR assemblies plus one existing assembly, "we increased contiguity 200-fold (the median scaffold length increased from 90.5 kb to 18.5 megabases (Mb))". Candidates were chosen "on the basis of (1) whether the underlying assembly met the minimum quality threshold needed for HiRise upgrades; and (2) whether a second sample of sufficient quality could be obtained from that individual" (Methods).
- Alignment: "We aligned the genomes of 240 species ... as part of a 600-way pan-amniote alignment using the Cactus alignment software. Rather than aligning to a single anchor genome, Cactus infers an ancestral genome for each pair of assemblies" (Results, alignment section). Note: the 600-way alignment is pan-amniote, i.e. includes reptiles.
- Power: "we expect only 191 positions in the human genome (0.000006%) to be identical across the aligned species owing to chance (false positives)" with total branch length 16.6 substitutions per site.
- Heterozygosity from a single genome. "This analysis was feasible because we used a single sequencing and assembly protocol for all DISCOVAR assemblies, which minimized variation in accuracy, completeness and contiguity due to the sequencing technology and the assembly process that would otherwise confound species comparisons." Two metrics: overall heterozygosity and "segments of homozygosity (SoH)", the latter designed "for genomes with scaffold N50 shorter than the expected maximum length of runs of homozygosity (our median scaffold N50 is 62 kb)" (Methods). Reads mapped back to scaffolds >10 kb, GATK HaplotypeCaller, scaffolds with depth <0.5x or >2x of average excluded. Callable fraction correlated with heterozygosity (r = -0.80, n = 130), so the authors checked it against IUCN category and captivity (Methods, last paragraph).
- Admitted limits. "Our genomes have two notable limitations. We sequenced only a single individual for each species, which is insufficient for studying population origins, population structure and recent demographic events, and the shorter contiguity of our assemblies prevented us from analysing runs of homozygosity." (Results, near the end.)
- Release: assemblies in GenBank, per-species variant lists at broad.io/variants, alignment hosted by UCSC (Data availability).
</details>

Weaknesses / contradictions: the quality yardstick is median contig N50 only (46.8 vs 47.9 kb); no QV or k-mer completeness is reported in the text I read (Supplementary Tables not opened: source request). Four of 130 heterozygosity estimates failed and three assemblies were too fragmented to analyse, i.e. the shortest assemblies dropped out of the population-style analysis. Heterozygosity is tied to callable fraction (r = -0.80), so differences in assembly quality leak into the diversity estimate. VGP (section 2) takes the opposite position that long contiguity and curation are needed.

## 4. Zoonomia 2023: constraint and traits across 240 placental mammals (Christmas et al.)

DOI 10.1126/science.abn3943 (*Science* 380, "Evolutionary constraint and innovation across hundreds of placental mammals"). Read as the PMC author manuscript, PMC10250106 (not the typeset paper; supplementary tables and figures not opened).

Summary: the overview paper of a package of papers. Uses the 241-way reference-free Cactus alignment (240 species) to score each base for constraint, define unannotated constrained regions, count transposable elements in 248 species, and link gene and receptor-repertoire changes to traits (olfaction, hibernation). A separate protein-coding alignment (TOGA, ref 6 of that paper) handles genes in fragmented assemblies.

<details><summary>Broader coverage</summary>

- Alignment choice. "The updated 241-way reference-free Cactus alignment with 240 species ... overcomes limitations of reference-based alignments" (Results, first section).
- Gene alignment from projection, built for fragmented assemblies: "Zoonomia includes the largest mammal protein-coding alignment completed to date, with 17,795 human genes aligned in up to 488 assemblies of 427 distinct species. ... It integrates gene annotation, ortholog detection, and classification of genes as intact or inactivated and can join orthologous fragments of genes split in fragmented assemblies." (Results, section on traits / hibernation.) Companion method: TOGA; see [Finding genes across squamate genomes](squamate-gene-search-and-absence.md).
- Gene loss across many lineages: "a well described gene inactivation, originally speculated to be human-specific, is found in 10 different lineages of mammals" (CMAH; Results, constraint and genes section). Shows what dense sampling does to a "human-specific loss" claim, the same lesson as the bird gene-loss rescue in section 1.
- Assembly quality as a confounder, stated by the authors: "Both the species composition of the dataset and technical confounders, including differences in assembly contiguity and quality, could explain the differences observed" (total constraint 9.0 % in mouse-referenced to 11.8 % in chimp-referenced projections). Detected constraint "correlates with the average branch length to the nine closest species (Spearman r = -0.975; p = 0.0048)", i.e. denser sampling gives more power.
- Repeats in 248 species: "We cataloged transposable elements in the genomes of 248 species ... They are difficult to analyze, and most studies have focused on human and mouse." About 11 % of constrained human bases are in transposable elements (Results, transposable elements section).
- Receptor repertoires from annotation: olfactory receptor genes were identified "in genome assemblies of 249 mammalian species through genome annotation by means of a set of mammalian receptor profile hidden Markov models" (Results, olfaction). Phenotype-to-gene tests used RERconverge with a Bayes factor to control a clade-structure confounder (hibernation, bats).
- Species selection principle: "We selected species for inclusion in Zoonomia to maximize the evolutionary branch length represented and thereby increase the power to detect constraint".
</details>

Weaknesses / contradictions: text read is the author manuscript, so numbers should be re-checked against the typeset paper before reuse. The constraint estimates depend on assembly quality and on which species are in the alignment (authors' own caveat), and the assemblies are the short-read DISCOVAR set of section 3; in the VGP view (section 2) such assemblies are suited to phylogenomics and gene-level work rather than structural questions. Receptor-repertoire counts from fragmented assemblies can be biased by gene splitting across contigs; I did not find this discussed in the text read.

## 5. Avian phylogenomics phase I: 48 bird genomes (Zhang et al. 2014, B10K pilot)

DOI 10.1126/science.1251385 (*Science* 346, "Comparative genomics reveals insights into avian genome evolution and adaptation"). Read as the PMC author manuscript, PMC4390078 (supplement not opened).

Summary: 45 new bird genomes by Illumina short-read shotgun: 20 at more than 50x from several insert-size libraries, 25 at about 30x from two libraries (deliberately cheaper and more fragmented). All annotated by homology from one uniform gene set (chicken, zebra finch, human). Compared with reptile genomes (alligator, turtle, green anole) to show bird genomes are small, repeat-poor and lost segments of genes.

<details><summary>Broader coverage</summary>

- Two coverage tiers by design. "For 20 species, we produced high (>50x) coverage sequences from multiple libraries, with a gradient of insert sizes and built full-genome assemblies. For the remaining 25 species, we generated low (~30x) coverage data from two insert-size libraries and built less complete but still sufficient assemblies for comparative genome analyses." (Results, "Sequencing, assembly, and annotation".)
- Annotation without RNA for most: "We annotated the protein-coding sequences using a homology-based method for all genomes, aided by transcriptome sequencing for some species. To avoid systematic biases related to the use of different methods in annotations of previously published avian genomes, we created a uniform reference gene set". Cost of fragmentation, quantified: "Despite the fragmented nature of the low-coverage genomes leading to ~3000 genes likely missing or partially annotated, it was still possible to predict 70 to 80% of the entire catalog of avian genes."
- Repeats: "almost all avian genomes contained lower levels of repeat elements (~4 to 10% of each genome) than in other tetrapod vertebrates (for example, 34 to 52% in mammals)"; SINEs "~10 to 27 times less than in other reptiles [12.6 Mb in alligator; 34.9 Mb in green sea turtle]" (Results, genome evolution).
- Using the best genome as anchor and microsynteny for draft assemblies: "We next compared microsynteny (local gene arrangements), which is more robust and accurate than macrosynteny analyses for draft assemblies"; synteny maps used "the highest-quality assembled avian genome (ostrich)" against other reptile genomes (Results).
- Gene loss claim: "The large segmental deletions in birds contain at least 1241 functional protein-coding genes ... with each lost segment containing at least five contiguous genes" (Results, large segmental deletions; green anole is one of the reference genomes in the synteny figure).
</details>

Weaknesses / contradictions: later work from the same project found that many "bird-lost" genes were present after all: Feng et al. 2020 (section 1) report "142 genes previously considered to be absent in Aves were detected in at least one of the newly sequenced bird genomes" and attribute this to losses repeated several times or "missed in the assemblies of the 48 birds". That is a direct example of a gene-absence call from few, fragmented assemblies being revised. The quality tiers (>50x versus ~30x) were not tested against each other in the text read.

## 6. Bat1K: six reference-quality bat genomes (Jebb et al. 2020)

DOI 10.1038/s41586-020-2486-3 (*Nature* 583, "Six reference-quality genomes reveal evolution of bat adaptations"). Full text, PMC8075899.

Summary: six bats with PacBio CLR long reads, 10x linked reads, Bionano maps and Hi-C (VGP-style); contig N50 10.6-22.2 Mb, 96-99 % in chromosome-level scaffolds. Genes annotated from several kinds of evidence together (RNA-seq, Iso-Seq, TOGA projection, protein/cDNA alignment, Augustus de novo). Used TOGA orthologs (12,931 genes) for the mammal phylogeny, gene-family change, positive selection, loss of immune genes, viral elements, non-coding RNAs.

<details><summary>Broader coverage</summary>

- Assembly path. "we generated PacBio continuous long reads, 10x Genomics Illumina read clouds, Bionano optical maps and chromosome conformation capture (Hi-C) Illumina read pairs for each bat species ... assembled the PacBio reads into contigs using a customized assembler we termed DAmar ... 96-99% of each assembly is in chromosome-level scaffolds (N50 values of 92-171.1 Mb) ... higher contig N50 values-ranging from 10.6 to 22.2 Mb-and therefore, these are two orders of magnitude more contiguous than bat genomes assembled from short-read data alone" (Results, first section). Only PacBio reads of at least 4 kb were assembled (Methods, Extended Data Fig. 1a). Protocols "in coordination with the Vertebrate Genome Project" (Methods).
- Annotation by combining evidence. "we integrated different types of genetic evidence-including short-read (RNA-seq) and long-read (Iso-Seq) transcriptomic data from our bat species, gene projections by TOGA, aligned protein and cDNA sequences of related mammals, and de novo gene predictions ... we annotated between 19,122 and 21,303 protein-coding genes" (Results, "Gene annotation"). Methods: TOGA run on whole-genome alignments with CESAR 2.0; Augustus with a BRAKER-trained model, in single-genome mode and in comparative mode on a MultiZ alignment, with extrinsic hints.
- BUSCO on the genome versus on the gene set. "BUSCO applied to genomic sequences markedly underestimates gene completeness of assemblies ... The direct comparison shows that BUSCO applied to the whole genome detects markedly fewer genes than BUSCO applied to the gene annotation. Because every annotated gene is by definition present in the assembly, this shows that BUSCO applied to the whole genome underestimates gene completeness-probably because it is substantially more difficult to detect complete genes in assemblies." (Extended Data Fig. 3a legend.) Annotation-level BUSCO was 99.3-99.7 % (4,104 mammalian genes). Methods: "BUSCO (version 3) with the mammalian (odb9) protein set, applied both to our assemblies and our gene annotations"; non-coding completeness by BLAT of 197 ultraconserved elements at >= 85 % identity.
- Orthologs for phylogeny and selection from projection: "12,931 orthologous protein-coding genes using TOGA" plus "10,857 orthologous conserved noncoding elements"; gene-alignment quality filters (488 alignments with all 48 taxa kept as optimal) (Results and Methods).
- Repeats: TE annotation with RepeatModeler plus manual curation of putative new elements (mean K2P divergence < 6.6 % from consensus) (Methods); finding that "smaller genome size is related to lower transposable element content" and recent activity of rolling-circle and DNA transposons in vespertilionid bats (Results, Extended Data Fig. 3b, c).
- Gene loss and gene-family change: "35 gene families that exhibit significant expansions or contractions in the bat ancestor" and loss of immune genes (Results). Release: browser at genome-public.pks.mpg.de, downloads at bds.mpi-cbg.de/hillerlab/Bat1KPilotProject/, assemblies deposited at NCBI (Data availability).
</details>

Weaknesses / contradictions: the full pipeline (CLR, 10x, Bionano, Hi-C, RNA-seq and Iso-Seq per species) is much richer than low-input or museum-tissue projects can afford; the paper does not test how the annotation works with only genomic data. Its BUSCO note contradicts treating genome-mode BUSCO as a measure of gene content: it is a lower bound. Compare with VGP (section 2), which reports BUSCO "functional completeness" on assemblies as a quality category.

## 7. DNA Zoo's method: Hi-C scaffolding of draft assemblies (Dudchenko et al. 2017; Dudchenko et al. 2018 preprint)

DOIs 10.1126/science.aal3327 (*Science* 356, "De novo assembly of the *Aedes aegypti* genome using Hi-C yields chromosome-length scaffolds"; read as the PMC author manuscript, PMC5635820) and 10.1101/254797 (bioRxiv 2018, "The Juicebox Assembly Tools module facilitates de novo assembly of mammalian genomes with chromosome-length scaffolds for under $1000"; **abstract only**, from the bioRxiv API). The DNA Zoo project itself (dnazoo.org, hundreds of Hi-C-scaffolded genomes) is built on these two papers; I did not find or open a DNA Zoo flagship paper, so its species counts are not stated here.

Summary: take an existing short-read (or long-read) draft assembly, add one in situ Hi-C library, and use the 3D-DNA pipeline to correct misjoins, then order and orient scaffolds into chromosome-length scaffolds. Tested on a human cell line from Illumina reads only (23 chromosome-length scaffolds), the mosquitoes *Aedes aegypti* and *Culex quinquefasciatus*. The 2018 preprint adds manual correction in Juicebox for three marsupial/carnivoran mammals at under $1000.

<details><summary>Broader coverage</summary>

- Core idea. "we correct misjoins by identifying positions where a scaffold's long-range contact pattern changes abruptly" and then split, anchor, order and orient (Main text, 4th-5th paragraph). Input drafts are short or long reads: "Our method was further validated by obtaining similar results with a draft assembly generated with Pacific Biosciences long reads, which contained longer contigs."
- Human test, from short reads only: draft from "250-bp paired-end reads [60x coverage ... PCR-free protocol ...]", plus Hi-C at 6.7x; result "23 huge scaffolds (lengths from 28.8 to 225.2 Mb) containing 99.5% of the total sequence"; "99.70% ... were assigned to the correct chromosome" and order agreed with hg38 "in 99% of cases" for scaffold pairs (Main text). Tiny scaffolds are set aside: "we set aside the tiny scaffolds (43,231 scaffolds shorter than 15 kb ...)" because they "have relatively few Hi-C contacts and are more difficult to analyze".
- Input assemblies carry errors: for *Ae. aegypti*, "our pipeline identified apparent misjoins in 1422 of these input scaffolds (56%)". Validation with a genetic map: "our assembly agreed with the genetic map for 1822 of these 1826 markers".
- Cost claim (2017): "the total sequencing costs for a 3D de novo assembly are below $10,000 for mammalian genomes and less for smaller genomes". 2018 abstract: "The only inputs for each assembly were Illumina reads from a short insert DNA-Seq library (300 million Illumina reads ...) and an in situ Hi-C library (100 million Illumina reads ...), which cost <$1000."
- Admitted limits: "It is important to bear in mind that these assemblies still contain errors. For example, ... the current approach is not perfect for local ordering of small adjacent contigs." Also: "The mosquito Hi-C data and the draft assemblies were generated from different strains."
</details>

Weaknesses / contradictions: needs a fresh Hi-C library, i.e. cross-linked fresh or frozen cells; the papers give no route for degraded or fixed-tissue DNA. Scaffolding on a short-read draft inherits its gene-level errors; VGP (section 2) reports that automated scaffolding "introduced tens to thousands of unique joins and breaks" that needed manual curation, so chromosome-length scaffolds are not equal to correct ones. Hi-C-only assembly still lacks the base-level accuracy standard of VGP. I did not find QV or BUSCO reporting in the 2017 text read.

## 8. Earth BioGenome Project (Lewin et al. 2022 progress report; Lewin et al. 2018 proposal)

DOI 10.1073/pnas.2115635118 (*PNAS* 119, "The Earth BioGenome Project 2020: Starting the clock"; full text, PMC8795548; the PMC page heading reads "The Launch of a Moonshot for Biology"). The 2018 proposal, DOI 10.1073/pnas.1720115115 (PMC5924910), was fetched but only its metadata came back (6 KB): **not read**; its cost figure is quoted here only as repeated in the 2022 paper.

Summary: sets the aims (one reference genome per eukaryotic family in 3 years, per genus in 4 more, per species later), states that standards for reference quality are developed by the EBP, and reports the state of the field in March 2021. Most public eukaryote assemblies are still short-read drafts. Names low-DNA-input long-read methods as the thing that made small animals feasible.

<details><summary>Broader coverage</summary>

- Role of the standards. "A critical role of the EBP organization is to: develop and promote standards for the scalable production of reference-quality genomes; dissemination of best practices; coordination of sequencing, annotation, data analysis, and training activities; public accessibility of data" (Main text, EBP organisation section). I could not find the numeric reference-quality definition (contig/scaffold N50, QV) in the main text I read; it sits in the SI or the EBP standards document (source request). The ERGA pilot paper (section 16) names the minimum as "6.C.Q40" and a vertebrate proxy "6.7.Q40". The VGP table (section 2) gives a numeric version.
- State of public assemblies. "A majority (63.1%) of the assemblies falls into the short-read draft category, with contig N50 < 100 kb and scaffold N50 < 10 Mb." "The number of reference-quality chromosome-scale assemblies of unique species representing taxonomic families nearly tripled since 2018, from 210 to 583." (Main text, "state of eukaryotic genomics".)
- Output of affiliated projects: "1,719 eukaryotic species ... Of these, 316 are reference-quality genomes ... Thus, in the start-up phase, EBP-affiliated projects have sequenced ~2% of extant eukaryotic families to reference-level quality." (Main text.) Affiliated projects named include the Darwin Tree of Life, VGP, B10K.
- Throughput: "the EBP network-of-networks will need to produce nine genomes per day, 365 d/y"; Phase II "from 9 per day to 123 per day".
- Low input. "Another critical challenge will be obtaining reference-quality assemblies from small organisms, single-cell eukaryotes, and some green plants. New low-DNA input methods (30) have essentially solved the problem for most metazoans, but not for single-cell eukaryotes that cannot be cultured." The reference cited as (30) in the reference list is S. B. Kingan et al., "A high-quality de novo genome assembly from a single mosquito using PacBio sequencing", *Genes* 2019 (I read the reference text only; that paper is a source request for the low-input entry).
- Annotation is the next bottleneck: "Planned 2021 annotation throughput is 300, 400, and 500 species for the National Center for Biotechnology Information, Joint Genome Institute, and European Molecular Biology Laboratory-European Bioinformatics Institute, respectively, which remains short of what will be necessary."
- Cost (2018 estimate repeated): "In 2018, we estimated a total EBP cost of USD $4.7 billion."
- Ethics and sampling: an ELSI committee covers "the Nagoya Protocol on Access and Benefit Sharing", sample information and digital sequence data; BIOSCAN barcoding supports "sample vouchering".
</details>

Weaknesses / contradictions: it is a progress and governance report, so it gives targets, not methods. "Reference quality" is used as a category without its thresholds in the text read, and the claim that low-input methods "essentially solved" metazoans is a one-line statement with a single citation; the review of Ampli-Fi style data (low-input entry, pending) is needed to see what quality those methods really deliver. Compare the VGP 2021 thresholds (section 2): the EBP and VGP numbers could differ; I did not compare them.

## 9. Darwin Tree of Life (Darwin Tree of Life Project Consortium 2022)

DOI 10.1073/pnas.2115642118 (*PNAS* 119, "Sequence locally, think globally: The Darwin Tree of Life Project"). Full text, PMC8797607.

Summary: a regional project (Britain and Ireland, goal about 4,200 genomes, one per family first) run as one tracked pipeline from field specimen to public data: barcoding, flash-freezing, very long DNA, HiFi plus Hi-C, assembly, manual curation, annotation by Ensembl, and a short "genome note" per species. Quality-control data and metrics are public. The authors name very small specimens (too little DNA for current library inputs) as an open problem.

<details><summary>Broader coverage</summary>

- Identity check by barcode: "we also DNA barcode all specimens at mitochondrial, chloroplast, or ribosomal RNA loci before proceeding to genomic analysis ... this step serves to affirm identifications made in the field, and to generate a sequence tag to track specimens" (Main text, specimens section). Metadata tracking in a project database (COPO) feeds all later steps.
- Data target. "We aim to generate 25- to 30-fold coverage in long-read and 50- to 100-fold coverage in long-range data for each species. We also generate transcriptomic data for the majority of species, for gene finding during annotation." (Main text, sequencing section.) Extraction target: "modal fragment lengths above 150 kb".
- Small specimens: "specimens that are very small (where the total number of cells, and thus the total mass of DNA available from one specimen, is below current sequencing library input requirements)" are named as a particular challenge (same paragraph).
- Why the approach is feasible: "The Pacific Biosciences high-fidelity (HiFi) or circular consensus mode produces 15- to 20-kb reads of similar accuracy to standard Illumina short reads"; "Long, high-quality reads span and resolve most repeat elements, and the contiguity of primary assemblies from individual specimens is tens to thousands of times that of short-read equivalents ... judicious, evidence-driven curation corrects remaining errors" (Main text, "time is now" paragraphs).
- Contaminants and organelles: "Many organisms will have expected or unexpected fellow travelers, such as parasites, intracellular symbionts, and other microbiota. If detected, we separate the data derived from these cobionts for independent assembly. Data for organellar genomes (mitochondrial and plastid) are also separated and assembled." (Main text, assembly paragraph.)
- Haplotypes: "Currently, we curate only a primary haplotype for each sequence, but also identify the sequences corresponding to secondary haplotype, necessarily less-well assembled. Both primary and secondary haplotypes, and all raw data, are submitted to the European Nucleotide Archive."
- Annotation: Ensembl "Using transcriptome data" (text cut off in my extraction; read the paragraph before reuse).
- Release and credit: "We are releasing assemblies as we generate them. These assemblies carry no embargo ... each genome will be accompanied by a genome note: a short, definitive publication announcing the availability of the genome and reporting the key specimen metadata and assembly metrics". QC data public at tolqc.cog.sanger.ac.uk.
- Progress at writing: collected specimens for over 3,000 species, 1,864 shipped (Main text, progress paragraph).
</details>

Weaknesses / contradictions: it is a project description; assembly and curation methods are referenced, not shown (curation: Howe et al. 2021 GigaScience, listed in the references, not opened). Needs fresh-frozen specimens and RNA, which museum tissue cannot supply; the paper says nothing on how to treat low-input samples beyond naming them a challenge. It curates one haplotype only, which differs from VGP's trio approach (section 2) and from Zoonomia's no-curation approach (section 3).

## 10. Low input without amplification: one mosquito, 100 ng, PacBio (Kingan et al. 2019)

DOI 10.3390/genes10010062 (*Genes* 10, "A High-Quality De novo Genome Assembly from a Single Mosquito Using PacBio Sequencing"). Full text, PMC6357164. This is the paper the EBP 2022 report (section 8) cites for "new low-DNA input methods".

Summary: one *Anopheles coluzzii* female (genome about 266 Mb), 100 ng of unsheared high-molecular-weight DNA, a trimmed SMRTbell protocol with no shearing and a simplified clean-up, **no PCR**, 3 SMRT cells (about 48x subread coverage), FALCON-Unzip assembly. Result: contig N50 3.5 Mb, BUSCO (diptera) 98 % complete. Curation was needed: a bacterial genome, a chimeric contig, extra mitochondrial copies and duplicated haplotypes were removed.

<details><summary>Broader coverage</summary>

- Protocol. "the sequencing library preparation protocol was modified to exclude an initial shearing step, which facilitated the use of lower input amounts, as shearing and clean up steps typically lead to loss of DNA material. ... the final clean up step was simplified to just two AMPure purification steps ... resulting in a final library with a size distribution peak around 15 kb" (Results 3.1). Methods 2.2: "100 ng of the genomic DNA was carried into the first enzymatic reaction". Yield: "The overall library yield was 59%".
- Depth needed. Methods: "A single subread per zero-mode waveguide (ZMW) was used for a total of 12.8 Gb of sequence from three SMRT Cells, or ~48-fold coverage of the ~266 Mb genome." Results: "while a single SMRT Cell was insufficient to result in high-quality assembly, data from two SMRT Cells generated a highly contiguous assembly of the correct genome size."
- Result. "the resulting primary de novo assembly consisted of 372 contigs totaling 266 Mb in length, with half of the assembly in contigs (contig N50) of 3.5 Mb or longer"; haplotype-separated 29 % of the genome (Results 3.2).
- Curation steps listed: one contig "a complete 4.24 Mb bacterial genome, closely related to *Elizabethkingia anophelis*"; two contigs of mitochondrial origin; "one large potential heterozygous interchromosomal rearrangement between 2L and 3R ... not supported by any subreads mapping across the breakpoint" (a chimeric contig that was split); "165 primary contigs totalling 10.6 Mb as likely alternate haplotypes" moved by Purge Haplotigs (Methods and Results 3.2). After curation "206 contigs totaling 251 Mb with contig N50 of 3.47 Mb".
- Completeness: "98% of the ~2800 genes were complete and >95% occurred as single copies"; the earlier Sanger assembly had 87.5 %; duplicated BUSCO "reduced from 3.9% to 2.4% after curation. Additional analyses are required to distinguish true gene duplication events from incomplete purging of duplicated haplotypes". Gene-set check: 14,972 alignments (99.5 %) of the related species' gene set.
- Admitted requirement: "the starting high-molecular weight DNA should contain fragments at greater than ~20 kb on average, and without the significant presence of short (smaller than ~5 kb) DNA fragments. Further research into suitable DNA extraction, storage and transportation methodologies is needed" (Discussion).
- Release: NCBI BioProject PRJNA508774.
</details>

Weaknesses / contradictions: one individual of a small, compact genome, from a colony (so low heterozygosity); not transferable by itself to a 1-2 Gb genome or to degraded museum DNA, which the authors say need further research. It is low-input but not PCR-amplified, so it says nothing about amplification bias, chimeras or coverage dropouts in amplified libraries; see the amplified-library page [HiFi amplified library adapters](hifi-amplified-library-adapters.md) and the entries to be added from the Ampli-Fi literature. EBP 2022 (section 8) says low-input methods "have essentially solved the problem for most metazoans"; this one study with one mosquito is the evidence cited there for that sentence (the citation is by number in the reference list I read).

## 11. Museum (ethanol) samples and PCR-amplified HiFi: collection genomes, PCR bias, a second polymerase (2025)

DOI 10.1186/s13059-025-03487-9 (*Genome Biology*, "Long-read sequencing and genome assembly of natural history collection samples and challenging specimens"). Full text, PMC11809032. Also see the existing page [non-SMRTbell adapters on amplified HiFi reads](hifi-amplified-library-adapters.md).

Summary: ethanol-preserved museum tissue of four mammals, two squamates, two catfishes. Amplification-free HiFi worked for the catfishes. For degraded samples (including a slow worm, a lizard, and a flying mouse) the PacBio ultra-low-input (PCR-amplified) protocol was used. For a 3.1 Gb sloth genome, 45x of amplified HiFi gave only contig N50 405 kb and 68 % intact ancestral genes because of PCR bias (regions with no reads); adding a second polymerase raised contig N50 to 4.88 Mb and intact genes to 88.6 %. Also tests chimeric reads.

<details><summary>Broader coverage</summary>

- Samples and aim. "we focused on vertebrates and used samples of four mammals ..., two squamates (European blind snake *Xerotyphlops vermicularis*, slow worm *Anguis fragilis*), and two fishes ... All samples were collected in the field and preserved in technical or 96% ethanol." (Results, first section.)
- Amplification-free works only for good DNA: "we use ethanol-preserved samples containing kilobase-sized DNA to show that amplification-free protocols can yield contiguous genome assemblies" (Abstract); catfish: two SMRT cells each, "~17X and ~16.5X" coverage (Results).
- Where it fails. "we obtained very low sequencing yields for *Idiurus macrotis* and *Anguis fragilis*, with only 0.3 Gb and 0.04 Gb of HiFi data ... the local base rate of 1.64 (expected ~2.8) and the polymerase N50 raw read length of 32.3 kb (expected at least 200 kb) are very low ... This indicates that factors such as DNA damage, metabolites bound to the DNA, or contaminants precipitated with the DNA inhibit the polymerase" (Results, same section).
- Why amplify: "a PCR-based amplification step prior to library preparation could render the ... samples amenable to sequencing, as this procedure should yield intact DNA devoid of potential polymerase-inhibiting metabolites"; resulting yields 10 and 19.6 Gb of HiFi reads, average length 4,854 and 7,552 bp (Results, ultra-low input section). A DNA repair step before the library gave shorter reads ("average read length 4270 vs. 4854 bp").
- Contamination: slow worm data had "~200 Mb assigned to various bacterial groups" (Results).
- PCR bias, the key finding. For the 3.1 Gb sloth with 140.2 Gb HiFi (~45x): "we only obtained an assembly with a contig N50 of 405 kb ... which is unexpectedly low ... compleasm ... only 85.3% of these genes are fully present ... TOGA ... only 68% of the ancestral genes are intact." Diagnosis by mapping reads to a related genome: "84.3% of the *Choloepus didactylus* genome was covered with *B. torquatus* HiFi reads at an average coverage of 38X ... larger genomic regions, often spanning many kilobases, that completely lack any mapped reads ... it is likely that despite relying on two polymerases, the PacBio ultra-low protocol has PCR bias on larger genomes, resulting in genomic regions that lack any reads." (Results, "PCR bias".) Section title: "PCR bias in the current protocol prevents high-quality assemblies of larger genomes".
- Fix. A third polymerase (KOD Xtreme Hot Start, "polymerase C") mixed with A/B: "3.13 Gb assembly with a contig N50 of 4.88 Mb ... 12 times higher ... compleasm improved from 85.3 to 96.4%, ... intact ancestral placental mammal genes inferred with TOGA increased from 68 to 88.6%". "normalized read coverage in exonic and repeat regions is biased towards a lower coverage for the polymerase A/B data" (Results). More libraries of the same polymerase did not help: "sampling an equal coverage of ~20X from either one, two, or three libraries results in very similar assemblies".
- Chimeras. "the fraction of chimeric alignments is very low (<= 0.81%) across all three libraries" (measured as reads with supplementary alignments on human HG002 reference); "the majority of MDA alignments (69.3%) are chimers"; conclusion: long-range PCR "does not create more chimeric reads than non-amplified libraries" (Results). Only human, one comparison.
- Other taxa: bias remains with the new polymerase in molluscs and springtails but "bias of one polymerase can be compensated by reads of the other"; Future work: "identifying the most appropriate polymerase or combination of polymerases that exhibit minimal bias for specific taxonomic groups" (Discussion).
- Standards context: a springtail assembly of N50 5.7 Mb "substantially exceeds the minimum standards of 100 kb set by the Earth Biogenome Project for small species with limited DNA amounts" (Discussion): this gives a number for the EBP threshold for low-input species.
- Release: PRJEB80235 ("ColLomic Genome Assemblies").
</details>

Weaknesses / contradictions: the squamate samples (blind snake, slow worm) are mentioned but the data shown for them are mostly failures; the large-genome fix was demonstrated on one mammal, the chimera test on one human sample. Sample age was not a predictor of quality ("while the *B. torquatus* sample was collected in 2003, several younger samples exhibited high degrees of DNA degradation"). Differs from Kingan 2019 (section 10): that was 100 ng unamplified from fresh DNA; here amplification was the only way for degraded DNA. The claim that PCR "does not create more chimeric reads" rests on a human reference with no heterozygosity or repeat comparison to our kind of taxa.

## 12. How DToL data notes report one genome: a PCR-amplified (ULI) fly and a standard-prep weevil (2025)

DOIs 10.12688/wellcomeopenres.25281.1 (*Wellcome Open Research*, "The genome sequence of the anthomyzid fly, *Anthomyza gracilis* Fallén, 1823 (Diptera: Anthomyzidae)", PMC12759283) and 10.12688/wellcomeopenres.25212.1 ("The genome sequence of the weevil, *Pachyrhinus lethierryi* (Desbrochers des Loges, 1875) (Coleoptera: Curculionidae)", PMC12895101). Full text read via NCBI PMC; the metric tables did not survive my text extraction (source request: table values).

Summary: the standard format of a DToL "genome note": specimen and barcode, DNA extraction, library, assembly pipeline, curation, then QC. The fly was sequenced with the PacBio ultra-low-input (PCR-amplified) protocol from a small specimen, then assembled with hifiasm using Hi-C phasing into two haplotypes (97 % of haplotype 1 in 6 chromosomal pseudomolecules). The weevil used the normal SMRTbell Prep Kit 3.0, not the amplified protocol (a web-search summary had said both were amplified; the note text shows otherwise).

<details><summary>Broader coverage</summary>

- Amplified library recipe (fly). "Ultra-low-input (ULI) libraries were prepared using the PacBio SMRTbell Express Template Prep Kit 2.0 and gDNA Sample Amplification Kit. Samples were normalised to 20 ng DNA." "The DNA was evenly divided into two aliquots for dual PCR (reactions A and B) ... PCR reactions A and B were then pooled, ensuring a total mass of >=500 ng" (Methods, "PacBio HiFi library preparation and sequencing"). Note: A and B are the two reactions the 2025 *Genome Biology* paper (section 11) calls "polymerase A/B".
- Assembly pipeline, same for both notes. "a database of k-mer counts (k = 31) was generated from the filtered reads using FastK. GenomeScope2 ... providing estimates of genome size, heterozygosity, and repeat content. The HiFi reads were assembled using Hifiasm in Hi-C phasing mode ... producing two haplotypes", scaffolded with YaHS, checked with BUSCO and MERQURY.FK (k-mer completeness and QV), organelles with MitoHiFi (Methods, assembly sections).
- Manual curation reported as numbers. Fly: "Manual corrections included 53 breaks, 311 joins, and removal of 528 haplotypic duplications. This reduced the scaffold count by 42.7%, increased the scaffold N50 by 133.3%, and reduced the total assembly length by 1.8%." Weevil: "118 breaks and 302 joins ... reduced the scaffold count by 8.7%, increased the scaffold N50 by 1.2%" (Methods, "Assembly curation"). Curation tooling: TreeVal and PretextView; process at gitlab.com/wtsi-grit/rapid-curation.
- Outputs per note: two haplotypes, chromosome-scale pseudomolecules, mitochondrial genome (16.87 kb fly; 21.74 kb weevil) (Abstract).
- Specimen identity: "the COI marker region was amplified by PCR, and amplicons were sequenced and compared to the BOLD database, confirming the species identification" (Methods, "DNA barcoding").
- Fly Hi-C came from the same specimen; weevil Hi-C from a second specimen (Methods) ("A second specimen was used for Hi-C sequencing").
</details>

Weaknesses / contradictions: these are data notes, not method comparisons: they show an amplified library working for a small insect (about 0.6 Gb genome), with Hi-C, so they do not show what PCR bias costs. Section 11 shows that for larger genomes the same A/B protocol lost regions; a 0.6 Gb genome is at the protocol's recommended size limit ("500 Mb" in section 11). Metrics not extracted; do not quote QV or N50 from this entry.

## 13. The state of squamate genomics, 2023 (Gable et al. 2023, review with its own analysis)

DOI 10.3390/genes14071387 (*Genes* 14, "The State of Squamate Genomics: Past, Present, and Future of Genome Research in the Most Speciose Terrestrial Vertebrate Order"). Full text, PMC10379679.

Summary: counts the squamate genomes then public, shows where the taxonomic holes are, relates assembly metrics to gene content and repeat content, and argues for a squamate consortium like the bird and mammal ones. No squamate project of B10K/Zoonomia size existed at the time of writing, according to the authors.

<details><summary>Broader coverage</summary>

- Count and gaps. "At the beginning of 2023 there were 83 squamate species with available genomes on NCBI, representing ~0.75% of living species ... Several squamate families were completely absent from the whole genome databases (i.e., all of Dibamidae, Amphisbaenidae and several families of Scolecophidia). There is a relative overabundance of genomes available for some snake families, such as Viperidae" (Results, "taxonomic distribution and quality"). Also: "a few key squamate lineages were still lacking high-quality genome sequences in early 2023, including members of the dibamids, scolecophidians ..., amphisbaenians, and most acrodont iguanian groups" and "a genomic Age of Reptiles has yet to truly begin" (Introduction). An amphisbaenid genome "became available on NCBI via the Vertebrate Genomes Project" by June 2023.
- What predicts gene content. "N50 was highly predictive of gene content as measured by the proportion of found single-copy BUSCOs (p = 1.8x10-11; R2 = 0.4). N50 was also predictive of interspersed repeat content (R2 = 0.25) ... Our analysis suggests that N50, particularly for contigs, should be a prioritized metric in order to maximize detection of both coding and noncoding regions of the squamate genome." (Results, 91 public genomes, April 2023.)
- Project advice. "When planning a squamate genome project ... it may be best to initially focus on quality contig assembly from long reads for initial analysis to maximize genic coverage followed by the possibility of acquiring scaffolding libraries (i.e., Hi-C)" (Results, same section).
- Repeats and assembly quality. They ran RepeatModeler2 plus RepeatMasker on 91 assemblies; "considerable variation in TE content ... a relative overabundance of SINEs in the genomes of all geckos analyzed"; and "long reads increased TE insert detection by 26-57%" even in model-organism assemblies (Results, TE section; the 26-57 % is cited from another study).
- Phylogenomics from genomes: they searched 91 genomes plus human, chicken, alligator, tuatara for 7,453 single-copy sauropsid orthologs with BUSCO v5, and report "much disagreement among gene genealogies for squamates" (Results, phylogenomics).
- Call for a consortium: "we assert that squamates deserve a genome consortium on par with Zoonomia for mammals and the Avian Phylogenomics Consortium for birds, in order to coordinate the genome sequencing, assembly, and whole genome alignment for a large number of species representing a majority of squamate families" (Conclusion).
- Sex chromosomes: "Reference genomes submitted to public databases (e.g., NCBI) typically do not include either sex chromosome" (Results, sex determination).
- Data: assembly metadata and alignments at doi.org/10.5281/zenodo.7992533.
</details>

Weaknesses / contradictions: the regressions use public assemblies of very different type (Sanger, Illumina, long read), so N50 may stand in for sequencing technology rather than act as a cause; R2 values are modest (0.25-0.4). Counts are for 2023; later work (section 14) shows 113 assemblies by 2024. Compare B10K (section 1): there contig N50 of 43 kb gave 95.8 % completeness (BUSCO), whereas here low N50 predicts lower BUSCO; the bird result is of a single clade with a uniform pipeline.

## 14. CR1 retrotransposons across 113 squamate genomes (GBE 2024)

DOI 10.1093/gbe/evae157 (*Genome Biology and Evolution* 16, "Differential Conservation and Loss of Chicken Repeat 1 (CR1) Retrotransposons in Squamates Reveal Lineage-Specific Genome Dynamics Across Reptiles"). Full text, PMC11303007.

Summary: the largest public squamate comparison of repeats I found: 113 squamate assemblies (59 snakes) plus tuatara, 30 turtles, 200 birds, 4 crocodilians, all downloaded from NCBI, Genome Warehouse and DNA Zoo. Repeats made de novo per genome (RepeatModeler2 + RepeatMasker); species tree from 7,453 BUSCO sauropsid genes; CR1 copy number traced by ancestral-state reconstruction. For genes they used lift-over of the closest relative's annotation and kept only proteomes above 80 % complete BUSCO.

<details><summary>Broader coverage</summary>

- Sampling. "We identified and annotated repeats in genome assemblies for 113 squamate species representing seven major clades (Iguania, n = 17; Anguimorpha, n = 8; Serpentes, n = 59; Lacertoidea, n = 15; Scincoidea, n = 4; Gekkota, n = 9; Dibamia, n = 1)" (Results). "For species with multiple assemblies available, the representative genome was chosen based on highest contig N50 (following Bradnam et al. 2013)." (Methods, genome collection.)
- Repeats per genome. "We identified repetitive elements in each genome assembly using the de novo repeat finder RepeatModeler2.0 ... species-specific repeat libraries ... We then used RepeatMasker4.1 to query each species-specific repeat library" (Methods, "De Novo Repeat Annotation").
- Species tree and completeness filter. "We extracted nucleotide sequences of 7,453 high-confidence single-copy sauropsid orthologs using ... BUSCO v. 5.4.4 (OrthoDB v10)"; "Two squamate genomes were excluded from species tree inference due to low genome completeness" (Methods).
- Annotation without a project-wide gene set. "protein sets for 20 squamate species available from RefSeq, Genome Warehouse, and Zenodo ... For the remaining 91 species without publicly available gene annotations, we generated annotation files using Liftoff v1.6.3 ... with the annotation of each species' closest relative ... measured proteome completeness via BUSCO ... (OrthoDB v10 sauropsida database) in protein mode. We filtered all squamate proteomes by percent of complete BUSCOs > 80%, resulting in 30 accepted squamate genome annotations." (Methods, CR1 genomic distribution.) So 61 of 91 lifted annotations failed the 80 % protein-mode BUSCO test.
- Main finding in the abstract: squamate genomes show "as much variation in TE abundance and activity as they do in species and phenotypes. Despite this high TE activity, squamate genomes are remarkably uniform in size" and CR1 "is the dominant TE in most reptiles" (Abstract).
- Data: NCBI PRJNA1073866 and PRJNA1073867, Zenodo doi.org/10.5281/zenodo.10521011.
</details>

Weaknesses / contradictions: assemblies are of mixed technology and quality (the authors pick the highest contig N50 per species but do not model quality as a covariate in the text I read), and repeat copy numbers depend on assembly quality (Gable et al. 2023, section 13: "Genome assembly quality can greatly affect the estimation of genomic repeats"). Lifted annotations were accepted only when protein-mode BUSCO was above 80 %, which means exon-level analyses cover 30 of 111 species. I did not find whether PCR-amplified libraries were among the assemblies.

## 15. Repeats of 66 squamates from assemblies and low-coverage reads (Pasquesi et al. 2018)

DOI 10.1038/s41467-018-05279-1 (*Nature Communications* 9, "Squamate reptiles challenge paradigms of genomic repeat element evolution set by birds and mammals"). Full text, PMC6050309.

Summary: repeat content of 66 squamates, from 12 genome assemblies and low-coverage unassembled shotgun reads of 54 more species. Squamates vary much more in repeat content than birds or mammals. Snakes have the highest microsatellite content of any vertebrate studied then, partly seeded by CR1-type LINEs. BovB LINEs moved horizontally between lineages.

<details><summary>Broader coverage</summary>

- Design. "Our analyses of genomic repeat content were based on the assemblies of 12 squamate genomes (including 1 new and 11 published assemblies), and low-coverage, unassembled genomic shotgun read datasets obtained from 54 squamate species." Method check: "Previous studies have shown that genomic repeat content estimated from unassembled shotgun genomic datasets are similar to estimates derived from assembled genomes. We confirmed this by comparing repeat annotations from assembled and unassembled genome data from the same species, and also confirmed that repeat estimates derived from unassembled genomic shotgun datasets are effectively independent of the amount of sequence data obtained." (Results, first section, Supplementary Fig. 1.)
- Microsatellites. "genomic SSR content in some snake species is the highest of any previously studied vertebrate (e.g., 14% according to RepeatMasker estimates in *Coniophanes fissidens*)" (Results, "Unparalleled microsatellite abundance").
- Seeding test: surveyed the regions next to the two most expanded motifs (AATAG, ATAG) "in eight complete reptile genome assemblies" and found support for CR1-L3 LINEs seeding them (Results).
- Link to population size: tested whether LINE abundance, age and truncation (3':5' read depth ratio) correlate with effective population size Ne (Results, last analysis).
- GC: "significant relationships between GC content and total TE content, as well as GC and total microsatellite content, in lizards and colubroid snakes" (Results).
</details>

Weaknesses / contradictions: only 12 assemblies, so most results rest on reads, and low-coverage unassembled reads cannot place repeats near genes; the GBE 2024 study (section 14) later used 113 assemblies for CR1. Microsatellite counts depend on the assembler and read length: the paper's check (Supplementary Fig. 1) is not shown in the text I read.

## 16. ERGA pilot: 98 European species, QC against the EBP standard (McCartney et al. 2024)

DOI 10.1038/s44185-024-00054-6 (*npj Biodiversity* 3, "The European Reference Genome Atlas: piloting a decentralised approach to equitable biodiversity genomics"). Full text, PMC11408602.

Summary: a pilot of 98 species from 33 countries, produced by many labs and sequencing centres under shared rules: sample and metadata standards (DToL-based), vouchering, HiFi or ONT assembly workflows, a three-step check (QC metrics, internal peer review, manual curation), and optional annotation by the team or by Ensembl. It reports how many assemblies met the EBP standard (6.C.Q40 as the minimum) and where they fell short, including a snake.

<details><summary>Broader coverage</summary>

- Rule for a "reference genome". "A requirement for becoming an ERGA reference genome was that the genome assembly reached, at minimum, the EBP standard for assembly quality ... we developed assembly guidelines with workflows tailored for both ONT and HiFi-based genome assemblies. The use of these workflows was not mandatory, and any assembly workflow would be accepted if the resulting assembly met the appropriate assembly quality." (Results, "Genome assembly and annotation".) Each team reported "a contaminant assessment, K-mer metrics, Hi-C map and graph production, gene prediction analyses, and a set of summary statistics", then internal peer review, then manual curation.
- Result against the standard. "From the 30 reference genome assemblies with a 'Curated' or 'Pre-curation' status, we found 14 cases where the assemblies do not meet the quality standard 6.C.Q40 EBP standard criteria ... both fall short in terms of contig contiguity (N50 < 1 Mbp)"; "a minimum criteria set for vertebrates but that cannot be applied to taxa with chromosome length N50 less than 10 Mbp" (Results). Five genomes had more than 1,000 gaps per Gbp, one of them the snake *Vipera ursinii rakosiensis* (Results).
- QV caveat, a point that applies to HiFi-only data. "the average quality value (QV) for HiFi-based assemblies was 61, while for ONT-based it was 38 ... in the case of ONT-based assemblies K-mers were derived from orthogonal Illumina reads from the same individual, whereas in the case of Hifi assemblies the K-mers were derived from the same data used to generate the genome assembly, likely inflating QV estimation due to data-interdependence. Further research is warranted on how to mitigate this issue." (Results.)
- K-mer completeness: "Eleven species showed K-mer completeness below 90%"; "pseudohaploid assemblies ... of heterozygous genomes tend to have lower K-mer completeness" (Results).
- BUSCO: low values for some taxa explained by under-representation in the BUSCO database (a sponge, an acanthocephalan-type animal phylum) (Results).
- Annotation. "Although annotation was not mandatory, we produced sequencing data to support annotation data for 81 species (66 with RNA-Seq data, and 15 IsoSeq data) ... seven genome teams reported that they have a finalised annotation." Ensembl was the default "gold standard annotation" route (Results).
- Samples: sample requirements per data type (long reads, Hi-C, RNA) were formalised; "both voucher specimen(s) and cryopreserved specimen(s)" recommended, with physical and digital e-vouchers (Results, vouchering). Metadata via the DToL schema and the COPO broker.
- Context figure: "INSDC has genome-wide DNA sequence information for just 6480 eukaryotic species (about 0.43% of described species) of which over 63% (4082) are short-read based (draft quality)" (Introduction), same figures as the EBP report (section 8).
</details>

Weaknesses / contradictions: the numbers are for 30 assemblies at "curated or pre-curation" status, not the 98 species, so success rate is not stated for the whole pilot (I found no such overall figure in the text read). The HiFi QV of 61 versus ONT 38 compares different k-mer sources; the authors flag this themselves. The VGP 2021 thresholds (section 2: Q40 and 6.7) and the EBP "6.C.Q40" differ in notation; I did not find a table that reconciles them. Curated numbers on the snake are not given in the text read.

## 17. VGP Phase I (Formenti et al. 2026 preprint; abstract only)

DOI 10.64898/2026.06.24.732306 (bioRxiv, "The Vertebrate Genomes Project Phase I: A global reference genome resource"). **Abstract only**, from the bioRxiv API; the full text was blocked (Cloudflare page) and was not opened.

Summary (abstract): "reference genomes for ~95% of vertebrate orders ... totaling 816 species and 1.6 trillion base pairs of main haplotype sequence ... assembled and annotated over an 8-year period (2018-2026) of rapid advances in genome sequencing, assembly, and annotation methods". A 579-species subset was used for comparative analyses: "reconstruct the genome of the last common ancestor of all vertebrates 500 million years ago, identify diverse modes of sex chromosome evolution, reveal clade-specific three-dimensional genome architecture, discover methylated epigenetic landscapes ... provide a framework for studying gene and pseudogene evolution". A third of the subset concerns threatened species ("Approximately a quarter ... Vulnerable to Critically Endangered").

Weaknesses: nothing on methods or quality metrics can be checked from the abstract. Source request: full text, in particular the assembly-pipeline versions and the quality table, and what it says about reptiles.

## 18. Zoonomia 2023 companion papers: what was done with the 241-way alignment

Nine papers of the *Science* 380 (6643) package, read 2026-12-21 (eight in full text from PMC, one abstract only). The overview (Christmas et al.) is section 4; the gene-projection paper (Kirilenko et al., TOGA) is on [Gene loss methods in mammals](gene-loss-methods-mammals.md). Common pattern: the alignment itself was made once; each paper takes something out of it (per-base conservation scores, conserved elements, orthologous sequences, ancestral sequences, neutral sites) and joins it to other data. Supplements were not opened for any of them: software versions, neutral-model details and most tables are source requests.

### 18a. Base-pair constraint and human disease (Sullivan et al. 2023)

DOI 10.1126/science.abn2937. Full text, PMC10259825.

Summary: phyloP scores across 240 placental mammals mark 3.26 % of the human genome as constrained at a false discovery rate of 5 % (phyloP ≥ 2.27); 57.6 % of coding bases and, in absolute terms, mostly noncoding bases. Constrained bases carry a 7.8-fold enrichment of SNP heritability over 63 GWAS. The key methodological point: 43 primates alone were too few for single-base phyloP.

<details><summary>Broader coverage</summary>

- Score and cutoff. "Placental mammalian constraint was estimated using phyloP scores (17) across 240 species for 2,852,623,265 bases in the human genome"; "We defined a base as constrained in mammals if its phyloP score was ≥2.27 [false discovery rate (FDR) 0.05 threshold]. At this threshold, 100,651,377 bases or 3.26% of the human genome is constrained." (Results.)
- Power depends on total branch length. For primates they switched to phastCons: "phyloP scores were unable to detect single-base constraint in primates owing to lack of power and were too noisy to lead to significant h2 enrichment"; "constraint scores obtained only from primate species have lower resolution (10 to 100 bp; Fig. 2B) because these are based on fewer species (43), from a single mammalian order, and thus have shorter branch length." (Results.)
- Main numbers: "3.3% of bases in the human genome are significantly constrained, including 57.6% of coding bases. Most constrained bases (80.7%) are noncoding"; heritability enrichment "7.8-fold ... even higher in primates (11.1-fold)". Gene-level score: the fraction of coding bases with phyloP ≥ 2.27.
- Alignment failures look like missing constraint: the Fig. 4 legend flags "56 genes whose CDS bases are in complex regions that align poorly".
- Validation needs human data: TOPMed variants, GWAS, ClinVar, ENCODE.
</details>

Weaknesses / contradictions: "primate constraint has a stronger heritability enrichment than mammalian constraint in noncoding regions" (Discussion), so adding distant species does not simply add information for fast-turnover regulatory sequence. The neutral model and phyloP version are not in the main text.

### 18b. Human regulatory elements across mammals (Andrews et al. 2023)

DOI 10.1126/science.abn7930. **Abstract only** (no open full text found; Europe PMC lists it as subscription).

Summary from the abstract: ENCODE candidate cis-regulatory elements (0.92 million) and transcription factor binding sites (15.6 million) were traced through the alignment; "We identified 439,461 cCREs and 2,024,062 TFBSs under evolutionary constraint"; "About 20% of TFBSs are transposable element-derived and exhibit intricate patterns of gains and losses during primate evolution". Methods and thresholds: source request.

### 18c. Human-specific deletions of conserved elements (Xue et al. 2023)

DOI 10.1126/science.abn2253. Full text, PMC10202372.

Summary: 10,032 short human-specific deletions (mean 2.56 bp) remove conserved bases ("hCONDELs"); a massively parallel reporter assay in six cell types found 800 with species-specific regulatory effects. The discovery used a separate 11-genome Multiz alignment, not the Zoonomia one; Zoonomia phyloP was used afterwards as a filter.

<details><summary>Broader coverage</summary>

- Discovery set. "a chimpanzee (panTro4)–anchored multiple sequence alignment was created using Multiz (v. 11.2)" from 11 genomes; conserved elements by phastCons with a neutral model from phyloFit on fourfold degenerate sites (Methods).
- Role of Zoonomia. "The Zoonomia alignment was not the same animal sequence alignment that was used to construct the initial 11-species alignment ... At the start of this project, the Zoonomia phyloP scores were not available." (Methods.)
- Checking that a deletion is real. "Pairwise alignments in general have been known to produce spurious indel calls, and the exact indel position may be misrepresented"; candidates were re-tested with population reads, and 29.1 % were removed as not fixed (Methods).
- Results: "MPRA identified 800 (7.97%) hCONDELs with significant regulatory differences between species". The authors expect the approach to extend to "hind limb loss in whales or echolocation in bats" (Discussion).
</details>

Weaknesses / contradictions: hCONDELs "remove sequences that are less constrained than controls" (Results), so they are conserved but not the most conserved. Sullivan et al. (18a) present Xue et al. as the companion test of constraint, but the discovery step does not use the 240-mammal alignment. The two element counts in Results and Methods (1,371,766 and 1,398,973) are not reconciled in the text read.

### 18d. Human accelerated regions and 3D genome (Keough et al. 2023)

DOI 10.1126/science.abm1696. Full text, PMC10999243.

Summary: a new Nextflow pipeline (AcceleratedRegionsNF, built on PHAST) tests conserved elements for faster change on one chosen branch. On the human branch it found 312 accelerated regions ("zooHARs"), 141 on the chimpanzee branch; they were then related to human-specific structural variants and to new Hi-C in human and chimpanzee neural progenitor cells.

<details><summary>Broader coverage</summary>

- Method. "This required optimizing modeling parameters in the PHAST software package for large, multiple-sequence alignments"; "we ran AcceleratedRegionsNF (29) on the genome-wide, multiple-sequence alignments of 241 mammals ... specifying the branch from the chimpanzee-human ancestor to modern humans as the lineage to test for acceleration and using a false discovery rate threshold of 5%" (Results; Methods).
- Results: 312 zooHARs, "86% also have signatures of positive selection"; of 276 tested in a reporter assay, "139 (50.1%)" drove expression.
- Assembly quality changes the count, in the authors' words: fewer chimpanzee accelerated regions "may instead be attributable to the lower quality of the chimpanzee reference genome and the strict quality control filtering".
</details>

Weaknesses / contradictions: the link between accelerated regions and structural variants is correlative ("we cannot rule out the possibility that the accelerated region changed before the structural variant"), and "most TADs containing hsSVs with high disruption scores do not contain zooHARs". Pipeline versions sit in ref 29 (source request).

### 18e. A dated tree from the alignment (Foley et al. 2023)

DOI 10.1126/science.abl8189. Full text, PMC10233747.

Summary: species trees from nearly neutral sites chosen by phyloP, 2,164 locus trees from 100-kb windows, and divergence times from 316 independent 100-kb windows with MCMCtree and 37 soft-bounded fossil calibrations. Placental origin about 102 million years ago. Three reference views of the alignment (human, dog, reconstructed root) were used to limit reference bias.

<details><summary>Broader coverage</summary>

- Reference bias. "a human-referenced alignment (HRA), a dog-referenced alignment (DRA), and a root-referenced alignment (RRA) that was imputed from the inferred placental ancestor" (Results).
- Neutral sites. "we also identified conserved, accelerated, and nearly neutral evolving SNPs from a distribution of HRA sites ranked by PhyloP conservation scores"; SVDquartets on sites "spaced by a minimum of 1 kb" (Results).
- Dating. "estimated molecular time trees using MCMCtree in PAML ... from 316 independent 100-kb windows spread across the three autosomes and the X chromosome, using 37 soft-bounded fossil calibrations for 65 taxa" (Results).
- Admitted limits: "Because of the absence of nonplacental outgroups in our alignment, the root position was assumed"; some ordinal dates were sensitive "to different fossil calibration strategies".
</details>

Weaknesses / contradictions: the authors contrast their dates with studies that gave superordinal splits 10-15 million years younger (refs 8, 10, 32, not opened). No outgroup outside placentals in the alignment.

### 18f. Transposable elements in 248 assemblies (Osmanski et al. 2023)

DOI 10.1126/science.abn1430. Full text, PMC11103246.

Summary: not an alignment analysis. RepeatModeler on 248 assemblies, 1 to 19 rounds of manual curation per species, 25,676 consensus sequences (8,263 new, deposited in Dfam). TE content 27.6-74.5 %; recent accumulation (under 4 % divergence) varies far more than total content. Assemblies with contig N50 below 20 kb were not used for discovery.

<details><summary>Broader coverage</summary>

- Recipe. Consensus from up to 50 BLAST hits "aligning BLAST hits with MUSCLE, trimming alignments with trimAl (-gt 0.6 -cons 60)"; "Files that resulted in <10 BLAST hits were discarded"; artefacts removed: processed pseudogenes (152), small-RNA models (49), "More than 210 models were such artifacts" (tandem SINE joins) (Methods).
- Assembly quality floor and check. Assemblies with "a low N50 value (<20,000)" were excluded, "This left us with 205 species as substrates"; "lower-quality assemblies as measured by N50 or BUSCO completeness did not yield lower or higher rates of observed TE accumulation (figs. S1 and S2)".
- Age scale. Young TEs = "K2P genetic distances <4% ... approximates 20 million years or less since insertion, based on a general mammalian neutral mutation rate of 2.2 x 10-9".
</details>

Weaknesses / contradictions: one mutation rate for all species ("limits the accuracy of species-specific temporal estimations", authors); "Partially overlapping fragments of potentially the same TE were not addressed". Compare Gable et al. 2023 (section 13), who write that assembly quality "can greatly affect the estimation of genomic repeats"; Osmanski et al. report no effect on recent-TE rates in their set.

### 18g. Demographic history, diversity and extinction risk from single genomes (Wilder et al. 2023)

DOI 10.1126/science.abn5856. Full text, PMC10184782.

Summary: one genome per species (240 species) gives PSMC history, heterozygosity, runs of homozygosity and substitutions against reconstructed ancestors; threatened species had smaller historical effective population size (mean 18,950 vs 27,839). Genomic features alone predicted threat status with AUROC 0.69-0.82, ecological traits alone 0.88.

<details><summary>Broader coverage</summary>

- Data. "The genome assemblies varied in quality, with contig N50 values ranging from 1 KB to 56 MB"; short reads "usually from the reference individual" (Materials and methods).
- Tools. "BWA mem (version 0.7.15) ... GATK (version 3.6)"; "PSMC (version 0.6.5-r67)" on "scaffolds >50KB in length"; runs of homozygosity from "the ratio of heterozygous to callable positions in non-overlapping, 50-kb windows" with a two-component Gaussian mixture model.
- Use of the alignment. Substitutions per species from "halBranchMutations tool in the Comparative Genomics Toolkit" against "the closest reconstructed ancestral sequence"; functional classes from phyloP > 2.27 and SnpEff on lifted human exons.
- Performance. "Models including only genomic features and no ecological variables (17 models; AUROC ranged from 0.69–0.82) performed worse than models including only ecological variables (1 model; AUROC 0.88)".
</details>

Weaknesses / contradictions: "the limitations of assuming that single genomes are representative of a species" (authors); "species with proportionally fewer substitutions at evolutionarily conserved sites were more likely to be threatened (phyloglm, p=1.38e-05; fig. S4C)", opposite to the missense result, discussed as possible purging. One mammalian mutation rate for all PSMC scaling.

### 18h. Enhancers to traits with machine learning (Kaplow et al. 2023, TACIT)

DOI 10.1126/science.abm7993. Full text, PMC10322212.

Summary: neural networks trained on open-chromatin data from a few species predict enhancer activity at orthologous regions (taken from the Cactus alignment) in 222 mammals; phylogenetic regression with permutations then links predicted activity to traits. For brain size, a conservation-rate method (RERconverge) found one region; TACIT found 49 motor cortex regions.

<details><summary>Broader coverage</summary>

- Why the Cactus alignment: orthologs found "using the Zoonomia Cactus alignment, as this alignment is reference-free and can account for multiple types of structural rearrangements, including translocations and inversions" (Results).
- Requirements: "TACIT requires enhancer activity data from at least two species" (Discussion); phenotypes for 158 species (brain size residuals).
- Statistics: phylolm/phyloglm, phylogenetic permulations, Benjamini-Hochberg "q < 0.15", chosen as tolerant because associations are "in part as hypotheses".
- Comparison: RERconverge "found no associated proteins and only one associated OCR".
</details>

Weaknesses / contradictions: predictions are "limited to identifiable orthologs of experimentally identified candidate enhancers", and unalignable enhancers "are more common when applying TACIT to more distantly related species" (Discussion). FDR 0.15 is permissive.

### 18i. One historic dog genome read against the constraint track (Moon et al. 2023)

DOI 10.1126/science.abn5887. Full text, PMC10184777.

Summary: a 40.4x genome from a taxidermied sled dog (Balto) was compared with 688 modern dog and wolf genomes; the alignment was used only through phyloP constraint on the dog-referenced view, to rank which of the dog's variants are likely to matter. Constrained missense variants were enriched in tissue-development genes (3.02-fold, FDR p = 0.013).

<details><summary>Broader coverage</summary>

- Constraint use. "We identified evolutionarily constrained bases using phyloP evolutionary constraint scores from the dog-referenced version of the 240 species Zoonomia alignment"; cutoffs "phyloP score above the FDR 0.05 cutoff of 2.56" and 3.52 for FDR 0.01 (Results; Methods).
- One genome per population: "we selected one individual at random from each breed or population (57 dogs total)" to define rare variants.
</details>

Weaknesses / contradictions: "Balto was no more likely to carry such variants than dogs from 54 other populations (fig. S6)" (authors); the enrichment is one individual against a gene-set background among many tests. Note the dog-referenced FDR 5 % cutoff (2.56) differs from the human-referenced one (2.27, section 18a): the cutoff depends on the reference view.
