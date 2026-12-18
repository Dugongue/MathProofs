// Sanity checks for REPORT.md (enumeration only, not proofs).
// (1) Reading rule: for directions in Z^2 with a positive relation, the
//     cycle-window labeling Z_g = (beta(g + p))_{p in N} satisfies the rule
//     Z_g = F(Z_{g+s_1},...,Z_{g+s_d}) at every point where it is defined.
// (2) Tile kernel: for s = (1,0),(0,1) on an n x n box, the DAG kernel of the
//     box violates NOR only at points with a child outside the box.
// (3) Free-bit lemma: with b independent bits to predict, the least depth of a
//     correct decision tree equals b (brute force over trees, b <= 3).
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <map>
#include <random>
#include <functional>
using namespace std;
typedef pair<int,int> P;

int check_reading(const vector<P>& s, const vector<int>& word, int L, mt19937& rng) {
    // word: indices into s whose sum is (0,0). Prefix sums p_1..p_k, p_k = 0.
    int k = word.size();
    vector<P> pref(k + 1);
    pref[0] = P(0, 0);
    for (int j = 1; j <= k; j++) pref[j] = P(pref[j-1].first + s[word[j-1]].first, pref[j-1].second + s[word[j-1]].second);
    if (pref[k] != P(0, 0)) return -1;
    vector<P> N(pref.begin() + 1, pref.end()); // p_1..p_k
    // for each n = p_j, representation n = p_{j-1} + u_j, with p_0 = p_k
    int W = 3 * L;
    vector<vector<int>> beta(W, vector<int>(W));
    for (auto& r : beta) for (auto& x : r) x = rng() & 1;
    auto B = [&](int x, int y) { return beta[x + L][y + L]; };
    auto Zval = [&](int x, int y, int idx) { return B(x + N[idx].first, y + N[idx].second); };
    int bad = 0, tested = 0;
    for (int x = -L/3; x <= L/3; x++) for (int y = -L/3; y <= L/3; y++) {
        for (int j = 1; j <= k; j++) {
            int idx = j - 1;                       // n = p_j
            int prevIdx = (j - 1 == 0) ? k - 1 : j - 2; // p_{j-1}, p_0 = p_k
            int child = word[j - 1];
            int lhs = Zval(x, y, idx);
            int rhs = Zval(x + s[child].first, y + s[child].second, prevIdx);
            tested++;
            if (lhs != rhs) bad++;
        }
    }
    printf("reading rule: k=%d tested=%d mismatches=%d\n", k, tested, bad);
    return bad;
}

void tile_kernel(int n) {
    // vertices (x,y) in [0,n)^2, arcs to (x+1,y),(x,y+1) inside box
    vector<vector<int>> K(n, vector<int>(n));
    for (int x = n - 1; x >= 0; x--) for (int y = n - 1; y >= 0; y--) {
        int any = 0;
        if (x + 1 < n && K[x+1][y]) any = 1;
        if (y + 1 < n && K[x][y+1]) any = 1;
        K[x][y] = !any;
    }
    int viol = 0, bnd = 0;
    for (int x = 0; x < n; x++) for (int y = 0; y < n; y++) {
        bool inside = (x + 1 < n) && (y + 1 < n);
        if (!inside) { bnd++; continue; }
        int nor = !(K[x+1][y] || K[x][y+1]);
        if (nor != K[x][y]) viol++;
    }
    printf("tile kernel n=%d: interior violations=%d boundary points=%d fraction=%.4f\n", n, viol, bnd, (double)bnd / (n * n));
}

// least depth of a tree that outputs all b bits correctly, worlds = {0,1}^b,
// questions = the b bits (and repeated questions allowed but useless)
int best_depth(int b, int known, int knownVal, int budget) {
    // consistent worlds: those agreeing with knownVal on mask known
    int cnt = 0;
    for (int w = 0; w < (1 << b); w++) if ((w & known) == (knownVal & known)) cnt++;
    if (cnt == 1) return 0;
    if (budget == 0) return 1000;
    int best = 1000;
    for (int q = 0; q < b; q++) {
        int m = known | (1 << q);
        int d0 = best_depth(b, m, knownVal & ~(1 << q), budget - 1);
        int d1 = best_depth(b, m, knownVal | (1 << q), budget - 1);
        int d = 1 + max(d0, d1);
        if (d < best) best = d;
    }
    return best;
}

int main() {
    mt19937 rng(12345);
    int bad = 0;
    bad += check_reading({{1,0},{0,1},{-1,-1}}, {0,1,2}, 60, rng);
    bad += check_reading({{2,0},{-3,0}}, {0,0,0,1,1}, 60, rng);
    bad += check_reading({{1,0},{-1,0},{0,1}}, {0,1}, 60, rng);
    bad += check_reading({{1,2},{-2,-1},{0,1},{1,-3}}, {0,1,3,2,2}, 60, rng);
    printf("total mismatches=%d\n", bad);
    for (int n : {10, 40, 160}) tile_kernel(n);
    for (int b = 1; b <= 3; b++) printf("free bits b=%d: optimal depth=%d\n", b, best_depth(b, 0, 0, b + 1));
    return 0;
}
