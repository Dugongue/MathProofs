# Proofs: ProductSystemsBandUnderUniformBombieriLang

## 0. Setting

We follow ProductSystemsFixedShapeBand §1. After solving the linear part over Z, an instance is

  (∗) ℓ_i(y)·m_i(y) = p_i(y), i = 1, …, n, with y ∈ Z^k,

where ℓ_i, m_i, p_i are affine forms with integer coefficients. X ⊂ A^k is the affine variety, X̄ ⊂ P^k its closure, and x₀ the homogenising coordinate. Integer solutions of the original instance correspond bijectively to integer points of (∗), and they are among the rational points of X. Put D = k − n. "Generic" means outside a proper Zariski-closed set of data (linear parts and constant terms), as in the band package.

B(σ) = ack(23, σ + 1). "Cond." means conditional on the named announced Lean statement of L. Alpöge and coauthor (December 2026), released without proof. For their exact reading see the companion package UniformBombieriLangCountSpectraBeyondCurves, §1.

## 1. The projective geometry of generic instances

The band package shows (§4) that for generic data, X̄ is the complete intersection of the n homogenised quadrics

  Q_i = ℓ_i^h m_i^h − x₀ p_i^h.

Its boundary D_∞ = X̄ ∩ {x₀ = 0} is the union of the 2^n linear spaces D_T (T ⊂ {1..n}, where ℓ_i = 0 for i ∈ T and m_i = 0 for i ∉ T), each of dimension D − 1. Adjunction gives ω_{X̄} ≅ O(2n − k − 1).

**Lemma 1.1 (affine part smooth).** For generic constant terms of the p_i, X is smooth.

*Proof.* Let Φ = (ℓ_i m_i − p_i⁰)_i : A^k → A^n, where p_i⁰ is p_i without its constant term c_i. Then X = Φ^{−1}(−c). By generic smoothness in characteristic 0, the fibre over a generic value c is smooth of dimension D or empty. The c_i are free parameters of the instance. ∎

**Lemma 1.2 (singularities at infinity).** For generic data:
- Sing X̄ ⊂ D_∞ has dimension ≤ D − 3. In particular X̄ is smooth for D ≤ 2.
- At each singular point X̄ is analytically a product of a smooth germ with a germ given by binomial equations a_j b_j = x₀ c_j, where a_j, b_j, x₀ and the c_j that vanish are independent local coordinates and the other c_j are units. Such germs are Gorenstein toric, hence canonical.

*Proof (sketch with dimension counts).* At x₀ = 0 the differential of Q_i is ℓ_i dm_i + m_i dℓ_i − p_i dx₀.

- **Points on exactly one D_T.** For each i exactly one of ℓ_i, m_i vanishes. The differentials are m_i dℓ_i − p_i dx₀ (i ∈ T) and ℓ_i dm_i − p_i dx₀ (i ∉ T). Their parts in the directions other than x₀ are the linear parts of F_T, which are independent for generic data. So the Jacobian has rank n and the point is smooth.
- **Points where ℓ_j = m_j = 0 for exactly the indices j ∈ J (|J| ≥ 1).** The differential of Q_j is −p_j dx₀.
  - If |J| = 1 and p_j ≠ 0, the rank is n: smooth.
  - The locus {x₀ = 0, ℓ_j = m_j = 0 (j ∈ J), the other F-conditions} has projective dimension k − 1 − (n + |J|) = D − 1 − |J|. Singular points need |J| ≥ 2, or |J| = 1 and p_j = 0. Both give dimension ≤ D − 3.
  - At such a point, for generic data, the forms ℓ_j, m_j (j ∈ J), x₀, the vanishing p_j, and the forms of F for i ∉ J have independent differentials. The equations Q_i for i ∉ J are then smooth and transverse and can be used to eliminate coordinates.
  - What remains is {ℓ_j m_j = x₀ p_j : j ∈ J}, with p_j either a unit or a coordinate.
- **Normal form.** If some p_{j₀} is a unit, solve x₀ = ℓ_{j₀} m_{j₀} / p_{j₀}. The remaining equations are binomials ℓ_j m_j = (unit)·ℓ_{j₀} m_{j₀}·p_j. After absorbing the units into coordinates (possible analytically), these are binomial complete intersections cutting out an affine toric variety. A complete intersection is Gorenstein, and Gorenstein toric singularities are canonical. ∎

**Corollary 1.3.** For generic data:
- X̄ is normal (a complete intersection, smooth in codimension ≥ 2 because Sing has codimension ≥ 3) and connected (a positive-dimensional complete intersection), hence irreducible;
- X̄ has canonical singularities with ω_{X̄} ≅ O(2n − k − 1).

