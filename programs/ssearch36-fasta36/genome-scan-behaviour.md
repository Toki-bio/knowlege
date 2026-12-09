---
title: "ssearch36-fasta36: ssearch36 on a genome chunk: the full picture (DNA query vs DNA library)"
type: reference
generated: true
---

> Part of the [ssearch36-fasta36](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/ssearch36-fasta36/references/genome-scan-behaviour.md)

{% raw %}
# ssearch36 on a genome chunk: the full picture (DNA query vs DNA library)

Verified 2026-11-19 in two ways:
- **[src]** read in the C source at tag `v36.3.8h_04-May-2020` (`98d3270`, the build on KIT:
  `version: 36.3.8h May, 2020`) and at HEAD `da94699` (36.3.8j2). Line numbers are `8h / HEAD`. Read by an
  independent agent, then the key claims tested.
- **[KIT]** measured with KIT's ssearch36 36.3.8h on synthetic sequences: random DNA with exact or mutated
  copies of a 50 bp fragment planted at known places.

ssearch36 compiles `compacc2e.c`, not `compacc2.c`. Line numbers in the older files of this skill that cite
`compacc2.c` point at a file that is not built (see the corrections at the end).

The use case: `ssearch36 -T N -m 8C fragments.fa chunk.fa`, with about 50 bp query fragments and a chunk of
up to 100 Mb, and no `-E`, `-z` or `-N`. This is how `sine_scan.sh` (SINE-de-novo-genome-scan) calls it.

## 1. Each query is a separate search

ssearch36 runs every step below once per query sequence. Statistics are re-fitted for every query in every
chunk, so the same alignment gets a different E, bit score and secondary threshold in a different chunk.

## 2. Long entries are cut into overlapping pieces

| fact | evidence |
|---|---|
| maximum entry `MAXLIB` = 150,000; `-N` can only lower it | `defs.h:93`; `initfa.c:569 / 603`; reset_maxn [src] |
| the reader stops 10 short: pieces are **149,990** residues | `nmgetlib.c:574 / 587` `seqm = &seq[maxs-9]` [src] |
| neighbouring pieces overlap by exactly **150**, so a new piece starts every **149,840** | `comp_lib9.c:890 / 894`, save `2640 / 2645`, prepend `2502 / 2507` [src] |
| a 100 Mb entry gives about 668 pieces; 200 Mb about 1,335 | arithmetic; `cen=33` at 100 Mb [KIT] |
| coordinates are whole-entry coordinates (the offset is added back) | `comp_lib9.c:2650 / 2655`; `mshowbest.c:585 / 632` [src] |
| the `-m 8` subject id is the plain name; the `:k` piece suffix and `_r` exist only in the link name | `mshowbest.c:541 / 586` [src] |
| no de-duplication: a hit inside the 150 bp overlap is printed twice, with identical coordinates | `mshowbest.c:337-339 / 371` [src]; copy at 149,901 of a 300 kb entry printed twice [KIT] |
| a short entry (a scaffold under 149,990) is one piece of its own length | reader [src] |

**Ends and borders:**
- A query no longer than 150 bp (the bank fragments) is never cut by a piece border, because the overlap is
  longer than the fragment.
- A longer query (a full 300 bp SINE consensus) can be cut in both pieces if its copy straddles a border, and
  each half then aligns separately.
- Copies at the very first and the very last base of an entry, and back-to-back copies, are all found
  [KIT: copies at 1, 50001, 50051 and 99951 of a 100 kb entry, all reported].
- Separate from ssearch36: `sine_scan.sh` cuts the genome into `CHUNK_BP` chunks **without overlap**, so a
  copy across a chunk border is cut there.

## 3. The scan keeps one score per piece per strand

- `do_work()` returns one number: the best local score in the piece (`dropgsw2.c:696-830`) [src].
- Each piece is scanned twice. The minus strand is done by reverse-complementing the query
  (`comp_lib9.c:1127 / 1132`). `-3` = plus only (`qframe=1`), `-i` = minus only [src].
- No list of local maxima exists at this stage. A second, weaker copy in the same piece is invisible to the
  scan.

## 4. Statistics: what the default `-z 1` really does on a genome

The sample is one score per piece, the best over both strands (`compacc2e.c:2560-2619 / 2598-2657`) [src].

`-z 1` asks for a regression of score on ln(piece length), but on a genome chunk it never ends as one:
1. The regression bins pieces by `(int)(10*ln(n1)+0.5)` and needs at least 5 bins holding more than one
   score each (`scaleswn.c:1800`, `1998`). Pieces of 149,990 all fall in one bin, so the fit fails.
