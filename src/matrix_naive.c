#include "matrix_common.h"

int main(void)
{
    initialize_matrices();

    for (int i = 0; i < N; ++i) {
        for (int j = 0; j < N; ++j) {
            int64_t sum = 0;
            for (int k = 0; k < N; ++k) {
                sum += (int64_t)A[i * N + k] * B[k * N + j];
            }
            C[i * N + j] = sum;
        }
    }

    print_result("naive", 0);
    return 0;
}
