---
title: "trf: Why TRF stalls on some long tandem arrays"
type: reference
generated: true
---

> Part of the [trf](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/trf/references/why-trf-stalls.md)

{% raw %}
# Why TRF stalls on some long tandem arrays

> Type: explanation (mechanism from code at `355c1f9`, measurements on therioserver 2026-12-10) with
> marked `notes`. Test scripts, sequences and outputs: `therioserver:/home/toki/tmp/trf_study/`.
> All runs: `trf <fa> 2 5 7 80 10 50 <P> -h -ngs` (satpipe parameters), wall seconds, `timeout 1200`.

## The problem as recorded

satpipe (CLsat) could not run TRF on the last part of the 85.8 Mb *Darevskia* scaffold JAWDKN010000003.1:
a whole-scaffold run was killed with no output, chunk 44 ran 49+ CPU-minutes, and repeated bisection left
pieces that never finished (C:\work\CLsat\docs\REPRODUCTION_RUN_2026-07-24.md:59-62;
C:\work\CLsat\manuscript\AUDIT_REPORT_FOR_AI_REVIEW.md:142-162). The records blamed the ~57 kb
(TTAGGG)n telomere at the scaffold end.

## Mechanism (code)

1. At every position i, each earlier occurrence of the same k-mer gives a candidate period d
   (tr30dat.c:4089-4111). Before testing d, TRF asks whether d is blocked:
   `Distanceseenarray[d].end >= i` (1069-1080).
2. A test is a wraparound alignment run **backward from i to the array start and forward to the array
   end** (`narrowbandwrap` 173: backward loop 260, forward loop 446), followed by a traceback and
   `GetTopPeriods` over the whole aligned region (2408; walks back up to 6,000 bp per base, 2452).
   One test costs O(array length) with a large constant.
3. After the test TRF stores `end = Maxrealrow` (4161, 4216): the row where the forward alignment had
   its **best score** (156-166, 560-567), not `Wrapend`, where it stopped scanning (556).
4. In a clean array the score keeps rising, the best row is the array end, and d stays blocked for the
   rest of the array: one test per d, linear time.
5. If the best row lies **before i** (the alignment score peaks somewhere and then drifts down without
   reaching 0, e.g. past a stretch of weaker copies), `end < i` and nothing is blocked. At i+1, i+2, ...
   the same candidate passes its criteria again and the same full-array alignment is launched again.
   Cost = (positions past the peak that pass the criteria) x (one full-array test) = quadratic in the
   array length. Described and patched by R. Hubley in TRF issue #37 (2026-10-02,
   https://github.com/Benson-Genomics-Lab/TRF/issues/37): "In this array the best score falls *before*
   the position the alignment was launched from (at 39,984 for every launch past position 40,300). The
   recorded end then blocks nothing, and TRF launches the same full-length alignment again from every
   later position in the array."

## Prediction written before testing, and what the tests said

