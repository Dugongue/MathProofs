# Exact query measures on algebraically defined classes of Boolean functions

## Results table

| # | Statement (one line) | Status |
|---|---|---|
| 1 | For f = Q_G + L_S: the sensitive set at x is supp(Ax+s); s(f) = max weight in the coset K = s + col(A) = n - dist(1+s, col A) | PROVED |
| 2 | bs_x(f) = wt(y) + nu(G[Z(y)]) and C_x(f) = wt(y) + tau(G[Z(y)]), with y = Ax+s and Z(y) its zero set; hence exact bs and C | PROVED |
| 3 | The Fourier spectrum of (-1)^f is flat on the coset s + c + col(A) (c represents Q_G on ker A); deg(f) = max weight in that coset; sparsity = 2^rank(A) | PROVED (flatness classical) |
| 4 | s(f) >= rank_2(A), deg(f) >= rank_2(A), and abs(s(f) - deg(f)) <= min weight of c + col(A) | PROVED |
| 5 | Evasiveness criteria via even-neighbourhood sets; an odd number of perfect matchings gives s = bs = C = D = deg = n for every S | PROVED |
| 6 | If G - v has an odd number of perfect matchings for every v, then Q_G + L_S is evasive for every S (although s and deg may be n-1) | PROVED |
| 7 | s, bs, C, D, deg are additive over disjoint unions of graphs; D(f XOR g) = D(f) + D(g) on disjoint variables | PROVED |
| 8 | G bipartite implies deg = s and bs = C for every S; deg = s for every S iff Q_G vanishes on every even-neighbourhood set | PROVED |
| 9 | C(f) = n - min_y max_U and D(f) <= D*(f) = n - max_U min_y (U independent, y in K); D* is not always D (7-vertex example with D = s = 6 < D* = 7) | PROVED |
| 10 | Paths P_n, any S: all of s, bs, C, D, deg equal n, except n odd with (n+1)/2 + abs(S cap Odd) odd, where all equal n-1 | PROVED |
| 11 | Cycles C_n, any S: exact s, bs, C, D, deg (odd n: D = n always; even n: two parity defects phi_E, phi_O) | PROVED |
| 12 | Complete bipartite K_{a,b} (stars included), any S: s = deg = n - d_A - d_B, bs = C = D = n - max(d_A, d_B) | PROVED |
| 13 | Complete graphs K_n, any S: exact s, bs, C, D, deg (n odd: D = n, s = bs = C = n - [abs S even], deg = n - [abs S + [n = 3 mod 4] even]) | PROVED |
| 14 | Indicator of a linear code V: s = bs = C = D = s_1 = bs_1 = C_1 = abs(supp V^perp); s_0 = max column multiplicity of a check matrix; C_0 = spanning weight of V^perp; deg = max weight of V^perp; deg_2 = codim; sparsity 2^codim | PROVED |
| 15 | Repetition, parity, Hamming and RM(1,m) codes: all measures exact (Hamming: s_0 = 1, bs_0 = C_0 = deg = 2^(m-1), D = 2^m - 1; RM(1,m), m >= 3: s_0 = 1, bs_0 = C_0 = 4, all else n) | PROVED (RM uses a classical spanning theorem) |
| 16 | Block-parity compositions g(XOR B_1, ..., XOR B_k): s, bs, C, D, deg equal the block-size-weighted versions of the measures of g; deg_2 and sparsity are unchanged | PROVED |
| 17 | Symmetric functions: exact s_x, bs_x, C_x in terms of the maximal constant run containing abs(x) | PROVED (s, C known) |
| 18 | Weight-interval functions [a <= abs(x) <= b]: deg = n - 1 if 1 <= a, a + b = n and n odd; otherwise deg = n | PROVED |
| 19 | [abs(x) mod 3 in R]: s = bs = C = D = n and deg = n - [n = 3 + 2r mod 6] (r the lone element of R or of its complement), n >= 2 | PROVED |
| 20 | [abs(x) mod 4 in R], n >= 3: deg = n except R in {{2,3},{0,1}} (deg n-1 iff n = 1 mod 4) and R in {{1,2},{0,3}} (deg n-1 iff n = 3 mod 4); exact s, bs, C, D too | PROVED |
| 21 | [abs(x) mod m in R], m even, R with unequal numbers of even and odd residues: deg = n for all n > log((m-2) abs(R)) / log(sec(pi/m)) | PROVED |

---

## Conventions

Inputs are x in {0,1}^n, identified with F_2^n. For a vector y, wt(y) is its Hamming weight, supp(y) its support, Z(y) = [n] minus supp(y) its zero set. 1 is the all-ones vector, e_i the i-th unit vector, 1_B the indicator of a set B. For a graph H: alpha(H) independence number, tau(H) vertex cover number, nu(H) matching number; Gallai: alpha(H) + tau(H) = |V(H)|. Measures as in the standard definitions: s, bs, C (and 0/1 versions), D, deg (real multilinear degree), deg_2, sparsity of F = (-1)^f.

