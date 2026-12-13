# Agent report: can sear avoid pre-processing the genome? (2026-12-13)

STATE: DONE 2026-12-13. Answer, ranked options and identity test at the end of this file. Server folder therioserver:/home/toki/tmp/sear_nopre/ deleted. Test scripts: sear_nopre_test1.sh, sear_nopre_test2a.sh, sear_nopre_test2b.sh (this folder).

Brief: `C:\work\knowlege\methods\exact-repeat-masking\sine_prefilter\agent_brief_sear_no_preprocessing.md`

## Findings (appended as found)

### F1. What sear's pre-processing is and who reads it (sear on `main`, bb7fb0b; local clone `C:\work\Surface\toki\SINEderella` is checked out on `sear-window-size`, so `main` was read with `git show main:sear`)

- `sear:410-428`: windows (`seqkit sliding -g -s 2000 -W 3000`) streamed into `seqkit split2 -p 20`; the 20 parts are
  written ONCE per working directory and reused by every later query of step 1 (stamp check `sear:411-413`). So the
  windowing cost is paid once per genome, not once per query.
- The parts are read by three later stages, not only by the first search:
  1. the cut: 2,000 windows of the FIRST part are shuffled once (`sear:434-442`, `tools/shuffle_cut.py`) and the cut
     uses the number of windows per part (`SHUF_NPART`, `sear:441-446`);
  2. the search: `ssearch_bank` splits each part into pieces of 25,000 windows (`sear:463-479`, MAX_BEST);
  3. the minus-bank rounds: `samtools faidx` on the part, `bedtools complement` of the hits inside each window, and
     `bedtools getfasta` FROM THE PART FILE (`sear:544-553`). This needs random access to the window bank.
- Coordinates go back to the genome by parsing `_sliding:` names (`to_genomic`, `sear:566-591`; also `sear:593-636`).

### F2. ssearch36 CAN read its library from stdin (source: FASTA36 HEAD 6d6718a, local copy `C:\work\zooinformatics_course_internal\src\fasta36`)

- `src/nmgetlib.c:209-214`: a library file name starting with `-` or `@` means stdin (FASTA only, `216-219`);
  `260-264`: `libf=stdin`, name "STDIN". The man page documents stdin only for the query (`doc/fasta36.1:432-447`).
- But there is no random access on stdin: `aranlib()` (the function that fetches a hit's description line, i.e. the
  subject id) does `FSEEK` + `fgets` on the file, and for stdin returns an EMPTY string (`nmgetlib.c:710-736`, line 735).
  `pre_load_best()` calls it for every reported hit (`compacc2e.c:1058-1067`), and the `-m 8` subject id is cut from that
  line (`mshowbest.c:484-496`). Prediction (to test): with a stdin library the subject id column is empty, so the
  window name, and with it the genome position, is lost.
- Sequences of hits are re-read with `re_getlib()` only if not held in memory (`compacc2e.c:1071-1096`); the library is
  kept in memory up to `MAX_MEMK` (2 or 16 GB, `defs.h:69-73`; env `LIB_MEMK`, `comp_lib9.c:3015-3025`). With more
  than one query, a library that is not fully in memory is closed and RE-OPENED for the next query
  (`comp_lib9.c:1889-1897`), which a pipe cannot do.
- A named pipe (FIFO) is opened with `fopen` like a file (`nmgetlib.c:239`), so `libf != stdin` and `aranlib` will
  `FSEEK` on it; seeking a FIFO fails (ESPIPE). Prediction: wrong or empty subject ids. To test.
- Side find: a FASTA header containing `@C:<n>` sets the library coordinate offset (`nmgetlib.c:606-609`, `l_off`),
  which `calc_coord` adds to the reported subject coordinates (digest library-chunking-and-hsps.md section 1). A window
  header `>chr_sliding:2001-5000 @C:2001` would make ssearch36 print genome coordinates directly. To test.
- `!script` as library (`comp_lib9.c:769-777`) runs a script that returns a LIST of library files, not sequences; it
  is not a streaming route.

