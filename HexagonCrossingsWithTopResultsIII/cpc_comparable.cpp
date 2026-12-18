// Enumeration-only check of Corollary B: if x is comparable with every other
// element, then F(i,j) F(k,l) <= F(i,l) F(k,j) for all i<=k, j<=l (all signs,
// i,j,k,l nonzero), where F(i,j) = #{L : L(y)-L(x)=i, L(z)-L(y)=j}.
// Posets with such an x are exactly ordinal sums A + {x} + B (A below x below B).
// We enumerate all naturally labelled A on c elements and B on m-c elements.
// Usage: cpc_comparable m
#include <bits/stdc++.h>
using namespace std;
static vector<vector<vector<char>>> posetsOn(int s) {
    vector<vector<vector<char>>> out;
    vector<pair<int,int>> pr;
    for (int i = 0; i < s; i++) for (int j = i + 1; j < s; j++) pr.push_back({i, j});
    for (long long mask = 0; mask < (1LL << pr.size()); mask++) {
        vector<vector<char>> r(s, vector<char>(s, 0));
        for (size_t t = 0; t < pr.size(); t++) if (mask >> t & 1) r[pr[t].first][pr[t].second] = 1;
        bool ok = true;
        for (int a = 0; a < s && ok; a++) for (int b = 0; b < s && ok; b++) if (r[a][b]) for (int c = 0; c < s; c++) if (r[b][c] && !r[a][c]) { ok = false; break; }
        if (ok) out.push_back(r);
    }
    return out;
}
int main(int argc, char** argv) {
    int m = atoi(argv[1]);
    long long nposets = 0, checks = 0, fails = 0;
    static long long cnt[8][8][17][17];
    for (int c = 0; c <= m; c++) {
        auto As = posetsOn(c), Bs = posetsOn(m - c);
        for (auto& A : As) for (auto& B : Bs) {
            nposets++;
            int n = m + 1; // elements: A = 0..c-1, x = c, B = c+1..m
            vector<vector<char>> rel(n, vector<char>(n, 0));
            for (int i = 0; i < c; i++) for (int j = 0; j < c; j++) rel[i][j] = A[i][j];
            for (int i = 0; i < m - c; i++) for (int j = 0; j < m - c; j++) rel[c + 1 + i][c + 1 + j] = B[i][j];
            for (int i = 0; i <= c; i++) for (int j = c; j < n; j++) if (i != j) rel[i][j] = 1;
            int x = c;
            memset(cnt, 0, sizeof cnt);
            vector<int> cur, pos(n); vector<char> used(n, 0);
            function<void()> dfs = [&]() {
                if ((int)cur.size() == n) {
                    for (int y = 0; y < n; y++) for (int z = 0; z < n; z++) if (y != x && z != x && y != z)
                        cnt[y][z][pos[y] - pos[x] + 8][pos[z] - pos[y] + 8]++;
                    return;
                }
                for (int v = 0; v < n; v++) if (!used[v]) {
                    bool g = true;
                    for (int u = 0; u < n; u++) if (rel[u][v] && !used[u]) { g = false; break; }
                    if (!g) continue;
                    used[v] = 1; pos[v] = cur.size(); cur.push_back(v); dfs(); cur.pop_back(); used[v] = 0;
                }
            };
            dfs();
            for (int y = 0; y < n; y++) for (int z = 0; z < n; z++) {
                if (y == x || z == x || y == z) continue;
                auto f = [&](int k, int l) -> long long { if (k < -8 || k > 8 || l < -8 || l > 8) return 0; return cnt[y][z][k + 8][l + 8]; };
                for (int i = -n; i <= n; i++) for (int k = i; k <= n; k++) for (int j = -n; j <= n; j++) for (int l = j; l <= n; l++) {
                    if (!i || !j || !k || !l) continue;
                    checks++;
                    if (f(i,j) * f(k,l) > f(i,l) * f(k,j)) { fails++; if (fails < 5) printf("FAIL c=%d y=%d z=%d (%d,%d),(%d,%d)\n", c, y, z, i, j, k, l); }
                }
            }
        }
    }
    printf("cpc_comparable |P|=%d posets(A,B pairs)=%lld checks=%lld fails=%lld\n", m + 1, nposets, checks, fails);
}
