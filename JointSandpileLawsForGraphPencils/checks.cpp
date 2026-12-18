// Sanity checks for REPORT.md (enumeration-only data, not proofs).
// g++ -O2 -std=c++17 checks.cpp -o checks && ./checks
#include <cstdio>
#include <cstdint>
#include <cmath>
#include <vector>
#include <random>
#include <map>
#include <algorithm>
using namespace std;

static mt19937_64 rng(20261218);

// corank of symmetric n x n matrix mod prime p
int corank_mod(vector<vector<int>> a, int p) {
    int n = a.size(), r = 0;
    for (int c = 0; c < n && r < n; c++) {
        int piv = -1;
        for (int i = r; i < n; i++) if (a[i][c] % p) { piv = i; break; }
        if (piv < 0) continue;
        swap(a[piv], a[r]);
        int inv = 1; for (int t = 0; t < p - 2; t++) inv = inv * a[r][c] % p;
        for (int i = 0; i < n; i++) if (i != r && a[i][c]) {
            int f = a[i][c] * inv % p;
            for (int j = c; j < n; j++) a[i][j] = ((a[i][j] - f * a[r][j]) % p + p) % p;
        }
        r++;
    }
    return n - r;
}

// limiting symmetric corank law nu(r) over F_q
double nu(int r, double q) {
    double c = 1; for (int j = 1; j < 200; j++) c *= 1 - pow(q, 1 - 2 * j);
    double e = 1; for (int i = 1; i <= r; i++) e *= 1 - pow(q, -i);
    return c * pow(q, -r * (r + 1) / 2.0) / e;
}

// reduced Laplacian (vertex N removed) of multigraph with multiplicity matrix w on N+1 vertices
vector<vector<int>> redlap(const vector<vector<int>>& w, int p) {
    int N = w.size() - 1;
    vector<vector<int>> L(N, vector<int>(N, 0));
    for (int i = 0; i < N; i++) {
        long long d = 0;
        for (int j = 0; j <= N; j++) if (j != i) d += w[i][j];
        L[i][i] = d % p;
        for (int j = 0; j < N; j++) if (j != i) L[i][j] = ((-w[i][j]) % p + p) % p;
    }
    return L;
}

vector<vector<int>> randw(int V, int M, bool bern) {
    vector<vector<int>> w(V, vector<int>(V, 0));
    for (int i = 0; i < V; i++) for (int j = i + 1; j < V; j++) {
        int x = bern ? (int)(rng() & 1) : (int)(rng() % M);
        w[i][j] = w[j][i] = x;
    }
    return w;
}

// Experiment: k base graphs, pencil points pts (nonneg integer vectors), prime p.
void experiment(const char* name, int p, int k, vector<vector<int>> pts, int Nred, int samples, bool bern, int M) {
    int S = pts.size();
    map<vector<int>, int> joint;  // capped coranks (0,1,>=2)
    vector<vector<int>> marg(S, vector<int>(3, 0));
    for (int s = 0; s < samples; s++) {
        vector<vector<vector<int>>> W(k);
        for (int i = 0; i < k; i++) W[i] = randw(Nred + 1, M, bern);
        vector<int> key(S);
        for (int t = 0; t < S; t++) {
            vector<vector<int>> w(Nred + 1, vector<int>(Nred + 1, 0));
            for (int a = 0; a <= Nred; a++) for (int b = 0; b <= Nred; b++)
                for (int i = 0; i < k; i++) w[a][b] += pts[t][i] * W[i][a][b];
            int r = corank_mod(redlap(w, p), p);
            key[t] = min(r, 2); marg[t][min(r, 2)]++;
        }
        joint[key]++;
    }
    double nu0 = nu(0, p), nu1 = nu(1, p), nu2 = 1 - nu0 - nu1;
    double lim[3] = {nu0, nu1, nu2};
    printf("== %s: p=%d k=%d points=%d reduced n=%d samples=%d\n", name, p, k, S, Nred, samples);
    for (int t = 0; t < S; t++) printf("  point %d marginal: %.4f %.4f %.4f (limit %.4f %.4f %.4f)\n", t,
        marg[t][0] / (double)samples, marg[t][1] / (double)samples, marg[t][2] / (double)samples, nu0, nu1, nu2);
    double tv = 0; int cells = 1; for (int t = 0; t < S; t++) cells *= 3;
    for (int c = 0; c < cells; c++) {
        vector<int> key(S); int x = c; double pr = 1;
        for (int t = 0; t < S; t++) { key[t] = x % 3; x /= 3; pr *= lim[key[t]]; }
        double emp = joint.count(key) ? joint[key] / (double)samples : 0;
        tv += fabs(emp - pr);
    }
    vector<int> zero(S, 0);
    double allz = joint.count(zero) ? joint[zero] / (double)samples : 0;
    printf("  P(all coranks 0) = %.5f vs nu(0)^%d = %.5f ; TV(joint capped, product) = %.4f\n",
        allz, S, pow(nu0, S), tv / 2);
}

int main() {
    // (1) inversion check: phi(r) from moments q^{C(m,2)} vs nu(r)
    for (double q : {2.0, 3.0}) {
        for (int r = 0; r <= 3; r++) {
            double phi = 0;
            for (int m = r; m < 60; m++) {
                // q-binomial [m r]
                double qb = 1; for (int i = 0; i < r; i++) qb *= (1 - pow(q, -(m - i))) / (1 - pow(q, -(i + 1)));
                double eta = 1; for (int i = 1; i <= m; i++) eta *= 1 - pow(q, -i);
                // q^{C(m-r,2)} * [m r]_q * q^{C(m,2)}/|GL_m(q)|, exponents combined to avoid overflow
                double ex = (m - r) * (m - r - 1) / 2.0 + (double)r * (m - r) - m * (m + 1) / 2.0;
                double term = ((m - r) % 2 ? -1 : 1) * qb * pow(q, ex) / eta;
                phi += term;
            }
            printf("q=%.0f r=%d inversion %.8f  nu %.8f\n", q, r, phi, nu(r, q));
        }
    }
    // (2) p=2, Erdos-Renyi G(n,1/2): G1, G2, G1+G2 (= symmetric difference mod 2)
    experiment("ER p=2 k=2", 2, 2, {{1,0},{0,1},{1,1}}, 50, 20000, true, 2);
    // (3) p=2, k=3: all 7 symmetric differences
    experiment("ER p=2 k=3", 2, 3, {{1,0,0},{0,1,0},{0,0,1},{1,1,0},{1,0,1},{0,1,1},{1,1,1}}, 40, 20000, true, 2);
    // (4) p=3, multiplicities uniform in {0,1,2}: pencil points of P^1(F_3)
    experiment("uniform p=3 k=2", 3, 2, {{1,0},{0,1},{1,1},{1,2}}, 40, 8000, false, 3);
    // (5) control, not covered by theorems: Erdos-Renyi at p=3
    experiment("ER p=3 k=2 (open case)", 3, 2, {{1,0},{0,1},{1,1},{1,2}}, 40, 8000, true, 2);
    return 0;
}