### F3. ssearch36's own chunking cannot copy sear's windows

- The piece overlap is hard-coded: `reset_maxn(&m_msg, 150, ...)` with the comment "use a fixed 150 residue overlap"
  (`comp_lib9.c:893-894`; `compacc2e.c:181-182`); `-N` only lowers the piece length (`compacc2e.c:167`); `SEQDUP` is
  unused ("future - overlap", `defs.h:101`). Pieces are 149,990 long at most, a new one every maxn-150
  (digest genome-scan-behaviour.md section 2).
- So `-N 3000` gives ~2,990-bp pieces overlapping by 150 bp, not 3,000/1,000. A copy longer than 150 bp that straddles
  a piece border is cut in both pieces, and sear's length rule (single HSP >= 0.8 x query) then drops it. sear's 1-kb
  overlap exists exactly to keep copies up to 1 kb whole (`sear:416-417`).
- Without `-N` (149,990-bp pieces) every hit is re-aligned by scalar Smith-Waterman over the whole 150-kb piece and the
  recursion in `nsw_malign` (digest library-chunking section 3) re-aligns the left and right remainders for every
  further copy; the README test (93 % of time is this re-alignment, and it grows with target length) predicts a large
  slow-down. To test on the 2.3-Mb contig.
- Side note, not traced further: sear calls ssearch36 with `-3` (`sear:444,469,475`), which for ssearch36 sets
  `qframe = 1`, forward strand of the query only (`initfa.c:1044-1052`).

### F4. Test 1 on therioserver (2026-12-13; `therioserver:/home/toki/tmp/sear_nopre/`, script `nopre_1.sh`; ssearch36 36.3.8g of the sinederella env, seqkit 2.13.0)

Contig NW@U@026647136.1 (2,273,710 bp) of `therioserver:/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858/genome.clean.fa`,
query e1-1 (159 bp), sear's own ssearch36 options (`-g -3 -Q -n -z 3 -E 1e-6 -w 95 -W 70 -m 8C`, 8 threads), 1,137 windows.

| run | rows | rows identical to T0 (query, all score and coordinate columns) | subject id |
|---|---|---|---|
| T0 window file (as sear) | 1,198 | – | window name |
| T1a library `@` from a pipe | 0 (exit 1) | – | "abbrv. list request but FASTLIBS undefined, cannot use @" |
| T1b library `-` from a pipe | 0 (exit 1) | – | same message for `-` |
| T2 library = named pipe (FIFO) fed by `seqkit sliding` | 1,198 | 1,198 / 1,198 | EMPTY in every row |
| T3 window file with `@C:<start>` in each header | 1,198 | 0 match T0 + offset; rows equal T0 as printed | window name |

- `@`/`-` stdin libraries do not work in 36.3.8g as called (the name is taken as a FASTLIBS abbreviation).
- A FIFO works for the search itself (same 1,198 hits, same scores and window coordinates), but the subject id column is
  empty, exactly as predicted from `aranlib()` (F2): the id is fetched by seeking back in the library file. Without the
  id the hit cannot be placed in the genome. So stock ssearch36 cannot stream the window bank.
- `@C:` did not shift the printed `-m 8C` coordinates in this build (rows identical to T0), so it cannot replace
  `to_genomic` either.

### F5. Test 2 on therioserver (scripts `sear_nopre_test2a.sh` sections A-B, `sear_nopre_test2b.sh` sections C-G, in this folder)

**A. `/dev/stdin` as library:** 1,198 rows, identical hits, subject id empty in all 1,198 rows (as the FIFO). A patch that
used the stored header instead would hit a second wall: the stored copy `libstr` is only `MAX_UID` = 20 characters
(`defs.h:81`, `param.h:198,231`), shorter than sear's window names (e.g. `NW@U@026647136.1_sliding:560001-563000`, 38).

