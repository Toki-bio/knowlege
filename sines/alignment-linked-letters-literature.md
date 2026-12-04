---
title: Beyond the consensus - linked letters in repeat alignments, published sources
type: reference
---

> Type: reference

# Beyond the consensus: linked letters in repeat alignments, published sources one by one

**The question.** A consensus line, even with lower-case letters and IUPAC codes, shows only what is most common at each
position. A profile adds the share of every letter at every position. Neither shows how positions are linked across
copies: "copies with T at position 5 nearly always have C at position 16", or "these three letters travel together in
12 of 100 copies". The owner's idea (December 2026, first called the "4D consensus"; the name is a placeholder,
not a claim about dimensions) is a representation of a SINE alignment that keeps the letter shares and adds a table of
letter combinations: which letters at which positions are carried together by which copies, how often, and whether
more often than chance. The final aim is to test which combinations come back in every independent random sample of
about 100 copies of a family. This page lists every published source found while working on that idea, what each says
in plain words, and where it falls short.

**Abbreviations.** SINE = short interspersed element; Alu = the primate SINE; CpG = a C followed by G, which mutates
about ten times faster than other sites, mostly to TpG or CpA; MSA = multiple sequence alignment; MI = mutual
information (how much knowing the letter at one position tells about the letter at another); LD = linkage
disequilibrium; HMM = hidden Markov model; FCA = formal concept analysis; MDL = minimum description length; MaxEnt =
maximum entropy; ETI = error-tolerant itemset; AFI = approximate frequent itemset; FDR = false discovery rate.
Words used throughout: an **item** is one letter at one position (for example "153T"); a **set** or **itemset** is
several items; the **carriers** of a set are the copies that have all its items; a **closed set** is a set that
cannot be made larger without losing a carrier; a **null** is a randomised version of the data used to see what
chance alone gives.

