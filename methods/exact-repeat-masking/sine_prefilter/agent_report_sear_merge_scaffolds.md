STATE: 2026-12-14 15:20 FINISHED. No jobs running, no PIDs. Answer at the end of this file.

# Report: is merging short scaffolds before sear worth it?

## Plan before any run (written first, per brief)

- Merging is worth it only if (a) short scaffolds make up a large share of the windows/searched bases AND (b) ssearch36 time per window has a large fixed per-sequence part, so fewer sequences save time not removed by the cells. Measure: time per window for very short windows vs full 3-kb windows.
- Merging is not worth it if short scaffolds hold only a small share of searched bases (bound on gain), or if time is cell-dominated (the cells are the same after merging), or if results change.
- Control: hedgehog chromosome NC_080169.1 (no short scaffolds): merge rule must change nothing; merged and unmerged output identical.
- Toy test with planted copies across junctions before any genome-sized run.


## Facts read from sear (branch sear-window-size, C:\work\Surface\toki\SINEderella\sear; load was 0.07 on therioserver at 13:50)

- Windows: `seqkit sliding -g -s $SEAR_STEP -W $SEAR_WIN` (sear line 531, defaults 2000/3000 line 414), streamed into 20 parts by `seqkit split2 -p 20` (round-robin by count).
- Cut: shuffled windows spread over the whole bank (lines 553-573, `SEAR_CUT_SAMPLE=spread`), count of windows per part = ceil(total windows/20) written to `.n` (line 569); cut = fit of the best scores (`shuffle_cut.py cut`, line 587). So merging changes both the shuffled-window content (N spacer inside) and N_part.
- Search: `ssearch36 -g -3 -Q -n -z 3 -E "1e-6 1e-6" -w 95 -W 70 -m 8CB` per part (lines 621, 627), pieces of 25,000 sequences when a part has more (SEAR_MAX_SEQS, line 615).
- Windows back to genome: offset parsed from the `_sliding:S-E` name (lines 752-756, `to_genomic` 725-750), contig name by stripping `_sliding...`.
- Query set for Galemys: 5 consensuses d1-d5 (1,309 bp in total, ~260 bp each), local file `C:\work\gpy\overnight\dmo_bank.fa` (used in `C:\work\Raks_COI\results\galemys_tal_fills\results.md`, line 3 "consensuses d1-d5"). I will upload this file; no consensus invented.

## Scaffold length distribution (from the .fai files, copied to therioserver:/home/toki/tmp/sear_merge/data/GPY.fai and Eeu.fai)

| assembly | scaffolds | bases | scaffolds < 1 kb | < 3 kb | < 10 kb | < 100 kb |
|---|---|---|---|---|---|---|
| *Galemys* GCA_019455555.1 | 12,306 | 1,828,347,170 | 9,031 (73.39 %; 6.18 Mb = 0.34 %) | 10,432 (84.77 %; 8.83 Mb = 0.48 %) | 11,189 (90.92 %; 12.76 Mb = 0.70 %) | 11,749 (95.47 %; 31.75 Mb = 1.74 %) |
| hedgehog whole assembly (genome.clean.fa) | 1,174 | 2,720,683,831 | 0 | 11 (14.0 kb) | 16 (47.3 kb) | 921 (49.4 Mb = 1.82 %) |

Reading (first bound): in the most fragmented assembly available, 85 % of scaffolds are under 3 kb but they carry 0.48 % of the bases. Whatever merging does, it can touch at most ~0.5 % of the bases (<3 kb) or 1.7 % (<100 kb). Windows-per-scaffold counts follow below.

## Window counts (exact, `seqkit sliding -g -s 2000 -W 3000` as in sear line 531; therioserver:/home/toki/tmp/sear_merge/data/GPY.win.tsv and Eeu.win.tsv, made by win_count.sh)

Windows and window bases by the length class of the scaffold they come from:

| assembly | class | windows | window bases |
|---|---|---|---|
| *Galemys* | < 1 kb | 9,031 | 6,181,047 |
| *Galemys* | 1-3 kb | 1,994 | 2,916,832 |
| *Galemys* | 3-10 kb | 2,316 | 5,338,149 |
| *Galemys* | 10-100 kb | 9,774 | 28,058,767 |
| *Galemys* | >= 100 kb | 898,579 | 2,694,481,020 |
| *Galemys* | total | 921,694 | 2,736,975,815 (1.497 x the 1,828 Mb genome) |
| hedgehog whole | < 3 kb | 11 | 14,000 |
| hedgehog whole | 3-10 kb | 20 | 46,530 |
| hedgehog whole | 10-100 kb | 25,132 | 73,367,185 |
| hedgehog whole | >= 100 kb | 1,335,737 | 4,006,720,317 |
| hedgehog whole | total | 1,360,900 | 4,080,148,032 |

Bound: *Galemys* windows from scaffolds < 3 kb = 11,025 of 921,694 (1.20 %) holding 9.10 Mb of 2,737 Mb window bases (0.33 %). Scaffolds 1-3 kb give 1,994 windows from 1,401 scaffolds, i.e. the trailing partial window seqkit adds (a 2.5-kb scaffold = windows 1-2500 and 2001-2500; seen in the counts, mechanism inferred).
Windows from scaffolds < 100 kb: 23,115 (2.5 %), 42.5 Mb (1.55 % of window bases).
Short scaffolds are searched once (1.0 x their bases), long ones 1.497 x. Merging short scaffolds into long pseudo-sequences would therefore search them 1.5 x: more Smith-Waterman cells, fewer sequences.

## Prototype tools (my work folder only; sear itself unchanged; md5 of the sear copy = local clone, 1e11860348ed882f4df0ff768fa15da7, branch sear-window-size, HEAD 6f8568b)

therioserver:/home/toki/tmp/sear_merge/bin/ : `merge_scaffolds.awk` (scaffolds shorter than T are joined into MRG000001.. with a spacer of SP N, map file with pseudo coordinates), `unmerge.awk` (BED in pseudo coordinates -> scaffold coordinates; hits crossing a spacer or two scaffolds are written to a junction file and not converted), `gen_toy.awk` (toy genome with planted copies, truth table). Merge round trip checked on the toy: every scaffold cut back out of the merged FASTA has the same md5 as the original (no MISMATCH line, merge_4.sh output).

## Toy test (therioserver:/home/toki/tmp/sear_merge/toy/; 276 scaffolds, 480,568 bp, 272 shorter than 3 kb; 119 planted copies (not bridge) + 12 "bridge" pairs; queries d1-d5 of Galemys; sear run per query with Slf 0.8, Homology 65, Flank 50)

Planted: copies inside scaffolds (0/5/10/15 % substitutions, both strands), copies ending exactly at a scaffold end or starting at a scaffold start (20), two copies in one scaffold (6 scaffolds), copies truncated to 60-95 % (12), 4 long scaffolds with 3-6 copies, and 12 pairs of neighbouring scaffolds where one consensus copy is split (first 100-150 bases at the end of scaffold A, the rest at the start of B; neither piece reaches 80 % of the query, so the correct answer is no hit). Variants: unmerged (u) and all 272 short scaffolds merged with spacer 10, 50, 300, 1000 N (one pseudo-sequence of 0.4-0.5 Mb).

| variant | hits after mapping back (5 queries) | planted copies recovered (>= 50 % covered) | hits not on a planted copy | junction-crossing hits (dropped at unmerge) | lines identical to u | loci only in u / only in variant |
|---|---|---|---|---|---|---|
| u | 559 | 115 of 119 | 0 | - | 559 | - |
| m10 | 559 | 115 | 0 | 60 | 535 | 0 / 0 |
| m50 | 559 | 115 | 0 | 60 | 527 | 0 / 0 |
| m300 | 559 | 115 | 0 | 0 | 535 | 0 / 0 |
| m1000 | 559 | 115 | 0 | 0 | 534 | 0 / 0 |

(merge_6.sh/merge_7.sh/merge_8.sh logs; the 4 planted copies not found in u are 60-70 % truncated copies, below the 80 % length rule, same in every variant.)

