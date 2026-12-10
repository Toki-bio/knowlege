---
title: Two mitochondrial haplotypes in one animal - length heteroplasmy, point heteroplasmy, mixtures and PCR artefacts (reptile focus)
type: literature-digest
---

> Type: literature digest. Compiled 2026-12-10 from three reading passes (control-region length heteroplasmy in reptiles; point heteroplasmy, paternal leakage and recombination; telling heteroplasmy from a mixed sample, and PCR artefacts). Read level is stated per entry: **raw full text** (PubMed Central text read directly), **full text via extract** (page read through a fetch tool that returns a model-made summary; its quotes were not checked against the original), **abstract only**.
> Use when the topic is: heteroplasmy (more than one mitochondrial DNA (mtDNA) type inside one individual), length variation of tandem repeats in the mitochondrial control region (CR), two mtDNA haplotypes found in long reads (PacBio HiFi, Oxford Nanopore) of one animal, paternal leakage, telling heteroplasmy from DNA of two individuals mixed in one sample, PCR chimeras and stutter in amplified libraries.
> Related page: [Mitogenome assembly, NUMT filtering and heteroplasmy calling: tools and benchmarks](../mitogenome-assembly-numt-heteroplasmy-tools/) (tools; this page is about the biology and the evidence). NUMT = nuclear copy of mitochondrial DNA.

# Two mitochondrial haplotypes in one animal

<!-- lit-index:start -->
<nav class="lit-index" markdown="0">
<h2 id="index-of-works">Index of works (26)</h2>
<p class="lit-index-sec">A. Control-region repeats and length heteroplasmy in reptiles</p>
<ol><li value="1"><a href="#src-1">1. Densmore, Wright &amp; Brown 1985: frequent length variation and heteroplasmy in whiptail lizards</a></li><li value="2"><a href="#src-2">2. Ray &amp; Densmore 2003: heteroplasmic tandem repeats in crocodilian control regions</a></li><li value="3"><a href="#src-3">3. Kaur &amp; Ong 2011: control-region repeats in <em>Tomistoma</em></a></li><li value="4"><a href="#src-4">4. Drosopoulou et al. 2012: loggerhead turtle mitogenome</a></li><li value="5"><a href="#src-5">5. Xiaokaiti et al. 2022: sea-snake mitogenomes with Nanopore reads</a></li><li value="6"><a href="#src-6">6. Formenti et al. 2021 (VGP): long-read mitogenomes of 100 vertebrates</a></li><li value="7"><a href="#src-7">7. Wilkinson &amp; Chapman 1991: inheritance and rate of length heteroplasmy in bats</a></li><li value="8"><a href="#src-8">7b. Large mtDNA duplications in lizards (Moritz &amp; Brown 1987; Stanton et al. 1994; Zevering et al. 1991)</a></li></ol>
<p class="lit-index-sec">B. Two haplotypes in one animal: point heteroplasmy, paternal leakage, recombination</p>
<ol><li value="9"><a href="#src-9">8. Macey et al. 2021: two deeply divergent mitogenomes in one tuatara</a></li><li value="10"><a href="#src-10">9. Ujvari, Dowton &amp; Madsen 2007: mtDNA recombination in a frillneck lizard hybrid zone</a></li><li value="11"><a href="#src-11">10. Vilaça et al. 2023: paternal leakage in sea-turtle hybrids</a></li><li value="12"><a href="#src-12">11. Wolff et al. 2008: no paternal leakage in 10,082 chinook salmon offspring</a></li><li value="13"><a href="#src-13">12. Rensch et al. 2016: heteroplasmy in vertebrates from ChIP-seq reads</a></li><li value="14"><a href="#src-14">13. Zaidi et al. 2019: bottleneck and persistence of heteroplasmy in human families</a></li><li value="15"><a href="#src-15">14. Freyer et al. 2012: where the shift happens (mouse)</a></li><li value="16"><a href="#src-16">14b. Further sources on heteroplasmy in wild vertebrates (abstract only)</a></li></ol>
<p class="lit-index-sec">C. Heteroplasmy or two animals mixed? Linked variants on single molecules</p>
<ol><li value="17"><a href="#src-17">15. Weissensteiner et al. 2021 (haplocheck): contamination from the mtDNA tree</a></li><li value="18"><a href="#src-18">16. Zhang et al. 2020 (VerifyBamID2): contamination from nuclear allele fractions</a></li><li value="19"><a href="#src-19">17. Forensic mtDNA: mixtures versus heteroplasmy (Holland et al. 2011; Just et al. 2015)</a></li><li value="20"><a href="#src-20">18. Lüth et al. 2026: two-haplotype mixtures phased on PacBio HiFi reads</a></li><li value="21"><a href="#src-21">19. Rebolledo-Jaramillo et al. 2014: mother-child mtDNA differences</a></li></ol>
<p class="lit-index-sec">D. PCR artefacts that make or break linkage</p>
<ol><li value="22"><a href="#src-22">20. Potapov &amp; Ong 2017: PCR errors and recombination counted by PacBio</a></li><li value="23"><a href="#src-23">21. Kebschull &amp; Zador 2015: template switching depends on cycles and concentration</a></li><li value="24"><a href="#src-24">22. Mikhaylova et al. 2024: amplicon chimeras are crossovers between haplotypes</a></li><li value="25"><a href="#src-25">23. Shinde et al. 2003: Taq slippage in repeats mostly shortens them</a></li><li value="26"><a href="#src-26">24. Other sources seen at abstract level</a></li></ol>
</nav>
<!-- lit-index:end -->

