# Rational points concentrate on arithmetically special varieties

**Status: informal, not independently audited.**

Label: given the 41 announced statements (Alpöge, Dec 2026; proofs not public). Only statement 24 is used: VojtaConjecture.lean, conjunct `vojtaBothDegrees` (Vojta's main conjecture with truncated counting function, normal-crossings boundary). Corollary 5(a) and Example 3 are unconditional. Campana's theory of special varieties is cited by name, not opened.

## Question

Campana's conjecture says a variety has potentially dense rational points iff it is *special*. The announced statements are all of "general type" form. Exactly how far do they reach towards the non-special half ("non-special ⇒ rational points degenerate"), and where do they stop? What does that say about Bhargava–Burungale's Diophantine definition of Z in Q and about Mazur's conjecture on the real topology of rational points?

## Results

| # | Statement | Status |
|---|---|---|
| Def | For a model fibration f: X' → C' (X' birational to X), the *arithmetic orbifold base* Δ^ar_f has multiplicity along E the minimum of the multiplicities of **all** components of f*E not in the boundary, including f-exceptional ones. (X, D) is *arithmetically special* (a-special) if no model fibration has K_{C'} + Δ^ar_f big. Campana's base Δ^C uses only components mapping onto E, so Δ^ar ≤ Δ^C | definition |
| 1 | If some model fibration of (X, D) has K_{C'} + Δ^ar_f big, the S-integral points of X \ D are not Zariski dense, for every number field and every S | PROVED given 24 |
| 2 | Special ⇒ a-special. a-special = special in dimension ≤ 2, and whenever the core is a fibration over a curve or the pair is of log general type | PROVED modulo Campana's definitions and surface classification (cited) |
| 3 | The local model (x, y) ↦ (x, xy²) has m^C = 2 but m^ar = 1, and integral points reducing into the exceptional component map to non-Campana points: the naive "lifting lemma" fails, so a-special vs special in dimension ≥ 3 is a genuine gap | PROVED, unconditional |
| 4 | Every component of the Zariski closure of X(F) (resp. of the S-integral points of X \ D) is geometrically irreducible and a-special (resp. log a-special) | PROVED given 24 |
| 5 | For any Diophantine definition Z = π(W(Q)) over Q: (a) π is constant on every curve component of the Zariski closure of W(Q), so some component of dimension ≥ 2 carries infinitely many integers; (b) every component on which π is nonconstant, with boundary the poles of π, is log a-special and its rational points are Zariski-dense integral points | (a) PROVED unconditionally (Faltings, Siegel, continuity); (b) PROVED given 24 |
| 6 | Mazur's Conjecture 3 holds in dimension ≤ n iff it holds for a-special varieties of dimension ≤ n with dense rational points. Hence there is an a-special projective variety over Q with Zariski-dense rational points whose real closure of rational points has infinitely many components; with Colliot-Thélène's conjecture, such a variety is not rationally connected | PROVED given 24 (last clause also needs Colliot-Thélène's conjecture, not assumed) |
| 7 | Sharpens FixedDiophantineFamiliesAndLogSpecialLoci, Result 2: components of the closure of integer points of a fixed family are log a-special, not merely "not of log general type" | PROVED given 24 |
| 8 | Statement-by-statement table: every non-density conclusion among the 41 has a hypothesis forcing non-(a-)specialness, except `HyperbolicFinite` (Brody hyperbolic), which is non-special in dimension ≤ 2 and conjecturally always. So the 41 statements stop exactly at a-special varieties | PROVED (reading of the statements) |

## Consequences for our threshold results

The universality sides of our threshold results (rank ≥ 3 completion, concurrence wall at point degree 3, fixed universal systems) are unconditional, so no hypothesis moves them. Theorem 4 says where their hardness must sit: given 24, the solution sets of hard instances have Zariski closures whose components are a-special, and Corollary 5(a) shows that the integer-carrying components have dimension ≥ 2. Determinantal varieties are rational, hence special, which is consistent with the announced statements deciding none of the universal completion cells. Realisation spaces at the concurrence wall can be arbitrary up to stable equivalence (Mnëv–Vakil), and a product with an affine space is never of general type, so there Theorem 4 constrains only which components of a realisation space carry rational realisations.

## Open questions

1. Is a-special = special in dimension ≥ 3? Equivalently: can every non-special pair be given a model fibration whose arithmetic orbifold base is of general type (for instance one without f-exceptional divisors)?
2. Is there an explicit special (or a-special) variety over Q with dense rational points violating Mazur's conjecture? Corollary 6 proves existence given 24 but does not exhibit one.
3. Which components of the Zariski closure of Bhargava–Burungale's solution variety carry the integers, and what are they geometrically (genus-one fibrations, quadric bundles)?

## Credits

F. Campana (special varieties, orbifold bases, core; Ann. Inst. Fourier 2004, J. Inst. Math. Jussieu 2011), P. Vojta (main conjecture; LNM 1239), G. Faltings, C. L. Siegel, B. Mazur (Conjecture 3), J.-L. Colliot-Thélène, K. Ueno, L. Kamenova, S. Lu, M. Verbitsky; M. Bhargava and A. Burungale (arXiv 2611.16130). L. Alpöge and coauthor, announced statements (December 2026). Earlier packages of this collection: CampanaPointsOnPlaneOrbifoldsInSixProductSystems (truncated Vojta ⇒ orbifold non-density), EffectiveOrbifoldMordellAndNonSpecialSurfaces (the surface case), FixedDiophantineFamiliesAndLogSpecialLoci, MazurFinitenessIsSigmaThreeComplete, MazurFinitenessOnVarietiesOfGeneralType.

Proofs: [Proof.md](Proof.md).
