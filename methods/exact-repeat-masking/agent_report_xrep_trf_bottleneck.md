# xrep2 + TRF: where the time goes (agent report, 2026-12-10)

STATE: done 20:30. Summary below the hypothesis section is in "Summary" at the end.

Brief: C:\work\knowlege\methods\exact-repeat-masking\agent_brief_xrep_trf_bottleneck.md
Server work folder: therioserver:/home/toki/tmp/xreptrf_agent/ (scripts there and in C:\work\knowlege\methods\exact-repeat-masking\xreptrf_agent\)

## Before running anything: hypothesis and what would refute it
Hypothesis: the slow small Darevskia records are unplaced scaffolds made almost entirely of satellite arrays (e.g. CLsat1,
period 146) with monomers 80-90 % identical, so (a) xrep2 rows there fail the settle filter on ident (>= 0.90) or frac
(>= 0.99), and (b) TRF time is dominated by repeated full-array alignments for many candidate periods (146 and its
multiples / HOR periods up to 2000), which scales with array length x number of periods, i.e. still superlinear after the #37 patch.
Refuted if: TRF covers only a small share of these records; or TRF time per window is flat (no slow window) and windows
summed equal the record time; or a fast control record of similar length and tandem content takes as long per kb.

## Finding 0: wall time = the last record to finish (from existing times.tsv)
Source: therioserver:/home/toki/tmp/xreptrf/{dar,eeu}_full/times.tsv (record, length, TRF seconds, masked bp); the runs were made
before this session, load not recorded by me (index.md says 0.5-9).
- Darevskia: summed TRF CPU 4,198 s over 347 records = 131 s per job slot at 32 jobs; wall 262 s; slowest record
  JAWDKN010000180.1 (258 kb) 211 s. xrep_trf.sh starts records longest first, so the slow small scaffolds start late
  (180.1 is the 2xx-th longest record) and finish last.
- Hedgehog: summed 6,834 s = 214 s per slot; wall 476 s; slowest NC_080170.1 (126.8 Mb) 456 s. Here the cause is different:
  big chromosomes at 1.6-5.6 s/Mb; no small scaffold is in the top 15.

## Finding 1 (Q1): the slow small Darevskia scaffolds are each one long, impure period-4 array
Source: therioserver:/home/toki/tmp/xreptrf_agent/rec_content_dar.tsv (made by q2.sh from dar_full/tandem.tsv and
dar_b/xrep2_tandem.bed; load 2.0 when run).
| record | length | TRF s | s/Mb | TRF covers | TRF rows | TRF %match (bp-weighted) | share of TRF row bp with period <= 6 | xrep2 longest row: len, period, ident, frac |
|---|---|---|---|---|---|---|---|---|
| JAWDKN010000180.1 | 258,478 | 210.9 | 816 | 100 % | 7 | 77.0 | 0.997 | 216,932 bp, 4, 0.81, 0.99 |
| JAWDKN010000173.1 | 211,095 | 167.4 | 793 | 100 % | 1 | 81.0 | 1.000 | 182,202 bp, 4, 0.82, 0.98 |
| JAWDKN010000251.1 | 128,024 | 123.7 | 966 | 100 % | 1 | 82.0 | 1.000 | 66,191 bp, 4, 0.84, 1.00 |
| JAWDKN010000245.1 | 165,329 | 122.6 | 742 | 94 % | 7 | 76.2 | 0.011 (longest row not period <= 6) | 55,453 bp, 4, 0.81, 0.99 |
| JAWDKN010000211.1 | 103,429 | 86.6 | 837 | 100 % | 1 | 80.0 | 1.000 | 103,429 bp, 4, 0.82, 0.99 |
| JAWDKN010000241.1 | 88,071 | 73.6 | 836 | 100 % | 1 | 82.0 | 1.000 | 87,686 bp, 4, 0.84, 1.00 |
| control: JAWDKN010000003.1 | 85,832,912 | 148.5 | 1.7 | 2.8 % | 27,352 | 92.5 | 0.251 | 424,403 bp, 146, 0.97, 1.00 |
In each slow small scaffold TRF reports essentially one row spanning the whole scaffold at 76-82 % match, and xrep2 sees
the same array (period 4) but with window identity 0.81-0.84. Settle criterion that failed: ident >= 0.90 (all of them);
len, units and frac (0.98-1.00) pass, except frac 0.98 for 173.1. These scaffolds cost 750-970 s per Mb, about 300x
the genome average (3.1 s/Mb, 4,198 s / 1,369 Mb).
Correction to the table: in 180.1 TRF has one 258,424-bp period-4 row (77 %, unit CTTC) plus 6 short rows; in 245.1 the
long rows are periods 12, 20 and 32 (TTCC-based, 75-77 %), i.e. the same (TTCC)n array reported at multiples of 4.
xrep2 cuts these arrays into 2-6 rows (e.g. 180.1: 12-36,780 and 41,468-258,400). Length ranks (descending, of 347): 211,
222, 225, 231, 236, 240 - so with longest-first ordering they start after ~210 records.
Sequence: TTCC/GGAA (= CTTC/GAAG) repeats, all on the unplaced small scaffolds. (q3.sh output, load 1.5.)

