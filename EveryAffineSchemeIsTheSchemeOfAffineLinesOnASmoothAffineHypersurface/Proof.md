# Proofs

Notation: K is an infinite field. Gr = Gr(2, N+1), with U the tautological rank-two subbundle. For a closed X̄ ⊂ ℙ^N, F(X̄) ⊂ Gr is the Fano scheme of lines, as in Ganz 2612.00619 §2. H_∞ = {L = 0} is a hyperplane and 𝔸^N = ℙ^N ∖ H_∞.

## 0. The functor of affine lines

For a K-algebra T, a T-family of affine lines in 𝔸^N is a rank-two subbundle U_T ⊂ O_T^{N+1} such that the composite U_T → O_T^{N+1} → O_T given by L is surjective. Equivalently, the line D = ℙ(U_T) ⊂ ℙ^N_T meets H_∞ in a relative effective Cartier divisor, a section of D → T. The family lies in X = X̄ ∖ H_∞ if D ∖ H_∞ ⊂ X_T. Write F°(X) for this functor.

**Lemma 0.1.** F°(X) is represented by the open subscheme F(X̄) ∖ Z(σ_L) of F(X̄). Here σ_L ∈ H⁰(Gr, U^∨) is the section induced by L, and X̄ is the scheme-theoretic closure of X.

*Proof.* The condition that L|U_T be surjective is the open complement of Z(σ_L). Given that condition, D ∩ H_∞ is locally cut out by a nonzerodivisor on the flat ℙ¹-bundle D. So O_D → O_{D∖H_∞} is injective, and D ∖ H_∞ is schematically dense in D. Any form vanishing on X̄ restricts to a section of O_D(d) that vanishes on D ∖ H_∞, hence on D. So D ∖ H_∞ ⊂ X_T if and only if D ⊂ X̄_T. ∎

This proves the first part of **Theorem B**. U^∨ has rank two. Sending a line to its point at infinity, D ∩ H_∞, is the projection of the open set {lines ⊄ H_∞} ⊂ Gr onto ℙ(H_∞) = ℙ^{N−1}. That open set is a vector bundle (the quotient bundle) over ℙ^{N−1}, so the projection is affine. Its restriction to the closed subscheme F°(X) is affine too. ∎

## 1. Theorem A

**Ganz's model** (2612.00619, Theorem 2.1 and its proof, §"A projective scheme with just the desired lines"):
- Let v = Ver_a(w) be the a-th Veronese of w ∈ W ⊂ ℙ^m, with V the space of degree-a forms dualised.
- Let S ⊂ ℙ(V ⊗ K²) be the Segre image of W × ℙ¹: points (s·v, t·v).
- Then F(S) = W. The line attached to w is ℓ_w = span{(v,0), (0,v)}, and U = (L_W^{−a})^{⊕2}, where L_W = O(1)|_W.
- S is linearly included in ℙ^N by adding r > dim S new coordinates. The theorem produces, for all large d, a smooth hypersurface H ⊃ S with F(H) = F(S) = W scheme-theoretically and universal line W × ℙ¹.

**Choice of the hyperplane.** A linear form on V ⊗ K² is a pair (λ, μ) of linear forms on V, acting by (s v, t v) ↦ s λ(v) + t μ(v). Linear forms on V restrict on Ver_a(W) to arbitrary forms of degree a on ℙ^m. Choose λ, μ with λ(Ver_a(w)) = g₁(w) and μ(Ver_a(w)) = g₂(w). Extend (λ, μ) by 0 on the new coordinates to a linear form L on ℙ^N.

**Computation of σ_L on F(H) = W.** Under U = (L_W^{−a})^{⊕2}, with basis (v,0), (0,v) at w, the section σ_L ∈ H⁰(W, U^∨) = H⁰(W, L_W^a)^{⊕2} is (g₁, g₂). So Z(σ_L) ∩ F(H) = V(g₁, g₂) ∩ W as schemes.

**Conclusion.** Put X = H ∖ H_∞, a smooth affine hypersurface in 𝔸^N given by the dehomogenisation of the equation of H at L. By Lemma 0.1 (H is the closure of X, since H is integral and not contained in H_∞, its degree being ≥ 2 and it being smooth and connected for N ≥ 5),

  F°(X) = F(H) ∖ Z(σ_L) = W ∖ V(g₁, g₂). ∎

**Special cases.**
- **Affine W.** Take W ⊂ 𝔸^m closed, W̄ its scheme-theoretic closure in ℙ^m, g₁ = x₀^a and g₂ = 0. Then W̄ ∖ V(x₀) = W̄ ∩ 𝔸^m = W, by the definition of scheme-theoretic closure.
- **𝔸² ∖ {0}.** Take W̄ = ℙ², g₁ = x₀x₁ and g₂ = x₀x₂ (a = 2). Then V(g₁, g₂) = {x₀ = 0} ∪ {[1:0:0]}.
- **Empty W.** Ganz includes the empty scheme.