- The 60 junction hits at spacer 10 and 50 = 12 bridge pairs x 5 queries: ssearch36 joins the two halves of a split copy across the spacer (alignment length 245 in a span of ~311 bp; a gap in the library costs 12 + 3n raw, sear line 453-456 raw function). With spacer 300 and 1000 none appear. Because they cross the junction they are dropped when mapped back, so the final loci equal the unmerged ones; but the "rawhits" file (any length) loses 122 lines at spacer 10/50 (702 vs 824 in u) because partial pieces were replaced by the chimeric alignment (merge_6 output).
- Loci are identical in every variant (0 only in one, 0 only in the other). Lines are not byte-identical: 24-32 of 559 differ, by 0.1 bit in the score, by identity (e.g. 86.78 vs 88.46 at the same bits), or by up to 5 bp in a coordinate (merge_8 output, classes: bits only 19, id only 6-13, coordinates 10-18). Cause: window cut positions and window lengths differ (the bit score moves 0.1 bit with window length, docs/WINDOW_SIZE.md line 434-440 text in sear; the merge of window hits takes the maximum identity of the windows it merges). This is a property of any shift of the windows, not of the spacer.
- The cut moved with spacer length: d4 38.2 bits (u) / 39.5 (m10) / 38.0 (m50) / 36.8 (m300) / 32.6 (m1000) (sear "cut for" lines of the five runs). Shuffled windows holding many N score lower; in this toy all windows are merged ones, in a whole assembly they are a small share (see below).
- A guess, not tested: a bridged alignment can swallow a real copy at a scaffold end if the next scaffold continues the consensus, and the unmerge would then drop it. Mapping back by clipping at the junction instead of dropping would avoid that; not built.

## Subset timing, rep 1 (therioserver:/home/toki/tmp/sear_merge/sub/timings.tsv; bench_sub.sh PID 2075240; sear with -k, THREADS=16, five queries d1-d5 one after the other as step1_search_extract.sh line 136 does; the load column includes my own 16-thread runs: it rose from 0.15 to 12 during the bench)

Banks: u3 = the 10,432 Galemys scaffolds < 3 kb as they are (8.83 Mb); m3_500 / m3_100 = the same scaffolds joined into 1-Mb pseudo-sequences with 500 / 100 N between neighbours; u100 = the 11,749 scaffolds < 100 kb (31.75 Mb); m100_500 = all of them joined, spacer 500.

| bank | windows | wall s (5 queries) | user s | first query wall | later queries wall (mean) |
|---|---|---|---|---|---|
| u3 | 11,025 | 21.5 | 158.6 | 5.6 | 3.97 |
| m3_500 | 7,024 | 38.4 | 346.9 | 11.2 | 6.79 |
| m3_100 | 4,939 | 40.7 | 383.4 | 10.5 | 7.54 |
| u100 | 23,115 | 52.6 | 548.6 | 13.3 | 9.82 |
| m100_500 | 18,819 | 67.0 / 67.0 (rep 1 / rep 2) | 726.6 / 725.5 | 18.4 | 12.14 |

(windows = "every Nth of X" in the sear log "cut windows" line, X = windows of the bank.) Merging made every subset slower, 1.8x wall and 2.2x CPU for scaffolds < 3 kb at spacer 500. Reason: the merged bank holds more bases (spacer) and every base is covered 1.5 times by the overlapping windows, while a scaffold shorter than a window is covered once. CPU per window base is about the same (u3 158.6 s for 9.1 Mb of windows; m3_500 346.9 s for about 21 Mb), i.e. the time is in the cells, not in the number of sequences. (Window-base counts for the merged banks are my estimate from bank size x 1.5, not counted.)
Load caveat: user time inflates when many threads share cores; rep 2 gives the same user time for m100_500 (726.6 vs 725.5) at load 11-12 in both.

## Per-sequence overhead vs cells: ssearch36 on the same bases as many short sequences and as 3-kb pieces (therioserver:/home/toki/tmp/sear_merge/micro/micro_times.tsv, merge_14.sh; ssearch36 -g -3 -T 16 -Q -n -z 3 -E "1e-6 1e-6" -w 95 -W 70 -m 8CB, as sear lines 621/627; no overlap, no spacer in either bank)

Bank A = the 10,432 Galemys scaffolds < 3 kb as they are (8,830,232 bases, mean 846 bp). Bank B = the same 8,830,232 bases cut into 2,944 pieces of 3,000 bp (the last shorter): same Smith-Waterman cells, 3.5x fewer sequences. Three repeats each (load 7-8, partly my own jobs).

