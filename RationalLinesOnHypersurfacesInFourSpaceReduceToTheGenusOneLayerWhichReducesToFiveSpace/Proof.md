# Proofs

K is a number field, and X ⊂ ℙ^N_K is a smooth hypersurface of degree d. F = F(X) is its Fano scheme of lines. [T] is the package TheRationalLineProblemOnAnyGeometricClassOfFanoSchemesIsThePointProblemOnThatClass, and [RL] is RationalLinesOnSmoothHypersurfacesAreManyOneCompleteOverEveryNumberFieldInAFixedProjectiveSpace. Geometric statements are checked over K̄ ⊂ ℂ.

## 1. Theorem 1 (ℙ⁴)

The algorithm first reads off d.

**d = 1.** X is a ℙ³ and contains K-lines.

**d = 2.** X = V(q) with q a nondegenerate quadratic form in 5 variables. A K-line in X is a 2-dimensional totally isotropic subspace, so a K-line exists iff the Witt index of q is ≥ 2. To decide this:
- test whether q is isotropic over K, by Hasse–Minkowski: finitely many local conditions, all computable;
- if it is, find an isotropic vector by search, split off a hyperbolic plane, and test the remaining ternary form in the same way.

**d = 3.** The Fano surface F of a smooth cubic threefold is a smooth irreducible surface of general type (Altman–Kleiman; Clemens–Griffiths). Its Albanese map is a closed embedding into the intermediate Jacobian, an abelian 5-fold, after a choice of base point over K̄ (Clemens–Griffiths). So F contains no rational curve.

By [T] row (c), the K-line problem on cubic threefolds is ≤_T GO(K).

When F contains no curve of geometric genus 1, every curve on F has genus ≥ 2. Then F is hereditarily of general type, and [T] row (e) decides it outright, with finitely many K-lines, computably. More precisely, the algorithm of the general-type package computes the finite set Φ and the curves Z_j. It needs an oracle only if some Z_j has a geometric component of genus 1. For the general cubic threefold, F contains no elliptic curve (Roulleau). The finiteness alone also follows from Faltings' theorem for F inside the Albanese torsor.

**d ≥ 4.** *Lemma 1.1.* dim F ≤ 1.

*Proof.* Suppose Z ⊆ F_{K̄} is an irreducible component of dimension ≥ 2, and let Y ⊆ X be the closure of the union of its lines.
- **dim Y = 3.** Then the lines of Z cover X. In characteristic 0, a general member L of a covering family of rational curves is free, so N_{L/X} is globally generated and deg N_{L/X} ≥ 0. But deg N_{L/X} = deg T_X|_L − 2 = (N + 1 − d) − 2 = 3 − d < 0 for N = 4 and d ≥ 4. This is a contradiction.
- **dim Y ≤ 2.** Then Y is a surface carrying a family of lines of dimension ≥ 2. Through two general points of Y passes a line of the family, so Y is a plane P. By Grothendieck–Lefschetz, Pic(X) = ℤ·H since dim X = 3. Hence the effective divisor P is cut out by a hypersurface of some degree k ≥ 1, and deg P = kd ≥ 4. But deg P = 1. This is a contradiction.
- **dim Y ≤ 1** is impossible, since a curve contains no 2-dimensional family of lines. ∎

So F is a projective scheme of dimension ≤ 1, and [T] row (b) applies: the problem is ≤_T GO(K), with an oracle call only on components of geometric genus 1.

For d = 5 a general F is finite, and an infinite F has curve components. For the general quartic, F is a smooth connected curve of genus 801. Connectedness is due to Debarre–Manivel; smoothness of F for the general hypersurface and the genus are classical. So it is decided outright, and its K-lines are finite and computable.

**3′.** In the oracle calls, the genus-one curves are explicit. By Theorem 1 of TheGenusOneLayerIsDecidableOverANumberFieldUnlessInfinitelyManyCurvesHaveInfiniteShaAtEveryPrime, one algorithm decides every such query whose Jacobian lies outside B_K. Over ℚ that set of Jacobians includes every curve of analytic rank ≤ 1. ∎

## 2. Theorem 2 (ℙ⁵)

Let C/K be a smooth projective genus-one curve, given by equations. For example, re-embed it as a plane cubic. Then κ(C) = 2 dim C = 2.

Theorem C(2) of SchemeOfLinesSharpBounds is stated over any infinite field. It gives, for every N′ ≥ κ(C) + 3 = 5 and all d ≫ 0, smooth hypersurfaces X ⊂ ℙ⁵_K with F(X) ≅ C. The effective search of [RL, Lemma 1.1] finds one, using general projections of S = C × ℙ¹ to ℙ⁵ and Gröbner tests over K. Then

  X has a K-line ⇔ C(K) ≠ ∅.

Other curves have κ = 2 as well:
- a curve with planar singularities: at a singular point e = 2 and the stratum is 0-dimensional;
- a finite scheme of embedding dimension ≤ 2.

So these schemes are realised in ℙ⁵ too. ∎

## 3. Corollary 3

- If GO(K) is undecidable, Theorem 2 makes the ℙ⁵ problem undecidable, so N*(K) ≤ 5. For N ≤ 3 the problem is decidable: F is finite, or X is a quadric surface or a plane. Hence N*(K) ∈ {4, 5}.
- If GO(K) is decidable, Theorem 1 makes the ℙ⁴ problem decidable, so N*(K) ≥ 5.
- The bound N*(K) ≤ 2n_K + 7 is [RL, Theorem 1] with c = 1 and d = n_K + 2. ∎

## 4. Remark on the degree ≥ N + 1 fragment

For d ≥ N + 1, every component of F has dimension ≤ N − 3. This is C. Yu, arXiv 2610.38812, Theorem 1.3, over ℂ; the same argument as Lemma 1.1 gives it for N = 4. So for each N, the fragment d ≥ N + 1 of the ℙ^N problem is ≤_T K-points on schemes of dimension ≤ N − 3. By Theorem C, every scheme W with κ(W) ≤ N − 3 occurs in some degree d ≫ 0 ≥ N + 1. In the notation of [T], the least undecidable N for this fragment therefore lies in [d_min(K) + 3, 2n_K + 7].