**Control (same genome, same length class, fast):** CLsat1 scaffolds of 61-284 kb that are >= 90 % tandem (period 146,
TRF 93-96 %) take 9-19 s/Mb (e.g. JAWDKN010000253.1, 246,921 bp, 3.0 s), against 550-970 s/Mb for the 14
(TTCC)n scaffolds of 51-258 kb at 76-85 % (source: rec_content_dar.tsv, q3.sh). Same length, both fully tandem: 50-100x
apart. So length and tandem content alone do not explain the cost; the period-4 low-identity array does.

## Finding 3 (Q3): TRF time is not flat per base
Least-squares over records (rec_content_{dar,eeu}.tsv, q3.sh):
| genome | sec ~ length: slope, r2 | sec ~ length + TRF bp: slopes, r2 |
|---|---|---|
| Darevskia (347) | 0.67 s/Mb, r2 0.04 | -0.40 s/Mb length, 55 s per Mb of TRF-covered bp, r2 0.18 |
| hedgehog (1,174) | 2.17 s/Mb, r2 0.91 | -0.62 s/Mb length, 83 s per Mb of TRF-covered bp, r2 0.97 |
In the hedgehog, time follows TRF-covered bp (~65-85 s per covered Mb) and that is spread evenly over chromosomes, so
record time ~ record length. In Darevskia it does not: by class,
| Darevskia records | n | Mb | TRF s | s/Mb |
|---|---|---|---|---|
| < 1 Mb, >= 90 % TRF-covered | 72 | 10.7 | 1,983 | 185 |
| < 1 Mb, < 90 % covered | 112 | 25.8 | 263 | 10 |
| >= 1 Mb | 163 | 1,332 | 1,951 | 1.5 |
Records < 1 Mb that are >= 90 % tandem hold 0.8 % of the genome and 47 % of the TRF CPU. Within them, by TRF % match of
the record: 75-85 % -> 489-766 s per covered Mb (36 records); 90-100 % -> 26 s per covered Mb (36 records).

## Finding 2 (Q2): where TRF spends the time inside a slow record
Timings: therioserver:/home/toki/tmp/xreptrf_agent/q4/times.tsv (q4.sh; columns case, maxperiod, s, bp, TRF rows, load at
start, load at end; 6 jobs in parallel, load 1.3-6.2 of 128 threads). Patched TRF `2 7 7 80 10 50 <maxperiod> -h -ngs`.
| piece | bp | s | s per kb |
|---|---|---|---|
| JAWDKN010000251.1 (TTCC)n 82 %, prefix 8 kb | 8,000 | 4.1 | 0.51 |
| prefix 16 kb | 16,000 | 9.8 | 0.61 |
| prefix 32 kb | 32,000 | 26.8 | 0.84 |
| prefix 64 kb | 64,000 | 64.5 | 1.01 |
| whole 128 kb | 128,024 | 123.2 | 0.96 |
| prefix 32 kb, maxperiod 500 / 100 | 32,000 | 24.5 / 24.5 | 0.77 |
| JAWDKN010000180.1 cut into 8 windows of 32 kb | 32,000 each | 12.9-30.9, sum 181.6 (whole record 211) | 0.4-1.0 |
| synthetic 32 kb (GGAA)n in 10 kb random, substitutions 0 / 5 / 10 / 15 / 20 / 25 % | 42,000 | 8.4 / 10.9 / 12.6 / 7.1 / 5.0 / 51.2 | |
| control CLsat1 scaffold JAWDKN010000253.1 | 246,921 | 3.0 | 0.012 |
- No single slow window: the cost is spread along the whole (TTCC)n array (8 windows of 180.1 at 13-31 s each).
- Growth with length is near linear (8 -> 128 kb: 16x length, 30x time; exponent ~1.2), not the quadratic issue-#37 stall,
  which would give ~256x. Lowering maxperiod to 500 or 100 does not help (24.5 vs 26.8 s).
