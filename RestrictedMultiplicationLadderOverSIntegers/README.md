# The restricted-multiplication ladder over S-integers

**Status: informal, not independently audited.**

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 13 (`EffectiveSubspace.lean`, through Theorem A of LinearHeightUnitEquationsAndTheSubspaceComplexityMap) and 16 (`EffectiveMordellSharp.lean`, `AllDegrees.Siegel`). Theorem 1 needs only 13 and is unconditional for unit rank ≤ 1. Theorem 3 is unconditional. The derivations are proved.

## Question

The flip packages of this collection showed that the units of ℤ[1/S] carry a decidable "unit gate" structure (x = 1, xy = z, x + y = z on units) for finite S, by Baker's method. They asked where the boundary lies once more of the ring is allowed. The combination-table packages asked which decidable pieces stay decidable when combined on one universe. Here the ring O = O_{K,S} of S-integers of a number field is cut into pieces:
- addition on all of O;
- multiplication restricted to units (×_{UU});
- multiplication of a unit by an arbitrary element (×_{UO});
- full multiplication (×);
- curve gates Γ_f = {(x, y) ∈ O² : f(x, y) = 0}.

We determine the positive existential theory of each combination, up to one open rung.

## Results

| # | Structure on O = O_{K,S} | Th_∃+ | Status |
|---|---|---|---|
| 1 | (O; +, U, ×_{UU}): full addition, multiplication among units | decidable, uniformly in (K, S) | proved given 13; **unconditional if rank O^× ≤ 1** (e.g. ℤ[1/p], imaginary quadratic O_K with one prime) |
| 2 | the same, plus any finite list of hyperbolic curve gates (every component defined over K has 2g − 2 + n > 0) | decidable, uniformly | proved given **13 + 16 jointly** |
| 3(b) | (O; +, U, ×_{UO}) | at least as hard as the Diophantine problem of Aff(O); for ℚ, S = {p}, at least as hard as that of BS(1, p) (open) | proved, unconditional |
| 3(a) | (O; +, ×), K = ℚ, S finite | Σ⁰₁-complete | known (cited packages) |
| 3(c) | (O; +, U, ×_{UU}), K = ℚ, S cofinite with non-inverted primes ≥ 7 | undecidable | from ScaleSetsAndTheMasterFlipLaw, Theorem 2.2 |

**Ladder (given 13).** Units multiply among themselves: decidable for every finite S. Units multiply arbitrary elements: contains the open Diophantine problem of BS(1, p). Arbitrary elements multiply: undecidable. Along the subring axis, the first rung is decidable for finite S and undecidable for cofinite S. This is the same boundary as for the unit gate structure, now with the full additive group present.

## The method of Theorem 1

1. Free (non-unit) variables enter only linearly with integer coefficients. The Smith normal form over ℤ eliminates them exactly, leaving linear equations and congruences in the unit variables.
2. Congruences modulo an integer N become coset conditions on exponent vectors, since U → (O/NO)^× is a homomorphism.
3. Each linear unit equation splits into minimal vanishing blocks. By the linear height theorem derived from 13, the ratios inside a block are S-units of computably bounded height. So the solution set is a finite union of sets cut out by multiplicative relations.
4. What remains is integer linear algebra with congruences.

For rank ≤ 1, step 3 is a gap argument with Liouville's inequality and needs nothing announced.

## Why the statements are needed jointly

- Theorem 1 for rank ≥ 2 contains the existence problem for a_1u_1 + a_2u_2 + a_3u_3 = a_0 in S-units. Baker's method handles two terms; no unconditional decision method is known for three. Statement 13 (or, plausibly, the semiabelian Vojta statement 21, whose Lean form we did not check for this use) is needed.
- A single hyperbolic gate of genus ≥ 2 already contains, uniformly in f, questions such as "is there an S-integral point with x odd?". These need effective Siegel, which is statement 16 (or 14, or 20 through Jacobians).
- No single one of the 41 statements is known to supply both. Theorem 2 is a cell of the combination table (joint expansion on one universe, two decidable inputs) that becomes decidable only with two announced statements together.

## Relation to earlier packages

- Extends Theorem 2.4 of ScaleSetsAndTheMasterFlipLaw (unit gates over ℤ[1/S], Baker) in three ways: to the full additive group, to number fields, and to linear relations of any length. It also shows that the rank-one case needs no announced input.
- Uses Theorem A of LinearHeightUnitEquationsAndTheSubspaceComplexityMap as its only route to 13. Complexity is not treated here.
- Places the open Aff(ℤ[1/S]) and BS(1, p) cells of the flip catalogue exactly one rung above a decidable structure.

## Open questions

1. Th_∃+(O; +, U, ×_{UO}) for S = {p}: decidable? It is at least DP(BS(1, p)). Is it equivalent to it?
2. Pell-type gates (genus 0 with two places at infinity) added to Theorem 1. Such a gate makes the solution set a linear recurrence orbit, and combinations become exponential-polynomial problems.
3. Infinite co-infinite S (open cell 3 of the flip index): is the first rung decidable for some such S?
4. ℤ_(2), ℤ_(3), ℤ_(5) (cofinite, small residue fields): the first rung contains UGATE, whose status is open there.

## Credits

L. Alpöge and coauthor (announced statements, December 2026). A. Baker; J.-H. Evertse, H. P. Schlickewei and W. M. Schmidt (unit equations); K. Mahler; G. Baumslag and D. Solitar; Smith normal form; the S-unit algorithms of the computational literature (cited by name). Earlier packages: ScaleSetsAndTheMasterFlipLaw, DiophantineSetsOverSubringsOfQ, UnitDilationLaw, DecidabilityTablesForRingOperations, LinearHeightUnitEquationsAndTheSubspaceComplexityMap.

Proofs: [Proof.md](Proof.md).
