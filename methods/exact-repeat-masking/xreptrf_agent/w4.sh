bash /home/toki/tmp/xreptrf_agent/waitfor.sh /home/toki/tmp/xreptrf_agent/sce/s_sce4.log done 590
awk '/^h[12]/' /home/toki/tmp/xreptrf_agent/sce/times1.tsv
ps -eo pid,etimes,args | awk '/[t]rf_patched/'
