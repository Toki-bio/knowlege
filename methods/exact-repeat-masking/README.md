# xrep: find every exactly repeated stretch fast, and keep the result as a mask file

xrep is a small C program, with no dependencies, that finds repeated sequence in a genome, or in any text. It writes
the repeats to an interval file that is kept next to the data and applied later. The current version is `xrep2.c`.
The full lab notebook, with every test, number and server path, is [index.md](index.md). This page explains the
tool in plain words.

## Why it was made

Several tools that read genomes stall or overflow on highly repetitive sequence:
- Tandem Repeats Finder (TRF) stalled for hours on a single 57-kb (TTAGGG)n telomere array.
- ssearch36 hits its result limit when a satellite-rich genome holds tens of thousands of near-identical copies.
- A SINE search spends most of its time on copies that sit inside satellite arrays.

All of these problems are easier if one cheap first step says "these stretches are repeats, here is what kind, and
here is the unit length". The question behind the tool was: is there one general, very fast way to find every region
that is an exact repeat of something else, write it as an interval file, and reuse that file? It should work for DNA,
and also for logs, tables and other text.

## How it was built (2026-12-09 to 2026-12-12)

1. **Survey.** About 15 published approaches were read: k-mer counters (Jellyfish, KMC, BFCounter), minimizers,
   suffix arrays (ExactSubstr), REPuter, GenMap, DUST, WindowMasker, tantan, Red, TRF, content-defined chunking and
   line deduplication. They all turned out to be variants of one idea: count fixed-length windows, mark the frequent
   ones. Counters throw the positions away. Suffix arrays cost a lot of memory. DUST and tantan only see low
   complexity.
2. **xrep v1** (`xrep.c`, about 110 lines): one hash table, two passes. Tested on a 100-Mb toy genome with planted
   repeats at known places.
3. **xrep2** (`xrep2_orig.c`): threads, a split hash table so a 2.7-Gb genome fits in 7 GB, and a separate test for
   real tandem arrays (diverged units, any period up to 2 kb). Tested on the toy and on the whole hedgehog genome
   (*Erinaceus europaeus*, mEriEur2.1) against TRF, tantan, ULTRA, dust and WindowMasker.
4. **Two-pass tandem scan** (`xrep_trf.sh`): xrep2 first, then TRF only where xrep2 is unsure.
5. **Long-unit fix** (the current `xrep2.c`). On an unpublished reptile assembly, one array with a 1.7-kb unit was
   missed: xrep2's first period estimate was a few bases off, and its narrow self-check rejected the array. The
   period is now re-estimated for units of 400 bp and more. An array that passes only after the re-estimate is kept
   only if its units are at least 80 % identical. Checked on four genomes and on planted drift arrays (see
   "What it achieves").

## The main idea, in steps

1. **Cut the input into overlapping words** of k letters: k = 32 for DNA, 32 bytes for text. A DNA word and its
   reverse complement count as one word, and words containing N are skipped.
2. **Count every word** in one hash table (pass 1).
3. **Mark every position whose word occurs at least twice** (pass 2), and merge neighbouring marked words into
   intervals. This one rule finds dispersed copies, duplicated segments and tandem arrays in the same way.
4. **Tandem arrays get their own local test** (DNA only).
   - Short 12-letter seeds are matched to the same seed up to 2 kb downstream.
   - Hits at the same distance are chained.
   - The period is chosen by scoring each candidate together with its multiples: hits in a diverged array fall at
     p, 2p, 3p.
   - The array is then compared with itself one period away, in 32-bp windows. It is kept only if at least 60 % of
     the windows are at least half identical.
   - This rejects inverted pairs and pairs of copies that are merely spaced apart.
5. **Write the mask file**, one row per interval, rows never overlapping:
   `name start end kind count period ident frac`.
   - `kind tandem`: `count` = number of units, `period` = unit length, `ident` = mean identity of each window to
     the sequence one period away, `frac` = share of windows that match.
   - `kind disp`: `count` = genome copy number of the most frequent word in the interval.
   - The file is a sidecar: the data are never changed. To mask, apply it, e.g. `bedtools maskfasta -soft`, or
     `xrep2 -b -a mask.bed` for text. To undo, use the original file.

