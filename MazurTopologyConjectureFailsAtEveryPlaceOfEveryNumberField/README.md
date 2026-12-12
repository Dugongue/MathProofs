# Mazur's topology conjecture fails at every place of every number field

**Status: written proof, not independently audited.**

## Summary

Mazur conjectured that the closure of the rational points of a variety in its real points has finitely many connected components. Cornelissen and Zahidi asked for a p-adic analogue. Over ℚ, Bhargava–Burungale refuted Mazur's conjecture for an affine hypersurface, and the package MazurConjectureFailsForSmoothProjectiveVarieties refuted it for smooth projective varieties with dense rational points, at every place of ℚ. The package DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility showed that, over a number field K, Mazur's conjecture at an archimedean place is incompatible with ℤ being Diophantine in K.

Since ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed, with Bhargava–Burungale 2612.08971), all of this now holds over every number field, at every place: real, complex and finite. The counterexamples are smooth, projective, geometrically integral, with Zariski-dense K-points.

## Main theorems

1. **Archimedean places (Theorems 2.1, 2.2).** For every number field K and every archimedean place v, real or complex, there is a smooth projective geometrically integral K-variety X with X(K) Zariski dense whose closure of X(K) in X(K_v) has infinitely many, indeed continuum many, connected components, with a local form at a point. The complex-place analogue of Mazur's conjecture, relevant for totally imaginary fields, fails as well.
2. **Finite places (Theorem 3.1).** At every finite place v, the closure of X(K) in X(K_v) is not a countable union of v-adic analytic submanifolds of positive dimension and countably many points. This answers the Cornelissen–Zahidi question negatively over every number field.
3. **Adelic form (Theorem 4.1).** One X violates both at all places simultaneously, with a common Cantor-set label.

## Results

| Statement | Status |
|---|---|
| Lemma 1.1: every c.e. T ⊆ ℚ is a finite union of images of smooth projective dense K-varieties | PROVED |
| Thm 2.1: infinitely many components at every archimedean place, every K | PROVED |
| Thm 2.2: continuum many components, local form | PROVED |
| Thm 3.1: finite places, every K | PROVED |
| Thm 4.1: adelic form | PROVED |
| Least dimension of a counterexample over K; a single ℚ-variety working for all K | OPEN |

## What changed versus earlier packages

- DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility: the class 𝒟 of number fields in which ℤ is Diophantine is now all number fields. Its Corollary 3.2 ("Mazur fails at every archimedean place of every field in 𝒟") now covers every K. The hypothesis of its Corollary 3.3 and Proposition 3.4 (Mazur's conjecture at the complex place of an imaginary quadratic field) is refuted, and its open question 1 (is ℤ Diophantine in ℚ(i)?) is answered yes.
- MazurConjectureFailsForSmoothProjectiveVarieties: Theorems A–C hold over every number field and at every place, including complex places, which do not exist over ℚ.
- WhereMazurConjectureSurvives: its list of consequences of Bhargava–Burungale (failure of Mazur's Conjectures 2 and 3 and of the Cornelissen–Zahidi forms) holds over every number field.

## Open questions

1. The least dimension of a smooth projective counterexample over K (2 or 3, as over ℚ).
2. Is there one ℚ-variety that violates Mazur's conjecture over every number field? This needs a Diophantine definition of ℤ uniform in K, or Diophantine stability of a ℚ-counterexample in every extension.
3. Does the closure of the K-points of an abelian variety, or of a cubic surface, satisfy Mazur's conjecture at every place of K?

## Score

5/10. A direct transfer with new complex and finite-place forms; the depth is in the inputs.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); B. Mazur (1992, 1995); G. Cornelissen and K. Zahidi (math/0006140); B. Poonen (J. Eur. Math. Soc. 11 (2009)); H. Hironaka; J.-L. Colliot-Thélène, A. Skorobogatov, P. Swinnerton-Dyer; Y. Matiyasevich; P. Koymans and C. Pagano.

Related packages: MazurConjectureFailsForSmoothProjectiveVarieties, ExplicitSmoothProjectiveCounterexampleToMazur, WhereMazurConjectureSurvives, PriorArtAndSynthesisMazurTopologyOfRationalPoints, DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility.

Proofs: [Proof.md](Proof.md).
