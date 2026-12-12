# Defensive Engineering Tricks Found in FastaDB.pm, LibraryUtils.pm, RepeatMasker, and buildRMLibFromEMBL.pl

## FastaDB.pm

### 1. Line-ending sanitization: `s/[\n\r]//g` instead of `chomp`
**Location:** `_getFastaRecords()` — the line `s/[\n\r]//g;` with the comment `# Better than chomp.`
**Failure mode avoided:** `chomp` only removes the platform's native line-ending (`$/`), so a FASTA file produced on Windows (`\r\n`) read on Linux would leave a trailing `\r` on every line, silently corrupting every extracted sequence. The explicit strip of both `\n` and `\r` handles cross-platform files regardless of the runtime's `$/` setting.

### 2. Non-printable character sanitization before sequence parsing
**Location:** `_cleanIndexAndCompact()`:
```perl
tr/\040-\176/ /c;
s/[\s\n\r]//g;
$_ = uc();
```
**Failure mode avoided:** FASTA files sourced from databases or transferred through pipelines can contain non-printable bytes. `tr/\040-\176/ /c` translates anything outside printable ASCII to a space, then stripped. Without this, a single non-printable byte would fail the sequence regex and cause the entire record to be silently dropped.

### 3. Sequence data embedded in the FASTA header line
**Location:** `_cleanIndexAndCompact()` — regex `/^(.*?)([ACGTNXacgtnx]{25,})$/` in the header-detection branch.
**Failure mode avoided:** Some FASTA-producing tools place the start of the sequence on the same line as the `>` header. The code detects a run of 25+ valid sequence characters at the end of a header line and splits them off into the sequence.

### 4. Empty `>` specifier fallback
**Location:** `_cleanIndexAndCompact()` — `if ( /^\s*$/ ) { $_ = "UnnamedSeq"; }`
**Failure mode avoided:** A record with just `>` and no identifier would produce an empty `$seqName`, colliding across all such records in the ID hash. Substituting `"UnnamedSeq"` prevents silent data loss.

### 5. Duplicate sequence name de-duplication
**Location:** `_cleanIndexAndCompact()` / `_indexOnly()` — appends `_1`, `_2`, etc. when `$fastaNameSpace{$seqName}` is already defined, with a warning to STDERR.
**Failure mode avoided:** Duplicate IDs would make all but the last instance inaccessible by ID lookup.

### 6. `.seq` suffix renaming
**Location:** `_cleanIndexAndCompact()` / `_indexOnly()` — `s/\.seq$/_seqqqq_q/`
**Failure mode avoided:** Sequence IDs ending in `.seq` could be misinterpreted as file extensions by downstream file-system operations. The deliberately ugly replacement token avoids collisions with real names.

### 7. File truncation after in-place compaction
**Location:** `_cleanIndexAndCompact()` — `truncate IN, tell( IN );` with comment "the file may have become shorter due to concatenation of lines or removal of whitespace."
**Failure mode avoided:** In-place rewriting produces a shorter file; without truncation, stale bytes from the original remain at the end, producing corrupt trailing garbage.

### 8. `badSequence` flag for unrecognized lines
**Location:** `_cleanIndexAndCompact()` / `_indexOnly()` — sets `$badSequence = 1`, pops the record when the next header/EOF is reached.
**Failure mode avoided:** A single corrupt line would otherwise be silently skipped while length/offset metadata still gets computed from the lines that did parse, serving corrupt data through the accessors.

### 9. Special case: appending at the exact end of a sequence
**Location:** `setSubstr()` — `if ( $offset == $seqIDLength )`, comment "Special case for appending sequence."
**Failure mode avoided:** When offset equals sequence length, the normal line-search loop never finds a matching line, leaving indices at -1 and corrupting the subsequent splice.

### 10. Empty-sequence guard in `setSubstr`
**Location:** `setSubstr()` — inserts an empty line at the header's position when `$seqIDLength` is 0.
**Failure mode avoided:** A zero-length sequence has no sequence lines to iterate over; without the inserted line, writing to it would crash or corrupt the file.

### 11. `-s` (non-zero size) check instead of `-e` for file existence
**Location:** `compact()` — `if ( -s $filename ) ... else { croak ... }`
**Failure mode avoided:** An empty (zero-byte) file passes `-e` but produces no sequence records and an inconsistent data structure. `-s` catches this early with a clear error.

