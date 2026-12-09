# The same question for a local model (GLM via glm.js, read-only, full hifiasm 0.25.0 source)

Five narrow tasks, one each (a model with a limited window answers one narrow question well and loops on open ones). Task files:
C:\work\glm-harness\tasks\hf-1-clean-graph.md ... hf-5-dead-ends.md; outputs C:\work\glm-harness\out\hf-*.json.
1. hf-1-clean-graph: every filter step of clean_graph up to the tip cut, its condition, and which can leave a covered read without links.
2. hf-2-weak-inexact: what strong/weak and exact/inexact overlaps are, and what happens to each downstream.
3. hf-3-debug-switches: what each debug / dump switch writes, and a recipe to follow one read to the raw unitig graph.
4. hf-4-round2: how the first correction round differs from later ones, and which difference could explain round 2 >= round 1.
5. hf-5-dead-ends: conditions that remove the last edge between two reads that both stay in the graph.
Every claim must cite file:line; findings are checked against the code before use.

## Round 2 (2026-12-09), after FACTS 7f (one-sided overlap pairs); same question as UPDATE_1_FOR_QWEN.md
6. hf-6-one-sided-pairs: between the last correction round and ma_sg_gen, is a one-sided pair repaired, deleted, or left; where asg_arc_del_asymm first acts.
7. hf-7-direction: every place in the correction-round overlap search where pair (X,Y) can be found but (Y,X) not, with defaults.
