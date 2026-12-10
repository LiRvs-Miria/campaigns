#!/bin/bash
MIN="$(cd "$(dirname "$0")" && pwd)"
OPT=/home/odot/github/llvm-project/build-fuzzer/bin/mlir-opt
FZ=/home/odot/github/llvm-project/build-fuzzer/bin/mlir-opt-fuzzer
ulimit -c 0
P_RDV='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))'
P_RDVONLY='builtin.module(remove-dead-values)'
P_CANON='builtin.module(func.func(canonicalize))'
for cid in C01 C02 C03 C04 C05 C06 C07 C08 C09 C10 C11 C12 C13 C14 C15 C16 C17 C18 C19 C20 C21 C22 C23; do
  f="$MIN/repro/$cid.mlir"
  [ -s "$f" ] || { echo "$cid MISSING"; continue; }
  size=$(wc -c <"$f")
  sh "$MIN/test/$cid.sh" "$f" >/dev/null 2>&1; rc=$?
  [ "$rc" = "1" ] && inter=OK || inter=FAIL
  merr="(n/a)"
  case "$cid" in
    C22|C23)
      merr="(fuzzer-only)"
      printf 'module {\n' > /tmp/opencode/wrap-$cid.mlir; cat "$f" >> /tmp/opencode/wrap-$cid.mlir; echo '}' >> /tmp/opencode/wrap-$cid.mlir
      w=$("$OPT" --pass-pipeline="$P_RDV" /tmp/opencode/wrap-$cid.mlir 2>&1 >/dev/null | grep -m1 'error:')
      [ -n "$w" ] && merr="wrap-repro: $w"
      ;;
    C01) merr=$("$OPT" --pass-pipeline="$P_CANON" "$f" 2>&1 >/dev/null | grep -m1 'error:');;
    C17|C18|C21) merr=$("$OPT" --pass-pipeline="$P_RDVONLY" "$f" 2>&1 >/dev/null | grep -m1 'error:');;
    *) merr=$("$OPT" --pass-pipeline="$P_RDV" "$f" 2>&1 >/dev/null | grep -m1 'error:');;
  esac
  echo "$cid size=$size test=$inter :: ${merr:-none}"
done
