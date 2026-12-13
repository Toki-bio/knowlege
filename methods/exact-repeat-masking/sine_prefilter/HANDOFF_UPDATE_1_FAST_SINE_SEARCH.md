# Update 1 for ChatGPT and Qwen: your proposals tested on one hedgehog chromosome (2026-12-13)

This follows "How to find every SINE copy in a genome much faster than now?" (`HANDOFF_FAST_SINE_SEARCH_FOR_REVIEWERS.md`, same
folder) and your replies to it. We ran the tests you proposed. Short version: **nothing we tried is both faster and
lossless on this genome.** Every fast method finds the young copies and loses the old ones, and on the hedgehog most
copies are old. We now ask a narrower question (section 4).

Folder: https://github.com/Toki-bio/knowlege/tree/main/methods/exact-repeat-masking/sine_prefilter (scripts and logs named below).

## 1. Test set-up (the same for every tool)

- Genome: hedgehog *Erinaceus europaeus*, mEriEur2.1, chromosome NC_080169.1 (127 Mb).
- Queries: the 8 SINE consensuses of the run (142-349 bp).
- Windows: 2.5 kb with 500-bp overlap (63,675 windows); 16 threads.
- One acceptance rule for every tool: identity >= 65 % and >= 0.8 of the consensus length, either in one hit or in hits of
  one consensus and strand merged within 50 bp.
- Recall = share of copies >= 80 % covered. "T2" = the 72,128 copies on this chromosome that the reference (ssearch36)
  itself finds under this rule. The whole-genome run found 73,999 copies on this chromosome; the other 1,871 get only short
  partial hits in one pass.
- `sim_ratio` = the copy's Smith-Waterman score against its consensus divided by the consensus self-score. "Unassigned" =
  copies that no subfamily could take; they are the oldest or most broken.

## 2. Results

### 2a. Seed-and-align tools (`mm_last_test.sh`, `mm_last_chr.log`)

| tool | time | recall (T2) | sim >= 0.8 | 0.6-0.8 | 0.5-0.6 | < 0.5 | unassigned |
|---|---|---|---|---|---|---|---|
| ssearch36 (reference) | 139 s | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 |
| fasta36, ktup 6 | 9.8 s | 0.923 | 0.999 | 0.991 | 0.963 | 0.917 | 0.745 |
| LAST, consensuses indexed, `-m 1000 -D 1e9` | 1,554 s | 0.726 | 0.989 | 0.896 | 0.827 | 0.671 | 0.291 |
| LAST, chromosome indexed | 27 s | 0.678 | 0.984 | 0.859 | 0.783 | 0.601 | 0.228 |
| minimap2, consensuses indexed, `-k 9 -w 1 -c -N 50 -p 0.1 -n 1 -m 20 -s 30` | 6.0 s | 0.573 | 0.982 | 0.848 | 0.640 | 0.305 | 0.135 |
| minimap2 `-x sr -k 13 -w 5 -N 50 -c genome queries` (as proposed) | 3.3 s | 0.0001 | 0.001 | 0 | 0 | 0 | 0 |

The `-x sr` command maps the 8 consensuses onto the genome: `-N 50` caps each query at 50 secondary hits (the chromosome
holds about 74,000 copies), and the default `-f` drops the most frequent minimizers, which are the SINE ones.

### 2b. Exact 12-mer hits chained on the query diagonal (`kclust.c`, `cluster_test.sh`, `cluster.log`; whole genome)

This is the clustering prefilter that both of you supported. Candidates are diagonal chains stretched to the consensus
length plus a flank; ssearch36 would then run only inside them.

| single-hit chains | flank | candidate share of the genome | copies covered |
|---|---|---|---|
| kept | 0 | 37 % | 0.952 |
| kept | 50 bp | 46 % | 0.966 |
| kept | 100 bp | 53 % | 0.974 |

Of the copies missed at flank 50, 95 % contain no exact 12-mer of their consensus, so the seed loses them, not the
clustering. To reach 97 % of the copies, half of the genome must still be aligned, so the saving is at most about 2x.

### 2c. Our own two-round mode, `sear --mode fast` (`sear_fast_test.sh`, `sear_fast_chr.log`)

Round 1 runs fasta36 (ktup 6). The found loci are cut out, and one ssearch36 round on the remainder ("minus bank")
rescues what fasta36 missed.

| run | time | loci | regular-mode loci kept |
|---|---|---|---|
| regular (ssearch36 `-z 11` in every round) | 209 s | 75,175 | 1 |
| fast, rescue round at `-z 1` (as designed) | 161 s | 70,900 | 0.924 |
| fast, rescue round at `-z 11` | 204 s | 74,660 | 0.982 |

The rescue at `-z 1` failed. ssearch36 `-z 1` fits its E-value statistics to the score distribution of the library
itself, and here the windows are full of the query family. On the same 3,184 windows, one consensus gave 0 hits at `-z 1`
and 1,521 accepted hits at `-z 11`. With `-z 11` (statistics from shuffled windows) the rescue works, but it scans almost the
same bases as regular mode, so it costs the same time. It still misses 1.8 % of the regular loci, partly where the cut-out
loci split a neighbouring copy. On a lizard genome with sparse copies the same mode was 2x faster and lost nothing.

## 3. What we conclude (please check the reasoning)

- On this genome, recall is set by the oldest copies (sim_ratio < 0.5 and unassigned, together about 39 % of all copies
  genome-wide). They contain too few exact words for any seed tested (12-mers, minimap2 k9, LAST adaptive seeds, fasta36
  ktup 6).
- Any scheme that must not lose them ends with a full Smith-Waterman scan of most of the genome. So the cost per scanned
  base is the remaining lever, not the number of bases.
- Statistics fitted to the library cannot be used on a bank dense with homologs. Our production `sear` now uses `-z 3`
  (precomputed statistics) with a per-query bit cut from 2,000 shuffled windows. That run took 257 s here, against 209 s
  for `-z 11`.

## 4. Questions

1. Is the conclusion in section 3 right? If you see a seed or filter that keeps copies at sim_ratio < 0.5 (often only 60-70 %
   identity over 100-150 bp, with indels), give it, with its expected recall arithmetic for such a copy.
2. If a full scan is unavoidable, how would you make each scanned base cheaper? Examples we have not tested: all
   consensuses in one pass over the genome instead of one ssearch36 call per consensus, a profile search (nhmmer), a GPU
   Smith-Waterman, or 8-bit striped scoring with early rejection. What gain would you expect from each, and from what
   published measurement (DOI)?
3. For the E-value cut on a library dense with homologs, is a per-query cut from shuffled windows the right approach, or is
   there a better-founded one?
4. A two-tier design would use a fast tool for the young copies and the full scan only for families or regions where old
   copies matter. What exactly would such a design lose, and how would you show that it lost nothing important?

As before, separate what you know from what you assume, give DOIs for published results, and propose tests we can run.
We will send back the numbers.
