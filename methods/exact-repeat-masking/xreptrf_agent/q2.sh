#!/bin/bash
# per-record content: TRF rows (full run) and xrep2 rows (b run) for every record; output rec_content_{dar,eeu}.tsv
set -euo pipefail
W=/home/toki/tmp/xreptrf_agent; cd $W || exit 1
S=/home/toki/tmp/xreptrf
E=$( (ls -d /home/toki/*/envs/sinederella /opt/*/envs/sinederella 2>/dev/null || true) | head -1); echo env $E; export PATH=$E/bin:$PATH
uptime
for g in dar eeu; do
 # merged TRF bp per record
 awk -F'\t' 'BEGIN{OFS="\t"} $4=="trf"{print $1,$2,$3}' $S/${g}_full/tandem.tsv | sort -k1,1 -k2,2n | bedtools merge > trf_merged_$g.bed
 awk '{m[$1]+=$3-$2} END{for(c in m) print c"\t"m[c]}' trf_merged_$g.bed > m_$g.tsv
 # rows: n, summed row bp, bp-weighted mean identity, bp share with period>=100, bp share period<=6, max row len
 awk -F'\t' 'BEGIN{OFS="\t"} $4=="trf"{c=$1; L=$3-$2; n[c]++; s[c]+=L; id[c]+=L*$7; if($5>=100)p100[c]+=L; if($5<=6)p6[c]+=L; if(L>mx[c])mx[c]=L}
   END{for(c in n) printf "%s\t%d\t%d\t%.1f\t%.3f\t%.3f\t%d\n",c,n[c],s[c],id[c]/s[c],p100[c]/s[c],p6[c]/s[c],mx[c]}' $S/${g}_full/tandem.tsv > r_$g.tsv
 # xrep2 tandem rows per record: bp, bp with ident>=0.90, bp frac>=0.99, bp len>=5000, longest row
 awk -F'\t' '$4=="tandem"{c=$1;L=$3-$2; b[c]+=L; if($7>=0.90)i[c]+=L; if($8>=0.99)f[c]+=L; if(L>=5000)l[c]+=L; if(L>mx[c]){mx[c]=L;mi[c]=$7;mf[c]=$8;mp[c]=$6}}
   END{for(c in b) printf "%s\t%d\t%d\t%d\t%d\t%d\t%s\t%s\t%s\n",c,b[c],i[c],f[c],l[c],mx[c],mp[c],mi[c],mf[c]}' $S/${g}_b/xrep2_tandem.bed > x_$g.tsv
 [ $g = dar ] && T=$S/dar_full/times.tsv || T=$S/eeu_full/times.tsv
 awk -F'\t' 'BEGIN{OFS="\t"; print "record","len","sec","s_per_Mb","trf_merged_bp","trf_frac","trf_rows","row_bp_sum","overlap_x","ident_w","share_p100","share_p6","max_row","x_bp","x_bp_id90","x_bp_fr99","x_bp_len5k","x_maxrow","x_maxrow_period","x_maxrow_ident","x_maxrow_frac"}
   FILENAME~/^m_/{m[$1]=$2;next} FILENAME~/^r_/{r[$1]=$2"\t"$3"\t"$4"\t"$5"\t"$6"\t"$7; rs[$1]=$3;next} FILENAME~/^x_/{x[$1]=$2"\t"$3"\t"$4"\t"$5"\t"$6"\t"$7"\t"$8"\t"$9;next}
   {c=$1; mm=m[c]+0; ro=(c in r)?r[c]:"0\t0\t0\t0\t0\t0"; split(ro,a,"\t"); ov=(mm>0)?a[2]/mm:0;
    printf "%s\t%d\t%.1f\t%.1f\t%d\t%.3f\t%s\t%s\t%.2f\t%s\t%s\t%s\t%s\t%s\n",c,$2,$3,$3/$2*1e6,mm,mm/$2,a[1],a[2],ov,a[3],a[4],a[5],a[6],(c in x)?x[c]:"0\t0\t0\t0\t0\t.\t.\t."}' m_$g.tsv r_$g.tsv x_$g.tsv $T > rec_content_$g.tsv
 echo "== $g slowest 15"; head -16 rec_content_$g.tsv | column -t
done
rm -f m_*.tsv r_*.tsv x_*.tsv
