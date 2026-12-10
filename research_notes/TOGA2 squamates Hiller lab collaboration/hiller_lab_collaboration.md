# Hiller lab (Senckenberg / LOEWE-TBG / Goethe University Frankfurt) as a collaborator for a squamate-wide TOGA2 application

Notes compiled 2026-12-10 for the Tollis lab (NAU). They add to, and do not repeat, the notes in `research_notes/Squamate genome annotation and TOGA2/` (toga2.md, toga2_fulltext.md, squamate_specifics.md, projection_tools.md). In particular, the TOGA2 reference list, the absence of squamates from the precomputed download tree, and the TOGA1 non-mammal tests are already covered in toga2.md §5.

Access notes:
- GitHub API calls (`gh api repos/hillerlab/...`) were refused in this session. Issue and discussion pages were read as rendered web pages through WebFetch. Only titles were visible in the TOGA2 issue list, so issue bodies were read only for the threads flagged below.
- The Xie et al. 2025 preprint PDF downloaded in full, and its methods were read directly. The HTML and XML versions returned 403.
- PubMed was searched for Hiller-authored reptile papers.

---

## 1. How does the Hiller lab collaborate, and has it said anything about extending TOGA2 to squamates?

### Takeaway
The Hiller lab works mostly through large consortia (Zoonomia, VGP, Bat1K, EBP) and through co-authored, question-driven papers in which it supplies the genomics tools. Its 2026 turtle paper with the IZW Berlin/UNICAMP groups is a non-mammal example of the second kind. I found **no public statement** that the lab plans to add squamates, lepidosaurs or amphibians to TOGA2, and none that it takes outside requests to add clades or references to the TOGA2 resource. The lab has answered squamate users' questions on GitHub, and Hiller has said the human–mouse model "likely" works for reptiles.

