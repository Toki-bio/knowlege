# Why does hifiasm lose half the genes on two reptile HiFi data sets? A dossier for tracing the failure

hifiasm 0.25.0 keeps only about 44 % of BUSCO genes (60-63 % with -n 1) on two unpublished reptile HiFi data sets (A, B), while Flye
on the same reads keeps 93 % / 87 % and the reads map back almost completely. Depth, read length, read accuracy, heterozygosity and
coverage evenness were each ruled out with controls on *Sicista trizona*. The cause is not found. This folder holds everything measured,
the hifiasm code that matters, and the task for independent reviewers.

| file | contents |
|---|---|
| [FACTS.md](FACTS.md) | every measurement with its method: data, assemblies, where sequence is lost, hifiasm stage statistics, correction at het sites, interventions that failed, what is ruled out, what is not measured |
| [PROMPT_QWEN.md](PROMPT_QWEN.md) | the task for a reviewer with web access (Qwen) |
| [UPDATE_1_FOR_QWEN.md](UPDATE_1_FOR_QWEN.md) | what was tested after the first reviews (Qwen, Gemini, GLM, Kimi), and the next question |
| [UPDATE_2_FOR_REVIEWERS.md](UPDATE_2_FOR_REVIEWERS.md) | where one-sided pairs come from (final pass), and the next question about the correction rounds |
| [UPDATE_3_FOR_REVIEWERS.md](UPDATE_3_FOR_REVIEWERS.md) | the cause: Twist (Ampli-Fi) adapters, Illumina TruSeq-compatible, at both read ends (FACTS 7j, 7k); questions on library origin and trimming |
| [GLM_TASKS.md](GLM_TASKS.md) | the same question split into narrow read-only tasks for a local model with the full hifiasm source |
| `code_1_correction_rounds_and_vote.cpp` | hifiasm 0.25.0: correction round loop, per-base vote, which overlaps vote |
| `code_2_het_sites.cpp` | the heterozygous-site rule that splits an overlap off as "other haplotype" |
| `code_3_graph_cleanup.cpp` | clean_graph: the filters from corrected reads to the raw unitig graph, the tip cut |
| `code_4_options_and_debug.cpp` | options, defaults and debug / dump switches (--write-ec, --write-paf, --dbg-gfa, --dbg-ovec, --dbg-het-cnt, --bin-only) |

Code excerpts are unchanged copies of https://github.com/chhylp123/hifiasm/tree/0.25.0 (MIT licence) with real line numbers.
Raw base URL: https://raw.githubusercontent.com/Toki-bio/knowlege/main/projects/hifiasm-failure-trace/

What can be run to test a proposal: hifiasm 0.25.0 (stock and patched builds), minimap2, samtools, Clair3, WhatsHap, meryl, on two Linux
servers; the full read sets of A, B and trizona; small read sets of single regions of A (4 regions, 2 lost and 1 control are ready);
a planted-edit workflow for known-answer controls. Whole-genome hifiasm runs take 1-2 h on A; a single-region run takes seconds.
