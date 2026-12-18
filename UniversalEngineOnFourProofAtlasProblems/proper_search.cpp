// Search for a proper non-clashing map psi on independent subsets W of
// F_2^k \ {0}, |W| <= k, with psi(W) a linear functional (bitmask), such that
// for every independent B the map W subset B -> psi(W)|_B is injective.
// psi(empty) = 0. Variables of size k are filled by the leftover value.
// Usage: proper_search k [seed]
#include <bits/stdc++.h>
using namespace std;
int k, N;
vector<vector<int>> sets;          // all independent sets, size <= k
unordered_map<long long, int> idOf;
vector<vector<int>> supers;        // supers[w] = ids of independent B containing set w
vector<vector<int>> subsOf;        // subsOf[b] = ids of subsets of set b (incl. empty, itself)
vector<int> val;                   // assigned functional or -1
static inline int par(int x) { return __builtin_parity(x); }
long long enc(const vector<int>& s) { long long e = 0; for (int x : s) e = e * 64 + x; return e * 8 + s.size(); }
bool indep(const vector<int>& s) {
    vector<int> basis;
    for (int v : s) { int x = v; for (int b : basis) x = min(x, x ^ b); if (!x) return false; basis.push_back(x); }
    return true;
}
void gen(vector<int>& cur, int start) {
    idOf[enc(cur)] = sets.size(); sets.push_back(cur);
    if ((int)cur.size() == k) return;
    for (int p = start; p <= N; p++) { cur.push_back(p); if (indep(cur)) gen(cur, p + 1); cur.pop_back(); }
}
int restrictTo(int f, const vector<int>& B) { int m = 0; for (size_t i = 0; i < B.size(); i++) if (par(f & B[i])) m |= 1 << i; return m; }
bool consistent(int w) {
    for (int b : supers[w]) {
        const auto& B = sets[b];
        int mine = restrictTo(val[w], B);
        for (int s : subsOf[b]) if (s != w && val[s] >= 0 && restrictTo(val[s], B) == mine) return false;
    }
    return true;
}
vector<int> order;
long long nodes = 0;
mt19937 rng;
bool dfs(size_t i) {
    if (++nodes > 200000000LL) return false;
    if (i == order.size()) return true;
    int w = order[i];
    vector<int> vals; for (int f = 0; f < (1 << k); f++) vals.push_back(f);
    shuffle(vals.begin(), vals.end(), rng);
    for (int f : vals) { val[w] = f; if (consistent(w) && dfs(i + 1)) return true; }
    val[w] = -1; return false;
}
int main(int argc, char** argv) {
    k = atoi(argv[1]); rng.seed(argc > 2 ? atoi(argv[2]) : 1);
    N = (1 << k) - 1;
    vector<int> cur; gen(cur, 1);
    int M = sets.size();
    supers.assign(M, {}); subsOf.assign(M, {});
    for (int b = 0; b < M; b++) {
        const auto& B = sets[b]; int m = B.size();
        for (int mask = 0; mask < (1 << m); mask++) {
            vector<int> s; for (int i = 0; i < m; i++) if (mask >> i & 1) s.push_back(B[i]);
            int id = idOf[enc(s)]; subsOf[b].push_back(id); supers[id].push_back(b);
        }
    }
    val.assign(M, -1); val[0] = 0; // empty set
    for (int w = 1; w < M; w++) if ((int)sets[w].size() < k) order.push_back(w);
    bool r = dfs(0);
    if (r) { // fill top level by leftover and verify everything
        for (int w = 1; w < M; w++) if ((int)sets[w].size() == k) {
            set<int> used; for (int s : subsOf[w]) if (s != w) used.insert(val[s]);
            for (int f = 0; f < (1 << k); f++) if (!used.count(f)) { val[w] = f; break; }
        }
        bool good = true;
        for (int b = 0; b < M; b++) { set<int> seen; for (int s : subsOf[b]) seen.insert(restrictTo(val[s], sets[b])); if ((int)seen.size() != (1 << sets[b].size())) good = false; }
        printf("k=%d proper non-clashing map FOUND, verified=%d, nodes=%lld, sets=%d\n", k, good, nodes, M);
        if (k <= 3) for (int w = 1; w < M; w++) { printf("{"); for (int x : sets[w]) printf(" %d", x); printf(" } -> %d\n", val[w]); }
    } else printf("k=%d search ended without solution (nodes=%lld)\n", k, nodes);
}
