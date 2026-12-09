---
title: "trf: TRF architecture"
type: reference
generated: true
---

> Part of the [trf](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/trf/references/architecture.md)

{% raw %}
# TRF architecture

> Type: reference. Every `file:line` is valid at commit `355c1f92b24f6b2e71650eda3549d46f0316e571`
> (https://github.com/Benson-Genomics-Lab/TRF, 2020-06-29, `git describe` = `v4.10.0-rc.2-13-g355c1f9`;
> `versionstring` "4.10.0", `src/tr30dat.h:86-90`). The conda/bioconda binary used in satpipe reports
> "Version 4.10.0-rc.2"; its source was not compared line by line with this commit.

## Files (all in `src/`, one translation unit)

`trf.c` includes `trfrun.h`, which includes `tr30dat.h`, `tr30dat.c` and `trfclean.h`
(so `gcc -O2 -o trf trf.c -lm` builds it; `Makefile.am` only adds `-fno-align-functions -fno-align-loops`).

| File | Lines | Holds |
|---|---|---|
| `trf.c` | 378 | `main` (85): option parsing with `getopt_long`, positional parameters, defaults (`maxwraplength` 2,000,000 at 107) |
| `trfrun.h` | 1251 | `TRFControlRoutine` (126: per-sequence loop, `.dat` writing 217-290), `TRF()` (621: allocations, parameter set-up, calls `newtupbo`, then `TRFClean`), FASTA loader `LoadSequenceFromFileEugene` (1175, upper-cases) |
| `tr30dat.h` | 517 | globals, constants (`MAXDISTANCECONSTANT` 2000, `MAXBANDWIDTH` 150, `SMALLDISTANCE` 20, `TAGSEP` 50), structs (225-500) |
| `tr30dat.c` | 4272 | the algorithm: `narrowbandwrap` (173), `newwrap` (604), best-period list (890-1031), distance-seen array (1036-1080), tracebacks (1239, 1530), `get_consensus` (2039), distance lists (2184-2399), `GetTopPeriods` (2408), `multiples_criteria_4` (2508), `new_meet_criteria_3` (2579), `get_statistics` (2884), waiting-time tables (3294), main scan `newtupbo` (3956) |
| `trfclean.h` | 939 | `TRFClean` (99): `RemoveBySize` (236), bubble `SortByIndex` (274), `RemoveRedundancy` (328) with `IsRedundant` (419), `SortByCount` (432), HTML output |

## Data structures (tr30dat.h)

| Struct | Line | Role |
|---|---|---|
| `historyentry` | 441 | circular per-tuple-size history: location, previous occurrence of the same k-tuple, code. Size `2*(Tuplemaxdistance+1)+2` (tr30dat.c:3987) |
| `distancelist` / `distanceentry` | 265 / 260 | for every distance d up to MAXDISTANCE, a sliding window of k-tuple matches at that distance (`nummatches`), linked list of non-empty distances with tags every 50 |
| `distanceseenarrayelement` | 281 | per distance d: `index`, `end` (last bp of the last alignment done at d), `score`. Blocks re-alignment at d while scan position <= `end` |
| `bestperiodlistelement` | 249 | per accepted alignment: region `indexlow..indexhigh` and its 5 best periods (`best1..best5`) from `GetTopPeriods` |
| `pairalign AlignPair` | 225 | the current traceback alignment (text and index arrays sized `2*maxwraplength`, trfrun.h:679-691) |
| `S` (int**) | trfrun.h:647-675 | DP matrix `(maxwraplength+1) x (MAXBANDWIDTH+1)` ints, `calloc` once per sequence: ~1.2 GB address space at the default 2 Mb |

## Parameters as they reach the code (trfrun.h:697-711)

`trf seq Match Mismatch Delta PM PI Minscore MaxPeriod [options]`.
`Alpha=match, Beta=-mismatch, Delta=-indel`. `MAXDISTANCE` (largest period searched) = MaxPeriod, but
**raised to 500 if smaller** (705-708), then capped at 0.6 x sequence length and floored at 200 (710-711).
MaxPeriod itself is used again only in `TRFClean -> RemoveBySize` (trfclean.h:111), which drops records
whose period > MaxPeriod. So `MaxPeriod 100` searches exactly the same distances as `500`.
`PM` must be 80 or 75 (waiting-time tables, tr30dat.c:3857-3906); PM 80 uses k-tuples 4, 5, 7 for
distances 1-29, 30-159, 160-MAXDISTANCE (3861-3870). `PI` sets `Pindel` (3838) and the band radius
`d_range(d) = floor(2.3*sqrt(Pindel*d))` (61).
{% endraw %}
