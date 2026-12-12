# RepeatModeler2 vs. SINEderella: Algorithmic Comparison

## 1. Iterative Round Structure

### How RepeatModeler2's rounds work

The main loop is a `while ( 1 )` block beginning around line 430 of
`RepeatModeler`. Each iteration is a "round" that samples genomic sequence,
discovers repeat families, and refines their consensi. The rounds fall into two
distinct phases:

**Round 1 — RepeatScout phase** (`$round == 1`):
- Samples up to `$rsSampleSize` = 40,000,000 bp (40 MB) from the genome via
`sampleFromDB()` (line ~440).
- Runs `runRepeatScout()` (line ~470): builds l-mer frequency table, runs
RepeatScout de novo repeat discovery, filters output with TRF/DUSTMASKER.
- Builds consensi from RepeatScout's range output via `buildRSConsensiMT()`
(line ~490), which creates per-family FASTA files, runs `Refiner` on each family
in parallel (via `ThreadedTaskSimple`), and filters satellites/contained
sequences.
- After round 1, `$sampleSize` is reset to `$reconSampleSizeStart` (10 MB
default, 3 MB in `-quick` mode) for the RECON phase.
- `clearSampleUsedCounts()` is called, making round-1 blocks available again for
RECON rounds.

**Rounds 2+ — RECON phase**:
- Samples up to `$sampleSize` bp, starting at `$reconSampleSizeStart` (10 MB)
and multiplying by `$genomeSampleSizeMultiplier` (3×) each round: 10 → 30 → 90 →
270 MB, capped at `$genomeSampleSizeMax` (270 MB default; 243 MB in `-quick`).
- Each round:
  1. `sampleFromDB()` — draw genomic sample (without replacement).
  2. `TRFMask` — mask tandem repeats.
  3. **Mask previously-found consensi** against the new sample using
`RepeatUtil::ncbiMaskDatabaseNativeMT()` or `ncbiMaskDatabaseMT()` (line ~560).
This is the critical cross-round link: previously discovered repeat families are
soft-masked in the new sample so they don't dominate the all-vs-all search.
  4. `makeblastdb` on the masked sample.
  5. All-vs-all search via `runAllvsOtherMatrixRow()` — batches sequences, runs
rmblastn, collects MSPs.
  6. `runRECON()` — runs RECON's `imagespread → eledef → eleredef → edgeredef →
famdef` pipeline.
  7. `buildReconConsensiMT()` — extracts per-family instance sequences, runs
`Refiner` on each family in parallel, appends surviving families to the
cumulative `$consensiFile` and `$combFamiliesFile`.

**Stopping criteria** (line ~680):
```perl
if (    $totSampledBP >= $dbSize
     || ( $sampleSize >= $genomeSampleSizeMax && $numAdditionalRounds <= 0 )
     || $seqRemaining < $fragmentSize )
{
  last;
}


Three conditions: (1) total sampled bp covers the entire database, (2) sample
size has reached the maximum AND no additional rounds were requested via
-numAddlRounds, or (3) the remaining un-sampled sequence is smaller than one
batch ($fragmentSize = 40 KB). There is no convergence check — the program
always runs until one of these coverage-based conditions is met.

What changes between round N and N+1:

 • Sample size increases 3× (10→30→90→270 MB).
 • The set of previously-found consensi grows, so more of the new sample gets
   masked.
 • $totSampledBP accumulates, tracking coverage.
 • In the final round, $familyCutoff may be lowered (though by default
   $finalFamilySize == $recommendedFamilySize == 15, so no change occurs).

Two-level iteration: There is also a family-level iteration inside Refiner
(called as a subprocess for each family). Refiner's refineUntil() function (in
the Refiner file) loops up to 10 iterations: each iteration searches the current
consensus against all instances, builds a new multiple alignment, draws a new
consensus, and checks if it has stabilized ($newUngappedCons eq $cons). This is
true convergence-based iterative refinement of a single family's consensus.

Comparison to SINEderella and applicability

