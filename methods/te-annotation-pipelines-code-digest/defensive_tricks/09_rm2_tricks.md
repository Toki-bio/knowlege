

# Defensive Engineering Tricks Found in RepeatUtil.pm and Refiner

## RepeatUtil.pm

### 1. Temporary database name collision avoidance
**Location:** `ncbiMaskDatabaseMT()`, `ncbiMaskDatabaseNativeMT()`,
`wublastMaskDatabase()`
**Trick:** Before creating a temporary BLAST database, the code loops through
incrementing index names (`tmpMaskDB-1`, `tmpMaskDB-2`, …) and checks `-s
"$workingDir/$dbName.nhr"` to find the first name whose index files don't
already exist on disk.
**Failure mode avoided:** Overwriting or colliding with leftover database files
from a previous crashed/concurrent run in the same working directory, which
would cause BLAST to silently use stale index data.

### 2. makeBlastDB error-pattern capture wrapper
**Location:** `makeBlastDB()` subroutine
**Trick:** Instead of relying solely on exit codes, the wrapper reads
makeblastdb's stdout/stderr line-by-line and matches specific known error
strings (`/FASTA-Reader|BLAST Database creation error/`). The
`$fail_on_invalid_residue` flag conditionally promotes "Ignoring invalid
residues" warnings to hard errors. Comments document two specific real output
patterns: invalid residues at a position, and input not starting with a defline.
**Failure mode avoided:** makeblastdb can exit 0 while emitting warnings about
invalid residues or malformed FASTA — a bare exit-code check would silently
produce a corrupt or incomplete database.

### 3. Duplicate FASTA identifier de-duplication with version suffix
**Location:** `openAsMultAln()`, msa-fasta parsing branch
**Trick:** When a duplicate sequence ID is encountered, the code increments a
version counter (`_1`, `_2`, …) until a unique key is found, appends it to the
ID, and emits a `warn`.
**Failure mode avoided:** Duplicate identifiers in an MSA FASTA file would cause
later hash-keyed lookups to silently overwrite earlier sequences, losing data.

### 4. Prefix/suffix gap-to-space conversion in FASTA MSA parsing
**Location:** `openAsMultAln()`, msa-fasta branch (applied to each sequence both
inside and after the read loop)
**Trick:** Leading `(-+)` and trailing `(-+)` gap characters are replaced with
spaces via `substr` before the sequence is stored. Internal gaps are left as
dashes.
**Failure mode avoided:** Edge gaps represented as `-` would be treated as
alignment columns by downstream code that counts gap characters, inflating
alignment length and corrupting coordinate arithmetic.

### 5. Legacy Linup stanza-join ambiguity guard
**Location:** `openAsMultAln()`, linup parsing branch
**Trick:** A hash `%uniqInStanza` keyed on `"$id_$start"` is checked before
joining stanzas; if the same ID+start combination appears twice in one stanza,
the parser dies with a specific message about "inconsistent stanza joining."
**Failure mode avoided:** Legacy Linup files with non-unique identifiers could
cause the stanza-joining logic to merge unrelated sequence fragments, producing
chimeric alignments silently.

### 6. blastdb_version 4 pinning
**Location:** All `makeblastdb` / `makeBlastDB` calls across both files
**Trick:** Every makeblastdb invocation includes `-blastdb_version 4`, and
`makeBlastDB()` defaults the version to 4 if the caller passes an empty string.
**Failure mode avoided:** Newer makeblastdb versions default to database format
5, which is incompatible with older rmblastn binaries the pipeline may be
configured to use — pinning to 4 ensures cross-version compatibility.

---

## Refiner

### 7. Filename validation against spaces and shell-special characters
**Location:** Main loop, before `@ARGV` processing
**Trick:** Each input filename is tested with `/\s/` and against a character
class of shell metacharacters (`[\`\!\$\^\&\*\(\)\{\}\[\]\|\\\;\"\'\<\>\?]`); a
match causes an immediate `die` with a human-readable message.
**Failure mode avoided:** Filenames with spaces or shell metacharacters would
break `system()` calls scattered throughout the script (which interpolate
filenames into command strings), causing silent misexecution or shell injection.

### 8. RMBlast version gate before using query threading
**Location:** Top-level setup and `refineConsensus()`
**Trick:** The code parses `$srchEngOneVsAll->getVersion()` with a regex,
extracts major/minor version numbers, and only calls `setThreadByQuery(1)` if
the version is ≥ 2.13. In `ncbiMaskDatabaseNativeMT` (RepeatUtil.pm), an
incompatible version causes an explicit `die`.
**Failure mode avoided:** RMBlast < 2.13 does not support `mt_mode=1` (query
threading); passing the flag would either be silently ignored or cause a crash,
producing wrong results or no results.

### 9. Non-deterministic sort tie-breaking (three separate fixes)
**Location:** `findHighestScoringAlignmentSet()` (two places) and
`resolveLowQualityBlocks()`
**Trick:** Secondary (and tertiary) sort keys were added to all `sort` blocks
where the primary key (score or count) can tie. Each instance has an explicit
dated comment:
- `# RMH: 9/19/23 This wasn't deterministic. If two lengths had equal counts it
randomly chose one or the other. Now it always chooses the longest one first.`
- `# RMH: 9/19/23 - Added secondary sorts start, and length to make sure this
deterministic.`
- `# RMH: 9/19/23 added secondary sort after total score use the ID itself.`
**Failure mode avoided:** Perl's `sort` is not stable; when the primary sort key
ties, the order of equal elements is unspecified, causing the same input to
produce different reference-sequence picks and different consensus outputs
across runs.

