# Facts: hifiasm 0.25.0 loses about half the genes on two reptile HiFi data sets

Two unpublished reptile assemblies (not included, called **A** and **B** here). Every number was measured; the method is given with it.
Control genome: *Sicista trizona* (public HiFi run ERR16751478 and its own hifiasm assemblies), called **trizona**.

## 1. Data
| | A | B | trizona |
|---|---|---|---|
| HiFi platform | PacBio Revio, 2 runs pooled, same individual | Revio, 2 runs pooled | Revio, 1 run |
| bases, reads | 33.0 Gb, 5.21 M reads | 36.1 Gb | 71.5 Gb, 4.07 M reads |
| read length mean / N50 | 6.3 kb / 6.7-6.9 kb | 6.0 kb | 17.6 kb / 17.6 kb |
| median read QV (every 20th read, from base qualities) | 38.6-38.7; 20 % of reads below Q30 | not measured | 31.0; 45 % below Q30 |
| k-mer peak (hifiasm log) | 16x | 19x | 26x (one main peak, het shoulder near 13-16) |
| GenomeScope2 haploid size / heterozygosity / error | 1.92 Gb / 0.23-0.25 % / 0.086 % (k31) | 1.66 Gb / 0.49-0.53 % / 0.082 % | 2.55 Gb / 0.82-0.84 % / 0.076 % (k21) |
| GenomeScope2 over-dispersion ("bias") | 0.30 | 0.46 | 0.61 |
| ploidy (Smudgeplot) | diploid (AB class dominates) | diploid | - |

## 2. Assemblies (BUSCO sauropsida_odb12 for A/B; compleasm mammalia_odb10 for trizona)
| | A | B |
|---|---|---|
| hifiasm default, primary: complete / N50 / size | 44.4 % / 0.037 Mb / 1.29 Gb | 43.6 % / 0.034 Mb / 1.13 Gb |
| hifiasm -n 1 | 60.4 % / 0.039 Mb / 1.80 Gb | 59.0 % / 0.035 Mb / 1.66 Gb |
| hifiasm -n 1 --max-od-ec 0.08 | 63.2 % / 0.042 Mb | - |
| Flye 2.9.6 (unpurged) | 93.1 % (13.9 % duplicated) / 0.251 Mb / 2.72 Gb | 87.2 % (19.2 % dup) / 0.127 Mb / 2.61 Gb |
| Flye + purge_dups | 92.6 % (1.4 % dup) / 0.424 Mb / 1.93 Gb | 86.4 % (1.1 % dup) / 0.241 Mb / 1.69 Gb |
All reads map back to purged Flye: A 99.89 %, B 99.70 %. Flye duplicates were shown to be second-haplotype copies (78 % of 687 aligned pairs >= 98 % identical; one copy at half depth).

trizona, hifiasm 0.25.0 default (gene sets differ, compare within trizona only):
| trizona reads | contigs | N50 | complete (S/D/F/M) |
|---|---|---|---|
| all (25x, 17.6 kb) | 259 | 49.3 Mb | 98.6 / 1.0 / 0.1 / 0.3 |
| 3/4 | 1,093 | 8.36 Mb | 92.9 / 6.4 / 0.3 / 0.4 |
| 1/2 (13x) | 4,771 | 1.50 Mb | 92.6 / 4.6 / 1.3 / 1.5 |
| all, every read cut into ~6.6 kb pieces (all bases kept) | 915 | 21.7 Mb | 98.3 / 1.3 / 0.15 / 0.3 |
| 1/2, cut to 6.6 kb (A-like: 13x, 6.6 kb reads) | 7,794 | 0.98 Mb | 92.5 / 4.0 / 1.8 / 1.7 |
| 1/5 (5.6x) | 22,240 | 0.136 Mb | - |
| 1/10 (2.8x) | 21,029 | 0.070 Mb | - |
A at 1/5 (3.4x) gave 0.068 Gb of raw unitigs (N50 20 kb); A at 1/10: 0.005 Gb. trizona at 1/10: 1.43 Gb raw unitigs.

## 3. Where sequence is lost in hifiasm (A)
- Default run: raw unitig graph (r_utg) 1.53 Gb, about 40 % of the diploid size; primary + alternate = r_utg. Loss happens before contigs.
- Three genes present in Flye and missing in hifiasm were traced: their reads exist (normal depth), form isolated small pieces of the read
  graph, and are removed by the tip cut (-n 3). With -n 1 the raw unitigs are 3.67 Gb (near the full diploid content), but contigs stay short.
