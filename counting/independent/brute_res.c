/* Independent brute force of |R_M|: enumerate n = M .. M+M!-1, compute
   A_M(r) = max{ s <= M : s! | (n+1)...(n+r) } using the product reduced mod M!,
   then apply the certificate.  Usage: ./brute_res M   (M <= 13) */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64;
typedef unsigned __int128 u128;
int main(int argc, char **argv) {
    int M = atoi(argv[1]);
    int R = M - 3;
    u64 F[32]; F[0] = 1;
    for (int s = 1; s <= M; s++) F[s] = F[s - 1] * s;
    u64 Q = F[M], cnt = 0;
    for (u64 n = M; n < M + Q; n++) {
        u64 P = 1;
        int prevmax = -1, have = 0, cert = 0;
        for (int r = 1; r <= R; r++) {
            P = (u64)(((u128)P * ((n + r) % Q)) % Q);
            int s = 0;
            while (s + 1 <= M && P % F[s + 1] == 0) s++;
            int b = s - r;
            int base = have ? (prevmax > 1 ? prevmax : 1) : 1;
            if (b >= base + 2) { cert = 1; break; }
            if (s >= M) break;
            if (!have || b > prevmax) prevmax = b;
            have = 1;
        }
        cnt += cert;
    }
    printf("M=%d brute_c |R|=%llu Q=%llu\n", M, cnt, Q);
    return 0;
}
