# Uniformization flips decidability of special points: definitions and proofs

Status: written proof, not independently audited.

## 0. Conventions

All structures expand the complex field (ℂ, +, ·, 0, 1). An *existential sentence* is ∃x̄ φ(x̄) with φ a finite Boolean combination of atomic formulas in which negation is applied only to atoms. A *positive-existential* (∃⁺) sentence uses no negated predicate atoms (field inequations x ≠ y are allowed, since x ≠ y ⇔ ∃z (x − y)z = 1). For a set P ⊆ ℂⁿ, ∃Th(ℂ, P) and ∃⁺Th(ℂ, P) denote the sets of true existential and positive-existential sentences of (ℂ, +, ·, P) with constants for elements of ℚ̄ (given by minimal polynomial and an isolating disc).

IQ denotes the set of imaginary quadratic numbers (complex numbers of degree exactly 2 over ℚ that are not real), and IQ⁺ = IQ ∩ 𝔥, where 𝔥 is the upper half-plane.

H10(ℚ) is undecidable: ℤ is Diophantine in ℚ (proved in Bhargava–Burungale, arXiv 2611.16130), so Matiyasevich's theorem transfers. H10(ℤ) is undecidable (Matiyasevich).

**Lemma 0.1 (c.e. upper bound).** If P ⊆ ℚ̄ⁿ is a computably enumerable set of algebraic points, then ∃⁺Th(ℂ, P) is c.e.

*Proof.* In disjunctive normal form each disjunct is ∃x̄ ∃ȳ (⋀ P(t_k) ∧ ψ) with ψ a field formula and t_k terms. Replace each atom P(t_k) by a fresh tuple u_k ∈ P with u_k = t_k. Enumerate tuples (u_k) of points of P; for fixed algebraic u the rest is an ∃-sentence of ACF₀ with ℚ̄-constants, decidable by quantifier elimination. ∎

(Sentences with negated P-atoms are only used in Theorem 3(b), where we claim undecidability, a lower bound.)

## 1. The rational trap lemma

**Theorem 1.**
(a) ℚ = { x ∈ ℂ : x + i ∈ IQ⁺ and x + √−2 ∈ IQ⁺ }.
(b) ℚ = { x ∈ ℂ : x + i ∈ IQ, x + √−2 ∈ IQ and x + 2i ∈ IQ }.
(c) Consequently ℚ is positive-existentially definable in (ℂ, +, ·, IQ) and in (ℂ, +, ·, IQ⁺) with the constants i and √−2. Hence ∃⁺Th(ℂ, IQ) and ∃⁺Th(ℂ, IQ⁺) are many-one equivalent to H10(ℚ). They are Σ⁰₁-complete.

*Proof.* Let x satisfy the conditions in (b) (the conditions in (a) imply the first two of them). Put α = x + i, β = x + √−2, K₁ = ℚ(α), K₂ = ℚ(β). Both are imaginary quadratic fields. Put δ = β − α = √−2 − i. Then δ² = −2 − 1 − 2i√−2 = −3 + 2√2, which lies in ℚ(√2) ∖ ℚ and is negative. So δ ∉ ℚ(√2), and [ℚ(δ) : ℚ] = 4. Since δ = i(√2 − 1), ℚ(δ) = ℚ(i, √2).

If K₁ = K₂, then δ ∈ K₁ has degree ≤ 2, a contradiction. So K₁ ≠ K₂ and δ ∈ K₁K₂, which has degree 4. Hence K₁K₂ = ℚ(δ) = ℚ(i, √2), and K₁, K₂ are two distinct imaginary quadratic subfields of ℚ(i, √2). The quadratic subfields are ℚ(i), ℚ(√−2) and ℚ(√2), so {K₁, K₂} = {ℚ(i), ℚ(√−2)}.

Case 1: K₁ = ℚ(i), K₂ = ℚ(√−2). Then x = α − i ∈ ℚ(i) and x = β − √−2 ∈ ℚ(√−2). So x ∈ ℚ(i) ∩ ℚ(√−2) = ℚ.

