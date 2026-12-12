atMasker (`-qq -noint -no_is`), which masks simple repeats, tandem repeats, and low-complexity regions. Then, for each masked consensus:

```perl
$seq =~ s/[Nn]/\#/g;
my $numAmbig = ( $seq =~ tr/\#/\#/ );
if ( $numAmbig > 0 ) {
    if ( length( $seq ) - $numAmbig < 40 ) {
        $simpleRepeats{$seqID} = [ $numAmbig, length($seq) ];
    }
}
```

Any consensus whose unmasked portion is < 40 bp is flagged as `Simple_repeat`. This is a cheap, fast gate that removes obvious junk before the expensive homology searches.

#### Stage 2: blastx against TE protein database (`blastxAnalysis()` + `chooseBestBlastX()`)

The masked consensi are searched with blastx against a curated TE protein library (extracted from FamDB/Dfam). The protein database entries use the naming convention `>name#class` (e.g., `>TWIFBIG#DNA/HAT-Ac`), with an optional `#ReverseORF` suffix indicating the protein is encoded on the antisense strand of the TE.

`blastxAnalysis()` parses the blastx output. For each query, it collects all subject hits with their score, p-value, orientation, alignment coordinates, and identity/positive counts. It then calls `chooseBestBlastX()`.

`chooseBestBlastX()` does the heavy lifting:

1. **Sorts matches** by alignment start (ascending) then score (ascending).
2. **Masklevel filtering** (80%): for each match, checks if it is overlapped by >80% by a better-scoring match (comparing both upstream and downstream matches). If so, the lower-scoring match is discarded.
3. **Class extraction**: parses `name#class` from the subject ID. The class string (e.g., `DNA/HAT-Ac`, `LINE/L1`, `LTR/ERV`) becomes the candidate classification.
4. **Orientation from `#ReverseORF`**: if the subject name contains `#ReverseORF`, the protein's frame orientation is flipped — this is how Gypsy LTR retrotransposons (which encode some proteins on the reverse strand) are handled.
5. **Class conflict resolution**: if multiple surviving matches imply different classes:
   - If both are `LTR/ERV*` → merge to `LTR/ERV`.
   - If one class is a prefix of the other → keep the more specific one.
   - Otherwise → mark as `Unknown` (increment `$classunknown`).
6. **Orientation conflict resolution**: if surviving matches disagree on orientation → set orientation to empty string (unknown).
7. Returns `(class, orientation, mostSignificantPValue)`.

The p-value threshold is 0.001 (`$cutoffP`), and the masklevel is 80%.

#### Stage 3: blastn against TE consensus library (`vsRMlibAnalysis()` + `conflictsolver()` + `matchprotanddnaclass()`)

The masked consensi are searched with rmblastn against a curated TE consensus library (also from FamDB/Dfam). Parameters: min score 250, gap init -25, gap ext -5, min match 7, complexity-adjusted score mode, masklevel 80.

`vsRMlibAnalysis()` processes the DNA search results:

1. Initializes the classification hash with the blastx results from Stage 2.
2. For each DNA search result, extracts the subject class from `id#class` format.
3. **Combines scores** for matches from the same subject that don't overlap by >90% — this accumulates evidence from multiple HSPs against the same TE family.
4. When the query changes, calls `conflictsolver()` to resolve the classification.

`conflictsolver()` picks the highest-scoring DNA match, but checks compatibility with the protein result:

1. Sorts DNA matches by combined score descending.
2. For each, calls `matchprotanddnaclass()` to check if the DNA class is compatible with the protein class.
3. If the top DNA match is compatible, it's chosen. If not, looks for a compatible match with at least 2/3 the top score.

`matchprotanddnaclass()` is the core conflict resolver. Its decision logic:

- **If protein class is "Unknown"** → use DNA classification, no conflict.
- **If protein has no orientation** → use DNA classification (unless DNA class is Unknown/Satellite/Other/Low_/Simple), no conflict.
- **If orientations agree**:
  - If classes match directly → no conflict.
  - If roots match (e.g., both `DNA*`) → check specific subfamily compatibility rules (HAT/AcHobo, Charlie, EnSpm, etc.) → if compatible, no conflict; otherwise pick the root class.
  - Special case: `LINE/BovB` vs `LINE/RTE` → use `LINE/RTE`.
  - Special case: both `LTR/ERV*` → use `LTR/ERV`.
  - If DNA class is `Unknown` or `Satellite` → use protein class.
  - Otherwise → pick based on score/p-value thresholds.
- **If orientations conflict**:
  - Use score thresholds: if DNA score < 333 and protein p-value < 0.00001 → protein wins. If DNA score ≥ 333 and protein p-value ≥ 0.00001 → DNA wins. If DNA score ≥ 250 and protein p-value < 0.0001 and classes agree → DNA wins.
  - If neither is convincing → `Unknown`.

**Special SINE handling** at the end of `matchprotanddnaclass()`:

```perl
if ( $class =~ /^SINE/ ) {
    if ( $class =~ /Cichlid$|Insectivore$|Mermaid$|Salmon$|Toad$|Tortoise$/ ) {
        $class = "SINE";
    }
}
elsif ( $class eq 'tRNA' ) {
    if ( $queryLen > 85 ) {
        $class = "SINE\?";
    }
}
```

This is the only structural heuristic in the entire classifier: if something is classified as tRNA but is longer than 85 bp, it's reclassified as "SINE?" — the assumption being that a true tRNA pseudogene would be short, while a SINE (which often contains a tRNA-derived head) would be longer.

#### Output

`changeconsensusfastafile()` writes the classified consensi, reverse-complementing any sequence whose orientation was determined to be "Minus". `changeStockholmFile()` does the same for Stockholm alignments, mapping RepeatMasker-style classifications to Dfam lineage strings via a large hardcoded hash `%rmToDfamClass`.

### Could a lightweight version serve as a sanity-check gate in SINEderella?

SINEderella assumes every input consensus is already correctly identified as a SINE and correctly labeled by subfamily. A lightweight sanity-check gate could catch mislabeled inputs:

1. **Simple-repeat pre-filter** (Stage 1 logic): Run RepeatMasker or a simpler low-complexity detector (e.g., dust/seg) on each input "SINE" consensus. If >X% of the sequence is masked, flag it as "likely not a real SINE — possible simple repeat." This is extremely cheap and would catch the most common mislabeling error.

2. **tRNA length check** (from `matchprotanddnaclass()`): If a user-supplied "SINE" consensus is < 85 bp and appears to be a tRNA fragment, flag it. Conversely, if it's > 85 bp and classified as tRNA by homology, that's expected for a SINE. This is a one-line check.

