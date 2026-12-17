# Quadratic Boolean functions over F_2: computational complexity of the query measures, decision-tree depth, and inequalities under bounded F_2-degree

## Results table

| # | Statement (one line) | Status |
|---|---|---|
| 1 | The column spaces of alternating (symmetric, zero-diagonal) F_2 matrices are exactly the even-dimensional subspaces | PROVED |
| 2 | n - s(Q_G + L_S) is exactly the nearest-codeword distance dist(1+s, col A); every instance of the nearest-codeword problem arises, so n - s is NP-hard to approximate within any constant factor | PROVED (uses known NCP hardness) |
| 3 | MAX-LIN sandwich: from a system of m' linear equations in N variables one builds, in polynomial time, a bipartite G and S with all of s, deg, bs, C, D in [t·OPT, t·OPT + 2N] | PROVED |
| 4 | Deciding s >= k, deg >= k, bs >= k is NP-complete; deciding C >= k and D >= k is NP-hard; all already for bipartite G | PROVED |
| 5 | Each of s, deg, bs, C, D is approximable within factor 2 in polynomial time (by the number of relevant variables), and NP-hard to approximate within 2 - eps for every eps > 0, already for bipartite G | PROVED |
| 6 | Twin gadget H[2]: s = deg = m, bs = m + nu(H), C = D = 2m - alpha(H); hence C >= k and D >= k are coNP-hard as well as NP-hard; C >= k is in Sigma_2^p and D >= k is in PSPACE | PROVED |
| 7 | s = n, deg = n and C = n are decidable in polynomial time, and C = n iff s = n | PROVED |
| 8 | Pivot lemma: if e_p is in col(A), querying x_p first lowers both bs and C by at least one on each branch (any graph) | PROVED |
| 9 | Class R (edgeless, or some p with e_p in col A and G - p in R): D = C = bs for every S; evasive iff s = n iff 1 + s in col(A). R contains all forests | PROVED |
| 10 | Forests: D(Q_F + L_S) = C = bs = max over x of wt(y) + nu(F[Z(y)]), computable in linear time | PROVED |
| 11 | General graphs: C <= D <= min(bs + phi(G), D*, R, 2s, 2deg), where phi(G) <= fvs(G) is the deletion distance to R | PROVED |
| 12 | Within the quadratic class D <= 2s and D <= 2deg, and K_m[2] has D = 2s - 1 = 2deg - 1, so the constant 2 is optimal; sup D/C lies in [3/2, 2] and D - C is unbounded | PROVED |
| 13 | Bipartite G: D = C = bs (= D*) for every S | OPEN (conjecture; no exception in about 1.9 million enumerated instances) |
| 14 | If deg_2(f) <= d, every minimal sensitive block at every input has at most d elements | PROVED |
| 15 | C_x(f) <= d·bs_x(f) - (d-1)·s_x(f) pointwise; hence C(f) <= deg_2(f)·bs(f); this is the strongest pointwise linear inequality, with equality C_x = d·bs_x attained for every d | PROVED |
| 16 | Quadratic f, globally: C(f) <= 2bs(f) - 1 (so C = 2bs never occurs), sup C/bs >= 4/3; the global form C <= 2bs - s is false | PROVED (bounds); the counterexample is enumeration-only |
| 17 | Degree 3: best pointwise inequality C_x <= 3bs_x - 2s_x; globally C <= 3bs, sup C/bs >= 4/3, and C <= 3bs - 2s fails; whether C = 3bs is ever attained is open | PROVED except the last clause (OPEN) |
| 18 | Low degree collapses the measures: R(f) <= 2^(d-1)·as(f), hence s <= bs <= C <= D <= 2^(d-1)·s for deg_2(f) = d; the constant 2^(d-1) is asymptotically optimal for R/s, and sup D/s >= d over functions of F_2-degree at most d when d is a power of 2 | PROVED |

---

## Conventions

Inputs are x in F_2^n = {0,1}^n. wt(y), supp(y), Z(y) = [n] minus supp(y), 1 the all-ones vector, e_i the unit vectors, 1_B the indicator of B. For a graph H: alpha(H) independence number, tau(H) vertex cover number, nu(H) matching number, alpha + tau = |V(H)|.

