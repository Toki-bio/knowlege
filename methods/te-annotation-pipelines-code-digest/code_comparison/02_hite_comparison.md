e` (presumably candidate repeat sequences extracted from a genome) and `prev_TE` (a FASTA file of previously identified TEs).
2.  **Boundary Determination**: It calls `determine_repeat_boundary_v5(repeats_path, longest_repeats_path, prev_TE, fixed_extend_base_threshold, max_repeat_len, tmp_output_dir, thread, ref_index, reference, debug)`. The key parameters here are:
    *   `fixed_extend_base_threshold`: Described in the argparse arguments as "The length of variation can be tolerated during pairwise alignment." This indicates the algorithm uses pairwise alignment to adjust boundaries, allowing a fixed number of bases of variation to tolerate indels or edge mismatches when finding the true boundary.
    *   `max_repeat_len`: A constraint on the maximum length of a single repeat, preventing runaway extension.
3.  **Flanking Extraction**: After determining the "longest repeats" (the refined boundaries), it calls `flanking_seq(longest_repeats_path, longest_repeats_flanked_path, reference, flanking_len)` (line 21) to extract `flanking_len` bases of genomic context around the refined boundary. This is critical for downstream TSD (Target Site Duplication) detection.

**Comparison to SINEderella**: SINEderella's Step 1 extracts candidate sequences using `bedtools getfasta -s` directly on `bedtools merge` intervals. It performs zero downstream boundary correction. HiTE's approach of using a `fixed_extend_base_threshold` to refine edges via pairwise alignment, followed by explicit flanking extraction, is a concrete technique SINEderella lacks. A similar post-extraction refinement pass in SINEderella Step 1 could trim or extend the raw `bedtools merge` intervals to the true TSD boundaries before proceeding to alignment.

## 2. Genome cleaning (`module/genome_clean.py`)

This module removes redundant contigs from an assembly to prevent redundant computation. The logic is:
1.  **Self-alignment**: `run_minimap2` (lines 12-17) aligns the full assembly against a subset of "small sequences" (contigs < 10MB, extracted by `extract_small_sequences`) using `minimap2 -x asm5`.
2.  **Filtering**: `filter_redundant_contigs` (lines 20-23) uses an `awk` script: `awk '$1 != $6 && $10/$2 > 0.95 {print $1}'`. This identifies contigs where the alignment length (`$10`) divided by the query length (`$2`) exceeds 0.95 (95% coverage), indicating near-complete redundancy.
3.  **Removal**: `remove_redundant_contigs` (lines 26-36) filters the original FASTA to exclude these redundant contig IDs.

**Comparison to SINEderella**: This is largely irrelevant to SINEderella's core use case. SINEderella assumes a single, already-clean reference genome. HiTE's genome cleaning is a pre-processing step for *de novo* discovery on raw assemblies. SINEderella would only need this if adapted to run on raw, unpolished assemblies, which is outside its current design.

## 3. Classification (`module/get_classified_lib.py`, `classification/TEClass_parallel.py`)

HiTE's classification is primarily a parallelized wrapper around RepeatModeler's `RepeatClassifier`, not a novel algorithm.

1.  **Parallelization Strategy (`TEClass_parallel.py`)**: The `PET` function (lines 48-62) implements a "round-robin" partitioning strategy. It sorts sequences by length descending (`sorted(original, key=lambda x: len(x[1]), reverse=True)`) and then distributes them into `partitions` by alternating between taking from the start and end of the sorted list (`divided_array`, lines 65-83). This balances the total sequence length across threads, preventing one thread from getting all the long sequences.
2.  **Classification Execution**: `run_classification` (lines 108-155) runs `RepeatClassifier -pa 1 -consensi {cur_consensus_path}` on each partition. It injects a `>test\nTTTTTTTTTTTTTTTTTTTTTT\n` sequence into the input (line 118) to ensure the classifier has enough sequences to run, then removes it from the output.
3.  **Domain Extraction**: `get_classified_lib.py` optionally calls `get_domain_info` (line 73) to find protein domains, but the core classification relies on `RepeatClassifier`.

**Comparison to SINEderella**: This is fundamentally different. SINEderella uses a 10-cycle stochastic unanimous voting mechanism with `ssearch36` bitscores to assign copies to subfamilies. HiTE delegates classification to `RepeatClassifier`, which uses a combination of BLAST and HMM against known TE databases. SINEderella's approach is a custom statistical voting method; HiTE's is a standard homology-based pipeline.

## 4. Concrete borrowable ideas

*   **Balanced parallel FASTA splitting (`PET` function in `classification/TEClass_parallel.py`, lines 48-62)**: SINEderella could adopt this length-sorted round-robin partitioning in **Step 2 (asSINEment)** or **Step 1 (SubFam)**. Currently, SINEderella splits input into chunks for parallel `ssearch36` or `mafft`. Using `PET` would balance the computational load across threads by ensuring each chunk has a similar total sequence length, preventing long-tail latency where one thread processes a chunk of long sequences while others sit idle.
*   **Boundary refinement with pairwise tolerance (`run_coarse_boundary` in `module/coarse_boundary.py`, lines 14-18)**: SINEderella could add a post-extraction refinement pass in **Step 1 (Search & Extract)**. After `bedtools merge` and `getfasta`, it could run a lightweight pairwise alignment of the candidate edges against the consensus (or flanking genome) using a `fixed_extend_base_threshold` to trim or extend the interval to the true TSD, improving copy completeness before the main alignment.
*   **Explicit flanking extraction for TSD context (`flanking_seq` call in `module/coarse_boundary.py`, line 21)**: SINEderella's **Step 3 (Postprocessing)** derives quality signals like `sim_ratio` but does not explicitly use TSD structure. HiTE explicitly extracts `flanking_len` bases around the refined boundary. SINEderella could adopt this in Step 1 to preserve TSD context, enabling a new structural quality signal in Step 3 (e.g., checking for TSD presence to filter out internal insertions or chimeras).
