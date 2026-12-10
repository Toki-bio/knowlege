# Designing a TOGA2 projection path (references, chaining, assignment, integration, validation) for 100+ squamate genomes

Scope: design only (which references, how many, whether to chain projections, how to assign queries to references, how to merge, how to validate). The per-genome audit of squamate RefSeq annotations is covered by another researcher. Date: 2026-12-10. TOGA2 code facts refer to v2.0.12 (`942b45c`) as digested in the local `toga2` skill. Local sources are cited by path; they summarise the code and the preprint and were read in this session. Divergence times come from live TimeTree API queries made on 2026-12-10 (`https://timetree.org/api/pairwise/<taxid>/<taxid>`, column `precomputed_age`).

---

## Q1. What TOGA1/TOGA2 say about reference spacing, multiple references, query–reference distance and annotation-quality ceilings, and how the turtle and fish references were chosen

### Takeaway
The Hiller lab picks references for annotation quality first and taxonomic representativeness second. It runs every query in a clade against all 2–5 references for that clade and merges them with `integrate`. TOGA1 is validated to about 0.55–0.6 substitutions per neutral site (sps), and ortholog yield falls with neutral distance more than with time. The reference annotation sets the ceiling on completeness. One reference per major lineage was the rule for turtles (one per suborder) and fish (four, plus a fifth for a deep, fast lineage). Where a deep lineage had no reference (gobies), RefSeq beat TOGA2.

