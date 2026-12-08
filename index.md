---
title: Knowledge base
home: true
---

Durable, readable write-ups worth keeping — mostly distilled from AI chat discussions. Browse by topic in the sidebar, or open a note from the cards below.

Program source digests (BLAST, BLAT, BWA, minimap2, ssearch36, HitSV, SINEderella, sear2k and others) are collected on the [Program digests](programs/) page.

## Literature digests

Catalogues of published papers, with verbatim quotes, DOIs and a note on whether each paper was read in full or as abstract only.

- [Published tests of PSMC, MSMC and SMC++](population-genetics/psmc-msmc-tests/) — 50 studies that tested how robust single- and few-genome demographic curves are, with the gaps nobody has tested (compiled 2026-11-22, extended 2026-12-04).
- [SINE master genes, subfamily succession and decay of copies](sines/sine-master-genes/) — 40 sources read in full: master gene versus many sources, how subfamilies follow one another, substitution and CpG rates, poly(A) tails, rebuilding the source sequence from decayed copies; each with weaknesses and contradictions (compiled 2026-12-04).
- [Beyond the consensus: linked letters in repeat alignments](sines/alignment-linked-letters-literature/) — sources behind the idea of showing which letters at which positions travel together across SINE copies (first called the "4D consensus"): Alu subfamily studies, covariation and compatibility, alignment and set displays, frequent and closed itemsets, concept lattices and stability, nulls and significance; 78 entries, each marked as read in full, by an agent, abstract only or not read, with weaknesses and contradictions (compiled 2026-12-04).
- [Cat genomes 2026: NUMTs, ONT-only assembly, jaguar reference](genomics/cat-genomes-numts-ont-assembly/) — MitoNumt (HiFi-checked *Panthera* mitogenomes, a complete mitogenome-length NUMT in every species, 23 contaminated NCBI mitogenomes), six assemblers on the same ONT simplex tiger reads (hifiasm `--ont` best), jaguar reference polished with another animal's reads; 3 papers read in full, weaknesses marked (compiled 2026-12-05).
- [TE presence/absence variants in the human pangenome (HPRC v1)](genomics/human-pangenome-te-variants-hprc/) — Shahatit et al. 2026 *Human Genomics*: 6,407 biallelic TE variants (4,573 Alu, 22 labelled MIR, no LF-SINE), frequencies, selection scans; the GitHub workbook holds every inserted sequence with GRCh38 coordinates; read in full, weaknesses marked (age model, MIR rows) (compiled 2026-12-05).
- [HiFi assembly at low coverage: hifiasm losing sequence, combining assemblers, rescuing leftover reads](genomics/hifi-assembly-low-coverage-combining-assemblers/) — hifiasm FAQ and issues, coverage benchmarks (Yu 2024, Rabanal 2022, Leonard 2022), contig-level union and gene recall (Icca), RagTag patch, quickmerge, Mabs, HiFiCCL; 8 papers read in full, hifiasm/Verkko papers not opened, weaknesses marked (compiled 2026-12-06).
- [Pol III A and B boxes: published sources, one by one](sines/pol3-boxes-literature/) — companion to the A/B box page: each paper of that research with the box strings and coordinates as printed, weaknesses, and where the 2026-10-25 notes were wrong; 25 library papers read in full so far, the remaining ~250 queued by priority (started 2026-12-04).
- [EGFPTet: fluorescent Alu / B2 retrotransposition reporter and the Alu-L1 dual-color assay](sines/alu-l1-dual-color-egfptet-reporter/) — Amano et al. 2026 bioRxiv: group I intron in EGFP, B2 works with human ORF2p, five real Alu junctions, Urop named as future substrate; text and Supplementary Tables 1-2 read, figures not viewed; the dual-positive "co-occurrence" excess has a weak null (transfection, no compensation) (compiled 2026-12-06).
- [A second genome assembly aligned to a reference, in a genome viewer, next to reads](genomics/second-assembly-aligned-in-genome-viewer/) — IGV cannot open two assemblies (its reference is the single coordinate system); JBrowse 2's SyntenyTrack draws the second assembly's aligned blocks on the reference axis "stacked and colored the way an alignments display draws reads"; Ribbon gives the query its own axis with reference lanes below; PAF/MAF/MUMmer-delta compared as viewer input (block, strand, MAPQ, cs-difference strings; what each cannot carry); the ViewAlign second-assembly design trace (compiled 2026-12-08).
