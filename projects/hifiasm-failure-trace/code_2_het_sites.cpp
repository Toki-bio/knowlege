// Part 2: heterozygous sites and the same-haplotype test (is_match).

// ===== hifiasm 0.25.0 Correct.cpp lines 8840-8975: a site counts if occ_0 >= s_hap_cov and occ_1 >= infor_cov; one such site splits an overlap off =====
  8840      }
  8841  }
  8842  
  8843  #define is_st_bs(s, rr, mm) (((mm) != ((uint64_t)-1)) && (((s).overlap_num + mm) >= ((s).occ_0)) && ((((s).occ_0*(rr) + (s).overlap_num)) >= ((s).occ_0)))
  8844  
  8845  void generate_haplotypes_naive_HiFi(haplotype_evdience_alloc* hap, overlap_region_alloc* overlap_list, double up, UC_Read* g_read, uint64_t multi_check, double st_rate, uint64_t st_max)
  8846  {
  8847      // fprintf(stderr, "[M::%s::] Done\n", __func__);
  8848      if(hap->length == 0) return;
  8849      uint64_t k, l, i, o, *a, ii, m_snp_stat, m_list, m_off;
  8850      int64_t z; 
  8851      SnpStats *s = NULL, *t = NULL;
  8852  
  8853      for (k = 1, l = 0, i = m_snp_stat = m_list = 0; k <= hap->snp_stat.n; ++k) {///filter snps
  8854          if(k == hap->snp_stat.n || hap->snp_stat.a[k].site != hap->snp_stat.a[l].site) {
  8855              if((l > 0) && (hap->snp_stat.a[l].site == (hap->snp_stat.a[l-1].site + 1))) {
  8856                  l = k; continue;
  8857              }
  8858              if((k < hap->snp_stat.n) && ((hap->snp_stat.a[l].site+1) == hap->snp_stat.a[k].site)) {
  8859                  l = k; continue;
  8860              }
  8861  
  8862              for (; i < hap->length && hap->list[i].site != hap->snp_stat.a[l].site; i++);
  8863              assert(i < hap->length && hap->list[i].site == hap->snp_stat.a[l].site);
  8864              m_off = l - m_snp_stat; 
  8865              for (; i < hap->length && hap->list[i].site == hap->snp_stat.a[l].site; i++) {
  8866                  assert(hap->list[i].overlapSite>=l && hap->list[i].overlapSite < k);
  8867                  // assert(hap->snp_stat.a[hap->list[i].overlapSite].site==hap->list[i].site);
  8868                  hap->list[m_list] = hap->list[i]; hap->list[m_list++].overlapSite -= m_off;
  8869              }
  8870          
  8871              for (; l < k; l++) hap->snp_stat.a[m_snp_stat++] = hap->snp_stat.a[l];
  8872          }
  8873      }
  8874      hap->snp_stat.n = m_snp_stat; hap->length = m_list;
  8875      if(hap->snp_stat.n == 0 || hap->length == 0) return;
  8876  
  8877      // for (k = 0; k < hap->snp_stat.n; k++) {
  8878      //     s = &(hap->snp_stat.a[k]); if(s->site != 1502) continue;
  8879      //     fprintf(stderr, "[M::%s] site::%u, occ_0::%u, occ_1::%u, occ_2::%u, is_homopolymer::%u\n", __func__, s->site, s->occ_0, s->occ_1, s->occ_2, s->is_homopolymer);
  8880      //     prt_sub_read(g_read->seq, g_read->length, s->site, 25);
  8881      //     for (i = 0; i < overlap_list->length; i++) {
  8882      //         if(/**overlap_list->list[i].is_match == 1 &&**/ overlap_list->list[i].x_pos_s <= s->site && s->site <= overlap_list->list[i].x_pos_e) {
  8883      //             fprintf(stderr, "%.*s\tis_match::%u\tid::%u\n", (int)Get_NAME_LENGTH(R_INF, overlap_list->list[i].y_id), Get_NAME(R_INF, overlap_list->list[i].y_id), overlap_list->list[i].is_match, overlap_list->list[i].y_id);
  8884      //         }   
  8885      //     }
  8886      // }
  8887      
  8888  
  8889      hap->snp_srt.n = 0;
  8890      radix_sort_haplotype_evdience_id_srt(hap->list, hap->list + hap->length);
  8891      for (k = 1, l = 0; k <= hap->length; ++k) {  
  8892          if (k == hap->length || hap->list[k].overlapID != hap->list[l].overlapID) {
  8893              for (i = l, o = 0; i < k; i++) {
  8894                  if(hh_tp(hap->list[i])!=1) continue;///mismatch
  8895                  s = &(hap->snp_stat.a[hap->list[i].overlapSite]); 
  8896                  assert(s->site == hap->list[i].site);
  8897                  if(s->occ_0 < 2 || s->occ_1 < 2) continue;
  8898                  if(is_st_bs((*s), st_rate, st_max)) continue;
  8899                  if(s->occ_0 >= asm_opt.s_hap_cov && s->occ_1 >= asm_opt.infor_cov) o++;///allels must be real
  8900              }
  8901  
  8902              // if(overlap_list->list[hap->list[l].overlapID].y_id == 4378830 || overlap_list->list[hap->list[l].overlapID].y_id == 4378829 || overlap_list->list[hap->list[l].overlapID].y_id == 4378799) {
  8903              //     fprintf(stderr, "[M::%s-id::%u] o->%lu(%c), l::%lu\n", __func__, overlap_list->list[hap->list[l].overlapID].y_id, o, "+-"[overlap_list->list[hap->list[l].overlapID].y_pos_strand], l);
  8904              //     for (i = l; i < k; i++) {
  8905              //         if(hh_tp(hap->list[i])!=1) continue;///mismatch
  8906              //         s = &(hap->snp_stat.a[hap->list[i].overlapSite]); 
  8907              //         assert(s->site == hap->list[i].site);
  8908              //         if(s->occ_0 < 2 || s->occ_1 < 2) continue;
  8909              //         if(is_st_bs((*s), st_rate, st_max)) continue;
  8910              //         if(s->occ_0 >= asm_opt.s_hap_cov && s->occ_1 >= asm_opt.infor_cov) {
  8911              //             fprintf(stderr, "[M::%s] site::%u, occ_0::%u, occ_1::%u, occ_2::%u, is_homopolymer::%u\n", __func__, s->site, s->occ_0, s->occ_1, s->occ_1, s->is_homopolymer);
  8912              //             prt_sub_read(g_read->seq, g_read->length, s->site, 50);
  8913              //         }
  8914              //     }
  8915              // } 
  8916              // else {
  8917              //     for (i = l, o = 0; i < k; i++) {
  8918              //         if(hh_tp(hap->list[i])!=0) continue;///mismatch
  8919              //         s = &(hap->snp_stat.a[hap->list[i].overlapSite]); 
  8920              //         assert(s->site == hap->list[i].site);
  8921              //         if(s->occ_0 < 2 || s->occ_1 < 2) continue;
  8922              //         if(s->occ_0 >= asm_opt.s_hap_cov && s->occ_1 >= asm_opt.infor_cov) {
  8923              //             if(s->site == 7878 || s->site == 9682) {
  8924                          
  8925              //                 fprintf(stderr, "***[M::%s] site::%u, rid::%u\t%.*s\n", __func__, s->site, overlap_list->list[hap->list[l].overlapID].y_id, (int)Get_NAME_LENGTH(R_INF, overlap_list->list[hap->list[l].overlapID].y_id), 
  8926              //                     Get_NAME(R_INF, overlap_list->list[hap->list[l].overlapID].y_id));
  8927              //                 prt_sub_cigar(&(overlap_list->list[hap->list[l].overlapID]), g_read->length, s->site, 50);
  8928              //             }
  8929              //             // o++;///allels must be real
  8930              //             // fprintf(stderr, "[M::%s] site::%u, occ_0::%u, occ_1::%u, occ_2::%u, is_homopolymer::%u\n", __func__, s->site, s->occ_0, s->occ_1, s->occ_1, s->is_homopolymer);
  8931              //             // prt_sub_read(g_read->seq, g_read->length, s->site, 50);
  8932              //         }
  8933              //     }
  8934              // }
  8935  
  8936              // if(overlap_list->list[hap->list[l].overlapID].y_id == 20835) {
  8937              //     fprintf(stderr, "***0***[M::%s-id::%u] o->%lu\n", __func__, overlap_list->list[hap->list[l].overlapID].y_id, o);
  8938              // }
  8939  
  8940              if(o > 0) {
  8941                  o = ((uint32_t)-1) - o;
  8942                  o <<= 32; o += l; 
  8943                  kv_push(uint64_t, hap->snp_srt, o);
  8944              }
  8945              l = k;
  8946          }
  8947      }
  8948  
  8949      // fprintf(stderr, "[M::%s] snp_srt.n->%lu\n", __func__, ((uint64_t)hap->snp_srt.n));
  8950      
  8951      if (hap->snp_srt.n > 0) {
  8952          radix_sort_bc64(hap->snp_srt.a, hap->snp_srt.a + hap->snp_srt.n);///sort by how many snps in one overlap
  8953          for (k = 0; k < hap->snp_srt.n; k++) {
  8954              o = 0; l = (uint32_t)hap->snp_srt.a[k];
  8955              for (i = l; i < hap->length && hap->list[i].overlapID == hap->list[l].overlapID; i++) {
  8956                  if(hh_tp(hap->list[i])!=1) continue;
  8957                  s = &(hap->snp_stat.a[hap->list[i].overlapSite]);
  8958                  if(s->occ_0 < 2 || s->occ_1 < 2) continue;
  8959                  if(is_st_bs((*s), st_rate, st_max)) continue;
  8960                  if(s->occ_0 >= asm_opt.s_hap_cov && s->occ_1 >= asm_opt.infor_cov) {
  8961                      o++;
  8962                      // if(overlap_list->list[hap->list[l].overlapID].y_id == 20835) {
  8963                      //     fprintf(stderr, "[M::%s-id::%u] occ_0->%u, occ_1->%u, occ_2->%u, site->%u\n", __func__, overlap_list->list[hap->list[l].overlapID].y_id, s->occ_0, s->occ_1, s->occ_2, s->site);
  8964                      // }
  8965                  }
  8966              }
  8967              // if(overlap_list->list[hap->list[l].overlapID].y_id == 4378830 || overlap_list->list[hap->list[l].overlapID].y_id == 4378829) {
  8968              //  fprintf(stderr, "***1***[M::%s-id::%u] o->%lu, l->%lu\n", __func__, overlap_list->list[hap->list[l].overlapID].y_id, o, l);
  8969              // }
  8970              if(o == 0) continue;
  8971  
  8972              ii = hap->list[l].overlapID;
  8973              if(overlap_list->list[ii].is_match == 1) overlap_list->list[ii].is_match = 2;
  8974              for (i = l; i < hap->length && hap->list[i].overlapID == hap->list[l].overlapID; i++) {
  8975                  if(hh_tp(hap->list[i])==1){

// ===== hifiasm 0.25.0 Correct.cpp lines 9385-9400: same thresholds elsewhere =====
  9385      haplotype_evdience *iz = NULL; int64_t in, ik, n0 = ai->occ_0, n1 = ai->occ_1, f = 0; 
  9386      iz = za + ai->non_homopolymer_num; in = ai->homopolymer_num - ai->non_homopolymer_num;
  9387  
  9388      for (ik = 0; ik < in; ik++) {
  9389          if(!hh_hp(iz[ik])) continue;
  9390          if(hh_tp(iz[ik]) == 0) {
  9391              ai->occ_0 -= iz[ik].cov;
  9392          } else if(iz[ik].overlapSite == id){
  9393              ai->occ_1 -= iz[ik].cov;
  9394          }
  9395      }
  9396      if((ai->occ_0 < 2 || ai->occ_1 < 2) || (!(ai->occ_0 >= asm_opt.s_hap_cov && ai->occ_1 >= asm_opt.infor_cov))) f = 1;
  9397      ai->occ_0 = n0; ai->occ_1 = n1;
  9398      // if((sec_check) && (((n0)<=((n0+n1)*0.333333)) || ((n1)<=((n0+n1)*0.333333)))) f = 1;
  9399      return f;
  9400  }

// ===== hifiasm 0.25.0 CommandLines.cpp lines 325-340: defaults incl. infor_cov = s_hap_cov = 3 =====
   325      asm_opt->n_weight = 3;
   326      asm_opt->is_alt = 0;
   327      asm_opt->misjoin_len = 500000;
   328      asm_opt->scffold = 0;
   329      asm_opt->dp_min_len = 2000;
   330      asm_opt->dp_e = 0.0025;
   331      asm_opt->hg_size = -1;
   332      asm_opt->kpt_rate = -1;
   333      asm_opt->infor_cov = 3;
   334      asm_opt->s_hap_cov = 3;
   335      asm_opt->ul_error_rate = 0.2/**0.15**/;
   336      asm_opt->ul_error_rate_low = 0.1;
   337      asm_opt->ul_error_rate_hpc = 0.2;
   338      asm_opt->ul_ec_round = 3;
   339      asm_opt->is_dbg_het_cnt = 0;
   340      asm_opt->is_low_het_ul = 0;