- Even a pure synthetic (GGAA)n costs 0.2 s/kb, 20x CLsat1; the real impure array costs 3x the pure one. Random
  substitutions alone do not reproduce the real cost (15-20 % gave 5-7 s); the real arrays have indels and unit variants
  (TRF also reports them at periods 12, 16, 20, 32). Untested which feature exactly.
gprof (patched -pg build `trf_patched_pg`, q5.sh, outputs q5/<case>/full.txt; load 3.1-3.2):
| input | wall | GetTopPeriods calls, share of time | narrowbandwrap calls |
|---|---|---|---|
| real (TTCC)n 32 kb (p251_32k) | 27.2 s | 322 calls, 85 % (0.07 s each) | 307 |
| synthetic pure (GGAA)n 32 kb in 42 kb | 8.9 s | 82 calls, 68 % (0.07 s each) | 130 |
| CLsat1 32 kb (JAWDKN010000253.1:1-32000) | 0.3 s | 26 calls, 62 % (0.007 s each) | 418 |
Mechanism (tr30dat.c in build_patched/src, lines 2446-2544, called from multiples_criteria_4 at 2582): GetTopPeriods
runs over the whole aligned array; for every base it walks back through all earlier occurrences of the same
dinucleotide up to 6,000 bp (MAXDISTANCECONSTANT*3, line 2490). In (TTCC)n only 4 dinucleotides occur, each once per
4 bp, so each base walks back ~1,500 steps; in a sequence using all 16 dinucleotides evenly it would be ~375 steps (4x fewer;
measured 10x less per call on CLsat1, 0.07 vs 0.007 s; the rest may be shorter aligned regions there - not checked). One call is O(array length x 6,000 / dinucleotide spacing). The number of
calls is the second factor: 322 in the real impure array vs 82 in the pure one, i.e. impurity makes TRF test many more
candidate periods (4 and its multiples) over the full array. So it is not the #37 stall (that one is patched and was
quadratic); it is a linear but very large constant per base for low-complexity short-period arrays, multiplied by the
number of candidate-period tests, which grows with impurity.

## Solutions (Q4)
Wall times at 32 job slots are simulated from measured per-record (or per-window) TRF seconds with the same greedy
start order as `xargs -P 32` (q9.sh `sim`). Check of the simulator: plain TRF, longest first, simulated 256 s vs measured
262 s (Darevskia) and 456 s vs 476 s (hedgehog); the difference is start-up and samtools time.

### Solution 1: settle short-period arrays at lower identity
Extra settle rule (prototype `xreptrf_agent/xrep_trf_agent.sh`, env SET_SHORT_P=6 SET_SHORT_IDENT=0.75
SET_SHORT_FRAC=0.98, with the existing len >= 5,000 and units >= 5): period <= 6, xrep2 ident >= 0.75, frac >= 0.98.
Runner q7.sh reuses design B's xrep2 rows and reruns TRF only on records whose settled set changes; results
therioserver:/home/toki/tmp/xreptrf_agent/s1_dar/ (recs.txt, run/times.tsv, run/tandem.tsv), checks q10.sh.
Darevskia (8 jobs, load 1.1-2.2 during the run; q7.log):
- 63 new settled rows, 2.61 Mb, on 47 records. TRF seconds on those 47 records: 2,284 (design B) -> 105.
  180.1: 211.9 -> 0.0 s; 173.1 167.3 -> 0; 251.1 123.7 -> 0; 245.1 122.6 -> 4.1; 168.1 138.3 -> 2.3.