## The question

Long reads of one wild squamate showed two mtDNA haplotypes, the minor one at roughly a third of the reads. They differ at **one substitution in a protein-coding gene** and in the **length of a control-region tandem-repeat array** (about 100 bp), and the two differences travel together on the same reads. NUMT origin was excluded (read share, read error rate). Questions: how is this explained (heteroplasmy?), and has something like this been described?

## Summary

- **Length heteroplasmy of control-region repeats is old and common knowledge in reptiles**: whiptail lizards (*Cnemidophorus*, source 1), crocodilians (sources 2, 3), turtles (source 4), sea snakes read with Nanopore (source 5), the sand lizard and other vertebrates in long-read mitogenomes (source 6). The favoured mechanism is slippage during replication; in bats the rate is about 1 % per generation and heteroplasmy passes stably from mother to offspring (source 7).
- **A point substitution linked to a repeat-length form on the same molecules: no reptile report found.** No reader found any animal paper that phases a control-region repeat length with a substitution elsewhere on single long reads. Cloning studies (source 3) and restriction studies (source 1) could not do this. Absence in three searches is not proof that none exists.
- **The nearest reptile precedent is the tuatara** (source 8): one male carries two whole mitogenomes, the minor at 14.5 % of reads, but they are **10.4 % divergent**, so it is a different class from a one-substitution pair. The authors leave the origin open.
- **Paternal leakage is a poor fit for a one-substitution pair**: reported reptile cases are hybrids or hybrid zones where the two types differ at many sites (sources 9, 10); in a wild fish no leakage was seen in 10,082 offspring (source 11).
- **Point heteroplasmy itself is common** (in about a quarter to a half of individuals, at detection floors of 10-15 %; sources 12, 18) and shifts strongly between mother and offspring through a germline bottleneck of roughly 7-35 units (sources 13, 14, 19); a variant at 50 % persists for about 7 generations in humans (source 13). Coding heteroplasmies are mostly synonymous or conservative (source 12).
- **Telling heteroplasmy from a two-animal mixture**: mtDNA-only tools need a haplogroup tree and at least two diagnostic sites, and their authors say they cannot separate animals of the same maternal line (sources 15, 17). Nuclear allele-fraction methods are the principle to use (source 16), but published tools are human-only. Two unrelated conspecifics usually differ at many mitogenome sites (tuatara populations: 1.0 %, source 8), so a one-site difference points to one maternal lineage.
- **PCR can break or fake linkage**: recombination between templates during PCR (sources 20, 21, 22) and "major front, minor back" chimeras in mtDNA mixtures (source 17); polymerase stutter mostly shortens repeats (source 23). An unamplified library of the same animal is the cleaner test of linkage.


## A. Control-region repeats and length heteroplasmy in reptiles

<hr class="entry-sep" id="src-1">

### 1. Densmore, Wright & Brown 1985: frequent length variation and heteroplasmy in whiptail lizards

