# The prenex fragments of every number field realise the arithmetical hierarchy: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field with a fixed computable presentation. The language is that of rings, L = {+, ·, 0, 1}, possibly with constants from K. A *Σ_n-sentence* over K is a prenex sentence Q_1x̄_1 Q_2x̄_2 ⋯ Q_nx̄_n θ with n alternating blocks of like quantifiers, Q_1 = ∃, and θ quantifier-free; Π_n-sentences start with ∀. Σ_n(K) (resp. Π_n(K)) is the set of Σ_n- (resp. Π_n-) sentences true in K; a superscript "pf" means parameter-free (no constants beyond 0, 1). Σ_1(K) is Hilbert's tenth problem H10(K) (with coefficients); Σ_1^pf(K) is parameter-free H10. Σ⁰_n, Π⁰_n are the levels of the arithmetical hierarchy. "Complete" means complete under one-one reductions unless said otherwise.

Inputs.

- **(★)** For every number field K, ℤ is Diophantine in K (Alpöge et al., Dec 2026, confirmed, with Bhargava–Burungale, arXiv 2612.08971, Corollary 1.4 via Lemma 5.1 and Theorem B): there is a polynomial P_K with coefficients in K such that ℤ = {x ∈ K : ∃w ∈ K^m P_K(x, w) = 0}.
- **(Ar)** For every n ≥ 1, the set of true prenex Σ_n-sentences of (ℕ, +, ·, 0, 1) with polynomial-equation-and-inequation matrices is Σ⁰_n-complete under one-one reductions, and dually for Π_n. For n = 1 this is the MRDP theorem; for n ≥ 2 it follows from the normal form of Σ⁰_n sets (Kleene) with MRDP applied to the innermost Σ⁰_1 (or Π⁰_1) matrix, and the reductions a ↦ φ(ā) are injective after padding.
- **(My)** Myhill: an m-complete set that is a cylinder is 1-complete; 1-complete sets for the same class are computably isomorphic.

## 1. ℕ is existentially definable in K, with and without parameters

**Lemma 1.1.** ℕ is existentially definable in K: there is a finite system N_K(x, ȳ) of polynomial equations with coefficients in K such that ℕ = {x ∈ K : ∃ȳ N_K(x, ȳ) = 0}.

*Proof.* By (★) and Lagrange: x ∈ ℕ ⇔ ∃a, b, c, d ∈ ℤ (x = a² + b² + c² + d²). Replace each "a ∈ ℤ" by ∃w P_K(a, w) = 0. ∎

(Over a field a finite system can be replaced by one equation, but nothing below needs this: a conjunction of equations is a quantifier-free matrix.)

**Lemma 1.2 (removing parameters).** ℕ is existentially definable in K by a formula without parameters.

*Proof.* Let K = ℚ(θ), and let μ ∈ ℤ[t] be a nonzero integer multiple of the minimal polynomial of θ. Write each coefficient of N_K as f(θ) with f ∈ ℚ[t]; clearing denominators equation by equation, each equation of N_K is D⁻¹N_j(x, ȳ, θ) = 0 for a polynomial N_j ∈ ℤ[x, ȳ, t] and D ∈ ℤ ∖ {0}. Write N(x, ȳ, t) = 0 for the system (N_j = 0)_j. Put

  ψ(x) := ∃t ∃ȳ (μ(t) = 0 ∧ N(x, ȳ, t) = 0).

If t ∈ K is a root of μ, then ℚ(t) ⊆ K has degree [K : ℚ], so ℚ(t) = K and there is a field automorphism σ of K with σ(θ) = t. Then N(x, ȳ, t) = 0 has a solution ȳ ∈ K iff N(σ⁻¹x, σ⁻¹ȳ, θ) = 0 has one, so ψ(x) holds iff σ⁻¹(x) ∈ ℕ, iff x ∈ ℕ (σ fixes ℚ pointwise). Taking t = θ shows every x ∈ ℕ satisfies ψ. ∎

**Remark 1.3.** Lemma 1.2 needs only that Aut(K) acts on the K-roots of μ and fixes ℕ. It applies to any parameter-defined Aut(K)-invariant set, for instance ℤ, ℚ, O_K and every subfield of K fixed by Aut(K).

## 2. The main theorem

**Theorem 2.1.** For every number field K and every n ≥ 1:
(a) Σ_n(K) is Σ⁰_n-complete and Π_n(K) is Π⁰_n-complete;
(b) the same holds for the parameter-free fragments Σ_n^pf(K), Π_n^pf(K);
(c) the reductions are uniform: one computable translation τ_K, depending only on the formula of Lemma 1.2, sends true Σ_n- (Π_n-) sentences of arithmetic to true Σ_n- (Π_n-) sentences of K and false ones to false ones, preserving the number and order of quantifier blocks.

