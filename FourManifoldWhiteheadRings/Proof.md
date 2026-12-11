# Proofs

Notation: Lemma 0 and Proposition 7 of [../WhiteheadPairingRealisation/Proof.md](../WhiteheadPairingRealisation/Proof.md).
- By Lemma 0(ii), the ∼-class of a bilinear map is its saturated kernel N ⊂ ℤ^m ⊗ ℤ^n, taken up to P ⊗ Q.
- By Proposition 7, ker(W^{a,b} ⊗ ℚ) = S_{a,b}^⊥. Here S_{a,b} is the quadratic (a,b)-part of the degree-(d+1) relation space ℛ ⊂ (ΛV^{<d})^{d+1}.

## 1. Proposition 1

H^n(M; ℚ) = ℚ, and ℛ is the kernel of the linear map (ΛV^{<d})^n → H^n = ℚ, which is evaluation on [M]. That map is either zero or onto. So ℛ is either all of (ΛV^{<d})^n or a hyperplane in it. Its projection onto the summand spanned by the monomials of type V^a·V^b is either the whole summand or a hyperplane in it. Hence S_{a,b} has codimension ≤ 1 in the space of such monomials.

That monomial space is V^a ⊗ V^b if a ≠ b, Sym²V^a if a = b is even, and Λ²V^a if a = b is odd. Its annihilator in π_a ⊗ π_b ⊗ ℚ is respectively 0, Λ², or Sym². So ker(W ⊗ ℚ) is that annihilator plus at most one line.

**Consequence for orders.** Let 𝒪 have degree δ. Then μ_𝒪 is commutative and onto 𝒪, so ker(μ_𝒪 ⊗ ℚ) has dimension δ² − δ and contains Λ²; its symmetric part has dimension δ(δ−1)/2. Compare with Proposition 1:
- **a ≠ b.** We need δ² − δ ≤ 1, so δ = 1.
- **a = b odd.** Sym² would have to lie in ker μ_𝒪. But μ(1·1) = 1 ≠ 0, so this is impossible.
- **a = b even.** The kernel has the form Λ² ⊕ (at most a line). So δ(δ−1)/2 ≤ 1, that is, δ ≤ 2.

If W ∼ μ_𝒪, the kernels match up to P ⊗ Q. P ⊗ Q need not preserve Λ², but dimensions are preserved, which is all these bounds use. ∎

## 2. Theorem 2

M is (a−1)-connected, so by Hurewicz π_a(M) ≅ H_a(M) ≅ ℤ^r, and H*(M; ℚ) is concentrated in degrees 0, a and 2a.

**Minimal model.** Start with V^a = H^a. The algebra ΛV^a has nothing in degrees strictly between a and 2a, so no generators are needed there. In degree 2a, the multiplication (ΛV^a)^{2a} → H^{2a} = ℚ is onto, because the cup form G is nondegenerate by Poincaré duality. Its kernel ℛ consists of:
- for a even: the symmetric c with tr(cG) = 0, of dimension r(r+1)/2 − 1 ≥ 2 when r ≥ 2;
- for a odd: the skew c with tr(cG) = 0, of dimension r(r−1)/2 − 1, which is positive exactly when r ≥ 4.

So d = 2a − 1 and κ = 2.

**Pairing.** Take the basis α_i of π_a and the dual basis x_i of V^a. By the Andrews–Arkowitz formula, ⟨z, [α_k, α_l]⟩ is ± the polarised coefficient of x_kx_l in dz. For S², for example, ⟨b, [ι, ι]⟩ = 2 for db = a². Hence X ∈ ℤ^r ⊗ ℤ^r lies in the kernel if and only if:
- for a even: tr(c(X + Xᵀ)) = 0 for all c ∈ ℛ = G^⊥ ∩ Sym, that is, X + Xᵀ ∈ ℚG;
- for a odd: the analogous condition on X − Xᵀ.

Integrally, N_M is the saturation of this rational subspace, which is what the formula states.

**a odd, r = 2.** Λ² is one-dimensional, so there is no relation. M is rationally S^a × S^a, which is an H-space for a odd. ∎

## 3. Theorem 3

**Necessity.** μ_R is onto R, so ker μ_R has rank r² − r. For a even, N_M has rank r(r−1)/2 + 1. If r(r−1)/2 + 1 = r² − r, then r(r−1) = 2, so r = 2. For a odd, μ_R(1, 1) = 1 ≠ 0, while W_M kills all symmetric tensors; this is impossible.

**Rank 2.** A commutative ring with 1, free of rank 2, has the form R = ℤ[ω] with ω² = tω − n. Its discriminant is Δ = t² − 4n, and R is determined by Δ.