SINEderella has no iterative refinement of its consensus set. Step 2's 10-cycle
voting repeats an identical search against a fixed consensus set — it controls
for stochastic noise in bitscore ranking, not for consensus quality. The manual
step-1 §6.1 subfamily-discovery workflow (SubFam → MAFFT → visual inspection) is
a single-pass construction with no feedback loop.

What could apply to SINEderella's step 1 §6.1: The Refiner-style convergence
loop is directly portable. Instead of building one SubFam consensus and
stopping, one could:

 1 Build an initial chunk-consensus from SubFam.
 2 Search it against the genome (SINEderella already does this with sear).
 3 Extract hits, realign, draw a new consensus.
 4 Re-search; if the hit set changes (new copies found or old ones lost),
   repeat.
 5 Stop when the consensus stabilizes (no change in ungapped consensus string
   between iterations).

This would turn the manual §6.1 workflow from a one-shot construction into a
self-correcting iterative refinement, potentially recovering more divergent
copies that a single-pass consensus misses. The convergence check
($newUngappedCons eq $cons) is trivially cheap and is the exact mechanism
Refiner uses.

--------------------------------------------------------------------------------


2. Sampling Strategy

RepeatModeler2's sampling

Block construction — initializeSampleSourceList() (line ~1050):

 • Scans the entire genome via blastdbcmd -entry all.
 • Breaks each sequence into blocks of ~$approxBlockSize (40,000 bp). For a
   sequence of length L:
    • numBlocks = int(L / 40000) + 1
    • If the remainder is < half the block size, it's distributed evenly across
      all blocks ($blockAddl).
    • Each block records: seqID, start, end, length, non_ambig_len (excluding
      N/X), used_cnt (initially 0).
 • Sequences with <100 non-ambiguous bp are discarded.
 • In -onlyIns mode (noFrag), whole sequences are kept as single blocks.

Randomization — fisherYatesShuffle() (line ~1150):

 • In-place Fisher-Yates shuffle of the block list.
 • Seed controlled by -srand for reproducibility.

Drawing a sample — sampleFromDB() (line ~1070):

 • Iterates through the pre-shuffled block list.
 • Without replacement (default): only uses blocks where used_cnt == 0.
   Increments used_cnt on use.
 • With replacement (-onlyIns mode): uses any block regardless of used_cnt, but
   caller reshuffles the list first.
 • Accumulates blocks by non-ambiguous bp until $sampleSeqSize >=
   $sampleSizeMax.
 • Extracts sequences via blastdbcmd -entry_batch, renumbers to gi|N format with
   genomic coordinates in the description line.

End-piece handling (line ~700):


if ( $seqRemaining > 0 && $seqRemaining <= ( $sampleSize / 2 ) ) {
  $sampleSize += $seqRemaining;
}


If the remaining un-sampled sequence is less than half the planned sample size,
it's folded into the current round to avoid a tiny wasteful final round.

Progressive size scaling:

 • Round 1: 40 MB (RepeatScout)
 • Round 2: 10 MB (RECON start)
 • Round 3: 30 MB
 • Round 4: 90 MB
 • Round 5: 270 MB (or until genome exhausted)
 • The rationale (documented in comments at line ~210, dated 2025-05-20):
   starting small identifies abundant repeats with lower risk of hitting
   segmental duplications; scaling up finds rarer families. The minimum family
   size requirement (15) further filters out low-copy SDs.

Comparison to SINEderella

