# Random bounded-degree systems over finite fields and over F_q[z]: solution counts and the probability of solvability

Written proof, not independently audited.

## 0. Setting

q is a prime power. A **dense random system** of shape (N; d_1, …, d_s), d_i ≥ 1, is f_1, …, f_s ∈ F_q[x_1, …, x_N] with every coefficient of every monomial of degree ≤ d_i independent and uniform in F_q. N(f) is the number of common zeros in F_q^N.

A **random degree-bounded instance over F_q[z]** of shape (m; d_i, e_i; D) is F_1, …, F_s ∈ F_q[z][x_1, …, x_m], each coefficient of z^k x^α (k ≤ e_i, |α| ≤ d_i) independent and uniform in F_q, together with the bound D. N_D(F) is the number of x ∈ F_q[z]^m with deg x_j ≤ D and F_i(z, x(z)) = 0 for all i. DegBd-H10(F_q[z]) is NP-complete in the worst case for fixed q (companion package DegreeBoundedHilbertTenthOverPolynomialRings, Corollary 2.4), and N_D is parsimoniously #P-complete (companion package CountingBoundedDegreeSolutionsOverPolynomialRings).

Put σ_e = Σ_i (e_i + 1) and σ_d = Σ_i d_i.

Two limits are studied: q fixed (exact moments) and q → ∞ at fixed shape (limit laws, by Lang–Weil and Chebotarev).

## 1. Exact moments at fixed q

**Lemma 1.1.** For x ∈ F_q[z]^m let r_i(x) = dim_{F_q} span{z^k x^α : k ≤ e_i, |α| ≤ d_i} ⊆ F_q[z]. Then P[F(z, x(z)) = 0] = q^{−Σ_i r_i(x)}. If e_i ≥ D − 1 and max_j deg x_j = δ ≤ D, then r_i(x) = e_i + d_iδ + 1.

*Proof.* F_i ↦ F_i(z, x(z)) is F_q-linear, so its value is uniform on the image, a space of dimension r_i(x); distinct i are independent. For the second claim, if δ = 0 the image is F_q[z]_{≤ e_i}. If δ ≥ 1, pick x_j of exact degree δ: the elements z^k x_j^l (k ≤ e_i, l ≤ d_i) have leading degrees k + lδ, which cover every integer in [0, e_i + d_iδ] because e_i + 1 ≥ δ, so they span F_q[z]_{≤ e_i + d_iδ} by triangularity, and the image lies in that space. ∎

**Theorem 1.2 (exact first moment; PROVED).** If e_i ≥ D − 1 for all i, then

 E[N_D] = q^{−σ_e} · ( q^m + (q^m − 1) Σ_{δ=1}^{D} q^{(m − σ_d)δ} ).

*Proof.* Sum Lemma 1.1 over x: there are q^m constant x and q^{mδ}(q^m − 1) of exact degree δ ≥ 1. ∎

**Corollary 1.3 (PROVED).** If e_i ≥ D − 1, m < σ_e and m < σ_d, then for every such D,

 P[N_D > 0] ≤ E[N_D] ≤ q^{m − σ_e} (1 + 1/(q^{σ_d − m} − 1)),

a bound independent of D. If m > σ_d, then E[N_D] = Θ(q^{m(D+1) − σ_e − σ_dD}) grows exponentially in D (the Tsen–Lang regime).

**Theorem 1.4 (dense systems over F_q: second moment; PROVED).** For a dense random system of shape (N; d_1, …, d_s): E[N] = q^{N−s} and E[N²] = q^{N−s} + (q^{2N} − q^N)q^{−2s}. Hence

 1/(1 + q^{s−N} − q^{−N}) ≤ P[N > 0] ≤ min(1, q^{N−s}).

*Proof.* For x ≠ y in F_q^N, the map f_i ↦ (f_i(x), f_i(y)) is onto F_q² (constant and linear terms suffice), so the two values are independent and uniform. Then apply Paley–Zygmund ((EN)² ≤ P[N > 0]·E[N²]) and Markov. ∎

**Corollary 1.5 (constant solutions over F_q[z]; PROVED).** For a random instance over F_q[z], P[some constant x ∈ F_q^m is a solution] ≥ 1/(1 + q^{σ_e − m} − q^{−m}). It tends to 1 as m − σ_e → ∞.

