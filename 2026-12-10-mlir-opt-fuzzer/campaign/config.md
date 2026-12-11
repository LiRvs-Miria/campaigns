# Campaign 2026-12-10 — mlir-opt-fuzzer × mlir-mutator

Four closed pipelines × 1 h each, fresh seed corpus, crash-continue (`-fork` mode).
Result summary: all four `rc=0`; 171 crash artifacts, all produced during the
pre-fuzz seed scan; 0 new crashes in ~4.38 M mutation execs afterwards.
Triage: 23 classes, minimal repros in `../minimal/` (see `../minimal/README.md`).

## mlir-opt-fuzzer provenance

- repo: `~/github/llvm-project` (worktree), branch `mlir-opt-fuzzer`
- HEAD: `ed8631602d10` 2026-12-09 07:43 UTC — "[mlir][mlir-opt-fuzzer] Make the findings oracle more precise"
- base: upstream `main` @ `06a05bfb077f` (rebased onto latest `upstream/main` on 2026-12-10 before pushing; campaign itself ran on base `3c6d1fb114a6`)
- target commits on top of base: `cfa1b851..ed863160` (target, lit tests, mutator hook, `--verify-failure-as-finding` [later removed], docs, oracle precision)
- build: `build-fuzzer/` (ninja), `CMAKE_BUILD_TYPE=Release`, clang++ 22.1.8 (Debian)
- binary: `build-fuzzer/bin/mlir-opt-fuzzer`, built 2026-12-09 08:01 UTC
- binary SHA-256: `4839f175235d1741a4e8469b914d4fc375e0d8dffb8eda95263566b302d336d7` (404,704,536 bytes)
- linked mutator: `MLIR_OPT_FUZZER_MUTATOR_LIBS` = whole-archive `libMutatorFuzzerAdapter.a` + `libMutatorCore.a` + `libMutatorSeedDialect.a` (from `~/github/mlir-mutator/build/`)

### Post-campaign oracle fix (applied 2026-12-10, after this campaign ran)

The "error reported but the pipeline succeeded" branch now re-verifies the
output: if `verify()` succeeds, a benign refusal diagnostic (e.g. the wasmssa
symbol setter declining a visibility change) is **not** a finding; if it
fails, the finding is kept. Committed on branch `mlir-opt-fuzzer` as
`d37050480401` (rebased onto `06a05bfb077f`; was `f9b2f3f1ca18` before the
rebase, pushed 2026-12-10; files: `mlir/tools/mlir-opt-fuzzer/mlir-opt-fuzzer.cpp`, docs, one
new lit test `benign-error-diagnostic.mlir`). Rebuilt binary SHA-256:
`59d3af097ae056f50aa183930f330f4b635c0d3335851e1b42116e38643a2a43`
(2026-12-10, post-rebase; re-validated C00/C13 and the lit test on this build). Class C00 (46 artifacts) stops being a finding from the
next campaign on; C13/C16/C17/C22/C23 re-validated as findings with the fixed
binary.

### Oracle semantics (as of `ed8631602d10`)

No `--verify-failure-as-finding` option anymore (added in `bd81aec`, removed in
`ed863160`). Fixed three-way behavior per input:

1. unparseable / fails parse-time verification → rejected input, not a finding;
2. pipeline fails gracefully with a diagnostic → polite exit, not a finding;
3. findings (abort → libFuzzer crash):
   - `pass pipeline signalled failure (no diagnostic)`
   - `pass reported an error but the pipeline succeeded`
   - `post-pipeline verification failed` (per-pass verifier is disabled;
     the final `verify(*module)` must succeed — this is unconditional)

## mlir-mutator provenance

- repo: `git@github.com:LiRvs-Miria/mlir-mutator.git`, local `~/github/mlir-mutator`
- HEAD: `483f6670645f0647dbdd8de8bfdcc6e16783d841` 2026-12-07 06:23 UTC — "Format mutation statistics report and terminate IR output with newline"
- worktree clean at library build time; linked static libs built 2026-12-08 01:39 UTC (after HEAD ⇒ corresponds to `483f667`)
- correction: an earlier draft of this file said `7722b73`; the libs postdate that commit. Verified: HEAD + clean tree + lib mtimes.

## Environment

- Linux 6.12.121+deb13-amd64 x86_64 (Debian 13), 16 CPUs, 15 GiB RAM
- compiler: Debian clang 22.1.8 (`/usr/bin/clang++`)

## Pipelines (`MlirOptFuzzerPipelines.def`, closed vocabulary)

| slug | pipeline |
|---|---|
| `cse` | `func.func(cse)` |
| `canonicalize` | `func.func(canonicalize)` |
| `remove-dead-values` | `remove-dead-values` |
| `rdv-privatize-cse` | `symbol-privatize,remove-dead-values,func.func(cse)` |

## Campaign configuration

- launcher: `campaign/run.sh`; per slug:
  `-seed=1 -fork=3 -ignore_crashes=1 -ignore_ooms=1 -ignore_timeouts=1 -max_total_time=3600 -max_len=4096 -print_final_stats=1`
  corpus dir + seed dir as inputs, `-artifact_prefix=runs/<slug>/artifacts/`
- `-fork` mode is what makes crash-continue work (`-ignore_crashes` is fork-mode-only)
- seed corpus: all `.mlir` under `mlir/test` (upstream tree @ the fuzzer base), flattened: 3401 files, 40 MB,
  content SHA-1 `20321aec295c49ee980bb10da63951c34b1abfa1` (not stored in this repo — see `MANIFEST.md`)
- layout: `runs/<slug>/corpus` (not stored), `runs/<slug>/artifacts`, `runs/<slug>/log`; `campaign/status.log` records rc/elapsed
- exec totals: cse 1,313,653 · canonicalize 971,666 · remove-dead-values 994,290 · rdv-privatize-cse 1,099,455
- corpus end sizes (units): cse 3605 · canonicalize 4095 · remove-dead-values 3997 · rdv-privatize-cse 3420
