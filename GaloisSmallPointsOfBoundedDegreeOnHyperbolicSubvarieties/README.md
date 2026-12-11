# Galois-small points of bounded degree on hyperbolic subvarieties

**Status: informal, not independently audited.**

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 31 (LangSilvermanConjecture, clause `HeightGap`, both its gap part and its count at rank 0) with 23 (UniformMordellCountSharp, `Count`) in Theorem A, and 31 with 28 (UniformBombieriLang, `Count`) in Theorem B. The derivations are proved.

## Setting

K is a number field of degree ≤ d, and A/K an abelian variety of dimension g with a projective embedding c over K of the kind the Lean file of 31 quantifies over. ĥ = ĥ_c is the canonical height lim h(nP)/n². It is a G_K-invariant positive semidefinite quadratic form on A(ℚ̄) that vanishes exactly on torsion. For m ≥ 1 put

  B_m = (2d·m!)^{ack(32, g)},  M_m = lcm(1, …, B_m),  ε_m = 1/(4B_m),

and for a subgroup Γ ⊂ A(ℚ̄) let Γ_ε = Γ + {z : ĥ(z) < ε}.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma | **Galois-small points descend.** If x ∈ A(ℚ̄) has [K(x):K] ≤ m and ĥ(σx − x) < 1/B_m for all σ ∈ G_K, then M_m x ∈ A(K). Every x ∈ (A(K)_div)_{ε_m} of degree ≤ m over K has this property. | proved given 31 |
| **A** | **Curves.** Let C/K be a pointed curve of genus g ≥ 2 in its Jacobian J. Then #{x ∈ C(ℚ̄) : [K(x):K] ≤ m, x ∈ (J(K)_div)_{ε_m}} ≤ ack(11, g + d + 5) + 2M_m^{2g}. | proved given 31 + 23 jointly |
| **B** | **Hyperbolic subvarieties.** Let A ⊂ ℙ^n over K, and X ⊂ A geometrically irreducible of degree δ, containing no translate of a positive-dimensional abelian subvariety. Then #{x ∈ X(ℚ̄) : [K(x):K] ≤ m, x ∈ (A(K)_div)_{ε_m}} ≤ M_m^{2g}·(n+1)·ack(23, σ + 1), with σ = max(n, d, M_m^{2(g−1)}δ). | proved given 31 + 28 jointly |
| C | The bounds depend only on (g, d, m), plus (n, δ) in B. They depend neither on the Mordell–Weil rank nor on the height of A, C or X, nor on the embedding c beyond its existence. | — |

## What is new and why both statements are needed

This is a uniform "Mordell–Lang plus Bogomolov" statement in the sense of Poonen, restricted to points of bounded degree, and the count is **rank-free**. The set is usually infinite before the restriction to the ε-neighbourhood: when m is at least the gonality, C has infinitely many points of degree ≤ m.

- **31** is used twice. Its gap clause turns "σx − x has small height" into "σx − x is torsion" over the Galois closure of K(x), whose degree is ≤ d·m!. Its rank-0 count bounds that torsion, hence the exponent M_m. Without the gap clause, the ε-ball part fails. Statement 32 could replace the torsion count but not the gap.
- **23** (curves) or **28** (hyperbolic subvarieties) counts the K-points that remain after multiplying by M_m (Lemma 1 of DivisionHullPointsOverTheCMCompositumUniformly).
- Neither alone suffices. 31's own count clause is rank-dependent, B(√(BT) + 1)^r. 23 and 28 count only K-points and say nothing about points of degree m or about the ε-ball.

## Comparison with unconditional results (honest)

- Uniform Bogomolov alone, the case Γ = 0, is known unconditionally and in a stronger form: Dimitrov–Gao–Habegger and Kühne bound the points of ĥ ≤ c_1(g)·max(1, h(J)) on C over all of ℚ̄ by c_2(g). Our ε_m is much smaller and our points have bounded degree. So the Bogomolov part is not new.
- Uniform Mordell–Lang plus Bogomolov with a rank-dependent count c^{1+r} is unconditional (Gao–Ge–Kühne, cited by name, not opened). What the conjunction adds is the removal of r, at the price of bounded degree and small ε.
- Without the ε-ball, the division-hull case is also proved over the infinite field K·ℚ^{CM} in DivisionHullPointsOverTheCMCompositumUniformly (32 + 23). The two packages overlap only on points of K·ℚ^{CM} of degree ≤ m.

## Corollaries

- For an abelian surface A/K and a genus-2 curve C ⊂ A (any, not only the Abel–Jacobi curve): points of C of degree ≤ m within ĥ-distance ε_m of A(K)_div number at most M_m^4·(n+1)·ack(23, σ+1), uniformly in rank A(K). This uses Theorem B with X = C.

## Prior art

- B. Poonen (Mordell–Lang plus Bogomolov); S.-W. Zhang (Bogomolov); V. Dimitrov, Z. Gao and P. Habegger; L. Kühne; Z. Gao, T. Ge and L. Kühne (uniform versions); K. Ueno (subvarieties of abelian varieties). Cited by name, not opened.
- Earlier packages: AnnouncedHeightLowerBoundsTorsionAndRanks (reads 31 as containing uniform torsion), DivisionHullPointsOverTheCMCompositumUniformly (Lemma 1). This package adds the gap clause, which those did not use jointly with a point count.

## Gap to flag once

31 is stated for the Lean notion of embedding and canonical height. We use only that ĥ_c is the limit h(nP)/n² for an embedding over K, which makes it a G_K-invariant quadratic form vanishing on torsion. Genus (23) and general type (28) are read as the standard notions; see the companion package.

## Open questions

1. A rank-free count for (J(K)_div)_ε ∩ C over all of ℚ̄. This would need a uniform bound on the exponent of torsion over fields of unbounded degree, and no statement gives one.
2. Can ε_m be taken independent of m? The gap B depends on the degree of the field.
3. Replace "bounded degree" by "bounded local degree at p" (TorsionOverFieldsOfBoundedLocalDegreeAndIsotropicReduction). This fails at the gap step: 31 is stated over number fields only.

## Credits

L. Alpöge and coauthor, announced statements, December 2026. B. Poonen; S.-W. Zhang; V. Dimitrov; Z. Gao; P. Habegger; L. Kühne; T. Ge; K. Ueno.

Proofs: [Proof.md](Proof.md).
