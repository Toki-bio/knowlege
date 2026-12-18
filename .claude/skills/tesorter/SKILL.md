---
name: tesorter
description: Digest of TEsorter (zhangrengang/TEsorter, commit 6c14898, 2025-11-14), the HMM-based classifier of LTR/TE consensus sequences into Order/Superfamily/Clade using REXdb/GyDB protein-domain profiles. Use when reading, running or explaining TEsorter's source or output (.cls.tsv, .dom.gff3), its thresholds (E-value, coverage, probability, score), its voting and 'mixture' label rule, pass-2 BLAST label transfer, or when judging what a classifier like it can lend to SINEderella's subfamily assignment.
---

# TEsorter (all logic is in TEsorter/app.py, 1279 lines; Python, needs HMMER3, BLAST+ for pass 2)

What it does: input = TE consensus sequences (element mode) or a genome (-genome, 270 kb windows, 30 kb overlap).
Six-frame translation, `hmmscan --nobias --noali` against protein-domain profile HMMs (REXdb plant+metazoa default),
best hit per domain type, then one label per sequence from the domains found.

Pipeline (app.py line numbers at 6c14898):
1. pipeline() 201-343; Args 60-156 (defaults: -cov 20, -eval 1e-3, -prob 0.5, -score 0.1, pass-2 rule 80-80-80).
2. Chunking = parallelism: input split into 2 x processors chunks, each translated and scanned, domtbl files concatenated (hmmscan_pp 1107-1143).
3. Best hit per (sequence, domain type) over all six frames: _hmm2best 887-929; score = domscore / HMM length (902); a rival replaces the kept hit only if its score is higher AND same profile or overlapping on the sequence (918-924).
4. Filters: hmmcov >= 20 %, i-Evalue <= 1e-3, posterior >= 0.5, normalised score >= 0.1 (958).
5. Label: Classifier.identify_rexdb 494-528: most frequent clade among the hits; a single clade wins; several clades -> 'mixture', and the superfamily/order are also set to 'mixture' if they disagree. Complete = marker domains present in the family's ordered list (GAG PROT INT RT RH Copia; GAG PROT RT RH INT Gypsy). Strand '?' if domains disagree (471-474).
6. Pass 2 (275-318, classify_by_blast 417-433): sequences without any HMM label are BLASTed against the labelled ones of the same input; best hit with identity >= 80, query coverage >= 80, length >= 80 donates Order/Superfamily, clade 'unknown'.
7. Outputs: <prefix>.cls.tsv (#TE Order Superfamily Clade Complete Strand Domains), .dom.gff3, .dom.faa, .dom.tsv (id length evalue coverage probability score), .cls.lib (RepeatMasker library, id#Order/Superfamily/Clade, reverse-complemented when strand '-').
8. Uncertainty is words only: 'unknown', 'mixture', Complete no/unknown, '?' strand; no numeric confidence per sequence.

Traps: line 506 `counts[0] > counts[1]` compares the first two Counter values in insertion order, not the two largest. hmm2best default minscore/minprob (0.5/0.6) differ from CLI defaults (0.1/0.5); the CLI values are always passed. `-db sine` (AnnoSINE.hmm, 88 DNA profiles) forces no translation (260) and labels every hit just 'SINE' (490): no family information.

SINEderella comparison and ranked list of what could be borrowed: references/borrowable-for-sinederella.md.
Not read: modules/split_records.py, RunCmdsMP.py, LTR_retriever.py (helpers). Never run by the digest author.
