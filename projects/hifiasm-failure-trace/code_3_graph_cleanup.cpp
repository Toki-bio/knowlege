// Part 3: from corrected reads to the raw unitig graph (r_utg): the clean-up order, the tip cut (-n).
// NOTE: lines 39397-39415 are commented out (/** ... **/): ma_hit_flt and the calls next to it are NOT active in 0.25.0; the active path is
// clean_weak_ma_hit_t (39390) -> gen_init_sg (39394) -> ul_clean_gfa (39432) -> asg_cut_tip (39468). ma_hit_flt is shown for reference only.

// ===== hifiasm 0.25.0 Overlaps.cpp lines 39332-39470: clean_graph: order of filters up to the tip cut =====
 39332  void clean_graph(
 39333  int min_dp, ma_hit_t_alloc* sources, ma_hit_t_alloc* reverse_sources, 
 39334  long long n_read, uint64_t* readLen, long long mini_overlap_length, 
 39335  long long max_hang_length, long long clean_round, long long gap_fuzz,
 39336  float min_ovlp_drop_ratio, float max_ovlp_drop_ratio, char* output_file_name, 
 39337  long long bubble_dist, int read_graph, R_to_U* ruIndex, asg_t **sg_ptr, 
 39338  ma_sub_t **coverage_cut_ptr, uint8_t *cmk, int debug_g)
 39339  {
 39340      char *o_file = get_outfile_name(output_file_name);
 39341  	ma_sub_t *coverage_cut = *coverage_cut_ptr;
 39342  	asg_t *sg = *sg_ptr;
 39343      bub_label_t b_mask_t;
 39344      ug_opt_t uopt; 
 39345      telo_end_t *te = NULL;
 39346  
 39347      if(asm_opt.telo_motif) te = gen_telo_end_t(&R_INF, asm_opt.telo_motif, asm_opt.telo_mic_sc, asm_opt.telo_pen, asm_opt.telo_drop, asm_opt.thread_num);
 39348  
 39349      if(debug_g) 
 39350      {
 39351          init_bub_label_t(&b_mask_t, MIN(10, asm_opt.thread_num), n_read);
 39352          goto debug_gfa;
 39353      }
 39354      ///just for debug
 39355      if(!cmk) renew_graph_init(sources, reverse_sources, sg, coverage_cut, ruIndex, n_read);
 39356      // if(asm_opt.is_ont) handle_chemical_arc(asm_opt.thread_num, R_INF.total_reads);
 39357      // if(asm_opt.is_ont) handle_chemical_r(asm_opt.thread_num, R_INF.total_reads);
 39358      
 39359      ///it's hard to say which function is better       
 39360      ///normalize_ma_hit_t_single_side(sources, n_read);
 39361  
 39362      normalize_ma_hit_t_single_side_advance(sources, n_read, asm_opt.is_ont, cmk);
 39363      // normalize_ma_hit_t_single_side_advance_mult(sources, n_read, asm_opt.thread_num);
 39364      normalize_ma_hit_t_single_side_advance(reverse_sources, n_read, 0, cmk);
 39365      // normalize_ma_hit_t_single_side_advance_mult(reverse_sources, n_read, asm_opt.thread_num);
 39366  
 39367      if (ha_opt_triobin(&asm_opt))
 39368      {
 39369          drop_edges_by_trio(sources, n_read);
 39370      }
 39371      else
 39372      {
 39373          memset(R_INF.trio_flag, AMBIGU, R_INF.total_reads*sizeof(uint8_t));
 39374      }
 39375      if(asm_opt.ar) init_all_ul_t(&UL_INF, &R_INF);
 39376      // if (asm_opt.flag & HA_F_VERBOSE_GFA) {
 39377      //     write_debug_graph(NULL, sources, coverage_cut, output_file_name, reverse_sources, ruIndex, &UL_INF);
 39378      //     debug_gfa:;
 39379      // }
 39380      ///should recover edges from sources by using UL alignments
 39381      // prt_specific_overlap(sources, 22233, 22235, "0-a");
 39382      // prt_specific_overlap(sources, 22235, 22233, "0-a");
 39383      if(asm_opt.ar) {
 39384          create_ul_info(sources, reverse_sources, max_hang_length, mini_overlap_length, gap_fuzz, min_dp, readLen, coverage_cut, ruIndex, 
 39385          (asm_opt.max_short_tip*2), 0.15, 3, 0.05, 0.9, &b_mask_t, te);
 39386      } 
 39387      // prt_specific_overlap(sources, 22233, 22235, "0-b");
 39388      // prt_specific_overlap(sources, 22235, 22233, "0-b");
 39389      // prt_dbg_rid_ovlp(sources, 27087, NULL, "0-a");
 39390      if(!(asm_opt.is_ont)) clean_weak_ma_hit_t(sources, reverse_sources, n_read, asm_opt.ar?UL_COV_THRES:(uint32_t)-1);
 39391      // prt_dbg_rid_ovlp(sources, 27087, NULL, "0-b");
 39392      // prt_specific_overlap(sources, 22233, 22235, "0-c");
 39393      // prt_specific_overlap(sources, 22235, 22233, "0-c");
 39394      sg = gen_init_sg(min_dp, n_read, mini_overlap_length, max_hang_length, gap_fuzz, sources, readLen, ruIndex, 
 39395      &b_mask_t, &coverage_cut, asm_opt.ar?&UL_INF:NULL, te);
 39396      // if(asm_opt.ar) exit(1);
 39397      /**
 39398      ///print_binned_reads(sources, n_read, coverage_cut);
 39399      
 39400      ///ma_hit_sub is just use to init coverage_cut,
 39401      ///it seems we do not need ma_hit_cut & ma_hit_flt
 39402      ma_hit_sub(min_dp, sources, n_read, readLen, mini_overlap_length, &coverage_cut);
 39403      detect_chimeric_reads(sources, n_read, readLen, coverage_cut, asm_opt.max_ov_diff_final * 2.0, asm_opt.ar?&UL_INF:NULL);
 39404      ma_hit_cut(sources, n_read, readLen, mini_overlap_length, &coverage_cut);
 39405      ///print_binned_reads(sources, n_read, coverage_cut);
 39406      ma_hit_flt(sources, n_read, coverage_cut, max_hang_length, mini_overlap_length);
 39407      ///fix_binned_reads(sources, n_read, coverage_cut);
 39408      ///just need to deal with trio here
 39409      ma_hit_contained_advance(sources, n_read, coverage_cut, ruIndex, max_hang_length, mini_overlap_length);
 39410      sg = ma_sg_gen(sources, n_read, coverage_cut, max_hang_length, mini_overlap_length);
 39411      ///debug_info_of_specfic_node((char*)"m64043_200504_050026/93784180/ccs", sg, ruIndex, (char*)"sbsbsb");
 39412      init_bub_label_t(&b_mask_t, MIN(10, asm_opt.thread_num), sg->n_seq);
 39413      asg_arc_del_trans(sg, gap_fuzz);
 39414      asm_opt.coverage = get_coverage(sources, coverage_cut, n_read);
 39415      **/
 39416      if(VERBOSE >= 1)
 39417      {
 39418          char* unlean_name = (char*)malloc(strlen(output_file_name)+25);
 39419          sprintf(unlean_name, "%s.unclean", output_file_name);
 39420          output_read_graph(sg, coverage_cut, unlean_name, n_read);
 39421          free(unlean_name);
 39422      }
 39423  
 39424  
 39425      // if (asm_opt.flag & HA_F_VERBOSE_GFA) {
 39426      //     write_debug_graph(sg, sources, coverage_cut, output_file_name, reverse_sources, ruIndex, &UL_INF);
 39427      //     debug_gfa:;
 39428      // }
 39429      
 39430      gen_ug_opt_t(&uopt, sources, reverse_sources, max_hang_length, mini_overlap_length, gap_fuzz, min_dp, readLen, coverage_cut, ruIndex, 
 39431              (asm_opt.max_short_tip*2), 0.15, 3, 0.05, 0.9, &b_mask_t, te);
 39432      ul_clean_gfa(&uopt, sg, sources, reverse_sources, ruIndex, clean_round, min_ovlp_drop_ratio, max_ovlp_drop_ratio, 
 39433      0.6, asm_opt.max_short_tip, gap_fuzz, &b_mask_t, !!asm_opt.ar, ha_opt_triobin(&asm_opt), UL_COV_THRES, cmk, o_file);
 39434      ///@brief debug
 39435      if (asm_opt.flag & HA_F_VERBOSE_GFA) {
 39436          write_debug_graph(sg, sources, coverage_cut, output_file_name, reverse_sources, ruIndex, &UL_INF);
 39437          debug_gfa:;
 39438          gen_ug_opt_t(&uopt, sources, reverse_sources, max_hang_length, mini_overlap_length, gap_fuzz, min_dp, readLen, coverage_cut, ruIndex, 
 39439                  (asm_opt.max_short_tip*2), 0.15, 3, 0.05, 0.9, &b_mask_t, te);
 39440          // set_hom_global_coverage(&asm_opt, sg, coverage_cut, sources, reverse_sources, ruIndex, max_hang_length, mini_overlap_length);
 39441      }
 39442  
 39443      if(asm_opt.ar) {
 39444          gradually_renew_g(&sources, &reverse_sources, &n_read, &readLen, &coverage_cut, ruIndex, 
 39445          &sg, mini_overlap_length, max_hang_length, &uopt, clean_round, min_ovlp_drop_ratio, 
 39446          max_ovlp_drop_ratio, asm_opt.max_short_tip, gap_fuzz, min_dp, &b_mask_t, 
 39447          ha_opt_triobin(&asm_opt), asm_opt.ul_clean_round, o_file, "re", te);
 39448      } else {
 39449          ug_ext_gfa(&uopt, sg, ug_ext_len);
 39450          if(!ha_opt_triobin(&asm_opt)) {
 39451              // output_unitig_graph(sg, coverage_cut, "pre_clean", sources, ruIndex, max_hang_length, mini_overlap_length);
 39452              hic_clean_adv(sg, &uopt);
 39453          }
 39454      }
 39455  
 39456      /**
 39457      if(asm_opt.ar) {
 39458          renew_g(&sources, &reverse_sources, &n_read, &readLen, &coverage_cut, ruIndex, &sg, mini_overlap_length, max_hang_length,
 39459          &uopt, clean_round, min_ovlp_drop_ratio, max_ovlp_drop_ratio, asm_opt.max_short_tip, &b_mask_t, 
 39460          ha_opt_triobin(&asm_opt), o_file);
 39461          ///make sure uopt has been updated; not necessary
 39462          gen_ug_opt_t(&uopt, sources, reverse_sources, max_hang_length, mini_overlap_length, gap_fuzz, min_dp, readLen, coverage_cut, ruIndex, 
 39463              (asm_opt.max_short_tip*2), 0.15, 3, 0.05, 0.9, &b_mask_t);
 39464      }
 39465      **/
 39466      // print_debug_gfa(sg, NULL, coverage_cut, "UL.debug", sources, ruIndex, max_hang_length, mini_overlap_length, 0, 0, 0);
 39467      /**
 39468      asg_cut_tip(sg, asm_opt.max_short_tip);
 39469      ///debug_info_of_specfic_node("m64043_200505_112554/8849050/ccs", sg, "inner_1");
 39470      ///drop_inexact_edegs_at_bubbles(sg, bubble_dist);

// ===== hifiasm 0.25.0 Overlaps.cpp lines 5576-5625: asg_cut_tip: remove tips of <= max_ext reads =====
  5576  int asg_cut_tip(asg_t *g, int max_ext)
  5577  {
  5578      double startTime = Get_T();
  5579  
  5580  	asg64_v a = {0,0,0};
  5581  	uint32_t n_vtx = g->n_seq * 2, v, i, cnt = 0;
  5582      
  5583  	for (v = 0; v < n_vtx; ++v) {
  5584  		//if this seq has been deleted
  5585  		if (g->seq[v>>1].del) continue;
  5586  		///check if the another direction of v has no overlaps
  5587  		///if the self direction of v has no overlaps, we don't have the overlaps of them
  5588  		///here is check if the reverse direction of v 
  5589  		/**
  5590  		 the following first line is to find (means v is a node has no prefix):
  5591  		        (v)--->()---->()---->()----->....
  5592           another case is:
  5593              ......()---->()---->()----->()------>(v)
  5594           this case can be found by (v^1), so we don't need to process this case here
  5595  		**/
  5596  		if (asg_is_utg_end(g, v, 0) != ASG_ET_TIP) continue; // not a tip
  5597          /**
  5598           the following second line is: 
  5599  		 (v)--->()---->()---->()----->()
  5600  		        |--------max_ext-------|
  5601          **/
  5602         ///that means here is a long tip, which is longer than max_ext
  5603  		if (asg_extend(g, v, max_ext, &a) == ASG_ET_MERGEABLE) continue; // not a short unitig
  5604  
  5605  		/**
  5606  		 * so combining the last two lines, they are designed to reomve(n(0), n(1), n(2)):
  5607  		 *                  		    ----->n(4)
  5608  		 *                  		   |
  5609  		 * n(0)--->n(1)---->n(2)---->n(3)
  5610  		 *                             |
  5611  		 *                              ----->n(5)
  5612  		**/
  5613  		for (i = 0; i < a.n; ++i)
  5614  			asg_seq_del(g, (uint32_t)a.a[i]>>1);
  5615  		++cnt;
  5616  	}
  5617  	free(a.a);
  5618  	if (cnt > 0) asg_cleanup(g);
  5619      if(VERBOSE >= 1)
  5620      {
  5621          fprintf(stderr, "[M::%s] cut %d tips\n", __func__, cnt);
  5622          fprintf(stderr, "[M::%s] takes %0.2f s\n\n", __func__, Get_T()-startTime);
  5623      }
  5624  	return cnt;
  5625  }

