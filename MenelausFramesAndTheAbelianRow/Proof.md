# Menelaus frames and the abelian row — proofs

Status: informal, not independently audited.

Frame schemes, faithful G-realisation, FRAME_G and Theorem 2.1 (FRAME_G^{≤3} ≡ conj-Th_∃⁰(G) for every group G) are from the companion package FrameSchemesAndTheExistentialTheoryOfAGroup. K is an infinite field, and μ(K) is its group of roots of unity.

## 1. Planar frame schemes are multiplicative

**Definition.** A *Menelaus scheme* is a point–line scheme (in the sense of the Desargues package) with:
- three declared points E_1, E_2, E_3 and the three declared side lines E_iE_j;
- every other declared point declared on exactly one side line;
- every other declared line declared through exactly three points, one on each side.

Faithfulness is as in the Desargues package. Each Menelaus scheme is a frame scheme Ω on the three nodes {1, 2, 3}, with darts the side points and declared triangles the transversal lines.

**Proposition 1.1.** A Menelaus scheme is faithfully realisable in P²(K) iff the frame scheme Ω is faithfully K^*-realisable.

*Proof.*
- E_1, E_2, E_3 are not collinear (the side lines are distinct declared lines), so take them as the coordinate points.
- A point on side E_1E_2 other than E_1, E_2 is (1 : −a : 0) with a ∈ K^*. Similarly (0 : 1 : −b) on E_2E_3, and (−c : 0 : 1) on E_3E_1. These parameters are bijective with the non-vertex points of each side.
- The three points are collinear iff det = 1 − abc = 0, i.e. abc = 1. This is Menelaus' theorem, and is exactly balance of the triangle with gains a, b, c (darts 1→2→3→1).

Faithfulness:
- Distinct points on a side ⟺ distinct gains.
- A side point lies on a declared side line iff declared, because a non-vertex point lies on only one side.
- A transversal line through non-vertex points of two different sides contains no vertex (otherwise it would be a side). It meets each side line once, so a declared point lies on it iff it is the declared point on that side.
- Distinct declared lines are distinct, because distinct transversal triples of distinct points span distinct lines, and transversals are not sides. ∎

