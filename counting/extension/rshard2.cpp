#include <bits/stdc++.h>
using namespace std;
struct I {
  uint64_t a[4] = {0,0,0,0};
  I() {}
  I(unsigned long long x) { a[0] = x; }
  I &operator+=(const I &o) {
    unsigned __int128 c = 0;
    for (int i = 0; i < 4; i++) { c += (unsigned __int128)a[i] + o.a[i]; a[i] = (uint64_t)c; c >>= 64; }
    assert(c == 0);
    return *this;
  }
  friend I operator+(I x, const I &y) { return x += y; }
  friend I operator*(const I &x, const I &y) {
    I r; unsigned __int128 t[8] = {};
    uint64_t res[8] = {};
    for (int i = 0; i < 4; i++) { unsigned __int128 c = 0;
      for (int j = 0; i + j < 8 && j < 4; j++) {
        unsigned __int128 p = (unsigned __int128)x.a[i] * y.a[j] + res[i + j] + c;
        res[i + j] = (uint64_t)p; c = p >> 64; }
      for (int k = i + 4; c && k < 8; k++) { unsigned __int128 p = (unsigned __int128)res[k] + c; res[k] = (uint64_t)p; c = p >> 64; }
    }
    for (int k = 4; k < 8; k++) assert(res[k] == 0);
    for (int k = 0; k < 4; k++) r.a[k] = res[k];
    (void)t; return r;
  }
  I &operator*=(const I &o) { return *this = *this * o; }
  friend I operator-(I x, const I &y) {
    __int128 b = 0;
    for (int i = 0; i < 4; i++) { unsigned __int128 d = (unsigned __int128)x.a[i] - y.a[i] - (unsigned __int128)b;
      b = ((unsigned __int128)x.a[i] < (unsigned __int128)y.a[i] + (unsigned __int128)b) ? 1 : 0; x.a[i] = (uint64_t)d; }
    assert(b == 0); return x;
  }
  bool iszero() const { return !(a[0]|a[1]|a[2]|a[3]); }
  uint32_t divmod(uint32_t d) { unsigned __int128 r = 0;
    for (int i = 3; i >= 0; i--) { unsigned __int128 cur = (r << 64) | a[i]; a[i] = (uint64_t)(cur / d); r = cur % d; }
    return (uint32_t)r; }
};
ostream &operator<<(ostream &o, I x) {
  string s; if (x.iszero()) s = "0";
  while (!x.iszero()) s += char('0' + x.divmod(10));
  reverse(s.begin(), s.end()); return o << s;
}
int M;
using V = array<unsigned char, 48>;
// H[l] first h for which p part of l! divides rising product.
map<V, I> local(int p) {
  int req[65] = {};
  for (int l = 1; l <= M; l++)
    for (int q = p; q <= l; q *= p)
      req[l] += l / q;
  int e = req[M], a = 1, q = p;
  while (q < M && a < e) {
    q *= p;
    a++;
  }
  assert(a <= e);
  I power[65] = {1};
  for (int i = 1; i <= e; i++)
    power[i] = power[i - 1] * p;
  map<V, I> out;
  for (int r = 0; r < q; r++) {
    int j = q - r;
    for (int t = 0; t <= (j <= M ? e - a : 0); t++) {
      I weight = j > M        ? power[e - a]
                 : t == e - a ? 1
                              : I(p - 1) * power[e - a - t - 1];
      V H{};
      int h = 0, v = 0;
      for (int l = 1; l <= M; l++) {
        while (v < req[l]) {
          h++;
          assert(h <= M);
          int x = r + h;
          while (x % p == 0) {
            v++;
            x /= p;
          }
          if (h == j)
            v += t;
        }
        H[l] = h;
      }
      out[H] += weight;
    }
  }
  return out;
}

