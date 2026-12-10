# Snake (Serpentes) genome annotations as TOGA2 references: quality per genome (status 2026-12-10)

Method note. All numbers below come from data queried live on 2026-12-10, except where a paper is cited:
- NCBI Datasets v2 `dataset_report` for taxon 8570 (Serpentes): the RefSeq-annotated set (16 assemblies), plus all GenBank assemblies (283) — [API query](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8570/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200).
- The NCBI annotation-report HTML page for each EGAP run (URLs below).
- GFF3 and protein FASTA files downloaded from NCBI Datasets and Ensembl FTP into `/tmp/claude-0/s/984066307190/scratchpad/annot_snakes`, and counted with awk.

This note extends, and does not repeat, `Squamate genome annotation and TOGA2/squamate_specifics.md` (its section-2 table has the lizard numbers used for comparison). **Facts** sit under "Cited Findings", and stats I computed from downloaded files are marked "(own count)". **Inferences** are kept separate.

Abbreviations:
- **EGAP**: NCBI's in-house Eukaryotic Genome Annotation Pipeline (Gnomon), which produces a public annotation report.
- **EGAPx**: the portable version of EGAP, run by outside groups such as VGL or Sanger. It produces no NCBI report page.
- **LQ**: "PREDICTED: LOW QUALITY PROTEIN", a Gnomon model corrected for an indel or frameshift in the assembly.
- **BUSCO**: NCBI's protein-mode BUSCO v5.7.1 with sauropsida_odb10 (7,480 genes), run on the longest protein per gene.

---

## 1. RefSeq (NCBI) snake annotations: assembly and annotation evidence metrics

### Takeaway
On 2026-12-10, 16 snake assemblies carry a current RefSeq annotation. 13 were produced by NCBI's in-house EGAP. The other 3 (*Vipera berus*, *V. ursinii*, *Natrix helvetica*) are EGAPx runs submitted by the Vertebrate Genome Laboratory and imported into RefSeq. They have no NCBI annotation report and no LOW-QUALITY flagging.

The best-supported models are *Python bivittatus* (BUSCO 97.0%, 78 same-species RNA-seq samples), *Pantherophis guttatus* (BUSCO 96.3%, near-T2T HiFi assembly with contig N50 149 Mb, 52 samples plus 4 long-read RNA runs) and *Candoia aspera* (BUSCO 96.9%, but almost no same-species RNA-seq). The ONT-assembled elapids and the Illumina-heavy *Crotalus viridis* carry 1,270–1,398 frameshift-corrected (LQ) proteins.

### Cited Findings

**Table 1a. Assembly properties** (NCBI Datasets `dataset_report`). Gaps can be estimated as contigs minus scaffolds.

| Species (clade) | Accession / name | Level | Contig N50 | Scaffold N50 | Contigs / scaffolds | Chr | Seq tech | Sex | Submitter |
|---|---|---|---|---|---|---|---|---|---|
| *Python bivittatus* (Pythonidae) | GCF_059951505.1 Pbiv_v1 | Contig | 57.1 Mb | – | 98 / 98 | (1 chr assigned) | ONT GridION, NextDenovo | not collected | BGI |
| *Candoia aspera* (Boidae s.l., Candoiidae) | GCF_035149785.1 rCanAsp1.hap2 | Chr | 55.6 Mb | 209.5 Mb | 250 / 149 | 18 | HiFi + Hi-C (VGP), hap2 of a phased pair | F | VGP |
| *Pantherophis guttatus* (Colubrinae) | GCF_059756535.1 ASM5975653v1 | Chr | **148.8 Mb** | 216.0 Mb | 83 / 66 | 18 | HiFi, hifiasm 0.25 + YaHS | M | Univ. Geneva |
| *Pituophis catenifer annectens* (Colubrinae) | GCF_029215685.1 rPitCat1.0.hap2 | Scaffold | 26.6 Mb | 216.8 Mb | 1,233 / 649 | – | HiFi + OmniC | n.c. | UCLA |
| *Ahaetulla prasina* (Ahaetuliinae) | GCF_028640845.1 | Chr | 23.9 Mb | 232.0 Mb | 1,079 / 748 | 18 | ONT + MGI | F | CAS |
| *Thamnophis sirtalis* (Natricinae) | GCF_051295495.1 rThaSir2_p1.2 | Scaffold | 21.4 Mb | 141.1 Mb | 1,301 / 119 | – | PacBio Revio | n.p. | Genome Canada |
| *Thamnophis elegans* (Natricinae) | GCF_009769535.1 rThaEle1.pri | Chr | 4.6 Mb | 100.9 Mb | 1,883 / 365 | 18 | PacBio CLR + 10x + Bionano + Hi-C (VGP v1.5) | F | VGP |
| *Natrix helvetica* (Natricinae) | GCF_964273705.1 rNatHel1.hap1.1 | Chr | 1.9 Mb | 172.8 Mb | 2,496 / 486 | 18 | HiFi + Arima2 | F | Sanger |
| *Erythrolamprus reginae* (Dipsadinae) | GCF_031021105.1 rEryReg1.hap1 | Chr | 3.1 Mb | 259.1 Mb | 1,791 / 400 | 14 | HiFi + Hi-C (hap1) | F | VGP |
| *Notechis scutatus* (Elapidae) | GCF_049901735.1 rNotScu1.2 | Chr | 9.4 Mb | 211.2 Mb | 1,146 / 202 | 17 | ONT + 10x + Hi-C, Diploidocus | F | UWA |
| *Pseudonaja textilis* (Elapidae) | GCF_049901715.1 rPseTex1.2 | Chr | 7.1 Mb | 201.0 Mb | 1,733 / 556 | 19 | same as *Notechis* | F | UWA |
| *Crotalus viridis* (Viperidae: Crotalinae) | GCF_059756665.1 UTA_croVir_4.1 | Chr | 2.6 Mb | 211.5 Mb | 2,098 / 42 | 19 | NovaSeq + Sequel II, "HiFiasm 2025-10" | F | UT Arlington |
| *Crotalus tigris* (Crotalinae) | GCF_016545835.1 | Contig | 2.1 Mb | – | 4,228 | – | Sequel + Illumina, MaSuRCA | – | Clemson |
| *Protobothrops mucrosquamatus* (Crotalinae) | GCF_001527695.2 P.Mucros_1.0 | Scaffold | 0.022 Mb | 0.42 Mb | 167,850 / 52,279 | – | Illumina, Discovar | – | OIST |
| *Vipera berus* (Viperinae) | GCF_964194415.1 rVipBer3.hap1.1 | Chr | 4.7 Mb | 218.4 Mb | 1,535 / 478 | 19 | HiFi + Arima2 | F | Sanger |
| *Vipera ursinii* (Viperinae) | GCF_947247035.1 rVipUrs1.1 | Chr | 2.1 Mb | 212.8 Mb | 2,202 / 383 | 19 | HiFi + Arima2 | F | Sanger |

