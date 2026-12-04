---
title: Published tests of PSMC, MSMC and SMC++
type: reference
---

> Type: reference

# Published tests of PSMC, MSMC/MSMC2 and SMC++: what has been checked, and what was found

A catalogue of published studies that **tested** how robust or biased single- and few-genome demographic
curves are, rather than just using them. One entry = one study and one test. Compiled 2026-11-22; extended 2026-12-04.

**Methods covered.** PSMC (pairwise sequentially Markovian coalescent; Li & Durbin 2011);
MSMC (multiple sequentially Markovian coalescent; Schiffels & Durbin 2014), MSMC2 (its second version) and
PSMC' (MSMC run on two haplotypes); SMC++ (Terhorst et al. 2017); hPSMC (hybrid PSMC, run on an artificial
hybrid of two species); and, where they appear in benchmarks, Relate, stairway plot, FitCoal, PopSizeABC,
CHIMP (CHMM History-Inference Maximum-Likelihood Procedure), PHLASH (population history learning by averaging
sampled histories) and cobraa (coalescence-based reconstruction of ancestral admixture).

**Other abbreviations.** Ne = effective population size; ROH = runs of homozygosity; IBD = identity by descent;
IICR = inverse instantaneous coalescence rate (the quantity PSMC actually estimates); SFS = site frequency
spectrum; HMM = hidden Markov model; tMRCA = time to the most recent common ancestor; FNR = false-negative rate
(of heterozygote calls). Added 2026-12-04: SNP = single-nucleotide polymorphism; TE = transposable element;
BGS = background selection (loss of linked variation through selection against harmful mutations); DFE =
distribution of fitness effects; B-map = map of the strength of background selection along the genome; eSMC = a
sequentially Markovian coalescent method (the survey does not expand the name); SLiM and msprime = simulation
programs; ONT = Oxford Nanopore Technologies long reads; HiFi = PacBio high-fidelity long reads.

**How the entries were checked.** Every source was opened. Every quote below was matched, word for word, against
full text fetched on 2026-11-22 (PubMed Central XML or HTML, the journal supplement for Freedman et al. 2014,
the bioRxiv full text for Hilgers et al. 2025). Entries marked *abstract only* quote the abstract and nothing else.
Figures and supplementary figures were mostly not viewed; where an entry relies on a figure, the text that
describes it is quoted instead.

**Counts (50 entries after the 2026-12-04 extension; 42 on 2026-11-22).** (1) ROH / inbreeding masking: 6 · (2) data
quality, reference, assembly: 12 · (3) structure and gene flow: 7 · (4) time intervals and false peaks: 6 · (5) method
benchmarks: 8 · (6) mutation-rate and generation-time scaling: 4 · (7) selection, recombination, phasing: 7. Several
studies appear in more than one category, once per test. The 2026-12-04 extension (from the survey
`LIT_psmc_stability.md`) adds 8 entries and extends 2 existing ones (Mazet et al. 2016, Prasad et al.) with a second DOI.

---

## 1. Runs of homozygosity, inbreeding and identity-by-descent masking