Case 2: K₁ = ℚ(√−2), K₂ = ℚ(i). Write α = a + b√−2 and β = c + di with a, b, c, d ∈ ℚ. From α − i = β − √−2 we get a + b√−2 − i = c + di − √−2. Since 1, i, √−2 are ℚ-linearly independent, a = c, b = −1 and d = −1. So x = a − i − √−2 and α = a − √−2. In situation (a), Im α = −√2 < 0, so α ∉ IQ⁺, a contradiction. In situation (b), x + 2i = a + (i − √−2), and (i − √−2)² = −1 − 2 − 2i√−2 = −3 + 2√2. As before, i − √−2 has degree 4, so x + 2i ∉ IQ, a contradiction.

Conversely, for x ∈ ℚ the numbers x + i and x + 2i lie in ℚ(i) ∖ ℝ, and x + √−2 lies in ℚ(√−2) ∖ ℝ, each with positive imaginary part. This proves (a) and (b).

(c) Replace each rational-variable occurrence in a Diophantine equation over ℚ by a variable x constrained by the formula of (a) or (b). This gives a many-one reduction H10(ℚ) ≤ ∃⁺Th. The reverse reduction and membership in Σ⁰₁ come from Lemma 0.1, because IQ and IQ⁺ are c.e. sets of algebraic numbers. H10(ℚ) is Σ⁰₁-complete by Bhargava–Burungale. ∎

**Remark 1.1 (no constants needed).** In (b), replace i and √−2 by existentially quantified y, z with y² = −1 and z² = −2. The argument is unchanged for every choice of signs, because (z − y)² and (y − z)² equal −3 ∓ 2√2 up to sign choices of yz = ±√2, which is still irrational. So ℚ is ∃⁺-definable over ∅ in (ℂ, +, ·, IQ).

## 2. Shimura uniformizations: upstairs special sets

For a Hermitian symmetric domain X in fixed algebraic coordinates (an open subset of an affine chart of its compact dual, defined over ℚ̄), the *upstairs special set* X^sp ⊆ X is the set of special (CM) points of the Shimura datum. The *downstairs special set* is its image in the quotient Γ∖X, a quasi-projective variety over ℚ̄ in a fixed embedding.

A *modular slice* is a nonconstant map s: U → X^∨ given by polynomials with ℚ̄-coefficients on an open U ⊆ ℂ, such that { τ ∈ U : s(τ) ∈ X^sp } is IQ or IQ⁺.

**Theorem 2.** Each of the following has a modular slice. Hence, by Theorem 1, ∃⁺Th(ℂ, X^sp) ≡ H10(ℚ), which is Σ⁰₁-complete.
1. 𝔥ⁿ (upstairs for Y(1)ⁿ), with s(τ) = (τ, i, …, i). The image is IQ⁺.
2. Hilbert modular 𝔥^d for a totally real F of degree d, with s(τ) = (τ, …, τ). The image is IQ⁺.
3. Siegel space 𝔥_g ⊂ Sym_g(ℂ), with s(τ) = τ·I_g. The image is IQ⁺.
4. Orthogonal type IV domains D_V ⊂ P(V_ℂ) for every even ℚ-quadratic space V of signature (2, n) containing a subspace W ≅ U ⊕ ⟨2m⟩ (U the hyperbolic plane), with s(τ) = e − mτ²f + τg in the notation below. The image is IQ. This includes the period domains of quasi-polarized K3 surfaces of every degree and, through their lattices, those of K3^[t]-type hyperkähler manifolds and of cubic fourfolds.

*Proof.*
(1) A point (τ₁, …, τₙ) ∈ 𝔥ⁿ is special iff every τ_k is imaginary quadratic. So s(τ) is special iff τ ∈ IQ⁺.

(2) The point (τ, …, τ) corresponds to the abelian variety E_τ ⊗ O_F, which is isogenous to E_τ^d. It has CM iff E_τ has CM, iff τ ∈ IQ⁺. Directly: the Hilbert modular datum restricts along the diagonal to the modular-curve datum, and a point of a Shimura subdatum is special in the subdatum iff it is special in the ambient datum, since the Mumford–Tate group is the same subgroup.

(3) τI_g is the period matrix of E_τ^g with its product principal polarization. An abelian variety isogenous to E^g has CM iff E has CM. So s(τ) is special iff τ ∈ IQ⁺. For τ ∉ 𝔥, τI_g ∉ 𝔥_g.

