# Pell equations in families over polynomial rings, with jet conditions

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

## Question

Fix a squarefree D(c, x) whose coefficients are functions of a parameter c on a curve over a number field. Over C[z], consider the systems "c is a constant point of the curve; A² − D(c, z)B² = 1 with B ≠ 0; finitely many jet conditions (z − z_i)^{M_i} h_i = Q_i(c, z, A, B)". Their generic fibre has dimension 2.

The companion package PellFamiliesOverPolynomialRingsEffectiveUnlikelyIntersections decided this class in Masser–Zannier case (a), conditionally on announced Zilber–Pink and torsion statements. It left cases (b) and (c) with jets open. Recall the cases:
- (a) P_D = [∞⁺ − ∞⁻] is generically non-torsion and lies in no elliptic curve;
- (b) a multiple of P_D lies in an elliptic curve E_D ⊂ J_D;
- (c) P_D is generically torsion.

This package settles case (c) unconditionally. It settles case (b) with value conditions conditionally on the announced Zilber–Pink statement. It locates exactly what remains in case (b).

## Results

| # | Statement | Status |
|---|---|---|
| Prop 1 | In case (c), jet conditions on ±ε_c^n are, on a computable dense open set of parameters, finite disjunctions of conjunctions of: a parity condition; multiplicative conditions α(c)^n = κ(c) (leading coefficients at split points); linear conditions n·ℓ(c) = λ(c) (log-coefficients, and all conditions at ramified points) | PROVED (family version of the ball decomposition of PolynomialPointsOnTwistedTori; spreading out sketched) |
| Thm 2 | **Case (c) with arbitrary jet conditions is decidable** | PROVED, unconditional. Inputs: Mason's abc for function fields, the height machine on curves, Masser/Ge relation lattices, and the effective form of Maurin's theorem (Habegger) |
| Cor 3 | The fibre-dimension-2 class "constant point on a curve × one Pell torus, with jets" over C[z] is decidable in cases (a) and (c) (case (a) conditionally); only case (b) remains | Case (c) PROVED; case (a) CONDITIONAL as in the companion package |
| Thm 4 | Case (b) with one value condition at a split point (A(z_b), B(z_b) prescribed), under a non-degeneracy hypothesis (ND) on the generalised-Jacobian section: finitely many parameters, all computable | CONDITIONAL on the announced statement ZilberPinkConjecture.lean (MixedShimura.ZilberPink and MixedShimuraBounds.EffectiveBound) (Alpöge and coauthor, Dec 2026; statement released without proof), plus KNOWN Silverman–Tate |
| Remark | Defect counts in the announced framework predict "infinite" in case (c) and "finite" in case (b) for a value condition, matching Theorems 2 and 4 | Consistency check of the announced statement, PROVED |
| — | Case (b) with higher-order or ramified jets: torsion-type conditions in additive (vectorial) extensions, outside mixed Shimura varieties and hence outside the announced statement | OPEN, exact reduction given |
| — | Case (b) degenerate (ND fails, Ribet-type sections) | OPEN; reduces to relative Manin–Mumford for semiabelian surface schemes |

## Mechanism

- In case (c), solutions are ±ε_c^n for a family ε of units of fixed degree. A jet condition is semilinear in n for each fixed c, as shown in PolynomialPointsOnTwistedTori. In the family it becomes either "α(c)^n = κ(c)" (multiplicative) or "n·ℓ(c) = λ(c)" (additive).
 - An additive condition pins n to an algebraic function ν(c). The height machine then bounds n whenever a multiplicative condition is also present.
 - One multiplicative condition always has solutions for large |n|, by Mason's abc: α^n κ^{-1} − 1 cannot stay a unit as its degree grows.
 - Two or more independent multiplicative conditions place a curve in subgroups of codimension ≥ 2 of a torus, where Maurin's theorem, in its effective form, gives a finite computable set.
- In case (b), a value condition says kP̃_c = Q_c in the generalised Jacobian (a G_m-extension) with modulus at the two points over z_b. The solutions are optimal points of a curve in a Kuga–Poincaré mixed Shimura variety: their defect is ≤ dim(base) + 1, against at least dim(base) + 2 for the curve. The announced count then bounds their number, Galois invariance bounds their degree, Silverman–Tate bounds their height, and Northcott finishes.

## Known versus new

- KNOWN: the Masser–Zannier trichotomy; Barroero–Capuano for families of abelian varieties and Pell; Maurin's theorem and the proof of Bombieri, Habegger, Masser and Zannier; Habegger's effective height bounds on tori; Bertrand on generalised Jacobians and Pellian polynomials; Bertrand–Masser–Pillay–Zannier on relative Manin–Mumford for semiabelian surfaces; Barroero–Kühne–Schmidt on curves in semiabelian varieties.
- NEW (as far as a literature search showed): the reduction of jet conditions in families to parity, multiplicative and additive conditions (Prop 1); the unconditional decidability in case (c) (Thm 2); the generalised-Jacobian formulation of value conditions in case (b) and its conditional effective solution (Thm 4).

## Weakest step

1. Prop 1: uniformity of the ball decomposition over a dense open set of parameters (constructibility, sketched).
2. Thm 4: optimality uses Pink's classification of special subvarieties for the biextension-type mixed Shimura variety, quoted. As in the companion package, a computable weight bound for the curve in the Lean model is needed and was not written out.

## Open questions

1. Case (b) with jets of order ≥ 2 or at ramified points: relative Manin–Mumford for additive extensions of elliptic schemes, and its effective form.
2. Case (b) when (ND) fails: recognise Ribet-type sections algorithmically.
3. Products of two Pell tori with exponential links: still open, and not touched here.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. D. Masser and U. Zannier (Pell's equation in families). F. Barroero and L. Capuano (unlikely intersections in families of abelian varieties and the polynomial Pell equation). G. Maurin; E. Bombieri, P. Habegger, D. Masser and U. Zannier (a note on Maurin's theorem); P. Habegger (effective height upper bounds on algebraic tori). D. Bertrand (generalised Jacobians and Pellian polynomials); D. Bertrand, D. Masser, A. Pillay and U. Zannier (relative Manin–Mumford for semiabelian surfaces); F. Barroero, L. Kühne and H. Schmidt (curves in semiabelian varieties); H. Schmidt (additive extensions). R. Pink (mixed Shimura varieties). R. C. Mason; W. D. Brownawell and D. Masser (function-field abc). J. Silverman and J. Tate (specialisation and variation of canonical heights). D. Masser and G. Ge (multiplicative relations). J. Denef.

Proofs: [Proof.md](Proof.md).