- Whole genome TRF CPU 3,545 -> 1,366 s (-61 %). Simulated wall at 32 slots 245 -> 91 s (now set by the 13.8-Mb
  JAWDKN010000073.1, 81 s). (times_s1_dar.tsv, q9.sh)
- Recall on the 47 records: plain TRF 4,459,683 bp; design B keeps 0.9907, solution 1 keeps 0.9863 (about 19 kb more
  lost); 464 bp added outside plain TRF. All 70 plain-TRF arrays with period >= 80 and copies >= 5 on these records stay
  >= 90 % covered. The lost bp are mostly the 4-5 kb gaps where xrep2 broke one long TRF array into two rows
  (180.1:36,780-41,468, 245.1:55,461-60,077 and 88,895-93,511): plain TRF had them inside one 77 % row; TRF on the
  N-flanked gap alone does not report them. What it also loses: for the settled arrays the output has xrep2's period,
  unit count and first unit (no TRF consensus, copies or score), and 245.1's period 12/20/32 rows are replaced by period 4.

### Solution 2: windows instead of whole records
q8.sh, results therioserver:/home/toki/tmp/xreptrf_agent/s2_eeu/ (times.tsv, rows.tsv), q8.log.
- Hedgehog NC_080170.1 (126.8 Mb, 456 s whole) in 64 windows of 2 Mb + 10 kb overlap, 8 jobs (load 6.6-11.7):
  window TRF seconds sum 461 (= whole record), largest window 70 s; wall 87 s with 8 jobs. Merged bp identical to plain
  TRF on that chromosome (5,349,766 bp kept, 0 added; 270 of 270 arrays p >= 80 c >= 5 covered >= 90 %).
  So splitting costs no CPU and no bp here, and removes the one-record wall: the 32-slot wall is bounded by CPU/32
  (203 s for design B) instead of 456 s.
- Without overlap, recall drops at the cuts: 180.1 cut into 8 x 32 kb without overlap keeps 0.964 of plain bp (q4 windows).
  The overlap must be at least the longest array one wants unbroken; arrays longer than the overlap are reported as two rows.
- Windows do not reduce the per-base cost of the (TTCC)n arrays (8 windows of 180.1: sum 182 s vs 211 s whole).

### Solution 3: start the expensive records first (no recall cost)
Same per-record times, only the start order changes (q9.sh):
| | longest first (current) | ordered by a cost guess from xrep2 rows | ideal order (measured times) | CPU / 32 |
|---|---|---|---|---|
| Darevskia design B | 245 s | 212 s | 212 s | 111 s |
| hedgehog design B | 435 s | 435 s | 435 s | 203 s |
Cost guess = 2 s/Mb of record + 0.8 s per kb of unsettled xrep2 tandem rows with period <= 6 and ident < 0.90.
On its own it cannot go below the slowest single record (211 s / 435 s), so it is only useful together with 1 or 2.

### Observation outside the brief: the Sceloporus record still running in the other session
Read-only look (q9.sh, q12.sh, therioserver:/home/toki/tmp/xreptrf_agent/sce/x.bed): the other session's plain TRF on
JALMGF010000098.1 (4,010,459 bp, /home/toki/tmp/xreptrf/genomes/sce.fa) had run 4,761 s at 20:07 and had not finished. xrep2
--tandem-only on that record: 2.83 Mb of period-10 tandem rows with window identity 0.66-0.68 (frac 0.91-0.96), longest
985 kb. Same class as the Darevskia (TTCC)n (short period, low identity, very long), but longer. Solution 1 as set
(period <= 6, ident >= 0.75) would not settle it; windows of 2 Mb would still hold ~1-2 Mb of it each. No TRF truth
exists for that record yet, so no rule for it was tested.

### Solution 1 on the hedgehog (control genome without such arrays)
q7.sh/q10.sh, therioserver:/home/toki/tmp/xreptrf_agent/s1_eeu/ (8 jobs, wall 707 s, load 2.2-13.7 with my other run beside it).
24 new settled rows (164 kb) on 20 records. TRF s on those records 4,371 -> 4,275; genome CPU 6,500 -> 6,404; simulated
32-slot wall 435 -> 432 s (NC_080170.1). Recall on the 20 records: plain 67,493,225 bp, design B keeps 0.99976, solution 1
0.99985; 2,495 of 2,495 arrays p >= 80 c >= 5 covered >= 90 %. So no gain and no loss where TRF had no slow short arrays;
the hedgehog wall is the big-chromosome effect, which needs solution 2.

