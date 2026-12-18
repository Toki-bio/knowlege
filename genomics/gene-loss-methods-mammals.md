---
title: Detecting gene loss in mammalian genomes - tools, checks, follow-up analyses
type: literature-digest
---

> Type: literature digest. Compiled 2026-12-18 from three research notes (tools, validation, evolution). Each entry says how the source was read: full text (opened through a fetch tool or PubMed Central, which returns summaries with short quotes), abstract only, or search summary only. Numbers and quotes are as the notes give them; nothing here comes from memory.
> Use when the topic is: calling a gene "lost" in a mammal assembly, which tool to use, how to check a call (reads, haplotypes, synteny, gaps), how to date a loss and test relaxed selection, how to link losses to traits, and where public loss tables live.

# Detecting gene loss in mammalian genomes: tools, checks, follow-up analyses

## What this page is

A digest of the literature on calling gene loss in mammalian genome assemblies and on what is done afterwards. It is meant to show whether any established tool or protocol is missing from a loss analysis.

**What the sources say, in short.**
- One tool lineage from the Hiller lab dominates: CESAR (exon realignment), the 2018 gene-loss pipeline (GeneLossPipe), TOGA (2023) and TOGA2 (preprint, 2026). No peer-reviewed or preprint rival loss caller that claims to beat TOGA was found. The established gene-by-gene alternative is PseudoChecker (and PseudoChecker2).
- The published standard check is raw-read confirmation of every inactivating mutation, a shared mutation in a sister species, ancestral synteny, and a look at assembly gaps. False losses come from missing GC-rich or repeat-rich sequence, small indel base errors in long-read assemblies, collapsed or duplicated copies, and reference annotation errors.
- Follow-up analyses: dating by shared mutations or by the mixed-branch dN/dS method, RELAX for relaxed selection, enrichment against a fair background, and public TOGA tables for sister and outgroup status.
- No formal community guideline or checklist and no dedicated review of gene-loss detection methods was found. The practice is defined by the methods sections of the papers below.

Abbreviations used: CDS = coding sequence; dN/dS (omega) = ratio of protein-changing to silent substitutions; GO = Gene Ontology; FDR = false discovery rate; SRA = Sequence Read Archive; NMD = nonsense-mediated decay.

## Loss callers

### CESAR and CESAR 2.0 (Sharma, Elghafari, Hiller 2016; Sharma, Schwede, Hiller 2017)

