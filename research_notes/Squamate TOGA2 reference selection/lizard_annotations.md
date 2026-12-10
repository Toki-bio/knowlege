# Lizard (non-snake squamate) genome annotations: quality evidence and TOGA2 reference shortlist (live data, 2026-12-10)

Scope and method. This note goes further than `Squamate genome annotation and TOGA2/squamate_specifics.md` §2 (which lists the 47 RefSeq squamates with BUSCO) and `tollis_and_squamate_consortia.md` Q3. It does not repeat them. It adds:
- (a) evidence metrics parsed from every lizard NCBI annotation report;
- (b) my own computations on downloaded RefSeq GFF3 and protein FASTA, and on Ensembl peptide files;
- (c) explanations for the outliers;
- (d) a ranked reference shortlist per clade.

All data were pulled on 2026-12-10:
- NCBI Datasets v2 API: [taxon 8509, RefSeq, annotated](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8509/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200). It returns 47 assemblies; 30 are lizards or amphisbaenians and 17 are snakes.
- The NCBI annotation report pages: `https://www.ncbi.nlm.nih.gov/genome/annotation_euk/<Species>/<release>.html`.
- Ensembl FTP, both the main release and rapid-release.

Downloaded files are in `/tmp/claude-0/s/984066307190/scratchpad/annot_lizards/` (untrusted data; the scripts are in `/tmp/claude-0/s/984066307190/scratchpad/scripts/`). Values marked **[computed]** are my own counts from those files, not published numbers.

Glossary of report metrics:
- **"fully supported"**: the share of mRNAs whose model is supported along its whole length by transcript or protein alignments.
- **"ab initio >5%"**: the share of CDSs that have more than 5% ab initio sequence.
- **"major corrections"**: CDSs for which Gnomon had to correct indels or frameshifts in the genome so that the protein translates. These are a proxy for base-level assembly errors.
- **"partial"**: models without a start or stop codon.

---

## 1. Per-genome quality table (all lizard RefSeq annotations)

### Takeaway
All modern lizard RefSeq annotations look alike on BUSCO (97–98%), but the evidence metrics separate them clearly. The best-supported annotations combine:
- 97–98.5% of mRNAs fully supported;
- 1–2% of CDSs with >5% ab initio sequence;
- fewer than 70 partial models;
- large same-species RNA-seq (1.8–9.7 Gbp-reads).

These are *Anolis carolinensis*, *Pogona vitticeps*, *Zootoca vivipara*, *Paroedura picta*, *Hemicordylus capensis*, *Podarcis muralis* and *P. raffonei*.

The weak ones share a pattern: little or only cross-species RNA-seq, low fully-supported share, many ab initio models, or old short-read or CLR assemblies with many indel corrections. These are *Tiliqua*, *Euleptes*, *Elgaria*, *Heteronotia*, *Sceloporus occidentalis*, *Gekko japonicus*, *Sphaerodactylus* and *Lacerta agilis* (the last for its corrections).

### Cited Findings

**Table A: assembly** (source: [NCBI Datasets dataset_report](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8509/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200); "sex" is the BioSample value; hap = haplotype assembly name suffix)

