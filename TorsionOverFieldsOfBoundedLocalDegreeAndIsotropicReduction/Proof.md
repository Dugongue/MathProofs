# Proofs

Notation as in the README. G_K = Gal(ℚ̄/K). For an algebraic L ⊃ K, L_ι is the compositum of ℚ_p·ι(F) over finite F ⊂ L.

## 0. Preliminaries

**Lemma 0.1.** If [ℚ_p ι(F) : ℚ_p] ≤ D for every finite F ⊂ L, then L_ι is a field of degree ≤ D over ℚ_p, and ι(L) ⊂ L_ι.

*Proof.* The finite subextensions F form a directed system, so the fields ℚ_p ι(F) form a directed system of extensions of degree ≤ D. Pick F* with [ℚ_p ι(F*) : ℚ_p] maximal. For any F, ℚ_p ι(F F*) contains ℚ_p ι(F*) and has degree ≤ D, so it equals ℚ_p ι(F*) and contains ℚ_p ι(F). Hence L_ι = ℚ_p ι(F*). ∎

**Lemma 0.2.** If F/ℚ_p is finite of degree ≤ D, then #μ(F) ≤ w(p, D) = 2D(p^D − 1).

*Proof.* μ(F) = μ′ × μ_{p^∞}(F), where μ′ is the prime-to-p part. μ′ injects into the residue field (Hensel), so #μ′ ≤ q − 1 ≤ p^D − 1. If μ_{p^k} ⊂ F with k ≥ 1, then p^{k−1}(p − 1) = [ℚ_p(μ_{p^k}) : ℚ_p] ≤ D, so p^k ≤ pD/(p − 1) ≤ 2D. ∎

**Lemma 0.3.** If L has local degree ≤ D at ι, then A(L)_tors injects into A(L_ι)_tors, which is finite. Also μ(L) is cyclic of order dividing #μ(L_ι) ≤ w(p,D).

*Proof.* ι: L → L_ι is an injective field homomorphism, so A(L) → A(L_ι) is injective. For a finite extension F/ℚ_p, A(F) is a compact p-adic Lie group. It contains an open subgroup isomorphic, through the formal logarithm, to a torsion-free group O_F^g, and that subgroup has finite index. So A(F)_tors is finite. The statement about μ(L) follows from Lemma 0.2 because ι(μ(L)) ⊂ μ(L_ι). ∎

## 1. Theorem A (potentially good reduction, uniform)

Let F = L_ι, so [F:ℚ_p] ≤ D. A has potentially good reduction over K_v, hence over F. Let m = 3 if p ≠ 3 and m = 4 if p = 3. By Serre–Tate (cited by name: potentially good reduction gives good reduction over F(A[m]) for m ≥ 3 prime to p), A has good reduction over F′ = F(A[m]). We have [F′:F] ≤ #GL_{2g}(ℤ/m) ≤ m^{4g²} ≤ 4^{4g²}, so [F′:ℚ_p] ≤ D′ := D·4^{4g²}. Let k′ be the residue field of F′, with q′ = #k′ ≤ p^{D′}, ramification index e′ ≤ D′, and m′ the maximal ideal.

Let 𝒜 be the abelian scheme over O_{F′}. Then A(F′) = 𝒜(O_{F′}), and the exact sequence

  0 → Â(m′) → A(F′) → Ã(k′) → 0

holds, where Â is the formal group of dimension g. Hence #A(F′)_tors ≤ #Ã(k′)·#Â(m′)_tors.

- Weil bound: #Ã(k′) ≤ (1 + √q′)^{2g} ≤ (1 + p^{D′/2})^{2g}.
- Let r = ⌊e′/(p−1)⌋ + 1. For r > e′/(p − 1), the formal logarithm is an isomorphism from Â(m′^r) onto (m′^r)^g, which is torsion-free. So Â(m′)_tors injects into Â(m′)/Â(m′^r). That quotient has order q′^{g(r−1)} ≤ p^{D′·g·D′}.

Hence #A(L)_tors ≤ #A(F)_tors ≤ #A(F′)_tors ≤ (1 + p^{D′/2})^{2g} p^{gD′²} = c(g, p, D). No Galois hypothesis on L was used. ∎

## 2. Theorem C (isotropic reduction)

Let T = A(L)_tors. It is finite by Lemma 0.3. Let w = #μ(L), which is finite and ≤ w(p,D).

(i) **T is G_K-stable.** L/K is Galois, so σ(L) = L for every σ ∈ G_K. A is defined over K, so σ maps A(L) into A(L) and preserves orders.

(ii) **H := wT is G_K-stable,** since multiplication by w commutes with σ.

(iii) **H is isotropic.** Let λ: A → A^∨ be a polarisation over K and e_n^λ(P, Q) = e_n(P, λQ) for P, Q ∈ A[n]. This pairing is bilinear and G_K-equivariant. It also satisfies the compatibility e_n^λ(mP, mQ) = e_{mn}^λ(P, Q)^m for P, Q ∈ A[mn]. That identity comes from the standard identity e_n(mP, Q′) = e_{mn}(P, Q′) for P ∈ A[mn], Q′ ∈ A^∨[n], applied with Q′ = mλQ, together with bilinearity.

Let u, v ∈ H ∩ A[n] and write u = wu′, v = wv′ with u′, v′ ∈ T. Then nwu′ = 0 and nwv′ = 0, so u′, v′ ∈ A[nw]. Hence e_n^λ(u, v) = e_{nw}^λ(u′, v′)^w. Both u′ and v′ are L-rational and λ is defined over K ⊂ L, so ζ = e_{nw}^λ(u′, v′) is fixed by G_L, that is, ζ ∈ μ(L). Since μ(L) is cyclic of order w, ζ^w = 1. Hence e_n^λ(u, v) = 1.

