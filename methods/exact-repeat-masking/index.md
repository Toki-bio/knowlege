---
title: Finding repeated exact matches fast and masking them (DNA, text, logs)
type: explanation
---

> Type: explanation. Compiled 2026-12-09. Everything measured here was run on therioserver (128 cores, one thread used by `xrep`) in `/home/toki/tmp/exact_repeats/`; the code is in this folder.

# Finding repeated exact matches fast, and keeping the mask

## The question

Some tools stall on highly repetitive input (TRF on a 57 kb (TTAGGG)n array; ssearch36 result caps on satellite-rich genomes). Is there one general, very fast way to find every region that is an exact repeat of something else, write it as an interval file, and reuse that file later? It should work for DNA and for text, logs and tables.

## Answer in plain words

Cut the input into overlapping windows of k letters (k = 32 for DNA, 32 bytes for text), count how often each window occurs, and mark every position whose window occurs at least twice. Merge neighbouring marked windows into intervals. That is one hash table and two passes over the data, and it finds tandem arrays, dispersed copies and duplicated blocks in the same way. The result is a BED-like file `name start end kind count period` that is kept next to the data and applied (or not) later. Tested on 100 MB of random DNA with planted repeats, it took 10 s and 4.3 GB RAM on one core, and recovered every exact planted repeat. What exact matching cannot do is find diverged copies (10 % mismatch: 41 % recovered at k = 32); that is a different problem (see [sensitive search for diverged repeats](../sensitive-search-for-diverged-repeats-landscape.md)).

## Survey of methods

Reading status: **abstract** = abstract text read verbatim (Europe PMC record or publisher page); **README** = GitHub README read; nothing here was read in full. Items I did not open are listed at the end.

