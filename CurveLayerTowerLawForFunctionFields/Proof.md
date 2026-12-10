# Proofs

Informal, not independently audited. [recalled] marks inputs quoted from memory.

Notation: k as in the README, K = k(t), K̄₀ = k̄(t) (constants algebraically closed), G_k = Gal(k̄/k), which is canonically Gal(k̄(t)/k(t)). For a K-variety V, V(K) = V(K̄₀)^{G_k}.

## 1. Sorting the input

By the reductions of `30ff991` §0 (E2), an instance reduces computably to finitely many questions "(C ∖ Z)(K) ≠ ∅?" with C smooth projective geometrically integral over K, Z finite, plus finitely many zero-dimensional questions (is a given finite K-scheme's set of K-points non-empty?). Zero-dimensional K-schemes: their K̄₀-points are algebraic over K, computable; deciding which are K-rational is exact arithmetic in k(t). So only the curve questions need oracles.

**Constancy test.** For C/K of genus g ≥ 1, decide whether C ⊗ K̄₀ is isomorphic to C₀ ×_{k̄} K̄₀ for a curve C₀/k̄ (genus 1: j(Jac C) ∈ k̄ and the Jacobian is not a non-trivial twist over K̄₀, decidable from a Weierstrass model; genus ≥ 2: the moduli point is constant and C becomes constant over K̄₀, decidable by computing the moduli map and the twisting cocycle over a finite extension) [standard].

**Lemma 1.1 (constant curves descend).** If C ⊗ K̄₀ ≅ C₀ ×_{k̄} K̄₀ with C₀ of genus ≥ 1, then C ≅ C₀' ×_k K for a k-form C₀' of C₀, computable from C, and C(K) = C₀'(k) (genus ≥ 2) or, in genus one with C₀' a torsor, C(K) = C₀'(k).
*Proof.* K-forms of C₀ ⊗ K that become constant over K̄₀ are classified by H¹(G_k, Aut_{K̄₀}(C₀ ⊗ K̄₀)). For genus ≥ 2, Aut_{K̄₀}(C₀ ⊗ K̄₀) = Aut_{k̄}(C₀) (automorphisms of a constant curve of genus ≥ 2 are constant: a non-constant family of automorphisms is impossible since Aut(C₀) is finite). For genus one, Aut = C₀-translations ⋊ Aut(E₀, O), and translations are E₀(K̄₀) = E₀(k̄) because a morphism P¹ → E₀ is constant. In both cases the classifying set is H¹(G_k, Aut_{k̄}(C₀)), i.e. k-forms. A k-model C₀' is found by search (enumerate k-curves D, test D ×_k K ≅ C by search; termination is guaranteed). Finally Mor_k(P¹_k, C₀') consists of constant maps since g(C₀') ≥ 1, so C(K) = C₀'(k). ∎

So constant curves are answered by one query to CL_k (for the curve C₀' ∖ (points of Z that are constant), a k-curve; Z ∩ C(K) is compared with the k-points by exact arithmetic).

## 2. Genus 0 (Theorem 2(c))

C is a conic with quaternion class α = (a, b) ∈ Br(K)[2]. Faddeev: 0 → Br(k) → Br(k(t)) → ⊕_{x ∈ P¹ closed, x ≠ ∞} H¹(k(x), ℚ/ℤ) is exact [recalled; with ∞ handled by the usual normalisation]. So α = 0 iff every residue ∂_x(α) = (−1)^{v_x(a)v_x(b)} a^{v_x(b)} b^{−v_x(a)} ∈ k(x)^*/k(x)^{*2} is trivial (finitely many x, those dividing ab; squareness in the finite extensions k(x) decided by factorisation) and the constant class α(t₀) ∈ Br(k) vanishes for one t₀ ∈ k at which a, b are units (then α = α(t₀) is constant): one query "does the conic (a(t₀), b(t₀)) over k have a k-point?", an instance of CL_k (decidable outright for number fields by Hasse–Minkowski). If C(K) ≠ ∅ then C ≅ P¹_K and (C ∖ Z)(K) ≠ ∅ since K is infinite. ∎

## 3. Genus ≥ 2, non-constant over K̄₀ (Theorem 2(a))

By Manin–Grauert and the isotrivial argument of `30ff991` §2.1 (Tan's explicit height inequality for non-isotrivial curves; de Franchis bound plus finite fixed-point sets for isotrivial non-constant ones), C(K̄₀) is finite and is the set of k̄-points of a computable zero-dimensional k-scheme of bounded-degree sections (it is defined over k because C is). Its k(t)-rational points, C(K) = C(K̄₀)^{G_k}, are decided by exact arithmetic. ∎

## 4. Genus one, non-constant Jacobian over K̄₀

Let E = Jac(C), non-constant over K̄₀, X → P¹ its Kodaira–Néron model, defined over k. M := E(K̄₀) is finitely generated (Lang–Néron, trace zero) with a G_k-action.

**Step 1 (compute M with the NS_k oracle).** ρ̄ = ρ(X_{k̄}) from the oracle, and r̄ = ρ̄ − 2 − Σ_v (m_v − 1) = rank M (Shioda–Tate over k̄). Search over finite extensions k'/k and points of E(k'(t)) until r̄ points independent modulo torsion are found (independence: Gram determinant of Shioda's rational height pairing, exact). Saturate: the index of their span in M is bounded by Hermite's inequality from a computable lower bound on ĥ (Shioda's formula gives ĥ ∈ (1/N)ℤ with N computable from the fibre types), and ℓ-divisibility of a given point in M is decided by computing the zero-dimensional scheme of ℓ-th roots (bounded height ĥ/ℓ², hence bounded degree). Torsion of M is computable the same way. Output: generators of M, all defined over a finite Galois k'/k, and the action of G = Gal(k'/k) on them; G_k acts on M through G.

**Step 2 (geometric points).** Decide C(K̄₀) ≠ ∅: this is the curve layer over k̄(t), decided from ρ̄ by `30ff991` Theorem A over the algebraically closed constant field k̄ (Selmer groups over k̄(t) are finite and computable; membership of the class of C in the image of M/nM is tested with the generators from Step 1). If C(K̄₀) = ∅, then C(K) = ∅.

**Step 3 (descent to k(t)).** Otherwise find P₀ ∈ C(k''(t)) for a finite Galois k''/k containing k' (search). C(K̄₀) is a torsor under M, and c_σ = σ(P₀) − P₀ ∈ M (σ ∈ G' = Gal(k''/k)) is a 1-cocycle. Then C(K) = C(K̄₀)^{G_k} ≠ ∅ iff [c] = 0 in H¹(G_k, M). Since G_{k''} acts trivially on M and fixes P₀, c is inflated from G', and inflation H¹(G', M) → H¹(G_k, M) is injective (inflation–restriction, M^{G_{k''}} = M). So the test is: is there m ∈ M with c_σ = σ(m) − m for all σ ∈ G'? With M = ℤ^{r̄} ⊕ (finite) given explicitly, this is a system of linear equations over ℤ (plus finitely many torsion cases), decidable.

**Step 4 (punctures).** If C(K) ≠ ∅, fix O ∈ C(K): C(K) ≅ E(K) = M^{G_k}, a finitely generated group with computable generators (invariants of an explicit integral representation). If its rank is positive, C(K) is infinite and (C ∖ Z)(K) ≠ ∅; otherwise C(K) is finite and explicit; compare with Z. ∎

**Theorem 2(b).** If χ(𝒪_X) = 1, ρ̄ = 10 (p_g = 0, Lefschetz (1,1)); if χ = 2, X_{k̄} is K3 and ρ̄ is computable unconditionally from a model over a finitely generated subfield (Poonen–Testa–van Luijk 1210.3720, via Madapusi Pera). In both cases Steps 1–4 use no oracle. ∎

## 5. Genus one, constant Jacobian over K̄₀

Then C ⊗ K̄₀ is a torsor under a constant curve E₀ ⊗ K̄₀. Sha(E₀/k̄(t)) ≅ Br(E₀ × P¹) = 0 (`30ff991` §1.3), so C(K̄₀) ≠ ∅ iff C is locally soluble at the finitely many bad places of k̄(t), decidable. If not, C(K) = ∅. If so, C ⊗ K̄₀ ≅ E₀ ⊗ K̄₀ is constant and Lemma 1.1 gives C(K) = C₀'(k): one query to CL_k. ∎

## 6. Theorem 1

(a) Sections 1–5: every instance is answered with finitely many queries to CL_k (constant curves, genus-0 constant conics) and to NS_k (non-constant genus one). The procedure takes (a presentation of) k as input: uniform.
(b) A k-variety V has a k(t)-point iff it has a k-point: specialise the coordinates at t₀ ∈ k avoiding the finitely many poles (k infinite). So CL_k ≤_m CL_{k(t)} by V ↦ V ×_k k(t).
(c) For k algebraically closed: `30ff991` Theorem B over k (its proof uses only that the constant field is algebraically closed of characteristic 0 with a computable presentation; ℂ was handled through ℚ̄). ∎

## 7. Corollaries

**Corollary 3.** Apply Theorem 1(a) to k(t₁,…,t_{n−1}) in place of k, then induct: CL_{k(t₁,…,t_{n−1})} ≤_T CL_{k(t₁,…,t_{n−2})} ⊕ NS_{k(t₁,…,t_{n−2})}, etc. The fields k(t₁,…,t_i) satisfy the standing hypotheses (factorisation over purely transcendental extensions of fields with factorisation; computable algebraic closure). NS_F for F finitely generated of characteristic 0: Poonen–Testa–van Luijk's algorithm computes ρ(X_{F̄}) and halts iff T¹(X/F, ℓ) holds; inputs over k(t₁,…) with k = ℚ̄ are defined over a finitely generated subfield.

**Corollary 4.** Denef (1978) proves H10(K(t)) undecidable for every formally real K, in particular ℚ(t), with coefficients in ℤ[t]. By Theorem 1(a), CL_{ℚ(t)} ≤_T CL_ℚ ⊕ NS_ℚ; CL_ℚ is decidable under finiteness of some Sha[p^∞] per curve and effective Mordell (`30ff991` Theorems A, C), and NS_ℚ under T¹ for elliptic surfaces over number fields (they are defined over ℚ, and T¹ over ℚ for X implies the algorithm halts). Under these hypotheses every undecidable family of instances of H10(ℚ(t)) consists of varieties of dimension ≥ 2.

**Corollary 5.** Kim–Roush (1992): H10(ℂ(t₁,t₂)) with coefficients in ℤ[t₁,t₂] is undecidable. Inputs over ℚ̄(t₁,t₂) reduce to ℚ̄(t₁,t₂)-points as in `30ff991` E1 (specialise transcendental constants). Theorem 1(a) with k = ℚ̄(t₁): CL_{ℚ̄(t₁,t₂)} ≤_T CL_{ℚ̄(t₁)} ⊕ NS_{ℚ̄(t₁)}, and CL_{ℚ̄(t₁)} ≡_T NS_{ℚ̄} by Theorem 1(c). Both NS oracles are computable on the T¹ locus (finitely generated fields of definition). Hence modulo T¹ for elliptic surfaces over finitely generated fields of characteristic 0, the curve layer over ℂ(t₁,t₂) is decidable, and the Kim–Roush undecidability is carried by varieties of dimension ≥ 2. [The passage from ℂ(t₁,t₂) to ℚ̄(t₁,t₂) for point existence: a ℂ(t₁,t₂)-point gives a ℚ̄(t₁,t₂)-point by specialising the finitely many extra transcendental constants at a ℚ̄-point of the parameter variety, as in E1.]

## 8. What is new

The tower reduction, the sorting into constant and non-constant curves with exactly one oracle each, the unconditional regions over non-closed constant fields (Theorem 2(a),(b) for ℚ(t)), and the dimension placement of the Denef and Kim–Roush theorems. All inputs are classical. We did not find the tower law stated in the literature (light search, same surveys as `30ff991`).
