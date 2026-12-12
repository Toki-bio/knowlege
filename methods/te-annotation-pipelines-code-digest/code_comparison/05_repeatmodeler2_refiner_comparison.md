# Refiner (RepeatModeler2) vs. SINEderella: Code-Reading Comparison

## 1. Instance Selection / Membership Decision

### Refiner's Approach

Refiner's membership decision is **implicit, alignment-threshold-based, and
iterative** — it is neither a single-pass vote (like SINEderella) nor an
HMM-based probabilistic model. There are two distinct phases:

**Phase A — Bootstrap (`bootstrapConsensus`):**

1. An all-vs-all RMBlast search is run on the input FASTA file using
`srchEngAllVsAll`, with parameters: `minScore = 150`, `gapInit = -25`,
`insGapExt = -5`, `delGapExt = -5`, `minMatch = 7`, `scoreMode =
complexityAdjustedScoreMode`. No maskLevel is set on the engine itself for this
phase; instead, a custom maskLevel filter is applied post-hoc.

2. `findHighestScoringAlignmentSet` is called on the resulting
`SearchResultCollection`. This subroutine:
   - Collects all non-self hits, grouping them by reference ID, instance ID, and
strand (forward/reverse).
   - Applies a **maskLevel=80 filter**: for overlapping HSPs on the same strand
against the same instance, sorted by score descending, if the lower-scoring HSP
overlaps the higher-scoring one by more than 80% (i.e., its non-overlapping
portion is < 20% of its length), it is scheduled for deletion. This is the
standard BLAST maskLevel semantics, implemented manually.
   - Sums the remaining HSP scores per reference sequence.
   - Selects the reference sequence with the highest total score as the
"minimally distant" copy.
   - Removes all HSPs not against this selected reference from the collection.

3. A `MultAln` is constructed from the reference sequence and the filtered
search collection. Any input sequence that produced no HSP at all is counted as
"unaligned" (`$numUnAlignSeqs`) and reported, but **not included** in the
consensus or downstream processing.

**Phase B — Iterative Refinement (`refineConsensus` + `refineUntil`):**

4. The bootstrap consensus is used as the subject in a one-vs-all RMBlast search
(`srchEngOneVsAll`), with the same scoring parameters plus `maskLevel = 80` set
on the engine itself. If RMBlast >= 2.13, `setThreadByQuery(1)` is enabled for
query-level threading.

5. A new `MultAln` is built from the consensus (as reference) and the new search
collection (as subject). The consensus is rebuilt. Any instance that does not
produce an HSP above `minScore=150` in this round is counted as unaligned and
**dropped from the alignment** — but only for this iteration.

6. The loop in `refineUntil` repeats this up to `maxIterations=10` times,
stopping early if the ungapped consensus stabilizes (`$newUngappedCons eq
$cons`).

**Can membership change across iterations?** Yes, in two ways:
- **Dropping**: If the consensus shifts in a refinement iteration, a sequence
that previously aligned above `minScore=150` may fall below the threshold and be
excluded from the `MultAln` for that round. The `$numUnAlignSeqs` variable
tracks this and is reported at the end.
- **Adding**: Conversely, if the consensus improves in a way that now aligns a
previously-unaligned sequence above threshold, that sequence will appear in the
search results and be included. However, there is no explicit "recovery"
mechanism — the search is run fresh each iteration against the full instance
FASTA file, so any sequence producing an HSP is included.

There is also a third membership change vector: after `extendAlignment`, if the
consensus is extended, the instance set itself is replaced with a new FASTA file
(`$tmpDir/repam-repseq-nodups.fa`) containing extended and merged copies. The
`$db` and `$file` variables are reassigned, and `refineUntil` is called again on
this new instance set.

### Comparison to SINEderella

