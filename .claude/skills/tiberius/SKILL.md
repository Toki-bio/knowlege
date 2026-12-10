---
name: tiberius
description: Digest of Tiberius 2.1.0 (Gaius-Augustus/Tiberius, commit 58f0e28), the deep-learning ab initio gene finder (CNN + BiLSTM + HMM) and its bricks2marble 0.2.0 core. Use when running Tiberius on contigs or whole genomes, explaining its GTF, its chunk stitching, the "Removed N genes by postprocessing" filters, partial genes at contig ends, soft-masking behaviour, batch size and GPU memory, or diagnosing a failed or low-recall run.
---
STATE: done (first pass, 2026-12-10). Read: README, tiberius.py, main.py, tiberius_args.py, eval_model_class.py (predict/repredict/NSS), spliced_stop.py, vertebrates.yaml, Dockerfile; bricks2marble io/fasta.py, io/util.py, tools/annotate.py, tools/post.py, struct/annotation.py (GTF), tf/hmm/tools.py (start dist). NOT read: hidten wheel, training code, ClaMSA, other clade configs.

# Tiberius digest

- Repo https://github.com/Gaius-Augustus/Tiberius, SHA 58f0e287181c7652b9b77ab62dc4ee8d7a2ff9bf (2026-12-07) = tag v2.1.0 = main HEAD; Python, TensorFlow/Keras 3; license: see LICENSE.
- Core lives in two PyPI libraries: bricks2marble 0.2.0 (FASTA/GTF I/O, chunking, stitching, region->gene, filters; clone C:\work\code_digests\bricks2marble, SHA 5bcf14d9, tag v0.2.0) and hidten 1.0.0 (differentiable HMM, not read). This repo = launcher, model, training, configs.
- Evidence pipeline moved to Paludamentum (tiberius.py:31-57 rejects old flags such as --proteins, --nf_config).
- Local clone: C:\work\code_digests\tiberius

## What it does (one paragraph)
`tiberius.py` (launcher, tiberius.py:376-394) resolves the model YAML (model_cfg/<name>.yaml), optionally runs itself inside the Singularity image tiberius_<pyproject version>.sif (tiberius.py:24-26,247-296), then `tiberius/main.py:run_tiberius` (main.py:410-593) builds `PredictionGTF` (eval_model_class.py) and calls `b2m.tools.annotate.annotate_genome` (B tools/annotate.py:530). Per group of sequences: chunk to T=seq_len, LSTM probabilities, Viterbi HMM decode both strands, re-decode chunk borders, spliced-stop repair, make gene models, postprocess, append to GTF.

## Reading map
| need | file |
|---|---|
| answers for the squamate Monsoon test (all 5 question groups, file:line) | references/squamate-test-notes.md |
| key defaults / flags / model YAML fields | references/parameters.md |

## Key facts (details and file:line in references)
1. Lowercase ignored with `vertebrates` (softmasking False -> repeat channel omitted).
2. Sequences < 1000 nt silently dropped; sequences grouped longest first; chunks padded with N.
3. Genes running off a sequence end are dropped (no partial genes) - hurts cut genomes.
4. Stop codon is inside the last CDS (+ separate stop_codon line); one isoform per gene; ids g1, g1_t1.
5. Postprocess removes: CDS < 200 nt; in-frame stops. Nothing else; no scores in output.
6. Chunk borders: mismatch -> re-decode window -> merge; failed merge deletes the crossing gene.
7. No resume; output must not exist; progress is in `<out stem>.log`, not stderr.
8. `--batch_size` only changes speed/GPU memory (chunks per batch).

## Open / unverified
See bottom of references/squamate-test-notes.md.
