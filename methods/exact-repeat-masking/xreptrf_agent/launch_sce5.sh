cd /home/toki/tmp/xreptrf_agent/sce || exit 1; setsid nohup bash ../s_sce5.sh > s_sce5.log 2>&1 < /dev/null & echo PID $!; uptime; cat times1.tsv | awk "/h1|h2/"
