// Contrast check: the same generalized cross-product inequality with x an
// ARBITRARY element (not necessarily least), all sign patterns:
//   F(i,j) F(k,l) <= F(i,l) F(k,j)   for i<=k, j<=l, i,j,k,l != 0.
// Chan-Pak-Panova (arXiv 2306.09240, Thm 1.6) show this fails in general; the
// point of this program is that the checker does detect such failures, while
// cpc_least.cpp finds none when x is the least element.
// Usage: cpc_any n
#include <bits/stdc++.h>
using namespace std;
int n;
bool rel[12][12];
static long long cnt[9][9][9][19][19]; // x,y,z,k+9,l+9
int main(int argc, char** argv) {
    n = atoi(argv[1]);
    vector<pair<int,int>> pairs;
    for (int i = 0; i < n; i++) for (int j = i + 1; j < n; j++) pairs.push_back({i, j});
    int P = pairs.size();
    long long posets = 0, checks = 0, fails = 0, failsPosFirst = 0, cpcFails = 0, failsAllPos = 0;
    for (long long mask = 0; mask < (1LL << P); mask++) {
        memset(rel, 0, sizeof rel);
        for (int t = 0; t < P; t++) if (mask >> t & 1) rel[pairs[t].first][pairs[t].second] = 1;
        bool ok = true;
        for (int a = 0; a < n && ok; a++) for (int b = a + 1; b < n && ok; b++) if (rel[a][b]) for (int c = b + 1; c < n; c++) if (rel[b][c] && !rel[a][c]) { ok = false; break; }
        if (!ok) continue;
        posets++;
        memset(cnt, 0, sizeof cnt);
        vector<int> cur; vector<char> used(n, 0); vector<int> pos(n);
        function<void()> dfs = [&]() {
            if ((int)cur.size() == n) {
                for (int x = 0; x < n; x++) for (int y = 0; y < n; y++) for (int z = 0; z < n; z++)
                    if (x != y && y != z && x != z) cnt[x][y][z][pos[y] - pos[x] + 9][pos[z] - pos[y] + 9]++;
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
        for (int x = 0; x < n; x++) for (int y = 0; y < n; y++) for (int z = 0; z < n; z++) {
            if (x == y || y == z || x == z) continue;
            auto f = [&](int k, int l) -> long long { if (k < -8 || k > 8 || l < -8 || l > 8) return 0; return cnt[x][y][z][k + 9][l + 9]; };
            for (int k = 1; k < n; k++) for (int l = 1; l < n; l++) if (f(k,l) * f(k+1,l+1) > f(k+1,l) * f(k,l+1)) cpcFails++;
            for (int i = -n; i <= n; i++) for (int k = i; k <= n; k++) for (int j = -n; j <= n; j++) for (int l = j; l <= n; l++) {
                if (!i || !j || !k || !l) continue;
                checks++;
                if (f(i,j) * f(k,l) > f(i,l) * f(k,j)) { fails++; if (i > 0) failsPosFirst++; if (i > 0 && j > 0) failsAllPos++; }
            }
        }
    }
    printf("cpc_any n=%d posets=%lld CPC fails=%lld | GCPC(all signs) checks=%lld fails=%lld (i>0: %lld; all of i,j,k,l>0: %lld)\n", n, posets, cpcFails, checks, fails, failsPosFirst, failsAllPos);
}
