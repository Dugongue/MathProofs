# Finiteness of Tate–Shafarevich groups is Σ⁰₂

**Status: informal, not independently audited.** No computation is used as proof. Finiteness of Ш is **not** claimed for any new curve.

**Question.** "Ш(E)[p^∞] is infinite" is sometimes presented as a Σ¹₁ statement: there is an infinite branch x₁, x₂, … with xₙ ∈ Ш[pⁿ] and p·x_{n+1} = xₙ. Where do the finiteness statements for Ш and Selmer towers really sit, and can the Σ¹₁ compiler (D. Ganz, Hexagon 2612.00734; Diophantine problems over big Witt vectors and over O(ℂ²) with exponentials) act on them?

**Answer.** The infinite-branch form collapses by König's lemma. The tree is finitely branching with computable bounds (Selmer groups are finite and computable), and its nodes are Π⁰₁. So "Ш[p^∞] infinite" is Π⁰₁ and "Ш[p^∞] finite" is Σ⁰₁. The full statement "Ш(A/K) is finite", over all primes at once, is Σ⁰₂, uniformly in the abelian variety. Over a global function field it drops to Σ⁰₁, using the theorem of Kato–Trihan that one prime suffices. The analytical-hierarchy content is nil. The mechanism is the same compactness that caps Witt-vector Diophantine problems with ℤ_p coefficients at Π⁰₁.

## Results

Hypothesis (S) below means: Sel_n(A/K) and the Kummer map A(K)/n → Sel_n(A/K) are computable from equations for A and from n. This is classical for elliptic curves (n-descent over K(E[n])). It is standard for Jacobians (Schaefer, Poonen–Schaefer, Schaefer–Stoll). For general abelian variety it is an assumption, whose use is marked.

| # | Statement | Status |
|---|---|---|
| 1 | "Ш(A/K)[p^∞] is finite" is Σ⁰₁ uniformly in (A, K, p); "infinite" is Π⁰₁ | PROVED (elliptic curves over number fields; abelian varieties under (S)) |
| 2 | The "infinite branch in a tree" form: the tree of compatible p-power divisibility chains in Ш is a Π⁰₁ tree with computable finite branching. König's lemma turns "has an infinite branch" into Π⁰₁. The pasted Σ¹₁ signature is a CORRECTION | PROVED |
| 3 | corank Sel_{p^∞}(A/K) ≥ k is Π⁰₁, ≤ k is Σ⁰₁; the corank is limit-computable from above | PROVED (same scope as Row 1) |
| 4 | **"Ш(A/K) is finite" is Σ⁰₂, uniformly**: Ш is finite iff ∃ r, N such that rank A(K) ≥ r, dim_{𝔽_p} Sel_p(A/K) ≤ r for all primes p > N, and Ш[p^∞] is finite for all p ≤ N. Hence "Ш is finite for every A/K" is a Π⁰₃ sentence | PROVED (same scope as Row 1) |
| 5 | Over a global function field K, "Ш(A/K) is finite" is Σ⁰₁ | PROVED MODULO Kato–Trihan (Invent. Math. 2003, main theorem: finiteness of Ш[ℓ^∞] for one ℓ implies BSD and finiteness of Ш; we cite it and have not reopened it) |
| 6 | Barrier: under the finiteness conjecture the families of Rows 1 and 4 are decidable, so no hardness theorem for them is provable without refuting it. The compiler can act only as a refutation strategy | PROVED (elementary) |
| 7 | If Ш(E/K)[p^∞] is finite, Robinson arithmetic proves it (true Σ⁰₁). There is no general finite certificate for infiniteness | PROVED (corollary of Row 1) |
| 8 | Whether "Ш finite" over number fields is Σ⁰₁. This would follow from a number-field analogue of the Kato–Trihan one-prime theorem, or from an effective bound on the primes p with Ш[p] ≠ 0 | OPEN |

## What the Σ¹₁ method did and did not give

* **Step 1** works here, but it removes the infinite witness rather than isolating it. The tree of p-divisible towers is compact (finitely branching), so no Σ¹₁ content remains. This is exactly the dichotomy already proved for Witt vectors: with ℤ coefficients, H10 with Frobenius/Verschiebung is Σ¹₁-complete (DiophantineProblemsOverWittVectors, FrobeniusAloneOverWittVectors); with ℤ_p coefficients it is Π⁰₁ by compactness (DiophantineProblemsOverWittVectors, Theorem 4). A p-divisible tower in Ш is a "ℤ_p-coefficient" object.
* **Step 2.** Nothing to compile at Σ¹₁. A Σ¹₁-hard family of Ш-type questions would refute finiteness of Ш (Row 6).
* **Step 3.** The real arithmetic inputs are classical: Cassels–Tate pairing (Ш/Ш_div carries a nondegenerate alternating pairing, so the divisible part is exactly the obstruction), finiteness of Selmer groups, and finiteness of torsion. Known finiteness theorems: Gross–Zagier and Kolyvagin (analytic rank ≤ 1, for all E/ℚ via modularity); Rubin (CM curves, L(E,1) ≠ 0); Kato's Euler system and Skinner–Urban's main conjecture (p-parts in rank 0); Dokchitser–Dokchitser (p-parity). To our knowledge no elliptic curve of analytic rank ≥ 2 is known to have finite Ш.

## Prior art

Cassels (pairing, descent); Tate; Manin's and Cassels' observation that finiteness of Ш[p^∞] makes the rank computable. That observation is the folklore content of Row 1, and we claim no novelty for it. Kato–Trihan, Milne, and Tate (function fields). Row 4 (the Σ⁰₂ bound through Selmer dimensions at large primes) and the König formulation of Row 2 we did not find stated. They are elementary.

## Credits

J. W. S. Cassels, J. Tate, Yu. I. Manin, J. S. Milne, K. Kato, F. Trihan, B. Gross, D. Zagier, V. Kolyvagin, K. Rubin, C. Skinner, E. Urban, T. and V. Dokchitser, E. Schaefer, B. Poonen, M. Stoll, D. König. Compiler framework: D. Ganz, Hexagon 2612.00734, and the companion Witt-vector packages.

Files: [Proof.md](Proof.md).
