STATE: 2026-12-13 FINISHED. Nothing running. Verdict in sec 6. No git commit made.

# Is xrep2 worth keeping against existing tools? (agent report, 2026-12-13)

Brief: `C:\work\knowlege\methods\exact-repeat-masking\agent_brief_xrep_vs_tools.md`. Work dir on server: `therioserver:/home/toki/tmp/xrep_vs_tools/`.

## 1. Decision rule, written before any run

Records read first: README.md (section "How it compares"), index.md (toy table lines 190-212, hedgehog tables 213-270), gen3.py, eval2.sh, trf_eval.awk, xrep_trf.sh.
Already compared in the record (so NOT repeated here): patched TRF, tantan, ULTRA, sdust/dustmasker, WindowMasker, Jellyfish/KMC (by argument only), RepeatModeler+RepeatMasker.

xrep2 has two jobs.
- Job 1: mark every exactly repeated stretch (word of 32, copies >= 2, two-copy repeats included, both strands) as a BED, fast.
- Job 2: label tandem arrays with their period (up to 2 kb), used to settle long pure arrays before TRF.

What would prove xrep2 REDUNDANT for a job (all must hold for one existing tool X, on the same input):
1. X finds the planted items of the gen3 toy at recall within ~0.05 of xrep2 (job 1: dispersed exact / 2-copy / segdup; job 2: tandem families incl. period 6-1700, diverged and drift arrays) and keeps precision (no calls on inv_pair, pair_spaced, xrec_pair controls for job 2). A tool that cannot find the planted items is not run on the real chromosome.
2. X on hedgehog NC_080169.1 (127 Mb) is not slower and not larger in memory than xrep2 at the same thread count (<= 16), or is only moderately slower with clearly better output.
3. X's calls on the chromosome agree with xrep2 (job 1) / with xrep2 and patched TRF (job 2) at least as well as xrep2 agrees with TRF (xrep2 vs TRF: recall ~0.64, 85 % inside TRF on 3 chromosomes, from index.md).
4. X needs no custom glue beyond a one-line conversion to BED.

What would prove xrep2 USEFUL: no candidate meets 1 and 2 together for a job; i.e. the candidate either misses planted items (e.g. only maximal pairs, no tandem period, no 2-copy), or needs much more time or memory (e.g. all-vs-all alignment), or gives output that needs heavy post-processing to become a mask.

A priori expectation (to be tested, not assumed): the all-vs-all alignment tools (nucmer --maxmatch, minimap2 -DP self) will do job 1 with more time/memory and awkward output; tandem-specific tools (TideHunter, mreps, TRASH, SRF) may beat xrep2 on job 2 for specific period ranges. The numbers decide.

## 2. Survey: which tools do the same job (from tool help text and papers; DOIs checked on Crossref 2026-12-13)

Installed from bioconda into new env `xvt` (log `therioserver:/home/toki/tmp/xrep_vs_tools/mk_env.log`): mummer4 4.0.1, minimap2 2.31, TideHunter 1.5.6, mreps 2.6.01, RepeatScout, Red 2.0, vmatch 2.3.1, GenMap 1.3.0, KMC 3, tantan.

