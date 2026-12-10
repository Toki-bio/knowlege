# Containers and helper scripts

- katharinahoff/galba2-tools:v0.5.0 (dockerfiles/): miniprot 0.14, minisplice, miniprot_boundary_scorer, miniprothint, compleasm 0.2.10. UNVERIFIED: images not inspected, only Dockerfiles read.
- gaiusaugustus/galba2-augustus:3.6.0: AUGUSTUS v3.6.0 (ed9e443), DIAMOND 2.1.13, cdbfasta, Perl scripts (aa2nonred.pl, createAugustusJoblist.pl, join_aug_pred.pl, gff2gbSmallDNA.pl, optimize_augustus.pl).

Public source read (clones in C:\work\code_digests\): miniprothint 07cc5abe (selectRepresentativeAlignments.py, AlignmentCluster.py, print_high_confidence.py, scorer2gtf.py); miniprot v0.14 0fda6805; augustus ed9e443d (gene.cc, properties.cc, extrinsicinfo.cc, aa2nonred.pl, createAugustusJoblist.pl, join_aug_pred.pl).
NOT read: boundary scorer (b0d103ef cloned only), filter_gtf_by_txid.py, computeFlankingRegion.pl, AGAT internals.
miniprothint pin vs image build is UNVERIFIED (HEAD dated Dec 2025).
On Monsoon with no login-node internet, pull both images elsewhere (apptainer pull) before running.
