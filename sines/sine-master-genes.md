---
title: SINE master genes, subfamily succession and decay of copies
type: reference
---

> Type: reference

# SINE master genes, subfamily succession and decay of copies: published sources

What the literature says about where SINE copies come from (one master gene, a series of masters, or many source
copies), how subfamilies follow one another, how copies decay after insertion (substitution rates, CpG, poly(A)
tails, truncation), and how a source sequence can be recovered from decayed copies. Written for the SINE
master-copy model (private repository Toki-bio/sine-master-model, `MODEL.md`). Compiled 2026-12-04.

**Abbreviations.** SINE = short interspersed element; LINE = long interspersed element; L1 = LINE-1; ID =
identifier SINE of rodents; BC1 = brain cytoplasmic RNA 1 gene; MIR = mammalian-wide interspersed repeat; SVA =
SINE-VNTR-Alu element; LAVA = L1-Alu-VNTR-Alu element of gibbons; VNTR = variable number tandem repeat; CpG =
cytosine followed by guanine; Myr = million years; Mya = million years ago; Ts/Tv = transitions/transversions;
PCR = polymerase chain reaction; ML = maximum likelihood; PMC = PubMed Central.

**How each entry was made.** Each source was read in full by a reader agent (the owner's PDFs, or full text from
Europe PMC); the two human and mouse genome papers only in their repeat and substitution-rate sections. Every
quote was matched word for word against the text extracted from the same file (`check_quotes.py`: only
whitespace, line breaks and line-end hyphens may differ); quotes from the one scanned paper without a text layer
(Arcot et al. 1995) were transcribed from the page images and are marked so. Page numbers are journal pages unless
stated. "⚠ Weaknesses and contradictions" lists limits that matter to a reader and conflicts with other sources on
this page; entries say "none found" when there are none. Sources: 38.

<!-- lit-index:start -->
<nav class="lit-index" markdown="0">
<h2 id="index-of-works">Index of works (40)</h2>
<p class="lit-index-sec">1. Master genes versus many sources</p>
<ol><li value="1"><a href="#src-1">Shen et al. 1991 - Evolution of the master Alu gene(s)</a></li><li value="2"><a href="#src-2">Deininger et al. 1992 - Master genes in mammalian repetitive DNA amplification</a></li><li value="3"><a href="#src-3">Kim et al. 1994 - Rodent BC1 RNA gene as a master gene for ID element amplification</a></li><li value="4"><a href="#src-4">Kim &amp; Deininger 1996 - Recent amplification of rat ID sequences</a></li><li value="5"><a href="#src-5">Kass et al. 1996 - Sporadic amplification of ID elements in rodents</a></li><li value="6"><a href="#src-6">Price et al. 2004 - Whole-genome analysis of Alu repeat elements reveals complex evolutionary history</a></li><li value="7"><a href="#src-7">Han et al. 2005 - Under the genomic radar: The Stealth model of Alu amplification</a></li><li value="8"><a href="#src-8">Bennett et al. 2008 - Active Alu retrotransposons in the human genome</a></li><li value="9"><a href="#src-9">Deininger 2011 - Alu elements: know the SINEs</a></li><li value="10"><a href="#src-10">Cordaux &amp; Batzer 2009 - The impact of retrotransposons on human genome evolution</a></li><li value="11"><a href="#src-11">Batzer &amp; Deininger 2002 - Alu repeats and human genomic diversity</a></li><li value="12"><a href="#src-12">Levy et al. 2017 - Integrating networks and comparative genomics reveals retroelement proliferation dynamics in hominid genomes</a></li><li value="13"><a href="#src-13">Smit &amp; Riggs 1995 - MIRs are classic, tRNA-derived SINEs that amplified before the mammalian radiation</a></li></ol>
<p class="lit-index-sec">2. Subfamily succession, gene conversion and dating</p>
<ol><li value="14"><a href="#src-14">Jurka &amp; Zuckerkandl 1991 - Free left arms as precursor molecules in the evolution of Alu sequences</a></li><li value="15"><a href="#src-15">Wacholder et al. 2014 - Inference of transposable element ancestry</a></li><li value="16"><a href="#src-16">Kass et al. 1995 - Gene conversion as a secondary mechanism of short interspersed element (SINE) evolution</a></li><li value="17"><a href="#src-17">Roy-Engel et al. 2002 - Non-traditional Alu evolution and primate genomic diversity</a></li><li value="18"><a href="#src-18">Kapitonov &amp; Jurka 1996 - The age of Alu subfamilies</a></li><li value="19"><a href="#src-19">Marchani et al. 2009 - Estimating the age of retrotransposon subfamilies using maximum likelihood</a></li></ol>
<p class="lit-index-sec">3. Decay of copies after insertion: rates, CpG, tails, truncation</p>
<ol><li value="20"><a href="#src-20">Xing et al. 2004 - Alu element mutation spectra: molecular clocks and the effect of DNA methylation</a></li><li value="21"><a href="#src-21">Arndt et al. 2003 - Distinct changes of genomic biases in nucleotide substitution at the time of mammalian radiation</a></li><li value="22"><a href="#src-22">Hwang &amp; Green 2004 - Bayesian Markov chain Monte Carlo sequence analysis reveals varying neutral substitution patterns in mammalian evolution</a></li><li value="23"><a href="#src-23">Kumar &amp; Subramanian 2002 - Mutation rates in mammalian genomes</a></li><li value="24"><a href="#src-24">Zhang &amp; Gerstein 2003 - Patterns of nucleotide substitution, insertion and deletion in the human genome inferred from pseudogenes</a></li><li value="25"><a href="#src-25">International Human Genome Sequencing Consortium 2001 - Initial sequencing and analysis of the human genome</a></li><li value="26"><a href="#src-26">Mouse Genome Sequencing Consortium 2002 - Initial sequencing and comparative analysis of the mouse genome</a></li><li value="27"><a href="#src-27">Giordano et al. 2007 - Evolutionary history of mammalian transposons determined by genome-wide defragmentation</a></li><li value="28"><a href="#src-28">Roy-Engel et al. 2002 - Active Alu element "A-tails": size does matter</a></li><li value="29"><a href="#src-29">Comeaux et al. 2009 - Diverse cis factors controlling Alu retrotransposition: What causes Alu elements to die?</a></li><li value="30"><a href="#src-30">Wagstaff et al. 2012 - Rescuing Alu: recovery of new inserts shows LINE-1 preserves Alu activity through A-tail expansion</a></li><li value="31"><a href="#src-31">Vassetzky et al. 2021 - Analysis of SINE families B2, Dip, and Ves with special reference to polyadenylation signals and transcription terminators</a></li><li value="32"><a href="#src-32">Arcot et al. 1995 - Alu repeats: a source for the genesis of primate microsatellites</a></li><li value="33"><a href="#src-33">Cordaux et al. 2006 - Estimating the retrotransposition rate of human Alu elements</a></li></ol>
<p class="lit-index-sec">4. Reconstructing the source sequence from decayed copies</p>
<ol><li value="34"><a href="#src-34">Labuda &amp; Striker 1989 - Sequence conservation in Alu evolution</a></li><li value="35"><a href="#src-35">Storer et al. 2021 - The Dfam community resource of transposable element families, sequence models, and genome annotations</a></li><li value="36"><a href="#src-36">Flynn et al. 2020 - RepeatModeler2 for automated genomic discovery of transposable element families</a></li><li value="37"><a href="#src-37">Hubley et al. 2022 - Accuracy of multiple sequence alignment methods in the reconstruction of transposable element families</a></li><li value="38"><a href="#src-38">Goubert et al. 2022 - A beginner's guide to manual curation of transposable elements</a></li></ol>
<p class="lit-index-sec">5. Models of copy populations</p>
<ol><li value="39"><a href="#src-39">Brookfield &amp; Johnson 2006 - The evolution of mobile DNAs: When will transposons create phylogenies that look as if there is a master gene?</a></li><li value="40"><a href="#src-40">Le Rouzic et al. 2013 - Reconstructing the evolutionary history of transposable elements</a></li></ol>
</nav>
<!-- lit-index:end -->

## Model-relevant numbers

From the 2026-12-04 survey; every source quoted was read in full.

| # | Parameter | Value | Organism / element | Source | Verbatim quote (locator) |
|---|---|---|---|---|---|
| 1 | Neutral rate, non-CpG sites | 0.0015 per site per Myr | human Alu | Han et al. 2005 (citing Xing et al. 2004) | "Using a neutral mutation rate of 0.0015/site/Myr for non-CpG sites and a mutation rate of 0.0090/site/Myr for CpG sites (Xing et al. 2004)" (section "Age estimates for the AluYb8 insertions in chimpanzee and gorilla") |
| 2 | Neutral rate, CpG sites | 0.0090 per site per Myr (6x non-CpG) | human Alu | same | same quote |
| 3 | CpG : non-CpG substitution ratio | about 6 (AluY, AluS); non-linear when AluJ included | human Alu, 5296 copies, 20 subfamilies | Xing et al. 2004 | "Our results indicate a relatively constant CpG versus non-CpG substitution ratio of approximately 6 for the young (AluY) and intermediate (AluS) Alu subfamilies." (Abstract) |
| 4 | "Textbook" CpG elevation | about 10x | general | Xing et al. 2004 | "It is generally thought that CpG dinucleotides mutate approximately ten times faster than other dinucleotides" (Abstract) |
| 5 | CpG transition rate / overall rate | about 30 (great apes) to <15 (hedgehog) | 19 mammals, 1.7 Mb CFTR region | Hwang & Green 2004 | "there is a 2-fold variation in this ratio, from ≈30 in great apes to <15 in hedgehog" (Fig. 6 text; the ratio is "NCG→T rate to overall substitution rate") |
| 6 | Change of CpG transition rate at mammalian radiation | 4- to 8-fold increase about 90 Mya | human repeats | Arndt et al. 2003 | "At around 90 MYA (around the time of the mammalian radiation), we find an abrupt fourfold to eightfold increase of the cytosine transition rate in CpG pairs compared with that of the reptilian ancestor." (Abstract) |
| 7 | Average mammalian neutral rate | 2.2 x 10^-9 per bp per year (= 0.0022 per site per Myr) | placental mammals, 4-fold sites | Kumar & Subramanian 2002 (abstract read) | "Our results suggest that the average mammalian genome mutation rate is 2.2 x 10(-9) per base pair per year" (Abstract) |
| 8 | Rates used to turn divergence into years | 0.105 % per Myr (pseudogenes, human-chimp) and 0.25 % per Myr (L1) | human | Marchani et al. 2009 | "The first DNA sequence mutation rate (0.105% per million years) ... The second DNA sequence mutation rate (0.25% per million years) is derived from sequence divergence between human-specific and orangutan-specific L1 subfamilies" (section "The age estimation procedures") |
| 9 | Divergence-to-age scaling used for Alu subfamilies | 4 Myr per 1 % divergence from consensus | human Alu | Price et al. 2004 | "applying a constant scaling factor of 4 million years per 1% divergence from consensus sequence" (Figure 4 legend) |
| 10 | CpG content of Alu | about 20 % of Alu sequence is CpG | human Alu | Xing et al. 2004 | "CpG dinucleotides make up about 20% of Alu sequences" (Abstract) |
| 11 | Alu share of genome methylation | about 25 % | human | Deininger 2011 | "Alu elements are relatively rich in CpG residues, which appear to be widely subject to methylation and therefore are responsible for approximately 25% of all of the methylation in the genome" (section "Alu elements and gene regulation") |
| 12 | Transition : transversion | about 2 : 1 | human processed RP pseudogenes | Zhang & Gerstein 2003 | "Overall, we found that nucleotide transitions are more common than transversions, by roughly a factor of two." (Abstract) |
| 13 | Deletion : insertion | about 3 : 1 (3740 vs 1291); power-law length distribution | human processed RP pseudogenes | Zhang & Gerstein 2003 | "Overall, we found that deletions are about three times more common than insertions (3740 versus 1291). The frequencies of both these events follow characteristic power-law behavior associated with the size of the indel." (Abstract) |
| 14 | Indel parameters used in a TE simulator (assumption, not a measurement) | indel rate 0.20 per substitution (ins 0.08, del 0.12), Zipf lengths, mean 1.7, max 20 | simulated TE families | Hubley et al. 2022 | "Indel lengths were modeled using a power law (Zipfian) probability distribution (insertion/deletion mean length = 1.7, insertion/deletion max length = 20) with an occurrence rate of 0.20 (insertion rate = 0.08, deletion rate = 0.12) relative to an average substitution rate of 1." (section "Sequence simulation") |
| 15 | Diagnostic mutations along the master lineage, and their timing | 18 in total; 10 within about 40-25 Mya; 8 in the last 5 Myr; none in the 20 Myr between | human Alu | Shen, Batzer & Deininger 1991 | "There are 18 individual diagnostic mutations associated with the different subfamilies." / "Ten of them have occurred within an approximately 15-million-year time span, 40-25 million years ago, and 8 changes have occurred within the last 5 million years. Surprisingly, no changes appeared in the 20 million years separating these periods." (Abstract) |
| 16 | Diagnostic positions in rodent ID | 6 positions define 4 major + 3 minor rat ID subfamilies; 130,000 copies; most formed in the last 3 Myr | rat ID | Kim & Deininger 1996 | "Statistical analyses support the grouping of 119 individual rat ID elements into four major and three minor subfamilies based on six diagnostic nucleotide positions." (Abstract) |
| 17 | Number of statistically supported subfamilies; lower bound on source elements | 213 subfamilies (sizes about 50 to 60,000 copies); at least 143 source elements | human Alu, about 480,000 full-length copies | Price et al. 2004 | "Our evolutionary tree of 213 subfamilies implies that there are at least 143 Alu source elements. In contrast, the evolutionary tree of the 31 subfamilies currently reported in Repbase Update implies the existence of only 14 Alu source elements." (Figure 4 text) |
| 18 | Replicative (source) sequences inside one subfamily | AluSc: 6-11 replicative sequences vs 3 CoSeg subfamilies; LAVA: 38-43 vs 14 | human AluSc; gibbon LAVA | Wacholder et al. 2014 | "In LAVA, 38–43 (99% credible region) replicative sequences were inferred even under the harsh 8 log penalty, many more than the 14 subfamilies identified by the CoSeg program ... More replicative sequences were also identified for AluSc than the three subfamilies given by CoSeg ... with 6–11 replicative sequences inferred among all priors considered" (section "Support for a large number of replicative LAVA sequences") |
| 19 | Low-activity ("stealth") source rate | about 1.5 fixed copies per Myr for 10+ Myr, then about 2000 copies in the last 3-4 Myr | AluYb lineage, chimpanzee vs human | Han et al. 2005 | "the AluYb lineage still retained a very low retrotransposition activity (∼1.5 fixed copies/Myr in the chimpanzee genome) until the major expansion of the AluYb lineage in the human genome within the past 3–4 Myr" (section "The origin of the AluYb lineage") |
| 20 | Gene conversion among young copies | 2 of 12 loci | chimpanzee AluYb | Han et al. 2005 | "Thus, the overall gene conversion rate (2/12) we observed here seems to be much" [sentence continues past the extracted text] (Figure 4 text) |
| 21 | Divergence of the oldest Alu lineage | average about 52 changes per 280 bp (18.6 %) | human AluJ, 163,368 full-length copies | Bennett et al. 2008 | "the AluJ lineage has degraded to the point where the average copy has ∼52 changes relative to the 280-bp AluJo and AluJb consensus sequences (equivalent to 18.6% sequence variation)" (section "Functional analysis of the AluJ, S, and Y lineages") |
| 22 | Divergence threshold for activity | no active copy below 90 % identity (more than 28 changes); about 10 % divergence makes activity "remote" | human Alu | Bennett et al. 2008; Cordaux & Batzer 2009 | "no elements below 10% variation (28 changes) were active" (Bennett, Figure 1 legend); "when an Alu copy reaches ~10% divergence from its subfamily consensus sequence, the likelihood that it continues to be active is remote" (Cordaux & Batzer, Box 2) |
| 23 | Copies identical to consensus; potentially active copies | 852 intact consensus copies; up to 1836 "hot", 10,535 moderate, 36,664 low | human Alu | Bennett et al. 2008 | "All copies with intact consensus sequences are active in the mobilization assay (852 copies in the genome). ... we estimate that there are up to 1836 “hot” Alu copies that would be highly active in mobilization assays, 10,535 elements that would be moderately active, and 36,664 copies that would have low levels of activity" (section "Sequence variation also affects AluY mobilization") |
| 24 | Positions that must be conserved for activity | 124 of about 280 | human Alu | Bennett et al. 2008 | "This led to the identification of 124 positions that are conserved in all known active Alu elements" (Figure 3 text) |
| 25 | Current insertion rate | about 1 new Alu per 20 births | human | Cordaux et al. 2006 | "Both methods consistently yielded RR on the order of one new Alu insertion every approximately 20 births" (Abstract) |
| 26 | Lineage-specific fixed insertions | about 5,000 human and 2,400 chimpanzee in about 6 Myr; about 250 orangutan in 12 Myr | primates | Deininger 2011 | "since their divergence about 6 million years ago, there have been about 2,400 and 5,000 lineage-specific insertions fixed, respectively" and "The orangutan has only acquired approximately 250 lineage-specific insertions in the last 12 million years" (section "Alu elements and genome evolution"; the sentence names "chimpanzee and human genomes" in that order, so 2,400 = chimpanzee, 5,000 = human) |
| 27 | A-tail length distribution | Poisson, mean 21 (old AluS/J) and 26 (AluYa5); de novo disease inserts 40-97 bp | human Alu | Roy-Engel et al. 2002 Genome Res | "had a Poisson distribution of A-tail lengths with a mean size of 21 and 26, respectively. In contrast, the A-tails of very recent Alu insertions (disease causing) were all between 40 and 97 bp in length." (Abstract) |
| 28 | Fraction of copies with long (40+ A) tails | about 0.1 % of all Alu; 4.1 % of Ya5/Ya5a2/Ya8; 3.0 % of Yb8/9; 0.17 % of AluY | human Alu | Roy-Engel et al. 2002 Genome Res | "The 1000 Alus with long A-tails represents approximately 0.1% (1000/1.1×106) of the total number of Alu elements" and "about 4.1% (113/2750) of their members in this category, followed by Alu Yb8/9 with about 3.0% (38/1900), Alu Y with only 0.17% (313/∼190,000)" (sections "Alu Elements With Long A-Tails Are Uncommon..." and Table 2 text) |
| 29 | A-tail heterogeneity in old copies | most AluSx have longest pure A run < 20 | human AluSx (n = 276) vs AluYa5 (n = 206) | Comeaux et al. 2009 | "Most AluSx elements have their longest uninterrupted A stretch significantly shorter than 20 bases" (section "A-tail heterogeneity") |
| 30 | 5' truncation of new SINE inserts | 3.5 % truncated (96.5 % full length) | de novo tagged Alu in HeLa cells | Wagstaff et al. 2012 | "In contrast to L1 inserts, 5' truncations of Alu inserts are rare, as most of the recovered inserts (96.5%) are full length." (Abstract) |
| 31 | A-tail growth at insertion | many new inserts at least double the tail | de novo tagged Alu | Wagstaff et al. 2012 | "The A-tails of recovered inserts show significant expansion, with many at least doubling in length." (Abstract) |
| 32 | Maximum divergence of old SINE copies | up to 35 % or more | mammalian SINEs | Vassetzky et al. 2021 | "Genomic SINE copies of a species can substantially vary (up to 35% nucleotide substitutions or even more in old SINEs)." (section "1. Introduction") |
| 33 | Copy-to-copy vs copy-to-consensus distance | copies differ from each other by about twice their distance to the consensus | TE families (star-like) | Storer et al. 2021 (Dfam) | "individual copies of a TE are separated by, on average, twice as many mutations as they are from the original sequence approached by a consensus" (Fig. 1 text) |
| 34 | CpG-adjusted Kimura divergence | at consensus CpG: 2 transitions count as 1; 1 transition counts 1/10; transversions normal | RepeatMasker utility | calcDivergenceFromAlign.pl (RepeatMasker source, GitHub) | "Two transition mutations are counted as a single transition, - One transition is counted as 1/10 of a standard transition, and - Transversions are counted normally" (POD documentation, lines 53-62) |
| 35 | Equilibrium copy numbers (transposon model) | active n1 = νa/(κ + d); total n = (νi + νa)/d | theory | Brookfield & Johnson 2006 | "Thus, at equilibrium, n1 is νa /(κ + d). The equilibrium number of inactive elements, n2, is (νi + n1κ)/d, or ((νi + νa)κ + νid)/(d(κ + d)), with n = n1 + n2 = (νi + νa)/d elements in total." (section "METHODS AND ANALYTICAL RESULTS") |
| 36 | MIR copy number | about 300,000 copies, 1-2 % of human DNA | human MIR | Smit & Riggs 1995 | "MIRs are the most common interspersed repeat in primates with an estimated 300,000 copies still discernible, which account for 1 to 2% of our DNA." (Abstract) |
| 37 | Hot source fraction (L1, for comparison) | 6 hot of 80-100 competent L1 per genome | human L1 | Cordaux & Batzer 2009 | "an average human genome carries 80-100 retrotransposition-competent L1 copies, six of which (hot L1s) are probably responsible for the bulk of L1 retrotransposition" (section "Subfamily structure and source elements") |

## 1. Master genes versus many sources

<hr class="entry-sep" id="src-1">

### Shen, Batzer & Deininger (1991). Evolution of the master Alu gene(s). J Mol Evol 33:311-320.

