# Squamate genome annotation: specific challenges, published pipelines, reference annotations, and TOGA/TOGA2 in reptiles (status as of December 2026)

Note on method: Sections 2 and 4 rely on live database queries run on 2026-12-10: the NCBI Datasets v2 API (RefSeq-annotated Squamata, Lacertidae, Darevskia), the Ensembl REST `info/species` endpoint (release 116), and the Senckenberg TOGA2 download server listing plus `assemblies_and_species.tsv`, dated 2026-12-08. These are primary data, not literature claims.

---

## 1. Biological and technical features of squamate genomes that complicate gene annotation

### Takeaway
Squamate genomes are about 1.4–2.5 Gb. Their repeats are high and very variable (24–73%) and dominated by LINEs (CR1, L2, BovB) and DNA transposons, with about a third to a half of repeats left "unclassified" by de novo libraries. They have small, GC-rich, gene-dense microchromosomes and ZW or XY sex chromosomes. Rapidly duplicating multigene families (venom toxins, corneous beta-proteins, chemoreceptors) and real lineage-specific gene losses mean that "missing" genes need care: they can be real losses or annotation artefacts. Gene-loss work in squamates now has to rule out assembly gaps, GC bias and divergence explicitly.

### Cited Findings
**Repeats and TE landscape**
- Low-coverage sequencing of 66 squamate species found total repeat content ranging from 24.4% to 73.0% (about 3-fold). Snake genomes underwent TE-driven "microsatellite seeding" at a scale unparalleled among eukaryotes, giving some snakes the highest microsatellite content of any known eukaryote. Tc1-Mariner expanded about 2.4-fold in colubroid snakes relative to lizards — Pasquesi et al. 2018, *Nature Communications* 9:2774 — [PMC6050309](https://pmc.ncbi.nlm.nih.gov/articles/PMC6050309); [Springer](https://link.springer.com/10.1038/s41467-018-05279-1)
- The authors argue that lineage-specific TE activity and silencing, rather than demography, drives this repeat variation — [Pasquesi 2018](https://ui.adsabs.harvard.edu/abs/2018NatCo...9.2774P)
- *Pogona vitticeps*, near-T2T assembly (Patel et al. 2025, *GigaScience*): repeats cover 45.56% (about 799 Mb). Retroelements make up 17.33%, of which LINEs are 16.43% with CR1, BovB and L2 dominant. DNA transposons are 5.12% (Tc-Mar, hAT). About 37% of repeat content was unclassified (RepeatModeler 2.0.4 plus RepeatMasker 4.1.2) — [PMC12360841](https://pmc.ncbi.nlm.nih.gov/articles/PMC12360841/)
- *Darevskia valentini* (Lacertidae; Genes 2022): about 41.5% repetitive, with about half of the repeats unclassified. LINEs about 12.9%, DNA TEs about 2.9%, SINEs about 1.8%, LTRs about 1% — [MDPI Genes 13:1569](https://mdpi.com/2073-4425/13/9/1569)
- Hox clusters in *D. valentini* carry dense repeat insertions (about 15% interspersed elements vs about 2% in human Hox loci). Clusters are up to about 1.4-fold larger than in human (HoxD), and up to 2.5-fold in green anole. The HoxC1 intron (about 9 kb) contains a LINE-2, and hAT transposons lie within or near several Hox genes. HoxA and HoxC were split across scaffolds, and HoxC1 and HoxC3 had to be found by targeted BLASTP rather than by the gene predictor — [MDPI Genes 2022](https://mdpi.com/2073-4425/13/9/1569)

**Microchromosomes, GC, gene density**
- In *Phrynosoma platyrhinos*, GC content and gene density are higher on microchromosomes than on macrochromosomes, and repeat density shows the opposite trend (20,764 genes annotated) — [PMC8848323](https://pmc.ncbi.nlm.nih.gov/articles/PMC8848323)
- In prairie rattlesnake (*Crotalus viridis*), microchromosomes have higher and more variable GC, notably high gene density and reduced repeat content. Several venom gene families sit in microchromosome regions studied with venom-gland Hi-C — Schield et al. 2019, *Genome Research* 29:590 — [PMC6442385](https://pmc.ncbi.nlm.nih.gov/articles/PMC6442385); [supplement](https://genome.cshlp.org/lookup/suppl/doi:10.1101/gr.240952.118/-/DC1)
- *Pogona*: 6 macro and 10 micro chromosome pairs. Median GC is 40.7–41.8% on macrochromosomes vs 42.6–47.6% on the other scaffolds — [PMC12360841](https://pmc.ncbi.nlm.nih.gov/articles/PMC12360841/)
- GC landscapes differ across squamates. In *Podarcis*, GC rises at chromosome tips, the inverse of *Sphaerodactylus* and *Naja*. In veiled chameleon, GC peaks mark ancestral fusion points and were used, with synteny, to split microchromosome scaffolds — [PMC10445521](https://pmc.ncbi.nlm.nih.gov/articles/PMC10445521/) (search-snippet level; not read in full)
- *Naja naja*: 2n = 38, with 7 macro pairs, 1 ZW pair and 11 micro pairs. The assembly is 1.79 Gb, scaffold N50 223 Mb, BUSCO 94.3% — Suryamohan et al. 2020, *Nature Genetics* — [PMC8075977](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8075977/)

**Sex chromosomes**
- *Pogona* ZW female near-T2T: the W-specific scaffold is 4.64 Mb with 7 annotated genes, and the Z-specific scaffold is 2.78 Mb with 7 genes, 4 shared with W. Both have about half autosomal read depth. Amh and AmhR2 copies are on Z and absent from W. The automated Augustus run fused Amh with its neighbours on the Z scaffold, so the Z had to be re-predicted with adjusted UTR hints, an example of manual curation needed on sex chromosomes — [PMC12360841](https://pmc.ncbi.nlm.nih.gov/articles/PMC12360841/). A companion ZZ-male assembly was published as Guo et al. 2025, *GigaScience*, giaf079 — [EurekAlert](https://www.eurekalert.org/news-releases/1094902)
- *Crotalus viridis*: the first complete snake Z with a recombining PAR, and partial dosage compensation — [NAU](https://experts.nau.edu/en/publications/the-origins-and-evolution-of-chromosomes-dosage-compensation-and-/); [UTA](https://www.uta.edu/news/news-releases/2019/03/29/castoe-venom-regulation-paper)
- *Podarcis raffonei* chromosome-level assembly includes Z and W — Gabrielli et al. 2023, *J. Heredity* — [PubMed 36866448](https://pubmed.ncbi.nlm.nih.gov/36866448/)

**Venom gene families**
- *Naja naja*: 23,248 protein-coding genes predicted. 12,346 venom-gland-expressed genes make up the "venom-ome", and 139 toxin genes were found, including 19 venom-gland-specific toxins (3FTx, SVMP, CRISP families mapped; 3FTx on chromosome 3) — [PMC8075977](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8075977/)
- General gene predictors handle toxin genes poorly. Compared with ordinary eukaryotic genes, toxins "may lead to incorrect or incomplete gene structures and wrong gene names". ToxCodAn-Genome (Nachtigall et al. 2024, *GigaScience*) uses curated full-length toxin CDS databases to find and model toxin loci, including truncated paralogs and pseudogenes. It was validated on 12 genomes (snakes, scorpions, Hymenoptera, etc.), with *Bothrops alternatus* as a new case study — [PMC10797961](https://pmc.ncbi.nlm.nih.gov/articles/PMC10797961)

**Corneous beta-protein (beta-keratin) and epidermal gene families**
- The snake EDC is syntenic with the green anole's and contains a continuous CBP sub-cluster: 35–36 CBP genes in python and cobra vs about 40 in green anole. A cysteine-rich claw keratin was inactivated in snakes — Holthaus et al. 2017, *Sci. Rep.* — [PMC5366951](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5366951/)
- Tuatara shares a lepidosaur CBP subcluster in which three CBP types are conserved — [PMC7393497](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7393497/)

**Gene loss: real losses vs artefacts**
- Snake stem lineage lost 2 of the 5 ancestral vertebrate visual opsins, and most snakes have rh1, sws1 and lws (Davies 2009; Castoe et al. 2013, *PNAS*, Burmese python). Rhodopsin kinase GRK1 was lost in snakes (Schott et al. 2018, *MBE*). The garter snake genome paper attributes visual and olfactory gene duplication and loss to a dim-light ancestry — [Anilios opsin paper, GBE](https://archive.lstmed.ac.uk/19578/1/evab253.pdf); [Schott 2018 MBE](https://academic.oup.com/mbe/article/35/6/1376/4904158); [Castoe 2013](https://www.igbb.msstate.edu/downloads/Castoe_et_al_2013.pdf)
- Snakes retain the canonical limb genes. Roscito et al. 2018 (*Nat. Commun.*, Hiller lab) found only one lost gene and instead thousands of diverged or deleted regulatory elements. They sequenced the fully limbed tegu *Salvator merianae* to serve as a limbed squamate reference — [MPI-CBG](https://www.mpi-cbg.de/news-outreach/news-media/article/regressive-evolution-limb-loss-in-snakes-and-degeneration-of-eyes-in-subterranean-mammals); [FAPESP](https://agencia.fapesp.br/research-explains-how-snakes-lost-their-limbs/29708)
- Salve, Vijay et al. ("Chromosomal rearrangements and segmental deletions contribute to gene loss in squamates", *BMC Biology* 2026, doi 10.1186/s12915-026-02540-8; bioRxiv 2025.07.03.663111) screened about 261–265 squamate chromosome or scaffold-level assemblies. They found 53 genes absent across Squamata but intact in tuatara and other vertebrates. 14 were lost without a paralog, 15 were lost with a retained paralog, and 24 were "unretrieved" (highly diverged or ambiguous). By mechanism, 36 were lost by segmental deletion and 17 by chromosomal rearrangement. Examples include IL34, STAP1, LAPTM5 and TNIP2 (macrophage regulators) — [bioRxiv](https://www.biorxiv.org/content/10.1101/2025.07.03.663111.full.pdf); [Sciety](https://sciety.org/articles/activity/10.1101/2025.07.03.663111)
- Methods they used to separate real loss from artefact: synteny-block comparison; sensitive searches of the assemblies plus raw short and long reads; HybPiper assembly of candidate genes directly from reads; multi-tissue transcriptome screening; long-read checks of assembly integrity at conserved-synteny loci; and a GC-content check. Most unretrieved orthologs were GC-neutral, so they were not explained by GC-rich "dark" regions. TOGA is mentioned only as background, not as the tool used — [Springer Nature Communities post, Feb 2026](https://communities.springernature.com/posts/looking-for-what-isn-t-there-exploring-gene-loss-in-squamate-lineages)
- Birds lost conserved syntenic gene clusters in rearrangement-associated regions, the comparison case used for squamates — [PMC4290089](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC4290089/)

**Low-quality legacy assemblies and annotations**
- A review notes that squamate assemblies were largely inadequate for genome-evolution questions because they lacked contiguity or annotation. Counting only high-quality assemblies gave 9 snake vs 16 lizard assemblies (2023) — [PMC10445521](https://pmc.ncbi.nlm.nih.gov/articles/PMC10445521/); [par.nsf.gov](https://par.nsf.gov/servlets/purl/10445590)

### Inferences
- In squamates, an absent gene in a new annotation should not be called a loss without read-level and synteny checks. The 24 "unretrieved" orthologs out of 53 show how often divergence alone defeats homology search, even at the scale of a whole order.
- Microchromosomes are gene-dense and GC-rich but less repeat-rich. With modern HiFi and Hi-C assemblies they are mostly assembled. With older short-read or 10x assemblies (e.g., *Darevskia valentini* scaffold N50 3.9 Mb, *Gekko japonicus*, *Protobothrops*), GC-rich gene-dense regions are the likely casualties. This is supported by the high-BUSCO HiFi RefSeq set vs the lower-BUSCO legacy set in Section 2, but no squamate-specific GC-dropout quantification was found.
- The many unclassified repeats (37–50%) mean that masking with only Dfam or RepBase libraries will under-mask squamate genomes. Under-masking inflates spurious gene predictions, and over-masking of unclassified elements that overlap genes, or of TE-derived exons, can delete real gene models.
- Venom genes, CBPs and chemoreceptors are tandem arrays with many pseudogenes. Both evidence-based pipelines and projection pipelines tend to merge, split or misname them, so dedicated tools (ToxCodAn-Genome) or manual curation are standard practice.

### Gaps
- No primary source fetched on olfactory receptor (OR) or vomeronasal receptor (V2R) annotation problems in squamates. The garter snake paper mentions olfactory gene duplication and loss only indirectly. Known literature (e.g., V2R expansion in snakes and lizards) was not verified in this session.
- No source quantified how much of the microchromosome gene content is missing from short-read squamate assemblies, unlike the bird "missing genes" literature.
- No verified data on Helitron or SINE content across squamates beyond the *Darevskia* (SINE about 1.8%) and *Pogona* figures.
- Specific SVMP, PLA2 and CTL tandem-array structures in *Crotalus* (e.g., Schield 2019 microchromosome venom clusters, Margres et al. 2021) were not read in full.

---

## 2. Available reference annotations for squamates (NCBI RefSeq / Ensembl), with quality

### Takeaway
As of 2026-12-10, NCBI RefSeq has annotated 47 squamate assemblies with the Eukaryotic Genome Annotation Pipeline (Gnomon). These include 11 *Podarcis* species, 3 other lacertids, many snakes and *Anolis*. Lizard RefSeq annotations reach about 97–98.5% complete BUSCO (sauropsida_odb10, protein mode), while snakes are consistently lower at about 93–97%. Ensembl release 116 has only 9 squamates, mostly old assemblies. There is no RefSeq or Ensembl annotation for any *Darevskia*, *Naja naja* (RefSeq), or chromosome-level *Varanus*.

### Cited Findings
**NCBI RefSeq squamate annotations** (source: [NCBI Datasets API, taxon 8509, assembly_source=refseq, has_annotation](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8509/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200), queried 2026-12-10; BUSCO = annotation BUSCO reported by NCBI, sauropsida_odb10, complete / missing):

| Species | Accession / assembly | Level | Annotation release | Protein-coding genes | BUSCO C / M |
|---|---|---|---|---|---|
| *Anolis carolinensis* | GCF_035594765.1 rAnoCar3.1.pri | Chr | RS_2024_02 | 20,447 | 97.4 / 2.2 |
| *Anolis sagrei* | GCF_037176765.1 rAnoSag1.mat | Chr | RS_2024_08 | 20,130 | 97.4 / 2.1 |
| *Pogona vitticeps* | GCF_051106095.1 PviZW2.1 | Chr | RS_2025_12 | 19,760 | 98.0 / 1.5 |
| *Eublepharis macularius* | GCF_028583425.1 MPM_Emac_v1.0 | Chr | RS_2023_03 | 20,469 | 98.2 / 1.5 |
| *Paroedura picta* | GCF_049243985.1 | Chr | RS_2025_09 | 20,165 | 97.6 / 1.8 |
| *Heteronotia binoei* | GCF_032191835.1 | Chr | RS_2023_10 | 20,682 | 97.6 / 2.0 |
| *Euleptes europaea* | GCF_029931775.1 | Chr | RS_2023_06 | 18,633 | 97.6 / 2.0 |
| *Sphaerodactylus townsendi* | GCF_021028975.2 | Chr | AR100 (2022) | 18,976 | 92.2 / 5.6 |
| *Gekko japonicus* | GCF_001447785.1 | Scaffold (N50 0.7 Mb) | AR100 (2016) | 19,476 | 93.2 / 3.7 |
| *Heloderma suspectum* | GCF_057233095.1 | Chr | RS_2026_06 | 21,551 | 97.5 / 1.7 |
| *Elgaria multicarinata webbii* | GCF_023053635.1 | Chr | RS_2024_02 | 19,563 | 98.2 / 1.6 |
| *Varanus komodoensis* | GCF_004798865.1 | Scaffold (N50 24 Mb) | AR100 (2021) | 17,968 | 96.1 / 3.1 |
| *Tiliqua scincoides* | GCF_035046505.1 | Chr | RS_2024_07 | 18,882 | 94.4 / 4.8 |
| *Hemicordylus capensis* | GCF_027244095.1 | Chr | RS_2023_02 | 21,239 | 98.0 / 1.6 |
| *Rhineura floridana* (amphisbaenian) | GCF_030035675.1 | Chr | RS_2023_12 | 20,552 | 97.5 / 2.0 |
| *Sceloporus undulatus* | GCF_019175285.1 | Chr | AR100 (2021) | 19,905 | 95.0 / 3.4 |
| *Sceloporus occidentalis* | GCF_023333645.1 | Scaffold | RS_2026_10 | 35,071 (outlier) | 98.5 / 1.1 |
| *Lacerta agilis* | GCF_009819535.1 rLacAgi1.pri (VGP) | Chr | AR100 (2020) | 20,325 | 97.6 / 2.0 |
| *Zootoca vivipara* | GCF_965207765.1 rZooViv2.hap1.1 (DToL) | Chr | RS_2026_09 | 20,782 | 97.7 / 1.7 |
| *Podarcis muralis* | GCF_964188315.1 rPodMur119.hap1.1 | Chr | RS_2025_12 | 20,953 | 97.7 / 1.7 |
| *Podarcis raffonei* | GCF_027172205.1 rPodRaf1.pri | Chr | RS_2023_02 | 20,895 | 98.1 / 1.6 |
| *P. erhardii, cretensis, filfolensis, melisellensis, vaucheri, liolepis, gaigeae, bocagei, tiliguerta, pityusensis* | GCF_964… / GCF_965… hap1 (DToL/ERGA-style tolids) | Chr | RS_2025_10–12 | 19,730–20,932 | 95.1–97.7 / 1.7–4.2 |
| *Thamnophis elegans* | GCF_009769535.1 rThaEle1.pri | Chr | AR100 (2020) | 18,900 | 94.0 / 5.1 |
| *Thamnophis sirtalis* | GCF_051295495.1 rThaSir2_p1.2 | Scaffold | RS_2026_08 | 20,250 | 95.7 / 3.6 |
| *Pantherophis guttatus* | GCF_059756535.1 | Chr | RS_2026_08 | 20,903 | 96.3 / 3.2 |
| *Pituophis catenifer annectens* | GCF_029215685.1 | Scaffold | RS_2025_01 | 17,434 | 89.8 / 9.4 |
| *Natrix helvetica* | GCF_964273705.1 | Chr | RS_2025_09 | 19,091 | 95.1 / 4.1 |
| *Ahaetulla prasina* | GCF_028640845.1 | Chr | RS_2023_07 | 18,292 | 93.4 / 6.0 |
| *Erythrolamprus reginae* | GCF_031021105.1 | Chr | RS_2024_12 | 19,996 | 93.9 / 5.2 |
| *Notechis scutatus* | GCF_049901735.1 rNotScu1.2 | Chr | RS_2026_08 | 18,538 | 94.1 / 5.1 |
| *Pseudonaja textilis* | GCF_049901715.1 rPseTex1.2 | Chr | RS_2026_08 | 18,458 | 94.7 / 4.5 |
| *Crotalus viridis* | GCF_059756665.1 UTA_croVir_4.1 | Chr | RS_2026_11 | 20,278 | 94.1 / 4.9 |
| *Crotalus tigris* | GCF_016545835.1 | Contig | AR100 (2021) | 19,653 | 95.8 / 3.6 |
| *Protobothrops mucrosquamatus* | GCF_001527695.2 | Scaffold (N50 0.4 Mb) | AR101 (2019) | 20,508 | n/a |
| *Vipera berus* | GCF_964194415.1 | Chr | RS_2025_08 | 18,732 | 94.7 / 4.3 |
| *Vipera ursinii* | GCF_947247035.1 | Chr | RS_2025_08 | 17,855 | 94.2 / 4.7 |
| *Candoia aspera* | GCF_035149785.1 | Chr | RS_2024_02 | 18,397 | 96.9 / 2.6 |
| *Python bivittatus* | GCF_059951505.1 Pbiv_v1 | Contig (N50 57 Mb) | RS_2026_09 | 19,475 | 97.0 / 2.3 |

- Older RefSeq releases still exist alongside newer ones, e.g., *Zootoca vivipara* GCF_011800845.1 (UG_Zviv_1, AR100) and GCF_963506605.1 (rZooViv1.1, RS_2023_10) — [NCBI Datasets Lacertidae](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/Lacertidae/dataset_report?page_size=500)
- **Ensembl (release 116, vertebrates)** includes only *Anolis carolinensis* (AnoCar2.0v2), *Pogona vitticeps* (pvi1.1), *Podarcis muralis* (PodMur_1.0), *Naja naja* (Nana_v5), *Notechis scutatus* (TS10Xv2-PRI), *Pseudonaja textilis* (EBS10Xv2-PRI), *Laticauda laticaudata* (latLat_1.0), *Varanus komodoensis* (ASM479886v1) and *Salvator merianae* (HLtupMer3), plus tuatara *Sphenodon punctatus* — [Ensembl REST info/species](https://rest.ensembl.org/info/species?division=EnsemblVertebrates). Ensembl annotates DToL genomes with its Gene Annotation System — [Ensembl DToL](https://projects.ensembl.org/darwin-tree-of-life)
- Annotation BUSCO vs assembly BUSCO, *Pogona* near-T2T (Patel et al. 2025): the authors' de novo annotation (Trinity transcripts from 22 RNA-seq samples, Augustus trained on 500 models, minimap2 splice alignment) reached only 87.7% complete (9.2% missing, sauropsida_odb10) from an assembly with 97.9% complete BUSCO — [PMC12360841](https://pmc.ncbi.nlm.nih.gov/articles/PMC12360841/). NCBI's RefSeq run on PviZW2.1 reports 98.0% complete — [NCBI Datasets](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8509/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200)
- *D. valentini* BRAKER2 annotation: 26,986 genes; BUSCO 87.6% complete, 8.4% missing (sauropsida_odb10, table value; text says 87.8%) — [MDPI Genes 2022](https://mdpi.com/2073-4425/13/9/1569)

### Inferences
- **Lizards vs snakes:** every RefSeq lizard annotation on a modern chromosome-level assembly is at 97–98.5% BUSCO complete. Every snake except *Candoia* and *Python* is at 93–96%, even on chromosome-level assemblies. Possible causes are real snake gene loss (some sauropsida BUSCOs are probably lost in snakes), greater divergence from the protein evidence, or snake-specific assembly difficulty. Snake BUSCO values should be benchmarked against snakes, not lizards.
- Lacertids are now the best-annotated squamate clade in RefSeq: 11 *Podarcis* species plus *Lacerta agilis* and *Zootoca vivipara*, each about 20–21k protein-coding genes. *Podarcis muralis* (RS_2025_12, rPodMur119), *P. raffonei*, *L. agilis* and *Z. vivipara* (RS_2026_09) are natural reference annotations for any lacertid projection or annotation run.
- Pipeline-built annotations by small groups (Augustus/BRAKER, about 87–88% BUSCO) trail NCBI Gnomon (about 98%) by about 10 points on similar assemblies. For a new squamate, projecting from or adding RefSeq lacertid or anole proteins is likely to beat de novo pipelines alone.
- *Sceloporus occidentalis* at 35,071 protein-coding genes is an outlier. It may reflect a merged or diploid scaffold set or a counting artefact, and it is not comparable with the others.

### Gaps
- Mean OMArk results for squamate annotations were not found. NCBI reports only BUSCO.
- *Naja naja* (Nana_v5) has an Ensembl annotation but no RefSeq annotation. Its quality relative to RefSeq elapids (*Notechis*, *Pseudonaja*) was not assessed.
- Whether Ensembl Rapid Release / Ensembl Beta has newer squamate annotations (e.g., DToL *Zootoca*, *Lacerta*, *Vipera*) beyond release 116 main vertebrates was not checked.

---

## 3. Published squamate genome projects and their annotation pipelines, evidence and QC

### Takeaway
Squamate genome papers from 2019 to 2026 used a mix of evidence-driven pipelines: BRAKER2/Augustus with RNA-seq and protein hints, CNAG combined pipelines (transcript alignments plus proteins plus ab initio, merged), MAKER-style workflows in the Castoe lab, and Trinity-to-Augustus training. Assemblies from VGP, DToL/ERGA and NCBI usually receive NCBI Gnomon annotations. Venom genomes add venom-gland transcriptomes and toxin-specific tools. Reported annotation BUSCOs are 87–98%.

### Cited Findings
- ***Podarcis lilfordi*** (Gómez-Garrido et al. 2023, *DNA Research* 30(3), dsad008, CNAG): one female; 10x linked reads, ONT and Hi-C; 1.5 Gb, N50 90 Mb, 99% assigned to chromosomes, >97% gene completeness. 25,663 protein-coding genes and 38,615 proteins (CNAG report: 25,678). The annotation combined transcript alignments, protein alignments and ab initio predictions, with STAR, StringTie, TACO and Portcullis cited. Short-read RNA-seq came from 5 tissues (heart, kidney, liver, lung, tail) of 5 specimens, plus pooled PacBio Iso-Seq — [PMC10214862](https://pmc.ncbi.nlm.nih.gov/articles/PMC10214862); [bioRxiv](https://www.biorxiv.org/content/10.1101/2023.02.15.528647.full.pdf)
- ***Podarcis raffonei*** (Gabrielli et al. 2023, *J. Heredity*): PacBio HiFi, Bionano and Arima Hi-C; 1.51 Gb; contig N50 61.4 Mb, scaffold N50 93.6 Mb; BUSCO 97.3%; includes Z and W. The gene annotation is the NCBI RefSeq run (GCF_027172205.1, 20,895 genes) — [PubMed 36866448](https://pubmed.ncbi.nlm.nih.gov/36866448/); [NCBI Datasets](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8509/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200)
- ***Darevskia valentini*** (Genes 2022, 13:1569): 10x Chromium plus Supernova2; 1.46 Gb, 32,139 scaffolds, N50 3.94 Mb, 3.73% N. RepeatModeler2 plus RepeatMasker. BRAKER2 on the soft-masked genome with STAR-aligned *D. valentini* RNA-seq hints and *Podarcis muralis* protein hints (a lacertid, not *Anolis*). eggNOG-mapper v2 functional annotation; miRNAs from *Anolis* miRBase hairpins. 26,986 genes; BUSCO (sauropsida) 87.6% complete — [MDPI](https://mdpi.com/2073-4425/13/9/1569)
- ***Pogona vitticeps*** near-T2T ZW (Patel et al. 2025, *GigaScience*): 1.75 Gb, scaffold N50 266.2 Mb, 26 gaps, GC 42.2%. Annotation used Trinity (22 RNA-seq samples: adult brain, liver, heart, gonad plus published embryonic gonad and brain), DIAMOND vs SwissProt to pick full-length transcripts, CD-HIT, minimap2 splice:hq, and Augustus 3.4.0 trained on 500 models, run in 20-Mb chunks with 2-Mb overlaps, with manual re-prediction of Z for Amh. 17,237 gene models; annotation BUSCO 87.7% vs assembly 97.9% — [PMC12360841](https://pmc.ncbi.nlm.nih.gov/articles/PMC12360841/)
- ***Plestiodon fasciatus*** (five-lined skink): first T2T chromosome-level skink reference (*G3*, Dec 2025). The authors note there were then only six published chromosome-level skink genomes — [par.nsf.gov](https://par.nsf.gov/servlets/purl/10660435) (search-snippet level)
- ***Naja naja*** (Suryamohan et al. 2020, *Nat. Genet.*): ONT, PacBio, Illumina, Chicago/Hi-C plus optical maps; 1.79 Gb; 23,248 genes. The annotation was supported by a large multi-tissue plus venom-gland transcriptome used to define the "venom-ome" and 139 toxin genes — [PMC8075977](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8075977/)
- ***Crotalus viridis*** (Schield et al. 2019, *Genome Research*): Illumina plus Hi-C chromosome-level assembly. RNA-seq across tissues and venom-gland Hi-C were used to place and study venom gene regulation. Now re-annotated by RefSeq on UTA_croVir_4.1 (RS_2026_11, 20,278 genes, BUSCO 94.1%) — [PMC6442385](https://pmc.ncbi.nlm.nih.gov/articles/PMC6442385); [NCBI Datasets](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8509/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200)
- **ToxCodAn-Genome** (Nachtigall et al. 2024, *GigaScience*) is designed as a toxin-specific add-on after a general annotation. It was benchmarked on 12 venomous genomes and is available on GitHub at pedronachtigall/ToxCodAn-Genome — [PMC10797961](https://pmc.ncbi.nlm.nih.gov/articles/PMC10797961)
- ***Phrynosoma platyrhinos*** chromosome-level assembly: 20,764 genes annotated — [PMC8848323](https://pmc.ncbi.nlm.nih.gov/articles/PMC8848323)
- ***Zootoca vivipara***: chromosome-level assembly (Yurchenko et al. 2020, *GBE*; UG_Zviv_1), later replaced by DToL rZooViv1.1 (2023) and rZooViv2 (2025, hap1/hap2), each with RefSeq annotations — [PMC7643610](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7643610/); [NCBI Datasets](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/Lacertidae/dataset_report?page_size=500). The DToL genome note for *Z. vivipara* is by Elmer & Smout (2026, *Wellcome Open Research*) — [eprints.gla.ac.uk](https://eprints.gla.ac.uk/389254/)
- **Consortia** visible in the NCBI submitter and ToLID fields: VGP (rLacAgi1, rThaEle1, rAnoCar3, rElgMul1, rHemCap1), Wellcome Sanger / DToL / ERGA-style tolids (rZooViv, rVipBer3, rVipUrs1, rNatHel1, many rPod… hap1 assemblies 2024–2025), Iridian Genomes (fragmented lacertid assemblies such as *Latastia*, *Heliobolus*), and national groups (IGB RAS for *Darevskia*; CIBIO for *Gallotia galloti*) — [NCBI Datasets](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/Lacertidae/dataset_report?page_size=500)

### Inferences
- The typical modern route for a squamate reference is HiFi plus Hi-C assembly (VGP, DToL or ERGA), followed by an NCBI RefSeq Gnomon annotation within about 0.5–2 years. Groups that annotate themselves (BRAKER2, Augustus) report lower BUSCO.
- Squamate projects chose a close-relative protein set (e.g., *Podarcis muralis* for *Darevskia*) rather than human or chicken. Relying on mammalian or chicken references is avoided because squamates diverged from birds about 280 Myr ago. The divergence date comes from general knowledge, not from a source fetched here.

### Gaps
- No verified squamate paper using MAKER, EVM or Liftoff was read in full. MAKER use by the Castoe lab and Liftoff use in pangenome or haplotype work are likely but unconfirmed in this session.
- No OMArk results for squamate annotations were found.
- SqCL (Squamate Conserved Loci) is a target-capture probe set, not an annotation resource. It was not researched further.
- Chinese reptile genome projects (e.g., multiple snake genomes from CNGB/BGI, *Takydromus*, *Eremias*) were not reached within the tool budget.

---

## 4. TOGA / TOGA2 in reptiles and squamate-specific reference choices

### Takeaway
As of 2026-12-08, the TOGA2 resource (Malovichko et al., bioRxiv 2026, 2,162 vertebrate assemblies) contains no squamate assemblies and no squamate reference. Its reptile coverage is turtles only, with two turtle references (European pond turtle and Macquarie river turtle), alongside chicken, emu, crow, zebra finch, kittiwake, mammals and fishes. Any TOGA2 run on a lizard is therefore a custom run. The nearest public precedents are chicken-referenced bird runs or turtle-referenced runs, both very distant from Squamata (archelosaur vs lepidosaur split, roughly 280 Myr; date from general knowledge, unsourced). A lacertid or anole RefSeq annotation would be the natural custom reference.

### Cited Findings
- TOGA2 preprint: "Accurate, comprehensive gene annotation and ortholog identification across thousands of vertebrate genomes with TOGA2" (Malovichko et al., bioRxiv, doi 10.64898/2026.06.30.735536, posted about 30 June 2026). Its features include exon-level orthology (513-fold less memory, 6.1-fold faster), human-trained SpliceAI-type splice models that generalise across vertebrates, handling of splice-site shifts, intron deletion and exonisation, gene-tree reconciliation, UTRs, V(D)J segments, and retrogene detection. It reports 2,162 assemblies (2,173 per an author post; 9,420 TOGA2 runs). TOGA2 generally gave higher gene completeness than transcriptome-informed RefSeq in mammals, birds, turtles and percomorph fishes — [Sciety](https://sciety.org/articles/activity/10.64898/2026.06.30.735536); [Senckenberg README](https://genome.senckenberg.de/download/TOGA2/README.txt)
- TOGA2 reference directories on the server (2026-12): human hg38, mouse mm10, cow, elephant, chicken (galGal7), crow, emu, kittiwake, zebra finch, pond turtle (HLemyOrbi1A, GCF_028017835.1), river turtle (HLemyMacqMac1, GCF_026122565.2), and five fishes. There is no squamate or lepidosaur reference — [Senckenberg TOGA2/TOGA2/](https://genome.senckenberg.de/download/TOGA2/TOGA2/)
- `assemblies_and_species.tsv` (2,504 rows, dated 2026-12-08) contains zero rows with Squamata in the taxonomic lineage. Sauropsid non-bird entries are Testudines only. A grep for squamate genera in the pond-turtle and chicken reference folders matched only birds and "snake-necked turtles" — [Senckenberg TOGA2 listing](https://genome.senckenberg.de/download/TOGA2/) (`assemblies_and_species.tsv`)
- `VGPtoTOGA2.tsv` maps VGP assemblies to TOGA2 for "mammal/bird/turtles" only — [Senckenberg README](https://genome.senckenberg.de/download/TOGA2/README.txt)
- UCSC GenArk TOGAv2 hub pages list chicken and crow as bird references and placental mammal references, with no reptile reference shown — [UCSC TOGAv2 hub example](https://hgdownload.soe.ucsc.edu/hubs/GCA/004/027/415/GCA_004027415.1/contrib/TOGAv2/TOGAv2.html)
- Hiller lab squamate work predating TOGA: Roscito et al. 2018 (*Nat. Commun.*) used whole-genome alignments to find diverged or deleted regulatory elements linked to snake limb loss (and eye degeneration in subterranean mammals). They sequenced the tegu *Salvator merianae* as a limbed squamate. The tegu assembly (HLtupMer3) is in Ensembl 116 — [MPI-CBG](https://www.mpi-cbg.de/news-outreach/news-media/article/regressive-evolution-limb-loss-in-snakes-and-degeneration-of-eyes-in-subterranean-mammals); [Ensembl REST](https://rest.ensembl.org/info/species?division=EnsemblVertebrates)
- The 2026 *BMC Biology* squamate gene-loss study (about 261–265 squamate genomes) did not use TOGA as its main tool. It relied on synteny, read-level searches, HybPiper and transcriptomes — [Springer Nature Communities](https://communities.springernature.com/posts/looking-for-what-isn-t-there-exploring-gene-loss-in-squamate-lineages)
- Squamate-specific reference choices in practice: *D. valentini* BRAKER2 used *Podarcis muralis* proteins as homology evidence and *Anolis* miRBase hairpins for miRNAs — [MDPI Genes 2022](https://mdpi.com/2073-4425/13/9/1569). Roscito et al. used the tegu as a limbed squamate anchor — [MPI-CBG](https://www.mpi-cbg.de/news-outreach/news-media/article/regressive-evolution-limb-loss-in-snakes-and-degeneration-of-eyes-in-subterranean-mammals)

### Inferences
- To run TOGA or TOGA2 on a lacertid such as *Darevskia*, the user must build their own reference, for example *Podarcis muralis* RS_2025_12, *Lacerta agilis* AR100, *Zootoca vivipara* RS_2026_09, or *Anolis carolinensis* RS_2024_02. They also need their own chain/net alignments, since no public squamate chains exist in the TOGA2 server's GenomeAlignments. Lacertid–lacertid divergence is shallow (tens of Myr), which is the regime where TOGA performs best. Using the chicken or turtle references would give far lower sensitivity on a lizard.
- Because squamates truly lack about 53 deeply conserved genes, a chicken- or turtle-referenced TOGA run would label those as "lost" or "missing". That is correct biology, but it must not be read as annotation incompleteness. A lacertid reference avoids this confound.
- TOGA2's human-trained splice models are reported to generalise across vertebrates. No squamate validation has been published, so performance on GC-rich lizard microchromosomes is untested.

### Gaps
- It is unknown whether the Hiller lab plans a squamate TOGA2 release. No announcement was found.
- No published squamate study using TOGA (v1) for annotation or gene-loss calling was found in this session.
- The TOGA2 server's `archive/` and `TOGA2integration/` folders were not inspected in detail.

---

## 5. Lacertid lizards specifically: assemblies and annotations available

### Takeaway
Lacertidae is well covered for *Podarcis*: 11 RefSeq-annotated species, mostly 2025 DToL/ERGA-type HiFi hap1 assemblies. *Lacerta agilis* (VGP 2019, RefSeq AR100) and *Zootoca vivipara* (three RefSeq-annotated assemblies, the newest rZooViv2 RS_2026_09) are also covered. *Darevskia* has 7 NCBI assemblies but no public gene annotation. Only *D. mixta* is chromosome-level (IGB RAS, 2026-11-20). The *D. unisexualis* assemblies are haplotype-resolved HiFi contig assemblies labelled maternal and paternal.

### Cited Findings
(All from [NCBI Datasets, Lacertidae and Darevskia](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/Lacertidae/dataset_report?page_size=500), queried 2026-12-10, unless noted)
- *Darevskia mixta* GCA_034641385.2 IGB_Dmix_DM1_2.0: chromosome level, scaffold N50 91.1 Mb, released 2026-11-20, not annotated.
- *Darevskia unisexualis* GCA_032766585.1 "D.uni.mHiFi.1.0" (contig N50 27.4 Mb) and GCA_032766555.1 "D.uni.pHiFi.1.0" (N50 15.1 Mb): contig-level, IGB RAS, 2023, not annotated.
- *D. valentini* GCA_034642135.1 Dar_val_2.0 (contig, N50 1.1 Mb, 2023) and GCA_024498535.1 Dval_245 (scaffold N50 3.9 Mb, 2022, Saint-Petersburg State University, the Genes 2022 paper; BRAKER2 annotation published with the paper but not in NCBI) — [MDPI](https://mdpi.com/2073-4425/13/9/1569)
- *D. armeniaca* GCA_034641395.1 (contig N50 3.1 Mb) and *D. nairensis* GCA_034642065.1 (contig N50 2.9 Mb): IGB RAS, 2023, not annotated.
- Earlier Darevskia resources: a WGS data note for *D. unisexualis*, *D. valentini* and *D. raddei* (BMC Res Notes 2022; fragmented, 491,482 contigs; transcriptomes processed with TransPi) and de novo transcriptomes for *D. unisexualis* and its parents (*Data in Brief* 2021) — [BMC Res Notes](https://dx.doi.org/10.1186/s13104-022-06228-4); [DOAJ](https://doaj.org/article/2cd34099c8084250b061b85dc31b36ce)
- *Lacerta agilis* GCF_009819535.1 rLacAgi1.pri (VGP, 2019, chromosome level, N50 86.6 Mb): RefSeq AR100 (2020), 20,325 protein-coding genes, BUSCO 97.6%. BioProject PRJNA614516 lists about 39,254 proteins — [NCBI BioProject](https://https.ncbi.nlm.nih.gov/bioproject/614516)
- *Lacerta viridis* and *L. bilineata*: 2018 contig assemblies (iDiv; N50 0.66 / 0.37 Mb), Illumina plus PacBio with transcriptome-supported annotation (Rogers et al. 2018, *GigaScience*) — [PMC6381762](https://pmc.ncbi.nlm.nih.gov/articles/PMC6381762)
- *Zootoca vivipara*: UG_Zviv_1 (2020, AR100), rZooViv1.1 (2023, RS_2023_10) and rZooViv2.hap1.1 (2025, RS_2026_09, 20,782 genes, BUSCO 97.7%) — NCBI Datasets
- *Gallotia galloti* GCA_042478105.1 (CIBIO, 2024, scaffold N50 58 Mb) has no annotation. Iridian Genomes added very fragmented *Latastia* and *Heliobolus* assemblies in 2024–2026.
- *Podarcis*: *P. muralis* (rPodMur119.hap1.1, RS_2025_12; the older PodMur_1.0 from Andrade et al. 2019 *PNAS* is in Ensembl 116), *P. raffonei*, *P. lilfordi* (CNAG own annotation, 25,663 genes), and RefSeq for *P. erhardii, cretensis, filfolensis, melisellensis, vaucheri, liolepis, gaigeae, bocagei, tiliguerta, pityusensis* — [NCBI Datasets](https://api.ncbi.nlm.nih.gov/datasets/v2/genome/taxon/8509/dataset_report?filters.assembly_source=refseq&filters.has_annotation=true&page_size=200); [Ensembl REST](https://rest.ensembl.org/info/species?division=EnsemblVertebrates); [PMC10214862](https://pmc.ncbi.nlm.nih.gov/articles/PMC10214862)
- A 2026 *Current Biology* viviparity-genomics paper (Xie et al.) compares *L. agilis* with *P. muralis* — [search snippet via eprints.gla.ac.uk results](https://eprints.gla.ac.uk/391150/1/391150.pdf) (not verified in full)

### Inferences
- For annotating *Darevskia* (Lacertini; sister to *Lacerta*/*Zootoca*/*Podarcis* within Lacertinae), the closest RefSeq-annotated references are *Lacerta agilis* and *Zootoca vivipara* (both Lacertini) and then *Podarcis* (also Lacertini). All are at about 97.6–97.7% BUSCO with about 20.3–21k genes. These are better TOGA/TOGA2 or Liftoff/miniprot references than *Anolis* (about 150+ Myr divergence; general knowledge, unsourced) or chicken.
- The *D. mixta* chromosome-level assembly (Nov 2026) is the only chromosome-scale *Darevskia* scaffold. It could serve as a scaffolding or synteny guide for the contig-level *D. unisexualis* haplotypes.
- The previous *Darevskia* annotation (BRAKER2, 87.6% BUSCO, 26,986 genes) is likely inflated by fragments. Its gene count is about 6–7k higher than the RefSeq lacertids at about 20–21k, with low BUSCO and a 3.9 Mb N50 assembly.

### Gaps
- Exact phylogenetic divergence times between *Darevskia* and *Lacerta*/*Zootoca*/*Podarcis* were not sourced in this session.
- No Ensembl, Ensembl Rapid Release or DToL annotation of *L. agilis* was found.
- No *Darevskia* or other lacertid T2T assemblies were found.
