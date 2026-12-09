---
title: "trf — digest"
type: reference
topic: Program digests
generated: true
---

> Type: reference · Claude Code skill `trf` · [source on GitHub](https://github.com/Toki-bio/knowlege/tree/main/.claude/skills/trf)

**When to use:** Internals of Tandem Repeats Finder (TRF, Benson 1999; Benson-Genomics-Lab/TRF 4.10) - k-tuple distance candidates, wraparound / narrow-band DP, distance-seen blocking, best-period list, redundancy removal - and WHY it stalls on some long tandem arrays (re-alignment at every position, issue #37), with measured run times on pure telomere and real CLsat1 satellite arrays, the #37 patch, the broken -l option, and alternatives (ULTRA, TRASH, tantan, longdust, SRF, pytrf, AniAnn's, FasTAN). Use when TRF hangs or is slow, when choosing TRF parameters, chunking or pre-masking for TRF, when reading or patching TRF source, or when choosing a tool to replace TRF for satellite / tandem-array discovery (satpipe, CLsat).

---

{% raw %}
# Tandem Repeats Finder (TRF) internals

> Type: reference (facts verified against the pinned commit and by tests on therioserver) with marked `notes`.

## Pinned source

| Field | Value |
|---|---|
| Repo | https://github.com/Benson-Genomics-Lab/TRF |
| Version / tag | 4.10.0 in source (`tr30dat.h:86-90`); `git describe` v4.10.0-rc.2-13-g355c1f9 |
| Commit | `355c1f92b24f6b2e71650eda3549d46f0316e571` (2020-06-29, last commit on master when digested) |
| Digested on | 2026-12-10 |
| Language / build | C, single translation unit (`gcc -O2 -o trf src/trf.c -lm`), autotools wrapper |
| License | GNU AGPL v3 (`COPYING`) |
| Binary used by satpipe on therioserver | `/home/toki/miniforge3/envs/sinederella/bin/trf`, "Version 4.10.0-rc.2" |

## What it does in three sentences

TRF walks the sequence once and, for every position, finds earlier occurrences of the same 4-, 5- and
7-mer; each gives a candidate period d, and statistical criteria on the k-tuple matches at d decide when
d is worth testing (`newtupbo`, tr30dat.c:3956). A candidate is tested by a wraparound alignment of the
sequence against its own last d bases, run backward and forward from that position over the whole
array (`narrowbandwrap` 173, `newwrap` 604), then refined against a consensus and turned into one
record (period, copies, % match, score, consensus). Overlapping records whose period is a multiple of
a better one are removed at the end (`TRFClean`, trfclean.h:99).

## Where to look (read on demand)

| Question | File |
|---|---|
| Files, structs, how parameters reach the code (MaxPeriod < 500 is raised to 500) | `references/architecture.md` |
| Step-by-step trace of one sequence, cost of one candidate | `references/control-flow.md` |
| **Why TRF stalls**: mechanism, prediction, measured tables, the #37 patch, what to do in satpipe | `references/why-trf-stalls.md` |
| Other tools: replace TRF or pre-mask short-period arrays | `references/alternatives.md` |
| Gotchas: `-l` broken, lowercase not masked, memory per Mb, `-ngs` fields | `references/pitfalls.md` |
| Build, patch, profile with gprof, test sequences | `references/build-run-test.md` |

## Ten facts worth knowing before touching TRF

1. After aligning period d at position i, TRF blocks d until the **row of the best alignment score**
   (tr30dat.c:4161, 1078), not until where the alignment stopped. When that best row lies before i, the
   block does nothing and the full-array alignment is launched again at every later position:
   run time becomes (positions past the peak) x (array length). This is TRF issue #37.
2. A pure array (even a 56 kb (TTAGGG)n telomere) does **not** stall: its score rises to the end, so the
   block covers the array. Measured linear, ~0.15 s/kb synthetic, ~0.8 s/kb for the real Darevskia telomere.
3. The CLsat "unscannable telomere" (REPRODUCTION_RUN_2026-07-24.md:59-62) was the wrong suspect: the
   pieces that never finished lie in the CLsat1 (146 bp) array just upstream; the telomere alone runs in 44 s.
4. The #37 patch (one new function `distanceseen_end`) cut those CLsat1 windows from 585-1,114 s to
   5-23 s; 20 of 22 outputs byte-identical, two lost whole-window 292/438 bp multiple-period rows:
   validate on the catalogue before use.
5. In pure arrays the cost is dominated by `GetTopPeriods` (tr30dat.c:2408), O(L x 6000/spacing) per call.
6. `MaxPeriod` < 500 searches to 500 anyway (trfrun.h:705-708); it only filters output.
7. `-l` reads `av[8]` (the MaxPeriod argument) instead of its own value (trf.c:207); `-l 1` did not change
   `maxwraplength` in a test. Advice to "use -l" (issue #25) cannot work as intended.
8. Lowercase is upper-cased on load (trfrun.h:1230-1233): only `N` (any non-ACGT) masks.
9. Chunking works because the re-launch cost is quadratic in the array length inside a chunk;
   it also cuts arrays, so overlaps and merging are needed.
10. Bands: d <= 20 full wraparound DP; d > 20 band radius `2.3*sqrt(PI/100*d)` (tr30dat.c:61), max 150 columns.

## Open questions / unverified

- Why the best-score row of the CLsat1 alignments falls behind the launch position (array heterogeneity
  is the likely reason; not traced row by row).
- Whether the #37 patch changes satpipe's catalogue (only small windows compared).
- The 843 kb (TAA)n-rich tail of the May 2026 work was not re-tested.
- The bioconda 4.10.0-rc.2 binary was not diffed against this commit (its timings match the source build
  pattern on the shared tests).

## Change log

- 2026-12-10: initial digest at `355c1f9`, with stall study on therioserver (`/home/toki/tmp/trf_study/`).
{% endraw %}

## Reference pages

- [alternatives](alternatives/) — Alternatives to TRF, and pre-masking long short-period arrays
- [architecture](architecture/) — TRF architecture
- [build-run-test](build-run-test/) — Build, run, test, profile
- [control-flow](control-flow/) — TRF control flow: one sequence
- [pitfalls](pitfalls/) — TRF pitfalls
- [why-trf-stalls](why-trf-stalls/) — Why TRF stalls on some long tandem arrays