### 10. Backward iteration when deleting from a collection
**Location:** `adjustIdentifiers()`
**Trick:** The loop iterates from `$malign->getNumAlignedSeqs()-1` down to `0`
instead of forward. The commented-out forward loop and the fix date are
preserved:
```perl
# 01/31/22: RMH - This "delete in forward iteration" error causes
#                 some sequences to retain the 'gi|#' identifier
#                 rather than being correctly translated back to
#                 genomic identifiers.
#for ( my $i = 0 ; $i < $malign->getNumAlignedSeqs() ; $i++ ) {
for ( my $i = $malign->getNumAlignedSeqs()-1; $i >= 0 ; $i-- ) {


Failure mode avoided: Forward iteration with splice deletion skips the element
immediately after each deleted one, causing some sequences to keep un-translated
identifiers in the final STK output.

11. Coordinate translation arithmetic fix (one-based, fully-closed, reversed for
reverse-complement)

Location: adjustIdentifiers() Trick: The comment block (dated 2/1/22) documents
that the old code added offset coordinates to the end position instead of
subtracting from the start position when the sequence was reverse-complemented.
The corrected code checks $end < $start (the reversed-coordinate convention) and
applies the correct arithmetic for each orientation. Failure mode avoided:
Genomic coordinates in the output STK file would be off by the full alignment
length for every reverse-complemented instance — a systematic, silent coordinate
error.

12. Temp directory writability probe

Location: createTempDir() Trick: After mkdir succeeds (or the directory already
exists), the code attempts to open( IN, ">$tempDir/deleteMe" ), then immediately
unlinks the test file. Only if the write succeeds is the directory accepted.
Failure mode avoided: A directory may exist or be creatable but not writable
(e.g., on a full disk, read-only mount, or permission-restricted NFS export);
without the probe, the pipeline would fail much later with an obscure write
error in a deeply nested subroutine.

13. LTR_retriever pipe-character identifier workaround

Location: Top-level $options{'giToID'} parsing block Trick: In addition to the
normal gi|#$seqID mapping, a parallel gi-#$seqID mapping is created:


# LTR_retriever has an issue with "|" symbols.  For this
# process the seq identifier will be gi-# instead.
$genomeDBToSeqID{"gi-$2"} = $1;


Failure mode avoided: LTR_retriever (a downstream tool) cannot handle | in
sequence identifiers; without the dash-variant mapping, identifiers would be
mangled when passed to LTR_retriever for LTR annotation.

14. Segmental duplication detection via bidirectional extension limits

Location: extendAlignment() Trick: After running RAMExtend, if both $leftExt >
9990 and $rightExt > 9990 (i.e., the extension hit the tool's maximum length in
both directions), the code discards the extension entirely ($newCons = ""), sets
a $segmental flag, and appends a warning. Failure mode avoided: When a TE
instance sits inside a large segmental duplication, the extension tool will keep
extending through the duplicated region in both directions until it hits its
length cap. Naively accepting this "extension" would produce a consensus that is
mostly segmental-duplication sequence, not TE sequence.

15. Zero-length extension detection via log grep

Location: extendAlignment() Trick: Instead of trying to parse the (possibly
absent) output FASTA, the code greps the RAMExtend log for the literal strings
"Extended right: 0 bp" and "Extended left : 0 bp" (note the inconsistent spacing
between "left" and the colon) to detect the no-extension case. Failure mode
avoided: Attempting to read a missing or empty repam-cons.fa would either crash
or produce a consensus with missing flanking sequences; the log-grep
short-circuits before that happens.

16. Empty output file cleanup when no masking occurred

Location: ncbiMaskDatabaseMT(), ncbiMaskDatabaseNativeMT(),
wublastMaskDatabase() Trick: When $repeatsMasked == 0, the code unlinks the
.masked output file and, if the instance-sequence file is zero-size (-z),
unlinks that too. Failure mode avoided: Downstream pipeline stages that check
for the existence of .masked files would treat a zero-content file as "masking
was done" rather than "nothing was found," leading to empty/incorrect downstream
processing.

17. No non-self alignments guard

Location: findHighestScoringAlignmentSet() Trick: After filtering self-hits, if
%elements is empty, the function immediately returns "" (empty refID). The
comment is dated 11/21/24. Failure mode avoided: If all pairwise alignments are
self-alignments (e.g., input file with only one sequence, or all sequences too
diverged to produce cross-hits), the downstream shift @sortedElementKeys would
operate on an empty array and return undef, causing a cascade of undefined-value
errors in the caller.

--------------------------------------------------------------------------------


Confidence statement

Read was thorough: all lines of both files were traced, including comments,
commented-out code blocks, and inline documentation. High confidence that
nothing in the target category (small defensive engineering tricks tied to
specific failure modes) was missed in these two files.