| tool (DOI) | what the help text/paper says it does | same job as xrep2? |
|---|---|---|
| GenMap, 10.1093/bioinformatics/btaa222 | per-position frequency of every k-mer (`-K 32 -E 0`, both strands by default, `-fl`) | JOB 1: yes, same rule (word seen >= 2 times). Benchmarked. |
| MUMmer4 repeat-match, 10.1371/journal.pcbi.1005944 | all maximal exact matches in one genome, `-n` min length, `-t` tandem only | JOB 1 yes (maximal pairs), JOB 2 partly (exact tandem only). Benchmarked. |
| MUMmer4 nucmer --maxmatch self, same DOI; nucmer original 10.1186/gb-2004-5-2-r12 | all-vs-all anchor matches then clustering | JOB 1 in principle (self alignment); heavy. Benchmarked. |
| vmatch / REPuter (10.1093/nar/29.22.4633) | suffix-array maximal repeats (forward and palindromic), `-l` length | JOB 1 yes. vmatch is on bioconda; REPuter itself is a 2001 program that I could not find in bioconda; vmatch is the same engine. Benchmarked (vmatch). |
| Red, 10.1186/s12859-015-0654-5 | k-mer (default floor(log4 G)) Markov-model score to find repeats de novo, writes BED | JOB 1 different rule: statistical, not exact; finds diverged high-copy repeats, not 2-copy. Benchmarked (cheap). |
| minimap2 self-mapping (-DP), 10.1093/bioinformatics/bty191 | minimizer chains between sequence and itself | JOB 1 yes in principle (the Qwen suggestion). Benchmarked. |
| RepeatScout, 10.1093/bioinformatics/bti1018 | l-mer count table then extends seeds into consensus library | Not a mask finder: counts and a library of consensi, positions need RepeatMasker. Same as k-mer counters (Jellyfish/KMC), already judged not equivalent. Not benchmarked. KMC counts have no positions either. |
| TideHunter, 10.1093/bioinformatics/btz376 | tandem repeats + consensus from noisy long reads, `-p`/`-P` period range (default 30..10 kb), POA | JOB 2 yes (period + units + consensus). Designed for reads, genome use is an off-label test. Benchmarked. |
| mreps, 10.1093/nar/gkg617 | tandem repeats with resolution parameter, period range | JOB 2 yes. Benchmarked. |
| TRASH, 10.1093/bioinformatics/btad308 | R tool for satellite arrays and higher-order repeats | JOB 2 in scope, but I could not find it in bioconda or conda-forge and the brief forbids other downloads. Not run. |
| SRF (satellite repeat finder, lh3/srf) | k-mer count based satellite finder, plus minimap2 mapping | I could not find a Crossref-registered paper (a Crossref search for it returned only the unrelated 2004 Spectral Repeat Finder 10.1093/bioinformatics/bth103) and could not find it in bioconda. Not run. |
| patched TRF, 10.1093/nar/27.2.573 | job 2 reference | reference, already measured in index.md. |
| tantan, ULTRA, dust, WindowMasker, RepeatMasker | | already compared in index.md (tantan is installed in xvt but not rerun). |

## 3. Job 1 (exact repeat mask) on the gen3 toy (100 Mb, seed 1, 4 records; `therioserver:/home/toki/tmp/xrep_vs_tools/toy3.fa` + `toy3.fa.truth.bed`)

Recall = fraction of planted bases covered by any called row (eval2.sh from the record; precision `any_precision` = called bp inside any planted interval). Table file: `therioserver:/home/toki/tmp/xrep_vs_tools/tab_job1_recall_any.tsv`; per-tool `ev.<tool>.txt`.
Commands: xrep2 `-p 16` (deployed binary); GenMap `index` then `map -K 32 -E 0 -fl -bg -T 16`, mask = every 32-mer with frequency >= 2; vmatch `mkvtree -dna -pl -allout` then `vmatch -l 32 -d -p -nodist`; repeat-match `-n 32` (see note); minimap2 `-DP -N 5000 -p 0.01 -k 19 -w 10` self; Red default.

| family | xrep2 | GenMap | vmatch | repeat-match | minimap2 self | Red |
|---|---|---|---|---|---|---|
| exact 300 bp x1000 / x10 | 1.000 / 1.000 | 1.000 / 1.000 | 1.000 / 1.000 | 1.000 / 1.000 | 0.002 / 0.985 | 1.000 / 1.000 |
| exact 2 kb segdup x2 | 1.000 | 1.000 | 1.000 | 1.000 | 0.996 | 1.000 |
| 1 % diverged x1000 / x10 / x2 | 0.994 / 0.941 / 0.877 | same | same | same | 0.040 / 0.980 / 0.983 | 1.000 / 1.000 / 0.987 |
| 10 % diverged x1000 | 0.407 | 0.407 | 0.407 | 0.407 | 0.144 | 0.998 |
| cross-record pair | 1.000 | 1.000 | 1.000 | 1.000 | 0.970 | 1.000 |
| mean over 16 P (diverged tandem) families | 0.969 | 0.312 | 0.312 | 0.312 | 0.693 | 0.946 |
| mean over 24 W (drift) families | 0.999 | 0.961 | 0.961 | 0.961 | 0.996 | 1.000 |
| any_precision (called bp inside planted) | 1.000 tandem rows | 0.983 | 0.983 | 0.978 | 1.000 | **0.021** (61.3 Mb called) |
| masked bp | 1,140,265 | 1,070,279 | 1,070,279 | 1,070,279 | 378,648 | 61,339,782 |

Cost on the toy (`tm.*` files, same folder; `/usr/bin/time -v`):

