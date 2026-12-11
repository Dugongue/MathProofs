# Twist universality and the local–global gap. Proofs

Status: informal, not independently audited.

## 0. Inputs

- [DPRM] Every c.e. subset of ℤ is Diophantine over ℤ.
- [BB] ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130). Hence every c.e. subset S ⊆ ℤ is Diophantine over ℚ: there is an affine ℚ-variety V ⊆ 𝔸¹ × 𝔸^N with π(V(ℚ)) = S, π the first coordinate.
- [P] Poonen, arXiv 0712.1782, Theorem 1.3, as quoted in the companion package MurphysLawForTheTopologyOfRationalPoints: for X̄ projective over a number field k and U ⊆ X̄ open there are a regular projective k-variety Y (not asserted integral) and a morphism ψ: Y → X̄ with ψ(Y(k)) = U(k), computable from (k, X̄, U).
- [R] Strong functorial resolution of singularities in characteristic 0 (Bierstone–Milman, Villamayor, Włodarczyk; Kollár's *Lectures on resolution of singularities*), cited by name, theorem numbers not opened: to every reduced quasi-projective scheme Z of finite type over a field of characteristic 0 it assigns a projective birational morphism R(Z) → Z with R(Z) regular, which is an isomorphism over the regular locus of Z, and which commutes with smooth morphisms, in particular with automorphisms of Z and with field extension.
- [LW] Lang–Weil estimates with explicit constants depending only on degree data of a projective embedding.
- [AKE] Existence of ℚ_p-points on a variety over ℚ is decidable uniformly in p (Ax–Kochen–Ershov; also directly by Hensel's lemma and a bound on the precision needed). Existence of ℝ-points is decidable (Tarski).

## 1. Theorem 1

Let W ⊆ ℕ be c.e. and S = {p_n : n ∈ W}, a c.e. set of primes. Choose V with π(V(ℚ)) = S by [DPRM] + [BB].

**Step 1 (a projective value-set model).** Let X̄ be the Zariski closure of V in ℙ¹ × ℙ^N, with first projection π̄: X̄ → ℙ¹; V is open in X̄. Apply [P] to (X̄, V): we get a regular projective Y and ψ: Y → X̄ with ψ(Y(ℚ)) = V(ℚ). Put g = π̄ ∘ ψ: Y → ℙ¹. Then g(Y(ℚ)) = S. Discard every connected component of Y on which g is constant with value 0 or ∞: such a component has no rational point, because 0, ∞ ∉ S. Y stays regular and projective and g(Y(ℚ)) = S still holds. On every remaining component, g^{-1}(𝔾_m) is dense.

**Step 2 (the twist family).** For d ∈ ℚ^× let μ_d: ℙ¹ → ℙ¹, [s : u] ↦ [d s² : u²], and X'_d = Y ×_{g, ℙ¹, μ_d} ℙ¹. A ℚ-point of X'_d is a pair (y, s) with y ∈ Y(ℚ), s ∈ ℙ¹(ℚ) and g(y) = d s². Since g(y) ∈ S ⊆ ℚ^×, s ∈ ℚ^×, so g(y) ∈ d ℚ^{×2}. For d squarefree and q ∈ S a prime, q ∈ d ℚ^{×2} iff q = d. Hence

  X'_d(ℚ) ≠ ∅ ⟺ d ∈ S.

**Step 3 (twisting).** Let τ be the involution (y, s) ↦ (y, −s) of X'_1. Over ℚ(√d), the map (y, s) ↦ (y, √d · s) is an isomorphism X'_d → X'_1, and the Galois conjugate of this isomorphism differs from it by τ. So X'_d is the twist of X'_1 by τ along ℚ(√d)/ℚ.

**Step 4 (regularity at rational points).** μ_d is étale over 𝔾_m (characteristic 0). Hence X'_d → Y is étale over the open set Y° = g^{-1}(𝔾_m), and X'_d is regular over Y°. All rational points of X'_d lie over Y°.

**Step 5 (resolution).** Let Z_d be the Zariski closure of X'_d ×_Y Y° in X'_d, with reduced structure. Z_d contains every rational point of X'_d, and its regular locus contains the preimage of Y°. Put X^(d) = R(Z_d) from [R]. Because R commutes with field extension and with automorphisms, X^(d) is the twist of X^(1) by the involution σ = R(τ) along ℚ(√d)/ℚ. Write X = X^(1).

X^(d) is regular and projective over ℚ, hence smooth (ℚ is perfect). The morphism X^(d) → Z_d is an isomorphism over the regular locus, which contains all rational points of Z_d, so Z_d(ℚ) lifts to X^(d)(ℚ). Conversely X^(d)(ℚ) maps into Z_d(ℚ) ⊆ X'_d(ℚ). Therefore X^(d)(ℚ) ≠ ∅ ⟺ d ∈ S ⟺ d = p_n with n ∈ W. Everything is computable from an index of W. ∎

Remark (affine version, [BB] only). Skip Steps 1 and 5: V_d = {(x, s) : x ∈ V, π(x) = d s², s ≠ 0} is a family of quadratic twists of V_1, and V_d(ℚ) ≠ ∅ iff d ∈ S.

## 2. Corollary 2

X^(d) ⊗ ℚ(√d) ≅ X ⊗ ℚ(√d), so all invariants of X^(d) ⊗ ℚ̄ are those of X ⊗ ℚ̄. As G_ℚ-modules, H^i_et(X^(d)_ℚ̄, ℚ_ℓ) = H^+ ⊕ (H^− ⊗ χ_d), where H^± are the σ-eigenspaces of H^i_et(X_ℚ̄, ℚ_ℓ) and χ_d is the quadratic character of ℚ(√d). The same holds for every realisation with a σ-action. ∎

The statement that no reduction factoring through base change to ℚ̄ transports universality is then a formal consequence. If a map Φ on instances satisfies Φ(X^(d)) = F(X^(d) ⊗ ℚ̄), then Φ is constant on the family, so it cannot separate W from its complement unless W is trivial.

## 3. Theorem 3 (Loc is decidable)

Let X be smooth projective over ℚ with an involution σ. Fix a model 𝒳 over ℤ[1/M], smooth and projective, on which σ extends, and let B be the set of primes dividing M. Let L be a finite Galois extension of ℚ over which every geometric irreducible component of X, and of its σ-twisted forms, is defined; L is computable.

Fix d squarefree. The twist X^(d) has a smooth projective model over ℤ[1/(2Md)], namely the twist of 𝒳 by σ along ℤ[1/(2Md)][√d]. For a prime p ∤ 2Md:

(a) X^(d)(ℚ_p) ≠ ∅ ⟺ the special fibre X^(d)_{𝔽_p} has an 𝔽_p-point. (⇐ Hensel's lemma on the smooth model; ⇒ properness and reduction.)

(b) X^(d)_{𝔽_p} ≅ X_{𝔽_p} if p splits in ℚ(√d), and ≅ the twist X^tw_{𝔽_p} of X_{𝔽_p} by σ along 𝔽_{p²}/𝔽_p if p is inert.

(c) A smooth projective variety over 𝔽_p has an 𝔽_p-point if some irreducible component is geometrically irreducible (equivalently, defined over 𝔽_p as a geometric component and stable under Frobenius) and p > P₀, where P₀ is a Lang–Weil bound computable from the degree data of 𝒳 [LW]; the degree data are the same for all twists. If no component is geometrically irreducible, there is no 𝔽_p-point at all, since a point on a smooth variety lies on exactly one component, and a component containing an 𝔽_p-point is Frobenius-stable and therefore geometrically irreducible.

By (b) and (c), for p ∤ 2Md with p > P₀, whether X^(d)(ℚ_p) ≠ ∅ depends only on the Frobenius class of p in the compositum L(√d), through a subset G_d of conjugacy classes of Gal(L(√d)/ℚ) computable from d. By Chebotarev every conjugacy class is the Frobenius of infinitely many primes. So "X^(d)(ℚ_p) ≠ ∅ for all p ∤ 2Md with p > P₀" holds iff G_d contains every conjugacy class. This is a finite check. For the finitely many remaining primes (p | 2Md or p ≤ P₀) and for v = ∞, use [AKE] and Tarski. Hence Loc(X) is decidable. ∎

## 4. Theorem 4

Glob ⊆ Loc. Glob is c.e. (search for points), Loc is decidable, so Ш = Loc ∖ Glob is Π⁰₁. For the X of Theorem 1, Glob = {p_n : n ∈ W}, which is decidable iff W is.

If Ш were c.e., then Glob = Loc ∖ Ш would be co-c.e. As Glob is c.e., it would be decidable, and so would W. If Ш were finite, it would be c.e. Either way we contradict the undecidability of W. ∎

Remark. Ш(X) consists of the twists that are everywhere locally soluble without a global point. The theorem does not say that individual elements of Ш(X) are hard to recognise. It says that no algorithm enumerates them all, whereas for each fixed d the question is a single Π⁰₁ statement.

## 5. Theorem 5 (the rigid side)

(a) Abelian varieties. Let A be an abelian variety over ℚ and A^(d) its quadratic twist by [−1]. The torsion subgroup of A^(d)(ℚ) is computable: reduction at two primes of good reduction not dividing 2d bounds it, and a finite search finds it. Hence "A^(d)(ℚ) is infinite" is Σ⁰₁: search for a point outside the torsion subgroup. Suppose the ℓ-primary part of Ш(A^(d)) is finite for one prime ℓ. The ℓ^k-Selmer groups are computable and give upper bounds on the rank that converge to the rank as k grows. Search for independent points in parallel to get lower bounds. The two meet, so the rank is computed. The congruent number problem is the case A: y² = x³ − x. This is the standard descent argument, recorded only to locate the boundary.

(b) Torsors under connected linear groups. Twists of a torsor under a connected linear group G over ℚ reduce to classes in H¹(ℚ, G). For these, the Hasse principle holds up to the finite group Ш¹(ℚ, G), which is computable (Kneser, Harder, Chernousov for simply connected groups; Sansuc for the general reduction; cited by name, not opened). Local conditions are decidable. So the twist problem is decidable. We give no more detail and label this row "quoted".

Conclusion. The twist problem is rigid when the twisted object is a group or a torsor under one, conditionally on finiteness of Ш in the abelian case, and universal for general X by Theorem 1. ∎

## 6. Number fields

For a totally real number field K, replace [BB] by Bhargava–Burungale arXiv 2612.08971 (ℤ Diophantine in every totally real field). Replace the primes p_n by a computable sequence q_n of prime elements of O_K that are pairwise distinct modulo K^{×2}, and replace [P] by Poonen's Theorem 1.3 over K (stated there for number fields). In Step 2, for d = q_m and q_n ∈ S, q_n ∈ d K^{×2} says q_n ≡ q_m modulo K^{×2}, so n = m by the choice of the sequence. Steps 1–5 then go through unchanged, with d restricted to the sequence (q_m). Theorem 3 uses Chebotarev over K.
