// Part 4: options and defaults that touch correction and the graph; debug/dump switches.

// ===== hifiasm 0.25.0 CommandLines.cpp lines 15-70: long option table (dbg-gfa 301, write-paf 302, write-ec 303, dbg-het-cnt 337, bin-only 341, dbg-ovec 345) =====
    15  
    16  hifiasm_opt_t asm_opt;
    17  
    18  static ko_longopt_t long_options[] = {
    19  	{ "version",       ko_no_argument, 300 },
    20  	{ "dbg-gfa",       ko_no_argument, 301 },
    21  	{ "write-paf",     ko_no_argument, 302 },
    22  	{ "write-ec",      ko_no_argument, 303 },
    23  	{ "skip-triobin",  ko_no_argument, 304 },
    24  	{ "max-od-ec",     ko_required_argument, 305 },
    25  	{ "max-od-final",  ko_required_argument, 306 },
    26  	{ "ex-list",       ko_required_argument, 307 },
    27  	{ "ex-iter",       ko_required_argument, 308 },
    28      { "hom-cov",     ko_required_argument, 309 },
    29      { "pri-range",     ko_required_argument, 310 },
    30      { "lowQ",          ko_required_argument, 312 },
    31  	{ "min-hist-cnt",  ko_required_argument, 313 },
    32      { "h1",      ko_required_argument, 314 },
    33      { "h2",      ko_required_argument, 315 },
    34      { "enzyme",      ko_required_argument, 316 },
    35      { "b-cov",      ko_required_argument, 317 },
    36      { "h-cov",      ko_required_argument, 318 },
    37      { "m-rate",      ko_required_argument, 319 },
    38      { "primary",      ko_no_argument, 320 },
    39      { "t-occ",      ko_required_argument, 321 },
    40      { "seed",      ko_required_argument, 322 },
    41      { "n-perturb",      ko_required_argument, 323 },
    42      { "f-perturb",      ko_required_argument, 324 },
    43      { "n-hap",      ko_required_argument, 325 },
    44      { "n-weight",      ko_required_argument, 326 },
    45      { "l-msjoin",      ko_required_argument, 327 },
    46      { "purge-max",     ko_required_argument, 328 },
    47      { "fast",     ko_no_argument, 329 },
    48      { "dp-er",     ko_required_argument, 330},
    49      { "max-kocc",     ko_required_argument, 331},
    50      { "hg-size",     ko_required_argument, 332},
    51      { "ul",     ko_required_argument, 333},
    52      { "unskew",     ko_no_argument, 334},
    53      { "kpt-rate",     ko_required_argument, 335},
    54      { "ul-rate",     ko_required_argument, 336},
    55      { "dbg-het-cnt",     ko_no_argument, 337},
    56      { "ul-tip",     ko_required_argument, 338},
    57      { "low-het",     ko_no_argument, 339},
    58      { "s-base",     ko_required_argument, 340},
    59      { "bin-only",     ko_no_argument, 341},
    60      { "ul-round",     ko_required_argument, 342},
    61      { "prt-raw",     ko_no_argument, 343},
    62      { "integer-correct",     ko_required_argument, 344},
    63      { "dbg-ovec",     ko_no_argument, 345},
    64      { "path-max",     ko_required_argument, 346},
    65      { "path-min",     ko_required_argument, 347},
    66      { "trio-dual",     ko_no_argument, 348},
    67      { "ul-cut",     ko_required_argument, 349},
    68      { "dual-scaf",     ko_no_argument, 350},
    69      { "scaf-gap",     ko_required_argument, 351},
    70      { "sec-in",     ko_required_argument, 352},

// ===== hifiasm 0.25.0 CommandLines.cpp lines 110-135: help text for -r, -n, -a, --max-od-ec etc. =====
   110  	fprintf(stderr, "    -D FLOAT     drop k-mers occurring >FLOAT*coverage times [%.1f]\n", asm_opt->high_factor);
   111  	fprintf(stderr, "    -N INT       consider up to max(-D*coverage,-N) overlaps for each oriented read [%d]\n", asm_opt->max_n_chain);
   112      fprintf(stderr, "    -r INT       round of correction [%d]\n", asm_opt->number_of_round);
   113      fprintf(stderr, "    -z INT       length of adapters that should be removed [%d]\n", asm_opt->adapterLen);
   114      fprintf(stderr, "    --max-kocc   INT\n");
   115      fprintf(stderr, "                 employ k-mers occurring <INT times to rescue repetitive overlaps [%d]\n", asm_opt->max_kmer_cnt);
   116      fprintf(stderr, "    --hg-size    INT(k, m or g)\n");
   117      fprintf(stderr, "                 estimated haploid genome size used for inferring read coverage [auto]\n");
   118      fprintf(stderr, "  Assembly:\n");
   119      fprintf(stderr, "    -a INT       round of assembly cleaning [%d]\n", asm_opt->clean_round);
   120      fprintf(stderr, "    -m INT       pop bubbles of <INT in size in contig graphs [%lld]\n", asm_opt->large_pop_bubble_size);
   121      fprintf(stderr, "    -p INT       pop bubbles of <INT in size in unitig graphs [%lld]\n", asm_opt->small_pop_bubble_size);
   122      fprintf(stderr, "    -n INT       remove tip unitigs composed of <=INT reads [%d]\n", asm_opt->max_short_tip);
   123      fprintf(stderr, "    -x FLOAT     max overlap drop ratio [%.2g]\n", asm_opt->max_drop_rate);
   124      fprintf(stderr, "    -y FLOAT     min overlap drop ratio [%.2g]\n", asm_opt->min_drop_rate);
   125      fprintf(stderr, "    -i           ignore saved read correction and overlaps\n");
   126      fprintf(stderr, "    -u           post-join step for contigs which may improve N50; 0 to disable; 1 to enable\n");
   127      fprintf(stderr, "                 [%u] and [%u] in default for the UL+HiFi assembly and the HiFi assembly, respectively\n",
   128                                        asm_opt->ul_pst_join, asm_opt->hifi_pst_join);
   129      fprintf(stderr, "    --hom-cov    INT\n");
   130      fprintf(stderr, "                 homozygous read coverage [auto]\n");
   131      fprintf(stderr, "    --lowQ       INT\n");
   132      fprintf(stderr, "                 output contig regions with >=INT%% inconsistency in BED format; 0 to disable [%d]\n", asm_opt->bed_inconsist_rate);
   133      fprintf(stderr, "    --b-cov      INT\n");
   134      fprintf(stderr, "                 break contigs at positions with <INT-fold coverage; work with '--m-rate'; 0 to disable [%d]\n", asm_opt->b_low_cov);
   135      fprintf(stderr, "    --h-cov      INT\n");

// ===== hifiasm 0.25.0 CommandLines.cpp lines 280-300: defaults: number_of_round, max_short_tip ... =====
   280      asm_opt->number_of_round = 3;
   281      asm_opt->number_of_pround = 0/**3**/;
   282      asm_opt->adapterLen = 0;
   283      asm_opt->clean_round = 4;
   284      ///asm_opt->small_pop_bubble_size = 100000;
   285      asm_opt->small_pop_bubble_size = 0;
   286      asm_opt->large_pop_bubble_size = 10000000;
   287      asm_opt->min_drop_rate = 0.2;
   288      asm_opt->max_drop_rate = 0.8;
   289      asm_opt->max_hang_Len = 1000;
   290      asm_opt->max_hang_rate = 0.8;
   291      asm_opt->gap_fuzz = 1000;
   292      asm_opt->min_overlap_Len = 50;
   293      asm_opt->min_overlap_coverage = 0;
   294      asm_opt->max_short_tip = 3;
   295      asm_opt->max_short_ul_tip = 6;
   296      asm_opt->max_contig_tip = 3;
   297      asm_opt->min_cnt = 2;
   298      asm_opt->mid_cnt = 5;
   299      asm_opt->purge_level_primary = 3;
   300      asm_opt->purge_level_trio = 0;

