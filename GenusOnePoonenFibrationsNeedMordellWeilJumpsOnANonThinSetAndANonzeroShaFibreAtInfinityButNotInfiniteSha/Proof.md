# Genus-one Poonen fibrations need Mordell–Weil jumps on a non-thin set and a nonzero Ш fibre at infinity, but not infinite Ш: proofs

Status: written proof, not independently audited.

## 0. Setting

K is a number field. A *nice* variety is smooth, projective and geometrically integral. Thin sets are in Serre's sense (*Topics in Galois Theory*, §3.1): for an irreducible K-variety X, a subset of X(K) is thin if it lies in a finite union of sets of type 1 (contained in a proper Zariski-closed subset) and of type 2 (π(Y(K)) for Y irreducible over K and π: Y → X dominant, generically finite of degree ≥ 2). By Hilbert irreducibility, 𝔸^n(K) is not thin.

**The design.** Poonen's method (JEMS 11 (2009)) and the encodings of the packages SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField (cited as [4a24]) and SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount (cited as [0f7a]) use a fibration

  μ: W → ℙ^1, W a nice K-variety,

and a pencil φ = [G : x_0^e] on ℙ^n, where G is a form of degree e whose restriction G(0, x_1, …, x_n) has no nontrivial zero in K^n (the anisotropic norm form in [4a24], [0f7a]). Write H = {x_0 = 0}. Then φ sends every K-point of H to ∞, and on 𝔸^n = {x_0 ≠ 0} it is the polynomial map g(x) = G(1, x). The two properties used are

- **(P1)** W_{g(x)}(K) ≠ ∅ for every x ∈ Σ, where Σ ⊆ 𝔸^n(K) is the set of K-points over which the encoding must succeed;
- **(P2)** W_∞(K) = ∅.

In [4a24] and [0f7a], (P1) is needed for every K-point of the affine encoding U_f and for every f, so it is needed for all x ∈ 𝔸^n(K) in the slice x ↦ (x, 0, 1) (every x is a zero of some f). So in that design Σ contains a translate of 𝔸^n(K) under a linear slice, and in particular Σ is not thin.

The dimension count is: the base U_f has dimension n_K, and the fibre dimension of μ is added. Poonen's Châtelet surfaces give n_K + 2. A fibration with one-dimensional fibres would give n_K + 1. Genus-zero fibres are excluded by GenusZeroFibrationsCannotReplacePoonensChateletBundleOverAnyNumberField (cited as [566f]). This package determines what a genus-one fibre would have to do.

## 1. The fibre at infinity is everywhere locally soluble (any fibre type)

**Theorem 1.1.** Let μ: W → ℙ^1 be a proper morphism of K-varieties, and E ⊆ 𝔸^1(K) a set with W_s(K) ≠ ∅ for every s ∈ E. Let v be a place of K such that ∞ is an accumulation point of E in ℙ^1(K_v). Then W_∞(K_v) ≠ ∅.

*Proof.* W is proper over K, so W(K_v) is compact, and μ: W(K_v) → ℙ^1(K_v) is continuous. Hence μ(W(K_v)) is compact, so closed. It contains E, since W_s(K) ⊆ W_s(K_v). It therefore contains the accumulation point ∞. ∎

**Corollary 1.2.** For the norm pencil, and for every pencil φ as in §0 with Σ ⊇ 𝔸^n(K) ∖ {proper closed set}, (P1) implies that W_∞ has a K_v-point at every place v. With (P2), W_∞ is a counterexample to the Hasse principle.

*Proof.* E := g(Σ) accumulates at ∞ at every single place: fix x ∈ 𝔸^n(K) with G(0, x) ≠ 0 whose line K·x is not contained in the exceptional closed set (both are Zariski-open conditions on x), and take c ∈ K^× with |c|_v → 0. Then g(x/c) = c^{−e}(G(0, x) + O(c)) → ∞ in K_v. The line K·x meets the exceptional set in finitely many points, so x/c ∈ Σ for all but finitely many such c. Apply Theorem 1.1. ∎

This matches Poonen's Châtelet bundle, whose fibre W_∞ is everywhere locally soluble without K-points. It also reproves the smooth case of [566f] Theorem 1.1(b): if W_∞ is a smooth conic, it is everywhere locally soluble, hence has a K-point by Hasse–Minkowski, so (P2) fails.

**Corollary 1.3 (genus one).** If the generic fibre of μ has genus one and W_∞ is smooth, then (P1) and (P2) force W_∞ to be an everywhere locally soluble genus-one curve without K-points, that is, a nonzero element of Ш(Jac W_∞ / K).

