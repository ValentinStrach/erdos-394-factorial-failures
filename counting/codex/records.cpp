#include <bits/stdc++.h>
using namespace std;
using I = __uint128_t;
ostream &operator<<(ostream &o, I x) {
  if (x >= 10)
    o << x / 10;
  return o << int(x % 10);
}
int M;
using V = array<unsigned char, 34>;
// H[l] first h for which p part of l! divides rising product.
map<V, I> local(int p) {
  int req[35] = {};
  for (int l = 1; l <= M; l++)
    for (int q = p; q <= l; q *= p)
      req[l] += l / q;
  int e = req[M], a = 1, q = p;
  while (q < M && a < e) {
    q *= p;
    a++;
  }
  assert(a <= e);
  I power[35] = {1};
  for (int i = 1; i <= e; i++)
    power[i] = power[i - 1] * p;
  map<V, I> out;
  for (int r = 0; r < q; r++) {
    int j = q - r;
    for (int t = 0; t <= (j <= M ? e - a : 0); t++) {
      I weight = j > M        ? power[e - a]
                 : t == e - a ? 1
                              : (p - 1) * power[e - a - t - 1];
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
  assert(M >= 3 && M <= 33);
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