**The class.** G is a simple graph on [n] with F_2 adjacency matrix A (symmetric, zero diagonal); S is a subset of [n] with indicator s; Q_G(x) = sum over edges ij of x_i x_j and f = f_{G,S} = Q_G + L_S with L_S(x) = s.x. Since x_i^2 = x_i, every f : F_2^n -> F_2 of F_2-degree at most 2 equals f_{G,S} + constant for a unique pair (G, S), and the constant changes no measure. So everything in Parts I and II is about all functions of F_2-degree at most 2.

From the companion package ExactQueryComplexity (file on graph forms, Part A) we use, writing K = s + col(A) and y = Ax + s:
- (A1) the sensitive set at x is supp(y), so s(f) = max over y in K of wt(y) (item 1);
- (A2) bs_x = wt(y) + nu(G[Z(y)]), C_x = wt(y) + tau(G[Z(y)]) = n - alpha(G[Z(y)]) (item 2);
- (A3) for non-constant f, deg(f) = max weight in K + c, where c is any vector with c.h = Q_G(h) for all h in ker A (item 3);
- (A4) s(f) >= rank_2(A) (item 4); bipartite G gives deg = s and bs = C (item 8);
- (A5) D(f) <= D*(f) = n - max over independent U of min over y in K of |U cap Z(y)|; the strategy queries the complement of U and then the residual parity sum over u in U of y_u x_u (item 9);
- (A6) restriction: fixing x_p = b turns f_{G,S} into f_{G-p, S_b} with s_b = s restricted to V - p plus b·(column p of A) restricted to V - p; for x = (x', b) the new y' is y restricted to V - p (immediate from y = Ax + s).

R(f) denotes the number of relevant variables. For f_{G,S}: R = (number of non-isolated vertices) + |S cap isolated vertices|.

---

## Part I. Computational complexity

The input is (G, S) and an integer k.

### Item 1 (PROVED). Column spaces of alternating matrices

**Lemma 1.** A subspace W of F_2^n is col(A) for some symmetric zero-diagonal A iff dim W is even. Given a basis, A is computable in polynomial time.

*Proof.* Necessity: an alternating form over any field has even rank (standard). Sufficiency: let w_1, ..., w_{2r} be a basis of W and A = sum over i <= r of (w_{2i-1} w_{2i}^T + w_{2i} w_{2i-1}^T). A is symmetric, and its diagonal entry j is 2 (w_{2i-1})_j (w_{2i})_j = 0. Writing P for the n x 2r matrix with columns w_1, ..., w_{2r} and J for the block-diagonal matrix with r blocks [[0,1],[1,0]], A = P J P^T. P^T is onto F_2^{2r} (P has full column rank) and J is invertible, so col(A) = col(P) = W. QED

### Item 2 (PROVED, uses a known hardness result). Sensitivity is nearest-codeword

By (A1), n - s(f) = n - max over z in col A of wt(z + s) = dist(1 + s, col A).

**Theorem 2.** For every binary linear code C of length n (given by a generator matrix) and target t there are, in polynomial time, G on n' in {n, n+1} vertices and S with n' - s(f_{G,S}) = dist(t, C).

*Proof.* If dim C is odd, replace C by C' = C x F_2 on n + 1 coordinates and t by t' = (t, 0); then dim C' is even and dist(t', C') = dist(t, C), because the new coordinate is free. Take A from Lemma 1 with col(A) = C' and s = 1 + t'. Then n' - s(f) = dist(1 + s, col A) = dist(t', C'). QED

Consequences (known for the nearest-codeword problem: NP-hard exactly, Berlekamp–McEliece–van Tilborg; NP-hard to approximate within any constant factor, Arora–Babai–Stern–Sweedyk): deciding s(f) >= k is NP-hard, and the co-sensitivity n - s(f) is NP-hard to approximate within any constant factor.

### Item 3 (PROVED). The MAX-LIN sandwich

Let a system of m' equations over F_2 be given, equation i being sum over j in E_i of v_j = b_i, with N variables, and let OPT be the maximum number of simultaneously satisfiable equations. Fix t >= 1. Build the bipartite graph G with
- row vertices (i, k), 1 <= i <= m', 1 <= k <= t (equation i repeated t times), forming the set Rw;
- variable vertices 1, ..., N, forming the set Vr;
- (i, k) adjacent to j iff j is in E_i;

and S = {(i, k) : b_i = 0} (so s_{(i,k)} = 1 + b_i), with no variable vertex in S. Let n = m't + N.

**Theorem 3.** Each of s, deg, bs, C, D of f = f_{G,S} lies in [t·OPT, t·OPT + 2N].

*Proof.* Write x = (x_Rw, x_Vr). For a row vertex, y_{(i,k)} = sum over j in E_i of x_j + 1 + b_i, which is 1 iff x_Vr satisfies equation i. Hence wt(y restricted to Rw) = t·sat(x_Vr), and wt(y restricted to Vr) <= N.

Lower bound: s >= max over x of wt(y restricted to Rw) = t·OPT; deg = s by (A4) since G is bipartite; and s <= bs <= C <= D.

Upper bound for C (hence for s, bs): by (A2), C = max over y of wt(y) + tau(G[Z(y)]). Vr cap Z(y) is a vertex cover of G[Z(y)] (G is bipartite with Vr a colour class), so tau <= N, and wt(y) <= t·OPT + N. So C <= t·OPT + 2N.

Upper bound for D: Rw is independent. By (A5) with U = Rw, query all N variable vertices; the residual is sum over r in Rw of y_r x_r + const, which costs wt(y restricted to Rw) <= t·OPT further queries. So D <= N + t·OPT. QED

### Item 4 (PROVED). NP-hardness and membership

**Theorem 4.** (a) Deciding s(f) >= k, deg(f) >= k, bs(f) >= k is NP-complete. (b) Deciding C(f) >= k and D(f) >= k is NP-hard. All hardness holds for bipartite G (with row vertices of degree 3).

*Proof.* Hardness: deciding OPT >= k for systems with three variables per equation (MAX-E3-LIN-2) is NP-hard (known). Use Item 3 with t = 2N + 1: for each measure M, t·OPT <= M <= t·OPT + 2N < t(OPT + 1), so OPT = floor(M/t) and OPT >= k iff M >= tk. The instance has m't + N = O(m'N) vertices.