### Cited Findings
**Consortia and collaborations named by the lab**
- The lab website lists Bat1K (phase 1 reference genomes for all 21 bat families, *Nature* 09/2026), the Zoonomia Consortium, BatProtect (an ERC Synergy grant with three other PIs, started 10/2023), LOEWE-TBG funding (renewed 12/2021), a DFG grant on eel genome evolution (10/2023), and a cetacean genome infrastructure paper (*Front. Mar. Sci.* 2025). — [hillerlab.com](https://hillerlab.com/)
- The lab's research themes are bat traits, dietary adaptations, adaptive gene losses, Forward Genomics, and comparative-genomics method development. Reptiles appear on the home page only as a 2022 news item about Roscito's limbless-reptile *Cell Reports* paper. Squamates and amphibians are not mentioned. — [hillerlab.com](https://hillerlab.com/)
- The publication list includes these consortium papers:
  - VGP flagship, "Towards complete and error-free genome assemblies of all vertebrate species" (*Nature* 2021)
  - Zoonomia (*Science* 2023), and the TOGA paper, which lists the Zoonomia Consortium as an author
  - Earth BioGenome Project Phase II (*Front. Sci.* 2025)

  No entries are labelled as B10K or fish-consortium papers. — [hillerlab.com/publications](https://hillerlab.com/publications/)
- The TOGA2 preprint lists the "Vertebrate Genomes Project Consortium Phase I" as a collective author. — [PubMed 42427682 / DOI 10.64898/2026.06.30.735536](https://doi.org/10.64898/2026.06.30.735536)

**Non-mammal/non-bird co-authored work (turtles)**
- Ramos E, Hilgers L, …, Hiller M, Nery MF, Shaffer HB, Komoroske L, Mazzoni CJ (2026), "The genomic basis of independent marine transitions in turtles", *Mol Biol Evol* 43(5). The first and senior authors are at IZW Berlin and UNICAMP. Hiller and Hilgers (Senckenberg) are middle co-authors. — [DOI 10.1093/molbev/msag114](https://doi.org/10.1093/molbev/msag114) (according to PubMed)
- TOGA2 has two turtle references (pond turtle and river turtle) with 70 Testudines queries (see toga2.md §5). This shows the lab will build a non-mammal/non-bird clade into the resource. Whether the turtle collaboration led to that is not documented.

**Requests and plans**
- The lab website mentions only the TOGA2 preprint (06/2026) and the 05/2026 release of annotations for 1,031 mammal and 865 bird assemblies. It says nothing about expansion plans, clade requests, or processing outside assemblies on request. — [hillerlab.com](https://hillerlab.com/)
- The TOGA2 issue tracker (37 issues by Dec 2026; 25 titles visible on page 1) contains no issue asking to add a clade or reference. No issue title mentions reptiles, lizards, snakes or amphibians. — [hillerlab/TOGA2 issues](https://github.com/hillerlab/TOGA2/issues?q=is%3Aissue)

**Squamate-relevant GitHub threads**
- **TOGA Discussion #150 (converted from issue #149), Feb–Mar 2024.** User fuesseler (Flora Üsseler) retrained TOGA's XGBoost classifiers on a squamate pair. The model files are named "AnoCar_SalMer", that is *Anolis carolinensis* vs *Salvator merianae*, the Hiller-sequenced tegu.
  - Training set: 10,404 samples. Accuracy: single-exon 95.3 ± 0.7%, multi-exon 96.1 ± 0.4%. She judged these lower than the published values.
  - Michael Hiller replied that the standard human–mouse model "does a great job for turtles, fish, birds and therefore likely reptiles as well."
  - Bogdan Kirilenko replied that "there's a chance that the model is slightly overfitted towards mammalian species". He said the training notebook is outdated, that model paths are hard-coded in `Toga.__classify_chains`, and that augmented (artificially rearranged) training data mattered for the paper's accuracy.
  - Üsseler said she would probably keep the standard models for her final analysis. Her affiliation and any resulting publication could not be found.

  — [hillerlab/TOGA discussion #150](https://github.com/hillerlab/TOGA/discussions/150); [issue #149](https://github.com/hillerlab/TOGA/issues/149)
- **TOGA issue #160 (closed Sep 2025).** User lpnunez ran TOGA1 on natricine snakes (*Natrix natrix*, *Seminatrix pygaea*, *Nerodia clarkii*, *Regina grahamii*). The inputs came from a 61-genome Cactus HAL, apparently with a *Thamnophis* reference (inferred from file names).
  - Problems: a 2bit/chain size mismatch (user error), and CESAR "negative count" crashes for 8–12 transcripts per genome, which were worked around by dropping those transcripts.
  - Hiller and Kirilenko both answered. In Sept 2025 Hiller said the TOGA1 bug was not fixed, pointed the user to the TOGA2 beta ("much faster… far less memory"), and closed the issue.

  — [hillerlab/TOGA issue #160](https://github.com/hillerlab/TOGA/issues/160)
- **TOGA2 issue #28, "Long distance model?" (open, Apr 2026).** User lauterbur works on a target whose closest good annotation is more than 100 Myr away. The reference transcripts are Ensembl *Anolis* (ENSACAT IDs), and the user expects the target's evolutionary rates to be slower than mammals'.
  - Maintainer ReverendCasy said TOGA2 has an experimental `--use_long_distance_model`, updated in v2.0.8f and "originally designed for larger evolutionary distances (e.g., placentals vs monotremes)". He did not think it necessary here.
  - He said the 33% discarded-projection sanity threshold was calibrated on high-quality mammal assemblies, so a 37% discard rate in this clade may be acceptable, and advised inspecting results on a first run in a new clade.
  - He flagged an Anolis transcript whose last reference exon has zero length as a possible preprocessing bug.

  — [hillerlab/TOGA2 issue #28](https://github.com/hillerlab/TOGA2/issues/28)
- The ECCB 2026 poster abstract (Malovichko) and the TOGA2 abstract name mammals, birds, turtles and percomorph fishes only (see toga2.md). Neither mentions squamates.

### Inferences
- The Hiller lab answers external users, including squamate users, quickly and in technical detail, but those answers are support rather than collaboration. There is no sign that anyone outside the lab has had squamates added to the official resource.
- The pattern of consortium membership, plus co-authorship on clade-focused papers led by other groups (turtles 2026, dormouse 2024, bats), suggests the lab is most likely to join a project that (a) brings many high-quality assemblies, (b) tests TOGA2 in a new regime (long divergence, a new clade), and (c) has an attractive biological question. A squamate-wide TOGA2 resource fits all three. This is inference, not a stated policy.
- `--use_long_distance_model` (v2.0.8f+) is relevant to squamates. Squamate families diverged up to about 200 Myr ago (general knowledge, not sourced here). Benchmarking that model, or retraining the classifier on squamate pairs, is a concrete methods contribution to offer.
- Who ReverendCasy is (possibly a TOGA2 developer such as Malovichko) was not verified.

### Gaps
- No public statement on the Hiller lab's roadmap for squamates, amphibians or other new clades. A direct inquiry is the only way to learn this.
- The scratchpad files `issues_TOGA.json` and `issues_TOGA2.json` held only GitHub "access not enabled" error messages when checked. The API was blocked both in the earlier session and in this one, and this session's failed `gh api` retry rewrote both files. So no bulk issue dump was available, and the evidence here comes from rendered GitHub pages.
- Could not read the bodies of most TOGA2 issues or the GitHub Discussions tab for TOGA2. A reptile request there cannot be fully ruled out.
- No grant (ERC, DFG, LOEWE) mentioning reptiles was found.
- Whether the lab co-authored B10K or VGP reptile genome papers beyond the flagship was not checked in full.

---

## 2. Existing Hiller lab work on reptiles and squamates

### Takeaway
The lab has a real squamate track record, all from the Dresden period (2018–2022) under Juliana Roscito: the tegu genome, snake limb-loss regulatory divergence, and convergent limb loss in gymnophthalmids, snakes and glass lizard, with Miguel T. Rodrigues (USP). Its only reptile paper since 2022 is on turtles. I found no Hiller-lab squamate paper from 2023–2026 and no TOGA-based squamate study.

### Cited Findings
- **Roscito et al. 2018, *GigaScience* 7(12).** The tegu (*Salvator merianae*) genome: Illumina + PacBio + optical maps, scaffold N50 55.4 Mb, 22,413 coding genes, 76% with human orthologs via CESAR. Also a 17-species multiple alignment (10 squamates and 7 other amniotes) and squamate-specific CNEs. — [DOI 10.1093/gigascience/giy141](https://doi.org/10.1093/gigascience/giy141) (according to PubMed)
- **Roscito et al. 2018, *Nat Commun* 9:4737.** Snake limb loss linked to widespread divergence of limb regulatory elements. — [DOI 10.1038/s41467-018-07122-z](https://doi.org/10.1038/s41467-018-07122-z) (according to PubMed)
- **Roscito et al. 2022, *Cell Rep* 38(3):110280.** The study sequenced a limbless–limbed pair of gymnophthalmid lizards and compared 5 snakes plus the limbless glass lizard. Shared divergence shows up at the pathway level (Hand2, Hox, Shh) rather than at individual enhancers, and the ZRS is not mutated in limbless lizards. B. Kirilenko (TOGA developer) is a co-author. Co-author Miguel Trefaut Rodrigues is at USP. — [DOI 10.1016/j.celrep.2021.110280](https://doi.org/10.1016/j.celrep.2021.110280) (according to PubMed)
- **Ramos et al. 2026, *MBE*.** Marine-transition turtles, with Hiller and Hilgers as co-authors. — [DOI 10.1093/molbev/msag114](https://doi.org/10.1093/molbev/msag114)
- **Paulat et al. 2023, *MBE*.** Bat horizontal transfer of DNA transposons, including elements shared with two lizard species. Hiller is a middle author, and the paper is bat-centred. — [DOI 10.1093/molbev/msad092](https://doi.org/10.1093/molbev/msad092)
- A PubMed search for Hiller M with reptile, lizard, snake, squamate or turtle returned 7 records. Besides the ones above, these were the dormouse genome (2024; the reptile match came from affiliations) and the TOGA2 preprint. — [PubMed query results](https://pubmed.ncbi.nlm.nih.gov/?term=Hiller+M%5BAuthor%5D+AND+%28reptile+OR+lizard+OR+snake+OR+squamate+OR+turtle%29)
- Roscito's 2022 affiliation is TU Dresden / MPI-CBG, not Frankfurt. — [DOI 10.1016/j.celrep.2021.110280](https://doi.org/10.1016/j.celrep.2021.110280)

### Inferences
- Squamate limb loss and regulatory evolution are an established Hiller-lab interest, and the lab owns a squamate reference assembly (tegu, HLtupMer3 in Ensembl; see squamate_specifics.md). A pitch built on limb loss (snakes, amphisbaenians, skinks, gymnophthalmids, anguids, pygopodids) and gene loss would connect directly to past work.
- The squamate line seems to have lapsed after Roscito left for TU Dresden. A squamate collaboration would be a revival rather than an extension of an active project. It may be worth involving Roscito, or at least citing that work.

### Gaps
- Whether the Hiller lab is doing unpublished squamate work in 2026 is unknown.
- Whether Roscito is still active in squamate genomics was not checked.

---

## 3. The Xie … Elmer 2025 squamate TOGA preprint

### Takeaway
Xie, Hunter, Smout, Gaggiotti and Elmer (University of Glasgow, with St Andrews co-author Gaggiotti) ran **TOGA v1.1.5 with a single reference, the leopard gecko (*Eublepharis macularius*, NCBI annotation, 34,175 transcripts / 20,456 genes)**, on 141 squamate genomes plus 3 outgroups. They retained 14,096 genes for selection scans. The Hiller lab was **not** involved: it is not among the authors, acknowledgements or funding. As of Dec 2026 the preprint has **not been published** in a journal per the bioRxiv API. This is the main prior art and a possible competitor or partner, but it is a TOGA1, single-reference, gecko-anchored study with no attempt to retrain or validate the classifier.

### Cited Findings (all from the preprint PDF unless noted) — [bioRxiv 10.1101/2025.09.26.678543 PDF](https://www.biorxiv.org/content/10.1101/2025.09.26.678543v1.full.pdf)

**Dataset**
- 181 genomes for 161 squamate species were collected, plus 3 oviparous outgroups (Rhynchocephalia, Testudines, Crocodilia).
- After filtering: 141 squamate genomes (140 species plus a *Zootoca vivipara* subspecies), 37 families (54.4% of squamate families), and 42 viviparous species in 15 families.
- 18 monophyletic viviparous clades were resolved.

**Genome filter**
- BUSCO v5.2.2 with sauropsida_odb10 (7,480 genes).
- Genomes were excluded if complete BUSCO was below 50% or duplicated BUSCO above 10%. One genome per species (the best by BUSCO) was kept.

**Masking and alignment**
- Repeats: RepeatModeler 2.0.4 (`-LTRStruct -quick`), then RepeatMasker 4.1.5 (`-norna -xsmall`).
- Chains: `make_chains.py` v1.0.0 (hillerlab/make_lastz_chains).

**TOGA run**
- TOGA v1.1.5 with `--ms` (mask stop codons). Reference: leopard gecko (Pinto et al. revised assembly) with its NCBI annotation (34,175 transcripts, 20,456 genes).
- Why that reference: "among the genomes with the best completeness in squamates, has an up-to-date annotation from NCBI, and is the ancestral phenotype (oviparous)."
- Annotated one-to-one genes per genome **ranged from 5,804 to 16,528**.
- 1,605 universal one-to-one genes were used for the species tree, which recovers all major clades with 100% bootstrap.

**Downstream dataset**
- Codon alignments were made with TOGA's `extract_codon_alignment.py --skip_dups` (one-to-one orthologs only), then filtered with HmmCleaner.
- Tolerating 50% missing data gave 25,464 transcripts from 14,096 genes, described as "by far the largest to date for squamates".

**Issues they report**
- They note only that alignment quality affects selection scans and that not all viviparity transitions could be sampled.
- They report no TOGA-specific problems and no validation against RefSeq or BUSCO of the TOGA output. The wide range of 5.8k–16.5k one-to-one genes points to strong variation by assembly quality or divergence, but that is my inference.

**Hiller involvement:** none.
- Acknowledgements thank only the Glasgow Evolution & Diversity group and two individuals.
- Funding: NERC NE/V001728/1, a Glasgow MVLS DTP, and Leverhulme RPG-2020-072.

**Data availability:** "TOGA annotation results for all squamate genomes… archived and available on University of Glasgow Enlighten [permanent doi with acceptance]". That is, they were not yet public at posting.

**Publication status:** the bioRxiv API shows `published_doi: NA` (version 1, 2025-09-28). — [bioRxiv API record](https://www.biorxiv.org/content/10.1101/2025.09.26.678543v1)

**Related publication by the same group:** Xie, Elmer et al., "Genome-wide barriers to gene flow reveal the genetic basis of viviparity evolution in a lizard", *Current Biology*, published 2026-09-07 (DOI 10.1016/j.cub.2026.07.055). It is a single-lineage (*Zootoca*) study, not the squamate-wide TOGA paper. — [Current Biology](https://www.cell.com/current-biology/fulltext/S0960-9822(26)00954-1); [Univ. Glasgow news](https://www.gla.ac.uk/news/headline_1287588_en.html)

### Inferences
- **Overlap or competition:** the Elmer group already holds TOGA1 annotations for about 141 squamates. If the Tollis lab pitches "TOGA on 100+ squamates" alone, the Hiller lab may see it as already done, and reviewers will too.
- **How a new project could differ from the Glasgow work:**
  - TOGA2 (exon-level, SpliceAI, UTRs, gene-tree reconciliation, gene losses and duplications) rather than TOGA1.
  - Multiple squamate references combined with `integrate`, for example gecko + *Anolis* or *Pogona* + a lacertid + a snake (*Thamnophis* or *Crotalus*), instead of one gecko anchor.
  - A squamate-trained or long-distance classifier, validated against RefSeq and IsoSeq.
  - Release as an official precomputed TOGA2 resource.
  - A larger, newer assembly set.
- **Partnership option:** inviting the Elmer group, whose data are expected on Enlighten, avoids duplicated effort and gives a ready benchmark: TOGA1 with a single gecko reference vs TOGA2 with multiple references on the same genomes.

### Gaps
- Their table S2 (per-genome TOGA statistics) was not read in detail, so per-clade completeness (for example whether snakes score lower) is unknown.
- Whether a revised version or journal submission is under way is unknown. The bioRxiv record shows none as of Dec 2026.
- Whether the Enlighten data deposit is live was not checked.

---

## 4. Other groups running TOGA on reptiles or squamates (2024–2026)

### Takeaway
Besides Glasgow, at least three independent squamate TOGA users appear on GitHub: retraining on Anolis–tegu (2024), natricine snakes from a Cactus HAL (2025), and an Anolis-referenced long-divergence TOGA2 run (2026). None has published a squamate TOGA resource that I could find. The BMC Biology 2026 squamate gene-loss study (261 genomes) did not use TOGA.

### Cited Findings
- fuesseler: Anolis–tegu classifier retraining, 2024. — [TOGA discussion #150](https://github.com/hillerlab/TOGA/discussions/150)
- lpnunez: natricine snakes, TOGA1, 2025. — [TOGA issue #160](https://github.com/hillerlab/TOGA/issues/160)
- lauterbur: TOGA2 with an Anolis reference, target more than 100 Myr from the nearest good annotation, 2026. — [TOGA2 issue #28](https://github.com/hillerlab/TOGA2/issues/28)
- Salve, H & Vijay, "Chromosomal rearrangements and segmental deletions contribute to gene loss in squamates" (BMC Biol 2026; 261 squamate genomes, 53 genes missing). TOGA is cited only as background (see toga2.md). — [bioRxiv 2025.07.03.663111](https://www.biorxiv.org/content/10.1101/2025.07.03.663111.full.pdf)
- *Lanthanotus borneensis* genome (BMC Biol 2026) uses 966 single-copy orthologs. Whether TOGA was used could not be verified because the page redirected to login. — [BMC Biology](https://link.springer.com/article/10.1186/s12915-026-02552-4)

### Inferences
- Demand for squamate TOGA is real and scattered, and each user is improvising their own reference, classifier and filters. That fragmentation is the strongest argument for a community squamate TOGA2 resource built with the tool's developers.

### Gaps
- The identities and affiliations of the GitHub users were not established, and do not need to be for this decision.
- No amphibian, crocodilian or tuatara TOGA application was found.

---

## 5. What each side would gain: framing a pitch

### Takeaway
A pitch to the Hiller lab is most likely to land if it presents a **TOGA2 methods frontier plus a resource**: the first lepidosaur clade in TOGA2, a long-divergence test with a squamate-trained or long-distance classifier benchmarked against RefSeq and IsoSeq, and multi-reference integration. It should come with Tollis-lab assemblies and curated data and be tied to biology the Hiller lab already cares about (limb loss, gene loss). The Glasgow TOGA1 study should be acknowledged as prior work.

### Cited Findings (supporting points)
- TOGA2 resources have no squamate references or queries (see toga2.md §5). The turtle precedent shows the lab will add a reptile clade. — [TOGA2 download tree](https://genome.senckenberg.de/download/TOGA2/TOGA2/)
- Developers themselves say the classifier may be mammal-biased, the discard threshold is mammal-calibrated, and the long-distance model is experimental. These are open methods questions that squamates would test. — [TOGA discussion #150](https://github.com/hillerlab/TOGA/discussions/150); [TOGA2 issue #28](https://github.com/hillerlab/TOGA2/issues/28)
- The only published squamate TOGA dataset uses TOGA1, a single gecko reference, and yields 5.8k–16.5k one-to-one genes per genome. — [Xie et al. preprint](https://www.biorxiv.org/content/10.1101/2025.09.26.678543v1.full.pdf)
- The Hiller lab's adaptive gene loss and Forward Genomics themes, and its limb-loss papers, match squamate traits. — [hillerlab.com](https://hillerlab.com/); [Roscito 2022](https://doi.org/10.1016/j.celrep.2021.110280)
- Tollis is a co-author on a 2025 review of squamate origins and phylogenomics with Simões and Burbrink. A 101-reptile-genome project (96 squamates) is listed on NSF PAR; whether it is a Tollis-lab project was not verified. — [NAU experts](https://experts.nau.edu/en/publications/origin-and-early-evolution-of-squamates-and-their-kin-from-fossil/); [NSF PAR](https://par.nsf.gov/biblio/10523232-macroevolutionary-singularity-snakes)

### Code-level findings: what TOGA2 v2.0.12a would need for squamates
These come from reading the local clone of hillerlab/TOGA2 (`__version__ = "v2.0.12a"`), not from running it. More detail is in `Squamate genome annotation and TOGA2/toga2_fulltext.md` §3–4.

**Orthology classifier**
- The classifier is TOGA1's XGBoost pair (single-exon and multi-exon), trained on `models/train.tsv`. The models readme describes that set as "default train dataset (human vs rat)". Earlier notes and Hiller's GitHub reply call it the "human–mouse" model; the repo readme says rat. The preprint states TOGA2 "uses the same classifier model and classification features as TOGA1". — [models/readme.md](https://github.com/hillerlab/TOGA2/tree/main/models); [toga2_fulltext.md](../Squamate%20genome%20annotation%20and%20TOGA2/toga2_fulltext.md)
- `src/python/train_model.py` retrains from a TSV of chain–gene features with a 0/1 ortholog label. Building a squamate training set requires labelled ortholog and paralog chain pairs from a squamate reference–query pair, plus the artificially rearranged augmentation that Kirilenko said mattered. No such squamate set exists in the repo. — [train_model.py](https://github.com/hillerlab/TOGA2/blob/main/src/python/train_model.py); [TOGA discussion #150](https://github.com/hillerlab/TOGA/discussions/150)

**Long-distance model**
- The model is off by default and set by `defaults.py: "use_long_distance_model": False`; the CLI help says "relevant at molecular distances >=1sps".
- It is trained on `models/train_long_distance.tsv` (29,374 rows; species not stated), and the code says it "has not been revised for TOGA2 release".
- A maintainer told an Anolis-reference user that it is experimental and was designed for placental–monotreme distances. — [toga2.py](https://github.com/hillerlab/TOGA2/blob/main/toga2.py); [TOGA2 issue #28](https://github.com/hillerlab/TOGA2/issues/28)

**Other human- or mammal-specific defaults**
- CESAR splice-site profiles default to `HUMAN_PROFILES` (`defaults.py`, `cesar_wrapper_constants.py`). `prepare-input` with intronIC can build reference-specific profiles instead (see toga2_fulltext.md §4).
- The gene-tree step restricts IQ-TREE models to JTT, WAG, JTTDCMut, Q.LG, Q.pfam, Q.pfam_gb and Q.mammal. Q.bird and others are commented out (`constants.py` l.~763).
- The toga2stats QC is built on placental ancestral genes (toga2_fulltext.md).
- A grep of the repo for reptile, squamate, lizard, snake or amphibian found no matches.
- **What follows for a collaboration:** concrete, paper-worthy deliverables would be
  1. a squamate-labelled training set and retrained or validated orthology classifier;
  2. a benchmark of the unrevised long-distance model at squamate distances;
  3. squamate CESAR profiles from prepare-input;
  4. a squamate-appropriate QC gene set.

  The Tollis lab's curated references and IsoSeq would supply the ground truth for these. This is inference from the code, not a statement by the lab.

### Inferences (proposed framing, not sourced facts)
- **What the Hiller lab would gain:**
  1. A new clade (Lepidosauria) for TOGA2 and its resource, making TOGA2 more truly vertebrate-wide.
  2. A long-divergence stress test: crown squamates are deep, and snakes evolve fast. This is a direct test of `--use_long_distance_model`, classifier retraining, SpliceAI generalisation and CESAR splice profiles outside the four clades tested.
  3. Gene-loss and duplication biology: limblessness (several origins), venom systems (Toxicofera), viviparity, eye reduction in fossorial lineages, and the loss of genes like IL34 (BMC Biol 2026). These map onto their gene-loss pipeline.
  4. Many co-authored papers and data that may not otherwise reach them.
- **What the Tollis lab could offer:**
  1. A curated assembly set (100+ squamates) with masking or RepeatModeler libraries, so the Hiller lab is spared the data wrangling.
  2. Curated squamate reference annotations, plus RNA-seq and IsoSeq for validating TOGA2 calls.
  3. A dated phylogeny for gene-tree reconciliation and loss mapping.
  4. Squamate biological expertise and specific hypotheses.
  5. Possibly compute and personnel (a student or postdoc to run TOGA2 under Hiller-lab guidance).
- **How to frame the first contact:**
  - Present the project as building the first lepidosaur TOGA2 resource and long-divergence benchmark, not as a request for annotation service.
  - Propose concrete references, for example leopard gecko, *Anolis* or *Pogona*, a lacertid (*Podarcis* or *Lacerta*), and a snake (*Thamnophis* or *Crotalus*); see squamate_specifics.md for which are RefSeq-annotated.
  - Propose comparing against the Glasgow TOGA1 gecko-only dataset, and consider inviting the Elmer group.
  - Mention the limb-loss and gene-loss link and Roscito's earlier work.
  - Ask explicitly whether the lab already has squamate TOGA2 plans, so as to coordinate rather than collide.
- **Risks:**
  - The Hiller lab's current priorities (bats, BatProtect, mammal and bird resources) may limit bandwidth. Their squamate work dates from the Dresden era.
  - They may already be planning a reptile expansion internally. Nothing public says so either way.
  - The Glasgow group may publish its TOGA1 squamate dataset first.
  - Decision lean (inference): contacting them is low-cost and well-justified. The strongest hook is methods (long divergence and retraining) plus resource, with clear credit-sharing.

### Gaps
- Tollis-lab specifics (assembly count, IsoSeq availability, funding) were not researched here.
- No evidence was found on how the Hiller lab has handled earlier unsolicited collaboration requests.
- No public contact protocol for TOGA2 resource requests was found. Public institutional route: Department of Comparative Genomics, Senckenberg Research Institute / LOEWE-TBG, Senckenberganlage 25, Frankfurt.
