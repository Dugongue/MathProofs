# Orbifold fibrations of three-product surfaces: abc adds nothing

Written proof, not independently audited. Conditional statements depend on statements announced without proof (L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz). Every theorem below is unconditional unless marked otherwise. The announced abc enters only as the thing being compared against.

## 0. Setting and definitions

**H_3 surface instances.** In the normal form of ThreeProductSystemsStrata, an exact-rank-2 instance with s = 4 unknowns is a pair of quadratic equations G_1 = G_2 = 0 in A⁴ with integer coefficients, plus a residue condition on the unknowns. Two conventions:
- After an affine substitution y = y_0 + N y′, the residue condition disappears. We assume this has been done; the shape (two quadrics in A⁴) is unchanged.
- If G_1 and G_2 have a common factor, it is a rational linear form, and the instance splits into a linear piece and an H_1 piece. That case is excluded.

So V = {G_1 = G_2 = 0} ⊂ A⁴ is a surface. Its projective closure is X = {F_1 = F_2 = 0} ⊂ P⁴, a complete intersection of two quadrics. Write D = X ∩ {z = 0} for the hyperplane section at infinity; then D ∼ H.

**Orbifold base** (following the companion package EffectiveOrbifoldMordellAndNonSpecialSurfaces, §0.2). Let Ũ be smooth and f : Ũ → B̄ a fibration onto a smooth projective curve with connected fibres. For b ∈ B̄, write f*(b) = Σ a_i F_i over the components F_i in Ũ.
- The **inf-multiplicity** is m_b = min a_i, with m_b = ∞ if f⁻¹(b) = ∅.
- The **gcd-multiplicity** is m_b^gcd = gcd a_i.
- The fibration is a **GT-orbifold fibration** if 2g(B̄) − 2 + Σ_b (1 − 1/m_b) > 0, where geometric points are counted.
- The **Darmon** version uses m^gcd instead of m.

Integral points of Ũ map to Campana points of (B̄, Δ_inf), and also to Darmon points of (B̄, Δ_gcd). Under the announced abc, the companion package proves that Campana points on a GT orbifold curve are finite and effectively computable.

**The point of this package.** When Δ_gcd is already GT, no abc is needed: Chevalley–Weil and Baker suffice (Theorem 5 below). abc is essential only when Δ_inf is GT but Δ_gcd is not.

For a surface V, Ũ denotes a resolution of V (in each case below, an open subset of a smooth projective model Y with boundary over D).

## 1. Orbifold Riemann–Hurwitz lemma

**Lemma 1.** Let f : Ũ → B̄ be a GT-orbifold fibration, and let ν : C° → Ũ be a non-constant morphism from a smooth curve C° whose smooth completion C has genus 0, with #(C ∖ C°) ≤ 2. Then f∘ν is constant.

*Proof.* Suppose g = f∘ν extends to a finite map C → B̄ of degree k ≥ 1. Let P = C ∖ C°, and let e_c be the ramification index of g at c. Riemann–Hurwitz gives

  2·0 − 2 + |P| = k(2g(B̄) − 2) + Σ_c (e_c − 1) + |P|.

Fix b ∈ B̄ and consider the points c over b, where Σ_{c ↦ b} e_c = k.

- **m_b = ∞.** No point of C° maps to b, since f⁻¹(b) ∩ Ũ = ∅. So every c over b lies in P, and Σ_{c↦b} [(e_c − 1) + 1] = k = k·1.
- **m_b finite.** Let c ∈ C° lie over b. Then ν(c) lies on some component F_i, and

  ord_c(g*t_b) = Σ_i a_i·(ν*F_i)_c ≥ m_b.

  So e_c ≥ m_b, and hence e_c − 1 ≥ e_c(1 − 1/m_b). For c ∈ P over b, we have (e_c − 1) + 1 ≥ e_c(1 − 1/m_b). Summing, the points over b contribute at least k(1 − 1/m_b).

