// Sanity check only (integers): for random graphs G, random permutation pi, H = pi(G), with
// z_{ik} = [pi(i) = k], delta_{ef} = z_{ik} z_{jl} - z_{jk} z_{il} (e = {i<j} in E(G), f = {k<l} in E(H)):
// (1) T^T A_e T = sum_f delta_{ef} B_f, (2) D D^T = I, D^T D = I.
#include <bits/stdc++.h>
using namespace std;
int main() {
    mt19937 rng(12345); int ok = 0, trials = 300;
    for (int t = 0; t < trials; t++) {
        int n = 3 + rng() % 8; vector<pair<int,int>> EG;
        for (int i = 0; i < n; i++) for (int j = i + 1; j < n; j++) if (rng() % 2) EG.push_back({i, j});
        vector<int> pi(n); iota(pi.begin(), pi.end(), 0); shuffle(pi.begin(), pi.end(), rng);
        set<pair<int,int>> EHs; for (auto e : EG) { int a = pi[e.first], b = pi[e.second]; EHs.insert({min(a,b), max(a,b)}); }
        vector<pair<int,int>> EH(EHs.begin(), EHs.end()); int m = EG.size();
        auto z = [&](int i, int k) { return pi[i] == k ? 1 : 0; };
        vector<vector<int>> D(m, vector<int>(m));
        for (int e = 0; e < m; e++) for (int f = 0; f < m; f++) { int i = EG[e].first, j = EG[e].second, k = EH[f].first, l = EH[f].second; D[e][f] = z(i,k)*z(j,l) - z(j,k)*z(i,l); }
        bool good = true;
        for (int e = 0; e < m && good; e++) {
            int i = EG[e].first, j = EG[e].second;
            for (int k = 0; k < n; k++) for (int l = 0; l < n; l++) {
                int lhs = z(i,k)*z(j,l) - z(j,k)*z(i,l), rhs = 0;
                for (int f = 0; f < m; f++) { if (EH[f].first == k && EH[f].second == l) rhs += D[e][f]; if (EH[f].first == l && EH[f].second == k) rhs -= D[e][f]; }
                if (lhs != rhs) good = false;
            }
        }
        for (int a = 0; a < m && good; a++) for (int b = 0; b < m; b++) { int s = 0, s2 = 0; for (int c = 0; c < m; c++) { s += D[a][c]*D[b][c]; s2 += D[c][a]*D[c][b]; } if (s != (a==b) || s2 != (a==b)) good = false; }
        ok += good;
    }
    printf("%d/%d OK\n", ok, trials);
}
