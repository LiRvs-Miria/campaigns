#!/bin/sh
f="$1"
ulimit -c 0
mkdir -p /tmp/opencode/trash
out=/tmp/opencode/minimal-$$.log
"/home/odot/github/llvm-project/build-fuzzer/bin/mlir-opt-fuzzer" "$f" -runs=1 -artifact_prefix=/tmp/opencode/trash/ -ignore_remaining_args=1 --pipeline='rdv-privatize-cse' >"$out" 2>&1
if grep -qF 'post-pipeline verification failed' "$out"; then
  rm -f "$out"
  exit 1
fi
rm -f "$out"
exit 0
