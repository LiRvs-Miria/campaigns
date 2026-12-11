#!/usr/bin/env bash
# Reproduces the 2026-12-10 run. Scratch tree ($BASE) uses the same per-slug
# layout as runs/ in this repo; status.log is copied into campaign/ afterwards.
set -u
BASE=${BASE:-/tmp/opencode/campaign-2026-12-10}
FUZZER=/home/odot/github/llvm-project/build-fuzzer/bin/mlir-opt-fuzzer
for slug in cse canonicalize remove-dead-values rdv-privatize-cse; do
  mkdir -p "$BASE/$slug/corpus" "$BASE/$slug/artifacts"
  (
    start=$(date +%s)
    "$FUZZER" "$BASE/$slug/corpus" "$BASE/seeds" \
      -seed=1 -fork=3 -ignore_crashes=1 -ignore_ooms=1 -ignore_timeouts=1 \
      -max_total_time=3600 -max_len=4096 -print_final_stats=1 \
      -artifact_prefix="$BASE/$slug/artifacts/" \
      -ignore_remaining_args=1 --pipeline="$slug" \
      > "$BASE/$slug/log" 2>&1
    rc=$?
    end=$(date +%s)
    echo "$slug rc=$rc elapsed=$((end-start))s" >> "$BASE/status.log"
  ) &
done
wait
echo "all done at $(date -Is)" >> "$BASE/status.log"
