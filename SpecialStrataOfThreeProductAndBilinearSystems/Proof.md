# Three-product systems H_3 and BLIN_3 against the orbifold boundary

Written proof, not independently audited. Conditional results depend on statements announced without proof (L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz).

## 0. Inputs (quoted, not re-derived)

**Companion package EffectiveOrbifoldMordellAndNonSpecialSurfaces.**
- Theorem 2 (fibration reduction).
- Theorems 3–5 (non-special surfaces decidable; integral case with no oracle, rational / mixed case ≤_T RANK; the GT-orbifold-fibred class is c.e.).
- Conditional on AbcInequalityFields.lean, plus EffectiveMordell `Plane` for genus ≥ 2 fibres.

**Package BilinearThreeLeftUnknownsUnderAnnouncedHeights.**
- Theorem 1: CURVE ≤_T RANK(Q), conditional on `Plane`.
- Theorem 2: LOGRAT restricted to κ̄ = 2 is ≤_T CURVE, conditional on BombieriLangHeights `LogarithmicHeights.Special`.
- Corollary 3: BLIN_3 ≤_T LOGRAT_{κ̄≤1} ⊕ RANK(Q), as a promise on κ̄.

**LOGRAT instance.** An explicit iterated blow-up X → P² over Q, a reduced divisor 𝔅, a finite S, definable clopen U_ℓ (ℓ ∈ S), and a curve Y. Question: is there P ∈ X(Q) ∖ Y, in Π U_ℓ, S-integral with respect to 𝔅?

**Packages ThreeProductSystemsStrata and ThreeProductGenusOneCurves.** Every possible source of hardness in H_3 is an exact-rank-2 instance: two quadratic equations whose quadratic parts lie in the span of three products, in n ≤ 6 unknowns. The open strata are:
- product × Pell: pq = L(r, t), r² − d t² = up + vq + w;
- rank-4 split quadric strata: pq = ψ_1, rt − uv = ψ_2;
- full pencils with no definite member and fewer than two rational-product members.

## 1. BLIN_3: the κ̄ ≤ 1 residue shrinks to the special residue

Let LOGRAT_sp be LOGRAT restricted to instances whose log surface U = X ∖ 𝔅 is Campana-special.

**Theorem 1.** CONDITIONAL on AbcInequalityFields.lean, EffectiveMordell.lean (`Plane`) and BombieriLangHeights.lean (`LogarithmicHeights.Special`). There is a uniform procedure which, given a LOGRAT instance, does one of the following:
- (a) halts with the answer, computed relative to RANK(Q), when U admits a fibration onto a curve with orbifold base of general type (found by search; companion Theorem 5);
- (b) halts with the answer relative to RANK(Q), given a certificate that κ̄(U) = 2 (package BilinearThreeLeftUnknownsUnderAnnouncedHeights, Theorem 2);
- (c) otherwise does not halt.

Hence BLIN_3 ≤_T LOGRAT_sp ⊕ RANK(Q), as a promise reduction:
- every LOGRAT query not covered by (a) or (b) is a special instance;
- the reduction is uniform given a decision procedure for "κ̄ = 2 or GT-fibred" on explicit log rational surfaces.

The earlier form was BLIN_3 ≤_T LOGRAT_{κ̄≤1} ⊕ RANK(Q). The new form removes every non-special κ̄ ≤ 1 instance:
- κ̄ = −∞ instances that are A¹- or conic-fibred over a GT orbifold curve;
- κ̄ = 1 instances with a GT-orbifold C*-fibration.

*Proof.*
1. **Case (a).** U is fibred over a GT orbifold curve. By companion Theorem 2, the points of X(Q) that are S-integral along 𝔅 lie over finitely many computable base points. Mixed rational/integral points are handled as in the companion's remark after Theorem 4, using:
   - the Campana condition at primes ∉ S', which holds for S-integral points of U;
   - the unconstrained local conditions at S'.
2. **Fibres.** On each of the finitely many fibres, the question becomes a CURVE instance:
   - normalisation of the fibre component;
   - E⁺ = preimage of 𝔅;
   - local conditions pulled back from the U_ℓ;
   - excluded points over Y and over singularities.
   CURVE ≤_T RANK(Q) by Theorem 1 of the earlier package.
