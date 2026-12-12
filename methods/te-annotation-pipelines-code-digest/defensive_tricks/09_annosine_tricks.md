# Defensive Engineering Tricks in AnnoSINE-original-fix.py

## 1. Non-ACGT character sanitization before TSD search

**Location:** `merge_tsd_input()`, ~lines 155–165

```python
# replace non-ACGT characters to Ns, shujun
line = line.rstrip('\n')
cleaned_line = ''.join(['N' if c not in 'ACGTacgt' else c for c in line])
cleaned_line=cleaned_line.strip()
if not cleaned_line=='':
    f3.write(head+cleaned_line + '\n')
```

**Failure mode avoided:** Genome assemblies often contain IUPAC ambiguity codes (R, Y, S, W, K, M, B, D, H, V) or lowercase soft-masked letters. The downstream TSD_Searcher.js (a Node.js script) and/or BLAST can choke on or misinterpret these characters. The comment "shujun" suggests this was added by a specific contributor to fix a real problem they hit. The empty-line guard (`if not cleaned_line==''`) separately prevents writing FASTA records with empty sequence bodies, which would produce malformed input for every subsequent step.

---

## 2. Poly-A/T TSD false-positive filter

**Location:** `is_at_seq()` function + its call in `process_tsd_output()`

```python
def is_at_seq(seq, tolerance):
    base_dict = Counter(seq.lower())
    if 'a' in base_dict:
        base_dict.pop('a')
    if 't' in base_dict:
        base_dict.pop('t')
    return sum(base_dict.values()) <= tolerance
```

Called as:
```python
if is_at_seq(left_tsd.replace('-', ''), 0) or is_at_seq(right_tsd.replace('-', ''), 0):
    record_tsd.append(0)
```

**Failure mode avoided:** SINEs typically have a poly-A tail. TSD finders can mistakenly report the poly-A (or poly-T on the reverse strand) as the TSD, since it flanks the element and looks like a direct repeat. This check rejects any TSD candidate that is entirely A and T (tolerance 0), forcing the pipeline to fall back to the "tsd not exist" branch and use a fixed ±100 bp extension instead. Without this, poly-A tails would be misidentified as TSDs, producing incorrect boundary coordinates.

---

## 3. Truncate-before-append idempotency pattern

**Location:** `modify_text()` function, called before every `save_to_fna_*` write

```python
def modify_text(modify_name):
    with open(modify_name, "r+") as f:
        f.truncate()
```

Called as (example):
```python
if os.path.exists(out_genome_assembly_path+'/Step1_extend_tsd_input_1.fa'):
    modify_text(out_genome_assembly_path+'/Step1_extend_tsd_input_1.fa')
save_to_fna_1(out_genome_assembly_path+'/Step1_extend_tsd_input_1.fa', ...)
```

**Failure mode avoided:** All `save_to_fna_*` functions open files in `'a'` (append) mode. If a previous run partially completed, or if the same step is re-run, stale records would accumulate and corrupt downstream analysis. The `modify_text` call truncates the file to zero bytes first, and the `os.path.exists` guard prevents a crash when the file doesn't yet exist on a first run. This is a cheap manual idempotency mechanism.

---

## 4. Dictionary key-existence guard before boundary computation

**Location:** `process_blast_output_1()`, inside the "Choose Repeat Number and Decide Boundary" loop

```python
tid=length[m]-1
if tid not in hit_list[m] or 0 not in hit_list[m]:continue
```

**Failure mode avoided:** `hit_list[m]` is a dictionary mapping genome positions to BLAST hit counts, built from alignment intervals. If a SINE candidate's first or last position never appeared in any BLAST alignment (e.g., the element is shorter than expected, or all alignments are truncated), the key won't exist. Without this guard, `hit_list[m][0]` or `hit_list[m][tid]` would raise a `KeyError`, crashing the entire run. The `continue` skips that candidate rather than aborting.

---

## 5. BLAST output `--` guard during position parsing

**Location:** `process_blast_output_1()`, BLAST output parsing loop

```python
if 'Query ' in line:
    if '--' not in line.split()[-1]:
        end = int(line.split()[-1])
```

**Failure mode avoided:** BLAST plain-text output occasionally emits `--` in the position field when an alignment segment consists entirely of gaps or when the query line is a gap-only line. Calling `int('--')` would raise a `ValueError` and crash the run. This check skips those lines, leaving `end` at its previous valid value.

---

## 6. External-tool output existence check before `mv`

**Location:** `tandem_repeat_finder()` and `inverted_repeat_finder()`

```python
# tandem_repeat_finder
if os.path.exists(path+'/Step4_rna_output.fasta.2.5.7.80.10.10.2000.dat'):
    os.system('mv '+path+'/Step4_rna_output.fasta.2.5.7.80.10.10.2000.dat '+out_genome_assembly_path)

# inverted_repeat_finder
if os.path.exists('Step6_irf_input.fasta.2.3.5.80.10.20.500000.10000.dat'):
    os.system('mv Step6_irf_input.fasta.2.3.5.80.10.20.500000.10000.dat '+out_genome_assembly_path)
```

