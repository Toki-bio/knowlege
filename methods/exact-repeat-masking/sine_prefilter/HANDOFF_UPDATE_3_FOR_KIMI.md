# Update 3 for Kimi (and any other reviewer): sear's score cut, raw scoring and the identity filter (2026-12-13)

You have not seen the earlier rounds. This page is self-contained. Earlier pages in the same folder, if you want them:
`HANDOFF_UPDATE_2_SEAR_CUT_AND_WINDOWS.md` (the previous round) and `REVIEW_CHATGPT_QWEN_UPDATE_2.md` (what the other
reviewers said and what we tested from it).

Folder: https://github.com/Toki-bio/knowlege/tree/main/methods/exact-repeat-masking/sine_prefilter
Full record with every number: https://github.com/Toki-bio/SINEderella/blob/sear-window-size/docs/WINDOW_SIZE.md
Code: https://github.com/Toki-bio/SINEderella/blob/sear-window-size/sear and `tools/shuffle_cut.py` in the same branch.

**Please answer section 4 before reading section 5.** Mark each claim [SOURCE] with a link or file/line, or [INFER].

## 1. What sear does

`sear` finds copies of a short sequence (a SINE consensus, 140-350 bp) in a genome.
- **Windows:** the genome is cut into 3,000-bp windows that start every 2,000 bp (1,000-bp overlap), dealt round-robin
  into 20 parts.
- **Search:** each part is searched with `ssearch36 -g -3 -Q -n -z 3 -E 1e-6 -w 95 -W 70 -m 8C` (FASTA36 36.3.8g;
  scores +5/-4, gap open -12, gap extend -3).
- **Per-query score cut:** the bases of a sample of windows are shuffled (fixed seed), the query is searched against
  them, a Gumbel curve is fitted to the best score per shuffled window, and the cut is the score that 2 shuffled windows
  of one part are expected to reach: cut = mu + beta ln(n_part / 2).
- **Filters on each hit:** score >= cut; identity >= 65 %; genomic span of the hit >= 0.8 L (L = query length).
  Hits are merged per window (`bedtools merge -s`), then mapped back to genome coordinates and merged again.
- Test data: the public hedgehog genome *Erinaceus europaeus* mEriEur2.1, chromosome NC_080169.1 (127.4 Mb), 8 queries.

## 2. Facts established (each checked by a direct test, most of them twice)

1. **Bit scores move with window length.** With `-z 3` the same alignment gets about 0.1 bit more in a 3-kb window than
   in a 1-kb window. Hits sitting exactly on a bit-score cut flip between window sizes.
2. **A cut on the raw Smith-Waterman score removes that.** sear recomputes the raw score from the BTOP string
   (5 M - 4 X - sum over gaps of (12 + 3 g)); it equals ssearch36's own score in 1,050 of 1,050 toy hits. With 3-kb
   windows the raw cut and the bit cut give the same loci; between 1-kb and 3-kb windows agreement rises from 99.915 % to
   99.993 % of loci. Bits = 0.4588 raw + about 3.1-3.3 (per query).
3. **Raw scoring costs serial time; scoring only near the cut removes most of it.** Full raw mode: wall time +26 % at
   3 kb (CPU +2 %). New option: hits more than 3 bits above or below the cut (converted with a line fitted on the
   shuffled hits) are decided by their bit score; only hits inside the band get the raw score. Output identical to full
   raw scoring in 8 of 8 runs; time 279 s against 272 s in bits mode in 2 of 3 rounds (round 1 took 344 s, unexplained).
4. **The band is safe:** on 9,096 windows cut to random lengths 60-3,000 bp, the largest |bits - (0.4588 raw + b)| is
   0.12 bit for windows >= 300 bp and 0.52 bit for windows of 60-299 bp, against a band of 3 bits.
