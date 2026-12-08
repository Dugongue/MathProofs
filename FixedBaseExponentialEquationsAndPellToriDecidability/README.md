# Fixed-base exponential equations and Pell tori: the decidability edge

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

In December 2026 L. Alpöge and a coauthor announced (Lean statements, no proofs) an effective subspace theorem and
decidability of the Skolem problem. Which exponential Diophantine problems with fixed algebraic bases do they decide,
and where exactly does multiplication, and hence undecidability, come back? Application: Pell tori over polynomial
rings, where fibre dimension r is an r-unknown fixed-base exponential problem and the least undecidable fibre dimension
μ is only known to satisfy 2 ≤ μ ≤ 11.

Language: equations Σ P_i(n) Π_j γ_j^{L_{ij}(n)} = 0 in n ∈ Z^m, fixed algebraic bases γ_j; e = degree of the exponents,
k = number of unknowns in the coefficients.

## Results

| # | Statement | Status |
|---|---|---|
| Thm A | Constant coefficients, linear exponents: every solution set is an effectively computable finite union of cosets in Z^m (effective Laurent); Boolean and Presburger combinations decidable | KNOWN-IMPLICATION, CONDITIONAL on `EffectiveSubspace.lean` |
| Thm B | Quadratic exponents: undecidable (2^{xy} = 2^z encodes multiplication). Linear exponents plus N quadratic two-term equations is at least as hard as linear systems with N products, so the edge is exactly the exponent degree, with the multiplicative-complexity threshold counting the quadratic equations | PROVED (elementary) |
| Thm C | One unknown, polynomial coefficients (Skolem type) over any number field, Boolean combinations: decidable | CONDITIONAL on `SkolemProblem.lean` (SkolemZeroSet) or `EffectiveSubspace.lean` |
| Prop C′ | Same with a base group of rank ≤ 1 | PROVED (height argument) |
| Thm D | Constant coefficients, linear exponents, base group of rank ≤ 2, any number of unknowns: decidable. Corollary: Skolem is decidable for recurrences of any order whose roots generate a group of rank ≤ 2 | PROVED, unconditional (Bombieri–Gubler Thm 5.4.5) |
| Thm E | Pell-exponential systems over k[z] that use only split points (no index-visible ramified conditions): decidable in fibre dimension ≤ 2 unconditionally, and in every fibre dimension conditional on `EffectiveSubspace.lean`. So undecidability below fibre dimension 11 must come from the ramified points | (i) PROVED; (ii) CONDITIONAL |
| Thm F | Fibre-dimension-2 systems with one effective index (n_1 = n_2): decidable | PROVED |
| Prop G | A single Pell-exponential link R(n_2, X_{n_1}(m), Y_{n_1}(m)) = 0: solution set effectively described | CONDITIONAL on the announced effective Siegel statement (`EffectiveMordellSharp.lean`); sketch |
| Conjecture | Fibre dimension 2 (all conjunctions of base equations, links and split equations) is decidable conditional on the announced effective Siegel statement | OPEN (checked on the main families only) |

Boundary table (Proof.md §6): k = 0, e = 1 decidable (conditional; rank ≤ 2 unconditional); k ≤ 1, m = 1 decidable
(conditional); k = 1, m = 2 contains divisibility between recurrence terms (OPEN); e = 2 undecidable; k ≥ 11
undecidable.

## Known versus new

Theorem A is the effective form of Laurent's theorem, a known consequence of an effective subspace theorem; Theorem C
is the folklore "effective subspace ⇒ Skolem". Theorem B is elementary. Theorem D is immediate from Bombieri–Gubler
but we have not seen it stated for Skolem. New: the exact edge (exponent degree; the k = 1, m = 2 cell) and the
application to Pell tori over polynomial rings (Theorems E, F), which locates any undecidability in fibre dimension
< 11 at the ramified points.

## Weakest step

Theorem A depends on the sketched effective S-unit induction in the companion package
AnnouncedSkolemAndPositivityStatementsConsistency (Prop 4.1). Proposition G is a sketch.

## Open questions

- Is "there exists s with g_1(s) | g_0(s)" (two integer recurrences) decidable, conditionally on the announcement?
- Fibre dimension 2 over k[z] in full (the conjecture above).
- Does linear-exponent FBEP plus one or two quadratic two-term equations stay decidable (compare: two-product systems
  are decidable)?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. M. Laurent; E. Bombieri and
W. Gubler; A. Bérczes, J.-H. Evertse, K. Győry, C. Pontreau; J.-H. Evertse and K. Győry; D. Masser; G. Ge; P. Corvaja
and U. Zannier; Z.-W. Sun; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich; J. Denef. Builds on repository packages
PellExponentialLinksOverPolynomialRings, ProductsOfPellToriOverPolynomialRings, PolynomialPointsOnTwistedTori,
TwoUnknownEquationsAndMordellWeilRanks.

Proofs: [Proof.md](Proof.md).
