# Proofs

All manifolds are closed, smooth, connected and simply connected unless stated otherwise. m = dim M. τ_M is the tangent bundle and [τ_M] ∈ [M, BSO] its stable class. A rank-r *representative* of a stable class y is an oriented rank-r bundle whose stable class is y.

## 1. The unstable step

**Lemma 1.** Let M be closed, connected and oriented with m even. Let ξ₀ and ξ₁ be oriented rank-m bundles on M that are stably isomorphic and have e(ξ₀) = e(ξ₁) in H^m(M; ℤ). Then ξ₀ ≅ ξ₁.

*Proof.* The map BSO(m+1) → BSO is (m+1)-connected and dim M = m, so stable isomorphism implies ξ₀ ⊕ ε ≅ ξ₁ ⊕ ε. Fix η := ξ₀ ⊕ ε and an isomorphism η ≅ ξ₁ ⊕ ε. A nowhere-zero section s of η, normalised to a section of the sphere bundle S(η) with fibre S^m, gives a splitting η = ξ_s ⊕ ⟨s⟩ with ξ_s = s^⊥, and homotopic sections give isomorphic complements. The two splittings give sections s₀ and s₁ with ξ_{s_i} ≅ ξ_i.

The fibre S^m is (m−1)-connected, so s₀ and s₁ are vertically homotopic over the (m−1)-skeleton. Their primary difference d(s₀, s₁) ∈ H^m(M; π_m S^m) ≅ ℤ is the complete obstruction to a vertical homotopy, since dim M = m. The coefficients are untwisted because η is oriented.

Now compare Euler classes. Changing s₀ on one top cell by a map (D^m, ∂) → (S^m, *) of degree d changes the complement only over that cell. It changes by the clutching element ∂_*(d·ι) ∈ π_{m−1}SO(m), where ∂ is the boundary map of SO(m) → SO(m+1) → S^m. The element ∂_*(ι) classifies TS^m, whose Euler number is χ(S^m) = 2 because m is even. Euler numbers add under this local modification. Hence e(ξ_{s₁}) − e(ξ_{s₀}) = 2d(s₀, s₁) on the fundamental class. Equal Euler classes force d = 0, so s₀ ≃ s₁ and ξ₀ ≅ ξ₁. ∎

**Proposition 2 (span criterion).** Let M be closed and oriented with m even, and 1 ≤ k ≤ m. Then span(M) ≥ k if and only if χ(M) = 0 and [τ_M] has a rank-(m−k) representative.

*Proof.* (⇒) k independent fields give τ_M ≅ η ⊕ ε^k. Here η has rank m − k and is oriented compatibly, and e(τ_M) = 0 because τ_M has a nowhere-zero section. So χ(M) = ⟨e(τ_M), [M]⟩ = 0, and η is the required representative.

(⇐) Let η be a rank-(m−k) representative and put ξ₁ = η ⊕ ε^k. It is stably isomorphic to τ_M. e(ξ₁) = 0 since k ≥ 1, and e(τ_M) = χ(M)·[M]^* = 0. Lemma 1 gives τ_M ≅ η ⊕ ε^k, whose last k summands give k independent fields. ∎

For simply connected M, span(M) ≥ m − 1 iff M is parallelizable, because the remaining line bundle is orientable and hence trivial.

## 2. Decidable cases (Theorem part 2)

The input model and the computation of [τ_M] as a stable classifying map are those of Manin–Weinberger (arXiv:1812.09413, §2.2). The stable normal class is computed there, and [τ_M] is its inverse in the group [M, BSO]. χ(M) is computable from a triangulation. By Proposition 2 it remains to decide whether [τ_M] has a rank-c representative, c = m − k.

- **c even, c ≥ m/2 (even k ≤ m/2).** Here b_{2c}(M) ≤ 1: it is 0 if 2c > m and 1 if 2c = m. The algorithm of SmoothImmersionCutoff §5 decides, for any finite simply connected complex with b_{2c} ≤ 1 and any prescribed reduced stable class, whether that class has a rank-c representative. Apply it to [τ_M].
- **c odd (k odd, since m is even).** BSO(c) is rationally a product of K(ℚ, 4i), hence rationally an H-space. Manin–Weinberger's proof of Theorem 3.1(i) reduces immersibility in odd codimension to this lifting problem, M → BSO through BSO(c) for a given map, and decides it. The procedure takes the stable class as input and applies verbatim to [τ_M].
- **c ∈ {0, 1} (k ∈ {m, m−1}).** c = 1 is covered by the odd case. For c = 0 the question is whether [τ_M] = 0 in [M, BSO]. This is decidable, for example by the same Postnikov computations: the group [M, BSO] is finitely generated, and the class is given by a finite simplicial map.

In every case the answer is "span(M) ≥ k iff χ(M) = 0 and the lifting test succeeds". ∎

## 3. Hardness (Theorem part 1)

Fix an even c ≥ 2 and an even m ≥ 2c + 2, and put k = m − c. Then k is even and m/2 + 1 ≤ k ≤ m − 2. Conversely every even k in that range arises from c = m − k, and m ≥ 2c + 2 ⟺ k ≥ m/2 + 1.