### Cited findings
- **Distance range.** In TOGA1, human vs other placentals and chicken vs other birds are "≤0.55 substitutions per neutral site", and the method's range is "~0.6 substitutions per neutral site". Human vs marsupials/monotremes is ~0.8 and ~1 sps, and "human is not a powerful reference" there; the authors recommend a marsupial or monotreme reference instead. — [Kirilenko et al. 2023, Science (PMC)](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- **Distance matters more than time.** Ortholog counts are "negatively correlated with the evolutionary distance (substitutions per neutral site)" and with divergence time, and evolutionary distance "has a stronger influence than divergence time": Perissodactyla get more orthologs than many rodents that split from human more recently. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- **Yield at long distance.** With a human reference, the median was 19,192 orthologs in Hominoidea and 18,049 in the other 482 mammal assemblies. Marsupials and monotremes still gave 13,397 and 10,238 on average, "primarily because gene order is conserved". — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- **The reference sets the ceiling.** "The reference annotation's BUSCO completeness provides an upper bound for the completeness of TOGA's query annotation." Homology-based methods "cannot annotate orthologs of genes that are not present in the reference". Combining human- and mouse-based annotations raised BUSCO for almost all species to >98%. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- **Single vs combined references, mammals.** Using human, mouse, cow or elephant alone, TOGA2 beat RefSeq completeness in 63 (90%), 5 (7%), 51 (73%) and 9 (13%) of 70 mammals. All four combined beat RefSeq in 70/70. — TOGA2 preprint l.449–455 (local text `/tmp/claude-0/s/984066307190/scratchpad/toga2txt/toga2.txt`; [bioRxiv 10.64898/2026.06.30.735536](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf))
- **Birds.** With chicken, Hawaiian crow or kittiwake alone, TOGA2 beat RefSeq in 26, 31 and 22 of 56 birds. Zebra finch and emu alone never did, "likely reflecting the lower completeness of their input annotations". All five combined beat RefSeq in 56/56. — preprint l.464–472
- **Turtles.** The European pond turtle and Murray River turtle were chosen "as representatives of the two major turtle suborders (Cryptodira and Pleurodira)". The combined annotation beat RefSeq in all 8 RefSeq turtles, adding up to 31 completely detected genes. — preprint l.474–479
- **Percomorph fish.** These span ~115 My and include "several rapidly evolving lineages". The references were halibut, rainbowfish, killifish and stickleback, plus mandarinfish "for the highly divergent Syngnathiformes". Multi-reference TOGA2 beat RefSeq in 52/58. The six exceptions were mudskipper (−56 genes; "we did not include a reference from this speciose and early-diverging percomorph lineage"), saury, and four Syngnathiformes, where the mandarinfish input annotation was less complete (97.74% vs 98.63–99.72% for the other references). The authors conclude that "adding reference species from currently uncovered, deeply diverging percomorph lineages will further improve" completeness. — preprint l.481–498
- **Distant references can stop helping.** "TOGA2 can be run with multiple reference species, which generally achieves higher completeness, except for very divergent query species." — preprint Discussion l.721–723
- **Annotation quality is the key determinant.** "The quality of the reference annotation is a key determinant of TOGA2's performance … maximizing annotation quality within a lineage would benefit strongly from investing in generating highly accurate annotations for the reference species." — preprint l.730–736
- **Reference annotations are curated, not TOGA-derived.** All 16 reference annotations are NCBI RefSeq, supplemented with GENCODE (human, mouse), Ensembl 113 (cow, chicken), MANE (human) and APPRIS (mouse, cow, chicken). They were then pruned by "evolutionarily informed transcript selection": TOGA2 v2.0.1 run against 101 mammals, 85 birds and 32 turtles. Transcripts missing in compleasm, or matching curated RefSeq in other references, were added back. For the two turtles, "we added transcripts that match RefSeq transcripts from eight RefSeq annotated turtles and the respective other reference". This selection was skipped for 4 of 5 fish references "because TOGA2 annotated more genes as paralogs in the distantly related percomorph fish". — preprint l.1548–1629
- **UTRs matter for orthology calls.** "Transcripts lacking annotated UTRs in the reference can interfere with orthology inference, as alignments between reference and query that overlap UTRs will be misclassified as intergenic sequence", so transcripts with UTRs were preferred. — preprint l.1621–1624
- **Scale and assignment.** TOGA2 was applied "a total of 9,376 times across" 1,069 mammal, 867 bird, 68 turtle and 158 percomorph assemblies, "using the above-described taxonomically representative reference species". "For each query species, annotations generated from multiple references were also merged using TOGA2 integration mode." — preprint l.642–650
- **Published reference sets.** The Senckenberg integration README lists the references per clade: mammals = human, mouse, cow, elephant; birds = chicken, crow, kittiwake, zebra finch, emu; turtles = two; percomorphs = halibut, stickleback, rainbowfish, killifish, plus mandarinfish for Syngnathiformes. It does not describe query-to-reference assignment rules. — [Senckenberg TOGA2 integration README](https://genome.senckenberg.de/download/TOGA2/TOGA2integration/README.txt)
- **Chain completeness.** In December 2025 the lab found that "a few whole genome alignments have been missing certain local alignments", which "can … increase the number of missing genes". They recomputed chains and re-ran TOGA2 for ~65 bird queries across all 5 references. — [Senckenberg README.updateBirds.Dec2025](https://genome.senckenberg.de/download/TOGA2/README.updateBirds.Dec2025.txt)
- **Time spans of the existing panels.** Chicken–zebra finch is 96.4 My and chicken–emu 107.6 My; for comparison, human–mouse is 83.5 My, human–kangaroo 159.2 My and human–platypus 181.2 My (TimeTree API, 2026-12-10).

### Inferences
- 1,069×4 + 867×5 + 68×2 + 158×4 = 9,379, which is almost exactly the reported 9,376 runs. So the Hiller lab ran **every query in a clade against every reference of that clade**, not against the nearest reference only (arithmetic inference; the per-run tables S14–S17 were not checked).
- The rule that can be read from their practice: one reference per deep, speciose lineage, chosen for the most complete annotation in that lineage. Add an extra reference where a lineage is fast-evolving (Syngnathiformes); expect losses where a deep lineage has no reference (gobies). The within-clade spans they accepted were ≤~110 My in birds and ~115 My in fish. Applied to squamates (Q3), this means at least one reference per major clade, and a second one inside clades whose crown is >~110 My old or fast-evolving.
- A reference with a weak annotation (zebra finch, emu) wastes its phylogenetic proximity. Reference quality should outrank closeness when the two conflict, as long as the query stays inside the ~0.6–0.8 sps band.

### Gaps
- The preprint gives no explicit numerical rule for reference spacing, and no table of query-to-reference neutral distances for birds, turtles or fish.
- Supplementary Tables 3 and 14–17 (per-reference completeness, per-run statistics) were not read.

---

## Q2. Chained (hierarchical) projection vs RefSeq Gnomon references; isoform table and gene naming; ID harmonisation

### Takeaway
No Hiller-lab or published precedent was found for building a clade's reference annotation by TOGA-projecting from human or chicken and then projecting within the clade. All 16 TOGA2 references are curated RefSeq/GENCODE/Ensembl annotations. The user's *Sicista* run is a chained design. Its first leg, human→*S. betulina* (~84–90 My, ≤0.55 sps), was well inside TOGA's validated range. The equivalent squamate first leg, human→squamate (319 My) or chicken→squamate (281 My), is far outside any distance TOGA has been tested at. So chaining through human or chicken would cap each squamate reference at a TOGA yield below the monotreme case (~10k orthologs). It would also strip lineage-specific genes and UTRs. Use human only as a **naming layer**: NCBI's human-anchored orthologs, or a TOGA2 human→reference run made once per reference. Do not use it as the source of gene models.

### Cited findings
- **The Sicista chain.** The *Sicista* reference annotation was "intact betulina projections from Hiller's TOGA2 vs hg38 (`sbe_ref_annotation.bed`)". The gene-level result for betulina→trizona was FI 13,002, I 1,422, PI 975, UL 369, L 112, M 574, N 1,247. Of these, N = 1,247 came from 3,065 OUT_OF_FRAME and 202 ILLEGAL_NAME transcripts: projections with frameshifts or `#`-suffixed names failed the reference filters. The lesson recorded: "Filter to FI/I and run `prepare-input` first." — `/home/user/toki-bio/gene_ortho_flanks/README.md:13-19`; `/home/user/knowlege/.claude/skills/toga2/references/field-notes-sicista.md` (lesson 5)
- **Distances of the legs.** Human–mouse is 83.5 My, human–*Anolis* 318.8 My, chicken–*Anolis* 280.7 My and turtle (*Chrysemys*)–*Anolis* 280.7 My (TimeTree API, 2026-12-10). TOGA1: human vs placentals ≤0.55 sps, monotremes ~1 sps with 10,238 orthologs on average. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)
- **Lineage-specific genes are lost by construction.** Homology-based TOGA2 annotations "cannot identify lineage-specific exons or genes. Therefore, homology-based annotation and available transcriptomic data are ideally combined". — TOGA2 preprint l.742–746
- **Projection errors are known in other pipelines.** CAT (Cactus + transMap) notes that projections carry "frame-shifting indels, missing or incomplete exons, and invalid splice sites", and that the TM/TMR modes built on transMap "can neither identify novel genes nor existing genes of the reference annotation for which the mapping entirely failed". — [Fiddes et al. 2018, CAT](https://genome.cshlp.org/content/28/7/1029.full)
- **RefSeq LOC genes and naming.** TOGA2 resolved on average 3,496 RefSeq LOC genes per placental mammal into informative symbols. For pig-tailed macaque it resolved 18,252 of 19,802 LOC genes (92%); in rat, 876 of 2,176 (40.3%). — preprint l.582–591
- **Integrate takes names from the references.** "Integrated query genes are named by concatenating the reference gene names that contribute projections … users may assign higher priority to human-derived annotations." A reference priority order also breaks ties between identical CDS. "The integration procedure does not infer orthology relationships or gene losses." — preprint l.1348–1351, 1383–1388
- **prepare-input from a RefSeq GFF3.** The gene name comes from `gene_id`, `gene_name`, `gene`, `Name`, then `ID`; for NCBI this is the `gene=` symbol, so uncharacterised genes become `LOC...`. Soft filters drop isoforms below 0.8 of the longest CDS, internal exons <3 bp and introns <30 bp. Fusions and fissions are split or marked. — `/home/user/knowlege/.claude/skills/toga2/references/scale-squamates.md` §1
- **Without an isoform file, two things break.** With no isoform file there are no GENE rows in `loss_summary.tsv` (SKILL.md fact 7). The classifier feature `synt` counts "reference genes (isoform file given) or transcripts" intersected by the chain (`feature_extraction.rs:577-596`). — `/home/user/knowlege/.claude/skills/toga2/references/orthology-classifier.md`
- **NCBI Orthologs.** Human (GRCh38) is the primary vertebrate anchor. Pairs are scored by DIAMOND protein similarity plus exon/flank nucleotide similarity plus microsynteny within a 20-locus window, with a strict one-to-one policy. Reptiles get human orthologs for about 69.9% (±5.3%) of protein-coding genes, vs 79.4% for mammals and birds. All pairs can be downloaded from `ftp.ncbi.nlm.nih.gov/gene/DATA/gene_orthologs.gz`. — [NCBI Orthologs paper (PMC12756343)](https://pmc.ncbi.nlm.nih.gov/articles/PMC12756343/)
- **Cross-reference consistency in the Hiller pipeline.** Transcripts were added back when they matched curated RefSeq in the other references, e.g. turtle transcripts matching "the respective other reference". — preprint l.1613–1619
- **Running each reference as a query against the others.** A Perciformes TOGA study ran each reference as a query against the others to catch genes "lost" only because a reference annotation was broken, and kept the more intact status. — summarised in `/home/user/knowlege/reports/TOGA2 squamates Hiller lab collaboration.md` from [PLOS Genetics 2025 (PMC12154703)](https://pmc.ncbi.nlm.nih.gov/articles/PMC12154703/)

### Inferences
**Chaining via human or chicken (stepping stone), pros:**
- Every gene would carry a human ID, so cross-reference IDs are consistent.
- Gnomon isoform bloat and LOC names would be avoided.
- Gene models would be in TOGA2's own frame conventions.

**Chaining, cons:**
1. **Ceiling.** The first leg (≥280 My) is deeper than human→monotreme. The reference annotation could hold no more than the ~10k-ortholog yield seen at ~1 sps, and probably fewer. Each downstream query inherits that ceiling, because TOGA cannot annotate genes absent from the reference.
2. **Lineage-specific genes are lost.** Squamate-specific genes and families such as venom toxins, β-keratins and V2R/OR expansions vanish. So do genes lost in human or chicken.
3. **Errors compound.** Leg-1 exon-boundary and frameshift errors become "truth" in leg 2. *Sicista* showed that frameshifted projections become out-of-frame N entries.
4. **No UTRs unless UTR projection is run,** which the preprint says weakens orthology classification.
5. **Paralogs are mislabelled.** Lineage-specific paralogs are named after human co-orthologs.

The *Sicista* chain worked because its leg 1 was ~0.5 sps within placentals and the Hiller hg38 resource already existed. Neither holds for squamates: TOGA2 has no squamate runs.

**Within-squamate chaining** (RefSeq reference → TOGA-built "hub" annotation for an unrepresented subclade, e.g. Teiidae, Amphisbaenia, Scolecophidia or Dibamia → sister queries) is the only chained form that plausibly pays. It does so only if the hub cuts the distance substantially, e.g. from 150 My to <50 My. Restrict the hub to FI/I one2one projections and put it through `prepare-input`. Validate it by checking that hub→query results beat direct multi-reference results on the same query (leave-one-out, Q5).

**Recommended harmonisation (no chaining of gene models):**
1. Keep RefSeq gene models in each squamate reference, cleaned with `prepare-input` and the isoform table from the RefSeq gene→transcript grouping. Optionally prune isoforms with an evolutionarily-informed selection against a squamate panel.
2. Attach a human ortholog to each reference gene from NCBI `gene_orthologs.gz`. This covers ~70% of genes.
3. Optionally run TOGA2 human→reference once per reference to name the rest. That is R runs, not R×Q. These runs can also flag conserved human genes missing from a RefSeq reference, which could be added as FI-only supplementary transcripts after inspection.
4. Rewrite gene symbols in the isoform table to `HUMANSYMBOL` where a 1:1 exists, and keep `LOC`/RefSeq IDs for the rest. Integrate then concatenates consistent names, and human-named projections can be given priority.
5. For multi-species orthogroups, use `toga2orthogroups` (union-find over reference–query edges, optionally PANTHER). Add reference–reference edges from the NCBI human anchor or from reference×reference TOGA2 runs.

### Gaps
- No published case of TOGA-on-TOGA chaining outside the user's own *Sicista* run was found. A web search for it returned nothing relevant.
- No measurement exists of TOGA/TOGA2 yield for human or chicken → squamate. The ceiling estimate is an extrapolation from the monotreme numbers.
- The squamate-specific coverage of NCBI human orthologs is not reported separately; only the reptile average of 69.9% is.
- It is not known whether TOGA2's projections of RefSeq Gnomon models carry Gnomon artefacts (fused or partial models) into queries at a measurable rate. The `prepare-input` fusion/fission handling exists, but its effect on squamate references is untested.

---

## Q3. Distance limits: squamate molecular distances vs TOGA's ~0.6 sps

### Takeaway
No published squamate-wide neutral (4-fold or whole-genome) tree with pairwise sps values was found. Indirect evidence says squamate neutral rates are similar to mammals (~0.00076 vs 0.0008 subs/site/My at 4D sites). Squamate inter-clade splits (160–200 My) are as old as or older than human–marsupial (159 My, ~0.8 sps) and human–monotreme (181 My, ~1 sps). So **cross-clade squamate pairs probably sit at ~0.8–1.1+ sps**, beyond TOGA's validated range. Several within-clade crowns (Lacertoidea 154 My, Anguimorpha 124 My, Gekkota 115 My, Iguania 109 My) are also beyond the ~96–108 My bird and ~115 My fish spans the Hiller lab accepted. These estimates rest on inference, not measured sps.

### Cited findings
- **Squamate vs mammal 4D rates.** Neutral rates at 4-fold degenerate sites: "squamate reptiles have an average substitution rate (0.00076 per site per million year) that is similar to mammals (0.0008)". Snakes average 0.00074 and lizards 0.00077. The garter snake had the highest rate among squamate lineages and python the lowest among snakes. Method: BEAST relaxed clock on 7 squamates and 3 mammals. — [Perry et al. 2018, GBE (garter snake genome)](https://pmc.ncbi.nlm.nih.gov/articles/PMC6110522/)
- **Fast squamate 4D rates in a 31-genome alignment.** In a 31-sarcopterygian whole-genome alignment with 10 squamates, 4D-site analysis put anoles and snakes at "the fastest evolutionary rates" among the sauropsids included, with turtles and crocodilians slower. *Anolis* root-to-tip path lengths were ~0.69–0.73 subs/site. — [Tollis et al. 2018, GBE](https://academic.oup.com/gbe/article/10/2/489/4817506)
- **Anolis vs *Varanus* in TOGA2.** A user running TOGA2 with *Anolis* (Ensembl) as reference vs *Varanus komodoensis* had 37.15% of projections discarded at preprocessing, above the 33% sanity threshold. The maintainer said the threshold "was devised based on our experience with high quality mammalian assemblies, so you might be actually fine", and that the LD model was designed "for larger evolutionary distances (e.g., placentals vs monotremes)". — [TOGA2 issue #28](https://github.com/hillerlab/TOGA2/issues/28)
- **The long-distance model.** `--use_long_distance_model` is "relevant at molecular distances >=1sps". It is off by default and "has not been revised for TOGA2 release". — `/home/user/knowlege/.claude/skills/toga2/references/orthology-classifier.md`
- **TimeTree pairwise ages** (precomputed_age, My; API queried 2026-12-10):

| Pair | Age (My) | 95% CI | Level |
|---|---|---|---|
| *Eublepharis*–*Anolis* (Gekkota vs rest) | 200.1 | 191.6–208.7 | inter-clade |
| *Tiliqua*–*Podarcis* (Scincoidea–Lacertoidea) | 179.9 | 173.5–186.4 | inter-clade |
| *Anolis*–*Python* / *Varanus*–*Python* | 162.2 | 155.1–169.4 | inter-clade (Toxicofera) |
| *Anolis*–*Varanus* | 159.7 | 149.3–170.1 | inter-clade |
| *Podarcis*–*Salvator* (Lacertoidea crown: Lacertidae–Teiidae) | 153.8 | 147.9–159.7 | within clade |
| *Podarcis*–*Rhineura* (Lacertidae–Amphisbaenia) | 135.4 | 124.2–146.5 | within clade |
| *Varanus*–*Heloderma* (Anguimorpha) | 123.8 | 117.9–129.7 | within clade |
| *Eublepharis*–*Gekko* / *Sphaerodactylus* (Gekkota crown) | 115.4 | 94.2–136.5 | within clade |
| *Anolis*–*Pogona* (Pleurodonta–Acrodonta) | 109.3 | 84.5–134.2 | within clade |
| *Python*–*Thamnophis* (Henophidia–Caenophidia) | 76.3 | 66.4–86.3 | within Serpentes |
| *Thamnophis*–*Notechis* (Colubridae–Elapidae) | 46.0 | 31.9–60.1 | within Serpentes |
| *Podarcis*–*Zootoca* | 42.8 | 35.6–50.0 | within Lacertidae |
| reference points: human–mouse 83.5; chicken–zebra finch 96.4; chicken–emu 107.6; human–kangaroo 159.2; human–platypus 181.2 | | | |

### Inferences
- **Converting time to sps.** Take pairwise neutral distance ≈ 2 × rate × T. If squamate rates ≈ mammal rates (Perry 2018), then the TOGA anchor points (human–kangaroo 159 My ≈ 0.8 sps; human–platypus 181 My ≈ 1.0 sps) map onto squamates as:
  - Toxicofera splits (~160 My) ≈ 0.8 sps;
  - Scincoidea–Lacertoidea (~180 My) ≈ 1.0 sps;
  - Gekkota vs rest (~200 My) ≈ 1.1 sps.
  - Within Lacertoidea (154 My) ≈ 0.75 sps.
  - Anguimorpha (124 My) ≈ 0.6 sps.
  - Gekkota (115 My) and Iguania (109 My) ≈ 0.55 sps.
  - *Python*–colubroid (76 My) ≈ 0.4 sps.

  The absolute Perry rate (0.00076/My → 0.30 sps at 200 My) is lower than this scaling implies. The BEAST 4D estimate and Kirilenko's neutral-site distances are not on the same scale, so only the *relative* comparison (squamates ≈ mammals) should be used. Snakes may be faster on some branches (garter snake highest; [Tollis 2018](https://academic.oup.com/gbe/article/10/2/489/4817506)).
- **Practical limits:**
  - Cross-clade projection is at or above the marsupial/monotreme regime. Use it as a gap-filler in `integrate`, not as a primary source.
  - Lacertoidea needs a lacertid and a teiid/gymnophthalmid (and ideally an amphisbaenian) reference.
  - Anguimorpha is borderline with one reference.
  - Gekkota and Iguania are borderline-acceptable with one reference, better with two.
  - Serpentes is fine with one caenophidian plus one henophidian.
  - Scolecophidia (blind snakes, ~100+ My from Alethinophidia; not queried) and Dibamia (no RefSeq) will be far from any reference.
- **How to measure instead of guessing**, cheapest first:
  1. `phyloFit` on 4D sites from the project's own Cactus HAL (`hal2maf` → 4D extraction with RefSeq CDS → phyloFit REV). This gives a neutral tree on the same scale as UCSC/Zoonomia trees. Note: Zoonomia's 241-way neutral model is the type of tree Kirilenko used for "substitutions per neutral site"; this is inferred from TOGA1 practice, not verified here.
  2. Ancestral-repeat divergence: CR1/L2 copies shared by the pair.
  3. Branch lengths from published squamate phylogenomic matrices (Burbrink et al. 2020, 394 loci). These are constrained loci, so they underestimate neutral distance.

### Gaps
- No squamate neutral-site sps matrix was found. The values above are extrapolations.
- Burbrink et al. 2020 and Pyron-type trees were not mined for branch lengths: they are UCE/AHE loci, not neutral, and the search found no tabulated values.
- Kirilenko's exact neutral tree source (which 4D model) was not re-verified in this session.

---

## Q4. Assignment strategy and cost: every query vs every reference, or nearest k; the HAL route

### Takeaway
The Hiller-lab practice ("all references of the clade") does not transfer, because for squamates "the clade" is a 200-My radiation. Running every query against every squamate reference multiplies the dominant cost (chains) by R. The extra references sit in the ≥0.8 sps regime, where the preprint says multi-reference integration stops helping. Recommended: **nearest-k assignment, k = 2–3**. Use the clade reference(s) plus the nearest reference from the sister clade, as a gap-filler and as a check on reference bias. Chains are the cost driver, at R×Q pairs with no reuse. A project Cactus HAL can supply all pairs from one alignment if the HAL→chain route passes a pilot.

### Cited findings
- **Unit counts.** Reference prep is R (once each). SpliceAI is Q (once per query, shared across references). Chains and TOGA2 runs are R×Q. Integrate is Q. "With 3 references and 120 queries: 3 prepare-input, 120 SpliceAI, 360 chain sets, 360 runs, 120 integrates." — `/home/user/knowlege/.claude/skills/toga2/references/scale-squamates.md`
- **Chain cost.** "Context: a mammal WGA costs ~2,700 CPU-h with LASTZ." KegAlign (GPU LASTZ) does human/mouse in <6 h on one GPU node "maintaining lastZ-level sensitivity crucial for divergent genomes". make_lastz_chains offers `--aligner kegalign`. — `/home/user/knowlege/research_notes/Squamate genome annotation and TOGA2/projection_tools.md` (citing [KegAlign, PMC12621372](https://pmc.ncbi.nlm.nih.gov/articles/PMC12621372/))
- **Cactus cost.** About 120 CPU-days (2,880 core-h) per internal node of the guide tree (varies 2–4×). — same `projection_tools.md` (Cactus docs)
- **HAL extraction.** `cactus-hal2chains` writes `chain.gz` per pair for any target × query lists. Batching amortises the HAL copy. `halLiftover` "only follows paralogies that coalesce at or below the most recent common ancestor" unless `--coalescenceLimit` is raised. Neither route runs RepeatFiller or chainCleaner. TOGA2 has no HAL code, and the wiki HAL section is "To be expanded". — `/home/user/knowlege/.claude/skills/toga2/references/chains-and-hal.md`
- **TOGA2 runtime.** The preprint reports a 6.1-fold mean runtime reduction vs TOGA1. DMD runs in 1.7 min with 2.85 GB vs 2.8 h and 253 GB in TOGA1. No per-genome CPU-hour total is given. — preprint l.125–127, Fig. 1C
- **"Except for very divergent query species".** — preprint l.721–723 (see Q1)

### Cost model (inference; Q = number of queries, C = chain CPU-h per pair)
C for squamates is unknown. A crude scaling from the mammal ~2,700 CPU-h by genome-size product (1.5–2.5 Gb squamate vs ~3 Gb mammal) gives ~0.25–0.7×, i.e. **C ≈ 700–1,900 CPU-h** on CPU LASTZ. On a GPU with KegAlign it is roughly ≤6 GPU-node-hours per pair. TOGA2 per-pair CPU and SpliceAI per-query CPU are **unmeasured**, so measure them in the pilot.

| Design | References R | Chain pairs (Q=120) | Chain pairs (Q=250) | LASTZ CPU-h at C=1,200 (Q=120 / 250) |
|---|---|---|---|---|
| All-vs-all panel (Hiller style), 8 squamate refs | 8 | 960 | 2,000 | ~1.15 M / 2.4 M |
| Nearest-k, k=3 | 8 | 360 | 750 | ~0.43 M / 0.9 M |
| Nearest-k, k=2 | 8 | 240 | 500 | ~0.29 M / 0.6 M |
| + reference×reference cross runs (QC, naming, ortholog edges) | 8 | +56 | +56 | +~67 k |
| + human (and/or chicken) → each reference (naming layer) | — | +8 (+8) | +8 (+8) | +~10–20 k (human genome larger) |
| HAL route | any | 1 Cactus run (shared with the project) + R×Q extractions | same | Cactus: ~(N−1) internal nodes × ~2,880 core-h, e.g. ~0.7 M for 250 genomes; extraction cost per pair unmeasured |

Assignment rule (nearest-k):
1. Primary = the reference from the query's own major clade (if there are two, the closer one).
2. Secondary = the second in-clade reference if one exists (Lacertoidea, Serpentes, optionally Gekkota/Iguania).
3. Tertiary = the nearest reference outside the clade, by tree distance: e.g. Anguimorpha↔Iguania↔Serpentes within Toxicofera; Scincoidea↔Lacertoidea; Gekkota↔nearest available.

Set priority in the integrate JSON in that order. Queries with no reference within ~110–120 My (Dibamia, scolecophidians, amphisbaenians if no reference) get k=3 and are flagged as "low-confidence annotation".

### Inferences
- **Why not all-vs-all.** In squamates most of the extra pairs in an all-vs-all design are ≥160 My. There the preprint (very divergent queries), TOGA1 (human is "not a powerful reference" at ~0.8–1 sps) and the *Anolis*→*Varanus* discard rate (37%) all point to small gains. Those gains are mostly genes missing from the in-clade reference annotation, and the k=3 tertiary reference already covers that case. The k=3 design keeps ~37% of the all-vs-all cost (360/960).
- **Measure the marginal gain.** A pilot can test it directly: integrate k=1,2,3,8 for 3–4 RefSeq queries and plot compleasm/OMArk gains (Q5).
- **The HAL route.** If the project's Cactus HAL already exists, the marginal chain cost is extraction only. That makes all-vs-all affordable, but the HAL route itself is unvalidated for TOGA (fewer paralog chains, no chainCleaner, classifier trained on LASTZ features). Decide after the P3-type pilot (LASTZ vs HAL chains on 3–5 pairs).

### Gaps
- Real squamate C (LASTZ CPU-h per pair), TOGA2 CPU-h per pair and SpliceAI per query have not been measured.
- The HAL-extraction cost per pair is unknown.
- How Hiller assigned specific queries (e.g. which Syngnathiformes got mandarinfish) is not documented beyond the README sentence.

---

## Q5. Validation plan

### Takeaway
Validate in three layers:
1. **Leave-one-out on RefSeq-annotated squamates.** Project into a species whose RefSeq annotation is withheld, along a distance ladder, and compare with that RefSeq annotation and NCBI orthologs.
2. **Controls.** Use near-universal genes as presence controls and the 53 squamate-wide unretrieved genes as presence-negative (expected absent/lost) controls.
3. **Completeness/consistency of integrated proteomes** with compleasm (sauropsida_odb12) and OMArk, tabulated per assembly next to assembly QC.

Any chained or hub design must beat direct multi-reference projection on the same leave-one-out queries before it is used.

### Cited findings
- **How the preprint benchmarks completeness.** compleasm with clade BUSCO ODB12 sets, against RefSeq on matching GCF assemblies, single best reference vs combined. — preprint l.441–447
- **The 53-gene control set.** 53 genes, present in outgroups and human but "unretrieved in all squamates", from 261 genomes; the losses are mostly structural (segmental deletions, rearrangements). — [Salve, Sonal & Vijay, BMC Biology 2026 / bioRxiv 2025.07.03.663111](https://www.biorxiv.org/content/10.1101/2025.07.03.663111.full.pdf), as summarised in `/home/user/knowlege/reports/TOGA2 squamates Hiller lab collaboration.md`
- **TOGA specificity on conserved genes.** 99.80–99.89%, i.e. 12–22 false losses per species. — [Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/) via the collaboration report
- **Sicista: raw L/M calls are mostly artefacts.** Of 686 L+M genes: 305 IG/TR segments, 133 assembly gaps, ~185 present, 9 non-IG/TR deletion calls. — `/home/user/knowlege/.claude/skills/toga2/references/field-notes-sicista.md`
- **The discard-fraction threshold.** The 33% discarded-projection threshold is mammal-calibrated. — [TOGA2 issue #28](https://github.com/hillerlab/TOGA2/issues/28)

### Plan (inference/design)
**V1. Distance-ladder leave-one-out (direct design A).** Use pairs where both species have RefSeq annotation:
- *Podarcis*→*Zootoca* (43 My);
- *Thamnophis*→*Notechis* (46 My);
- *Python*→*Thamnophis* (76 My);
- *Anolis*→*Pogona* (109 My);
- *Eublepharis*→*Gekko*/*Sphaerodactylus* (115 My);
- *Varanus*→*Heloderma* (124 My);
- *Podarcis*→*Salvator*/*Rhineura* if annotated (135–154 My);
- *Anolis*→*Python* (162 My);
- *Podarcis*→*Tiliqua* (180 My);
- *Eublepharis*→*Anolis* (200 My).

Metrics:
- CDS-exact and exon-level sensitivity/precision vs query RefSeq;
- recall of RefSeq 1:1 orthologs (NCBI `gene_orthologs.gz` via human anchor, or direct reference–query RefSeq pairs);
- FI+I gene counts; one2one count; PG/PP and paralog fractions;
- discarded-projection fraction;
- default vs `-use_ld`.

Plot each metric against time (and against measured 4D sps if phyloFit is done). This yields the empirical "distance limit" for squamates.

**V2. Chain vs direct (designs B/C).**
- For 2–3 queries, compare: (a) direct RefSeq reference; (b) reference = TOGA2-projected annotation (human→reference FI/I, then `prepare-input`), then reference→query; (c) integrate of (a)+(b).
- Count genes gained/lost and naming agreement. Record the leg-1 yield (human→squamate FI/I count), which is the hard ceiling of design B.

**V3. Integration gain curve.** For 3–4 RefSeq queries, integrate k=1, 2, 3 and all references. Measure:
- compleasm sauropsida_odb12 complete %;
- OMArk completeness, consistency, contamination and fragment fractions;
- number of genes added per extra reference.

Choose k where the gain flattens.

**V4. Controls.**
- **Presence-negative:** the 53 squamate-wide unretrieved genes, projected from human or chicken where needed. They should be L/M or absent in every squamate. Any FI/I call is a probable paralog or retrogene mis-assignment; inspect its chain and synteny. Note the labelling: the report treats them as "positive controls for loss"; here they are negative controls for presence. Same set, same expectation.
- **Presence-positive:** BUSCO sauropsida_odb12 single-copy genes should be FI/I one2one. The fraction not FI/I per assembly is a QC metric, like Hiller's "% inactivating / % missing" assembly metric.
- **Reference self-consistency:** run each reference against the other references (R×(R−1)). Flag reference genes that are never intact in any other reference as reference-annotation errors (the Perciformes trick).

**V5. Loss-call audit on close pairs.**
- Apply gene_ortho_flanks to all L/M calls in 2 close pairs.
- Check reads and both haplotypes for survivors.
- Exclude tandem families (OR, V2R, β-keratin, venom, IG/TR) from loss claims.

**V6. Per-assembly QC table.** compleasm, OMArk, Merqury QV, contig N50, TOGA2 % FI/I of BUSCO genes and % discarded projections. Make no loss calls for assemblies failing QC.

### Gaps
- Not checked: which squamate RefSeq annotations have curated NM_ transcripts (probably none; Gnomon XM_ only), which limits "truth" to Gnomon models in V1.
- Not checked: whether OMArk has a suitable squamate/sauropsid ancestral set (OMA HOGs include *Anolis*, but this was not verified here).

---

## Candidate path designs (synthesis; inference, built on the findings above)

### Design A — direct RefSeq per-clade references, nearest-k (recommended baseline)
- **References (~8):**
  - Gekkota ×1–2 (eublepharid + gekkonid/sphaerodactylid);
  - Iguania ×1–2 (*Anolis*; optional acrodont);
  - Lacertoidea ×2 (lacertid + teiid/gymnophthalmid or amphisbaenian, if a usable annotation exists);
  - Scincoidea ×1;
  - Anguimorpha ×1 (×2 if *Varanus* and *Heloderma* both strong);
  - Serpentes ×2 (colubroid + henophidian).

  The species are chosen by the parallel annotation audit.
- **Preparation:** RefSeq GFF3 → `prepare-input` with isoform table and intronIC profiles; human-symbol renaming via NCBI orthologs; optional squamate-panel transcript selection.
- **Assignment:** k=2–3 per query as in Q4; integrate with priority = in-clade first.
- **Cost:** 240–360 chain pairs for Q=120 (~0.3–0.45 M CPU-h LASTZ, or ~1,500–2,200 GPU-node-h KegAlign).
- **Risks:** Gnomon artefacts in references; LOC naming (mitigated by renaming); clades without a good reference (Dibamia, scolecophidians, possibly amphisbaenians/teiids); default classifier at 110–150 My in-clade distances.

### Design B — stepping stone: human/chicken → best squamate per clade → queries
- **Leg 1:** human (and chicken) → each squamate reference (R or 2R runs). Keep FI/I one2one, then `prepare-input`. Leg 2 as in A.
- **Pros:** uniform human IDs; no Gnomon bloat.
- **Cons:**
  - Leg 1 is at ≥280–320 My (>1 sps), beyond any tested TOGA distance, so the reference annotation will be much smaller than RefSeq (ceiling ≤ the ~10k-ortholog monotreme regime, probably lower).
  - Lineage-specific genes, squamate-retained genes lost in human/chicken, and UTRs are dropped.
  - Errors compound.
- The *Sicista* precedent does not transfer: its leg 1 was ~84–90 My within placentals.
- **Cost:** negligible extra (≤16 runs), but the quality cost is large.
- **Verdict:** do not use as the source of gene models. Use leg 1 only as a naming/QC layer (→ Design C).

### Design C — hybrid (recommended target)
- Design A, plus human→reference TOGA2 runs (R runs) and NCBI gene_orthologs to name reference genes and flag conserved human genes missing from each RefSeq reference.
- Optionally add those as supplementary FI-only transcripts after manual/automatic checks: no overlap with an existing RefSeq gene, intact frame, supported by a second squamate reference.
- Plus reference×reference runs (R×(R−1) = 56 for R=8) for reference QC (Perciformes trick), squamate-panel transcript selection, and ortholog edges across references for `toga2orthogroups`.
- Optional within-squamate hubs (TOGA-built FI/I annotation for an unrepresented subclade) only where V2 shows a gain.
- **Cost:** A + ~64–72 pairs.
- **Risks:** extra complexity; supplementary human-derived transcripts could add false genes (keep them flagged).

### Design D — HAL-sourced chains (any of A/C, all-vs-all affordable)
- Chains from the project Cactus HAL via `cactus-hal2chains`: reference = target, `--coalescenceLimit` at the root, then format checks.
- **Pros:** one alignment feeds all pairs; probably more sensitive at long distance.
- **Cons:** untested with TOGA; thinner paralog chains (affects classifier, PG/PP); no RepeatFiller/chainCleaner; HAL ownership/governance.
- **Gate:** adopt only if, on 3–5 pairs, FI+I, one2one, PG/PP and loss rates match make_lastz_chains closely.

### Decision sequence
1. Reference audit (parallel researcher).
2. V1 ladder on ~10 RefSeq pairs, default vs `-use_ld`, with LASTZ and HAL chains on 3–5 of them.
3. V3 integration-gain curve to fix k.
4. V2 to decide whether any chaining or hub adds value.
5. Production with A/C (+D if it passes).
6. V4–V6 on outputs.