2. A failed fit falls back to maximum-likelihood (MLE) λ and K (`scaleswn.c:464-466`).
3. Which MLE depends on how many results the scan kept (`nbest`, one per piece **per strand**):

| chunk (long sequence) | pieces | `nbest` | statistics printed | how |
|---|---|---|---|---|
| < about 37.5 Mb | < 250 | < 500 | `(shuffled [500]) MLE statistics` | every distinct piece shuffled about 501/pieces times as a whole, both strands; MLE on the shuffled scores, no censoring (`comp_lib9.c:1077-1078 / 1082-1083`; `shuff_max` 500, `-k` changes it) |
| > about 37.5 Mb | > 250 | > 500 | `MLE_cen statistics ... (cen=N)` | MLE on the real scores; the 2.5 % lowest and 2.5 % highest are censored, cen = 5 % of pieces (`scaleswn.c:872-879`, `1028 / 1039`) |

[KIT] statistics line for one 50 bp query against random sequence with one planted copy:

| chunk | statistics | λ | K | E of the same perfect copy | bits |
|---|---|---|---|---|---|
| 2.5 Mb | shuffled MLE | 0.2161 | 1.327 | 1.2e-16 | 79.8 |
| 20 Mb | shuffled MLE | 0.2199 | 1.64 | 4.1e-14 | 74.4 |
| 30 Mb | shuffled MLE | 0.2178 | 1.51 | | |
| 36 Mb | shuffled MLE | 0.1959 | 0.3498 | | |
| 39 Mb | MLE_cen, cen=13 | 0.2248 | 2.632 | | |
| 45 Mb | MLE_cen, cen=15 | 0.2232 | 2.339 | | |
| 100 Mb | MLE_cen, cen=33 | 0.2273 | 3.415 | 3.5e-15 | 80.2 |

So **the bit score depends on the chunk too**, not just E: the identical alignment scored 74.4 to 80.2 bits.

Other outcomes are possible when the chunk content differs [src]:
- A chunk with many scaffolds spread over at least 5 length bins gets a real regression.
- A best-score range below 10 gives mean/variance with no length term (`scaleswn.c:456-459`).
- Fewer than about 84 points gives Altschul-Gish parameters (`445-447`); fewer than 10 forces `-z 3` (`287`).

**E under MLE does not depend on the piece length.**
- `find_ze`: `z = Lambda*score - log(K*n1*n0)` (`scaleswn.c:2544 / 2558`), so p ≈ K·n0·n1·e^(−λS). The DNA
  factor k = total library length / n1 (`2679-2680`) cancels the n1, giving E ≈ K·n0·L_total·e^(−λS).
- E therefore grows with the **total chunk length**, not with the number of pieces or the length of the entry
  that holds the copy.
- [KIT] in one 60 Mb library, a copy in the 60 Mb entry and a copy on a 5 kb scaffold both got E = 2.9e-15 and
  79.8 bits.
- Under a real regression (step 3 above, other outcomes) n1 would matter, but genome chunks do not reach it.

**Contamination.** MLE_cen censors only the top 2.5 % of piece scores. A query with real copies in more pieces
than that, which is any SINE fragment in a SINE-rich genome, inflates the fitted null, and every E gets larger.
[KIT] A raw-178 copy in a 100 Mb random chunk got E = 0.019 when it was the only planted copy per 150 kb, and
E ≤ 1.1 with 600 planted copies (6 per piece).

## 5. The two hidden gates (no `-E` on the command line)

DNA defaults when `-E` is absent: **e_cut = 2.0** (10 divided by 5) and **e_cut_r = 0.001**
(`initfa.c:1535-1536 / 1585-1586`) [src]. `-F` also sets `e_cut_set` and suppresses these defaults
(`doinit.c:380 / 388`).

**Gate 1, which (piece, strand) is aligned at all.**
- Records are sorted by E; only those with E < e_cut are shown and aligned (`comp_lib9.c:1359-1362 / 1364-1367`).
- The unit is (piece, strand). If the best copy on a strand of a piece fails E < 2, nothing on that strand of
  that piece is ever aligned, however many copies it holds.
- There is **no default cap** on the number of hits for `-m 8C`. `mshow` 50 applies only with `-b`.
  `MAX_BEST` 60,000 records (about 4.5 Gb) and `MAX_STATS` 60,000 pieces (about 9 Gb) are not reached by
  chunks of 100 Mb.

