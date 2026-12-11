# Proofs: a real parameter in Hilbert's tenth problem costs exactly one jump

Status: written proof, not independently audited.

## 0. Setting and notation

Let M be one of the fields ℂ, ℝ, ℚ_p. Expand it to the structure (M; +, ·, 0, 1, 𝐙, c), where 𝐙 is a unary predicate for the image of ℤ and c is a constant interpreted as a parameter α ∈ M. A *positive-existential sentence* is ∃x̄ φ, with φ a finite disjunction of finite conjunctions of atoms t = s and 𝐙(t), where t, s are terms in +, ·, 0, 1, c. Inequations t ≠ s are positive-existential in a field (∃w (t − s)w = 1), so they may be used freely.

  D_M(α) := { positive-existential sentences true in (M, 𝐙, α) }.

Unknowns come in two kinds: those constrained by 𝐙 (integer unknowns) and the rest (field unknowns). Any atom 𝐙(t) can be replaced by a new integer unknown y with y = t. So every sentence is equivalent, effectively, to one of the shape

  ∃ȳ ∈ ℤ^m ∃x̄ ∈ M^k  ψ(x̄, ȳ, c),   ψ a positive quantifier-free ring formula.   (∗)

For k ∈ ℕ let D_M^{(k)}(α) be the set of sentences of shape (∗) with at most k field unknowns that are true at α.

*Degrees of parameters.* The Turing degree of α ∈ ℝ is that of its Dedekind cut, equivalently of the binary expansion of its fractional part together with ⌊α⌋. For α ∈ ℂ it is the join of the degrees of Re α and Im α. For α ∈ ℚ_p it is the degree of its digit sequence (v(α) together with the digits). We write α′ for the Turing jump of (a fixed representative of) this degree. For irrational α the binary expansion X_α of α − ⌊α⌋ is unique, and α′ = X_α′ ⊕ ⌊α⌋ ≡_T X_α′.

*Standard tools.*
- (DPRM) Every decidable (indeed every c.e.) relation on ℕ^r is Diophantine over ℤ; the relation w = 2^N is Diophantine.
- (QE) ACF₀ (Tarski–Chevalley), RCF (Tarski) and Th(ℚ_p) in Macintyre's language {+, ·, 0, 1, P_n (n ≥ 2)} (Macintyre 1976) have effective quantifier elimination. So from ψ one computes a quantifier-free θ(ȳ, z) with ∃x̄ ψ(x̄, ȳ, z) ↔ θ(ȳ, z) in every model of the theory.
- (Powers in ℚ_p) For b = p^v u ≠ 0 with u ∈ ℤ_p^×, b is an n-th power iff n | v and u is an n-th power, and the latter depends only on u mod p^{2v_p(n)+1} (Hensel).

**Lemma 0.1 (coefficient splitting).** Let h ∈ ℤ[ȳ, z], ȳ ∈ ℤ^m, and α transcendental over ℚ (α in any field of characteristic 0). Then h(ȳ, α) = 0 iff every coefficient c_j(ȳ) of h(ȳ, z) ∈ ℤ[z] vanishes. In particular, whether h(ȳ, α) = 0 is decided from ȳ alone, independently of α.

*Proof.* h(ȳ, z) ∈ ℤ[z] and α is not a root of a nonzero integer polynomial. ∎

## 1. ℂ: the parameter is invisible

**Theorem A.** For all transcendental α, β ∈ ℂ, the full first-order theories of (ℂ, 𝐙, α) and (ℂ, 𝐙, β) coincide. In particular D_ℂ(α) is one fixed set S_ℂ for every transcendental α. S_ℂ is c.e. and 1-complete, and D_ℂ(α) is also c.e. and 1-complete for algebraic α. Hence α ↦ D_ℂ(α) has countable range and is constant on the complement of a countable set, so it is constant on every cone above a non-computable real.

