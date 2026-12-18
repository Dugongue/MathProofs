// Enumeration-only sanity check for the 3-letter, d=2 forward rules.
// g++ -O2 -std=c++17 classify3.cpp -o classify3
#include <cstdio>
#include <map>
#include <string>
#include <vector>
using namespace std;

int F[9];
int f(int x, int y) { return F[x * 3 + y]; }

bool permDictOn(int B) {
  // F(B^2) subset of B and F = sigma(b_i) with sigma a permutation of B
  vector<int> el;
  for (int a = 0; a < 3; a++) if (B >> a & 1) el.push_back(a);
  for (int x : el) for (int y : el) if (!(B >> f(x, y) & 1)) return false;
  for (int i = 0; i < 2; i++) {
    bool ok = true; int img = 0;
    for (int x : el) {
      int v = -1;
      for (int y : el) {
        int r = (i == 0) ? f(x, y) : f(y, x);
        if (v < 0) v = r; else if (v != r) ok = false;
      }
      img |= 1 << v;
    }
    if (ok && img == B) return true;
  }
  return false;
}

bool closedOnto(int B) {
  int img = 0;
  for (int x = 0; x < 3; x++) if (B >> x & 1)
    for (int y = 0; y < 3; y++) if (B >> y & 1) img |= 1 << f(x, y);
  return img == B;
}

// dictatorial on B: nontrivial partition P of B with class of F(b) a function of b_i
bool dictOn(int B) {
  if (!closedOnto(B)) return false;
  vector<int> el;
  for (int a = 0; a < 3; a++) if (B >> a & 1) el.push_back(a);
  int n = el.size();
  // enumerate labellings lab: el -> {0..n-1}, nonconstant
  int tot = 1; for (int k = 0; k < n; k++) tot *= n;
  for (int code = 0; code < tot; code++) {
    int lab[3] = {0, 0, 0}; int c = code;
    for (int k = 0; k < n; k++) { lab[el[k]] = c % n; c /= n; }
    bool nonconst = false;
    for (int k = 1; k < n; k++) if (lab[el[k]] != lab[el[0]]) nonconst = true;
    if (!nonconst) continue;
    for (int i = 0; i < 2; i++) {
      bool ok = true;
      for (int x : el) {
        int v = -1;
        for (int y : el) {
          int r = lab[(i == 0) ? f(x, y) : f(y, x)];
          if (v < 0) v = r; else if (v != r) ok = false;
        }
      }
      if (ok) return true;
    }
  }
  return false;
}