| Aspect | SINEderella (Step 2 / asSINEment) | Refiner |
|---|---|---|
| **Search engine** | ssearch36 (Smith-Waterman), 10 stochastic cycles with
shuffle Z-scores (`-z 11`) | RMBlast (BLAST variant), single run per iteration |
| **Membership criterion** | Unanimous vote across 10/10 cycles + bitscore ≥
`floor(0.45 × TopN + 0.5)` | Any HSP with score ≥ 150 against the current
consensus |
| **Iterative?** | No — single pass (10 cycles of the same search, not
refinement) | Yes — up to 10 iterations, each re-running the search with an
updated consensus |
| **Can instances be dropped?** | Yes — below threshold →
`rejected_low_bitscore`, but this is a one-time decision | Yes — if the
consensus shifts, instances may fall below `minScore=150` in subsequent
iterations |
| **Can instances be added?** | No — the assignment is final after voting | Yes
— if the consensus improves, previously-unaligned sequences may produce HSPs
above threshold |
| **Noise control** | Stochastic voting (10 cycles, unanimous requirement) |
None — single BLAST run per iteration; relies on BLAST's deterministic results |
| **Score normalization** | `sim_ratio` (self-alignment-normalized bitscore per
copy) | None per-copy; family-level sum of HSP scores (`$sumScore`) |

The fundamental architectural difference: SINEderella treats membership as a
**classification decision** (assign each copy to one subfamily, once), while
Refiner treats it as an **emergent property of alignment** (any copy that aligns
to the consensus above a threshold is "in"). Refiner has no concept of
"assigning" a copy to a family — it simply includes whatever aligns. This means
Refiner's membership set is fuzzy and changes with the consensus, while
SINEderella's is a hard, one-time classification.

---

## 2. Consensus Construction / Refinement

### Refiner's Approach

This is where Refiner diverges most sharply from SINEderella. SINEderella treats
its input consensus set as immutable — it never modifies a consensus sequence.
Refiner's entire purpose is to build and iteratively refine one.

**Initial consensus (`bootstrapConsensus`):**

The consensus is drawn from a `MultAln` object constructed from the reference
sequence (the highest-scoring sequence from the all-vs-all search) and the
filtered search collection. The call is:

```perl
$cons = $malign->consensus( inclRef => 1 );


The inclRef => 1 flag includes the reference sequence itself in the consensus
vote. No scoring matrix is specified for this initial consensus — it uses the
MultAln default. The resulting consensus is ungapped (dashes removed).

Iterative refinement (refineConsensus):

Each refinement iteration:

 1 Builds a MultAln from the current consensus (as referenceSeq) and the BLAST
   HSPs (as searchCollection with searchCollectionReference =>
   MultAln::Subject).
 2 Draws a new consensus using the "linupmatrix" scoring matrix:

   $newCons = $malign->consensus( "$matrixDir/linupmatrix" );

   The returned consensus is gapped (contains alignment dashes).
 3 Calculates CpG-modified Kimura divergence:

   my ( $avgKimura, $avgKimuraMod, ... ) = $malign->calculateKimuraDivergence(
   consensus => $newCons );
   $avgKDiv = $avgKimuraMod;

 4 Computes $sumScore by summing all HSP scores from the search collection.

Convergence logic (refineUntil):


for ( my $i = 0; $i <= $maxIterations ; $i++ ) {
    ( $newGappedCons, ... ) = &refineConsensus( ... );
    my $newUngappedCons = $newGappedCons;
    $newUngappedCons =~ s/\-//g;
    if ( $newUngappedCons eq $cons ) {
        last;  # "Consensus has stabilized"
    }
    $cons = $newUngappedCons;
    # Save consensus to file, increment iteration
}


The convergence criterion is exact string equality of the ungapped consensus. If
even one base changes, the loop continues. The maximum is 10 iterations. The
function returns the gapped consensus from the last iteration (which may differ
from the previous iteration's ungapped consensus by gaps only — but since the
loop checks ungapped equality, the gapped consensus from the last iteration is
the one where the ungapped version matched the previous).

Low-quality block resolution (resolveLowQualityBlocks):

After the first refineUntil pass, before the second, resolveLowQualityBlocks is
called. This is a local realignment step:

 1 Identifies low-scoring alignment columns using getLowScoringAlignmentColumns
   with the comparison.matrix.
 2 For each low-scoring block of width 2–50 bp with ≥ 4 sequences:
    • Computes a length histogram of the raw (ungapped) sequences in the block.
    • Case A: If the most frequent length differs from the reference/consensus
      length, and that length occurs in > 50% of sequences with ≥ 3 copies →
      builds a new consensus from just those sequences using
      MultAln::buildConsensusFromArray.
    • Case B: Otherwise → runs an all-vs-all
      NeedlemanWunschGotohAlgorithm::search on the block sequences (using the
      linupmatrix, with gap open = -25, gap extend = -5), builds a MultAln from
      the results, and draws a new consensus.
 3 The new block consensuses are spliced back into the overall gapped consensus
   via substr.

This is a targeted fix for indel-rich regions where the global BLAST-based
alignment produces poor column structure. It does not realign the entire MSA —
only the identified problem blocks.

Consensus extension (extendAlignment):

If the user provides a 2bit genome file (-extTwoBit), Refiner attempts to extend
the consensus using the RepeatAfterMe RAMExtend tool:

 1 Computes Kimura divergence from the MultAln and selects a scoring matrix
   parameter (div = 14/18/20/25 based on divergence thresholds at 16/19/22.5).
 2 Builds a TSV file (linup.tsv) with genomic coordinates for each aligned
   instance, including left/right extension tolerances (10bp tolerance if the
   instance is within 10bp of the consensus edge).
 3 Runs RAMExtend -twobit <genome> -bandwidth 40 -matrix <div>p43g -ranges <tsv>
   -minimprovement <n> -outtsv <out.tsv> -outfa <out.fa> -cons <out.cons.fa>.
 4 If extension succeeds (left or right > 2 bp):
    • Reads the extended consensus: left-extension + original ungapped consensus
      + right-extension.
    • Reads the extended instance sequences from repam-repseq.fa.
    • Merges overlapping instances: groups by genomic sequence ID, sorts by
      start, merges overlapping ranges (appending non-overlapping portions),
      reverse-complements minus-strand sequences, and writes to
      repam-repseq-nodups.fa.
    • Replaces the instance database ($db) and input file ($file) with the new
      merged instances.
    • Runs another full refineUntil pass with the extended consensus and new
      instances.
 5 If extension hits limits in both directions (> 9990 bp each), flags as
   "possible segmental duplication" and keeps the unextended consensus.

Comparison to SINEderella

SINEderella never modifies its consensus set. Its step 1 searches with fixed
consensuses; step 2 assigns copies to those fixed consensuses; step 3 computes
quality metrics relative to those fixed consensuses. The consensus is an input,
never an output.

Refiner's consensus is an output — it is built from scratch, iteratively
refined, locally repaired, and optionally extended using genomic context. This
is the single largest structural gap between the two tools.

--------------------------------------------------------------------------------


3. Divergence / Quality Handling

Refiner's Approach

Refiner does not have a per-copy quality metric analogous to SINEderella's
sim_ratio. Its quality signals are:

Family-level Kimura divergence (refineConsensus):


my ( $avgKimura, $avgKimuraMod, $totTransitions, $totTransitionsMod,
     $totTransversions, $wellCharacterized, $CpGSites )
    = $malign->calculateKimuraDivergence( consensus => $newCons );
$avgKDiv = $avgKimuraMod;


This is a CpG-modified Kimura divergence, computed across the entire multiple
alignment. The CpG modification accounts for the elevated C→T / G→A transition
rate at CpG dinucleotides, which is particularly relevant for SINEs (GC-rich,
CpG-rich). The value $avgKimuraMod is used:

 • As a reported quality metric (Avg Kimura Divergence in the output).
 • To select the scoring matrix for RAMExtend in extendAlignment (higher
   divergence → more permissive matrix: 14p43g → 18p43g → 20p43g → 25p43g).

Column-level low-scoring detection (resolveLowQualityBlocks,
writeHTMLMultAlign):


my ( $columns, $scoreArray ) = $mAlign->getLowScoringAlignmentColumns( matrix =>
$matrix );


This identifies specific alignment columns (or blocks) where the per-column
alignment score is low, using the comparison.matrix similarity matrix. These
columns are:

 • Used to identify blocks for local realignment in resolveLowQualityBlocks.
 • Highlighted in the HTML alignment report (writeHTMLMultAlign) with
   class="lowQual" CSS styling.
 • Used to generate a "blockSeqs" histogram showing the actual sequences in each
   low-quality block.

Sum of HSP scores (refineConsensus):


$sumScore += $familyCollection->get( $j )->getScore();


This is the total bitscore across all HSPs in the final alignment. It is
reported but not normalized — it scales with the number of instances and the
alignment length, making it incomparable across families of different sizes.

Unaligned sequence count (refineConsensus, bootstrapConsensus):


foreach my $seqID ( $db->getIDs() ) {
    unless ( exists $seqNames{$seqID} ) {
        $numUnAlignSeqs++;
    }
}


Sequences that produce no HSPs are counted and reported but not used for any
filtering or quality decision. The initial and final counts are compared in the
output (Unaligned sequences = $numUnAlignSeqs ( orig = $round1NumUnAlignSeqs )).

Comparison to SINEderella


 Aspect                   SINEderella                Refiner
 ──────────────────────────────────────────────────────────────────────────────
 Per-copy quality         sim_ratio = copy bitscore  None — no per-copy
                          / consensus self-bitscore  normalization
 Family-level divergence  % identity histogram       CpG-modified Kimura
                          (step 4)                   divergence (family-level
                                                     average)
 Low-confidence flagging  LEAK (runner-up ≥ 90% of   Low-scoring column
                          winner), CONFLICT          detection (column-level,
                          (overlapping subfamily     not copy-level)
                          hits)
 CpG handling             None                       CpG-modified Kimura
                                                     divergence explicitly
                                                     accounts for CpG
                                                     hypermutability
 Unaligned copies         Soft assignment (fallback  Counted and reported, but
                          to step-1 best hit)        no fallback assignment


Refiner has no concept of "LEAK" or "CONFLICT" — it assumes all input sequences
belong to one family and tries to align them all. SINEderella's LEAK/CONFLICT
flags are possible precisely because it has multiple subfamilies competing for
each copy; Refiner operates on one family at a time.

--------------------------------------------------------------------------------


4. Concrete Borrowable Ideas

4.1. Iterative consensus refinement with convergence checking

Source: refineUntil subroutine — the loop that calls refineConsensus repeatedly
until $newUngappedCons eq $cons or 10 iterations are reached.

Adopt in: SINEderella step 2 (asSINEment). Currently, SINEderella searches
copies against a fixed consensus. If the consensus is suboptimal (e.g., derived
from a single representative or a rough MAFFT alignment), copies that should
belong to the subfamily may score below threshold and be rejected. An iterative
loop — re-search with the updated consensus after each assignment round, rebuild
the consensus from the assigned copies, and repeat until the assigned set
stabilizes — would recover copies that are missed due to an imperfect starting
consensus. The convergence check (exact string equality of the ungapped
consensus) is simple and directly portable. The max-iterations cap (10) prevents
runaway loops.

Why: SINEderella's manual (§6.1) acknowledges that the starting consensus set
may be imperfect and requires human-in-the-loop subfamily splitting. Iterative
refinement would reduce the sensitivity of the final assignment to the quality
of the initial consensus, partially automating what is currently a manual step.

4.2. CpG-modified Kimura divergence

Source: refineConsensus — $malign->calculateKimuraDivergence(consensus =>
$newCons) returns $avgKimuraMod, which is used as the reported divergence and to
parameterize extendAlignment.

Adopt in: SINEderella step 4 (diagnostic plots, % divergence histogram).
Currently, SINEderella computes 100 - %identity via a single ssearch36 run. For
SINEs, which are GC-rich and contain CpG-rich A-box/B-box promoter regions, raw
%identity systematically overestimates true evolutionary divergence because it
counts CpG→TpG/CpA transitions as if they were ordinary mutations. The
CpG-modified Kimura correction would make SINEderella's divergence histograms
more biologically accurate and more comparable across subfamilies with different
CpG content. The calculateKimuraDivergence method also returns $CpGSites and
$wellCharacterized, which could be reported as quality metrics for the
histogram.

Why: SINEs are the transposable element class most affected by CpG
hypermutability (RNA pol III transcription maintains CpG-rich promoters). Using
raw %identity for SINE divergence is specifically misleading for this element
type.

4.3. Low-quality block local realignment

Source: resolveLowQualityBlocks — identifies low-scoring columns via
getLowScoringAlignmentColumns, then for each block either (a) builds a consensus
from the majority-length sequences or (b) runs all-vs-all
NeedlemanWunschGotohAlgorithm::search on just the block sequences and rebuilds.

Adopt in: SINEderella step 3 (postprocessing) or step 4 (diagnostic plots).
SINEderella's sim_ratio is computed from a single ssearch36 alignment, which may
produce poor alignments in indel-rich regions (common in SINEs due to poly-A
tail length variation and 5'/3' truncation). A local realignment of low-scoring
blocks before computing sim_ratio would improve the accuracy of the per-copy
quality metric, especially for copies with indels in conserved regions. The
block-width constraint (2–50 bp) and the minimum-sequence-count threshold (≥ 4)
are directly portable parameters.

Why: SINEderella's sim_ratio is only as good as the underlying alignment.
Indel-rich regions in SINEs (poly-A tails, tRNA-derived regions with insertions)
produce poor ssearch36 alignments that depress sim_ratio for copies that are
actually good subfamily members. Local realignment of just those blocks would
recover them.

4.4. Complexity-adjusted scoring mode

Source: bootstrapConsensus and refineConsensus —
$srchEng->setScoreMode(SearchEngineI::complexityAdjustedScoreMode).

Adopt in: SINEderella step 2 (asSINEment). SINEderella uses ssearch36 -g -3 -T
<threads> -Q -n -z 11 -E 2 -w 95 -W 70 -m 8 with no explicit complexity
adjustment. SINEs frequently contain low-complexity regions (poly-A tails,
simple repeat-derived regions from the tRNA/5S rRNA body). Without complexity
adjustment, copies may receive inflated bitscores from low-complexity
alignments, causing misassignment or false-unanimous votes. RMBlast's
complexity-adjusted mode down-weights scores in low-complexity regions; an
equivalent for ssearch36 (e.g., filtering low-complexity regions with dust
before search, or using ssearch36's -S option for complexity-adjusted scoring if
available) would reduce false assignments.

Why: SINEs are the TE class most prone to low-complexity contamination (poly-A
tails are intrinsic to the element, not flanking sequence). This is a
SINE-specific problem that SINEderella does not currently address.

4.5. MaskLevel-based HSP filtering for fragmented copies

Source: findHighestScoringAlignmentSet — the manual maskLevel=80 filter that
removes lower-scoring HSPs overlapping higher-scoring ones by > 80%. Also
refineConsensus — $srchEngOneVsAll->setMaskLevel(80).

Adopt in: SINEderella step 2 (asSINEment). SINEderella uses ssearch36 which
produces a single optimal local alignment per query-subject pair. For fragmented
SINE copies (common — SINEs are frequently 5' or 3' truncated), a single local
alignment may miss parts of the copy that align to different regions of the
consensus. If SINEderella were to switch to a BLAST-based search (or use
ssearch36 with multiple HSP reporting), a maskLevel filter would be needed to
prevent overlapping HSPs from double-counting score. The specific implementation
in findHighestScoringAlignmentSet — sort by score, compute overlap percentage,
delete if overlap > (100 - maskLevel)% — is directly portable and
well-documented in the code.

Why: SINE copies are frequently fragmented (5' truncation is the norm for most
SINE families). A single ssearch36 alignment per copy may not capture the full
extent of the copy's similarity to the consensus, leading to underestimation of
sim_ratio for legitimate members.

4.6. All-vs-all reference selection for subfamily seed consensus

Source: bootstrapConsensus + findHighestScoringAlignmentSet — runs all-vs-all
BLAST, sums non-self HSP scores per sequence, picks the highest-scoring sequence
as the initial reference.

Adopt in: SINEderella step 1 §6.1 (manual subfamily discovery workflow) or step
1b (step1b_cluster_subfamilies_assist.sh). Currently, SINEderella's automated
subfamily clustering assist (SINEClusterer) was validated against a 9-subfamily
ground truth and found to only resolve the coarsest split (collapsed 9 → 2-3
clusters). The all-vs-all approach in Refiner identifies the sequence with the
minimal total distance to all others — this is a natural "medoid" selection. If
SINEderella were to run all-vs-all ssearch36 on the candidate set and use the
medoid as the initial subfamily consensus (rather than the MAFFT chunk-consensus
from SubFam), the starting consensus would be a real sequence rather than an
alignment-derived abstraction, which may be more robust for diverged families.

Why: The documented failure mode of SINEderella's automated clustering is
coarse-only resolution. A medoid-based seed selection (pick the copy with the
highest total alignment score to all others) would provide a better starting
point for each subfamily cluster, potentially improving the resolution of the
automated assist.

4.7. Genomic flanking sequence extension of consensus

Source: extendAlignment — uses RAMExtend with a 2bit genome file and
per-instance genomic coordinates to extend the consensus beyond the aligned
region, with divergence-dependent matrix selection (14p43g → 25p43g).

Adopt in: SINEderella step 1 (search & extract). SINEderella already extracts
candidate sequences with flanking regions (step 1, stage 2 of the de novo
scanner), but does not use these flanks to extend or validate the consensus. If
SINEderella were to attempt consensus extension using the genomic flanking
sequences of aligned copies — even without the full RAMExtend tool, using a
simpler approach like majority-vote extension from the flanking alignments — it
could recover full-length SINE consensuses from partially-degraded starting
consensuses. The divergence-dependent matrix selection (higher divergence → more
permissive matrix) is a directly portable parameterization strategy.

Why: SINEderella's step 1 §6.1 manual workflow starts from SubFam-derived
consensuses which may be truncated (SubFam builds chunk-consensuses from
fragmented copies). Genomic extension would recover missing 5' or 3' ends,
improving both the consensus quality and downstream assignment accuracy.

4.8. Transitive multiple alignment from pairwise alignments to a central
reference

Source: bootstrapConsensus — MultAln->new(referenceSeq => $refSeq,
searchCollection => $familyCollection, searchCollectionReference =>
MultAln::Query) builds a transitive MSA from pairwise BLAST alignments to the
reference, rather than running a traditional MSA algorithm.

Adopt in: SINEderella step 1 (SubFam) or step 5 (cross-species alignment).
SINEderella uses MAFFT for all multiple alignment tasks. For highly diverged
SINE subfamilies (which is the common case for old SINE families), MAFFT may
fail to produce a reliable alignment. Refiner's transitive approach — align each
copy independently to a central reference, then project all alignments into a
common coordinate system — is more robust for diverged sequences because it
never requires a direct pairwise alignment between two highly-diverged copies.
SINEderella's SubFam already does something similar (MAFFT per chunk, then a
fast final pass), but the final pass is documented as "unreliable as a true
MSA." A transitive alignment to a medoid reference (see 4.6) would be a more
principled alternative.

Why: The transitive approach avoids the N² pairwise alignment problem while
still producing a full MSA. For SINEs, where copies may be < 50% identical to
each other but all > 65% identical to a consensus, aligning each to the
consensus and projecting is more reliable than direct all-vs-all or progressive
MSA.

4.9. Overlapping instance merging with strand-aware reverse complementation

Source: extendAlignment — the block starting with my $repseqs =
readFastaFile("$tmpDir/repam-repseq.fa") through the writing of
repam-repseq-nodups.fa. Groups extended instances by genomic sequence ID, sorts
by start, merges overlapping ranges (appending non-overlapping portions via
substr), reverse-complements minus-strand sequences, and emits merged instances
with source annotations.

Adopt in: SINEderella step 1 (search & extract). SINEderella merges hits within
500bp using bedtools merge, but does not merge the actual extracted sequences —
it treats each extracted interval as an independent candidate. If two SINE
copies from the same genomic locus are extracted with different boundaries
(e.g., due to different search hits from different subfamily consensuses), they
become separate candidates that may both be assigned to the same subfamily,
inflating copy counts. The strand-aware merging in Refiner (reverse-complement
minus-strand sequences before merging, then merge by coordinate overlap) would
consolidate these into single instances, improving copy count accuracy.

Why: SINEderella's CONFLICT flag (step 3) is triggered when multiple
subfamilies' search hits overlap at a locus. If the underlying extracted
sequences from overlapping hits were merged first, some CONFLICT cases would be
resolved (the merged sequence would be assigned to whichever subfamily wins the
vote, rather than both subfamilies claiming the locus).

4.10. Divergence-dependent parameter selection

Source: extendAlignment — the if/elsif chain that sets $div (14 → 18 → 20 → 25)
and $diagAvg/$diagMin (10/9 → 9/8) based on $tdiv thresholds (16, 19, 22.5).

Adopt in: SINEderella step 2 (asSINEment). SINEderella uses fixed parameters for
all subfamilies: sear -k <query> <genome> 0.8 65 50 (SFL=0.8, min
similarity=65%). For highly diverged subfamilies (Kimura > 22), a fixed 65%
similarity threshold may be too stringent; for young subfamilies, it may be too
permissive. A divergence-dependent threshold — measured from the initial
alignment, then adjusted — would improve sensitivity for old families and
specificity for young ones. The specific thresholds in Refiner (16/19/22.5
Kimura → 14/18/20/25% matrix) provide a concrete parameterization template.

Why: SINE families within a single genome can range from < 5% to > 30% Kimura
divergence. A single fixed threshold cannot be optimal across this range.
SINEderella's 65% similarity floor is a compromise that is too high for the most
diverged families and too low for the youngest.


