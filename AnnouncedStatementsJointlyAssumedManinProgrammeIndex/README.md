# Announced Alpöge statements assumed jointly × the Manin programme and its extensions: index

**Status: informal, not independently audited.**

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly as listed per package. Derivations are proved; results marked "unconditional" use no announced input.

## Question

The previous round (AllAnnouncedStatementsAssumedManinProgrammeIndex) mostly used the 41 statements one at a time and placed decision procedures in the Grzegorczyk hierarchy. This round asks what follows only when several statements hold **simultaneously**, crossed with Manin-programme extensions that no earlier crossover touched (subring axis and flip laws, rank-two completion, K₀(Var), modular products). It also asks what the conjunction still cannot reach.

## Packages (12) and theorems

| # | Package | Statements used | Main theorem | Joint? | Score |
|---|---|---|---|---|---|
| 1 | [FixedOrderSkolemIsInPolynomialTimeUnderAnnouncedSubspace](../FixedOrderSkolemIsInPolynomialTimeUnderAnnouncedSubspace/) | 13 (⇒ 40) | Linear zero law for integer recurrences; Skolem at fixed order in deterministic P (was coRP); order in input in EXPSPACE (was 7-EXPTIME); 13 implies both Skolem clauses of 40 | redundancy | 6.5 |
| 2 | [UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree](../UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree/) | 33 + 23 | Every rational cyclic isogeny degree of a non-CM elliptic curve over a field of degree ≤ d divides explicit N₀(d) ∈ E^11; height-free isogeny estimate; linear lower bound unconditional | yes | 6 |
| 3 | [PrimePowerLevelGaloisImagesAndAtkinLehnerQuotientsUniformly](../PrimePowerLevelGaloisImagesAndAtkinLehnerQuotientsUniformly/) | 33 + 23 | Borel and (normaliser of) split Cartan prime-power levels uniformly bounded over degree-d fields; exceptional levels of X₀⁺(N)(ℚ) form a finite set; the method provably stops at non-split/ramified Cartan | yes | 5 |
| 4 | [TwoUnknownEquationsAlongTheSubringAxis](../TwoUnknownEquationsAlongTheSubringAxis/) | 16 | D₂(ℤ[1/S]) decidable for finite S, uniformly; D₂(ℤ_(T)) ≡_T RANK for finite T (lower bound unconditional) | extension | 5 |
| 5 | [RestrictedMultiplicationLadderOverSIntegers](../RestrictedMultiplicationLadderOverSIntegers/) | 13 + 16 | Positive-existential theory of (O_{K,S}; +, units, multiplication on units) decidable (unconditional for unit rank ≤ 1), still decidable with hyperbolic curve gates given 13 + 16; unit-times-element rung contains DP(BS(1,p)) | yes | 5 |
| 6 | [ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers](../ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers/) | 13 | Linear-multiplicative S-unit systems NP-complete over every ring of S-integers at bounded length ≥ 4 (hardness unconditional); rank-two completion NP-hard | extension | 5 |
| 7 | [SparseExponentialIdentitiesAreDeterministicUnderAnnouncedSubspace](../SparseExponentialIdentitiesAreDeterministicUnderAnnouncedSubspace/) | 13, 1 | Zero test for m-term power-product sums with binary exponents in deterministic P for fixed m; 13 and ERH derandomise disjoint steps | ledger | 5 |
| 8 | [LocalGlobalKernelOfTheGrothendieckRingFromHyperbolicTwists](../LocalGlobalKernelOfTheGrothendieckRingFromHyperbolicTwists/) | none / 18 + 25 | Unconditional: genus-3 Grunwald–Wang twists over ℚ(√7) give a non-nilpotent class of Ш_K₀ outside the ideal of genus-one torsor and 0-dimensional differences; listable given 18 + 25 | partly | 5–6 |
| 9 | [PointCountingMeasuresOnTheHyperbolicPartOfTheGrothendieckRing](../PointCountingMeasuresOnTheHyperbolicPartOfTheGrothendieckRing/) | 25 (+ 28 + 32) | Free basis of the hyperbolic part of K₀(Var_F) (unconditional); point counting and Mordell–Weil groups become ring homomorphisms; explicit torsion–count bounds need 28 + 32 jointly | yes | 5 |
| 10 | [LowDegreePointsCountedByFieldDiscriminant](../LowDegreePointsCountedByFieldDiscriminant/) | 23 + 34 (+ 18) | Degree-d points of discriminant ≤ X on any genus ≥ 2 curve over ℚ: ≤ G(g,d)·C·X^{1+ε}, uniformly in the curve; pointed Shafarevich sets polynomial in N_S | yes | 4.5 |
| 11 | [BoundedDegreeHeckeOrbitsAndSpecialClosuresInModularProducts](../BoundedDegreeHeckeOrbitsAndSpecialClosuresInModularProducts/) | 33 + 23 (+ 1, 29) | Hecke orbits contain ≤ I(d) points of degree ≤ d; special closures of degree-≤ d points of Y(1)ⁿ lie in an explicit finite list; uniform typical-intersection count on Hodge-generic curves | yes | 4.5 |
| 12 | [LogicalComplexityOfTheAnnouncedDiophantineStatements](../LogicalComplexityOfTheAnnouncedDiophantineStatements/) | meta | Statements 1–4, 11, 23, 32–34, 36 form a Π⁰₁ core; qualitative 25/28/37/38 are Π⁰₃; Brody clause Σ¹₁; the classified conjunction is absolute (unconditional) | meta | 3–4 |

