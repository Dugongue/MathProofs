# Inflexible chiral circle bundles over Σ × T^{2k}, and why circle-bundle sources cannot reach Z_{≤1}

Informal written proof. Not independently audited. Date 2026-12-07. No computation is used.

Manifolds are closed, oriented and connected. D(M,N) is the set of degrees of maps M → N.

## Context

Let N be aspherical and non-flat, of dimension ≥ 4. By the union lemma of the folder **DegreeSetUnionsOverAsphericalTargets** (its Theorem U and Proposition 6), the set Z_{≤1} is a degree set with target N iff two things hold:
- D(N,N) = {0,1} (N is *inflexible and chiral*);
- finitely many sources with degrees ≤ 1 cover the negative integers.

By the connected-sum lemma (Costoya–Muñoz–Viruel) and Hilbert–Waring for fourth powers, it would suffice to have one source M with {−d⁴ : d ∈ Z} ⊆ D(M,N) ⊆ Z_{≤0}.

This note does three things:
1. It gives a simple family of inflexible chiral aspherical targets in dimensions 7, 11, 15, ….
2. It proves that the natural sources for these targets, principal circle bundles, give only finite degree sets. For the chiral members these sets are sign-definite.
3. It records the analogous finiteness for nilmanifold sources into nilmanifolds with unipotent automorphism group.

The upshot is a precise statement of what a Z_{≤1} construction over these targets must avoid.

## Results

