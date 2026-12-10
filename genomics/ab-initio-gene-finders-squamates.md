---
title: Ab initio and deep-learning gene finders for squamate genomes without RNA-seq - Tiberius, Helixer, ANNEVO, GALBA and others
type: literature-digest
---

> Type: literature digest. Survey made 2026-12-10. Each entry says how it was read (full text, abstract only, README). Key numbers and quotes were re-checked against the saved files.
> Use when the topic is: annotating a lizard, snake or amphisbaenian genome assembly with no RNA-seq of its own; choosing between Tiberius, Helixer, ANNEVO, GALBA, BRAKER, AUGUSTUS, GeneMark, EGAPx, Paludamentum, Vipsania or OrionGeno; how accurate deep-learning gene finders are on reptiles; gene finders on fragmented assemblies.

# Ab initio and deep-learning gene finders for squamate genomes without RNA-seq

<!-- lit-index:start -->
<nav class="lit-index" markdown="0">
<h2 id="index-of-works">Index of works (14)</h2>
<p class="lit-index-sec">Deep-learning ab initio predictors</p>
<ol><li value="1"><a href="#src-1">Gabriel 2026 - Accurate ab initio gene prediction in eukaryotes with Tiberius in multiple clades</a></li><li value="2"><a href="#src-2">Gabriel et al. 2024 - Tiberius: end-to-end deep learning with an HMM for gene prediction</a></li><li value="3"><a href="#src-3">Holst 2025 - Helixer: ab initio prediction of primary eukaryotic gene models combining deep learning and a hidden Markov model</a></li><li value="4"><a href="#src-4">Zhang 2026 - Highly accurate ab initio gene annotation with ANNEVO</a></li><li value="5"><a href="#src-5">Zhang &amp; Ye 2026 - Navigating deep learning-based ab initio gene annotation: a practical guide for users</a></li></ol>
<p class="lit-index-sec">Evidence-based and protein-hint pipelines</p>
<ol><li value="6"><a href="#src-6">Gabriel 2024 - BRAKER3: Fully automated genome annotation using RNA-seq and protein evidence with GeneMark-ETP, AUGUSTUS, and TSEBRA</a></li><li value="7"><a href="#src-7">Brůna 2023 - Galba: genome annotation with miniprot and AUGUSTUS</a></li><li value="8"><a href="#src-8">Paludamentum (Gaius-Augustus, GitHub README, read 2026-12-10)</a></li><li value="9"><a href="#src-9">NCBI EGAPx (GitHub README, read 2026-12-10)</a></li></ol>
<p class="lit-index-sec">Other gene finders</p>
<ol><li value="10"><a href="#src-10">Krieg et al. 2026 - Vipsania: Unsupervised Deep Gene Finding</a></li><li value="11"><a href="#src-11">Liu 2026 - Scaling genome annotation across the eukaryotic tree of life with OrionGeno</a></li><li value="12"><a href="#src-12">AUGUSTUS and GeneMark-ES (pretrained sets and one snake test)</a></li></ol>
<p class="lit-index-sec">Squamate practice and fragmented assemblies</p>
<ol><li value="13"><a href="#src-13">Tiberius vertebrate predictions table (Greifswald, read 2026-12-10)</a></li><li value="14"><a href="#src-14">No squamate genome paper using these tools, and no N50 study, was found</a></li></ol>
</nav>
<!-- lit-index:end -->

## What this page is

The question: which gene finder should annotate de novo squamate assemblies (contig-level HiFi assemblies, 1.4-2.3 Gb, no RNA-seq of their own), how accurate is each on squamates, and what does each need. Companion page: [Finding genes across squamate genomes, and why genes look absent](../squamate-gene-search-and-absence/) (protein searches, projection, false losses).