That gives more than 20 named theorems across 12 packages. Seven packages use two or more statements in an essential way (2, 3, 5, 8, 9, 10, 11). The rest cross a single statement with an extension no earlier crossover touched, or audit the conjunction.

## The joint mechanism that recurs

**Serre uniformity (33) × uniform Mordell (23).** Statement 33 bounds which primes ℓ can divide an isogeny degree. Statement 23 bounds the exponent: a cyclic ℓ^k-isogeny gives k − j + 1 distinct points on one fixed X₀(ℓ^j). Neither statement does both. This single step gives packages 2, 3 and 11.

**Linear Subspace (13).** Through Theorem A of LinearHeightUnitEquationsAndTheSubspaceComplexityMap, statement 13 bounds S-unit cancellation linearly in the input. This moves Skolem, unit systems and sparse identities into P or NP, not merely into ELEMENTARY.

## What the conjunction still does not reach

- Ranks of elliptic curves: two-unknown equations stay Turing-equivalent to RANK along the subring axis (package 4).
- Non-split and ramified Cartan levels for small primes: the 33 + 23 method provably stops there (package 3).
- Infinite algebraic fields (ℚ^ab, ℚ^tr, ℚ^{(d)}): no new result without a Northcott-type input.
- Special varieties in Campana's sense, Schanuel and the transcendental cells: no joint non-implication beyond the earlier twist barrier.
- Abelian varieties of dimension ≥ 2: no announced statement gives large mod-p images.
- A genuinely joint ERH + Subspace complexity theorem was not found.

## Most likely wrong

- Everything in packages 1, 5, 6 and 7 rests on Theorem A of LinearHeightUnitEquationsAndTheSubspaceComplexityMap (derived from 13, unaudited).
- Standard moduli steps for X_H, X₀⁺(N) and X₀*(N) are cited, not re-proved.
- The hand-made Lean definitions (genus, general type, abelian variety) are read as the standard notions.
- Package 8's "no K-isomorphism" step relies on a finite-subgroup argument.

## Credits

The announced statements are by L. Alpöge (Dec 2026; statements only). Cited classical inputs: Larsen–Lunts, Grunwald–Wang, Mazur, Merel, Serre, Edixhoven, Pila, Mahler, Langevin, Ouaknine–Worrell line of work on the Skolem problem.