*Proof.* ℂ has transcendence degree 2^{ℵ₀} over ℚ. For transcendental α, β there is a field automorphism σ of ℂ with σ(α) = β: extend ℚ(α) → ℚ(β), α ↦ β, to the algebraic closures and then across transcendence bases of ℂ over them, which have the same cardinality. Every field automorphism fixes ℤ pointwise, so σ is an isomorphism (ℂ, 𝐙, α) ≅ (ℂ, 𝐙, β). Hence the theories agree.

S_ℂ is c.e.: take α = t generic. By (QE) for ACF₀ a sentence (∗) holds iff ∃ȳ ∈ ℤ^m θ(ȳ, α), with θ a Boolean combination of atoms h(ȳ, z) = 0. By Lemma 0.1 each atom is decided from ȳ, so truth is ∃ȳ θ*(ȳ) with θ* decidable: a Σ₁ condition. 1-hardness: f ↦ ∃ȳ (𝐙(ȳ) ∧ f(ȳ) = 0) is a 1-reduction of H10(ℤ), and H10(ℤ) is 1-complete (DPRM). For algebraic α, the atoms h(ȳ, α) = 0 are decided by exact arithmetic in ℚ(α), so D_ℂ(α) is again Σ₁ and 1-complete. The set of algebraic numbers is countable and consists of computable points, so every cone with non-computable base lies in the transcendental part. ∎

**Theorem A′ (more parameters, analytic functions).** Let f₁, …, f_r be entire functions such that z, f₁(z), …, f_r(z) are algebraically independent over ℂ. Then the set E of α ∈ ℂ for which α, f₁(α), …, f_r(α) are algebraically *dependent* over ℚ is countable. For α ∉ E the positive-existential theory of (ℂ, 𝐙, α, f₁(α), …, f_r(α)) is one fixed 1-complete c.e. set.

*Proof.* For each nonzero P ∈ ℤ[z, w₁, …, w_r], g_P(z) = P(z, f₁(z), …, f_r(z)) is a nonzero entire function, so its zero set is countable. E is the union of countably many such zero sets. For α ∉ E, the tuple (α, f(α)) has the same algebraic type over ℚ as a generic tuple, so the automorphism argument of Theorem A applies. The c.e. bound uses the generic tuple and the multivariable form of Lemma 0.1. ∎

