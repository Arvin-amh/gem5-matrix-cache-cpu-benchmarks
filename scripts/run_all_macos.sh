#!/usr/bin/env bash
set -euo pipefail

WORKSPACE="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

docker run --platform linux/arm64 --rm \
    -v "${WORKSPACE}:/work" \
    -w /work/ACA_Project3_Submission \
    -e GEM5_ROOT=/work/.tooling/gem5-native \
    ghcr.io/gem5/ubuntu-24.04_all-dependencies:latest \
    bash -lc './scripts/run_all.sh'