- Contig ends of the -n 1 primary: 104,432 of 105,404 ends (99.1 %) are dead ends in r_utg (no link); only 972 sit at a branch.
  Read depth on the Flye assembly 1-3 kb inside and beyond those ends is 12-13x on both sides (as elsewhere): reads cover the ends.
- Fragmented genes lie at contig ends: of 936 genes hifiasm fragments and Flye has whole, 60 % are within 2 kb of a contig end (24 % for genes complete in both).

- Control for the dead ends (share of unitig ends with no link in r_utg; script deadends.sh, 2026-12-09):
| r_utg | ends without a link | unitigs >= 20 kb |
|---|---|---|
| A default | 90.2 % | 94.9 % |
| A -n 1 | 85.4 % | 84.5 % |
| trizona 1/2, reads cut to 6.6 kb (A-like) | 20.9 % | 32.9 % |
| trizona 1/2 | 47.8 % | 49.8 % |
| trizona all reads | 8.3 % | 8.9 % |
  At the same depth and read length trizona unitigs end without a link 4x less often: the dead ends are specific to A, not a product of
  fragmentation alone.

## 4. hifiasm stage statistics (from the hifiasm logs)
| | A, 16x, default | trizona 1/2 cut to 6.6 kb |
|---|---|---|
| corrected bases, rounds 1 / 2 / 3 | 77.4 / 78.9 / 41.2 Mb of 33 Gb | 49.7 / 2.0 / 0.39 Mb of 35.7 Gb |
| overlaps found (final round) | 41.3 M | 91.9 M |
| strong / weak | 15.4 M / 26.0 M | 50.9 M / 41.0 M |
| exact / inexact | 29.2 M / 12.1 M (29 % inexact) | 87.8 M / 4.0 M (4.4 % inexact) |
| r_utg segments / links / bases | 58,818 / 15,696 / 1.53 Gb | 106,578 / 240,824 / 5.18 Gb |
| "primary contig coverage range" line | [27, infinity] | [10, infinity] |
| tips removed (ug_ext_gfa) | 21,106 | 10,608 |
B default: corrected 84.1 / 82.4 / 42.1 Mb; overlaps 47.2 M, exact 32.6 M.
Correction per round at 10 rounds (-r 10) on random read subsets: A 1/10: 0.634, 0.645, 0.204, 0.132, 0.068, 0.041, 0.025, 0.018, 0.012,
0.009 Mb; A 1/5: 3.48, 3.63, 1.48, 1.01, 0.54, 0.33, 0.19, 0.12, 0.07, 0.04 Mb; B 1/10: 1.015, 1.037, 0.415 ... 0.029 Mb;
trizona 1/5: 20.7, 2.37, 0.59, 0.21, 0.09 ... 0.014 Mb; trizona 1/10: 9.61, 1.50, 0.36 ... 0.009 Mb.
Pattern: in A and B round 2 >= round 1 at every depth; in trizona round 1 does most of the work.

## 5. Correction at heterozygous sites (A, reads of 4 small regions, stock hifiasm -r 1/2/3/5 --write-ec, corrected reads mapped to the Flye region)
Het sites = 2 alleles in raw reads, minor >= 3 reads and >= 20 %.
| region | het sites | minor-allele share raw > r1 > r2 > r3 > r5 | reads switching allele per step |
| control (hifiasm keeps it) | 43 | 0.379 0.358 0.277 0.219 0.218 | 12.8 % 9.2 % 5.8 % 0.2 % |
| lost 1 | 165 | 0.410 0.403 0.389 0.382 0.382 | 2.6 % 2.6 % 2.4 % 2.1 % |
| lost 2 | 316 | 0.323 0.307 0.298 0.283 0.273 | 3.3 % 1.9 % 2.0 % 2.5 % |
| lost 3 | 362 | 0.419 0.412 0.415 0.408 0.399 | 4.2 % 2.8 % 2.2 % 1.7 % |
Bases differing from Flye at non-het positions fall each round (errors are corrected). Het-site switches are a small part of all corrected
bases (control round 1: 81 of 3,278).

