# Second sections of nodal elliptic surfaces

Written proof, not independently audited.

This note answers, for generic (nodal) Weierstrass elliptic surfaces over P¹, a question left open in `SectionsOfCurveFamiliesWithInfiniteMonodromy` for the fibre type (1, 1) (once-punctured tori): does a Weierstrass elliptic surface over P¹ have a continuous section disjoint from its zero section? Equivalently: does the family of punctured elliptic curves E_t ∖ {O_t} over P¹ have a continuous section? The monodromy is infinite (it surjects onto SL₂(Z)), so the finite-monodromy methods of the earlier folders do not apply.

## 0. Setting

Fix N ≥ 1 and L = O_{P¹}(N). *Weierstrass data* of degree N are a ∈ H⁰(O(4N)) and b ∈ H⁰(O(6N)), i.e. binary forms in (t₀ : t₁) of degrees 4N and 6N. Put Δ := 4a³ + 27b² ∈ H⁰(O(12N)). The Weierstrass surface is

  W = W_{a,b} := {y²z = x³ + a·xz² + b·z³} ⊂ P(O ⊕ L² ⊕ L³),  π: W → P¹,

and its zero section is O = {(x : y : z) = (0 : 1 : 0)}. In the affine chart z = 1 the fibre over t is the cubic y² = x³ + a(t)x + b(t). O lies in the chart z = 0 and meets every fibre in a smooth point.

Call (a, b) *nodal* if Δ has 12N simple zeros on P¹. Then at a zero of Δ not both a and b vanish (if a(t) = b(t) = 0 then Δ vanishes to order ≥ 2 at t). So every singular fibre is a nodal cubic (Kodaira type I₁). The surface W is smooth, and π is a Lefschetz fibration: near each node it is a holomorphic Morse function in local coordinates. Generic data are nodal (Lemma 2).

## 1. An explicit nodal surface with a second holomorphic section

**Lemma 1.** For every N ≥ 1 the data

  a = −3·t₀^{4N},  b = (t₁^{3N} − t₀^{3N})²

are nodal, and P := {(x, y, z) = (0, t₁^{3N} − t₀^{3N}, 1)} is a holomorphic section of W_{a,b} disjoint from O.

*Proof.* *Section.* With x = 0, the equation reads y² = b, and y = t₁^{3N} − t₀^{3N} ∈ H⁰(O(3N)) = H⁰(L³) satisfies it. P lies in the chart z = 1, so P ∩ O = ∅.

*Nodal.* Δ = −108·t₀^{12N} + 27·(t₁^{3N} − t₀^{3N})⁴.
- At t₀ = 0, Δ = 27·t₁^{12N} ≠ 0, so the fibre over ∞ is smooth.
- In the affine coordinate t = t₁/t₀, Δ/27 = (t^{3N} − 1)⁴ − 4, of degree exactly 12N. Its zeros satisfy t^{3N} − 1 = v with v⁴ = 4, i.e. v ∈ {√2, −√2, i√2, −i√2}.
- These four values of 1 + v are distinct and non-zero. Each gives 3N distinct roots t of t^{3N} = 1 + v, and roots for different v are distinct (their 3N-th powers differ).
- So Δ has 12N distinct zeros, all simple. ∎

(For N = 1 this is a rational elliptic surface with twelve I₁ fibres; the section P has P·O = 0, as do the 240 minimal sections of a generic rational elliptic surface.)

## 2. All nodal surfaces of degree N are isotopic, with their zero sections

**Lemma 2.** The set U_N ⊂ H⁰(O(4N)) × H⁰(O(6N)) ≅ C^{10N+2} of nodal data is the complement of a proper complex algebraic hypersurface. In particular it is connected, open and dense.

*Proof.* (a, b) is nodal iff the binary form Δ(a, b) of degree 12N has non-zero discriminant. That discriminant is a polynomial in the coefficients of a and b, and it is not identically zero by Lemma 1. The complement of a proper complex hypersurface in C^M is connected (it is the complement of a real codimension-2 subset of a connected manifold). ∎

