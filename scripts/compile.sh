#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ "$(uname -s)" == "Darwin" ]]; then
    if ! command -v zig >/dev/null 2>&1; then
        echo "ERROR: zig is required on macOS. Install it with: brew install zig" >&2
        exit 1
    fi
    CC="${CC:-zig cc}"
    CFLAGS=(-target x86_64-linux-musl -O2 -std=c11 -Wall -Wextra -Wpedantic -static)
    ZIG_CACHE_ROOT="${TMPDIR:-/tmp}/aca_project3_zig_cache"
    export ZIG_GLOBAL_CACHE_DIR="${ZIG_CACHE_ROOT}/global"
    export ZIG_LOCAL_CACHE_DIR="${ZIG_CACHE_ROOT}/local"
    mkdir -p "${ZIG_GLOBAL_CACHE_DIR}" "${ZIG_LOCAL_CACHE_DIR}"
    RUN_LOCALLY=false
else
    CC="${CC:-gcc}"
    CFLAGS=(-O2 -std=c11 -Wall -Wextra -Wpedantic -static)
    RUN_LOCALLY=true
fi

mkdir -p "${ROOT_DIR}/bin" "${ROOT_DIR}/logs"

{
    echo "Compiler: $(${CC} --version | head -n 1)"
    echo "Flags: ${CFLAGS[*]}"
    set -x
    ${CC} "${CFLAGS[@]}" "${ROOT_DIR}/src/matrix_naive.c" \
        -o "${ROOT_DIR}/bin/matrix_naive"
    ${CC} "${CFLAGS[@]}" "${ROOT_DIR}/src/matrix_tiled.c" \
        -o "${ROOT_DIR}/bin/matrix_tiled"
    ${CC} "${CFLAGS[@]}" "${ROOT_DIR}/src/sample.c" \
        -o "${ROOT_DIR}/bin/sample"
    ${CC} "${CFLAGS[@]}" "${ROOT_DIR}/src/sample_opt.c" \
        -o "${ROOT_DIR}/bin/sample_opt"
    set +x
    file \
        "${ROOT_DIR}/bin/matrix_naive" \
        "${ROOT_DIR}/bin/matrix_tiled" \
        "${ROOT_DIR}/bin/sample" \
        "${ROOT_DIR}/bin/sample_opt"
    if [[ "${RUN_LOCALLY}" == true ]]; then
        "${ROOT_DIR}/bin/matrix_naive"
        "${ROOT_DIR}/bin/matrix_tiled" 16
        "${ROOT_DIR}/bin/sample"
        "${ROOT_DIR}/bin/sample_opt"
    else
        echo "Linux X86-64 ELF files cannot execute directly on macOS; gem5 runs them in the next step."
    fi
} 2>&1 | tee "${ROOT_DIR}/logs/compile.log"
