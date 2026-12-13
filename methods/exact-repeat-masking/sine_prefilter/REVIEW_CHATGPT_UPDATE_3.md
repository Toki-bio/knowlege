# ChatGPT's review of update 3, checked against the code and data (2026-12-13)

Review of `HANDOFF_UPDATE_3_FOR_KIMI.md`, pasted by the owner on 2026-12-13. Each point below was checked against the
code (`sear` and `tools/shuffle_cut.py`, branch `sear-window-size`) or tested on chromosome NC_080169.1 of the public
hedgehog genome *Erinaceus europaeus* mEriEur2.1 (therioserver).

## Its first priority, E-value censoring, is refuted

ChatGPT ranked first the risk that `-E 1e-6` censors the scores before sear fits its cut.
- **Calibration:** the search against the shuffled windows has no `-E` at all. It is
  `ssearch36 ... -b "=$SHUF_NS" -d 0 ...` (`sear` lines 547 and 554), so the best hit of every shuffled window is listed.
  Windows without any hit count as the lowest scores (`n = max(nshuf, len(v))`, `shuffle_cut.py` line 79). If fewer than
  30 windows, or fewer than 30 % of them, have a score, sear does not fit a cut.
- **Genome search:** tested on part 1 (3,184 windows, built as sear builds it) for all 8 queries, searched with
  `-E 1`. `/home/toki/tmp/sear_ecap/` is the script folder; the output was printed to the session.
  - E = 1e-6 is reached at 50.5-51.7 bits, below every cut (53.3-68.4 bits). The smallest margin is e2-1: 2.4 bits.
  - 0 hits at or above the cut have E > 1e-6, for every query. So the cap removed nothing on this chromosome.
  - [INFER] On a whole genome, a part has about 20 times more windows. The cut grows by beta ln(20), about 8 bits if beta
    is 2.75 bits. The E cap grows by log2 of the piece size, at most +3 bits, because pieces hold at most 25,000 windows.
    So the margin should grow. This has not been measured on a whole genome.

## Other points

| point | verdict | evidence |
|---|---|---|
| Least squares is not robust; test discrete censored MLE, L-moments, trimmed fits | agreed, open | contamination result in update 3, fact 6 |
| The identity filter depends on the FASTA36 version; sear should compute identity from BTOP | agreed | the gap-identity test now running computes identity from BTOP (`M/(M+X+G)`) |
| Report paired identity, gap-inclusive identity and gap fraction separately; do not switch the gate without a benchmark | agreed | running test; a reversed-genome control is still needed |
| Genomic span is not query coverage | valid, known | the length filter acts on the largest single hit's genomic span (code re-derived by an independent agent) |
| Lowercase sequence | does not apply to this genome | `genome.clean.fa`, NC_080169.1: 0 lowercase bases. Still untested for soft-masked input |
| N runs | valid, open | the chromosome is 0.86 % N (1,093,663 bp). `shuffle()` keeps every character, so the Ns of a gap are scattered through a shuffled window. How ssearch36 scores N, and whether a hit can cross a gap, are untested |
| Hidden cap on hits reported per library sequence | already handled | ssearch36 lists only about 47-50 k library sequences per query. sear splits any part above `SEAR_MAX_SEQS` = 25,000 windows into pieces (`sear` lines 586-602) |
| Window order changes the cut | known | update 2. Name-sorted, coordinate-based sampling is still to be tested |
| Thread count | done 2026-12-13 | 1, 4, 8, 16, 32 threads: 0 of 24 output files differ from a 16-thread run, cuts identical (SINEderella docs/WINDOW_SIZE.md) |
| Very short terminal windows | band safe (0.52 bit at most); calibration effect untested | update 3, fact 4 |
| `-Q` | agreed, not a scoring option | - |
| Timing: measure per stage and per process before calling round 1 noise | agreed, open | - |

## What it adds

- No new finding. Its one high-priority claim (E censoring) is refuted, and its hit-cap concern was already handled
  in the code.
- Useful as a checklist. N handling and thread determinism tested since (no effect found). Still open: a robust estimator,
  reporting of gap fraction, and per-stage timing.
