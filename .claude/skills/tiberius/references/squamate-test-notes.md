# Tiberius 2.1.0: answers for the squamate head-to-head test

Pinned: Gaius-Augustus/Tiberius 58f0e287181c7652b9b77ab62dc4ee8d7a2ff9bf (HEAD of main 2026-12-10 = tag v2.1.0, 0 commits apart; pyproject.toml:7 `version = "2.1.0"`).
The core (chunking, stitching, region->gene, filters, GTF writer) is NOT in this repo but in the PyPI package bricks2marble 0.2.0
(Dockerfile:35 pins `bricks2marble==0.2.0`, `hidten==1.0.0`). Cloned at C:\work\code_digests\bricks2marble, commit 5bcf14d99931576246f77cfcf8e1f25c8f724867 = tag v0.2.0.
Citations: `T:` = Tiberius repo, `B:` = bricks2marble repo (both at the pins above). hidten 1.0.0 (Viterbi layer) only downloaded as wheel, NOT read: everything about its internals is UNVERIFIED.

## Which image/commit is "tiberius_2.1.0"
- tiberius.py:24-26: image tag = `importlib.metadata.version("tiberius")` = pyproject version 2.1.0; docker://gaiusaugustus/tiberius:2.1.0, cached as singularity/tiberius_2.1.0.sif. VERIFIED. Tag v2.1.0 == HEAD, so no pin difference. (Whether the Docker Hub image 2.1.0 was built from exactly this commit: UNVERIFIED, no build log read.)
- tiberius.py:258-261 `singularity pull` needs network (compute node ok, login node not). tiberius.py:186-207 queries Docker Hub for newer tags (3 s timeout, silent on failure).

