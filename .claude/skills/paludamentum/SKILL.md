---
name: paludamentum
description: Code-level digest of Paludamentum (Gaius-Augustus), the Nextflow gene-prediction pipeline that integrates Tiberius, Vipsania and Drusilla with protein and RNA evidence. Use when running, debugging or explaining its proteins mode, reuse of an existing Tiberius or Vipsania result (--result), Vipsania fine-tuning, the combine_genesets.py selection step (classifier, locus threshold ladder), the sanity filter, or the Slurm/Apptainer cluster config.
---

STATE (2026-12-10): DONE for the proteins-mode focus (docs combined_flow, hpc, parameters, vipsania read; main.nf, subworkflows, modules, combine_genesets.py,
sanity_filter, launcher read). Not read: Drusilla internals, RNA-seq/Iso-Seq flows, ncRNA/FANTASIA/ENA, report code, tests beyond a skim.

# Paludamentum digest

Pinned: https://github.com/Gaius-Augustus/Paludamentum 28d3b30a4a01022e81ab1a0907cbefc8a30fbbcd (2026-12-09, manifest 0.7.1, nextflow.config:11).
Submodules: tiberius 59df0d5b (v2.0.8-9), vipsania 4378c078 (v1.0.2-2), drusilla 4dca206a (v0.1.0-21). Pinned images (conf/base.config:479-519):
evidence 0.2.3, tiberius 2.0.9, vipsania 1.0.2, drusilla 0.3.0, postprocess 0.1.2. Language: Nextflow DSL2 + Python 3 + Perl; license in LICENSE (see repo).
Local clone: C:\work\code_digests\paludamentum\ (all file:line refs are valid there). Upstream is under active change (commits daily): re-pin before reuse.

## What it is
A launcher (`paludamentum`, paludamentum/launcher.py) plus a Nextflow pipeline (main.nf). Runs Tiberius and Vipsania (deep-learning ab initio gene
finders), optionally derives gene sets from RNA-Seq (StringTie, TD2, Drusilla), aligns proteins (miniprot, DIAMOND), and `bin/combine_genesets.py`
picks, per locus, the best candidate by a gradient-boosted-tree probability. Final output is always `<outdir>/paludamentum.gff3`.

## Modes (main.nf:72-74, launcher.py:704-721)
| mode | inputs | gene finders | selection model |
| --- | --- | --- | --- |
| rnaseq/isoseq/mixed | proteins + reads | both (or Vipsania only) | combiner_classifier_v1 (0.25/0.25) |
| proteins | proteins, no reads | both, mandatory | combiner_classifier_protonly_v1 (0.20/0.30, 41 features) |
| abinitio | none | one, or both combined | classifier_abinitio (0.30/0.25) |

## Proteins mode in 8 lines (full trace: references/proteins-mode-trace.md)
1. Tiberius: reuse `tiberius.result` or run chunks (genefinder.nf:66-109). 2. Proteins from it (cap 10 isoforms). 3. miniprot on the whole genome + miniprothint.
4. Vipsania ALWAYS runs, fine-tuned on the whole genome by default, one GPU task (hc_combined.nf:138, genefinder.nf:77-83, base.config:69).
5. DIAMOND of both protein sets against the DB. 6. combine_genesets.py twice (threshold ladder, then chosen threshold). 7. Sanity filter.
8. Final gff3/gtf/proteins/cds. No UTRs, no ORF callers, no coverage.

## Existing predictions (`--result`)
GFF3/GTF of tiberius.py or `intermediate/tiberius_ab_initio.gff3`; same sequence names as the genome FASTA (README:394-398); renamed and merged
(bin/merge_annotations.py). Use a params file `tiberius: {result: ...}`; `--tiberius_result` in the README is not a launcher option I could find, and
`--result` goes to the gene finder chosen by the launcher (launcher.py:465-466, 502-509). A reused Tiberius result does not stop Vipsania.

## Vipsania (references/squamate-test-notes.md A2-A5)
Fine-tuning: 10 epochs, lr 1e-4, effective batch 64, repeat filter 0.25 for genomes >= 1 Gb (vipsania cli/annotate.py:86-88,168-171). Soft-masking is read as
repeat track. Model download runs on the submitting host. Docs claim 4 h on an A100 for insect genomes (docs/vipsania.md:89).

## Selection step (bin/combine_genesets.py)
Candidates = unique CDS structures (stop included), tool sets recorded; features from DIAMOND, miniprot, protein hints; classifier P; per locus primary if
P >= t_locus, isoforms if P >= t_iso; candidates sharing no CDS base become own genes (split_loci). A locus below the threshold is dropped. Threshold ladder
(default on) may lower t_locus below 0.20 using intron precision against miniprot hints. DIAMOND taxon = subject id up to first `_` (line 410): RefSeq `XP_`
ids give one taxon (references/squamate-test-notes.md B4).

## Sanity filter (bin/sanity_filter_gff3.py)
Removes no_cds, cds_length_mod3, cds_structure, cds_outside_exon, internal_stop; extends a missing stop by 3 bp when the next codon is a stop; keeps `no_stop`
(3' partial) and non-ATG starts. Final CDS includes the stop. Writes qc/sanity_filter.tsv.

## Cluster config (references/hpc-config.md)
`--nf_config slurm_generic` or a copy of conf/user_hpc_template.config. Must set: queue, gpu label (queue, clusterOptions, --nv), time limits (slurm_generic
default is 8 h, 4 CPUs), singularity cacheDir on shared storage, work dir, and a host with internet for the `download`/`local_only` tasks.

## Files
- references/squamate-test-notes.md: answers to the 5 common + tool-specific questions with file:line, VERIFIED/UNVERIFIED.
- references/proteins-mode-trace.md: numbered trace launcher -> Nextflow -> combine_genesets.py.
- references/hpc-config.md: what the shipped configs set, what a site config must set, suggested overrides.

## Open questions (UNVERIFIED)
- Vipsania runtime and memory on 1.4-2.3 Gb vertebrate genomes with 2,341/9,341 pieces; whether `--delta` is needed for many small sequences.
- Whether Tiberius 2.1.0 output keeps the stop inside CDS (Paludamentum's check was on an Oct 2026 image).
- Which memory wins for RUN_VIPSANIA when a site config sets `withLabel: gpu` memory and base.config sets `bigmem` (use withName to be safe).
- Whether the `dmd_n_taxa` degradation with `XP_` ids lowers accuracy; not measured.
- No toy run was made (no server access in this task).

## Change log
- 2026-12-10: first digest, upstream 28d3b30a.
