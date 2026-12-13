# Exact query-word prefilter for SINE search: recall on the hedgehog genome (2026-12-12)

**Question.** Can exact matches of words from SINE consensuses (as in xrep) find SINE copies fast enough and completely enough
to replace or prefilter an ssearch36 search?

**Data.** Hedgehog *Erinaceus europaeus* mEriEur2.1 genome (2.72 Gb, 1,174 records) and the 8 SINE consensuses of one
SINEderella run of it (therioserver:/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858). Truth: all 1,794,521 copies that run found
with ssearch36 (`step2/step2_output/loci_verdict.tsv`, every verdict). Divergence proxy: `sim_ratio` from `sim_scores.tsv`, the copy's
Smith-Waterman score against its consensus divided by the consensus's self-score (SINEderella MANUAL.md, "Stage 0b"), so it falls with
divergence **and** with truncation. 354,040 copies have no `sim_ratio` (not assigned to a subfamily).

**Method.** `kscan.c` (this folder): every k-mer of the consensuses, both strands, is a query word; one pass over the genome marks each
position whose k-mer is a query word; it reports the number of such hits inside each copy and in each non-overlapping 2.5-kb window.
k = 12, 14, 16, 20, 24, 32. Script `prefilter_test.sh`, log `test.log`, tables `recall_by_sim.tsv`, `windows.tsv`; run on therioserver
in /home/toki/tmp/sine_prefilter/.

**Control.** One consensus planted in 200 kb of random sequence at 0, 5, 10, 20 and 30 % substitutions: the exact copy gives
length - k + 1 hits at every k (148 / 144 / 128 at k = 12 / 16 / 32); hits fall with divergence (k = 12: 148, 73, 32, 10, 2; k = 32:
128, 0, 0, 0, 0); random windows get 0.25 hits per 2.5 kb at k = 12, 0 at k = 16.

## Copies found (share with at least 1 / 3 hits)

| sim_ratio | copies | k = 12 | k = 16 | k = 20 | k = 24 | k = 32 |
|---|---|---|---|---|---|---|
| >= 0.9 | 20,477 | 1.000 / 1.000 | 1.000 / 1.000 | 1.000 / 1.000 | 1.000 / 1.000 | 1.000 / 1.000 |
| 0.8-0.9 | 102,232 | 1.000 / 1.000 | 1.000 / 1.000 | 1.000 / 0.999 | 0.994 / 0.989 | 0.942 / 0.923 |
| 0.7-0.8 | 300,292 | 1.000 / 1.000 | 0.998 / 0.995 | 0.977 / 0.957 | 0.899 / 0.848 | 0.640 / 0.578 |
| 0.6-0.7 | 355,612 | 1.000 / 0.999 | 0.976 / 0.946 | 0.863 / 0.796 | 0.675 / 0.580 | 0.352 / 0.297 |
| 0.5-0.6 | 322,154 | 0.996 / 0.986 | 0.899 / 0.821 | 0.684 / 0.586 | 0.451 / 0.345 | 0.174 / 0.141 |
| < 0.5 | 339,714 | 0.958 / 0.897 | 0.696 / 0.569 | 0.410 / 0.314 | 0.207 / 0.135 | 0.055 / 0.042 |
| not assigned | 354,040 | 0.824 / 0.690 | 0.474 / 0.371 | 0.272 / 0.213 | 0.133 / 0.081 | 0.031 / 0.023 |
| all | 1,794,521 | 0.957 / 0.916 | 0.816 / 0.751 | 0.657 / 0.593 | 0.499 / 0.428 | 0.290 / 0.257 |

Time per genome pass, one thread (6 passes ran together on a loaded 128-core server): 57 s at k = 12 to 107 s at k = 32; 0.6 GB RAM.

## Windows a prefilter would pass (2.5 kb, non-overlapping; 1,088,862 windows, 814,936 = 75 % contain a copy)