| tool | wall | peak RSS | threads |
|---|---|---|---|
| xrep2 -p 16 (`toy3.xrep2.time`) | 1.46 s | 1.67 GB | 16 |
| GenMap index + map | 22.5 s + 3.75 s | 0.66 GB / 0.43 GB | 1 / 16 |
| vmatch mkvtree + vmatch | 14.3 s + 43.1 s | 1.18 / 1.34 GB | 1 |
| repeat-match (joined record) | 344 s | 6.26 GB | 1 |
| minimap2 self | 3.4 s | 2.16 GB | 16 |
| Red | 38 s | 0.96 GB | 16 |
| nucmer --maxmatch self | still running when this was written (see STATE) | | 16 |

Readings.
- The three exact-match tools (GenMap, vmatch, repeat-match) give a mask of exactly 1,070,279 bp on the toy, the same bases and the same per-family recall as xrep2 on every dispersed class. So for the exact dispersed part of job 1 the result is not unique to xrep2. xrep2 adds 69,986 bp (1,140,265 - 1,070,279): its tandem test on diverged arrays (P families 0.969 vs 0.312; J 0.925 vs 0.789).
- xrep2 is faster than all of them on this toy (1.5 s against 26 s for GenMap including the one-off index), but 26 s for 100 Mb is not a barrier; on a genome the index scales (see chromosome section).
- repeat-match reads only the first record of a multi-record FASTA (on the unmodified toy it found nothing between records: recall 0.24 on the 1000-copy family, 0 on the 2-copy segdup); all numbers above are from a single-record copy with N between records (`toy3.joined.fa`). The inv_pair 0.377 vs 0.751 difference is my coordinate conversion of its "r" (reverse) rows, the masked bp is identical to GenMap.
- minimap2 self-mapping does not do job 1: 0.002 recall on the 1000-copy exact family (its repeat-frequency filtering drops the high-copy minimizers), 0 on the 57 kb telomere array, 0.04 on the 1 %-diverged x1000 family.
- Red is not an exact-repeat tool: it covers 61 Mb of random sequence (precision 0.021).

### 3b. nucmer --maxmatch self (job 1 by alignment) on the same toy
`nucmer --maxmatch -l 32 -c 32 -t 16 toy3.fa toy3.fa`, then `show-coords -T -H`, self-diagonal rows removed (files `nuc.delta` 88 MB, `nuc.coords` 121 MB, 2,064,454 rows, `toy3.nuc.bed`, `ev.nucmer.txt`). 12 min 21 s wall, 385 % CPU, 2.07 GB (`tm.nucmer`). Masked 1,285,259 bp, any_precision 0.945. Recall: exact families 1.000; 10 %-diverged x1000 0.979 (xrep2 0.407); 1 %-diverged x2 1.000 (xrep2 0.877). So nucmer finds diverged copies that exact-word tools cannot, but it is a different job (alignment of diverged copies), 500 times slower than xrep2 on this toy (741 s vs 1.46 s), and writes a 121 MB coordinate table for a 100 Mb toy with 1.1 Mb of repeats.

## 4. Job 2 (tandem arrays with period) on the toy