**What the sources say, in short.**
- Two published benchmarks include a squamate. The Tiberius multi-clade preprint tests the lizard *Zootoca vivipara*: gene F1 Tiberius 56.0, ANNEVO 34.8, Helixer 19.4, BRAKER3 74.3 (BRAKER3 had RNA-seq and proteins). The Helixer paper tests the snake *Pseudonaja textilis*: Helixer gene F1 0.289, GeneMark-ES 0.102. No benchmark on an amphisbaenian, and none on a fragmented assembly, was found.
- Tiberius's Vertebrata model (2025-11) was trained on 34 non-mammalian vertebrates, four of them squamates (*Anolis sagrei*, *Elgaria multicarinata*, *Eublepharis macularius*, *Podarcis raffonei*). Its exon accuracy on *Zootoca* (F1 88.1) is as good as BRAKER3's; its gene accuracy is not (about half its genes are not exact matches).
- BRAKER3 cannot run without RNA-seq. For protein-only annotation of a large vertebrate genome its authors recommend GALBA (miniprot + AUGUSTUS). Paludamentum (Tiberius group) has a proteins-only mode combining Tiberius, Vipsania and protein alignments, with no published accuracy yet.
- ANNEVO's current release has no reptile model (Aves is the nearest). AUGUSTUS has no lizard or snake parameter set. Helixer's vertebrate model dates from 2022.
- Each tool's authors win their own benchmark (Tiberius vs ANNEVO vs OrionGeno). The truth sets are NCBI RefSeq (Gnomon) annotations, which are computed, not curated.
- No study measured gene-finder accuracy against contig N50. Only qualitative remarks exist (Helixer on fragmented plant genomes, GALBA on fragmented whale assemblies).

| Tool | Squamate result | Needs | Fit for assemblies without RNA-seq |
|---|---|---|---|
| Tiberius v2.0.0, Vertebrata model | *Zootoca* gene F1 56.0, exon F1 88.1 | GPU >= 8 GB; about 50 min per 1.4 Gb on an A100; one isoform, no UTRs | yes, as a fast first track; untested on snakes and amphisbaenians |
| Helixer, vertebrate model 2022 | *Zootoca* gene F1 19.4; snake gene F1 0.289, BUSCO 93.1 % | GPU; 6 h for *Zootoca*; predicts UTRs | usable, lower gene accuracy |
| ANNEVO | *Zootoca* gene F1 34.8 (older 'Vertebrate other' model) | GPU 3.8 GB; fast; non-commercial licence | no reptile model in the current release |
| BRAKER3 | *Zootoca* gene F1 74.3 | RNA-seq mandatory | no |
| GALBA (miniprot + AUGUSTUS) | none | proteomes of close relatives; CPU | yes, the authors' route for large vertebrate genomes with proteins only |
| Paludamentum, proteins mode | none published | Tiberius + Vipsania models, proteins, GPU | yes, but unbenchmarked |
| AUGUSTUS pretrained | none (chicken, zebra finch, human, zebrafish sets) | training | only after training |
| GeneMark-ES | snake gene F1 0.102, BUSCO 7.9 % | none | poor in its one squamate test |
| EGAPx | none | RNA-seq highly recommended | not documented without RNA |
| Vipsania, OrionGeno | no reptile test | GPU | weaker for vertebrates (Vipsania, own words); unvalidated (OrionGeno) |

## Deep-learning ab initio predictors

<hr class="entry-sep" id="src-1">

### Gabriel L, et al. (2026). Accurate ab initio gene prediction in eukaryotes with Tiberius in multiple clades. bioRxiv

