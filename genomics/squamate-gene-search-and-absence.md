---
title: Finding genes across squamate genomes, and why genes look absent - searches, projection, false losses
type: literature-digest
---

> Type: literature digest. Survey made 2026-12-10. Every source below was read in full text unless the entry says otherwise; key quotes were re-checked against the saved files.
> Use when the topic is: searching many lizard and snake genome assemblies for a gene, protein-to-genome search (miniprot, tblastn, compleasm, BUSCO), gene projection (TOGA, GeMoMa) in squamates, calling a gene lost or absent, false gene losses from assembly gaps, GC-rich or fast-evolving genes.

# Finding genes across squamate genomes, and why genes look absent

<!-- lit-index:start -->
<nav class="lit-index" markdown="0">
<h2 id="index-of-works">Index of works (13)</h2>
<p class="lit-index-sec">Squamate studies</p>
<ol><li value="1"><a href="#src-1">Peng 2023 - Large-scale snake genome analyses provide insights into vertebrate development</a></li><li value="2"><a href="#src-2">Salve et al. 2026 - Chromosomal rearrangements and segmental deletions contribute to gene loss in squamates</a></li><li value="3"><a href="#src-3">Xie et al. 2025 - Convergent molecular evolution of viviparity across squamate reptiles</a></li><li value="4"><a href="#src-4">Talavera 2025 - Lizards on a sky archipelago: Genomic approaches to the evolution of the mountain genus <em>Iberolacerta</em></a></li><li value="5"><a href="#src-5">Wolf et al. 2026 - The genome of the relict earless monitor lizard, <em>Lanthanotus borneensis</em>, and the Toxicofera hypothesis</a></li></ol>
<p class="lit-index-sec">Search tools and their limits</p>
<ol><li value="6"><a href="#src-6">Huang &amp; Li 2023 - compleasm: a faster and more accurate reimplementation of BUSCO</a></li><li value="7"><a href="#src-7">Li 2023 - Protein-to-genome alignment with miniprot</a></li><li value="8"><a href="#src-8">Manni 2021 - BUSCO Update: Novel and Streamlined Workflows along with Broader and Deeper Phylogenetic Coverage for Scoring of Eukaryotic, Prokaryotic, and Viral Genomes</a></li><li value="9"><a href="#src-9">Muelbaier 2026 - Targeted ortholog search in unannotated genome assemblies with fDOG-Assembly</a></li><li value="10"><a href="#src-10">Weisman et al. 2020 - Many, but not all, lineage-specific genes can be explained by homology detection failure</a></li></ol>
<p class="lit-index-sec">Why genes look absent</p>
<ol><li value="11"><a href="#src-11">Kim 2022 - False gene and chromosome losses in genome assemblies caused by GC content variation and repeats</a></li><li value="12"><a href="#src-12">Hron et al. 2026 - Decoding the Avian Missing Gene Mystery: Dot Chromosomes Unmask Extensive Gene Loss and Novel Genetic Instability</a></li><li value="13"><a href="#src-13">Kirilenko 2023 - Integrating gene annotation with orthology inference at scale</a></li></ol>
</nav>
<!-- lit-index:end -->

## What this page is

A digest of the literature read for a planned test: take a short, conserved piece (about 500 bp of coding sequence) of each of a few genes, search many squamate assemblies with it, and compare the result with full-length protein searches, compleasm, BUSCO and tblastn against a known answer (the loci in well-annotated RefSeq genomes). The question behind it: how often does a search miss a gene that is present, and how does that change with the distance between species (squamate clades split 40-200 million years ago)?

