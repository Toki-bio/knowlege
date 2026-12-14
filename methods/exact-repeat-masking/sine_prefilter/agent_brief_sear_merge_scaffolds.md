# Agent brief: is it worth merging short scaffolds before sear? (2026-12-14)

The owner asked: "set up agent estimating utility of merging some (or all) scaffolds before running sear. it can speed up
the process when many short scaffolds are present in genome assembly."

Your report goes to `C:\work\knowlege\methods\exact-repeat-masking\sine_prefilter\agent_report_sear_merge_scaffolds.md`.
Create it at once with a `STATE:` line at the top, and append each finding as soon as you have it (this laptop can
restart without warning and long messages get cut). Keep the STATE line current (what is done, what runs, PIDs).

## The question

sear (Toki-bio/SINEderella, file `sear`; local clone `C:\work\Surface\toki\SINEderella`, branch `sear-window-size`, the
current version) cuts the genome into 3,000-base windows that start every 2,000 bases (`seqkit sliding -g -s 2000 -W
3000`), deals them into 20 part files, and searches every part with ssearch36. A scaffold shorter than a window becomes
one short window of its own. In an assembly with many short scaffolds this gives many short library sequences.

The idea: join short scaffolds end to end, separated by a run of N, into longer pseudo-sequences before sear, and map
the hits back to the original scaffolds afterwards. Estimate whether this pays, and what it would change:

1. **Speed.** How much time would it save, on real fragmented assemblies? Separate the parts of the cost: per-sequence
   overhead in ssearch36, Smith-Waterman cells (query length x bases searched), the window overlap (a long scaffold is
   searched about 1.5 times because windows overlap by 1,000 bases; a short scaffold is searched once), the per-query
   cut-off step, the later sear stages (minus-bank rounds, merging, extraction). Merging may save little if the time is
   in cells, not in the number of sequences. Measure, do not assume.
