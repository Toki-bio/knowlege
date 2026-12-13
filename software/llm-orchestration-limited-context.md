---
title: Orchestrating a limited-context model (GLM via glm.js / aider) on code bigger than its window
date: 2026-10-17
tags: [llm, orchestration, glm, aider, code-audit, context-window]
---

# Orchestrating a limited-context model on code bigger than its window

Setting: a strong orchestrator (Claude) with a scarce budget, and a cheap worker
(glm-5.3 on `api-llm.gpu.uz`, 262k nominal context, one request at a time per key)
driven through `glm.js` (read-only, windowed `read_file`, `grep`) or `aider` (edits).
The concrete trigger: ViewAlign's `script.js` is ~416k tokens, so aider cannot load it at
all, and a whole-file prompt would be useless even if it fit.

## What the evidence says

1. **The usable window is far smaller than the advertised one.** RULER defines effective
   length as the longest input where a model still scores 85 %; for most models it is about
   half the claimed length or less, and most models start degrading between 16k and 64k
   tokens. NoLiMa (no lexical overlap between question and answer) is harsher: at 32k, 11
   models fall below half their short-context score. Material in the middle of a long prompt
   is used worst. Consequence: budget **30-60k tokens per call** whatever the window says,
   and put the instruction and the code that matters at the start or end.
2. **Split by program unit, not by byte count, and navigate on demand.** RepoAudit (ICML
   2025) audits whole repositories one function at a time, follows data flow to the next
   function only when needed, carries findings between functions in a small memory, and runs
   a separate validator over every candidate bug: 78 % precision at about $2.5 per project.
   SWE-agent found that a windowed file viewer (about 100 lines, with line numbers, search
   that returns at most 50 hits) beats showing the whole file, and that whole-file views make
   the model lose focus.
3. **Map-reduce needs a protocol, or the joins are lost.** LLM×MapReduce splits long input
   into chunks, but has each chunk return a fixed structure (extracted information,
   rationale, answer, calibrated confidence) so the reduce step can join facts that span
   chunks and settle conflicts. Without it, cross-chunk dependencies and conflicts are where
   the errors come from.
4. **The worker's self-report is not evidence; verify every finding independently.** For
   bug reports from an LLM: majority voting over several samples, a cross-model verifier,
   and above all a mechanical oracle (a test, a reproducer, a grep for the quoted line)
   remove most false positives (Tencent industrial study: 94-98 % of false positives removed
   with hybrid LLM + static checks). Same-model resampling misses errors the model makes
   consistently, so the last check should not be the same model again. Long, demanding
   verifier prompts increase wrong rejections; keep them narrow.
5. **Orchestrator-worker:** the orchestrator decomposes, keeps the task list, briefs each
   worker narrowly, and merges; workers do one sub-task, return a compact result and forget.
   Decomposition errors propagate to every worker, so the decomposition is the orchestrator's
   job, not the cheap model's.

## Best practice for glm.js + aider (what to actually do)

**Reading tasks (audits, reviews, "does X hold"):**

- Slice by unit: a function, a nested function, or the diff hunks of one feature. Give the
  worker **line ranges and anchors**, not the file: "read lines 5910-5997 (draw) and
  5998-6026 (redrawCells); grep for `contentSig` to find its definition". `glm.js` already
  has `read_file` with `offset`/`limit` and `grep`, which is the SWE-agent viewer.