| k, hits | windows passed | windows with a copy passed | windows without a copy passed |
|---|---|---|---|
| 12, >= 3 | 89.5 % | 99.0 % | 61 % |
| 16, >= 3 | 73.7 % | 91.2 % | 22 % |
| 20, >= 3 | 63.5 % | 81.2 % | 11 % |
| 32, >= 3 | 34.5 % | 45.7 % | 1.3 % |

## Reading

- **Recall.** k = 12 finds 96 % of all copies (100 % down to sim_ratio 0.6, 96 % below 0.5); k = 32 finds 29 % (94 % of copies with
  sim_ratio 0.8-0.9, 64 % at 0.7-0.8). So exact 32-mers only work for young copies, as expected; k = 12 reaches almost every copy
  ssearch36 found here.
- **No saving as a window prefilter on this genome.** Three quarters of all 2.5-kb windows already hold a copy, so a window filter that
  keeps the copies keeps 90 % of the genome (k = 12) and a filter that removes much loses copies (k = 32: half the copy windows lost).
  "Windows without a copy" pass far more often than random sequence predicts (61 % against about 0.2 % expected from the random-sequence rate of 0.25 hits per window at k = 12, >= 3 hits),
  most likely because they hold SINE fragments below the ssearch36 cut or related repeats; not checked.
- **Where a gain could come from (not tested):** work per copy instead of per window, i.e. ssearch36 only on clusters of hits plus
  flanks (the copy bases plus flanks, a fraction of the 2.7 Gb; not measured), or calling young copies from the word hits alone without any
  alignment. A genome with sparser SINEs would also gain more from a window filter.

## Outside reviews of the handoff (2026-12-13)

- ChatGPT: arithmetic and the four references check out; advice = cluster hits on the query diagonal, keep single-hit candidates, treat the ~4 % of copies with no 12-mer hit separately (LAST / nhmmer), test against planted truth. Its Test 1 is `kclust.c` + `cluster_test.sh` (running).
- Qwen (second reply, on this handoff): agrees on the diagonal clustering, spaced seeds and a planted-truth test with a shuffled-genome control. Points that do not hold:
  - "SIMD alignment is 10-50x faster than ssearch36": ssearch36 is already SIMD Smith-Waterman; any gain comes from aligning fewer bases, not a faster aligner.
  - "the 61 % of empty windows passed is a feature": it means a window filter removes only about 10 % of windows (25 % empty x 39 % rejected), which is why window filtering is dropped.
  - "k = 10 with at least 2 hits recovers the old copies": at 65 % identity on ~150 aligned bases, P(at least one 12-mer) = 0.54 and P(at least two 10-mers) = 0.57 (Poisson), so no real gain.
  - The suggested `minimap2 -x sr ... -N 50 genome.fa queries.fa` maps 8 consensuses onto the genome. Corrected 2026-12-13 after Qwen's second reply: the `sr` preset sets `NO_PRINT_2ND` (secondaries are never printed, whatever `-N`) and fixes `mid_occ` = 1000, so each consensus yields about one alignment (0.0001 x 72,128 = 7 copies). A fair minimap2 or LAST test indexes the consensuses and streams the genome as the query.

## Test 1: chain the 12-mer hits along the query diagonal (2026-12-13)

`kclust.c` chains exact 12-mer hits of one consensus and strand that stay on the same query diagonal (within the band) and
stretches each chain to the full consensus length; `cluster_test.sh` merges the candidates (plus a flank) and asks how many
of the 1,794,521 ssearch36 copies are at least 80 % covered. Log: `cluster.log` (from therioserver:/home/toki/tmp/sine_prefilter/).

- Toy control: copies planted at 0, 5, 10 and 20 % came back as exact full-length candidates of the right consensus and
  strand (148, 71, 32, 9 hits); the 30 % copy was missed; about 25 single-hit chance clusters per 200 kb.
- Hedgehog: 212.8 M hits, 16.0 M chains (band 15), 94 s and 1.2 GB on one thread. Band 15 and 40 give the same coverage.

