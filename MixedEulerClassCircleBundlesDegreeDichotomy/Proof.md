# Circle bundles over Σ × T^{2k} with mixed Euler class: a degree dichotomy

Informal written proof. Not independently audited. Date 2026-12-07. No computation is used.

Manifolds are closed, oriented and connected. D(M,N) is the set of degrees of maps M → N. This note extends the
package **FiniteDegreeSetsIntoSurfaceTimesTorusCircleBundles** (cited below as [F]), which treats Euler classes
with no mixed term, and reuses its Lemmas 1–5 and its citation of Brooks–Goldman.

## 0. Setting and statement

Fix g ≥ 2, k ≥ 1, a closed hyperbolic surface Σ, and T = R^{2k}/Z^{2k} with coordinates x_1,…,x_{2k}. Let B = Σ × T.
By Künneth, every class e ∈ H²(B;Z) is

 e = m[Σ]^* + ω₀ + Σ_l b_l × x_l,

with m ∈ Z, ω₀ = ½ Σ_{j,l} C_{jl} x_j x_l (C an integral antisymmetric 2k × 2k matrix) and b_l ∈ H¹(Σ;Z).
Assume C is nondegenerate (ω₀^k ≠ 0) and put D = |det C|. Let N = N(e) be the principal circle bundle over B with
Euler class e. Define

 y = C^{-T} b ∈ H¹(Σ; (1/D)Z)^{2k},  w = ½ Σ_{j,l} C_{jl} ⟨y_j ∪ y_l, [Σ]⟩ ∈ Q,  m' = m − w.

**Identity.** e^{k+1}[B] = (k+1) · m' · ω₀^k[T]. So m' ≠ 0 ⟺ e^{k+1} ≠ 0. (Proof in §1.)

**Theorem.**
1. If e^{k+1} ≠ 0, then D(M, N) is finite for every closed oriented (2k+3)-manifold M.
2. If e^{k+1} = 0, then D(N, N) contains λ^{2k+2} for every integer λ ≡ 1 (mod D); in particular it is infinite.

So for nondegenerate ω₀ the top power of the Euler class decides the question completely. Part 1 with b = 0 is the
theorem of [F]; Part 2 shows the hypothesis cannot be dropped.

## 1. The real shear

Pick harmonic representatives: σ on Σ with ∫σ = 1 scaled hyperbolic area form, b_l and y_j harmonic 1-forms on Σ
with b = C^T y. Put ω₀ = ½ΣC_{jl}dx_j dx_l and write ω₀(v) for ½ΣC_{jl} v_j ∧ v_l when v is a vector of 1-forms.

**Lemma S.** As forms on B,
 mσ + ω₀ + Σ_l b_l ∧ dx_l = σ'' + ω₀(dx + y), where σ'' = mσ − ω₀(y).

*Proof.* Expand ω₀(dx + y) = ω₀(dx) + ½ΣC_{jl}(dx_j ∧ y_l + y_j ∧ dx_l) + ω₀(y). Since
dx_j ∧ y_l = −y_l ∧ dx_j and C is antisymmetric, the middle sum equals Σ_{j,l} C_{jl} y_j ∧ dx_l = Σ_l b_l ∧ dx_l. ∎

σ'' is a 2-form on Σ with ∫_Σ σ'' = m − w = m'. The form ω₀(dx + y) is, on the universal cover H² × R^{2k}, the
pull-back of ω₀ under the map (s, x) ↦ x + Ỹ(s), where dỸ = ỹ; so its (k+1)-st power is 0 pointwise. Also
σ'' ∧ σ'' = 0, and σ'' ∧ (any form with a y-factor) = 0 because it is then a ≥ 3-form from Σ. Hence
η^{k+1} = (k+1) σ'' ∧ ω₀^k pointwise, and ∫_B η^{k+1} = (k+1) m' ∫_T ω₀^k. This proves the Identity.

Write ω₀(y) = wσ + dν for a 1-form ν on Σ, so σ'' = m'σ − dν.