3. **Case (b)** is the earlier Theorem 2.
4. **Surfaces.** A non-special log surface is of log general type or GT-fibred (Campana's characterisation, cited in the companion §0.2). So any instance reaching (c) is special. □

## 2. H_3: every residual surface stratum is special, and what its boundary looks like

**Proposition 2.1 (boundary of the product × Pell stratum).** Let V ⊂ A⁴ be given by pq = ar + bt + c and r² − d t² = up + vq + w, with d not a square. Assume V̄ ⊂ P⁴ is a normal quartic del Pezzo surface.

- **The boundary.** Homogenising with z, the boundary D = V̄ ∩ {z = 0} is

  {pq = 0, r² = d t²} ⊂ P³_{(p:q:r:t)},

  the union of four lines L_{p,±} = {p = 0, r = ±√d t} and L_{q,±} = {q = 0, r = ±√d t}.
- **A 4-cycle.** The lines meet as follows:
  - L_{p,+} ∩ L_{p,−} = (0:1:0:0);
  - L_{q,+} ∩ L_{q,−} = (1:0:0:0);
  - L_{p,±} ∩ L_{q,±} = (0:0:±√d:1);
  - L_{p,+} ∩ L_{q,−} = ∅ = L_{p,−} ∩ L_{q,+}.
  So D is a cycle of four rational curves.
- **Log Calabi–Yau.** D ∼ −K_V̄, so K_V̄ + D = 0 and κ̄(V) = 0.
- **Galois action.** Gal(Q(√d)/Q) acts on the cycle by the reflection swapping L_{p,+} ↔ L_{p,−} and L_{q,+} ↔ L_{q,−}, fixing the two rational vertices.

So V is a log Calabi–Yau surface with **maximal boundary** (dual complex a circle), the same class as Markoff-type cubic surfaces minus their triangle of lines. PROVED (direct computation).

**Proposition 2.2 (boundary of a generic full pencil).** For the full-pencil strata in A⁴, the boundary is {Q_1 = Q_2 = 0} ⊂ P³, where Q_1, Q_2 are the quadratic parts.
- For a general pencil in the span of three products it is a smooth genus-one quartic curve. Such pencils exist: ThreeProductGenusOneCurves, Thm 3, studies exactly these curves.
- Then κ̄(V) = 0 with smooth elliptic boundary. This is the same class as x³ + y³ + z³ = k (a cubic surface minus a smooth plane cubic).
- When some quadratic part factors over Q̄ the boundary acquires line components. The extreme case is Proposition 2.1.

PROVED (direct computation; genericity from the cited package).

**Corollary 2.3.** Every two-dimensional residual stratum of H_3 with V̄ normal and reduced boundary has κ̄ = 0, hence is Campana-special (κ̄ = 0 ⇒ special: Campana 2004, Thm 5.1; log version Campana 2011; cited). So:
- the companion package decides none of them;
- under the full announcement, H_3 is untouched in dimension two (as found earlier, now for the sharper reason of specialness rather than κ̄ ≤ 1);
- the one-dimensional strata are decided unconditionally by Baker–Coates;
- the strata of dimension 3 and 4 (n = 5, 6; log Fano) lie outside the surface theory.

For the product × Pell stratum, specialness also has a Diophantine witness: Zariski-dense integral points (ThreeProductSystemsStrata, Prop. 7). If V had a GT-orbifold fibration, companion Theorem 2 would confine its integral points to finitely many fibres. This is a consistency check of the announcement against an unconditional project theorem: **no conflict.**

**Remark 2.4 (degenerate members).** Cones and reducible members of the pencil are ruled. A cone over a curve C of genus ≤ 1 is, away from its vertex, an A¹- or G_m-fibration over an open part C° of C. Its orbifold base is C with the removed points as boundary (no multiple fibres). This base is of general type exactly when C° is hyperbolic (genus 1 with a point removed, or genus 0 with ≥ 3 points removed). In that case companion Theorem 2 applies and confines the integral points to finitely many rulings. We did not trace which degenerate H_3 members arise with removed points. This is the weakest step, inherited from the earlier package.

## 3. Universal constructions are forced onto Euclidean or special bases

**Proposition 3.1.** CONDITIONAL on AbcInequalityFields.lean. Let f(a; x) ∈ Z[a; x_1..x_n] with one parameter a, and suppose a ↦ [∃x f(a; x) = 0] is undecidable. Let U = {f = 0} ⊂ A^{1+n} with the projection to the a-line. Then the orbifold base of U → A¹ ⊂ P¹ is **not** of general type. Equivalently:
- the fibres over the roots of the multiple-fibre locus have total weight Σ(1 − 1/m_b) ≤ 1;
- the base A¹ contributes [∞].

*Proof.* Otherwise, by companion Theorem 2, integral points lie over a finite computable set of parameters a. Then the problem for every a outside that set is "no", which is decidable. □

All the project's one-parameter Pell families have this property: their parameter fibres are reduced Pell conics or products, and the orbifold base is A¹ with no orbifold points. The same Euclidean phenomenon appears in the single open type of the companion package PowerfulPolynomialValuesDecidabilityBoundary, where powerful values of a quadratic are a discriminant-parameter Pell family. Consistent.

## 4. Self-check

- *Specialness of κ̄ = 0 log surfaces* is cited, not traced. Without it, Corollary 2.3 still holds in the weaker form "no GT-orbifold fibration exists". That form follows from κ̄ = 0 by the log addition formula for fibrations over curves (κ̄(V) ≥ κ̄(F) + κ(B, Δ_f) when κ̄(F) ≥ 0; when κ̄(F) = −∞ the surface would be A¹-ruled, forcing κ̄(V) = −∞).
- *Promise in Theorem 1.* Recognising κ̄ = 2 for explicit log surfaces needs an effective bound on the plurigenus index. This was not checked, as before.
- *No conflict with thresholds.* 3 ≤ m* ≤ 99, 107, 214, and the 11-unknown bound live on Pell tori and product systems, whose bases are special or Euclidean (§3).

## References

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz.
F. Campana, Ann. Inst. Fourier 54 (2004); J. Inst. Math. Jussieu 10 (2011).
A. Ghosh, P. Sarnak, *Integral points on Markoff type cubic surfaces*, Invent. Math. 2022. P. Hacking, S. Keel and M. Gross (log Calabi–Yau surfaces with maximal boundary).
A. Baker, J. Coates (1970).
Companion packages: EffectiveOrbifoldMordellAndNonSpecialSurfaces; PowerfulPolynomialValuesDecidabilityBoundary; BilinearThreeLeftUnknownsUnderAnnouncedHeights; ThreeProductSystemsStrata; ThreeProductGenusOneCurves.