Membership: s >= k: the witness is x, then compute wt(Ax + s). deg >= k: compute a basis h_1, ..., h_r of ker A and the values Q_G(h_j); since Q_G is linear on ker A (companion package, Lemma 0), the system c.h_j = Q_G(h_j) is consistent and gives c in polynomial time; the witness is x with wt(Ax + s + c) >= k, by (A3). bs >= k: the witness is x together with a matching of G[Z(y)] of size k - wt(y), by (A2). QED

### Item 5 (PROVED). The approximation threshold is exactly 2

**Theorem 5.** (a) For non-constant f = f_{G,S} and every M in {s, deg, bs, C, D}: R/2 <= M <= R. So R, computable in linear time, approximates every one of these measures within factor 2. (b) For every eps > 0 it is NP-hard to approximate any of them within factor 2 - eps, already for bipartite G.

*Proof.* (a) M <= D <= R since f depends only on its relevant variables. For a non-isolated vertex v, y_v = (Ax)_v + s_v is a non-constant affine function of x, so it is 1 for exactly half of all x. For isolated v, y_v = s_v. Averaging over x gives s >= E wt(y) = (number of non-isolated)/2 + |S cap isolated| >= R/2. The same argument applied to z = Ax + s + c gives deg >= R/2, since c_v = 0 may be taken for isolated v (e_v is in ker A and Q_G(e_v) = 0). bs, C, D are at least s.

(b) Håstad's theorem (known): for every eps > 0 it is NP-hard, given an E3-LIN-2 system with m' equations, to distinguish OPT >= (1 - eps) m' from OPT <= (1/2 + eps) m'. We may assume N <= 3m'. Take t = ceil(2N / (eps m')) in Item 3, which is polynomial. In the first case M >= t(1 - eps) m'; in the second M <= t(1/2 + eps) m' + 2N <= t(1/2 + 2 eps) m'. The ratio (1 - eps)/(1/2 + 2 eps) tends to 2. QED

### Item 6 (PROVED). The twin gadget: coNP-hardness of C and D

For a graph H on [m] let H[2] have vertices (v, i), v in [m], i in {0, 1}, with (v, i) adjacent to (w, j) iff vw is an edge of H. Let S = {(v, 1)} and f = f_{H[2], S}, on n = 2m variables.