Densmore LD, Wright JW, Brown WM. 1985. Length variation and heteroplasmy are frequent in mitochondrial DNA from parthenogenetic and bisexual lizards (genus *Cnemidophorus*). *Genetics* 110: 689-707. [doi:10.1093/genetics/110.4.689](https://doi.org/10.1093/genetics/110.4.689) (Crossref-checked). Read level: abstract only (PubMed Central holds a scan only).

**In short.** Restriction digests of mtDNA from 92 lizards: almost no site changes, but two fragments vary in length, and the same two regions are often heteroplasmic. One region is next to the D-loop.

<details><summary>More</summary>

- Quote: "one by a variable amount up to a maximum difference of approximately 370 base pairs (bp) and the other by a discrete amount of 35 bp, these two fragments occasionally varied within, as well as between, samples" (abstract).
- Quote: "Variability in the copy number of a tandemly repeated 64-bp sequence appears to be one component of the variation, but others (e.g., base substitutions or small additions/deletions) must also be involved." (abstract)
- Quote: "The frequent occurrence of these length variations suggests either that they can be generated rapidly or that they were inherited from a highly polymorphic ancestor. The former interpretation is favored." (abstract)

</details>

⚠ Weaknesses and contradictions: restriction fragments cannot show which base changes sit on which molecule. Whether the substitutions mentioned are linked to particular length forms is not in the abstract (source request).

<hr class="entry-sep" id="src-2">

### 2. Ray & Densmore 2003: heteroplasmic tandem repeats in crocodilian control regions

Ray DA, Densmore LD. 2003. Repetitive sequences in the crocodilian mitochondrial control region: poly-A sequences and heteroplasmic tandem repeats. *Molecular Biology and Evolution* 20: 1006-1013. [doi:10.1093/molbev/msg117](https://doi.org/10.1093/molbev/msg117) (Crossref-checked). Read level: full text via extract.

**In short.** Control-region PCR products of 11 crocodilian species were cloned. In *Crocodylus moreletii* nine size classes were seen, and three animals carried more than one length class. Slipped-strand mispairing is the favoured mechanism.

<details><summary>More</summary>

- Quotes (as returned by the extract): "Three heteroplasmic individuals were identified, cm2664, cm2465, and cm3433." "Nine size classes ranging in size from 536 bp to 678 bp were observed." "Depending on which strand slips and is mispaired, arrays can be increased or decreased in size."
- Controls: at least 10 colonies per individual; CsCl-purified mtDNA gave the same sequences, to exclude NUMTs (per extract).
- Repeat units about 50-80 bp plus a poly-A tract; whole-repeat changes plus small poly-A changes. The authors argue against the illegitimate-elongation model of Buroker et al. 1990 ([doi:10.1093/genetics/124.1.157](https://doi.org/10.1093/genetics/124.1.157)) and caution that repeat number can differ between tissues (per extract).

</details>

⚠ Weaknesses and contradictions: cloning after PCR cannot exclude PCR-made stutter or recombinants; the extract reports a sample-size mismatch between text (19 animals) and Table 2 (29). No linkage to substitutions elsewhere.

<hr class="entry-sep" id="src-3">

### 3. Kaur & Ong 2011: control-region repeats in *Tomistoma*

Kaur T, Ong AHK. 2011. Heteroplasmy, length, and sequence characterization of the mitochondrial control region in *Tomistoma schlegelii*. *Biochemical Genetics* 49: 562-575. [doi:10.1007/s10528-011-9431-y](https://doi.org/10.1007/s10528-011-9431-y) (PubMed record). Read level: abstract only.

**In short.** Animals differ by about 50-100 bp in a variable-number tandem repeat (104-bp core unit); only one animal was heteroplasmic; the repeat pattern passed unchanged from mother to all offspring in one family.

<details><summary>More</summary>

- Quote: "we detected length variations of approximately 50-100 bp among individuals, and only one individual showed a heteroplasmic band" (abstract).
- Quote: "A conserved motif seen in a family unit indicated that the repeat pattern was stably inherited from the maternal parent to all offspring." (abstract)

</details>

⚠ Weaknesses and contradictions: PCR band sizes only; one family.

<hr class="entry-sep" id="src-4">

### 4. Drosopoulou et al. 2012: loggerhead turtle mitogenome

Drosopoulou E et al. 2012. *Mitochondrial DNA* 23: 1-12. [doi:10.3109/19401736.2011.637109](https://doi.org/10.3109/19401736.2011.637109). Read level: abstract only.

**In short.** Length polymorphism and heteroplasmy among and within loggerhead turtles, from a microsatellite at the 3' end of the control region.

<details><summary>More</summary>

- Quote: "MtDNA length polymorphism and heteroplasmy were observed among, and within, individuals due to the variable size of a microsatellite repeat residing at the 3' end of the control region." (abstract)

</details>

⚠ Weaknesses and contradictions: abstract only; none found.

<hr class="entry-sep" id="src-5">

### 5. Xiaokaiti et al. 2022: sea-snake mitogenomes with Nanopore reads

Xiaokaiti X, Hashiguchi Y, Ota H, Kumazawa Y. 2022. *Genes* 13: 1470. [doi:10.3390/genes13081470](https://doi.org/10.3390/genes13081470). Read level: full text via extract.

**In short.** Nanopore, Sanger and Illumina on three sea snakes and a coral snake with duplicated control regions and long tandem repeats. In *Hydrophis melanocephalus* a long PCR gave two bands, and Nanopore reads showed they differ in repeat number, read as heteroplasmy.

<details><summary>More</summary>

- Quotes (extract): "Nanopore sequencing was especially effective in accurately reading through long tandem repeats in these genomes." "This could be recognized as the heteroplasmic state of mtDNA in the repetitive number of tandem repeats."
- Repeats: 190-bp unit 10 and 8 times in *Emydocephalus ijimae*; 112-bp unit 32 times in a 4,422-bp insertion in *Sinomicrurus japonicus* (per extract).

</details>

⚠ Weaknesses and contradictions: earlier short-read sea-snake mitogenomes lacked these repeats (short reads collapse repeats). Linkage to substitutions not reported.

<hr class="entry-sep" id="src-6">

### 6. Formenti et al. 2021 (VGP): long-read mitogenomes of 100 vertebrates

Formenti G et al. 2021. Complete vertebrate mitogenomes reveal widespread repeats and gene duplications. *Genome Biology* 22: 120. [doi:10.1186/s13059-021-02336-9](https://doi.org/10.1186/s13059-021-02336-9). Read level: full text via extract (first 100,000 of 143,737 characters).

**In short.** Long reads show repeats and duplications that short-read mitogenomes miss. In a few species some reads lacked a repeat or duplication that other reads carried, read as heteroplasmy. Sand lizard (*Lacerta agilis*): a 1,977-bp duplication near the replication origin, missing in the short-read assembly.

<details><summary>More</summary>

- Quotes (extract): "in a few species, repetitive elements and duplications were missing in a few reads spanning the region, whereas the other reads supported the reference, indicative of heteroplasmy". "Major deviations of +/- 0.2 in length of repetitive elements and duplications are unlikely explained by sequencing errors."
- Kakapo (bird): reads with 7 to 13 repeats. Sand lizard: 11 of 145 Nanopore reads above 16 kb fully spanned the duplication. "The presence of repeats or duplications was not associated with tissue type."
- Reptiles in the set: one lizard and three turtles; all four carried repeats.
- Also in the tools page as mitoVGP.

</details>

⚠ Weaknesses and contradictions: heteroplasmy inferred from few reads; no test of mixed animals; linkage to substitutions not reported in the part read.

<hr class="entry-sep" id="src-7">

### 7. Wilkinson & Chapman 1991: inheritance and rate of length heteroplasmy in bats

Wilkinson GS, Chapman AM. 1991. *Genetics* 128: 607-617. [doi:10.1093/genetics/128.3.607](https://doi.org/10.1093/genetics/128.3.607). Read level: abstract only (the PubMed Central copy is a scan). Mammal; included as the key inheritance and rate reference.

**In short.** D-loop length variation in 28 % of 195 evening bats (an 81-bp unit repeated 5-8 times). Heteroplasmy passed stably from mother to offspring in 109 pairs with one exception; mutation rate about 10<sup>-2</sup> per generation; model: replication slippage.

<details><summary>More</summary>

- Quotes (abstract): "heteroplasmy is stably transmitted from mother to offspring with one exception: a heteroplasmic offspring had a homoplastic mother and sib." "The observed mutation rate per generation, mu, for length polymorphism is comparable to an independent estimate, mu = 10(-2)". "consistent with a model of concerted evolution due to unidirectional replication slippage."
- Follow-up: Wilkinson GS, Mayer F, Kerth G, Petri B. 1997. Evolution of repeated sequence arrays in the D-loop region of bat mitochondrial DNA. *Genetics* 146: 1035-1048. [doi:10.1093/genetics/146.3.1035](https://doi.org/10.1093/genetics/146.3.1035) (Crossref-checked; not opened).

</details>

⚠ Weaknesses and contradictions: mammal; abstract only.

<hr class="entry-sep" id="src-8">

### 7b. Large mtDNA duplications in lizards (Moritz & Brown 1987; Stanton et al. 1994; Zevering et al. 1991)

- Moritz C, Brown WM. 1987. *PNAS* 84: 7183-7187. [doi:10.1073/pnas.84.20.7183](https://doi.org/10.1073/pnas.84.20.7183). Abstract only. Quote: "They appear to be ephemeral; in no case is the same duplication shared by mitochondrial DNAs from closely related species." Duplications of 0.8-8.0 kb explain most mtDNA size variation (17-25 kb) in lizards; more frequent in triploids.
- Moritz C, Brown WM. 1986. Tandem duplication of D-loop and ribosomal RNA sequences in lizard mitochondrial DNA. *Science*. [doi:10.1126/science.3018925](https://doi.org/10.1126/science.3018925) (Crossref-checked; not opened).
- Stanton DJ, Daehler LL, Moritz CC, Brown WM. 1994. *Genetics* 137: 233-241. [doi:10.1093/genetics/137.1.233](https://doi.org/10.1093/genetics/137.1.233). Abstract only: duplication end points lie "within or immediately adjacent to sequences in tRNA, rRNA or protein genes".
- Zevering CE, Moritz C, Heideman A, Sturm RA. 1991. *J Mol Evol* 33: 431-441. [doi:10.1007/BF02103135](https://doi.org/10.1007/BF02103135). Abstract only: a 5-kb addition in all 77 *Heteronotia binoei* geckos; "for one gene the functional copy was heteroplasmic for another deletion".

**In short.** Kilobase-scale duplications that include genes are common and short-lived in lizard mtDNA, especially in parthenogens; these are a different scale from control-region repeat arrays.

⚠ Weaknesses and contradictions: abstracts only.


## B. Two haplotypes in one animal: point heteroplasmy, paternal leakage, recombination

<hr class="entry-sep" id="src-9">

### 8. Macey et al. 2021: two deeply divergent mitogenomes in one tuatara

Macey JR, Pabinger S, Barbieri CG et al. 2021. Evidence of two deeply divergent co-existing mitochondrial genomes in the Tuatara reveals an extremely complex genomic organization. *Communications Biology* 4: 116. [doi:10.1038/s42003-020-01639-0](https://doi.org/10.1038/s42003-020-01639-0) (Crossref-checked). Read level: **raw full text** (PubMed Central PMC7846811, main text; supplement not opened).

**In short.** One wild male tuatara (*Sphenodon punctatus*), blood DNA, Illumina and Nanopore: two complete mitogenomes, M1 and M2, 10.4 % divergent. M2 is 14.5 % of assignable reads. Not NUMT. The origin is unknown; M2 was not found in four females sequenced less deeply.

<details><summary>More</summary>

- Quote: "Mined Illumina mtDNA reads totaling 209,650 from LAI, identify 30,005 as M2, and 176,980 as M1 ... Thus, M2 is represented by 14.5% (1/7th concentration) of assignable reads" (Results, Inheritance of two mt-genomes).
- NUMT excluded: "no sequencing reads, whether short or long-read data, were flanked by nuclear DNA" (Results); strand bias, open reading frames, folded tRNAs.
- Population benchmark: northern and southern M1 groups are separated by "1.0% sequence divergence"; M2 is 11.1 % from all M1 (Fig. 3 legend).
- Nanopore: 114 reads M1, 32 reads M2 (Table 1); one read spans a whole M1 molecule.
- Quote: "the origin, inheritance mechanism, and maintenance of the two molecules remains unknown. Thus, for now, our results do not conclusively support, nor refute a DUI hypothesis." (Discussion; DUI = doubly uniparental inheritance, known from bivalves.)
- Selection: mean dN/dS 0.096; putative positive selection at 55 sites in M2, 43 in transmembrane regions (their analysis).

</details>

⚠ Weaknesses and contradictions: one animal, one tissue, no pedigree; a mixture of two animals is not discussed or tested; the adaptive interpretation is a hypothesis. Different class from a one-substitution pair.

<hr class="entry-sep" id="src-10">

### 9. Ujvari, Dowton & Madsen 2007: mtDNA recombination in a frillneck lizard hybrid zone

Ujvari B, Dowton M, Madsen T. 2007. Mitochondrial DNA recombination in a free-ranging Australian lizard. *Biology Letters* 3: 189-192. [doi:10.1098/rsbl.2006.0587](https://doi.org/10.1098/rsbl.2006.0587) (Crossref-checked). Read level: full text via extract (PMC2375962; Europe PMC and the PubMed Central XML service return no text).

**In short.** Two mtDNA haplotype groups of *Chlamydosaurus kingii* meet in a hybrid zone; one of 74 lizards carries a recombinant pattern, explained by paternal leakage. No heteroplasmy was detected in any animal.

<details><summary>More</summary>

- Abstract (PubMed): paternal leakage in hybrid zones gives "transient heteroplasmy, resulting in an increased possibility of recombination".
- Per extract: 20 variable sites (7 in ND2, 13 in ND4); the two groups differ at 18 of them; one non-synonymous (ND2 site 4407). Recombinant lizard matches one group at all ND2 sites and the other at 11 of 13 ND4 sites; breakpoint between 3,827 and 5,131 bp; four recombination tests significant.
- Per extract: "we did not detect any heteroplasmy among the 74 lizards analysed."

</details>

⚠ Weaknesses and contradictions: recombination inferred from one animal by software; complete mitogenomes of only three lizards. The extract's quotes and site counts are not checked against the original (source request). The two haplotypes differ at many sites, unlike a one-substitution pair.

<hr class="entry-sep" id="src-11">

### 10. Vilaça et al. 2023: paternal leakage in sea-turtle hybrids

Vilaça ST, Maroso F, Lara P et al. 2023. *Molecular Ecology* 32: 628-643. [doi:10.1111/mec.16773](https://doi.org/10.1111/mec.16773) (Crossref-checked). Read level: abstract only (publisher and bioRxiv pages refused the fetch).

**In short.** Loggerhead x hawksbill F1 hybrids carry mitochondria of the father's species in varying proportions.

<details><summary>More</summary>

- Quote: "We detected paternal leakage in F1 hybrids and different proportions of mitochondria from maternal and paternal species." (abstract)

</details>

⚠ Weaknesses and contradictions: interspecific hybrids of deeply divergent species; per-animal proportions not in the abstract (source request).

<hr class="entry-sep" id="src-12">

### 11. Wolff et al. 2008: no paternal leakage in 10,082 chinook salmon offspring

Wolff JN, Gandre S, Kalinin A, Gemmell NJ. 2008. *Genetics* 179: 1029-1032. [doi:10.1534/genetics.107.085274](https://doi.org/10.1534/genetics.107.085274) (Crossref-checked). Read level: full text via extract (PMC2429856).

**In short.** Twelve crosses between haplogroups, 10,082 embryos, a 4-SNP assay: no paternal mtDNA detected; leakage below 0.03 %.

<details><summary>More</summary>

- Detection limits 1:64 and 1:2048 dilution (per extract). The authors note leakage reported in at least 15 species, most from hybrid zones (per extract).

</details>

⚠ Weaknesses and contradictions: fish; a single animal's leakage cannot be excluded this way. Contrasts with the hybrid cases (sources 9, 10).

<hr class="entry-sep" id="src-13">

### 12. Rensch et al. 2016: heteroplasmy in vertebrates from ChIP-seq reads

Rensch T, Villar D, Horvath J, Odom DT, Flicek P. 2016. Mitochondrial heteroplasmy in vertebrates using ChIP-sequencing data. *Genome Biology* 17: 139. [doi:10.1186/s13059-016-0996-y](https://doi.org/10.1186/s13059-016-0996-y) (Crossref-checked). Read level: full text via extract (first 100,000 of 122,000 characters).

**In short.** 79 individuals of 16 vertebrate species (mostly mammals, chicken; no reptiles): 57 % carried heteroplasmy at a minor-allele floor of 15 %. Coding heteroplasmies were mostly synonymous or conservative.

<details><summary>More</summary>

- Quote (extract): heteroplasmies in protein-coding genes are "almost exclusively either synonymous mutations or result in biochemically similar amino acids"; 11 non-synonymous, 13 synonymous.

</details>

⚠ Weaknesses and contradictions: off-target ChIP reads; 15 % floor; no reptiles.

<hr class="entry-sep" id="src-14">

### 13. Zaidi et al. 2019: bottleneck and persistence of heteroplasmy in human families

Zaidi AA, Wilton PR, Su MS-W et al. 2019. *PNAS* 116: 25172-25178. [doi:10.1073/pnas.1906331116](https://doi.org/10.1073/pnas.1906331116) (Crossref-checked). Read level: full text via extract (PMC6911200).

**In short.** 345 people in 96 families: about one heteroplasmy per sample at 1 % or more; germline bottleneck of about 7-10 segregating units; a variant at 50 % persists about 7 generations on average; predicted pathogenic variants stay at low frequency.

<details><summary>More</summary>

- Quote (extract): "5/10 heteroplasmies present in a grandmother persisted in, at least, 1 of her grandchildren."
- Non-synonymous to synonymous ratio 0.43; protein-coding heteroplasmies depleted; predicted pathogenic variants reach at most 0.05 (blood) and 0.20 (cheek) against 0.92-0.94 for others (per extract).
- Model behind it: Wilton PR, Zaidi A, Makova K, Nielsen R. 2018. *Genetics* 208: 1261-1274. [doi:10.1534/genetics.118.300711](https://doi.org/10.1534/genetics.118.300711) (abstract only).

</details>

⚠ Weaknesses and contradictions: humans; bottleneck size differs between studies (source 19 gives about 30-35).

<hr class="entry-sep" id="src-15">

### 14. Freyer et al. 2012: where the shift happens (mouse)

Freyer C, Cree LM, Mourier A et al. 2012. *Nature Genetics* 44: 1282-1285. [doi:10.1038/ng.2427](https://doi.org/10.1038/ng.2427) (Crossref-checked). Read level: full text via extract (PMC3492742).

**In short.** Mice with a deleterious tRNA mutation (533 offspring of 44 mothers): heteroplasmy differences between siblings are set before birth in the developing oocytes; selection against the mutation acts later.

⚠ Weaknesses and contradictions: an engineered, severe mutation.

<hr class="entry-sep" id="src-16">

### 14b. Further sources on heteroplasmy in wild vertebrates (abstract only)

- Tikochinski Y, Carreras C, Tikochinski G, Vilaça ST. 2020. Green turtle. *Scientific Reports* 10: 211. [doi:10.1038/s41598-019-56918-6](https://doi.org/10.1038/s41598-019-56918-6) (Crossref-checked). Quote: "We found heteroplasmy to be widespread in all individuals analysed, with consistent signal in individuals across time and tissue." and "Significant shifts in haplotype composition were found from mother to offspring" (abstract). Open access; full text not yet read.
- McLeod BA, White BN. 2010. North Atlantic right whale, control-region heteroplasmy over three generations. *J Hered* 101: 235-239. [doi:10.1093/jhered/esp098](https://doi.org/10.1093/jhered/esp098). Quote: "full segregation to the mutant variant within a single generation" (abstract).
- Guo X, Liu S, Liu Y. 2006. Triploid crucian carp with a paternal recombinant mtDNA fragment of 12,759 bp. *Genetics* 172: 1745-1749. [doi:10.1534/genetics.105.049841](https://doi.org/10.1534/genetics.105.049841).
- Stewart JB, Chinnery PF. 2015. Review. *Nat Rev Genet* 16: 530-542. [doi:10.1038/nrg3966](https://doi.org/10.1038/nrg3966). Quote: "mtDNA heteroplasmy is remarkably common." (abstract)


## C. Heteroplasmy or two animals mixed? Linked variants on single molecules

<hr class="entry-sep" id="src-17">

### 15. Weissensteiner et al. 2021 (haplocheck): contamination from the mtDNA tree

Weissensteiner H, Forer L, Fendt L et al. 2021. Contamination detection in sequencing studies using the mitochondrial phylogeny. *Genome Research* 31: 309-316. [doi:10.1101/gr.256545.119](https://doi.org/10.1101/gr.256545.119) (Crossref-checked). Read level: raw full text (PubMed Central). Also entry 22 of the tools page.

**In short.** Splits polymorphic mtDNA sites into a major and a minor haplotype and calls contamination only when the two fall on distinct branches of the human haplogroup tree. Its authors state it cannot work within one maternal line.

<details><summary>More</summary>

- Rule: at least two polymorphic variants from the common ancestor, haplogroup quality of at least 0.5 for each haplotype, and tree distance of at least 2 (Methods).
- Quote: "contamination detection based on mitochondrial genomes is not applicable in scenarios in which samples belong to the same maternal line (e.g., mother-offspring) owing to an identical haplogroup."
- mtDNA and nuclear contamination estimates agree well only where mtDNA copy number is high (R = 0.72 at 300 copies or more, 0.31 below): the mtDNA share of a mixture need not equal its nuclear share.

</details>

⚠ Weaknesses and contradictions: human only; needs a tree; a one-substitution difference falls below its rule by design.

<hr class="entry-sep" id="src-18">

### 16. Zhang et al. 2020 (VerifyBamID2): contamination from nuclear allele fractions

Zhang F, Flickinger M, Gagliano Taliun SA et al. 2020. Ancestry-agnostic estimation of DNA sample contamination from sequence reads. *Genome Research* 30: 185-194. [doi:10.1101/gr.246934.118](https://doi.org/10.1101/gr.246934.118). Read level: full text via extract (PMC7050530).

**In short.** Estimates the share of a second person's DNA from excess heterozygosity and skewed allele fractions at known nuclear variant sites; needs a reference panel of allele frequencies.

<details><summary>More</summary>

- Quote (extract): "our method leverages excess heterozygosity to estimate contamination rates". Wrong allele frequencies hide contamination; needs many variant sites with depth 2 or more.
- The principle (a mixture adds nuclear sites at allele fractions near the mixing ratio) can be applied by hand to an animal's own reads; the tool itself is human-only.

</details>

⚠ Weaknesses and contradictions: human only; no panel for wild species.

<hr class="entry-sep" id="src-19">

### 17. Forensic mtDNA: mixtures versus heteroplasmy (Holland et al. 2011; Just et al. 2015)

- Holland MM, McQuillan MR, O'Hanlon KA. 2011. Second generation sequencing allows for mtDNA mixture deconvolution and high resolution detection of heteroplasmy. *Croatian Medical Journal* 52: 299-313. [doi:10.3325/cmj.2011.52.299](https://doi.org/10.3325/cmj.2011.52.299). Read level: full text via extract (about 92 %).
- Just RS, Irwin JA, Parson W. 2015. Mitochondrial DNA heteroplasmy in the emerging field of massively parallel sequencing. *Forensic Science International: Genetics* 18: 131-139. [doi:10.1016/j.fsigen.2015.05.003](https://doi.org/10.1016/j.fsigen.2015.05.003). Read level: full text via extract (about 80 %).

**In short.** Reads can separate mixtures from heteroplasmy when the components differ at several sites. PCR makes chimeric reads, "major front, minor back". Typical true point heteroplasmy in a person is one to a few sites; a coherent set of haplogroup-diagnostic minor alleles means a mixture. Individuals of the same maternal line cannot be told apart this way.

<details><summary>More</summary>

- Holland (extract): "chimeric mtDNA sequences were being produced through jumping PCR"; the family-study position "was not able to differentiate individuals within the same lineage."
- Just (extract): "roughly 25% of individuals have at least one PHP, and no more than a handful of PHPs are observed in any one individual" (PHP = point heteroplasmy; detection floors 10-20 %).

</details>

⚠ Weaknesses and contradictions: human, older platforms (454 pyrosequencing, Sanger).

<hr class="entry-sep" id="src-20">

### 18. Lüth et al. 2026: two-haplotype mixtures phased on PacBio HiFi reads

Lüth T, Schaake S, Much C et al. 2026. Long-read sequencing enables high-accuracy mitochondrial heteroplasmy detection in Parkinson's disease. *BMC Genomics* 27. [doi:10.1186/s12864-026-13426-y](https://doi.org/10.1186/s12864-026-13426-y) (Crossref-checked). Read level: raw full text (PubMed Central).

**In short.** One full-length long-range PCR amplicon of human mtDNA read with HiFi at about 83,000x. Two real haplotypes were mixed at 5 % down to 0.1 %; each read could be assigned to one haplotype, and read proportions matched the mixtures.

<details><summary>More</summary>

- Quote: "informative variants consistently co-occurred on individual sequencing molecules, confirming reconstruction of full-length mitochondrial haplotypes".
- Limit, quoted: "as the predefined mixtures were generated after separate long-range PCR amplification, the benchmarking experiment does not assess PCR sampling effects, amplification bias, polymerase errors, or allele-specific amplification".

</details>

⚠ Weaknesses and contradictions: human; mixtures made after PCR, so PCR chimeras between haplotypes were not tested; structural (length) variants not evaluated.

<hr class="entry-sep" id="src-21">

### 19. Rebolledo-Jaramillo et al. 2014: mother-child mtDNA differences

Rebolledo-Jaramillo B, Su MS-W, Stoler N et al. 2014. Maternal age effect and severe germ-line bottleneck in the inheritance of human mitochondrial DNA. *PNAS* 111: 15474-15479. [doi:10.1073/pnas.1409328111](https://doi.org/10.1073/pnas.1409328111). Read level: full text via extract (PMC4217420).

**In short.** 39 mother-child pairs at about 20,000x: mothers carry about 1.1 heteroplasmies each; mother and child differ mainly in the frequency of existing heteroplasmies, not by new mutations; effective germline bottleneck about 30-35.

⚠ Weaknesses and contradictions: human; bottleneck size differs from source 13.


## D. PCR artefacts that make or break linkage

<hr class="entry-sep" id="src-22">

### 20. Potapov & Ong 2017: PCR errors and recombination counted by PacBio

Potapov V, Ong JL. 2017. Examining sources of error in PCR by single-molecule sequencing. *PLOS ONE* 12: e0169774. [doi:10.1371/journal.pone.0169774](https://doi.org/10.1371/journal.pone.0169774) (Crossref-checked). Read level: full text via extract. Authors from a polymerase vendor.

**In short.** On artificial templates, PCR recombination with Taq is about 1.1 x 10<sup>-4</sup> per base per doubling; after 16 cycles 23-28 % of strands carried at least one recombination. Some proofreading polymerases also make template-switch inversions.

⚠ Weaknesses and contradictions: artificial templates, a short region; source 21 finds switching rare under dilute, low-cycle conditions.

<hr class="entry-sep" id="src-23">

### 21. Kebschull & Zador 2015: template switching depends on cycles and concentration

Kebschull JM, Zador AM. 2015. Sources of PCR-induced distortions in high-throughput sequencing data sets. *Nucleic Acids Research* 43: e143. [doi:10.1093/nar/gkv717](https://doi.org/10.1093/nar/gkv717). Read level: full text via extract.

**In short.** "PCR template switching is a rare event in dilute solutions"; it rises steeply in late cycles when products are concentrated. Amplified low-input libraries with many cycles are the high-risk case.

⚠ Weaknesses and contradictions: short Illumina amplicons.

<hr class="entry-sep" id="src-24">

### 22. Mikhaylova et al. 2024: amplicon chimeras are crossovers between haplotypes

Mikhaylova V, Rzepka M, Kawamura T et al. 2024. *Scientific Reports* 14: 7988. [doi:10.1038/s41598-024-58733-0](https://doi.org/10.1038/s41598-024-58733-0). Read level: full text via extract (about 82 %). Marginal.

**In short.** "Chimeras are crossovers of maternal and paternal haplotypes", formed when an incomplete PCR product primes on the other haplotype; so linkage measured in a PCR-amplified library is a lower bound.

<hr class="entry-sep" id="src-25">

### 23. Shinde et al. 2003: Taq slippage in repeats mostly shortens them

Shinde D, Lai Y, Sun F, Arnheim N. 2003. *Nucleic Acids Research* 31: 974-980. [doi:10.1093/nar/gkg178](https://doi.org/10.1093/nar/gkg178). Read level: full text via extract.

**In short.** Slippage per repeat per cycle: 3.6 x 10<sup>-3</sup> for (CA)n, contractions 14 times more common than expansions; 1.5 x 10<sup>-2</sup> for (A)n. Stutter changes length only and gives a ladder, not a fixed association with a substitution elsewhere.

⚠ Weaknesses and contradictions: mono- and dinucleotide repeats only; no data for repeat units of tens of bp.

<hr class="entry-sep" id="src-26">

### 24. Other sources seen at abstract level

- Thomas MG, Cook CE, Miller KW, Waring MJ, Hagelberg E. 1998. Human COII-tRNA-Lys repeat: "a maternal lineage of three generations exhibiting heteroplasmy for two, three and four copies of the CCCCCTCTA motif"; PCR products depended on reaction conditions. *Phil Trans R Soc B* 353: 955-965. [doi:10.1098/rstb.1998.0260](https://doi.org/10.1098/rstb.1998.0260).
- Miraldo A et al. 2012. *Lacerta lepida*: double peaks at lineage-diagnostic sites came from "four different numts (I-IV) co-occurring with the L3 genome, together with low levels of heteroplasmy". *Mol Ecol* 21: 1005-1018. [doi:10.1111/j.1365-294X.2011.05422.x](https://doi.org/10.1111/j.1365-294X.2011.05422.x).
- Rinner BP et al. 2011. Mosquitofish (*Gambusia holbrooki*): "Persistent heteroplasmy for a hyper-mutable simple sequence repeat", a stable one-third heteroplasmy kept by expansion and contraction. *Ecotoxicology* 20: 365-376. [doi:10.1007/s10646-010-0587-8](https://doi.org/10.1007/s10646-010-0587-8).
- Broughton RE, Dowling TE. 1994. Minnow control-region 260-bp duplication with 2-3 copies and no heteroplasmy: "No standard length (single copy) genomes were found." *Genetics* 138: 179-190. [doi:10.1093/genetics/138.1.179](https://doi.org/10.1093/genetics/138.1.179).
- Minhas BF, Beck EA, Cheng C-HC, Catchen J. 2023. Icefish PacBio reads: control-region and ND6 copy-number variants within individuals. *Sci Rep* 13: 6939. [doi:10.1038/s41598-023-34237-1](https://doi.org/10.1038/s41598-023-34237-1) (full text via extract, about 70 %; per-read copy counts given; linkage to substitutions and mixtures not tested).
- Valdes et al. 2021. *Liolaemus* (iguanian lizards) control-region arrays of 33-77-bp units, copy number differs between species; heteroplasmy not addressed. *PeerJ* 9: e10677. [doi:10.7717/peerj.10677](https://doi.org/10.7717/peerj.10677) (full text via extract).
- Mundy NI, Winchell CS, Woodruff DS. 1996. Loggerhead shrike: tandem repeats and heteroplasmy in the control region. *J Hered*. [doi:10.1093/oxfordjournals.jhered.a022948](https://doi.org/10.1093/oxfordjournals.jhered.a022948) (Crossref-checked; not opened).
- Buroker NE et al. 1990. Sturgeon length heteroplasmy, illegitimate elongation model. *Genetics* 124: 157. [doi:10.1093/genetics/124.1.157](https://doi.org/10.1093/genetics/124.1.157) (Crossref-checked; not opened).


## Source requests (not opened; content not guessed)

- Densmore et al. 1985 (source 1) full text: are length forms linked to base changes on the same molecules?
- Ujvari et al. 2007 (source 9) original text: check the extract's site counts and the "no heteroplasmy" sentence.
- Ray & Densmore 2003 (source 2): sample size (19 or 29), PCR-artefact controls, tissue statement.
- Vilaça et al. 2023 (source 10): paternal share per hybrid.
- Tikochinski et al. 2020 (source 14b): heteroplasmy levels per turtle and mother-offspring shifts (open access).
- McLeod & White 2010 (source 14b): levels and positions.
- Wilkinson & Chapman 1991 and Wilkinson et al. 1997 (source 7): full texts (scans).
- Bandelt H-J et al. 2004, artificial recombination in forensic mtDNA databases, [doi:10.1007/s00414-004-0455-2](https://doi.org/10.1007/s00414-004-0455-2) (cited by source 15; not opened).
- A squamate population study giving the number of mitogenome differences between random individuals of one population; none found.
- A source on PCR or HiFi slippage in repeat units of tens of bp; none found.
- Leads seen only in search results, not opened: Okajima & Kumazawa 2010 (control-region length in Iguanidae); *Varanus salvator* control-region repeats [doi:10.3390/ani12020148](https://doi.org/10.3390/ani12020148); nQuire (ploidy from allele-fraction histograms) [doi:10.1186/s12859-018-2128-z](https://doi.org/10.1186/s12859-018-2128-z).

## Search terms used

PubMed: length heteroplasmy control region tandem repeat with lizard, snake, turtle; heteroplasmy with lizard, snake, squamate, gecko, *Cnemidophorus*, *Tomistoma*; paternal leakage with lizard, reptile, wild vertebrate; mtDNA germline bottleneck mother offspring; heteroplasmy non-synonymous coding site (no hits); heteroplasmy long-read or HiFi reptile (no hits). Europe PMC and web: haplocheck; heteroplasmy long-read haplotype linked single molecule; PCR recombination chimera template switching long-range PCR mtDNA; PacBio chimeric reads amplified libraries; forensic mtDNA mixture versus heteroplasmy; VerifyBamID; nQuire; tuatara two mitogenomes; Taq slippage stutter; iguanian lizard control-region repeats (no heteroplasmy papers found). Not searched: ContEst, Conpair, ancient-DNA contamination estimators, Google Scholar.
