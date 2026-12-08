# Two-unknown Pell-exponential equations over the integers

**Status: written proof, not independently audited. Results marked "using" depend on theorems announced in December 2026
by L. Alpöge and a collaborator, whose full proofs are not yet public.**

## Question

The Matiyasevich–Robinson–Davis–Putnam proof of Hilbert's tenth problem is built on one exponential relation: the Pell
values X_n(a), Y_n(a) defined by X_n(a) + Y_n(a)√(a² − 1) = (a + √(a² − 1))^n. Here both the base a and the index n
are unknowns. MRDP needs that relation plus several auxiliary unknowns. What happens with no auxiliary unknown at all,
that is, for one equation

  P(a, n, X_n(a), Y_n(a)) = 0,  P ∈ Z[A, N, X, Y],  (a, n) ∈ Z²?

We work with any polynomial Pell family: D ∈ Z[t] and a unit ε(t) = A(t) + B(t)√D(t) with A, B ∈ Z[t],
A² − DB² = 1, B ≠ 0. Examples: D = t² − 1 (the MRDP family), t² ± 2, t² + 1 (norm −1 variant). The proof also covers a
rational base: E(t)^n with E ∈ Z[t] non-constant, so equations P(t, n, t^n) = 0 are included.

Notation. PE(ε): given P, decide whether P(t, n, X_n(t), Y_n(t)) = 0 has a solution (t, n) ∈ Z². D_2(Z): decide
whether f(x, y) = 0 has a solution in Z². D_2*(Z): the same, with a given finite set of points excluded.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Dominance reduction. From P one computes N₀, a finite set of points F, a finite set of exceptional values T_bad of t, and a plane curve Γ = {g(t, n) = 0} with this property: the solution set is the set of solutions with \|n\| ≤ N₀ or t ∈ T_bad (finitely many one-variable problems, all decidable), together with all points of Γ(Z) with D(t) ≠ 0, together with the points of F that satisfy the equation. N₀ is explicit, does not depend on t, and is O(δ(1 + deg D)(H + log‖D‖ + δ)) for P of total degree δ and coefficient height H | PROVED, unconditional, elementary |
| Thm 2 | Exact equivalence. D_2(Z) ≤_m PE(ε) ≤_m D_2*(Z), uniformly in ε. So one exponential relation between a base and its index adds nothing beyond a second Diophantine unknown | PROVED, unconditional |
| Cor 3 | PE(ε) is decidable for every polynomial Pell family and every rational base E(t), uniformly in the data, and every solution set is computable: a finite list plus the integer points of finitely many genus-0 curves with at most two places at infinity | PROVED using the announced `AllDegrees.Siegel` (EffectiveMordellSharp.lean), through D_2*(Z) |
| Cor 3′ | Unconditional sub-case: if every irreducible component of the residual curve Γ has geometric genus ≤ 1, PE(ε) is decided without the announcement (Baker, Baker–Coates, Poulakis–Voskos) | PROVED |
| Thm 4 | Boundary. With k extra unknowns z_1, …, z_k entering polynomially: k = 0 is Thm 2; k = 1 already contains D_3(Z) (all three-unknown Diophantine equations over Z, e.g. sums of three cubes) and so is open; k ≥ 9 is undecidable (Sun's 11 unknowns). The fixed-base, two-unknown configuration P(n, z, X_n(t₀), Y_n(t₀)) is decidable using `AllDegrees.Siegel` when P does not involve n; when P involves n polynomially it is OPEN | PROVED (k = 0, k ≥ 9, n-free fixed base); OPEN otherwise |
| Cor 5 | The least number of unknowns in which the Pell-exponential language over Z (base, index, auxiliary unknowns) is undecidable is between 3 and 11 | PROVED using `AllDegrees.Siegel` (lower bound); upper bound KNOWN |

## Known versus new

Known: the growth (dominant-root) argument for one-variable exponential polynomials with a fixed base; MRDP and Pell
values as the source of exponential definability; integral points on curves (Siegel, Baker, Baker–Coates,
Poulakis–Voskos); Sun's 11-unknown theorem; D_2(Z) decidable from effective Siegel (companion package
TwoUnknownEquationsAndMordellWeilRanks).

New, as far as our search went: the uniform reduction when the base itself is an unknown (Thm 1). The key point is that
the dominance bound N₀ is independent of t, because the leading coefficient is an element u + v√D(t) of a quadratic
order with nonzero integer norm, and the base grows at least like |t|^(1/2). Also new: the exact equivalence with D_2(Z)
(Thm 2) and the k = 1 boundary. We found no statement of decidability for P(t, n, t^n) = 0 or for the MRDP relation with no
auxiliary unknown. Both are elementary and may be folklore.

## Weakest step

Thm 2 places PE(ε) between D_2(Z) and D_2*(Z) (two-unknown equations with finitely many excluded points). We do not show
D_2*(Z) ≤ D_2(Z) unconditionally. Using the announced Siegel statement both are decidable, so Cor 3 is unaffected. In
Cor 3 the genus-0 components with ≤ 2 places at infinity use the Poulakis–Voskos parametrisation, which is cited, not
re-derived.

## Open questions

1. Fixed base, index in the coefficients: P(n, z, ε^n) = 0 with P genuinely depending on n. This is the
   Corvaja–Zannier "f(aⁿ, y) = 0" setting with polynomial coefficients in n.
2. One auxiliary unknown, k = 1: is PE_1(ε) ≡ D_3(Z)? Or does the exponential add power at level three?
3. Number-field version, t ∈ O_K: the dominant embedding can change with t, and the norm lower bound must then use all
   archimedean places.
4. Several bases in the same index, P(t, n, ε_1(t)^n, ε_2(t)^n): ties |ε_1^j ε_2^k| ~ |ε_1^{j'} ε_2^{k'}| as t → ∞ make
   the dominance argument fail when n ≍ t.

## Credits

- L. Alpöge and collaborator, announced December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet
  public): `AllDegrees.Siegel` in EffectiveMordellSharp.lean.
- Y. Matiyasevich; M. Davis, H. Putnam, J. Robinson (MRDP and Pell values); J. Denef.
- C. L. Siegel; A. Baker; A. Baker and J. Coates; D. Poulakis and E. Voskos; C. Runge.
- Z.-W. Sun (11 unknowns over Z); P. Corvaja and U. Zannier.
- Companion repository packages: TwoUnknownEquationsAndMordellWeilRanks, FixedBaseExponentialEquationsAndPellToriDecidability,
  PellToriFibreDimensionTwoDecidable, ThreeUnknownEquationsDecidableOutsideDegreeThree.

Proofs: [Proof.md](Proof.md).
