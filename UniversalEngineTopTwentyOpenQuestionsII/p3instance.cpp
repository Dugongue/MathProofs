// Checks the explicit 6-good instance of Proposition D3 (no disposal): goods 0 = t, 1..5 = g1..g5.
// Also checks that adding one extra good (value 1 for everyone) makes the lemma with disposal succeed.
#include <cstdio>
int N;
double w[3][7];
double val(int a, int S) { double s = 0; for (int g = 0; g < N; g++) if (S >> g & 1) s += w[a][g]; return s; }
bool efxTo(int i, int Si, int Sj) { for (int g = 0; g < N; g++) if (Sj >> g & 1) if (val(i, Si) < val(i, Sj & ~(1 << g))) return false; return true; }
int run() {
  int cnt = 0; long tot = 1; for (int i = 0; i < N; i++) tot *= 4;
  for (long code = 0; code < tot; code++) {
    int X[4] = {0, 0, 0, 0}; long c = code;
    for (int g = 0; g < N; g++) { X[c % 4] |= 1 << g; c /= 4; }
    int a = __builtin_popcount(X[0]), b = __builtin_popcount(X[1]), d = __builtin_popcount(X[2]);
    if (a > 2 || d > 2 || a + b + d != 6) continue;
    if (efxTo(0, X[0], X[1]) && efxTo(1, X[1], X[0]) && efxTo(1, X[1], X[2]) && efxTo(2, X[2], X[1])) {
      if (cnt == 0) printf("  example: r1=%x m=%x r2=%x discarded=%x\n", X[0], X[1], X[2], X[3]);
      cnt++;
    }
  }
  return cnt;
}
int main() {
  double r1[7] = {100, 1, 1, 10, 1, 1, 1}, m[7] = {100, 1, 1, 10, 1, 1, 1}, r2[7] = {1, 1, 1, 2, 1, 1, 1};
  for (int g = 0; g < 7; g++) { w[0][g] = r1[g]; w[1][g] = m[g]; w[2][g] = r2[g]; }
  N = 6; printf("6 goods: feasible allocations = %d\n", run());
  N = 7; printf("7 goods (extra good of value 1): feasible = %d\n", run());
}