| Clade | Species | GCF / name | Level | Contig N50 (Mb) | Scaffold N50 (Mb) | Contigs / scaffolds | Size (Gb) | Sex | Tech / submitter |
|---|---|---|---|---|---|---|---|---|---|
| Iguania | *Anolis carolinensis* | GCF_035594765.1 rAnoCar3.1.pri | Chr | 26.1 | 289.0 | 1,052 / 211 | 1.85 | male | PacBio Sequel; LSU |
| Iguania | *Anolis sagrei* | GCF_037176765.1 rAnoSag1.mat (trio, maternal) | Chr | 43.1 | 249.2 | 220 / 29 | 1.95 | male | HiFi + Hi-C; VGP |
| Iguania | *Pogona vitticeps* | GCF_051106095.1 PviZW2.1 | Chr | 134.1 | 266.2 | 115 / 89 | 1.75 | female (ZW) | Sequel + ONT + Illumina; AusARG |
| Iguania | *Sceloporus undulatus* | GCF_019175285.1 SceUnd_v1.1 | Chr | **0.075** | 275.6 | 93,150 / 45,012 | 1.91 | male | Illumina + PacBio; Auburn |
| Iguania | *Sceloporus occidentalis* | GCF_023333645.1 rSceOcc1.0.p | Scaffold | 19.0 | 98.4 | 658 / 607 | **2.86** | male | HiFi + OmniC; UCLA (CCGP) |
| Lacertoidea | *Podarcis muralis* | GCF_964188315.1 rPodMur119.hap1.1 | Chr | 3.2 | 92.0 | 1,011 / 184 | 1.52 | female | PacBio + Arima2; Sanger |
| Lacertoidea | *Podarcis raffonei* | GCF_027172205.1 rPodRaf1.pri | Chr | 61.4 | 93.6 | 57 / 27 | 1.51 | female | HiFi + Bionano + Hi-C; VGP |
| Lacertoidea | *Zootoca vivipara* | GCF_965207765.1 rZooViv2.hap1.1 | Chr | 35.9 | 95.2 | 168 / 60 | 1.42 | male | PacBio + Arima2; Sanger |
| Lacertoidea | *Lacerta agilis* | GCF_009819535.1 rLacAgi1.pri | Chr | 6.6 | 86.6 | 407 / 28 | 1.39 | female | **CLR** + Bionano + Hi-C; VGP |
| Lacertoidea | 9 other *Podarcis* (VGL-provided) | rPod….hap1 | Chr | 1.6–65.7 (only *P. cretensis* rPodCre2.1 at 65.7; the rest 1.6–3.2) | 89–99 | — | 1.46–1.62 | mostly female | Sanger |
| Lacertoidea (Amphisbaenia) | *Rhineura floridana* | GCF_030035675.1 rRhiFlo1.hap2 | Chr | 18.2 | 188.7 | 318 / 76 | 2.31 | female | HiFi + Bionano + Hi-C; VGP |
| Scincoidea | *Tiliqua scincoides* | GCF_035046505.1 rTilSci1.hap2 | Chr | 33.1 | 242.2 | 722 / 350 | 1.62 | male | HiFi + Hi-C; VGP |
| Scincoidea | *Hemicordylus capensis* | GCF_027244095.1 rHemCap1.1.pri | Chr | **160.7** | 359.6 | 86 / 44 | 2.29 | male | Sequel IIe + Omni-C; U. Antwerp |
| Gekkota | *Eublepharis macularius* | GCF_028583425.1 MPM_Emac_v1.0 | Chr | 80.1 | 145.6 | 136 / 75 | 2.24 | n.p. | HiFi (+Omni-C; trio-phased per paper); MPM |
| Gekkota | *Paroedura picta* | GCF_049243985.1 Ppicta_v3.0 | Chr | 52.5 | 129.4 | 2,698 / 80 | 1.75 | female | PacBio Sequel + Illumina; "Squalomix Extra" |
| Gekkota | *Heteronotia binoei* | GCF_032191835.1 APGP_CSIRO_Hbin_v1 | Chr | 14.4 | 150.6 | 2,268 / 660 | 2.63 | female | PacBio Sequel; CSIRO |
| Gekkota | *Euleptes europaea* | GCF_029931775.1 rEulEur1.hap1 | Chr | 27.0 | 102.3 | 744 / 591 | 1.78 | male | HiFi + Bionano + Hi-C; VGP |
| Gekkota | *Sphaerodactylus townsendi* | GCF_021028975.2 MPM_Stown_v2.3 | Chr | 9.5 | 133.8 | 4,230 / 1,742 | 1.81 | male | Illumina; Marquette |
| Gekkota | *Gekko japonicus* | GCF_001447785.1 | Scaffold | 0.03 | 0.71 | 335,469 / 191,499 | 2.49 | male | Illumina; Nantong |
| Anguimorpha | *Heloderma suspectum* | GCF_057233095.1 16-S_ref | Chr | **316.6** (20 contigs, 19 scaffolds) | 316.6 | 20 / 19 | 2.50 | female | ONT + PacBio Revio, hifiasm + verkko; MPM |
| Anguimorpha | *Elgaria multicarinata webbii* | GCF_023053635.1 rElgMul1.1.pri | Chr | 85.8 | 122.0 | 107 / 34 | 1.79 | n.c. | Sequel II + OmniC; UCLA |
| Anguimorpha | *Varanus komodoensis* | GCF_004798865.1 | Scaffold | 0.19 | 23.8 | 20,696 / 1,411 | 1.51 | male | PacBio + ONT + 10x + Bionano; Gladstone |

**Table B: annotation evidence** (sources: NCBI annotation report for each release, e.g. [P. muralis RS_2025_12](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Podarcis_muralis/GCF_964188315.1-RS_2025_12.html), [Pogona RS_2025_12](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Pogona_vitticeps/GCF_051106095.1-RS_2025_12.html), [Anolis RS_2024_02](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Anolis_carolinensis/GCF_035594765.1-RS_2024_02.html), [Zootoca RS_2026_09](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Zootoca_vivipara/GCF_965207765.1-RS_2026_09.html), [Paroedura RS_2025_09](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Paroedura_picta/GCF_049243985.1-RS_2025_09.html), [Hemicordylus RS_2023_01](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Hemicordylus_capensis/GCF_027244095.1-RS_2023_01.html), [Heloderma RS_2026_06](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Heloderma_suspectum/GCF_057233095.1-RS_2026_06.html), [Tiliqua RS_2024_07](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Tiliqua_scincoides/GCF_035046505.1-RS_2024_07.html), [Sceloporus occidentalis RS_2026_10](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Sceloporus_occidentalis/GCF_023333645.1-RS_2026_10.html), and the same URL pattern for the others; BUSCO = sauropsida_odb10, protein mode, from the Datasets API. The "% fully supported" and "% CDS ab initio >5%" columns are my division of report counts.)