[doi:10.64898/2026.04.24.720536](https://doi.org/10.64898/2026.04.24.720536). Read: full text (Europe PMC PMC13142403, CC BY) and the full supplement (v1); v2 main text read, v2 supplement not read. Model config and README from GitHub Gaius-Augustus/Tiberius.

**In short.** New Tiberius models for several clades, benchmarked on 33 test species against Helixer, ANNEVO and BRAKER3. The Vertebrata test set includes one squamate, *Zootoca vivipara*. On it Tiberius has the best exon F1 of all tools, including BRAKER3, but a gene F1 18 points below BRAKER3.

<details><summary>More</summary>

- *Zootoca vivipara* row, Suppl. Table 26 (Exon Sn Pr F1 | Transcript Sn Pr F1 | Gene Sn Pr F1): "Tiberius 87.3 89.0 88.1 34.8 52.5 41.9 60.0 52.5 56.0"; "BRAKER3 80.3 93.8 86.5 49.1 65.7 56.2 71.7 77.0 74.3"; ANNEVO gene F1 34.8; Helixer gene F1 19.4.
- *Gallus gallus* (bird) in the same table: Tiberius gene F1 59.1, ANNEVO 38.9, Helixer 26.0.
- Text: "The largest gap was in non-mammalian Vertebrata, where BRAKER3 exceeded Tiberius by about 19 percentage points at gene level and 15 at transcript level F1 scores."
- BRAKER3 in this table "used the proteomes of Tiberius' training species and short-read RNA-Seq", so 74.3 is not a no-RNA comparison.
- Training: the model config states "This model was trained on vertebrates including fish, birds, lizards, and mammals. It should be preferred on non-mammalian vertebrate genomes over the mammalian model." The training list includes *Anolis sagrei*, *Elgaria multicarinata webbii*, *Eublepharis macularius* and *Podarcis raffonei*, plus an alligator, a turtle and birds; no snake or amphisbaenian was seen in it.
- Gene level means "a locus was counted as correctly predicted if at least one transcript matched the reference annotation exactly"; UTRs excluded.
- Limits stated by the authors: "they predict only a single isoform per locus"; UTRs are not predicted.
- Runtime on *Zootoca* (1.44 Gb, A100 80 GB): Tiberius 0:49 h, ANNEVO 0:52 h, Helixer 6:06 h, BRAKER3 64:03 h.
- Masking (README): "We generally recommend using unmasked models as the safer default"; hard-mask with RED if a repeat-rich genome gives too few genes.
- Extrinsic evidence (proteins, RNA-seq) is not in Tiberius itself: the README sends it to Paludamentum.

</details>

⚠ Weaknesses and contradictions: the truth is the RefSeq Gnomon annotation, not a curated set. *Zootoca*'s close relative *Podarcis raffonei* (a lacertid) is in the training set, so *Zootoca* is an easy squamate test; snakes and amphisbaenians are further away and untested. The ANNEVO run used an older 'Vertebrate other' model (v2.2.1) that the current ANNEVO release no longer lists. The preprint's reference for ANNEVO gives the DOI 10.1038/s41592-025-02997-5, which Crossref resolves to a different item; the ANNEVO paper is 10.1038/s41592-026-03036-7. ANNEVO's authors report the opposite ranking on their own benchmark (see ANNEVO below).

<hr class="entry-sep" id="src-2">

### Gabriel L, Becker F, Hoff KJ, Stanke M (2024). Tiberius: end-to-end deep learning with an HMM for gene prediction. Bioinformatics 40: btae685

[doi:10.1093/bioinformatics/btae685](https://doi.org/10.1093/bioinformatics/btae685). Read: full text (PMC11645249).

**In short.** The original, mammal-only Tiberius. On three mammals it matched BRAKER3 with RNA-seq at gene level and beat Helixer and AUGUSTUS by far.

<details><summary>More</summary>

- "Tiberius achieved an F1-score of 89.7% at exon level and 55.1% at gene level, followed by Helixer (72.9% and 19.3%, respectively) and then AUGUSTUS (67.3% and 12.4%, respectively)".
- Against BRAKER3 (10 RNA-seq libraries per species): "1.4% and 6.5% points higher than that of BRAKER3 (53.7% and 83.2%)".
- Suggested route for a new clade: "to use BRAKER3 for a selection of genomes with available RNA-seq data, to train Tiberius on the BRAKER3 annotations, and to use Tiberius for the remaining genomes of the clade."

</details>

⚠ Weaknesses: three mammal test species only; the chicken result is in a figure only (numbers not read). Superseded for non-mammals by the multi-clade models above.

<hr class="entry-sep" id="src-3">

### Holst F, et al. (2025). Helixer: ab initio prediction of primary eukaryotic gene models combining deep learning and a hidden Markov model. Nature Methods

[doi:10.1038/s41592-025-02939-1](https://doi.org/10.1038/s41592-025-02939-1). Read: full text (PMC13076211) and Supplementary Information; README from GitHub weberlab-hhu/Helixer.

**In short.** Helixer predicts coding regions, UTRs and intron-exon boundaries from sequence alone. Its vertebrate model (released 2022-12-30) was trained on 314 vertebrate genomes, including *Anolis carolinensis*, *Pogona vitticeps* and *Sceloporus undulatus*. One used test species is the snake *Pseudonaja textilis*: gene F1 0.289 and BUSCO 93.1 %, against 0.102 and 7.9 % for GeneMark-ES.

<details><summary>More</summary>

- *Pseudonaja textilis* gene level (Suppl. Table S11): precision 0.259 / recall 0.328 / F1 0.289 (Helixer) vs 0.072 / 0.177 / 0.102 (GeneMark-ES). Exon F1 0.791 vs 0.582. BUSCO: reference 98.0 %, Helixer 93.1 %, GeneMark-ES 7.9 %.
- Birds at gene level are lower: *Falco naumanni* F1 0.186, *Chiroxiphia lanceolata* 0.165.
- Fragmentation (plants only): precision was lowest for the species "which we note have the most fragmented assemblies"; "less precise at defining gene boundaries, particularly in fragmented genomes".
- "Helixer.py can annotate the 263-Mbp *Oryza brachyantha* genome in 27 min and the 3.3-Gbp human genome in just under 8.5 h".
- On Tiberius: "Tiberius still outperforms Helixer" in mammals; Helixer notes that Tiberius lacks "the phylogenetic diversity of the Helixer models".

</details>

⚠ Weaknesses and contradictions: the gene-level metric (gffcompare, primary transcripts) differs from the Tiberius preprint's, so the snake 0.289 and the *Zootoca* 19.4 are not directly comparable. The truth is the RefSeq annotation. 17 of the Tiberius preprint's 33 test species were in Helixer's training, so Helixer's numbers there are partly in-sample (*Zootoca* was not). The vertebrate model has not been updated since 2022.

<hr class="entry-sep" id="src-4">

### Zhang P, et al. (2026). Highly accurate ab initio gene annotation with ANNEVO. Nature Methods

[doi:10.1038/s41592-026-03036-7](https://doi.org/10.1038/s41592-026-03036-7). Read: ABSTRACT ONLY (paywalled); GitHub xjtu-omics/ANNEVO README v2.3.3 and its performance notes.

**In short.** A mixture-of-experts genomic language model. The abstract claims it "substantially outperforms existing ab initio methods" on 566 species. Current models: Mammalia, Insecta, Aves, Actinopteri, Magnoliopsida, Fungi. There is no reptile model; Aves is the nearest.

<details><summary>More</summary>

- README: "Supported lineages are Mammalia, Insecta, Aves, Actinopteri, Magnoliopsida, and Fungi."
- Own benchmark (README): *Gallus gallus* locus recall 67.4 / precision 68.1, BUSCO 98.1; no reptile species.
- The authors note that test species may have been in Tiberius and Helixer training but not in ANNEVO's.
- Licence: "ANNEVO Non-Commercial License"; training code is open.

</details>

⚠ Weaknesses and contradictions: the paper itself was not read. The authors' own benchmark ranks ANNEVO above Tiberius; the Tiberius authors' benchmark ranks Tiberius 10-21 gene-F1 points above ANNEVO. The two use different metrics and different ANNEVO versions.

<hr class="entry-sep" id="src-5">

### Zhang P, Ye K (2026). Navigating deep learning-based ab initio gene annotation: a practical guide for users. National Science Review

[doi:10.1093/nsr/nwag631](https://doi.org/10.1093/nsr/nwag631). Read: full text (PMC13826016, CC BY).

**In short.** A user guide by the ANNEVO authors comparing Helixer, Tiberius and ANNEVO on speed and GPU memory: Tiberius 22.5 GB, Helixer 8.6 GB, ANNEVO 3.8 GB at the same batch size. Model coverage lists no reptiles.

<details><summary>More</summary>

- "ANNEVO provided the best balance of predictive performance, computational speed and hardware accessibility in our benchmark".
- "Helixer is also the only one of the three methods that directly predicts and outputs UTRs."
- With few training species per group (birds: 8, 4 and 7), all three still gave BUSCO above 90 % on chicken; BUSCO does not measure gene-structure accuracy.

</details>

⚠ Weakness: written by one tool's authors, so not an independent comparison.

## Evidence-based and protein-hint pipelines

<hr class="entry-sep" id="src-6">

### Gabriel L, et al. (2024). BRAKER3: Fully automated genome annotation using RNA-seq and protein evidence with GeneMark-ETP, AUGUSTUS, and TSEBRA. Genome Research 34: 769-777

[doi:10.1101/gr.278090.123](https://doi.org/10.1101/gr.278090.123). Read: full text (PMC10312602).

**In short.** The most accurate open evidence pipeline in its benchmark, but only with RNA-seq.

<details><summary>More</summary>

- "Notably, BRAKER3 cannot be used without RNA-seq evidence. When only protein evidence is available, we recommend to use BRAKER2 for small and medium sized genomes and GALBA (Brůna et al., 2023a) for large vertebrate genomes."
- Benchmark species include *Gallus gallus* (no reptile); on chicken, gene F1 improved by 55 points over combined BRAKER1 + BRAKER2.

</details>

⚠ Weakness: no reptile in the benchmark.

<hr class="entry-sep" id="src-7">

### Brůna T, et al. (2023). Galba: genome annotation with miniprot and AUGUSTUS. BMC Bioinformatics 24: 327

[doi:10.1186/s12859-023-05449-z](https://doi.org/10.1186/s12859-023-05449-z). Read: full text (PMC10472564); Table 1 (gene F1 per species) came out garbled and was not read.

**In short.** Trains AUGUSTUS from miniprot alignments of related proteomes. It is the BRAKER authors' route for large vertebrate genomes with proteins only, and it ran on fragmented whale assemblies, where it over-predicted single-exon genes.

<details><summary>More</summary>

- "GALBA is designed to be used with reference proteomes of (possibly several) closely related species."
- "Using a single protein donor instead of a set of several with GALBA usually leads to a decrease in accuracy (on average 4% points gene F1)."
- Fragmented assemblies: "GALBA predicted between 53k and 78k genes in these assemblies. The ratio of mono- to multi-exonic genes suggests an overprediction of single-exon genes."

</details>

⚠ Weaknesses: no squamate tested; the per-species accuracy table was not read (source request).

<hr class="entry-sep" id="src-8">

### Paludamentum (Gaius-Augustus, GitHub README, read 2026-12-10)

[github.com/Gaius-Augustus/Paludamentum](https://github.com/Gaius-Augustus/Paludamentum). Read: README only.

**In short.** A Nextflow pipeline from the Tiberius group combining Tiberius, Vipsania, miniprot protein alignments and optional RNA-seq. It has a mode for a genome plus proteins with no reads.

<details><summary>More</summary>

- "Mode `proteins`: a genome and proteins, no reads. Both gene finders run, and the integration selects among their two gene sets with the protein evidence."
- "This mode needs a Tiberius and a Vipsania model."
- Without RNA-seq of your own, it can fetch public RNA-seq of the species or relatives (pyVARUS).

</details>

⚠ Weakness: no paper and no accuracy figure for any mode was found.

<hr class="entry-sep" id="src-9">

### NCBI EGAPx (GitHub README, read 2026-12-10)

[github.com/ncbi/egapx](https://github.com/ncbi/egapx). Read: README only.

**In short.** The user-runnable RefSeq Gnomon pipeline. Supported groups include Sauropsida; the README asks for RNA-seq.

<details><summary>More</summary>

- "EGAPx takes an assembly FASTA file, the taxonomy ID (taxid) of the organism, and RNA sequencing data."
- "Running EGAPx with RNA-seq (short reads, long reads, combination) is highly recommended".

</details>

⚠ Weakness: whether it runs without RNA-seq is not documented in what was read (source request).

## Other gene finders

<hr class="entry-sep" id="src-10">

### Krieg R, Becker F, Saenko S, Diehl J, Stanke M (2026). Vipsania: Unsupervised Deep Gene Finding. bioRxiv

[doi:10.64898/2026.08.26.747235](https://doi.org/10.64898/2026.08.26.747235). Read: full text (PDF).

**In short.** An unsupervised deep gene finder. By its own account it is weakest in vertebrates.

<details><summary>More</summary>

- "Vipsania achieves a higher mean locus-level F1 score than supervised deep gene finders in every clade except VERTEBRATA."

</details>

⚠ Weakness: not better than Tiberius for vertebrates by its authors' own measure.

<hr class="entry-sep" id="src-11">

### Liu L, et al. (2026). Scaling genome annotation across the eukaryotic tree of life with OrionGeno. bioRxiv

[doi:10.64898/2026.04.26.720859](https://doi.org/10.64898/2026.04.26.720859). Read: full text v2 (PDF) and the GitHub benchmark page.

**In short.** A BGI gene finder trained on RefSeq clades including Reptilia. Its own 20-species benchmark has no reptile.

<details><summary>More</summary>

- Training groups: "vertebrates (Mammalia, Aves, Actinopterygii, Amphibia, Reptilia, and others)".
- Own benchmark mean gene F1: OrionGeno 75.08, ANNEVO 65.54, Tiberius 64.66 (20 species, no reptile).

</details>

⚠ Weaknesses: a competing group's own benchmark; non-commercial licence; no independent test.

<hr class="entry-sep" id="src-12">

### AUGUSTUS and GeneMark-ES (pretrained sets and one snake test)

AUGUSTUS species parameters (GitHub Gaius-Augustus/Augustus, config/species, listed 2026-12-10): chicken, zebra finch, human, zebrafish and *Xenopus tropicalis*; no lizard or snake set was found. Without species training AUGUSTUS scored gene F1 12.4 on mammals (Tiberius 2024). Self-trained GeneMark-ES on the snake *Pseudonaja textilis* gave gene F1 0.102 and BUSCO 7.9 % (Helixer paper, Suppl. Tables S11-S12).

⚠ Weakness: a directory listing, not a paper; GeneMark-ES behaviour on short contigs not found.

## Squamate practice and fragmented assemblies

<hr class="entry-sep" id="src-13">

### Tiberius vertebrate predictions table (Greifswald, read 2026-12-10)

[bioinf.uni-greifswald.de/bioinf/tiberius/genes/tib-tbl-vert.html](https://bioinf.uni-greifswald.de/bioinf/tiberius/genes/tib-tbl-vert.html). Read: the page.

**In short.** Tiberius predictions for 2,948 vertebrate assemblies, including squamates (e.g. *Phrynosoma blainvillii* 20,092 genes, *Naja naja* 23,419), with no quality measure. Gene counts of 20-23 thousand are plausible against reference squamate annotations; that is plausibility, not accuracy.

⚠ Weakness: no accuracy figure. One *Podarcis raffonei* row (182 Mb, 1,652 genes) looks like a partial entry; not investigated.

<hr class="entry-sep" id="src-14">

### No squamate genome paper using these tools, and no N50 study, was found

Searches of Europe PMC full text (Helixer, Tiberius or ANNEVO with lizard, snake, gecko, reptile, Squamata) and web searches found no squamate genome paper that reports annotating with Helixer, Tiberius or ANNEVO. Squamate genome papers found in search snippets used FGENESH++, funannotate, MAKER and Liftoff; they were not read. No published measurement of gene-finder accuracy against contig N50 was found. The only remarks are qualitative (Helixer on fragmented plant genomes, GALBA on fragmented whale assemblies above).

## Source requests (not read)

1. ANNEVO paper and its supplement (paywalled); the Research Square preprint page gave only a title.
2. Tiberius `docs/training_large_data.md` (training cost); the v2 supplement of the multi-clade preprint.
3. GALBA Table 1 (gene F1 per species); the BRAKER/GALBA route-map chapter (arXiv 2403.19416, saved, not read in detail).
4. EviAnn (Nature Methods, doi 10.1038/s41592-026-03156-0), BRAKER4 documentation, EGAPx without RNA-seq.
5. Paludamentum `docs/combined_flow.md` and any benchmark of its proteins mode.
6. OrionGeno per-species benchmark table and Supplementary Table 4.
7. Genome foundation models (SegmentNT, Evo 2, Nucleotide Transformer, GENA-LM) as gene finders: not searched in depth.
