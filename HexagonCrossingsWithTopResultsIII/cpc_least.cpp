// Enumeration-only check of Corollary (cross-product inequalities when x is
// the least element).  For every naturally labelled poset Q on m elements we
// form P = Q + least element x (so |P| = m+1), and for every ordered pair of
// distinct y,z in Q compute F(k,l) = #{L : L(y)-L(x)=k, L(z)-L(y)=l},
// with l allowed negative.  We check
//   (CPC)  F(k,l) F(k+1,l+1) <= F(k+1,l) F(k,l+1),           k,l >= 1
//   (GCPC) F(i,j) F(k,l)     <= F(i,l) F(k,j),  1<=i<=k, j<=l, j,l != 0.
// Usage: cpc_least m
#include <bits/stdc++.h>
using namespace std;
int m;
bool rel[12][12];
long long F[12][12][25]; // [y][z][k][l+12] flattened below
int main(int argc, char** argv) {
    m = atoi(argv[1]);
    vector<pair<int,int>> pairs;
    for (int i = 0; i < m; i++) for (int j = i + 1; j < m; j++) pairs.push_back({i, j});
    int P = pairs.size();
    long long posets = 0, cpcChecks = 0, cpcFails = 0, gChecks = 0, gFails = 0;
    static long long cnt[10][10][12][25];
    for (long long mask = 0; mask < (1LL << P); mask++) {
        memset(rel, 0, sizeof rel);
        for (int t = 0; t < P; t++) if (mask >> t & 1) rel[pairs[t].first][pairs[t].second] = 1;
        bool ok = true;
        for (int a = 0; a < m && ok; a++) for (int b = a + 1; b < m && ok; b++) if (rel[a][b]) for (int c = b + 1; c < m; c++) if (rel[b][c] && !rel[a][c]) { ok = false; break; }
        if (!ok) continue;
        posets++;
        memset(cnt, 0, sizeof cnt);
        // enumerate linear extensions of Q by DFS; x sits at position 1, Q-element at index t has position t+2
        vector<int> cur; vector<char> used(m, 0);
        vector<int> pos(m);
        function<void()> dfs = [&]() {
            if ((int)cur.size() == m) {
                for (int y = 0; y < m; y++) for (int z = 0; z < m; z++) if (y != z) {
                    int k = pos[y] + 2 - 1;           // L(y) - L(x)
                    int l = pos[z] - pos[y];          // L(z) - L(y)
                    cnt[y][z][k][l + 12]++;
                }
                return;
            }
            for (int v = 0; v < m; v++) if (!used[v]) {
                bool g = true;
                for (int u = 0; u < m; u++) if (rel[u][v] && !used[u]) { g = false; break; }
                if (!g) continue;
                used[v] = 1; pos[v] = cur.size(); cur.push_back(v); dfs(); cur.pop_back(); used[v] = 0;
            }
        };
        dfs();
        auto f = [&](int y, int z, int k, int l) -> long long {
            if (k < 1 || k > 11 || l < -12 || l > 12 || l == 0) return 0;
            return cnt[y][z][k][l + 12];
        };
        for (int y = 0; y < m; y++) for (int z = 0; z < m; z++) if (y != z) {
            for (int k = 1; k <= m; k++) for (int l = 1; l <= m; l++) {
                cpcChecks++;
                if (f(y,z,k,l) * f(y,z,k+1,l+1) > f(y,z,k+1,l) * f(y,z,k,l+1)) cpcFails++;
            }
            for (int i = 1; i <= m; i++) for (int k = i; k <= m; k++)
                for (int j = -m; j <= m; j++) for (int l = j; l <= m; l++) {
                    if (j == 0 || l == 0) continue;
                    gChecks++;
                    if (f(y,z,i,j) * f(y,z,k,l) > f(y,z,i,l) * f(y,z,k,j)) { gFails++; if (gFails < 5) printf("GCPC FAIL mask=%lld y=%d z=%d i=%d j=%d k=%d l=%d\n", mask, y, z, i, j, k, l); }
                }
        }
    }
    printf("cpc_least |P|=%d posets=%lld CPC checks=%lld fails=%lld | GCPC(all signs) checks=%lld fails=%lld\n", m + 1, posets, cpcChecks, cpcFails, gChecks, gFails);
}
