# The Hasse principle and Brauer–Manin sufficiency are undecidable over every number field

**Status: written proof, not independently audited.**

## Summary

Whether a given variety satisfies the Hasse principle, or whether the Brauer–Manin obstruction explains its lack of rational points, are natural decision problems in arithmetic geometry. Since ℤ is Diophantine in every number field K (Alpöge et al., Dec 2026, confirmed, with Bhargava–Burungale 2612.08971), the existence of K-points on affine varieties is Σ⁰₁-complete. A join construction transfers this to the two local-global properties.

The construction takes Poonen's regular projective model Y of an instance U, with π(Y(K)) = U(K), and joins its geometrically integral components with a fixed variety that has adelic points but no K-points. The join is geometrically integral, and its L-points, for any field L, come from the L-points of the pieces. For the Hasse principle the fixed piece is Poonen's Châtelet surface over K; for Brauer–Manin it is Poonen's insufficiency threefold over K.

## Main theorems

1. **Hasse principle (Theorem 2.2).** For every number field K, the set of projective geometrically integral K-varieties that satisfy the Hasse principle is Σ⁰₁-complete under many-one reductions.
2. **Brauer–Manin sufficiency (Theorem 2.3).** For every number field K, the set of projective geometrically integral K-varieties for which the Brauer–Manin obstruction is the only one is Σ⁰₁-hard. The same holds for the étale-Brauer obstruction. It is Σ⁰₁-complete wherever local evaluation of finitely many Brauer classes is effective, for example on surfaces (Kresch–Tschinkel).
3. **Disconnected smooth form (Corollary 2.5).** For smooth projective varieties that need not be connected, the Hasse principle is Σ⁰₁-complete.
4. **Mazur counterexamples (Propositions 4.1–4.2).** Curves satisfy Mazur's conjecture and its v-adic analogue at every place of every K. So the least dimension d_M(K, v) of a Mazur counterexample at an archimedean place satisfies 2 ≤ d_M(K, v) ≤ n_ℤ(K) + 1, where n_ℤ(K) is the least number of unknowns in a Diophantine definition of ℤ in K.

| Statement | Status |
|---|---|
| HP for projective geometrically integral varieties, every K | Σ⁰₁-complete, PROVED |
| BM sufficiency, every K | Σ⁰₁-hard, PROVED; Σ⁰₁-complete where local evaluation is effective |
| étale-Brauer sufficiency, every K | Σ⁰₁-hard, PROVED |
| smooth projective, possibly disconnected | HP Σ⁰₁-complete, PROVED |
| smooth projective geometrically integral | OPEN |
| HP in a fixed dimension | OPEN |
| least dimension of a Mazur counterexample | in [2, n_ℤ(K)+1] |

## What changed versus earlier packages

- PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy showed that the existence of points on smooth projective varieties is 1-complete over every K. This package moves from existence of points to the local-global properties, which need a variety whose adelic or Brauer–Manin set is nonempty by construction.
- MazurTopologyConjectureFailsAtEveryPlaceOfEveryNumberField listed the least dimension of a Mazur counterexample over K as open. Here it gets a lower bound of 2 and an explicit upper bound. The exact value is still open.
- Over ℚ the same reduction needs only Bhargava–Burungale 2611.16130. For K ≠ ℚ it needs (★).

## Open questions

1. A smooth projective geometrically integral version. The join is singular exactly where its K-points live.
2. The exact arithmetical complexity of Brauer–Manin sufficiency in general.
3. A fixed dimension, for example surfaces or Châtelet-surface bundles over ℙ^1, in which the Hasse principle is already undecidable.
4. Is d_M(K, v) = 2, that is, is there a surface counterexample to Mazur's conjecture?

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (2611.16130, 2612.08971); B. Poonen (JEMS 2009; Ann. of Math. 2010); J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer (Châtelet surfaces); A. Kresch and Y. Tschinkel (effectivity); G. Faltings; B. Mazur; Yu. Manin.