**What the sources say, in short.**
- The two large squamate gene-loss screens searched with BLAST-family tools (tblastn with one lizard's proteins; BLASTn with human and chicken genes) and then confirmed candidates with reads, synteny and transcripts. Neither measured how often its search misses a present gene.
- Squamate annotations by projection use TOGA1 with one reference (a threefold spread in one-to-one genes across 141 genomes) or GeMoMa with several RefSeq species.
- The closest method precedents are compleasm (miniprot with BUSCO proteins) and fDOG-Assembly (a direct tblastn-versus-miniprot comparison in unannotated assemblies). A short conserved piece per gene as the query was not found in these sources.
- BUSCO 6 uses miniprot by default; its documentation and the compleasm paper warn that miniprot is weak on distant homologs.
- Genes look absent because assemblies lose GC-rich and repeat-rich DNA, and because short or fast-evolving genes fall below search scores. Lepidosaurs show few true losses of old gene duplicates (2-3 % at most), so a missing conserved gene is more often an artefact.

## Squamate studies

<hr class="entry-sep" id="src-1">

### Peng C, et al. (2023). Large-scale snake genome analyses provide insights into vertebrate development. Cell 186: 2959-2976

[doi:10.1016/j.cell.2023.05.030](https://doi.org/10.1016/j.cell.2023.05.030). An erratum has its own DOI, 10.1016/j.cell.2023.06.021 (not read). Read: Results as page text; the STAR Methods only as an excerpt copied from the publisher's page, not as a saved full page. Licence CC BY-NC-ND (as stated by the reading agent), so quotes are short.

**In short.** 14 new snake genomes from long reads. Lost genes: proteins of the European wall lizard searched against 25 snake genomes with tblastn, then raw reads mapped to the glass lizard genome; 156 genes called lost in the snake ancestor.

<details><summary>More</summary>

- Search: "… to all 25 selected snake genomes with tblastn v2.7.1+." A gene counted as present (and was dropped from the loss list) if a hit covered at least 60 % of the protein at 70 % identity or more.
- Read check: group 1 needs CDS "covered by 0x reads in all snakes" and reads in at least two lizards; group 2 needs more than 50 % of the CDS at 0x in at least 13 snakes.
- Result: "156 lost coding genes in snakes (Table S3)".
- New genomes annotated with GeMoMa v1.6.1 from six snake proteomes, plus AUGUSTUS and RNA-seq, merged with EVidenceModeler.

</details>

⚠ Weaknesses and contradictions: one query species (a lacertid) for all snakes; mapping snake reads to a lizard genome can give zero coverage from mapping failure alone (reading agent's concern, not the authors'); no test with a known present gene. Table S3 (the 156 genes) not read.

<hr class="entry-sep" id="src-2">

### Salve BG, Sonal H, Vijay N (2026). Chromosomal rearrangements and segmental deletions contribute to gene loss in squamates. BMC Biology 24: 72

[doi:10.1186/s12915-026-02540-8](https://doi.org/10.1186/s12915-026-02540-8) (preprint 10.1101/2025.07.03.663111). Full text, CC BY.

**In short.** 261 squamate assemblies. Genes missing from all 30 RefSeq-annotated squamates were searched with BLASTn using human and chicken genes, then checked by synteny, long reads, paralog trees and RNA-seq: 53 putative squamate-wide losses (14 without paralog, 15 with a retained paralog, 24 unresolved).

<details><summary>More</summary>

- Search: "BLASTn [98] searches (parameters: -evalue 0.05 -outfmt `17 SQ', 1, 6, and 7) across 261 squamate genome assemblies … using human (Homo sapiens) and chicken (Gallus gallus) gene sequences as queries".
- 77 of the 261 assemblies meet VGP-type quality thresholds. A near-T2T *Pogona* assembly was used as a check.
- The authors' own limit: "these genes may still exist in squamates but in highly diverged forms, making them difficult to detect using standard sequence homologybased approaches."

</details>

⚠ Weaknesses and contradictions: a nucleotide search with mammal and bird queries is weak for diverged coding sequence; no planted or simulated test of sensitivity. Supplementary Tables S5 and S12 not read.

<hr class="entry-sep" id="src-3">

### Xie H, Hunter D, Smout JL, Gaggiotti OE, et al. (2025). Convergent molecular evolution of viviparity across squamate reptiles. bioRxiv

[doi:10.1101/2025.09.26.678543](https://doi.org/10.1101/2025.09.26.678543). Full text, CC BY. No journal version found on 2026-12-10.

**In short.** 141 squamate genomes annotated with TOGA v1.1.5 from one reference, the leopard gecko, for convergent-evolution scans of viviparity.

<details><summary>More</summary>

- "we annotated every genome using TOGA v1.1.5".
- "Annotated one-to-one genes for each genome ranged from 5,804 to 16,528".
- Genomes filtered from 181 by BUSCO before annotation.

</details>

⚠ Weaknesses and contradictions: one reference about 200 million years from some queries; no validation of TOGA output; no loss calls. The threefold spread is what one deep reference gives across the clade.

<hr class="entry-sep" id="src-4">

### Talavera A, et al. (2025). Lizards on a sky archipelago: Genomic approaches to the evolution of the mountain genus *Iberolacerta*. bioRxiv

[doi:10.1101/2025.06.04.657811](https://doi.org/10.1101/2025.06.04.657811); later published in *Molecular Phylogenetics and Evolution*, doi:10.1016/j.ympev.2025.108527 (that version not read). Preprint full text, CC BY-NC-ND.

**In short.** GeMoMa v1.9 from the RefSeq proteins of six species (*Podarcis muralis*, *P. raffonei*, *Pantherophis guttatus*, *Pogona vitticeps*, *Lacerta agilis*, *Zootoca vivipara*), merged with Iso-Seq and BRAKER2 predictions in TSEBRA; BUSCO up to 95.1 % of 7,480 Sauropsida genes.

<details><summary>More</summary>

- "First we used GeMoMa v1.9 (Keilwagen et al., 2016), which is based on the … conservation of intron positions in related organisms."
- A gene search (hemoglobins) used blastp against the annotated proteins only, so a gene missing from the annotation would look absent.

</details>

⚠ Weaknesses and contradictions: no test of GeMoMa beyond BUSCO.

<hr class="entry-sep" id="src-5">

### Wolf M, Janke A, Smith KT (2026). The genome of the relict earless monitor lizard, *Lanthanotus borneensis*, and the Toxicofera hypothesis. BMC Biology 24: 58

[doi:10.1186/s12915-026-02552-4](https://doi.org/10.1186/s12915-026-02552-4) (PMC12961865). Full text, CC BY.

**In short.** 23 public squamate assemblies annotated with GeMoMa v1.7.1 only to find orthologs for trees (966 orthologs with at most 25 % missing species). No absence calls.

<details><summary>More</summary>

- "annotated … using the GeMoMa v1.7.1 pipeline". Reference proteomes and parameters are given in an earlier paper (Wolf et al. 2023, BMC Biology 21: 79; not read).

</details>

⚠ Weaknesses and contradictions: not a gene-search study; listed because it is often cited as a squamate-wide reannotation.

## Search tools and their limits

<hr class="entry-sep" id="src-6">

### Huang N, Li H (2023). compleasm: a faster and more accurate reimplementation of BUSCO. Bioinformatics 39: btad595

[doi:10.1093/bioinformatics/btad595](https://doi.org/10.1093/bioinformatics/btad595). Full text, CC BY.

**In short.** BUSCO's gene sets searched with one round of miniprot and BUSCO's HMMER score cutoffs. On the human T2T genome it calls 99.6 % complete against BUSCO's 95.7 %.

<details><summary>More</summary>

- "Compleasm performs one round of miniprot, while BUSCO performs two rounds of MetaEuk".
- "However, it should be noted that compleasm has limited sensitivity to distant homologs." For divergent assemblies the paper recommends combining compleasm and BUSCO.
- False presence: with human chromosome 1 removed, 93 of its 1,435 genes were still called complete (60 from processed pseudogenes, 33 from paralogs).

</details>

⚠ Weaknesses and contradictions: weaker than BUSCO on one divergent alga (7.5 points lower); the paralog and pseudogene problem is the opposite error to false absence.

<hr class="entry-sep" id="src-7">

### Li H (2023). Protein-to-genome alignment with miniprot. Bioinformatics 39: btad014

[doi:10.1093/bioinformatics/btad014](https://doi.org/10.1093/bioinformatics/btad014). Full text, CC BY; the GitHub README also read.

**In short.** Fast splice-aware protein-to-genome aligner. Coverage of annotated coding sequence: mouse to human 90.1 %, zebrafish to human 63.1 %.

<details><summary>More</summary>

- Seeds: 6-mers in a reduced amino-acid alphabet, half of them sampled. More seeds were not added: "We did not use this strategy as miniprot seems reasonably sensitive to real data."
- README: miniprot "is not optimized for mapping distant homologs"; seeding can be tuned for sensitivity at a cost in speed.
- No analysis of query length and no comparison with tblastn or HMMER.

</details>

⚠ Weaknesses and contradictions: a short, diverged query has fewer chances of a seed hit (an inference, not tested in the paper).

<hr class="entry-sep" id="src-8">

### Manni M, et al. (2021). BUSCO Update: Novel and Streamlined Workflows along with Broader and Deeper Phylogenetic Coverage for Scoring of Eukaryotic, Prokaryotic, and Viral Genomes. Molecular Biology and Evolution 38: 4647-4654 (with the BUSCO 6.1 changelog and user guide)

[doi:10.1093/molbev/msab199](https://doi.org/10.1093/molbev/msab199). Paper full text (CC BY); BUSCO 6 has no own paper (Tegenfeldt et al. 2025 *NAR* on OrthoDB 12 read instead), its changelog and user guide read.

**In short.** Since 5.7.0 BUSCO searches eukaryote genomes with miniprot by default ("Make Miniprot pipeline the default option for eukaryote genomes"). A gene is Complete only if its match is long enough relative to the gene model, so a short query piece would count as Fragmented.

<details><summary>More</summary>

- User guide: "Miniprot may underperform for highly divergent assemblies (with respect to the species in the BUSCO datasets), due to its limited sensitivity to divergent orthologs."
- Length rule (odb12.2 datasets): a match longer than the smallest of 90 % of the median length, the median minus two scaled MADs (capped at 25 % of the median), or 80 % of the profile length. Older odb12 sets without a length table: 80 % of the profile length (compleasm code).
- Manni et al. tested gene sets depleted by 0-100 %, a model for a known-absent control.

</details>

⚠ Weaknesses and contradictions: BUSCO labels do not separate an assembly gap, a base error and a real absence (Kirilenko et al. 2023, below).

<hr class="entry-sep" id="src-9">

### Muelbaier H, et al. (2026). Targeted ortholog search in unannotated genome assemblies with fDOG-Assembly. Nucleic Acids Research 54: gkag929

[doi:10.1093/nar/gkag929](https://doi.org/10.1093/nar/gkag929) (PMC13617353). Full text; licence not checked, so quotes are short.

**In short.** The only direct comparison found of tblastn and miniprot as engines for finding orthologs in assemblies (954 genes, 10 animals), next to BUSCO and compleasm.

<details><summary>More</summary>

- fDOG-Assembly with miniprot and compleasm, "which both rely only on MiniProt, perform comparably".
- "tblastn seems to slightly perform better than MiniProt in recovering co-orthologs from more distantly related" species (Discussion; Supplementary Table S10, not read).

</details>

⚠ Weaknesses and contradictions: no squamates; the table digits were garbled in the text extraction and were not used.

<hr class="entry-sep" id="src-10">

### Weisman CM, Murray AW, Eddy SR (2020). Many, but not all, lineage-specific genes can be explained by homology detection failure. PLoS Biology 18: e3000862

[doi:10.1371/journal.pbio.3000862](https://doi.org/10.1371/journal.pbio.3000862). Full text, CC BY.

**In short.** Whether a homolog is found depends on protein length and rate of evolution: short, fast genes are the first to look absent. Searching only one place lowers the score needed.

<details><summary>More</summary>

- "a proteome-wide search would need a BLASTP score of approximately 37 to achieve an E-value of 0.001, but a single-protein search would only require a score of approximately 24."

</details>

⚠ Weaknesses and contradictions: fungi and insects, protein against proteome; no genome search.

## Why genes look absent

<hr class="entry-sep" id="src-11">

### Kim J, et al. (2022). False gene and chromosome losses in genome assemblies caused by GC content variation and repeats. Genome Biology 23: 204

[doi:10.1186/s13059-022-02765-0](https://doi.org/10.1186/s13059-022-02765-0). Full text, CC BY.

**In short.** Older short-read assemblies of four vertebrates (no reptiles) against new VGP assemblies: "up to 11% of genomic sequence is entirely missing in the previous assemblies", and 26-60 % of genes carried at least one kind of false loss, mostly from GC-rich and repeat-rich regions.

<details><summary>More</summary>

- On BUSCO: "missing BUSCO genes could be regarded as more likely to be the result of errors in assemblies rather than real biological variation."
- False losses shown by presence in the newer assembly, read depth and projection.

</details>

⚠ Weaknesses and contradictions: about assembly quality, not search sensitivity; a read-depth test on an assembly cannot see sequence absent from it.

<hr class="entry-sep" id="src-12">

### Hron T, Miklík D, Pačes J, Pajer P, et al. (2026). Decoding the Avian Missing Gene Mystery: Dot Chromosomes Unmask Extensive Gene Loss and Novel Genetic Instability. Genome Biology and Evolution 18: evag038

[doi:10.1093/gbe/evag038](https://doi.org/10.1093/gbe/evag038) (PMC12954441). Full text, CC BY.

**In short.** Many "missing" bird genes sit on GC-rich dot chromosomes. Presence was defined by a tBLASTn hit of a close species' protein in the right syntenic place; lepidosaurs and turtles lost few old gene duplicates.

<details><summary>More</summary>

- "Any good match in appropriate syntenic context was used as proof of the gene presence".
- "We observed only marginal loss of ohnologs in amphibians and two reptile lineages, lepidosaurs and turtles, and this loss was somewhat higher (2% to 3%) in paralogons that map in birds to dot chromosomes".

</details>

⚠ Weaknesses and contradictions: no comparison of search tools; 42 dot-chromosome genes were not found even in the T2T chicken.

<hr class="entry-sep" id="src-13">

### Kirilenko BM, et al. (2023). Integrating gene annotation with orthology inference at scale. Science 380: eabn3107

[doi:10.1126/science.abn3107](https://doi.org/10.1126/science.abn3107) (author manuscript PMC10193443). Full text of the author manuscript; quotes short.

**In short.** TOGA projects genes along whole-genome alignment chains and works for "alignable" genomes, about 0.6 substitutions per neutral site; for marsupials and monotremes "human is not a powerful reference". Squamate clades are as old as or older than those splits.

<details><summary>More</summary>

- Classes: intact, partially intact, missing (less than half of the coding sequence present), uncertain loss, lost; exons Present, Missing (assembly gap) or Deleted (too diverged to align).
- "BUSCO's values saturate at ~97% for highly complete assemblies"; two bat assemblies with the same BUSCO differ by six points in TOGA completeness.

</details>

⚠ Weaknesses and contradictions: no comparison with tblastn, HMMER or miniprot; no lepidosaur tested.

## Source requests

Not read, and what reading them would add:
- Peng et al. 2023 Table S3 (the 156 genes) and the full saved Methods; Salve et al. 2026 Tables S5 and S12; fDOG-Assembly Table S10 (tblastn versus miniprot at distance).
- Wolf et al. 2023 *BMC Biology* 21: 79 (the GeMoMa set-up used for squamates).
- No numeric identity limit for miniprot or tblastn detection, and no squamate-specific sensitivity data, was found in these sources.
