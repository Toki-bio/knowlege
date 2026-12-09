# input: bedtools -wao of reference arrays (period in column PC) vs xrep2 tandem rows (period in column XC); last col = overlap
# per reference row (key = first 3 cols): best-overlap xrep2 row; classify same/multiple/other/none
{ k=$1 SUBSEP $2 SUBSEP $3; if(!(k in rp)){ rp[k]=$PC; n++ } if($NF>bo[k]){ bo[k]=$NF; xp[k]=$XC } }
END{ for(k in rp){ r=rp[k]+0; x=xp[k]+0
    if(!(k in xp)||x==0){ c="none" }
    else { q=(x>r)?x/r:r/x; m=int(q+0.5); if(m==1 && (q-1)<=0.05) c="same"; else if(m>=2 && (q-m)/m<=0.05 && (m-q)/m<=0.05) c="multiple"; else c="other" }
    cnt[c]++ }
  printf "reference arrays %d:", n; for(c in cnt) printf " %s %d (%.1f %%)", c, cnt[c], 100*cnt[c]/n; printf "\n" }