| single-hit chains | flank | candidate bases | share of genome | copies >= 80 % covered | missed |
|---|---|---|---|---|---|
| kept | 0 | 1,015 Mb | 37.3 % | 0.952 | 86,952 |
| kept | 50 | 1,251 Mb | 46.0 % | 0.966 | 60,973 |
| kept | 100 | 1,444 Mb | 53.1 % | 0.974 | 47,114 |
| dropped | 50 | 1,015 Mb | 37.3 % | 0.941 | 106,333 |
| dropped | 100 | 1,187 Mb | 43.6 % | 0.952 | 86,888 |

Of the 60,973 copies missed at flank 50, 58,157 (95 %) contain no exact 12-mer of their consensus at all; most misses are
copies without an assigned sim_ratio (recall 0.863 there) or below 0.5 (0.967).

**Reading:** on this dense genome a 12-mer prefilter must keep about half of the genome to reach 97 % of the copies, so it can
save at most about 2x of the alignment work, not 10x, and the copies it loses are set by the seed (no 12-mer), not by the
clustering. The same 2x is what `sear --mode fast` already gives (fasta36 round 1 + ssearch36 rescue, branch fast-mode,
`projects/sine-search-strategy.md` section 8.5).

## minimap2 and LAST on one hedgehog chromosome (2026-12-13)

`mm_last_test.sh`, log `mm_last_chr.log` (therioserver:/home/toki/tmp/sine_mm/full/). Chromosome NC_080169.1 (127 Mb), the
same 63,675 windows of 2.5 kb (500-bp overlap) for every tool, 16 threads. One acceptance rule for every tool: identity
>= 65 % and >= 0.8 of the consensus length, hits of one consensus and strand merged within 50 bp (rule B). Recall = share of
the 72,128 sear copies on the chromosome that the ssearch36 rerun itself finds (T2), copy >= 80 % covered. (The other 1,871
of the 73,999 sear copies get only short partial hits in one pass with this rule; they are a ceiling for every tool.)