## 2. Part 1: finiteness when m' ≠ 0

Use the representation volume of [F, §1], with one change: the 2-form U is λ·D₁^*σ_H for a fixed real scalar λ
(here λ = m', with σ_H the lift of σ). For ρ̄ = (ρ₁, ρ₂), ρ₁ : π₁M → PSL₂R, ρ₂ ∈ H¹(M;R)^{2k}, equivariant D₁, D₂,

 U = λ D₁^*σ_H, W = D₂^*ω₀, Ω = U + W, vol_λ(ρ̄) = (1/(k+1)!) ∫_M α ∧ Ω^{k+1} (dα = Ω).

**Lemmas 1, 3, 4, 5 of [F] hold verbatim for vol_λ, λ ≠ 0.**
- Lemma 1 (well defined) and the variation formula (V) only use that ι_V(λσ_H + ω₀) ∧ (λσ_H + ω₀)^{k+1} is a
 (2k+3)-form on a (2k+2)-dimensional space.
- Lemma 3 (torus rigidity: vol_λ is constant in ρ₂ on each component of Y_c = {ρ₂ : [W] = −c}) only uses U fixed,
 W^{k+1} = 0 and ∂W ∧ W^k = 0.
- Lemma 4 (slicing) uses U ∧ U = 0, true for λU₁. On a slice Q, ∫_Q α ∧ U with dα = λU₁ equals
 λ² ∫_Q α₁ ∧ dα₁ with dα₁ = U₁, which is λ² times a Seifert volume.
- Lemma 5 then applies Brooks–Goldman exactly as in [F].

**Scaling.** For s > 0, vol_{s²λ}(ρ₁, sρ₂) = s^{2(k+2)} vol_λ(ρ₁, ρ₂): replacing D₂ by sD₂ multiplies W by s², so
Ω and α scale by s², and the integrand is homogeneous of degree k+2 in them.

**Lemma 2' (degree formula).** Let f : M → N, a = pr_Σ∘p∘f, A = pr_T∘p∘f, ρ₁ = hol∘a_*, and
ρ₂ = A_* + a^*y ∈ H¹(M; (1/D)Z)^{2k}. Then (ρ₁, ρ₂) satisfies [Ω] = 0 for λ = m', and
 deg f = vol_{m'}(ρ₁, ρ₂) / (m' c₀), c₀ = ∫_T ω₀^k / k!.

*Proof.*
- Take θ a connection form on N with dθ = p^*η, η the left side of Lemma S. Then f^*p^*η = dα₀ with α₀ = f^*θ,
 and (1/(k+1)!)∫_M α₀ ∧ (f^*p^*η)^{k+1} = deg f · (1/(k+1)!) ∫_B η^{k+1} = deg f · m' c₀ by §1.
- By Lemma S, f^*p^*η = a^*σ'' + W, where W = D₂^*ω₀ for the equivariant map D₂ = Ã + Ỹ∘ã, which is
 equivariant for ρ₂ = A_* + a^*y. And a^*σ'' = m' a^*σ − d(a^*ν) = U − d(a^*ν), with U = m' D₁^*σ_H.
- Remove the exact term along the path Ω_s = U − s·d(a^*ν) + W, s ∈ [0,1], with primitives α_s. Each U_s is
 pulled back from Σ, so U_s ∧ U_s = 0 and Ω_s^{k+1} = (k+1) U_s W^k. By (V) the derivative is a multiple of
 ∫ a^*ν ∧ U_s ∧ W^k, and a^*ν ∧ U_s = a^*(ν ∧ σ_s) = 0 (a 3-form from a surface). So the integral is the same at
 s = 0 and s = 1, i.e. it equals vol_{m'}(ρ₁, ρ₂). ∎

**Proof of Part 1.**
- Hom(π₁M, PSL₂R) has finitely many path components Π_1,…,Π_r; the Euler class e(ρ₁) is constant on each.
- For each j let c_j = m'·e(Π_j). Y_{c_j} ⊂ H¹(M;R)^{2k} is real algebraic, with finitely many components. In each
 component containing a point of H¹(M;(1/D)Z)^{2k}, fix one such point ρ₂^{(j,l)}; fix ρ₁^{(j)} ∈ Π_j.
- Given f, with ρ₁ ∈ Π_j and ρ₂ = A_* + a^*y in a component C_{j,l} (which then contains a (1/D)-integral point):
 vol_{m'}(ρ₁, ρ₂) = vol_{m'}(ρ₁, ρ₂^{(j,l)}) by Lemma 3
 = D^{-2(k+2)} vol_{D²m'}(ρ₁, Dρ₂^{(j,l)}) by scaling.
- Dρ₂^{(j,l)} is integral, so it is A'_* for a map A' : M → T. Lemma 5 (with λ = D²m') moves ρ₁ along Π_j:
 vol_{D²m'}(ρ₁, Dρ₂^{(j,l)}) = vol_{D²m'}(ρ₁^{(j)}, Dρ₂^{(j,l)}).
- So vol_{m'}(ρ̄_f) lies in a finite set independent of f, and by Lemma 2', so does deg f. ∎

## 3. Part 2: infinite self-degree set when m' = 0

Let λ ≡ 1 (mod D) and z = (λ − 1) y. Then z_j ∈ H¹(Σ;Z), since (λ−1)/D ∈ Z and Dy is integral. Realise z by a map
φ : Σ → T and define F : B → B, F(s, x) = (s, λx + φ(s)). deg F = λ^{2k}.

**Lemma P.** F^*e = λ² e if and only if m' = 0 (given λ ≠ ±1).

*Proof.* F^* fixes [Σ]^* and sends x_l to λx_l + z_l. Then
- ω₀ ↦ λ²ω₀ + λ Σ C_{jl} z_j × x_l + ω₀(z) (as in Lemma S);
- Σ b_l × x_l ↦ λ Σ b_l × x_l + Σ_l b_l ∪ z_l.
Mixed part: λ(C^T z + b) = λ(λ−1)b + λb = λ² b. ✓ Torus part: λ²ω₀. ✓ Σ-part:
m + ⟨ω₀(z) + Σ b_l z_l, [Σ]⟩ = m + (λ−1)² w + 2(λ−1) w = m + (λ² − 1) w, using ⟨Σ_l b_l z_l,[Σ]⟩ =
(λ−1)⟨Σ_{j,l} C_{jl} y_j y_l,[Σ]⟩ = 2(λ−1)w. This equals λ² m iff (λ² − 1)(m − w) = 0. ∎

When m' = 0: F^*N is the circle bundle with Euler class λ²e, which is N/μ_{λ²} (quotient by the order-λ² subgroup
of the fibre circle; H²(B;Z) is torsion-free, so the class determines the bundle). The composite
N → N/μ_{λ²} ≅ F^*N → N has degree λ² · λ^{2k} = λ^{2k+2}. ∎

## 4. Remarks

1. Lemma P shows the shear-and-scale maps, the natural source of large degrees, exist exactly in the degenerate case
 m' = 0. Part 1 shows nothing else produces large degrees in the nondegenerate case.
2. If m' = 0 and D(M,N) ∋ 1, then D(M,N) ⊇ 1·D(N,N) ∋ λ^{2k+2} > 1, so D(M,N) ≠ Z_{≤1}.
 In the case m' ≠ 0 it has finite degree sets from every source, so it is useless too. Hence: **no circle bundle
 over Σ × T^{2k} with nondegenerate torus part realises Z_{≤1} = {n ≤ 1} as a degree set D(M, N).**
3. Not covered: degenerate C (ω₀^k = 0, including the case that e has no torus part, where N is a product of an
 SL̃₂-manifold-like piece and a torus-like piece in a twisted way); bases Σ₁ × Σ₂ × T (then U ∧ U ≠ 0 and the
 slicing lemma breaks); hyperbolic bases of dimension ≥ 3.
