# Proofs

Notation and the moduli fact are as in UniformAdelicGaloisIndexOverFieldsOfBoundedDegree (cited below as UAG). S = S(d). For E/K non-CM with [K:ℚ] ≤ d, write H_E = ±ρ_{E,S}(G_K).

## Finiteness and computability of 𝓗_d

GL₂(ℤ_S) is topologically finitely generated, being a finite product of the ℓ-adic analytic groups GL₂(ℤ_ℓ). So it has only finitely many open subgroups of each index. Concretely, by Lemma 2 of UAG every H of index ≤ 2I_S(d) contains ∏_{ℓ∈S} U_{ℓ^{a_ℓ}} with ℓ^{a_ℓ} ≤ 2ℓ²I_S(d). So 𝓗_d is enumerated by listing the subgroups of the finite group GL₂(ℤ/n), n = ∏ ℓ^{a_ℓ}. By UAG Lemma 1, [GL₂(ℤ_S) : ρ_{E,S}(G_K)] ≤ I_S(d) and [ℤ_S^* : det] ≤ d, so H_E ∈ 𝓗_d.

Computability: I_S(d) is computable given 33 + 20 (UAG Theorem B), and given 33 + 14 when d = 1 (UAG Corollary D). For each H, the curve X_H over F_H, its genus, its gonality lower bound (7/800)[PSL₂(ℤ):Γ_H], and the j-map are computable by classical methods.

## Lemma 5

If [PSL₂(ℤ):Γ_H] > (1600/7)d, then gon_ℂ(X_H) > 2d (Abramovich, Thm 0.1). For e ≤ d, UAG Lemma 4 excludes positive-dimensional abelian translates in W_e. Since gon > e, every effective divisor of degree e is alone in its linear system, so Sym^e → W_e is injective. ∎

## Theorem 1 (ℚ, given 33 + 14)

(i) Compute 𝓗_1 as above. Here det H = ℤ_S^*, so F_H = ℚ.

(ii) For H ∈ 𝓗_1 with g(X_H) ≥ 2, compute a plane model of degree δ and coefficient height H₀. By 14 (`Plane`), every affine rational point has log height ≤ (15δ)^{2·10^9}(1 + H₀) + (15δ)^{4·10^{16}}. Points over singular points of the model and at infinity are finitely many and are found by resolving the model. So X_H(ℚ) is computable.

(iii) For each non-cuspidal non-CM point, compute j and the S-adic image of E_j: the level is bounded by Lemma 2 of UAG, and Galois groups of explicit division fields are computable. Record (j, H_{E_j}) if g(X_{H_{E_j}}) ≥ 2. If H_{E_j} = H' then j ∈ j(X_{H'}(ℚ)), so this enumeration over all H' with g ≥ 2 finds every pair in 𝒮.

(iv) Genus 0, decidable. If X_H(ℚ) = ∅ (a conic without points; Hasse–Minkowski), then H does not occur. Otherwise X_H ≅ ℙ¹. The points whose image is a proper subgroup H'' ⊊ H with H'' ∈ 𝓗_1 lie in the images of the maps X_{H''}(ℚ) → X_H(ℚ) of degree [H:H''] ≥ 2, finitely many maps. Their union is a thin set, and the CM and cuspidal points are finitely many. By Hilbert irreducibility, ℙ¹(ℚ) minus a thin set is infinite, so H occurs, infinitely often.

(v) Genus 1. X_H(ℚ) is empty, finite or infinite. Whether H occurs exactly depends on X_H(ℚ) minus the images of X_{H''}(ℚ), H'' ⊊ H, which are cosets of finite-index subgroups when the covers are isogenies. This is a Mordell–Weil computation that none of the 41 statements provides.

Corollary 4: (iii) lists, in particular, every j with S-adic image inside a non-split Cartan normaliser of level ℓ^k with g(X_ns^+(ℓ^k)) ≥ 2, for every ℓ ∈ S and every k. Levels outside the bound of UAG Cor C are empty. ∎

## Theorem 2 (degree ≤ d, given 33 + 20)

Let E/K have H_E = H. By the moduli fact, j(E) is the j-value of a non-cuspidal point x ∈ X_H(K) with K ⊇ F_H. Its residue field over F_H has degree e ≤ d.

**Rigid H.** By Lemma 5 and the argument of UAG Theorem B (the map φ_e: Sym^e X_H → J, D ↦ [D_H·D − e·Z]; no translates in its image; the second alternative of 20; finite-morphism height comparison), the F_H-rational divisor of x has computable height. Hence j(E) has computable height and degree ≤ d. There are finitely many such j, computable by enumeration, and for each one the S-adic image over each field K of degree ≤ d containing ℚ(j) is computable. So 𝒮_d^{rig} is finite and computable.

**Non-rigid H.** These satisfy [PSL₂(ℤ):Γ_H] ≤ (1600/7)d, a finite list that does not depend on I_S(d). Apply 20 to the image V_e of φ_e and to P = φ_e(D). Either the log height of P is bounded (computable), or there is an infinite subgroup H' with P·H' ⊆ V_e. In the latter case P lies in a translate P + B ⊆ V_e with B ≠ 0 the identity component of the Zariski closure of H'. So the points with unbounded height are exactly those on positive-dimensional translates inside V_e, and their F_H-points form cosets of B(F_H) intersected with the translate. ∎

## Theorem 3 (per-field count, given 33 + 23)

Let K have degree ≤ d. For each non-CM j ∈ K counted, pick E/K with j(E) = j and H = H_E with g(X_H) ≥ 2. The moduli fact gives a non-cuspidal point of X_H(K) over j, with X_H ⊗_{F_H} K a smooth projective geometrically integral curve over K of genus g(X_H) ≥ 2.

Different j give different points. Hence #{counted j} ≤ Σ_{H∈𝓗_d, g≥2} #X_H(K) ≤ Σ G(g(X_H) + [K:ℚ]) ≤ M(d), by 23 (`UniformPoints` with `degreeBound`, which is monotone).

𝓗_d is finite given 33: UAG Lemma 1 is unconditional for the finite set S(d), and 33 is what makes S(d) the right set. So M(d) exists given 33 + 23. It is computable once 𝓗_d is, i.e. given 33 + 20 + 23. ∎

## Fidelity notes

- 23 and 14 use hand-made genus and plane-model definitions; we read them as the standard notions, which appears correct.
- The computability of Jacobian presentations (charts and addition laws, as required by 20) and the effective height comparison for finite morphisms are classical but cited by name only.
