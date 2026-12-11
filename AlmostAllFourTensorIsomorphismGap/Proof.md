# Proofs

Setting. F = F_q, V_i = F^n for i = 1..4, T ∈ V₁⊗V₂⊗V₃⊗V₄ uniform, N = n². The flattening F_T ∈ M_N has rows indexed by (a₁a₂) and columns by (a₃a₄). We write φ(q) = ∏_{i≥1}(1−q^{−i}); note φ(q) ≥ 0.288 for every q ≥ 2.

## 1. Equivariance and trace identities

**Setup.** Let F_T be invertible. Let T^♯ ∈ V₁*⊗V₂*⊗V₃*⊗V₄* be the dual tensor with

  Σ_{a₃a₄} T_{a₁a₂a₃a₄} T^♯_{b₁b₂a₃a₄} = δ_{a₁b₁}δ_{a₂b₂},

that is, T^♯ = F_T^{−T}. The tuple g = (g₁,g₂,g₃,g₄) acts on T by g₁⊗g₂⊗g₃⊗g₄. Since the defining identity is preserved, T^♯ transforms contragrediently. Set

  C_{a₁a₃}^{b₁b₃} = Σ_{a₂a₄} T_{a₁a₂a₃a₄} T^♯_{b₁a₂b₃a₄}.

**Equivariance.** In C the indices of modes 2 and 4 are contracted between a vector and a covector, so g₂ and g₄ cancel. Hence C ↦ (g₁⊗g₃)C(g₁⊗g₃)⁻¹.

**First partial traces.** Setting b₃ = a₃ and summing gives

  Tr_{V₃}C = Σ_{a₂} (Σ_{a₃a₄} T_{a₁a₂a₃a₄}T^♯_{b₁a₂a₃a₄}) = Σ_{a₂} δ_{a₁b₁} = n·I.

For Tr_{V₁}C, use the other identity Σ_{a₁a₂} T_{a₁a₂a₃a₄}T^♯_{a₁a₂b₃b₄} = δδ, which is F_T⁻¹F_T = I. This gives Tr_{V₁}C = n·I as well.

**Characteristic 2.** tr(C²) = Σλ_i² = (Σλ_i)² = (tr C)² over the algebraic closure. ∎

## 2. The gap at d = 4

**Corank law.** The classical rank-counting formula, as used in LLQTW Prop 4.2, gives

  Pr[corank F_T = c] → π_c := φ(q)·q^{−c²}/∏_{i=1}^{c}(1−q^{−i})².

Check that these sum to 1 for q = 2: π₀ = 0.2888, π₁ = 0.5776, π₂ = 0.1284, π₃ = 0.0052, total 1.0000. Hence π₁ = φ(q)q^{−1}/(1−q^{−1})².

**Kernel distribution.** Fix corank c and the two kernels. The matrix F_T then induces an isomorphism from the quotient by the right kernel onto the annihilator of the left kernel. The number of such isomorphisms does not depend on the prescribed pair. So the left and right kernels are independent uniform c-dimensional subspaces; this is LLQTW's argument in §4.2. For c = 1, the kernel covectors ℓ, r are therefore independent and uniform among nonzero vectors of F^{N}, up to scalars.

**Reshaping.** At d = 4 the sketch reshapes ℓ to an n × m matrix with m = n^{d/2−1} = n, and requires full row rank n, i.e. invertibility. A uniform nonzero n×n matrix is invertible with probability |GL_n(q)|/(q^{n²}−1) → φ(q).

**Uncovered density.** For c = 1 there is exactly one pair (ℓ, r) up to scalars. So the singular branch applies with probability → φ(q)², and the invertible branch does not apply at all, since c ≠ 0. The density of sources reached by neither branch is therefore at least π₁(1−φ(q)²) − o(1).

| q | π₁ | 1−φ(q)² | uncovered density ≥ |
|---|---|---|---|
| 2 | 0.578 | 0.917 | 0.53 |
| 3 | 0.420 | 0.686 | 0.29 |
| large | ~1/q | ~2/q | ~2/q² |

∎

## 3. Uniformity lemma (corank 1, invertible kernel reshapings)

**Identification.** Let ℓ̂: V₂ → V₁* and r̂: V₄ → V₃* be the isomorphisms defined by ℓ and r. Put Z = (1⊗ℓ̂⊗1⊗r̂)T ∈ V₁⊗V₁*⊗V₃⊗V₃* = End(V₁⊗V₃). This is a linear bijection in T. Under it:
- "ℓ is in the left kernel" becomes Tr_{V₁}Z = 0;
- "r is in the right kernel" becomes Tr_{V₃}Z = 0.

For the first: Tr_{V₁}Z has entries Σ_{a₄} r_{b₃a₄}(Σ_{a₁a₂} ℓ_{a₁a₂}T_{a₁a₂a₃a₄}), and r̂ is invertible.