Such elements exist over every number field and can be written down by construction, with no conjecture about Ш: over ℚ, the curves of Lind, Reichardt and Selmer. Colliot-Thélène and Poonen (JAMS 13 (2000)) construct, over every number field, nonconstant one-parameter families of genus-one curves violating the Hasse principle, with the violation proved by a Brauer–Manin computation; Clark (J. reine angew. Math. 594 (2006)) gives genus-one curves of every index over every number field. So the fibre at infinity is not the obstacle.

## 2. No algebraic witness for (P1) (any fibre type)

Let X := W ×_{ℙ^1} (ℙ^n ∖ Bs φ), with the projection π: X → ℙ^n ∖ Bs φ. Here Bs φ = {x_0 = 0 = G} has codimension 2, and φ is defined at the generic point η_H of H, with φ(η_H) = ∞.

**Theorem 2.1.** Suppose X contains an integral closed subvariety M that dominates ℙ^n and is generically finite of degree e over ℙ^n (a *rational multisection of degree e*). Then W_∞ carries a K-rational 0-cycle of degree e. If e = 1, then W_∞(K) ≠ ∅.

*Proof.* Let R := O_{ℙ^n, η_H}, a discrete valuation ring with residue field K(H) and fraction field K(ℙ^n). Let R′ be the integral closure of R in K(M). It is finite over R (R is excellent), and torsion-free over a DVR, hence free of rank e. It is a semilocal Dedekind ring with maximal ideals 𝔪_1, …, 𝔪_k, and

  Σ_i e_i [κ(𝔪_i) : K(H)] = e,

with e_i the ramification indices. The generic point of M gives a K(M)-point of X. Since X → ℙ^n ∖ Bs φ is proper (a base change of μ) and R′_{𝔪_i} is a DVR, the valuative criterion extends it to an R′_{𝔪_i}-point of X. Its closed point lies over η_H, hence on X_{η_H} = W_∞ ×_K K(H). So W_∞ ⊗ K(H) has closed points z_i with residue fields κ(𝔪_i), giving a 0-cycle Σ e_i z_i of degree e over K(H).

Specialisation. Each z_i spreads out to an integral closed subscheme Z_i ⊆ W_∞ × H_0, finite and flat of degree [κ(𝔪_i) : K(H)] over a dense open H_0 ⊆ H. Since H ≅ ℙ^{n−1}, H(K) is Zariski dense, so there is h ∈ H_0(K). The fibre (Z_i)_h is a finite K-subscheme of W_∞ of length [κ(𝔪_i) : K(H)], that is, a 0-cycle of that degree. Summing with multiplicities e_i gives a 0-cycle of degree e on W_∞ over K.

If e = 1, then R′ = R, and we obtain a K(H)-point of W_∞, that is, a rational map H ⇢ W_∞ defined on a dense open subset of H. Evaluating at a K-point of that open set gives a K-point of W_∞. ∎

**Corollary 2.2.** Under (P2):
(a) the generic fibre W_η ⊗_{K(s)} K(ℙ^n) has no K(ℙ^n)-point, so in particular μ has no section;
(b) every rational multisection of the pulled-back fibration has degree divisible by ind(W_∞) ≥ 2 whenever ind(W_∞) = 1 forces a K-point. This holds when W_∞ is a smooth genus-one curve (Riemann–Roch), a conic, a Severi–Brauer variety, a quadric, or a Châtelet surface (Colliot-Thélène–Sansuc–Swinnerton-Dyer).

So the points required by (P1) can never come from an algebraic family of degree prime to the index of W_∞, over the pencil base or over ℙ^1. In Poonen's construction they come from the Hasse principle on the Châtelet fibres, an arithmetic input. For genus one, §3 shows what the arithmetic input must be.

## 3. Genus one: (P1) forces Mordell–Weil jumps on a non-thin set

Assume now that the generic fibre of μ is a curve of genus one. Let B ⊆ 𝔸^n be a dense open subset over which X → B is smooth (so every fibre over B is a smooth genus-one curve), and let J → B be the relative Jacobian, an elliptic curve over B. Then X_B → B is a torsor under J, with class α ∈ H^1(B, J), generic class α_B ∈ H^1(K(B), J), and fibre classes α(t) = [X_t] ∈ H^1(K, J_t) for t ∈ B(K). Note K(B) = K(ℙ^n) = K(x_1, …, x_n).

By Corollary 2.2(a), α_B ≠ 0. Let n_0 ≥ 2 be the period of α_B.

By Lang–Néron, J(K(B)) is finitely generated: it is finitely generated modulo the image of the K(B)/K-trace, and that image is a quotient of the Mordell–Weil group of the trace over K. So J(K(B))/n_0 is finite. For t ∈ B(K) there is a specialisation homomorphism sp_t: J(K(B)) → J_t(K), defined after shrinking B so that a finite set of representatives extends to sections.