- Put the **contract** in the task: what the code must guarantee ("a copied frame equals a
  full redraw pixel for pixel", "a click on a name never selects a cell"). Workers find bugs
  against a stated invariant far better than "find bugs".
- Ask for a **fixed output schema** per finding: title, file:line, the exact quoted line,
  a concrete failure scenario (inputs, then wrong result), severity, confidence 1-5. This is
  the map-side protocol that makes merging possible.
- Keep each task to **1-3 claims or one area**, under ~40k tokens of reading. Reference
  facts the worker needs from other areas inline (two or three lines), instead of letting it
  wander.
- **Reduce in the orchestrator, mechanically first:** drop findings whose quoted line does
  not exist (grep it); dedupe by location; then verify the rest.
- **Verify with an oracle before believing:** a reproducer in the browser harness or a
  failing regression check. A finding without a reproducible failure scenario is a
  question, not a bug. Earlier runs in this harness quoted code that does not exist and
  gave wrong reasons for right quotes, so check both.
- The endpoint allows one request at a time per key: run tasks **sequentially with retry
  and back-off** (`run_*_tasks.sh` pattern), unattended in the background.

**Editing tasks with aider when the target file is too big:**

- **Extract, edit, splice.** Copy the target function(s) into a small scratch module file
  (with a header comment listing the globals they use), give aider only that file
  (`--file scratch.js`, `--read` for one or two small reference files), then splice the
  result back by exact start/end anchors and run the syntax check plus the regression gate.
  Never `--file script.js`.
- Always `--edit-format diff --map-tokens 0 --no-check-update`, run in its own git
  worktree, with `PYTHONUTF8=1` on Windows.
- Gate every run with a deterministic check (`aider-loop.sh` + `BROWSER_CHECK_CMD`); the
  wrapper, not the model, decides "done".
- Long-term fix for the root cause: split `script.js` into modules of a few thousand lines
  (aider's own advice for large projects); every tool, cheap or expensive, works better on
  small files.

**What to keep for the strong model:** decomposition, the contracts, the final verification
of findings, and any change to code with pixel-exact or concurrency invariants (here: the
Canvas frame copy, hit-testing arithmetic). Text edits, doc updates, single-function
changes behind a regression check, and first-pass audits go to GLM.

## Field result: whole-repo audit of ViewAlign v255 (2026-10-17)

The recipe above, applied to every product file instead of one feature range: 113 chunks of ~450
lines cut at top-level boundaries, plus 5 cross-cutting tasks (HTML sinks, per-load state reset,
workers, undo, server), each worker given a symbol index (`audit/index.txt`, every top-level
function -> file:line) and an 8-class checklist. 257 findings, 19 dropped because the quoted line
did not exist (7 %), 238 kept.

Checked by the strong model on 32 high-severity findings: 25 real, 5 refuted, 2 unproven. The real
ones were mostly in code no earlier audit had read (XSS from file text in BLAST dialogs, rows with
repeated names losing data in four realign/export paths, a stack overflow from `Math.max(...rows)`
above ~125k rows, an infinite loop in a FASTA parser). Every accepted finding got a regression check
that fails on the audited version before it was fixed.

Then every finding goes to two independent re-checks by the cheap model: one told to refute the
claim, one given only the code location and the user steps (no claim, no reasoning) and asked to
trace what happens. A finding counts as confirmed only if both confirm. This follows the
false-positive literature: an independent second pass with a different framing removes most
confident-but-wrong claims.

False positives seen: XSS through text that is emitted one character per element (cannot form a
tag); parsing "bugs" excluded by the file format; data loss "by name" where the caller already
renames rows to unique ids; crashes needing a UI state the app never reaches.

Operational lessons: runs of hours must survive the orchestrator's session (start them outside its
process tree, make the runner resumable); findings carry line numbers of the frozen snapshot, so
look code up by function name after the main tree moves on; run the full test suites after audit
fixes, because a correct fix can break a neighbour no task looked at.

The scripts of this run: [glm-audit-pipeline/](glm-audit-pipeline/README.md).

## Two independent sessions checking each other (literature digest, 2026-12-13)

Question: how should two Claude sessions (different accounts, one shared private Git repository) exchange work so that
each checks the other? Sources opened 2026-12-13; quotes verbatim.

- **Anthropic, multi-agent research system** (engineering post, read in full via fetch). Agents store work outside the
  conversation: "Subagents call tools to store their work in external systems, then pass lightweight references back to
  the coordinator." On judging: "evaluate whether it achieved the correct final state" rather than the process. Limit:
  "LLM agents are not yet great at coordinating and delegating to other agents in real time".
  <details><summary>More</summary>Orchestrator-worker design; each subagent brief needs an objective, output format, tools and task
  boundaries (vague briefs led to duplicated searches); multi-agent runs used about 15x the tokens of chat. Weakness: a
  vendor's description of its own product, no controlled comparison published.</details>
- **Claude Code best practices** (code.claude.com/docs/en/best-practices, read in full). "A second session is also the
  easiest independent reviewer you can get." "A fresh reviewer does help, because it hasn't seen your reasoning". Warning:
  "A reviewer that's asked to find problems will always find *something*."
  <details><summary>More</summary>Reviewer gets a definition of done (a SPEC file) to compare against; read-only reviewer
  enforced by tool limits rather than prompt. Weakness: practice advice, no measurements given.</details>
- **Cemri et al. 2025, "Why Do Multi-Agent LLM Systems Fail?"** (NeurIPS 2025; abstract only),
  DOI [10.48550/arXiv.2503.13657](https://doi.org/10.48550/arXiv.2503.13657). 1,600+ annotated traces from 7 frameworks,
  14 failure modes in 3 groups: system design, inter-agent misalignment, task verification.
  <details><summary>More</summary>Per-mode definitions not read (abstract only): source request, full text section 3.</details>
- **Choi, Zhu, Li 2025, "Debate or Vote"** (NeurIPS 2025 spotlight; abstract only),
  DOI [10.48550/arXiv.2508.17536](https://doi.org/10.48550/arXiv.2508.17536): "Majority Voting alone accounts for most of
  the performance gains typically attributed to MAD" (multi-agent debate).
  <details><summary>More</summary>Several 2026 preprints found by search (not opened) report agents abandoning correct answers to join
  a majority; listed as unchecked. Weakness: benchmark question answering, not multi-hour research tasks; whether it
  transfers to two sessions doing separate runs is not tested.</details>

What this means for the two-session setup: keep the sessions' answers independent and compare final results (vote,
not debate); exchange files and references, not reasoning; a check tests a stated claim against a rerun, not an open
search for problems. Applied in https://github.com/Toki-bio/sear-speed-handoff `PROTOCOL.md` (private).

## Sources

- [RULER effective length, survey table (arXiv 2503.17407)](https://arxiv.org/pdf/2503.17407)
- [Context Windows Are Not Context Capacity (NeurIPS 2026)](https://neurips.cc/virtual/2026/173749)
- [Why 1M-token context is not reliable](https://memx.app/blog/why-1m-token-context-is-not-reliable/)
- [RepoAudit (arXiv 2501.18160, ICML 2025)](https://arxiv.org/html/2501.18160v3), code: https://github.com/PurCL/RepoAudit
- [SWE-agent ACI (arXiv 2405.15793)](https://hyper.ai/papers/2405.15793)
- [LLM×MapReduce (arXiv 2410.09342, ACL 2025)](https://arxiv.org/html/2410.09342v1)
- [Reducing false positives in static bug detection with LLMs (ICSE-SEIP 2026)](https://arxiv.org/html/2601.18844v1)
- [Utilizing precise code context for false-positive mitigation (arXiv 2411.03079)](https://arxiv.org/pdf/2411.03079)
- [Are LLMs reliable code reviewers? Overcorrection (arXiv 2603.00539)](https://arxiv.org/html/2603.00539v1)
- [Orchestrator-worker pattern (AgentPatterns.ai)](https://agentpatterns.ai/patterns/multi-agent/orchestrator-worker/)
- [Aider token limits](https://aider.chat/docs/troubleshooting/token-limits.html), [Aider repo map](https://aider.chat/docs/repomap.html), [HN: aider cannot split large files](https://news.ycombinator.com/item?id=38842643)
- This harness's own incident record: `C:\work\glm-harness\ORCHESTRATION-MANUAL.md`, `GLM_PLAYBOOK.md`, `AIDER-PLAYBOOK.md`
