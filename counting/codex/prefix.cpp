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
map<V, I> loc(int p) {
  int e = 0;
  for (int a = M / p; a; a /= p)
    e += a;
  map<V, I> res;
  // track congruence of -n mod p^i, contributions for each h
  int v[40] = {}, req[40] = {};
  for (int h = 1; h <= M; h++) {
    req[h] = req[h - 1];
    for (int t = h; t % p == 0; t /= p)
      req[h]++;
  }
  I pow[40] = {1};
  for (int i = 1; i <= e; i++)
    pow[i] = pow[i - 1] * p;
  function<void(int, I)> rec = [&](int i, I r) {
    if (i == e || r > M) {
      V a{};
      for (int h = 1, l = 0; h <= M - 2; h++) {
        while (l < M && req[l + 1] <= v[h])
          l++;
        a[h] = l;
      }
      res[a] += pow[e - i];
      return;
    }
    for (int d = 0; d < p; d++) {
      I s = r + pow[i] * d;
      int delta[40] = {};
      for (I j = s ? s : pow[i + 1]; j <= M; j += pow[i + 1])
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
  assert(M >= 3 && M <= 33);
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
