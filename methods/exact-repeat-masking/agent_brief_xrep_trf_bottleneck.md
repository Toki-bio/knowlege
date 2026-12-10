# Brief: xrep2 + TRF symbiosis - find the bottleneck, suggest solutions (2026-12-10)

## Goal (owner's words)
"very fast check for simplest repeats with xrep, then more close look at all remaining parts. find the bottleneck and
suggest solutions". Deliverable: a short report (what limits the total time, proven with measurements; 2-4 concrete
solutions, each with the measured or estimated gain and what it would cost in recall). Do NOT change xrep_trf.sh or
xrep2.c in place; prototypes go in your own folder.

## What exists (read first)
- C:\work\knowlege\methods\exact-repeat-masking\index.md - sections "xrep v2", "Hedgehog genome", "Against TRF",
  "Known false-positive mode", "xrep2 then patched TRF, one step".
- C:\work\knowlege\methods\exact-repeat-masking\xrep_trf.sh (pipeline: xrep2 --tandem-only; rows len>=5000, ident>=0.90,
  frac>=0.99, units>=5 are "settled" and N-masked; patched TRF `2 7 7 80 10 50 2000 -h -ngs` per record, xargs -P 32),
  xrep_trf_compare.sh, xrep2.c (design notes in its header).
- C:\work\knowlege\programs\trf\why-trf-stalls.md (TRF quadratic stall, issue #37 patch).

## Measured so far (therioserver, 32 jobs)
| genome | plain patched TRF wall / CPU | xrep2+TRF wall / CPU | settled |
|---|---|---|---|
| hedgehog EEU_pri.fa 2.72 Gb, 1,174 records | 476 s / 6,834 s | 486 s / 6,500 s | 246 rows, 2.68 Mb |
| Darevskia unisexualis pHiFi 1.37 Gb, 347 records | 262 s / 4,198 s | 258 s / 3,545 s | 130 rows |
Recall of plain-TRF bp: 99.98 % / 99.64 %. Wall time is set by a few records:
Darevskia slowest TRF records (name, length, seconds, settled bp): JAWDKN010000180.1 258,478 bp 211 s 0;
JAWDKN010000173.1 211,095 bp 167 s 0; JAWDKN010000168.1 1,207,962 bp 139 s 0; JAWDKN010000251.1 128,024 bp 124 s 0;
while the 85.8-Mb JAWDKN010000003.1 takes 148 s. Hedgehog slowest: NC_080170.1 456 s.
So: small scaffolds cost ~1 s per kb (100x the genome average) and xrep2 settles nothing in them. THIS IS THE ANOMALY TO EXPLAIN.
Per-record times: therioserver:/home/toki/tmp/xreptrf/{eeu,dar}_{full,b}/times.tsv (record length seconds masked_bp);
TRF rows: .../tandem.tsv (chrom start end source period copies identity unit); xrep2 rows: .../*_b/xrep2_tandem.bed
(name start end kind count period ident frac).
Genomes: /home/toki/tmp/gymnure_keratin/genomes/EEU_pri.fa ; /home/toki/satpipe_darevskia/genomes/GCA_032766555.1_D.uni.pHiFi.1.0_genomic.fna
Tools: xrep2 /home/toki/tmp/xrep2/xrep2 ; patched TRF /home/toki/tmp/trf_study/build_patched/src/trf_patched (source
beside it, gprof build in /home/toki/tmp/trf_study/build_dbg and gprof.sh); conda env `sinederella` has samtools, bedtools.

## Questions, in order
1. What is in the slow records? (TRF rows there: periods, copies, identity, overlap of rows; xrep2 rows there and why none
   passed the settle filter - which criterion failed.)
2. Where inside a slow record does TRF spend its time? (cut the record into windows, time TRF per window; find the
   slow window, then the minimal slow piece). Is it the same quadratic mechanism as issue #37 or something else
   (long periods up to 2000, low-identity arrays, many candidate periods)? Use gprof only if timing does not answer it.
3. Is TRF time per base otherwise flat? (regress record time on length and on TRF-covered bp, both genomes.)
4. Solutions to test on the slow records, each measured (time) and checked (bp recall vs plain TRF on the same record):
   e.g. a looser settle filter for the kind of array found in 1-2; splitting long records into overlapping windows so
   one record is not one job; a cheaper TRF setting only inside xrep2-flagged low-identity regions; anything better you
   find. Say what each loses.

## Rules
- Think first: state what would prove your explanation wrong before running anything; run a control (a record that is fast).
- Server: therioserver only. From PowerShell: `. C:\work\hylomys_ont\scripts\setup_therioserver_ssh_agent.ps1` then
  `scp` a script to /home/toki/tmp/ and `ssh -o BatchMode=no therioserver 'bash /home/toki/tmp/<x>.sh'`. NEVER send an
  inline remote command containing quotes, $, |, >, <, backslash or backtick (a hook blocks it): always a script file.
  The Bash tool's ssh fails (publickey); use PowerShell. Never read or print key files.
- Work only in therioserver:/home/toki/tmp/xreptrf_agent/ (create it). Do not touch /home/toki/tmp/xreptrf/ except to read.
- Another job (xreptrf_rep.sh, 32 TRF processes) is timing genomes on the same machine until about 20:00 server time:
  use at most 8 cores, and report the load average next to every timing you give.
- Text processing with awk (not sed/grep), scripts start with `set -euo pipefail`. Anything over a minute: setsid nohup, record the PID.
- Save findings as you go: append each finding at once to C:\work\knowlege\methods\exact-repeat-masking\agent_report_xrep_trf_bottleneck.md
  (keep a STATE line at the top: what is done, what is next). Every number in it must come from a file you name.
- No verdicts on the owner's tools beyond the data; no new fancy names for stages.
