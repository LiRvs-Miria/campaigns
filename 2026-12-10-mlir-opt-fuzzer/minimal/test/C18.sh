#!/bin/sh
f="$1"
OPT=/home/odot/github/llvm-project/build-fuzzer/bin/mlir-opt
"$OPT" "$f" >/dev/null 2>&1 || exit 0
out=/tmp/opencode/minimal-$$.err
"$OPT" --pass-pipeline='builtin.module(remove-dead-values)' "$f" >"$out" 2>&1
if grep -qF 'branch has 1 operands for successor #0, but target block has 0' "$out"; then
  rm -f "$out"
  exit 1
fi
rm -f "$out"
exit 0
