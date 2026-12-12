# xrep2 / xrep2c: a fast exact-repeat masker and tandem-array finder (for Qwen and ChatGPT, 2026-12-12)

We would like an independent check of this tool. Please mark each claim [SOURCE], with a link you opened or a line of the code, or [INFER] for your own reasoning.
If you cannot open a file, say so rather than guess. Short answers are welcome, and so is criticism of the design or the tests.

## 1. Files (public repository Toki-bio/knowlege)

- Current default: `xrep2.c` https://github.com/Toki-bio/knowlege/blob/main/methods/exact-repeat-masking/xrep2.c
- Candidate under review: `xrep2c.c` https://github.com/Toki-bio/knowlege/blob/main/methods/exact-repeat-masking/xrep2c.c
- Rejected variant, kept for reference: `xrep2b.c` https://github.com/Toki-bio/knowlege/blob/main/methods/exact-repeat-masking/xrep2b.c
- Page with all measurements: https://github.com/Toki-bio/knowlege/blob/main/methods/exact-repeat-masking/index.md
- Test scripts: https://github.com/Toki-bio/knowlege/tree/main/methods/exact-repeat-masking/xrep2_tests (`xrep2c_test.sh`, `eval2.sh`, `gen2.py`, `trf_eval.awk`)

Build: `gcc -O2 -pthread -o xrep2c xrep2c.c -lpthread -lm`. Run: `xrep2c -p 32 genome.fa > mask.bed`. Add `--tandem-only` for tandem rows only.
Output: one row per interval, `name start end kind count period ident frac`, 0-based and half-open. `kind` is `tandem` or `disp`.

## 2. What the tool does (summary of the source header; please check it against the code)

1. **Interspersed mask.** Counts every canonical 32-mer exactly; the hash table is split into parts so that it fits in `-M` GB. It marks each position whose 32-mer occurs at least `-t` times (default 2), then merges neighbouring marks into `disp` intervals. The output is identical to the older single-thread xrep v1.
2. **Tandem arrays.** Separately from step 1:
   - **Seeds:** forward-strand 12-mer hits that recur within `-d` bp (default 2000).
   - **Chains:** hits with the same distance are chained.
   - **Period:** chosen by scoring each candidate distance over its multiples (`pick_period`).
   - **Self-check (`unit_match`):** the candidate array is cut into 32-bp windows. A window passes if it is at least 50 % identical to the sequence one period back or forward. It may take its best shift within p ± min(tolf(p)+3, 10), where tolf(p) = p/50. The array ends are trimmed, and the array is kept only if at least `-F` (0.6) of the windows pass.
   - **Output values:** `ident` is the mean window identity, `frac` the share of passing windows, and `count` the number of units.
3. Chunks of 1 Mb are processed by threads. The output is byte-identical for any thread count.

## 3. The problem xrep2c addresses

On a real 55-kb satellite array in an unpublished reptile genome (coded set R), xrep2 called nothing with default settings. Patched TRF (`2 7 7 80 10 50 2000`) called it with period 853 (and 1,707), 32.5 copies, 96 % match.
- **Diagnosis.** With `-F 0.3` xrep2 does call it, but as period 842, ident 0.64. The self-check searched shifts 832–852, while the copies lie 845–861 apart because unit lengths drift by a few bp.
- **Measured on the array itself:**

  | 32-bp window shift | windows passing | mean identity |
  |---|---|---|
  | fixed 842 | 1 % | — |
  | fixed 853 | 35 % | 0.51 |
  | best shift per window within 845–861 | 100 % | 0.96 |

- **Settings that did not help:** `-d 4000`, `-s 10`, `-s 14`, `-u 1.5`, `--pmin 500`.

## 4. The two fixes tried

- **xrep2b (rejected):** removes the 10-bp cap, so the self-check searches p ± (tolf(p)+3), and reports the median best shift as the period. It recovered the array, but on the hedgehog genome it added 3.44 Mb of rows, all with period ≥ 400 and identity 0.57–0.64. Only 8 % of the new bases on 3 chromosomes fell inside TRF rows, and the SINE-bridging count (below) rose from 97 to 108.
  - Our reading [INFER]: with up to ±43 shifts per window, random 32-bp windows reach 50 % identity by chance.
