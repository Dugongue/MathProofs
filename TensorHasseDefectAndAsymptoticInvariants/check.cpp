// Sanity checks (enumeration only, not proofs) for REPORT.md.
// Computes commutative rank (random substitution) and noncommutative rank
// (blow-up rank / d with d = n-1, Derksen-Makam regularity) modulo P = 2^61-1,
// and the block ranks cr12 = rank(A|ker B), cr21 = rank(A mod im B) for random A, B.
// Build: g++ -O2 -std=c++17 check.cpp -o check
#include <cstdio>
#include <cstdint>
#include <vector>
#include <random>
#include <algorithm>
using namespace std;
typedef unsigned long long u64; typedef __uint128_t u128;
const u64 P = (1ULL << 61) - 1;
u64 mulm(u64 a, u64 b) { u128 c = (u128)a * b; u64 lo = (u64)(c & P), hi = (u64)(c >> 61); u64 r = lo + hi; if (r >= P) r -= P; return r; }
u64 addm(u64 a, u64 b) { u64 r = a + b; if (r >= P) r -= P; return r; }
u64 subm(u64 a, u64 b) { return a >= b ? a - b : a + P - b; }
u64 powm(u64 a, u64 e) { u64 r = 1; while (e) { if (e & 1) r = mulm(r, a); a = mulm(a, a); e >>= 1; } return r; }
u64 inv(u64 a) { return powm(a, P - 2); }
mt19937_64 rng(12345);
u64 rnd() { return rng() % P; }
typedef vector<vector<u64>> Mat;
Mat zeros(int r, int c) { return Mat(r, vector<u64>(c, 0)); }
int rankm(Mat a) {
  int R = a.size(); if (!R) return 0; int C = a[0].size(); int rk = 0;
  for (int c = 0; c < C && rk < R; c++) {
    int piv = -1; for (int i = rk; i < R; i++) if (a[i][c]) { piv = i; break; }
    if (piv < 0) continue; swap(a[piv], a[rk]); u64 iv = inv(a[rk][c]);
    for (int i = rk + 1; i < R; i++) if (a[i][c]) { u64 f = mulm(a[i][c], iv); for (int j = c; j < C; j++) a[i][j] = subm(a[i][j], mulm(f, a[rk][j])); }
    rk++;
  }
  return rk;
}
// kernel basis (columns) of a
vector<vector<u64>> kernel(Mat a) {
  int R = a.size(), C = a[0].size(); vector<int> pc; int rk = 0;
  for (int c = 0; c < C && rk < R; c++) {
    int piv = -1; for (int i = rk; i < R; i++) if (a[i][c]) { piv = i; break; }
    if (piv < 0) continue; swap(a[piv], a[rk]); u64 iv = inv(a[rk][c]);
    for (int j = 0; j < C; j++) a[rk][j] = mulm(a[rk][j], iv);
    for (int i = 0; i < R; i++) if (i != rk && a[i][c]) { u64 f = a[i][c]; for (int j = 0; j < C; j++) a[i][j] = subm(a[i][j], mulm(f, a[rk][j])); }
    pc.push_back(c); rk++;
  }
  vector<bool> isp(C, false); for (int c : pc) isp[c] = true;
  vector<vector<u64>> ker;
  for (int f = 0; f < C; f++) if (!isp[f]) {
    vector<u64> v(C, 0); v[f] = 1;
    for (int i = 0; i < rk; i++) v[pc[i]] = subm(0, a[i][f]);
    ker.push_back(v);
  }
  return ker;
}
struct Space { int rows, cols; vector<Mat> A; };
Mat combo(const Space& S, const vector<u64>& x) { Mat M = zeros(S.rows, S.cols); for (size_t k = 0; k < S.A.size(); k++) for (int i = 0; i < S.rows; i++) for (int j = 0; j < S.cols; j++) if (S.A[k][i][j]) M[i][j] = addm(M[i][j], mulm(x[k], S.A[k][i][j])); return M; }
int cr(const Space& S) { vector<u64> x(S.A.size()); for (auto& t : x) t = rnd(); return rankm(combo(S, x)); }
int ncr(const Space& S) {
  int n = max(S.rows, S.cols); int d = max(1, n - 1);
  Mat M = zeros(S.rows * d, S.cols * d);
  for (size_t k = 0; k < S.A.size(); k++) {
    Mat X = zeros(d, d); for (auto& r : X) for (auto& t : r) t = rnd();
    for (int i = 0; i < S.rows; i++) for (int j = 0; j < S.cols; j++) if (S.A[k][i][j])
      for (int a = 0; a < d; a++) for (int b = 0; b < d; b++) M[i * d + a][j * d + b] = addm(M[i * d + a][j * d + b], mulm(S.A[k][i][j], X[a][b]));
  }
  int rk = rankm(M); if (rk % d) printf("  [warning: blow-up rank %d not divisible by %d]\n", rk, d); return rk / d;
}
// cr12, cr21 for a random B and random A in the space
void blocks(const Space& S, int& c12, int& c21) {
  vector<u64> xb(S.A.size()), xa(S.A.size()); for (auto& t : xb) t = rnd(); for (auto& t : xa) t = rnd();
  Mat B = combo(S, xb), A = combo(S, xa); int r = rankm(B);
  auto K = kernel(B); Mat AK = zeros(S.rows, K.size());
  for (size_t c = 0; c < K.size(); c++) for (int i = 0; i < S.rows; i++) { u64 s = 0; for (int j = 0; j < S.cols; j++) s = addm(s, mulm(A[i][j], K[c][j])); AK[i][c] = s; }
  c12 = K.empty() ? 0 : rankm(AK);
  Mat AB = zeros(S.rows, 2 * S.cols); for (int i = 0; i < S.rows; i++) for (int j = 0; j < S.cols; j++) { AB[i][j] = A[i][j]; AB[i][S.cols + j] = B[i][j]; }
  c21 = rankm(AB) - r;
}
Space exterior(int N, int k) {
  vector<int> lo, hi; for (int m = 0; m < (1 << N); m++) { int pc = __builtin_popcount(m); if (pc == k) lo.push_back(m); if (pc == k + 1) hi.push_back(m); }
  Space S; S.rows = hi.size(); S.cols = lo.size();
  for (int i = 0; i < N; i++) { Mat M = zeros(S.rows, S.cols);
    for (size_t c = 0; c < lo.size(); c++) { int s = lo[c]; if (s >> i & 1) continue; int t = s | (1 << i); int below = __builtin_popcount(s & ((1 << i) - 1));
      int r = find(hi.begin(), hi.end(), t) - hi.begin(); M[r][c] = (below & 1) ? P - 1 : 1; }
    S.A.push_back(M); }
  return S;
}
Space dsum(const Space& a, const Space& b) {
  Space S; S.rows = a.rows + b.rows; S.cols = a.cols + b.cols;
  for (auto& M : a.A) { Mat X = zeros(S.rows, S.cols); for (int i = 0; i < a.rows; i++) for (int j = 0; j < a.cols; j++) X[i][j] = M[i][j]; S.A.push_back(X); }
  for (auto& M : b.A) { Mat X = zeros(S.rows, S.cols); for (int i = 0; i < b.rows; i++) for (int j = 0; j < b.cols; j++) X[a.rows + i][a.cols + j] = M[i][j]; S.A.push_back(X); }
  return S;
}
int s2(int r) { return __builtin_popcount(r); }
void report(const char* name, const Space& S) {
  int c = cr(S), n = ncr(S), c12, c21; blocks(S, c12, c21);
  printf("%-28s size %3dx%-3d dim %2zu  cr %3d  ncr %3d  bound 2cr-s2(cr) %3d  cr12 %3d cr21 %3d (sum<=cr: %s)\n", name, S.rows, S.cols, S.A.size(), c, n, 2 * c - s2(c), c12, c21, (c12 + c21 <= c) ? "yes" : "NO");
}
int main() {
  Space sk = exterior(3, 1); // 3x3: e_i wedge on Q^3 -> Lambda^2 Q^3, the skew-symmetric 3x3 space
  report("skew3 = ext(3,1)", sk);
  report("ext(5,2)", exterior(5, 2));
  report("ext(7,3)", exterior(7, 3));
  report("ext(4,1)", exterior(4, 1));
  report("ext(6,2)", exterior(6, 2));
  report("skew3+skew3", dsum(sk, sk));
  report("ext(5,2)+skew3", dsum(exterior(5, 2), sk));
  return 0;
}