| bank | query | wall s (3 reps) | user s (3 reps) | -m 8 lines |
|---|---|---|---|---|
| A (10,432 short sequences) | d4 | 0.793, 0.794, 0.794 | 10.87, 10.83, 10.82 | 6,727 |
| B (2,944 sequences of 3 kb) | d4 | 1.583, 1.585, 1.586 | 24.46, 24.50, 24.52 | 6,805 |
| A | d1 | 0.692, 0.697, 0.694 | 9.38, 9.37, 9.37 | 6,337 |
| B | d1 | 1.385, 1.387, 1.384 | 21.36, 21.33, 21.34 | 6,432 |

Fewer, longer sequences made the same bases 2.0x slower in wall time and 2.3x in CPU. So there is no per-sequence overhead worth saving here: the cost grows with sequence length at equal bases. The consistent reading (an inference, in line with README.md line 151, "93 % is the scalar re-alignment ssearch36 does for every reported hit" and with WINDOW_SIZE.md "1-kb windows 1.6x faster than 3-kb"): ssearch36 re-aligns each hit over the whole library sequence, so the cost per hit is proportional to the length of the sequence it lies in; short sequences are cheaper per base. I did not profile ssearch36 to confirm.

## Stage trace of one sear run (d4, fresh splits, bash -x with a timestamped PS4; therioserver:/home/toki/tmp/sear_merge/trace_u3 and trace_m3_500; only steps taking > 0.4 s listed)

- u3: total traced 8.77 s; the cut-window sampling awk 1.80 s, the search of the shuffled windows 1.07 s.
- m3_500: total traced 14.67 s; the cut-window sampling awk 4.93 s, the search of the shuffled windows 1.38 s.
(The search of the 20 parts is one pipeline line and does not show separately at this size; the whole-genome run below traces it.)

## Whole Galemys assembly, unmerged (u) against scaffolds < 3 kb joined with 500 N (m); 5 queries d1-d5, sear -k, THREADS=16, bench_full.sh PID 2397621, 14:08-15:12 (therioserver:/home/toki/tmp/sear_merge/full/{u,m}/, logs/bench_full.log)

Merge itself: 9 s wall for the whole genome (m/merge_time.txt); merged bank 1,856,336,358 bytes (one extra full copy of the genome on disk, 1.86 GB; parts of the 1.5x windows come on top).

| query | cut u (bits) | cut m | wall u s | wall m s | user u s | user m s | loci u / m (mapped back) | only in u | only in m | identical lines | hits on < 3 kb scaffolds u / m |
|---|---|---|---|---|---|---|---|---|---|---|---|
| d1 | 66.4 | 67.8 | 316.6 | 470.8 | 3459 | 4194 | 404,615 / 404,565 | 50 | 0 | 404,311 | 1,878 / 1,877 |
| d2 | 76.9 | 77.5 | 314.2 | 411.0 | 3943 | 4636 | 396,477 / 396,467 | 10 | 0 | 396,273 | 1,664 / 1,664 |
| d3 | 76.6 | 78.3 | 321.5 | 432.8 | 4066 | 5051 | 400,045 / 400,023 | 22 | 0 | 399,794 | 1,681 / 1,681 |
| d4 | 79.6 | 80.0 | 324.0 | 426.6 | 4081 | 4834 | 400,171 / 400,166 | 5 | 0 | 399,953 | 1,683 / 1,683 |
| d5 | 73.6 | 75.8 | 346.3 | 419.4 | 4067 | 4681 | 406,912 / 406,878 | 34 | 0 | 406,615 | 1,798 / 1,797 |

