# How to find every SINE copy in a genome much faster than now? (for ChatGPT and Qwen, 2026-12-12)

You have not seen this project before. Please think about the problem from the beginning and propose your own approach.
You cannot run anything on our data; we run the tests you propose and send back the numbers. The last section ("Appendix:
what we tried so far") describes our own ideas. Please write your proposal **before** reading it, then read it and say
where you agree or disagree.

## 1. The problem

A SINE (short interspersed element) is a retrotransposon of about 100-400 bp. One mammal genome holds 10^5 to over 10^6
copies of one SINE family. Copies differ from their family consensus by 0 % (young) to more than 30 % (old) through
substitutions and small indels. Many copies are truncated, some are composites of two SINEs, and some sit inside satellite
arrays or next to other repeats.

Our pipeline (SINEderella) starts from a small set of SINE consensus sequences (the "bank", here 8 sequences of 142-349 bp)
and must find **every copy** in the genome. For each copy it needs coordinates, strand and a score. The later stages depend
on finding them all: subfamily voting, flank tests for unique insertion sites, and orthology between species. The search is
the slowest part and is run on many genomes, so we want it **much faster without losing copies**.

## 2. How it is done now (the reference method)

The tool is `sear`, a bash wrapper around ssearch36 (full Smith-Waterman, FASTA package 36.3.8g). Per query consensus:
1. The genome is cut into overlapping windows of 2.5-3 kb (the window bank is 1.25 x the genome), split into 20 parts.
2. A per-query score cut is set: ssearch36 against 2,000 shuffled windows. The cuts were 56-80 bits here.
3. `ssearch36 -g -3 -Q -n -z 3 -E 1e-6 -w 95 -W 70 -m 8C query part 3` is run on each part, with 48 threads.
4. Hits are kept if they have at least 65 % identity and cover at least 80 % of the query length.
5. Hits are merged across queries and windows into loci. Partial copies are caught by also searching pieces of composite
   consensuses as queries of their own.

On the test genome, the search of 10 queries (8 consensuses + 2 composite pieces) took **45 min on 48 threads** (2.5-7 min
per query). A satellite screen took another 42 min. The run produced 1,868,102 merged loci and 1,794,521 copies after the
later steps. Hits per query ranged from 268,856 to 1,345,840.

## 3. The test genome

- Hedgehog, *Erinaceus europaeus*, assembly mEriEur2.1 primary (RefSeq, public), 2.72 Gb, 1,174 records.
- Its SINEs are dense: **75 % of all non-overlapping 2.5-kb windows contain at least one found copy.**
- Copy similarity to the consensus, measured as `sim_ratio` = copy's Smith-Waterman score against its consensus divided by
  the consensus's self-score (this falls with divergence and with truncation):

  | sim_ratio | copies |
  |---|---|
  | >= 0.9 | 20,477 |
  | 0.8-0.9 | 102,232 |
  | 0.7-0.8 | 300,292 |
  | 0.6-0.7 | 355,612 |
  | 0.5-0.6 | 322,154 |
  | < 0.5 | 339,714 |
  | not assigned to a subfamily | 354,040 |

  Most copies are old.

## 4. Hardware

A shared server with 128 cores and plenty of RAM; typically 40-50 cores are already busy with other jobs. A Slurm cluster is
also available. Genomes are 1-5 Gb. Banks are usually 2-30 consensuses.

## 5. What we can measure for you

Against the ssearch36 copy set above (the "truth", with its own limits: it only contains copies with at least 65 % identity
and at least 80 % of query length), we can report:
- recall by `sim_ratio` bin;
- copies found that are not in the truth (and then check them with ssearch36);
- coordinate agreement;
- wall and CPU time, and peak RAM.

We also have a planted-truth toy genome generator, so copies at known divergence can be planted.

## 6. Questions

1. What search design would you use to find all copies with at least 65 % identity over at least 80 % of a 100-400 bp
   query, in a 3-Gb genome, at least 10 times faster than the reference? Say what it would gain and what it could lose.
2. Is exact seeding the right idea at all for copies this old? If yes, what seed (length, spaced or contiguous, how many
   seeds, minimum hits) would you choose? Show the arithmetic for a copy at 30-35 % divergence.
3. Which existing tools would you try first, with which settings? Candidates we know: BLAST, minimap2, BWA, LAST, MMseqs2,
   nhmmer, RepeatMasker with rmblast, and others.
4. The genome is dense with copies. What part of the work can be removed at all when three quarters of the genome is
   "near a copy"?
5. What test, with what known answer, would convince you that a faster method loses no copies? What would prove it wrong?

Please separate what you know from what you assume, and give references with DOIs where you rely on published results.

---

## Appendix: what we tried so far (read after writing your own answer)

**A. Exact query-word hits** (`kscan.c` in this folder).
- **Method:** every k-mer of the consensuses (both strands) is a query word. One pass over the genome marks positions whose
  k-mer is a query word. We counted hits per copy and per 2.5-kb window.
- **Speed:** one thread, 57 s at k = 12 to 107 s at k = 32, 0.6 GB RAM, on a loaded server.
- **Recall** (share of truth copies with at least 1 / at least 3 exact hits):

  | k | all | sim_ratio < 0.5 | 0.5-0.6 | 0.6-0.7 | 0.7-0.8 | 0.8-0.9 |
  |---|---|---|---|---|---|---|
  | 12 | 0.957 / 0.916 | 0.958 / 0.897 | 0.996 / 0.986 | 1.000 / 0.999 | 1.000 / 1.000 | 1.000 / 1.000 |
  | 16 | 0.816 / 0.751 | 0.696 / 0.569 | 0.899 / 0.821 | 0.976 / 0.946 | 0.998 / 0.995 | 1.000 / 1.000 |
  | 20 | 0.657 / 0.593 | 0.410 / 0.314 | 0.684 / 0.586 | 0.863 / 0.796 | 0.977 / 0.957 | 1.000 / 0.999 |
  | 32 | 0.290 / 0.257 | 0.055 / 0.042 | 0.174 / 0.141 | 0.352 / 0.297 | 0.640 / 0.578 | 0.942 / 0.923 |

  Copies not assigned to a subfamily: 0.824 at k = 12, 0.031 at k = 32.
- **As a window filter** (2.5 kb, at least 3 hits, k = 12): passes 89.5 % of windows and keeps 99.0 % of windows that hold a
  copy. Windows with no truth copy pass in 61 % of cases, against about 0.2 % expected for random sequence (probably SINE
  fragments below the cut; not checked).
- **Control:** a consensus planted in random sequence at 0 / 5 / 10 / 20 / 30 % substitutions gave 148 / 73 / 32 / 10 / 2
  hits at k = 12.

**B. Our idea, not run yet.** Keep k = 12 hits, group them into clusters (same strand, roughly consistent diagonal), add
flanks, and run ssearch36 only on the cluster regions. The work would then scale with the copy bases rather than with the
genome. The open points: how to cluster, how large the flanks are, and whether the ~4 % of copies with no 12-mer hit (old or
unassigned copies) can be recovered by another route.

**C. Background.** `xrep` (folder above) is our exact-repeat finder: 32-mer counting plus a tandem-array test. It runs on the
whole hedgehog genome in about 61 s on 32 threads. It started the idea of using exact words for SINEs.

Files: this folder (`kscan.c`, `prefilter_test.sh`, `recall_by_sim.tsv`, `windows.tsv`, `README.md`);
https://github.com/Toki-bio/knowlege/tree/main/methods/exact-repeat-masking/sine_prefilter
