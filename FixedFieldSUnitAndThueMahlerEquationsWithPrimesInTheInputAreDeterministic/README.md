# S-unit and Thue–Mahler equations over a fixed number field, with the primes in the input, in deterministic polynomial time

**Status: informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 1 (ExtendedRiemannHypothesis) and 13 (EffectiveSubspace). The derivations are proved. Two cited algorithmic theorems are used: Rónyai's GRH factoring theorem, quoted from the introduction of arXiv 0811.3165 (opened), and Schoof's square-root algorithm (cited by name). Results marked "unconditional" use no announced statement.

## Question

Over ℚ, S-unit equations with the primes of S in the input are in P for a fixed number of terms m and primes s, given 13 (Theorem B of LinearHeightUnitEquationsAndTheSubspaceComplexityMap). The same holds given abc (SUnitEquationsWithPrimesInTheInputComplexityWindow). Over a fixed number field K ≠ ℚ two independent difficulties appear:

- **heights:** how large the exponents of a solution can be;
- **splitting:** how to find the prime ideals of K above an input prime p. This means factoring the defining polynomial modulo p, which is randomised polynomial time but not known to be deterministic.

We show that statement 13 resolves the first, statement 1 resolves the second, and each difficulty is genuinely present.

## Setting

Fix a number field K = ℚ(θ), with f the minimal polynomial of θ, and fix m and s. Input: a_1, …, a_m ∈ K^* and rational primes p_1, …, p_s. S is the set of primes of O_K above the p_i.

- **SUE_K:** decide whether Σa_ix_i = 1 is solvable in (O_S^×)^m, and list its non-degenerate solutions.
- **SUG_K:** output a basis of O_S^× modulo torsion.
- **SPLIT_K:** given p, output the prime ideals of O_K above p.
- **TM_F**, for a fixed binary form F of degree ≥ 3 with nonzero discriminant: given the primes, list all solutions of F(x, y) = ±p_1^{z_1}⋯p_s^{z_s} with gcd(x, y) = 1.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Equivalence.** SUG_K and SPLIT_K are deterministic polynomial-time equivalent, for every fixed K. Given 13, SUE_K and TM_F (with K = ℚ(root of F)) are in deterministic polynomial time relative to SPLIT_K. If S is given by its prime ideals, SUE_K is in deterministic polynomial time given 13 alone | equivalence unconditional; rest proved from 13 |
| 2 | **Given 13 alone:** SUE_K, SUG_K and TM_F are in ZPP (Las Vegas polynomial time, zero error), via Cantor–Zassenhaus splitting | proved from 13 |
| 3 | **Given 1 + 13: SUE_K and TM_F are in deterministic polynomial time (FP) for every fixed K, F, m, s** | proved from 1 + 13 |
| 4 | For K quadratic, 13 alone suffices for FP: SPLIT_K is a square root of the discriminant mod p, deterministic by Schoof for fixed D | proved from 13 + Schoof (cited) |
| 5 | **The exponent side needs a Subspace-strength input.** An FP algorithm listing TM_{xy(x+y)} would imply log c ≤ Q_s(log rad(abc)), for a polynomial Q_s, for every abc triple with ω(abc) ≤ s. Unconditional bounds are exponential in log of the largest prime. By contrast, Thue equations F(x, y) = m with fixed F and factored m of bounded ω are in FP given 1 alone, because their heights are polynomial in log m unconditionally (Baker–Bugeaud–Győry) | proved; the contrast uses cited unconditional bounds |
| 6 | **The splitting side needs a derandomisation input.** If h_K = 1, finding a root of f mod p (when one exists) is deterministic polynomial-time equivalent to the search for γ ∈ O_K with N(γ) = ±p. Any deterministic polynomial-time S-unit group algorithm over K with rational-prime input yields deterministic root finding for f. To our knowledge, unconditional deterministic root finding is not known for any non-abelian K. The GRH-free methods of arXiv 0811.3165 give only a factor or an automorphism | proved (reductions unconditional); openness as cited |

## Why both statements are needed

| Problem (fixed K, m, s) | unconditional | 13 alone | 1 alone | 1 + 13 |
|---|---|---|---|---|
| SUE_K, m = 2 | exponential (Baker: exponents ≲ poly(P), P = largest prime) | ZPP | exponential | **P** |
| SUE_K, m ≥ 3 | no algorithm known | ZPP | no algorithm known | **P** |
| TM_F | exponential (Bugeaud–Győry) | ZPP | exponential | **P** |
| SUG_K | ZPP | ZPP | P | P |
| Thue F = m, factored m, ω(m) ≤ w | ZPP | ZPP | P | P |
| SUE_K, S given by prime ideals | exponential | P | exponential | P |

Statement 13 turns the exponent range from poly(P) into poly(log P). Statement 1 removes the only randomised step, which is splitting. No row reaches P without both, except where one difficulty is absent: prime-ideal input, the quadratic case, or Thue with known exponents.

## Prior art

- Over ℚ: LinearHeightUnitEquationsAndTheSubspaceComplexityMap, Theorem B (13), and SUnitEquationsWithPrimesInTheInputComplexityWindow (abc).
- TM in NP: IntegralPointsThueMahlerAndTwoUnknownComplexity.
- The ledger AnnouncedERHAndTheRandomisedStepsOfRecentPackages, Result E, records Evdokimov's quasi-polynomial GRH factoring. For fixed degree that bound is polynomial, which is what is used here (through Rónyai's sharper fixed-polynomial statement).
- **New here:** the fixed-field results with rational-prime input, the SUG ≡ SPLIT equivalence, and the accounting table.

## Open questions

1. Does *listing* SUE_K (without the group) require SPLIT_K? Is there a reduction from root finding to solving unit equations?
2. For which abelian K is SPLIT_K deterministic unconditionally? Schoof covers quadratic fields, and Pila's method covers some cyclotomic cases (cited by name).
3. Is SUE_K with s in the input NP-hard? Listing is impossible in polynomial time, since the number of solutions can be exp(s^{2−√2−ε}) (Konyagin–Soundararajan, via the earlier package).

## Credits

L. Alpöge and coauthor, announced statements (ExtendedRiemannHypothesis.lean, EffectiveSubspace.lean), December 2026. L. Rónyai (factoring modulo p in time polynomial in the Galois group under GRH), quoted from G. Ivanyos, M. Karpinski, L. Rónyai and N. Saxena, arXiv 0811.3165 (introduction, opened). R. Schoof (square roots mod p via elliptic curves), J. Pila (Frobenius and roots of unity), D. Cantor and H. Zassenhaus, E. Berlekamp, A. K. Lenstra, H. W. Lenstra and L. Lovász, H. Minkowski, A. Baker, Y. Bugeaud and K. Győry, S. Konyagin and K. Soundararajan: all cited by name. Earlier packages: LinearHeightUnitEquationsAndTheSubspaceComplexityMap, SUnitEquationsWithPrimesInTheInputComplexityWindow, IntegralPointsThueMahlerAndTwoUnknownComplexity, AnnouncedERHAndTheRandomisedStepsOfRecentPackages, UnitEquationsOverNumberFieldsInTheInputAreInNPAndCoNP.
