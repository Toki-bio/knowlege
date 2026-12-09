---
title: "trf: Alternatives to TRF, and pre-masking long short-period arrays"
type: reference
generated: true
---

> Part of the [trf](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/trf/references/alternatives.md)

{% raw %}
# Alternatives to TRF, and pre-masking long short-period arrays

> Type: reference with marked `notes`. Survey of 2026-12-10. "Opened by me" = I fetched the page
> and found the quoted sentence myself. "Survey agent" = opened and quoted by a sub-agent in the same
> session (its notes: session scratchpad `trf_alternatives_found.md`); not re-checked by me.
> The need being judged: satpipe (CLsat) keeps TRF arrays with **period >= 80 bp**, up to 2,000 bp,
> and needs coordinates, period and a consensus unit.

## Summary table

| Tool | Periods it reports | Speed evidence | Verdict for satpipe | Source |
|---|---|---|---|---|
| **TRF + issue #37 patch** | 1-2000 (unchanged) | real CLsat1 windows: see why-trf-stalls.md | **first choice**: same output where tested, removes the stall | github.com/Benson-Genomics-Lab/TRF/issues/37 (opened by me) |
| ULTRA (Olson & Wheeler) | default max 100; `-p` raises it. README: "# max period of 2000 -- this will be slow" (opened by me) | ULTRA paper Table 3, T2T 3.2 Gb at period 500: 7.17 h wall on 16 threads, 3.7 GB (survey agent) | replacement possible for coordinates/period, slow at 2000; no consensus-unit check done | github.com/TravisWheelerLab/ULTRA ; doi 10.1093/bioadv/vbae149 |
| TRASH (Wlodzimierz et al.) | monomers up to `--win` (README default 1000; paper 1500) | CHM13 "11 h and 24 min" on 88 cores, 82 GB (survey agent) | replacement candidate for satellites (monomer coordinates, consensus, HOR tables); needs `--win` >= 2000; slow | github.com/vlothec/TRASH ; doi 10.1093/bioinformatics/btad308 |
| TRASH_2 | `-m` max 1000 default | none published | early development | github.com/vlothec/TRASH_2 |
| SRF (Li) | k-mer assembly of satellite units; README: "it tends to find HORs instead of the minimal repeat unit" (opened by me) | "This step usually takes a couple of minutes" (opened by me) | not a TRF replacement (no array coordinates without a mapping step; HORs) | github.com/lh3/srf |
| longdust (Li & Li) | coordinates of long low-complexity / tandem regions, **no period** | README: "longdust ran for 63 minutes. TANTAN is faster at ~35 min; SDUST was the fastest at 4 minutes only" on T2T; "TRF took nearly 13" h (opened by me) | **pre-mask** candidate (finds the arrays, not their units) | github.com/lh3/longdust ; arXiv 2509.07357 |
| tantan (Frith) | `-w` max period; `-f4` gives start, end, unit length, copies, unit (survey agent) | T2T at -w500: 0.56 h, 1.3 GB (ULTRA paper, survey agent) | **pre-mask** of short-period arrays (fast); writes lowercase, so convert to N before TRF (see pitfalls) | gitlab.com/mcfrith/tantan |
| pytrf | exact SSRs; generic repeats "maximum motif length of 100 bp" (survey agent) | T2T at 500: 2.64 CPU-h (longdust paper, survey agent) | pre-mask of exact SSRs only | github.com/lmdu/pytrf ; doi 10.1186/s12859-025-06168-3 |
| TideHunter | `-P` max period 10K; built for concatemeric long reads | none for genomes | not for assemblies | github.com/Xinglab/TideHunter ; doi 10.1093/bioinformatics/btz376 |
| TRAL | annotation/refinement library (cpHMM) around other detectors | none | not a scanner | github.com/acg-team/tral |
| mreps | all periods, resolution parameter for fuzzy repeats (abstract; full text not opened) | not read | not evaluated | doi 10.1093/nar/gkg617 |
| FasTAN (Myers) | "intervals ... that contain a tandem array with an estimate of the unit size" (survey agent) | none stated | candidate, untested; v0.9 2026 | github.com/thegenemyers/FASTAN |
| satellome | pipeline on FasTAN; TRF optional | none | candidate, untested | github.com/aglabx/satellome |
| AniAnn's | base repeat length, HOR multiplicity, mask; no consensus | HG002 chr21 CPU: longdust 3:04, AniAnn's 5:31, TRF 16:59, TRASH2 47:26 (survey agent) | coordinates + period, no unit | github.com/marbl/anianns ; doi 10.1093/bioinformatics/btag581 |
| RepeatMasker | runs TRF itself, only for short periods (young repeats `2 7 7 80 10 50 10`, old `2 3 5 75 20 33 7`, survey agent) | issue #37 was found through RepeatMasker runs | shows the TRF authors' main user limits it to period <= 10 | repeatmasker.org |

Not opened: NTRprism, HiCAT, dna-brnn, ModDotPlot, StainedGlass, RepeatOBserver (survey agent could not reach them).

## TRF slowness reports (Benson-Genomics-Lab/TRF issues)

- #37 (rmhubley, 2026-10-02, opened by me): the mechanism and patch; see why-trf-stalls.md.
- #25 (survey agent): 470 Mb sequence ran > 38 days; maintainer: "This may be due to a very long repeat
  in the input sequence", suggested `-l 6`; another user: `-l` made no difference; workaround "split it into
  1 Mbp chunks". `notes`: `-l` is not parsed as written (pitfalls.md), which fits "no difference".
- longdust paper (opened by me): "Notably, TRF would not finish in days with the default option -l." /
  "With -l30, TRF could run in 11 hours using 17.82GB memory at the peak." / gorilla: "It did not finish in
  a week with option “-l20”."

## `notes`: what fits satpipe

1. Nothing found replaces TRF's combination of period 80-2000 + coordinates + consensus at TRF's speed.
   ULTRA and TRASH come closest and are slower on whole genomes by the published numbers.
2. The cheapest real fix is the #37 patch (one function, `distanceseen_end`), applied to the TRF that
   satpipe runs, with satpipe's own identity test (published catalogue reproduced) before adoption.
3. Pre-masking short-period arrays (tantan / longdust -> hard N) does not address the measured stall,
   which was in a **146 bp** CLsat1 array, i.e. in the very arrays satpipe wants. It only helps if
   short-period arrays cause separate slowness (the 843 kb (TAA)n tail is untested here).
{% endraw %}
