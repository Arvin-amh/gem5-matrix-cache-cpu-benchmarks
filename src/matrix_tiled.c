#include "matrix_common.h"

static int minimum(int a, int b)
{
    return a < b ? a : b;
}

int main(int argc, char **argv)
{
    int tile_size = DEFAULT_TILE_SIZE;
    if (argc == 2) {
        tile_size = atoi(argv[1]);
        if (tile_size <= 0 || tile_size > N) {
            fprintf(stderr, "tile size must be in [1, %d]\n", N);
            return 2;
        }
    }

    initialize_matrices();

    for (int I = 0; I < N; I += tile_size) {
        for (int J = 0; J < N; J += tile_size) {
            for (int K = 0; K < N; K += tile_size) {
                const int i_end = minimum(I + tile_size, N);
                const int j_end = minimum(J + tile_size, N);
                const int k_end = minimum(K + tile_size, N);
                for (int i = I; i < i_end; ++i) {
                    for (int j = J; j < j_end; ++j) {
                        int64_t partial_sum = 0;
                        for (int k = K; k < k_end; ++k) {
                            partial_sum +=
                                (int64_t)A[i * N + k] * B[k * N + j];
                        }
                        C[i * N + j] += partial_sum;
                    }
                }
            }
        }
    }

    print_result("tiled", tile_size);
    return 0;
}
