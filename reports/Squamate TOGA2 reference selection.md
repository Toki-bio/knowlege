# Evidence metrics pick fourteen squamate TOGA2 references

As of 10 December 2026, about a dozen squamate genomes have gene annotations that are high quality on the evidence, not just on BUSCO. All of them are NCBI RefSeq runs from NCBI's own pipeline (EGAP/Gnomon). In each, 95–98.5% of models are fully supported by transcript or protein alignments, 1–3% of coding sequences rely on more than 5% ab initio sequence, there are few partial models, the RNA-seq came from the same species, and the assembly is HiFi- or ONT-era with only 150–330 frameshift-corrected models. The lizards that pass are *Pogona vitticeps*, *Anolis carolinensis*, *Zootoca vivipara*, *Podarcis muralis*, *Hemicordylus capensis*, *Paroedura picta* and *Heloderma suspectum*. The snakes that pass are *Pantherophis guttatus* and *Python bivittatus*, with *Pseudonaja textilis* and *Crotalus tigris* acceptable for their families despite assembly caveats. BUSCO barely separates good from bad here. *Euleptes* scores 97.6% complete with only 76.8% of its models fully supported, while *Tiliqua*, the only chromosome-level RefSeq skink, has 84.9% fully supported and 9.1% ab initio models because it had a single heart RNA-seq sample. These results revise the earlier tentative choices in several ways, chiefly: *Hemicordylus* replaces *Tiliqua* for Scincoidea, *Zootoca* becomes the first lacertid ahead of *P. muralis*, *Lacerta agilis* drops out of the core panel, and *Paroedura* replaces *Eublepharis* as the first gekkotan. For more than 100 query genomes, the recommended path is direct projection from RefSeq references. Do not chain through human or chicken. Each query runs against its 2–3 nearest references, and the results are merged with TOGA2 `integrate`. Human gene symbols are applied as a naming layer, not as gene models. That design needs about 360 chain sets for 120 queries rather than the 1,680 an all-against-all design over the 14 core references would need. It still has to pass a distance-ladder pilot, because no TOGA version has been validated on a lepidosaur and cross-clade squamate pairs probably exceed the ~0.6 substitutions per neutral site that TOGA was validated for.

## BUSCO is flat, but evidence and indel corrections separate annotations sharply

Every modern lizard RefSeq annotation sits at 97–98.5% complete on sauropsida_odb10, so ranking by BUSCO is close to random. The NCBI annotation reports contain more useful numbers, but they are rarely read:
- the share of mRNAs fully supported by evidence along their whole length;
- the share of CDSs with more than 5% ab initio sequence;
- the count of partial models;
- the count of CDSs with "major corrections", where Gnomon patched an indel in the genome so that the protein translates.

The last number is a direct readout of base-level assembly error. It is high in CLR- or Illumina-era assemblies: 743–1,305 in *L. agilis*, *Sceloporus undulatus*, *Sphaerodactylus*, *Heteronotia* and *Gekko japonicus*. It is low in HiFi assemblies: 147–333 ([NCBI annotation reports, e.g. *P. muralis* RS_2025_12](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Podarcis_muralis/GCF_964188315.1-RS_2025_12.html)).

Two numbers that look like quality metrics turn out not to be.
- **Swiss-Prot coverage.** The count of genes with a Swiss-Prot hit covering ≥95% of the query falls between 11.2k and 12.5k in every modern lizard set.
- **Transcripts per gene.** This ranges from 1.3 to 3.4 and mainly reflects RNA-seq depth.

