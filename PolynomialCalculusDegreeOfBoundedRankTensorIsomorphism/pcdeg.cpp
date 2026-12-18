// Sanity check only. Does onto-FPHP^m_n have a polynomial calculus (PC) refutation of degree <= d over F_p?
// Works in the quotient by Boolean axioms and the functionality/injectivity monomials, i.e. in the span of
// matching monomials x_rho with |rho| <= d (a non-matching monomial of degree <= d is a multiple of an axiom).
// V = smallest subspace containing the pigeon and hole axioms, closed under f -> x_e * f whenever deg f <= d-1.
// Prints REFUTED if 1 in V, else NOREF. Usage: pcdeg p m n d
#include <bits/stdc++.h>
using namespace std;
typedef unsigned long long u64;
int p, m, n, d;
vector<vector<int>> mats; // hole -> pigeon or -1
vector<int> sz;
unordered_map<u64, int> idx;
u64 key(const vector<int>& h) { u64 k = 0; for (int j = 0; j < n; j++) k = k * (m + 1) + (h[j] + 1); return k; }
void gen(vector<int>& h, int j, int s, vector<char>& used) {
    if (j == n) { idx[key(h)] = mats.size(); mats.push_back(h); sz.push_back(s); return; }
    h[j] = -1; gen(h, j + 1, s, used);
    if (s < d) for (int i = 0; i < m; i++) if (!used[i]) { used[i] = 1; h[j] = i; gen(h, j + 1, s + 1, used); used[i] = 0; h[j] = -1; }
}
int inv(int a) { int r = 1, e = p - 2; a %= p; while (e) { if (e & 1) r = r * a % p; a = a * a % p; e >>= 1; } return r; }
int N;
vector<int> colOf, rowOf; // column order: degree d first
vector<vector<uint8_t>> piv; // indexed by column position
vector<int> pivList;
// returns column position of new pivot or -1
int insertVec(vector<uint8_t>& v) {
    for (int c = 0; c < N; c++) if (v[c]) {
        if (piv[c].empty()) {
            int f = inv(v[c]);
            for (int t = c; t < N; t++) v[t] = v[t] * f % p;
            piv[c] = v; pivList.push_back(c); return c;
        }
        int f = v[c]; auto& P = piv[c];
        for (int t = c; t < N; t++) if (P[t]) v[t] = (v[t] + (p - f) * P[t]) % p;
    }
    return -1;
}
int main(int argc, char** argv) {
    p = atoi(argv[1]); m = atoi(argv[2]); n = atoi(argv[3]); d = atoi(argv[4]);
    vector<int> h(n, -1); vector<char> used(m, 0);
    gen(h, 0, 0, used);
    N = mats.size();
    // column positions: sort by degree descending
    vector<int> order(N); iota(order.begin(), order.end(), 0);
    stable_sort(order.begin(), order.end(), [&](int a, int b) { return sz[a] > sz[b]; });
    colOf.assign(N, 0); rowOf = order;
    for (int c = 0; c < N; c++) colOf[order[c]] = c;
    piv.assign(N, {});
    int dstart = 0; while (dstart < N && sz[rowOf[dstart]] == d) dstart++; // columns >= dstart have degree < d
    deque<int> queue; // pivot columns whose vectors have degree < d and have not been expanded
    auto add = [&](vector<uint8_t>& v) { int c = insertVec(v); if (c >= dstart) queue.push_back(c); };
    // axioms
    int emptyM = idx[key(vector<int>(n, -1))];
    for (int i = 0; i < m; i++) { vector<uint8_t> v(N, 0); v[colOf[emptyM]] = p - 1; for (int j = 0; j < n; j++) { auto H = vector<int>(n, -1); H[j] = i; v[colOf[idx[key(H)]]] = 1; } add(v); }
    for (int j = 0; j < n; j++) { vector<uint8_t> v(N, 0); v[colOf[emptyM]] = p - 1; for (int i = 0; i < m; i++) { auto H = vector<int>(n, -1); H[j] = i; v[colOf[idx[key(H)]]] = 1; } add(v); }
    // closure. Note: a pivot vector with degree < d may later be modified? No: pivots are never changed once set.
    // But span(V cap W_{d-1}) = span of pivots with column >= dstart, so expanding each such pivot once suffices.
    while (!queue.empty()) {
        int c = queue.front(); queue.pop_front();
        vector<uint8_t> b = piv[c];
        for (int i = 0; i < m; i++) for (int j = 0; j < n; j++) {
            vector<uint8_t> v(N, 0); bool any = false;
            for (int t = 0; t < N; t++) if (b[t]) {
                auto M = mats[rowOf[t]]; // multiply x_{ij} * x_M
                if (M[j] == i) { v[t] = (v[t] + b[t]) % p; any = true; continue; }
                if (M[j] >= 0) continue; bool clash = false;
                for (int jj = 0; jj < n; jj++) if (M[jj] == i) clash = true;
                if (clash) continue;
                M[j] = i; int r = idx[key(M)]; int cc = colOf[r]; v[cc] = (v[cc] + b[t]) % p; any = true;
            }
            if (any) add(v);
        }
        if (!piv[colOf[emptyM]].empty()) {
            // check whether 1 in V: reduce e_empty
            vector<uint8_t> e(N, 0); e[colOf[emptyM]] = 1; bool zero = true;
            for (int cc = 0; cc < N; cc++) if (e[cc]) { if (piv[cc].empty()) { zero = false; break; } int f = e[cc]; for (int t = cc; t < N; t++) if (piv[cc][t]) e[t] = (e[t] + (p - f) * piv[cc][t]) % p; }
            if (zero) { printf("p=%d m=%d n=%d d=%d N=%d REFUTED\n", p, m, n, d, N); return 0; }
        }
    }
    vector<uint8_t> e(N, 0); e[colOf[emptyM]] = 1; bool zero = true;
    for (int cc = 0; cc < N; cc++) if (e[cc]) { if (piv[cc].empty()) { zero = false; break; } int f = e[cc]; for (int t = cc; t < N; t++) if (piv[cc][t]) e[t] = (e[t] + (p - f) * piv[cc][t]) % p; }
    { vector<int> cnt(d+1,0), tot(d+1,0); for (int c=0;c<N;c++){ tot[sz[rowOf[c]]]++; if(!piv[c].empty()) cnt[sz[rowOf[c]]]++; } for(int k=0;k<=d;k++) printf("deg%d pivots %d of %d; ",k,cnt[k],tot[k]); printf("\n"); }
    printf("p=%d m=%d n=%d d=%d N=%d %s\n", p, m, n, d, N, zero ? "REFUTED" : "NOREF");
}