Sharma V, Elghafari A, Hiller M. Nucleic Acids Res 44(11): e103 (2016), [doi:10.1093/nar/gkw210](https://doi.org/10.1093/nar/gkw210). Sharma V, Schwede P, Hiller M. Bioinformatics 33(24): 3985-3987 (2017), [doi:10.1093/bioinformatics/btx527](https://doi.org/10.1093/bioinformatics/btx527). Read: only the GitHub README ([hillerlab/CESAR2.0](https://github.com/hillerlab/CESAR2.0)) was opened; the two papers were not.

**In short.** CESAR 2.0 realigns coding exons or whole genes to DNA with a Hidden Markov Model that knows the reading frame, so that a wrong exon alignment does not create a false mutation.

<details><summary>More</summary>

- README: gene mode can "recognize complete intron deletions". Repo: 103 commits, no releases, no archive notice, no dates visible.
- The TOGA2 changelog mentions "improved CESAR2 memory handling from commit b56c4c5", so CESAR2 is still developed as a TOGA2 component.

</details>

Weaknesses / contradictions: paper content not read; maintenance dates not visible.

### Sharma et al. 2018 - gene-loss pipeline (GeneLossPipe), 62 placental mammals

Sharma V, Hecker N, Roscito JG, Foerster L, Langer BE, Hiller M. A genomics approach reveals insights into the importance of gene losses for mammalian adaptations. Nat Commun 9: 1215 (2018), [doi:10.1038/s41467-018-03667-1](https://doi.org/10.1038/s41467-018-03667-1). Read: full text (PMC5865188); the pipeline README ([hillerlab/GeneLossPipe](https://github.com/hillerlab/GeneLossPipe)) too. An author correction exists (PMC6904462) and was not opened.

**In short.** The paper that set the loss rule used by the Hiller lab: count frameshifts, in-frame stops, splice-site mutations and exon or gene deletions, and call a gene a loss candidate only if the intact part of the reading frame is small and several exons carry mutations. A published test on conserved genes gave a very low false-loss rate. Its README now tells users to run TOGA instead.

<details><summary>More</summary>

- Mutation types: frameshifting indels, in-frame stops, splice-site disruption against the "consensus donor splice site (GT/GC)", exon or gene loss. The fetched text did not mention start-codon loss.
- Rule: "loss candidates if %intact is <60% and if at least 20% of the exons have inactivating mutations"; single-exon genes need at least two inactivating mutations. Mutations in the first or last 20% of the protein are ignored.
- Each coding exon is realigned with CESAR; deletions overlapping an assembly gap are dropped; conserved gene order is required to exclude alignments to processed pseudogenes and paralogs.
- Isoforms: all principal or alternative APPRIS isoforms are tried and the one with the fewest mutations is kept.
- False-positive rate: loss "is incorrectly inferred for <=0.33% (32-45) of these 13,486 genes" (genes conserved in mouse, rat, cow, dog).
- Read validation: genomic context of at least 50 bp around the mutation, "at least 10 unassembled raw reads with exact matches" (SRA or trace archive); where no reads existed the paper says so.
- Shared mutations "between two or more independently assembled species" (four cetaceans, two fruit bats) are taken as support that the mutations are real.
- README steps: mafQualityMasking.pl (low-quality bases become N), mafFilterElines.pl (gap-overlapping deletions removed), paralog and processed-pseudogene blocks removed with whitelisted and blacklisted chains, CESAR realignment, detection of frameshifts, stops and splice mutations, geneLossCaller.pl with ReadingFrameThreshold 0.6. Repo: 14 commits, no releases.
- Dating and trait-link parts of the same paper are under the sections below.

</details>

Weaknesses / contradictions: the benchmark measures false losses in four high-quality reference assemblies, not in a new long-read assembly. The 20 % end rule of 2018 became a 10 % rule in TOGA (2023). The author correction was not checked.

### Hecker, Sharma, Hiller 2019 - convergent gene losses in herbivores and carnivores

Hecker N, Sharma V, Hiller M. Convergent gene losses illuminate metabolic and physiological changes in herbivores and carnivores. PNAS 116: 3036-3041 (2019), [doi:10.1073/pnas.1818504116](https://doi.org/10.1073/pnas.1818504116). Read: full text (PMC6386725).

**In short.** A screen of 31 placental mammals for genes lost repeatedly in obligate plant eaters or meat eaters. Its methods are a good model of the manual checks added after the automatic call.

<details><summary>More</summary>

- Pipeline summary: "(i) distinguishes assembly gaps from real deletions, (ii) realigns coding exons with CESAR ..., (iii) excludes paralog or processed pseudogene alignments, and (iv) considers all principal or alternative APPRIS isoforms". A gene had to be lost in at least three independent lineages.
- Reads: the six genes were manually validated against raw DNA reads ("All inactivating mutations in these genes are validated by raw DNA sequencing reads").
- Fixation without population data: mutations shared with sister species are taken as fixed.
- Synteny: each lost gene checked in the pairwise alignment chains in the UCSC Genome Browser for the up- and downstream genes.
- Expression: lack of expression in the expected tissue as support; expression can be lost before the frame: horse PNLIPRP1 "is not expressed in the pancreas anymore, but presently exhibits an intact reading frame".
- Genes found include PNLIPRP1, SYCN, INSL5-RXFP4, NR1I3/NR1I2, NOX1.
- "Variable C termini are relatively common in conserved genes and therefore do not indicate gene loss".

</details>

Weaknesses / contradictions: the shared-loss check can fail: PNLIPRP1 "appears to be independently lost" in two mole rats, and for RXFP4 the shared loss in myotis bats "is less certain". Only six genes had reads checked by hand.

### Kirilenko et al. 2023 - TOGA (Science)

Kirilenko BM, Munegowda C, Osipova E, ... Zoonomia Consortium, Hiller M. Integrating gene annotation with orthology inference at scale. Science 380: eabn3107 (2023), [doi:10.1126/science.abn3107](https://doi.org/10.1126/science.abn3107). Already digested on the squamate page: see [Kirilenko 2023](squamate-gene-search-and-absence.md#src-13). Only what is new for mammals is added here. Read: full text (PMC10193443), first 100,000 characters of the long page.

**In short.** TOGA projects genes from a reference by whole-genome alignment, uses machine learning on intronic and flanking alignment to decide which alignment chain is the true ortholog, and classes each transcript. Its loss rules and false-loss tests are the usual reference for mammals.

<details><summary>More</summary>

- Classes: intact (middle 80 % of the CDS present, no inactivating mutation), partially intact (at least 50 % of the CDS present), uncertain loss (at least one inactivating mutation in the middle 80 %), lost, missing (under 50 % of the CDS present). An exon on an assembly gap (10 or more consecutive N) is "missing", otherwise "deleted".
- Lost: maximum percent intact reading frame below 60 % and inactivating mutations in at least 2 coding exons; for genes with more than 10 exons at least 20 % of the exons; two mutations for single-exon genes. "A gene is only classified as lost, if all transcripts at all (co-)orthologous loci are classified as lost." End rule: first and last 10 % of the CDS ignored.
- Compensating frameshifts and large frame-preserving deletions are not counted as inactivating; exon deletions count only if not divisible by three.
- Specificity on 11,161 conserved genes: "Only 21, 22, 12 and 21 of these genes are misclassified as inactivated" in mouse, rat, cow, dog (99.80-99.89 %); misclassified cases include highly diverged genes and genes with large intron-exon changes.
- Processed pseudogenes: non-orthologous chains with "alignment to query span" above 0.95.
- TOGA does not fix base errors ("without attempting to fix potential base errors"). It also serves as an assembly-quality measure: percent of 18,430 ancestral placental genes intact in 488 assemblies, which flags higher base-error rates that BUSCO misses (canFam5 versus canFam4 and dingo).
- Applied to 488 placental mammal and 501 bird assemblies. Data: genome.senckenberg.de/download/TOGA/.

</details>

Weaknesses / contradictions: specificity was measured in reference-quality assemblies, so it cannot replace read checks in a new assembly. The notes' fetch tool paraphrased parts of the Methods; the supplement was not seen.

### Malovichko et al. 2026 - TOGA2 (preprint)

Malovichko YV, Bein B, Gonzales-Irribarren A, Leushkin E, Hilgers L, ... VGP Consortium Phase I, Hiller M. Accurate, comprehensive gene annotation and ortholog identification across thousands of vertebrate genomes with TOGA2. bioRxiv, posted 4 July 2026, [doi:10.64898/2026.06.30.735536](https://doi.org/10.64898/2026.06.30.735536). Read: abstract and the first 100,000 characters of the full text; not peer reviewed. The UCSC TOGAv2 hub description page and the [hillerlab/TOGA2](https://github.com/hillerlab/TOGA2) README were also opened.

**In short.** The next version of TOGA annotates exon by exon, uses human-trained deep-learning splice-site predictions (SpliceAI-type), adds gene-tree reconciliation and a "Fully Intact" class, and flags retrogene candidates. Outputs were produced for 2,162 vertebrate assemblies.

<details><summary>More</summary>

- Abstract: memory reduced 513-fold and runtime 6.1-fold; splice predictions handle "splice site shifts, intron deletions, and exonization of introns"; UTR annotation improves gene models.
- "By more rigorously classifying compensating frameshifts and terminal mutations" loss calls become more accurate; better handling of processed pseudogene chains; random alignments where the exon is deleted or on a gap are filtered by identity thresholds.
- "Prediction accuracy was often higher between more closely related species pairs, such as mouse-rat and cow-sheep". "To reduce reference bias, TOGA2 can be run with multiple reference species."
- UCSC hub classes: Fully intact, Intact, Partially intact, Missing (<50 % of the CDS present), Uncertain loss, Lost ("Typically several inactivating mutations are present"), Paralogous; retrogene candidates flagged "#retro". Placental references on the hub: human hg38, mouse mm10, cow, elephant; the hub page still cites it as "In preparation".
- Software: v2.0.12, MIT licence, needs Python 3.13 or newer, Nextflow and Cargo; companions make_lastz_chains, chaintools, postoga.

</details>

Weaknesses / contradictions: the exact TOGA2 loss thresholds, NMD handling, start/stop loss rules and any TOGA2-versus-TOGA1 false-loss benchmark were not in the text read. A search summary said TOGA2 adds a "processed pseudogene" status; the hub page does not list it as a class (it lists "#retro" flags and "Paralogous"). Whether public TOGA2 loss tables already exist for rodents was not verified.

## Aligners and pseudogene checkers

### Alves et al. 2020 - PseudoChecker (web server)

Alves LQ, Ruivo R, Fonseca MM, Lopes-Marques M, Ribeiro P, Castro LFC. Nucleic Acids Res 48(W1): W321-W331 (2020), [doi:10.1093/nar/gkaa408](https://doi.org/10.1093/nar/gkaa408). Read: search summary only; the journal page was not opened.

**In short.** A web tool for gene-by-gene pseudogene assessment from a reference CDS and a target genomic region. The summary mentions validation of 97 % of loss events and 95 % of functional genes and a PseudoIndex scale of 0-5.

<details><summary>More</summary>

- Server: pseudochecker.ciimar.up.pt. All figures come from a search summary and are unverified.

</details>

Weaknesses / contradictions: see Source requests; nothing here is confirmed from the paper.

### PseudoChecker2 / PseudoViz (2025)

Bioinformatics Advances 5(1): vbaf202 (2025), [doi:10.1093/bioadv/vbaf202](https://doi.org/10.1093/bioadv/vbaf202). Read: full text (PMC12679834); repos github.com/rresendepinto/PseudoChecker2 and PseudoViz named.

**In short.** A command-line version of PseudoChecker for vertebrates. It takes the target genomic region, the target exons and the reference CDS, aligns them, and scores erosion with the PseudoIndex, "the percentage of the ortholog's coding frame that is disrupted". It does not check orthology.

<details><summary>More</summary>

- "identifies gene loss via drastic mutational events such as premature stop codons, deletions and insertions"; handles frameshifts, premature stops, splice-site losses and missing exons.
- Reference CDS can be extracted from GTF/GFF with AGAT. Exon-to-genome alignment: Needleman-Wunsch (EMBOSS via Biopython); MACSE optional and "becomes exponentially slower with larger amounts of target genomic sequences". The original web tool was "intractable" above 20 sequences.
- Users must supply the right syntenic region and avoid regions that contain duplicates of the target. TOGA is not mentioned.

</details>

Weaknesses / contradictions: no paralog handling; no benchmark against TOGA in the text read. The notes suggest it as a second, independent check of single candidate genes after a genome-wide call (an inference, not a published protocol).

### miniprot, Spaln3, LiftOn, MACSE, GeMoMa and other aligners

miniprot (Li H 2023, Bioinformatics 39: btad014, [doi:10.1093/bioinformatics/btad014](https://doi.org/10.1093/bioinformatics/btad014)) already has a section on the squamate page: see [Li 2023](squamate-gene-search-and-absence.md#src-7). New here: the README says it aligns a protein "with affine gap penalty, splicing and frameshift", encodes introns and frameshifts as extra CIGAR operators, and that the paper evaluated version 0.7 only ("The latest version may report different numbers"). The paper itself was seen only through a search summary of the arXiv version (arXiv 2210.08052): "tens of times faster than existing tools while achieving comparable accuracy"; only miniprot, Spaln2, GeMoMa and GenomeThreader finished within an hour and Exonerate was impractical genome-wide (search summary only).

**Spaln3.** Gotoh O. Bioinformatics 40(8): btae517 (2024), [doi:10.1093/bioinformatics/btae517](https://doi.org/10.1093/bioinformatics/btae517). Read: abstract and page (PMC11361809). Claim: "its gene prediction accuracy is consistently higher than that of Miniprot".

**LiftOn.** Chao, Mao, Salzberg, Pertea. Genome Res 35(2): 311-325 (2025). Read: search summary only; DOI not verified. Combines Liftoff DNA lift-over with miniprot protein alignment through "protein maximization".

**MACSE.** Ranwez et al. PLoS ONE 6(9): e22594 (2011); MACSE v2, Mol Biol Evol 35(10): 2582-2584 (2018). Read: search summary only; DOIs not verified. A codon aligner that tolerates frameshifts and stop codons; v2 marks frameshifts with "!".

**GeMoMa.** Search summary only: needs gene structures from the source genome as input.

<details><summary>More</summary>

- None of these classify orthologs versus paralogs; the notes treat them as semi-manual confirmation of candidates, not primary loss callers.
- miniprot's GFF attributes for frameshifts and stops ("Frameshift", "StopCodon") were not shown on the README page.

</details>

Weaknesses / contradictions: the Spaln3 accuracy claim is from the single author and was not independently benchmarked. Spaln3 versus miniprot is the only direct disagreement between sources on aligner accuracy.

### Other tools named but not opened

fDOG-Assembly (Muelbaier et al.; bioRxiv 2025, [doi:10.1101/2025.09.19.677253](https://doi.org/10.1101/2025.09.19.677253), later published in NAR) already has a section on the squamate page: see [Muelbaier 2026](squamate-gene-search-and-absence.md#src-9). New here: the notes saw it by search summary only (5,000 human genes in rat and *Nematostella*; MetaEuk by default, Augustus optional); it is for presence/absence surveys, not for finding inactivating mutations. compleasm and BUSCO are covered at [Huang and Li 2023](squamate-gene-search-and-absence.md#src-6) and [Manni 2021](squamate-gene-search-and-absence.md#src-8); the notes did not research them. PaGeSearch (Genome Res 2024, PMC11216310), PseudoPipe (Zhang et al. 2006), Pseudofinder (Syberg-Olsen et al. 2022), Exonerate, GenomeThreader, BLAT/tblastn and the GeMoMa paper were not opened. Pseudofinder is stated to be built for bacterial genomes (not verified).

## Validation and false-loss sources

### Kim et al. 2022 - false losses from missing GC-rich and repeat sequence

Kim J, et al. False gene and chromosome losses in genome assemblies caused by GC content variation and repeats. Genome Biol 23: 204 (2022), [doi:10.1186/s13059-022-02765-0](https://doi.org/10.1186/s13059-022-02765-0). Already digested: see [Kim 2022](squamate-gene-search-and-absence.md#src-11). Read for these notes: full text (PMC9516821). Only the mammal and method points are added.

**In short.** In four species (platypus, zebra finch, Anna's hummingbird, climbing perch) up to 11 % of genomic sequence was entirely missing from the earlier assemblies, mostly GC-rich 5' exons and promoters.

<details><summary>More</summary>

- "Between 26 and 60% of genes include structural or sequence errors" in the previous assemblies. Cause: short reads failing in high-GC regions and repeat assembly. The earlier platypus assembly was Sanger-based with "a bias affecting coding exons".
- Method to decide which assembly is wrong at each frameshift, stop or splice disruption: map Illumina reads from 10x libraries to both assemblies and look for mismatch, indel or insufficient read depth near the site. Eight types of false loss (four structural) were classified; falsely duplicated genes from haplotype separation errors were removed.
- False SNPs and indels also sit at gene 5' ends and correlate with GC content.

</details>

Weaknesses / contradictions: the exact read-depth threshold was not read by the notes. Older (short-read, Sanger) assemblies were affected most, so the size of the problem in current long-read assemblies is not given by this paper.

### Rhie et al. 2021 - VGP assembly pipeline, base errors and polishing

Rhie A, et al. Towards complete and error-free genome assemblies of all vertebrate species. Nature (2021), [doi:10.1038/s41586-021-03451-0](https://doi.org/10.1038/s41586-021-03451-0). Read: full text (PMC8081667).

**In short.** Shows how assembly problems produce false losses and false frameshifts. A gene split between two scaffolds looks like a loss; common long-read errors are short indels that create frameshifts; polishing both haplotypes together has a trap.

<details><summary>More</summary>

- Split scaffold: the BUSCO gene YIPF6 "was split between two different scaffolds and is thus presumed to be a gene loss in the earlier climbing perch assembly".
- PacBio CLR before polishing: Q30-35 per-base accuracy; "The most common errors were short indels from inaccurate consensus calling ... which resulted in amino acid frameshift errors"; after the pipeline "fewer than 3%" of genes had frameshift base errors.
- Polishing both haplotypes together raised 82 % to 99.7 % (primary) and about 91.3 % (alternate), but "one haplotype was sometimes reconstructed at substantially lower quality, because most reads aligned to the higher quality haplotype", and such cases "recruited reads from both haplotypes and thereby caused switch errors". Tools benchmarked included Pilon 1.21; VGP quality-value targets run from above 30 to above 60.
- Abstract: "unresolved complex repeats and haplotype heterozygosity are major sources of assembly error when not handled correctly"; false gene duplications were among the corrections.

</details>

Weaknesses / contradictions: no mammal-specific frameshift inflation factor; the notes found no source measuring how much ONT or HiFi homopolymer errors inflate frameshift-based loss calls in mammals.

### Watson 2018 (preprint) and Watson and Warr 2019 - indel errors in long-read assemblies

Watson M. Mind the gaps - ignoring errors in long read assemblies critically affects protein prediction. bioRxiv 2018, [doi:10.1101/285049](https://doi.org/10.1101/285049); journal version Watson M, Warr A. Nat Biotechnol 2019, [doi:10.1038/s41587-018-0004-z](https://doi.org/10.1038/s41587-018-0004-z). Read: the preprint only; the journal version was paywalled and not opened.

**In short.** Early long-read human assemblies had indel errors that damaged a large share of protein-coding genes.

<details><summary>More</summary>

- Nanopore assembly: indels predicted to affect 7,022 (33 %) of protein-coding genes; PacBio assemblies 16,630 (80 %, Pendleton et al.) and 5,272 (25 %, Koren et al.). Polishing helped, but "many indels remain because of the problems inherent with mapping short Illumina reads to repetitive sequences". The fetch did not report the word "homopolymer".

</details>

Weaknesses / contradictions: these are early-generation technologies; current chemistry error rates are lower, and the notes quote no current figure.

### MacArthur et al. 2012 - loss-of-function variants in human genes

MacArthur DG, et al. A systematic survey of loss-of-function variants in human protein-coding genes. Science (2012), [doi:10.1126/science.1215040](https://doi.org/10.1126/science.1215040). Read: full text (PMC3299548).

**In short.** The best-measured example of how many raw "loss" calls are artefacts, and of how many healthy individuals carry real nulls.

<details><summary>More</summary>

- Of examined candidates, "25.0%, 26.8% and 11.1%" were excluded as sequencing or mapping errors, annotation or reference errors, and unlikely variants; 43.5 % (1,285 of 2,951) survived filtering.
- Genes with three or more independent loss variants were mostly systematic errors: CDC27 had 10 splice-disrupting candidates, all mapping errors from "an inactive gene copy absent from the human reference sequence".
- Validation used genotyping arrays, 819 custom Sequenom assays, independent 454 data, capillary sequencing of variants in repeats, and manual reannotation of 689 gene models.
- "human genomes typically contain ~100 genuine LoF variants with ~20 genes completely inactivated" (abstract). "Over a quarter (28.7%) of the LoF SNVs and indels in NA12878 affect only a subset of the known transcripts"; a peak near the 5' end suggests rescue by a downstream start codon. Loss-tolerant genes "have more closely related gene family members (paralogs)".

</details>

Weaknesses / contradictions: human only; the notes use it to argue that a single-individual call means "homozygous inactivated in this individual", which is the notes' inference, not a statement of the paper.

### Huelsmann et al. 2019 - gene losses in cetaceans

Huelsmann M, et al. Genes lost during the transition from land to water in cetaceans ... (title as truncated in the notes). Sci Adv 5: eaaw6671 (2019), [doi:10.1126/sciadv.aaw6671](https://doi.org/10.1126/sciadv.aaw6671). Read: full text (PMC6760925); the validation notes extracted only methods fragments.

**In short.** A loss screen on 62 placental genomes (four cetaceans, hippopotamus as the outgroup that must stay intact) that validated every mutation of the focal genes with reads and dated losses by shared mutations.

<details><summary>More</summary>

- "We found 85 gene losses". All 251 inactivating mutations of 11 focal genes were checked with SRA reads and confirmed in 3 further cetacean genomes. Genes inactivated in more than 5 % (3 of 55) of terrestrial mammals were excluded; keratin-associated and olfactory receptor genes were removed because their alignments are less accurate.
- Isoform rule: the isoform with the smallest number of inactivating mutations is output.
- Dating: losses lie "after the split between Cetacea and Hippopotamidae" and before the odontocete-mysticete split, from mutations shared by toothed and baleen whales.

</details>

Weaknesses / contradictions: the Methods contain no formal dN/dS test; the Results cite table S4, which the notes did not open.

### Seroussi et al. 2017 - chicken leptin (abstract only)

Seroussi E, et al. Mapping of leptin and its syntenic genes to chicken chromosome 1p. BMC Genet (2017), [doi:10.1186/s12863-017-0543-1](https://doi.org/10.1186/s12863-017-0543-1). Read: abstract only.

**In short.** A classic false absence: the leptin gene was "misidentified" for almost two decades because the real gene is GC-rich (about 70 %) and "substantial regions are missing from the current chicken genome assembly". A cluster of five syntenic genes gave "the final proof".

Weaknesses / contradictions: abstract only; birds, not mammals.

### Albalat and Canestro 2016 - Evolution by gene loss (abstract only)

Albalat R, Canestro C. Nat Rev Genet (2016), [doi:10.1038/nrg.2016.39](https://doi.org/10.1038/nrg.2016.39). Read: abstract only.

**In short.** Conceptual review: gene loss as "a pervasive source of genetic variation that can cause adaptive phenotypic diversity". The abstract holds no validation protocol.

Weaknesses / contradictions: the body of the review was not opened, so its treatment of detection methods is unknown.

### Practical checklist drawn from these sources

The validation notes end with a nine-item checklist: reads at every stop, splice and frameshift mutation (at least 10 exact reads over at least 50 bp; Sharma 2018); both haplotypes broken before calling a loss (the notes' inference, consistent with MacArthur 2012); the same mutation in a congener or sister species; ancestral synteny with flanking genes present; gaps, contig ends and split scaffolds near "missing" exons and GC-rich first exons; the TOGA 2023 mutation rules; an assembly-level control by percent intact ancestral genes per haplotype; optional expression and relaxed-selection support; and many mutations in one gene as a warning of a collapsed copy or missing paralog (CDC27). Items marked inference in the notes (per-haplotype allele counts, short reads as the check on long-read homopolymer indels) have no published per-haplotype read rule behind them. No mammalian loss paper in the notes genotyped mutations across several individuals as routine; sister-species sharing replaces it. No source tested systematically for lineage-specific exon non-use with the gene kept.

## Dating, selection and trait links

### Meredith et al. 2009 - mixed-branch dating of a loss

Meredith RW, Gatesy J, Murphy WJ, Ryder OA, Springer MS. PLoS Genet 5: e1000634 (2009), [doi:10.1371/journal.pgen.1000634](https://doi.org/10.1371/journal.pgen.1000634). Read: full text (equations are images and could not be read).

**In short.** Introduced the standard way to date when a gene stopped working: estimate dN/dS on the branch where the gene became a pseudogene, assume purifying selection (omega below 1) before the loss and neutral evolution (omega = 1) after it, and solve for the time spent as a pseudogene.

<details><summary>More</summary>

- Variables: T = length of the mixed branch (million years), omega-m = its dN/dS; pseudogenic time Tp = T - Tf. A sensitivity variant assumes the synonymous rate on functional branches is 70 % of neutral. Software: PAML 4.2 codeml branch model; example functional omega 0.51 and mixed branch 0.98.
- Sharma 2018 wrote the same logic as K = Ks*Ts/T + Kn*Tn/T with Kn = 1, used TimeTree confidence-interval bounds to give a date range, and applied it to genes without shared mutations.

</details>

Weaknesses / contradictions: noisy on short branches (notes' inference); the notes found no minimum branch length or number of outgroups. The original derivation (Zhang ZD et al. 2010, Genome Biol 11: R26, cited by Sharma 2018) was not opened.

### Sharma and Hiller 2019 - properties of lost genes, Dollo parsimony

Sharma V, Hiller M. NAR Genom Bioinform 2: lqz012 (2019), [doi:10.1093/nargab/lqz012](https://doi.org/10.1093/nargab/lqz012). Read: full text.

**In short.** Shared inactivating mutations show a loss "arose before the split of these species"; Dollo parsimony decides between one loss and several independent losses. Lost genes are not a random draw from the genome.

<details><summary>More</summary>

- Lost genes are depleted in disease-associated and essential genes, show lower pleiotropy, and are enriched for mouse knockouts with "no detectable abnormal phenotype".
- The method "is more suited to single-copy genes", so "many members of large gene families are filtered out" and olfactory and immune enrichments may be underestimates.
- Read rule here: mutation "confirmed by at least five reads" with no reads supporting the ancestral allele (versus 10 reads in Sharma 2018); losses overlapping a gap are filtered.

</details>

Weaknesses / contradictions: read thresholds differ between the two Hiller-lab papers (5 versus 10 reads).

### RELAX, aBSREL and BUSTED (HyPhy)

Wertheim JO, et al. RELAX. Mol Biol Evol 32: 820-832 (2015), [doi:10.1093/molbev/msu400](https://doi.org/10.1093/molbev/msu400) (full text and HyPhy docs). Smith MD et al. aBSREL, Mol Biol Evol 32: 1342 (2015), [doi:10.1093/molbev/msv022](https://doi.org/10.1093/molbev/msv022). Murrell B et al. BUSTED, Mol Biol Evol 32: 1365 (2015), [doi:10.1093/molbev/msv035](https://doi.org/10.1093/molbev/msv035). Read: aBSREL and BUSTED through the HyPhy documentation page ([hyphy.org](https://hyphy.org/methods/selection-methods/)) only.

**In short.** RELAX is the formal test of whether selection was relaxed or intensified on chosen branches; it is not a test for positive selection. aBSREL and BUSTED answer the different question of positive selection.

<details><summary>More</summary>

- RELAX: "Given two subsets of branches in a phylogeny, RELAX can determine whether selective strength was relaxed or intensified"; exponent k below 1 means relaxed, above 1 intensified; needs at least one branch in each set.
- aBSREL tests "if positive selection has occurred on a proportion of branches"; its all-branch exploratory mode "has much lower power" than a priori foreground branches. BUSTED asks about positive selection "at at least one site on at least one branch".
- Use in a mammal loss paper: Zheng et al. 2022 retained pseudogenes only with higher dN/dS in the foreground and k below 1. Sharma 2018 ran no RELAX-type test and argued relaxation from timing (sperm whale BCO1).

</details>

Weaknesses / contradictions: Huelsmann 2019 and Sharma 2018 did not use RELAX, so it is common practice in some papers and absent from others; the notes' statement that reviewers "will likely expect" it is an inference.

### Zheng et al. 2022 - gene loss in naked and blind mole-rats

Zheng Z, Hua R, Xu G, Yang H, Shi P. BMC Biol 20: 44 (2022), [doi:10.1186/s12915-022-01243-0](https://doi.org/10.1186/s12915-022-01243-0). Read: full text.

**In short.** A rodent example using a non-TOGA pipeline (BLAT/genBlastA plus GeneWise) with a control on BUSCO genes.

<details><summary>More</summary>

- Counts: 167, 139, 341 and 112 losses in naked mole-rats, blind mole-rats, guinea pigs and rats. False-positive control: of 9,150 conserved BUSCO genes, 20 in blind and 22 in naked mole-rats were called pseudogenes (about 0.24 %). RELAX filter with k below 1; GO enrichment with Fisher's exact tests and FDR; hypergeometric overlap tests; no CAFE.

</details>

Weaknesses / contradictions: different pipeline from TOGA, so its false-positive rate is not comparable with the TOGA benchmark; the newest rodent example the notes found.

### Jebb et al. 2020 - Bat1K genomes

Jebb D, et al. Nature 583: 578-584 (2020), [doi:10.1038/s41586-020-2486-3](https://doi.org/10.1038/s41586-020-2486-3). Read: full text.

**In short.** Gene-loss screen next to separate positive-selection tests on the stem bat branch.

<details><summary>More</summary>

- A loss was called when "less than 80% of the ORF was intact in all six bats" in a 120-mammal alignment; genes "lost in more than 20% of non-Chiroptera Laurasiatherian mammals" were excluded; "10 genes that are inactivated in our 6 bat species but that are present in the majority of non-bat members of Laurasiatheria", confirmed in nine more bat genomes. Selection: aBSREL (HyPhy) and codeml (PAML). It also reported family-size change (expansion of anti-viral APOBEC3 genes).
- Related: the vampire bat paper (*Sci Adv* 8: eabm6494, 2022, [doi:10.1126/sciadv.abm6494](https://doi.org/10.1126/sciadv.abm6494), full text, PMC8956264) is the example the notes call the published standard: hg38 as reference, TOGA, raw-read support, shared homozygous mutation in a second assembly, manual inspection of alignment chains in the UCSC browser, and exclusion of genes with homozygous mutations in other bats.

</details>

Weaknesses / contradictions: loss thresholds differ between papers (80 % intact ORF here; 60 % in TOGA).

### Forward Genomics, RERconverge, PhyloAcc

Hiller M, et al. Cell Rep 2012; 2: 817-823, [doi:10.1016/j.celrep.2012.08.032](https://doi.org/10.1016/j.celrep.2012.08.032) (abstract only). Prudent X, et al. Mol Biol Evol 2016; 33: 2135-2150, [doi:10.1093/molbev/msw098](https://doi.org/10.1093/molbev/msw098) (abstract only; code github.com/hillerlab/ForwardGenomics). Kowalczyk A, et al. RERconverge, Bioinformatics 2019; 35: 4815-4817, [doi:10.1093/bioinformatics/btz468](https://doi.org/10.1093/bioinformatics/btz468) (full text). Hu Z, Sackton TB, Edwards SV, Liu JS. PhyloAcc, Mol Biol Evol 2019; 36: 1086-1100, [doi:10.1093/molbev/msz049](https://doi.org/10.1093/molbev/msz049) (abstract only).

**In short.** Methods that link repeated trait change to gene or element change across many species. Forward Genomics matches independent losses of a phenotype to loss patterns (it recovered the vitamin C gene Gulo); the 2016 versions control for relatedness and evolutionary rate and give significance. RERconverge tests association between relative evolutionary rate and binary or continuous traits. PhyloAcc models rate changes in conserved non-coding elements (flight loss in birds, marine transition in mammals), not protein-coding losses.

<details><summary>More</summary>

- Sharma 2018 built a gene-loss variant of Forward Genomics with phylogenetic generalized least squares (62 placental mammals; convergent-loss cutoff p below 10^-6).
- RERconverge input: gene trees with a common topology and branch lengths; foreground given as a tree or species set; case study with 62 mammals; gene loss and pseudogenes are not addressed explicitly.
- Gaudry et al. 2017 (UCP1, *Sci Adv* 3: e1602878, [doi:10.1126/sciadv.1602878](https://doi.org/10.1126/sciadv.1602878), abstract only): inactivating mutations in at least 8 of 18 placental orders; selection and timetree analyses match dates to metabolic reduction or Paleogene cooling.

</details>

Weaknesses / contradictions: all need many species with independent trait changes; the notes judge them out of scope for a two-genome paper (inference). The notes found no source measuring gene-length bias in loss enrichment.

### Mendes et al. 2020 - CAFE5 (abstract only)

Mendes FK, Vanderpool D, Fulton B, Hahn MW. Bioinformatics 36: 5516-5518 (2020), [doi:10.1093/bioinformatics/btaa1022](https://doi.org/10.1093/bioinformatics/btaa1022). Read: abstract only.

**In short.** Estimates gene gain and loss per family along a tree with gamma-distributed rate variation among families. It complements ortholog-level loss calls: it sees contraction of multi-copy families that TOGA-type screens filter out.

Weaknesses / contradictions: full text and manual not opened; recommended species numbers and error-model use are unverified. Results depend on annotation quality across species (notes' inference).

## Public data

### TOGA download portal and the UCSC TOGAv2 hub

Sources: [TOGA README](https://genome.senckenberg.de/download/TOGA/README.txt), [mm10 Rodentia listing](https://genome.senckenberg.de/download/TOGA/mouse_mm10_reference/Rodentia/) (opened 2026-12-18), [UCSC TOGAv2 hub description](https://hgdownload.soe.ucsc.edu/hubs/GCA/004/027/415/GCA_004027415.1/contrib/TOGAv2/TOGAv2.html). Read: all three opened.

**In short.** Per-species loss tables are public. They let a new genome be compared with sister and outgroup species without new alignments.

<details><summary>More</summary>

- Files per query species: orthologsClassification.tsv.gz (many2many, many2one, one2many, one2one, one2zero = lost gene), loss_summ_data.tsv.gz (classes I, PI, UL, M/PM, L, PG), geneInactivatingMutations.tsv.gz, codon and protein alignments, processed-pseudogene annotation. References: human hg38, mouse mm10, chicken galGal6.
- mouse_mm10_reference/Rodentia/ holds 107 assembly folders, including nine Dipodoidea (*Allactaga bullata*, *Dipus sagitta*, *Jaculus jaculus* two assemblies, *Orientallactaga sibirica* two assemblies, *Salpingotus crassicauda*, *Scarturus elater*, *Zapus hudsonius*), broad Muroidea coverage and other rodent outgroups. Top level also has human_hg38_reference/, BatAnnotationEVM/, MammalianDNAZooAssemblies/ and README.multipleCodonAlignments.txt (not opened).
- TOGA2 hub: placental references hg38, mm10, cow, elephant; citation "In preparation".

</details>

Weaknesses / contradictions: the rodent tables are TOGA1 calls against mm10, so they are not directly comparable with a new TOGA2 run. Whether public TOGA2 rodent tables exist, and whether the DNA Zoo folder adds rodents, was not checked.

## Source requests

Papers the notes could not open; their content is not guessed here.

- Zhang ZD, Frankish A, Hunt T, Harrow J, Gerstein M. Genome Biol 11: R26 (2010) - original derivation of the dating formula used by Sharma 2018 (known only as a reference of another paper).
- Botero-Castro F, et al. Avian Genomes Revisited: Hidden Genes Uncovered and the Rates versus Traits Paradox in Birds. Mol Biol Evol 2017, [doi:10.1093/molbev/msx236](https://doi.org/10.1093/molbev/msx236) - title and DOI confirmed only; neither abstract nor text retrievable.
- Alves et al. 2020 PseudoChecker (NAR 48: W321) - full text; the 97 % / 95 % validation figures need confirming.
- Watson and Warr 2019, Nat Biotechnol - journal version.
- CAFE5 full text and manual (Mendes 2020).
- The Springer, Gatesy and Emerling papers on pseudogene evidence and disputed loss claims (names given in the brief, no specific citations found or opened).
- PseudoPipe (Zhang et al. 2006), Pseudofinder (Syberg-Olsen et al. 2022), PaGeSearch (Genome Res 2024), Exonerate, GenomeThreader and GeMoMa papers.
- The miniprot paper itself (arXiv 2210.08052 seen only in a search summary), LiftOn (Genome Res 2025) and MACSE papers (DOIs unverified); a published 2024 BMC Genomics study on pseudogenes in microbial assemblies (search summary only).
- The Meyer et al. 2018 Science (PON1) and Jebb and Hiller 2018 papers, the Sharma 2018 author correction (PMC6904462), and the Zoonomia papers.
- TOGA2: the later Methods and supplement (loss thresholds, NMD handling, start/stop loss) beyond the first 100,000 characters, and the TOGA Science supplement.
- Not done in the notes: a census of tools used in 2020-2026 mammal loss papers; any limb- or hibernation-specific rodent loss paper; any 2023-2026 single-species rodent genome paper that used TOGA or TOGA2.