## Technical details

- **Build:** `gcc -O2 -pthread -o xrep2 xrep2.c -lpthread -lm`
- **Typical runs:**
  - `xrep2 -p 32 genome.fa > genome.mask.bed` (everything);
  - `xrep2 -p 32 --tandem-only genome.fa > tandem.bed` (arrays only);
  - `xrep2 -b -k 32 app.log > app.mask.bed` (any bytes).
- **Main options:**

  | option | meaning (default) |
  |---|---|
  | `-k` | word length (32) |
  | `-t` | minimum copies (2) |
  | `-d` | longest tandem period (2000) |
  | `-u` | minimum units (2) |
  | `-F` | minimum share of matching windows (0.6) |
  | `-I` | minimum identity for a long-unit array that passed only after the period re-estimate (0.80) |
  | `-p` | threads |
  | `-M` | RAM per counting round, GB (4) |
  | `--tandem-only` | write only tandem rows |
  | `--no-tandem` | write only the word mask |

- **Memory:** the word space is split into parts by hash bits, and each part is counted in its own scan, so peak RAM
  stays near `-M` (7.0 GB on a 2.7-Gb genome). xrep v1 needed 70 GB for the same genome.
- **Same output for any thread count:** work is cut into fixed 1-Mb pieces per record and stitched back in order.
  Output is byte-identical for 1, 8 and 32 threads.
- **Speed** on the hedgehog genome, 2.72 Gb, 32 threads:

  | run | wall time |
  |---|---|
  | full run | 61 s |
  | `--tandem-only` | about 16–20 s |
  | v1, one thread | 7 min 15 s |
  | WindowMasker, one thread | 39 min |
  | dustmasker | 6 min |

## What it achieves

- **Planted toy genome, 100 Mb, known truth:**
  - Exact dispersed families and segmental duplicates: recall 1.000. Two copies are enough at `-t 2`; WindowMasker
    finds almost none of the two-copy families.
  - Tandem arrays with units of 6–1000 bp and up to 20 % divergence per base: recall 0.85–1.00.
  - Tandem precision 1.000: no tandem bases called outside planted arrays.
- **Hedgehog genome:**
  - The whole mask covers 41 % of the genome, and 93 % of it lies inside NCBI's WindowMasker soft-mask.
  - Tandem rows (78 Mb) cover 97 % of the long TRF arrays (unit ≥80 bp, ≥5 copies) when all rows are counted, and
    72 % with tandem rows alone.
  - On three chromosomes against full TRF: 85 % of xrep2 tandem bases lie inside TRF arrays, and xrep2 finds 64 % of
    TRF's bases. Arrays of 5 kb and more with at least 80 % identity: 100 %.
- **Two-pass scan** (`xrep_trf.sh`) on the hedgehog genome:
  - Keeps 99.99 % of plain TRF's tandem bases and covers all 3,774 long arrays.
  - Records with nothing handed over are byte-identical to plain TRF.
  - No speed gain there: the patched TRF no longer stalls on any hedgehog array.
- **Long-unit fix:**
  - Planted drift arrays (units that change along the array):

    | unit length | before | after |
    |---|---|---|
    | 1.7 kb | 0.74 | 0.97 |
    | 853 bp with length jitter | 0.23 | 0.95 |

  - Real genomes (hedgehog, jerboa, mouse T2T, human T2T-CHM13): among the new rows the fix adds and keeps, TRF
    confirms 69 %. Among those the 80 % rule drops, TRF confirms 15 %.
  - Everything else is unchanged.
- **Text:** duplicated blocks and the constant prefix of templated log lines are found completely, even where
  line-by-line deduplication cannot see them (the lines differ after the prefix).

## How it compares

