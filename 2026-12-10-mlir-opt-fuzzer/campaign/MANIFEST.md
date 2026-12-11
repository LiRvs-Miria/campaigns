# Bulk data not stored in the repo (regenerable / large)

| path | size | files | SHA-1 (sorted content) |
|---|---|---|---|
| runs/cse/corpus | 3.3M | 828 | `2e581d5f1d4fde4d7122fb863ddef455c99acc47` |
| runs/canonicalize/corpus | 5.2M | 1323 | `c8c98d8afdce6fa00b2c50c26730173384fcc378` |
| runs/remove-dead-values/corpus | 4.8M | 1213 | `592063eb58b31b122cab45eb78564d74b1b0cf1f` |
| runs/rdv-privatize-cse/corpus | 3.1M | 774 | `cc4d211bdba581c95a50c7b54877f832ea2109bd` |
| seeds (flat mlir/test copy) | 40M | 3401 | `20321aec295c49ee980bb10da63951c34b1abfa1` |

Seed regeneration: copy every `.mlir` under `mlir/test` flat (3401 files, SHA-1 above).
Corpora are produced by `campaign/run.sh` (`-fork=3 -max_total_time=3600`) and are reproducible
by re-running it, up to libFuzzer scheduling randomness.
