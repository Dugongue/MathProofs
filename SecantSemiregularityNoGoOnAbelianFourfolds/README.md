# SecantSemiregularityNoGoOnAbelianFourfolds

**Summary.** Condition (M4) asks for a simple translation-equivariant object on an abelian fourfold that is semiregular on invariants, with Chern character in a Markman K-secant plane (WeilFrontierObstacleErasure, §10). It is the fourfold input that would extend Markman's proof for split Weil sixfolds to split Weil eightfolds. We prove that (M4) is impossible for simple objects. The argument has three steps.
- The composite σ∘κ: HT² → HH₋₂ depends only on ch(F). On any Hodge pure-spinor plane it has kernel exactly L₊⊗L₋ (dimension n²) and rank exactly 2·C(n,2), which is 12 for n = 4. For n = 3 this recovers Markman's rank-6 obstruction map.
- Semiregularity on invariants holds if and only if ext²_G equals that rank. The translation and Pic⁰ directions force ext¹_G ≥ 8.
- On every polarized secant plane, χ > 0. This is Markman's formula 8dq⁴τ²(a²τ²d + b²), re-derived in invariant form.

Hence ext²_G ≥ χ_G + 14 > 12, and the semiregularity kernel has dimension at least (χ_G+2)/2. This holds for every abelian fourfold, every K, every finite translation group, and in particular for all of Markman's genus-4 Jacobian secant sheaves. It also corrects the record: the earlier repository "conservation law" was right, and the previous package's "low-χ window" is empty for simple objects.

| Statement | Status |
|---|---|
| Lemma 1: a Hodge pure spinor splits L = H⁰(T) ⊕ H¹(𝒪) into two n-dimensional pieces | PROVED |
| Prop. 2: rank(σ∘κ) = 2·C(n,2) on secant planes (12 for n = 4, 6 for n = 3) | PROVED |
| Prop. 3: κ¹ injective, ext¹_G ≥ 2n; τ¹ injective when Ext¹_G = κ¹(HT¹) | PROVED |
| Prop. 4: σ^G injective ⟺ ext²_G = rank(σ∘κ) | PROVED |
| Lemma 5: χ > 0 on polarized secants (n = 4); the χ formula 8Dδ(δA²+B²) | PROVED |
| Thm 6 / Cor 7: (M4) fails for every simple equivariant secant object; Markman's mechanism cannot give (S₈) verbatim | PROVED (KILLED (M4)) |
| Non-simple objects (needs e₀ ≥ (χ_G+4)/2), unpolarized secants, direct eightfold objects, n = 5 | OPEN |

**Status:** written proof, not independently audited. The module property τ∘κ = (· ⌟ ch) is cited, not re-proved: Markman's semiregularity diagram, Buchweitz–Flenner Prop. 4.2, Căldăraru–Willerton. The Weil frontier remains open. Split Weil eightfolds and Weil sixfolds of discriminant ≠ −1 are not reached. This package closes the simple-object route through (M4).

**Open questions.**
1. Can a non-simple equivariant object (End of dimension ≥ (χ_G+4)/2 with independent twisted Chern characters) satisfy the criterion?
2. Can unpolarized secants (χ < 0) be fed into a polarized Weil family?
3. Is there a semiregular object on the eightfold that is not an Orlov image of a box product?
4. What is the n = 5 analogue (split tenfolds)?

**Credits.** Markman (arXiv 2502.03415, 2509.23079, 2509.23403); Buchweitz–Flenner; Bloch; Căldăraru–Willerton; Calaque–Rossi–Van den Bergh; Chevalley; Gualtieri. Builds on the project packages WeilFrontierObstacleErasure and HodgeSandwichAndUniformWitnessReductions.
