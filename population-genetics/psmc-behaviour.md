---
title: How PSMC behaves - what is in the genome, what PSMC draws
type: reference
---

> Type: reference

# How PSMC behaves: we see this in the genome, PSMC gives that

PSMC (pairwise sequentially Markovian coalescent, Li & Durbin 2011, [doi:10.1038/nature10231](https://doi.org/10.1038/nature10231))
reads one diploid genome as a string of 100-bp windows, "differs" (heterozygous) or "same".

**The key sentence:** a recent common ancestor shows up as a long stretch with almost no differences between the two
copies. Scattered false heterozygotes from misplaced reads cut such stretches apart.

The logic in two steps: (1) each stretch of the genome is dated: long and quiet = recent ancestor, short and dense
in differences = old ancestor; (2) each time period is then sized: many stretches dated to it = few possible
ancestors = **small** population; few stretches = **large** population. PSMC has no category for "error": everything
in the string is explained as history.

| We see in the data | PSMC takes it as | PSMC draws |
|---|---|---|
| Many long stretches with almost no differences | many recent common ancestors | small population recently |
| Hardly any long quiet stretches | hardly any recent common ancestors | large population recently |
| Scattered false heterozygotes cutting the long stretches (misplaced reads, sequencing or calling errors) | the recent ancestors are gone | recent part shoots up; in Li & Durbin's test the whole curve also moved older and higher |
| True heterozygotes missed (low depth) | fewer mutations, so younger ancestors | curve moves towards the present and smaller |
| Dense patches of differences from collapsed repeats or duplications | a group of very old ancestors | oldest part rises |
| Very long identical runs (inbreeding) | many very recent ancestors | small recent population (true about the runs, not about the species' numbers) |
| Long stretches broken or hidden (short scaffolds, masked gaps) | recent ancestors poorly seen | recent part unreliable |
| Almost no stretch dated to a period | nothing to measure the rate from | any value, including absurdly large |
| Population split into parts that later rejoined | copies in different parts cannot meet | a hump with no change in numbers |

## Why the wild values are so large

Size in a period is the inverse of the rate at which the two copies find a common ancestor in it. With (almost) no
stretches dated there the rate is near zero and the size is unbounded. Nothing smooths or penalises it, and the plot
draws it like any other point. The `.psmc` output records the support: on each `RS` line the fifth column after `RS`
is the number of recombinations (about: stretches) expected in that interval (`aux.c`). The PSMC README asks for at
least about 10 per parameter. **Before reading any curve, drop the steps below that.** This removes unsupported
spikes, not biased input.

## One observed case (talpid moles and desmans, public reads, 2026-12)

| *Scalopus aquaticus* comparison | Support in youngest steps | Largest relative size |
|---|---|---|
| *Scalopus* reads on *Galemys pyrenaicus* assembly | 0.002-0.1 | 1,300,000 |
| *Galemys* reads on *Scalopus* assembly | 8-10 | 260 |
| *Scalopus* reads on its own assembly | at least 126 in every step | 23 |

Heterozygous 100-bp windows: 3.1 % on the own assembly, 4.1 % on *Galemys* (with 24 % of windows masked). A large
hump remains on the own assembly, so a distant reference alone does not explain it; whether it comes from the depth
filtering is being tested.

A trap found on the way: `bcftools filter -s NAME` only writes a label into the FILTER column, and
`vcfutils.pl vcf2fq` (samtools 0.1.19) never reads that column. Depth limits must be given to `vcf2fq` (`-d`, `-D`);
without them it uses depth >= 3 and no maximum.

## Sources

- Li & Durbin 2011, supplement 1.2 (10 % random false or missing heterozygotes) and 1.3 (dense patches); quoted in
  [Published tests of PSMC, MSMC and SMC++](../psmc-msmc-tests/), which also covers structure (Mazet et al. 2016)
  and short scaffolds.
- "Adding FP also breaks long recent segments and decreases the number of recent recombinations, which has a similar
  effect to increased recent population sizes." (Li & Durbin, supplement 1.2)

**Interactive toy** (flat true history, damage the data and watch the curve): <https://toki-bio.github.io/zooinformatics_course/lessons/04-demography/#s03-br-h>

## A hump on the animal's own assembly: what was tried (*Scalopus aquaticus*, 2026-12)

| Change to the input | Effect on the hump |
|---|---|
| Stricter depth filter, duplicates marked, mapping quality 30 | none |
| Repeats masked | lower peak, but random masking of the same size lowers it as much |
| Heterozygote-free stretches of 100 kb or more hidden (12 % of windows) | none; only the youngest step rises (control: same blocks hidden at random) |
| Three `-p` patterns | none |

- Masking part of each window with `seqtk seq -M` leaves windows "called" with fewer sites, so fewer contain a heterozygote and
  the whole curve shrinks. Always compare with a random mask of the same size.
- A hump that survives all of this is in the data. One genome cannot tell growth and crash from population subdivision.

## The time ceiling `-t` (*Galemys pyrenaicus*, one animal with very few heterozygotes, 2026-12)

`-t` (default 15) is the oldest time in units of 2N0, and N0 comes from the heterozygosity of the same genome. With 0.21 % of windows heterozygous
(N0 about 1,900) the default ceiling ends at about 116,000 years (g = 2): every older coalescence is piled into the last step, which then
shows a spike (328,000) with fewer than 10 expected recombinations in the steps before it. Rerun with `-t 100` and `-t 400`:

| ceiling | what the curve shows |
|---|---|
| 15 | small sizes up to about 55,000 years, then one spike |
| 100 | small sizes to about 100,000 years, hump at 260,000, peak 292,000 |
| 400 | same shape, hump at 360,000, peak 712,000 |

- Position of the hump agrees, its height does not, so only the position can be read.
- Check the time of the last step (`RS` rows) before reading any low-heterozygosity genome, and rerun with a higher `-t`.

