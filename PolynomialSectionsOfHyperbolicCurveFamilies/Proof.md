# Polynomial sections of hyperbolic curve families: proofs

## 0. Setting

k = Q̄, K = k(z). A system S ⊂ k[z][x_1, …, x_n] cuts out V ⊂ A^n × A^1_z with projection π to the z-line; a solution in a ring R ⊇ k[z] is x ∈ R^n with S(x) = 0. We consider systems whose generic fibre V_η has dimension ≤ 1. For a horizontal irreducible surface component Z ⊆ V (Z dominates A^1, dim Z = 2), let Z' → Z be its normalisation and Y := Z'_η, a smooth geometrically integral affine curve over K (geometric integrality is checked algorithmically; if it fails, Z_η splits over K̄ into conjugate components, a K-point of Z_η lies on all of them, hence in their intersection, a finite K-scheme which is computable and is treated like a 0-dimensional component below). Let Ȳ be the smooth completion of Y, D = Ȳ ∖ Y with deg D = r ≥ 1, g the genus. Z is *hyperbolic* if 2g − 2 + r > 0.

A polynomial solution lying on Z is a section A^1 → Z, which lifts to Z' (finite map, rational lift holomorphic on A^1, so polynomial); conversely sections of Z' map to Z. So we study

    Σ(Z) := { P ∈ Y(K) : P extends to a section A^1 → Z' }.

Heights: for a point P ∈ Ȳ(K') over a finite extension K' = k(C') and an ample divisor A on Ȳ, h_A(P) = deg_{C'} P^*A / [K' : K] (P viewed as a morphism C' → Ȳ-model). Standard height machinery over function fields gives: if x_i ∈ K[Y] has polar divisor ≤ c·A, then the degree of the rational function x_i(P) is ≤ c·h_A(P) + c', with c' computable from a model. In particular, *a computable bound on h_A over Σ(Z) gives a computable bound on the degrees of the polynomial coordinates*.

## 1. Cited inputs

**(EM) Effective Mordell over function fields of characteristic 0.** Let C' be a smooth projective curve over k and W̄ → C' a non-isotrivial family of smooth projective curves of genus ≥ 2 over the generic point. Then the heights of K'-rational points of the generic fibre are bounded by an explicit constant depending on the genus of C', the genus of the fibre and the bad-reduction data. (Parshin 1968, Arakelov 1971 finiteness; explicit bounds: Szpiro 1981, Vojta 1991, Kim 1997.)

**(RE) Effective Riemann existence.** For a finite set B ⊂ P^1(k) and n ≥ 1, the finitely many connected covers of P^1 of degree ≤ n unramified outside B can be computed as algebraic curves over k. (Their number is the number of transitive permutation tuples, computable from π_1(P^1 ∖ B) free; enumerating curves with maps of degree ≤ n and checking branch loci finds them all since the count is known in advance.)

**(LH) Lemma 1.1 of the companion classification**: every hyperbolic affine curve has a connected finite étale cover whose completion has genus ≥ 2; it is constructive (double covers branched at two points and multiplication by 2 on genus one curves).

## 2. The degree bound

**Theorem 1.** For every hyperbolic horizontal component Z there is a computable D(Z) such that every polynomial solution lying on Z has all coordinates of degree ≤ D(Z).

*Proof.* Spread out: there is a finite B ⊂ A^1 with U = A^1 ∖ B such that Z'_U → U is smooth with fibres of type (g, r), the boundary divisor finite étale over U. Apply (LH) to Y over K̄; the cover W → Y_{K̄} is defined over a computable finite extension L of K and spreads out over a finite étale T → U (enlarge B). Let P ∈ Σ(Z). Pulling back the finite étale cover W_T → Z'_T along the section P gives a finite étale cover of T of degree ≤ deg(W/Y), hence a finite étale cover of U of degree ≤ N := [L : K]·deg(W/Y). By (RE) there are finitely many such covers C'_1, …, C'_q of P^1 (unramified outside B ∪ {∞}), all computable. For each P, some C'_j carries a point Q ∈ W(k(C'_j)) above P, with W̄ of genus ≥ 2.

