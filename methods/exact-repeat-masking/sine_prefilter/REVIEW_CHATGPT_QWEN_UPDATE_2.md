# ChatGPT's and Qwen's reviews of update 2, checked (2026-12-13)

Both answered `HANDOFF_UPDATE_2_SEAR_CUT_AND_WINDOWS.md` (pasted by the owner on 2026-12-13). Below are only their
points that are checkable or new, each followed by the check (->). GLM's reading is in `REVIEW_GLM_UPDATE_2.md`.

## Where both agree

- **The cut is a computational gate, not a significance test.** The identity and length filters do the classifying. Keep
  the uniform-shuffle null; do not fit the cut on a composition-keeping null.
  -> Agrees with our own view and with the null-genome test (reversed genome: 151,246 windows above the cut, 231 loci
  after the filters).
- **Use the raw score as the canonical score**, with exact scoring from BTOP rather than from the identity column.
- **Keep Gumbel, not a generalised extreme value fit:** the extra shape parameter would add cut noise.
- **Next estimator to try:** a discrete Gumbel likelihood, P(S = s) = F(s + 0.5) - F(s - 0.5).
  - ChatGPT: censored, using the count of unreported windows.
  - Qwen: remove the censoring instead, by searching the null windows with a permissive E so that every window reports a
    score. It also suggests L-moments (Hosking 1990, https://doi.org/10.1111/j.2517-6161.1990.tb01775.x) as a cheap,
    robust alternative.
  - -> Not tested. Our censored likelihood treated scores as continuous and spread more than least squares (2.19 against
    1.66 bits).
- **Join hits across windows before the length rule**, with a collinearity guard against fusing neighbouring copies.
  Qwen adds edge-triggered extension: re-align a snippet only around hits that end near a window edge.

## Checked claims

- **ChatGPT, overlap geometry:** a copy of span L is covered >= 0.8 L by one window if the overlap is >= 0.6 L, not >= L.
  -> Correct for a full-length copy. In general a copy of genomic span s needs overlap >= 1.6 L - s. The shortest
  accepted copy (s = 0.8 L) needs 0.8 L, so 279 bp for the 349-bp query. Our statement "the overlap must exceed the
  query length" was conservative, and it is corrected in the handoff and in SINEderella `docs/WINDOW_SIZE.md`. It also
  explains why the 300-bp overlap losses (plain ssearch36 test) were not geometric: earlier tracing found only 6 of 126
  lost loci that could not fit inside one 1-kb window.
- **Qwen, "the cut cannot clip single-hit loci":** an alignment with >= 65 % identity over >= 0.8 L must score at least
  about 1.48 L raw (235 for e1-1, L = 159), far above the cuts (about 121). So the cut should only matter for merged loci,
  and a cut set just below the lowest contributing hit would be lossless.
  -> Refuted on sear's output (chromosome, raw mode, `/home/toki/tmp/sear_rawtime/raw3k_1`):
    - 9,215 of 14,618 accepted e1-1 loci score below 1.48 L, and 5,983 of them still list identity >= 65 % and length
      >= 0.8 L. Example: 72.08 % identity, 157 bp, 63.3 bits (about 131 raw), where an ungapped alignment would score
      about 389.
    - Every query shows the same: e2-3longB 1,975 of 11,552 loci below its floor of 517 raw.
    - **Test 1 (2026-12-13, therioserver `/home/toki/tmp/sear_idtest/idt.sh`):** 298 of these loci (evenly sampled) were
      searched again (+-50 bp, same command, `-m 8CB`). ssearch36's identity column is 100 M / (M + X): it **leaves gap
      columns out** (345 of 345 hits agree with that, 10 with 100 M / alignment length, those 10 being ungapped). The
      length column does include gap columns. Every one of the 298 loci rests on one hit that passes both filters itself;
      none needs hits merged. The passing hits score 92-235 raw (median 143). Example: identity 72.66, length 138, 35
      mismatches, 10 single-base gaps (identity counting gaps would be 67.39).
    - So the merge does not mix hits. The floor fails because the 65 % identity rule ignores gaps: a hit with many gaps
      passes it at a low score. This is a property of sear's filter worth knowing; whether gaps should count is a design
      question for the owner.
    - Either way the cut does clip accepted loci, as the cut-rule comparison already showed (e1-1 loci change up to 15 %
      with the cut).
- **Qwen, "+5/-4 scores are matched to about 65 % identity":** ln(4p) / ln(4(1-p)/3) = -5/4 gives p = 0.65.
  -> Arithmetic checks out: ln 2.6 / ln 0.4667 = 0.956 / -0.762 = -1.25. So the 65 % floor and the scoring agree, and a
  lower floor would also need other scores (for example +4/-3).
- **Qwen, "identity rounding gives errors of +-9 raw" in the formula from the identity column:**
  -> This assumes identity is printed to 0.1 %. ssearch36 prints 2 decimals (for example 89.31), which gives the match
  count exactly for alignments shorter than about 10,000 bp. But test 1 shows the identity leaves gap columns out, so the
  formula M = identity x length is wrong for gapped hits. An exact route from `-m 8C` would be M = X x identity / (100 -
  identity), then G = length - M - X; it fails when X = 0. Not tested; BTOP stays the safe source.
- **Qwen, "the residual 1.66-bit spread is 2-3x the simulated least-squares spread, so composition mixture":**
  -> Possible. Our replicates mix file orders (different windows) with seeds. Untested; a per-GC-bin fit would show it.
- **Qwen, "sample the calibration windows by genomic coordinate, cached, to remove the file-order effect":**
  -> Only if the records are sorted by name first; otherwise the order still enters. Cheap to test with the 4 orders.
- **ChatGPT, extend the raw-score check to N and other ambiguous bases.**
  -> Valid gap in our test. sear's BTOP scorer counts every letter pair as a mismatch (-4), but ssearch36's DNA matrix may
  score N differently. The toy had no N. Untested.
- **ChatGPT, "report reference agreement, planted recall and false loci separately; never substitute one for another."**
  -> Agreed. The 99.99 % figures are reference agreement only.
- **Both: wall time +26-37 % with CPU +2-4 % is serial work.** Qwen proposes scoring inside each part's stream; GLM named
  I/O stalls on the longer `-m 8CB` lines as an alternative cause.
  -> The near-cut scoring run, now running, separates the two.

## Proposed tests collected (none run yet)

1. Done (test 1 above): the identity excludes gap columns; the merge does not mix hits.
2. A per-locus acceptance rule on one hit, against the current max-per-column merge: how many loci change.
3. Discrete Gumbel likelihood, with censoring (ChatGPT) or without censoring (permissive E, Qwen), and L-moments, on the
   saved replicates.
4. Name-sorted, coordinate-sampled calibration windows across the 4 file orders: the range should be 0.
5. Planted copies shifted base by base across one window step (ChatGPT experiment C), at overlaps 200-400 bp.
6. Joining hits across windows, or edge-triggered extension, with 1-kb windows and a 600-bp synthetic query.
7. Identity floor 55/60/65 % (with matched scores) against false loci on the reversed genome and planted recall at
   35-50 %.
8. Raw-score check with N in the alignments.
