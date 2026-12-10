---
title: "toga2: Input and output formats"
type: reference
generated: true
---

> Part of the [toga2](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/toga2/references/io-formats.md)

{% raw %}
# Input and output formats

> Type: reference (`942b45c`; wiki Top-level-files, Output-structure, Input-files) + `notes`.

## Inputs to `run`

| Input | Format | Option | Notes |
|---|---|---|---|
| Reference / query genome | 2bit | `--ref_2bit`, `--query_2bit` | |
| Chains | UCSC chain (gz ok) | `--chain_file` | see `chains-and-hal.md` |
| Reference annotation | BED12, coding transcripts; names `transcript#gene` recommended; allowed chars letters, digits, `.`, `-`, `#` (and `:` since 2.0.9) | `--ref_annotation` | out-of-frame/non-coding -> N (`filter_ref_bed.py:194-221`) |
| Isoforms | 2 columns gene<TAB>transcript, **no header** | `-i` or `--no_isoform_file` | without it no GENE rows and every transcript is a gene |
| U12 / non-canonical introns | BED6, name `<id>_<U2|U12>_<donor>-<acceptor>` | `-u12` or `--no_u12_file` | `prepare-input` writes it via intronIC |
| SpliceAI | dir with 4 bigWigs | `-sai` or `--no_spliceai` | |
| CESAR2 profiles | dir of 8 TSVs | `--cesar_profile_dir` | default human profiles in `supply/CESAR2.0/profiles/human` |
| Bundle | one dir | `--input_directory --ref_name --query_name` | layout in wiki |

`prepare-input` outputs (`input_producer.py:84-95`; wiki prepare-input "Output"): `${prefix}.toga.transcripts.bed`,
`${prefix}.toga.isoforms.tsv`, `${prefix}.toga.U12introns.bed`, `${prefix}.toga.genes.bed`,
`${prefix}.sleasy.exons.2bit`, `rejected_items.tsv`, `rename_map.tsv`, `fission_map.tsv`,
`fusion_map.tsv`, plus immunoglobulin/TCR files `toga.immunoglobulins.bed`,
`toga.immunoglobulin_isoforms.tsv`, `toga.immunoglobulin_genes.bed` (V/D/J/C segments are written
there, not to the main BED: `input_producer.py:918-949, 1526-1540`; tags `gxf.py:37-53`).

## Top-level outputs of `run`

| File | Content | Key columns / notes |
|---|---|---|
| `query_annotation.bed` | BED12 of all annotated projections (orthologs incl. L/M, surviving paralogs, `#retro` if `-pp`); col 9 = status color; missing/deleted exons omitted | name `tx#gene#chain[#paralog|#retro]`; fragments `tx#c1,c2$n` |
| `query_annotation.with_utrs.bed`, `query_annotation.gtf.gz` | same with UTRs; GTF via bed2gtf | |
| `query_genes.tsv` / `.bed` | query gene <-> projection; prefixes `lost_`, `missing_`, `paralog_`, `retro_` | |
| `processed_pseudogenes.bed` | BED9 merged PP spans (BED12 with `-pp`) | |
| `orthology_scores.tsv` | transcript, chain, pred (-1 spanning, -2 PP) | |
| `orthology_classification.tsv` | t_gene, t_transcript, q_gene, q_transcript, orthology_class (one2one, one2many, many2one, many2many, one2zero) | header row present |
| `loss_summary.tsv` | level (PROJECTION/TRANSCRIPT/GENE), entry, status | header `level entry status` |
| `inactivating_mutations.tsv` | projection, exon, triplet, ref_codon, chrom, start, end, type, description, is_masked, masking_reason, mut_id | includes masked events |
| `codon_aln.fa.gz` | pairwise ref/query codon alignment per projection, codons space-separated; header `proj | chain | CODON | REFERENCE/QUERY` | |
| `exon_aln.fa.gz` | per-exon pairwise alignments with %id, %BLOSUM, expected locus, INC/EXCL, orthology status | |
| `protein_aln.fa.gz` | pairwise protein alignment | |
| `nucleotide.fa.gz`, `protein.fa.gz` | query CDS / protein per projection; frameshift codons -> X, stops `*` | fragments merged into one record |
| `exon_seqs.2bit` | per-projection exon sequences separated by `n` (input for `sequence-alignment`) | not for direct use |
| `rejected_items.tsv` | level, item, segment, rejection_reason, rej_id, loss_status | |
| `toga.table.gz` | postoga summary by reference gene | |
| `summary.txt` | run summary | |
| `meta/` | `projection_features.tsv`, `transcript_meta.tsv.gz`, `exon_meta.tsv.gz`, `splice_sites.tsv.gz`, `gained_intron_summary.tsv`, `trans_to_chain_classes.tsv`, `loss_summary_extended.tsv`, `memory_requirements.tsv`, ... | needed by `integrate` (exon_meta) and retraining (features) |
| `ucsc_browser_files/` | `${prefix}.bb`, `.decorator.bb`, `.ix`, `.ixx` (prefix default HLTOGAannot, `constants.py:432`) | |

## Using outputs for phylogenomics / selection (notes, grounded in code)

1. Pick genes: `orthology_classification.tsv` rows with `one2one`, then require the query projection
   status FI (strictest) or FI/I from `loss_summary.tsv` PROJECTION rows (or col 9 of
   `query_annotation.bed`). Exclude `#paralog`, `#retro`, fragmented (`$`) projections if you want
   single-locus orthologs.
2. Pairwise sequences: `nucleotide.fa.gz` (CDS) / `protein.fa.gz`; codon-aware pairwise alignment in
   `codon_aln.fa.gz`. Frameshift codons appear as X in protein; remove or mask before codon models.
3. Multi-species alignments: `toga2.py sequence-alignment --input_dirs <file> --transcript_id <tx>`
   reads `orthology_classification.tsv`, `loss_summary.tsv`, `exon_seqs.2bit`, `exon_aln.fa.gz` from many
   runs of the same reference and aligns with PRANK (default), MACSE2, MAGUS or MUSCLE; it treats one2one
   **and many2one** as single-copy (`codon_alignment.py:24-37`; options `toga2.py:2246-2420`:
   `-l` statuses, `--use_one2zeros`, `--phase_split_codons` for codon alignments, `-a macse2`).
   It works per transcript, so loop over transcripts.
4. Across references: runs with different references have different transcript IDs; build
   per-query sets from one reference, or use `integrate` output plus `toga2orthogroups`
   (CAFE5-style gene families) for multi-reference work.
5. For dN/dS, prefer FI over I (I allows mutations in terminal 10%), and check
   `inactivating_mutations.tsv` for masked compensated frameshifts, which alter the reading frame
   locally.
{% endraw %}