(4) Let e, f, g be a basis of W with e² = f² = 0, e·f = 1, g² = 2m, extended by a basis of W^⊥, which is negative definite. Put ω(τ) = e − mτ²f + τg. Then ω·ω = 2·1·(−mτ²) + 2mτ² = 0. Further, ω·ω̄ = −mτ̄² − mτ² + 2m|τ|² = −m(τ − τ̄)² = 4m (Im τ)². This is > 0 iff τ ∉ ℝ, so [ω(τ)] ∈ D_V iff τ ∉ ℝ.

For such τ, the Hodge structure on V has V^{2,0} = ℂω. Its transcendental part T is the smallest rational subspace whose complexification contains ω. Since ω ∈ W_ℂ and W^⊥ ⊥ ω, we have T ⊆ W, so rank T ∈ {2, 3}.
- If rank T = 3, then T = W. The Mumford–Tate group is then the special orthogonal group of the rank-3 transcendental Hodge structure. It is not a torus, since a CM field acting on T would have degree dividing 3 and being CM would have even degree. So the point is not special.
- If rank T = 2, then T is a positive-definite rank-2 rational Hodge structure of K3 type. Its Mumford–Tate group is SO(T), a 1-dimensional torus, so the point is special.

Now rank T = 2 iff some nonzero rational v = xe + yf + zg ∈ W satisfies v·ω(τ) = 0, that is, −mxτ² + y + 2mzτ = 0. If x ≠ 0, then τ is a root of a rational quadratic, and being non-real, τ ∈ IQ. If x = 0, then y + 2mzτ = 0 with τ non-real forces y = z = 0, so v = 0. Conversely, every τ ∈ IQ satisfies such a quadratic with x ≠ 0. So s(τ) is special iff τ ∈ IQ.

For the K3 period domain of degree 2d, V = h^⊥ = U² ⊕ E₈(−1)² ⊕ ⟨−2d⟩. Take the first U and the vector e′ + f′ of square 2 from the second U. This gives W ≅ U ⊕ ⟨2⟩ with m = 1. The lattices of K3^[t]-type and of cubic fourfolds also contain U ⊕ U as an orthogonal summand of the primitive part, so the same construction applies. ∎

**Remark 2.1.** In every case the reason is the same. The upstairs special set is stable under the rational unipotent group U(ℚ) of a ℚ-rational boundary component, which acts by translations (τ ↦ τ + r, r ∈ ℚ, in (1)–(3)). Two translated copies of the special set, taken with different CM fields, cut out ℚ. This is Theorem 1, a *rational trap*. It is the multiplicative-to-additive analogue of the discrete additive trap of DiscreteTrapLaw.

## 3. Tori

**Theorem 3.**
(a) Upstairs for μ_∞ under τ ↦ e^{2πiτ}: the preimage of μ_∞ is ℚ. So ∃⁺Th(ℂ, ℚ) = H10(ℚ) is Σ⁰₁-complete.
(b) Let γ ∈ ℚ̄^× not be a root of unity, and fix λ with e^{2πiλ} = γ. The preimage of γ^ℤ is Λ = ℤ + λℤ. Then ℤ = { x : ∃l (l ∈ Λ ∧ ¬(l² ∈ Λ) ∧ x ∈ Λ ∧ xl ∈ Λ) }. Hence ∃Th(ℂ, Λ) is undecidable (Matiyasevich; Bhargava–Burungale is not needed).

*Proof.* (a) e^{2πiτ} is a root of unity iff τ ∈ ℚ.

(b) λ is not rational, since γ is not a root of unity. By Gelfond–Schneider applied to e^{iπ·2λ} = γ, λ is not algebraic irrational. So λ is transcendental, and 1, λ, λ² are ℚ-linearly independent.

Let l = a + bλ and x = m + nλ be in Λ. Then xl = ma + (mb + na)λ + nbλ², which lies in Λ iff nb = 0. Also l² ∈ Λ iff b² = 0, that is, iff b = 0. So the formula forces b ≠ 0, hence n = 0 and x ∈ ℤ. Conversely, for x ∈ ℤ take l = λ. Multiplication and addition on ℤ are then field operations, so H10(ℤ) reduces to ∃Th(ℂ, Λ). ∎