| tool | what it is best at | where xrep2 differs |
|---|---|---|
| TRF (patched) | tandem arrays of any purity, with alignment scores and a consensus unit | xrep2 is about 3 times faster on one thread and about 30 times with 32 threads (whole hedgehog genome: 16 s against 476 s), and it does not stall. It misses short (under 50 bp) and impure (under ~80 %) arrays and gives no consensus or score. |
| tantan, ULTRA | simple and tandem repeats with a probabilistic model | On the hedgehog test, xrep2 calls far fewer bases outside TRF arrays (15 % against 38–58 %) but finds fewer short arrays. ULTRA needs 53 GB at a 2-kb period limit. |
| DUST / sdust | low-complexity stretches | DUST finds no copies of complex units (0 of the planted satellite and dispersed copies); xrep2 is not a low-complexity finder. |
| WindowMasker | high-copy sequence by word statistics, reusable counts file | WindowMasker needs many copies to call a word repeated and has no tandem rows; xrep2 finds two-copy repeats and labels arrays with their period. |
| Jellyfish, KMC | exact word counts | xrep2 keeps the positions and writes intervals; counters need a second tool for that. |
| GenMap (`-K 32 -E 0`, FM index) | exact k-mer frequency per position | Same mask by construction: on hedgehog chromosome NC_080169.1 (127 Mb) xrep2 `--no-tandem` 40,020,361 bp, all inside GenMap's 40,020,777 bp; identical recall on every dispersed toy family. xrep2 2.9 s / 3.4 GB (8 threads) against GenMap 41.6 s / 0.8 GB (index + map). GenMap has no tandem rows. Not yet measured on a whole genome. Source: `agent_report_xrep_vs_tools.md` (2026-12-13). |
| RepeatModeler + RepeatMasker | classified, diverged transposable elements | xrep2 finds only exact or near-exact words: a family 10 % diverged is found at 0.41 recall. It is library-free and needs no classification. |

**Known limits:**
- No unit consensus, and `ident` is a window identity, not an alignment identity.
- No periods above `-d` (2 kb by default).
- Nested higher-order periods are reported once, as the shortest unit that explains them.
- An array interrupted by an inserted element can be reported as one row; a `frac` well below 1 marks this, so read
  such a row as "array nearby".
- Input must be uncompressed.

## Possible symbiosis with other tools

- **Before TRF:** `xrep_trf.sh` hands long, near-exact arrays (≥5 kb, ≥90 % identity, ≥5 units) to xrep2 and lets
  TRF scan the rest with those arrays hidden. This keeps TRF's sensitivity for short and impure arrays and avoids its
  worst cases on long pure arrays. It pays off on genomes where TRF still slows down on long arrays.
- **Next to a repeat library:** after RepeatMasker with a species library, xrep2 tandem rows add satellite arrays
  that no library contains. On a reptile test set they cleared satellite contigs that every library missed, adding
  under 1 % to the mask.
- **In SINE and other copy-search pipelines:**
  - Pre-masking arrays keeps satellite copies out of searches that have result limits (ssearch36).
  - xrep2 can also check afterwards whether a pipeline's own satellite filter left array copies behind.
  - Because the mask is a file, the same mask is reused across runs.
- **With dust and WindowMasker:** merge the masks. Dust adds low-complexity stretches, and WindowMasker adds
  diverged high-copy words. xrep2 adds two-copy repeats and named tandem arrays with their period.
- **Seeding and mapping tools** (BLAST, minimap2): the BED can serve as a soft-mask so seeds are not wasted on known
  arrays. This use is not tested here.
- **Not built yet:** saving the table of frequent words so it can mask a new genome without recounting, as
  WindowMasker does with its counts file.

## Files in this folder

| file | what it is |
|---|---|
| `xrep2.c` | current tool |
| `xrep2_orig.c` | xrep2 before the long-unit fix |
| `xrep.c` | v1 |
| `xrep2c.c`, `xrep2b.c` | intermediate versions, kept for the record (`xrep2b.c` was rejected) |
| `xrep_trf.sh` | the two-pass tandem scan |
| `xrep_trf_compare.sh` | compares the two-pass scan with plain TRF |
| `xrep2_tests/` | toy generators (`gen2.py`; `gen3.py`, seeded), evaluation and genome test scripts |
| `index.md` | the full notebook with every number and its source |
