---
title: "toga2: Running TOGA2 on 100+ squamate genomes with several squamate references"
type: reference
generated: true
---

> Part of the [toga2](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/toga2/references/scale-squamates.md)

{% raw %}
# Running TOGA2 on 100+ squamate genomes with several squamate references

> Type: mostly `notes` (a plan), each step tied to verified code facts (`942b45c`) or the preprint.
> No squamate reference ships with TOGA2 (`reference_annotation/README.md`: mammals, birds, turtles,
> percomorph fish), and the preprint never mentions squamates.

## Shape of the work

| Unit | Count (R refs, Q queries) | Tool | Reuse |
|---|---|---|---|
| Reference prep | R | `toga2.py prepare-input` | once per reference |
| SpliceAI | Q | `toga2.py spliceai` | once per query, all references |
| Chains | R x Q | make_lastz_chains (or Cactus, see `chains-and-hal.md`) | per pair |
| TOGA2 run | R x Q | `toga2.py run` | per pair |
| Integration | Q | `toga2.py integrate` | per query |

With 3 references and 120 queries: 3 prepare-input, 120 SpliceAI, 360 chain sets, 360 runs, 120 integrates.

## 1. References from NCBI RefSeq GFF3

```
faToTwoBit ref.fna ref.2bit
toga2.py prepare-input --ref_2bit ref.2bit --ref_annot ref_genomic.gff --annot_format gff \
   --prefix <REF> -o <REF>_input [--intronic_cores 8] [--strip_versions]
```
- GFF3 handling (`src/python/modules/gxf.py:8-53`, `input_producer.py:895-960`): transcript features of
  type mRNA / protein_coding / transcript / NMD; IDs stripped of `rna-`, `gene-`, `transcript:`;
  gene name taken from `gene_id`, `gene_name`, `gene`, `Name`, then `ID` (for NCBI this is the `gene=`
  symbol, so `LOC...` for uncharacterised genes); V/D/J/C segments split to the immunoglobulin files.
- Filters (`toga2.py:1465-1600`): hard = non-coding, out-of-frame; soft = internal exon < 3 bp,
  CDS intron < 30 bp, NMD (off by default, `--nmd_filter_level 0`), isoforms < 0.8 of the longest CDS;
  soft filters never remove a whole gene (changelog v2.0.11). Fissions are split into new genes, fusions
  marked (`--remove_fusions/--remove_fissions`).
- intronIC must be installed or profiles/U12 are skipped (`--disable_intron_classification`). The
  help recommends reference-specific CESAR2 profiles for "a distant clade" (`toga2.py:1598-1608`).
- Contig names must match the 2bit (use `--strip_versions` consistently or not at all).
- The preprint's "evolutionarily informed transcript selection" (run TOGA2 vs several queries, drop
  isoforms that are rarely intact) is not a command; the authors skipped it for 4 of 5 fish references
  because distant fish gave more paralogs (preprint l.1626-1629).

Reference choice (notes): span the deep squamate splits you care about, e.g. one lacertid (Podarcis /
Lacerta / Zootoca), one iguanian (Anolis or Sceloporus), one snake (Thamnophis, Python or an elapid),
plus a gekkotan if geckos are in the set. Prefer RefSeq with high BUSCO and chromosome-level assembly.
Check current NCBI RefSeq availability; the list above is from memory.

## 2. SpliceAI per query

`toga2.py spliceai --query_2bit q.2bit -o sai/<q> -s slurm -q <partition> -j 500 --memory_limit 5`
(`toga2.py:1745-1996`). Independent of references and chains; start it first.

## 3. Chains per pair

make_lastz_chains with the preprint parameters (K=2400 L=3000 Y=9400 H=2000, chainCleaner
minBrokenChainScore 75,000; preprint l.1497-1504). Reference = target. Gzip with `.gz` suffix.
Look at the score histogram for each distance class before choosing `-mcs/-minscore`
(default 15000, wiki: do not go below 1000).

## 4. One run per pair

```
toga2.py run --ref_2bit REF.2bit --query_2bit Q.2bit --chain_file REF.Q.chain.gz \
  --ref_annotation REF_input/REF.toga.transcripts.bed -i REF_input/REF.toga.isoforms.tsv \
  -u12 REF_input/REF.toga.U12introns.bed --cesar_profile_dir REF_input/<profiles> \
  -sai sai/Q -scm 3 [-ig] -c slurm -q <partition> --nextflow_config_dir nfconf/ \
  -o runs/REF_vs_Q --project_name REF_vs_Q --ucsc_prefix REFvsQ
```
Parallel steps and sizes (defaults):