**B. Does the grouping of windows into ssearch36 calls change the result?** The same 1,137 windows as one call and as
calls of 200 windows: all 1,198 rows of the single call come back with identical scores and coordinates (E differs in
every row, as expected: E scales with library size), plus 367 extra rows from the smaller calls (the `-E 1e-6` output
gate and the secondary-copy threshold scale with library size, digest genome-scan-behaviour.md section 5). All 367 are
weak: maximum 52.3 bits, below the e1-1 cut of 69.8 bits used in the run (`step1.stdout.log`: "cut for
consensuses.clean.part_e1-1.fa: 69.8 bits (2000 shuffled windows, 68045 windows per part)"). Arithmetic check: 69.8 bits
for a 159-bp query against a 25,000-window call (75 Mb) is E of about 159 x 7.5e7 x 2^-69.8 = 1e-11, far below the
1e-6 / 1e-7 gates, so for accepted hits the grouping does not matter as long as each call stays under MAX_BEST.
Conclusion: identity of accepted loci needs identical WINDOWS (sequence and name), not identical file grouping.

**C. ssearch36's own chunking on the whole contig** (long hit = query span >= 0.8 x query, merged; window loci mapped to
the genome by the window start; locus kept = 50 % reciprocal-free overlap, `bedtools intersect -f 0.5`):

| query | run | time | rows | long-hit loci | window loci kept | loci not in windows |
|---|---|---|---|---|---|---|
| e1-1 (159 bp) | windows (sear) | 0.56 s | 1,198 | 96 | – | – |
| | `-N 3000` | 0.41 s | 856 | 97 | 94 / 96 | 3 |
| | whole contig (149,990-bp pieces) | 2.23 s | 602 | 95 | 93 / 96 | 2 |
| e2-3longB (349 bp) | windows (sear) | 2.16 s | 3,015 | 251 | – | – |
| | `-N 3000` | 1.41 s | 2,141 | 247 | 247 / 251 | 0 |
| | whole contig | 9.71 s | 1,917 | 250 | 250 / 251 | 0 |

- `-N 3000` is about 1.4x faster (it scans 1.05x the genome, not 1.5x, because its overlap is 150 bp, not 1 kb) but
  loses 2 of 96 and 4 of 251 window loci (2 %, 1.6 %) and adds others. The lost loci were not traced to piece borders;
  the fixed 150-bp overlap (F3) is the expected cause for the 349-bp query. Guess, not checked.
- Whole-contig pieces are 4-4.5x SLOWER (the scalar re-alignment over 150-kb pieces) and also lose loci.
- Both print genome coordinates directly (no `to_genomic`), but `-N` cannot be used on a genome as it stands:
  MAX_BEST is 60,000 (piece, strand) records per call (`defs.h:104`, sear comment `sear:457-462`), and a 127-Mb
  chromosome alone is about 44,700 pieces of `-N 3000`. Calls would still have to be cut below a chromosome, i.e. the
  genome would still be pre-cut, only into longer stretches.

