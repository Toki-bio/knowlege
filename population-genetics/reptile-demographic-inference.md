---
title: Demographic inference from reptile genomes (PSMC, MSMC, SMC++ and others)
type: reference
---

> Type: reference

# Demographic inference from reptile genomes: which methods, which mutation rates, which pitfalls

A catalogue of published reptile genome papers (squamates first, then turtles, crocodilians and the tuatara) that reconstructed population-size history, with the method, the data, the mutation rate and generation time each paper used and where those values came from. Compiled 2026-12-10 from papers opened in full text (Europe PMC / PubMed Central XML) unless an entry says *abstract only*. Each entry gives a short summary and its Source line, then a collapsed "Details" block with quotes, then a line on weaknesses. Companion to [Published tests of PSMC, MSMC and SMC++](../psmc-msmc-tests/).

**Abbreviations.** PSMC = pairwise sequentially Markovian coalescent; MSMC/MSMC2 = multiple sequentially Markovian coalescent (versions 1 and 2); SMC++ = a sequentially Markovian coalescent method that uses the site frequency spectrum (SFS) with many genomes; hPSMC = hybrid PSMC; GONE/GONE2 = linkage-disequilibrium-based Ne estimators; Stairway plot = SFS-based Ne estimator; Ne = effective population size; ROH = runs of homozygosity; 4D sites = four-fold degenerate sites; HiFi = PacBio high-fidelity long reads; ONT = Oxford Nanopore long reads; ddRAD / RADseq = restriction-site-associated DNA sequencing; mu = mutation (substitution) rate; g = generation time.

**Main findings in six lines.**
1. PSMC on one animal is the default in reptile genome papers; MSMC2 is used on phased haplotypes of several animals (sea turtles, crocodilians, Komodo dragon); SMC++, Stairway plot and GONE2 appear when many animals or SFS data exist (rattlesnakes, vipers, geckos, gharial). No reptile paper using cobraa or Beta-PSMC was found; hPSMC appears once (sea turtles).
2. Only one reptile study measured per-generation mutation rates by pedigree (6 reptile species within a 68-species trio study); every other value is borrowed or phylogenetic.
3. Squamate per-generation values in use range from 1.4e-9 to 1.2e-8 (a factor of about 9) and per-year values from 5.6e-10 to 4.7e-9; the same animal can be scaled by several of them.
4. The recipes used for HiFi reads are few: variants called with GATK or bcftools on the reads mapped to the animal's own assembly, depth filters at about one third to two times the average, ROH or mappability handled by hand.
5. Reported pitfalls: sex chromosomes (ZW, XY), repeat masking of the reference, low heterozygosity, low depth, assembly contiguity, the default PSMC time pattern giving false recent peaks, and population structure read as size change.
6. No PSMC/MSMC study of a parthenogenetic lizard or snake, of an amphisbaenian, or of a blind snake was found.

---

<!-- lit-index:start -->
<nav class="lit-index" markdown="0">
<h2 id="index-of-works">Index of works (19)</h2>
<p class="lit-index-sec">1. Squamates analysed with PSMC (one animal per species)</p>
<ol><li value="1"><a href="#src-1">Christmas Island skink &amp; gecko 2025 - Genomes of two Extinct-in-the-Wild reptiles</a></li><li value="2"><a href="#src-2">Perry et al. 2018 - Molecular adaptations ... and insight into amniote genome diversity from the garter snake genome</a></li><li value="3"><a href="#src-3">Gemmell et al. 2020 - The tuatara genome reveals ancient features of amniote evolution</a></li><li value="4"><a href="#src-4">Seven squamate PSMC papers with borrowed or phylogenetic rates (2022-2026): beaded lizard, earless monitor, crocodile lizard, wall gecko, brush lizard, crested gecko, vipers</a></li><li value="5"><a href="#src-5">Sea snakes Hydrophis 2025 - PSMC with pseudo-diploids</a></li><li value="6"><a href="#src-6">Brown treesnake 2026 - Genomic structural variation rescues a classic invader</a></li></ol>
<p class="lit-index-sec">2. Squamates analysed with several animals (MSMC, SMC++, Stairway plot, GONE2)</p>
<ol><li value="7"><a href="#src-7">Komodo dragon 2022 - Population structure, genomic diversity and demographic history</a></li><li value="8"><a href="#src-8">Rattlesnakes, golden lancehead, horned lizard, keelback (2025-2026). SMC++</a></li><li value="9"><a href="#src-9">Geckos and anoles with SFS or RAD data (2022-2026). Stairway plot, GADMA, PSMC</a></li></ol>
<p class="lit-index-sec">3. Turtles and tortoises</p>
<ol><li value="10"><a href="#src-10">Sea turtles (2022-2025). PSMC, MSMC2 and hPSMC</a></li><li value="11"><a href="#src-11">Chelonian PSMC surveys (2019-2026). 12 chelonians, 22 terrapins and tortoises, giant tortoises</a></li><li value="12"><a href="#src-12">Spotted turtle 2026 - PSMC from HiFi reads, two assemblies</a></li><li value="13"><a href="#src-13">Testudo graeca &amp; Rio Grande cooter 2024 - MSMC2 and Stairway plot</a></li></ol>
<p class="lit-index-sec">4. Crocodilians</p>
<ol><li value="14"><a href="#src-14">Chinese alligator, true crocodiles, gharial (2023-2026). MSMC, MSMC2, PSMC, GONE2</a></li><li value="15"><a href="#src-15">Green et al. 2014, Science: where the 7.9e-9 crocodilian rate comes from</a></li></ol>
<p class="lit-index-sec">5. Mutation rates and generation-time scaling</p>
<ol><li value="16"><a href="#src-16">Bergeron et al. 2023 - Evolution of the germline mutation rate across vertebrates</a></li><li value="17"><a href="#src-17">Hilgers et al. 2025 - Avoidable false PSMC population size peaks occur across numerous studies</a></li><li value="18"><a href="#src-18">PSMC-FAC 2026 - Low-coverage false-negative correction</a></li></ol>
<p class="lit-index-sec">5b. Hybrid PSMC (hPSMC): split-time inference</p>
<ol><li value="19"><a href="#src-19">Cahill et al. 2016 - and its uses: hybrid PSMC for divergence times, with the saturation limit</a></li></ol>
</nav>
<!-- lit-index:end -->

