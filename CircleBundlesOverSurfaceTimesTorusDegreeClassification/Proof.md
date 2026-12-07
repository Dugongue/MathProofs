# Circle bundles over Σ × T^{2k}: which ones have finite degree sets

Informal written proof. Not independently audited. Date 2026-12-07. No computation is used.

Manifolds are closed, oriented, connected. D(M, N) is the set of degrees of maps M → N. This note completes the
analysis of the packages **FiniteDegreeSetsIntoSurfaceTimesTorusCircleBundles** ([F]) and
**MixedEulerClassCircleBundlesDegreeDichotomy** ([X]), which treat Euler classes whose torus part is nondegenerate.
We treat the degenerate torus part, and we record what the same construction gives over S × T^{2k} for an arbitrary
base S (in particular S = Σ₁ × Σ₂).

## 0. Setting

Let S be a closed oriented manifold, T = R^{2k}/Z^{2k}, B = S × T, x_1, …, x_{2k} ∈ H¹(T; Z) the coordinate classes.
H*(T; Z) is free, so Künneth gives

 H²(B; Z) = H²(S; Z) ⊕ (H¹(S; Z) ⊗ H¹(T; Z)) ⊕ H²(T; Z),
 e = e_S + Σ_l b_l × x_l + ω₀,  ω₀ = ½ Σ_{j,l} C_{jl} x_j x_l,

with e_S ∈ H²(S; Z), b_l ∈ H¹(S; Z), C an integral antisymmetric matrix. N = N(e) is a circle bundle over B with
Euler class e (when H²(S;Z) has torsion, fix any such bundle; the constructions below only use e).

**Normal form.** An integral alternating form has a basis of Z^{2k} in which C = d₁J ⊕ … ⊕ d_rJ ⊕ 0_{2k−2r}
(J = [[0,1],[−1,0]], d_i ≥ 1). A change of basis of Z^{2k} is induced by a diffeomorphism of T, so we may assume
C has this form. Write x = (x′, x″) with x′ ∈ H¹ of the first 2r coordinates and x″ of the last n″ := 2k − 2r;
correspondingly b = (b′, b″), C′ = d₁J ⊕ … ⊕ d_rJ (nondegenerate, D := det C′), and ω₀ involves only x′.
The torus part is *nondegenerate* iff r = k (iff ω₀^k ≠ 0).

Put y′ := C′^{-T} b′ ∈ H¹(S; (1/D)Z)^{2r} and W := ½ Σ_{j,l} C′_{jl} y′_j ∪ y′_l ∈ H²(S; Q) (W := 0 if r = 0),
and for the x″-part let

 I(b″) := { Σ_l b″_l ∪ z_l : z ∈ H¹(S; Z)^{n″} } ⊆ H²(S; Z).

## 1. Shear-and-scale maps over an arbitrary base

For integers λ, μ and z′ ∈ H¹(S; Z)^{2r}, z″ ∈ H¹(S; Z)^{n″}, realise (z′, z″) by a map φ = (φ′, φ″) : S → T
(T is a K(Z^{2k}, 1)) and set

 F(s, x′, x″) := (s, λx′ + φ′(s), μx″ + φ″(s)),  deg F = λ^{2r} μ^{n″}.

**Lemma 1.** With z′ = (λ − 1) y′ (integral when λ ≡ 1 mod D),

 F^*e = [ e_S + (λ² − 1) W + Σ_l b″_l ∪ z″_l ] + λ² Σ_l b′_l × x′_l + μ Σ_l b″_l × x″_l + λ² ω₀.

*Proof.* F^* fixes H*(S) and sends x′_l ↦ λx′_l + z′_l, x″_l ↦ μx″_l + z″_l. Exactly as in [X, Lemma P]:
F^*ω₀ = λ²ω₀ + λ Σ C′_{jl} z′_j × x′_l + ω₀(z′), F^*(Σ b′_l × x′_l) = λ Σ b′_l × x′_l + Σ b′_l ∪ z′_l, and with
z′ = (λ−1)y′, b′ = C′^T y′ the x′-mixed part is λ(λ − 1)b′ + λb′ = λ²b′, while the S-part from x′ is
ω₀(z′) + Σ b′_l ∪ z′_l = (λ − 1)² W + 2(λ − 1) W = (λ² − 1) W. The x″ terms contribute
μ Σ b″_l × x″_l + Σ b″_l ∪ z″_l and no ω₀ term (x″ spans the kernel of C). ∎