5. **The per-query cut is not reproducible.** Over 8 replicates (4 window orders, 5 seeds) the cut moves by 2.3-6.0
   bits; the e1 queries change their locus count by up to 15 %. Two causes: the old fit uses two single sorted scores
   (cut = q80 + 3.99 (q95 - q80) with these numbers, and raw scores are whole numbers, so one step in q95 moves the cut
   4 units), and the sampling noise of 2,000 windows.
6. **A least-squares Gumbel fit on the top 20 % of 10,000 windows spread over the genome halves the cut's range**
   (mean 3.75 -> 1.66 bits; worst locus change 15 % -> 4 %). It is implemented; its chromosome test is running.
   An independent recheck found it unbiased on simulated Gumbel scores, but **more sensitive to contamination**: with
   1 % of shuffled windows scoring 30 units too high, its cut rises by 7.3 against 4.8 for the old fit.
7. **Overlap geometry:** a copy of genomic span s lies with >= 0.8 L in one window if the overlap O >= 1.6 L - s; a copy
   with s <= O always lies whole in one window. With O = 1,000 nothing is lost for queries up to about 1,250 bp.
8. **The identity filter ignores gaps.** ssearch36 36.3.8g prints identity = 100 M / (M + X) and alignment length =
   M + X + G (toy: 6-bp deletion, 4 mismatches: 96.49 % = 110/114, length 120). The newer source 36.3.8j1 prints
   M / (M + X + G) unless `-G` is given, so the filter depends on the ssearch36 version. On e1-1, 9,215 of 14,618 loci
   score below 1.48 L raw, the score of a gap-free alignment at 65 % identity over 0.8 L (the shortest accepted); they
   pass the identity filter because their gaps are not counted. Each locus rests on one hit that passes both filters itself (no mixing in the merge).

## 3. Running now

- Chromosome test of the new cut (least squares, 10,000 spread windows) against the old one: cut ranges, locus changes,
  time.
- Identity counted with gap columns (M / (M + X + G)) instead of without: how many loci change per query.

## 4. Questions

1. **Robust cut.** Given fact 6, which estimator would you use for the upper tail of best-score-per-shuffled-window
   scores: least squares on the top fraction, discrete (whole-number) Gumbel maximum likelihood with censoring,
   L-moments, a trimmed or Winsorised fit, the median of several fits, or Pearson's own approach inside FASTA36 (`-z`
   options; how does ssearch36 itself guard against outliers in its fit)? What contamination should we expect in
   shuffled DNA windows (low-complexity runs survive base shuffling? N runs?), and how would you test for it?
2. **Identity gate.** Is a 65 % identity gate that ignores gap columns a sensible acceptance rule for old SINE copies,
   next to a score cut? What do RepeatMasker and other annotation tools use (Kimura divergence with CpG correction,
   score-only, length-normalised score)? If the gate counted gaps, what would you expect to lose: real old copies or
   false loci?
3. **Artefacts we may not be looking for.** In an earlier project an outside reviewer suggested looking at technical
   sequence at read ends, which turned out to be the cause. In this setup, what technical features of the genome or of
   the tools could bias the cut or the copy list without showing in our tests: soft-masked (lowercase) sequence, N runs
   and assembly gaps inside windows, very short windows at sequence ends, window order, threads, ssearch36's limit on
   reported hits per library sequence, `-Q`, the E-value cap 1e-6 applied before our cut?
4. **Timing anomaly.** Round 1 of the band test took 344 s (as slow as full raw scoring), rounds 2 and 3 took 279 s; the
   machine had a load of about 60 from other users. What would you check to tell machine noise from a real effect?

## 5. What we already think (read after answering)

- Q1: we lean to the least-squares fit for its smoothness on whole-number scores, but fact 6 shows it is not robust.
  A discrete censored likelihood is our second candidate; not yet tested on the chromosome.
- Q2: we expect counting gaps to drop many real old copies of the short e1 queries, because their copies carry indels.
  The running test will give the number; false loci on a reversed genome would be the control.
- Q3: untested: lowercase handling (ssearch36 reads lowercase as normal bases here, we think), N runs in windows.
- Q4: we think machine noise, but have no per-process timing.
