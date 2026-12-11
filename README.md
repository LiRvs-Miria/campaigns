# campaigns

Management repo for fuzzing campaigns against the MLIR pass-pipeline fuzzer
[mlir-opt-fuzzer](https://github.com/llvm/llvm-project/pull/239171) and the
out-of-tree mutation engine
[mlir-mutator](https://github.com/LiRvs-Miria/mlir-mutator).

One directory per campaign: configuration and provenance (`campaign/`:
`config.md`, `MANIFEST.md`, launcher `run.sh`, `status.log`), raw per-pipeline
artifacts and logs (`runs/<slug>/`), triage data (`triage/`), and the
minimal-reproducer package for the issue process (`minimal/`). Bulk data (seed
corpora, fuzzing corpora) is not stored; see each campaign's `MANIFEST.md` for
fingerprints and regeneration.

Findings follow the reporting flow agreed in the
[Fuzzing MLIR infrastructure](https://discourse.llvm.org/t/fuzzing-mlir-infrastructure/84855)
thread: cluster by root cause, minimize, deduplicate, file one issue per
motivated pattern, keep everything else local.

| Campaign | Pipelines | Findings | Status |
|---|---|---|---|
| [2026-12-10](2026-12-10-mlir-opt-fuzzer/) | cse, canonicalize, remove-dead-values, rdv-privatize-cse | 171 artifacts → 24 classes | triaged; issue process started |
