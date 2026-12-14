STATE: DONE 2026-12-15. Nothing running. Work folder therioserver /home/toki/tmp/sear_realign/ (1.1 GB after clean-up, listing at the end).

# Report: where ssearch36's time goes inside sear, and how to cut it (2026-12-14)

Brief: `C:\work\knowlege\methods\exact-repeat-masking\sine_prefilter\agent_brief_sear_realign_cost.md`.
Work folder: therioserver `/home/toki/tmp/sear_realign/`.

## Plan and tests decided before any run

- Control: unchanged ssearch36 (36.3.8g, conda env sinederella) on the toy input, run through sear's own command line,
  must give the same raw hit file and per-query BED as a second identical run (cmp). This also tells whether runs are
  byte-reproducible at all (memory note `sinederella_runs_not_byte_reproducible`: reruns differed by a clock seed under the
  old `-z 11`; `-z 3` has no shuffles, and sear's shuffled-window cut must be checked for a fixed seed).
- An option "works" only if (a) sear's final per-query BED files and raw hit files are byte-identical (cmp) to the
  control, and (b) wall time is lower in two timed runs with `uptime` noted before each. Any byte difference = result
  change, traced on a few loci, reported, not adopted.
- Profile before fixing: split time into score scan, alignment(s), statistics, output.

## Finding 1 (source reading): ssearch36 already re-aligns only a box, but finds the box with a slow scalar pass

Source: FASTA36 36.3.8j1 local copy `C:\work\zooinformatics_course_internal\src\fasta36\src` (to be re-checked in 36.3.8g).

- sear calls ssearch36 once per query and part (`sear` lines 623-637, 663), not 8 queries per call as in the
  2026-12-13 measurement; `SEAR_M8=8CB` by default (`sear` line 491, `SEAR_IDENTITY=own` line 469). SINEderella calls
  `sear -k qfile genome.search.fa 0.8 65 50` per consensus (`SINEderella` line 1252), so no minus-bank rounds.
- Each reported (window, strand) is aligned by `do_walign` (`dropgsw2.c` 1000-1040) -> `nsw_malign` (`wm_align.c`
  148-297) -> `sw_walign` (`wm_align.c` ~40-131). `sw_walign` is: (1) a plain scalar Smith-Waterman forward pass over the
  WHOLE window (query x window, `wm_align.c` 66-90, 2-D lookup `pam2p[j][*aa1p]`, no SIMD) to find the best score and its
  end; (2) a backward pass from that end until the score is reached, to find the start (99-119); (3) Myers-Miller global
  alignment only inside that box (`NW_ALIGN`, line 128). So option 3 of the brief ("traceback only in the box") is
  already what ssearch36 does; the expensive part is step (1), a scalar full-window pass.
- Further alignments (`do_rep`, sear's `-E "1e-6 1e-6"`): `nsw_malign` recurses on the sequence LEFT of the alignment
  (`aa1[0..min1)`) and RIGHT of it (`aa1[max1..n1)`), each again with a full scalar forward pass (lines 204-276), until a
  piece scores <= `repeat_thresh` (set in `comp_lib9.c` 1534-1551). Every recursion ends in failing passes on the leftover
  pieces, so the scalar cells per window are about (number of alignments + number of failing leaf pieces) x query x
  piece length. GUESS until measured: in a window with one copy that is ~2 full-window scalar passes.
- The alignment stage is threaded: `buf_align_seq` (`compacc2e.c` 3612-3744) hands buffers of
  `nbest / (4 x workers)` sequences to the worker threads (`COMP_THR`). Serial parts around it: `pre_load_best`
  (`compacc2e.c` 991-1125) re-opens the library and re-reads every reported window from disk one by one
  (`re_openlib`, `RANLIB`, `re_getlib`), and `showbest` output (`comp_lib9.c` 1590).

## Finding 2 (measured): threads are fully used; `-d 0` does not switch alignments off under `-m 8CB`

Script `therioserver:/home/toki/tmp/sear_realign/prof1.sh`, outputs `prof1/*.time` (`/usr/bin/time` "%e %U %S %P") and
`prof1/*.out`; input `data/chr_part1.fa` = every 20th 3,000/2,000 window of NC@U@080169.1 (3,184 windows, sear's part 1),
each query alone, sear's exact ssearch36 line. Load average 29-31 on 128 cores (`prof1/uptime.log`).

| query | rows | sear line `-T 16` wall s (rep 1 / rep 2) | CPU % | same `-T 1` wall s |
|---|---|---|---|---|
| e1-1 | 5,226 | 0.77 / 0.76 | 1510 | 11.56 |
| e1-2 | 9,102 | 1.20 / 1.21 | 1523 | 17.74 |
| e1-3 | 4,448 | 0.73 / 0.66 | 1521 | 9.12 |
| e2-1 | 7,601 | 1.27 / 1.31 | 1511 | (see prof1.log) |
| e2-3longA | 8,410 | 2.03 / 1.93 | 1547 | |
| e2-3longB | 7,568 | 2.19 / 2.09 | 1547 | |
| e2-4 | 7,143 | 1.20 / 1.19 | 1518 | |
| e2-4long | 7,648 | 1.77 / 1.81 | 1519 | |

- 16 threads give 15x over 1 thread (e1-1 11.56 / 0.77 s; e1-2 17.74 / 1.20 s): no serial stage worth fixing; option 4
  (more processes, fewer threads) cannot gain much within 16 cores.
- Adding `-d 0 -b 100000` to the `-m 8CB` line changes neither the rows nor the time (prof1 `C1_d0`/`C2_d0`): with
  `-m 8` the alignments are computed anyway (`comp_lib9.c` 1525-1528 calls `buf_align_seq` whenever MX_M8OUT is set).
  `-m 8C` (no BTOP) takes the same time as `-m 8CB` (prof1 `B_8C`). So BTOP output costs nothing measurable.

The T=1 column for the other queries (prof1.log): e2-1 18.73, e2-3longA 28.52, e2-3longB 32.46, e2-4 18.01,
e2-4long 26.40 s; `-m 8C` (B_8C) wall: e1-1 0.81, e1-2 1.22, e1-3 0.61, e2-1 1.24, e2-3longA 1.85, e2-3longB 2.08,
e2-4 1.19, e2-4long 1.76 s, i.e. the same as `-m 8CB`.

## Finding 3 (measured): 89-91 % of CPU is ONE function, `sw_walign`; the SIMD scan is 5-7 %

Script `prof2.sh`, outputs `prof2/` (therioserver /home/toki/tmp/sear_realign/).

- Scores only (sear's line without `-m 8CB`, with `-d 0 -b 100000`, so `buf_align_seq` is never called) on the same
  part, 16 threads, wall s: e1-1 0.07, e1-2 0.07, e1-3 0.06, e2-1 0.13, e2-3longA 0.14, e2-3longB 0.16, e2-4 0.09,
  e2-4long 0.11 (`prof2/S_*.time`), against 0.66-2.19 s with alignments: the alignment stage is 89-94 % of wall time
  per query, consistent with the 2026-12-13 inference (93 %).
- `perf record -g` of sear's exact line (conda binary, not stripped, 16 threads), self time by symbol
  (`prof2/perf_e2-3longB.top`, `prof2/perf_e1-2.top`):

| symbol | e2-3longB | e1-2 |
|---|---|---|
| `sw_walign` (scalar forward + backward pass) | 89.17 % | 91.23 % |
| `nw_align` (Myers-Miller in the box) | 4.89 % | 3.32 % |
| `smith_waterman_sse2_byte` + `_word` (the scan) | 5.52 % | 4.82 % |
| everything else (output, stats, re-reading, malloc) | < 0.5 % | < 0.6 % |

- So: not statistics, not output, not re-reading the windows (`pre_load_best`), not the traceback (`nw_align` 3-5 %),
  not a serial stage. The time is the scalar O(query x window) dynamic programming in `sw_walign`, run once per
  alignment plus once per failing left/right piece (Finding 1). The backward pass inside `sw_walign` is bounded by the
  box (query x copy), so by the code it is the smaller part; the forward pass over the whole window/piece is the cost
  (inference from the code; the patch below measures it directly).
- Consequence for option 3 of the brief: ssearch36 already does traceback only in the box; what costs is FINDING the
  box with a scalar pass. The fix is to find (score, end) with SIMD, exactly as the scalar loop does.

## Finding 4 (control): unchanged sear + conda ssearch36 is byte-reproducible on the 3-Mb toy

`sear_run.sh LABEL BINDIR GENOME` (therioserver /home/toki/tmp/sear_realign/) runs the copied sear (main 001c184) on
each of the 8 consensuses with `THREADS=16`, `sear -k q.fa genome.fa 0.8 65 50` (SINEderella's call). Runs
`runs/toy_conda1` and `runs/toy_conda2` on `data/toy.fa` (first 3,000,000 bp of NC@U@080169.1): every output file
(per-query `gen-*.bed`, `gen-*.bnk`, `gen-*.rawhits.tsv`, the 20 parts, the shuffled windows, the sear logs) is
identical by `cmp`; only `run.info`/`times.txt` differ. Total wall 26.85 s and 26.89 s (load 22-30 on 128 cores).
So any byte difference in a later run is caused by the change, not by noise.

## Build note

The 36.3.8g source (tag `fasta-v36.3.8g` of github.com/wrpearson/fasta36, the tarball bioconda's recipe names) does
not compile with the server's gcc 15.2 (C23 default: `nmgetlib.c:466: too many arguments to function
'ncbl2_closelib'`, `build/fasta36_g.make.log`); rebuilt with `-std=gnu17` (the default of gcc 10.3 that bioconda used).

## Finding 5 (measured): an exact SIMD forward pass makes sear's ssearch36 line 3.4-4.1x faster with the same rows

Patch: `therioserver:/home/toki/tmp/sear_realign/patch/` (`sw_fwd_simd.c`, `wm_align.c`, `wm_align.diff` against
36.3.8g `src/wm_align.c`). `sw_fwd_simd()` computes the forward pass of `sw_walign` (wm_align.c 54-90) with Farrar's
striped SSE2 layout in signed 16-bit lanes and a per-row maximum; on a new best row it scans that row for the smallest
query position with the best score. That returns exactly what the scalar loop returns: the best score and the FIRST
cell in row-major order that holds it (the scalar loop updates only on `h > score`, rows outer, query inner). The
backward pass, Myers-Miller traceback, `CHECK_SCORE` and the left/right recursion are unchanged. If the score could
pass 30,000 (int16 room) it returns -1 and the scalar code runs. Builds (same flags as bioconda's recipe +
`-std=gnu17`): `build/fasta36_g` (unpatched), `fasta36_simd` (`-DSW_FWD_SIMD`: SIMD replaces the scalar pass),
`fasta36_chk` (`-DSW_FWD_CHECK`: scalar pass runs, then SIMD, and every call is compared), `fasta36_o3` (unpatched,
`-O3 -march=native`).

Validation on `data/chr_part1.fa`, 8 queries, sear's exact line, 16 threads (`val1.sh`, `val1/`, `val1.log`):

- Check build: 0 mismatches and 0 fallbacks in all calls (stderr counted in steps of 1,000: >= 131,000 forward passes,
  every one equal in score, end row and end column to the scalar loop).
- Raw ssearch36 output is NOT byte-reproducible even between two runs of the conda binary: rows with equal scores come
  out in thread-arrival order (e.g. `val1/conda_1_e1-1.out` vs `prof1/A1_8CB_e1-1.out`: the same row at line 16 and 19),
  and the comment line holds the binary path. sear sorts the rows (`sort -V`, `sear` line 671) before anything else,
  so its outputs are reproducible (Finding 4). Compared as sorted rows (comments dropped), all 72 outputs (conda x2,
  unpatched build x2, SIMD x2, check x1, O3 x2; 8 queries each) are identical to the conda run of prof1.

| query | conda (wall s, rep1/rep2) | unpatched 36.3.8g build | SIMD patch | O3 -march=native, unpatched |
|---|---|---|---|---|
| e1-1 | 0.76 / 0.77 | 0.58 / 0.62 | 0.21 / 0.22 | 0.50 / 0.56 |
| e1-2 | 1.17 / 1.15 | 0.88 / 0.90 | 0.30 / 0.29 | 0.81 / 0.76 |
| e1-3 | 0.62 / 0.65 | 0.47 / 0.53 | 0.20 / 0.17 | 0.41 / 0.45 |
| e2-1 | 1.29 / 1.26 | 0.97 / 1.03 | 0.38 / 0.36 | 0.79 / 0.77 |
| e2-3longA | 1.92 / 1.90 | 1.46 / 1.47 | 0.53 / 0.51 | 1.21 / 1.23 |
| e2-3longB | 2.11 / 2.15 | 1.65 / 1.68 | 0.56 / 0.55 | 1.40 / 1.34 |
| e2-4 | 1.22 / 1.24 | 0.93 / 0.95 | 0.38 / 0.31 | 0.77 / 0.82 |
| e2-4long | 1.79 / 1.74 | 1.37 / 1.41 | 0.42 / 0.48 | 1.20 / 1.14 |
| sum | 10.88 / 10.86 | 8.31 / 8.59 | 2.98 / 2.89 | 7.09 / 7.07 |

- Note: our own unpatched rebuild of the same source is already 1.29x faster than the conda binary (GUESS: gcc 15.2 vs 10.3; cause not tested);
  the SIMD patch is 3.7x over conda on this part (10.87 / 2.94 s, means of the two sums). CPU use drops from ~1520 % to
  ~1330 %, so with the alignment cost gone the part is now short enough for start-up/serial parts to show.

## Finding 6 (measured): sear on the toy, byte-identical; where the time goes after the patch

`val2.sh`, `val2.log`. sear (copy of main) on `data/toy.fa`, all 8 queries, with the build's directory first in PATH:
all 24 final files (`gen-*.bed`, `gen-*.bnk`, `gen-*.rawhits.tsv`) of `runs/toy_g` and `runs/toy_simd` are identical
(`cmp`) to `runs/toy_conda1`. Total wall for 8 queries: conda 26.85 / 26.89 s, unpatched rebuild 25.12 s, SIMD 15.57 s
(1.7x; on 3 Mb a large share is sear's own fixed work: splitting, the shuffled-window cut, bedtools).
(A first "SIMD + O3" toy run, 15.53 s, used a binary identical to the SIMD one because make reused the copied objects;
it is discarded and rebuilt from clean objects: `build/fasta36_simdo3`.)

perf of the SIMD build on part 1, e2-3longB (`prof3/perf_simd.data`), self time: `sw_fwd_simd` 39.26 %, `nw_align`
19.36 %, `sw_walign` (now the backward pass) 15.34 %, the scan (`smith_waterman_sse2_byte` + `_word`) 24.20 %, rest < 1 %.

## Finding 7: SIMD + `-O3 -march=native` adds nothing; patch file

- `build/fasta36_simdo3` (patch + `-O3 -march=native`, rebuilt from clean objects; `val3.log`): part 1, 8 queries,
  sum of wall 2.93 / 3.00 s (rows identical, sorted, to conda), against 2.98 / 2.89 s for the SIMD build with
  bioconda's flags. Toy sear: 15.59 s, 24 of 24 files identical to the conda control.
- Patch as a diff against tag `fasta-v36.3.8g`:
  `C:\work\knowlege\methods\exact-repeat-masking\sine_prefilter\ssearch36_sw_fwd_simd.diff` (changes `src/wm_align.c`,
  adds `src/sw_fwd_simd.c`, md5 of the new file 4a2f87299ba6f0964b930a29cf2408aa). Checked on therioserver: `patch -p1`
  on a fresh export of the tag reproduces the two files that were built and tested (`cmp`). Build: bioconda's line
  (`make -C src -f ../make/Makefile.linux64_sse2 all`) with `CC="gcc <flags> -std=gnu17 -DSW_FWD_SIMD"`; the
  other programs of the package fail on gcc 15 (`dropfx2.c` implicit int), ssearch36 links (it uses `lwm_align.o`,
  built from `wm_align.c`).

## Finding 8 (measured): whole chromosome, sear unchanged, only the ssearch36 binary swapped: 2.2x, byte-identical

`val3.sh`, `val3.log`, runs `runs/chr_*` (therioserver /home/toki/tmp/sear_realign/). sear (main 001c184) on
`data/chr.fa` (NC@U@080169.1, 127,350,028 bp), 8 consensuses one after the other, `THREADS=16`, two interleaved rounds.

| run | ssearch36 | total wall, 8 queries | load avg at start | final files identical to chr_conda1 |
|---|---|---|---|---|
| chr_conda1 | conda 36.3.8g | 348.85 s | 36.81 | (reference) |
| chr_simd1 | 36.3.8g + SIMD patch | 155.52 s | 38.87 | 24 / 24 |
| chr_simdo3_1 | + `-O3 -march=native` | 151.24 s | 32.05 | 24 / 24 |
| chr_conda2 | conda 36.3.8g | 339.77 s | 32.92 | 24 / 24 |
| chr_simd2 | 36.3.8g + SIMD patch | 155.73 s | 37.63 | 24 / 24 |
| chr_simdo3_2 | + `-O3 -march=native` | 152.14 s | 32.98 | 24 / 24 |

Files compared with `cmp`: `gen-<query>.bed`, `gen-<query>.bnk`, `gen-<query>.rawhits.tsv` for all 8 queries
(221,807 loci in the 8 BED files of chr_conda1). Gain: 344.3 / 155.6 s = 2.21x (means). Per query (`runs/*/times.txt`)
e.g. e2-3longB 61.36 -> 22.57 s, e1-1 36.77 -> 21.89 s (e1-1 also builds the 20 parts).

## Finding 9 (measured): what is left in a sear call after the patch

`stage.sh`: sear with the SIMD build on the chromosome, e2-3longB, parts already built (as in a SINEderella step-1 loop),
traced with `bash -x` and a time stamp per command (`runs/stage/trace.log`; tracing adds overhead). Of 25.27 s traced:
the ssearch36 search of the 20 parts with its filter pipe (`sear` 627, 663-671) 14.37 s; `sear` line 198
(`head -n 100 genome | grep -c` for tabs in headers) 3.93 s; the shuffled-window cut search (589) 0.92 s; bedtools
merge/sort/getfasta lines < 1 s each. Line 198 costs this much only because my test chromosome `data/chr.fa` is one
127-Mb line (made with `seqkit seq -w 0`); the run's `genome.clean.fa` is wrapped at 60 bases (fai column 4), so in a
real run this line is cheap. It is in all my chromosome runs equally (~4 s per query), so the real gain is slightly
larger than 2.21x (GUESS: about 2.4x if ~32 s are removed from both; not measured). With the patch, ssearch36 is
still ~60 % of a sear call; inside it (Finding 6) the SIMD forward pass is 39 %, the scalar backward pass 15 %,
`nw_align` 19 %, the scan 24 %.

## Answer

1. Where the time goes: 89-91 % of ssearch36's CPU in sear's search is one scalar function, `sw_walign`, which for
   every reported window (and again for every left/right leftover piece while it looks for further alignments) runs a
   full query x window Smith-Waterman pass without SIMD just to find where the best alignment ends; the traceback
   itself is already limited to the box (`nw_align`, 3-5 %), the scan is 5-7 %, statistics/output/re-reading < 1 %,
   and the 16 threads are fully used (15x over 1 thread).
2. Best option: replace that forward pass with an exact SIMD (SSE2, 16-bit striped) version that returns the same
   score and the same end cell (first in row-major order); a check build compared every call (>= 131,000) and found 0
   differences.
3. Measured gain: sear's ssearch36 line 3.7x faster on part 1, the whole sear run on the hedgehog chromosome 2.21x
   faster (344 -> 156 s, two rounds each), with all 24 final files byte-identical to the unchanged run.

### Options from the brief, ranked

| option | result | output |
|---|---|---|
| exact SIMD forward pass in `sw_walign` (patch) | 2.21x whole sear run; 3.7x the ssearch36 line | identical (24/24 files, 2 rounds) |
| rebuild 36.3.8g with gcc 15 (no patch) | 1.29x the ssearch36 line on part 1 (10.87 -> 8.45 s) | rows identical (sorted) |
| `-O3 -march=native` | 1.53x line, unpatched (7.08 s); nothing on top of the patch (2.97 vs 2.94 s; 151.2/152.1 vs 155.5/155.7 s whole run) | rows identical / 24/24 |
| `-m 8C` instead of `8CB`; `-d 0 -b` with `-m 8` | no change in time (alignments are computed whenever `-m 8` is set) | - |
| traceback only in a box (brief option 3) | already what ssearch36 does (wm_align.c 93-128) | - |
| more processes x fewer threads (option 4) | not worth testing: no serial stage, 15x on 16 threads | - |
| 1-kb windows (option 5) | not retested; changes loci (earlier README section), so a result change | changes |

### Not tested

- AVX2 (16 lanes) version of the forward pass; a SIMD backward pass; skipping failing leaf pieces separately (the SIMD
  pass already makes them cheap). Possible further gain is bounded by the remaining shares above.
- Other genomes, other query sets, queries long enough that the int16 guard falls back to the scalar code
  (max score x query length > 30,000, i.e. roughly > 6,000 bp with the +5 match; sear sends such queries to minimap2).
- Using the patched binary inside SINEderella (the shuffled-window cut, step-1 loops, the 10-cycle voting) end to end.
- Comparison with fastsear (second session): not done; fastsear changes 7 of 76,079 loci, this patch changes none.
- Upstreaming: the patch is against 36.3.8g only; 36.3.8j1 has the same `sw_walign` (local copy, lines 37-131) but
  was not built.

## Work folder at the end (therioserver /home/toki/tmp/sear_realign/, `du -sh`)

Removed by me before listing: `runs/*/genome.fa.2k.part_*.bnk`, `runs/*/genome.fa.2k.part_*.bnk.fai`,
`runs/*/genome.fa.2k.part_shuffled.fa`, `prof2/perf_*.data`, `prof3/perf_simd.data` (2.6 GB -> 1.1 GB).

| item | size |
|---|---|
| runs/ (chr_conda1/2, chr_simd1/2, chr_simdo3_1/2 110 MB each; stage 9.5 MB; 5 toy runs 4 MB each) | 684 MB |
| data/ (chr.fa, toy.fa, chr_part1.fa, toy_all.fa) | 138 MB |
| val1/ (raw ssearch36 outputs) | 123 MB |
| prof1/ | 73 MB |
| build/ (fasta36_g, _simd, _chk, _o3, _simdo3 + make logs) | 59 MB |
| src/ (git clone of wrpearson/fasta36) | 15 MB |
| prof2/ 6.6 MB, prof3/ 1.8 MB, patch/ 32 KB, searcopy/ 64 KB, q/ 36 KB, scripts and logs 4-8 KB each | |

Nothing outside the work folder was written; `/home/toki/tmp/fs_cmp` and `/home/toki/tmp/handoff_check` untouched.
