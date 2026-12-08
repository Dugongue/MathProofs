# Diophantine sets whose essential total space is a curve are in P

## 0. Setting

U ∈ Z[x, y₁, …, y_m]. S_U = {x ∈ Z : ∃ ȳ ∈ Z^m, U(x, ȳ) = 0} = π(X_U(Z)), where X_U = {U = 0} ⊆ A^{1+m}_Q and π is the x-coordinate. The *essential total space* E_U is the Zariski closure of X_U(Z) in A^{1+m}_Q. No bound on witness height is assumed.

Facts used:
- (Lemma, elementary) Every Q-irreducible component of the closure of a set of rational points is geometrically irreducible, and the points are dense in it. (Galois-fixed points lie in the intersection of the conjugate geometric components.)
- (Siegel, KNOWN; precise form over Z: Poulakis, Proc. AMS 131 (2003); Alvanos, arXiv:0907.2097) If an affine, geometrically irreducible curve C over Q has infinitely many integral points, then its normalization C̃ is isomorphic over Q either to (α) A¹, or to (β) a norm-one torus T_D = {X² − DY² = 1} with D > 0 not a square.

## 1. The theorem

**Theorem 1 (PROVED; uses Siegel's theorem).** If dim E_U ≤ 1, then S_U ∈ P.

The algorithm depends on finitely many constants attached to E_U (its curve components, their parametrizations and some units). Because Siegel's theorem is ineffective, these constants may not be computable from U. The statement is that the *set* S_U is in P.

*Proof.* E_U has finitely many components. Each 0-dimensional component contributes one point. Let C be a 1-dimensional component. By the Lemma, C is geometrically irreducible and C(Z) is dense, hence infinite. So C is of type (α) or (β). If π is constant on C, then C contributes one value of x. Otherwise, let ν : C̃ → C be the normalization. Write the coordinates of A^{1+m} pulled back to C̃ as p₀ = q (the x-coordinate), p₁, …, p_m. The finitely many singular points of C, and the integral points among them, are handled by table lookup. Every other point of C(Z) is ν(P) for a unique P ∈ C̃(Q) with all p_i(P) ∈ Z.

**Bounded denominators.** ν is finite, so every regular function f on C̃ is integral over Q[p₀, …, p_m]. Choose such monic equations for the coordinate functions of C̃ (t in case (α); X and Y in case (β)). Let M be a common denominator of the coefficients of their coefficient polynomials. At a point where all p_i are integers, multiplying the monic equation of degree k by M^k shows that M·f is a root of a monic integer polynomial. So M·f ∈ Z.

**Case (α):** C̃ = A¹ with coordinate t, and q ∈ Q[t] is nonconstant of degree e. By the above, t = s/M with s ∈ Z. Given x with n bits, the integer s solves r(s) = 0, where r(s) = L·M^e·(q(s/M) − x) ∈ Z[s] for a fixed integer L clearing denominators. This is a polynomial of fixed degree e with O(n)-bit coefficients. Its integer roots have O(n) bits (Cauchy bound) and are found in polynomial time: isolate real roots by recursive bisection between the roots of the derivatives (the degree is fixed), then test nearby integers. For each of the ≤ e roots s, test whether p_i(s/M) ∈ Z for all i.

**Case (β):** C̃ ≅ T_D over Q. Let K = Q(√D), embedded in R, and ζ = X + Y√D. Then N_{K/Q}(ζ) = 1, ζ⁻¹ = X − Y√D, and every regular function on T_D is a Laurent polynomial in ζ with coefficients in K. In particular q(ζ) = Σ_{|i|≤e} c_i ζ^i. By bounded denominators, Mζ and Mζ⁻¹ lie in the ring of integers O_K. So for every prime 𝔭, |v_𝔭(ζ)| ≤ v_𝔭(M), and the fractional ideal (ζ) runs over a finite set {𝔞₁, …, 𝔞_J}. Fix a generator ζ_j of each principal 𝔞_j. Then ζ ∈ ζ_j·O_K^×, and the norm condition puts ζ in a coset ζ_j u_j·⟨−1, ε⟩, where ε > 1 generates the norm-one units modulo ±1 (Dirichlet; real quadratic, rank 1). So the relevant ζ are ±ζ'_j ε^k, k ∈ Z, for finitely many fixed ζ'_j.

Along one such coset, f(k) = q(±ζ'_j ε^k) = Σ_i b_i ε^{ik}, with b_i ∈ K fixed and not all b_i (i ≠ 0) zero, because q is nonconstant.

Claim: an integer value |f(k)| ≤ 2^n at an integral point forces |k| ≤ C(n + 1) for a constant C. Take k → +∞. If some b_i ≠ 0 with i > 0, then |f(k)| ≥ c·ε^{k} eventually, which gives the bound. If not, f(k) → b₀ while f(k) − b₀ is a nonzero sum of decaying exponentials, hence nonzero for all large k. Integers cannot converge without becoming eventually constant, so only finitely many k > 0 give integral points at all. The direction k → −∞ is symmetric.

So the algorithm tries the O(n) values of k, each sign and each j. It computes ζ = ±ζ'_j ε^k exactly in K (O(n)-bit rational coordinates), evaluates all p_i, and tests integrality and q = x. That takes polynomial time.

S_U is the union of finitely many such sets and a finite set, so S_U ∈ P. ∎

## 2. Consequences

**Corollary 2 (unconditional).** Every Diophantine representation of a set not in P has an essential total space of dimension ≥ 2. This applies in particular to every representation of an undecidable r.e. set, such as the halting set (Davis–Putnam–Robinson–Matiyasevich), and of every EXP-complete set, which is not in P by the time hierarchy theorem.

**Corollary 3 (PROVED from announced LangVojtaGenerated).** If S_U ∉ P, then E_U has a component Y of dimension ≥ 2 that is geometrically irreducible, has Zariski-dense integral points, is not of log general type, and is weakly special (companion package *EssentialFibresUnderLangVojta*, Theorems 3–4). For m = 2 (two unknowns), Y is a component of the surface X_U itself. Hence:

> *If every geometrically irreducible 2-dimensional component of X_U ⊆ A³ is of log general type, then S_U ∈ P.*

**Corollary 4 (CONDITIONAL on P ≠ NP, which is open).** Every Diophantine representation of an NP-complete set has an essential total space of dimension ≥ 2, carrying a weakly special, non-log-general-type component of dimension ≥ 2 with dense integral points (the last part uses the announced LangVojtaGenerated).

**Reading.** This is the one place in the run where geometry of an essential object does constrain complexity. The constraint is on the *dimension* of the essential total space and is one-sided: dimension ≤ 1 forces P. It says nothing in the other direction. Dimension 2 already contains A² (x = f(a, b), value sets of binary polynomials) and Pell-type surfaces. The threshold between "in P" and "possibly NP-hard" for fixed-shape families is the subject of other work. In particular, whether some 2-dimensional essential total space can carry an NP-complete set is OPEN.

## 3. Status

| # | Statement | Status |
|---|---|---|
| 1 | dim E_U ≤ 1 ⟹ S_U ∈ P (non-uniform) | PROVED (uses Siegel, KNOWN) |
| 2 | sets not in P (undecidable, EXP-complete) need dim E_U ≥ 2 in every representation | PROVED |
| 3 | S_U ∉ P ⟹ a ≥2-dimensional weakly special non-log-general-type component with dense integral points; two unknowns: all surface components log general type ⟹ S_U ∈ P | PROVED from announced LangVojtaGenerated |
| 4 | NP-complete sets need dim E_U ≥ 2 | CONDITIONAL on P ≠ NP |
| – | some representation of an NP-complete set has dim E_U = 2 | OPEN |

Weakest step: case (β) of Theorem 1, the reduction of the integral points of a norm-one torus to finitely many unit cosets through bounded denominators. The argument is short and was checked once adversarially. The precise form of Siegel's theorem over Z (types (α), (β) only) is cited rather than reproved.

Prior art: Siegel's theorem and the classification of curves with infinitely many integral points are classical. A statement that Diophantine sets with one-dimensional essential total space are in P was not found in the literature.