The same pattern holds in snakes, at a lower baseline. The best snakes miss 2.3–3.2% of BUSCOs (*Python* 2.3, *Candoia* 2.6, *Pantherophis* 3.2), against 1.5–2.2% in the best lizards. Roughly 0.5–1 point of that gap is plausibly real snake gene loss; Peng et al. report 156 coding genes lost across snakes ([Peng et al. 2023, *Cell*](https://doi.org/10.1016/j.cell.2023.05.030)). Most of the further spread among colubroids tracks indel-prone assemblies and thin RNA-seq ([NCBI Datasets, Serpentes RefSeq](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8570/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200)). Snake annotations should therefore be benchmarked against *Python*, *Candoia* and *Pantherophis*, not against lizards.

The indel-correction count matters for TOGA2 more than for any BUSCO-based judgment. Gnomon encodes a corrected base by splitting the CDS around it, which leaves a 1–2 bp "intron" in the GFF3. TOGA2 `prepare-input` treats a CDS intron shorter than 30 bp as a soft filter. A soft filter never removes a whole gene, so the gene is kept and CESAR then aligns across a fake intron ([TOGA2 v2.0.12 source, `toga2.py:1465-1600`](https://github.com/hillerlab/TOGA2)). Counts of affected transcripts, from the RefSeq GFF3 files:
- *Hemicordylus*: 100;
- *Pogona*: 202;
- *Paroedura*: 287;
- *Heteronotia*: 657;
- *L. agilis*: 1,187, about 6% of its genes.

The annotation-level metrics are summarised below. Assembly metrics come from the NCBI Datasets reports ([lizards](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8509/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200); [snakes](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8570/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200)).

| Species | Fully supported | >5% ab initio | Partial | Corrected (LQ) CDS | Same-species RNA evidence | Long-read RNA | BUSCO C / M | Contig N50 |
|---|---|---|---|---|---|---|---|---|
| *A. carolinensis* | **98.5%** | 0.8% | 159 | 193 | 9.25 G reads, 148 samples | none | 97.4 / 2.2 | 26 Mb |
| *Pogona vitticeps* | **98.1%** | 0.9% | 40 | 306 | 9.66 G, 94 samples | none | 98.0 / 1.5 | 134 Mb |
| *Paroedura picta* | 97.5% | 1.4% | 24 | 333 | 1.82 G, 16 samples | none | 97.6 / 1.8 | 52.5 Mb |
| *Hemicordylus capensis* | 97.4% | 1.5% | 67 | 147 | 0.95 G, pooled multi-tissue | none | 98.0 / 1.6 | **161 Mb** |
| *Zootoca vivipara* | 97.1% | 1.3% | 40 | 202 | 5.68 G, 55 samples | **28 runs, 18.4 M reads** | 97.7 / 1.7 | 36 Mb |
| *P. raffonei* | 96.4% | 2.0% | 109 | 198 | cross-species only | none | 98.1 / 1.6 | 61 Mb |
| *P. muralis* | 96.2% | 1.8% | 68 | 333 | 8.76 G, 83 samples | none | 97.7 / 1.7 | 3.2 Mb |
| *Rhineura floridana* | 95.9% | 2.4% | 126 | 288 | 1 blood sample | none | 97.5 / 2.0 | 18 Mb |
| *Heloderma suspectum* | 95.0% | 3.0% | 43 | 303 | 6 blood samples | **4 runs, 31.7 M reads** | 97.5 / 1.7 | 317 Mb (T2T-like) |
| *Eublepharis macularius* | 90.2% | 5.9% | 75 | 260 | 0.58 G, 33% aligned | none | 98.2 / 1.5 | 80 Mb |
| *Elgaria m. webbii* | 88.8% | 6.4% | 99 | 268 | mixed anguids | none | 98.2 / 1.6 | 86 Mb |
| *Tiliqua scincoides* | **84.9%** | **9.1%** | 114 | 250 | 1 heart sample | none | **94.4 / 4.8** | 33 Mb |
| *Euleptes europaea* | **76.8%** | **13.9%** | 180 | 410 | cross-species only | none | 97.6 / 2.0 | 27 Mb |
| *Pantherophis guttatus* | 96.6% | 1,032 tx | 54 | **152** | 44 samples | **4 runs, 36.7 M reads** | 96.3 / 3.2 | **149 Mb** |
| *Python bivittatus* | 94.8% | 1,045 tx | 60 | 273 | 78 samples, 3.29 G | none | **97.0 / 2.3** | 57 Mb (contig-level) |
| *Pseudonaja textilis* | 96.7% | 719 tx | 96 | 836 | 51 pooled elapid samples | 3 runs | 94.7 / 4.5 | 7.1 Mb |
| *Crotalus tigris* | 97.4% | 716 tx | 329 | 204 | 7 (6 venom gland) | none | 95.8 / 3.6 | 2.1 Mb |
| *Notechis scutatus* | 96.3% | 752 tx | 94 | **1,270** | pooled elapid | — | 94.1 / 5.1 | 9.4 Mb |
| *Crotalus viridis* | report not served | – | 402 CDS | **1,398** | – | – | 94.1 / **5.5 dup** | 2.6 Mb |

Per-species evidence comes from the NCBI annotation reports for [*Anolis*](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Anolis_carolinensis/GCF_035594765.1-RS_2024_02.html), [*Pogona*](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Pogona_vitticeps/GCF_051106095.1-RS_2025_12.html), [*Paroedura*](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Paroedura_picta/GCF_049243985.1-RS_2025_09.html), [*Hemicordylus*](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Hemicordylus_capensis/GCF_027244095.1-RS_2023_01.html), [*Zootoca*](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Zootoca_vivipara/GCF_965207765.1-RS_2026_09.html), [*Heloderma*](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Heloderma_suspectum/GCF_057233095.1-RS_2026_06.html), [*Tiliqua*](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Tiliqua_scincoides/GCF_035046505.1-RS_2024_07.html), [*Pantherophis*](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Pantherophis_guttatus/GCF_059756535.1-RS_2026_08.html), [*Python*](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Python_bivittatus/GCF_059951505.1-RS_2026_09.html), [*Pseudonaja*](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Pseudonaja_textilis/GCF_049901715.1-RS_2026_08.html), [*C. tigris*](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Crotalus_tigris/100) and [*Notechis*](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Notechis_scutatus/GCF_049901735.1-RS_2026_08.html).

Notes on the table:
- Snake ab initio values are counts of transcripts, not percentages.
- Partial and corrected counts for *C. viridis*, and all of the short-intron counts, are my own counts from the RefSeq GFF3 files.
- No NCBI report gives BUSCO odb12, OMArk or assembly QV for any squamate. These rankings therefore rest on NCBI-internal evidence and should be confirmed with OMArk and compleasm before production.

None of the 2026 annotations used Iso-Seq-style long-read RNA except *Zootoca*, *Heloderma*, *Pantherophis*, *Erythrolamprus* and the pooled elapid set. Even the best squamate annotations are therefore mostly short-read Gnomon models. No curated Iso-Seq re-annotation of *Anolis* rAnoCar3.1 was found.

## The ranked reference panel spans seven lizard and four snake lineages

The tables below list references per clade, best first. "Core" means the reference belongs in the production panel. "Second" means it is used as the in-clade second reference or as a gap-filler. Accessions and release names are as of 2026-12-10.

**Iguania** (crown about 109 My, *Anolis*–*Pogona* ([TimeTree](https://timetree.org/api/pairwise/28377/103695)))

| Rank | Reference | Accession, release | Why | Caveats |
|---|---|---|---|---|
| 1 (core) | *Pogona vitticeps* (Acrodonta) | GCF_051106095.1 PviZW2.1, RS_2025_12 | 98.1% fully supported, 0.9% ab initio, 40 partial, contig N50 134 Mb, female ZW | gonad-heavy RNA-seq (62 of 94 samples) |
| 2 (core) | *Anolis carolinensis* (Pleurodonta) | GCF_035594765.1 rAnoCar3.1.pri, RS_2024_02 | best evidence of any squamate: 98.5% fully supported, 148 samples | 25% of genes on 88 unplaced NW_ scaffolds (likely microchromosomes); 55 coding transcripts out of frame (hard-filtered) |
| 3 | *Anolis sagrei* | GCF_037176765.1 rAnoSag1.mat, RS_2024_08 | trio-phased HiFi, 96.0% fully supported | redundant with *A. carolinensis* |
| Watch | *Sceloporus occidentalis* rSceOcc1.1 | GCA_023333645.2 (released 2026-11-30) | purged 1.89 Gb assembly; would fill Phrynosomatidae | not yet annotated |

**Lacertoidea, including amphisbaenians** (crown about 154 My; Lacertidae–Amphisbaenia about 135 My)

| Rank | Reference | Accession, release | Why | Caveats |
|---|---|---|---|---|
| 1 (core) | *Zootoca vivipara* | GCF_965207765.1 rZooViv2.hap1.1, RS_2026_09 | 97.1% fully supported, 1.3% ab initio, 40 partial, 202 corrections, the only lacertid with long-read RNA, newest EGAP 10.6, contig N50 36 Mb | male, so no W genes; RNA-seq is mostly oviduct (48 of 55) |
| 2 (core) | *Podarcis muralis* | GCF_964188315.1 rPodMur119.hap1.1, RS_2025_12 | deepest lacertid short-read RNA-seq (8.76 G, 83 samples, many tissues); 96.2% fully supported | contig N50 only 3.2 Mb |
| 2-alt | *Podarcis raffonei* | GCF_027172205.1 rPodRaf1.pri, RS_2023_02 | best lacertid contiguity (57 contigs) | RNA-seq from other *Podarcis* only |
| 3 (core, provisional) | *Rhineura floridana* (Amphisbaenia) | GCF_030035675.1 rRhiFlo1.hap2, RS_2023_12 | the only amphisbaenian annotation; 95.9% fully supported | a single blood RNA-seq sample |
| Demoted | *Lacerta agilis* | GCF_009819535.1 rLacAgi1.pri, AR100 (2020) | BUSCO 97.6 looks fine | CLR assembly; 1,267 corrected CDSs; 1,026 proteins containing X; only 46 M reads from its own species; 92.5% fully supported |

**Scincoidea** (Scincoidea–Lacertoidea split about 180 My)

| Rank | Reference | Accession, release | Why | Caveats |
|---|---|---|---|---|
| 1 (core) | *Hemicordylus capensis* (Cordylidae) | GCF_027244095.1 rHemCap1.1.pri, RS_2023_01 evidence / RS_2023_02 update | 97.4% fully supported, 1.5% ab initio, only 100 short-intron transcripts, contig N50 161 Mb | cordylid, not a skink; 2.9–3.4 transcripts per gene (TOGA2's isoform filter trims these harmlessly) |
| 2 (gap-filler, low priority) | *Tiliqua scincoides* (Scincidae) | GCF_035046505.1 rTilSci1.hap2, RS_2024_07 | the only chromosome-level skink | 84.9% fully supported, 9.1% ab initio, BUSCO 94.4 / M 4.8, one heart sample; its 9,971 pseudogenes are mostly 5S rRNA, not protein-coding |

**Gekkota** (crown about 115 My; Gekkota versus other squamates about 200 My)

| Rank | Reference | Accession, release | Why | Caveats |
|---|---|---|---|---|
| 1 (core) | *Paroedura picta* (Gekkonidae) | GCF_049243985.1 Ppicta_v3.0, RS_2025_09 | 97.5% fully supported, 1.4% ab initio, 24 partial (the lowest of any lizard), 16 same-species samples | 198 genes off chromosome-level sequences; no assembly paper |
| 2 (core) | *Eublepharis macularius* (Eublepharidae) | GCF_028583425.1 MPM_Emac_v1.0, RS_2023_03 | contig N50 80 Mb, BUSCO 98.2, splits the gekkotan crown | 90.2% fully supported, 5.9% ab initio, RNA-seq only 33% aligned ([report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Eublepharis_macularius/GCF_028583425.1-RS_2023_03.html)) |
| Non-RefSeq option | *Gekko gecko*, Ensembl rapid release 2023_09 | GCA_029375565.1 | the only gene set for Gekko | scaffold-level assembly; 89.8% of proteins start with Met |

**Anguimorpha** (crown about 124 My)

| Rank | Reference | Accession, release | Why | Caveats |
|---|---|---|---|---|
| 1 (core) | *Heloderma suspectum* | GCF_057233095.1 16-S_ref, RS_2026_06 | 20 contigs on 19 scaffolds, 43 partial, 31.7 M long RNA reads, EGAP 10.6 | short-read RNA-seq from blood only; 95.0% fully supported |
| 2 (core) | *Elgaria multicarinata webbii* (Anguidae) | GCF_023053635.1 rElgMul1.1.pri, RS_2024_02 | HiFi chromosomes, BUSCO 98.2 | 88.8% fully supported, 6.4% ab initio, mixed-species RNA-seq |
| Avoid | *Varanus komodoensis* | GCF_004798865.1, AR100 (2021) | – | scaffold-level, contig N50 0.19 Mb |

**Serpentes** (Henophidia–Caenophidia about 76 My; Colubridae–Elapidae about 46 My)

| Rank | Reference | Accession, release | Why | Caveats |
|---|---|---|---|---|
| 1 (core) | *Pantherophis guttatus* (Colubrinae; best caenophidian) | GCF_059756535.1, RS_2026_08 | contig N50 149 Mb, 83 contigs, 152 LQ, 96.6% fully supported, long-read RNA | no venom-gland RNA; male |
| 2 (core) | *Python bivittatus* (Henophidia) | GCF_059951505.1 Pbiv_v1, RS_2026_09 | best snake BUSCO (97.0 / M 2.3); 78 same-species samples | contig-level (98 contigs, ONT), which does not matter for chains |
| 3 (core) | *Pseudonaja textilis* (Elapidae) | GCF_049901715.1 rPseTex1.2, RS_2026_08 | 96.7% fully supported; venom-gland RNA-seq | 836 LQ (ONT indels remain in the genome); RNA-seq pooled across elapids |
| 4 (core) | *Crotalus tigris* (Viperidae: Crotalinae) | GCF_016545835.1, AR100 (2021) | 97.4% fully supported, 204 LQ | contig-level, contig N50 2.1 Mb, EGAP 8.5 |
| 4-alt | *Crotalus viridis* | GCF_059756665.1 UTA_croVir_4.1, RS_2026_11 | chromosome-level, EGAP 10.6 | 5.5% duplicated BUSCOs, 1,398 LQ; report not retrievable |
| 5 (optional) | *Thamnophis sirtalis* (Natricinae) | GCF_051295495.1 rThaSir2_p1.2, RS_2026_08 | Revio assembly, BUSCO 95.7 | 892 LQ; scaffold-level |
| 6 (optional) | *Candoia aspera* (Boidae s.l.) | GCF_035149785.1 rCanAsp1.hap2, RS_2024_02 | HiFi chromosomes, BUSCO 96.9 | RNA-seq almost all from *Boa*, 53% aligned |
| 7 (provisional) | *Rhinotyphlops lalandei* (Scolecophidia) | GCA_057127545.1 rRhiLal1.hap1, VGL EGAPx 0.5.2, GenBank only | the only blind-snake annotation | no BUSCO; 1.23 transcripts per gene; 575 low-quality proteins |
| 8 (optional) | *Vipera berus* (Viperinae) | GCF_964194415.1, EGAPx 0.4.1-alpha | chromosome-level, BUSCO 94.7 | no evidence report; EGAPx flags 18–19% of mRNAs `partial=true` because UTR ends are open, not because the CDS is truncated |

Snake metrics and accessions are from the NCBI reports and Datasets queries cited above and from the per-accession Datasets reports ([*Rhinotyphlops*](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/accession/GCA_057127545.1/dataset_report)). Pairwise ages are TimeTree estimates retrieved on 2026-12-10.

**Dibamia** has no annotated genome of any kind. It joins Teiidae and Gymnophthalmidae, Varanidae, Phrynosomatidae and most snake families in the coverage gap described in the next section.

Venom loci need separate handling in every snake reference. RefSeq names toxins by their best BLAST hit, and general pipelines recover only a minority of them: Funannotate annotated 15 of 59 toxins correctly in *Bothrops alternatus*, while ToxCodAn-Genome recovered 82–86% automatically ([Nachtigall et al. 2024](https://pmc.ncbi.nlm.nih.gov/articles/PMC10797961)). Toxin families arise by lineage-specific tandem duplication, so TOGA2 cannot project them as 1:1 orthologs. Exclude SVMP, SVSP, PLA2G2, CTL/snaclec, 3FTx, myotoxin, CRISP and Kunitz families from 1:1 analyses, and run ToxCodAn-Genome per target where venom matters.

## A do-not-use list and the clades nobody has annotated

Several annotations look acceptable on BUSCO but would do damage as references. In most cases the reason is the assembly, not the annotation pipeline. The first two rows have outright structural defects. The remaining rows have weak or no same-species evidence, or come from outdated pipelines.

| Annotation | Problem | Evidence |
|---|---|---|
| *Sceloporus occidentalis* GCF_023333645.1 (RS_2026_10) | the primary assembly keeps both haplotypes: 2.86 Gb, 35,071 genes, 51.6% duplicated BUSCOs, 72% LOC genes | [report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Sceloporus_occidentalis/GCF_023333645.1-RS_2026_10.html); [Datasets](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/accession/GCA_023333645.2,GCA_023333645.1/dataset_report) |
| *Sceloporus undulatus* GCF_019175285.1 | contig N50 75 kb; 1,305 corrected CDSs; RNA-seq mostly liver | Datasets / AR100 report |
| *Gekko japonicus* GCF_001447785.1 | contig N50 30 kb; EGAP 6.5 (2016); 68.5% fully supported; 2,465 partial | Datasets |
| *Sphaerodactylus townsendi*, *Heteronotia binoei*, *Euleptes europaea* | Illumina or cross-species evidence; 743–1,051 corrections or 76.8% fully supported | NCBI reports |
| Nine VGL-provided *Podarcis* (EGAPx 0.4.1-alpha) | in *P. cretensis*, 1,791 partial transcripts versus 68 in NCBI's own *P. muralis* run; no report page | RefSeq GFF3 (my own count) |
| *Varanus komodoensis* GCF_004798865.1 | scaffold-level, AR100 | Datasets |
| All Ensembl lizard gene sets (*Anolis* AnoCar2.0, *P. muralis* PodMur_1.0, *Pogona* pvi1.1, *Salvator*, *Varanus*, and the rapid-release *Lacerta*/*Rhineura*/*Zootoca* sets) | built on older assemblies or projected; only 77–90% of proteins start with Met; in *Salvator*, 14,267 of 30,893 proteins contain X | [Ensembl rapid release](https://ftp.ensembl.org/pub/rapid-release/species/); [Ensembl REST](https://rest.ensembl.org/info/assembly/anolis_carolinensis?content-type=application/json) |
| Community *Pogona* (Patel 2025), *P. lilfordi* (CNAG) | BUSCO 87.7% with 17,237 models; 25,663 genes (inflated) | [PMC12360841](https://pmc.ncbi.nlm.nih.gov/articles/PMC12360841/); [PMC10214862](https://pmc.ncbi.nlm.nih.gov/articles/PMC10214862) |
| *Protobothrops mucrosquamatus* AR101 | contig N50 22 kb, 66% fully supported, 3,409 partial | [report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Protobothrops_mucrosquamatus/101) |
| *Pituophis catenifer annectens*, *Thamnophis elegans* | BUSCO 89.8 / M 9.4 from 0.24 G reads; CLR assembly with 1,967 LQ | [Pituophis report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Pituophis_catenifer_annectens/GCF_029215685.1-RS_2025_01.html); [T. elegans report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Thamnophis_elegans/100) |
| *Naja naja* Ensembl / Genentech | contig N50 0.30 Mb, 2020 genebuild | [Ensembl REST](https://rest.ensembl.org/info/genomes/naja_naja?content-type=application/json) |
| *Crotalus adamanteus* Funannotate | 34,471 genes (inflated), only 58.5% match Ensembl reptile proteins; valuable only for curated toxins | [Nachtigall et al. 2025, MBE](https://academic.oup.com/mbe/article/42/4/msaf058/8085010) |

**Lizard clades with no usable reference:**
- **Dibamia:** nothing.
- **Teiidae and Gymnophthalmidae:** only the gap-ridden Ensembl *Salvator* set exists, so the Lacertoidea crown (about 154 My) has no teiioid reference.
- **Scincidae:** only the weak *Tiliqua*.
- **Sphaerodactylidae:** only weak sets.
- **Varanidae and Phrynosomatidae:** no reference until NCBI annotates rSceOcc1.1 or a new *Varanus*.

**Snake families with no annotated genome:** Acrochordidae, Xenodermidae, Pareidae, Homalopsidae, Lamprophiidae/Atractaspididae, Uropeltidae, Aniliidae, Tropidophiidae, Leptotyphlopidae and Anomalepididae. Their assemblies, where any exist, are Illumina drafts with contig N50 under 10 kb ([NCBI Datasets, Serpentes GenBank](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8570/dataset_report?filters.assembly_source=genbank&filters.assembly_level=scaffold&page_size=1000)).

**Watch list.** These could replace current choices once each has a RefSeq annotation or passes a local OMArk/compleasm check:
- *Ophiophagus hannah* FG v3.1 (65 contigs, contig N50 213 Mb; annotation method unstated);
- *Liasis olivaceus* EGAPx (contig N50 65 Mb);
- *Crotalus adamanteus* (QV 42.8–44.4);
- *Bothrops pictus* rBotPic1 (unannotated HiFi assembly).

For the gap clades, the better investment is probably a new evidence-based annotation (EGAPx with project RNA-seq) on the best existing assembly, rather than a TOGA-built "hub". This is an inference from the Hiller lab's statement that "investing in generating highly accurate annotations for the reference species" pays most ([TOGA2 preprint](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)).

## Direct nearest-k projection beats chaining through human or chicken

Distance sets the design. TOGA1 was validated to about 0.55–0.6 substitutions per neutral site (sps). Ortholog yield falls with neutral distance more than with time. At about 0.8–1 sps (human to marsupials and monotremes), the authors call human "not a powerful reference" and recommend a closer one ([Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)). Squamate 4-fold-site rates are close to mammal rates: 0.00076 versus 0.0008 substitutions per site per My ([Perry et al. 2018](https://pmc.ncbi.nlm.nih.gov/articles/PMC6110522/)).

Mapping TimeTree ages onto the mammalian calibration gives rough distances by split. These are extrapolations; no squamate neutral-distance matrix exists.

| Split | Age | Approx. distance |
|---|---|---|
| Gekkota versus other squamates | ~200 My | ~1.1 sps |
| Scincoidea–Lacertoidea | ~180 My | ~1.0 sps |
| Toxicofera splits | ~160 My | ~0.8 sps |
| Lacertoidea crown | 154 My | ~0.75 sps |
| Anguimorpha crown | 124 My | ~0.6 sps |
| Gekkota and Iguania crowns | 109–115 My | ~0.55 sps |
| *Python*–colubroids | 76 My | ~0.4 sps |

Field evidence fits this picture. A user projecting *Anolis* onto *Varanus* saw 37% of projections discarded, above TOGA2's mammal-calibrated 33% sanity threshold ([TOGA2 issue #28](https://github.com/hillerlab/TOGA2/issues/28)).

Two conclusions follow. First, every query needs an in-clade reference, and the deep clades (Lacertoidea, Gekkota, Anguimorpha, Serpentes) need two. Second, cross-clade references are gap-fillers, not primary sources. This mirrors the Hiller lab's own practice: one reference per deep lineage, chosen for annotation quality, plus an extra reference for fast or deep sublineages such as mandarinfish for Syngnathiformes. Where a lineage had no reference (mudskipper), RefSeq beat TOGA2 by 56 genes ([TOGA2 preprint](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)).

### Chaining through human or chicken is rejected

Chaining means projecting human or chicken onto each squamate reference and then projecting that onto the queries. The first leg is 281–319 My (human or chicken to *Anolis* per TimeTree), deeper than the monotreme case where TOGA1 averaged only 10,238 orthologs. Because "the reference annotation's BUSCO completeness provides an upper bound" for every query ([Kirilenko et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10193443/)), each squamate reference would be capped well below its RefSeq gene set.

Chaining also has four further costs:
- it would drop squamate-specific genes and UTRs;
- errors would compound between legs;
- paralogs would be named after human co-orthologs;
- lineage-specific genes are lost by construction ([TOGA2 preprint](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)).

The user's *Sicista* chain worked because its first leg (human to *Sicista*, about 0.5 sps) lay inside the validated range. Even so, 3,065 out-of-frame and 202 illegal-name projections became N in the second leg (`field-notes-sicista.md` in the local TOGA2 digest). All 16 of the Hiller lab's own references are curated RefSeq, GENCODE or Ensembl annotations, not TOGA output. The one chained form worth testing is a within-squamate "hub", and only for an uncovered subclade and only if a pilot shows it beats direct multi-reference projection.

### Assignment, harmonisation and merging

Running every query against every squamate reference, as the Hiller lab did within mammals and birds, would multiply the dominant cost (chains) by R. Most of the extra pairs would sit beyond 160 My, where the preprint says multi-reference gains stop "except for very divergent query species" ([TOGA2 preprint](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)). The recommended flow:

```
                 RefSeq GFF3 + genome (14 core + up to 5 optional)
                                │
     ┌──────────────────────────┼───────────────────────────┐
     ▼                          ▼                           ▼
 1. Clean reference       2. Name layer               3. Reference QC
  prepare-input,           NCBI gene_orthologs        R×R runs within/adjacent
  isoform table,           (human GeneID 1:1)  ──►    clades; flag genes never
  intronIC profiles        rewrite gene= symbols      intact elsewhere
     │                     (+ optional human→ref
     │                      TOGA2 run, naming only)
     ▼
 4. Assign each query (Q ≥ 100):  primary   = nearest in-clade reference
                                  secondary = second in-clade reference
                                  tertiary  = nearest sister-clade reference
     │            (no in-clade ref within ~120 My → k=3, flag "low confidence")
     ▼
 5. Per query: SpliceAI once ──► chains for k pairs (LASTZ/KegAlign; HAL only if pilot passes)
     ▼
 6. toga2 run × k  (default classifier; -use_ld only if pilot shows benefit)
     ▼
 7. integrate (priority = primary > secondary > tertiary)  ──► annotation per query
     ▼
 8. Per-reference runs + toga2orthogroups ──► orthology / loss / phylogenomics
     ▼
 9. QC table per assembly (compleasm odb12, OMArk, QV, % FI/I BUSCO, % discarded)
```

Concrete assignments under this rule:

| Query group | Primary | Secondary | Tertiary |
|---|---|---|---|
| Lacertid query (e.g. *Darevskia*) | *Zootoca* | *P. muralis* | *Rhineura* or *Hemicordylus* |
| Amphisbaenian or teiioid query | *Rhineura* | *Zootoca* | *Hemicordylus* (flagged low confidence for teiioids) |
| Skink or cordylid query | *Hemicordylus* | *Tiliqua*, low priority | *Zootoca* |
| Gekkonid query | *Paroedura* | *Eublepharis* | nearest available |
| Phrynosomatid query | *Anolis* | *Pogona* | *Heloderma* |
| Agamid or chamaeleonid query | *Pogona* | *Anolis* | *Heloderma* |
| Anguimorph query | *Heloderma* | *Elgaria* | *Pogona* |
| Colubrid query | *Pantherophis* | *T. sirtalis* or *Pseudonaja* | *Python* |
| Elapid query | *Pseudonaja* | *Pantherophis* | *Python* |
| Viperid query | *C. tigris* | *Pantherophis* | *Python* |
| Boid or pythonid query | *Python* | *Candoia* | *Pantherophis* |
| Blind-snake query | *Rhinotyphlops*, provisional | *Python* | *Pantherophis*, flagged |

Gene identifiers must be harmonised before integration, because `integrate` names each merged gene "by concatenating the reference gene names that contribute projections". It lets human-derived names take priority, but "does not infer orthology relationships or gene losses" ([TOGA2 preprint](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)). If one reference calls a gene `LOC117…` and another calls it `SOX9`, the merged names are noise.

`prepare-input` takes the gene name from `gene_id`, `gene_name`, `gene`, `Name` and then `ID`; for NCBI GFF3 that is the `gene=` symbol ([TOGA2 source, `gxf.py:8-53`](https://github.com/hillerlab/TOGA2)). The cleanest fix is therefore applied to the GFF3 before `prepare-input`:
1. Join each RefSeq gene's `Dbxref=GeneID` to human (tax 9606) in NCBI `gene_orthologs.gz`. This is strictly 1:1, built from DIAMOND, exon/flank similarity and microsynteny, and covers about 70% of reptile protein-coding genes ([NCBI Orthologs](https://pmc.ncbi.nlm.nih.gov/articles/PMC12756343/)).
2. Rewrite `gene=` to the human symbol where a 1:1 exists. Keep the RefSeq symbol or `LOC` ID otherwise.
3. Keep a two-way map file.

The remaining ~30% can optionally be named from a single human→reference TOGA2 run per reference. That is R runs, not R×Q, and is used for naming and QC only, never as gene models.

Each reference's own isoform table (gene TAB transcript, no header) must be passed with `-i`. Without it, TOGA2 writes no GENE rows and the classifier's synteny feature counts transcripts instead of genes ([TOGA2 source, `feature_extraction.rs:577-596`](https://github.com/hillerlab/TOGA2)).

`integrate` loses per-reference orthology classes. Orthology, gene loss and phylogenomics should therefore come from the per-reference runs plus `toga2orthogroups`. Reference–reference edges come from the shared human anchor or from the reference×reference runs.

### Cost

Unit counts scale as R `prepare-input` runs, Q SpliceAI runs, k×Q chain sets and TOGA2 runs, and Q integrates. Chains dominate. A mammal LASTZ pair costs about 2,700 CPU-h, while KegAlign on a GPU does human–mouse in under 6 h on one node ([KegAlign](https://pmc.ncbi.nlm.nih.gov/articles/PMC12621372/)). Scaling by genome size gives an unmeasured squamate estimate of roughly 700–1,900 CPU-h per pair (1,200 used below).

| Design (Q = 120 / 250) | Chain pairs | LASTZ CPU-h at 1,200 per pair |
|---|---|---|
| All-vs-all, 14 core references | 1,680 / 3,500 | ~2.0 M / ~4.2 M |
| Nearest-k, k = 3 (recommended) | 360 / 750 | ~0.43 M / ~0.9 M |
| Nearest-k, k = 2 | 240 / 500 | ~0.29 M / ~0.6 M |
| + reference QC runs (within or adjacent clades, ~40 pairs) + 14 human→reference naming runs | +~54 | +~65–80 k |
| HAL route (a project Cactus HAL already exists) | one shared Cactus run (~0.7 M core-h for 250 genomes) + k×Q extractions | extraction cost unmeasured |

Chains from a HAL would make all-vs-all affordable, but they are untested for TOGA. TOGA2 has no HAL code. `halLiftover` drops paralogies that coalesce above the pair's most recent common ancestor unless `--coalescenceLimit` is raised, and neither RepeatFiller nor chainCleaner runs. Those paralog chains are exactly what TOGA2's classifier and processed-pseudogene calls rely on (`chains-and-hal.md`; [Cactus docs](https://github.com/ComparativeGenomicsToolkit/cactus/blob/master/doc/progressive.md)). HAL-derived chains should therefore enter production only after a head-to-head pilot.

## A command-level outline consistent with TOGA2 v2.0.12

The commands below follow the pinned TOGA2 v2.0.12 source (`942b45c`). Placeholders are in angle brackets.

**1. Reference preparation, once per reference.**

```bash
# 1a. Download the RefSeq genome FASTA and GFF3 (NCBI Datasets), soft-masked, and make a 2bit.
faToTwoBit REF_genomic.fna REF.2bit

# 1b. Human-symbol layer, applied to the GFF3 before prepare-input.
#     Map GeneID (from Dbxref) -> human symbol via gene_orthologs.gz (other_tax_id 9606).
#     Rewrite the gene= and Name= attributes on gene and mRNA rows; keep LOC/RefSeq symbols when there is no 1:1.
#     Keep REF.rename_map.tsv. Do not introduce '#' (TOGA2 uses it in projection names; '#'-suffixed
#     names became ILLEGAL_NAME in the Sicista run).

# 1c. Prepare the reference.
toga2.py prepare-input --ref_2bit REF.2bit --ref_annot REF.humanNamed.gff --annot_format gff \
    --prefix REF -o REF_input --intronic_cores 8          # use --strip_versions consistently or not at all
# Outputs: REF.toga.transcripts.bed, REF.toga.isoforms.tsv (gene<TAB>tx, no header),
#          REF.toga.U12introns.bed, intronIC-based CESAR2 profiles, rename_map.tsv
```

`prepare-input` hard-filters non-coding and out-of-frame transcripts (55 in *Anolis*, 0–9 in the other core lizards). It soft-flags the Gnomon 1–2 bp correction introns and isoforms shorter than 0.8 of the longest CDS. intronIC must be installed, or the U12 classification and reference-specific profiles are skipped. Those profiles are what the help text recommends for "a distant clade" ([TOGA2 source, `toga2.py:1598-1608`](https://github.com/hillerlab/TOGA2)). Check that the out-of-frame and soft-filter counts per reference match the GFF-level proxies in the first section.

**2. SpliceAI once per query**, started first because it does not depend on references or chains:
`toga2.py spliceai --query_2bit Q.2bit -o sai/Q -s slurm -q <partition> -j 500 --memory_limit 5`.

**3. Chains per assigned pair.** Run make_lastz_chains with reference = target and the preprint parameters: LASTZ K=2400 L=3000 Y=9400 H=2000, then axtChain, RepeatFiller and chainCleaner with minBrokenChainScore 75,000 (preprint l.1497–1504). Use `--aligner kegalign` on GPUs. Output gzipped chains with a `.gz` suffix, integer scores and unique IDs. Plot the score histogram for each distance class before touching `-mcs`/`-minscore` (default 15,000; the wiki advises never going below 1,000).

**4. One run per pair:**

```bash
toga2.py run --ref_2bit REF.2bit --query_2bit Q.2bit --chain_file REF.Q.chain.gz \
  --ref_annotation REF_input/REF.toga.transcripts.bed -i REF_input/REF.toga.isoforms.tsv \
  -u12 REF_input/REF.toga.U12introns.bed --cesar_profile_dir REF_input/<profiles> \
  -sai sai/Q -scm 3 -c slurm -q <partition> --nextflow_config_dir nfconf/ \
  --skip_gene_trees -o runs/REF_vs_Q --project_name REF_vs_Q
```

Leave `-ig` (intron gain) and `-use_ld` off until the pilots decide. Note that the help text misstates the SpliceAI correction-mode default; pass `-scm 3` explicitly. Run many pairs concurrently, but lower Nextflow `queueSize` or use `-c local` inside one allocation per pair, so that 50 runs do not each submit up to 1,000 jobs. Watch `rejected_items.tsv` for EXCEEDS_MEMORY and EXCEEDS_SPACE, which become more frequent with long squamate introns. Add gene trees later with `--resume_from orthology`.

**5. Integrate per query.** Write a JSON with one entry per reference run, each holding `query_bed` (`query_annotation.with_utrs.bed`), `exon_meta` (`meta/exon_meta.tsv.gz`), `reference_isoforms`, `protein_file`, `nucleotide_file` and an explicit `priority` (primary 1, secondary 2, tertiary 3). Then run `toga2.py integrate --ref_data Q.json -o integrated/Q --query_name Q --chrom_sizes Q.sizes`.

Within each overlap cluster, `integrate` keeps the best status among FI, I, PI and UL, and breaks ties by priority. It adds paralog or lost projections only if they bring at least 15 bp and at least 30% novel exon sequence ([TOGA2 source, `integrate.py:1572`](https://github.com/hillerlab/TOGA2)). Downstream orthology goes through `toga2orthogroups` over the per-reference runs.

## Six pilots decide k, chains and the squamate distance limit

None of this has been tested on a lepidosaur. The TOGA2 preprint never mentions squamates, its server holds zero Squamata, and the classifier is TOGA1's unchanged placental-trained model ([TOGA2 preprint](https://www.biorxiv.org/content/10.64898/2026.06.30.735536v1.full.pdf)). The pilots below run before production, in this order. They use the revised references, so each core reference is also tested as a query with RefSeq truth.

| Pilot | Design | Pass criterion / decision |
|---|---|---|
| V1 distance ladder (leave-one-out) | Pairs with RefSeq on both sides: *P. muralis*↔*Zootoca* (43 My, both directions); *Pantherophis*→*Pseudonaja*/*Notechis* (46 My); *Python*→*Pantherophis* and *Python*→*Candoia*; *Pogona*→*Anolis* (109 My); *Paroedura*→*Eublepharis* (115 My); *Heloderma*→*Elgaria* (124 My); *Hemicordylus*→*Tiliqua*; *Zootoca*→*Rhineura* (135 My); *Anolis*→*Python* (162 My); *Zootoca*→*Hemicordylus* (180 My); *Paroedura*→*Pogona* (200 My). Default versus `-use_ld`. | Exon-level and CDS-exact sensitivity and precision against the query's RefSeq; recall of NCBI 1:1 orthologs; FI+I, one2one, PG/PP and discarded fractions plotted against age. This sets the empirical squamate limit. Treat mismatches against weak truth (*Tiliqua*, *Elgaria*) as possible truth errors. |
| V2 chain versus direct | For 2–3 queries: (a) RefSeq reference; (b) human→reference FI/I projections passed through `prepare-input`, then →query; (c) a + b integrated. Record the leg-1 FI/I yield. | Chaining (b) is adopted only if it beats (a). The expected outcome is that it does not; (c) shows whether human-derived supplements add genes. |
| V3 integration-gain curve | 3–4 RefSeq queries integrated with k = 1, 2, 3 and all references. | Pick the k where compleasm sauropsida_odb12 and OMArk gains flatten. Expected k = 2–3. |
| V4 controls | Presence-negative: the 53 squamate-wide unretrieved genes ([Salve et al. 2026](https://www.biorxiv.org/content/10.1101/2025.07.03.663111.full.pdf)) must be L, M or absent everywhere. Presence-positive: BUSCO single-copy genes should be FI/I one2one. Reference self-consistency: reference×reference runs flag genes never intact in any other reference. | Any FI/I call among the 53 points to a paralog or retrogene; inspect it. Genes flagged by the reference runs are annotation errors to drop or fix. |
| V5 LASTZ versus HAL chains | 3–5 pairs at 43–180 My with both chain sources. | Adopt HAL only if FI+I, one2one, PG/PP and loss rates match make_lastz_chains closely. |
| V6 loss audit and QC table | All L/M calls in two close pairs checked with raw reads, both haplotypes and synteny (gene_ortho_flanks). Per-assembly table: compleasm, OMArk, Merqury QV, contig N50, % FI/I of BUSCO genes, % discarded. | Make no loss calls in assemblies that fail QC. Exclude tandem families (OR, V2R, β-keratin, venom, IG/TR) from loss claims. In the *Sicista* run, most raw L/M calls were IG/TR segments or assembly gaps. |

V1 also tests the Gnomon artefact question directly. If the 1–2 bp correction introns in *P. muralis*, *Pogona* or *Pseudonaja* produce spurious frameshift calls in otherwise intact query genes, those references' corrected transcripts should be dropped before production. In *Pseudonaja* that is 836 transcripts.

## Earlier tentative choices revised by the evidence metrics

The two earlier reports chose references mainly on BUSCO, chromosome-level status and availability. The evidence metrics change five of those choices:

| Earlier choice | Revised choice | Reason |
|---|---|---|
| *Tiliqua scincoides* for Scincoidea ("only chromosome-level RefSeq skink") | ***Hemicordylus capensis*** primary; *Tiliqua* as a low-priority gap-filler only | *Tiliqua* had one heart RNA-seq sample, 84.9% fully supported and 9.1% ab initio models, against 97.4% and 1.5% for *Hemicordylus*, whose contig N50 is 161 Mb |
| *P. muralis* primary, *Zootoca* as the truth set; *L. agilis* as the third lacertid reference | ***Zootoca*** first, *P. muralis* second; *L. agilis* **demoted** | *Zootoca* has better contiguity, long-read RNA and EGAP 10.6. *L. agilis* is a CLR assembly with 1,267 corrected CDSs, 1,187 short-intron transcripts and mostly cross-species RNA-seq. The *P. muralis*↔*Zootoca* pair stays as the pilot, run in both directions. |
| *Eublepharis* or *Paroedura* for Gekkota | ***Paroedura*** first, *Eublepharis* second | 97.5% versus 90.2% fully supported; 24 versus 75 partial models |
| *Anolis* as the iguanian reference, *Sceloporus* suggested in the TOGA2 digest | ***Pogona*** and ***Anolis*** together; **no *Sceloporus*** | Two references split Acrodonta from Pleurodonta. *S. occidentalis* is haplotype-duplicated and *S. undulatus* is fragmented. |
| One snake (*Thamnophis*, *Python* or an elapid) | ***Pantherophis*** + ***Python*** + ***Pseudonaja*** + ***C. tigris***; avoid *T. elegans* | *Pantherophis* has the cleanest snake assembly and evidence; family-level references are cheap under nearest-k assignment |

*Heloderma* for Anguimorpha stands, with *Elgaria* added as its second reference.

## Conclusion

The most useful finding is that the indel-correction count, which no one reports as a quality metric, predicts TOGA2 suitability better than BUSCO. It measures base errors that will appear as fake 1–2 bp introns and fake frameshifts at exactly the step where TOGA2 decides whether a gene is intact. Because of this, a "chromosome-level, 97% BUSCO" filter would have admitted *Lacerta agilis*, the haplotype-doubled *Sceloporus occidentalis* and *Euleptes*. All three would have propagated their artefacts into every query projected from them.

The second implication is strategic. Squamates are a 200-My radiation with at least seven lineages that lack any usable reference. Projection cannot fix that gap and must not be chained across it. The highest-value additions to this project are therefore not more TOGA2 runs but new evidence-based annotations in the gaps: a teiid, a skink with multi-tissue RNA-seq, a varanid, a dibamid and a non-henophidian early snake. The V1 ladder decides whether the current 14-reference core is enough for the rest of the squamate tree.