Known facts used: s <= bs <= C <= D, deg <= D, a restriction never increases D, deg(f) = n iff the sum over x of (-1)^{|x|} f(x) is nonzero, the real degree of a non-constant f equals its Fourier degree, Minsky–Papert symmetrisation.

---

## Part A. Graph quadratic forms

**Definitions.** G is a simple graph on [n] with F_2-adjacency matrix A (symmetric, zero diagonal). Q_G(x) = sum over edges {i,j} of x_i x_j (mod 2). For S a subset of [n] with indicator s, L_S(x) = s.x and f = f_{G,S} = Q_G + L_S. Put

- K = K(G,S) = s + col(A), a coset of the code col(A) (over F_2). Since A is symmetric, col(A) = (ker A)^perp.
- An *even-neighbourhood set* is h in ker A: every vertex of G (in h or not) has an even number of neighbours in h.

**Lemma 0.** (a) Q(x+h) = Q(x) + Q(h) + x^T A h. (b) Q restricted to ker A is F_2-linear, so there is a vector c = c_G with c.h = Q(h) = e(G[h]) mod 2 for all h in ker A; c is unique modulo col(A). (c) As x ranges over F_2^n, y = Ax + s ranges over K.

*Proof.* Write Q(x) = x^T U x with U the strictly upper triangular part of A. Then Q(x+h) - Q(x) - Q(h) = x^T U h + h^T U x = x^T (U + U^T) h = x^T A h. For h, h' in ker A the cross term vanishes, giving additivity. Linear functionals on a subspace extend to F_2^n, and two extensions differ by an element of (ker A)^perp = col A. (c) is the definition of K. QED

### Item 1 (PROVED). Sensitivity

f(x + e_i) + f(x) = Q(e_i) + x^T A e_i + s_i = (Ax + s)_i, since Q(e_i) = 0 (no loops). Hence the sensitive set at x is supp(y), y = Ax + s, and

s(f) = max over y in K of wt(y) = n - dist(1 + s, col A).

Graph form: s(f) = max over x of the number of vertices v such that |N(v) cap supp(x)| + [v in S] is odd. In particular s(f) = n iff 1 + s is in col(A) iff |h minus S| is even for every even-neighbourhood set h. For S empty: s(Q_G) = n iff every even-neighbourhood set has even size.

Check K_3, S empty: col A is the even-weight code, s = 2; Q_{K_3} = MAJ_3 has s = 2.

### Item 2 (PROVED). Block sensitivity and certificate complexity

For a block B: f(x + 1_B) + f(x) = Q(1_B) + x^T A 1_B + s.1_B = e(G[B]) + y(B) with y = Ax + s.

**Theorem.** With y = Ax + s, W = supp y, Z = Z(y):
- bs_x(f) = |W| + nu(G[Z]);
- C_x(f) = |W| + tau(G[Z]) = n - alpha(G[Z]).

Hence bs(f) = max over y in K of (wt y + nu(G[Z(y)])) and C(f) = max over y in K of (wt y + tau(G[Z(y)])).

*Proof (bs).* Lower bound: singletons {v}, v in W, are sensitive (e = 0, y(B) = 1). Each edge uv of a maximum matching of G[Z] is a sensitive block (e = 1, y(B) = 0). These are pairwise disjoint. Upper bound: a sensitive block disjoint from W has y(B) = 0, so e(G[B]) is odd and B contains an edge of G[Z]. Disjoint such blocks contain disjoint edges, so there are at most nu(G[Z]) of them, and at most |W| blocks meet W.

*Proof (C).* Fix T and let U = [n] minus T. Substituting x_T leaves the F_2 polynomial Q_{G[U]}(x_U) + sum over u in U of beta_u x_u + const, where beta_u = s_u + |N(u) cap T cap supp x|. By uniqueness of the algebraic normal form it is constant iff G[U] has no edge and every beta_u = 0. When U is independent, N(u) lies inside T, so beta_u = y_u. Hence T is a certificate iff U is an independent set inside Z(y). So C_x = n - alpha(G[Z]) = |W| + |Z| - alpha(G[Z]) = |W| + tau(G[Z]). QED

**Corollary 2.1.** bs_x >= (s_x + C_x)/2 pointwise, because tau <= 2 nu. Hence C(f) <= 2 bs(f) for every quadratic f in this class.

### Item 3 (PROVED; flatness is classical, Dickson-type). Fourier spectrum and real degree

Let F = (-1)^f and r = rank_2(A).

