---
title: Cat genomes 2026 - NUMTs in Panthera mitogenomes, ONT-only near-T2T tiger, jaguar reference
type: literature-digest
---

> Type: literature digest. Compiled 2026-12-05. All three papers read in full text from PubMed Central (main text only; supplements not opened).
> Use when the topic is: cats / Felidae / *Panthera*, comparing genome assemblers or assemblies, NUMTs (nuclear copies of mitochondrial DNA), mitogenome assembly or validation, ONT-only assembly, polishing with reads from another individual.

# Cat genomes 2026: NUMTs, ONT-only assembly, jaguar reference

## 1. MitoNumt: HiFi reads separate the true mitogenome from NUMTs (*Panthera*, *Puma*)

Cao R., Xin T., Hao Y., Hu Y. 2026. MitoNumt: A Workflow for Recovering Mitochondrial Genomes From Long-Read Data and Detecting NUMT Contamination in Mitochondrial Genome Assemblies. *Molecular Ecology Resources* 26(7): e70211. [doi:10.1111/1755-0998.70211](https://doi.org/10.1111/1755-0998.70211) (PMC13643347). Read in full.

**In short.** PacBio HiFi reads long enough to span the whole mitogenome (~16.5 kb) are used to build a "HiFi-supported" mitogenome and the consensus of every NUMT; published mitogenomes are then aligned to these and every base that matches a NUMT instead of the mitogenome is flagged.

**Findings worth remembering**
- Each of the five *Panthera* species (lion, tiger, jaguar, snow leopard, leopard) has **one complete, mitogenome-length NUMT** (16,494–16,783 bp) plus 24–29 partial ones (170–4,415 bp). Puma: longest 15,961 bp, rebuilt from five fragments on different chromosomes. Quote: "the chromosomes containing the complete NUMT reference sequences in snow leopard, lion and tiger are not homologous to those in jaguar".
- Before this, the longest felid NUMTs reported were 12.5 kb (tiger, Kim et al. 2006) and 7.9 kb (domestic cat, Lopez et al. 1996).
- **23 contaminated mitogenomes in NCBI** (total/contaminated): tiger 53/4, snow leopard 157/3, leopard 49/5, lion 42/3, **jaguar 18/8**, puma 25/0; 3–416 contaminated bases each. Most contamination comes from the complete NUMT.
- Tools that still let NUMT bases through: NOVOPlasty (PP420036, PP646766), Geneious (NC_022842.1 = the jaguar RefSeq mitogenome; KF483864.1), and the NuMtParser + MIA dual-mapping workflow (5 of 13 jaguar mitogenomes: OR863190, -91, -93, -94, -95).
- NUMT-based trees: windows over 5 kb recover the accepted *Panthera* species tree in 95 % of trees; mitogenome tree differs (snow leopard - lion/leopard introgression).

**Method (how it actually works)**
- minimap2 HiFi reads to a reference mitogenome; spanning reads chosen **by eye in IGV**; 3–5 reads per mitogenome; read ends rotated with SeqKit, MAFFT, viewed in MEGA; pick reads with lowest NM.
- Mitogenome vs the species' long-read assembly (minimap2, hits > 150 bp). "Extension" strategy: hit ± 2 kb, find reads spanning flank + NUMT in IGV. "Non-extension": hit only, keep reads with identity > 98 %.
- Consensus at 80 % per NUMT; drop NUMTs with < 10 variant sites and < 1 % divergence from mtDNA.
- Contamination call: MAFFT of NUMTs + true mitogenome + tested mitogenomes; site called NUMT-derived when 150 bp flanks match the NUMT (`numt_base_from_msa.py`, flank=150, min_ratio=1, min_sites=150; first/last 1,500 bp deletion blocks ≥ 10 bp ignored because of D-loop length variation).
- HiFi datasets used, useful as public material: jaguar SRR35809846, SRR35809848 on assembly GCA_046562875.2 (a HiFi chromosome-level jaguar assembly, newer data than the 2026 ONT reference below); lion SRR28532995; tiger CRR1386104; snow leopard SRR31392934; leopard SRR19888642; puma SRR35760481-83.

**Weaknesses (mine, marked)**
- ⚠ Several steps are manual (IGV read picking, MEGA inspection, manual recovery of false negatives). Not a push-button workflow despite the name.
- ⚠ Consensus NUMTs hide NUMT polymorphism; the authors show a missed site (Fig. S1) and admit "we cannot determine whether MitoNumt is able to check all NUMTs". No benchmark with known truth.
- ⚠ The complete NUMT sits on non-homologous chromosomes in jaguar vs other *Panthera*, so these are probably independent insertions, i.e. not orthologous. Building a species tree from them and calling it "consistent with the accepted phylogeny" mixes the mtDNA lineage at insertion time with species history; the paper does not discuss this.
- ⚠ Heteroplasmy is not addressed: a site with mixed reads is read only as NUMT vs mtDNA; real heteroplasmy and NUMT reads are not separated.
- ⚠ Code availability not stated in the main text I read (scripts named: `extract_high_identity_reads.py`, `numt_consensus_from_msa.py`, `numt_ref_dif.py`, `numt_base_from_msa.py`). **Source request:** data-availability statement / repo link.

## 2. Sumatran tiger near-T2T from ONT simplex reads only: assembler comparison

Dean L.L., Holmes N., Dobbs P., Loose M. 2026. The tiger who came to T2T: Telomere-to-Telomere genome assembly of the Sumatran tiger (*Panthera tigris sumatrae*) using nanopore simplex reads. *BMC Genomics* 27. [doi:10.1186/s12864-026-12703-0](https://doi.org/10.1186/s12864-026-12703-0) (PMC13047762). Read in full.

**In short.** 158 Gb (~64x) ONT R10 simplex, read N50 42 kb, one female, blood; plus 27 Gb (~11x) duplex used only for checks. Same reads assembled six ways. Error correction before assembly wins.

| Assembly (simplex only unless noted) | contigs | contig N50 | QV | T2T contigs |
|---|---|---|---|---|
| hifiasm 0.24, no ONT mode | 4,023 | 0.66 Mb | 33.0 | 0 |
| hifiasm simplex + duplex | 856 | 6.8 Mb | 38.8 | 0 |
| Flye 2.9.3 (`--nano-hq --min-overlap 10000 --iterations 5`) | 89 | 64.9 Mb | 44.3 | 1 |
| NextDenovo (default) | 40 | 139.8 Mb | 44.0 | 9 |
| HERRO → hifiasm `--write-ec` / `--dbg-ovec` → RAFT → hifiasm `-r 1` | 94 | 139.8 Mb | 49.2 | 9 |
| **hifiasm `--ont`** (default) | 55 | **142.2 Mb** | 47.9 | 9 |

(Tables 1 and 3 of the paper; contigs < 100 kb removed; QV by Merqury with duplex k-mers.) After homology scaffolding (RagTag on the tiger haplome GCA_018350195.2) HERRO and hifiasm-ONT have 17 of 19 chromosomes T2T.

**Practical points**
- hifiasm `--ont` was also by far the cheapest in compute (Table S3); Flye among the slowest.
- **Adding duplex to HERRO-corrected simplex made the assembly "significantly worse"**; polishing hifiasm-ONT with duplex via medaka **lowered** QV. Don't assume extra/better reads help.
- Basecalling: Dorado 0.5.3, `dna_r10.4.1_e8.2_400bps_sup@v4.1.0`, with 5mCG_5hmCG calls. **Raw pod5 deposited**: ENA PRJEB74210, ERR12834989–ERR12834997 - a public cat ONT signal set with methylation.
- Hi-C from another tiger (SRR8616865), bwa-mem `-SP5`, MAPQ ≥ 30, YaHS 1.2.2; Hi-C vs homology scaffolding agree except a large translocation on E1.
- Two inversions cat vs tiger (end of D4: UAP1L1, MAN1B1, DPP7; start of E2).
- Scripts: https://github.com/lldean18/OrgOne_scripts/tree/main/sumatran_tiger

**Weaknesses (mine, marked)**
- ⚠ QV comes from 11x duplex k-mers of the same platform: shared ONT systematic errors (homopolymers) can be invisible to it. No Illumina for this animal.
- ⚠ QUAST against the domestic cat: "misassemblies" and mismatches there are mostly cat–tiger divergence, not errors; only the tiger-haplome comparison is informative.
- ⚠ "T2T" is counted by TeloExplorer telomere repeats at contig ends; centromeres and satellite arrays are not validated separately.
- ⚠ The E1 rearrangement unique to this tiger is not resolved (individual variant vs misassembly; authors say so).

## 3. Jaguar chromosome-level reference (ONT + Illumina from different animals)

Cruz F., Gómez-Garrido J., Vlasova A., …, Gabaldón T. 2026. Chromosome-level assembly and annotation of the Jaguar (*Panthera onca*) genome. *BMC Genomic Data* 27. [doi:10.1186/s12863-026-01455-1](https://doi.org/10.1186/s12863-026-01455-1) (PMC13548542). Read in full (short Data Note; detailed methods supplement figshare 10.6084/m9.figshare.29665997 not opened).

- mPanOnc3.5, ENA GCA_965177595. ONT 93 Gb MinION from female "Gorda"; Illumina 66 Gb from male "Tango"; Hi-C from a third female (DNA Zoo, SRR11097150-53). Flye 2.8.3 (`-i 2 --min-ovlp 5000`) → NextPolish 2× ONT + 2× Illumina → purge_dups → contaminants and "a mitochondrial insertion" removed → YaHS → PretextView. Contig N50 48.04 Mb, 18 autosomes + X.
- ⚠ **Polished with another individual's reads**; authors: the reference "contains some 'donor-specific' alleles from another population". Do not call heterozygosity / PSMC / ROH on it as if it were one animal.
- Nothing on repeats, SINEs, mtDNA or demography in the main text.

## Cross-links in this collection

- Demography caveats: [Published tests of PSMC, MSMC and SMC++](../population-genetics/psmc-msmc-tests/)
- Duplex reads: [Twin-strand duplex sequencing](../sequencing/duplex-sequencing/)