| Species | Release (EGAP ver.) | PC genes | mRNAs (tx/gene) | % mRNA fully supported | % CDS ab initio >5% | Partial mRNAs | CDS with major corrections | RNA-seq used (reads; samples; species) | Long-read RNA | BUSCO C / D / M |
|---|---|---|---|---|---|---|---|---|---|---|
| *A. carolinensis* | RS_2024_02 (10.2) | 20,447 | 47,443 (2.15) | **98.5** | **0.8** | 159 | 193 | 9.25 G; 148; same sp. (≈25 tissue types, many brain regions, embryos, regenerating tail) + 8.5 M TSA + 156 k EST | none reported | 97.4 / 2.0 / 2.2 |
| *A. sagrei* | RS_2024_08 (10.3) | 20,130 | 38,946 (1.89) | 96.0 | 2.3 | 61 | 314 | 4.72 G; 101; same sp. | none | 97.4 / 4.0 / 2.1 |
| *Pogona vitticeps* | RS_2025_12 (10.5) | 19,760 | 54,456 (2.34) | **98.1** | **0.9** | 40 | 306 | 9.66 G; 94; same sp. (gonad ×62, brain, liver, etc.) + 596 k TSA | none | 98.0 / 1.4 / 1.5 |
| *S. undulatus* | AR100, 2021 (9.0) | 19,905 | 43,690 (2.15) | 94.3 | 2.9 | 639 | **1,305** | 1.30 G; 24; same sp. (19 liver) | none | 95.0 / 2.4 / 3.4 |
| *S. occidentalis* | RS_2026_10 (10.6) | **35,071** | 64,273 (1.71) | 83.5 | 10.2 | 219 | 332 | 0.46 G; 8 tissues; same sp. | none | 98.5 / **51.6** / 1.1 |
| *P. muralis* | RS_2025_12 (10.5) | 20,953 | 52,493 (2.37) | 96.2 | 1.8 | 68 | 333 | 8.76 G; 83; same sp. (liver ×26, large intestine ×26, heart ×22, embryo, brain, testis, skin, muscle) | none | 97.7 / 2.0 / 1.7 |
| *P. raffonei* | RS_2023_01/02 (10.1) | 20,895 | 51,561 (2.32) | 96.4 | 2.0 | 109 | 198 | 5.46 G; 23; **cross-species only** (*P. siculus*, *P. muralis*, *P. liolepis*) | none | 98.1 / 2.1 / 1.6 |
| *Zootoca vivipara* | RS_2026_09 (10.6) | 20,782 | 54,980 (2.51) | **97.1** | **1.3** | 40 | 202 | 5.68 G; 55; same sp. (oviduct ×48, skin, muscle) + 287 k TSA | **28 SRA runs, 18.4 M long reads (15.8 M aligned)** | 97.7 / 1.5 / 1.7 |
| *Lacerta agilis* | AR100, 2020 (8.4) | 20,325 | 39,254 (1.89) | 92.5 | 4.0 | 166 | **1,267** | 8.01 G; 54; mostly other lacertids (*P. muralis* 4.8 G, *Zootoca*, *P. siculus*, *Lacerta viridis/bilineata*, 15+ genera); only 46 M reads from *L. agilis* | none | 97.6 / 2.9 / 2.0 |
| *Rhineura floridana* | RS_2023_12 (10.2) | 20,552 | 58,387 (2.66) | 95.9 | 2.4 | 126 | 288 | 1.31 G; **1 sample (blood)**; same sp. | none | 97.5 / 2.0 / 2.0 |
| *Tiliqua scincoides* | RS_2024_07 (10.3) | 18,882 | 31,512 (1.66) | **84.9** | **9.1** | 114 | 250 | 0.46 G; **1 sample (heart)**; 57% aligned | none | **94.4** / 1.5 / **4.8** |
| *Hemicordylus capensis* | RS_2023_01 evidence, RS_2023_02 update (10.1) | 21,239 | 71,278 (**2.93–3.36**) | **97.4** | **1.5** | 67 | 147 | 0.95 G; 2 pooled multi-tissue samples (blood, brain, gonad, liver, heart, muscle); same sp. | none | 98.0 / 2.0 / 1.6 |
| *Eublepharis macularius* | RS_2023_03 (10.1) | 20,469 | 34,175 (1.64) | 90.2 | 5.9 | 75 | 260 | 0.58 G; 10; same sp.; **33% aligned** | none | 98.2 / 2.0 / 1.5 |
| *Paroedura picta* | RS_2025_09 (10.5) | 20,165 | 53,710 (2.49) | **97.5** | **1.4** | **24** | 333 | 1.82 G; 16; same sp. (embryos, ≈14 adult tissues) | none | 97.6 / 1.6 / 1.8 |
| *Heteronotia binoei* | RS_2023_10 (10.2) | 20,682 | 33,501 (1.61) | 87.8 | 7.5 | 381 | **743** | 3.43 G; 29; **mostly other geckos** (*Gekko gecko*, *Paroedura*, *Hemidactylus*, …), 36% aligned | 1 run, 7.3 M reads | 97.6 / 3.8 / 2.0 |
| *Euleptes europaea* | RS_2023_06 (10.1) | 18,633 | 23,795 (1.27) | **76.8** | **13.9** | 180 | 410 | 0.62 G; 12; **cross-species only** (*Sphaerodactylus*, *Quedenfeldtia*), 26% aligned | none | 97.6 / 1.9 / 2.0 |
| *Sphaerodactylus townsendi* | AR100, 2022 (9.0) | 18,976 | 38,121 (1.97) | 90.9 | 5.3 | 387 | **1,051** | 0.52 G; 10 (Sphaerodactylus spp. heads) | none | 92.2 / 1.7 / 5.6 |
| *Gekko japonicus* | AR100, 2016 (6.5) | 19,476 | 24,451 (1.26) | 68.5 | 17.2 | 2,465 | 843 | (not parsed) | — | 93.2 / 1.7 / 3.7 |
| *Heloderma suspectum* | RS_2026_06 (10.6) | 21,551 | 57,227 (2.60) | 95.0 | 3.0 | **43** | 303 | 0.82 G; 6; same sp. (**blood only**) | **4 runs, 31.7 M long reads (31.6 M aligned)** | 97.5 / 1.8 / 1.7 |
| *Elgaria m. webbii* | RS_2024_02 (10.2) | 19,563 | 31,883 (1.62) | 88.8 | 6.4 | 99 | 268 | 0.88 G; 7; mixed (*Elgaria* 2, *Anguis* 4, *Pseudopus* 1) | none | 98.2 / 1.6 / 1.6 |
| *Varanus komodoensis* | AR100, 2021 (9.0) | 17,968 | 39,545 (2.20) | 91.5 | 5.0 | 268 | 328 | 0.84 G; 11; mostly *V. komodoensis* blood | none | 96.1 / 1.4 / 3.1 |

