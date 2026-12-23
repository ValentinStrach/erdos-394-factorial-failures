/* C version of density.py: exact |R_M| for Q = M!, via the per-prime (CRT) decomposition.
   State = vector (A_M(1..R)), R = M-3, A_M(r) = min(M, max{s : s! | (n+1)...(n+r)}).
   For each prime p <= M, the vector of A_{p,M}(r) = max{s <= M : v_p(s!) <= min(v_p(P_r), e_p)}
   depends on n mod p^{e_p}; A_M = min over p.  Primes are combined from largest to smallest by
   elementwise min with multiplicities; the last prime (2) is combined in streaming and only
   certificate-carrying combinations are counted.  Usage: ./density_c M  */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
typedef unsigned long long u64;
typedef unsigned __int128 u128;
#define KL 32
typedef struct { unsigned char k[KL]; u128 c; int used; } Ent;
typedef struct { Ent *t; u64 cap, n; } Map;
static int M, R;

static u64 hsh(const unsigned char *k) { u64 h = 1469598103934665603ULL; for (int i = 0; i < R; i++) { h ^= k[i]; h *= 1099511628211ULL; } return h ^ (h >> 29); }
static void minit(Map *m, u64 cap) { m->cap = cap; m->n = 0; m->t = calloc(cap, sizeof(Ent)); if (!m->t) { fprintf(stderr, "oom\n"); exit(1); } }
static void madd(Map *m, const unsigned char *k, u128 c);
static void grow(Map *m) {
    Map nm; minit(&nm, m->cap * 2);
    for (u64 i = 0; i < m->cap; i++) if (m->t[i].used) madd(&nm, m->t[i].k, m->t[i].c);
    free(m->t); *m = nm;
}
static void madd(Map *m, const unsigned char *k, u128 c) {
    if (2 * (m->n + 1) > m->cap) grow(m);
    u64 i = hsh(k) & (m->cap - 1);
    while (m->t[i].used) { if (!memcmp(m->t[i].k, k, R)) { m->t[i].c += c; return; } i = (i + 1) & (m->cap - 1); }
    m->t[i].used = 1; memcpy(m->t[i].k, k, R); m->t[i].c = c; m->n++;
}
static int vp_fact(int s, int p) { int c = 0; long q = p; while (q <= s) { c += s / q; q *= p; } return c; }
static int cert(const unsigned char *v) {
    int have = 0, prevmax = 0;
    for (int i = 0; i < R; i++) {
        int r = i + 1, a = v[i], b = a - r;
        int base = (have && prevmax > 1) ? prevmax : 1;
        if (b >= base + 2) return 1;
        if (a >= M) return 0;
        if (!have || b > prevmax) prevmax = b;
        have = 1;
    }
    return 0;
}
static void prime_dist(int p, Map *d) {
    int e = vp_fact(M, p); u64 pe = 1; for (int i = 0; i < e; i++) pe *= p;
    int smax[64];
    for (int v = 0; v <= e; v++) { int s = 0; while (s + 1 <= M && vp_fact(s + 1, p) <= v) s++; smax[v] = s; }
    minit(d, 1024);
    unsigned char k[KL]; memset(k, 0, KL);
    for (u64 x = 0; x < pe; x++) {
        int v = 0;
        for (int r = 1; r <= R; r++) {
            u64 y = (x + r) % pe;
            if (y == 0) v += e; else { int c = 0; while (y % p == 0) { y /= p; c++; } v += c; }
            k[r - 1] = (unsigned char)smax[v < e ? v : e];
        }
        madd(d, k, 1);
    }
}
static void print128(u128 x) { char buf[64]; int i = 63; buf[i] = 0; if (!x) buf[--i] = '0'; while (x) { buf[--i] = '0' + (int)(x % 10); x /= 10; } printf("%s", buf + i); }

int main(int argc, char **argv) {
    M = atoi(argv[1]); R = M - 3;
    clock_t c0 = clock();
    int ps[16], np = 0;
    for (int p = M; p >= 2; p--) { int ok = 1; for (int q = 2; q * q <= p; q++) if (p % q == 0) ok = 0; if (ok) ps[np++] = p; }
    Map cur; minit(&cur, 16); unsigned char k[KL]; memset(k, 0, KL); for (int i = 0; i < R; i++) k[i] = (unsigned char)M; madd(&cur, k, 1);
    for (int a = 0; a < np - 1; a++) {
        Map d; prime_dist(ps[a], &d);
        Map nm; minit(&nm, 1024);
        for (u64 i = 0; i < cur.cap; i++) if (cur.t[i].used)
            for (u64 j = 0; j < d.cap; j++) if (d.t[j].used) {
                unsigned char nk[KL]; memset(nk, 0, KL);
                for (int r = 0; r < R; r++) { unsigned char x = cur.t[i].k[r], y = d.t[j].k[r]; nk[r] = x < y ? x : y; }
                madd(&nm, nk, cur.t[i].c * d.t[j].c);
            }
        free(cur.t); free(d.t); cur = nm;
        fprintf(stderr, "M=%d after p=%d states=%llu (%.1fs)\n", M, ps[a], cur.n, (double)(clock() - c0) / CLOCKS_PER_SEC);
    }
    /* streaming last prime */
    Map d; prime_dist(ps[np - 1], &d);
    Ent *dl = malloc(sizeof(Ent) * d.n); u64 nd = 0;
    for (u64 j = 0; j < d.cap; j++) if (d.t[j].used) dl[nd++] = d.t[j];
    u128 total = 0, cnt = 0;
    for (u64 i = 0; i < cur.cap; i++) if (cur.t[i].used) {
        for (u64 j = 0; j < nd; j++) {
            unsigned char nk[KL];
            for (int r = 0; r < R; r++) { unsigned char x = cur.t[i].k[r], y = dl[j].k[r]; nk[r] = x < y ? x : y; }
            u128 c = cur.t[i].c * dl[j].c;
            total += c;
            if (cert(nk)) cnt += c;
        }
    }
    printf("M=%d count=", M); print128(cnt); printf(" total="); print128(total);
    printf(" states_before_last=%llu last_prime_vectors=%llu time=%.1fs\n", cur.n, nd, (double)(clock() - c0) / CLOCKS_PER_SEC);
    return 0;
}