## 1. Squamates analysed with PSMC (one animal per species)

<hr class="entry-sep" id="src-1">

### Christmas Island skink and gecko (2025). Genomes of two Extinct-in-the-Wild reptiles. Mol Ecol Resour

*Summary.* The closest published match to a HiFi-based squamate PSMC. One animal per species, variants called with GATK4 from HiFi reads mapped to the animal's own assembly (skink contig-level, 1.40 Gb; gecko chromosome-level, 2.35 Gb, about 30x HiFi). **Source:** DOI 10.1111/1755-0998.13780 (Crossref-checked); open full text, PMC12142722. Cite by DOI.

<details markdown="1">
<summary>Details</summary>

- **PSMC set-up.** "We tested several modifications of the time-segment parameter -p, but focus the results of PSMC with parameters -N 25 -t 12 -r 5 -p '4 + 30*2 + 4 + 6 + 10'" (section 2.9, taken from Schield et al. 2022).
- **HiFi adaptations.** "because the majority of HiFi reads mapped uniquely, we did not make a mappability mask. We did, however, mask homozygous regions greater than 1 Mb"; "we kept all reference genotype calls because GATK does not calculate the required FQ field".
- **Filters.** All-sites GVCF; "depth filters below 0.66x average coverage and above 1.5x average coverage, as well as QD >10"; the stricter depth filters "would exclude most hemizygous (0.5x coverage) or duplicated (2x coverage) regions".
- **mu and g.** "6.125 x 10^-9 per site per generation for both species, calculated from the phylogenetically inferred median squamate mutation rate of 1.75 x 10^-9 per site per year (Gemmell et al., 2020)"; g = 3.5 years (captive generation time).
- **Sex chromosomes.** Skink XY found as a 15 Mb region at half coverage on contig 8, confirmed with X-linked skink genes; gecko "no clear signal".
- **Heterozygosity.** Skink 0.007, gecko 0.005 per base pair, "consistent with large historical population sizes".

</details>

*Weaknesses.* The mutation rate is the Gemmell squamate median converted by 3.5 years; it is not a skink or gecko measurement (the authors say it "is not well understood"). The XY region is handled by depth, not removed from PSMC input in the extracted text.

<hr class="entry-sep" id="src-2">

### Perry et al. (2018). Molecular adaptations ... and insight into amniote genome diversity from the garter snake genome. Genome Biol Evol

*Summary.* The source of the squamate per-year rate of 7.7e-10 used by several later reptile papers. A phylogenetic neutral rate from 4D sites, not a pedigree rate. **Source:** DOI 10.1093/gbe/evy157 (Crossref-checked); open, PMC6110522.

<details markdown="1">
<summary>Details</summary>

- "squamate reptiles have an average substitution rate (0.00076 per site per million year) that is similar to mammals (0.0008)"; "Snakes appear to have slightly lower substitution rates (Avg. = 0.00074) compared with lizards (Avg. = 0.00077)", python lowest, garter snake highest. Method: relaxed log-normal clock, BEAST v2.4.7, 4D third-codon positions.
- Used as 7.7e-10 per site per year by the Guatemalan beaded lizard paper (12.3 years -> 9.47e-9 per generation), the earless monitor paper (10.6 years -> 8.16e-9) and the round-tailed horned lizard paper (recombination scaling).

</details>

*Weaknesses.* The crested gecko paper cites "Perry et al." for 5.6e-10 per site per year; that number is not what this paper's text gives (7.6e-10 to 7.7e-10), so one of the two sentences is imprecise. A phylogenetic rate depends on the fossil calibration, and is a divergence rate, which can differ from the germline rate for recent time scales.

<hr class="entry-sep" id="src-3">

### Gemmell et al. (2020). The tuatara genome reveals ancient features of amniote evolution. Nature

*Summary.* One tuatara PSMC; also the source of the squamate median rate 1.75e-9 per site per year used by the Christmas Island paper. **Source:** DOI 10.1038/s41586-020-2561-9 (PubMed metadata checked; Crossref title check passed); open, PMC7116210.

<details markdown="1">
<summary>Details</summary>

- "Pairwise sequential Markovian coalescent plot of the demographic history of tuatara using a mutation rate of 1.4 x 10^-8 substitutions per site per generation and a generation time of 30 years" (Fig. 3c legend).
- Extended Data Fig. 9: substitution rates at 4D sites by clade, from r8s penalized likelihood. Squamates (n = 13) have a median of 0.00178 with fossil constraints and 0.00175 with TimeTree ages. Tuatara is 0.00157-0.00159, turtles about 0.00140, and crocodilians from 0.00128.
- Units: the Supplementary Information (section 14.5) says the rates are "substitution per site per million years". So the squamate median 0.00175 per Myr equals 1.75e-9 per site per year, which matches how the Christmas Island paper reads it.
- PSMC settings (SI 18.1): N = 25, t = 5, rho = 1, p = 4+25*2+4+6, with 100 bootstraps. Plots were scaled with mu = 1.4e-8 and 2e-8 per generation and g = 20 or 30 years.
- Stated source of mu (SI 18.1): "based on the divergence time between Anolis and tuatara and substitutions per site per generation obtained from our analysis of 4-fold degenerate sites".