### Solutions 1 + 2 together, whole Darevskia genome (measured)
q11.sh dar, therioserver:/home/toki/tmp/xreptrf_agent/s12_dar/ (times.tsv per window, tandem.tsv), q11_dar.log: solution-1
settled set N-masked, then patched TRF on 924 windows (2 Mb + 10 kb overlap; records <= 2.01 Mb whole), 8 jobs, load 9.8-13.7.
- Window TRF CPU 1,369 s (plain TRF 4,198; design B 3,545). Real wall at 8 jobs 204 s. Simulated 32-slot wall 90 s
  longest-window first, 72 s ideal order (slowest window JAWDKN010000073.1:6,000,000-8,010,000, 72 s); plain TRF 262 s measured.
- Genome recall: plain TRF 48,763,314 bp; design B keeps 0.99641, solutions 1+2 keep 0.99602 (19 kb less); 4,918 bp outside
  plain TRF (design B 4,445). 1,902 of 1,902 arrays p >= 80 c >= 5 covered >= 90 %.
- The same run on the hedgehog was started and stopped by me (PID tree of 2834124) after ~4 min to free cores for the
  Sceloporus case; its numbers are not used. NC_080170.1 alone (solution 2 above) stands for it.

## Main case (added 20:12 by the coordinator): Sceloporus occidentalis JALMGF010000098.1
Record: 4,010,459 bp of therioserver:/home/toki/tmp/xreptrf/genomes/sce.fa (GCA_023333645.1). The other session's plain
patched TRF on it (PID 2807154, not touched) had run 5,325 s at 20:15 while all 607 other records had finished.
My copy of the record and xrep2 rows: therioserver:/home/toki/tmp/xreptrf_agent/sce/r.fa, x.bed (q12.sh). xrep2 tandem rows of
period 10, ident 0.66-0.68, frac 0.91-0.96 cover 2.80 Mb: 1,168,878-1,228,110; 1,229,419-1,580,595; 1,584,396-2,569,590;
2,574,792-3,442,010; 3,471,841-4,010,459 (gaps of 1-29 kb between them).
Sequence (1,600,001-1,600,300): `gagtgtaagagacagtaacagagtgtaagagggtgtaagagacagtagcagag...` - a degenerate 10-bp
(gagtgtaaga / gagacagtaaca)-type unit; dinucleotides in the 64 kb piece: AG 0.25, GT 0.15, GA 0.14, TA 0.11 (4 dinucleotides
= 65 % of the sequence). Same class as the Darevskia (TTCC)n arrays: low-complexity, short period, low identity, very long.

### Time vs piece length inside the array (s_sce1.sh, s_sce2.sh; sce/times1.tsv; 6 jobs, load 2.4-6.2)
Pieces start at 1,600,001 (inside the 985-kb row).
| piece | 4 kb | 8 kb | 16 kb | 32 kb | 64 kb | 128 kb | 256 kb | 512 kb | 960 kb |
|---|---|---|---|---|---|---|---|---|---|
| patched TRF s | 0.2 | 0.6 | 1.4 | 5.0 | 9.3 | 17.4 | 46.5 | 177.1 | 248.1 |
| unpatched build (trf_study/build/trf_o2) s | | | | | | 17.4 | 46.5 | | |
| TRF rows | 7 | 7 | 6 | 7 | 5 | 6 | 5 | 19 | 14 |
Control: record 0-100 kb (not array; 60 TRF rows) 2.2 s.
- Patched and unpatched builds take the same time (17.4 / 46.5 s): the issue-#37 relaunch is not what costs here.
- Per kb: 0.15 s/kb up to 128 kb, 0.18 at 256 kb, 0.35 at 512 kb, 0.26 at 960 kb. Up to 960 kb the cost is at most mildly
  superlinear; 960 kb of this array finishes in 4 min. If the whole 2.8 Mb behaved like this it would take roughly
  0.26-0.35 s/kb x 2,800 kb = 12-16 min, not > 90 min, so something more happens at whole-record length (tested next with
  the two 1.4-Mb halves).

