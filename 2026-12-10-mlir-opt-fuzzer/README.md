# Campaign 2026-12-10 — mlir-opt-fuzzer × mlir-mutator

Four closed pipelines (`cse` / `canonicalize` / `remove-dead-values` / `rdv-privatize-cse`),
1 h each, `-fork=3` crash-continue, fresh seed corpus (old corpus discarded).
Result: all four runs exited `rc=0`; all 171 crash artifacts were produced during
the pre-fuzz seed scan; ~4.38 M mutation execs afterwards found nothing new.
Triaged into **24 classes**: C01–C21 are product findings, C22/C23 and C00 are tool (oracle)
bugs. C00 is retired, leaving 23 live minimal reproducers (see `minimal/README.md`).

Layout: `campaign/` holds how the campaign was defined and run; `runs/` holds the raw
fuzzer output; `triage/` holds the derived class mapping; `minimal/` holds the
deliverable reproducers plus the `reduce/` fallback machinery and its evidence.

## Directory tree

```
2026-12-10-mlir-opt-fuzzer/
├── README.md             ← this file: tree and navigation
├── campaign/             ← campaign definition and provenance
│   ├── config.md         ← full provenance: fuzzer/mutator versions, build environment,
│   │                        oracle semantics (three-way), pipeline table, campaign flags, exec stats
│   ├── MANIFEST.md       ← fingerprints and regeneration notes for bulk data not stored here (seeds/, corpus/)
│   ├── status.log        ← exit code and elapsed time per pipeline
│   └── run.sh            ← campaign launcher (reproduction entry point; seed regeneration in MANIFEST.md)
├── runs/                 ← raw fuzzer output, one directory per pipeline
│   └── <slug>/           ← cse / canonicalize / remove-dead-values / rdv-privatize-cse
│       ├── artifacts/    ← raw crash artifacts (171 total; file name = SHA-1 of the input)
│       └── log           ← fuzzing run log for that pipeline (exec/s, corpus growth, final stats)
├── triage/               ← derived: mapping of the 171 artifacts to classes
│   ├── classes.json      ← full artifact → class mapping (class definition, representative, members)
│   ├── fuzzer-msgs.txt   ← oracle verdict per artifact (three finding messages)
│   ├── rc.txt            ← per-artifact mlir-opt reproduction exit code
│   └── <slug>-<artifact>.out ← full mlir-opt reproduction output (error text + op printing)
└── minimal/              ← derived: minimal-reproducer package for the issue process (start here)
    ├── README.md         ← master table: 23 classes → repro command → verifier error → mechanism → artifact membership
    ├── repro/C01..C23.mlir   23 minimal reproducers (211 B–2 KB; C00 retired, see notes below)
    ├── test/C*.sh        ← per-class interestingness test (exit 1 = still reproduces; also requires the input to verify standalone)
    ├── validate.sh       ← re-validate every reproducer (should print 23 × OK)
    └── reduce/           ← fallback path for the classes mlir-reduce crashes on
        ├── ddmin.py      ← line-level reducer (mlir-reduce fatally crashes on C01/C10/C11)
        ├── run-all.sh    ← re-run the reduction from triage/classes.json
        ├── chunks/       ← hand-split reduction seeds for C01/C10/C11
        ├── seeds/        ← seed-chunk fed to ddmin.py
        └── logs/         ← reduction logs, incl. the mlir-reduce SEGV evidence

Not stored: the 40 MB seed corpus and the per-pipeline corpora (`runs/<slug>/corpus`,
16 MB total) — regenerable; fingerprints in `campaign/MANIFEST.md`.
```

## Navigation

| Task | Where |
|---|---|
| Classify findings (product vs tool bug) | `triage/classes.json` `key[0]`: `VERIFY-MLIROPT` = product, `VERIFY-ORACLEONLY` / `ERR-DIAG` = tool |
| Understand all findings in three minutes | `minimal/README.md` |
| Reproduce one finding by hand | the "Repro command" column for that class in `minimal/README.md` |
| Re-validate all reproducers | `bash minimal/validate.sh` (expect 23 × OK) |
| Inspect the reducer (tool) bug | `minimal/reduce/logs/C01.log` / `C10.log` / `C11.log` (mlir-reduce SEGV) |
| Map an artifact to its class | `triage/classes.json` |
| Trace environment and versions | `campaign/config.md` (fuzzer `ed8631602d10`, mutator `483f667`, three-way oracle) |
| Trace raw evidence of a run | `runs/<slug>/artifacts/` + `runs/<slug>/log` + `triage/*.out` |
| Re-run the campaign | `campaign/run.sh` (bulk data regeneration in `campaign/MANIFEST.md`) |

## Class overview

| Kind | Group | Classes | Artifacts | Disposition |
|---|---|---|---|---|
| product (`VERIFY-MLIROPT`) | Reproducible with stock mlir-opt | C01–C21 | 57 | issue candidates (4 distinct patterns to file; the rest attach to #237126 / the RFC) |
| tool (`VERIFY-ORACLEONLY`) | Oracle-only | C22/C23 | 68 | local ledger (reproduces only under the fuzzer's oracle) |
| tool (`ERR-DIAG`) | Oracle false positives | C00 | 46 | closed: oracle false positive, fixed in `d37050480401`; reproducer became the upstream regression test |

## Tool-bug outcome: mlir-reduce crash

`mlir-reduce` aborts with a UBSan SEGV while reducing C01/C10/C11; the logs,
including its own `Program arguments:` line, are in `minimal/reduce/logs/`.
The reduction seeds are valid IR and the crash reproduces on the current build,
so this is a tool bug, not a product finding. It blocked the normal reduction
path; those three classes were reduced with `minimal/reduce/ddmin.py` instead.
Disposition is still open (no class entry and no minimal reducer reproducer yet).