**D. Cost of today's pre-processing on the whole hedgehog genome (2.77 Gb):** `seqkit sliding -g -s 2000 -W 3000 |
seqkit split2 -p 20` took **7.3 s** (file probably in page cache) and wrote **4.20 GB** in 20 parts (removed after the test).

**E. Against the search it feeds** (`step1.stdout.log` of the run): step-1 searches ran 18:00:37 to 18:45:57, **45.3 min**
for 10 queries, the parts made once and reused 9 times ("skipping 2k split" x 9), and deleted at the end of step 1
(`step1_search_extract.sh:150-152` on `main`). So the pre-processing is about **0.3 % of step-1 time** and its disk use is
4.2 GB (1.5x genome) for the 45 min of step 1.

## Answer

**Not worth it, and not possible with identical results through ssearch36 itself.** Stock ssearch36 36.3.8g cannot
stream its library: stdin names are refused, and a FIFO or `/dev/stdin` gives the same hits but an empty subject id,
because the id is read back by seeking in the library file (`nmgetlib.c:710-736`). Its own chunking (`-N`) has a
hard-coded 150-bp overlap and the 60,000-record cap, so it changes the loci (1.6-2 % lost on the test contig) and
still needs the genome cut. The step it would remove costs 7 s and 4.2 GB (0.3 % of step 1 on the hedgehog), and the
window bank is also read by the cut (shuffled windows of part 1) and by the minus-bank rounds (`getfasta` from the part).

## Options, ranked

1. **Keep the window bank as it is (recommended).** Gain of any change is at most 7 s and 4.2 GB of temporary disk per
   2.7-Gb genome. Nothing changes in results.
2. **Same bank, not on disk: write the parts to RAM (`/dev/shm` or node `TMPDIR`) and remove them at the end of step 1.**
   Code: one path variable. Results byte-identical (same files, same names). Gain: no 4.2-GB write to the run disk;
   time gain negligible. Risk: 4.2 GB RAM per concurrent run (1.5x genome), lost on reboot (step 1 must restart).
3. **Windows made on the fly per call** (seqkit sliding or `samtools faidx` regions, piped through awk that cuts the
   stream into the same round-robin parts and calls of <= 25,000 windows, each written to a small temp file, searched,
   deleted). Same windows and names, so the same rows above the cut (test B). Gain: peak disk falls from 1.5x genome to
   about 75 MB per call. Cost: windows remade for every query (+7 s x queries, ~1-3 % of step 1), and more code: the
   shuffled-window cut and the minus-bank rounds read the part files today, so the round loop would have to move from
   per-part to per-call and the minus bank be cut from the call's temp file. Risk: the minus-bank grouping changes
   (only below-cut rows should differ, as in test B, but untested).
4. **Patched ssearch36 reading windows from a pipe** (fall back to the stored header when the library is stdin, and
   raise `MAX_UID` from 20 or use short window ids with a lookup table). Gain as in 3, plus no temp files for the first
   round. Cost: a private FASTA36 build to maintain; the minus rounds still need random access. Risk: any other code
   path that seeks the library (e.g. `re_getlib` when the library exceeds `LIB_MEMK`) breaks silently.
5. **ssearch36 `-N` on whole sequences.** Changes results (fixed 150-bp overlap; 2 of 96 and 4 of 251 loci lost, others
   added), still needs pre-cutting because of MAX_BEST, and the length rule and the cut were calibrated on 3-kb windows.
   Without `-N` (150-kb pieces) it is 4x slower. Not recommended.
6. **Another aligner with "identical scores"** (Parasail, SSW, SWIPE): same SW scores are possible, but not the same
   `nsw_malign` secondary-copy recursion, `-z 3` bits or alignment ends; the README tests show other tools lose copies.
   Not a route to identical loci.

## The identity test for option 2 or 3

Rerun step 1 of `therioserver:/home/toki/sine_runs/Eeu/bank11c/run_20261209_175858` (all 10 queries, same sear commit
b9228fc except the change) in a scratch directory, once as today and once with the change, on the same server and
thread count. Compare, per query:
- `gen-*.bed` (accepted loci) and `*.rawhits.tsv` after `sort -V`: must be identical (`cmp`); for option 3 also the
  per-round `plus_to_add_*` hit counts.
- the "cut for ..." lines (same bits, same "windows per part").
Control with a known answer: the same comparison of two runs of the UNCHANGED sear must also be identical (sear has
used fixed-seed shuffles and `-z 3` since 2026-11-21; memory note "SINEderella runs not byte-reproducible" concerns
the later ssearch36 clock-seeded steps, not step 1, but this control proves it for step 1). Cheap pre-test first: the
2.3-Mb contig NW@U@026647136.1 alone, all 10 queries.

STATE (final): done. Source read, tests 1-2 run, server folder `/home/toki/tmp/sear_nopre/` deleted. Nothing changed in
the SINEderella repo; nothing pushed.

**Reviewer note (main session, 2026-12-13):** the remark that sear calls ssearch36 with `-3` ("forward strand only") misreads the command line. In `-g -3`, the `-3` is the value of `-g` (gap extension 3), not the strand flag, and both strands are searched; this was tested on 2026-11-07 (memory sinederella-g3-gap-cost; SINEderella commit 0002153). The 7.3 s split time was measured with the genome probably in the page cache, as the report says.