</details>

*Weaknesses.* The stated source of mu does not reproduce from the paper's own tuatara rate. That rate is 0.00159 per site per Myr, and 0.00159 per Myr × 30 years = 4.8e-8 per generation, not 1.4e-8. This is a digest check, not the paper's own number. The TimeTree analysis fixed Lepidosauria at 252 My, so the about 251 My Lepidosauria age from the fossil set comes from a fixed root and amniote age. It is not an independent estimate. Read in full 2026-12-11 (main text and 179-page SI).

<hr class="entry-sep" id="src-4">

### Seven squamate PSMC papers with borrowed or phylogenetic rates (2022-2026): beaded lizard, earless monitor, crocodile lizard, wall gecko, brush lizard, crested gecko, vipers

*Summary.* Seven further squamate PSMC papers, all on one animal (or the highest-depth animal of a population) and all with a borrowed or phylogenetic rate. **Sources:** Guatemalan beaded lizard, G3 2022, DOI 10.1093/g3journal/jkac276 (PMC9713440); earless monitor, BMC Biol 2026, DOI 10.1186/s12915-026-02552-4 (PMC12961865); Chinese crocodile lizard, Mol Biol Evol 2022, DOI 10.1093/molbev/msab359 (PMC8788223) and iScience, DOI 10.1016/j.isci.2025.114258 (PMC12757535); common wall gecko, G3 2026, DOI 10.1093/g3journal/jkag072 (PMC13148402); blacktail brush lizard, Genome Biol Evol 2023, DOI 10.1093/gbe/evad210 (PMC10699878); crested gecko, G3 2025, DOI 10.1093/g3journal/jkae265 (PMC11797025); Cerastes vipers, BMC Genomics 2026, DOI 10.1186/s12864-026-13357-8. All Crossref-checked where listed in the notes file.

<details markdown="1">
<summary>Details</summary>

- **Beaded lizard.** Long reads at 86x, contigs of at least 500 kb with minimum heterozygosity 1e-5 used for the consensus; ROH filtering because "recent inbreeding can affect PSMC estimates"; -t 10 because of low heterozygosity (1.454e-4); mu 9.47e-9 per generation = 12.3 years x 7.7e-10 per year; g from the IUCN method (age at first reproduction + 0.3 x reproductive span). Quote: "changing the generation time and rescaling the mutation rate accordingly does not affect the timings of declines".
- **Earless monitor.** Heterozygosity 0.00042; "-p = 4 + 25 x 2 + 4 + 6", re-run with 34 and 24 bins because of low heterozygosity; mu 8.16e-9 = 10.6 years x 7.7e-10.
- **Crocodile lizard.** mu 3.05e-9 per generation, g = 4 years, from a BaseML local clock on 4D sites of five lizards; the authors say it is "relatively low compared with other squamates" and test 2x and 3x in simulation. The iScience paper used "vcfutils.pl vcf2fq ... -d 15 -D 100 -l 5" and "fq2psmcfa -q 20" and "-p 2+2+25*2+4+6" because "the default can potentially lead to a recent artificial peak".
- **Wall gecko.** Illumina 75 Gb, mapping quality 30; "squamate mutation rate of 1.1 x 10^-8 substitutions/site/generation and a generation time of 3.5 years ... following previous experiences on reptiles (Green et al."; "No assembled sex chromosomes were identified" by coverage; alternative -p settings gave consistent timing.
- **Brush lizard and four other iguanians.** About 30x re-mapped public reads, "samtools mpileup -Q 30 -q 30 ... vcfutils.pl vcf2fq -d 3 -D 30 -Q 30", mu "average reptile mutation rate of 1.17 x 10^-8 (Bergeron et al. 2023)".
- **Crested gecko.** Illumina 82x + ONT 83x, g = 2 years, 5.6e-10 per site per year; heterozygosity 0.616%; "PSMC has limited temporal resolution for both recent population dynamics (within the last 10,000 years) and distant timescales".
- **Cerastes vipers.** PSMC only on three samples above 25x; mu 2.4e-9 per generation and g = 3 years "following [42, 76, 77]".

</details>

*Weaknesses and contradictions.* The same lineage gets 9.47e-9 (beaded lizard), 3.05e-9 (crocodile lizard), 1.1e-8 (wall gecko), 1.17e-8 (brush lizard) and 2.4e-9 (vipers) per generation. The 1.17e-8 value is a mean over six reptile species with a confidence interval of 5.3e-9 to 1.8e-8 (see Bergeron et al. below), not a squamate rate.

<hr class="entry-sep" id="src-5">

### Sea snakes Hydrophis (2025). PSMC with pseudo-diploids. Ecol Evol

*Summary.* PSMC on 16 individuals, including "pseudo-diploids" built from two individuals. Shows that the reference's repeat masking changes the result. **Source:** DOI 10.1002/ece3.71627 (Crossref-checked); open, PMC12178717.

<details markdown="1">
<summary>Details</summary>

- "The genome-wide average mutation rate (mu) and average generation time (g) of laticaudins are inferred to be mu = 2 x 10^-9 [per base per year] and g = 5 [years] (Kishida et al. 2021)", that is 1e-8 per generation.
- "Ne plots using unmasked reference genome assemblies differ greatly from those using repeat-masked references"; plots of pseudo-diploids with unmasked references "go to a very high value". The masked references of two Hydrophis species gave "almost identical trajectories".
- PCR-free Illumina libraries, 2 x 151 bp; the Z chromosome identified from the autosome-to-Z coverage ratio.

