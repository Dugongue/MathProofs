# Diophantine problems over hyperfields

**Status: informal, not independently audited.** Unconditional. Theorem 4(c) cites Bhargava–Burungale (arXiv 2611.16130) for the undecidability of H10(Q), used only as a contrast. No computation is used as proof.

Hyperfields are the characteristic-one / F₁-side objects of Connes–Consani, Viro, Baker–Bowler and Jun. Examples are the Krasner hyperfield K = F/F^× (the "F₁ with addition"), the sign hyperfield S = R/R_{>0}, and Viro's tropical hyperfield. This package determines the complexity of polynomial systems over them. The result is that the hyperfield quotient always destroys undecidability and always keeps NP-hardness. The quotient lemma then shows the hardness of a field lives in the *additive defect*, the independent G-twist on every term.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Universal NP-hardness.** For every hyperfield H, H10(H) is NP-hard, already with coefficients in {0, ±1}, degree ≤ 3 and ≤ 4 terms per equation (Booleanisation x² = x, NAND from one monomial, counting gadget 1 ⊞ −x ⊞ −y ⊞ −z, Schaefer's dichotomy). | proved |
| 2 | **Finite hyperfields.** For every finite hyperfield, H10 is NP-complete. This covers all finite fields, K (monotone SAT), S (NAE-SAT), and finite quotients such as Q_p/Q_p^{×2}. | proved |
| 3 | **Quotient lemma.** For G ≤ F^×, a point is a zero over F/G iff the polynomial vanishes in F after multiplying each term by its own element of G. So H10(F/G) is the G-twisted H10 of F. | proved |
| 4 | **Infinite hyperfields.** Tropical T: NP-complete (Theobald). Phase and triangle hyperfields: decidable, in ∃R. Sign: NP-complete while H10(R) is ∃R-complete. Q/Q^× and Q/Q_{>0}: NP-complete while H10(Q) is undecidable. | proved / cited (Theobald, Tarski) |
| 5 | **Quadratic hyperfield of Q.** For Q₂ = Q/Q^{×2}, torus points of systems whose equations all have ≤ 2 or ≥ 5 terms: NP-complete, decidable without factoring (coprime bases, Meyer's theorem). Equations of length 3 and 4 impose Hilbert-symbol conditions that are bilinear in the unknown classes and couple primes through reciprocity. | proved (restricted class); general case open |

## Where Manin-type hardness survives or dies

| structure | H10 level | what was quotiented away |
|---|---|---|
| Q | Σ⁰₁-complete (Bhargava–Burungale) | nothing |
| R | ∃R-complete | nothing |
| Q₂ = Q/Q^{×2}, lengths ≤ 2 or ≥ 5 | NP-complete | squares |
| S = R/R_{>0} = Q/Q_{>0} | NP-complete | positive reals |
| K = F/F^× | NP-complete | all units |
| T (tropical) | NP-complete | valuation units |
| any hyperfield | NP-hard | (Booleanisation survives every quotient) |

The Boolean core survives every quotient. The undecidable part of a field does not survive the quotient by any subgroup tested here. In Q₂ the only remaining unknown lies in additive relations of length 3 and 4, which matches the "length-3 additive relation" line found for semilattices and monoid schemes.

## Open questions

1. Is H10(Q/Q^{×2}) decidable in general, i.e. with equations of length 3 and 4 and arbitrary zero patterns?
2. Connes–Consani's adele class hyperring A_Q/Q^×: is its H10 decidable? Is it NP?
3. Manin bilinear systems over finite hyperfields: is every nonzero bilinear form NP-hard (no squares are available)?
4. For which subgroups G ≤ Q^× does H10(Q/G) remain undecidable? For G = {±1}, the twisted problem is a finite disjunction of sign variants of a rational system. Whether the undecidability of Q survives this, and what happens for norm groups, is not settled here.

See `PROOF.md`.

## Credits

M. Krasner (hyperrings); A. Connes and C. Consani (*The hyperring of adèle classes*, *From monoids to hyperstructures*); O. Viro (*Hyperfields for tropical geometry I*); M. Baker and N. Bowler (*Matroids over partial hyperstructures*); J. Jun (*Algebraic geometry over hyperrings*); O. Lorscheid; T. Theobald (*On the frontiers of polynomial computations in tropical geometry*, 2006); T. Schaefer (dichotomy theorem, 1978); A. Meyer, H. Hasse, H. Minkowski; Bach–Driscoll–Shallit (coprime bases); A. Tarski; Bhargava–Burungale (arXiv 2611.16130). Earlier packages in this repository: `IdempotentSemiringBilinearSystems`, `TropicalConcurrenceWall`, `MonoidSchemeShadowOfManinsTheorem`.
