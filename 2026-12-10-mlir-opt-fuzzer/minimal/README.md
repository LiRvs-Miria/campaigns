# Campaign 2026-12-10 minimal repros

> Provenance: mlir-opt-fuzzer `ed8631602d10` (branch `mlir-opt-fuzzer`, base upstream `3c6d1fb114a6`) + mlir-mutator `483f667` — see `../campaign/config.md`.
> The C01–C21 repro commands only need a stock upstream `mlir-opt`; the fuzzer/mutator versions matter for C22/C23 (oracle-only classes).

One minimal reproducer per finding class; the full mapping from the 171 artifacts to classes is `../triage/classes.json`.
Tester scripts: `test/C*.sh` (exit 1 = still reproduces). `mlir-reduce` fatally crashes on C01/C10/C11; those were reduced with `ddmin.py` (line-level delta debugging) instead.

| Class | Artifacts | Repro file | Bytes | Representative artifact | Verifier error | Repro command |
|---|---|---|---|---|---|---|
| C01 | 1 | repro/C01.mlir | 537 | `crash-9d9f7df1d7e1ae…` | 'vector.mask' op expects only one operation to mask | `mlir-opt --pass-pipeline='builtin.module(func.func(canonicalize))' repro/C01.mlir` |
| C02 | 1 | repro/C02.mlir | 681 | `crash-84a4f9690e2d86…` | 'acc.loop' op expected private as defining op | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C02.mlir` |
| C03 | 2 | repro/C03.mlir | 653 | `crash-837a05060c818c…` | 'acc.parallel' op expected firstprivate as defining op | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C03.mlir` |
| C04 | 1 | repro/C04.mlir | 710 | `crash-1b1e904ca1dd58…` | 'acc.parallel' op expected private as defining op | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C04.mlir` |
| C05 | 3 | repro/C05.mlir | 663 | `crash-5279c337c1b683…` | 'acc.parallel' op expected reduction as defining op | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C05.mlir` |
| C06 | 1 | repro/C06.mlir | 1503 | `crash-5dcfcd892e3063…` | 'llvm.call' op expected var_callee_type to return void | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C06.mlir` |
| C07 | 1 | repro/C07.mlir | 577 | `crash-5d73709c800ade…` | 'omp.simd' op loop wrapper does not contain exactly one nested op | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C07.mlir` |
| C08 | 2 | repro/C08.mlir | 721 | `crash-68bbe16f392049…` | 'omp.target' op SPMD kernel must capture an 'omp.loop_nest' operation | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C08.mlir` |
| C09 | 10 | repro/C09.mlir | 733 | `crash-899de2504adf0d…` | 'omp.wsloop' op loop wrapper does not contain exactly one nested op | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C09.mlir` |
| C10 | 2 | repro/C10.mlir | 528 | `crash-014a076460ccb6…` | 'spirv.ARM.Graph' op there should be at least one result | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C10.mlir` |
| C11 | 3 | repro/C11.mlir | 262 | `crash-f7047dea25da08…` | 'spirv.ReturnValue' op returns N value but enclosing function requires N results | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C11.mlir` |
| C12 | 1 | repro/C12.mlir | 309 | `crash-5418726e5e9f70…` | expect data entry operation as defining op | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C12.mlir` |
| C13 | 10 | repro/C13.mlir | 211 | `crash-c2cdf782c54707…` | expect data entry/exit operation or acc.getdeviceptr as defining op | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C13.mlir` |
| C14 | 7 | repro/C14.mlir | 333 | `crash-c0b31620761e0f…` | expected children ops to implement TransformOpInterface | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C14.mlir` |
| C15 | 1 | repro/C15.mlir | 544 | `crash-8068da50e48cb0…` | expected three operations in atomic.capture region (one terminator, and two atomic ops) | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C15.mlir` |
| C16 | 1 | repro/C16.mlir | 988 | `crash-56373a4cb3751e…` | null operand found | `mlir-opt --pass-pipeline='builtin.module(symbol-privatize,remove-dead-values,func.func(cse))' repro/C16.mlir` |
| C17 | 5 | repro/C17.mlir | 2052 | `crash-e037cc8783f207…` | 'omp.target' op SPMD kernel must capture an 'omp.loop_nest' operation | `mlir-opt --pass-pipeline='builtin.module(remove-dead-values)' repro/C17.mlir` |
| C18 | 2 | repro/C18.mlir | 418 | `crash-7a94cbcdc892ed…` | branch has N operands for successor #N, but target block has N | `mlir-opt --pass-pipeline='builtin.module(remove-dead-values)' repro/C18.mlir` |
| C19 | 1 | repro/C19.mlir | 359 | `crash-2aa72dd73823e6…` | expect data entry/exit operation or acc.getdeviceptr as defining op | `mlir-opt --pass-pipeline='builtin.module(remove-dead-values)' repro/C19.mlir` |
| C20 | 1 | repro/C20.mlir | 341 | `crash-4f826c35ad2dbf…` | expected children ops to implement TransformOpInterface | `mlir-opt --pass-pipeline='builtin.module(remove-dead-values)' repro/C20.mlir` |
| C21 | 1 | repro/C21.mlir | 988 | `crash-56373a4cb3751e…` | null operand found | `mlir-opt --pass-pipeline='builtin.module(remove-dead-values)' repro/C21.mlir` |
| C22 | 2 | repro/C22.mlir | 2503 | `crash-4bef285501c051…` | oracle-only (oracle parse wraps a top-level module one level deeper) | `(fuzzer-only) mlir-opt-fuzzer --pipeline=rdv-privatize-cse repro/C22.mlir` |
| C23 | 66 | repro/C23.mlir | 272 | `crash-8516162bb82a1f…` | oracle-only (oracle parse wraps a top-level module one level deeper) | `(fuzzer-only) mlir-opt-fuzzer --pipeline=rdv-privatize-cse repro/C23.mlir` |