**Lemma 2 (lifting).** If F^*e = κ e with κ ≥ 1, then N has a self-map of degree κ · deg F.

*Proof.* F^*N has Euler class κe, as does N/μ_κ (quotient by the order-κ subgroup of the structure circle).
Assume first H²(S; Z) torsion-free, so that H²(B; Z) is torsion-free and circle bundles are determined by the
Euler class: F^*N ≅ N/μ_κ. The composite N → N/μ_κ ≅ F^*N → N has degree κ · deg F. (With torsion, replace "≅" by
the statement for the bundle N(κe) chosen as F^*N; we only use torsion-free S below.) ∎

**Theorem 1 (self-maps over any base S with H²(S;Z) torsion-free).** N has self-maps of arbitrarily large positive
degree in each of the following cases:
 (a) r < k and b″ = 0;
 (b) r < k, b″ ≠ 0, and e_S − W ∈ Q · I(b″) (in H²(S; Q));
 (c) r = k and e_S = W (the case m′ = 0 of [X]).

*Proof.* (a) Take λ = 1, z′ = 0, z″ = 0, μ ≥ 2: by Lemma 1, F^*e = e (b″ = 0), κ = 1, degree μ^{n″}.
(b) Suppose first r ≥ 1. Take μ = λ², κ = λ². We need Σ b″_l ∪ z″_l = (λ² − 1)(e_S − W).
Since e_S − W ∈ Q·I(b″) and I(b″) is a subgroup, there is an
integer P ≥ 1 with P(e_S − W) ∈ I(b″). Take λ ≡ 1 (mod PD); then P | λ² − 1, so (λ² − 1)(e_S − W) ∈ I(b″), and
z″ can be chosen. Degree λ² · λ^{2r} · λ^{2n″}. If r = 0 (C = 0, W = 0) take λ = 1, μ = κ ≡ 1 (mod P): the
S-equation is e_S + Σ b″_l ∪ z″_l = μ e_S, solvable as before; degree μ · μ^{2k}.
(c) [X, Part 2]. ∎

## 2. The surface base: complete classification

Now S = Σ, a closed hyperbolic surface: H²(Σ; Z) = Z, e_S = m[Σ]^*, W = w[Σ]^*, m′ = m − w as in [X].

**Lemma 3.** If b″ ≠ 0 then I(b″) = cZ with c ≥ 1 the gcd of the coordinates of the b″_l. Hence e_S − W ∈ Q·I(b″).

*Proof.* The cup-product pairing H¹(Σ; Z) × H¹(Σ; Z) → Z is unimodular. If b″_l = c_l v_l with v_l primitive, then
⟨v_l ∪ z, [Σ]⟩ takes every integer value as z varies, so the image of z ↦ b″_l ∪ z is c_l Z; summing over l gives
gcd(c_l) Z ≠ 0, a finite-index subgroup of H²(Σ; Z) = Z, so it spans H²(Σ; Q). ∎

**Theorem 2.** Let N be a circle bundle over Σ × T^{2k} (k ≥ 1), Euler class e as above.
 (i) If ω₀^k ≠ 0 and m′ ≠ 0 (equivalently ω₀^k ≠ 0 and e^{k+1} ≠ 0), then D(M, N) is finite for every closed
 oriented (2k+3)-manifold M. [X, Part 1; uses Brooks–Goldman as in [F].]
 (ii) Otherwise N has self-maps of arbitrarily large positive degree; in particular D(N, N) is infinite.

*Proof.* (i) is [X]. (ii): if r = k then m′ = 0, Theorem 1(c). If r < k: b″ = 0 is Theorem 1(a); b″ ≠ 0 is
Theorem 1(b) with Lemma 3. ∎

**Remark (the top power is the wrong invariant in the degenerate case).** For k = 1, C = 0, e = b₁ × x₁ + b₂ × x₂
with ⟨b₁ ∪ b₂, [Σ]⟩ ≠ 0, one has e² = 2 (b₁ ∪ b₂) × (x₁x₂) ≠ 0, yet F(s, x) = (s, μx) satisfies F^*e = μe and
gives self-maps of degree μ³. So "e^{k+1} ≠ 0 ⇒ finite" ([X] for nondegenerate ω₀) fails without the
nondegeneracy assumption; the correct criterion is the pair (ω₀^k ≠ 0, e^{k+1} ≠ 0).