### Gray wolves and dogs: ROH removal in the Chinese wolf
- **Source:** Freedman AH, Gronau I, Schweizer RM, Ortega-Del Vecchyo D, Han E, Silva PM, ... Novembre J (2014). Genome sequencing highlights the dynamic early history of dogs. *PLoS Genetics* 10:e1004016. [doi:10.1371/journal.pgen.1004016](https://doi.org/10.1371/journal.pgen.1004016)
- **Data:** six canid genomes (three gray wolves *Canis lupus*, Basenji and Dingo dogs *Canis familiaris*, golden jackal *Canis aureus*); pairwise sequentially Markovian coalescent (PSMC).
- **Tested:** Whether long runs of homozygosity (ROH), seen mainly in the Chinese wolf and called with PLINK, bias the PSMC effective population size (Ne) trajectories; PSMC was rerun with 43 ROH regions excluded.
- **Found:** The trajectories with and without the ROH regions were the same; the authors conclude the Chinese wolf's inbreeding is too weak to bias ancestral inference.
  > "Second, we tested the sensitivity of the methods to long runs of homozygosity (RoH), as the Chinese wolf sample evidenced several runs (see Text S5.6). ... As can be seen in Figure S8.2.2, the estimated trajectories are not affected by the removal of the RoH regions. This implies that the degree of inbreeding in the Chinese wolf is not large enough to bias the inference of ancestral demographic events estimated by the PSMC method." — Text S8, section S8.2.2 "Validation"
  > "Ne trajectories of 6 canid lineages reconstructed using the PSMC method of Li and Durbin [3], using all the genomic information that passed our quality filters (dashed lines) and excluding 43 regions with runs of homozygosity (solid lines)." — Text S8, legend of Figure S8.2.2
- **Access:** full text (PMC3894170) plus supplementary Text S8 (journal file pgen.1004016.s027.pdf)

### 38 bird species: ROH masked in threatened and domestic species
- **Source:** Nadachowska-Brzyska K, Li C, Smeds L, Zhang G, Ellegren H (2015). Temporal dynamics of avian populations during Pleistocene revealed by whole-genome sequences. *Current Biology* 25:1375-1380. [doi:10.1016/j.cub.2015.03.047](https://doi.org/10.1016/j.cub.2015.03.047)
- **Data:** one genome each of 38 bird species, including species on the International Union for Conservation of Nature (IUCN) Red List (e.g. crested ibis *Nipponia nippon*) and two domestic species (Pekin duck, domestic pigeon); PSMC.
- **Tested:** Whether recent bottlenecks and inbreeding change ancestral PSMC curves, by masking long ROH as missing data and rerunning PSMC.
- **Found:** Removing the ROH regions did not change the PSMC trajectories, in threatened or domestic species.
  > "Recent and drastic bottlenecks, and associated severe inbreeding, can lower PSMC-based N e estimates in recent times and erase information about ancient N e dynamics. To test whether recent population size changes in endangered species affected inference of ancestral N e dynamics, we identified and masked as missing data long runs of homozygosity (RoH). The estimated N e trajectories were not affected by the removal of the RoH regions ( Figure S2 ), indicating that sufficiently divergent segments were present in the analyzed genomes and that inference about N e dynamics over time was still possible." — Results and Discussion, "Population Trends of Threatened Species"; Figure S2
  > "As in the case of IUCN Red List species, estimated N e trajectories were not affected by the removal of the RoH regions in these species ( Figure S2 )." — same section (domestic species)
- **Access:** full text (PMC4446789); supplementary Figure S2 not opened

### Collared flycatcher: IBD/ROH filtering at 5, 10 and 20 kb
- **Source:** Nadachowska-Brzyska K, Burri R, Smeds L, Ellegren H (2016). PSMC analysis of effective population sizes in molecular ecology and its application to black-and-white *Ficedula* flycatchers. *Molecular Ecology* 25:1058-1072. [doi:10.1111/mec.13540](https://doi.org/10.1111/mec.13540)
- **Data:** nearly 200 resequenced genomes of four *Ficedula* species; the test used collared flycatchers (*Ficedula albicollis*) of the recently founded Baltic Sea island population; PSMC.
- **Tested:** Whether founder inbreeding affects PSMC, by filtering identity-by-descent (IBD) regions (runs of consecutive homozygous SNPs) longer than 10 kb, and also 5 kb and 20 kb.
- **Found:** Filtering had essentially no effect at any of the three thresholds.
  > "To exclude that inbreeding in connection with founding of these island populations affected PSMC estimates, we filtered identity‐by‐descent (IBD) regions larger than 10 kb, that is regions with runs of homozygosity (runs of consecutive homozygous SNPs) in individual birds. However, this had essentially no effect on the PSMC curves (Fig. S12, Supporting information; thresholds of 5 kb and 20 kb had similarly no effect)." — Results (PSMC of collared flycatcher populations); Fig. S12
- **Access:** full text (PMC4793928); Fig. S12 not opened

### Puma: PSMC on ROH-free regions only
- **Source:** Saremi NF, Supple MA, Byrne A, Cahill JA, Coutinho LL, Dalén L, ... Shapiro B (2019). Puma genomes from North and South America provide insights into the genomic consequences of inbreeding. *Nature Communications* 10:4769. [doi:10.1038/s41467-019-12741-1](https://doi.org/10.1038/s41467-019-12741-1)
- **Data:** ten puma (*Puma concolor*) genomes, including inbred North American individuals (e.g. Florida panther) with long ROH; PSMC.
- **Tested:** Whether PSMC run only on outbred regions (regions without ROH) differs from PSMC on the full genome.
- **Found:** No considerable difference from the full-genome results.
  > "We also ran the PSMC tool on outbred regions of the genome, identified by being void of ROH, and saw no considerable difference from the full genome results (Supplementary Methods and Supplementary Fig. 6)." — Methods (PSMC paragraph); Supplementary Fig. 6
- **Access:** full text (PMC6800433); Supplementary Methods and Supplementary Fig. 6 not opened

### Long-tailed duck and velvet scoter: ROH-masked PSMC in the most inbred individuals
- **Source:** Cádiz MI, Tengstedt ANB, Sørensen IH, Pedersen ES, Fox AD, Hansen MM (2024). Demographic history and inbreeding in two declining sea duck species inferred from whole-genome sequence data. *Evolutionary Applications* 17:e70008. [doi:10.1111/eva.70008](https://doi.org/10.1111/eva.70008)
- **Data:** long-tailed duck (*Clangula hyemalis*) and velvet scoter (*Melanitta fusca*), 15 resequenced individuals each, fragmented draft assemblies; inbreeding coefficient from ROH (F_ROH) 0-0.063; PSMC (MSMC2 and Stairway Plot 2 also run, but the masking test was PSMC only).
- **Tested:** PSMC rerun with ROH masked for the three individuals per species with the highest F_ROH.
- **Found:** Masked and unmasked results were virtually indistinguishable (note: no ROH longer than 4 Mb in either species, so inbreeding was mild).
  > "Long ROH could potentially bias PSMC‐like analyses. We did not observe ROH longer than 4 Mb in either species (see below), but nevertheless redid PSMC analyses with masked ROH for the three individuals in each species showing the highest F ROH. As shown in Figure S3, the results with and without masking of ROH were virtually indistinguishable." — Results; Figure S3
- **Access:** full text (PMC11386304); Figure S3 not opened

### Atlantic cod: SMC++ recent "crash" with default settings versus ROH treated as missing
- **Source:** Árnason E, Koskela J, Halldórsdóttir K, Eldon B (2023). Sweepstakes reproductive success via pervasive and recurrent selective sweeps. *eLife* 12:e80781. [doi:10.7554/eLife.80781](https://doi.org/10.7554/eLife.80781)
- **Data:** Atlantic cod (*Gadus morhua*) whole genomes, South/south-east Iceland population; SMC++ run with default values and with `--missing-cutoff 10` (ROH treated as missing data); Stairway Plot also run.
- **Tested:** SMC++ population size history with default settings versus with runs of homozygosity treated as missing.
- **Found:** With default settings SMC++ showed, in some cases, an apparent recent population crash that was chromosome-specific; the authors attribute it to ROH on some chromosomes (for example centromeric regions), not to demography. The paper does not state in words how the `--missing-cutoff` run differed; the comparison is shown only in the figure panels (c) and (d).
  > "To treat runs of homozygosity, which may represent centromeric regions, as missing, we set the flag --missing-cutoff 10 in smc++ runs." — Methods/Appendix (smc++)
  > "In some cases, an apparent population crash in recent times (Appendix 6—figure 11c), which is chromosome specific, is an exception to this. Demography produces genome-wide effects and, thus, this is likely a peculiarity of runs of homozygosity of some chromosomes (such as centromeric regions, for example) and does not reflect historical size changes of the population." — Appendix 6
  > "smc++ run with default values (c) and treating runs of homozygosity as missing with the --missing-cutoff 10 flag (smcpp-noc-sharp) (d)." — Appendix 6—figure 11 legend
- **Access:** full text (PMC9940914); figure panels not viewed

---

## 2. Missing data, coverage, filtering, genotype caller, reference and assembly

### Collared and pied flycatchers: coverage, per-site depth filter, missing data
- **Source:** Nadachowska-Brzyska K, Burri R, Smeds L, Ellegren H (2016). PSMC analysis of effective population sizes in molecular ecology and its application to black-and-white *Ficedula* flycatchers. *Molecular Ecology* 25:1058-1072. [doi:10.1111/mec.13540](https://doi.org/10.1111/mec.13540)
- **Data:** Resequenced genomes of collared flycatcher (*Ficedula albicollis*) and pied flycatcher (*F. hypoleuca*) individuals with mean genome-wide coverage 7x-29x (one Baltic collared flycatcher population, n = 19, used for the filter test); PSMC (Pairwise Sequentially Markovian Coalescent) on samtools consensus sequences.
- **Tested:** How the per-site read-depth filter (none, one-third of mean, at least 6, at least 10), mean genome-wide coverage and the percentage of missing data change the PSMC curve.
- **Found:** Stricter per-site filters raised Ne estimates (about 30% on average) and shifted the curve toward recent times; at mean coverage of 10x or less, weak filters gave nearly flat curves. Maximum Ne correlated positively with coverage and negatively with missing data; curves converged only at mean coverage of 18x or more and under 25% missing data.
  > "Overall, the shape of the Ne curve was not strongly affected by varying the filtering criteria for individuals with high (≥20X) mean genome coverage. However, Ne estimates increased with increased filter level, with estimates on average ≈30% higher at a filter of ≥10 than when no filter was used" — Results and Discussion
  > "A filter of one-third of the mean coverage or less in individuals with a mean genome coverage ≤10X produced nearly flat lines without signals of population-size changes, while expansions and contractions were visible with a stringent filter of 10 (Fig. 2B)." — Results and Discussion
  > "Individual Ne curves did not converge until a mean genome coverage of ≥18X." — Results and Discussion
  > "For individuals where the amount of missing data was less than 25%, Ne curves were essentially identical (Fig. 3)." — Results and Discussion
- **Access:** full text (PMC4793928)

### Human genomes (PSMC original paper): simulated SNP errors, missing heterozygotes, low coverage
- **Source:** Li H, Durbin R (2011). Inference of human population history from individual whole-genome sequences. *Nature* 475:493-496. [doi:10.1038/nature10231](https://doi.org/10.1038/nature10231)
- **Data:** Coalescent simulations (ms) with added ascertainment errors, variable mutation rate and hotspots; six human diploid genomes of 9x-40x coverage (Table 1); PSMC.
- **Tested:** Whether a uniform rate of SNP ascertainment errors changes the PSMC result, and how missing heterozygotes (from low coverage) are handled.
- **Found:** In the main text, uniform ascertainment errors did not change the qualitative result. The low-coverage genome (9x) had underestimated heterozygosity, which the authors correct by adjusting the mutation rate in scaling; in Fig. 3a fractions of heterozygotes (5%, 10%, 29%) are assumed missing in three genomes. The supplementary tests (Supplementary Text, Fig. S2) were not opened; only the main text was read.
  > "A uniform rate of SNP ascertainment errors does not change our qualitative results, either (Figure S2)." — Results
  > "The relatively lower coverage for EUR1.A leads to higher sampling bias at heterozygotes, which leads to underestimated heterozygosity but can be corrected by adjusting the neutral mutation rate in scaling (Supplementary Section S1.2)." — Table 1 legend
  > "5%, 10% and 29% of heterozygotes are assumed to be missing in CHN.A, KOR.A and EUR1.A, respectively." — Figure 3 legend
  > "...our method may also be subject to artifacts in this region due to regions of balancing selection or clustered false heterozygotes related to segmental duplications (Figure S3)." — Results
- **Access:** full text main text (PMC3154645); supplement not read

### Tasmanian devil: assembly quality and genotype caller (PSMC, MSMC, SMC++)
- **Source:** Patton AH, Margres MJ, Stahlke AR, et al. (2019). Contemporary demographic reconstruction methods are robust to genome assembly quality: a case study in Tasmanian devils. *Molecular Biology and Evolution* 36:2906-2921. [doi:10.1093/molbev/msz191](https://doi.org/10.1093/molbev/msz191)
- **Data:** 12 resequenced Tasmanian devils (*Sarcophilus harrisii*) mapped to the 2012 (fragmented) and the new 2019 reference assembly; PSMC, MSMC (Multiple Sequentially Markovian Coalescent), SMC++ and Stairway Plot; plus simulated genomes (MaCS, 12 genomes of six 2.88 Mb chromosomes) fragmented into 96 to 9,996 pieces; one sample genotyped with both samtools and GATK.
- **Tested:** Whether estimates change with assembly contiguity (empirical and simulated) and whether the genotype caller matters.
- **Found:** Estimates from the two assemblies agreed at intermediate times but diverged strongly toward the present (about 10-fold for PSMC, about 30-fold for MSMC). In simulations all SMC methods were broadly robust, but PSMC and MSMC were upwardly biased in recent times from about 5,000 fragments; MSMC also gave spurious ancient fluctuations; SMC++ showed the least systematic relation to fragmentation. GATK versus samtools genotyping gave qualitatively similar PSMC curves.
  > "PSMC results were similar among those obtained using resequenced samples aligned to each assembly from the most ancient estimates until ∼500 ybp (166 gbp), at which point estimates diverged dramatically (10-fold difference: fig. 2B and supplementary fig. S3, Supplementary Material online). MSMC follows a similar pattern, although the most recent (<∼500 ya, 166 gbp) estimates were also greatly divergent among assemblies (30-fold differences" — Results
  > "Population size inferences by PSMC toward the present (∼333–166 generations ago) become upwardly biased as the degree of fragmentation increases (figs. 3A and 4). The upward bias of recent estimates is most notable beginning at ∼5,000 fragments and becomes worse at ∼10,000 fragments." — Results
  > "SMC++ exhibits the least systematic relationship between degree of fragmentation and proportional error (figs. 3C and 4)." — Results
  > "Results were qualitatively similar and thus not discussed further." — Materials and Methods (GATK versus samtools test for PSMC)
- **Access:** full text (PMC6878949)

### Simulated genomes cut into short scaffolds (PSMC versus MSMC)
- **Source:** Gower G, Tuke J, Rohrlach A, Soubrier J, Llamas B, Bean N, Cooper A (2018). Population size history from short genomic scaffolds: how short is too short? bioRxiv (preprint). [doi:10.1101/382036](https://doi.org/10.1101/382036)
- **Data:** Simulated diploid genomes (constant size, bottleneck, recovery) cut into scaffolds of 100 Mb down to 10 kb, plus one human chromosome; psmc (PSMC) and msmc (PSMC').
- **Tested:** Minimum scaffold length at which PSMC and PSMC' stay accurate.
- **Found:** psmc was accurate down to 100 kb scaffolds, msmc only to 1 Mb; the authors trace this to msmc discarding homozygous tracts at scaffold ends.
  > "Simulations with scaffolds from 100 Mb to 10 kb revealed that psmc maintains high accuracy down to lengths of 100 kb, while msmc is accurate down to 1 Mb. The discrepancy is not due to differing models, but stems from an implementation detail of msmc—homozygous tracts at the ends of scaffolds are discarded, making msmc unreliable for low contiguity genomes." — Abstract
- **Access:** abstract only (preprint; bioRxiv full text not retrievable here)

### Beluga and rowi kiwi: mapping to references of increasing phylogenetic distance
- **Source:** Prasad A, Lorenzen ED, Westbury MV (2021). Evaluating the role of reference-genome phylogenetic distance on evolutionary inference. bioRxiv (preprint). [doi:10.1101/2021.03.03.433733](https://doi.org/10.1101/2021.03.03.433733)
- **Data:** Short-read data of beluga (*Delphinapterus leucas*) and rowi kiwi (*Apteryx rowi*) mapped to assemblies from conspecific to more than 7% genome-wide divergence, plus cross-species scaffolded assemblies; PSMC.
- **Tested:** Whether the divergence of the reference genome changes PSMC trajectories and heterozygosity.
- **Found:** PSMC was affected, but only noticeably when the reference was more than 3% divergent; heterozygosity estimates deviated progressively and runs of homozygosity were lost with any non-conspecific reference.
  > "We show that while reference genome phylogenetic distance has an impact on demographic analyses, it is not pronounced until using a reference genome with >3% divergence from the target species." — Abstract
  > "As for genetic diversity estimates, we find that increased phylogenetic distance has a pronounced impact; heterozygosity estimates deviate incrementally as phylogenetic distance increases. Moreover, runs of homozygosity are removed when mapping to any non-conspecific assembly." — Abstract
- **Access:** abstract only (preprint; the published-journal version was not opened)
- **Added 2026-12-04:** Journal version: Prasad A, Lorenzen ED, Westbury MV (2022), *Molecular Ecology Resources*, [doi:10.1111/1755-0998.13457](https://doi.org/10.1111/1755-0998.13457) (DOI checked against Crossref by the 2026-12-04 survey; the survey read the bioRxiv preprint full text, not the journal version). Extra detail from the preprint text: 12 cetacean and 8 paleognath references of increasing distance were used, plus cross-species scaffolded assemblies as references. For the rowi kiwi, PSMC was strongly different with distant references; scaffolding against another species rescued the kiwi result but not the beluga one (fragmented assembly).
  > "the PSMC results of the rowi kiwi were vastly different when mapping to phylogenetic distant references" — Results, Rowi kiwi (preprint)
  > "This suggests that contiguity may not influence the pattern as much as the scale, and may still be useful for investigating relative changes in Ne rather than absolute values of Ne itself" — Discussion (preprint)

### Divergence-time (hPSMC) inference with low-coverage, unphased genomes
- **Source:** Cahill JA, Soares AER, Green RE, Shapiro B (2016). Inferring species divergence times using pairwise sequential Markovian coalescent modelling and low-coverage genomic data. *Philosophical Transactions of the Royal Society B* 371:20150138. [doi:10.1098/rstb.2015.0138](https://doi.org/10.1098/rstb.2015.0138)
- **Data:** Simulations with known histories, great apes and bears (*Ursus*); PSMC on artificial hybrid genomes (hPSMC).
- **Tested:** Whether the end of gene flow can still be detected without high coverage or phased data.
- **Found:** The abstract reports that it can; no coverage thresholds are given in the abstract.
  > "We show that, even without high coverage or phased input data, PSMC can detect the end of significant gene flow between populations by comparing the PSMC output from artificial hybrids to the output of simulations with known demographic histories." — Abstract
- **Access:** abstract only (PMC returned no full text)

### MSMC: unphased sites must not leave artificial homozygous blocks
- **Source:** Schiffels S, Durbin R (2014). Inferring human population size and separation history from multiple genome sequences. *Nature Genetics* 46:919-925. [doi:10.1038/ng.3015](https://doi.org/10.1038/ng.3015)
- **Data:** Simulated data and 34 human genomes (Complete Genomics); MSMC and PSMC' (two-haplotype MSMC).
- **Tested:** Effect of unphased sites, switch errors and missing-data marking on population-size and cross-coalescence estimates.
- **Found:** Population-size estimates from unphased data stay fairly accurate (biased at both ends of the time range); cross-coalescence estimates need phased data. Blocks of homozygous calls ending at an unphased heterozygous site were set to missing to avoid false long identical-by-descent tracts.
  > "As shown in Supplementary Figure 5, population size estimates based on unphased data are still relatively accurate, although with biases at the two ends of the analyzed time range. Relative cross coalescence rate estimation based on partially or fully unphased data is less accurate and more biased in the distant past." — Results, Testing the performance of MSMC with simulated data
  > "In order to remove unphased sites in an unbiased way, we also removed all blocks of homozygous calls which end in an unphased heterozygous site, marking them as missing data. This is necessary because otherwise the removal of unphased sites would generate long segments of homozygous calls which are interpreted as long IBD segments of very recent tMRCA." — Online Methods, Phasing
- **Access:** full text (PMC4116295); supplementary figures not opened

### Human, gray wolf and cattle: downsampling and false-negative-rate correction
- **Source:** Iglesias-Santos F, Nieto A, Casillas S, Barbadilla A, Sarabia C (2026). PSMC-FAC: automated optimization of false-negative rate corrections for low-coverage PSMC-based demographic inference. *Biology* 15:631. [doi:10.3390/biology15080631](https://doi.org/10.3390/biology15080631)
- **Data:** High-coverage (20x) genomes of humans (*Homo sapiens*), European gray wolves (*Canis lupus*) and cattle (*Bos taurus*) downsampled to 5x-15x; PSMC with false-negative-rate (FNR) correction.
- **Tested:** How much of the low-coverage PSMC distortion can be repaired by an FNR correction chosen against the high-coverage curve.
- **Found:** Corrections worked well at 8x-15x and failed to fully compensate at 5x; the optimal FNR depended on coverage in a regular way within a population but was not transferable between populations. The authors also state that the method reproduces artefacts of the reference curve. (A recent paper; not yet independently replicated.)
  > "At low coverage (e.g., 5×), error rates remain substantial and FNR correction cannot fully compensate for stochastic loss of information. In contrast, between approximately 8× and 15× coverage, corrected trajectories converge closely toward high-coverage references" — Discussion
  > "PSMC-FAC optimizes trajectory similarity rather than recovering true demography." — Discussion
- **Access:** full text (PMC13113865)

### Repeat masking by class: *Populus trichocarpa* and human
- **Source:** Patil AB, Vijay N (2021). Repetitive genomic regions and the inference of demographic history. *Heredity* 127:151-166. [doi:10.1038/s41437-021-00443-8](https://doi.org/10.1038/s41437-021-00443-8)
- **Data:** *Populus trichocarpa* (poplar) and human genomes; PSMC, MSMC, SMC++ and Stairway Plot.
- **Tested:** Whether masking repeats with RepeatMasker (all repeats, and each repeat class separately) changes the inferred Ne history.
- **Found:** Masked poplar data gave lower Ne in the distant past and higher Ne in recent times; masked human data gave lower Ne at all times. The effect depended on repeat class (LTR-Gypsy and Copia polymorphisms are reliable). There was a weak negative correlation between the repeat abundance of a time interval and its Ne. The survey records only masked versus unmasked comparisons, not random masks of equal size.
  > "masking of repeat regions leads to lower estimates of effective population size (Ne) in the distant past in contrast to an increase in Ne estimates in recent times" — Abstract
- **Access:** abstract only (Europe PMC); the full text was not read

### Simulated false SNPs and missing SNPs (eSMC, MSMC, MSMC2, SMC++)
- **Source:** Sellinger T, Abu Awad D, Tellier A (2021). Limits and convergence properties of the sequentially Markovian coalescent. *Molecular Ecology Resources*. [doi:10.1111/1755-0998.13416](https://doi.org/10.1111/1755-0998.13416) (preprint: [doi:10.1101/2020.07.23.217091](https://doi.org/10.1101/2020.07.23.217091))
- **Data:** simulations; the methods compared were eSMC, MSMC, MSMC2 and SMC++.
- **Tested:** Adding 10% spurious SNPs (as with no quality filtering) versus removing SNPs at random.
- **Found:** More than 10% spurious SNPs gave a strong over-estimate of population size in recent time; randomly missing SNPs had no effect in the far past and only a mild effect in recent time.
  > "having more than 10% of spurious SNPs (e.g. no quality filtering) can lead to a strong over-estimation of population size in recent time but that missing SNPs have no effects on inferences in the far past and only mild effects on inferences of recent time" — Results
- **Access:** full text of the bioRxiv v2 preprint (10.1101/2020.07.23.217091); the journal version was not read, so check the wording against it before quoting

### Simulated removal of transposable-element sequence (eSMC)
- **Source:** Sellinger T, Abu Awad D, Tellier A (2021), as in the previous entry. [doi:10.1111/1755-0998.13416](https://doi.org/10.1111/1755-0998.13416) (preprint: [doi:10.1101/2020.07.23.217091](https://doi.org/10.1101/2020.07.23.217091))
- **Data:** simulations with transposable-element (TE) insertions; the quoted result is for eSMC.
- **Tested:** TE insertions left unmasked versus unmapped or removed from the data.
- **Found:** Removing TE-affected sequence caused no bias in the inferred demography, but the mutation-rate parameter theta was over-estimated, more so the more sequence was removed.
  > "If TEs are unmapped/removed from the data set, there does not appear to be any bias in the estimated demographic history when using eSMC" — Results
- **Access:** full text of the bioRxiv v2 preprint; the journal version was not read

### Woolly mammoth: false heterozygous calls and strand support of SNPs
- **Source:** Rogers RL, Slatkin M (2017). Excess of genomic defects in a woolly mammoth on Wrangel island. *PLoS Genetics* 13:e1006601. [doi:10.1371/journal.pgen.1006601](https://doi.org/10.1371/journal.pgen.1006601)
- **Data:** woolly mammoth genomes; PSMC, heterozygosity, and the strand support (read direction) of SNPs.
- **Tested:** Not a designed test of PSMC; the authors checked whether SNP calls have symmetrical read support on the two strands, as a check on low-quality genomes.
- **Found:** Two low-quality genomes had 30-38 heterozygous sites per 10 kb, against 11-14 in clean ones, and also abnormal PSMC results and many SNPs with asymmetrical read support.
  > "These sequences display abnormal PSMC results (Figure S4), high heterozygosity (Figure S5), and many SNPs with asymmetrical read support (Figure S6)" — Results
- **Access:** arXiv preprint text (arXiv:1606.06336), searched for the PSMC passages only; the journal version was not read

---

## 3. Population structure, the IICR and gene flow

### Mazet et al.: IICR and PSMC under an n-island model
- **Source:** Mazet O, Rodríguez W, Grusea S, Boitard S, Chikhi L (2016). On the importance of being structured: instantaneous coalescence rates and human evolution - lessons for ancestral population size inference? *Heredity* 116:362-371. [doi:10.1038/hdy.2015.104](https://doi.org/10.1038/hdy.2015.104)
- **Data:** Simulation: two haploid genomes sampled from a symmetric n-island model (n = 10, M = 1) and from models with changing migration; analyzed with the pairwise sequentially Markovian coalescent (PSMC) and with the inverse instantaneous coalescence rate (IICR) computed from simulated coalescence times; then the human PSMC curve of Li and Durbin (2011) was re-interpreted.
- **Tested:** Whether PSMC output, read as population size, reflects real size history when the population is structured but its total size is constant.
- **Found:** PSMC reproduces the IICR closely, and the IICR shows spurious declines or increases that depend on whether the two genomes are sampled in the same deme or in different demes; with no structure PSMC recovered the IICR well.
  > "This suggests that the PSMC does not infer a population size change but the IICR and estimates it rather well. Finally, the IICR and the PSMC identify a (spurious) population decrease or increase depending on the sampling scheme, even though the total number of haploid genomes was constant" — Results (Figure 4 text)
  > "We found that the PSMC performed impressively well and generally reconstructed the IICR with great precision" — Discussion (unstructured case)
  > "We formalize a parameter, the inverse instantaneous coalescence rate, and show that it is equivalent to a population size only in panmictic models, and is mostly misleading for structured models." — Abstract
- **Access:** full text (PMC4806692)
- **Added 2026-12-04:** The same study exists as a preprint, [doi:10.1101/031062](https://doi.org/10.1101/031062) (DOI checked against Crossref by the 2026-12-04 survey; preprint title there: "On the importance of being structured: instantaneous coalescence rates and a re-evaluation of human evolution"; also arXiv:1511.02778). The survey read the preprint text and quotes the same spurious-decline/increase result.

### Rodríguez et al.: structured coalescent reproduces human and Neanderthal PSMC curves
- **Source:** Rodríguez W, Mazet O, Grusea S, Arredondo A, Corujo-Dutra JM, Boitard S, Chikhi L (2018). The IICR and the non-stationary structured coalescent: towards demographic inference with arbitrary changes in population structure. *Heredity* 121:663-678. [doi:10.1038/s41437-018-0148-0](https://doi.org/10.1038/s41437-018-0148-0)
- **Data:** Simulation under a non-stationary n-island model with changing connectivity (constant deme sizes), PSMC run on simulated sequences and compared with PSMC from real human and Neanderthal genomes.
- **Tested:** Whether changes in connectivity alone can generate PSMC plots like those from real human and Neanderthal genomes.
- **Found:** Yes: a scenario with constant deme sizes and changing connectivity gave PSMC plots similar to the real ones. The authors state it was built to explain the PSMC plots, not other statistics.
  > "Note that under this scenario, deme sizes remain constant and the PSMC patterns can be explained only by changes in connectivity" — Results (human and Neanderthal example)
  > "The proposed scenario was constructed to explain the PSMC plots observed in humans and Neanderthals, and not to explain other statistics computed from genomic data" — Results (same example)
- **Access:** full text (PMC6221895; author list and DOI from Europe PMC record, PMC page text read)

### Chikhi et al.: IICR under stepping-stone, island and split models; PSMC interpretation
- **Source:** Chikhi L, Rodríguez W, Grusea S, Santos P, Boitard S, Mazet O (2018). The IICR (inverse instantaneous coalescence rate) as a summary of genomic diversity: insights into demographic inference and model choice. *Heredity* 120:13-24. [doi:10.1038/s41437-017-0005-6](https://doi.org/10.1038/s41437-017-0005-6)
- **Data:** Theory and simulation: IICR computed for 1D and 2D stepping-stone, split, island and continent-island models; PSMC plots from simulated genomes compared with the IICR.
- **Tested:** How sampling scheme and structure change the IICR (the quantity PSMC estimates) and whether PSMC plots from several individuals can reveal structure.
- **Found:** Structured models give IICR trajectories that suggest size changes depending on the sampling strategy. The authors advise care with PSMC/MSMC in structured populations and suggest that different PSMC plots from different individuals hint at structure.
  > "Altogether these results are potentially important given that the widely used PSMC (pairwise sequentially Markovian coalescent) method of Li and Durbin (2011) estimates the IICR of the sample, not necessarily the history of the populations." — Abstract
  > "If different individuals exhibit different PSMC plots this would thus suggest that some level of population structure is present and may require caution" — Discussion
- **Access:** full text (PMC5837117)

### Li and Durbin: ancient structure as an alternative to the human size peak
- **Source:** Li H, Durbin R (2011). Inference of human population history from individual whole-genome sequences. *Nature* 475:493-496. [doi:10.1038/nature10231](https://doi.org/10.1038/nature10231)
- **Data:** Original PSMC paper; human genomes, simulations (supplement not opened).
- **Tested:** Not a dedicated test; the main text states that structure and admixture could produce the elevated inferred size.
  > "An alternative to an increase in actual population size during this time would be that there was population structure involving separation and admixture" — Results (main text; the supplementary Figure S5 it cites was not opened)
- **Found:** The PSMC authors themselves flag that an inferred increase may reflect structure, not a real size increase.
- **Access:** full text, main text only (PMC3154645)

### Beichman et al.: PSMC/MSMC versus site frequency spectrum, with migration and archaic admixture simulated
- **Source:** Beichman AC, Phung TN, Lohmueller KE (2017). Comparison of single genome and allele frequency data reveals discordant demographic histories. *G3* 7:3605-3620. [doi:10.1534/g3.117.300259](https://doi.org/10.1534/g3.117.300259)
- **Data:** Published demographic models for Yoruba, European-descent and Han Chinese human populations (humans, *Homo sapiens*); MSMC and PSMC-type inference on real data and on coalescent simulations, including migration and Neanderthal admixture.
- **Tested:** Whether models inferred by whole-genome SMC methods predict the observed heterozygosity distribution and site frequency spectrum, and whether gene flow distorts MSMC trajectories.
- **Found:** Several SMC-inferred histories did not predict the observed spectrum. Simulated migration between populations and a small amount of Neanderthal admixture did not distort MSMC trajectories much, so MSMC looked robust to small gene flow in these simulations.
  > "Migration between populations did not appear to cause deviations in MSMC trajectories from the underlying model ( Figure 7 ), nor did a small degree of Neanderthal admixture (Figure S9 in File S1 ), indicating that MSMC is robust to small amounts of gene flow" — Discussion
  > "We find that several of the demographic histories inferred by the whole genome-based methods do not predict the genome-wide distribution of heterozygosity, nor do they predict the empirical SFS." — Abstract
- **Access:** full text (PMC5677151)

### Cousins et al.: PSMC finds a false peak under a split-and-rejoin model (cobraa)
- **Source:** Cousins T, Scally A, Durbin R (2025). A structured coalescent model reveals deep ancestral structure shared by all modern humans. *Nat Genet* 57:856-864. [doi:10.1038/s41588-025-02117-1](https://doi.org/10.1038/s41588-025-02117-1)
- **Data:** Simulations of two ancestral populations that split and later rejoin (constant sizes, 3 Gb of sequence, mutation rate 1.25e-8, recombination rate 1e-8); PSMC (unstructured) versus the new structured hidden Markov model cobraa; then human and other species data.
- **Tested:** Whether PSMC mistakes a structured history for a size change, and whether a structured model can be told apart from a panmictic one with the same coalescence rate profile.
- **Found:** On the structured simulation PSMC inferred a size peak where the true size was flat. The authors also say the PSMC transition matrix carries information that distinguishes structure from panmixia even when coalescence rate profiles match.
  > "PSMC detects a false peak instead of a flat population size, whereas cobraa infers changes in population A that more closely reflect the simulated values." — Results (text on Fig. 3, simulated structured model)
  > "In light of the repeated evidence for ancestral population structure and admixture summarized above, PSMC's assumption of an unstructured evolutionary history is questionable" — Results
- **Access:** full text (PMC11985351)

### Hawks: gene flow from a divergent population makes waves in inferred Ne
- **Source:** Hawks J (2017). Introgression makes waves in inferred histories of effective population size. *Human Biology*. [doi:10.1353/hub.2017.0011](https://doi.org/10.1353/hub.2017.0011) (arXiv:1703.09564)
- **Data:** simulations (the survey, which read only the abstract, does not name the inference method).
- **Tested:** Inferred histories of effective population size when there was gene flow (introgression) from a divergent population.
- **Found:** Introgression produced waves of larger inferred Ne.
  > "inference of past population size depends upon the pattern of gene flow and introgression among past populations" — Abstract
- **Access:** abstract only (arXiv)

---

## 4. Time intervals, overfitting, false peaks and bootstrapping

### PSMC false peaks from the default first time window
- **Source:** Hilgers L, Liu S, Jensen A, Brown T, Cousins T, Schweiger R, Guschanski K, Hiller M (2025). Avoidable false PSMC population size peaks occur across numerous studies. *Current Biology* 35(4):927-930.e3. [doi:10.1016/j.cub.2024.09.028](https://doi.org/10.1016/j.cub.2024.09.028) (preprint: [doi:10.1101/2024.06.17.599025](https://doi.org/10.1101/2024.06.17.599025))
- **Data:** published PSMC (Pairwise Sequentially Markovian Coalescent) curves from many studies, new PSMC runs on turtle and primate genomes, and simulated histories (declines, population fragmentation) analyzed with PSMC and beta-PSMC.
- **Tested:** whether the extreme recent peak followed by a collapse seen in many PSMC curves is real, or comes from the default atomic time-interval grouping (-p 4+25*2+4+6) and from population structure.
- **Found:** The default pattern forces the first four atomic intervals into one free parameter, so the model cannot follow a decline in that window and overcompensates in the next one; splitting the first window (e.g. -p 2+2+25*2+4+6) removed the peak, and in simulated declines the peak appeared only with the default pattern. Population fragmentation without any size increase can also produce a peak, and beta-PSMC avoids many but not all of these artifacts.
  > "Most importantly, this default setting fixes the first four atomic time intervals into the first time window." — Main text (third hypothesis)
  > "the artifactual peak was only inferred with the default parameter setting" — Main text (simulations of declining populations)
  > "we recommend testing multiple parameter settings that split the first window." — Main text (conclusion)
  > "Newer methods such as beta-PSMC avoid many but not all of these artifacts." — Main text (conclusion)
- **Access:** full text (bioRxiv preprint v1, https://www.biorxiv.org/content/10.1101/2024.06.17.599025v1.full; journal metadata from Europe PMC). Quotes are from the preprint text; the journal version was not opened.

### Li and Durbin 2011: interval choice, resolution limits, bootstrap
- **Source:** Li H, Durbin R (2011). Inference of human population history from individual whole-genome sequences. *Nature* 475:493-496. [doi:10.1038/nature10231](https://doi.org/10.1038/nature10231)
- **Data:** human diploid genomes; simulated 30 Mbp sequences with a bottleneck, with and without variable mutation rate and recombination hotspots; PSMC.
- **Tested:** how well PSMC recovers a simulated history, where its resolution fails, and how variance is assessed (bootstrap).
- **Found:** Intervals are chosen by the user and grouped by a pattern; the estimate is precise only in a middle window and has large variance in the most recent and most ancient times because few recombination events are left; a sudden size drop is smeared over a long time. Bootstrap resamples 5 Mbp segments. The -p option itself is not named in the text.
  > "The time interval each size parameter spans was manually chosen." — Methods Summary
  > "few recombination events are left in the present sequence" — Results, Figure 2 discussion
  > "the variance of the estimate is small between 20kya–3Mya" — Results, Figure 2 discussion
  > "breaking the consensus sequences into 5Mbp segments" — Online Methods, "Parameter estimate with PSMC"
  > "our method may also be subject to artifacts in this region" — Results, Figure 3 discussion (older than 3 Mya)
- **Access:** full text (PMC3154645, author manuscript)

### Mather, Traves and Ho 2020: overfitting, interval number, peaks, bootstrap
- **Source:** Mather N, Traves SM, Ho SYW (2020). A practical introduction to sequentially Markovian coalescent methods for estimating demographic history from genomic data. *Ecology and Evolution* 10:579-589. [doi:10.1002/ece3.5888](https://doi.org/10.1002/ece3.5888)
- **Data:** review (no new data); discusses PSMC, MSMC, SMC++.
- **Tested:** not a test; summarizes published evidence on interval choice, overfitting and reliability. Included because it states the practitioner rules.
- **Found:** A poor interval choice over- or underfits; overfitting shows most at peaks and cannot be separated from real change; peaks can reflect structure; recent and deep time are unreliable; bootstrap gives the variance.
  > "a poor choice of intervals can lead to over‐ or underfitting of the model" — Section 4.1
  > "model overfit will be most pronounced at the 'peaks' of the plot" — Section 4.1
  > "peaks on the demographic plot might correspond to periods of increased population structure rather than increased population size" — Section 2.1
  > "PSMC does not reliably resolve changes in effective population size that had occurred within the last 20,000 years" — Section 2.1
- **Access:** full text (PMC6972798).

### Flycatcher PSMC: coverage, filters, 34 atomic intervals, 100 bootstraps
- **Source:** Nadachowska-Brzyska K, Burri R, Smeds L, Ellegren H (2016). PSMC analysis of effective population sizes in molecular ecology and its application to black-and-white *Ficedula* flycatchers. *Molecular Ecology* 25:1058-1072. [doi:10.1111/mec.13540](https://doi.org/10.1111/mec.13540)
- **Data:** *Ficedula* flycatcher genomes of varying coverage; PSMC with -p set manually and 100 bootstrap replicates (no new simulations).
- **Tested:** how mean coverage, per-site read-depth filter and missing data change PSMC curves, and how stable recent time is across bootstraps.
- **Found:** Curves did not converge below about 18X mean coverage; the most recent intervals varied much among bootstrap replicates; PSMC cannot resolve recent time relative to the mean coalescence time.
  > "Individual Ne curves did not converge until a mean genome coverage of ≥18X." — Results, "The effect of mean genome coverage and missing data"
  > "there is considerable variation in Ne estimates among bootstrap replicates for the most recent time intervals." — Results
  > "the PSMC cannot accurately resolve demography in times relatively recent compared to the average TMRCA" — Discussion
- **Access:** full text (PMC4793928)

### CHIMP paper: MSMC2 time-segment pattern and overparameterization
- **Source:** Upadhya P, Steinrücken M (2022). Robust inference of population size histories from genomic sequencing data. *PLoS Computational Biology*. [doi:10.1371/journal.pcbi.1010419](https://doi.org/10.1371/journal.pcbi.1010419)
- **Data:** simulated samples (n = 10 and 200 haplotypes; constant-rate maps) under several demographic scenarios incl. a sawtooth; CHIMP (the authors' method) vs MSMC2 v2.1.2 and Relate v1.1.3, all with the same piecewise-constant change points.
- **Tested:** accuracy of the three methods with matched time pieces, and how many free parameters the CHIMP variants infer.
- **Found:** MSMC2 can place change points only through its time-segment pattern, which matched the desired points closely except in the most recent and most ancient times. The authors' own variant with many parameters strongly overestimated size around 10,000 generations ago, which they attribute to inferring many parameters.
  > "specifying change points was achieved by providing a time-segment pattern (as required by the method) that placed the change points as close to the desired ones as possible. This yielded a close match in most cases, with minor inaccuracies in more recent times and very ancient times." — Results, simulation set-up
  > "the population size is strongly overestimated around 10, 000 generation before present. This is likely due to the fact that we infer many demographic parameters" — Results (CHIMP-L)
- **Access:** full text (PMC9518926)

### Beta-PSMC: beta-shaped Ne inside each time interval
- **Source:** Liu X, Ji J, Chen H (2022). Beta-PSMC: uncovering more detailed population history using beta distribution. *BMC Genomics* 23:785. [doi:10.1186/s12864-022-09021-6](https://doi.org/10.1186/s12864-022-09021-6)
- **Data:** simulations and Adelie penguin data; PSMC versus Beta-PSMC.
- **Tested:** Whether letting Ne follow a beta-shaped curve inside each time interval (instead of a constant) improves the history, especially in recent time.
- **Found:** PSMC gave poor estimates for recent history (under 10 thousand years ago); Beta-PSMC improved them.
  > "PSMC provides poor estimates of population sizes for recent history (<10KYA)" — Discussion
- **Access:** full text (Europe PMC)

---

## 5. Simulation benchmarks between methods

### Adrion et al. 2020: stdpopsim comparison of MSMC, SMC++, stairway plot
- **Source:** Adrion JR, Cole CB, Dukler N, Galloway JG, Gladstein AL, Gower G, et al. (2020). A community-maintained standard library of population genetic models. *eLife* 9:e54967. [doi:10.7554/eLife.54967](https://doi.org/10.7554/eLife.54967)
- **Data:** genomes simulated with the stdpopsim library (human out-of-Africa model with archaic admixture, HapMapII recombination map; also *Drosophila melanogaster* and *Arabidopsis thaliana* models); MSMC (n = 2 and 8), SMC++, stairway plot.
- **Tested:** how well three inference tools recover the true population size history N(t) in the same simulations.
- **Found:** All methods broadly recover the history; SMC-based methods produce sinusoidal oscillations even for a constant-size history; sequence-based methods do better in humans at moderate times, stairway plot better in the two non-human models.
  > "the methods generally produce a good estimate of the true effective population sizes of the simulations" — Results, "Single-population demographic models"
  > "however, SMC-based methods tend to infer sinusoidal patterns of population size even though no such change is present." — Results, constant-size model
  > "the sequence-based methods (MSMC and smc++) perform somewhat better overall" — Discussion, "Benchmarking population size inference"
  > "stairway plot outperforms the sequence-based methods on simulations of D. melanogaster or A. thaliana populations" — Discussion
- **Access:** full text (PMC7438115)

### Terhorst, Kamm and Song 2017: SMC++ vs MSMC and dadi
- **Source:** Terhorst J, Kamm JA, Song YS (2017). Robust and scalable inference of population history from hundreds of unphased whole genomes. *Nature Genetics*. [doi:10.1038/ng.3748](https://doi.org/10.1038/ng.3748)
- **Data:** simulated genomes (recent-expansion and sawtooth demographies; varying sample size n; 1% phasing switch error); SMC++, MSMC, ∂a∂i (PSMC only as baseline in a decoding table).
- **Tested:** accuracy and spread of estimates across methods and sample sizes, and the effect of phasing error on MSMC.
- **Found:** SMC++ estimates were more tightly concentrated around the truth; MSMC diverged strongly in the recent past, worse with phasing error; SMC++ smooths abrupt changes. No simulation against stairway plot or diCal2.
  > "SMC++ estimates are much more tightly concentrated around the true demography" — Results, "SMC++ compared to other methods"
  > "With 1% switch error, MSMC has difficulty accurately inferring the demography more recently than 20 kya" — Results, "Effect of phasing error"
  > "SMC++ tends to smooth over abrupt changes in the historical effective population size" — Results, Fig. 2
- **Also tested (added 2026-12-04):** estimation of the recombination rate ρ (population-scaled, per base pair) on
  simulations with ρ from 0.1θ to 10θ (θ = population-scaled mutation rate). Accurate over two orders of magnitude; the
  only bias reported is downward, near ρ = 10θ.
  > "SMC++ is able to estimate the rate of recombination fairly accurately over two orders of magnitude. It is most accurate when the ratio of recombination rate to mutation rate is below one. As ρ approaches 10θ, the estimates of the ratio ρ/θ exhibit some downward bias, which causes the inferred demographies to become too large." — Results, "Estimating the rate of recombination" (checked against the PMC full text, 2026-12-04)
- **Note from the SMC++ source code (v1.15.4, read 2026-12-04; not a published statement):** the `rho` that
  `smc++ estimate` reports when it learns ρ itself (no `-r`) is per bin of `-w` base pairs (default 100), not per base
  pair. `bin_observations` in `smcpp/_estimation_tools.pyx` turns every 100-bp bin into one step of span 1, and the
  transition matrix in `src/transition.cpp` uses `delta * rho` with no factor for the bin size; the bin size enters
  only the emission (`alpha = w`). So a reported ρ of 38θ means about 0.38θ per base pair. GitHub issues #78 and #82
  (https://github.com/popgenmethods/smcpp/issues/78, /issues/82) describe ρ and θ as per base pair and do not mention this.
- **Access:** full text (PMC5470542)

### Beichman, Phung and Lohmueller 2017: MSMC vs SFS-based models
- **Source:** Beichman AC, Phung TN, Lohmueller KE (2017). Comparison of single genome and allele frequency data reveals discordant demographic histories. *G3* 7(11). [doi:10.1534/g3.117.300259](https://doi.org/10.1534/g3.117.300259)
- **Data:** human populations (YRI, CEU, CHB); MSMC with 2 and 8 haplotypes, SMC++, vs site-frequency-spectrum (SFS) models; simulations under SFS-inferred models.
- **Tested:** whether MSMC recovers simulated histories and whether histories inferred by either family reproduce the other's data.
- **Found:** MSMC does well on simulated data but converts sharp bottlenecks into long declines, can show a false growth spurt, and 8-haplotype MSMC overestimates recent growth; the two families do not predict each other's summaries.
  > "However, sharp bottlenecks are inferred as long population declines" — Results, MSMC trajectories for SFS-inferred models
  > "we found evidence of MSMC detecting a false spurt of growth in the YRI population 1350 generations ago" — same section
  > "We find that MSMC 8-haplotype vastly overestimates recent growth in simulated data" — Discussion
  > "Our results argue against a literal interpretation of humps and other jumps in MSMC plots" — Discussion
- **Access:** full text (PMC5677151)

### Patton et al. 2019: PSMC, MSMC, SMC++, stairway plot on fragmented simulated genomes
- **Source:** Patton AH, Margres MJ, Stahlke AR, Hendricks S, Lewallen K, Hamede RK, et al. (2019). Contemporary demographic reconstruction methods are robust to genome assembly quality: a case study in Tasmanian devils. *Molecular Biology and Evolution* 36(12):2906-2921. [doi:10.1093/molbev/msz191](https://doi.org/10.1093/molbev/msz191)
- **Data:** twelve simulated diploid genomes (six 480 Mb chromosomes, MaCS), fragmented into 100 to 10,000 pieces; two Tasmanian devil assemblies (*Sarcophilus harrisii*); PSMC, MSMC, SMC++, stairway plot.
- **Tested:** whether assembly fragmentation changes inferred size histories, and which method is most accurate in which time window.
- **Found:** All methods were robust to fragmentation; PSMC was most accurate in the simulation, MSMC showed spurious large fluctuations, and SFS-only stairway plot was reliable only in recent time.
  > "PSMC exhibits the greatest accuracy and precision of all methods" — Results, "Comparison among Methods"
  > "MSMC exhibits a pathological estimation of ancient (∼33–10 thousand generations ago), extreme population size fluctuations" — Results, simulated data
  > "methods reliant on the SMC are most reliable between ∼300 generations before present (gbp) and 100 kgbp" — Abstract
- **Access:** full text (PMC6878949)

### Boitard et al. 2016: PopSizeABC vs MSMC in simulations
- **Source:** Boitard S, Rodríguez W, Jay F, Mona S, Austerlitz F (2016). Inferring population size history from large samples of genome-wide molecular data: an approximate Bayesian computation approach. *PLoS Genetics* 12(3):e1005877. [doi:10.1371/journal.pgen.1005877](https://doi.org/10.1371/journal.pgen.1005877)
- **Data:** six simulated demographic scenarios, five replicate samples each; MSMC with 2, 4 or 8 haplotypes vs PopSizeABC.
- **Tested:** the time window in which MSMC reconstructs the true history.
- **Found:** MSMC (2 haplotypes) is accurate only within a window of a few hundred to a few thousand generations; outside it the trend can be wrong; 8 haplotypes unstable; phasing error biases recent estimates.
  > "population size histories estimated by MSMC often had a totally different trend than the true history" — Results, "Comparison with MSMC"
  > "population sizes at times more recent than approximately 100 generations BP could not be estimated by any MSMC analysis" — same section
- **Access:** full text (PMC4778914).

### Terhorst 2025: PHLASH vs SMC++, MSMC2, FitCoal
- **Source:** Terhorst J (2025). Accelerated Bayesian inference of population size history from recombining sequence data. *Nature Genetics* 57(10):2570-2577. [doi:10.1038/s41588-025-02323-x](https://doi.org/10.1038/s41588-025-02323-x)
- **Data:** 12 stdpopsim demographic models, n = 1, 10, 100 diploid genomes, three replicates; PHLASH, SMC++, MSMC2, FitCoal.
- **Tested:** error on log-log scale of the estimated size curve against truth.
- **Found:** PHLASH was best in 22 of 36 scenarios versus 5 (SMC++), 5 (MSMC2), 4 (FitCoal); at n = 1 the gap to SMC++/MSMC2 was small and sometimes in their favor; recent history may be inestimable by any method.
  > "PHLASH achieved the highest accuracy in 22 of the 36 scenarios considered (61%)." — Results, "Accuracy compared to existing methods"
  > "portions of the size history function may be effectively inestimable by any method." — same section
- **Access:** full text (PMC12513830). Authored by the paper's own method developer (not independent).

### Ishigohoka and Liedvogel 2025: high-recombining regions bias MSMC2 and Relate
- **Source:** Ishigohoka J, Liedvogel M (2025). High-recombining genomic regions affect demography inference based on ancestral recombination graphs. *Genetics*. [doi:10.1093/genetics/iyaf004](https://doi.org/10.1093/genetics/iyaf004)
- **Data:** simulations with wide high-recombining regions, population splits; MSMC2, Relate, stairway plot 2; empirical blackcap (*Sylvia atricapilla*) data. (PSMC and SMC++ not tested.)
- **Tested:** effect of high-recombining regions on effective-size and split-time inference, and of masking them.
- **Found:** MSMC2 and Relate were systematically biased (MSMC2 wave-shaped deviation in the deep past); stairway plot 2 was robust; excluding high-recombining regions mitigated the bias.
  > "inference of effective population size and the time of population split events is systematically affected" — Abstract
  > "Excluding high-recombining genomic regions can practically mitigate this impact" — Abstract
- **Access:** full text (PMC11912872). Bears on masking: this masks regions by recombination rate, not by ROH.

### Bunnefeld et al. 2015: PSMC versus a block-likelihood method on bottlenecks
- **Source:** Bunnefeld L, Frantz LAF, Lohse K (2015). Inferring bottlenecks from genome-wide samples of short sequence blocks. *Genetics* 201:1157-1169. [doi:10.1534/genetics.115.179861](https://doi.org/10.1534/genetics.115.179861)
- **Data:** Simulations of 100 diploid sequences of 10 Mb under bottleneck models, plus pig (*Sus cebifrons*) genomes; PSMC versus a block-wise likelihood method.
- **Tested:** How PSMC represents instantaneous bottlenecks.
- **Found:** PSMC smoothed an instantaneous bottleneck into a gradual dip and showed an artificial increase before it.
  > "The PSMC also artificially infers an increase in N e prior to the bottleneck." — Results (Figure 8, Figure S8)
  > "We therefore recommend caution when interpreting PSMC plots." — Results
- **Access:** full text (PMC4649642)

---

## 6. Mutation rate and generation time scaling

### 38 bird genomes: scaling by mutation rate and generation time
- **Source:** Nadachowska-Brzyska K, Li C, Smeds L, Zhang G, Ellegren H (2015). Temporal dynamics of avian populations during Pleistocene revealed by whole-genome sequences. *Current Biology* 25:1375-1380. [doi:10.1016/j.cub.2015.03.047](https://doi.org/10.1016/j.cub.2015.03.047)
- **Data:** 38 bird genomes (mean coverage 24x or more), PSMC; Figure S3 (supplement, not opened) shows the scaling effect.
- **Tested:** How under- or overestimated mutation rate and generation time affect the PSMC plot.
- **Found:** Scaling only moves the curve along both axes; the shape is unchanged.
  > "If these estimates are under- or overestimated, the PSMC would also be biased. However, mutation rate and generation time estimates influence the PSMC plots in a predictable manner. They do not change the shape of the PSMC curve but only move the curve along the axes (Figure S3). For example, a halved generation time will double the estimate of Ne (given a fixed mutation rate per year), and a halved mutation rate per year will move the curve backward in time and also double the estimate of Ne." — Results and Discussion, Methodological Issues
- **Access:** full text (PMC4446789); Figure S3 not opened

### Human PSMC: effect of mutation rate and generation time on dates
- **Source:** Li H, Durbin R (2011). Inference of human population history from individual whole-genome sequences. *Nature* 475:493-496. [doi:10.1038/nature10231](https://doi.org/10.1038/nature10231)
- **Data:** Six human genomes, PSMC scaled with 25 years per generation and 2.5 x 10^-8 per generation.
- **Tested:** Discussion of how mutation rate and generation time uncertainty move the date of the last gene flow between Africans and non-Africans (a reasoned argument, not a simulation in the main text).
- **Found:** Lower per-generation mutation rates or longer generation times would make the dates older; the main text does not give a quantitative scaling test.
  > "An important caveat to this result is uncertainty of the per-year mutation rate 1.0×10^−9 (=2.5×10^−8/25). While this mutation rate agrees well with the rates estimated between primates averaged over millions of years (Supplementary Section S3.1), generation intervals as high as 29 years per generation over the last few thousands of years[23] and present mutation rates lower than 2.5×10^−8 per generation[9] are possible in principle, and these could make our recent date estimates somewhat older" — Results
- **Access:** full text main text (PMC3154645); supplement not read

### Human MSMC: rescaling with 2.5e-8 instead of 1.25e-8
- **Source:** Schiffels S, Durbin R (2014). Inferring human population size and separation history from multiple genome sequences. *Nature Genetics* 46:919-925. [doi:10.1038/ng.3015](https://doi.org/10.1038/ng.3015)
- **Data:** 34 human genomes, MSMC with 1.25 x 10^-8 per generation and 30 years per generation.
- **Tested:** Consequence of using the older, twofold higher mutation rate on dated events.
- **Found:** The higher rate halves all times and makes the Native American separation implausibly young; the authors propose that event as a calibration point.
  > "Our results are scaled to real times using a mutation rate of 1.25×10^−8 per nucleotide per generation, as proposed recently [16] and supported by several direct mutation studies [14]-[16]. Using a value of 2.5×10^−8 as was common previously [44, 45] would halve the times." — Discussion
  > "Like other inference methods based on coalescent theory, MSMC can only infer scaled times and population sizes. To convert them to real time and size, scaled results need to be divided by the mutation rate and scaled times in addition multiplied by the generation time." — Introduction
- **Access:** full text (PMC4116295)

### Ust'-Ishim ancient genome: PSMC curve offset used to calibrate the mutation rate
- **Source:** Fu Q, Li H, Moorjani P, et al. (2014). Genome sequence of a 45,000-year-old modern human from western Siberia. *Nature* 514:445-449. [doi:10.1038/nature13810](https://doi.org/10.1038/nature13810)
- **Data:** 42x genome of a radiocarbon-dated ancient human compared with 25 present-day genomes; PSMC.
- **Tested:** Whether the horizontal shift of an ancient individual's PSMC curve relative to present-day curves gives a mutation rate (the curve is a clock once the sample age is known).
- **Found:** The shift implied 0.43 x 10^-9 per site per year, consistent across non-African genomes of different coverage and close to pedigree rates, which supports slower rates than fossil calibrations.
  > "We then compute the number of additional substitutions that are needed to best fit the Ust’-Ishim PSMC curve to those of other non-African genomes. Assuming that this corresponds to the number of mutations that have accumulated over around 45,000 years, we estimate a mutation rate of 0.43 (95% C.I. 0.38 – 0.49 × 10^−9/site/year) that is consistent across all non-African genomes regardless of their coverage (SI 14)." — Main text
- **Access:** full text main text (PMC4753769); SI not read

---

## 7. Selection, recombination, sex chromosomes and phasing

### Schrider et al.: linked selective sweeps and PSMC
- **Source:** Schrider DR, Shanku AG, Kern AD (2016). Effects of linked selective sweeps on demographic inference and model selection. *Genetics* 204:1207-1223. [doi:10.1534/genetics.116.190223](https://doi.org/10.1534/genetics.116.190223)
- **Data:** Coalescent and forward simulations of constant-size, bottleneck and growth populations with 0, 1, 3 or 5 sweeps; ∂a∂i (diffusion approximation for the site frequency spectrum) and approximate Bayesian computation; PSMC on 15-Mb regions from two haplotypes, 100 replicates per scenario.
- **Tested:** Whether recent selective sweeps in the sampled region bias the size history inferred by PSMC.
- **Found:** In a constant-size population, recurrent sweeps made PSMC infer apparent growth; sweeps also lengthened an inferred bottleneck and pushed it older.
  > "In particular, recurrent hitchhiking leads to a case where the population is in constant recovery from a loss of polymorphism, thus even though population size has remained constant, PSMC infers a population size history that looks like population growth" — Results (Effect of positive selection on population size history inference using PSMC)
  > "Thus, we find that positive selection can dramatically skew population size histories deduced by PSMC" — same section
- **Access:** full text (PMC5105852)

### Johri et al.: purifying and background selection and MSMC
- **Source:** Johri P, Riall K, Becher H, Excoffier L, Charlesworth B, Jensen JD (2021). The impact of purifying and background selection on the inference of population history: problems and prospects. *Mol Biol Evol* 38:2986-3003. [doi:10.1093/molbev/msab050](https://doi.org/10.1093/molbev/msab050)
- **Data:** Forward simulations (chromosomal segments of 1 Mb to 1 Gb, 50 diploid individuals, constant size 5,000 diploids, growth and decline models) with different distributions of fitness effects and fractions of the genome under selection; MSMC and fastsimcoal2.
- **Tested:** Whether background selection, even after masking functional sites, makes MSMC infer size changes that did not happen; also the effect of segment length and the number of genomes.
- **Found:** Constant-size populations with background selection gave MSMC curves of ancient decline and recent growth, resembling published human Yoruba MSMC curves. With neutrality and insufficient sequence, or with two or four diploid genomes, MSMC also inferred recent growth.
  > "The results show that, even after masking functional genomic regions, background selection may cause the mis-inference of population growth under models of both constant population size and decline." — Abstract
  > "It is noteworthy that, even when all sites are strictly neutral or only 5% of the genome experiences direct selection, demographic equilibrium is mis-estimated by MSMC as a series of size changes." — Results and Discussion
  > "In addition, we observed that, if insufficient genomic data are used, or more than one diploid genome is used to perform inference, MSMC falsely infers recent growth of varying magnitudes" — Results and Discussion
- **Access:** full text (PMC8233493)

### Cousins et al.: does linked selection look like structure to PSMC and cobraa?
- **Source:** Cousins T, Scally A, Durbin R (2025). A structured coalescent model reveals deep ancestral structure shared by all modern humans. *Nat Genet* 57:856-864. [doi:10.1038/s41588-025-02117-1](https://doi.org/10.1038/s41588-025-02117-1)
- **Data:** SLiM forward simulation of an unstructured history with linked selection (a distribution of fitness effects inferred in humans, constant-size profile mimicking West Africans); PSMC and cobraa.
- **Tested:** Whether widespread linked selection is falsely interpreted as population structure.
- **Found:** On these simulations the structured model did not fit better than PSMC, so linked selection was not read as structure. The paper does not quantify the size bias PSMC itself has under linked selection here.
  > "To check that widespread linked selection is not falsely interpreted as structure, we ran cobraa on an unstructured evolutionary history with linked selection." — Methods
  > "In Supplementary Fig. 13 , we show that cobraa is not able to explain the data any better than PSMC, indicating that widespread selection is not interpreted as structure." — Methods
- **Access:** full text (PMC11985351)

### Song et al.: statistical versus physical phasing in MSMC
- **Source:** Song S, Sliwerska E, Emery S, Kidd JM (2017). Modeling human population separation history using physically phased genomes. *Genetics* 205:385-395. [doi:10.1534/genetics.116.192963](https://doi.org/10.1534/genetics.116.192963)
- **Data:** Fosmid-pool physically phased genomes of nine humans (*Homo sapiens*) from diverse populations, compared with SHAPEIT statistically phased versions; PSMC' and MSMC (relative cross coalescence rate); simulations of switch and flip errors.
- **Tested:** The effect of phasing errors on population split times inferred by MSMC.
- **Found:** Statistically phased haplotypes gave more recent split times than physically phased ones; in simulations switch errors shifted split times younger, while flip errors at singletons shifted them older and at doubletons younger.
  > "We find that statistically phased haplotypes yield a more recent split-time estimation compared with experimentally phased haplotypes." — Abstract
  > "As shown in Figure S6 , switch errors result in more recent estimated split times, consistent with what we observe when comparing fosmid and statistically phased haplotypes" — Results (impact of phasing error on MSMC)
- **Access:** full text (PMC5223516)

### Schiffels and Durbin: unphased data and switch errors in MSMC
- **Source:** Schiffels S, Durbin R (2014). Inferring human population size and separation history from multiple genome sequences. *Nat Genet* 46:919-925. [doi:10.1038/ng.3015](https://doi.org/10.1038/ng.3015)
- **Data:** Simulated datasets with one or both individuals unphased; real data from nine human populations phased with SHAPEIT2 versus family-trio phasing for CEU and YRI.
- **Tested:** How unphased sites and phasing errors affect MSMC size and cross-coalescence estimates.
- **Found:** Population size estimates stayed fairly accurate with unphased data (biased at both ends of the time range), but relative cross coalescence rates were less accurate and unphased sites created severe artifacts in recent time intervals.
  > "As shown in Supplementary Figure 5 , population size estimates based on unphased data are still relatively accurate, although with biases at the two ends of the analyzed time range" — Results
  > "Relative cross coalescence rate estimation based on partially or fully unphased data is less accurate and more biased in the distant past" — Results
  > "From a direct comparison with triophased data we find that population size estimates are better if unphased sites are included in the analysis (taken as multiple observations in the HMM, see below) while for relative cross coalescence rate estimates, unphased sites generate severe artifacts in recent time intervals" — Online Methods
- **Access:** full text (PMC4116295)

### Cousins et al. 2024 (PSMC+): background selection simulated with an exon map
- **Source:** Cousins T, Tabin D, Patterson N, Reich D, Durvasula A (2024). Accurate inference of population history in the presence of background selection. bioRxiv (preprint). [doi:10.1101/2024.01.18.576291](https://doi.org/10.1101/2024.01.18.576291)
- **Data:** SLiM forward simulations with an exon map, a distribution of fitness effects (DFE) and a recombination map; PSMC and the authors' corrected method PSMC+.
- **Tested:** How background selection (BGS) biases PSMC, and whether a correction using a B-map or distance to exons removes the bias.
- **Found:** PSMC underestimated Ne by about 15% at all times under BGS, but the general shape of the curve was accurate; the correction needs a B-map or distance-to-exon information.
  > "PSMC, in contrast, produced biased estimates of effective population size (15% relative bias" — Results 4.1
  > "we find empirically that the general shape is accurate" — Results 4.1
- **Access:** full text (bioRxiv preprint); a peer-reviewed version was not found. Not the same paper as Cousins, Scally and Durbin 2025 (cobraa).

### Simulated recombination-rate and mutation-rate heterogeneity
- **Source:** Sellinger T, Abu Awad D, Tellier A (2021), see section 2. [doi:10.1111/1755-0998.13416](https://doi.org/10.1111/1755-0998.13416) (preprint: [doi:10.1101/2020.07.23.217091](https://doi.org/10.1101/2020.07.23.217091))
- **Data:** simulations; recombination rate varied 5-fold along 40 Mb or between scaffolds; mutation rate varied between scaffolds. Li and Durbin 2011 (single simulated sequence, variable mutation rate and hotspots) is quoted by the survey as the contrast.
- **Tested:** The effect of rate heterogeneity on the inferred demography.
- **Found:** Recombination-rate heterogeneity gave no strong bias but more variance and "waves", and could give a false two-fold Ne variation. A mutation-rate change between scaffolds made the demography poorly estimated; Li and Durbin found PSMC close to the truth with variable mutation rate and hotspots.
  > "when recombination rate is heterogeneous along the genome by a factor 5, it is not untypical to falsely estimate a two-fold variation of Ne even though the true Ne is constant in time" — Results
  > "if the mutation rate changes from one scaffold to the other, demographic history is poorly estimated" — Results
  > "To test the robustness of the model, we introduced variable mutation rates and recombination hotspots in the simulation" — Li and Durbin 2011, Results
- **Access:** Sellinger: full text of the bioRxiv v2 preprint, journal version not read. Li and Durbin: full text (see sections 2 and 4).

---

## Leads that were checked and contain no test

* **ROH:** Iberian lynx (*Lynx pardinus*; Abascal et al. 2016 *Genome Biol*), kākāpō (*Strigops habroptilus*;
  Dussex et al. 2021 *Cell Genomics*), vaquita (*Phocoena sinus*; Robinson et al. 2022 *Science*; Morin et al. 2021
  *Mol Ecol Resour*), Alpine ibex (*Capra ibex*; Grossen et al. 2020 *Nat Commun*), Isle Royale wolves (Robinson et
  al. 2019 *Sci Adv*), sea otter (*Enhydra lutris*; Beichman et al. 2019 *Mol Biol Evol*, 2022 *Mol Ecol*), killer
  whale (*Orcinus orca*; Foote et al. 2021, bioRxiv version read: relates short ROH to PSMC curves but does not mask
  and rerun), mountain gorilla (*Gorilla beringei beringei*; Xue et al. 2015 *Science*, main text only). MiSTI
  (Shchur et al. 2022 bioRxiv) ran PSMC on ROH-masked puma genomes, and Gardiner et al. 2026 (bioRxiv, 512 Vertebrate
  Genomes Project genomes) masked ROH before MSMC2, but neither compares masked with unmasked curves.
* **Reviews and commentaries (no new test):** Mather, Traves & Ho 2020 is entered in section 4 because it states the
  practitioner rules; it also recommends the ROH test ("One strategy for testing whether inbreeding has affected
  demographic inference is to identify and remove such runs of homozygosity, then repeating the analysis and
  checking for any changes in the inferences (Freedman et al., 2014)"). Orozco-terWengel 2016 *Heredity*
  ([doi:10.1038/hdy.2016.9](https://doi.org/10.1038/hdy.2016.9)) is a commentary on Mazet et al. 2016.
* **Not PSMC/MSMC/SMC++ tests:** Ewing & Jensen 2016 *Mol Ecol* (approximate Bayesian computation; abstract only;
  [doi:10.1111/mec.13390](https://doi.org/10.1111/mec.13390), added 2026-12-04; the 2026-12-04 survey also did not open it and makes no claim from it),
  Pouyet et al. 2018 *eLife* (SFS-based inference), Arredondo et al. 2021 *Heredity* (SNIF, a method that fits island
  models to PSMC curves), Barroso et al. 2019 *PLoS Genet* (iSMC; effect of demography on recombination maps),
  Johri et al. 2022 *PLoS Biol* (recommendations), Lauterbur et al. 2023 *eLife* (stdpopsim catalog; no accuracy test).
* **Software documentation, not a study:** the SMC++ README (github.com/popgenmethods/smcpp, FAQ): "SMC++ claims that
  my population crashed in the very recent past. What's going on? Typically this is due to long runs of homozygosity
  (ROH) in the data, which can arise for one of several reasons: 1. The population legitimately experienced a recent
  crash, leading to inbreeding; 2. One or more selective sweeps occured; or 3. Uncalled regions in your VCF were not
  marked as such before running vcf2smc." On `--missing-cutoff`/`-c`: it "will automatically treat runs of homozgosity
  longer than -c base pairs as missing. Typically -c should be set high so as not to filter out legitimate long runs
  of homozyous bases, which are informative about recent demography." (spelling as in the README)

## Not opened (so not entered)

Update 2026-12-04: Cousins, Tabin et al. 2024 (PSMC+) and Sellinger et al. (eSMC) below were read in the 2026-12-04
survey and are now entered (sections 2 and 7); Cousins et al. 2024 was read from the bioRxiv full text.

Robinson et al. 2016 *Curr Biol* island fox (journal page refused the request; no PMC copy); the Xue et al. 2015
supplement; Kardos et al. 2017 *Genetics*; the lead "Lu et al. 2022 *Mol Ecol*" (I could not identify which paper was
meant); Cousins, Tabin, Patterson, Reich & Durvasula 2024 bioRxiv (PSMC+, background selection, X chromosome versus
autosomes; full text could not be fetched); Liu & Hansen 2017 (PSMC on RAD data); Günther & Nettelblad 2019;
Liu & Fu 2015 and Stairway Plot 2; Schiffels & Wang 2020 (MSMC2 chapter); Sellinger et al. (eSMC); Speidel et al.
2019 (Relate); Scally & Durbin 2012; Akopyan et al. 2025 *Cell* (reference choice; abstract does not name the Ne
method). No published test of sex chromosomes or of recombination hotspots on SMC curves was found and opened in
this round; that is a gap in this catalogue, not evidence that none exists.

---

## Gaps: nothing published was found that tests these (found 2026-12-04)

From the open-search survey of 2026-12-04 (`LIT_psmc_stability.md`); "not found" means not found by that search, not
proven absent.

1. **Reference choice:** only Prasad et al. (two vertebrates, short reads, PSMC only; section 2) tests it. No test of
   a congener reference at a given divergence, of reference haplotype 1 versus 2, or of a pseudo-haploid versus a
   diploid or phased reference; no test for MSMC2 or SMC++.
2. **Assembly-based heterozygosity** (alignment of the two haplotype assemblies) versus read-based calls as PSMC
   input: only variant-calling comparisons outside PSMC were found; nothing on PSMC.
3. **Sequencing platform and caller:** no test of ONT or HiFi derived calls in PSMC. (A secondary-source claim about
   a beetle PSMC from HiFi versus Illumina could not be verified.) Nothing on the choice of variant caller (Clair3,
   DeepVariant, bcftools). A GitHub question (smcpp issue 209) asks whether SMC++ works with long reads; no answer
   was found in the text fetched.
4. **Sex chromosomes** in PSMC (X versus autosomes): no test found. **SMC++ and ROH:** SMC++ has a crude
   `--missing-cutoff` option and no evaluation of it was found (the Atlantic cod entry in section 1 is the only case).
5. **Random-mask controls of equal size:** no published study found that controls for the amount of data removed;
   Patil and Vijay compare masked with unmasked only (section 2).
6. **Masking coding or conserved sequence in a real genome:** PSMC+ proposes a distance-to-exon correction (preprint,
   section 7); no peer-reviewed test on non-model rodents was found.
7. **Bin size (-s), -t and -r, iteration count and convergence:** no systematic study; Li and Durbin 2011 and Mather
   et al. 2020 give advice only.
8. **PHLASH robustness:** no independent sensitivity test found. A preprint, doi:10.1101/2024.03.25.586640, turned up
   as a search hit but was not opened; its title and authors were not recorded, so whether it is the preprint of
   Terhorst 2025 (section 5) is not established here.
9. **Time-scaling uncertainty** (mutation rate, generation time) is analytic; no study of how it interacts with the
   unreliable recent zone (under about 20 thousand years ago).
10. **Combined effects** (structure, rate heterogeneity, ROH and background selection in one simulation): none found.

---

## What this means for ROH-masked curves

* Five PSMC studies masked ROH/IBD tracts and reran: Chinese wolf (Freedman 2014), 38 bird species
  (Nadachowska-Brzyska 2015), collared flycatcher (2016), puma (Saremi 2019), two sea ducks (Cádiz 2024). In every
  one the PSMC curve did not change; inbreeding was mild in at least the wolf and the ducks (no ROH over 4 Mb).
* I found no published study that masked ROH and reran MSMC2, and none that compares masked with unmasked curves
  across PSMC, MSMC2 and SMC++ on the same genomes.
* For SMC++ the only published case is Atlantic cod (Árnason 2023): default SMC++ gave a chromosome-specific recent
  "crash" that the authors attribute to ROH; a `--missing-cutoff 10` run is shown in the figure but its difference is
  not described in words. The SMC++ documentation (not peer-reviewed) says long ROH cause recent crashes and also
  that they "are informative about recent demography".
* Long homozygous stretches are read as very recent coalescence in MSMC too (Schiffels & Durbin 2014), and assembly
  gaps "may be interpreted as runs of homozygosity" (Patton 2019); msmc discards homozygous tracts at scaffold ends
  (Gower 2018, abstract).
* All SMC methods are weakest at the recent end (Li & Durbin 2011; Nadachowska-Brzyska 2016 bootstraps; Boitard 2016,
  under ~100 generations; Terhorst 2025), which is where ROH carry their signal. So "masking flattens SMC++ but not
  PSMC/MSMC2" is consistent with these sources but has not itself been tested in a published study.