**Input from SmoothImmersionCutoff, §§1–3.** That package gives:
- a fixed finite complex X and computable maps f_t : X → BSO, with f_t and −f_t lifting to G/O;
- a fixed closed simply connected stably framed m-manifold N with a map h : N → X such that, for every t, h^*f_t has a rank-c representative iff the fixed quadratic system with right sides b(t) has an integral solution, iff machine t halts. Membership of the tests survives on B = N # (−N) with H : B → X.

**Modification 1 (Euler characteristic).** χ(B) = 2χ(N) − 2 is even, since m is even and χ(X # Y) = χ(X) + χ(Y) − 2. Connected sum with S² × S^{m−2} raises χ by 2, and with S³ × S^{m−3} lowers it by 2. Both summands are simply connected (m ≥ 6) and stably parallelizable. Let B′ be B with the appropriate number of such summands attached, so χ(B′) = 0. Take the connecting disks away from the test slices and variable spheres, as in the original §3, and extend H to H′ : B′ → X by the constant map on the new summands. The tests are homological statements inside the first punctured copy of N, so they are unchanged. B′ is simply connected and stably framed.

**Modification 2 (tangent instead of normal).** In the original §3 a degree-one normal map with normal invariant h^*f_t is formed on N, summed with its orientation-reverse on −N, and surgered to a homotopy equivalence. Here use the normal invariant −h^*f_t instead. Its G/O lift exists because −f_t lifts. Extend by the identity normal map over the new summands. The surgery obstruction is again σ − σ + 0 = 0 in L_m(ℤ), so the simply connected surgery theorem (m ≥ 6) gives a homotopy equivalence v_t : V_t → B′ with stable normal bundle −v_t^*H′^*f_t relative to the stable framing of B′. Hence

  [τ_{V_t}] = v_t^* H′^* f_t,  χ(V_t) = χ(B′) = 0.

The choice of sign matters. The base package notes (BaseProofNotes, item 2) that either sign works for normal bundles, but with −f_t the tested equations become Σ a x_i x_l = −b_j(t). We therefore put the sign into the normal invariant, so that the tangent class carries +f_t.

**Equivalence.** v_t is a homotopy equivalence, so [τ_{V_t}] has a rank-c representative iff H′^*f_t does on B′, iff t halts (original §§2–3; the test argument applies to any rank-c oriented representative of H′^*f_t). By Proposition 2, with χ(V_t) = 0, this happens iff span(V_t) ≥ k.

**Effectiveness and upper bound.** The reduction t ↦ V_t is computed exactly as in the original §4, with the stable tangent map, minus the normal map, compared with v_t^*H′^*f_t in place of the normal comparison. Span ≥ k is c.e.: by Proposition 2 it is χ(M) = 0, which is computable, together with the existence of a rank-c representative. The latter is witnessed by a finite simplicial map to a finite Grassmannian plus a finite homotopy certificate, as in the original §4. Hence the problem is c.e.-complete, on the single homotopy type of B′ =: B_{m,k}. ∎

## 4. Recheck of the steps used from SmoothImmersionCutoff

- §1 (lift from a solution). Each sphere class x_i[TS^c] has Euler number 2x_i and is stably trivial. The obstruction to extending over the 2c-cells lies in π_{2c−1}BSO(c). This group is finite because the rational homotopy of BSO(c), c even, is concentrated in degrees 4i (i < c/2) and c. Since K kills it, the extension exists. The cup-square formula gives ⟨e², j⟩ = Σ_{i≠l} (2x_i)(2x_l)·K a^j_{il} = 8K b_j(t) on the j-th cell, using that the cup product u_i u_l evaluates to K a^j_{il} and is symmetric for even c. Stabilisation equals f_t by injectivity of [X/W, BSO] → [X, BSO] (BaseProofNotes, item 1) and detection of π_{2c}BSO ≅ ℤ by p_{c/2}. Rechecked.
- §2 (solution from a representative). A rank-c oriented representative F restricted to each variable sphere is stably trivial, hence a multiple of TS^c, so ⟨e(F), S_i⟩ = 2x_i. On a hyperbolic pair of middle spheres of Q_j the Euler class evaluates to 2K a^j_{il}x_i and 2x_l, and p_{c/2} = e² gives 8K Σ a x_i x_l = 8K b_j(t). Rechecked, including the repaired argument that the surgered spheres are null in X by Hurewicz in the (c−1)-connected X.
- §3 (realisation within one homotopy type). Connected sum of a degree-one normal map with its orientation-reverse cancels the simply connected surgery obstruction in every dimension, Arf included. Our extra summands carry identity normal maps and contribute zero. Rechecked at the level of the argument; this step inherits whatever review status the base package has.

## 5. What could be wrong

- The hard half inherits every risk of SmoothImmersionCutoff, which is unaudited. The base package's own review notes found no mathematical gap.
- Lemma 1 is standard obstruction theory. The factor 2 = χ(S^m) is where m even is used. For m odd the corresponding change is detected only mod 2 (the Kervaire semicharacteristic), and the statement fails as written.
- The decidable side for odd k relies on Manin–Weinberger's odd-codimension algorithm being a lifting algorithm for an arbitrary given stable class. Their proof (opened: proof of Theorem 3.1, "The smooth case") reduces to exactly that lifting problem for the classifying map, so the transfer to [τ_M] is formal.