- Swiss-Prot BLASTP coverage, from the same reports: "genes with an alignment covering ≥95% of the query" fall in a narrow range across all modern lizard annotations, about 11.2–12.5 k of 18.6–21.5 k coding genes. Examples: *A. carolinensis* 11,382 / 20,447; *P. muralis* 12,137 / 20,940; *Pogona* 11,309 / 19,747; *Eublepharis* 12,508 / 20,456. On its own this metric does not discriminate between annotations — [NCBI annotation reports](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Podarcis_muralis/GCF_964188315.1-RS_2025_12.html).
- Protein evidence: recent runs use NCBI "high-quality model RefSeq" proteins of other lizards as homology evidence. *Paroedura* used *Heteronotia*, *Anolis* and *Eublepharis* XPs; *Lacerta* used *Pogona*, *Python*, *Anolis* and *Protobothrops*. They also use *Xenopus*, Sauropsida and human known RefSeq — [Paroedura report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Paroedura_picta/GCF_049243985.1-RS_2025_09.html); [Lacerta report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Lacerta_agilis/100).
- Masking: recent runs align evidence to a WindowMasker-only masked genome. For example, *P. muralis* is 38.25% masked; *Anolis* 43.5%; *Heloderma* 48.3% — [P. muralis report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Podarcis_muralis/GCF_964188315.1-RS_2025_12.html).
- The *Hemicordylus* RS_2023_02 report states that it is an update of RS_2023_01. In that update, models were not recalculated and the evidence is in the RS_2023_01 report. The same holds for *P. raffonei* — [Hemicordylus RS_2023_02](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Hemicordylus_capensis/GCF_027244095.1-RS_2023_02.html).
- None of the lizard reports gives BUSCO odb12, OMArk or QV. NCBI reports BUSCO v5.7.1 with sauropsida_odb10 on one longest protein per gene — [P. muralis report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Podarcis_muralis/GCF_964188315.1-RS_2025_12.html).

**VGL-provided *Podarcis* annotations (9 species)**
- Seven species (*bocagei, cretensis, erhardii, gaigeae, melisellensis, pityusensis, vaucheri*) carry provider "Vertebrate Genome Laboratory" with software version "0.4.1-alpha". NCBI gives them no report_url. They have 19,730–20,932 PC genes and BUSCO 95.1–97.7 — [NCBI Datasets](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8509/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200).
- The GFF header reads "annotation-source Vertebrate Genome Laboratory GCF_951804945.1-RS_2025_12". **[computed]** For *P. cretensis*, the GFF has:
  - 1,791 partial coding transcripts, and 1,386 genes in which every transcript is partial. NCBI's own *P. muralis* run has 68 of each.
  - 275 CDSs flagged "low-quality sequence region".
  - no "unclassified translation discrepancy" corrections.