*Proof.* Upper bound. K is computable, so for a prenex sentence with n blocks and a decidable matrix, truth is defined by n alternating unbounded number quantifiers over codes of K-elements followed by a decidable relation. Hence Σ_n(K) ∈ Σ⁰_n and Π_n(K) ∈ Π⁰_n.

Lower bound. Let ν(x) = ∃ȳ α(x, ȳ) be the existential definition of ℕ in K of Lemma 1.2, with α a conjunction of equations with integer coefficients. Its negation ¬ν(x) is ∀ȳ ¬α(x, ȳ), a universal formula whose matrix ¬α is a disjunction of inequations. Given a prenex arithmetic sentence

  φ = Q_1x̄_1 ⋯ Q_nx̄_n θ(x̄_1, …, x̄_n),

define τ(φ) by relativising each block to ℕ:
- an ∃-block ∃x̄ (⋀_{x∈x̄} ν(x) ∧ ρ) becomes ∃x̄ ∃ȳ_{x̄} (⋀ α(x, ȳ_x) ∧ ρ), whose new existential quantifiers merge with the block;
- a ∀-block ∀x̄ (⋁_{x∈x̄} ¬ν(x) ∨ ρ) becomes ∀x̄ ∀ȳ_{x̄} (⋁ ¬α(x, ȳ_x) ∨ ρ), whose new universal quantifiers merge with the block;
where ρ is the translation of the remaining blocks, pulled out over the fresh variables (which do not occur in ρ), and θ is kept as it is, since ℕ ⊆ K is a sub-semiring and the atomic formulas of θ are evaluated identically in ℕ and in K. The result is prenex with exactly the block pattern of φ, and K ⊨ τ(φ) iff ℕ ⊨ φ, by the definition of relativisation and ν(K) = ℕ. τ is computable and injective. By (Ar), Σ_n(K) is Σ⁰_n-hard and Π_n(K) is Π⁰_n-hard under one-one reductions. Since τ introduces no constants, (b) and (c) follow. ∎

