# Pitfalls

> Type: reference, except the section marked notes.

## Seen when running v1.0.1.beta (docker), December 2026

| Symptom | Cause | What to do |
|---|---|---|
| "truncated file" on a valid CRAM | samtools 1.14 in the image cannot decode CRAM 3.1 | Write CRAM 3.0 (`-O cram,version=3.0`) or BAM |
| Refuses the reference | `.fai` older than the FASTA | Use a copy with a fresh `samtools faidx` |
| Division by zero, or no thresholds, on one chromosome | Depth and sex are estimated over the whole genome (`scripts/auto_setting.py:80-121`) | Test on a whole-genome file, not a subset |

## In the code

- Without `-mk` the k-mer uniqueness step is silently skipped and the file only renamed (`scripts/process_mapped_seq.py:101-103`).
- `ref_TE_slop_len` other than 0 would fail: `pair_breakpoints.py:342` uses `slop_len`, which is not defined in that function.
- `cpp/extract_discordant.cpp:58` sets a maximum sequence length of 512: intended for short reads only.

## Notes (interpretation, not verified upstream)

- The separate route for insertions inside similar elements is the main design difference from callers that mask reference repeats.
- One read per side at the pairing step is safe only because of the later learned threshold and hybrid-read requirement.
