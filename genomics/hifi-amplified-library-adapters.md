---
type: literature-digest
topic: non-SMRTbell adapters left on amplified / low-input PacBio HiFi reads and assembler failure
date: 2026-12-09
status: finished 2026-12-09
---

## STATE
- Finished 2026-12-09. Opened and read: sources 1-7 below. Not opened: see Source requests.

## Summary
- Is our case described in a paper? No. I found no study, preprint or hifiasm issue that reports Twist / Illumina-type PCR adapters on most HiFi reads and an assembler (hifiasm) losing overlaps because of them.
- Closest matches: (a) the PacBio Ampli-Fi procedure (source 5) states the Twist adapters stay on the reads and must be removed after sequencing with lima, and that samples "must be barcoded with Twist UDIs, not the SMRTbell index"; a delivery demultiplexed by SMRTbell barcode only would leave them, which is the likely cause for data sets A / B. (b) duckdb-miint issue #139 (source 7) confirms Twist adapters (72 / 68 nt) "still attached" on HiFi reads and clipped with lima ASYMMETRIC.
- Near-miss: HiFiAdapterFilt (source 1) shows adapters cause assembly errors in HiCanu, hifiasm and IPA, but at at most 0.25 % of reads and only for the SMRTbell blunt adapter.
- hifiasm -z (source 2) is documented for short adapters at read ends; no source tests it on amplified libraries. No source found on Flye, Verkko or LJA sensitivity to read-end adapters.
- PCR duplicate rate for Ampli-Fi: 0.2-13 % depending on input and cycles (source 6, vendor, human DNA). No chimera rate found.

## Sources

### 1. Sim et al. 2022, HiFiAdapterFilt (near-miss)
- DOI: 10.1186/s12864-022-08375-1 (Crossref-checked: Sim SB, Corpuz RL, Simmonds TJ, Geib SM; BMC Genomics 23:157, 2022).
- Access: full text, read from open PDF copy https://d-nb.info/1258343649/34 (PMC page blocked by bot check).
- Summary: they screened 55 public HiFi data sets, found the SMRTbell blunt adapter in 53, and showed that adapter-containing reads cause assembly errors in HiCanu, hifiasm and IPA. They remove whole reads that contain adapter.
- Quotes:
  - "'PacBio Blunt Adapter' ... was found consistently in 53 out of 55 CCS datasets." (Background)
  - "the proportion of reads containing adapter sequence never surpassed 0.25%" (Results)
  - "we recommend a strict removal of an adapter containing read, versus an attempt at trimming out the adapter region" (Results)
  - "Each of the different assembly programs resulted in at least one of these errors, including HiCanu" (Results); error types: errant insertions, truncated duplicate contigs, mis-joins, inversions.
- Relevance: adapter at read ends can produce mis-joins and duplicated contigs, but the loss of overlaps seen in our case (adapters on nearly all reads) is a different regime. Only the SMRTbell blunt adapter is screened; PCR/Illumina-type adapters are not covered.
- Weaknesses / contradictions: low contamination only (<=0.25 %); older assemblers (hifiasm 0.14-era); the paper itself says read removal is best because trimming "could result in retention of chimeric molecules" - this conflicts with the simple trimming (-z) route when adapters are on 92-97 % of reads, where removal would discard the data. Not tested on amplified libraries.

### 2. hifiasm parameter reference, option -z (close for the fix, not for the failure)
- URL: https://hifiasm.readthedocs.io/en/latest/parameter-reference.html (documentation, not a paper; no DOI). Opened and read.
- Quotes: "This option remove INT bases from both ends of each read." / "Some old HiFi reads may consist of short adapters (e.g. 20bp adapter at one end)." / "For such data, trimming short adapters would significantly improve the assembly quality."
- Says nothing about low-input, amplified, or Illumina-type adapters (the page has no such text).
- Weaknesses: fixed-length trimming; the Galaxy VGP tutorial (training.galaxyproject.org, via search snippet only, NOT yet opened) says adapters have no fixed location in reads. Source request: open it.

### 3. hifiasm GitHub issue list, search "adapter" (list page only)
- URL: https://github.com/chhylp123/hifiasm/issues?q=adapter ; titles only, bodies not yet read: #780 "but the adapterLen set by user is: 0"; #605 "adapterLen mismatch". Both look like -z handling messages, not amplified-library reports. Bodies still to open.

### 4. hifiasm GitHub issues #605 and #780 (bodies opened; unrelated)
- URLs: https://github.com/chhylp123/hifiasm/issues/605 and /780. Both are errors "the adapterLen of index is X, but the adapterLen set by user is: 0" (index built with a different -z). #605 reply: about missing bin files. #780: no maintainer reply on the page. No Ampli-Fi or amplified-library report found among hifiasm issues matching "adapter" (searched via GitHub issue search page titles only; full issue search not exhaustive).
- Also hifiasm FAQ https://hifiasm.readthedocs.io/en/latest/faq.html : nothing on adapters; "If the assembly is too fragmented, users should check if HiFi data is good enough." and weird k-mer plots "usually indicate insufficient coverage or presence of contaminants."