## 3. Consequence for Z_{≤1}

**Lemma 4.** If D(M, N) = Z_{≤1} = {n ∈ Z : n ≤ 1}, then D(N, N) ⊆ {0, 1}.

*Proof.* D(M, N) · D(N, N) ⊆ D(M, N) (composition). If d ∈ D(N, N) with d ≥ 2, then 1 · d ∉ Z_{≤1}. If d ≤ −1,
then (−1) · d ≥ 1 and (−2) · d ≥ 2; the latter is not in Z_{≤1}. ∎

**Corollary 3.** No circle bundle over Σ × T^{2k} (k ≥ 1, any Euler class) realises Z_{≤1} as a degree set D(M, N).

*Proof.* Case (i) of Theorem 2: D(M, N) is finite. Case (ii): D(N, N) contains degrees ≥ 2; Lemma 4. ∎

This removes the whole family of circle bundles over hyperbolic surface × torus as candidate targets for Z_{≤1}; [F]
and [X] had removed the nondegenerate torus part only.

## 4. Products of two surfaces

S = Σ₁ × Σ₂ (both hyperbolic): H²(S; Z) = Z[Σ₁]^* ⊕ Z[Σ₂]^* ⊕ H¹(Σ₁) ⊗ H¹(Σ₂), torsion-free. Theorem 1 applies:

**Corollary 4.** A circle bundle over Σ₁ × Σ₂ × T^{2k} has self-maps of arbitrarily large degree, hence is not a
Z_{≤1} target, if r < k and b″ = 0; or r < k and e_S − W ∈ Q·I(b″); or r = k and e_S = W. In particular this holds
whenever the torus part is degenerate and Q·I(b″) = H²(S; Q). Unlike Lemma 3, this is not automatic for b″ ≠ 0:
I(b″) can have rank smaller than dim H²(S; Q) = 2 + 4g₁g₂ (for instance, with a single nonzero b″_1 ∈ H¹(Σ₁),
I(b″) misses [Σ₂]^* entirely, since b″_1 ∪ z has no [Σ₂]^* component).

The finiteness half is open over Σ₁ × Σ₂ × T^{2k}: the representation-volume argument of [F] uses U ∧ U = 0 for the
2-form U pulled back from the surface, which fails for Σ₁ × Σ₂ (two independent area forms), so the slicing lemma
breaks.

## 5. Open questions

1. Finiteness of D(M, N) for circle bundles over Σ₁ × Σ₂ × T^{2k} outside Theorem 1, and for k = 0 (circle bundles
 over Σ₁ × Σ₂ with mixed Euler class in H¹ ⊗ H¹).
2. Is the converse of Theorem 1 true over any base S whose self-maps have bounded degree (no large self-maps except
 shear-and-scale)?
3. Z_{≤1} remains open as a mapping degree set; by Lemma 4 a target must have D(N, N) ⊆ {0, 1} (no self-maps of
 degree ≥ 2 or ≤ −1) while D(M, N) is unbounded below.

## 6. Weakest steps

1. Theorem 2(i) is quoted from [X], which depends on Brooks–Goldman (Seifert volume rigidity) as in [F].
2. Lemma 2 needs H²(B; Z) torsion-free (true for Σ × T and Σ₁ × Σ₂ × T).

## 7. References

- R. Brooks, W. Goldman, Volumes in Seifert space, Duke Math. J. 51 (1984).
- C. Neofytidis, H. Sun, Y. Tian, S. Wang, Z. Wang, related work on degrees of maps between circle bundles
 (arXiv:2505.16285) and self-maps of circle bundles over hyperbolic-group bases (Algebr. Geom. Topol. 23 (2023)).
- Normal form of integral alternating forms (Frobenius); Künneth formula.
- Earlier packages of this repository: `FiniteDegreeSetsIntoSurfaceTimesTorusCircleBundles`,
 `MixedEulerClassCircleBundlesDegreeDichotomy`, `DegreeSetUnionsOverAsphericalTargets`.
