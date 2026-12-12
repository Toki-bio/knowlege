# ProcessRepeats vs. SINEderella: Overlap Adjudication & Fragment Stitching
Comparison

## 1. Overlap Resolution Algorithm

ProcessRepeats resolves overlapping hits through a **multi-cycle pipeline**
(Cycles 2–10 inside `processSequence`), not a single pass. Each cycle applies a
different rule set, and elements removed in earlier cycles are never
reconsidered in later ones. The resolution is **score-based, containment-based,
and name-compatibility-based**, applied in that priority order, with biological
domain knowledge encoded throughout.

### Cycle 2 — Edge Effect & Masklevel Violation Removal

After sorting by `byNameBeginEndrevSWrev` (query name asc → query start asc →
query end desc → score desc), Cycle 2 makes three distinct removal decisions:

**Exact duplicate removal** (~line 290 in Cycle 2): If the current annotation
has the same score, same `PctDiverge`, same query name, same query start, and
same query end as the previous annotation, the current one is removed via
`$cycleAnnotIter->remove()`. This is a strict identity check — same coordinates
+ same score + same divergence = duplicate from batch overlap artifacts.

**Masked-inside-cut removal** (~line 320): If `$currentAnnot->isMasked()` and a
previous annotation `$prevAnnot->isCut()` with `$prevAnnot->getQueryEnd() -
$currentAnnot->getQueryStart() >= 10`, the masked annotation is removed. The
logic: RepeatMasker clips out (cuts) elements at certain score thresholds; a
masked annotation overlapping a cut annotation by ≥10bp is an edge-effect
artifact from batch boundaries. This is checked both backward and forward
through the iterator.

**Clipping-boundary masklevel violation** (~line 370): If the current annotation
shares the same query end (or same query start with end ≤ previous end) as a
previous annotation, has score ≤ previous score, same query name, and same class
name (extracted via `split(/\#/, $prevAnnot->getSubjName())`), it is removed.
This catches fragments created when RepeatMasker splits an alignment spanning a
clipped element — the lower-scoring sub-fragments are eliminated.

### Cycle 4 — Overlapping Fragment Joining (all classes)

Cycle 4 joins overlapping fragments regardless of repeat type, using
`joinMultiple()`:

```perl
if (
   (
     $currentEnd - $nextAnnot->getQueryStart() > 33
     || ( $currentAnnot->getQueryOverlap( $nextAnnot ) ==
       ( $nextAnnot->getQueryEnd() - $nextAnnot->getQueryStart() + 1 ) )
   )
   && $currentAnnot->getRightLinkedHit() != $nextAnnot
   && $currentAnnot->getRightLinkedHit() != $currentAnnot
   && $currentAnnot->getClassName()   eq $nextAnnot->getClassName()
   && $currentAnnot->getOrientation() eq $nextAnnot->getOrientation()
    )


Two conditions trigger a join: (a) query overlap > 33bp, or (b) one fragment is
completely contained within the other. Both require same class name and same
orientation. An equivalence hash is built so that all joined fragments know
about each other's consensus names — this feeds into later name-resolution
cycles.

Cycle 6 — LINE/LTR/SINE Joining with Scoring Functions

This is the core algorithmic decision engine. For each unlinked annotation, it
looks forward up to 21 elements, tracking:

 • $totElementDistance — total intervening elements
 • $classElementDistance — intervening elements of the same class
 • $highestInterveningDiv — highest divergence among intervening non-simple/low
   elements
 • $unAnnotatedBP and $unAnnotatedGaps — total unannotated base pairs and gap
   count (product must be ≤ 10,000)

It gives up on the search if: the next element contains the current one, the
query name changes, distance exceeds 21, unannotated gap product exceeds 10,000,
or isTooDiverged() returns true (intervening element has >2× the current
element's divergence AND >10% higher absolute divergence).

The scoring functions are class-specific and multi-tiered:

scoreLINEPair (most complex): Returns 0, 0.25, 0.5, or 1.0+ depending on which
tier matches:

 • Tier 1 (score → 1.0+): Names compatible (exact match or via
   RepeatAnnotationData::lineHash lookup table with per-pair overlap
   thresholds), consensus positions in valid order, model compatibility correct
   (no 3'→5' ordering, no joining to ends with <10bp unaligned). Then:
   adjConOverlap ≤ (3.75 × avgLeftUnaligned^0.48 − 47) × elementDistanceFactor²
   × divDiff AND consensusGap ≤ elementDistanceFactor × divDiff ×
   avgLeftUnaligned / 1.4. The divDiff is capped at 1.2 and
   elementDistanceFactor = 1 − (distance−1)/30.
 • Tier 2 (score → 0.5): shortHitNameCompatible (prefix match on truncated
   name), consensusOverlap < 33, consensusGap > -gapMax where gapMax = 2500 ×
   1.5 (if exact name) × (10−divDiff)/10 × (10−elementDistance)/10.
 • Tier 3 (score → 0.25): Query overlap ≥ 33, shortHitNameCompatible,
   consensusOverlap < 50.

The final score is adjusted by conOverlapFactor = 1/|adjConOverlap +
queryOverlap| or 1/elementDistance.

scoreLTRPair: Also multi-tiered with separate logic for internal-internal,
LTR-LTR, and internal-LTR pairs, plus fallback tiers. Returns 0, 0.25, 0.5, or
1.0+.

scoreSINEPair and scoreGenericPair: Simpler versions with the same tiered
structure.

Best-closest-match check (critical): After finding a forward match with score >
0, the algorithm looks backward through intervening elements to see if any of
them would score ≥ the forward match against the same candidate. If so, the
forward match is abandoned:


while ( $revIter->hasPrevious() ) {
  $prevAnnot = $revIter->previous();
  last if ( $prevAnnot == $currentAnnot );
  next if ( $prevAnnot->getClassName() ne $currentAnnot->getClassName() );
  # Score prevAnnot vs nextAnnot
  last if ( $inBetweenScore >= $score );
}
if ( $inBetweenScore >= $score ) {
  # Abandon match — there's a better intervening match
}


Only the highest-scoring match ($maxScoringAnnot) across the entire forward scan
is linked.

Cycle 9 — Containment Removal & Insert Exposure

Containment removal: If the current annotation is contained within a previous
annotation (same stage, queryEnd ≤ pastAnnot.queryEnd), and they share the same
subject name (or LTR8/Harlequin special case), or share the same class with
matching start/end coordinates, the contained annotation is removed.

Insert exposure (the "unhide" logic): When an element is inserted inside
another, the outer element is fragmented into pieces around the insert. The code
tracks insert positions in @inserts, calculates bpHitperbpQuery (consensus bp
per query bp ratio), and creates new PRSearchResult objects for each fragment
with properly adjusted subject coordinates. The fragments are linked together
and inserted back into the annotation list via $cycleAnnotIter->insert(). This
is a structural operation — it physically breaks one annotation into multiple to
expose an inserted element.

Cycle 10 — Final Deduplication

Removes near-duplicates where: same query name, queryEnd ≤ pastAnnot.queryEnd,
score ≤ pastAnnot.score, same class, same lineage ID. Also removes fragments <
10bp (non-simple) or < 5bp (all). Also applies nolow filtering here.

The * Overlap Flag in generateOutput()

After all resolution, elements that overlap a higher-scoring neighbor at the
same stage are marked with * in the output but not removed:


if (
     ( $pastAnnot && $currentAnnot->getQueryStart <= $pastAnnot->getQueryEnd
       && $currentAnnot->getScore < $pastAnnot->getScore
       && $currentAnnot->getStage() eq $pastAnnot->getStage() )
     || ( $nextAnnot && $currentAnnot->getQueryEnd >=
$nextAnnot->getQueryStart()
          && $currentAnnot->getScore < $nextAnnot->getScore()
          && $currentAnnot->getStage() eq $nextAnnot->getStage() )
    )
{ $Overlapped = "*"; }


This is the closest analog to SINEderella's CONFLICT flag — but it's applied
after automatic resolution, not instead of it.

--------------------------------------------------------------------------------


2. Fragmented-Hit Stitching

ProcessRepeats performs stitching at five distinct stages, each with different
criteria:

Stage A: cycleReJoin() — RepeatMasker Artifact Repair

Rejoins fragments that RepeatMasker artificially broke apart during its clipping
strategy. Criteria are strict identity-level:

 • Same HitName, same LineageId
 • Same Score, PctDiverge, PctInsert, PctDelete
 • Consensus boundaries within 5bp of each other
 • Not Simple/Low_complexity

This is purely artifact repair — these fragments were never biologically
separate.

Stage B: Cycle 3 — DNA Transposon De-fragmentation (joinDNATransposonFragments)

Uses an equivalence-class system (EquivHash) that maps between consensus names
via coordinate translation ranges. For each DNA transposon, it considers all
possible consensus names (including aliases), translates coordinates, and checks
isTransposonPairCompatible():

 • conGap > -75 AND conGap < 500
 • For reverse strand: adjCurBegin - conExt > -10

Looks forward up to 20 DNA elements, max 15,000bp query distance. The winner is
the name+range combination that recruits the most compatible neighbors.

Stage C: Cycle 5 — SINE Refinement Joining (Alus)

Uses pre-computed refinement alignments (re-alignments stored in
%refinementHash). The scoreRefinedSINEPair() function scores pairs:

 • Same hit name, same orientation
 • Query overlap ≤ 21
 • Consensus gap ≤ 100
 • Score = (score1 + score2) × (1/compatibleDistance) × (1/gap)

A prevScoreHash tracks cumulative scores across chains of joins, allowing
multi-fragment chains to be scored consistently. The
replaceRMFragmentChainWithRefinement() function handles the complex case of
replacing a chain of RM-fragmented alignments with a single contiguous
refinement alignment — it walks the alignment strings character-by-character to
find exact breakpoint positions.

Stage D: Cycle 6 — Biological Fragment Joining (LINE/LTR/SINE)

As described in §1 above. The distance/identity criteria are class-specific:

 • LINEs: consensus gap allowed scales with avgLeftUnaligned (more 5' → more gap
   allowed), capped by divDiff and elementDistanceFactor. Fallback: gapMax =
   2500bp (×1.5 for exact name match).
 • LTRs: internal-internal gap ≤ 1234bp (5555bp for same name); LTR-LTR gap ≤
   220 − 20×ltrDistance; mixed pairs ≤ 350bp query gap with ≤ 2 intervening
   elements.
 • SINEs: consensus gap ≤ 100, query overlap ≤ 21, fallback gapMax = 2500bp.
 • Generic: same as SINEs but with gapMax adjusted by (15−elementDistance)/15.

Stage E: Cycle 9–10 — Recombinant LINE Joining & Poly-A Tail Attachment

Recombinant LINEs (Cycle 9): Special case for LINE/L1 elements that appear as
inversions (<— L1 — L1 —>), indicating recombination. Gap ≤ 20bp between
fragments, consensus gap < gapallowed where:


my $gapallowed = 175 - 20 * abs($div1 - $div2) - 5 * $gap;
$gapallowed += 50 if (same subfamily name);


Poly-A tail joining (Cycle 10): Attaches (A)n simple repeats to adjacent
Alu/L1/SVA annotations if:

 • Within 4bp of the element
 • Element has limited unaligned consensus (≤32bp for Alu, ≤26bp for L1/SVA)
 • Poly-A doesn't extend >30bp past consensus length
 • Same orientation rules (forward strand → A-rich, reverse → T-rich)

Special case handles incompletely excised poly-A tails where the element was
fragmented around the tail.

--------------------------------------------------------------------------------


3. Direct Comparison to SINEderella's CONFLICT/LEAK Logic

What SINEderella Does

 • CONFLICT: BED-overlap flag — a locus appears in regions.by_subfam.bed (where
   bedtools merge -c 4 -o distinct found >1 subfamily's step-1 hits
   overlapping). Purely positional; no score comparison.
 • LEAK: Runner-up consensus scored ≥90% of winner's bitscore. Purely
   score-ratio-based.
 • Resolution: None. Human always decides.

What ProcessRepeats Does

 • Automatic resolution through 9 cycles of score-based, containment-based, and
   name-compatibility-based decisions.
 • Biological domain knowledge encoded in scoring functions: LINE 5'/3' end
   ordering, LTR internal-vs-LTR component recognition, DNA transposon
   equivalence classes, poly-A tail attachment, recombinant LINE detection.
 • Post-hoc flagging via * for surviving overlaps, but most overlaps are already
   resolved by this point.

Does Automatic Resolution Produce Better Outcomes?

In ProcessRepeats' problem space: yes, largely. ProcessRepeats adjudicates hits
from a curated library where entries have known relationships (the
RepeatAnnotationData::lineHash lookup table, preProcData adjustments, repeatDB
equivalencies). The scoring functions encode decades of curation knowledge about
which subfamily names are compatible and how their consensus coordinates relate.
When scoreLINEPair rejects a join because a 3' end fragment precedes a 5' end
fragment, that's a biologically correct call that a human would also make — and
making it automatically saves enormous manual effort.

In SINEderella's problem space: automatic resolution would be dangerous.
SINEderella assigns copies to subfamilies where the subfamily boundaries
themselves may be uncertain — that's the whole point of the 10-cycle stochastic
voting. The CONFLICT flag exists precisely because overlapping subfamily search
hits at a locus may indicate either (a) a true chimeric/boundary sequence or (b)
a subfamily definition problem, and SINEderella cannot distinguish these
automatically. If SINEderella adopted ProcessRepeats' approach of picking the
higher-scoring hit and discarding the other, it would:

 1 Silently make wrong calls at subfamily boundaries. ProcessRepeats'
   scoreLINEPair Tier 3 (score 0.25) joins fragments based on query overlap ≥ 33
   with only shortHitNameCompatible (a prefix match) and consensusOverlap < 50.
   This is deliberately permissive — it assumes the library is correct and the
   fragments are real. SINEderella cannot make this assumption; a copy that
   overlaps two subfamilies' search hits might be a genuine member of either, or
   of neither.
 2 Lose information about subfamily definition quality. SINEderella's LEAK flag
   (runner-up ≥90% of winner) is specifically designed to surface cases where
   subfamily definitions are too close. ProcessRepeats' equivalent — the * flag
   — only fires when scores differ and stages match. If two subfamilies score
   nearly equally, ProcessRepeats would pick one and flag it; SINEderella flags
   it and defers, preserving the information that the subfamily definitions may
   need revision.
 3 Conflate artifact removal with ambiguity resolution. ProcessRepeats' Cycle 2
   removes exact duplicates and batch-overlap artifacts — these are
   unambiguously artifacts. But its Cycle 6 scoring functions make biological
   judgments about whether two fragments belong to the same element.
   SINEderella's CONFLICT flag doesn't distinguish artifact from ambiguity; it
   flags everything for human review, which is safer when the subfamily
   definitions themselves are in question.

Specific failure mode in ProcessRepeats that SINEderella's approach would catch:
scoreLTRPair's "last last chance" test joins LTR fragments when
$rightAnnot->getQueryStart() <= $leftAnnot->getQueryEnd() - 12 with
areLTRNamesCompat() == 1 (which can be a loose 0.5 MaLR-family match). This
means two LTR fragments overlapping by just 12bp with only loose name
compatibility get automatically joined. In a SINEderella-like system, this would
be a CONFLICT+LEAK case: the overlap is small, the name match is loose, and the
runner-up (the other LTR subfamily in the MaLR family) scored close to the
winner. A human would likely reject this join or at least flag it for closer
inspection.

Specific success in ProcessRepeats that SINEderella cannot replicate: The
isTooDiverged() function — giving up on joining when an intervening element has
>2× the current element's divergence — encodes a biological insight (highly
diverged intervening elements indicate the fragments are not from the same
insertion event). SINEderella has no equivalent; its CONFLICT flag is purely
positional and doesn't consider divergence. This is a case where automatic
resolution based on biological knowledge is strictly better than flagging.

Assessment

ProcessRepeats' automatic resolution is appropriate for its use case (curated
library, known relationships, production-scale masking) but would be actively
harmful if transplanted into SINEderella's subfamily-assignment pipeline. The
right lesson is not "adopt automatic resolution" but "adopt the signals
ProcessRepeats uses for its decisions as additional flagging criteria in
SINEderella's postprocessing."

--------------------------------------------------------------------------------


4. Concrete Borrowable Ideas

 • Divergence-difference as a confidence signal (from isTooDiverged(), used in
   Cycles 5–6): SINEderella's step 3 postprocess could compute the % divergence
   difference between a copy and its assigned consensus vs. the runner-up
   consensus. If the runner-up has >2× the divergence of the winner, the
   assignment is firm; if the divergences are similar, escalate the LEAK flag
   severity. Currently LEAK only uses bitscore ratio; adding divergence ratio
   would catch cases where bitscores are similar but one consensus is clearly a
   better evolutionary match.
 • Backward-looking best-match check (from Cycle 6, the $revIter loop after
   finding a forward match): SINEderella's LEAK flag only compares the winner
   vs. the single runner-up. ProcessRepeats checks whether any intervening
   element would be a better match to the candidate than the current element.
   SINEderella could implement an analogous check: for each assigned copy, look
   at nearby copies (within some window) assigned to other subfamilies and check
   whether any of them score higher against the current copy's assigned
   consensus than the current copy does. This would catch cases where a copy is
   assigned to subfamily A but a nearby copy assigned to subfamily B is actually
   a better match to A's consensus — a signal of misassignment that LEAK alone
   misses.
 • Multi-tier confidence scoring instead of binary flags (from scoreLINEPair's
   1.0/0.5/0.25 tiers): SINEderella's CONFLICT and LEAK are binary.
   ProcessRepeats' scoring functions return graduated values, and the final
   score is further adjusted by conOverlapFactor or 1/elementDistance.
   SINEderella could replace binary CONFLICT/LEAK with a continuous confidence
   score: e.g., confidence = 1 - (runnerup_bitscore / winner_bitscore), with
   CONFLICT regions adding a penalty and divergence ratio adding a multiplier.
   This would let downstream filtering use thresholds rather than binary
   inclusion/exclusion.
 • Containment-based deduplication of assignments (from Cycle 9, the containment
   removal block): If SINEderella assigns two overlapping copies to the same
   subfamily and one is completely contained within the other, the contained
   copy adds no information. SINEderella could flag or remove contained
   assignments in step 3, reducing noise in the per-subfamily divergence
   distributions (step 4) and cross-species alignments (step 5).
 • Element-distance tracking as a penalty factor (from Cycle 6,
   $elementDistanceFactor = 1 - (elementDistance-1)/30): SINEderella's CONFLICT
   flag treats all overlapping-hit loci equally. ProcessRepeats penalizes joins
   when many intervening elements separate the two fragments. SINEderella could
   weight CONFLICT severity by the number of other subfamily assignments between
   the overlapping hits — a locus where two subfamilies' hits are directly
   adjacent is a more plausible boundary case than one where they're separated
   by 10 other assignments.
 • The * post-resolution overlap flag concept (from generateOutput()):
   SINEderella's CONFLICT flag fires pre-assignment (based on step-1 search hit
   overlap). ProcessRepeats' * flag fires post-resolution (based on final
   annotation overlap with score comparison). SINEderella could add a
   post-assignment overlap check: after step 2 voting is complete, flag any copy
   whose final assigned interval overlaps another copy's assigned interval at a
   different subfamily with a score within some ratio. This would catch
   conflicts that arise from the assignment process itself, not just from step-1
   search overlap.
 • Do NOT adopt automatic resolution — adopt the signals instead (argument):
   ProcessRepeats' scoreLINEPair Tier 3 (score 0.25) and scoreLTRPair's "last
   last chance" test make joins with very loose criteria (12-33bp query overlap,
   prefix-only name match). These work because ProcessRepeats has a curated
   library and downstream cycles (7–10) that can undo bad joins. SINEderella has
   no such safety net — a wrong automatic assignment propagates to step 4
   (divergence plots) and step 5 (cross-species alignment) silently. Instead of
   adopting the resolution logic, SINEderella should adopt the criteria as
   flagging inputs: use shortHitName prefix matching to detect near-duplicate
   subfamily names, use consensusOverlap to detect subfamilies with overlapping
   consensus coordinates, and use divDiff to detect subfamilies with very
   different divergence levels at the same locus. These would enrich the
   CONFLICT/LEAK flags with biological signal without making automatic
   decisions.
 • bpHitperbpQuery ratio for insert detection (from Cycle 9, the insert-exposure
   logic): When ProcessRepeats fragments an annotation around an insert, it
   calculates bpHitperbpQuery = (subjEnd - subjStart + 1) / lengthQmatch to
   distribute consensus coordinates across fragments. SINEderella could use a
   similar ratio in step 3 to detect chimeric assignments: if a copy's alignment
   to its assigned consensus has a very different bpHitperbpQuery ratio than the
   consensus length would predict, the copy may be a chimera or a boundary
   sequence — a signal that LEAK alone might miss if the chimera happens to
   score well against both halves.