[doi:10.1007/BF02102862](https://doi.org/10.1007/BF02102862) · Read: full text (owner's PDF, bf02102862.pdf)

The authors looked at the youngest Alu subfamilies in primates (Alu is the most common short repeat in the human genome). They took 38 of the least diverged Alu copies from the EMBL database plus some sequenced in their own lab. They lined them up with the subfamily consensus sequences and marked 18 "diagnostic" positions, where each younger subfamily differs from the older one. The positions fit a one-after-another order: each subfamily has all the changes of the previous one plus new ones. To date the changes, they used PCR (a copying test) on the same genomic spot in several primate species to see whether an Alu copy was present before or after each species split. Most changes cluster in two periods, with a 20-million-year gap between them in which the master gene did not change. They conclude that one master gene, or a relay of master genes, made essentially all Alus. They say plainly that the data cannot separate a single master gene from a sequential series of master genes. Old, very diverged Alus were left out as too hard to read, so the claim is strongest for the recent period.

**For the master-copy model.**

- 18 diagnostic mutations in about 65 Myr: AS = mutation 1; CS = mutations 2-10 (nine changes); HS-1 = 11-15; HS-2 = 16-18; each subfamily adds new changes to those of the previous one (p. 312; Fig. 1 legend p. 313).
- Of 38 low-divergence Alus, 26 carry mutation 1; 7 of 20 CS copies carry only some CS changes, i.e. real intermediates, so the CS changes were not simultaneous in the master (p. 315).
- Ages from divergence at 0.15% per Myr: PS 42, AS 39, CS 18, HS-1 2.7, HS-2 3.3 Myr; average divergence from the consensus 6.3, 5.8, 2.7, 0.4, 0.5% (p. 317). Divergence and diagnostic-mutation order correlate strongly but not absolutely; diagnostic mutations are the better age marker for a single copy (p. 311, p. 315).
- PCR on orthologous loci: CS mutations 2, 3, 4, 5, 8, 9, 10 arose within at most 10 Myr after the owl monkey split and before the green monkey split; all CS mutations were in the master before the human/Old World monkey split (~25 Myr); the eight HS mutations arose within the last 4-6 Myr (p. 316, p. 317).
- CpG decay: CpG sites mutate about 10 times faster than other sites in recent Alus; the master gene sequence is very CpG rich while copies are CpG depleted, which the authors take to mean the master sits in a hypomethylated place (p. 315, p. 318). Position 7 (a CpG) needs parallel mutations in several copies, so CpG sites are poor subfamily markers (p. 315).
- Single versus several master genes: no evidence for gene conversion altering Alus; the authors favor one master gene but say it cannot be told apart from a sequential series; allelic variation, a tandem array with gene conversion, or weak short-lived masters are listed as ways to explain overlapping HS-1 and HS-2 (p. 317, p. 318, p. 319).
- Amplification rate: about 85% of Alus made roughly 60-40 Myr ago (over 20,000 per Myr); HS subfamilies about 500 copies, 100-500 per Myr; the master's mutation rate (0.16% per Myr, 18 changes in 40 Myr) is about neutral, so little or no selection on it (p. 318, p. 319).

**⚠ Weaknesses and contradictions.** - Only recent, low-divergence copies were analysed (38 from EMBL plus lab-sequenced HS copies); the authors admit they cannot rule out several coexisting master genes early in Alu history and that the single-master choice rests on simplicity (p. 317, p. 318).
- Ages assume a constant neutral rate of 0.15% per Myr for non-CpG sites (p. 317); the PCR dating uses only six loci (seven Alu inserts), and galago gave no product (p. 315, p. 316).
- Contradicted by later work: Price et al. 2004 state that the single master gene conjecture was shown to be incorrect (citing Matera 1990b, Jurka and Milosavljevic 1991, which Shen et al. themselves discuss, p. 317) and infer at least 143 Alu source elements; Han et al. 2005 propose low-activity "stealth driver" sources; Wacholder et al. 2014 find many more source sequences than subfamilies. Deininger 1992 (same batch) softens the claim to a very small group of masters.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Data and method. Sequences were picked from the EMBL 19 databank with a similarity search (FSTNSCAN) using the CS consensus as the query; the top 50 hits were taken and 12 dropped as identical copies or copies with large deletions or recombinations, leaving 38 (p. 312, p. 315). Lab-sequenced recent HS copies (names starting HSC or HSP) were added. Each copy was assigned to a subfamily by its bases at the 18 diagnostic positions; divergence was computed against a consensus that excluded diagnostic and CpG positions (p. 312). Fig. 2 (p. 314) arranges copies by order of diagnostic mutations: 16 of the 18 positions fit a strictly sequential build-up. Positions 6 (an A insertion in an A-rich stretch) and 7 (a CpG) do not, and the authors explain them as length instability and parallel CpG mutation, not as separate masters (p. 314, p. 315).

Dating. Six loci, with seven Alu inserts, were tested by PCR in human, chimp, gorilla, orangutan, green monkey, owl monkey and galago (galago did not amplify) (p. 315, p. 316; Fig. 3, Table 1 on p. 312). Locus HSP45C17 carries an Alu with only diagnostic mutation 1 and is present in owl monkey, so mutation 1 is older than 35 Myr; a dot blot with subfamily-specific oligonucleotides (Fig. 4, p. 316) agrees. PPHBBPSE carries all CS changes and is in green monkey, so the master already had them by about 25 Myr. The tandem pair at HSANFPRE (HSANFED inserted before HSANFED2; divergence 4.2% versus 0.5%) shows the order of insertion and matches the diagnostic content (p. 317). Fig. 5 (p. 317) maps the changes onto the primate tree.

Main numbers. Average subfamily divergence falls from 6.3% (PS) to 0.4-0.5% (HS), giving the ages above; the first five CS copies, thought to be made while the master was still collecting mutations, average 4.5% (about 30 Myr) and PCR puts them at 25-35 Myr (p. 317). The discussion adds a rate argument: AS plus CS are about 15-18% of Alus, the HS subfamilies about 500 copies, so amplification was highest early and has fallen, possibly because the master accumulated damaging mutations (p. 318). The master's own rate of change is near the neutral rate (p. 319).

**Quotes.**

- "There are 18 individual diagnostic mutations associated with the different subfamilies. This analysis confirmed that the formation of each subfamily can be explained by the sequential accumulation of mutations relative to the previous subfamily." (p. 311; Summary)
- "Surprisingly, no changes appeared in the 20 million years separating these periods." (p. 311; Summary)
- "individual Alu family members are heavily depleted for CpG dinucleotides, with these positions mutating at 10 times the rate of other nucleotide positions" (p. 318; Discussion)
- "there is no evidence for gene conversion or a similar mechanism altering Alu sequences" (p. 318; Discussion)
- "Our data strongly suggest that at least the majority of Alu evolution over the last 40 Myr has been dominated by a single master gene (or less likely, a single relay of master genes)." (p. 319; Discussion)
- "with as many as 18 changes in the master gene in the last 40 Myr, the master gene may be mutating at a rate of 0.16% per Myr." (p. 319; Discussion)

</details>

<hr class="entry-sep" id="src-2">

### Deininger, Batzer, Hutchison & Edgell (1992). Master genes in mammalian repetitive DNA amplification. Trends Genet 8:307-311.

[doi:10.1016/0168-9525(92)90262-3](https://doi.org/10.1016/0168-9525(92)90262-3) · Read: full text (owner's PDF, 12af146391a202172c01e2b244ebf38635e517794dd58e619aaf083f7b704b87.pdf; the first page of the file belongs to a previous article and was skipped)

This is a review, not a new data set. It pulls together evidence on subfamilies of the Alu short repeat and of the long repeat L1 in primates and rodents. The main idea is the "master gene model": only a very small number of copies are able to make new copies for a long time, and all other copies behave like dead pseudogenes. A change in a master gene shows up as a new subfamily, and its copies all carry that change. The evidence given is the sequential order of subfamily changes, three recently inserted Alus that are almost identical to each other, and two recent L1 insertions in the human factor VIII gene that share a close parent. They also discuss why masters are rare: low transcription of most copies, methylation, and the high mutation rate that follows. They state that such studies can only see masters that stay active at a high level for a long time, and that many other copies may have short, weak activity.

**For the master-copy model.**

- Subfamilies are defined by shared nucleotide variants at fixed positions and arose by amplification, not by any process that evens out existing copies; Alu subfamilies fit one series of sequential changes, each dependent on the previous subfamily (p. 307, p. 308).
- Typical Alus are only 70-75% identical, but three recently inserted Alus were almost identical, which points to one master and not random draws from the whole population; three more random recent Alus, one in the NF1 gene, agree (p. 309).
- Transposon model (every copy can amplify, exponential growth, many parallel subfamilies) versus master gene model (amplification set by the master, roughly linear, rate changes only if the master mutates); a copy may on rare occasions become a new master (Fig. 2, p. 309; p. 311).
- Mouse L1: four subfamilies (V, F, C, A); their homology fits two or three master elements; one analysis of 30 5' sequences suggests F, C and A came from the same master at different times (personal communication) (p. 308).
- Alu master gene sits in a methylation-free island while copies are heavily methylated; methylation or its high mutation rate may silence copies; a sequential replacement of the master locus is proposed (p. 310). The ID family has a single gene giving most specific transcripts; BC200 made only about two pseudogene copies (p. 310).
- Masters can only be found if active at a high level for a long time; many copies may amplify weakly or be silenced fast; L1 masters are somewhat more numerous than Alu masters but still very few (p. 310, p. 311).
- Early Alu subfamily analyses (several subfamilies in parallel) are hard because old, highly divergent copies and fast-mutating CpG sites blur the signal; recent subfamilies show a clearer sequential order (p. 308).

**⚠ Weaknesses and contradictions.** - A review with no new numbers; the best L1 master evidence is a personal communication and in-press work (p. 308). The "three near-identical Alus" argument rests on very few copies (p. 309).
- Its premise of "an extremely small group" of masters (p. 307) is contradicted by Price et al. 2004 (at least 143 Alu source elements; the single master conjecture "shown to be incorrect"), by Han et al. 2005 (low-activity "stealth driver" sources) and by Wacholder et al. 2014 (many more source sequences than subfamilies). The authors themselves note that only high, long-lived masters can be seen (p. 310), which fits those later findings.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

This is a Trends in Genetics review, so there is no new sample. It first sets out subfamily structure for Alu (p. 307-308) and L1 (p. 308). For Alu it relies on Shen 1991 (the order of 18 diagnostic changes), PCR dating of insertions at orthologous primate loci, and the observation that the youngest subfamilies have the most diagnostic changes but the least overall divergence; this suggests the older subfamily stops amplifying when a new one starts (p. 307). It notes computer analyses suggesting parallel early subfamilies but says they depend on CpG positions with extremely high mutation rates (p. 308), and that the most recent amplifications may include closely related parallel subfamilies, which could be several masters or allelic variation of one master locus (p. 308).

The central argument (p. 308-309) is that subfamily structure arises by amplification, which requires that only a limited subset of members amplify. Fig. 1 (p. 308) is a schematic of a master A making copies that then mutate randomly, a mutation turning it into master B, and so on; younger subfamilies carry fewer random mutations. Fig. 2 (p. 309) contrasts the transposon model and the master gene model and states that under the master model the amplification rate depends only on the master and so is linear. The evidence offered is three near-identical recent Alu insertions plus three more, one in NF1 (p. 309), and two recent L1 insertions in the factor VIII gene whose full-length candidate parent (a functional L1 with open reading frames and reverse transcriptase) is called the best candidate for an isolated master (p. 309, p. 310).

The second half asks why masters are few (p. 309-311): transcription of most copies is very low in vivo (p. 310); the 7SL-derived Alu master may carry upstream promoter sequence that copies lack (p. 310); methylation and the high CpG mutation rate may silence copies (p. 310); reverse-transcription ability and 3' end processing may matter (p. 310). It concludes that SINEs and LINEs are remarkably inefficient at making replication-competent copies, and that changes in a master would change the amplification rate sharply, as seen with Alu (p. 310, p. 311).

**Quotes.**

- "In contrast to the master genes, the vast majority of both SINEs and LINEs appear to behave like pseudogenes in their inability to undergo extensive amplification." (p. 307; Abstract)
- "it does seem that the vast majority of Alu subfamilies can be explained by a single series of sequential subfamily changes, each dependent on the previous subfamily." (p. 308; Alu subfamilies)
- "typical Alu family members show only about 70-75% sequence identity. This suggests that the three recent insertions were not progeny drawn at random from the very large Alu population, but were instead generated by a single Alu master gene." (p. 309; Subfamily formation)
- "Evolutionary evidence suggests that the Alu master gene is present in a methylation-free island, whereas the copies are extensively methylated" (p. 310; Transcription from recent Alu and L1 subfamilies)
- "Because all the subfamily studies are based on evolutionary analyses, they can only detect master genes that have been active at a relatively high level over a significant length of time." (p. 310; Implications of the master gene model)
- "With the master gene model, amplification would be controlled by the state of the master genes, and thus the amplification rate would be very sensitive to changes in these genes." (p. 311; Implications of the master gene model)

</details>

<hr class="entry-sep" id="src-3">

### Kim, Martignetti, Shen, Brosius & Deininger (1994). Rodent BC1 RNA gene as a master gene for ID element amplification. PNAS 91:3607-3611.

[doi:10.1073/pnas.91.9.3607](https://doi.org/10.1073/pnas.91.9.3607) · Read: full text (owner's PDF, pnas01131-0139.pdf)

ID is a short repeat in rodents. BC1 is a single-copy gene in rodents whose RNA looks like an ID element. The authors compared ID copies with the BC1 gene in guinea pig, mouse and rat. In guinea pig they screened a genomic library and found a second BC1 gene (BC1-2), about 92% identical to the first, apparently made by DNA duplication; they also sequenced four guinea pig ID copies. For mouse and rat they collected ID copies from the EMBL database (4 mouse copies, 62 rat copies, from about 7225 rodent sequences). In each species the ID copies carry the same species-specific changes as that species' BC1 gene, so BC1 acts as a master gene. In rat, four subfamilies can be told apart by four diagnostic bases; the oldest matches BC1, but the three younger ones share a change (C at position 67) that is not found in any BC1 gene, so they came from a new master gene or genes. The sample of ID copies is small, and the second master is not identified.

**For the master-copy model.**

- Rat: 62 ID copies fall into four subfamilies by four diagnostic bases; average ages 9.8, 5.4, 3.6 and 2.8 Myr (neutral rate 0.5% per Myr); the diagnostic changes of types 2-4 accumulate progressively, so they were derived from each other in sequence (p. 3609).
- Type 1 consensus equals the rat BC1 gene; types 2-4 share C67, absent from all rodent ID elements and BC1 genes, so a new master gene or genes formed after the rat/mouse split and caused the large ID copy increase in rat (p. 3607, p. 3611).
- Mouse ID consensus equals the mouse BC1 gene at every position but one; mouse-specific BC1 changes T74 and G76 appear in all mouse IDs in the database (p. 3608). Guinea pig ID copies carry guinea pig-specific BC1 changes; three of four copies are closer to BC1-2 than to BC1-1 (p. 3608).
- Copy numbers: rat about 130,000; guinea pig only 100-200; other rodents 1000-10,000 (p. 3607, p. 3608, p. 3611). Rat type 1 and mouse IDs have comparable numbers (p. 3611).
- Gene conversion is named as the only alternative explanation for the BC1-ID coevolution, but studies suggest SINE families are not subject to significant gene conversion (p. 3610).
- BC1 may have made the majority of IDs, or may have steered their evolution without making most of them if copies are active only briefly after formation and so stay close to the BC1 sequence (p. 3610). This bears on whether a master copy is identical to some copy.
- A new master can arise by retroposition (copy without flanks, needs a favorable insertion site) or by DNA duplication of the whole gene with flanks, which looks more likely to give an active gene; the second guinea pig BC1 gene is an example (p. 3611).
- CpG sites mutate much faster; heterogeneity near positions 29-32 of type 1 includes CpG sites. A GAACC motif in the A-tail is found in 10%, 50% and 75% of types 2, 3, 4 and lost more in older subfamilies, taken as A-rich region instability (p. 3609, p. 3610).

**⚠ Weaknesses and contradictions.** - Small samples taken from a database (62 rat, 3-4 mouse, 4 guinea pig IDs); the new rat master gene(s) are inferred, not located (p. 3608, p. 3611). Ages assume a neutral rate of 0.5% per Myr (p. 3609).
- Two positions (67 and position 5 in rat type 4) do not fit BC1 as master of rat types 2-4 (Fig. 5 legend, p. 3610); expression of the second guinea pig BC1 gene is not shown, and 10 of 10 brain BC1 cDNAs came from BC1-1 (p. 3610, p. 3611).
- Same-batch support: Kim and Deininger 1996 and Kass 1996 confirm the second rat master line and the BC1 match in gerbil and deer mouse. The Alu-based later results (Price 2004; Han 2005; Wacholder 2014) concern Alu and L1, not ID; no direct contradiction found.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Methods (p. 3607-3608). A guinea pig lambda genomic library (partial Sau3AI fragments) was screened at low stringency with a 75-bp ID probe; half a genome equivalent gave about 100 positive plaques, five were subcloned and sequenced, and the plaque frequency gives 100-200 ID copies per guinea pig genome. ID sequences from rodents were collected from EMBL 27 with a 30-nt search query from rat BC1 allowing 10 mismatches; severely truncated copies, tRNA pseudogenes and cDNA-derived sequences were excluded, because actively transcribed IDs would not be a random sample. This gave 3 mouse and 62 rat copies and none for hamster or guinea pig, in line with the copy-number differences (p. 3608).

Guinea pig results (p. 3608, Figs. 1-2). BC1-1 and BC1-2 are 92% identical over about 600 bp, BC1-2 has a 70-bp deletion upstream, and both have a TATA-like element at -30 to -23, so the pair arose by DNA duplication, not retroposition; the coding regions differ at 10 positions. Each BC1 gene has one base found in none of the ID copies (A51 in BC1-1, G1' in BC1-2), taken to be new mutations since the copies were made. Mouse results (p. 3608, Fig. 3): the four mouse IDs share the BC1 consensus. Rat results (p. 3609-3610, Figs. 3-4): multiple alignment of 62 copies gave four diagnostic bases; type 1 (about 4.9% divergence) is the oldest, matches rat BC1 except heterogeneity at 29-32; the rat BC1 has C74 and A76 where mouse has T74 and G76, and only two rat IDs share the rat BC1 base at position 76, so the type 1 variation is read as a change of BC1 itself. Fig. 5 (p. 3610) summarises BC1 and ID diagnostic bases (positions 5, 51, 67, 72, 74, 76) across rat, mouse, hamster and guinea pig.

Discussion (p. 3610-3611). The authors argue that BC1 is the original ID, that its A-rich region corresponds to the end of alanine tRNA, and that the missing flanking direct repeats fit its old age. They give several reasons why guinea pig amplifies so little (lower germ-line BC1 RNA, a shorter, more punctuated A-rich region, a poorer self-priming template) (p. 3611).

**Quotes.**

- "The other three subfamilies appear to have been derived from a new master gene(s), which has been responsible for the large increase in ID element copy number within the rat genome." (p. 3607; Abstract)
- "When these three subfamilies are placed in order of formation, the diagnostic changes of each subfamily accumulate progressively, indicating that they have been sequentially derived from each other." (p. 3609; Results, Rat ID Elements)
- "The only alternative explanation for this coevolution would be through a homogenization mechanism, such as gene conversion, and studies to date suggest that SINE families are not subject to a significant level of gene conversion" (p. 3610; Discussion)
- "The close coevolution of the BC1 RNA gene with the ID repeats demonstrates that the BC1 gene is a master gene" (p. 3610; Discussion)
- "Our rat ID data strongly support the presence of at least a second master gene. Therefore, it is clear that new master genes can form for SINEs, although this appears to be an extremely rare process." (p. 3611; Discussion)

</details>

<hr class="entry-sep" id="src-4">

### Kim & Deininger (1996). Recent amplification of rat ID sequences. J Mol Biol 261:322-327.

[doi:10.1006/jmbi.1996.0464](https://doi.org/10.1006/jmbi.1996.0464) · Read: full text (owner's PDF, jmbi.1996.0464.pdf)

The rat has about 130,000 copies of the ID repeat, far more than other rodents. The authors took 119 rat ID copies from the EMBL database and looked for positions that change more often than chance would allow (a Poisson test of mutation counts per position). From this they chose six diagnostic positions and sorted the copies into seven subfamilies: four major and three minor. The oldest subfamily (type 1) equals the ID part of the rat BC1 gene; the others share at least one change away from BC1 and are much less diverged, so a second line of master genes drove the recent burst. To date the burst, they tested five ID copies by PCR at the same spot in four rat species and found four of five inserted after the split of two main rat species, within the last 2-3 million years. They estimate about 100,000 copies were made in the last 3 million years, and that the periods of activity of consecutive subfamilies overlap.

**For the master-copy model.**

- 119 rat IDs give 7 subfamilies on six diagnostic positions (four major: types 1, 2a, 3, 4; three minor: 2b, 2c, 3.5); diagnostic changes accumulate from older to younger, i.e. sequential derivation (p. 322, p. 324).
- A Poisson test split 76 positions into 53 random and 23 non-random; 13 of the 23 had significantly higher substitution rates, including eight CpG sites; CpG sites were judged poor subfamily markers because of fast CpG-to-TpG/CpA change (p. 323).
- Type 1: 48 non-CpG substitutions, about 9.8 Myr, 18,000 copies per haploid genome; type 2a 3.4 Myr; type 3 2.0 Myr; type 4 1.9 Myr (0.5% per Myr neutral rate) (p. 324, Table 1).
- CpG decay (share of CpG sites mutated) separates subfamilies of similar age: type 1 35.0%, type 2a 27.4%, type 3 18.7%, type 4 5.9%; type 1 and 2a are near the saturation point of about 33% (Britten) (p. 324, p. 325).
- Type 2a and type 4 differ by only about 1.5 Myr in estimated age, yet type 2a CpG sites are mostly saturated while type 4 CpG sites are mostly intact; the authors suggest CpG methylation as a general brake on ID amplification (p. 325).
- Four of five ID copies tested were absent from *R. rattus*, *Berylmys* and *Leopoldamys* and inserted within about the last 2 Myr; one type 2 copy dates to 3.5 to 2 Myr; about 100,000 copies were made in the last 3 Myr; a type 2c copy is polymorphic among strains (inserted around 100-300 years ago), so subfamilies may still be amplifying (p. 325, p. 326).
- Types 2a, 3 and 4 have very similar estimated ages and differ mainly in CpG decay, so activity of consecutive subfamilies probably overlapped; the new master line is derived from BC1 by an unknown mechanism (p. 326, Fig. 3).

**⚠ Weaknesses and contradictions.** - Ages of the minor subfamilies are imprecise because they rest on few sequences (p. 324); only five ID loci and four rat species were typed by PCR (p. 325); ages assume a neutral rate of 0.5% per Myr (p. 324, Table 1 footnote).
- The sequences come from the EMBL database, not a systematic genome sample, and subfamily counts are small (p. 323); the second master line is inferred, no master copy is identified, and the origin from BC1 is "uncertain" (Fig. 3 legend, p. 326).
- No direct contradiction found. Price 2004, Han 2005 and Wacholder 2014 study Alu and L1; their finding of many weak sources would not by itself contradict a small number of dominant ID sources, but the claim of "only a small number" rests on subfamily structure alone (p. 326).

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Subfamily detection (p. 323, Fig. 1). The authors argue that choosing diagnostic positions by eye is biased. They counted substitutions per position over the 119 copies, compared the distribution with a Poisson expectation (assuming all copies were identical at insertion and every position equally likely to mutate), and repeated a chi-square test after removing the most mutated position each time until the fit was accepted (p = 0.20 once positions with more than five substitutions were excluded). The removed 23 positions are the non-random ones; after discarding CpG sites and the border position 76, four positions were selected, and positions 22 and 31 were added because their substitutions are biased to one base and clustered in type 2, giving six (p. 323, p. 324).

Subfamilies (p. 324, Fig. 2, Table 1). Type 1 has 15 copies (13% of the sample), 2a 31 (26%), 2c 4, 3 5, 3.5 24 (19%), 4 5; the sample totals 119 (Table 1 as printed; the minor-subfamily counts are small). Type 2b and 2c carry one extra change each over 2a; type 3.5 sits between 3 and 4 by the 5(C) change. Estimated copy number of type 1 is 18,000. Table 1 also lists how many copies carry the GAACC motif in the A-tail. Age estimates use non-CpG substitutions only, and the CpG decay column gives a second clock.

PCR dating (p. 325, Table 2). Primers in the unique flanks of five ID loci were tested in *R. norvegicus*, *R. rattus* (2 Myr diverged), *Berylmys* (3.5 Myr) and *Leopoldamys* (5 Myr). The ABPG locus has two IDs: only the type 2 copy is shared by the two main rat species, while the type 3 and type 4 copies inserted independently afterwards. Three more loci (types 2, 3, 4) are only in *R. norvegicus*; the PROLAC type 2c copy is present in two commercial strains and absent in five of seven Sprague-Dawley rats, which the authors use to show that the locus is not fixed (p. 325, p. 326). The closing argument (p. 326) is about 100,000 copies in 3 Myr with a few active sources, and that the polymorphism makes rat IDs useful for rat phylogeny.

**Quotes.**

- "The consensus sequence of the oldest subfamily is identical to the ID region of the rat BC1 RNA gene, suggesting that the BC1 gene has dominated the early amplification of rat ID elements." (p. 322; Abstract)
- "Type 3 and type 4 show a similar age, 2.0 and 1.9 myr, but the different levels of CpG decay, 18.7% and 5.9%, respectively, indicate that type 4 has formed more recently than type 3, on average." (p. 324; Structure and lineage of rat ID subfamilies)
- "most CpG sites of the type 2a members are already saturated with mutations while most CpG sites of the type 4 members are still intact." (p. 325; Structure and lineage of rat ID subfamilies)
- "indicate that the large portion of rat ID elements, about 100,000 copies, has been made within the past three million years." (p. 326; Conclusions)
- "the overall subfamily structure suggests that only a small number of active ID elements are responsible for the large increase of rat ID elements." (p. 326; Conclusions)
- "Thus, it is very likely that the amplification times of one subfamily might overlap with that of the next younger subfamily" (p. 326; Conclusions)

</details>

<hr class="entry-sep" id="src-5">

### Kass, Kim & Deininger (1996). Sporadic amplification of ID elements in rodents. J Mol Evol 42:7-14.

[doi:10.1007/BF00163205](https://doi.org/10.1007/BF00163205) · Read: full text (owner's PDF, BF00163205.pdf)

The ID repeat has very different copy numbers in different rodents. The authors measured ID copy numbers in nine rodents by dot blot (a DNA spot hybridisation) and by screening genomic libraries (deer mouse, gerbil, squirrel). They found about 25,000 copies in deer mouse, 1,500 in gerbil, 60,000 ID or ID-like in squirrel, 150,000 in rat, 4,000 in mouse, 1,000 in hamster, 200 in guinea pig and 200 in nutria. High numbers are scattered across the family tree, not a trend toward the rat, so amplification was sporadic. They also sequenced the BC1 gene (the proposed master) and several ID copies in gerbil, deer mouse and squirrel. Gerbil and deer mouse ID copies match their own BC1 gene, which supports BC1 as master gene. The authors suggest that rare new master genes, or lucky changes in BC1, explain the bursts. They call the copy-number estimates crude.

**For the master-copy model.**

- Copy numbers: deer mouse 25,000 (library screening, 2.7% of plaques, 3.3 kb inserts), gerbil 1,500, squirrel 60,000 (greatly reduced at high stringency, so divergent IDs or an ID-like family), rat 140,000-150,000, mouse 4,000, hamster 1,000, guinea pig and nutria about 200 (p. 7, p. 9, p. 10, Table 1).
- Rat and mouse split about 25 Myr ago, so over 100,000 copies were made in the rat since; hamster and *Peromyscus* split 32 Myr ago, yet *Peromyscus* has more than a ten-fold excess (p. 7, p. 9).
- Deer mouse IDs: about 3.5% divergence at non-CpG sites and over two-thirds of CpG positions mutated, higher than rat IDs; 12 clones sequenced lacked the newest BC1 changes (positions 48, 76, 77), so most IDs were made before those changes arose in BC1 (p. 11).
- BC1 locus is conserved in rodents (one change in the ID part in *P. maniculatus*, none in *P. californicus* or gerbil); the authors read this as selection on a gene that has been "exapted" to a new function (p. 12).
- ID copies can be "fossils" of evolutionary intermediates of the BC1 gene: one squirrel ID copy has one of seven squirrel BC1 variants (1 of 5 covered), and woodchuck IDs show most of them (p. 12).
- Bursts are explained by new highly active master genes, by lucky changes in BC1 raising expression or self-priming, or by unrelated factors such as reverse transcriptase supply; the probability of a new master seems low (p. 12, p. 13).
- Alu comparison: most Alus were made before the major primate radiation and amplification then fell; the recent human/ape HS subfamily has 2 copies in gorilla, 10-100 in chimp, 500-2,000 in human (p. 12, p. 13). No mechanism removing SINEs is known (p. 12).

**⚠ Weaknesses and contradictions.** - The authors call the dot-blot copy numbers "relatively crude"; the squirrel value may include ID-like elements of another SINE family; guinea pig and nutria values drop with stringent washes (p. 9, p. 10). Only one to a few clones per species were sequenced (p. 11).
- The cause of the bursts (new masters versus BC1 changes versus unrelated factors) is left open; no new master was found or tested (p. 12, p. 13). The paper's own Fig. 3 and text show the squirrel ID copy fits only one of the squirrel BC1 changes (p. 11, p. 12).
- No direct contradiction found with Price 2004, Han 2005 or Wacholder 2014 (these deal with Alu and L1). Kim 1994 and Kim and Deininger 1996 agree on the BC1 and second-master picture.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Methods (p. 8). Livers or spleen DNA from rat, mouse, guinea pig, hamster, seven *Peromyscus* species, squirrel, nutria and gerbil. Copy number was measured on a dot blot against plasmid standards with a BC1 probe, using a human single-copy estrogen receptor gene as a loading control, then scaled so that deer mouse equals 25,000, the value confirmed by library screening (p. 8, p. 9, Fig. 1, Table 1). Libraries from squirrel, gerbil and deer mouse were screened with a rat BC1 probe; copy number is the plaque fraction times the average insert size of at least ten clones (p. 8, p. 10). BC1 genes were obtained by PCR from gerbil and *Peromyscus*, and from squirrel brain RNA by RACE; ID copies were sequenced from the libraries (p. 8).

Copy numbers (p. 9-10, Fig. 2). Dot-blot values at two wash stringencies agree for myomorph rodents, while squirrel, guinea pig and nutria drop sharply at high stringency, taken as divergent IDs. Fig. 2 puts the copy numbers on a rodent tree with split times (for example hamster versus deer mouse 32 Myr). The key point is that high and low numbers sit on neighbouring branches (deer mouse versus hamster; squirrel versus guinea pig and nutria), so no gradient toward the rat.

BC1 and ID sequences (p. 11, Figs. 3-5). Regulatory sites (PSE, TATA, A and B boxes) are identical across myomorphs. Variants in the BC1 ID core are subgenus-specific within *Peromyscus* (positions 48, 76, 77; Fig. 4), and *P. californicus* has two forms at position 72, suggesting allelic variation. Guinea pig is highly variable in the 5' region and has a punctuated A-rich region. Deer mouse IDs (Fig. 5) match the *Peromyscus* consensus Pcon and lack the newest BC1 changes; gerbil IDs match gerbil BC1; one squirrel ID has one of five covered squirrel BC1 changes. The discussion (p. 12-13) lays out stochastic events, new masters and BC1 changes, and non-master factors (LINE activity, horizontal transfer, virus infection) as explanations.

**Quotes.**

- "This amplification has been highly sporadic in the order Rodentia and does not follow any phylogenetic trend." (p. 7; Abstract)
- "Correspondence of the consensus sequence of individual ID elements in gerbil and deer mouse further confirms BC1 as a master gene in ID amplification." (p. 7; Abstract)
- "They diverge at about 3.5% of the non-CpG positions and over two-thirds of the CpG positions have mutated." (p. 11; Results, ID Sequence Analysis)
- "These ID copies can actually represent fossils of the various evolutionary intermediates that are formed during the evolution of the BC1 RNA gene" (p. 12; Discussion)
- "These amplifications are easiest to explain by specific stochastic events occurring in those lineages that increased the amplification rate." (p. 12; Discussion)
- "The probability of forming a new SINE master gene, possibly either by gene duplication or retroposition into a new sequence environment that is highly effective at amplifying, seems to be quite low" (p. 12; Discussion)

</details>

<hr class="entry-sep" id="src-6">

### Price AL, Eskin E, Pevzner PA (2004). Whole-genome analysis of Alu repeat elements reveals complex evolutionary history. Genome Res 14:2245-2252.

[doi:10.1101/gr.2693004](https://doi.org/10.1101/gr.2693004) · Read: full text (price_2004_genomeres.txt)

The authors took about 480,000 full-length human Alu copies (genome Build 34, found by BLAST against the AluSx consensus) and wrote a statistical method that splits the whole set into subfamilies without using Repbase as a guide. The method looks for pairs of non-consensus bases that occur together more often than chance. It found 213 subfamilies, against 31 in Repbase. They joined the subfamilies in a minimum spanning tree. Because one source element can give a lineage of several subfamilies on a single path, the number of leaves of the tree is a lower bound on the number of source elements: at least 143 (against 14 from the Repbase tree). They conclude that Alu history is more complex than earlier studies said, and they guess at thousands of source elements. The method has stated blind spots (indels, frequent CpG changes, mosaic copies), so the 143 is a lower bound only. The tree and consensuses of all 213 subfamilies are in an online supplement that was not part of this text.

**For the master-copy model.**

- The paper reports that the old claim of a single master gene "was shown to be incorrect", and that the belief in only a few competent Alus persists (p. 2245).
- A source element that evolves can give a lineage of more than one subfamily, so subfamilies can outnumber source elements. Leaves of the tree = lower bound on source elements: at least 143 for 213 subfamilies, 14 for the 31 Repbase subfamilies (p. 2247).
- The authors conjecture "thousands" of subfamilies and of source elements, still a tiny fraction of the more than 1 million Alus; most Alus are not competent (pp. 2248-2249).
- Short branches suggest many source elements work only briefly, perhaps because CpG mutations or poly-A tail changes remove competence (p. 2249, citing Batzer and Deininger 2002).
- One source can make copies over a long time: older copies with many mutations from the consensus and newer copies with few. This biases any two mutations toward looking linked, by a factor up to 4/3, which they corrected (p. 2250).
- Age scale used: 4 million years per 1% divergence from consensus (p. 2250).

**⚠ Weaknesses and contradictions.** - The 143 is a lower bound that depends on the tree being a minimum spanning tree and on the 213-subfamily split; the authors state that the partition "need not be unique" and that the algorithm cannot find subfamilies defined by indels, frequent CpG changes or values already present elsewhere (p. 2249).
- Only full-length copies were used (about 480,000 of more than 1 million), so truncated copies are not classified (p. 2249).
- "Thousands" of source elements is a conjecture, not a result (p. 2248).
- The age scale (4 My per 1%) is a constant scaling factor, applied to divergence from the subfamily consensus (p. 2250). Conflict with Kapitonov and Jurka 1996 (0.16% per Myr): 4 My per 1% equals 0.25% per Myr, about 1.6 times faster than 0.16% per Myr, so ages from Price would be shorter by that factor (reader's note; the 1996 value is from the task brief, not from this paper).
- Conflict with Shen et al. 1991 and Deininger et al. 1992: Price states that the single-master view was shown incorrect (p. 2245), and that 143 source elements is "much larger than previous studies had indicated" (p. 2248), against "an extremely small group of master genes". The paper cites these two papers' wording but does not discuss their data. Its tree is a path-based bound, not a direct count of active masters at one time (reader's note).
- Xing et al. 2004 (CpG/non-CpG ratio about 6): the paper gives no such ratio. It only excludes CpG mutations. No conflict.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Data and alignment (p. 2249). A BLAST search of Build 34 against the Repbase AluSx consensus (the paper says RepeatMasker would give the same set) gave the Alu copies. Each copy was tabulated by nucleotide at each of the 282 AluSx positions, with insertions kept apart. Copies missing more than 5 bases at either end were dropped, leaving roughly 480,000 full-length elements (of more than 1 million Alus, p. 2245).

Method (pp. 2246-2251). The first test is for over-represented pairs of non-consensus values. For two mutations in a subfamily of N elements, the expected number with both is N1*N2/N. The authors compute a nonparametric tail probability (a hypergeometric-type sum), take the minimum over pairs, apply a Bonferroni correction, and split if the value is below 0.001. Elements are reassigned and consensuses recomputed until stable. Safeguards (p. 2250): a simulated uniform data set gave all P above 1 after Bonferroni; the age effect (up to 4/3) was corrected; indels were excluded and mutations must be at least 10 nt apart; CpG to TpG and CpG to CpA changes (and the reverse) were excluded because CpG sites mutate often and violate independence; mutations to values already in other subfamilies were excluded to avoid assigning Alu-Alu recombinant mosaics; pairs with fewer than 50 shared elements were excluded, giving a minimum subfamily size of 50. Table 1 (p. 2247) is a worked example with the five diagnostic positions of Ya5 (positions 91, 98, 146, 175, 238): k-means with k=2 splits 90/10 on a random mutation at position 2 and misses Ya5, while the pair test finds C at position 1 with A at position 2 at 12 times the expected frequency (0.0068 against 0.024 x 0.023), and a cluster of 0.7% of Alus that is Ya5.

Results (pp. 2247-2248). The pair test gave a scaffold of 60 subfamilies. Mutation rates at each position were then calibrated from the scaffold, relative to the divergence of each subfamily from its consensus, taken as a proxy for age (p. 2251). A second pass with a binomial test for single mutations added 153 subfamilies, 213 in all. Sizes run from about 50 to 60,000 copies, most at least a few hundred; P-values from below 1e-6000 to near 0.001, most below 1e-40. Table 2 lists 12 chosen subfamilies, for example AluSx 39,724 and AluY 27,023 copies; AluY_8 has 107 (p. 2249). The method recovered only 19 of the 31 Repbase subfamilies; the other 12 are minor AluY branches, so 225 subfamilies are known in total (p. 2249).

Tree (pp. 2247, 2250-2251). Subfamilies can be internal nodes of the tree because old copies stay in the genome as a fossil record, so ordinary phylogeny does not apply. The tree is a minimum spanning tree (Kruskal) on Hamming distance between consensuses (CpG transitions ignored, indels penalised), rooted at the subfamily with the highest average divergence. Figure 4 shows the 213-subfamily tree with a timeline using 4 million years per 1% divergence. The paper says Figure 4 has many short, low-copy branches and also many major branches that carried many copies (p. 2248). Figures 3 and 4 are images and were not read as pixels for this block.

**Quotes.**

- "Our evolutionary tree of 213 subfamilies implies that there are at least 143 Alu source elements. In contrast, the evolutionary tree of the 31 subfamilies currently reported in Repbase Update implies the existence of only 14 Alu source elements." (p. 2247; Results)
- "As an Alu source element evolves over time, it may produce a lineage of more than one Alu subfamily (thus the number of Alu subfamilies may exceed the number of Alu source elements)" (p. 2247; Results)
- "The conjecture of a single master gene was shown to be incorrect" (p. 2245; Introduction)
- "We conjecture that there may be thousands of Alu subfamilies, and thousands of Alu source elements." (p. 2248; Discussion)
- "perhaps because mutations to the CpG dinucleotides of an Alu source element, or to its poly-A tail, may eliminate their retrotransposition capability" (p. 2249; Discussion)
- "a single source element might produce copies over a long span of time, thus producing older copies with many mutations from the consensus and newer copies with fewer mutations from the consensus." (p. 2250; Methods)

</details>

<hr class="entry-sep" id="src-7">

### Han, Xing, Wang, Hedges, Garber, Cordaux & Batzer (2005). Under the genomic radar: The Stealth model of Alu amplification. Genome Res 15:655-664.

[doi:10.1101/gr.3492605](https://doi.org/10.1101/gr.3492605) · [PubMed 15867427](https://pubmed.ncbi.nlm.nih.gov/15867427/) · Read: full text (PMC article page)

Alu is the most common short repeat in primates (over 1,000,000 copies in humans). The old "master gene" idea says a few long-lived, highly active copies make almost all new copies. The authors traced one big Alu lineage, AluYb, to test this. They searched the chimpanzee draft genome with a 31-bp probe that includes the AluYb-specific 7-bp duplication and found 12 AluYb elements. They then tested each element by PCR (a copying test for presence or absence) on a panel of primates, and used a "PCR display" method to find more in gorilla, pygmy chimpanzee, orangutan, gibbon and three Old World monkeys. The oldest elements sit at the same place in all apes, so the lineage is 18-25 million years old, yet apes carry only a handful of copies while humans carry about 2000. So the lineage stayed nearly quiet for about 20 million years and then expanded in humans. The authors propose "stealth drivers": low-activity source copies that persist and now and then give rise to short-lived hyperactive copies. The sample is small (12 chimpanzee loci, 5 gorilla loci), and the stealth model is a proposal fitted to this one lineage plus earlier AluYa5 work, not a direct test of which copy is the source.

**Key findings.**

- 12 AluYb elements found in the chimpanzee draft (panTro1): 10 are AluYb8, 2 are not AluYb7/8/9; four AluYb8 loci are chimpanzee-specific, five shared with pygmy chimpanzee, one present in human, chimpanzee and gorilla (p. n/a; Results, AluYb elements in the common chimpanzee genome).
- The Pan2 locus holds an AluYb6 element in all hominoids but an AluSg in green monkey, read as gene conversion after the Old World monkey split and before the hominoid radiation, so 18-25 Myr old; Pan3 is a second gene conversion (2 of 12 loci; converted region as small as 8 bp) (p. n/a; Results).
- Pan4 is the oldest AluYb8 element; the human copy differs from the AluYb8 consensus only by one CpG change at position 5, while chimpanzee and gorilla copies each carry five species-specific changes; three more human AluYb8 copies are 100% identical to it (p. n/a; Results; Discussion).
- Age of chimpanzee-specific AluYb8 about 2.5 Myr (non-CpG 2.48 +/- 2.03; CpG 2.42 +/- 2.55 Myr), using 0.0015 per site per Myr (non-CpG) and 0.0090 (CpG) (p. n/a; Results, Age estimates).
- Median-joining network of 36 human AluYb elements plus the Yb7, Yb8, Yb9 consensuses puts AluYb8 in the center with nine direct branches (four each for Yb7 and Yb9); 72% of the 36 are closer to Yb8 (p. n/a; Results, Phylogenetic analysis).
- Proposed "stealth driver" model: low-activity sources keep the lineage alive and occasionally yield hyperactive daughters that act as masters; about 15% of recent human subfamily members are secondary masters (p. n/a; Discussion).

**⚠ Weaknesses and contradictions.** - Page numbers are not marked in the PMC text, so locations are given by section (reader's note).
- Small data set: 12 chimpanzee loci, 5 gorilla elements, about 60% display coverage; the authors say the gene conversion rate (2/12) may reflect sample size (Results).
- The stealth driver itself is not identified; Pan4 is a candidate chosen on three indirect points, and the text says why it would not be a driver in chimpanzee and gorilla is "unclear" (Discussion).
- Conflicts with Shen et al. 1991 and Deininger et al. 1992 (one or very few long-lived masters): Han et al. say the AluYb history differs from the classic master gene model (Discussion). Price et al. 2004 and Cordaux et al. 2004, cited in this paper, also argue for many sources.
- The dating uses a neutral rate of 0.0015 per site per Myr; CpG-based and non-CpG-based ages agree only within large standard deviations (Results).

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Material and methods. The chimpanzee draft (panTro1, Nov. 2003) was screened by BLAST with the 31-bp oligo TGCGCCACTGCAGTCCGCAGTCCGGCCTGGG, which spans the AluYb duplication. Hits were extracted with 1000 bp of flank on each side, annotated with RepeatMasker, and PCR primers were designed with Primer3 (Table 1 lists primers, annealing temperatures and filled/empty product sizes for 18 loci). Presence or absence was tested on a primate panel (human HeLa, common chimpanzee, pygmy chimpanzee, gorilla, orangutan, siamang, gibbon, green monkey, owl monkey) and on 12 unrelated common chimpanzees. A modified Alu PCR display (NdeI or MseI digestion, an AluYb-specific primer, at least 72 clones per species) was used to find elements not in any draft genome; for the common chimpanzee it recovered 7 of the 12 known elements, so about 60% coverage. All filled amplicons were cloned and sequenced; GenBank AY791249-AY791290.

Results. Table 2 shows the panel results. Three chimpanzee loci are polymorphic in the chimpanzee panel. Pan1 shows an AluYb8 inserted next to an AluSx, later turned into a hybrid element by recombination in common chimpanzee. PCR display found one pygmy-specific and five gorilla-specific AluYb8 insertions, one gibbon locus (Pan2), nothing in orangutan, and nothing in three Old World monkeys. The authors infer a copy number about two orders of magnitude lower in chimpanzee and gorilla than in human and about 1.5 fixed copies per Myr in chimpanzee until the human expansion in the past 3-4 Myr. For gorilla, five elements gave age estimates of 1.10 +/- 1.51 (non-CpG) and 3.86 +/- 3.66 Myr (CpG).

Discussion. The Pan4 element is proposed as a recent stealth driver in humans (oldest, one mutation in about 7 Myr, three identical copies) but not in chimpanzee and gorilla, where it has five mutations and no other element shares them. Reasons given for sudden expansion: escape of active daughters from selection under bottlenecks, chance production of active daughters, changes in L1 machinery, or less likely host-defense failure. The authors point to similar patterns for the rodent ID SINE and the Lx LINE and add that the amplification peak of Alu was about 30 Mya, with at least 5000 human-specific Alus since the human-chimpanzee split. Fig. 6 is the schematic of the AluYb history; Fig. 5 is the network.

**Quotes.**

- "the AluYb lineage originated 18–25 million years ago" (p. n/a; Abstract)
- "the history of the AluYb lineage is characterized by ∼20 million years of retrotranspositional quiescence preceding a major expansion in the human genome within the past few million years" (p. n/a; Abstract)
- "stealth drivers are not responsible for generating the majority of new Alu copies, but rather for maintaining genomic retrotransposition capacity over extended periods of time." (p. n/a; Discussion, stealth driver model)
- "the Pan4 AluYb8 element in the human genome only has one CpG mutation (G→A) at position #5" (p. n/a; Results)
- "the overall gene conversion rate (2/12) we observed here seems to be much higher than in previous studies" (p. n/a; Results)
- "recently integrated human Alu subfamilies typically contain ∼15% of such secondary master genes, in addition to the primary subfamily master gene" (p. n/a; Discussion)

</details>

<hr class="entry-sep" id="src-8">

### Bennett EA, Keller H, Mills RE, Schmidt S, Moran JV, Weichenrieder O, Devine SE (2008). Active Alu retrotransposons in the human genome. Genome Res 18:1875-1883.

[doi:10.1101/gr.081737.108](https://doi.org/10.1101/gr.081737.108) · Read: full text (1875.txt)

The authors built a database of 850,044 full-length human Alu copies from the reference genome (hg18) and assigned each to a subfamily. They cloned 89 copies (8 AluJ, 27 AluS, 54 AluY) plus resurrected consensus elements, and tested each in a plasmid assay in HeLa cells, where an Alu with a marked neo gene is mobilised by L1 ORF2 protein. All consensus copies tested were active, activity fell as copies diverged, and no copy below 90% identity to consensus was active. No AluJ copy was active, but a resurrected consensus AluJo and AluSx were highly active, so the old lineages died of sequence decay and not because the consensus was bad. From the activity-versus-divergence data they estimate at least 852 consensus copies and up to 1836 "hot" copies in the genome, so thousands of potentially active cores. They also show that Alu RNA must bind the SRP9/14 protein to be mobilised. The assay works with plasmid copies without genomic flanks, so it counts potential and not real sources; the sample behind the estimate is 33 copies.

**For the master-copy model.**

- The AluJ lineage has 163,368 full-length copies, none with the consensus sequence; the average copy has 52 changes from the AluJo/AluJb consensus (18.6% variation) and none of 8 tested AluJ copies was active (p. 1875).
- AluS (551,383 full-length copies): 4 of 16 tested copies active. AluY: all major subfamilies active; 134,441 of 135,293 (99.4%) AluY copies differ from consensus (p. 1876).
- A resurrected consensus AluJo and a consensus AluSx were highly active, which supports a model of sequence decay: damage accumulated faster than active copies were replaced by new insertions (p. 1876).
- No element below 10% variation from consensus (about 28 changes) was active (Fig. 1 legend, p. 1876); all copies identical to consensus are predicted active, 852 in the genome; estimate of "hot" copies up to 1836, moderate 10,535, low 36,664 (p. 1877). A second method (124 conserved positions) found 3437 copies with all 124 conserved and 12,431 with up to two changes, none of them AluJ (pp. 1877-1878).
- Of the functional cores, 6-20% would sit in permissive genomic sites, from the earlier Cordaux et al. estimate for AluY (p. 1880).

**⚠ Weaknesses and contradictions.** - The activity assay is a plasmid test with a 7SL enhancer and a constant tail; flanks, methylation, tail length and germ-cell expression are not tested, so the counts are of potential activity (p. 1879-1880). The authors call their estimate "liberal" (p. 1877).
- The model rests on 33 unbiased copies in four bins, so the bin percentages are coarse (p. 1878, Fig. 3).
- AluJ copies are inactive in the assay (8 tested), but the consensus AluJo is highly active: the lineage's loss is attributed to sequence decay, an inference from the data (p. 1876).
- Conflict with Deininger et al. 1992 ("an extremely small group of master genes"): the paper reports at least 852 intact consensus copies and likely thousands of potentially active copies (p. 1877). After the authors' own 6-20% adjustment for permissive sites, the active pool would still be of the order of tens to thousands, depending on which base number is used (reader's note, arithmetic on 852 and 12,431). This counts potential, not realized sources; the paper gives no count of realized sources. The conflict with the 'few masters' view is real for potential activity, not shown for actual masters.
- Conflict with Price et al. 2004: not a contradiction (143 is a lower bound on sources over time; this paper counts potentially active copies now), but the two numbers measure different things.
- Kapitonov and Jurka 1996 (0.16% per Myr): this paper gives lineage ages (AluJ 65 My, AluS 30 My) and divergences (AluJ 18.6%) but no rate. A rate from these figures is the reader's note: 18.6%/65 My is about 0.29% per Myr, and mixes divergence from consensus with lineage age. No direct conflict testable here.
- Xing et al. 2004 (CpG ratio about 6): this paper has no CpG ratio. None found.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Database and classification (p. 1880). Alu positions were taken from the UCSC RepeatMasker track; copies with core above 268 bp were treated as full length. They were reclassified by an in-house program (CAlu) against Repbase v21 subfamily profiles using ClustalW, and positional changes against AluY, AluSz and AluJo ancestors were compared with a library of diagnostic changes.

Mobilization results (pp. 1875-1877). Figure 1 plots all 850,044 copies by number of changes against copy number, with the 89 tested copies marked. The AluJ lineage is 65 million years old and is thought to be extinct; the AluS lineage is 30 million years old. Some AluS copies were at least as active as consensus AluSx and AluYa5. AluYa5, AluYb8 and AluYd8 consensus elements were the most active; the higher activity of Ya5 and Yb8 may explain why 58.3% of polymorphic Alus belong to these two (citing Wang et al. 2006). Polymorphic AluY copies, that is recent inserts, were generally robust; randomly chosen AluY copies with mutations were often weak or inactive, but some copies with up to 7.4% variation were active. Subfamily status largely dictates activity, but other factors act too (p. 1876).

Estimates (pp. 1877-1878). Figure 3 uses 33 non-polymorphic copies in four bins of identity to consensus (96.8-100%, 93.4-96.7%, 90-93.3%, below 89.9%); "active" means more than 5% of AluYa5 activity. The percent active per bin was scaled to genome copy numbers. For comparison, 80-100 human L1 copies are active in similar assays. The authors say the estimate is "liberal" because flanks, methylation and expression in germ cells are not tested (p. 1879). SRP9/14 (p. 1878): a G25C change in the left monomer lowers binding about 50-fold in 7SL and drops AluYa5 mobilization to 12% of wild type; the right-monomer change G159C has a smaller effect; the double mutant is severely reduced. Binding affinity falls sharply at the AluJ to AluS transition and stays low in AluY. The authors suggest this gave AluS an advantage over AluJ (p. 1880).

Poly(A) (p. 1880). A constant poly(A) tail length was used in the assays, so tail length differences were not tested; the paper notes that tail length influences retrotransposition, citing Roy-Engel et al. 2002 and Dewannieux and Heidmann 2005. Methods: HeLa cells; triplicate transfections; 14 days of G418 selection; colony counts normalised to AluYa5; statistics by SAS PROC MIXED (p. 1881).

**Quotes.**

- "our database contains 163,368 full-length AluJ elements but completely lacks intact AluJ copies with consensus AluJ sequences" (p. 1875; Results)
- "the AluJ lineage has degraded to the point where the average copy has 52 changes relative to the 280-bp AluJo and AluJb consensus sequences (equivalent to 18.6% sequence variation)" (p. 1875; Results)
- "Overall, our data indicate that the subfamily status of a given Alu copy largely dictates its mobilization capacity" (p. 1876; Results)
- "the pool of potentially active Alu copies in the reference genome includes at least 852 consensus copies and is likely to include thousands of copies." (p. 1877; Results)
- "Batzer and colleagues reported that between 6% and 20% of a given AluY subfamily's copies are capable of serving as source genes" (p. 1880; Discussion)
- "our assay does not evaluate differences in poly(A) tail length (a constant poly(A) tail length was used)" (p. 1880; Discussion)

</details>

<hr class="entry-sep" id="src-9">

### Deininger P (2011). Alu elements: know the SINEs. Genome Biol 12:236.

[doi:10.1186/gb-2011-12-12-236](https://doi.org/10.1186/gb-2011-12-12-236) · Read: full text (Europe PMC PMC3334610)

This is a review, not a new data set. It describes the Alu element (about 280 bases, two diverged monomers from 7SL RNA, with an A-rich tail), over 1 million copies, about 11 % of the human genome. Alu copies depend on the LINE-1 protein ORF2p to copy themselves. The review explains why only a handful of the million copies can still amplify. It lists how an active copy decays after insertion: the A-tail shrinks and picks up mutations, then the body picks up CpG mutations, then other mutations. It describes the succession of subfamilies J, then S, then Y, each active because of very few source ("master") loci, and gives lineage-specific insertion counts for chimpanzee, human, macaque and orangutan. The rest covers recombination, human polymorphism and disease, somatic insertion, Alu in RNAs and gene regulation.

**For the master-copy model.**

- Only a handful of more than 1 million Alu copies can amplify; factors listed: flanking sequence and epigenetics at the locus, length of the unique 3' region, length and purity of the A-tail, and divergence of the body (Alu structure and amplification mechanism; Figure 2).
- Decay order after insertion: A-tails shrink rapidly and get interrupted by non-A bases, then the body gets CpG mutations first, then other random mutations; this explains few active "master" or "source" copies (Alu structure and amplification mechanism).
- Subfamily succession: J earliest, then S (Sx, Sq, Sp, Sc), then Y (Ya5 and Yb8 dominating in humans); a very limited number of source loci gives a limited, homogeneous set of active subfamilies at any time; amplification peaked with the S subfamilies (Alu elements and genome evolution).
- Lineage-specific insertions since the human-chimp split (about 6 My): about 2,400 chimp and 5,000 human; 110,000 in rhesus macaque (measured over a longer time); about 250 in orangutan in 12 My, while L1 shows no such difference, so source-element changes are suspected (Alu elements and genome evolution).
- The A-tail is encoded at each locus, not added by polyadenylation as in L1, so tails shrink and mutate locus by locus (Alu structure and amplification mechanism); Alu is about 25 % of genomic methylation, and methylated CpGs mutate to TpG, so CpG density is highest in young elements (Alu elements and gene regulation).

**⚠ Weaknesses and contradictions.** A review: numbers are taken from cited studies, none re-derived; the decay order (tail, then CpG, then random) is stated as "will" without data in this paper. Macaque and human/chimp insertion counts cover different time spans, which the author admits cannot be compared (Alu elements and genome evolution). No CpG-to-non-CpG ratio is given, so the Xing 2004 (about 6) versus Batzer and Deininger 2002 (about tenfold) difference cannot be checked here. The paper says "a very limited number of source, or master, Alu loci" and "relatively few polymorphic elements", which agrees with Price 2004 (at least 143 sources) in spirit but gives no number; it does not mention the single-master conjecture being disproved, while citing Shen 1991 only in a reference. Direct conflict: none found.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

The review is organised in sections on structure and mechanism (target-primed reverse transcription, Fig. 1), genome evolution (Fig. 3 shows Alu density per megabase and lineage-specific insertions across primates), human diversity (about one new Alu insert per 20 births; about 800 polymorphic Alus between two genomes; Table 1 lists disease insertions, mostly Ya5, Yb8, Yc1), somatic insertion, Alu in RNA, and gene regulation. A recurring methodological point is that most "Alu RNA" signals are Alu inside Pol II transcripts; Pol III Alu RNA is rare (about 100 molecules per HeLa cell).

The author attributes species-specific differences in insertion rate to bottlenecks at speciation that fix different numbers or activity of source elements. No quantitative copy-population model is fitted. The review cites Shen et al. 1991 for the master-gene idea and the Deininger 1995 chapter "SINE master genes and population biology".

**Quotes.**

- "Only a handful of the greater than 1 million genomic Alu elements can amplify" (Alu structure and amplification mechanism)
- "Different periods of evolutionary history have given rise to different subfamilies of Alu elements with a very limited and homogeneous group of subfamilies active in any given species because of a very limited number of source, or master, Alu loci" (Alu elements and genome evolution)
- "The most rapid change will be that the long, relatively unstable A-tails will shrink rapidly" (Alu structure and amplification mechanism)
- "Alu elements encode the A-tail separately at each locus rather than through post-transcriptional polyadenylation, as with L1." (Alu structure and amplification mechanism)
- "Because methylated CpGs readily mutate to TpG, the higher density of methylation occurs in the younger elements." (Alu elements and gene regulation)
- "The orangutan has only acquired approximately 250 lineage-specific insertions in the last 12 million years" (Alu elements and genome evolution)

</details>

<hr class="entry-sep" id="src-10">

### Cordaux & Batzer (2009). The impact of retrotransposons on human genome evolution. Nat Rev Genet 10:691-703.

[doi:10.1038/nrg2640](https://doi.org/10.1038/nrg2640) · [PubMed 19763152](https://pubmed.ncbi.nlm.nih.gov/19763152/) · Read: full text (PMC article page)

This is a review of the three non-LTR retrotransposons (jumping DNA that copies through RNA) that are active in humans: L1, Alu and SVA. Together they make about one third of the human genome. The authors first describe each element (L1 about 6 kb, over 500,000 copies; Alu about 300 bp, over 1 million copies; SVA about 2 kb, about 3,000 copies), and then how they spread. For this topic the key section is "Subfamily structure and source elements": subfamilies arise one after another from a few source copies, the master gene model, which has been refined with counts of active sources. The review also covers the "stealth driver" idea, amplification rates, and the many effects of insertions on the genome (mutations, double-strand breaks, microsatellites, gene conversion, deletions, new genes, gene expression). Only the part on sources and subfamilies is central for the master-copy question. As a review, it reports other people's numbers; they are not re-checked here.

**Key findings.**

- More than 200 Alu subfamilies are recognized, but only six SVA subfamilies; subfamily-defining changes accumulate hierarchically, so subfamilies form a linear sequence rather than independent branches (p. n/a; Subfamily structure and source elements).
- Alu analysis suggested at least 143 source elements; an average human genome carries 80-100 retrotransposition-competent L1 copies, six "hot" L1s probably give most L1 activity, all in L1-Ta (p. n/a; same section).
- Human-specific Alu subfamilies typically hold about 15% secondary source elements that gave about 30% of subfamily members besides a main master, so hundreds of active Alu core sequences may exist (p. n/a; same section).
- Alu Yb lineage: origin 18-25 My ago, about 2,000 human copies, only a handful in other hominoids, quiet 15-20 My: long-lived low-activity sources may be "stealth drivers" (p. n/a; Stealth drivers and long-term evolution).
- Alu activity is lost when copies reach about 10% divergence from the subfamily consensus; Alu insertion rate about one per 20 births, L1 one per 20 or one per 200 births (two methods), SVA one per 900 (p. n/a; Box 2; Amplification rates).
- Gene conversion can inactivate or resurrect Alu copies; the master of Alu Yh3a3 was inactivated by gene conversion in humans (p. n/a; Gene conversion).

**⚠ Weaknesses and contradictions.** - Page numbers are not marked in the PMC text (author manuscript), so locations are by section (reader's note).
- Secondary review: source counts (143 Alu, 80-100 L1) come from other studies (refs 22, 36, 39-41 in the paper) and depend on their methods; the text does not give those methods.
- The review itself notes that the L1 rate differs by tenfold between two methods (one per 20 births versus one per 200) and offers three possible reasons without choosing (Amplification rates).
- Conflict with Shen et al. 1991 and Deininger et al. 1992: they favored one master or a very small group; this review states at least 143 Alu sources and says there may be hundreds of active Alu core sequences (Subfamily structure). The review cites the master gene model as refined, not refuted.
- The stealth driver idea rests on one lineage (Alu Yb, Han et al. 2005) and is stated as "may act"; it is not tested for other SINEs.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

The review has four parts: element structure and the retrotransposition cycle (Box 1, target-primed reverse transcription), evolutionary dynamics, impact on genome structure, and impact on gene expression. Element facts: L1 is autonomous (ORF1, ORF2, internal Pol II promoter), with fewer than 100 intact copies among more than 500,000. Alu is a dimer of two 7SL-derived monomers with an internal Pol III promoter (A and B boxes), has no coding capacity, and uses L1 proteins (the "parasite's parasite"). SVA is a composite element with an Alu-like part, about 3,000 copies, active over about 25 My of hominoid evolution.

Source elements and master gene model (central part). The model is presented as the explanation of sequential subfamilies: only a few "source" or "master" elements drive retrotransposition. Refinements: at least 143 Alu sources (from more than 200 subfamilies), 80-100 competent L1s with 6 hot ones, and a network analysis that adds secondary sources. Box 2 lists factors that limit activity: promoter and SRP9/14 binding motifs lost by mutation, CpG decay, divergence near 10%, poly-A tail length, insertion site, and host defenses (methylation, APOBEC3, premature polyadenylation of L1).

Amplification rates over time are not uniform: most Alus were inserted by about 40 My ago, at a peak of about one new Alu per birth, and L1 subfamilies were most prolific 12-40 My ago. Since the human-chimpanzee split (about 6 My) the human genome gained about 2,000 L1, 7,000 Alu and 1,000 SVA copies (more than 8 Mb). The remainder of the review, on insertion mutagenesis (about 0.3% of human mutations), double-strand breaks, microsatellites (about 20% of microsatellites shared by human and chimpanzee lie in Alus), deletions, transduction, exonization and regulation, is not specific to master copies.

**Quotes.**

- "Analysis of the >200 Alu subfamilies in the human genome suggested the existence of at least 143 Alu source elements" (p. n/a; Subfamily structure and source elements)
- "an average human genome carries 80-100 retrotransposition-competent L1 copies, six of which (hot L1s) are probably responsible for the bulk of L1 retrotransposition" (p. n/a; Subfamily structure and source elements)
- "human-specific Alu subfamilies typically contain ~15% of secondary source elements that contributed ~30% of subfamily members, in addition to a main master element" (p. n/a; Subfamily structure and source elements)
- "the Alu Yb lineage remained in the genome with no or little retrotransposition for 15-20 My, while preserving the ability to generate a high number of new copies in a species-specific manner" (p. n/a; Stealth drivers and long-term evolution)
- "it has been estimated that when an Alu copy reaches ~10% divergence from its subfamily consensus sequence, the likelihood that it continues to be active is remote" (p. n/a; Box 2)
- "the master element of the Alu Yh3a3 subfamily has been inactivated by gene conversion in humans" (p. n/a; Gene conversion)

</details>

<hr class="entry-sep" id="src-11">

### Batzer & Deininger (2002). Alu repeats and human genomic diversity. Nat Rev Genet 3:370-379.

[doi:10.1038/nrg798](https://doi.org/10.1038/nrg798) · Read: full text (owner's PDF, nrg798.pdf)

This is a review of what is known about Alu elements. Alus came from the 7SL RNA gene and have amplified in the last 65 million years to more than 1.1 million copies (over 10% of the human genome). The review covers the master-gene model (few source genes, subfamilies defined by diagnostic mutations that are inherited by their copies), the falling amplification rate, young human Alu subfamilies (about 5,000 elements), and Alu insertion polymorphism as a population marker. It also discusses the fast decay of CpG sites, the decay of A-rich tails into microsatellites, and gene conversion between Alus, giving published rates that differ strongly between studies. The numbers come from earlier papers by the same group and the human draft genome. The authors admit that the gene conversion level and its causes are not settled.

**For the master-copy model.**

- Only a few Alus are retrotransposition-competent master/source genes; "most new Alu copies are, by definition, non-functional fossil relics"; the A-tail and CpG decay are named as ways that single copies lose activity, so copies rarely act as long-lived drivers (p. 372).
- Amplification rate: about one new insertion per primate birth early, about 1 in 200 births now (at least two orders of magnitude lower); most Alus duplicated more than 40 Mya (p. 372).
- Subfamily structure: younger subfamilies carry all mutations of ancestors plus extra diagnostics (Ya5 five, Yb8 eight); older subfamilies up to 20% pairwise divergence, young ones as little as 0.1% (p. 372). Copy numbers in Fig. 2/3: Y >200,000; Sg1 40,000; Sx and J >850,000; Ya5 2,640; Yb8 1,852; Yc1 381; Yb9 79; Ya5a2 35 (p. 373-374).
- Young subfamilies: ~5,000 elements inserted in 4-6 Myr since the African ape split; ~25% (~1,200) are polymorphic for presence; they are ~0.5% of Alus (p. 373).
- CpG: about 24 CpGs per new element, about tenfold higher mutation rate, roughly half of SNPs in young Alus at CpG; one-third of human CpGs are in Alus (p. 376-377).
- Microsatellites: more than 25% of simple sequence repeats in primates are associated with Alus; the 2 A-rich regions give at least 2.2 million potential sites; an Alu middle A-rich region in frataxin gives a GAA expansion (p. 376).
- Gene conversion: tracts of 50-100 bp changing 1-2 diagnostics; ~20% of Ya5 converted toward Y over a few Myr, versus ~1% over 5-10 Myr for conversion of older Alus toward Ya5/Yb9 (p. 376-377). Higher divergence (about 15-20%) reduces recombination (p. 374).

**⚠ Weaknesses and contradictions.** - Review: numbers are taken from earlier papers; the authors admit that no large-scale study has addressed gene conversion systematically, that 20% versus 1% conversion could reflect copy number or mismatch and cannot be separated, and that detection limits may underestimate conversion (p. 376-377).
- The "approximately tenfold higher mutation rate" at CpG (p. 376) is given without a measured value here; Xing et al. 2004 (not read by me, per coordinator's note) measures a CpG/non-CpG ratio of about 6 for AluY/AluS and a non-CpG rate of 0.0015 per site per Myr, which conflicts with the tenfold figure.
- The statement that a "few" Alus are masters (p. 372) is based on earlier subfamily work; Price 2004 (coordinator's note, not read by me) infers at least 143 source elements, which would be a conflict with a "few master genes" picture if "few" means a handful.
- Wacholder 2014 (not read by me) says using a subfamily consensus as the single source overestimates substitution rates and divergence times; this paper gives ages only qualitatively (Fig. 2) so there is no direct conflict, but it describes Kapitonov and Jurka-type dating in the same literature.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

The review begins with the history and structure of Alu (about 300 bp, bipartite, 7SL-derived, 31-bp insertion in the right half, A and B boxes, A5TACA6 middle region, 3' A-rich tail, direct repeats; Box 1, p. 370-371) and the retrotransposition mechanism (Pol III transcript, target-primed reverse transcription, LINE enzymes). It then explains subfamily structure: only a few elements are competent source genes, the promoter is not sufficient for transcription in vivo, copies carry 24 or more CpG, and the A-tail decay gives a second route to quiescence (p. 372). Fig. 1 aligns the Sx consensus with Sg, Y, Ya5, Ya8 and Yb8, showing the stepwise (hierarchical) mutations (p. 372).

The sections on amplification and young subfamilies give the rate history and the Fig. 2/3 copy numbers (Y >200,000, Sg1 40,000, Sx and J >850,000, Ya5 2,640, Yb8 1,852, Yb9 79, Ya5a2 35, Yc1 381) with the proportion of insertion polymorphism per subfamily (Ya5a2 80%, Ya8 53%, Yc2 38%, Ya5 25%, Yc1 25%, Yb9 23%, Yb8 20%) and a time scale with monomeric phase and dimeric phase at about 55 Mya (p. 373-374). Alu insertion polymorphisms are presented as identical-by-descent markers with known ancestral state (absence) (p. 373-374). Later sections cover insertion mutations (about 0.1% of genetic disorders), Alu-mediated recombination (about 0.3% of genetic diseases; recombination depends on length of uninterrupted identity, so CpG decay can protect against it) and gene expression (p. 374-377).

The sections that matter for the master-copy model are "Alu elements and simple sequence repeats" and "Alu elements and SNPs" (p. 375-377): the two A-rich regions give microsatellite seeds (citing Arcot 1995), and the gene conversion paragraph gives the 20% and 1% figures, the 50-100 bp tract length and a suggestion that conversion could be a second pathway of mobilization (like Tf2 in yeast), which does not change Alu copy number but changes subfamily copy numbers (p. 377).

**Quotes.**

- "Early in primate evolution, there was approximately one new Alu insertion in every primate birth. By contrast, the current rate of Alu amplification is estimated to be of the order of one Alu insertion in every 200 births" (p. 372; Alu amplification rate)
- "individual Alu repeats seem to have very little chance of acting as long-lived amplification drivers for the expansion of Alu-element copy number" (p. 372; Alu source genes and subfamily structure)
- "the high incidence of CpG dinucleotides in new Alu inserts predisposes them to an approximately tenfold higher mutation rate" (p. 376; Alu elements and SNPs)
- "More than 25% of all the simple sequence repeats in primate genomes, including microsatellites, are associated with Alu elements" (p. 376; Alu elements and simple sequence repeats)
- "In the case of relatively recently inserted Ya5 elements that were converted to the older and much higher copy number Alu Y subfamily, a conversion frequency of ~20% was observed over a few million years" (p. 376; Alu elements and SNPs)
- "Although such a process will not influence the copy number of Alu elements, it can alter the copy number of specific subfamilies" (p. 377; Alu elements and SNPs)

</details>

<hr class="entry-sep" id="src-12">

### Levy, Knisbacher, Levanon & Havlin (2017). Integrating networks and comparative genomics reveals retroelement proliferation dynamics in hominid genomes. Sci Adv 3:e1701256.

[doi:10.1126/sciadv.1701256](https://doi.org/10.1126/sciadv.1701256) · Read: full text (owner's PDF, sciadv.1701256.pdf); page numbers below are the "N of 13" article pages.

The authors study SVA, a young composite repeat (SINE-VNTR-Alu) of apes, which is not a pure SINE but contains an Alu-like part. They took SVA copies from four ape genomes (2638 human, 2523 chimp, 2333 gorilla, 1695 orangutan) and built "similarity networks": each copy is a point and the link strength is the BLAST score (a sequence match score) between two copies. Groups of tightly linked copies ("communities") match the known RepeatMasker subfamilies with 97.6% precision in human and 99.0% in chimp, and the largest human subfamily (SVA_D) splits into six. They estimate how recent a community is from the identity of each copy to its closest relative. They check the age estimates with embryo RNA data and with 818 new human SVA insertions from 2422 genomes. By comparing orthologous insertions (same place in different species) they find two SVA copies, in the CABIN1 and NPLOC4 genes, that look like old master copies. They stress that the masters and active communities are predictions.

**For the master-copy model.**

- A new copy is identical to its source at insertion and then accumulates random mutations, so young communities are tightly linked and the median identity to the closest relative serves as a proxy for activity time; the authors call this "not exact" (p. 3, p. 4).
- Each community is read as a burst of activity of one source element or a set of similar active sources; most SVAs are inactive because of truncation or post-insertion decay (p. 4).
- Network expansion is linear for communities A to D, and one community (SVA_D1) spawns several others in human, chimp and gorilla (p. 3).
- Active communities: human SVA_E, SVA_F and a novel SVA_D6; two to four active communities per non-human hominid; SVA_F has 6 large cliques (max 33 identical copies), SVA_E 5 (max 5); the youngest D1 subcommunity (D1d) gives 50% of D1 expression and most D1 human insertions (p. 4, p. 5, p. 6).
- Linear order of subfamilies A to D suggests a single master element active over a long period; only two orthologous pairs (CABIN1 and NPLOC4; human SVA_D1a, orangutan SVA_A2_Pa or SVA_A) fit; one is the most probable master behind subfamilies B, C and D in the common ancestor of hominins (p. 6, p. 7).
- Shared (old) elements in young communities are the best candidates for their founders; the CABIN1 and NPLOC4 copies are said to be only examples of a larger set of master elements, and are reverse-oriented in housekeeping genes (p. 6, p. 8).
- Consensus divergence is the routine age measure, but maximal pairwise similarity and cliques find the youngest elements, which are not always closest to the consensus (p. 8). CpG decay is not analysed.

**⚠ Weaknesses and contradictions.** - SVA is a young composite element in four ape genomes, so transfer to older pure SINE families is untested; the Alu analysis is called "preliminary" (p. 8). The master inference rests on only two ortholog pairs and is "tentative" (p. 6, p. 7); a single orthologous copy that differs between species could also arise by other routes (the authors favor the master explanation).
- Activity times come from sequence identity and are called "not exact" (p. 4); assembly gaps and merged fragments in non-human genomes add error (p. 8, p. 9). The linear A to D series assumes a single long-lived master, which the paper itself treats as a hypothesis ("could be").
- Possible tension with Price 2004 and Wacholder 2014 (many source elements, more than subfamilies): Levy also finds several parallel active communities per genome and says the two copies are examples of a larger set of masters (p. 8), so the conflict is partial; no direct contradiction found. Han 2005 stealth drivers are not tested here.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Data and network (p. 1-3, p. 8-9). SVA copies came from the UCSC RepeatMasker table for hg19, panTro3, gorGor3 and ponAbe2; fragmented copies were merged into full-length elements by rules (merge within 500 bp, add 5' hexamer simple repeats, bridge assembly gaps in the VNTR). Only the ~500-bp SINE-R region (and the ~360-bp Alu part for checking) was aligned, because the VNTR is repetitive and length-biased. Pairwise BLAST bit scores form a weighted network: in the human SINE network 510,045 links, about 15% of 3,478,293 possible (p. 2). Weak links were removed per node (keeping the strongest 25%, Pr = 0.25), and extremal optimisation community detection was run 100 times with a bootstrap threshold q = 0.8; about 1.8% of human nodes are "unstable" and sit between communities (p. 3, p. 9).

Results on subfamilies (p. 3, Figs. 1-2). Communities agree with RepeatMasker SVA_A to SVA_F with 97.61% precision in human and 98.99% in chimp, and a second algorithm (Bornholdt) agrees. SVA_D (the largest, 809 elements in D1; 39-84 in the others) splits into D1 to D6, with distinct consensus sequences in a neighbour-joining tree. Comparative genomics (liftover across the four genomes) tells shared (ancient) elements from species-specific ones; Edmonds' optimum branching on community similarity gives the order of spawning (p. 3, p. 10). Community activity is dated by the median of maximal identity to the closest relative (Fig. 2 I-L), which correlates with the share of ancient shared elements (r = 0.924) (p. 4).

Validation (p. 5-6, Fig. 3). Single-cell RNA data from human embryos show SVA expression jumping at the eight-cell stage and peaking at the morula; SVA_D1, an old community, gives the most expression, and its youngest subcommunity D1d gives half of it. Whole-genome data of 2422 people carry 818 SVA insertions; SVA_E and SVA_F are the most active, then D1, mostly D1d (p. 6). Master search (p. 6-7, Figs. 4-5): an all-hominid network (8488 of 9184 elements in communities of 20 or more) links species; two orthologs in CABIN1 and NPLOC4 are in SVA_A-like communities in orangutan but in SVA_D1a in human, with a 16-bp deletion separating them, and are absent in gibbon (p. 7, p. 8). Methods for the 818 insertions use discordant read pairs with reads mapped to a single community (p. 10-11).

**Quotes.**

- "The RE replication mechanism is such that a new RE is identical to its source element upon insertion. Over time, the new insertion accumulates mutations, as do all genomic sequences, which diverge it from its progenitor." (p. 3; Results)
- "most SVAs in the genome are inactive due to truncation upon initial insertion or post-insertion degeneration, and only a limited set of source elements continues to be capable of mobilization." (p. 4; Results)
- "In essence, each community in the RE networks resembles a burst of activity of an individual or set of similar active source elements." (p. 4; Results)
- "These shared elements most probably contain the founders of their entire respective communities." (p. 6; Results)
- "SVA behind the formation of subfamilies B, C, and D in the common ancestor of hominins" (p. 7; Results)
- "These elements are intriguing examples, but they are only representatives of an entire set of master elements that can be identified in the cross-hominid network." (p. 8; Discussion)

</details>

<hr class="entry-sep" id="src-13">

### Smit & Riggs (1995). MIRs are classic, tRNA-derived SINEs that amplified before the mammalian radiation. Nucleic Acids Res 23:98-102.

[doi:10.1093/nar/23.1.98](https://doi.org/10.1093/nar/23.1.98) · Read: full text (owner's PDF, nar00001-0119.pdf)

MIR is an old interspersed repeat found in all mammals, including marsupials. Earlier work saw only a 70-bp piece of it and said it was not a normal SINE. The authors screened GenBank for it, aligned over 80 sequences and built a 260-bp consensus. This consensus has the A and B boxes (internal promoter signals) and an A/T-rich tail, and the front part looks like a tRNA, so MIR is a classic tRNA-derived SINE. Copies are 25-35% diverged from the consensus and sit at the same places in different mammals, so they spread before the mammalian radiation. By counting MIRs in 670 kb of human sequence they estimate about 300,000 MIR copies (1-2% of human DNA) and 100,000 copies of a second old repeat, MIR2. Despite the large number of copies, they could not sort MIRs into subfamilies with confidence. A short central region is better conserved than the ends.

**For the master-copy model.**

- Consensus from over 80 aligned genomic sequences is taken as "an approximation of the original, transpositionally active element", i.e. a master reconstructed from heavily decayed copies (p. 99).
- Copies are 25-35% diverged from the consensus, and flanking repeats are no longer recognizable (p. 99); blastn misses most copies (72 found by IFind versus 18 by blastn in the test contigs) (p. 100).
- Copy number: 72 MIR and 26 MIR2 in 670 kb extrapolate to about 300,000 MIRs and 100,000 MIR2s; they are the most common repeats after Alu in primates (p. 98, p. 100); average remaining fragment length is 170 bp (MIR) and 100 bp (MIR2) (p. 100).
- Age: MIRs occur at orthologous sites in several mammals and as fragments in the opossum genome, so amplification predates the eutherian/marsupial split and the mammalian radiation, at least in part (p. 98, p. 102). No numeric date is given.
- No subfamilies could be defined with confidence, although some copies share a few possibly diagnostic changes; the authors state that subfamilies may exist but are hard to tell apart in highly diverged copies (p. 100).
- A conserved central core (about 25 bp, positions 117-141) may reflect protein binding or another function; blastn-based conservation is confounded by gaps (p. 101, p. 102).

**⚠ Weaknesses and contradictions.** - The copy-number estimate is an extrapolation from 72 MIRs in six human contigs (670,000 bp), and 25-35% divergence makes detection depend on the search program (p. 100). The timing is qualitative, from orthology, not from a dated divergence model (p. 98, p. 102).
- No master gene or subfamily succession could be shown for MIR; the consensus is only "an approximation" of the active element (p. 99, p. 100).
- No contradiction found: the later Alu and L1 papers (Price 2004, Han 2005, Wacholder 2014) do not address MIR.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Method (p. 98). GenBank release 82 was searched with the published 70-bp MIR consensus using the IFind program; recent elements such as Alu were removed, regions containing the sequence were compared in pairs, and the consensus was extended outward as far as entries stayed similar. New copies found with the extended consensus improved it in repeated rounds until adding copies no longer changed it. Blastn on the NCBI server was used to measure conservation of consensus fragments (cutoff set at one expected random hit).

Results (p. 99-102, Figs. 1-5). More than 80 sequences give a 260-bp consensus (Fig. 1) whose 5' 80 bp have A and B boxes and look like tRNA (best matches Gln-tRNA, and the tRNA-like region of rodent B2; Fig. 2, Fig. 3 shows a cloverleaf with only one deviation, a six-residue anticodon loop). The previously described 70-bp MIR is only the central region; two further pieces (MER24 and DBR) described earlier as separate repeats are parts of the same element, and DBR also ends another 150-bp repeat, MIR2, whose distribution also predates the mammalian radiation (Fig. 4, with MIR2 at orthologous sites in pig, horse and human protamine 1 promoter) (p. 100, p. 101). Counting: 689 human entries match MIR by blastn (redundant), 132 rodent entries (mostly B2), 61 in other mammals; the finer IFind search of six contigs gives 72 MIRs and 26 MIR2s and the extrapolation above (p. 100). MIR copies cluster, as Alu does. Fig. 5 (p. 101) shows that fragments of the central 25-bp stretch match far more database entries than the ends, and the authors prefer better conservation of that core over a modular repeat or incomplete integration (p. 102). Ends: MIRs are "generic looking SINEs" of mammalian-wide amplification, and tRNA-derived SINE success is not an evolutionary novelty (p. 102).

**Quotes.**

- "Next to Alu, MIRs are the most common interspersed repeat in primates with an estimated 300 000 copies still discernible, which account for 1 to 2% of our DNA." (p. 98; Abstract)
- "Their high divergence and their presence at orthologous sites in different mammals indicate that MIRs, at least in part, amplified before the mammalian radiation." (p. 98; Abstract)
- "The consensus may be considered an approximation of the original, transpositionally active element." (p. 99; Results and Discussion)
- "Despite the large number of copies available, we could not group the MIR copies into subfamilies with any confidence" (p. 100; Results and Discussion)
- "MIRs are generic looking SINEs that amplified in large numbers before this time and probably originated even before the split of eutherians and marsupials" (p. 102; Results and Discussion)

</details>

## 2. Subfamily succession, gene conversion and dating

<hr class="entry-sep" id="src-14">

### Jurka J, Zuckerkandl E (1991). Free left arms as precursor molecules in the evolution of Alu sequences. J Mol Evol 33:49-56.

[doi:10.1007/bf02100195](https://doi.org/10.1007/bf02100195) · Read: full text, all 8 pages, by an agent (owner's PDF `C:\work\library_pdfs\Jurka_1991_src-9.pdf`); the figure bodies are scrambled in the text layer and were not quoted

A dimeric Alu is a left arm joined to a right arm. This paper looks for left arms that still sit in the genome on
their own, free left Alu arms (FLAs), and argues that such monomers were the precursors from which the dimer was
built, rather than pieces broken off later from dimers. The copies were not picked by eye: aligned Alu-J fragments
were "screened for correlated diagnostic differences from the Alu-J consensus using a column-correlation routine",
the pair-of-columns function of the editor MASE. That gives a profile of positions that hold together: the bases
immediately before and after the conserved triplet ACT(36-38), the single T that dimeric Alus carry after that
triplet and FLAs do not, G at 28 shared with 7SL, G at 106, C at 40, T at 48, a 7SL-like loop apex, and four further
positions that the paper names but never lists. Eight loci give seven independent free arms, and these are proposed
as the defining set of the family. FLAs are about 73% similar to each other and about 81% similar to their own
consensus, close to the figures for Alu-J, and they carry about half the CpG content of an Alu-J left arm, which the
authors read as meaning their common ancestor "is at least of the same age or older" than the ancestor of most of
the J family.

**For the master-copy model.**

- A monomeric source before the dimer: the authors propose free left arms as the precursor molecules of the Alu
  dimer, against the alternative that the dimer came first and monomers are its debris (p. 54).
- Diagnostic positions were found by a column-correlation routine (MASE), not by inspection: the same machinery that
  produced the Alu J/S families of Jurka and Smith 1988 (p. 49).
- CpG decay weakens a diagnostic base. If a base can arise by CpG decay, then it "would make them quite unreliable as
  diagnostic bases in Alu classification" (p. 50-51). T at 48 is called a poor diagnostic base because CpG decay makes
  about half the other left arms look the same there; A at 48 is better, because it cannot come from CpG decay.
- The two decay products are used as a direction test: a CpG site should decay to CpA and TpG about equally, but CpA
  predominates at positions 40-41 in FLAs, which is why C(40) is treated as possibly diagnostic (p. 51).
- CpG content per copy as an age proxy: average 1.0 per FLA, about half the average per Alu-J left arm (p. 55).
- Gene conversion and arm swaps move diagnostic positions between copies. Two arms of one T-cell receptor locus differ
  on one side only (expected 3.5 and 9.5 differences against 9 and 4 observed, chi-squared 9.77, P < 0.01), which they
  explain as recent gene conversion between the right sides, possibly with a swap that carried the FLA diagnostic
  position across (p. 51-52).
- Three dimeric Alus carry the FLA pattern around ACT(36-38) as "apparent exceptions" (HUMCYCPSG, HUMAPOE4,
  HUMTCBJC), i.e. copies that hold the diagnostic set without belonging to the family.
- Position numbers depend on the alignment. Counting gap positions, as they do, means "the numbers are not meaningful
  in terms of any particular sequence"; numbering per sequence instead gives different numbers for homologous
  positions (p. 53).

**⚠ Weaknesses and contradictions.** Seven independent copies, one data set, no resampling and no hold-out; the
authors themselves write that the diagnostic bases "must be tested on a larger set of the sequence data than is
available at present". Independence of the copies is argued from distinguishable flanking repeats, not tested. Four of
the defining positions are never listed. The only statistical test in the paper is the chi-squared on one locus, used
for gene conversion, not for the family definition. Numbers above come from a print-made PDF and were not confirmed on
page images.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Method and data. Aligned Alu-J fragments were screened with the column-correlation function of MASE against the Alu-J
consensus; candidate monomers were then read from the alignment of Fig. 1, which shows the Alu-S and Alu-J
consensuses, 7SL cDNA, eight FLA loci, BC200 and B1, with single arrows on the diagnostic differences and the ACT
triplet marked. Fig. 2 aligns the two arms of the T-cell receptor locus with asterisks on diagnostic indels. Fig. 3
draws the Jelinek-Schmid stem-loop for Alu arms, 7SL of four species, B1, BC200, 4.5S, SV40 and the FLAs, with Roman
numerals for homologous nucleotide pair levels. The mouse and hamster 4.5S sequence is brought in as outside support
for a monomeric left-arm lineage.

**Quotes.**

- "screened for correlated diagnostic differences from the Alu-J consensus using a column-correlation routine" (p. 49; Materials and Methods)
- "positions immediately preceding and following the conserved triplet ACT(36-38)" (p. 50; Results)
- "as well as by four additional characteristic positions" (p. 55; Discussion)
- "these bases could result from mutations in the so-called" CpG spots "and, if so, this would make them quite unreliable as diagnostic bases in Alu classification" (p. 50-51; Results)
- "it should be mutated with equal frequency to CpA and TpG" (p. 51; Results)
- "Contrary to these expectations, CpA predominates over TpG at positions 40-41 in FLA" (p. 51; Results)
- "T(48) is a poor diagnostic base" (p. 51; Results)
- "Note that unlike T(48), A(48) could not result from a CpG decay" (p. 51; Results)
- "This must be tested on a larger set of the sequence data than is available at" present (p. 51; Results)
- "The expected numbers of differences are 3.5 on the left side and 9.5 on the right side" (p. 51; Results)
- "The most likely explanation of this significant difference in similarities is a recent gene" conversion (p. 52; Results)
- "In this case the numbers are not meaningful in terms of any particular sequence" (p. 53; Results)
- "the average CpG content per FLA, which is 1.0" (p. 55; Discussion)
- "the common ancestor of FLAs is at least of the same age or older" (p. 55; Discussion)

</details>

<hr class="entry-sep" id="src-15">

### Wacholder AC, Cox C, Meyer TJ, Ruggiero RP, Vemulapalli V, Damert A, Carbone L, Pollock DD (2014). Inference of transposable element ancestry. PLoS Genet 10:e1004482.

[doi:10.1371/journal.pgen.1004482](https://doi.org/10.1371/journal.pgen.1004482) · Read: full text (Europe PMC PMC4133154)

The authors argue that dividing a TE family into subfamilies by diagnostic sites assumes a master gene, but real subfamilies contain many source elements. They built a Bayesian MCMC method, AnTE, that gives for each sequence the probability that it replicated, how often, and from which ancestor each extant copy came. They tested it on 986 aligned copies (401 bp) of LAVA, a gibbon-specific composite TE, and on 972 human AluSc copies drawn at random from 34,515. For LAVA, the program CoSeg gave 14 subfamilies, and in 12 of them the observed deviation from the consensus exceeded all 1,000 mutation-only resamples. AnTE found at least 50 replicative LAVA sequences (99 % credible region 50 to 60 at the chosen penalty), and 6 to 11 for AluSc depending on the prior, against 3 CoSeg subfamilies. The authors also propose 9 new LAVA subfamilies and say that analyses should use the whole ancestry network.

**For the master-copy model.**

- Early work on primate Alu was read as supporting a master gene model in which one or a few sources make inert copies, each subfamily being the descendants of one master equal to the subfamily consensus; later studies found several sources per subfamily, and laboratory work showed that up to hundreds of elements can replicate (Introduction).
- CoSeg subfamily consensus is unreliable as an ancestor: at many sites far more copies differ from it than mutation allows; implied high mutation rates were the first sign that sources already differed from the consensus (Introduction; Identification of CoSeg subfamilies).
- LAVA: 50 to 60 replicative sequences (2 log-point penalty, selected because mutation-only could not be rejected: p = 0.064); the most successful LAVA source produced only 13 % of extant copies (Support for a large number of replicative LAVA sequences; Discussion).
- AluSc: 6 to 7 replicative sequences; "most Alu Sc sequences derive from a single ancestor", so AluSc is closer to a "kind A" single-master picture than LAVA, but the two data sets are not comparable (Discussion).
- 38 to 45 % of the discriminatory sites change more than once among replicative LAVA sequences; only about half of the 330 tested sites seem neutral to replication (constrained sites about 163), so function limits which sources arise (Many discriminatory sites are used multiple times).
- Consensus-as-ancestor has "led to over-estimation of substitution rates and TE divergence times"; CpG sites were removed from the analysis (Discussion; Sequence processing).

**⚠ Weaknesses and contradictions.** Only two families, one of them a young composite gibbon element, and a random 972 of 34,515 AluSc copies, so the AluSc count (6 to 7) is a sample-based lower bound. The number of sources depends on the prior penalty (LAVA 38 to 72); the authors chose 2 log points because mutation-only was not rejected there (Table 1). Each ancestor has one time point of activity, no mutation-versus-recombination separation, and site independence is assumed; CpG sites were excluded, so CpG decay (and any CpG-driven source differences) is not modelled, and one non-discriminatory CpG site looked discriminatory in the macaque check (Discussion; Validation of AluSc ancestry network). No poly(A) or truncation modelling. Candidate ancestors with variants no longer present are only added by a one-step search. No simulated control with a known answer is described. Relation to the background papers: consistent with Price 2004 (many sources; the paper cites Price for AluCode/CoSeg) and with the view that Shen 1991's single master or sequential masters fits only partly; the authors count 6 to 7 sources in AluSc alone. No CpG ratio is reported, so no conflict with Xing 2004 or Batzer and Deininger 2002 can be tested here.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Data: LAVA found in the gibbon genome with P-clouds, 1,136 3' regions, 986 after removing CpG and gap sites, microsatellites and gaps over 4 nt; AluSc 1,200 random of 34,515 aligned by hand, 972 retained. Method: discriminatory sites are those whose variant frequency exceeds the mean for that consensus base by more than three SD, plus sites associated with them (chi-square, p < 0.01); candidate ancestors are the observed discriminatory-site combinations, with new candidates added during burn-in; MCMC (10 million burn-in, 10 million sampled) estimates replicative frequency, a single time of activity per ancestor and a 10-parameter substitution matrix. A penalty of 0, 2, 4, 6 or 8 log points per ancestor sets the prior; Table 1 gives LAVA 60-72, 50-60, 44-52, 41-47, 38-43 and AluSc 8-11, 8-11, 7-9, 7, 7.

Checks: the 3' root sequence of LAVA has 2 differences from the human homologous segment across 73 discriminatory sites, against 4 to 28 (mean 12.1) for other candidates. 57 LAVA sequences (6.5 %) and 19 Alu sequences (2 %) are assigned to a different subfamily than their most probable ancestor. Recombination across the LAVA VNTR is suggested for 26 of 337 sequences (7.7 %). For AluSc, homologous rhesus macaque copies (at least 80 % identical) were used: 5 of 6 discriminatory sites had a shared-to-unique difference ratio at least 3-fold the mean, and all predicted AluSc branches were validated. Figures: Fig. 1 (deviation per CoSeg subfamily), Fig. 2 (posterior number of replicative sequences), Figs. 3 to 5 (networks).

**Quotes.**

- "many of the subfamilies generated by these methods contain multiple source elements" (Abstract)
- "In LAVA, 38–43 (99% credible region) replicative sequences were inferred even under the harsh 8 log penalty, many more than the 14 subfamilies identified by the CoSeg program" (Support for a large number of replicative LAVA sequences)
- "Our analysis suggests that most Alu Sc sequences derive from a single ancestor, while the most successful LAVA source sequence is responsible for only 13% of extant LAVA elements." (Discussion)
- "recent empirical studies have shown that up to hundreds of elements are capable of replication when placed in a laboratory system" (Introduction)
- "has led to over-estimation of substitution rates and TE divergence times, and to incorrect inference of substitution patterns" (Discussion)
- "We excluded CpG sites from our analysis because their elevated mutation rate violates site independence." (Discussion)

</details>

<hr class="entry-sep" id="src-16">

### Kass, Batzer, Deininger (1995). Gene conversion as a secondary mechanism of short interspersed element (SINE) evolution. Mol Cell Biol 15:19-25.

[doi:10.1128/MCB.15.1.19](https://doi.org/10.1128/MCB.15.1.19) · Read: full text (owner's PDF, 150019.pdf)

The authors tested one young human Alu element (subfamily Sb2) in the low-density lipoprotein receptor (LDLR) gene. A PCR assay seemed to show that an Alu was present at this spot in chimpanzee, gorilla, orangutan and green monkey, which would make it much older than expected for Sb2. They cloned and sequenced the PCR products from these primates (owl monkey could not be amplified reliably). The nonhuman primates carry an old primate-specific (PS) Alu at this spot, not an Sb2. The flanking DNA on the 5' side follows the normal primate tree, but the Alu itself in humans does not, so the Alu was changed on its own, inside the element. They call this a gene conversion from one of the oldest to one of the youngest subfamilies. Four other human groups (Asian, Eskimo, African American, Caucasian) all carry the Sb2 sequence at this locus. They call such events clearly very rare and give three possible mechanisms, none tested. Evidence is one locus, so it shows that such conversions can happen but not how often.

**For the master-copy model.**

- Human LDLR Alu is Sb2-type; the other primates have a PS Alu that differs from Sb2 at 16 diagnostic positions (including three duplication-deletion events), so the subfamily shift covers "more than 16" positions spanning most of the element (p. 20, p. 22).
- Conversion was confined to the Alu: the 5' flank has the expected primate phylogeny, and a truncated 47-nt second Alu in the 3' flank is conserved with no conversion (p. 20).
- Interpretation of the authors: a younger Sb2 source (master) gene may be able to convert pre-existing older Alus as well as retropose; converting donor proposed as Sb2 cDNA (double- or single-stranded) or stable integration followed by unequal crossover (Fig. 4) (p. 22-24).
- The first 55 nt of the Alu has no subfamily diagnostics, so the conversion tract may have ended there; Alu-Alu recombination is reported to prefer the left half near the A and B boxes; the BC200 pseudogene is cited as a second left-arm conversion that reached position ~36 (p. 23).
- The authors conclude gene conversion is much less important than retroposition in SINE evolution; most HS and Sb2 Alus are absent at the orthologous nonhuman primate loci (p. 24).
- Sample: 6 species of primate DNA; the tree of the Alu sequences has consistency index 0.89 (p. 21). Three or more alleles are said to be kept at this locus in humans (p. 21).

**⚠ Weaknesses and contradictions.** - One locus only, so the rate and generality of such conversions are not measured; the mechanism is "still unclear" and the three models are not tested (p. 22-24). Owl monkey could not be sequenced and green monkey flank data were insufficient (p. 20).
- Conflict with the batch: Roy-Engel 2002 later finds 3 conversion events in 543 young-Alu loci and argues the impact on Alu evolution may be "grossly underestimated" (p. 1038), while Kass 1995 concludes that conversion does not play a major role (p. 24); the two statements differ in emphasis and are not directly comparable (different screens).
- Related papers in the coordinator's list (Xing 2004, Price 2004, Wacholder 2014) were not read by me; none found that directly contradicts this paper's claims.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

The work started from a PCR screen of young Alu (subfamily Sb2) loci. For the Sb2 element in the 3' untranslated region of the LDLR gene, primers flanking the element gave a product of about 1.0 kb in human, chimpanzee, gorilla and green monkey, and a product about 300 bp smaller in owl monkey, which looks like "no Alu" (p. 20, Fig. 1B). A second Sb2 locus (LCAT) behaved as expected: Alu present in humans, absent in chimpanzee (Fig. 1A). The first LDLR primer set gave clones from green monkey and owl monkey that were not Alu or not LDLR, so a second primer set was used; it confirmed an Alu in green monkey, while owl monkey could not be amplified reliably (p. 20).

Sequencing showed that the apparent old Sb2 was an artefact of presence/absence PCR. The orthologous loci share well-conserved flanks (Fig. 2), but the nonhuman primate Alus carry none of the Sb2 diagnostic nucleotides and instead are PS Alus differing from Sb2 at 16 diagnostic positions, including three separate duplication-deletion events (p. 20). The 5' flank gave a tree (Clustal; PAUP not single-tree) with human, chimpanzee and gorilla as a clade and orangutan outside, as expected from primate systematics, whereas the Alu sequence tree (Fig. 3C, PAUP consistency index 0.89, PS consensus as outgroup) follows primate systematics until the human sequence is added (p. 20-21).

The authors then ask whether it is a human-wide event. Sb2 sequence was found at this locus in Asian, Eskimo, African American and Caucasian individuals with slight variation at nondiagnostic positions, so the conversion is older than the human radiation (p. 21). The Discussion offers three mechanisms (Fig. 4): primer extension with a double-stranded or single-stranded Sb2 cDNA as donor, or stable integration of an Sb2 cDNA into the A-rich 3' end of the old Alu followed by unequal crossover (p. 22-24). The LDLR locus is known for frequent Alu-Alu recombination, which the authors suggest may point to local instability (p. 23).

**Quotes.**

- "The change in the human sequence apparently occurred by a gene conversion event only within the Alu element itself, converting it from one of the oldest to one of the youngest Alu subfamilies." (p. 19; Abstract)
- "This shift encompasses more than 16 distinct diagnostic positions which span most of the Alu repeat." (p. 22; Discussion)
- "Since a younger subfamily element converted the older subfamily element, it is possible that a source gene (11, 24) has the ability to not only retropose but also convert preexisting Alu repeats." (p. 24; Discussion)
- "Therefore, gene conversion likely does not play a major role in SINE evolution compared with retroposition." (p. 24; Discussion)
- "Most HS and Sb2 Alu elements located in human loci are absent in orthologous nonhuman primate loci" (p. 24; Discussion)

</details>

<hr class="entry-sep" id="src-17">

### Roy-Engel, Carroll, El-Sawy, Salem, Garber, Nguyen, Deininger, Batzer (2002). Non-traditional Alu evolution and primate genomic diversity. J Mol Biol 316:1033-1040.

[doi:10.1006/jmbi.2001.5380](https://doi.org/10.1006/jmbi.2001.5380) · Read: full text (owner's PDF, jmbi.2001.5380.pdf)

The authors started from over 4500 human loci with young Alu subfamilies and tested a subset of 543 by PCR in chimpanzee, pygmy chimpanzee, gorilla, orangutan, green monkey and owl monkey, asking whether the Alu is also present at the same place. Almost all young Alus were human-only, as the master-gene model predicts. A few loci gave unexpected "present" results, and sequencing showed two kinds of events. Two loci (Yb8NBC253, Ya5NBC42) were gene conversions of an older Alu into a younger subfamily type, and three loci in the owl monkey were independent insertions of different Alus at nearly the same place. Conversions covered only part of the element. The owl monkey insertions suggest a higher Alu amplification rate there. The authors think they have only seen the tip of the iceberg for gene conversion because their screen is biased to young subfamilies and to conversions that change diagnostic sites. The numbers of events are small (3 and 3), so the rates are rough.

**For the master-copy model.**

- Screen: 543 human loci (231 Ya5, 14 Ya5a2, 14 Ya8, 244 Yb8, 40 Yb9); successful PCRs per species: chimp 399, pygmy chimp 217, gorilla 268, orangutan 177, green monkey 202, owl monkey 139 (p. 1035, Table 1).
- Gene conversion at Ya5NBC42: the ancestral element is Y (green monkey, chimps); human sequence converted to carry 3 of 5 Ya5 diagnostics, gorilla converted "backwards" to an Sx-like element; in both only part of the Alu was converted (p. 1035, p. 1038).
- Yb8NBC253: non-human primates carry an "S"-like Alu, so conversion to Yb8 in humans occurred after the human-African ape split (4-6 Myr) (p. 1035).
- Parallel insertions: 3 in owl monkey of ~139 loci (2.2%); rate 3 events per 4865 million insert-site-years versus none in 12,125 for the other primates; all three came from the same genome (p. 1036).
- Conversions probably involve regions of 50 bp or less and often leave diagnostics unchanged, so the effect is probably underestimated; earlier work cited: conversion may explain 10-20% of Ya5 SNP diversity; young Ya5/Yb8 are only ~0.5% of all Alus; Alu average divergence ~15% (p. 1038).
- Alu amplification rate now ~1 new insertion per 100-200 births, down about two orders of magnitude from the peak (p. 1034).

**⚠ Weaknesses and contradictions.** - Biased screen: only loci that already hold young Alus in humans were tested, and conversions that leave diagnostics unchanged are missed; the authors say the impact may be grossly underestimated (p. 1038). Only 3 events of each type, so rates have wide uncertainty; PCR failures (marked 0) at two cells and insertion site preference add uncertainty (p. 1035-1036).
- Rate estimates are by arithmetic on assumed species times (Fig. 1) and counts of PCRs; the owl monkey rate is stated as "much more than 2.5 times faster", not as a precise value (p. 1036).
- Conflict with Kass 1995: that paper calls a conversion "very rare" and secondary; Roy-Engel 2002 says conversion may have a significant influence (p. 1038) and cites 10-20% of Ya5 SNP diversity. This is a change in emphasis, not a data conflict.
- Xing 2004, Price 2004, Wacholder 2014 not read by me; the text of this paper supports the few-master-genes model ("few mobilization competent elements", p. 1034) and Price 2004's "at least 143 source elements" would differ from "a few", although a number is not given in this paper.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

The starting data are over 4500 human loci with young Alu elements gathered earlier by BLAST searches; a subset of 543 loci was tested by PCR in six primate DNAs (chimp, pygmy chimp, gorilla, orangutan, green monkey, owl monkey) using primers designed on the human sequence. Two loci failed in some samples (marked 0 in Table 1), which the authors put down to primer mismatch (p. 1035). Almost all loci were human-only; the exceptions were then sequenced (p. 1035).

The two conversion loci are described in Table 1 and Fig. 3. At Ya5NBC42, green monkey and both chimpanzees have a Y Alu, so the Y element came first; the human copy was converted so that it has three of five Ya5 diagnostics (labelled Ya3), and the gorilla copy was converted to carry an Sx diagnostic (a dinucleotide deleted between S and Y), i.e. "backwards" (p. 1035, p. 1038). At Yb8NBC253 all non-human copies are S-like and the human one is Yb8 (p. 1035). Three further loci (Ya5NBC91, Ya5NBC188, Yb8NBC185) contained different Alus at slightly different positions in human and owl monkey, with different direct repeat lengths; one shifted by a few bases, one shifted and inverted, one shared one end of the site (Fig. 2, p. 1036).

The amplification-rate arithmetic is in the Results: owl monkey 139 loci x 35 Myr = 4865 million insert-site-years with 3 events, against (399 x 5) + (217 x 5) + (268 x 5) + (177 x 15) + (202 x 25) = 12,125 million insert-site-years with none for all other primates; the 3 events over the total 16,990 million insert-site-years are called "relatively unique" (p. 1036, p. 1038). Because ~500 loci x average 25 Myr gives no parallel insertion in old-world primates, the authors say Alu insertion polymorphisms are almost homoplasy free in humans (p. 1038). The Discussion also notes older reports of parallel SINE insertions (rodent B1, Mys family) and discusses a transgenic mouse study that found little conversion for 624 bp, which the authors think is not comparable to millions of Alu copies (p. 1038).

**Quotes.**

- "In previous studies, we utilized basic local alignment search tool (BLAST) searches of the human genome to retrieve over 4500 different loci containing Alu elements belonging to young subfamilies" (p. 1035; Results)
- "In both cases only a portion of the Alu element was gene converted." (p. 1035; Results)
- "Out of approximately 500 loci analyzed only three contained parallel independent Alu insertions." (p. 1037-1038; Discussion)
- "where the authors suggest that it may have contributed to between 10 % and 20 % of the Alu Ya5 SNP (single nucleotide polymorphism) diversity involving extensive levels of short gene conversions" (p. 1038; Discussion)
- "the majority of gene conversions between Alu elements probably encompass small genomic regions (50 bp or less)" (p. 1038; Discussion)

</details>

<hr class="entry-sep" id="src-18">

### Kapitonov & Jurka (1996). The age of Alu subfamilies. J Mol Evol 42:59-65.

[doi:10.1007/BF00163212](https://doi.org/10.1007/BF00163212) · Read: full text (owner's PDF, bf00163212.pdf)

The authors aligned a large public collection of human Alu sequences (11 to 554 copies per subfamily) to their subfamily consensus and computed the distance with Kimura's two-parameter model, leaving out CpG sites. They converted distance to age with one rate, 0.16% per million years, taken from primate pseudogene and single-copy DNA. This put the oldest dimeric subfamilies (AluJo and AluJb) at about 81 Myr, which is some 26 Myr older than earlier estimates, and the free left arm monomer (FLA) at 112 Myr, back to the start of the mammalian radiation. Young subfamilies come out at 3 to 4 Myr (Sb2, HS/PV). They also show that copies of each subfamily are more variable than a single master gene would give (variance/mean 1.5-2.0, not about 0.85-1), and describe a new minor subfamily (AluSg1, 8 copies). They state that the ages assume one source gene per subfamily. Standard deviations are large (for example 81 +/- 19 Myr).

**For the master-copy model.**

- Method: divergence of each copy from consensus, Kimura distance K, age T = K / 0.0016 per Myr; CpG sites excluded; the same formula is claimed valid when one of the two sequences is the unchanged source gene (p. 60).
- Table 3 ages (Myr, SD, n): FLA 112 (31, 82); Jo 81 (19, 343); Jb 81 (31, 368); S 48 (24, 496); Sx 37 (19, 554); Sg 31 (12, 220); Sq 44 (19, 345); Sp 37 (19, 273); Sc 35 (16, 183); Sb 19 (12, 449); HS/PV 4 (4, 34); Sb2 3 (3, 11) (p. 63).
- Subfamilies are not homogeneous: variance/mean of mismatches is 1.5-2.0, AluS shows two maxima at 10 and 15 mismatches; neither locus-dependent mutation rate (flank base composition differs) nor two consensuses explains it (p. 61).
- AluSg1: 8 copies, 5 diagnostic positions vs AluSg (deletion of G at 188; T57, A79, G96, G151, T195); 93.3% similar to Sg (p. 61-62, Table 2).
- AluJo vs AluJb: nearly equal average distance and age (81 Myr), AluJo has more indels; the AluJb SD is higher, which may mean inhomogeneity (p. 63).
- Alu age estimates may be underestimated for old subfamilies because indels were counted as single mismatches while indel rates are lower than point rates (p. 62).

**⚠ Weaknesses and contradictions.** - The age is by one assumed rate, 0.16% per Myr, taken from hominoid data alone, and the authors admit a faster rate in early primate evolution would make FLA younger (p. 64). The same rate is used for rodent-primate split reasoning, so checking the age against the 100 Myr split may be partly circular (digest-writer's note, not stated by the authors) (p. 64).
- The formula assumes each subfamily came from a single master and the paper itself shows the data are overdispersed (V/E 1.5-2.0) and that subfamilies contain minor subfamilies; ages "may need to be slightly revised in either direction" (p. 61, p. 64). Standard deviations are large (for example 81 +/- 19 Myr) (p. 63).
- Indels were counted as one mismatch, which the authors say probably underestimates the age of old subfamilies (p. 62); results depend on the alignment (about 1% difference, p. 62).
- Conflict with Price et al. 2004 (coordinator's note; not read by me): 4 Myr per 1% divergence is a rate of 0.25% per Myr versus 0.16% per Myr here (6.25 Myr per 1%), so the same divergences give ages that differ by a factor of about 1.6; and Wacholder 2014 says the consensus-as-source approach used here overestimates divergence times. Xing 2004's non-CpG rate of 0.0015 per site per Myr is close to the 0.0016 used here (consistent).

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Data and method (p. 60): Alu sequences from a public collection (Jurka 1994) were classified by diagnostic positions (Jurka and Milosavljevic 1991; Jurka 1995), pairwise aligned to the subfamily consensus with the Smith-Waterman algorithm (program MALN) and combined into multiple alignments. Divergence d = mismatches/(matches + mismatches), indels as one mismatch each, CpG sites excluded. Because transitions are about twice as frequent as transversions, Kimura's two-parameter distance K = -0.5 ln{(1 - 2P - Q) sqrt(1 - 2Q)} was used. Age T = K/0.0016 uses a rate of 0.16% per Myr from primate single-copy DNA and pseudogene divergence (Britten 1994b) (p. 60).

Results (p. 61-63). Homogeneity test: if a subfamily came from one master by retroposition, mismatches per copy follow one binomial distribution with variance smaller than mean; observed V/E is 1.5-2.0 against 0.85-1 expected, with AluS having two maxima at 10 and 15 mismatches; the two groups of AluS have the same consensus, but the flanking base composition differs more among more diverged copies (Fisher test, p = 0.01) (p. 61). A minor subfamily AluSg1 was defined from 8 AluSg copies (Table 1 lists loci; Table 2 gives diagnostic positions with probabilities between about 10^-4 and below 10^-7) (p. 61-62). Table 3 (p. 63): similarity to consensus falls from 99.38% (Sb2) to 81.70% (FLA); Kimura distance 0.005 to 0.18; ages as listed above. Table 4 (p. 63) shows AluJo and AluJb have very similar similarity (about 86-88%) under different length filters, but the average indel number is higher in AluJo (4.2-5.2 vs 3.1-3.5).

Discussion (p. 63-64): the estimates for AluJ differ from Labuda and Striker 1989 (only about two dozen sequences) and from Britten 1994b (the authors reproduce 13% at CONSBI positions against his 9%, and think he used only full-length AluJ copies). An age of 80 Myr fits the lack of AluJ in rodents (split about 100 Myr), the finding of AluJo in lemurs and AluJo-like dimers in galago; FLA at 112 Myr is similar to the PB1 rodent ancestor and would put FLA-like elements in other mammalian orders (p. 64).

**Quotes.**

- "We conclude that AluJ sequences are some 26 Myr older than previously thought." (p. 59; Abstract)
- "We define any Alu subfamily as homogeneous if all Alu sequences have been derived from a single master sequence via retroposition." (p. 61; Materials and Methods)
- "As a result, the divergence distribution of Alu sequences relative to their consensus cannot be satisfactorily described using the binomial distribution." (p. 61; Results)
- "The rate of change of these sequences has been estimated as 0.16% per million years." (p. 60; Materials and Methods)
- "Using the same approach, the average age of the FLA gene was estimated in this paper at 112 million years" (p. 63; Results)
- "However, major Alu subfamilies appear to include minor subfamilies. Pending the number and age of these sub(sub)families, the age estimates may need to be slightly revised in either direction." (p. 64; Discussion)

</details>

<hr class="entry-sep" id="src-19">

### Marchani, Xing, Witherspoon, Jorde & Rogers (2009). Estimating the age of retrotransposon subfamilies using maximum likelihood. Genomics 94:78-82.

[doi:10.1016/j.ygeno.2009.04.002](https://doi.org/10.1016/j.ygeno.2009.04.002) · [PubMed 19379804](https://pubmed.ncbi.nlm.nih.gov/19379804/) · Read: full text (PMC article page)

The authors want a way to date a whole family of mobile-element copies (a subfamily), not just single copies. They build a maximum likelihood method that assumes a master gene makes new copies at a constant rate. Each new copy starts identical to the master and gains mutations at a neutral rate, so the average copy age is half the subfamily age. They compare it with a simple method (twice the average divergence). Simulation with 10,000 data sets and a true age of 6 million years shows that both methods are accurate under the strict master gene model. If 20% of the copies come from older daughter copies instead of the master (an intermediate model), both methods overestimate the age and the likelihood method overestimates less. They then apply both to human L1 subfamilies: 362 Pre-Ta and 191 Ta-1 copies. The result is that Pre-Ta is about twice as old as Ta-1. The age in years depends strongly on the mutation rate chosen, and one rate gives a Pre-Ta age beyond 6 million years, which the authors find unreasonable.

**Key findings.**

- Strict master gene model, true T = 6 My: mean maximum likelihood estimate 5.9967, ad hoc 6.0032; relative bias under 0.1% (Simulation; Table 1).
- Intermediate model (20% of copies from older daughters): maximum likelihood 6.4689 and ad hoc 6.5908 My; relative bias 7.25% against 8.96%; the likelihood estimate is significantly lower than the ad hoc one (P < 0.025) (Simulation; Table 1).
- Pre-Ta: 362 copies, about 208 bp each, 404 substitutions in 72,872 bp (0.55% divergence); Ta-1: 191 copies, about 886 bp each, 402 substitutions in 154,384 bp (0.26%) (Application).
- Ages: with 0.105% per My (human-chimpanzee pseudogenes) Pre-Ta 10.29 My and Ta-1 4.79 My; with 0.25% per My (L1-specific) Pre-Ta 4.32 My and Ta-1 2.01 My (Application).
- A significant gap between the two estimates suggests the master gene model is violated; about 2% of Pre-Ta and Ta-1 copies are estimated to do most of the work (7% of full-length copies are "hot", about 26 to 31% are full length) (Discussion).

**⚠ Weaknesses and contradictions.** - Tested only on L1 Pre-Ta and Ta-1 (human-specific, polymorphic subfamilies) and on simulations; the model is for active subfamilies, not old inactive ones such as most Alu subfamilies, which the authors say would need the time of inactivation (Discussion).
- Both estimates are inflated when several master copies are active; the real bias for L1 is unknown, the authors only argue it is probably small (Discussion).
- Dates depend on the mutation rate: 0.105% per My versus 0.25% per My changes ages by more than twofold, and the lower rate gives an unreasonable Pre-Ta age (Application; Discussion).
- Mutation rate conflicts with other sources: Kumar and Subramanian 2002 give about 0.22% per My (2.2 x 10^-9 per site per year) for synonymous sites, close to the 0.25% L1 rate but about double the 0.105% pseudogene rate used here; Shen et al. 1991 used 0.15% per My for Alu (reader's note: the sources measure different sites, so the difference is not a direct contradiction).
- Cordaux et al. 2004, cited by the authors, show that networks can reveal how many Alu sources are active; this agrees with the authors' point that the strict master gene model often fails. Brookfield and Johnson 2006 is the theory they rely on for the intermediate model.
- The page numbers are not in the PMC text, so locators above are section names.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Model. Elements are inserted uniformly in time over [0, T], with T measured in mutational time (1/u, u = mutation rate per bp per year). The number of substitutions in element i is Poisson with mean k_i t_i, where k_i is its length and t_i its age. The likelihood of T is a product over elements of the integral of the per-element likelihood from 0 to T (equations 1 to 3); the variance comes from the second derivative. The ad hoc estimate is twice the mean divergence (Carroll et al. 2001). Mutation rate: 0.105% per My from human-chimpanzee pseudogene divergence (Nachman and Crowell 2000, 6 My split, N_e 10,000) or 0.25% per My from human and orangutan L1 subfamilies (Boissinot et al. 2000).

Simulations. A master gene is inserted at T proportional to 6 My and spawns n daughters, with n and the length distribution of each copy taken from the Ta-1 data set (Myers et al. 2002); 10,000 data sets per model. Table 1 and Fig. 1 give the means, standard deviations (about 0.32) and 95% intervals ([5.39, 6.62] for maximum likelihood under the master model). Neither method rejects T = 6 under the intermediate model (P > 0.05) but both shift upward.

Application and caveats. Sequences come from published 3' UTR data (Salem et al. 2003; Myers et al. 2002) with clustered substitutions removed. The confidence intervals are very narrow (for Pre-Ta 1.0765e-2 to 1.0835e-2 in mutational time), which reflects the model's assumptions, not all sources of uncertainty (reader's note). The authors say the conversion to years is the weak point: the pseudogene rate gives 10.29 My for Pre-Ta, which is longer than the 6 My human-chimp split, although both are human-specific; the L1 rate places Pre-Ta with the Australopithecines and Ta-1 at the start of Homo. They suggest analysing clusters of elements that come from very few masters separately, and that a variable retrotransposition rate would bias dates toward periods of high rate.

**Quotes.**

- "Under the strict master gene model, a single element, the “master gene,” generates all daughter elements within a subfamily" (Introduction)
- "Brookfield and Johnson [15] have shown that intermediate models can produce phylogenies that mimic those created by the master gene model as long as the number of retrotranspositionally-active elements is few" (Introduction)
- "Significant differences between the ad hoc and maximum likelihood estimate of T suggests violation of the master gene model and may implicate an intermediate model of retrotransposition." (Discussion)
- "As it is known that L1 subfamilies do not strictly follow the master gene model, it is likely our estimates of T are inflated." (Discussion)
- "approximately 2% of all Pre-Ta and Ta-1 elements account for the majority of retrotransposition within their subfamilies." (Discussion)

</details>

## 3. Decay of copies after insertion: rates, CpG, tails, truncation

<hr class="entry-sep" id="src-20">

### Xing, Hedges, Han, Wang, Cordaux, Batzer (2004). Alu element mutation spectra: molecular clocks and the effect of DNA methylation. J Mol Biol 344:675-682.

[doi:10.1016/j.jmb.2004.09.058](https://doi.org/10.1016/j.jmb.2004.09.058) · Read: full text (owner's PDF, j.jmb.2004.09.058.pdf; text read from C:\work\SINE_master_gene\text\j.jmb.2004.09.058.txt). Note: Table 1 and Table 2 are scrambled in the text file (columns shifted by one row), so only numbers given in the running text are used below.

The authors collected 5296 Alu copies from 20 subfamilies (young AluY, middle-aged AluS, old AluJ). For each subfamily they counted changes at CpG sites and at all other sites against the subfamily consensus. In young and middle-aged subfamilies CpG sites changed about six times more than other sites, not the ten times that was normally used. Using six instead of ten gave CpG-based ages that agree with ages from non-CpG sites. In the oldest (AluJ) subfamilies the CpG excess drops to about 3.7, lower than a simple model predicts. They suggest either the general mutation rate slowed in primates, or CpG mutation rate rose around 35 million years ago when retrotransposition burst and methylation increased. They tested both ideas with computer simulations; neither fits perfectly.

**For the master-copy model.**

- Observed ratio R of CpG to non-CpG substitution density: average 6.72 for AluY (AluYa5a2, R = 43.77 from 33 copies and ten mutations, excluded), 6.18 for AluS (range 5.42-7.01), 3.67 for AluJ; linear fit of CpG vs non-CpG density for Y+S gives slope 5.89, r2 = 0.98 (p. 676-677).
- Age examples: AluYa5 2.33 Myr (non-CpG), 2.63 (CpG, alpha = 6), 1.58 (CpG, alpha = 10); AluSg 34.23, 34.68 and 20.81 Myr. Alpha = 6 agrees with non-CpG ages; alpha = 10 gives systematically younger ages (p. 677).
- Neutral non-CpG rate used: 0.0015 substitutions/site/Myr (from refs 17, 18 of the paper); CpG rate = non-CpG rate x alpha; simulations with alpha 5, 7.5, 10, best overall fit alpha = 7.5 (p. 679, 681).
- Models: Jukes-Cantor d(ncg) = 3/4(1 - exp(-4/3 m t)), CpG decay d(cg) = 1 - exp(-m(cg) t); simulation: 100 perfect AluY consensus copies, 50,000-year steps, K2P with a transition:transversion ratio of 4 (the multiplication sign is garbled in the text file), CpG sites revert to non-CpG rate once mutated and can be recreated by back mutation (p. 679, 681).
- Rate slowdown model: non-CpG rate 0.0035/site/Myr in the older period, falling at about 35 Myr to 0.00117 (Fig. 4a caption, p. 680); alternative: alpha changing from 10.0 to 7.0 at about 35 Myr (p. 680).
- CpG are about 20% of Alu sequence; CpG in Alu up to 30% of all 5mC sites in the human genome; Alu over 1.1 million copies, about 10% of genome; in human 60-90% of CpG carry 5mC in vertebrates; CpG present at about 20% of expected frequency in human (p. 675).
- Alu mostly inserted 35-50 Myr ago; AluS about 62% of all Alu (p. 679). Poly(A) tails and insertions removed from alignments, deletions over 50 bp excluded, so tails and indels are not measured (p. 681).

**⚠ Weaknesses and contradictions.** - Neither model fits the old subfamilies: "discrepancies were still apparent, indicating further factors are likely involved" (p. 679). The slowdown/alpha explanations are hypotheses, and the alpha change from 10.0 to 7.0 is described as an increase in CpG methylation effect while the numbers go down; the text does not explain this direction (p. 680).
- The neutral rate 0.0015/site/Myr is taken from literature, not measured; the Methods give 0.0010 (1-35 Myr) and 0.0035 (36-80 Myr) with 0.00117 "recent", while the Fig. 4a caption says 0.0035 to 0.00117 at about 35 Myr: the recent value differs between caption and Methods (p. 680-681). Small samples for Ya5a2 and Ya8 (n = 33) made R unreliable (p. 676-677). Data are seen "through the lens of the human lineage" only (p. 680). Poly(A), indels and consensus-based counting: counts are against subfamily consensus, so Wacholder et al. 2014 (not read by me) would predict overestimated divergence; the paper does not address this.
- Conflict with Hwang & Green 2004 (as relayed by the owner: CpG/overall rate about 30 in great apes, under 15 in hedgehog): possibly in tension with R = 6 (alpha 6-7.5), but the quantities may be defined differently (substitution density per CpG site vs rate ratio); I cannot confirm without those papers. Conflict with Kumar & Subramanian 2.2e-9/bp/year: the 0.0015/Myr used here equals 1.5e-9/yr, lower than that average; not a direct contradiction (different lineage and taxa).

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

The dataset is 12 AluY subfamilies taken from the authors' earlier papers (Ya5, Ya5a2, Ya8, Yb7, Yb8, Yb9, Yc1, Yd3, Yd6, Ye5, Yg6, Yi6), plus AluYd and a random subset of seven AluS and AluJ subfamilies pulled from the UCSC July 2003 human draft with RepeatMasker. Copies of each subfamily were aligned with Clustal X, manually adjusted, and substitutions were recorded against the subfamily consensus. Only C->T and G->A at CpG sites counted as CpG substitutions. Densities are substitutions divided by the number of CpG (or non-CpG) sites in the consensus (p. 681).

Table 1 (sample sizes 33 to 915 per subfamily, CpG densities rising from under 1% in the youngest to about 45% in the oldest, non-CpG from near 0 to about 13%) shows R falling from about 6-7 in Y and S subfamilies to 3.43-3.90 in the two oldest J subfamilies (AluJo, AluJb). Because CpG sites decay unidirectionally, the dCpG vs dnon-CpG relation is expected to bend, which the authors model analytically (Jukes-Cantor) and by simulation. The oldest subfamilies fall below both curves (Fig. 3a, 3b, p. 678).

Two explanations were simulated. A higher early non-CpG rate with a later slowdown (Fig. 4a) approximates the data better than a constant rate but does not fully fit. An alpha drop from 10 to 7 at about 35 Myr (Fig. 4b) gives an approximate fit. A third idea, that methylation is more efficient in CpG-rich young elements (a proximity effect), is mentioned but not tested (p. 680).

**Quotes.**

- "The AluYa5a2 subfamily was therefore excluded from the subsequent analyses, yielding an average R for AluY subfamilies of 6.72." (p. 677; Results)
- "For the intermediate AluS subfamilies, R ranged from 5.42 to 7.01 with an average of 6.18, similar to AluY subfamilies. By contrast, the oldest AluJ subfamilies exhibited substantially lower R values, with an average of 3.67 (Table 1)." (p. 677; Results)
- "This analysis therefore suggests that a relatively constant sixfold higher CpG versus non-CpG substitution rate can generally be used in Alu subfamily age estimation and other applications for the CpG decay in Alu elements less than 50 myrs old." (p. 677-678; Results)
- "It is generally accepted that CpG mutations in Alu elements occur about ten times faster than non-CpG mutations, and traditionally a ten times faster molecular clock has been applied for CpG mutations." (p. 676; Introduction)
- "However, we found that the two oldest Alu subfamilies, AluJo and AluJb, showed a substantially sharper decline in R when compared to expectations." (p. 679; Discussion)
- "Since Alu elements represent 10% of the human genome and are heavily methylated, the pattern we report here may reflect the general CpG decay pattern in humans." (p. 680; Conclusion)

</details>

<hr class="entry-sep" id="src-21">

### Arndt, Petrov, Hwa (2003). Distinct changes of genomic biases in nucleotide substitution at the time of mammalian radiation. Mol Biol Evol 20:1887-1896.

[doi:10.1093/molbev/msg204](https://doi.org/10.1093/molbev/msg204) · Read: full text (arXiv preprint cond-mat/0301520; journal version not seen). Pages below are arXiv preprint pages 1-27. Table 1 (the list of the 42 subfamilies with counts and lengths) did not extract from the PDF ("Lesefehler") and PDF page rendering is not available here, so Table 1 was not read.

The authors use the huge numbers of repeat copies in the human genome (Alu, MIR, L1, L2, L3) as a fossil record. They built a maximum-likelihood method that corrects for multiple hits and treats the CpG-to-TpG/CpA change as its own process, then estimated seven substitution types for 42 repeat subfamilies from young to about 250 million years old. Ordinary transitions stayed in a fixed proportion to transversions over the whole period. The CpG transition rate did not: it jumped 4 to 8 times at about 90 million years ago, around the mammalian radiation. At the same time the dependence of substitution pattern on regional GC content changed, from a pattern that preserved GC-rich and GC-poor regions to one that erodes them. Tests on artificially aged sequences show the method recovers rates within about 1% (constant) or under 10% (changing rates).

**For the master-copy model.**

- Method: each copy is compared with its RepBase ancestor (the "master"/consensus), counting substitutions with left and right neighbour bases; seven frequencies (4 transversions, 2 transitions A:T<->G:C and G:C<->A:T, CpG transition) estimated with 64 differential equations for multiple and back hits (p. 6-7).
- Data: about 2,800 Mbp autosomal sequence (Build 28); 42 subfamilies (7 Alu, 32 L1, plus L2, L3, MIR); alignments shorter than 250 bp (Alu) or 100 bp (others) excluded; 410 Mbp used (p. 4-5).
- Relative to the average transversion rate, A:T->G:C is 2.74 +/- 0.04 and G:C->A:T is 5.5 +/- 0.1, constant over about 250 Myr (p. 11).
- CpG transition: slope 39.5 +/- 2.6 (young elements) vs 8.4 +/- 2.5 (old), break at t0 = 0.025 average transversion frequency, about 90 MYA, i.e. 4- to 8-fold increase; P = 1e-13 against a single line (p. 11-12).
- Time scale: 0.01 average transversion frequency is about 35 Myr (calibrated with Kapitonov and Jurka Alu ages); data span about 250 Myr (p. 11).
- Direct counting of CpG changes saturates at 0.5 once the transversion frequency exceeds 0.02; ML recovers the true ratio within 1% (p. 9). Quoted elevation of CpG rate "as much as 10-fold" (p. 3).
- ML-reconstructed ancestor differs from the RepBase consensus at under 1% of sites; the star phylogeny is assumed (under 10% of copies from duplication, per personal communication); retrotranscription errors are ignored (p. 5-6, 8).

**⚠ Weaknesses and contradictions.** - This is the arXiv preprint, not the journal version; numbers may differ in the published paper (all pages).
- Rates are relative to the average transversion rate; the absolute time scale rests on Alu insertion ages from Kapitonov and Jurka (1996) and is applied to all families (p. 11). Rates are assumed time-independent in each segment and fitted by two lines with the break chosen by least squares (p. 12). The authors say "the bigger estimation error is expected in the older, pre-90 MYA patterns" (p. 15). The explanation is "highly speculative" (p. 17). The RepBase ancestor is assumed correct (checked: under 1% differences, p. 8). Star phylogeny assumed (p. 5).
- Possible conflict with Hwang & Green 2004 (relayed): they give CpG rate / overall rate about 30 in great apes to under 15 in hedgehog, with an elevated CpG rate in all eutherians, while this paper says the rise happened once, around 90 MYA, shared by eutherians; broadly compatible, but the ratios are not defined on the same denominator (here: average transversion). Compared with Xing 2004: Arndt finds the CpG rate lower in older material relative to young; Xing finds the CpG excess (R) lower in older Alu; same direction in the data, different interpretation (see Cross-paper notes). Wacholder 2014 (relayed): consensus-based divergences overestimate; this paper uses ML ancestors that match RepBase within 1%, partly answering it.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Copies were found with RepeatMasker (-gc 43, -a) and aligned to RepBase subfamily ancestors; 46% of the genome was repeat or low complexity. Copies were also split into seven bins (30-60% GC) by the GC content of 2-10 kb flanks, with repeats subsampled in proportion to genome sequence per GC bin (p. 4-5). Performance tests aged 20,000 synthetic MIR copies (5 Mbp) with known rates (transition rates 3x and 5x, CpG 40x the transversion rate): ML slopes reflected true rates within 1%; with a step change in CpG rate from 40x to 8x at t0 = 0.025, the older slope was recovered with under 10% error (Fig. 1-3, p. 8-10).

Main result (Fig. 4, p. 11-12): the two single-nucleotide transitions plot as straight lines against the average transversion frequency (R = 0.99), so the genome-wide pattern is time-independent. The CpG transition needs two lines. L1Pxx (primate) copies fall on the steep part and L1Mxx (all-eutherian) copies on the flat part, an independent confirmation. A speculated cause is higher germline methylation at the radiation.

GC-bin analysis (Fig. 5-7, p. 12-14): for young repeats (transversion frequency below 0.02) the transition rates barely depend on regional GC; for old repeats (above 0.03) GC-enriching transitions are faster in GC-rich regions and AT-enriching ones in GC-poor regions, which keeps isochores (predicted stationary GC matches observed flanks, Fig. 6b). After about 90 MYA the dependence is weak and AT-enriching substitutions exceed GC-enriching ones everywhere, so high-GC isochores are eroding; the eventual stationary GC is 35-40% in about 400 Myr (p. 14). High-GC isochores had at most 5% higher GC 90 MYA (p. 16). The authors link the CpG jump and the loss of GC dependence to a possible transposon invasion and more chromosomal rearrangements, calling this "highly speculative" (p. 16-17).

**Quotes.**

- "At around 90 Myr ago (around the time of the mammalian radiation), we find an abrupt 4- to 8-fold increase of the cytosine transition rate in CpG pairs compared to that of the reptilian ancestor." (p. 2; Abstract)
- "we find each unit of t=0.01 in the average transversion frequency to correspond to approximately 35 Myr, with the entire dataset spanning nearly 250 Myr." (p. 11; Results)
- "This leads to the conclusion that a 4- to 8-fold increase in the CpG-based transition rate occurred at t0=0.025." (p. 12; Results)
- "leading to a sharply elevated (by as much as 10-fold) rate of substitution from CpG to TpG and CpA" (p. 3; introduction)
- "The Master sequences was not the same for every burst; this way various sub-families of RE have been generated at different times in evolution." (p. 4; introduction)

</details>

<hr class="entry-sep" id="src-22">

### Hwang & Green (2004). Bayesian Markov chain Monte Carlo sequence analysis reveals varying neutral substitution patterns in mammalian evolution. Proc Natl Acad Sci USA 101:13994-14001.

[doi:10.1073/pnas.0404142101](https://doi.org/10.1073/pnas.0404142101) · [PubMed 15292512](https://pubmed.ncbi.nlm.nih.gov/15292512/) · Read: full text (PMC article page)

The authors built a model of neutral DNA change in which the rate at a site depends on its two neighbours, on the branch of the tree, and on whether the site is transcribed. They fitted it by Bayesian Markov chain Monte Carlo (a sampling method for many parameters at once) to a 1.7-Mb region around the CFTR gene in 19 mammals, after removing exons, CpG islands and low-complexity sequence. They checked the method on simulated data and found its error estimates reliable for rates and branch lengths. Their main result is that CpG-to-TpG changes (NCG to T) accumulate in a nearly clock-like way, while changes of T and some C types vary much more across lineages. They link the variation to generation time, effective population size and recombination (biased gene conversion). This paper is background for SINE work: it gives context-dependent rates used to date copies and to build consensuses. It does not study SINEs, master genes or repeats directly.

**Key findings.**

- Data: CFTR region, about 1.7 Mb, nine genes, 19 mammals; after filtering, 746 kb transcribed and 543 kb untranscribed sequence in human and 8.9 Mb transcribed plus 5.2 Mb untranscribed over all 19 species (p. n/a; Methods, Dataset).
- Substitution types: 14 types explain most across-clade rate differences in untranscribed DNA (28 in transcribed DNA); each rate matrix has 192 parameters (96 when complementary events are equal) (p. n/a; Results, Variation of Context Effects).
- Clock test (variance of normalized root-to-leaf distance): NCG to T 0.032; other NCN types 0.08-0.10; NTN types 0.10-0.18 (p. n/a; Molecular Clock section).
- NCG to T / overall rate ratio varies two-fold, from about 30 in great apes to under 15 in hedgehog, tracking generation time more than metabolic rate (p. n/a; same).
- The W to S / S to W ratio varies across branches, read as biased gene conversion with large effective population size and recombination rate (rodents, chimpanzee above human, dog very high) (p. n/a; S Versus W Substitution Bias).
- Software at www.phrap.org; run time about 36 h for 0.84 billion updates (p. n/a; Methods).

**⚠ Weaknesses and contradictions.** - One 1.7-Mb region (CFTR) in 19 mammals, so rates may not apply to the whole genome or to repeats; sites in exons, CpG islands and low-complexity regions were removed, and the model assumes rates depend only on the two flanking bases (Methods).
- Support for the exact assignment of contexts to types is "relatively weak in some cases", so the partition may be somewhat arbitrary (Table 1 legend).
- Simulation does not test indel placement uncertainty or the validity of the model itself (Methods, Reliability).
- Disagrees with Arndt et al. (cited as ref. 21), who conjecture a rising NCG to T rate in human repeats; Hwang and Green suggest a constant NCG to T rate with a falling rate of other replication-dependent errors (Results).
- Reader's note: the 10-fold CpG rate used in Alu dating by Shen et al. 1991 and the 6-fold (0.0090 versus 0.0015) used by Han et al. 2005 are single-number approximations; this paper shows the CpG excess itself differs by lineage (about 30 versus under 15 as share of total rate), so a single factor is a simplification.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Model. Each branch is cut into small time units (mean rate at most 0.005 per unit) with at most one substitution per site per unit. The rate of a change wxy to wzy is a product of a branch-and-type scaling factor and a context rate, with two region types (transcribed and untranscribed). Root and newly inserted bases follow a second-order Markov chain with four composition classes (transcribed or not, inside an annotated repeat or not). Priors are uninformative; the variance of estimates comes mainly from the finite data (MCMC error about 3% of the total variance). Reliability was tested on simulated data matching the real sequence amounts and indel history: for 1,800 estimated rates and branch lengths the normalized error was close to a standard normal (Fig. 2). Variance of root and inserted-sequence parameters was underestimated.

Results. The first analysis fitted 12 rate matrices (five clades plus three ancestral branches, each transcribed and untranscribed); rates were broadly similar, but groups of rates shifted parallel to the diagonal on log-log scale (Fig. 3), which led to the idea of substitution types with one multiplicative shift per type and lineage, found with a weighted ANOVA (Table 1). Context effects: NTN to N rates rise with the number of flanking purines, and NCG rates are higher than NCH rates (Fig. 4). Lineages with the longest branches were rodent, rabbit and hedgehog; armadillo and horse had the shortest. Oxidative damage should mainly give G or C to A or T, yet the strongest variation was in T to N changes, so the authors argue oxidation is not a major direct cause. Transcription-associated asymmetry (pyrimidine transitions higher on the transcribed strand) was confirmed, strongest for the ATA to C type, and significant for four of seven transversion types (Figs. 8-9).

**Quotes.**

- "CpG transition substitutions have accumulated in a relatively clock-like fashion" (p. n/a; Abstract)
- "The nucleotides that flank a site have a large (≈50-fold) effect on substitution rate" (p. n/a; Introduction)
- "NCG→T has a very low variance of 0.032; other NCN→N types have intermediate variances in the range 0.08–0.10; and NTN→N types have high variances in the range 0.10–0.18" (p. n/a; Results, molecular clock)
- "there is a 2-fold variation in this ratio, from ≈30 in great apes to <15 in hedgehog" (p. n/a; Results, molecular clock)
- "This region spans ≈1.7 Mb and includes nine genes." (p. n/a; Methods, Dataset)
- "Total run time for analysis of our dataset, with 0.84 billion updates, was ≈36 hours on a single 1.2-GHz IBM POWER4+ processor." (p. n/a; Methods, Bayesian MCMC)

</details>

<hr class="entry-sep" id="src-23">

### Kumar & Subramanian (2002). Mutation rates in mammalian genomes. Proc Natl Acad Sci USA 99:803-808.

[doi:10.1073/pnas.022629899](https://doi.org/10.1073/pnas.022629899) · [PubMed 11792858](https://pubmed.ncbi.nlm.nih.gov/11792858/) · Read: full text (PMC article page)

The authors ask whether the rate of point mutation differs between genes and between mammal lineages. They gather 17,208 coding sequences of 5,669 nuclear genes from 326 placental mammal species (HOVERGEN database, orthologous sets only). They look only at fourfold-degenerate sites (sites where every change keeps the same amino acid, so they are nearly neutral), about 15.7% of coding positions, and correct distances with the Tamura-Nei method. They first remove gene pairs whose sites have not evolved with the same substitution pattern in both species (a disparity index test); in human versus mouse this removed 1,703 of 3,722 pairs. The remaining pairs show that rates are about the same among genes and that distance grows in a straight line with time over 43 species pairs. The fitted rate is 2.22 x 10^-9 per site per year. They conclude that mutation rate is about constant per year across mammals and does not track generation length. These are indirect estimates from synonymous sites, and they rely on dated splits.

**Key findings.**

- Average mammalian mutation rate 2.2 x 10^-9 per base pair per year; regression with molecular dates 2.22 x 10^-9 (r = 0.97, n = 43), with fossil dates only 2.61 x 10^-9 (r = 0.92, n = 33), given as an upper bound (Results; Fig. 5).
- Disparity index test: human and mouse sequences have different substitution patterns in 1,703 of 3,722 comparisons (46%); keeping such genes overestimates distance, up to 46% for cow-pig (Results; Fig. 2).
- Human-mouse distance at fourfold sites: mean 0.466 and variance 0.035, close to the 0.029 expected if rates are equal among genes; genes next to each other are not more similar than distant ones (Results; Figs. 3 and 4). The X chromosome is lower (0.37 against 0.47) and chromosome 19 is higher.
- Relative rate tests: about 9% average difference between primates and rodents (34% if heterogeneous genes are kept); no systematic link with generation length (Results; Fig. 6).
- Male/female mutation ratio is about the same in primates and rodents although germ-cell divisions differ about 3-fold, so replication-independent processes may matter more (Results).

**⚠ Weaknesses and contradictions.** - The rate is inferred from fourfold-degenerate sites in protein-coding genes and rests on dated divergences (fossil or molecular), so it carries the dating errors; the fossil-only value is 2.61 x 10^-9 against 2.22 x 10^-9 (Results; Fig. 5).
- Rates are for genes in placental mammals; they are not measured for repeat elements, and they do not include the faster decay at CpG sites that matters for Alu (reader's note; the paper does not discuss repeats).
- A large share of genes had to be removed by the disparity index test (46% for human-mouse), and the result depends on that filter; the authors admit the observed GC differences might also reflect real differences in mutation (Results).
- Conflicts with other sources: Marchani et al. 2009 and Shen et al. 1991 use lower rates (0.105% and 0.15% per My, based on pseudogenes or non-CpG Alu sites) than 0.22% per My here; the authors disagree with older reports of large rate differences between mouse and human, which they attribute to the inclusion of heterogeneous genes (Results).
- The page numbers are not in the PMC text, so locators above are section names.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Data. Trees of 8,627 gene families (HOVERGEN release 36, MEGA2 neighbor joining) were screened for strict orthology (no duplications since the common ancestor, at least three sequences), leaving 3,132 families. Sequences per group: primates 5,618, sciurognath rodents 8,142, artiodactyls 2,042, lagomorphs 573, carnivores 483, hystricognath rodents 205, perissodactyls 145. Only sites that are fourfold-degenerate in both sequences count (average 245 sites, 15.7% of a 1,568 bp cDNA, in 3,722 human-mouse genes; Fig. 1).

Tests. Distances (d4) are averaged over genes. The expected variance is the sum of the estimation variance and a Poisson variance. For human and mouse 2,019 genes passed (Fig. 3); gene proximity was tested with 1,901 genes in 108 conserved segments of at least five genes (Fig. 4). Time versus distance in Fig. 5 uses pairs from human-chimpanzee (5.5 My, 6,302 sites) up to primates-sciurognath rodents (115 My, 543,962 sites); the legend lists every pair, date and number of sites. For the fossil-based line they used fossil dates for intraordinal splits and 90 My for superordinal ones, leaving out within-sciurognath splits as controversial.

Interpretation. Fig. 6 gives relative rates using an outgroup (marsupials for primates and rodents). Differences are about 9% between primates and rodents and 10 to 11% between canids and felids or between murines and cricetines. The authors conclude that time, not generation length, drives neutral mutation, and that earlier large rate differences came from genes with heterogeneous patterns.

**Quotes.**

- "Our results suggest that the average mammalian genome mutation rate is 2.2 × 10−9 per base pair per year" (Abstract)
- "sequences of the same gene in human and mouse are evolving with significantly different evolutionary substitution patterns in 1,703 of 3,722 comparisons (46%)" (Results and Discussion; Homogeneity of Substitution Patterns Between Lineages)
- "This yields an upper bound of 2.61 × 10−9 substitutions per site per year (Fig. 5b)." (Results and Discussion; Mutation Rates Among Mammalian Lineages)
- "For primates and rodents (using marsupials as an outgroup), the average rate difference in multigene analysis was ≈9%." (Results and Discussion; Mutation Rates Among Mammalian Lineages)
- "clearly there are no systematic relationships between the evolutionary rate and generation length" (Results and Discussion; Mutation Rates Among Mammalian Lineages)

</details>

<hr class="entry-sep" id="src-24">

### Zhang & Gerstein (2003). Patterns of nucleotide substitution, insertion and deletion in the human genome inferred from pseudogenes. Nucleic Acids Res 31:5338-5348.

[doi:10.1093/nar/gkg745](https://doi.org/10.1093/nar/gkg745) · [PubMed 12954770](https://pubmed.ncbi.nlm.nih.gov/12954770/) · Read: full text (PMC article page)

The authors use processed pseudogenes of ribosomal protein genes (copies made by L1 machinery that cannot be transcribed and so are free of selection) to read how DNA mutates in the human genome. They take 1,726 such copies, made by separate insertions, which cover over 700,000 bases from parts of the genes that are identical in human and mouse. This lets them know the original base at each position. They count substitutions, small insertions and small deletions. Transitions (changes within purines or within pyrimidines) are about twice as common as transversions. Substitution rates depend on the neighboring base and on local G+C content. CpG sites change much faster than others. Deletions are about three times more common than insertions. Indel counts fall off with length like a power law, except that 3 bp deletions are more common than 2 bp deletions, which they study carefully. The data are from ribosomal protein gene copies only, so other sequence types may behave differently.

**Key findings.**

- Dataset: 1,726 processed pseudogenes, 744,201 bases analyzed, 66,086 substitutions, of which 70.6% are transitions (ratio 2.40); non-CpG 67.3% (ratio 2.06), CpG 83.7% (ratio 5.13) (Results; Table 1).
- Substitution fractions: about 90% of non-CpG bases unchanged; CpG C and G change in 32 to 33% of cases against 7.5% for non-CpG (Table 1).
- Neighbor effects: for example A to C is more than twice as frequent in TpA as in ApA (Neighboring effects on the substitutions).
- Indels: 3,740 deletions against 1,291 insertions (2.90:1); mean length 4.2 bp (deletions) and 4.3 bp (insertions), median 2; 42% of deletions and 46% of insertions are 1 bp; power-law fit f_k = a x k^-b with a = 0.48, b = 1.51 for deletions and a = 0.53, b = 1.60 for insertions (Length distribution of insertions and deletions).
- Observed 1, 2 and 3 bp deletions: 1,588, 477 and 565; a simulation gave relative rates of 1:0.29:0.36, so simultaneous 3 bp deletions are 1.24 times as likely as 2 bp (Higher frequency of 3 bp deletions).

**⚠ Weaknesses and contradictions.** - Only ribosomal protein pseudogenes (conserved coding sequence, high G+C) were used; the authors expect the same may apply to other regions but plan to test other repeats and genomes (Conclusion). Pseudogene starting G+C differs from the genome average (Results).
- The ancestral base is inferred from the human-mouse consensus, so about 7% of positions are ambiguous and the method misses changes at sites that differ between human and mouse (Methods; Results).
- Internal inconsistencies in the text (reader's note): the section heading "Transversions are more frequent than transitions" contradicts the abstract and Table 1 (transitions are about twice as common); the Introduction gives 53,024 substitutions, but in Table 1 that is the non-CpG count and the total is 66,086.
- Pseudogene age is not given, so a rate per year cannot be derived from this paper; it gives proportions and patterns only (reader's note). This differs from the rates per year of Kumar and Subramanian 2002 and the pseudogene rate used by Marchani et al. 2009 (taken from Nachman and Crowell 2000, not from this paper).
- The 3 bp deletion explanation (replication slippage and mismatch repair) is speculative and the authors say experiments are needed (Biological implication).
- The page numbers are not in the PMC text, so locators above are section names.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Material and methods. From a previous genome survey of about 2,000 near-complete RP pseudogenes, copies from recent duplications were removed after viewing neighbor-joining trees, leaving 1,726 independent insertions. For 79 RP genes, 89% of the coding DNA is identical in human and mouse, 7.1% shows transitions and 3.6% transversions; only the identical parts were used as the ancestral reference, so about 7% of pseudogene bases were ambiguous. Pseudogenes were aligned to the genes by CLUSTALW and by a codon-based Perl script, and checked by eye. They report substitution rates K (per base of each type) and proportions P (among observed changes), separately for four groups of local G+C content using 50,000 bp of flank.

Substitutions. Table 1 gives per-base outcomes: A 5.7% substituted, T 6.8%, C 11.4%, G 11.5%; CpG sites 32 to 33%. They link CpG loss to methylation and C to T deamination. Pseudogenes start with higher G+C than the genome and drift toward lower G+C. Figs. 1 and 2 show that C:G to T:A is more frequent than A:T to G:C, more so in G+C-poor regions, but the difference is much smaller when normalized by the number of changes (proportions), and G+C content had little effect on the proportions. They conclude that rate variation across G+C classes is mostly about base stability and not direction of change.

Indels. Indels longer than 60 bp were excluded. Deletion lengths follow a power law (Fig. 3B), but 3 bp deletions break the trend (Fig. 3A, 4A). Alternatives tested: extra amino acids in the human genes (not supported, since 3 bp insertions are not raised, and the excess appears in all codon frames, Table 2, although it is highest between codons), and chance combination of 1 and 2 bp deletions (simulation, 100 runs). The authors link the excess of 3 bp deletions to the scarcity of 3-mer microsatellites and suggest a slippage and mismatch repair bias, and say this is speculative.

**Quotes.**

- "Overall, we found that nucleotide transitions are more common than transversions, by roughly a factor of two." (Abstract)
- "Overall, we found that deletions are about three times more common than insertions (3740 versus 1291)." (Abstract)
- "Except for those in the CpG di-nucleotides, on average ∼90% of the nucleotides in the RP pseudogenes remained unchanged from their original type in the genes." (Results and Discussions; Transversions are more frequent than transitions)
- "the frequency of 3 bp deletions (in contrast to 3 bp insertions) violates this trend, being considerably higher than that of 2 bp deletions." (Abstract)
- "the observed excessive 3 bp deletions cannot be fully attributed to amino acid insertions in the functional RP gene sequences." (Results and Discussions; Higher frequency of 3 bp deletions)

</details>

<hr class="entry-sep" id="src-25">

### International Human Genome Sequencing Consortium (2001). Initial sequencing and analysis of the human genome. Nature 409:860-921.

[doi:10.1038/35057062](https://doi.org/10.1038/35057062) · Read: repeat and substitution-rate sections only (owner's PDF): "CpG islands" (p. 877), "Repeat content of the human genome" through age distribution, GC distribution of Alu, biases in human mutation and chromosome Y (p. 879-887). Text from C:\work\SINE_master_gene\text\35057062.txt (columns interleave; table 11 labels are partly shifted). Not read: the rest of the paper.

The paper counts the repeats of the draft human genome: 45% is recognisable transposon-derived sequence, including 13% SINEs (1.5 million copies) of which Alu is 10.6%. Each copy was compared with the inferred ancestral consensus; percent divergence was turned into an age, which shows that most repeats are older than the placental mammal radiation and that Alu had a burst around 40 million years ago and activity fell after that. Young Alus lie in AT-rich DNA like LINEs, while older Alus are progressively concentrated in GC-rich DNA, a 13-fold enrichment in under 30 Myr. The paper also notes that CpG decays quickly by methylation and that substitution patterns depend on regional GC content.

**For the master-copy model.**

- SINEs 1,558 thousand copies, 359.6 Mb, 13.14% of the genome; Alu 1,090 thousand copies, 290.1 Mb, 10.60%; Alu is the only active human SINE; MIR and Ther2/MIR3 inactive (Table 11, p. 879-880).
- Method: each of three million repeats compared to the consensus of its subfamily; divergence converted to Jukes-Cantor substitutions K = -3/4 ln(1 - 4/3 p); CpG sites in the consensus excluded because C->T at CpG is about tenfold higher than other transitions (Fig. 18 legend, p. 881).
- Calibration: substitution rate in the last 25 Myr from relative rate test (old world monkeys diverged about 25 Myr; new world monkeys outgroup); human-gibbon 20-30 Myr, old world monkey 25-35, prosimian 55-80, eutherian radiation about 100 Myr (p. 881).
- Alu cohorts in Fig. 23: AluY under 1% divergence (under 1 Myr), AluY 1-4% (1-5 Myr), AluY over 4% (5-30 Myr), AluSc (25-35 Myr), AluS (35-60 Myr), AluJ/FAM (60-100 Myr); divergences include CpG sites (p. 884). Alu lineage at least 80 Myr old, L1 at least 150 Myr (p. 882).
- Alu burst peaking about 40 Myr ago; transposon activity fell over the past 35-50 Myr (p. 882).
- Human vs mouse neutral rate: substitution level 1.7-fold higher in mouse (22 families predating the split); ratio about 1.7-fold over the past 100 Myr to 2.6-fold over the past 25 Myr (p. 883).
- CpG about one-fifth of the expected frequency (4% expected) because methyl-C deaminates to T (p. 877). Regional bias: equilibrium constant K = 2.5, 1.9, 1.2 in 37, 43, 50% GC; expected equilibrium GC 29, 35, 44%; GC expected about 7% lower (p. 886). Male-to-female mutation ratio about 2.1 (mY:mX = 1.57) (p. 887). LINE1 copies average 900 bp (truncation) (p. 879). Small-deletion rate 75-fold higher in flies than mammals; half-life of non-functional DNA 12 Myr (fly) vs 800 Myr (mammal) (p. 882-883).

**⚠ Weaknesses and contradictions.** - Draft sequence with repeat counts "obviously underestimated" and the time calibration "may not be constant over time or between lineages", to be revisited (p. 881). Divergence uses the Jukes-Cantor model, which "tends to underestimate higher substitution levels" (Fig. 18 legend, p. 881). The 1.7-fold mouse/human figure is "not shown" and probably an underestimate (p. 883). Old repeats are lost by deletion and hard to detect (p. 882).
- Consensus-based divergence and ages: Wacholder et al. 2014 (relayed, not read) argue this overestimates divergence times, which applies to the Alu ages in Fig. 23. The relayed 2.2e-9 per bp per year of Kumar and Subramanian agrees with the Mouse Genome paper's human lineage rate, but this paper gives no per-year rate (none found). Relation to Xing 2004: this paper's tenfold CpG figure compares C->T at CpG with other transitions, Xing's 6 compares CpG with non-CpG substitution density of all types; different quantities, no direct conflict.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

The census used RepeatMasker (09092000, sensitive) with RepBase 5.08 on the draft sequence: SINEs, LINEs, LTR and DNA transposons are 13%, 20%, 8% and 3%; total 44.83% (Table 11, p. 880-881). The age profile (Fig. 18, p. 881) is given in 1% divergence bins and in four 25-Myr bins: most repeats predate the eutherian radiation, DNA transposons were inactive in the last 50 Myr, LTR retroposons (ERVL, MaLR) died out about 40 Myr ago. LINE2 extinction 80-100 Myr ago is linked to the end of MIR (p. 882). In the mouse, activity did not decline (p. 882-883).

GC distribution (Fig. 22-25, p. 884-885): LINEs are about fourfold enriched in AT-rich DNA, Alu up to fivefold lower there. Young Alu behave like LINEs; progressively older Alu are more GC-biased, so the remodelling is not an insertion preference. Authors consider deletion bias, negative selection in AT-rich DNA and positive selection in GC-rich DNA, and favour selection (with the proposal that SINE RNAs have a function). Chromosome 19 holds 5% of Alu in 2% of the genome (p. 885).

Substitution bias (Fig. 27-28, p. 886): 80,000 substitutions in five DNA transposons grouped by flanking GC (CpG excluded) show a GC-dependent matrix; repeats shift in GC content with age toward their surroundings. Chromosome Y repeats are younger (p. 887).

**Quotes.**

- "For example, the substitution rate over roughly the last 25 Myr in the human lineage can be calculated by using old world monkeys (which diverged about 25 Myr ago) as a sibling species and new world monkeys as an outgroup." (p. 881; Age distribution)
- "Indeed, apart from an exceptional burst of activity of Alus peaking around 40 Myr ago, there would appear to have been a fairly steady decline in activity in the hominid lineage since the mammalian radiation." (p. 882; Age distribution)
- "In an analysis of 22 such families, we found that the substitution level was an average of 1.7-fold higher in mouse than human (not shown)." (p. 883; Age distribution, comparison with mouse)
- "Strikingly, recent Alus show a preference for AT-rich DNA resembling that of LINEs, whereas progressively older Alus show a progressively stronger bias towards GC-rich DNA." (p. 884; Distribution by GC content)
- "As a result, methyl-CpG dinucleotides steadily mutate to TpG dinucleotides." (p. 877; CpG islands)

</details>

<hr class="entry-sep" id="src-26">

### Mouse Genome Sequencing Consortium (2002). Initial sequencing and comparative analysis of the mouse genome. Nature 420:520-562.

[doi:10.1038/nature01262](https://doi.org/10.1038/nature01262) · Read: repeat and substitution-rate sections only (owner's PDF): summary (p. 520), CpG islands (p. 529), Repeats (p. 529-534, Tables 5-6, Fig. 10-13), Rate of neutral substitution (p. 549) and the local-GC dependence of rates (p. 553-554). Text from C:\work\SINE_master_gene\text\nature01262.txt (columns interleave; exponents appear as "1029" for 10 to the minus 9). Not read: the remaining sections.

The mouse genome has fewer recognisable repeats than human (37.5% vs 46%) but only because mouse changes faster and loses old repeats. Mouse has more lineage-specific repeats (32.4% vs 24.4%). Comparing 18 repeat subfamilies that already existed before the split, mouse copies are about twice as diverged as human copies. Using ancestral repeats aligned between the genomes, the neutral change since the split is 0.46-0.47 per site, about 0.31 in mouse and 0.16 in human. Mouse has four SINEs (B1, B2, ID, B4) against one in human (Alu). SINE density correlates strongly between human and mouse orthologous regions.

**For the master-copy model.**

- Ancestral repeats: median divergence of 18 pre-split subfamilies shows about 2-fold higher substitution in mouse; human least-diverged ancestral repeats about 16% mismatch, 0.17 per site; mouse at least 26-27%, about 0.34; total 0.51 (p. 530-531).
- Per year, assuming a 75 Myr split: 2.2 x 10^-9 (human lineage) and 4.5 x 10^-9 (mouse lineage) (p. 531). Alignment-based: 165 Mb ancestral repeats, 66.7% identity, REV model gives 0.46-0.47 substitutions/site, split about 0.31 (about 4 x 10^-9/yr) mouse and 0.16 (about 2 x 10^-9/yr) human (p. 549).
- Mouse rate "currently" about fivefold higher per year (from mouse-rat and human-gibbon, 20-25 Myr); human rate greater per generation, generation time at least 20-fold longer (p. 532). Table 6 mouse/human ratios per family range 1.57-1.96 (JC), adjusted 1.63-1.98 (p. 531).
- Small indels (under 50 bp): deletions outnumber insertions by at least 2-3 fold in both species; loss at least twofold higher in mouse (p. 531). Large-deletion rate in mouse about 45%, twice human (p. 549, as read in text).
- CpG: about fivefold under-represented in human and mouse; mouse has about 15,500 CpG islands vs 27,000 in human (p. 529). Mariner copies: non-CpG substitution 8% (HSMAR1, human) vs 22% (MMAR1, mouse), 97% identical to each other (p. 533).
- SINE copy numbers (Table 5, p. 531): SINEs 1,498 thousand, 202.9 Mb, 8.22%; B1 564 thousand, 67.3 Mb, 2.66%; B2 348 thousand, 59.6 Mb, 2.39%; B4/RSINE 391 thousand, 57.1 Mb, 2.36%; ID 79 thousand, 5.3 Mb, 0.25%; human Alu 10.74% (the human column). B1 and Alu both derive from 7SL; B2 is tRNA-derived; ID is BC1-related (2-4,000 in mouse, over 130,000 in rat since the mouse-rat split) (p. 533).
- Ancestral repeats are 5% of mouse vs 22% of human genome; RepeatMasker detection falls off above about 37% divergence; human data reach back 150-200 Myr, mouse 100-120 Myr (p. 530, 532).

**⚠ Weaknesses and contradictions.** - The twofold ratio is an average over the whole period since the split and the factors "likely an underestimate because of an ascertainment bias against the most diverged copies" (Table 6 note and p. 531-532 text); the speciation time of 75 Myr is assumed (p. 531). The authors note that the draft WGS assembly misses young repeats (p. 532-533). Divergence is relative to consensus; Wacholder et al. 2014 (relayed) would predict overestimated divergence.
- Agreement: the human-lineage 2.2 x 10^-9/yr here (p. 531) matches the Kumar and Subramanian value relayed by the owner (2.2e-9 per bp per year); the 4.5 x 10^-9 mouse figure is higher. This paper's CpG statement is qualitative (fivefold under-representation), so no conflict with Hwang & Green can be tested from it. Conflict with the IHGSC paper: the human paper gives 1.7-fold (2.6-fold in the last 25 Myr) while this gives about 2-fold; the authors present these as consistent.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Repeats were detected with RepeatMasker (July 2002, RepBase 5.3) on the mouse WGS assembly (Table 5, p. 531). Lineage-specific repeats were defined as present in one lineage only; families with 15-19% average divergence in human were checked individually. The transposition rate is "fairly constant in mouse" but peaked at 40 Myr and then plummeted in human (Fig. 10, p. 532). The assembly misses very young repeats, so the first mouse divergence bin is artificially low (p. 532).

Rate estimation (Table 6, p. 531): for 18 subfamilies (L1MA6-10, L1MB, L1MC, MaLR MLT1, DNA MER20, MER33, MER53, Tigger6a, and others) the median mismatch and a JC-corrected level were computed in each genome; the ratio is 1.57-1.96. The authors note this is an average since the split including a period of similar rates. Simulation shows that adjusting human ancestral repeats to mouse rates leaves 6% recognisable, matching the 5% observed in mouse (p. 532).

SINE comparison (p. 533-534): lineage-specific SINE density correlates strongly between orthologous 100-kb (human) windows and mouse; B1 vs Alu r2 = 0.784; SINE density in the other species predicts better than local GC content, so SINE density follows features correlated with but not identical to GC. L1 correlation is weaker (r2 about 0.45). Local rates in ancestral repeats vary with GC content in a quadratic way, and the pattern persists if CpG substitutions are removed (p. 554).

**Quotes.**

- "The neutral substitution rate has been roughly half a nucleotide substitution per site since the divergence of the species, with about twice as many of these substitutions having occurred in the mouse compared with the human lineage." (p. 520; Introduction)
- "In human, the least-diverged ancestral repeats have about 16% mismatch to their consensus sequences, which corresponds to approximately 0.17 substitutions per site." (p. 530-531; Higher substitution rate in mouse lineage)
- "we estimate that neutral divergence has led to between 0.46 and 0.47 substitutions per site" (p. 549; Rate of neutral substitution)
- "indicate that the current substitution rate per year in mouse is probably much higher, perhaps about fivefold higher" (p. 532; Higher substitution rate in mouse lineage)
- "In mammalian genomes, the palindromic dinucleotide CpG is usually methylated on the cytosine residue. Methyl-CpG is mutated by deamination to TpG" (p. 529; CpG islands)
- "The mouse B1 and human Alu SINEs are unique among known SINEs in being derived from 7SL RNA" (p. 533; Differences between mouse and human)

</details>

<hr class="entry-sep" id="src-27">

### Giordano J, Ge Y, Gelfand Y, Abrusan G, Benson G, Warburton PE (2007). Evolutionary history of mammalian transposons determined by genome-wide defragmentation. PLoS Comput Biol 3:e137.

[doi:10.1371/journal.pcbi.0030137](https://doi.org/10.1371/journal.pcbi.0030137) · Read: full text (Europe PMC PMC1914374)

The authors date transposable elements (TEs) without using sequence divergence at all. They use the fact that a newer TE inserts into an older one and splits it. Their program TCF takes RepeatMasker fragments in the human genome (hg18), glues fragments of the same TE back together, and counts how often each TE interrupted each other TE. This gave 307,412 clusters with 636,125 interruptions covering 542 Mbp (about 19 % of the genome, over 40 % of all TE base pairs). From the 360 x 360 count matrix for the best-connected TEs, a hill-climbing method (IMA, run 100,000 times from random orders) finds the order that puts the fewest counts where an old TE would have interrupted a newer one. The resulting order matches known L1, Alu and DNA transposon chronologies, and agrees broadly with median divergence from the consensus. Six more mammals (chimp, rhesus, cow, dog, rat, mouse) were treated the same way, and the pairwise agreement of orders gave a species tree.

**For the master-copy model.**

- Divergence-from-consensus ages assume a constant molecular clock; substitution rates also depend on the element's CpG content because CpG mutates faster, and rates differ between species, chromosomes and regions (Introduction).
- IMA gives an age order independent of sequence: older TEs are heavily interrupted and do not interrupt newer ones; ordering agreed with divergence in general, with the L1PA series in numerical order of age (Interruptional Matrix Analysis; Chronological Order of Human TEs).
- The youngest and only active L1, L1Hs, was placed slightly before the inactive L1PA2: a case where an insertion-based order and an expected succession disagree (Interruptional Matrix Analysis).
- Positional distributions of subfamilies overlap, which the authors read as continuous, overlapping evolution of subfamilies rather than sharp bursts (Chronological Order of Human TEs).
- Non-autonomous DNA transposons (for example MER44a-d with Tigger7, Charlie12 with MER30, MER107) were placed in time next to their autonomous partner without using sequence; MER46c (divergence 24.9 % versus 14-15 % for other Tigger4 members) was placed far from Tigger4 (Analysis of DNA Transposons).
- Alu: AluSx at position 317 of 360 interrupts many older elements and is interrupted by few; Alu subfamily order is "consistent with published reports" (Interruptional Matrix Analysis; Chronological Order).

**⚠ Weaknesses and contradictions.** The method only gives relative order, not absolute age or copy numbers, and nothing on the master or on CpG decay in copies. It depends on RepeatMasker fragmentation and subfamily labels (the authors say it is "completely dependent on Repeat Masker data") and tends to misplace highly diverged elements (rat MIR/L3 appear "recent" in rat, probably misidentification) (Discussion; Analysis of Additional Mammalian Genomes). IMA is a hill climb with only local minima, so a consensus of 100,000 runs is used and errors in defragmentation preclude a single solution; counts for pairs with contemporary activity sit above the diagonal and are ambiguous (Interruptional Matrix Analysis). Elements with few interactions are excluded. Outliers were removed by hand (e.g. MLT1F1 into L1MC3, 114 times). The paper says nothing on how many source genes there are. Conflicts with Shen 1991, Price 2004, Xing 2004, Batzer and Deininger 2002: none found; it supports "overlapping subfamily activity" (continuous overlap) which is compatible with more than one source active at a time, but the authors do not draw that conclusion.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

TCF joins fragments with the same name, same strand and at most 500 bp of non-masked DNA between them, ordered by the difference in repeat index (overlap allowed up to 50 % of the smaller fragment). It tags 3,101 intact LTR elements and 2,273 L1 5' inversions so these count as single events, removes 40 tandem-repeat clusters, large arrays and segmental duplications. The matrix uses TEs with at least 29 % connectedness: 360 TEs, over 95 % of TEs and over 92 % of interruptions. The penalty is the sum over the upper triangle with a log damping for counts above 3; a random order scores about 45,000 and a converged run about 7,800 after about seven rounds. The state space is 360! (about 10^500 orders), so the final order is the median position over 100,000 runs, and the spread of positions is read as the time span of activity.

DNA transposons: with 45 more elements (405 total), two MER1 and MER2 radiations, with a second MER1 period after MER2. Other genomes: connectedness 30 % for chimp and rhesus, 10 % for cow, dog, rat and mouse; 40,000 runs each. Elements match between species if mean positions fall in the central 90 % of the other's distribution. Tree distance = mismatches / (matches + mismatches), oldest elements excluded (above position 49 in human). Figures: Fig. 2 (matrix before and after), Fig. 3 (order of 360 TEs, L1 subfamilies), Fig. 4 (MER1 and MER2), Fig. 5 (seven genomes).

**Quotes.**

- "Analysis of TEs in the human genome revealed ∼600,000 examples where TEs have transposed into and fragmented other TEs, covering >40% of all TEs or ∼542 Mbp of genomic sequence." (Abstract)
- "However, these divergence-based classifications are limited by the assumption that the mutation rate, or molecular clock, has been constant both over time and between the different classes of transposable elements" (Introduction)
- "Substitution rates will depend on the original sequence of the element, especially the CpG frequency, because of its higher mutation rate." (Introduction)
- "A notable discrepancy is the placement of L1Hs, the newest and only remaining active L1 element in the human genome, slightly before the inactive L1PA2 in the chronological order" (Interruptional Matrix Analysis)
- "The fact that these positional distributions overlap within each subfamily support the continuous evolution of these elements over time" (Chronological Order of Human TEs)

</details>

<hr class="entry-sep" id="src-28">

### Roy-Engel AM, Salem AH, Oyeniran OO, Deininger L, Hedges DJ, Kilroy GE, Batzer MA, Deininger PL (2002). Active Alu element "A-tails": size does matter. Genome Res 12:1333-1344.

[doi:10.1101/gr.384802](https://doi.org/10.1101/gr.384802) · Read: full text (royengel_2002_genomeres.txt)

The authors measured the length of the A-rich tail at the 3' end of Alu elements of different ages and of 16 Alu inserts that caused human disease, which are the most recent inserts known. Old Alu copies (J and S) had a mean tail of 21 A and the young Ya5 of 26, while the disease inserts all had tails of 40 to 97 bases, mean 58. Only about 1000 of more than one million genomic Alus have 40 or more unbroken A's, and they are enriched in young subfamilies. They searched the genome for copies identical to the Ya5a2 Alu that inserted into the NF1 gene of one patient: of 19, only 5 had tails of 40 or more, and only two loci in the father or patient had a tail long enough to be the source. Tails of a single locus vary between people. They propose that tail length is one main factor for activity, with a model involving poly(A) binding protein. The data are correlations on small groups, and the model is described by the authors as highly speculative.

**For the master-copy model.**

- Mean A-tail (Table 1, p. 1335): Alu J and S 21 +/- 8 (n=100); Yb8 28 +/- 9 (79); Ya5 26 +/- 9 (235); Ya5a2 30 +/- 11 (23); Alu "disease" inserts 58 +/- 19 (16); L1 Ta 41 +/- 20 (50); L1 "disease" 77 +/- 33 (14). Disease Alu tails were all 40-97 bp (abstract, p. 1333).
- Tails shorten over time: distributions in groups with large n roughly fit a Poisson distribution, "various forces" shrink tails to an equilibrium value; older Alus have shorter tails than young ones (p. 1335). The tail in one eya1 insert went from A97 to A31 in a single generation (p. 1339).
- Only about 1000 of more than 1.1 million Alus have 40 or more A's; 1022 were retrieved (J 74, S 465, Y/Yc1 313, Ya5/Ya5a2 113, Yb8/Yb9 57); with 50 A's, 126. The share with long tails falls with subfamily age: Ya5/Ya5a2/Ya8 4.1%, Yb8/9 3.0%, Y 0.17%, S and J 0.06% (Table 2, p. 1337; text p. 1335).
- Of 19 genomic Alus 100% identical to the NF1 Ya5a2 insert, only 5 had tails of 40 or more; in the patient and father only two loci carried an allele with a tail long enough to serve as the source (p. 1335). Observed tail length can differ between individuals at one locus (p. 1335).
- Source and master terms: "any element that has made at least one copy is considered a source element"; "master" is used for those that amplified efficiently over a long period; older subfamilies make up about 85% of Alu copy number and "appear to be incapable of retroposition" (p. 1334).
- Older elements also have accumulated mutations, both CpG and non-CpG, and 5' truncation and A/B box mutations, which may abolish activity (p. 1338).

**⚠ Weaknesses and contradictions.** - The disease group is small (16 Alus) and defined as recent by assumption, not by dating (p. 1334). The source test uses one patient's family, with only the father's DNA, and the authors say exhaustive analysis of all alleles was not done (p. 1335).
- The tail search counts only unbroken runs of 40 or 50 A's, so tails with an interruption are not counted (p. 1335, Methods p. 1342). Genome-draft tail lengths may include cloning or assembly errors; the authors note PCR and cloning could create size variation (p. 1335).
- Transcript enrichment comes from cultured cells, not germ cells, and is "only an approximation" (p. 1339). The PABP model is "highly speculative" (p. 1341).
- Conflict with Deininger et al. 1992? None: the paper's co-author group states that "very few Alu elements are capable of amplification at any given time" (p. 1334), in line with that view, while Price 2004 gives at least 143 sources over time. The paper defines "source" and "master" separately, so the three counts are of different things (reader's note).
- Conflict with Shen et al. 1991: this paper describes subfamilies as showing "a generally sequential amplification" (p. 1334), which fits sequential masters, and does not argue a single master. No conflict stated.
- Kapitonov and Jurka 1996 rate and Xing et al. 2004 CpG ratio: the paper gives neither (it says only "(both CpG and non-CpG)", p. 1338). None found.
- Conflict with Bennett 2008: Bennett fixes tail length in its assay and finds core sequence decay decisive (p. 1880), while this paper makes tail length a principal factor; Bennett cites this paper and says tail length is not evaluated. A difference of emphasis, not of data.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Definitions and sources (pp. 1334-1335, 1341). A-tail length is the number of bases from the last base of the Alu consensus to the 3' flanking direct repeat, counting any A at the start of the repeat (Fig. 1). The old Alu set came from Alus of the Sc, Sx, Sg, Sq, Sp, Jo and Jb subfamilies in three gene sequences (FAA, NCF1, RRM1); the young subfamilies from earlier BLAST databases; 16 disease-causing Alu inserts; 50 L1 Ta copies and 14 recent or disease L1 inserts (Methods, pp. 1341-1342).

Genome search (pp. 1335, 1337). BLAST of the draft genome for unbroken runs of 40 or 50 A's retrieved 1022 and 126 Alus (Table 2). Roughly half belong to the active Y, Ya5 and Yb8 subfamilies and half to the older J, Sx, Sg, Sc, so a long tail alone does not make an element active (p. 1337). Table 4 (p. 1340) combines a transcript enrichment factor (from earlier cDNA data, Shaikh et al. 1997) with the share of long-tailed members: the expected distribution among the 16 disease inserts correlates with the observed one, except that older S and J subfamilies are expected to give 4 of 16 and give 0 observed. The authors read this as other factors beyond tail and transcription limiting the old subfamilies (p. 1339).

NF1 source search and polymorphism (pp. 1335-1337). Table 3 lists the genomic tail length (draft), in patient and father, and allele frequency of seven loci identical to Ya5a2; for example AD11 had 53 in the draft, 35 in the patient and 51 in the father, and AD12 had 46 in the draft, 26-28 and 45 in the patient. Twelve Ya5a2 loci from at least 25 clones each, in four population groups, showed wide variation in tail length (Fig. 3) and in non-A bases within the tail (p. 1336). The authors propose that non-A bases might stop further shortening, or seed microsatellites (p. 1340). BC1 and ID (p. 1337). Across rodent BC1 loci, the A-richness of the 3' region parallels the ID copy number (Fig. 5): guinea pig has about 200 ID copies and a short A stretch, *Peromyscus* long stretches and high copy numbers; rat has about 125,000 copies but the BC1 gene makes only about 12,000. The mechanism proposed (pp. 1340-1341) is binding of poly(A) binding protein, one molecule per about 25 A, so that two molecules protect the first 40-50 bases of the tail from priming; the authors say this model is highly speculative.

**Quotes.**

- "Analysis of the draft sequence of the human genome showed that only about 1000 of the over one million Alu elements have tails of 40 or more adenosine residues in length." (p. 1333; Abstract)
- "The term `master' element is used to refer to elements that may have amplified very efficiently over a relatively long period of time" (p. 1334; Introduction)
- "The lengths of the A stretches in the disease Alu elements are all over 40 bp, and in the L1 elements only one is <40 bp with the rest being over 53 bp in length." (p. 1334; Results)
- "once the elements are within the genome, various forces act on the A-tails until they shrink to an equilibrium value" (p. 1335; Results)
- "There is an inverse correlation between the age of the Alu subfamily and the proportion of the members with long A-tails in the genome" (p. 1335; Results)
- "there is no question that A stretches are quite unstable in evolutionary terms and tend to approach the smaller size distribution relatively rapidly" (p. 1340; Discussion)

</details>

<hr class="entry-sep" id="src-29">

### Comeaux, Roy-Engel, Hedges & Deininger (2009). Diverse cis factors controlling Alu retrotransposition: What causes Alu elements to die? Genome Res 19:545-555.

[doi:10.1101/gr.089789.108](https://doi.org/10.1101/gr.089789.108) · [PubMed 19273617](https://pubmed.ncbi.nlm.nih.gov/19273617/) · Read: full text (PMC article page)

About 900,000 old Alu copies (subfamilies S and J) in the human genome seem dead, while about 200,000 young copies (Y and younger) include the few thousand Ya5 copies that make most current new insertions. The authors ask why the old copies are dead although many of them are still transcribed. They built a tagged Alu construct (AluYa5 with a neomycin marker) and changed one part of it at a time: the A-tail (the A-rich 3' end), its interruptions, the unique sequence between the A-tail and the first TTTT stop signal, and the right half of the element. They counted resistant HeLa cell colonies as a measure of new insertions, driven by the cell's own L1 protein or by added L1 protein. They also counted these features in random genomic copies (276 AluSx and 206 AluYa5 for the A-tail; 289 and 227 for the 3' unique region). Each feature lowers insertion by itself, but none explains the full gap, so they say the factors act together at different times in an element's life. Using these rules they point to one genomic copy on chromosome 14 as the likely source of an Alu insertion that caused cystic fibrosis in a patient. They state that this source assignment cannot be proven with absolute certainty. The results are from cell culture with a strong upstream promoter, so real copies in their own genomic setting may behave differently.

**Key findings.**

- Old copies are not silent: the paper cites that about 66% of Alu transcripts in cultured cells come from older subfamilies and under 1% from AluYa5, giving only about a sixfold per-copy transcription difference between old and young, whereas at least a 4500-fold difference in activity per copy is needed (Introduction).
- A-tail length: only a modest gain once the tail exceeds 20 bases. Interrupted tails lower insertion, and the kind of base matters (T much milder than C, C milder than G). In random copies, 66% of AluSx tails (183 of 276) contain a C or G against 16% (32 of 206) of Ya5; about 75% of Ya5 have pure A tails against 21% of Sx (Results, A-tail heterogeneity).
- 3' unique region: construct with 126 bp kept only 13% (added L1 protein) and 7% (cell's own L1) of the activity of the construct with no extra sequence, while RNA level stayed at 67%. So the effect is mostly after transcription (Results, 3' unique region).
- Length of the 3' unique region does not differ between Sx and Ya5 copies (P = 0.69); about 15 to 25% of copies have 15 bases or fewer. The authors estimate over 90% of new inserts have poor insertion ability, whatever the subfamily (Results; Discussion).
- Random right-half mutations from AluSx copies had effects from none to severe, not explained by RNA level (Results, Alu right monomer).
- Sum of the factors: about 6-fold (transcription) x 3-fold (subfamily changes) x 10-fold (A-tail) = 180-fold, still about 20-fold short; the authors expect random mutations to cover much of the rest (Discussion).

**⚠ Weaknesses and contradictions.** - Cell-culture assay with a strong 7SL upstream promoter; the authors say they cannot address how a copy's own flanking DNA affects transcription at its real genomic site (Discussion). HeLa cells may express more L1 than normal cells, so effects may be underestimates (Discussion).
- Overexpressed ORF2 protein changed the apparent activity of weak constructs, so results depend on the L1 supply used (Results, A-tail heterogeneity; Discussion).
- The 4500-fold figure is a minimum estimate and the factors measured add up to only about 180-fold; the authors say the rest is probably random mutations, which they did not model in the left half (Discussion).
- The source-element call for the CFTR insertion rests on 100% identity plus a shared A-tail T; they say it cannot be shown with absolute certainty (Results, Alu source element identification).
- Contradiction with the single master gene view: Shen et al. 1991 favored a single master gene, Deininger et al. 1992 a very small number; this paper says the truth is probably a mix of master loci and short-lived stealth sources, and that most copies are incompetent (Discussion). It treats Han et al. 2005 (stealth model) as compatible. Brookfield and Johnson 2006 argue the tree shape cannot tell the models apart.
- The page numbers are not in the PMC text, so locators above are section names.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Design. All constructs start from the AluYa5-neo retrotransposition cassette of Dewannieux and Heidmann; an MluI site was added in front of the A-tail and short oligonucleotides or PCR products were cloned in to set the A-tail, the 3' unique region or the right half. HeLa cells were transfected and selected with G418 for two weeks; each construct was done in three flasks and the experiment repeated three times, and counts are relative to a construct with 30 pure A (A30, set to 100%). Three kinds of L1 supply were used: the cell's own L1 (HeLa), an ORF2-only plasmid, or a wild-type L1 plasmid (intermediate results). Steady-state RNA was checked by Northern blot or qRT-PCR, and no clear link to the activity differences was found (Methods).

A-tail results. Fig. 2 shows only a modest benefit above 20 A. Fig. 3 shows most AluSx have their longest pure A stretch well below 20. Interrupting a 30-A tail lowered activity (Fig. 4A, 4B); under overexpressed ORF2 protein some weak constructs looked better (A3C 5% with the cell's own L1, 25% with extra ORF2; A3T about 50% with own L1 but nearly full with extra ORF2), so the authors say overexpression can mask weak Alus. Placement of the interruptions matters: A3TC and A14TCTCTCT have the same number of non-A bases but differ significantly. Table 2 compares tail composition in Sx and Ya5: Sx tails have over eight times as many C and G interruptions.

3' unique region. Sequences 15 to 126 bp long, taken from flanks of de novo L1 insertions in cell culture, were placed between a 30-A tail and a TTTT terminator (Table 1). Even short additions lowered insertion strongly (Fig. 5A); the Northern blot (Fig. 5B) showed only modest RNA differences. Genome counts (Fig. 5C): 25% of Sx copies had 15 bases or fewer; about 10% of Sx copies carry a premature Pol III stop inside the element; without them 17% have 15 bp or less; 15% of Ya5 have 15 bp or less.

Source element. Using the Alu insert in the CFTR gene reported by Chen et al. 2008, a genome search gave one Alu with 100% identity, on chromosome 14. It shares a T in the A-tail, has a 34-base tail with little disruption and a 0 bp 3' unique region, matching the authors' rules of an active copy (Fig. 7). The paper presents this as likely, not proven. In the Discussion they say the truth for master genes is probably a mix: a few loci stay active for long (master loci), some are briefly active (the stealth model of Han et al. 2005), and most are incompetent. They also suggest the youngest copies may be the only ones with every feature needed, because selection has not yet removed the most active ones.

**Quotes.**

- "suggesting that there must be at least a 4500-fold enrichment in activity per Ya5 copy relative to the old Alu subfamily members." (Introduction)
- "Relative to the A30-0 construct, the A30-126 construct maintains only 13% and 7% effectiveness under exogenous and endogenous ORF2p conditions, respectively" (Results; 3' unique region)
- "only 25% of the Sx elements had 3′ unique regions of 15 bases or less" (Results; 3' unique region)
- "Thus, we estimate that >90% of new Alu inserts have relatively poor insertion capability even if they insert in a genomic region that allows them to transcribe actively." (Discussion)
- "the truth is probably a mix of these ideas, with the likelihood that a relatively few loci maintain activity for a longer period of time (master loci)" (Discussion)
- "we have the potential for 180-fold regulation. This is still ∼20-fold short of explaining the full regulation" (Discussion)

</details>

<hr class="entry-sep" id="src-30">

### Wagstaff, Hedges, Derbes, Campos Sanchez, Chiaromonte, Makova, Roy-Engel (2012). Rescuing Alu: recovery of new inserts shows LINE-1 preserves Alu activity through A-tail expansion. PLoS Genet 8:e1002842.

[doi:10.1371/journal.pgen.1002842](https://doi.org/10.1371/journal.pgen.1002842) · Read: full text (owner's PDF, 10.1371_journal.pgen.1002842.pdf; text extracted with pdftotext). Pages are the journal's e1002842 page numbers 1-11; supplementary figures/tables are not in the PDF.

The team built an Alu construct that can be fished out of cells after it jumps, and recovered 226 new Alu insertions in HeLa cells driven by L1 proteins. Nearly all (96%) looked like normal L1-driven insertions; only 3.5% were 5' truncated, less than half the genomic rate. The new copies preferred gene-rich, GC-rich and SINE-rich regions. The main finding: the poly(A) tails of new copies were longer than the tail of the parent, often more than doubled, and this happened during reverse transcription by L1 ORF2, not in the RNA. The authors propose this is how Alu keeps getting fresh active source copies, because tails of old copies shrink and degrade.

**For the master-copy model.**

- 226 recovered inserts (178 driven by ORF2 alone, 48 by full-length L1), no significant difference between drivers; 96% show direct repeats (5-27 bp, mean 14.0 +/- 3.0 bp), A-rich tail and L1 endonuclease site 5'-TTTT/AA-3' (p. 2, Table 1 p. 4).
- 5' truncation: 8 of 226 (3.5%) vs about 10% of genomic Alu; 96.5% full length (abstract p. 1; p. 2).
- Parent tails: A30D (three A10 segments with CT and TAC disruptions, 35 bp) and A70D (four A17-18 segments with three disruptions, 82 bp). 14 fully analysed inserts for A30D, 91 for A70D (p. 4).
- A30D: median terminal polyA segment 41.5 bp, about 4x the internal median (11 bp). A70D: medians 23.0 internal vs 42.0 terminal; 95.9% of terminal and 55.6% of internal segments expanded by 4 A or more (p. 4-5).
- Contractions only in terminal segments (17 inserts), attributed to internal priming (p. 5). Priming seldom within 20-25 bp of the start of a polyA segment (p. 4).
- Expansion absent from RNA (3' RACE: 1-3 A gains or losses per segment, more losses than gains) and not a cloning artifact (8 tails, 2444 bp, one A insertion) (p. 5-6). Five inserts carry duplicated non-A disruptions, evidence for slippage (p. 8).
- Only 6 point mutations in 52,039 bp of inserts (under 0.01%), no RNA-editing signature (p. 4). Rescue construct about 50% as efficient as parental (p. 2). 57.7% genic, 63.8% of genic inserts antisense (p. 3-4). Authors cite that Alu A-tails "mutate rapidly" and shrink, so source copies lose activity without tail re-expansion (p. 8).

**⚠ Weaknesses and contradictions.** - Tissue-culture, transient assay in HeLa with an engineered AluYa5 and artificial tails, 14 inserts for A30D ("much smaller" set, p. 4); the slippage mechanism is a model ("Although speculative", p. 8); PABP is a speculative candidate (p. 8). The claim that natural tails shrink rests on cited earlier work (refs 71, 72), not measured here (p. 8).
- Expansion here vs the usual SINE model of tail decay does not conflict: the paper says both happen (expansion at insertion, decay afterwards). Conflict with other papers in the batch: none found; the substitution papers excluded or ignored tails. Tail change is not tied to a rate per Myr, so it cannot be put in the same units.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

The vector derives from AluYa5-neoTET with a bacterial promoter, a minimal R6K origin (305 bp, T-runs removed to avoid pol III terminators) and a synthetic A-tail with non-A marks, so inserts can be rescued by digest, ligation and transformation (Fig. 1, p. 2-3, 9-10). Cells were transfected with L1 or ORF2 expression vectors and selected with G418 for 14-26 days before rescue. Rodent versions with B2 and BC1 gave 7 inserts (5 B2, 1 BC1 fully characterised) with the same L1 hallmarks (p. 2).

Integration analysis: insertion windows (203 of 1-Mb windows vs 2562 empty) were richer in genes, SINEs, conserved elements, GC and a recombination-hotspot 13-mer (Table 4, p. 6). Six inserts (2.7%) were recombination chimeras with a genomic Alu lacking direct repeats and two (0.8%) lacked endonuclease sites; one (clone 57) had no A-tail and a 99 kb rearrangement (p. 2-3).

A-tail analysis (Fig. 3, p. 7-8): A30D inserts nearly all primed at the 3'-most segment; A70D inserts mostly primed internally. Expansion occurred in all segments with a bias to the 3' end. The model (Fig. 4A, p. 9): the early RT-template duplex is weak, the cDNA dissociates or loops out and re-anneals 3', duplicating A-tail sequence; PABP may bias this. Fig. 4B: without expansion, new source elements would have shorter tails and the lineage could go extinct.

**Quotes.**

- "The A-tails of recovered inserts show significant expansion, with many at least doubling in length." (p. 1; Abstract)
- "The median terminal segment length (41.5 bp) for the A30D set is about 4 times longer than the median for internal segments (11 bp)" (p. 4; Results, A-tail expansion)
- "Almost all of the A70D terminal polyA segments (95.9%) show expansion of four adenosines or more, while just over half of the internal segments exceed this level of expansion (55.6%)." (p. 5; Results)
- "As time progresses, the A-tails of active Alu source elements shrink and degrade, decreasing their ability to support retrotransposition." (p. 8; Discussion)
- "Thus, the L1 ORF2 protein is not only essential for Alu retrotransposition, but also plays a critical role in Alu perpetuation by expanding the A-tail of new inserts." (p. 9; Discussion)

</details>

<hr class="entry-sep" id="src-31">

### Vassetzky NS, Borodulina OR, Ustyantsev IG, Kosushkin SA, Kramerov DA (2021). Analysis of SINE families B2, Dip, and Ves with special reference to polyadenylation signals and transcription terminators. Int J Mol Sci 22:9897.

[doi:10.3390/ijms22189897](https://doi.org/10.3390/ijms22189897) · Read: full text (Europe PMC PMC8466645)

The authors searched whole genomes for three SINE families that carry a polyadenylation signal (AATAAA) and a Pol III terminator at the 3' end ("T+" SINEs): B2 in mouse, rat, hamster, deer mouse and blind mole rat; Dip in the Gobi jerboa; Ves in the little brown bat. They split each family into subfamilies using long indels, and dated copies by mean similarity, by target site duplications (TSDs), by presence in 16 mouse strains, and by absence from a close relative. Young copies have long poly(A) tails, which shorten as copies age. The terminator at the end of a new copy is usually shorter than the one in its parent, but in old copies with tails below about 10 A the terminator often becomes longer again, which would restore the copy's ability to be transcribed. They also ran HeLa transfection tests of terminator and polyadenylation-signal efficiency. Young near-identical groups ("tribes") were found in all three families.

**For the master-copy model.**

- Subfamily succession in B2: B2d oldest, giving B2c (35-bp deletion) and B2b (11- and 28-bp deletions), then B2a by substitution of a 27-bp region (which gained the tau polyadenylation signal); B2a is 64 % of the 92,352 full-length monomeric mouse copies, mean similarity 83 % against 62 % (B2d) and 59 % (B2e) (Overview of B2 SINE Family; Table 1).
- Poly(A) tail decay with age: mean A-tail 58 bp in six recent mutagenic B2 insertions, 25 bp in copies found in 1 to 2 mouse strains, 10 bp in copies present in all 16 strains; decay is "particularly rapid in recently integrated copies" (Analysis of Transcription Terminators and A-Tails).
- Terminator decay and recovery: only 63 % of HeLa transcripts end at the last T of TCTTT and 33 % at the last T of TTTT, so terminators shorten per cycle; in old copies with A5-10 tails, efficient terminators (TCT>=4, T>=5) are 38 % against 2-3 % in long-tail copies (B2a); Dip_a 67 % and Ves_a 48 % in short-tail copies (Experimental Analysis; sections 2.2, 2.5, 2.6).
- Near-identical young tribes work as source evidence: B2 tribes of 19, 14 and 26 copies with 99.4 to 100 % internal similarity around three mutagenic insertions; Dip_a_Y1 1,789 copies at 98 % (about 2.4 Mya); Ves_a1Y 81 tribes, 2,359 copies, 18 to 48 % of copies identical in the four largest tribes (sections 2.3, 2.5, 2.6).
- The authors say recent Alu copies with very long tails "are inherited from very rare master copies", and that B2 differs in origin (B2 tails arise by polyadenylation of Pol III transcripts) (3.1. B2 Family).
- Subfamilies by single-nucleotide characters are called unreliable because of recombination or conversion (mm1, mm2 and the intermediate mm1o form a continuum); indels give a coarser but more reliable division (3. Discussion; 2.3).

**⚠ Weaknesses and contradictions.** Dating relies on indirect proxies: mean similarity, TSD fraction, number of mouse strains carrying a copy ("we assumed that copies found in a greater number of strains correspond to older ones") and a fixed 0.8 % per My clock that ignores CpG; samples are small for the key tail-versus-terminator tests (402 random B2a copies, 6 recent copies, 27 cDNA clones per terminator) (2.2; 2.3; 2.4). The terminator-elongation mechanism is unproven (replication slippage is only suggested); the transfection tests use plasmids in HeLa cells, not mouse. Dimeric copies (about 40 % of B2, 49 % of Dip) were excluded, and B2c, B2d, B2e, Dip_b and Ves_c are called T+ although their consensuses lack the terminator, an inference from rare copies (2.1; 3.1). The paper gives no count of source loci for any family, and its model says terminators in descendants derive from parent terminators, so a few parental copies are implied but not tested. The authors state that the older 31-subfamily division of Ves by Ray et al. is problematic because of recombination of diagnostic nucleotides (3.3), a direct disagreement with that earlier work (not in this batch). Relative to the background papers: B2 tails shorten with age as Deininger 2011 describes for Alu A-tails, but here the paper stresses that T+ SINEs make tails by polyadenylation and not by inheriting long tails; the Alu claim "very rare master copies" agrees in spirit with Price 2004 but no number is given. No CpG ratio is measured, so no conflict with Xing 2004 or Batzer and Deininger 2002 can be tested; no conflict with Shen 1991 found.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Searches used Smith-Waterman Perl scripts (at least 65 % identity, 90 % overlap), successive depletion of the genome with consensuses, MAFFT, and subfamilies from indels, patmatch, meshclust (id about 0.65) and the group's SubFam script; only subfamilies of at least 1 % were kept. Tribes came from meshclust at id 0.95 or 0.99. Mean similarity was computed on 100 random copies (alistat), TSDs with an own algorithm, and young copy ages with a rodent clock of about 0.8 % per My. B2: 153,991 hits in mm10, of which 18,757 B2-B2, 6,368 B1-B2 and 17,757 B2-B1 dimers were excluded, leaving 92,352 monomers in five subfamilies a to e. Dip: 1,276,950 hits (8.3 times B2), 655,514 monomers, subfamilies a and b (34-bp insertion in b), each with two variants; only about 20,000 (about 2 %) copies arose after the 20.5 My split from Jaculus jaculus. Ves: 378,564 copies, 11.5 % dimeric, three subfamilies a to c.

Experiments: HeLa cells were transfected with a mouse B2a copy (Mm14) with edited terminators; TCT4, TCT5 and T5 terminate effectively, TCTTT about 50 %, TTTT about 65 %, TATTT 42 %, TGTTT 20 %. Of AATAAA variants, only AATAAA (46 % polyadenylated) and ATTAAA (15 %) worked. Dip variants: T+ copies 48 % (a1), 62 % (a2), 21 % (b1), 30 % (b2) in random samples; all sampled A. bullata-specific Dip_b copies were T-. Conclusions list: minimal terminators TCT3, TAT3, T4; TCT3 and TAT3 survive twice as often as T4; terminators elongate as poly(A) shortens. Figures that matter: Fig. 1 (B2 consensus and similarity), Fig. 4 and 5 (terminator versus tail and age), Fig. 8 (3' ends of transcripts), Fig. 16 (model).

**Quotes.**

- "Young copies have long poly(A) tails; however, they gradually shorten in host generations." (Abstract)
- "Unexpectedly, the tail shortening below A 10 increases the incidence of terminator elongation by Ts thus restoring its efficiency." (Abstract)
- "The mean A-tail length was 58 bp in the recent copies; it was significantly lower (25 bp) in the copies limited to 1–2 mouse strains and further decreased to 10 bp in the copies specific for 16 strains" (Analysis of Transcription Terminators and A-Tails in B2a Copies of Different Age)
- "Apparently, long poly(A) tails in the recent Alu copies are inherited from very rare master copies" (3.1. B2 Family)
- "most sequences in this continuous series cannot be assigned to the subfamilies due to irregular combinations of the diagnostic characters" (3. Discussion)
- "The age of young SINE copies was evaluated considering that ~0.8% nucleotides change in 1 My in rodent sequences under no selective pressure" (4.1. Bioinformatics Methods)

</details>

<hr class="entry-sep" id="src-32">

### Arcot, Wang, Weber, Deininger, Batzer (1995). Alu repeats: a source for the genesis of primate microsatellites. Genomics 29:136-144.

[doi:10.1006/geno.1995.1224](https://doi.org/10.1006/geno.1995.1224) · Read: full text (owner's PDF, geno.1995.1224.pdf; no text layer, read from page images)

The authors asked whether microsatellites next to Alus arose because an Alu landed in an existing microsatellite, or because the Alu's own A-rich parts (middle region and 3' poly(A) tail) turned into microsatellites after insertion. They searched 345 human sequences with (AC)n repeats, and found that 17% of them sit in Alus, mostly in the 3' oligo(dA) tail, though Alus are only ~5% of the genome. They then compared three young human-specific Alus (A62, B65, D1) with the empty chimpanzee sites and compared three older Alu-linked (AC)n loci in several primates. In the chimpanzee, the empty sites had no microsatellite, and in two of three young cases the repeat appears to have arisen after insertion from the A-rich tail. In the third (A62), a TAAA dimer was already there and expanded after the Alu came in. Older loci show gradual change: for example a long run of adenines in gibbon and orangutan has become (AC)n in higher primates. The sample is only six loci, so the support is by examples.

**For the master-copy model.**

- Of 345 human sequences with (AC)n, 59 (17%) are in Alus: 44 (75%) in the 3' oligo(dA) tail, 14 (24%) in the middle A-rich region, 1 at the 5' end (p. 137). Table 2 lists 12 (middle) + 30 (tail) older-subfamily elements, which does not add to 59 and is not reconciled in the paper (p. 138).
- Young elements with perfect tails: A62 (HS-1), B65 (HS-1), D1 (Sb2) are absent from 15 nonhuman primates and have tails with microsatellite repeats; their preintegration sites in chimp have no microsatellite (p. 139).
- D1: a long run of adenines at the 3' end; the authors support a single A to T transversion in the tail followed by expansion/contraction (p. 142). B65: a shorter allele has the tail of 14 adenines and lacks the microsatellite (p. 140).
- Old loci: at Mfd 158 gibbon and orangutan have a long adenine run (A)26 / (A)17 in the middle A-rich region, replaced by (AC)n in higher primates; at Mfd 190 the human has only (AC)n while other primates have other repeat units (p. 139, p. 142).
- The authors note that more than 85% of Alus are of older subfamilies with shorter uninterrupted tails, and that young Alus keep longer tails with few mutations (p. 142).
- Allele frequency of the B65 Alu is about 70% in US Caucasians (0.68) and African Americans (0.72) (p. 140-141, Table 3).

**⚠ Weaknesses and contradictions.** - Few loci: 3 young and 3 old, so support is by examples; the authors state that the second (mutated tail) and third (random mutation) models are often hard to tell apart (p. 142).
- Counts do not match: the text says 59 Alus with (AC)n (44 tail, 14 middle, 1 at 5') but Table 2 sums to 42 (12 + 30) (p. 137-138).
- The age of the "young" Alus is by subfamily label (HS and Sb2) and absence in chimp, not by dated rate; no age or mutation rate is measured.
- A paper in the batch (Batzer 2002) reports the larger figure of >25% of primate simple sequence repeats linked to Alus, but Arcot 1995 reports 17% of (AC)n only and says 83% of (AC)n are elsewhere, so the numbers are for different repeat sets and do not conflict.
- Xing 2004, Price 2004, Wacholder 2014 not read by me; none found that contradicts this paper.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Data: 345 human genomic sequences with (AC)n were searched for Alus (PC/GENE), subfamilies assigned with PYTHIA; three young Alus (A62 and B65, subfamily HS-1; D1, Sb2) were cloned or PCR-amplified from HeLa DNA and compared with the empty chimpanzee sites, with presence/absence tested in 15 nonhuman primates. Three older Alu-(AC)n loci (Mfd 47, J; Mfd 158, Sp; Mfd 190, S) were chosen out of 29 because of allele variation, and amplified from chimp, pygmy chimp, gorilla, orangutan and gibbon (p. 137-139). Chromosome assignment was by hybrid cell panels (A62 chr 5, B65 chr 11, D1 chr 3; Mfd 47 chr 6, Mfd 158 chr 7, Mfd 190 chr 14, Table 1, p. 138).

Results for the young Alus (Fig. 1A, Fig. 3, p. 138-140): A62 is truncated by 40 bp at the 5' end, has two other substitutions and the tail A6TA(TAAA)3 plus flanking direct repeats; at the chimpanzee preintegration site the sequence is TAAATTT, while the human direct repeat is TAAATAAATTT, so the TAAA dimer was already there before the Alu and expanded afterwards (p. 138-139, 142). B65 has a 14-A tail followed by (TAAA)3A5TA11, D1 has a long A-run at its 3' end after (AAAAAAAT)3; in all three the flanks at the chimp site are almost identical and no microsatellite was present in the chimpanzee (p. 139). A62 was monomorphic and B65 was polymorphic (423 vs 394 bp alleles; the shorter allele lacks the microsatellite and has a shorter tail), in Hardy-Weinberg equilibrium (Table 3, Fig. 4, p. 140-141).

Results for the old loci (Fig. 2, p. 139): flanks are more conserved than the repeats themselves; at Mfd 47 and Mfd 190 the (AC)n is next to other repeats ((TA)n, (GAAA)n, (GGAA)n); at Mfd 158 gibbon and orangutan lack (AC)n and have an adenine run in the middle A-rich region. Fig. 5 states the three models (Alu integrates into an existing microsatellite; mutations from reverse transcription seed a repeat in the tail; random mutation and expansion of the tail after insertion) and the authors argue the data support the second or third, with A62 the single case of the first (p. 141-142). They add that the 3' tails of the youngest elements are perfect and that two recent de novo insertions have tails of 40 and 78 A, so source genes may have perfect tails (p. 142).

**Quotes.**

(all transcribed from scan)
- "A total of 59 of the 345 (17%) of the (AC)n sequences were in immediate association with Alu elements." (p. 137; Results, Computer Sequence Analysis; transcribed from scan)
- "Approximately 75% (44) of these Alu elements had (AC)n repeats as a part of their 3' oligo(dA) tails, while 24% (14) had them as a part of their middle A-rich region" (p. 137; Results, Computer Sequence Analysis; transcribed from scan)
- "At the Mfd 158 locus in gibbon and orangutan, the middle A-rich region is composed of a long run of adenines that is replaced by the (AC)n repeats among the higher primates." (p. 142; Discussion; transcribed from scan)
- "B65 was found to be polymorphic with an allele frequency of approximately 70% in both groups" (p. 140; Results, Distribution and Polymorphism in Human Populations; transcribed from scan)
- "Mutations within the A-rich regions of the recently inserted Alu elements make these sequences ideal substrates for the genesis of new more complex microsatellite repeats as they continue to evolve." (p. 142-143; Discussion; transcribed from scan)

</details>

<hr class="entry-sep" id="src-33">

### Cordaux, Hedges, Herke & Batzer (2006). Estimating the retrotransposition rate of human Alu elements. Gene 373:134-137.

[doi:10.1016/j.gene.2006.01.019](https://doi.org/10.1016/j.gene.2006.01.019) · Read: full text (author version, LSU Scholarly Repository PDF)

The authors ask how often a new Alu copy (a short jumping DNA element) is made in a human, counted as one new insertion per so many births. Older estimates, from before the human and chimpanzee genomes were sequenced, said one insertion every 100-125 births. They redo the estimate in two independent ways. The first is evolutionary: take the number of fixed human-specific Alu copies (5,700, derived from 7,082 human-specific copies in the chimpanzee genome paper, of which they take 80% as fixed) and ask what rate of insertion per birth would produce them over the 6 million years since the human-chimpanzee split, if drift alone decides fixation. The second is mutation-based: compare disease-causing new Alu insertions (26) with disease-causing new point mutations (29,505) in the same genes in the Human Gene Mutation Database, correct for mutations the database misses, and scale by the point mutation rate. Both give about one new Alu per 20 births (18-26 and about 15). The authors say each method has its own weaknesses, and the database was not built for this use. This is a short methods paper with no new sequencing.

**Key findings.**

- Evolutionary method: 5,700 fixed human-specific Alu copies, 6 My divergence, generation 20-30 years give one insertion every 18-26 individuals, averaged over the past 6 My (p. 135; Results 3.1).
- Mutation method: 26 de novo Alu insertions against 29,505 de novo nucleotide mutations in the HGMD (November 2004, 1,690 genes); corrected for missed mutations the nucleotide count is 51,000-57,000, so one Alu per 2,000-2,200 point mutations (p. 136; Results 3.2; Table 1).
- With 140 spontaneous point mutations per diploid genome per generation (2.3 x 10^-8 per site, 6.2 x 10^9 nucleotides), the current-day rate is one new Alu every 15 individuals (14-16 in Table 1) (p. 136; Results 3.2).
- Both methods agree on about one new Alu per 20 births, about five times faster than the older 100-125 births per insertion; the disease-based (current) rate is slightly faster than the 6-My average (p. 136; Discussion).
- The Alu rate is similar to the L1 rate (also about one per 20 births), and the authors say the current rate is much lower than it was 40 My ago, when most Alus were made (p. 136; Discussion).

**⚠ Weaknesses and contradictions.** - The rate is a single number from two crude methods; the authors themselves say each has its own inherent uncertainties (p. 136; Discussion). Neither gives an error interval, only the ranges 18-26 and 14-16.
- Mutation method rests on the HGMD, a database "not designed" for this; only 26 Alu events, so the count is small (p. 135-136; Methods 2.2; Results 3.2). The two bias corrections are themselves rough: the parallel-mutation correction comes from 17 polymorphic sites, giving 0 to 11.8% (p. 136; Table 1 footnote b), and the synonymous correction assumes each codon position is hit equally (footnote a). Insertions that do not cause disease are not counted either (reader's note).
- Evolutionary method assumes a constant rate and neutral fixation; 80% fixed is taken from Ya and Yb data and applied to all 7,082 copies; the divergence time (6 My) and generation time (20-30 years) are chosen values (p. 135; Results 3.1). The rate varies over time, as the authors say (p. 136; Discussion).
- Conflict with the older estimate: Deininger and Batzer 1993 and 1995 gave one insertion per 100-125 births; this paper says its own value is about five times faster and attributes the gap to the new human and chimpanzee genome data (p. 136; Discussion).
- Possible tension with the same group's later and earlier sources in this batch: Han et al. 2005 (E1) give "at least 5000" human-specific Alus since the split, a smaller figure than the 7,082 used here, which includes polymorphic copies; the two are not contradictory because this paper takes only the fixed share (5,700), but the reader should not mix the counts (reader's note). The review of Cordaux & Batzer 2009 (E1) repeats the one-per-20-births value, so it is consistent.
- Mutation rate conflict (reader's note): the point mutation rate used here is 2.3 x 10^-8 per site per generation (Nachman and Crowell 2000, the pseudogene rate Marchani et al. 2009 use, E2). The synonymous-site rate of Kumar and Subramanian 2002 (E2) is about 2.2 x 10^-9 per year, about double that per year; if one used it, the 140 mutations per genome and hence the mutation-based Alu rate would change (a higher mutation rate would make the Alu rate faster). The authors do not discuss this; I have not recomputed it.
- The paper is about the rate of making new copies; it does not say whether one or many source copies make them, and does not discuss the master gene model (reader's note).
- Page numbers are those of the journal (Gene 373:134-137) printed in the author-version PDF.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Evolutionary method (p. 135, section 2.1). Under neutrality each new insertion has fixation probability 1/2Ne, so n fixed human-specific copies imply n x 2Ne insertions in total (fixed, lost or still polymorphic). Spread over t/g generations, the rate per birth is (n x 2Ne)/(t/g)/Ne, which they write as one insertion every (2ng/t)^-1 births. Ne cancels, so bottlenecks in recent human history do not matter for the calculation. Inputs: 7,082 human-specific Alu copies from the human-chimpanzee comparison (Chimpanzee Sequencing and Analysis Consortium 2005), including polymorphic and fixed; most belong to the Ya and Yb lineages where 80% are fixed (Carter et al. 2004; Otieno et al. 2004), giving 5,700 fixed. With t = 6 My (Goodman et al. 1998) and g = 20-30 years the result is 18-26 individuals per insertion (p. 135, section 3.1). I checked the arithmetic from the formula: 2 x 5,700 x 20 / 6,000,000 gives one insertion per 26 births, and with g = 30 per 17.5 births (reader's note).

Mutation method (pp. 135-136, sections 2.2 and 3.2; Table 1 on p. 136). The method follows Kazazian 1999: count disease-causing de novo Alu insertions and disease-causing de novo point mutations in the same genes. HGMD lists 26 Alu insertions and 29,505 nucleotide mutations. Two corrections are made, both of which would otherwise make the Alu rate look too high. (1) Unreported mutations at sites with no detectable effect: nearly every Alu insertion in a coding region disrupts the gene, but many point mutations are synonymous or conservative and never reach the database. Using the BLOSUM62 matrix (144 of 190 amino acid changes non-conservative, 75.8%) and codon positions (96%, 100% and 33% non-synonymous at positions 1, 2 and 3, so 76.3%), the 29,505 mutations become about 38,930 and then about 51,000 (Table 1, footnote a). (2) Parallel mutations: a point mutation is counted once in HGMD even if it happened several times at one site, whereas Alu insertions are essentially homoplasy-free. From 500 kb of pseudogene sequence with 17 polymorphic substitution sites, at most two showed parallel mutation, so 0 to 11.8% is added, up to 57,000 (footnote b). The Alu rate is then 51,000/26/140 and 57,000/26/140, i.e. 14-16 births per insertion (footnote c).

Discussion (p. 136-137). The authors point out that the evolutionary value is an average over 6 My and the disease-based value reflects today; the slightly faster current value may mean Alu is now in a phase of somewhat higher activity, and different recent subfamilies having different ages and copy numbers fits a changing rate (Xing et al. 2004; Hedges et al. 2005). They say the HGMD was not designed for rate estimation and that, if a better disease-based rate becomes available, comparing it with the neutral expectation could test for selection on Alu. They also note the apparent similarity with L1 is somewhat unexpected, since L1 proteins favour the RNA that encodes them over Alu RNA (Dewannieux et al. 2003). Table 1 is the one table; there are no figures.

**Quotes.**

- "Both methods consistently yielded RR on the order of one new Alu insertion every 20 births" (p. 134; Abstract)
- "we deduce that there are 5700 fixed human-specific Alu elements" (p. 135; Results 3.1)
- "Ne is factored out of the equation, the number or severity of population bottlenecks having occurred in recent human evolution is irrelevant to this calculation" (p. 135; Methods 2.1)
- "The HGMD has not been specifically designed to calculate RR." (p. 135; Methods 2.2)
- "Alu elements are essentially homoplasy-free characters" (p. 135; Methods 2.2.2)
- "the HGMD contained 29,505 independent de novo nucleotide mutations as well as 26 de novo Alu insertions located in 1690 genes" (p. 136; Results 3.2)
- "This translates into a current-day Alu RR of one new insertion every 15 individuals" (p. 136; Results 3.2)

</details>

## 4. Reconstructing the source sequence from decayed copies

<hr class="entry-sep" id="src-34">

### Labuda D, Striker G (1989). Sequence conservation in Alu evolution. Nucleic Acids Research 17:2477-2491.

[doi:10.1093/nar/17.7.2477](https://doi.org/10.1093/nar/17.7.2477) · Read: full text, all 15 pages, by an agent (owner's PDF, a scan with OCR; `C:\work\library_pdfs\Labuda_1989_src-6.pdf`). Numbers below were confirmed on the page images, because the OCR is unreliable.

The earliest rule on this page for building a consensus that is not fooled by CpG decay. Alu copies lose their CpG
sites about ten times faster than they change anywhere else, so at a position that used to be CpG the commonest letter
in the copies is often already the decay product (TG or CA), and a plain majority consensus therefore writes decay
into the reconstructed source. Labuda and Striker build the consensus of each Alu family giving CpG priority over the
majority letter, which they call a weighted consensus, and then keep two clocks apart for everything that follows: an
ordinary clock at non-CpG positions and a faster CpG clock. With the two clocks separated, the substitutions left
inside one family fit the distribution expected if each copy decays on its own from one ancestral sequence (Poisson at
ordinary positions, a binomial at the 18 CpG positions), which is the quantitative form of the master-gene picture.
Positions that stand far above that expectation are read as a sign that the copies are not one family, and the
leftover ones turn out to be the variant positions of the Sa family, which they therefore call a probable composite.
They work from 47 copies of the Kariya alignment, split into the families J, Sa, Sb and Sc of Jurka and Smith. A
second part of the paper folds the RNA and finds the secondary structure conserved across families, with compensatory
changes, which is their argument that a small number of conserved master genes, not random copies, gave rise to the
rest.

**For the master-copy model.**

- Weighted consensus rule: at a position following a C, a G is chosen even against a majority of A, because a majority
  TG or CA at a former CpG site is decay, not the ancestral state (p. 2478).
- CpG clock measured, not assumed: k/m is about 21, which "corresponds to a 10.5-fold greater mutational rate per
  nucleotide in CG compared to non-CG random positions" (p. 2482).
- Table II (p. 2482), per family, m (non-CpG divergence density), d, k (CpG, corrected for decay kinetics) and
  k(cg)/k(r): J 0.082, 0.82, 1.71, 20.9; Sa 0.046, 0.70, 1.21, 26.5; Sc 0.036, 0.53, 0.75, 20.9; Sb 0.027, 0.38, 0.49,
  17.8.
- Ages from these two clocks, at a non-CpG rate of 1.5 × 10⁻⁹ per position per year: J 55, Sa 31, Sc 24, Sb 18 Myr; by
  the CpG clock the same, except Sa becomes 38 Myr (p. 2482). So families differ in age, and pooling them mixes ages.
- Sa is suspected to be a composite of more than one family with more than one local consensus, because its k/m is
  higher than the rest and its non-random positions are exactly its variant positions (p. 2482).
- The excess of substitutions over the expected distribution is what "justifies separation of the sequences into
  families" (p. 2479). After separating them, the set of highly divergent non-CpG positions is much reduced (p. 2480).
- Their conclusion is a small number of conserved master genes giving rise to pseudogene copies that then diverge by
  random substitution, with the master genes appearing at different times to found the different families (p. 2477).

**⚠ Weaknesses and contradictions.** The agreement between observed and expected is judged by eye on histograms: there
is no test statistic, no P value and no correction anywhere in the paper, and the rate is estimated from the same data
it is tested against. Before fitting, positions with more than five substitutions are removed, so the strongest
candidates for structure are taken out of the test that is supposed to detect it. Alignment gaps are dropped. Only 47
copies, one alignment, no second sample. The families are taken from Jurka and Smith 1988 and not re-derived here. The
RNA-structure argument rests on folding predictions of the day. A recombination explanation for TA at old CpG sites
(p. 2490) is offered without a test.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Method. The 50 genomic Alu sequences aligned by Kariya et al. were used, 47 of them analysed (three could not be
classified and were left out). Copies were assigned to families by the diagnostic positions of Jurka and Smith; each
family then got its own weighted consensus. Substitutions were counted against that consensus, position by position,
with CpG and non-CpG positions kept apart; gaps were omitted. The expected curve is P(s) multiplied by the number of
positions, drawn as circles over the histogram: Poisson for non-CpG positions, and for CpG positions the binomial
P(s) = C(n,s) d^s (1 − d)^(n−s), where P(s) is the probability that exactly s dinucleotides of a given CpG position are
altered in n sequences (p. 2479). RNA folding used the Zuker and Stiegler program.

**Quotes.**

- "A statistical analysis of a set of genomic human Alu elements is based on a published alignment and a recent classification of these sequences." (p. 2477; Abstract)
- "the consensus sequences of these families are determined, using the correct weighting of the unidirectional decay of CG-dinucleotides" (p. 2477; Abstract)
- "if following a C nucleotide a position had a majority of A's, but some G's, a G was chosen" (p. 2478; Methods)
- "resulting in what can be called a weighted consensus sequence" (p. 2478; Methods)
- "Poisson statistics no longer describe CG-decay due to the high frequency, the binomial distribution must be used instead" (p. 2479; Methods)
- "This justifies separation of the sequences into families and determination of weighted consensus sequences for these families" (p. 2479; Results)
- "there being only 18 dinucleotide positions available" (p. 2479; Fig. 1 legend)
- "The factor of 21 corresponds to a 10.5-fold greater mutational rate per nucleotide in CG compared to non-CG random positions." (p. 2482; Results)
- "there is still a possibility of further family subdivision" (p. 2482; Results)
- "These results are consistent with a model in which a small number of conserved Alu master genes give rise via retroposition to the numerous copies of Alu pseudogenes, that then diversify by random substitution." (p. 2477; Abstract)

</details>

<hr class="entry-sep" id="src-35">

### Storer J, Hubley R, Rosen J, Wheeler TJ, Smit AF (2021). The Dfam community resource of transposable element families, sequence models, and genome annotations. Mob DNA 12:2.

[doi:10.1186/s13100-020-00230-y](https://doi.org/10.1186/s13100-020-00230-y) · Read: full text (Europe PMC PMC7805219)

This paper describes releases 3.0 to 3.3 of Dfam, an open database of repeat families, each stored as a seed alignment plus a profile hidden Markov model (HMM) and now also a consensus sequence. Dfam 3.3 holds 273,655 families (112,455 retrotransposons, 101,711 DNA transposons, 59,489 other repeats). Most of the growth, 266,740 families, came from raw RepeatModeler libraries of 336 species supplied by the EBI, imported as "uncurated" families with accession prefix DR. The authors also present a new unranked classification system and HMMs for the termini of 64 categories of DNA transposon. A section explains why a consensus approaches the original TE sequence, and why class I (reverse-transcribed) elements form subfamilies. The last part names open problems: how to define subfamilies, and how to detect redundancy and fragmentation.

**For the master-copy model.**

- DNA transposons act in trans and do not evolve while in the genome, so their copies are star-like around the original; class I elements act in cis on their own RNA, can evolve and spread for hundreds of millions of years, and form subfamilies whose consensuses are "snapshots" of the TE during evolution, though each may still be a mix of divergent active elements (Consensus models; Fig. 1).
- Consensus from enough aligned copies is expected to reproduce the original active sequence because most TE copies evolve neutrally; support: resurrection of extinct TEs from the consensus, and full-length ORFs in consensuses of coding TEs active over 100 MYA whose copies share less than half the original nucleotides (Consensus models).
- Copies of one TE are on average separated by twice as many mutations as they are from the consensus, which is why consensus searches find older copies better (Consensus models).
- The Dfam consensus caller scores bases with a log-odds matrix reflecting neutral substitution including the GC to AT bias in mammals, and infers ancestral CpG sites from neighbouring TG and CA dimer frequencies (Consensus models).
- Subfamily definition has no standard: rules of 80/80/80 (Wicker), 90/90 or 95/95 (wheat) exist; methods give "wildly different subfamily sets"; the cited Carey et al. 2020 preprint reports subfamily annotation unreliable in biological replicates (Future challenges: Subfamilies).

**⚠ Weaknesses and contradictions.** A resource and infrastructure paper: no test of how well consensus approaches the true master, and no numbers for how accuracy falls with age or copy number. The claim that consensus approximates the original sequence is for neutrally evolving copies; the authors themselves note that a subfamily consensus can still be a composition of divergent active elements, i.e. several sources (Consensus models). The 266,740 EBI families are raw, with fragmentation and redundancy admitted (Dfam growth; Redundancy/fragmentation). Subfamily thresholds are acknowledged as untested ("further testing should be completed"). The paper cites Price 2004 only as an example of automated clustering. Conflicts with Shen 1991, Price 2004, Xing 2004, Batzer and Deininger 2002: none found.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

The consensus caller is the one used earlier for many Repbase consensuses and is kept in position correspondence with the profile HMM, so alignments from either can be compared. The Dfam classification system (Fig. 2) is a path-concatenated tree without taxonomic ranks; the authors argue there will never be a satisfying definition of class, order, family or subfamily. In animal annotation, "subfamilies" are subsets of class I copies that share multiple co-segregating differences. SINEs are called modular, organised as 5' small-RNA-derived core and 3' LINE-derived module.

The EBI import: RepeatModeler consensus libraries for 336 assemblies (116 bony fish, 133 bird, 47 mammal species form the bulk); seed alignments rebuilt from RepeatMasker instances and extended iteratively; 894 families removed for more than 80 % tandem repeat content. Bony fish (35 % of the new species) gave 58.4 % of the added models; mammals and birds about 9.3 % each. Fig. 6 shows seed alignments (an ERV1 model with 506 sequences, 503 bp; an L1 model with 1,186 sequences, 7,353 bp) with blocks of different divergence or truncation hinting at subfamilies. Fig. 7 proposes keeping the detailed subfamily tree as Newick data while lumping subfamilies that do not improve search performance. Query speed of the FamDB export: about 1 s for a taxon, 3 to 4 s for the human library.

**Quotes.**

- "Given this random noise, an informed consensus for a sufficient number of properly aligned copies may be expected to reproduce the original active TE sequence." (Consensus models)
- "More importantly, individual copies of a TE are separated by, on average, twice as many mutations as they are from the original sequence approached by a consensus, improving sensitivity dramatically." (Consensus models)
- "a series of interrelated consensus sequences that can be interpreted as snapshots of the TE sequence during its evolution, though each may still be a composition of divergent active elements" (Consensus models)
- "It also infers ancestral CpG sites by accounting for the frequency of TG and CA dimers in neighboring columns" (Consensus models)
- "Wildly different subfamily sets can be produced by these alternative methods, or even by using slightly different parameterizations within one method." (Future challenges/directions: Subfamilies)

</details>

<hr class="entry-sep" id="src-36">

### Flynn, Hubley, Goubert, Rosen, Clark, Feschotte & Smit (2020). RepeatModeler2 for automated genomic discovery of transposable element families. Proc Natl Acad Sci USA 117:9451-9457.

[doi:10.1073/pnas.1921046117](https://doi.org/10.1073/pnas.1921046117) · [PubMed 32300014](https://pubmed.ncbi.nlm.nih.gov/32300014/) · Read: full text (PMC article page)

RepeatModeler2 is a program that finds new families of transposable elements (jumping DNA) in a genome assembly and writes, for each family, a consensus sequence and a seed alignment. It runs two discovery tools in turns, RepeatScout (fast, young and abundant families) and RECON (slower, older families), and now adds LTRharvest with LTR_retriever for long terminal repeat elements. The search is iterative: sample, mask known families, find new ones. A Refiner step builds each consensus from an alignment and calls CpG sites with a mutation-aware scoring matrix. The authors tested it on fruit fly, zebrafish and rice, whose manually curated libraries are the reference. It found 2.9 to 4.7 times more "perfect" families than the earlier version, mostly LTR families, with very few false positives on simulated TE-free genomes. The classifier is basic and depends on known homology. SINEs are not tested separately in the paper.

**Key findings.**

- Pipeline: RepeatScout on a random 40-Mbp sample, then RECON rounds starting at 3 Mbp and tripling, up to 243 Mbp or five rounds (about 13% of a 3-Gbp mammalian genome) (p. n/a; Methods, Overview).
- Refiner: initial consensus is the sequence scoring best against all others, then iterate to a stable consensus; each consensus base is the highest-scoring base under a RepeatMasker-like matrix, and a CG is called given enough aligned CA and TG (p. n/a; Methods, Refiner).
- Benchmark outputs (Table 1): RM2 families 734 (D. melanogaster), 3,851 (D. rerio), 2,648 (O. sativa), versus curated libraries of 207, 2,322 and 2,431 sequences; RM1 gave 699, 2,503 and 1,652 (p. n/a; Results, Table 1).
- "Perfect" = one sequence over 95% identity and over 95% coverage of a curated consensus; "present" needs over 80% and 80%; RM2 gave 2.9 to 4.7 times more perfect families than RM1 (p. n/a; Methods, Benchmarking; Results).
- False positives on simulated TE-free genomes: 1 family (D. melanogaster), 5 (D. rerio), none from the LTR module (p. n/a; Results).
- Classification step is rudimentary and strictly homology-based (p. n/a; Results and Discussion).

**⚠ Weaknesses and contradictions.** - Page numbers are not marked in the PMC text, so locations are by section (reader's note).
- Benchmarks use three model species with curated libraries; no SINE-specific test is reported, and none of the tests is on a genome with SINE subfamilies (reader's note).
- Internal inconsistency in the text: the Results say 766 library sequences for D. melanogaster, but Table 1 lists 734 (reader's note); the abstract says "approximately 3 times more" matches while the Results say 2.9 to 4.7 times.
- Strict criteria probably explain the many "not found" families; the authors say a larger library is not better since it indicates redundancy and fragmentation (Results).
- RECON/RepeatScout sometimes give several fragment consensuses for one family (overrepresented DNA-TIR in zebrafish) (Results).
- Refiner is described here only briefly (details in the SI Appendix, not read); Hubley et al. 2022 describe the same Refiner in full and test it separately (reader's note).

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Methods. RepeatScout seeds on high-frequency words and extends alignments (limit about 1 Gbp input, +1/-1 scoring, no affine gaps), so it finds young abundant families; RECON uses sensitive alignment with affine gaps and finds older families. For LTR elements, LTRharvest finds candidates on the unmasked genome, LTR_retriever filters false positives and nested elements, and RM2 clusters with MAFFT and the Ninja nearest-neighbour method after an alignment gap rule (single-position gap penalty) that avoids oversplitting by CD-HIT. Redundancy between modules is removed by CD-HIT clustering; close matches are marked "putative subfamily" at within 20% similarity. RepeatClassifier compares against the RepeatMasker Repeat Protein Database and RepBase/Dfam libraries and labels families with the Dfam classification or "Unknown".

Benchmark. Reference libraries: Repbase (D. melanogaster release 20181026; D. rerio release 14.01) and a manually improved rice library. RepeatMasker 4.0.8 and parseRM were used to measure genome fractions. RM2 recovered the TE landscape of each species (Fig. 2), with a slight overrepresentation of DNA-TIR elements in zebrafish. For rice, 53% of MITE families and 32% of coding DNA-TIR families were found. Compared with REPET and EDTA, RM2 found more perfect families in D. melanogaster, but REPET found more families overall and EDTA more in rice; REPET and EDTA each produced about ten times more consensus sequences than RM2.

**Quotes.**

- "We begin by supplying RepeatScout with a random 40-Mbp sample of the genome to quickly identify young and abundant families." (p. n/a; Methods, Overview)
- "the program input is currently limited to ∼1 Gbp" (p. n/a; Methods, Overview)
- "each consensus position represents the highest-scoring base using a scoring matrix similar to those developed for RepeatMasker, which reflects observed neutral substitution patterns in mammals" (p. n/a; Methods, Refiner)
- "calls a CG pair given enough instances of aligned CA and TG dinucleotides" (p. n/a; Methods, Refiner)
- "RepeatModeler2 produced only one false positive family on the D. melanogaster artificial genome and five false positive families on the D. rerio artificial genome." (p. n/a; Results and Discussion)
- "the classifier currently used by RepeatModeler2 remains rudimentary, as it strictly relies on detection of sequence homology to known TEs and protein domains" (p. n/a; Results and Discussion)

</details>

<hr class="entry-sep" id="src-37">

### Hubley, Wheeler & Smit (2022). Accuracy of multiple sequence alignment methods in the reconstruction of transposable element families. NAR Genom Bioinform 4:lqac040.

[doi:10.1093/nargab/lqac040](https://doi.org/10.1093/nargab/lqac040) · [PubMed 35591887](https://pubmed.ncbi.nlm.nih.gov/35591887/) · Read: full text (PMC article page)

A good multiple sequence alignment (many copies lined up) is the base for a family consensus and a profile model of a transposable element. The authors asked how well common aligners work on neutrally decaying, fragmented, diverged TE copies. They wrote a simulator, TEForwardEvolve, which evolves a prototype sequence along a random tree with context-dependent substitutions, indels and fragmentation, and made 180 simulated sets of 100 sequences (0.01 to 0.5 average Kimura divergence) for a DNA transposon (Tigger1) and a LINE (L2). They compared MUSCLE, MAFFT L-INS-i, Dialign-TX, Kalign, FSA, Clustal Omega, ProbCons, T-Coffee and their own Refiner. MAFFT and Refiner were best on full-length, low to medium divergence input; Refiner was best on highly diverged, fragmented input and was the only one that rebuilt protein-coding sequence of four ancient DNA transposons. Only DNA transposons and LINEs were simulated; SINEs are not covered and are named as future work.

**Key findings.**

- Simulator TEForwardEvolve: trinucleotide substitution matrix (64 x 64, rates from 160 000 non-coding sites in mammals), indels (rate 0.20 relative to substitution 1; insertion 0.08, deletion 0.12; mean length 1.7, max 20), and log-normal fragmentation (p. n/a; Methods, Sequence simulation).
- Two tree types: random star-like trees for DNA transposons and a master gene tree for LINEs (2-5 children per step, one picked as the next master, 100 extant nodes) (p. n/a; Methods, Tree generation).
- 10 replicates at 18 time steps gave 180 simulated sets of 100 sequences; divergence 0.01-0.5 Kimura; SPS differences between tools significant (Kruskal-Wallis P = 2.49e-22 DNA transposon, 1.98e-29 LINE) (p. n/a; Results).
- New metric, consensus score loss (CSL): fraction of the ideal global alignment score lost when the consensus from the predicted MSA is aligned to the consensus of the true MSA (p. n/a; Introduction; Methods).
- Fragmentation test (mean length 75 to 1200 bp, at 1% and 28% divergence): Refiner best at high divergence and fragmentation (Wilcoxon P <= 1.1e-11); it alone kept partial consensus accuracy (p. n/a; Results).
- Four ancient DNA transposons (Zaphod, Zaphod2, Tigger10, Arthur2; 100 human copies each): only Refiner consensuses matched all four transposase proteins in blastx (p. n/a; Results).

**⚠ Weaknesses and contradictions.** - Page numbers are not marked in the PMC text, so locations are by section (reader's note).
- Simulated data only for the SPS and CSL tests; fragmentation is random, while real fragmentation is biased (5' truncation of LINEs, solo LTRs) (Discussion).
- SINEs and LTRs not simulated; the natural-sequence test uses only four ancient DNA transposons with 100 human copies each (Discussion).
- No tool was tuned beyond DNA defaults, so rankings may change with other settings (Methods, Table 1).
- Tension with common SINE practice: a master gene tree is simulated for LINEs, but the authors report that tree shape had no noticeable effect, so no result here supports or tests the master gene model itself (reader's note). The substitution matrix is taken from Siepel and Haussler 2004, not from Hwang and Green 2004.
- Reader's note: the SPS ranking (MAFFT above Refiner at high divergence) and the CSL ranking (Refiner above MAFFT) disagree, as the authors themselves state; the choice of metric changes the verdict.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Methods. For DNA transposons, a tree grows by adding a child to a random node with branch length 0-10 until 100 extant nodes, then leaf branches are adjusted to a root-to-leaf length of 100. For LINEs, a master gene tree is built by adding 2-5 children with branch lengths 0-5 and picking one child as the next parent. The simulator runs with generations per unit time (GPUT) from 100 to 6000, giving average Kimura divergence 1-52% (Tigger1) and 1-44% (L2). Fragmentation tests used mean copy lengths of 1200 down to 75 (SD 300, minimum 50) at GPUT 100 and 3000. Tools were run with DNA defaults (MAFFT L-INS-i with --localpair --maxiterate 1000; Kalign with set gap values) and not tuned. Evaluation used qscore (SPS) and the CSL metric with a custom scoring matrix in the supplement.

Refiner. It picks the centroid sequence as template, aligns all sequences locally to it (RMBlast or ABBlast), builds the MSA from these template alignments (iterative transitive alignment), takes a consensus and repeats until convergence. The consensus caller uses a neutral-substitution matrix and a second pass restoring CpG from CA and TG products. Characters that do not align to the template are left unaligned, which is fine for consensus building but costs SPS.

Results. Fig. 3 shows SPS against divergence; MAFFT and Refiner significantly beat the rest. Fig. 4 shows CSL. Refiner is below MAFFT in SPS at high divergence but better for the consensus; the authors attribute this to local alignment, which avoids forcing unrelated regions together, and to short misaligned stretches that hurt a consensus but not SPS (FSA anchored most fragments wrongly for 3 bp in one case). Simulated tree shape did not noticeably change tool performance.

**Quotes.**

- "MAFFT and Refiner generally outperform other aligners for low to medium divergence simulated sequences, while Refiner is uniquely effective when tasked with aligning high-divergent and fragmented instances of a family." (p. n/a; Abstract)
- "The oldest detectable TE copies have accumulated over 35% substitutions since their arrival and given their neutral decay, have a substitution level of more than 70% between copies." (p. n/a; Introduction)
- "rates were derived from a study of 160 000 non-coding sites in a set of mammalian genomes" (p. n/a; Methods, Sequence simulation)
- "Surprisingly, the phylogenetic structure of the simulated trees did not produce a noticeable effect on alignment performance, suggesting that the results would hold for other TE classes." (p. n/a; Discussion)
- "At high sequence divergence levels, Refiner was the only tool with partial retention of correct alignment score" (p. n/a; Results, Effect of sequence fragmentation)
- "We plan to extend our simulator, TEFowardEvolve, to explore the effect of these fragmentation architectures on MSA prediction as well as additionally consider SINE and LTR TE classes." (p. n/a; Discussion)

</details>

<hr class="entry-sep" id="src-38">

### Goubert C, Craig RJ, Bilat AF, Peona V, Vogan AA, Protasio AV (2022). A beginner's guide to manual curation of transposable elements. Mob DNA 13:7.

[doi:10.1186/s13100-021-00259-7](https://doi.org/10.1186/s13100-021-00259-7) · Read: full text (Europe PMC PMC8969392)

This is a how-to guide, with no new data set. It starts from the raw family list of an automatic tool (RepeatModeler2) and walks through how to turn each family into a good consensus by hand. The steps are: rank families (protein domains, length 1 to 10 kb, at least 10 genome hits), search the genome with blastn, extend hits by 500 to 1,500 bases each side, align with MAFFT or MUSCLE, inspect in AliView, remove rare insertions, split sub-groups, build the consensus (EMBOSS cons or t-coffee), check ORFs and structure (TE-Aid plots), compare to Repbase or Dfam, and name it. Separate sections cover LTR, LINE, DNA, Penelope-like, DIRS, Helitron, Crypton, Maverick, MITE, SINE, solo-LTR and satellite cases. The conclusion warns that a majority-rule consensus is not an ancestral reconstruction. Detailed protocols and videos are in the supplement, which was not part of the text read.

**For the master-copy model.**

- A consensus is "the average sequence of the TE family"; it is often used as a proxy for the ancestral sequence but should not be confused with an ad-hoc reconstruction, which needs phylogenetic methods and hypotheses about each family's biology (Conclusions).
- For old, truncated LINE families it may be better to pick the most complete real copy than a consensus (Conclusions).
- If an alignment shows two or more sub-groups that align better within than between, the curator should split the MSA and make one consensus per group; a single BLAST-based MSA may mix closely related families or subfamilies (Alignment's manual curation).
- For SINEs: 80 to 500 nt (typically 150 to 200), Pol III promoter about 10 to 15 nt from the 5' end, target site duplications (TSDs) should confirm a real SINE; RepeatModeler "SINE" calls that only match a tRNA or 5S rRNA are probably just the gene (Other TEs).
- Using a reference library from another species makes divergence look too high (families look "much older") because divergence is measured to the foreign reference (Introduction, citing Platt et al. 2016).

**⚠ Weaknesses and contradictions.** A protocol paper with no benchmark: no test that the curated consensus equals the true master, and no numbers for consensus error versus copy number or age. The consensus method is a majority rule and the authors state it is not an ancestral reconstruction, so the guide gives no way to recover a master from decayed copies (Conclusions). Subfamily splitting is by eye or clustering with no stated threshold (Alignment's manual curation). SINE treatment is short, one paragraph, and says nothing on CpG decay, poly(A) tails or source genes. The key details sit in a supplement not in the text read. Conflicts with the Alu papers: none found.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

The paper is organised as: raw RM2 output (Fig. 1, with a family size versus "Final Multiple Alignment Size" limited to 100 sequences), prioritising, the curation loop (Fig. 2, blast, extend, align, curate, consensus, check), structure figures for LTR and DNA TIR (Fig. 3, with Mariner3_CE in C. elegans), LINE 5' truncation and variable TSDs (Fig. 4, Perere-5 in Schistosoma mansoni), and TE-Aid (Fig. 5, coverage plus divergence plot, dot-plot, ORFs; an LTR/Gypsy example of 6,000 nt).

Practical advice relevant to copy sets: remove non-independent copies (tandem duplications, assembly redundancy) because they bias the consensus; the EMBOSS cons default produces many Ns where divergence is high, so parameters should be changed; alignment curation is "highly subjective", so automated trimming (t-coffee, trimAl, CIAlign) is recommended for reproducibility. In the authors' experience, consensus length and domain count tend to increase when going from the RM2 consensus to the curated one. Consensuses can be complemented by profile HMMs (Dfam).

**Quotes.**

- "A consensus sequence derived from the multiple alignment and curation of the many copies found in a genome can be taken as the average sequence of the TE family." (Conclusions)
- "it is critical to distinguish this consensus (made with a majority rule) from an ad-hoc reconstruction of the ancestral sequence" (Conclusions)
- "Very often putative TE families in the RM2 output that are called “SINEs” or “Unknown” with hits to tRNA or the 5S-RNA have no additional sequence other than this match and are likely to represent just the tRNA or rRNA." (Other TEs)
- "Applied with default parameters, this tool is quite conservative and avoids making a decision when divergence at a particular site is high." (The manual curation process)
- "However, they also found that this approach often results in inaccurate calculations of TE divergence" (Introduction)
- "Another common issue is the non-independence of retrieved copies." (The manual curation process)

</details>

## 5. Models of copy populations

<hr class="entry-sep" id="src-39">

### Brookfield & Johnson (2006). The evolution of mobile DNAs: When will transposons create phylogenies that look as if there is a master gene? Genetics 173:1115-1123.

[doi:10.1534/genetics.104.027219](https://doi.org/10.1534/genetics.104.027219) · [PubMed 16790583](https://pubmed.ncbi.nlm.nih.gov/16790583/) · Read: full text (PMC article page)

The master gene idea says one active copy makes all new copies, so the family tree of copies has a typical shape: every split sits on one single line of descent. Alu and L1 subfamilies show this shape. This is a theory and simulation paper with no new sequence data. The authors model a family at equilibrium (copies are added by transposition, turned off by mutation, and lost by deletion) in which many copies may be active at once. They work out how likely the master-gene tree shape is when only a small share of copies is active. They find that if few copies are active and turn off by mutation after they are made (the "pseudogene effect"), the tree looks like a master gene tree even though many sources exist. In a family of 100,000 copies, with 100 active copies the tree can be indistinguishable from a master gene tree. This does not hold if all inactivation happens at the moment of insertion. They conclude that tree shape alone is not proof of one source and that no evidence yet shows the master gene model ever applied to any family. The model is simple (equal activity of active copies, constant equilibrium copy number), as the authors say.

**Key findings.**

- With five sampled active elements, the chance that all splits lie on one lineage is one in three; with five inactive elements it is 0.6947, more than twice as high (Methods and Analytical Results; Table 3).
- Simulation: family of 100,000 copies, deletion rate 10^-6, sample of 30 inactive copies. With 1000 active copies there are many long internal branches (about 20 splits off the master line); at 100 active copies this falls to about 4, with very short branches (Results of Simulations; Figs. 4 and 5).
- A master gene-like tree is expected when the number of active elements is below the square root of the total number of copies (Results of Simulations).
- If all inactivation happens at transposition (30 active copies), the trees look very different from master gene trees; if half of inactivations happen in place, T is 115 times d and the trees look like master gene trees. Even 10% in-place inactivation gives T more than 23 times d (Inactivation at transposition).
- Host population size reduces the effect only by a factor (1 + 4N_e kappa); for humans 4N_e kappa is below 1, so the tree is almost unaffected (Host population size).
- The authors note Alu has at least three active sub-subfamilies now (Ya, Yb, Yc), so a strict single master cannot be exact (Introduction).

**⚠ Weaknesses and contradictions.** - Theory and simulation only; no real Alu or L1 tree is fitted, and the numbers (100,000 copies, d = 10^-6) are chosen examples (Results of Simulations).
- The model assumes all active copies transpose equally and the family is at copy-number equilibrium; the authors admit that gradual loss of activity, fluctuating copy number and selection would change the outcome (Discussion).
- Elements are assumed to sit at neutral sites and a nonrecombining tree is assumed, although gene conversion between Alus is known (Introduction; Discussion).
- Conflict with the master gene papers: Shen et al. 1991 conclude that a single master gene (or relay) dominated Alu evolution, and Deininger et al. 1992 favor very few masters; Brookfield and Johnson say this tree shape is expected also under many sources, so it is not evidence. Comeaux et al. 2009 reach a middle position (a few master loci plus short-lived sources).
- Marchani et al. 2009 cite this paper as showing that intermediate models mimic master gene trees if few copies are active and removal is slow; Cordaux et al. 2004 (cited by Marchani) argue phylogenetic networks, not trees, can count active Alu sources (reader's note: not checked in the original).
- The page numbers are not in the PMC text, so locators above are section names.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

Model. The family is at equilibrium between gain by transposition (rate nu split into nu_a making active and nu_i making inactive copies), loss of activity by mutation (kappa, the pseudogene effect) and deletion (d). They work back in time (coalescence) and give probabilities of three events: an activation without coalescence, a coalescence of an active and an inactive copy, and a coalescence of two active copies (Tables 1 and 2). A tree has the master gene property if at any time only one lineage is ancestral to more than one sampled copy (Fig. 1). The key quantity is T (the per-generation chance that two active copies coalesce) against d: when T is much larger than d the property is likely (Fig. 2).

Simulations. They simulate with d = 0.000001, nu_i = 0, nu_a = 0.1, total 100,000 copies, a sample of 30 inactive copies, 1000 runs per setting, changing kappa to change the number of active copies n1. They count splits that break the master pattern and how long those branches are compared to the master lineage (B/C ratio, Fig. 3); branches with B/C near one are hard to detect from sequence. There is a sharp change between n1 = 1000 (about 20 off-line splits) and n1 = 100 (about 4). When n1 is 100, T is 20 times d; for n1 = 1000, T is 5 times smaller than d.

Extensions and discussion. Inactivation at the moment of transposition (as in L1 5' truncation) removes the effect when it is the only route, but a small share of in-place inactivation brings it back. Population size has little effect. In the Discussion they give two reasons to prefer the transposon model: the master gene's function would be mysterious, and copies that keep the needed sequences gain copies by replication; also multiple sources are active today, so why not earlier. They note that the simple model underestimates real complexity: activity is lost gradually, copy number is not truly at equilibrium, and selection on variants could make trees look more like a master gene tree, as seen for L1 ORF1 (Boissinot and Furano 2001) and for copia in Drosophila (Jordan and McDonald 1998).

**Quotes.**

- "Such tree shapes are therefore not conclusive evidence for a single source of transposition." (Abstract)
- "With five inactive elements (the bottom right-hand section) the probability of the master gene property is 0.6947, which is more than twice that for five active elements." (Methods and Analytical Results)
- "For a large family (100,000 copies), even with 100 elements active, the phylogeny produced may be indistinguishable from that expected from a master gene model." (Results of Simulations)
- "A master gene-like phylogeny is seen when the number of active elements is less than the square root of the total number." (Results of Simulations)
- "a master gene-like phylogeny arises if even a small proportion of inactivations occur in situ." (Results of Simulations; Inactivation at transposition)
- "it appears that there is no compelling evidence that the master gene model has ever applied to any transposable element family." (Discussion)

</details>

<hr class="entry-sep" id="src-40">

### Le Rouzic A, Payen T, Hua-Van A (2013). Reconstructing the evolutionary history of transposable elements. Genome Biol Evol 5:77-86.

[doi:10.1093/gbe/evs130](https://doi.org/10.1093/gbe/evs130) · Read: full text (Europe PMC PMC3595040)

The authors treat the tree of copies of one transposable element (TE) family as a birth-death tree, the same kind of tree used for species with speciation and extinction. A branch split is a transposition and a lost branch is a deletion. They simulated four scenarios (constant, increasing and decreasing transposition rate, and birth-death) over 30 time steps with 1,000 runs each, to show that the shape of a lineage-through-time plot reveals the past rate. They then applied the method to four Fot subfamilies (Tc1-mariner-pogo DNA elements) in the fungus Fusarium oxysporum, with 28 to 145 copies each. All four families gave similar transposition rates, and two of them (Fot2, Fot6) showed a rate that fell over time. A model with a limit on copy number fitted better than plain birth-death, but the limit was far above the real copy number. Tree imbalance was intermediate between random models, so a strict single-master model was rejected for most families. This is a DNA-transposon example, not a SINE.

**For the master-copy model.**

- Tree shape separates "master copy" from "all copies can transpose": all duplications on one branch gives the most unbalanced tree, which is the single-master case; equal rates give a Yule tree (Tree Imbalance).
- In the four Fot families the imbalance was between the Yule and the uniform-random model; the master-copy hypothesis (highly imbalanced) was statistically rejected for most families, and a Yule process was excluded for Fot5 and Fot6 (Phylogenetic Tree Balance).
- With a master-copy mechanism ("dead on arrival" copies) a falling per-copy rate does not mean falling activity, as long as the rate per genome is constant (Transposition Dynamics, Discussion).
- Estimated rates were 0.09 to 0.16 events per percent divergence; a nonzero deletion fraction (about 0.065) was found only for Fot5 (Application to Fot; Table 1).
- Authors criticise the usual "mean distance to the consensus = family age" practice because it cannot show dynamics inside a family (Transposition Dynamics, Discussion).

**⚠ Weaknesses and contradictions.** Only four DNA-transposon families of a fungus, 28 to 145 copies; nothing on SINEs, CpG decay or poly(A). Simulations use exact pedigrees with no mutation noise, so they do not test tree-building error (Simulations). The authors state that extinction (deletion) rates are hard to estimate and that an alternative reading, a recent rise in transposition, is possible; the ultrametric step is critical and fungal repeat-induced mutation distorts branch lengths (Model Limits). Single genome, recent population processes ignored. Conflicts with the Alu papers: none found; the paper does not test Alu, and its Yule-versus-master contrast is consistent with Price 2004 (many sources) only in outline.

<details markdown="1">
<summary>More detail and verbatim quotes</summary>

The model is the Charlesworth and Charlesworth (1983) mean copy-number equation with a time-varying transposition rate and constant deletion rate. Four models were fitted in R: Yule (ape), birth-death (laser), exponential change of rate (modified fitSPVAR) and diversity-dependent (DDD). Support intervals come from 100 bootstrapped trees. Imbalance was measured with a beta index (apTreeshape), 500 bootstraps. Simulations kept only runs ending with 15 to 25 copies, with no extra mutation noise added to the trees.

Fot data come from Dufresne et al. 2011: Fot2 (28 copies), Fot3 (46), Fot5 (145), Fot6 (38); segmental duplicates removed; ML trees under GTR+G, made ultrametric with pathd8. Genetic distances reach 35 %. Recent near-identical copies in non-homologous positions suggest all are still active. All lineage-through-divergence curves lie above the pure-birth line, meaning the past per-copy rate was higher. The diversity-dependent model beat birth-death by AIC differences of 15 (Fot2) to 87 (Fot5), but the families occupy only 8, 5, 13 and 4 % of their estimated carrying capacity. Figures that matter: Fig. 2 (simulated LTT plots, four scenarios), Fig. 4 (lineage-through-divergence), Fig. 5 (rate through time with intervals); Table 1 holds rate estimates.

**Quotes.**

- "In a TE-related context, balanced trees arise when all copies can duplicate at the same rate, while unbalanced trees correspond to “master copy” models when only one copy in the genome is able to transpose." (Tree Imbalance)
- "The estimated transposition rates across the TE families are quite similar, between 0.09 and 0.16 per percentage of divergence." (Application to the Dynamics of Fot Elements in F. oxysporum)
- "Frequently, the age of a TE family is calculated as the average distance between copies and a consensus sequence (supposedly close to the ancestral sequence)." (Transposition Dynamics)
- "Tree imbalance is intermediate between the two extreme models of random trees" (Phylogenetic Tree Balance)
- "However, other TEs (such as class I elements) are known to generate a high proportion of “dead on arrival” copies after transposition" (Transposition Dynamics)

</details>

## Gaps (searched, nothing found that answers it)

- 5' truncation frequency of genomic SINE copies (B1, B2, ID, MIR, tRNA SINEs): only the de novo Alu figure (96.5 % full length) was found.
- A rate for poly(A) shortening per generation or per Myr: sources say "shrink rapidly" (Comeaux 2009, Deininger 2011) and "gradually shorten in host generations" (Vassetzky 2021), with no rate.
- Mouse/rodent neutral rate per site per Myr and rodent CpG rate: the mouse genome paper (Waterston 2002) and Lander 2001 were not opened (not in PMC); Hwang & Green give rodent branches only as relative rates.
- Indel rate per site for SINE copies: only the human pseudogene deletion/insertion ratio and a simulator assumption (0.20 per substitution).
- Number of copies needed for an accurate consensus: no source with numbers found; Hubley 2022 measures consensus loss against divergence for 100-copy sets, not against copy number.
- Smit "ancient repeats" consensus-reconstruction paper and Kapitonov & Jurka reconstruction methods: not found as opened text. Giordano 2007 is about dating by nesting, not reconstruction.
- Pólya-urn or explicitly "bursty" amplification models of SINE copies: none found; nearest are Brookfield & Johnson 2006 (equilibrium coalescent), Le Rouzic 2013 (birth-death), Marchani 2009 (master-gene likelihood).
- B1/B2 master-gene papers, tRNA SINEs outside rodents/primates: not covered beyond Vassetzky 2021 and the ID papers.
- The name "AluNet" did not appear in Price 2004; the paper builds a minimum spanning tree. Whether a separate "AluNet" publication exists I could not establish.
- Tools found only by web search, not opened: TEtrimmer, MCHelper, Singh et al. 2010 "algorithm for the reconstruction of consensus sequences of ancient ... transposon copies".