**Lemma 3 (isotopy with section).** For u₀, u₁ ∈ U_N there are diffeomorphisms Ψ: W_{u₀} → W_{u₁} and ψ: P¹ → P¹ with π ∘ Ψ = ψ ∘ π and Ψ(O_{u₀}) = O_{u₁}.

*Proof.* Join u₀ to u₁ by a smooth path u(s), s ∈ [0, 1], in U_N (Lemma 2). Over [0, 1] × P¹ we have the smooth family 𝒲 = ⋃_s W_{u(s)} with projection Π(w) = (s, π(w)) and the smooth submanifold 𝒪 = ⋃_s O_{u(s)}.
1. The critical values Z(s) ⊂ P¹ of π_{u(s)} are 12N distinct points, depending smoothly on s (simple roots of Δ). By isotopy extension there is a smooth family of diffeomorphisms ψ_s of P¹ with ψ₀ = id and ψ_s(Z(0)) = Z(s). Pulling back by (s, t) ↦ (s, ψ_s(t)) we may assume Z(s) = Z is constant.
2. Near each critical point, the holomorphic Morse lemma with parameters gives coordinates in which the family is (s, (ξ, η)) ↦ (s, ξ² + η²), independent of s. Away from the critical points, Π is a submersion onto [0, 1] × P¹.
3. Choose a vector field V on 𝒲 lifting ∂/∂s (Π_*V = ∂/∂s) that is the coordinate field ∂/∂s in the Morse charts and is tangent to 𝒪 along 𝒪. This is possible because 𝒪 is a smooth section of Π, disjoint from the critical points: lift ∂/∂s along 𝒪 tangentially, then extend by a partition of unity over the Morse charts and a submersion region. The flow of V for time 1 is a diffeomorphism Ψ′: W_{u₀} → W_{u₁} commuting with the projections to P¹ (after the pull-back of step 1) and preserving the zero sections.
4. Undo the pull-back: Ψ := Ψ′ and ψ := ψ₁.

This is the standard deformation invariance of Lefschetz fibrations (Gompf–Stipsicz, *4-Manifolds and Kirby Calculus*, §8.2), carried out with a connection tangent to the zero section. ∎

## 3. Main theorem

**Theorem 1.** Every nodal Weierstrass elliptic surface π: W → P¹ (any N ≥ 1) has a C^∞ section σ: P¹ → W with σ(P¹) ∩ O = ∅. Equivalently, the family of once-punctured fibres W ∖ O → P¹ has a continuous section.

*Proof.* Let u₀ be the data of Lemma 1 and u₁ the given data. Take Ψ, ψ from Lemma 3 and put σ(t) := Ψ(P(ψ⁻¹(t))). Then π(σ(t)) = ψ(π(P(ψ⁻¹(t)))) = t, so σ is a section. σ is C^∞, and σ(t) ∈ O would give P(ψ⁻¹(t)) ∈ Ψ⁻¹(O_{u₁}) = O_{u₀}, contradicting Lemma 1. ∎

In the affine chart, σ is a pair of continuous (indeed smooth) sections x ∈ Γ(L²), y ∈ Γ(L³) with y² = x³ + ax + b everywhere on P¹.

## 4. What such a section looks like

**Proposition 2 (homology class).** Let W be nodal of degree N, F the fibre class and S the class of a smooth section σ disjoint from O. Then

  S = O + N·F + v,  v ∈ ⟨O, F⟩^⊥ ⊂ H₂(W; Z),  v² = −2N.

In particular v ≠ 0: σ is not homologous to any section of the form O + kF.

