# Agent brief: cut the alignment cost of ssearch36 inside sear (2026-12-14)

The owner asked: "An earlier measurement found that 93 % of ssearch36's time goes into re-aligning each hit over its
whole 3,000-base window. Explain, set up agent on this task: speedup or some smart overcome."

Your report goes to `C:\work\knowlege\methods\exact-repeat-masking\sine_prefilter\agent_report_sear_realign_cost.md`.
Create it at once with a `STATE:` line at the top; append each finding as soon as you have it (this laptop can restart
without warning, long messages get cut). Keep STATE current (done, running, PIDs).

## Background (read first; do not re-derive)

- sear (Toki-bio/SINEderella, file `sear`, branch `main` = merge 001c184; local clone `C:\work\Surface\toki\SINEderella`)
  cuts the genome into 3,000-base windows every 2,000 bases, 20 part files, and runs per query and part
  `ssearch36 -g -3 -T $THREADS -Q -n -z 3 -E "1e-6 1e-6" -w 95 -W 70 -m 8CB query part 3` (see `ssearch_bank` in sear).
  Then its own filters: per-query score cut-off, identity >= 65 % (computed by sear from the BTOP string), span >= 0.8 x
  query. `docs/WINDOW_SIZE.md` in that repository records every change and timing.
- The measurement (knowlege `methods/exact-repeat-masking/sine_prefilter/README.md`, section "Where ssearch36 spends its
  time on the hedgehog", lines ~140-157): hedgehog chromosome NC_080169.1, 63,675 windows, 8 consensuses per call, 16
  threads: with alignments (`-m 8C`, 810,948 alignment rows) 139.1 s; scores only (`-d 0 -b 100000`) 10.3 s.
  CAUTION: this is a difference between two runs, not a profile. "93 % is re-alignment" is an inference: the 129 s also
  hold the search for further (repeat) alignments in each window, E-value bookkeeping, and output. Your first job is to
  find out where the time really goes.
- FASTA36 source: local copy `C:\work\zooinformatics_course_internal\src\fasta36` (36.3.8j1, Aug 2026). The server binary
  is 36.3.8g (Dec 2017, conda env sinederella, package fasta3 36.3.8 build hec16e2b_7). Relevant code named so far:
  `comp_lib9.c` 1520-1552 (repeat_thresh, pre_load_best, buf_align_seq), `mshowbest.c` 376-381, `wm_align.c` 172-276
  (further alignments by recursion), `sw_walign` (digest: `C:\work\knowlege\.claude\skills\ssearch36-fasta36\`).
  `-E` parsing differs between 36.3.8g and j1 (one value): sear now writes both numbers, so this does not matter for sear.
- The second session's `fastsear` (private repo Toki-bio/sear-speed-handoff, `work/fastsear.sh`, `work/scan.c`, results
  in `RESULT.md`; local clone `C:\work\sear-speed-handoff`, READ ONLY, never edit or commit there) already does one form
  of "re-align only near the hit": its own SIMD scan of the whole chromosome, then ssearch36 only on short regions around
  each scan hit. 2.6x faster on 2 cores; 7 of 76,079 loci differ because ssearch36 aligns a copy differently in a shorter
  region. Do not rebuild that; compare against it where useful. The main session is running fastsear against current
  sear at 16 threads now (therioserver `/home/toki/tmp/fs_cmp/`, do not touch).
- Merging short scaffolds was tested and does not help (`agent_report_sear_merge_scaffolds.md`, same folder).

## The question

Where exactly does ssearch36's time go in sear's search, and what is the smartest way to cut it while keeping sear's
output identical (owner's rule for speed work: identical output; anything that changes loci is reported as a result
change for the owner to decide, never adopted silently)?

Options to examine (not a closed list; rank them by measured gain and by how sure the output stays identical):
1. Profile first: on one part file (part 1 of the hedgehog chromosome, sear's way: `seqkit sliding -g -s 2000 -W 3000 |
   seqkit seq -w 0`, every 20th window) and the 8 queries, split the time into score scan, first alignment of each
   window, search for further alignments, statistics, output. Use `perf` if available, or a build of FASTA36 from source
   with timing counters, or ssearch36 options that switch stages off. Check how busy the 16 threads are in each stage
   (is the alignment stage serial?).
2. Options already in ssearch36 that shrink the alignment work without changing what sear keeps (alignment-band or
   region limits, `-m 8` vs `-m 8CB`, number of alignments shown, `-z` choices). Read the source for each.
3. Re-align only a box around each hit: the score pass knows where the best alignment ends; a reverse pass gives where it
   starts; traceback only in that box. Inside ssearch36 (a patch to the FASTA36 source) or around it. Does this give the
   same first alignment, and the same further alignments, as the whole-window traceback? Test, do not assume; the second
   session found that alignments change when the library sequence changes.
4. Use the processor cores better if a stage is serial: more ssearch36 processes on fewer threads each, or parts in
   parallel (sear already runs parts one after another per query).
5. Anything else you find, e.g. 1-kb windows (measured 1.48x faster earlier, but the length rule and cut-off then change).

## Data

- therioserver, `/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858/genome.clean.fa` (sequence `NC@U@080169.1`, the
  hedgehog chromosome, 127 Mb) and `consensuses.clean.fa` (the 8 queries) beside it. Read only.
- For a quick toy: the first 3 Mb of that chromosome.

## Method requirements

- Think first: write in the report, before any run, what would show an option works (identical sear output, less time)
  and what would show it does not, and the control (an unchanged ssearch36 run on the same input must reproduce sear's
  output byte for byte).
- Toy first (3 Mb), then the whole chromosome for anything that looks worth it. Time each run twice; note `uptime`
  before each (the server is shared).
- Identity of output: compare sear's final per-query BED files (and the raw hit files) of the old and new way with
  `cmp`. Any difference is traced to its cause on a few loci and reported.
- If you patch FASTA36, build it in your work folder only, state the exact source version and the patch as a diff file in
  the report folder, and show that the unpatched build reproduces the server binary's output first.

## Rules

- Cite file and line, or the source, for every technical claim. Mark guesses as guesses. No number in the report that
  does not come from a file you produced or read.
- Text processing with awk, not sed or grep. Under `set -o pipefail` never end a pipe with `head` or an awk `exit`.
  `< /dev/null` on ssearch36 and sear in loops.
- therioserver only, only inside `/home/toki/tmp/sear_realign/` (create it). Never touch other folders or other sessions'
  jobs (`/home/toki/tmp/fs_cmp`, `/home/toki/tmp/handoff_check`).
  How to connect: write the script with the Write tool to
  `C:\Users\T\AppData\Local\Temp\claude\s\929310803316\scratchpad\realign_<n>.sh`, then a `.ps1` beside it containing
  `$env:SSH_ASKPASS='C:\Users\T\.ssh\therioserver_askpass.cmd'; $env:SSH_ASKPASS_REQUIRE='force'; $env:DISPLAY='x'` and
  `cmd /c "ssh.exe -o BatchMode=no therioserver bash -s < C:\...\realign_<n>.sh"`; run it from PowerShell as
  `& 'C:\...\realign_<n>.ps1'`. Never send inline remote commands with quotes or pipes. Files go up inside the script by
  heredoc with a unique delimiter. Strip CR first: `awk '{sub(/\r$/,"")}1' f > f.tmp && mv f.tmp f`.
- Tools: `export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH` (ssearch36 36.3.8g, seqkit, bedtools, samtools,
  gawk). sear needs `tools/shuffle_cut.py`: copy `sear` and `tools/` from the local clone (branch main) into your work
  folder, run with `SINEDERELLA_TOOLS=<work>/tools`.
- Anything over a minute: `setsid nohup bash X.sh > X.log 2>&1 < /dev/null &`, record the PID in STATE, check within 5
  minutes. THREADS=16 at most. Stop only your own processes, by PID.
- Do not commit or push; do not change sear in the repository (a patched copy in your work folder is fine). Delete
  nothing outside your work folder; list its contents with sizes at the end.
- Finish with: the answer in three plain sentences (where the time goes, the best option, its measured gain and whether
  output stays identical), a table of measurements, and what you did not test.
