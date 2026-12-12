# EarlGrey vs SINEderella: Code-Level Algorithmic Comparison

## 1. TEstrainer Curation Loop — Iterative Consensus Refinement

### What TEstrainer does

`scripts/TEstrainer/TEstrainer_for_earlGrey.sh` implements a
BLAST-Extract-Align-Trim (BEAT) loop that iteratively refines TE consensus
sequences produced by RepeatModeler2. This is EarlGrey's headline contribution
over raw RepeatModeler2.

**Initialization:**

- The input RepeatModeler2 families file (`${RM_LIBRARY_PATH}`) is copied to
`run_0/further_${RM_LIBRARY}` as the initial input to the loop.
- `splitter.py` splits the library into individual consensus sequences.
- `indexer.py` indexes the genome; `makeblastdb` creates a BLAST database if
`${GENOME}.nsq` doesn't exist.
- Thread management: `MAFFT_THREADS = THREADS / 4` (so 4x parallelism for MAFFT
jobs, each using 4 threads). RAM-aware capping: `MAX_SAFE_THREADS = AVAIL_MEM_MB
/ 800` — if available memory can't support the requested thread count, threads
are capped and MAFFT_THREADS recalculated.

**Per-iteration loop (`while [ $RUN_NO -le $RUNS ]`):**

Each iteration (run) performs:

1. **Split**: Copies the "further" library from the previous run (`run_$(expr
$RUN_NO - 1)/further_${RM_LIBRARY}`) and splits it via `splitter.py` into
`run_${RUN_NO}/raw/`.

2. **TRF pre-check**: `trf` (Tandem Repeat Finder) runs on each split sequence
with parameters `2 7 7 80 10 50 500 -d -h -ngs` via GNU parallel with `--memfree
${MEM_FREE}`. This identifies tandem repeats within consensus sequences before
BLAST searching.

3. **BLAST + extraction**: `initial_mafft_setup.py` BLASTs each consensus
against the genome (`-g ${GENOME}`) with flanking regions (`-f ${FLANK}`,
default 1000bp). The `-n ${NO_SEQ}` parameter (default 20) limits the number of
sequences extracted for the MSA. The `-D` flag enables debug output. Output goes
to `run_${RUN_NO}/to_align/`.

4. **MAFFT alignment**: `mafft --thread 4 --quiet --localpair
--adjustdirectionaccurately` aligns the extracted hits. `--localpair` uses local
pairwise alignment; `--adjustdirectionaccurately` handles reverse-complement
orientation (important for TEs which can insert in either direction). MAFFT jobs
run with `MAFFT_THREADS` parallelism (THREADS/4).

5. **Trim**: `TEtrim.py` trims each alignment (`-i` input alignment, `-t 4`
threads, `-f ${FLANK}` flank, `-n ${RUN_NO}` run number, `-d ${DATA_DIR}` data
dir, `-m ${MIN_SEQ}` minimum sequences, default 3). The `MIN_SEQ` parameter
means an alignment must have at least 3 sequences to produce a trimmed
consensus.

6. **Compile**:
   - Sequences in `TEtrim_complete/` are considered "done" (stable consensus —
no significant change from previous round).
   - Sequences in `TEtrim_further/` need another round (consensus changed —
extended at boundaries or internally trimmed).
   - If `TEtrim_further/` is non-empty, its contents are concatenated into
`further_${RM_LIBRARY}` and become the input for the next iteration.
   - If `TEtrim_further/` is empty, the loop breaks with `echo "Finished
extension"; break`.

**Stopping criteria:**
- **Convergence**: `TEtrim_further/` directory is empty — no consensus changed
enough to warrant another round.
- **Max iterations**: `RUN_NO` exceeds `RUNS` (default 10, set by `-r` flag).

**Post-loop processing:**

