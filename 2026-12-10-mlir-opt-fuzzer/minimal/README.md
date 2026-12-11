# Campaign 2026-12-10 minimal repros

> Provenance: mlir-opt-fuzzer `ed8631602d10` (branch `mlir-opt-fuzzer`, base upstream `3c6d1fb114a6`) + mlir-mutator `483f667` — see `../campaign/config.md`.
> The C01–C21 repro commands only need a stock upstream `mlir-opt`; the fuzzer/mutator versions matter for C22/C23 (oracle-only classes).

Layout: `repro/` is the deliverable (one minimal input per class), `test/` holds the per-class interestingness tests, and `reduce/` holds the fallback reducer with its seeds, chunks and logs.

The full mapping from the 171 artifacts to classes is `../triage/classes.json`.
Tester scripts: `test/C*.sh` (exit 1 = still reproduces). `mlir-reduce` fatally crashes on C01/C10/C11; those were reduced with `reduce/ddmin.py` (line-level delta debugging) instead, and the reducer-crash evidence lives in `reduce/logs/`.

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
| C22 | 2 | repro/C22.mlir | 2503 | `crash-4bef285501c051…` | oracle-only; no stock `mlir-opt` repro | `(fuzzer-only) mlir-opt-fuzzer --pipeline=rdv-privatize-cse repro/C22.mlir` |
| C23 | 66 | repro/C23.mlir | 272 | `crash-8516162bb82a1f…` | oracle-only; no stock `mlir-opt` repro | `(fuzzer-only) mlir-opt-fuzzer --pipeline=rdv-privatize-cse repro/C23.mlir` |

## Disposition

- C01–C21: product findings, issue candidates (4 distinct patterns to file;
  the rest attach to #237126 / the RFC).
- C22/C23: oracle-only; kept local, pending a harness-side decision.
- C00: closed as an oracle false positive, fixed in `d37050480401`; the
  reproducer lives on as the upstream regression test
  `mlir/test/mlir-opt-fuzzer/benign-error-diagnostic.mlir` (`repro/C00.mlir`
  and `test/C00.sh` retired from this package).
