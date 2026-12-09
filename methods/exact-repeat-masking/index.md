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