| tool | time | recall | sim >= 0.8 | 0.6-0.8 | 0.5-0.6 | < 0.5 | unassigned |
|---|---|---|---|---|---|---|---|
| ssearch36 (sear's command; control) | 139 s | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 |
| fasta36 ktup 6 (round 1 of `sear --mode fast`) | 9.8 s | 0.923 | 0.999 | 0.991 | 0.963 | 0.917 | 0.745 |
| LAST, consensuses indexed (`-m 1000 -D 1e9`) | 1,554 s | 0.726 | 0.989 | 0.896 | 0.827 | 0.671 | 0.291 |
| LAST, chromosome indexed (2026-10 settings) | 23 s index + 3.9 s | 0.678 | 0.984 | 0.859 | 0.783 | 0.601 | 0.228 |
| minimap2, roles swapped, k9 w1 (best 2026-10 setting) | 6.0 s | 0.573 | 0.982 | 0.848 | 0.640 | 0.305 | 0.135 |
| minimap2 `-x sr -k 13 -w 5 -N 50` (as Qwen proposed) | 3.3 s | 0.0001 | 0.001 | 0 | 0 | 0 | 0 |

**Reading:** minimap2 and LAST find the young copies (sim >= 0.8: 98-99 %) but lose most of the old ones, so on this genome
they reach 57-73 % of what ssearch36 finds; Qwen's expected ">= 99 % recall" fails. LAST with the consensuses indexed is
11x slower than ssearch36. fasta36 is 14x faster than ssearch36 here but keeps only 92 % (75 % of the unassigned copies), much
less than on *D. valentini* (99.7 %, `projects/sine-search-strategy.md`): the hedgehog has far more old copies. That is
why `sear --mode fast` adds an ssearch36 rescue round; its gain on the hedgehog was not measured here.

## `sear --mode fast` on the same hedgehog chromosome (2026-12-13)

`sear_fast_test.sh`, log `sear_fast_chr.log` (therioserver:/home/toki/tmp/sine_fast/full/). The real `sear`, each of the 8
consensuses searched alone (as SINEderella step 1 does), chromosome NC_080169.1, 16 threads. fr and ff are the same script
(branch fast-mode-2, e20eb0b, 2026-11-01) and differ only in the mode; cur is the sear of the run itself (b9228fc). Loci =
hits of all consensuses merged; recall = copy >= 80 % covered. Smoke test on NW_026647136.1 (2.3 Mb): all three find 806 of
the 808 T2 copies.

| run | time | loci | T1 (73,999 run copies) | T2 (72,128) | regular (fr) loci kept |
|---|---|---|---|---|---|
| fr: regular (ssearch36 `-z 11` every round) | 209 s | 75,175 | 0.9938 | 0.9973 | 1 |
| ff: fast (fasta36 round 1, ssearch36 `-z 1` rescue) | 161 s | 70,900 | 0.9380 | 0.9471 | 0.924 |
| ff11: fast, rescue round at `-z 11` (scratch copy, one line changed) | 204 s | 74,660 | 0.9882 | 0.9921 | 0.982 |
| cur: the run's sear (`-z 3` + shuffled cut, pieces of 25,000) | 257 s | 76,079 | 0.9940 | 0.9975 | – |

**Reading:** on the hedgehog fast mode is not lossless and not faster. The loss is in family e1 (e1-2: 17,283 regular hits,
8,283 fast): fasta36 claims only about half of its copies, and the ssearch36 rescue round at `-z 1` finds almost nothing,
because `-z 1` fits the statistics to the library's own scores and the windows are full of the query family. Direct check on
the same 3,184 windows: e1-2 and e2-1 give 0 hits at `-z 1` against 1,521 and 4,507 accepted hits at `-z 11`. The 2026-10
claim "`-z 1` gives the same loci on the depleted bank" held on *D. valentini*, where copies are sparse, not here. With the
rescue at `-z 11` the time equals regular mode (the rescue scans nearly the same bases) and 1,336 regular loci (1.8 %) are
still missed; 441 of the 998 missed entirely lie within 300 bp of a found locus (minus-bank edge cut), the rest are not traced.
Fast mode is on a branch only; the run's sear (b9228fc) has no `--mode`, so no finished run is affected.

## Where ssearch36 spends its time on the hedgehog (2026-12-13)

Asked by ChatGPT's review of update 1 (it proposed SWIPE, Parasail 8-bit or GPU Smith-Waterman to make each scanned base
cheaper). Same chromosome, the same 63,675 windows, the 8 consensuses in one call per part, 16 threads, `-z 3 -E 1e-6`
(therioserver:/home/toki/tmp/sine_split/, script `sf_check.sh` in the session; window files deleted):

| ssearch36 output | time |
|---|---|
| alignments (`-m 8C`, as sear runs it): 810,948 alignment rows | 139.1 s |
| scores only (`-d 0 -b 100000`): the SIMD scan alone | 10.3 s |

**Reading:** the SIMD score scan is 7 % of the time; 93 % is the scalar re-alignment that ssearch36 does for every reported hit
over the whole window (`sw_walign`, digest `ssearch36-fasta36`). The same split was 50 of 400 s on *D. valentini*
(`projects/sine-search-strategy.md` section 6). So a faster scan (SWIPE, Parasail, GPU) can save at most about 7 % here. The
cost is in the 810,948 alignments, about 1.6 per window and consensus, and the production search does need several
alignments per window. ssearch36 already uses Farrar's striped SSE2 kernel with 8-bit lanes and a 16-bit fallback; it has
no AVX2 path. What could cut the 93 %: re-align only a small box around each hit (the score pass gives the end; a reverse
pass gives the start), or use shorter windows (1 kb was 20 % faster than 2.5 kb on *D. valentini*, with the same loci). Not tested.

## Shorter windows on the same chromosome (2026-12-13)

