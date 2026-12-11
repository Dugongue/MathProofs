# The invariant subspace problem: logical form, its arithmetical core, and a compactness barrier

**Status: informal, not independently audited.** Proofs in [Proof.md](Proof.md).

**Status of the problem itself.** Here the invariant subspace problem (ISP) on separable infinite-dimensional complex Hilbert space is treated as OPEN. Enflo's 2023 announcement is not accepted. A separate announced negative answer exists: *A counterexample to the invariant subspace problem on ℓ²* (anthropics/formal-math, folder isp-hilbert-spaces, with a Lean 4 development whose `Statement.lean` imports only Mathlib). We read that statement file, and its `ISP` is the standard formulation. We did not rebuild the development, and nothing below depends on it. Earlier packages in this collection (InvariantSubspaceCrossovers, InvariantSubspaceCrossoversII, InvariantSubspacesManinLens) build on that construction.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | ISP ⇔ ISP on ℓ² ⇔ ∀T ∃x, y ≠ 0 ∀n ⟨Tⁿx, y⟩ = 0. With T, x, y coded by reals, "T has a nontrivial closed invariant subspace" is Σ¹₁ in T and ISP is a Π¹₂ sentence. By Shoenfield absoluteness it is absolute between V, L and every forcing extension. On non-separable spaces the statement is trivially true | PROVED |
| 2 | T has a nontrivial invariant subspace of finite dimension or finite codimension ⇔ σ_p(T) ∪ σ_p(T*) ≠ ∅. This set is F_σ in (B₁(ℓ²), SOT*), and Σ⁰₂ uniformly in a code for T. Weak compactness of the ball turns the eigenvector witness into a Π⁰₁ condition | PROVED |
| 3 | **The bound in 2 is sharp.** On a uniformly computable family of bilateral weighted shifts with weights in {½, 1}, "has a nontrivial finite-dimensional or finite-codimensional invariant subspace" is Σ⁰₂-complete (a many-one reduction from Fin). Every member does have the obvious infinite-dimensional, infinite-codimensional invariant subspace | PROVED |
| 4 | **Compactness barrier.** (x, y) ↦ ⟨Sx, y⟩ is jointly weakly sequentially continuous on the unit ball iff S is compact. Every finite stage of the non-transitivity witness is satisfiable for every operator (unit x, y with ⟨T^k x, y⟩ = 0 for k ≤ N always exist). So the reduction used in 2 applies to the full ISP witness only when the relevant powers of T are compact, which is exactly where ISP is classical (Aronszajn–Smith, Bernstein–Robinson, Lomonosov) | PROVED |
| 5 | The pasted claim "Π¹₂ as written" is correct as a syntactic bound. Separability collapses the quantifier over spaces to ℓ². Weak compactness lowers the finite-dimensional or finite-codimensional part to Σ⁰₂ (sharp) but not the full statement (Theorem 4). Whether the set of transitive contractions is Borel is open here | PROVED / OPEN |

## What the Σ¹₁ method did and did not give
- Step 1 succeeded: Theorem 1 isolates the genuine infinite witness, the pair (x, y) of vectors, so non-transitivity is Σ¹₁ and ISP is Π¹₂. Unlike Dynamical Mordell–Lang, there is no Lefschetz-type collapse, because a Hilbert-space vector is not determined by finitely generated algebraic data.
- Step 2: compiling ∃(x, y) ∀n ⟨Tⁿx, y⟩ = 0 into polynomial–exponential or Witt-vector systems is possible only for computable T. The compiled system forgets the inner-product structure that every known positive result uses (compactness, normality, spectral or functional calculus), so no information comes back.
- Step 3: the invariant that does work is weak compactness. It settles the finite-dimensional and finite-codimensional part exactly (Theorems 2–3), and Theorem 4 proves that it cannot reach further than the compact or power-compact case.

## Prior art and credits
N. Aronszajn and K. T. Smith (compact operators); A. R. Bernstein and A. Robinson (polynomially compact); V. Lomonosov (commutant containing a nonzero compact operator); S. Brown (subnormal); C. J. Read (counterexamples on ℓ¹); P. Enflo (Banach-space counterexample; 2023 Hilbert-space announcement not accepted); S. Argyros and R. Haydon (a Banach space on which every operator is scalar plus compact, so ISP holds there); J. Shoenfield (absoluteness). Weighted shifts: A. Shields' survey. The announced ℓ² counterexample is cited above as an announcement.

## Open questions
1. Is the set of transitive operators in (B₁(ℓ²), SOT*) Borel, or is it Π¹₁-complete? A Π¹₁-completeness proof would show that the analytic witness in Theorem 1 cannot be removed. It would need a supply of transitive operators, so it is tied to the announced counterexample.
2. Within the Lomonosov class, is the existence of an invariant subspace uniformly arithmetical in a code for T together with the compact operator?
