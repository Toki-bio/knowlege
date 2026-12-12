

## 1. Structural Signal Detection (SINEFinder.py)

### 1.1 The regex pattern

SINEFinder's `SINEFinder` class (subclass of `MotifFinder`) defines a single
composite regex pattern in the `pattern` class attribute:

```python
pattern = (
    ('TSD_region_1', ".{,40}"),       # 0–40 bp upstream flank (TSD search
space)
    ('a_box', "[GA][CGA]TGG"),          # RNA pol III A-box
    ('spacer_1', ".{25,50}"),           # 25–50 bp between A-box and B-box
    ('b_box', "GTTC[AG]A"),             # RNA pol III B-box
    ('spacer_2', ".{20,500}?"),         # 20–500 bp (non-greedy) B-box → polyA
    ('polyA', "A{6,}|T{6,}"),           # poly-A or poly-T tail (≥6 bp)
    ('TSD_region_2', ".{,40}"),        # 0–40 bp downstream flank (TSD search
space)
)


These are concatenated by _construct_pattern() into one named-group regex:
(?P<TSD_region_1>.{,40})(?P<a_box>[GA][CGA]TGG)(?P<spacer_1>.{25,50})(?P<b_box>G
TTC[AG]A)(?P<spacer_2>.{20,500}?)(?P<polyA>A{6,}|T{6,})(?P<TSD_region_2>.{,40})

Concrete signals and thresholds:


 Signal  Pattern/Constraint                  Biological basis
 ──────────────────────────────────────────────────────────────────────────────
 A-box       [GA][CGA]TGG (3 bp motif, 6      RNA pol III internal promoter
                     possible sequences)          A-box
 B-box               GTTC[AG]A (2 possible        RNA pol III internal promoter
                     sequences: GTTCA, GTTGA)     B-box
 A→B spacer          25–50 bp                     Conserved spacing between pol
                                                  III boxes in tRNA-derived
                                                  SINEs
 B-box→polyA spacer  20–500 bp (non-greedy ?)     SINE body length; non-greedy
                                                  prevents overextension past
                                                  first polyA
 Poly-A/T tail       ≥6 consecutive A or T        RNA pol III termination
                                                  signal
 TSD search regions  40 bp on each side           Target site duplication
                                                  flanks


The search is run on both strands: TSD_ORIENTATION is set to 'FR' in the options
dict (line ~90 of SINEFinder.py), and search() calls findall() separately for
forward ('F') and reverse-complement ('R') directions. Reverse-complement is
computed by _revcomp() using a translation table.

1.2 TSD verification — the key false-positive filter

Pattern matching alone would produce many false positives. The critical filter
is evaluate_TSD(), which is called after search() in the run() function:


sf.search(kwargs['TSD_ORIENTATION'])
sf.evaluate_TSD()


evaluate_TSD() iterates over every pattern match and calls
get_best_match(TSD_region_1_seq, TSD_region_2_seq). Only matches where tsd[3] >=
self.cfg['TSD_SCORE_CUTOFF'] get TSD_status = True; all others get TSD_status =
False and are silently dropped in _prepare_matches_for_output() (the continue on
TSD_status == False).

TSD matching algorithm (seed-and-extend):

 1 Seed (get_seed()): Slides a window of TSD_MIN_WORDSIZE (5 bp) over
   TSD_region_1_seq. For each 5-mer, searches for an exact match in
   TSD_region_2_seq via seq2.find(p). Returns the first seed found.
 2 Extend (extend_match()): Extends the seed left and right simultaneously.
   Tracks mismatches separately for each direction (end_mm, start_mm). Extension
   stops in a direction when either the sequence boundary is reached or
   mismatches + direction_mm > TSD_MISMATCH_TOLERANCE (2). Terminal mismatches
   are clipped (subtracted from the final match coordinates).
 3 Score: score = (m1[1] - m1[0] + 1) - mismatches * TSD_MISMATCH_PENALTY =
   match_length − mismatches × 1. With TSD_SCORE_CUTOFF = 10 and max 2
   mismatches, the minimum passing TSD is 12 bp with 2 mismatches (12 − 2 = 10)
   or 10 bp with 0 mismatches.
 4 Orientation: get_best_match() tries both forward ('F') and reverse ('R', via
   reverse-complementing seq2) orientations, keeping the highest-scoring result.

Additional false-positive avoidance in the pipeline (AnnoSINE_v2
process_tsd_output):

The is_at_seq() function filters TSDs that are pure A/T:


def is_at_seq(seq, tolerance):
    base_dict = Counter(seq.lower())
    if 'a' in base_dict: base_dict.pop('a')
    if 't' in base_dict: base_dict.pop('t')
    return sum(base_dict.values()) <= tolerance


Called with tolerance=0 on both left and right TSD sequences. If either TSD is
pure A/T, record_tsd is set to 0 (rejected). This prevents poly-A tails from
being mistaken for TSDs.

1.3 Processing mode

SINEFinder processes sequences in chunkwise mode (RUNTYPE = 'chunkwise'), with
CHUNKSIZE = 10000 and OVERLAP = 1000. The FastaIterator._read_chunk() method
reads 10 kb at a time with 1 kb overlap to avoid losing matches at chunk
boundaries. Duplicate matches from overlap regions are handled by the overlap
logic in _read_chunk() (it carries the last OVERLAP bp into the next chunk and
adjusts startpos).

1.4 What SINEderella lacks

SINEderella has zero structural signal detection. Its step 1
(step1_search_extract.sh) searches with sear using whole-consensus queries
against the genome — it never looks for A-boxes, B-boxes, poly-A tails, or TSDs.
A candidate locus is defined purely by alignment overlap with an existing
consensus, not by any internal structural feature. This means SINEderella cannot
discover SINEs in regions where no consensus exists in its input database, and
it cannot distinguish a real SINE from a random alignment hit using structural
criteria.

--------------------------------------------------------------------------------


2. Consensus/Candidate Boundary Refinement

AnnoSINE_v2 performs multi-stage boundary refinement. SINEderella performs none.

2.1 Stage 1: Initial extraction with flanking (process_hmm_output_3)

HMM hits are extracted with −30 bp upstream and +50 bp downstream flanking:


input_tsd_sequences[pre_num] = output_genome_sequence[num_id][
    update_hmm_output[num_return_pos]['start'] - 30 :
    update_hmm_output[num_return_pos]['end'] + 50
]


For SINEFinder-based candidates (process_sine_finder), the TSD is stripped and
flanking is added:


if s <= e:
    start = s + tsd - 30    # remove TSD, add 30bp upstream flank
    end = e - tsd + 50      # remove TSD, add 50bp downstream flank


2.2 Stage 2: TSD-based boundary correction (process_tsd_output)

After TSD search (via TSD_Searcher_multi.js), boundaries are adjusted:

 • TSD exists: starts.append(hmm_start[t] - 30 +
   int(hmm_pos[t][1].split('-')[1].replace(')', ''))) — the SINE boundary is set
   to the inner edge of the TSD. The extracted sequence includes ±100 bp
   flanking for the subsequent BLAST step.
 • TSD does not exist: starts.append(hmm_start[t] + 30), ends.append(hmm_end[t]
   - 50) — falls back to the HMM boundary adjusted by the original flanking
   offsets.

Critical filter: Only candidates with valid TSDs proceed to step 3. In
process_tsd_output:


if 'tsd not exist' not in line.split('|')[1]:
    flag = True
    tem = line
else:
    flag = False


Candidates without TSDs are excluded from Step2_extend_blast_input.fa.

2.3 Stage 3: MSA-based boundary refinement (process_blast_output_1)

This is the most sophisticated refinement step. The candidate (with ±100 bp
flanking from step 2) is searched against the whole genome (minimap2 in v2,
BLAST in v1). Then:

 1 Per-position hit counting (hit_list): For each candidate, a dictionary maps
   every genomic position to the number of BLAST/minimap2 hits covering that
   position:


for pos in range(blast_res[i][j]['start'], blast_res[i][j]['end']):
    if pos in hit_list[i]:
        hit_list[i][pos] += 1
    else:
        hit_list[i][pos] = 1


 2 Copy-number threshold: repeat_number = int(math.ceil(family_count[m] *
   factor_copy)) where family_count[m] is the total hit count and factor_copy
   defaults to 0.15 (15%). Only positions with hit count ≥ this threshold are
   retained:


res = get_keys(hit_list[m], repeat_number)  # positions with count >= threshold


 3 Continuity splitting (split_by_continuity): The retained positions are split
   into continuous blocks (consecutive positions differing by 1). Each block
   represents a core region of the SINE.
 4 Boundary shift check: The outermost continuous block's boundaries are
   compared to the expected boundaries (100 bp from each end of the query, since
   ±100 bp flanking was added):


if max(abs(blast_pre[0]['start'] - 100),
       abs(blast_pre[0]['end'] - (length[m] - 100))) >= max_shift:  #
max_shift=50
    update_pos.append({})  # reject


 5 Gap check: If there are exactly 2 continuous blocks, the gap between them is
   checked:


if abs(blast_pre[0]['end'] - blast_pre[1]['start']) >= max_gap and \
    blast_pre[0]['end'] < length[m]-100 and \
        blast_pre[1]['start'] > 100:
    del blast_pre[0]  # remove the shorter block


 6 Terminal copy-number check: The copy number at the first and last base of the
   query must be ≤ pos (hardcoded to 1):


if hit_list[m][0] <= pos and hit_list[m][length[m] - 1] <= pos:


This ensures the SINE doesn't extend beyond its true boundaries (if the terminal
positions have high copy number, the boundary is wrong).

 7 Final boundary correction:


if bound == 'msa':
    new_pre_start = tsd_bound_start[t] + update_pos[t][0]['start'] - 100
    new_pre_end = tsd_bound_start[t] + update_pos[t][-1]['end'] - 100
elif bound == 'tsd':
    # Sequence extracted from TSD boundaries, but reported boundaries from MSA
    finder_seq.append(output_genome_sequence[seq_id][old_pre_start:old_pre_end])


2.4 Stage 5: Tandem repeat filtering (process_trf)

Runs TRF (Tandem Repeat Finder) with parameters 2 5 7 80 10 10 2000 -d -h -l 6.
Filters out candidates where tandem repeat sequence covers ≥ 50% of the
candidate length:


if trf_length >= input_trf_prob * seq_length[counter]:  # input_trf_prob=0.5
    flag = False


2.5 Stage 6: Inverted repeat verification (process_irf + extend_seq)

extend_seq() extracts only the terminal regions of each candidate for IRF input:

 • ≥ 200 bp: 100 bp from each end (concatenated, middle discarded)
 • 100–200 bp: 50 bp from each end
 • < 100 bp: entire sequence

IRF runs with 2 3 5 80 10 20 500000 10000 -d -h -t4 74 -t5 493 -t7 10000. Only
candidates with an inverted repeat of length ≥ 10 are retained:


if irf_length >= 10:
    flag = True
    break


2.6 Comparison to SINEderella

SINEderella extracts candidate sequences with bedtools getfasta -s using fixed
boundaries from bedtools merge — no refinement whatsoever. The extracted
sequence is aligned as-is against the consensus. There is no per-position
copy-number profiling, no boundary shift tolerance, no tandem repeat filtering,
and no inverted repeat verification. A SINEderella candidate's boundaries are
determined entirely by where the initial sear search hit happened to start and
end, merged with any overlapping hits within 500 bp.

--------------------------------------------------------------------------------


3. Redundancy Consolidation / Clustering

3.1 Pre-clustering merge: merge_same_hmm_output

Before any candidate processing, overlapping HMM hits on the same chromosome and
strand are merged. The v2 version uses a sorted-list approach:


def merge_same_hmm_output(hmm_output_record):
    def is_overlapping(record1, record2):
        if record1['strand'] != record2['strand']:
            return False
        return record1['start'] <= record2['end'] and record1['end'] >=
record2['start']

    hmm_output_record = sorted(hmm_output_record, key=lambda x: (x['id'],
x['start']))
    update_positions = {}
    last_merged_record = None
    for num_record in hmm_output_record:
        record_id = num_record['id']
        if record_id not in update_positions or not is_overlapping(num_record,
last_merged_record):
            update_positions.setdefault(record_id, []).append(num_record)
            last_merged_record = num_record
            continue
        last_merged_record['start'] = min(num_record['start'],
last_merged_record['start'])
        last_merged_record['end'] = max(num_record['end'],
last_merged_record['end'])
        last_merged_record['family'] =
f"{num_record['family']}/{last_merged_record['family']}"
        last_merged_record['e_value'] = num_record['e_value']
    return [record for records in update_positions.values() for record in
records]


This is a simple overlap-based merge — if two HMM hits overlap on the same
chromosome and strand, they are combined into one candidate with the union of
their coordinates. Family names are concatenated with /. This prevents the same
genomic region from generating multiple candidates due to overlapping HMM
profiles.

3.2 Structural filtering pipeline (steps 4–6)

Before clustering, candidates pass through three structural filters that remove
false positives:

 1 Step 4 — RNA head identification (blast_rna + process_rna): BLAST against a
   database of tRNA (954 entries), 5S rRNA (712 entries), and 7SL RNA (63
   entries). Candidates are classified by their best RNA match. The e-value
   filter is ≥ 1e-15 (candidates below this are removed from filter_out). This
   validates that the SINE head is derived from a known RNA source.
 2 Step 5 — Tandem repeat filtering (process_trf): Removes candidates where ≥
   50% of the sequence is tandem repeats.
 3 Step 6 — Inverted repeat filtering (process_irf): Keeps only candidates with
   an inverted repeat ≥ 10 bp (the terminal inverted repeat / TIR-like structure
   expected at SINE boundaries).

These filters reduce the candidate pool before clustering, which is critical for
preventing false-positive-driven oversplitting.

3.3 Final clustering: cluster_sequences


def cluster_sequences(out_genome_assembly_path, cpus):
    os.system('cd-hit-est '
              '-i ' + out_genome_assembly_path + '/Step6_irf_output.fasta '
              '-o ' + out_genome_assembly_path + '/Step7_cluster_output.fasta '
              '-c 0.8 -M 0 '
              '-T ' + str(cpus) + ' > /dev/null 2>&1')


(Note: the v2 code has a bug where out_genome_assembly_path is missing before
the string concatenation in the -i and -o arguments — + '/Step6_irf_output.fasta
' should be out_genome_assembly_path + '/Step6_irf_output.fasta '. The intent is
clear from context and the v1 code.)

cd-hit-est at 80% identity (-c 0.8) is the sole clustering mechanism. cd-hit-est
uses a greedy incremental clustering algorithm: it sorts sequences by length
(longest first), and each subsequent sequence is compared only to the cluster
representatives (not all members). If a sequence is ≥ 80% identical to an
existing representative, it joins that cluster; otherwise, it becomes a new
representative. -M 0 sets unlimited memory.

After clustering, each cluster representative is renamed:


with open(out_genome_assembly_path+'/Step7_cluster_output.fasta', 'r') as f_1:
    with open(out_genome_assembly_path+'/Seed_SINE.fa', 'w') as f_2:
        num = 0
        for line in f_1:
            if line[0] == '>':
                new_line = f'>SINE_{num} ' + line.replace('>', '')
                f_2.write(new_line)
                num += 1
            else:
                f_2.write(line)


Each cluster becomes one SINE_N family in Seed_SINE.fa. The representative
sequence (longest member of the cluster, per cd-hit-est's sorting) becomes the
consensus.

3.4 Why this prevents oversplitting

The 80% identity threshold is relatively permissive — it consolidates sequences
that share 80%+ identity into one family. For comparison, the BWR-finder
oversplitting problem (1009 families for human chr22 vs AnnoSINE's 8) likely
comes from either no clustering or too-high identity threshold. The structural
pre-filters (TRF, IRF, RNA head) also remove spurious candidates that would
otherwise form singleton clusters.

The multi-stage filtering before clustering is key: by the time sequences reach
cd-hit-est, they have already been validated for TSD presence, RNA-derived
heads, absence of tandem repeats, and presence of inverted repeats. This means
the clustering operates on a cleaner input, reducing the chance that noise
creates spurious clusters.

3.5 Comparison to SINEderella

SINEderella has no internal clustering or consolidation of redundant consensus
records. It assumes the input consensus set is already curated to one entry per
real subfamily. It has no logic to merge near-duplicate consensus definitions.
If two input consensuses are 95% identical, SINEderella will happily assign
copies to both, creating artificial subfamily splits.

--------------------------------------------------------------------------------


4. Copy-Number / Confidence Estimation

4.1 How blast_count is computed

In process_blast_output_1, after reading the BLAST/minimap2 output:

 1 Collect all hits per query: For each candidate (query), all genomic hits are
   collected into blast_inter[num_blast], each with start, end, and id
   (chromosome).
 2 Length filter: Each hit is filtered by alignment length:


threshold = factor_length * (length[num_blast] - 200)  # factor_length=0.3
if abs(end - start + 1) >= threshold:
    blast_res_0[num_blast].append(blast_inter[num_blast][seq])


The -200 accounts for the ±100 bp flanking added in step 2. So a hit must cover
at least 30% of the SINE's core length (excluding flanking) to be counted.

 3 Count: family_count[m] = len(blast_res_0[num_blast]) - 1 — the minus 1
   removes the self-hit (the query aligning to itself, which is always the first
   entry at index 0).
 4 Storage: This count is stored as blast_count in the output header:


header = '{}|blast_s:{}|blast_e:{}|blast_count:{}|blast_l:{}'.strip()


So blast_count = number of genomic loci (excluding self) where the candidate
SINE aligns with coverage ≥ 30% of the core SINE length. It is a raw count, not
normalized by SINE length or genome size.

4.2 How blast_count is used

blast_count serves two purposes:

 1 Minimum copy number filter: if family_count[m] >= min_copy_number (default 1
   in v2, was 20 in v1). Candidates below this threshold are rejected
   (update_pos.append({})).
 2 Boundary determination threshold: repeat_number =
   int(math.ceil(family_count[m] * factor_copy)) where factor_copy = 0.15. This
   sets the minimum per-position hit count required for a position to be
   considered part of the SINE core. A position must be covered by at least 15%
   of the total hit count to be included in the boundary.

4.3 Comparison to SINEderella's sim_ratio

SINEderella's sim_ratio (from the primer, step 3 postprocessing):

 • Per-copy measure: sim_ratio = copy_bitscore / consensus_self_bitscore
 • Self-alignment bitscore of the consensus against itself normalizes for
   consensus length
 • ~1.0 = near-identical to consensus, <0.3 = highly degraded/truncated
 • Measures per-copy quality (how well does this individual copy match the
   consensus)

AnnoSINE's blast_count:

 • Per-candidate (family-level) measure: count of genomic hits passing length
   filter
 • Not normalized by length or genome size
 • Measures family abundance (how many copies exist in the genome)

These measure fundamentally different things. sim_ratio answers "is this copy a
good representative of its assigned subfamily?" blast_count answers "is this
candidate a real, genome-wide repeat family or a one-off false positive?"

Is blast_count a better copy-number proxy? Yes, for the specific purpose of
estimating family abundance — it directly counts genomic occurrences. sim_ratio
cannot serve as a copy-number proxy at all; it's a quality metric. However,
blast_count has limitations:

 • It's not normalized by genome size or SINE length, so a 500 bp SINE in a 3 Gb
   genome will have a different baseline count than a 150 bp SINE in a 100 Mb
   genome.
 • The 30% length filter is relatively permissive, so fragmented/partial copies
   inflate the count.
 • It doesn't distinguish high-quality full-length copies from degraded
   fragments.

A combined approach (count + per-copy quality) would be stronger than either
alone.

--------------------------------------------------------------------------------


5. Concrete Borrowable Ideas

 1 Structural pre-filter regex (SINEFinder.py pattern class attribute, lines
   ~380–390) → SINEderella step 1. The A-box [GA][CGA]TGG, B-box GTTC[AG]A,
   poly-A ≥6 bp, and A→B spacer 25–50 bp regex could be run as a pre-filter on
   sear hit regions before extraction. This would reject alignment hits that
   land in random sequence with no pol III promoter structure, reducing
   false-positive candidates entering the SubFam/MAFFT pipeline. The regex is
   trivially cheap to run (Python re.search on ~500 bp windows).
 2 Seed-and-extend TSD verification (SINEFinder.py get_seed() + extend_match() +
   evaluate_TSD(), with TSD_MIN_WORDSIZE=5, TSD_MISMATCH_TOLERANCE=2,
   TSD_SCORE_CUTOFF=10) → SINEderella step 3 postprocessing. After a copy is
   assigned to a subfamily, extract ±40 bp flanking and run the seed-and-extend
   TSD search. Add a TSD_verified boolean flag to the output table. This would
   give SINEderella users a structural quality signal it currently completely
   lacks, at near-zero computational cost (the algorithm is O(n×m) on 40 bp
   sequences).
 3 Per-position copy-number profiling for boundary refinement
   (process_blast_output_1, hit_list dict + split_by_continuity() + 15%
   threshold) → SINEderella step 1. After sear search and bedtools merge, but
   before bedtools getfasta extraction, re-search each candidate region against
   the genome and build a per-position hit-count profile. Use the 15% threshold
   + continuity splitting to trim the candidate boundaries to the core repeat
   region. This would fix SINEderella's current problem of extracting
   fixed-boundary sequences that may include flanking non-repeat sequence, which
   degrades downstream alignment quality.
 4 cd-hit-est at 80% identity for consensus deduplication (cluster_sequences(),
   -c 0.8) → SINEderella step 1, before asSINEment. Run cd-hit-est on the input
   consensus set before assignment. If two consensuses cluster together at 80%,
   merge them (or flag for manual review). This directly addresses SINEderella's
   documented weakness of having no internal logic to merge near-duplicate
   consensus definitions, which causes artificial subfamily splits when the
   input database has redundant entries.
 5 Tandem repeat filtering (process_trf() with TRF + 50% coverage threshold) →
   SINEderella step 3 postprocessing. Run TRF on each assigned copy and flag
   those where tandem repeats cover ≥50% of the sequence. These are likely false
   positives (simple repeat expansions misidentified as SINEs). This is a cheap
   filter that adds a quality signal SINEderella currently lacks.
 6 Terminal inverted repeat verification (extend_seq() + process_irf() with IRF,
   ≥10 bp IR threshold) → SINEderella step 3 postprocessing. Extract terminal
   100 bp from each end of each assigned copy, run IRF, and flag copies with no
   detectable inverted repeat ≥10 bp. SINEs typically have terminal inverted
   repeat-like structures at their boundaries; absence is a strong
   false-positive signal. This would be a new IR_verified column in the output
   table.
 7 RNA-derived head classification (blast_rna() + process_rna(), BLAST against
   tRNA/5S rRNA/7SL RNA database, e-value ≥1e-15 filter) → SINEderella step 3
   postprocessing. BLAST the 5' end (first ~100 bp) of each assigned copy
   against a tRNA/5S/7SL database. Add a head_type column
   (tRNA/5S_rRNA/7SL_RNA/Unknown) to the output. This validates the RNA-derived
   origin of the SINE head, which is a core biological feature of SINEs that
    SINEderella never checks. The database is small (~1729 entries) so this is
    fast.
  8 Poly-A/T anti-TSD filter (is_at_seq() with tolerance=0) → SINEderella step
    3, alongside the TSD verification from idea #2. When verifying TSDs, reject
    any TSD candidate that is pure A/T (no G or C bases). This prevents poly-A
    tails from being mistaken for TSDs, a specific false-positive mode that
    would be introduced by adding TSD verification without this guard.
  9 Boundary shift tolerance (max_shift=50 parameter in process_blast_output_1)
    → SINEderella step 1. When refining candidate boundaries via the copy-number
    profile (idea #3), allow up to 50 bp shift between the profile-derived
    boundaries and the original sear hit boundaries. If the shift exceeds 50 bp,
    reject the candidate entirely. This prevents the boundary refinement from
    "drifting" into adjacent repeat copies, which would create chimeric
    candidates.
 10 Gap tolerance in copy-number profile (max_gap=10 parameter in
    process_blast_output_1) → SINEderella step 1. When splitting the copy-number
    profile into continuous blocks, allow small gaps (≤10 bp) within the core
    region. If a gap exists, check whether it's internal (not at the boundaries)
    and remove the shorter flanking block. This handles minor alignment gaps in
    the copy-number profile without rejecting the entire candidate.

--------------------------------------------------------------------------------


6. Validation against output files

The following intermediate output files were reviewed to validate the code
tracing:

 • Output_Files/Step2_tsd.txt: Confirms the TSD search output format. The header
   line is > left_sequence left_start left_end right_sequence right_start
   right_end. For each candidate, a line starting with > followed by the
   sequence ID, strand, and coordinates. If a TSD is found, the next line
   contains the left TSD sequence, its start-end coordinates (e.g., (3-17)), the
   right TSD sequence, and its start-end coordinates. Mismatches are denoted by
   lowercase letters or dashes. This exactly matches the parsing logic in
   process_tsd_output where hmm_pos[t][1].split('-')[1].replace(')', '')
   extracts the end coordinate.
 • Output_Files/Step4_rna_output.fasta: Confirms the RNA head classification.
   The header ends with |t, which is the tRNA classification appended by
   process_rna (new_line = line.strip() + '|' + hit_record[num].strip() + '\n').
   This validates that the RNA-derived head identification step is functioning
   and tagging outputs.
 • Output_Files/Step7_cluster_output.fasta: Confirms the cd-hit-est clustering
   output before the SINE_N rename. The file contains the representative
   sequence of the cluster with the full header preserved from
   process_blast_output_1 (including blast_count, blast_s, etc.). This validates
   that cluster_sequences operates on the structurally filtered candidates and
   outputs the longest member of each cluster.