3. **Protein-coding potential check** (from Stage 2): Run blastx (or a faster ORF finder + protein search) against a TE protein database. A real SINE should NOT have significant protein hits (SINEs are non-autonomous, transcribed by pol III, and don't encode proteins). If a "SINE" consensus has a strong blastx hit to a TE protein, it's likely mislabeled — it might be a LINE, LTR, or DNA transposon fragment. This is the most informative check but also the most expensive.

4. **Orientation sanity from protein evidence** (from `#ReverseORF` mechanism): Not directly applicable to SINEs (which don't encode proteins), but the principle of cross-checking orientation from independent evidence is sound. SINEderella could cross-check the orientation implied by its `sear` search hits against the orientation implied by flanking TSDs (if TSD detection were added — see §2).

The full RepeatClassifier pipeline (blastx + blastn + conflict resolution) is too heavy for a sanity-check gate, but the simple-repeat pre-filter and the tRNA length check together would be a ~5-minute addition that catches the most obvious mislabeling errors.

---

## 2. TSD Detection (TSD.pl)

### How TSD.pl finds target site duplications

TSD.pl operates on `.ali` files produced by Linup or `extracttomultaln`. These files contain, for each TE copy in a multiple alignment, the flanking bases on both sides. The format is:

```
copy_name    position    flanking_bases
```

Each copy appears in two entries: one for the left (5') flanking bases and one for the right (3') flanking bases. The flanking bases may contain `Z` and `H` characters representing alignment padding/gaps.

#### Parsing (the `while (<>)` loop)

The parser is a state machine with states: `$nextisleft`, `$nextisright`, `$extend`, `$skip`.

**Left flank extraction:**
- When a line's flanking field starts with ZH padding followed by a real base (`/^([ZH]+)[ACGTNX]/`), the script records `$lengthPad` (the padding length) and sets `$nextisleft = 1`.
- On the next line (with `$nextisleft` set), it extracts exactly `$lengthPad` bases from the pattern `/\d\s([ACGTNX]{$lengthPad})/` and stores them in `%beg{$name}`.
- If the pattern doesn't match (too many spaces = copy didn't extend to the beginning), it resets `$nextisleft`.

**Right flank extraction:**
- When a line's flanking field ends with ZH padding (`/(\S*?)([ZH]+)$/`), the script records `$skip` (non-padding characters before the ZH run) and `$lengthPadend` (the ZH run length). If `$lengthPadend < $lengthPad`, it sets `$extend = 1` (the right padding is shorter than the left, meaning the right flanking sequence may wrap to the next line).
- On the next line (with `$nextisright` set), it extracts `$lengthPadend` bases after skipping `$skip` characters: `/\d \S{$skip}([ACGT]{$lengthPadend})/`.
- If `$extend` is set, subsequent lines' flanking fields are appended to `$end{$name}`.

**Reset:** When a line has no third field (`$bit[2]` is empty), all state variables are reset.

#### Scoring (the `foreach my $name` loop)

For each copy with both left (`%beg`) and right (`%end`) flanking sequences:

```perl
for (my $i = 0; $i <= $#left; ++$i) {
    my $length = $i+1;
    for (my $j = 0; $j <= $i; ++$j) {
        my $k = $#left-$i+$j;
        $score{$length} += &calc($left[$k], $right[$j]) if $left[$k] && $right[$j];
    }
    $score{$length} += $length*(6.9);
}
```

For each candidate TSD length L (from 1 to the full flanking length):
- Compares the **last L bases of the left flank** (indices `total_length - L` through `total_length - 1`) with the **first L bases of the right flank** (indices `0` through `L - 1`).
- This is the correct comparison for TSD detection: the 3' end of the 5' flank is the 5' copy of the TSD, and the 5' end of the 3' flank is the 3' copy of the TSD.

#### Scoring matrix (`calc()`)

| Comparison | Score |
|---|---|
| N vs anything | 0 |
| A/T match | +9 |
| G/C match | +10 |
| Transition (A↔G, C↔T) | -6 |
| A/T vs A/T mismatch | -17 |
| Other transversion | -15 |

The scoring distinguishes transitions from transversions (transitions are less penalized, reflecting their higher frequency in real TSDs). G/C matches score slightly higher than A/T matches, reflecting the higher information content of G/C positions.

#### Background correction

After scoring each length, the script adds `$length * 6.9`:

```perl
$score{$length} += $length*(6.9);
```

The comment explains: at ~42-45% GC content, the expected random match score per position is approximately -6.9 (for both AT and GC backgrounds). Adding +6.9 per position shifts the baseline so that **random sequences score ~0** and **true TSDs score positive**. This is a simple but effective normalization.

#### Final output

```perl
my $score = int($score{$len}/$len+0.5);
print "$len $score\n";
```

Reports the average score per position (rounded) for each TSD length. The user inspects the output to find the length with the highest positive score — that's the putative TSD length.

#### Key observations

- **No fixed TSD length**: all lengths from 1 to the full flanking sequence length are scored. The flanking length is determined by the input `.ali` file (how much flanking was included in the alignment).
- **No minimum/maximum TSD length constraint**: the script doesn't filter by length; it reports all lengths and lets the user decide.
- **No statistical significance test**: the background correction makes random sequences score ~0, but there's no p-value or E-value calculation. The user must judge significance from the score magnitude.
- **Per-copy, not per-family**: the script scores TSDs for each copy independently. There's no aggregation across copies to find a consensus TSD length for the family.
- **No mismatch tolerance parameter**: the scoring matrix implicitly handles mismatches through negative scores, but there's no explicit "allow N mismatches" parameter.

### Comparison to SINEderella

SINEderella never uses TSDs at all. Its entire notion of "is this a real SINE subfamily member" is alignment bitscore vs. a consensus, with stochastic-noise control via repeated voting. TSDs are a completely orthogonal structural signal:

- TSDs confirm that a candidate insertion is a real TE (not a random genomic match).
- TSD length is family-specific (e.g., 2 bp for MITEs, 4-5 bp for hATs, 5 bp for PIF/Harbinger, 7-8 bp for Tc1/mariner, 9 bp for Helitrons, variable for SINEs depending on the partner LINE).
- TSD consistency across copies within a subfamily is a quality signal — if all copies have the same TSD length, the subfamily is likely real; if TSD lengths are random, the "subfamily" may be a chimera or misannotation.

SINEderella could use TSD detection as an additional quality signal in Step 3 (postprocessing), alongside the existing sim_ratio, LEAK, and CONFLICT flags.

---

## 3. Boundary Extension (extendFlankingSeqs.pl)

### How extendFlankingSeqs.pl decides extension boundaries

The script takes a crossmatch `.out` or `.align` file (alignments of genomic sequences against a reference/consensus) and extends the aligned ranges by a user-specified number of flanking bases, then extracts the extended sequences from a 2bit database.

#### Input

- `-flank #` or `-left_flank #` / `-right_flank #`: how many bp to extend (default 100 each side).
- `-gap #`: merge ranges separated by up to this many bp (default 0).
- `-shrink`: allow shrinking ranges to alignment + flank (default: never shrink).
- `-database <2bit file>`: the genome to extract sequences from.
- `-input <crossmatch file>`: the alignments.
- `-output <fasta file>`: where to write extracted sequences.

#### Coordinate conversion (`addFlankingSequence()`)

The script parses each crossmatch alignment line to extract:
- Query name (e.g., `DS497995.1:134929-141580_R`), which encodes the genomic source coordinates.
- Alignment start/end in the query.
- Alignment orientation (`+` or `C` for reverse).
- Remaining bases in the query after the alignment (`align_remain`).

It then extracts the genomic source coordinates from the query name using two patterns:
- `id_start_end_R` (underscore-separated)
- `id:start-end_R` (colon/dash-separated)

The `R` suffix indicates reverse orientation.

**Global coordinate calculation:**

If the seqRecord (genomic source) is forward:
```
globalStart = seqRecordStart + align_start - 1
globalEnd   = seqRecordStart + align_end - 1
```

If the seqRecord is reverse:
```
globalStart = seqRecordEnd - align_end + 1
globalEnd   = seqRecordEnd - align_start + 1
```

#### Extension logic

The extension amount depends on whether the alignment orientation matches the seqRecord orientation:

**If orientations match** (both forward or both reverse):
- Extend left by `$flankleft`, right by `$flankright`.
- Check: `leftUnextendable++` if `globalStart == 1` (already at chromosome start).
- Check: `rightUnextendable++` if `globalEnd == seqRecordLen` (already at chromosome end).

**If orientations differ**:
- Swap: extend left by `$flankright`, right by `$flankleft`.
- The unextendable checks are also swapped.

**Clamping:**
```perl
$globalStart = 1 if ( $globalStart < 1 );
$globalEnd = $seqRecordLen if ( $globalEnd > $seqRecordLen );
```

#### Adequacy check (the key decision: extend or not?)

After computing the extended coordinates, the script checks whether the existing flanking sequence in the query is already adequate:

For forward alignment:
```perl
if ( $align_start-1 >= $flankleft ) {
    $leftAdequate++;
    unless ( $options{'shrink'} ) {
        if ( $seqRecordOrient eq "+" ) {
            $globalStart = $seqRecordStart;
        } else {
            $globalEnd = $seqRecordEnd;
        }
    }
}
if ( $align_remain >= $flankright ) {
    $rightAdequate++;
    unless ( $options{'shrink'} ) {
        if ( $seqRecordOrient eq "+" ) {
            $globalEnd = $seqRecordEnd;
        } else {
            $globalStart = $seqRecordStart;
        }
    }
}
```

The logic: if the query sequence already has at least `$flankleft` bases before the alignment start (`align_start - 1 >= flankleft`), then the left side is "adequate" — the existing flanking sequence is sufficient. In this case, unless `-shrink` is specified, the script reverts to the original query boundary (`seqRecordStart` or `seqRecordEnd`) instead of the extended coordinate.

This is the key design decision: **don't extend if the existing flanking is already enough**. The alignment may not extend to the edge of the query sequence, meaning the query already contains flanking sequence beyond the alignment. If that flanking sequence is at least as long as the requested flank, there's no need to extend further.

For reverse alignments, the left/right adequacy checks are swapped (since the alignment is on the opposite strand).

#### Range merging

After computing all extended ranges, the script merges overlapping ranges:

```perl
foreach my $range ( sort {$a->[0] <=> $b->[0] || $a->[1] <=> $b->[1] } @{$ranges{$id}} ) {
    if ( defined $prevStart ) {
        next if ( $start == $prevStart && $end == $prevEnd );
        if ( $start <= $prevEnd + $gapTolerance ) {
            $start = $prevStart;
        } else {
            # save previous range, start new one
        }
    }
    # ...
}
```

Ranges are sorted by start position. Overlapping ranges (or ranges within `$gapTolerance` bp) are merged. The orientation of the first range in a merged set is kept (with a TODO comment noting this should be improved to use the max count of +/- strand ranges).

#### Sequence extraction

The merged ranges are written to a temporary file in `id:start-end` format (zero-based, half-open), then `twoBitToFa -seqList=<file>` extracts the sequences. Sequences on the minus strand are reverse-complemented:

```perl
if ( $orientArr[$idx] eq "-" ) {
    $seq = reverse( $seq );
    $seq =~ tr/ACGTYRMKHBVD/TGCARYKMDVBH/;
    $outID .= "_R";
}
```

The output ID format is `id:start-end` (one-based, fully closed) with `_R` suffix for reverse orientation.

#### Statistics

The script reports:
- Total sequence regions (after merging)
- Total alignments (before merging)
- Left/right edge: how many alignments needed extension, how many were unextendable (at chromosome boundary)

### Comparison to SINEderella

SINEderella's step 1 extraction boundary is whatever `sear` + `bedtools merge` produced — it's final and never revisited. This has several consequences:

1. **No adequacy check**: SINEderella doesn't check whether the extracted candidate sequence already has sufficient flanking sequence. If `sear` finds a hit from position 100-500, the extracted sequence is exactly 100-500 (plus whatever `bedtools merge` combined). There's no mechanism to extend or check if the boundaries are adequate.

2. **No boundary refinement**: SINEderella never revisits extraction boundaries. If a SINE copy is truncated in the genome (e.g., a 300 bp SINE where only 200 bp is recognizable), the extracted sequence is 200 bp. There's no attempt to extend to recover the full 300 bp.

3. **No merging of nearby hits**: `bedtools merge` merges overlapping hits, but there's no gap tolerance for nearby-but-not-overlapping hits. If two fragments of the same SINE are 50 bp apart, they remain separate.

4. **No orientation-aware extension**: SINEderella's `sear` search is strand-aware (`bedtools getfasta -s`), but there's no post-extraction adjustment based on orientation.

The key borrowable concept from extendFlankingSeqs.pl is the **adequacy check**: before accepting an extraction boundary, check whether the boundary already has enough flanking sequence. If not, extend. This is a simple, cheap check that could improve SINEderella's extraction quality without requiring a full re-extraction pipeline.

---

## 4. Concrete Borrowable Ideas

- **Simple-repeat / low-complexity pre-filter** (from RepeatClassifier Stage 1, the `$simpleRepeats` hash built from RepeatMasker masking + the `< 40 bp unmasked` threshold): Add a pre-filter gate at the start of SINEderella's step 1 that flags any input "SINE" consensus whose low-complexity-masked portion leaves < 40 bp of unmasked sequence. This catches the most common mislabeling (simple repeats submitted as SINEs) at near-zero cost. The threshold (40 bp) and method (mask with a low-complexity detector, count unmasked bases) are directly portable.

- **tRNA length sanity check** (from `matchprotanddnaclass()`, the `if ( $class eq 'tRNA' ) { if ( $queryLen > 85 ) { $class = "SINE\?" } }` block): Add a one-line check in SINEderella's step 1: if a user-supplied "SINE" consensus is < 85 bp and has significant homology to a tRNA (detectable via a quick blastn against a tRNA database), flag it as "possible tRNA pseudogene, not a SINE." The 85 bp threshold is a concrete, tested heuristic from RepeatClassifier.

- **Protein-coding potential as a negative signal** (from RepeatClassifier Stage 2, `blastxAnalysis()` + `chooseBestBlastX()`): Run blastx of each input "SINE" consensus against a TE protein database. Real SINEs are non-autonomous and should NOT have significant protein hits. A strong blastx hit (p < 0.001, the `$cutoffP` threshold used in RepeatClassifier) to a TE protein is a red flag that the "SINE" is actually a LINE/LTR/DNA transposon fragment. This is the most informative sanity check but also the most expensive — it could be an optional `--strict` mode flag.

- **All-lengths TSD scoring with transition/transversion-aware matrix and background correction** (from TSD.pl, the `foreach my $name` scoring loop + `calc()` function): Add a TSD detection step to SINEderella's step 3 (postprocessing). For each assigned copy, extract the flanking bases on both sides (which SINEderella already has from its `sear` search — the genomic context around each hit), then run the TSD.pl scoring algorithm: try all TSD lengths from 1 to the flanking length, score with the transition/transversion matrix, apply the +6.9/position background correction. Report the best-scoring TSD length per copy. A consistent TSD length across copies in a subfamily is a strong positive signal; random TSD lengths suggest a false subfamily.

- **TSD consistency as a subfamily quality flag** (inspired by TSD.pl's per-copy scoring, but aggregated): SINEderella's step 3 already has LEAK and CONFLICT flags. Add a TSD_CONSISTENCY flag: if >80% of copies in a subfamily have the same top-scoring TSD length (within ±1 bp), flag as "TSD-consistent" (high confidence). If TSD lengths are uniformly distributed, flag as "TSD-inconsistent" (possible chimera or false subfamily). This uses the same TSD.pl scoring but adds the family-level aggregation that TSD.pl itself lacks.

- **Adequacy check before accepting extraction boundaries** (from extendFlankingSeqs.pl, the `$leftAdequate`/`$rightAdequate` logic in `addFlankingSequence()`): In SINEderella's step 1, after `sear` + `bedtools merge` produces candidate regions, check whether each region's boundaries already have sufficient flanking sequence. If the `sear` hit extends to the very edge of the extracted region (i.e., no flanking sequence on one side), flag the region as "boundary-incomplete" and optionally extend by a fixed amount (e.g., 100 bp, the extendFlankingSeqs.pl default). This is a cheap check (just compare hit boundaries to extraction boundaries) that could improve downstream TSD detection (which requires flanking sequence).

- **Gap-tolerant range merging** (from extendFlankingSeqs.pl, the `$gapTolerance` variable in the range-merging loop): Replace SINEderella's `bedtools merge` (which only merges overlapping intervals) with a gap-tolerant merge (e.g., `bedtools merge -d 100` or an equivalent custom merge). This would combine nearby fragments of the same SINE copy that were split by `sear` into separate hits, reducing the number of truncated candidates. The gap tolerance should be small (e.g., 50-100 bp) to avoid merging unrelated insertions.

- **Orientation-aware boundary adjustment** (from extendFlankingSeqs.pl, the `if ( $align_orient eq $seqRecordOrient )` block that swaps left/right extension amounts): When SINEderella extracts candidate sequences with `bedtools getfasta -s`, it should verify that the extraction orientation is consistent with the `sear` hit orientation. If a hit is on the minus strand, the left and right flanking sequences are swapped relative to the consensus. This matters for TSD detection (the 5' TSD is on the left of the insertion in genome coordinates, but on the right in consensus coordinates for minus-strand insertions). SINEderella currently doesn't track this, which would make TSD detection unreliable without the orientation correction.