#include "pred.inc"
int main() {
  long mism = 0, nonrig = 0;
  map<string, int> cnt;
  long gap = 0;
  for (int idx = 0; idx < 19683; idx++) {
    int t = idx;
    for (int k = 0; k < 9; k++) { F[k] = t % 3; t /= 3; }
    bool pd = false, dc = false;
    for (int B = 1; B < 8; B++) {
      if (__builtin_popcount(B) < 2) continue;
      if (permDictOn(B)) pd = true;
      if (dictOn(B)) dc = true;
    }
    bool P = predNonrigid(); nonrig += P;

    if (!dc) { cnt["A_nondictatorial"]++; if (P) mism++; continue; }
    if (pd) { cnt["B_permdictator"]++; if (!P) mism++; continue; }
    gap++;
    // C-graph edges (a,i,a',eps): [F(b)=a] == eps ^ [b_i=a']
    int edges = 0, loops = 0, la = -1, li = -1, le = -1;
    for (int a = 0; a < 3; a++) for (int i = 0; i < 2; i++) for (int a2 = 0; a2 < 3; a2++)
      for (int e = 0; e < 2; e++) {
        bool ok = true;
        for (int x = 0; x < 3; x++) for (int y = 0; y < 3; y++) {
          int bi = (i == 0) ? x : y;
          if ((f(x, y) == a) != (bool)(e ^ (bi == a2))) ok = false;
        }
        if (ok) { edges++; if (a2 == a) { loops++; la = a; li = i; le = e; } }
      }
    // detect cycles of length 2,3 in the functional graph a->a'
    int nxt[3] = {-1, -1, -1};
    for (int a = 0; a < 3; a++) for (int i = 0; i < 2; i++) for (int a2 = 0; a2 < 3; a2++)
      for (int e = 0; e < 2; e++) {
        bool ok = true;
        for (int x = 0; x < 3; x++) for (int y = 0; y < 3; y++) {
          int bi = (i == 0) ? x : y;
          if ((f(x, y) == a) != (bool)(e ^ (bi == a2))) ok = false;
        }
        if (ok) { if (nxt[a] >= 0 && nxt[a] != a2) cnt["ERR_outdeg"]++; nxt[a] = a2; }
      }
    bool cyc = false;
    for (int a = 0; a < 3; a++) { int x = a; for (int s = 0; s < 3 && x >= 0; s++) { x = nxt[x]; if (x == a) cyc = true; } }
    if (!cyc) { if (cnt["C_gap_acyclic(rigid,Thm A)"] < 3) { printf("acyclic example F(x,y) rows x=0,1,2: "); for (int k = 0; k < 9; k++) printf("%d", F[k]); printf("\n"); } cnt["C_gap_acyclic(rigid,Thm A)"]++; if (P) mism++; continue; }
    if (loops != 1) { cnt["ERR_cycle_not_single_loop"]++; continue; }
    int a = la, i = li, j = 1 - i;
    int C[2], nc = 0; for (int x = 0; x < 3; x++) if (x != a) C[nc++] = x;
    if (le == 1) { cnt["D_eps1(nonrigid)"]++; if (!P) mism++; continue; }
    // eps = 0: maps g_s(x) = F(b_i=x, b_j=s) for x in C
    auto g = [&](int s, int x) { return (i == 0) ? f(x, s) : f(s, x); };
    // type: 0 id, 1 swap, 2 const C[0], 3 const C[1]
    auto type = [&](int s) {
      int u = g(s, C[0]), v = g(s, C[1]);
      if (u == a || v == a) return -1;
      if (u == C[0] && v == C[1]) return 0;
      if (u == C[1] && v == C[0]) return 1;
      return u == C[0] ? 2 : 3;
    };
    int ta = type(a), t0 = type(C[0]), t1 = type(C[1]);
    if (ta < 0 || t0 < 0 || t1 < 0) { cnt["ERR_residual"]++; continue; }
    if (ta >= 2) { cnt["E_eps0_ga_const(nonrigid)"]++; if (!P) mism++; continue; }
    if (t0 >= 2 && t1 >= 2 && t0 == t1) { cnt["F_eps0_KK(nonrigid)"]++; if (!P) mism++; continue; }
    if (t0 < 2 && t1 < 2) { cnt["G_eps0_allperm(rigid,Thm R1)"]++; if (P) mism++; continue; }
    // mixed: one constant side u, one permutation side u'
    int u, up, tu, tup;
    if (t0 >= 2) { u = C[0]; up = C[1]; tu = t0; tup = t1; } else { u = C[1]; up = C[0]; tu = t1; tup = t0; }
    if (tup >= 2) { cnt["ERR_mixed"]++; continue; }
    int e = (tu == 2) ? C[0] : C[1];
    char buf[128];
    snprintf(buf, sizeof buf, "H_mixed[e==u:%d, f_u':%d, f_a:%d]", e == u, tup == 1, ta == 1);
    cnt[buf]++; { bool nr = (e == u) || (tup == 0); if (nr != P) mism++; }
  }
  printf("gap rules: %ld   predicate non-rigid total: %ld   mismatches: %ld\n", gap, nonrig, mism);
  for (auto &kv : cnt) printf("%-40s %d\n", kv.first.c_str(), kv.second);
}
