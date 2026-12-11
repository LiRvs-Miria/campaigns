#!/bin/bash
REDUCE="$(cd "$(dirname "$0")" && pwd)"
MIN="$(dirname "$REDUCE")"
CAMPAIGN="$(dirname "$MIN")"
TRIAGE="$CAMPAIGN/triage/classes.json"
RUNS="$CAMPAIGN/runs"
RED=/home/odot/github/llvm-project/build-fuzzer/bin/mlir-reduce
one() {
  cid="$1"
  man=$(python3 -c "import json;m=json.load(open('$TRIAGE'));c=m['$cid'];print(c['rep'])")
  slug=$(python3 -c "import json;m=json.load(open('$TRIAGE'));k=m['$cid']['key'][0];print('rdv-privatize-cse' if k in ('ERR-DIAG',) else m['$cid']['key'][1].split('|')[0])")
  art="$RUNS/$slug/artifacts/$man"
  [ -f "$art" ] || art="$RUNS/canonicalize/artifacts/$man"
  timeout 1800 "$RED" --reduction-tree=test="$MIN/test/$cid.sh" -o "$MIN/repro/$cid.mlir" "$art" > "$REDUCE/logs/$cid.log" 2>&1
  echo "$cid rc=$? size=$(wc -c <"$MIN/repro/$cid.mlir" 2>/dev/null || echo MISSING)"
}
export -f one; export MIN REDUCE TRIAGE RUNS RED
for c in C00 C01 C02 C03 C04 C05 C06 C07 C08 C09 C10 C11 C12 C13 C14 C15 C16 C17 C18 C19 C20 C22 C23; do echo "$c"; done | xargs -P 8 -n 1 bash -c 'one "$0"'
echo "ALL DONE $(date -Is)"
