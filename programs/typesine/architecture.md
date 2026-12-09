---
title: "typesine: Architecture (commit 39af1f6f0f60dcccd629892f1dfb4714989ada91)"
type: reference
generated: true
---

> Part of the [typesine](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/typesine/references/architecture.md)

{% raw %}
# Architecture (commit 39af1f6f0f60dcccd629892f1dfb4714989ada91)

Repo layout (`git ls-files`): `typesine` (launcher script, 15 lines), `typesine_modules/{cli,preprocessing,reference_rip_finder,denovo_rip_finder,denovo_rip_refinder,result_merger,pipeline_utils}.py` (2269 lines total), `setup.py`, `conda/meta.yaml`, `requirements.txt`, `README.md`, `workflow.png`. No tests, no example data.

| Module | Role |
|---|---|
| `cli.py` | argparse subcommands `index ref denovo refind merge` (`:282-355`); checks `bwa-mem2 samtools bedtools` exist (`:24-26`, `pipeline_utils.py:258`) |
| `preprocessing.py` | `typesine index`: builds all derived FASTAs + bwa-mem2 indexes in `--index-dir` (`prepare_pipeline_inputs`, `:205-283`); compatibility check by basenames only (`:72-106`) |
| `reference_rip_finder.py` | mode `ref` (genotype annotated loci) |
| `denovo_rip_finder.py` | mode `denovo` (discover non-reference loci in one sample) |
| `denovo_rip_refinder.py` | mode `refind` (absence evidence at candidate loci; `--build-index`) |
| `result_merger.py` | mode `merge` (pandas + bedtools tables) |
| `pipeline_utils.py` | `run_cmd` (shell=True, stdout to DEVNULL, `:69-97`), CIGAR parsing (`:148-255`), overlap helpers (`:290-310`) |

Everything is shell pipelines glued by Python; all work is done by `subprocess.run(cmd, shell=True)` (`pipeline_utils.py:78-84`). Failures: any nonzero exit of a pipeline kills the run, BUT a shell pipeline `a | b | c` returns only the last command's status (no `pipefail`), so failure of bwa-mem2 inside a pipe is silent (`interpretation`, standard shell behaviour; `2> /dev/null` on every bwa-mem2 call hides its errors, e.g. `denovo_rip_finder.py:60`).

## Index files written by `typesine index` (prefix = BED basename without extension)

| File | Content | Source line |
|---|---|---|
| `<p>.index` | BED sorted, `bedtools merge -s -c 4,5,6 -o distinct`, col5 = running index NR, col7 = `chr:start-end(strand)` | `preprocessing.py:219` |
| `<p>.ups(.fa)` | 30 bp upstream of each TE (strand-aware), only if >=30 bp available | `:229` |
| `<p>.seed(.fa)`, `<p>.seed.rmdup.fa` | first 30 bp of each TE (flank of ups); seeds = exact 30-mers with count > 100 | `:234` |
| `<p>.joined(.fa)` | 30 bp upstream + first 30 bp of TE (60 bp) | `:239` |
| `<p>.downs(.fa)` | 100 bp downstream of each TE | `:244` |
| `.0123 .amb .ann .bwt.2bit.64 .pac` | bwa-mem2 indexes of ups, joined, downs, seed.rmdup, and the reference | `:249-262`, `:272-280` |

Note `build_all_indexes` calls `prepare_pipeline_inputs("2", ...)` (`:288`): ups/joined/downs and the reference are all indexed regardless.

Compatibility check (`:72-106`) compares only file basenames recorded in `typesine.index.meta.json`; same-named but different files pass silently.
{% endraw %}