1. **Compile all completed**: `cat ${DATA_DIR}/run_*/complete_${RM_LIBRARY} >
${DATA_DIR}/${RM_LIBRARY}` — concatenates all "complete" consensi from all runs.
2. **Append unfinished**: If `run_${RUNS}/further_${RM_LIBRARY}` is non-empty,
append it (sequences that didn't converge within max iterations).
3. **Recover missing**: `find ${DATA_DIR}/run_*/mafft/ -empty -type f`
identifies families that produced empty MAFFT outputs (alignment failures).
Their original raw sequences are recovered from `raw/` directories and appended.
This catches silent dropouts.
4. **Strip headers**: `sed -i 's/ .*//'` removes everything after the first
space in FASTA headers.
5. **Simple repeat/satellite detection** (three-tool consensus):
   - TRF (`trf 2 7 7 80 10 50 500 -d -h -ngs`) on each sequence, parsed by
`trf_parser.py`
   - SA-SSR (`sa-ssr -e -l 20 -L 50000 -m 1 -M 5000 -t ${THREADS}`)
   - mreps via `mreps_parser.sh`
   - `simple_repeat_filter_trim.R` interprets all three results, trims and sorts
sequences, separating satellites from non-satellites
6. **Classification**: `RepeatClassifier -threads ${THREADS} -consensi
${RM_LIBRARY}.nonsatellite` reclassifies the refined non-satellite consensi.
7. **Final library**: Classified non-satellites + satellites →
`${RM_LIBRARY}.strained`

**How "clean" vs "needs more refinement" is decided:**

The decision is made inside `TEtrim.py` (not in the provided files), but the
observable contract is:
- If the trimmed consensus is stable (didn't change significantly from the
previous round), it goes to `TEtrim_complete/`.
- If the consensus changed (extended at boundaries or internally trimmed), it
goes to `TEtrim_further/`.
- The `MIN_SEQ` parameter (default 3) provides a quality floor: if fewer than 3
sequences align, the consensus can't be refined and is likely kept as-is.

### Comparison to SINEderella

SINEderella has **no consensus refinement logic at all**. Its consensus set is a
fixed external input that is never modified. The closest analog is step-1 §6.1's
SubFam-based workflow, which:
1. Extracts candidate sequences from the genome
2. Splits into N chunks, builds a majority consensus per chunk via MAFFT
3. Produces a "fast, not-fully-converged" alignment (`input.clw`)
4. Hands off to a human for subfamily splitting decisions

The chunk-consensus approach in SINEderella's step-1 is a **one-shot** consensus
build — there is no iterative refinement. TEstrainer's BEAT loop could be
applied after the chunk-consensus step to:
- Iteratively extend consensus boundaries by re-BLASTing against the genome with
flanking regions (the `-f ${FLANK}` parameter controls extension distance)
- Trim internal low-quality regions via alignment-based trimming
- Detect and handle tandem repeats/satellites via the TRF+SA-SSR+mreps pipeline
- Provide a convergence criterion (empty `TEtrim_further/` directory) as an
automated stopping point, reducing the amount of manual inspection needed

The key distinction: SINEderella's step-1 §6.1 is about **subfamily splitting**
(clustering copies into groups), while TEstrainer is about **consensus
refinement** (improving the sequence of each consensus). These are complementary
— SINEderella could use TEstrainer's approach to refine each subfamily consensus
*after* the splitting step, *before* human review. The human would then review
refined consensi (with extended boundaries and trimmed low-quality regions)
rather than raw chunk-consensuses.

---

## 2. Overlap Resolution — repeatcraft.py and filteringOverlappingRepeats.R

### filteringOverlappingRepeats.R: Split-the-difference + nesting detection

This R script resolves overlapping repeat annotations through two mechanisms:

**Mechanism 1: Split overlapping regions in half**

For intervals on the same `seqid`, sorted by start position:
- If `start < lag(end)` and `end > lag(end)` (partial overlap where current
starts before previous ends, but current ends after previous): `new.start =
as.integer((start + ((lag(end) - start)/2)) + 1)` — the overlap region is split
in half, each annotation gets half.
- If `start == lag(end)` (adjacent, not overlapping): `new.start =
as.integer(start + 1)` — adjust by 1 to avoid zero-length overlap.
- If `end > lead(start)` and `end < lead(end)` (current overlaps with next):
`new.end = as.integer((end - (end - lead(start))/2))` — split the overlap with
the next interval.
- If `end == lead(start)` (adjacent to next): `new.end = as.integer(end)` — no
change needed.

This is a **geometric heuristic** — it does not use sequence similarity,
bitscore, or any TE-specific information to decide boundaries. It simply splits
the overlap region equally between the two annotations.

**Mechanism 2: Iterative nesting detection**

The `detect_nesting` function identifies fully nested TEs:
- A TE is "FULLY_NESTED" if `start > lag(start)` and `end < lag(end)`
(completely contained within the previous TE on the same seqid).
- This is iterated: after removing nested TEs, the remaining unnested TEs are
re-checked for nesting (handles multi-level nesting).
- Each nesting round is tracked with `nesting_round`.
- Nested TEs are labeled with `nested=FULLY_NESTED-roundN` in their GFF
attributes.

**Key point**: The nesting detection **preserves both annotations** — it labels
rather than removes. The nested TE stays in the output with an additional
attribute.

### repeatcraft.py: Defragmentation via label-then-merge

repeatcraft.py is a **defragmentation** tool, not an overlap resolver. It merges
closely spaced repeat fragments that likely belong to the same TE:

- **Gap-based merging**: The `tegap` parameter (default 150bp) controls the
maximum gap between fragments to be merged. Fragments within this gap are
grouped together.
- **Structural features**: If LTR_FINDER GFF is provided, LTR elements are
grouped based on structural features (LTR size, flanking regions) via
`fuseltr.fuseltr`.
- **Two modes**:
  - **Strict** (`fusetem.fusete` + `truemergetem.truemergete`): More
conservative grouping.
  - **Loose** (`extraFuseTEm.truefusete` +
`extraTrueMergeTEm.extratruemergete`): More aggressive grouping.
- **Label-then-merge strategy**: TEs are first labeled with group attributes
(LTRgroup, TEgroup), then records with the same group label are merged into
single records.
- **Short TE labeling**: `filtershortm.filtershortTE` identifies TEs below
`shortTEsize` threshold, which affects merge decisions.

The defragmentation is about merging fragments of the **same** TE, not resolving
overlaps between **different** TEs.

### EarlGrey's mergeRep function (earlGrey script)

The `mergeRep` function calls external scripts `rcMergeRepeatsLoose` and
`rcMergeRepeats`:
- First tries loose merge (`rcMergeRepeatsLoose`) with the RepeatMasker `.out`
and `.tbl` files, using a `.dict` file (genome dictionary) and `margin`
parameter.
- If loose merge fails (no `.filteredRepeats.bed` produced), falls back to
strict merge (`rcMergeRepeats`).
- Can optionally incorporate HELIANO Helitron detections via `-e $helitron_gff`.
- Post-processing: `awk` uppercases the 9th column (attributes) of the filtered
GFF.

### Comparison to SINEderella's CONFLICT flagging

SINEderella's approach (from the primer):
- Uses `bedtools merge -c 4 -o distinct` on step-1 search hits to find
`regions.by_subfam.bed` — genomic regions where multiple subfamilies' hits
overlap.
- In step 3, the CONFLICT flag is set when a locus falls inside such a region.
- SINEderella **never picks a winner** — it flags ambiguity for human review.
- All subfamily assignments are preserved; the CONFLICT flag is metadata, not a
resolution.

**Is EarlGrey's approach a legitimate alternative?**

The two approaches solve different problems:

1. **filteringOverlappingRepeats.R** resolves **physical overlap** between
annotations by splitting the overlap region. This is a geometric operation that:
   - Does not consider which annotation is more confident.
   - Does not preserve the original boundaries (both annotations are truncated).
   - Loses information about the extent of the original overlap.
   - But does preserve both annotations (unlike a "pick winner" approach).
   - The nesting detection is additive and information-preserving.

2. **SINEderella's CONFLICT flag** preserves **all information** about the
ambiguity:
   - Both subfamily assignments are visible.
   - The runner-up consensus is tracked (LEAK flag).
   - The human reviewer can see exactly which subfamilies conflicted and where.
   - No boundaries are modified.

**Verdict**: EarlGrey's `filteringOverlappingRepeats.R` is a legitimate
automated alternative for **physical overlap resolution** (where you need
non-overlapping intervals for downstream analysis like divergence calculation),
but it **loses information** that SINEderella deliberately preserves.
Specifically:
- The split-in-half approach discards which annotation originally spanned the
full region.
- The geometric split doesn't consider sequence quality or confidence.
- SINEderella's "flag and defer" strategy is more informative for annotation
quality assessment.

However, the **nesting detection** in `filteringOverlappingRepeats.R` is a
genuine value-add — it labels nested TEs with round numbers, which is
information SINEderella doesn't currently track. This could be adopted as an
additional flag in SINEderella's step-3 postprocessing without changing the
"flag and defer" strategy.

---

## 3. Pipeline Orchestration

### EarlGrey's structural approach

The `earlGrey` script is a linear pipeline with checkpointing and resumability:

**Stage sequence:**
1. Parameter checking (`Checks`) — validates inputs, sets defaults, checks for
whitespace in species/directory names
2. Dfam validation (`dfamCheck`) — checks for Dfam 4.0 database, generates
configuration script if missing
3. Directory creation (`makeDirectory`) — creates output directory structure
4. Genome preparation (`prepGenome`) — cleans headers, normalizes ambiguous
bases, creates `.dict` file
5. Initial mask (`firstMask` or `firstMaskCustomLib`) — optional, runs
RepeatMasker with known repeats
6. Database building (`buildDB`) — BuildDatabase from RepeatModeler
7. De novo detection (`deNovo1`) — RepeatModeler2 with genomeSampleSizeMax logic
8. TEstrainer (`strainer` or `strainerResume`) — consensus refinement
9. Optional clustering (`clust`) — cd-hit-est at 80% identity
10. Final mask (`novoMask`) — RepeatMasker with refined library
11. Optional HELIANO (`heliano_optional`) — Helitron detection
12. Defragmentation (`mergeRep`) — rcMergeRepeatsLoose or rcMergeRepeats
13. Summary plots (`charts`, `calcDivRL`) — pie chart and divergence plots
14. File organization (`sweepUp`) — copies key files to summary directory
15. Optional softmask — bedtools maskfasta

**Checkpointing and resumability:**

Each stage checks if output exists before running:
```bash
if [ ! -f ${OUTDIR}/${species}_Database/${species}-families.fa ] || stageStale
deNovo; then
    # run stage
    stageStamp deNovo
else
    # skip
fi


The stageStale and stageStamp functions implement checksum-based resume:

 • genomeHash(): Computes SHA256 of the input genome ($genOrig) once, caches in
   $_GENO_SHA.
 • stageStale <stageKey>: Returns 0 (true = must rerun) if checksum resume is
   enabled (checksumResume == "yes") AND the stored hash for this stage is
   missing or differs from the current genome hash. Otherwise returns 1 (false =
   can skip).
 • stageStamp <stageKey>: Records the current genome hash for this stage in
   ${OUTDIR}/.earlGrey_stamps/${stageKey}.sha256.
 • This is opt-in via -v yes — by default, stages are skipped based on output
   existence only (byte-for-byte identical to upstream behavior).

TEstrainer's internal resumability:

TEstrainer has its own resume mechanism (with -R flag):

 • Finds the last completed run number: ls ${DATA_DIR} | grep -P '^run_\d+$' |
   sed 's/run_//' | sort -n | tail -n 1
 • If no runs completed, starts fresh (unsets RESUME, removes run_0/ and tmp/)
 • If last run equals max runs, done
 • Otherwise, removes the incomplete last run and continues
 • The earlGrey script's strainerResume function validates exactly one TS_
   directory exists before resuming

Parallelism strategy:

 • RepeatMasker: rmthreads = ProcNum / 4 (minimum 1) — RepeatMasker's -pa flag
   uses its own internal parallelism.
 • RepeatModeler: Full ProcNum threads.
 • TEstrainer: Full ProcNum threads, but MAFFT jobs use THREADS / 4 threads each
   (allowing 4x parallelism for MAFFT).
 • RAM-aware thread capping (TEstrainer): MAX_SAFE_THREADS = AVAIL_MEM_MB / 800
   — caps threads based on available RAM to prevent OOM. If capped, MAFFT
   threads are recalculated.
 • GNU parallel: Uses --memfree ${MEM_FREE} (default 1G) to kill jobs that cause
   memory pressure.

deNovo1 genomeSampleSizeMax logic:

This is a notable algorithmic contribution for handling small/fragmented
genomes:

 • Computes "samplable genome size" by summing only contigs >= 40kb
   (RepeatModeler discards shorter contigs during sampling): awk
   '/^>/{if(len>=40000)sum+=len; len=0; next}{len+=length($0)}
   END{if(len>=40000)sum+=len; print sum+0}'
 • Sets -genomeSampleSizeMax based on cumulative RECON round thresholds:
    • ▌ = 363M: no cap (all 6 rounds)
    • ▌ = 120M: cap 81M (rounds 1-5)
    • ▌ = 39M: cap 27M (rounds 1-4)
    • ▌ = 12M: cap 9M (rounds 1-3)
    • < 12M: cap 3M (rounds 1-2)
 • This prevents RepeatModeler failures on small genomes where it would try to
   sample more sequence than available.

Library combination in novoMask:

When a RepeatMasker species or custom library was specified, novoMask combines
the TEstrainer-refined library with the curated library: cat $latestFile $RepSub
> ${species}_combined_library.fasta. This ensures both de novo-discovered and
known repeats are used for the final mask.

Optional clustering (clust):

cd-hit-est -d 0 -aS 0.8 -c 0.8 -G 0 -g 1 -b 500 -r 1 clusters TE consensus
sequences at 80% identity (the Wicker 80-80-80 rule for TE family level). This
is directly relevant to SINEderella's noted lack of consensus deduplication.

Comparison to SINEderella's orchestration

SINEderella's step1→2→3→4→5 structure is a simpler linear pipeline:

 • No explicit checkpointing mentioned in the primer.
 • Step 2's 10-cycle stochastic voting provides reproducibility control but not
   resumability.
 • No RAM-aware parallelism mentioned.

Worth adopting from EarlGrey:

 1 Output-existence checkpointing: Simple if [ ! -f output ] checks before each
   stage — low effort, high value for long-running pipelines.
 2 Checksum-based resume: The stageStale/stageStamp pattern with SHA256 of input
   — opt-in, doesn't change default behavior.
 3 RAM-aware thread capping: AVAIL_MEM_MB / MEM_PER_JOB_MB calculation —
   prevents OOM in parallel ssearch36 runs.
 4 Samplable genome size computation: Summing contigs above a threshold — could
   inform SINEderella's step-1 search parameters for fragmented genomes.

--------------------------------------------------------------------------------


4. Concrete Borrowable Ideas

 • Iterative BEAT consensus refinement (from TEstrainer_for_earlGrey.sh, the
   while [ $RUN_NO -le $RUNS ] loop): Apply the
   BLAST→extract-with-flanks→MAFFT→trim loop to SINEderella's step-1 §6.1
   chunk-consensus output. Currently, chunk-consensuses are handed to a human
   for review with no automated refinement. Adding a BEAT loop (with convergence
   stopping criterion: empty TEtrim_further/ directory) would automatically
   extend consensus boundaries and trim low-quality regions before human review,
   reducing manual effort. The MIN_SEQ parameter (default 3) provides a quality
   floor.
 • Tandem repeat pre-filtering via TRF (from TEstrainer_for_earlGrey.sh, the trf
   parallel call in the per-iteration loop): Run trf 2 7 7 80 10 50 500 -d -h
   -ngs on each consensus before searching. SINEderella's step-1 searches whole
   consensi against the genome via sear — pre-filtering tandem-repeat-rich
   consensi would reduce false positive hits from simple repeats masquerading as
   SINEs. The trf_parser.py output could feed a pre-filter flag.
 • Multi-tool satellite detection consensus (from TEstrainer_for_earlGrey.sh,
   post-loop TRF + SA-SSR + mreps section): TEstrainer runs three independent
   tools (TRF, SA-SSR, mreps) and combines results via
   simple_repeat_filter_trim.R. SINEderella's step-1 has no satellite/simple
   repeat detection — adding this triple-tool consensus would prevent satellite
   sequences from being assigned to SINE subfamilies in step 2's voting.
 • RAM-aware parallel thread capping (from TEstrainer_for_earlGrey.sh,
   AVAIL_MEM_MB / MEM_PER_JOB_MB calculation): MAX_SAFE_THREADS = AVAIL_MEM_MB /
   800 with automatic recalculation of per-job threads. SINEderella's step 2
   runs 10 cycles of ssearch36 -T <threads> — adding this cap would prevent OOM
   on memory-constrained systems, especially when running multiple ssearch36
   instances in parallel.
 • Checksum-based stage resumability (from earlGrey,
   stageStale/stageStamp/genomeHash functions): SHA256 of input genome stored
   per-stage in a .earlGrey_stamps/ directory. SINEderella's step1→2→3→4→5
   pipeline has no resumability — adding this pattern (opt-in via a
   --checksum-resume flag) would allow re-running specific stages when the input
   changes without re-running the entire pipeline.
 • Missing consensi recovery (from TEstrainer_for_earlGrey.sh, find
   ${DATA_DIR}/run_*/mafft/ -empty -type f block): Identifies families that
   produced empty alignment outputs, then recovers their original sequences from
   raw/ directories. SINEderella's step 2 voting could lose sequences to
   alignment failures — adding a similar recovery pass (check for sequences
   present in step-1 output but absent from step-2 results) would catch silent
   dropouts.
 • Iterative nesting detection with round labels (from
   filteringOverlappingRepeats.R, detect_nesting function and iteration loop):
   Iteratively identifies fully nested TEs and labels them with
   nested=FULLY_NESTED-roundN. SINEderella's step-3 CONFLICT flagging could add
   nesting detection as an additional quality signal — a SINE inserted inside
   another TE's locus is biologically meaningful and currently not tracked.
 • Samplable genome size computation (from earlGrey, deNovo1 function, awk
   one-liner for contigs >= 40kb): Summing only contigs above a length
   threshold. SINEderella's step-1 search parameters (SFL=0.8, min
   similarity=65%) are fixed — computing samplable genome size could allow
   parameter adjustment for fragmented assemblies where most contigs are short.
 • Split-the-difference overlap resolution as optional output (from
   filteringOverlappingRepeats.R, the mutate(new.start = ...) block): The
   geometric split of overlapping regions in half. SINEderella's CONFLICT flag
   deliberately defers resolution, but for downstream analyses that require
   non-overlapping intervals (e.g., divergence calculation), offering an
   optional "resolved" output with the split-in-half approach (while keeping the
   flagged version as primary) would add utility without losing information.
 • cd-hit-est consensus deduplication (from earlGrey, clust function):
   cd-hit-est -d 0 -aS 0.8 -c 0.8 -G 0 -g 1 -b 500 -r 1 clusters at 80%
   identity. SINEderella has no internal clustering/consolidation of redundant
   consensus records (per the primer). Adding an optional cd-hit-est pass on the
   input consensus set before step-1 would reduce redundant searches and voting
   cycles when near-duplicate consensus definitions are present.
 • Genome preparation with ambiguous base normalization (from earlGrey,
   prepGenome function, sed -i '/^>/! s/[DVHBPE]/N/g'): Replaces IUPAC ambiguity
   codes (D, V, H, B, P, E) with N. SINEderella's step-1 sear search against the
   genome could benefit from pre-normalizing ambiguous bases to prevent spurious
   matches or alignment artifacts.
 • Short /tmp path for pybedtools socket workaround (from earlGrey, calcDivRL
   function, divcalc_tmp="/tmp/egdiv_${species}"): Creates a short per-species
   temp path in /tmp to avoid the 108-char AF_UNIX socket path limit when
   pybedtools sets tempfile.tempdir. If SINEderella uses pybedtools (it uses
   bedtools merge in step-1), this workaround prevents OSError: AF_UNIX path too
   long on systems with long output paths.