The point is that ℕ has an existential definition. A universal definition alone (as for O_K in K, by J. Park's universal definition of rings of integers) adds an extra block whenever the innermost quantifier is existential, and the levels shift by one.

**Corollary 2.2.**
1. H10(K) and parameter-free H10(K) are 1-complete, hence computably isomorphic to the halting set, for every number field K.
2. The ∀∃-theory of K is Π⁰_2-complete, and the ∃∀-theory is Σ⁰_2-complete; both already without parameters.
3. The full first-order theory of K is ≡_1 true arithmetic (classical, by Julia Robinson's first-order definition of ℤ in number fields; here with exact level-by-level matching).
4. The levels are exact and do not depend on K: for any two number fields K, L and every n, Σ_n(K) ≡_1 Σ_n(L).

## 3. Placements of natural questions over K

Throughout, a *Diophantine family* over K is a polynomial system F(t̄, x̄) over K, and its projection to t̄ is the set of t̄ ∈ K^r for which the system in x̄ is solvable.

**Theorem 3.1.** For every number field K:
(a) "the projection of F(K) to the first coordinate is infinite" is Π⁰_2-complete, and "is finite" is Σ⁰_2-complete;
(b) inclusion of Diophantine subsets of K (π(F(K)) ⊆ π(G(K))) is Π⁰_2-complete; inclusion of zero sets (F(K) ⊆ G(K)) is Π⁰_1-complete;
(c) "the Diophantine family F has a solution for every parameter value t ∈ K" is Π⁰_2-complete;
(d) "H10 restricted to the family F (instances F(t, x̄) = 0, t ∈ ℕ) is decidable" is Σ⁰_3-complete.

*Proof.* Upper bounds are read off the definitions over the computable field K. Lower bounds: in each case the problem over ℕ (with Diophantine families over ℕ) has the stated completeness (for (a), {x : ∀x' ≤ x ∃y P(x', y) = 0} is Diophantine over ℕ by MRDP and infinite iff the Π⁰_2 sentence ∀x∃y P = 0 holds; for (b) and (c) the classical Π⁰_2 and Π⁰_1 completeness of inclusion problems for c.e. sets and for zero sets; for (d) the Σ⁰_3-completeness of the index set of computable c.e. sets, with MRDP). Translate by relativising all variables to ℕ with Lemma 1.2: a Diophantine subset of ℕ^r becomes a Diophantine subset of K^r, and a parameter t ranging over K is restricted to ℕ by adding the conjunct ν(t), which makes the family unsolvable at t ∉ ℕ. For (c) this restriction would make the answer always "no", so use instead the family G(t, x̄) := "t ∈ K ∖ ℕ, or t ∈ ℕ and the relativised system holds"; it is Diophantine because K ∖ ℕ is (Lemma 3.2) and a disjunction of systems over a field is a system (F = 0 ∨ G = 0 ⇔ FG = 0, applied to all pairs of equations). G is solvable at every t ∈ K iff the original family is solvable at every t ∈ ℕ. One-one reductions follow from injectivity of the syntactic translation. ∎

**Lemma 3.2.** K ∖ ℕ and K ∖ ℤ are Diophantine in K.

*Proof.* Fix a ℚ-basis 1 = ω_1, …, ω_d of K. ℚ is Diophantine in K (q ∈ ℚ ⇔ ∃a, b ∈ ℤ, ∃c (bq = a ∧ bc = 1)). Every x ∈ K is x = Σ q_iω_i with unique q_i ∈ ℚ. Then x ∉ ℤ iff some q_i ≠ 0 with i ≥ 2, or q_1 ∉ ℤ; and for q ∈ ℚ, q ∉ ℤ iff ∃a ∈ ℤ, b, r ∈ ℕ, m ∈ ℤ with b ≥ 2, bq = a, a = bm + r, 1 ≤ r ≤ b − 1 (inequalities over ℕ are Diophantine via Lemma 1.1). x ∉ ℕ iff x ∉ ℤ or x ∈ {−1, −2, …} (x = −1 − s with s ∈ ℕ). Disjunctions of Diophantine conditions over a field are Diophantine (F = 0 ∨ G = 0 ⇔ FG = 0), and q ≠ 0 ⇔ ∃c qc = 1. Parameters ω_i can be removed by Lemma 1.2 and Remark 1.3. ∎

So ℕ is both existentially and universally definable in every number field.

## 4. Decidability-frontier rows over number fields

The following rows of the decidability-frontier paper (our decidability-frontier paper, written in the framework of D. Ganz, Hexagon 2612.00484) are stated there for a general base field K, with reductions to and from H10(K). With (★) they become Σ⁰_1-complete for every number field.

**Corollary 4.1.** For every number field K:
1. *Incidence realisability at the concurrence wall.* Realisability over K of point–line configurations with every point on exactly three lines and at most seven points per line is 1-complete. (decidability-frontier paper, Theorem E.three: a polynomial-time map F ↦ T_F with T_F realisable over K iff F has a zero in Kⁿ, for every infinite field K; combine with Corollary 2.2(1) and padding.) Configurations with every point on at most two lines stay linear-time decidable over every infinite field.
2. *Rank-three matrix completion.* MC_3(K), partial matrix completion of inner dimension 3 with integer entries, is 1-complete (decidability-frontier paper, Corollary J.mc3: MC_3(R) ≡_m H10_ℤ(R) for every commutative ring R). MC_1(K) is polynomial-time decidable, independent of K.
3. *Residue inheritance.* For every field L ⊇ K carrying a valuation with residue field K, H10(L) is Σ⁰_1-hard (decidability-frontier paper, Theorem C.residue(1): H10(K) ≤_m H10(L)). This covers K((t)), K(t)^h, iterated Laurent, Hahn and Puiseux series fields over K, every field between K and one of them, and K(V) whenever V has a smooth K-point.
4. *Smooth projective varieties.* Existence of a K-point on a smooth projective variety over K is 1-complete (Poonen, J. Eur. Math. Soc. 11 (2009), Theorem 1.3 over K, which is algorithmic: π(Y(K)) = U(K) for an open U of a projective X; an affine variety is open in its projective closure, and Y ↦ Y × ℙ^y pads).

**Corollary 4.2 (motivic point character).** Let K be a number field and μ_pt : K₀(Var_K) → K₀(Var_K)/(𝕃) ≅ ℤ[SB_K] → ℤ the ring homomorphism sending the class of a connected smooth proper variety Y to 1 if Y(K) ≠ ∅ and to 0 otherwise (Nicaise–Shinder; Lang–Nishimura makes this well defined). Then μ_pt is not computable on classes of smooth projective varieties given by equations: from μ_pt([Y]) one reads whether Y(K) ≠ ∅ (μ_pt([Y]) is the number of connected components of Y with a K-point), which is undecidable by Corollary 4.1(4). This answers, for every number field, the question left open in our K₀(Var) work, where the character was defined but its computability over ℚ was not settled.

## 5. Open problems

1. Is ℤ finite-fold (or single-fold) Diophantine in K? This decides whether "F(K) is infinite" (counting solutions, not projections) is Π⁰_2-complete, and whether "exactly k solutions" is D_2-complete. Theorem 3.1(a) handles only projections.
2. Uniformity in K: is there one parameter-free existential formula defining ℕ in all number fields of degree d (or all number fields)? Theorem 2.1(c) gives a translation that depends on K.
3. The least number of existential quantifiers in a parameter-free definition of ℕ in K, as a function of [K : ℚ] and the signature.
