cd /home/toki/tmp/xreptrf_agent/sce || exit 1
ls /home/toki/tmp/trf_study/build /home/toki/tmp/trf_study/build/src 2>/dev/null | awk '/trf/'
setsid nohup bash ../s_sce1.sh > s_sce1.log 2>&1 < /dev/null &
echo PID $!
sleep 25; cat s_sce1.log; cat times1.tsv; uptime
