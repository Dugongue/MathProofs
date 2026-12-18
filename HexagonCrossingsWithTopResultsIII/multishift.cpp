// Enumeration-only checks for the multi-mark switch (report f3).
//
// For a poset P on n elements and a set S of r marked elements, a linear
// extension L has an order type sigma (the order in which S appears) and a
// vector alpha (alpha_i = number of elements of P\S before the i-th element
// of S, indexed by the element, not by its rank).  N(sigma,alpha) counts them.
//
// Mode "ineq":   for every naturally labelled poset on n elements, every
//                r-subset S, every pair (sigma,alpha),(tau,beta) and every
//                d>=1 with alpha+d <= beta componentwise, check
//                N(sigma,alpha) N(tau,beta) <= N(sigma,alpha+d) N(tau,beta-d).
// Mode "switch": run the switch with initial marks S on every pair
//                (blank^d G, H blank^d) with alpha_G + d <= alpha_H and check:
//                choice-independence, output shape (U blank^d, blank^d V),
//                legality, involution; then count images and compare with
//                the counts (bijectivity onto the claimed image).
//                Optional third argument: only every k-th poset.
// Usage: multishift ineq n r     |  multishift switch n r d [stride]
#include <bits/stdc++.h>
using namespace std;
int n, r, D;
bool rel[12][12];
vector<vector<int>> exts;
static void genExt(vector<int>& cur, vector<char>& used) {
    if ((int)cur.size() == n) { exts.push_back(cur); return; }
    for (int v = 0; v < n; v++) if (!used[v]) {
        bool ok = true;
        for (int u = 0; u < n; u++) if (rel[u][v] && !used[u]) { ok = false; break; }
        if (!ok) continue;
        used[v] = 1; cur.push_back(v); genExt(cur, used); cur.pop_back(); used[v] = 0;
    }
}
// rows over P + D blanks; blanks are letters n..n+D-1
static int L;
static void trial(const vector<int>& A, const vector<int>& B, const vector<char>& M, vector<int>& AM, vector<int>& BM) {
    static vector<int> ua, ub; ua.clear(); ub.clear();
    for (int c = 0; c < L; c++) if (!M[A[c]]) ua.push_back(A[c]);
    for (int c = 0; c < L; c++) if (!M[B[c]]) ub.push_back(B[c]);
    AM = A; BM = B;
    int ia = 0, ib = 0;
    for (int c = 0; c < L; c++) if (!M[A[c]]) AM[c] = ub[ia++];
    for (int c = 0; c < L; c++) if (!M[B[c]]) BM[c] = ua[ib++];
}
static vector<char> runswitch(const vector<int>& A, const vector<int>& B, const vector<char>& S, vector<int>& Ao, vector<int>& Bo, int rule, bool& err) {
    vector<char> M = S;
    vector<int> AM, BM;
    while (true) {
        trial(A, B, M, AM, BM);
        int ca[24], cb[24];
        for (int c = 0; c < L; c++) { ca[AM[c]] = c; cb[BM[c]] = c; }
        int pick = -1;
        for (int u = 0; u < n; u++) for (int v = 0; v < n; v++) if (rel[u][v] && (ca[u] > ca[v] || cb[u] > cb[v])) {
            if (M[u] == M[v]) err = true;
            int f = M[u] ? v : u;
            if (rule == 0 && pick < 0) pick = f;
            if (rule == 1) pick = f;
        }
        if (pick < 0) { Ao = AM; Bo = BM; return M; }
        M[pick] = 1;
    }
}
int main(int argc, char** argv) {
    string mode = argv[1];
    n = atoi(argv[2]); r = atoi(argv[3]);
    D = mode == "switch" ? atoi(argv[4]) : 0;
    int stride = (mode == "switch" && argc > 5) ? atoi(argv[5]) : 1;
    L = n + D;
    vector<pair<int,int>> pairs;
    for (int i = 0; i < n; i++) for (int j = i + 1; j < n; j++) pairs.push_back({i, j});
    int P = pairs.size();
    long long nonflat = 0, nonflat1 = 0; long long posets = 0, checks = 0, fails = 0, tight = 0, swPairs = 0, swBad = 0, imgMismatch = 0;
    for (long long mask = 0; mask < (1LL << P); mask++) {
        memset(rel, 0, sizeof rel);
        for (int t = 0; t < P; t++) if (mask >> t & 1) rel[pairs[t].first][pairs[t].second] = 1;
        bool ok = true;
        for (int a = 0; a < n && ok; a++) for (int b = a + 1; b < n && ok; b++) if (rel[a][b]) for (int c = b + 1; c < n; c++) if (rel[b][c] && !rel[a][c]) { ok = false; break; }
        if (!ok) continue;
        posets++;
        if (mode == "switch" && (posets % stride)) continue;
        exts.clear();
        { vector<int> cur; vector<char> used(n, 0); genExt(cur, used); }
        int E = exts.size();
        vector<vector<int>> pos(E, vector<int>(n));
        for (int e = 0; e < E; e++) for (int i = 0; i < n; i++) pos[e][exts[e][i]] = i;
        // r-subsets
        vector<int> comb(r);
        function<void(int,int)> rec = [&](int d, int start) {
            if (d == r) {
                vector<char> inS(n, 0);
                for (int v : comb) inS[v] = 1;
                // key: order type (as permutation rank of S positions) + alpha
                // encode alpha_i in base (n-r+1); order type by sorting
                int B = n - r + 1;
                auto keyOf = [&](int e, vector<int>& alpha, vector<int>& ord) {
                    alpha.assign(r, 0);
                    for (int i = 0; i < r; i++) {
                        int c = 0;
                        for (int u = 0; u < n; u++) if (!inS[u] && pos[e][u] < pos[e][comb[i]]) c++;
                        alpha[i] = c;
                    }
                    ord.assign(r, 0);
                    for (int i = 0; i < r; i++) for (int j = 0; j < r; j++) if (pos[e][comb[j]] < pos[e][comb[i]]) ord[i]++;
                };
                map<pair<vector<int>,vector<int>>, long long> N;
                vector<vector<int>> alphaOf(E), ordOf(E);
                for (int e = 0; e < E; e++) { keyOf(e, alphaOf[e], ordOf[e]); N[{ordOf[e], alphaOf[e]}]++; }
                (void)B;
                if (mode == "ineq") {
                    for (auto& [k1, n1] : N) for (auto& [k2, n2] : N) {
                        const auto& al = k1.second; const auto& be = k2.second;
                        int dmax = 1 << 30;
                        for (int i = 0; i < r; i++) dmax = min(dmax, be[i] - al[i]);
                        for (int dd = 1; dd <= dmax; dd++) {
                            vector<int> a2 = al, b2 = be;
                            for (int i = 0; i < r; i++) { a2[i] += dd; b2[i] -= dd; }
                            auto it1 = N.find({k1.first, a2}); auto it2 = N.find({k2.first, b2});
                            long long R = (it1 == N.end() ? 0 : it1->second) * (it2 == N.end() ? 0 : it2->second);
                            long long Lh = n1 * n2;
                            checks++;
                            if (Lh > R) { fails++; if (fails < 6) printf("FAIL mask=%lld\n", mask); }
                            if (Lh == R) {
                                tight++;
                                long long A2 = it1->second, B2 = it2->second;
                                if (!(A2 == n1 && B2 == n2)) { nonflat++; if (dd == 1) nonflat1++; }
                            }
                        }
                    }
                } else {
                    vector<char> S(L, 0);
                    for (int v : comb) S[v] = 1;
                    // count images by target key, compare with domain count
                    map<pair<pair<vector<int>,vector<int>>,pair<vector<int>,vector<int>>>, long long> domCnt, imgCnt;
                    set<pair<int,int>> seenImg;
                    for (int g = 0; g < E; g++) for (int h = 0; h < E; h++) {
                        bool le = true;
                        for (int i = 0; i < r; i++) if (alphaOf[g][i] + D > alphaOf[h][i]) le = false;
                        if (!le) continue;
                        swPairs++;
                        vector<int> A(L), Bv(L);
                        for (int t = 0; t < D; t++) A[t] = n + t;
                        for (int i = 0; i < n; i++) A[D + i] = exts[g][i];
                        for (int i = 0; i < n; i++) Bv[i] = exts[h][i];
                        for (int t = 0; t < D; t++) Bv[n + t] = n + t;
                        vector<int> Ao, Bo, Ao2, Bo2, Ar, Br;
                        bool err = false;
                        auto C0 = runswitch(A, Bv, S, Ao, Bo, 0, err);
                        auto C1 = runswitch(A, Bv, S, Ao2, Bo2, 1, err);
                        bool bad = err;
                        if (C0 != C1 || Ao != Ao2 || Bo != Bo2) bad = true;
                        for (int t = 0; t < D; t++) if (Ao[n + t] != n + t || Bo[t] != n + t) bad = true;
                        auto Cr = runswitch(Ao, Bo, S, Ar, Br, 0, err);
                        if (Ar != A || Br != Bv || Cr != C0 || err) bad = true;
                        if (!bad) {
                            // locate U and V among extensions (legality)
                            vector<int> U(Ao.begin(), Ao.begin() + n), V(Bo.begin() + D, Bo.end());
                            int iu = lower_bound(exts.begin(), exts.end(), U) - exts.begin();
                            int iv = lower_bound(exts.begin(), exts.end(), V) - exts.begin();
                            if (iu >= E || exts[iu] != U || iv >= E || exts[iv] != V) bad = true;
                            else {
                                vector<int> ea = alphaOf[g], eb = alphaOf[h];
                                for (int i = 0; i < r; i++) { ea[i] += D; eb[i] -= D; }
                                if (alphaOf[iu] != ea || alphaOf[iv] != eb || ordOf[iu] != ordOf[g] || ordOf[iv] != ordOf[h]) bad = true;
                                if (!seenImg.insert({iu, iv}).second) bad = true; // injectivity
                            }
                        }
                        if (bad) { swBad++; if (swBad < 6) printf("SWITCH BAD mask=%lld\n", mask); }
                    }
                    // image test: a target pair is in the image iff switch returns blanks to (front, back)
                    for (int u = 0; u < E; u++) for (int v = 0; v < E; v++) {
                        bool le = true;
                        for (int i = 0; i < r; i++) if (alphaOf[u][i] < D || alphaOf[u][i] > alphaOf[v][i] + D) le = false;
                        // target: alpha_U = alpha_G + D, alpha_V = alpha_H - D with alpha_G + D <= alpha_H  <=> alpha_U <= alpha_V + D, alpha_U >= D
                        if (!le) continue;
                        vector<int> A(L), Bv(L);
                        for (int i = 0; i < n; i++) A[i] = exts[u][i];
                        for (int t = 0; t < D; t++) A[n + t] = n + t;
                        for (int t = 0; t < D; t++) Bv[t] = n + t;
                        for (int i = 0; i < n; i++) Bv[D + i] = exts[v][i];
                        vector<int> Ao, Bo; bool err = false;
                        runswitch(A, Bv, S, Ao, Bo, 0, err);
                        bool front = true;
                        for (int t = 0; t < D; t++) if (Ao[t] != n + t || Bo[n + t] != n + t) front = false;
                        bool inImg = seenImg.count({u, v});
                        if (front != inImg) imgMismatch++;
                    }
                }
                return;
            }
            for (int v = start; v < n; v++) { comb[d] = v; rec(d + 1, v + 1); }
        };
        rec(0, 0);
    }
    if (mode == "ineq") printf("ineq n=%d r=%d posets=%lld checks=%lld fails=%lld equalities=%lld (equalities with N(a)!=N(a+d) or N(b)!=N(b-d): %lld, of which d=1: %lld)\n", n, r, posets, checks, fails, tight, nonflat, nonflat1);
    else printf("switch n=%d r=%d d=%d posets=%lld (stride %d) pairs=%lld bad=%lld imageTestMismatch=%lld\n", n, r, D, posets, stride, swPairs, swBad, imgMismatch);
}