Source: [NCBI Datasets, Serpentes RefSeq](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8570/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200).

No assembly QV is reported in NCBI metadata for any of these. Haplotype-resolved pairs exist for *Candoia* (hap2 annotated), *Erythrolamprus* (hap1), *Natrix helvetica* (hap1) and *Vipera berus* (hap1).

**Table 1b. Annotation metrics.** Columns: protein-coding genes (PC); mRNAs; transcripts per gene (tx/g); % of mRNAs fully supported by evidence; mRNAs with more than 5% ab initio; partial; LQ (CDS with major corrections); BUSCO C / D / M; Swiss-Prot hits covering at least 50% / 95% of the query.

| Species | Annotation, date, EGAP version | PC | mRNA | tx/g | Fully supported | >5% ab initio | Partial | LQ | BUSCO C / D / M | SP 50% / 95% | Transcript evidence |
|---|---|---|---|---|---|---|---|---|---|---|---|
| *Python bivittatus* | RS_2026_09, 2026-09-03, v10.6 | 19,475 | 42,480 | 2.2 | 94.8% (40,267) | 1,045 | 60 | 273 | 97.0 / 1.2 / 2.3 | 18,813 / 11,821 of 19,462 | 90 runs / 78 samples, all *P. bivittatus*: heart/ventricle, liver, intestine, stomach, pancreas, kidney (fed/fasted series), 3.29 G reads, 79% aligned; no long reads |
| *Candoia aspera* | RS_2024_02, v10.2 | 18,397 | 29,719 | 1.62 | 90.2% | 1,407 | 98 | 265 | 96.9 / 1.1 / 2.6 | 17,919 / 11,503 | 37 samples: 34 *Boa constrictor*, 2 *Corallus*, **1 *Candoia*** (blood); 3.2 G reads, only 53% aligned; "No transcript evidence" from Entrez |
| *Pantherophis guttatus* | RS_2026_08, v10.6 | 20,903 | 55,635 | 2.39 | 96.6% | 1,032 | 54 | 152 | 96.3 / 1.3 / 3.2 | 19,702 / 11,868 | 54 runs / 52 samples, 44 same-species: skin and embryonic skin, brain/cerebellum, gonads, liver, vomeronasal organ, salivary and scent gland, embryonic posterior trunk; 2.45 G reads, 85% aligned; **4 long-read RNA runs**, 36.7 M reads |
| *Thamnophis sirtalis* | RS_2026_08, v10.6 | 20,250 | 36,703 | 1.8 | 92.5% | 1,390 | 243 | 892 | 95.7 / 2.3 / 3.6 | 19,424 / 11,936 | 22 samples (21 *T. sirtalis*): Duvernoy's gland (8), 12 other tissues; 1.68 G reads, 69% aligned; 152 models with filled gaps |
| *Crotalus tigris* | AR100, 2021, v8.5 | 19,653 | 51,661 | 2.54 | 97.4% | 716 | 329 | 204 | 95.8 / 2.5 / 3.6 | 18,843 / 11,659 | 7 samples: 6 venom gland + 1 other; 1.43 G reads |
| *Natrix helvetica* | RS_2025_09, EGAPx 0.4.1-alpha (VGL) | 19,091 | 40,116 | 2.10 | n/a | n/a | 73 partial CDS (own count) | not flagged; 300 mRNA "exception" (own count) | 95.1 / 2.0 / 4.1 | n/a | not reported |
| *Pseudonaja textilis* | RS_2026_08, v10.6 | 18,458 | 46,722 | 2.4 | 96.7% | 719 | 96 | 836 | 94.7 / 1.1 / 4.5 | 17,748 / 11,184 | 51 samples pooled across elapids (*Pseudonaja* ×3 spp., *Hydrophis* spp., *Oxyuranus*, *Notechis*): venom gland, liver, retina, vomeronasal organ; 5.23 G reads; 3 long-read runs (one 17.8 M-read run at 88% identity, i.e. cross-species or ONT) |
| *Vipera berus* | RS_2025_08, EGAPx 0.4.1-alpha | 18,732 | 34,560 | 1.84 | n/a | n/a | 84 partial CDS (own count) | 343 mRNA exceptions (own count) | 94.7 / 2.5 / 4.3 | n/a | n/a |
| *Vipera ursinii* | RS_2025_08, EGAPx 0.4.1-alpha | 17,855 | 32,300 | 1.81 | n/a | n/a | 112 partial CDS | 456 exceptions | 94.2 / 1.9 / 4.7 | n/a | n/a |
| *Notechis scutatus* | RS_2026_08, v10.6 | 18,538 | 46,139 | 2.36 | 96.3% | 752 | 94 | **1,270** | 94.1 / 1.1 / 5.1 | 17,830 / 11,114 | same pooled elapid set as *Pseudonaja* |
| *Crotalus viridis* | RS_2026_11, 2026-11-27, v10.6 | 20,278 | 49,306 | 2.43 | report page not served | – | 402 partial CDS (own count) | **1,398** LQ (own count); 1,634 mRNA exceptions | 94.1 / **5.5** / 4.9 | – | – |
| *Thamnophis elegans* | AR100, 2020, v8.3 | 18,900 | 30,876 | 1.62 | 88.4% | 1,810 | 267 | **1,967** | 94.0 / 3.4 / 5.1 | 18,389 / 11,328 | 34 samples: liver and heat-stress series; 2.43 G reads |
| *Erythrolamprus reginae* | RS_2024_12, v10.3 | 19,996 | 41,270 | 2.04 | 94.0% | 1,369 | 123 | 805 | 93.9 / 3.2 / 5.2 | 19,441 / 11,668 | 4 samples (kidney, liver, ovary), 1.13 G reads; **4 long-read runs** (3.33 M reads, 98.8% identity, so same-species IsoSeq-type data) |
| *Ahaetulla prasina* | RS_2023_07, v10.1 | 18,292 | 42,673 | 2.31 | 95.0% | 1,079 | 195 | 209 | 93.4 / 1.3 / 6.0 | 17,525 / 10,823 | 31 samples: 30 blood + 1 venom gland; 1.67 G reads |
| *Pituophis c. annectens* | RS_2025_01, v10.3 | 17,434 | 26,377 | 1.5 | 91.3% | 1,428 | 224 | 733 | **89.8** / 1.5 / **9.4** | 17,146 / 10,390 | 4 samples (blood, brain, heart, liver), only 0.24 G reads |
| *Protobothrops mucrosquamatus* | AR101, 2019, v8.2 | 20,508 | 23,338 | 1.14 | **66.0%** | 3,923 | **3,409** | 576 (+443 gap-filled) | not computed | 20,206 / 12,863 of 20,495 | 31 venom-gland samples only, 0.61 G reads |

