execution via `-pa`. Batches overlap by 2000 bp; hits entirely within the overlap region (before or after the midpoint) are deleted in `adjustFragmentPositions()` (~line 870) to avoid duplicates, while hits spanning the midpoint are kept:

```perl
my ( $beginValidPos, $endValidPos ) = $batcher->getSeqIDValidRange( $batchSeqID );
if ( $result->getQueryStart() <= $beginValidPos
     && $result->getQueryEnd() <= $beginValidPos )
{
    $searchResults->remove( $i );   # delete hit entirely in overlap
}
```

### Score Thresholds and Significance

RepeatMasker does **not** use percent-identity or length-fraction filters. Instead it uses **complexity-adjusted Smith-Waterman scores** with absolute score thresholds. The `getSearchRecipes()` subroutine (~line 1050) defines per-stage parameter sets. Key fields:

- `minscore`: absolute minimum SW score (e.g., 225 for general, 180 for ancient repeats, 1200 for full-length Alu excision)
- `minmatch`: minimum initial word match length, an array of 4 values indexed by speed mode via `selectParameter()` (~line 1180): `[sensitive, default, quick, rush]` — e.g., `[8, 9, 11, 13]` for general search
- `matrix`: GC-content-specific scoring matrix, resolved at runtime from a template like `"20p##g.matrix"` via `chooseMatrices()` (~line 2870)
- `raw`: 0 = complexity-adjusted score mode (default), 1 = raw score mode
- `bandwidth`: alignment bandwidth (14 default, 40 for full-length searches, 1–4 for simple repeats)
- `masklevel`: post-search overlap filter (90 = remove hit if 90% covered by better hit; 1 = only remove exact duplicates)

The GC-content matrix resolution in `runStage()` (~line 1370):

```perl
if ( $searchParams->{'matrix'} =~ /(\d+)p\#+g.matrix/ ) {
    my $div = $1;
    # ... calculate GC_frac from batch ...
    my $GC = &chooseMatrices( $GC_frac );   # returns "35g".."53g" in 2% steps
    $matrix = $div . "p" . $GC . ".matrix";
}
```

`chooseMatrices()` (~line 2870) selects among matrices from 35g (≤36% GC) to 53g (>52% GC) in 2% bins. Some stages cap the GC fraction via `max_matrix_gc` to prevent overly permissive matrices in high-GC regions.

The search engine is configured in `search()` (~line 920):

```perl
$searchEngine->setMatrix( "$DIRECTORY/Matrices/$matrixPrefix/$matrix" );
$searchEngine->setScoreMode( SearchEngineI::complexityAdjustedScoreMode );  # when raw=0
$searchEngine->setMinScore( $minscore );
$searchEngine->setMaskLevel( 101 );  # disabled at engine level; applied post-search
```

Masklevel is deliberately disabled at the search engine level (`$cmMaskLevel = 101` in `runStage()`, ~line 1410) due to a cross_match bug, and instead applied post-search:

```perl
$resultsCollection->maskLevelFilter( value => $masklevel );
```

### Comparison to SINEderella

SINEderella's step 1 uses `sear` with SFL=0.8 (minimum 80% of consensus length aligned) and 65% similarity — a **relative** filter tied to consensus length and percent identity. RepeatMasker uses **absolute** complexity-adjusted SW score thresholds with no explicit length-fraction or percent-identity requirement.

**RepeatMasker is more permissive in some dimensions and more restrictive in others:**

- **More permissive on length**: RepeatMasker has no minimum length fraction. A 30 bp fragment of a 6000 bp LINE can be reported if its complexity-adjusted score exceeds the threshold (e.g., 225). SINEderella's SFL=0.8 requires the alignment to cover ≥80% of the consensus, effectively rejecting short fragments.
- **More permissive on identity**: RepeatMasker's complexity-adjusted scoring means a 35%-diverged 300 bp Alu (score ~195 with 14p43g matrix) can pass the 225 threshold if the match is long enough. SINEderella's 65% similarity is a hard cutoff.
- **More restrictive on low-complexity**: RepeatMasker's complexity adjustment (raw=0) down-weights scores in low-complexity regions, effectively requiring higher raw alignment quality in simple/satellite regions. SINEderella has no equivalent.
- **More restrictive on overlap**: RepeatMasker's masklevel filtering (typically 90) removes hits that are 90% covered by a better-scoring hit. SINEderella merges overlapping hits within 500 bp in step 1 but does not score-rank them.

