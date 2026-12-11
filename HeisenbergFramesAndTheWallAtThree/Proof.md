# Heisenberg frames and the wall at three — proofs

Status: informal, not independently audited.

Frame schemes, dart degree, faithful G-realisation, FRAME_G^{≤d}, the fundamental-group lemma (Lemma 1.1) and the degree-3 universality theorem (Theorem 2.1) are those of the companion package FrameSchemesAndTheExistentialTheoryOfAGroup. Throughout, K is an infinite field with char K ≠ 2, unless stated otherwise.

## 0. The Heisenberg group

H = H₃(K) is the set K³ with the product

  (α, β, z)(α′, β′, z′) = (α + α′, β + β′, z + z′ + αβ′).

Facts:
- The centre is Z(H) = {(0, 0, z)}.
- The map x ↦ x̄ = (α, β) is a homomorphism onto K² with kernel Z(H).
- Commutators are central: [x, y] = (0, 0, ω(x̄, ȳ)), where ω((α,β),(α′,β′)) = αβ′ − βα′ is the standard symplectic form.
- For g ∉ Z(H), the centraliser is C(g) = {x : ω(x̄, ḡ) = 0} = {x : x̄ ∈ Kḡ}.
- If [g, h] ≠ 1, then ḡ and h̄ are linearly independent, so C(g) ∩ C(h) = Z(H).

## 1. Degree 3 carries the field

**Theorem 1.1.** For every infinite field K of any characteristic, conj-Th_∃⁰(H₃(K)) and Th_∃⁰(K) are polynomial-time many-one equivalent, uniformly in K. Hence, by Theorem 2.1 of the companion package, FRAME_{H₃(K)}^{≤3} ≡ Th_∃⁰(K).

*Upper bound.* Replace each group variable by three field variables. The group law is polynomial over ℤ, so equations and inequations in H become polynomial equations and inequations over ℤ. An inequation between triples, (a₁, a₂, a₃) ≠ (b₁, b₂, b₃), is equivalent to ∃w̄ Σ_i w_i(a_i − b_i) = 1. ∎

*Lower bound.*

Step 1 (systems). Th_∃⁰(K) reduces to the solvability of finite systems of equations x + y = z, xy = z, x = 1 over K.
- Put the formula in negation normal form.
- Replace f ≠ 0 by ∃y (fy = 1).
- Replace a disjunction S₁ ∨ S₂ of systems by ∃b (b² = b ∧ ⋀_{f∈S₁} bf = 0 ∧ ⋀_{g∈S₂} (1 − b)g = 0). The auxiliary variables of S₁ and S₂ are kept apart.
- Flatten polynomials into the three atom shapes. Integer constants are built from 1 by doubling and addition, so the size stays polynomial.

Step 2 (interpretation). Given such a system S in variables X, Y, …, write the conjunctive sentence Ψ_S over H with variables g, h, u, and x_X, y_X for every ring variable X:
1. uu = u (so u = 1), and [g, h] ≠ u;
2. [x_X, g] = u and [y_X, h] = u for every X (so x_X ∈ C(g) and y_X ∈ C(h));
3. [x_X, h] = [g, y_X] for every X (transfer);
4. for each atom X + Y = W: the element c = x_X x_Y x_W⁻¹ satisfies [c, g] = u and [c, h] = u;
5. for each atom XY = W: [x_X, y_Y] = [x_W, h];
6. for each atom X = 1: the element c = x_X g⁻¹ satisfies [c, g] = u and [c, h] = u.

Each commutator and product is flattened as in the companion package §0. Ψ_S has size O(|S|).

*Soundness.* Let Ψ_S hold.
- By 1, ω₀ := ω(ḡ, h̄) ≠ 0.
- By 2, x̄_X = t_X ḡ and ȳ_X = s_X h̄ for unique t_X, s_X ∈ K.
- By 3, the central coordinates satisfy ω(x̄_X, h̄) = ω(ḡ, ȳ_X), i.e. t_X ω₀ = s_X ω₀. So s_X = t_X.
- By 4, c ∈ C(g) ∩ C(h) = Z(H), so c̄ = 0, i.e. t_X + t_Y = t_W.
- By 5, t_X s_Y ω₀ = t_W ω₀, so t_X t_Y = t_W.
- By 6, t_X = 1.

So (t_X) solves S in K.

*Completeness.* Let (t_X) solve S. Put
- g = (1, 0, 0), h = (0, 1, 0), u = 1;
- x_X = (t_X, 0, 0), y_X = (0, t_X, 0).

Then ω₀ = 1 and every clause holds. ∎

**Remarks.**
- The proof is Mal'cev's interpretation of the coordinate ring in a nilpotent group, made existential. Here the commutator is the ring multiplication.
- Undecidability of systems of equations in the integral Heisenberg group, by interpreting ℤ, is classical. It is due to Romankov and recorded by Duchin, Liang and Shapiro; we did not open those papers.
- For a commutative domain R the same proof gives conj-Th_∃⁰(H₃(R)) ≥ Th_∃⁰(Frac R) restricted to systems: in general x̄_X ∈ (Frac R)·ḡ ∩ R². For R = ℤ, both conj-Th_∃⁰(H₃(ℤ)) ≥ H10(ℚ) and the trivial upper bound H10(ℤ) are Σ⁰₁-complete.

## 2. Degree 2 is polynomial

**Theorem 2.1.** Let K be infinite with char K ≠ 2. FRAME_{H₃(K)}^{≤2} is decidable in polynomial time, by an algorithm that does not depend on K.

