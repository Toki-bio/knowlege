# Defensive Engineering Tricks Found in configure.py and module/split_genome_chunks.py

## File: module/split_genome_chunks.py

### 1. Uppercase conversion of genome FASTA before processing
- **Where**: `split_genome_chunks.py`, line ~30 (in `__main__`, before the chunking loop)
- **Trick**: `reference_pre = convertToUpperCase_v1(reference)` is called on the input genome before any segmentation or chunking.
- **Failure mode avoided**: Genome assemblies frequently contain soft-masked repeat regions in lowercase. Without this conversion, case-sensitive downstream tools (BLAST, ssearch, etc.) would treat lowercase and uppercase nucleotides differently, producing incorrect or incomplete hit results. This is directly analogous to the AnnoSINE single-line FASTA normalization trick — a format-sanitization step that prevents a specific class of silent data corruption.

### 2. FASTA normalization to tab-delimited segment format before line-by-line parsing
- **Where**: `split_genome_chunks.py`, line ~31 (in `__main__`)
- **Trick**: `reference_tmp = multi_line(reference_pre, chrom_seg_length)` converts the FASTA into a tab-delimited format (`ref_name \t start \t seq`) with fixed segment length, which is then parsed line-by-line in the subsequent loop.
- **Failure mode avoided**: Standard multi-line FASTA records have arbitrary line wrapping. The downstream loop does `line.split('\t')` and expects exactly 3 tab-separated fields per line. Without this normalization, raw FASTA (with `>` headers and wrapped sequence lines) would break the parser — `parts[1]` and `parts[2]` would be missing or wrong. This is the same category of defensive format normalization as AnnoSINE's seqtk single-line conversion.

### 3. Flush remaining contigs after the chunking loop
- **Where**: `split_genome_chunks.py`, lines ~48–51 (after the `for line in f_r` loop, still inside the `with` block)
- **Trick**: `if len(cur_ref_contigs) > 0:` block stores the final partial chunk that didn't reach `chunk_size`.
- **Failure mode avoided**: Without this guard, the last batch of contigs (which by definition is smaller than `chunk_size` and thus never triggers the `if cur_base_num >= chunk_size` store-and-reset branch) would be silently lost. This is a classic off-by-one / "last partial batch" edge case.

### 4. Clean-rebuild of output directory before populating
- **Where**: `split_genome_chunks.py`, lines ~60–62
- **Trick**: `os.system('rm -rf ' + split_ref_dir)` followed by `if not os.path.exists(split_ref_dir): os.makedirs(split_ref_dir)`.
- **Failure mode avoided**: If the script is re-run (e.g., after a parameter change or a failed previous run), stale `ref_block_*.fa` files from the previous run would remain and contaminate downstream BLAST database lookups. The `rm -rf` ensures a clean slate. The `if not os.path.exists` guard before `os.makedirs` also protects against a race or permission failure where `rm -rf` didn't fully succeed — `os.makedirs` would raise `FileExistsError` without it.

### 5. Absolute-path normalization of output directory
- **Where**: `split_genome_chunks.py`, line ~26
- **Trick**: `tmp_output_dir = os.path.abspath(tmp_output_dir)` is applied after the `is None` default-to-cwd check.
- **Failure mode avoided**: Downstream tools (makeblastdb, BLAST, etc.) may change working directory internally. A relative `tmp_output_dir` would resolve to the wrong location after such a chdir. Converting to absolute path once, up front, prevents this.

## File: configure.py

### 6. Idempotent .bashrc append in update_bashrc()
- **Where**: `configure.py`, function `update_bashrc()`, lines ~22–27
- **Trick**: Before appending the `export LD_LIBRARY_PATH=...` line, the function reads the entire `.bashrc` and checks if the exact export line is already present. If so, it returns without appending.
- **Failure mode avoided**: Running `configure.py` multiple times (common during setup troubleshooting) would otherwise produce duplicate, accumulating `LD_LIBRARY_PATH` export lines in `.bashrc`, leading to ever-longer PATH strings and potential shell startup issues.

### 7. Idempotent .bashrc append in add_project_root_to_bashrc()
- **Where**: `configure.py`, function `add_project_root_to_bashrc()`, lines ~43–49
- **Trick**: Same idempotency pattern, but uses `path_export.strip() not in bashrc_content` — the `.strip()` comparison handles minor whitespace differences (e.g., trailing newline from a previous append) that would cause a naive exact-string check to miss an existing entry and append a duplicate.
- **Failure mode avoided**: Same as #6 — duplicate PATH entries on repeated configure runs. The `.strip()` specifically handles the edge case where the existing entry has slightly different surrounding whitespace.

### 8. File-type guard before chmod in add_execute_permission()
- **Where**: `configure.py`, function `add_execute_permission()`, line ~55
- **Trick**: `if os.path.isfile(file_path):` is checked before `os.chmod`.
- **Failure mode avoided**: The caller uses `glob.glob(pattern)` with patterns like `tools/*` and `module/*`. On some filesystems or with certain directory contents, glob can return subdirectory paths. Without the `isfile` guard, `os.chmod` would add execute permission to directories, which is typically unintended and can be a security concern (making directory contents listable by all users via `S_IXOTH`).

### 9. Clean build directory before recompiling LtrDetector
- **Where**: `configure.py`, function `main()`, line ~89
- **Trick**: The recompile command is `'cd ' + LtrDetector_dir + ' && rm -rf bin && cd src && make bin && make tr -j'` — the `rm -rf bin` removes the entire `bin/` subdirectory before rebuilding.
- **Failure mode avoided**: Stale object files or partially-compiled binaries from a previous build (e.g., after a failed compile or after source changes) can cause `make` to skip recompilation of files that actually need it, producing a broken or inconsistent binary. Removing `bin/` forces a full clean rebuild.

### 10. Post-build executable existence check
- **Where**: `configure.py`, function `main()`, lines ~91–94
- **Trick**: After running the recompile command, the code checks `if os.path.exists(LtrDetector_exe)` and prints a success/failure message accordingly.
- **Failure mode avoided**: `os.system` returns the exit code but the code doesn't check it (and `make` can sometimes return 0 even when the final binary wasn't produced, e.g., if a `make tr` step fails silently). Checking for the actual executable file catches silent build failures that would otherwise go unnoticed until LtrDetector is invoked at runtime.

## Confidence statement

I read every line of both files. I am confident I found all tricks in the target category (small defensive engineering guards against specific failure modes) present in these two files. The two strongest matches — the uppercase conversion and the FASTA-to-tab-delimited normalization in `split_genome_chunks.py` — are directly analogous to the AnnoSINE single-line FASTA trick given as the example target.
