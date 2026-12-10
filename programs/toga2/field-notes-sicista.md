---
title: "toga2: Field notes from the Sicista run (betulina -> trizona, TOGA2 v2.0.10a)"
type: reference
generated: true
---

> Part of the [toga2](../) digest · [source](https://github.com/Toki-bio/knowlege/blob/main/.claude/skills/toga2/references/field-notes-sicista.md)

{% raw %}
# Field notes from the Sicista run (betulina -> trizona, TOGA2 v2.0.10a)

> Type: notes (practical lessons) with a verification table against TOGA2 `942b45c` (v2.0.12).
> Source: the user's repo `Toki-bio/gene_ortho_flanks` at commit `f86e88f` (2026-12-02):
> `README.md`, `docs/STATUS_2026-11-04.md`, `dev/*.sh`, `gof.py`.

## The run

- TOGA2 v2.0.10a on therioserver, output `/home/toki/toga2/b2t/full/toga_out/` (`README.md:13-15`).
- Reference = *S. betulina* hifiasm primary; reference annotation = intact betulina projections from
  Hiller's TOGA2 run vs hg38 (`sbe_ref_annotation.bed`); query = *S. trizona* (`README.md:13-15`).
- Gene level (loss_summary.tsv): FI 13,002, I 1,422, PI 975, UL 369, L 112, M 574, N 1,247, PG 42;
  orthology: one2one 15,158, one2zero 1,975, many2one 309, many2many 193, one2many 108 (`README.md:16-19`).
- How outputs were parsed (`dev/b2t_counts.sh`, `dev/n_reasons.sh`, `gof.py:66-97`): GENE rows of
  `loss_summary.tsv` (col1 level, col2 entry, col3 status); `orthology_classification.tsv` col5 class,
  skipping the header; `query_annotation.bed` name -> coordinates; transcript of a projection =
  first two `#` fields; `rejected_items.tsv` col5 rej_id, col6 status. These match the v2.0.12 formats
  (wiki Top-level-files; `constants.py:471-510`).

## Verification of the v2.0.10 status notes against v2.0.12

| Claim (README.md:46-57) | v2.0.12 code | Verdict |
|---|---|---|
| N is the lowest rank (-1) | `cesar_wrapper_constants.py:368-370` | holds |
| N = reference transcript rejected at setup: OUT_OF_FRAME ("input_producer.py ~l.839") or ILLEGAL_NAME | `run` setup rejects via `filter_ref_bed.py:156` (ILLEGAL_NAME) and `:219-221` (OUT_OF_FRAME); templates `constants.py:477, 482`, status N. In prepare-input the frame check moved to `input_producer.py:1149` (file grew in 2.0.11) | holds; line moved |
| N says nothing about the query; not deletion candidates | N is also given to CHAIN_LIMIT_EXCEEDED, CHIMERIC, HEAVY, REDUNDANT projections and to genes whose transcripts all failed (`constants.py:489-503`; wiki) | holds for setup N; other N exist |
| M at transcript level = NO_PROJ or ALL_ORTHS_DISCARDED | NO_PROJ -> M (`constants.py:486`; `classify_chains.py:482-495`). ALL_ORTHS_DISCARDED carries the best status of the transcript's projections, M only when none (`initial_orthology_resolver.py:1248-1256`; `constants.py:506`). Other M reasons: CHROM_UNALIGNED, TRANSCRIPT_UNALIGNED, ZERO_ORTHOLOGY, NO_CHAINS, MULTIPLE_ORTHOLOGY, PPGENE_ONLY, ALL_PARALOGS_REDUNDANT | partly: ALL_ORTHS_DISCARDED is not always M |
| L projections with NO_EXONS_ALIGNED: chain exists, no exon aligned | status is L unless the query search space holds an N run >= 10 (then M); for partially unaligned groups a >40%-of-CDS exon decides (`cesar_preprocess.py:1455-1485, 2120-2137`; `constants.py:492`) | holds, with the gap rule |

## What changed between 2.0.10 and 2.0.12 (`assets/changelog/changelog.md:1-27`)

- 2.0.12: CESAR2 memory formula follows CESAR2 commit b56c4c5 (`cesar_wrapper_executables.py:3154-3175`);
  bin assignment of jobs may differ from 2.0.10.
- 2.0.11 prepare-input: illegal names renamed (`rename_map.tsv`) instead of discarded; hard vs soft
  transcript filters (soft never remove a whole gene); gene-model fission split, fusion marking; GENCODE
  GTF/GFF3 support, stop-codon handling; gene suffixes added by default; defaults
  `--min_internal_exon_length 3`, `--min_intron_length 30`.
- 2.0.11 run: `conservation_summary.py` rewritten as a class; `filter_loss_file.py` fixed ortholog/paralog
  status conflation with `--annotate_paralogs`; UCSC index fix.
- So a rerun with 2.0.12 should give the same projection statuses apart from memory binning, but the N
  counts change if the reference is passed through 2.0.11+ `prepare-input` (renaming instead of N).

## Practical lessons (gene_ortho_flanks results)

1. Most L/M calls were not deletions. Of 686 gene-level L+M: no confirmed deletion at first
   (`README.md:76-81`); with three flank scales, non-IG/TR genes gave 9 deletion calls, 2 conflicts and
   133 assembly_gap; 305 were IG/TR V/D/J segments in IGH/IGK arrays (`README.md:83-86, 108-109`).
   At 1 kb flanks 185 of 381 non-IG/TR genes were "present" (`README.md:83-84`; the coordinator's
   figure 182 is not in this commit).
2. Assembly gaps: trizona has 731 N runs, all 100 or 200 N (Hi-C scaffolding joins)
   (`README.md:114-115`). Genes next to them look lost or missing. TOGA2 marks M only when the gap
   is inside the search space of an unaligned projection (>= 10 N); otherwise L is possible.
   Two early "empty sites" (EPS8L1, TMED4) were gap artefacts (`README.md:76-81`).
3. Real losses after read-level checks: homozygous OR7D4, CYP3A43+CYP3A5, OR5B2, OR7E24, SCGB1D1/D2,
   12 IGKV; heterozygous TMEM114 and SMCO1 (`docs/STATUS_2026-11-04.md` section 4). Tandem families
   (OR, CYP3A, SCGB, IG) dominate.
4. Gene loss needs both haplotypes: TMEM114 lost a 63.6 kb segment on hap1 only; intact on hap2 and in
   betulina (`STATUS` sections 2, 12). A TOGA2 run on one (primary) haplotype cannot tell.
5. Using TOGA2 projections as the new reference annotation: N = 1,247 genes, from 3,065 OUT_OF_FRAME
   and 202 ILLEGAL_NAME transcripts (`README.md:48-51`). Projections with frameshifts or `#`-suffixed names
   fail the reference filters. Filter to FI/I and run `prepare-input` first.
6. Reported by the coordinator but not documented at `f86e88f` (unverified): homopolymer frameshifts in
   CycloneSEQ-based assemblies inflated UL/L (the repo has a homopolymer tract check in
   `wgs/illumina_day1/`, built on Hiller's `query_annotation.bed`, but no UL/L count); a TOGA2 rerun
   crashed on 9 Oct (no log in the repo).
7. A flank-based check (gof.py) is a useful complement at close distances: neighbours with one2one
   FI/I orthologs define the expected interval; N runs between anchors mean "assembly gap", not loss
   (`README.md:21-44, 94-97`).
{% endraw %}