Prediction (from the code, before the #37 report was found): pure arrays linear in length; maxperiod 100
= 500 (search floor 500); maxperiod 2000 ~4x slower than 500 because every multiple of 6 would be aligned
once; a pure 57 kb array 0.5-2 min, i.e. **no** stall on a pure telomere.
- Linear and P100 = P500: confirmed. P2000 only ~1.2x P500: wrong in size; gprof shows ~110
  alignments in total, independent of P, and the P2000 extra is 8.7 M best-period-list checks.
- "No stall on a pure telomere": confirmed on synthetic and on the real telomere.

## Measured

### Pure (TTAGGG)n between 5 kb random flanks (`results_conda.tsv`, conda TRF 4.10.0-rc.2)

| array | P100 | P500 | P2000 | records |
|---|---|---|---|---|
| 2 kb | 0.08 | 0.08 | 0.09 | 1 |
| 8 kb | 0.71 | 0.71 | 2.57 | 1 |
| 16 kb | 1.73 | 1.73 | 2.10 | 1 |
| 32 kb | 3.76 | 3.77 | 4.56 | 1 |
| 64 kb | 7.82 | 7.82 | 9.49 | 1 |
| 128 kb | 16.03 | 15.98 | 19.81 | 1 |
| 1 % substituted, 16 / 32 / 64 kb | | | 2.27 / 5.22 / 11.80 | 1 |

### Real windows of JAWDKN010000003.1 (`results2.tsv`, `results3.tsv`; stock = conda 4.10.0-rc.2, patched = 355c1f9 + #37 patch)

| window (scaffold coordinates) | content | stock | patched | records stock / patched |
|---|---|---|---|---|
| 85,776,501-85,832,912 (56.4 kb, scaffold end) | telomere, 99.6-100 % TTAGGG hexamers per 2 kb | 43.8 | 45.5 | 1 / 1 (period 6, 9,412 copies) |
| last 100 kb (85,732,913-end) | CLsat1 tail + telomere | 57.0 | 59.1 | 9 / 9 |
| 85,743,001-85,776,500 (33.5 kb, "half2") | CLsat1 end + junction | 0.52 | 0.51 | 9 / 9 |
| 85,710,001-85,726,500 (16.5 kb, "q1") | CLsat1 | 5.28 | 5.37 | 4 / 4 |
| 85,726,501-85,743,000 (16.5 kb, "q2") | CLsat1 | 13.15 | 6.69 | **6 / 4** |
| 85,710,001-85,743,000 (33 kb, "half1") | CLsat1 | **585.2** (P500 580.8, P100 580.6) | 23.3 | 8 / 8, byte-identical |
| 85,688,533-85,742,308 (53.8 kb) | CLsat1 | **1,113.7** | 5.4 | **8 / 7** |
| 85,710,001-85,776,500 (66.5 kb, the hand-made "prefix") | CLsat1 + junction | **613.2** | 13.3 | 16 / 16, byte-identical |

Control with a known answer (*D. immigrans* 360 bp satellite from the #37 bundle): 40 kb stock 8.31 /
patched 8.43 s, 300 records each; 45 kb stock 83.16 / patched 11.57 s, 344 records each.

Output comparison (`compare.sh`, whole `-ngs` files): 20 of 22 stock/patched pairs byte-identical
(all synthetic, both *D. immigrans*, telomere, tails, R1, R2, R3, R7). Two differ, and only by records
the patched build does not make: q2 loses rows `1 16500 period 292` and `1 16500 period 438`; the
53.8 kb window loses `1 53776 period 438` (copies 122.6, score 91,368). These are 2x / 3x multiples of
the 146 bp CLsat1 unit spanning the whole window.

MaxPeriod does not help: the 33 kb half1 window took 585 s at P2000, 581 s at P500 and 581 s at P100.

### gprof call counts (`gprof_results.txt`, `-O2 -fno-inline -pg` builds)

| input | wall | `narrowbandwrap` calls | `GetTopPeriods` calls (time) |
|---|---|---|---|
| pure 32 kb, P2000 / P500 | 5.0 / 3.9 | 112 / 112 | 66 (3.4 s) / 66 (3.5 s) |
| pure 64 kb, P2000 | 10.4 | 108 | 51 (7.1 s, 0.14 s each) |
| real telomere 56.4 kb | 46.0 | 230 | 249 (37.2 s, 0.15 s each) |
| CLsat1 q2 16.5 kb stock / patched | 13.2 / 6.7 | 1,909 / 1,138 | 1,425 (4.0 s) / 530 (2.2 s) |
| *D. immigrans* 45 kb stock / patched | 84.3 / 11.7 | 25,586 / 24,961 | 7,984 (57.6 s) / 7,359 (6.9 s) |

Reading: a pure array costs ~100-250 full-array tests whatever its length, so time is linear. The
stall is the extra tests: 625 extra full-array tests (~0.08 s each) make the 45 kb control 7x slower;
771 extra tests double the 16.5 kb CLsat1 window.

## What the records got wrong (`notes`, from files; owner to confirm)

- The piece that never finished in July was **not** the telomere. merge_chunk44_final.py:4-6
  (CODE_DEPOSIT/legacy/published_run/06_catalogue_finalize/85mb_recovery/) gives sub44_4_4 =
  85,710,001-end and the hand-made prefix = 85,710,001-85,776,500 ("excludes the ~57kb telomeric tail");
  bisect_prefix.sh and bisect_half1.sh show the prefix itself had to be halved and its first half halved
  again. The telomere was excluded without ever being run alone.
- The October 2026 therioserver chunked run (`satpipe_darevskia/run/logs/02b_large_unp_JAWDKN010000003.1.log`,
  900 s timeout) kept timing out only on pieces inside 85,684,758-85,757,409, down to 51 kb; the
  telomere piece 85,779,620-85,832,912 finished (`piece_coords.tsv`).
- Inside that region lie CLsat1 arrays (period 146, `candidates.tsv`: 85,389,509-85,768,587).
- So "the terminal ~57 kb telomeric array is genuinely unscannable" (REPRODUCTION_RUN_2026-07-24.md:59-62)
  should read: TRF stalls on the CLsat1 array at ~85.69-85.76 Mb; the telomere scans in under a minute.

## What to do in satpipe (`notes`: recommendations, not decisions)

1. Build TRF from `355c1f9` + the #37 patch (build-run-test.md) and run satpipe's own identity check
   (published catalogue) with it; the patch removed the stall on every CLsat1 window tested
   (585 -> 23 s, 613 -> 13 s, 1,114 -> 5 s) but dropped whole-window 292 / 438 bp multiple-period rows in
   two windows. Whether satpipe ever used such rows (Step 3 motif extraction) needs checking.
2. Keep `timeout` + bisection as the fallback; the re-launch cost is quadratic in the array length inside a
   piece, which is why pieces of ~20 kb finished and 50 kb did not.
3. Do not pre-mask telomeres for speed: they are not the cause. Pre-masking short-period arrays
   (tantan/longdust -> `N`) is a separate option only if short-period arrays prove slow elsewhere.
4. Do not rely on `-l` (pitfalls.md item 2) or on a MaxPeriod below 500 (item 1).
{% endraw %}
