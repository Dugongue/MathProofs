# Containing a unirational surface, and having infinitely many rational points, are undecidable for smooth projective varieties over every number field: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field, *nice* means smooth, projective and geometrically integral, and n_K is the least number of unknowns for which H10(K) is many-one Σ⁰₁-complete. For ℚ, n_ℚ ≤ 27 unconditionally, and n_ℚ ≤ 22 under the premises of the external 3k+8 selector. A variety Z of dimension k is *K-unirational* if there is a dominant rational map ℙ^k ⇢ Z defined over K.

Inputs.
- (★) Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (arXiv 2612.08971).
- The map f ↦ X_f of package BrauerManinSufficiencyIsManyOneCompleteInDimensionTwoAboveTheUnknownCount (cited as **BM2**). The variety X_f is nice of dimension n + 2, built from the encoding U_f and the translated Châtelet bundle W^τ. Proposition 2.1 of BM2 and its proof give:
  - X_f(K) ≠ ∅ ⇔ f has a zero;
  - if q ∈ U_f(K), the resolution X_f → V_f is an isomorphism along the fibre over q, and that fibre is W^τ_s with s = τ(N(q)) ∈ 𝔸^1(K).

  Theorem 5.1 of BM2: if f has no zero, X_f(A_K)^{et,Br} ≠ ∅. The variety Y_f of package SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount would serve equally well for everything below except the Brauer statement.
- (Po) For s ∈ 𝔸^1(K), W_s is a smooth Châtelet surface y² − a z² = P_s(x) with P_s an irreducible quartic, and W_s(K) ≠ ∅ (Poonen, JEMS 2009, Prop. 6.2, as recorded in package SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField).
- (CTSSD) Colliot-Thélène–Sansuc–Swinnerton-Dyer (1987): a Châtelet surface with a K-point is K-unirational, and its K-points are Zariski dense.

## 1. The dichotomy

**Proposition 1.1.** For every nonconstant f, exactly one of the following holds.
(i) f has a zero, and X_f contains a smooth K-unirational surface S ≅ W_s. In particular X_f(K) is infinite, and its Zariski closure has dimension ≥ 2.
(ii) f has no zero, X_f(K) = ∅, and X_f(A_K)^{et,Br} ≠ ∅.

*Proof.*
(i) Let f(a) = 0 and q = (a, 0, 1) ∈ U_f(K). By BM2's proof of Proposition 2.1, X_f contains the fibre W^τ_{N(q)} = W_s with s := τ(N(q)) ∈ 𝔸^1(K), as a closed subvariety. By (Po), W_s is a smooth Châtelet surface with a K-point. By (CTSSD) it is K-unirational, so its K-points are Zariski dense in it.

(ii) This is BM2, Proposition 2.1 and Theorem 5.1. ∎

## 2. Decision problems

For a nice variety X over K, consider:
- UNI_k(X): X contains a K-unirational closed subvariety of dimension k;
- INF(X): X(K) is infinite;
- ZC_k(X): the Zariski closure of X(K) has dimension ≥ k;
- DENSE(X): X(K) is Zariski dense in X;
- POLY(X): for some (equivalently, every) ample height H on X there are c, δ > 0 with #{x ∈ X(K) : H(x) ≤ B} ≥ c B^δ for all large B.

**Lemma 2.1 (upper bounds).**
(a) UNI_k is Σ⁰₁.
(b) INF, ZC_k and DENSE are Π⁰₂.
(c) POLY is Σ⁰₂.

*Proof.* (a) Enumerate tuples of homogeneous polynomials defining a rational map g: ℙ^k ⇢ X over K. For each, check by elimination that it is defined on a dense open set, lands in X, and has image of dimension k; the last condition is the rank of the Jacobian at a generic point. The Zariski closure of the image is then a K-unirational closed subvariety of dimension k. Conversely, every such subvariety arises this way.

(b) INF: for every N there is a point of height > N.
ZC_k: for every closed subset Y ⊂ X of dimension < k there is x ∈ X(K) ∖ Y. Closed subsets can be enumerated by equations, and their dimension is computable.
DENSE is ZC_{dim X}.

(c) "There exist rational c, δ such that for every B ≥ B_0 the finite count ≥ c B^δ." Each count is computable by enumerating points of bounded height. Changing the ample height changes H by a bounded power, by Northcott-type comparison, which only changes δ. ∎

