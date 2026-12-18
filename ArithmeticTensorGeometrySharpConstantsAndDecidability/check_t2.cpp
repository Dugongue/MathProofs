// Sanity check for Theorem 2 (threshold-masked digits): for q prime, r auxiliary sites,
// threshold t, m = 1, build the value tensor's flattening for every subset Q of the
// non-input sites {u, y, aux_1..aux_r}, compute its rank by Gaussian elimination mod a large
// prime, and compare with (i) the number of distinct tuples on Q and (ii) the closed formula
// gain = m*(1-[u in Q]) + [ |J| < t ]  (in units of log q) when y in Q.
#include <cstdio>
#include <vector>
#include <map>
#include <cstdint>
typedef long long ll;
const ll P = 1000000007LL;
ll pw(ll a, ll e) { ll r = 1; a %= P; while (e) { if (e & 1) r = r * a % P; a = a * a % P; e >>= 1; } return r; }
int rankmod(std::vector<std::vector<ll>> M) {
    int R = M.size(); if (!R) return 0; int C = M[0].size(), rk = 0;
    for (int c = 0; c < C && rk < R; ++c) {
        int piv = -1; for (int i = rk; i < R; ++i) if (M[i][c]) { piv = i; break; }
        if (piv < 0) continue; std::swap(M[piv], M[rk]);
        ll inv = pw(M[rk][c], P - 2);
        for (int i = 0; i < R; ++i) if (i != rk && M[i][c]) {
            ll f = M[i][c] * inv % P;
            for (int k = c; k < C; ++k) M[i][k] = ((M[i][k] - f * M[rk][k]) % P + P) % P;
        }
        ++rk;
    }
    return rk;
}
int main() {
    int q = 5, m = 1; // u in [0, q^m)
    int bad = 0, total = 0;
    for (int r = 1; r <= 3; ++r) for (int t = 1; t <= r; ++t) {
        // inputs (u, v, b_1..b_{t-1})
        std::vector<std::vector<int>> rows; // per input: site values: [u, y, c_1..c_r]
        int qm = 1; for (int i = 0; i < m; ++i) qm *= q;
        int nb = 1; for (int i = 0; i < t - 1; ++i) nb *= q;
        for (int u = 0; u < qm; ++u) for (int v = 0; v < q; ++v) for (int bi = 0; bi < nb; ++bi) {
            std::vector<int> bs(t - 1); int x = bi; for (int s = 0; s < t - 1; ++s) { bs[s] = x % q; x /= q; }
            std::vector<int> row; row.push_back(u); row.push_back(u + qm * v);
            for (int j = 1; j <= r; ++j) { int alpha = j; int val = v, ap = 1;
                for (int s = 0; s < t - 1; ++s) { ap = ap * alpha % q; val = (val + bs[s] * ap) % q; }
                row.push_back(val); }
            rows.push_back(row);
        }
        int ns = 2 + r, N = rows.size();
        for (int mask = 0; mask < (1 << ns); ++mask) {
            // Q = sites in mask (side without the input site). Rank of flattening = rank of the N x (#distinct Q-tuples) incidence
            std::map<std::vector<int>, int> col;
            for (auto& rw : rows) { std::vector<int> key; for (int s = 0; s < ns; ++s) if (mask >> s & 1) key.push_back(rw[s]); col.emplace(key, (int)col.size()); }
            // actual flattening: rows indexed by (input, P-side values) which are distinct per input, so N rows
            std::vector<std::vector<ll>> M(N, std::vector<ll>(col.size(), 0));
            for (int i = 0; i < N; ++i) { std::vector<int> key; for (int s = 0; s < ns; ++s) if (mask >> s & 1) key.push_back(rows[i][s]); M[i][col[key]] = 1; }
            int rk = rankmod(M); ++total;
            if (rk != (int)col.size()) { ++bad; printf("rank mismatch r=%d t=%d mask=%d\n", r, t, mask); }
            if (mask & 2) { // y in Q: compare gain with formula
                int maskT = mask & ~2;
                std::map<std::vector<int>, int> col2;
                for (auto& rw : rows) { std::vector<int> key; for (int s = 0; s < ns; ++s) if (maskT >> s & 1) key.push_back(rw[s]); col2.emplace(key, 0); }
                // gain in units of log q: log_q(col.size()/col2.size())
                int ratio = col.size() / col2.size();
                int J = 0; for (int j = 0; j < r; ++j) if (mask >> (2 + j) & 1) ++J;
                int uin = mask & 1;
                int expect = m * (1 - uin) + (J < t ? 1 : 0);
                int qe = 1; for (int i = 0; i < expect; ++i) qe *= q;
                if ((int)col.size() != ratio * (int)col2.size() || ratio != qe) { ++bad; printf("gain mismatch r=%d t=%d mask=%d ratio=%d expect q^%d\n", r, t, mask, ratio, expect); }
            }
        }
    }
    printf("checked %d flattenings, mismatches %d\n", total, bad);
    return 0;
}