**Theorem.** |F^(alpha)|^2 = 2^{-r} if alpha is in s + c + col(A), and 0 otherwise. Consequently sparsity(F) = 2^r and, for non-constant f,

deg(f) = max over z in s + c + col(A) of wt(z).

*Proof.* F^(alpha)^2 = 2^{-2n} sum over x, z of (-1)^{f(x)+f(z)+alpha.(x+z)}. Put z = x + h and use Lemma 0: f(x) + f(x+h) = Q(h) + x^T A h + s.h. Summing (-1)^{x^T A h} over x gives 2^n [Ah = 0]. So F^(alpha)^2 = 2^{-n} sum over h in ker A of (-1)^{(c+s+alpha).h} = 2^{-n} |ker A| [c+s+alpha in (ker A)^perp]. Since f = (1 - F)/2, the nonzero Fourier coefficients of f at nonempty alpha are those of F, and the real degree of a non-constant function is its Fourier degree. f is constant iff A = 0 and s = 0, and only then is the coset equal to {0}. QED

Check K_3, S empty: ker A = {0, 111} and Q(111) = 1, so c has odd weight and the coset is the odd-weight vectors, giving deg = 3. MAJ_3 has degree 3.

So s and deg are the maximum weights of the two cosets K and K + c of the same code. They coincide whenever c is in col(A).

### Item 4 (PROVED). Rank inequalities

(a) s(f) >= r and deg(f) >= r, that is, s >= log_2 sparsity(F). *Proof.* col(A) is cut out by n - r independent parity checks. A full-rank check matrix has columns spanning F_2^{n-r}, so every syndrome is a sum of at most n - r columns, and every vector lies within distance n - r of every coset of col A. Hence the maximum weight in any coset is at least n - (n - r) = r.

(b) |s(f) - deg(f)| <= gamma(G) := min weight in c + col(A). *Proof.* If y in K has weight s(f), then y + c' (c' of minimum weight in c + col A) lies in K + c and has weight at least s - gamma. The other direction is symmetric.

Equality s = r occurs, for example, for C_6 with S empty (r = 4, s = 4; Item 11) and for K_3 (r = 2, s = 2).

### Item 5 (PROVED). Evasiveness criteria

(a) If 1 + s is in col(A), equivalently |h minus S| is even for every even-neighbourhood set h, then s = bs = C = D = n.
(b) If 1 + s + c is in col(A), equivalently |h minus S| + e(G[h]) is even for every even-neighbourhood set h, then deg = D = n.
(c) If G has an odd number of perfect matchings, then for every S all of s, bs, C, D, deg equal n and F is bent (sparsity 2^n).

*Proof.* (a) follows from Item 1 and s <= bs <= C <= D <= n. (b) follows from Item 3 and deg <= D. For (c): det A = Pf(A)^2 and Pf(A) is congruent mod 2 to the number of perfect matchings (known), so A is invertible, ker A = 0, and both cosets are all of F_2^n. QED

Examples for (c): the matching (inner product IP_m, known), even paths, K_n for even n.

### Item 6 (PROVED). Mod-2 hypomatchable graphs are evasive for every S

**Theorem.** If G - v has an odd number of perfect matchings for every vertex v, then D(Q_G + L_S) = n for every S.