**Theorem 6.** s(f) = deg(f) = m, bs(f) = m + nu(H), C(f) = D(f) = 2m - alpha(H). In fact s_x = m, bs_x = m + nu(H) and C_x = 2m - alpha(H) at every x.

*Proof.* Put z_v = x_{(v,0)} + x_{(v,1)} and a = A_H z. Both (v, 0) and (v, 1) have neighbourhood N_H(v) x {0, 1}, so y_{(v,i)} = a_v + i. Hence exactly one vertex of each pair lies in Z(y), namely (v, a_v), and G[Z(y)] is isomorphic to H. Then wt(y) = m, and (A2) gives bs_x = m + nu(H) and C_x = 2m - alpha(H).

D: let I be a maximum independent set of H and U = I x {0, 1}; U is independent in H[2] (H has no loops). For every y in K, |U cap Z(y)| = |I| = alpha(H). By (A5), D <= 2m - alpha(H) = C <= D.

deg: the adjacency matrix is A_H tensor J_2, so (Ax)_{(v,0)} = (Ax)_{(v,1)} for every x. ker A = {h : (h_{(v,0)} + h_{(v,1)})_v in ker A_H}, and Q_{H[2]}(h) = Q_H(z(h)). Choose c_H with c_H.g = Q_H(g) on ker A_H and put c_{(v,0)} = c_{(v,1)} = (c_H)_v; then c.h = c_H.z(h) = Q(h), so c is valid. Every vector of K + c = s + c + col(A) takes complementary values on each pair (s does, while c and col(A) are constant on pairs), so it has weight exactly m, and (A3) gives deg = m. QED

**Corollary 6.1.** Deciding C(f) >= k and D(f) >= k is coNP-hard: alpha(H) <= a is coNP-complete, and it holds iff C(f) >= 2m - a iff D(f) >= 2m - a. With Item 4 both problems are NP-hard and coNP-hard, so neither lies in NP or in coNP unless NP = coNP.

**Upper bounds on the complexity.** C(f) >= k iff there is x such that every independent set inside Z(Ax + s) has at most n - k vertices (A2): this is a Sigma_2^p predicate. D(f) <= k is decided by depth-first evaluation of the query game to depth k with polynomial space (f is evaluable in polynomial time), so D is in PSPACE.

### Item 7 (PROVED). Full-value questions in polynomial time

(a) s = n iff 1 + s is in col(A) (A1). (b) deg = n iff 1 + s + c is in col(A) (A3; c computed as in Item 4). (c) C = n iff s = n. *Proof of (c).* By (A2), C_x = n iff alpha(G[Z(y)]) = 0 iff Z(y) is empty iff y = 1, and 1 is in K iff s = n. All three are linear algebra over F_2. QED

bs = n holds iff some matching M of G has 1_{V(M)} in 1 + K: an exact-parity matching problem. Its complexity is left open (Open question 2).

---

## Part II. Decision-tree depth

### Item 8 (PROVED). The pivot lemma

**Lemma 8.** Let G be any graph and p a vertex with e_p in col(A), equivalently p lies in no even-neighbourhood set (no h in ker A has h_p = 1). Then for both b in {0, 1}: bs(f_b) <= bs(f) - 1 and C(f_b) <= C(f) - 1, where f_b = f restricted to x_p = b.

