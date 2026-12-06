---
title: EGFPTet, a fluorescent reporter for Alu and B2 retrotransposition, and the Alu-L1 dual-color assay - Amano et al. 2026
type: literature-digest
---

> Type: literature digest. Compiled 2026-12-06. Main text of the bioRxiv PDF read in full (text only; the figure panels were NOT viewed). Supplementary Table 1 (observed/expected counts, one sheet) and Supplementary Table 2 (a 13-sheet workbook: plasmid list plus the raw flow-cytometry counts behind every figure panel, with the authors' statistics) opened and recomputed in full. NOT opened: the PDF the bioRxiv page labels "Table 1" (`media-1.pdf`; the download hit bioRxiv's bot check on 2026-12-06 and was not retried). The page lists no Supplementary Figures 1-3 and no Supplementary Data 1, although the preprint mentions them. A preprint: not peer reviewed.
> Use when the topic is: testing whether a SINE (Alu, B2, Urop) can be mobilized by L1 ORF2p in cells, the poly(A) tract of Pol III SINEs, oligo(dT) capture of SINE RNA, real de novo Alu insertion junctions (TSD, target site, A-tail growth), or whether Alu and L1 compete for ORF2p.

# EGFPTet: fluorescent reporter for Pol III SINE retrotransposition

Amano S., Ohnishi K., Nishimori K., Miyoshi T. 2026. Dual-color fluorescent reporters resolve Alu and LINE-1 retrotransposition in single cells. bioRxiv, posted 28 Sep 2026. [doi:10.64898/2026.09.26.754642](https://doi.org/10.64898/2026.09.26.754642)
Local copy: `C:\work\library_pdfs\2026.09.26.754642v1.full.pdf`. Supplementary tables: `C:\work\library_pdfs\media-2.xlsx` (Supplementary Table 1), `C:\work\library_pdfs\media-3.xlsx` (Supplementary Table 2), downloaded 2026-12-06 from the bioRxiv supplementary-material page.

## In short

The older neoTet assay for Alu uses a *Tetrahymena* group I self-splicing intron (spliceosome-independent, so it works on a Pol III RNA) inside a neomycin-resistance gene and needs drug selection and colonies. The authors put the same kind of intron into EGFP (three insertion sites, 393/427/493 bp), placed in antisense between the 3' end of AluY and its encoded 44-A tract. EGFP turns on only after the RNA is spliced, reverse-transcribed and integrated, so green cells are read by flow cytometry. ORF2p alone drives it; the RT-dead mutant D702A gives background. Site 427 worked best and was used afterwards. A cyan version (mTurquoise2) was made by amino-acid changes without redesigning the splice junctions, and combined with a full-length L1 EGFP reporter (LRE3-mEGFPI) to score Alu and L1 events in the same cells.

## Findings worth remembering

- Alu-EGFPTet gives about the same fraction of green cells as the standard L1 reporter in HeLa-HA (L1 ~0.58 %). In HeLa-JVM, poorly permissive for Alu (Moldovan et al. 2024), the Alu reporter stays at background all through a 60 h time course while L1 works. Intron-free RT-PCR product is also seen in HeLa-JVM, so the block is not failed splicing.
- Five sorted, clonally expanded green clones carried full-length intron-free Alu-EGFPTet insertions: TSDs 10-18 bp, L1-endonuclease-type sites (TTTC/A, TTTT/A, AATT/G, TTCT/A, TTTA/G), poly(A) tracts of about 45-95 nt (from 44 encoded), some non-templated nucleotides at the 5' junction. Loci: *UBP1* intron, an L1PA11, *PPT1* exon, *REC114* intron, *UST* intron (main-text Table 1; junction sequences are in Supplementary Data 1, not posted).
- Knockdown of SRP9 or SRP14 cuts the signal to 10-20 %; MOV10 knockdown raises it 5.6-fold.
- AluY, AluYa5 and AluYb8 give fractions of the same order. Mouse **B2** (tRNA-derived) with human ORF2p gives ~0.2 % green, RT-dead gives background; lower than Alu under the same conditions.
- Deleting the Alu poly(A) tract takes the cyan signal to near background, with either L1 reporter.
- Cyan (Alu) fraction: ~0.12 % with wild-type L1 versus ~0.032 % with the ORF1p-mutant L1 (R261A/R262A), about four-fold. The mutant L1 itself gives only background green.
- Wild-type L1 gives ~7 % green regardless of Alu co-transfection; the authors report no significant drop (n = 3).
- The Methods state that Alu RNA has no post-transcriptional poly(A) tail but that its encoded 3' A tract lets oligo(dT) prime reverse transcription. No reference is given for this sentence.
- The Discussion names Urop (Kosushkin et al. 2026) as a future test substrate.

## Counts behind the "co-occurrence" claim (Supplementary Table 1, 1,000,000 cells per replicate)

| Assay | Rep | cyan events | EGFP events | observed dual | expected dual | obs/exp |
|---|---|---|---|---|---|---|
| Alu-L1 | 1 | 1,464 | 86,876 | 288 | 127.2 | 2.26 |
| Alu-L1 | 2 | 834 | 39,181 | 98 | 32.7 | 3.00 |
| Alu-L1 | 3 | 1,295 | 73,590 | 219 | 95.3 | 2.30 |
| Alu-Alu | 1 | 8,771 | 1,695 | 111 | 14.9 | 7.47 |
| Alu-Alu | 2 | 5,295 | 1,196 | 43 | 6.3 | 6.79 |
| Alu-Alu | 3 | 5,214 | 757 | 132 | 3.9 | 33.4 |

Expected = cyan x EGFP / total, which I recomputed and it matches. No test of observed against expected is given, only the ratios.

## Weaknesses (mine, marked)

- ⚠ **The independence null ignores transfection.** Both reporters need plasmid uptake, and uptake is very uneven between cells. Cells that took up both plasmids are over-represented among double-positives whatever the biology. The Alu-Alu assay (two Alu reporters, one ORF2p) shows excesses of 6.8-33x; in replicate 3, 17 % of the EGFP-positive cells are cyan-positive against a cyan base rate of 0.52 %, with the fewest EGFP events (757) but the most dual events (132). That pattern fits shared transfection or expression, or optical crosstalk. The abstract's "preferential co-occurrence" is therefore not supported; the authors do list transfection variation among limitations.
- **Spillover is not the explanation (checked in Supplementary Table 2, sheets "Fig. 5f,g,h Alu&L1" and "Sup. Fig. 3b,c,d Alu&Alu").** No compensation was applied, but the controls are posted: mock Alu + wild-type L1 (EGFP 4.7-9 %) gives 1-9 dual events per 500,000 cells (mean 0.00073 %, about 3.6 % of the 0.020 % seen with intact Alu); Alu without its poly(A) tract + wild-type L1 gives 0.00087 %; in the Alu-Alu assay the mock and poly(A)-deleted controls give 0 dual events except a single one (poly(A)-deleted Alu, RT-deficient ORF2, replicate 3). Note that the mock dual counts are still about 6x above independence (22 observed against 3.5 expected, pooled over the six technical replicates: cyan background events fall preferentially in bright EGFP cells), so the controls are small but not nil.
- ⚠ **Alu-Alu competition-like trend that is not poly(A)-specific:** Alu-EGFPTet falls from 0.29 % (mock) to 0.12 % with an intact second Alu (Welch ANOVA P = 0.065) and to 0.126 % with the poly(A)-deleted Alu, which cannot retrotranspose; the same drop with a non-mobile Alu points to plasmid-dose or transcription effects rather than ORF2p competition.
- ⚠ **The competition test has no power.** L1 sits at ~7 % and Alu at ~0.1 %, both overexpressed, n = 3 and Welch tests; "no significant reduction" does not argue against ORF2p competition (Doucet et al. 2015). The authors hedge this in the Discussion but not in the abstract.
- ⚠ **Non-significance is used as equivalence.** "Same order" for Alu subfamilies, "higher" for LRE3 versus L1.3 and the B2-versus-Alu comparison rest on n = 3 with no measurement of Pol III transcript level, so differences cannot be assigned to the element.
- ⚠ **Green cells under-count and bias the insertions.** No polyadenylation signal is on the reporter, so a cell is green only if the insertion lands where SV40 can drive EGFP; splicing may also be incomplete (acknowledged).
- ⚠ Only five insertions characterized, all from sorted green cells; what fraction of green cells carry a real insertion is not measured.
- ⚠ Positive fractions are 0.03-0.12 % and gates are set on the negative control, so "background" is defined by construction.

## What is useful for our SINE work

- **B2:** a tRNA-derived SINE is mobilized by human ORF2p in this system, poly(A)-dependent for Alu. Related to the B2-in-long-reads work (whole polyadenylated B2 molecules, `C:\work\rodents\b2_public\README.md`), but not the same thing: this paper relies on the *encoded* A tract of the Pol III transcript for oligo(dT) priming (uncited sentence), whereas the owner's public-read data show B2 tails that are added after transcription (not genomic) and longer than in size-matched RNAs. ⚠ Whether to write to the authors is the owner's decision; nothing has been sent. The owner's group has published on this: Borodulina OR, Kosushkin SA, Ustyantsev IG, Vassetzky NS, Kramerov DA. 2025. Analysis of RNA transcribed by RNA polymerase III from B2 SINEs in mouse cells. *Non-coding RNA* 11: 39, [doi:10.3390/ncrna11030039](https://doi.org/10.3390/ncrna11030039), PMID 40407597 (text opened in the local notes `C:\work\rodents\b2_public\alu_polyA_literature.md`); also Borodulina & Kramerov 2008 *RNA* 14: 1865, [doi:10.1261/rna.1006608](https://doi.org/10.1261/rna.1006608) (Pol III transcripts polyadenylated in an AAUAAA-dependent manner; abstract only in those notes). The owner's public-reads B2 manuscript is a draft (`C:\work\rodents\b2_public\manuscript\B2_polyA_NAR_draft_v2.docx`, 2026-12-04), not posted.
- **Urop:** named as a future substrate; the assay would test whether Urop (7SL-derived, dimeric, independently evolved) uses ORF2p. Their reference "Kosushkin et al., 2026" is the owner's paper: Kosushkin S, Vassetzky N, Borodulina O, Kramerov D. 2026. *BMC Biology* 24(1):78, [doi:10.1186/s12915-026-02550-6](https://doi.org/10.1186/s12915-026-02550-6) (open access, CC BY-NC-ND; Crossref-checked 2026-12-06).
- **Junction benchmark:** five real, in-cell, L1-type junctions with TSD, target site and A-tail growth, a small truth set for SINEstitch junction calling once Supplementary Data 1 is available.

## Checked against the raw sheets (Supplementary Table 2)

The numbers in the text match the sheets: L1.3 0.58 % (Fig. 2d); JVM Alu reporters 0.001-0.005 % (Fig. 2e); siSRP9 0.104 and siSRP14 0.189 of control, siMOV10 5.64-fold (one-sample t-tests against a control fixed at 1.0 with n = 3; MOV10 P = 0.043); AluY/Ya5/Yb8 0.56/0.61/0.68 % (Welch ANOVA P = 0.91); B2 0.19 % versus Alu 0.85 % in the same experiment (Welch P = 0.0019, B2 about 4.5x lower); the four cyan variants (Fig. 5b) are not significantly different (ANOVA P = 0.41), so "mTurquoise2 gave the highest average" rests on means alone; L1.3 versus LRE3 ORF2 P = 0.080 and 0.29 (not significant). The workbook gives plasmid names, not per-cell plasmid dose, so the transfection-heterogeneity question (first weakness above) cannot be tested from these data.

**Source requests:** the PDF labelled "Table 1" on the bioRxiv page (`media-1.pdf`, not opened), Supplementary Figures 1-3 and Supplementary Data 1 (junction sequences; not listed on the page); figure panels were not viewed. Cited but not opened: Doucet et al. 2015 (Alu/L1 competition), Moldovan et al. 2024, Dewannieux et al. 2003, Kosushkin et al. 2026.
