// Sanity check for Lemma P' (with free disposal): path r1 - m - r2, pool of N goods,
// choose 6 of them, endpoints hold <= 2, P_3-EFX among the three; the other N-6 are discarded.
// mode 0: additive (four families); mode 1: random monotone set functions.
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <random>
#include <vector>
using namespace std;
int N, F;
vector<double> v[3];
mt19937_64 rng(777);
double U() { return uniform_real_distribution<double>(0, 1)(rng); }
bool efxTo(int i, int Si, int Sj) {
  for (int g = 0; g < N; g++) if (Sj >> g & 1) if (v[i][Si] < v[i][Sj & ~(1 << g)] - 1e-12) return false;
  return true;
}
int main(int argc, char** argv) {
  int mode = atoi(argv[1]); N = atoi(argv[2]); long trials = atol(argv[3]); F = 1 << N;
  for (int a = 0; a < 3; a++) v[a].assign(F, 0);
  long fails = 0;
  for (long t = 0; t < trials; t++) {
    for (int a = 0; a < 3; a++) {
      if (mode == 0) {
        vector<double> w(N); int fam = rng() % 5;
        for (int g = 0; g < N; g++) { double x = U(); if (fam == 1) x = (U() < 0.2 ? 10 : 1); if (fam == 2) x = pow(x, 6); if (fam == 3) x = 1 + 0.01 * x; if (fam == 4) x = pow(2.0, (int)(rng() % 12)) * (1 + 0.01 * U()); w[g] = x; }
        for (int S = 0; S < F; S++) { double s = 0; for (int g = 0; g < N; g++) if (S >> g & 1) s += w[g]; v[a][S] = s; }
      } else {
        vector<double> raw(F); for (int S = 0; S < F; S++) raw[S] = (S ? U() * __builtin_popcount(S) * (rng() % 2 ? 1 : 0.3) : 0);
        for (int S = 0; S < F; S++) { double b = raw[S]; for (int T = S; T; T = (T - 1) & S) b = max(b, raw[T]); v[a][S] = b; }
      }
    }
    bool ok = false;
    long tot = 1; for (int i = 0; i < N; i++) tot *= 4;
    for (long code = 0; code < tot && !ok; code++) {
      int X[4] = {0, 0, 0, 0}; long c = code;
      for (int g = 0; g < N; g++) { X[c % 4] |= 1 << g; c /= 4; }
      int a = __builtin_popcount(X[0]), b = __builtin_popcount(X[1]), d = __builtin_popcount(X[2]);
      if (a > 2 || d > 2 || a + b + d != 6) continue;
      if (efxTo(0, X[0], X[1]) && efxTo(1, X[1], X[0]) && efxTo(1, X[1], X[2]) && efxTo(2, X[2], X[1])) ok = true;
    }
    if (!ok) { fails++; if (fails <= 3) { printf("fail trial %ld\n", t); if (mode == 0) for (int a = 0; a < 3; a++) { for (int g = 0; g < N; g++) printf("%.4f ", v[a][1 << g]); printf("\n"); } } }
  }
  printf("mode=%d N=%d trials=%ld fails=%ld\n", mode, N, trials, fails);
}
