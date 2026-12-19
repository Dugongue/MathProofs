# Arc-Floer beyond isolated singularities: contact links, determinantal germs, nilpotence and obstructions

**Status: Informal, for review.** Written proofs, not independently audited. Every claim carries one of the labels PROVED (full proof given here), PROVED MODULO (a named cited result is used), CONJECTURE, OBSTRUCTION, FALSE.

## Summary

The preprint "The Arc-Floer Conjecture" (hexagon:2612.04158v1, part of N. Budur's "Loops and mirrors" project) proves that, for a holomorphic germ f : (C^N,0) → (C,0) with an isolated critical point, the compactly supported cohomology of the restricted contact loci R_m, with the fusion product of hexagon:2612.04147, is isomorphic as a unital bigraded algebra to the fixed-point Floer cohomology of the iterates of the Milnor monodromy with the pair-of-pants product (Theorem A; additively Theorem 10.3). The source paper states that its AI-generated content has not yet been verified; we treat its theorems as cited results. This package looks at what lies just outside that theorem. (1) Combining Theorem 10.3 with McLean's invariance of the Floer groups, the compactly supported cohomology of every contact locus, and in particular the rational cohomology of the Milnor fibre of the tangent cone, is an invariant of the link as an embedded contact submanifold. This is a contact-geometric, rational-cohomology version of a conjecture of Budur, Fernández de Bobadilla, Lê and Nguyen. (2) The arc-side algebra AH(f) is defined for every germ. We show that it is unchanged by stabilisation and by units equal to 1 at the origin. We compute it for x^e and its stabilisations, the first non-isolated cases where the multiplicative comparison can be checked by hand. For the determinant, the algebra at a point of rank r is that of det_{n−r}. We compute the first nonzero order of AH(det_k) from H_*(SU(k)) and show that the leading-fibre products of these classes vanish. (3) For every germ whose zero fibre is normal with canonical singularities, isolated or not (det_n included), the positive-order part of the degree-zero subalgebra is nilpotent. So the "Proj of the ring of iterates" construction used in intrinsic mirror symmetry gives the empty scheme in this local setting, whereas for x^e it recovers the Milnor fibre. (4) Contact-locus invariants are not semicontinuous along orbit-closure degenerations. On their own they therefore give no orbit-closure obstruction of the kind geometric complexity theory needs. (5) Two Lefschetz-type formulas hold for every germ: the virtual character of the source rotation on AH_m is a Lefschetz number, and for real germs a mod-2 congruence holds. We then state precise conjectures for non-isolated germs, ICIS, the equivariant and unrestricted versions, and the passage from the finite-slope ring to symplectic cohomology.

## Notation

N = d+1 ≥ 1, V_m = (zC[z]/(z^{m+1}))^N (centred jets), R_m(f) = {γ ∈ V_m : f(γ) ≡ z^m mod z^{m+1}}, AH^j_m(f) = H_c^{2md+j}(R_m(f); Q), AH(f) = Q·1 ⊕ ⊕_{m>0,j} AH^j_m(f) with the restricted fusion product of [F, Thm A / Thm 2.1]. The construction in [F, §2] uses only the subsets R_m ⊂ V_m and the complex-linear principal-parts isomorphisms Ψ_{b,λ} : ∏ V_{m_i} → V_{Σm_i} of [F, (2.2), (2.5)], which act coordinatewise on C^N. SH^j_m(f) = HF^j(φ^m,+;Q). h denotes the (topological) Milnor monodromy and Λ the Lefschetz number. [A] = hexagon:2612.04158, [F] = hexagon:2612.04147.

## Results

| # | Result | Status |
|---|---|---|
| 1 | For isolated f, g in N ≥ 3 variables with embedded contactomorphic links: H_c^*(R_m(f);Q) ≅ H_c^*(R_m(g);Q) for every m (graded); in particular H^*({f_e = 1};Q) ≅ H^*({g_e = 1};Q), where f_e, g_e are the tangent cones (e = multiplicity) | PROVED MODULO [A, Thm 10.3] and McLean [McL, Cor. 1.3 (the corollary to Thm 1.2)] |
| 2 | AH(u·f) = AH(f) for units with u(0) = 1; AH(f ∘ pr) ≅ AH(f) as algebras for pr : C^{N+r} → C^N; hence AH is an invariant of strict stable contact equivalence; for u(0) = c ≠ 1 the groups agree | PROVED (algebra for c ≠ 1: CONJECTURE) |
| 3 | Multiplicative Arc-Floer for the non-isolated germs x_1^e on C^N (and the smooth germ x_1): both sides equal Q·1 ⊕ ⊕_{ζ^e=1} z_ζ Q[z_ζ], z_ζ z_ζ' = 0 for ζ ≠ ζ' | PROVED (arc side modulo jet-length independence of fusion [F, §2.2]; Floer side modulo the standard PSS identification for C²-small Hamiltonians) |
| 4 | Stabilisations f∘pr of isolated f: AH(f∘pr) ≅ SH(f), and ≅ the Floer ring of φ^m × id on F × B^{2r} | PROVED (first iso, from #2 and [A, Thm A]); second iso PROVED MODULO a finite-slope Künneth formula |
| 5 | Determinant: germ of det_n at a rank-r matrix has AH ≅ AH(det_{n−r}) (algebras); same for Pfaffians and symmetric determinants | PROVED |
| 6 | AH_m(det_k) = 0 for m < k; AH^j_k(det_k) ≅ H_{2k−2−j}(SU(k);Q), Poincaré polynomial t^{2k−2} ∏_{i=2}^{k}(1 + t^{−(2i−1)}); dim AH^0_k(det_k) = number of partitions of 2k−2 into distinct odd parts ≥ 3 | PROVED |
| 7 | For x, y ∈ AH_k(det_k), k ≥ 2: ρ_2(x·y) = 0, i.e. every product of first-order classes dies on the leading-fibre stratum (the compactly supported cup product of SL_k(C) is zero) | PROVED MODULO [F, Prop. 11.1] |
| 8 | Nilpotence: if df(0) = 0 and f^{-1}(0) is normal with canonical singularities (isolated or not, e.g. det_n), then the positive-order ideal I of AH^0(f) satisfies I^{M+1} = 0; AH^0(f) is local with residue field Q and Proj(AH^0(f)) = ∅. For isolated f the same holds for the degree-zero Floer ring of iterates | PROVED MODULO [F, Thm 12.1, Cor. 13.3], Ein–Mustață–Yasuda inversion of adjunction, Kempf (for det_n), and [A, Thm A] (Floer statement) |
| 9 | The hypotheses in #8 are needed: smooth germ (AH^0 = Q[z], Proj = point) and x^e (Proj = μ_e = the Milnor fibre) | PROVED |
| 10 | No semicontinuity: along the orbit-closure degeneration x² + t y² → x², dim AH^1_2 drops 1 → 0, dim AH^2_2 jumps 1 → 2, and χ(AH_2) jumps 0 → 2; for x³+y³ → x³ and x²+y² → x² the total dimension drops (5 → 3 at m = 3, and 4 → 0 at m = 3). So contact-locus cohomology yields no orbit-closure obstruction without an additional monotone functional | PROVED (OBSTRUCTION) |
| 11 | For every germ and every k: Σ_j (−1)^j tr(T_m^k | AH^j_m(f)) = Λ(h^{gcd(m,k)}), where T_m is source rotation by e^{2πi/m} | PROVED MODULO Denef–Loeser |
| 12 | For f with real Taylor coefficients: χ_c(R_m(f)(R)) ≡ Λ(h^m) mod 2. If moreover f ≥ 0 on R^N near 0, then Λ(h^m) is even for every odd m | PROVED MODULO Denef–Loeser |
| 13 | The finite-slope Floer groups are not positive-slope truncations of SH^*(F): HF(φ^m,+) = 0 for m < mult(f), while every positive-slope truncation contains H^*(F) ≠ 0 | PROVED MODULO [A] or McLean |
| C1–C6 | Non-isolated Arc-Floer via radius-zero monodromy; ICIS along monomial loops (proved for decoupled ICIS modulo Künneth); equivariant comparison T_m ↔ φ_*; unrestricted BV algebra ↔ mapping torus; colimit ↔ positive symplectic cohomology; functions on singular spaces | CONJECTURE |

## 1. Contact links determine the cohomology of all contact loci

**Theorem 1.** Let f, g : (C^N,0) → (C,0), N ≥ 3, be polynomials with isolated critical points whose links are embedded contactomorphic in S^{2N−1}. Then for every m ≥ 1 and every k, H_c^k(R_m(f);Q) ≅ H_c^k(R_m(g);Q).

*Proof.* By [A, Thm 10.3], the cap map gives graded isomorphisms SH^j_m(f) ≅ AH^j_m(f) = H_c^{2md+j}(R_m(f);Q). McLean [McL, Corollary 1.3 and the sentence following it] states that the graded groups HF^*(φ^m,+;Z) are invariants of the link up to embedded contactomorphism. The Floer complexes are finite free Z-complexes, so the universal coefficient theorem gives HF(Q) = HF(Z) ⊗ Q. For N ≥ 3 the Milnor fibre is a bouquet of (N−1)-spheres with N−1 ≥ 2, so H^1(F;Z) = 0. The grading induced by the trivialisation of the canonical bundle coming from C^N (in [A] the residue form dx_1∧…∧dx_N/df) is then unique, and both papers use it. Compose the isomorphisms. ∎

**Corollary 1.1 (a contact version of the Milnor-fibre-of-tangent-cone conjecture).** Under the hypotheses of Theorem 1, f and g have the same multiplicity e, and H^k(F_{f_e};Q) ≅ H^k(F_{g_e};Q) for all k, where F_{f_e} = {x : f_e(x) = 1} for the tangent cone (initial form) f_e.

*Proof.* Equality of multiplicities is McLean's theorem [McL, Thm 1.1]. It also follows from Theorem 1 together with Lemma 1.2(i), since the multiplicity is the least m with R_m ≠ ∅. For γ = a_1 z + a_2 z² + … one has f(γ) ≡ f_e(a_1) z^e mod z^{e+1}. Hence R_e(f) = F_{f_e} × C^{N(e−1)} (this is [BBLN, Prop. 1.6] and [F, §11] with k = 1). Thus H_c^{2ed+j}(R_e(f)) = H_c^{2(N−e)+j}(F_{f_e}). F_{f_e} is smooth (Euler's identity), affine, and of pure complex dimension N−1, so Poincaré duality H_c^i(F) ≅ H^{2N−2−i}(F)^∨ gives the claim. ∎

**Lemma 1.2 (PROVED).** For any germ f with f(0) = 0: (i) R_m(f) = ∅ for m < mult_0(f) and R_m ≠ ∅ for m = mult_0(f); (ii) a nonempty R_m has H_c^{2 dim R_m}(R_m) ≠ 0. Hence mult_0(f) = min{m : AH_m(f) ≠ 0} for every germ, isolated or not.

*Proof.* (i) ord_z f(γ) ≥ mult·ord_z γ ≥ mult. At m = e, take a_1 with f_e(a_1) = 1. (ii) The top compactly supported cohomology of a complex variety has a basis indexed by its top-dimensional irreducible components. ∎

*Remarks.* Budur, Fernández de Bobadilla, Lê and Nguyen [BBLN] conjectured that embedded topologically equivalent germs have homotopy-equivalent tangent-cone Milnor fibres. Corollary 1.1 replaces "embedded topological type" by "embedded contact type of the link" and "homotopy type" by "rational cohomology". It is unconditional apart from the cited theorems. Theorem 1 also shows that each H_c^*(R_m(f);Q), an algebro-geometric object, is a contact invariant of the link. Whether the fusion ring is a contact invariant as well is open (Question Q3).

## 2. Stable contact invariance of the arc algebra

**Theorem 2.** Let f be any germ (no condition on the critical locus).
(a) If u is a unit with u(0) = 1, then R_m(u f) = R_m(f) for all m, and AH(u f) = AH(f) as algebras.
(b) If f' = f ∘ pr on C^{N+r} = C^N × C^r, then a ↦ a ⊠ τ_m (τ_m ∈ H_c^{2rm}(V_m(C^r)) the complex-oriented generator) is an isomorphism of unital bigraded algebras AH(f) → AH(f').
(c) If u(0) = c ≠ 0, then R_m(u f) ≅ R_m(f) for every m (so the groups agree).

