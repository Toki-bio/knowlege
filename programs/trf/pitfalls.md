---
title: "trf: TRF pitfalls"
type: reference
generated: true
---

> Part of the [trf](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/trf/references/pitfalls.md)

{% raw %}
# TRF pitfalls

> Type: reference (each item checked in code at `355c1f9` or by a test on therioserver, 2026-12-10;
> test files under `therioserver:/home/toki/tmp/trf_study/`).

1. **Max period below 500 does not narrow the search.** `MAXDISTANCE` is raised to 500 (trfrun.h:705-708);
   the user's MaxPeriod only filters output (trfclean.h:111). Measured: pure (TTAGGG)n arrays, P100 and
   P500 run times equal to 0.01 s at every length 2-128 kb (`results_conda.tsv`).
2. **`-l` is not parsed as documented.** trf.c:199-212 checks `optarg` >= 1 but then parses `av[8]`
   (the MaxPeriod positional argument) and multiplies it by 1e6. A debug build printing `maxwraplength`
   on a 1.5 Mb random sequence gave 1,500,000 with no `-l`, with `-l 1` before `-h`, with `-h -l 1`, and
   with MaxPeriod 500 (`lopt_test.txt`): `-l 1` never set 1,000,000. With `maxwraplength = min(av[8]*1e6,
   seqlen)` (trfrun.h:644) the effective value is the sequence length for any realistic input, so
   `-l` cannot be used to cap memory or alignment length. Upper bound not tested on > 2 Mb sequences.
   (`notes`: GNU getopt permutes argv, so `av[8]` is whatever sits there when `-l` is processed.)
3. **Memory is set by the sequence length**: `S` is `(maxwraplength+1) x 151` ints (trfrun.h:658),
   ~604 MB of address space per Mb of sequence (lazily touched by `calloc`), plus `AlignPair`
   `2 x maxwraplength` chars and ints. Chunking keeps this small.
4. **Lowercase is not a mask.** The loader upper-cases a-z (trfrun.h:1230-1233). Soft-masked repeats
   are scanned. Only non-ACGT characters break the scan (tr30dat.c:4019-4038), so a pre-mask must
   write `N`.
5. **The scan block is the best-score row, not the scan end** (tr30dat.c:4161, 4216 vs `Wrapend` 556).
   This is the stall mechanism of why-trf-stalls.md. The issue #37 patch changes it, and in two real
   CLsat1 windows dropped whole-window 2x/3x multiple-period rows (why-trf-stalls.md).
6. **Stalls are slow, not infinite.** The worst CLsat1 window (53.8 kb) finished in 1,114 s; none of
   the 2026-12-10 runs reached the 1,200 s `timeout`, so killing by `timeout` was not exercised here.
   An earlier CLsat note "TRF ignores SIGTERM" was corrected in REVISION_HEADER.md:1513 (per the
   prior-records search; not re-read here).
7. **Multiple-period records.** In a clean array TRF aligns every multiple of the period and keeps
   only the best after `RemoveRedundancy` (trfclean.h:328-406), but a multiple survives when its score
   beats 1.1 x the base record (`IsRedundant`, 419-429): e.g. `438` (3 x 146) rows over CLsat1 windows.
8. **`-ngs` output** (trfrun.h:245-290): `@seqname` lines, then per record `start end period copies
   consensus_size %match %indel score A C G T entropy consensus array_seq left_flank right_flank`
   (flanks `.` when empty). Step-3 style parsers that expect the 15-field `.dat` must not read the
   flank fields as data.
9. **Line endings**: a Windows git checkout has CRLF; `patch` refuses the #37 patch on CRLF sources
   ("different line endings"). Strip CRs before patching.
{% endraw %}
