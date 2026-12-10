---
title: Mitogenome assembly, NUMT filtering and heteroplasmy calling - tools and benchmarks
type: literature-digest
---

> Type: literature digest. Survey made 2026-12-10. Read levels vary per source and are stated in each entry.
> Use when the topic is: assembling a mitogenome from whole-genome reads (short reads, HiFi, CLR, ONT, low-input PCR libraries), NUMTs (nuclear copies of mitochondrial DNA), heteroplasmy (a mix of mtDNA variants inside one individual) calling, benchmarks with a known truth, choosing comparator tools for a mitogenome pipeline.
> Related page: [Two mitochondrial haplotypes in one animal](../mtdna-two-haplotypes-one-animal/) (biology and evidence: length and point heteroplasmy, mixtures, PCR artefacts).

# Mitogenome assembly, NUMTs and heteroplasmy: tools and benchmarks

<!-- lit-index:start -->
<nav class="lit-index" markdown="0">
<h2 id="index-of-works">Index of works (30)</h2>
<p class="lit-index-sec">Entries</p>
<ol><li value="1"><a href="#src-1">1. MitoHiFi (HiFi assembly)</a></li><li value="2"><a href="#src-2">2. NOVOPlasty (short-read assembly)</a></li><li value="3"><a href="#src-3">3. GetOrganelle (short-read assembly)</a></li><li value="4"><a href="#src-4">4. NOVOPlasty heteroplasmy module</a></li><li value="5"><a href="#src-5">5. Nanopore mixture benchmark for low-frequency mtDNA variants</a></li><li value="6"><a href="#src-6">6. Illumina two-person mixture benchmark</a></li><li value="7"><a href="#src-7">7. Comparison of multiple mtDNA variant callers</a></li><li value="8"><a href="#src-8">8a. NUMT false heteroplasmy in a pig study</a></li><li value="9"><a href="#src-9">8b. Planted NUMT co-amplification in human</a></li><li value="10"><a href="#src-10">8c. Nuclear-mitochondrial sequence similarity and read length (in silico)</a></li><li value="11"><a href="#src-11">9. gnomAD mtDNA pipeline</a></li><li value="12"><a href="#src-12">10a. mtDNApipe (capture-based, UMI)</a></li><li value="13"><a href="#src-13">10b. MitoRS (rolling-circle amplification)</a></li><li value="14"><a href="#src-14">10c. NUMT detection false positives in a repeat-rich genome</a></li><li value="15"><a href="#src-15">11. MitSorter (ONT, sorting reads by methylation)</a></li><li value="16"><a href="#src-16">12. Himito (HiFi and ONT, graph-based)</a></li><li value="17"><a href="#src-17">13. MitoScope (Nextflow, ONT and PacBio)</a></li><li value="18"><a href="#src-18">15. mitoVGP (CLR, ONT, HiFi with short-read polish)</a></li><li value="19"><a href="#src-19">16a. MitoZ (short reads, animals)</a></li><li value="20"><a href="#src-20">16b. MitoFlex (short reads, animals)</a></li><li value="21"><a href="#src-21">17. mtDNA-Server 2 (mitoverse, human, BAM input)</a></li><li value="22"><a href="#src-22">18. haplocheck (contamination or heteroplasmy)</a></li><li value="23"><a href="#src-23">19. Organelle_PBA (CLR, 2017)</a></li><li value="24"><a href="#src-24">20. Oatk (HiFi, plant organelles)</a></li><li value="25"><a href="#src-25">21. MitoHPC (human Illumina WGS)</a></li><li value="26"><a href="#src-26">22. Cas9 enrichment with ONT and the baldur caller</a></li><li value="27"><a href="#src-27">23. iMiGseq (single-molecule UMI tagging)</a></li><li value="28"><a href="#src-28">24. Systematic comparison of human mitogenome assemblers</a></li><li value="29"><a href="#src-29">25. NUMT bias toward the reference allele (in silico)</a></li><li value="30"><a href="#src-30">26. MITGARD (RNA-seq and long reads)</a></li></ol>
</nav>
<!-- lit-index:end -->

## What this page is

A digest of a literature survey made on 2026-12-10 for the mitogenome research plan (C:\work\mito_research\PLAN.md). The source of this page is the survey file C:\work\mito_research\LIT_SURVEY.md; no new source was opened for the page. Read levels vary: some papers were read as full text through a summarising fetch tool (a model that summarises the page, so wording and numbers were not checked against the PDF), many only as abstract, some only as a GitHub README. Numbers are as reported by the survey and were not re-checked against the PDFs. Sentences in the entries are paraphrases; the survey notes were not verified word for word. Abbreviations: HiFi = PacBio high-fidelity long reads; CLR = PacBio continuous long reads (noisier); ONT = Oxford Nanopore Technologies reads; VAF = variant allele frequency (share of reads carrying a variant); UMI = unique molecular identifier (a tag on each starting molecule); 5mC = 5-methylcytosine (DNA methylation); NUMT = nuclear copy of mitochondrial DNA; WGS = whole-genome sequencing; PE = paired-end; SNV = single-nucleotide variant; QV = consensus quality value; INSDC = the public sequence databases (GenBank, ENA, DDBJ); HPRC = Human Pangenome Reference Consortium; GIAB = Genome in a Bottle; SMaHT = Somatic Mosaicism across Human Tissues network; ddPCR = droplet digital PCR; LR-PCR = long-range PCR.

## Comparison table from the survey

Read level (R): F = full text through a fetch tool, A = abstract only, R- = README only. Truth means a planted or independent truth set in the paper.