*Proof.* x ∈ F_q^m is a constant solution iff the σ_e polynomials [z^k]F_i(z, x) vanish. These are independent dense random polynomials (disjoint coefficient sets), so Theorem 1.4 applies with N = m. ∎

## 2. The limit q → ∞: a fixed-points law for square systems

**Theorem 2.1 (PROVED from KNOWN: Lang–Weil, Chebotarev density over finite fields).** Fix a shape (N; d_1, …, d_s), and let q → ∞ through powers of primes p ≥ 3.
(a) s > N: P[N > 0] = O(1/q).
(b) s < N: P[N > 0] = 1 − O(q^{−1/2}).
(c) s = N: put n = Π d_i. Then N(f) converges in distribution to the number of fixed points of a uniformly random permutation in S_n:

 P[N(f) = k] → (1/k!) Σ_{j=0}^{n−k} (−1)^j/j!,  in particular P[N > 0] → 1 − Σ_{j=0}^{n} (−1)^j/j! (≈ 1 − 1/e).

The mean is exactly 1 for every q (Theorem 1.4), in agreement with the limit law.

*Proof.* All statements are about the universal family over the coefficient space 𝔸^M_{F_p}, with fibres given by f. Every variety below is defined by equations of degree bounded in terms of the shape alone, so the Lang–Weil and Schwartz–Zippel error terms are uniform in p.
(a) The resultant argument (companion package RandomNullstellensatzInstancesAndSmalesSeventeenthProblem, Theorem 2.1(b)) works over any field: the resultant of the homogenisations of f_1, …, f_{N+1} is a polynomial in the coefficients with integer coefficients, equal to ±1 at a specific system, so it is nonzero modulo every p. Off its zero set there are no zeros over F̄_q. Schwartz–Zippel gives the proportion O(1/q).
(b) For generic f (outside a proper closed subset of bounded degree), the affine variety V(f) ⊂ 𝔸^N is a smooth complete intersection of dimension N − s ≥ 1 whose projective closure is a smooth complete intersection meeting the hyperplane at infinity transversally. So it is geometrically irreducible: positive-dimensional complete intersections are connected, and smooth connected varieties are irreducible. Lang–Weil gives #V(f)(F_q) = q^{N−s} + O(q^{N−s−1/2}) > 0, uniformly.
(c) Let U ⊂ 𝔸^M be the open set where the resultant of the top forms is nonzero and V(f) is reduced. Over U the incidence Y = {(f, x) : f(x) = 0} → U is finite étale of degree n (Bezout; no zeros at infinity; reducedness). *Monodromy.* Y is a vector bundle over 𝔸^N, since for each x the conditions f(x) = 0 are s independent linear conditions; hence Y is geometrically irreducible and the geometric monodromy group G ⊆ S_n is transitive. The variety of triples (f, x, y) with x ≠ y and f(x) = f(y) = 0 is likewise a vector bundle over {x ≠ y} (evaluation at two distinct points is onto F², Theorem 1.4), hence irreducible, so G is 2-transitive, in particular primitive. A generic point of the discriminant hypersurface gives a fibre with exactly one double point. There the cover has tame ramification of order 2 (p ≥ 3), so G contains a transposition. A primitive group containing a transposition is S_n. G is the geometric group, and the arithmetic group lies between G and S_n, so both equal S_n. *Chebotarev.* For the Galois closure of Y → U (finite étale, group S_n, geometrically connected), the number of f ∈ U(F_q) whose Frobenius lies in a conjugacy class C is (|C|/n!)·q^M + O(q^{M − 1/2}), with the constant bounded in terms of the shape (Chebotarev density theorem for varieties over finite fields, proved via Lang–Weil applied to the twists of the cover; see Fried–Jarden, *Field Arithmetic*, Ch. 6, and Serre, *Lectures on N_X(p)*, Ch. 9). For f ∈ U(F_q), N(f) is the number of fixed points of Frobenius on the n geometric zeros. The complement of U has density O(1/q). ∎

For N = 1 this is the classical fact that the factorisation pattern of a random polynomial of fixed degree d over F_q is distributed, as q → ∞, like the cycle type of a random permutation in S_d (S. D. Cohen, *The distribution of polynomials over finite fields*, Acta Arith. 17 (1970)); KNOWN. For N ≥ 2 at fixed degrees it was not found in the literature. The Poisson(1) limit for systems of *all* functions (degree growing with q) is in R. Jain, arXiv:2409.06866.