(Example: f₁ = exp. Then E contains every algebraic α by Lindemann's theorem, and E is countable.)

## 2. ℝ: exactly one jump, with one real unknown

**Theorem B.**
(a) For every α ∈ ℝ, D_ℝ(α) ≡_T α′.
(b) For transcendental α the reductions are uniform 1-reductions: α′ ≤₁ D_ℝ^{(1)}(α) ⊆ D_ℝ(α) ≤₁ α′, by computable maps that do not depend on α.
(c) (Threshold) D_ℝ^{(0)}(α) is the same 1-complete c.e. set for every transcendental α. So with zero real unknowns the parameter is invisible; with one real unknown the problem is α′-complete.

*Proof of the lower bound.* Let α be irrational and X = X_α the binary expansion of α − ⌊α⌋. Let R(e, N, a) be the decidable relation "0 ≤ a < 2^N, and if σ ∈ 2^N is the N-bit binary expansion of a (most significant bit first), then φ_e^σ(e) halts within N steps querying only positions < N". By the use principle,

  e ∈ X′ ⟺ ∃N, a ∈ ℕ: R(e, N, a) ∧ σ_a ≺ X.

For irrational α, with w = 2^N and k = ⌊α⌋: σ_a ≺ X ⟺ a < w(α − k) < a + 1. Set b = wk + a. Then

  σ_a ≺ X ⟺ ∃b ∈ ℤ: b ≡ a (mod w) ∧ (wα − b)(b + 1 − wα) > 0,

because a product of the two factors is positive iff both are positive (both negative would need wα < b and wα > b + 1). The condition b ≡ a (mod w), with 0 ≤ a < w and the product condition, forces b = w⌊α⌋ + a. In ℝ, P > 0 ⟺ ∃z ∈ ℝ: P z² = 1. By DPRM there is a polynomial Q with integer coefficients such that

  R(e, N, a) ∧ w = 2^N ∧ b ≡ a (mod w) ⟺ ∃ū ∈ ℕ^s: Q(e, N, w, a, b, ū) = 0,

and natural-number unknowns become integer unknowns by Lagrange's four-square theorem. Hence

  e ∈ X′ ⟺ ∃N, w, a, b, ū ∈ ℤ ∃z ∈ ℝ [Q(e, N, w, a, b, ū) = 0 ∧ (wα − b)(b + 1 − wα)z² = 1].   (†)

The right side is a sentence σ_e with exactly one real unknown, computable from e and independent of α. Padding with trivially true conjuncts indexed by e makes e ↦ σ_e injective. So X′ ≤₁ D_ℝ^{(1)}(α) for every irrational α, uniformly. Since α′ ≡_T X′, this gives α′ ≤_T D_ℝ(α). For rational α, α′ ≡_T 0′ ≤₁ D_ℝ(α) via H10(ℤ).

*Proof of the upper bound.* Let α be transcendental. By (QE) for RCF, a sentence (∗) holds iff ∃ȳ ∈ ℤ^m θ(ȳ, α), with θ computable from the sentence and a Boolean combination of atoms h(ȳ, z) = 0 and h(ȳ, z) > 0. For integer ȳ, if h(ȳ, z) is the zero polynomial the atom's value is known. Otherwise h(ȳ, α) ≠ 0 by Lemma 0.1, and its sign is found by evaluating h(ȳ, ·) with interval arithmetic on dyadic intervals around α, read off from X and ⌊α⌋, until the interval excludes 0. This terminates. So θ(ȳ, α) is decidable relative to α by one Turing functional for all transcendental α, D_ℝ(α) is Σ₁(α) uniformly, and D_ℝ(α) ≤₁ α′ uniformly. For algebraic α, atoms are decided by exact real-algebraic arithmetic (Sturm sequences), so D_ℝ(α) is c.e. and D_ℝ(α) ≤₁ 0′ = α′.

This proves (a) and (b).

*Proof of (c).* With no real unknowns, a sentence (∗) is ∃ȳ ∈ ℤ^m ψ(ȳ, α) with ψ a positive Boolean combination of equations h(ȳ, α) = 0. By Lemma 0.1 its truth for transcendental α is ∃ȳ ψ*(ȳ), with ψ* decidable and independent of α. This set contains H10(ℤ), so it is 1-complete. ∎

*Remark (full theory).* The full first-order theory of (ℝ, 𝐙) already interprets second-order arithmetic: reals code subsets of ℕ through their binary digits, which are definable from 𝐙 and the order. So the jump bound is special to the positive-existential level. There the parameter adds exactly one quantifier of real-number type: an open condition, witnessed by a single real square root.

## 3. ℚ_p: exactly one jump, with one p-adic unknown

**Lemma 3.1 (ℤ_p is positive-existential with one unknown).** For x ∈ ℚ_p:
- p odd: x ∈ ℤ_p ⟺ ∃y ∈ ℚ_p: y² = 1 + p x²;
- p = 2: x ∈ ℤ₂ ⟺ ∃y ∈ ℚ₂: y³ = 1 + 2x³.

*Proof.* p odd. If x ∈ ℤ_p then u = 1 + px² ≡ 1 (mod p), and Hensel's lemma for y² − u at y = 1 gives a root. If v(x) = −j < 0 then v(1 + px²) = 1 − 2j is odd, so 1 + px² is not a square. p = 2. If x ∈ ℤ₂ then u = 1 + 2x³ ≡ 1 (mod 2). For f(y) = y³ − u we have f(1) ≡ 0 (mod 2) and f′(1) = 3 is a unit, so Hensel gives a root. If v(x) = −j < 0 then v(1 + 2x³) = 1 − 3j ≢ 0 (mod 3), so it is not a cube. ∎

**Theorem C.**
(a) For every α ∈ ℚ_p, D_{ℚ_p}(α) ≡_T α′.
(b) For transcendental α the reductions are uniform 1-reductions, and α′ ≤₁ D_{ℚ_p}^{(1)}(α).
(c) D_{ℚ_p}^{(0)}(α) is the same 1-complete c.e. set for every transcendental α.

*Proof.* Lower bound. Let X be the digit sequence of α. Choose an integer m ≥ 0 with p^m α ∈ ℤ_p. The first N p-adic digits of p^m α are the residue a = p^m α mod p^N with 0 ≤ a < p^N, and from m, N and a one computes the corresponding finite segment of X, including v(α) when a ≠ 0. Let R′(e, m, N, a) be the decidable relation "0 ≤ a < p^N, and the oracle segment determined by (m, N, a) makes φ_e(e) halt within N steps". Then e ∈ X′ iff ∃m, N, a with R′(e, m, N, a), w = p^m, W = p^N, and (wα − a)/W ∈ ℤ_p. The last condition also forces p^m α ∈ ℤ_p and a ≡ p^m α (mod p^N). By Lemma 3.1 with x = (wα − a)/W, for p odd it reads

  ∃y ∈ ℚ_p: W²y² = W² + p (wα − a)²,

and for p = 2 it reads ∃y: W³y³ = W³ + 2(wα − a)³. The integer part is Diophantine by DPRM, as in §2. This yields a computable injective e ↦ σ_e with exactly one p-adic unknown and X′ ≤₁ D_{ℚ_p}^{(1)}(α), for every α. This is unconditional; non-uniqueness of digits does not arise in ℚ_p.

Upper bound. For transcendental α, Macintyre's QE gives θ(ȳ, z), a Boolean combination of h(ȳ, z) = 0 and P_n(h(ȳ, z)). The equations are decided by Lemma 0.1. For h(ȳ, ·) ≢ 0, compute digits of h(ȳ, α) from X until a nonzero digit appears, which happens since h(ȳ, α) ≠ 0. Then decide P_n by the power criterion in §0 from finitely many further digits. So D_{ℚ_p}(α) is uniformly Σ₁(α) and is ≤₁ α′. For algebraic α, exact computation (minimal polynomial plus digits) makes D c.e., hence ≤₁ 0′ = α′.

(c) is Lemma 0.1, as in §2. ∎

## 4. Integer-coefficient bilinear value systems over ℤ[α]

**Theorem D.** Let α ∈ ℝ be transcendental and B a nonzero bilinear form with coefficients in ℤ[α]. Systems of equations in values B(u_i, v_j) (u_i, v_j ∈ ℤ[α]^n), with coefficients in ℤ[α] written as integer polynomials in α, form one set MAN_B(ℤ[α]) that does not depend on α. By D. Ganz, Manin 7.2 (Hexagon 2612.00484), applied to the finitely generated ring ℤ[t] ≅ ℤ[α], this set is c.e.-complete. If one real unknown z and one equation P z² = 1, with P a polynomial in the ring unknowns and α, are allowed, the problem becomes α′-complete.

*Proof.* The ring isomorphism ℤ[t] → ℤ[α], t ↦ α, carries instances to instances identically, because instances name ring elements as integer polynomials. So MAN_B(ℤ[α]) = MAN_{B_t}(ℤ[t]), where B_t is B with α replaced by t. The image of a nonzero bilinear form over the infinite domain ℤ[t] generates an infinite additive group. Manin 7.2 then gives c.e.-completeness. For the second clause, the lower bound is (†) of §2 once the integer unknowns there are expressed in ℤ[α]. Denef proved that ℤ is positive-existentially definable in ℤ[t] (characteristic 0), so integer unknowns are definable. Ring equations are expressible in the Manin value format by Manin 7.2's own reduction, and the single real equation stays as it is. The upper bound is as in §2: an element of ℤ[α] is a finite integer coefficient list, ring atoms are decided by Lemma 0.1, and the one real atom is decided by the sign computation. ∎

*Caveat.* The step "ring equations are expressible in the Manin value format" uses that Manin 7.2's reduction is a Diophantine-definability statement and not merely a many-one reduction of sets. The parameters (N, w, a, b) must be shared with the real equation. This holds if Manin 7.2 is proved, as its statement suggests, by positive-existentially defining ring multiplication from values. It is not re-checked here, so the second clause of Theorem D is labelled CONDITIONAL on that form of Manin 7.2 in the README. The first clause and Theorems A–C do not use it.

## 5. Placement in Martin's conjecture

Let Φ_M(α) := D_M(α), as a map from M (a Polish space) to 2^ℕ. It is Borel: for each sentence, truth is Σ₁ in α off a countable set.

**Corollary E (two branches, split at one field unknown).**
1. Φ_ℂ and Φ_ℝ^{(0)}, Φ_{ℚ_p}^{(0)} are constant on a cone (the constant branch of Martin's conjecture).
2. Φ_ℝ, Φ_{ℚ_p}, and already Φ_ℝ^{(1)}, Φ_{ℚ_p}^{(1)}, are uniformly Turing invariant and equal to the Turing jump on a cone (the jump branch: Part II's first nontrivial iterate).
3. No fragment D_M^{(k)} with k ≥ 0 lies at an intermediate position. The switch happens exactly between k = 0 and k = 1, and only for the rigid fields ℝ and ℚ_p, never for ℂ.

*Proof.* Theorems A, B, C. Uniform invariance on transcendentals: the 1-reductions of Theorem B(b) and C(b) are fixed functionals. If α ≡_T β via indices (i, j), then Φ(α) ≡_T Φ(β) with indices computable from (i, j). ∎

**Corollary F (KH envelope).** Let M ∈ {ℝ, ℚ_p} and let Ψ: M → 2^ℕ be any Borel map that preserves Turing equivalence (of the degrees of parameters) and has countable fibres. Examples are maps obtained from Φ_M by arbitrary Borel post-processing that keeps fibres countable, such as fragments D_M(α) ∩ S for a decidable set S of sentences containing the one-unknown cut sentences ∃z (qc − r)z² = 1. Then α ≤_T Ψ(α) on a Turing cone.

*Proof.* Transport Ψ to Cantor space by a Borel map that preserves degrees, carries M to 2^ℕ with countable fibres, and has a Borel right inverse that also preserves degrees. Binary expansions work for ℝ (2-to-1 only at dyadic rationals) and digit sequences for ℚ_p. The composite 2^ℕ → 2^ℕ is Borel, Turing-invariant and countable-to-one. Apply the theorem of B. Kjos-Hanssen, Lean-verified per Palomar entry PALOMAR-2026-12-11-000059 (`PalomarMartin.countableToOne_partOne`, adapting T. Steifer, arXiv 2612.13960, Lemma 3.1): it is above the identity on a cone. Cones transfer back because the transport preserves degrees. ∎

*What Corollary F adds and what it does not.* For the concrete fragments of Theorems B and C, the conclusion α ≤_T Ψ(α) already holds by inspection, since the cut sentences are in S. The theorem of Kjos-Hanssen is needed only for Ψ with no visible decoding of α. It then rules out, for every Borel Turing-invariant post-processing with countable fibres, the two "below" outcomes: Ψ(α) <_T α and Ψ(α) |_T α on a cone. The remaining question, whether some fragment or Borel post-processing is invariant but strictly between α and α′ (a Diophantine form of Sacks's question), is Part II territory and is not settled here. If such a Ψ were *uniformly* invariant, Steel's theorem (Part II for uniformly invariant maps) would force Ψ(α) ≡_T α or α′ on a cone.

## 6. Prior art checked

- Automorphism-invariance of theories with a generic parameter in ℂ is folklore. Theorem A is recorded for the contrast.
- ℤ_p is existentially definable in ℚ_p by classical formulas (J. Robinson-style). Lemma 3.1 is the usual one-unknown form.
- Gallego-Hernandez and Mansutti (arXiv 2502.02220) study the existential theory of ℝ with a predicate for integer powers of a computable real (decidability questions). That is a different expansion, and no jump computation was found there.
- We did not find the statement "Th_∃⁺(ℝ; +, ·, ℤ, α) ≡_T α′ with one real unknown, versus invisibility over ℂ" in the literature searched. Since the ingredients are classical (DPRM, Tarski, Macintyre), it may be folklore.