## Mechanism notes

- C13/C19/C12 (acc), C22/C23 (omp.target_data): `remove-dead-values` replaces results of "dead"
  `acc.create` / `omp.map.info` with `ub.poison`, breaking the structural constraints of
  `dataOperands` / `map_entries`. Oracle error text (extracted from the Diagnostic under lldb):
  "expect data entry/exit operation or acc.getdeviceptr as defining op",
  "map argument is not a map entry operation".
- C14/C20 (transform): `symbol-privatize` marks `transform.named_sequence` symbols private; the
  `transform.include` reference across named sequences is then removed/rewritten by RDV
  -> "expected children ops to implement TransformOpInterface".
- C01 (vector.mask): canonicalization folds the destination `tensor.cast` into the masked
  `vector.transfer_write`, leaving a second op inside the single-op mask region.
- C09/C07 (omp wrappers): privatize+RDV removes the single nested loop op of `omp.wsloop`/`omp.simd`.
- C17/C18/C21 (RDV alone reproduces): RDV removes the `omp.loop_nest` captured by `omp.target` /
  rewrites branch operands inconsistently / breaks SSA uses ("null operand found").
- C16/C21: the same artifact crashed both pipelines; C16 under the full rdv pipeline,
  C21 under `remove-dead-values` alone.
- C00 (46 artifacts, CLOSED): the wasm `setVisibility` setter refuses private visibility with
  `emitOpError` but leaves the IR valid; the oracle counted any error diagnostic as a finding
  -> false positive, not an upstream bug. Oracle precision issue, fixed in `d37050480401`
  (the branch now re-verifies the output before treating an error diagnostic as a finding).
  The reproducer lives on as the upstream regression test
  `mlir/test/mlir-opt-fuzzer/benign-error-diagnostic.mlir`; `repro/C00.mlir` and `test/C00.sh`
  are retired from this package.
- C22/C23 (68 artifacts): reproduce only under the oracle. The oracle's `parseSourceString<ModuleOp>`
  wraps a top-level `module {}` one level deeper (confirmed under lldb), so module-anchored passes
  run on the wrapper. The equivalent mlir-opt invocation with an explicitly wrapped module does not
  fail -> harness divergence, keep local for now.
