# Update 3 for reviewers (Qwen, ChatGPT): the cause is in the reads (2026-12-09)

Read FACTS.md section 7j (and 7i for how it was found). Short version: 92-97 % of the HiFi reads of data set A carry about 70 bp of an
Illumina TruSeq dual-index adapter at both ends (P5 or P7 at the start, the reverse complement at the end; median clip 68 bp, 99th
percentile 105 bp). hifiasm aligns overlaps end to end during correction, so most overlaps fail; trimming with hifiasm -z 50 or -z 100
restores alignment and recovers the test regions. The control data set has no such ends. A whole-genome test (-z 100) is running.

What the earlier answers got right: Kimi's H5 (technical sequence at read ends, hifiasm README advice on -z) and ChatGPT's deletion step
(normalize_ma_hit_t_single_side_advance), which is how the failed alignments turn into lost graph edges.

Questions (answer with sources; mark [SOURCE] with a link, [INFER] for your reasoning):
1. How do Illumina TruSeq dual-index adapters end up on both ends of PacBio Revio HiFi reads? Which library workflows produce this
   (for example a library built from PCR-amplified, Illumina-adapted DNA, a low-input or amplification protocol, a mix-up at the
   sequencing centre)? What other artefacts usually come with that workflow (PCR duplicates, chimeric reads joined at an adapter,
   GC or length bias), and how would one test for each in HiFi reads?
2. Best way to trim: hifiasm -z N (fixed length from both ends) versus adapter-aware trimming (for example cutadapt with both adapter
   sequences, linked adapters, error rate, minimum overlap; or other tools you can cite). Should reads with an adapter in the MIDDLE be
   split or discarded, and how common is that likely to be?
3. Which other assemblers or tools are known to be sensitive to untrimmed adapters at HiFi read ends (overlap-based correction,
   string-graph assemblers, polishers), and which tolerate them (as Flye and minimap2 did here)?