Heights are functorial under the finite map W̄ → Ȳ up to computable constants, so it suffices to bound h(Q) for K'_j-points Q of the genus ≥ 2 curve W̄_j := W̄ ⊗ K'_j, j = 1, …, q. Whether W̄ is isotrivial is decidable (compute its moduli, e.g. via a canonical model and its invariants, and test constancy).

*Case 1: W̄ not isotrivial.* (EM) bounds h(Q) explicitly.

*Case 2: W̄ isotrivial.* After a computable finite extension K'' = k(C'') of K'_j, W̄ ≅ W̄_0 ⊗ K'' with W̄_0 a curve of genus γ ≥ 2 over k. Q becomes a morphism φ: C'' → W̄_0. If φ is non-constant, Riemann–Hurwitz gives deg φ · (2γ − 2) ≤ 2g(C'') − 2, bounding deg φ and hence h(Q). If φ is constant, h(Q) is bounded by the height of the isomorphism (constant points have height 0 in the constant model, and a fixed isomorphism changes heights by a bounded amount).

In both cases h_A(P) is bounded computably, hence the degrees of the coordinates of P. ∎

Remark. Case 2 contains genuinely infinite families (constant points of a constant curve), so Σ(Z) need not be finite; only the degree is bounded. The log form of Riemann–Hurwitz, φ^*(K + D_0) ≤ K_{C''} + S'', would give the same conclusion directly on Y when the pair (Ȳ, D) is isotrivial.

**Corollary 2.** Solvability in k[z] (equivalently in C[z]) of a system through a hyperbolic component is decidable: search for solutions of degree ≤ D(Z); for fixed degrees the coefficients form an affine variety over k, and its non-emptiness is decided by the Nullstellensatz (Gröbner bases). Points of 0-dimensional components of V_η are decided in the same way (they are algebraic over K, and the polynomial ones have computably bounded degree). C[z]-solvability equals k[z]-solvability by specialising coefficients.

## 3. Consequence for entire functions

Combine Corollary 2 with the companion results: for a system with generic fibre of dimension ≤ 1, an entire solution either is a polynomial (transcendence degree 0), or lies on a horizontal surface component of line type (then a polynomial solution exists, decided by jets), split-torus type (decided by jets) or twisted-torus type (decided by jets, via the classification of entire Pell solutions); hyperbolic components carry only polynomial solutions.

**Theorem 3.** H10 over O(C) with coefficients in Q̄[z] is decidable for systems whose generic fibre has dimension ≤ 1. Algorithm: compute the horizontal components and their types; S is solvable in O(C) iff a component of dimension ≤ 1 or of hyperbolic type carries a polynomial point (Corollary 2), or a line, split-torus or twisted-torus component satisfies its jet criterion.

*Proof.* Theorem 1 and Corollary 2 here; Theorems 1, 2, 3 of EntireSolutionsOfTranscendenceDegreeOne and Theorem 5, Corollary 6 of PellEquationsOverEntireFunctions. ∎

So undecidability of H10 over O(C), if true, needs systems whose generic fibre has dimension ≥ 2.

## 4. A contrast: polynomial rings

For k[z] itself the same reduction works for line and split-torus components (polynomial points are decided by bounded degree: on a split torus the coordinate t is c·∏(z − b)^{e_b} with bounded e_b). Twisted-torus components behave differently: polynomial points are elements of a finitely generated group of norm-one S-units whose exponents at ∞ are unbounded (powers of a Pell unit), subject to jet conditions at the bad points. Such conditions are of Skolem type (vanishing of exponential polynomials in the exponents). We do not settle this case: deciding k[z]-solvability in fibre dimension ≤ 1 reduces to it, and nothing more.

## 5. Status

Cited, not reproved: (EM) effective Mordell over function fields of characteristic 0; (RE) effective Riemann existence; the height machine over function fields; Gröbner bases; Tsen's theorem; the companion classification (which cites the big Picard theorem for families of curves, Imayoshi 1983, Noguchi 1985). Case 2 and the reduction in Theorem 1 are proved above.