Write tensors as 2×2 matrices X = (x_{ij}) with μ(X) = Σ x_{ij}ω_iω_j, where ω₁ = 1 and ω₂ = ω. Then

  μ(X) = (x₁₁ − n x₂₂) + (x₁₂ + x₂₁ + t x₂₂)ω.

So N_R = {[[nc, b], [−b − tc, c]] : b, c ∈ ℤ}, and on it

  det = nc² + b² + tbc,

the norm form, with discriminant Δ.

On the manifold side:
- G = ±I: N_M = {[[a, b], [−b, a]]}, with det = a² + b², discriminant −4.
- G = ⟨1⟩ ⊕ ⟨−1⟩: N_M = {[[a, b], [−b, −a]]}, with det = b² − a², discriminant 4.
- G = H = [[0,1],[1,0]]: N_M = {[[0, x], [y, 0]]}, with det = −xy, discriminant 1.

Each lattice is the full integral solution set of the defining linear conditions, hence saturated.

**Invariance.** If (P ⊗ Q)N = N′, then X ↦ PXQᵀ is a lattice isomorphism N → N′ and det(PXQᵀ) = ±det X. So the binary forms det|_N and det|_{N′} are GL₂(ℤ)-equivalent up to sign. In particular they have the same discriminant. Hence W_M ∼ μ_R forces Δ_R ∈ {−4, 4, 1}, and these three values identify the three rings.

**Sufficiency.** Take P = Q and use bases in which the symmetric generator s_R of ker μ_R is proportional to G. For R = ℤ[ω], s_R = [[n, −t/2], [−t/2, 1]].
- ℤ[i] (t = 0, n = 1): s = I.
- ℤ[C₂] with basis (1, g), so t = 0 and n = −1: s = diag(−1, 1), which is ∝ ⟨1⟩ ⊕ ⟨−1⟩.
- ℤ × ℤ with basis (1, e), e² = e, so t = 1 and n = 0: s ∝ [[0, −1], [−1, 2]]. In the basis (e₁, e₁ + e₂) this becomes [[0, −1], [−1, 0]] = −H.

P ⊗ P preserves Λ² and carries ℚs_R to ℚG. Both N's are saturations of Λ² ⊕ (line), so (P ⊗ P)N_R = N_M.

Finally, the unimodular rank-2 forms are ±I, H and ⟨1⟩ ⊕ ⟨−1⟩. Definite forms of rank 2 are diagonal, since a reduced positive binary form of determinant 1 is I. Indefinite forms are determined by parity, by Serre's classification (cited by name). ∎

## 4. Corollary 4

For r = 2 the three discriminants are distinct, and ±I give the same N. So the ∼-class of W_M is equivalent to knowing G up to sign. The 4-manifold statement then follows from Freedman's classification (cited by name, not opened).

For general r with P = Q, the symmetric part of N_M ⊗ ℚ is ℚG. A congruence PGPᵀ = λG′ between primitive unimodular forms forces λ = ±1. ∎

## 5. Corollary 5

**Square pairings.** The pairing has p = rank of ℤ^r⊗ℤ^r/N_M. This equals r(r+1)/2 − 1 for a even and r(r−1)/2 − 1 for a odd, and it equals r only for a even and r = 2.

**Full rank in every direction.** Over ℚ, L ∘ μ_R is nondegenerate for every L ≠ 0 exactly when R ⊗ ℚ is a field. Indeed, if R ⊗ ℚ is a field, L(x·) = 0 with x ≠ 0 forces L = 0. If R ⊗ ℚ ≅ ℚ × ℚ, the first projection is degenerate. So among the three rings only ℤ[i] qualifies, and it corresponds to definite G.

**Hopf invariant one.** For a even, x ∪ x = Sq^a x mod 2. If G has an odd diagonal entry, pick a basis class x with x² odd. Collapsing the other a-spheres of the a-skeleton gives a complex S^a ∪ e^{2a} whose attaching map has odd Hopf invariant. Adams' theorem then gives a ∈ {2, 4, 8}.

Definite rank-2 forms, ±I, and ⟨1⟩ ⊕ ⟨−1⟩ are odd. H is even, and S^a × S^a realises it for every even a. The connected sums of two projective planes over ℂ, ℍ and 𝕆 realise I in dimensions 4, 8 and 16; reversing one orientation gives ⟨1⟩ ⊕ ⟨−1⟩. ∎

## 6. Corollary 6

ℤ[i] is the only ring of integers among ℤ[i], ℤ × ℤ and ℤ[C₂]. The other two are not domains. For a closed manifold whose first relation is in the top degree, Proposition 1 bounds δ ≤ 2. ∎

## Self-check notes

- The torsion in π₃ (Γ(H₂) versus Sym², where [α, α] = 2η) is invisible here: the ∼-class depends only on the saturated kernel.
- Theorem 3 requires a unit in R. For rings without 1, the rank count in the necessity part still holds whenever μ_R is onto a rank-r lattice.
