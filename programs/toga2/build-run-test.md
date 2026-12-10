---
title: "toga2: Build, run, test"
type: reference
generated: true
---

> Part of the [toga2](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/toga2/references/build-run-test.md)

{% raw %}
# Build, run, test

> Type: reference (`942b45c`). Nothing was built or executed for this digest (source treated as
> untrusted); commands are from README/Makefile.

## Build

```sh
git clone --recurse-submodules https://github.com/hillerlab/TOGA2   # submodules: CESAR2.0, postoga, bed2gtf, toga2kbpython
cd TOGA2
python3 -m venv toga2 && . toga2/bin/activate        # Python >= 3.13 (README)
make
```
`make` = chmod, install (UCSC binaries wget into `bin/`, `pip install -r assets/requirements/requirements.txt`
globally into the active env, third-party via `check_dependencies.py install_third_party`, postoga via
maturin), check (bash shell, essentials, managers), build C (`bin/chain_filter_by_id`, two `.so`),
CESAR2.0, Cython, Rust (`src/rust`, `bed2gtf`), and train models (`Makefile:1-103`).
Not installed: Nextflow, Cargo (README). Alternatives: `conda env create -f assets/venv/conda.yaml`;
Apptainer `supply/containers/apptainer.def` (no batch executor inside; `apptainer_slurm.def` example).

Needed in PATH for full runs: CESAR2 (built), intronIC (prepare-input), PRANK and IQ-TREE2 (gene trees,
`constants.py:16-26`), Nextflow, optionally mailx.

## Test

`toga2.py test [-o DIR]` runs `supply/project_args.tsv` (hg38 -> mm10 toy: `test_input/`; note
`min_chain_score 5000`, no isoforms/U12/SpliceAI). Results in `TOGA2/sample_output` by default.

## Resume / partial runs

- `--halt_at <step>` and `--resume_from <step>`; steps in `constants.py:122-137`.
- `--selected_preprocessing_batches/-prep_b`, `--selected_alignment_batches/-aln_b` rerun listed batches.
- `--ignore_crashed_parallel_batches` continues and records failures in `logs/failed_batches_*.tsv`.
- `merge` mode combines complementary results for the same pair (`toga2.py:1998-2018`).
- `from-config --config_file args.yaml [--override k=v]` reruns from a saved `project_args` file; its
  defaults come from `src/python/modules/defaults.py`, not the CLI (see pitfalls).

## Debugging tips

- `--debug` (implies `-v`), `--keep_temporary_files`, `--keep_nextflow_log`.
- Logs: `logs/TOGA2_<run_id>.log`; Nextflow logs under `nextflow/`.
- Why a gene is missing: `rejected_items.tsv` (reason + status) and `meta/trans_to_chain_classes.tsv`,
  `orthology_scores.tsv` for classifier probabilities; `meta/memory_requirements.tsv` for heavy jobs.
- Model load failure = XGBoost/joblib version drift: rerun `python3 src/python/train_model.py`.
{% endraw %}
