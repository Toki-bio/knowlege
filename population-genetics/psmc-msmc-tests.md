---
title: Published tests of PSMC, MSMC and SMC++
type: reference
---

> Type: reference

# Published tests of PSMC, MSMC/MSMC2 and SMC++: what has been checked, and what was found

A catalogue of published studies that **tested** how robust or biased single- and few-genome demographic
curves are, rather than just using them. One entry = one study and one test. Compiled 2026-11-22; extended 2026-12-04. Each entry shows a short plain-words summary and its Source line first, then a collapsed "Details" block (data, tests, results with numbers, verbatim quotes, access), then a line on weaknesses and contradictions taken only from this page and the survey files.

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
the bioRxiv full text for Hilgers et al. 2025; for Li and Durbin 2011 also the whole Supplementary Information, NIHMS36009, on 2026-12-04). Entries marked *abstract only* quote the abstract and nothing else.
Figures and supplementary figures were mostly not viewed; where an entry relies on a figure, the text that
describes it is quoted instead.

**Counts (50 entries after the 2026-12-04 extension; 42 on 2026-11-22), plus section 0: the original PSMC paper (Li and Durbin 2011) told in full, main text and supplement, added 2026-12-04.** (1) ROH / inbreeding masking: 6 · (2) data
quality, reference, assembly: 12 · (3) structure and gene flow: 7 · (4) time intervals and false peaks: 6 · (5) method
benchmarks: 8 · (6) mutation-rate and generation-time scaling: 4 · (7) selection, recombination, phasing: 7. Several
studies appear in more than one category, once per test. The 2026-12-04 extension (from the survey
`LIT_psmc_stability.md`) adds 8 entries and extends 2 existing ones (Mazet et al. 2016, Prasad et al.) with a second DOI.

---

<!-- lit-index:start -->
<nav class="lit-index" markdown="0">
<h2 id="index-of-works">Index of works (51)</h2>
<p class="lit-index-sec">0. Start here: the PSMC paper itself (Li and Durbin 2011), told in plain words</p>
<ol><li value="1"><a href="#src-1">Li and Durbin 2011: the whole paper and its supplement, step by step</a></li></ol>
<p class="lit-index-sec">1. Runs of homozygosity, inbreeding and identity-by-descent masking</p>
<ol><li value="2"><a href="#src-2">Gray wolves and dogs: ROH removal in the Chinese wolf</a></li><li value="3"><a href="#src-3">38 bird species: ROH masked in threatened and domestic species</a></li><li value="4"><a href="#src-4">Collared flycatcher: IBD/ROH filtering at 5, 10 and 20 kb</a></li><li value="5"><a href="#src-5">Puma: PSMC on ROH-free regions only</a></li><li value="6"><a href="#src-6">Long-tailed duck and velvet scoter: ROH-masked PSMC in the most inbred individuals</a></li><li value="7"><a href="#src-7">Atlantic cod: SMC++ recent "crash" with default settings versus ROH treated as missing</a></li></ol>
<p class="lit-index-sec">2. Missing data, coverage, filtering, genotype caller, reference and assembly</p>
<ol><li value="8"><a href="#src-8">Collared and pied flycatchers: coverage, per-site depth filter, missing data</a></li><li value="9"><a href="#src-9">Human genomes (PSMC original paper): simulated SNP errors, missing heterozygotes, low coverage</a></li><li value="10"><a href="#src-10">Tasmanian devil: assembly quality and genotype caller (PSMC, MSMC, SMC++)</a></li><li value="11"><a href="#src-11">Simulated genomes cut into short scaffolds (PSMC versus MSMC)</a></li><li value="12"><a href="#src-12">Beluga and rowi kiwi: mapping to references of increasing phylogenetic distance</a></li><li value="13"><a href="#src-13">Divergence-time (hPSMC) inference with low-coverage, unphased genomes</a></li><li value="14"><a href="#src-14">MSMC: unphased sites must not leave artificial homozygous blocks</a></li><li value="15"><a href="#src-15">Human, gray wolf and cattle: downsampling and false-negative-rate correction</a></li><li value="16"><a href="#src-16">Repeat masking by class: <em>Populus trichocarpa</em> and human</a></li><li value="17"><a href="#src-17">Simulated false SNPs and missing SNPs (eSMC, MSMC, MSMC2, SMC++)</a></li><li value="18"><a href="#src-18">Simulated removal of transposable-element sequence (eSMC)</a></li><li value="19"><a href="#src-19">Woolly mammoth: false heterozygous calls and strand support of SNPs</a></li></ol>
<p class="lit-index-sec">3. Population structure, the IICR and gene flow</p>
<ol><li value="20"><a href="#src-20">Mazet et al.: IICR and PSMC under an n-island model</a></li><li value="21"><a href="#src-21">Rodríguez et al.: structured coalescent reproduces human and Neanderthal PSMC curves</a></li><li value="22"><a href="#src-22">Chikhi et al.: IICR under stepping-stone, island and split models; PSMC interpretation</a></li><li value="23"><a href="#src-23">Li and Durbin: ancient structure as an alternative to the human size peak</a></li><li value="24"><a href="#src-24">Beichman et al.: PSMC/MSMC versus site frequency spectrum, with migration and archaic admixture simulated</a></li><li value="25"><a href="#src-25">Cousins et al.: PSMC finds a false peak under a split-and-rejoin model (cobraa)</a></li><li value="26"><a href="#src-26">Hawks: gene flow from a divergent population makes waves in inferred Ne</a></li></ol>
<p class="lit-index-sec">4. Time intervals, overfitting, false peaks and bootstrapping</p>
<ol><li value="27"><a href="#src-27">PSMC false peaks from the default first time window</a></li><li value="28"><a href="#src-28">Li and Durbin 2011: interval choice, resolution limits, bootstrap</a></li><li value="29"><a href="#src-29">Mather, Traves and Ho 2020: overfitting, interval number, peaks, bootstrap</a></li><li value="30"><a href="#src-30">Flycatcher PSMC: coverage, filters, 34 atomic intervals, 100 bootstraps</a></li><li value="31"><a href="#src-31">CHIMP paper: MSMC2 time-segment pattern and overparameterization</a></li><li value="32"><a href="#src-32">Beta-PSMC: beta-shaped Ne inside each time interval</a></li></ol>
<p class="lit-index-sec">5. Simulation benchmarks between methods</p>
<ol><li value="33"><a href="#src-33">Adrion et al. 2020: stdpopsim comparison of MSMC, SMC++, stairway plot</a></li><li value="34"><a href="#src-34">Terhorst, Kamm and Song 2017: SMC++ vs MSMC and dadi</a></li><li value="35"><a href="#src-35">Beichman, Phung and Lohmueller 2017: MSMC vs SFS-based models</a></li><li value="36"><a href="#src-36">Patton et al. 2019: PSMC, MSMC, SMC++, stairway plot on fragmented simulated genomes</a></li><li value="37"><a href="#src-37">Boitard et al. 2016: PopSizeABC vs MSMC in simulations</a></li><li value="38"><a href="#src-38">Terhorst 2025: PHLASH vs SMC++, MSMC2, FitCoal</a></li><li value="39"><a href="#src-39">Ishigohoka and Liedvogel 2025: high-recombining regions bias MSMC2 and Relate</a></li><li value="40"><a href="#src-40">Bunnefeld et al. 2015: PSMC versus a block-likelihood method on bottlenecks</a></li></ol>
<p class="lit-index-sec">6. Mutation rate and generation time scaling</p>
<ol><li value="41"><a href="#src-41">38 bird genomes: scaling by mutation rate and generation time</a></li><li value="42"><a href="#src-42">Human PSMC: effect of mutation rate and generation time on dates</a></li><li value="43"><a href="#src-43">Human MSMC: rescaling with 2.5e-8 instead of 1.25e-8</a></li><li value="44"><a href="#src-44">Ust'-Ishim ancient genome: PSMC curve offset used to calibrate the mutation rate</a></li></ol>
<p class="lit-index-sec">7. Selection, recombination, sex chromosomes and phasing</p>
<ol><li value="45"><a href="#src-45">Schrider et al.: linked selective sweeps and PSMC</a></li><li value="46"><a href="#src-46">Johri et al.: purifying and background selection and MSMC</a></li><li value="47"><a href="#src-47">Cousins et al.: does linked selection look like structure to PSMC and cobraa?</a></li><li value="48"><a href="#src-48">Song et al.: statistical versus physical phasing in MSMC</a></li><li value="49"><a href="#src-49">Schiffels and Durbin: unphased data and switch errors in MSMC</a></li><li value="50"><a href="#src-50">Cousins et al. 2024 (PSMC+): background selection simulated with an exon map</a></li><li value="51"><a href="#src-51">Simulated recombination-rate and mutation-rate heterogeneity</a></li></ol>
</nav>
<!-- lit-index:end -->

## 0. Start here: the PSMC paper itself (Li and Durbin 2011), told in plain words

<hr class="entry-sep" id="src-1">

### Li and Durbin 2011: the whole paper and its supplement, step by step

**The idea in a few sentences.** Every person carries two copies of each chromosome, one from each parent. Trace any small piece of those two copies back in time and they meet in one shared ancestor. Along the genome that meeting time changes, because recombination has cut the chromosomes into pieces with different family histories. Where the meeting time is old, the two copies have had a long time to collect mutations, so they differ at many sites (many heterozygous sites). Where it is recent, they are almost identical. PSMC reads the genome as a string of 100-base boxes marked "differs" or "same", works out which meeting time best explains each stretch, and then asks one question: how large must the population have been at each moment in the past to give this mix of old and recent meeting times? In a small population two copies find their common ancestor quickly; in a large one it takes long. The paper checks this on simulated genomes with a known history, then applies it to seven human genomes. Europeans and Chinese show a ten-fold drop in size between 40 and 20 thousand years ago (kya); Yoruba show a milder drop; and X chromosomes suggest that Africans and non-Africans kept exchanging genes until 20 to 40 kya. The supplement tests false and missing heterozygous sites, regions with too many differences, uneven mutation and recombination rates, population structure, gaps in the assembly, the number of fitting rounds and masking of genes. Nearly all later robustness tests on this page start from this paper.