(iv) **Index.** For a finite abelian group T, #(T/wT) = #T[w] ≤ #A[w] = w^{2g}.

So #T ≤ w^{2g}·#H. H is a K-rational (G_K-stable) isotropic subgroup, and its points are L-rational. ∎

**Lemma 2.1.** For g = 1, a finite isotropic subgroup H of E is cyclic.

*Proof.* Write H ≅ ℤ/a × ℤ/b with b | a. Then H ⊃ E[b]. But e_b is nondegenerate on E[b], so it is nontrivial unless b = 1. ∎

## 3. Theorem B (elliptic curves)

Let E/K, [K:ℚ] ≤ d, and let L/K be Galois of local degree ≤ D at ι.

**Case 1: E has CM.** Then j(E) is an algebraic integer, so E has potentially good reduction at v. Theorem A gives #E(L)_tors ≤ c(1, p, D).

**Case 2: E is non-CM.** By Theorem C and Lemma 2.1, T = E(L)_tors has a G_K-stable cyclic subgroup H with #T ≤ w²·#H. A G_K-stable cyclic subgroup of order N is the kernel of a K-rational cyclic N-isogeny. By Theorem 1 of UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree (given 33 + 23 jointly), N divides N_0(d). Hence #T ≤ w(p,D)²·N_0(d).

**Over ℚ.** By Mazur and Kenku (cited by name), every ℚ-rational cyclic isogeny of an elliptic curve over ℚ, CM or not, has degree ≤ 163. So #E(L)_tors ≤ 163·w(p,D)² in Case 2, and Case 1 is as before. This is unconditional. ∎

*Remark.* Case 2 does not use the reduction type at v. Theorem A is needed only for CM curves, where isogeny degrees are unbounded (every split prime of the CM order gives a rational isogeny over a field containing the CM field).

## 4. Theorem D (converse for prime degrees)

Assume the hypothesis of Theorem D with bound B. Let E/K have split multiplicative reduction at v, and let C ⊂ E[ℓ] be a G_K-stable line, ℓ > B prime. The prime ℓ = p is allowed: the sequence below comes from Tate's uniformisation and holds for every ℓ.

Let D_ι ⊂ G_K be the decomposition group of ι, identified with G_{K_v}. By Tate's uniformisation E ≅ 𝔾_m/q^ℤ over K_v, there is an exact sequence of D_ι-modules

  0 → μ_ℓ → E[ℓ] → ℤ/ℓ → 0,

with trivial action on the quotient.

*Case (a): C ≠ μ_ℓ.* Then C maps isomorphically onto ℤ/ℓ, so D_ι acts trivially on C. Let ψ: G_K → F_ℓ^× be the character of C and L = ℚ̄^{ker ψ}. L/K is cyclic Galois. Since ψ(D_ι) = 1, L lies in the fixed field of D_ι, so ι(L) ⊂ K_v. Also C ⊂ E(L). Hence #E(L)_tors ≥ ℓ > B, a contradiction.

*Case (b): C = μ_ℓ over K_v.* Put E′ = E/C. Over K_v the quotient is 𝔾_m/q^ℤ → 𝔾_m/q^{ℓℤ}, z ↦ z^ℓ, so E′ also has split multiplicative reduction at v. The dual isogeny E′ → E has kernel C′ = image of E[ℓ] in E′. C′ is G_K-stable, and over K_v it is generated by the image of a root q^{1/ℓ}, which is the point q of 𝔾_m/q^{ℓℤ}. That point is not in μ_ℓ(E′). So E′ and C′ are in Case (a), a contradiction. ∎

So the prime-degree part of Theorem B, for curves multiplicative at v, already *implies* a uniform prime-isogeny theorem over K. Unconditionally this is known over ℚ (Mazur) and open over general fields of degree ≥ 2 (it is implied by 33).

## 5. Theorem E (points stay infinite)

(i) Let φ: C → ℙ¹ be defined over ℚ of degree ≤ m. For t ∈ ℙ¹(ℚ), every point in the fibre φ^{−1}(t) has residue field of degree ≤ m over ℚ, so it lies in ℚ^{(m)}. Infinitely many t give infinitely many distinct points. (ii) Moret-Bailly's theorem on totally S-adic points (cited by name, not opened). (iii) Prop. 2.1 of UniformDefinitionsOfIntegersAndInfiniteAlgebraicFields. ∎

So over these fields no point-finiteness clause descends: neither 22, 23, 25 nor 28.

## 6. Theorem F (computation over K^{tp,v})

A point P ∈ E(ℚ̄) lies in E(K^{tp,v}) iff every G_K-conjugate of P maps into E(K_v) under ι. This holds because K^{tp,v} is the largest Galois extension of K inside ι^{−1}(K_v), and K(P)'s Galois closure lies in it iff all conjugates of P are K_v-rational under ι. The test is decidable by factoring the minimal polynomial of x(P) over K_v and checking y.

The exponent of E(L)_tors is at most the bound of Theorem B. That bound is explicit given 33 + 23 (N_0(d) is explicit), and over ℚ it is unconditional. So enumerate the points of E[n] for n up to the bound, using division polynomials, and test each. ∎

## 7. Self-check

- Theorem C uses only: L Galois over K (stability), local finiteness (finiteness of T), and roots of unity of L_ι. It does not use any statement among the 41.
- The isogeny bound N_0(d) is for non-CM curves. The CM case is routed through Theorem A, which is uniform because CM curves have potentially good reduction everywhere.
- The bound c(g,p,D) is crude and uses no structure of L beyond its completion. A field with local degree ≤ D at ι but unbounded local degrees at other primes is allowed.