Points on the sides of a triangle with transversal lines is the classical model of the Dowling geometry Q_3(K^*). In P^{n−1}(K), the n coordinate points with their coordinate lines give Q_n(K^*) (Dowling; Zaslavsky's frame matroid of a K^*-gain graph). So FRAME_{K^*} on n nodes is exactly faithful realisability of "frame configurations" in P^{n−1}(K).

**Additive frames.** Take three declared concurrent lines with centre O, every other declared point on exactly one of them (not O), and every other declared line through one point of each. Choose coordinates with O = (0 : 1 : 0) and the lines x = 0, x = z, x = λz (λ ≠ 0, 1; λ = 2 if char K ≠ 2). A point is then (0, a), (1, b) or (λ, c) in the affine chart z = 1, and three points are collinear iff (λ − 1)a − λb + c = 0. The stabiliser of O in PGL₃(K) acts on the pencil through O as the full PGL₂(K), which is 3-transitive. So any fixed λ ∉ {0, 1} may be used. Faithful realisability is then a system of linear equations over K with coefficients from a fixed subfield and inequations "distinct points on a line". That is conj-Th_∃⁰ of K⁺ with constants from the prime field, decided by Theorem 2.1(a) or (c) below. In char ≠ 2 take λ = 2, so the coefficients are integers. In char 2 take λ ∈ K ∖ F₂; the coefficients lie in k = F₂(λ), and the argument of (c) applies over k, because a vector space over an infinite field is not a finite union of proper subspaces. For the lift matroid of a K⁺-gain graph, represented by the vectors e_j − e_i + g·e_0, three vectors on a triangle are dependent iff the gains add up, so lift configurations are exactly FRAME_{K⁺}.

## 2. The abelian row

**Theorem 2.1.** For every abelian group A, conj-Th_∃⁰(A) is decided as follows. Write the sentence as Mx = 0, f_j(x) ≠ 0, with integer matrix M and integer linear forms f_j.
- (a) A torsion-free, A ≠ 0: true iff no f_j lies in the ℚ-row space of M. This is polynomial time, and the answer does not depend on A (companion Cor. 4.2).
- (b) A = T ⊕ B, with B torsion-free and nonzero, and T bounded of exponent n: true iff the system Ms = 0, f_j(s) ≠ 0 for j ∈ J has a solution s ∈ Tⁿ, where J = {j : f_j ∈ rowspace_ℚ M}.
- (c) A an infinite elementary abelian p-group: true iff no f_j lies in the F_p-row space of M. This is polynomial time.

*Proof.*

(b) Write x = s + t with s ∈ Tⁿ and t ∈ Bⁿ. Equations split into Ms = 0 and Mt = 0. An inequation f_j(x) ≠ 0 holds iff f_j(s) ≠ 0 or f_j(t) ≠ 0.
- By (a) applied to B, one t with Mt = 0 makes f_j(t) ≠ 0 for every j ∉ J simultaneously.
- For j ∈ J, f_j(t) = 0 for every solution t, again by (a).
- So the sentence holds iff some s solves Ms = 0 with f_j(s) ≠ 0 for all j ∈ J.

(c) A ≅ F_p^{(κ)} with κ infinite. The solution group is W ⊗ A ≅ A^{dim W}, where W = ker_{F_p} M. If f_j is nonzero on W, its kernel in W ⊗ A has infinite index. By B. H. Neumann's lemma (a group is not a finite union of cosets of infinite-index subgroups; classical), finitely many such kernels do not cover W ⊗ A. If f_j vanishes on W, then f_j(x) = 0 for every solution. ∎

**Corollary 2.2 (additive frames).** For every infinite field K, FRAME_{K⁺} is in P at every degree:
- char 0: K⁺ is torsion-free, case (a);
- char p: K⁺ is an infinite F_p-vector space, case (c).

**Corollary 2.3 (multiplicative frames).** Let K be infinite.
1. If μ(K) = {±1}, conj-Th_∃⁰(K^*) is in P. Hence FRAME_{K^*} (all degrees, any number of nodes), and in particular faithful realisability of Menelaus schemes, is in P. This covers ℚ, ℝ, every real field, ℚ₂, ℚ₃, and F_3(t).
2. If μ(K) is finite of order ≥ 3, FRAME_{K^*} is NP-complete. If μ(K) is infinite (for example ℂ, ℚ̄), it is NP-hard.
3. In char 2 with μ(K) = 1 (for example F_2(t)), conj-Th_∃⁰(K^*) is in P.

*Proof.*

1. μ = {±1} is bounded and pure in K^*, hence a direct summand (Prüfer–Baer: bounded pure subgroups are summands). The complement is torsion-free and nonzero, because K^* is infinite. Apply Theorem 2.1(b) with T = ℤ/2: for j ∈ J, f_j(s) ≠ 0 in ℤ/2 means f_j(s) = 1, so the residual problem is an F₂-linear system.

2. Hardness: if μ(K) ⊇ μ_m with m ≥ 3, encode m-colourability. Use variables with x_v^m = 1 (flattened by repeated squaring and multiplication), and x_u ≠ x_v on edges. Then apply Theorem 2.1 of the companion package.

   Membership in NP:
   - For finite μ, μ is bounded and pure, hence a summand with nonzero torsion-free complement, and (b) applies with T = μ: guess s ∈ μⁿ. For infinite μ we claim only NP-hardness.

3. μ = 1, so K^* is torsion-free and case (a) applies. ∎


## 3. Gluing the two rows: the affine group carries the field

**Proposition 3.1.** Let K be an infinite field of any characteristic and let G = AGL₁(K) = K⁺ ⋊ K^*, the maps x ↦ λx + c. Then conj-Th_∃⁰(G) ≡ Th_∃⁰(K), uniformly and in polynomial time. Hence FRAME_G^{≤3} ≡ Th_∃⁰(K).

*Facts.* Write t_a for x ↦ x + a.
- Every translation is a commutator, since [x ↦ λx, t_c] is a translation by (λ − 1)c up to sign, and K has elements λ ≠ 0, 1.
- Every commutator is a translation (the abelianisation map is λ).
- For a translation τ ≠ 1, C(τ) is the translation subgroup: x ↦ λx + c commutes with t_a (a ≠ 0) iff λa = a.
- For any g : x ↦ λx + c, g t_a g⁻¹ = t_{λa}.

*Upper bound.* Write elements as pairs (λ, c) with the polynomial law (λ, c)(λ′, c′) = (λλ′, λc′ + c). Add the constraints ∃μ (λμ = 1). Inequations are handled as in the Heisenberg package. ∎

*Lower bound.* Start from a system S of atoms X + Y = W, XY = W, X = 1 over K (Heisenberg package, Step 1). Rewrite each XY = W as X₁ = X + X₂, W₁ = W + W₂, X₁Y = W₁, X₂Y = W₂, with fresh X₁, X₂, W₁, W₂. The product atoms then have left factors X₁, X₂, which will be forced nonzero. Over an infinite field, a solution of S extends: choose X₂ ∉ {0, −X}.

The sentence over G has variables a, b, u, τ, one x_X per ring variable, and one d_X per left factor X:
1. uu = u; τ = [a, b]; τ ≠ u;
2. [x_X, τ] = u for every X;
3. for each left factor X: d_X τ d_X⁻¹ = x_X;
4. X + Y = W ↦ x_X x_Y = x_W;
5. XY = W ↦ d_X x_Y d_X⁻¹ = x_W;
6. X = 1 ↦ x_X = τ.

*Soundness.*
- τ is a nontrivial commutator, so τ = t_c with c ≠ 0.
- By 2, every x_X is a translation t_{a_X}. Put r_X = a_X / c.
- By 3, d_X has multiplier r_X, so r_X ≠ 0.
- 4 gives r_X + r_Y = r_W.
- 5 gives a_W = r_X a_Y, i.e. r_W = r_X r_Y.
- 6 gives r_X = 1.

*Completeness.* Take
- a = (x ↦ 2x) if char ≠ 2, or (x ↦ λ₀x) with λ₀ ∉ {0, 1} in general;
- b = t_{1/(λ₀−1)}, chosen so that [a, b] = t_1 up to the sign convention;
- x_X = t_{r_X}, and d_X = (x ↦ r_X x) for each left factor (nonzero by construction). ∎

*Reading.* K⁺ alone (additive frames) and K^* alone (Menelaus frames) give linear problems: Theorem 2.1 and Cor. 2.2–2.3. Their semidirect product already gives the full field at degree 3. This is the frame-world counterpart of the fact that the plane needs configurations leaving the frame (Desargues, von Staudt) to reach Th_∃⁰(K). It is a second non-abelian example next to H₃(K): there the commutator is the multiplication, here conjugation is.

## 4. Consequence for the Desargues picture

Over ℝ, faithful point–line realisability with point degree 3 is ∃ℝ-complete (Desargues package, Cor. 2). Its restriction to Menelaus schemes is in P (Prop. 1.1 and Cor. 2.3(1)), and so is its restriction to additive frames (§1 and Thm 2.1). So neither coordinate structure alone produces the field-type wall. In the frame world, gluing the two (AGL₁(K)) or folding multiplication into a commutator (H₃(K)) produces exactly Th_∃⁰(K).

## 5. Open

1. Menelaus schemes over ℂ (3 nodes, all darts of a side pairwise distinct): NP-hard? Our hardness proof uses many nodes. On 3 nodes the forced distinctness on each side blocks the colouring encoding.
2. FRAME_{AGL₁(K)}^{≤2}: in P, as for H₃(K)? The representation varieties of surface groups into AGL₁ are reducible (abelian and non-abelian components), so the Heisenberg argument does not apply directly.
3. Is there a planar point–line realisation of AGL₁(K)-frames, that is, frame schemes whose faithful realisations are those of a natural sub-class of point–line schemes?
