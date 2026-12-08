---
title: Showing a second genome assembly aligned to a reference, in a genome viewer, next to reads
type: literature-digest
---

> Type: literature digest. Compiled 2026-12-08 from tool documentation and papers fetched off the live pages by two research agents (every quote names its URL and section); I re-opened the PAF column spec and the minimap2 command lines myself, the other quotes are agent-fetched and not re-checked by me. Read in full: IGV desktop docs (fetched live + full-text of the igv-docs GitHub repo), JBrowse 2 docs pages quoted, minimap2 README/man page, PAF spec, LASTZ docs, MUMmer 4 manual (+nucmer README), UCSC hgTracksHelp, Ribbon paper abstract (Bioinformatics 2021) + repo docs, pafr README (+CRAN removal), Assemblytics README, D-GENIES site. Not opened: the bioRxiv Ribbon HTML (403), the old UCSC GoldenPath MAF help page (404), the IGV alt-alleles design page (404; also no captures in Wayback Machine or Common Crawl), GATK alternate-contig help (403), Spacewalk, "Y-scope" (its site is a log-compression company; no genomics viewer found).
> Use when the topic is: comparing two genome assemblies by looking at reads, a second reference in a read viewer, assembly-to-assembly alignment as a track, PAF/MAF/delta as viewer input, ViewAlign Reads-mode design.

# A second assembly in the viewer: what the tools actually do

**Short answer.** The common read browsers cannot show two assemblies at once: IGV's reference is the single coordinate system and loading another genome clears the session. One mainstream tool does it: JBrowse 2, whose SyntenyTrack takes an assembly-to-assembly alignment file (PAF, MUMmer delta, UCSC chain) and can draw the second assembly's aligned blocks directly on the reference axis, stacked and colored like reads. Ribbon is the third geometry: the query gets its own axis, the reference chromosomes are drawn as lanes below it. The alignment files carry base-level differences only if the aligner is asked to: minimap2 needs `-c --cs` (or `cg`) for CIGAR/difference strings; MUMmer's delta holds no substitutions at all without show-snps.