**Gate 2, further copies in an aligned piece** (`nsw_malign`, `wm_align.c`, identical in 8h and HEAD):
1. Align the best copy with scalar Smith-Waterman (Gotoh).
2. Stop if its score is at or below `repeat_thresh` (`202`).
3. Otherwise look in the library part left of the alignment and the part right of it, each only if at least
   `min(33, query length)` long (`172`, `204`, `235`). Keep the best sub-alignment there if it scores above
   `repeat_thresh`, and recurse inside it.
4. Library ranges never overlap; the query is used whole each time. There is no count cap (`-K` is
   lalign36 only). Each strand's record is handled separately.

`repeat_thresh` = `min(E1_to_s(e_cut_r, n0, n1, zdb_size), score)` (`comp_lib9.c:1537 / 1542`):
- `E1_to_s` turns e_cut_r into a raw score with `p = e_val / db_size`, where db_size is the **number of
  pieces** (`scaleswn.c:2783 / 2801`; `zdb_size = ldb.entries`, `comp_lib9.c:1098 / 1103`).
- For full pieces this is about "E = 0.001" on the same scale as the reported E.
- If the piece's own best hit has E > e_cut_r, the threshold is set to score×10, so no further copy can pass
  (`1532-1533 / 1537-1538`).
- Under MLE a shorter entry needs a *lower* raw score for its secondary copies (n1 is in `log(K*n0*n1)`,
  `scaleswn.c:2804-2805`). Their printed E (which does not depend on n1) can then exceed 0.001.

[KIT] 600 copies at raw score 178, six per 150 kb piece, in a 100 Mb chunk, counted from `-m 8CB` lines at
84 % identity:

| `-E` | copies reported |
|---|---|
| none (default) | 100 / 600 (one per piece) |
| `"10 10"` (e_cut_r = 1) | 100 / 600 |
| `"10 1"` (e_cut_r = 10) | 600 / 600 |
| `"100 1"` | 600 / 600 |

**`-E` settings** (`initfa.c`) [src]:

| option | e_cut | e_cut_r |
|---|---|---|
| none, DNA | 2.0 | 0.001 |
| `-E e1`, 36.3.8h (KIT) | e1 | **e1/10** (`1092`) |
| `-E e1`, HEAD | e1 | 1.0 if e1 ≥ 1, else e1 (`1126`) |
| `-E "e1 e2"`, e2 ≥ 1 | e1 | e1/e2 (`1104 / 1138`) |
| `-E "e1 e2"`, 0 < e2 < 1 | e1 | e2 (`1105 / 1139`) |
| `-E "e1 0"` | e1 | none: no further copies (`1082-1084 / 1116-1118`) |

## 6. What `-m 8C` prints

- One line per alignment in each record's chain (`mshowbest.c:469-680 / 739`) [src].
- The first line of a record carries the scan score's E and bits; further lines carry their own alignment
  score, converted with the same fitted λ and K.
- `# N hits found` counts (piece, strand) records, not lines.
- [KIT] With the default gate, chance hits at E 0.63 and 1.5 are printed next to the real copy; E < 2 is not
  a significance filter.

## 7. Why a result depends on how the genome is cut

On the same 20 Mb slice, 8,001 hits with 2.5 Mb chunks against 4,044 with 20 Mb chunks [KIT, earlier
measurement]. There are three causes, all above:
1. E grows with total chunk length (section 4).
2. λ and K are re-fitted per query per chunk, and the method itself switches at about 37.5 Mb: shuffled MLE
   below, censored MLE on real scores above. Shuffled fits are noisy (K 1.51 at 30 Mb vs 0.35 at 36 Mb).
3. A chunk rich in real copies inflates the null (MLE_cen censors only 2.5 %).

And one fixed loss, independent of chunk size: after the first copy on a strand of a piece, further copies
need about E < 0.001 (gate 2).

A fully open gate (`-E "1000000 1"`) removes the losses but sends every piece and every weak match to the
slow scalar alignment step: more than 4 h for 5 Mb with 1,801 fragments [KIT]. It was tried in
SINE-de-novo-genome-scan 50cf53f and reverted (8501604) on the owner's decision.

The owner's own `sear` / sear2k avoids most of this by design: it searches 2.5 kb windows (500 bp overlap,
step 2,000) with `-z 11` (see the `sear2k` skill). Each window is one short piece, so one copy per window is
the unit, and the statistics come from shuffled library sequence.

## Open

- The agent expected the `(shuffled [N])` count to be pieces × floor(501/pieces) (493 for 17 pieces), but
  KIT printed `[500]` for both 2.5 and 20 Mb chunks. The count path was not reconciled.
{% endraw %}
