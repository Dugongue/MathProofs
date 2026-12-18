// Enumeration-only sanity checks for REPORT.md (no part of any proof).
// g++ -O2 -std=c++17 checks.cpp -o checks.exe
#include <cstdio>
#include <cmath>
#include <algorithm>

// Exponent E(alpha,rho) of the refined coefficient bound.
static double Eexp(double d, double a, double r) {
    return (2*d*a + 1 - (d-1)*(d*r-1)) / (2*d*(d*r-1));
}

// Feasibility of the refined constraint set for S with prime exponent theta:
// 1/(2d) < a < 1/d, 2/d < r < 1-theta, r > a + 3/(2d), E(a,r) < 0.
static bool feasibleS(double d, double theta) {
    const int N = 400;
    for (int i = 1; i < N; ++i) for (int j = 1; j < N; ++j) {
        double a = 1/(2*d) + (1/(2*d)) * i / N;
        double r = 2/d + ((1-theta) - 2/d) * j / N;
        if (r <= 2/d || r >= 1-theta) continue;
        if (r <= a + 1.5/d) continue;
        if (Eexp(d, a, r) < 0) return true;
    }
    return false;
}

static double thresholdS(double theta) {
    double lo = 2.0, hi = 12.0;
    for (int it = 0; it < 50; ++it) {
        double m = 0.5*(lo+hi);
        if (feasibleS(m, theta)) hi = m; else lo = m;
    }
    return hi;
}

// Closed form D(theta) = max(2/(1-theta), largest root of (d-1)(d(1-theta)-1) = 2).
static double Dclosed(double th) {
    double k = 1 - th;               // k d^2 - (1+k) d + 1 - 2 = 0
    double A = k, B = -(1+k), C = -1;
    double root = (-B + std::sqrt(B*B - 4*A*C)) / (2*A);
    return std::max(2/k, root);
}

// Model dyadic sum of the refined bound for ||E B e_n||, M = 1 (so Y = 1):
// term(X') = X'^(a+1/2) * min(1, w^{-(d-1)/2}) * min(1, X'^{-r} max(1,w)), w = (X' X)^{1/d}.
static double modelSum(double d, double a, double r, double X) {
    double s = 0;
    for (int k = 0; k < 4000; ++k) {
        double Xp = std::pow(2.0, k*0.05);
        double w = std::pow(Xp*X, 1/d);
        double t = std::pow(Xp, a+0.5) * std::min(1.0, std::pow(w, -(d-1)/2))
                 * std::min(1.0, std::pow(Xp, -r) * std::max(1.0, w));
        s = std::max(s, t);  // the sum is comparable to the maximal term (geometric decay on both sides)
    }
    return s;
}

int main() {
    std::printf("Threshold of the refined method in S (bisection vs closed form):\n");
    double ths[] = {0.0001, 0.1, 0.2, 1.0/3, 0.4, 0.5, 0.525, 17.0/30};
    for (double th : ths)
        std::printf("  theta=%.4f  bisection=%.4f  closed=%.4f\n", th, thresholdS(th), Dclosed(th));
    std::printf("  1+sqrt2 = %.6f, 80/19 = %.6f\n", 1+std::sqrt(2.0), 80.0/19);

    std::printf("\nkappa(d) = (1+2d-d^2)/(2d(d-1)) versus round-1 exponent (3-d)/(2d):\n");
    double ds[] = {2.1, 2.3, 1+std::sqrt(2.0), 2.6, 2.9, 3.0, 3.5};
    for (double d : ds)
        std::printf("  d=%.4f  kappa=%+.5f  old=%+.5f\n", d, (1+2*d-d*d)/(2*d*(d-1)), (3-d)/(2*d));

    std::printf("\nModel sum slope versus E (slope of log max-term in log X):\n");
    struct P { double d, a, r; } ps[] = {{2.6, 0.2, 0.95}, {3.2, 0.17, 0.9}, {4.5, 0.12, 0.47}, {2.2, 0.24, 0.98}};
    for (auto p : ps) {
        if (p.r <= p.a + 1.5/p.d) { std::printf("  skip\n"); continue; }
        double X1 = 1e30, X2 = 1e60;
        double s1 = modelSum(p.d, p.a, p.r, X1), s2 = modelSum(p.d, p.a, p.r, X2);
        double slope = (std::log(s2) - std::log(s1)) / (std::log(X2) - std::log(X1));
        std::printf("  d=%.2f a=%.3f rho=%.3f  slope=%+.5f  E=%+.5f\n", p.d, p.a, p.r, slope, Eexp(p.d, p.a, p.r));
    }
    return 0;
}