Read with the ViewAlign design in mind: a second *Bipes*/*Xenodermus* hifiasm assembly, shown where it aligns to the primary, under the same HiFi reads.

## 1. IGV desktop: one reference, nothing else

Docs https://igv.org/doc/desktop/UserGuide/reference_genome/ ("Loading a reference genome"):

> "IGV requires a reference genome. It serves as the "coordinate system" for displaying the tracks."

> "When you switch to a different reference genome, IGV will clear the current session."

> "Your selected genome will replace the reference genome in the main IGV window."

Multi-locus view (https://igv.org/doc/desktop/UserGuide/navigation/, "Viewing multiple regions"):

> "By default, IGV displays one contiguous genomic region, but multiple regions can also be displayed side-by-side in split panels. All the panels in this multi-locus view display the same set of tracks."

The panels are loci of the same reference; there is no mapping between different assemblies (verified against a clone of the igvteam/igv-docs repo; text identical to the live pages).

The much-repeated claim that IGV grey-shades ALT contigs and "equivalent" alternate regions could not be verified today: the design page (igv.org/doc/desktop/user-guide/design/alt-alleles/) returns 404, no Wayback Machine or Common Crawl captures of it exist, the current igv-docs repo contains no such page, and grep of the IGV Java sources finds no ALT/equivalent rendering. hg38's chromosome sizes shipped with IGV do hold 261 `chr..._alt` entries (e.g. `chr1_KI270762v1_alt 354444`), so the sequences are loadable — but nothing documented distinguishes them visually. Do not cite IGV behaviour here without checking again later.

## 2. JBrowse 2: the closest existing analog

Docs: https://jbrowse.org/jb2/docs/config_guides/synteny_track/ and user guides under the same site.

A SyntenyTrack is a pairwise alignment file between two named assemblies:

> "A SyntenyTrack pairs two assemblies from an alignment file and draws in both the dotplot and linear synteny views."

Adapters accept PAF, PIF ("JBrowse's indexed PAF, made with `jbrowse make-pif`, so the browser fetches only the visible region"), MUMmer delta, UCSC chain (lastz/liftOver), MashMap, BLAST tabular, MCScan anchors. "Every adapter except the two indexed PAF adapters reads the whole file into memory."

The three geometries, and which one matches "assembly as a track on the reference axis":

1. **LGVSyntenyDisplay** — the second assembly drawn directly on the reference axis, in a plain linear genome view (https://jbrowse.org/jb2/docs/config/lgvsyntenydisplay/):

   > "Draws a SyntenyTrack's alignments in a linear genome view, stacked and colored the way an alignments display draws reads. It has the alignments display's bands and settings but the junctions band, the junction filter fields, pileup.bases and modifications: a synteny block has no introns, basecaller tags or qualities."

2. **Linear synteny view** — two stacked genome panels with ribbons (https://jbrowse.org/jb2/docs/user_guides/linear_synteny_view/):

   > "The linear synteny view stacks two genomes, one above the other, and draws their alignments as ribbons connecting matching regions."

   > "Forward-strand alignments are drawn in one color and inverted alignments in another, so a ribbon that twists or crosses marks an inversion or rearrangement."

   Read tracks can sit next to the ribbons on either panel ("add tracks (genes, alignments, coverage) to either side from its track selector"), and the panels can be locked through the alignment:

   > "Follow in the header keeps the other panels on whatever aligns to one anchor panel, re-resolved through the alignment as you move, so the ribbons stay near-vertical however far you pan. It suits two haplotypes or two assemblies of the same genome."

3. **Dotplot** as the whole-genome index (https://jbrowse.org/jb2/docs/user_guides/dotplot_view/): "The dotplot view plots alignments between two genome assemblies (or a read against a reference)", with box-select → open a linear synteny view of that region.

There is also a multi-lane form (https://jbrowse.org/jb2/docs/user_guides/multiway_synteny_display/): "The multi-way synteny display stacks several genomes under a linear genome view, one lane per genome", where "The display fits each lane to the stretch the alignment matches to the anchor's window".

The order trap (the page marks it firmly):

> "assemblyNames is [query, target], the reverse of the order minimap2 takes its inputs."

Base-level detail needs the aligner's help: "Hover a ribbon for the alignment's coordinates on both genomes and, when zoomed in, the CIGAR operation under the cursor", but "No CIGAR, no matching region" — "those menu items are absent for a PAF made without `minimap2 -c`". Identity coloring "needs the `=`/`X` CIGAR that `minimap2 --eqx` writes".

## 3. Ribbon: the inverse geometry

Paper: Nattestad & Schatz, Ribbon (Bioinformatics 2021, [doi:10.1093/bioinformatics/btaa680](https://doi.org/10.1093/bioinformatics/btaa680); abstract via PubMed 32766814):

> "Ribbon is an alignment visualization tool that shows how alignments are positioned within both the reference and read contexts, giving an intuitive view that enables a better understanding of structural variants and the read evidence supporting them."

> "Ribbon was born out of a need to curate complex structural variant calls and determine whether each was well supported by long-read evidence, and it uses the same intuitive visualization method to shed light on contig alignments from genome-to-genome comparisons."

Repo https://github.com/MariaNattestad/Ribbon: whole genomes can be the query (v1 examples menu: "hg19 against GRCh38 (2MB)", "Gorilla against GRCh38 (12MB)"); the genome-to-genome input is MUMmer's tabular coordinates ("The coordinates must be the same as MUMmer's show-coords -lTH. This means 11 tab-separated columns without a header"); "Multiple bams are only supported when loading them by URL". In Ribbon the query (read, contig or assembly) keeps its own horizontal axis; the reference chromosomes are drawn as lanes below, with the alignments as connecting curves. It does not draw the second assembly on the reference's coordinate axis.

## 4. Alignment files: what each can actually carry

**PAF** (spec: https://github.com/lh3/miniasm/blob/master/PAF.md; "PAF is a text format describing the approximate mapping positions between two set of sequences"): 12 fixed columns — "Query sequence name", "Query sequence length", "Query start (0-based; BED-like; closed)", "Query end (0-based; BED-like; open)", "Relative strand: "+" or "-"", "Target sequence name", "Target sequence length", "Target start on original strand (0-based)", "Target end on original strand (0-based)", "Number of residue matches", "Alignment block length", "Mapping quality (0-255; 255 for missing)"; then "SAM-like typed key-value pairs" as tags.

minimap2 README (https://github.com/lh3/minimap2, "Full genome/assembly alignment"):

> `minimap2 -ax asm5 ref.fa asm.fa > aln.sam       # assembly to assembly/ref alignment`

> `minimap2 -cx asm5 asm1.fa asm2.fa > aln.paf             # intra-species asm-to-asm alignment`

> "For cross-species full-genome alignment, the scoring system needs to be tuned according to the sequence divergence."

so **query = second assembly, target = reference** when running `minimap2 A.fa B.fa`. Presets asm5 / asm10 / asm20 are for about 0.1 % / 1 % / several % divergence (man page https://lh3.github.io/minimap2/minimap2.html; no `asm1` exists). Useful tags (man page tag table): `cs` "Difference string" (long form even writes B's actual bases; `:` identical runs, `*` substitution, `+` insertion to the reference, `-` deletion from the reference), `cg` "CIGAR string (only in PAF)", `tp` "Type of aln: P/primary, S/secondary and I,i/inversion", `dv`/`de` divergence estimates. Absent sequence has no records at all — it is only the uncovered part of the axis. Whole-genome SAM/BAM of contigs is possible but "BAM does not work with CIGAR strings with >65535 operations (SAM and CRAM work)." (minimap2 README).

**LASTZ MAF** (docs https://lastz.github.io/lastz/; run e.g. `lastz ref.fa query.fa --notransition --step=20 --nogapped --format=maf`): base-level pairwise blocks; "The MAF files produced by LASTZ have exactly two sequences per block: the first row always comes from the target sequence, and the second from the query." Each `s` line: src, zero-based start, size, strand (`+`/`-`), srcSize (UCSC spec https://genome.ucsc.edu/FAQ/FAQformat.html#format5). Unaligned sequence again makes no record.

**MUMmer/nucmer** (manual https://mummer4.github.io/manual/manual.html; nucmer README https://github.com/mummer4/mummer): delta = block headers (1-based inclusive; reverse strand reads start>end) plus signed distances to the next indel only — substitutions are not in the file; `show-snps` derives them, `show-coords` gives the tabular form Ribbon takes, `show-diff` classifies breakpoints (feature types verbatim: `[GAP]`, `[DUP]`, "**[BRK]** An insertion in the reference of unknown origin", `[JMP]`, `[INV]`, `[SEQ]`).

**UCSC chain/net** (https://genome.ucsc.edu/goldenPath/help/hgTracksHelp.html, "Chain tracks (2-species alignment)") — the classic "other genome as ordinary tracks on the reference axis", boxes and gap lines: "The boxes represent aligning regions. Single lines indicate gaps that are largely due to a deletion in the genome of the first species or an insertion in the genome of the second species. Double lines represent more complex gaps…".

**Consumers**: pafr (R, "Read, manipulate and visualize 'Pairwise mApping Format' data in R"; removed from CRAN 2025-07-10, GitHub dwinter/pafr), D-GENIES ("an online tool designed to compare two genomes… performing large genome alignments using minimap2… and generating interactive dot plots"; accepts PAF or MAF), Assemblytics (SV calls; MUMmer delta only: "Upload a delta file to analyze alignments of an assembly to another assembly or a reference genome").

## 5. What we took from this for ViewAlign (design trace)

- The owner's input model (reads on reference A + **B aligned to A** by minimap2/lastz/nucmer) is exactly JBrowse's: pairwise alignment file consumed as a track on A's axis. Geometry chosen: the LGVSyntenyDisplay pattern — "stacked and colored the way an alignments display draws reads" — not the two-pane synteny view, because the reads' evidence and B's version must share one coordinate line for the decision "which assembly is right here".
- v1 takes PAF only (one file, richest: `cs` carries base-level differences, `tp:I` inversions, `de` divergence); show-coords and MAF postponed — Ribbon already takes show-coords, D-GENIES takes MAF, revisiting is easy.
- Base-level B rendering needs `minimap2 -c --cs`, the JBrowse docs say the same about ribbons ("No CIGAR, no matching region" without `-c`).
- The swap trap (query vs target order) must be an explicit load check and message in the viewer.
- The one thing no tool supplies: reads of the same set mapped to *both* assemblies for direct comparison — that is the new part (the optional BAM-on-B).

⚠ Weaknesses of this digest: quotes come from research-agent fetches (URL + section named); I personally re-opened only the PAF spec and the minimap2 README command list, so treat any disputed wording as agent-fetched until re-checked. The IGV ALT/contig behaviour question is open, not settled-negative (the page is gone; nothing citable remained 2026-12-08). Ribbon quotes mix the 2021 paper abstract with the v1/main-branch web app. Assemblytics' presumed nucmer-only input is from its README, which does not enumerate output BED columns; that detail was not researched.