2. **Results.** Speed work in sear must give identical output (owner's rule). List everything merging could change, and
   test each:
   - the per-query score cut-off: it is fitted on shuffled windows of part 1 and uses the number of windows per part
     (`cut = mu + beta ln(N_part / 2)`, see docs/WINDOW_SIZE.md); merging changes the windows and their number;
   - ssearch36 statistics (`-z 3`) and E-values, which depend on the library;
   - the second E-value gate: further hits in one window are reported only when the best hit there passes it (sear now
     runs `-E "1e-6 1e-6"`; see the course text `C:\work\zooinformatics_course\src\lesson08\sections\06-alignment.html`,
     "Two hidden E-value gates"); merged windows hold more copies each;
   - alignments that cross a junction (ssearch36 scores N against anything as -1; how long must the N spacer be so that
     no alignment bridges two scaffolds?), copies cut at a junction, the 80 %-of-query length rule;
   - coordinates and names on output (sear maps windows back by their `_sliding:` names; merged sequences need a second
     map back to scaffolds, including strand).
3. **Which scaffolds to merge.** All, or only those below some length? Give the answer as a rule a user can apply, with
   the numbers that support it.

## What is already known (read first; do not re-derive)

- `C:\work\knowlege\methods\exact-repeat-masking\sine_prefilter\agent_report_sear_no_preprocessing.md`: how sear's
  pre-processing works, line by line (windows, parts, cut, MAX_BEST pieces of 25,000 windows, minus-bank rounds,
  `to_genomic`). Line numbers there are for `main`; check them on `sear-window-size`.
- `C:\work\knowlege\methods\exact-repeat-masking\sine_prefilter\README.md`: 2026-12-13 timing tests (93 % of ssearch36
  time is the re-alignment of each hit over its whole window; 1-kb windows 1.6x faster than 3-kb).
- `C:\work\Surface\toki\SINEderella\docs\WINDOW_SIZE.md`: the current state of sear (thread test, own identity, cut,
  `-E`), with timings on the hedgehog chromosome.
- `C:\work\knowlege\.claude\skills\ssearch36-fasta36\` (SKILL.md, references/): library chunking, the two gates, MAX_BEST.
- Skill `awk-practices` (`C:\Users\T\.claude\skills\awk-practices\SKILL.md`): therioserver `awk` is mawk; gawk is in the
  sinederella env.

## Data

- Fragmented assembly, public: *Galemys pyrenaicus* GCA_019455555.1 (ABySS, many scaffolds), on therioserver at
  `/home/toki/tmp/galemys_array/g/GPY.fa`. Read only; never write in that folder.
- Control without short scaffolds: hedgehog chromosome NC_080169.1 in
  `/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858/genome.clean.fa` (sequence name `NC@U@080169.1`), queries in
  `consensuses.clean.fa` beside it. The whole hedgehog assembly in that file also has unplaced scaffolds: check.
- Queries for *Galemys*: look for an existing SINEderella run or consensus file for *Galemys* / talpids under
  `/home/toki/sine_runs/` and in `C:\work\Raks_COI\DATA_LOCATIONS.md`. If you cannot find one, say so and use the hedgehog
  queries (speed still measurable, fewer hits) rather than inventing a consensus.
- First describe the scaffold length distribution of each assembly (count and bases below 1, 3, 10, 100 kb) and what share
  of windows and of searched bases comes from short scaffolds. That alone bounds the possible gain: do it before any run.

## Method requirements

- Think first. Write in the report, before any run: what result would show merging is worth it, what would show it is
  not, and the control (the hedgehog chromosome, where merging should change nothing because there is nothing to merge).
- Toy test first: a small FASTA with a few planted copies across junctions and inside short scaffolds, where you know the
  right answer, before any genome-sized run.
- Compare unmerged and merged runs of the same sear on the same query set, after mapping merged coordinates back to the
  scaffolds: per query, loci in both, only in one; time (wall, user) of each stage. Run each timing twice; note the
  server load (`uptime`) at each run.
- If merging changes results, find out which of the mechanisms above caused it, on a few loci, and report it as a result
  change, not as a speed gain. Do not change sear itself; a prototype merge/unmerge script is fine, in your work folder.

## Rules

- Cite the file and line, or the source, for every technical claim. Mark guesses as guesses. No numbers in the report
  that do not come from a file you produced or read.
- Text processing with awk, not sed or grep. Under `set -o pipefail` never end a pipe with `head` or an awk `exit`.
  Use `< /dev/null` on ssearch36 and sear inside loops.
- therioserver only, only inside `/home/toki/tmp/sear_merge/` (create it). Never touch other folders, other sessions'
  jobs, or `/home/toki/tmp/handoff_check` and `/home/toki/tmp/etest`.
  How to connect: write the script with the Write tool to
  `C:\Users\T\AppData\Local\Temp\claude\s\929310803316\scratchpad\merge_<n>.sh`, then a `.ps1` beside it containing
  `$env:SSH_ASKPASS='C:\Users\T\.ssh\therioserver_askpass.cmd'; $env:SSH_ASKPASS_REQUIRE='force'; $env:DISPLAY='x'` and
  `cmd /c "ssh.exe -o BatchMode=no therioserver bash -s < C:\...\merge_<n>.sh"`; run it from PowerShell as
  `& 'C:\...\merge_<n>.ps1'`. Never send inline remote commands with quotes or pipes. Files go up inside the script by
  heredoc (unique delimiter). Strip CR from scripts first: `awk '{sub(/\r$/,"")}1' f > f.tmp && mv f.tmp f`.
- Tools: `export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH` (ssearch36 36.3.8g, seqkit, bedtools, samtools,
  gawk). sear needs `tools/shuffle_cut.py` from the same repository: copy `sear` and `tools/` from the local clone
  (branch `sear-window-size`) into your work folder and run it with `SINEDERELLA_TOOLS=<work>/tools`. Read sear's usage
  header for its arguments.
- Anything over a minute: `setsid nohup bash X.sh > X.log 2>&1 < /dev/null &`, record the PID in the report's STATE line,
  check the log within 5 minutes. Use `THREADS=16` (the server is shared). Stop only your own processes, by PID.
- Do not commit or push anything; the main session reviews and commits. Delete nothing outside your work folder; list
  what is in it at the end, with sizes.
- Finish with: the answer in three plain sentences (does merging pay, for which assemblies, at what cost to results), a
  table of the measurements, the rule for which scaffolds to merge (or why none), and what you did not test.