`window_size_test.sh`, log `window_size_chr.log` (therioserver:/home/toki/tmp/sine_win/full/). The same ssearch36 command,
8 consensuses per call, 16 threads, and the same rules A and B as above. Only the window geometry changes. Smoke test on
NW_026647136.1: all 808 T2 copies were found with 1-kb / 300-bp windows.

| windows | time | Mb searched | alignment rows | loci (rule B) | T2 (72,128) recall, rule B | 2.5-kb loci kept |
|---|---|---|---|---|---|---|
| 2.5 kb, 500-bp overlap (now) | 139.0 s | 159 | 810,948 | 72,969 | 1 (defines T2) | 1 |
| 1 kb, 300-bp overlap | 94.1 s | 182 | 1,024,544 | 73,740 | 0.9999 (6 lost) | 0.9983 (126 lost) |
| 1 kb, 500-bp overlap | 131.3 s | 255 | 1,432,477 | 73,871 | 1.0000 (2 lost) | 0.9998 (16 lost) |

**Reading:** with 1-kb windows and 300-bp overlap the search runs 1.48x faster. They keep 99.99 % of T2 and 99.83 % of the
2.5-kb loci, and add 1,608 loci the 2.5-kb run does not report (not checked yet). The 300-bp overlap is shorter than the
longest consensus (349 bp), so the 126 lost loci are probably copies cut at a window edge; not traced. With a 500-bp
overlap nothing is lost, but the window bank grows to 2x the chromosome and the gain is gone. Note that the real `sear` sets
its overlap from the query length (log: "Query length = 159 bp, overlap = 127 bp"); this test used fixed geometry.

## Qwen's reply to update 1 (2026-12-13), checked against our files

- **Right:** the `-x sr` row is a preset artefact (`sr` never prints secondaries; minimap2 digest, parameters-and-presets.md),
  and our earlier explanation was wrong (corrected above and in the handoff). The pigeonhole argument is right, and so is
  the warning that `sim_ratio` mixes coverage with identity. So is the advice to re-align only the accepted hits
  instead of the whole window.
- **Does not hold:**
  - "fasta36 used the library-fitted statistics": it ran with `-z 3` (`mm_last_test.sh`).
  - "ktup 4 should reach 0.98-0.99": on *D. valentini* ktup 1-6 gave the same recall, because the loss is in fasta36's
    width-16 banded alignment, not the seed (`projects/sine-search-strategy.md` 7.1). Not tested on the hedgehog.
  - "the scan runs at 4.6 GCUPS, 10x below a striped kernel": the score-only scan takes 10.3 s of the 139 s; the rest is
    re-alignment (section above).
  - "use 20-kb windows": the time grows with window size, because each hit re-aligns its whole window (10 kb was 2.3x
    slower than 2.5 kb on *D. valentini*; 1 kb is 1.48x faster here).
- **Untested and cheap:** the share of transitions in the oldest copies, which decides whether RY (purine/pyrimidine)
  seeds could work; re-binning recall by identity and coverage instead of `sim_ratio`.

## Qwen's second reply to update 1 (2026-12-13), checked against our files

It agrees with section 3 of the handoff and adds only proposals; there are no new facts to check. Against what we have measured:
- **blastn word 7:** measured on *D. valentini* in 2026-10. With the default 2/-3 scoring it kept 0.79 of the 60-70 % identity
  bin, and 0.87 with 1/-1 scoring (`projects/sine-search-strategy.md` 7). Not lossless.
- **"fasta36's losses may not be the seed":** consistent with 7.1 there (ktup 1-6 give the same recall; the loss is the
  banded alignment). Its statistics were `-z 3`, not library-fitted.
- **Weight-8 spaced-seed two-hit prefilter and SIMD (Parasail/SSW) benchmark:** the scan is 7 % of ssearch36's time here, and
  the re-alignment cost grows with hits x target length. A prefilter that keeps every copy keeps every hit, so it helps only
  as far as its candidate regions are shorter than the windows. That is the same lever as shorter windows (1 kb: 1.48x).