**Lemma 3.1 (thin specialisation).** Let F be a finite étale group scheme over a smooth irreducible K-variety B, and γ ∈ H^1(B, F) with nonzero generic restriction. Then {t ∈ B(K) : γ(t) = 0} is thin.

*Proof.* γ is the class of an F-torsor T → B, finite étale, and γ(t) = 0 iff T_t(K) ≠ ∅. T is smooth, so its connected components T_1, …, T_r are irreducible and finite étale over B. If some T_j had degree 1, it would be a section, and T would be trivial at the generic point, against the hypothesis. So each T_j has degree ≥ 2, and {t : T_t(K) ≠ ∅} = ⋃_j π(T_j(K)) is thin. ∎

**Theorem 3.2.** Assume (P1) and (P2) with Σ ⊆ 𝔸^n(K) non-thin, and the generic fibre of genus one. Then there is a thin set Θ ⊆ B(K) such that for every t ∈ (Σ ∩ B(K)) ∖ Θ, which is a non-thin set, the specialisation map

  J(K(B))/n_0 J(K(B)) → J_t(K)/n_0 J_t(K)

is **not surjective**. Shrinking Θ further (still thin), for those t also J_t(K)_tors = sp_t(J(K(B))_tors), and therefore either

  rank J_t(K) > rank J(K(B)),  or  ℓ divides [J_t(K) : sp_t J(K(B))] for some prime ℓ | n_0.

*Proof.* Kummer theory gives β_B ∈ H^1(K(B), J[n_0]) mapping to α_B. After shrinking B, β_B and α are defined over B, the image of β in H^1(B, J) is α (an isomorphism of torsors over K(B) spreads out over a dense open), and the Kummer sequences over B and at each t ∈ B(K) are compatible with specialisation.

Let P_1, …, P_N represent J(K(B))/n_0. Put γ_j := β_B − δ_B(P_j) ∈ H^1(B, J[n_0]) (after shrinking). Each γ_j is generically nonzero: otherwise β_B = δ_B(P_j) and α_B = 0. By Lemma 3.1, Θ_j := {t : γ_j(t) = 0} is thin. Put Θ := ⋃ Θ_j ∪ (B(K) minus the points where the shrinkings hold).

Let t ∈ Σ ∩ B(K) ∖ Θ. By (P1), X_t(K) ≠ ∅, so α(t) = 0, so β(t) ∈ δ_t(J_t(K)), say β(t) = δ_t(Q). If Q ≡ sp_t(P) mod n_0 J_t(K) for some P ∈ J(K(B)), write P ≡ P_j mod n_0. Then β(t) = δ_t(sp_t P_j) = (δ_B P_j)(t), so γ_j(t) = 0 and t ∈ Θ_j, a contradiction. So Q is not in the image of sp_t modulo n_0, and the first claim holds. Σ ∩ B(K) is non-thin (Σ is non-thin and B is dense open), and removing a thin set leaves a non-thin set.

Torsion. By Merel's theorem (also statement 32 of Alpöge et al., uniform torsion, confirmed), the orders of torsion points of elliptic curves over K are bounded by a constant depending on [K:ℚ]. For each of the finitely many prime powers ℓ^k below that bound, J[ℓ^k] is finite étale over B. Its connected components of degree 1 are the sections, that is, J(K(B))[ℓ^k]. The set of t where J_t(K)[ℓ^k] is larger than sp_t(J(K(B))[ℓ^k]) is the union of the images of K-points of the components of degree ≥ 2, hence thin. Specialisation is injective on torsion, since J[N] is étale over B. Add these finitely many thin sets to Θ.

For t outside Θ, the torsion of J_t(K) is the specialised torsion. Suppose rank J_t(K) = rank J(K(B)) and no prime ℓ | n_0 divides the index of sp_t J(K(B)) in J_t(K). The index is finite, because the ranks agree and the torsion is matched. Then sp_t is surjective modulo n_0, contradicting the first claim. ∎

**Corollary 3.3.**
(a) If rank J(K(B)) = 0, then rank J_t(K) ≥ 1 for every t in a non-thin subset of Σ. So the Mordell–Weil rank jumps on a non-thin set of the pencil base.
(b) **Constant Jacobians never work.** If J ≅ E_0 × B for a fixed elliptic curve E_0/K (the fibres are torsors under one curve, as in families of twists of a fixed principal homogeneous space), then (P1) and (P2) cannot both hold for a non-thin Σ. Here J(K(B)) = Mor(B, E_0) = E_0(K), since a rational variety admits no nonconstant map to an elliptic curve, and sp_t is the identity onto J_t(K) = E_0(K) for every t. This contradicts Theorem 3.2.
(c) In the design of §0, (P1) for all f forces Σ to contain a slice of 𝔸^n(K), so (a) and (b) apply to any genus-one fibration used to reach dimension n_K + 1.

