---
title: "trf: Build, run, test, profile"
type: reference
generated: true
---

> Part of the [trf](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/trf/references/build-run-test.md)

{% raw %}
# Build, run, test, profile

> Type: reference. Commands as run on therioserver 2026-12-10 (gcc 15.2.0).

## Build from source (single translation unit)

```bash
git clone https://github.com/Benson-Genomics-Lab/TRF.git   # pinned digest: 355c1f9
cd TRF/src
gcc -O2 -o trf trf.c -lm                       # plain build
gcc -O2 -fno-inline -pg -o trf_pg trf.c -lm    # gprof build: call counts per function
```
The autotools route (`./configure && make`) gives the same program plus `-fno-align-*` flags.

## Issue #37 patch (long-array re-alignment fix)

Bundle: http://www.repeatmasker.org/~rhubley/TRF-report-long-array-v2.tar.gz (v1 URL returned HTML on
2026-12-10). Contains `patch/trf-long-array-distanceseen.patch` (for v4.09.1 and `master`) and
`patch/trf-4.10.0-rc.2-long-array-distanceseen.patch`, the 40/45/59.7 kb *D. immigrans* test sequences,
`repro.sh`. On a Linux checkout:
```bash
patch -p1 < trf-long-array-distanceseen.patch    # from the repo root; hunks apply with offsets 10/18
cd src && gcc -O2 -o trf_patched trf.c -lm
```
On sources copied from Windows, strip `\r` first or every hunk fails.

## Run

`trf <fasta> 2 5 7 80 10 50 2000 -h -ngs > out.dat` (satpipe). `-h` no HTML; `-ngs` everything to stdout.
Wrap every call in `timeout`; the CLsat runs used 600-900 s per piece.

## Test sequences with a known answer (used for the digest)

- Pure `(TTAGGG)n` of 2-128 kb between 5 kb random flanks (`mkseq.awk`), and 1 % substituted:
  answer = one record, period 6, copies = L/6.
- *D. immigrans* 40 kb and 45 kb (from the #37 bundle): stock slow past ~40.3 kb, patched fast.
- Real windows of Darevskia scaffold JAWDKN010000003.1 (the `unp` 85.8 Mb scaffold,
  `therioserver:/home/toki/satpipe_darevskia/run/large/unp/JAWDKN010000003.1/scaf.fa`).
All scripts and outputs: `therioserver:/home/toki/tmp/trf_study/` (`run_one.sh`, `test2.sh`,
`test3.sh`, `test4.sh`, `results_conda.tsv`, `results2.tsv`, `results3.tsv`, `gprof_results.txt`).

## Profile a stall

gprof call counts of `narrowbandwrap` / `newwrap` = number of alignment launches; compare stock and
patched on the same input (`test4.sh`). `gmon.out` is written only on normal exit, so profile a window
that finishes.
{% endraw %}
