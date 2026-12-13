# Agent brief: best practices for testing sear, and testable proposals (2026-12-13)

## Goal
The owner has used `sear` (his ssearch36-based SINE search, vendored in SINEderella) for a long time and wants it
"extensively tested and understood". Find out how such a tool *should* be tested — what the field and software practice
say about validating a homology-search pipeline and changes to it — and turn that into a short list of concrete tests
that can be run on sear, each with its input, its expected answer, and what a failure would mean.
You do NOT run long jobs, change any repository or push anything. You write one report.

## Rules (from the owner; follow them)
- Think before work: first read the material below, then decide what to look for. Do not produce volume.
- Every claim about the literature comes from a source you opened; give the DOI (checked at doi.org or Crossref) or URL
  and a short quote with its location. Label abstract-only sources. Never cite from a search summary or memory.
- Every claim about sear comes from the code (give file:line) or from a log/test file (give the path).
- Text processing: awk, not sed/grep (except `grep -F` on a huge file). No Python unless you say why.
- No inline ssh commands with quotes, pipes, `$` or redirections. If you need therioserver (read-only look at a file or a
  tiny check under 1 minute): write a script file locally, run it through a .ps1 copied from
  `C:\Users\T\AppData\Local\Temp\claude\s\929310803316\scratchpad\sf_launch.ps1` with the script name replaced
  (`awk '{gsub(/sf_launch_full\.sh/,"X.sh")}1'`). Work only under `/home/toki/tmp/sear_agent2/`. Do not touch
  `/home/toki/tmp/sear_winsz/` (tests running there) or any run folder.
- Save often: write your report file section by section as you go, and keep a line `STATE: <what is done, what is next>`
  at the top, updated after each section. This laptop can reset; unsaved work is lost.
- Public repository (knowlege): do not name unpublished taxa or give their exact numbers. The hedgehog (*Erinaceus
  europaeus*, RefSeq mEriEur2.1) is public and may be named.

## What to read first (prior work: do not redo it)
- sear code: `C:\work\Surface\toki\SINEderella\sear` (branch `sear-window-size`), `tools/shuffle_cut.py`,
  `step1_search_extract.sh`, `benchmark_sear.sh`; skill digests `knowledge:sear2k`, `knowledge:ssearch36-fasta36`,
  `knowledge:sinederella` (load with the Skill tool).
- Tests already done and their results: `C:\work\Surface\toki\SINEderella\docs\WINDOW_SIZE.md`;
  `C:\work\knowlege\methods\exact-repeat-masking\sine_prefilter\README.md` (sections from 2026-12-13);
  `agent_report_sear_no_preprocessing.md` in the same folder.
- Planted-copy simulator that exists: `C:\work\knowlege\projects\sine-search-bench\simulate.py` (read it; say what it
  plants and what it does not).
- Known facts not to rediscover: sear's 20 parts are dealt round-robin; the per-query bit cut is a Gumbel fit to the
  best scores of shuffled windows of part 1 (first ~80 Mb at 3-kb windows); the cut varies by ~4 bits between parts at
  3 kb (sampling noise); full SINEderella reruns are not byte-identical (ssearch36 shuffle seed from the clock), so
  identity tests rerun one step on fixed inputs; `-g -3` is gap extension, not a strand flag.

## Questions to answer
1. What do good practices say about testing a homology search tool and changes to it? Cover at least: regression /
   golden-output tests; planted (simulated) truth with known divergence and fragmentation; real benchmarks used for
   repeat finders (for example RepeatMasker / RepeatModeler / HMMER / nhmmer / BLAST benchmark papers, Dfam benchmark
   practice); calibration checks of score cut-offs and E-values (shuffled or reversed decoys, false-positive counts on
   a null genome); determinism and seeds; edge cases (N runs, short contigs, sequence ends, window borders, names).
2. For each practice: does sear already have such a test (cite the file), partly, or not at all?
3. Propose at most 10 concrete tests for sear, ranked by what they would tell the owner. Each test: input (which
   genome / contig / planted set), exact command or script outline, expected answer, pass/fail threshold, run time
   estimate, and what a failure would mean. Prefer small inputs (one contig or one chromosome) and controls with a
   known answer. Mark which tests need data not on therioserver.
4. List what you could not find or open.

## Output
`C:\work\knowlege\methods\exact-repeat-masking\sine_prefilter\agent_report_sear_testing_practices.md`, plain words,
short. STATE line at the top. When finished set `STATE: done`. Your final message: the ranked test list in 10-15 lines
and the report path.
