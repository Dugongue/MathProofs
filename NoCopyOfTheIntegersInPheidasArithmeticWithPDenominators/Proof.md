# No copy of the integers in Pheidas arithmetic with p-power denominators

Status: written proof, not independently audited.

## Setting

p is a prime. L_Ph = {0, 1, +, |_p}, where u |_p v means v = p^s u for some s ∈ N. Two L_Ph-structures:

- N = (N; 0, 1, +, |_p), the structure of Pheidas;
- M = (Z[1/p]_{≥0}; 0, 1, +, |_p), the same symbols on the non-negative elements of Z[1/p] (still s ∈ N).

"Definable" means positive-existentially definable without parameters (only the constants 0, 1). Write
P = {p^b : b ∈ N}; in M it is defined by 1 |_p B.

Background (package "Perfect function fields interpret Pheidas arithmetic with p-denominators"): for a global function
field K of odd characteristic p, the valuation method interprets exactly M inside K^perf, so that the
positive-existential theory Th_E+(M) many-one reduces to Hilbert's tenth problem with parameters over K^perf. Pheidas
(Proc. AMS 1987, Theorem 1, used as cited) proved that Th_E+(N) is undecidable. Two facts from that package are used:

- (Integrality) If x ∈ Z[1/p] and m·x ∈ Z for an integer m prime to p, then x ∈ Z (the denominator of x is a power of
  p and divides m).
- (Exact products, p ≥ 5) The formula R(x, B, C) :≡ 1 |_p B ∧ x |_p C ∧ (x + 1) |_p (C + B) ∧ (x + 2) |_p (C + 2B)
  defines {(x, B, xB) : B ∈ P} in M. So multiplication of an arbitrary element by an element of P is definable.

The question is whether Th_E+(M) is undecidable. The natural routes are to define N, or a set between N and a
bounded-denominator set, or the link c ↦ p^c on N, inside M; then Pheidas' theorem would finish. Section 2 shows that
none of these exists. Section 3 shows what still suffices.

## 1. Linear diagrams

Every positive-existential L_Ph-formula is equivalent to a finite disjunction of formulas ∃w̄ χ(x̄, w̄) with χ a
conjunction of unnested atoms u = u′, u = 0, u = 1, u + u′ = u″, u |_p u′. Fix such a χ in variables z_1, …, z_N.

**Definition.** Let ξ ∈ M^N satisfy χ. For each atom u |_p u′ choose s ∈ N with ξ_{u′} = p^s ξ_u. The *diagram* of ξ
is the linear system Σ_ξ over Q in unknowns z_1, …, z_N consisting of

- the equations of the atoms u = u′, u = 0, u = 1, u + u′ = u″;
- for each atom u |_p u′ the equation u′ = p^s u with the chosen s;
- the equations z_i = 0 for every i with ξ_i = 0.

Write L_ξ ⊂ Q^N for its solution set. It is a rational affine subspace containing ξ.

**Lemma 1.1.** Every η ∈ L_ξ ∩ Z[1/p]^N with η ≥ 0 satisfies χ in M.

*Proof.* The equality, zero, one and addition atoms are among the equations. For u |_p u′, η_{u′} = p^s η_u with s ∈ N.
All coordinates are in Z[1/p]_{≥0}. ∎

**Theorem 1.2 (normal form).** M ⊨ ∃z̄ χ iff there is a choice s̄ ∈ N^r of one exponent per |_p-atom such that the
linear system A(p^{s̄}) z = b (the atoms, with u′ = p^{s} u) has a solution in Z[1/p]^N_{≥0}. Here A has entries
that are integer combinations of 1 and the p^{s_i}, and b ∈ {0, 1}^*.

*Proof.* Lemma 1.1 and its converse, which is the definition of the atoms. ∎

So deciding Th_E+(M) is the problem of deciding, for a parametrised linear system, whether some exponent vector makes
it feasible over Z[1/p]_{≥0}.

## 2. Perturbation, pinning and sparsity

**Theorem 2.1 (perturbation).** Let ξ satisfy χ in M and let x = z_1. If the coordinate x is not constant on L_ξ,
then there are v ∈ Z \ {0} and K_0 such that, for every K ≥ K_0, M ⊨ ∃z_2 … z_N χ(ξ_1 + v/p^K, z_2, …, z_N). The
elements ξ_1 + v/p^K have unbounded denominators as K grows.

