#ifndef MATRIX_COMMON_H
#define MATRIX_COMMON_H

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#define N 100
#define DEFAULT_TILE_SIZE 16

static int32_t A[N * N];
static int32_t B[N * N];
static int64_t C[N * N];

static void initialize_matrices(void)
{
    srand(42);
    for (int i = 0; i < N * N; ++i) {
        A[i] = rand() % 10;
        B[i] = rand() % 10;
        C[i] = 0;
    }
}

static int64_t matrix_checksum(void)
{
    int64_t checksum = 0;
    for (int i = 0; i < N * N; ++i) {
        checksum += C[i];
    }
    return checksum;
}

static void print_result(const char *algorithm, int tile_size)
{
    printf("algorithm=%s n=%d", algorithm, N);
    if (tile_size > 0) {
        printf(" tile=%d", tile_size);
    }
    printf(" checksum=%lld\n", (long long)matrix_checksum());
}

#endif
