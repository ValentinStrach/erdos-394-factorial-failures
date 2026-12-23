/* Exact t_k(n!) for 2 <= k <= n-1 (n <= 30, so n! < 2^128), and success/failure.
   t_k(N) = least m >= 1 with N | m(m+1)...(m+k-1).
   For each prime p <= n with e = v_p(n!), let S_p = { x mod p^e : v_p(x(x+1)...(x+k-1)) >= e }
   (for p >= k: S_p = { -i mod p^e : 0 <= i < k }, since at most one of k consecutive
   integers is divisible by p; for p < k: S_p by enumeration of all x mod p^e).
   Any solution m satisfies m mod p^e in S_p for every p.  We pick a set W of primes
   ("wheel", smallest density |S_p|/p^e first, while prod |S_p| <= LIMIT), form all CRT
   combinations mod Q = prod_{p in W} p^e, and scan m = s + tQ in increasing order, testing the
   other primes by exact valuations.  The first m passing all tests is t_k (exhaustive).
   Usage: ./per_n_c n_min n_max */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
typedef unsigned long long u64;
typedef unsigned __int128 u128;
#define LIMIT 4000000

static int primes[32], np;
static u64 *S[32]; static u64 Ssz[32], PE[32]; static int E[32];

static int vpu(u128 x, int p, int cap) { int c = 0; while (c < cap && x % p == 0) { x /= p; c++; } return c; }
static int vp_fact(int s, int p) { int c = 0; long q = p; while (q <= s) { c += s / q; q *= p; } return c; }
static int cmp128(const void *a, const void *b) { u128 x = *(u128 *)a, y = *(u128 *)b; return x < y ? -1 : x > y; }
static u64 inv_mod(u64 a, u64 m) { /* extended Euclid, gcd(a,m)=1 */
    long long t = 0, nt = 1; long long r = m, nr = a % m;
    while (nr) { long long q = r / nr, tmp = t - q * nt; t = nt; nt = tmp; tmp = r - q * nr; r = nr; nr = tmp; }
    if (t < 0) t += m; return (u64)t; }
static void print128(u128 x) { char buf[64]; int i = 63; buf[i] = 0; if (!x) buf[--i] = '0'; while (x) { buf[--i] = '0' + (int)(x % 10); x /= 10; } printf("%s", buf + i); }

static u128 t_k(int n, int k) {
    /* build S_p */
    for (int a = 0; a < np; a++) {
        int p = primes[a]; int e = vp_fact(n, p); u64 pe = 1; for (int i = 0; i < e; i++) pe *= p;
        E[a] = e; PE[a] = pe; free(S[a]); S[a] = NULL;
        if (p >= k) {
            S[a] = malloc(sizeof(u64) * k); Ssz[a] = k;
            for (int i = 0; i < k; i++) S[a][i] = (pe - (u64)i % pe) % pe;
        } else {
            u64 cap = 1024, cnt = 0; S[a] = malloc(sizeof(u64) * cap);
            for (u64 x = 0; x < pe; x++) {
                int v = 0;
                for (int i = 0; i < k && v < e; i++) { u64 y = (x + i) % pe; v += (y == 0) ? e : vpu(y, p, e); }
                if (v >= e) { if (cnt == cap) { cap *= 2; S[a] = realloc(S[a], sizeof(u64) * cap); } S[a][cnt++] = x; }
            }
            Ssz[a] = cnt;
        }
    }
    /* choose wheel greedily by density */
    int inW[32] = {0}; double size = 1;
    for (;;) {
        int best = -1; double bd = 2;
        for (int a = 0; a < np; a++) if (!inW[a]) {
            double d = (double)Ssz[a] / (double)PE[a];
            if (d < 1 && size * Ssz[a] <= LIMIT && d < bd) { bd = d; best = a; }
        }
        if (best < 0) break;
        inW[best] = 1; size *= Ssz[best];
    }
    /* CRT combinations */
    u64 cnt = 1; u128 *res = malloc(sizeof(u128) * (size_t)size + 16); res[0] = 0; u128 Q = 1;
    for (int a = 0; a < np; a++) if (inW[a]) {
        u64 pe = PE[a]; u64 inv = inv_mod((u64)(Q % pe), pe);
        u128 *nr = malloc(sizeof(u128) * cnt * Ssz[a] + 16); u64 c2 = 0;
        for (u64 i = 0; i < cnt; i++) {
            u64 am = (u64)(res[i] % pe);
            for (u64 j = 0; j < Ssz[a]; j++) {
                u64 diff = (S[a][j] + pe - am) % pe;
                u64 h = (u64)(((u128)diff * inv) % pe);
                nr[c2++] = res[i] + Q * h;
            }
        }
        free(res); res = nr; cnt = c2; Q *= pe;
    }
    qsort(res, cnt, sizeof(u128), cmp128);
    for (u128 base = 0;; base += Q) {
        for (u64 i = 0; i < cnt; i++) {
            u128 m = base + res[i];
            if (m == 0) continue;
            int ok = 1;
            for (int a = 0; a < np && ok; a++) if (!inW[a]) {
                int p = primes[a], e = E[a], v = 0;
                for (int i2 = 0; i2 < k && v < e; i2++) v += vpu(m + i2, p, e);
                if (v < e) ok = 0;
            }
            if (ok) { free(res); return m; }
        }
    }
}

int main(int argc, char **argv) {
    int a0 = atoi(argv[1]), a1 = atoi(argv[2]);
    for (int n = a0; n <= a1; n++) {
        clock_t c0 = clock();
        np = 0; for (int p = 2; p <= n; p++) { int ok = 1; for (int q = 2; q * q <= p; q++) if (p % q == 0) ok = 0; if (ok) primes[np++] = p; }
        u128 N = 1; for (int i = 2; i <= n; i++) N *= i;
        u128 t[64]; t[1] = N;
        int fk[64], nf = 0;
        for (int k = 2; k < n; k++) { t[k] = t_k(n, k); if (!(t[k] + 1 < t[k - 1])) fk[nf++] = k; }
        printf("n=%d %s failing_k=[", n, nf ? "FAILS" : "succeeds");
        for (int i = 0; i < nf; i++) printf("%d%s", fk[i], i < nf - 1 ? ", " : "");
        printf("] t=[");
        for (int k = 1; k < n; k++) { print128(t[k]); if (k < n - 1) printf(", "); }
        printf("] time=%.1fs\n", (double)(clock() - c0) / CLOCKS_PER_SEC);
        fflush(stdout);
    }
    return 0;
}
