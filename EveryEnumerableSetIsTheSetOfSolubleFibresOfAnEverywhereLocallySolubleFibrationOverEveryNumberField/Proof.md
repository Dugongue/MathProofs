# Every enumerable set is the set of soluble fibres of an everywhere locally soluble fibration, over every number field: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field with a fixed computable presentation. *Nice* means smooth, projective and geometrically integral. A K-variety Z is *everywhere locally soluble* (ELS) if Z(K_v) ≠ ∅ for every place v. For a morphism ρ: X → ℙ^k and b ∈ ℙ^k(K), X_b := ρ^{-1}(b) is the scheme-theoretic fibre. W_e is the e-th computably enumerable (c.e.) subset of ℕ. For subsets of K^k, "c.e." refers to the fixed presentation.

Inputs.
- (★) ℤ is Diophantine in K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).
- (DPRM) Every c.e. relation on ℕ is Diophantine over ℕ, uniformly in an index, via one universal polynomial.
- (SP2) The package SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount. It fixes a prime p unramified in K, the genus-2 curve C: y² = h(u) := 1 + p u^5 with C_aff(K) computable by effective Mordell (Alpöge statements 14–16), and, for f ∈ K[x_1, …, x_n] nonconstant of degree D, a curve function G with a pole of prime order ℓ > D at the unique point at infinity P_∞ of C, vanishing simply at every point of C_aff(K). It sets
  U_f := {f(x) = G(u, y), y² = h(u)} ⊆ 𝔸^{n+2}
  and builds a nice variety Y_f of dimension n + 2 with a morphism β_f: Y_f → Ū_f ⊆ ℙ^{n+2} (Ū_f the projective closure). We use these facts, all in SP2 (Proposition 2.1, Theorem 3.1 and their proofs):
  - (S1) U_f is geometrically integral, smooth at every K-point, and U_f(K) = {(x, u, y) : f(x) = 0, (u, y) ∈ C_aff(K)}.
  - (S2) β_f(Y_f(K)) = U_f(K). Every K-point of Y_f lies over U_f(K) (a K-point over the hyperplane t_0 = 0 would lie over the pointless fibre W_∞), and every point of U_f(K) has a K-point above it.
  - (S3) Over a point q of U_f with q smooth on U_f and ψ(q) := N(q) outside the finite non-smooth locus Δ of the Châtelet bundle μ: W → ℙ^1, the variety Y_f is isomorphic to V_f, which is regular there. The β_f-fibre is the smooth Châtelet surface W_{ψ(q)}. Here N is the anisotropic norm form in the n + 2 affine coordinates used for the pencil ψ = [N : t_0^{n+2}].
- (Po) Poonen, JEMS 11 (2009), as recorded in SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField, Lemma 1.2 and §1:
  - W_s(K_v) ≠ ∅ for every place v and every s ∈ ℙ^1(K_v);
  - W_s(K) ≠ ∅ for s ∈ 𝔸^1(K), and W_∞(K) = ∅;
  - Δ ∩ ℙ^1(K) = ∅.
- (CTSSD) A smooth Châtelet surface with a K-point is K-unirational (Colliot-Thélène–Sansuc–Swinnerton-Dyer, 1987).
- (Res) Resolution of singularities in characteristic 0, by blowups centred in the singular locus.

**Lemma 0.1 (uniform Diophantine representation).** For each k ≥ 1 there are μ = μ_K(k) ∈ ℕ and a polynomial F ∈ K[E, X_1, …, X_k, Z_1, …, Z_μ], computable from K, with the following property. For every e ∈ ℕ, the e-th c.e. subset S_e ⊆ K^k satisfies

  S_e = {x ∈ K^k : ∃ z ∈ K^μ, F(e, x, z) = 0}.

