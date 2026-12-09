# Update 2 for reviewers (Qwen, ChatGPT): where one-sided pairs come from (2026-12-09)

Read FACTS.md sections 7f, 7g and 7h first. Data sets A and B stay anonymous; trizona is the control that assembles well at A's read
length and depth. Source: hifiasm 0.25.0, https://github.com/chhylp123/hifiasm/tree/0.25.0

## What is now established (each from a test, not from reading alone)
1. In A, 18-43 % of final same-haplotype overlap pairs are listed by one read only; in trizona 0.2-2.7 % (7f).
2. normalize_ma_hit_t_single_side_advance (Overlaps.cpp 1185-1191) deletes every one-sided pair before the graph is built (7g; found by ChatGPT).
   Keeping them (test patch) reconnects most A reads in 7 small regions; whether it restores genes genome-wide is being measured.
3. The one-sided pairs are made in the final overlap pass (worker_hap_dc_ec_gen_new_idx, ecovlp.cpp 3981 -> h_ec_lchain_fast_new 5047), and
   NOT by the overlap finder: read Y finds X as a chained candidate almost always (7h). Y drops X because X is not in Y's lists from the
   previous (last correction) round, and a candidate without a previous record is kept only if exact_ec_check passes (5114-5123). Read X
   keeps Y because Y IS in X's previous same-haplotype list. In 10-32 % of A's one-sided pairs Y had X in its other-haplotype list instead.

## The question now
Why does the last correction round record the overlap X->Y (same haplotype) but no record at all of Y->X, so often in A and almost never in
trizona? In the correction rounds, per query read: h_ec_lchain (bandwidth 0.02, ecovlp.cpp 3274) -> gen_hc_r_alin_ea (3288; alignment of
the query against each candidate, error limit asm_opt.max_ov_diff_ec, windows WINDOW_HC; Correct.cpp 25617 gen_hc_r_alin keeps only
candidates whose extension error rr <= err and that pass gen_hc_fast_cigar and ff_lunalign) -> rphase_hc (3301, Correct.cpp 20191; sets
is_match 1/2) -> push_ne_ovlp (3320-3321; is_match 1 to R_INF.paf, 2 to reverse_paf). The correction rounds also use worker_hap_dc_ec and
worker_hap_dc_ec0 (ecovlp.cpp ~6231, ~6245) for the sub-rounds; check which worker writes the lists that the final pass reads.

Please answer from the source with file:line for every step:
1. Which worker functions write R_INF.paf / reverse_paf in the LAST correction round before ha_ec_ff, and in what order?
2. In those functions, name every step where the result for query Y against target X can differ from query X against target Y although
   the two reads overlap: alignment error measured relative to which length or window; window-based checks that depend on where the
   overlap sits in the query; any per-query cap; anything in rphase_hc that depends on the query's other overlaps (for example het sites
   counted over all of the query's partners). Mark whether each depends on the query read only.
3. Propose one experiment on the existing 7 read sets (150-713 reads; a run takes seconds; a per-query logging patch like the one in 7h
   already works) that would tell which of these steps makes Y lose X.
Mark each statement [CODE] (with file:line), [SOURCE] (with link) or [INFER]. Do not guess what a function does from its name.
