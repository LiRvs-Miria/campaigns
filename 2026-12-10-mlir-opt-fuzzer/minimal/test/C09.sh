#!/bin/sh
f="$1"
OPT=/home/odot/github/llvm-project/build-fuzzer/bin/mlir-opt
"$OPT" "$f" >/dev/null 2>&1 || exit 0
out=/tmp/opencode/minimal-$$.err
"$OPT" --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' "$f" >"$out" 2>&1
if grep -qF ''\''omp.wsloop'\'' op loop wrapper does not contain exactly one nested op' "$out"; then
  rm -f "$out"
  exit 1
fi
rm -f "$out"
exit 0
