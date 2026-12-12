# Proofs

Status: informal, not independently audited.

## 0. Büchi's problem

For a domain R ∈ {ℤ, ℚ} and M ≥ 3, **B₂(R, M)** is the statement: if s_1, …, s_M ∈ R are squares in R with s_{k+2} − 2s_{k+1} + s_k = 2 for 1 ≤ k ≤ M − 2, then there is τ ∈ R with s_k = (τ + k)² for all k. **B₂(R)** means B₂(R, M) for some M. The "trivial" sequences s_k = (τ + k)² always satisfy the hypothesis, since their second difference is 2.

Sources. Vojta (Diagonal quadratic forms and Hilbert's tenth problem, Contemp. Math. 270, AMS 2000) proves that B₂(ℚ, M) holds for some M, assuming Bombieri's question for surfaces: the rational points of a surface of general type over a number field are not Zariski dense. Pasten and Vidaux later noted that the value M = 8 is not established by that argument, only the existence of some M. B₂(ℚ, M) implies B₂(ℤ, M), because integral squares are rational squares, and then τ = (s_2 − s_1 − 3)/2 ∈ ½ℤ with (τ + 1)² ∈ ℤ, which forces τ ∈ ℤ. Bombieri's question for surfaces is a special case of the Bombieri–Lang non-density statement, number 25 of Alpöge's announced statements, treated as proved in this repository. Xiao (arXiv 2412.16740, v3) claims B₂(ℤ, 5) unconditionally. We have not checked it.

## 1. Squaring from squares

**Lemma 1.** Assume B₂(R, M). For x, y ∈ R:

  y = x² ⟺ ∃ s_1, …, s_M ∈ Sq: s_{k+2} − 2s_{k+1} + s_k = 2 (1 ≤ k ≤ M − 2), s_2 − s_1 = 2x + 3, y = s_1 − 2x − 1.

All conditions are linear equations with integer coefficients (2x means x + x) or membership in Sq. So the right side is a primitive positive formula over (R; +, Sq, 1).

*Proof.* (⇐) By B₂, s_k = (τ + k)². Then s_2 − s_1 = 2τ + 3 = 2x + 3, so τ = x (R is a domain of characteristic 0), and s_1 − 2x − 1 = (x + 1)² − 2x − 1 = x². (⇒) Take s_k = (x + k)². ∎

**Lemma 2.** Under B₂(R, M), the graph of multiplication is pp-definable in (R; +, Sq, 1):

  z = xy ⟺ ∃ a, b, w: a = x², b = y², w = (x + y)², z + z = w − a − b.

*Proof.* (x + y)² − x² − y² = 2xy, and 2z = 2xy implies z = xy in a domain of characteristic 0. ∎

## 2. The fixed instance

**Theorem 3.** Assume B₂(ℤ). There is a finite conjunction Φ(E, N) of linear equations with integer coefficients and conditions Sq(u), in which E and N are constant symbols occurring once each as right sides, such that Φ(e, n) has an integer solution iff n ∈ W_e.

*Proof.* Take the system 𝒮 of FixedObjectUniversalityForDecisionProblems, Lemma 1.1: gates z = x + y, z = xy, z = 1, z = E, z = N, solvable over ℤ iff n ∈ W_e. Replace every product gate by the formula of Lemma 2, with fresh unknowns for each occurrence, and unfold the squaring formulas by Lemma 1. Existential quantifiers in a conjunction become fresh unknowns. The result is a CSP instance over Γ_Sq whose solutions project bijectively onto those of 𝒮. ∎

**Theorem 4.** Assume B₂(ℚ). There is a fixed Γ_Sq(ℚ) instance Ψ(E, N) with Ψ(e, n) solvable in ℚ iff n ∈ W_e.

*Proof.* By Bhargava–Burungale (arXiv 2611.16130) there is a polynomial system D(x, ȳ) over ℤ with {x ∈ ℚ : ∃ȳ ∈ ℚ, D(x, ȳ) = 0} = ℤ. Write D in gate form. Add, for each unknown of 𝒮, a copy of D forcing it into ℤ. The resulting system over ℚ in gates (+, ×, 1, E, N) is solvable iff n ∈ W_e. Replace products by Lemmas 1–2 over ℚ. ∎

**Corollary 5.** Under the same hypotheses, with R_e = {n : Φ(e, n) solvable}, R_e = W_e for every e. The index-set statements of FixedObjectUniversalityForDecisionProblems, Cor 2.2 hold for the one fixed instance. For instance, "R_e is finite" is Σ⁰₂-complete.

## 3. The decidable rows of the table (cited)

- (ℤ; +, constants): every pp-definable set with two marked constants is a coset or semilinear (Theorem C of the base package).
- (ℤ; +, |): the existential theory with constants is decidable. Lipshitz, Trans. AMS 235 (1978); Bel'tyukov, Zap. Nauchn. Sem. LOMI 60 (1976). Cited by name. So for every fixed instance the answer set is decidable, uniformly.
- (ℤ; +, 2^ℕ): the full first-order theory is decidable (Semenov, 1980; cited by name). Same conclusion.

Divisibility y = xz with z existential is the projection of a bilinear relation. Lemma 2 shows that the diagonal relation Sq, the image of x ↦ x², suffices for the ring. The contrast is the sharpening of Theorem C's dividing line recorded in the README.
