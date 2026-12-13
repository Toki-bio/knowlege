# GLM's reading of update 2 (2026-12-13)

GLM (glm-5.3, read-only through `glm.js`) read `HANDOFF_UPDATE_2_SEAR_CUT_AND_WINDOWS.md` with section 6 removed, so it
answered before seeing our own views. Owner 2026-12-13: "see if glm is back and let it read it too". Two tasks, at most 3
questions each. Raw outputs: `C:\work\glm-harness\out\sear-review-1.json`, `sear-review-2.json` (local, not in this repo).
Each point below was checked against the handoff; the check is given after the arrow.

## Task 1: questions 1-3 and internal consistency (answer given as a one-paragraph note)

- **Q1, the null:** keep the uniform-shuffle cut as a prefilter. Deciding test: a 50-bp block shuffle of the reversed
  chromosome; it expects about 318 windows above the cut against tens of thousands.
  -> An opinion. The expected result is not derived, and the 20-bp block shuffle in the handoff already kept so much
  copy structure that 98 % of what it accepted sat on real copies. Untested.
- **Q2, the fit:** least squares on the Gumbel scale is not sound for discrete, censored scores. It proposes a censored
  likelihood that treats the scores as discrete, or a generalised extreme value (GEV) fit. The target should be a spread
  in bits, not a share of loci.
  -> An opinion; it gives no numbers. Our censored maximum-likelihood fit (continuous scores) spread more than least
  squares on the chromosome: 2.19 against 1.66 bits. A discrete censored likelihood is untested.
- **Q3, overlap:** join HSPs across adjacent windows before the >= 80 % length rule. Risk: two short fragments joined
  into a false full-length copy.
  -> A reasonable design. Untested.
- **Inconsistency flagged:** "99.995 % kept" against "0.28 % lost" in section 3.
  -> The two numbers are different comparisons, but the sentence was ambiguous. It has been reworded in the handoff:
  99.995 % = 3-kb loci also found with 1-kb windows; 0.28 % = loci that the higher cut itself drops.

## Task 2: questions 4-5 and the timing claim

- **Q4, raw score from -m 8C:** M = round(identity x length / 100), gap length = length - M - mismatches, score =
  5M - 4 x mismatches - 12 x gap opens - 3 x gap length. This is exact only if identity counts gap columns in its
  denominator and is printed with enough digits.
  -> The same formula as our section 6. ssearch36 prints identity with 2 decimals, which gives exact M for alignments up
  to about 400 bp. Whether its identity counts gap columns in the denominator is not checked; GLM's own example for the
  failure case is garbled. Testable against BTOP on the existing toy.
- **Q5, the identity floor:** the fixed 65 % floor is what loses copies at 35-40 % divergence. Test: rerun the planted
  sets at 35-50 % divergence with floors of 55, 60 and 65 %, and count planted recall and new loci on the reversed genome.
  -> Matches the planted-copy results in section 4. It is a clear, cheap test. Not run.
- **Timing (1.26-1.37x wall, +2-4 % CPU):** a single-threaded awk fits these numbers. Another cause would give the same
  numbers: pipe or disk stalls on the much longer `-m 8CB` lines with BTOP strings. The near-cut scoring run tells them
  apart: if the wall-time gap stays, the cause is I/O.
  -> A valid alternative that we had not named. The near-cut run (scoring only hits within 3 bits of the cut) is running
  and will decide it.