*Proof.* Fix a basis 1 = θ_0, …, θ_{n−1} of K/ℚ. Write each x_i as Σ_j (a_{ij}/b_i) θ_j with b_i ≥ 1 and gcd(a_{i0}, …, a_{i,n−1}, b_i) = 1. This representation is unique. Let c(x) ∈ ℕ be a fixed computable injective coding of these integer tuples by Cantor pairing.
- The relation "c = c(x)" is the conjunction of polynomial identities among integers together with the gcd condition, which is c.e. on integer tuples and hence Diophantine over ℤ by DPRM.
- "c ∈ W_e" is Diophantine in (e, c) by the universal polynomial of DPRM.
- Every integer unknown is replaced by a K-unknown constrained to ℤ by (★). Every ℕ-unknown is replaced by a sum of four squares of ℤ-unknowns.

The resulting finite system over K is equivalent to a single equation. Take the norm form of a field extension of K of degree equal to the number of equations; it is anisotropic, so it vanishes only at 0, and substituting the equations into it gives one equation. The number μ of unknowns depends only on k and K, not on e. ∎

## 1. The realisation theorem

Fix a rational prime p_0 unramified in K. Then d := p_0 is not a square in K, because it has valuation 1 at every place above p_0. For a polynomial F(x, z) put

  f(x, z, t) := F(x, z)² − d (t² − t)²   (one new unknown t).

Since d is not a square, a² − d b² = 0 in K forces a = b = 0. So

  f(x, z, t) = 0 ⇔ F(x, z) = 0 and t ∈ {0, 1}.   (1.1)

For every fixed b ∈ K^k the polynomial f(b, z, t) has degree 4 in t, with leading coefficient −d ≠ 0. In particular it is never constant.

**Theorem 1.1.** Let K be a number field and k ≥ 1. There is a computable map e ↦ (X_e, ρ_e) such that:
(a) X_e is a nice K-variety of dimension μ_K(k) + k + 3, and ρ_e: X_e → ℙ^k is a morphism;
(b) ρ_e(X_e(K)) = S_e, and in particular X_e has no K-point over the hyperplane at infinity;
(c) for every b ∈ 𝔸^k(K), the fibre X_{e,b} is everywhere locally soluble;
(d) for every b ∈ S_e, the fibre X_{e,b} contains a smooth K-unirational surface, so its K-points are infinite and Zariski dense in that surface;
(e) the generic fibre of ρ_e is geometrically integral, so all fibres over a dense open subset of 𝔸^k are nice.

There is also one fixed nice variety X* with a morphism ρ*: X* → ℙ^{k+1} such that (b′) for every e ∈ ℕ and x ∈ K^k, X*_{(e,x)}(K) ≠ ∅ ⇔ x ∈ S_e, and (c), (d) hold for the fibres over 𝔸^{k+1}(K).

*Proof.* Put F_e(x, z) := F(e, x, z), f_e := F_e² − d(t² − t)², in n := k + μ + 1 unknowns (x, z, t), and let D := deg f_e ≥ 4. We may assume f_e is nonconstant; it is, by the t-term. Apply SP2 to f_e. This gives U_e := U_{f_e} ⊆ 𝔸^{n+2}, with coordinates (x, z, t, u, y), and Y_e := Y_{f_e} of dimension n + 2 = μ + k + 3, together with β_e: Y_e → Ū_e ⊆ ℙ^{n+2}, where t_0 is the homogenising coordinate.

*Step 1 (the map to ℙ^k).* Let ρ′ := [x_1 : … : x_k : t_0] ∘ β_e: Y_e ⇢ ℙ^k. It is a morphism off I := β_e^{-1}({x_1 = … = x_k = t_0 = 0}), a closed subset of β_e^{-1}({t_0 = 0}). By (S2), Y_e(K) ∩ β_e^{-1}({t_0 = 0}) = ∅, so I(K) = ∅. Let Γ ⊆ Y_e × ℙ^k be the closure of the graph of ρ′|_{Y_e ∖ I}. The projection Γ → Y_e is an isomorphism over Y_e ∖ I, so Γ is smooth there. Let X_e → Γ be a resolution (Res) whose centres lie in Γ_sing, which lies over I. Then X_e is nice and birational to Y_e, and ρ_e := pr_2 is a morphism. A K-point of X_e maps to a K-point of Y_e, which is not in I. So X_e(K) → Y_e(K) is a bijection, compatible with ρ_e and ρ′. This proves (a).

