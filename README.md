# gem5 Matrix, Cache, and CPU Benchmarks

A gem5 experiment compares naive and tiled matrix multiplication with and without caches, then compares recursive and iterative linked-list reversal across CPU models.

## What it does

- Compares naive and tiled matrix multiplication under cached and uncached configurations, using a fixed seed and output checksum.
- Compares recursive and iterative linked-list reversal under AtomicSimpleCPU and DerivO3CPU.
- Stores eight experiment runs with simulator configurations, raw statistics and a consolidated summary so timing and cache effects can be traced to source data.
- Provides scripts for building x86-64 binaries, rerunning the benchmark suite, and regenerating result tables.

## Repository contents

- `src/` — C benchmarks and their shared matrix helpers.
- `configs/` — Versioned gem5 syscall-emulation configurations and experiment parameters.
- `scripts/` — Cross-compilation, simulation, and statistics summarization.
- `results/` — Configuration snapshots, statistics, and consolidated results.
- `report/` — Editable XeLaTeX report and inputs.

## Run or reproduce

Set `GEM5_ROOT` to a matching gem5 tree with `build/X86/gem5.opt` and install an x86-64 toolchain with static linking. From the repository root, run `bash scripts/compile.sh`, `bash scripts/run_all.sh`, and `python3 scripts/summarize_stats.py`. The report tool also requires XeLaTeX.

## Notes

The matrix runs use gem5 v24 and the CPU-model runs use v25. Compare only runs from the same experiment. See `results/summary.md` for the eight recorded runs and `configs/experiment_parameters.md` for shared settings.