*Proof.* Let V = L_ξ − ξ, a Q-subspace (defined by integer equations). V ∩ Z^N spans V over Q, so if the first
coordinate is not identically zero on V there is u ∈ V ∩ Z^N with u_1 = v ≠ 0. For K ∈ N put η = ξ + u/p^K. Then
η ∈ L_ξ ∩ Z[1/p]^N. Coordinates with ξ_i = 0 are zero on all of L_ξ (they are equations of Σ_ξ), so η_i = 0 there.
Coordinates with ξ_i > 0 satisfy ξ_i ≥ p^{-e} for a fixed e, so η_i > 0 once p^K > p^e max|u_i|. By Lemma 1.1 η
satisfies χ. If p^a exactly divides v, then for K > a the p-adic valuation of v/p^K is a − K, so the denominator of
ξ_1 + v/p^K is at least p^{K−a−e′}, where p^{e′} is the denominator of ξ_1. ∎

Call ξ *pinned at x* if x is constant on L_ξ.

**Lemma 2.2 (pinned values).** Let T = 3^N N!. If ξ is pinned at x, then ξ_1 = P/Q, where P and Q are integers of the
form Σ_{i ≤ T} ε_i p^{e_i} with ε_i ∈ {−1, 0, 1}, e_i ∈ N, and Q ≠ 0.

*Proof.* Each entry of the coefficient matrix of Σ_ξ is 0, ±1, ±2, 1 − p^s, −p^s or p^s (an atom can repeat a
variable), hence a signed sum of at most 3 powers of p; the right-hand sides are 0 or 1. Choose a maximal set of
linearly independent rows, A_0 z = b_0 of rank k, and k columns J with det A_0[:, J] ≠ 0. Setting the variables
outside J to 0 and solving by Cramer's rule gives a point of L_ξ. Since x is constant on L_ξ, ξ_1 equals the x-value
of this point: 0 if 1 ∉ J, and otherwise det B′ / det B with B = A_0[:, J] and B′ obtained by replacing the x-column by
b_0. Expanding each determinant over permutations gives at most k! 3^k ≤ T signed powers of p. ∎

**Lemma 2.3 (gap lemma).** Let Σ_{j=1}^k c_j p^{d_j} = 0 with non-zero integers |c_j| ≤ C, d_1 ≤ … ≤ d_k, and no
proper non-empty subsum (by index set) equal to 0. Then d_k − d_1 ≤ (k − 1) log_p(kC).

*Proof.* Suppose d_{j+1} − d_j > log_p(kC) for some 1 ≤ j < k. Let Λ = Σ_{i ≤ j} c_i p^{d_i}. Then
Λ = −Σ_{i > j} c_i p^{d_i} ≡ 0 mod p^{d_{j+1}} and |Λ| ≤ kC p^{d_j} < p^{d_{j+1}}, so Λ = 0, a proper vanishing
subsum. Hence every consecutive gap is at most log_p(kC). ∎

**Theorem 2.4 (pinned integers are sparse).** For fixed N, let Pin_N be the set of positive integers n that are the
x-value of some tuple pinned at x for some conjunction χ in N variables. Then for X ≥ 2

|Pin_N ∩ [1, X]| ≤ (2D + 3)^{2T},  D = ⌊2T log_p(2TX)⌋,

which is O((log X)^{2T}).

*Proof.* Let n ≤ X be pinned, n = P/Q as in Lemma 2.2, so nQ − P = 0 is a vanishing sum of at most 2T terms
±n p^{e} and ∓p^{f}, all coefficients of absolute value at most n. Split it into minimal vanishing subsums (take a
minimal vanishing subsum, remove it, the rest still vanishes, repeat). The Q-terms do not sum to 0, so some part S has
Q-part Q_S ≠ 0, and then n = P_S / Q_S. By Lemma 2.3 the exponents in S lie in an interval of length at most
(2T − 1) log_p(2Tn) ≤ D. Dividing P_S and Q_S by p^{min exponent}, n is the quotient of two signed sums of at most T
powers p^{d} with d ∈ [0, D]. Each such sum is described by T slots, each empty or a sign and an exponent, so there are
at most (2D + 3)^T of them, and at most (2D + 3)^{2T} quotients. ∎