## 4. Downstairs: decidable side

**Theorem 4 (downstairs).**
(a) The first-order theory of (ℂ, +, ·, μ_∞) is decidable (Zilber; van den Dries–Günaydın). So is ∃⁺Th, more simply via effective torsion-closure algorithms (Aliev–Smyth) and Theorem A of the companion package EffectiveAndreOortIsExistentialDecidability.
(b) The first-order theory of (ℂ, +, ·, CM), with CM the set of singular moduli, is stable and decidable. This is proved in Scanlon, arXiv 2508.17485, using Binyamini's effective André–Oort for Y(1)ⁿ. In particular the downstairs set j(IQ⁺) = CM has decidable ∃⁺-theory.
(c) For Γ = γ^ℤ, or any finitely generated Γ ⊂ ℚ̄^× of rank ≤ 2, ∃⁺Th(ℂ, Γ) is decidable. Γ ∩ V is an effectively computable finite union of cosets by the rank ≤ 2 case of effective Laurent (FixedBaseExponentialEquationsAndPellToriDecidability, Thm D, via Bombieri–Gubler 5.4.5), and the companion Theorem A applies. For all finite ranks this is CONDITIONAL on the effective Subspace Theorem announced by Alpöge et al.
(d) For A_g, for Hilbert modular varieties, and for orthogonal Shimura varieties (K3, K3^[t], cubic fourfolds), ∃⁺Th(ℂ, CM points of S) is decidable. This is CONDITIONAL on the effective André–Oort statements announced by Alpöge et al., as used in Hexagon 2612.01192 (all pure Shimura varieties), 2612.01220 (A_g) and 2612.01229 (orthogonal), through the companion Theorem A. The step relied on is the computable bound on degree and height of maximal special subvarieties.

*Proof.* (a), (b) and (d) are citations combined with the companion transfer theorem. For (c), the companion Theorem A needs only that the closure map V ↦ cl(V ∩ Γⁿ) be computable. A point x ∈ Γⁿ is written as γ^{L(k)} with k ∈ ℤ^{rn} in the generators. Each polynomial equation becomes a fixed-base exponential equation with constant coefficients and linear exponents in bases generating a group of rank ≤ 2. Thm D of the cited package computes its solution set as a finite union of cosets in ℤ^{rn}, and the closure of their image is a computable finite union of torsion-coset translates of subtori. ∎

## 5. The law

**Uniformization Flip Law.** Let π: X → S be the uniformization of a Shimura variety with a modular slice (Theorem 2), or of a torus (Theorem 3). Then:
- the upstairs special set π⁻¹(Sp) in algebraic coordinates has Σ⁰₁-complete (positive-)existential theory, via a rational trap;
- the downstairs special set Sp has decidable positive-existential theory exactly when André–Oort for S is effective (companion Theorem A). This holds unconditionally for μ_∞, rank ≤ 2 tori and Y(1)ⁿ, and conditionally on the announced inputs for A_g, Hilbert and orthogonal varieties.

The set of special points does not change; the quotient by the arithmetic group Γ ⊇ U(ℤ) alone moves the theory from Σ⁰₁-complete to decidable.

*Not-a-renaming check.* None of the instances alone implies the upstairs undecidability of IQ, of CM matrices in 𝔥_g, or of K3 CM periods. Neither Bhargava–Burungale nor Scanlon nor effective André–Oort says anything about upstairs sets. Theorem 1 is the new input, and the law combines it with the downstairs theorems.

## 6. Open problems

1. Partial quotients. ∃Th(ℂ, e^{2πi·IQ⁺}), the q-coordinates of CM points (quotient by U(ℤ) only). Its points are transcendental (Nesterenko), and the answer is presumably tied to algebraic independence of e^{π√d}.
2. Compact Shimura curves (indefinite division quaternion algebras), and Shimura data without a modular slice (anisotropic G^ad, exceptional E₆, E₇). Does the upstairs CM set still ∃-define ℚ, or a number field?
3. The graphs of j and of exp: is ∃Th(ℂ, j|𝔥) undecidable? (For exp it is Σ⁰₁-hard by Laczkovich and Kirby.)
4. The positive fragment for Λ = ℤ + λℤ: Theorem 3(b) uses one negated atom.
