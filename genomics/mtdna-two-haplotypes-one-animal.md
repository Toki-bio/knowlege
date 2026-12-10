---
title: Two mitochondrial haplotypes in one animal - length heteroplasmy, point heteroplasmy, mixtures and PCR artefacts (reptile focus)
type: literature-digest
---

> Type: literature digest. Compiled 2026-12-10 from three reading passes (control-region length heteroplasmy in reptiles; point heteroplasmy, paternal leakage and recombination; telling heteroplasmy from a mixed sample, and PCR artefacts). Full texts of 13 papers were added the same day from PDF copies (read level **full text (PDF)**; every quote was checked by a script against the text extracted from the PDF). Read level is stated per entry: **raw full text** (PubMed Central text read directly), **full text via extract** (page read through a fetch tool that returns a model-made summary; its quotes were not checked against the original), **abstract only**.
> Use when the topic is: heteroplasmy (more than one mitochondrial DNA (mtDNA) type inside one individual), length variation of tandem repeats in the mitochondrial control region (CR), two mtDNA haplotypes found in long reads (PacBio HiFi, Oxford Nanopore) of one animal, paternal leakage, telling heteroplasmy from DNA of two individuals mixed in one sample, PCR chimeras and stutter in amplified libraries.
> Related page: [Mitogenome assembly, NUMT filtering and heteroplasmy calling: tools and benchmarks](../mitogenome-assembly-numt-heteroplasmy-tools/) (tools; this page is about the biology and the evidence). NUMT = nuclear copy of mitochondrial DNA.

# Two mitochondrial haplotypes in one animal

<!-- lit-index:start -->
<nav class="lit-index" markdown="0">
<h2 id="index-of-works">Index of works (26)</h2>
<p class="lit-index-sec">A. Control-region repeats and length heteroplasmy in reptiles</p>
<ol><li value="1"><a href="#src-1">1. Densmore, Wright &amp; Brown 1985: frequent length variation and heteroplasmy in whiptail lizards</a></li><li value="2"><a href="#src-2">2. Ray &amp; Densmore 2003: heteroplasmic tandem repeats in crocodilian control regions</a></li><li value="3"><a href="#src-3">3. Kaur &amp; Ong 2011: control-region repeats in <em>Tomistoma</em></a></li><li value="4"><a href="#src-4">4. Drosopoulou et al. 2012: loggerhead turtle mitogenome</a></li><li value="5"><a href="#src-5">5. Xiaokaiti et al. 2022: sea-snake mitogenomes with Nanopore reads</a></li><li value="6"><a href="#src-6">6. Formenti et al. 2021 (VGP): long-read mitogenomes of 100 vertebrates</a></li><li value="7"><a href="#src-7">7. Wilkinson &amp; Chapman 1991: inheritance and rate of length heteroplasmy in bats</a></li><li value="8"><a href="#src-8">7b. Large mtDNA duplications in lizards (Moritz &amp; Brown 1987; Stanton et al. 1994; Zevering et al. 1991)</a></li></ol>
<p class="lit-index-sec">B. Two haplotypes in one animal: point heteroplasmy, paternal leakage, recombination</p>
<ol><li value="9"><a href="#src-9">8. Macey et al. 2021: two deeply divergent mitogenomes in one tuatara</a></li><li value="10"><a href="#src-10">9. Ujvari, Dowton &amp; Madsen 2007: mtDNA recombination in a frillneck lizard hybrid zone</a></li><li value="11"><a href="#src-11">10. Vilaça et al. 2023: paternal leakage in sea-turtle hybrids</a></li><li value="12"><a href="#src-12">11. Wolff et al. 2008: no paternal leakage in 10,082 chinook salmon offspring</a></li><li value="13"><a href="#src-13">12. Rensch et al. 2016: heteroplasmy in vertebrates from ChIP-seq reads</a></li><li value="14"><a href="#src-14">13. Zaidi et al. 2019: bottleneck and persistence of heteroplasmy in human families</a></li><li value="15"><a href="#src-15">14. Freyer et al. 2012: where the shift happens (mouse)</a></li><li value="16"><a href="#src-16">14b. Further sources on heteroplasmy in wild vertebrates</a></li></ol>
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
- **A point substitution linked to a repeat-length form on the same molecules: no reptile report found.** No reader found any animal paper that phases a control-region repeat length with a substitution elsewhere on single long reads. Cloning studies (source 3) and restriction studies (source 1) could not do this. All 13 papers read in full answer no. The nearest are across animals, not on one molecule: in *Tomistoma* the same two animals share a repeat-region deletion and a C-to-T change (source 3); two shrikes with 2 and 3 repeat copies differ by one C/T inside every copy (source 24). Absence in three searches is not proof that none exists.
- **The nearest reptile precedent is the tuatara** (source 8): one male carries two whole mitogenomes, the minor at 14.5 % of reads, but they are **10.4 % divergent**, so it is a different class from a one-substitution pair. The authors leave the origin open.
- **Paternal leakage is a poor fit for a one-substitution pair**: reported reptile cases are hybrids or hybrid zones where the two types differ at many sites (sources 9, 10); in a wild fish no leakage was seen in 10,082 offspring (source 11). In *Lacerta lepida* the two proven heteroplasmic lizards carry haplotypes 9 and 11 steps apart, called leakage plus recombination; most double peaks there were NUMTs (source 24).
- **A one-site heteroplasmy in a wild animal** is described in a right-whale matriline: one control-region site, the new base homoplasmic in some calves within 1-2 generations (source 14b).
- **Point heteroplasmy itself is common** (in about a quarter to a half of individuals, at detection floors of 10-15 %; sources 12, 18) and shifts strongly between mother and offspring through a germline bottleneck of roughly 7-35 units (sources 13, 14, 19); a variant at 50 % persists for about 7 generations in humans (source 13). Coding heteroplasmies are mostly synonymous or conservative (source 12).
- **Telling heteroplasmy from a two-animal mixture**: mtDNA-only tools need a haplogroup tree and at least two diagnostic sites, and their authors say they cannot separate animals of the same maternal line (sources 15, 17). Nuclear allele-fraction methods are the principle to use (source 16), but published tools are human-only. Two unrelated conspecifics usually differ at many mitogenome sites (tuatara populations: 1.0 %, source 8), so a one-site difference points to one maternal lineage.
- **PCR can break or fake linkage**: recombination between templates during PCR (sources 20, 21, 22) and "major front, minor back" chimeras in mtDNA mixtures (source 17); polymerase stutter mostly shortens repeats (source 23). An unamplified library of the same animal is the cleaner test of linkage.