Adding over all b:

  |P| − 2 ≥ k(2g(B̄) − 2 + Σ_b (1 − 1/m_b)) > 0.

But |P| ≤ 2, so the left side is ≤ 0. Contradiction. □

**Corollary 1.1.** Suppose two general points of Ũ (over Q̄) can be joined by a chain of curves of the type in Lemma 1. Then Ũ has no GT-orbifold fibration. More generally, a GT-orbifold fibration is constant on every such curve; so if a family of such curves covers Ũ, f factors through the quotient map of that family.

## 2. Product × Pell: no GT-orbifold fibration for any parameters

**Theorem 2.** Let V = {pq = ar + bt + c, r² − dt² = up + vq + w} ⊂ A⁴, with d ∈ Q not a square and a, b, c, u, v, w ∈ Q arbitrary. Then no resolution of any irreducible component of V has a GT-orbifold fibration.

*Proof.*

**Case 1: L(r, t) = ar + bt + c is non-constant.**
- **The p-fibres.** For κ ≠ 0, the fibre V_κ = V ∩ {p = κ} is the graph q = L(r, t)/κ over the plane conic

  r² − dt² − (v/κ)L(r, t) = uκ + w.

  Its quadratic part is always r² − dt², of rank 2. So the conic is reduced, with the two points at infinity (±√d : 1 : 0). Over Q̄ it is either a smooth conic minus two points (≅ G_m) or two lines, each minus one point (≅ A¹). So V_κ is a union of curves of the type in Lemma 1.
- **The q-fibres.** The same holds for q-fibres.
- **Conclusion from Lemma 1.** A GT-orbifold fibration f (on a resolution, through strict transforms) would be constant on the general p-fibres and on the general q-fibres. On a dense open set, f would then be both a function of p and a function of q.
- **The map (p, q) is dominant.** For general (p, q) the line L(r, t) = pq meets the conic r² − dt² = up + vq + w in two affine points over Q̄. The line's point at infinity is (b : −a : 0). It is an asymptotic direction only if a√d + b = 0, i.e. a = b = 0, which is excluded here.
- So φ(p) = ψ(q) on a dense subset of A², which forces f to be constant. Contradiction.

**Case 2: a = b = 0.**
- Then pq = c. The map p is a fibration over a split G_m, whose base orbifold has two boundary points.
- Its fibres are the conics r² − dt² = up + vc/p + w, all reduced. So there are no multiple fibres, and the base orbifold (P¹; 0, ∞) has degree 0, which is not GT.
- Every other fibration is excluded as in Case 1, because the p-fibres are G_m's and A¹'s.
- Arithmetically this case is trivial anyway: pq = c has finitely many integer solutions.

**Degenerate second equation.** If u = v = w = 0, the second equation r² = dt² forces r = t = 0 on rational points, and the surface is two conjugate planes. The instance reduces to pq = c with r = t = 0, which is decidable. □

**Remark.** This proves, without citing "κ̄ = 0 ⇒ special", the claim of SpecialStrataOfThreeProductAndBilinearSystems (Corollary 2.3) for this stratum, including every degenerate parameter value: the boundary singularities at u = 0, v = 0, or a = b = 0. Those were the gap left there. It is consistent with the unconditional Zariski density of integral points on such surfaces (ThreeProductSystemsStrata, Prop. 7).

## 3. The del Pezzo case: multiplicities are 1 or 2

Suppose X is irreducible and normal and is not a cone. Then X is a quartic del Pezzo surface with at most rational double points (cited: Demazure; Coray–Tsfasman; Dolgachev, *Classical Algebraic Geometry*, §8.6). Let π : Y → X be the minimal resolution:
- Y is a weak del Pezzo surface of degree 4, with −K_Y = π*H nef and big;
- Y is the blow-up of P² at five points in almost general position (infinitely near points allowed);
- Ũ = Y ∖ π⁻¹(D) is a resolution of V.

