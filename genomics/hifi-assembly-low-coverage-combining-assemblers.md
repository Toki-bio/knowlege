---
title: HiFi assembly at low coverage - hifiasm losing sequence, combining assemblers, rescuing leftover reads
type: literature-digest
---

> Type: literature digest. Compiled 2026-12-06 by a literature subagent. Read in full: Alhakami 2017, Alonge 2022, Rabanal 2022, Leonard 2022, Liu 2023, Schelkunov 2023, Yu 2024, Mastoras 2025 (Europe PMC full text); hifiasm and Flye documentation; GitHub issues of hifiasm (#22, #62, #284, #313, #706, #790, #841, #899). Abstract or README only: HiFiCCL, Redundans, quickmerge, Merqury, purge_dups (methods part). Not opened: hifiasm, Verkko and hifiasm-meta papers, Metassembler (listed as source requests in the working report `C:\work\Raks_COI\assembly_practices_lit\REPORT.md`).
> Use when the topic is: hifiasm primary contigs missing many BUSCO genes, HiFi at 10-20x, combining Flye and hifiasm, merging or patching assemblies, recovering sequence a first assembly dropped, tuning `--hom-cov`, `-l0`, `-s`.

# HiFi assembly at low coverage: what the literature says

**Short answer.** No source I opened reports hifiasm primary contigs holding about 44 % of BUSCO genes at 16-20x. The documented causes of loss or distortion are a wrong homozygous-coverage threshold, purging, and too little coverage per haplotype (hifiasm authors: about 13x per haplotype). Published ways to combine assemblers fill gaps or join contigs; only one (Icca) adds missing genes, with small gains.

## 1. hifiasm documentation and issues

**What hifiasm's authors say.** FAQ https://hifiasm.readthedocs.io/en/latest/faq.html: "Usually >=13x HiFi reads per haplotype."; "misidentifies coverage threshold for homozygous reads" (fix: set `--hom-cov` to the homozygous peak); inbred or homozygous genomes: "please use the `-l0` option to disable purge duplication step." README https://github.com/chhylp123/hifiasm: "The second command line will run much faster than the first." (saved .bin files are reused).

<details><summary>Broader coverage: the issues</summary>

- **#22** (2020, closed; 15x beetle, BUSCO 80 % duplicated). Maintainer: at about 15x "the haplotype without enough coverage is broken" in HiFi-specific assemblers, while Flye/Falcon "will collapse two haplotypes" and can pass through. This is the nearest published explanation of why Flye holds genes hifiasm does not. Maintainer guess ("I assume", "maybe I was wrong"); not tested.
- **#313** (2022, open; termites). 10x hifiasm: BUSCO 98.1 % complete, 15.1 % duplicated, 0.9 % missing; after purge 2.1 % duplicated, 1.6 % missing; Canu 3.9 % duplicated. Maintainer: "we haven't optimized hifiasm for such low coverage". Low coverage gave duplicates there, not loss.
- **#790** (2025, open). Low-heterozygosity human genomes at 30x: assemblies "significantly smaller than expected", short chromosomes worst. No answer in the thread.
- **#841** (2025). Wrong `peak-hom`, fragmented, smaller assembly; setting `--hom-cov` by hand did not fix it; more data improved only a little.
- **#62** (2021). 2.7 Gb mammal assembled down to 12x, crashed at 9x (k-mer histogram piles up at 4095). Anecdote.
- **#706** (2024, open). Only about two thirds of reads appear as A-lines in r_utg.gfa; no reply. #284: A-lines list the reads used by each contig/unitig.
- **#899** (2025, open). Fish parasites at 8-11x: low BUSCO and N50; no reply.
</details>

⚠ Weaknesses: all anecdotes by users; most open; only #22 and #313 have a maintainer's causal statement.

## 2. Benchmarks of coverage

- Yu et al. 2024, Genome Research, [doi:10.1101/gr.278232.123](https://doi.org/10.1101/gr.278232.123). 11 HiFi assemblers; synthetic 10-50x diploid: "did not affect hifiasm's assembly completeness"; HiCanu and Verkko worse at 10x. Read in full.
- Rabanal et al. 2022, NAR, [doi:10.1093/nar/gkac1115](https://doi.org/10.1093/nar/gkac1115). Inbred Arabidopsis downsampled: "k-mer completeness was largely unaffected in subsets down to 20× coverage, but with 12× coverage all HiFi assemblers experienced drops". Read in full.
- Leonard et al. 2022, Nat Commun, [doi:10.1038/s41467-022-30680-2](https://doi.org/10.1038/s41467-022-30680-2). Bovine trios: "Completeness metrics (e.g., BUSCO or k-mer content) plateau when coverage increased above 25-fold"; below 15x they set the purge parameter by hand. Read in full.

<details><summary>Broader coverage</summary>

Yu et al. also report that on real data hifiasm was best overall; their synthetic reads are uniform (my reading, I did not check the simulator). Rabanal's samples are homozygous, so 20x there is 20x per allele; a heterozygous diploid at 16-20x has about 8-10x per haplotype. Leonard's trio mode partly removes the problem by binning reads by parent.
</details>

⚠ Contradiction: the synthetic benchmark (completeness independent of coverage) against the issues (losses). None of the three is a squamate or a pooled sample.

## 3. Combining assemblers or their products

- **Icca** - Liu, Liu, Pan 2023, Genes 14:1926, [doi:10.3390/genes14101926](https://doi.org/10.3390/genes14101926); code https://github.com/panlab-bio/Icca. Pools contigs of hifiasm, Flye and HiCanu, finds BUSCO genes present in the pool but missing from the chromosome-level assembly, recalls the HiFi reads of those contigs and reassembles them. Gains: Arabidopsis 11 to 10 missing genes, watermelon 12 to 11, potato 28 to 26. Limit quoted: "if there are missing genomic regions that do not include single-copy genes, then our method is not applicable".
- **RagTag patch/merge** - Alonge et al. 2022, Genome Biol, [doi:10.1186/s13059-022-02823-7](https://doi.org/10.1186/s13059-022-02823-7). "uses one genome assembly to make scaffolding joins and fill gaps in a second genome assembly".
- **HiFi hifiasm + CLR Canu patched** - Rabanal 2022: "the breaks in the CLR-Canu and the HiFi-Hifiasm contigs mostly did not overlap".
- **quickmerge** - Chakraborty et al. 2016, NAR, [doi:10.1093/nar/gkw654](https://doi.org/10.1093/nar/gkw654); README https://github.com/mahulchak/quickmerge: "It is better to be conservative while merging contigs"; looser thresholds "may increase the probability of mis-joins". README does not say whether unmerged contigs are kept.
- **Reconciliation tools** - Alhakami, Mirebrahim, Lonardi 2017, Genome Biol, [doi:10.1186/s13059-017-1213-3](https://doi.org/10.1186/s13059-017-1213-3): "None of the tools we tested consistently improved the quality of the input".
- **Mabs** - Schelkunov 2023, BMC Bioinformatics, [doi:10.1186/s12859-023-05499-3](https://doi.org/10.1186/s12859-023-05499-3). Repeated hifiasm runs over `-s`, chosen by BUSCO-gene read coverage. README: "odb12 datasets are currently incompatible with Mabs".
- **HiFiCCL** - Jiang et al., Adv Sci, [doi:10.1002/advs.202515308](https://doi.org/10.1002/advs.202515308) (bioRxiv [doi:10.1101/2025.04.20.649739](https://doi.org/10.1101/2025.04.20.649739)). Reference-guided, 5x human; abstract and README only.

<details><summary>Broader coverage</summary>

RagTag wiki https://github.com/malonge/RagTag/wiki/patch: patches are made from "fills" and "joins"; large repeats can disqualify patches; nucmer recommended; `-f` minimum unique alignment 1000. It does not say that unplaced query contigs are added. The tomato paper also merged low-coverage hifiasm `-l0` assemblies (5x, 10x) by reference-guided scaffolding after lowering the minimum contig length from 100 kb to 10 kb. Flye docs https://github.com/mikolmogorov/Flye/blob/flye/docs/FAQ.md: "Flye will likely produce a collapsed assembly of diploid genomes"; "singleton reads will not be assembled"; "Assembly of datasets with coverage below 10x is not recommended".
</details>

⚠ Weaknesses: Icca gains are 1-2 genes on near-complete plant assemblies; reconciliation benchmark uses short-read-era inputs; Mabs is a one-author benchmark; none tested on a deficit of half the genes.

## 4. Polishers and checks

- DeepPolisher, Mastoras et al. 2025, Genome Res, [doi:10.1101/gr.280149.124](https://doi.org/10.1101/gr.280149.124): "predicts corrections to the underlying sequence" of an existing assembly. I could not find a polisher that recovers reads absent from an assembly.
- Merqury, Rhie et al. 2020, Genome Biol, [doi:10.1186/s13059-020-02134-9](https://doi.org/10.1186/s13059-020-02134-9): "comparing k-mers in a de novo assembly to those found in unassembled high-accuracy reads" gives completeness without gene models.
- purge_dups, Guan et al. 2020, Bioinformatics, [doi:10.1093/bioinformatics/btaa025](https://doi.org/10.1093/bioinformatics/btaa025): "uses the read-depth histogram to select a cutoff to separate haploid from diploid coverage depths".
