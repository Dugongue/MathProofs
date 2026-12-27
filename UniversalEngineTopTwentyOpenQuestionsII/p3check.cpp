// Sanity check for Lemma P: path r1 - m - r2, 6 goods, endpoints hold <= 2 goods.
// mode 0: additive random; mode 1: random monotone set functions.
#include <cstdio>
#include <cstdlib>
#include <random>
#include <vector>
using namespace std;
const int G = 6, F = 1 << G;
double v[3][F]; // agent 0 = r1, 1 = m, 2 = r2
mt19937_64 rng(12345);
double U() { return uniform_real_distribution<double>(0, 1)(rng); }
bool efxTo(int i, int Si, int Sj) { // i does not strongly envy bundle Sj
  for (int g = 0; g < G; g++) if (Sj >> g & 1) if (v[i][Si] < v[i][Sj & ~(1 << g)] - 1e-12) return false;
  return true;
}
int main(int argc, char** argv) {
  int mode = atoi(argv[1]); long trials = atol(argv[2]); int maxEnd = argc > 3 ? atoi(argv[3]) : 2;
  long fails = 0;
  for (long t = 0; t < trials; t++) {
    for (int a = 0; a < 3; a++) {
      if (mode == 0) {
        double w[G]; int fam = rng() % 4;
        for (int g = 0; g < G; g++) { double x = U(); if (fam == 1) x = (U() < 0.2 ? 10 : 1); if (fam == 2) x = pow(x, 6); if (fam == 3) x = 1 + 0.01 * x; w[g] = x; }
        for (int S = 0; S < F; S++) { double s = 0; for (int g = 0; g < G; g++) if (S >> g & 1) s += w[g]; v[a][S] = s; }
      } else {
        double raw[F]; for (int S = 0; S < F; S++) raw[S] = (S ? U() * __builtin_popcount(S) * (rng() % 2 ? 1 : 0.3) : 0);
        for (int S = 0; S < F; S++) { double b = raw[S]; for (int T = S; T; T = (T - 1) & S) b = max(b, raw[T]); v[a][S] = b; }
      }
    }
    bool ok = false;
    for (int code = 0; code < 729 && !ok; code++) {
      int X[3] = {0, 0, 0}; int c = code;
      for (int g = 0; g < G; g++) { X[c % 3] |= 1 << g; c /= 3; }
      if (__builtin_popcount(X[0]) > maxEnd || __builtin_popcount(X[2]) > maxEnd) continue;
      if (efxTo(0, X[0], X[1]) && efxTo(1, X[1], X[0]) && efxTo(1, X[1], X[2]) && efxTo(2, X[2], X[1])) ok = true;
    }
    if (!ok) { fails++; if (fails <= 3) { printf("fail trial %ld\n", t); for (int a = 0; a < 3; a++) { for (int g = 0; g < G; g++) printf("%.4f ", v[a][1 << g]); printf("\n"); } } }
  }
  printf("mode=%d trials=%ld maxEnd=%d fails=%ld\n", mode, trials, maxEnd, fails);
}