**Fact 3.0 (negative curves).** On Y every irreducible curve C with C² < 0 is a smooth rational (−1)- or (−2)-curve.

*Proof.* Adjunction gives C² + K·C = 2p_a − 2 ≥ −2. Since −K·C ≥ 0, we get C² ≥ −2. With C² < 0, this forces p_a = 0 and C² ∈ {−1, −2}. □

The (−2)-curves are exactly the curves contracted by π. They are linearly independent in K^⊥ ≅ D_5 (negative definite), so there are **at most five**.

**Step 3.1 (every GT fibration is a conic bundle).**
- Let E_1 be the total transform of the exceptional curve over the first blown-up point (a point of P²). The class h − E_1 is a base-point-free pencil (pull back the lines through that point), with (h − E_1)² = 0 and −K·(h − E_1) = 2.
- Its general member maps isomorphically to a smooth conic in X, not contained in D. That conic meets D (a hyperplane section) in at most 2 points. So its part in Ũ is G_m or A¹.
- By Lemma 1, a GT-orbifold fibration f is constant on these conics. So f factors through π_1 : Y → P¹. Since f has connected fibres, f ≅ π_1|_Ũ.
- So every GT-orbifold fibration of Ũ is (the restriction of) a conic bundle π_1 : Y → P¹. Only conic bundles need to be analysed. In particular B̄ = P¹.

**Step 3.2 (fibres of a conic bundle on Y).** Let F = Σ m_i C_i be a fibre of a conic bundle π_1 on Y, with F² = 0 and −K·F = 2.
- **Irreducible fibre.** If F = mC is irreducible, then C² = 0 and m(−K·C) = 2. If m = 2, then −K·C = 1 and C² + K·C = −1 is odd, which is impossible. So m = 1.
- **Reducible fibre.** Its components have C_i² < 0, so they are (−1)- or (−2)-curves (Fact 3.0). They form a tree of smooth rational curves meeting transversally (fibres of P¹-fibrations come from P¹ by blow-ups).
- Since −K·(−2-curve) = 0 and −K·(−1-curve) = 1, the (−1)-components have total multiplicity Σ m = 2. So either there is one (−1)-curve E with m_E = 2, or two (−1)-curves E_1, E_2 with multiplicity 1.
- The (−2)-components form a negative definite configuration, i.e. a disjoint union Γ of ADE Dynkin diagrams with Cartan matrix C_Γ.
- The condition F·C = 0 for every component reads as follows.
  - (−2)-components: (C_Γ m)_w = Σ over (−1)-neighbours of w of their multiplicities.
  - (−1)-components: m_E = Σ of the multiplicities of the neighbours of E.

**Lemma 3.3.** Every multiplicity m_i is 1 or 2. If one (−1)-curve E has m_E = 2, the fibre is one of:
- (i) 2E + C_1 + C_2, with C_1, C_2 disjoint (−2)-curves of multiplicity 1;
- (ii) 2E plus a configuration of type A_3 attached at its middle node, multiplicities (1, 2, 1);
- (iii) 2E plus a configuration of type D_n (n ≥ 4) attached at the end of its long arm, multiplicities (2, …, 2, 1, 1).

If there are two (−1)-curves, all multiplicities are 1 (an A_n chain joining them).

*Proof.* We use two facts about ADE Cartan matrices:
- every entry of C^{-1} is positive;
- (C^{-1})_vv ≥ 1/2, with equality only for A_1.

