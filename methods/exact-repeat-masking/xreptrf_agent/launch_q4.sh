cd /home/toki/tmp/xreptrf_agent || exit 1
setsid nohup bash q4.sh > q4.log 2>&1 < /dev/null &
echo PID $!
sleep 20; cat q4.log; ls q4/fa | head -30; uptime