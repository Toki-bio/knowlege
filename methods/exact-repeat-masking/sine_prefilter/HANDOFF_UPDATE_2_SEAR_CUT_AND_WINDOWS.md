# Update 2 for ChatGPT and Qwen: shorter windows, the score cut, and why the cut moves (2026-12-13)

This follows `HANDOFF_FAST_SINE_SEARCH_FOR_REVIEWERS.md` and `HANDOFF_UPDATE_1_FAST_SINE_SEARCH.md` (same folder) and your
replies to them. In update 1 nothing was both faster and lossless, except shorter windows. Since then we tested shorter
windows inside the real search program (`sear`). That led to two problems with how sear sets its score cut, which we
then measured and partly fixed. **Section 5 asks for your view on the remaining questions. Please answer them before
reading section 6.**

Folder: https://github.com/Toki-bio/knowlege/tree/main/methods/exact-repeat-masking/sine_prefilter
Full record with every number: `docs/WINDOW_SIZE.md` in the SINEderella repository, branch `sear-window-size`
(https://github.com/Toki-bio/SINEderella/blob/sear-window-size/docs/WINDOW_SIZE.md).

## 1. What sear does (enough to follow this update)

- **Windows:** the genome is cut into 3,000-bp windows that start every 2,000 bp (1,000-bp overlap). They are dealt
  round-robin into 20 parts.
- **Search:** each SINE consensus is searched against each part with
  `ssearch36 -g -3 -Q -n -z 3 -E 1e-6 -w 95 -W 70 -m 8C` (scores +5/-4, gap open -12, extend -3).
- **Per-query cut:**
  1. Shuffle the bases of 2,000 windows of part 1 (fixed seed).
  2. Search the query against them and take the best score per shuffled window.
  3. Fit a Gumbel curve through the 80 % and 95 % points of those scores (the windows ssearch36 does not report lie
     below them).
  4. Set the cut where 2 shuffled windows per part are expected: cut = mu + beta ln(N_part / 2).
- **Filters after the cut:** identity >= 65 %, and one window must hold >= 80 % of the query length. Overlapping hits are
  merged into loci.
- **Test data:** hedgehog *Erinaceus europaeus* mEriEur2.1 (public), chromosome NC_080169.1 (127 Mb), the 8 SINE
  consensuses of one run (142-349 bp; names e1-1 ... e2-4long). About 76,000 loci on the chromosome.

## 2. Shorter windows in the real sear

| layout | time, 8 queries | loci of the 3-kb run kept | note |
|---|---|---|---|
| 3 kb, 1-kb overlap (now) | about 270 s | – | |
| 1 kb, 400-bp overlap | 1.64x faster | 99.99 % (cut held equal) | whole genome: 99.94 % |
| 1 kb, 300-bp overlap | 1.9x faster (plain ssearch36 test, update 1) | 114 loci lost | overlap shorter than the longest query (349 bp) |
| 1 kb, 500-bp overlap | no gain (plain ssearch36 test, update 1) | nothing lost | windows add up to 2x the genome |

- **The overlap depends on query length** (corrected after the reviews, 2026-12-13). A copy is accepted only if one window
  holds a hit of >= 80 % of the query length. A copy of genomic span s needs an overlap of at least 1.6 L - s: 0.6 L for a
  full-length copy, 0.8 L for the shortest accepted one (s = 0.8 L). The first version said the overlap must exceed L, which
  is conservative. sear still warns when a query is longer than the overlap. We have not tested queries longer than 349 bp
  with 1-kb windows.
- **Correction to update 1:** there, plain ssearch36 with 1-kb windows found 1,824 extra loci, and we blamed ssearch36's
  `repeat_thresh` gate. In the real sear, with the cut held equal, 1-kb windows add only 21 loci. A looser `e_cut_r` in
  3-kb windows recovers none. So that explanation does not hold for sear.
- **Why shorter is faster:** 93 % of ssearch36's time is re-aligning each hit over its whole window (update 1).

## 3. The losses come from ties at a bit-score cut; a raw-score cut removes them

- **Cause:** with `-z 3`, ssearch36's bit score of the same alignment shifts by about 0.1 bit with window length. For
  example, SW score 145 is 69.8 bits in a 3-kb window and 69.7 in a 1-kb window. The cut is printed to 0.1 bit, so hits
  exactly at the cut flip.
  - On the whole genome, 2,594 of the 2,631 loci lost for e1-1 sit exactly at its cut.
  - The same happens in the shorter last window of every contig.
- **Rounding the cut up to a whole bit:** 99.995 % of the 3-kb loci are then also found with 1-kb windows, but the higher cut itself drops 0.28 % of all loci (5,184 merged loci on the whole genome).
- **Cut on the raw Smith-Waterman score instead** (option `SEAR_CUT_SCORE=raw`):
  - ssearch36 36.3.8g prints no raw score (`-m 8CBr` adds nothing). sear recomputes it from the BTOP string (`-m 8CB`):
    5 x matches - 4 x mismatches - (12 + 3 x gap length) per gap.
  - It equals ssearch36's own SW score (`-m 9c`) for 1,050 of 1,050 HSPs, 797 of them gapped.
  - Chromosome: all main loci are kept. e1-1 gains 523 hits, because its raw fit lands one raw step (0.46 bit) lower
    than its bit fit.
  - 3-kb against 1-kb windows: 99.993 % of loci kept.
  - Cost, 3 repeated runs: 1.26x wall time at 3 kb (272 to 342 s) and 1.37x at 1 kb (202 to 277 s), but CPU only +2-4 %.
    So the extra is single-threaded: the awk that scores every hit line.
  - Running now: score only hits within 3 bits of the cut and decide the rest by bit score. It passed the small toy
    test; the check that the chromosome output is identical is still running.

## 4. The per-query cut is not reproducible

**Tests on the chromosome:**
- **Null genomes:**

  | null genome | windows >= cut, 8 queries pooled | predicted | loci passing every filter |
  |---|---|---|---|
  | shuffled in 3-kb blocks (control) | 451 | 318 | 18 |
  | reversed, not complemented | 151,246 | 318 | 231 (51 where real copies lie) |

  So on sequence of real composition the cut alone lets through far more than its fit predicts; the identity and length
  filters do the work.
- **Planted copies** (1,978 of e1-1 and of e2-1, with indels and 20 % 5'-truncated): 100 % found up to 25 % divergence,
  97-99 % at 25-35 %, 66-76 % at 35-40 %. Most misses at 35-40 % come from the 65 % identity filter, by design.
- **File order:** writing the chromosome in 5 pieces in 4 orders moves the cut by up to 3.6 bits. e1-1 loci change by
  13.5 %.

**Cut rules compared** (raw score, 8 queries, 8 replicates each: 4 file orders at seed 1 plus 4 more shuffle seeds):

| rule | mean cut range, bits | worst loci change (e1-1) |
|---|---|---|
| current: 80/95 % fit on 2,000 windows of part 1 | 3.75 | 15.2 % |
| same fit, 2,000 windows spread over the genome | 3.02 | 9.1 % |
| same fit, 10,000 spread windows | 2.46 | 15.2 % |
| least squares through the top 20 %, 10,000 spread windows | **1.66** | **2.1 %** |
| maximum likelihood (top 20 % observed, the rest counted below), 10,000 spread windows | 2.19 | 7.7 % |
| fixed E <= 1e-10 (no sample) | 0 | finds 15-27 % fewer loci of the e1 queries |

- **Why the current fit jumps:** with N_part = 3,184 the formula reduces to cut = q80 + 3.99 x (q95 - q80). Raw scores
  are whole numbers, so q95 moving by one moves the cut by 4 (about 1.8 bits). Every observed e1-1 cut is 120.9 plus
  such steps.
- **But it is not only the estimator:** on simulated Gumbel data with 2,000 windows, every fit spreads 4-7 raw units
  from sampling alone. With 10,000 windows the least-squares fit spreads 1.5 raw, the 80/95 % fit 3.9.
- **Controls:**
  - The re-implementation of the current fit reproduces all 288 replicate cuts.
  - The planted recall is the same under every rule, so it cannot rank the rules.
- **Decision (owner):** sear's default becomes the least-squares fit on 10,000 spread windows. The check on the chromosome
  is running.

## 5. Questions

1. **The null.** The cut is fitted on windows whose bases are shuffled uniformly. Real genomic sequence (the reversed
   genome) exceeds it by about 475x in windows (151,246 against 318). Should the null keep local composition instead? Note that a 20-bp block
   shuffle keeps so much of the copies that 98 % of what it accepts sits on real copies. Or should the cut be dropped in
   favour of the identity and length filters, which do the real work?
2. **The fit.** Is least squares on the Gumbel scale over the top 20 % a sound estimator here? Or is there a better one
   for whole-number scores with the low tail unreported (a censored likelihood that treats the scores as discrete, a
   generalised extreme value fit)? About 1.7 bits of spread remains. What is the right target: a fixed spread in bits, or
   a fixed share of loci?
3. **Window overlap.** The overlap has to be at least about 0.8 x the query length because of the >= 80 % rule. Is there a layout that
   decouples the two, for example joining hits across adjacent windows before the length rule, so that short windows
   work for long queries?
4. **Raw score cost.** Is there a cheaper exact way to get the raw SW score from `-m 8C` columns? Matches from identity x
   length, mismatches and gap opens are printed, but total gap length is not.
5. **Old copies.** Beyond about 35 % divergence the 65 % identity filter decides. Is a fixed identity floor the right
   design for old SINE families, or should it scale with the family's age?

## 6. What we already think (read after answering)

- Q1: we lean to keeping the shuffled null for the cut and relying on the filters. A composition-keeping null would put
  the cut inside the real copies.
- Q4: the formula would be 5M - 4X - 12 x opens - 3 x (alignment length - M - X), if the printed identity is M divided
  by the alignment length. We have not checked that against BTOP.
- Q3 and Q5: no tests yet.