**One (−1)-curve E, m_E = 2.** Let N be the set of neighbours of E. Then Σ_{v∈N} m_v = 2 and m|_Γ = 2·C_Γ^{-1} χ_N. Every connected component of Γ contains a vertex of N, because the fibre is connected.
- *|N| = 2.* If both neighbours v, w lie in one component, then m_v = 2((C^{-1})_vv + (C^{-1})_vw) > 1, a contradiction. So each lies in its own component, with m_v = 2(C^{-1})_vv = 1. That forces (C^{-1})_vv = 1/2, i.e. A_1. This gives (i).
- *|N| = 1.* Then m_v = 2(C^{-1})_vv = 2, i.e. (C^{-1})_vv = 1. The diagonal entries of C^{-1} are:
  - A_n: i(n+1−i)/(n+1), equal to 1 only for n = 3, i = 2;
  - D_n: 1 at the end of the long arm (and at all three ends when n = 4), and ≥ n/4 or ≥ 2 elsewhere;
  - E_6: 4/3, 10/3, 2, 6, …;
  - E_7: 3/2, 2, …;
  - E_8: ≥ 2.

  So only (ii) and (iii) are possible. Their multiplicity vectors are 2·(the corresponding column of C^{-1}), namely (1, 2, 1) and (2, …, 2, 1, 1).

**Two (−1)-curves E_1, E_2.** Each E_j has neighbour multiplicities summing to 1, so it has exactly one neighbour, of multiplicity 1 (or E_1 meets E_2 directly, and the fibre is E_1 + E_2). On a component of Γ, m = C^{-1}χ.
- If a component contains only one neighbour v, then m_v = (C^{-1})_vv = 1 forces A_3 (middle node) or D_n (end of the long arm). But then the column of C^{-1} has entries 1/2, which is not integral. Contradiction.
- So both neighbours lie in one component, with (C^{-1})_vv + (C^{-1})_vw = 1. For A_n with v, w its two ends this holds, with m = (1, …, 1). For D_n and E_n, the diagonal entry alone is ≥ 1, and the off-diagonal entry is positive. □

**Theorem 3 (multiplicity theorem).** Let f be a GT-orbifold fibration of Ũ (so f is a conic bundle by Step 3.1). Then:
- (a) every fibre with m_b ≥ 2 has m_b = m_b^gcd = 2;
- (b) at most two such fibres exist;
- (c) the boundary ∂ = {b : f⁻¹(b) ∩ Ũ = ∅} has at least two geometric points.

*Proof.*
- **(a).** By Lemma 3.3, multiplicities are 1 or 2. If the inf over the components lying in Ũ is ≥ 2, every such component has multiplicity exactly 2, so the gcd is 2.
- **(b).** In such a fibre, the multiplicity-1 components (two in each of the types (i)–(iii)) are not in Ũ. These components are (−2)-curves, hence contracted by π. Not being in Ũ means they lie over points of D. Distinct double fibres use disjoint pairs of (−2)-curves, and there are at most five (−2)-curves. So there are at most two double fibres.
- **(c).** With B̄ = P¹ and k ≤ 2 double fibres, being GT means −2 + #∂ + k/2 > 0. This forces #∂ ≥ 2 when k ≥ 1, and #∂ ≥ 3 when k = 0. □

**Corollary 3′ (generic full pencils).** Suppose D is a smooth curve, e.g. the smooth genus-one quartic of a generic full pencil (SpecialStrataOfThreeProductAndBilinearSystems, Prop. 2.2). Then Ũ has no GT-orbifold fibration.

*Proof.*
- X is smooth along D: D is a smooth Cartier divisor. So no (−2)-curve lies over D, and k = 0.
- No conic-bundle fibre lies in π⁻¹(D), because D is irreducible and horizontal (D·F = 2). So #∂ = 0, and −2 + 0 + 0 < 0. □

This again avoids "κ̄ = 0 ⇒ special".

**Log Kodaira dimension.** κ̄(Ũ) ≤ 0, so no H_3 surface is of log general type.
- K_Y + (π⁻¹D)_red ≤ K_Y + π*D = 0.
- To reach a simple normal crossing model, blow up points where the reduced boundary has multiplicity μ ≥ 2. Each such blow-up changes the log canonical divisor by σ*(·) + (2 − μ)E ≤ σ*(·).
- So K_log = −(effective), and κ̄ ≤ 0.

## 4. Cones, non-normal and reducible intersections