*Proof.* Treat each connected component of X = X(Ω) separately. By Lemma 1.1 and Proposition 3.3 of the companion package,

  π₁(X) ≅ π₁(S_1) ∗ ⋯ ∗ π₁(S_m) ∗ F_r,

with S_i closed surfaces. The decomposition, and the expression of every digon loop γ_j in the standard generators, are computable in polynomial time:
- triangulated-surface classification, by Euler characteristic, orientability, and cutting along a spanning tree of the dual graph;
- a maximal tree of the remaining graph.

Hence Hom(π₁(X), H) = ∏_i V_i × H^r, with V_i = Hom(π₁(S_i), H). Identify H with K³.

(a) *S_i orientable of genus g ≥ 1.* Write a_k = (α_k, β_k, ·) and b_k = (γ_k, δ_k, ·). The relation ∏[a_k, b_k] = 1 reads

  Q_i := Σ_k (α_k δ_k − β_k γ_k) = 0,

and the 2g central coordinates are free. Q_i is a nondegenerate quadratic form of rank 4g ≥ 4, so V_i = {Q_i = 0} × K^{2g} is absolutely irreducible. It has a smooth K-point (α_1 = 1, all else 0), so it is K-rational: project the quadric from that point. Since K is infinite, its K-points are Zariski dense. Genus 0 gives the trivial group.

(b) *S_i non-orientable with k cross-caps.* The relation is x_1² ⋯ x_k² = 1. For x = (α, β, z) we have x² = (2α, 2β, 2z + αβ). The product of squares has
- abelian part 2(Σα_i, Σβ_i),
- central part Σ_i (2z_i + α_iβ_i) + Σ_{i<j} 4α_iβ_j.

Since 2 is invertible, the relation means α_k = −Σ_{i<k} α_i, β_k = −Σ_{i<k} β_i, and z_k equals an explicit polynomial of degree ≤ 2 in the other coordinates. So V_i ≅ K^{3k−3} is an affine space.

(c) Free factors give affine spaces H^r = K^{3r}.

So V := Hom(π₁(X), H) is a product of quadric cones (times affine spaces) in disjoint variables. It is absolutely irreducible: over an algebraically closed field, a tensor product of domains is a domain. Its K-points are dense.

*Reduction to individual identities.* By Lemma 1.1, Ω is realisable iff some ρ ∈ V(K) has ρ(γ_j) ≠ 1 for all j. Each set {ρ(γ_j) = 1} is Zariski closed. If none of them is all of V, their union is a proper closed subset of the irreducible V, and its complement is a nonempty open set containing a K-point by density. So Ω is realisable iff no γ_j is identically 1 on V.

*Testing one identity.* Use parameters: the free coordinates of (b) and (c), and the coordinates of (a) subject to the Q_i.
- The abelian coordinates of ρ(γ) are linear forms in the parameters.
- The central coordinate has the shape Σ z + Σ_{i<j} α_iβ_j along the word. After substituting the explicit z_k of (b), it is a polynomial f = f₀ + f₁ + f₂ of degree ≤ 2, of size polynomial in |γ|.

The ideal of V over the algebraic closure is I = (Q_1, …, Q_m): it is prime, and K-points are dense. I is homogeneous and generated in degree 2. So:
- a linear form vanishes on V iff it is 0, since a rank-≥3 quadric cone spans its ambient space;
- f vanishes on V iff f₀ = f₁ = 0 and f₂ ∈ span_K(Q_1, …, Q_m).

Both tests are linear algebra over the prime field, of polynomial size. ∎

**Corollary 2.2 (the wall at three).** For every infinite field K with char K ≠ 2:
- FRAME_{H₃(K)}^{≤1}: every instance is realisable (companion Prop. 3.2);
- FRAME_{H₃(K)}^{≤2} ∈ P;
- FRAME_{H₃(K)}^{≤3} ≡ Th_∃⁰(K).

In particular:
- over ℚ, degree 3 is Σ⁰₁-complete, by Bhargava–Burungale (ℤ is Diophantine in ℚ);
- over ℝ, degree 3 is ∃ℝ-complete;
- over every K whose Th_∃⁰ is not in P, the least hard dart degree is exactly 3.

This is the same shape as the Desargues theorem: point degree ≤ 2 is linear, and point degree 3 is equivalent to Th_∃⁰(K). Both use the same field and the same wall position.

## 3. Why the wall moves: the trichotomy reading

| G | FRAME_G^{≤2} | FRAME_G^{≤3} | Zilber type |
|---|---|---|---|
| torsion-free abelian | P | P (companion Cor. 4.2) | locally modular, no wall |
| finite, \|G\| ≥ 3 | open | NP-complete | finite |
| H₃(K), K infinite, char ≠ 2 | P | ≡ Th_∃⁰(K) | interprets the field K: field-type wall at 3 |
| free group F_n | quadratic + inequations | ≡ conj-Th_∃⁰(F_n), decidable | non-abelian, no field: decidable at every degree |

The step from degree 2 to degree 3 is where the complex stops being a surface. A surface relation in H₃(K) is a single quadratic form, which has a dense set of solutions. A degree-3 complex can impose independent commutator relations sharing variables, and these encode multiplication.

## 4. Open

1. Characteristic 2. Part (b) fails: x² has central part αβ, and the abelian part of the relation vanishes. Is degree 2 still in P?
2. H₃(ℤ) at degree 2. Density of integer points on the quadric cones holds, but the non-orientable factors impose parity conditions. We expect P.
3. Higher nilpotency class. Free nilpotent groups of class c and rank ≥ 2 over K: is the wall still exactly 3?