*Proof.*
- *σ avoids the nodes.* A smooth section σ satisfies dπ ∘ dσ = id, so it cannot pass through a critical point of π.
- *Self-intersection.* On the smooth locus of π, the relative tangent bundle is T_{W/P¹} = ω_{W/P¹}^{−1} = π^*L^{−1} (for Weierstrass fibrations ω_{W/P¹} ≅ π^*L). The normal bundle of σ(P¹) is σ^*T_{W/P¹} ≅ L^{−1}, so S² = −N. Likewise O² = −N.
- *Decomposition.* ⟨O, F⟩ is unimodular (F² = 0, F·O = 1, O² = −N), so H₂ = ⟨O, F⟩ ⊕ ⟨O, F⟩^⊥. Write S = αO + kF + v. Then S·F = 1 gives α = 1, and S·O = 0 gives −N + k = 0, so k = N. Finally S² = −N + 2N + v² = −N gives v² = −2N. ∎

(The lattice ⟨O, F⟩^⊥ is even and unimodular of signature (2N − 2, 10N − 2) for N ≥ 2, and is −E₈ for N = 1. It contains vectors of square −2N, so Proposition 2 is consistent with Theorem 1.)

**Corollary 3 (the section is necessarily non-holomorphic for generic W, N ≥ 2).** For N ≥ 2 the Mordell–Weil group of a very general Weierstrass surface of degree N is trivial (D. Cox, Noether–Lefschetz-type result for regular elliptic surfaces with section, Amer. J. Math. 112 (1990); cited from memory, see §7). So O is its only holomorphic section, while Theorem 1 gives smooth sections disjoint from O.

**Corollary 4 (obstructions vanish).** For nodal Weierstrass surfaces, the meridian / point-pushing obstruction μ of `SectionsOfCurveFamiliesWithInfiniteMonodromy` (Thm 3), computed for the punctured fibration W ∖ O → P¹, is trivial. Equivalently, the standard monodromy factorization (t_a t_b)^{6N} = t_δ^N in the mapping class group of the torus with one boundary component lifts to the torus with one boundary component and one marked point.

*Proof.* A section exists (Theorem 1), and μ = 1 is necessary. The lift statement is the usual translation of a section disjoint from O into a marked point fixed by the monodromy, up to Hurwitz moves. ∎

## 5. Scope and open cases

- Degenerate Weierstrass surfaces (some fibre of type II, or a = b = 0 at a point with higher-order vanishing of Δ, giving a singular total space) are not covered: a section of a nearby nodal surface need not converge. If such a surface has a holomorphic integral section (polynomial x, y of degrees ≤ 2N, 3N), it trivially has a disjoint section. Example: II* rational surfaces have trivial Mordell–Weil group, so that does not settle them.
- Sufficiency of μ = 1 in general, and decidability for general relative-dimension-one families with infinite monodromy, remain open. Theorem 1 is an existence result for one natural class, not a decision procedure.

## 6. References

- K. Kodaira, On compact analytic surfaces II, III (singular fibres).
- R. Miranda, *The Basic Theory of Elliptic Surfaces* (Weierstrass models, ω ≅ π^*L, nodal data).
- R. Gompf, A. Stipsicz, *4-Manifolds and Kirby Calculus*, Ch. 3 and 8 (Lefschetz fibrations, E(N), deformation invariance).
- D. Cox, Amer. J. Math. 112 (1990) (generic Mordell–Weil group trivial for p_g ≥ 1).
- R. İ. Baykur, N. Hamada, arXiv:2610.01776 (point-pushing obstruction to sections).
- Same repository: `SectionsOfCurveFamiliesWithInfiniteMonodromy`, `SectionsWithFiniteMonodromyOverCurves`.

## 7. Weakest steps

1. Lemma 3 is a standard argument written as a sketch (parametric Morse lemma plus a connection tangent to 𝒪).
2. The citation for the triviality of the generic Mordell–Weil group (Corollary 3) is from memory of the literature, not rechecked. Theorem 1 does not depend on it.
3. Corollary 4's "equivalently" is the standard dictionary between sections and lifts of monodromy factorizations; only the first sentence is used elsewhere.
