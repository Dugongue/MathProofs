// Sanity check for Theorem 3 (hidden r-subset test): u = e0, c = e0 + e1 in V = C^2 (independent),
// f = (0, 1) (f(u)=0, f(c)=1), g = (1, 0) (g(u)=g(c)=1). For each r-subset K of [m] the slot vector
// s_K in V^{(x) m}; applying at site B the functional prod_{i in J} f_i prod_{i notin J} g_i to s_K
// must give [J = K]. Also check that the s_K are linearly independent (rank C(m,r)).
#include <cstdio>
#include <vector>
#include <cstdint>
typedef long long ll;
const ll P = 1000000007LL;
ll pw(ll a, ll e) { ll r = 1; a %= P; if (a < 0) a += P; while (e) { if (e & 1) r = r * a % P; a = a * a % P; e >>= 1; } return r; }
int rankmod(std::vector<std::vector<ll>> M) {
    int R = M.size(); if (!R) return 0; int C = M[0].size(), rk = 0;
    for (int c = 0; c < C && rk < R; ++c) {
        int piv = -1; for (int i = rk; i < R; ++i) if (M[i][c]) { piv = i; break; }
        if (piv < 0) continue; std::swap(M[piv], M[rk]);
        ll inv = pw(M[rk][c], P - 2);
        for (int i = 0; i < R; ++i) if (i != rk && M[i][c]) { ll f = M[i][c] * inv % P;
            for (int k = c; k < C; ++k) M[i][k] = ((M[i][k] - f * M[rk][k]) % P + P) % P; }
        ++rk;
    }
    return rk;
}
int main() {
    int bad = 0;
    for (int m = 2; m <= 7; ++m) for (int r = 1; r < m; ++r) {
        std::vector<int> subs; for (int s = 0; s < (1 << m); ++s) if (__builtin_popcount(s) == r) subs.push_back(s);
        int D = 1 << m; // dim V^{(x) m}
        std::vector<std::vector<ll>> S;
        for (int K : subs) { // s_K coefficients on basis e_{x}, x in {0,1}^m
            std::vector<ll> v(D, 0);
            for (int x = 0; x < D; ++x) { // component: prod over slots: u=e0 -> [x_i=0]; c=e0+e1 -> 1
                ll val = 1; for (int i = 0; i < m; ++i) { int xi = x >> i & 1; if (!(K >> i & 1) && xi) val = 0; }
                v[x] = val; }
            S.push_back(v);
        }
        int rk = rankmod(S);
        if (rk != (int)subs.size()) { ++bad; printf("independence fails m=%d r=%d\n", m, r); }
        for (int J : subs) for (size_t k = 0; k < subs.size(); ++k) {
            int K = subs[k]; ll tot = 0;
            for (int x = 0; x < D; ++x) { if (!S[k][x]) continue; ll w = 1;
                for (int i = 0; i < m; ++i) { int xi = x >> i & 1;
                    if (J >> i & 1) w *= (xi ? 1 : 0); else w *= (xi ? 0 : 1); }
                tot += w * S[k][x]; }
            if (tot != (J == K ? 1 : 0)) { ++bad; printf("test fails m=%d r=%d J=%d K=%d val=%lld\n", m, r, J, K, tot); }
        }
    }
    printf("hidden-subset test checks done, failures %d\n", bad);
    return 0;
}
