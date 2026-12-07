# Proofs

## 0. Setting

R is C^∞(C) or C^ω(C) (complex-valued smooth, resp. real-analytic, functions on the plane), ∂̄ = ∂/∂z̄ = ½(∂_x + i∂_y), base language L = {0, 1, +, ·, z}. Units of R are the nowhere-vanishing functions. In (R, L ∪ {∂̄}):

- O(C) = ker ∂̄ is a Diophantine subring (Cauchy–Riemann);
- the constants K are Diophantine: K = {0, 1} ∪ {c : ∂̄c = 0 ∧ c, c − 1 units} (Picard);
- every w with ∂̄w = 1 has the form w = z̄ + h with h ∈ O(C) (since ∂̄(w − z̄) = 0). Write W = {w : ∂̄w = 1} = z̄ + O(C).

An earlier package (WirtingerDerivativesOverSmoothFunctionRings) proved that (R, L ∪ {∂̄}) interprets H10 over O(C) and left its decidability open, noting that the eigenvalue equation w∂̄f = λf fails for w = z̄ − z + 1, which has no zero. Here we show that this is the only failure mode: any element of W with one nondegenerate zero works.

**Definition.** w = z̄ + h ∈ W has a *nondegenerate zero* at p if w(p) = 0 and |h'(p)| ≠ 1. (The real Jacobian of w at p is |h'(p)|² − 1, so this says w is a local diffeomorphism at p; |h'(p)| < 1 gives local index −1, |h'(p)| > 1 index +1.)

## 1. Zero sets

**Lemma 1.1.** For w = z̄ + h ∈ W, the zero set Z(w) is discrete unless h(z) = −az − b with |a| = 1 (then Z(w) is empty or a line). In particular, if w has a nondegenerate zero, Z(w) is discrete and closed, and C ∖ Z(w) is connected.

*Proof.* Z(w) is a real-analytic subset of R². If it is not discrete it contains a real-analytic arc γ (a set of dimension ≤ 0 is discrete; a set of dimension ≥ 1 contains arcs of regular points; dimension 2 would make z̄ = −h(z) on an open set, impossible since z̄ is not holomorphic). On γ, z̄ = S(z) with S = −h entire. Conjugating, z = S*(z̄) on γ, where S*(u) = \overline{S(ū)} is entire. Hence S*(S(z)) = z on γ and so on C by the identity theorem. Then S is an injective entire function, hence affine, S(z) = az + b, and S*∘S = id gives |a|² = 1 (and āb + b̄ = 0). If w has a nondegenerate zero p then |h'(p)| ≠ 1, so h is not of this form. A closed discrete subset of the plane does not disconnect it. ∎

## 2. Eigenvalues at a nondegenerate zero

**Lemma 2.1.** Let w ∈ W have a nondegenerate zero at p, λ ∈ C, and f ∈ C^∞(C) with w∂̄f = λf on C. If f is not identically zero on any punctured neighbourhood of p, then λ ∈ N.

*Proof.* Put ζ = z − p, a = h'(p). Then w = (ζ̄ + aζ) + w₂ with w₂ = O(|ζ|²) (w(p) = 0, ∂̄w = 1, ∂w = h').

Step 1 (f is not flat at p). Choose a nonvanishing smooth φ on a punctured disc D* = {0 < |ζ| < r} with w∂̄φ = λφ and |φ| ≥ c|ζ|^M on D*:
- if |a| < 1: φ = (wζ)^λ := exp(λ log(wζ)). Here wζ = |ζ|²(1 + aζ/ζ̄ + O(|ζ|)), and |aζ/ζ̄| = |a| < 1, so for small r the factor in brackets stays in a disc around 1 not containing 0; hence log(wζ) is single-valued on D*. Since ∂̄(wζ) = ζ, ∂̄φ = λφζ/(wζ) = λφ/w.
- if |a| > 1: φ = (w/ζ)^λ. Here w/ζ = a + ζ̄/ζ + O(|ζ|), which stays in a disc around a of radius < |a|, so the logarithm is single-valued; ∂̄(w/ζ) = 1/ζ, so ∂̄φ = λφ/w.
In both cases |φ| is bounded below by a power of |ζ| (the argument of the logarithm is bounded). Then G = f/φ satisfies ∂̄G = (λf/w − λf/w)/φ = 0 on D*, so G is holomorphic on D*, G = Σ_{m ∈ Z} g_m ζ^m. If f were flat at p, |G| ≤ C_N |ζ|^{N−M} for every N, and Cauchy's estimate on circles |ζ| = ρ → 0 gives g_m = 0 for all m, so f ≡ 0 on D*, against the hypothesis.

Step 2 (leading term). Let F_d ≠ 0 be the lowest-degree nonzero homogeneous term of the Taylor series of f at p (a polynomial in ζ, ζ̄ of degree d). Taking Taylor series commutes with products and with ∂̄. The degree-d part of w∂̄f is (ζ̄ + aζ)∂̄F_d (w has no constant term and ∂̄f has no terms below degree d − 1), and the degree-d part of λf is λF_d. So λ is an eigenvalue of Λ = (ζ̄ + aζ)∂_ζ̄ on homogeneous polynomials of degree d. On the basis ζ^iζ̄^j (i + j = d),
 Λ(ζ^iζ̄^j) = j ζ^iζ̄^j + a j ζ^{i+1}ζ̄^{j−1},