Same toy, same eval (eval2.sh + ev1.sh; per-group bp-weighted recall of planted tandem arrays by tandem rows only; `tab_job2_recall_tandem.tsv`). TRF = patched `trf_patched` with `2 7 7 80 10 50 2000 -h -ngs` (the record's setting). TideHunter `-p 2 -P 2000 -c 2 -m 30 -t 4`.

| planted group | xrep2 | patched TRF | TideHunter |
|---|---|---|---|
| exact arrays (TTAGGG 57 kb, 171 bp x200, CA x1000) | 1.000 | 1.000 | **0.367** (tel57k 0, CAn 0) |
| P 1 % (40 bp x100) | 0.995 | 1.000 | 1.000 |
| P 5 % (periods 6-1000) | 0.997 | 1.000 | 0.934 |
| P 10 % | 0.992 | 0.999 | 0.915 |
| P 20 % | 0.909 | **0.166** | 0.517 |
| W drift arrays (24) | 0.985 | 1.000 | 1.000 |
| J jitter arrays (4) | **0.742** | 1.000 | 1.000 |
| tandem precision (bp inside planted tandem) | 1.000 | 0.992 | 0.898 |
| tandem rows inside the inv/pair/xrec controls | 0 bp | 0 bp | 0 bp |
| period within 3 % of planted (arrays called / total) | 45 of 47 | 42 of 48 | 35 of 48 |
| wall time, 100 Mb | 0.4 s (`--tandem-only`, record) / 1.46 s full | 37.9 s | 21 min 51 s |
| peak RSS | 1.7 GB | 0.16 GB | 18.6 GB |
| threads | 16 | 1 | 4 |

Files: `ev.xrep2.txt`, `ev.trf.txt`, `ev.th.txt`, `tm.trf`, `tm.th_p2`, `toy3.xrep2.time` in `therioserver:/home/toki/tmp/xrep_vs_tools/`.
Note: the xrep2 J row (0.742) is the loss of J1700_n3 (missed by every xrep2 version, record) and part of J1700_n10; TRF finds both. TRF fails the 20 %-diverged arrays of period >= 146 (record also: 0 on 146/171/1000 at 20 %); xrep2 and TideHunter find them.
Replicate on a 10 Mb toy (gen3 seed 1, `toy10.fa`, one run, small arrays so noisy): xrep2 / TRF / TideHunter wall 0.42 s / 15.6 s / 139 s; tandem recall exact 1.000 / 1.000 / 0.367, P 0.969 / 0.733 / 0.794, W 0.985 / 1.000 / 1.000, J 0.487 / 1.000 / 1.000 (files `ev.t10_*.txt`, `tm.s_*`).

TideHunter cannot find the planted TTAGGG and CA arrays at all (period 6 and 2 under its 8-mer seed) and is about 900 times slower (1,311 s against 1.46 s for full xrep2) and 11 times larger (18.6 GB against 1.7 GB) than xrep2 on 100 Mb; it was built for reads, not genomes. It is not judged on the chromosome (brief rule: a tool that misses planted items is not run further).
mreps: see sec 5b.

## 5. Chromosome NC_080169.1 (127,350,028 bp, from `genome.clean.fa`, header renamed; `therioserver:/home/toki/tmp/xrep_vs_tools/chr.fa`)

Timings from `tm.c_*` (`/usr/bin/time -v`), threads 8 for xrep2 and GenMap map.

| run | wall | peak RSS | output |
|---|---|---|---|
| xrep2 full | 3.63 s | 3.37 GB | 20.4 MB `out.c_xrep2_full` |
| xrep2 `--no-tandem` | 2.87 s | 3.37 GB | 17.0 MB |
| xrep2 `--tandem-only` | 0.90 s | 0.66 GB | 2.7 MB, 49,604 tandem rows |
| patched TRF `2 7 7 80 10 50 2000` | 4 min 04 s | 0.27 GB | 64,086 rows |
| GenMap index + map (K 32, E 0) | 27.9 s + 13.7 s | 0.82 / 0.64 GB | 250 k-row bedgraph (`c_gm_out/`) |
| mkvtree + vmatch -l 32 | 18.1 s + not finished | 1.55 GB | vmatch wrote 8.5 GB of pair lines in under 2 minutes and I stopped it (PIDs 3253075, 3254873 by hand); the file was then deleted |
| repeat-match | not run on the chromosome: toy took 344 s and 6.3 GB for 100 Mb, and it reads only the first record | | |

Agreement (merged bp, bedtools; commands in `chr1.sh` output, numbers: `c.*.mrg`):
- Job 1: GenMap mask 40,020,777 bp; xrep2 `--no-tandem` mask 40,020,361 bp, all of it inside the GenMap mask; the two differ by 416 bp (0.001 %). xrep2 full (with tandem test) = 40,801,595 bp, i.e. 781,092 bp beyond GenMap (diverged arrays).
- Job 2: xrep2 tandem rows 3,102,100 bp (merged); TRF 3,999,127 bp; intersection 2,449,004 bp: xrep2 covers 61.2 % of TRF bases, 78.9 % of xrep2 bases are inside TRF. (Record, 3 other chromosomes: recall 0.64, 85 % inside; same range.)

### 5b. The two tools that did not give a result
- repeat-match `-t` (tandem only, exact; single-record copy of the toy): 163 s, 3.2 GB, 5,451 rows, tandem precision 1.000, recall exact arrays 1.000, 1 %-diverged 0.87, but 5 % 0.05, 10 % 0.005, 20 % 0.000, drift arrays W 0.028, J 0 (`ev.rmt.txt`, `tm.rm_tandem`). It is an exact-tandem finder only; it does not do job 2 for diverged arrays.
- mreps (`-res 3 -minperiod 2 -maxperiod 2000 -minsize 30 -exp 2`): wrote nothing in 28 min on the 100 Mb toy and nothing in 12 min on the 10 Mb toy (xrep2 0.42 s, TRF 15.6 s on the same 10 Mb); I stopped both by their recorded PIDs (3251685 and 3256427 with children). With one setting tried I cannot say what it would find; I did not tune it (a smaller `-res` or `-win` might run; not tested).

## 6. Verdict (from the numbers above only)

**Job 1, mark every exactly repeated stretch (word >= 2 copies, both strands, as a BED).**
An existing tool does the same thing: GenMap (`-K 32 -E 0`, frequency >= 2). On the toy it has the same per-family recall as xrep2 for every dispersed class (exact x1000/x10/x2, 1 % and 10 % diverged, controls) and the same mask size as vmatch and repeat-match (1,070,279 bp). On the 127 Mb chromosome its mask (40,020,777 bp) contains xrep2's exact mask (40,020,361 bp) with a 416 bp difference. Cost: 41.6 s and 0.82 GB against xrep2 `--no-tandem` 2.9 s and 3.4 GB (8 threads); GenMap's index can be reused.
- Conclusion: xrep2 is NOT unique for job 1. GenMap does it as well on recall and agreement and with less memory; xrep2 is about 14 times faster (both small). It is a convenience, not a capability. vmatch and repeat-match are poor choices (vmatch wrote 8.5 GB of pair lines on one chromosome within 2 minutes; repeat-match reads only the first FASTA record, 344 s and 6.3 GB for 100 Mb). minimap2 self-mapping and Red do not do it (recall 0.002 on the 1000-copy exact family; precision 0.021). nucmer does more (diverged copies, recall 0.98 on 10 % diverged) but at 741 s and a 121 MB table on 100 Mb.
- Not measured: GenMap at the whole 2.7 Gb genome (memory and time), and the effect of N and soft-masked input on both tools beyond the 416 bp.

**Job 2, label tandem arrays with period.**
No new tool does it as well. TideHunter misses the planted telomere and CA arrays (exact recall 0.367), precision 0.898, 22 min and 18.6 GB; mreps did not finish; repeat-match -t finds only exact arrays. The existing reference, patched TRF, is better than xrep2 on recall for impure and drift arrays (toy J: 1.000 vs 0.742; chromosome: xrep2 covers 61 % of TRF bases) and gives a consensus, but it fails the 20 %-diverged arrays of period >= 146 (toy P20 0.166 vs xrep2 0.909), and takes 4 min 04 s on the chromosome against 0.9 s (`--tandem-only`) for xrep2, 270 times faster. The exact planted arrays are found by both.
- Conclusion: xrep2 is worth keeping as a fast pre-pass for job 2 (speed 26 to 270 times TRF: 26 times for the full run and 95 times for `--tandem-only` on the toy, 270 times on the chromosome, finds highly diverged long-unit arrays that TRF misses), not as a replacement for TRF. Whether the speed matters is a separate fact from the record: on the hedgehog genome the two-pass scan gave no speed gain because patched TRF does not stall there (index.md, xrep_trf section).

**Overall.** Qwen's reviewer point holds for the exact-repeat mask half of xrep2: GenMap (or the same rule with any k-mer index) does it. The tandem half (period labelling, fast, diverged long-unit arrays) is not covered by any tool I could run; it overlaps TRF and is faster but less sensitive for short or impure arrays. If the owner wants one thing kept, it is the tandem scan.

Limits of this test: one toy seed, one chromosome, single runs (no repeats); xrep2 timed with 8 or 16 threads, others as stated; TRASH and SRF could not be run (not found in bioconda, no other downloads allowed); the toy has random background so false calls on real low-complexity sequence were only measured through TRF agreement; thread budget briefly exceeded 16 while nucmer (16), TideHunter (4) and single-thread jobs overlapped.

## 7. Cleanup (server, `/home/toki/tmp/xrep_vs_tools/`)
Removed by exact name: `toy3.fa.fai nuc.delta nuc.coords toy3.nuc.bed toy3.rm.bed toy3.rmj.bed toy3.vmatch.bed toy3.mm2.bed toy3.red.bed toy3.genmap.bed out.vmatch out.repeatmatch out.repeatmatch_j out.mm2self out.c_vmatch toy3.joined.fa red_in/ red_out/ gm_idx/ c_gm_idx/ vm_idx* c_vm_idx*`. Kept: all `ev.*.txt`, `tm.*`, `err.*`, `out.*` of the remaining tools, `tab_job1_recall_any.tsv`, `tab_job2_recall_tandem.tsv`, `toy3.fa` (+ truth), `toy10.fa`, `chr.fa`, `c.*.mrg`, `c_gm_out/`, `gm_out/`, driver scripts and logs, the conda env `xvt` at `/home/toki/miniforge3/envs/xvt`. Local scratch scripts: `C:\work\scratch_xvt\`.
