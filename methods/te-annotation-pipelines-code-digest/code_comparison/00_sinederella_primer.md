staging/tmp/sine_tool_comparison/repos/sine_de_novo_scan/`.

- **Stage 1 (`01_sanitize_shred.sh`, `02_filter_lc_cluster_nr85.sh`)**: dedup input
  SINE database at 95% identity (vsearch), fragment each SINE into 5' (1-150bp,
  10bp step), middle (151..L-100, 25bp step), 3' (last 99bp, 25bp step) fragments,
  filter low-complexity (homopolymer >15bp, di/trinucleotide repeats), cluster
  passing fragments at 85% identity.
- **Stage 2 (`sine_scan.sh`)**: Smith-Waterman (ssearch36) search of fragments
  against the target genome, filter by identity/coverage, merge hits within
  500bp, extract candidates with flanking regions.
- No accuracy claims made in its own docs. Cannot discover a SINE family with
  zero related sequence anywhere in the input database — this is its central
  limitation relative to true ab initio discovery.

## 1. Step 1 — Search & Extract (`step1_search_extract.sh`)

Also homology-based (needs an existing consensus set), but works at whole-consensus
granularity rather than the de novo scanner's sub-fragment granularity.

1. Splits each input consensus into its own query file (`seqkit split -i`).
2. For each query: `sear -k <query> <genome> 0.8 65 50` — SFL (min length
   fraction) = 0.8, min similarity = 65%.
3. Combines per-query BED hits into a labeled 6-col BED
   (`all_hits.labeled.bed`).
4. `bedtools merge -c 4 -o distinct` to find genomic regions where >1
   subfamily's hits overlap (`regions.by_subfam.bed` — feeds CONFLICT
   detection in step 3).
5. Merges all intervals, `bedtools getfasta -s` (strand-aware) to extract
   candidate sequences.
6. If extraction count exceeds `sample_size` (default 30,000), random-samples
   via `seqkit sample`.
7. Runs `SubFam` on the sample: splits into N chunks, MAFFT per chunk to build
   one majority consensus per chunk, then a **fast, not-fully-converged**
   final alignment pass across all chunk-consensuses (`input.clw` — documented
   as unreliable as a true MSA on its own; must be degapped and realigned with
   `mafft --auto` before trusting column alignment).
8. This SubFam+MAFFT output is the substrate for **manual/semi-automated de
   novo subfamily splitting** (§6.1 in the manual) when no reliable subfamily
   consensus set exists yet for a taxon — i.e. this is SINEderella's own
   internal (human-in-the-loop) discovery workflow, distinct from the fully
   separate `SINE-de-novo-genome-scan` tool. There's also a fast automated
   assist (`step1b_cluster_subfamilies_assist.sh`, vendored from MSA-viewer's
   `SINEClusterer`) — validated against a 9-subfamily ground truth and found
   to only reliably resolve the *coarsest* split (collapsed 9 real subfamilies
   into ~2-3 clusters); explicitly documented as "first pass only, not a
   replacement for full visual inspection."

## 2. Step 2 — Assignment (`asSINEment` / `step2_asSINEment.sh`)

Core mechanism: **10-cycle stochastic unanimous voting**, not a single
best-hit search.

1. `ssearch36 -g -3 -T <threads> -Q -n -z 11 -E 2 -w 95 -W 70 -m 8` run
   independently 10 times (consensus vs. all SINE candidates). `-z 11` is
   shuffle-based Z-score normalization, which is why repeated runs give
   slightly different bitscores (±1-3%) even on identical input.
2. A sequence is "unanimous" only if the **same** consensus wins in all 10/10
   cycles — deliberately filters out anything where stochastic bitscore noise
   could flip the winner.
3. Per-consensus bitscore threshold: sort unanimous sequences by bitscore
   descending, take the bitscore of the min(10, count)-th best
   ("TopN"), threshold = `floor(0.45 × TopN + 0.5)`. Sequences below threshold
   → `rejected_low_bitscore`.
4. **Incremental mode** (`--add`): BED-overlap-based tiering. Old firm
   assignments (10/10 + above threshold) are carried forward unchanged UNLESS
   their locus overlaps a newly-added consensus's BED hit region. Empirically
   found (per the manual) that no existing firm assignment ever flips when a
   new consensus is added — only overlap regions need re-evaluation. ~75%
   carry-forward rate observed in practice.

## 3. Step 3 — Postprocessing (`step3_postprocess.sh`)

Turns raw votes into an annotated table with several derived quality signals:

- **sim_ratio** (per-copy, normalized similarity): self-alignment bitscore of
  each consensus against itself (`self_bits_real`), divided into each copy's
  single ssearch36 bitscore against its assigned consensus. Normalizes across
  subfamilies of different lengths; ~1.0 = near-identical to consensus,
  <0.3 = highly degraded/truncated.
- **LEAK flag**: runner-up consensus (2nd-best in the voting) scored ≥90% of
  the winner's bitscore → flags chimeras / subfamily-boundary sequences.
- **CONFLICT flag**: locus falls inside a `regions.by_subfam.bed` region where
  multiple subfamilies had overlapping step-1 search hits.
- **Soft assignment**: sequences that failed firm 10/10 assignment get a
  fallback subfamily label from whichever step-1 search query produced the
  highest-scoring hit at that locus — tracked separately, not counted as firm.

## 4. Step 4 — Diagnostic plots (`step4_plots.sh` / `plot_subfamily.py`)

Per subfamily: (a) % divergence histogram (100 − %identity vs. consensus, via
single ssearch36), (b) MAFFT-aligned per-position nucleotide frequency stacked
bar chart (identifies conserved vs. variable/diagnostic positions).

## 5. Step 5 — Cross-species alignment (`step5_align_subfamilies.sh`)

Size-dependent strategy per subfamily, against a shared consensus bank:
- **<400 copies**: sample 200 (or all), concatenate with consensus bank,
  `mafft --auto`.
- **≥400 copies**: subsample 10,000, run SubFam to build chunk-consensuses,
  then `mafft --add` to insert the consensus bank into the existing SubFam
  alignment — avoids a full realignment of huge copy sets.

## Key structural facts for comparison

- **Nothing in this ecosystem does ab initio discovery with zero prior
  knowledge.** Both `SINE-de-novo-genome-scan` and SINEderella's own step 1
  require an existing consensus/database to search with. The closest thing to
  true de novo discovery is the manual/semi-automated SubFam-based workflow in
  step 1 §6.1, which needs a human in the loop and has a documented, measured
  failure mode (coarse-only automated clustering).
- **Consensus refinement is per-copy statistical, not structural.** SINEderella
  never inspects TSDs, poly-A tails, or RNA pol III promoter structure — its
  entire notion of "is this a real subfamily member" is alignment bitscore
  vs. a consensus, with stochastic-noise control via repeated voting. This is
  a real, specific gap relative to structure-aware tools.
- **No internal clustering/consolidation of *redundant* consensus records** —
  it assumes the input consensus set is already curated to one entry per real
  subfamily; it has no logic (unlike RepeatModeler2's Refiner or AnnoSINE's
  clustering step) to merge near-duplicate consensus definitions on its own.