which is triangular with respect to j with diagonal entries j. Hence λ ∈ {0, 1, …, d} ⊆ N. ∎

**Lemma 2.2 (unique continuation).** Let w ∈ W have a nondegenerate zero, and f ∈ C^∞(C) with w∂̄f = λf. If f(q) ≠ 0 for some q, then f is not identically zero on any nonempty open subset of Ω = C ∖ Z(w).

*Proof.* Near any point x ∈ Ω there is a nonvanishing local solution φ_x = exp(λU) with ∂̄U = 1/w locally, and f/φ_x is holomorphic near x. So the set A of points of Ω near which f ≡ 0 is open, and so is Ω ∖ A: if f ≢ 0 near x, then f/φ_x is a nonzero holomorphic function on a connected neighbourhood, whose zeros are isolated, so no point of that neighbourhood lies in A. Ω is connected (Lemma 1.1). If q ∈ Ω, f(q) ≠ 0 shows A ≠ Ω, so A = ∅. If q ∈ Z(w), f ≠ 0 near q by continuity, and points of Ω near q show A ≠ Ω. ∎

## 3. The relative theorem

**Theorem 3.1.** Let w₀ ∈ W have a nondegenerate zero p. Name w₀ by a constant symbol. Then the existential theory of (R, L ∪ {∂̄, w₀}) is undecidable, for R = C^∞(C) and R = C^ω(C) (for C^ω assume w₀ real-analytic, i.e. h entire, which is automatic).

Explicitly, choose a nonzero algebraic c₀ in the image w₀(C) (w₀ is a local diffeomorphism at p, so its image contains a disc around 0; c₀ = 1/m for large m works). Then

 N = {λ ∈ K : ∃f, q (w₀∂̄f = λf ∧ f − 1 = (w₀ − c₀)q)}.

*Proof.* If λ = n ∈ N, f = (w₀/c₀)^n and q = (1/c₀)Σ_{j<n} (w₀/c₀)^j satisfy both equations (∂̄(w₀^n) = n w₀^{n−1}), and are real-analytic.
Conversely let f, q be witnesses. At a point p' with w₀(p') = c₀ we get f(p') = 1. By Lemma 2.2, f is not identically zero on any punctured neighbourhood of p (such a neighbourhood meets Ω in a nonempty open set). By Lemma 2.1, λ ∈ N. K is Diophantine, so N is Diophantine, and DPRM gives undecidability. ∎

**Examples.** w₀ = z̄ (zero at 0, h = 0); w₀ = z̄ + z² (h'(0) = 0); w₀ = z̄ + 2z (h'(0) = 2, index +1); w₀ = z̄ + h for any entire h with h(0) = 0 and |h'(0)| ≠ 1. The killed example z̄ − z + 1 has no zero, and z̄ − z has a line of degenerate zeros.

**Corollary 3.2 (uniform version).** Suppose there is an existential formula φ(w) of (R, L ∪ {∂̄}) such that φ(w) holds for at least one w, and every w satisfying φ lies in W, has a nondegenerate zero, and w − 1 has a zero. Then (R, L ∪ {∂̄}) is undecidable: N = {λ ∈ K : ∃w, f, q (φ(w) ∧ w∂̄f = λf ∧ f − 1 = (w − 1)q)}.

(The extra requirement that w − 1 has a zero is needed because the normalisation must use a constant fixed in advance: if w − 1 were a unit, f = 0 and q = −1/(w − 1) would satisfy the equations for every λ.)

## 4. Where the unconditional question stands

**Reduction 4.1.** (R, L ∪ {∂̄}) is undecidable if z̄ is Diophantine in it (z̄ has a nondegenerate zero at 0 and z̄ − 1 vanishes at 1, so Corollary 3.2 applies with φ(w) :⇔ w = z̄), or more generally if some nonempty Diophantine set of elements of W, each with a nondegenerate zero and each taking the value 1, exists.

A weaker natural target is the maximal ideal m₀ of functions vanishing at 0: with m₀ and m₁ one could require w(0) = 0 and w(1) = 1, but the nondegeneracy |h'(0)| ≠ 1 is still not expressed, so m₀ is not known to suffice.

**Obstruction 4.2 (monotonicity).** Every existential condition we tried that is satisfied by z̄ is also satisfied by some zero-free w ∈ W. The reason is structural: a zero-free w is a unit, so every divisibility by w or by w − c that z̄ satisfies, a zero-free w satisfies a fortiori, and on a zero-free w the eigenvalue equation has solutions for every λ (f = exp(λU), ∂̄U = 1/w), so the solution sets only grow. A proof of undecidability along these lines needs an existential condition that a unit in W cannot satisfy; equivalently, an existential way to force a zero. We did not find one and did not prove that none exists.

**Remark 4.3 (automorphisms do not decide it).** The map Φ(f)(x) = conj(f(conj x)) is a ring automorphism of R fixing z and z̄ and commuting with ∂̄. We know no automorphism of (R, z, ∂̄) moving z̄, so the definability question for z̄ is not settled by an automorphism argument either way.
