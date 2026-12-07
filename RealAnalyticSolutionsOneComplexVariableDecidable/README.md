# RealAnalyticSolutionsOneComplexVariableDecidable

**Status: written proof, not independently audited.** Cited inputs: Artin approximation (1968), Ax–Kochen–Ershov decidability of R((t)), openness of normal fibres (EGA IV), Thom–Mather/Verdier/Hardt bifurcation sets, and Theorem A of the earlier package `RealAnalyticSectionsHolomorphicGermCriterion`. No priority claimed.

## Question

This is Hilbert's tenth problem with the constant z over C^ω(C), the ring of real-analytic complex-valued functions on the plane. The earlier package left a gap: (HG) for a resolution is sufficient for a C^ω solution, and (HG) for a component is necessary. It asked whether the component condition is sufficient, and whether there are C^ω solutions that pass through the singular locus in a way that cannot be lifted.

## Results

| Claim | Status |
|---|---|
| **Lemma 1.** A real-analytic section not contained in Sing(W) lifts uniquely to a real-analytic section of the normalisation of W | PROVED |
| **Lemma 2.** For generic z, the connected components of the regular part of W_z correspond bijectively to the components of the normalised fibre | PROVED (cites EGA IV openness of normal fibres) |
| **Theorem 2 (exact criterion).** V is C^ω-solvable ⇔ some member W of a finite, computable tree T(V) (components, then horizontal components of their singular/critical loci, recursively) satisfies the regular-part criterion (HG♮)(W) | PROVED |
| **Theorem 3.** (HG♮) is decidable, via a first-order sentence over R((r)) and Ax–Kochen–Ershov, so **H10 over C^ω(C) with constant z (coefficients in Q̄) is decidable** | PROVED (cited decidability inputs) |
| **Theorem 4.** w² = z(y² − z + 1)² is irreducible, satisfies (HG), has no C^ω solution, and has a C^∞ solution. So (HG) for a component is **not** sufficient, and C^∞ ≠ C^ω already for an irreducible equation in two unknowns | PROVED (elementary) |
| Real-analytic solutions that need a non-liftable passage through the singular locus | KILLED (they always lift to the normalisation) |

## Method

A real-analytic germ in two real variables lives in a regular, hence normal, local ring. So a section cannot switch analytic branches at a singular point and lifts to the normalisation. Generic fibres of the normalisation are normal, so removing the singular locus does not disconnect them. At an atypical point, an Artin approximation Ũ(ζ, ω) of the Taylor series is sliced at a generic constant ω = c, which gives a holomorphic germ in the right class that avoids the singular locus. Membership in the germ sets becomes a sentence over the ordered field R((r)), which is decidable.

## Open questions

1. Make the computation of the bifurcation set and transports for W^♮ explicit with complexity bounds.
2. Real-analytic functions on other real surfaces (for example C^ω of an annulus or of a compact Riemann surface, where Theorem A's approximation step needs a different global input).
3. C^k for finite k in one complex variable.

## Credits

- M. Artin (approximation); J. Ax, S. Kochen, Yu. Ershov and J. Pas (model theory of henselian fields); A. Tarski, M. Presburger, G. Collins; A. Grothendieck (EGA IV); J.-L. Verdier and R. Hardt (bifurcation sets); P. Gianni, B. Trager and G. Zacharias (primary decomposition).
- Earlier packages of this repository: `RealAnalyticSectionsHolomorphicGermCriterion`, `SmoothSectionsHolomorphicGermCriterion`, `RealAnalyticVersusSmoothOneComplexVariable`, `ContinuousComplexFunctionsOneVariable`, `SmoothSolutionsAllFibreDimensions`.
- A web search for the companion package (2026-12-07) found no treatment of Hilbert's tenth problem for real-analytic functions of one complex variable.

See [Proof.md](Proof.md).