| Step | Jobs | Memory per job | Option |
|---|---|---|---|
| preprocessing | 300 | 3 GB (generic) | `-pj`, `nextflow_configs/preprocessing.config` |
| alignment | 500/20/20/10/5 across bins 3/5/7/10/15 GB | bin cap | `-b`, `-jb`, `alignment_<GB>.config` |
| gene trees | 100 | generic | `-oj`, `orthology.config` |
| (legacy features) | 100 | | `-fj` |

(`toga2.py:440, 568, 649-692, 978`; `parallel_jobs_manager.py:24-36`.) Projections estimated >15 GB
are dropped (EXCEEDS_MEMORY) unless `--allow_heavy_jobs` or a larger last bin. Long squamate introns
increase query search spaces; watch EXCEEDS_SPACE/EXCEEDS_MEMORY counts in `rejected_items.tsv`
and raise `-mss`/`-ml`/bins only if many genes are affected.

Nextflow configuration (`nextflow_configs/README.md`): files in `--nextflow_config_dir` named
`preprocessing.config`, `alignment_3.config` ... `alignment_15.config`, `orthology.config`; missing ones
use generated defaults (executor from `-c`, queue `-q`, time `--max_parallel_time` 24 h, cpus 1,
queueSize 1000). Put SLURM account/QoS into `process.clusterOptions` there.

What to parallelise (notes):
- Across pairs, not just within: the head process of each run is mostly single-threaded (setup,
  feature extraction, classification, aggregation, orthology). Run many pairs concurrently.
- Each concurrent run submits its own Nextflow sub-runs with queueSize up to 1000, so 50 concurrent runs
  can flood the scheduler. Lower `executor.queueSize` in the configs, or run each pair inside one SLURM
  allocation with `-c local` (Nextflow local executor on that node's CPUs).
- Gene trees (PRANK + IQ-TREE 5000 UFBoot) are the slowest optional part; `--skip_gene_trees` for
  a first pass, rerun with `--resume_from orthology` later.
- Use `--keep_temporary_files` only for pilots; `tmp/` lives under `$TMPDIR` by default (symlink),
  which must be large and node-shared on clusters (else `--local_tmp`).
- Resume failed batches with `--resume_from alignment -aln_b 3,17` (`toga2.py:401-410`).

## 5. Integrate per query

JSON map, one entry per reference run (`toga2.py:2195-2230` docstring): mandatory `query_bed`
(`query_annotation.bed` or `.with_utrs.bed`) and `exon_meta` (`meta/exon_meta.tsv.gz`); optional
`reference_isoforms`, `protein_file`, `nucleotide_file`, `ucsc_bigbed`, `priority` (else JSON order).
```
toga2.py integrate --ref_data Q.json -o integrated/Q --query_name Q [--chrom_sizes Q.sizes | --skip_ucsc]
```
Logic (`integrate.py:386-407, 727-1186, 1511-1620`): build a same-strand exon-overlap graph of all
projections from all references (orthologs beat paralogs/PP); in each cluster keep projections with
the best status among `-l FI,I,PI,UL`, ties broken by reference priority, then alphabetically; paralogs
and lost orthologs are added iteratively, most novel first, only if some exon has >= 15 bp and >= 30%
sequence not covered by already accepted exons (`-parabs/-parrel`, `-lostabs/-lostrel`, `integrate.py:1572`).
Output includes a support matrix (which reference supports each locus), GTF, and FASTA.

notes: integrated output loses the per-reference orthology_classification; for phylogenomics with
one-reference IDs use per-reference runs (see `io-formats.md`), and use integrate for annotation
completeness.

## Divergence and expected behaviour (notes)

- TOGA1's stated range ~0.6 substitutions per neutral site; the LD model targets >= 1 sps
  (`toga2.py:476-484`). Snake vs lizard, or gecko vs others, can exceed this: expect more PG, more
  one2zero/M, fewer one2one. Mitigate with a closer reference rather than parameter changes.
- Fish evidence in the preprint: more paralog calls at long distance (l.1626-1629).
{% endraw %}
