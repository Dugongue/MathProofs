# Equations in three unknowns by degree: proofs

"Announced" refers to the Lean statements of L. Alpöge and coauthor (December 2026), released without proofs. We use
them only through the repository package PointsOffSpecialSubvarietiesDecidable, whose results we cite:

- (LV) Result 3 there: if W ⊂ A^M_Q is such that every geometrically irreducible closed subvariety of dimension ≥ 2 is of
  log general type, then W(O_{F,S}) ≠ ∅ is decidable uniformly in (W, F, S), and W(O_{F,S}) is the union of a finite
  computable set and the integral points of finitely many computable curves of geometric genus 0 with at most two places
  at infinity. CONDITIONAL on BombieriLangHeights.lean, `FromEquations`, component `LogarithmicHeights.Special`.
- (BL) Result 1 there: if every geometrically irreducible closed subvariety of dimension ≥ 2 of W is of general type,
  then for every number field F, W(F) is a finite computable set together with the F-points of finitely many computable
  curves of geometric genus ≤ 1; hence W(F) ≠ ∅ is decidable relative to an oracle for Mordell–Weil ranks over F.
  CONDITIONAL on the same file, component `ProjectiveHeights.Special`.

For P ∈ Z[x, y, z] of degree d write P = P_d + P_{d−1} + ⋯ (homogeneous parts), V = {P = 0} ⊂ A³, V̄ ⊂ P³ its closure
(defined by the homogenisation F(x, y, z, w)), and C_∞ = V̄ ∩ {w = 0} = {P_d = 0} ⊂ P².

## 1. The geometric input

**Lemma 1.1 (PROVED; standard adjunction).** If V̄ is smooth and C_∞ is a smooth plane curve, then (V̄, C_∞) is a smooth
pair with K_{V̄} + C_∞ = (d − 3)H. Hence V is of log general type if d ≥ 4, log Calabi–Yau (κ̄ = 0) if d = 3, and has
κ̄ = −∞ if d ≤ 2.

*Proof.* Adjunction in P³: K_{V̄} = (d − 4)H; C_∞ is the hyperplane section H. (d − 3)H is ample for d ≥ 4, trivial for
d = 3, anti-ample for d ≤ 2. A smooth hypersurface in P³ is irreducible, and the log Kodaira dimension of V = V̄ ∖ C_∞ is
computed on this smooth normal-crossing compactification. ∎

**Lemma 1.2 (PROVED).** If C_∞ is smooth, then V̄ is smooth along C_∞, for every lower-order part of P. Smoothness of V̄
and of C_∞ are decidable from the coefficients, and the set

    Σ_d = { P of degree ≤ d : deg P < d, or C_∞ singular, or V̄ singular }

is a proper Zariski-closed subset of the coefficient space.

*Proof.* At a point with w = 0, ∂F/∂x_i = ∂P_d/∂x_i for x_i ∈ {x, y, z}; if C_∞ is smooth these do not all vanish. The
singular-projective-hypersurface condition and the singular-plane-curve condition are given by resultant-type
(discriminant) equations obtained by elimination over projective space, hence closed; deg P < d is closed. Properness:
x^d + y^d + z^d − 1 lies outside Σ_d. Decidability: the Jacobian criterion via Gröbner bases. ∎

## 2. Integral points

**Theorem 2.1 (CONDITIONAL on (LV)).** Let d ≥ 4 and P ∈ O_F[x, y, z] of degree d with V̄ and C_∞ smooth. Then:
(a) whether P has a zero in O_{F,S}³ is decidable, uniformly in (P, F, S);
(b) the set of zeros in O_{F,S}³ is a finite computable set together with the integral points of finitely many computable
    curves of genus 0 with at most two places at infinity; whether it is infinite is decidable, and when finite its exact
    size is computable.

*Proof.* By Lemma 1.1 the surface V is of log general type; it is the only subvariety of dimension ≥ 2, so (LV) applies,
which gives (a) and the description in (b). For a genus-0 curve with at most two places at infinity, infinitude of its
integral points and their enumeration when finite are classical (Siegel's theorem, with the effective genus-0 algorithms
of Poulakis and of Alvanos–Bilu–Poulakis: one place at infinity, then the curve is a twisted affine line; two places,
then a Pell-type conic). ∎

**Corollary 2.2 (undecidability locus; CONDITIONAL for d ≥ 4, PROVED for d ≤ 2).** In the repository's notation, let
UL(3, d) be the smallest Zariski-closed set of polynomials of degree ≤ d in three unknowns off which solvability in Z
is decidable. Then:

| degree d | UL(3, d) | status |
|---|---|---|
| 1, 2 | empty | KNOWN (linear algebra; Siegel's decision procedure for one quadratic equation in any number of unknowns, also Grunewald–Segal) |
| 3 | unknown; UL(3, 3) is proper iff integral points on smooth log Calabi–Yau cubic surfaces (the complement of Σ_3, e.g. x³ + y³ + z³ = k) are decidable off a proper closed subset | OPEN (the announcement is silent: κ̄ = 0) |
| ≥ 4 | ⊆ Σ_d, a proper closed set; generic decidability with O(1/H) exceptions among coefficients in [−H, H] | CONDITIONAL on (LV) |

*Proof.* d ≥ 4: Theorem 2.1 and Lemma 1.2; the O(1/H) bound counts integer points of a proper closed subset of a box.
d = 3: by Lemma 1.1 the complement of Σ_3 consists of smooth log Calabi–Yau surfaces, on which no announced statement
gives information. d ≤ 2: cited. ∎

**Corollary 2.3 (value sets; CONDITIONAL on (LV)).** Let P ∈ Z[x, y, z] have degree d ≥ 4 and suppose its leading form P_d
defines a smooth plane curve. Then the value set P(Z³) ⊆ Z is decidable; the algorithm is uniform in P outside the
finitely many critical values of P. Equivalently: a three-unknown polynomial of degree ≥ 4 with an undecidable value set
must have a singular leading-form curve.

*Proof.* For k ∈ Z, the surface P = k has closure with the same curve at infinity C_∞ = {P_d = 0}, smooth by hypothesis,
so V̄_k is smooth along C_∞ (Lemma 1.2), and V_k is smooth unless k is a critical value of P: A³ → A¹, of which there are
finitely many (generic smoothness in characteristic 0). For all other k, Theorem 2.1 decides whether k ∈ P(Z³). A
finite set of exceptions does not affect decidability. ∎

Examples covered (conditionally): x⁴ + y⁴ − z⁴, x⁴ + y⁴ − 2z⁴ (indefinite; smooth Fermat-type leading form), the Klein
form x³y + y³z + z³x plus any lower-order terms. Not covered: x³ + y³ + z³ (degree 3), Markoff-type x² + y² + z² − xyz
(degree 3, leading form a triangle), product-and-Pell surfaces z²(x² − Dy²) + ⋯ (singular leading form).

## 3. Rational points: homogeneous equations in four unknowns

**Theorem 3.1.** Let X ⊂ P³ be a smooth surface of degree d over a number field F.
- d ≤ 2: X(F) ≠ ∅ is decidable (Hasse–Minkowski). KNOWN.
- d = 3, 4 (cubic and K3 surfaces): OPEN. Decidable under the conjectured sufficiency of the Brauer–Manin obstruction
  (Colliot-Thélène for rational surfaces; Skorobogatov for K3 surfaces) together with known algorithms for the Brauer
  group; none of this is announced. KNOWN-IMPLICATION.
- d ≥ 5: X(F) is a finite computable set together with the F-points of finitely many computable curves of geometric
  genus ≤ 1; so X(F) ≠ ∅ is decidable relative to RANK(F), and outright whenever X contains no curve of geometric genus
  ≤ 1 (for example, a very general surface of degree ≥ 5, by results of Clemens and Xu; the algorithm does not need to
  know this in advance). CONDITIONAL on (BL).

The same holds for the affine three-unknown problem over F: V(F) = X(F) ∖ C_∞(F), and the description above locates
the points off C_∞.

*Proof (d ≥ 5).* K_X = (d − 4)H is ample, so X is of general type and is its only subvariety of dimension ≥ 2; apply
(BL). Genus-0 curves: F-points decidable (a curve of genus 0 is a conic after a computable birational map). Genus-1
curves: F-points decidable with a rank oracle (repository package TwoUnknownEquationsAndMordellWeilRanks). ∎

## 4. Consequences for the thresholds and the solution-count ladder

**Proposition 4.1.** Let ν(Z) be the least number of unknowns in which H10(Z) is undecidable (3 ≤ ν(Z) ≤ 11 conditionally,
repository package TwoUnknownEquationsAndMordellWeilRanks). Then, conditionally on (LV):

    ν(Z) ≥ 4  ⟺  integral points on affine surfaces in A³ that are not of log general type are decidable,

and this class contains, in every degree, all surfaces whose closure or curve at infinity is singular, and in degree 3
the smooth log Calabi–Yau cubic surfaces, among them x³ + y³ + z³ = k. The lower bound cannot be raised to 4 without
deciding the sums-of-three-cubes problem.

*Proof.* ⇐: every surface in A³ is either log general type (decided by (LV), applied to each irreducible component;
components of dimension ≤ 1 are curves, decided by the effective Siegel statement used in the repository) or in the
class. ⇒: the class consists of three-unknown instances. ∎

**Proposition 4.2 (CONDITIONAL on (LV)).** On parameter families whose fibres are smooth surfaces in A³ of degree ≥ 4
with smooth curve at infinity, "the fibre has infinitely many integral points" and "the fibre has exactly k integral
points" are decidable fibrewise; "some fibre is infinite" is Σ₁ and "all fibres are finite" (finite-fold) is Π₁,
compared with Π₂ and Π₃ for general families. This extends the curve-fibre collapse of the repository package
SolutionCountLadderOnCurveFibres to these surface fibres. Fibres outside the class (singular at infinity, or degree 3)
are exactly where the repository's higher levels can live in fibre dimension 2.

*Proof.* Theorem 2.1(b) fibrewise; the quantifier over the parameter gives the levels. ∎

## 5. Self-check

- Integral versus rational: Theorem 2.1 is about integral points and needs no rank oracle; Theorem 3.1 is about rational
  points and needs RANK. Both read off the cited results of the companion package without strengthening them.
- The log general type claim uses the specific compactification V̄ ⊂ P³; log Kodaira dimension is independent of the
  smooth normal-crossing compactification.
- Corollary 2.3 needs smoothness of V_k in A³; critical values are finite because P: A³ → A¹ is a morphism of varieties
  in characteristic 0 (generic smoothness), whatever the singularities of individual fibres.
- Degree 3 is excluded because K + D = 0; degree ≥ 4 needs no hypothesis on lower-order terms beyond smoothness of V̄.
- Weakest step: the identification of the Lean predicates behind (LV) and (BL) with classical (log) general type,
  inherited from the companion package; and the cited genus-0 integral-point algorithms. Here we only add adjunction
  and elementary elimination.
