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
| (caveat) | the exact/inexact counter carries the authors comment "this seems not right" (Assembly.cpp 1429); not yet recomputed from --write-paf | |
| r_utg segments / links / bases | 58,818 / 15,696 / 1.53 Gb | 106,578 / 240,824 / 5.18 Gb |
| "primary contig coverage range" line | [27, infinity] | [10, infinity] |
| dead-end tips put back by ug_ext_gfa ("# tips::" line; it rescues deleted tips, gfa_ut.cpp 3256-3300) | 21,106 | 10,608 |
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
Next: done in 7e.

## 7e. Same-haplotype and other-haplotype overlaps, A vs A-like trizona (job 34649128 on Monsoon, log /scratch/sk4386/hetflip/dbgweak2_34649128.log, 2026-12-09)
Same counters plus R_INF.reverse_paf (other haplotype). Trizona regions: three 90-kb windows of trizona contigs, reads cut to A's length and depth (150-194 reads).
Read selection identical for A and trizona: primary alignment wholly inside the window, >= 90 % of the read aligned, identity >= 98 % (script tri_regions.sh; trizona reads from therioserver:/home/toki/gof/ctl31/edited.bam, half the reads cut to 6.6 kb).
| region | reads | same-hap overlaps per read | other-hap overlaps | reads with no overlap of either kind | reads with only other-hap overlaps | r_utg bases / region bp |
|---|---|---|---|---|---|---|
| A control | 190 | 7.9 | 86 | 44 (23 %) | 0 | 72,193 / 91,317 |
| A lost 1 | 171 | 3.8 | 164 | 57 (33 %) | 1 | 64,565 / 72,529 |
| A lost 2 | 713 | 1.9 | 1,744 | 268 (38 %) | 138 (19 %) | 28,542 / 88,856 |
| A lost 3 | 484 | 6.7 | 1,880 | 126 (26 %) | 1 | 160,793 / 174,306 |
| trizona 1 | 150 | 12.8 | 1,042 | 0 | 0 | 158,849 / 90,000 (both haplotypes) |
| trizona 2 | 170 | 14.3 | 1,614 | 0 | 0 | 167,476 / 90,000 |
| trizona 3 | 194 | 16.6 | 2,486 | 0 | 0 | 181,303 / 90,000 |
Reading (counts are of each read's OWN overlap list; see 7f for both sides of a pair): in A, 23-38 % of reads have an empty own list, even in the
control that hifiasm keeps; in trizona at the same length and depth none do.
The split by haplotype (reads left with only other-haplotype overlaps) matters in one region (lost 2, 19 %), not in the others.
So most of the loss is that overlaps are not found, or found from one read only (7f), before any haplotype classing. The het-split hypothesis is
at most a second factor. Trizona keeps both haplotypes (r_utg about 2x the window); A keeps about one or less.
Next: an independent all-vs-all overlap census (minimap2) on the same read sets: do the no-overlap reads have partners that hifiasm misses?


## 7f. Independent overlap census and one-sided overlaps (job 34649131 on Monsoon, log /scratch/sk4386/hetflip/ovcensus_34649131.log, 2026-12-09)
Same 7 read sets. Stock hifiasm 0.25.0 (module) with --write-paf (h.ovlp.paf = R_INF.paf, same-haplotype list, written at the end of correction).
minimap2 2.30 -c -X -x ava-pb; a "proper" overlap = block >= 1000 bp, identity >= 0.96, both alignment ends reach a read end within 500 bp.
| region | reads | no hifiasm same-hap overlap, either side of the pair | of these, minimap2 finds partners | their minimap2 partners (median) / best identity (median) | no overlap in the read's OWN list | overlap pairs listed by one read only |
|---|---|---|---|---|---|---|
| A control | 190 | 7 | 7 | 4 / 0.9989 | 36 | 354 of 1,844 (19 %) |
| A lost 1 | 171 | 14 | 14 | 3 / 0.9993 | 45 | 249 of 883 (28 %) |
| A lost 2 | 713 | 184 | 182 | 329 / 0.9945 | 257 | 829 of 1,915 (43 %) |
| A lost 3 | 484 | 27 | 27 | 5 / 0.9994 | 95 | 691 of 3,891 (18 %) |
| trizona 1 | 150 | 0 | - | - | 0 | 51 of 1,903 (2.7 %) |
| trizona 2 | 170 | 0 | - | - | 0 | 5 of 2,437 (0.2 %) |
| trizona 3 | 194 | 0 | - | - | 0 | 14 of 3,230 (0.4 %) |
Reading:
- Section 7e's "no overlap at all" (23-38 %) counted each read's OWN list only. Counting both sides of a pair, only 4-8 % of A reads have no
  same-haplotype overlap (lost 2: 26 %). The difference is the next finding:
- In A, 18-43 % of overlap pairs are found from one read only (X lists Y, Y does not list X); in trizona 0.2-2.7 %.
  Whether hifiasm keeps or drops one-sided pairs is NOT yet traced: ma_sg_gen (Overlaps.cpp 2900) makes one arc per listed overlap;
  asg_symm -> asg_arc_del_asymm (1008-1033) deletes arcs without their reverse; asg_symm is called e.g. from asg_arc_del_triangular_advance (4393).
  If one-sided pairs reach ma_sg_gen unrepaired, A loses up to 43 % of its read-graph edges there.
- The reads hifiasm leaves without any same-hap overlap DO overlap other reads (minimap2, identity about 0.999): hifiasm misses real overlaps.
- Lost 2 is a high-copy repeat: 713 reads in 89 kb (about 50x vs 13x), the missed reads overlap a median 329 other reads at 0.9945.
  Its loss is a repeat problem (k-mer occurrence filter / chain cap), not the same mechanism as lost 1 and 3.


## 7g. One-sided pairs are deleted, and keeping them (job 34649144 on Monsoon, log /scratch/sk4386/hetflip/keep1side_34649144.log, 2026-12-09)
Code (found by the ChatGPT reviewer, checked): clean_graph calls normalize_ma_hit_t_single_side_advance (Overlaps.cpp 1139-1200) on sources
(39362) and reverse_sources (39364), before clean_weak_ma_hit_t (39390). A pair listed by one read only gets a reciprocal record built
(set_reverse_overlap) and BOTH records are set del = 1 (1185-1191). The exception (recuse_el && el) is off for HiFi (recuse_el = is_ont = 0).
So 7d/7e counted the lists after this deletion. Patch for the test: env HIFIASM_KEEP1SIDE keeps the one-sided pairs (del = 0) in the
sources call only; everything else stock. Same 7 read sets, stock vs keep:
| region | one-sided pairs | reads with no overlap at all: stock -> keep | r_utg bases (segments, links): stock -> keep | p_ctg bases (longest): stock -> keep | region bp |
|---|---|---|---|---|---|
| A control | 349 | 44 -> 7 | 72,193 (1, 0) -> 142,455 (9, 22) | 72,193 -> 89,825 (89,825) | 91,317 |
| A lost 1 | 245 | 57 -> 14 | 64,565 (3, 0) -> 36,489 (1, 0) | 64,565 (25,087) -> 36,489 (36,489) | 72,529 |
| A lost 2 (repeat) | 697 | 268 -> 139 | 28,542 -> 31,443 | 28,542 -> 31,443 | 88,856 |
| A lost 3 | 671 | 126 -> 27 | 160,793 (7, 0) -> 215,379 (13, 16) | 124,289 (40,504) -> 115,635 (63,341) | 174,306 |
| trizona 1-3 | 18 / 5 / 14 | 0 -> 0 | unchanged within 3 % | unchanged | 90,000 |
Reading: the deletion of one-sided pairs is where most A reads lose their overlaps (no-overlap reads fall by 50-85 % when they are kept);
in trizona it removes almost nothing. Keeping them reconnects reads and gives the control its full length, but it does not reliably
recover sequence: lost 1 gets worse, lost 3 gets a longer contig but fewer bases. Possible reasons: some kept one-sided overlaps are wrong
(another copy), or a region read set is too small to judge. The whole-genome test (BUSCO) decides; jobs 34649161 (default) and 34649163 (-n 1),
BUSCO 34649162 / 34649164.
Still open: why A produces one-sided pairs at all (overlap search is per query; see GLM hf-7, incomplete).


## 7h. Where one-sided pairs come from: per-query log of the final overlap pass (job 34649169 on Monsoon, log /scratch/sk4386/hetflip/dirlog_34649169.log, 2026-12-09)
Code: the final lists (R_INF.paf, written by --write-paf) come from one pass after the correction rounds: Assembly.cpp 2107 ha_ec_ff(1) ->
ecovlp.cpp 6385 cal_ov_r -> ha_print_ovlp_stat_0 -> worker_hap_dc_ec_gen_new_idx (ecovlp.cpp 3981): h_ec_lchain with bandwidth 0.001, then
h_ec_lchain_fast_new (5047). In fast_new a chained candidate is kept as before if the target is in the read's lists from the previous round
(same or other haplotype) and the coordinates agree (5077-5113); a candidate NOT in those lists is kept only if exact_ec_check passes,
i.e. the two corrected reads match exactly (5114-5123); previous entries with el == 1 (exact) are added back (5138-5165).
Test patch: env HIFIASM_DBG_DIR logs, per query read, the chained candidates, the kept targets with class, and the previous lists
(script dirclass2.awk). Counts agree with --write-paf (1,844 / 883 / 1,915 / 3,891 kept entries; one-sided pairs as in 7f).
One-sided pair = X keeps Y as same haplotype, Y does not keep X. X always re-chained Y and had Y in its previous same-hap list.
| region | one-sided | Y chained X, X not in Y's previous lists, exact check failed | Y chained X, classed other haplotype | Y never found X |
|---|---|---|---|---|
| A control | 354 | 330 | 24 | 0 |
| A lost 1 | 249 | 213 | 36 | 0 |
| A lost 2 (repeat) | 829 | 519 | 264 | 46 |
| A lost 3 | 691 | 563 | 128 | 0 |
| trizona 1 / 2 / 3 | 51 / 5 / 14 | 6 / 3 / 6 | 45 / 2 / 8 | 0 |
Reading: the overlap finder is NOT the problem (Y finds X as a candidate almost always). The asymmetry is inherited from the last
correction round: X recorded Y, Y recorded nothing for X (or recorded it as other haplotype). In the final pass a candidate without a
previous record survives only by an exact match, which inexact A overlaps fail; then normalization (7g) deletes the one-sided pair.
Next: the same per-query log inside the correction rounds (worker_hap_ec: chained -> aligned -> phased), to see why Y drops X there.


## 7i. The asymmetry is made by the alignment step of each correction round (jobs 34649174 and 34649179 on Monsoon, logs /scratch/sk4386/hetflip/asymstage_34649174.log, dirlog2_34649179.log, 2026-12-09)
Counter after every stage of every correction round (one-sided same-hap entries in R_INF.paf): only the full search worker_hap_ec changes
the lists; cal_update_ec_multiple and worker_hap_post_rev change nothing (no sub-rounds ran at default settings). A control: one-sided
304 of 426 after round 1, 450 of 1,034 after round 2, 431 of 1,623 after round 3, 354 of 1,844 after the final pass; trizona 1: 179 of
1,753, then flat, 51 of 1,903 after the final pass.
Per-query log inside worker_hap_ec (candidates after h_ec_lchain -> kept after gen_hc_r_alin_ea -> class after rphase_hc), per read:
| region | round 1: candidates / aligned / same-hap | round 3: candidates / aligned / same-hap |
|---|---|---|
| A control | 29.5 / 2.6 / 2.4 | 29.6 / 9.7 / 8.8 |
| A lost 1 | 30.3 / 2.0 / 1.9 | 30.3 / 6.5 / 4.6 |
| A lost 2 (repeat) | 178.6 / 3.2 / 1.2 | 180.3 / 11.1 / 2.5 |
| A lost 3 | 44.2 / 3.0 / 2.1 | 44.4 / 12.8 / 7.0 |
| trizona 1 / 2 / 3 | 22.9 / 20.2 / 12.7; 26.0 / 23.8 / 14.2; 30.4 / 29.5 / 16.5 | unchanged |
In A only 7-10 % of chained candidates pass the alignment step in round 1 (trizona 88-97 %). In the one-sided pairs of every round, more
than 90 % are "Y had X as a candidate, the alignment Y->X failed", while X->Y passed (alignment error count / overlap length in X's
direction about 2 %, below the limit max_ov_diff_ec = 0.04, option --max-od-ec, CommandLines.cpp 272). The alignment (Correct.cpp 25617 gen_hc_r_alin: extension error rr <= err over
windows of the QUERY, e_max = 1.5 err) is end to end and tiled on the query read, so it can pass from one read and fail from the other.
An independent minimap2 census (7f) aligns the same pairs at about 99.9 % identity, but minimap2 clips read ends. Being tested: whether A's
read ends carry sequence that breaks the end-to-end alignment (soft-clips against the region reference; hifiasm -z to trim ends).


## 7j. Cause found: Twist universal (Ampli-Fi) adapters, Illumina TruSeq-compatible, on both ends of A's HiFi reads (jobs 34649183 on Monsoon, log /scratch/sk4386/hetflip/readends_34649183.log, 2026-12-09)
Reads of the 4 A regions mapped to their region reference (minimap2 2.30 -x map-hifi): 92-97 % of reads have > 50 bp soft-clipped at the
start and at the end (median 68 bp, 90th percentile 72, 99th 105); trizona regions 0.5-3 %. The clipped sequence is the Twist universal adapter (identified as PacBio Ampli-Fi in 7k), whose sequence is the Illumina TruSeq
dual-index adapter: read starts carry P5 AATGATACGGCGACCACCGAGATCTACAC + index + ACACTCTTTCCCTACACGACGCTCTTCCGATCT, or P7
CAAGCAGAAGACGGCATACGAGAT + index + GTGACTGGAGTTCAGACGTGTGCTCTTCCGATCT; read ends carry the reverse complements (AGATCGGAAGAGC...).
These are the Twist universal adapters of PacBio Ampli-Fi (7k): PacBio's barcode set Amplifi_TwistUDIadapters_noP7P5 lists, for the index pairs
found in A and in B, index + ACACTCTTTCCCTACACGACGCTCTTCCGATCT (forward) and index + GTGACTGGAGTTCAGACGTGTGCTCTTCCGATCT (reverse), i.e. the
TruSeq read-1/read-2 sequences; "TruSeq" above names the sequence, Twist the product.
hifiasm's correction-round alignment is end to end over the overlap (7i), so about 70 bp of unrelated sequence at each read end makes most
alignments fail, from one read or both; minimap2 and Flye clip it and are not affected.
hifiasm -z N trims N bases from both read ends (stock option `-z`/adapterLen, CommandLines.cpp 893; reads are stored from base N with length l-2N, htab.cpp 762-780). Same region read sets, round-1 aligned candidates per read and primary contigs:
| region (bp) | stock | -z 20 | -z 50 | -z 100 |
|---|---|---|---|---|
| A control (91,317) | 2.6 aligned; p_ctg 72,193 (1) | 12.5; 80,945 (1) | 23.4; 92,292 (1) | 26.5; 92,185 (1) |
| A lost 1 (72,529) | 2.0; 64,565 (3) | 9.4; 78,265 (2) | 21.8; 61,930 (1) | 26.6; 104,852 (2) |
| A lost 2, repeat (88,856) | 3.2; 28,542 (1) | 24.1; 93,600 (3) | 114.8; 88,116 (1) | 155.0; 115,960 (3) |
| A lost 3 (174,306) | 3.0; 124,289 (4) | 15.3; 175,380 (1) | 30.7; 175,337 (1) | 36.5; 243,349 (2) |
| trizona 1-3 | 20-30 aligned; 81-88 kb | unchanged | unchanged | unchanged |
Everything in 7d-7i (few overlaps, one-sided pairs, the slow correction, the deletions) follows from this. Whole-genome test: stock hifiasm
0.25.0 -z 100 on all A reads, then BUSCO (running). Adapter share in the full read files of A, B and the other data sets of the same project: running.

## 7k. Origin: PacBio Ampli-Fi libraries left without the Twist-adapter clean-up (2026-12-09)
The data owner reports that poorly performing samples went through PacBio Ampli-Fi. PacBio's "Procedure & checklist - Amplifying genomic DNA
for SMRTbell library preparation and HiFi sequencing" (https://www.pacb.com/wp-content/uploads/Procedure-checklist-Amplifying-genomic-DNA-for-SMRTbell-library-preparation-and-HiFi-sequencing.pdf):
1-50 ng input, shear to 7-11 kb, ligate the Twist Universal Adapter System (dual-index UDIs), PCR, then SMRTbell prep. Its analysis section
demultiplexes the Twist UDIs (lima, barcode set Amplifi_TwistUDIadapters_noP7P5) and says lima "can also be used to remove Twist universal
adapters", then removes PCR duplicates (pbmarkdup). The delivered HiFi files carry only the SMRTbell-index demultiplexing.
Index check (Monsoon job 34649223, first 200,000 reads per file): one 10-bp dual-index pair per animal, identical in both runs of A and of B
(about 84 % of reads; the rest 1-base variants); B carries the adapters too; median read length 5.6-6.9 kb; adapter core inside a read
(possible chimeras) 0.3-0.4 %. So hifiasm is not weak against Ampli-Fi as such: it needs the adapters removed, as the vendor's procedure does.

## 7l. Whole genome, one-sided pairs kept (Monsoon jobs 34649161/34649163 hifiasm, 34649162/34649164 BUSCO v6.1.0, 2026-12-09)
hifiasm 0.25.0 on all A reads with the KEEP1SIDE test patch (8,340,322 one-sided same-haplotype overlaps kept instead of deleted):
| run | p_ctg | BUSCO C (S, D) | stock BUSCO C |
|---|---|---|---|
| default | 35,254 segments, 1.531 Gb | 56.7 % (55.8, 0.9) | 44.4 % |
| -n 1 | 43,238 segments, 1.960 Gb | 72.1 % (69.8, 2.3) | 60.4 % |
Keeping the one-sided pairs helps but leaves the assembly far below Flye (92.6 %): the deletion is a consequence, the adapters (7j, 7k) the cause.

## 7m. Whole genome with read ends trimmed: hifiasm -z 100 on A (Monsoon jobs 34649187 hifiasm 0.25.0, 34649188 BUSCO v6.1.0, 2026-12-09)
Stock hifiasm 0.25.0, all A reads, -z 100 (same other options as every earlier A run). Primary contigs: 6,161, 2.215 Gb, N50 0.816 Mb.
BUSCO sauropsida_odb12: C 96.0 % (S 85.6, D 10.4), F 1.0 %, M 3.0 % (stock 44.4 %; purged Flye 92.6 %, N50 0.424 Mb).
Trimming the read ends alone turns the worst assembly into the best one: the adapters are the cause. D 10.4 % = second-haplotype copies
in the primary set, not yet purged.
Project-wide census (first 200,000 reads of each of 103 distinct HiFi files of the same project, 71 samples, job 34649215): 55 files
(30 samples) carry the adapters at both ends of 82-95 % of reads, 48 files none; three samples have files of both kinds.
Vendor-style clean-up (lima with the sample's Twist UDI pair, pbmarkdup) on A and B: lima kept 99.92-99.94 % of reads, PCR duplicates
2.2 % (A) and 6.6 % (B); hifiasm on the cleaned reads running.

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