| | Statement | Status |
|---|---|---|
| **Theorem A** | For g ≥ 2 and k ≥ 0, let N_k be the principal circle bundle over B_k = Σ_g × T^{2k} with Euler class e = [Σ] + ω, ω = Σ_i x_{2i−1}x_{2i}. Then D(N_k, N_k) = {0, 1} for k even and {0, ±1} for k odd. So N_k is an aspherical, inflexible, chiral (2k+3)-manifold for k even; π₁ is not virtually abelian | PROVED |
| **Theorem B** | For every principal circle bundle M → Y over a closed oriented (2k+2)-manifold Y, with Euler class e_M, D(M, N_k) is **finite**. Every nonzero degree has the form d^{k+2}·E/(k+1)!, where E = ⟨e_M^{k+1},[Y]⟩ and d = (k+1)⟨u e_M^k,[Y]⟩/E for u in a finite set. For k even, all nonzero degrees have the sign of E | PROVED |
| **Proposition C** | If N is a nilmanifold whose rational Malcev Lie algebra has all automorphisms of determinant 1 (e.g. Dyer's), then D(M,N) ⊆ {0, c_M} for every nilmanifold M | PROVED |
| Corollary D | Over N_k (k even ≥ 2) and over such nilmanifolds, Z_{≤1} cannot be assembled from circle-bundle sources (resp. nilmanifold sources) by unions and connected sums | PROVED |
| Z_{≤1} | | OPEN |

Prior art. Neofytidis–Sun–Tian–Wang–Wang (arXiv 2505.16285, Math. Z. 2026) prove four results:
- nonzero-degree maps between circle bundles over aspherical bases with "SCF" fundamental group (finite-index subgroups centreless) are fibre-preserving up to homotopy;
- the degree formula D_FP = {k·deg f : f^#e₂ = k e₁};
- finiteness of D when the target base is hyperbolic with non-torsion Euler class;
- {0, k} examples in dimensions 4 and 5.

The base Σ × T^{2k} has a central Z^{2k}, so it is not SCF. Theorems A and B are a modest extension to this non-SCF base. The new ingredient is the *power identity* of §2, which replaces hyperbolicity of the base. For k = 0, Theorem A is the known 3-dimensional example (circle bundle over Σ with Euler number 1).

---

## 1. Fibre preservation

Write π = π₁N_k, a central extension 1 → ⟨t⟩ → π → π₁Σ × Z^{2k} → 1 classified by e.

**Lemma 1.** The centraliser in π of any finite-index subgroup K is contained in ⟨t⟩.

*Proof.* Let x centralise K, and write its image as (σ, v).
- σ centralises the finite-index image of K in π₁Σ, so σ = 1.
- Let (s, w) be the image of some element of K. The commutator of lifts of (1, v) and (s, w) is t^{⟨e, T⟩}, where T is the image of the torus Z² → π₁Σ × Z^{2k}, (i, j) ↦ (s^j, iv + jw). Its class is [s]⊗v + v∧w. Here [Σ] pairs to zero with H₁(Σ)⊗H₁(T^{2k}), and ω pairs to ω(v, w). So the commutator is t^{ω(v,w)}.
- The image of K in Z^{2k} has finite index, and ω is nondegenerate. If v ≠ 0, some w gives ω(v, w) ≠ 0, so x does not commute with that element. Hence v = 0. ∎

**Lemma 2 (structure of nonzero-degree maps).** Let q : M → Y be a principal circle bundle with fibre class t_M, and f : M → N_k a map of nonzero degree. Then:
- f_*(t_M) = t^d with d ≠ 0;
- there is ḡ : Y → B_k with ḡ^*e = d·e_M in H²(Y; Q);
- deg f = d·deg ḡ.

*Proof.* f_*(π₁M) has finite index (a nonzero-degree map into a closed aspherical manifold), and t_M is central. By Lemma 1, f_*(t_M) = t^d.

If d = 0, then f_* factors through π₁M/⟨t_M⟩ = π₁Y. Since N_k is aspherical, f is homotopic to a map that factors through q followed by a map Y → K(π₁Y, 1) → N_k. Then f_*[M] factors through H_{2k+3}(Y) = 0, so the degree is 0.

So d ≠ 0. The composite p∘f kills t_M on π₁, so it factors through π₁Y, giving ḡ : Y → B_k (B_k aspherical) with p∘f ≃ ḡ∘q. By homotopy lifting, f is homotopic to f′ with p∘f′ = ḡ∘q, a fibre-preserving map of fibre degree d. For such maps ḡ^*e = d·e_M and deg f′ = d·deg ḡ (Neofytidis–Sun–Tian–Wang–Wang, Theorem 1.3; directly: f′ is a fibrewise degree-d map of circle bundles over Y, which forces the Euler relation, and the degree is computed at a regular value). ∎

## 2. The power identity

Let ḡ = (a, A) : Y → Σ × T^{2k}, and put u := a^*[Σ] and w := A^*ω in H²(Y; Q). Then ḡ^*e = u + w, and:
- u² = a^*([Σ]²) = 0;
- w^{k+1} = A^*(ω^{k+1}) = 0, since ω^{k+1} has degree 2k+2 > dim T^{2k}.

Since u and w commute and u² = 0,

 (u + w)^{k+1} = w^{k+1} + (k+1) u w^k = (k+1) u w^k,  u (u + w)^k = u w^k.

With u + w = d·e_M this gives d^{k+1} e_M^{k+1} = (k+1) u w^k = (k+1) d^k u e_M^k. Hence, for d ≠ 0,

 (∗) d·⟨e_M^{k+1}, [Y]⟩ = (k+1)·⟨u e_M^k, [Y]⟩.

Also e^{k+1} = (k+1)[Σ]ω^k = (k+1)!·vol_{B_k}, because ω^k = k!·x₁⋯x_{2k}. So

 deg ḡ = ⟨ḡ^*e^{k+1}, [Y]⟩/(k+1)! = d^{k+1}E/(k+1)!,  deg f = d^{k+2}E/(k+1)!.

## 3. Proof of Theorem B

If E = 0, every degree is 0. Otherwise (∗) determines d from the number ⟨u e_M^k, [Y]⟩ = ⟨u, x⟩, where x := e_M^k ∩ [Y] ∈ H₂(Y; Z) is fixed by the source.

Represent x by a map h : S → Y from a closed oriented surface of genus γ. Then ⟨u, x⟩ = deg(a∘h : S → Σ_g). By Kneser's inequality, |deg(a∘h)|·(2g − 2) ≤ max(2γ − 2, 0). So ⟨u, x⟩ ranges over a finite set, and therefore d and deg f range over finite sets. For k even, d^{k+2} > 0, so every nonzero degree has the sign of E. ∎

## 4. Proof of Theorem A

Take Y = B_k and e_M = e, so E = (k+1)!. Let a = pr_Σ∘ḡ.

The homomorphism a_* : π₁Σ × Z^{2k} → π₁Σ kills Z^{2k}. Otherwise the image of π₁Σ would lie in the centraliser of a nontrivial element, which is cyclic, so the whole image would be cyclic. Then u = 0, and (∗) would give d = 0, contradicting Lemma 2.

So a ≃ a₀∘pr with a₀ : Σ → Σ, and u = κ[Σ] with κ = deg a₀ ∈ {−1, 0, 1} by Kneser. Then ⟨u e^k, [B_k]⟩ = κ⟨[Σ]ω^k, [B_k]⟩ = κ·k!, and (∗) gives d = κ = ±1. The degree is d^{k+2}: this is 1 for k even, and ±1 for k odd.

Realisation:
- 1 is realised by the identity.
- For k odd, −1 is realised as follows. Take a₀ an orientation-reversing diffeomorphism of Σ and A an anti-symplectic linear map of T^{2k} (A^*ω = −ω). Then ḡ = a₀ × A satisfies ḡ^*e = −e, so it lifts to a fibre-preserving map of fibre degree −1 and degree (−1)^{k+2} = −1.

N_k is aspherical (a principal circle bundle over an aspherical manifold). π₁N_k maps onto π₁Σ, so it is not virtually abelian. ∎

## 5. Proposition C (nilmanifold sources)

Let f : M → N be a map of nonzero degree between nilmanifolds of equal dimension. Its π₁-image has finite index, so the induced map of rational Malcev Lie algebras h → g is surjective, hence an isomorphism. The degree is the determinant of this isomorphism in lattice-adapted bases. Any two isomorphisms h → g differ by an automorphism of g, which has determinant 1 by hypothesis. So all nonzero degrees are equal. ∎

## 6. Corollary D and what remains

Unions and connected sums of finitely many finite sets are finite. So over N_k (k even ≥ 2; dimension ≥ 7, so the union lemma applies), circle-bundle sources produce only finite degree sets, and Z_{≤1} is not reached. The same holds for nilmanifold sources into Dyer-type nilmanifolds. Any construction of Z_{≤1} over these targets needs a source M with a map f whose π₁ has no central fibre structure compatible with f.

For N_k, a general map f is described by g = p∘f with g^*e = 0. Its degree is the Hopf-type invariant (1/(k+1)!)∫ α ∧ (dα)^{k+1} with dα = −g^*η. Whether this can be unbounded below and bounded above by 1 on a single source is the open question. We found no example. In every source tried (products Σ × W, bundles, free-nilpotent constructions) the constraint g^*e = 0 pins the free parameters.

**Open.** Z_{≤1}. Is D(M, N_k) finite for every M? A positive answer would exclude N_k entirely.