### Solutions tested on JALMGF010000098.1 (s_sce3.sh; sce/s_sce3.log, sce/ref/, sce/s1x/; 6 jobs, load 2.7-6.9)
Reference = patched TRF on the whole record cut into 41 windows of 100 kb + 10 kb overlap ("pieces TRF can finish").
| approach | TRF CPU | wall | TRF bp (merged) | recall of window-TRF bp |
|---|---|---|---|---|
| plain patched TRF, whole record (other session) | > 5,325 s, not finished at 20:15 | same | - | - |
| solution 2: 100 kb windows + 10 kb overlap | 612 s (41 windows, slowest 33.4 s at 2,200,000-2,310,000, no timeouts) | 118 s with 6 jobs; ~33 s with 41 jobs | 2,990,888 | reference |
| solution 1x: settle xrep2 rows with period <= 20, len >= 5 kb, units >= 5, frac >= 0.90, any ident (5 rows, 2,801,438 bp), TRF on the N-masked record | 9.8 s | 9.8 s (+ xrep2 0.1 s) | 2,981,726 | 0.99666 (816 bp outside the reference) |
- What 1x loses: 9,978 bp, almost all in the gaps between xrep2 rows inside the array (2,569,590-2,574,792 5.2 kb;
  1,580,649-1,584,396 3.7 kb; ~1 kb at 1,228,2xx-1,229,419), which TRF reports as array when it sees the whole thing and
  not when they sit between N blocks. Also lost: TRF's own rows for the array: the window run reports 2.85 Mb at periods
  7-20 and 2.24 Mb (overlapping) at periods 21-100 (multiples of 10); 1x keeps only xrep2's period 10, unit count, first unit.
- The windowed TRF is not the same as plain TRF on the whole record (which I cannot get): arrays longer than 110 kb are
  reported as window-sized rows, and whole-array consensus/copies are lost; bp coverage should be the same (on hedgehog
  NC_080170.1 the 2-Mb windows gave bp identical to plain TRF).

### Why TRF is slow inside the period-10 array (gprof, s_sce5.sh; sce/gprof/{a256k,a512k}/head.txt; load 4.1-5.1)
| piece | wall | GetTopPeriods calls, s per call, share | narrowbandwrap calls, ms per call |
|---|---|---|---|
| 256 kb | 46.8 s | 2,997, 0.013 s, 83 % | 4,534, 1.4 ms |
| 512 kb | 177.8 s | 6,229, 0.023 s, 81 % | 9,560, 3.0 ms |
| Darevskia (TTCC)n 32 kb, for comparison | 27.2 s | 322, 0.07 s, 85 % | 307 |
Doubling the piece doubles the number of candidate-period tests (one per ~85 bp of array) AND nearly doubles the cost of
each test (each aligns and then scans a stretch that grows with the array): time ~ L^2 (256 -> 512 kb: 3.8x). So here it
is the issue-#37 kind of cost - the same array tested again and again because earlier tests do not block later
positions - but the #37 patch does not remove it (patched = unpatched time at 128 and 256 kb). In the Darevskia (TTCC)n
the calls are few (322 per 32 kb) and each is expensive (low-complexity dinucleotide walk); here they are many. Why the
blocking fails at 66-68 % identity was not traced in the code (Distanceseenarray end vs launch position not instrumented).
Prediction written before the halves finished: if the 1.4-Mb halves are one continuous array each, quadratic growth from
512 kb (177 s) gives ~ (1.4/0.512)^2 x 177 = ~1,300 s per half, and ~(2.8/0.512)^2 x 177 = ~5,300 s+ for the whole array.

### The two halves (s_sce4.sh; sce/times1.tsv rows h1, h2; 2 jobs, load 1.5-3.3)
| piece | bp | patched TRF s | rows |
|---|---|---|---|
| h1 = 1,168,879-2,569,590 | 1,400,712 | 526.4 | 55 |
| h2 = 2,569,591-4,010,459 | 1,440,869 | 404.2 | 39 |
| whole record (other session, PID 2807154) | 4,010,459 | > 6,130 at 20:29, still running | - |
The prediction (~1,300 s per half) was wrong: the halves take 400-530 s, so growth from 512 kb to 1.4 Mb is ~L^1 to L^1.1,
not L^2. Yet the two halves together (930 s) cost less than a sixth of what the whole record has already used. So the
expensive part appears only when TRF sees (nearly) the whole 2.8-Mb array at once; I did not find which step that is
(no gprof of the whole record: it does not finish). What is proven: cutting the record in two already turns > 6,130 s
into 2 x < 530 s; 100-kb windows turn it into 41 x < 34 s (612 s CPU); settling the array from xrep2 turns it into 9.8 s.

