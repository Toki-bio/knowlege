# Task: trace why hifiasm loses half the genes on two reptile HiFi data sets

Read these files (each under 30 KB):
- https://raw.githubusercontent.com/Toki-bio/knowlege/main/projects/hifiasm-failure-trace/README.md
- https://raw.githubusercontent.com/Toki-bio/knowlege/main/projects/hifiasm-failure-trace/FACTS.md
- https://raw.githubusercontent.com/Toki-bio/knowlege/main/projects/hifiasm-failure-trace/code_1_correction_rounds_and_vote.cpp
- https://raw.githubusercontent.com/Toki-bio/knowlege/main/projects/hifiasm-failure-trace/code_2_het_sites.cpp
- https://raw.githubusercontent.com/Toki-bio/knowlege/main/projects/hifiasm-failure-trace/code_3_graph_cleanup.cpp
- https://raw.githubusercontent.com/Toki-bio/knowlege/main/projects/hifiasm-failure-trace/code_4_options_and_debug.cpp
You may also read hifiasm's documentation and GitHub issues (https://github.com/chhylp123/hifiasm) and papers. Cite every source you use.

We do not want more parameter tweaks. We want to know WHERE in hifiasm the reads of the lost regions fall out and WHY, so that the cause
can be named. Facts to respect: the reads of lost regions exist at normal depth and agree with the Flye sequence; contig ends are dead
ends in the raw unitig graph although reads cover them; A has far fewer overlaps and many more inexact and weak ones than an A-like
trizona control; correction in A and B changes as many bases in round 2 as in round 1; loosening the het-site rule made things worse.

Answer in these sections:
1. **Check the facts against the code.** For each fact in FACTS.md sections 3-5, which code (file:line from the excerpts) could produce
   it? Say when the excerpts are not enough and which function you would need.
2. **Hypotheses.** At most 5 concrete mechanisms (e.g. "overlaps between reads of a het-dense region are classed weak and then removed by
   step X at line Y"). For each: what it predicts that the others do not, and which fact already supports or contradicts it.
3. **Diagnostics.** For each hypothesis one experiment we can run (tools listed in README.md): the exact command (hifiasm options incl.
   debug switches such as --write-paf, --write-ec, --dbg-gfa, --dbg-ovec, --dbg-het-cnt, -r, --bin-only), the input (preferably the read set
   of one lost region and of the control region), what to measure from the output, and the result expected if the hypothesis is TRUE and
   if it is FALSE. Prefer experiments that separate hypotheses from each other.
4. **What we may have missed.** Any fact in FACTS.md you think is mismeasured or misread, and why.
5. **Literature.** Reported cases of hifiasm losing sequence or genes at low per-haplotype coverage or with short HiFi reads, with links;
   say if none is found.
Mark clearly what you read in code, what you read in a source, and what you infer.