</details>

*Weaknesses.* Kishida et al. 2021 was not opened; the value is a phylogenetic rate for a related sea-snake group.

<hr class="entry-sep" id="src-6">

### Brown treesnake (2026). Genomic structural variation rescues a classic invader. Sci Adv

*Summary.* Haplotype-resolved assembly (Z and W assembled separately); PSMC on the same individual with about 20x Illumina; GONE2 on eight further animals. **Source:** DOI 10.1126/sciadv.aed3656 (Crossref-checked); open, PMC13398492.

<details markdown="1">
<summary>Details</summary>

- "To ensure that our PSMC results did not include an artifactual Ne peak ... we split the first time window".
- "A generation time of 5 years was used ... and a mutation rate of mu = 7.29 x 10^-09" (taken from a threatened-rattlesnake inbreeding paper, Ochoa and Gibbs 2021, Mol Ecol, DOI 10.1111/mec.16147; the origin of that value was not opened).
- GONE2: Z-chromosome SNVs excluded "because sex chromosomes have specific inheritance patterns and sex-specific recombination rates"; chromosomes shorter than 20 Mb excluded (a GONE2 requirement).

</details>

*Weaknesses.* A rattlesnake rate applied to a colubrid.

## 2. Squamates analysed with several animals (MSMC, SMC++, Stairway plot, GONE2)

<hr class="entry-sep" id="src-7">

### Komodo dragon (2022). Population structure, genomic diversity and demographic history. Mol Ecol

*Summary.* MSMC on one high-coverage sample out of many resequenced animals; ZW handled by half-coverage detection. **Source:** DOI 10.1111/mec.16121 (Crossref-checked); open, PMC9292392.

<details markdown="1">
<summary>Details</summary>

- "mutation rate of 7.9 x 10^-9 bp^-1 per generation (Green et al., 2014) and a generation time of 12 years (Auffenberg, 1981)".
- "female Komodo dragons have heteromorphic sex chromosomes (ZW)"; Z scaffolds showed "approximately half of the mean coverage" in females; variants on Z called with ploidy 1.
- "the uncertainty over a precise mutation rate estimate are additional factors that need further evaluation".

</details>

*Weaknesses.* The rate is a crocodilian per-generation value from Green et al. 2014 (see the Green et al. 2014 entry): borrowing it for a lizard with another generation time changes the implied rate per year.

<hr class="entry-sep" id="src-8">

### Rattlesnakes, golden lancehead, horned lizard, keelback (2025-2026). SMC++

*Summary.* SMC++ in population data sets. **Sources:** Crotalus, PNAS 2026, DOI 10.1073/pnas.2609058123 (PMC13214041); Bothrops insularis, Genome Biol Evol 2025, DOI 10.1093/gbe/evaf243 (PMC12758475; assembly from two PacBio HiFi cells, 40.6 Gb); Phrynosoma modestum, Genome Biol Evol 2026, DOI 10.1093/gbe/evag217; Rhabdophis nuchalis, Ecol Evol, DOI 10.1002/ece3.74438.

<details markdown="1">
<summary>Details</summary>

- Rattlesnakes: 181 animals, new long-read plus Hi-C reference; "demographic histories ... using ... SMC++"; sex chromosomes treated as a separate speciation barrier. mu and g were not extracted (supplement).
- Golden lancehead: "mutation rate of 1.25 x 10^-8 per site per generation and a generation time of 2 years" from other Bothrops and snake studies; "We excluded the sex chromosome from this analysis to avoid bias in the demographic inference".
- Round-tailed horned lizard (*Phrynosoma modestum*, PMC13554808): 26 animals, Illumina NovaSeq 150 bp pairs at about 10x, mapped to the *P. platyrhinos* reference. SMC++ was **not** used to report a population-size history: it only supplied the demographic model that pyrho needs to estimate recombination rates ("We estimated demographic history with SMC++ v1.15.2 ... with five individuals randomly selected from a single clade of the North population to avoid potential Wahlund effects that could bias recombination rate estimates"). No SMC++ curve is shown in the main text. Recombination rates were scaled with 7.7e-10 "substitutions per site per year" (Perry et al. 2018). Population sizes and split times come from BPP (MSC-M) on 4,961 UCE loci: North and South lineages split about 7 Ma (6.23-10.38 Ma depending on the assumed 12-20 Ma *P. modestum*-*P. douglasii* split), with present sizes "similar and larger than the ancestral size" (Table S4, supplement).
- Keelback: g = 3 years; "Given the absence of species-specific mutation rate reports ... we adopted the mutation rate of Hydrophis curtus (Peng et al. 2020), namely 4.71 x 10^-9 per site per year" (unit as printed; probably per generation, not checked).

</details>

*Weaknesses.* The keelback value is 6x the Perry rate if truly per year; Peng et al. 2020 was not opened. The horned-lizard paper gives no reason for choosing SMC++ over PSMC; its use (several unphased animals from one clade, as input to pyrho) is the only stated purpose. Its BPP population sizes (Table S4) are in a supplement that could not be fetched by script (source request).

<hr class="entry-sep" id="src-9">

### Geckos and anoles with SFS or RAD data (2022-2026). Stairway plot, GADMA, PSMC