*Proof.* Fix x = (x', b), y = Ax + s, Z = Z(y), H = G[Z]. By (A6) and (A2), bs_{x'}(f_b) = wt(y restricted to V - p) + nu(G[Z - p]).
- If p is in supp(y): bs_{x'}(f_b) = bs_x(f) - 1.
- If p is in Z and nu(H - p) = nu(H) - 1: again bs_{x'}(f_b) = bs_x(f) - 1.
- If p is in Z and nu(H - p) = nu(H): y + e_p lies in K (since e_p is in col A) and has zero set Z - p, so bs at y + e_p equals wt(y) + 1 + nu(H - p) = bs_x(f) + 1 <= bs(f). Hence bs_{x'}(f_b) = wt(y) + nu(H - p) = bs_x(f) <= bs(f) - 1.

The same three cases with C_x = n - alpha(G[Z(y)]): C_{x'}(f_b) = (n - 1) - alpha(H - p) when p is in Z. If alpha(H - p) = alpha(H) this is C_x - 1. Otherwise alpha(H - p) = alpha(H) - 1, and then y + e_p in K has C = n - alpha(H - p) = C_x + 1 <= C(f), so C_{x'}(f_b) = C_x <= C(f) - 1. If p is in supp(y), C_{x'}(f_b) = C_x - 1. QED

### Item 9 (PROVED). The class R: D = C = bs

Define the class R recursively: G is in R if G is edgeless, or if some vertex p has e_p in col(A_G) and G - p is in R.

**Theorem 9.** If G is in R then D(f_{G,S}) = C(f_{G,S}) = bs(f_{G,S}) for every S. Consequently f_{G,S} is evasive iff s(f) = n iff 1 + s is in col(A), decidable in polynomial time.

*Proof.* Induction on n. If G is edgeless, f = L_S + const and D = bs = |S|. Otherwise take p as in the definition. Both restrictions are f_{G-p, S_b} with G - p in R (A6), so by induction and Lemma 8, D(f) <= 1 + max over b of D(f_b) = 1 + max over b of bs(f_b) <= bs(f). With bs <= C <= D, all three are equal. Evasiveness: D = n iff C = n iff s = n (Item 7(c)). QED

**Membership examples.** If l is a leaf with neighbour p, then A e_l = e_p. So R contains every forest (deleting p leaves a forest), and more generally every graph from which "delete the neighbour of some leaf" can be repeated until no edge remains (for example a triangle with a pendant vertex, which is not bipartite). R does not contain C_4 = K_{2,2} or K_3 (their kernels meet every vertex).

### Item 10 (PROVED). Forests: exact value and a linear-time algorithm

**Theorem 10.** For a forest F and any S: D = C = bs = max over x of [wt(y) + nu(F[Z(y)])], y = Ax + s, and F is evasive iff 1 + s is in col(A). (For forests rank_2(A) = 2nu(F), and a tree is evasive for every S when it has a perfect matching.)

*Proof.* The equalities are Theorem 9 together with (A2). The value is a maximum of wt(y) + |M| over pairs (x, M) with M a matching inside Z(y), and it is computed by dynamic programming over a rooted forest. The state at a vertex v is (x_v, x_{parent(v)}, y_v, whether v is already matched to a child). y_v = s_v + x_{parent} + (parity of the children's x), so it is fixed once the children have been processed. That is done by a left-to-right scan over the children, carrying (parity so far, matched flag). A child c may be matched to v only when y_c = 0, y_v = 0 and neither is otherwise matched. Every vertex has O(1) states and every edge O(1) transitions. The rank and perfect-matching remarks are standard for forests. QED

### Item 11 (PROVED). General two-sided bounds

For any G and S, with phi(G) the least |T| such that G - T is in R (so phi(G) <= fvs(G), the feedback vertex set number):

max(C, deg, rank_2 A) <= D <= min(bs + phi(G), D*, R, 2s, 2deg).

*Proof.* Lower bounds: C <= D and deg <= D are standard; rank_2 A <= s by (A4). Upper: query T first, with |T| = phi(G). Every restriction is f_{G-T, S'} with G - T in R, so its depth equals its bs (Theorem 9), and bs never increases under restriction; hence D <= |T| + bs(f). D <= D* is (A5), D <= R is trivial, and D <= 2s, D <= 2deg follow from Theorem 5(a). QED

### Item 12 (PROVED). Sharpness of D <= 2s and the gap between D and C

(a) For H = K_m, Theorem 6 gives s = deg = m and D = 2m - 1. So D/s and D/deg tend to 2 within the quadratic class, and the constant 2 of Item 11 is optimal.

(b) D/C <= 2 always (D <= 2s <= 2C), and D/C = 3/2 for K_3 with S empty (MAJ_3: C = 2, D = 3; companion package item 13). By additivity (companion item 7), k disjoint triangles give D - C = k, so D - C is unbounded.

### Item 13 (OPEN). Bipartite graphs

**Conjecture.** For bipartite G and every S: D = C = bs (and so D = D* and D = n iff s = n).

What is proved: the conjecture holds on R (Theorem 9: forests, and bipartite graphs reducible by leaf-neighbour deletion), for complete bipartite graphs and for even cycles (companion items 11 and 12). By the proof of Theorem 9 it suffices to show that every bipartite G with an edge has a vertex p such that bs(f_b) < bs(f) for both b (a "good" first query). Lemma 8 supplies p whenever e_p is in col(A).

A further necessary condition for p to be bad (PROVED by the argument of Lemma 8 together with code duality): there are y in K with bs_y = bs(f), p in Z(y), p missed by some maximum matching of G[Z(y)], and an even-neighbourhood set h with h cap Z(y) = {p}. *Proof sketch.* If no such h exists, then e_p restricted to Z is not in the projection of ker A onto Z. By duality, some w in col(A) has supp(w) inside Z and w_p = 1. Then bs at y + w is at least wt(y) + |w| + nu(H) - |w| + 1, because a maximum matching missing p loses at most |w| - 1 edges. This exceeds bs(f).

What is missing: an argument that excludes the case where every vertex is bad. Two natural candidate rules are refuted by enumeration (see the data section): query a vertex of maximum degree, or query a whole colour class. The set of bad vertices need not be independent either.

---

## Part III. Low F_2-degree in general

Here f : F_2^n -> F_2 is arbitrary with deg_2(f) = d >= 1. A block B is sensitive at x if f(x + 1_B) != f(x); it is minimal if no non-empty proper subset is sensitive at x. Standard fact: T is a certificate at x iff T meets every sensitive block at x.

### Item 14 (PROVED). Minimal sensitive blocks have at most deg_2 elements

*Proof.* Let B be minimal sensitive at x and g(z) = f(x + z) + f(x) for z supported on B, a function of |B| variables. Translating and fixing variables never raises the F_2-degree, so deg_2(g) <= d. By minimality g(1_T) = 0 for every proper subset T of B (T = empty included) and g(1_B) = 1, so g is the AND of the |B| variables, whose F_2-degree is |B|. Hence |B| <= d. QED

(The analogous bound |B| <= s(f) is Nisan's.)

### Item 15 (PROVED). The pointwise inequality and its optimality

**Theorem 15.** C_x(f) <= d·bs_x(f) - (d-1)·s_x(f) for every x. Hence C(f) <= deg_2(f)·bs(f).

*Proof.* The s_x sensitive singletons are minimal blocks. Extend them to a maximal family of pairwise disjoint minimal sensitive blocks B_1, ..., B_k; then k <= bs_x. The union T meets every sensitive block (otherwise a sensitive block disjoint from T would contain a minimal one, contradicting maximality), so T is a certificate. By Item 14, |T| <= s_x + d(k - s_x) <= d·bs_x - (d-1)s_x. QED

**Optimality.** An inequality C_x <= alpha·bs_x - beta·s_x valid for all f with deg_2 <= d and all x forces:
- alpha >= d: take f = e_d(x) = binom(|x|, d) mod 2 on 2d - 1 variables, at x = 0. Sets of size below d give 0 and d-sets give 1, so the minimal blocks are exactly the d-subsets. Any two of them meet (2d - 1 points), so bs_0 = 1, s_0 = 0 for d >= 2, and the certificates at 0 are the sets meeting every d-subset, that is, the sets of size >= d, so C_0 = d.
- alpha - beta >= 1: take a dictator (C_x = bs_x = s_x = 1).

Given alpha >= d and beta <= alpha - 1, (alpha·bs - beta·s) - (d·bs - (d-1)s) = (alpha - d)·bs - (beta - d + 1)·s >= (alpha - d)(bs - s) >= 0. So Theorem 15 implies every valid pointwise linear inequality, and C_x = d·bs_x is attained for every d.

### Item 16 (PROVED, except the counterexample, which is enumeration-only). Degree 2 globally

**Theorem 16.** For every non-constant f of F_2-degree at most 2, C(f) <= 2bs(f) - 1.

*Proof.* Write f = f_{G,S}. By (A2) and tau <= 2nu, C_y <= 2bs_y - wt(y) pointwise. Suppose C(f) = 2bs(f), attained at y*. Then wt(y*) = 0, bs_{y*} = bs(f), and tau(G) = 2nu(G) (Z(y*) = V). So 0 is in K, K = col(A), and bs(f) = nu(G) >= 1 (if G were edgeless, K = {s} would contain 0 and f would be constant).

Let M be a maximum matching and uv an edge of M. V(M) is a vertex cover of size 2nu = tau, hence minimum. So V(M) - {u} is not a cover, and u has a neighbour w outside V(M); likewise v has a neighbour w' outside V(M). If w != w', then w-u-v-w' is an augmenting path, so w = w' is adjacent to both u and v. Moreover N(w) lies inside V(M) by maximality.

Now y = A e_w = 1_{N(w)} is in col(A) = K. N(w) meets at most |N(w)| - 1 edges of M, because u and v lie on one edge. So nu(G[Z(y)]) >= nu - |N(w)| + 1, and bs_y >= |N(w)| + nu - |N(w)| + 1 = nu + 1 > bs(f), a contradiction. QED

**Lower bound on the ratio.** By Theorem 6 with H = K_{2r+1}: C = 4r + 1 and bs = 3r + 1, so sup C/bs >= 4/3 in degree 2. (That H[2] example has C = 2bs - s exactly.)

**The global analogue of the pointwise bound fails.** C <= 2bs - s is false globally: an 8-vertex graph with s = bs = 6 and C = 7 (enumeration-only data below).

### Item 17 (PROVED except the last clause). Degree 3

- Best pointwise inequality: C_x <= 3bs_x - 2s_x (Item 15 with d = 3). It is attained with equality, and is optimal among all pointwise linear inequalities, by e_3 on 5 variables at 0 (s_0 = 0, bs_0 = 1, C_0 = 3) and by dictators.
- Globally: C <= 3bs (Item 15). Since quadratics have F_2-degree <= 3, Item 16 gives sup C/bs >= 4/3. The global form C <= 3bs - 2s fails on the same 8-vertex quadratic (C = 7 > 6); indeed any global inequality C <= alpha·bs - beta·s needs alpha - beta >= 7/6.
- Whether C(f) = 3bs(f) is ever attained globally: OPEN.

Summary for "is C = d·bs attained": pointwise, yes for every d (Item 15). Globally: yes for d = 1 (affine functions have C = bs), never for d = 2 (Theorem 16), open for d >= 3.

### Item 18 (PROVED). Bounded F_2-degree makes all the measures linearly equivalent to s

**Theorem 18.** If deg_2(f) = d >= 1 then R(f) <= 2^{d-1}·as(f), where as is the average sensitivity. Hence

s <= bs <= C <= D <= R <= 2^{d-1}·s.

*Proof.* For a relevant variable i, the derivative f(x + e_i) + f(x) is a non-zero polynomial of degree at most d - 1. A non-zero polynomial of degree at most d - 1 on F_2^n is non-zero on at least 2^{n-d+1} points (the minimum distance of the Reed–Muller code RM(d-1, n)). So i is sensitive at a fraction at least 2^{1-d} of inputs, and as(f) >= R·2^{1-d}. Finally s >= as and D <= R. QED (The argument is elementary and very likely folklore.)

**Sharpness.**
- R/s: let k = d - 2 >= 0 and take 2^k disjoint copies g_a (a in F_2^k) of the twin function of Theorem 6 with H = K_m (each has 2m relevant variables and s_x(g_a) = m at every x). Add k address bits and set f(x) = sum over a of [address = a]·g_a(block a). Then deg_2 f = k + 2 = d. At any x only the addressed block and the address bits can be sensitive, so s(f) <= m + k, while R >= 2^{k+1} m. So R/s tends to 2^{d-1}.
- D/s: for d = 2 the constant 2 is optimal (Item 12). For d = 2^j, compose the K_m twin function with itself j times. F_2-degree is submultiplicative under composition, s is submultiplicative (known), and D is multiplicative (known), so the composition has F_2-degree at most d and D/s tends to 2^j = d. So the supremum of D/s over functions of F_2-degree at most d lies in [d, 2^{d-1}] for d a power of 2.
- For quadratics Theorem 5(a) gives the stronger two-sided statement R/2 <= s, deg <= R, so s and deg are within a factor 2 of each other and of D. This is far from Huang's general s >= sqrt(deg).

---

## Enumeration-only data

All values below come from a C++ program that evaluates the formulas (A1)–(A3) and computes D by exact recursion over restrictions (A6). It was cross-checked against a brute-force truth-table checker on sampled instances, with no disagreement. A separate program verified Theorem 6 (H in {K_3, K_4, K_5, C_5, P_4, K_{1,3}, bull}) and the window of Theorem 3 (several small systems, t = 1, 2) against brute force: 34 checks, 0 failures.

1. **Bipartite D = C = bs = D\*.** Exhaustive over all 2^15 labelled graphs on 6 vertices (and all graphs on 3–5 vertices) with all S: no bipartite exception. Random bipartite graphs with all S: n = 7 (3000 graphs, 384,000 instances), n = 8 (1500 graphs, 384,000), n = 9 (600 graphs, 307,200), n = 10 (150 graphs, 153,600): no exception. Forests: D = D* in every case seen.
2. **Class R.** D = C = bs in all 1,003,648 instances with G in R on 6 vertices and in 49,920 random instances on 8 vertices.
3. **D versus D\* for non-bipartite graphs.** D != D* in 960 of 32,768 instances on 5 vertices and in 80,640 of 2,097,152 on 6 vertices.
4. **C/bs for quadratics.** The maximum is 1 for n <= 5. For n = 6 it is 5/4: G = K_{2,2,2} with parts {0,1}, {2,3}, {4,5} and S = {0,2,4} gives s = 3, bs = 4, C = 5. Random graphs on 8 and 9 vertices showed nothing above 7/6.
5. **Counterexample to the global C <= 2bs - s.** G on 8 vertices with edges 01 03 04 05 07 14 15 16 23 34 46 47 56 57 67 and S = {1}: s = bs = 6, C = 7. Confirmed by the brute-force checker on the full truth table. There is no counterexample on at most 6 vertices.
6. **Evasive without s = n or deg = n.** 256 instances on 5 vertices (all with rank_2 A = 4) and 27,776 on 6 vertices (all with rank 4). On these sizes C = n never occurs without s = n, as Item 7(c) requires.
7. **Refuted candidate rules for bipartite graphs.** (i) "Query a whole colour class" (D = sum over components of min(|Y| + max wt y_X, |X| + max wt y_Y)) fails on the double star with centres 0, 1, leaves 2, 3 at 1 and 4, 5 at 0, S = {2, 4}: D = 4, but that formula gives 5; the optimal independent set is the four leaves. (ii) "Some vertex of maximum degree is a good first query" fails on K_{2,3} plus an isolated vertex with S one vertex of the 2-side. (iii) "The bad first queries form an independent set" fails at n = 9.
8. **tau - nu <= rank_2(A)/2** (which would give C <= bs + s/2 for quadratics) holds for all graphs on at most 7 vertices but fails at n = 10 (tau = 8, nu = 5, rank 4).
9. **Random functions of F_2-degree <= 3 on 7 variables** (3000 samples): C/bs never exceeded 1 and D/s never exceeded 3/2, so random sampling does not approach the extremes of Items 15–18.
10. **Complete tripartite K_{3,3,3}, S empty**: D = 9, C = 6 (this is MAJ_3 composed with 3-bit parities, D/C = 3/2).

---

## Open questions

1. **Bipartite depth.** Is D(f_{G,S}) = C = bs for every bipartite G and every S? Equivalently, does every bipartite G with an edge have a first query p with bs(f_b) < bs(f) for both b? A positive answer makes evasiveness of bipartite quadratic forms decidable in polynomial time (D = n iff 1 + s is in col A).
2. **Evasiveness and full block sensitivity.** Is D(f_{G,S}) = n decidable in polynomial time for general G? Is bs = n (existence of a matching M with 1_{V(M)} in 1 + s + col A) in P, or NP-hard?
3. **Exact complexity of C and D.** Is C(f) >= k Sigma_2^p-complete? Is D(f) >= k PSPACE-complete, or does D lie in the polynomial hierarchy for quadratic forms?
4. **Global C/bs.** For F_2-degree 2, find sup C/bs, now known to lie in [4/3, 2) with C <= 2bs - 1. For d >= 3, is C(f) = d·bs(f) ever attained, and is C <= d·bs - (d-1) true?
5. **D versus s.** Is D <= 2s - 1 for every non-constant quadratic, so that K_m[2] is extremal? For general d, find sup D/s over F_2-degree d; it lies in [d, 2^{d-1}] for d a power of 2 and equals 2 for d = 2.
6. **D\* for bipartite graphs and forests.** Is the max-min bound D* (one fixed independent set queried last) always exact for bipartite G? It is exact in all the data, but even for forests the proof above (which gives D = C) does not identify the independent set.
