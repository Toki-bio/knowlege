cd /home/toki/tmp/xreptrf_agent || exit 1
setsid nohup bash -c 'bash q11.sh dar > q11_dar.log 2>&1; bash q11.sh eeu > q11_eeu.log 2>&1' > /dev/null 2>&1 < /dev/null &
echo PID $!
sleep 20; cat q11_dar.log; uptime