*Proof.* (a) Suppose ord f(γ) ≥ m. Then (u f)(γ) = u(γ) f(γ) ≡ u(0) f(γ) mod z^{m+1}, and ord (u f)(γ) = ord f(γ). So the two conditions "≡ z^m mod z^{m+1}" define the same subset of V_m. Fusion [F, §2] depends only on the subsets R_m ⊂ V_m and on the maps Ψ_{b,λ}. The relative chain groups C_*(V_m, V_m ∖ R_m) are literally equal, so are the eventual classes (2.6).
(b) V_m(C^{N+r}) = V_m(C^N) × V_m(C^r) and R_m(f') = R_m(f) × V_m(C^r). By Künneth, a ↦ a ⊠ τ_m is an isomorphism H_c^k(R_m(f)) → H_c^{k+2rm}(R_m(f')). The degree shift matches: 2m(d+r) + j = 2md + j + 2rm. Under relative Alexander duality [F, (2.1)], τ_m is dual to the class of a point in H_0(V_m(C^r)). The sign (−1)^{k·2rm} is +1, so AD(a ⊠ τ_m) = AD(a) × [pt]. The map Ψ_{b,λ} acts coordinatewise, so it splits as Ψ^{(N)} × Ψ^{(r)}. Hence Ψ_#((c_1 × p_1) × (c_2 × p_2)) = Ψ^{(N)}_#(c_1 × c_2) × Ψ^{(r)}(p_1, p_2), and the last factor is a point. Reordering the factors moves only degree-zero chains past others, so it produces no sign. The sign exponent Σ k_i k_j of (2.6) is unchanged mod 2, because the shifts 2rm_i are even. The unit goes to the unit.
(c) On X_m = {f(γ) ≡ a z^m, a ≠ 0} the rescaling σ_s(γ)(z) = γ(sz) satisfies ac(σ_s γ) = s^m ac(γ). Hence R_m(c f) = ac_f^{-1}(1/c) = σ_s(R_m(f)) with s^m = 1/c, and R_m(u f) = R_m(c f) by (a). ∎