## 3. Consequences for degree-bounded H10 over F_q[z]

**Theorem 3.1 (PROVED from Theorem 2.1).** Fix a shape (m; d_i, e_i; D) with e_i ≥ D − 1, and let q → ∞ (characteristic ≥ 3).
(a) If m > σ_e: P[N_D > 0] → 1 (constant solutions).
(b) If m = σ_e and m < σ_d: P[N_D > 0] → 1 − Σ_{j=0}^{n} (−1)^j/j! with n = Π_i d_i^{e_i+1}. N_D converges in distribution to the number of fixed points of a random permutation in S_n.
(c) If m < σ_e and m(D+1) < σ_e + σ_d D: P[N_D > 0] = O(1/q).
In particular (b) shows that random degree-bounded instances over F_q[z] do not obey a zero–one law as q → ∞, unlike the complex case.

*Proof.* (a) Constant solutions form the zero set of σ_e < m independent dense equations in m unknowns; apply Theorem 2.1(b). (b) Constant solutions are governed by Theorem 2.1(c) with n = Π_{i,k} d_i = Π_i d_i^{e_i+1}. Non-constant solutions: for 1 ≤ δ ≤ D the incidence I_δ = {(F, x) : max deg x = δ, F(z, x) = 0} has dimension dim P + m(δ+1) − (σ_e + σ_dδ). This is < dim P because m(δ + 1) − σ_e − σ_dδ = (m − σ_d)δ < 0 (Lemma 1.1; the computation is characteristic-free). Its image lies in a proper closed subset of degree bounded by the shape, of density O(1/q). (c) The same count for every 0 ≤ δ ≤ D; the expression is affine in δ, negative at both ends. ∎

**OPEN 3.2.** (i) The Tsen–Lang range m < σ_e ≤ m + D(m − σ_d) at fixed q: here E[N_D] → ∞, and a second moment needs the ranks of the joint evaluation F ↦ (F(z, x), F(z, y)). These drop by at least the degree of gcd(x − y) and, for pairs agreeing in their top coefficients, by more. The expected outcome is P → 1 as m − σ_d → ∞, but this is not proved. (ii) Fixed q, D → ∞ beyond e_i + 1: Lemma 1.1 fails (high-degree x can have small r_i), and solvability in F_q[z] without a degree bound is a question about integral points of large degree on a random variety over F_q(z).

## 4. Summary table (dense systems, s equations, N unknowns)

| field | s < N | s = N | s > N |
|---|---|---|---|
| C | density 1 | density 1 | density 0 |
| R (some degree even) | density in (0, 1) | density in (0, 1) | density 0 |
| R (all degrees odd) | density 1 | density 1 | density 0 |
| F_q, q → ∞ | → 1 | → 1 − Σ_{j≤n} (−1)^j/j! (fixed points of S_n, n = Π d_i) | → 0 |
| F_q, q fixed | ≥ 1/(1 + q^{s−N}) | ∈ [1/(2 − q^{−N}), 1] | ≤ q^{N−s} |

The real and complex rows are from the companion package RandomNullstellensatzInstancesAndSmalesSeventeenthProblem.

## 5. Self-check

- Lemma 1.1 needs e_i ≥ D − 1 for the full-rank claim; Theorems 1.2, 3.1 assume it.
- Theorem 2.1(c), transposition: a generic point of the discriminant of a family of zero-dimensional complete intersections has exactly one double point (the locus with two double points or a triple point has codimension ≥ 2). That this gives a transposition in characteristic p ≥ 3 uses tameness of the order-2 inertia.
- Theorem 2.1(c), separability: the cover is generically étale in characteristic p because some system with exact degrees has n distinct nondegenerate zeros. For example f_i = Π_{t=1}^{d_i}(x_i − a_t) with distinct a_t ∈ F̄_p gives n distinct zeros with nonsingular Jacobian.
- Theorem 3.1(b): the constant-solution system is square (σ_e equations in m = σ_e unknowns), so Theorem 2.1(c) applies with n = Π d_i^{e_i+1}.
- Weakest step: the Chebotarev density theorem for the S_n-cover with constants uniform in p (quoted), and the transposition argument in positive characteristic.
