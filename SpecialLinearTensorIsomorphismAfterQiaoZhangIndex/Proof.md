# Verification notes for the index

This index proves no new theorem. It records the checks made on the indexed packages. Full proofs are in each package.

## 1. Padding (TI ≤ TI_SL)
Supports are equivariant: U_i(hR) = h_iU_i(R). An SL_{n+1}-transporter between zero-padded tensors restricts on the supports to linear isomorphisms. These extend to GL_n-maps that carry T to T′. Conversely, g ↦ (g_i ⊕ (det g_i)^{-1}). See SpecialLinearTensorIsomorphismOverInfiniteFields, Result 1.

## 2. Containment hardness
The unit tensor ⟨m⟩ has automorphisms (PD₁, PD₂, PD₃) with D₁D₂D₃ = I. Their projection to one mode is the full monomial group. Hence "∃ A ∈ pr₁ Aut with Au ∈ W" says that W contains a vector of weight wt(u), which is exact-weight codeword, NP-complete. If SAT ≤_T TI, then Σ₃ = Σ₂^{SAT} ⊆ Σ₂^{TI} = Σ₂. The last equality holds because TI ∈ NP ∩ coAM (private-coin protocol by uniform orbit sampling) and Schöning's lowness theorem applies.

## 3. Scalar symmetry and coprime degrees
Let T have a closed SL³-orbit and e = gcd D_n. Take λ with λ^n a primitive e-th root of unity. Then f(λT) = f(T) for every invariant f, so λT ∈ SL³·T, since closed orbits are separated by invariants. This gives an element of Stab(T) with π-value λ^{-n}.

For n = 3, ε(gx, gy, gz) = det g · ε, and π = (abc·det g)³ = 1 on the stabiliser {(ag, bg, cg)}. This is consistent with the invariant degrees 6, 9, 12 of 3×3×3 tensors (d = 2, 3, 4).

For the mod-p transfer, invariance of an integral invariant is a coaction identity over ℤ (ℤ[SL_n] ⊗ ℤ[V] is torsion-free). A primitive invariant therefore reduces to a nonzero invariant of the same degree.

Finally, if γ = 1 and f(T) ≠ 0 with gcd(d, q−1) = 1, then f(T′) = f(T) ⟺ χ(g₀)^d = 1 ⟺ χ(g₀) = 1. Moreover det Aut(T) ⊇ ker π, because F_q^{*n} = F_q^*. So TI_SL ⟺ TI ∧ f(T′) = f(T) on every T with f(T) ≠ 0, not only on rigid T.

## 4. Slice value sets
The mode-1 slice of gT at x is g₂T(g₁ᵀx)g₃ᵀ, whose determinant is d₂d₃·det T(g₁ᵀx). As x ranges over all vectors, so does g₁ᵀx. Therefore Val_1(gT) = d₂d₃·Val_1(T). Scaling x by λ multiplies the determinant by λ^n, so Val_1 is a union of cosets of (F^*)^n.

## 5. Barrier classification
- Structure queries: none of the five packages claims a reduction made only of structure queries.
- Coordinate covariants:
  - capacities: semialgebraic, archimedean or p-adic;
  - slice value sets: existential;
  - invariant values: algebraic, of degree ≥ q in general.
- Theorem M5 blocks only algebraic covariants of degree < q when gcd(n, q−1) > 1. This is consistent with the facts that invariants see only the geometric part and slice value sets see only the Kummer part.
- No procedure calls a TI_SL oracle or uses a known transporter.
