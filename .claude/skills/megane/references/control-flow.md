# Control flow of one sample

> Type: reference. Line numbers valid at `0f23d36`. `main` = `1_indiv_call_genotype.py`. Parameters: `docs/parameter_settings.txt`.

| Step | Called at | What happens | Cut-offs |
|---|---|---|---|
| 1. Repeat library | main:185-192 | RepeatMasker output to BED; library to blast database and 11-mers; sliding windows of read length blasted against the library give, for each element, the list of similar elements | `reshape_rep.py:97-147` |
| 2. Read extraction | main:217 | See below | clip >= 20 bp, distant pair >= 2,000 bp or no insert size |
| 3. Classify clips | main:227-237 | blastn of clips against the library; ties for the best e-value are all kept. Clips without a hit are tested for poly(A) | identity 80, word 11, e-value 1e-5; 10 of 12 bases A or T near the clip edge (`find_additional_pA.py:15`) |
| 4. Unmapped reads | main:248-252 | Repeat part against the library, the rest against the genome | at most 20 genome hits |
| 5. Hybrid reads | main:264 | A mate lying >= 90 % inside a reference element makes its partner a "hybrid" read for that element, unless both mates lie in the same element | `process_distant_read.py:15` |
| 6. Pair breakpoints | main:271 | Left and right breakpoint of the same class; poly(A) allowed on one side | distance < 50 bp, >= 1 read per side |
| 7. Reference repeats | main:273 | Drop candidates in simple repeats; set aside those inside a similar reference element | `pair_breakpoints.py:313-382` |
| 8. Rescue inside elements | main:278-283 | Longest mapped flank per side; removed if its k-mers are multi-mapping (only when the k-mer set `-mk` is given); then blastn against the genome | see below |
| 9. Pool, add hybrids | main:291-292 | Overlapping candidates merged; hybrid reads of the same element added | within 500 bp of the breakpoint |
| 10. Filter | main:294 | See below | learned per sample |
| 11. Group, write | main:296-298 | Candidates sharing the same clips are grouped | |
| 12. Genotype | main:430-474 | TSD depth, spanning reads, discordant reads | see below |

## Read extraction (`cpp/extract_discordant.cpp:816-1049`)

1. Supplementary and unpaired reads are skipped (834-835); unmapped reads are kept if they share repeat k-mers (837-861).
2. Reads with hard clips are discarded (873).
3. Distant pair: insert size 0 or >= 2,000 bp, both mates mapped (881-885).
4. If a supplementary alignment starts within 50 bp of the primary one, the read is taken as a short deletion, not an insertion (917-928).
5. The clip is written for the primary and `SA` alignments; the mapped part is written too, for step 8 (959-990).
6. Low-complexity limits: mapped part or clip >= 70 % one base (defines at 65-66).

## Rescue inside a similar reference element (`scripts/process_mapped_seq.py`)

1. Needs >= 3 supporting reads (parameter 22).
2. blastn of the flank against the genome: identity 95, word 30, e-value 1e-5.
3. Accepted if there is one hit, or if the best hit is >= 98 % identical and the second is < 98 % (134-138), and the hit is at the expected position (146). One passing side is enough (183-190).

## Filter (`scripts/filter_candidates.py:31-343`)

1. The fit uses only clean candidates: support on both sides and e-value < 1e-25.
2. The distribution is a mix of one and two copies: the second peak has twice the mean and 1.414 times the sigma.
3. Keep if the read count reaches the threshold, one side has e-value <= 1e-15, and there is >= 1 hybrid read (or a higher count without one).
4. "High" confidence: a hybrid read on both sides, or both sides below 1e-25.
5. With fewer than 3 clean candidates no fit is made: threshold 3 reads, or 5 without hybrid reads.

## Genotype (`scripts/merge_allele_evidence_ins.py:861-971`)

- Enough reads spanning the empty site: one copy.
- Otherwise the depth of the duplicated bases (TSD) decides: at or above the threshold two copies, else one.
- An outlier in spanning reads (`S`) or depth (`D`) replaces PASS; discordant-read outliers do not (874-875 are commented out).