*Summary.* Stairway plot v2 on a ddRAD SFS (Schlegel's gecko, DOI 10.1093/pnasnexus/pgac245, PMC9802249; Lima leaf-toed gecko, DOI 10.1038/s41598-023-45715-x); GADMA on RADseq (Lesser Antilles anoles, DOI 10.1111/mec.70472).

<details markdown="1">
<summary>Details</summary>

- Schlegel's gecko: "mutation rate values were based on those of Cnemaspis geckos (0.025% Myr^-1)". Lima gecko: "The mutation rate was assumed to be 2.4 x 10^-9, since this value is frequently used in studies on species of the order Squamata", g = 1 year. Lesser Antilles anoles: "genome-wide mutation rate of 1.73 x 10^-9 mutations/site/generation and a 1-year generation time".
- Cuban Anolis (BMC Ecol Evol 2022, DOI 10.1186/s12862-022-02086-7): PSMC per species with species-specific mu of 1.4e-9 to 2.1e-9 and g = 1 year; "SNPs were called in regions where reads were mapped at a depth of one-third to twice the average genome depth".
- Anolis pogus (J Hered 2026, DOI 10.1093/jhered/esaf039): WGS at 3.35x, PSMC on animals above 5x, "-p 4 + 30*2 + 4 + 6 + 10", g = 1 year.

</details>

*Weaknesses.* These are the lowest per-generation values in the survey; their sources were not opened.

## 3. Turtles and tortoises

<hr class="entry-sep" id="src-10">

### Sea turtles (2022-2025). PSMC, MSMC2 and hPSMC

*Summary.* Chromosome-level green and leatherback genomes with PSMC on every sampled animal; Illumina data of five species with MSMC2 and hPSMC; haplotype-resolved assemblies of seven species with PSMC and MSMC2. **Sources:** DOI 10.1073/pnas.2201076120 (PMC9962930); DOI 10.1111/mec.16113 (PMC9292604); DOI 10.1093/gigascience/giaf105 (PMC12448945).

<details markdown="1">
<summary>Details</summary>

- PNAS: MSMC2 elsewhere "found steep declines in Ne for green turtles >100,000 y" "not detected in our PSMC analyses"; "MSMC analyses inferring larger Ne for more ancient time scales"; "importance of using highly contiguous genomes for accurate ROH assessment".
- Mol Ecol: "7.9 x 10^-9 substitutions/site/generation (as estimated using the genomes of other reptiles: Green et al., 2014)"; MSMC2 on two haplotypes per species; "We did not find any differences in MSMC estimates between nonphased and phased data ... demonstrating that phasing does not insert biases when analysing a single individual"; reference bias tested by repeating hPSMC with a leatherback reference.
- GigaScience: g = 30 years and "1.2 x 10^-8 per generation" in one sentence, "1.2 x 10^-7" in the methods sentence (inconsistent within the paper); MSMC2 "broadly consistent" with PSMC.
- Olive ridley (iScience 2025, DOI 10.1016/j.isci.2025.111776): 7.9e-9, g = 20 years.

</details>

*Weaknesses.* Different mutation rates are used for the same sea-turtle genomes (7.9e-9 and 1.2e-8). Typo in GigaScience methods.

<hr class="entry-sep" id="src-11">

### Chelonian PSMC surveys (2019-2026). 12 chelonians, 22 terrapins and tortoises, giant tortoises

*Summary.* PSMC on 12 chelonians (DOI 10.1093/molbev/msag114, PMC13221643), on 22 terrapins and tortoises from public data (DOI 10.1111/1755-0998.70040), and on two giant tortoises (DOI 10.1038/s41559-018-0733-x, PMC6314442).

<details markdown="1">
<summary>Details</summary>

- MBE 2026: mu = 1.0e-8 per generation; default -p "revealed insufficient resolution for recent demographic events and potential overfitting of ancient intervals"; "PSMC assumes a single panmictic population, the presence of distinct subpopulations can lead to an overestimation of recent declines".
- Mol Ecol Resour 2025: per-species mu computed as "(pairwise genomic distance x generation time)/(2 x divergence time)", per year 2.62e-10 to 7.83e-10, per generation 4.54e-10 to 1.14e-8; depth filter "less than one-third and more than double the mean DOC"; "under- or overestimated values of mutation rate and generation time can skew the graph, moving the curve along the axis but keeping the principal shape".
- Giant tortoises: "default mutation rate (mu) for humans of 2.5x10^-8 and an average generation time (g) of 25 years", that is, the human PSMC default used for tortoises.

</details>

*Weaknesses.* The giant-tortoise scaling is a human rate. The terrapin rates are tree-based per species and so differ widely.

<hr class="entry-sep" id="src-12">

### Spotted turtle (2026). PSMC from HiFi reads, two assemblies. J Hered

*Summary.* The clearest published HiFi to PSMC recipe in a reptile. **Source:** DOI 10.1093/jhered/esag049 (Crossref-checked; PMC13733500).

<details markdown="1">
<summary>Details</summary>

- "We used samtools and bcftools (v1.18) to call genotypes with the HiFi reads for each assembly, subsequently filtered to retain those with depths between 14 and 80x (i.e. approximately 0.33 and 2 times the average depth) and Q > 20."
- "We ran PSMC with the parameters '-t 20 -p 50*2+6' to ensure a minimum of 10 recombination events per time interval and avoid erroneous Ne peaks at recent intervals (Hilgers et al. 2025)."
- mu 1.2e-8 (Shaffer et al. 2013), g about 20 years; heterozygosity 0.39% and read error 0.12% (GenomeScope2). PSMC from the Hi-C and the ONT assemblies gave "essentially identical" histories.

</details>

*Weaknesses.* One animal; the 0.12% HiFi error rate is of the same order as heterozygosity in low-diversity taxa.

<hr class="entry-sep" id="src-13">

### Testudo graeca and Rio Grande cooter (2024). MSMC2 and Stairway plot

*Summary.* MSMC2 on a reference-guided assembly; Stairway plot on folded SFS. **Sources:** DOI 10.1371/journal.pone.0303408; DOI 10.1093/jhered/esae011.

<details markdown="1">
<summary>Details</summary>

- Tortoise: "6 x 10^-10 substitutions per year" from "c. 6% divergence ... c. 50 Mya"; g = 17.72 years; "approaches such as MSMC2 and related methods lose in accuracy for scaffold lengths under 100 kb - 1 Mb [53]" (reference 53 not opened); "Using reference genomes from distantly related species can negatively impact SNP calling ... biasing heterozygote calling. This effect is significant in turtles and tortoises".
- Cooter: mu 1.28e-8 per generation; "long generation time and slow mutation rates of turtles".

</details>

*Weaknesses.* The contiguity claim is a sentence in a discussion, with a human reference; no reptile benchmark of contig length versus PSMC or MSMC2 accuracy was found.

## 4. Crocodilians

<hr class="entry-sep" id="src-14">

### Chinese alligator, true crocodiles, gharial (2023-2026). MSMC, MSMC2, PSMC, GONE2

*Summary.* MSMC and MSMC2 on resequenced animals (alligator, DOI 10.1111/1755-0998.13702, PMC10087395); MSMC2 on the two phased haplotypes of long-read assemblies (crocodiles, DOI 10.1093/g3journal/jkag178, PMC13535408); PSMC plus GONE2 (gharial, DOI 10.1186/s12863-026-01483-x, PMC13810705).

<details markdown="1">
<summary>Details</summary>

- Alligator: MSMC "-R -i 20 -t 6 -p '10*1 + 15*2'"; "mutation rate of 7.9*10^-9 substitutions per site per generation (Green et al., 2014)", g = 20 years; MSMC2 divergence from four animals per population.
- Crocodiles: "Because crocodilians lack differentiated sex chromosomes, all genomic regions were treated uniformly"; 7.89e-9, g = 20 years, "based on estimates reported previously for crocodilians"; a k-mer analysis "did not converge" for one sample with 32.63x partly fragmented DNA.
- Gharial: 8e-9 per generation, g = 25 years; GONE2 on ddRAD data, "GONE2 requires a minimum chromosome length of 20 cM", short scaffolds excluded.

</details>

*Weaknesses.* All three depend on one crocodilian value (Green et al. 2014), not opened here.

<hr class="entry-sep" id="src-15">

### Green et al. 2014, Science: where the 7.9e-9 crocodilian rate comes from

Green RE et al. 2014. Three crocodilian genomes reveal ancestral patterns of evolution among archosaurs. *Science* 346:1254449. DOI 10.1126/science.1254449. Full text read (author manuscript PMC4386873, via PubMed Central); supplement not read.

**Short summary.** Genomes of the American alligator, saltwater crocodile and Indian gharial (Illumina, AllPaths-LG / SOAPdenovo). PSMC on each, g = 20 years. The mutation rate is phylogenetic, not measured in a pedigree: "we estimate the overall divergence between alligator and crocodile to be 7.1%", with "90 MY as the time of the most recent common ancestor" and "an average generation time of 20 years". 0.071 / (2 x 90 My) = 3.9e-10 per site per year, x 20 years = 7.9e-9 per generation.

<details><summary>Broader coverage</summary>

- Main text: "μ = 7.9 × 10^-9 substitutions site^-1 generation^-1" from the alligator-crocodile divergence; crocodilian rate per year about an order of magnitude below lepidosaurs and mammals.
- Heterozygosity from reads mapped to the own assembly (BWA, GATK, sites at exactly mean depth): alligator 0.000136, gharial 0.000217, crocodile 0.000360.
- PSMC: SAMtools calls, mapping quality > 30, base quality > 20; 100 bootstraps by splitting scaffolds.
- Infinite-sites assumption (no correction for back mutations), stated as justified by the small divergence.
</details>

**⚠ Weaknesses and contradictions.**
- Unit slip in the Methods: the same value is printed as "7.89 × 10^-9/year/site"; the arithmetic and the main text make it per generation.
- The value depends on the 90 My calibration and the 20-year generation time; it is a crocodilian rate. Papers on Komodo dragon (g 12 y), sea turtles and other reptiles borrow 7.9e-9 per generation unchanged, which implies a different rate per year for each (for g = 12 y: 6.6e-10 per year, close to the squamate 4D rate of Perry et al. 2018 by coincidence, not by derivation).
- Phylogenetic rates and pedigree rates differ; the only pedigree-based reptile mean (Bergeron et al. 2023) is 1.17e-8 per generation.

## 5. Mutation rates and generation-time scaling

<hr class="entry-sep" id="src-16">

### Bergeron et al. (2023). Evolution of the germline mutation rate across vertebrates. Nature

*Summary.* The only pedigree study that includes reptiles (6 species among 68; 151 trios). **Source:** DOI 10.1038/s41586-023-05752-y (Crossref-checked); open, PMC9995274.

<details markdown="1">
<summary>Details</summary>

- "mutation rates per generation are higher in reptiles (average of all species 1.17 x 10^-8, 95% CI of the mean = 5.34 x 10^-9 to 1.80 x 10^-8)"; "reptiles ... negligible male bias".
- The same paper runs PSMC on one father per species with "the minimum depth ... set to one-third of the average for the sample and twice the average for the maximum" and "-N25 -t15 -r5 -p 4 + 25 x 2 + 4 + 6".

</details>

*Weaknesses.* The 6 reptile species are in Supplementary Table 1, not opened here; their generation times differ widely, so the mean of per-generation rates is not a squamate rate.

<hr class="entry-sep" id="src-17">

### Hilgers et al. (2025). Avoidable false PSMC population size peaks occur across numerous studies. Current Biology

*Summary.* Default PSMC time bands create false recent peaks followed by collapses; the remedy is to split the first time window and test several patterns. **Source:** DOI 10.1016/j.cub.2024.09.028 (Crossref-checked); **abstract only** (PubMed 39919744).

<details markdown="1">
<summary>Details</summary>

- "ill-set default parameters cause false peaks in our own and published data, which can be avoided by adjusting parameter settings"; "Newer methods, like Beta-PSMC, perform better but do not always avoid this artifact"; "certain changes in population structure can cause similar patterns".
- Reptile papers that followed it: spotted turtle (-t 20 -p 50*2+6), crocodile lizard (-p 2+2+25*2+4+6), Christmas Island pair, chelonians, brown treesnake.

</details>

*Weaknesses.* Only the abstract was read; the settings are not quoted from the full text.

<hr class="entry-sep" id="src-18">

### PSMC-FAC (2026). Low-coverage false-negative correction. Biology

*Summary.* PSMC is "highly sensitive to sequencing coverage, with low coverage producing systematic underestimation of heterozygosity", and an automated false-negative-rate correction is proposed. **Source:** DOI 10.3390/biology15080631; open, PMC13113865. Species set not extracted.

## 5b. Hybrid PSMC (hPSMC): split-time inference

<hr class="entry-sep" id="src-19">

### Cahill et al. (2016) and its uses: hybrid PSMC for divergence times, with the saturation limit

*Summary.* hPSMC runs PSMC on an artificial "hybrid" genome built from one haploid genome of each of two lineages. The hybrid cannot coalesce more recently than the split, so the inferred population size rises steeply at the split. The date is read by comparing the curve with PSMC runs on simulated splits of known age, not from the rise itself. In reptiles it has been published once (sea turtles). **Sources:** Cahill JA, Soares AER, Green RE, Shapiro B. 2016. Philos Trans R Soc B 371:20150138, DOI 10.1098/rstb.2015.0138 (Crossref/Europe PMC record checked; **abstract only**, full text not served by PMC XML or the publisher); toolkit README, github.com/jacahill/hPSMC (read); sea turtles, Vilaca et al. 2022 Mol Ecol, DOI 10.1111/mec.16113 (PMC9292604, full text read); toothed whales, Westbury et al., bioRxiv DOI 10.1101/2020.10.23.352286 (published version listed by bioRxiv as DOI 10.1111/mec.17069; **abstract only**).

<details markdown="1">
<summary>Broader coverage</summary>

- **Method paper (abstract).** "PSMC plots generated using artificial hybrid genomes show rapid increases in effective population size at the time when the two parent lineages diverge"; "even without high coverage or phased input data, PSMC can detect the end of significant gene flow between populations by comparing the PSMC output from artificial hybrids to the output of simulations with known demographic histories". Applied to great apes and *Ursus* bears; the authors suggest "up to one million years of continued gene flow between chimpanzees and bonobos". The simulated divergence range and stated limits are in the full text, which was not read.
- **Toolkit README.** The divergence estimate is "the range of values for divergence time that intersect your hPSMC plot between 1.5 and 10 times pre-divergence Ne", given as "the narrowest range of inconsistent simulations surrounding the consistent simulations". "A purely visual interpreation of hPSMC output plots is susceptible to user bias and not replicable." "The very high basequality threshold -Q60 is useful for minimizing the impact of sequencing error." The option flags for bin size, mutation rate and generation time "are silently failing" (edit the defaults in the scripts). The bin flag appears as `-b10`.
- **Sea turtles (full text).** hPSMC on pairs of Cheloniidae and the green turtle, Illumina data, "bin interval of 10 bp to account for possible saturation" and "4 + 25*2 + 4 + 6" atomic intervals; scaling with 7.9e-9 per site per generation (Green et al. 2014) and each pair's mean generation time. Result: gene flow "ceased 10-14 Ma" (hawksbill/loggerhead), 7-10 Ma (hawksbill/olive ridley), 9-12 Ma (loggerhead/olive ridley), and 25-46 Ma for pairs with the green turtle. Results "did not change" when reads were mapped to a second reference (leatherback).
- **Toothed whales (abstract).** Demographic analyses "provided evidence that introgressive gene flow has likely ceased between all species pairs tested"; the details were not read.
- **Arithmetic on saturation (mine, not from a paper).** The chance that a bin of b bases differs in a hybrid at per-site divergence d is about 1 - exp(-b d). At d = 2.2 % this is 0.89 for 100 bp, 0.36 for 20 bp and 0.20 for 10 bp; at d = 1 % it is 0.63 for 100 bp. Pairwise divergence per Myr is twice the per-year substitution rate, so a given divergence ceiling in per-site terms translates to very different ages for slow (turtle) and fast (squamate) clocks.

</details>

*Weaknesses and contradictions.*
- No paper found states a maximum divergence for hPSMC in per-site terms; the 10-bp bin in the turtle paper is justified only as a guard against saturation. The saturation arithmetic above is not a published limit.
- The turtle hPSMC dates (7-14 Ma within Carettini) are far younger than the nuclear phylogeny dates of the same paper; the authors read this as gene flow continuing after the split. The README's own words ("end of gene flow", range of simulations) mean hPSMC gives a lower bound on the split when gene flow was absent or when the curve is hard to resolve; a reviewer comment on the dolphin preprint raised the same possible downward bias (reported by a search result, not verified).
- The scaling uses a crocodilian mutation rate (Green et al. 2014) for turtles, which is itself phylogenetic (see the Green et al. 2014 entry above); the dates scale linearly with it.
- Cahill et al. used a visual-versus-simulation comparison; the README warns that visual reading is not replicable, and its flags fail silently.
- No hPSMC paper on squamates, birds or fishes was found in this search (searched 2026-12-11; coverage limited to web and Europe PMC/bioRxiv metadata).

## 6. Pitfalls reported in reptile papers, with the paper that reported each

- **Sex chromosomes:** ZW Komodo dragon (Z at half coverage in females); XY skink at half coverage on a 15 Mb contig; Z excluded for GONE2 and SMC++ (brown treesnake, lancehead); crocodilians and the European pond turtle lack differentiated sex chromosomes.
- **Repeat masking of the reference:** sea snakes (unmasked reference changed Ne plots greatly).
- **Low heterozygosity:** beaded lizard and earless monitor reduced the number of atomic intervals (-t 10; 34 and 24 bins).
- **Contiguity:** beaded lizard used contigs of at least 500 kb only; the tortoise paper claims MSMC2-like methods lose accuracy for scaffolds under 100 kb to 1 Mb (reference not opened).
- **Depth:** filters of one third to two times the mean depth (turtles, Anolis, Bergeron), 0.66x to 1.5x (Christmas Island, HiFi), 14-80x of about 40x (spotted turtle HiFi); PSMC-FAC and the Anolis pogus 3.35x data show the low-depth end.
- **PCR or amplified libraries:** the sea-snake data are PCR-free Illumina; the Stairway plot geckos use ddRAD libraries with PCR; no paper tested PCR-amplified low-input libraries for PSMC.
- **HiFi versus Illumina calls:** Christmas Island (GATK on HiFi) and spotted turtle (bcftools on HiFi); no paper compared HiFi-based and Illumina-based PSMC curves of the same animal.
- **Parthenogenetic or polyploid taxa:** no PSMC study found; a whiptail genome paper states that unisexual lineages "maintain the fixed heterozygosity that resulted from their hybrid origin" with population-specific loss of heterozygosity (DOI 10.1093/gbe/evaf228).
- **Time pattern and false peaks:** Hilgers et al. 2025 (abstract only).
- **Population structure:** "the presence of distinct subpopulations can lead to an overestimation of recent declines" (chelonian MBE 2026).

## 7. Squamate mutation rates in use, with source

| value | unit | source named by the paper | kind |
|---|---|---|---|
| 1.75e-9 | per site per year | Gemmell et al. 2020 (squamate median, 4D sites, fossil-calibrated) | phylogenetic |
| 7.7e-10 (0.00076-0.00077 per Myr) | per site per year | Perry et al. 2018 (garter snake paper) | phylogenetic |
| 5.6e-10 | per site per year | "Perry et al." in the crested gecko paper | phylogenetic (value not matched in Perry text) |
| 2e-9 | per site per year | Kishida et al. 2021 (laticaudin sea kraits; not opened) | phylogenetic |
| 4.71e-9 | "per site per year" | Peng et al. 2020 (Hydrophis curtus; not opened; unit doubtful) | phylogenetic |
| 1.17e-8 | per generation | Bergeron et al. 2023 (mean of 6 reptiles) | pedigree mean |
| 7.9e-9 / 7.89e-9 | per generation | Green et al. 2014 (crocodilians; alligator-crocodile divergence 7.1 %, split 90 My, g 20 y) | phylogenetic |
| 3.05e-9 | per generation | crocodile lizard paper (BaseML, 4 years) | phylogenetic |
| 5e-9 | per generation | toad-headed agamid (4D sites, 3 years) | phylogenetic |
| 7.29e-9 | per generation | Ochoa and Gibbs 2021 (rattlesnake) | not opened |
| 1.25e-8 | per generation | Bothrops and other snakes (Grazziotin 2006, Pasquesi 2018, Ludington and Sanders 2021) | borrowed |
| 2.4e-9 | per generation | "frequently used in Squamata" (Lima gecko, Cerastes) | borrowed |
| 1.4e-9 to 2.1e-9 | per generation | Cuban Anolis (derivation not extracted) | |
| 1.73e-9 | per generation | Lesser Antilles anoles | |
| 6e-10 | per site per year | tortoise paper (50 Mya split) | phylogenetic |

## Source requests (not opened; no guess made)

Bergeron et al. 2023 Supplementary Table 1; Kishida et al. 2021; Peng et al. 2020; Ochoa and Gibbs 2021 (DOI 10.1111/mec.16147); Shaffer et al. 2013; the references behind 2.4e-9 and 1.25e-8; reference 53 of the Testudo graeca paper; full text of Hilgers et al. 2025; full text of Cahill et al. 2016 (DOI 10.1098/rstb.2015.0138) and of the Westbury et al. toothed-whale paper (DOI 10.1111/mec.17069).

## Not found

No squamate study that ran PSMC, MSMC2 or SMC++ on HiFi reads from PCR-amplified low-input libraries; no study comparing HiFi-based and Illumina-based PSMC of one reptile; no reptile benchmark of assembly contiguity against PSMC or MSMC2 accuracy; no PSMC of parthenogenetic squamates; none on amphisbaenians or blind snakes; no cobraa, Beta-PSMC or GONE (v1) use in a reptile. Several related papers were found but their text was not retrieved (see the notes file), and the search used Europe PMC and PubMed rather than Google Scholar or GitHub.