## 1. Input handling
- Names: cut at first space only (B io/util.py:58; split_name default True). Dots, `__`, any length: no rule found (VERIFIED: no check in util.py/fasta.py). `CHROM__OFFSET` passes unchanged into GTF column 1 (B annotation.py:238).
- Case: vertebrates.yaml:4 `softmasking: False` -> main.py:456 softmasking=False -> eval_model_class.py:276 one_hot(repeats="omit") -> B struct/fasta.py:55-56 drops the repeat flag; rows 5-8 (acgt) equal rows 0-3 (B fasta.py:44-54). So lowercase is IGNORED, soft-masking has no effect with `vertebrates`. VERIFIED. (A softmasked model would use channel 6; mismatch raises ValueError, eval_model_class.py:440-462.)
- Letters: only ACGTNacgt mapped; every other byte (IUPAC, `\r`) becomes N (code 4) (B io/fasta.py:202-209). `\n` stripped (B fasta.py:269); CRLF files turn `\r` into N characters inside sequence (inference from :269+:209; UNVERIFIED by run). N is a 5th input channel (`N="track"`, eval_model_class.py:277). HMM emission of N: UNVERIFIED (hidten).
- Short sequences: < `--min_genome_seqlen` (default 1000, tiberius_args.py:77-78, main.py:451) are dropped silently: B io/util.py:76-77 filter, no log line for dropped ones (log only "Split N sequences into G groups", B io/fasta.py:253-260). VERIFIED. Your smallest pieces (<1 kb) would vanish with no message.
- Many sequences: no per-sequence process; sequences sorted longest-first and put in groups (B io/fasta.py:195,214-251). A group = sequences >= 0.1*T (T_delta=0.1, main.py:574) chunked at length T; when the next sequence is smaller than 0.1*T, a new group starts with T = next sequence length rounded UP to a multiple of lcm(2,9,parallel_factor) (B io/util.py:83-88; main.py:572). Every sequence is padded with -1 (read as N, fasta.py:40) to a whole number of chunks (fasta.py:194). So a 5-kb piece costs one chunk of its own group's T, small. Per-group overhead = one HMM shape per distinct T (tf.function retrace likely; UNVERIFIED speed effect).
- Clamp: if longest contig < seq_len, seq_len is reduced to longest contig rounded down to a multiple of 18 (main.py:144-174; issue #115). Not relevant for your sets (pieces up to Mb).
- seq_len must be divisible by 9 and 2 (main.py:134-141); 400,050 is (vertebrates.yaml:8). >500,400 warns (main.py:488-492). parallel_factor = divisor of seq_len closest to sqrt (main.py:177-189).
- Gz input: extracted to a NamedTemporaryFile in the system temp dir, full genome size (B annotate.py:725-740). Use plain .fa to avoid a 1.4-2.3 GB temp file.

## 2. Genes at sequence ends
- A gene running off a sequence end is DROPPED. B annotate.py:84-107 `_transcripts_from_regions`: a transcript counts only after a following intergenic region closes it (lines 99-102, nothing appended after the loop ends -> trailing partial gene lost), and a leading transcript (regions[0] not intergenic) is removed (line 105-106). Test: test_transcripts_from_regions_drops_leading_partial (B tests/tools/test_annotate.py:133). VERIFIED by reading; no run.
- The HMM start state is not forced to intergenic: start distribution is near-uniform random init (B tf/hmm/tools.py:718-742, np.random.normal scale 0.01; train_start_dist False, T hmm.py:49), so a partial gene can be decoded at a sequence start, but it is then discarded as above. No end-distribution found (UNVERIFIED, hidten).
- Consequence for cut genomes: every RefSeq gene crossing a piece boundary is lost at piece level (also first/last gene of each piece, also genes inside the first/last intergenic-less stretch). Merging adjacent pieces afterwards cannot recover them. Expected recall loss ~ (number of boundary-crossing genes). Whole genome loses only genes at real chromosome/scaffold ends.

## 3. Output
- GTF (or GFF3, chosen by extension .gtf/.gff/.gff3, main.py:406-407,426-428; several paths allowed, extra ones written per group, main.py:550-554). Source column "Tiberius" (main.py:573).
- Per transcript (B annotation.py:212-291): gene, transcript, start_codon, stop_codon, then CDS and exon (identical coordinates) per block, intron lines between. Stop codon is INSIDE the last CDS block (stop_codon = last 3 nt of CDS, :245-250) -> matches "CDS with stop included". Frame column computed (:265-269). 1-based closed coordinates.
- IDs: gene `g{n}`, transcript `g{n}_t1` (B annotation.py:18-19); n counts across groups (annotate.py:499,521), `--id_prefix` prepends to gene_id/transcript_id (main.py:31-44,584-589). One isoform per gene (annotate.py:130-141: one Transcript per Gene). Rows are written group by group (long sequences first), within a group by sequence name sorted, then by start (annotate.py:116-128): not globally coordinate-sorted.
- Log: `<output stem>.log` next to the GTF (B annotate.py:672), root logging handlers are cleared (B log.py:34) so progress goes to that file, not to stderr/slurm .out. Contains "Predicted N genes ... Removed N genes by postprocessing" per group (annotate.py:503-518) and total/peak memory at the end (:744-757). Look there first.

## 4. Silent filters (T main.py:537-555 postprocess, applied per group)
1. check_min_coding_length(annot, 200) : transcripts with total CDS < 200 nt removed (B tools/post.py:11-32).
2. check_inframe_stop_codons : transcripts with any in-frame stop except the last codon removed (post.py:35-86; skips CDS < 6 nt, :77). Frame is taken from first CDS base; a transcript is not removed for missing ATG, wrong splice sites or CDS length not multiple of 3 (no check_exon_boundaries call; post.py:89 exists but is unused here: VERIFIED only that main.py does not call it).
"Removed N genes by postprocessing" = these two filters (counts logged annotate.py:514-518).
Before them: spliced-stop REPREDICTION (default on; `--no_spliced_stop_reprediction` turns off): transcripts whose CDS has an in-frame stop after splicing are re-decoded with a restrictive 24-state HMM instead of being dropped (T spliced_stop.py:1-16, 98-151; eval_model_class.py:553-680); spans longer than seq_len or touching a re-predicted boundary are left to filter 2 (eval_model_class.py:564-565, spliced_stop.py:143-146). Prewarm builds one HMM per power-of-two tile 16384..seq_len at load (eval_model_class.py:653-680): slow start, extra GPU memory (UNVERIFIED size).
No overlap filter, no minimum intron, no score/probability: Tiberius output carries no confidence value (VERIFIED: GTF score column "." in rows above).

## 5. Chunk borders (stitching)
1. Each sequence cut into non-overlapping chunks of T; forward and reverse strand decoded separately by LSTM + Viterbi per chunk (eval_model_class.py:266-317).
2. Where two neighbouring chunks disagree at the boundary (last state != first state, or last state not an intergenic/intron state 0-3), the boundary is marked (B annotate.py:147-172).
3. A window of 2*repred_t = T (reprediction_factor 0.5, main.py:575) centred on that boundary is re-decoded (annotate.py:245,287-290,311-314); strand flag passed as evidence (concat_strand_to_reprediction=True).
4. `_merge_replace_center` (annotate.py:175-189): states of left/right chunk replaced by the re-decoded centre only where they agree somewhere; if no agreement on either side the merge fails and the whole gene crossing the boundary is set to intergenic (annotate.py:347-365, 203-213) = gene lost.
5. Then labels of each sequence concatenated and split to regions (annotate.py:367-391).
=> genes crossing chunk borders can be lost when merging fails; this applies in whole genome and cut genome alike (borders every 400 kb), but pieces <=400 kb have none inside.
- Batch size: `--batch_size` = number of chunks per LSTM and per Viterbi batch (eval_model_class.py:430-432, 493-495). Larger = faster, more GPU RAM; no effect on predictions (VERIFIED only in that batches are independent in these loops). `adapt_batch_size` (eval_model_class.py:231) is defined but I found no caller in tiberius/*.py, so the batch size is NOT scaled up for the smaller-T groups. Auto size only when --batch_size omitted (main.py:443-448,237-287; 80 GB -> ~16-18). Your 16 equals the README A100-80GB value (README.md:284).

## 6. Resources and failure modes
- GPU: needs TensorFlow GPU; tiberius.py:275-283 `singularity run --nv` (+ --nvccli if available), `--cleanenv`. Error cuDNN NOT_SUPPORTED -> exit with "use --seq_len <= 500004" (eval_model_class.py:398-417). OOM -> lower --batch_size (README.md:317-318).
- CPU RAM: a whole group is read and one-hot encoded at once; group size limit `--group_size_limit` default 100,000,000 padded nt (tiberius_args.py:60-61; counted B io/fasta.py:232-235). Rough one-hot size 6 ch x 4 B per nt (UNVERIFIED estimate; check "peak memory" line in .log).
- Resume: none. Output file must not exist (B annotate.py:667-670 FileExistsError), results appended group by group (annotate.py:519) so a crashed run leaves a partial GTF that must be removed. codingseq/protseq files are truncated at start (main.py:532-535).
- Network at run time: weights downloaded from weights_url (vertebrates.yaml:3, main.py:289-316) into `<repo>/../model_weights` or, if not writable, CWD (main.py:357-382) - inside a read-only .sif this falls back to CWD; Docker Hub query and image pull in launcher. Cache the weights dir to avoid a download per job (UNVERIFIED how your run did it).
- Temp: only the .gz extraction above; no per-chunk files.
- Threads: no CPU thread option; TF default.

## Things I could not verify
- hidten 1.0.0 internals (Viterbi parallel decoding, N emission, end-of-chunk behaviour): not read.
- Real memory per chunk/group and speed effect of many small groups: no run.
- Whether Docker Hub image 2.1.0 matches this commit/bricks2marble 0.2.0 exactly.
- CRLF behaviour (inferred).