Cited classification (Coray–Tsfasman; Dolgachev §8.6): an irreducible complete intersection of two quadrics in P⁴ that is not a normal del Pezzo surface is either
- a cone over a quartic curve of arithmetic genus 1 in P³, or
- non-normal, and then the projection of a rational scroll, ruled by lines.

A reducible one has components that are planes, quadric surfaces, cubic scrolls or cubic cones.

**Proposition 4.**
- In each of these cases, every GT-orbifold fibration is a line ruling.
- On the normalisation, blown up at the vertex if there is one, the ruling is a P¹-bundle, so all fibres are reduced.
- The orbifold base is therefore a curve B with boundary points only. It is GT iff B° is hyperbolic, and B has genus ≤ 1.
- Its integral points are effectively computable: Baker for genus 0 with ≥ 3 punctures, Baker–Coates for genus 1.

*Proof.*
- **Lines give A¹'s.** A line not in D meets the hyperplane D once, so it gives an A¹ in U. By Lemma 1 it lies in a fibre of any GT-orbifold fibration.
- **Two rulings.** Planes and smooth quadric surfaces carry two transverse families of lines, so Corollary 1.1 excludes any GT fibration.
- **Cones and scrolls.** f factors through the ruling. The base is a hyperplane-section-type curve of degree ≤ 4 and arithmetic genus ≤ 1; its normalisation has genus ≤ 1.
- **Cone with vertex at infinity.** The boundary fibres are the ≤ 4 lines through the vertex lying in D.
- **Cone with vertex in U.** The base is complete, so it is not GT. □

## 5. Darmon fibrations over P¹ are decided without abc

**Theorem 5.** Let K be a number field and S a finite set of places. Let f : Ũ → P¹ be a fibration such that:
- every fibre with m_b ≥ 2 has m_b = m_b^gcd = 2 (k ≤ 2 such fibres);
- #∂ ≥ 2;
- the orbifold base is GT.

Then f(Ũ(O_{K,S})) is finite and effectively computable. **Unconditional.**

*Proof.*
1. **Normalising.**
   - Pass to a finite extension K′ over which ∂ and the double points are rational.
   - Enlarge S to a computable S′ such that:
     - the models are smooth;
     - the components of the double fibres are defined, with the local equations t_b = unit · Π g_i² along them;
     - O_{K′,S′} is a principal ideal domain (adjoin generators of the class group).
   - For P ∈ Ũ(O_{K,S}), the value β = f(P) is S′-integral with respect to ∂. At every prime 𝔭 ∉ S′ where β reduces to a double point b, v_𝔭(t_b(β)) is **even**: it equals Σ 2·v_𝔭(g_i(P)).
2. **#∂ ≥ 3.** After a Möbius transformation, β ∈ O_{S′}^× and 1 − β ∈ O_{S′}^×. This is an S-unit equation, effectively solvable (Baker; Győry over number fields).
3. **#∂ = 2, k ≥ 1.**
   - Normalise ∂ = {0, ∞} and one double point to b = 1. Then β ∈ O_{S′}^×, and β − 1 has even valuation outside S′.
   - Since O_{S′} is a PID, β − 1 = c·y² with y ∈ O_{S′} and c in a finite computable set of representatives of O_{S′}^×/(O_{S′}^×)². Likewise β = ε·w² with w ∈ O_{S′}^×.
   - So (w, y) is an S′-integral point of the conic εw² − cy² = 1, with w a unit. Such points are the S′-integral points of the conic minus the four geometric points {w = 0} ∪ {w = ∞}: a genus-0 curve with four punctures.
   - These are effectively computable: factor over K′(√(−1/c), √(c/ε)) to reach unit equations, then apply Baker.
4. **#∂ ≤ 1** is not GT when k ≤ 2. □

Theorem 5 is the classical route: Darmon points lift to integral points on a cover (Chevalley–Weil, Darmon–Granville), and the cover here has genus 0. It needs no abc. The announced abc is needed for Campana points only when inf > gcd, i.e. when some fibre has components of coprime multiplicities ≥ 2.

