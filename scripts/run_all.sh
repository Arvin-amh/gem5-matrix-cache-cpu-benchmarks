#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GEM5_ROOT="${GEM5_ROOT:?Set GEM5_ROOT to the gem5 source directory}"
GEM5_BIN="${GEM5_BIN:-${GEM5_ROOT}/build/X86/gem5.opt}"
SE_CONFIG="${SE_CONFIG:-${GEM5_ROOT}/configs/deprecated/example/se.py}"

if [[ ! -x "${GEM5_BIN}" ]]; then
    echo "gem5 binary not found: ${GEM5_BIN}" >&2
    exit 1
fi
if [[ ! -f "${SE_CONFIG}" ]]; then
    echo "SE config not found: ${SE_CONFIG}" >&2
    exit 1
fi

mkdir -p "${ROOT_DIR}/results" "${ROOT_DIR}/logs"

COMMON=(
    --mem-type=SimpleMemory
    --mem-size=512MiB
    --sys-clock=1GHz
    --cpu-clock=2GHz
)

run_gem5() {
    local name="$1"
    shift
    local outdir="${ROOT_DIR}/results/${name}"
    local logfile="${ROOT_DIR}/logs/${name}.log"
    mkdir -p "${outdir}"
    {
        echo "===== ${name} ====="
        echo "Command: ${GEM5_BIN} -d ${outdir} ${SE_CONFIG} $*"
        "${GEM5_BIN}" -d "${outdir}" "${SE_CONFIG}" "$@"
    } 2>&1 | tee "${logfile}"
}

# Step 1: no cache hierarchy.
run_gem5 matrix_naive_no_cache \
    --cpu-type=X86TimingSimpleCPU "${COMMON[@]}" \
    --cmd="${ROOT_DIR}/bin/matrix_naive"

run_gem5 matrix_tiled_no_cache \
    --cpu-type=X86TimingSimpleCPU "${COMMON[@]}" \
    --cmd="${ROOT_DIR}/bin/matrix_tiled" --options=16

# Step 2: two-level classic cache hierarchy.
CACHE_ARGS=(
    --caches
    --l2cache
    --l1i_size=32KiB
    --l1d_size=32KiB
    --l2_size=256KiB
    --l1i_assoc=4
    --l1d_assoc=4
    --l2_assoc=8
    --cacheline_size=64
)

run_gem5 matrix_naive_cache \
    --cpu-type=X86TimingSimpleCPU "${COMMON[@]}" "${CACHE_ARGS[@]}" \
    --cmd="${ROOT_DIR}/bin/matrix_naive"

run_gem5 matrix_tiled_cache \
    --cpu-type=X86TimingSimpleCPU "${COMMON[@]}" "${CACHE_ARGS[@]}" \
    --cmd="${ROOT_DIR}/bin/matrix_tiled" --options=16

# Question 1: CPU-model comparison and optimized implementation.
for variant in recursive iterative; do
    if [[ "${variant}" == "recursive" ]]; then
        workload="sample"
    else
        workload="sample_opt"
    fi
    run_gem5 "list_${variant}_atomic" \
        --cpu-type=X86AtomicSimpleCPU "${COMMON[@]}" "${CACHE_ARGS[@]}" \
        --cmd="${ROOT_DIR}/bin/${workload}"

    run_gem5 "list_${variant}_o3" \
        --cpu-type=X86O3CPU "${COMMON[@]}" "${CACHE_ARGS[@]}" \
        --cmd="${ROOT_DIR}/bin/${workload}"
done
