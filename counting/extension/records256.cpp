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
using V = array<unsigned char, 64>;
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
struct Hash {
  size_t operator()(const V &a) const {
    return hash<string_view>()({(char *)a.data(), a.size()});
  }
};
int main(int argc, char **argv) {
  if (argc != 2)
    return 2;
  M = atoi(argv[1]);
  assert(M >= 3 && M <= 60);
  vector<int> ps;
  for (int p = 2; p <= M; p++) {
    bool prime = true;
    for (int j = 2; j * j <= p; j++)
      if (p % j == 0)
        prime = false;
    if (prime)
      ps.push_back(p);
  }
  ps.push_back(M + 1);
  unordered_map<V, I, Hash> D;
  V base{};
  base[0] = 1;
  base[1] = 0;
  D[base] = 1;
  I all = 1;
  for (int i = 0; i + 1 < ps.size(); i++) {
    int p = ps[i], q = ps[i + 1];
    auto L = local(p);
    I mod = 0;
    for (auto &[b, k] : L)
      mod += k;
    all *= mod;
    decltype(D) E;
    for (auto &[a, w] : D)
      for (auto &[b, k] : L) {
        V c{};
        int best = a[0];
        bool last = a[1], ok = true;
        for (int l = p; l < q; l++) {
          // a[0] holds record height, a[1] whether the previous step set a
          // record.
          int val = l - max(a[l], b[l]);
          bool rec = val > best;
          if (rec && last) {
            ok = false;
            break;
          }
          last = rec;
          best = max(best, val);
        }
        if (!ok)
          continue;
        c[0] = best;
        c[1] = last;
        for (int l = q; l <= M; l++)
          c[l] = min(l - best, (int)max(a[l], b[l]));
        E[c] += w * k;
      }
    D.swap(E);
    cerr << p << " " << D.size() << " " << clock() / 1e6 << endl;
  }
  I sum = 0;
  for (auto &[a, w] : D)
    sum += w;
  cout << M << " " << all - sum << " " << all << endl;
}
