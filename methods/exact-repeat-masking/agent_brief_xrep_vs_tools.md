# Brief: is xrep2 worth having, or do existing optimized tools already do its job? (2026-12-13)

Owner's request (2026-12-13): "set agent to check xrep latest version against those 'highly optimized' tools if its really
not worth bothering reinventing". Background: an outside reviewer (Qwen) said, about a related SINE prefilter, "do not write
a custom tool; minimap2 and LAST already do this". The owner wants the same question asked honestly about xrep2 itself.

## What xrep2 does (read these first, they are the record)
- `C:\work\knowlege\methods\exact-repeat-masking\README.md` (plain description; section "How it compares" = what was ALREADY
  measured: patched TRF, tantan, ULTRA, DUST/sdust, WindowMasker, Jellyfish/KMC, RepeatModeler+RepeatMasker).
- `C:\work\knowlege\methods\exact-repeat-masking\index.md` (all measurements, commands, paths; long - read the sections you need).
- `C:\work\knowlege\methods\exact-repeat-masking\agent_report_xrep_trf_bottleneck.md` (earlier agent report).
- Source: `C:\work\knowlege\methods\exact-repeat-masking\xrep2.c` (current default; former xrep2d). Deployed binary:
  `therioserver:/home/toki/tmp/xrep2/xrep2`.
Its two jobs: (1) mark every exactly repeated stretch (>= k-mer seeds, two-copy repeats included) as a mask/BED, fast;
(2) label tandem arrays with their period (up to 2 kb), used to settle long pure arrays before TRF (`xrep_trf.sh`).

## Your task
1. Survey (from docs and source, not memory) the existing tools that do job (1) or job (2) and were NOT yet compared, e.g.
   MUMmer `repeat-match` / `nucmer --maxmatch` self-alignment, vmatch / REPuter, Red (repeat detector), RepeatScout's l-mer
   table, mreps, TRASH, SRF (satellite repeat finder), TideHunter, minimap2/`-x asm` self-mapping, k-mer maskers. Decide which
   ones genuinely do the same job. Say why the others do not. For each paper you name, give the DOI and check it on Crossref
   (https://api.crossref.org/works/<doi>).
2. Benchmark the ones that do the same job against xrep2 on therioserver, on ONE hedgehog chromosome:
   `NC@U@080169.1` (127 Mb) from `/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858/genome.clean.fa` (extract with
   `samtools faidx`). Measure wall time, peak memory (`/usr/bin/time -v`), threads used, bases called, and agreement with
   xrep2 and with patched TRF (job 2) on the same chromosome (bedtools intersect / coverage). Use a planted-truth control:
   `C:\work\knowlege\methods\exact-repeat-masking\xrep2_tests\gen3.py` makes a toy genome with known arrays and dispersed
   copies; the earlier toy results are in index.md. A tool that cannot find the planted items on the toy is not judged
   further on the real chromosome.
3. Write the verdict: for each job, is there an existing tool that does it as well or better (speed, memory, recall on the
   toy, agreement on the chromosome)? If yes, say xrep2 is not worth keeping for that job. Do not argue for xrep2; argue from
   the numbers.

## Rules (owner's standing rules; follow exactly)
- Think first: before running anything, write in your report what would prove xrep2 redundant and what would prove it useful.
- Text processing with awk (not sed/grep). Under `set -o pipefail` never end a pipe with `head` or `awk ... exit`.
- Therioserver access from this Windows PC: write the remote script to a local file, then run a PowerShell .ps1 containing
  `$env:SSH_ASKPASS='C:\Users\T\.ssh\therioserver_askpass.cmd'; $env:SSH_ASKPASS_REQUIRE='force'; $env:DISPLAY='x'` and
  `cmd /c "ssh.exe -o BatchMode=no therioserver bash -s < C:\full\path\script.sh"` (scp.exe the same way). Run the .ps1 with the
  PowerShell tool (`& 'C:\...\x.ps1'`). Never put quotes, `$`, `|`, `>` or backslashes in an inline ssh command.
- Work only in `therioserver:/home/toki/tmp/xrep_vs_tools/`. Do not touch `/home/toki/tmp/sine_mm/`,
  `/home/toki/tmp/sine_prefilter/` or any running job. Use at most 16 threads. Run anything over a minute with
  `setsid nohup ... &`, record the PID, check it after 3-5 minutes.
- Install missing tools only from bioconda/conda-forge into a NEW env (`/home/toki/miniforge3/bin/mamba create -y -n xvt -c
  conda-forge -c bioconda ...`). Do not change existing envs. No other downloads.
- Kill only processes you started, by recorded PID. Never `taskkill` plink.exe or chrome.exe.
- Report "I could not find" rather than "missing / does not exist".
- Save findings often: write `C:\work\knowlege\methods\exact-repeat-masking\agent_report_xrep_vs_tools.md` section by
  section as you go (this laptop can hard-reset). Keep a `STATE:` block at its top (what is done, what is running with PID).
  Do NOT git commit or push; the main session reviews and commits.
- Every number in the report comes from a file you produced; give the server path of that file next to it.
- When done, delete your own temp files on the server by exact name (keep result tables and logs) and list what you removed.

## Return
A short summary (verdict per job, the key numbers with file paths) and the report path.
