/* Pure brute force from the definition: t_k(n!) = least m>=1 with n! | m(m+1)...(m+k-1).
   Product reduced mod n! with 128-bit arithmetic (n <= 13 so n! < 2^33).
   Usage: ./brute n_max */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64;
typedef unsigned __int128 u128;
int main(int argc, char **argv) {
    int nmax = atoi(argv[1]);
    for (int n = 3; n <= nmax; n++) {
        u64 N = 1;
        for (int i = 2; i <= n; i++) N *= i;
        u64 t[64];
        t[1] = N; /* m = N works for k = 1, and no smaller m does */
        for (u64 m = 1; m < N; m++) if (m % N == 0) { t[1] = m; break; }
        int fail = 0;
        printf("n=%d", n);
        for (int k = 2; k < n; k++) {
            u64 m;
            for (m = 1;; m++) {
                u128 P = 1;
                for (int i = 0; i < k; i++) P = (P * ((m + i) % N)) % N;
                if (P == 0) break;
            }
            t[k] = m;
            if (!(t[k] + 1 < t[k - 1])) fail = 1;
        }
        printf(" %s t=[", fail ? "FAILS" : "succeeds");
        for (int k = 1; k < n; k++) printf("%llu%s", t[k], k < n - 1 ? ", " : "");
        printf("]\n");
        fflush(stdout);
    }
    return 0;
}