## A. Control-region repeats and length heteroplasmy in reptiles

<hr class="entry-sep" id="src-1">

### 1. Densmore, Wright & Brown 1985: frequent length variation and heteroplasmy in whiptail lizards

Densmore LD, Wright JW, Brown WM. 1985. Length variation and heteroplasmy are frequent in mitochondrial DNA from parthenogenetic and bisexual lizards (genus *Cnemidophorus*). *Genetics* 110: 689-707. [doi:10.1093/genetics/110.4.689](https://doi.org/10.1093/genetics/110.4.689) (Crossref-checked). Read level: full text (PDF scan, OCR text; figures and tables partly garbled).

**In short.** CsCl-purified mtDNA of 92 lizards (72 parthenogenetic *C. tesselatus*, 20 *C. tigris marmoratus*), end-labelled restriction fragments, no PCR. Almost no cleavage-site differences, but two length-variable regions: one next to the D-loop varying by up to about 370 bp (partly copy number of a 64-bp repeat) and one varying by exactly 35 bp. 21 of 92 animals were heteroplasmic in all four enzyme digests; more than 40 of 92 in *Msp*I digests.

<details><summary>More</summary>

- Methods: mtDNA from tissue purified on propidium iodide-CsCl gradients, so the bands come from mitochondrial molecules, not nuclear copies or PCR products. Heteroplasmy was seen as "two or more adjacent bands, each of lowered intensity relative to bands that contained single fragments" (Heteroplasmy section).
- Counts: "Twenty-one of the samples were heteroplasmic in all digests ... Only the CV fragment was heteroplasmic in 15 of these, only the DV fragment in four and both were heteroplasmic in two." (CV = continuously variable region next to the D-loop; DV = the 35-bp region, 76-97 map units). The ratio of the length forms in one animal was the same with every enzyme.
- Link to substitutions: the 35-bp variant: "No other differences were noted that correlated with either the 810- or 845-bp fragments." The abstract's "base substitutions or small additions/deletions" is an inference: the 64-bp copy number explains only part of the CV size range (correlation with relative CV size: Pearson 0.63, Spearman 0.72, 23 samples), so "an additional component or components of variation must also be present". No substitution was observed on a length form.
- The only cleavage-site polymorphisms: an extra *Mbo*I site inside the CV fragment (all *C. tesselatus* F and six *marmoratus*) and one *Eco*RV site in some *marmoratus*. Whether the extra *Mbo*I site was ever heteroplasmic is not stated.
- Heteroplasmic in all digests: about 20 % of diploids and *marmoratus*, 57 % of triploids (Table 3). The authors favour a high rate of length mutation, by slipped mispairing, over an inherited heteroplasmic set.

</details>

⚠ Weaknesses and contradictions: restriction fragments of bulk DNA cannot show which variants share a molecule, and with only two cleavage-site polymorphisms there was little to link; heteroplasmy rests on band intensity; tissue type per animal is not given; no pedigrees. The *Msp*I digests give a different size range and more heteroplasmy than the other enzymes, explained only in part. It is the earliest reptile report and a solid one (no PCR), but it does not answer whether a length form travels with a substitution.

<hr class="entry-sep" id="src-2">

### 2. Ray & Densmore 2003: heteroplasmic tandem repeats in crocodilian control regions

Ray DA, Densmore LD. 2003. Repetitive sequences in the crocodilian mitochondrial control region: poly-A sequences and heteroplasmic tandem repeats. *Molecular Biology and Evolution* 20: 1006-1013. [doi:10.1093/molbev/msg117](https://doi.org/10.1093/molbev/msg117) (Crossref-checked). Read level: full text (PDF).

**In short.** Control-region PCR products of 11 crocodilian species were cloned. In *Crocodylus moreletii* nine size classes were seen, and three animals carried more than one length class. Slipped-strand mispairing is the favoured mechanism.

<details><summary>More</summary>

- Quote: "Nine size classes ranging in size from 536 bp to 678 bp were observed among the 29 *Crocodylus moreletii* sampled (table 2). Three heteroplasmic individuals were identified" (Results, p. 1010). The three carry 592/645, 593/645 and 536/678 bp.
- Method: control-region PCR from blood, cloning, at least 10 colonies screened per animal, at least two colonies of each size sequenced. NUMT control: "Cesium chloride gradient preparations of mtDNA ... from selected animals were also used to ensure that we were not amplifying nuclear translocations of the D-loop. We obtained the same sequences in either case." (p. 1007).
- Within one heteroplasmic animal the two clones differ by small poly-A deletions and the loss of one whole 49-bp repeat (p. 1012). Mechanism: slipped-strand mispairing; "Depending on which strand slips and is mispaired, arrays can be increased or decreased in size." (p. 1011). The authors reject the illegitimate-elongation model of Buroker et al. 1990 ([doi:10.1093/genetics/124.1.157](https://doi.org/10.1093/genetics/124.1.157)) for these repeats.
- Only the repeat amplicon was sequenced, so a link between length class and a substitution elsewhere could not be tested.

</details>

⚠ Weaknesses and contradictions: Methods say 19 animals, Results and Table 2 say 29 (32 haplotypes), not reconciled; only about two clones per size; no control for PCR-made recombinants or slippage; which animals had the CsCl control is not stated.

<hr class="entry-sep" id="src-3">

### 3. Kaur & Ong 2011: control-region repeats in *Tomistoma*

Kaur T, Ong AHK. 2011. Heteroplasmy, length, and sequence characterization of the mitochondrial control region in *Tomistoma schlegelii*. *Biochemical Genetics* 49: 562-575. [doi:10.1007/s10528-011-9431-y](https://doi.org/10.1007/s10528-011-9431-y) (PubMed record). Read level: full text (PDF; supplement not seen).

**In short.** Animals differ by about 50-100 bp in a variable-number tandem repeat (104-bp unit), sized on agarose gels. One animal had two bands (2.8 and 3.1 kb); both were sequenced and showed no base substitution between them. A family of 8 animals shared one band size and a duplicated motif.

<details><summary>More</summary>

- Quote: "Only one individual was heteroplasmic, with bands longer (2.8 and 3.1 kb) than the homoplasmic bands." (Results, p. 565).
- Quote: "The two heteroplasmic bands were identical in their sequence pattern, with no base substitution between the two bands." (Discussion, p. 569). Forward and reverse reads did not overlap through the repeat core, so the length difference was inferred, not read across.
- Across animals: the heteroplasmic animal and one homoplasmic animal (TK006) share a C-to-T change in motif R3 and a 10-nt shortening of the L5 chain (p. 569). This is the nearest case on this page of a length change and a substitution travelling together, but between two animals, not on single molecules.
- Family: one female, two males in the same pond and hatchlings of two nests all carry about 2.6 kb and a duplication "inherited in all her hatchlings from two consecutive nests" (p. 567). All family members were homoplasmic.

</details>

⚠ Weaknesses and contradictions: Methods say 29 animals, Results 30; heteroplasmy is one gel observation in one animal; maternity is inferred from the pond, without a parentage test; no NUMT, contamination or second-extraction control.

<hr class="entry-sep" id="src-4">

### 4. Drosopoulou et al. 2012: loggerhead turtle mitogenome

Drosopoulou E et al. 2012. *Mitochondrial DNA* 23: 1-12. [doi:10.3109/19401736.2011.637109](https://doi.org/10.3109/19401736.2011.637109). Read level: full text (PDF).

**In short.** A TATAT microsatellite at the 3' end of the control region varied from about 320 to 640 bp in 34 nesting females; 7 of 34 (20.6 %) showed more than one size, read as heteroplasmy.

<details><summary>More</summary>

- Quote: "heteroplasmy, deduced on the basis of the microsatellite size differences, was observed in a considerable number of cases (7/34, i.e. 20.6%; data not shown)." (p. 9).
- Quote: "a significantly lower percentage of observed heteroplasmy (7%) was identified in the latter study" (p. 9), referring to Laurent et al. 1998.
- Method: 30 cycles of Taq PCR, 1.5 % agarose gel; no sequencing, cloning or replicate of the heteroplasmic bands.

</details>

⚠ Weaknesses and contradictions: gel bands of a short-motif repeat, where PCR stutter is expected; "data not shown"; 20.6 % here against 7 % in Laurent et al. 1998, not explained.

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

Wilkinson GS, Chapman AM. 1991. Length and sequence variation in evening bat D-loop mtDNA. *Genetics* 128: 607-617. [doi:10.1093/genetics/128.3.607](https://doi.org/10.1093/genetics/128.3.607). Read level: full text (PDF scan, OCR text; tables partly garbled). Mammal; included as the key inheritance and rate reference.

**In short.** 28 % of 195 evening bats (*Nycticeius humeralis*) carry two or three lengths of an 81-bp D-loop repeat (5-8 copies). Southern blots of genomic DNA show the same bands as PCR. In 109 mother-pup pairs the pup's mix closely matched the mother's (slope 0.986, r<sup>2</sup> = 0.98) with one exception, which gives about one length mutation per 109 transmissions.

<details><summary>More</summary>

- Quote: "Southern blots using PCR products as probes on HaeIII genomic digests confirm the presence of heteroplasmy." (abstract). HaeIII cuts outside the repeat array, so the bands are not PCR products; the 64 bp of single-copy sequence next to the array matched mammalian mtDNA genes.
- Mother-pup data: PCR band densities of 58 captive mothers and their young; repeatability within families R = 0.989; only shares above 0.05 were scored.
- The one new mutation: a heteroplasmic pup of a homoplasmic mother. "Because each maternal repeat had a characteristic pattern of base substitutions", the authors could show that repeat 3 was duplicated and repeat 4 deleted. In five other families "both pup sequences were identical to the maternal sequence".
- Rate: "the effective rate at which such mutations can be scored in each zygote by PCR is 1/109 = 0.0092", a lower bound because a duplication plus a deletion leaves the length unchanged.
- Sequence variation outside the repeats is very low (Jukes-Cantor distance 0.0044 between bats, mostly a 6-8 A run), against 0.0143 inside the repeats. Only the six-repeat product of heteroplasmic bats was sequenced, so length classes were not compared for substitutions elsewhere.

</details>

- Follow-up, read in full (PDF): Wilkinson GS, Mayer F, Kerth G, Petri B. 1997. Evolution of repeated sequence arrays in the D-loop region of bat mitochondrial DNA. *Genetics* 146: 1035-1048. [doi:10.1093/genetics/146.3.1035](https://doi.org/10.1093/genetics/146.3.1035) (Crossref-checked). 78-85-bp repeats in 18 vespertilionine species; "Heteroplasmy ranged from 15% to 63%." (abstract), by species. Repeat number was read from PCR product size on gels, and "we assumed that heteroplasmic individuals contained equal amounts of each repeat array" (p. 1037). No mother-offspring data and no test of linkage to other variants; the mutation rate is cited from the 1991 paper.

</details>

⚠ Weaknesses and contradictions: mammal; band densities on ethidium gels; fathers not sampled. The two length forms in the mutant pup carry the same base substitutions, so length changed without a linked substitution. The 1997 paper scores heteroplasmy from gel bands and does not exclude PCR slippage on the arrays (compare source 24, Thomas et al. 1998).

<hr class="entry-sep" id="src-8">

### 7b. Large mtDNA duplications in lizards (Moritz & Brown 1987; Stanton et al. 1994; Zevering et al. 1991)

- Moritz C, Brown WM. 1987. *PNAS* 84: 7183-7187. [doi:10.1073/pnas.84.20.7183](https://doi.org/10.1073/pnas.84.20.7183). Full text (PDF). 306 whiptail lizards: 43 carry mtDNA enlarged by 10 distinct tandem duplications of 0.8-8.0 kb. Duplicated and standard genomes in one animal were seen once: "the presence of L and S genomes (heteroplasmy), which appears to be rare (1/43 *Cnemidophorus*)" (p. 7187). In that *C. opatae* the long genomes were of two types differing by "the loss of 400 bp from one of the two sets of tandem repeats" (Fig. 2 legend). Small length differences in standard genomes were frequent, from copy number of a 64-bp control-region repeat (p. 7183).
- Moritz C, Brown WM. 1986. Tandem duplication of D-loop and ribosomal RNA sequences in lizard mitochondrial DNA. *Science* 233: 1425-1427. [doi:10.1126/science.3018925](https://doi.org/10.1126/science.3018925) (Crossref-checked). Full text (PDF). A 4.8-kb duplication including the D-loop in *C. exsanguis*; no animal with two genome types is reported.
- Stanton DJ, Daehler LL, Moritz CC, Brown WM. 1994. *Genetics* 137: 233-241. [doi:10.1093/genetics/137.1.233](https://doi.org/10.1093/genetics/137.1.233). Abstract only: duplication end points lie "within or immediately adjacent to sequences in tRNA, rRNA or protein genes".
- Zevering CE, Moritz C, Heideman A, Sturm RA. 1991. *J Mol Evol* 33: 431-441. [doi:10.1007/BF02103135](https://doi.org/10.1007/BF02103135). Full text (PDF). All 77 *Heteronotia binoei* geckos carry a 5-kb duplication. Length heteroplasmy of a fragment holding the control-region repeats: "a high frequency (27/77) of heteroplasmy" with up to three size classes in one animal (p. 433). Two deletions inside the duplication (470 bp; 1.0-1.4 kb) were always heteroplasmic, the larger "never present in more than about 50% of the mtDNA from any individual" (p. 438). Deletion-carrying animals cluster with restriction-site lineages, but restriction mapping of bulk DNA cannot show a deletion and a site change on one molecule.

**In short.** Kilobase-scale duplications that include genes are common and short-lived in lizard mtDNA, especially in parthenogens; length heteroplasmy of control-region repeats is frequent in *Heteronotia* (27 of 77) and minor length variation is frequent in *Cnemidophorus*.

⚠ Weaknesses and contradictions: restriction fragments of bulk DNA, band intensity only; Zevering uses changing denominators (77, 63, 25 animals) without explanation; heteroplasmy for duplications is rare in *Cnemidophorus* (1/43) but deletion heteroplasmy is common in *Heteronotia*.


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

Ujvari B, Dowton M, Madsen T. 2007. Mitochondrial DNA recombination in a free-ranging Australian lizard. *Biology Letters* 3: 189-192. [doi:10.1098/rsbl.2006.0587](https://doi.org/10.1098/rsbl.2006.0587) (Crossref-checked). Read level: full text (PDF).

**In short.** Two mtDNA haplotype groups of *Chlamydosaurus kingii* meet in a hybrid zone; one of 74 lizards carries a recombinant pattern, explained by paternal leakage. No heteroplasmy was detected in any animal.

<details><summary>More</summary>

- Abstract (PubMed): paternal leakage in hybrid zones gives "transient heteroplasmy, resulting in an increased possibility of recombination".
- Table 1 lists all variable sites in the two fragments sequenced in 74 lizards, ND2 (7 sites) and ND4 (13 sites). The recombinant lizard "exhibited identical nucleotides with the Fogg Dam lizard at 11 out of 13 sites" in ND4 and was identical to the other group in ND2; breakpoint "between 3827 and 5131 bp" (p. 190).
- Quote: "we did not detect any heteroplasmy among the 74 lizards analysed" (p. 190). Heteroplasmy was looked for only as overlapping peaks in direct Sanger sequencing.
- Artefact check: the recombinant region was sequenced three times with different primers; if it were a mixture, overlapping peaks would be expected "at all other sites (76 bp) at which the Scotts Creek lizard exhibited differences", and none were seen (p. 190).

</details>

⚠ Weaknesses and contradictions: recombination rests on one animal and three complete mitogenomes; the paternal leakage that would make it possible was not observed; Sanger cannot see low-level mixtures. The two groups differ at many sites, unlike a one-substitution pair. Table 1 columns are scrambled in the PDF text extraction, so per-site positions were not checked.

<hr class="entry-sep" id="src-11">

### 10. Vilaça et al. 2023: paternal leakage in sea-turtle hybrids

Vilaça ST, Maroso F, Lara P, de Thoisy B, Chevallier D, Arantes LS, Santos FR, Bertorelle G, Mazzoni CJ. 2023. Evidence of backcross inviability and mitochondrial DNA paternal leakage in sea turtle hybrids. *Molecular Ecology* 32: 628-643. [doi:10.1111/mec.16773](https://doi.org/10.1111/mec.16773) (Crossref-checked). Read level: full text (PDF; supplement Table S1 not seen).

**In short.** Loggerhead (mother) x hawksbill (father) F1 hybrids in Brazil; the two mitogenomes are about 7 % divergent. A species-specific long PCR (2,420 bp, 16S to ND2) found both mtDNAs in 10 of 12 hybrids and in none of 98 pure animals. Amplicon deep sequencing (ND3-ND5, 40 animals, 27 repeated from independent PCRs) put the paternal share at 0.01 to 0.77.

<details><summary>More</summary>

- Quote: "In hybrids with heteroplasmy, the coverage for the hawksbill mitochondria varied from 3 to 490× and the abundance of the second mitochondria varied from 0.01 to 0.77 (Table S1)." (Results 3.5). The maternal (loggerhead) type was always the more abundant.
- Detection: the PCR found a second species at 1:99 in planted mixtures and down to a 1:10,000 dilution; calling rule for sequencing: even coverage over the fragment and mean coverage of at least 3 for both species.
- NUMT check: the hawksbill mitogenome was aligned to a draft loggerhead genome (none found); no frameshifts or stop codons; the "leaked" sequences were identical to hawksbill mtDNA from the same population. Within each species' mtDNA "We also did not observe any polymorphisms in the sequenced region that would indicate heteroplasmy" (Results 3.5).
- One F1 showed no paternal mtDNA; a backcross hatchling had none, although its F1 mother had 0.01. The authors link the low or absent paternal mtDNA to the lack of adult backcrosses (hybrid breakdown), as a hypothesis.

</details>

⚠ Weaknesses and contradictions: the NUMT check looked in the wrong genome. A hawksbill-derived NUMT would sit in the hawksbill nuclear genome, which every F1 inherits from its father, and in pure hawksbills it would map to their own mtDNA unseen; the mega-NUMT case they cite (Wei et al. 2020) is exactly this trap. It cannot explain the high shares (0.77) but could explain the lowest (0.01). Both assays are PCR amplicons, so a one-sided PCR bias changes the shares. Divergent species, many differing sites: not a model for a one-substitution pair within a species.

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

### 14b. Further sources on heteroplasmy in wild vertebrates

- Tikochinski Y, Carreras C, Tikochinski G, Vilaça ST. 2020. Green turtle. *Scientific Reports* 10: 211. [doi:10.1038/s41598-019-56918-6](https://doi.org/10.1038/s41598-019-56918-6) (Crossref-checked). Raw full text (PubMed Central). Amplicon of a control-region short tandem repeat (50-70 bp) plus 127 bp of flank, Illumina, 82 samples. Every turtle was heteroplasmic for the repeat, minor haplotypes at 10-40 % of reads, while "the region flanking the mtSTR had the same major haplotype and no minor haplotypes above the 1% threshold" (Results). Siblings differed more than repeat samples of one animal taken up to 14 years apart. Relevant contrast: here length heteroplasmy is common but carries no flanking substitution.
- McLeod BA, White BN. 2010. North Atlantic right whale. *J Hered* 101: 235-239. [doi:10.1093/jhered/esp098](https://doi.org/10.1093/jhered/esp098). Full text (PDF). "A single base-pair mitochondrial control region heteroplasmy (nucleotides A and G) was identified at position 158" in 6 whales (p. 236), 5 of them in one matriline followed over 3 generations; the new base became homoplasmic in some calves within 1-2 generations. Paternal leakage was judged unlikely: the variant is absent from the known fathers and from a database of about 80 % of all animals (p. 237). Levels were not quantified (Sanger peaks, confirmed by reverse reads, other samples and 6 clones). The nearest published wild-animal case of two mt types differing at one site; it has no length difference.
- Guo X, Liu S, Liu Y. 2006. Triploid crucian carp with a paternal recombinant mtDNA fragment of 12,759 bp. *Genetics* 172: 1745-1749. [doi:10.1534/genetics.105.049841](https://doi.org/10.1534/genetics.105.049841).
- Stewart JB, Chinnery PF. 2015. Review. *Nat Rev Genet* 16: 530-542. [doi:10.1038/nrg3966](https://doi.org/10.1038/nrg3966). Full text (PDF). Human and mouse: "mtDNA heteroplasmy has been found in almost every healthy individual who has been studied, albeit at a very low level" (p. 533); a new variant can become homoplasmic within two or three generations (cows, p. 536); negative selection against harmful variants in transmission (p. 537). It does not discuss length heteroplasmy, paternal leakage or reptiles. One cited support for selection in humans (Greaves et al. 2012) appears by its title to be about somatic mutations, a possible mismatch.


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

- Thomas MG, Cook CE, Miller KW, Waring MJ, Hagelberg E. 1998. *Phil Trans R Soc B* 353: 955-965. [doi:10.1098/rstb.1998.0260](https://doi.org/10.1098/rstb.1998.0260). Full text (PDF). One woman and three maternal relatives carry 2, 3 and 4 copies of the 9-bp CCCCCTCTA motif. Control: cloned plasmids with 2 and 3 copies gave single PCR products, the 4-copy plasmid gave several sizes, but less than genomic DNA, so the authors conclude real heteroplasmy "at least in part" (p. 962). The share of 4-copy molecules rose from mother to daughter (band densities). Shows that PCR alone can create length ladders from a longer array.
- Miraldo A, Hewitt GM, Dear PH, Paulo OS, Emerson BC. 2012. *Lacerta lepida*. *Mol Ecol* 21: 1005-1018. [doi:10.1111/j.1365-294X.2011.05422.x](https://doi.org/10.1111/j.1365-294X.2011.05422.x). Full text (PDF; smPCR supplement not seen). 33 of 85 lizards showed double peaks in cytochrome b; a longer amplicon and single-molecule PCR (smPCR) showed most were four NUMTs. Two lizards were truly heteroplasmic, each with one minor smPCR molecule; their haplotypes differ by "11 mutational steps between haplotypes present in C8 and nine in C9" (p. 1016), read as paternal leakage, in C9 followed by recombination. A method model for telling NUMTs from heteroplasmy; the pairs are far from a one-site difference.
- Bentzen P, Leggett WC, Brown GG. 1988. Length and restriction site heteroplasmy in the mitochondrial DNA of American shad (*Alosa sapidissima*). *Genetics* 118: 509-518. [doi:10.1093/genetics/118.3.509](https://doi.org/10.1093/genetics/118.3.509) (Crossref-checked). Full text (PDF scan, OCR text). Restriction digests of mtDNA isolated from ovaries (oocytes) of 244 fish, no PCR. Two kinds of heteroplasmy, but in different fish: 30 carried both a 2-copy and a 3-copy form of a 1.5-kb D-loop repeat (no fish was homoplasmic for the 3-copy form), and 10 carried mtDNA with and without one *Sal*I site; incomplete digestion was excluded by 50-unit, 16-hour digests and the site difference was confirmed in clones. Each heteroplasmic fish is given a single *Sal*I/*Kpn*I genotype, and in 3-copy fish of the *Kpn*-B type the variant sites were absent "in all three copies of the tandem repeat": the two length forms in one fish carry the same restriction sites, so no length form is linked to a site difference. The authors infer at least three independent origins of the length form and two of the site heteroplasmy, assuming maternal inheritance.
- Rinner BP et al. 2011. Mosquitofish (*Gambusia holbrooki*): "Persistent heteroplasmy for a hyper-mutable simple sequence repeat", a stable one-third heteroplasmy kept by expansion and contraction. *Ecotoxicology* 20: 365-376. [doi:10.1007/s10646-010-0587-8](https://doi.org/10.1007/s10646-010-0587-8).
- Broughton RE, Dowling TE. 1994. Minnow control-region 260-bp duplication with 2-3 copies and no heteroplasmy: "No standard length (single copy) genomes were found." *Genetics* 138: 179-190. [doi:10.1093/genetics/138.1.179](https://doi.org/10.1093/genetics/138.1.179).
- Minhas BF, Beck EA, Cheng C-HC, Catchen J. 2023. Icefish PacBio reads: control-region and ND6 copy-number variants within individuals. *Sci Rep* 13: 6939. [doi:10.1038/s41598-023-34237-1](https://doi.org/10.1038/s41598-023-34237-1) (full text via extract, about 70 %; per-read copy counts given; linkage to substitutions and mixtures not tested).
- Valdes et al. 2021. *Liolaemus* (iguanian lizards) control-region arrays of 33-77-bp units, copy number differs between species; heteroplasmy not addressed. *PeerJ* 9: e10677. [doi:10.7717/peerj.10677](https://doi.org/10.7717/peerj.10677) (full text via extract).
- Mundy NI, Winchell CS, Woodruff DS. 1996. Loggerhead shrike. *J Hered* 87: 21-26. [doi:10.1093/oxfordjournals.jhered.a022948](https://doi.org/10.1093/oxfordjournals.jhered.a022948) (Crossref-checked). Full text (PDF). A 128-bp control-region repeat present as 2 or 3 copies; 3 of 44 birds had both band sizes (2/12 and 1/16 in two mainland populations), repeatable across PCR conditions; the molecules of a heteroplasmic bird were not sequenced. Two sequenced birds (2 vs 3 copies, different sites) are "identical except for a single transition and a central portion containing tandem repeats" (p. 22), and the transition sits inside every repeat copy, so it moves with the array, not as a separate site.
- Buroker NE et al. 1990. Sturgeon length heteroplasmy, illegitimate elongation model. *Genetics* 124: 157. [doi:10.1093/genetics/124.1.157](https://doi.org/10.1093/genetics/124.1.157) (Crossref-checked; not opened).


## Could the older reports be NUMTs or artefacts?

Judged from each paper's own methods (full texts above; Densmore 1985 not read). NUMT: a nuclear copy is inherited from both parents and stays at a fixed share, so it cannot make an offspring homoplasmic for the other base, and it is removed by purifying mtDNA. PCR artefacts (stutter, slippage, template switching) need a PCR.

| Report | Template | NUMT excluded by | PCR artefact excluded by | Verdict |
|---|---|---|---|---|
| *Cnemidophorus* (Densmore 1985; Moritz & Brown 1987), *Heteronotia* (Zevering 1991) | purified mtDNA (CsCl ultracentrifugation in Zevering; purification cited in Moritz), restriction digests, no PCR | purification; bands at mtDNA intensity | no PCR | solid for length/duplication heteroplasmy; partial digests are the remaining doubt |
| Right whale (McLeod 2010) | PCR, Sanger, clones | segregation: calves of a heteroplasmic mother became homoplasmic for either base | reverse reads, second samples, 6 clones, blanks | solid |
| Crocodile (Ray & Densmore 2003) | PCR, clones | CsCl mtDNA for "selected animals" | none (2 clones per size) | probably real; recombinant clones not excluded |
| Shrike (Mundy 1996) | PCR from alkaline-lysis mtDNA and feathers | mtDNA-enriched template | pattern repeatable across PCR conditions; ratios differ between birds | probably real |
| Human 9-bp repeat (Thomas 1998) | PCR | not addressed | plasmid controls: PCR itself makes extra lengths from the 4-copy array, but less than seen | partly artefact, by the authors' own test |
| Green turtle (Tikochinski 2020) | PCR amplicon, Illumina, triplicates | not addressed | synthetic repeat control read correctly in 97.2 % of reads; minor forms at 10-40 % | real at that level; stutter explains only a few % |
| Evening bat (Wilkinson & Chapman 1991) | PCR plus Southern blot of genomic DNA | maternal transmission in 109 pairs (a NUMT would come from both parents; fathers not sampled) | Southern blot shows the same bands without PCR | solid |
| Bats (Wilkinson 1997), loggerhead (Drosopoulou 2012), *Tomistoma* (Kaur 2011) | PCR, gel band sizes | not addressed | not tested (Drosopoulou: short TATAT motif, "data not shown") | weak alone; for bats the 1991 paper above makes the phenomenon solid |
| *Lacerta lepida* (Miraldo 2012) | PCR, clones, long amplicon, single-molecule PCR | long amplicon + smPCR: most double peaks WERE NUMTs | Taq-error filter; clone recombinants removed | the cautionary case; the 2 true heteroplasmies are well tested |
| Sea-turtle F1 hybrids (Vilaça 2023) | long species-specific PCR; amplicon Illumina | NUMT searched in the maternal species' genome only | blanks, species controls, planted mixtures, 27 repeat PCRs | high shares real; the lowest (0.01) not safe from a paternal-genome NUMT |
| Tuatara (Macey 2021) | WGS short and long reads, no PCR | no read joins the minor genome to nuclear DNA | no PCR | real two genomes; one-animal or mixture origin not tested |

**In short.** Length heteroplasmy in reptiles is real: the restriction studies on purified mtDNA cannot be NUMTs or PCR products. Many PCR-gel reports (turtle, bats, *Tomistoma*) could be partly stutter or NUMT. None of these errors would make a fixed link between a length form and a substitution elsewhere; NUMTs would, which is why the read-share and error tests matter.

## Source requests (not opened; content not guessed)

- Restriction-site heteroplasmy in anchovy from biparental inheritance (Mol Biol Evol 1993), [doi:10.1093/oxfordjournals.molbev.a040016](https://doi.org/10.1093/oxfordjournals.molbev.a040016) (Crossref-checked; found by search; not opened).
- Moritz C, Dowling TE, Brown WM. 1987. Evolution of animal mitochondrial DNA: relevance for population biology and systematics. *Annu Rev Ecol Syst* 18: 269-292. [doi:10.1146/annurev.ecolsys.18.1.269](https://doi.org/10.1146/annurev.ecolsys.18.1.269) (Crossref-checked; not opened): review of length variation and heteroplasmy, cited by sources 7b.
- Ray & Densmore 2002 (*J Exp Zool* 294: 334-345), first report of the crocodilian heteroplasmic repeats; Laurent et al. 1998 (turtle microsatellite, 7 % heteroplasmy); Casane et al. 1994 (rabbit repeat heteroplasmy, mother-offspring); Petri, von Haeseler & Pääbo 1996 (sequence heteroplasmy in bats); Kvist et al. 2003 (paternal leakage, great tit): cited by the full texts above, not opened.
- Bandelt H-J et al. 2004, artificial recombination in forensic mtDNA databases, [doi:10.1007/s00414-004-0455-2](https://doi.org/10.1007/s00414-004-0455-2) (cited by source 15; not opened).
- A squamate population study giving the number of mitogenome differences between random individuals of one population; none found.
- A source on PCR or HiFi slippage in repeat units of tens of bp; none found.
- Leads seen only in search results, not opened: Okajima & Kumazawa 2010 (control-region length in Iguanidae); *Varanus salvator* control-region repeats [doi:10.3390/ani12020148](https://doi.org/10.3390/ani12020148); nQuire (ploidy from allele-fraction histograms) [doi:10.1186/s12859-018-2128-z](https://doi.org/10.1186/s12859-018-2128-z).

## Search terms used

PubMed: length heteroplasmy control region tandem repeat with lizard, snake, turtle; heteroplasmy with lizard, snake, squamate, gecko, *Cnemidophorus*, *Tomistoma*; paternal leakage with lizard, reptile, wild vertebrate; mtDNA germline bottleneck mother offspring; heteroplasmy non-synonymous coding site (no hits); heteroplasmy long-read or HiFi reptile (no hits). Europe PMC and web: haplocheck; heteroplasmy long-read haplotype linked single molecule; PCR recombination chimera template switching long-range PCR mtDNA; PacBio chimeric reads amplified libraries; forensic mtDNA mixture versus heteroplasmy; VerifyBamID; nQuire; tuatara two mitogenomes; Taq slippage stutter; iguanian lizard control-region repeats (no heteroplasmy papers found). Not searched: ContEst, Conpair, ancient-DNA contamination estimators, Google Scholar.