### 5. PacBio, Procedure and checklist 103-648-000 REV06 AUG2026, "Amplifying genomic DNA for SMRTbell library preparation and HiFi sequencing" (CLOSEST MATCH for the cause)
- URL: https://www.pacb.com/wp-content/uploads/Procedure-checklist-Amplifying-genomic-DNA-for-SMRTbell-library-preparation-and-HiFi-sequencing.pdf (vendor document, no DOI; opened, full text).
- Summary: Ampli-Fi reads carry Twist universal adapters plus UDI primers; PacBio says they must be removed after sequencing with lima (SMRT Link "Demultiplex Barcodes" or command line), then PCR duplicates removed with pbmarkdups. Barcode set is Amplifi_TwistUDIadapters_noP7P5.
- Quotes (section A3 "Demultiplexing and PCR duplicate removal"):
  - "Samples must be barcoded with Twist UDIs, not the SMRTbell index, for this workflow."
  - "If SMRTbell indexes were used, first demultiplex the SMRTbell indexes, then demultiplex the Twist UDIs in SMRT Link after sequencing is complete."
  - "The lima command-line tool can also be used to remove Twist universal adapters and demultiplex Twist UDI primer sequences."
  - "Use the pbmarkdups tool (available via pbbioconda) to mark duplicates or remove PCR duplicate reads"
- Relevance: this is the official statement that the adapters are not removed by the instrument step and need a separate lima run. A facility that demultiplexed only by SMRTbell barcode would leave them, which matches data sets A / B. Whether our facility's files used this exact path is for the main session to check; the document does not say what happens to assemblers.
- Weaknesses: vendor document, no data on assembler effects; revision dated Aug 2026, older revisions may differ.

### 6. PacBio, Technical overview "Amplifying genomic DNA for SMRTbell library preparation and HiFi sequencing" 103-645-000 (duplicates; vendor)
- URL: https://www.pacb.com/wp-content/uploads/Technical-overview-Amplifying-genomic-DNA-for-SMRTbell-library-preparation-and-HiFi-sequencing.pdf (opened, full text; no DOI).
- Quotes (slide "Ampli-Fi data preparation workflow"): "prepare Ampli-Fi HiFi data for downstream secondary analysis applications by trimming PCR amplification adapters and removing PCR duplicate reads"; "Ampli-Fi HiFi read containing Twist universal adapter & Twist unique dual indexed (UDI) primer sequences" is the state before the lima step.
- PCR duplicates (slide "Example PCR duplication rates"): "PCR duplication rate ranges from ~0.3 - 12%"; table (human HG002 DNA): 1 ng/14 cycles 11.35-12.92 %, 5 ng/12 cycles 1.83-3.72 %, 20 ng/10 cycles 0.62-0.94 %, 50 ng/8 cycles 0.20-0.35 %.
- Also: "Demultiplexing rates are typically lower for Ampli-Fi libraries containing Twist UDI barcodes compared to nonamplified" libraries.
- Weaknesses: single high-quality human DNA sample, vendor numbers; not insect or degraded DNA. No chimera rate given in the parts read (slides not read exhaustively).

### 7. GitHub issue the-miint/duckdb-miint #139 (near-miss, same adapters)
- URL: https://github.com/the-miint/duckdb-miint/issues/139 (opened Jul 2026, author antgonza; opened, issue page).
- Quotes: "the twist adaptor is still attached and must be clipped during processing."; Twist set "dual-indexed Illumina/TruSeq-style full-length adapters"; lima used with "--hifi-preset ASYMMETRIC (different adapter at each end)".
- Relevance: independent confirmation that Twist adapters stay on HiFi read ends and are clipped with lima ASYMMETRIC. Adapter sequences listed there: F 72 nt, R 68 nt (the 68 nt matches our length). No assembly effect discussed; the issue is unresolved (labels "question", "needs-decision").
- Weaknesses: software issue thread, not a study; no assembler data.

## Source requests (not opened; content not guessed)
- PMC8864876 / Springer page of HiFiAdapterFilt blocked by bot check; read via open PDF copy only. Supplementary Tables S1-S4 (adapter location, contig statistics) not opened.
- Kingan et al. 2019, Genes, PMC6357164 (single-insect HiFi, unamplified, 100 ng) and its bioRxiv 499954, and the PacBio ultra-low-input blog pages: only seen in search results, not opened; relevant for ultra-low-input libraries (PCR adapters of the UL protocol), not yet checked for adapter statements.
- Galaxy Training VGP tutorial (training.galaxyproject.org/.../vgp_genome_assembly) says adapters have no fixed location in HiFi reads: seen in search summary only.
- Microbiology Resource Announcements 10.1128/mra.00971-26 (Twist + lima + pbmarkdup pipeline, Crossref shows a bacterial genome announcement) and PMC13757455: PMC blocked, not read.
- HiCanu paper (Nurk et al. 2020, Genome Res., PMC7545148) on overlap-based trimming of adapters: seen in snippet only; HiFiAdapterFilt (source 1) quotes that HiCanu has a trimming step.
- PacBio lima and pbmarkdup README / SMRT Link user guide v25.1: not opened. Full hifiasm issue search (bodies) for "Ampli-Fi", "low input", "PCR": only titles of "adapter" matches seen.
- Verkko, LJA, IPA, Flye adapter sensitivity, CiFi, Kinnex: no source found.