**How each entry was made.** The sources come from the working record `C:\work\SINE_discriminator\consensus_4d_idea.md`
(3-4 December 2026), where they were found by several literature searches and read to different depths. Each entry
states how it was read: *read in full (main session)*; *read in full by an agent* (a Sonnet subagent; its claims were
not all re-checked); *abstract only*; *web page only*; or *not read* (title and DOI matched in Crossref, content known
only from other papers or from a search summary). Every quote on this page was matched word for word against the text
extracted from the PDF (line breaks and line-end hyphens ignored) on 2026-12-04; 73 of 73 matched. Later the same day five entries (Faulkner & Jurka 1988, Jurka & Milosavljevic 1991, Styles & Brookfield 2007 and 2009, Wacholder et al. 2014) were re-read page by page by agents against the goal above; every quote added from them was matched against the per-page PDF text (the scanned MASE note against its page image), and their claims were checked in the main session. Twenty entries first read by agents were then re-checked the same way, each by a second agent that marked every claim of the entry as supported, wrong, not found or overstated (Yang 2001, Liu 2005, Gupta 2008, Besson 2006, Pensa & Boulicaut 2005, Kuznetsov & Ignatov 2009, Buzmakov 2015, Seppänen & Mannila 2004, Webb 2007, Kirsch 2012, Estabrook et al. 1976, Archie 1989, Faith & Cranston 1991, Chow & Liu 1968, Keich & Pevzner 2002, Agrawal et al. 1993, Hanhijärvi et al. 2009, Vreeken et al. 2011, Tatti & Vreeken 2012, Liu et al. 2006); wrong and overstated claims were corrected. Five sources known before only from search summaries were then read in full from open-access text (Galeone 2024 in the main session; Al Khalaf 2022, Chen 2016, Wheeler 2014 and Keilwagen & Grau 2015 by agents, quotes checked by script), and the COSEG entry was rewritten from its source code. On 2026-12-04 the owner supplied PDFs of Labuda & Striker 1989 and Jurka & Zuckerkandl 1991, the last two unread papers of section 1; both were read page by page by agents, their quotes checked by script, and the numbers taken from the Labuda scan confirmed on its page images. Reading notes: `C:\work\aln_combos\reading\`. Quotes shown inside an entry's running text that come from an abstract or a web page are marked as such and were not checked against a PDF. PDFs:
`C:\work\aln_combos\`, `C:\Temp\lit\`, `C:\work\ALU_audit\literature\`. Only sources relevant to the question are
listed; leads from the record that are not (Alu nomenclature, generic summaries without a source) are left out. 78 entries (80 papers; two entries cover a conference paper and its journal version). Titles, authors, volumes and pages of every DOI were checked in Crossref on 2026-12-04.

---

<!-- lit-index:start -->
<nav class="lit-index" markdown="0">
<h2 id="index-of-works">Index of works (78)</h2>
<p class="lit-index-sec">1. SINE and Alu subfamily studies that looked at linked positions</p>
<ol><li value="1"><a href="#src-1">Jurka &amp; Smith 1988 - A fundamental division in the Alu family of repeated sequences</a></li><li value="2"><a href="#src-2">Britten et al. 1988 - Sources and evolution of human Alu repeated sequences</a></li><li value="3"><a href="#src-3">Faulkner &amp; Jurka 1988 - Multiple aligned sequence editor (MASE)</a></li><li value="4"><a href="#src-4">Quentin 1988 - The Alu family developed through successive waves of fixation closely connected with primate lineage history</a></li><li value="5"><a href="#src-5">Quentin 1989 - Successive waves of fixation of B1 variants in rodent lineage history</a></li><li value="6"><a href="#src-6">Labuda &amp; Striker 1989 - Sequence conservation in Alu evolution</a></li><li value="7"><a href="#src-7">Milosavljevic et al. 1989 - Informed parsimonious inference of prototypical genetic sequences</a></li><li value="8"><a href="#src-8">Jurka &amp; Milosavljevic 1991 - Reconstruction and analysis of human Alu genes</a></li><li value="9"><a href="#src-9">Jurka &amp; Zuckerkandl 1991 - Free left arms as precursor molecules in the evolution of Alu sequences</a></li><li value="10"><a href="#src-10">Quentin 1992 - Fusion of a free left Alu monomer and a free right Alu monomer at the origin of the Alu family in the primate genomes</a></li><li value="11"><a href="#src-11">Quentin 1992 - Origin of the Alu family: a family of Alu-like monomers gave birth to the left and the right arms of the Alu elements</a></li><li value="12"><a href="#src-12">Price et al. 2004 - Whole-genome analysis of Alu repeat elements reveals complex evolutionary history</a></li><li value="13"><a href="#src-13">Cordaux et al. 2004 - Retrotransposition of Alu elements: how many sources?</a></li><li value="14"><a href="#src-14">Styles &amp; Brookfield 2007 - Analysis of the features and source gene composition of the AluYg6 subfamily of human retrotransposons</a></li><li value="15"><a href="#src-15">Styles &amp; Brookfield 2009 - Source gene composition and gene conversion of the AluYh and AluYi lineages of retrotransposons</a></li><li value="16"><a href="#src-16">Wacholder et al. 2014 - Inference of transposable element ancestry</a></li><li value="17"><a href="#src-17">Hubley R. COSEG: identify repeat subfamilies using co-segregating mutations (software).</a></li><li value="18"><a href="#src-18">Al Khalaf et al. 2022 - Analysis of co-occurring and mutually exclusive amino acid changes and detection of convergent and divergent evolution events in SARS-CoV-2. <em>Computational and Structural Biotechnology Journal</em> 20:4238-4250</a></li><li value="19"><a href="#src-19">Hossain et al. 2013 - Improved multiple sequence alignments using coupled pattern mining (ARMiCoRe)</a></li><li value="20"><a href="#src-20">Chen et al. 2016 - Rules of co-occurring mutations characterize the antigenic evolution of human influenza A/H3N2, A/H1N1 and B viruses</a></li><li value="21"><a href="#src-21">Galeone et al. 2024 - Evolutionary insights from association rule mining of co-occurring mutations in influenza hemagglutinin and neuraminidase</a></li></ol>
<p class="lit-index-sec">2. Covariation, compatibility and networks in older biology</p>
<ol><li value="22"><a href="#src-22">Gutell et al. 1986 - Higher order structure in ribosomal RNA</a></li><li value="23"><a href="#src-23">Gutell et al. 1992 - Identifying constraints on the higher-order structure of RNA: continued development and application of comparative sequence analysis methods</a></li><li value="24"><a href="#src-24">Hudson &amp; Kaplan 1985 - Statistical properties of the number of recombination events in the history of a sample of DNA sequences</a></li><li value="25"><a href="#src-25">Le Quesne 1969 - A method of selection of characters in numerical taxonomy</a></li><li value="26"><a href="#src-26">Estabrook et al. 1976 - A mathematical foundation for the analysis of cladistic character compatibility</a></li><li value="27"><a href="#src-27">Meacham &amp; Estabrook 1985 - Compatibility methods in systematics</a></li><li value="28"><a href="#src-28">Archie 1989 - A randomization test for phylogenetic information in systematic data</a></li><li value="29"><a href="#src-29">Faith &amp; Cranston 1991 - Could a cladogram this short have arisen by chance alone?</a></li><li value="30"><a href="#src-30">Bandelt &amp; Dress 1992 - Split decomposition: a new and useful approach to phylogenetic analysis of distance data</a></li><li value="31"><a href="#src-31">Bandelt et al. 1995 - Mitochondrial portraits of human populations using median networks</a></li><li value="32"><a href="#src-32">Chow &amp; Liu 1968 - Approximating discrete probability distributions with dependence trees</a></li><li value="33"><a href="#src-33">Zhang &amp; Marr 1993 - A weight array method for splicing signal analysis</a></li><li value="34"><a href="#src-34">Keich &amp; Pevzner 2002 - Finding motifs in the twilight zone</a></li></ol>
<p class="lit-index-sec">3. How alignments and linked positions are drawn</p>
<ol><li value="35"><a href="#src-35">Schneider &amp; Stephens 1990 - Sequence logos: a new way to display consensus sequences</a></li><li value="36"><a href="#src-36">Wheeler et al. 2014 - Skylign: a tool for creating informative, interactive logos representing sequence alignments and profile hidden Markov models</a></li><li value="37"><a href="#src-37">Keilwagen &amp; Grau 2015 - Varying levels of complexity in transcription factor binding motifs</a></li><li value="38"><a href="#src-38">Grau et al. 2019 - DepLogo: visualizing sequence dependencies in R. <em>Bioinformatics</em> 35:4812-4814</a></li><li value="39"><a href="#src-39">Barrett et al. 2005 - Haploview: analysis and visualization of LD and haplotype maps</a></li><li value="40"><a href="#src-40">Marnetto &amp; Huerta-Sánchez 2017 - Haplostrips: revealing population structure through haplotype visualization</a></li><li value="41"><a href="#src-41">Lex et al. 2014 - UpSet: visualization of intersecting sets</a></li><li value="42"><a href="#src-42">Conway et al. 2017 - UpSetR: an R package for the visualization of intersecting sets and their properties</a></li><li value="43"><a href="#src-43">Alsallakh &amp; Ren 2017 - PowerSet: a comprehensive visualization of set intersections</a></li><li value="44"><a href="#src-44">Alsallakh et al. 2016 - The state-of-the-art of set visualization</a></li><li value="45"><a href="#src-45">Alsallakh et al. 2013 - Radial Sets: interactive visual analysis of large overlapping sets</a></li><li value="46"><a href="#src-46">Kosara et al. 2006 - Parallel Sets: interactive exploration and visual analysis of categorical data</a></li><li value="47"><a href="#src-47">Inselberg 1985 - The plane with parallel coordinates</a></li></ol>
<p class="lit-index-sec">4. Mathematics of sets: frequent itemsets, closed sets and concept lattices</p>
<ol><li value="48"><a href="#src-48">Agrawal et al. 1993 - Mining association rules between sets of items in large databases</a></li><li value="49"><a href="#src-49">Wille 1982 - Restructuring lattice theory: an approach based on hierarchies of concepts</a></li><li value="50"><a href="#src-50">Pasquier et al. 1999 - Discovering frequent closed itemsets for association rules</a></li><li value="51"><a href="#src-51">Stumme et al. 2002 - Computing iceberg concept lattices with TITANIC</a></li><li value="52"><a href="#src-52">Zaki &amp; Hsiao 2002 - CHARM: an efficient algorithm for closed itemset mining</a></li><li value="53"><a href="#src-53">Calders &amp; Goethals 2002 - Mining all non-derivable frequent itemsets</a></li><li value="54"><a href="#src-54">Prelić 2006 - A systematic comparison and evaluation of biclustering methods for gene expression data</a></li><li value="55"><a href="#src-55">Kuznetsov 2007 - On stability of a formal concept</a></li><li value="56"><a href="#src-56">Rosas et al. 2019 - Quantifying high-order interdependencies via multivariate extensions of the mutual information</a></li><li value="57"><a href="#src-57">Battiston 2020 - Networks beyond pairwise interactions: structure and dynamics</a></li><li value="58"><a href="#src-58">Torres et al. 2021 - The why, how, and when of representations for complex systems</a></li><li value="59"><a href="#src-59">Chan et al. 2013 - Topology of viral evolution</a></li></ol>
<p class="lit-index-sec">5. Sets that tolerate decay, and how stable a set is</p>
<ol><li value="60"><a href="#src-60">Yang et al. 2001 - Efficient discovery of error-tolerant frequent itemsets in high dimensions</a></li><li value="61"><a href="#src-61">Liu et al. 2005 - Mining approximate frequent itemsets from noisy data</a></li><li value="62"><a href="#src-62">Gupta et al. 2008 - Quantitative evaluation of approximate frequent pattern mining algorithms</a></li><li value="63"><a href="#src-63">Besson et al. 2006 - Constraint-based mining of fault-tolerant patterns from Boolean data</a></li><li value="64"><a href="#src-64">Pensa &amp; Boulicaut 2005 - From local pattern mining to relevant bi-cluster characterization</a></li><li value="65"><a href="#src-65">Kuznetsov &amp; Ignatov 2009 - Concept stability for constructing taxonomies of web-site users</a></li><li value="66"><a href="#src-66">Klimushkin et al. 2010 - Approaches to the selection of relevant concepts in the case of noisy data</a></li><li value="67"><a href="#src-67">Babin &amp; Kuznetsov 2012 - Approximating concept stability</a></li><li value="68"><a href="#src-68">Buzmakov et al. 2014 - Concept stability as a tool for pattern selection</a></li><li value="69"><a href="#src-69">Buzmakov et al. 2015 - On mining complex sequential data by means of FCA and pattern structures</a></li><li value="70"><a href="#src-70">Houari 2018 - Contributions to biclustering of microarray data using formal concept analysis</a></li></ol>
<p class="lit-index-sec">6. Is a set more than chance? Nulls, significance and short summaries</p>
<ol><li value="71"><a href="#src-71">Seppänen &amp; Mannila 2004 - Dense itemsets</a></li><li value="72"><a href="#src-72">Gionis et al. 2006 - Assessing data mining results via swap randomization</a></li><li value="73"><a href="#src-73">Webb 2007 - Discovering significant patterns</a></li><li value="74"><a href="#src-74">Hanhijärvi et al. 2009 - Tell me something I don't know: randomization strategies for iterative data mining</a></li><li value="75"><a href="#src-75">De Bie 2011 - Maximum entropy models and subjective interestingness: an application to tiles in binary databases</a></li><li value="76"><a href="#src-76">Vreeken et al. 2011 - Krimp: mining itemsets that compress</a></li><li value="77"><a href="#src-77">Kirsch et al. 2012 - An efficient rigorous approach for identifying statistically significant frequent itemsets</a></li><li value="78"><a href="#src-78">Tatti &amp; Vreeken 2012 - Comparing apples and oranges: measuring differences between exploratory data mining results</a></li></ol>
</nav>
<!-- lit-index:end -->

## 1. SINE and Alu subfamily studies that looked at linked positions

<hr class="entry-sep" id="src-1">

### Jurka J, Smith T (1988). A fundamental division in the Alu family of repeated sequences. *PNAS* 85:4775-4778.

[doi:10.1073/pnas.85.13.4775](https://doi.org/10.1073/pnas.85.13.4775) · Read: in full (main session), PDF `C:\work\ALU_audit\literature\jurka-smith-1988-a-fundamental-division-in-the-alu-family-of-repeated-sequences.pdf`

The first split of Alu into subfamilies by "diagnostic positions": positions where groups of copies share a letter
that differs from the others. The positions were found with a "column-correlation" function of a sequence editor
(the MASE editor, Faulkner & Jurka 1988, below), first written to find compensatory mutations in RNA. The paper gives
one higher-order count: 16 copies carry T at 244 and A at 272 together, and 14 of them also carry an extra A at 264.
Characteristic letters are written in capitals (major) and lower case (minor) in the consensus figure, and the
subfamily consensuses differ only inside CpG doublets. This is the oldest source for the exact idea "letters that go
together mark a lineage".

**Key points.**
- Diagnostic positions with base counts per subfamily (Table 1); one triple counted by hand; no expected count, no systematic scan of combinations.
- Case of letters used to show major and minor characteristic bases.
- The differences between subfamilies sit in CpG doublets, the fastest-mutating sites, so chemistry and lineage are mixed at exactly the diagnostic positions.

**⚠ Weaknesses and contradictions.** One hand-picked triple, no test against chance. That the diagnostic positions are CpG sites means some links could be repeated CpG decay rather than shared ancestry; Price et al. 2004 (doi:10.1101/gr.2693004) later excluded CpG pairs for this reason.

<details markdown="1">
<summary>Quotes</summary>

- "16 sequences containing simultaneously thymine at position 244 and adenine at position 272" (p. 2)
- "14 of the above 16 sequences contain an extra adenine in position 264" (p. 2)
- "originally designed to perform automatic searches for compensatory mutations" (about the column-correlation function)
- "major and minor characteristic bases"
- "exclusively within CpG doublets"

</details>

<hr class="entry-sep" id="src-2">

### Britten RJ, Baron WF, Stout DB, Davidson EH (1988). Sources and evolution of human Alu repeated sequences. *PNAS* 85:4770-4774.

[doi:10.1073/pnas.85.13.4770](https://doi.org/10.1073/pnas.85.13.4770) · Read: in full (main session), PDF `C:\work\ALU_audit\literature\britten_1988_pnas.pdf`

Published next to Jurka & Smith 1988 in the same issue. Its argument for subfamilies is exactly the linked-letters
argument: certain changes from the consensus come together in the same copies, so if a copy has one change of such a
set it almost surely has the others; without this correlation, subfamily boundaries would be arbitrary. Fig. 2 is an
early display close to the owner's idea: 30 Alu copies, ordered by how far they are from the consensus, shown only at
the diagnostic positions, with matches as dots, so the blocks of shared changes stand out; a sample of CpG positions is
drawn below to show that changes there have no pattern. Table 1 lists the 26 diagnostic positions that define four
classes with the share of the dominant letter in each class. The authors estimate the chance of misclassifying a new
copy from all 26 positions at under 0.1 % in the worst case. A separate check (Fig. 3) shows that changes at the other,
non-diagnostic non-CpG positions occur independently of each other (slope 0.52 against an expected 1/2).

**Key points.**
- Subfamily reality is argued from correlated changes, in the owner's terms: from sets of items with many shared carriers.
- Fig. 2: copies by divergence × diagnostic positions, dots for matches; a display of the carrier matrix restricted to linked positions.
- CpG positions are set aside because repeated independent changes there break the pattern.
- Independence of changes at the remaining positions is tested, a simple null for "not linked".

**⚠ Weaknesses and contradictions.** The correlation is shown by display and by the misclassification estimate, not by
an expected count for each set; the 26 positions were chosen by eye from the data that then classify. The classes are
treated as successive waves from one source; Cordaux et al. 2004 (doi:10.1016/j.tig.2004.07.012) later showed many
secondary sources within subfamilies, which a four-class table cannot show.

<details markdown="1">
<summary>Quotes</summary>

- "Our evidence for subfamily structure is that particular groups of mutations are correlated."
- "there is a very high probability that the other mutations of that set will be present in that sequence"
- "but the boundaries would be totally arbitrary" (what would follow without such correlation)
- "All matches to consensus are shown as periods" (Fig. 2 legend)
- "to show the lack of pattern in the sharing of mutations at these hot spots" (about CpG positions)

</details>

<hr class="entry-sep" id="src-3">

### Faulkner DV, Jurka J (1988). Multiple aligned sequence editor (MASE). *Trends in Biochemical Sciences* 13:321-322.

[doi:10.1016/0968-0004(88)90129-6](https://doi.org/10.1016/0968-0004%2888%2990129-6) · Read: in full (main session), PDF `C:\work\aln_combos\0968-00042990129-6.pdf` (scanned; the text layer is noisy and mixes the two columns; re-read from page images by an agent and checked against the page-2 image in the main session, notes `C:\work\aln_combos\reading\faulkner1988_notes.md`)

A two-page note on the alignment editor that Jurka & Smith 1988 used. Its window display lets the user place any two
alignment columns side by side. Its COLUMN-CORRELATION function counts, for any two positions, how often both differ
and how often only one differs. The differences are taken either against a reference sequence (the order of the copies
does not matter) or against each copy's nearest neighbour in the alignment (the order matters), and a probability of
the observed simultaneous and non-simultaneous changes is given. It was written to find compensatory changes in RNA
structure and was used for Alu classification.

**Key points.**
- The first tool found that tests pairs of positions for changes that go together, with a probability; pairs only.
- Two reference choices: a fixed reference sequence, or the neighbour copy (a simple way to follow a lineage order).

**⚠ Weaknesses and contradictions.** Pairs only, no sets of three or more; the output is totals of simultaneous and
non-simultaneous differences, with no list of the copies that carry them. The method for the probability is one
phrase: it "is evaluated using the binominal formula" (spelled so in print), over the whole set; no formula, threshold
or correction is given, and the method is left to Jurka & Smith 1988 (then in press). Against a single reference, CpG decay at two sites makes false pairs, the problem later handled by
Price et al. 2004 (doi:10.1101/gr.2693004) and Cordaux et al. 2004 (doi:10.1016/j.tig.2004.07.012).

<details markdown="1">
<summary>Quotes</summary>

- "the window display permits any two columns of characters be placed next to each other"
- "sequence (order independent), or to its nearest neighbor (order dependent)"
- "The probability of simultaneous and non-simultaneous base variations in the whole set is evaluated using the binominal formula" (read from the page image)

</details>

<hr class="entry-sep" id="src-4">

### Quentin Y (1988). The Alu family developed through successive waves of fixation closely connected with primate lineage history. *Journal of Molecular Evolution* 27:194-202.

[doi:10.1007/bf02100074](https://doi.org/10.1007/bf02100074) · Read: in full (main session), PDF `C:\work\aln_combos\bf02100074.pdf`

168 human Alu copies aligned to a consensus. For each position the shares of the four letters and of gaps were
counted; Fig. 2 prints the consensus with the second and third letters underneath wherever they occur in more than
10 % of copies, a per-position letter-share display like the first layer of the owner's idea. Only "very frequent base
changes" (present in 10-50 % of copies) were kept, each coded as present or absent in each copy; this copies ×
changes table was analysed by correspondence analysis and automatic classification, so copies that share the same
frequent changes fall together. Groups A-F result. Fig. 5 shows the copies of each group at the used positions only,
with boxes around changes carried by more than 70 % of a group: an early table of which changes travel together in
which copies. CpG-linked changes add little to separating the groups.

**Key points.**
- Items = frequent (position, change) pairs; data = binary copies × items table; groups found from shared items.
- Fig. 2 (letter shares per position) and Fig. 5 (group × position blocks) are two early displays near the 4D idea.
- The 10-50 % window removes nearly fixed and rare changes before any analysis.

**⚠ Weaknesses and contradictions.** Correspondence analysis finds directions of variation, not explicit sets with
counts and expected values; no test that a group is more than chance. Group E was later split in two by Jurka &
Milosavljevic 1991 (doi:10.1007/bf02515383) with a significance test.

<details markdown="1">
<summary>Quotes</summary>

- "only the very frequent base changes (between 10% and 50%) have been considered"
- "two sequences will be similar if they have the same very frequent base changes in common"
- "are shown below the first base when they were present in more than 10% of the Alu sequences" (Fig. 2 legend)
- "Base changes related to the lability of CpG make little contribution to group discrimination"

</details>

<hr class="entry-sep" id="src-5">

### Quentin Y (1989). Successive waves of fixation of B1 variants in rodent lineage history. *Journal of Molecular Evolution* 28:299-305.

[doi:10.1007/bf02103425](https://doi.org/10.1007/bf02103425) · Read: in full (main session), PDF `C:\work\aln_combos\bf02103425.pdf`

The 1988 method applied to 51 mouse B1 copies (the frequent-change threshold here is above 15 %). Using all frequent
changes separated the copies poorly; using only positions outside CpG gave at least six B1 subfamilies. Six C-group
copies carry changes typical of the B group, and the author suggests they came from a recombined C+B element. Rat and
Chinese hamster B1 copies are placed against the mouse groups.

**Key points.**
- The same binary copies × frequent-changes table, now for a rodent SINE.
- Removing CpG positions is what made the groups visible: CpG decay hides lineage links.
- A mixed copy (letters of two groups) is noted and read as recombination.

**⚠ Weaknesses and contradictions.** 51 copies is a small sample; no test that the six groups are more than chance.
The recombination reading of the mixed copies is the author's guess ("tempting to speculate"); gene conversion or
parallel change would give the same pattern (compare Styles & Brookfield 2009 on gene conversion in Alu,
listed below).

<details markdown="1">
<summary>Quotes</summary>

- "A correspondence analysis on positions that do not occur in a CpG distinguish at least six possible B1 subfamilies"
- "it is tempting to speculate that these sequences arose from a recombined element of the C and B groups"

</details>

<hr class="entry-sep" id="src-6">

### Labuda D, Striker G (1989). Sequence conservation in Alu evolution. *Nucleic Acids Research* 17:2477-2491.

[doi:10.1093/nar/17.7.2477](https://doi.org/10.1093/nar/17.7.2477) · Read: in full by an agent, all 15 pages (owner's PDF `C:\work\library_pdfs\Labuda_1989_src-6.pdf`, a scan with OCR); quotes checked by script, and Table II, the rates and the Figure 1 legend confirmed on the page images in the main session

The null model this idea needs, built one position at a time. Labuda and Striker take the 47 Alu copies of the Kariya
alignment, split them into the families of Jurka and Smith, and ask whether the substitutions left inside a family
look like independent random decay: Poisson at ordinary positions, binomial at the 18 CpG positions, with the expected
values drawn as circles over the observed histogram. Their consensus is built with CpG given priority over the plain
majority letter ("if following a C nucleotide a position had a majority of A's, but some G's, a G was chosen"),
because a majority TG or CA at a former CpG site is decay, not the ancestral state. The CpG clock is measured, not
assumed: k/m near 21, "a 10.5-fold greater mutational rate per nucleotide in CG compared to non-CG random positions"
(Table II; family ages 55, 31, 24 and 18 Myr for J, Sa, Sc, Sb).

What matters for the table here is the logic, not the statistics: positions that stand far above the expected
distribution are the evidence that the copies are not one family. "This justifies separation of the sequences into
families" (p. 2479), and the leftover non-random positions turn out to be exactly the variant positions of the Sa
family, which they therefore suspect is itself composite (p. 2482). An excess over independent decay is subfamily
structure.

**Key points.**
- Observed against expected, per position, with CpG on its own clock: the closest thing on this page to a null for a
  decaying repeat family. Combinations of two or more positions are never counted.
- Carriers: copies are assigned to families only; the listing was "available from the authors" in 1989.
- One set of copies, no second sample, no hold-out.

**⚠ Weaknesses and contradictions.** The fit is judged by eye on histograms, with no test statistic anywhere, and the
rate is estimated from the same data. Worse for this purpose, positions with more than five substitutions are removed
before the Poisson fit, so the very positions a combination test is about are taken out first. Gaps are dropped. The
OCR of this scan is unreliable, so every number above was read off the page image.

<hr class="entry-sep" id="src-7">

### Milosavljevic A, Haussler D, Jurka J (1989). Informed parsimonious inference of prototypical genetic sequences. *Proceedings of the Second Annual Workshop on Computational Learning Theory (COLT)*, pp. 102-117.

[doi:10.1016/b978-0-08-094829-4.50010-6](https://doi.org/10.1016/b978-0-08-094829-4.50010-6) · Read: in full by an agent, all 16 pages (owner's PDF `C:\work\library_pdfs\Milosavljevic_1989_src-7.pdf`); quotes checked by script, and Figure 4 with the Alu sample size confirmed on the page image in the main session

MASC infers the source sequences ("prototypes") of repeat subfamilies from their copies by minimum-length encoding.
The code sends the prototypes, then for each copy which prototype it came from, then at each position a flag for
mutated or not, then the replacement letter; a split into two prototypes is kept only when it makes the whole code
shorter. There is no P value anywhere: the bits saved against the cost of describing one more prototype is the whole
criterion, and if the saving does not pay, the answer is "no split". Within a class, positions are assumed to mutate
independently, so nothing is ever computed for a combination of positions, and copies are assigned to one prototype
by majority vote rather than listed per combination.

**The one experiment here that this idea needs.** They took the Alu sample of 126 copies, about 400 letters each, and
halved it repeatedly, taking every second sequence. At half (63 copies) the J/S split was still recovered, with no
disagreement, in 5 of 10 trials. At a quarter (about 31 copies), and at every smaller size, the answer was "no split"
(Figure 4, p. 113, confirmed on the page image). The dotted branches of their trees mark splits that local search kept
finding but that the code length refused, and they write: "With more sequences available, these splits may also be
inferred." So the question of whether a grouping survives in a subsample was asked here in 1989, and the answer was a
sample-size threshold, not a stable set of positions — a warning for any plan built on samples of about 100 copies.

**Key points.**
- Bits saved instead of observed against expected; an over-fitting penalty, not a test of chance.
- CpG is named as the missing ingredient ("the correct inference depends" on it) but is not modelled; the authors say
  ad-hoc simulations suggest modelling it would help Alu classification a lot.
- On Alu the main J/S split of Jurka and Smith came out with one sequence in disagreement; the S/a and S/b,c
  subfamilies reached only about 10% accuracy even after 100 local-search restarts, and no J subfamilies were found.

**⚠ Weaknesses and contradictions.** The subsampling is nested halving of one sample, not independent draws, so it
measures how little data the method tolerates, not whether a grouping recurs. Repeated restarts measure search
stability, not sample stability. There are no carrier lists and no combination counts. The authors state that the
experiments dropped the cost of encoding the noise distributions, so the criterion actually used is incomplete. Gaps,
copy age and gene conversion are not addressed.

<hr class="entry-sep" id="src-8">

### Jurka J, Milosavljevic A (1991). Reconstruction and analysis of human Alu genes. *Journal of Molecular Evolution* 32:105-121.

[doi:10.1007/bf02515383](https://doi.org/10.1007/bf02515383) · Read: in full (main session up to the section on RNA secondary structure; all 17 pages by an agent, its key claims checked in the main session, notes `C:\work\aln_combos\reading\jurka1991_notes.md`), PDF `C:\work\aln_combos\bf02515383.pdf`

Two separate sets of copies: 259 Alu (preliminary set) to find subfamilies, 369 (testing set) to prove them. The
program MASC (Milosavljevic et al. 1989, above) split the preliminary set in two, then split each part again. For each
split, the most diagnostic position is found in the preliminary set. In the testing set that position is hidden, the
copy's subfamily is predicted from its other positions, and the hidden letter is guessed from the predicted subfamily;
a binomial test compares the hits with the best guess for one undivided family (the paper explains it with an assumed
set of 57 test sequences, a worked illustration and not data: 50 right against a best single guess of 37/57, P = 0.0001,
recomputed here as 9.4e-5; the score w = -log10 P). Six subfamilies (J, Sb, Sc, Sp, Sq, Sx) pass at P 0.005, Sp/Sq
exactly at the cut (w = 2.3); the Spq/Sx split is "not proven in the statistically rigorous sense" because its first
test position (272) gave only marginal significance and position 262 was used instead, with an insertion after 264
as independent support. The older Sd (= Quentin's E) is split into Sp and Sq. Diagnostic deletions and insertions were
not used for the classification. Tables give the letter counts at diagnostic positions per subfamily. The authors warn that any
position becomes "diagnostic" if the copies are split by that position alone, and that many diagnostic positions
together are what make a subfamily unlikely to be chance.

**Key points.**
- The earliest test found of whether linked letters predict each other in new copies: hide one, predict it from the rest, on an independent sample.
- Separate discovery and test sets, the design the owner's idea needs for "do the combinations come back".
- Letter counts per subfamily at diagnostic positions; gaps not used.

**⚠ Weaknesses and contradictions.** Each test uses one position per split, not whole sets; the splits are binary and
in a fixed order that the authors say need not match the evolutionary order. The cut-off between diagnostic and
non-diagnostic positions (-log P = 1) is, in their word, arbitrary; no correction for multiple tests is stated. Tables
give letter counts per position only, never the copies that carry several letters together. Subfamilies are treated as copies of one
source gene each; Cordaux et al. 2004 (doi:10.1016/j.tig.2004.07.012) found 10-20 % secondary sources inside young
subfamilies.

<details markdown="1">
<summary>Quotes</summary>

- "Any position can be made trivially diagnostic by splitting the set of sequences according to the bases in that position alone"
- "The larger the number of diagnostic positions, the less likely that they are the result of chance and the more likely they indicate the presence of distinct subfamilies"
- "the most diagnostic position in the sequences from the testing set was hidden"
- "The hidden base was then guessed based on the predicted subfamily membership"
- "MASC was first applied to split the complete preliminary set of Alu sequences into two subfamilies"
- "Assume that a set of 57 test se-" (p. 3, opening the worked illustration)
- "We arbitrarily assume -log P = 1 as a cut-off point between diagnostic and nondiagnostic" (Table 3 legend)
- "statistically rigorous sense, but the independent ev-" (p. 3, continuing "Thus, the split Spq/Sx is not proven in the")

</details>

<hr class="entry-sep" id="src-9">

### Jurka J, Zuckerkandl E (1991). Free left arms as precursor molecules in the evolution of Alu sequences. *Journal of Molecular Evolution* 33:49-56.

[doi:10.1007/bf02100195](https://doi.org/10.1007/bf02100195) · Read: in full by an agent, all 8 pages (owner's PDF `C:\work\library_pdfs\Jurka_1991_src-9.pdf`); quotes checked by script; figure bodies unreadable in the text layer

Free left Alu arms, recognised by a set of positions that must hold together: the ACT triplet at 36-38 with a single T
before and none after, plus G at 28, G at 106, C at 40, T at 48 and a 7SL-like loop apex. The positions were found
mechanically, not by eye: the copies "have been screened for correlated diagnostic differences from the Alu-J
consensus using a column-correlation routine" in MASE (src-3) — the same editor Faulkner and Jurka describe, used here
on real data.

Two warnings for the table matter more than the finding. First, CpG: a letter at a CpG site is a weak item. T at
position 48 is called a poor diagnostic base because CpG decay makes about half the left-arm copies look alike anyway,
and the authors read the CpA against TpG decay products to argue which state came first. Second, gene conversion and
arm swaps can carry a whole set of positions into a copy without common descent, which is exactly the way a
combination can be real and still mean nothing about ancestry. They also note that position numbers are tied to one
gapped alignment, so "letter at position i" is not portable between alignments.

**Key points.**
- A named multi-position signature with its carriers listed (seven independent free arms from eight loci, plus three
  dimeric Alus that carry the pattern as "apparent exceptions").
- No expected count for the signature. The only test in the paper is a chi-squared on arm differences at one T-cell
  receptor locus, used to argue gene conversion.
- Four further diagnostic positions are mentioned but never listed; the set is read off a figure.

**⚠ Weaknesses and contradictions.** Seven copies, one set, no resampling; the authors themselves say the positions
need confirmation on a larger set. Independence of the copies is argued from flanking sequence, not tested. Nothing
here says how the family-defining positions of Jurka and Smith 1988 were found or tested; that paper is only cited.

<hr class="entry-sep" id="src-10">

### Quentin Y (1992). Fusion of a free left Alu monomer and a free right Alu monomer at the origin of the Alu family in the primate genomes. *Nucleic Acids Research* 20:487-493.

[doi:10.1093/nar/20.3.487](https://doi.org/10.1093/nar/20.3.487) · Read: in full (main session), PDF `C:\work\ALU_audit\literature\quentin_1992_nar_FLAM_FRAM.pdf`

The clearest early method for the owner's question. Each item is one base at one position, present or absent in each
copy. Quentin scores every pair of items by how much they occur together (Kullback information) and compares the
score with copies whose columns were shuffled (the bases of each column permuted among copies, which keeps each
column's letter counts but breaks the links). His reasoning: each diagnostic base of a subfamily is linked with all
other diagnostic bases of the same subfamily, so only bases linked to other bases carry information about subfamilies.
Deletions count as items, cut ends are discarded, CpG pairs are set aside. The selected bases form a copies x bases
table that is then grouped by clustering and correspondence analysis.

**Key points.**
- Items = (position, base); pairs tested against a column-permutation null; CpG pairs excluded.
- Output: scores and groups, not counts of copies carrying each combination.

**⚠ Weaknesses and contradictions.** Pairs only, and only scores. The column-permutation null keeps each column but not each copy's number of mutations; Gionis et al. 2006 (doi:10.1145/1150402.1150424) showed that this kind of null makes frequent sets look far more significant than a null that also keeps each row's total, and older copies carry more mutations (Price et al. 2004, doi:10.1101/gr.2693004).

<details markdown="1">
<summary>Quotes</summary>

- "each diagnostic base of one subfamily will be correlated with all the other diagnostic bases of the same subfamily"
- "only the bases correlated to other bases can convey some information"
- "permutes the bases of each column" (the null; Quentin cites the SEQBOOT program and Archie 1989, Faith & Cranston 1991)

</details>

<hr class="entry-sep" id="src-11">

### Quentin Y (1992). Origin of the Alu family: a family of Alu-like monomers gave birth to the left and the right arms of the Alu elements. *Nucleic Acids Research* 20:3397-3401.

[doi:10.1093/nar/20.13.3397](https://doi.org/10.1093/nar/20.13.3397) · Read: in full (main session), PDF `C:\work\ALU_audit\literature\quentin_1992_nar_FAM.pdf`

The companion paper, applying the same linked-base method to the free Alu monomers. Nothing new on the method was
noted in the record beyond the first 1992 paper.

**⚠ Weaknesses and contradictions.** As for the first 1992 paper.

<hr class="entry-sep" id="src-12">

### Price AL, Eskin E, Pevzner PA (2004). Whole-genome analysis of Alu repeat elements reveals complex evolutionary history. *Genome Research* 14:2245-2252.

[doi:10.1101/gr.2693004](https://doi.org/10.1101/gr.2693004) · Read: in full (main session), PDF `C:\work\ALU_audit\literature\price_2004_genomeres.pdf`

The closest published work. Price and colleagues counted, for every pair of positions, how many Alu copies carry two
non-consensus letters together (N12), how many carry each alone (N1, N2), and how many pairs would be expected by
chance; pairs seen far more often than expected (one example: 12 times more) were used to split subfamilies, with a
hypergeometric P value and Bonferroni correction. They met exactly the problems this idea meets. CpG decay creates
false links, so TpG/CpA pairs were removed. Indels were removed. The two letters had to be at least 10 nt apart. Pairs
needed at least 50 co-carriers. And older copies carry more mutations, which inflates all links "by a factor of up to
4/3", so they corrected for copy age. They mention "triples or even n-tuples" but compute only pairs. Their tool is
called AluCode; the method uses the "biprofiles" of Keich & Pevzner 2002. Price's programs were later extended to
triples in the COSEG code (src-17).

**Key points.**
- Pairs, observed vs expected, P values: done. Triples: mentioned, not done. Lists of carriers: not given.
- Copy-age correction: done (the only paper here that did it).
- Table 1C: an all-pairs ratio matrix over 5 positions.

**⚠ Weaknesses and contradictions.** No triples or larger sets, no carrier lists, no counts tabulated per combination, no test of stability across samples. Excluding CpG and indels also removes real lineage signal at those sites (Jurka & Smith 1988 found subfamily differences only in CpG doublets).

<details markdown="1">
<summary>Quotes</summary>

- "overrepresented pairs of nonconsensus nucleotide values, at distinct positions"
- "12 times as many instances as we would expect"
- "a dinucleotide with frequent occurrences of both TpG and CpA has correct consensus CpG"
- "by a factor of up to 4/3" (the copy-age effect)
- "triples or even n-tuples"

</details>

<hr class="entry-sep" id="src-13">

### Cordaux R, Hedges DJ, Batzer MA (2004). Retrotransposition of Alu elements: how many sources? *Trends in Genetics* 20:464-467.

[doi:10.1016/j.tig.2004.07.012](https://doi.org/10.1016/j.tig.2004.07.012) · Read: in full (main session), PDF `C:\work\aln_combos\j.tig.2004.07.012.pdf`

Median-joining networks (software NETWORK 3.1, which takes at most 310 sequences) of 706 copies from the young
human-specific Alu subfamilies. A network draws each distinct sequence type as a circle sized by its number of
copies, joined by substitution steps; unlike a tree it allows ancestors that are still present and nodes with many
branches. Older subfamilies gave "multidimensional reticulations" (loops: the same change appearing on several
branches), which the authors put down to CpG sites; with CpG sites excluded most loops disappeared. Young subfamilies
look star-like around a central type, but secondary types also give rise to copies: 10-20 % of secondary sources make
20-40 % of the members.

**Key points.**
- A network is a display of which copies share which changes, with shared changes as edges; the closest published drawing to a lineage view of linked letters.
- CpG homoplasy is shown directly as loops, and removing CpG positions removes them.
- Many sources per subfamily, not one master gene.

**⚠ Weaknesses and contradictions.** Limited to 310 sequences per network and to young subfamilies; on older ones the
loops make the drawing unreadable, which is the case the owner's set table is meant for. The secondary-source shares
rest on how network nodes are called; Price et al. 2004 (doi:10.1101/gr.2693004) reach a many-source picture by
pairs of positions instead.

<details markdown="1">
<summary>Quotes</summary>

- "showed multidimensional reticulations"
- "When CpG dinucleotides were excluded, most reticulations disappeared from the networks"
- "they allow for persistent ancestral nodes and multifurcations"
- "human Alu subfamilies do not follow a single"

</details>

<hr class="entry-sep" id="src-14">

### Styles P, Brookfield JFY (2007). Analysis of the features and source gene composition of the AluYg6 subfamily of human retrotransposons. *BMC Evolutionary Biology* 7:102.

[doi:10.1186/1471-2148-7-102](https://doi.org/10.1186/1471-2148-7-102) · Read: in full by an agent (all 11 pages; key claims checked in the main session, notes `C:\work\aln_combos\reading\styles2007_notes.md`), PDF `C:\work\ALU_audit\literature\styles_2007_bmcevolbiol.pdf`

380 AluYg6 copies are checked at six diagnostic positions taken beforehand from the RepBase definition of the
subfamily (281 carry all six); extra mutations in each copy relative to the consensus are listed by a script. One pair
is tested: 40 copies carry 153T and 174A together, "significantly more often than would be expected due to parallel
mutation (chi-squared test, p < 0.01)", from the counts of each mutation in the rest of the data (153T: 33 elsewhere,
73 in total; 174A: 2 elsewhere, 42 in total). Such a co-occurring pair is read as a new source gene, giving at least
three active source genes in the subfamily. A second chi-squared test concerns distribution over chromosomes, not
linkage.

**⚠ Weaknesses and contradictions.** The diagnostic positions are fixed beforehand and combinations are not searched:
one pair is tested (no formula given, no correction), and a few other small groups (27 copies with three shared
mutations; 2 copies sharing three rare changes) are reported without a test. Both 153 and 174 are CpG positions and
CpG is not masked, while gene conversion, which the paper itself finds, can also create shared letters. Carriers
are counted for named groups only; per-copy data are in supplementary files not read. No test across samples.

<details markdown="1">
<summary>Quotes</summary>

- "40 elements were identified with all six of the AluYg6 diagnostic mutations along with two additional mutations (153T and 174A)." (p. 6)
- "found together within a single element significantly more often than would be expected due to parallel mutation (chi-squared test, p < 0.01)" (p. 6)
- "We have shown that there at least three active source genes within the AluYg6 subfamily" (p. 9)

</details>

<hr class="entry-sep" id="src-15">

### Styles P, Brookfield JFY (2009). Source gene composition and gene conversion of the AluYh and AluYi lineages of retrotransposons. *BMC Evolutionary Biology* 9:102.

[doi:10.1186/1471-2148-9-102](https://doi.org/10.1186/1471-2148-9-102) · Read: in full by an agent (all 12 pages; key claims checked in the main session, notes `C:\work\aln_combos\reading\styles2009_notes.md`), PDF `C:\work\ALU_audit\literature\styles_2009_bmcevolbiol.pdf`

The same approach for the AluYh and AluYi lineages in human and chimpanzee. Table 2 lists derivative subfamilies as
nested sets of shared mutations, from single mutations to triples, with copy numbers (for example 151T + 131+A + 208T
in 22 copies; counts of a smaller set include the copies with further mutations). The number of source genes is read
as the number of such derivative subfamilies (up to 14 in AluYi6). The only test is binomial, for one CpG site
mutated in 14 of 98 copies: 0.532 % per site, multiplied by the 44 CpG sites gives more than 20 %, so the shared
change is consistent with parallel mutation. Complete gene conversion is found at orthologous loci by comparison with
chimpanzee.

**⚠ Weaknesses and contradictions.** There is no chi-squared test and no expected count for any combination; the sets
are built by hand from fixed diagnostic positions, not searched. The largest pair is shared by only 5 copies, which
the authors say could be a secondary source or parallel mutation. Partial gene conversion cannot be told from back
mutation. Carrier identities only in supplementary alignments. No test across samples.

<details markdown="1">
<summary>Quotes</summary>

- "the probability that a given CpG base in the sequence would be mutated in 14 or more of the sequences is 0.532%" (p. 7)
- "The greatest number of elements sharing a pair of mutations is 5" (p. 7)
- "the copy number of elements with the single mutation includes copies with further shared mutations" (Table 2 note, p. 8)

</details>

<hr class="entry-sep" id="src-16">

### Wacholder AC, Cox C, Meyer TJ, Ruggiero RP, Vemulapalli V, Damert A, Carbone L, et al. (2014). Inference of transposable element ancestry. *PLoS Genetics* 10:e1004482.

[doi:10.1371/journal.pgen.1004482](https://doi.org/10.1371/journal.pgen.1004482) · Read: pp. 1-4 (main session); all 13 pages by an agent (key claims checked in the main session, notes `C:\work\aln_combos\reading\wacholder2014_notes.md`), PDF `C:\work\ALU_audit\literature\wacholder_2014_plosgenet.pdf`

CoSeg splits subfamilies on pairs of sites whose variants co-occur more often than random mutation from the consensus
would give. Wacholder and colleagues then describe each copy by its "discriminatory site sequence", its letters at all
selected sites (73 for LAVA), and infer candidate ancestors by Bayesian MCMC; each copy gets a posterior probability of
descending from each ancestor, drawn as an ancestry network. Sites are added to the set by a Monte Carlo chi-square
test of association (p < .01). Subfamily homogeneity is tested by redrawing each copy's substitutions from the
consensus 1,000 times: "in 12 of the 14 CoSeg subfamilies, deviation from expectations exceeded the deviation among
any of the 1000 resampling replicates", so most CoSeg subfamilies hold more than one source. CpG and gap sites are
excluded; all differences are assumed to come from mutation, not gene conversion or recombination.

**⚠ Weaknesses and contradictions.** Sets of three or more letters are never counted or listed; they exist only as
whole inferred ancestor sequences, and no copy list per combination is given. The resampling redraws mutations onto a
consensus; it does not draw new samples of real copies, which is the owner's stability idea. CpG exclusion removes
the sites where Jurka & Smith 1988 found the subfamily differences; the paper itself notes some CpG sites may be
discriminatory.

<details markdown="1">
<summary>Quote</summary>

- "discriminatory site sequences"
- "We excluded CpG sites from our analysis because their elevated mutation rate violates site independence." (p. 8)
- "assumes that all differences between sequences and their ancestors are the result of mutation, rather than recombination or gene conversion." (p. 8)

</details>

<hr class="entry-sep" id="src-17">

### Hubley R. COSEG: identify repeat subfamilies using co-segregating mutations (software).

[github.com/rmhubley/coseg](https://github.com/rmhubley/coseg) · Read: README and the statistics part of `coseg.c` (main session; commit cea334a, 2024-07-30; local clone `C:\work\aln_combos\lit_wave6\coseg_src`, read only, not run)

The tool behind the CoSeg approach. The program text: "A program to identify repeat subfamilies using significant
co-segregating ( 2-3 bp ) mutations", and it "is derived from three C programs and several perl scripts written by
Alkes Price" for Price et al. 2004 (src-12). Pairs of positions are always tested; option `-t` adds triples ("Use
tri-segregating mutations"). For a triple, the original Price model (option `-k`) computes an exact probability: with
the number of copies carrying each of the three mutations fixed and copies placed at random, the chance of the
observed pair counts together with a triple count at least as large as observed (a sum of multinomial terms in
`compute_tri_pvalue`). The default is "Andy Siegel's pvalue calculation" (2008), which starts from the expected triple
share n1·n2·n3/n³ and a three-standard-deviation filter. Settings in the code: P threshold 0.001 for pairs and for
the scaffold, Bonferroni correction over all position pairs (and all position triples) times 16 (or 64) letter
combinations, positions at least 10 nt apart, at least 50 copies per subfamily, and CpG sites excluded
(`DISALLOW_CG 1`). The output is subfamilies (name, count, P value, consensus), an assignment of every copy to a
subfamily, and a subfamily tree; it does not write a table of letter combinations with their carriers.

**Key points.**
- Triples with an observed-vs-expected probability exist here, in code, not in a paper.
- No test that a combination recurs in independent samples; no display of the combinations.

**⚠ Weaknesses and contradictions.** No paper describes the statistics; this entry is from the code. The Siegel
default was read only up to its expected value and prefilter, so its final P value is not described here.

<hr class="entry-sep" id="src-18">

### Al Khalaf R, Bernasconi A, Pinoli P, Ceri S (2022). Analysis of co-occurring and mutually exclusive amino acid changes and detection of convergent and divergent evolution events in SARS-CoV-2. *Computational and Structural Biotechnology Journal* 20:4238-4250.

[doi:10.1016/j.csbj.2022.07.051](https://doi.org/10.1016/j.csbj.2022.07.051) · Read: in full by an agent (PMC9352683 text, quotes checked by script); supplementary tables `C:\work\library_pdfs\AlKhalaf2022_mmc1-7.csv` checked in the main session

Outside repeats: amino-acid changes in 8.2 million SARS-CoV-2 genomes. The 421 changes seen in at least 20,000
sequences give 88,410 pairs, each tested with a hypergeometric test against the count expected from the two
changes' frequencies. Both tails are used: "co-occurring and mutually exclusive pairs are found at the two tails of
the hypergeometric distribution" (16,692 co-occurring pairs at P < 0.05; 69,903 mutually exclusive at P > 0.95).
The carrier set is kept per single change; for pairs, tables give counts only. Pairs only: no triples.

**⚠ Weaknesses and contradictions.** No multiple-testing correction is stated, and the two tails together take 98%
of all pairs tested (judgement from the paper's counts). No hold-out or resampling of sequences; a 10,000-round
Monte Carlo tests only the convergent/divergent event counts. The paper does not cite Price et al. 2004; the
likeness is in method only. No code link is given. The supplementary pair table (mmc1, 3,066 co-occurring pairs; checked in the main session) has the joint count above the independence expectation in every row, so the P values are upper-tail; but they cannot be recomputed with one population size (a size fitted on one row misses another by 15 orders of magnitude), so the population used per pair is unknown.

<hr class="entry-sep" id="src-19">

### Hossain KS, Patnaik D, Laxman S, Jain P, Bailey-Kellogg C, Ramakrishnan N (2013). Improved multiple sequence alignments using coupled pattern mining (ARMiCoRe). *IEEE/ACM Transactions on Computational Biology and Bioinformatics* 10:1098-1112.

[doi:10.1109/tcbb.2013.36](https://doi.org/10.1109/tcbb.2013.36) · Read: in full by an agent

Applies Apriori frequent-itemset mining (Agrawal et al. 1993, section 4) to an alignment: sets of positions with the
sequences that support them, used to improve the alignment. Sets of three or more positions with carrier lists exist
here, but with no expected count.

**⚠ Weaknesses and contradictions.** Read by an agent only; aimed at alignment refinement, not at subfamilies; no null.

<hr class="entry-sep" id="src-20">

### Chen H, Zhou X, Zheng J, Kwoh CK (2016). Rules of co-occurring mutations characterize the antigenic evolution of human influenza A/H3N2, A/H1N1 and B viruses. *BMC Medical Genomics* 9.

[doi:10.1186/s12920-016-0230-5](https://doi.org/10.1186/s12920-016-0230-5) · Read: in full by an agent (PMC5260787 text, quotes checked by script); figures and additional files not seen

Association rules X1,…,Xn ⇒ Y over mutated sites of influenza HA1, meant to go beyond pairs ("not limited to pairwise
interactions"). A "transaction" is the list of sites that differ between one sequence of a year and one of the next
year, drawn at random with replacement and repeated N times; so carriers are sampled sequence pairs, not copies.
Items are sites, not letters at sites. Rules are kept by support and confidence thresholds only (for example support
over 5000 and confidence over 0.8), set per data set. Rules are drawn as networks. Predicted mutations were compared
with mutations observed in five later seasons. Code and additional files: github.com/Xinrui0523/comutation.

**⚠ Weaknesses and contradictions.** No expected count, lift or P value; no test that a rule recurs in another
sample; N is not given in the text; no maximum set size is stated (the "up to 7" given earlier here came from
Galeone 2024, src-21).

<hr class="entry-sep" id="src-21">

### Galeone V, Lee C, Monaghan MT, Bauer DC, Wilson LOW (2024). Evolutionary insights from association rule mining of co-occurring mutations in influenza hemagglutinin and neuraminidase. *Viruses* 16:1515.

[doi:10.3390/v16101515](https://doi.org/10.3390/v16101515) · Read: in full (main session), open-access text from PubMed Central (PMC11512220)

6,915 influenza A/H3N2 hemagglutinin and neuraminidase sequences (North America, 2006-2020) are binned by flu season.
A "transaction" is the set of amino-acid changes between one sequence of a season and one of the next season, drawn
at random (N = 250 pairs per season transition, a value that gave "consistent results across different random seeds").
Frequent sets come from FP-growth (minimum support 0.05), rules from confidence ≥ 0.5, and rules are kept if Zhang's
metric, described as an extension of lift (observed against expected co-occurrence), exceeds 0.85. Result: 64 clusters
of 2 to 7 co-occurring changes, 41 touching known antigenic sites and 38 spanning both proteins; shown as networks
with edge width for support. The method is presented as an alternative to mutual information, which "only examines
pairwise interactions".

**⚠ Weaknesses and contradictions.** Transactions are pairs of sequences, not single sequences, so carriers are pairs
and no carrier list per set is given. The observed-against-expected measure is used as a filter with a fixed cut, with
no P value, null randomisation or correction. Stability is checked only across random seeds of the pair sampling, not
across independent samples of sequences. The authors note that with 15 years of data "no clear pair or group of
mutations" recurred.

<details markdown="1">
<summary>Quotes</summary>

- "A value of N = 250 performed well, yielding consistent results across different random seeds"
- "We included an additional metric, Zhang’s metric, for a more precise measure of confidence and an extension of Lift"
- "A total of 64 clusters of mutations were found, representing small sets of mutations ranging from two to seven residues"

</details>

---

## 2. Covariation, compatibility and networks in older biology

<hr class="entry-sep" id="src-22">

### Gutell RR, Noller HF, Woese CR (1986). Higher order structure in ribosomal RNA. *EMBO Journal* 5:1111-1113.

[doi:10.1002/j.1460-2075.1986.tb04330.x](https://doi.org/10.1002/j.1460-2075.1986.tb04330.x) · Read: abstract only (PubMed)

Comparative analysis of rRNA alignments: positions that change together across species reveal base pairs, and some
sets of positions change together beyond pairs. The same column-covariation idea, used for structure, not lineage.

**⚠ Weaknesses and contradictions.** Abstract only. In rRNA, covariation means structure; in a SINE alignment, linked letters mostly mean shared ancestry or CpG decay, so the reading differs.

<hr class="entry-sep" id="src-23">

### Gutell RR, Power A, Hertz GZ, Putz EJ, Stormo GD (1992). Identifying constraints on the higher-order structure of RNA: continued development and application of comparative sequence analysis methods. *Nucleic Acids Research* 20:5785-5795.

[doi:10.1093/nar/20.21.5785](https://doi.org/10.1093/nar/20.21.5785) · Read: abstract only (PubMed)

The later, formal version, with mutual information between columns. The abstract notes "several positions that
correlate simultaneously with one another, implying units larger than a basepair": sets beyond pairs.

**⚠ Weaknesses and contradictions.** Abstract only (the quote is from the abstract and was not checked against a PDF).

<hr class="entry-sep" id="src-24">

### Hudson RR, Kaplan NL (1985). Statistical properties of the number of recombination events in the history of a sample of DNA sequences. *Genetics* 111:147-164.

[doi:10.1093/genetics/111.1.147](https://doi.org/10.1093/genetics/111.1.147) · Read: abstract only (PubMed)

The four-gamete test: if two sites with two letters each show all four combinations among the sequences, the
history cannot be one tree without recombination (or a repeated mutation). For linked letters in SINE copies, four
combinations at two sites point to CpG recurrence, gene conversion or alignment error rather than simple lineage.

**⚠ Weaknesses and contradictions.** Abstract only; designed for recombination in population samples, not for repeat copies.

<hr class="entry-sep" id="src-25">

### Le Quesne WJ (1969). A method of selection of characters in numerical taxonomy. *Systematic Zoology* 18:201-205.

[doi:10.2307/2412604](https://doi.org/10.2307/2412604) · Read: not read

The origin of character compatibility: keep the characters that can all fit one tree. Lead from the older-literature
search.

**⚠ Weaknesses and contradictions.** Not read.

<hr class="entry-sep" id="src-26">

### Estabrook GF, Johnson CS, McMorris FR (1976). A mathematical foundation for the analysis of cladistic character compatibility. *Mathematical Biosciences* 29:181-187.

[doi:10.1016/0025-5564(76)90035-3](https://doi.org/10.1016/0025-5564%2876%2990035-3) · Read: in full by an agent, re-checked page by page by a second agent against the existing entry (key claims checked in the main session, notes `C:\work\aln_combos\reading\estabrook1976_notes.md`), PDF `C:\work\aln_combos\0025-55642990035-3.pdf` (old scan; parts of the text layer are garbled)

The mathematics of compatibility for cladistic (rooted) characters. Two characters are compatible if some estimate of
the history would let both be "divergent", that is, each derived state arising once, with no parallel change or
reversal. For two binary characters the condition is stated as "the image of K1 x K2 in P1 x P2 is a treeposet"; a
character with more states is split into binary factors. The paper asks whether pairwise compatibility of a whole
collection guarantees that all can fit one tree, answers yes for characters whose states form a tree, and cites the
proof to a paper "to be published"; it notes that Fitch showed this fails for more general character-state graphs.

**⚠ Weaknesses and contradictions.** The test is exact, yes or no, with no count, expectation or null; any parallel
change or reversal breaks it, and decayed SINE copies have plenty, so a tolerant version would be needed (judgement).
For the owner's tables this means: for binary rooted characters, a set of letters that fits one tree pair by pair
fits it as a whole, so larger sets add no compatibility information beyond pairs; what they add is how many copies
carry them. The rooted rule is not the unrooted four-gamete test of Hudson & Kaplan 1985 (above), although the two are
closely related. The theorem "may fail when K1 and K2 are not binary".

<details markdown="1">
<summary>Quote</summary>

- "Two cladistic characters are mutually compatible if there exists an estimate (not necessarily true) of evolutionary history"

</details>

<hr class="entry-sep" id="src-27">

### Meacham CA, Estabrook GF (1985). Compatibility methods in systematics. *Annual Review of Ecology and Systematics* 16:431-446.

[doi:10.1146/annurev.es.16.110185.002243](https://doi.org/10.1146/annurev.es.16.110185.002243) · Read: not read

Review of compatibility methods; lead for extensions to triples of characters.

**⚠ Weaknesses and contradictions.** Not read.

<hr class="entry-sep" id="src-28">

### Archie JW (1989). A randomization test for phylogenetic information in systematic data. *Systematic Zoology* 38:239-252.

[doi:10.2307/2992285](https://doi.org/10.2307/2992285) · Read: in full by an agent, re-checked page by page by a second agent against the existing entry (key claims checked in the main session, notes `C:\work\aln_combos\reading\archie1989_notes.md`), PDF `C:\work\aln_combos\2992285.pdf`

The column-shuffle null in systematics: the states of each character are permuted among taxa, which keeps exactly
the same state counts per character but removes shared history. The statistic is a single number for the whole data
set, the length of the shortest tree (and the consistency index), compared with 100 shuffles; all 28 published data
sets tested were shorter than their shuffles, that is, not phylogenetically random. Archie warns that testing subsets
of characters chosen after seeing the data raises "Type I statistical errors".

**⚠ Weaknesses and contradictions.** One overall statistic: it tests whether the data hold any tree structure, not
whether a given set of letters is more than chance. Only 100 shuffles, no correction. The shuffle keeps column counts
but not each taxon's (copy's) total of derived states, which follows from the method though the paper does not
discuss it; Gionis et al. 2006 (doi:10.1145/1150402.1150424) show that such a null makes patterns look more
significant when rows differ in load, as old and young SINE copies do.

<details markdown="1">
<summary>Quote</summary>

- "exactly the same character state distributions"

</details>

<hr class="entry-sep" id="src-29">

### Faith DP, Cranston PS (1991). Could a cladogram this short have arisen by chance alone? On permutation tests for cladistic structure. *Cladistics* 7:1-28.

[doi:10.1111/j.1096-0031.1991.tb00020.x](https://doi.org/10.1111/j.1096-0031.1991.tb00020.x) · Read: in full by an agent (7 quotes of that batch re-checked in the main session), re-checked page by page by a second agent against the existing entry (notes `C:\work\aln_combos\reading\faith1991_notes.md`; old scan, many quotes match only up to OCR noise), PDF `C:\work\aln_combos\j.1096-0031.1991.tb00020.x.pdf`

The permutation-tail probability (PTP): the states of each character are shuffled among taxa, 99 random data sets are
made, and the PTP is the share of all data sets, the real one included, whose shortest tree is as short or shorter
(so the smallest possible value is 0.01). Warnings that matter here: shuffling linked characters independently "can
create impossible character state combinations" and inflates apparent structure (said of dependent or recoded
characters), and the fix is to "compute a single permutation of the taxa for the suite of characters"; values should be
shuffled before any recoding into binary characters; identical taxa inflate significance (one data set went from PTP
0.01 to 0.47 once identical pairs were merged); and failing to reject does not mean the data are random.

**⚠ Weaknesses and contradictions.** One statistic for the whole data set, tree length: it tests tree structure among
taxa, not whether a given set of letters is more than chance, and it assumes tree-like data without recombination.
Independent shuffling keeps column counts but not each taxon's total of derived states, which follows from the method
though the paper does not discuss it (see Gionis et al. 2006, doi:10.1145/1150402.1150424). The "fairly fragile"
remark is about two protein data sets that became non-significant when one taxon was accidentally left out, not a
general property of the test.

<details markdown="1">
<summary>Quotes</summary>

- "can create impossible character state combinations"
- "compute a single permutation of the taxa for the suite of characters"
- "fairly fragile"

</details>

<hr class="entry-sep" id="src-30">

### Bandelt HJ, Dress AWM (1992). Split decomposition: a new and useful approach to phylogenetic analysis of distance data. *Molecular Phylogenetics and Evolution* 1:242-252.

[doi:10.1016/1055-7903(92)90021-8](https://doi.org/10.1016/1055-7903%2892%2990021-8) · Read: not read

A network method that shows conflicting groupings of sequences at once. Lead from the older-literature search.

**⚠ Weaknesses and contradictions.** Not read.

<hr class="entry-sep" id="src-31">

### Bandelt HJ, Forster P, Sykes BC, Richards MB (1995). Mitochondrial portraits of human populations using median networks. *Genetics* 141:743-753.

[doi:10.1093/genetics/141.2.743](https://doi.org/10.1093/genetics/141.2.743) · Read: abstract only (PubMed)

Median networks: a drawing in which sequences are nodes and every variant is an edge, so that conflicting variants
appear as boxes. The abstract says it "displays graphically the full information content of the sequence data". This
is the network form of "which letters go together".

**⚠ Weaknesses and contradictions.** Abstract only. With hundreds of decayed SINE copies a median network becomes an unreadable web of boxes (judgement, not tested here).

<hr class="entry-sep" id="src-32">

### Chow CK, Liu CN (1968). Approximating discrete probability distributions with dependence trees. *IEEE Transactions on Information Theory* 14:462-467.

[doi:10.1109/tit.1968.1054142](https://doi.org/10.1109/tit.1968.1054142) · Read: in full by an agent, re-checked page by page by a second agent against the existing entry (key claims checked in the main session, notes `C:\work\aln_combos\reading\chow1968_notes.md`), PDF `C:\work\aln_combos\tit.1968.1054142.pdf`

Among all approximations of a joint distribution of many variables by a "dependence tree" (each variable depending on
one other), the best, in the sense of the smallest information divergence from the true distribution, is the tree of
largest total mutual information, found with Kruskal's spanning-tree algorithm. Estimated from samples by plugging in
observed frequencies, it is the maximum-likelihood tree and converges to the true tree when the data really are
tree-shaped. Tested on hand-printed numerals, one tree per class, against independence (error 0.417 % against
0.829-0.901 % at the settings shown).

**⚠ Weaknesses and contradictions.** Only n - 1 pairs are kept, and the authors note the tree "may not be the best
achievable" outside this class; no null, no test, no finite-sample guidance. Using it as a null for the owner's
tables (keep the strongest pairwise links, then ask whether a larger set is still too frequent) is the page's idea,
not the paper's. One tree for all copies assumes one dependency pattern, while a SINE family has several subfamilies
(the paper builds one tree per class).

<details markdown="1">
<summary>Quote</summary>

- "A maximum-weight dependence tree is a dependence tree"

</details>

<hr class="entry-sep" id="src-33">

### Zhang MQ, Marr TG (1993). A weight array method for splicing signal analysis. *CABIOS (Bioinformatics)* 9:499-509.

[doi:10.1093/bioinformatics/9.5.499](https://doi.org/10.1093/bioinformatics/9.5.499) · Read: abstract only (PubMed)

A profile that models each position conditional on its neighbour (adjacent pairs). The simplest step beyond
independent positions.

**⚠ Weaknesses and contradictions.** Abstract only; adjacent pairs only, while SINE diagnostic links are often far apart.

<hr class="entry-sep" id="src-34">

### Keich U, Pevzner PA (2002). Finding motifs in the twilight zone. *Bioinformatics* 18:1374-1381.

[doi:10.1093/bioinformatics/18.10.1374](https://doi.org/10.1093/bioinformatics/18.10.1374) · Read: in full by an agent, re-checked page by page by a second agent against the existing entry (key claims checked in the main session, notes `C:\work\aln_combos\reading\keich2002_notes.md`), PDF `C:\work\aln_combos\bioinformatics%2F18.10.1374.pdf`

Motif finding with profiles beyond single positions. A bipositional profile of an alignment of words gives, for every
pair of positions i, j, the frequency of each two-letter combination (16 per pair); a multipositional profile counts
"k-wordlets", k letters at k given positions of a word (for example -t--aa). In simulations of planted motifs, using
pairs or quadruples of positions instead of single positions cuts the failure rate of correcting a misspelled motif
(about 79 % with single positions, against 9 % with four positions in one setting). In the search algorithm a wordlet
is kept if it occurs in at least β words from different sequences; one variant counts a wordlet once per sequence,
another counts several occurrences. Price et al. 2004 (above) build their pair statistics on these "biprofiles".

**⚠ Weaknesses and contradictions.** Read by an agent; built for short motifs in random sequence, not for aligned repeat copies.

<details markdown="1">
<summary>Quote</summary>

- "We enlist bipositional and multi-positional profiles to help us separate the noise from the pattern"

</details>

---

## 3. How alignments and linked positions are drawn

<hr class="entry-sep" id="src-35">

### Schneider TD, Stephens RM (1990). Sequence logos: a new way to display consensus sequences. *Nucleic Acids Research* 18:6097-6100.

[doi:10.1093/nar/18.20.6097](https://doi.org/10.1093/nar/18.20.6097) · Read: abstract only (PubMed)

The standard display: stacked letters sized by their share at each position. It treats positions as independent. The
owner rejected logos for this work: they look unscientific, depend on the letters' own shapes and cannot connect
letters across positions.

**⚠ Weaknesses and contradictions.** Abstract only. Positions independent by design (DepLogo 2019 states this as the problem it solves).

<hr class="entry-sep" id="src-36">

### Wheeler TJ, Clements J, Finn RD (2014). Skylign: a tool for creating informative, interactive logos representing sequence alignments and profile hidden Markov models. *BMC Bioinformatics* 15:7.

[doi:10.1186/1471-2105-15-7](https://doi.org/10.1186/1471-2105-15-7) · Read: in full by an agent (PMC3893531 text, quotes checked by script); figures seen only as legends

Interactive logos of alignments and profile HMMs: one stack of letters per column, heights from information content
against a background, with options for observed counts, sequence weighting and priors. Clicking a stack shows its
letter and gap probabilities. Between positions it shows only insertion data (occupancy, insert probability, insert
length).

**⚠ Weaknesses and contradictions.** Every column is computed on its own; nothing links letters at different
positions, so no combinations, carriers or null for them.

<hr class="entry-sep" id="src-37">

### Keilwagen J, Grau J (2015). Varying levels of complexity in transcription factor binding motifs. *Nucleic Acids Research* 43:e119.

[doi:10.1093/nar/gkv577](https://doi.org/10.1093/nar/gkv577) · Read: in full by an agent (PMC4605289 text), and the 36-page Supplementary Data by a second agent (`C:\work\aln_combos\lit_wave6\keilwagen_supp\`); quotes checked by script; figure images not seen

The original dependency logos. Sequences are split recursively by the letters at the pair of most dependent positions
(16 classes per split, at most 6 levels deep); partitions under 3% of the sequences are merged into another. Each
partition is drawn as one row of coloured boxes with height proportional to its share. Above it, a graph joins
positions with a significant dependency ("chi-squared test, Bonferroni corrected for multiple testing across all
combinations of positions"); below it, an ordinary logo. A position's strength here is "the average of the three
largest mutual information values" (DepLogo 2019 uses the sum of the N largest). Larger sets appear only as paths of
the splitting (for example position 14 always C when 12 and 13 are T). Cross-validation is used, but only for the
binding-site prediction models. The supplement's worked example (Text S1) shows the recipe: take the position with
the strongest dependencies and its best partner, group the copies by their two letters (only non-empty classes are
drawn: "only 3 non-empty groups" in the toy), repeat inside groups until no strong dependency is left, and connect
the pair "by an arc between those two positions in the upper part of the dependency logo". Rows are ordered by a
score each sequence carries ("the average of the associated values of the binding sites within the groups"). The
authors add that "the transition between perceived dependencies to perceived heterogeneities is smooth". The
supplement's simulations with 100, 1,000 and 10,000 training sequences concern prediction accuracy, not whether groups
recur.

**⚠ Weaknesses and contradictions.** Pairwise test only; no observed-vs-expected per letter combination, no carrier
lists, no test that groups recur in another sample; no supplementary table counts letter combinations (Table S3
counts dependent positions per data set). The 3% merge hides rare combinations; which partition receives them, and the
depth limit of 6, are stated only in the main paper, without detail. Row order needs a per-sequence score, which SINE
copies lack. ACGT only, no gaps.

<hr class="entry-sep" id="src-38">

### Grau J, Nettling M, Keilwagen J (2019). DepLogo: visualizing sequence dependencies in R. *Bioinformatics* 35:4812-4814.

[doi:10.1093/bioinformatics/btz507](https://doi.org/10.1093/bioinformatics/btz507) · Read: in full (main session), PDF `C:\work\aln_combos\bioinformatics%2Fbtz507.pdf`

States the owner's problem in its own words: logos assume positions are independent, and with them the "exact
dependency structure" stays invisible. DepLogo splits the sequences by their letters at the most dependent positions
(by mutual information) and draws each group separately, with arcs or a grid connecting dependent positions. The
strength of a position is the sum of its largest pairwise MI values. It accepts gapped alignments.

**⚠ Weaknesses and contradictions.** Pairwise MI only; groups are made from the top positions, with no observed-vs-expected per combination and no carrier lists. Built for short motifs. Pairwise statistics do not fix how many copies carry a triple or a larger set, which is what the owner's table counts (judgement); for the narrower question of whether letters fit one tree, pairs are enough for binary rooted characters (Estabrook et al. 1976, doi:10.1016/0025-5564(76)90035-3).

<details markdown="1">
<summary>Quotes</summary>

- "assume that the different positions of a motif are pairwise independent"
- "the exact dependency structure"
- "sequences are partitioned based on their symbols at highly dependent positions as measured by mutual information, and each partition obtains its own visual representation"

</details>

<hr class="entry-sep" id="src-39">

### Barrett JC, Fry B, Maller J, Daly MJ (2005). Haploview: analysis and visualization of LD and haplotype maps. *Bioinformatics* 21:263-265.

[doi:10.1093/bioinformatics/bth457](https://doi.org/10.1093/bioinformatics/bth457) · Read: in full (main session), PDF `C:\work\aln_combos\bioinformatics_21_2_263.pdf`

Population genetics' answer to the same display problem. A triangle shows pairwise LD along the marker axis; blocks of
strong LD are found; each block lists its haplotypes with frequencies, and lines between neighbouring blocks have
thickness proportional to how often haplotypes are joined.

**⚠ Weaknesses and contradictions.** Pairs plus contiguous blocks; assumes links fade with distance along the chromosome, which is not true of SINE diagnostic letters, which can sit anywhere in the element.

<details markdown="1">
<summary>Quotes</summary>

- "a two marker EM" (pairwise LD from the four gamete frequencies)
- "frequency corresponding to the thickness of the line"

</details>

<hr class="entry-sep" id="src-40">

### Marnetto D, Huerta-Sánchez E (2017). Haplostrips: revealing population structure through haplotype visualization. *Methods in Ecology and Evolution* 8:1389-1392.

[doi:10.1111/2041-210x.12747](https://doi.org/10.1111/2041-210x.12747) · Read: not read (Crossref match)

A haplotype picture: sequences as rows, variant sites as columns, rows ordered by similarity so that groups sharing
variants form visible blocks. The model for the record's design B (copies x minority letters, ordered by set
membership).

**⚠ Weaknesses and contradictions.** Not read.

<hr class="entry-sep" id="src-41">

### Lex A, Gehlenborg N, Strobelt H, Vuillemot R, Pfister H (2014). UpSet: visualization of intersecting sets. *IEEE Transactions on Visualization and Computer Graphics* 20:1983-1992.

[doi:10.1109/TVCG.2014.2346248](https://doi.org/10.1109/TVCG.2014.2346248) · Read: web page opened by an agent

The display the owner first pictured: a matrix whose rows are sets and whose columns are their intersections, with a
bar for the size of each intersection. It "visualizes set intersections in a matrix layout" and scales to "between 20
and 30 sets or more" (quoted from the web text, not checked against a PDF).

**⚠ Weaknesses and contradictions.** Opened by an agent only. 20-30 sets is far below the hundreds of informative letters in one SINE alignment, and UpSet has no position axis; no opened source ties an UpSet matrix to sequence positions.

<hr class="entry-sep" id="src-42">

### Conway JR, Lex A, Gehlenborg N (2017). UpSetR: an R package for the visualization of intersecting sets and their properties. bioRxiv.

[doi:10.1101/120600](https://doi.org/10.1101/120600) · Read: not read (Crossref match)

The R implementation of UpSet.

**⚠ Weaknesses and contradictions.** Not read.

<hr class="entry-sep" id="src-43">

### Alsallakh B, Ren L (2017). PowerSet: a comprehensive visualization of set intersections. *IEEE TVCG* 23:361-370.

[doi:10.1109/TVCG.2016.2598496](https://doi.org/10.1109/TVCG.2016.2598496) · Read: web page opened by an agent

Another layout for all intersections of a group of sets.

**⚠ Weaknesses and contradictions.** Opened by an agent; nothing specific recorded.

<hr class="entry-sep" id="src-44">

### Alsallakh B, Micallef L, Aigner W, Hauser H, Miksch S, Rodgers P (2016). The state-of-the-art of set visualization. *Computer Graphics Forum* 35:234-260.

[doi:10.1111/cgf.12722](https://doi.org/10.1111/cgf.12722) · Read: not read (Crossref match)

Survey of ways to draw sets and their overlaps.

**⚠ Weaknesses and contradictions.** Not read.

<hr class="entry-sep" id="src-45">

### Alsallakh B, Aigner W, Miksch S, Hauser H (2013). Radial Sets: interactive visual analysis of large overlapping sets. *IEEE TVCG* 19:2496-2505.

[doi:10.1109/TVCG.2013.184](https://doi.org/10.1109/TVCG.2013.184) · Read: not read (Crossref match)

Sets arranged on a circle with overlaps as links between them.

**⚠ Weaknesses and contradictions.** Not read.

<hr class="entry-sep" id="src-46">

### Kosara R, Bendix F, Hauser H (2006). Parallel Sets: interactive exploration and visual analysis of categorical data. *IEEE TVCG* 12:558-568.

[doi:10.1109/tvcg.2006.76](https://doi.org/10.1109/tvcg.2006.76) · Read: in full (main session), PDF `C:\work\aln_combos\tvcg.2006.76.pdf`

Each axis is one categorical variable (for us, one position); boxes show how common each category (letter) is, and
ribbons between axes show how many records (copies) have each combination. It shows observed against expected
directly: when a ribbon's share equals what independence predicts, the two are independent. Several axes can be
merged into one new axis ("dimension composition"), which is how a linked set of letters becomes one haplotype axis.

**⚠ Weaknesses and contradictions.** Practical limit about 10-15 axes and 20-30 categories, so it suits a few linked positions at a time, not a whole alignment.

<details markdown="1">
<summary>Quotes</summary>

- "deviations of conditional probabilities from the a posteriori probabilities"
- "dimension composition"

</details>

<hr class="entry-sep" id="src-47">

### Inselberg A (1985). The plane with parallel coordinates. *The Visual Computer* 1:69-91.

[doi:10.1007/bf01898350](https://doi.org/10.1007/bf01898350) · Read: not read

The parallel-coordinates idea that Parallel Sets adapts to categories. Lead from the older-literature search.

**⚠ Weaknesses and contradictions.** Not read.

---

## 4. Mathematics of sets: frequent itemsets, closed sets and concept lattices

<hr class="entry-sep" id="src-48">

### Agrawal R, Imielinski T, Swami A (1993). Mining association rules between sets of items in large databases. *Proceedings of ACM SIGMOD*, pp. 207-216.

[doi:10.1145/170036.170072](https://doi.org/10.1145/170036.170072) · Read: in full by an agent, re-checked page by page by a second agent against the existing entry (key claims checked in the main session, notes `C:\work\aln_combos\reading\agrawal1993_notes.md`), PDF `C:\work\aln_combos\170036.170072.pdf`

Frequent itemset mining, as in shopping baskets: each basket (here, each copy) holds items (here, letters at
positions); find the sets of items that many baskets share, and rules X ⇒ I with support (the share of baskets that
have all items of X and I) and confidence (the share of baskets with X that also have I). The safe pruning rule is
that a superset cannot have more support than its subsets. The algorithm also estimates, from the item frequencies
under independence, which extensions will be rare and skips counting them; when that prediction is wrong it costs an
extra pass over the data. The paper says support "corresponds to statistical significance" but uses only a fixed
minimum-support threshold.

**⚠ Weaknesses and contradictions.** The expected count under independence is used only to plan the search, never
reported or tested: no null, no P value. Every subset of a frequent set is frequent, so the output is highly redundant
(the paper states the worst case of 2^m sets; it reports only example rules); the closed sets below remove that
redundancy. Items are free presence flags, with nothing to stop one basket holding two letters at the same position.

<details markdown="1">
<summary>Quote</summary>

- "no superset of X + Ij has to be measured" (in the paper this holds only if X + Ij "indeed turns out to be small")

</details>

<hr class="entry-sep" id="src-49">

### Wille R (1982). Restructuring lattice theory: an approach based on hierarchies of concepts. In *Ordered Sets*, pp. 445-470.

[doi:10.1007/978-94-009-7798-3_15](https://doi.org/10.1007/978-94-009-7798-3_15) · Read: pp. 1-16 in full, sections 7-8 skimmed (main session), PDF `C:\work\aln_combos\978-94-009-7798-3_15.pdf`

The founding paper of formal concept analysis. A table of objects (copies) by attributes (letters) defines "concepts":
a group of copies together with exactly the letters they all share, such that no other copy has all those letters
(the same thing as a closed set with its carriers). Concepts nest in a lattice, from small groups with many shared
letters to large groups with few. A position with four possible letters becomes four yes/no attributes (the "nominal
context"), which is exactly a copies x (position, letter) table. Wille also defines strict dependency between
attributes, the formal version of "if 5 is T then 16 is C".

**⚠ Weaknesses and contradictions.** Exact: one decayed carrier removes a letter from a concept. With about 20 % divergence between copies, an exact lattice will be brittle (main-session judgement). Wille notes that random tables give few clean partitions of objects.

<details markdown="1">
<summary>Quote</summary>

- "first experiences with randomly chosen contexts have shown that there are usually few such partitions" (p. 9)

</details>

<hr class="entry-sep" id="src-50">

### Pasquier N, Bastide Y, Taouil R, Lakhal L (1999). Discovering frequent closed itemsets for association rules. *ICDT 1999*, LNCS 1540, pp. 398-416.

[doi:10.1007/3-540-49257-7_25](https://doi.org/10.1007/3-540-49257-7_25) · Read: not read (Crossref match)

Closed itemsets: list each combination once in its largest form; the counts of all smaller combinations follow from
these. This answers the owner's question "why not one table of all combinations with their frequencies": the closed
sets are that table without repeats. (The main session counted 44,592 closed sets in one 100-copy SINE alignment.)

**⚠ Weaknesses and contradictions.** Not read; the property used is standard and stated in later papers read here (Krimp, De Bie).

<hr class="entry-sep" id="src-51">

### Stumme G, Taouil R, Bastide Y, Pasquier N, Lakhal L (2002). Computing iceberg concept lattices with TITANIC. *Data & Knowledge Engineering* 42:189-222.

[doi:10.1016/s0169-023x(02)00057-5](https://doi.org/10.1016/s0169-023x%2802%2900057-5) · Read: not read (Crossref match)

"Iceberg" lattices: only the concepts with enough carriers, so the lattice stays small.

**⚠ Weaknesses and contradictions.** Not read. Kuznetsov & Ignatov 2009 report that stable concepts differ from the largest (iceberg) ones.

<hr class="entry-sep" id="src-52">

### Zaki MJ, Hsiao CJ (2002). CHARM: an efficient algorithm for closed itemset mining. *SIAM International Conference on Data Mining*.

[doi:10.1137/1.9781611972726.27](https://doi.org/10.1137/1.9781611972726.27) · Read: not read (Crossref match)

A fast algorithm for closed sets.

**⚠ Weaknesses and contradictions.** Not read.

<hr class="entry-sep" id="src-53">

### Calders T, Goethals B (2002). Mining all non-derivable frequent itemsets. *PKDD 2002*, LNCS 2431.

[doi:10.1007/3-540-45681-3_7](https://doi.org/10.1007/3-540-45681-3_7) · Read: not read (Crossref match)

Keeps only sets whose count cannot be worked out from their subsets: another way to drop redundant combinations.

**⚠ Weaknesses and contradictions.** Not read.

<hr class="entry-sep" id="src-54">

### Prelić A, et al. (2006). A systematic comparison and evaluation of biclustering methods for gene expression data. *Bioinformatics* 22:1122-1129.

[doi:10.1093/bioinformatics/btl060](https://doi.org/10.1093/bioinformatics/btl060) · Read: web page opened by an agent

Biclusters: groups of rows sharing a pattern over a group of columns. Their Bimax method finds "inclusion-maximal"
all-one blocks of a binary table, the same objects as closed sets.

**⚠ Weaknesses and contradictions.** Opened by an agent only.

<hr class="entry-sep" id="src-55">

### Kuznetsov SO (2007). On stability of a formal concept. *Annals of Mathematics and Artificial Intelligence* 49:101-115.

[doi:10.1007/s10472-007-9053-6](https://doi.org/10.1007/s10472-007-9053-6) · Read: in full (main session), PDF `C:\work\aln_combos\s10472-007-9053-6.pdf`

How much does a concept depend on its particular carriers? Stability = the share of subgroups of the carriers that
still share exactly the same letters. A stable concept does not hang on a few copies. Motivated by the jackknife and
bootstrap. Exact computation is very hard (#P-complete), but bounds give approximations. Tested on polymer defects,
where expert-accepted hypotheses had above-average stability.

**⚠ Weaknesses and contradictions.** Stability is computed by leaving out the concept's own carriers, not over new independent samples of the family, so it is close to but not the same as the owner's resampling test (main-session judgement). Exact intents remain brittle under decay.

<details markdown="1">
<summary>Quote</summary>

- "Stability measures independence of hypotheses on particular pieces of data that can be random"

</details>

<hr class="entry-sep" id="src-56">

### Rosas FE, Mediano PAM, Gastpar M, Jensen HJ (2019). Quantifying high-order interdependencies via multivariate extensions of the mutual information. *Physical Review E* 100:032305.

[doi:10.1103/physreve.100.032305](https://doi.org/10.1103/physreve.100.032305) · Read: web page opened by an agent

O-information: a single number saying whether a group of variables is dominated by shared (redundant) or by
jointly-only (synergistic) information. A way to ask whether a triple of positions carries more than its pairs.

**⚠ Weaknesses and contradictions.** Opened by an agent; not applied to alignments.

<hr class="entry-sep" id="src-57">

### Battiston F, et al. (2020). Networks beyond pairwise interactions: structure and dynamics. *Physics Reports* 874:1-92.

[doi:10.1016/j.physrep.2020.05.004](https://doi.org/10.1016/j.physrep.2020.05.004) · Read: abstract only

Review of hypergraphs and other ways to represent links among more than two elements.

**⚠ Weaknesses and contradictions.** Abstract only.

<hr class="entry-sep" id="src-58">

### Torres L, Blevins AS, Bassett D, Eliassi-Rad T (2021). The why, how, and when of representations for complex systems. *SIAM Review* 63:435-485.

[doi:10.1137/20m1355896](https://doi.org/10.1137/20m1355896) · Read: not read (Crossref match)

Review of when to use graphs, hypergraphs or simplicial complexes for a system.

**⚠ Weaknesses and contradictions.** Not read.

<hr class="entry-sep" id="src-59">

### Chan JM, Carlsson G, Rabadan R (2013). Topology of viral evolution. *PNAS* 110:18566-18571.

[doi:10.1073/pnas.1313480110](https://doi.org/10.1073/pnas.1313480110) · Read: not read (Crossref match)

Persistent homology on viral sequences: loops in the shape of the data reveal recombination and reassortment. A
"topological" view of relatedness, the word the owner used.

**⚠ Weaknesses and contradictions.** Not read.

---

## 5. Sets that tolerate decay, and how stable a set is

<hr class="entry-sep" id="src-60">

### Yang C, Fayyad U, Bradley PS (2001). Efficient discovery of error-tolerant frequent itemsets in high dimensions. *KDD 2001*, pp. 194-203.

[doi:10.1145/502512.502539](https://doi.org/10.1145/502512.502539) · Read: in full by an agent, re-checked page by page by a second agent against the existing entry (key claims checked in the main session, notes `C:\work\aln_combos\reading\yang2001_notes.md`); citation Crossref/doi.org-checked. The PDF read, `C:\Temp\lit\yang.pdf`, is the earlier technical report (Microsoft Research MSR-TR-2000-20, February 2000, 25 pages), not the KDD text.

Error-tolerant itemsets (ETI). In the strong form a row carries a set if it has at least a fraction 1 - ε of its
items, so a copy that has lost one letter by mutation still counts; the weak form bounds only the share of missing
items over the whole block of carrying rows. Sets of any size are grown greedily and only maximal sets are kept; the
search can miss some. For data with several values per column (as letters at a position), each non-default value is
made a separate 0/1 item. Chance is handled three ways: an analytic upper bound on the probability of an ETI in a random
table with independent cells; synthetic tables with planted ETIs and random columns, counting false ETIs found; and a
check on a second, disjoint random sample of rows: "If the ETI truly exists in the database, then given another random
sample VS, one would expect to observe approximately the same proportion of points belonging to the ETI in VS", and
sets that fall too low (by a one-standard-deviation rule) are trimmed.

**⚠ Weaknesses and contradictions.** The second-sample check is one validation sample inside one run, with an
informal rule (no P value, no correction), and failing sets are trimmed rather than dropped; it does not test
recurrence across many independent samples, although it is the nearest published step towards the owner's test. The
authors note that repeated runs on different samples keep "generating a few more new ETIs". Rows covered by a found set
are removed before the next round, so carrier lists are incomplete. Under the weak form one item may be missing from
most carriers; the authors' own search adds a per-item limit, and Liu et al. 2005 (below) make it part of the
definition.

<details markdown="1">
<summary>Quote</summary>

- "Error-Tolerant Itemset [ETI]" (p. 3, heading of the general definition)
- "If the ETI truly exists in the database, then given another random sample VS, one would expect to observe approximately the same proportion of points belonging to the ETI in VS" (p. 11, technical report)
- "each iteration generating a few more new ETIs based on different samples of the data" (p. 25, technical report)

</details>

<hr class="entry-sep" id="src-61">

### Liu J, Paulsen S, Wang W, Nobel A, Prins J (2005). Mining approximate frequent itemsets from noisy data. *ICDM 2005*, pp. 721-724; and Liu J, Paulsen S, Sun X, Wang W, Nobel A, Prins J (2006). Mining approximate frequent itemsets in the presence of noise: algorithm and analysis. *SIAM International Conference on Data Mining*.

[doi:10.1109/icdm.2005.93](https://doi.org/10.1109/icdm.2005.93) and [doi:10.1137/1.9781611972764.36](https://doi.org/10.1137/1.9781611972764.36) · Read: both in full by an agent; each re-checked page by page by a second agent (key claims checked in the main session, notes `C:\work\aln_combos\reading\liu2005_notes.md` and `C:\work\aln_combos\reading\liu2006_notes.md`). PDFs: ICDM `C:\work\aln_combos\icdm.2005.93.pdf`, SIAM `C:\work\aln_combos\1.9781611972764.36.pdf`.

Approximate frequent itemsets (AFI). A set of items I is an AFI if there is a group of carrier rows T, at least a
minimum share of all rows, such that each row of T has at least a fraction 1 - ε_r of the items, and each item is
present in at least a fraction 1 - ε_c of the rows of T. In the owner's terms: each carrier copy has most of the
letters, and each letter is carried by most of the carriers. The column bound is what Yang's error-tolerant itemsets
lack: "the ETI models do not preclude columns of zeros" (2006). The ICDM paper gives only a brute-force algorithm (the
property does not shrink nicely from larger to smaller sets) and tests it on planted 0/1 blocks with uniform random bit
flips (1-20 %), scored by how much of each block is recovered and how much spurious material is found, plus one
biogeography map. The SIAM paper adds a level-wise algorithm with a noise-tolerant support threshold that shrinks with
set size, builds the carrier list of a larger set from those of its subsets without rescanning, tests on a zoo
animal-by-feature table, and gives two chance bounds for random 0/1 tables: the largest all-1 square expected by chance
in a noisy n x n table, and the probability that a dense block appears outside a planted block (proof in a technical
report by Sun and Nobel).

**⚠ Weaknesses and contradictions.** ε_r, ε_c and the minimum support are chosen by the user. The chance bounds are
for blocks in an independent random table, not a P value for a given set, and none keeps row or column totals; no
test across samples. The column bound holds only within the carriers T, not over all copies. Validation is on uniform
noise, unlike the uneven, CpG-heavy decay of SINE copies (judgement).

<details markdown="1">
<summary>Quote</summary>

- "the ETI models do not preclude columns of zeros." (2006, p. 4)

</details>

<hr class="entry-sep" id="src-62">

### Gupta R, Fang G, Field B, Steinbach M, Kumar V (2008). Quantitative evaluation of approximate frequent pattern mining algorithms. *KDD 2008*, pp. 301-309.

[doi:10.1145/1401890.1401930](https://doi.org/10.1145/1401890.1401930) · Read: in full by an agent, re-checked page by page by a second agent against the existing entry (key claims checked in the main session, notes `C:\work\aln_combos\reading\gupta2008_notes.md`), PDF `C:\work\aln_combos\1401890.1401930.pdf`

Compares the error-tolerant miners (AFI, AC-CLOSE, GETI, RW, with and without post-processing, against plain
APRIORI) on 8 synthetic 0/1 tables (1000 rows x 50 items) with planted patterns of 3-10 items. Noise flips each cell
with the same probability, up to 8-16 %, five draws per level. Found patterns are scored against the planted truth:
recoverability (how much of each planted pattern is found), spuriousness (how much found material is not planted),
redundancy, and significance (their combination), each algorithm at its own best parameters. There is no single
winner: plain APRIORI degrades fastest, the methods that limit missing items per column pick fewer spurious items,
and "generally 'AFI', 'GETI-PP', and 'RW-PP' have similar performance". AC-CLOSE varies most across parameters, and
GETI and GETI-PP become less robust as noise grows.

**⚠ Weaknesses and contradictions.** Synthetic data with uniform, independent noise per cell, unlike copies of
different age whose decay is uneven and concentrated at CpG sites (judgement, not in the paper). No null and no
expected counts: patterns are judged only against planted truth, which a real alignment does not have. It is,
however, the design of a known-answer control: plant letter sets in simulated copies, add decay, and score recovery.

<details markdown="1">
<summary>Quotes</summary>

- "AFIs enforce constraints on the number of missing items in both rows and columns"
- "generally ‘AFI’, ‘GETI-PP’, and ‘RW-PP’ have similar performance"
- "‘AC-CLOSE’ shows relatively high variance (hence less robustness) than others"

</details>

<details markdown="1">
<summary>Quote</summary>

- "AFIs enforce constraints on the number of missing items in both rows and columns"

</details>

<hr class="entry-sep" id="src-63">

### Besson J, Pensa RG, Robardet C, Boulicaut JF (2006). Constraint-based mining of fault-tolerant patterns from Boolean data. *KDID 2005*, LNCS 3933.

[doi:10.1007/11733492_4](https://doi.org/10.1007/11733492_4) · Read: in full by an agent, re-checked page by page by a second agent against the existing entry (key claims checked in the main session, notes `C:\work\aln_combos\reading\besson2006_notes.md`), PDF `C:\work\aln_combos\11733492_4.pdf`

Three kinds of fault-tolerant "bi-sets" (a group of rows with a group of columns), compared with exact formal concepts.
The main one, the dense and relevant bi-set (DRBS), allows at most δ zeros per row and per column inside the block
(in the owner's terms: each carrier may lack up to δ letters of the set, and each letter may be absent from up to δ
carriers), and adds a relevance condition with a second number ε: every row or column outside the block must have
at least ε more zeros than any inside it, so carriers stand apart from non-carriers. A second kind (CBS) keeps the δ
bounds with only a weak relevance condition; a third, built by δ-closure (letters present in all but δ carriers),
bounds columns only. On a 30 x 15 table with three planted blocks and random flips of 1-40 %, DRBS recovers the
blocks best below 15 % noise; on 329 meningitis patients, δ = 5 already gives blocks with contradictory properties.

**⚠ Weaknesses and contradictions.** δ and ε are absolute counts set by the user (the authors keep δ small relative
to block size with size constraints). No null, no significance, no resampling: the only check is recovery of planted
blocks under uniform noise. The paper itself prefers DRBS to the δ-closure. The relevance condition, carriers
separated from non-carriers by a margin, is the part closest to the owner's need to tell a set's carriers from the
rest of the family (judgement).

<hr class="entry-sep" id="src-64">

### Pensa RG, Boulicaut JF (2005). From local pattern mining to relevant bi-cluster characterization. *IDA 2005*, LNCS 3646; and Pensa RG, Robardet C, Boulicaut JF (2006). Supporting bi-cluster interpretation in 0/1 data by means of local patterns. *Intelligent Data Analysis* 10:457-472.

[doi:10.1007/11552253_27](https://doi.org/10.1007/11552253_27) and [doi:10.3233/ida-2006-10505](https://doi.org/10.3233/ida-2006-10505) · Read: in full by an agent; both versions re-checked page by page by a second agent against the existing entry (key claims checked in the main session, notes `C:\work\aln_combos\reading\pensa2005_notes.md`), PDFs `C:\Temp\lit\ida05.pdf` (conference), `C:\Temp\lit\idaj.pdf` (journal)

Local patterns ("bi-sets": a set of objects with a set of properties, each set listed with its supporting objects)
are used to describe and check the groups found by bi-clustering; δ-bi-sets (sets whose properties hold in all but δ
of their objects) are mined, among other data, on *Plasmodium* gene-expression data. Collections of patterns are
compared with a score σ based on the shared area (objects × properties) of the best-matching pattern in the other
collection. In the conference paper σ is one-directional, averaged over the reference collection only; the journal
version makes it symmetric, averaging both directions. It is tested only by recovering three planted blocks from a
noised copy of one 30 x 15 table; the journal adds 100 runs of a co-clustering algorithm, which give different
groups each time.

**⚠ Weaknesses and contradictions.** No null and no significance; the output explodes (227 031 formal concepts on
a 435 x 48 table). σ measures area shared on the same objects, so it compares two collections from the same rows,
not from two independent samples of copies; using it on two 100-copy samples would need a version based on the
letters alone (the page's suggestion, not the paper's). In the journal the printed similarity formula disagrees with
its own worked Example 1, which follows the conference formula.

<details markdown="1">
<summary>Quote</summary>

- "We consider local patterns which are bi-sets, i.e., sets of objects associated to sets of properties" (journal abstract)
- "where Cr is the collection of formal concepts in reference r, Nr = |Cr|, Ca is a noised collection" (conference, p. 5)

</details>

<hr class="entry-sep" id="src-65">

### Kuznetsov SO, Ignatov DI (2009). Concept stability for constructing taxonomies of web-site users. arXiv:0905.1424.

[doi:10.48550/arXiv.0905.1424](https://doi.org/10.48550/arXiv.0905.1424) · Read: in full by an agent, re-checked page by page by a second agent against the existing entry (key claims checked in the main session, notes `C:\work\aln_combos\reading\kuznetsov2009_notes.md`), `C:\Temp\lit\kor.pdf`

A short application paper. A concept is a closed set of attributes together with all objects that have them (in the
owner's terms: a closed set of letters with its full list of carrier copies). Its stability index is the share of all
2^|A| subsets of the carriers A whose common attributes are still exactly the same set: "how much the concept intent
depends on particular objects of the extent", or "how likely we are to still observe a common group of interests if
we ignore several users". Concepts above a stability threshold are compared with the largest concepts (an "iceberg")
on data of web-site visitors: the two selections "look correlated, but nevertheless, substantially different", and
the stable set "contained very important, but not large groups of users".

**⚠ Weaknesses and contradictions.** One qualitative comparison on web data: no threshold value, no stability values,
no algorithm (2^|A| subsets cannot be listed for about 100 carriers; see Babin & Kuznetsov 2012 for the estimate) and
no null. The printed formula has a typo in the text layer ("B′ = A" where the words require that the subset's common
attributes equal the intent). Stability asks whether a set survives dropping some of its own carriers, which is
related to, but not the same as, the owner's test of recurrence in independent new samples of copies. The original
definition is in Kuznetsov 2007 (above).

<details markdown="1">
<summary>Quotes</summary>

- "The stability index of a concept indicates how much the concept intent depends on particular objects of the extent." (p. 3)
- "the stability index shows how likely we are to still observe a common group of interests if we ignore several users" (p. 3)
- "The set of stable extents contained very important, but not large groups of users." (p. 3)

</details>

<hr class="entry-sep" id="src-66">

### Klimushkin M, Obiedkov S, Roth C (2010). Approaches to the selection of relevant concepts in the case of noisy data. *ICFCA 2010*, LNCS 5986.

[doi:10.1007/978-3-642-11928-6_18](https://doi.org/10.1007/978-3-642-11928-6_18) · Read: in full (main session), PDF `C:\work\aln_combos\978-3-642-11928-6_18.pdf`

Toy tables with planted concepts and random cell flips: stability recovers the true concepts best among the indices
tried. A combined score (stability plus separation minus probability) is proposed with hand-set weights.

**⚠ Weaknesses and contradictions.** Toy data only; weights chosen by hand.

<details markdown="1">
<summary>Quote</summary>

- "The stability index describes the proportion of subsets of objects of a given concept whose closure is equal to the intent of this concept"

</details>

<hr class="entry-sep" id="src-67">

### Babin MA, Kuznetsov SO (2012). Approximating concept stability. *ICFCA 2012*, LNCS 7278.

[doi:10.1007/978-3-642-29892-9_7](https://doi.org/10.1007/978-3-642-29892-9_7) · Read: in full (main session), `C:\Temp\lit\babin.pdf`

Stability equals the chance that a random subgroup of the carriers has the same closure, so it can be estimated by
Monte Carlo sampling; no guaranteed fast approximation exists.

**⚠ Weaknesses and contradictions.** Leave-carriers-out, not new samples of the family.

<details markdown="1">
<summary>Quote</summary>

- "we can use a Monte Carlo method"

</details>

<hr class="entry-sep" id="src-68">

### Buzmakov A, Kuznetsov SO, Napoli A (2014). Concept stability as a tool for pattern selection. *FCA4AI workshop, CEUR Workshop Proceedings* (no DOI).

Read: in full by an agent; 2 quotes re-checked in the main session, `C:\Temp\lit\buz.pdf`

The closest published test of the owner's idea. They drew two disjoint samples from one dataset and compared the
stability of the same set of attributes in both: a set that is stable in one sample tends to be stable in the other.
They suggest a threshold (logarithmic stability above 5) for a concept to reflect a property of the whole population.

**⚠ Weaknesses and contradictions.** Tested on UCI benchmark tables, not on sequences; no DOI (workshop proceedings).

<details markdown="1">
<summary>Quotes</summary>

- "high stability of a concept in one dataset suggests that concepts with the same intent in other dataset drawn from the population have also high stability"
- "a concept should have logarithmic stability more than 5 in order to reflect any property of the population"

</details>

<hr class="entry-sep" id="src-69">

### Buzmakov A, Egho E, Jay N, Kuznetsov SO, Napoli A, Raïssi C (2015). On mining complex sequential data by means of FCA and pattern structures. *International Journal of General Systems* 45:135-159.

[doi:10.1080/03081079.2015.1072925](https://doi.org/10.1080/03081079.2015.1072925) · Read: in full by an agent (journal PDF and arXiv preprint); journal PDF re-checked page by page by a second agent against the existing entry, the bound on p. 5 checked against the page image in the main session (notes `C:\work\aln_combos\reading\buzmakov2015_notes.md`), PDF `C:\work\aln_combos\03081079.2015.1072925.pdf`

Concept stability (the share of subsets of a concept's carriers whose common description is still the same) used to
order patterns in sequences of hospital stays, so that an expert sees the most stable first; Table 5 lists patterns
with stability rank and support (for example 287 patients). Computing stability exactly is slow, so the paper gives a
quick bound from how many carriers a concept loses to each of its direct children, Δ(c, d): "Stab(c) ≤ 1 − max
1/2^Δ(c,d)". This is an upper bound, so it screens: a concept whose smallest Δ is below a cut cannot be stable. For a
stability threshold of 0.97 the cut is Δ ≥ −log2(1 − 0.97) = 5.06, which "find[s] all stable concepts (and some
unstable)". The arXiv preprint ([doi:10.48550/arXiv.1504.02255](https://doi.org/10.48550/arXiv.1504.02255)) has the
same title; the working record lists it as a separate paper.

**⚠ Weaknesses and contradictions.** Medical event sequences, not aligned DNA. No null, no P value and no comparison
between samples: stability is computed inside one data set, and the authors note that "stable concepts still depend
on the data-set". The Δ screen is a necessary condition, not a measure of stability itself.

<details markdown="1">
<summary>Quote</summary>

- "such as stability, to rank patterns with respect to their" ("interestingness")

</details>

<hr class="entry-sep" id="src-70">

### Houari A (2018). Contributions to biclustering of microarray data using formal concept analysis. Doctoral thesis, University of Tunis El Manar; arXiv:1811.09562.

[doi:10.48550/arXiv.1811.09562](https://doi.org/10.48550/arXiv.1811.09562) · Read: in full by an agent, `C:\Temp\lit\bio.pdf`

Uses a stability filter (0.8-1) on concepts from microarray gene-expression data.

**⚠ Weaknesses and contradictions.** Read by an agent; no sequence data.

---

## 6. Is a set more than chance? Nulls, significance and short summaries

<hr class="entry-sep" id="src-71">

### Seppänen JK, Mannila H (2004). Dense itemsets. *KDD 2004*, pp. 683-688.

[doi:10.1145/1014052.1014140](https://doi.org/10.1145/1014052.1014140) · Read: in full by an agent, re-checked page by page by a second agent against the existing entry (key claims checked in the main session, notes `C:\work\aln_combos\reading\seppanen2004_notes.md`), PDF `C:\work\aln_combos\1014052.1014140.pdf`

A set of items is dense if, for each of its subsets, some σ rows (σ a fixed number of rows) have on average at least
a fraction δ of that subset's items. The σ rows are chosen for each subset separately, "not necessarily all on the
same rows". Taking the minimum over all subsets (strong density) keeps out items that only ride along on a dense core
("free-riders") and allows level-by-level search. σ and δ are set by the user (top-k variants choose one of them);
a dense set can have frequency 0, that is, no row carrying all its items.

**⚠ Weaknesses and contradictions.** No null, no significance and no test across samples. Because the best rows are
chosen for each subset separately, a dense set has no fixed list of carriers, which the owner's table needs. Its
strength for this question is tolerance: a copy may lack some letters of a set, as decayed SINE copies do.

<details markdown="1">
<summary>Quote</summary>

- "not necessarily all on the same rows" (p. 3)

</details>

<hr class="entry-sep" id="src-72">

### Gionis A, Mannila H, Mielikäinen T, Tsaparas P (2006). Assessing data mining results via swap randomization. *KDD 2006*, pp. 167-176.

[doi:10.1145/1150402.1150424](https://doi.org/10.1145/1150402.1150424) · Read: in full (main session), PDF `C:\work\aln_combos\1150402.1150424.pdf`

The key paper on what null to use. Swap randomization keeps both each row's total and each column's total, by
repeatedly swapping pairs of 1s between rows and columns. A null that only permutes columns (like Quentin 1992 or
Archie 1989) makes frequent sets look far more significant, because real data have rows of very different load. For
SINE copies the row load is the number of minority letters a copy carries, which grows with age. About L swaps (L =
number of 1s) are enough for the frequent-set count to settle; they used 5L and 100-500 nulls. The alignment version:
take copies u and v and positions A and B where u has a minority letter at A but not B and v the reverse, and exchange
their letters at A and B.

**⚠ Weaknesses and contradictions.** Designed for binary tables; an alignment has one letter per position per copy, so swaps must keep that constraint (the alignment version above does). Contradicts the column-permutation nulls of Quentin 1992 (doi:10.1093/nar/20.3.487), Archie 1989 (doi:10.2307/2992285) and Faith & Cranston 1991 as too lenient when rows differ in load.

<details markdown="1">
<summary>Quotes</summary>

- "The sizes of the frequent set collections were always considerably smaller in the permuted data than in the original data"
- "already after L steps" (mixing)

</details>

<hr class="entry-sep" id="src-73">

### Webb GI (2007). Discovering significant patterns. *Machine Learning* 68:1-33.

[doi:10.1007/s10994-007-5006-x](https://doi.org/10.1007/s10994-007-5006-x) · Read: in full by an agent, re-checked by a second agent against the existing entry (pp. 1-28 and 33 in full, pp. 29-32 tables and references skimmed; key claims checked in the main session, notes `C:\work\aln_combos\reading\webb2007_notes.md`), PDF `C:\work\aln_combos\s10994-007-5006-x.pdf`

Patterns are rules of the form X → y (items X go with item y), with 1 to 4-6 items on the left. Two ways to control false patterns:
divide the significance level by the size of the whole search space (Bonferroni, search-space size given as a
formula), or divide the data into an exploratory and a holdout set, find candidates in the first and test each in the
second with a one-sided Fisher exact test, Bonferroni- or Holm-corrected only for the number of candidates. The
experiments split 50:50, and Webb notes that "There is no reason to suppose that this split should be optimal".
Random-data runs serve as controls. Webb says that a Monte Carlo randomisation test, used by a competing method,
cannot be built for rules with three or more conditions.

**⚠ Weaknesses and contradictions.** One split, no repeated resampling, so it tests whether a pattern comes back in
one other half, not in every sample; halving the data costs power. The tests assume the records are an
independent, identically distributed sample. Whether SINE copies of different age meet that is the page's
judgement, not Webb's: older copies carry more mutations (Price et al. 2004, doi:10.1101/gr.2693004). Counts only, no
carrier lists.

<details markdown="1">
<summary>Quote</summary>

- "The second divides the available data into exploratory and holdout sets"
- "There is no reason to suppose that this split should be optimal" (p. 24)

</details>

<hr class="entry-sep" id="src-74">

### Hanhijärvi S, Ojala M, Vuokko N, Puolamäki K, Tatti N, Mannila H (2009). Tell me something I don't know: randomization strategies for iterative data mining. *KDD 2009*, pp. 379-388.

[doi:10.1145/1557019.1557065](https://doi.org/10.1145/1557019.1557065) · Read: in full by an agent (quotes re-checked in the main session), PDF `C:\work\aln_combos\1557019.1557065.pdf`

The same row-and-column null, with p = (number of nulls at least as extreme + 1)/(number of nulls + 1), 1,000 nulls,
and Benjamini-Hochberg FDR 0.05. The important idea is iterative: once the most significant set is found, the
randomizations are constrained to keep its frequency close to the observed one, so later sets are judged beyond what
is already known. The constraint is soft (a swap that moves a kept frequency by one is still accepted with
probability exp(−4) ≈ 0.018), because the exact version is intractable. In the experiments only sets of 2 and 3 items
are tested, for 10 rounds, adding the set with the smallest P value each round; half of the rows are used to find
candidates and the other half to compute P values, against selection bias. The idea resembles the owner's "peeling"
of subfamilies one by one (the page's comparison, not the paper's).

**⚠ Weaknesses and contradictions.** Computationally heavy (randomizing one matrix took 64 ms without constraints and
5,200 ms with them on one data set). There is no stopping rule: a fixed number of rounds, and the number of
significant sets barely falls over 10 rounds; adding constraints can even make other sets more significant. The
authors warn that "Selecting itemsets in another fashion may produce very different results." No test of recurrence
across samples; counts only, no carrier lists.

<details markdown="1">
<summary>Quote</summary>

- "the itemset with the smallest p-value is inserted to the set of itemset constraints"

</details>

<hr class="entry-sep" id="src-75">

### De Bie T (2011). Maximum entropy models and subjective interestingness: an application to tiles in binary databases. *Data Mining and Knowledge Discovery* 23:407-446.

[doi:10.1007/s10618-010-0209-3](https://doi.org/10.1007/s10618-010-0209-3) · Read: in full (main session), PDF `C:\work\aln_combos\s10618-010-0209-3.pdf`

The same prior as swap randomization (row and column totals known), but written as an explicit probability for every
cell, so no randomized copies are needed and there is no resolution limit. A "tile" (a group of rows all having a
group of columns) is a closed set with its carriers. Its information is how surprising its cells are under the
model; its cost is roughly the number of rows plus columns. For a set of tiles, the individually best ones overlap,
so tiles are chosen greedily, each scored only on the cells not yet covered. For SINEs: a nested sub-subfamily set
scores only for its new carriers and letters, a direct way to turn ~20,000 nested sets into a short, age-corrected
summary.

**⚠ Weaknesses and contradictions.** Gives a ranking, not a P value; where to stop (the budget) is a choice. The model does not know that one copy has only one letter per position (small effect).

<details markdown="1">
<summary>Quotes</summary>

- "their resolution is limited by the inverse of the number of randomized data sets" (p. 409, about swap randomization)
- "the set of individually most interesting patterns is often not the most interesting set of patterns"

</details>

<hr class="entry-sep" id="src-76">

### Vreeken J, van Leeuwen M, Siebes A (2011). Krimp: mining itemsets that compress. *Data Mining and Knowledge Discovery* 23:169-214.

[doi:10.1007/s10618-010-0202-x](https://doi.org/10.1007/s10618-010-0202-x) · Read: in full by an agent (quotes re-checked in the main session), re-checked page by page by a second agent against the existing entry (key claims checked in the main session, notes `C:\work\aln_combos\reading\krimp2011_notes.md`), PDF `C:\work\aln_combos\s10618-010-0202-x.pdf`

Minimum description length: keep the sets that best compress the data. Candidate sets (closed sets work about as
well) are tried in a fixed order, and a set is kept only if the total size of the data plus the code table falls; the
baseline code uses single items as if independent. From millions or billions of candidates it keeps "hundreds to
thousands" (13 on Iris to 6,264 on Retail; 442 from 5.5 billion on Mushroom, where the number "stabilises at around
400"); kept sets average about 6 items. Each kept set has a usage, how often it is used in a cover of the data without
overlaps, which can be lower than its support. Code tables built on one part of the data classify unseen rows
(10-fold cross-validation). A swap-randomisation check (1,000 randomised copies keeping row and column totals) on
three data sets shows the real data compress better than their randomised copies; Wine, with 178 rows, passes.

**⚠ Weaknesses and contradictions.** Heuristic and order-dependent; no per-set expected count or P value. "Stability"
in the paper means the result changes little when candidate sets are removed, on the same data; whether the same sets
come back in another sample is not tested, and the idea of using one sample's code table to compress another is the
page's, not the paper's. The remark that "the size of the code table is dominant, precluding" discovery concerns four
very small classes of the Heart data in classification, not the 303-row data set as a whole, on which Krimp kept 79
sets. Usage counts lose carriers to larger overlapping sets, so they are not carrier counts.

<details markdown="1">
<summary>Quotes</summary>

- "closed frequent itemsets are a good alternative to be used as input for Krimp"
- "stabilises at around 400" (Mushroom)
- "it contains four very small classes. For such small databases, the size of the code table is dominant, precluding" (Heart classes, p. 37)

</details>

<hr class="entry-sep" id="src-77">

### Kirsch A, Mitzenmacher M, Pietracaprina A, Pucci G, Upfal E, Vandin F (2012). An efficient rigorous approach for identifying statistically significant frequent itemsets. *Journal of the ACM* 59:12.

[doi:10.1145/2220357.2220359](https://doi.org/10.1145/2220357.2220359) · Read: in full by an agent, re-checked page by page by a second agent against the existing entry (key claims checked in the main session, notes `C:\work\aln_combos\reading\kirsch2012_notes.md`), PDF `C:\work\aln_combos\2220357.2220359.pdf`

Sets of one fixed size k per run (k = 2, 3, 4 in the experiments). The null is a random table with the same number of
rows in which each item is placed in each row independently with its observed frequency: item frequencies are kept,
row lengths are not. Instead of testing every set, it tests the number of sets with support above a threshold, at a
few thresholds, and returns the smallest threshold s* above which the whole family of sets is significant, with a
bound on the false discovery rate of that family (not of single sets). A simpler procedure that tests each set with a
binomial P value and a Benjamini-Yekutieli correction is given for comparison. On real data s* can be infinite (no
threshold passes).

**⚠ Weaknesses and contradictions.** Only high-support sets are reachable, and the guarantee is for the family, not
per set. The authors note "our method is most powerful when all items have similar frequencies", which letter
frequencies in an alignment are not. Free row lengths are the page's concern: older copies carry more mutations
(judgement, not in the paper). Its null also lets one copy carry two letters at one position (judgement). Counts only,
no carrier lists.

<details markdown="1">
<summary>Quote</summary>

- "represents a substantial deviation from what would be expected in a random dataset"
- "in which individual items are placed in transactions independently" (p. 2)
- "We note that our method is most powerful when all items have similar frequencies." (p. 21)

</details>

<hr class="entry-sep" id="src-78">

### Tatti N, Vreeken J (2012). Comparing apples and oranges: measuring differences between exploratory data mining results. *Data Mining and Knowledge Discovery* 25:173-207.

[doi:10.1007/s10618-012-0275-9](https://doi.org/10.1007/s10618-012-0275-9) · Read: in full by an agent (quotes re-checked in the main session), re-checked page by page by a second agent against the existing entry (notes `C:\work\aln_combos\reading\tatti2012_notes.md`), PDF `C:\work\aln_combos\s10618-012-0275-9.pdf`

A distance between two sets of data-mining results. Each result is first turned into "tiles" (a set of rows with a
set of columns; an itemset becomes a tile through its carrier rows), and the distance compares the maximum-entropy
models built from the two tile sets, optionally on top of shared background knowledge. For exact tiles it reduces to
the Jaccard dissimilarity of the cells they cover, after removing the cells already covered by the background. The
distance can be 0 for different tile sets, and the triangle inequality holds only for exact tiles. (The data set
called "DNA" in the experiments is tumour copy-number amplification data, not sequences.)

**⚠ Weaknesses and contradictions.** The tiles must refer to shared row and column identities with mutually consistent
frequencies, which is automatically true for results from one data set; the paper never compares results from
different rows. So two different 100-copy samples cannot be compared as written; sets would have to be compared by
their letters (positions), not their carriers (the page's inference). Turning results into tiles loses information.
No per-set expected count, P value or test across samples.

<details markdown="1">
<summary>Quote</summary>

- "coincides with Jaccard dissimilarity"

</details>

---

## 7. What was not found

- No published work combines per-position letter shares with a table of non-random letter combinations (pairs and larger) and their carrier counts for a repeat alignment. Price et al. 2004 come closest in print (pairs only). The COSEG code, built from Price's programs, also tests triples against an expected count, but reports subfamilies, not a table of combinations with carriers. ARMiCoRe and Chen et al. 2016 have larger sets with no expected count; Galeone et al. 2024 filter sets of 2 to 7 changes by Zhang's metric (observed against expected), with no P value, and their carriers are pairs of sequences, not copies.
- No display ties an UpSet-like set matrix to the position axis of an alignment.
- No application of concept lattices or concept stability to DNA, protein or SNP alignments was found.
- No study tests whether whole letter combinations come back in independent random samples of copies of one family. The nearest is Jurka & Milosavljevic 1991, who found Alu splits in one set of copies and proved them in a second, independent set, but one hidden position at a time. Closest in spirit to the resampling plan is Milosavljevic et al. 1989, who halved an Alu sample of 126 copies repeatedly: the J/S split survived at 63 copies and vanished at about 31, so a grouping has a sample-size threshold rather than a fixed set of positions (nested halving, not independent draws). Outside biology, Buzmakov et al. 2014 (two disjoint samples of benchmark tables) and Yang et al. 2001 (validation on a second sample).
- No source found measures the **upper** limit on how many copies an alignment can hold before it stops being usable for this. The owner's constraint (stated 2026-12-04): every copy added brings its own random insertions and deletions, so past some number the alignment loses internal coherence — columns spread and letters that belong together no longer sit one above the other. His working set of about 100 copies (about 50 from each subfamily, combined and realigned from scratch with reordering, to see whether they re-separate) is squeezed between that ceiling and a floor. The floor is lack of statistical power and is already settled in his own SubFam work (`C:\work\SubFam_git\docs\MANUSCRIPT_BMC_v9.md`, Parameters, Input size and Example 4): at N = 50 and p = 0.36 a consensus base needs at least 18 agreeing copies, so a group of fewer than about N copies cannot reach the support threshold and gets no row of its own; measured on 30,000 hg38 chr1 Alu copies against the Price et al. subfamilies, all 74 with ≥ 50 expected copies were recovered, 88 of 90 with 10–50 and 45 of 49 with fewer, and the manuscript states that about N is a nominal figure, not a detection limit. Milosavljevic et al. 1989 are the published analogue of that floor (the J/S split survived at 63 copies and vanished at about 31). The ceiling has no measurement in these 78 sources and none in the SubFam work either.
- Only Price et al. 2004 correct for copy age; the swap null of Gionis et al. 2006 and the MaxEnt model of De Bie 2011 do it in general form.
- The older Alu print literature, now read in full, already holds parts of the idea: Britten et al. 1988 argue subfamilies from correlated changes and draw copies × diagnostic positions with dots for matches; Faulkner & Jurka 1988 test pairs of columns with a probability; Quentin 1988 and 1989 show letter shares per position and group copies by shared frequent changes; Jurka & Milosavljevic 1991 test, on an independent set of copies, whether the other letters predict a hidden one; Labuda & Striker 1989 supply the missing null, comparing substitutions per position with Poisson and binomial expectations on separate CpG and non-CpG clocks, and read the excess over it as evidence of subfamily structure; Jurka & Zuckerkandl 1991 find a multi-position signature with a column-correlation routine and warn that CpG sites make weak items and that gene conversion can assemble a set without common descent. None of them lists sets of three or more letters with carrier counts against an expected count. The nearest later precedent is the COSEG code (triples with an exact probability, no carrier table); a published table of such sets with carriers was not found.
