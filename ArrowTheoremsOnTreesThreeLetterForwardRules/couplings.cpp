// Enumeration-only sanity check: fixed-point self-couplings for the five "mixed" 3-letter classes.
// Letters 0,1 (the class C) and 2 (the letter a). F(2,s)=2, F(x,s)=g_s(x) for x in {0,1}.
// For each class and q, build pi(s,beta) as in the report, solve the (0,1) entry for beta,
// print the full residual of (F x F)_* (pi x pi) - pi and the disagreement 2s+2beta.
// g++ -O2 -std=c++17 couplings.cpp -o couplings
#include <cmath>
#include <cstdio>

int G[3][2];  // G[s][x] = g_s(x)
int F(int x, int s) { return x == 2 ? 2 : G[s][x]; }

void setmap(int s, char t) {  // t: 'i' id, 'w' swap, '0' const 0, '1' const 1
  for (int x = 0; x < 2; x++) G[s][x] = t == 'i' ? x : t == 'w' ? 1 - x : t - '0';
}

double rho[3];
void fixedRho(double q) {
  double p0 = 0.5;  // P(0 | C)
  for (int it = 0; it < 200000; it++) {
    double r[3] = {(1 - q) * p0, (1 - q) * (1 - p0), q}, out[3] = {0, 0, 0};
    for (int x = 0; x < 3; x++) for (int s = 0; s < 3; s++) out[F(x, s)] += r[x] * r[s];
    p0 = 0.5 * p0 + 0.5 * out[0] / (1 - q);
  }
  rho[0] = (1 - q) * p0; rho[1] = (1 - q) * (1 - p0); rho[2] = q;
}

double P[3][3], Q[3][3];
void build(double q, double s, double beta) {
  double c0 = rho[0] / (1 - q), c1 = rho[1] / (1 - q);
  P[2][2] = q - s; P[2][0] = P[0][2] = s * c0; P[2][1] = P[1][2] = s * c1;
  P[0][1] = P[1][0] = beta;
  P[0][0] = rho[0] - P[0][2] - beta; P[1][1] = rho[1] - P[1][2] - beta;
}
void push() {
  for (int x = 0; x < 3; x++) for (int y = 0; y < 3; y++) Q[x][y] = 0;
  for (int x = 0; x < 3; x++) for (int xp = 0; xp < 3; xp++) for (int s = 0; s < 3; s++) for (int sp = 0; sp < 3; sp++)
    Q[F(x, s)][F(xp, sp)] += P[x][xp] * P[s][sp];
}
double resid01(double q, double s, double b) { build(q, s, b); push(); return Q[0][1] - b; }

int main() {
  const char *name[5] = {"class1 AND-type", "class2 IMPL-type", "class3 notx&s", "class4 NAND", "class5 NOR"};
  const char *maps[5] = {"w0i", "w1i", "w0w", "w1w", "iw0"};  // g_2, g_0, g_1
  double qs[3] = {0.25, 0.5, 0.75};
  for (int c = 0; c < 5; c++) {
    setmap(2, maps[c][0]); setmap(0, maps[c][1]); setmap(1, maps[c][2]);
    for (double q : qs) {
      fixedRho(q);
      printf("%s q=%.2f rho=(%.4f,%.4f,%.4f)\n", name[c], q, rho[0], rho[1], rho[2]);
      double mind = 1e9;
      for (int k = 0; k <= 12; k++) {
        double s = (k == 0) ? 0 : q * pow(0.5, 13 - k);
        // scan beta on a grid for sign changes of resid01, refine by bisection
        double bmax = std::fmin(rho[0] - s * rho[0] / (1 - q), rho[1] - s * rho[1] / (1 - q));
        int N = 4000; double prev = resid01(q, s, 0);
        for (int t = 1; t <= N; t++) {
          double b = bmax * t / N, cur = resid01(q, s, b);
          if (prev == 0 || prev * cur < 0) {
            double lo = bmax * (t - 1) / N, hi = b;
            for (int it = 0; it < 100; it++) { double m = 0.5 * (lo + hi); if (resid01(q, s, lo) * resid01(q, s, m) <= 0) hi = m; else lo = m; }
            double bb = 0.5 * (lo + hi); build(q, s, bb); push();
            double res = 0; for (int x = 0; x < 3; x++) for (int y = 0; y < 3; y++) res = std::fmax(res, fabs(Q[x][y] - P[x][y]));
            double dis = 2 * s + 2 * bb;
            if (dis > 1e-12) mind = std::fmin(mind, dis);
            printf("   s=%.3e beta=%.6f disagreement=%.6f maxresid=%.1e\n", s, bb, dis, res);
          }
          prev = cur;
        }
      }
      printf("   min nonzero disagreement found = %.6f\n", mind);
    }
  }
}
