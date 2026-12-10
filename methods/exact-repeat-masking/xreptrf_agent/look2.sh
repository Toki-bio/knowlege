#!/bin/bash
set -euo pipefail
F=/home/toki/tmp/trf_study/build_patched/src/tr30dat.c
awk '/GetTopPeriods/{print FILENAME": "FNR": "$0}' $F
awk '/^void GetTopPeriods|^int GetTopPeriods|GetTopPeriods\(.*\)$/{s=FNR} s && FNR>=s && FNR<s+110{print FNR": "$0}' $F | head -130