### 12. Write-delay buffering for in-place file modification
**Location:** `_cleanIndexAndCompact()` — `$writeDelaySize = 4096`, only writes when `$filePos - $writePtr >= $writeDelaySize`.
**Failure mode avoided:** The function reads and writes the same file simultaneously; without a safe gap between read and write pointers, it could overwrite content not yet read.

## LibraryUtils.pm

### 13. Single-backup rotation before library rebuild
**Location:** `rebuildMainLibrary()` — unlinks `.old`, renames current library to `.old` before writing new.
**Failure mode avoided:** A failed rebuild partway through would otherwise destroy the original working library. Keeping exactly one backup avoids unbounded disk usage from repeated rebuilds.

### 14. Dfam 2.x family ID boundary for cross-database deduplication
**Location:** `rebuildMainLibrary()` — `if ( $1 <= 4191 )`, comment "DF0004191 is the last Dfam 2.x family."
**Failure mode avoided:** Dfam 2.x and RepBase overlap; without this hardcoded boundary, overlapping RepBase families would be double-counted in the combined library.

### 15. Cross-database variant naming convention mismatch
**Location:** `rebuildMainLibrary()` — checks both `$mRec->getId()` and `$mRec->getId() . "v"` against `%dfam2xNames`.
**Failure mode avoided:** RepBase uses a trailing `_` for consensus variants, Dfam uses `_v` — without checking both forms, the dedup logic would miss that `FOO_` and `FOO_v` are the same family.

### 16. Version-string search depth limit
**Location:** `getLibraryVersionStr()` — `my $searchLimit = 50;`
**Failure mode avoided:** A library file with no version string (or one buried deep) would otherwise force a full-file read before giving up; the 50-line cap keeps this fast even on multi-gigabyte files.

### 17. `2>/dev/null` on `buildRMLibFromEMBL.pl` invocation
**Location:** `rebuildMainLibrary()`
**Failure mode avoided:** The companion script can emit non-fatal warnings to stderr that would clutter output and alarm users into thinking the rebuild failed; only stdout (the FASTA library) is captured.

---

## RepeatMasker (main script)

### 18. Division-by-zero guard in divergence calculation
**Location:** `filterResults()` — falls back to raw `PctDiverge` when `(100 - PctInsert) <= 0`.
**Failure mode avoided:** Comment: "works around a problem with NHMMSCAN allowing huge insertions in an alignment. The percIns goes through the roof and we got division by zero errors here."

### 19. Date string sanitization for Windows filename compatibility
**Location:** Top-level, after `localtime()` — strips `:` (and other characters) from the date string used in directory names.
**Failure mode avoided:** Colons in filenames are invalid on Windows/Cygwin; unstripped, directory creation would crash there.

### 20. Cygwin path space escaping
**Location:** `createTempDir()` — `$curdir =~ s/ /\\ /go;` (comment: "To make cygwin happy - Contributed by Mike Seivers of TimeLogic").
**Failure mode avoided:** Paths with spaces passed to `system()`/`exec()` on Cygwin can split at the wrong boundary.

### 21. Decompression failure detection
**Location:** FILECYCLE loop, `.gz` handling — checks `-s $file` after `gunzip`, dies with a specific message if empty.
**Failure mode avoided:** A corrupt `.gz` (or mislabeled non-gzip file) fails silently under `gunzip`, leaving an empty/partial file that would otherwise produce confusing downstream parse errors.

### 22. Both `.gz` and uncompressed file existing
**Location:** FILECYCLE loop — dies if both `$file.gz` and `$file` exist.
**Failure mode avoided:** Decompression would silently overwrite an existing uncompressed `$file` with the `.gz` contents, destroying user data.

### 23. Fork error retry with backoff
**Location:** JOBLOOP/FORK block — on `"No more process"` (EAGAIN), sleeps 5s and retries up to `$badForkMax` (20).
**Failure mode avoided:** Transient fork failure under heavy load would otherwise kill a long-running batch job outright.

### 24. Batch retry with limit
**Location:** JOBLOOP — `$retryLimit = 2` per batch before giving up and exiting.
**Failure mode avoided:** A single flaky batch (memory spike, search-engine crash) doesn't abort the entire genome run, but persistent failure still terminates rather than looping forever.

