#!/bin/bash
cd /home/toki/tmp/trf_study || exit 1
cat gprof.sh; ls gprof | head; ls -la build_dbg/trf_dbg build_patched/src/ 2>&1 | head -30