*Proof.* Whatever variable v a tree queries first, either answer b leaves f|_{x_v=b} = Q_{G-v} + L_{S'} with S' = (S minus v) symmetric-difference b N(v). By Item 5(c) this restriction is evasive on n - 1 variables, so the tree has depth n. QED

Examples: odd cycles and K_n for odd n. For K_n with n = 1 mod 4 and S empty this gives s = bs = C = deg = n - 1 < D = n (Item 13). So D is not determined by C and deg even for connected G.

### Item 7 (PROVED). Additivity over disjoint unions

(a) For any f, g on disjoint variable sets, D(f XOR g) = D(f) + D(g). *Proof.* The upper bound is clear. For the lower bound, induct on the total number of variables; if f or g is constant the claim is trivial. Say the optimal tree first queries a variable of f. Then D(f XOR g) = 1 + max over b of D(f_b XOR g) = 1 + max over b of D(f_b) + D(g) by induction, and this is at least D(f) + D(g) because D(f) <= 1 + max over b of D(f_b). (I expect this is folklore.)

(b) For G = G_1 disjoint-union G_2 with S = S_1 union S_2: f = f_1 XOR f_2, K = K_1 x K_2, c = (c_1, c_2), and nu, tau, wt are additive over components. By Items 1–3 and (a), s, bs, C, D, deg are all additive, and sparsity is multiplicative.

Warning example (this kills the naive guess "D = n iff s = n or deg = n"): take G = K_3 disjoint-union K_3 with S = {one vertex of the first triangle}. The first component has s = 3, deg = 2; the second has s = 2, deg = 3 (Item 13). The union has s = deg = 5, C = 3 + 2 = 5, but D = 3 + 3 = 6.

### Item 8 (PROVED). Bipartite graphs: deg = s and bs = C

**Theorem.** (a) deg(f_{G,S}) = s(f_{G,S}) for every S iff c_G is in col(A), that is, iff e(G[h]) is even for every even-neighbourhood set h. (b) If G is bipartite then (a) holds, and also bs(f) = C(f) for every S. So for bipartite G: deg = s <= bs = C <= D.

*Proof.* (a) If c is in col A then K + c = K. Conversely, if c is not in col A, take S = [n]: then 1 + s = 0 is in col A, so s = n, while 1 is not in K + c, so deg < n. (b) Let X, Y be the colour classes and h in ker A. Each edge of G[h] has exactly one end in X, so e(G[h]) = sum over v in h cap X of |N(v) cap h|, a sum of even numbers. Every induced subgraph G[Z] is bipartite, so nu = tau (König), and Item 2 gives bs_x = C_x for every x. QED

Non-bipartite graphs can also satisfy (a): K_n with n = 1 mod 4 (Item 13). Here s = deg is an equality case far from Huang's bound s >= sqrt(deg).

### Item 9 (PROVED). A minimax sandwich for D, and the role of adaptivity

Let IND be the family of independent sets of G. Then

C(f) = n - min over y in K of max over U in IND of |U cap Z(y)|,
D(f) <= D*(f) := n - max over U in IND of min over y in K of |U cap Z(y)|.

The first line is Item 2, since max over U of |U cap Z(y)| = alpha(G[Z(y)]). For the second, fix U in IND and query T = [n] minus U. Because A_{UU} = 0, the residual function is sum over u in U of y_u x_u + const with y_u = (Ax+s)_u determined by x_T, and the vectors y_U obtained this way are exactly the projections of K to U. Querying the u with y_u = 1 costs at most |U| - min over y in K of |U cap Z(y)|. Max-min <= min-max gives C <= D*, consistent.

**D* is not D.** Take G on {v, 0, 1, ..., 5}: the 6-cycle 0-1-2-3-4-5-0 plus v adjacent to 0 and 1, with S = {1}. Write E = {0,2,4} and O = {1,3,5}.
- D <= 6: query v. The restriction is C_6 with S' = {1} (if x_v = 0) or S' = {0} (if x_v = 1). In both cases exactly one parity defect is present, so D = 5 by Item 11.
- D >= s = 6: taking x_v = 0, y on the cycle ranges over {y(E) even, y(O) odd}, which contains a vector of weight 5. Adding 1_E to x leaves y on the cycle unchanged (every cycle vertex has 0 or 2 neighbours in E) and flips y_v, because v has exactly one neighbour in E. So some y in K has weight 6. Also 1 is not in K, so s = 6.
- D* = 7: for every independent U some y in K is 1 on all of U. Since y_v can be toggled freely as above, it suffices to treat U inside the cycle. For U inside E use x_v = 1 (y(E) odd, so y_E = 111 is allowed). For U inside O use x_v = 0. For U one of {0,3}, {1,4}, {2,5}, a suitable y exists in either coset.

So adaptive choice of the final independent set can beat every query-a-cover-first strategy. D = s = 6 here.

### Item 10 (PROVED). Paths

P_n has vertices 1, ..., n and edges {i, i+1}; Odd = {1, 3, ..., n}. Let S be any set.
- n even: all of s, bs, C, D, deg equal n (unique perfect matching, Item 5(c)).
- n odd: let eps = 1 if (n+1)/2 + |S cap Odd| is odd, else 0. Then s = bs = C = D = deg = n - eps.

*Proof (n odd).* Ax = 0 forces x_2 = 0, x_{i-1} = x_{i+1} and x_{n-1} = 0, so ker A = {0, 1_Odd}. Hence col A = {y : y(Odd) = 0}, and Q(1_Odd) = 0, so c is in col A and deg = s (also Item 8). 1 is in K iff (n+1)/2 + |S cap Odd| is even. Otherwise the distance from 1 to K is 1 (one parity check), so s = n - 1. Upper bound on D: query all even positions. The residual parity on Odd has coefficient vector y_Odd with y(Odd) = |S cap Odd| mod 2, because each even position has exactly two odd neighbours. When eps = 1, y_Odd is not 1_Odd, so at least one odd variable is saved and D <= n - 1. Finally s <= bs <= C <= D. QED
Checks: P_1 (constant 0): eps = 1, value 0. P_3 = x_2(x_1 + x_3): value 3, evasive. P_5: value 4, and the tree queries x_2, x_4 and then at most two more variables.

For S empty: all measures equal n - [n = 1 mod 4].

### Item 11 (PROVED). Cycles

C_n (n >= 3) has vertices Z_n and edges {i, i+1}.

**Odd n.** ker A = {0, 1}, col A is the even-weight code, and Q(1) = n = 1 mod 2, so c has odd weight.
- |S| odd: s = bs = C = D = n and deg = n - 1.
- |S| even: s = bs = C = n - 1 and deg = D = n.

*Proof.* K is the set of vectors of parity |S|, and K + c the set of vectors of parity |S| + 1; 1 has odd weight. For |S| even, every y in K has a zero, so alpha(G[Z(y)]) >= 1 and C <= n - 1 <= s. D = n always, by Item 6 (C_n - v = P_{n-1} has exactly one perfect matching). QED
Check C_3 = MAJ_3: s = bs = C = 2, deg = D = 3. With S = {1}, f = MAJ_3 + x_1 has s = 3 and deg = 2; direct count: 1-inputs 100 and 011, one of each parity.

**Even n = 2k.** E and O are the even and odd vertices; ker A = span{1_E, 1_O}, Q vanishes on it, and col A = {y : y(E) = y(O) = 0}. Define the defects phi_X = [k + |S cap X| odd] for X in {E, O}. Then
- s = deg = n - phi_E - phi_O;
- bs = C = D = n - [phi_E + phi_O >= 1].

*Proof.* K = {y(E) = |S cap E|, y(O) = |S cap O|}. The distance from 1 to K is phi_E + phi_O, which gives s; deg = s and bs = C by Item 8. If some phi_X = 1, query the other class first. The residual parity on X has coefficient sum |S cap X| (each vertex of the other class has two neighbours in X), so it is not 1_X and one variable is saved: D <= n - 1. If no defect, s = n. If both defects are present, y = 1 + e_i + e_{i+1} lies in K and Z(y) is one edge, so C >= n - 2 + 1 = n - 1. QED
Check: C_4 = K_{2,2} with S empty has no defect, value 4 (Item 12). C_6 with S empty has two defects: s = deg = 4, bs = C = D = 5.

### Item 12 (PROVED). Complete bipartite graphs, arbitrary S (stars included)

G = K_{a,b} with sides A_0, B_0 (a, b >= 1). For X in {A_0, B_0}, d_X = min(|S cap X|, |X minus S|). Then

s = deg = n - d_{A_0} - d_{B_0},   bs = C = D = n - max(d_{A_0}, d_{B_0}).

*Proof.* Columns of vertices in A_0 equal 1_{B_0} and vice versa, so col A = span{1_{A_0}, 1_{B_0}}. Thus y = Ax + s has y_{A_0} in {s_{A_0}, s_{A_0} + 1_{A_0}}, chosen by the parity of x_{B_0}, and independently for B_0. The maximum weight on A_0 is a - d_{A_0}, which gives s, and deg = s by Item 8. Let z_X be the number of zeros on side X. Since G[Z] = K_{z_A, z_B}, Item 2 gives C_y = n - z_A - z_B + min(z_A, z_B) = n - max(z_A, z_B), maximised at z_X = d_X. Upper bound: query B_0 entirely; the residual is a parity of either S cap A_0 or A_0 minus S, costing at most a - d_{A_0}. So D <= n - d_{A_0}, and symmetrically D <= n - d_{B_0}. bs = C by Item 8. QED

Star K_{1,k} (centre side d = 0): every measure equals 1 + max(|S cap L|, |L minus S|), L the leaves. Whenever each side is either contained in S or disjoint from S (in particular for S empty), d_{A_0} = d_{B_0} = 0 and K_{a,b} has every measure equal to n; for S empty this says AND(XOR_a, XOR_b) is evasive with s = deg = n.

### Item 13 (PROVED). Complete graphs, arbitrary S

Q_{K_n}(x) = binom(|x|, 2) mod 2 = [|x| mod 4 in {2,3}]. Over F_2, A = J + I.
- n even: (J + I)^2 = nJ + I = I, so A is invertible and all measures equal n for every S.
- n odd: (J + I)x = |x|1 + x, so ker A = {0, 1} and col A is the even-weight code. Q(1) = binom(n,2) = q := [n = 3 mod 4] (mod 2). Put sigma = |S| mod 2. Then
  - s = bs = C = n - [sigma = 0];
  - deg = n - [sigma + q even];
  - D = n.

*Proof.* K is the set of vectors of parity sigma, and K + c the set of vectors of parity sigma + q, with n odd. When sigma = 0, take y of even weight w; G[Z] = K_{n-w}, so nu = (n-w-1)/2 and tau = n - w - 1 (n - w >= 1 is odd). Then bs_y = w + (n-w-1)/2 and C_y = n - 1, both at most n - 1 and equal to n - 1 at w = n - 1. D = n by Item 6, since K_{n-1} has (n-2)!! perfect matchings, an odd number. QED
Checks: n = 3 is MAJ_3 (s = 2, deg = 3). n = 5, S empty: v = (0,0,1,1,0,0) on weights 0..5, so s = 4 directly, and the alternating sum is -10 + 10 = 0, so deg = 4.

---

## Part B. Indicators of linear codes and affine subspaces

V is a linear subspace of F_2^n of dimension k < n (so f = 1_V is non-constant), V^perp is its dual, and H is an (n-k) x n check matrix with columns h_i. Translates x_0 + V have the same measures, because translation is an automorphism of the cube preserving all measures listed.

### Item 14 (PROVED). General theorem for 1_V

Let n' = |supp(V^perp)| = #{i : e_i not in V}, the number of relevant variables. Then:

1. s_1 = bs_1 = C_1 = D = s = bs = C = n'. In particular 1_V is evasive on its relevant variables.
2. s_0 = max over nonzero sigma of #{i : h_i = sigma}, the largest multiplicity of a nonzero column of H. It equals 1 when d(V) >= 3.
3. C_0 = w_span(V^perp) := min{w : codewords of V^perp of weight <= w span V^perp}. In particular C_0 >= d(V^perp), with equality iff minimum-weight dual words span V^perp.
4. bs_0 = max over nonzero sigma of the maximum number of pairwise disjoint sets B with sum over i in B of h_i = sigma.
5. deg = max weight of a word of V^perp; sparsity = 2^{n-k}; deg_2 = n - k.

*Proof.* 1. At x in V, x + e_i is in V iff e_i is in V, so s_1 = n'. Every block that is sensitive at x in V must contain a relevant coordinate, since a block of irrelevant coordinates has 1_B in V. So bs_1 <= n'. The syndrome Hx depends only on the n' relevant coordinates, so D <= n', and s_1 <= ... <= D sandwiches everything.
2. For x not in V with syndrome sigma = Hx (nonzero), x + e_i is in V iff h_i = sigma.
3. T certifies x not in V iff x_T is not in proj_T(V). The dual of proj_T(V) inside F_2^T is the set of words of V^perp supported inside T, so C_0(x) = min{wt u : u in V^perp, u.x = 1}. As x ranges over the complement of V, u -> u.x ranges over all nonzero functionals on V^perp. The maximum over nonzero functionals phi of min{wt u : phi(u) = 1} is w_span: if the words of weight <= w span, no nonzero phi vanishes on all of them; if they do not span, they lie in ker phi for some nonzero phi.
4. Flipping B from x leads into V iff 1_B is in x + V iff the column sum over B equals Hx.
5. 1_V = 2^{-(n-k)} sum over u in V^perp of chi_u. For deg_2, an invertible linear change of coordinates preserves deg_2 and maps 1_V to the product of (1 + y_j) over j = 1..n-k. QED

### Item 15 (PROVED). Families of codes

| code | n | n' | s_0 | bs_0 | C_0 | deg | deg_2 | s = bs = C = D |
|---|---|---|---|---|---|---|---|---|
| repetition {0,1}, n >= 3 | n | n | 1 | 2 | 2 | n if n even, n-1 if n odd | n-1 | n |
| even-weight (parity) code | n | n | n | n | n | n | 1 | n |
| Hamming, m >= 2 | 2^m - 1 | n | 1 | 2^(m-1) | 2^(m-1) | 2^(m-1) | m | n |
| RM(1,m), m >= 3 | 2^m | n | 1 | 4 | 4 | n | n - m - 1 | n |

*Proofs.*

**Repetition code.** The dual is the even-weight code, spanned by weight-2 words, so C_0 = 2. Its maximum weight is n or n - 1 by parity. Since d(V) = n >= 3, s_0 = 1. For bs_0, at x not in V the only blocks leading into V are supp(x) and its complement, so bs_0 = 2.

**Even-weight code.** The dual is {0, 1}, and H = (1 ... 1).

**Hamming code.** The dual is the simplex code, whose nonzero words all have weight 2^(m-1); so C_0 = deg = 2^(m-1). The columns of H are distinct, so s_0 = 1. For bs_0, the syndrome of x is some column h_i. The blocks are {i} together with the 2^(m-1) - 1 pairs {j, l} satisfying h_j + h_l = h_i, which pair up the remaining nonzero columns. These are pairwise disjoint, so bs_0 >= 2^(m-1) = C_0 >= bs_0.

**RM(1,m), m >= 3.** The dual is RM(m-2, m), the extended Hamming code, which contains 1, so deg = n. Its minimum distance is 4, and it is spanned by its weight-4 words (incidence vectors of 2-flats; classical: RM(r,m) is spanned by the incidence vectors of its (m-r)-flats). Hence C_0 = 4. Since d(V) = 2^(m-1) >= 3, s_0 = 1. For bs_0 >= 4, let W be a linear subspace of codimension 2 and x = 1_W. Then x is not in V, because its weight 2^(m-2) is not a weight of RM(1,m). The four cosets of W are disjoint blocks B, and x + 1_B is the indicator of W union (W + a) (an affine hyperplane, so in V) or 0 (for B = W). Hence bs_0 = 4.

(The Hamming code with m = 2 is the repetition code of length 3; the two rows agree.)

Unions of two affine subspaces are left open (Q3 below).

---

## Part C. Block-parity compositions

### Item 16 (PROVED)

Let B_1, ..., B_k be disjoint nonempty blocks of sizes m_i >= 1, z_i(x) = XOR of x over B_i, and f(x) = g(z_1(x), ..., z_k(x)). Define weighted measures of g:
- s_m(g) = max over z of the sum of m_i over the i sensitive for g at z;
- C_m(g) = max over z of min over certificates I of g at z of the sum of m_i over i in I;
- bs_m(g) = max over z of the largest t such that there are sets J_1, ..., J_t, each sensitive for g at z (g(z + 1_J) != g(z)), with every i in at most m_i of them;
- D_m(g): decision-tree cost when querying z_i costs m_i;
- deg_m(g) = max over J with g^(J) != 0 of the sum of m_i over i in J.

Then s = s_m(g), bs = bs_m(g), C = C_m(g), D = D_m(g), deg = deg_m(g), deg_2(f) = deg_2(g) and sparsity(f) = sparsity(g).

*Proof.* (s) Flipping any bit of B_i flips z_i and nothing else.
(C) After fixing a set T of variables, z_i is determined iff B_i is inside T, and otherwise takes both values. So f|_T is constant iff the set of fully fixed blocks is a certificate for g at z.
(bs) A block B' of variables flips z on J(B') = {i : |B' cap B_i| odd}. Disjoint B' use at most m_i variables of B_i, so the J's satisfy the capacity constraint. Conversely, a family of J's within capacity is realised by giving each J_l one fresh variable from each block i in J_l.
(D) Upper bound: query whole blocks. Lower bound, by induction on the sum of m_i, with D_m defined recursively (D_m(g) = 0 if g is constant, else min over i of m_i + max over b of D_m(g|_{z_i=b})). Let a tree query a variable of B_i. If m_i >= 2, the adversary answers 0, leaving the same composition with m - e_i. By induction the remaining depth is D_{m-e_i}(g) >= D_m(g) - 1, since lowering one weight by 1 lowers every path cost by at most 1. If m_i = 1, the query reveals z_i, and the adversary takes the b maximising D_m(g|_{z_i=b}); then 1 + that maximum is at least D_m(g) by the recursion.
(deg, sparsity) chi_J(z) = chi over the union of B_i (i in J) of x, and distinct J give distinct characters.
(deg_2) The monomial z_J expands into products choosing one variable per block in J; distinct J give disjoint monomial sets, so nothing cancels. QED

The parity parts are folklore; the bs packing form and the D induction are written out for completeness. Item 12 is the special case g(u, v, w, t) = (u + v)(w + t) + u + w.

---

## Part D. Symmetric functions

f(x) = v(|x|) for v : {0, ..., n} -> {0,1}, non-constant. A *run* is a maximal interval [l, r] on which v is constant.

### Item 17 (PROVED; the s and C formulas are known)

For |x| = w in the run [l, r]:
- s_x = [w = l >= 1] w + [w = r <= n - 1] (n - w);
- C_x = l + (n - r), so C = n - min over runs of (r - l);
- bs_x = [l >= 1] floor(w / (w - l + 1)) + [r <= n - 1] floor((n - w) / (r - w + 1)).

*Proof (C).* Fixing a ones and b zeros leaves exactly the completion weights [a, n - b]. These must lie inside the run, so a >= l and b >= n - r, and a = l, b = n - r works.
*Proof (bs).* A block with a ones and b' zeros moves the weight to w - a + b'. Leaving the run downward needs a - b' >= w - l + 1, so it uses at least w - l + 1 ones; leaving upward uses at least r - w + 1 zeros. Pure blocks of exactly these sizes are sensitive (v(l-1) != v(w) and v(r+1) != v(w) by maximality), and disjoint blocks share the w ones and the n - w zeros.
Check: MAJ_3 gives bs = 2.

### Item 18 (PROVED). Weight intervals

f = [a <= |x| <= b], non-constant. Then deg(f) = n - 1 if 1 <= a, a + b = n and n is odd; otherwise deg(f) = n.

*Proof.* With P_N(t) = sum over w <= t of (-1)^w binom(N, w) = (-1)^t binom(N-1, t), the full-degree sum is the sum over w in [a, b] of (-1)^w binom(n, w) = (-1)^b binom(n-1, b) + (-1)^a binom(n-1, a-1). It vanishes iff binom(n-1, b) = binom(n-1, a-1) (forcing a - 1 + b = n - 1) and a + b is odd; the cases a = 0 and b = n give nonzero sums. In the exceptional case, the coefficient of chi_[n-1] is proportional to the sum over w' of (-1)^{w'} binom(n-1, w') (v(w') + v(w'+1)). Using P_{n-1} twice, this equals 2(-1)^a (binom(n-2, a-1) - binom(n-2, a-2)), which is nonzero because 2a != n + 1 (a <= b = n - a). QED
Corollary: every non-constant threshold function has full degree.

### Item 19 (PROVED). Residues mod 3

f = [|x| mod 3 in R], with R neither empty nor Z_3, and n >= 2. Let r be the unique element of R if |R| = 1, or of Z_3 minus R if |R| = 2. Then s = bs = C = D = n, and deg = n - [n = 3 + 2r mod 6].

*Proof.* Some singleton run {r} with r <= n exists (r <= 2 <= n), so s = n by Item 17. Let T_r(N) = sum over w = r mod 3 of (-1)^w binom(N, w) = (1/3) sum over j of omega^{-jr} (1 - omega^j)^N = (2/3) 3^{N/2} cos(2 pi r/3 + N pi/6), using 1 - omega = sqrt(3) e^{-i pi/6}. Complementing does not change the degree. T_r(n) = 0 iff 4r + n = 3 mod 6. In that case the coefficient of chi_[n-1] is proportional to T_r(N) + T_{r-1}(N) with N = n - 1, which equals (2/3) 3^{N/2} cos(2 pi r/3 + N pi/6 - pi/3) = ±(2/3) 3^{N/2}, nonzero. QED
Checks: n = 3, R = {0} gives v = (1,0,0,1), the length-3 repetition code, with deg 2 (Item 15). n = 5, R = {1}: the alternating sum is -5 + 5 = 0.

### Item 20 (PROVED). Residues mod 4, n >= 3

- If |R| = 1 or 3, deg = n. Here 4 T_r(n) = (-1)^r 2^n + 2^{n/2+1} cos(r pi/2 + n pi/4), and this is nonzero because 2^n > 2^{n/2+1} for n >= 3.
- If R is {0,2} or {1,3}, the function is a parity: everything equals n.
- If R is {2,3} or {0,1}, the function is Q_{K_n} or its complement (Item 13 with S empty). For n even everything equals n. For n odd: s = bs = C = n - 1, D = n, deg = n - [n = 1 mod 4].
- If R is {1,2} or {0,3}, the function is Q_{K_n} + L_[n] or its complement, since binom(w,2) + w is odd iff w mod 4 is 1 or 2. Item 13 with |S| = n gives s = bs = C = D = n and deg = n - [n = 3 mod 4].

Cross-check with Item 18: n = 3, R = {1,2} is the interval [1,2] with a + b = 3, so deg = 2.

### Item 21 (PROVED). Full degree for even moduli

Let m be even and R a subset of Z_m with e(R) != o(R) (the numbers of even and odd residues in R). Then deg [|x| mod m in R] = n for every n > log((m - 2)|R|) / log(sec(pi/m)).

*Proof.* m times the full-degree sum equals sum over j of (sum over r in R of omega^{-jr}) (1 - omega^j)^n. The j = m/2 term is (e - o) 2^n. Every other term with j != 0 has absolute value at most |R| (2 cos(pi/m))^n, and the j = 0 term vanishes for n >= 1. QED

---

## Open questions

Q1. Is there a closed formula for D(Q_G + L_S) in terms of G and K? By Item 9 it lies between the min-max C and the max-min D*, and adaptive strategies can beat D*. Is D = D* for all bipartite G, or for all forests?

Q2. Characterise the graphs G with s(Q_G) = bs(Q_G) = C(Q_G) in purely graph-theoretic terms. Item 2 reduces this to: for all y in K, wt(y) + tau(G[Z(y)]) <= max wt(K).

Q3. Unions of two affine subspaces U_1 union U_2: find exact s, C_0, C_1, D and deg in terms of dim(U_1 cap U_2), the dual supports and the dual weights.

Q4. Find a closed form of bs_0(1_V) (Item 14.4) for general linear codes, for example for RM(r, m) with r >= 2.

Q5. For odd m >= 5 and |R| = 1, find the exact set of n with deg [|x| mod m in R] < n, and the exact degree on that set (for m = 3 it is n = 3 + 2r mod 6 with degree n - 1).
