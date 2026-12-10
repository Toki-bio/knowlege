---
title: "toga2: Chain input, 2bit, and chains from a Cactus HAL"
type: reference
generated: true
---

> Part of the [toga2](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/toga2/references/chains-and-hal.md)

{% raw %}
# Chain input, 2bit, and chains from a Cactus HAL

> Type: reference (code facts at `942b45c`) + `notes` (marked). External Cactus facts are marked
> **[external]** and come from the Cactus docs (`doc/progressive.md`, master, fetched 2026-12-10).

## What `run` expects

| Item | Expectation | Evidence |
|---|---|---|
| Genomes | `--ref_2bit`, `--query_2bit` in UCSC 2bit; same reference 2bit as used for `prepare-input` | `toga2.py:196-213`; `toga2.py:1734` docstring |
| Chain orientation | "Genome alignment chains, with REF_2BIT as reference and QUERY_2BIT as query" = UCSC target (tName) is the reference | `toga2.py:214-224`; test chain header `chain 13035227 chr9 ... JH567521 ...` (hg38 first) in `test_input/hg38/lastz/vs_mm10/axtChain/hg38.mm10.allfilled.chain:1` |
| Compression | plain or gzip; gzip detected only by the `.gz` extension; a path with no extension panics (`extension().unwrap()`) | `src/rust/src/bin/chain_filter.rs:50-59` |
| Whole file in RAM | the filter reads the full (decompressed) file into memory | `chain_filter.rs:44-59` |
| Header score | field 2 parsed as unsigned integer; negative scores skipped; a non-integer score (e.g. `1234.5`) panics | `chain_filter.rs:103-123` |
| Block separation | next chain located by the next `c` byte after a newline; wiki asks for blank lines between chains and no `#` metadata lines (chaintools limitation) | `chain_filter.rs:64-70`; wiki Input-files "Chain file sanity checklist" 1-2 |
| Chain ID | last header field, `int()`; stored in a sorted array and binary-searched, so IDs must be unique integers; ID 0 is used as a placeholder slot | `src/python/modules/chain_bst_index.py:99-117`; `src/c/chain_bst_lib.c:185-186` |
| Score cutoffs | `--min_chain_score/-mcs` 15000 (chains below are removed before feature extraction; 0 disables); `--min_orthologous_chain_score/-minscore` 15000 (below: only PP/retrogene use) | `toga2.py:419-438`; `toga_main.py:1922-1932`; `classify_chains.py:409-439` |
| `from-config` | `min_chain_score` default **5000** there, `min_orthologous_chain_score` 15000 | `src/python/modules/defaults.py:44-45`; `supply/project_args.tsv` |
| Chain IDs downstream | projection names are `transcript#gene#chainID`; fragmented ones `...#id1,id2$frag` | wiki Top-level-files |

Wiki guidance (Input-files): use the Hiller lab `make_lastz_chains`; "Custom pipelines" and "HAL" sections
are "To be expanded"; check the score distribution with `awk '$1=="chain"{print $2}'`; "generally
lowering the threshold below 1000 is not recommended".

Preprint recipe for all clades (l.1497-1504): LASTZ 1.04.15 K=2400 L=3000 Y=9400 H=2000, default matrix;
axtChain linearGap loose; RepeatFiller; chainCleaner minBrokenChainScore=75,000, -doPairs. RepeatModeler
+ RepeatMasker soft-masking; WindowMasker + SRF for tandem-rich genomes.

## HAL support in TOGA2

None. `grep -rni 'hal\b|hal2|halLiftover|cactus'` over `*.py *.rs *.c *.md` returns nothing; the only hit
is the empty wiki heading "Extracting alignment chains from HAL multiple genome alignment format".

## Producing chains from a Progressive Cactus HAL [external]

- `cactus-hal2chains <jobstore> in.hal out_dir [--queryGenomes ...] [--targetGenomes ...]` writes
  `chain.gz` per pair; all leaf pairs if either list is omitted ("watch out for large alignments").
- Default method: per-pair `halLiftover | axtChain` (CAT's chaining code); `--useHalSynteny` switches to
  halSynteny.
- "`halLiftover` only follows paralogies that coalesce at or below the most recent common ancestor";
  `--coalescenceLimit <ancestor>` raises it (not with `--useHalSynteny`).
- `--bigChain` adds bigChain files; batching options `--batchCount`, `--batchSize`, `--batchCores`,
  `--batchParallelHal2chains`, `--batchMemory` amortise the HAL copy per batch.

### notes: what to check before feeding HAL chains to TOGA2

1. Orientation: TOGA2 wants reference = target (tName). Set the TOGA2 reference as the
   `--targetGenomes` genome and verify with `zcat chain.gz | head -1` that the reference sequence names
   come first. (Assumption: Cactus uses UCSC target/query naming; not tested.)
2. Format: integer scores, blank line between chains, no `#` lines, unique IDs, `.gz` suffix. If
   several files are concatenated (e.g. per chromosome), renumber IDs (`chainMergeSort` or awk).
3. Scores: halLiftover+axtChain chains are not chainCleaner/RepeatFiller-processed; score scale and
   fragmentation differ from make_lastz_chains, so the 15000 cutoffs and the classifier features
   (gl_score is not a feature, but synt, flank_cov, intr_perc depend on how much intron/flank aligns)
   may behave differently. Check the score histogram first.
4. Sensitivity: Cactus aligns all genomes jointly through ancestors, which can recover more
   orthologous sequence at long divergence (snake vs lizard) than pairwise LASTZ with mammal-tuned
   K/L/H; flanks and introns aligning is exactly what the classifier rewards. But this is untested for
   TOGA2.
5. Paralogs/duplications: a HAL (and halLiftover with default coalescence limit) mostly represents
   orthologous columns; recent duplications coalescing above the MRCA of the pair are not followed.
   TOGA2's paralog and processed-pseudogene calls need the non-orthologous chains that pairwise LASTZ
   naturally produces. Expect fewer PG/PP projections, more "1:1-looking" output, and possibly missed
   retrogenes; `many2many` resolution relies on these chains too.
6. Pairs: TOGA2 needs one chain file per reference-query pair. With R references and Q queries that is
   R x Q files; from one HAL this is a single `cactus-hal2chains --targetGenomes R1,R2,R3 --queryGenomes ...`
   but runtime scales with pairs.
7. Masking: both tools want soft-masked genomes; the 2bit given to TOGA2 must have the same sequence
   names as the HAL genomes (`hal2fasta` output -> `faToTwoBit`).

## make_lastz_chains vs HAL, decision notes

| Aspect | make_lastz_chains | Cactus HAL -> chains |
|---|---|---|
| What TOGA2 was trained/tested with | yes (TOGA1 + preprint) | never |
| Paralog chains | present (needed for PG/PP and classifier contrast) | reduced |
| Sensitivity at >1 subst/site | mammal-tuned LASTZ; may fragment | joint alignment, probably better |
| Compute for 100 queries x 3 refs | 300 LASTZ runs | one Cactus run (huge) + 300 extractions |
| Risk | known behaviour | unknown classifier calibration |

Recommendation (notes): pilot one reference-query pair both ways and compare FI+I counts, one2one
counts, PG/PP counts and BUSCO-like completeness before committing.
{% endraw %}