| tool | reads | NUMT handling | heteroplasmy | truth | maintained | R |
|---|---|---|---|---|---|---|
| NOVOPlasty | short, seed and extend | not described in abstract | yes, with haplotype linking (entry 4) | public genomes; heteroplasmy benchmark unknown | GitHub, date not checked | A |
| GetOrganelle | short | not stated | no | published plant data | yes (GPL3), date not checked | A |
| MitoZ / MitoFlex | short | none stated | no | 50 public mitogenomes (self-reported) | GitHub, date not checked | A |
| MToolBox | short, human | not confirmed | yes (VCF) | simulated, per search summary | unknown | not read |
| MitoHiFi | HiFi | read-length and contig-size cut only | contigs kept separate, no calling | none planted; 60 vs INSDC | GitHub MIT, date not checked | F |
| mitoVGP | CLR/ONT/HiFi plus short-read polish | length cut plus BLAST | repeat-length only | 125 species, QV 41.25, NOVOPlasty comparison | GitHub, date not checked | F (66 %) |
| Himito | HiFi, ONT | supplementary-alignment tags plus 5mC (human premise) | graph plus permutation test, 1-10 % | yes: HPRC, mixtures, HapMap cell-line mix | GitHub MIT, 193 commits | F |
| MitoScope | HiFi, ONT | soft-clip > 200 bp and CpG methylation > 50 % read filters | yes (baldur, Sniffles2) | yes: SMaHT HapMap six-cell-line mixture, 98 SNVs + 13 indels | MIT, v0.6.1 | F (owner's Chrome) |
| MitSorter | ONT only | methylation sorting | no (feeds callers) | no truth set | GitHub | F |
| MitoHPC | Illumina, human | remap to chrM plus NUMT regions, two-pass consensus | Mutect2/Mutserve, 3 % | yes: 30 synthetic sets, 43 sites at 18 % | GitHub | F |
| mtDNA-Server 2 / Mutserve | short, human | not in abstract | SNV plus indel | Mutserve best in entries 5 and 7 | web plus code | A |
| baldur (Cas9 / ONT) | ONT | wet-lab only | maximum-likelihood, strand tests, phased, 0.5 % | Illumina as truth, 14-15 samples | GitHub | F |
| iMiGseq | ONT, HiFi | primer design | per-molecule UMI, below 1 % | strain mixtures plus ddPCR | GitHub, Zenodo | F |
| haplocheck | any mtDNA calls, human tree | not applicable | contamination vs heteroplasmy | simulations plus amplicon mixtures | yes | A |
| MitoNumt | HiFi | assembly vs NUMT check | no | none | see the cat page | F (other page) |
| fishread + ReadExtend (lab tools) | short, long | unique-word filter (7,754 of 15,452 words dropped, HG002) | AMBIG calls with depth rules | HG002, mouse, *Lacerta*, *Buergeria* | own | not applicable |

## Entries

The entry numbers follow the survey item numbers (8a-8c and 10a-10c are separate sources; Himito merges survey items 12, 12b and 14).

<hr class="entry-sep" id="src-1">

### 1. MitoHiFi (HiFi assembly)

Uliano-Silva M. et al. 2023. MitoHiFi: a python pipeline for mitochondrial genome assembly from PacBio high fidelity reads. *BMC Bioinformatics* 24: 288. [doi:10.1186/s12859-023-05385-y](https://doi.org/10.1186/s12859-023-05385-y). Code: https://github.com/marcelauliano/MitoHiFi (MIT licence; last code update not checked). Read level: full text (PMC10354987) through a summarising fetch tool.

**In short.** It takes HiFi reads or contigs, maps them to the mitogenome of a related species, assembles with hifiasm and keeps the contig that looks like the mitogenome. NUMT reads are removed only by a read-length rule.

<details><summary>More</summary>

- Needs a related mitogenome reference. Reads longer than the reference are dropped as likely NUMT. Contigs are kept if more than 50 % of the length is covered by BLAST, coverage is below 5x and size is above 80 % of the reference. Circularisation is by self-BLAST (overlap above 220 bp). Annotation by MitoFinder or MITOS. Several candidate contigs are kept, because hifiasm often returns more than one (sequencing error with high coverage, or true heteroplasmy).
- Validation: no planted truth. 374 genomes assembled (Darwin Tree of Life, VGP, ASG); 60 compared with INSDC mitogenomes by FastANI, most above 96 % identity; 16 were larger than the published ones (repeats). The NUMT filter was judged effective from one IGV screenshot of one species (*Andrea bucephala*, Additional file 4).
- NUMT handling: read-length cut and contig-size cut only. No test of NUMTs that are nearly identical to mtDNA and shorter than the mitogenome.
- Heteroplasmy: the abstract says variants are assembled independently; no calling, no frequencies, no floor.

</details>

⚠ Weaknesses and contradictions: a length filter cannot remove NUMT reads shorter than the mitogenome, which is the typical case. No truth set. Only 25x nuclear HiFi tested. Reference dependent; plants and fungi need manual work. The paper says short-read tools cannot resolve repeats and NUMTs but gives no head-to-head test. Himito (entry 12) reports that MitoHiFi often failed at 10x depth, which sits badly with the length-only NUMT rule.

<hr class="entry-sep" id="src-2">

### 2. NOVOPlasty (short-read assembly)

Dierckxsens N., Mardulyn P., Smits G. 2017. NOVOPlasty: de novo assembly of organelle genomes from whole genome data. *Nucleic Acids Research* 45: e18. [doi:10.1093/nar/gkw955](https://doi.org/10.1093/nar/gkw955). Code: https://github.com/ndierckx/NOVOPlasty (last update not checked). Read level: abstract only (PubMed).

**In short.** Short Illumina reads are extended from one seed sequence (related or even distant) into a circular contig. It is the closest in design to the lab seed-and-extend walk (ReadExtend), so it is the main comparator for short reads.

<details><summary>More</summary>

- Seed-and-extend assembly from short-read WGS.
- Validation: real data sets (*Gonioctena intermedia*, *Avicennia marina*, *Arabidopsis*, rice) against known or own references. The abstract claims accuracy above 99.99 %, under 30 minutes, at most 16 GB of memory.
- NUMT handling and heteroplasmy: not stated in the abstract. A heteroplasmy-reporting option exists according to later documentation, but this was not verified (see source request S8).

</details>

⚠ Weaknesses and contradictions: abstract only, so nothing is known here about NUMT handling. No planted truth known from the abstract. In the human comparison (entry 24) it did well at 10x depth and used the least memory; in mitoVGP (entry 15) the comparison had 4 internal failures and the length differences were missing repeats.

<hr class="entry-sep" id="src-3">

### 3. GetOrganelle (short-read assembly)

Jin J.-J. et al. 2020. GetOrganelle: a fast and versatile toolkit for accurate de novo assembly of organelle genomes. *Genome Biology* 21: 241. [doi:10.1186/s13059-020-02154-5](https://doi.org/10.1186/s13059-020-02154-5). Code: https://github.com/Kinggerm/GetOrganelle (GPL-3). Read level: abstract only.

**In short.** Short reads are used for baiting and iterative mapping, then a SPAdes graph is filtered and disentangled; all circular configurations are reported. Plant-focused.

<details><summary>More</summary>

- Validation: 50 published plant datasets; 47 plastomes recovered; more accurate than NOVOPlasty by mapping (no planted truth). Mitogenomes were also assembled, but animal results are not stated in the abstract.
- NUMT handling and heteroplasmy: not in the abstract.
- In the independent human comparison (entry 24) it had the best SNP F1 at 10x (0.919).

</details>

⚠ Weaknesses and contradictions: abstract only; plant benchmark, animal use is common but is not the benchmark of the paper.

<hr class="entry-sep" id="src-4">

### 4. NOVOPlasty heteroplasmy module

Dierckxsens N., Mardulyn P., Smits G. 2020. Unraveling heteroplasmy patterns with NOVOPlasty. *NAR Genomics and Bioinformatics*. [doi:10.1093/nargab/lqz011](https://doi.org/10.1093/nargab/lqz011) (PubMed-checked). Read level: abstract only.

**In short.** From short reads it finds sites that vary inside one individual in mitochondrial or chloroplast DNA, and assembles around each such site to link the sites into haplotypes. It is the only tool found that links heteroplasmic sites by local assembly.

<details><summary>More</summary>

- Detects intra-individual polymorphisms and reconstructs partial or complete haplotypes.
- Validation: the abstract says it was benchmarked against other methods and was more accurate than any earlier method; whether the truth was planted is not stated (source request S1).
- Why it matters: closest in spirit to the ambiguous-base calls of the lab ReadExtend tool.

</details>

⚠ Weaknesses and contradictions: abstract only; the kind of truth, and how NUMT is told from true heteroplasmy, are not known (a search summary claimed it helps decide this, not verified).

<hr class="entry-sep" id="src-5">

### 5. Nanopore mixture benchmark for low-frequency mtDNA variants

Authors not read. 2022. Benchmarking low-frequency variant calling with long reads on mtDNA. *Frontiers in Genetics*. [doi:10.3389/fgene.2022.887644](https://doi.org/10.3389/fgene.2022.887644). Read level: abstract only.

**In short.** Mixtures of four human mtDNA haplotypes at known low shares were sequenced on ONT; several callers were tested. Mutserve2 was best.

<details><summary>More</summary>

- Truth: six planted mixtures of four haplotypes at 5, 2 and 1 %; Illumina NextSeq data as gold standard. Two Guppy versions, minimap2 against Ngmlr aligners, callers Mutserve2, Freebayes and Nanopanel2.
- Numbers from the abstract: mean read length 11 kb, mean quality 15; Mutserve2 F1 above 0.99 at 5 %, above 0.54 at 2 %, above 0.70 at 1 %; false-positive allele frequency below 0.06 with minimap2 against below 0.17 with Ngmlr.
- Usable as a truth design; data accessions are still needed (source request S2).

</details>

⚠ Weaknesses and contradictions: SNVs only; no NUMT; indels not mentioned in the abstract. The F1 at 2 % is lower than at 1 % (0.54 against 0.70), which the abstract does not explain.

<hr class="entry-sep" id="src-6">

### 6. Illumina two-person mixture benchmark

Authors not read. 2021. Analyzing low-level mtDNA heteroplasmy: pitfalls and challenges. *International Journal of Molecular Sciences* 22: 935. [doi:10.3390/ijms22020935](https://doi.org/10.3390/ijms22020935). Read level: abstract only.

**In short.** Two-person mtDNA mixtures show that sensitivity and specificity depend strongly on the polymerase and on the caller.

<details><summary>More</summary>

- Mixtures from 50 down to 0.5 % VAF, 3 polymerases, 6 variant callers, 48 samples on MiSeq, two amplification protocols (PCR-amplified libraries are relevant to low-input work).
- The authors provide an artificial heteroplasmy benchmark dataset; accession needed (source request S3).

</details>

⚠ Weaknesses and contradictions: abstract only; no effect sizes read; human only.

<hr class="entry-sep" id="src-7">

### 7. Comparison of multiple mtDNA variant callers

Authors not read. 2022. Benchmarking multiple mtDNA variant callers. *Frontiers in Genetics*. [doi:10.3389/fgene.2022.692257](https://doi.org/10.3389/fgene.2022.692257). Read level: abstract only.

**In short.** Callers agree on homoplasmic variants but almost never agree on heteroplasmic ones. Mutserve was best on the synthetic set.

<details><summary>More</summary>

- Human WGS; a public synthetic gold standard; callers Mutserve, mitoCaller, MitoSeek, MToolBox, GATK best practice; 126 trios (maternal inheritance used as an accuracy measure).
- Concordance between callers for heteroplasmic variants was only 2.8-3.6 % (at 5 % and 1 % thresholds).

</details>

⚠ Weaknesses and contradictions: human only; the NUMT effect was not isolated; the synthetic set is not identified here (source request S6).

<hr class="entry-sep" id="src-8">

### 8a. NUMT false heteroplasmy in a pig study

Authors not read. 2020. Porcine mtDNA sequencing, false intra-individual polymorphisms. *Briefings in Bioinformatics*. [doi:10.1093/bib/bbz060](https://doi.org/10.1093/bib/bbz060). Read level: abstract only.

**In short.** Whole-genome sequencing gave more false intra-individual variants than capture or long-PCR enrichment, which shows that NUMTs create false heteroplasmy in a non-human mammal.

<details><summary>More</summary>

- Truth: Sanger sequencing at 5 % sensitivity as gold standard.
- WGS had less mapping specificity than capture or long-PCR enrichment; VarScan was the best caller (minimum frequency 0.25).

</details>

⚠ Weaknesses and contradictions: abstract only; the Sanger gold standard cannot see variants below about 5 %.

<hr class="entry-sep" id="src-9">

### 8b. Planted NUMT co-amplification in human

Authors not read. 2020. *Mitochondrion*. [doi:10.1016/j.mito.2019.10.006](https://doi.org/10.1016/j.mito.2019.10.006). Read level: abstract only.

**In short.** A real NUMT 98 % identical to mtDNA was PCR co-amplified with mtDNA and sequenced; false variant calls appear at low frequency even with very high depth. This is the nearest published design to a planted NUMT.

<details><summary>More</summary>

- Chr1 NUMT (GRCh38 631910-634079) co-amplified with mtDNA, MiSeq.
- Numbers: minor allele frequency below 1.5 % gave false calls even above 3000x; above 3 % was clean at about 1000x; 1.5-3 % needed at least 3000x.

</details>

⚠ Weaknesses and contradictions: abstract only; a single NUMT at one divergence; the planted NUMT is physical, not simulated at several divergences.

<hr class="entry-sep" id="src-10">

### 8c. Nuclear-mitochondrial sequence similarity and read length (in silico)

Authors not read. 2016. *BMC Genomics*. [doi:10.1186/s12864-016-3375-x](https://doi.org/10.1186/s12864-016-3375-x). Read level: abstract only.

**In short.** The length of stretches shared between nuclear DNA and chrM varies 25-fold along chrM, so how much of chrM can be called free of NUMT depends strongly on read length.

<details><summary>More</summary>

- Longest shared or similar (one mismatch) subsequences vary 25-fold along chrM. Reads of 36, 76 and 150 bases allow NUMT-free calling in 20.4, 44.5 and 67.9 % of chrM; single reads of 417 bases cover 100 %.
- Supports the unique-word idea of the lab fishread tool; the fishread demo counted 7,754 of 15,452 25-mers shared (per the research plan).

</details>

⚠ Weaknesses and contradictions: abstract only; in silico, human only.

<hr class="entry-sep" id="src-11">

### 9. gnomAD mtDNA pipeline

Authors not read. 2022. *Genome Research*. [doi:10.1101/gr.276013.121](https://doi.org/10.1101/gr.276013.121) (PubMed-checked). Read level: abstract only.

**In short.** Large-scale human mtDNA calling with a Mutect2 mitochondrial mode; NUMT false positives can account for most putative heteroplasmies when mtDNA copy number is low.

<details><summary>More</summary>

- Human WGS, 56,434 samples; variants reported at heteroplasmy of 10 % or more; 98 % of calls homoplasmic.

</details>

⚠ Weaknesses and contradictions: 10 % threshold, no truth set, designed for the human NUMT set.

<hr class="entry-sep" id="src-12">

### 10a. mtDNApipe (capture-based, UMI)

2026. mtDNApipe. *Analytical Chemistry*. [doi:10.1021/acs.analchem.5c05068](https://doi.org/10.1021/acs.analchem.5c05068). Read level: abstract only.

**In short.** A capture-based pipeline that filters soft-clipped reads as NUMT-like and removes duplicates using endogenous UMIs.

<details><summary>More</summary>

- More than 80 % fewer false positives in the low-frequency range, judged on technical replicates (no planted truth in the abstract).

</details>

⚠ Weaknesses and contradictions: abstract only; replicate agreement is not a truth set.

<hr class="entry-sep" id="src-13">

### 10b. MitoRS (rolling-circle amplification)

2017. MitoRS. *BMC Genomics*. [doi:10.1186/s12864-017-3695-5](https://doi.org/10.1186/s12864-017-3695-5). Read level: abstract only.

**In short.** Rolling-circle amplification from only 5 ng of input, with 1 % as the lower limit for quantifying SNVs. Relevant to low-input amplified libraries.

<details><summary>More</summary>

- Benchmarked, but the kind of truth is not stated in the abstract.

</details>

⚠ Weaknesses and contradictions: abstract only; kind of truth unknown.

<hr class="entry-sep" id="src-14">

### 10c. NUMT detection false positives in a repeat-rich genome

2024. *Genome Biology and Evolution* (cane toad, *Rhinella marina*). [doi:10.1093/gbe/evae246](https://doi.org/10.1093/gbe/evae246). Read level: abstract only.

**In short.** NUMTFinder, dinumt and PALMER agree with each other, and detection by homology alone inflates NUMT counts in repeat-rich genomes.

<details><summary>More</summary>

- Only the finding above is known from the abstract.

</details>

⚠ Weaknesses and contradictions: abstract only; no numbers read.

<hr class="entry-sep" id="src-15">

### 11. MitSorter (ONT, sorting reads by methylation)

Cox, Varvara, Pesole 2025. *Bioinformatics Advances* 5(1): vbaf135. [doi:10.1093/bioadv/vbaf135](https://doi.org/10.1093/bioadv/vbaf135) (as given on the PMC page PMC12275464; Crossref not separately checked). Code: https://github.com/asvarvara/MitSorter (licence not stated on the page). Read level: full text via the PMC page, through a summarising fetch tool.

**In short.** Human mtDNA CpG sites are unmethylated and NUMTs are methylated, so ONT reads with less than 15 % CpG methylation are called mtDNA. It cleans caller input and is not a caller.

<details><summary>More</summary>

- ONT only (R10.4.1, Dorado 5mC/5hmC model, raw POD5 needed).
- Validation: GIAB HG002-HG004 R10.4.1 and HG008 normal. No planted truth. 99,897 reads in 3 samples; Mitopore calls fell from 7,053 +/- 3,150 to 24 +/- 15; mtDNA-Server 2 calls fell from 9,540 +/- 352 to 25 +/- 17 after sorting; on realignment about 98 % of reads in the NUMT bin overlapped masked-genome hits, against near zero for the mtDNA bin.
- The methylation signal is independent of sequence, so it could act as a NUMT oracle in a rodent project of the lab, but it depends on the taxon.

</details>

⚠ Weaknesses and contradictions: the 15 % cutoff is arbitrary (chosen from a bimodal distribution); few samples; data not shown for 12 private samples; works only if mtDNA is unmethylated (contested earlier); human only, other taxa untested; no sensitivity or accuracy against a truth set.

<hr class="entry-sep" id="src-16">

### 12. Himito (HiFi and ONT, graph-based)

Su, Huang, Durham, ..., Garimella 2026. *Nature Communications* 17: 10668. [doi:10.1038/s41467-026-77418-y](https://doi.org/10.1038/s41467-026-77418-y) (PMC13655166; software Zenodo 10.5281/zenodo.21522817). Preprint: bioRxiv [doi:10.1101/2025.11.03.686348](https://doi.org/10.1101/2025.11.03.686348) (abstract only; full text refused). Code: https://github.com/broadinstitute/Himito (MIT; 193 commits, no releases, no commit date shown). Read level: journal full text (about 89 %) through a summarising fetch tool; README through a fetch summary; the supplement was not opened.

**In short.** One tool that filters NUMT-origin reads, assembles the main mtDNA haplotype, calls heteroplasmic variants and reads 5mC, with truth sets built from assemblies and mixtures. It beats MitoHiFi, especially at low depth.

<details><summary>More</summary>

- Reads: PacBio HiFi, ONT R9 and R10. Presets pacbio, ont-r9, ont-r10, ont-denoised; optional paired short reads to prune the graph. NUMT filter: tags of supplementary whole-genome alignments plus read-level 5mC (reads with more than 20 % of CpGs at methylation likelihood above 0.5 are dropped); threshold scan 0.01-1, values below 0.1 are overly aggressive. The README does not describe the algorithm of the filter step.
- Heteroplasmy: sequence graph plus a permutation test on variant co-occurrence across reads, strand-bias and linkage gates; reports 1-10 % calls and was benchmarked at a 1 % threshold; sensitivity drops at 10x.
- Truth sets, all usable as controls: HPRC Year 1 PacBio (n = 29, above 600x) and Year 2 ONT (n = 10) with HPRC assemblies as truth; in-silico mixtures (n = 25) of real reads from two donors at set ratios (truth = union of assembly variants); the SMaHT HapMap in-vitro mixture of six cell lines (83.5 % HG005, 10 % HG02622, 2 % each HG002, HG02257, HG02486, 0.5 % HG00438; truth from a minigraph-cactus pangenome).
- Numbers: it beats MitoHiFi at all depths, especially at 10x (MitoHiFi often failed there, Fig. 2a); homoplasmic F1 about 0.95 against the HPRC VCF; at 10 % heteroplasmic fraction Himito and Mitorsaw both gave low F1 at 10x and Himito was better above 50x (Fig. 2b); long-read callers beat short-read callers (Mutect2, mtDNA-Server 2, MToolBox) run on long reads (Fig. 2d); memory below 200 MB. Applied to All of Us v8 (2,422 PacBio and 262 ONT samples).
- Unread: NUMT filter precision and recall and data accessions (probably in the supplement; source request S4); the last 12,533 characters of the PMC page.

</details>

⚠ Weaknesses and contradictions: the methylation NUMT filter shares the premise of MitSorter (mtDNA unmethylated); only human tested; the authors say a long-read NUMT caller is planned and not yet built; compared against MitoHiFi only for assembly (MitoScope not in the text); no planted NUMT truth; the HapMap truth comes from assemblies of the donors, not from an independent method. Contradiction with entry 1: MitoHiFi removes NUMT reads by length only, and Himito shows MitoHiFi degrading at low depth. The preprint abstract claimed superiority over existing tools without numbers; the numbers above come from the journal version.

<hr class="entry-sep" id="src-17">

### 13. MitoScope (Nextflow, ONT and PacBio)

Zakarian C. ... Wei C.-L. 2026. MitoScope: a comprehensive mitochondrial genome analysis workflow for long-read sequencing data. bioRxiv v3 [doi:10.64898/2026.04.13.718259](https://doi.org/10.64898/2026.04.13.718259) (licence cc_by_nc). Code: https://github.com/czakarian/mitoscope (MIT; v0.6.1). Read level: full text of v3 read in the owner's Chrome on 2026-12-10 (main text; supplementary tables S5 and S6 not opened). Local copy of the text: `C:\work\mito_research\source_MitoScope_biorxiv_v3_fulltext.txt`.

**In short.** A long-read (PacBio, ONT) pipeline for human mtDNA: reads are picked by k-mers of the human mitogenome, NUMT reads are removed by soft-clip length and CpG methylation, then variants are called with baldur, structural variants with Sniffles2, and an assembly is made with meta-flye. Its read selection is the same idea as fishread (k-mer fishing), but with human words.

<details><summary>More</summary>

- Read selection (Methods): k-mer database (k = 29, KMC3) of the human mitogenome NC_012920.1; a read is kept when it holds more than 2,500 matching k-mers; then minimap2 to the mitogenome.
- NUMT read removal: a read is discarded when more than 200 bp of it is soft-clipped (does not align to the mitogenome) or when more than 50 % of its CpG sites are methylated (site methylated at likelihood 0.5); fold-back reads are removed too.
- Variant calling: baldur (SNV thresholds 0.0005 / 0.0025, indel 0.1), Sniffles2 for heteroplasmic structural variants (min length 5, min support 4).
- Truth: the SMaHT HapMap mixture of six cell lines (83.5 % HG005, 10 % HG02622, 2 % each HG02486, HG02257, HG002, 0.5 % HG00438), allele fractions 0.25-16.5 %; truth set of 98 SNVs and 13 indels; PacBio and ONT downsampled to 30x, 60x, 90x; matched Illumina and duplex sequencing as orthogonal checks.
- Comparison: Himito, Mitorsaw (long reads) and Mutect2 mitochondria mode (short reads). For SNVs on PacBio the tools were nearly identical at matched allele-fraction thresholds; MitoScope had slightly higher sensitivity at default settings. Exact numbers are in supplementary tables S5 and S6 (not opened).
- NUMT discovery: 7-11 non-reference NUMTs per sample in the benchmarking tissues (mean 9.5), about twice the short-read average from the 100,000 Genomes Project; 168 non-reference NUMTs in 359 long-read genomes (SeqFirst-neo).

</details>

⚠ Weaknesses and contradictions: human only (human k-mers and human reference throughout); the methylation premise (mtDNA unmethylated) is the same as MitSorter's and the authors themselves call mtDNA methylation controversial, with PacBio calls noisier than ONT; the soft-clip rule removes NUMT reads only when the read reaches nuclear flank, so a NUMT read lying wholly inside a long NUMT is kept; preprint, not peer reviewed.

<hr class="entry-sep" id="src-18">

### 15. mitoVGP (CLR, ONT, HiFi with short-read polish)

Formenti G. et al. 2021. *Genome Biology* 22: 120. [doi:10.1186/s13059-021-02336-9](https://doi.org/10.1186/s13059-021-02336-9) (PMC8082918; DOI taken from a search result). Code: https://github.com/gf777/mitoVGP. Read level: full text, only the first 100,000 of 143,737 characters, through a summarising fetch tool (the last 44 kB, Methods and supplement, were not read).

**In short.** Reads are fished by similarity to even a distant mito reference, assembled with Canu, polished with long and short reads; 80 % of 125 species gave a gapless mitogenome. It showed that short-read methods collapse repeats.

<details><summary>More</summary>

- Method: fish reads with pbmm2 or minimap2, Canu assembly, Arrow or Racon plus Medaka, Illumina or 10x polishing; custom end-overlap trimming. NUMTs: no dedicated step; BLAST filter of contigs and dropping reads much longer than the mitogenome (the MitoHiFi trick). The paper itself gives no dedicated NUMT validation.
- Validation: 125 VGP species, gapless assemblies for 100 (80 %); success depended on tissue (muscle 100 %, blood 63.9 %, liver 63.2 %); mean QV 41.25; 52 of 100 had repeats or duplications; at least 15 % of short-read complete references lack repeats or duplications; filled gaps above 250 bp in 25 % against GenBank/RefSeq. NOVOPlasty circular assemblies were 99.913 % identical in alignable regions; length differences were missing repeats. The sand lizard (*Lacerta agilis*) has a 1,977 bp duplication absent from RefSeq and NOVOPlasty, supported by spanning long reads. Kakapo has an 84-bp repeat: most reads show 11 copies, others 7-13, which is length heteroplasmy read from long reads.

</details>

⚠ Weaknesses and contradictions: success depends on tissue (mtDNA read yield); no NUMT truth; no frequency model for heteroplasmy; the NOVOPlasty comparison had 4 internal failures; the paper notes that Organelle_PBA is unmaintained. The paper says short-read assemblies miss repeats while entry 24 (human) finds short-read tools mostly perfect, but humans have no mito repeat arrays, so the two do not clash directly.

<hr class="entry-sep" id="src-19">

### 16a. MitoZ (short reads, animals)

Meng G. et al. 2019. *Nucleic Acids Research* 47: e63. [doi:10.1093/nar/gkz173](https://doi.org/10.1093/nar/gkz173). Code: https://github.com/linzhi2013/MitoZ (GPLv3). Read level: abstract only.

**In short.** A toolkit with assemble (SOAPdenovo or MEGAHIT), findMitoScaf, annotate and visualise modules, tested on 50 samples with public mitogenomes.

<details><summary>More</summary>

- Truth: public references (not planted). The abstract claims more full-length mitogenomes and higher accuracy than other assemblers.
- NUMT and heteroplasmy: not in the abstract.

</details>

⚠ Weaknesses and contradictions: abstract only; the comparison claims are the authors own.

<hr class="entry-sep" id="src-20">

### 16b. MitoFlex (short reads, animals)

Li et al. 2021. *Bioinformatics* 37: 3001. [doi:10.1093/bioinformatics/btab111](https://doi.org/10.1093/bioinformatics/btab111). Code: https://github.com/Prunoideae/MitoFlex (GPLv3). Read level: abstract only.

**In short.** A MitoZ analogue compared only with MitoZ for gene recovery, memory and speed.

<details><summary>More</summary>

- Nothing about NUMT or heteroplasmy in the abstract. In the human comparison (entry 24) MitoFlex was among the best (SNP F1 0.919 at 10x, tied with GetOrganelle).

</details>

⚠ Weaknesses and contradictions: abstract only; one comparator.

<hr class="entry-sep" id="src-21">

### 17. mtDNA-Server 2 (mitoverse, human, BAM input)

Weissensteiner H., Forer L., Kronenberg F., Schönherr S. 2024. *Nucleic Acids Research* 52: W102. [doi:10.1093/nar/gkae296](https://doi.org/10.1093/nar/gkae296). Web: https://mitoverse.i-med.ac.at. Read level: abstract only.

**In short.** A joint caller for SNVs and indels from human short-read BAM files, with a coverage estimate to reduce false positives, run as Nextflow. Same group as Mutserve (best caller in entries 5 and 7).

<details><summary>More</summary>

- Human reference (rCRS) only, so it cannot be used on other taxa without work. Truth numbers were not read.
- Used as the caller in MitSorter (entry 11) and in a Parkinson cohort from Brazil ([doi:10.1016/j.parkreldis.2026.108250](https://doi.org/10.1016/j.parkreldis.2026.108250), abstract only; an application, not a validation).

</details>

⚠ Weaknesses and contradictions: abstract only; no NUMT description; human only.

<hr class="entry-sep" id="src-22">

### 18. haplocheck (contamination or heteroplasmy)

Weissensteiner H. et al. 2021. *Genome Research* 31: 309. [doi:10.1101/gr.256545.119](https://doi.org/10.1101/gr.256545.119). Read level: abstract only.

**In short.** From mtDNA alone, it separates within-species sample contamination (two haplotypes on a phylogeny) from true heteroplasmy. A second haplotype can be a NUMT or contamination, not always heteroplasmy.

<details><summary>More</summary>

- Validated by in-silico simulations and amplicon mixture experiments; mtDNA copy number in a mixture is the key factor for accuracy.
- Needs the human phylogeny (PhyloTree), so it cannot be used on other taxa as it is.

</details>

⚠ Weaknesses and contradictions: abstract only; human phylogeny required.

<hr class="entry-sep" id="src-23">

### 19. Organelle_PBA (CLR, 2017)

Soorni A. et al. 2017. *BMC Genomics* 18: 49. [doi:10.1186/s12864-016-3412-9](https://doi.org/10.1186/s12864-016-3412-9). Code: https://github.com/aubombarely/Organelle_PBA. Read level: abstract only.

**In short.** For PacBio CLR: map to a related reference, correct with Sprai, scaffold with SSPACE-LongRead; chloroplast focus. Superseded.

<details><summary>More</summary>

- Reported as unmaintained by the mitoVGP paper (entry 15).

</details>

⚠ Weaknesses and contradictions: abstract only; unmaintained; chloroplast focus.

<hr class="entry-sep" id="src-24">

### 20. Oatk (HiFi, plant organelles)

Zhou C. et al. 2025. *Genome Biology* 26: 235. [doi:10.1186/s13059-025-03676-6](https://doi.org/10.1186/s13059-025-03676-6). Read level: abstract only.

**In short.** A syncmer-graph assembler for plant organelles from HiFi reads, with profile-HMM organelle identification; it mentions heteroplasmy. Low relevance to animals, listed for completeness.

<details><summary>More</summary>

- Tested on 195 plant species.

</details>

⚠ Weaknesses and contradictions: abstract only; plants only.

<hr class="entry-sep" id="src-25">

### 21. MitoHPC (human Illumina WGS)

Battle S., Puiu D., ..., Arking D. 2022. *NAR Genomics and Bioinformatics* 4(2): lqac034. [doi:10.1093/nargab/lqac034](https://doi.org/10.1093/nargab/lqac034) (PMC9112767). Code: https://github.com/ArkingLab/MitoHPC (a second URL, github.com/JHUCCB/MitoHPC, also appeared; licence not stated). Read level: full text (about 96 %) through a summarising fetch tool.

**In short.** A human pipeline for mtDNA copy number and heteroplasmy. NUMT reads are handled by remapping to a circularised chrM and to NUMT regions, then a second pass with the sample own consensus. A planted truth gave no false calls at 2000x.

<details><summary>More</summary>

- Short reads, 150 bp PE, human only. Extract chrM reads, reads mapping to two NUMT regions (chr1, chr17) and unmapped mates; remap to circularised chrM (plus 300 bp) and to the NUMT regions; 88 putative hg38 NUMTs listed in silico; two-pass calling (rCRS first, then a sample-specific consensus chrM, then recall); Mutect2 or Mutserve at 3 % VAF; haplocheck excludes contamination of 3 % or more.
- Truth: 30 synthetic datasets (one per haplogroup) with 43 planted heteroplasmic sites at about 18 % VAF: zero false negatives and zero false positives at 2000x for second-pass Mutect2; at 100x false positives went from 1.7 to 1.3. Real data: 93 % of called sites also in gnomAD v3 (10 % cutoff).
- Idea worth borrowing: the two-pass own-consensus recall matches the logic of refishing reads with the animal own words (a trap met on a lizard test case of the lab).

</details>

⚠ Weaknesses and contradictions: the authors list only 150-bp PE tested; homopolymers and D-loop need caution; indels unreliable; samples with copy number below 100 get more NUMT false positives; floor 3 %. The planted truth is at 18 % only, not at low VAF, and has no planted NUMT.

<hr class="entry-sep" id="src-26">

### 22. Cas9 enrichment with ONT and the baldur caller

Keraite I., Becker P., ..., Gut M. 2022. *Nature Communications* 13: 5902. [doi:10.1038/s41467-022-33530-3](https://doi.org/10.1038/s41467-022-33530-3) (PMC9537161). Code: https://github.com/heathsc/baldur (v1.1.8; licence not stated). Read level: full text (about 82 %) through a summarising fetch tool.

**In short.** Cas9 cuts mtDNA so that full-length native molecules can be read on ONT; the baldur caller estimates VAF by maximum likelihood and links nearby sites into phased haplotypes. NUMTs are handled only in the wet lab.

<details><summary>More</summary>

- ONT R10.4 (Q20+) and R9.4.1. NUMT handling: wet-lab only (ExoV digestion of linear genomic DNA, dephosphorylation); no dedicated NUMT detection step. baldur remaps to a circular double-copy reference, estimates VAF with a base-quality error model, applies strand-count and base-quality tests, and handles long deletions separately.
- Validation: 14-15 clinical samples with Illumina or Sanger as truth, plus 4 cell lines. Sensitivity 88 % and precision 95 % for VAF of 0.5 % or more; full concordance for VAF of 5 % or more; coverage x33 to x2335; lowest reported about 0.2 %; in sample AW6506 (Fig. 3) deletion alleles of 7.6, 84.1 and 8.3 %.

</details>

⚠ Weaknesses and contradictions: truth is another sequencing run (Illumina), not a planted mixture; small n; human; the abstract claim of below 1 % is stronger than the 88 % and 95 % figures at 0.5 %; long-range PCR is biased to shorter molecules; reads are restricted access (EGA).

<hr class="entry-sep" id="src-27">

### 23. iMiGseq (single-molecule UMI tagging)

Bi C. et al. 2023. *Nucleic Acids Research* 51: e48. [doi:10.1093/nar/gkad208](https://doi.org/10.1093/nar/gkad208) (as given on PMC10164560). Code: https://github.com/milesjor/vault; data Zenodo 10.5281/zenodo.7450392; reads SRA PRJNA657296. Read level: full text (about 82 %) through a summarising fetch tool.

**In short.** A UMI is attached to each mtDNA molecule before long-range PCR, so reads are grouped per molecule and the real minor alleles can be told from PCR errors. Floors below 1 %.

<details><summary>More</summary>

- ONT (R9.4.1, R10.3) and PacBio Sequel. Mitochondria-specific UMI primer extension on lysed cells, then single-amplicon LR-PCR; reads binned per UMI; nominal heteroplasmy = UMI groups with the variant divided by groups covering the site (depth at least 3). NUMT: primers BLAST-checked, circular inverse primers; no NUMT test beyond that.
- Validation: mouse B6 against NSG at m.9348 (no false non-reference SNV at about 10,876x UMI-group depth); subsampled NSG/B6 mixtures recover known levels (71-105 iterations); ddPCR on 5 variants (0.24-41.18 %). Polymerase error about 1 in 1,600 molecules. VAF from 0.23 %.
- Best model found for separating PCR error from real minor alleles by counting molecules, relevant to amplified low-input libraries.

</details>

⚠ Weaknesses and contradictions: needs fresh cells and a UMI wet-lab step; Canu assembly succeeded for only a few UMI groups; a patent was filed; small n.

<hr class="entry-sep" id="src-28">

### 24. Systematic comparison of human mitogenome assemblers

Mahar M., Satyam R., Sundar D., Gupta K. 2023. A systematic comparison of human mitochondrial genome assembly tools. *BMC Bioinformatics* 24: 341. [doi:10.1186/s12859-023-05445-3](https://doi.org/10.1186/s12859-023-05445-3) (PMC10498642). Read level: full text (about 96 %) through a summarising fetch tool.

**In short.** The only independent head-to-head of short-read assemblers found. On simulated data nearly all tools do well; on real 10x data GetOrganelle and MitoFlex give the best SNP F1. It supports NOVOPlasty and GetOrganelle as comparators.

<details><summary>More</summary>

- Ten Illumina PE tools: ARC, GetOrganelle, IOGA, MEANGS, MITObim, MitoFlex, MitoZ, MToolBox, NOVOPlasty, ORG.Asm (Norgal and mitoMaker failed and were excluded).
- Truth: simulated reads (InSilicoSeq, NovaSeq model) from T2T-CHM13 chrM CP068254.1 at 2000, 3000 and 4000x; real data from six Platinum Genomes (CEPH 1463, 46-55x) down-sampled to 10, 20, 30 and 40x, truth = CP068254.1 and Mutserve SNP calls on raw reads (not a gold standard).
- Numbers: all but MEANGS scored above 99 on simulated data (Fig. 4). Real 10x (Table 2): MToolBox, NOVOPlasty, ORG.Asm, GetOrganelle, IOGA and MitoFlex 6 of 6 perfect; ARC and MITObim 0 perfect. SNP F1 at 10x (Fig. 7): GetOrganelle and MitoFlex 0.919, MToolBox 0.897, NOVOPlasty 0.890. NOVOPlasty used the least memory and was second fastest.

</details>

⚠ Weaknesses and contradictions: no NUMT evaluation (NUMTs complicate assembly, effect not quantified); default settings only; human only; the abstract and results give inconsistent runtime and memory numbers; no heteroplasmy; down-sampling to 10x improved most tools, which is unexplained.

<hr class="entry-sep" id="src-29">

### 25. NUMT bias toward the reference allele (in silico)

Maude H. et al. 2019. *Frontiers in Cell and Developmental Biology* 7: 201. [doi:10.3389/fcell.2019.00201](https://doi.org/10.3389/fcell.2019.00201) (PMC6773831). Read level: full text through a summarising fetch tool.

**In short.** NUMTs do not only add false heteroplasmy: reads from NUMTs can make real alternative alleles disappear, which is a false negative and a reference bias.

<details><summary>More</summary>

- All 49,707 possible SNVs (16,569 x 3) were planted into rCRS fragments of 100, 150 and 300 bp, mapped with bwa mem and Isaac4 to GRCh38, called with mitoCaller at 50 % and 5 %.
- At 100-bp single-end reads 807 variants (333 positions, about 1.6 %) lose coverage; 362 (144 positions) at 150 bp; 41 (27 positions) at 300 bp; 4 variants lose 100 % at 100 bp. Example: C4456T, true 50 %, called 0, 5.1 and 35.9 % at 100, 150 and 300 bp.
- For the lab fishread tool: dropping words shared with NUMTs (7,754 of 15,452 in HG002) removes the sites where this happens, so the bias would move to no-call, which needs measuring.

</details>

⚠ Weaknesses and contradictions: single variants only, human, simulated only, one caller, uniform base quality.

<hr class="entry-sep" id="src-30">

### 26. MITGARD (RNA-seq and long reads)

Nachtigall P. et al. 2021. *Briefings in Bioinformatics*. [doi:10.1093/bib/bbaa429](https://doi.org/10.1093/bib/bbaa429) (as given in the README; not opened at Crossref). Code: https://github.com/pedronachtigall/MITGARD (GPLv3; 107 commits). Read level: README only.

**In short.** Mainly for RNA-seq (Trinity, rnaSPAdes, MitoZ); a MITGARD-LR mode takes HiFi, CLR or ONT with hifiasm or Canu and is described as experimental. Low relevance.

<details><summary>More</summary>

- No NUMT handling mentioned in the README.

</details>

⚠ Weaknesses and contradictions: README only; the long-read mode is not thoroughly tested by the authors own account.

## Recommendation (mine, not a settled fact; the owner decides)

1. NOVOPlasty as the short-read comparator: same design as ReadExtend, its heteroplasmy module links sites into haplotypes, and the independent benchmark (entry 24) ranks it near the top at 10x and best on memory. Add GetOrganelle as a second short-read comparator (best F1 0.919 in entry 24, graph-based).
2. Himito for long reads: the only tool with NUMT filter, assembly and heteroplasmy calling together with mixture-based truth sets; MIT licence, light. Run on the same HiFi and ONT data as the long-read ReadExtend. Caveat: its NUMT filter uses human-style 5mC, so test with and without it on non-human data.
3. MitoHiFi: the HiFi standard of Darwin Tree of Life and VGP, so a reviewer will ask for it; the Himito paper shows it degrades at 10x.
4. A heteroplasmy-only caller for Illumina mixtures: Mutserve (best in two independent benchmarks, entries 5 and 7) or Mutect2 mitochondrial mode (used in gnomAD and MitoHPC). Both are human-reference tools and need a chrM reference of the test species; non-human use is unverified.
5. MitoScope (full text read 2026-12-10): a candidate long-read comparator next to Himito; its human-only k-mer selection would need the species' own mitogenome. Not recommended:  MitSorter (human 5mC premise, ONT only); Oatk and HiMT (plants).

Design points taken from the literature: (a) planted truth at several VAF levels (entries 5, 6, 12, 21: 5, 2 and 1 %; 50 to 0.5 %; 18 %); (b) a planted NUMT as in entry 8b but computational; (c) measure false negatives from NUMT reads too (entry 25), not only false positives; (d) a two-pass own-consensus recall (entry 21).

## Truth datasets usable as controls

Accessions are given only where a source gave one.

- T2T-CHM13 chrM CP068254.1 (truth in entries 11 and 24; accession as given there).
- HPRC Year 1 PacBio (n = 29) and Year 2 ONT (n = 10) with assemblies (entry 12; accession list in the data availability of that paper, request S4).
- SMaHT HapMap six-cell-line mixture, 83.5 / 10 / 2 / 2 / 2 / 0.5 % (entry 12; accession, requests S4 and S5).
- Platinum Genomes CEPH 1463, six genomes at 46-55x (entry 24; accession not given in what was read).
- GIAB HG002-HG004 R10.4.1 ONT and HG008 (entry 11; accessions not read).
- Nanopore mixtures of four haplogroups at 5, 2 and 1 % (entry 5; accession, request S2). Illumina two-person mixtures from 50 to 0.5 % (entry 6; the artificial heteroplasmy benchmark dataset, request S3).
- iMiGseq: SRA PRJNA657296, Zenodo 10.5281/zenodo.7450392 (mouse B6 against NSG; entry 23; accessions copied from the fetched page).
- Synthetic gold standard used in entry 7 (name and accession, request S6).
- Already in the lab plan: HG002, the mouse ES T2T genome, *Lacerta agilis* CM020436.1, *Buergeria japonica* LC739528.
- No published set with planted NUMTs at several divergences was found (closest: entry 8b, a single 98 % chr1 NUMT co-amplified by PCR). So the planted-NUMT simulation in section 3 of the plan would be new.

## Open source requests

These were not read; a reader must not guess what they say. Each is a request to fetch the source or ask the owner.

- S1. Dierckxsens et al. 2020, [doi:10.1093/nargab/lqz011](https://doi.org/10.1093/nargab/lqz011) (entry 4): which truth was used and how NUMT is told from heteroplasmy. Full text needed.
- S2. Nanopore mixture benchmark, [doi:10.3389/fgene.2022.887644](https://doi.org/10.3389/fgene.2022.887644) (entry 5): authors, data accessions, whether indels were evaluated.
- S3. Two-person mixture paper, [doi:10.3390/ijms22020935](https://doi.org/10.3390/ijms22020935) (entry 6): accession of the benchmark dataset and the polymerase effect numbers.
- S4. Himito *Nature Communications* supplement, [doi:10.1038/s41467-026-77418-y](https://doi.org/10.1038/s41467-026-77418-y) (entry 12): NUMT filter precision and recall, accessions for the HPRC and SMaHT sets; also the last 12,533 characters of the PMC page.
- S5. MitoScope supplementary tables S5 and S6 (exact precision, sensitivity and F1 per tool); main text read (entry 13).
- S6. Synthetic gold standard of entry 7, [doi:10.3389/fgene.2022.692257](https://doi.org/10.3389/fgene.2022.692257), and the Mutserve paper.
- S7. Items seen in search results only and never opened: MitoFinder ([doi:10.1111/1755-0998.13160](https://doi.org/10.1111/1755-0998.13160)); Mito-SiPE (PMC9675811); MToolBox (PMID 25028726); mitoSAlt (PMIDs 39506491, 39982276, 33315859); Li et al. 2012 *Nucleic Acids Research* NUMT paper; the GATK Mutect2 mitochondria-mode documentation; mtSwirl (a *Nature* link s41586-023-06426-5 was seen; not identified).
- S8. Full texts of NOVOPlasty, GetOrganelle and MitoZ (only abstracts read): NUMT paragraphs and any mixture tests.
- S9. The last 44 kB of mitoVGP (Methods, supplement): exact value of the NUMT read-length parameter.
- S10. Last-commit dates of all GitHub repositories (the fetch tool did not show them).
- Not searched at all: Google Scholar, GitHub topic search, medRxiv, citation chasing from the Himito and MitoScope reference lists, ancient-DNA and forensic mitogenome tools, ONT-only mitogenome assembly beyond one sea-chub paper (PMC11646298, seen, not read).

## Cross-links in this collection

- MitoNumt (HiFi-checked *Panthera* mitogenomes and NUMT contamination, read in full there, not repeated here): [Cat genomes 2026: NUMTs, ONT-only assembly, jaguar reference](../cat-genomes-numts-ont-assembly/)