**Theorem 2.5 (no bounded-denominator copy of large sets).** Let δ(x) be a positive-existential L_Ph-formula and k ∈ N.
If δ(M) ⊆ p^{−k}N, then |δ(M) ∩ [0, X]| = O((log X)^{c_δ}) for a constant c_δ depending only on δ.

*Proof.* Write δ as a finite disjunction of ∃z̄ χ. By Theorem 2.1 every witness tuple of an element of δ(M) is pinned
at x, since otherwise δ(M) contains elements with unbounded denominators. Multiplying by p^k (which multiplies P in
Lemma 2.2 by p^k, still a signed sum of powers), Theorem 2.4 bounds the number of elements of p^k δ(M) up to p^k X, and
log(p^k X) = O(log X). ∎

**Corollary 2.6.** None of the following is positive-existentially definable in M:

1. N; more generally any D with N ⊆ D ⊆ p^{−k}N for some k, or any D ⊆ p^{−k}N containing a set S ⊆ N with
   |S ∩ [1, X]| ≥ (log X)^{C} for every C and infinitely many X (for example any set of positive upper density, the
   squares, the primes);
2. the graph {(c, p^c) : c ∈ N};
3. the graphs of multiplication and of squaring on N, or any relation contained in (p^{−k}N)^j one of whose coordinate
   projections is as in (1).

*Proof.* A definable relation R gives definable projections ∃(other coordinates) R. Apply Theorem 2.5. ∎

**Consequence for the perfect closure.** In the interpretation of M in K^perf, an L_Ph-formula θ(x) translates to a
Diophantine θ*(y) over K^perf whose value set {v(y) : K^perf ⊨ θ*(y)} is exactly θ(M) (Theorem 3 of the cited
package, with free variables). By Corollary 2.6 no such θ* has v-image N or any set between N and p^{−k}N. The route
"define N, or c ↦ p^c, inside the interpreted structure and then invoke Pheidas" is therefore closed. A Diophantine D in
K^perf with t^N ⊆ D and v(D) ⊆ Z, if it exists, must use the field structure beyond the image of the valuation
interpretation.

Theorem 2.1 has no analogue in N, where perturbation leaves the integers. Pheidas' theorem with the MRDP theorem makes
every computably enumerable relation, in particular {(c, p^c)}, positive-existentially definable in N.

## 3. What still suffices: sparse gadgets

Sparse sets are not excluded: P, the repunits (p^{km} − 1)/(p^m − 1) and the multiplication relation on P are all
definable in M (p ≥ 5). Arithmetic can live on exponents.

**Lemma 3.1 (exponent calculus, p ≥ 5).** The following are definable in M:

(a) For V ∈ P with V ≥ p: Pow(V, Z, r) :≡ Z ∈ P ∧ (V − 1)·r + 1 = Z. Then r ∈ N, Z = V^n for some n ∈ N, and
r = (V^n − 1)/(V − 1) ≡ n mod (V − 1).

(b) Exact product of two such repunits r_i = (Z_i − 1)/(V − 1): y = r_1 r_2 iff (V − 1)^2 y = (Z_1 − 1)(Z_2 − 1).

(c) For integers a, b and V ∈ P with V ≥ p: a ≡ b mod (V − 1) iff ∃q, q′ ∈ M: a + (V − 1)q = b + (V − 1)q′.

*Proof.* Products by V, V^2 and Z_1 Z_2 are exact by R; subtraction is moved across the equality. (a) (V − 1)r = Z − 1
is an integer and V − 1 is prime to p, so r ∈ Z by integrality; then (V − 1) | (Z − 1), so log_p V divides log_p Z.
(b) Both sides determine y uniquely and r_1 r_2 is a solution. (c) (V − 1)(q′ − q) = a − b ∈ Z forces q′ − q ∈ Z by
integrality; conversely take q, q′ ∈ N. ∎

**Theorem 3.2 (conditional undecidability, p ≥ 5).** Suppose some definable Bd ⊆ P × P has: every (V, U) ∈ Bd satisfies
V ≥ p and U = V^m with m^2 < V − 1; and m is unbounded on Bd. Then Th_E+(M) is undecidable, and so is Hilbert's tenth
problem with parameters over K^perf for every global function field K of characteristic p.

