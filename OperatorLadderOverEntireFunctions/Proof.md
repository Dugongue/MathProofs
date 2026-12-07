# Proofs

## 0. Setting

O = O(C) is the ring of entire functions of one variable z. The base language is L = {0, 1, +, ·, z}; coefficients are integers, and a finite number of named algebraic numbers are allowed where stated. For an extra symbol X (a unary operator, a named function, a predicate) we consider the structure (O, L ∪ {X}) and its existential theory, i.e. Hilbert's tenth problem for O with X. "Undecidable" means: there is no algorithm deciding which existential sentences hold. "Equivalent to plain O(C)" means: there are computable translations of existential sentences in both directions preserving truth. Whether plain O(C) is decidable is open.

A set S ⊆ O^m is *Diophantine* (in a given structure) if it is defined by an existential formula. Diophantine sets are closed under finite unions, intersections and projections (O is a domain, so A = 0 ∨ B = 0 iff AB = 0).

## 1. Diophantine sets of plain O(C)

**Lemma 1.1.** In (O, L) the following are Diophantine:

1. the constants K = C: c ∈ K iff c(c − 1)(cu − 1) = 0 and c(c − 1)((c − 1)v − 1) = 0 for some u, v;
2. nonzero constants: r ∈ K and rs = 1 for some s;
3. f ≠ 0: there are c, r ∈ K, r ≠ 0, and q with f = (z − c)q + r;
4. the value relation V(f, c, r) :⇔ c, r ∈ K and f(c) = r: (z − c) divides f − r;
5. the derivative-at-a-point relation f'(c) = r: f − f(c) = (z − c)q and q(c) = r;
6. ord_c(f) ≥ m for fixed m: (z − c)^m divides f.

*Proof.* (1) If c ∉ {0, 1}, the equations force c and c − 1 to be units, so c omits 0 and 1 and is constant by Picard's little theorem; conversely nonzero constants other than 1 are units with c − 1 a unit. (3) If f ≠ 0 pick c with f(c) ≠ 0, r = f(c), q = (f − r)/(z − c), which is entire. Conversely f(c) = r ≠ 0. (4)–(6) are division by (z − c) in O. ∎

**Lemma 1.2 (from a monomial family to N).** Suppose, in some expansion of (O, L), the set M is Diophantine and {z^n : n ∈ N} ⊆ M ⊆ {c z^n : c ∈ C, n ∈ N} ∪ {0}. Then N ⊂ K is Diophantine:

 N = {n ∈ K : ∃f ∈ M ∃q, s (f − 1 = (z − 1)q ∧ q − n = (z − 1)s)}.

Consequently the existential theory of the expansion is undecidable.

*Proof.* If n ∈ N take f = z^n and q = 1 + z + … + z^{n−1}; then q(1) = n. Conversely f(1) = 1 forces f = z^m for some m ∈ N, then q = 1 + … + z^{m−1} and n = q(1) = m. For the consequence: a polynomial P ∈ Z[t₁, …, t_m] has a zero in N^m iff the sentence ∃n₁ … n_m (∧ n_i ∈ N ∧ P(n) = 0) holds, the n_i being constants; by Davis–Putnam–Robinson–Matiyasevich this is undecidable. ∎

The normalisation at the point 1 is what fails in the formal power series ring C[[z]], where z − 1 is a unit; see Remark 3.9.

## 2. Rungs equivalent to plain O(C)

**Proposition 2.1.** Each of the following additions gives a structure equivalent to plain O(C):
(a) a predicate for the constants; (b) for an algebraic number c, the unary function f ↦ f(c), or f ↦ f^{(j)}(c) for fixed j; (c) the ternary value relation "c and r are constants and f(c) = r"; (d) predicates ord_c f ≥ m; (e) for a primitive m-th root of unity ω, the rotation R_ω f(z) = f(ωz).

*Proof.* (a)–(d): the graphs are Diophantine in plain O by Lemma 1.1 (higher derivatives at a point: f^{(j)}(c) = j!·q_j(c) where f − Σ_{i<j} (f^{(i)}(c)/i!)(z − c)^i = (z − c)^j q_j). Replacing each occurrence of the symbol by its Diophantine graph translates existential formulas into existential formulas of L, and conversely L is a sublanguage.