## 6. Interventions that did not help (A)
| intervention | result |
|---|---|
| --hom-cov 16 (with -n 1) | 60.4 %, unchanged |
| -l 0 (no purging) | 54.8 %, D 7.1 % |
| -n 0 | primary 2.75 Gb, 105,447 contigs, mostly debris |
| -n 0 --ctg-n 0 -p 0 -m 0 | 4.89 Gb, 388,259 contigs |
| patch: accept overlaps of corrected reads with 0.05-0.5 % mismatches (exact-match check in ecovlp.cpp) | overlaps +9 to 30 %, region bases in r_utg not recovered |
| patch: reciprocal-overlap threshold 0.866 -> 0.75 / 0.6 | identical to stock |
| every read given twice (copy renamed) | correction keeps more of the 2nd haplotype; region bases in r_utg fall (e.g. control 71,980 -> 46,444 bp) |
| patch: het-site threshold s_hap_cov = infor_cov = 2 | same; control region 71,980 -> 0 bp |
| RagTag patch of purged Flye with hifiasm contigs | no BUSCO change |

## 7. What is NOT the cause (each tested with the trizona controls or measured)
low depth alone; short reads alone; both together (A-like trizona still N50 0.98 Mb, 96.5 % complete); read accuracy (A better than trizona);
heterozygosity (A lower than trizona); uneven coverage (A over-dispersion lower). John's options (-s 0.30 --primary --dual-scaf) vs default:
identical log numbers.

## 7b. Order of the filters (checked in the source, 2026-12-09)
clean_graph (Overlaps.cpp) calls clean_weak_ma_hit_t (line 39390), then gen_init_sg (line 39394). Lines 39397-39415 of clean_graph are a
commented-out OLD copy of the next steps; the same calls now live INSIDE gen_init_sg (lines 39228-39269) and DO run: ma_hit_sub (39235),
detect_chimeric_reads (39237), ma_hit_cut (39239), ma_hit_flt (39241), ma_hit_contained_advance (39243), ma_sg_gen (39247), --dbg-gfa
writes the graph at this point ("raw", 39248), then asg_arc_del_trans (39249). After that: ul_clean_gfa (39432) and asg_cut_tip (39468).
(An earlier version of this section, from one reviewer's reading, said these calls were not active; that was wrong: they moved.)
clean_weak_ma_hit_t (11177-11248): an overlap with ml == 0 ("weak") is marked and then deleted in both directions (update_weak_by_contain,
11154) unless check_weak_ma_hit (5655-5686) finds a strong (ml == 1), undeleted overlap of the same read with a third read that spans the
weak overlap's interval and itself overlaps the weak partner. An overlap is made strong in Correct.cpp (8768, 9089, 9097; also 8013, 8054)
when it spans a heterozygous site in use (score 1, at least 2 reads per allele); weak = spans no such site.

## 7d. Counts around clean_weak_ma_hit_t (A, 4 region read sets, stock 0.25.0 defaults + counters, HIFIASM_DBG_WEAK; 2026-12-09)
| region | reads | overlaps before (per read) | weak | deleted by the weak clean-up | reads with >= 1 overlap |
|---|---|---|---|---|---|
| control | 190 | 1,500 (7.9) | 91 % | 52 (3.5 %) | 146 (77 %) |
| lost 1 | 171 | 642 (3.8) | 76 % | 28 (4.4 %) | 113 (66 %) |
| lost 2 | 713 | 1,350 (1.9) | 51 % | 112 (8.3 %) | 307 (43 %) |
| lost 3 | 484 | 3,240 (6.7) | 31 % | 334 (10.3 %) | 357 -> 352 (74 %) |
The weak-overlap clean-up removes 3-10 % and almost no read loses its last overlap there: it is NOT the main loss. The loss is earlier.
These counts are of R_INF.paf (sources), which holds only overlaps with is_match == 1 (same haplotype); is_match == 2 (other haplotype)
overlaps go to R_INF.reverse_paf (push_final_overlaps, Assembly.cpp 683-684, 1592-1593). The read graph is built from sources.
Lost regions have far more strong (het-site) overlaps (54-77 % after the clean-up vs 10 % in the control).
Next: count reverse_paf too, and the same counts on A-like trizona regions.

## 7c. Caveats raised by reviewers, not yet tested
- A's reads are natively short (Revio, mean 6.3 kb); trizona reads cut in silico to 6.6 kb keep long-read library properties.
- Fragmented genes near contig ends (60 % vs 24 %) are not corrected for contig and gene length.
- Het-site shares in section 5 are measured against one Flye haplotype sequence.

## 8. Not yet measured
- Per-read fate through clean_graph (which filter removes which overlap / read) in a lost region.
- Overlap statistics per read in lost vs kept regions (strong/weak/inexact, containment).
- Whether the two pooled runs differ (run-specific k-mers) - Smudgeplot shows no mixture signal.
- Repeat content and structure of A vs trizona.
- Same diagnostics on B.
