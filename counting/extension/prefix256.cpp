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
map<V, I> loc(int p) {
  int e = 0;
  for (int a = M / p; a; a /= p)
    e += a;
  map<V, I> res;
  // track congruence of -n mod p^i, contributions for each h
  int v[70] = {}, req[70] = {};
  for (int h = 1; h <= M; h++) {
    req[h] = req[h - 1];
    for (int t = h; t % p == 0; t /= p)
      req[h]++;
  }
  unsigned long long pow[70] = {1};
  for (int i = 1; i <= e; i++)
    pow[i] = pow[i - 1] * p;
  function<void(int, unsigned long long)> rec = [&](int i, unsigned long long r) {
    if (i == e || r > M) {
      V a{};
      for (int h = 1, l = 0; h <= M - 2; h++) {
        while (l < M && req[l + 1] <= v[h])
          l++;
        a[h] = l;
      }
      res[a] += I(pow[e - i]);
      return;
    }
    for (int d = 0; d < p; d++) {
      unsigned long long s = r + pow[i] * d;
      int delta[70] = {};
      for (unsigned long long j = s ? s : pow[i + 1]; j <= M; j += pow[i + 1])
        for (int h = int(j); h <= M; h++)
          v[h]++, delta[h]++;
      rec(i + 1, s);
      for (int h = 1; h <= M; h++)
        v[h] -= delta[h];
    }
  };
  rec(0, 0);
  return res;
}
struct H {
  size_t operator()(const V &a) const {
    return hash<string_view>()({(char *)a.data(), size_t(M)});
  }
};
int main(int argc, char **argv) {
  if (argc != 2)
    return 2;
  M = atoi(argv[1]);
  assert(M >= 3 && M <= 60);
  vector<int> ps;
  for (int i = 2; i <= M; i++) {
    bool ok = 1;
    for (int j = 2; j < i; j++)
      if (i % j == 0)
        ok = 0;
    if (ok)
      ps.push_back(i);
  }
  ps.push_back(M + 1);
  unordered_map<V, I, H> states;
  V init;
  init.fill(M);
  init[0] = 1;
  states[init] = 1;
  I tot = 1;
  for (int i = 0; i + 1 < ps.size(); i++) {
    int p = ps[i], lim = ps[i + 1] - 1;
    auto L = loc(p);
    I f = 0;
    for (auto &[b, k] : L)
      f += k;
    tot *= f;
    decltype(states) ns;
    for (auto &[a, w] : states)
      for (auto &[b, k] : L) {
        V c{};
        int best = a[0];
        bool ok = true, open = false;
        for (int h = 1; h <= M - 2; h++) {
          // Once a value is uncertain, store all remaining capacities. Zero is
          // a discarded entry.
          int z = min(a[h], b[h]);
          if (!open && z > lim && lim - h > best + 1) {
            ok = false;
            break;
          }
          if (z > lim)
            open = true;
          if (open) {
            c[h] = z;
            continue;
          }
          int r = z - h;
          if (r > best + 1) {
            ok = false;
            break;
          }
          best = max(best, r);
        }
        if (ok) {
          for (int h = 1; h <= M - 2; h++)
            if (c[h] <= h + best)
              c[h] = 0;
          c[0] = best;
          ns[c] += w * k;
        }
      }
    states.swap(ns);
    I sum = 0;
    for (auto &[a, w] : states)
      sum += w;
    cerr << p << " " << L.size() << " " << states.size() << " " << clock() / 1e6
         << endl;
    cout << M << " " << p << " " << tot - sum << " " << tot << endl;
  }
}
