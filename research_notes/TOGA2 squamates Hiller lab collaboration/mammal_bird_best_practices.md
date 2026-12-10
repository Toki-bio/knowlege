# Best practices from large-scale TOGA/TOGA2 use (mammals, birds, other clades) for a 100+ genome squamate project

Scope: lessons from Kirilenko et al. 2023 (TOGA, 488 mammals and 501 birds), Zoonomia, Bat1K (Jebb 2020; vampire bat 2022), VGP, Hiller-lab gene-loss papers (cetaceans, hummingbirds), TOGA2 (2,162 assemblies), external TOGA users (Perciformes 2025, Freedman & Sackton 2025), and the TOGA2 code at v2.0.12 (commit 942b45c).

This note does not repeat material in `../Squamate genome annotation and TOGA2/` (toga2.md, toga2_fulltext.md, projection_tools.md, squamate_specifics.md). It points to those notes where they already cover a topic. Code citations are to a local read-only clone of hillerlab/TOGA2 at commit 942b45c. The clone was read, not run. The paths given are relative to the repository root, so `https://github.com/hillerlab/TOGA2/blob/942b45c/<path>#L<n>` should resolve if that commit is public.

Fact vs inference: everything under "Cited Findings" is sourced. Anything about squamates is under "Inferences" unless a source says so explicitly.

---

## 1. Reference choice and number

### Takeaway
The Hiller lab chose references for annotation quality first and phylogenetic position second. Human and mouse (GENCODE) were used for placentals, and chicken (RefSeq) for birds. TOGA2 then moved to 4–5 within-clade references per class and merged them with `integrate`. A reference with an incomplete annotation (zebra finch, emu) underperforms even when it sits phylogenetically well. For squamates the lesson is to choose several references with curated or transcript-rich annotations, spread across the deep splits of the clade, rather than one "central" species.