Sources for each row are its NCBI annotation report:
- [Python](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Python_bivittatus/GCF_059951505.1-RS_2026_09.html)
- [Candoia](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Candoia_aspera/GCF_035149785.1-RS_2024_02.html)
- [Pantherophis](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Pantherophis_guttatus/GCF_059756535.1-RS_2026_08.html)
- [T. sirtalis](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Thamnophis_sirtalis/GCF_051295495.1-RS_2026_08.html)
- [C. tigris](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Crotalus_tigris/100)
- [Pseudonaja](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Pseudonaja_textilis/GCF_049901715.1-RS_2026_08.html)
- [Notechis](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Notechis_scutatus/GCF_049901735.1-RS_2026_08.html)
- [T. elegans](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Thamnophis_elegans/100)
- [Erythrolamprus](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Erythrolamprus_reginae/GCF_031021105.1-RS_2024_12.html)
- [Ahaetulla](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Ahaetulla_prasina/GCF_028640845.1-RS_2023_07.html)
- [Pituophis](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Pituophis_catenifer_annectens/GCF_029215685.1-RS_2025_01.html)
- [Protobothrops](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Protobothrops_mucrosquamatus/101)

BUSCO values and the EGAPx provenance come from the [Datasets API](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8570/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200). In that API, *Vipera berus*, *V. ursinii* and *N. helvetica* show `pipeline: "NCBI EGAPx"`, `software_version: 0.4.1-alpha` and `provider: Vertebrate Genome Laboratory`.

