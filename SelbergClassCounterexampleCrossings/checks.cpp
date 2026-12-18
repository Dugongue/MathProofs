// Sanity checks (not proofs) for the report in this folder.
// (1) Hankel transform in real dimension c maps e_t(r)=exp(-pi t r^2) to t^{-c/2} e_{1/t}
//     and satisfies (T_c B)' = -2 pi r T_{c+2} B on Gaussians.
// (2) Exponent bookkeeping: for given theta0 (primes in all intervals x^theta0 with
//     the right order of magnitude), find the infimum of degrees d for which the
//     parameter constraints of the construction are simultaneously satisfiable.
// Build: g++ -O2 -std=c++17 checks.cpp -o checks
#include <cmath>
#include <cstdio>

static const double PI = 3.14159265358979323846;

// (T_c B)(r) = 2 pi r^{1-c/2} int_0^inf B(p) J_{c/2-1}(2 pi r p) p^{c/2} dp
double hankel_gauss(double c, double t, double r) {
    double nu = c / 2 - 1, sum = 0, h = 2e-4, P = 12.0;
    for (double p = h / 2; p < P; p += h)
        sum += std::exp(-PI * t * p * p) * std::cyl_bessel_j(nu, 2 * PI * r * p) * std::pow(p, c / 2);
    return 2 * PI * std::pow(r, 1 - c / 2) * sum * h;
}

bool feasible(double d, double theta0, double &rho, double &alpha) {
    // need rho in (2/d, 1-theta0), h=1-rho, alpha in (1/(2d), min(1/d, h/2)]
    for (int i = 1; i < 4000; i++) {
        double r = 2.0 / d + i * 1e-5;
        if (r >= 1 - theta0) return false;
        double h = 1 - r, lo = 1 / (2 * d), hi = std::fmin(1 / d, h / 2);
        if (hi > lo + 1e-9) { rho = r; alpha = (lo + hi) / 2; return true; }
    }
    return false;
}

int main() {
    double cs[3] = {4.6, 5.5, 2.3}, ts[2] = {0.7, 1.9}, rs[3] = {0.3, 0.8, 1.4};
    double maxerr = 0, maxderr = 0;
    for (double c : cs) for (double t : ts) for (double r : rs) {
        double val = hankel_gauss(c, t, r), ex = std::pow(t, -c / 2) * std::exp(-PI * r * r / t);
        maxerr = std::fmax(maxerr, std::fabs(val - ex));
        double e = 1e-4;
        double der = (hankel_gauss(c, t, r + e) - hankel_gauss(c, t, r - e)) / (2 * e);
        double rhs = -2 * PI * r * hankel_gauss(c + 2, t, r);
        maxderr = std::fmax(maxderr, std::fabs(der - rhs));
    }
    printf("max |T_c e_t - t^{-c/2} e_{1/t}| = %.3e\n", maxerr);
    printf("max |(T_c e_t)' + 2 pi r T_{c+2} e_t| = %.3e\n", maxderr);

    double th[5] = {17.0 / 30, 0.525, 0.5 + 1e-6, 0.4, 0.2};
    const char *nm[5] = {"Guth-Maynard 17/30", "Baker-Harman-Pintz 0.525", "RH (1/2+)", "hyp. 0.4", "hyp. 0.2"};
    for (int k = 0; k < 5; k++) {
        double lo = 2.0, hi = 20.0, rho, al;
        for (int it = 0; it < 60; it++) {
            double mid = (lo + hi) / 2;
            if (feasible(mid, th[k], rho, al)) hi = mid; else lo = mid;
        }
        printf("%-26s threshold d* = %.6f  (2/(1-theta0) = %.6f)\n", nm[k], hi, 2 / (1 - th[k]));
    }
    double d = 4.25, rho, al;
    if (feasible(d, 0.525, rho, al))
        printf("d=4.25, theta0=0.525: rho=%.5f alpha=%.5f margins d*rho-2=%.5f h-theta0=%.5f h/2-alpha=%.5f alpha-1/(2d)=%.5f 1/d-alpha=%.5f\n",
               rho, al, d * rho - 2, 1 - rho - 0.525, (1 - rho) / 2 - al, al - 1 / (2 * d), 1 / d - al);
    return 0;
}