Together with naturality under analytic coordinate changes [F, Thm 2.1], Theorem 2 says that AH(g) ≅ AH(f) as algebras whenever g = u · (f ∘ pr ∘ φ) with φ a biholomorphism and u(0) = 1 ("strict stable contact equivalence"). For c ≠ 1 we expect the algebras to agree too, by transporting along a path from 1 to c using the convergent-germ clause of [F, Lemma 2.2]. We have not checked this (CONJECTURE).

## 3. The first non-isolated cases of the multiplicative comparison

**Theorem 3.** Let e ≥ 1 and f = x_1^e on C^N (non-isolated for N ≥ 2, e ≥ 2; smooth for e = 1).
(i) R_m(f) = ∅ unless e | m. For m = ek, R_{ek}(f) = ⊔_{ζ^e = 1} A_ζ, where A_ζ = {x_1(γ) ≡ ζ z^k mod z^{k+1}} is an affine space of dimension ekN − k. Thus AH_{ek}(f) = ⊕_ζ Q z_ζ^k, in bidegree (ek, 2k(e−1)).
(ii) In AH(f): z_ζ^k · z_ζ^l = z_ζ^{k+l} and z_ζ^k · z_{ζ'}^l = 0 for ζ ≠ ζ'. Hence AH(f) ≅ Q·1 ⊕ ⊕_ζ z_ζ Q[z_ζ] with z_ζ z_{ζ'} = 0 (ζ ≠ ζ').
(iii) The Floer side has the same structure. The Milnor fibre is F = ⊔_ζ B_ζ, a disjoint union of e balls of dimension 2N−2 (points if N = 1). The monodromy σ permutes the B_ζ cyclically and is the identity in the coordinates x_2, …, x_N. So HF(σ^m,+) = 0 if e ∤ m (there are no fixed points). If e | m, then σ^m = id and HF(σ^m,+) ≅ H^*(F) = ⊕_ζ Q·1_ζ, and the pair-of-pants product is 1_ζ · 1_{ζ'} = δ_{ζζ'} 1_ζ. Hence AH(x_1^e) ≅ SH(x_1^e) as unital algebras graded by order.

*Proof.* (i) (ζ z^k + O(z^{k+1}))^e = z^{ek}(1 + O(z)), and conversely x_1(γ)^e ≡ z^{ek} forces ord x_1(γ) = k with leading coefficient an e-th root of unity. The coefficients of x_1(γ) in degrees k+1, …, ek and all other coordinates are free. The degree j follows from 2·dim − 2md = 2(ekN − k) − 2ek(N−1) = 2k(e−1).
(ii) By Theorem 2(b) we may take N = 1. A_ζ = R_k[ek](ζ^{-1}x) is the order-k contact locus of the smooth germ g_ζ = ζ^{-1}x, viewed in jets of length ek. The normalisation (2.5) of [F] for orders (ek, el) is λ_i = exp(−(1/(ek)) Σ_{j≠i} e l_j log(b_i − b_j)), which equals the normalisation for orders (k, l). So fusion of the A_ζ-classes is the fusion of g_ζ computed in longer jets ([F, §2.2]; [A, (2.1)]). For ζ = ζ' this gives z_ζ^k z_ζ^l = z_ζ^{k+l} by [F, Example 15.1] (e_m · e_l = e_{m+l} for a smooth germ), transported by the linear change x ↦ ζ^{-1}x. For ζ ≠ ζ', choose the relative cycles supported in small disjoint neighbourhoods U_ζ ⊃ A_ζ, U_{ζ'} ⊃ A_{ζ'}. Suppose that for arbitrarily large L the image Ψ(supp c_1 × supp c_2) met some A^{out}_{ζ''} = R_{k+l}[e(k+l)](g_{ζ''}). Apply [F, Lemma 2.2] to the smooth germ g_{ζ''} with orders (k, l); its normalisation hypothesis holds exactly, as above. A limit point of the inputs would then lie in A_{ζ''} × A_{ζ''}, which is impossible inside U_ζ × U_{ζ'} when ζ ≠ ζ'. So for large L the image misses R_{e(k+l)}, and the eventual class is 0. All classes have even degree, so no signs arise.
(iii) For a C²-small positive perturbation of the identity, fixed-point Floer cohomology is H^*(F) as a ring (PSS), componentwise. A pants section of the mapping-torus bundle is continuous, so its inputs and output lie on one component. The components ζ on the two sides correspond via x_1 ↦ ζ δ^{1/e}. ∎

*Remark (gradings).* Along the k-th iterate loop of x_1^e the residue form dx_2∧…∧dx_N/(e x_1^{e−1}) winds k(e−1) times. This suggests that the residue-form grading puts 1_ζ in degree 2k(e−1), as on the arc side. We have not checked the sign conventions.

**Theorem 4.** If f has an isolated critical point, then AH(f ∘ pr) ≅ SH(f) as algebras (Theorem 2(b) and [A, Thm A]). If a finite-slope Künneth formula holds for φ^m × id on F × B^{2r} (as in Oancea's Künneth theorem for symplectic homology), then the right-hand side is the Floer ring of the iterates of the monodromy of the non-isolated germ f ∘ pr. Status: PROVED (first iso); PROVED MODULO finite-slope Künneth (second).

## 4. The determinant and other determinantal germs

**Theorem 5 (rank strata).** Let A_0 ∈ M_n(C) have rank r. Then AH of the germ of det_n at A_0 is isomorphic, as an algebra, to AH(det_{n−r}). The same holds for the Pfaffian at a skew matrix of rank 2r (with Pf_{2n−2r}) and for the symmetric determinant.

*Proof.* Translate and change bases so that A_0 = diag(I_r, 0), and write M = [[M_11, M_12],[M_21, M_22]]. The map (M_11, M_12, M_21, M_22) ↦ (Y, M_12, M_21, S), with Y = M_11 − I_r and S = M_22 − M_21 M_11^{-1} M_12, is a biholomorphism near A_0 (triangular, with inverse M_22 = S + M_21 M_11^{-1} M_12). In these coordinates det M = det(I_r + Y) · det_{n−r}(S). The factor u = det(I_r + Y) is a unit with u(A_0) = 1, and Y, M_12, M_21 are dummy variables. Apply Theorem 2(a), 2(b) and coordinate naturality. For Pfaffians use Pf[[A, B],[−B^T, C]] = Pf(A) · Pf(C + B^T A^{-1} B) with A invertible skew, and for symmetric matrices the symmetric Schur complement. ∎

So the stratification of {det_n = 0} by AH-type is exactly the rank stratification, and the n types AH(det_1), …, AH(det_n) are pairwise distinct: by Lemma 1.2, AH(det_k) first becomes nonzero at order k. Theorem A applies, after Theorem 2, only on the strata of rank n−1 (smooth) and rank n−2. There det_2 = xw − yz is the A_1 singularity in four variables. On the deeper strata the germ is det_k with k ≥ 3, whose critical locus {rank ≤ k−2} has dimension k² − 4 > 0.

**Theorem 6 (first order of det_k).** AH_m(det_k) = 0 for m < k, and R_k(det_k) = SL_k(C) × C^{k²(k−1)}, so

  AH^j_k(det_k) ≅ H_c^{2k²−2k+j}(SL_k) ≅ H_{2k−2−j}(SU(k); Q),  Σ_j dim AH^j_k(det_k) t^j = t^{2k−2} ∏_{i=2}^{k} (1 + t^{−(2i−1)}).

AH_k(det_k) is concentrated in degrees −(k−1)² ≤ j ≤ 2k−2, and has total dimension 2^{k−1}. Its degree-zero part has dimension equal to the number of partitions of 2k−2 into distinct odd parts ≥ 3. This is 0 for k ≤ 4, 1 for k = 5, 6, and 2 for k = 7, 8.

*Proof.* For γ = A_1 z + … + A_k z^k, det(γ) = z^k det(A_1 + A_2 z + …) ≡ z^k det A_1 mod z^{k+1}. The degree count is 2k(k²−1) + j − 2k²(k−1) = 2k² − 2k + j. Poincaré duality on SL_k (real dimension 2k² − 2) and the homotopy equivalence SL_k ≃ SU(k) give the second isomorphism. H^*(SU(k);Q) = Λ(x_3, x_5, …, x_{2k−1}). ∎

**Theorem 7 (leading-fibre products vanish).** For k ≥ 2 and x, y ∈ AH_k(det_k), ρ_2(x · y) = 0, where ρ_2 : AH_{2k}(det_k) → H_c^{*}(SL_k) is restriction to the closed stratum {ord γ ≥ 2} ≅ SL_k × C^{N(2k−2)} followed by the affine trace.

*Proof.* By [F, Prop. 11.1] (which needs no isolatedness: F = {f_e = 1} is smooth by Euler's identity), ρ_2(x·y) = ρ_1(x) ∪ ρ_1(y). Here ∪ is the compactly supported cup product on SL_k and ρ_1 is the isomorphism of Theorem 6. Polar decomposition gives a diffeomorphism SL_k(C) ≅ SU(k) × R^n with n = k² − 1 ≥ 1. Hence H_c^*(SL_k) = H^*(SU(k)) ⊗ H_c^n(R^n), and (a⊗u) ∪ (b⊗u) = ±(ab) ⊗ u² = 0, because H_c^{2n}(R^n) = 0. ∎

For comparison, for the A_1 surface the leading fibre is T^*S², whose sphere has self-intersection −2, and the corresponding product is −2u_4 ≠ 0 [A, Example 15.1]. For det_2 (the A_1 singularity in four variables) the leading fibre is T^*S³ ≃ SL_2, and the product vanishes. This agrees with [A, §15.2]: δ = 2 and b = 3/4 ∉ Z, so I² = 0. Whether the products of first-order classes of det_k (k ≥ 3) vanish in AH_{2k} itself, and not only after ρ_2, is open.

## 5. Nilpotence of the degree-zero ring, and the empty Proj

**Theorem 8.** Let f have df(0) = 0, and suppose a_i = ν_i − N_i > 0 for every exceptional divisor of a simultaneous log resolution of (f), J_f and the maximal ideal (the hypothesis of [F, Thm 12.1]), with bound M. Then the positive-order ideal I = ⊕_{m>0} AH^0_m(f) satisfies I^{M+1} = 0. Hence AH^0(f) is a local ring with residue field Q, Spec AH^0(f) is a point, and Proj AH^0(f) (for the grading by order) is empty. The hypothesis holds whenever f^{-1}(0) is normal with canonical singularities near 0, isolated or not. In particular it holds for det_n (n ≥ 2). If f has an isolated critical point, the same statements hold for the degree-zero subring SH^0(f) of the finite-slope Floer ring of iterates.

*Proof.* Take x_1, …, x_{M+1} ∈ I homogeneous. The product x_1 ⋯ x_M has order ≥ M. By [F, Cor. 13.3], AH^0_m · AH^0_j = 0 for m ≥ M and j > 0, so x_1 ⋯ x_{M+1} = 0. AH^0 is commutative (degree-zero part of a graded-commutative algebra), so I is a nilpotent ideal and every prime contains I. Next we check the hypothesis. All centres of the resolution lie in V(J_f) ∪ {0}, which is contained in f^{-1}(0) near 0 because f is constant on connected components of its critical locus. So every exceptional divisor E has centre in D = f^{-1}(0). If D is normal and canonical, the precise inversion of adjunction of Ein–Mustață–Yasuda (for a normal lci subvariety of a smooth variety) shows that the pair (C^N, D) is canonical near D. That is, a(E; C^N, D) = (ν_E − 1) − N_E ≥ 0, so a_E = ν_E − N_E ≥ 1. For det_n: {det_n = 0} is a normal hypersurface (Cohen–Macaulay, singular locus of codimension 3), and it has rational singularities (Kempf). Rational Gorenstein singularities are canonical. The Floer statement follows from [A, Thm A], restricted to j = 0. ∎

*Necessity of the hypotheses (Theorem 9, PROVED).* For the smooth germ x_1, AH^0 = Q[z] is a domain with Proj a point; here df(0) ≠ 0. For x_1^e (not reduced, so not normal), Theorem 3 gives AH(x_1^e)_{red} = AH(x_1^e) ≅ Q[z_ζ : ζ ∈ μ_e]/(z_ζ z_ζ', ζ ≠ ζ'). Its Proj is μ_e, which is the Milnor fibre {x_1^e = 1} (modulo dummy coordinates), and source rotation acts on it as the monodromy.

*Remarks.* (1) Krutowski proved that the ring of iterates ⊕_k HF(φ^k) of a closed monotone or Calabi–Yau manifold is commutative. This makes its Proj available for the Gross–Siebert intrinsic mirror programme. Budur's "Loops and mirrors" constructs intrinsic mirror coordinate rings from degree-zero loop cohomology of polarised log Calabi–Yau varieties. Theorem 8 shows that the analogous local object, the degree-zero finite-slope ring of iterates of an isolated canonical hypersurface singularity, has no non-nilpotent positive-order element, so its Proj is empty. Graded commutativity of this local ring is [A, §15.1]. (2) For the A_1 surface, [A, Example 15.1] gives I^2 = Q·u_4 with I^3 = 0, and I/I^2 has a line in every order ≥ 5. So SH^0 is nilpotent of index 3 and is not finitely generated. (3) Theorem 8 needs no isolatedness. Whether {perm_n = 0} is canonical for n ≥ 3 is open (Question Q1). If it is, the same conclusion holds for the permanent.

## 6. No semicontinuity along orbit-closure degenerations

**Theorem 10 (OBSTRUCTION).** AH(f) is constant on GL_N-orbits, but none of dim AH^j_m, Σ_j dim AH^j_m and χ(AH_m) is upper or lower semicontinuous along degenerations inside orbit closures.

*Proof by examples* (N = 2 unless stated; coordinates γ = (a_1 z + a_2 z² + …, b_1 z + …)).
- f_t = x² + t y² (t ≠ 0, in the GL_2-orbit of xy) → f_0 = x². R_2(f_t) = {a_1² + t b_1² = 1} × C² ≅ C^* × C², so AH^1_2 = AH^2_2 = Q. R_2(x²) = {a_1 = ±1} × C³, so AH^1_2 = 0 and AH^2_2 = Q². Thus AH^1_2 drops 1 → 0, AH^2_2 jumps 1 → 2, and χ jumps 0 → 2.
- x² + y² → x² at m = 3. For x² + y² = uv (u = x + iy, v = x − iy), R_3 = {u_1 v_1 = 0, (u_1, v_1) ≠ 0, u_1 v_2 + u_2 v_1 = 1} × C², which is (C^* ⊔ C^*) × C × C², of total dimension 4. R_3(x²) = ∅ (the z³-coefficient of x(γ)² is 2a_1a_2 with a_1 = 0). The total drops 4 → 0.
- x³ + y³ → x³ at m = 3. R_3 = {a³ + b³ = 1} × C⁴ (a smooth affine cubic curve, genus 1 with 3 punctures: H_c^1 = Q⁴, H_c^2 = Q) has total 5 and χ = −3. R_3(x³) = μ_3 × C⁵ has total 3 and χ = 3. ∎

These agree with Denef–Loeser: Λ(h²) = 0 for xy and 2 for x², and Λ(h³) = 1 − μ = −3 for D_4 = x³ + y³, where h³ = id.

*Consequence for geometric complexity theory.* An occurrence-type or orbit-closure obstruction needs an invariant that is monotone under degeneration. Theorem 10 shows that contact-locus cohomology, and hence on the isolated locus the Arc-Floer groups, gives none on its own. Its one monotone shadow is the multiplicity (Lemma 1.2), which is classical. This joins the no-go results in this repository's ResolutionFallout package: fpt = lct = 1 for det, per, Pf, IMM (fourth pass, §3), and the F-signature and Hilbert–Kunz no-go (fifth pass, §5). What does survive is pointwise: by Theorem 5, the AH-type stratification of {det_n = 0} is the rank stratification. Any linear determinantal representation perm_m = det_n ∘ A realises each germ of {perm_m = 0} as a linear section of a germ of type AH(det_k). Restriction to linear sections is, however, not controlled by AH (only mult_x(perm_m) ≥ k survives). For background, VP ≠ VNP and dc(perm_n) = Ω(n³) are taken as cited results elsewhere in this repository. Nothing here depends on them.

## 7. Two Lefschetz formulas valid for every germ

**Theorem 11.** For every germ f, m ≥ 1 and k ∈ Z, with T_m(γ)(z) = γ(e^{2πi/m} z):

  Σ_j (−1)^j tr(T_m^k | AH^j_m(f)) = χ_c(R_{gcd(m,k)}(f)) = Λ(h^{gcd(m,k)}).

So the virtual Q[Z/m]-character of AH_m(f) is k ↦ Λ(h^{gcd(m,k)}).

*Proof.* Let q be the order of ω = e^{2πik/m}, so m/q = gcd(m,k). A jet is fixed by T_m^k iff its coefficients vanish outside degrees divisible by q, i.e. γ = β(z^q) with β ∈ V_{m/q}. Then f(γ)(z) = f(β)(z^q), and the condition mod z^{m+1} involves only w = z^q powers ≤ m/q. So Fix(T_m^k) ≅ R_{m/q}(f). For a finite-order algebraic automorphism of a complex variety, the alternating trace on H_c equals χ_c of the fixed locus. The shift 2md is even. Finally Denef–Loeser give χ_c(R_n(f)) = Λ(h^n) for every germ (their X_{n,1} at the origin is R_n). ∎

For isolated f, Conjecture C3 below predicts the Floer counterpart: the trace of φ^k_* on HF(φ^m,+) is Λ(φ^{gcd(m,k)}), because Fix(φ^m) ∩ Fix(φ^k) = Fix(φ^{gcd(m,k)}). This is an independent consistency check of C3 at the level of characters.

**Theorem 12.** If f has real Taylor coefficients, then χ_c(R_m(f)(R)) ≡ Λ(h^m) mod 2 for every m. If moreover f ≥ 0 on a real neighbourhood of 0, then R_m(f)(R) = ∅ for m odd, so Λ(h^m) is even for every odd m.

*Proof.* Complex conjugation is an algebraic involution of R_m(C) with fixed set R_m(R). It acts freely on the complement, so χ_c(R_m(C)) = χ_c(R_m(R)) + 2χ_c((R_m(C) ∖ R_m(R))/conj). Combine with Denef–Loeser. For the second statement: for a real arc, t ↦ f(γ(t)) ≥ 0 cannot have leading term t^m with m odd. ∎

For example, x² + y² + z² gives Λ(h^m) = 0 for odd m and 2 for even m, consistent with the theorem. Smith theory also gives Σ_i dim H_c^i(R_m(R); F_2) ≤ Σ_i dim H_c^i(R_m(C); F_2). Turning this into a bound in terms of the Floer groups would need Theorem A with F_2 coefficients, which is not available.

## 8. Finite slope versus symplectic cohomology

**Proposition 13.** For isolated f and every m < mult_0(f), HF(φ^m,+) = 0 (McLean; also R_m = ∅ with [A, Thm 10.3]). Every positive-slope truncation HF(H_λ), λ > 0, of the symplectic cohomology of the Milnor fibre contains H^*(F) ≠ 0. So no identification HF(φ^m,+) ≅ SH^{<λ}(F) with λ > 0 is possible, and the finite-slope ring has no unit coming from H^0(F).

The paper itself adjoins the unit by hand. The natural guess is that HF(φ^m,+) is an action window of the positive part SH_+(F). See C5.

## 9. Conjectures

**C1 (non-isolated multiplicative Arc-Floer).** For every germ f with df(0) = 0, AH(f) is isomorphic, as a unital bigraded algebra, to the finite-slope fixed-point Floer ring of the iterates of a symplectic representative of the Milnor monodromy on the Milnor fibre with corners. The A'Campo radius-zero model made symplectic by Fernández de Bobadilla–Pełka is a candidate. The perturbation should be positive on the part of the boundary over the link complement, and adapted near the critical locus. *Evidence:* Theorems 3, 4 (x_1^e, smooth germs, stabilisations, the det_n strata of rank ≥ n−2), and Theorem 11 together with Denef–Loeser (Euler characteristics and characters hold for all f). *Obstruction:* for non-isolated f the boundary of the Milnor fibre is not a contact hypersurface transverse to a single Reeb flow, and the monodromy is not the identity near it (for x_1^e it permutes the components). So the positive perturbation of [A, §3] is not defined as stated, and the invariance by the embedded contact link (Theorem 1) has no direct analogue. *Prediction:* the Floer ring of det_n starts at order n with H_*(SU(n)) (Theorem 6), and its positive degree-zero part is nilpotent (Theorem 8).

**C2 (ICIS along monomial loops).** For an ICIS f = (f_1, …, f_k) and m = (m_1, …, m_k), set R_m = {γ : f_i(γ) ≡ z^{m_i} mod z^{m_i+1}}. Then H_c^*(R_m) is the fixed-point Floer cohomology of the monodromy of the Milnor fibration along the loop θ ↦ δ(e^{i m_1 θ}, …, e^{i m_k θ}), whenever that loop misses the discriminant. Fusion should correspond to pants along the monoid of such loops. *PROVED MODULO [A, Thm A] and a finite-slope Künneth formula* for decoupled ICIS f = (g_1(x), g_2(y)) with g_1, g_2 isolated: R_{(m_1,m_2)} ≅ R_{m_1}(g_1) × R_{m_2}(g_2) × (affine), and the loop monodromy is φ_1^{m_1} × φ_2^{m_2}.

**C3 (equivariance).** The isomorphism of [A, Thm A] intertwines the source rotation T_m on AH_m with the automorphism φ_* of HF(φ^m,+) induced by φ (which commutes with φ^m), up to inversion. Then the character decomposition of [F, Thm C] corresponds to the eigen-decomposition of φ_*, and pants products multiply characters. Theorem 11 is the trace-level form.

**C4 (unrestricted fusion and BV).** The unrestricted BV algebra of [F, Thm B], built from X_m = (R_m × C^*)/μ_m, is isomorphic to the winding-m Floer cohomology of the Milnor tube f^{-1}(∂D_δ) ∩ B (the mapping torus of φ), with the BV operator given by loop rotation. Given C3, the additive part reduces to HF(φ^m)^{Z/m} ⊗ H^*(S^1). [A, Remark 15.4] explains why an equivariant comparison with moving markers is needed.

**C5 (from finite slope to SH).** There are iterate-raising continuation maps HF(φ^m,+) → HF(φ^{m'},+) for m | m'. For f weighted homogeneous, their colimit is the positive symplectic cohomology SH^*_+(F) of the Milnor fibre. An arc-side description of these maps is not known; the maps D_m of [F, §12] lower the order. Combined with Budur's conjecture LH ≅ SH for smooth affine varieties, this would give an arc-space description of SH_+(F).

**C6 (functions on singular spaces).** For X = {g = 0} with an isolated singularity and f|_X with an isolated singularity, the cohomology of arcs on X with f(γ) ≡ z^m is the fixed-point Floer cohomology of the iterates of the monodromy of the Milnor fibre of f|_X (for generic linear f, the complex link of X), with the same fusion and pants structures.

## Open questions

- Q1. Does {perm_n = 0} have canonical singularities (n ≥ 3)? Which AH-types occur among the germs of {perm_n = 0}? What is the rank of the intersection form on H_{n²−1}({perm_n = 1}) (zero for det_n by Theorem 7)?
- Q2. Is AH^0_M(det_n) = 0 for the bound M of [F, Thm 12.1], i.e. is AH^0(det_n) finitely generated? Do the first-order products of det_k vanish in AH_{2k}?
- Q3. Is the fusion ring (not only the groups, Theorem 1) an invariant of the embedded contact link? Does Theorem 1 extend to μ-constant families, which would make the tangent-cone Milnor fibre cohomology constant there?
- Q4. Is the positive-order ideal of the full AH(f) nil for every isolated singular f? It is for the cusp, where r̂² = p̂, p̂r̂ = θ̂ and θ̂ annihilates the ideal [A, Example 15.3].
- Q5. Algebra-level Theorem 2(c): is AH(c f) ≅ AH(f) as algebras for every constant c ≠ 0?

## Credits

- [A] "The Arc-Floer Conjecture", hexagon:2612.04158v1 (Loops and mirrors project, N. Budur). Theorem A, Theorem 10.3, §15 and the Examples are used as cited results. The paper states that its AI-generated content has not yet been verified.
- [F] N. Budur (contrib.), "Fusion product on compactly supported cohomology of arc contact loci", hexagon:2612.04147v1: Theorem 2.1, (2.1)–(2.6), Lemma 2.2, §2.2, Example 15.1, Proposition 11.1, Theorem 12.1, Corollary 13.3, Theorems B, C. Same caveat.
- [BBLN] N. Budur, J. Fernández de Bobadilla, Q. T. Lê, H. D. Nguyen, "Cohomology of contact loci", J. Differential Geom. 120 (2022); arXiv:1911.08213 (Conj. 1.5, Prop. 1.6, the tangent-cone conjecture).
- [McL] M. McLean, "Floer cohomology, multiplicity and the log canonical threshold", Geom. Topol. 23 (2019); arXiv:1608.07541 (Thm 1.1, Cor. 1.3: contact invariance of HF^*(φ^m,+)).
- J. Denef, F. Loeser, "Lefschetz numbers of iterates of the monodromy and truncated arcs", Topology 41 (2002).
- L. Ein, M. Mustață, T. Yasuda, "Jet schemes, log discrepancies and inversion of adjunction", Invent. Math. 153 (2003).
- G. Kempf, rationality of singularities of determinantal varieties (1970s).
- R. Krutowski, "On commutativity of the pair-of-pants product in Floer theory", arXiv:2612.02002.
- N. Budur, "Loops and mirrors", arXiv:2611.14110.
- J. Fernández de Bobadilla, T. Pełka, "Symplectic monodromy at radius zero and equimultiplicity of μ-constant families", Ann. of Math. 200 (2024); arXiv:2204.07007.
- A. Oancea, Künneth formula in Floer homology for manifolds with restricted contact type boundary, Math. Ann. (2006).
- J. de la Bodega, E. de Lorenzo Poza, "The Arc-Floer conjecture for plane curves", arXiv:2308.00051 (degree correction).
- N. A'Campo (Lefschetz number of monodromy, radius-zero model), J. Milnor (Milnor fibration).
- Previous entries of this repository: ResolutionFallout (fpt/lct and F-signature no-gos for det/perm). No earlier entry is changed by this package.