| Method | What it finds | Time / memory (as stated by the source, or measured here) | Output; is the mask reusable | Weakness for this goal |
|---|---|---|---|---|
| **Jellyfish** (Marcais and Kingsford 2011, doi:10.1093/bioinformatics/btr011; abstract) | counts of every k-mer, k up to 31, "multithreaded, lock-free hash table" | measured here: k = 24, 100 MB, 16 threads: 2.8 s wall, 42 s CPU, 4.4 GB | k-mer table (`.jf`) and a dump; the k-mer set is reusable | gives counts, not positions: a second pass is needed to turn counts into intervals |
| **KMC 3** (Kokot et al. 2017, doi:10.1093/bioinformatics/btx304; abstract) | k-mer counting plus tools to manipulate k-mer databases | not measured (not installed on therioserver); abstract gives no numbers | k-mer database | same as Jellyfish |
| **BFCounter** (Melsted and Pritchard 2011, doi:10.1186/1471-2105-12-333; abstract) | "all the k-mers that occur more than once", found with a Bloom filter, then exact counts in a second sweep | memory saving up to 50 % in their examples | counts of non-unique k-mers | counts only; Bloom false positives need the second sweep |
| **Minimizers** (Roberts et al. 2004, doi:10.1093/bioinformatics/bth408; abstract) | store only a small fraction of seeds, "called minimizers" | "speed up string-matching computations by a large factor while missing only a small fraction of the matches" | a thinned seed index | built for seed-and-extend, not for marking every repeated position; thinning makes interval ends fuzzy |
| **Suffix array / ExactSubstr** (Lee et al. 2022, arXiv:2107.06499, doi:10.48550/arXiv.2107.06499, abstract page; code README of google-research/deduplicate-text-datasets) | every repeated substring above a length threshold (maximal exact repeats), in bytes | README: "linear time" but "only runs on a single core"; under 10 GB of data about 16 GB RAM; C4 (about 300 GB) needs more than 600 GB RAM and 96 cores | byte ranges `[a,b)`, one pair per line (`collect`), which is a reusable mask | heavy memory; also removing ranges can create new duplicates, so the README re-runs the pipeline |
| **REPuter** (Kurtz et al. 2001, doi:10.1093/nar/29.22.4633; abstract) | "efficient and complete detection of various types of repeats" | abstract gives no numbers | repeat pairs with significance, visualisation | pairs, not a per-position mask; no numbers in the abstract |
| **GenMap** (Pockrandt et al. 2020, doi:10.1093/bioinformatics/btaa222; abstract) | (k, e)-mappability: how often each k-mer occurs with up to e mismatches | "ultra-fast" (title); no figures in the abstract | binary, wig, BED, csv per position | the inverse view (uniqueness); allows mismatches, needs an index |
| **DUST / sdust** (Morgulis et al. 2006, doi:10.1089/cmb.2006.13.1028; abstract) | low-complexity sequence by a triplet score | "at least four times faster than the old on the human genome"; measured here: 1.6 s, 0.1 GB on 100 MB | interval list (BED) | finds only low-complexity, not repeats of a complex unit: it missed all dispersed and 171-bp satellite copies in the test |
| **WindowMasker** (Morgulis et al. 2006, doi:10.1093/bioinformatics/bti774; abstract) | highly repetitive sequence "using only the sequence of the genome itself", "a few linear-time scans" | measured here: counts 18 s + masking 25 s, 0.6 GB | a counts file that is reused to mask (so a reusable k-mer mask) plus intervals | thresholds fixed by its statistics; 10 % diverged copies were recovered (85 %) but so was other sequence (precision 0.87) |
| **tantan** (Frith 2011, doi:10.1093/nar/gkq1212; abstract) | simple repeats, "motivated by the mechanisms that create simple repeats" | not measured here (not installed) | masked sequence | simple repeats only |
| **Red** (Girgis 2015, doi:10.1186/s12859-015-0654-5; abstract) | repeats de novo with a self-trained model; "sensitive to both transposons and simple repeats" | "much faster than RepeatScout and ReCon" (abstract); not measured here | repeat coordinates | machine-learned scores, not exact matches; not tested here |
| **Tandem Repeats Finder** (Benson 1999, doi:10.1093/nar/27.2.573; abstract) | tandem repeats "without the need to specify either the pattern or pattern size", by percent identity and indel frequency | abstract: sequences of 3 kb to 700 kb | tandem repeat table | alignment-based, so cost grows on long arrays (the owner's stall on a 57 kb array); not run here |
| **Content-defined chunking, FastCDC** (Xia et al. 2016, USENIX ATC; publisher page abstract) | cut points chosen by a rolling (Gear) hash, so identical chunks are found even after insertions | "about 10x faster than the best of open-source Rabin-based CDC" | chunk boundaries and hashes (backup/dedup systems) | finds whole duplicated chunks, not the exact boundaries of a repeat; chunk size sets the resolution |
| **Line / record dedup (awk, sort, rdfind-style)** | identical whole lines or records | measured here: 33 MB, 400k lines, awk hash table: 0.55 s | list of duplicated keys | only whole records; misses a block shifted by half a line |

Not opened (so nothing is claimed about them): Karp and Rabin 1987 (rolling hash), Ferragina and Manzini 2000 (FM-index), Cormode and Muthukrishnan 2005 (count-min sketch), Broder 1997 (shingles / MinHash for near-duplicates), GEM mappability, mreps, rdfind documentation, KMC and tantan binaries (not installed on therioserver). Search hits seen but not opened: RepARK (k-mer repeat libraries from reads, PMC4027187), a bioRxiv/plant-genome study combining Red with libraries (PMC7614178).

## Recommended approach: one idea, `xrep`

Every method above is a variant of the same thing: **count fixed-length windows, mark the frequent ones**. Jellyfish and KMC do the counting best but throw away positions; suffix arrays give maximal repeats but cost memory; DUST and tantan only see low complexity. Marking positions directly with one hash table keeps the position and is simple enough to use for any data.

Recipe (`xrep.c`, about 110 lines of C, no dependencies):

1. **Windows.** DNA: 2-bit k-mers, k <= 32, canonical (a window and its reverse complement count as one), windows with N or other letters skipped. Any other data (`-b`): k-byte windows hashed with a rolling polynomial hash.
2. **Pass 1.** One open-addressing hash table, key = 64-bit hash, value = count.
3. **Pass 2.** Walk the data again; a position is *repeated* if its window count >= `-t` (default 2). Merge repeated windows that are within `-g` bases into one interval (window ends are merged, so an interval is from the start of the first window to the end of the last).
4. **Kind.** `tandem` if most windows' previous copy lies within `-d` (default 2000) and that distance (the period) is shorter than the interval; otherwise `disp`.
5. **Mask file.** Columns: `name start end kind count period` (0-based, half-open; `count` = the largest copy number of any window in the interval). Keep it next to the data; it is a sidecar, the data are never changed.
6. **Apply / unapply.** DNA: `bedtools maskfasta -soft` or `-mc N` with the BED (first three columns). Any bytes: `xrep -b -a mask.bed -f 1 file > masked`, which overwrites the masked bytes with a filler byte (newlines kept). Unapply = use the original file; nothing is lost.

Usage:

```
xrep -k 32 -t 2 genome.fa > genome.mask.bed            # DNA
xrep -b -k 32 -t 2 -n logs app.log > app.mask.bed       # text, logs, tables
xrep -b -a app.mask.bed -f 1 app.log > app.masked.log
```

Choosing parameters (measured, below): k = 32 and t = 2 give no false repeats in random sequence beyond a few bases at copy borders; k = 24 recovers more diverged copies at the same precision; k = 20 recovers still more but precision drops to 0.76 because random 20-mers start to match by chance (100 MB holds about 10^8 windows, 4^20 is about 10^12). A mask built with t = 3 loses every repeat that has only two copies.

Two tiers were considered and not needed: the tandem arrays, the satellite and the dispersed copies were all found by the same pass. DUST (sdust, 1.6 s) remains the cheap choice for low-complexity stretches that are not exact repeats (it found 0 of the dispersed and satellite repeats here), so it can be run in addition and the two masks merged.

Not built: a **reusable k-mer set mask** (save the table of frequent hashes and apply it to new data without recounting, as WindowMasker does with its counts file). It would let a mask made on one genome be applied to another; it is not tested here.

## Test: planted repeats at known positions

Source files in this folder: `gen.py` (planter, writes truth BED), `gentext.py`, `eval.sh` (bedtools recall and precision), `run.sh` (the full run), `xrep.c`. Results folder on the server: `therioserver:/home/toki/tmp/exact_repeats/` (log `run.log`, truth `toy.fa.truth.bed`, masks `m_*.bed`).

**DNA**, `toy.fa`: 100,000,000 random bases (one record) with 3,028 planted intervals: telomere (TTAGGG)x9500 = 57 kb; a 171-bp unit x200; (CA)x1000; a 40-bp unit x100 with 1 % mismatch; a 300-bp element x1000 exact and x10 exact; a 2-kb segment x2 exact; 300-bp families with 1 % mismatch (x1000, x10, x2) and 10 % mismatch (x1000). Recall = fraction of the planted bases covered by the mask. Single run, one random seed.

| Planted family | bases | xrep k32 | xrep k24 g8 | xrep k20 g8 | xrep k24 t3 | sdust | WindowMasker |
|---|---|---|---|---|---|---|---|
| (TTAGGG) 57 kb | 57,000 | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 |
| 171-bp satellite x200 | 34,200 | 1.000 | 1.000 | 1.000 | 1.000 | 0.000 | 1.000 |
| (CA)n 2 kb | 2,000 | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 |
| 40-bp unit x100, 1 % mismatch | 4,000 | 0.983 | 0.995 | 0.995 | 0.985 | 0.000 | 0.988 |
| 300-bp exact x1000 | 300,000 | 1.000 | 1.000 | 1.000 | 1.000 | 0.000 | 1.000 |
| 300-bp exact x10 | 3,000 | 1.000 | 1.000 | 1.000 | 1.000 | 0.000 | 1.000 |
| 2-kb exact x2 | 4,000 | 1.000 | 1.000 | 1.000 | 0.000 | 0.000 | 0.010 |
| 300-bp 1 % mismatch x1000 | 300,000 | 0.994 | 0.998 | 0.999 | 0.994 | 0.000 | 0.993 |
| 300-bp 1 % mismatch x10 | 3,000 | 0.934 | 0.967 | 0.967 | 0.964 | 0.000 | 0.977 |
| 300-bp 1 % mismatch x2 | 600 | 0.887 | 0.890 | 0.890 | 0.000 | 0.000 | 0.057 |
| 300-bp 10 % mismatch x1000 | 300,000 | 0.412 | 0.677 | 0.808 | 0.605 | 0.001 | 0.848 |
| **precision** (mask bases inside planted intervals) | | 0.979 | 0.978 | 0.764 | 0.983 | 0.301 | 0.870 |
| wall time, 100 MB | | 10.1 s | 10.1 s | 10.1 s | 10.0 s | 1.6 s | 43 s (18 + 25) |
| peak RAM | | 4.3 GB | 4.3 GB | 4.3 GB | 4.3 GB | 0.10 GB | 0.6 GB |

Other numbers from the same run: dustmasker 9.5 s, masks the same bases as sdust (0.301 precision); Jellyfish k = 24 count only 2.8 s wall (16 threads, 42 s CPU, 4.4 GB), 41,503 k-mers with count >= 2 (no positions).

How I explain the anomalies, checked on the files:

- The 2.1 % of mask outside the planted truth (17,808 bp) is 3,931 slivers of 1 to 8 bp, every one within 50 bp of a planted copy (checked with `bedtools closest`). They are the flank bases next to each copy of the 1000-copy families that match another copy's flank by chance; they are not repeats found in the random background. So random background gave no false repeat at k = 32, t = 2.
- sdust precision 0.301: it masks 196,685 bp, of which only the telomere and (CA)n are planted; the rest is low-complexity stretches that occur in random sequence. This is "wrong" only against an exact-repeat truth.
- Near copies: at 1 % mismatch a 32-mer is intact with probability 0.99^32 = 0.72, and 1000 copies share almost every window, so recall is 0.994. With only 2 copies of 1 % mismatch the recall is still 0.89 at t = 2 but 0 at t = 3. At 10 % mismatch intact windows are rare (0.9^32 = 0.03), recall 0.41; lowering k raises it at a cost in precision.
- WindowMasker's recall on exactly repeated families with 2 copies is near 0 (0.010, 0.057): it needs many copies to rate a window as repeated. xrep with t = 2 finds them.

**Text**, `text.txt`: 33.4 MB, 400,000 random-word lines plus 300 blocks of 8 lines each copied 2 to 5 times (exact), plus 5,000 log-like lines with a constant 48-byte prefix and random id and user fields.

| Planted | planted bytes | recall (k = 32 bytes) | recall (k = 50) |
|---|---|---|---|
| exact duplicated blocks | 682,056 | 1.000 | 1.000 |
| constant prefix of templated log lines | 240,000 | 1.000 | 1.000 |

Precision 0.975 (mask 945,770 bytes, 922,056 inside planted ranges; I did not trace the rest, probably the same flank effect as in DNA). `xrep -b` took 3.0 s and 1.1 GB for the 33 MB file. A line-hash dedup with awk took 0.55 s and found 2,400 duplicated distinct lines, but it cannot see a template whose lines differ after byte 48. `xrep -b -a` wrote a masked copy with 931,315 bytes replaced.

## What this does not show

- One random seed, planted repeats with no indels and random background; real genomes have low-complexity background, long nested arrays and microsatellite variation. Not tested on a real genome (the owner's 57-kb (TTAGGG)n array stalls in TRF; xrep was not run on that file).
- TRF, KMC, tantan, RepeatMasker and Red were not run.
- Positions are 32-bit: input is limited to about 4 Gb per run. Table memory is about 16 bytes per window x 1.5 (4.3 GB at 100 MB): for a 3 Gb genome this is about 130 GB; use a machine with that memory, or split the genome and combine counts (not built).
- Hash collisions (64-bit hash) are not checked; at 10^8 windows the chance of any collision is about 10^16 / 2^65, i.e. below 0.001.

## Real genome: *Erinaceus europaeus* mEriEur2.1 primary (2026-12-10)

Run: `xrep EEU_pri.fa` (k=32, t=2) on therioserver, one core; input therioserver:/home/toki/tmp/gymnure_keratin/genomes/EEU_pri.fa
(2,720,683,831 bp, 1,174 sequences); output and evaluation in therioserver:/home/toki/tmp/xrep_eeu/ (`eeu.k32t2.bed`, `eval.out`, `eval2.out`).

| measure | value |
|---|---|
| wall time / peak RAM | 7 min 15 s / 69.8 GB (2^32 hash slots x 16 B) |
| intervals | 7,584,576 (tandem 62,547; disp 7,522,029) |
| masked | 1,108,481,176 bp = 40.7 % (tandem 18.6 Mb, disp 1,089.8 Mb) |
| inside the genome's own soft-mask | 93.3 % of xrep bases (soft-mask total 1,463.9 Mb) |
| TRF arrays period >=80, copies >=5 (satpipe `trf_p80c5.bed`, 8.93 Mb) covered | any kind 90.6 %; labelled tandem only 37.1 % |
| tandem rows by period | 1-6 bp 3.98 Mb; 7-20 0.61 Mb; 21-79 6.83 Mb; 80-300 5.14 Mb; 301-2000 2.09 Mb |

Reading: at t=2 xrep masks every duplicated 32-mer, so on a mammal genome it is mainly a TE mask (93 % agrees with the
NCBI soft-mask). It does find nearly all satellite arrays (90.6 % of TRF bases), but labels most of them `disp`: monomers of
a real satellite differ by more than one base per 32, so a 32-mer rarely recurs inside the same array within 2 kb; it recurs
in other arrays. The 9.4 % not covered are arrays whose units share no exact 32-mer anywhere.

## Spin-off: exact query-word prefilter for SINE search (2026-12-12)
Recall of exact consensus-word hits against 1.79 M hedgehog SINE copies found by ssearch36, k = 12-32: [sine_prefilter/README.md](sine_prefilter/README.md). k = 12 finds 96 % of copies, k = 32 29 %; as a 2.5-kb window filter it saves little on this genome because 75 % of windows hold a copy.

## Source walkthrough: what to change for DNA (from reading xrep.c, 79 lines)

- Memory: the table has one slot per WINDOW (next power of two above 1.5 x windows), not per distinct k-mer. A first pass
  that keeps only k-mers seen twice (Bloom filter, or a jellyfish/KMC count) would cut RAM several-fold and allow threads.
- Exactness: keys are an invertible mix of the canonical 2-bit k-mer, so at k=32 counts are exact (no collisions); only
  poly-A (mix(0) forced to 1) can share a slot with one other k-mer.
- Tandem test: "previous occurrence of the same canonical k-mer within -d 2000 bp", decided by majority of windows; period =
  distance at the FIRST tandem window. Weaknesses: canonical k-mers make a nearby inverted copy look tandem; `last[]` uses
  genome-global positions, so a scaffold end can make the next scaffold's start look tandem; diverged arrays fail (above).
  Better for DNA: a shorter or spaced seed for the tandem test only (e.g. k=12-16 within the local 2 kb), period = mode of
  distances, and a strand-aware (non-canonical) check for tandem.
- `count` = genome-wide copies of the most frequent k-mer in the interval, not units in the array.
- No minimum length or count filter: at t=2 segmental duplications and young TE copies are masked. For a TRF pre-mask keep
  only tandem rows (with a period range); for a TE mask raise -t.
- Positions are 32-bit: genomes above 4.29 Gb overflow.

## xrep v2 (`xrep2.c`, 2026-12-10): threads, low memory, real tandem arrays

> Since 2026-12-12 `xrep2.c` is the former xrep2d (period re-estimate for periods >= 400 + identity >= 0.80 rule, option `-I`); the version this section describes is kept as `xrep2_orig.c`. See "xrep2d becomes the default" at the end.

Build: `gcc -O2 -pthread -o xrep2 xrep2.c -lpthread -lm` (`-lm` is needed: without it the link fails on `sqrt`).

Independent check (main session, 2026-12-10; therioserver:/home/toki/tmp/xrep2_mycheck/): 300 kb random toy with a 300-bp copy,
its reverse complement, (TTAGGG)x500, a 146-bp unit x60 at 10 % divergence per base, and a 20-kb copy as a second record.
All found: disp 39998-40300 / 49998-50300 / 120000-120300 (3 copies), tandem 150000-153001 period 6 (500.2 units, ident 1.00),
tandem 199998-208753 period 146 (60.0 units, ident 0.84), the 20-kb duplicate as disp in both records; `-p 1` and `-p 8` byte-identical.

Code: `xrep2.c` in this folder (design notes in its header comment); test and benchmark scripts in `xrep2_tests/`
(`gen2.py` planted-truth toy, `eval2.sh` per-family recall and period table, `agree.awk` period agreement, `toy100.sh`,
`tr_toy.sh`, `eeu.sh`, `eeu_eval.sh`, `eval3.sh`, `wm_upper.sh`). Everything ran on therioserver in
`/home/toki/tmp/xrep2/` (toy) and `/home/toki/tmp/xrep2/eeu/` (genome); logs `times.txt`, `eval_toy100.txt`,
`eval_toy_tr.txt`, `eeu/times.txt`, `eeu/eeu_eval.txt`. Machine load during timings: 4-26 (of 128 threads).

### What changed and why

| v1 problem (section above) | v2 |
|---|---|
| one thread | pthreads (`-p N`) for counting, marking and the tandem scan; work cut into fixed 1-Mb chunks per record, results stitched in chunk order, so output is byte-identical for any `-p` (checked: 1/8/32 threads on toy and genome) |
| one hash slot per window: 70 GB on 2.7 Gb | k-mer space split into P parts by hash bits; one genome scan per part fills a lock-free table, then only k-mers with count >= `-t` are kept; exact counts; P chosen so a round table fits `-M` GB (default 4): 7.0 GB peak on the hedgehog genome |
| 32-bit positions; `last[]` crossed record ends | 64-bit positions; every state lives inside one record |
| tandem = same 32-mer within 2 kb: diverged arrays missed, inverted copies called tandem, period from the first window | separate local test: forward-strand 12-mer seeds within `-d` 2000; hits of the same distance chained; period scored over multiples (hits of diverged arrays fall at p, 2p, 3p); each array checked against itself one period away in 32-bp windows (ends trimmed; kept if >= 60 % of windows are >= 50 % identical) |
| `count` = genome copies, no filters | tandem rows: `count` = units in the array, `period`, plus `ident` (mean window identity) and `frac`; filters `-t`, `-m`, `-u`, `-F`, `--pmin/--pmax`, `--tandem-only`, `--no-tandem`; disp rows = k-mer intervals minus tandem arrays, rows never overlap |

The interspersed (k-mer) mask is the v1 algorithm unchanged: `xrep2 --no-tandem` gives the same merged mask as v1 at the
same `-k -t -g` (identical files on the toy and on the genome). `-b` (any bytes) gives the same intervals as v1
(checked on a 33 MB text toy and on a source file cut into 25 chunks).

Iterations on a 10 Mb toy before any long run (each was a measured failure): chains broke at every mismatch in
microsatellites (gap rule widened to 2(d+s), min 3 hits); the most-weighted distance gave 667 for a 30-bp array
(replaced by the score over multiples); same-strand dispersed copies at near-equal spacing in crowded toy families
were called tandem (window check added: such rows had frac 0.10-0.49, true arrays 0.66-1.00).

### Toy with planted truth (`gen2.py 1e8 1`: 100 Mb, 4 records)

Arrays: each unit mutated from one consensus (substitutions at 0.9 x rate, 1-3 bp indels at 0.1 x rate). Recall = planted
bases covered by tandem rows (for dust tools: by any row; they have no tandem rows). Single seed.

| planted array | xrep v1 tandem | **xrep2** | TRF patched | tantan -w100 | tantan -w2000 | ULTRA -p100 | ULTRA -p2000 | sdust (any) | WindowMasker (any) |
|---|---|---|---|---|---|---|---|---|---|
| (TTAGGG) 57 kb, 171 x200, (CA)n exact | 1.0 | 1.0 | 1.0 | tel, CA 1.0; 171: 0 | 1.0 | tel, CA 1.0; 171: 0 | 1.0 | tel, CA 1.0; 171: 0 | 1.0 |
| period 6, 5 / 10 / 20 % | 0.51 / 0 / 0 | 1.00 / 0.97 / 0.87 | 1.00 / 0.99 / 0.94 | 0.86 / 0.62 / 0.17 | 0.86 / 0.47 / 0.17 | 1.00 / 1.00 / 0.97 | 1.00 / 1.00 / 0.97 | 1.00 / 1.00 / 0.60 | 0.93 / 0.65 / 0.13 |
| period 30 | 0.09 / 0.03 / 0 | 0.99 / 0.99 / 0.98 | 1.00 / 1.00 / 0.96 | 0.91 / 0.65 / 0.07 | 0.81 / 0.49 / 0.07 | 1.00 / 0.99 / 0.96 | 1.00 / 0.99 / 0.96 | ~0 | 0.78 / 0.46 / 0.17 |
| period 146 | 0 / 0 / 0 | 0.99 / 1.00 / 0.92 | 1.00 / 1.00 / 0 | 0 | 0.92 / 0.72 / 0 | 0 | 0.99 / 0.92 / 0.20 | 0 | 0.74 / 0.49 / 0.00 |
| period 171 | 0.04 / 0 / 0 | 1.00 / 1.00 / 0.97 | 1.00 / 1.00 / 0 | 0 | 0.98 / 0.59 / 0.00 | 0 | 1.00 / 0.93 / 0.20 | 0 | 0.77 / 0.52 / 0.00 |
| period 1000 | 0 / 0 / 0 | 0.99 / 0.99 / 0.85 | 1.00 / 1.00 / 0 | 0 | 1.00 / 0.99 / 0 | 0 | 0.68 / 0 / 0 | 0 | 0.64 / 0.08 / 0.00 |
| tandem precision (bp in planted arrays) | 0.942 | **1.000** | 0.987 | 0.579 | 0.737 | 0.660 | 0.785 | - | - |
| inverted pair 200 bp apart called tandem | 0.375 | 0 | 0 | | | | | | |
| wall time, 100 Mb | 9.5 s | 11.5 s (1 thr), 2.1 s (8), 1.2 s (32); `--tandem-only` 0.4 s | 35.7 s | 49.6 s | 985 s | 26 s (32 thr) | 396 s (32 thr) | 1.6 s | 43 s |
| peak RAM | 4.3 GB | 1.7-2.2 GB | 0.15 GB | 0.04 GB | 0.25 GB | 0.7 GB | 53 GB | 0.03 GB | 0.4 GB |

Periods reported by xrep2 (best-overlap row): right for every array except the 30-bp 20 % array, called 61 (twice the
unit). The 1000-bp arrays were called 1009-1019: the planted units are longer than 1000 on average because insertions
add 1-3 bp and deletions remove 1. The interspersed
families are found exactly as by v1 (same mask).

### Hedgehog genome (mEriEur2.1 primary, 2.72 Gb, 1,174 records)

| run | wall | CPU | peak RAM |
|---|---|---|---|
| xrep v1 (k32 t2), 1 thread | 7 min 15 s | | 69.8 GB |
| xrep2, 32 threads | 61 s | 1,002 s | 7.0 GB |
| xrep2, 8 threads | 132 s | 839 s | 7.0 GB |
| xrep2, 1 thread | 765 s | 763 s | 7.0 GB |
| xrep2 `--no-tandem`, 32 threads | 53 s | 941 s | 7.0 GB |
| xrep2 `--tandem-only`, 32 threads | 15.6 s | 160 s | 4.6 GB |
| sdust / dustmasker (1 thread) | 535 s / 371 s | | 0.2 / 0.4 GB |
| WindowMasker counts + mask (1 thread) | 1,100 + 1,247 s | | 1.7 GB |
| TRF patched, 3 chromosomes (46 + 19 + 16 Mb) | 206 + 80 + 99 s | | 0.3 GB |

One thread is slower than v1 (16 counting rounds instead of one table, plus the tandem pass); with threads the
counting is limited by memory bandwidth (8 to 32 threads: 2.2 x).

Masks (merged bp; NCBI soft-mask = lowercase of the FASTA, 1,463.9 Mb):

| mask | bp | % genome | % inside soft-mask | % of soft-mask covered | covers TRF arrays p>=80 c>=5 (8.93 Mb) |
|---|---|---|---|---|---|
| xrep v1 | 1,108.5 Mb | 40.7 | 93.3 | 70.7 | 90.6 % (tandem label 37.1 %) |
| xrep2 all rows | 1,120.0 Mb | 41.2 | 93.0 | 71.2 | 97.3 % (tandem rows 71.6 %) |
| xrep2 tandem rows | 77.9 Mb | 2.9 | 82.6 | 4.4 | 71.6 % |
| sdust | 271.5 Mb | 10.0 | 93.1 | 17.3 | 24.2 % |
| dustmasker | 272.2 Mb | 10.0 | 92.8 | 17.3 | 24.2 % |
| WindowMasker (default, upper-cased input) | 1,463.9 Mb | 53.8 | 100.0 | 100.0 | 65.5 % |

WindowMasker with default settings covers exactly the bases of the FASTA's soft-mask (1,463,928,689 bp, 100 % both ways),
both on the soft-masked file and on an upper-cased copy (`wm_upper.sh`). So the lowercase in this RefSeq FASTA is
WindowMasker's mask (inferred from the identical coverage; I did not find it stated in the assembly record), and
"NCBI soft-mask" and "WindowMasker" are one column here. xrep2 at t = 2 covers 71 % of it; 93 % of xrep2 lies inside it.

xrep2 tandem rows: 1,156,038 rows, 77.9 Mb; by period 1-6 bp 43.3 Mb, 7-20 8.3 Mb, 21-79 18.6 Mb, 80-300 2.5 Mb,
301-2000 5.2 Mb. Largest: 718 kb of period 58 (NC_080181.1:36,107,518), 465 kb of period 59 (NC_080179.1).

**Against TRF.** (1) satpipe's TRF list (period >= 80, copies >= 5): xrep2 tandem rows cover 71.6 % of its bases (v1
37.1 %). Period of the best-overlapping xrep2 row: same 17.6 %, multiple 59.4 %, other 7.3 %, no row 15.6 % of 4,494
arrays; in the "multiple" cases xrep2 gives the shorter unit (xrep2/TRF ratio about 1/2 or 1/3 in 1,450 arrays, below
0.3 in 1,475): these regions are built of 36-60 bp units, and the list keeps TRF's 116, 231 ... rows because of its
period >= 80 filter. (2) Full patched TRF, all periods (`2 7 7 80 10 50 2000`), on NC_080182.1, NC_080183.1,
NC_080184.1 (80 Mb; 56,711 rows, 5.06 Mb merged):

| tool on the same 3 chromosomes | masked bp | recall of TRF bp | bp inside TRF rows |
|---|---|---|---|
| xrep2 tandem rows | 3.81 Mb | 0.640 | 0.848 |
| tantan (default -w 100) | 6.06 Mb | 0.742 | 0.620 |
| ULTRA 1.4.2 (default -p 100) | 11.44 Mb | 0.939 | 0.415 |
| sdust / dustmasker | 9.85 / 9.87 Mb | 0.618 / 0.618 | 0.318 / 0.317 |

xrep2 recall by TRF row: arrays >= 5 kb with >= 80 % match 1.00; 500 bp-5 kb 0.77-0.88; 100-499 bp 0.56-0.72; under
50 bp 0.17-0.58; >= 5 kb with < 80 % match 0.26. Period agreement per TRF row >= 100 bp (11,995 rows, TRF keeps
overlapping rows of several periods): same 29.2 %, multiple 30.3 %, other 16.1 %, none 24.4 %. xrep2 tandem bases
outside any TRF row: 0.58 Mb, 0.40 Mb of them period 1-6.

### What v2 still cannot do

- Diverged interspersed copies: the k-mer mask is v1's (10 % diverged x1000 family: 0.41 recall at k = 32).
- Short or impure tandem repeats: arrays under ~100 bp and long arrays below ~80 % identity are mostly missed (TRF
  comparison above); 20 %-diverged arrays are found on the toy but with 0.85-0.97 recall.
- Periods above `-d` (2000) are not seen as tandem; nested periods (HOR, 58 vs 116 vs 231) are reported once, as the
  shortest unit that explains the hits, and a highly diverged short array can be given twice its unit (P30 20 % -> 61).
- No unit consensus, no alignment, no score comparable with TRF; `ident` is a window identity, not an alignment identity.
- Compound arrays of two unit types that touch are one row with one period.
- Single-thread speed is below v1; scaling flattens after ~8 threads (memory bound). Input must be plain (no gzip).

### Known false-positive mode: arrays bridged across inserts (found 2026-12-10)
On the hedgehog bank11c genome, 97 SINE copies lay >= 50 % inside xrep2 tandem rows (>= 5 units, period >= 20). Patched TRF
on the same regions put an array over only 1 of them: xrep2 joins array pieces on both sides of an inserted sequence (here a
SINE) into one row, e.g. NC_080171.1:124,033,280-124,037,368 (period 30, frac 0.65) where TRF reports one 2,465-bp array that
stops before the SINE. Rows with frac well below 1 should be treated as "array nearby", not "this base is tandem".
Evidence: Toki-bio/Tal eri/LOG.md, 2026-12-10, and eri/runs/eeu_bank11/alignments/xrep_arrays/.

## xrep2 then patched TRF, one step (`xrep_trf.sh`, owner's design B, 2026-12-10)
xrep2 `--tandem-only` finds arrays; rows >= 5,000 bp with ident >= 0.90, frac >= 0.99 and >= 5 units are "settled" and reported from
xrep2 (period, units, first unit); patched TRF (`2 7 7 80 10 50 2000`) then scans every record with the settled rows
replaced by N, so short and impure arrays are still found. `MODE=full` runs plain TRF for comparison;
`xrep_trf_compare.sh` compares the two. Run: therioserver:/home/toki/tmp/xreptrf/ (EEU_pri.fa, 32 jobs, load 0.5-9).

| hedgehog mEriEur2.1, 1,174 records | plain patched TRF | xrep2 + patched TRF |
|---|---|---|
| wall time | 476 s | 486 s (xrep2 16.7 s) |
| TRF CPU, summed over records | 6,834 s | 6,500 s |
| slowest record | NC_080170.1 456 s | NC_080170.1 435 s |
| tandem bp (merged) | 103,681,654 | 103,665,928 (99.98 % of plain TRF kept; 1,269 bp outside it) |
| arrays period >= 80, copies >= 5 | 3,774 | 3,773 covered >= 90 %; 1 covered 47 % |

- Control: on records with nothing settled the TRF rows are byte-identical (md5); on NC_080184.1 the plain mode equals the
  earlier TRF run of that chromosome (md5). 246 rows settled (2.68 Mb).
- The one array lost: NC_080167.1:6,395,314-6,406,723, TRF period 1,906, 5.8 copies, 73 % match. xrep2 settled only its
  near-exact first 5.4 kb (2.8 units, ident 0.99), and TRF no longer sees the diverged rest. A minimum of units for
  settled rows would avoid this.
- Rerun with settled rows required to have >= 5 units (`SET_MINUNITS=5`, in the script since 9e154ae) and the default xrep2 of 2026-12-12 (therioserver:/home/toki/tmp/xreptrf/eeu_b_u5/, log ../run_u5.log): 241 rows settled (2.65 Mb, none under 5 units); plain TRF tandem bp kept 103,670,800 of 103,681,654 (99.99 %), 1,248 bp outside it; all 3,774 arrays of period >= 80 and >= 5 copies covered >= 90 %; the lost array NC_080167.1:6,395,314-6,406,723 is now reported by TRF (period 1,906, 5.8 copies, 73 %); records with nothing settled byte-identical to plain TRF (md5); TRF CPU 6,499 s vs 6,834 s; xrep2 19.2 s.
- Speed: no gain on this genome. The patched TRF does not stall on any hedgehog array, so masking 2.7 Mb removes only 5 % of
  TRF's time. The pre-pass can only pay off on a genome where patched TRF is still slow on long arrays; not tested.

### Known miss: long units with a period estimate a few bp off (found 2026-12-12)
On a real 55-kb array from genome set R (TRF period 853 and 1,707, 32.5 copies, 96 % match, under the 2,000-bp limit) xrep2 called nothing with default settings; with `-F 0.3` it called the array as period 842, ident 0.64. Cause: `unit_match` (xrep2.c line 215) searches shifts p +- min(tolf(p)+3, 10), so with p = 842 it tried 832-852, while the copies lie 845-861 apart (unit lengths drift by a few bp). Measured on the array: best shift per 32-bp window within 845-861 gives 100 % passing windows, mean identity 0.96 (= TRF); a fixed shift of 853 gives 35 %, 842 gives 1 %. Changing -d, -s, -u or --pmin did not help.
Proposed fix, not yet implemented or tested: drop the 10-bp cap (shift range ~2 % of p), report the median per-window best shift as the period, keep -F 0.6. Acceptance tests: the planted toy (tandem precision 1.000), the hedgehog 3-chromosome comparison with patched TRF (recall 0.640 / precision 0.848 now), the SINE-bridging check, run time.

### xrep2c: period re-estimate for long units (2026-12-12; tested, NOT yet adopted as the default)
Two candidate fixes for the miss above, each as a separate file next to the unchanged `xrep2.c`; tests in `xrep2_tests/xrep2b_test.sh` and `xrep2c_test.sh` (therioserver:/home/toki/tmp/xrep2b/ and /home/toki/tmp/xrep2c/, logs `test.log`). Control in both: `xrep2.c` rebuilt there gives output identical to the installed binary; the new version gives identical output on 1 and 8 threads.

- `xrep2b.c` (REJECTED): self-check shift range p +- (tolf(p)+3) without the 10-bp cap, period = median best shift. It found the missed array, but on the hedgehog genome it added 3.44 Mb of new rows, all of period >= 400, with mean identity 0.57-0.64 (old rows of the same periods 0.77-0.78); on the 3 TRF chromosomes only 6.6 kb of 83 kb new-only bases were inside TRF rows (inside-TRF 0.848 -> 0.832), and SINE copies inside arrays rose from 97 to 108. A wide shift range lets random 32-bp windows reach 50 % identity by chance.
- `xrep2c.c` (passes): only for p >= 400, a first pass searches p +- (tolf(p)+3) per window just to re-estimate the period (median best shift of windows >= 50 % identical, needs >= 3); the self-check that decides the call is the unchanged narrow one, around the new period. Below 400 the output is identical to xrep2 by construction.

| test | xrep2 | xrep2c |
|---|---|---|
| planted toy: tandem precision | 1.000 | 1.000 |
| planted toy: called period of the 1000-bp arrays (5 / 10 / 20 % divergence) | 1009 / 1013 / 1019 | 1002 / 1007 / 1011 |
| hedgehog genome, tandem bp | 77.91 Mb | 78.10 Mb (new-only 0.35 Mb, old-only 0.16 Mb) |
| hedgehog 3 chromosomes vs patched TRF: recall / inside TRF | 0.640 / 0.848 | 0.640 / 0.847 (new-only 5.5 kb, none inside TRF) |
| SINE copies inside >= 5-unit arrays, period >= 20 (bridging check) | 97 | 97 |
| real 55-kb array of set R (TRF period 853/1,707): contig covered | 6.1 % | 62.1 % (97 % of it inside TRF rows; period 853) |
| wall time, hedgehog genome, 32 threads | 17.0 s | 19.0 s |

Open: the small new-only set outside TRF on the hedgehog genome (0.35 Mb) was not inspected.

#### xrep2c new-only calls checked (2026-12-12; therioserver:/home/toki/tmp/xrep2c/newonly/, script newonly_check.sh, log ../newonly.log)
Hedgehog genome, tandem bp present in xrep2c but not xrep2: 346,470 bp = 108 entirely new rows (290,282 bp; all period >= 400, mean 2.7 units) + 56,188 bp in 262 old rows whose span shifted (period unchanged +- 5 %).
Patched TRF (`2 7 7 80 10 50 2000`) on each new row +- 2 kb, "confirmed" = TRF rows of >= 2 copies cover >= 50 % of the row: 30 of 108 new rows (28 %), all with the same period (x1, x2 or x1/2). Control, same test on 82 old xrep2 rows of period >= 400 (every 20th): 57 (70 %).

| row identity (xrep2 `ident`) | new rows: confirmed / all | old p >= 400 control: confirmed / all |
|---|---|---|
| < 0.70 | 4 / 57 | 4 / 19 |
| 0.70-0.74 | 2 / 12 | 15 / 19 |
| 0.75-0.79 | 2 / 8 | 7 / 9 |
| 0.80-0.84 | 7 / 12 | 18 / 21 |
| >= 0.85 | 15 / 19 | 13 / 14 |

The real 853-bp array that motivated xrep2c is called with ident 0.88, frac 0.85. Candidate rule (not implemented): a call that exists only because the period was re-estimated is kept only if ident >= 0.80; on these numbers it keeps 31 new rows (22 confirmed) and drops 77 (8 confirmed). The threshold was read off this same table, so it needs a check on another genome before adoption.

#### xrep2d: the ident >= 0.80 rule, tested (2026-12-12; `xrep2d.c`, test `xrep2_tests/xrep2d_test.sh`, run therioserver:/home/toki/tmp/xrep2d/, log test.log)
`xrep2d` = `xrep2c` plus one rule: a call that fails with the first period estimate and passes only after the re-estimate (period >= 400) is kept only if its identity is >= `-I` (default 0.80). `-I 0` gives output identical to `xrep2c` (checked by `cmp` on the toy, the hedgehog and the jerboa genomes); 1 thread == 8 threads on the toy.

| test | xrep2 | xrep2c | xrep2d |
|---|---|---|---|
| toy tandem precision | 1.000 | 1.000 | 1.000 |
| toy P1000 periods (d5/d10/d20) | 1009/1013/1019 | 1002/1007/1011 | 1002/1007/1011 |
| hedgehog genome tandem bp | 77,905,167 | 78,096,024 | 77,898,086 |
| hedgehog 3 chr: recall of TRF / share inside TRF | 0.640 / 0.848 | 0.640 / 0.847 | 0.640 / 0.848 |
| set R 853-bp array contig: share called | 6.1 % | 62.1 % | 62.1 % |
| SINE copies inside >= 5-unit arrays (bridging control) | 97 | 97 | 97 |
| wall time, hedgehog / jerboa, 32 threads (s) | 16.9 / 16.4 | 19.0 / 18.2 | 19.7 / 19.0 |

New rows (no overlap with any xrep2 row), patched TRF check as above (row +- 2 kb, confirmed = TRF rows of >= 2 copies cover >= 50 % of the row). The control is every 20th xrep2 row of period >= 400 in xrep2 output order (a different sample from the table above, which sampled sorted rows: 64/82 = 78 % here, 57/82 there).

| genome | xrep2c new rows: confirmed / all | xrep2d new rows: confirmed / all | dropped by the rule: confirmed / all | control old p >= 400 rows |
|---|---|---|---|---|
| hedgehog mEriEur2.1 (where 0.80 was read off) | 30 / 108 (28 %) | 21 / 29 (72 %) | 9 / 79 | 64 / 82 (78 %) |
| jerboa *Jaculus jaculus* mJacJac1 (GCF_020740685.1, independent) | 9 / 47 (19 %) | 3 / 6 (50 %) | 6 / 41 | 14 / 24 (58 %) |

Jerboa, xrep2c new rows by identity (confirmed / all): < 0.70 4/34; 0.70-0.74 0/3; 0.75-0.79 2/4; 0.80-0.84 2/5; >= 0.85 1/1. Control by identity: 1/8; 2/3; 3/3; 0/1; 8/9.

Reading: on the independent genome the rule removes most of xrep2c's unconfirmed additions (41 rows dropped, 6 of them TRF-confirmed), and what it keeps is small (6 rows, 46 kb). The kept rows confirm at 50 %, below the old rows of the same identity (8/10 at >= 0.80), but n = 6 is too small to set a threshold; no threshold between 0.70 and 0.85 is supported or refuted by the jerboa numbers. xrep2d gives about the same total as xrep2 (hedgehog -7 kb: rows that passed with the old period and fail after the re-estimate, also present in xrep2c) and keeps the long-unit fix. xrep2 stays the default; xrep2d is the candidate.

#### Drift arrays: planted long units that change along the array (2026-12-12; `xrep2_tests/gen3.py`, `drift_test.sh`, run therioserver:/home/toki/tmp/xrep2d/drift/, log ../drift.log)
`gen3.py` = `gen2.py` with a seeded background (gen2 used `os.urandom`; two gen3 runs with the same seed are byte-identical) plus 28 drift arrays: **W** = random walk, unit i+1 = unit i mutated at rate 0.005, 0.01 or 0.02 per unit step (substitutions + 1-3 bp indels, so the unit length drifts too), periods 500, 853, 1000, 1700, 3 or 10 units; **J** = one consensus, each unit with 2 % substitutions and one random indel of 0-3 % of the unit, periods 853 and 1700, 3 or 10 units. Toy 100 Mb, seed 1.

| | xrep2 | xrep2c | xrep2d |
|---|---|---|---|
| tandem precision (whole toy) | 0.999 | 1.000 | 1.000 |
| recall W500 / W853 / W1000 / W1700 | 0.885 / 1.000 / 0.928 / 0.740 | 0.998 / 1.000 / 0.999 / 0.965 | same as xrep2c |
| recall J853 / J1700 | 0.230 / 0.711 | 0.947 / 0.638 | same as xrep2c |

Arrays xrep2 misses or truncates and xrep2c recovers: J853 n10 (0 -> 0.93 of the array), W1700 n10 r0.02 (0 -> 0.86), W1000 n10 r0.02 (0.80 -> 1.00), W500 n10 r0.005 (0.56 -> 1.00). One loss: J1700 n10 0.92 -> 0.83 (period 1730 vs 1733, fewer units). J1700 n3 is missed by all three. xrep2d = xrep2c on every planted array: all of them have identity >= 0.80 when called, so this toy tests the period re-estimate, not the threshold.

#### Third genome: mouse haploid T2T (GCA_050437135.1), 2026-12-12 (`xrep2_tests/mouse_test.sh`, Monsoon job 34719027, monsoon:/scratch/sk4386/xrep2d_mouse/run_34719027.log)
`-I 0` == xrep2c (cmp). Tandem bp: xrep2 257,585,216; xrep2c 257,977,563; xrep2d 257,726,052. Wall time 21.7 / 22.3 / 22.3 s (32 threads).
New rows vs xrep2: xrep2c 84 (29 TRF-confirmed, 35 %); xrep2d keeps 23 (16 confirmed, 70 %); dropped 61 (13 confirmed, 21 %); control old p >= 400 rows 12/21 (57 %).

xrep2c new rows by identity, confirmed / all, and the same pooled over hedgehog + jerboa + mouse (old-row control in brackets):

| identity | mouse | pooled, 3 genomes | pooled control |
|---|---|---|---|
| < 0.70 | 1/29 | 9/120 (8 %) | 5/29 |
| 0.70-0.74 | 4/21 | 6/36 (17 %) | 18/23 |
| 0.75-0.79 | 5/7 | 9/19 (47 %) | 14/16 |
| 0.80-0.84 | 8/11 | 17/28 (61 %) | 25/28 |
| >= 0.85 | 11/16 | 27/36 (75 %) | 28/31 |

Reading: over three genomes the confirmation rate of re-estimate-only rows rises with identity, with the step between 0.70-0.74 (17 %) and 0.75-0.79 (47 %); a cut at 0.75 would keep 19 more rows at about half confirmed, a cut at 0.80 keeps rows confirmed about 2 in 3. At every identity the new rows confirm less often than old rows of the same identity, so identity alone does not make a re-estimated call as trustworthy as a first-pass call. The hedgehog numbers (where 0.80 was chosen) dominate the 0.80+ bins; jerboa + mouse alone: 0.75-0.79 7/11, 0.80-0.84 10/16, >= 0.85 12/17.

#### Fourth genome: human T2T-CHM13v2.0 (UCSC hs1), 2026-12-12 (`xrep2_tests/human_test.sh`, Monsoon job 34719263, monsoon:/scratch/sk4386/xrep2d_human/run_34719263.log; genome monsoon:/scratch/sk4386/alu_audit/data/hs1.fa)
Owner 2026-12-12: keep `-I 0.80` as the default. `-I 0` == xrep2c (cmp). Tandem bp: xrep2 202,231,565; xrep2c 202,355,617; xrep2d 202,263,740; rows of period >= 400: 353 / 382 / 349. Wall time 25.6 / 27.0 / 27.7 s.
New rows vs xrep2: xrep2c 43 (11 TRF-confirmed); xrep2d keeps 10 (7 confirmed, 70 %); dropped 33 (4 confirmed); control old p >= 400 rows 6/18 (33 %). xrep2c new rows by identity: < 0.70 2/31; 0.70-0.74 1/1; 0.75-0.79 1/1; 0.80-0.84 2/4; >= 0.85 5/6.

Pooled over hedgehog, jerboa, mouse and human (xrep2c new rows, confirmed / all; old-row control in brackets): < 0.70 11/151 (5/37); 0.70-0.74 7/37 (18/23); 0.75-0.79 10/20 (14/17); 0.80-0.84 19/32 (28/33); >= 0.85 32/42 (31/35). xrep2d over the four genomes: kept 68 new rows, 47 confirmed (69 %); dropped 214, 32 confirmed (15 %).
Human has few period >= 400 rows: centromeric alpha-satellite is called at its monomer period, and higher-order units above 2 kb are beyond the default `-d`.

#### xrep2d becomes the default xrep2 (owner 2026-12-12: "make xrep2d the default xrep2")
- Repository: `xrep2.c` = former `xrep2d.c` (header updated; usage text now lists `-I`); former `xrep2.c` kept as `xrep2_orig.c`; `xrep2c.c`, `xrep2b.c` kept for the record. Test scripts dated 2026-12-12 that name `xrep2d.c` refer to this file.
- therioserver:/home/toki/tmp/xrep2/xrep2 rebuilt from it (old binary kept as `xrep2_orig` in the same folder); output == the tested xrep2d binary on the planted toy (cmp). `xrep_trf.sh` uses this path by default.
- monsoon:/scratch/sk4386/xrep_amp/xrep2 rebuilt the same way (old binary `xrep2_orig`, old source `xrep2_orig.c`); output == the tested xrep2d binary on the first 3 Mb of CHM13 (cmp).
- What changes for users: only tandem rows of period >= 400 (on the four test genomes 4-60 rows per genome more or fewer, tandem bp within +0.1 %); the k-mer (`disp`) mask and all shorter-period rows are as before. Results made earlier with the old binary are not rerun.