**Protein FASTA statistics [computed]** (from RefSeq `protein.faa.gz` and Ensembl `pep.all.fa.gz`):
- RefSeq lizard proteomes: 99.4–100% of proteins start with Met; median length 467–545 aa; 1.0–1.5% of proteins are <100 aa; no internal stops.
- *Lacerta agilis* RefSeq has 1,026 proteins containing X (other genomes: 110–504). These are Gnomon-corrected positions in the CLR assembly.
- Ensembl proteomes start with Met far less often: *Anolis* AnoCar2.0v2 85.7%, *Podarcis muralis* PodMur_1.0 83.9%, *Pogona* pvi1.1 85.4%, *Salvator* HLtupMer3 87.4%, *Varanus* 77.0%, *Lacerta agilis* rapid-release 81.7%, *Rhineura* rapid-release 77.6%, *Gekko gecko* rapid-release 89.8%.
- 14,267 of the 30,893 *Salvator* proteins contain X, which reflects gaps in the assembly.

### Inferences
- BUSCO does not discriminate here: *Euleptes* reaches 97.6% complete with only 76.8% of mRNAs fully supported and no same-species RNA-seq. The fully-supported and ab initio shares, the partial count and the major-correction count are the useful ranking metrics.
- The major-correction counts follow base-level assembly accuracy. HiFi or ONT+HiFi assemblies have 150–330 corrections. CLR or Illumina-era assemblies have 743–1,305: *L. agilis*, *S. undulatus*, *Sphaerodactylus*, *Heteronotia* and *G. japonicus*. In a TOGA2 reference, such corrections become 1–2 bp "introns" (see §4).
- Transcripts per gene (1.3–3.4) mostly reflect RNA-seq depth, so it says little about quality. *Hemicordylus* at 2.9–3.4 transcripts per gene will lose many isoforms to TOGA2's isoform filter (<0.8 of the longest CDS). That is harmless.

### Gaps
- QV (Merqury) values are not reported by NCBI for these assemblies. I did not retrieve them from VGP GenomeArk or the papers.
- No BUSCO odb12 or OMArk for any lizard annotation was found. I did not run OMArk because it is too heavy for this pass.
- The *Gekko japonicus* report (2016, EGAP 6.5) uses an older layout, and its RNA-seq table was not parsed.
- Haplotype-resolved status was taken only from assembly names (hap1/hap2/mat/pri). Alternate haplotypes exist for VGP and Sanger assemblies, but alternate annotations were not checked.

---

## 2. Outliers explained

### Takeaway
*Sceloporus occidentalis*' 35,071 genes come from an assembly artefact: the v1.0 primary assembly keeps both haplotypes. *Tiliqua*'s 9,971 pseudogenes are almost all 5S rRNA copies, so they do not affect protein-coding genes. *Tiliqua* is still a weak annotation, but for a different reason: it had one RNA-seq sample.