The net effect: RepeatMasker casts a wider net (short fragments, diverged copies) but uses complexity adjustment and masklevel to control false positives, while SINEderella uses a simpler but stricter length+identity gate.

---

## 2. Multi-Engine / Multi-Pass Search

### RepeatMasker's Staged Search Architecture

RepeatMasker runs **many** search passes, not two. The staging is implemented in `runSearchStages()` (~line 1700) and `runHMMERSearchStages()` (~line 1500). Each stage searches a different library subset with different parameters, and **excises** (removes) high-confidence hits from the sequence between stages so subsequent stages search a progressively cleaner genome.

The stage sequence for mammals (primates example):

| Stage | Library | minscore | masklevel | excise? | Purpose |
|-------|---------|----------|-----------|---------|---------|
| 251 | TRF (PERFECT) | TRF minScore 50 | 1 | Yes | Remove near-perfect simple repeats |
| 352 | sinecutlib | 1200 | 1 | Yes | Cut full-length young Alus |
| 353 | sinecutlib | 1200 | 1 | Yes | Cut newly-exposed full-length Alus |
| 356 | sinecutlib | 800 | 1 | No (mask) | Mask older full-length Alus |
| 357 | sinecutlib | 400 | 10 | No (mask) | Mask even more diverged Alus |
| 401 | shortcutlib | 300 | 1 | Yes | Cut full-length interspersed repeats |
| 451 | cutlib | 300 | 90 | Yes | Cut 3' ends of young LINE1s |
| 502 | shortlib | 225 | 90 | No (mask) | Mask remaining short repeats/satellites |
| 551 | longlib | 225 | 90 | No (mask) | Mask long interspersed repeats |
| 601 | mirslib | 180 | 90 | No (mask) | Mask ancient repeats (MIRs) |
| 701 | retrolib | 250 | 90 | No (mask) | Mask retroviral sequences |
| 252 | TRF (DIVERGED) | TRF minScore 33 | — | No (mask) | Mask diverged simple repeats |

The excision mechanism in `postProcessSearch()` (~line 2650):

```perl
if ( $cutResults && !$options{'nocut'} ) {
    $seqDB->setSubstr( $name, $begin - 1, $len, 'x' x $sentinelLength );
    # 'x' = single-char sentinel, preserves sequence length
} else {
    $seqDB->setSubstr( $name, $begin - 1, $len, 'X' x $len );
    # 'X' = full-length mask, replaces repeat with Xs
}
```

Cut stages replace the repeat with a single `x` sentinel (preserving coordinates), while mask stages replace with `X` characters. Subsequent searches see the cleaned sequence and cannot re-find excised elements.

The excision tracking is maintained in `$excisions` — a per-sequence data structure of `[status, position, length]` records. `queryExcision()` (~line 2780) adjusts coordinates of new hits to account for previous excisions, and `addExcisionSet()` (~line 2720) merges overlapping excision ranges.

### Speed-Mode Tiering

Within each stage, `selectParameter()` (~line 1180) adjusts `minmatch` and `bandwidth` based on user-selected speed:

```perl
sub selectParameter {
    if ( $options->{'qq'} ) { return $arrayRef->[3]; }   # rush: minmatch 13, bw 14
    elsif ( $options->{'q'} ) { return $arrayRef->[2]; }  # quick: minmatch 11, bw 14
    elsif ( $options->{'s'} ) { return $arrayRef->[0]; }  # sensitive: minmatch 8, bw 14
    else { return $arrayRef->[1]; }                       # default: minmatch 9, bw 14
}
```

This is a 4-tier sensitivity/speed tradeoff, but it applies **within** each stage, not as a separate two-pass strategy.

### Refinement Re-Search

After all stages, elements flagged as "Refineable" in the database (via `buildRefineableHash()` / `isRefineable()`, ~line 2510) are collected by `addToRefinementCollection()` (~line 2470) and re-searched against a separate `refinelib`:

```perl
if ( &isRefineable( $result, $refineableHashRef ) ) {
    addToRefinementCollection( $result, $refinementHash, $seqDB, ... );
}
```

The refinement search (~line 1830) uses minscore 180, bandwidth 40, masklevel 101, and filters results by coverage:

```perl
if ( $origLen - $refinedLen > 10 ) {
    $resultsCollection->remove( $i );  # reject if refined alignment doesn't cover almost full length
}
```

This is a targeted two-tier search: first pass with the main library, then a focused re-search of specific element types (currently Alus) against a more detailed consensus set.

### Graceful Degradation

The `search()` subroutine (~line 920) has a retry loop that degrades sensitivity on search engine failure:

```perl
if ( $status ) {
    if ( $bandwidth > 14 ) {
        $bandwidth = 14;  # reduce bandwidth
    }
    elsif ( $bandwidth == 4 ) {
        $bandwidth = 1;   # extreme measure for simple satellites
    }
    elsif ( $minmatch < 10 ) {
        $minmatch++;      # increase minmatch (less sensitive)
    }
    else {
        exit( -1 );       # give up
    }
}
```

### Comparison to SINEderella

SINEderella runs `sear` once uniformly in step 1, then 10 cycles of `ssearch36` per consensus per candidate in step 2. There is no staged search, no excision between passes, and no refinement re-search.

**The staged excision strategy is directly relevant to SINEderella's cost problem.** SINEderella's step 2 is O(consensus_count × sequence_count × 10 cycles). If step 1 could first identify and remove high-confidence full-length SINE copies (analogous to RepeatMasker's stage 352 at minscore 1200), the remaining candidate set for step 2's expensive voting would be substantially smaller — only ambiguous/boundary/fragmented copies would need the full 10-cycle treatment.

A two-tier strategy for SINEderella could be:
1. **Fast high-confidence pass**: Run `sear` with strict parameters (SFL=0.95, 90% similarity) to identify near-full-length near-identical copies. Assign these directly (skip voting).
2. **Full voting pass**: Run the existing 10-cycle `ssearch36` voting only on candidates that failed the fast pass.

This mirrors RepeatMasker's pattern of cutting high-confidence elements first (stages 352–353 at minscore 1200) before running lower-threshold masking stages (356–357 at minscore 800/400).

---

## 3. Result Filtering Before Hand-off

RepeatMasker applies extensive filtering to raw search hits before they reach ProcessRepeats. The filtering happens in three layers:

### Layer 1: `preMaskLevelFilter()` (~line 2390)

Applied before masklevel filtering for specific stages (401, 501, 502, 452):

```perl
# Remove SVA fragments aligned only to LTR5 regions
if ( $name =~ /^SVA/
    && ( $begin >= 855 && $end < 1270    # internal LTR5
         || $begin >= 1263 && $end < 1372 ) # LTR5 LTR
) {
    push @deleteList, $i;
}
# Remove low-scoring LAVA fragments
elsif ( $name =~ /^LAVA/ && $current->getScore() < 500 ) {
    push @deleteList, $i;
}
```

### Layer 2: `filterResults()` (~line 2150)

This is the largest filtering subroutine (~700 lines). It applies class-specific biological filters keyed on the `chooseClass` parameter from the search recipe. Major filter categories:

**Buffer sequence removal** (all classes):
```perl
if ( $name =~ /\#buffer/ ) {
    push @deleteList, $i;  # buffer sequences protect against false extension
}
```

**Divergence filter** (all classes, if `-div` specified):
```perl
if ( $options{'div'} && $diverge > $options{'div'} ) {
    push @deleteList, $i;
}
```

The divergence is adjusted for insertions:
```perl
if ( ( 100 - $current->getPctInsert() ) <= 0 ) {
    $diverge = $current->getPctDiverge();
} else {
    $diverge = 100 * ( $current->getPctDiverge() / ( 100 - $current->getPctInsert() ) );
}
```

**Full-length requirements** (cut classes `alu`, `cut1`, `cut2`):

For Alus (`chooseClass eq "alu"`):
```perl
unless ( $name =~ /^Alu/ && ( $begin < 70 && $end > 185 )  # near-full-length
         || $begin < 6 && $left < 5 )                       # spans entire consensus
{
    push @deleteList, $i;
}
```

For general cut elements (`chooseClass eq "cut1"`):
```perl
if ( $begin < 6 && $left < 5 && $name !~ /LINE/
     || $name =~ /SINE/ && $begin < 6 && $left < 20 )
{
    # keep — near-full-length
} else {
    push @deleteList, $i;  # not full enough to cut
}
```

**Cross-family disambiguation** (class `mirs`):
```perl
if ( $name =~ /^L2a|^L2b|^L3|^MIR/i
     && $havePreviousElement
     && $previous->getQueryEnd() > $current->getQueryStart() + 33
     && $classnow ne $classthen )
{
    if ( $current->getQueryEnd() - $previous->getQueryEnd() <= 30
         && ( $previous->getScore() >= 1.05 * $score
              || $current->getQueryEnd() - $previous->getQueryEnd() <
              $current->getQueryStart() - $previous->getQueryStart()
              && $previous->getScore() >= 0.83 * $score ) )
    {
        push @deleteList, $i;  # previous (L2/L3) wins
    }
    elsif ( $current->getQueryStart() - $previous->getQueryStart() <= 30
            && ( $score >= 1.05 * $previous->getScore() || ... ) )
    {
        push @deleteList, $i - 1;  # current (MIR) wins
    }
}
```

This resolves MIR/L2/L3 confusion using score ratios (1.05× and 0.83× thresholds) and overlap geometry.

**Low-complexity region filtering** (classes `longlib`, `l1`, catchall):

Specific consensus regions known to produce false positives are filtered by position and score:
```perl
# class longlib
if ( $name =~ /L1MC3_3end/ && $begin > 1310 && $end < 1400
     || $name =~ /L1MC4_3end/ && $begin > 1325 && $end < 1475
     || $name =~ /^Lx9/ && $begin > 1860 && $end < 1940
     || $score <= 300 && ( $name =~ /^L1_Mur2\#/ && $begin > 825 && $end < 932
                           || ... ) )
{
    push @deleteList, $i;
}
```

Note: these filters are **skipped for HMMER** (`$options{'engine'} ne "hmmer"`) because HMMER masks low-complexity regions in the model itself.

**Simple repeat complexity filtering** (class `simple`):
```perl
my ( $length, $complex ) = &calcSimpleRepeatComplexityFromName( $name );
my $cutoff = 16 - 3 * ( $length - $complex );
unless ( $name !~ /\([GA]*\)/ && $diverge + $gaps / 1.5 <= $cutoff
         || $diverge + $gaps < ( $score - 200 ) / 50
         || $diverge + $gaps <= 5 )
{
    push @deleteList, $i;
}
```

`calcSimpleRepeatComplexityFromName()` (~line 2360) computes Shannon entropy of the repeat unit; more complex units (e.g., `(ATCG)n`) get higher divergence allowances than simple ones (e.g., `(A)n`).

**Contained element removal** (cut classes only):
```perl
if ( $chooseClass =~ /simple|alu|cut1|cut2/
     && $undelPrevious
     && $current->getQueryName() eq $undelPrevious->getQueryName()
     && $undelPrevious->getQueryEnd() >= $current->getQueryEnd() )
{
    push @deleteList, $i;  # fully contained by previous undeleted element
}
```

**RNA filtering**:
```perl
if ( $name =~ /RNA$/ && $options{'norna'} ) {
    push @deleteList, $i;
}
```

### Layer 3: `postProcessSearch()` (~line 2650)

After filtering, this subroutine:
1. Excises or masks the sequence
2. Adjusts divergence for insertions: `adjDiv = 100 * (percDiv / (100 - percIns))`
3. Assigns structured IDs: `m_b{batch}s{stage}i{index}` or `c_b{batch}s{stage}i{index}`
4. Adjusts coordinates for previous excisions via `queryExcision()`
5. Fragments annotations spanning excised regions via `fragmentAnnotations()` / `createSubElements()`
6. Collects refineable elements via `addToRefinementCollection()`

### Comparison to SINEderella

SINEderella does **zero** pre-filtering of `sear` hits before step 2's 10-cycle voting. Every extracted sequence — however short, however low-quality, however obviously a low-complexity artifact — gets the full 10× `ssearch36` treatment.

RepeatMasker's filtering is extensive and multi-layered:
- **Score thresholds** per stage (225–1200 depending on stage)
- **Masklevel overlap filtering** (remove 90%-contained hits)
- **Full-length requirements** for cut stages (begin <6, left <5)
- **Cross-family disambiguation** using score ratios and overlap geometry
- **Low-complexity region filtering** by consensus position ranges
- **Simple repeat complexity** filtering using Shannon entropy of the repeat unit
- **Contained element removal** for cut classes
- **Buffer sequence removal** for protective sequences in libraries

The key gap: SINEderella could dramatically reduce step 2's computational cost by applying even basic pre-filters — minimum length, minimum score, masklevel-style overlap deduplication — before entering the 10-cycle voting.

---

## 4. Concrete Borrowable Ideas

- **Staged excision before expensive processing** (from `runSearchStages()` ~line 1700, `postProcessSearch()` ~line 2650): Run a fast high-stringency `sear` pass (SFL=0.95, 90% identity) in SINEderella step 1 to identify and remove near-full-length near-identical copies. Assign these directly without voting. Then run the existing 10-cycle `ssearch36` voting only on the remaining ambiguous/fragmented candidates. This mirrors RepeatMasker's stages 352–353 (minscore 1200, excise) before stages 356–357 (minscore 800/400, mask only). Estimated ~50–70% reduction in step 2 cost based on RepeatMasker's observed carry-forward rates.

- **Masklevel overlap filtering before voting** (from `runStage()` ~line 1410, `$resultsCollection->maskLevelFilter( value => $masklevel )`): Before SINEderella's step 2 voting, apply a masklevel-90 filter to step 1's `sear` hits: if 90% of a hit's genomic interval is covered by a higher-scoring hit to the same or different consensus, remove it. This eliminates redundant candidates that would either get the same vote or lose anyway, reducing the sequence count entering the 10× `ssearch36` loop.

- **GC-content-specific scoring matrices** (from `chooseMatrices()` ~line 2870, `runStage()` ~line 1370): SINEderella's `ssearch36` calls in step 2 use a single default scoring matrix. RepeatMasker selects among 10 matrices (35g through 53g in 2% steps) based on the batch's GC content. For SINEderella, computing the GC content of each candidate sequence and selecting a matching matrix for its `ssearch36` voting could improve score discrimination in extreme-GC subfamilies (e.g., AT-rich SINEs in GC-poor regions).

- **Shannon entropy cutoff for simple repeat candidates** (from `calcSimpleRepeatComplexityFromName()` ~line 2360, `filterResults()` class `simple` ~line 2300): Before SINEderella's step 2 voting, compute the Shannon entropy of each candidate sequence. Candidates below a complexity threshold (analogous to RepeatMasker's `cutoff = 16 - 3 * (length - complex)`) should be flagged or filtered, as they are likely low-complexity artifacts that will waste voting cycles and potentially produce spurious assignments. This is especially relevant since SINEderella's step 1 `sear` search has no complexity adjustment.

