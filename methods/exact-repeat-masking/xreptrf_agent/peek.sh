#!/bin/bash
cd /home/toki/tmp/xreptrf_agent || exit 1
uptime; cat q7.log; cat q11_dar.log; cat q11_eeu.log 2>/dev/null
ps -eo pid,ppid,etimes,args | awk '/[t]rf_patched/{n++} END{print "trf_patched procs:", n}'
ps -eo pid,ppid,etimes,args | awk '/[q]11.sh|[q]7.sh|[x]rep_trf_agent/'
