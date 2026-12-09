// Excerpts of hifiasm 0.25.0 (https://github.com/chhylp123/hifiasm/tree/0.25.0, MIT licence), unchanged, with real line numbers.
// Part 1: the error-correction rounds and the per-base vote.

// ===== hifiasm 0.25.0 Assembly.cpp lines 2080-2100: round loop (-r), prints '# corrected bases' =====
  2080  		// construct hash table for high occurrence k-mers
  2081  		if (!(asm_opt.flag & HA_F_NO_KMER_FLT) && ha_flt_tab == NULL) 
  2082          {
  2083  			ha_flt_tab = ha_ft_gen(&asm_opt, &R_INF, &hom_cov, 0, 0);
  2084  			ha_opt_update_cov(&asm_opt, hom_cov);
  2085  		}
  2086  		// error correction
  2087  		assert(asm_opt.number_of_round > 0);
  2088  		for (r = ha_idx?asm_opt.number_of_round-1:0; r < asm_opt.number_of_round; ++r) {
  2089  			ha_opt_reset_to_round(&asm_opt, r); // this update asm_opt.roundID and a few other fields
  2090              tot_b = tot_e = 0;
  2091  			// ha_overlap_and_correct(r);
  2092              ha_ec(r, asm_opt.number_of_pround, (r<asm_opt.number_of_round-1)?1:0, &tot_b, &tot_e);
  2093  			fprintf(stderr, "[M::%s::%.3f*%.2f@%.3fGB] ==> corrected reads for round %d\n", __func__, yak_realtime(),
  2094  					yak_cpu_usage(), yak_peakrss_in_gb(), r + 1);
  2095              fprintf(stderr, "[M::%s] # bases: %lu; # corrected bases: %lu\n", __func__, tot_b, tot_e);
  2096  			// fprintf(stderr, "[M::%s] # bases: %lld; # corrected bases: %lld; # recorrected bases: %lld\n", __func__,
  2097  			// 		asm_opt.num_bases, asm_opt.num_corrected_bases, asm_opt.num_recorrected_bases);
  2098  			// fprintf(stderr, "[M::%s] size of buffer: %.3fGB\n", __func__, asm_opt.mem_buf / 1073741824.0);
  2099  		}
  2100  		if (asm_opt.flag & HA_F_WRITE_EC) {

// ===== hifiasm 0.25.0 ecovlp.cpp lines 2185-2240: wcns_vote: keep the read's base or replace it =====
  2185  uint64_t wcns_vote(overlap_region* ol, All_reads *rref, char* qstr, uint64_t ql, UC_Read* tu, bit_extz_t *exz, uint64_t *id_a, uint64_t id_n, uint64_t s, uint64_t e, ul_ov_t *c_idx, cc_idx_t *occ, uint64_t occ_tot, double occ_exact, overlap_region *aux_o, asg32_v* b32, cns_gfa *cns, uint32_t rid, uint64_t *nec)
  2186  {
  2187      uint64_t k, q[2], rr = 0, os, oe, wl, oc[2], fI; ul_ov_t *p, *gp; overlap_region *z; 
  2188      // uint64_t *ct = occ->idx->a;///occ->idx->a[0, wl<<1)
  2189      for (k = 0; k < id_n; k++) {
  2190          p = &(c_idx[id_a[k]]); z = &(ol[ovlp_id(*p)]); 
  2191          q[0] = z->w_list.a[ovlp_cur_wid(*p)].x_start+ovlp_bd(*p);
  2192          q[1] = z->w_list.a[ovlp_cur_wid(*p)].x_end+1-ovlp_bd(*p);
  2193          if(q[1] <= e) rr = 1;
  2194          os = MAX(q[0], s); oe = MIN(q[1], e);
  2195          if(oe > os) {
  2196              ///prepare for CNS
  2197              gp = &(occ->c_idx[id_a[k]]);
  2198              ovlp_cur_xoff(*gp) = ovlp_cur_xoff(*p); ovlp_cur_yoff(*gp) = ovlp_cur_yoff(*p); ovlp_cur_coff(*gp) = ovlp_cur_coff(*p); ovlp_cur_ylen(*gp) = ovlp_cur_ylen(*p);
  2199              // assert(ovlp_cur_wid(*p) == ovlp_cur_wid(*gp));
  2200              // assert(ovlp_id(*p) == ovlp_id(*gp));
  2201              // fprintf(stderr, "[M::%s] tid::%u\t%.*s\twid::%u\tq::[%u, %u)\tos::%lu\toe::%lu\n", __func__, ol[ovlp_id(*p)].y_id, (int)Get_NAME_LENGTH(R_INF, ol[ovlp_id(*p)].y_id), Get_NAME(R_INF, ol[ovlp_id(*p)].y_id),
  2202              // ovlp_cur_wid(*p), ol[ovlp_id(*p)].w_list.a[ovlp_cur_wid(*p)].x_start, ol[ovlp_id(*p)].w_list.a[ovlp_cur_wid(*p)].x_end+1, os, oe);
  2203              extract_sub_cigar_mm(z, os, oe, p, occ->idx->a + os - s);
  2204          }
  2205      }
  2206  
  2207      wl = e - s;
  2208      os = occ->mms; oe = occ->mme;
  2209  
  2210      // fprintf(stderr, "[M::%s] s::%lu\te::%lu\n", __func__, s, e);
  2211      
  2212      for (k = 0; k < wl; k++) {
  2213          //+1 for the reference read
  2214          oc[0] = (occ->idx->a[(k<<1)]>>32) + 1;
  2215          oc[1] = ((uint32_t)occ->idx->a[(k<<1)]) + 1;
  2216          // fprintf(stderr, "-0-p::%lu\toc[0]::%lu\toc[1]::%lu\tgoc[0]::%lu\tgoc[1]::%u\n", s + k, oc[0], oc[1], (ct[(k<<1)+1]>>32) + 1, ((uint32_t)ct[(k<<1)+1]) + 1);
  2217          // if(oc[1] < occ_tot || oc[0] <= 1) {
  2218          //     ct[(k<<1)] = ct[(k<<1)+1] = 0;
  2219          //     continue;
  2220          // }
  2221          // fprintf(stderr, "-1-p::%lu\toc[0]::%lu\toc[1]::%lu\n", s + k, oc[0], oc[1]);
  2222  
  2223          ///a) pass coverage check; b) no enough coverage
  2224          if(((oc[0] > (oc[1]*occ_exact)) && (oc[0] > (oc[1]-oc[0])) && (oc[1] >= occ_tot) && (oc[0] > 1)) ||
  2225              (oc[1] < occ_tot)) {
  2226              ///note: there might be insertions at q[k-1, k], insead if q[k, k+1]
  2227              fI = 1;
  2228              ///make sure there is no insertion
  2229              //+1 for the reference read
  2230              oc[0] = (occ->idx->a[(k<<1)+1]>>32) + 1;
  2231              oc[1] = ((uint32_t)occ->idx->a[(k<<1)+1]) + 1;
  2232              ///a) pass coverage check; b) no enough coverage
  2233              if((((oc[0] > (oc[1]*occ_exact)) && (oc[0] > (oc[1]-oc[0])) && (oc[1] >= occ_tot) && (oc[0] > 1))) || 
  2234                  (oc[1] < occ_tot)) {
  2235                  fI = 0;
  2236              }
  2237  
  2238              if(fI) {
  2239                  // fprintf(stderr, "-1-p::%lu\toc[0]::%lu\toc[1]::%u\tgoc[0]::%lu\tgoc[1]::%u\n", s + k, (occ->idx->a[(k<<1)]>>32) + 1, ((uint32_t)occ->idx->a[(k<<1)]) + 1, (occ->idx->a[(k<<1)+1]>>32) + 1, ((uint32_t)occ->idx->a[(k<<1)+1]) + 1);
  2240                  if(oe > os && os != ((uint64_t)-1)) {///push previous intervals

// ===== hifiasm 0.25.0 ecovlp.cpp lines 2290-2310: only overlaps with is_match == 1 vote =====
  2290      }    
  2291  }
  2292  
  2293  uint64_t wcns_gen(overlap_region_alloc* ol, All_reads *rref, UC_Read* qu, UC_Read* tu, bit_extz_t *exz, kv_ul_ov_t *c_idx, asg64_v* idx, asg64_v* buf, int64_t bd, uint64_t wl, int64_t ql, uint64_t occ_tot, double occ_exact, overlap_region *aux_o, asg32_v* b32, cns_gfa *cns, uint64_t cns_g_wl, uint32_t rid)
  2294  {
  2295      int64_t on = ol->length, k, i, zwn, q[2]; cns->cns_g_wl = cns_g_wl;
  2296      uint64_t m, *ra, rn, nec = 0, n_id, l_nid, p[2], li; overlap_region *z; ul_ov_t *cp; 
  2297      bit_extz_t ez; uint64_t ci; uint32_t cl; uint16_t c;
  2298  
  2299      for (k = idx->n = c_idx->n = 0; k < on; k++) {
  2300          z = &(ol->list[k]); zwn = z->w_list.n; z->without_large_indel = l_nid = 0;
  2301          if((!zwn) || (z->is_match != 1)) continue;
  2302          for (i = 0, li = (uint64_t)-1; i < zwn; i++) {
  2303              if(is_ualn_win(z->w_list.a[i])) {
  2304                  n_id = z->w_list.a[i].x_end + 1 - z->w_list.a[i].x_start; 
  2305                  if(n_id >= 6) l_nid = 1;
  2306                  continue;
  2307              }
  2308              q[0] = z->w_list.a[i].x_start; q[1] = z->w_list.a[i].x_end;
  2309              q[0] += bd; q[1] -= bd;
  2310              if(q[1] >= q[0]) {

// ===== hifiasm 0.25.0 ecovlp.cpp lines 3265-3350: worker_hap_ec: per read each round: overlaps, phasing, consensus =====
  3265      // if(i != 1238) return;
  3266      // if(i != 2410) return;
  3267      // if(i != 4198005) return;
  3268      // if(i != 682) return;
  3269  
  3270      // debug_retrive_bqual(D, &b->v8t, i, 256); return;
  3271  
  3272      recover_UC_Read(&b->self_read, &R_INF, i); qlen = b->self_read.length; 
  3273  
  3274      h_ec_lchain(b->ab, i, b->self_read.seq, b->self_read.length, asm_opt.mz_win, asm_opt.k_mer_length, &R_INF, &b->olist, &b->clist, ((asm_opt.is_ont)?(0.05):(0.02)), asm_opt.max_n_chain, 1, NULL, NULL, &(b->sp), &high_occ, &low_occ, 1, 1, 3, 0.7, 2, 32, COV_W);///ONT high error
  3275  
  3276      // b->num_read_base += b->olist.length;
  3277      b->cnt[0] += b->self_read.length;
  3278  
  3279      aux_o = fetch_aux_ovlp(&b->olist);///must be here
  3280  
  3281      // stderr_phase_ovlp(&b->olist);
  3282  
  3283      ///debug for memory
  3284      // snprintf(NULL, 0, "dwn::%u\tdcn::%u", (uint32_t)aux_o->w_list.n, (uint32_t)aux_o->w_list.c.n);
  3285      ///mz1_ha_sketch(rs, rl, mz_w, mz_k, 0, !(asm_opt.flag & HA_F_NO_HPC), &ab->mz, ha_flt_tab, asm_opt.mz_sample_dist, k_flag, dbg_ct, NULL, -1, asm_opt.dp_min_len, -1, sp, asm_opt.mz_rewin, 0, NULL);
  3286      // if((asm_opt.is_ont) && (b->olist.length)) get_mz1(qu->seq, qu->length, RES_W, RES_K, 0, !(asm_opt.flag & HA_F_NO_HPC), b->ab, NULL, NULL, asm_opt.mz_sample_dist, NULL, NULL, NULL, -1, asm_opt.dp_min_len, -1, &(b->sp), asm_opt.mz_rewin, 0, NULL, 0);
  3287  
  3288      gen_hc_r_alin_ea(&b->olist, &b->clist, &R_INF, &b->self_read, &b->ovlp_read, &b->exz, aux_o, asm_opt.max_ov_diff_ec, (asm_opt.is_ont)?(WINDOW_OHC):(WINDOW_HC), i, E_KHIT/**asm_opt.k_mer_length**/, 1, &b->v16, &b->v64, &(R_INF.paf[i]), asm_opt.is_ont, (asm_opt.is_ont)?(0.006):(-1), (asm_opt.is_ont)?(64):(-1));
  3289      ///for debug indel
  3290      // prt_ovlp_sam(&b->olist, &b->ovlp_read, b->self_read.seq, b->self_read.length);
  3291  
  3292  
  3293      // fprintf(stderr, "\n[M::%s] rid::%ld\t%.*s\tlen::%lld\tocc::%lu\n", __func__, i, (int)Get_NAME_LENGTH(R_INF, i), Get_NAME(R_INF, i), b->self_read.length, b->olist.length);
  3294  
  3295      // fprintf(stderr, "[M::%s] rid::%ld\n", __func__, i);
  3296      // debug_mm_exact_cigar(&b->olist, i, &b->self_read, &b->ovlp_read);
  3297  
  3298      // b->num_correct_base += b->olist.length;
  3299  
  3300      copy_asg_arr(buf0, b->sp); 
  3301      rphase_hc(&b->olist, &R_INF, &b->hap, &b->self_read, &b->ovlp_read, &b->pidx, &b->v64, &buf0, 0, WINDOW_MAX_SIZE, b->self_read.length, 1/**, 0**/, i, (asm_opt.is_ont)?HPC_PL:0, asm_opt.is_ont, ((asm_opt.is_ont)?&(b->clist.chainDP):NULL), ((asm_opt.is_sc)?&(b->v8q):NULL), ((asm_opt.is_sc)?&(b->v8t):NULL), (asm_opt.is_ont)?1:0);
  3302      copy_asg_arr(b->sp, buf0);
  3303      ///for debug indel
  3304      // stderr_phase_ovlp(&b->olist);
  3305  
  3306      dedup_chains(&b->olist);
  3307  
  3308      copy_asg_arr(buf0, b->sp);
  3309      b->cnt[1] += wcns_gen(&b->olist, &R_INF, &b->self_read, &b->ovlp_read, &b->exz, &b->pidx, &b->v64, &buf0, 0, 512, b->self_read.length, 3, 0.500001, aux_o, &b->v32, &b->cns, 256, i);
  3310      copy_asg_arr(b->sp, buf0);
  3311  
  3312      push_nec_re(aux_o, &(scc.a[i]));
  3313      push_nec_re(aux_o, &(scb.a[i]));
  3314  
  3315      // if((asm_opt.is_ont) && is_chemical_r_qual(&b->olist, &b->v64, qlen, 1, 16, &(b->v8q), i)/**(is_uncorrected_read(&b->olist, &b->v64, qlen, 1600))**/) {
  3316      //     // b->olist.length = 0;
  3317      //     fprintf(stderr, "[M::%s] rid::%ld\t%.*s\n\n", __func__, i, (int)Get_NAME_LENGTH(R_INF, i), Get_NAME(R_INF, i));
  3318      // }
  3319  
  3320      push_ne_ovlp(&(R_INF.paf[i]), &b->olist, 1, &R_INF, &(scc.a[i])/**, i, &b->self_read, &b->ovlp_read**/);
  3321      push_ne_ovlp(&(R_INF.reverse_paf[i]), &b->olist, 2, &R_INF, NULL/**, i, NULL, NULL**/);
  3322  
  3323  
  3324      check_well_cal(&(scc.a[i]), &b->v64, &(R_INF.paf[i].is_fully_corrected), &(R_INF.paf[i].is_abnormal), qlen, (MIN_COVERAGE_THRESHOLD*2), &(R_INF.paf[i]));
  3325      R_INF.trio_flag[i] = AMBIGU;
  3326  
  3327      // uint32_t k;
  3328      // for (k = 0; k < b->olist.length; k++) {
  3329      //     if(b->olist.list[k].is_match == 1) b->num_recorrect_base++;
  3330      // }
  3331      ///for debug indel
  3332      // exit(1);
  3333      
  3334      
  3335  
  3336      // prt_chain(&b->olist);
  3337  
  3338      // ul_map_lchain(b->abl, (uint32_t)-1, s->seq[i], s->len[i], s->opt->w, s->opt->k, s->uu, &b->olist, &b->clist, s->opt->bw_thres, 
  3339      //         s->opt->max_n_chain, 1, NULL, &(b->tmp_region), NULL, &(b->sp), &high_occ, NULL, 0, 1, 0.2/**0.75**/, 2, 3);
  3340  
  3341      /**
  3342  	int fully_cov, abnormal;
  3343      // if(i != 12578) return;
  3344      // fprintf(stderr, "[M::%s-beg] rid->%ld\n", __func__, i);
  3345      // if (memcmp("7897e875-76e5-42c8-bc37-94b370c4cc8d", Get_NAME((R_INF), i), Get_NAME_LENGTH((R_INF),i)) == 0) {
  3346      //     fprintf(stderr, "[M::%s-beg] rid->%ld\n", __func__, i);
  3347      // } else {
  3348      //     return;
  3349      // }
  3350  