(e) Every f ∈ O has a unique decomposition f = Σ_{j<m} z^j f_j(z^m) with f_j entire (split the power series by exponent mod m; each part has infinite radius of convergence). So O ≅ O_w[t]/(t^m − w), where O_w is the ring of entire functions of w and z ↦ t, w = z^m, and R_ω acts by f_j ↦ ω^j f_j. An existential sentence about (O, z, R_ω) becomes, coordinatewise, an existential sentence about (O_w, w) with m times as many variables and ω as a named algebraic constant (ω is definable up to Galois conjugacy by its minimal polynomial, and the translation is uniform in the choice). Conversely (O_w, w) is the Diophantine subring {f : R_ω f = f} of (O, z, R_ω), with w = z^m. ∎

## 3. Undecidable rungs

**Theorem 3.1 (derivative).** (O, L ∪ {D}), D = d/dz, has undecidable existential theory. So do (O, L ∪ {θ}) with θ = z d/dz, and (O, {0, 1, +, ·, D}) without the constant z.

*Proof.* With z and D (or θ = zD): M = {f : ∃n (n ∈ K ∧ z f' = n f)}. If z f' = n f, writing f = Σ a_j z^j gives (j − n)a_j = 0 for all j, so f = a z^n with n ∈ N, or f = 0. So M satisfies Lemma 1.2. (With θ: ker θ = C is also directly the set of constants.)

Without z: let x satisfy Dx = 1, so x = z + b for a constant b. Constants are ker D. Put

 N = {n : Dn = 0 ∧ ∃x, f, q, s (Dx = 1 ∧ x Df = n f ∧ f − 1 = (x − 1)q ∧ q − n = (x − 1)s)}.

In the coordinate u = z + b the same power series argument (expansion at u = 0) gives f = a u^m, the condition at u = 1 gives a = 1, and q = (u^m − 1)/(u − 1) has value m at u = 1. Conversely x = z, f = z^n work. ∎

**Corollary 3.2.** For any nonzero g ∈ Z[z] (or named g ∈ Q̄[z]), adding the derivation δ = g·d/dz gives an undecidable structure: h = Df iff g h = δf.

**Theorem 3.3 (dilation).** Let a be a named algebraic number, a ≠ 0, not a root of unity, and S_a f(z) = f(az). Then (O, L ∪ {S_a}) is undecidable.

*Proof.* M = {f : ∃μ (μ ∈ K ∧ S_a f = μ f)}. With f = Σ a_j z^j, S_a f = μ f means a_j(a^j − μ) = 0. Since a is not a root of unity, j ↦ a^j is injective, so at most one a_j is nonzero: f = c z^j. And z^n ∈ M with μ = a^n. Apply Lemma 1.2. (Also Fix(S_a) = C directly.) ∎

Contrast with Proposition 2.1(e): dilation by a root of unity is equivalent to plain O(C), dilation by any other algebraic number is undecidable.

**Theorem 3.4 (composition with a monomial).** For d ≥ 2 let C_d f = f(z^d). Then (O, L ∪ {C_d}) is undecidable. More generally the same holds for C_P f = f∘P whenever P = A⁻¹∘(w ↦ w^d)∘A with A(z) = αz + β affine, α, β named algebraic numbers, α ≠ 0.

*Proof.* Let M = {f : C_d f = f^d}. Clearly z^k ∈ M. Let f ∈ M be nonzero, f = z^k u with u(0) ≠ 0. Then z^{dk}u(z^d) = z^{dk}u(z)^d, so u(z^d) = u(z)^d. At 0, u(0)^{d−1} = 1; put u = u(0)(1 + v) with v(0) = 0. If v ≠ 0 with lowest term b z^m (b ≠ 0, m ≥ 1), then (1 + v)(z^d) = 1 + b z^{dm} + … while (1 + v)^d = 1 + d b z^m + …, and dm > m forces d b = 0, a contradiction. So f = ζ z^k with ζ^{d−1} = 1, and M ⊆ {c z^k} ∪ {0}. Apply Lemma 1.2 (the normalisation f(1) = 1 selects ζ = 1).

For conjugated P, g = f∘A⁻¹ satisfies g(w^d) = g(w)^d, so the nonzero solutions are ζ A^k. Normalise at z₀ = A⁻¹(1): f(z₀) = 1 forces f = A^k; then f − 1 = (z − z₀)q with q(z₀) = (A^k)'(z₀) = kα, so k = q(z₀)/α is Diophantine. ∎

**Remark 3.5 (why the monomial case).** If P is a polynomial of degree d ≥ 2 not affinely conjugate to w^d, the equation f∘P = f^d has only constant entire solutions: the zero set of a solution is completely invariant (P⁻¹(Z_f) = Z_f), a nonempty discrete completely invariant set would be finite and hence exceptional, which happens only in the monomial case; so f = e^h with h∘P = d·h + κ, and h + κ/(d − 1) vanishes at every periodic point of P, which accumulate on the Julia set, so h is constant. The rung "composition with a general polynomial" is therefore open here (see §4).

**Theorem 3.6 (named functions with arithmetic zero sets).** Each of the following named entire functions makes O undecidable:
(a) s = sin(πz), or c = cos(πz), or e^{2πi h(z)} for nonconstant h ∈ Q̄[z] (h named);
(b) g = 1/Γ(z).

*Proof.* (a) Z = {c ∈ K : (z − c) | s}. For E = e^{2πi h}: F = {c ∈ K : (z − c) | (E − 1)} = h⁻¹(Z), and {h(c) : c ∈ F} = Z because h : C → C is surjective; cos(πz) has zeros 1/2 + Z. (b) The zeros of 1/Γ are 0, −1, −2, …, all simple: N = {−c : c ∈ K, (z − c) | g}. In each case Z or N is Diophantine and DPRM applies as in Lemma 1.2. ∎

**Remark 3.7 (the case e^z).** With E = e^z named one gets 2πiZ = {c ∈ K : (z − c) | (E − 1)} and, by Lemma 1.1(4), the graph of exp on C. To transfer multiplication one needs a generator ±2πi of 2πiZ. Using any nonzero τ = 2πim ∈ 2πiZ instead gives the set (1/m)Z, and quantifying over τ turns integer solvability into rational solvability, which is Hilbert's tenth problem over Q (open). Whether ±2πi (equivalently Z) is existentially definable in (O, z, e^z) is left open.

**Proposition 3.8 (predicates for subrings).** Adding a unary predicate for the subring C[z] makes O undecidable (Denef: H10 over C[z] with the constant z is undecidable). Adding a predicate for the subring O_ρ of entire functions of order at most ρ makes O undecidable for every ρ ≥ 0, by Pasten's theorem that H10 over O_ρ has a negative answer (arXiv 2406.12791), assuming that theorem is stated for the language L with the constant z (we read only the abstract and did not check the language). Adding a predicate for the ring of exponential polynomials of finite order likewise inherits the negative answer of Chompitaki, Garcia-Fritz, Pasten, Pheidas and Vidaux (arXiv 2004.00612). In each case relativise all quantifiers to the predicate.

**Remark 3.9 (local versus global).** Denef and Lipshitz (Math. Ann. 267, 1984) give an algorithm deciding whether a system of algebraic ordinary differential equations with polynomial coefficients has a formal power series solution; this is the positive existential theory of (C[[z]], z, D). There, Lemma 1.2 has no analogue: z − 1 is a unit in C[[z]], so the certificate "f(1) = 1" does not exist; for every constant n the equation z f' = n f has the solution f = 0, and the obvious certificate of nonvanishing, fg = 1, forces f(0) ≠ 0 and hence n = 0; the Denef–Lipshitz algorithm shows that no system of equations does better. Over O the point 1 is a genuine point, and the eigenvalue mechanism becomes available. Denef and Lipshitz also prove undecidability of the existence of nonzero or of convergent solutions for such systems; Theorem 3.1 is the entire-function counterpart of that phenomenon.

## 4. Open rungs

**4.1 The shift σf(z) = f(z + 1).** Fix(σ) is the Diophantine subring P of 1-periodic entire functions, isomorphic to O(C*) via w = e^{2πiz}. Every eigenvalue certificate tried fails because P acts as a large field of "constants". Example: the analogue of z f' = n f is (z + 1 − λ) f(z + 1) = (z + 1) f(z). For λ ∈ N it has the polynomial solution f = z(z − 1)…(z − λ + 1). For every other λ it also has nonzero entire solutions f = Γ(z + 1)p(z)/Γ(z + 1 − λ) with p ∈ P vanishing on Z (for instance p = sin(πz)), so the eigenvalue set is all of C. More generally, values of P-multiples at points of different Z-orbits are independent (periodic interpolation), so a certificate linking a constant c to the orbit of 0 cannot be produced by these equations. Whether (O, z, σ) is undecidable, or equivalent to plain O(C), is open.

**4.2 Composition with a non-monomial polynomial**, e.g. P = z² + 1 (Remark 3.5): the obvious equations f∘P = f^d and f∘P = μ f have only constant solutions. Equations f∘P = P∘f lead to polynomials commuting with P (Julia, Ritt); extracting the iteration count from these needs more than evaluation at fixed points (which gives only powers ρ^n of a multiplier). Open.

**4.3 Named e^z** (Remark 3.7) and named transcendental functions whose zero sets have no arithmetic structure: open.

**4.4 Binary composition** (f, g) ↦ f∘g as an operation is above the line: it contains C_d of Theorem 3.4 (compose with the named element z^d).
