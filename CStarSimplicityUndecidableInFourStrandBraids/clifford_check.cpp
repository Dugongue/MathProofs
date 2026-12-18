// Sanity check of the exact Clifford formula (Monte Carlo over Steinhaus phases):
//   E tr|sum xi_i g_i|^p / N = (1/2) E[(n+sqrt(n^2-|S|^2))^{p/2} + (n-sqrt(n^2-|S|^2))^{p/2}],
//   RHS / N = E|S|^p,  S = sum xi_i.   Prints LHS/RHS and the limit 2^{p/2-1}/Gamma(1+p/2).
#include <cstdio>
#include <cmath>
#include <random>
#include <complex>
using namespace std;
int main() {
    mt19937_64 rng(99); uniform_real_distribution<double> U(0, 2*3.14159265358979323846);
    int ns[] = {3, 5, 10, 40, 200};
    double ps[] = {1.0, 1.5, 1.9, 3.0, 5.0};
    const int M = 400000;
    for (int n : ns) for (double p : ps) {
        double L = 0, R = 0;
        for (int s = 0; s < M; s++) {
            complex<double> S = 0;
            for (int i = 0; i < n; i++) S += polar(1.0, U(rng));
            double r2 = norm(S), w = sqrt(max(0.0, (double)n*n - r2));
            L += 0.5*(pow(n + w, p/2) + pow(max(0.0, n - w), p/2));
            R += pow(r2, p/2);
        }
        double q = p/2;
        printf("n=%3d p=%.2f  LHS/RHS=%.5f   limit=%.5f\n", n, p, L/R, pow(2, q-1)/tgamma(1+q));
    }
}