- **xrep2c (candidate):** only for p ≥ 400, it re-estimates the period first (`refine_period`).
  - **Pass 1:** each window's best shift is searched within p ± (tolf(p)+3), forward only. The new period is the median best shift of windows at least 50 % identical; at least 3 such windows are needed, otherwise p is unchanged.
  - **Pass 2:** the unchanged narrow `unit_match` around the new period.
  - Below 400 the output equals xrep2 by construction.

## 5. Tests and results (xrep2 → xrep2c)

Controls: `xrep2.c`, rebuilt on the test machine, gives output identical to the installed binary, and xrep2c gives identical output on 1 and 8 threads.

| test | xrep2 | xrep2c |
|---|---|---|
| planted 100-Mb toy (`gen2.py 1e8 1`): tandem precision | 1.000 | 1.000 |
| toy: called period of the 1000-bp arrays at 5 / 10 / 20 % divergence | 1009 / 1013 / 1019 | 1002 / 1007 / 1011 |
| hedgehog mEriEur2.1 primary (public, 2.72 Gb): tandem bp | 77.91 Mb | 78.10 Mb |
| hedgehog, 3 chromosomes vs patched TRF: recall / share inside TRF | 0.640 / 0.848 | 0.640 / 0.847 |
| SINE copies ≥ 50 % inside xrep2 arrays of ≥ 5 units, period ≥ 20, hedgehog SINE run (known false-positive mode: xrep2 bridges array pieces across an inserted SINE) | 97 | 97 |
| set R array contig: share covered by tandem rows | 6.1 % | 62.1 % (97 % of it inside TRF rows, period 853, ident 0.88) |
| wall time, hedgehog, 32 threads | 17.0 s | 19.0 s |

### New-only calls of xrep2c on the hedgehog (346 kb)

- **What they are:** 108 entirely new rows (290 kb; all period ≥ 400, mean 2.7 units), plus 56 kb in 262 old rows whose span shifted with the same period.
- **TRF check:** we ran TRF on each row ± 2 kb and counted a row as confirmed if TRF rows of at least 2 copies cover at least 50 % of it.
  - Confirmed: 30 of 108 new rows (28 %).
  - Control, the same test on 82 old xrep2 rows of period ≥ 400: 57 confirmed (70 %).

| row ident | new rows confirmed / all | old p ≥ 400 control confirmed / all |
|---|---|---|
| < 0.70 | 4 / 57 | 4 / 19 |
| 0.70–0.74 | 2 / 12 | 15 / 19 |
| 0.75–0.79 | 2 / 8 | 7 / 9 |
| 0.80–0.84 | 7 / 12 | 18 / 21 |
| ≥ 0.85 | 15 / 19 | 13 / 14 |

**Candidate rule (not implemented):** keep a call that exists only because the period was re-estimated only if ident ≥ 0.80. On these numbers it keeps 31 new rows (22 confirmed) and drops 77 (8 confirmed). The threshold was read off this same table.

## 6. Known limits (from the page)

- **Exact seeds only:** the interspersed mask finds 10 %-diverged copies poorly (41 % recall at k = 32).
- **Short or impure arrays:** arrays under about 100 bp, and long arrays below about 80 % identity, are mostly missed. Patched TRF is therefore run after xrep2 (design: xrep2 settles long clean arrays, TRF scans the rest).
- **Long periods:** periods above `-d` are not seen.
- **Nested periods:** higher-order repeats are reported once, as the shortest unit.
- **Low-`frac` rows:** they can bridge across inserted sequence; a low `frac` marks this.
- **Old rows at long periods:** even old xrep2 rows of period ≥ 400 are only 70 % TRF-confirmed (control above).

## 7. Questions

1. Is xrep2c's two-pass design (wide search only to re-estimate the period, narrow check to decide) sound? Is there a cleaner way to get the right period for long, drifting units? For example: the mode instead of the median, allowing indels inside a window, or aligning whole units.
2. Is the ident ≥ 0.80 rule for re-estimated calls reasonable, given that it was read off the data it is tested on? What independent test would you use?
3. In the code: do you see bugs, edge cases or undefined behaviour? Places to check include `refine_period` near record ends (forward-only search), `pick_period`, chunk stitching, the median with an even count, and 32-bit casts.
4. Are TRF coverage ≥ 50 % and the SINE-bridging count good acceptance tests? What would you add?
5. Old xrep2 rows of period ≥ 400 are only 70 % TRF-confirmed. Should all long-period calls carry a stricter rule, and how would you test that without TRF as the only truth?