**Effectivity.** Ganz's §"effective" (2612.00619, around Thm 13 and the remark on effectivity) runs the following search: enumerate rational h in the ideal of S of degree d, and test smoothness and line-scheme equality by Gröbner bases over the algebraic closure. The genericity argument guarantees that the search terminates. The choice of L is explicit. Hence W ↦ X_W is computable over any computable infinite field with factorisation: ℚ, number fields, ℚ̄, ℚ(t).

## 2. Corollaries

**C1 (isomorphism).** Hexagon 2612.00860 (item (5) of its abstract, "isomorphism of affine schemes ... to a fixed variety over ℚ, ℚ̄, ℂ c.e.-complete") provides:
- a fixed affine V₀;
- a computable sequence of affine schemes W_n with W_n ≅ V₀ ⇔ n ∈ S, where S is a c.e.-complete set.

Put X_n = X_{W_n} and X₀ = X_{V₀} (Theorem A, effective). Then F°(X_n) ≅ F°(X₀) ⇔ W_n ≅ V₀ ⇔ n ∈ S.

Upper bound: F°(X) is computable as a quasi-projective scheme by Lemma 0.1. An isomorphism of finite-type schemes is given by finitely many chart formulas, and checking a candidate is a Gröbner computation. So the relation is c.e.

For ℂ we use 00860's statement over ℂ, with inputs defined over ℚ̄. A ℂ-isomorphism between ℚ̄-schemes of finite type spreads out to a ℚ̄-isomorphism (Nullstellensatz on the parameter space of morphisms of bounded degree). ∎

**C2 (rational affine lines).** F°(X)(ℚ) is the set of lines defined over ℚ in X, i.e. {a + τb}, a, b ∈ ℚ^N, b ≠ 0. By (★) (2611.16130), ℤ is Diophantine in ℚ, and DPRM then gives a polynomial system over ℚ whose solvability is c.e.-complete. Apply Theorem A to its affine solution scheme. No projective compactification is needed: contrast the ℙ^N version (c3f55f8, and 2612.00619 Thm 26.1), which needs the ball or SPGI compactification. Over a number field K use 2612.08971 (abc_K, which holds by Alpöge statements 5/6, gives ℤ Diophantine in K); the implication is BB's, and only the transfer is ours. ∎

**C3 (one fixed affine hypersurface).** Let f(e, n, x) ∈ ℚ[e, n, x₁..x_m] be such that, for e, n ∈ ℕ, ∃x ∈ ℚ^m f = 0 ⇔ n ∈ W_e. Such an f exists by DPRM, using the universal c.e. relation and (★).

Let W = V(f) ⊂ 𝔸^{2+m}, with coordinates y₁ = e, y₂ = n, y₃.. = x, and X = X_W as in Theorem A with a = 2.

The affine line attached to w = (1:y) is {(u, τu) : τ ∈ K}, where u = Ver₂(1, y)/1. Here the normalisation is the coordinate of x₀², which is L. So it meets Λ = {second block = 0} at (u, 0), and the coordinates of u indexed by x₀y₁ and x₀y₂ are y₁ = e and y₂ = n.

Hence n ∈ W_e ⇔ some ℚ-line of X meets Λ at a point with those two coordinates equal to (e, n). This holds because the identification of Theorem A is an isomorphism over ℚ, and it maps the point (u, 0) ∈ Λ to w. ∎

**C4 (sandwich).** By Hexagon 2612.00860 (the sandwich theorem, Theorem B of the earlier package HilbertTenthSandwichFunctionRings), there is a computable family of finite polynomial systems over ℤ[z₁, z₂]: affine ℚ-schemes V_G ⊂ 𝔸^{2+m} with first two coordinates z₁, z₂. They satisfy: the system has a solution in R ⇔ G is solvable in integers, for every R with ℚ[z₁, z₂] ⊆ R ⊆ C(ℂ², ℂ). An R-solution is a ℚ-algebra map O(V_G) → R extending the inclusion on ℚ[z₁, z₂].

Apply Theorem A to V_G as in C3. An R-solution is then an R-point of F°(X_G), i.e. a family of affine lines over Spec R, whose meeting point with Λ has the two coordinates z₁, z₂ ∈ R. ∎

**C5.** K₀(Var_K) is generated by classes of affine varieties: stratify into affine pieces. Every effective class is [F°(X)] for some X, by Theorem A applied to a disjoint union of affine pieces, which is affine. ∎

## 3. Limits of the method
- Theorem B shows that only complements of rank-two zero loci occur. Our realisation gives every W̄ ∖ V(g₁, g₂) with both g_i of the same degree a in one embedding. We do not know whether, for example, 𝔸³ ∖ {0} occurs: V(g₁, g₂) has every component of codimension ≤ 2, and in ℙ³ the set H_∞ ∪ {0} is not of this form. Left open.
- Integral versions fail at the first step: Ganz's smoothing uses an infinite field. Over Spec ℤ, smooth complete intersections of small dimension are quadrics (9d93a0b).
