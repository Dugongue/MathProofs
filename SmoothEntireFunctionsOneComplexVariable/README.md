# SmoothEntireFunctionsOneComplexVariable

**Status: written proof, not independently audited.** All arguments are elementary apart from Picard's little theorem, Denef's theorem on polynomial rings and the Nullstellensatz. No priority claimed; literature search was light.

## Question

Hilbert's tenth problem (language {0, 1, +, ·, z}, or coefficients in Q̄[z]) for rings of functions of one complex variable between C[z] and C(C, C): entire functions O(C), real-analytic functions C^ω (in x, y), smooth functions C^∞. Continuous functions C(C, C) are decidable (package `ContinuousComplexFunctionsOneVariable`); O(C) is a well-known open problem. Do C^∞ and C^ω behave like C(C, C)? Which systems can separate the rings?

## Results

| Claim | Status |
|---|---|
| **Theorem A.** If the generic fibre of the system over C(z) is finite (e.g. one unknown), the system is solvable in some ring between C[z] and C(C, C) iff it is solvable in Q̄[z]; this is decidable. Continuous solutions of such systems are automatically polynomials | PROVED |
| **Remark A.2.** Every system separating two rings of the interval (Picard-type gaps, any undecidability reduction for O(C)) has positive-dimensional generic fibre | PROVED |
| **Theorem B (Hölder ladder).** For coprime m, n ≥ 2, a^m b^n = z is solvable by 1/(m+n)-Hölder functions but by no functions Hölder of exponent > 1/(m+n) at 0; in particular not in Lipschitz, C^1, C^∞, C^ω, O(C) | PROVED |
| **Proposition C.** The Picard system (u, 1 − u units, u(0) = 2, u(1) = 3 by divisibility) is solvable in C^ω with u = 2 + z + abs(z)² abs(z − 1)², but not in O(C) | PROVED |
| **Corollary D.** H10 over C[z, z̄] = C[x, y] with the constant z is undecidable (Denef) | PROVED |
| **Corollary E.** Sol(C[z]) ⊊ Sol(O(C)) ⊊ Sol(C^ω) ⊆ Sol(C^∞) ⊊ Sol(C(C, C)). So C^∞ and C^ω do **not** agree with C(C, C) | PROVED |
| H10 over O(C), C^ω, C^∞ | OPEN |
| Sol(C^ω) = Sol(C^∞)? | OPEN |

## Method

- Theorem A: a continuous function satisfying a nonzero polynomial equation over C[z] coincides locally with a holomorphic branch off a finite set, so it is entire, and the root bound gives polynomial growth. A degree bound turns solvability into a Nullstellensatz question over Q̄.
- Theorem B: winding numbers force a(0) = b(0) = 0, and then |z| = |a|^m |b|^n caps the Hölder exponent; the continuous solution is a = |z|^{1/(m+n)} (z/|z|)^k, b = |z|^{1/(m+n)} (z/|z|)^l with mk + nl = 1.
- Proposition C: an explicit polynomial in x, y omitting 0 and 1 and meeting the divisibility conditions.

## Open questions

1. Is H10 over C^∞(C) or C^ω(C) (constant z) decidable? The continuous criterion is local-to-global via Milnor fibres; a smooth analogue would need a decidable local criterion for smooth sections through singular points (Theorem B shows a Lipschitz-type rate condition is necessary).
2. Does some system separate C^ω from C^∞ (flat functions, zero divisors)?
3. O(C): by Remark A.2 and the continuous package, a hardness proof needs a non-recursive set of positive-dimensional-fibre systems that are continuously (even real-analytically) solvable but killed by holomorphic rigidity (Picard, Borel, Nevanlinna).
4. Which Hölder exponents are thresholds: is every α in (1/5, 1] equivalent to Lipschitz?

## Credits

- Denef (1978), polynomial rings. Pheidas–Vidaux (arXiv 1711.09412), Pasten (arXiv 2406.12791), Garcia-Fritz–Pasten (arXiv 2004.00612): entire and meromorphic settings.
- Picard's little theorem. Regularity of continuous roots: Parusiński–Rainer and others (arXiv 1705.10492, arXiv 2410.01321).
- Earlier packages of this repository: `ContinuousComplexFunctionsOneVariable`, `EntireFunctionsHilbertTenth`, `HilbertTenthSandwichFunctionRings`.

See [Proof.md](Proof.md).
