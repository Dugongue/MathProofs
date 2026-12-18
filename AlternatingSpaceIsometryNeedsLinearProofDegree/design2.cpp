// Sanity check only. Degree-d Nullstellensatz design for onto-FPHP^m_n over F_p,
// restricted to designs invariant under a group H given by generators.
// If |H| is prime to p this restriction is without loss of generality (average over H).
// Usage: design2 p m n d [gen ...]; gen = "p<cycles>|h<cycles>", cycles "0-1-2.3-4" ; either side optional.
// Output: REFUTED (no H-invariant design: if |H| prime to p, a degree-d refutation exists) or DESIGN.
#include <bits/stdc++.h>
using namespace std;
typedef unsigned long long u64;
int p, m, n, d;
vector<vector<int>> mats;
unordered_map<u64, int> idx;
u64 key(const vector<int>& h) { u64 k = 0; for (int j = 0; j < n; j++) k = k * (m + 1) + (h[j] + 1); return k; }
void gen(vector<int>& h, int j, int sz, vector<char>& used) {
    if (j == n) { idx[key(h)] = mats.size(); mats.push_back(h); return; }
    h[j] = -1; gen(h, j + 1, sz, used);
    if (sz < d) for (int i = 0; i < m; i++) if (!used[i]) { used[i] = 1; h[j] = i; gen(h, j + 1, sz + 1, used); used[i] = 0; h[j] = -1; }
}
int inv(int a) { int r = 1, e = p - 2; a %= p; while (e) { if (e & 1) r = r * a % p; a = a * a % p; e >>= 1; } return r; }
vector<int> uf;
int fnd(int x) { while (uf[x] != x) x = uf[x] = uf[uf[x]]; return x; }
void parseCycles(const string& s, vector<int>& perm) {
    stringstream ss(s); string cyc;
    while (getline(ss, cyc, '.')) {
        if (cyc.empty()) continue;
        vector<int> c; stringstream cs(cyc); string t; while (getline(cs, t, '-')) c.push_back(stoi(t));
        for (size_t k = 0; k < c.size(); k++) perm[c[k]] = c[(k + 1) % c.size()];
    }
}
int main(int argc, char** argv) {
    p = atoi(argv[1]); m = atoi(argv[2]); n = atoi(argv[3]); d = atoi(argv[4]);
    vector<int> h(n, -1); vector<char> used(m, 0);
    gen(h, 0, 0, used);
    int N = mats.size();
    uf.resize(N); iota(uf.begin(), uf.end(), 0);
    for (int ai = 5; ai < argc; ai++) {
        string g = argv[ai]; vector<int> pp(m), hh(n); iota(pp.begin(), pp.end(), 0); iota(hh.begin(), hh.end(), 0);
        stringstream gs(g); string part;
        while (getline(gs, part, '|')) { if (part.empty()) continue; if (part[0] == 'p') parseCycles(part.substr(1), pp); else parseCycles(part.substr(1), hh); }
        for (int r = 0; r < N; r++) {
            vector<int> H(n, -1);
            for (int j = 0; j < n; j++) H[hh[j]] = mats[r][j] >= 0 ? pp[mats[r][j]] : -1;
            int s = idx[key(H)]; int a = fnd(r), b = fnd(s); if (a != b) uf[a] = b;
        }
    }
    vector<int> cls(N, -1); int C = 0;
    // order classes by matching size so that the empty matching is class 0
    for (int r = 0; r < N; r++) { int f = fnd(r); if (cls[f] < 0) cls[f] = C++; }
    int empty = cls[fnd(idx[key(vector<int>(n, -1))])];
    set<vector<pair<int,int>>> rowset;
    for (int r = 0; r < N; r++) {
        if (fnd(r) != r && false) continue;
        auto& M = mats[r]; int sz = 0; vector<char> pu(m, 0);
        for (int j = 0; j < n; j++) if (M[j] >= 0) { sz++; pu[M[j]] = 1; }
        if (sz > d - 1) continue;
        auto addrow = [&](map<int,int>& acc) {
            vector<pair<int,int>> row; for (auto& e : acc) if (e.second % p) row.push_back({e.first, e.second % p});
            if (!row.empty()) rowset.insert(row);
        };
        for (int i = 0; i < m; i++) if (!pu[i]) {
            map<int,int> acc; acc[cls[fnd(r)]] += p - 1;
            for (int j = 0; j < n; j++) if (M[j] < 0) { auto H = M; H[j] = i; acc[cls[fnd(idx[key(H)])]] += 1; }
            addrow(acc);
        }
        for (int j = 0; j < n; j++) if (M[j] < 0) {
            map<int,int> acc; acc[cls[fnd(r)]] += p - 1;
            for (int i = 0; i < m; i++) if (!pu[i]) { auto H = M; H[j] = i; acc[cls[fnd(idx[key(H)])]] += 1; }
            addrow(acc);
        }
    }
    // elimination with sparse-ish dense rows over classes
    vector<vector<uint8_t>> piv(C);
    auto reduce = [&](vector<uint8_t>& v) -> int {
        for (int c = 0; c < C; c++) if (v[c]) {
            if (piv[c].empty()) return c;
            int f = v[c]; auto& P = piv[c];
            for (int k = c; k < C; k++) if (P[k]) v[k] = (v[k] + (p - f) * P[k]) % p;
        }
        return -1;
    };
    // check e_empty after each batch is expensive; do once at end
    for (auto& row : rowset) {
        vector<uint8_t> v(C, 0); for (auto& e : row) v[e.first] = e.second;
        int c = reduce(v);
        if (c >= 0) { int iv = inv(v[c]); for (int k = c; k < C; k++) v[k] = v[k] * iv % p; piv[c] = v; }
    }
    vector<uint8_t> v(C, 0); v[empty] = 1;
    int c = reduce(v);
    printf("p=%d m=%d n=%d d=%d vars=%d classes=%d rows=%zu : %s\n", p, m, n, d, N, C, rowset.size(), c < 0 ? "REFUTED" : "DESIGN");
}