**Distribution of Z.** Conditioned on the kernels being exactly ⟨ℓ⟩ and ⟨r⟩, Z is uniform on W₀ = {Tr_{V₁}Z = 0, Tr_{V₃}Z = 0}, conditioned on the event "corank exactly 1". W₀ is the image of a copy of M_{N−1}, and the event is invertibility on that copy, so its probability is ≥ φ(q).

Write Z = Σ_{k,l} Z_{kl} ⊗ E_{kl}, with E_{kl} the matrix units of End(V₃) and Z_{kl} ∈ End(V₁). The constraints say exactly:
- every Z_{kl} is traceless;
- Σ_k Z_{kk} = 0.

So, unconditionally on W₀, the off-diagonal blocks Z_{kl} (k ≠ l) are i.i.d. uniform in sl_n, independent of the diagonal blocks.

**The anchor.** E = Tr_{V₃}(Z²) = Σ_{k<l}(Z_{kl}Z_{lk} + Z_{lk}Z_{kl}) + D, where D depends only on the diagonal blocks.

**Fourier coefficients.** For P ∈ M_n write ψ_P(E) = ψ(tr(PE)), with ψ a nontrivial additive character of F. For X, Y independent and uniform in sl_n,

  E_Y ψ(tr((PX+XP)Y)) = 1[PX + XP ∈ F·I],

because sl_n^⊥ = F·I for the trace form. Hence

  |Ê(P)| ≤ b(P)^{n(n−1)/2},  b(P) := Pr_X[PX + XP ∈ F·I].

**Bounding b(P) for nonscalar P.** The kernel of X ↦ PX + XP is Hom_{F[t]}(M_{−P}, M_P). By the decomposition into primary parts,

  dim Hom = Σ_f deg f Σ_k α_k^f β_k^f ≤ ½ Σ_f deg f Σ_k ((α_k^f)² + (β_k^f)²) = ½(dim C(P) + dim C(−P)) = dim C(P).

Here α_k^f = #{Jordan blocks of size ≥ k} and similarly β_k^f; the inequality uses that min is a positive-definite kernel.

Next, dim C(P) ≤ n² − 2n + 2 for nonscalar P. We have dim C(P) = Σ_j w_j x_j² over the terms of P's Jordan data, with Σ_j w_j x_j = n.
- If there is a single term, then either P is scalar, or w ≥ 2 and dim C(P) = n²/w ≤ n²/2 ≤ n² − 2n + 2.
- If there are at least two terms, pick one, a, and put s = n − w_a x_a, with 1 ≤ s ≤ n−1. Then n² − Σ_j w_j x_j² ≥ 2 w_a x_a s = 2(n−s)s ≥ 2(n−1).

Allowing the extra scalar direction adds one dimension. So b(P) ≤ q^{(n²−2n+3)−(n²−1)} = q^{−(2n−4)}.

**Scalar P = cI.**
- q odd: PX + XP = 2cX, and X ∈ F·I ∩ sl_n has at most q choices, so b ≤ q^{2−n²}.
- q even: b = 1. This matches tr E = (tr Z)² = 0 identically.

**Conclusion.** So E has all nontrivial Fourier coefficients ≤ q^{−(n−2)n(n−1)} on its support: M_n for q odd, sl_n for q even. Summing over at most q^{n²} characters, its total variation distance from uniform on that support is at most q^{n²−(n−2)n(n−1)}. Conditioning on an event of probability ≥ φ(q) multiplies this by at most 1/φ(q). ∎

## 4. Why QZ does not apply

QZ Thm 8.10 transports in quotients of tensor modules of degree ≤ 3. A 4-tensor under GL(V₁)×…×GL(V₄) is a degree-4 module. QZ Prop 7.11 states that its r-position template is conditional on a local solver, and asserts nothing for unrestricted degree r.

Grouping V₃⊗V₄ into one mode puts the instance into QZ Thm 8.1 with Γ = GL₁×GL₂×(GL₃⊗GL₄), at cost q^{O(n+n+n²)} = q^{O(n²)}. Brute force over GL_n(q)⁴ is q^{4n²}.

## 5. The stabiliser exponent

Take g = (diag(λ,1,…,1), I, I, I) with λ ≠ 1. Then g − I = diag(λ−1,0,…,0)⊗I⊗I⊗I has rank n^{d−1}. So Pr[gT = T] = q^{−n^{d−1}}, not q^{−n^d}.

For a nonscalar tuple, the fixed space of g₁⊗…⊗g_d has codimension ≥ n^{d−1}, by looking at one mode where g_i is nonscalar. The union bound over all q^{dn²} tuples is therefore q^{dn²−n^{d−1}}, which is o(1) for d ≥ 4 and n ≥ 5. ∎
