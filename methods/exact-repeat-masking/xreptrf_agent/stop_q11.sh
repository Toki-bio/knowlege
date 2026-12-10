#!/bin/bash
# stop my q11 run (hedgehog part) by its recorded PID 2834124 and its whole tree, to free cores for the Sceloporus case
cd /home/toki/tmp/xreptrf_agent || exit 1
tree(){ echo $1; for c in $(ps -o pid= --ppid $1); do tree $c; done; }
P=$(tree 2834124)
ps -o pid,ppid,etimes,args -p $(echo $P | tr ' ' ',')
kill $P 2>/dev/null; sleep 2
ps -eo pid,args | awk '/[s]12_eeu|[q]11.sh/'
echo "remaining trf_patched: $(ps -eo args | awk '/[t]rf_patched/' | wc -l)"
