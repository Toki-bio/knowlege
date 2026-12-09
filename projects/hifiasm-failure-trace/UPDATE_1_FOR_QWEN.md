# Update 1 for Qwen: what was tested after the first round of proposals (2026-12-09)

You answered PROMPT_QWEN.md once. Since then three more reviewers answered the same prompt: Gemini, GLM (code reading only, tasks in
GLM_TASKS.md) and Kimi. This page says which proposals were checked or tested, what came out, and the one question we now need answered.
All numbers are in FACTS.md (sections named below); read it again before answering. Data sets A and B are two unpublished reptiles and stay
anonymous. trizona is the control: the same assembler works on it at A's read length and depth.

## 1. What changed in the facts

| FACTS section | new result |
|---|---|
| 4 | The line "tips removed (ug_ext_gfa) 21,106" was mislabelled (Kimi): `ug_ext_gfa` puts deleted dead-end tips BACK (gfa_ut.cpp 3256-3300). The tip removal at `-n` is elsewhere. |
| 4 | The exact/inexact counter (29 % vs 4.4 % inexact) has the authors' own comment `// this seems not right` (Assembly.cpp 1429). Treat that contrast as unconfirmed. |
| 7b | Filter order corrected: the commented-out block in `clean_graph` (Overlaps.cpp 39397-39415) is an old copy; the same calls run inside `gen_init_sg` (GLM). |
| 7d | The weak-overlap clean-up (`clean_weak_ma_hit_t`) removes only 3-10 % of overlaps and almost no read loses its last overlap there. Not the main loss. |
| 7e | Same-haplotype and other-haplotype overlaps counted at the clean-up in 4 A regions and 3 A-like trizona regions. Reads left with ONLY other-haplotype overlaps: 19 % in one A region, about 0 elsewhere. |
| 7f | Independent census (minimap2 all-vs-all) plus hifiasm `--write-paf` on the same reads. In A, 18-43 % of overlapping read pairs are listed by ONE read only; in trizona 0.2-2.7 %. The reads hifiasm leaves without any same-haplotype overlap do overlap other reads (minimap2 identity about 0.999). One A region (lost 2) is a high-copy repeat (about 50x read depth, 329 partners per read): a different mechanism. |

## 2. Proposals and their status

| proposal (who) | status | result |
|---|---|---|
| Het-site split leaves each haplotype without overlaps, the "consensus freeze" chain (Qwen H1, Gemini 1) | tested (7e, 7f) | At most a second factor: reads with only other-haplotype overlaps are 19 % in one region and about 0 % in three. |
| Weak/inexact overlaps pruned before the graph (Qwen H1 later links, Gemini 2) | tested (7d) | Clean-up removes 3-10 %; not the main loss. |
| Correction churn: partners change between rounds (Qwen H2) | not tested | - |
| Two pooled sequencing runs differ (Qwen H3, Gemini 3, Kimi H5) | partly | Read share by run is the same in lost and kept regions (55-59 % run 2). Assembling each run alone (Kimi D7) and run-specific k-mers: not done. |
| Short reads with strict exact matching (Qwen H4) | contradicted | The A-like trizona control assembles (FACTS 7). |
| Coverage estimate [27, inf] distorts thresholds (Gemini 4, Kimi "purge amplifier") | earlier tests | `--hom-cov 16` and `-l 0` do not rescue (FACTS 6). |
| Seeding starvation: k=51, w=51, 1 anchor per 500 bp, occurrence filter (Kimi H1) | code checked, not tested | Defaults confirmed (CommandLines.cpp 263-268). A patched `mz_sample_dist` run is not done. |
| Het rule over-calls same-haplotype overlaps as other-haplotype (Kimi H2) | indirectly | Few reads end with only other-haplotype overlaps (7e), so this cannot be the main loss. |
| Indel/homopolymer error profile; QV is blind to indels (Kimi H3, D4) | not tested | - |
| Paralog/repeat content (Gemini 3, Kimi H4) | one region | Lost 2 is a high-copy repeat (7f). Lost 1 and lost 3 are not (3-5 partners per read). |
| Independent overlap census vs hifiasm's lists (Kimi D1) | done (7f) | Led to the one-sided-pair finding below. |
| Section 5 shows correction idle where voters are missing, not failed correction (Kimi) | accepted | Fits 7d-7f. |
| `check_weak_ma_hit` keeps a weak overlap "if the reciprocal is also weak" (Kimi) | checked, wrong | It keeps one only when a strong overlap of the same read spans it AND the strong partner has an other-haplotype overlap with the weak read (Overlaps.cpp 5655-5686, called with `reverse_sources` at 11194). |

## 3. The question now

In A, almost half of the overlapping read pairs in a lost region (and 18-28 % in the others) are found from one read only. In trizona this is
nearly zero. If hifiasm drops such one-sided pairs, A loses up to 43 % of its read-graph edges and the read graph falls apart into the
pieces FACTS section 3 describes.

Please answer from the hifiasm 0.25.0 source (https://github.com/chhylp123/hifiasm/tree/0.25.0), with file:line for every step:
1. Between the last correction round (where `--write-paf` dumps `R_INF.paf`, Assembly.cpp `Output_PAF`, called at 2037-2179) and
   `ma_sg_gen` (Overlaps.cpp 2900), does any step ADD the missing reverse record of a one-sided pair, or DELETE one-sided pairs? Name it.
   Candidates to check: the end of the final `ha_ec` round in ecovlp.cpp, `ma_hit_sub`, `ma_hit_cut`, `ma_hit_flt`,
   `ma_hit_contained_advance`, and `asg_symm` -> `asg_arc_del_asymm` (Overlaps.cpp 1008-1033), which is reached for example from
   `asg_arc_del_triangular_advance` (4393).
2. Why can read X find read Y while Y does not find X? Name the code that makes overlap finding direction-dependent (per-query seed
   sampling, occurrence filter, chain cap `max_n_chain`, alignment cut-offs), and say which of these would depend on the data.
3. Propose one small experiment on the existing 7 read sets (150-713 reads each, a few seconds per hifiasm run) that tells "one-sided pairs
   are dropped and this breaks the graph" from "one-sided pairs are repaired and do not matter". A patch of a few lines is fine.

Mark each statement as [CODE] (read in the source, with file:line), [SOURCE] (external, with link) or [INFER]. Do not guess what a function
does from its name.
