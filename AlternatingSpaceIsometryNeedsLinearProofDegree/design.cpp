// Sanity check only: does onto-FPHP^m_n have a Nullstellensatz refutation of degree <= d over F_p?
// Equivalently: is there NO degree-d design (functional on partial matchings of size <= d with
// E(empty)=1, every pigeon/hole axiom times a matching monomial of degree <= d-1 mapped to 0)?
// Usage: design p m n d   -> prints "REFUTED" (refutation of degree d exists) or "DESIGN" (none).
#include <bits/stdc++.h>
using namespace std;
typedef unsigned long long u64;
int p, m, n, d;
vector<vector<int>> mats; // each matching: hole -> pigeon (or -1)
unordered_map<u64, int> idx;
u64 key(const vector<int>& h) { u64 k = 0; for (int j = 0; j < n; j++) k = k * (m + 1) + (h[j] + 1); return k; }
void gen(vector<int>& h, int j, int sz, vector<char>& used) {
    if (j == n) { idx[key(h)] = mats.size(); mats.push_back(h); return; }
    h[j] = -1; gen(h, j + 1, sz, used);
    if (sz < d) for (int i = 0; i < m; i++) if (!used[i]) { used[i] = 1; h[j] = i; gen(h, j + 1, sz + 1, used); used[i] = 0; h[j] = -1; }
}
int inv(int a) { int r = 1, e = p - 2; a %= p; while (e) { if (e & 1) r = r * a % p; a = a * a % p; e >>= 1; } return r; }
int main(int argc, char** argv) {
    p = atoi(argv[1]); m = atoi(argv[2]); n = atoi(argv[3]); d = atoi(argv[4]);
    vector<int> h(n, -1); vector<char> used(m, 0);
    gen(h, 0, 0, used);
    int N = mats.size();
    // sparse rows
    vector<vector<pair<int,int>>> rows;
    for (int r = 0; r < N; r++) {
        auto& M = mats[r]; int sz = 0; vector<char> pu(m, 0);
        for (int j = 0; j < n; j++) if (M[j] >= 0) { sz++; pu[M[j]] = 1; }
        if (sz > d - 1) continue;
        for (int i = 0; i < m; i++) if (!pu[i]) { // pigeon axiom
            vector<pair<int,int>> row; row.push_back({r, p - 1});
            for (int j = 0; j < n; j++) if (M[j] < 0) { auto H = M; H[j] = i; row.push_back({idx[key(H)], 1}); }
            rows.push_back(row);
        }
        for (int j = 0; j < n; j++) if (M[j] < 0) { // hole axiom
            vector<pair<int,int>> row; row.push_back({r, p - 1});
            for (int i = 0; i < m; i++) if (!pu[i]) { auto H = M; H[j] = i; row.push_back({idx[key(H)], 1}); }
            rows.push_back(row);
        }
    }
    // optional invariance constraints: args after d of form P,a,b  H,a,b  D,a,b
    for (int ai = 5; ai < argc; ai++) {
        char t; int a, b; sscanf(argv[ai], "%c,%d,%d", &t, &a, &b);
        for (int r = 0; r < N; r++) {
            vector<int> H(n, -1); auto& M = mats[r];
            for (int j = 0; j < n; j++) {
                int jj = j, ii = M[j];
                if (t == 'H' || t == 'D') { if (j == a) jj = b; else if (j == b) jj = a; }
                if ((t == 'P' || t == 'D') && ii >= 0) { if (ii == a) ii = b; else if (ii == b) ii = a; }
                H[jj] = ii;
            }
            int s = idx[key(H)]; if (s != r) rows.push_back({{r, 1}, {s, p - 1}});
        }
    }
    // Gaussian elimination: is e_{empty} in the row span? empty matching has index 0.
    int empty = idx[key(vector<int>(n, -1))];
    vector<vector<uint8_t>> piv(N); // pivot rows by leading column
    auto reduce = [&](vector<uint8_t>& v) -> int {
        for (int c = 0; c < N; c++) if (v[c]) {
            if (piv[c].empty()) return c;
            int f = v[c];
            auto& P = piv[c];
            for (int k = c; k < N; k++) if (P[k]) v[k] = (v[k] + (p - f) * P[k]) % p;
        }
        return -1;
    };
    for (auto& row : rows) {
        vector<uint8_t> v(N, 0); for (auto& e : row) v[e.first] = (v[e.first] + e.second) % p;
        int c = reduce(v);
        if (c >= 0) { int iv = inv(v[c]); for (int k = c; k < N; k++) v[k] = v[k] * iv % p; piv[c] = v; }
    }
    vector<uint8_t> v(N, 0); v[empty] = 1;
    int c = reduce(v);
    printf("p=%d m=%d n=%d d=%d vars=%d rows=%zu : %s\n", p, m, n, d, N, rows.size(), c < 0 ? "REFUTED" : "DESIGN");
}