#include <sys/mman.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/stat.h>
struct Hash {
  size_t operator()(const V &a) const {
    uint64_t h = 1469598103934665603ULL;
    for (int i = 0; i < 48; i++) { h ^= a[i]; h *= 1099511628211ULL; }
    h ^= h >> 29; h *= 0xbf58476d1ce4e5b9ULL; h ^= h >> 32;
    return h;
  }
};
struct Rec { V k; I w; };
static_assert(sizeof(Rec) == 80, "rec");
struct In { const Rec *r; size_t n; };
vector<In> mapall(const vector<string> &files) {
  vector<In> v;
  for (auto &f : files) {
    int fd = open(f.c_str(), O_RDONLY); struct stat st; fstat(fd, &st);
    size_t n = st.st_size / sizeof(Rec);
    const Rec *p = n ? (const Rec *)mmap(0, st.st_size, PROT_READ, MAP_PRIVATE, fd, 0) : nullptr;
    close(fd); v.push_back({p, n});
  }
  return v;
}
string dir; size_t CAP; int THREADS; int NB;
int main(int argc, char **argv) {
  if (argc < 3) return 2;
  M = atoi(argv[1]); dir = argv[2];
  CAP = argc > 3 ? atoll(argv[3]) : 20000000; THREADS = argc > 4 ? atoi(argv[4]) : 4; NB = argc > 5 ? atoi(argv[5]) : 64;
  assert(M >= 3 && M <= 46);
  vector<int> ps;
  for (int p = 2; p <= M; p++) { bool pr = true; for (int j = 2; j * j <= p; j++) if (p % j == 0) pr = false; if (pr) ps.push_back(p); }
  ps.push_back(M + 1);
  // initial state file
  vector<string> files = {dir + "/s_init.bin"};
  { FILE *f = fopen(files[0].c_str(), "wb"); Rec r{}; r.k[0] = 1; r.k[1] = 0; r.w = I(1); fwrite(&r, sizeof r, 1, f); fclose(f); }
  I all(1);
  for (size_t i = 0; i + 1 < ps.size(); i++) {
    int p = ps[i], q = ps[i + 1];
    auto Lm = local(p);
    vector<pair<V, I>> L(Lm.begin(), Lm.end());
    I mod(0); for (auto &x : L) mod += x.second; all *= mod;
    auto in = mapall(files);
    size_t nin = 0; for (auto &x : in) nin += x.n;
    int K = NB; vector<string> outs(K);
    // phase 1: each thread takes input slices, pre-merges, flushes to per-thread bucket files
    vector<pair<const Rec *, size_t>> slices;
    for (auto &blk : in) for (size_t t = 0; t < blk.n; t += 65536) slices.push_back({blk.r + t, min((size_t)65536, blk.n - t)});
    atomic<size_t> nextslice(0);
    auto work1 = [&](int tid) {
      vector<FILE *> bf(K);
      for (int s = 0; s < K; s++) bf[s] = fopen((dir + "/r_" + to_string(tid) + "_" + to_string(s) + ".bin").c_str(), "wb");
      unordered_map<V, I, Hash> E; E.reserve(1 << 20);
      auto flush = [&]() {
        for (auto &[c, w] : E) { Rec r; r.k = c; r.w = w; if (fwrite(&r, sizeof r, 1, bf[(Hash()(c) >> 40) % K]) != 1) { perror("fwrite"); exit(3); } }
        E.clear();
      };
      size_t si;
      while ((si = nextslice++) < slices.size()) {
        auto [ptr, cnt] = slices[si];
        for (size_t t = 0; t < cnt; t++) {
          const V &a = ptr[t].k; const I &w = ptr[t].w;
          for (auto &[b, k] : L) {
            V c{}; int best = a[0]; bool last = a[1], ok = true;
            for (int l = p; l < q; l++) {
              int val = l - max(a[l], b[l]); bool rec = val > best;
              if (rec && last) { ok = false; break; }
              last = rec; best = max(best, val);
            }
            if (!ok) continue;
            c[0] = best; c[1] = last;
            for (int l = q; l <= M; l++) c[l] = min(l - best, (int)max(a[l], b[l]));
            E[c] += w * k;
          }
          if (E.size() > CAP / THREADS) flush();
        }
      }
      flush();
      for (auto f : bf) if (fclose(f)) { perror("fclose"); exit(3); }
    };
    { vector<thread> th; for (int t = 0; t < THREADS; t++) th.emplace_back(work1, t); for (auto &t : th) t.join(); }
    // phase 2: merge each bucket
    atomic<int> nb(0);
    auto work2 = [&]() {
      int s;
      while ((s = nb++) < K) {
        vector<string> fs; for (int t = 0; t < THREADS; t++) fs.push_back(dir + "/r_" + to_string(t) + "_" + to_string(s) + ".bin");
        auto rin = mapall(fs);
        unordered_map<V, I, Hash> E;
        for (auto &x : rin) for (size_t t = 0; t < x.n; t++) E[x.r[t].k] += x.r[t].w;
        for (auto &x : rin) if (x.n) munmap((void *)x.r, x.n * sizeof(Rec));
        for (auto &f : fs) unlink(f.c_str());
        string fn = dir + "/s_" + to_string(p) + "_" + to_string(s) + ".bin";
        FILE *f = fopen(fn.c_str(), "wb");
        for (auto &[c, w] : E) { Rec r; r.k = c; r.w = w; if (fwrite(&r, sizeof r, 1, f) != 1) { perror("fwrite"); exit(3); } }
        if (fclose(f)) { perror("fclose"); exit(3); } outs[s] = fn;
      }
    };
    { vector<thread> th; for (int t = 0; t < THREADS; t++) th.emplace_back(work2); for (auto &t : th) t.join(); }
    for (auto &x : in) if (x.n) munmap((void *)x.r, x.n * sizeof(Rec));
    for (auto &f : files) unlink(f.c_str());
    files = outs;
    size_t nout = 0; for (auto &f : files) { struct stat st; stat(f.c_str(), &st); nout += st.st_size / sizeof(Rec); }
    cerr << p << " in=" << nin << " out=" << nout << " K=" << K << " t=" << time(0) << endl;
  }
  auto in = mapall(files);
  I sum(0); for (auto &x : in) for (size_t t = 0; t < x.n; t++) sum += x.r[t].w;
  cout << M << " " << all - sum << " " << all << endl;
  for (auto &f : files) unlink(f.c_str());
}
