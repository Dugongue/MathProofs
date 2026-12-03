# Simply connected manifolds with boundary at m = 2c+1

Setting:
- N is a compact, simply connected, smooth (2c+1)-manifold.
- Its boundary components are ∂_0, …, ∂_s.
- c is even, and the target is R^{3c+1}.

**Status.**
- **Decidable** with at most two boundary components (proved).
- **In general**, equivalent to a constrained class of quadratic systems. Their decidability is open.

## 1. The equations live on the boundary (proved)

By Lefschetz duality, H^{2c}(N; Q) ≅ H_1(N, ∂N; Q), which has rank s. Since H_{2c}(N, ∂N) ≅ H^1(N) = 0, the group H_{2c}(N) is spanned by the classes [∂_j], subject to the single relation Σ[∂_j] = 0.

The algorithm of the base theorem, §5, applies to any finite simply connected complex. It gives:

> N immerses in R^{3c+1} ⟺ finitely many coset and finite-obstruction tests pass, and there is u in a computable coset of Λ·H^c(N) with
> Q_{∂_j}(u|_{∂_j}) = p_{c/2}(ν_N)[∂_j] for j = 1, …, s.

Here Q_{∂_j} is the intersection form of ∂_j.

**Corollary.**
- **s = 0 (connected boundary):** there is no quadratic condition.
- **s = 1 (two boundary components):** there is one inhomogeneous integral quadratic equation, decided by Grunewald–Segal.

So immersibility is decidable when N has at most two boundary components.

## 2. The Lagrangian constraint (proved)

The image L of H^c(N; Q) in ⊕_j H^c(∂_j; Q) is a Lagrangian for ⊕_j Q_{∂_j}. Let B_j be the form Q_{∂_j} pulled back to L, modulo the common radical, and write r for its rank. Then:

Σ_{j=0}^{s} rk B_j = 2r,  and  Σ_j B_j = 0.

Rationally, every family of forms with these two properties arises in this way.

**Consequences.**
- An arbitrary Diophantine system gives only an isotropic subspace. Completing it to a Lagrangian adds free variables to the equations. These are the surviving meridians noted in [FurtherCases.md](FurtherCases.md) §2. They are forced by Poincaré–Lefschetz duality, not by a defect of the construction.
- **Monomial systems.** For x_{a_j}x_{b_j} = b_j on a connected graph G, the constraint holds only when G is a star. Star systems are trivially decidable.

## 3. Realisation tools (plausible)

**Lagrangians by surgery (c ≥ 4).**
1. Join the collars ∂_j × I by 1-handles.
2. Do surgery on framed c-spheres representing an integral Lagrangian basis in #_j ∂_j.
3. Absorb the resulting homotopy sphere into one boundary component.

**Right-hand sides without extra Euler variables (c ≡ 2 mod 4, c ≥ 6).**
- HP^{c/2} has H^c = 0, signature 0, and nonzero normal Pontryagin number; it is 24 for HP³.
- So summands ±HP^{c/2} shift a right-hand side without adding variables.
- E8-type anchors would turn equations into inequalities.

**Open question.** Are Lagrangian-type systems decidable? These are systems B_j(x) = b_j with Σ_{j=0}^{s} rk B_j = 2·#variables and B_0 = −ΣB_j. If they are undecidable for some s, the tools above would make this case c.e.-complete for c ≡ 2 mod 4, c ≥ 6, modulo cosets.

## For review
- Integral versus rational Lagrangians.
- The exotic-sphere absorption step.
- Anchors for c ≡ 0 mod 4.