// ===== hifiasm 0.25.0 Overlaps.cpp lines 1865-1905: ma_hit_flt: overlap length / hang filter =====
  1865  void ma_hit_flt(ma_hit_t_alloc* sources, long long n_read, ma_sub_t *coverage_cut, int max_hang, int min_ovlp)
  1866  {
  1867      double startTime = Get_T();
  1868  	long long i, j, rLen;
  1869  	asg_arc_t t;
  1870  
  1871      for (i = 0; i < n_read; ++i) 
  1872      {
  1873          rLen = 0;
  1874          for (j = 0; j < (long long)sources[i].length; j++)
  1875          {
  1876              ma_hit_t *h = &(sources[i].buffer[j]);
  1877              if(h->del) continue;
  1878              //check the corresponding two reads 
  1879  		    const ma_sub_t *sq = &(coverage_cut[Get_qn(*h)]);
  1880              const ma_sub_t *st = &(coverage_cut[Get_tn(*h)]);
  1881              int r;
  1882  		    if (sq->del || st->del) continue;
  1883              ///[sq->s, sq->e) and [st->s, st->e) are the high coverage region in query and target
  1884              ///here just exculde the overhang?
  1885              ///in miniasm the 5-th option is 0.5, instead of 0.8
  1886              /**note!!! h->qn and h->qs have been normalized by sq->s
  1887               * h->ts and h->tn have been normalized by sq->e
  1888               **/  
  1889              ///here the max_hang = 1000, asm_opt.max_hang_rate = 0.8, min_ovlp = 50
  1890              ///for me, there should not have any overhang..so r cannot be equal to MA_HT_INT
  1891              ///sq->e - sq->s = the length of query; st->e - st->s = the length od target
  1892              r = ma_hit2arc(h, sq->e - sq->s, st->e - st->s, max_hang, asm_opt.max_hang_rate, min_ovlp, &t);
  1893  
  1894  
  1895              ///for me, there should not have any overhang..so r cannot be equal to MA_HT_INT
  1896              ///and I think if we use same min_ovlp in all functions, r also cannot be MA_HT_SHORT_OVLP
  1897              ///so it does not matter we have ma_hit2arc or not
  1898  		    if (r >= 0 || r == MA_HT_QCONT || r == MA_HT_TCONT)
  1899              {
  1900                  h->del = 0;
  1901                  rLen++;
  1902              }
  1903              else
  1904              {
  1905                  h->del = 1;

