---
title: "trf: TRF control flow: one sequence"
type: reference
generated: true
---

> Part of the [trf](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/trf/references/control-flow.md)

{% raw %}
# TRF control flow: one sequence

> Type: reference. Lines valid at commit `355c1f9` (see architecture.md).

## Trace

1. `main` (trf.c:85) parses options and the 7 positional numbers; `TRFControlRoutine` (trfrun.h:126)
   loads each FASTA record and calls `TRF(pseq)` (trfrun.h:621).
2. `TRF` sets `maxwraplength = min(-l value, sequence length)` (644), allocates `S`, `AlignPair`,
   sets `MAXDISTANCE` (704-711), builds the distance lists and waiting-time tables (767-781),
   then calls `newtupbo()` (860), the whole algorithm, then `TRFClean` (925).
3. `newtupbo` (tr30dat.c:3956) scans every position `i` of the sequence (4008).
   - Rolling k-tuple codes for k = 4, 5, 7 (4039-4057); a non-ACGT base restarts the code (4019-4038).
   - For each tuple size g whose window is complete (4062): push `i` into the history list for that code
     (4067-4086), then walk the chain of **every earlier occurrence of the same k-tuple** within
     `Tuplemaxdistance[g]` (4089-4103). Each earlier occurrence gives a distance `d = i - location`.
   - For each d in this tuple size's range (4108): add the match to the distance window (4111,
     `add_tuple_match_to_Distance_entry` 2231). In a pure period-p array, every multiple of p up to
     MAXDISTANCE gets a match at every position, so this inner loop runs ~MAXDISTANCE/p times per bp.
4. **Blocking test** (4118): `search_for_distance_match_in_distanceseenarray(d,i)` (1069) returns TRUE,
   and d is skipped, when `Distanceseenarray[d].end >= i` (1078). `end` is whatever the last alignment at
   d recorded (4161, 4216).
5. **Candidate test** (4132-4134): `new_meet_criteria_3(d,i,k)` (2579): enough k-tuple matches in the
   window at d or its +/- `d_range` neighbours, and the first match early enough (waiting time). Plus,
   for d > 250, `search_for_range_in_bestperiodlist(i,d)` (969): FALSE (skip) only if an earlier
   accepted alignment's region brackets `[i-2d, i]` and d is not among that region's 5 best periods
   (998-1007); TRUE when nothing brackets (1027).
6. **Alignment** (4139-4155): d <= 20: `newwrap` (604), a full wraparound DP over all d columns, three
   passes (backward from i, forward, redo forward). d > 20: `narrowbandwrap` (173), a banded wraparound DP:
   backward from i until the band scores all fall to 0 (260), then forward from the backward minimum
   (446) until they fall to 0 again, the sequence ends, or `maxwraplength` rows are used.
   The forward pass records `maxrealrow`, **the row of the best score** (test macro 156-166), copied to
   the global `Maxrealrow` (560-567). Cost of one call: O(aligned length x band width).
7. Traceback (`get_narrowband_pair_alignment_with_copynumber` 1239 or `get_pair_alignment_with_copynumber`
   1530) from `Maxrealrow` back to the start: copy number.
8. `add_to_distanceseenarray(i, d, Maxrealrow, Maxscore)` (4161): **the block for d is set to the row of
   the best score, not to where the scan stopped** (`Wrapend`, 556).
9. Copy-number gate (4169-4171: >= 1.9 copies for d <= 50, ramp to 1.8 at d >= 100). Then
   `multiples_criteria_4(d)` (2508): `GetTopPeriods` (2408) over the whole aligned region, which for each
   bp walks back over earlier occurrences of its dinucleotide up to 6,000 bp (2452; the comment at
   2445-2449 says the unbounded version "was quadratic in the length ... and caused the program to hang
   with long centromeric repeats"). The region and its 5 top periods go to the best-period list (4185).
   d must be among the top 3 (2570) to continue.
10. Consensus (`get_consensus` 2039), second alignment against the consensus (4198-4212), block again
    with `Maxrealrow` (4216), copy-number gate again, then `Classlength >= Minsize` and
    `score >= Minscore` (4235) -> `get_statistics` (2884) builds one record and appends it to
    `GlobalIndexList` (3273-3283).
11. `TRFClean` (trfclean.h:99): drop period > MaxPeriod (111), bubble-sort by start (113), drop redundant
    records (116; `IsRedundant` 419: a record is redundant to an overlapping one (>= 90 % of its length)
    whose period divides its period and whose score is >= 1/1.1 of it, or same period and score >=),
    sort by detection order (119). `-ngs` writes `@name` then one line per record (trfrun.h:245-290).

## What one candidate costs

One accepted candidate at d costs: two banded alignments over the whole array (2 x L x (2w+1) cells,
w = d_range(d) backward, up to 2 x d_range forward, max 150 columns), two tracebacks O(L),
`GetTopPeriods` O(L x 6000/spacing of each dinucleotide), consensus and statistics O(L).
Measured with gprof (why-trf-stalls.md): on the 45 kb *D. immigrans* control the stock build made
625 more `narrowbandwrap` and 625 more `GetTopPeriods` calls than the patched build (25,586 vs 24,961;
7,984 vs 7,359), and those 625 calls cost ~50 s more `GetTopPeriods` time (57.55 vs 6.86 s): ~0.08 s each,
because each covers the whole ~40 kb array, while the thousands of ordinary launches cover short local
repeats. On a 56 kb pure telomere one `GetTopPeriods` call took 0.15 s. Run time is therefore set by **how many times
an alignment is launched**, which steps 4, 5 and 8 decide.
{% endraw %}