## 6. Main corollary

**Corollary 6.** Let V be an H_3 surface instance (exact rank 2, four unknowns, no common factor).
- (a) If some component of V has a GT-orbifold fibration, the instance is decidable **unconditionally**:
  - search for the fibration (the companion package shows this class is computably enumerable);
  - compute the finitely many base values by Theorem 5 (del Pezzo case) or by Proposition 4 (ruled cases);
  - on each fibre (a conic or a line, open), decide integral points by H_1 / Grunewald–Segal.
- (b) V is never of log general type.
- (c) The exact list of H_3 surface strata that the announced abc (via effective Orbifold Mordell) decides but unconditional methods do not is **empty**. Under the full announcement, every undecided H_3 surface instance is special (as already found), and the special ones are exactly the ones left open.
- (d) In particular:
  - product × Pell (all parameters) has no GT-orbifold fibration at all (Theorem 2);
  - generic full pencils have none (Corollary 3′);
  - the rank-3 and rank-4 one-relation strata in four unknowns fall under §3 or §4.

*Proof.* Combine Theorems 2, 3, 5, Corollary 3′, Proposition 4, and the bound κ̄ ≤ 0. Points of V at singular points of V are finitely many and are checked directly. The remaining integral points of V are S′-integral points of Ũ, for a computable S′. □

**Answer to the question "which log Calabi–Yau H_3 strata become non-special as Campana orbifolds".**
- None does through multiplicities that need abc.
- The orbifold structures that products can create on an H_3 surface are double fibres of D-type conic bundles. These are divisible (Darmon) multiplicities. They are decided by Baker, and they never turn a log Calabi–Yau stratum with reduced boundary non-special:
  - reduced boundary with smooth points at infinity gives k = 0;
  - the 4-cycle boundary of product × Pell is excluded by Theorem 2.

## 7. Self-check

- **Lemma 1** needs the curve to map into Ũ, not just into U. Strict transforms of A¹/G_m curves under a proper birational map Ũ → U exist by the valuative criterion, unless the curve lies in the singular locus. On a normal surface the singular locus is finite; non-normal cases are handled on the normalisation in §4.
- **Quantifiers in Theorem 2.** "For every parameter value" includes the parameters where X acquires singularities at infinity (u = 0, v = 0, a = b = 0), because the argument never uses smoothness. Strict transforms of the general p-fibres avoid the finitely many singular points.
- **Multiplicities in Theorem 3** are computed on Y, which is a smooth compactification of Ũ, so they agree with the multiplicities on Ũ.
- **Integral versus rational points.** Only integral points (S-integral with respect to D) are used. Theorem 5 is over O_{K,S}.
- **Use of abc.** None of §§1–6 uses abc. The comparison is with the companion package, which needs abc for Campana points.
- **Weakest step.** The cited classification in §4, and the identification of normal non-cone X with weak del Pezzo quartics.

## References

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz.
- F. Campana, Ann. Inst. Fourier 54 (2004); J. Inst. Math. Jussieu 10 (2011).
- H. Darmon and A. Granville, Bull. LMS 27 (1995).
- V. Mitankin and S. Streeter, arXiv:2209.15582 (Campana and Darmon points).
- A. Baker, Proc. Cambridge Philos. Soc. 65 (1969); A. Baker and J. Coates (1970); K. Győry (unit equations over number fields).
- M. Demazure, Séminaire sur les singularités des surfaces (1980); D. Coray and M. Tsfasman, Proc. LMS 57 (1988); I. Dolgachev, *Classical Algebraic Geometry* (2012).
- Companion packages: EffectiveOrbifoldMordellAndNonSpecialSurfaces; SpecialStrataOfThreeProductAndBilinearSystems; ThreeProductSystemsStrata; ThreeProductGenusOneCurves; FreeThreeProductSystemsDecidable; PowerfulPellCoordinatesInProductSystems.