### Cited Findings
- TOGA is designed to use "a well annotated genome such as human, mouse or chicken" as reference. The classifier was trained on human–mouse 1:1 Ensembl orthologs. Cow, horse and cat were added as extra references. For marsupials and monotremes "human is not a powerful reference and a marsupial and a monotreme mammal should be used as the reference instead." — [Kirilenko et al. 2023, Science (PMC10193443)](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- With chicken as the only bird reference, TOGA annotated a median of 14,058 orthologs across 501 bird assemblies. Mammals with a human reference had a median of 18,049. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- Bat1K (Jebb 2020) projected four references into each bat: the human, mouse and *Myotis lucifugus* Ensembl 96 annotations, plus a *M. myotis* annotation. A within-clade reference was therefore combined with the two best-annotated mammals. — [Jebb et al. 2020, Nature (PMC8075899)](https://pmc.ncbi.nlm.nih.gov/articles/PMC8075899/)
- An external fish study (Perciformes, 2025) used two references (*Sander lucioperca*, *Sparus aurata*). It also ran *Oreochromis niloticus* through the same pipeline to test whether a gene was lost in a reference itself. When the two references disagreed, the more intact status was kept. The authors' reason: "Gene annotations based on pairwise genome alignments are prone to reference bias." — [PLOS Genetics 2025 (PMC12154703)](https://pmc.ncbi.nlm.nih.gov/articles/PMC12154703/)
- TOGA2 single-reference results show that annotation completeness limits a reference as much as phylogenetic position does. Zebra finch and emu alone did not beat RefSeq in birds; the paper attributes this "likely" to the lower completeness of their input annotations. Mandarinfish (97.74% complete input) underperformed for Syngnathiformes. Details are in `toga2_fulltext.md`, sections 1 and 4. — [TOGA2 preprint, bioRxiv 10.64898/2026.06.30.735536](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full)
- TOGA2 integration resolves projections across references, but it "does not infer orthology or gene loss". Those stay pairwise per reference (summary in `toga2_fulltext.md`, section 3). Gene-level loss calls need a reference gene→transcript mapping (`--isoform_file`). Without it, "gene-level loss classification does not appear in the final results at all." — [TOGA2 wiki, Loss-status-classification.md l.22–26](https://github.com/hillerlab/TOGA2/wiki/Loss-status-classification); `toga2.py:236`
- In TOGA2, a reference transcript (and gene) takes the *best* status among its orthologous projections. The precedence is FI > I > PI > UL > L > M > (PG, PP) > N. A gene is therefore "lost" only if no orthologous projection of any of its transcripts is better than L. — [TOGA2 wiki, Loss-status-classification.md l.22, l.156–172](https://github.com/hillerlab/TOGA2/wiki/Loss-status-classification)

### Inferences
- For squamates, the analogue of "human + mouse" is two or more richly annotated squamates, each with full-length transcripts. Their annotations should have UTRs (TOGA2 prefers UTR-bearing transcripts; see `toga2_fulltext.md`, section 4). The aim is that every query has a reference within roughly the distance that worked for fish (TOGA2 used five percomorph references for about 115 My of divergence). Plausible anchors are a lacertid, an iguanian, a gekkotan and a snake. The species named here are illustrative only; no source recommends them.
- Before using a reference, audit its annotation completeness, for example with compleasm on its proteome. TOGA2 showed that a mid-quality reference annotation (zebra finch, emu) wastes the phylogenetic advantage.
- Use the Perciformes trick: run each reference genome as a query against the other references. A gene that looks "lost in all queries" may simply be broken in the reference annotation.

### Gaps
- No source gives a quantitative "reference spacing" rule, such as a maximum substitutions per neutral site. The Hiller lab works qualitatively ("alignable clade"; extra reference for "highly divergent Syngnathiformes").
- No published squamate reference set or squamate classifier training exists in any source found.

---

## 2. Assembly quality: what it does to TOGA results, and how assembly error is separated from real loss

### Takeaway
TOGA is used by the Hiller lab as an assembly-quality metric. Base errors (indels in homopolymers in short-read, Illumina-only or unpolished assemblies) turn into "inactivating mutations". Gaps turn into "missing". BUSCO does not separate the two. Before any loss claim, raw reads are checked. In the vampire bat case, a reference-quality HiFi assembly polished with DeepVariant was built because the old assembly's base errors mimicked gene losses. Older short-read assemblies also falsely lose GC-rich genes, which matters for squamate microchromosomes.

### Cited Findings
- TOGA "explicitly distinguishes between these two different assembly issues" (base errors vs missing sequence). An exon overlapping a run of ≥10 N's is counted as missing sequence. Ortholog counts rise with contig and scaffold N50, and contig N50 was the most influential predictor in the GLM. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/). The TOGA2 default is still `assembly_gap_size: 10` (`src/python/modules/defaults.py`, `assembly_gap_size` entry next to l.44–70).
- Examples from TOGA 2023:
  - Gaur vs cow: 14.2% vs 4.3% of genes had inactivating mutations, "whereas both assemblies are indistinguishable in terms of BUSCO completeness (95.8 vs. 95.5%)".
  - Antarctic fur seal: 56% of genes had inactivating mutations.
  - Weddell seal: 31% of genes had missing exonic sequence.
  - *Rhinolophus ferrumequinum* vs *R. sinicus*: TOGA completeness 94.4% vs 88.2%, but BUSCO 96.4% vs 96.3%.
  - canFam5 showed more base errors than canFam4 and dingo.
  — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- Fragmentation: TOGA joins gene fragments across scaffolds. In Steller's sea cow (scaffold N50 1.4 kb), relative CDS length rose from 28% to 70% after joining. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- TOGA does not correct base errors itself. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- Vampire bat (TOGA, human hg38 reference, 27 bats):
  - The earlier Illumina assembly had base errors that mimicked inactivating mutations, including genes where "multiple putative mutations in the same gene are all erroneous". The lesson is that several mutations in one gene do not prove loss in a poor assembly.
  - The authors built a haplotype-resolved HiFi assembly (596/557 gaps vs >50,000).
  - They chose DeepVariant over freebayes for polishing because it "vastly outperformed" freebayes on TOGA-counted inactivating mutations and Merqury QV. Polishing changed only sites unsupported by any CCS read.
  - Intact genes rose from 15,295 to 17,301, and missing genes fell from 1,841 to 128.
  — [Blumer et al. 2022, Sci Adv (PMC8956264)](https://pmc.ncbi.nlm.nih.gov/articles/PMC8956264/)
- VGP companion work found "thousands of genes completely or partially missing as false gene losses in the previous assemblies", many on newly assembled chromosomes. The authors attribute this mainly to short reads failing in high-GC regions. Missing sequence (up to 11% of the genome) was biased to GC-rich promoters and 5′ exons. Before scoring old assemblies, they removed genes falsely duplicated by haplotype-separation errors in the new ones. — [Kim et al. 2022, Genome Biology (PMC9516821)](https://pmc.ncbi.nlm.nih.gov/articles/PMC9516821/); [Rhie et al. 2021, Nature (PubMed 33911273)](https://pubmed.ncbi.nlm.nih.gov/33911273/)
- TOGA2: lower integrated completeness is "primarily associated with lower assembly contiguity". 230 of the TOGA2 assemblies are VGP Phase I. See `toga2_fulltext.md`, section 1. — [TOGA2 preprint](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full)
- TOGA2 classes and thresholds as implemented at v2.0.12:
  - **Missing:** more than 50% of the reference CDS missing (`MAX_MISSING_PM_THRESHOLD = 0.5`, `src/python/modules/cesar_wrapper_constants.py:303`).
  - **PM removed:** the "partially missing" class was dropped. Those cases become UL or M. — [wiki, Loss-status-classification.md l.51](https://github.com/hillerlab/TOGA2/wiki/Loss-status-classification)
  - **Exon presence:** exons are called present at ≥45% nucleotide identity and BLOSUM ≥20 (`cesar_wrapper_constants.py:203–204`; used at `processed_segment.py:3482`).

### Inferences
- For a 100+ squamate set with mixed assembly technologies, tabulate per-assembly "% genes with inactivating mutations" and "% missing" from TOGA2 alongside BUSCO/compleasm and Merqury QV. Use this to flag assemblies where loss calls should not be made. This is how TOGA 2023 used the metric; the specific QC gate is inference.
- Squamate microchromosomes are GC-rich (see `squamate_specifics.md`). By analogy with the VGP finding, apparent losses of microchromosome genes in short-read or 10x squamate assemblies should be presumed artefacts until checked with reads or a long-read assembly.
- If raw reads exist for an older assembly, polishing (DeepVariant on HiFi, or short-read polishing) before TOGA2 is cheaper than validating many false losses later.

### Gaps
- No published N50 or QV threshold at which TOGA loss calls become reliable; only correlations are reported.
- TOGA2 code read this session does not show any read-aware module. Correction with raw reads is a separate, manual step in every paper found.

---

## 3. Whole-genome alignment strategy at scale

### Takeaway
Every large Hiller-lab TOGA/TOGA2 resource used pairwise, reference-anchored LASTZ chains made with make_lastz_chains (LASTZ → axtChain → RepeatFiller → chainCleaner), one per reference–query pair. Zoonomia's reference-free 241-way Cactus HAL was used for constraint analyses, not as TOGA input. TOGA annotations distributed via Zoonomia came from the chain route. Converting HAL to chains is possible but undocumented by the Hiller lab.

### Cited Findings
- TOGA 2023 used LASTZ (1.04.00 or 1.04.03) with custom K, L, H and Y and the default matrix; axtChain linearGap=loose; RepeatFiller; chainCleaner (minBrokenChainScore=75,000, -doPairs). Chains scoring below 15,000 were not classified. The full TOGA2 recipe (K=2400, L=3000, Y=9400, H=2000; RepeatModeler and RepeatMasker soft-masking, plus WindowMasker and SRF for tandem-repeat-rich genomes) is in `toga2_fulltext.md`, section 4. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- TOGA2 code defaults (v2.0.12):
  - The command-line defaults are `--min_chain_score/-mcs 15000` and `--min_orthologous_chain_score/-minscore 15000` (`toga2.py:420–438`).
  - The internal defaults dictionary differs: `min_chain_score: 5000` (`src/python/modules/defaults.py:44–45`). This dictionary is probably the fallback for config or project-file runs; that is inference, not checked.
  - The wiki says both are 15,000 and that "lowering the threshold below 1000 is not recommended". — [TOGA2 wiki, Input-files, "Chain file sanity checklist"](https://github.com/hillerlab/TOGA2/wiki/Input-files)
  - Chains below `min_chain_score` are filtered before classification (`src/python/modules/toga_main.py:1858`, `:1924–1929`).
  - `orthology_threshold: 0.5` (`defaults.py:47`).
- Earlier Hiller-lab gene-loss screens used the same family of settings, for example hippo vs hg38: LASTZ K=2400, L=3000, default matrix, then axtChain, chainCleaner and chainNet. — [Huelsmann et al. 2019, Sci Adv (MPI-CBG PDF)](https://publications.mpi-cbg.de/Huelsmann_2019_7513.pdf)
- Zoonomia's 240-species alignment is a reference-free Cactus HAL. The Zoonomia site distributes TOGA annotations (gtf and bed12; references human, mouse, chicken and others) and asks users to cite Kirilenko et al. for them. — [Zoonomia "The Data"](https://zoonomiaproject.org/the-data/)
- Bat1K (2020) used a "120-mammal multiple genome alignment" for the loss screen and a MultiZ alignment for comparative Augustus. TOGA itself used pairwise chains. — [Jebb et al. 2020](https://pmc.ncbi.nlm.nih.gov/articles/PMC8075899/)
- External users who could not run make_lastz_chains built chains from a HAL (TOGA issue #143, Jan 2024):
  - Steps: hal2fasta → faToTwoBit; halStats → BED; halLiftover → PSL; then axtChain.
  - A reply advised projecting the HAL onto the reference and extracting pairwise reference→query chains.
  - The issue page was seen only through search snippets. GitHub API access to hillerlab/TOGA was not enabled in this session, so the resolution was not read.
  — [hillerlab/TOGA issue #143](https://github.com/hillerlab/TOGA/issues/143)
- The TOGA2 wiki "HAL" and "custom pipelines" input sections are still "To be expanded" (see `toga2_fulltext.md`, section 4).
- GPU aligner options in make_lastz_chains (KegAlign, hspz) are covered in `projection_tools.md`, Q4 and are not repeated here.
- Perciformes study: make_lastz_chains v1.0.0 for 37 genomes × 2 references. No custom parameters are reported. — [PMC12154703](https://pmc.ncbi.nlm.nih.gov/articles/PMC12154703/)

#### Running TOGA/TOGA2 from a Progressive Cactus HAL (priority topic for this project)
- **No Hiller-lab use of HAL as TOGA input was found.**
  - TOGA 2023 used LASTZ chains only. A grep of the TOGA2 preprint text for "Cactus", "HAL" and "halLiftover" found no hits. The only "multiple genome alignment" mentions are to an illustrative figure (ref. 102).
  - A grep of the TOGA2 v2.0.12 code for `hal`, `halLiftover` and `cactus` found no HAL handling. The only hit is a gene name in a training TSV.
  - The wiki says TOGA2 "was developed and tested with pairwise genome alignment data produced by the Hiller Lab LASTZ pipeline", which "produces high-scoring, highly contiguous alignment chains ideal for TOGA annotation". The section "Extracting alignment chains from HAL multiple genome alignment format" reads only "To be expanded".
  — [TOGA2 wiki, Input-files](https://github.com/hillerlab/TOGA2/wiki/Input-files); local clone at 942b45c.
- **Zoonomia did not feed its Cactus HAL to TOGA, as far as found.** The Zoonomia TOGA annotations are the Kirilenko et al. LASTZ-chain products, cited separately from the Cactus alignment. — [Zoonomia "The Data"](https://zoonomiaproject.org/the-data/); [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- **Official conversion route (Cactus): `cactus-hal2chains`.**
  - It builds UCSC chains between any set of `--queryGenomes` and `--targetGenomes`. With either flag unset, it uses all leaf genomes.
  - By default it runs `halLiftover | axtChain` ("as in CAT"); `--useHalSynteny` is an alternative.
  - It batches pairs per node so each node copies the HAL once, because "the HAL copy required by each chain-building job is often the dominant cost". Example from the docs: 500 chain sets with `--batchCount 10 --batchCores 50 --batchParallelHal2chains 50`.
  — [Cactus doc/progressive.md, "Chains Export"](https://github.com/ComparativeGenomicsToolkit/cactus/blob/master/doc/progressive.md)
- **Duplication pitfall (from the Cactus docs).** "`halLiftover` only follows paralogies that coalesce at or below the most recent common ancestor (MRCA) of the query and target, so it misses homology between gene copies that are separate in the MRCA and only merge further up the tree." `--coalescenceLimit <ancestor>` raises this limit (the root is always valid) but cannot be combined with `--useHalSynteny`. — [Cactus doc/progressive.md](https://github.com/ComparativeGenomicsToolkit/cactus/blob/master/doc/progressive.md)
- **Manual route (HAL docs), same as TOGA issue #143:**
  - `hal2fasta | faToTwoBit` for both genomes.
  - `halStats --bedSequences <source>`.
  - `halLiftover --outPSL <hal> <source> <bed> <dest> /dev/stdout | pslPosTarget`. This can be split per sequence on a cluster.
  - `axtChain -psl -linearGap=loose <psl> <dest.2bit> <source.2bit>`.
  - The docs say that "Chaining outside of HAL is necessary, as the pairwise alignments extract[ed] from HAL are fragmented and lack long-range continuity". They also warn that query/target orientation differs between tools: liftOver treats the *target* as the source.
  — [HAL doc/chaining-mapping.md (branch chaining-doc)](https://github.com/ComparativeGenomicsToolkit/hal/blob/chaining-doc/doc/chaining-mapping.md)
- **Neither route runs RepeatFiller or chainCleaner.** Both are part of make_lastz_chains (LASTZ → axtChain → RepeatFiller → chainCleaner; see `projection_tools.md`, Q4). TOGA 2023 used chainCleaner with minBrokenChainScore=75,000 and -doPairs. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- **HAL-specific properties** (Cactus docs):
  - The HAL contains reconstructed ancestral genomes.
  - Cactus derives lastz and chaining parameters from guide-tree branch lengths. Too-short branches give "unexpectedly low" sensitivity; `--branchScale` compensates.
  - Fully masked ancestral contigs "never align up the tree" unless the experimental `--remask` is used.
  - `hal2maf` paralog handling is imperfect; `--onlyOrthologs` "is still a work in progress".
  - Inputs must be soft-masked, and assemblies can be flagged `*` as reference quality to serve as outgroups.
  — [Cactus doc/progressive.md](https://github.com/ComparativeGenomicsToolkit/cactus/blob/master/doc/progressive.md)
- **Sensitivity comparison (indirect only).** In the Progressive Cactus paper's transcript-mapping test, Cactus mapped 74% of 84,001 transcripts against 67% for LASTZ. Both had low multi-mapping (2–3%). That LASTZ comparison was not run with the Hiller-lab K/L/Y/H recipe, RepeatFiller or chainCleaner, so it says nothing about make_lastz_chains vs Cactus for TOGA. — [Armstrong et al. 2020, Nature](https://www.nature.com/articles/s41586-020-2871-y); [bioRxiv 730531](https://www.biorxiv.org/content/10.1101/730531v3.full)
- **CAT is the established annotation consumer of HAL.** It uses transMap over halLiftover chains plus AugustusCGP/PB. Cost is about 2,880 core-h per internal node. See `projection_tools.md`, Q1/Q4. — [Fiddes et al. 2018](https://pmc.ncbi.nlm.nih.gov/articles/PMC6028123/)

### Inferences
- With R references and N queries, the compute unit is R × N pairwise chain runs (for example 4 × 100 = 400). This scales linearly, and each pair is independent and can be resumed. A Cactus run for 100+ squamates would serve constraint or phyloP work but adds a HAL→chain conversion step that the Hiller lab has not validated for TOGA features. The TOGA classifier's features (synteny, intron/flank coverage) were trained on LASTZ chains, and chains derived from HAL may have different coverage statistics. This is untested inference.
- **One HAL can serve all references, mechanically.** A single `cactus-hal2chains --queryGenomes <ref1,ref2,…> --targetGenomes <all>` run produces every reference×query chain set, so there is no need to realign per reference. Whether the chains are good enough for TOGA's classifier is untested.
- **Risks specific to HAL-derived chains for TOGA** (inference from how the classifier works and from the Cactus docs):
  1. **Paralog context is thinner.** TOGA classifies a locus by comparing the orthologous chain against competing paralogous chains (synteny, flank and intron coverage features). halLiftover follows only paralogies coalescing at or below the MRCA, so many old-paralog chains that LASTZ would report are absent. This could inflate apparent 1:1 calls and make processed-pseudogene and retrocopy detection weaker. `--coalescenceLimit <root>` is the documented mitigation.
  2. **Collapsed duplications.** Cactus resolves duplications in a tree context. A duplication collapsed in an ancestor may not appear as two loci in pairwise extraction, which affects the many:many and 1:many classes and gene-family counts.
  3. **No RepeatFiller or chainCleaner.** These two steps exist to raise exon-level sensitivity and remove chain-breaking artefacts. Running them on HAL-derived chains is possible in principle: both take chains plus 2bit files. That use is not documented.
  4. **Reference quality ties to Cactus guide-tree parameters.** Sensitivity is set by branch lengths. Long squamate branches (snake vs lizard) may need `--branchScale`. Low-quality or outgroup assemblies affect ancestral reconstruction, which then affects the alignment of every descendant.
  5. **Orientation.** TOGA expects the reference as the chain *target* (Hiller pipeline convention). The HAL docs warn that conventions differ, so check on one pair that TOGA2 finds expected orthologs before running everything.
- **Recommended de-risking for the collaboration** (inference):
  - On 3–5 representative pairs at different distances (within family, lacertid→iguanian, lizard→snake), run TOGA2 on both make_lastz_chains chains and `cactus-hal2chains` chains, with and without `--coalescenceLimit`.
  - Compare FI+I counts, 1:1 counts, paralogous-projection and PP counts, loss calls on a set of known-conserved genes (false-loss rate), and compleasm of the projected proteomes.
  - Adopt HAL chains project-wide only if they match LASTZ chains closely. Otherwise use the HAL for constraint and phylogenomics, and use make_lastz_chains (R×N runs, GPU-accelerated if available) for TOGA2.
- Masking: use soft-masking with a species-specific RepeatModeler library. Squamate repeat landscapes (CR1, L2, BovB, many unclassified repeats) make generic libraries inadequate (see `squamate_specifics.md`). Add WindowMasker or SRF for satellite-rich genomes, following the TOGA2 approach for tandem-rich fish.

### Gaps
- No Hiller-lab or external benchmark of TOGA on HAL-derived vs LASTZ chains was found: not in TOGA 2023, the TOGA2 preprint, the TOGA2 wiki or code, or web searches. The relative sensitivity and ortholog counts are unknown.
- Whether the Hiller lab has an internal HAL→chain recipe (the wiki section is a placeholder) is unknown. This is worth asking them directly.
- The TOGA issue threads #123 (lastz parameters and low BUSCO) and #143 (HAL) could not be read in full because GitHub API access was blocked in this session.

---

## 4. Gene-loss best practices (Hiller-lab standards)

### Takeaway
Hiller-lab papers do not accept a TOGA "L" call on its own. The standard stack has eight layers:
1. Automatic filters: CESAR realignment, gap exclusion, paralog and processed-pseudogene exclusion, all isoforms considered, mutations required in the middle 80% of the CDS.
2. Lineage logic: shared inactivating mutations or shared deletion breakpoints across descendant species, interpreted with Dollo parsimony.
3. An intact ortholog in the closest outgroup(s).
4. Raw-read support for each mutation.
5. Additional independent assemblies of the clade.
6. Synteny and no intact paralog elsewhere.
7. Relaxed selection on the remnant (RELAX).
8. RNA-seq showing no or aberrant expression.

Large gene families (olfactory receptors, keratin-associated proteins) are excluded from loss screens.

### Cited Findings
- **Automatic filters** (the loss pipeline before TOGA): exclude deletions overlapping assembly gaps; realign all coding exons with CESAR to catch splice-site shifts and spurious frameshifts; exclude alignments to paralogs or processed pseudogenes; report the APPRIS isoform with the fewest mutations. — [Huelsmann et al. 2019](https://publications.mpi-cbg.de/Huelsmann_2019_7513.pdf)
- **TOGA 2023 loss rule:** "lost" only if all transcripts at all orthologous loci are lost; <60% intact reading frame; mutations in ≥2 coding exons (20% of exons for genes with >10 exons); mutations in the first and last 10% of the CDS ignored. Specificity on 11,161 conserved genes was 99.80–99.89% (12–22 false losses per species). — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- **TOGA2 code equivalents** (v2.0.12):
  - Projections with <60% present, intact codons cannot be "intact" automatically (`STRICT_FACTION_INTACT_THRESHOLD = 0.6`, `cesar_wrapper_constants.py:289`).
  - Automatic L if <35% of non-missing codons are intact (`INTACT_CODON_LOSS_THRESHOLD = 0.35`, l.292) or <20% of codons are non-deleted (`NON_DEL_LOSS_THRESHOLD = 0.2`, l.297).
  - UL if the intact non-missing fraction is <0.49 even without mutations (`MIN_INTACT_UL_FRACTION`, l.300).
  - Affected-exon threshold for L vs UL: 1 for single-exon genes, 2 for ≤10 exons, exon_num/5 above that (`cesar_wrapper_executables.py:3076–3089`).
  - The middle-80% logic is at `processed_segment.py:2154–2196`.
  - New in TOGA2: masked N- or C-terminal mutations and compensating frameshifts can tip a projection with one middle-80% mutation from UL to L. — [wiki, Loss-status-classification.md l.116–119](https://github.com/hillerlab/TOGA2/wiki/Loss-status-classification)
- **Cetacean screen** (Huelsmann 2019; 62 placentals):
  - Start from genes present in ≥50% of mammals (18,363). Keep 2,472 not intact in any of four cetaceans. Drop genes inactivated in >5% (3/55) of terrestrial mammals, leaving 350.
  - Drop 114 keratin-associated and olfactory receptor genes because "genome alignments have lower accuracy in aligning members of these large gene families", leaving 236.
  - Keep only genes with stop, frameshift or splice mutations shared between odontocetes and mysticetes, or deletions with shared breakpoints, leaving 110.
  - Exclude genes inactivated in hippo, leaving 85.
  - Confirm shared mutations in three extra cetacean assemblies (Yangtze dolphin, beluga, bowhead) not used in the screen. Confirm no intact copy elsewhere via chains.
  - For 11 focal genes: 248/251 (98.8%) of mutations were confirmed by raw reads (100-bp windows BLASTed against SRA). Pygmy hippo reads were mapped to confirm intact outgroup exons, and SRA BLAST recovered exons hidden in assembly gaps. RELAX/relaxed selection was significant for all but one gene. RNA-seq showed no expression or no full-length spliced transcripts.
  - Caveat stated by the authors: requiring shared breakpoints misses real stem losses whose breakpoints later decayed.
  — [Huelsmann et al. 2019](https://publications.mpi-cbg.de/Huelsmann_2019_7513.pdf)
- **Dollo parsimony** is used to place a loss on one shared branch vs several independent ones. The Sharma & Hiller criterion is <60% intact and ≥20% of exons with mutations. — [Sharma & Hiller, PMC7671337](https://pmc.ncbi.nlm.nih.gov/articles/PMC7671337); [Hecker 2019 PDF](https://publications.mpi-cbg.de/Hecker_2019_7300.pdf)
- **Bat1K:**
  - Loss screen: <80% ORF intact in all six bats, excluding genes lost in >20% of non-bat Laurasiatherians.
  - Losses were validated by the same mutation appearing in independently sequenced and assembled sister-species genomes (LRRC70, IL36G; 9 extra genomes).
  — [Jebb et al. 2020](https://pmc.ncbi.nlm.nih.gov/articles/PMC8075899/)
- **Vampire bat filters:**
  - The initial screen allowed up to three non-vampire bats to be M, PM or UL, giving 52 candidates.
  - Illumina reads were mapped with BWA-MEM; duplicates were removed (Picard); support and zygosity were checked per mutation.
  - Genes with homozygous mutations in any other bat were dropped. At least one middle-80% mutation was required on both haplotypes, plus at least one shared homozygous mutation in the independent Illumina assembly.
  - Synteny and absence of a duplicate were checked in the UCSC browser. ORs were excluded. RELAX showed relaxation in 9/10 genes (7 significant). RNA-seq from 11 tissues was checked (STAR/IGV).
  - Result: 13 vampire-specific losses (10 novel).
  — [Blumer et al. 2022](https://pmc.ncbi.nlm.nih.gov/articles/PMC8956264/)
- **Hummingbirds:**
  - A new chromosome-level assembly of the long-tailed hermit was screened against 45 other birds. FBP2 was lost in all hummingbirds.
  - The loss was dated to about 48–30 Mya (coinciding with hovering flight) and tested functionally with knockdown in an avian muscle cell line.
  — [Osipova et al. 2023, Science (MPI-CBG summary)](https://mpi-cbg.de/news-outreach/news-media/article/extraordinary-flight-artists); [phys.org](https://phys.org/news/2023-01-hummingbirds-flight-evolved-lost-gene.html)
- **Perciformes (external):**
  - L = multiple inactivating mutations in the middle 80%.
  - Genes absent from the references were searched with GeMoMa (zebrafish proteins) plus Exonerate; unrecovered genes were excluded.
  - Synteny was checked; genes in fragmented loci or without a syntenic region were set to UL.
  - Two-reference consensus kept the more intact status.
  — [PMC12154703](https://pmc.ncbi.nlm.nih.gov/articles/PMC12154703/)
- **Squamate-specific validation precedent** (Salve, Vijay et al. 2026): synteny, read-level searches (HybPiper), transcriptomes and GC checks. See `squamate_specifics.md`.
- **TOGA2 does not rescue loss with a retrogene.** An FI or I processed pseudogene does not override an L ortholog, "because most processed pseudogenes and retrogenes are not transcribed". — [wiki, Loss-status-classification.md l.192](https://github.com/hillerlab/TOGA2/wiki/Loss-status-classification)

### Inferences
- A defensible squamate loss pipeline would include:
  - Run TOGA2 from at least two squamate references and require L or M concordance.
  - Require that no non-target squamate assembly passes a "≤k species not intact" filter, as in Huelsmann and Blumer.
  - Require shared inactivating mutations across two or more independently assembled descendants.
  - Validate the focal mutations with raw reads.
  - Check synteny and paralog absence.
  - Run RELAX on the remnant.
  - Exclude ORs, V2Rs, venom families and other tandem arrays from automated loss calls.
- With 100+ genomes, shared-mutation and outgroup logic becomes strong. Dense sampling around the focal branch is worth more than one perfect assembly.

### Gaps
- Sharma et al. 2018 (Nat Commun) full methods could not be fetched (the Springer redirect required authentication). Its pipeline steps are inferred from the Huelsmann 2019 methods, which cite it.
- No published Hiller-lab false-loss rate for TOGA2 at squamate-like distances.

---

## 5. Downstream uses: orthologs for phylogenomics, selection scans, codon alignments

### Takeaway
The standard downstream recipe is:
- Filter TOGA to 1:1 orthologs, usually intact, and one transcript per gene.
- Take TOGA's frameshift-masked codon sequences, then align with MACSE v2 (TOGA2 has a built-in `sequence-alignment` mode).
- Trim.
- Run HyPhy (aBSREL, RELAX, BUSTED) and/or PAML.
- Apply FDR across genes and inspect hits manually, because alignment ambiguities produce false positives.

### Cited Findings
- **Codon alignments:** TOGA generates protein and codon alignments with MACSE v2, masks inactivating mutations, and can align exon by exon. Stated uses are phylogenomics and "screens for selection patterns and gene losses". — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- **Benchmark ortholog filter in TOGA 2023:** longest-CDS transcript of genes classified "intact 1:1 ortholog", on a single scaffold, with all exons annotated. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- **Bat1K phylogenomics:**
  - Human transcripts projected to 41 more mammals gave 12,931 genes classified as 1:1 by TOGA.
  - Non-homologous segments were trimmed. ModelFinder and IQ-TREE were used; Robinson–Foulds distances flagged homology errors; a 488-gene subset of complete taxa served for model-fit analyses.
- **Bat1K selection:**
  - aBSREL (HyPhy) plus codeml branch-site, with BH FDR <0.05 across 12,931 tests.
  - Ambiguities were removed manually. In TJP2, manual realignment made a hit non-significant (raw P=0.009).
  - Results: 9 genome-wide hits, plus 10 from a 2,453-gene candidate screen that required both aBSREL and codeml.
  — [Jebb et al. 2020](https://pmc.ncbi.nlm.nih.gov/articles/PMC8075899/)
- **Relaxed selection on lost genes:** RELAX was used in cetaceans and vampire bats to support loss (see Q4). — [Huelsmann 2019](https://publications.mpi-cbg.de/Huelsmann_2019_7513.pdf); [Blumer 2022](https://pmc.ncbi.nlm.nih.gov/articles/PMC8956264/)
- **TOGA2 controls for ortholog sets** (v2.0.12):
  - `--orthologs_only` ("only orthologous projections are considered").
  - `--one2ones_only` ("only transcript with a single orthologous projection are considered").
  - `--annotate_paralogs` (`toga2.py:496–518`). Paralogous projections carry a `#paralog` suffix, and retrogene candidates a `#retro` suffix. — [wiki, Loss-status-classification.md l.125–129](https://github.com/hillerlab/TOGA2/wiki/Loss-status-classification)
  - The protein-per-gene selection for multi-species alignment (frameshifts masked as X; ≥50 aa) is described in `toga2_fulltext.md`, section 3.
- **Freedman & Sackton 2025** filtered TOGA output to transcripts with an orthology class in `orthology_classification.tsv`. Their recommendations on combining TOGA with other methods are in `projection_tools.md`, Q2/Q3:
  - Use TOGA when a well-annotated, modestly divergent reference exists, and check proteome completeness.
  - Use Liftoff or StringTie for UTRs and noncoding genes.
  - Prefer a base annotation plus non-overlapping additions over a union of methods.
  — [Freedman & Sackton 2025, Genome Research (PMC12047660)](https://pmc.ncbi.nlm.nih.gov/articles/PMC12047660/)
- **Combining evidence:** Bat1K combined TOGA projections with de novo, homology and RNA-seq/Iso-Seq evidence in EVidenceModeler, adding TOGA transcripts back when they gave novel splice sites. The weights are in `projection_tools.md`, Q3. — [Jebb 2020](https://pmc.ncbi.nlm.nih.gov/articles/PMC8075899/)
- A 2026 preprint (HyPhy 3) adds joint codon alignment and error-controlled selection inference. It is not TOGA-specific and not peer reviewed. — [bioRxiv 10.64898/2026.11.06.764988](https://www.biorxiv.org/content/10.64898/2026.11.06.764988v1.full.pdf)

### Inferences
- With 100+ squamates and multiple references, build ortholog groups from one reference's 1:1 calls, or from TOGA2 integrated genes plus a per-reference 1:1 check. Keep FI or I, single-locus genes. Allow PI or M for phylogenomics with occupancy thresholds, but not for dN/dS on the affected branches.
- Expect fewer 1:1 orthologs as distance grows. TOGA2 reported more paralog assignments in distant fish (see `toga2_fulltext.md`, section 1), so snake vs lizard distances will shrink 1:1 sets.
- Gene-family expansion analyses should not rely on TOGA alone. TOGA projects reference genes, so query-specific copies appear only as 1:many or many:many projections. Venom and chemoreceptor families need de novo or curated annotation.

### Gaps
- No Zoonomia-wide selection scan built on TOGA codon alignments was found in this session. Zoonomia's flagship constraint papers used the Cactus alignment.
- No published forward-genomics application with TOGA outputs was confirmed in this session.

---

## 6. Non-mammal, non-bird clades: parameters and retraining at long divergence

### Takeaway
No published retraining of the TOGA classifier for another clade was found. All external uses (fish 2025, Freedman & Sackton insects and plants) ran the human–rat or human–mouse-trained models with default make_lastz_chains. TOGA2 keeps the original classifier and offers an optional "long-distance" XGBoost model (off by default, described as relevant at ≥1 substitution per site) plus a `train_model.py` script and its training data, so custom retraining is technically possible.

### Cited Findings
- **TOGA1 non-mammal tests:** turtles, perch-pike, sea urchin, hawkmoth and *Arabidopsis* references gave "encouraging results" that may improve "by retraining the machine learning classifier, defining new features, and adjusting genome alignment parameters and CESAR's splice site profiles". See `toga2.md`, section 5. — [bioRxiv v2](https://www.biorxiv.org/content/biorxiv/early/2023/04/18/2022.09.08.507143.full.pdf)
- **TOGA2 code, long-distance model:**
  - `--use_long_distance_model / -use_ld` defaults to False, with help text "applies extra classifier for distantly related species; relevant at molecular distances >=1sps" (`toga2.py:477–484`; `defaults.py:50–51`).
  - The LD model uses 8 features: gl_exo, flank_cov, exon_perc, synt_log, loc_exo, intr_perc, score, single_exon (`src/python/classify_chains.py:44–53`; option at l.96–105).
- **TOGA2 code, training:**
  - `src/python/train_model.py` trains me, se and ld models from `models/train.tsv` (40,440 rows) and `models/train_long_distance.tsv` (29,374 rows).
  - XGBoost settings: 50 trees, max_depth 3 (ld: 4), learning rate 0.1, 5-fold (`train_model.py:20–65`).
  - `models/readme.md` describes the default training set as "human vs rat". The source species pair for the long-distance set is not documented in the repository or wiki files read.
- **GitHub issue #149** "Questions about custom training of XGBoost models" (closed 2024-03-01) exists for TOGA1. Its content could not be read (GitHub API blocked in this session; only the title was seen). — [hillerlab/TOGA issues](https://github.com/hillerlab/TOGA/issues?q=retrain+OR+classifier+OR+insect+OR+plant)
- **CESAR profiles:** the TOGA2 default `cesar_profile_dir` is `HUMAN_PROFILES`, and the canonical U2 donor/acceptor overrides are None by default (`defaults.py`, entries after l.66). SpliceAI (human-trained) generalization across vertebrates is covered in `toga2_fulltext.md`.
- **Fish:** TOGA2 used the same chain recipe for fish about 115 My apart and saw more paralog calls. The Perciformes 2025 study (TOGA v1.1.0-blue, make_lastz_chains v1.0.0) reported no parameter changes or retraining. It recovered ≥90% of reference genes in all but one species (87–89%). — [PMC12154703](https://pmc.ncbi.nlm.nih.gov/articles/PMC12154703/)
- **Insects and plants (Freedman & Sackton 2025):** TOGA was a top performer in mammals and birds but lost to Liftoff and BRAKER3 in some monocots, with a decline with divergence attributed partly to difficult plant WGA. See `projection_tools.md`, Q2. — [PMC12047660](https://pmc.ncbi.nlm.nih.gov/articles/PMC12047660/)
- **Amphibians:** no TOGA or TOGA2 application found (consistent with `toga2.md`, section 5).

### Inferences
- For squamates, first try defaults with close squamate references. Use `-use_ld` only for pairs at ≥1 substitution per neutral site (snake vs lizard pairs likely qualify). Validate by comparing ortholog and paralog calls against an independent orthology method (for example OrthoFinder on a few well-annotated squamates) before adopting it project-wide.
- Retraining is feasible: the TSV format is documented and the trainer is shipped. It would need a curated squamate 1:1 vs paralog truth set. Nobody has published this, so it is a possible collaboration contribution.

### Gaps
- What species pair the TOGA2 long-distance training set came from, and how it was benchmarked: not found in the code, wiki or preprint text read.
- No published retraining for fish, insects, plants or reptiles.
- B10K: no B10K paper using TOGA was found. B10K (Feng et al. 2020) used its own homology-based annotation. TOGA's 501-bird resource and TOGA2's 676-bird resource are Hiller-lab products, not B10K consortium analyses. This could not be checked further in the call budget.
