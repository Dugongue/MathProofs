// Sanity checks (enumeration only) for REPORT.md.
// Part A: graph tensors T_G. For random small tripartite graphs G, compare
//   (i) brute-force #Z(F_q) for the bilinear system of T_G, q = 2, 3,
//   (ii) the closed formula  sum_{S covers E(V,H)} (q-1)^{n0-|S|} q^{P-c(S)},
//   (iii) min_S (|S| + c(S)) against brute-force vertex cover number tau(G).
// Part B: the tensor over Z[i]: B(l,g;u,v) = (l v, l u + g conj(v)) reduced mod p,
//   brute-force #Z(F_p) against 2p^5+3p^4-6p^3+2p^2 (p = 1 mod 4) and 3p^4-2p^2 (p = 3 mod 4).
// Build: g++ -O2 -std=c++17 checks.cpp -o checks
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cstdint>
#include <random>
using namespace std;
typedef long long ll;

struct Entry { int i, j, k; };

static ll ipow(ll b, int e) { ll r = 1; while (e--) r *= b; return r; }

int partA(unsigned seed) {
    mt19937 rng(seed);
    int nV = 1 + rng() % 3, nH = 1 + rng() % 3, nD = 1 + rng() % 3;
    int n = nV + nH + nD;
    // vertex ids: V: 0..nV-1, H: nV.., D: nV+nH..
    auto col = [&](int v) { return v < nV ? 0 : (v < nV + nH ? 1 : 2); };
    vector<pair<int,int>> E;
    for (int a = 0; a < n; a++) for (int b = a + 1; b < n; b++)
        if (col(a) != col(b) && rng() % 2) E.push_back({a, b});
    // indices: X = V-vertices then private x (HD edges); Y = H then private y (VD); Z = D then private z (VH)
    int nx = nV, ny = nH, nz = nD;
    vector<Entry> T;
    for (auto [a, b] : E) {
        int ca = col(a), cb = col(b);
        if (ca > cb) { swap(a, b); swap(ca, cb); }
        if (ca == 0 && cb == 1) T.push_back({a, b - nV, nz++});
        else if (ca == 0 && cb == 2) T.push_back({a, ny++, b - nV - nH});
        else T.push_back({nx++, a - nV, b - nV - nH});
    }
    int N = nx + ny;
    if (N > 11) return -1;
    // tau(G) brute force
    int tau = n;
    for (int m = 0; m < (1 << n); m++) {
        bool ok = true;
        for (auto [a, b] : E) if (!((m >> a) & 1) && !((m >> b) & 1)) { ok = false; break; }
        if (ok) tau = min(tau, __builtin_popcount(m));
    }
    // formula pieces
    int n0 = nV + nH, P = N - n0;
    int best = 1 << 30;
    for (int q : {2, 3}) {
        // brute force count
        ll cnt = 0;
        vector<int> x(nx), y(ny);
        ll tot = ipow(q, N);
        for (ll code = 0; code < tot; code++) {
            ll c = code;
            for (int t = 0; t < nx; t++) { x[t] = c % q; c /= q; }
            for (int t = 0; t < ny; t++) { y[t] = c % q; c /= q; }
            vector<int> out(nz, 0);
            for (auto &e : T) out[e.k] = (out[e.k] + x[e.i] * y[e.j]) % q;
            bool z = true; for (int v : out) if (v) { z = false; break; }
            if (z) cnt++;
        }
        // formula: S subset of V cup H vertices (n0 of them)
        ll f = 0;
        for (int m = 0; m < (1 << n0); m++) {
            bool ok = true; int cS = 0;
            for (auto [a, b] : E) {
                int ca = col(a), cb = col(b);
                if (ca != 2 && cb != 2 && !((m >> a) & 1) && !((m >> b) & 1)) ok = false;
            }
            if (!ok) continue;
            for (int w = nV + nH; w < n; w++) {
                bool inS = true;
                for (auto [a, b] : E) {
                    int u = -1;
                    if (a == w) u = b; else if (b == w) u = a;
                    if (u >= 0 && !((m >> u) & 1)) inS = false;
                }
                if (!inS) cS++;
            }
            int s = __builtin_popcount(m);
            f += ipow(q - 1, n0 - s) * ipow(q, P - cS);
            best = min(best, s + cS);
        }
        if (f != cnt) { printf("MISMATCH seed %u q %d brute %lld formula %lld\n", seed, q, cnt, f); return 1; }
    }
    if (best != tau) { printf("TAU MISMATCH seed %u tau %d best %d\n", seed, tau, best); return 1; }
    return 0;
}

int partB(int p) {
    // K = F_p[i]/(i^2+1). element (a,b) = a + b i. conj(a,b) = (a,-b).
    auto mul = [&](int a, int b, int c, int d, int &e, int &f) {
        e = ((a * c - b * d) % p + p) % p; f = (a * d + b * c) % p; };
    ll cnt = 0;
    for (int l0 = 0; l0 < p; l0++) for (int l1 = 0; l1 < p; l1++)
    for (int g0 = 0; g0 < p; g0++) for (int g1 = 0; g1 < p; g1++)
    for (int u0 = 0; u0 < p; u0++) for (int u1 = 0; u1 < p; u1++)
    for (int v0 = 0; v0 < p; v0++) for (int v1 = 0; v1 < p; v1++) {
        int a, b, c, d, e, f;
        mul(l0, l1, v0, v1, a, b);
        if (a || b) continue;
        mul(l0, l1, u0, u1, c, d);
        mul(g0, g1, v0, (p - v1) % p, e, f);
        if ((c + e) % p || (d + f) % p) continue;
        cnt++;
    }
    ll P = p, expect = (p % 4 == 1) ? 2*P*P*P*P*P + 3*P*P*P*P - 6*P*P*P + 2*P*P : 3*P*P*P*P - 2*P*P;
    printf("p=%d  #Z=%lld  expected=%lld  %s\n", p, cnt, expect, cnt == expect ? "ok" : "MISMATCH");
    return cnt != expect;
}

int main() {
    int bad = 0, done = 0;
    for (unsigned s = 1; s <= 400; s++) { int r = partA(s); if (r > 0) bad++; if (r == 0) done++; }
    printf("Part A: %d graphs checked, %d mismatches\n", done, bad);
    for (int p : {3, 5, 7, 11, 13}) bad += partB(p);
    return bad != 0;
}