**Theorem 2.2.** Let K be a number field, d ≥ n_K + 2, and 1 ≤ k ≤ d − n_K. On nice d-folds over K:
(a) UNI_k is many-one Σ⁰₁-complete;
(b) INF, ZC_k and POLY are many-one Σ⁰₁-hard, and the reduction lands in varieties for which the three properties are equivalent to X(K) ≠ ∅;
(c) all instances of the reduction with X(K) = ∅ have nonempty étale Brauer–Manin set.

For ℚ: d ≥ 29 unconditionally (k ≤ d − 27), or d ≥ 24 under the selector premises (k ≤ d − 22).

*Proof.* Put r := d − n_K − 2. For f in n_K unknowns, map f ↦ X_f × ℙ^r. Map the zero polynomial to ℙ^d, and a nonzero constant to a fixed nice pointless d-fold.

If f has a zero, X_f × ℙ^r contains S × ℙ^r. This is a K-unirational variety of dimension 2 + r = d − n_K, and it contains K-unirational subvarieties of every dimension k ≤ d − n_K (products of S or a point of S with linear subspaces). It has infinitely many points, its K-points have closure of dimension ≥ d − n_K, and a dominant map ℙ^{d − n_K} ⇢ S × ℙ^r gives ≫ B^δ points of height ≤ B.

If f has no zero, X_f × ℙ^r has no K-points, so all four properties fail.

Membership in (a) is Lemma 2.1(a). For (c), étale Brauer–Manin sets of products with ℙ^r are as in BM2, Theorem 6.1. ∎

**Corollary 2.3.** For nice varieties of dimension ≥ n_K + 2 over any number field, no algorithm decides whether there are infinitely many rational points, or whether the number of points of height ≤ B grows at least polynomially. This holds even on varieties where the étale Brauer–Manin obstruction is empty. The complementary sets, "finitely many points" and "subpolynomial growth", are Π⁰₁-hard, and on the instances of the reduction they coincide with "no points".

## 3. Zariski density and weak approximation: what the reduction cannot reach

**Proposition 3.1.** For every instance X = X_f × ℙ^r of the reduction, X(K) is not Zariski dense. More precisely, X(K) lies in the preimage of the closure of the zero set of f, whose dimension is ≤ (n_K − 1) + 2 + r = d − 1 in X. Hence:
- every instance with X(K) ≠ ∅ fails weak approximation, since X(K) is not even Zariski dense, while X(K_v) is Zariski dense at every v;
- DENSE and weak approximation are constantly false on the image of the reduction, so this reduction gives no information about them.

*Proof.* The projection X_f → Ū_f maps K-points to K-points of U_f (the boundary fibre W_∞ has none), and those lie over f^{-1}(0) × C_aff(K). That set has dimension ≤ n_K − 1, since C_aff(K) is finite. Adding the fibre dimension 2 and r gives the bound. ∎

**Remark 3.2 (shape of any density-hard reduction).** A many-one reduction from H10(K) to DENSE must send instances with a zero to varieties with Zariski-dense points, and instances without a zero to varieties without dense points. For a family on which "X(K) ≠ ∅ ⇒ X(K) dense" holds, this is the same as a point-hard family. Two kinds of family have this property.
- Rationally connected varieties with a computable Brauer group. For these, Colliot-Thélène's conjecture (density of X(K) in X(A_K)^{Br}), which is not assumed here, would make existence decidable. So such a family must contain varieties that are not rationally connected.
- Torsors under abelian varieties of positive rank, where the questions are about Ш.

So density hardness is not obtained here. Placing DENSE inside Π⁰₂ is all that is proved.

## 4. Relation to earlier packages

- SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount proved that "contains a K-rational curve" (UNI_1) is Σ⁰₁-complete in dimension n_K + 2. Theorem 2.2 extends this to UNI_k for every k ≤ d − n_K. It also adds infinitude, the dimension of the Zariski closure and polynomial growth.
- In this series these are the first statements about the *size* of X(K), as opposed to its emptiness. They hold on the same instances that defeat the descent obstruction. The proofs are short consequences of Poonen's fibres being Châtelet surfaces.

## References

B. Poonen, JEMS 11 (2009). J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer, J. reine angew. Math. 373, 374 (1987). J.-L. Colliot-Thélène, *Points rationnels sur les fibrations* (2003), for the density conjecture mentioned in Remark 3.2. Companion packages: BrauerManinSufficiencyIsManyOneCompleteInDimensionTwoAboveTheUnknownCount, SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount, SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField.