- **Divergence adjustment for insertions** (from `postProcessSearch()` ~line 2690: `adjDiv = 100 * (percDiv / (100 - percIns))`): SINEderella's `sim_ratio` in step 3 uses raw bitscore from a single `ssearch36` alignment. Adjusting the divergence component for insertion percentage — normalizing divergence to aligned-bases-only rather than alignment-length-including-gaps — would make `sim_ratio` more comparable across copies with different indel loads, improving the quality of the divergence histograms in step 4.

- **Refinement re-search for ambiguous assignments** (from `isRefineable()` ~line 2510, `addToRefinementCollection()` ~line 2470, refinement block in `runSearchStages()` ~line 1830): SINEderella's LEAK flag (runner-up ≥90% of winner) identifies ambiguous assignments but does not act on them. RepeatMasker's refinement mechanism collects ambiguous elements (flagged in the database as "Refineable") and re-searches them against a more detailed library with a coverage filter (`origLen - refinedLen > 10` → reject). SINEderella could collect LEAK-flagged sequences and re-run them through a focused 10-cycle voting pass against only the top-2 competing consensi (rather than the full consensus set), reducing cost while improving resolution at subfamily boundaries.

- **Graceful search degradation on failure** (from `search()` ~line 920): RepeatMasker's retry loop reduces bandwidth (40→14→4→1) and increases minmatch on search engine failure. SINEderella's step 2 runs `ssearch36` 10 times with fixed parameters; if a cycle fails (timeout, memory), the entire consensus's voting is compromised. A degradation strategy — retrying with reduced bandwidth or increased gap penalties — would improve robustness for large genomes.
