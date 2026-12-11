# Hilbert's twelfth problem: six results, 2026-12-11

Index of six packages on Hilbert's twelfth problem (explicit class field theory). Taken together they map which parts of K^ab are reachable by which tools, and why the classical cases (ℚ and imaginary quadratic K) are special.

Status: written proofs, not independently audited. No new case of the archimedean Stark conjecture is proved.

## Packages

| Package | Main statement | Regime | Score |
|---|---|---|---|
| [TwoPrimesSufficeForBrumerStarkClassFieldTheory](../TwoPrimesSufficeForBrumerStarkClassFieldTheory/) | For totally real F, Brumer–Stark units at two fixed primes 𝔭 ≠ 𝔮 plus n square roots generate F^ab. One prime never suffices, so two is sharp. Effective auxiliary conductor (at most n+2 extra primes). | p-adic, totally real (from Dasgupta–Kakde) | 5 |
| [ArchimedeanRankOneStarkIsPiZeroOne](../ArchimedeanRankOneStarkIsPiZeroOne/) | The archimedean rank-one abelian Stark conjecture reduces to ray class instances and is a single Π⁰₁ sentence, equivalent to the unsolvability of one Diophantine equation over ℤ and over ℚ. | archimedean, logical form | 3 |
| [CMFieldAbelianResidueIsLocalSigns](../CMFieldAbelianResidueIsLocalSigns/) | New self-contained proof that Gal(K^ab/K^CM) = art_K(V) for CM K (Wei's theorem). Gal(K^ab / K^CM·F^ab) ≅ E/{±1} (local sign vectors of constant norm), an infinite elementary abelian 2-group when [F:ℚ] ≥ 2. | CM fields | 3 |
| [SubfieldAndCMReductionDichotomyForHilbertTwelve](../SubfieldAndCMReductionDichotomyForHilbertTwelve/) | CM theory plus all proper subfields reaches K^ab up to finite exponent iff a permutation deficiency d(K) = 0. Otherwise the residue has infinite ℓ-rank for every ℓ. d = 0 for CM fields; d = 2 for complex cubics. | general K | 4 |
| [EllipticModularValuesHilbertTwelveNoGo](../EllipticModularValuesHilbertTwelveNoGo/) | Values of exp(2πiz) and all elliptic modular functions at algebraic points generate exactly the compositum of all imaginary quadratic K'^ab. Over any other K, the gain beyond the CM part is pro-2 and a cyclic degree-ℓ deficit exists for every odd ℓ. | function-theoretic no-go | 5 |
| [UnitRankBarrierForPolynomialTimeExplicitClassFieldTheory](../UnitRankBarrierForPolynomialTimeExplicitClassFieldTheory/) | Polynomial explicit schemes exist for ℚ and imaginary quadratic K. A scheme for any K puts the unit-twisted ray class membership problem in P. This problem is trivial exactly when the unit rank is 0. Computable-only Hilbert 12 holds for all K. | complexity | 4.5 |

## Common picture
- The classical cases are exactly unit rank 0 (complexity), exactly where elliptic modular values suffice (no-go), and the d(K) = 0 reduction covers CM fields only up to a 2-group gap (CM residue).
- For totally real F the p-adic solution needs only two primes. The archimedean form is a single Π⁰₁ statement.

## Open questions
- The archimedean Stark conjecture; whether one prime plus Gross–Stark tower data suffices.
- Explicit Kummer generators for the E/{±1} piece; the exact pro-2 gain; Siegel and Hilbert modular versions of the no-go.
- Fields with d(K) ≥ 1, starting with complex cubic fields.
- Hardness of unit-twisted ray class membership for real quadratic K; decidability of the theory of ℚ^ab.

## Credits
Dasgupta–Kakde (arXiv 2103.02516), Darmon–Vonk and Darmon–Pozzi–Vonk, Shimura, Wei, Tate, Stark, Gross, Yalkinoglu (arXiv 1105.5022), Connes–Marcolli–Ramachandran, Bhargava–Burungale (arXiv 2611.16130).
