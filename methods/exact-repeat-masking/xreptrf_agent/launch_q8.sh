cd /home/toki/tmp/xreptrf_agent || exit 1
ps -eo pid,etime,args | awk '/[x]reptrf_rep|[t]rf_patched/' | head -20
setsid nohup bash q8.sh > q8.log 2>&1 < /dev/null &
echo PID $!
sleep 15; cat q8.log; uptime
