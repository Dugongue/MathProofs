# Pell equations in families over polynomial rings: effective unlikely intersections

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

## Question

Masser and Zannier (Acta Math. 225 (2020), Theorem 1.1) proved: if D is a squarefree polynomial in x of degree 2g + 2 ≥ 6 over the function field of a curve C over Q̄, P_D is the point ∞⁺ − ∞⁻ on the Jacobian J_D, P_D is not torsion and no elliptic curve in J_D contains a positive multiple of P_D, then Pell's equation A² − D(c)B² = 1, B ≠ 0, is solvable in C[x] for only finitely many c ∈ C(C). In their remark after the theorem they state that which case of the theorem holds is effectively decidable, but that in the finite case nobody yet knows how to find the set effectively.

Over C[z], a "Pell equation with a constant parameter on a curve" is a system whose generic fibre has dimension 2. Earlier packages (PolynomialPointsOnTwistedTori, ProductsOfPellToriOverPolynomialRings, PellExponentialLinksOverPolynomialRings) settled dimension ≤ 1 and left dimension 2 open. What do the announced effective Zilber–Pink and torsion statements give here?

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1 | In the Kuga variety over A_g (with level), the points (c, P_{D(c)}) with P_{D(c)} torsion are **optimal** points of the curve traced by the section, exactly in Masser–Zannier case (a). In case (b) they are not optimal unless the base point is more special, and for g = 1 never. This reproduces the trichotomy | PROVED (uses Pink's description of special subvarieties of Kuga varieties, KNOWN) |
| Thm 2 | In case (a), the finite set T of c with Pell solvable is **computable** from (C, D) | CONDITIONAL on the announced statements ZilberPinkConjecture.lean / MixedShimuraBounds.EffectiveBound and TorsionConjecture.lean / Torsion (Alpöge and coauthor, Dec 2026; statements released without proof) |
| Cor 3 | The decision problem "is there c ∈ C(C) with A² − D(c)B² = 1, B ≠ 0 solvable in C[x]?" is decidable for every squarefree D of degree ≥ 6 over Q̄(C) | CONDITIONAL, as Thm 2 (cases (b), (c) use the effective case distinction of Masser–Zannier) |
| Cor 4 | Fibre dimension 2 over C[z]: the class "constant point on a curve × one Pell torus" is decidable, also with arbitrary jet conditions in case (a) | CONDITIONAL, as Thm 2; jets in cases (b), (c) OPEN |
| Prop 5 | Products of two Pell tori with one polynomial jet link (a_i² − (z² − 1)b_i² = 1, (z − 1)h = P(b_1, b_2)) are decidable | CONDITIONAL on the announced statement EffectiveMordell.lean / CurveHeights.Plane, plus KNOWN effective results for genus 0 and 1 |
| — | Products of two tori with exponential links (two-exponent exponential–polynomial equations) | OPEN |

## Known versus new

- KNOWN: Masser–Zannier finiteness (ineffective); Pink's classification of special subvarieties; Binyamini (Forum Math. Pi 2022) gives an effective, polynomial-time version for two sections of a square of an elliptic family, which does not cover simple Jacobians of genus ≥ 2.
- NEW (conditional): the effective computation in Theorem 2, by the chain "count bound for optimal points ⇒ Galois orbits of bounded size ⇒ bounded torsion order ⇒ finite elimination". The announced Zilber–Pink bound by itself is a count, with no height bound, so it does not decide anything alone; the Galois step turns the count into a degree bound.
- Reverse direction: the defect computation of Lemma 1 agrees with every case of Masser–Zannier's theorem, including their "local-to-global" counterexamples in genus 1. This is a consistency check of the announced Zilber–Pink statement on a known theorem.

## Weakest step

Computing an upper bound for the weight δ in which the curve V is cut out by the automorphic forms of the Lean statement. This needs an explicit model of the Kuga variety by modular and Jacobi (theta) forms. It is classical in principle, but we did not write it out. Second: we read the Lean definitions (Lie-lattice data, frames, forms with characters) as encoding Pink's mixed Shimura varieties; we did not check that encoding in detail.

## Open questions

1. Cases (b), (c) with jet conditions: a one-parameter family of exponential conditions in the Pell exponent. Is that decidable?
2. Non-squarefree D (generalised Jacobians, Ribet sections, Bertrand's counterexample): the mixed Zilber–Pink statement applies, but the defect computation has to be redone.
3. An unconditional effective Theorem 2, for example by extending Binyamini's foliation point counting from squares of elliptic curves to simple Jacobians.
4. Products of two Pell tori with exponential links.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. D. Masser and U. Zannier (Pell's equation in families, Acta Math. 2020). R. Pink (mixed Shimura varieties and the Zilber–Pink conjecture). P. Habegger and J. Pila (optimal subvarieties). G. Binyamini (point counting for foliations). J. Denef (Pell over polynomial rings). A. Baker and J. Coates (integral points in genus 1). D. Poulakis and E. Voskresenskaya (integral points in genus 0). N. Abel, P. Chebyshev (Pell over polynomial rings and torsion).

Proofs: [Proof.md](Proof.md).