Other findings:
- **Python, old vs new.** The 2026 *Python* annotation replaced the one on the 2013 Illumina/454 assembly (Python_molurus_bivittatus-5.0.2). Gene change: 5% identical, 61% minor changes, 17% major changes, 16% new, 13% deprecated. That points to big gains from the long-read assembly. — [Python report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Python_bivittatus/GCF_059951505.1-RS_2026_09.html)
- **Thamnophis sirtalis, old vs new.** The rThaSir2 annotation changed 23% of genes majorly, added 32% new and deprecated 17% relative to the previous *T. sirtalis* RefSeq. — [T. sirtalis report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Thamnophis_sirtalis/GCF_051295495.1-RS_2026_08.html)
- **Protein evidence.** The 2026 EGAP runs used high-quality model RefSeq proteins from *Pogona*, *Elgaria*, *Anolis*, *Ahaetulla* and *Candoia*, plus GenBank Sauropsida and human RefSeq. Average ProSplign identity was 68–77%. — [Python report](https://www.ncbi.nlm.nih.gov/genome/annotation_euk/Python_bivittatus/GCF_059951505.1-RS_2026_09.html)
- **Repeat masking.** WindowMasker masked 27.7% of *Python*, 33.1% of *Candoia*, 42–53% of colubroids and only 7.6–8.3% in the older AR100 and AR101 runs (*T. elegans*, *C. tigris*, *Protobothrops*). These figures come from the respective reports.
- **"Partial" means two different things in the GFFs (own count).**
  - In EGAPx GFFs, 18–19% of mRNAs carry `partial=true` (e.g., 6,458 of 34,560 in *V. berus*). Only 84 CDS in *V. berus* are partial, and 34,510 of 34,560 proteins start with Met.
  - So the mRNA-level "partial" flag in EGAPx means the UTR ends were not determined, not that the CDS is truncated.
  - Compare *Pantherophis* (EGAP): 54 partial mRNAs = 54 partial CDS.
  - EGAPx output also does not use the "LOW QUALITY PROTEIN" title (0 such CDS) but marks 300–456 mRNAs with `exception=`. (Own counts in `annot_snakes/g_*`.)

### Inferences
- For TOGA2 (CDS-based projection), the metrics that matter most are fully supported %, ab-initio count, LQ/frameshift count and partial CDS. By those, **Pantherophis > Python > C. tigris ≈ Pseudonaja ≈ Notechis > T. sirtalis > Candoia ≈ Erythrolamprus > T. elegans > Pituophis >> Protobothrops**.
- *Notechis*, *Pseudonaja* and *C. viridis* have high LQ counts (836–1,398). These are indel corrections in ONT- or Illumina-polished sequence. When projecting from them, the reference CDS is corrected, but their genome sequence still carries the indels. TOGA2 chains are built on the genome, so frameshifts in the reference can look like "mutations" in otherwise intact genes.
- *C. viridis* RS_2026_11 has 5.5% duplicated BUSCOs, against 1.1–3.4% in other snakes. This suggests false duplications (retained haplotigs) or split paralogs in UTA_croVir_4.1. That is a risk for TOGA2 1:1 orthology calls. (Inference; not checked with purge_dups or k-mer analysis.)
- *Candoia*'s high BUSCO comes mainly from a clean HiFi assembly and cross-species (Boa) RNA-seq. With only 1.62 tx/gene, its isoforms are thin, but CDS completeness is good.
- EGAPx RefSeq imports (*Vipera berus*, *V. ursinii*, *Natrix helvetica*) have fewer isoforms (1.8–2.1 tx/gene) and no public evidence report. Their BUSCO (94.2–95.1%) sits in the same range as EGAP colubroids.

### Gaps
- The *C. viridis* RS_2026_11 annotation report was not served (both URL forms returned a shell page), so its fully-supported %, RNA-seq sample list and Swiss-Prot coverage are missing.
- No assembly QV or Merqury values are in NCBI metadata. Published QV was found only for *C. adamanteus* (section 2).
- The RNA-seq and evidence configuration of the EGAPx runs is not public in the RefSeq record.

---

## 2. Non-RefSeq snake annotations (GenBank-submitted, Ensembl, curated venom papers)

### Takeaway
Several non-RefSeq snake annotations have better assemblies than their RefSeq relatives:
- the only scolecophidian annotation, *Rhinotyphlops lalandei* (VGL EGAPx);
- a second pythonid, *Liasis olivaceus* (VGL EGAPx);
- *Crotalus adamanteus* (contig N50 67.5 Mb, QV 42.8);
- a near-T2T king cobra (*Ophiophagus hannah* FG v3.1, 65 contigs);
- *Vipera latastei*, *Natrix natrix* and *Python regius*.

None has a public BUSCO in NCBI. Only the EGAPx ones are Gnomon-consistent with RefSeq. Ensembl's *Naja naja* (2020 genebuild on Nana_v5, contig N50 0.3 Mb) is weaker than the RefSeq elapids.

### Cited Findings

**Table 2. Annotated non-RefSeq snake assemblies** (NCBI Datasets `dataset_report` per accession, queried 2026-12-10).

| Species (clade) | Accession / name | Level | Contig N50 | Scaffold N50 | Contigs | Annotation provider, date, method | PC genes | mRNA (own count) |
|---|---|---|---|---|---|---|---|---|
| ***Rhinotyphlops lalandei*** (Typhlopidae, Scolecophidia) | GCA_057127545.1 rRhiLal1.hap1 (hap2 GCA_057127535.1) | Chr (15) | 7.7 Mb | 236.8 Mb | 766 | VGL, 2026-08-10, EGAPx 0.5.2 (Gnomon, cmsearch, tRNAscan) | 17,457 | 21,479 (1.23 tx/g); 47 partial; 575 LQ-titled proteins of 20,802 |
| *Liasis olivaceus* (Pythonidae) | GCA_030867105.1 rLiaOli1.hap1 | Chr (17) | 65.2 Mb | 203.7 Mb | 116 | VGL, 2025-12-04, EGAPx 0.4.1-alpha | 18,598 | 46,243 (2.49 tx/g); 29 partial CDS |
| *Ophiophagus hannah* (Elapidae) | GCA_981149525.1 Ophiophagus_hannah_FG1930_v3.1 | Contig, near T2T | **213.2 Mb** | – | 65 | Future Genomics Technologies B.V., 2026-03-11, method not stated | 22,977 (+172 pseudogenes) | 26,712 (1.16 tx/g); source "EMBL" |
| *Crotalus adamanteus* (Crotalinae) | GCA_039797435.1 Cadamanteus_3dDNAHiC_1.2 | Chr (19) | 67.5 Mb | 208.9 Mb | 365 | Florida State Univ., 2024-05-24 | 21,841 | 21,841 (1 tx/g); 498 partial |
| *Crotalus horridus* | GCA_051820455.1 | Scaffold | 25.9 Mb | 131.3 Mb | 762 | Ohio State, 2025 | 17,343 | – |
| *Vipera latastei* (Viperinae) | GCA_024294585.1 rVipLat1.pri | Chr (18) | 44.8 Mb | 222.5 Mb | 825 | GenBank submitter, 2025-08-27, EGAPx 0.4.1-alpha | 17,908 | – |
| *Natrix natrix* (Natricinae) | GCA_990120369.1 rNatNat1.1.hap2 | Chr (17) | 37.6 Mb | 173.4 Mb | 320 | ELIXIR Norway, 2026-10-30 | 18,675 | – |
| *Python regius* (Pythonidae) | GCA_062034297.1 | Scaffold | 27.3 Mb | 61.3 Mb | 955 | Univ. Colorado Boulder, 2026-10-12 | 21,819 | – |
| *Naja naja* (Elapidae) | GCA_009733165.1 Nana_v5 | Chr (19) | **0.30 Mb** | 224.1 Mb | 13,805 | Genentech submitter annotation, 2021 | 23,071 | – |

Sources: [NCBI Datasets genome accession API](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/accession/GCA_057127545.1/dataset_report) (same endpoint per accession). Counts come from GFF3 files downloaded via the Datasets `download` endpoint (own counts).

**Unannotated assemblies that may matter later.** From the Serpentes GenBank list, chromosome-level or high-contiguity assemblies without any annotation include:
- *Bothrops pictus* rBotPic1 hap1/hap2 (HiFi + Hi-C, contig N50 41–44 Mb, 2026);
- *B. insularis* (chr);
- *Hydrophis major*, *H. cyanocinctus*, *H. curtus* (chr);
- *Bungarus multicinctus* (chr, contig N50 5.4 Mb);
- *Sistrurus catenatus*, *S. miliarius*, *S. tergeminus* (chr);
- *Masticophis piceus* (ONT, contig N50 210 Mb);
- *Euprepiophis mandarinus*, *Hemorrhois hippocrepis*, *Lycodon rosozonatus*, *Rhabdophis nuchalis*, *Pseudoxenodon stejnegeri* (contig N50 94–148 Mb);
- *Liasis olivaceus* rLiaOli2 (contig N50 98 Mb);
- *Aspidelaps lubricus* (contig N50 80 Mb).

Early-diverging lineages (*Anilius*, *Acrochordus*, *Pareas*, *Atractaspis*, *Micrurus*, *Anilios*) exist only as Illumina assemblies with contig N50 of 1.6–9 kb. — [NCBI Datasets Serpentes GenBank list](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8570/dataset_report?filters.assembly_source=genbank&filters.assembly_level=chromosome&page_size=1000)

**Crotalus adamanteus (Nachtigall et al. 2025, *MBE* 42:msaf058).** Haplotype-resolved re-assembly:
- QV: primary 44.4 (text says 44.7), hap1 40.4, hap2 43.4; the previous Hogan et al. 2024 assembly is 42.8. Assembly BUSCO (tetrapoda) 95.7%.
- Re-annotation with Funannotate (AUGUSTUS, SNAP, GeneMark-ES; multi-tissue male and female transcriptomes; UniProt/NCBI Tetrapoda proteins) gave **34,471** protein-coding genes on the primary, against 21,841 previously. Only 20,156 (58.5%) matched Ensembl reptile proteins.
- Toxins were annotated with ToxCodAn-Genome v1.0 (species-specific venom-gland database plus Viperidae database), merged in, and lifted to the haplotypes with Liftoff. After filtering for venom-gland expression this gave 77 venom genes, against 134 in the previous assembly.
- The haplotypes differ by a large structural variant spanning six SVMP genes.
- [MBE](https://academic.oup.com/mbe/article/42/4/msaf058/8085010)

**Naja naja, Ensembl.** Ensembl lists Nana_v5 (GCA_009733165.1) with genebuild "2020-01-Ensembl/2020-01" — [Ensembl REST info/genomes/naja_naja](https://rest.ensembl.org/info/genomes/naja_naja?content-type=application/json). The current Ensembl FTP `Naja_naja.Nana_v5.pep.all.fa.gz` has 29,965 protein-coding translations from **18,011 genes**, of which 11,675 carry a gene symbol (own count). A separate `pep.abinitio` file exists — [Ensembl FTP](https://ftp.ensembl.org/pub/current_fasta/naja_naja/pep/).

**Naja naja, the Genentech annotation.** Suryamohan et al. 2020 reported 23,248 genes, a 1.79 Gb assembly and assembly BUSCO 94.3% (already in prior notes) — [PMC8075977](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8075977/). The GenBank-attached version has 23,071 protein-coding genes — [NCBI Datasets](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/accession/GCA_009733165.1/dataset_report).

**Ensembl web access.** On 2026-12-10, `www.ensembl.org/Naja_naja/Info/Annotation` returned a 308 redirect to `jun2026.archive.ensembl.org`, which returned no readable content to the fetcher. The genebuild evidence summary could therefore not be read — [Ensembl](https://www.ensembl.org/Naja_naja/Info/Annotation).

### Inferences
- ***Ophiophagus hannah* FG v3.1** has the most contiguous snake assembly in NCBI (65 contigs, contig N50 213 Mb). If its annotation proves good, it would be the best elapid reference. However, its annotation has an unknown method, 1.16 tx/gene and no BUSCO. Run BUSCO or OMArk on its proteins before using it. It is probably worth requesting RefSeq annotation for it.
- ***Naja naja*:**
  - The Ensembl gene set is 2020-era, sits on an assembly with contig N50 0.3 Mb, and has only 65% of genes with symbols.
  - The Genentech set (23k genes) is likely inflated relative to RefSeq elapids (about 18.5k).
  - Neither beats RefSeq *Pseudonaja* or *Notechis* as a general-purpose reference.
  - *Naja* is valuable only for cobra-specific toxin loci (3FTx), and then as curated in Suryamohan 2020.
- **Funannotate/BRAKER-style gene counts in snakes are inflated.** Examples: *C. adamanteus* 34,471, and *B. alternatus* 29,245 (section 4). This mirrors the lizard pattern in the prior notes. Prefer EGAP/EGAPx gene sets for TOGA2 references, and graft curated toxin loci on top.
- ***Rhinotyphlops* EGAPx** is the only option for Scolecophidia. Its low isoform count (1.23 tx/g) and 575 LQ proteins suggest limited RNA-seq. It should be BUSCO-checked before use.

### Gaps
- None of the GenBank-submitted snake annotations has an NCBI-computed BUSCO. BUSCO or compleasm is not installed in this environment, so these were not computed.
- The Ensembl *Naja naja* evidence (RNA-seq tissues, projection sources) and BUSCO could not be retrieved.
- No paper was found describing the FG v3.1 king cobra assembly or annotation (web search returned only the 2013 Vonk et al. genome).
- No published Ensembl, Ensembl Beta or ToxCodAn annotation for *Bothrops pictus*, *Bothrops jararaca* or a "T2T" *Naja* was found in this session.

---

## 3. Why snake BUSCO scores are lower: biology or annotation/assembly?

### Takeaway
Both, but most of the spread is technical:
- The best snake annotations (*Python* 97.0%, *Candoia* 96.9%, *Pantherophis* 96.3%; missing 2.3–3.2%) come close to lizards (97.4–98.5%; missing 1.1–2.2%).
- Within genera, BUSCO varies by about 1.7 points with assembly and evidence (*T. sirtalis* 95.7 vs *T. elegans* 94.0; *C. tigris* 95.8 vs *C. viridis* 94.1).
- Real snake-wide losses (Peng et al. 2023: 156 lost coding genes) can plausibly explain about a 0.5–1 point floor, but no study maps them to sauropsida_odb10.

### Cited Findings
- **Lizard comparison.** RefSeq lizard annotations on modern chromosome-level assemblies reach 97.4–98.5% complete with 1.1–2.2% missing. — prior note `squamate_specifics.md`, from the [NCBI Datasets Squamata query](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8509/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200)
- **Snakes, from Table 1b.**
  - Missing: *Python* 2.3%, *Candoia* 2.6%, *Pantherophis* 3.2%, *T. sirtalis* 3.6%, *C. tigris* 3.6%, *N. helvetica* 4.1%, *V. berus* 4.3%, *Pseudonaja* 4.5%, *C. viridis* 4.9%, *Notechis* 5.1%, *T. elegans* 5.1%, *Erythrolamprus* 5.2%, *Ahaetulla* 6.0%, *Pituophis* 9.4%.
  - Pituophis's 9.4% comes with 0.24 G RNA-seq reads from 4 tissues; Ahaetulla's 6.0% with RNA-seq almost all from blood.
  - [NCBI Datasets](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8570/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200)
- **Peng et al. 2023 (*Cell* 186:2959).** They assembled 14 de novo genomes from 12 snake families. A companion summary reports 156 coding genes lost in snakes, identified with a 31-taxon whole-genome alignment and read-coverage criteria, and opsin and cryptochrome photoreceptor genes lost in all snakes studied. — [DOI 10.1016/j.cell.2023.05.030](https://doi.org/10.1016/j.cell.2023.05.030) (abstract via PubMed PMID 37339633; the 156 / 142 figures come from a search-result summary of the paper, full text was blocked with 403)
- **Salve et al. 2026 (*BMC Biology*).** 53 genes were lost across all Squamata, so these affect lizards and snakes equally. — prior notes; [PMC13005343](https://pmc.ncbi.nlm.nih.gov/articles/PMC13005343/)
- **Blindsnake *Anilios*.** It lacks 7 of 12 alethinophidian cone-phototransduction genes, i.e. extra loss in fossorial lineages. — [GBE / LSTM archive](https://archive.lstmed.ac.uk/19578/1/evab253.pdf)
- **Claw keratins.** Epidermal claw genes conserved in lizards are absent in snakes and worm lizards. — [GBE 2024](https://academic.oup.com/gbe/article/17/1/evae274/7928295)
- **GC-rich microchromosomes.** Microchromosomes are GC-rich and gene-dense in rattlesnakes (Schield 2019). However, Salve et al. found that most "unretrieved" squamate orthologs were GC-neutral. — prior notes; [PMC6442385](https://pmc.ncbi.nlm.nih.gov/articles/PMC6442385)
- **Indel-correction burden** (LQ CDS, Table 1b) tracks sequencing technology: HiFi *Pantherophis* 152, HiFi *Candoia* 265, ONT *Python* 273 (NextDenovo), against ONT/10x *Notechis* 1,270, CLR *T. elegans* 1,967 and Illumina-polished *C. viridis* 1,398.

### Inferences
- Snake–lizard gap at the best-quality end: *Python* or *Candoia* missing 2.3–2.6% vs lizards 1.5–2.0%, a gap of about 0.5–1 point, i.e. about 40–80 of 7,480 BUSCOs. This is consistent with real snake-lineage losses (sensory genes, claw keratins, part of Peng's 156). It is **biology**.
- Further deficits in caenophidians (missing 3.6–6%) correlate with three things:
  - (a) Indel-prone assemblies (ONT, CLR or Illumina): T. elegans vs T. sirtalis in the same genus; C. viridis vs C. tigris.
  - (b) Thin or single-tissue RNA-seq: *Pituophis*, *Ahaetulla*, *Erythrolamprus*.
  - (c) Divergence from protein evidence: colubroids are farther from Pogona/Anolis, with ProSplign identity around 69%.
  These are mostly **technical**. Colubroid-specific extra losses cannot be excluded: the best colubroid (*Pantherophis*, near-T2T) is still at 3.2% missing vs 2.3% for *Python*.
- Practical rule: benchmark snake annotations against *Python*/*Candoia* (henophidians) and *Pantherophis* (caenophidians), not against lizards. Treat BUSCOs missing in all three as candidate real losses. The NCBI full BUSCO tables are needed for this; see Gaps.
- For TOGA2, real snake-wide losses mean that lizard-referenced projections into snakes will correctly flag about 150 genes as L or UL. A snake reference avoids false "missing" calls caused by divergence.

### Gaps
- No study was found that intersects sauropsida_odb10 with snake gene-loss lists (Peng 2023, Salve 2026). A direct test needs the per-genome BUSCO `full_table` files, which NCBI does not publish in Datasets. They would have to be re-run locally (BUSCO is not installed here).
- The Peng et al. 2023 full text was not accessible (HTTP 403), so the loss criteria and the BUSCO and annotation stats of its 14 genomes are unverified.

---

## 4. Venom gene family annotation: RefSeq vs curated, and what it means for projection

### Takeaway
RefSeq/Gnomon annotates venom loci but names them by best BLAST hit ("-like" LOC genes, inhibitors, cytosolic PLA2s mixed with secreted PLA2s). It misses or mislabels some families. Curated sets (ToxCodAn-Genome; Margres/Rokyta *Crotalus*; Suryamohan *Naja*) are more complete for toxins. General pipelines recover only a minority of toxins (e.g., 14–15 of 59 in *Bothrops alternatus*). Toxin arrays are lineage-specific tandem duplicates, so TOGA2 cannot meaningfully project them as 1:1 orthologs across snakes. Exclude them from reference sets, or treat them as many-to-many.

### Cited Findings
- **ToxCodAn-Genome (Nachtigall et al. 2024, *GigaScience*)**, benchmarked against original published toxin annotations, not RefSeq:
  - *Crotalus tigris*: 42 of 50 toxins annotated automatically (84%), 94.0% with supervised review. Misses were PDE and VF genes longer than the 50 kb limit, and a 196 bp myotoxin below the 200 bp CDS minimum.
  - *Bothrops jararaca*: 44 of 51 (86.3%; 94.1% supervised).
  - *Azemiops feae*: 42 of 51 (82.4%; 92.1%).
  - *Naja naja* and *Hydrophis* were tested, but numbers appear only in figures.
  - General pipelines fail because toxins arise by tandem duplication, resemble nontoxin paralogs, have orphan exons, truncated paralogs and pseudogenes, and sit in rearranged loci.
  - [PMC10797961](https://pmc.ncbi.nlm.nih.gov/articles/PMC10797961)
- ***Bothrops alternatus*** (contig N50 13.9 Mb, QV 36.8). Funannotate predicted 29,245 genes but correctly annotated only 15 toxins (the Discussion says 14) of 59. ToxCodAn-Genome found 59 toxins in 16 families: 25 SVMPs (20 PIII, 5 PII), 9 SVSPs and 11 CTLs; 49 were correctly annotated, 1 was flagged as a warning, and 9 were matched regions without an annotation. — [PMC10797961](https://pmc.ncbi.nlm.nih.gov/articles/PMC10797961)
- ***Crotalus adamanteus*:** 77 expression-filtered venom genes from ToxCodAn, against 134 in the previous annotation, and a six-SVMP structural variant between haplotypes. — [MBE 2025](https://academic.oup.com/mbe/article/42/4/msaf058/8085010)
- **Own count, RefSeq *C. viridis* RS_2026_11 gene descriptions:**
  - 12 "zinc metalloproteinase-disintegrin(-like)" plus 2 "VMP-II", about 10 "snake venom serine protease/proteinase" variants, 2 "phospholipase A2", 5 "venom factor", 2 "venom plasminogen activator" and 2 "three-finger toxin 3".
  - Also 12 "PLA2 inhibitor and Ly6/PLAUR domain" and 9 "PLA2 inhibitor gamma subunit B" genes, and cytosolic PLA2s that share the PLA2 keyword.
  - No gene was named myotoxin/crotamine or snaclec in the top descriptions.
  - FSU's *C. adamanteus* GenBank annotation, by contrast, uses explicit "VENOM COMPONENT:" product names: about 20 SVMP, 14 SVSP, 8 C-type lectin, 5 myotoxin, 3 PLA2, 2 LAAO and 2 Kunitz.
  - (Own counts from `annot_snakes/g_GCF_059756665.1` and `g_GCA_039797435.1`.)
- **Microchromosomes.** Venom gene families in *C. viridis* sit on microchromosomes and in regions studied with venom-gland Hi-C. — [PMC6442385](https://pmc.ncbi.nlm.nih.gov/articles/PMC6442385)
- **Venom-gland RNA-seq in RefSeq evidence** (Table 1b):
  - *Protobothrops* (31 samples, all venom gland), *C. tigris* (6 of 7), *Thamnophis sirtalis* (8 Duvernoy's gland), and *Pseudonaja*/*Notechis* (about 20 venom-gland samples pooled across elapids) included it.
  - *Python*, *Candoia*, *Pantherophis* (salivary and scent gland only) and *Erythrolamprus* did not.

### Inferences
- RefSeq toxin models in rattlesnakes are present but under-named and probably incomplete. For example, the 5 myotoxin genes in *C. adamanteus* have no named equivalent in RefSeq *C. viridis*; myotoxins are short, under 200 bp CDS, and below many predictors' limits.
- For TOGA2:
  - (1) Exclude venom families (SVMP, SVSP, PLA2g2, CTL/snaclec, 3FTx, myotoxin/crotamine, CRISP, BPP/CNP, Kunitz, VEGF-F) from the "reference 1:1" universe, or expect PG/PP and many-to-many outcomes.
  - (2) Nontoxin paralogs are also at risk: ADAM, PLA2G2A/E, Ly6/uPAR inhibitors. Gnomon "-like" naming propagates into TOGA2 output names.
  - (3) For venom work, project from a ToxCodAn-curated reference (*C. adamanteus*, *B. alternatus*, *Naja naja* curated set), or run ToxCodAn-Genome directly on each target. It is designed as a per-genome add-on.
- A curated toxin set does not make a better general reference. *C. adamanteus* Funannotate (34k genes) is inflated, so a hybrid (RefSeq-like general set plus curated toxin loci) is the best practice.

### Gaps
- No published side-by-side comparison of RefSeq Gnomon and curated toxin annotations for the same snake genome was found. My own counts are name-based only, not locus-matched.
- Suryamohan 2020 *Naja* toxin models (139 toxins) were not compared with Ensembl or RefSeq.
- ToxCodAn numbers for *Naja naja* and *Hydrophis* are only in figures, which were not read.

---

## 5. Ranked shortlist of snake TOGA2 references across the deep splits

### Takeaway
Primary snake references:
- **Python bivittatus** RS_2026_09 for Henophidia;
- **Pantherophis guttatus** RS_2026_08 for Colubridae and generally for Caenophidia;
- **Pseudonaja textilis** RS_2026_08 for Elapidae;
- **Crotalus tigris** AR100 or **C. viridis** RS_2026_11 for Viperidae, each with caveats.

Add *Thamnophis sirtalis* (Natricinae), *Candoia aspera* (second henophidian with a chromosome-level HiFi assembly) and *Rhinotyphlops lalandei* EGAPx (the only scolecophidian) if per-clade references are wanted.

### Cited Findings
(All metrics from Tables 1a, 1b and 2 above; sources as given there.)

| Rank | Clade | Reference | Key metrics | Main caveat |
|---|---|---|---|---|
| 1 | Colubridae: Colubrinae; best caenophidian overall | *Pantherophis guttatus* GCF_059756535.1-RS_2026_08 | contig N50 149 Mb, 83 contigs; BUSCO 96.3 / M 3.2; 96.6% fully supported; 152 LQ; 54 partial; 52 RNA-seq samples + 4 long-read runs | no venom-gland data; male (no W) |
| 2 | Henophidia: Pythonidae | *Python bivittatus* GCF_059951505.1-RS_2026_09 | BUSCO 97.0 / M 2.3 (best snake); 94.8% fully supported; 273 LQ; 78 same-species samples | contig-level (98 contigs, contig N50 57 Mb), no chromosome assignment except 1, sex unknown; WindowMasker only |
| 3 | Elapidae | *Pseudonaja textilis* GCF_049901715.1-RS_2026_08 (or *Notechis* GCF_049901735.1) | BUSCO 94.7 / M 4.5; 96.7% fully supported; venom-gland RNA-seq pooled across elapids | 836 LQ (*Notechis* 1,270), so ONT indels remain in the genome; contig N50 7–9 Mb |
| 4 | Viperidae: Crotalinae | *Crotalus tigris* GCF_016545835.1 AR100 | BUSCO 95.8 / M 3.6; 97.4% fully supported; 204 LQ; venom-gland RNA-seq | contig-level (4,228 contigs, contig N50 2.1 Mb); 2021 EGAP v8.5 |
| 4b | Viperidae: Crotalinae | *Crotalus viridis* GCF_059756665.1-RS_2026_11 | chromosome-level (19 chr); newest EGAP v10.6; 20,278 PC | BUSCO 94.1 with **5.5% duplicated**; 1,398 LQ; contig N50 2.6 Mb; report not retrievable |
| 5 | Natricinae | *Thamnophis sirtalis* GCF_051295495.1-RS_2026_08 | BUSCO 95.7 / M 3.6; contig N50 21 Mb (Revio); 892 LQ; Duvernoy's gland RNA-seq | scaffold-level (no chromosomes); 152 gap-filled models. Alternative: *Natrix helvetica* EGAPx (chr, BUSCO 95.1). Avoid *T. elegans* AR100 (1,967 LQ). |
| 6 | Henophidia: Boidae/Candoiidae | *Candoia aspera* GCF_035149785.1-RS_2024_02 | BUSCO 96.9 / M 2.6; HiFi chr, contig N50 56 Mb; 265 LQ | RNA-seq almost all *Boa*/*Corallus* (53% aligned); 1.62 tx/gene |
| 7 | Scolecophidia: Typhlopidae | *Rhinotyphlops lalandei* GCA_057127545.1 (VGL EGAPx 0.5.2, GenBank only) | chr (15), contig N50 7.7 Mb; 17,457 PC | no BUSCO; 1.23 tx/gene; 575 LQ; not in RefSeq |
| 8 | Viperinae | *Vipera berus* GCF_964194415.1 (EGAPx) | BUSCO 94.7; chr; 84 partial CDS | EGAPx, no evidence report |
| 9 | Dipsadinae | *Erythrolamprus reginae* GCF_031021105.1-RS_2024_12 | same-species long-read RNA (4 runs); BUSCO 93.9 | 805 LQ; 4 short-read tissues |
| Avoid | – | *Protobothrops mucrosquamatus* AR101 | contig N50 22 kb; only 66% fully supported; 3,409 partial | fragmented |
| Avoid | – | *Pituophis c. annectens* RS_2025_01 | BUSCO 89.8 / M 9.4 | thin RNA-seq |
| Avoid | – | *Naja naja* Ensembl / Genentech | contig N50 0.30 Mb; 2020 genebuild | outdated |

No annotated genome exists for Acrochordidae, Xenodermidae, Pareidae, Homalopsidae, Lamprophiidae/Atractaspididae, Uropeltidae, Aniliidae, Tropidophiidae, Leptotyphlopidae or Anomalepididae. Their GenBank assemblies, where present, are Illumina assemblies with contig N50 under 10 kb. — [NCBI Datasets Serpentes GenBank](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8570/dataset_report?filters.assembly_source=genbank&filters.assembly_level=scaffold&page_size=1000)

### Inferences
- **Multi-reference TOGA2 `integrate` set** for squamates: one lizard anchor (e.g., *Pogona* or a lacertid per the prior notes) + *Python* + *Pantherophis* + *Pseudonaja* + one *Crotalus*. This covers the Henophidia/Caenophidia split and the three big caenophidian families. Natricinae is close enough to *Pantherophis* (both Colubridae) that *T. sirtalis* is optional.
- **Watch list:** *Ophiophagus hannah* FG v3.1 (near-T2T), *Liasis olivaceus* EGAPx (chr, contig N50 65 Mb) and *Crotalus adamanteus* (QV 42.8–44.4) could displace ranks 3, 2 and 4 respectively. That would need a RefSeq annotation or a local BUSCO/OMArk check of their gene sets. Requesting NCBI RefSeq annotation for *O. hannah* FG v3.1 and *Bothrops pictus* rBotPic1 would fill the best-assembly gaps.
- **Henophidia:** *Python*'s contig-level assembly is not a problem for TOGA2, which uses chains, not chromosomes. Its annotation evidence is the strongest of any snake, so it beats *Candoia* as the primary henophidian reference despite *Candoia*'s chromosome-scale scaffolds.
- **Scolecophidia** is the deepest split, about 100+ Myr from Alethinophidia. *Rhinotyphlops* is the only usable annotated genome. Its gene set should be BUSCO-checked, and expected real losses (visual genes, as in *Anilios*) should not be mistaken for annotation gaps.

### Gaps
- BUSCO or OMArk was not run on the GenBank-only gene sets (*Rhinotyphlops*, *Liasis*, *O. hannah*, *C. adamanteus*, *V. latastei*, *N. natrix*, *P. regius*), because the tools are not installed.
- Divergence times between the shortlisted references were not sourced in this session.
- Whether TOGA2 (hillerlab v2.0.12) behaves differently with EGAPx-derived GFFs, which lack LOW QUALITY titles and carry UTR-less `partial` mRNAs, was not tested.