SINEderella's step 1 uses seqkit sample — a flat random draw up to sample_size
(default 30,000 sequences) in a single pass, with no iteration, no block
structure, and no tracking of what was sampled. It extracts all hits from the
entire genome in one go (step 1's sear search is genome-wide, not sample-based).

Key structural differences:

 • RepeatModeler samples genomic regions and then does all-vs-all within the
   sample; SINEderella searches consensus sequences against the whole genome and
   extracts hits.
 • RepeatModeler tracks which blocks have been used (used_cnt) to avoid
   resampling; SINEderella has no resampling concern because it searches the
   whole genome each time.
 • RepeatModeler's progressive size increase is designed to balance sensitivity
   (find rare repeats) vs. specificity (avoid SDs); SINEderella has no such
   tradeoff mechanism.

--------------------------------------------------------------------------------


3. Family/Consensus Deduplication Across Rounds

Within the RECON/RepeatScout pipeline

Implicit deduplication via masking: The primary cross-round deduplication
mechanism is not a merge step but a prevention step. Before each RECON round,
all consensi found in previous rounds are used to mask the new genomic sample
(RepeatUtil::ncbiMaskDatabaseNativeMT, line ~560). This means previously-found
repeat families are soft-masked in the sample, so they won't generate MSPs in
the all-vs-all search and won't be re-discovered by RECON. There is no explicit
post-hoc check for overlap between families found in different RECON rounds.

Per-round satellite/contained filtering — identifySatelliteAndContained() (line
~880), called only in buildRSConsensiMT() (RepeatScout round, line ~930):

 • Searches all refined consensi against themselves with rmblastn.
 • Satellite detection: a family >3 KB with >90% of its length covered by
   off-diagonal self-hits (tandem repeat structure). These are filtered out.
 • Contained detection: a family where another family covers ≥90% of its length
   with ≤15% divergence and <80 bp unaligned on either end. These are filtered
   out.
 • This is within-round only (operates on refined-cons.fa which is the
   concatenation of *refiner_cons files from the current round's families).

Family size cutoff: Families with fewer than 15 elements (5 for RepeatScout) are
discarded both before and after refinement. This is not deduplication per se,
but it prevents low-copy false positives from accumulating.

Cross-pipeline deduplication (LTR + RECON/RS)

When -LTRStruct is enabled, after all RECON/RS rounds complete, the LTR
structural pipeline runs independently. The merge happens at line ~740:

 1 Combine: cat tmpInputSeq-ltrs.fa consensi.fa > combined.fa — simple
   concatenation of all consensus sequences from both pipelines.
 2 Cluster with CD-HIT-EST (line ~750):


"$CDHIT_DIR/cd-hit-est -aS 0.8 -c 0.8 -g 1 -G 0 -A 80 -M 10000 "
  . "-i $tmpDir/combined.fa -o $tmpDir/cd-hit-out -T $threads"


Parameters: 80% sequence identity (-c 0.8), 80% alignment coverage of the
shorter sequence (-aS 0.8), accurate clustering mode (-g 1), no global alignment
(-G 0), max alignment 80 residues... wait, -A 80 is actually the max alignment
length difference. This clusters consensus sequences that are ≥80% identical
with ≥80% coverage.

 3 Process clusters (line ~770):
    • If a cluster contains any LTRPipeline family: keep the LTRPipeline family,
      remove all RECON/RS families in the cluster (they're considered redundant
      with the structurally-validated LTR consensus).
    • If a cluster contains only RECON/RS families: keep the longest one, label
      the others as "putative subfamily" of the kept one (they're not deleted,
      just annotated).
    • Redundant families are removed from both consensi.fa and families.stk.
 4 Filter output files: Iterates through consensi.fa.with_redundancy and
   families.stk.with_redundancy, skipping any family ID in %redundant_families,
   and annotating putative subfamilies in the description lines.

What is NOT done

 • There is no explicit cross-round deduplication within the RECON/RS pipeline
   itself. If masking fails to prevent re-discovery (e.g., a family diverged
   enough to escape masking but similar enough to be a duplicate), there's no
   post-hoc check.
 • The satellite/contained filtering is only applied to RepeatScout families
   (buildRSConsensiMT), not to RECON families (buildReconConsensiMT).
 • There is no all-vs-all clustering of the final combined consensus set
   (outside the LTR merge). The RECON/RS consensi accumulate by append-only.

Comparison to SINEderella and BWR-finder

SINEderella has no internal clustering or consolidation of redundant consensus
records — it assumes the input set is already curated. The primer explicitly
notes this as a gap.

The BWR-finder comparison (161 vs. 2,311 "families" on the same chr21)
illustrates what happens without consolidation: BWR-finder apparently reports
every candidate fragment as a separate family. RepeatModeler2 avoids this
through:

 1 The family size cutoff (≥15 elements) — singletons and low-copy artifacts are
   dropped.
 2 Masking previous consensi — prevents the same repeat from being re-discovered
   in later rounds.
 3 CD-HIT-EST clustering at 80% identity when merging pipelines.
 4 Satellite/contained filtering (RepeatScout only).

--------------------------------------------------------------------------------


4. Concrete Borrowable Ideas

 • Convergence-based consensus refinement loop (from Refiner's refineUntil()
   function): search consensus → align instances → rebuild consensus → check if
   ungapped consensus string changed → repeat until stable or max 10 iterations.
   Apply to: SINEderella's step 1 §6.1 manual subfamily discovery. Currently
   this is a single-pass SubFam → MAFFT → visual inspection workflow. Adding a
   refineUntil-style loop would let the consensus self-correct: after the first
   SubFam pass, re-search the refined consensus against the genome, extract new
   hits, realign, and check if the consensus changed. This would recover more
   divergent copies that a single-pass consensus misses, reducing the need for
   manual inspection.
 • CD-HIT-EST clustering for consensus deduplication (from the LTR merge at line
   ~750: cd-hit-est -aS 0.8 -c 0.8 -g 1 -G 0): cluster consensus sequences at
   80% identity / 80% coverage, keep the longest representative, annotate others
   as putative subfamilies. Apply to: SINEderella's input consensus set. The
   primer notes SINEderella has "no logic to merge near-duplicate consensus
   definitions on its own." Running CD-HIT-EST on the input consensus bank
   before step 1's search would collapse redundant entries, reducing the
   10-cycle voting workload and eliminating ambiguous assignments where two
   consensus records are near-identical.
 • Satellite/contained sequence filtering (from identifySatelliteAndContained(),
   line ~880): search consensi against themselves, filter out (a) sequences >90%
   contained within another consensus at <15% divergence with <80bp unaligned
   edges, and (b) satellite-like sequences with >90% off-diagonal self-coverage.
   Apply to: SINEderella's post-step-3 output. Copies assigned to a consensus
   that is itself contained within another consensus would produce misleading
   sim_ratio and LEAK flags. A pre-assignment containment check on the consensus
   bank would eliminate this class of error.
 • Progressive masking of previously-found repeats (from the RECON round masking
   step, line ~560: RepeatUtil::ncbiMaskDatabaseNativeMT using accumulated
   $consensiFile): before searching for new families, soft-mask regions matching
   already-known families. Apply to: SINEderella's step 1 when used iteratively
   for subfamily discovery. After identifying and refining one subfamily's
   consensus, mask its copies in the genome before searching for the next
   subfamily, preventing the same copies from being assigned to multiple
   subfamily consensus candidates and reducing the CONFLICT flag rate in step 3.
 • Block-based sampling with Fisher-Yates shuffle and used-count tracking (from
   initializeSampleSourceList() + sampleFromDB() + fisherYatesShuffle()): break
   genome into fixed-size blocks, shuffle once, consume without replacement,
   track usage. Apply to: SINEderella's step 1 when the genome is too large for
   a single-pass extraction (currently handled by seqkit sample with no
   tracking). Block-based sampling with used-count tracking would ensure even
   coverage across iterative refinement rounds, and the deterministic seed
   (-srand equivalent) would make results reproducible.
 • End-piece folding (from line ~700: if remaining sequence < half the sample
   size, fold it into the current round): prevents a tiny wasteful final round.
   Apply to: any iterative version of SINEderella's step 1. If the genome is
   being sampled in chunks across iterations, folding the last small remainder
   into the previous round avoids running a full search/extract/refine cycle on
   a trivially small sample.
 • Family size cutoff with optional final-round lowering (from
   $recommendedFamilySize = 15 and $finalFamilySize = 15, with the commented-out
   experiment at line ~210 about lowering it): require a minimum number of
   copies before accepting a family. Apply to: SINEderella's step 1 subfamily
   discovery. The SubFam chunk-consensus approach can produce spurious consensus
   sequences from chunks with only 1-2 copies. A minimum-copy threshold
   (analogous to RepeatModeler's 15) would filter these out before they enter
   the manual inspection step, reducing false subfamily candidates.


