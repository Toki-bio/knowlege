---
name: galba2
description: Digest of GALBA2 v0.9.2-beta (Gaius-Augustus/GALBA2), Snakemake protein-to-genome gene prediction with miniprot + AUGUSTUS. Use when running, tuning or judging GALBA2 on genomes or contig pieces.
---
STATE: done 2026-12-10. Pinned e3eea898e3555032943e7b83e6d1e76f445033bd, tag v0.9.2-beta. No real run done; static read only.

Language: Snakemake + Bash + Python + Perl (AUGUSTUS). Licence: UNVERIFIED (not checked).

## Map
- references/squamate-test-notes.md: all answers with file:line and VERIFIED/UNVERIFIED (read first).
- references/control-flow.md: rule chain.
- references/containers-and-helpers.md: which container holds which script, what was not read.

## Facts that matter for the squamate test
- Practical target output/<sample>/galba.gtf; default target also needs BUSCO and compleasm.
- min_contig is parsed but never used.
- collect_results deletes intermediates unless no_cleanup=1.
- Final CDS excludes the stop codon (separate stop_codon row); add it before scoring against RefSeq CDS.
- A gene is dropped if any transcript has an in-frame stop.
- DIAMOND filter keeps a transcript with any one hit.
- Chunk jobs failing in AUGUSTUS are silent; only zero genes aborts.
- Per-contig jobs grep the whole hints file by prefix: costly with 9,341 pieces.
- optimize_augustus uses only --cpus=K_FOLD; skip_optimize_augustus still does a second split.
- Soft-masking on; miniprot ignores case.
- --cores < cpus_per_task caps Slurm jobs too.

## Open
- normalize_gtf.py:192-199 drops CDS not inside an exon line; AUGUSTUS --UTR=off prints none (gene.cc:2166). My execution on AUGUSTUS expected output gave 0 genes, yet release notes claim ~257 on the toy. Unresolved: run the toy and read normalize_cds.log.

## Change log
- 2026-12-10 first digest.
