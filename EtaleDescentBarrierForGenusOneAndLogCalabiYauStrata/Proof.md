# Where étale descent to the announced Mordell bound provably stops

Written proof, not independently audited. It uses theorems announced in December 2026 by L. Alpöge and collaborator (x.com/__alpoge__/status/2130080183470411888; full proof not yet public; statements at alpo.ge/statements_only.tar.gz). Following the convention adopted for this series, results that use them are labelled PROVED (using the announced theorems), and the statement used is named. The barrier theorems themselves are unconditional.

## 0. Descent, as used here

To decide integral points on U (smooth, over a number field K, S-integral along the boundary), we pull them back along a finite étale cover π: V → U (Chevalley–Weil). They become rational points over fields of controlled root discriminant on a compactification V̄ (companion package ChevalleyWeilDescentAndAnnouncedMordellHeights, §1). The announced Mordell family (AllDegrees.Mordell, Plane) bounds them when V̄ is a curve of genus ≥ 2. The announced Bombieri–Lang clauses bound them off an exceptional set when V̄ is of general type.

The same discussion covers rational points, with U projective and an empty boundary.

## Theorem A (curves: descent reaches Mordell exactly on hyperbolic curves)

Let U = C̄ ∖ D, with g = g(C̄) and n = |D(Q̄)|.

(i) If 2g − 2 + n ≤ 0, every connected finite étale cover V → U has g(V̄) ≤ 1. UNCONDITIONAL.

(ii) If 2g − 2 + n > 0, an explicit cover with g(V̄) ≥ 2 exists, and descent combined with AllDegrees.Mordell bounds the integral points. PROVED, using AllDegrees.Mordell; this is Theorem 1 of the companion package.

*Proof of (i).* By Riemann–Hurwitz, with N = deg π and ramification only over D,

  2g(V̄) − 2 = N(2g − 2) + Σ_{P∈D}(N − |π^{-1}P|) ≤ N(2g − 2 + n) − |π^{-1}D| ≤ 0. □

The four non-hyperbolic types are (g, n) = (0, 0), (0, 1), (0, 2), (1, 0):
- (0, 0) is decided by Hasse–Minkowski.
- (0, 1) is trivial.
- (0, 2) consists of G_m and Pell conics; these are decided unconditionally by unit and Pell theory.
- (1, 0), rational points of genus one, is the only undecided type, and it is ≡_T RANK (package TwoUnknownEquationsAndMordellWeilRanks). There, descent is n-descent: the covers are again genus one (n-coverings). n-descent decides emptiness exactly when the descent obstruction is complete (Cassels; Stoll 2007 for genus one), so it inherits the Tate–Shafarevich problem. KNOWN.

**Side conditions do not help.** Congruence conditions, sign conditions and finitely many excluded points are open-closed local conditions. They select cosets of the Mordell–Weil group and never force ramification. Only exact power conditions (f(P) ∈ K^{*m}, or valuations divisible by m) force ramification. Those give the cyclic cover s^m = f, with 2g′ − 2 = m(2g − 2 + Σ_P (1 − 1/m_P)), so g′ ≥ 2 exactly when the orbifold (C̄, Δ_f) is hyperbolic. In that case AllDegrees.Mordell applies, with no twists: the condition is exact, so one cover suffices.

Consequence for H_3. The genus-one curve strata (homogeneous instances on smooth quadric intersections C ⊂ P³ with congruence and nonvanishing side conditions; package ThreeProductGenusOneCurves) are:
- ≤_T RANK, given Mordell–Weil generators: the admissible points form a finite union of cosets of a reduction kernel;
- untouched by descent, by (i).

## Theorem B (higher dimension: descent preserves κ̄ and specialness)

Let π: V → U be finite étale, with U smooth and quasi-projective over Q̄.

- Then κ̄(V) = κ̄(U) (Iitaka 1977). Every smooth compactification satisfies κ(V̄) ≤ κ̄(V). The same holds with empty boundary: κ(V) = κ(U).
- Campana-specialness is preserved by finite étale covers (Campana 2004; orbifold version Campana 2011; both cited, not re-proved).

UNCONDITIONAL, from the cited theorems.

Consequences:
1. If V̄ is of general type, U is of log general type. Descent never turns a κ̄ ≤ 1 variety into a general-type target.
2. If U is special, so is every cover. Neither a general-type target nor a GT-orbifold fibration (the mechanism of EffectiveOrbifoldMordellAndNonSpecialSurfaces) ever appears in a descent tower over U.

## Theorem C (the gap is real: P² minus a smooth curve)

Let C ⊂ P² be smooth of degree d, and U = P² ∖ C. Its integral points are the solutions of F(x, y, z) ∈ O_S^* with x, y, z ∈ O_S.

(i) κ̄(U) = 2 iff d ≥ 4, since K + C = (d − 3)H.

