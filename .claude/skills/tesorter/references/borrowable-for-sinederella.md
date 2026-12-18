# What SINEderella's assignment (step2/step3) could borrow from TEsorter
Checked 2026-12-18 against step2_asSINEment.sh and step3_postprocess.sh in C:\work\Surface\toki\SINEderella (state of that day).
SINEderella now: one ssearch36 -z 3 search (fixed statistics), best bit score wins, per-consensus shuffle cut (STEP2_EXPECT 1e-7, step2 54-93), unit/composite rule (29-40), 0.45 x N-th best threshold (423-430), ties within 0.02 in ties.tsv (kind tie / tie_family), LEAK = runner_ratio >= 0.90 and sim_ratio in step3 (317-331, 169, 208).
Fundamental difference: TEsorter votes over several independent domain hits per element; a SINE copy gives one nucleotide alignment, so there is nothing to vote over.

Ranked:
1. Consensus coverage per copy as a reported column (TEsorter hmmcov filter 958, Complete 510-520). SINEderella keeps spans (step2 359-364) but not a coverage fraction. Adds a column, changes no verdict.
2. Family-level label when the subfamily is tied ('mixture' idea, 506-516). SINEderella has ties.tsv kinds but still gives the leaf. Result-visible: separate decision plus rerun.
3. Length-normalised score (902). Would change winners; unit/composite rule already covers the known case. Test before any decision.
4. Not worth: pass-2 BLAST label transfer (275-318), strand '?', overlap resolution (855-885), posterior filter, chunking.
5. Do not copy the counts[0] > counts[1] tie test (506).
6. Observation only: TEsorter's strength is clade profile HMMs (position-specific weights); not proposed.