*Step 2 (rational points, (b)).* By (S2) and (S1),
  ρ_e(X_e(K)) = x(U_e(K)) = {x : ∃ z, t with f_e(x, z, t) = 0} = {x : ∃ z, F_e(x, z) = 0} = S_e,
using (1.1) and the fact that (u, y) ranges over the nonempty finite set C_aff(K).

*Step 3 (local solubility of every fibre, (c)).* Fix b ∈ K^k, z_0 ∈ K^μ and a place v. Set c := F_e(b, z_0) ∈ K and
  P(s) := f_e(b, z_0, s) = c² − d (s² − s)²,
a polynomial of degree 4 in s. Consider the affine curve Δ′ := {(s, Q) ∈ 𝔸^1 × C_aff : P(s) = G(Q)}.
- Above t = ∞ the parameter s has one place, of ramification index 4 (P is a polynomial of degree 4).
- C has one place, P_∞, of index ℓ, where ℓ > D ≥ 4 is an odd prime.

As gcd(4, ℓ) = 1, the argument of SP2, Proposition 2.1(d) applies verbatim. The normalisation of Δ′ has exactly one place Q_∞ above ∞. It is Galois-invariant, hence a K-point, and a smooth point of the normalisation.

So the K_v-points near Q_∞ form a one-dimensional K_v-analytic manifold. It gives points (s, Q) ∈ Δ′(K_v) with Q → P_∞ and |s|_v → ∞. At such Q the differential of G on C is nonzero, because G is a uniformiser to the power −ℓ times a unit. So q := (b, z_0, s, Q) is a smooth K_v-point of U_e with x-coordinate b.

