cd /home/toki/tmp/xreptrf_agent || exit 1
setsid nohup bash q7.sh > q7.log 2>&1 < /dev/null &
echo PID $!
sleep 30; cat q7.log; uptime
