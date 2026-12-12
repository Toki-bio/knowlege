---
title: TE annotation pipelines read from source - EarlGrey, RepeatModeler2, RepeatMasker, HiTE, AnnoSINE2
type: explanation
---

> Type: explanation (code digest). Written 2026-08-22/23 by an agent run that read the source code of each tool and compared it
> with SINEderella. Moved here 2026-12-12 from `C:\work\alsu\denovo_sine_program\` (not under git, not findable) so it can be found
> and linked. Text unchanged except that a DRAGEN login banner (9 lines) was removed from the top of 12 files.

# TE annotation pipelines read from source

## What is here

Per tool, how it works at the code level (scripts, functions, parameters) and what SINEderella could borrow, plus a second set
of "defensive tricks" (input checks, resume logic, error handling) found in the same code.

| tool | algorithm digest | defensive tricks |
|---|---|---|
| EarlGrey (TEstrainer BEAT curation loop, overlap resolution, `novoMask` = curated + de novo library in one RepeatMasker pass, optional cd-hit-est 80-80 clustering, `genomeSampleSizeMax` logic, checksum resume) | [03_earlgrey_comparison](code_comparison/03_earlgrey_comparison.md) | [09_earlgrey_tricks](defensive_tricks/09_earlgrey_tricks.md) |
| RepeatModeler2 main (round structure, sampling) | [04_repeatmodeler2_main_comparison](code_comparison/04_repeatmodeler2_main_comparison.md) | [09_rm2_tricks](defensive_tricks/09_rm2_tricks.md) |
| RepeatModeler2 Refiner (consensus building) | [05_repeatmodeler2_refiner_comparison](code_comparison/05_repeatmodeler2_refiner_comparison.md) | (in 09_rm2_tricks) |
| RepeatModeler2 classifier (RepeatClassifier, blastx to TE proteins) | [06_repeatmodeler2_classifier_comparison](code_comparison/06_repeatmodeler2_classifier_comparison.md) | |
| RepeatMasker main (staged search, speed modes, result filters) | [07_repeatmasker_main_comparison](code_comparison/07_repeatmasker_main_comparison.md) | [09_rmasker_tricks](defensive_tricks/09_rmasker_tricks.md) |
| RepeatMasker ProcessRepeats (overlap adjudication, fragment joining) | [08_repeatmasker_process_comparison](code_comparison/08_repeatmasker_process_comparison.md) | |
| HiTE | [02_hite_comparison](code_comparison/02_hite_comparison.md) | [09_hite_tricks](defensive_tricks/09_hite_tricks.md) |
| AnnoSINE2 | [01_annosine2_comparison](code_comparison/01_annosine2_comparison.md) | [09_annosine_tricks](defensive_tricks/09_annosine_tricks.md) |
| SINEderella (the reference point) | [00_sinederella_primer](code_comparison/00_sinederella_primer.md) | |
| owner-flagged ideas | [USER_FLAGGED_IDEAS](code_comparison/USER_FLAGGED_IDEAS.md) | |

## Known damage

The banner was written over the beginning of five files, so they start mid-sentence: `00_sinederella_primer`,
`02_hite_comparison` (section 1 lost), `06_repeatmodeler2_classifier_comparison`, `07_repeatmasker_main_comparison`,
`USER_FLAGGED_IDEAS`. The full originals may still exist on DRAGEN under `/staging/tmp/sine_tool_comparison/` (the path named in
the primer); not checked (DRAGEN unreachable 2026-12-12). Summaries of the same work: the HTML reports in
`C:\work\alsu\denovo_sine_program\reports\` (02_borrowed_ideas_report.html) and the private pages "Borrowed Ideas for SINEderella"
and "Defensive Tricks Catalog" (claude.ai artifacts, 2026-08-22/23); the triage that came out of it is `docs/BORROWED_TRIAGE.md` in
the SINEderella repo.

## Not covered

EDTA: no code or literature digest of EDTA was found on this PC, in the Toki-bio GitHub repos (code search), or in the
therioserver and Monsoon home folders (searched 2026-12-12). Related pages: [exact repeats and xrep2](../exact-repeat-masking/),
[sensitive search for diverged repeats](../sensitive-search-for-diverged-repeats-landscape.md) (item 7: all these pipelines
collect copies with rmblastn).