**Failure mode avoided:** TRF and IRF write their `.dat` output to the current working directory, not to the user-specified output path. If the tool finds no repeats (or crashes silently), no `.dat` file is produced. An unguarded `mv` would fail with "No such file or directory" and, depending on shell settings, could abort the pipeline. The existence check lets the pipeline continue to the next step with whatever output was (or wasn't) produced.

---

## 7. Empty-path component guard for SINEFinder input filename

**Location:** `main_function()`

```python
(path,filename)=os.path.split(input_genome_assembly_path)
le=re.split('\.',filename)[-1]
if path=='':
    input_sine_finder=filename.replace('.'+le, '')+'-matches.fasta'
else:
    input_sine_finder = path+'/'+filename.replace('.'+le, '')+'-matches.fasta'
```

**Failure mode avoided:** When the user passes just a filename (e.g., `test.fasta`) with no directory prefix, `os.path.split` returns `('', 'test.fasta')`. Naively constructing `path+'/'+filename...` would produce `/test-matches.fasta` (an absolute path to the filesystem root). The `if path==''` branch handles this case, keeping the path relative.

---

## 8. E-value parse guard with `num > -1` sentinel

**Location:** `process_rna()`

```python
num = -1
for line in f:
    if 'Query= ' in line:
        ...
        num += 1
        ...
    if num > -1 and min_e_values[num] is None:
        match = E_VALUE_PATTERN.search(line)
        if match:
            min_e_values[num] = float(match.group('e_value'))
```

Later:
```python
filter_out = [title for index, title in enumerate(filter_out)
              if min_e_values[index] is None or min_e_values[index] >= 1e-15]
```

**Failure mode avoided:** BLAST output begins with header lines before the first `Query=` line. Without the `num > -1` guard, the e-value regex would try to parse those header lines and `min_e_values[-1]` would be set on a non-existent index (Python allows negative indexing, so this would silently corrupt the last element rather than crashing — arguably worse). The `None` check in `filter_out` separately handles sequences where no e-value was ever found (e.g., no hits), keeping them in the output rather than crashing on `None >= 1e-15`.

---

## 9. Uppercase normalization during genome parsing

**Location:** `read_genome_assembly()`

```python
sequence_buffer.append(line.strip().upper())
```

**Failure mode avoided:** Genome assemblies mix uppercase (unmasked) and lowercase (soft-masked) regions. Downstream tools like BLAST, TRF, and the custom TSD parser do case-sensitive string operations or comparisons. Without normalization, a lowercase `a` in the genome would fail to match an uppercase `A` in a consensus, producing false negatives or broken parsing.

---

# Defensive Engineering Tricks in TSD_Searcher.js

## 10. Null-match guard with `|| []` fallback

**Location:** Top-level sequence counting, ~line 73

```javascript
const seq_number = (file.match(/>/g) || []).length;
```

**Failure mode avoided:** `String.prototype.match()` with a `/g` flag returns `null` (not an empty array) when there are zero matches. Calling `.length` on `null` throws a `TypeError: Cannot read properties of null`. The `|| []` fallback ensures an empty array is used instead, so an input file with zero FASTA records yields `seq_number = 0` and the pipeline continues gracefully rather than crashing.

---

## 11. Malformed FASTA header guard

**Location:** `TSDsearch()`, ~lines 24–27

```javascript
var SeqMatch = faSeq.match(/^>(\S+).*[\n\f\r]+([\w ~\-\t\n\f\r]+)/i);
if ( !SeqMatch ) {
    return false;
}
```

**Failure mode avoided:** If a FASTA record has a header line but no sequence body (e.g., a trailing `>` at end of file, or a record with only whitespace after the header), the regex won't match. Without the guard, the next line (`SeqMatch[1]`) would throw a `TypeError: Cannot read properties of null`. Returning `false` lets the caller skip the record. This is especially relevant because the upstream `merge_tsd_input()` in AnnoSINE explicitly filters out empty sequences — but if one slips through, this guard is the second line of defense.

---

## 12. Parsed-count vs. header-count sanity check

**Location:** Top-level, ~lines 83–88

```javascript
if (seq_number !== sequences.length) {
  // Make sure we won't miss any sequence.
  throw new Error(
    `Should be ${seq_number} sequences, but parsed ${sequences.length}`
  );
}
```

**Failure mode avoided:** The FNA regex (`FNA_PATTERN`) expects headers followed by nucleotide characters. If a sequence contains characters outside the `[atcgATCGNnXx]` class (e.g., IUPAC codes like R, Y, S that survived upstream sanitization, or `|` separators embedded in sequence), the regex will fail to match that record, producing fewer parsed sequences than headers. The count mismatch is caught explicitly and the script aborts with a diagnostic message rather than silently producing incomplete TSD output that would corrupt downstream boundary calculations.

---

## 13. Whitespace and separator sanitization from sequence body

**Location:** `TSDsearch()`, ~line 23

```javascript
var sq = SeqMatch[2].replace(/[ ~\-\t\n\f\r]/g, "");
```

**Failure mode avoided:** The capture group in the header regex (`[\w ~\-\t\n\f\r]+`) deliberately allows spaces, tildes, dashes, tabs, and newlines within the sequence body to ensure the regex matches even if the FASTA is line-wrapped or contains alignment-gap characters. This replacement strips all of those before the sequence is used for TSD pattern matching. Without it, a space or dash in the middle of the sequence would break the `[ACGT]{...}` regex patterns that follow, causing TSD detection to silently fail on that record.

---

## Confidence statement

Read thoroughness: all ~750 lines of `bin/AnnoSINE-original-fix.py` and all ~120 lines of `bin/TSD_Searcher.js` were traced line-by-line, including all function bodies, nested loops, and conditional branches. The `.dat` file is tool output data, not source code, and contains no engineering tricks. Confidence that nothing in the target category (small defensive engineering tricks tied to specific failure modes) was missed: high — both source files are self-contained scripts with no hidden dependency code.