(ii) π_1(U_C) = Z/d (Zariski). So the connected étale covers are the cyclic covers V_k, k | d. Their smooth compactification V̄_k is the k-fold cover of P² branched along C, with K = π*((d(k − 1)/k − 3)H).

(iii) V̄_k is of general type iff d(k − 1)/k > 3. This is possible for some k | d **iff d ≥ 5**. For d = 4 the covers are P² (k = 1), a degree-2 del Pezzo surface (k = 2) and the quartic K3 surface w⁴ = F (k = 4). These have κ ≤ 0, and all of them are special.

So for d = 4, U is of log general type but no descent reaches a general-type or non-special target. Only the announced logarithmic Lang–Vojta clause (BombieriLangHeights.lean, `LogarithmicHeights`) applies. UNCONDITIONAL; (ii) is cited.

(iv) For d ≥ 5 the descent is Kummer descent over K itself, with no field extension. Enlarge S so that O_S is principal, and write F(x, y, z) = u w^d with u in a finite set of representatives of O_S^*/O_S^{*d}. Then U(O_S) embeds in ⊔_u X_u(K), where X_u: u w^d = F(x, y, z) is a smooth surface of degree d in P³ with K = (d − 4)H, hence of general type.

The announced BombieriLangHeights `ProjectiveHeights.General` bounds the height of K-points of X_u outside an `Exceptional` locus. An integral point of U on the image Γ of an exceptional curve is an integral point of Γ ∖ C, which is finite and bounded by Theorem A(ii) (AllDegrees.Mordell) unless Γ is rational and meets C in ≤ 2 geometric points. PROVED in this reduction form. **Not checked:** how the Lean `Exceptional` predicate relates to the geometric exceptional set, and whether it is computable. So decidability for d ≥ 5 through this route is not claimed. (The case d = 4 via K3 covers was attempted by D. Kim, arXiv:1702.00735, since withdrawn.)

## Corollary D (H_3 and BLIN_3: descent adds nothing)

1. **H_3 surface strata.** Product × Pell (a quartic del Pezzo surface minus a 4-cycle of lines) and the full pencils (smooth genus-one boundary) have κ̄ = 0 and are special (packages SpecialStrataOfThreeProductAndBilinearSystems and OrbifoldFibrationsOfThreeProductSurfaces). By Theorem B every cover again has κ̄ = 0, and every compactification has κ ≤ 0. No announced Mordell-family or Bombieri–Lang clause applies to any descent tower.

   Consistency check: the μ_2-torsors pq = ±(2x² − 1), x² − 2y² = 1 of the package ProductPellOrderFourDescentObstruction are again of product × Pell shape, as Theorem B forces. Descent there produces local obstructions (descent Brauer–Manin), never finiteness.

2. **H_3 strata of dimension 3 and 4** are log Fano, κ̄ = −∞, which is preserved. Untouched.

3. **H_3 genus-one curve strata**: Theorem A(i). The only strata on which descent combined with Mordell gives anything are the hyperbolic one-dimensional integral strata. Those were already decided (Baker–Coates). Descent improves the bound to linear in the height (companion Theorem 1).

4. **BLIN_3.** The residue LOGRAT_sp in BLIN_3 ≤_T LOGRAT_sp ⊕ RANK(Q) is closed under étale covers (Theorem B). So descent cannot shrink it further.

**Net.** The set of H_3 / BLIN_3 strata that become decidable after effective descent but were not decidable before is **empty**. This is PROVED modulo the cited Iitaka and Campana invariance theorems and the cited κ̄ computations.

## Self-check and weakest step

- **Weakest step:** Theorem C(iv) relies on the reading of the Lean `Exceptional` predicate, which was not traced. Theorem B relies on Campana's specialness invariance (cited). Theorem C(ii) cites Zariski's π_1 computation.
- The barrier concerns étale and exact-power (orbifold-étale) descent only. It says nothing about non-descent methods, for example Vieta-group descent on Markoff-type surfaces, which is a reduction by automorphisms rather than by covers.

## References

- L. Alpöge and collaborator, announced December 2026 (x.com/__alpoge__/status/2130080183470411888; statements at alpo.ge/statements_only.tar.gz): EffectiveMordellSharp.lean, EffectiveMordell.lean, BombieriLangHeights.lean.
- S. Iitaka, On logarithmic Kodaira dimension of algebraic varieties (1977).
- F. Campana, Ann. Inst. Fourier 54 (2004); J. Inst. Math. Jussieu 10 (2011).
- O. Zariski (fundamental group of plane-curve complements).
- J. W. S. Cassels; M. Stoll, Finite descent obstructions and rational points on curves (2007).
- A. Levin and Y. Yasufuku; D. Kim, arXiv:1702.00735 (withdrawn).
- A. Baker and J. Coates.
