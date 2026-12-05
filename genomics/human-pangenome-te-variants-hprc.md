---
title: TE presence/absence variants in the human pangenome (HPRC v1) - Shahatit et al. 2026
type: literature-digest
---

> Type: literature digest. Compiled 2026-12-05. Main text read in full (the Springer "Article in Press" PDF, 17 pages); the supplementary workbook from the authors' GitHub repo opened and counted; the PDF supplement (Supplementary Figs. A-K) not opened.
> Use when the topic is: polymorphic Alu / L1 / SVA insertions in humans, human pangenome (HPRC) transposable-element (TE) variants, MIR presence/absence in humans, selection scans on TE insertions, a ready table of polymorphic Alu sequences with GRCh38 coordinates.

# TE presence/absence variants in the human pangenome (HPRC v1)

Shahatit S., Monlong J., Makova K.D., Fiston-Lavier A.-S. 2026. Patterns of transposable element variations in the human pangenome reference consortium v1 dataset. *Human Genomics* (Article in Press, published 12 Nov 2026). [doi:10.1186/s40246-026-01064-0](https://doi.org/10.1186/s40246-026-01064-0). Read in full.
Local copy: `C:\work\ALU_audit\literature\shahatit_2026_humgenomics.pdf` (row 37 of `C:\work\ALU_audit\literature\SOURCES.md`).
Code and tables: [github.com/asfistonlavie/HPRCv1_MEI](https://github.com/asfistonlavie/HPRCv1_MEI); workbook copied to `C:\work\ALU_audit\literature\supp\shahatit_2026\supp_data_Rdataframes_HumGenom.xlsx` (downloaded 2026-12-05).

## In short

The authors took the HPRC v1 Minigraph-Cactus graph built on GRCh38 (44 phased diploid assemblies plus CHM13). They kept insertion/deletion variants of 100 bp to 10 kb, annotated them with RepeatMasker 4.1.5 and the RepBase human library, and dropped every multiallelic site. That leaves **6,407 biallelic TE presence/absence variants**. For these they report allele frequency in Africans (23) vs non-Africans (21), divergence-based age, gene location, recombination rate, rGREAT/GO enrichment and three selection scans: F<sub>ST</sub> (fixation index), haplotype tests (iHS = integrated haplotype score, XP-EHH = cross-population extended haplotype homozygosity) and Ohana.

## Findings worth remembering

- 82.97 % of variants are rare (< 5 %), 3.65 % fixed (≥ 95 %). Africans carry more TE insertions per person (mean 601.1 vs 437.2).
- 154 loci in the top 1 % of at least one selection scan: 68.2 % Alu, 18.2 % L1, 3.9 % SVA. 18 polymorphic loci pass all three combined filters; five are intronic: *INCENP*, *SESTD1*, *PLCB1*, *SULF1*, *ZNF529*.
- Three exonic insertions: an L1 in *SRD5A2* (frequency 99 %), and Alu in *SNX31* and *ADGRE2* exon 18. The *ADGRE2* Alu has an open reading frame of ~40 amino acids, but both Alu insertions are rare (0.01).
- Counted from the supplementary workbook, Sheet1 (`super_freq_anno_v2026_chr_length`, 6,407 rows; my count with openpyxl on 2026-12-05):

| Class (column ANNO) | Variants |
|---|---|
| SINE/Alu | 4,573 (4,017 rare, 469 polymorphic, 87 fixed) |
| LINE/L1 | 1,062 |
| Retroposon/SVA | 372 |
| LTR/ERV | 299 |
| DNA/misc | 46 |
| LINE/misc | 32 |
| SINE/MIR | 22 |
| LTR/misc | 1 |

  Allele type (column TE_allele): 5,806 with the TE on the alternative allele (absent from GRCh38), 575 with the TE in GRCh38, 26 marked "Questioning_both_large".

## What is useful for the Alu / MIR work

- **A ready table of polymorphic Alu with sequences.** Sheet1 gives, for each variant, the GRCh38 position, the full REF and ALT allele sequences (the inserted Alu including its poly(A) tail), size, frequency and class. That is 4,573 Alu, most of them young and absent from GRCh38. They could serve as a population set of young Alu insertions to compare with the T2T-CHM13 subfamily calls (an idea, not done).
- **MIR:** 22 variants are labelled SINE/MIR, 102-412 bp long; 10 are polymorphic and 1 fixed, the rest rare. MIR stopped moving long ago, so these cannot be young MIR insertions. ⚠ My reading, not checked: they are more likely deletions or other structural variants that contain an old MIR fragment, or labelling artefacts of the variant-level annotation. The paper does not discuss them. Their coordinates are in Sheet1.
- **LF-SINE / AmnSINE:** not mentioned anywhere in the paper or in the workbook's class list.

## Weaknesses (mine, marked)

- ⚠ **Ages.** Divergence from the consensus is turned into time with the per-birth *retrotransposition* rate of Feusier et al. 2019 ([doi:10.1101/gr.247965.118](https://doi.org/10.1101/gr.247965.118)). That is a rate of new insertions, not a substitution rate, so the "divergence age" has no clear meaning. In the workbook (Sheet5), 2,734 of the 3,963 Alu with a divergence value have divergence 0, and the sheet holds 4,814 `#NUM!` cells. The age-based outlier test rests on these numbers.
- ⚠ Multiallelic sites are removed (the authors say these include composite TEs), and all variants are projected onto GRCh38. Complex and nested loci, often the interesting ones, are therefore missing.
- ⚠ RepBase library, not Dfam. One class is given per variant; the paper does not explain how a variant made of several repeats gets its label (relevant to the MIR rows above).
- ⚠ Small sample (47 individuals) split into two superpopulations, so the selection scans have little power. The rule "top 1 % in at least one test" flags loci by chance too; no false-discovery control is applied to the combined list of 154.
- ⚠ The paper calls itself the "first comprehensive analysis" of TE variants in HPRC v1. It does not cite Zhuo et al. 2026 *Genome Research* ([doi:10.1101/gr.281571.125](https://doi.org/10.1101/gr.281571.125)), which studies polymorphic TE insertions in the same pangenome resources (methylation).

## References in it that touch SINE work

- Lowe C.B., Haussler D. 2012. 29 mammalian genomes reveal novel exaptations of mobile elements for likely regulatory functions in the human genome. *PLoS ONE* 7: e43128. [doi:10.1371/journal.pone.0043128](https://doi.org/10.1371/journal.pone.0043128) (cited by them; not read here).
- Doronina L. et al. 2019. True homoplasy of retrotransposon insertions in primates. *Syst Biol* 68: 482-493. [doi:10.1093/sysbio/syy076](https://doi.org/10.1093/sysbio/syy076) (cited by them; not read here).

The other 61 references are on pangenomes, population genetics, enrichment tools and TE reviews.

**Source requests:** the supplementary PDF (Figs. A-K; Fig. G = old low-frequency insertions, Fig. J = the 18 combined loci) was not opened.