*Proof.* Reduce Diophantine systems over N in the normal form x_i = 1, x_i + x_j = x_k, x_i x_j = x_k (undecidable by
the MRDP theorem). Translate a system to: ∃(V, U) ∈ Bd, and for each unknown x_i elements Z_i, r_i with Pow(V, Z_i, r_i)
and Z_i + d_i = U (so Z_i ≤ U); x_i = 1 becomes Z_i = V; x_i + x_j = x_k becomes R(Z_i, Z_j, Z_k); x_i x_j = x_k becomes
∃y (y = r_i r_j as in 3.1(b), and r_k ≡ y mod (V − 1) as in 3.1(c)).

Soundness. Z_i = V^{n_i} with n_i ≤ m. Products of powers give n_i + n_j = n_k. By 3.1(a), r_i ≡ n_i, so
n_k ≡ n_i n_j mod (V − 1), and 0 ≤ n_k ≤ m < V − 1, 0 ≤ n_i n_j ≤ m^2 < V − 1, hence n_k = n_i n_j. So (n_i) solves the
system. Completeness. Given a solution, choose (V, U) ∈ Bd with m ≥ max x_i and set Z_i = V^{x_i}. The last sentence
follows from Corollary 4 of the cited package. ∎

**Corollary 3.3 (p ≥ 5).** Th_E+(M) is undecidable if either of the following sparse relations is definable in M:

- E_P = {(p^j, p^{p^j}) : j ∈ N} (the link c ↦ p^c restricted to c ∈ P);
- S = {(p^v, p^{v^2}) : v ∈ N} (squaring of exponents).

*Proof.* From E_P: Bd = {(V, U) : ∃B ∈ P, B ≥ p, E_P(B, V), E_P(B·B, U)}, with U = p^{B^2} = V^B, m = B and
B^2 < p^B − 1 for B ≥ 5. From S: Bd = {(V, U) : S(V, U), V ≥ p}, with m = v and v^2 < p^v − 1. ∎

Both relations are sparse, so Corollary 2.6 does not exclude them. The full link {(c, p^c) : c ∈ N} is excluded.

**Proposition 3.4 (a lower bound on the difficulty, p ≥ 5).** Consider the problem XDIV_p: given F, G ∈ Z[y_1, …, y_r],
decide whether some s̄ ∈ N^r has G(p^{s̄}) > 0, F(p^{s̄}) ≥ 0 and F(p^{s̄}) / G(p^{s̄}) ∈ Z[1/p]. XDIV_p many-one reduces
to Th_E+(M).

*Proof.* Introduce B_i ∈ P for p^{s_i}; each monomial is an exact product of B_i's. Write F = F_+ − F_−,
G = G_+ − G_− with non-negative coefficients and express ∃x (G_+ x + F_− = G_− x + F_+), products of x by monomials
being exact by R. Positivity: u > 0 in M iff ∃w, z (w |_p 1 ∧ u = w + z), since w |_p 1 means w = p^{−s}. Then
x = F/G ∈ Z[1/p]_{≥0}. ∎

XDIV_p contains questions such as whether 3 lies in the subgroup generated by p modulo p^s − 2 for some s, together
with all their multi-parameter versions. We know no decision method for XDIV_p. A proof that Th_E+(M) is decidable
would have to supply one.

## 4. Summary

- PROVED: every positive-existentially definable subset of M with bounded denominators is polylogarithmically sparse
  (Theorems 2.1, 2.4, 2.5). Hence N, every set between N and p^{−k}N, the graph of c ↦ p^c on N, and multiplication
  on N are not definable in M. The route proposed in the cited package (define N or the exponent link in M) is closed.
- PROVED: Th_E+(M) is the feasibility problem over Z[1/p]_{≥0} of linear systems whose coefficients are integer
  combinations of powers p^{s_i}, existentially quantified over s̄ (Theorem 1.2). XDIV_p reduces to it (Proposition
  3.4, p ≥ 5).
- CONDITIONAL (p ≥ 5): Th_E+(M), and hence Hilbert's tenth problem with parameters over K^perf, is undecidable if the
  sparse relation E_P = {(p^j, p^{p^j})} or S = {(p^v, p^{v^2})}, or any gadget as in Theorem 3.2, is definable in M.
- OPEN: undecidability of Th_E+(M).
