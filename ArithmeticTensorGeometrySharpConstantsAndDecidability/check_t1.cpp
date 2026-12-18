// Sanity check for Theorem 1 (exceptional scales): the triples 1 + (3^(2^t) - 1) = 3^(2^t).
// For t = 1..5 factor b = 3^(2^t) - 1 by trial division, compute the radical defect
// D = log c - log rad(abc), compare with the bound (t+1) log 2 - log 3, and with eta_t.
#include <cstdio>
#include <cmath>
#include <cstdint>
typedef unsigned long long u64;
int main() {
    for (int t = 1; t <= 5; ++t) {
        u64 m = 1ULL << t;
        u64 c = 1;
        for (u64 i = 0; i < m; ++i) c *= 3ULL;
        u64 b = c - 1, n = b, rad = 3; // rad(a b c) = 3 * rad(b), a = 1
        int v2 = 0;
        while (n % 2 == 0) { n /= 2; ++v2; }
        rad *= 2;
        for (u64 p = 3; p * p <= n; p += 2) {
            if (n % p == 0) { rad *= p; while (n % p == 0) n /= p; }
        }
        if (n > 1) rad *= n;
        double H = std::log((double)c);
        double D = H - std::log((double)rad);
        double bound = (t + 1) * std::log(2.0) - std::log(3.0);
        double eta_t = bound / ((double)m * std::log(3.0));
        printf("t=%d c=3^%llu v2(b)=%d (expect %d) D=%.6f bound=%.6f D>=bound:%s eta_t=%.6f actual D/H=%.6f log2c=%.3f\n",
               t, m, v2, t + 2, D, bound, D >= bound - 1e-12 ? "yes" : "NO", eta_t, D / H, H / std::log(2.0));
    }
    // Lower bound E(eta) >= floor(L + log2 L) - 2 with L = log2(1/eta): check that all t=1..T are exceptional
    for (int e = 5; e <= 60; ++e) {
        double eta = std::pow(2.0, -e);
        double L = e;
        int T = (int)std::floor(L + std::log2(L)) - 2;
        bool ok = true;
        for (int t = 1; t <= T; ++t) {
            double eta_t = ((t + 1) * std::log(2.0) - std::log(3.0)) / (std::pow(2.0, t) * std::log(3.0));
            if (eta_t < eta) ok = false;
        }
        int Tmax = 0; // largest t with eta_t >= eta and all smaller also
        for (int t = 1; t < 200; ++t) {
            double eta_t = ((t + 1) * std::log(2.0) - std::log(3.0)) / (std::pow(2.0, t) * std::log(3.0));
            if (eta_t >= eta) Tmax = t; else break;
        }
        if (e % 5 == 0 || !ok) printf("eta=2^-%d claimed T=%d ok=%s exact count from family=%d\n", e, T, ok ? "yes" : "NO", Tmax);
    }
    return 0;
}