## Summary
1. The bottleneck is TRF on long, low-identity, short-period, low-complexity arrays: Darevskia (TTCC)n scaffolds at 76-85 %
   (750-970 s/Mb; 72 such records = 0.8 % of the genome and 47 % of TRF CPU) and the Sceloporus period-10 array at
   66-68 % (2.8 Mb; whole record > 6,130 s, unfinished). xrep2 finds all of them; the settle rule (ident >= 0.90) rejects them.
   Control: CLsat1 scaffolds of the same length and tandem share run at 9-19 s/Mb.
2. Mechanism: 81-85 % of TRF time is in GetTopPeriods (tr30dat.c 2446-2544), called once per candidate-period test over
   the aligned stretch. (TTCC)n: few tests, each very costly (dinucleotide back-walk up to 6,000 bp; 4 dinucleotides).
   Period-10 66 %: a test every ~85 bp, each costlier as the array grows (~L^2 between 256 and 512 kb); patched = unpatched,
   so the #37 patch does not touch it. Something more costly happens only on the whole Sceloporus array (halves 404-526 s);
   not traced.
3. Hedgehog: no such arrays; wall = the largest chromosomes (record time ~ TRF-covered bp, r2 0.97).
Solutions (time, recall vs plain TRF or vs window-TRF):
| | Darevskia | hedgehog | Sceloporus record | loses |
|---|---|---|---|---|
| 1. settle short periods at low ident (p <= 6, ident >= 0.75, frac >= 0.98) | CPU 3,545 -> 1,366 s; 32-slot wall 245 -> 91 s; recall 0.9964 -> ~0.9960 | no change (432 s); recall unchanged | not caught (period 10, ident 0.68) | 4-5 kb gaps between xrep2 rows; TRF consensus/score for settled arrays |
| 1x. same with p <= 20, frac >= 0.90, any ident | not run | not run | > 6,130 s -> 9.8 s; recall 0.9967 of window-TRF | same as 1, more so; risk of bridged arrays (frac 0.91-0.96) not checked on other genomes |
| 2. windows (2 Mb + 10 kb; 100 kb for arrays) | with 1: wall 90 s (32 slots), CPU 1,369 s, recall 0.9960 | NC_080170.1: 456 s -> max window 70 s, bp identical; wall bound ~CPU/32 = 203 s | 100 kb windows: 612 s CPU, max 33 s; two halves: < 530 s each | arrays longer than the window are reported in pieces; no whole-array consensus; needs overlap >= array piece wanted unbroken (no overlap: 0.964 recall on 180.1) |
| 3. start costly records first | 245 -> 212 s alone | none | - | nothing; useful only with 1 or 2 |
Not tested: plain TRF on the whole Sceloporus record (the other session's run is the reference, unfinished); rule 1x on
Darevskia/hedgehog genomes; windows for the whole hedgehog genome (stopped by me to free cores); which feature of the real
(TTCC)n arrays makes them 3x costlier than synthetic ones; the code path of the whole-array Sceloporus cost; TRF -l or other
TRF parameters; any genome other than these three.
Scripts (local copies C:\work\knowlege\methods\exact-repeat-masking\xreptrf_agent\, server therioserver:/home/toki/tmp/xreptrf_agent/):
q1-q3 (content, regression), q4-q5 (windows, synthetic, gprof), q6 (settle variants), q7 + xrep_trf_agent.sh (solution 1),
q8 (windows NC_080170.1), q9 (scheduling simulation), q10 (recall), q11 (1+2 whole genome), q12 + s_sce1-5 (Sceloporus),
stop_q11.sh, peek*.sh, look*.sh, waitfor.sh, w4.sh, w5.sh, launch_*.sh.
