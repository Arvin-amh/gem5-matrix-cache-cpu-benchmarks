# Advanced Computer Architecture - Project 3

This directory contains all source code, execution scripts, configuration files, gem5 outputs, terminal screenshots, and the final project report.

## Directory Structure

- `src/`: C source files for the matrix multiplication and linked-list reversal implementations
- `configs/`: gem5 configuration scripts, version information, and experiment parameters
- `scripts/`: scripts for compilation, experiment execution, statistics extraction, and report generation
- `results/`: complete outputs from all gem5 runs, including `stats.txt`, `config.ini`, and `config.json`
- `screenshots/`: unedited screenshots captured directly from Terminal on macOS
- `report/`: XeLaTeX source, fonts, and report assets
- `ACA_Project3_Report_00000000.pdf`: final submission-ready report
- `logs/`: complete compilation and simulation logs

## Reproducing the Experiments

### Requirements

1. gem5 v24.0 or newer with `build/X86/gem5.opt`
2. An x86-64 compiler capable of static linking; Zig is used on macOS
3. XeLaTeX and `latexmk` for building the report

```bash
export GEM5_ROOT=/path/to/gem5
./scripts/compile.sh
./scripts/run_all.sh
./scripts/summarize_stats.py
cd report
latexmk -xelatex -interaction=nonstopmode -halt-on-error report.tex
```

All experiments use a fixed random seed (`42`) for reproducibility. The matrices are `100x100`, the tile size is `16`, the memory size is `512MiB`, and the CPU clock is `2GHz`. For the `AtomicSimpleCPU` and `DerivO3CPU` comparison, both models use the same cache hierarchy (`L1I/L1D=32KiB, 4-way` and `L2=256KiB, 8-way`) because `X86O3CPU` cannot run without caches in this configuration.

The matrix experiments were run with gem5 v24.0.0.0. After the original `sample.c` was provided, the four CPU-model experiments were rerun natively on macOS with gem5 v25.1.0.1. Every comparison within a project question uses the same gem5 version and configuration; no cross-version performance comparison is made.

A numerical summary of all eight runs is available in `results/summary.md`; the raw data for each run is stored in `results/<run>/stats.txt`. Both matrix implementations produce checksum `20159446`. `src/sample.c` is the original recursive baseline supplied for Question 1, and `src/sample_opt.c` is the optimized iterative implementation.

The exact gem5 SE configuration scripts are included as `configs/se_v24.py` and `configs/se_v25.py`, with commit and version details in the corresponding version files. These scripts depend on `configs/common` and `configs/ruby` from a complete gem5 source tree of the matching version.
