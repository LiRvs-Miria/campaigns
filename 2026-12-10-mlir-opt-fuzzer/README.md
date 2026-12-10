# Campaign 2026-12-10 — mlir-opt-fuzzer × mlir-mutator

Four closed pipelines (`cse` / `canonicalize` / `remove-dead-values` / `rdv-privatize-cse`),
1 h each, `-fork=3` crash-continue, fresh seed corpus (old corpus discarded).
Result: all four runs exited `rc=0`; all 171 crash artifacts were produced during
the pre-fuzz seed scan; ~4.38 M mutation execs afterwards found nothing new.
Triaged into **24 classes**, one minimal reproducer per class.

## Directory tree

```
2026-12-10-mlir-opt-fuzzer/
├── README.md             ← this file: tree and navigation
├── config.md             ← full provenance: fuzzer/mutator versions, build environment,
│                            oracle semantics (three-way), pipeline table, campaign flags, exec stats
├── MANIFEST.md           ← fingerprints and regeneration notes for bulk data not stored here (seeds/, corpus/)
├── status.log            ← exit code and elapsed time per pipeline
├── run.sh                ← campaign launcher (reproduction entry point; seed regeneration in MANIFEST.md)
├── minimal/              ← minimal-reproducer package for the issue process (start here)
│   ├── README.md         ← master table: 23 classes → repro command → verifier error → mechanism → artifact membership
│   ├── repro/C01..C23.mlir   23 minimal reproducers (211 B–2 KB; C00 retired, see notes below)
│   ├── test/C*.sh        ← per-class interestingness test (exit 1 = still reproduces; also requires the input to verify standalone)
│   ├── validate.sh       ← re-validate every reproducer (should print 24 × OK)
│   └── ddmin.py          ← fallback line-level reducer (mlir-reduce fatally crashes on C01/C10/C11)
├── triage/               ← raw triage data for the 171 artifacts
│   ├── classes.json      ← full artifact → class mapping (class definition, representative, members)
│   ├── fuzzer-msgs.txt   ← oracle verdict per artifact (three finding messages)
│   ├── rc.txt            ← per-artifact mlir-opt reproduction exit code
│   └── <slug>-<artifact>.out ← full mlir-opt reproduction output (error text + op printing)
└── <slug>/               ← cse / canonicalize / remove-dead-values / rdv-privatize-cse
    ├── artifacts/        ← raw crash artifacts (171 total; file name = SHA-1 of the input)
    └── log               ← fuzzing run log for that pipeline (exec/s, corpus growth, final stats)

Not stored: seeds/ (40 MB) and per-slug corpus/ (16 MB total) — regenerable; fingerprints in MANIFEST.md.
```

## Navigation

| Task | Where |
|---|---|
| Understand all findings in three minutes | `minimal/README.md` |
| Reproduce one finding by hand | the "Repro command" column for that class in `minimal/README.md` |
| Re-validate all reproducers | `bash minimal/validate.sh` (expect 23 × OK) |
| Map an artifact to its class | `triage/classes.json` |
| Trace environment and versions | `config.md` (fuzzer `ed8631602d10`, mutator `483f667`, three-way oracle) |
| Trace raw evidence of a run | `<slug>/artifacts/` + `<slug>/log` + `triage/*.out` |

## Class overview

| Group | Classes | Artifacts | Disposition |
|---|---|---|---|
| Reproducible with stock mlir-opt | C01–C21 | 57 | issue candidates (4 distinct patterns to file; the rest attach to #237126 / the RFC) |
| Oracle-only | C22/C23 | 68 | local ledger (oracle parse wraps a top-level `module` one level deeper) |
| Oracle false positives | C00 | 46 | closed: oracle precision issue, fixed in `d37050480401`; reproducer became the upstream regression test |
