# Agent brief: can sear avoid pre-processing the genome? (2026-12-13)

The owner asked: "set up separate agent to learn if there is a plausible way to avoid genome pre-processing in sear".

## The question

Before searching, `sear` (Toki-bio/SINEderella, file `sear`; local clone `C:\work\Surface\toki\SINEderella`, branch `main`)
pre-processes the genome:
- it cuts the whole genome into overlapping windows with `seqkit sliding -g -s 2000 -W 3000`, i.e. 3-kb windows with
  1-kb overlap (lines ~405-430);
- it splits them into 20 part files on disk with `seqkit split2 -p 20` (a window bank of 1.5x the genome);
- it searches each part with ssearch36 (`ssearch_bank`, pieces of at most 25,000 windows) and maps the window coordinates
  back to the genome (`to_genomic`).

Is there a plausible way to search the genome without this step, so that ssearch36, or something with identical
results, reads the genome directly or streams it? If not, why not? Say what each option would gain (time, disk, code)
and what it would break or change in the results.

## What is already known (read these first; do not re-derive)

- `C:\work\knowlege\.claude\skills\ssearch36-fasta36\` (SKILL.md and references/), in particular:
  - library-chunking-and-hsps.md: how ssearch36 handles long library sequences (`-N`, one score per chunk, HSPs per entry);
  - genome-scan-behaviour.md: the two hidden gates, MAX_BEST 60,000, how `repeat_thresh` and `-E` work;
  - threading-performance.md.
- `C:\work\knowlege\.claude\skills\sear2k\` and `C:\work\knowlege\programs\sear2k\`: digest of sear itself (some details
  are older than SINEderella's vendored sear).
- `C:\work\knowlege\projects\sine-search-strategy.md`: the 2026-10 benchmark (window size, fasta36, minimap2).
- `C:\work\knowlege\methods\exact-repeat-masking\sine_prefilter\README.md`: the 2026-12-13 tests. They show:
  - 93 % of ssearch36 time is the scalar re-alignment of each hit over its whole window, so longer targets cost more;
  - 1-kb windows were 1.6x faster than 3-kb windows with the same per-query cut;
  - the per-query cut comes from 2,000 shuffled windows and depends on the window size.
- `C:\work\Surface\toki\SINEderella\docs\WINDOW_SIZE.md` (branch `sear-window-size`): the current test of window size.
- Why the windows overlap by 1 kb: sear applies its length rule (longest single HSP >= 0.8 x query) per window.
- Why the parts are capped: ssearch36 drops results above MAX_BEST (sear comments near `SEAR_MAX_SEQS`).

## Options to consider (not a closed list)

- Give ssearch36 whole chromosomes and let its own library chunking (`-N`) do the windowing. What overlap does it use?
  Does a copy at a chunk border survive? How do the HSP gates and the re-alignment cost behave?
- Stream the windows to ssearch36 through a pipe or FIFO instead of part files. Can ssearch36 read its library from stdin
  or a FIFO, and does it need random access or a second pass to print alignments? Check the source.
- Make windows on the fly with `samtools faidx` regions or `bedtools getfasta` per batch, with no stored bank.
- Any other route you find, including tools that replace ssearch36 with identical scores.

## Rules

- Think first: what would count as an answer, and what evidence settles it. Cite the file and line, or the source code
  (FASTA36 source: https://github.com/wrpearson/fasta36), for every technical claim. Mark guesses as guesses.
- Text processing with awk, not sed or grep (grep -F only on huge files).
- You may run small tests on therioserver, only inside `/home/toki/tmp/sear_nopre/` (create it). How to connect: write the
  script with the Write tool to `C:\Users\T\AppData\Local\Temp\claude\s\929310803316\scratchpad\nopre_<n>.sh`, then a
  `.ps1` beside it that contains
  `$env:SSH_ASKPASS='C:\Users\T\.ssh\therioserver_askpass.cmd'; $env:SSH_ASKPASS_REQUIRE='force'; $env:DISPLAY='x'` and
  `cmd /c "ssh.exe -o BatchMode=no therioserver bash -s < C:\...\nopre_<n>.sh"`. Run it from the PowerShell tool as
  `& 'C:\...\nopre_<n>.ps1'`.
  - Never send inline remote commands with quotes or pipes.
  - Tools: `export PATH=/home/toki/miniforge3/envs/sinederella/bin:$PATH` (ssearch36 36.3.8g, seqkit, bedtools,
    samtools).
  - Test genome: the contig NW@U@026647136.1 (2.3 Mb) of
    `/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858/genome.clean.fa`; queries in `consensuses.clean.fa` beside it.
  - Use at most 16 threads; the server is shared.
  - Do not touch any other folder or process, and do not edit anything in /home/toki/SINEderella*.
  - Delete your own large files when done.
- Do not change the SINEderella repo, and do not push anything.
- Save findings as you go: append each finding at once to
  `C:\work\knowlege\methods\exact-repeat-masking\sine_prefilter\agent_report_sear_no_preprocessing.md`, with a STATE line
  at the top saying what is done and what is next. Messages can be cut off, so the file is the record.

## Report (the file above, and a short final message)

1. **Answer:** plausible or not, in two or three sentences.
2. **Each option:**
   - how it works;
   - the evidence (file:line or test output);
   - its gain in time, disk and code;
   - what changes in the results (identical, or which copies differ and why);
   - the risk.
3. **The test** that would prove the recommended option gives the same loci as today.