- **The two-tier validation plan** (stratified recall, audits of skipped regions, spike-ins, downstream stability) is generic
  and agrees with ChatGPT's.

## Shorter windows against sear's real geometry, and what the extra loci are (2026-12-13)

Correction to the section above: the real `sear` cuts the genome into **3-kb windows with 1-kb overlap** (`seqkit sliding -s 2000
-W 3000`, sear b9228fc line 421; the handoffs said 2.5-3 kb). The "overlap = 127 bp" in its log is the 0.8 x length rule,
not a window overlap. Same test (`window_size_test.sh`, `VARS="3000:2000 1000:600 1000:700"`), log `window_geometry_chr.log`:

| windows | time | loci (rule B) | 3-kb loci kept | loci not in the 3-kb set |
|---|---|---|---|---|
| 3 kb, 1-kb overlap (sear) | 190.2 s | 72,881 | 1 | – |
| 1 kb, 400-bp overlap | 116.3 s | 73,779 | 0.9989 (77 lost) | 1,824 |
| 1 kb, 300-bp overlap | 99.4 s | 73,740 | 0.9984 (114 lost) | 1,796 |

**The loci lost with 1-kb windows** (traced for 1 kb/300 bp against 2.5 kb, 126 loci): only 6 of the 126 do not fit inside
one 1-kb window, so edge cutting is not the main cause. 123 have raw hits in the 1-kb run, and 102 have a hit of >= 0.8
length; the two runs drew the alignment ends differently. Not traced further.

**The extra loci are mostly real copies the long windows drop** (`new_loci_check.sh`, log section in
`window_geometry_chr.log`). Each of the 1,608 loci the 1-kb run adds to the 2.5-kb run was searched alone (+-50 bp) with the
same command: 1,420 (88 %) pass rule B, against 1,607 of 1,608 random loci found by both runs (control). 765 have >= 80 %
identity. They sit in crowded windows (median 24 raw hits per 2.5-kb window, against 16 for all windows). Cause, from the
digest (`ssearch36-fasta36`, genome-scan-behaviour.md section 5, gate 2): after the best alignment in a window, a further copy is
reported only above `repeat_thresh`, which is set from `e_cut_r` and grows with the window length. Weaker second copies in
long windows are cut, and short windows keep them. So the production search misses about 2 % of the loci per chromosome
that it would accept, and 1-kb windows find them while running 1.6-1.9x faster.

## Correction (2026-12-13): the real sear does not show the window effect

The "Shorter windows against sear's real geometry" section above was measured with plain ssearch36 (all 8 consensuses in
one call, my acceptance rules, no sear cut). The real `sear` (SINEderella branch `sear-window-size`,
`docs/WINDOW_SIZE.md`) does not reproduce two of its claims:

- **The extra copies:** with the per-query cut held equal, 1-kb windows reproduce sear's 3-kb loci to 99.99 % and add only
  21. The earlier figure was +1,824.
- **The cause:** I attributed the extra copies to ssearch36's `repeat_thresh` gate. A looser `e_cut_r` in 3-kb windows
  (`-E "1e-6 0.1"`) recovers none of them, so that explanation does not hold for sear, and the source of the extra loci in
  the plain test is not established.

What holds: 1-kb windows are 1.6x faster with the same loci. sear's per-query cut is unstable: it moves 2-6 bits with
the window size and with the genome region that the 2,000 shuffled windows come from, and 2 bits moved one family by 5 %.

## Handoff for a fresh, independent attempt (2026-12-13)

Private repository https://github.com/Toki-bio/sear-speed-handoff (local C:\work\sear-speed-handoff): the question, chromosome
NC_080169.1, the 8 queries, main sear and its 76,079 reference loci, for a Claude session without our context. Its
`run_reference.sh` reproduced 76,079 of 76,079 loci on therioserver (336 s, 16 threads). No result from it yet.