- Windows per part 46,085 (u) and 45,885 (m) (sear "cut for" lines). No junction-crossing hits at spacer 500 (junction-dropped = 0 in all five).
- Loci: 121 loci in total (of ~2.0 M) exist only in the unmerged run and none only in the merged run (merge: 0 of 5). The unmerged-only loci lie just above the unmerged cut (bits 66.4-67.4 against a merged cut of 67.8 for d1, first 14 listed by merge_18.sh), and are scattered over long scaffolds, not on the short ones (hits on < 3 kb scaffolds differ by 1 locus in d1 and d5, 0 in d2-d4). Cause: the cut rose by 0.4-2.2 bits because the window count and the sample of 10,000 shuffled windows changed (stride 92 against 91 in the trace, `awk -v st=...`), not because of the short scaffolds themselves. docs/WINDOW_SIZE.md (line quoted in sear lines 424-427) gives a range of 1.66 bits for the cut over 8 replicates of the sample, so a shift of this size is within what any change of the window set causes. Not tested: whether another sample on the unmerged bank would move the cut as much (no such run was made).
- Timing is NOT a clean comparison. Other users' jobs held the server load at 110-193 (of 128 cores) during u d4-d5 and the whole m run, against 3-18 at u d1-d3 (load_before column, timings.tsv). m was slower by 30-49 % in wall and 15-24 % in CPU, but cells alone predict about +1 % here (short-scaffold windows are 1.2 % of windows and merging adds 0.4 % bases; the stage gap in the first-query trace: cut-window sampling awk 19 s (u) against 33 + 54 s (m)), so I cannot attribute the difference to merging rather than to load. One run each; no repeat.
- Disk: u needed 3.9 GB, m 5.2 GB at the peak of splits (du of full/u and full/m before cleanup), m including the 1.86 GB merged bank.

## Answer

Merging pays for no assembly I could test. In *Galemys* (12,306 scaffolds, the most fragmented one here) the 85 % of scaffolds below 3 kb carry 0.48 % of the bases and 1.2 % of the windows, so even a free merge could save at most about 1 % of the search; and measured, merging made the searched subset 1.8x slower (wall) because ssearch36 cost per hit follows the length of the sequence the hit lies in (same bases as 3-kb pieces: 2.0x slower than as short scaffolds), the spacer adds bases and overlapping windows cover merged bases 1.5x. At the genome scale it changed 121 of ~2 M loci (all via a cut shift of 0.4-2.2 bits) and needs a spacer of at least ~5 x query length / 3 N (about 450 N for these queries) to avoid chimeric hits across junctions.

## Rule for which scaffolds to merge

None: do not merge. Reasoning chain (numbers above): (1) scaffolds >= 3 kb already fill windows (only a trailing partial window is saved, 2,724 partial windows from larger scaffolds in *Galemys*, from 13,749 windows shorter than 3,000 minus 11,025 from < 3-kb scaffolds); (2) merged subset 100 kb: 67.0 s against 52.6 s; (3) a spacer shorter than about 5 x query length / 3 lets split copies bridge (toy: spacer 10 and 50 bridged, 300 and 1000 did not; the formula is my derivation from the gap cost 12 + 3n, sear lines 453-456, not tested between 50 and 300).

## Not tested (guesses marked)
- Clean whole-genome timing on a quiet server and a repeat of the full runs; the full-run time difference is unexplained.
- A merge in which unmerge clips instead of drops junction-crossing hits; a real copy swallowed by a bridged alignment (guess: possible with spacer <= 50).
- Other query sets (long queries use minimap2 mode, which this does not touch), other assemblies of very many tiny scaffolds (> 85 % below 3 kb with higher base share), `SEAR_WIN` other than 3,000.
- Whether the cut shift also appears when only the shuffled-window sample changes on the same unmerged bank (control not run).
- Hedgehog control: the whole hedgehog assembly has 11 scaffolds < 3 kb (14 kb); the chromosome control (nothing to merge, output must be identical) was not run as a separate sear run: with nothing to merge the merge script passes the bank through unchanged by construction (merge_scaffolds.awk lines for T), which I did not test on NC_080169.1.

## Files left (therioserver:/home/toki/tmp/sear_merge/, 2.8 GB; deleted by exact name: kept splits in full/u and full/m, the 1.86-GB merged bank full/m/gpy.fa, micro/out_*.m8)
bin/ 16K, data/ 820K, full/ 2.5G (outputs, traces, bnk copies), micro/ 26M, sub/ 228M, tools/ 12K, toy/ 9.9M, trace_m3_500/ 15M, trace_u3/ 11M, sear 48K, bench_*.sh, logs/. No jobs running.
