cd /home/toki/tmp/xreptrf_agent/sce || exit 1
setsid nohup bash ../s_sce3.sh > s_sce3.log 2>&1 < /dev/null &
echo PID3 $!
setsid nohup bash ../s_sce4.sh > s_sce4.log 2>&1 < /dev/null &
echo PID4 $!
sleep 20; cat s_sce3.log; uptime