### Cited Findings
- *S. occidentalis* rSceOcc1.0.p (GCA_023333645.1) is 2,856 Mb with 51.6% duplicated BUSCOs in the annotation. The new rSceOcc1.1 (GCA_023333645.2, chromosome-level, released 2026-11-30, the same male IW3139) is 1,887 Mb, and *S. undulatus* is 1.91 Gb — [NCBI Datasets accession report](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/accession/GCA_023333645.2,GCA_023333645.1/dataset_report).
- The 2023 paper presented the v1 assembly as "the largest squamate reference genome to date", at 2,856 Mb with 98.1% tetrapod BUSCO — [Bishop et al. 2023, J. Heredity, USGS record](https://pubs.usgs.gov/publication/70246666).
- **[computed]** In the RS_2026_10 GFF, 72.0% of *S. occidentalis* PC genes are "LOC" (unnamed). Other lizard RefSeq annotations have 27–33%. 2,383 of its 4,879 pseudogenes are 5S rRNA, and 10.2% of its CDSs are >5% ab initio.
- **[computed]** In *Tiliqua*, 9,342 of the 9,971 pseudogenes are described as "5S ribosomal RNA" pseudogenes. *Rhineura* has 1,742 of 2,695. These are rRNA-derived and are not protein-coding pseudogenes — [GFF](https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/035/046/505/GCF_035046505.1_rTilSci1.hap2/).
- *Tiliqua*'s RNA-seq was a single heart sample (462 M reads, 57% aligned). The result is 84.9% fully supported, 9.1% ab initio CDS and BUSCO 94.4 / M 4.8 — [Tiliqua report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Tiliqua_scincoides/GCF_035046505.1-RS_2024_07.html).
- **[computed]** In *Anolis carolinensis* rAnoCar3.1, only chromosomes 1–6, X and Y are NC_ records. 5,108 of 20,447 PC genes (25%) lie on 88 NW_ scaffolds, up to 940 genes on one scaffold. These are probably the unnamed microchromosomes — [GFF](https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/035/594/765/GCF_035594765.1_rAnoCar3.1.pri/).
- The *Eublepharis* MPM_Emac_v1.0 authors lifted over annotations from the previous reference "since no additional RNA-seq data was available". NCBI RS_2023_03 used 10 public same-species samples (0.58 G reads, 33% aligned) — [Pinto et al. bioRxiv 2023](https://www.biorxiv.org/content/10.1101/2023.01.20.523807.full.pdf); [report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Eublepharis_macularius/GCF_028583425.1-RS_2023_03.html).

### Inferences
- Do not use *S. occidentalis* GCF_023333645.1 as a reference. If NCBI re-annotates the purged rSceOcc1.1, it would likely be a good phrynosomatid reference; no such annotation existed on 2026-12-10.
- The low *Tiliqua* score is an evidence problem: its HiFi chromosome assembly with contig N50 33 Mb is fine. A re-annotation with more RNA-seq would likely bring it to the level of the others.

### Gaps
- The reason *Tiliqua* has so many 5S copies (a real 5S array expansion, or Gnomon/cmsearch calling) was not checked.

---

## 3. Ensembl and community (non-RefSeq) annotations

### Takeaway
Every Ensembl lizard gene set is either on an older assembly (AnoCar2.0, PodMur_1.0, pvi1.1, HLtupMer3, the scaffold-level *Varanus*) or is a rapid-release projection. On every proxy checked, the Ensembl sets are worse than RefSeq on the same or newer assemblies. The one non-RefSeq lizard set that fills a gap is the Ensembl rapid-release *Gekko gecko* (2023_09). The community annotations (CNAG *P. lilfordi*, Patel et al. *Pogona*) score lower on BUSCO than the corresponding RefSeq sets (see squamate_specifics.md §3).

### Cited Findings
- Ensembl main (REST `info/assembly`) gene builds:
  - *Anolis carolinensis* AnoCar2.0v2 (GCA_000090745.2): full genebuild 2020-08/2020-10.
  - *Podarcis muralis* PodMur_1.0: 2019-07/2019-09.
  - *Pogona vitticeps* pvi1.1: 2018-10/2020-03.
  - *Salvator merianae* HLtupMer3: 2018-10/2018-12.
  - *Varanus komodoensis* ASM479886v1: 2019-07/2019-09.
  — [Ensembl REST](https://rest.ensembl.org/info/assembly/anolis_carolinensis?content-type=application/json)
- AnoCar2.0 has contig N50 80 kb and scaffold N50 4.0 Mb (Broad, 2011; mostly a female) — [NCBI Datasets](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/accession/GCA_000090745.2/dataset_report).
- Ensembl rapid-release lizard gene sets: *Gekko gecko* GCA_029375565.1 (2023_09), *Lacerta agilis* GCA_009819535.1 (2021_03), *Rhineura floridana* GCA_030035675.1 (2024_04), *Zootoca vivipara* GCA_011800845.1 (UG_Zviv_1, 2020_05) and *Anolis carolinensis* AnoCar2.0 (2020_10). *Podarcis cretensis* GCA_951804945.1 is listed with no gene set — [Ensembl rapid-release FTP](https://ftp.ensembl.org/pub/rapid-release/species/).
- *Gekko gecko* UGM_Ggeck_1 (Universitas Gadjah Mada, 2023): scaffold-level, contig N50 10.9 Mb, scaffold N50 190.9 Mb, 2.74 Gb, male — [NCBI Datasets](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/accession/GCA_029375565.1/dataset_report).
- **[computed]** Ensembl *G. gecko*: 22,009 PC genes, 35,820 proteins, 89.8% start with Met, 17 transcripts with CDS length not a multiple of 3.
- **[computed]** Ensembl *Rhineura*: 18,366 genes, 54,516 proteins, 77.6% start with Met. RefSeq *Rhineura*: 20,552 genes, 99.9% start with Met.
- **[computed]** Ensembl *Lacerta agilis*: 19,974 genes, 81.7% start with Met.
- **[computed]** Ensembl *Anolis*: 21,554 genes, 85.7% start with Met. Ensembl *Podarcis muralis*: 22,062 genes, 83.9% start with Met.
- Community annotations recap, from the earlier notes:
  - *P. lilfordi* (CNAG, with Iso-Seq): 25,663 PC genes — [PMC10214862](https://pmc.ncbi.nlm.nih.gov/articles/PMC10214862).
  - *Pogona* near-T2T (Patel et al. 2025): 17,237 models, annotation BUSCO 87.7% — [PMC12360841](https://pmc.ncbi.nlm.nih.gov/articles/PMC12360841/).
  - NCBI RefSeq on the same PviZW2.1 assembly: 19,760 genes, 98.0% BUSCO.
- *Eublepharis* 2016 draft: 24,755 PC genes on a 664-kb-N50 assembly — [Xiong et al. 2016, GigaScience](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5080775/).

### Inferences
- I found no case where an Ensembl or community lizard annotation beats the current RefSeq one for TOGA2. The *Gekko gecko* Ensembl set is the only candidate that adds a clade (Gekkonidae proper) beyond the RefSeq *Paroedura*/*Heteronotia*. It is on a scaffold-level assembly, and its 10% non-Met starts show incomplete models.
- No curated Iso-Seq re-annotation of rAnoCar3.1 was found. The 8.5 M "Same-species TSA" sequences in the *Anolis* report are short-read transcriptome assemblies, not Iso-Seq. That is an inference from the TSA label; it was not checked per record.

### Gaps
- No primary publication for rAnoCar3.1 (LSU, 2024) or *Paroedura* Ppicta_v3.0 ("Squalomix Extra", 2025) was found — [search: rAnoCar3.1](https://genomes.jbrowse.org/accession/GCF_035594765.1); [Hara et al. 2018 (v1)](https://pmc.ncbi.nlm.nih.gov/articles/PMC5901865).
- Ensembl "beta" (new site) gene sets were not queried. Ensembl BUSCO values were not computed.

---

## 4. Practical TOGA2 suitability (GFF3 checks)

### Takeaway
All candidate RefSeq GFF3s pass TOGA2's hard frame filter almost entirely: 0–76 coding transcripts have a CDS length that is not a multiple of 3 (≤0.12%). The issue that matters is how Gnomon encodes indel corrections. A corrected model is split around the erroneous base, which leaves a 1–2 bp "CDS intron". TOGA2 `prepare-input` soft-flags such introns (CDS intron <30 bp). The counts of affected models range from 100 (*Hemicordylus*) to 1,187 (*Lacerta agilis*).

### Cited Findings
- TOGA2 `prepare-input` filters: hard = non-coding, out-of-frame; soft = internal exon <3 bp, CDS intron <30 bp, NMD, isoforms <0.8 of the longest CDS. Soft filters never remove a whole gene (v2.0.11). In `run`, out-of-frame references become N (`filter_ref_bed.py:219-221`) — local skill notes `/home/user/knowlege/.claude/skills/toga2/references/scale-squamates.md` and `pitfalls.md` (digest of hillerlab/TOGA2 v2.0.12).
- **[computed]** from RefSeq `genomic.gff.gz`:

| Annotation | Coding tx with CDS len %3 ≠ 0 | Tx with a CDS intron <30 bp | Tx with internal exon <3 bp | Partial tx | "unclassified translation discrepancy" CDS | PC genes not on NC_ |
|---|---|---|---|---|---|---|
| *A. carolinensis* | 55 (44 genes) | 130 | 3 | 159 | 124 (+102 "annotated by transcript or proteomic data") | 5,108 |
| *A. sagrei* | 2 | 250 | 8 | 61 | 250 | 14 |
| *Pogona* | 8 | 202 | 3 | 40 | 202 | 4 |
| *S. occidentalis* | 76 | 188 | 32 | 219 | 188 | all (scaffold-level) |
| *P. muralis* | 9 | 250 | 9 | 68 | 250 | 30 |
| *P. raffonei* | 0 | 150 | 7 | 109 | 150 | 1 |
| *P. cretensis* (VGL) | 2 | 269 | 2 | **1,791** | 0 (275 "low-quality sequence region") | 32 |
| *Zootoca* | 1 | 152 | 8 | 40 | 151 | 26 |
| *L. agilis* | 7 | **1,187** | 35 | 166 | 1,187 | 2 |
| *Rhineura* | 4 | 207 | 3 | 126 | 207 | 32 |
| *Tiliqua* | 14 | 173 | 16 | 114 | 173 | 130 |
| *Hemicordylus* | 0 | 100 | 2 | 67 | 100 | 12 |
| *Eublepharis* | 8 | 193 | 9 | 75 | 193 | 8 |
| *Paroedura* | 1 | 287 | 4 | 24 | 287 | 198 |
| *Heteronotia* | 36 | 657 | 14 | 381 | 657 | 443 |
| *Heloderma* | 0 | 193 | 9 | 43 | 193 | 0 |
| *Elgaria* | 0 | 180 | 5 | 99 | 180 | 0 |

### Inferences
- The number of short-intron transcripts is almost the same as the number of Gnomon "translation discrepancy" corrections. These are genes whose reference genome carries an indel. TOGA2 keeps such genes (soft filter), but CESAR will align the reference exon structure across a fake 1–2 bp intron. The effect is small for HiFi references (100–290 genes) and noticeable for *L. agilis* (about 1,190 genes, roughly 6%).
- The VGL/EGAPx-style *Podarcis* annotations have about 25 times more partial models than NCBI's own *P. muralis* run. Prefer NCBI-run *P. muralis* or *Zootoca* over the VGL-provided *Podarcis* sets as references.

### Gaps
- `prepare-input` was not actually run, so the exact N/soft-filter counts in TOGA2 are unverified. The numbers above are GFF-level proxies.

---

## 5. Ranked shortlist per clade

### Takeaway
Recommended references, best first:
- **Iguania:** *Pogona vitticeps* PviZW2.1 and *Anolis carolinensis* rAnoCar3.1. Use both: Acrodonta plus Pleurodonta.
- **Lacertoidea:** *Zootoca vivipara* rZooViv2.hap1.1, then *Podarcis muralis* rPodMur119.hap1.1 and *P. raffonei*. Add *Rhineura* for amphisbaenians.
- **Scincoidea:** *Hemicordylus capensis*, not *Tiliqua*, as the primary reference.
- **Gekkota:** *Paroedura picta* Ppicta_v3.0, then *Eublepharis macularius*.
- **Anguimorpha:** *Heloderma suspectum* 16-S_ref, then *Elgaria*.
- **Dibamia:** none.

This changes the earlier tentative list in two places: *Hemicordylus* replaces *Tiliqua*, and *Paroedura* replaces *Eublepharis* as the first Gekkota choice.

### Cited Findings (evidence that drives the rank; all from Tables A, B and §4 above)
- **Iguania**
  - *Pogona*: contig N50 134 Mb; 98.1% fully supported; 0.9% ab initio; 40 partial; 9.66 G same-species reads; BUSCO M 1.5.
  - *A. carolinensis*: 98.5% fully supported; 0.8% ab initio; 9.25 G reads from 148 samples; BUSCO M 2.2; contig N50 26 Mb; 25% of genes on unplaced microchromosome scaffolds.
  - *A. sagrei*: third choice; trio maternal haplotype; 96.0% fully supported.
  - Excluded: *S. occidentalis* v1 (haplotype duplication) and *S. undulatus* (contig N50 75 kb, 1,305 corrections).
- **Lacertoidea**
  - *Zootoca*: contig N50 36 Mb; 97.1% fully supported; 1.3% ab initio; 40 partial; 5.68 G reads plus 28 long-read runs (the only lacertid with long-read RNA evidence); EGAP 10.6.
  - *P. muralis*: 8.76 G reads from 83 samples; 96.2% fully supported; 68 partial; but contig N50 only 3.2 Mb.
  - *P. raffonei*: best contiguity (contig N50 61 Mb, 57 contigs), but no same-species RNA-seq.
  - *L. agilis*: CLR assembly with 1,267 corrected CDSs and mostly cross-species RNA-seq; rank below the others.
  - *Rhineura* is the only amphisbaenian (95.9% fully supported, but a single blood RNA-seq sample).
  - Teiidae has only the Ensembl *Salvator* HLtupMer3 set (14,267 / 30,893 proteins contain X), which is unsuitable.
- **Scincoidea**
  - *Hemicordylus* (Cordylidae): contig N50 161 Mb; 97.4% fully supported; 1.5% ab initio; BUSCO 98.0 / M 1.6; pooled multi-tissue RNA-seq.
  - *Tiliqua* (Scincidae): 84.9% fully supported; 9.1% ab initio; BUSCO 94.4 / M 4.8; one heart sample.
- **Gekkota**
  - *Paroedura* (Gekkonidae): 97.5% fully supported; 1.4% ab initio; 24 partial; 16 same-species samples; EGAP 10.5.
  - *Eublepharis* (Eublepharidae): contig N50 80 Mb and BUSCO 98.2, but 90.2% fully supported and 5.9% ab initio (33%-aligned RNA-seq).
  - *Heteronotia*: cross-species RNA-seq, 743 corrections, 381 partial.
  - *Euleptes* (Sphaerodactylidae): 76.8% fully supported, cross-species evidence only.
  - *Sphaerodactylus*: Illumina assembly, BUSCO 92.2.
  - *G. japonicus*: fragmented, EGAP 6.5.
- **Anguimorpha**
  - *Heloderma*: T2T-like (19 scaffolds and 20 contigs); 95.0% fully supported; 43 partial; 31.7 M long RNA reads; EGAP 10.6; but short-read RNA-seq from blood only.
  - *Elgaria* (Anguidae): 88.8% fully supported; 6.4% ab initio; mixed-species RNA-seq; BUSCO 98.2.
  - *Varanus komodoensis*: scaffold-level, AR100 (2021).

### Inferences
- If the reference budget is one per clade, use *Pogona* or *Anolis*, *Zootoca*, *Hemicordylus*, *Paroedura* and *Heloderma*. If two per clade are possible, add the second-ranked species, which split deep within-clade nodes: Acrodonta/Pleurodonta, Lacertidae/Amphisbaenia, Cordylidae/Scincidae, Gekkonidae/Eublepharidae, and Helodermatidae/Anguidae.
- For a lacertid query such as *Darevskia*, *Zootoca* and *Podarcis muralis* are equally close lacertines. *Zootoca* has the better contiguity and long-read evidence. *P. muralis* has the deeper short-read RNA-seq. Using both through TOGA2 `integrate` is cheap.
- Hemicordylus' 3.4 transcripts per gene and *Anolis*' unnamed NW microchromosomes are not obstacles for TOGA2. Run `prepare-input` with default isoform filtering.

### Gaps
- Within-clade divergence times (e.g., Cordylidae vs Scincidae, Acrodonta vs Pleurodonta, Gekkonidae vs Eublepharidae) were not sourced in this pass.
- Whether NCBI will re-annotate *Tiliqua*, the purged *S. occidentalis* rSceOcc1.1, or the VGL *Podarcis* sets is unknown.
- No lizard annotation has independent validation (OMArk, manual curation or proteomics), so the ranking rests on NCBI-internal evidence metrics.