Hence:
- n + 1 ≤ k ≤ 2n − 2: ω ample, so X̄ (and X) is **of general type**. For a resolution π, K = π*ω + (effective), so κ = D.
- k = 2n − 1: ω trivial (Calabi–Yau type: κ = 0).
- k ≥ 2n: −ω ample, Fano (κ = −∞).

For k = n + 1, X̄ is a smooth curve with 2g − 2 = deg X̄·(n − 2) = 2^n(n − 2), so g = 1 + 2^{n−1}(n − 2). This gives g = 1 for n = 2 (consistent with the band package's Runge curves), g = 5 for n = 3 and g = 17 for n = 4. PROVED.

## 2. Curve shape: uniform counts (cond. `Count`)

**Theorem 2.1.** Let n ≥ 3, k = n + 1, and let F be a number field with [F:Q] ≤ n + 1. A generic instance has at most ack(23, n + 2) solutions y ∈ F^k. In particular it has at most that many integer solutions, uniformly in all coefficients.

*Proof.*
- X ⊂ A^{n+1} is cut out by quadrics, so its weight is 2, and σ = max(n + 1, 2, [F:Q]) = n + 1.
- Its irreducible subvarieties are points and the smooth affine curve X of genus ≥ 5, whose function field is of general type.
- `Count` applies (the reading of its hypothesis is in the companion §1) and gives #X(F) ≤ B(n + 1) = ack(23, n + 2). ∎

Runge's method (band package, Theorem 3.1) already decides the integer problem with an explicit height bound depending on the coefficients. The uniform count is independent of the coefficients and also covers rational solutions, where no unconditional uniform bound is known (Faltings-type bounds depend on the Mordell–Weil rank).

## 3. General-type shapes: degeneracy (cond. `Uniform`, `Lang`)

**Theorem 3.1.** Let n + 2 ≤ k ≤ 2n − 2 (so n ≥ 4), take a generic instance, and let F be a number field of degree ≤ k. Then:
- (a) there is a polynomial P of degree ≤ B(k), not vanishing identically on X, with P(y) = 0 for every y ∈ X(F);
- (b) X(F) lies in the union of ≤ B(k) irreducible closed subvarieties Z ⊂ X, each cut out in weight ≤ B(k), none dominating a positive-dimensional variety of general type.

The same holds for the integer solutions, which are a subset.

*Proof.* X has weight 2 in k unknowns, and σ = k. By Corollary 1.3, X is of general type, so it dominates itself: take the coordinate functions as the a_i and b = 1, with δ = 1. `Uniform` gives (a) and `Lang` gives (b). ∎

**Theorem 3.2 (surface shape k = n + 2, n ≥ 4).** In Theorem 3.1(b) every Z is a point or a curve of geometric genus ≤ 1. Consequently:
- if X(F) is finite, then #X(F) ≤ M(n + 2) = B·(T(n + 2) + B^{2(n+2)}) with B = B(n + 2) (companion package, Theorem 3.2; X ∈ 𝓛₁ because X is a surface of general type);
- the integer solutions are the union of a finite set and the integer points of at most B(n + 2) rational curves with at most two places at infinity.

*Proof.* A non-dominating subvariety of a surface of general type is a proper subvariety, so a point or a curve, and a curve is non-dominating iff its normalisation has genus ≤ 1 (companion §1). Each Z is closed in A^k, so an affine curve has at least one place at infinity. Siegel's theorem makes the integer points finite on genus-1 curves and on genus-0 curves with ≥ 3 places at infinity. ∎

The theorem gives no decision procedure: the curves are not located (companion, §8).

## 4. The untouched shapes

By Corollary 1.3, inside the band n + 2 ≤ k ≤ 2n:
- the general-type shapes are n + 2 ≤ k ≤ 2n − 2 (n − 3 of them);
- k = 2n − 1 has κ(X̄) = 0;
- k = 2n has X̄ Fano with κ̄(X) = 0 (log Calabi–Yau, band package).

At k ∈ {2n − 1, 2n}, X dominates no variety of general type. Proof: X̄ is Calabi–Yau or Fano with canonical singularities. In the Calabi–Yau case, a dominant rational map X̄ ⇢ Y with Y of general type and dim Y > 0 would force κ(X̄) ≥ dim Y > 0, a contradiction. In the Fano case X̄ is rationally connected, and rationally connected varieties admit no nonconstant map to a variety of general type.

So `Uniform` and `Count` do not apply, and `Lang` is satisfied trivially with Z = X. For n = 3 both band shapes {5, 6} are of this kind: **uniform Bombieri–Lang is silent on the entire open band of H_3.** This agrees with SpecialStrataOfThreeProductAndBilinearSystems, which found the residual H_3 surface strata special. PROVED.

## 5. Bottom shape of the band under the logarithmic heights statement

**Proposition 5.1.** For generic data at k = n + 2 with n ≥ 3:
- X̄ is a smooth surface;
- D_∞ is a simple normal crossings divisor consisting of 2^n lines L_T. Two lines meet iff T and T′ differ in exactly one index, and then in one point. So the dual graph is the n-cube;
- K_{X̄} + D_∞ = O(n − 2) is ample. Hence X has log Kodaira dimension 2.

*Proof.*
- Smoothness: Lemma 1.2 with D = 2.
- D_T has dimension D − 1 = 1. L_T ∩ L_{T′} is cut out in P^{k−1} by the forms of F_T and F_{T′}. If they differ at one index this is n + 1 independent linear conditions in P^{n+1}, so a point. If they differ at ≥ 2 indices it is ≥ n + 2 conditions, so empty for generic data.
- Each intersection point lies on exactly two lines and is a smooth point of X̄. Two distinct lines through a smooth point of a surface meet transversally. So D_∞ is snc.
- D_∞ is a hyperplane section, and ω_{X̄} = O(n − 3). ∎

For n = 3, X̄ is a K3 surface (complete intersection of three quadrics in P⁵). Check: D_∞² = 8 = 8·(−2) + 2·12, with 8 lines (−2-curves) and 12 edges of the cube.

**Corollary 5.2 (CONDITIONAL on BombieriLangHeights.lean, `LogarithmicHeights.Special`).** Generic H_n at shape k = n + 2 (n ≥ 3) is decidable. In particular this holds for generic H_3 at k = 5. Membership in the generic class is tested by fixed polynomial conditions (smoothness of X̄ and transversality, via the Jacobian criterion).

*Proof.* PointsOffSpecialSubvarietiesDecidable, Results 3 and 4: integral points on affine surfaces of log general type are decidable, uniformly. Its hypothesis, that every subvariety of dimension ≥ 2 is of log general type, is met by X itself (Proposition 5.1). ∎

**Relation to the closed-instance reduction.** For k ≤ 2n, generic data make y ↦ (ℓ_1, m_1, …, ℓ_n, m_n) injective, so each p_i is an affine function of the arguments and the instance is *closed of exact rank n* in the sense of ThreeProductSystemsStrata. That package (Theorem 1) reduces such instances to finitely many H_{n−1} instances.
- For n = 3 this decides generic H_3 at k = 5 and 6 modulo the repository's unaudited argument that H_2 is decidable. The band package lists {5, 6} as open precisely because that argument is unaudited.
- Corollary 5.2 gives an independent route at k = 5 that does not use H_2. Its input is an announced statement instead.
- For n ≥ 4 the reduction lands in non-generic H_{n−1} instances, which are not known to be decidable, so Corollary 5.2 is new there.

So, conditionally on the logarithmic heights statement alone, the generic open band for H_3 shrinks from {5, 6} to {6}. For general n it shrinks from n + 2 ≤ k ≤ 2n to n + 3 ≤ k ≤ 2n, with the degeneracy of Theorem 3.1 holding on n + 3 ≤ k ≤ 2n − 2.

*Caveat.* This corollary does not use uniform Bombieri–Lang. It is recorded here because the surface computation is the same.

## 6. Consistency

- If an H_n instance has Zariski-dense rational solutions, its solution variety dominates no variety of general type: otherwise `Uniform` would put the solutions in a hypersurface.
- The repository's undecidability of H_n for n ≥ 107 (conditional) uses chains that reuse unknowns between constraints. Their varieties are non-generic and contain Pell-type tori and linear spaces: special subvarieties of dimension ≥ 2. Nothing in Theorems 2.1–3.2 or Corollary 5.2 applies to them.
- Generic decidability of the whole H_n (n ≥ 107) in the band would not contradict undecidability, because generic sets of data omit a proper closed set. No conflict.

## 7. Self-check

- **Effectivity.** Theorems 2.1–3.2 are counts or degeneracy statements, not algorithms. Only Corollary 5.2 decides anything, and it uses heights from another announced statement.
- **Rational versus integral.** Theorems 2.1 and 3.1 bound rational points, so integer points a fortiori. Theorem 3.2's integral description uses Siegel (ineffective, which is fine for a structural statement).
- **σ.** The weight is 2 and the number of unknowns is k; the field degree must be ≤ k for σ = k.
- **Genericity.** Every "generic" is a nonempty Zariski-open condition on instance data; the weakest point is Lemma 1.2's independence of local coordinates.
