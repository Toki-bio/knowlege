#!/bin/bash
# waitfor.sh FILE PATTERN MAXSEC : wait until FILE has a line matching PATTERN (awk regex)
f=$1; p=$2; m=${3:-540}; t=0
while [ $t -lt $m ]; do
 if [ -f "$f" ] && awk -v p="$p" '$0~p{x=1} END{exit !x}' "$f"; then break; fi
 sleep 20; t=$((t+20))
done
uptime; cat "$f"
