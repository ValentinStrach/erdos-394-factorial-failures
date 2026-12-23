#include <algorithm>
#include <iostream>
using namespace std;
int main() {
  int f = 1;
  for (int m = 1; m <= 10; m++) {
    f *= m;
    if (m < 3)
      continue;
    long long count = 0;
    for (int n = 0; n < f; n++) {
      long long b = 1;
      int first[11];
      fill(first, first + 11, -1);
      bool fail = false;
      for (int h = 0; h <= m - 2; h++) {
        if (h)
          b = b * (n + h) % f;
        int fac = 1;
        for (int l = 1; l <= m; l++) {
          fac *= l;
          int j = l - h;
          if (j > 0 && b % fac == 0 && first[j] < 0) {
            first[j] = h;
            if (j >= 2 && first[j - 1] == h)
              fail = true;
          }
        }
      }
      count += fail;
    }
    cout << m << " " << count << " " << f << endl;
  }
}
