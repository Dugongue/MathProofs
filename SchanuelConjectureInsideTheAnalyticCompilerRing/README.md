# Schanuel's Conjecture inside the analytic compiler ring

**Status: informal, not independently audited. Schanuel's Conjecture remains open. Nothing here proves or disproves a transcendence statement about any specific number.** Full proofs in [Proof.md](Proof.md).

The compiler ring is 𝒪₂ = (O(ℂ²); +, ·, z₁, z₂, e^{2πiz₁}, e^{2πiz₂}), whose Diophantine problem is Σ¹₁-complete (D. Ganz, Hexagon 2612.00734; package AnalyticCompletenessOfDiophantineProblemsInTwoVariables). The earlier campaign (SchanuelConjectureCampaignIndex) showed that Schanuel's Conjecture (SC) is a Π⁰₃ sentence and that geometric tools are blind to it under twists of the exponential. This package asks what the Σ¹₁ compiler adds. We locate the exact boundary between what Ax's theorem proves and what is SC over the compiler's ground ring. We write the compiled system explicitly, and we prove what its growth theory can and cannot see.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | (Evaluation transfer.) For every connected open U ⊆ ℂ^m, the existential theory of (O(U), +, ·, f ↦ e^f) without parameters equals ∃Th(ℂ_exp). So it is Σ⁰₁-hard and in Σ⁰₂. The Σ¹₁-completeness of 𝒪₂ comes from its named non-constant elements, not from exponentiation | PROVED |
| Thm 2 | (Splitting.) For a ℚ-independent tuple f of holomorphic functions with r-dimensional constant part c and complementary part g: trdeg_ℚ ℚ(f, e^f) ≥ trdeg_ℚ ℚ(c, e^c) + (n − r) + rk J(g) | PROVED (from Ax 1971) |
| Cor 2.1 | SC for tuples in O(U) is equivalent to SC. Ax's theorem settles every tuple whose ℚ-span contains no nonzero constant; SC is exactly the constant sub-tuple | PROVED |
| Thm 3 | (Direct compilation.) Constants, the number 2πi (as the unique τ with z₁² dividing e^{2πiz₁} − 1 − τz₁), and exp on constants are positive-existentially definable in 𝒪₂. Explicit existential sentences Ψ_{n,V} of size O(n) satisfy 𝒪₂ ⊨ Ψ_{n,V} ⇔ SC fails on V. Hence SC ⇔ no Ψ_{n,V} holds in 𝒪₂ | PROVED |
| Rem 3.1 | The Ψ_{n,V} express SC for exp even if e^{2πiz} is replaced by e^{cz}. The twist barrier does not apply to the compiler ring, because naming z₁ pins exp′(0) = 1 | PROVED |
| Thm 4 | (Growth sees only Diophantine approximation.) If Ψ_{n,V} has a solution of finite order ρ, its constant part x satisfies \|q·x\| ≥ exp(−C‖q‖^{n(ρ+ε)}) for all q ≠ 0 | PROVED |
| Prop 4.1, Cor 4.2 | Almost every point satisfies a polynomial linear-form bound. So the growth step on the compiled system can exclude counterexamples only through a transcendence statement about specific points. NO-GO for Nevanlinna-type arguments alone | PROVED (barrier) |
| Thm 5 | Uniform Ax (finite exceptional set Q of rational relations for each n and degree d) holds in every differential field, and (n, d) ↦ Q is computable by DCF₀ decidability. "Functional Schanuel" is a true Π⁰₂ sentence with computable witnesses, against SC at Π⁰₃ | PROVED (uniform version known in substance: Zilber, Kirby) |

## Corrections to the pasted list

* "Functional Schanuel" is Ax's theorem (1971), proved. As a statement it is a decidable-instance Π⁰₂ scheme (Theorem 5), not a Σ¹₁/Π¹₁ problem.
* SC is Π⁰₃ (LogicalFormOfSchanuelsConjecture). A single sentence has no completeness degree. Its natural family (SC_{n,V}) is the full, decidable index set if SC is true.

## What the Σ¹₁ method did and did not give

* Step 1: SC is Π⁰₃, so it is compiled trivially by Σ¹₁-completeness. Theorem 3 replaces the trivial compilation by a direct one: the universal quantifier over rational relations becomes one interpolating function G, with G(·, k) = 1/(q_k·x) on the line z₂ = k.
* Step 3: Theorem 4 and Corollary 4.2. The fibres of the compiled system over the constant part carry no information beyond ℚ-independence and the linear-form measure. Value distribution of the witnesses is Diophantine approximation of the hypothetical counterexample.
* The real gain is Theorem 2: on the compiler's ring the Ax-provable region and the SC-hard region are separated exactly by W ∩ ℂ ≠ 0.

## Prior art

Ax (Ann. of Math. 93, 1971) for the functional theorem. Zilber (J. London Math. Soc. 2002) and Kirby (2009) for uniform Ax–Schanuel. Laczkovich (Proc. AMS 131, 2003) for ℤ in ℂ_exp. Picard's little theorem, Cartan's Theorem B, DPRM. Our earlier packages: SchanuelConjectureCampaignIndex and its eight packages, AnalyticCompletenessOfDiophantineProblemsInTwoVariables, GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo. Theorems 1 and 2 are elementary consequences of known results; we did not find them stated in this form. Theorem 3 and Theorem 4 are new as far as we know (search of our repository and of the literature on Diophantine problems over entire functions, December 2026).

## Open questions

1. A converse to Theorem 4: does every counterexample with an exponential linear-form measure of finite order give finite-order witnesses? Then the growth-bounded compiled family would be Σ⁰₂ (by GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo), which would give a Σ⁰₂ characterisation of "SC fails at a non-Liouville point".
2. Is 2πi existentially definable in (O(ℂ²), exp, z₁, z₂)? If so, Theorem 3 transfers and that structure is Σ¹₁-complete as well.
3. Can Theorem 2 be sharpened with Ax–Schanuel for the graph (dimension of the Zariski closure of the leaf), to give a defect formula for families f(t, ·)?

## Credits

D. Ganz (Hexagon 2612.00734) for the compiler ring. J. Ax, B. Zilber, J. Kirby, M. Laczkovich, H. Cartan, É. Picard. Davis, Putnam, Robinson, Matiyasevich.