- **Source:** Li H, Durbin R (2011). Inference of human population history from individual whole-genome sequences. *Nature* 475:493-496. [doi:10.1038/nature10231](https://doi.org/10.1038/nature10231). Main text and Online Methods: PMC3154645 (author manuscript, fetched as XML from NCBI). Supplementary Information: the author-manuscript supplement from Europe PMC (NIHMS36009, "Supplementary Information", dated 4 May 2011), which also contains the mathematical appendix "The Pairwise Sequentially Markovian Coalescent Model" (dated 24 January 2008).

<details markdown="1">
<summary>Details, part 1: how the method works, without equations</summary>

**What one genome holds.** The paper's starting point: one diploid genome contains "hundreds of thousands of independent loci", each with its own meeting time of the two copies. A single locus, such as mitochondrial DNA, gives one meeting time and says nothing beyond it (for humans, nothing beyond about 200 kya).

> "In principle it should be possible to reconstruct the TMRCA distribution across the autosomes and chromosome X by studying how the local density of heterozygous sites changes across the genome, reflecting segments of constant TMRCA separated by historical recombination events." — main text, introduction


**Two clocks in the data.** (1) The number of differences inside a stretch is a mutation clock: more differences, older meeting. (2) The length of the stretches is a second clock: an old stretch has had more generations for recombination to cut it, so old stretches are short and recent stretches are long. The appendix (Remark 1) writes out that the stretch length shrinks as the meeting time grows. This second clock is why a long stretch with no differences (a run of homozygosity) means "very recent meeting".

**From meeting times to population size.** Imagine two lineages walking back in time. In each generation they have a chance to land on the same parent. That chance is one in (twice the population size). So in a small population they meet soon; in a large population they wander for a long time. If many stretches of the genome meet at a certain time, the population was small then; if almost none meet in a period, the population was large (or split; see part 3). PSMC turns the spread of meeting times along the genome into a curve of size through time. Later papers call this quantity the inverse instantaneous coalescence rate (IICR, section 3 of this page), because PSMC really measures how fast lineages meet, and only reads that as size.

**The hidden Markov model (HMM) in words.** The meeting time of each box cannot be seen; only "differs", "same" or "no data" can be seen. An HMM is a model for exactly this case: a hidden quantity that changes along a sequence, and a visible signal that depends on it. PSMC gives two sets of rules. The first is how likely an old or a recent meeting time is to make a box "differ" (older, more likely). The second is how likely the meeting time is to jump to a new value between one box and the next (a jump means a recombination happened there). With these rules a standard HMM calculation (forward-backward) gives, for every box, the probability of every meeting time. Figure 1b shows this on a simulated 200-kb region: the inferred meeting time "usually includes the correct time, with the greatest errors at transition points", that is, at the recombination breakpoints.

**Time is cut into bands.** Meeting time is continuous, but the model uses 64 time bands ("atomic intervals"). They are narrow near the present and wider into the past, roughly evenly spaced on a log scale. The oldest band edge (Tmax = 15, in the model's own time unit) is chosen so that only a few percent of meetings fall beyond it (appendix, Remark 7).

**Bands are grouped into free size values (the -p pattern).** Fitting a separate size to each of 64 bands would chase noise, because the very recent and very ancient bands hold very few stretches. So adjacent bands share one size value. The human pattern is "1*4+25*2+1*4+1*6", which is the same as the program's default 4+25*2+4+6: one size for the four youngest bands, then 25 sizes covering two bands each, then one size for four bands and one for the last six. That is 28 free sizes plus the mutation and recombination parameters. The appendix gives the rule behind it (Remark 8): if a band is expected to hold fewer than about 20 stretches, its size cannot be trusted, and it should be merged with its neighbours. This lowers the resolution but gives a much steadier estimate.

> "If this number is small (less than 20, for instance)" … "This will lower the resolution but will yield much better estimation." — Supplementary appendix, Remark 8


**How the fit is found.** The fit starts from a population of constant size. The mutation parameter starts at the value that matches the genome's observed heterozygosity, and the recombination parameter at a quarter of that. Then the program repeats two steps: (1) given the current sizes, work out how often each meeting time and each jump is used along the genome; (2) adjust the sizes, mutation and recombination parameters so that they fit those counts better (Powell's method, a general way of improving numbers without derivatives). This loop is called expectation-maximization (EM; the supplement calls it Baum-Welch). It ran 20 rounds, and round 20 is the result.

> "Parameter values stablized by the 20th iteration, and these were taken as the final estimate." — Methods Summary (spelling as in the source)


**Missing data.** A box with no usable data ("." in the input) simply gives no information: the model walks through it, and the meeting time can still change inside it (appendix, Remark 6: the box counts as equally likely under every meeting time).

> "Missing data can be easily incorporated into an HMM." — Supplementary appendix, Remark 6


**Turning model units into years.** The model gives times and sizes only relative to one unknown reference size. To get real numbers one needs the mutation rate per generation (2.5 × 10^-8 here) and the generation time (25 years), which together give 1.0 × 10^-9 per year. Two practical consequences are spelled out. (1) If a fixed fraction of the true heterozygous sites is missed (low coverage), that looks exactly like a lower mutation rate, so it is corrected by using a mutation rate lowered by that fraction. (2) For the X chromosome the mutation rate is set lower (2.2 × 10^-8), because men pass on more new mutations than women and the X spends less time in men; the paper uses a male-to-female ratio of 2.

> "Missing heterozygotes uniformly at a probability p is equivalent to reducing the neutral mutation rate from μ to μ’=μ·(1-p). False negatives due to the lack of coverage can thus be corrected." — Online Methods, "Scaling to real time"


**Error bars (bootstrap).** To see how much the curve could vary by chance, the genome is cut into pieces, a new genome of the same size is built by drawing pieces at random (some twice, some not at all), and PSMC is run again; this is repeated 100 times (the thin lines in the figures). The Online Methods use 5 Mb pieces; the appendix (Remark 9) gives 30 Mb pieces and 100 repeats as typical values.

**Checking the fit (appendix Remarks 10 and 11).** Two checks are proposed. (1) The model predicts how often each meeting-time band should be used; compare that with how often it is actually used on the data. (2) Count how often every pattern of 10 to 20 consecutive boxes appears, and compare with the model's prediction. A growing gap between prediction and data means the fit is getting worse.

**Access:** full text of the main text, Online Methods and the whole Supplementary Information, read 2026-12-04. The figures were not viewed as images; the figure numbers and values here come from the figure legends and the text that describes them.

</details>

<details markdown="1">
<summary>Details, part 2: how the genomes were prepared</summary>

**Reads and calls.** Seven people: a Chinese man (YH), a Korean man (SJK), three Europeans (Craig Venter, NA12891, NA12878) and two Yoruba men (NA18507, NA19239). Reads were mapped with BWA 0.5.5 to the human reference (build 36), and a diploid consensus sequence was called with SAMtools pileup.

**Five filters; failing sites become "no data".** A site was marked missing if (a) its read depth was more than twice or less than half the average; (b) the reads covering it had low mapping quality (root-mean-square below 25); (c) it lay within 10 bp of a predicted short insertion or deletion; (d) the consensus quality was below 20 (10 for the older capillary reads); or (e) the reference around it was not unique (fewer than 18 of the 35 overlapping 35-base words could be placed only once).

**The 100-bp boxes.** The consensus was cut into 100-bp boxes. A box is "." (missing) if 90 or more of its bases were filtered or uncalled; "1" (differs) if more than 10 bases were called and at least one is heterozygous; otherwise "0" (same). A whole 100-bp box with one heterozygous site counts the same as a box with three.

> "as ‘1’ (heterozygous) if over 10bp are called and there is at least one heterozygote; or as ‘0’ (homozygous) otherwise." — Online Methods, "Calling the consensus sequence"


**Table 1, what the data looked like.** Autosomes of six genomes, 9x to 40x coverage, about 2.1 billion called bases each; heterozygosity 0.58 to 1.05 per thousand bases. The 9x genome (Venter, EUR1.A) has clearly fewer heterozygous sites than the 38x European (0.578 against 0.791 per thousand), which the authors attribute to low coverage missing heterozygous sites. In Figure 3a they assume that 5%, 10% and 29% of heterozygous sites are missing in the Chinese, Korean and Venter genomes and correct the mutation rate accordingly. The paper does not say how these three fractions were chosen.

**X chromosomes and the "pseudo-diploid" trick.** A man has only one X, so his X has no heterozygous sites; the few called were thrown out as errors. Taking the X of one man and the X of another man and marking every difference as "heterozygous" makes an artificial diploid whose two copies come from two different people, even from two different populations. This trick is the basis of the gene-flow result (part 4) and of the later hPSMC method (section 2 of this page).

</details>

<details markdown="1">
<summary>Details, part 3: does it work? Every test in the main text and supplement</summary>

**The standard simulation (main text Figure 2a; supplement section 1).** One hundred simulated diploid sequences of 30 Mb each, with a sharp out-of-Africa-like drop followed by growth, and mutation and recombination rates set to those estimated from the Chinese genome. PSMC recovered the history; the spread between repeats was small between 20 kya and 3 million years ago (Mya). Outside that window there are too few stretches left to measure, so the estimate is noisy.

> "More recently than 20kya or more anciently than 3Mya few recombination events are left in the present sequence, which reduces the power of PSMC" — main text


**Sudden changes are smoothed.** A sudden drop from 12,000 to 1,200 at 100 kya came out as a slow decline spread over the 50,000 years before it. So a steep cliff in a PSMC curve is really steeper and later than drawn; a gentle slope may be a cliff.

> "the instantaneous reduction from 12,000 to 1,200 at 100kya in the simulation was spread over the preceding 50,000 years in the PSMC reconstruction." — main text


**Six more simulated histories (supplement 1.1, Figure S1).** The text says "five" but lists six: sim-1 (a history like the non-African estimate), sim-2 (does PSMC invent a large recent size by itself? It did not), sim-3 (a very sharp bottleneck), sim-YH (simulate from PSMC's own estimate for the Chinese genome and see whether the same curve comes back), sim-split (two populations of constant size that split 60 kya) and sim-split2 (after the split one population goes through a severe bottleneck, the other does not). To score the fit they define an average gap between the true and estimated curves on a log scale from 10 kya to 2 Mya (a score of 0 means a perfect match). Scores were 0.06 to 0.13 (standard 0.13, sim-1 0.10, sim-2 0.10, sim-3 0.12, sim-YH 0.06). In plain terms, by my conversion of their formula: on average the estimated size was within about 13% (score 0.06) to 30% (score 0.13) of the true size.

> "In general, PSMC does well in recovering the history, although it may smooth out steep changes in the population size." — Supplement 1.1


**A split looks like an infinitely large population.** When the two copies come from two populations that have stopped mixing, they cannot meet until you go back past the split. PSMC sees no meetings and draws the size going up to infinity. This is the key to reading pseudo-diploid curves (part 4).

> "After this split point, there are no coalescences, which PSMC reflects as an infinite population size." — Supplement 1.1


**False heterozygous sites (supplement 1.2, Figure S2a).** 10% extra heterozygous sites were scattered at random over the standard simulation. The whole curve moved older and higher. Extra false sites also cut long recent stretches into shorter ones, which removes evidence of recent meetings and makes the recent population look larger than it was.

> "Adding FP also breaks long recent segments and decreases the number of recent recombinations, which has a similar effect to increased recent population sizes." — Supplement 1.2


**Missing heterozygous sites (supplement 1.2, Figure S2b).** 10% of the true heterozygous sites were turned into "same", as low coverage does. The curve moved toward the present (younger and smaller). Because random missing sites act like a lower mutation rate, lowering the mutation rate by 10% put the curve back.

> "Fortunately, FN is largely equivalent to lower neutral mutation rate µ. We can correct for FN by reducing µ (the blue curve)." — Supplement 1.2


**Long regions with far too many differences (supplement 1.3, Figure S3).** Such regions come from balancing selection (old variants kept on purpose) or from false heterozygous sites in segmental duplications, where reads from two gene copies pile onto one place. Three 30 Mb sequences with ten times the mutation rate were mixed into the hundred normal ones. Only the oldest end of the curve rose; the rest did not change. This is the authors' main reason to distrust the human rise beyond 1 to 3 Mya.

> "these hypermutated segments may lead to excessively large ancient population sizes, but the rest of curve is essentially unaffected." — Supplement 1.3


**Mutation rate that varies along the genome (supplement 1.4, Figure S4, main Figure 2b).** The local mutation rate was taken from the human–macaque difference in 20-kb windows (average 6.03%, standard deviation 0.76% between windows), and the simulated sequences were given these real ups and downs, including the real unaligned stretches as "N". The estimate stayed close to the truth.

**Recombination hotspots (supplement 1.5, main Figure 2b).** Hotspots from the HapMap map, ten times the background rate, in three hundred 10 Mb sequences. No real effect, because the method mostly reads how the differences are spread, and hotspots barely change that.

> "local variation in recombination rate has little effect on this distribution." — Supplement 1.5


**Population structure (supplement 1.6, Figure S5).** The authors explain why a split population looks bigger. If the population is cut into two halves that later merge again, two copies taken from different halves cannot meet while the halves are apart, so meetings become rarer. Rarer meetings is what a large population looks like. So during a split PSMC shows a size larger than the two halves added together, and the longer the split, the bigger the effect. To test it they took PSMC's Yoruba curve, flattened its hump between 30 and 600 kya, and simulated a split into two halves at 250 kya that merged at 60 kya, keeping the total size flat. PSMC put a hump back. With three sub-populations the false hump was larger. So the human hump at 60 to 200 kya can be structure, not growth.

> "As having fewer coalescences is equivalent to a larger effective population size, the effective population size in the structured population between time s and t is larger than the sum of the sizes of the two sub-populations." — Supplement 1.6.1


**A published human model simulated (supplement 1.7, Figure S6).** Data simulated from the Schaffner et al. (2005) best-fit model (uneven recombination, hotspots, migration, gene conversion) gave a reasonable PSMC curve. But it did not reproduce two features of the real data: the mild Yoruba bottleneck at 20 to 60 kya and the large size beyond 1 Mya. For an African-Asian pseudo-diploid built from that model, PSMC jumped up right at the simulated split (about 52 kya), unlike the real African-Korean X curve, which stays low until about 20 kya. So the long gene flow seen in the real data is not something PSMC produces from a clean split.

> "PSMC predicts a sudden rise in population size right at the split of African and Asian populations around 52kya" — Supplement 1.7


**Mutation rate per year (supplement 3.1, Table S1).** Human–chimpanzee, human–orangutan and human–macaque differences with fossil split dates give about 1 × 10^-9 per site per year (0.94, 0.91 and 1.21 × 10^-9). Counts in families (pedigrees) suggested about 1 × 10^-8 per generation, half the rate used. The authors kept their rate, arguing that PSMC needs the long-term average, which a few periods of faster mutation can raise.

> "what matters for population genetic based methods such as PSMC is the time average." — Supplement 3.1


**Recombination is underestimated (supplement 3.2, Figure S9).** PSMC misses recombinations that change the meeting time only a little, because the two sides then look alike. In the standard simulation the true ratio of mutation to recombination was 5; PSMC estimated 8.63 ± 0.10, so it saw too few recombinations. The size curve was not harmed. On the Chinese genome PSMC counted 2.3 × 10^5 recombinations, an average unbroken stretch of 12 kb (10 kb in a Yoruba genome); the true stretches must be shorter.

> "PSMC is not good at inferring recombination events that result in small changes in TMRCA" — Supplement 3.2


**Gaps in the reference (supplement 3.3, Figure S10).** Centromeres and telomeres appear as long runs of "N". Removing every N run longer than 100 kb and splitting the sequence there gave almost the same curve (Korean genome).

> "The resulting estimate is almost identical to that without this preprocessing (Figure S10)." — Supplement 3.3


**Male-to-female mutation ratio (supplement 3.4, Figure S11).** Changing the ratio from 2 to 5 changes the X mutation rate only from 2.22 to 1.94 × 10^-8, which does not change the conclusions.

**How many fitting rounds (supplement 3.5, Figure S12).** The out-of-Africa bottleneck (11 to 50 kya) is already visible after one round. The part from 50 kya to 2 Mya needs about 10 rounds to settle. The likelihood (how well the model explains the data) keeps rising after 30 rounds, but the independent fit check (part 1) gets worse after 20. More rounds then fit noise (overfitting), which is why 20 rounds is the default.

> "although the likelihood of the data continues to increase after 30 iterations, the goodness of fit (GOF) statistics G10 gets worse after 20 (Figure S12b), which implies that applying more iterations may lead to overfitting." — Supplement 3.5


**Masking genes (supplement 3.6, Figure S13).** Selection around genes removes some variation nearby. All exons plus 5 kb on each side were masked (about 1.0 Gb). The rest had 5% higher heterozygosity than the genome average. After correcting the mutation rate for that 5%, the curve was nearly the same as the curve from the whole genome (Korean genome). This is the only masking test in the paper; runs of homozygosity were not masked.

> "The observed heterozygosity in the regions left after masking is 5% higher than the genome average." — Supplement 3.6


</details>

<details markdown="1">
<summary>Details, part 4: the human and orangutan results, and how they compare with other studies</summary>

**Autosomes (main text Figure 3a).** All populations look alike between 150 and 1,500 kya. The Yoruba curve separates from the non-African ones at about 100 to 120 kya (at 110 kya, Yoruba 15,313 ± 559, Chinese 12,829 ± 485). European and East Asian curves are nearly identical older than 11 kya: from a peak of 13,500 at 150 kya they drop ten-fold to about 1,200 between 40 and 20 kya, followed by a sharp rise whose height the method cannot measure. The Yoruba drop is milder and recovers earlier: from 16,100 at 100 to 150 kya to 5,700 at 50 kya, back to 8,700 by 20 kya. All populations show a raised size between 60 and 200 kya (possibly structure, part 3) and a rise beyond 1 Mya, steep beyond 3 Mya (possibly balancing selection or false heterozygous sites in duplications, part 3).

**More genomes (supplement 2.1, Figure S7).** Further 1000 Genomes trio members and other genomes gave autosome curves that agree closely except in the very recent past; X chromosome curves are noisier. The bootstrap repeats for the Korean autosomes and for a Korean-Chinese X pseudo-diploid are in Figure S7e and S7f.

**X chromosome (main Figure 3b).** One European woman's X gave the same history as the autosomes once scaled by 0.75 (the X has three-quarters as many copies in a population). The X showed no deeper bottleneck than the autosomes.

**African and non-African X chromosomes together: the gene-flow result.** Pseudo-diploid X chromosomes made from one Yoruba man and one non-African man. If the two populations had separated completely at some time, this curve would shoot up to infinity at that time (part 3). Instead, the curve leaves the single-population curve at about 60 to 80 kya but stays low (finite) until about 20 kya, meaning the two lineages still met, so genes were still being exchanged. Two checks:
- a clean separation at 60 kya, simulated under the Schaffner model, gave a raised size between 20 and 60 kya, not the low size seen in the real data;
- from the Yoruba-Korean X, they took the stretches that PSMC dated younger than 50 kya: 220 stretches, 31.2 Mb, more than 20% of the X. These stretches had 1,363 differences in 20.7 Mb of callable sequence, an average meeting time of 37.4 kya. The same procedure on the simulated clean split found such stretches in only 0.4% of the chromosome. These stretches were not simply slow-mutating regions: their human–macaque difference was only 4% below the chromosome average.

> "The human-macaque divergence in the 220 segments was only 4% lower than the chromosome average, so regional variability in mutation rates cannot explain these results." — main text


**The authors' own caveats.** The dates depend on the mutation rate per year: a 29-year generation or a lower mutation rate per generation would make the dates older, though the authors find a final gene flow as old as 60 kya hard to reconcile with the data. The X result might not represent the autosomes, because men and women may have moved differently (sex-biased processes).

**Comparison with allele-frequency methods (supplement 4.2, Table S2).** Earlier estimates of the African/non-African split vary widely, mostly because each study assumed a different model. From the Chinese PSMC curve they generated the expected allele frequency spectrum (AFS, how common each variant is in a sample) and fitted a simple three-period model to it, as the AFS studies did. It found a bottleneck at 12 to 40 kya with an inbreeding coefficient of 0.36, matching those studies. The same fit to the Yoruba curve could not find the mild Yoruba bottleneck that PSMC shows, so the authors suggest that AFS studies miss the African bottleneck through lack of power.

> "which may indicate that the lack of African bottleneck in AFS-based studies might be due to the lack of power in fitting the AFS." — Supplement 4.2


**Fossils (supplement 4.3).** Modern humans reached Europe 41 to 46 kya and Australia by 45 kya, older than the gene-flow end date and older than published European–East Asian split dates of 17 to 25 kya. The authors offer, as a possible explanation, renewed contact when populations retreated during the Last Glacial Maximum (about 20 kya), and say more autosomal data are needed.

**Orangutans (supplement 2.2, Figure S8).** Three orangutans (two Bornean, one Sumatran), processed like the humans. One Bornean has far more data than the other, yet their curves match once missing heterozygous sites are allowed for. The Bornean-Sumatran X pseudo-diploid stays low from 5 Mya to 500 kya (still one population), then rises and goes to infinity at about 300 kya. The authors read this as a long speciation with final gene flow about 300 kya, in agreement with 334 ± 145 kya from a different method (Locke et al. 2011).

> "the final gene flow may occur around 300kya" — Supplement 2.2


**What a user of PSMC on one genome can take from this paper (my reading, not the authors' list).** Trust the middle of the curve (about 20 kya to 3 Mya in humans), not the ends. A sudden event shows up as a slope that starts earlier than the event. Low coverage pushes the curve toward the present and is fixed by lowering the mutation rate; scattered false heterozygous sites push it older and higher and raise the recent part. Clusters of false heterozygous sites raise only the oldest part. A hump can be a split population, not growth. More than 20 fitting rounds over-fit. Gaps in the reference do not matter much; masking genes changes little once the mutation rate is corrected.

</details>

**Weaknesses and contradictions:** Internal inconsistencies in the sources: the bootstrap piece is 5 Mb in the Online Methods but 30 Mb in the appendix (Remark 9); supplement 1.1 says "five alternative" histories but lists six, and cites Figure S1d (sim-YH) where the split result is in Figure S1e; the abstract places the non-African bottleneck at 10–60 kya while the results give the low point (1,200) at 40–20 kya. My reading, not checked against the published Nature PDF: in the author manuscript the Online Methods emission formula gives e^(−θt) for "1" (heterozygous), which reads as swapped, since an older meeting should make a difference more likely. The error tests use one level (10%) of uniform errors; clustered errors are tested only as whole 30 Mb hypermutated sequences. The only masking test is of exons, not of runs of homozygosity. Contradictions with other work on this page: Mazet et al. 2016 (doi:10.1038/hdy.2015.104) and Chikhi et al. 2018 (doi:10.1038/s41437-017-0005-6) show that structure alone can produce declines and rises, so the paper's size reading of the human curve is one of several; Hilgers et al. 2025 (doi:10.1016/j.cub.2024.09.028) show that the default pattern used here (four youngest bands in one value) can create a false recent peak; Sellinger 2021 (doi:10.1111/1755-0998.13416) found that more than 10% spurious SNPs strongly over-estimate recent size; Li and Durbin tested only 10%; Schiffels and Durbin 2014 (doi:10.1038/ng.3015) rescale with 1.25e-8, half the rate used here, which doubles all times.

---

## 1. Runs of homozygosity, inbreeding and identity-by-descent masking

<hr class="entry-sep" id="src-2">

### Gray wolves and dogs: ROH removal in the Chinese wolf

The authors took six wolf, dog and jackal genomes and asked whether long stretches of identical DNA (runs of homozygosity, ROH), seen mainly in the Chinese wolf, bend the PSMC curve. They reran PSMC with 43 such regions removed and the curves did not change. For one genome run through PSMC this says that mild inbreeding of this kind did not distort the ancient part of the curve.

- **Source:** Freedman AH, Gronau I, Schweizer RM, Ortega-Del Vecchyo D, Han E, Silva PM, ... Novembre J (2014). Genome sequencing highlights the dynamic early history of dogs. *PLoS Genetics* 10:e1004016. [doi:10.1371/journal.pgen.1004016](https://doi.org/10.1371/journal.pgen.1004016)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** six canid genomes (three gray wolves *Canis lupus*, Basenji and Dingo dogs *Canis familiaris*, golden jackal *Canis aureus*); pairwise sequentially Markovian coalescent (PSMC).
- **Tested:** Whether long runs of homozygosity (ROH), seen mainly in the Chinese wolf and called with PLINK, bias the PSMC effective population size (Ne) trajectories; PSMC was rerun with 43 ROH regions excluded.
- **Found:** The trajectories with and without the ROH regions were the same; the authors conclude the Chinese wolf's inbreeding is too weak to bias ancestral inference.
  > "Second, we tested the sensitivity of the methods to long runs of homozygosity (RoH), as the Chinese wolf sample evidenced several runs (see Text S5.6). ... As can be seen in Figure S8.2.2, the estimated trajectories are not affected by the removal of the RoH regions. This implies that the degree of inbreeding in the Chinese wolf is not large enough to bias the inference of ancestral demographic events estimated by the PSMC method." — Text S8, section S8.2.2 "Validation"
  > "Ne trajectories of 6 canid lineages reconstructed using the PSMC method of Li and Durbin [3], using all the genomic information that passed our quality filters (dashed lines) and excluding 43 regions with runs of homozygosity (solid lines)." — Text S8, legend of Figure S8.2.2
- **Access:** full text (PMC3894170) plus supplementary Text S8 (journal file pgen.1004016.s027.pdf)

</details>

**Weaknesses and contradictions:** Authors conclude that the wolf's inbreeding is not large enough to bias PSMC, and the page notes inbreeding was mild in the wolf (page: Found line; closing section), so strongly inbred genomes are not covered. The curves are in a supplementary figure (Figure S8.2.2) that is known here only through its legend (page: Access line). No random mask of equal size was used as control (page: Gaps item 5). Differs from Árnason 2023 (doi:10.7554/eLife.80781), where an ROH-linked recent crash appeared with SMC++; the method differs (PSMC here).

<hr class="entry-sep" id="src-3">

### 38 bird species: ROH masked in threatened and domestic species

One genome from each of 38 bird species, including endangered and domestic ones, was run through PSMC after long ROH were masked as missing data. The curves stayed the same. The authors read this as showing that enough variable sequence remained to follow population history; it is a direct check for anyone worried that inbreeding ruins a single-genome PSMC curve.

- **Source:** Nadachowska-Brzyska K, Li C, Smeds L, Zhang G, Ellegren H (2015). Temporal dynamics of avian populations during Pleistocene revealed by whole-genome sequences. *Current Biology* 25:1375-1380. [doi:10.1016/j.cub.2015.03.047](https://doi.org/10.1016/j.cub.2015.03.047)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** one genome each of 38 bird species, including species on the International Union for Conservation of Nature (IUCN) Red List (e.g. crested ibis *Nipponia nippon*) and two domestic species (Pekin duck, domestic pigeon); PSMC.
- **Tested:** Whether recent bottlenecks and inbreeding change ancestral PSMC curves, by masking long ROH as missing data and rerunning PSMC.
- **Found:** Removing the ROH regions did not change the PSMC trajectories, in threatened or domestic species.
  > "Recent and drastic bottlenecks, and associated severe inbreeding, can lower PSMC-based N e estimates in recent times and erase information about ancient N e dynamics. To test whether recent population size changes in endangered species affected inference of ancestral N e dynamics, we identified and masked as missing data long runs of homozygosity (RoH). The estimated N e trajectories were not affected by the removal of the RoH regions ( Figure S2 ), indicating that sufficiently divergent segments were present in the analyzed genomes and that inference about N e dynamics over time was still possible." — Results and Discussion, "Population Trends of Threatened Species"; Figure S2
  > "As in the case of IUCN Red List species, estimated N e trajectories were not affected by the removal of the RoH regions in these species ( Figure S2 )." — same section (domestic species)
- **Access:** full text (PMC4446789); supplementary Figure S2 not opened

</details>

**Weaknesses and contradictions:** Results are shown in Figure S2, which was not opened (page: Access line). PSMC only, one genome per species (page: Data line). No random-mask control of equal size (page: Gaps item 5).

<hr class="entry-sep" id="src-4">

### Collared flycatcher: IBD/ROH filtering at 5, 10 and 20 kb

Using the recently founded Baltic island collared flycatcher population, the authors removed stretches of identical-by-descent DNA (IBD, longer than 10 kb, and also 5 kb and 20 kb) and reran PSMC. The curves changed essentially not at all at any threshold. This suggests founder inbreeding in a young population did not distort PSMC here.

- **Source:** Nadachowska-Brzyska K, Burri R, Smeds L, Ellegren H (2016). PSMC analysis of effective population sizes in molecular ecology and its application to black-and-white *Ficedula* flycatchers. *Molecular Ecology* 25:1058-1072. [doi:10.1111/mec.13540](https://doi.org/10.1111/mec.13540)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** nearly 200 resequenced genomes of four *Ficedula* species; the test used collared flycatchers (*Ficedula albicollis*) of the recently founded Baltic Sea island population; PSMC.
- **Tested:** Whether founder inbreeding affects PSMC, by filtering identity-by-descent (IBD) regions (runs of consecutive homozygous SNPs) longer than 10 kb, and also 5 kb and 20 kb.
- **Found:** Filtering had essentially no effect at any of the three thresholds.
  > "To exclude that inbreeding in connection with founding of these island populations affected PSMC estimates, we filtered identity‐by‐descent (IBD) regions larger than 10 kb, that is regions with runs of homozygosity (runs of consecutive homozygous SNPs) in individual birds. However, this had essentially no effect on the PSMC curves (Fig. S12, Supporting information; thresholds of 5 kb and 20 kb had similarly no effect)." — Results (PSMC of collared flycatcher populations); Fig. S12
- **Access:** full text (PMC4793928); Fig. S12 not opened

</details>

**Weaknesses and contradictions:** Result is in Fig. S12, which was not opened (page: Access line). One island population and PSMC only (page: Data line). No random-mask control (page: Gaps item 5).

<hr class="entry-sep" id="src-5">

### Puma: PSMC on ROH-free regions only

Ten puma genomes, including inbred North American animals with long ROH, were analysed with PSMC on the whole genome and on the ROH-free regions only. The authors report no considerable difference. It is another case where removing ROH did not change a PSMC curve, though the comparison is shown in a supplementary figure.

- **Source:** Saremi NF, Supple MA, Byrne A, Cahill JA, Coutinho LL, Dalén L, ... Shapiro B (2019). Puma genomes from North and South America provide insights into the genomic consequences of inbreeding. *Nature Communications* 10:4769. [doi:10.1038/s41467-019-12741-1](https://doi.org/10.1038/s41467-019-12741-1)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** ten puma (*Puma concolor*) genomes, including inbred North American individuals (e.g. Florida panther) with long ROH; PSMC.
- **Tested:** Whether PSMC run only on outbred regions (regions without ROH) differs from PSMC on the full genome.
- **Found:** No considerable difference from the full-genome results.
  > "We also ran the PSMC tool on outbred regions of the genome, identified by being void of ROH, and saw no considerable difference from the full genome results (Supplementary Methods and Supplementary Fig. 6)." — Methods (PSMC paragraph); Supplementary Fig. 6
- **Access:** full text (PMC6800433); Supplementary Methods and Supplementary Fig. 6 not opened

</details>

**Weaknesses and contradictions:** Supplementary Methods and Supplementary Fig. 6 were not opened (page: Access line). PSMC only (page: Data line). No random-mask control (page: Gaps item 5).

<hr class="entry-sep" id="src-6">

### Long-tailed duck and velvet scoter: ROH-masked PSMC in the most inbred individuals

The authors rerun PSMC with ROH masked for the three most inbred individuals of each of two sea duck species. Masked and unmasked results were virtually indistinguishable. Inbreeding was mild (no ROH over 4 Mb), so this does not show what happens with strong inbreeding.

- **Source:** Cádiz MI, Tengstedt ANB, Sørensen IH, Pedersen ES, Fox AD, Hansen MM (2024). Demographic history and inbreeding in two declining sea duck species inferred from whole-genome sequence data. *Evolutionary Applications* 17:e70008. [doi:10.1111/eva.70008](https://doi.org/10.1111/eva.70008)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** long-tailed duck (*Clangula hyemalis*) and velvet scoter (*Melanitta fusca*), 15 resequenced individuals each, fragmented draft assemblies; inbreeding coefficient from ROH (F_ROH) 0-0.063; PSMC (MSMC2 and Stairway Plot 2 also run, but the masking test was PSMC only).
- **Tested:** PSMC rerun with ROH masked for the three individuals per species with the highest F_ROH.
- **Found:** Masked and unmasked results were virtually indistinguishable (note: no ROH longer than 4 Mb in either species, so inbreeding was mild).
  > "Long ROH could potentially bias PSMC‐like analyses. We did not observe ROH longer than 4 Mb in either species (see below), but nevertheless redid PSMC analyses with masked ROH for the three individuals in each species showing the highest F ROH. As shown in Figure S3, the results with and without masking of ROH were virtually indistinguishable." — Results; Figure S3
- **Access:** full text (PMC11386304); Figure S3 not opened

</details>

**Weaknesses and contradictions:** No ROH longer than 4 Mb in either species, so inbreeding was mild (page: Found line). Figure S3 not opened (page: Access line). The masking test was PSMC only, on fragmented draft assemblies (page: Data line). No random-mask control (page: Gaps item 5).

<hr class="entry-sep" id="src-7">

### Atlantic cod: SMC++ recent "crash" with default settings versus ROH treated as missing

Atlantic cod genomes were analysed with SMC++ with default settings and with ROH treated as missing data (--missing-cutoff 10). With default settings SMC++ sometimes showed a recent population crash on single chromosomes, which the authors attribute to ROH rather than real history. For SMC++ users this is the one published case suggesting long homozygous stretches can create a false recent crash.

- **Source:** Árnason E, Koskela J, Halldórsdóttir K, Eldon B (2023). Sweepstakes reproductive success via pervasive and recurrent selective sweeps. *eLife* 12:e80781. [doi:10.7554/eLife.80781](https://doi.org/10.7554/eLife.80781)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Atlantic cod (*Gadus morhua*) whole genomes, South/south-east Iceland population; SMC++ run with default values and with `--missing-cutoff 10` (ROH treated as missing data); Stairway Plot also run.
- **Tested:** SMC++ population size history with default settings versus with runs of homozygosity treated as missing.
- **Found:** With default settings SMC++ showed, in some cases, an apparent recent population crash that was chromosome-specific; the authors attribute it to ROH on some chromosomes (for example centromeric regions), not to demography. The paper does not state in words how the `--missing-cutoff` run differed; the comparison is shown only in the figure panels (c) and (d).
  > "To treat runs of homozygosity, which may represent centromeric regions, as missing, we set the flag --missing-cutoff 10 in smc++ runs." — Methods/Appendix (smc++)
  > "In some cases, an apparent population crash in recent times (Appendix 6—figure 11c), which is chromosome specific, is an exception to this. Demography produces genome-wide effects and, thus, this is likely a peculiarity of runs of homozygosity of some chromosomes (such as centromeric regions, for example) and does not reflect historical size changes of the population." — Appendix 6
  > "smc++ run with default values (c) and treating runs of homozygosity as missing with the --missing-cutoff 10 flag (smcpp-noc-sharp) (d)." — Appendix 6—figure 11 legend
- **Access:** full text (PMC9940914); figure panels not viewed

</details>

**Weaknesses and contradictions:** The paper does not say in words how the --missing-cutoff run differed; it is only in figure panels (c) and (d), which were not viewed (page: Found and Access lines). The ROH explanation is the authors' own 'likely' reading (page: quote). Differs from the PSMC ROH-masking entries (e.g. Freedman 2014, doi:10.1371/journal.pgen.1004016), where masking changed nothing; the method differs. The SMC++ README says long ROH are also 'informative about recent demography' (page: Leads section).

---

## 2. Missing data, coverage, filtering, genotype caller, reference and assembly

<hr class="entry-sep" id="src-8">

### Collared and pied flycatchers: coverage, per-site depth filter, missing data

The authors varied the per-site read-depth filter, the average coverage and the share of missing data for flycatcher genomes and watched how the PSMC curve moved. Stricter filters raised the population size estimate by about 30 percent, and curves only agreed from about 18x coverage and under 25 percent missing data. For one genome this is the practical rule: low coverage changes the curve, not just its noise.

- **Source:** Nadachowska-Brzyska K, Burri R, Smeds L, Ellegren H (2016). PSMC analysis of effective population sizes in molecular ecology and its application to black-and-white *Ficedula* flycatchers. *Molecular Ecology* 25:1058-1072. [doi:10.1111/mec.13540](https://doi.org/10.1111/mec.13540)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Resequenced genomes of collared flycatcher (*Ficedula albicollis*) and pied flycatcher (*F. hypoleuca*) individuals with mean genome-wide coverage 7x-29x (one Baltic collared flycatcher population, n = 19, used for the filter test); PSMC (Pairwise Sequentially Markovian Coalescent) on samtools consensus sequences.
- **Tested:** How the per-site read-depth filter (none, one-third of mean, at least 6, at least 10), mean genome-wide coverage and the percentage of missing data change the PSMC curve.
- **Found:** Stricter per-site filters raised Ne estimates (about 30% on average) and shifted the curve toward recent times; at mean coverage of 10x or less, weak filters gave nearly flat curves. Maximum Ne correlated positively with coverage and negatively with missing data; curves converged only at mean coverage of 18x or more and under 25% missing data.
  > "Overall, the shape of the Ne curve was not strongly affected by varying the filtering criteria for individuals with high (≥20X) mean genome coverage. However, Ne estimates increased with increased filter level, with estimates on average ≈30% higher at a filter of ≥10 than when no filter was used" — Results and Discussion
  > "A filter of one-third of the mean coverage or less in individuals with a mean genome coverage ≤10X produced nearly flat lines without signals of population-size changes, while expansions and contractions were visible with a stringent filter of 10 (Fig. 2B)." — Results and Discussion
  > "Individual Ne curves did not converge until a mean genome coverage of ≥18X." — Results and Discussion
  > "For individuals where the amount of missing data was less than 25%, Ne curves were essentially identical (Fig. 3)." — Results and Discussion
- **Access:** full text (PMC4793928)

</details>

**Weaknesses and contradictions:** Filter test used one Baltic collared flycatcher population, n = 19 (page: Data line); real data, so the true history is unknown. Differs from Sellinger 2021 (doi:10.1111/1755-0998.13416): in simulations randomly missing SNPs had no effect in the far past and only a mild effect in recent time, while here missing data and low coverage changed the curve; the design differs (simulation versus real data).

<hr class="entry-sep" id="src-9">

### Human genomes (PSMC original paper): simulated SNP errors, missing heterozygotes, low coverage

In the original PSMC paper, the authors added errors to simulated data and looked at human genomes of 9x to 40x coverage. A uniform rate of SNP errors did not change the main result, and the low-coverage genome had too few heterozygotes, which they correct by adjusting the mutation rate. This is the starting point for knowing how coverage bias enters a PSMC run.

- **Source:** Li H, Durbin R (2011). Inference of human population history from individual whole-genome sequences. *Nature* 475:493-496. [doi:10.1038/nature10231](https://doi.org/10.1038/nature10231)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Coalescent simulations (ms) with added ascertainment errors, variable mutation rate and hotspots; six human diploid genomes of 9x-40x coverage (Table 1); PSMC.
- **Tested:** Whether a uniform rate of SNP ascertainment errors changes the PSMC result, and how missing heterozygotes (from low coverage) are handled.
- **Found:** In the main text, uniform ascertainment errors did not change the qualitative result. The low-coverage genome (9x) had underestimated heterozygosity, which the authors correct by adjusting the mutation rate in scaling; in Fig. 3a fractions of heterozygotes (5%, 10%, 29%) are assumed missing in three genomes. Supplement 1.2 (Fig. S2): 10% random false heterozygous sites moved the curve older and higher and raised the recent size; 10% random missing heterozygous sites moved it toward the present, and lowering the mutation rate by 10% put it back. Full story in section 0.
  > "A uniform rate of SNP ascertainment errors does not change our qualitative results, either (Figure S2)." — Results
  > "The relatively lower coverage for EUR1.A leads to higher sampling bias at heterozygotes, which leads to underestimated heterozygosity but can be corrected by adjusting the neutral mutation rate in scaling (Supplementary Section S1.2)." — Table 1 legend
  > "5%, 10% and 29% of heterozygotes are assumed to be missing in CHN.A, KOR.A and EUR1.A, respectively." — Figure 3 legend
  > "...our method may also be subject to artifacts in this region due to regions of balancing selection or clustered false heterozygotes related to segmental duplications (Figure S3)." — Results
- **Access:** full text, main text (PMC3154645) and Supplementary Information (Europe PMC, NIHMS36009), read 2026-12-04

</details>

**Weaknesses and contradictions:** Only one error level (10%) of uniformly scattered errors was tested (supplement 1.2). Differs from Sellinger 2021 (doi:10.1111/1755-0998.13416), where more than 10% spurious SNPs strongly over-estimated recent size, and from Rogers and Slatkin 2017 (doi:10.1371/journal.pgen.1006601), where low-quality genomes with false heterozygotes gave abnormal PSMC; Li and Durbin tested only 10%, the level where Sellinger's effect begins, so the two do not directly conflict. Li and Durbin say variable mutation rate and hotspots left PSMC close to the truth, whereas Sellinger 2021 found a mutation-rate change between scaffolds gave poor estimates (see the heterogeneity entry, section 7).

<hr class="entry-sep" id="src-10">

### Tasmanian devil: assembly quality and genotype caller (PSMC, MSMC, SMC++)

Twelve Tasmanian devils were mapped to an old fragmented reference and a new one, and simulated genomes were cut into many pieces, then PSMC, MSMC, SMC++ and Stairway Plot were run. Estimates matched at intermediate times but differed strongly toward the present (about 10-fold for PSMC, about 30-fold for MSMC); in simulations PSMC and MSMC became biased upward in recent times from about 5,000 fragments. If your assembly is fragmented, expect the recent end of the curve to be the part that moves.

- **Source:** Patton AH, Margres MJ, Stahlke AR, et al. (2019). Contemporary demographic reconstruction methods are robust to genome assembly quality: a case study in Tasmanian devils. *Molecular Biology and Evolution* 36:2906-2921. [doi:10.1093/molbev/msz191](https://doi.org/10.1093/molbev/msz191)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** 12 resequenced Tasmanian devils (*Sarcophilus harrisii*) mapped to the 2012 (fragmented) and the new 2019 reference assembly; PSMC, MSMC (Multiple Sequentially Markovian Coalescent), SMC++ and Stairway Plot; plus simulated genomes (MaCS, 12 genomes of six 2.88 Mb chromosomes) fragmented into 96 to 9,996 pieces; one sample genotyped with both samtools and GATK.
- **Tested:** Whether estimates change with assembly contiguity (empirical and simulated) and whether the genotype caller matters.
- **Found:** Estimates from the two assemblies agreed at intermediate times but diverged strongly toward the present (about 10-fold for PSMC, about 30-fold for MSMC). In simulations all SMC methods were broadly robust, but PSMC and MSMC were upwardly biased in recent times from about 5,000 fragments; MSMC also gave spurious ancient fluctuations; SMC++ showed the least systematic relation to fragmentation. GATK versus samtools genotyping gave qualitatively similar PSMC curves.
  > "PSMC results were similar among those obtained using resequenced samples aligned to each assembly from the most ancient estimates until ∼500 ybp (166 gbp), at which point estimates diverged dramatically (10-fold difference: fig. 2B and supplementary fig. S3, Supplementary Material online). MSMC follows a similar pattern, although the most recent (<∼500 ya, 166 gbp) estimates were also greatly divergent among assemblies (30-fold differences" — Results
  > "Population size inferences by PSMC toward the present (∼333–166 generations ago) become upwardly biased as the degree of fragmentation increases (figs. 3A and 4). The upward bias of recent estimates is most notable beginning at ∼5,000 fragments and becomes worse at ∼10,000 fragments." — Results
  > "SMC++ exhibits the least systematic relationship between degree of fragmentation and proportional error (figs. 3C and 4)." — Results
  > "Results were qualitatively similar and thus not discussed further." — Materials and Methods (GATK versus samtools test for PSMC)
- **Access:** full text (PMC6878949)

</details>

**Weaknesses and contradictions:** The page describes this study's simulated genomes differently in the section 5 entry (six 480 Mb chromosomes cut into 100 to 10,000 pieces) than here (six 2.88 Mb chromosomes, 96 to 9,996 pieces); the two descriptions are not reconciled on the page. The abstract calls each method 'robust to assembly quality ... up to 5,000 scaffolds', whereas this entry records PSMC and MSMC upward bias from about 5,000 fragments. The genotype-caller comparison used one sample and the authors did not discuss it further (page: Found line, quote). Differs from Gower 2018 (doi:10.1101/382036), where msmc was unreliable on scaffolds shorter than 1 Mb.

<hr class="entry-sep" id="src-11">

### Simulated genomes cut into short scaffolds (PSMC versus MSMC)

Simulated genomes were cut into scaffolds from 100 Mb down to 10 kb and run through psmc and msmc. psmc stayed accurate down to 100 kb scaffolds, msmc only down to 1 Mb, because msmc discards homozygous stretches at scaffold ends. If your assembly has short scaffolds this is a size limit for MSMC but a gentler one for PSMC.

- **Source:** Gower G, Tuke J, Rohrlach A, Soubrier J, Llamas B, Bean N, Cooper A (2018). Population size history from short genomic scaffolds: how short is too short? bioRxiv (preprint). [doi:10.1101/382036](https://doi.org/10.1101/382036)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Simulated diploid genomes (constant size, bottleneck, recovery) cut into scaffolds of 100 Mb down to 10 kb, plus one human chromosome; psmc (PSMC) and msmc (PSMC').
- **Tested:** Minimum scaffold length at which PSMC and PSMC' stay accurate.
- **Found:** psmc was accurate down to 100 kb scaffolds, msmc only to 1 Mb; the authors trace this to msmc discarding homozygous tracts at scaffold ends.
  > "Simulations with scaffolds from 100 Mb to 10 kb revealed that psmc maintains high accuracy down to lengths of 100 kb, while msmc is accurate down to 1 Mb. The discrepancy is not due to differing models, but stems from an implementation detail of msmc—homozygous tracts at the ends of scaffolds are discarded, making msmc unreliable for low contiguity genomes." — Abstract
- **Access:** abstract only (preprint; bioRxiv full text not retrievable here)

</details>

**Weaknesses and contradictions:** Preprint; abstract only, the bioRxiv full text could not be retrieved (page: Access line). Simulations only (page: Data line). Differs from Patton 2019 (doi:10.1093/molbev/msz191, section 5 entry), which reports all methods robust to fragmentation; the designs differ (scaffold length versus number of pieces).

<hr class="entry-sep" id="src-12">

### Beluga and rowi kiwi: mapping to references of increasing phylogenetic distance

Short reads of a beluga and a rowi kiwi were mapped to reference genomes of increasing evolutionary distance and PSMC was run each time. The effect on PSMC was not pronounced until the reference was more than 3% diverged, but heterozygosity estimates drifted with any distance and ROH were lost with any non-conspecific reference. For a single genome this means the choice of reference can change both heterozygosity and the curve.

- **Source:** Prasad A, Lorenzen ED, Westbury MV (2021). Evaluating the role of reference-genome phylogenetic distance on evolutionary inference. bioRxiv (preprint). [doi:10.1101/2021.03.03.433733](https://doi.org/10.1101/2021.03.03.433733)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Short-read data of beluga (*Delphinapterus leucas*) and rowi kiwi (*Apteryx rowi*) mapped to assemblies from conspecific to more than 7% genome-wide divergence, plus cross-species scaffolded assemblies; PSMC.
- **Tested:** Whether the divergence of the reference genome changes PSMC trajectories and heterozygosity.
- **Found:** PSMC was affected, but only noticeably when the reference was more than 3% divergent; heterozygosity estimates deviated progressively and runs of homozygosity were lost with any non-conspecific reference.
  > "We show that while reference genome phylogenetic distance has an impact on demographic analyses, it is not pronounced until using a reference genome with >3% divergence from the target species." — Abstract
  > "As for genetic diversity estimates, we find that increased phylogenetic distance has a pronounced impact; heterozygosity estimates deviate incrementally as phylogenetic distance increases. Moreover, runs of homozygosity are removed when mapping to any non-conspecific assembly." — Abstract
- **Access:** abstract only (preprint; the published-journal version was not opened)
- **Added 2026-12-04:** Journal version: Prasad A, Lorenzen ED, Westbury MV (2022), *Molecular Ecology Resources*, [doi:10.1111/1755-0998.13457](https://doi.org/10.1111/1755-0998.13457) (DOI checked against Crossref by the 2026-12-04 survey; the survey read the bioRxiv preprint full text, not the journal version). Extra detail from the preprint text: 12 cetacean and 8 paleognath references of increasing distance were used, plus cross-species scaffolded assemblies as references. For the rowi kiwi, PSMC was strongly different with distant references; scaffolding against another species rescued the kiwi result but not the beluga one (fragmented assembly).
  > "the PSMC results of the rowi kiwi were vastly different when mapping to phylogenetic distant references" — Results, Rowi kiwi (preprint)
  > "This suggests that contiguity may not influence the pattern as much as the scale, and may still be useful for investigating relative changes in Ne rather than absolute values of Ne itself" — Discussion (preprint)

</details>

**Weaknesses and contradictions:** Preprint, abstract only; the journal version was not opened (page: Access line), and the 2026-12-04 survey read the preprint text, not the journal version (page: Added line). Only two vertebrate species, short reads, PSMC only; no test for MSMC2 or SMC++ (page: Gaps item 1). The abstract says PSMC is not much affected below 3% divergence, while the kiwi Results quote says PSMC was 'vastly different' with distant references; the page does not give the divergence of those kiwi references.

<hr class="entry-sep" id="src-13">

### Divergence-time (hPSMC) inference with low-coverage, unphased genomes

Using simulations with known histories and real great ape and bear data, the authors ran PSMC on artificial hybrid genomes (hPSMC) to find when gene flow between two populations ended. They report this works even with low coverage and without phased data. The page holds only the abstract, so details such as coverage limits are not recorded.

- **Source:** Cahill JA, Soares AER, Green RE, Shapiro B (2016). Inferring species divergence times using pairwise sequential Markovian coalescent modelling and low-coverage genomic data. *Philosophical Transactions of the Royal Society B* 371:20150138. [doi:10.1098/rstb.2015.0138](https://doi.org/10.1098/rstb.2015.0138)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Simulations with known histories, great apes and bears (*Ursus*); PSMC on artificial hybrid genomes (hPSMC).
- **Tested:** Whether the end of gene flow can still be detected without high coverage or phased data.
- **Found:** The abstract reports that it can; no coverage thresholds are given in the abstract.
  > "We show that, even without high coverage or phased input data, PSMC can detect the end of significant gene flow between populations by comparing the PSMC output from artificial hybrids to the output of simulations with known demographic histories." — Abstract
- **Access:** abstract only (PMC returned no full text)

</details>

**Weaknesses and contradictions:** Abstract only; PMC returned no full text (page: Access line). No coverage thresholds in the abstract (page: Found line).

<hr class="entry-sep" id="src-14">

### MSMC: unphased sites must not leave artificial homozygous blocks

This study tests how MSMC handles unphased sites, switch errors and missing data in simulations and in 34 human genomes. Population size estimates from unphased data stay fairly accurate, but cross-coalescence (split-time) estimates need phased data. Blocks of homozygous calls next to an unphased heterozygous site are set to missing, because otherwise they look like long recent shared segments.

- **Source:** Schiffels S, Durbin R (2014). Inferring human population size and separation history from multiple genome sequences. *Nature Genetics* 46:919-925. [doi:10.1038/ng.3015](https://doi.org/10.1038/ng.3015)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Simulated data and 34 human genomes (Complete Genomics); MSMC and PSMC' (two-haplotype MSMC).
- **Tested:** Effect of unphased sites, switch errors and missing-data marking on population-size and cross-coalescence estimates.
- **Found:** Population-size estimates from unphased data stay fairly accurate (biased at both ends of the time range); cross-coalescence estimates need phased data. Blocks of homozygous calls ending at an unphased heterozygous site were set to missing to avoid false long identical-by-descent tracts.
  > "As shown in Supplementary Figure 5, population size estimates based on unphased data are still relatively accurate, although with biases at the two ends of the analyzed time range. Relative cross coalescence rate estimation based on partially or fully unphased data is less accurate and more biased in the distant past." — Results, Testing the performance of MSMC with simulated data
  > "In order to remove unphased sites in an unbiased way, we also removed all blocks of homozygous calls which end in an unphased heterozygous site, marking them as missing data. This is necessary because otherwise the removal of unphased sites would generate long segments of homozygous calls which are interpreted as long IBD segments of very recent tMRCA." — Online Methods, Phasing
- **Access:** full text (PMC4116295); supplementary figures not opened

</details>

**Weaknesses and contradictions:** Supplementary figures were not opened (page: Access line). Same study as the section 7 entry (Schiffels and Durbin: unphased data and switch errors); the page describes two ways of handling unphased sites (setting homozygous blocks missing here; including unphased sites as multiple observations in the section 7 entry quote) and does not say which is recommended.

<hr class="entry-sep" id="src-15">

### Human, gray wolf and cattle: downsampling and false-negative-rate correction

The authors downsampled 20x genomes of humans, wolves and cattle to 5x-15x and tested a correction for missed heterozygotes in PSMC. The correction worked well at 8x-15x and failed at 5x, and the best correction depended on coverage and was not transferable between populations. For low-coverage single genomes it shows the distortion can be partly repaired, not removed.

- **Source:** Iglesias-Santos F, Nieto A, Casillas S, Barbadilla A, Sarabia C (2026). PSMC-FAC: automated optimization of false-negative rate corrections for low-coverage PSMC-based demographic inference. *Biology* 15:631. [doi:10.3390/biology15080631](https://doi.org/10.3390/biology15080631)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** High-coverage (20x) genomes of humans (*Homo sapiens*), European gray wolves (*Canis lupus*) and cattle (*Bos taurus*) downsampled to 5x-15x; PSMC with false-negative-rate (FNR) correction.
- **Tested:** How much of the low-coverage PSMC distortion can be repaired by an FNR correction chosen against the high-coverage curve.
- **Found:** Corrections worked well at 8x-15x and failed to fully compensate at 5x; the optimal FNR depended on coverage in a regular way within a population but was not transferable between populations. The authors also state that the method reproduces artefacts of the reference curve. (A recent paper; not yet independently replicated.)
  > "At low coverage (e.g., 5×), error rates remain substantial and FNR correction cannot fully compensate for stochastic loss of information. In contrast, between approximately 8× and 15× coverage, corrected trajectories converge closely toward high-coverage references" — Discussion
  > "PSMC-FAC optimizes trajectory similarity rather than recovering true demography." — Discussion
- **Access:** full text (PMC13113865)

</details>

**Weaknesses and contradictions:** Recent paper, not yet independently replicated (page: Found line). The authors state the method optimizes similarity to the reference curve 'rather than recovering true demography' (page: quote). Differs from Nadachowska-Brzyska 2016 (doi:10.1111/mec.13540), where curves converged only from about 18x; here corrected curves converge at 8x-15x.

<hr class="entry-sep" id="src-16">

### Repeat masking by class: *Populus trichocarpa* and human

The authors masked repeats found by RepeatMasker, all together and class by class, in poplar and human genomes and compared the PSMC, MSMC, SMC++ and Stairway Plot results. Masked poplar data gave lower Ne in the distant past and higher in recent times; masked human data gave lower Ne at all times. So repeat masking is not neutral for a demographic curve.

- **Source:** Patil AB, Vijay N (2021). Repetitive genomic regions and the inference of demographic history. *Heredity* 127:151-166. [doi:10.1038/s41437-021-00443-8](https://doi.org/10.1038/s41437-021-00443-8)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** *Populus trichocarpa* (poplar) and human genomes; PSMC, MSMC, SMC++ and Stairway Plot.
- **Tested:** Whether masking repeats with RepeatMasker (all repeats, and each repeat class separately) changes the inferred Ne history.
- **Found:** Masked poplar data gave lower Ne in the distant past and higher Ne in recent times; masked human data gave lower Ne at all times. The effect depended on repeat class (LTR-Gypsy and Copia polymorphisms are reliable). There was a weak negative correlation between the repeat abundance of a time interval and its Ne. The survey records only masked versus unmasked comparisons, not random masks of equal size.
  > "masking of repeat regions leads to lower estimates of effective population size (Ne) in the distant past in contrast to an increase in Ne estimates in recent times" — Abstract
- **Access:** abstract only (Europe PMC); the full text was not read

</details>

**Weaknesses and contradictions:** Abstract only; full text not read (page: Access line). Only masked versus unmasked was compared, not random masks of equal size (page: Found line; Gaps item 5). Differs from Sellinger 2021 (doi:10.1111/1755-0998.13416, transposable-element entry), where in simulation removing TE-affected sequence caused no bias; real data versus simulation, and the quoted result there is for eSMC.

<hr class="entry-sep" id="src-17">

### Simulated false SNPs and missing SNPs (eSMC, MSMC, MSMC2, SMC++)

In simulations, the authors added 10% false SNPs or removed SNPs at random, and watched eSMC, MSMC, MSMC2 and SMC++. More than 10% false SNPs strongly over-estimated recent population size; randomly missing SNPs hardly mattered in the far past and only mildly in recent time. For one genome it argues that false variant calls hurt more than missing ones.

- **Source:** Sellinger T, Abu Awad D, Tellier A (2021). Limits and convergence properties of the sequentially Markovian coalescent. *Molecular Ecology Resources*. [doi:10.1111/1755-0998.13416](https://doi.org/10.1111/1755-0998.13416) (preprint: [doi:10.1101/2020.07.23.217091](https://doi.org/10.1101/2020.07.23.217091))

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** simulations; the methods compared were eSMC, MSMC, MSMC2 and SMC++.
- **Tested:** Adding 10% spurious SNPs (as with no quality filtering) versus removing SNPs at random.
- **Found:** More than 10% spurious SNPs gave a strong over-estimate of population size in recent time; randomly missing SNPs had no effect in the far past and only a mild effect in recent time.
  > "having more than 10% of spurious SNPs (e.g. no quality filtering) can lead to a strong over-estimation of population size in recent time but that missing SNPs have no effects on inferences in the far past and only mild effects on inferences of recent time" — Results
- **Access:** full text of the bioRxiv v2 preprint (10.1101/2020.07.23.217091); the journal version was not read, so check the wording against it before quoting

</details>

**Weaknesses and contradictions:** Simulations only (page: Data line). Journal version not read; wording must be checked against it before quoting (page: Access line). Differs from Nadachowska-Brzyska 2016 (doi:10.1111/mec.13540), where real flycatcher data with more missing data and lower coverage shifted or flattened curves.

<hr class="entry-sep" id="src-18">

### Simulated removal of transposable-element sequence (eSMC)

Simulations with transposable-element (TE) insertions were run with eSMC, comparing TEs left in with TE sequence removed. Removing TE-affected sequence did not bias the inferred history, but the mutation-rate parameter theta was over-estimated, more so the more sequence was removed. This speaks to whether masking TEs is safe for the shape of a curve.

- **Source:** Sellinger T, Abu Awad D, Tellier A (2021), as in the previous entry. [doi:10.1111/1755-0998.13416](https://doi.org/10.1111/1755-0998.13416) (preprint: [doi:10.1101/2020.07.23.217091](https://doi.org/10.1101/2020.07.23.217091))

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** simulations with transposable-element (TE) insertions; the quoted result is for eSMC.
- **Tested:** TE insertions left unmasked versus unmapped or removed from the data.
- **Found:** Removing TE-affected sequence caused no bias in the inferred demography, but the mutation-rate parameter theta was over-estimated, more so the more sequence was removed.
  > "If TEs are unmapped/removed from the data set, there does not appear to be any bias in the estimated demographic history when using eSMC" — Results
- **Access:** full text of the bioRxiv v2 preprint; the journal version was not read

</details>

**Weaknesses and contradictions:** Simulations only; the quoted result is for eSMC alone; journal version not read (page: Data and Access lines). Differs from Patil and Vijay 2021 (doi:10.1038/s41437-021-00443-8), where masking repeats in real genomes changed Ne in PSMC, MSMC, SMC++ and Stairway Plot.

<hr class="entry-sep" id="src-19">

### Woolly mammoth: false heterozygous calls and strand support of SNPs

This is not a designed test. The authors noticed that two low-quality woolly mammoth genomes had many more heterozygous sites (30-38 per 10 kb against 11-14), odd PSMC curves and SNPs with one-sided read support. It is a warning sign for false heterozygous calls in an old or error-prone genome.

- **Source:** Rogers RL, Slatkin M (2017). Excess of genomic defects in a woolly mammoth on Wrangel island. *PLoS Genetics* 13:e1006601. [doi:10.1371/journal.pgen.1006601](https://doi.org/10.1371/journal.pgen.1006601)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** woolly mammoth genomes; PSMC, heterozygosity, and the strand support (read direction) of SNPs.
- **Tested:** Not a designed test of PSMC; the authors checked whether SNP calls have symmetrical read support on the two strands, as a check on low-quality genomes.
- **Found:** Two low-quality genomes had 30-38 heterozygous sites per 10 kb, against 11-14 in clean ones, and also abnormal PSMC results and many SNPs with asymmetrical read support.
  > "These sequences display abnormal PSMC results (Figure S4), high heterozygosity (Figure S5), and many SNPs with asymmetrical read support (Figure S6)" — Results
- **Access:** arXiv preprint text (arXiv:1606.06336), searched for the PSMC passages only; the journal version was not read

</details>

**Weaknesses and contradictions:** Not a designed test of PSMC (page: Tested line). Text from the arXiv preprint, searched for the PSMC passages only; journal version not read (page: Access line). The figures (S4-S6) are not described in words on the page.

---

## 3. Population structure, the IICR and gene flow

<hr class="entry-sep" id="src-20">

### Mazet et al.: IICR and PSMC under an n-island model

The authors simulated two-genome samples from an island model where the total population size is constant, and compared PSMC with the inverse instantaneous coalescence rate (IICR). PSMC follows the IICR, which shows false declines or rises depending on whether the two genomes come from the same deme. So a PSMC curve from one genome in a structured population is not a size history.

- **Source:** Mazet O, Rodríguez W, Grusea S, Boitard S, Chikhi L (2016). On the importance of being structured: instantaneous coalescence rates and human evolution - lessons for ancestral population size inference? *Heredity* 116:362-371. [doi:10.1038/hdy.2015.104](https://doi.org/10.1038/hdy.2015.104)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Simulation: two haploid genomes sampled from a symmetric n-island model (n = 10, M = 1) and from models with changing migration; analyzed with the pairwise sequentially Markovian coalescent (PSMC) and with the inverse instantaneous coalescence rate (IICR) computed from simulated coalescence times; then the human PSMC curve of Li and Durbin (2011) was re-interpreted.
- **Tested:** Whether PSMC output, read as population size, reflects real size history when the population is structured but its total size is constant.
- **Found:** PSMC reproduces the IICR closely, and the IICR shows spurious declines or increases that depend on whether the two genomes are sampled in the same deme or in different demes; with no structure PSMC recovered the IICR well.
  > "This suggests that the PSMC does not infer a population size change but the IICR and estimates it rather well. Finally, the IICR and the PSMC identify a (spurious) population decrease or increase depending on the sampling scheme, even though the total number of haploid genomes was constant" — Results (Figure 4 text)
  > "We found that the PSMC performed impressively well and generally reconstructed the IICR with great precision" — Discussion (unstructured case)
  > "We formalize a parameter, the inverse instantaneous coalescence rate, and show that it is equivalent to a population size only in panmictic models, and is mostly misleading for structured models." — Abstract
- **Access:** full text (PMC4806692)
- **Added 2026-12-04:** The same study exists as a preprint, [doi:10.1101/031062](https://doi.org/10.1101/031062) (DOI checked against Crossref by the 2026-12-04 survey; preprint title there: "On the importance of being structured: instantaneous coalescence rates and a re-evaluation of human evolution"; also arXiv:1511.02778). The survey read the preprint text and quotes the same spurious-decline/increase result.

</details>

**Weaknesses and contradictions:** Simulation plus re-reading of the human PSMC curve (page: Data line).

<hr class="entry-sep" id="src-21">

### Rodríguez et al.: structured coalescent reproduces human and Neanderthal PSMC curves

Using a model with changing connections between populations but constant population sizes, the authors made PSMC plots like those from real human and Neanderthal genomes. So changes in connectivity alone can explain such PSMC curves. The authors state the scenario was built to explain the PSMC plots, not other data.

- **Source:** Rodríguez W, Mazet O, Grusea S, Arredondo A, Corujo-Dutra JM, Boitard S, Chikhi L (2018). The IICR and the non-stationary structured coalescent: towards demographic inference with arbitrary changes in population structure. *Heredity* 121:663-678. [doi:10.1038/s41437-018-0148-0](https://doi.org/10.1038/s41437-018-0148-0)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Simulation under a non-stationary n-island model with changing connectivity (constant deme sizes), PSMC run on simulated sequences and compared with PSMC from real human and Neanderthal genomes.
- **Tested:** Whether changes in connectivity alone can generate PSMC plots like those from real human and Neanderthal genomes.
- **Found:** Yes: a scenario with constant deme sizes and changing connectivity gave PSMC plots similar to the real ones. The authors state it was built to explain the PSMC plots, not other statistics.
  > "Note that under this scenario, deme sizes remain constant and the PSMC patterns can be explained only by changes in connectivity" — Results (human and Neanderthal example)
  > "The proposed scenario was constructed to explain the PSMC plots observed in humans and Neanderthals, and not to explain other statistics computed from genomic data" — Results (same example)
- **Access:** full text (PMC6221895; author list and DOI from Europe PMC record, PMC page text read)

</details>

**Weaknesses and contradictions:** Authors state the scenario was built to explain the PSMC plots and not other statistics (page: quote). Simulation; author list and DOI taken from the Europe PMC record (page: Access line).

<hr class="entry-sep" id="src-22">

### Chikhi et al.: IICR under stepping-stone, island and split models; PSMC interpretation

This study works out, by theory and simulation, what the IICR looks like under stepping-stone, island and split models, and compares it with PSMC plots. Structured models give curves that suggest size changes depending on how samples are taken. The authors advise care with PSMC and MSMC in structured populations and note that different PSMC plots from different individuals hint at structure.

- **Source:** Chikhi L, Rodríguez W, Grusea S, Santos P, Boitard S, Mazet O (2018). The IICR (inverse instantaneous coalescence rate) as a summary of genomic diversity: insights into demographic inference and model choice. *Heredity* 120:13-24. [doi:10.1038/s41437-017-0005-6](https://doi.org/10.1038/s41437-017-0005-6)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Theory and simulation: IICR computed for 1D and 2D stepping-stone, split, island and continent-island models; PSMC plots from simulated genomes compared with the IICR.
- **Tested:** How sampling scheme and structure change the IICR (the quantity PSMC estimates) and whether PSMC plots from several individuals can reveal structure.
- **Found:** Structured models give IICR trajectories that suggest size changes depending on the sampling strategy. The authors advise care with PSMC/MSMC in structured populations and suggest that different PSMC plots from different individuals hint at structure.
  > "Altogether these results are potentially important given that the widely used PSMC (pairwise sequentially Markovian coalescent) method of Li and Durbin (2011) estimates the IICR of the sample, not necessarily the history of the populations." — Abstract
  > "If different individuals exhibit different PSMC plots this would thus suggest that some level of population structure is present and may require caution" — Discussion
- **Access:** full text (PMC5837117)

</details>

**Weaknesses and contradictions:** Theory and simulation only (page: Data line); the individual-difference advice is worded as 'would thus suggest' (page: quote).

<hr class="entry-sep" id="src-23">

### Li and Durbin: ancient structure as an alternative to the human size peak

The original PSMC paper notes that the high ancient size seen in humans could instead reflect population structure with separation and admixture. This is the method's own authors warning that a size rise on the curve may not be a real size rise. It was not a dedicated test.

- **Source:** Li H, Durbin R (2011). Inference of human population history from individual whole-genome sequences. *Nature* 475:493-496. [doi:10.1038/nature10231](https://doi.org/10.1038/nature10231)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Original PSMC paper; human genomes; a simulation in Supplement 1.6 (Figure S5): the Yoruba curve with its hump removed, split into two (or three) sub-populations at 250 kya that merged at 60 kya, total size kept flat.
- **Tested:** Not a dedicated test; the main text states that structure and admixture could produce the elevated inferred size.
  > "An alternative to an increase in actual population size during this time would be that there was population structure involving separation and admixture" — Results (main text)
- **Found:** The PSMC authors themselves flag that an inferred increase may reflect structure, not a real size increase. In the Supplement 1.6 simulation, PSMC put the hump back: during the split it showed a size larger than the two halves added together, and larger still with three sub-populations. Full story in section 0.
- **Access:** full text, main text (PMC3154645) and Supplementary Information (NIHMS36009), read 2026-12-04

</details>

**Weaknesses and contradictions:** One simulated split scenario (two or three equal halves, 250 to 60 kya); the figure itself was not viewed, only its legend and text. Mazet et al. 2016 (doi:10.1038/hdy.2015.104) and Chikhi et al. 2018 (doi:10.1038/s41437-017-0005-6) later generalised this point: structure alone can produce both rises and declines.

<hr class="entry-sep" id="src-24">

### Beichman et al.: PSMC/MSMC versus site frequency spectrum, with migration and archaic admixture simulated

The authors checked whether models inferred from whole-genome methods predict the observed heterozygosity and site frequency spectrum for human populations, and whether migration or Neanderthal admixture distort MSMC in simulations. Several inferred histories did not predict the observed spectrum, while small gene flow did not distort MSMC trajectories much. This is a point for MSMC robustness to small gene flow, with the caveat that the models disagreed with other data.

- **Source:** Beichman AC, Phung TN, Lohmueller KE (2017). Comparison of single genome and allele frequency data reveals discordant demographic histories. *G3* 7:3605-3620. [doi:10.1534/g3.117.300259](https://doi.org/10.1534/g3.117.300259)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Published demographic models for Yoruba, European-descent and Han Chinese human populations (humans, *Homo sapiens*); MSMC and PSMC-type inference on real data and on coalescent simulations, including migration and Neanderthal admixture.
- **Tested:** Whether models inferred by whole-genome SMC methods predict the observed heterozygosity distribution and site frequency spectrum, and whether gene flow distorts MSMC trajectories.
- **Found:** Several SMC-inferred histories did not predict the observed spectrum. Simulated migration between populations and a small amount of Neanderthal admixture did not distort MSMC trajectories much, so MSMC looked robust to small gene flow in these simulations.
  > "Migration between populations did not appear to cause deviations in MSMC trajectories from the underlying model ( Figure 7 ), nor did a small degree of Neanderthal admixture (Figure S9 in File S1 ), indicating that MSMC is robust to small amounts of gene flow" — Discussion
  > "We find that several of the demographic histories inferred by the whole genome-based methods do not predict the genome-wide distribution of heterozygosity, nor do they predict the empirical SFS." — Abstract
- **Access:** full text (PMC5677151)

</details>

**Weaknesses and contradictions:** The same study is entered again in section 5, where MSMC turned sharp bottlenecks into long declines, showed a false growth spurt, and 8-haplotype MSMC overestimated recent growth; the authors there argue against a literal reading of humps in MSMC plots. Differs from Hawks 2017 (doi:10.1353/hub.2017.0011), who reports introgression makes waves in inferred Ne (page: abstract only; method not named). Only 'small' gene flow was tested (page: quote).

<hr class="entry-sep" id="src-25">

### Cousins et al.: PSMC finds a false peak under a split-and-rejoin model (cobraa)

Simulating two ancestral populations that split and later rejoin with constant sizes, the authors found that PSMC inferred a size peak where the true size was flat. Their new structured model cobraa follows the simulated values more closely. For single-genome PSMC this is a concrete case where a structured past produces a false peak.

- **Source:** Cousins T, Scally A, Durbin R (2025). A structured coalescent model reveals deep ancestral structure shared by all modern humans. *Nat Genet* 57:856-864. [doi:10.1038/s41588-025-02117-1](https://doi.org/10.1038/s41588-025-02117-1)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Simulations of two ancestral populations that split and later rejoin (constant sizes, 3 Gb of sequence, mutation rate 1.25e-8, recombination rate 1e-8); PSMC (unstructured) versus the new structured hidden Markov model cobraa; then human and other species data.
- **Tested:** Whether PSMC mistakes a structured history for a size change, and whether a structured model can be told apart from a panmictic one with the same coalescence rate profile.
- **Found:** On the structured simulation PSMC inferred a size peak where the true size was flat. The authors also say the PSMC transition matrix carries information that distinguishes structure from panmixia even when coalescence rate profiles match.
  > "PSMC detects a false peak instead of a flat population size, whereas cobraa infers changes in population A that more closely reflect the simulated values." — Results (text on Fig. 3, simulated structured model)
  > "In light of the repeated evidence for ancestral population structure and admixture summarized above, PSMC's assumption of an unstructured evolutionary history is questionable" — Results
- **Access:** full text (PMC11985351)

</details>

**Weaknesses and contradictions:** One simulated structured scenario; cobraa is the authors' own new model (page: Data and Tested lines). The page does not say whether PSMC here used the default time-window pattern that Hilgers 2025 (doi:10.1016/j.cub.2024.09.028) links to false peaks.

<hr class="entry-sep" id="src-26">

### Hawks: gene flow from a divergent population makes waves in inferred Ne

Simulations of gene flow from a divergent population gave waves of larger inferred effective population size. The page holds only the abstract, which says inferred past size depends on the pattern of gene flow among past populations. It is a warning that introgression can imprint false size changes.

- **Source:** Hawks J (2017). Introgression makes waves in inferred histories of effective population size. *Human Biology*. [doi:10.1353/hub.2017.0011](https://doi.org/10.1353/hub.2017.0011) (arXiv:1703.09564)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** simulations (the survey, which read only the abstract, does not name the inference method).
- **Tested:** Inferred histories of effective population size when there was gene flow (introgression) from a divergent population.
- **Found:** Introgression produced waves of larger inferred Ne.
  > "inference of past population size depends upon the pattern of gene flow and introgression among past populations" — Abstract
- **Access:** abstract only (arXiv)

</details>

**Weaknesses and contradictions:** Abstract only (arXiv); the inference method is not named (page: Data and Access lines). Differs from Beichman 2017 (doi:10.1534/g3.117.300259), where small migration and small Neanderthal admixture did not distort MSMC much in simulations.

---

## 4. Time intervals, overfitting, false peaks and bootstrapping

<hr class="entry-sep" id="src-27">

### PSMC false peaks from the default first time window

The authors studied the large recent peak followed by a collapse seen in many published PSMC curves. They show it comes from the default time-interval setting, which locks the first four intervals into one parameter, and that splitting the first window removed the peak in simulated declines. Population fragmentation can also produce a peak. For any PSMC run, test several -p settings that split the first window.

- **Source:** Hilgers L, Liu S, Jensen A, Brown T, Cousins T, Schweiger R, Guschanski K, Hiller M (2025). Avoidable false PSMC population size peaks occur across numerous studies. *Current Biology* 35(4):927-930.e3. [doi:10.1016/j.cub.2024.09.028](https://doi.org/10.1016/j.cub.2024.09.028) (preprint: [doi:10.1101/2024.06.17.599025](https://doi.org/10.1101/2024.06.17.599025))

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** published PSMC (Pairwise Sequentially Markovian Coalescent) curves from many studies, new PSMC runs on turtle and primate genomes, and simulated histories (declines, population fragmentation) analyzed with PSMC and beta-PSMC.
- **Tested:** whether the extreme recent peak followed by a collapse seen in many PSMC curves is real, or comes from the default atomic time-interval grouping (-p 4+25*2+4+6) and from population structure.
- **Found:** The default pattern forces the first four atomic intervals into one free parameter, so the model cannot follow a decline in that window and overcompensates in the next one; splitting the first window (e.g. -p 2+2+25*2+4+6) removed the peak, and in simulated declines the peak appeared only with the default pattern. Population fragmentation without any size increase can also produce a peak, and beta-PSMC avoids many but not all of these artifacts.
  > "Most importantly, this default setting fixes the first four atomic time intervals into the first time window." — Main text (third hypothesis)
  > "the artifactual peak was only inferred with the default parameter setting" — Main text (simulations of declining populations)
  > "we recommend testing multiple parameter settings that split the first window." — Main text (conclusion)
  > "Newer methods such as beta-PSMC avoid many but not all of these artifacts." — Main text (conclusion)
- **Access:** full text (bioRxiv preprint v1, https://www.biorxiv.org/content/10.1101/2024.06.17.599025v1.full; journal metadata from Europe PMC). Quotes are from the preprint text; the journal version was not opened.

</details>

**Weaknesses and contradictions:** Quotes are from the bioRxiv preprint; the journal version was not opened (page: Access line). The authors say Beta-PSMC avoids many but not all of these artifacts (page: quote), and that fragmentation without any size increase can also give a peak (page: Found line).

<hr class="entry-sep" id="src-28">

### Li and Durbin 2011: interval choice, resolution limits, bootstrap

The original PSMC paper describes how the time intervals are chosen, where the estimate is trustworthy and how the bootstrap works. The estimate is precise only in a middle window (about 20 kya to 3 Mya), is noisy at the recent and ancient ends, and smears a sudden size drop over a long time. For one genome this tells which part of the curve to trust.

- **Source:** Li H, Durbin R (2011). Inference of human population history from individual whole-genome sequences. *Nature* 475:493-496. [doi:10.1038/nature10231](https://doi.org/10.1038/nature10231)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** human diploid genomes; simulated 30 Mbp sequences with a bottleneck, with and without variable mutation rate and recombination hotspots; PSMC.
- **Tested:** how well PSMC recovers a simulated history, where its resolution fails, and how variance is assessed (bootstrap).
- **Found:** Intervals are chosen by the user and grouped by a pattern; the estimate is precise only in a middle window and has large variance in the most recent and most ancient times because few recombination events are left; a sudden size drop is smeared over a long time. Bootstrap resamples 5 Mbp segments. The -p option itself is not named in the text.
  > "The time interval each size parameter spans was manually chosen." — Methods Summary
  > "few recombination events are left in the present sequence" — Results, Figure 2 discussion
  > "the variance of the estimate is small between 20kya–3Mya" — Results, Figure 2 discussion
  > "breaking the consensus sequences into 5Mbp segments" — Online Methods, "Parameter estimate with PSMC"
  > "our method may also be subject to artifacts in this region" — Results, Figure 3 discussion (older than 3 Mya)
- **Access:** full text (PMC3154645, author manuscript)

</details>

**Weaknesses and contradictions:** The -p option itself is not named in the text (page: Found line). The supplement appendix gives the rule behind the grouping (Remark 8: a size value backed by fewer than about 20 expected stretches cannot be trusted) and gives 30 Mb bootstrap pieces (Remark 9), against 5 Mb in the Online Methods. Hilgers et al. 2025 (doi:10.1016/j.cub.2024.09.028) show the default grouping of the four youngest intervals can create a false recent peak. Full story in section 0.

<hr class="entry-sep" id="src-29">

### Mather, Traves and Ho 2020: overfitting, interval number, peaks, bootstrap

This review (no new data) summarises published evidence on PSMC, MSMC and SMC++ practice. It states that poor interval choice over- or under-fits, overfitting is worst at peaks, peaks may reflect structure instead of size, and PSMC does not reliably resolve the last 20,000 years. It is included for the practitioner rules.

- **Source:** Mather N, Traves SM, Ho SYW (2020). A practical introduction to sequentially Markovian coalescent methods for estimating demographic history from genomic data. *Ecology and Evolution* 10:579-589. [doi:10.1002/ece3.5888](https://doi.org/10.1002/ece3.5888)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** review (no new data); discusses PSMC, MSMC, SMC++.
- **Tested:** not a test; summarizes published evidence on interval choice, overfitting and reliability. Included because it states the practitioner rules.
- **Found:** A poor interval choice over- or underfits; overfitting shows most at peaks and cannot be separated from real change; peaks can reflect structure; recent and deep time are unreliable; bootstrap gives the variance.
  > "a poor choice of intervals can lead to over‐ or underfitting of the model" — Section 4.1
  > "model overfit will be most pronounced at the 'peaks' of the plot" — Section 4.1
  > "peaks on the demographic plot might correspond to periods of increased population structure rather than increased population size" — Section 2.1
  > "PSMC does not reliably resolve changes in effective population size that had occurred within the last 20,000 years" — Section 2.1
- **Access:** full text (PMC6972798).

</details>

**Weaknesses and contradictions:** Review, not a test; no new data (page: Data and Tested lines).

<hr class="entry-sep" id="src-30">

### Flycatcher PSMC: coverage, filters, 34 atomic intervals, 100 bootstraps

Using flycatcher genomes of varying coverage, with the -p pattern set by hand and 100 bootstraps, the authors saw that curves did not converge below about 18x mean coverage. The most recent intervals varied a lot among bootstrap replicates. PSMC cannot resolve times that are recent compared with the average coalescence time.

- **Source:** Nadachowska-Brzyska K, Burri R, Smeds L, Ellegren H (2016). PSMC analysis of effective population sizes in molecular ecology and its application to black-and-white *Ficedula* flycatchers. *Molecular Ecology* 25:1058-1072. [doi:10.1111/mec.13540](https://doi.org/10.1111/mec.13540)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** *Ficedula* flycatcher genomes of varying coverage; PSMC with -p set manually and 100 bootstrap replicates (no new simulations).
- **Tested:** how mean coverage, per-site read-depth filter and missing data change PSMC curves, and how stable recent time is across bootstraps.
- **Found:** Curves did not converge below about 18X mean coverage; the most recent intervals varied much among bootstrap replicates; PSMC cannot resolve recent time relative to the mean coalescence time.
  > "Individual Ne curves did not converge until a mean genome coverage of ≥18X." — Results, "The effect of mean genome coverage and missing data"
  > "there is considerable variation in Ne estimates among bootstrap replicates for the most recent time intervals." — Results
  > "the PSMC cannot accurately resolve demography in times relatively recent compared to the average TMRCA" — Discussion
- **Access:** full text (PMC4793928)

</details>

**Weaknesses and contradictions:** Real data, no new simulations, so the true history is unknown (page: Data line).

<hr class="entry-sep" id="src-31">

### CHIMP paper: MSMC2 time-segment pattern and overparameterization

The authors of the CHIMP method compared it with MSMC2 and Relate on simulated samples of 10 and 200 haplotypes with the same piecewise-constant change points. MSMC2 matched the desired change points closely except in the most recent and most ancient times, and the authors' own many-parameter variant strongly overestimated size around 10,000 generations ago. It is a warning that many free parameters invite false size changes.

- **Source:** Upadhya P, Steinrücken M (2022). Robust inference of population size histories from genomic sequencing data. *PLoS Computational Biology*. [doi:10.1371/journal.pcbi.1010419](https://doi.org/10.1371/journal.pcbi.1010419)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** simulated samples (n = 10 and 200 haplotypes; constant-rate maps) under several demographic scenarios incl. a sawtooth; CHIMP (the authors' method) vs MSMC2 v2.1.2 and Relate v1.1.3, all with the same piecewise-constant change points.
- **Tested:** accuracy of the three methods with matched time pieces, and how many free parameters the CHIMP variants infer.
- **Found:** MSMC2 can place change points only through its time-segment pattern, which matched the desired points closely except in the most recent and most ancient times. The authors' own variant with many parameters strongly overestimated size around 10,000 generations ago, which they attribute to inferring many parameters.
  > "specifying change points was achieved by providing a time-segment pattern (as required by the method) that placed the change points as close to the desired ones as possible. This yielded a close match in most cases, with minor inaccuracies in more recent times and very ancient times." — Results, simulation set-up
  > "the population size is strongly overestimated around 10, 000 generation before present. This is likely due to the fact that we infer many demographic parameters" — Results (CHIMP-L)
- **Access:** full text (PMC9518926)

</details>

**Weaknesses and contradictions:** The compared method CHIMP is the authors' own (page: Data line); simulations only; the overestimate arises in the authors' own variant (page: Found line).

<hr class="entry-sep" id="src-32">

### Beta-PSMC: beta-shaped Ne inside each time interval

Beta-PSMC lets population size follow a beta-shaped curve inside each time interval, instead of a constant. In simulations and Adelie penguin data it improved the recent history (under 10 thousand years ago), where PSMC estimates are poor.

- **Source:** Liu X, Ji J, Chen H (2022). Beta-PSMC: uncovering more detailed population history using beta distribution. *BMC Genomics* 23:785. [doi:10.1186/s12864-022-09021-6](https://doi.org/10.1186/s12864-022-09021-6)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** simulations and Adelie penguin data; PSMC versus Beta-PSMC.
- **Tested:** Whether letting Ne follow a beta-shaped curve inside each time interval (instead of a constant) improves the history, especially in recent time.
- **Found:** PSMC gave poor estimates for recent history (under 10 thousand years ago); Beta-PSMC improved them.
  > "PSMC provides poor estimates of population sizes for recent history (<10KYA)" — Discussion
- **Access:** full text (Europe PMC)

</details>

**Weaknesses and contradictions:** The authors' own new method, tested on simulations and one real species (page: Data line); no independent test on the page. Hilgers 2025 (doi:10.1016/j.cub.2024.09.028) states beta-PSMC avoids many but not all of the false-peak artifacts.

---

## 5. Simulation benchmarks between methods

<hr class="entry-sep" id="src-33">

### Adrion et al. 2020: stdpopsim comparison of MSMC, SMC++, stairway plot

Genomes simulated with the stdpopsim library (human, fruit fly, Arabidopsis models) were used to compare MSMC, SMC++ and stairway plot. All broadly recover the history, but SMC methods draw sinusoidal waves even for a constant size, and the best method differs between human and non-human models. For one genome it says waves on a curve can be an artefact.

- **Source:** Adrion JR, Cole CB, Dukler N, Galloway JG, Gladstein AL, Gower G, et al. (2020). A community-maintained standard library of population genetic models. *eLife* 9:e54967. [doi:10.7554/eLife.54967](https://doi.org/10.7554/eLife.54967)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** genomes simulated with the stdpopsim library (human out-of-Africa model with archaic admixture, HapMapII recombination map; also *Drosophila melanogaster* and *Arabidopsis thaliana* models); MSMC (n = 2 and 8), SMC++, stairway plot.
- **Tested:** how well three inference tools recover the true population size history N(t) in the same simulations.
- **Found:** All methods broadly recover the history; SMC-based methods produce sinusoidal oscillations even for a constant-size history; sequence-based methods do better in humans at moderate times, stairway plot better in the two non-human models.
  > "the methods generally produce a good estimate of the true effective population sizes of the simulations" — Results, "Single-population demographic models"
  > "however, SMC-based methods tend to infer sinusoidal patterns of population size even though no such change is present." — Results, constant-size model
  > "the sequence-based methods (MSMC and smc++) perform somewhat better overall" — Discussion, "Benchmarking population size inference"
  > "stairway plot outperforms the sequence-based methods on simulations of D. melanogaster or A. thaliana populations" — Discussion
- **Access:** full text (PMC7438115)

</details>

**Weaknesses and contradictions:** PSMC was not among the methods compared (page: Data line). Differs from Patton 2019 (doi:10.1093/molbev/msz191, section 5 entry), where PSMC was most accurate and stairway plot reliable only in recent time; here stairway plot did better than the sequence-based methods in the two non-human models.

<hr class="entry-sep" id="src-34">

### Terhorst, Kamm and Song 2017: SMC++ vs MSMC and dadi

In the SMC++ paper, simulated genomes with recent expansion and sawtooth histories were used to compare SMC++, MSMC and dadi. SMC++ estimates were more tightly concentrated around the truth, MSMC diverged strongly in the recent past and worse with phasing errors, and SMC++ smooths abrupt changes. A note from the source code says the recombination rate that SMC++ reports is per 100-bp bin, not per base pair.

- **Source:** Terhorst J, Kamm JA, Song YS (2017). Robust and scalable inference of population history from hundreds of unphased whole genomes. *Nature Genetics*. [doi:10.1038/ng.3748](https://doi.org/10.1038/ng.3748)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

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

</details>

**Weaknesses and contradictions:** Simulations only; no comparison with stairway plot or diCal2 (page: Found line); PSMC only as a baseline in a decoding table (page: Data line). The recombination-rate note comes from source code, not from a published statement (page: Note).

<hr class="entry-sep" id="src-35">

### Beichman, Phung and Lohmueller 2017: MSMC vs SFS-based models

Using human populations and simulations under models inferred from the site frequency spectrum, the authors tested whether MSMC recovers the truth. MSMC does well on simulations but turns sharp bottlenecks into long declines, can show a false growth spurt, and 8-haplotype MSMC overestimates recent growth. The authors argue against a literal reading of humps in MSMC plots.

- **Source:** Beichman AC, Phung TN, Lohmueller KE (2017). Comparison of single genome and allele frequency data reveals discordant demographic histories. *G3* 7(11). [doi:10.1534/g3.117.300259](https://doi.org/10.1534/g3.117.300259)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** human populations (YRI, CEU, CHB); MSMC with 2 and 8 haplotypes, SMC++, vs site-frequency-spectrum (SFS) models; simulations under SFS-inferred models.
- **Tested:** whether MSMC recovers simulated histories and whether histories inferred by either family reproduce the other's data.
- **Found:** MSMC does well on simulated data but converts sharp bottlenecks into long declines, can show a false growth spurt, and 8-haplotype MSMC overestimates recent growth; the two families do not predict each other's summaries.
  > "However, sharp bottlenecks are inferred as long population declines" — Results, MSMC trajectories for SFS-inferred models
  > "we found evidence of MSMC detecting a false spurt of growth in the YRI population 1350 generations ago" — same section
  > "We find that MSMC 8-haplotype vastly overestimates recent growth in simulated data" — Discussion
  > "Our results argue against a literal interpretation of humps and other jumps in MSMC plots" — Discussion
- **Access:** full text (PMC5677151)

</details>

**Weaknesses and contradictions:** The same study's section 3 entry reports MSMC robust to small migration and small Neanderthal admixture; the two entries describe different tests and are not reconciled on the page. Simulated sharp bottlenecks only (page: Found line).

<hr class="entry-sep" id="src-36">

### Patton et al. 2019: PSMC, MSMC, SMC++, stairway plot on fragmented simulated genomes

Twelve simulated genomes cut into 100 to 10,000 pieces were run through PSMC, MSMC, SMC++ and Stairway Plot. All methods were robust to fragmentation, PSMC was most accurate in the simulation, MSMC showed spurious large ancient fluctuations, and the SFS-only stairway plot was reliable only in recent time. This gives a ranking by accuracy in one simulation design.

- **Source:** Patton AH, Margres MJ, Stahlke AR, Hendricks S, Lewallen K, Hamede RK, et al. (2019). Contemporary demographic reconstruction methods are robust to genome assembly quality: a case study in Tasmanian devils. *Molecular Biology and Evolution* 36(12):2906-2921. [doi:10.1093/molbev/msz191](https://doi.org/10.1093/molbev/msz191)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** twelve simulated diploid genomes (six 480 Mb chromosomes, MaCS), fragmented into 100 to 10,000 pieces; two Tasmanian devil assemblies (*Sarcophilus harrisii*); PSMC, MSMC, SMC++, stairway plot.
- **Tested:** whether assembly fragmentation changes inferred size histories, and which method is most accurate in which time window.
- **Found:** All methods were robust to fragmentation; PSMC was most accurate in the simulation, MSMC showed spurious large fluctuations, and SFS-only stairway plot was reliable only in recent time.
  > "PSMC exhibits the greatest accuracy and precision of all methods" — Results, "Comparison among Methods"
  > "MSMC exhibits a pathological estimation of ancient (∼33–10 thousand generations ago), extreme population size fluctuations" — Results, simulated data
  > "methods reliant on the SMC are most reliable between ∼300 generations before present (gbp) and 100 kgbp" — Abstract
- **Access:** full text (PMC6878949)

</details>

**Weaknesses and contradictions:** The page describes this study's simulated genomes differently in the section 2 entry (six 2.88 Mb chromosomes, 96 to 9,996 pieces) than here (six 480 Mb chromosomes), not reconciled. Differs from Gower 2018 (doi:10.1101/382036), where msmc was unreliable below 1 Mb scaffolds, and from Adrion 2020 (doi:10.7554/eLife.54967), where stairway plot outperformed sequence-based methods in non-human models.

<hr class="entry-sep" id="src-37">

### Boitard et al. 2016: PopSizeABC vs MSMC in simulations

Six simulated demographic scenarios were used to find in which time window MSMC (with 2, 4 or 8 haplotypes) recovers the true history compared with PopSizeABC. MSMC with two haplotypes was accurate only within a window of a few hundred to a few thousand generations, outside which the trend can be wrong, and sizes more recent than about 100 generations could not be estimated.

- **Source:** Boitard S, Rodríguez W, Jay F, Mona S, Austerlitz F (2016). Inferring population size history from large samples of genome-wide molecular data: an approximate Bayesian computation approach. *PLoS Genetics* 12(3):e1005877. [doi:10.1371/journal.pgen.1005877](https://doi.org/10.1371/journal.pgen.1005877)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** six simulated demographic scenarios, five replicate samples each; MSMC with 2, 4 or 8 haplotypes vs PopSizeABC.
- **Tested:** the time window in which MSMC reconstructs the true history.
- **Found:** MSMC (2 haplotypes) is accurate only within a window of a few hundred to a few thousand generations; outside it the trend can be wrong; 8 haplotypes unstable; phasing error biases recent estimates.
  > "population size histories estimated by MSMC often had a totally different trend than the true history" — Results, "Comparison with MSMC"
  > "population sizes at times more recent than approximately 100 generations BP could not be estimated by any MSMC analysis" — same section
- **Access:** full text (PMC4778914).

</details>

**Weaknesses and contradictions:** Simulations only; MSMC only, PSMC not tested (page: Data line).

<hr class="entry-sep" id="src-38">

### Terhorst 2025: PHLASH vs SMC++, MSMC2, FitCoal

The author of PHLASH compared it with SMC++, MSMC2 and FitCoal on 12 stdpopsim models. PHLASH was best in 22 of 36 scenarios, but with a single genome the gap to SMC++ and MSMC2 was small and sometimes in their favour, and recent history may be inestimable by any method.

- **Source:** Terhorst J (2025). Accelerated Bayesian inference of population size history from recombining sequence data. *Nature Genetics* 57(10):2570-2577. [doi:10.1038/s41588-025-02323-x](https://doi.org/10.1038/s41588-025-02323-x)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** 12 stdpopsim demographic models, n = 1, 10, 100 diploid genomes, three replicates; PHLASH, SMC++, MSMC2, FitCoal.
- **Tested:** error on log-log scale of the estimated size curve against truth.
- **Found:** PHLASH was best in 22 of 36 scenarios versus 5 (SMC++), 5 (MSMC2), 4 (FitCoal); at n = 1 the gap to SMC++/MSMC2 was small and sometimes in their favor; recent history may be inestimable by any method.
  > "PHLASH achieved the highest accuracy in 22 of the 36 scenarios considered (61%)." — Results, "Accuracy compared to existing methods"
  > "portions of the size history function may be effectively inestimable by any method." — same section
- **Access:** full text (PMC12513830). Authored by the paper's own method developer (not independent).

</details>

**Weaknesses and contradictions:** Authored by the paper's own method developer, not independent (page: Access line). No independent PHLASH sensitivity test was found; a preprint, doi:10.1101/2024.03.25.586640, was not opened (page: Gaps item 8).

<hr class="entry-sep" id="src-39">

### Ishigohoka and Liedvogel 2025: high-recombining regions bias MSMC2 and Relate

Simulations with wide high-recombining regions and population splits were run with MSMC2, Relate and stairway plot 2, plus blackcap data. MSMC2 and Relate were systematically biased, stairway plot 2 was robust, and excluding high-recombining regions reduced the bias. It is a mask by recombination rate, not by ROH.

- **Source:** Ishigohoka J, Liedvogel M (2025). High-recombining genomic regions affect demography inference based on ancestral recombination graphs. *Genetics*. [doi:10.1093/genetics/iyaf004](https://doi.org/10.1093/genetics/iyaf004)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** simulations with wide high-recombining regions, population splits; MSMC2, Relate, stairway plot 2; empirical blackcap (*Sylvia atricapilla*) data. (PSMC and SMC++ not tested.)
- **Tested:** effect of high-recombining regions on effective-size and split-time inference, and of masking them.
- **Found:** MSMC2 and Relate were systematically biased (MSMC2 wave-shaped deviation in the deep past); stairway plot 2 was robust; excluding high-recombining regions mitigated the bias.
  > "inference of effective population size and the time of population split events is systematically affected" — Abstract
  > "Excluding high-recombining genomic regions can practically mitigate this impact" — Abstract
- **Access:** full text (PMC11912872). Bears on masking: this masks regions by recombination rate, not by ROH.

</details>

**Weaknesses and contradictions:** PSMC and SMC++ were not tested (page: Data line). Masks regions by recombination rate, not ROH (page: Access line). Differs from Sellinger 2021 (doi:10.1111/1755-0998.13416), where recombination-rate heterogeneity gave no strong bias, only more variance and waves.

<hr class="entry-sep" id="src-40">

### Bunnefeld et al. 2015: PSMC versus a block-likelihood method on bottlenecks

Simulations of 100 diploid 10 Mb sequences under bottleneck models, plus pig genomes, were used to see how PSMC represents an instantaneous bottleneck. PSMC smoothed it into a gradual dip and showed an artificial increase before it. The authors recommend caution reading PSMC plots.

- **Source:** Bunnefeld L, Frantz LAF, Lohse K (2015). Inferring bottlenecks from genome-wide samples of short sequence blocks. *Genetics* 201:1157-1169. [doi:10.1534/genetics.115.179861](https://doi.org/10.1534/genetics.115.179861)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Simulations of 100 diploid sequences of 10 Mb under bottleneck models, plus pig (*Sus cebifrons*) genomes; PSMC versus a block-wise likelihood method.
- **Tested:** How PSMC represents instantaneous bottlenecks.
- **Found:** PSMC smoothed an instantaneous bottleneck into a gradual dip and showed an artificial increase before it.
  > "The PSMC also artificially infers an increase in N e prior to the bottleneck." — Results (Figure 8, Figure S8)
  > "We therefore recommend caution when interpreting PSMC plots." — Results
- **Access:** full text (PMC4649642)

</details>

**Weaknesses and contradictions:** none found in the sources read.

---

## 6. Mutation rate and generation time scaling

<hr class="entry-sep" id="src-41">

### 38 bird genomes: scaling by mutation rate and generation time

Across 38 bird genomes, the authors state that errors in the mutation rate or generation time only move the PSMC curve along its two axes without changing the shape. For example a halved generation time doubles the Ne estimate. For one genome this means scaling choices shift the curve but do not create features.

- **Source:** Nadachowska-Brzyska K, Li C, Smeds L, Zhang G, Ellegren H (2015). Temporal dynamics of avian populations during Pleistocene revealed by whole-genome sequences. *Current Biology* 25:1375-1380. [doi:10.1016/j.cub.2015.03.047](https://doi.org/10.1016/j.cub.2015.03.047)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** 38 bird genomes (mean coverage 24x or more), PSMC; Figure S3 (supplement, not opened) shows the scaling effect.
- **Tested:** How under- or overestimated mutation rate and generation time affect the PSMC plot.
- **Found:** Scaling only moves the curve along both axes; the shape is unchanged.
  > "If these estimates are under- or overestimated, the PSMC would also be biased. However, mutation rate and generation time estimates influence the PSMC plots in a predictable manner. They do not change the shape of the PSMC curve but only move the curve along the axes (Figure S3). For example, a halved generation time will double the estimate of Ne (given a fixed mutation rate per year), and a halved mutation rate per year will move the curve backward in time and also double the estimate of Ne." — Results and Discussion, Methodological Issues
- **Access:** full text (PMC4446789); Figure S3 not opened

</details>

**Weaknesses and contradictions:** The figure showing the effect (Figure S3) was not opened (page: Data and Access lines).

<hr class="entry-sep" id="src-42">

### Human PSMC: effect of mutation rate and generation time on dates

In the original PSMC paper, the human genomes were scaled with 25 years per generation and 2.5e-8 per generation. The authors argue that lower mutation rates or longer generation times would make the dates older. It is a reasoned argument rather than a simulation.

- **Source:** Li H, Durbin R (2011). Inference of human population history from individual whole-genome sequences. *Nature* 475:493-496. [doi:10.1038/nature10231](https://doi.org/10.1038/nature10231)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Six human genomes, PSMC scaled with 25 years per generation and 2.5 x 10^-8 per generation.
- **Tested:** Discussion of how mutation rate and generation time uncertainty move the date of the last gene flow between Africans and non-Africans (a reasoned argument, not a simulation in the main text).
- **Found:** Lower per-generation mutation rates or longer generation times would make the dates older; the main text does not give a quantitative scaling test.
  > "An important caveat to this result is uncertainty of the per-year mutation rate 1.0×10^−9 (=2.5×10^−8/25). While this mutation rate agrees well with the rates estimated between primates averaged over millions of years (Supplementary Section S3.1), generation intervals as high as 29 years per generation over the last few thousands of years[23] and present mutation rates lower than 2.5×10^−8 per generation[9] are possible in principle, and these could make our recent date estimates somewhat older" — Results
- **Access:** full text, main text (PMC3154645) and Supplementary Information (Europe PMC, NIHMS36009), read 2026-12-04

</details>

**Weaknesses and contradictions:** A reasoned argument, not a simulation; no quantitative scaling test (page: Tested and Found lines). Supplement 3.1 (Table S1) supports 1 × 10^-9 per year from human–chimpanzee, –orangutan and –macaque divergence (0.94, 0.91, 1.21 × 10^-9) and notes that pedigree counts gave about half the per-generation rate; the authors keep the long-term average. The scaling here (2.5e-8 per generation) differs from Schiffels and Durbin 2014 (doi:10.1038/ng.3015), who use 1.25e-8 and state the older rate 'would halve the times' (page: quote), so dates in the two papers are on different scales.

<hr class="entry-sep" id="src-43">

### Human MSMC: rescaling with 2.5e-8 instead of 1.25e-8

Scaling with the older twofold higher mutation rate (2.5e-8 instead of 1.25e-8) would halve all MSMC times and make the Native American separation implausibly young. The authors therefore propose that event as a calibration point. It shows how much date estimates depend on the assumed mutation rate.

- **Source:** Schiffels S, Durbin R (2014). Inferring human population size and separation history from multiple genome sequences. *Nature Genetics* 46:919-925. [doi:10.1038/ng.3015](https://doi.org/10.1038/ng.3015)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** 34 human genomes, MSMC with 1.25 x 10^-8 per generation and 30 years per generation.
- **Tested:** Consequence of using the older, twofold higher mutation rate on dated events.
- **Found:** The higher rate halves all times and makes the Native American separation implausibly young; the authors propose that event as a calibration point.
  > "Our results are scaled to real times using a mutation rate of 1.25×10^−8 per nucleotide per generation, as proposed recently [16] and supported by several direct mutation studies [14]-[16]. Using a value of 2.5×10^−8 as was common previously [44, 45] would halve the times." — Discussion
  > "Like other inference methods based on coalescent theory, MSMC can only infer scaled times and population sizes. To convert them to real time and size, scaled results need to be divided by the mutation rate and scaled times in addition multiplied by the generation time." — Introduction
- **Access:** full text (PMC4116295)

</details>

**Weaknesses and contradictions:** The 'implausibly young' judgement is the authors' reasoning on one event; no independent test (page: Found line). Uses a mutation rate half of the one in Li and Durbin 2011 (doi:10.1038/nature10231), see that entry.

<hr class="entry-sep" id="src-44">

### Ust'-Ishim ancient genome: PSMC curve offset used to calibrate the mutation rate

A 42x genome of a radiocarbon-dated 45,000-year-old human was compared with 25 present-day genomes. The sideways shift of its PSMC curve gave a mutation rate of 0.43e-9 per site per year, consistent across non-African genomes and close to pedigree rates. This shows the horizontal position of a PSMC curve works as a clock once the age is known.

- **Source:** Fu Q, Li H, Moorjani P, et al. (2014). Genome sequence of a 45,000-year-old modern human from western Siberia. *Nature* 514:445-449. [doi:10.1038/nature13810](https://doi.org/10.1038/nature13810)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** 42x genome of a radiocarbon-dated ancient human compared with 25 present-day genomes; PSMC.
- **Tested:** Whether the horizontal shift of an ancient individual's PSMC curve relative to present-day curves gives a mutation rate (the curve is a clock once the sample age is known).
- **Found:** The shift implied 0.43 x 10^-9 per site per year, consistent across non-African genomes of different coverage and close to pedigree rates, which supports slower rates than fossil calibrations.
  > "We then compute the number of additional substitutions that are needed to best fit the Ust’-Ishim PSMC curve to those of other non-African genomes. Assuming that this corresponds to the number of mutations that have accumulated over around 45,000 years, we estimate a mutation rate of 0.43 (95% C.I. 0.38 – 0.49 × 10^−9/site/year) that is consistent across all non-African genomes regardless of their coverage (SI 14)." — Main text
- **Access:** full text main text (PMC4753769); SI not read

</details>

**Weaknesses and contradictions:** Supplementary information (SI 14, consistency across coverage) not read; main text only (page: Access line). One ancient genome (page: Data line).

---

## 7. Selection, recombination, sex chromosomes and phasing

<hr class="entry-sep" id="src-45">

### Schrider et al.: linked selective sweeps and PSMC

With coalescent and forward simulations of constant, bottleneck and growth populations carrying 0, 1, 3 or 5 sweeps, the authors tested how selective sweeps change inferred size. In a constant-size population recurrent sweeps made PSMC infer apparent growth, and sweeps lengthened and aged an inferred bottleneck. For one genome it warns that selection can mimic a size change.

- **Source:** Schrider DR, Shanku AG, Kern AD (2016). Effects of linked selective sweeps on demographic inference and model selection. *Genetics* 204:1207-1223. [doi:10.1534/genetics.116.190223](https://doi.org/10.1534/genetics.116.190223)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Coalescent and forward simulations of constant-size, bottleneck and growth populations with 0, 1, 3 or 5 sweeps; ∂a∂i (diffusion approximation for the site frequency spectrum) and approximate Bayesian computation; PSMC on 15-Mb regions from two haplotypes, 100 replicates per scenario.
- **Tested:** Whether recent selective sweeps in the sampled region bias the size history inferred by PSMC.
- **Found:** In a constant-size population, recurrent sweeps made PSMC infer apparent growth; sweeps also lengthened an inferred bottleneck and pushed it older.
  > "In particular, recurrent hitchhiking leads to a case where the population is in constant recovery from a loss of polymorphism, thus even though population size has remained constant, PSMC infers a population size history that looks like population growth" — Results (Effect of positive selection on population size history inference using PSMC)
  > "Thus, we find that positive selection can dramatically skew population size histories deduced by PSMC" — same section
- **Access:** full text (PMC5105852)

</details>

**Weaknesses and contradictions:** Simulations only; PSMC run on 15 Mb regions from two haplotypes (page: Data line).

<hr class="entry-sep" id="src-46">

### Johri et al.: purifying and background selection and MSMC

Forward simulations with different fitness effects and fractions of the genome under selection were run through MSMC and fastsimcoal2. Constant-size populations with background selection produced MSMC curves of ancient decline and recent growth, even after functional sites were masked, and too little sequence or two to four genomes also gave false recent growth. It is a caution that masking exons does not remove the selection signal.

- **Source:** Johri P, Riall K, Becher H, Excoffier L, Charlesworth B, Jensen JD (2021). The impact of purifying and background selection on the inference of population history: problems and prospects. *Mol Biol Evol* 38:2986-3003. [doi:10.1093/molbev/msab050](https://doi.org/10.1093/molbev/msab050)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Forward simulations (chromosomal segments of 1 Mb to 1 Gb, 50 diploid individuals, constant size 5,000 diploids, growth and decline models) with different distributions of fitness effects and fractions of the genome under selection; MSMC and fastsimcoal2.
- **Tested:** Whether background selection, even after masking functional sites, makes MSMC infer size changes that did not happen; also the effect of segment length and the number of genomes.
- **Found:** Constant-size populations with background selection gave MSMC curves of ancient decline and recent growth, resembling published human Yoruba MSMC curves. With neutrality and insufficient sequence, or with two or four diploid genomes, MSMC also inferred recent growth.
  > "The results show that, even after masking functional genomic regions, background selection may cause the mis-inference of population growth under models of both constant population size and decline." — Abstract
  > "It is noteworthy that, even when all sites are strictly neutral or only 5% of the genome experiences direct selection, demographic equilibrium is mis-estimated by MSMC as a series of size changes." — Results and Discussion
  > "In addition, we observed that, if insufficient genomic data are used, or more than one diploid genome is used to perform inference, MSMC falsely infers recent growth of varying magnitudes" — Results and Discussion
- **Access:** full text (PMC8233493)

</details>

**Weaknesses and contradictions:** Simulations only; MSMC and fastsimcoal2, PSMC not tested (page: Data line). Differs from Cousins 2024 (doi:10.1101/2024.01.18.576291), where PSMC under background selection was biased about 15% but 'the general shape is accurate'; the methods and designs differ.

<hr class="entry-sep" id="src-47">

### Cousins et al.: does linked selection look like structure to PSMC and cobraa?

In a SLiM simulation of an unstructured population with linked selection, the authors asked whether the structured model cobraa would wrongly read the selection as population structure. It did not fit better than PSMC, so linked selection was not read as structure. The paper does not measure the size bias that PSMC itself has under linked selection.

- **Source:** Cousins T, Scally A, Durbin R (2025). A structured coalescent model reveals deep ancestral structure shared by all modern humans. *Nat Genet* 57:856-864. [doi:10.1038/s41588-025-02117-1](https://doi.org/10.1038/s41588-025-02117-1)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** SLiM forward simulation of an unstructured history with linked selection (a distribution of fitness effects inferred in humans, constant-size profile mimicking West Africans); PSMC and cobraa.
- **Tested:** Whether widespread linked selection is falsely interpreted as population structure.
- **Found:** On these simulations the structured model did not fit better than PSMC, so linked selection was not read as structure. The paper does not quantify the size bias PSMC itself has under linked selection here.
  > "To check that widespread linked selection is not falsely interpreted as structure, we ran cobraa on an unstructured evolutionary history with linked selection." — Methods
  > "In Supplementary Fig. 13 , we show that cobraa is not able to explain the data any better than PSMC, indicating that widespread selection is not interpreted as structure." — Methods
- **Access:** full text (PMC11985351)

</details>

**Weaknesses and contradictions:** The paper does not quantify the size bias PSMC has under linked selection here (page: Found line). Test of the authors' own model cobraa; the evidence is in Supplementary Fig. 13 (page: quote). Johri 2021 (doi:10.1093/molbev/msab050) finds background selection makes MSMC mis-infer growth; this entry tests only whether structure is falsely inferred.

<hr class="entry-sep" id="src-48">

### Song et al.: statistical versus physical phasing in MSMC

Physically phased genomes of nine humans were compared with statistically phased versions of the same genomes in MSMC. Statistically phased haplotypes gave more recent split times, and simulated switch errors also shifted split times younger. If you use MSMC for split times, statistical phasing errors bias them toward the present.

- **Source:** Song S, Sliwerska E, Emery S, Kidd JM (2017). Modeling human population separation history using physically phased genomes. *Genetics* 205:385-395. [doi:10.1534/genetics.116.192963](https://doi.org/10.1534/genetics.116.192963)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Fosmid-pool physically phased genomes of nine humans (*Homo sapiens*) from diverse populations, compared with SHAPEIT statistically phased versions; PSMC' and MSMC (relative cross coalescence rate); simulations of switch and flip errors.
- **Tested:** The effect of phasing errors on population split times inferred by MSMC.
- **Found:** Statistically phased haplotypes gave more recent split times than physically phased ones; in simulations switch errors shifted split times younger, while flip errors at singletons shifted them older and at doubletons younger.
  > "We find that statistically phased haplotypes yield a more recent split-time estimation compared with experimentally phased haplotypes." — Abstract
  > "As shown in Figure S6 , switch errors result in more recent estimated split times, consistent with what we observe when comparing fosmid and statistically phased haplotypes" — Results (impact of phasing error on MSMC)
- **Access:** full text (PMC5223516)

</details>

**Weaknesses and contradictions:** none found in the sources read.

<hr class="entry-sep" id="src-49">

### Schiffels and Durbin: unphased data and switch errors in MSMC

In MSMC, population size estimates from unphased data stay fairly accurate, but relative cross-coalescence rates are less accurate and unphased sites create severe artifacts in recent time intervals. This entry is the phasing view of the same study as the section 2 entry about unphased sites.

- **Source:** Schiffels S, Durbin R (2014). Inferring human population size and separation history from multiple genome sequences. *Nat Genet* 46:919-925. [doi:10.1038/ng.3015](https://doi.org/10.1038/ng.3015)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** Simulated datasets with one or both individuals unphased; real data from nine human populations phased with SHAPEIT2 versus family-trio phasing for CEU and YRI.
- **Tested:** How unphased sites and phasing errors affect MSMC size and cross-coalescence estimates.
- **Found:** Population size estimates stayed fairly accurate with unphased data (biased at both ends of the time range), but relative cross coalescence rates were less accurate and unphased sites created severe artifacts in recent time intervals.
  > "As shown in Supplementary Figure 5 , population size estimates based on unphased data are still relatively accurate, although with biases at the two ends of the analyzed time range" — Results
  > "Relative cross coalescence rate estimation based on partially or fully unphased data is less accurate and more biased in the distant past" — Results
  > "From a direct comparison with triophased data we find that population size estimates are better if unphased sites are included in the analysis (taken as multiple observations in the HMM, see below) while for relative cross coalescence rate estimates, unphased sites generate severe artifacts in recent time intervals" — Online Methods
- **Access:** full text (PMC4116295)

</details>

**Weaknesses and contradictions:** Same study as the section 2 entry (Schiffels and Durbin: unphased sites must not leave artificial homozygous blocks); the two entries describe two handlings of unphased sites (remove them with their blocks versus include them as multiple observations) and the page does not say which is preferable. Simulated and human data; supplementary figures not opened (page: Access line of the other entry).

<hr class="entry-sep" id="src-50">

### Cousins et al. 2024 (PSMC+): background selection simulated with an exon map

With SLiM simulations that include an exon map and a distribution of fitness effects, the authors measured how background selection biases PSMC and tested a correction (PSMC+) using a map of background selection or distance to exons. PSMC underestimated Ne by about 15% at all times but the general shape of the curve was accurate.

- **Source:** Cousins T, Tabin D, Patterson N, Reich D, Durvasula A (2024). Accurate inference of population history in the presence of background selection. bioRxiv (preprint). [doi:10.1101/2024.01.18.576291](https://doi.org/10.1101/2024.01.18.576291)

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** SLiM forward simulations with an exon map, a distribution of fitness effects (DFE) and a recombination map; PSMC and the authors' corrected method PSMC+.
- **Tested:** How background selection (BGS) biases PSMC, and whether a correction using a B-map or distance to exons removes the bias.
- **Found:** PSMC underestimated Ne by about 15% at all times under BGS, but the general shape of the curve was accurate; the correction needs a B-map or distance-to-exon information.
  > "PSMC, in contrast, produced biased estimates of effective population size (15% relative bias" — Results 4.1
  > "we find empirically that the general shape is accurate" — Results 4.1
- **Access:** full text (bioRxiv preprint); a peer-reviewed version was not found. Not the same paper as Cousins, Scally and Durbin 2025 (cobraa).

</details>

**Weaknesses and contradictions:** Preprint; a peer-reviewed version was not found (page: Access line). PSMC+ is the authors' own corrected method and needs a B-map or distance-to-exon information; no peer-reviewed test on non-model rodents (page: Gaps item 6). Differs from Johri 2021 (doi:10.1093/molbev/msab050), where background selection led MSMC to mis-infer growth after masking.

<hr class="entry-sep" id="src-51">

### Simulated recombination-rate and mutation-rate heterogeneity

In simulations, the authors varied the recombination rate five-fold along 40 Mb and the mutation rate between scaffolds. Recombination heterogeneity gave no strong bias but more variance and waves, and could give a false two-fold Ne variation; a mutation-rate change between scaffolds made the history poorly estimated. Li and Durbin found PSMC close to the truth with variable mutation rate and hotspots.

- **Source:** Sellinger T, Abu Awad D, Tellier A (2021), see section 2. [doi:10.1111/1755-0998.13416](https://doi.org/10.1111/1755-0998.13416) (preprint: [doi:10.1101/2020.07.23.217091](https://doi.org/10.1101/2020.07.23.217091))

<details markdown="1">
<summary>Details: data, methods, results, quotes</summary>

- **Data:** simulations; recombination rate varied 5-fold along 40 Mb or between scaffolds; mutation rate varied between scaffolds. Li and Durbin 2011 (single simulated sequence, variable mutation rate and hotspots) is quoted by the survey as the contrast.
- **Tested:** The effect of rate heterogeneity on the inferred demography.
- **Found:** Recombination-rate heterogeneity gave no strong bias but more variance and "waves", and could give a false two-fold Ne variation. A mutation-rate change between scaffolds made the demography poorly estimated; Li and Durbin found PSMC close to the truth with variable mutation rate and hotspots.
  > "when recombination rate is heterogeneous along the genome by a factor 5, it is not untypical to falsely estimate a two-fold variation of Ne even though the true Ne is constant in time" — Results
  > "if the mutation rate changes from one scaffold to the other, demographic history is poorly estimated" — Results
  > "To test the robustness of the model, we introduced variable mutation rates and recombination hotspots in the simulation" — Li and Durbin 2011, Results
- **Access:** Sellinger: full text of the bioRxiv v2 preprint, journal version not read. Li and Durbin: full text (see sections 2 and 4).

</details>

**Weaknesses and contradictions:** Simulations only; journal version not read (page: Access line). Differs from Li and Durbin 2011 (doi:10.1038/nature10231), who found PSMC close to the truth with variable mutation rate and hotspots (page: Found line; their test used a single simulated sequence). Differs from Ishigohoka and Liedvogel 2025 (doi:10.1093/genetics/iyaf004), where high-recombining regions systematically biased MSMC2 and Relate.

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