## 4. What this means for dimension n_K + 1

**Proposition 4.1 (the reduction, conditional on a fibration).** Suppose that for a number field K there is a computable genus-one fibration μ: W → ℙ^1 with W a nice surface such that:
- (G1) μ is smooth above every point of 𝔸^1(K);
- (G2) W_s(K) ≠ ∅ for every s ∈ 𝔸^1(K) (or at least for every value of the norm form used in [0f7a]);
- (G3) W_∞(K) = ∅.

Then the set of nice K-varieties of dimension d with a K-point is many-one Σ⁰₁-complete for every d ≥ n_K + 1.

*Proof.* Repeat [0f7a] §3, which is [4a24] Theorem 3.2(i), with W in place of the Châtelet bundle. The base is the affine encoding U_f of [0f7a], of dimension n_K, geometrically integral and smooth at its K-points. The variety V_f is the closure of the part of U_f ×_{𝔸^1} W that dominates U_f; it is irreducible because U_f ×_{𝔸^1} W → U_f is flat with geometrically integral generic fibre. Its dimension is n_K + 1, and Y_f is a resolution.

- A K-point over the hyperplane at infinity maps to ∞ by anisotropy, and W_∞(K) = ∅ by (G3).
- A K-point t of U_f has a K-point z in W_{N(t)} by (G2).
- By (G1) the fibration is smooth above t, and U_f is smooth at t, so V_f is regular at z and z lifts to Y_f.

Products with projective spaces give d > n_K + 1. ∎

The local-solubility half of [0f7a] (the Hasse-principle statement) needs in addition that every fibre over ℙ^1(K_v) has a K_v-point.

**Where the obstruction lies.** By §§1–3, any fibration as in Proposition 4.1 has:
- a nonzero Ш element at infinity, which is constructible unconditionally (Corollary 1.3);
- a generic fibre with no point over K(ℙ^n), which is also constructible;
- a non-constant Jacobian whose Mordell–Weil group jumps modulo n_0, beyond the generic group, at every K-point of a non-thin subset of the pencil base (Theorem 3.2).

For instance, when the generic rank is 0, the rank of J_t(K) must be positive on a non-thin set (Corollary 3.3(a)). This is a statement about ranks of infinitely many elliptic curves, not about Ш. Rank jumps on non-thin sets are predicted by the parity conjecture through root-number variation, but are not known unconditionally in families of this shape. None of the 41 confirmed statements gives a lower bound for ranks.

**Correction to an earlier barrier statement.** The round-7 report on the genus-one layer stated that genus-one fibre routes to dimension n_K + 1 "must construct infinite Ш". That barrier, from TheGenusOneLayerIsDecidableOverANumberFieldUnlessInfinitelyManyCurvesHaveInfiniteShaAtEveryPrime, applies to proofs that the genus-one point problem GO(K) itself is undecidable. The Poonen-type route of Proposition 4.1 is a many-one reduction from H10(K) through one fixed fibration and never asks GO(K) to be hard. Its exact requirement is (G2): rank jumps on a non-thin set, plus one Hasse-principle counterexample at infinity. Infinite Ш is not needed.

## References

- B. Poonen, *Existence of rational points on smooth projective varieties*, JEMS 11 (2009).
- J.-P. Serre, *Topics in Galois Theory*, §3 (thin sets, Hilbert irreducibility).
- S. Lang and A. Néron (Mordell–Weil over function fields).
- L. Merel (uniform torsion bound); L. Alpöge et al. (Dec 2026, confirmed), statement 32 (uniform torsion).
- J.-L. Colliot-Thélène and B. Poonen, *Algebraic families of nonzero elements of Shafarevich–Tate groups*, JAMS 13 (2000).
- P. L. Clark, *There are genus one curves of every index over every number field*, J. reine angew. Math. 594 (2006).
- J. W. S. Cassels; E. Selmer; C.-E. Lind; H. Reichardt (explicit Hasse-principle failures of genus one).
- J.-L. Colliot-Thélène, J.-J. Sansuc and P. Swinnerton-Dyer (Châtelet surfaces).
- M. Bhargava and A. Burungale, arXiv 2611.16130, 2612.08971; L. Alpöge et al. (Dec 2026, confirmed), through (★) and the base encoding.
- Repository packages: SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField; SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount; GenusZeroFibrationsCannotReplacePoonensChateletBundleOverAnyNumberField; TheGenusOneLayerIsDecidableOverANumberFieldUnlessInfinitelyManyCurvesHaveInfiniteShaAtEveryPrime.
