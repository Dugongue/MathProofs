// Search for an additive non-clashing map h on F_2^k \ {0}:
// h(d) is a linear functional (bitmask), and for every nonempty linearly
// independent D, the functional XOR_{d in D} h(d) is nonzero somewhere on D.
// Usage: additive_search k
#include <bits/stdc++.h>
using namespace std;
int k, N;
vector<vector<vector<int>>> byMax; // byMax[p] = independent sets with max element p
int h[64];
long long nodes = 0;
static inline int par(int x) { return __builtin_parity(x); }
bool indep(const vector<int>& s) {
    // check linear independence over F_2 via elimination
    vector<int> basis;
    for (int v : s) {
        int x = v;
        for (int b : basis) x = min(x, x ^ b);
        if (!x) return false;
        basis.push_back(x);
    }
    return true;
}
void gen(vector<int>& cur, int start) {
    if (!cur.empty()) byMax[cur.back()].push_back(cur);
    if ((int)cur.size() == k) return;
    for (int p = start; p <= N; p++) {
        cur.push_back(p);
        if (indep(cur)) gen(cur, p + 1);
        cur.pop_back();
    }
}
bool ok(int p) {
    for (auto& D : byMax[p]) {
        int H = 0;
        for (int d : D) H ^= h[d];
        bool hit = false;
        for (int d : D) if (par(H & d)) { hit = true; break; }
        if (!hit) return false;
    }
    return true;
}
bool dfs(int p) {
    nodes++;
    if (p > N) return true;
    for (int f = 1; f < (1 << k); f++) {
        if (!par(f & p)) continue;
        h[p] = f;
        if (ok(p) && dfs(p + 1)) return true;
    }
    return false;
}
int main(int argc, char** argv) {
    k = atoi(argv[1]);
    N = (1 << k) - 1;
    byMax.assign(N + 1, {});
    vector<int> cur;
    gen(cur, 1);
    bool r = dfs(1);
    printf("k=%d additive solution %s, nodes=%lld\n", k, r ? "FOUND" : "NONE", nodes);
    if (r) for (int p = 1; p <= N; p++) printf("h(%d)=%d\n", p, h[p]);
}