The function ψ = N(b, z_0, s, u, y) is nonconstant along this analytic curve. Indeed Δ′ is integral (SP2's tensor-product argument), and at Q_∞ the functions s, u, y have poles of orders ℓ, 8 and 20. These orders are distinct, since ℓ is an odd prime > 4. Over K̄, N is a product of linear forms, and each has a nonzero coefficient on each coordinate (the coefficients are conjugates of basis elements). So each linear factor, restricted to Δ′, has a pole at Q_∞; no cancellation is possible between distinct pole orders. Hence ψ has a pole at Q_∞. By the identity theorem it is nonconstant on the analytic arc, and we may choose q on it with ψ(q) ∉ Δ.

By (Po), W_{ψ(q)}(K_v) ≠ ∅. By (S3), Y_e ≅ V_e is regular above q, so we get a point of Y_e(K_v) over q. It lies off I, since the x-coordinate b is finite, so it gives a point of X_{e,b}(K_v).

*Step 4 ((d)).* Let b ∈ S_e, with F_e(b, z) = 0 for some z, and let q := (b, z, 0, u, y) with (u, y) ∈ C_aff(K) (for instance (0, 1)). Then q ∈ U_e(K), and q is a smooth point of U_e by (S1). Also ψ(q) ∈ 𝔸^1(K), so ψ(q) ∉ Δ by (Po). By (S3), the fibre of Y_e, hence of X_e (off I), over q is the smooth Châtelet surface W_{ψ(q)}. By (Po) it has a K-point, and by (CTSSD) it is K-unirational. It lies in X_{e,b}.

*Step 5 ((e)).* Let η be the generic point of 𝔸^k and L := K(x_1, …, x_k). The slice U_e ∩ {x = η} is U_{g} for g(z, t) := f_e(η, z, t) ∈ L[z, t], which is nonconstant of degree ≤ D < ℓ.
- SP2, Proposition 2.1(c) holds over any field of characteristic 0: Lüroth in the Gordan–Igusa form, and the one-place-at-infinity count, are geometric. So U_g is geometrically integral over L.
- The β-fibres over its generic point are geometrically integral Châtelet surfaces.

So the generic fibre of ρ_e contains a dense open subset that is geometrically integral over L, and it is irreducible because X_e is. Hence it is geometrically integral. By generic smoothness, and by constructibility of geometric integrality (EGA IV 9.7.7), the fibres over a dense open subset of 𝔸^k are nice.

*The fixed form.* Apply Steps 1–5 to f(E, x, z, t) := F(E, x, z)² − d(t² − t)², with base coordinates (E, x) and ρ* = [E : x_1 : … : x_k : t_0]. For e ∈ ℕ the fibre over (e, x) has a K-point iff ∃z, F(e, x, z) = 0, iff x ∈ S_e. Step 3 works for every (e, x) ∈ K^{k+1}. ∎

**Remark 1.2.** The soluble fibres in Theorem 1.1 contain unirational surfaces, so they have Zariski-dense points on a surface but are not themselves known to have dense points. The set X_e(K) is never Zariski dense in X_e when S_e ⊆ ℤ^k, since its image ρ_e(X_e(K)) ⊆ ℤ^k is then not dense in the base. The witness coordinates (z, t, u, y) are what stops X_e(K) from being dense in X_e even when S_e = K^k (see WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses).

## 2. The Hasse principle in families

For a pair (X, ρ) with X nice and ρ: X → ℙ^k a morphism, define
- Sol(X, ρ) := ρ(X(K)) ∩ 𝔸^k(K), the base points with a soluble fibre;
- LS(X, ρ) := {b ∈ 𝔸^k(K) : X_b(A_K) ≠ ∅};
- HF(X, ρ) := LS ∖ Sol, the fibres over 𝔸^k(K) that fail the Hasse principle.

**Lemma 2.1 (upper bounds).** Uniformly in (X, ρ):
- Sol is c.e.;
- LS is decidable;
- HF is co-c.e. relative to the decidable set LS.

*Proof.* Sol: enumerate X(K). LS: for a projective K-scheme Z (here Z = X_b, computable from b), whether Z(A_K) ≠ ∅ is decidable. This is standard; see Poonen, *Rational points on varieties* (AMS 2017), on computing adelic points.
- Decompose Z into its K-irreducible components and compute for each whether it is geometrically irreducible.
- A geometrically integral component has K_v-points at every place v outside an explicit finite set, by Lang–Weil and Hensel applied to a smooth model.
- A K-irreducible component that is not geometrically irreducible has its K_v-points inside the intersection of its geometric components at every place v where those components are not defined over K_v. Recurse on that intersection, which has smaller dimension.
- At each of the finitely many remaining places, Z(K_v) ≠ ∅ is a sentence in the decidable theory of K_v (Tarski for ℝ and ℂ; Ax–Kochen–Ershov for finite extensions of ℚ_p).

The recursion terminates and leaves finitely many places to check, so LS is decidable. HF = LS ∖ Sol is therefore co-c.e., uniformly. ∎

**Theorem 2.2.** Let K be any number field and k ≥ 1. On pairs (X, ρ: X → ℙ^k) with X nice, the following hold under many-one reductions.
1. "Sol ≠ ∅" is Σ⁰₁-complete.
2. "HF = ∅", that is, every fibre over 𝔸^k(K) satisfies the Hasse principle, is Π⁰₂-complete. So is "HF ∩ ℤ^k = ∅".
3. "HF is finite" is Σ⁰₃-complete, and "HF is infinite" is Π⁰₃-complete. The same holds for HF ∩ ℤ^k.
4. For every M ⊆ {0, 1, 2, …, ω} with M ∩ ℕ computable, "|Sol| ∈ M" is many-one equivalent to C_M := {e : |W_e| ∈ M}. So it sits at the exact level of the Ershov or arithmetical hierarchy recorded in the cardinality theorem of SolutionCountLevelsUnderSingleFoldRepresentations, Theorem 1.1:
   - exactly one soluble fibre: d.c.e.-complete;
   - finitely many and at least one: Σ⁰₂-complete;
   - infinitely many: Π⁰₂-complete.

The hard instances can be taken with every fibre over 𝔸^k(K) everywhere locally soluble, so that HF = 𝔸^k(K) ∖ Sol. All of them occur along the lines {e} × 𝔸^k of the one fixed variety X* of Theorem 1.1.

*Proof.* Upper bounds, from Lemma 2.1:
1. Σ⁰₁.
2. ∀b [b ∉ LS ∨ ∃ point in X_b]: Π⁰₂.
3. ∃ finite F ⊆ 𝔸^k(K) ∀ b ∉ F [b ∉ LS ∨ b ∈ Sol]: Σ⁰₃.
4. Sol is c.e., so |Sol| ∈ M ≤_m C_M via an index of Sol.

Lower bounds: take k = 1 (for k > 1 use S × K^{k−1}) and apply Theorem 1.1 to suitable c.e. sets S. Every fibre over 𝔸^1(K) is ELS, so HF = K ∖ S.
- For 1, take S = W_e.
- For 2, take S := (K ∖ ℕ) ∪ W_e. Then HF = ℕ ∖ W_e, which is empty iff W_e = ℕ, and Tot = {e : W_e = ℕ} is Π⁰₂-complete. The integer version is the same.
- For 3, take the same S. HF is finite iff W_e is cofinite, and Cof is Σ⁰₃-complete.
- For 4, take S = W_e. Then |Sol| = |W_e| exactly, which gives C_M ≤_m "|Sol| ∈ M".

For the fixed variety, use X* with base coordinates (e, x) and the c.e. family S_e chosen as above, uniformly in e. ∎

**Corollary 2.3.** Over every number field there is one nice variety X* → ℙ^2, all of whose fibres over 𝔸^2(K) are everywhere locally soluble, such that:
- the set of e ∈ ℕ for which only finitely many fibres over {e} × 𝔸^1(K) violate the Hasse principle is Σ⁰₃-complete;
- the set of e for which none does is Π⁰₂-complete.

## 3. Relation to earlier packages and to conjectures

- **FixedFamiliesOfVarietiesAndMovingInvariants, Theorem 1** gives a regular projective Y → ℙ^1 × ℙ^1 over ℚ (and over totally real fields), possibly a disjoint union of varieties, whose fibres have ℚ-points along W_e. Theorem 1.1 here adds four things:
  - it holds over every number field, by (★);
  - the total space is one nice variety;
  - every fibre over the affine base is everywhere locally soluble;
  - the soluble fibres contain unirational surfaces.

  The local solubility is what turns soluble-fibre statements into statements about the **Hasse principle in families**.
- **MurphysLawForTheTopologyOfRationalPoints, Theorem B** (value sets of morphisms are exactly the c.e. sets, over ℚ) now holds over every number field with a nice source variety. Its Theorem D, Mazur's question for the closures of value sets, transfers to every K with a real or complex place by the same argument.
- **Poonen's bundle W → ℙ^1** has every fibre ELS and exactly one Hasse failure, at ∞. Theorem 1.1 says the pattern of Hasse failures among ELS fibres can be any co-c.e. subset of K, and Theorem 2.2 places "finitely many failures" at Σ⁰₃.
- **Conjectural contrast.** If the generic fibre is rationally connected, then Colliot-Thélène's conjecture (Brauer–Manin is the only obstruction), together with Harari's fibration results, predicts that the Hasse failures among fibres are explained by finitely many Brauer classes. They would then form a set determined by local conditions, and Theorem 2.2 could not hold on such families. The generic fibre in Theorem 1.1 is a Châtelet bundle over a non-rationally-connected base U_g. This is consistent with those conjectures, and it shows that their rational-connectedness hypothesis cannot be removed.

## 4. Open questions

1. Can the generic fibre be taken rationally connected? By §3 this would contradict Colliot-Thélène's conjecture in combination with effectivity.
2. Can the fibre dimension be reduced? Fibres here have dimension μ_K(1) + 3.
3. Can every fibre, and not only the general one, be nice?
4. Can the soluble fibres be made to have Zariski-dense K-points? This is the fibrewise-density question of the companion package on curves and density.

## References

Alpöge et al. (Dec 2026, confirmed), statements 14–16. M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. B. Poonen, JEMS 11 (2009). J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer, J. reine angew. Math. 373, 374 (1987). D. Harari, Duke Math. J. 75 (1994). M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich (DPRM). R. I. Soare, *Recursively enumerable sets and degrees* (Tot, Cof). H. Hironaka (1964). Companion packages: SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount, SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField, FixedFamiliesOfVarietiesAndMovingInvariants, MurphysLawForTheTopologyOfRationalPoints, SolutionCountLevelsUnderSingleFoldRepresentations.