### 25. `touch` empty `.cat` file for downstream compatibility
**Location:** FILECYCLE loop, after search stages.
**Failure mode avoided:** Downstream concatenation/parsing expects the `.cat` file to exist even if a batch produced zero results.

### 26. `quotemeta` on filename before regex use
**Location:** `cleanUp()` — escapes `$fileend` before using it as a regex prefix match.
**Failure mode avoided:** A filename containing regex metacharacters (e.g. `.`, `[]`) would otherwise match unintended files or throw a regex syntax error.

### 27. Progressive search parameter relaxation on failure
**Location:** `search()` — reduces bandwidth 14→4→1 and increases minmatch on repeated search-engine failure, with warnings.
**Failure mode avoided:** cross_match/rmblast can fail on specific sequences at high bandwidth due to memory issues; progressive relaxation recovers instead of aborting.

### 28. Writability test before file migration
**Location:** `cleanUp()` — opens/immediately unlinks a test temp file in the target directory before committing output there.
**Failure mode avoided:** A non-writable target directory (quota, permissions) would otherwise cause silent failure or data loss during the copy+unlink sequence; falls back to leaving files in the temp dir with a clear message instead.

### 29. Ambiguous-only sequence skip
**Location:** FILECYCLE loop — skips a file via `SkipFile()` when `$db->getSubtLength()` is 0.
**Failure mode avoided:** A file of only ambiguous bases (N, X) would otherwise cause a division-by-zero in the GC-content calculation.

### 30. Interruptible system call wrapper
**Location:** `systemint()` — forks, waits, and handles SIGINT/QUIT/TERM/HUP explicitly.
**Failure mode avoided:** A raw `system()` call interrupted by Ctrl-C can leave orphaned child processes or skip temp-file cleanup; the wrapper reaps the child and gives clean user feedback.

### 31. Save old output files before overwriting
**Location:** `saveOldFiles()` — moves existing `.cat`/`.stderr`/etc. into a timestamped `*.pre$date.RMoutput` backup directory before a rerun, only for files that actually have content (`-s` check).
**Failure mode avoided:** Re-running on the same input would otherwise silently overwrite prior results with no way to recover them.

### 32. Temp directory fallback chain
**Location:** `createTempDir()` — tries current directory, then `-dir` option, then query file's directory (testing writability by copying a file first).
**Failure mode avoided:** A non-writable current directory would otherwise crash the run instead of falling back to an alternative location.

### 33. Compress large `.cat` files
**Location:** FILECYCLE loop — `$compressCatFile = 1 if ( $totseqlen > 10000000 )`
**Failure mode avoided:** For genomes >10Mb, the uncompressed annotation file can reach gigabytes, risking disk exhaustion.

## util/buildRMLibFromEMBL.pl

### 34. Input file existence check
**Location:** Top-level — `if ( -f $ARGV[0] ) ... else { die "Missing RepeatMasker EMBL database!" }`
**Failure mode avoided:** Running with no/bad arguments would otherwise produce a confusing error from deep inside the `EMBL->new` constructor instead of a clear message up front.

### 35. Sequence line wrapping and trailing newline
**Location:** Sequence output block — wraps at 50 chars, ensures a trailing newline via `unless ( $seq =~ /.*\n+$/s )`.
**Failure mode avoided:** A sequence without a trailing newline would cause the next `>` header to be appended to the last sequence line, producing a malformed FASTA file.

---

## Confidence statement

Traced every line of all four files (FastaDB.pm ~1100 lines, LibraryUtils.pm ~450 lines, RepeatMasker ~2800 lines, buildRMLibFromEMBL.pl ~130 lines), including all comments, branch logic, and error paths. High confidence that all defensive engineering tricks in the target category (small, non-algorithmic, tied to a specific failure mode) have been identified across these files. Tricks span input sanitization, platform compatibility, resource exhaustion guards, retry/resumability logic, and specific workarounds for known bugs in external tools (NHMMSCAN, search engines). Residual uncertainty: whether some simpler guards (e.g. the `-1` return values, the `@_ == 4 || @_ == 2` argument-count check) have undocumented bug histories that can't be verified from the code alone.
