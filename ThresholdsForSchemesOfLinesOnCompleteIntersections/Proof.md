# Thresholds for schemes of lines on complete intersections

Status: written proof, not independently audited.

This package addresses open questions Q1, Q3 and Q4 of our package LinesOnCompleteIntersections (LCI below).

## 0. Conventions

X ⊂ P^N is a complete intersection (CI) of type (d_1, …, d_c), all d_j ≥ 2, of dimension n = N − c. Its index is i = N + 1 − Σ d_j, and χ = 2N − 2 − Σ(d_j + 1) = n + i − 3 is the expected dimension of F(X) ⊂ G = Gr(2, N+1). For a line L ⊂ X at which X is smooth,

  0 → N_{L/X} → O_L(1)^{N−1} → ⊕_j O_L(d_j) → 0.

Here T_{[L]}F = H⁰(N_{L/X}). The map is given by the normal matrix (∂G_j/∂x_k|_L). A line is *pencil-type* if N_{L/X} ≅ O(1)^{n−2} ⊕ O(i − n).

Inputs:

- LCI Theorem B: if c ≥ 2 and n ≥ 3, the lines of X through any point form a family of dimension ≤ n − 3.
- LCI Theorem C: dim T_{[L]}F ≤ 2n − 4, with equality iff L is pencil-type (when Σ d_j ≥ c + 3).
- Our package SchemeOfLinesSharpBounds (SLSB), Theorem B.2, over ℂ. For d ≥ N ≥ 4 and g general, Y = {x_0^d + x_1^d + g(y_2, …, y_N) = 0} is smooth. Each of its d points p_i = (ζ_i, 1, 0) (ζ_i^d = −1) is the vertex of an irreducible component B_i ≅ Y′ := {g = 0} ⊂ P^{N−2} of F(Y). B_i consists of the cone lines ⟨p_i, (0, y)⟩, y ∈ Y′, all pencil-type: N_{L/Y} = O(1)^{N−3} ⊕ O(2 − d).

## 1. Pointed cones in higher codimension (toward Q1)

**Theorem 1.1.** Work over ℂ. Let c ≥ 2, N ≥ c + 3, d ≥ N, and e_2, …, e_c ≥ 2 with Σ_{j≥2} e_j ≤ N − 3. Then there is a smooth complete intersection X ⊂ P^N of type (d, e_2, …, e_c), of dimension n = N − c ≥ 3, such that F(X) has an irreducible component Z of dimension N − 3 − Σ_{j≥2} e_j along which F(X) is non-reduced at every point. The tangent spaces of F(X) along Z have dimension ≥ dim Z + n − 2. The index of X is i = N + 1 − d − Σ_{j≥2} e_j ≤ 3 − 2c.

In particular, for c = 2 the type (N, 2) for every N ≥ 5 gives non-reduced Fano schemes at index −1.

*Proof.* Let Y and p = p_1 be as in SLSB B.2. Let Q_j (j = 2, …, c) be general forms of degree e_j vanishing at p. Expand along the cone lines from p:

  Q_j(sp + t(0, y)) = Σ_{k=1}^{e_j} s^{e_j − k} t^k q_{j,k}(y),

with no k = 0 term since Q_j(p) = 0. The map from {forms of degree e_j vanishing at p} to ⊕_{k=1}^{e_j} S_k(y) is onto (use coordinates centred at p), so the q_{j,k} are general forms of degree k in y. Put X = Y ∩ ⋂_j V(Q_j).

*Smoothness.* Away from p, the linear systems |I_p(e_j)| (e_j ≥ 2) give unramified morphisms of P^N ∖ {p}. Bertini (Jouanolou, Thm. 6.10) applied successively makes X smooth of dimension n away from p. At p, dY(p) and the dQ_j(p) are covectors killing p (Euler). The dQ_j(p) are general such covectors, so all c of them are independent because c ≤ N. Hence X is a smooth CI.

*The component.* Put Z := {y ∈ Y′ : q_{j,k}(y) = 0 for all j, k}. This is Y′ cut by a general complete intersection of type (1, …, e_2, …, 1, …, e_c) in P^{N−2}. It is nonempty of pure dimension N − 3 − Σ e_j. A cone line ⟨p, (0, y)⟩ lies in X iff y ∈ Z, so Z ⊂ F(X).

Let E ⊂ B_1 be the union of the intersections of B_1 with the other components of F(Y). Then dim E ≤ N − 4. Since Z is a general complete intersection of Y′ ≅ B_1 of codimension ≥ 2, no component of Z lies in E. At a line L ∈ Z ∖ E, F(Y) coincides set-theoretically near L with B_1. Hence F(X)_red = F(Y)_red ∩ ⋂_j F(Q_j)_red coincides near L with Z, and each component of Z is an irreducible component of F(X).

*Tangent spaces.* X is smooth along L, so N_{L/X} = ker(N_{L/Y} → ⊕_j O_L(e_j)). Hence

  h⁰(N_{L/X}) ≥ h⁰(N_{L/Y}) − Σ_j (e_j + 1) = 2(N − 3) − Σ_j e_j − (c − 1).

Subtracting dim Z = N − 3 − Σ e_j leaves an excess of N − c − 2 = n − 2 ≥ 1. A scheme reduced at the generic point of a component is smooth on a dense open subset of it. So F(X) is non-reduced along each component of Z. The index is N + 1 − d − Σ e_j ≤ 1 − 2(c − 1). ∎

**Proposition 1.2 (where pointed cones can live).** Let c ≥ 2 and n ≥ 3. A component of F(X) consisting of lines through one point exists only if i ≤ 0. If i = 0, it has dimension exactly n − 3.

*Proof.* By LCI Theorem B the family has dimension ≤ n − 3. Every component of F(X) has dimension ≥ χ = n + i − 3. ∎

So for c = 2 the pointed-cone mechanism reaches index −1 (Theorem 1.1) and cannot reach index ≥ 1. The index-0 case is the following open configuration.

**Remark 1.3 (the index-0 case (N − 1, 2)).** Take Y as above with d = N − 1, a quadric Q through p_1, and X = Y ∩ Q. Then i = 0 and χ = N − 5 = dim Z.

At L ∈ Z, N_{L/Y} = O(1)^{N−3} ⊕ O(3 − N), and the map O(1)^{N−3} → O(2) is given by N − 3 general linear forms. Hence h⁰(N_{L/X}) = 2(N − 3) − 3 = 2N − 9 > N − 5. For N = 5, X is a Calabi–Yau threefold of type (4, 2) with eight cone lines, each with N_{L/X} ≅ O ⊕ O(−2).

But for d = N − 1 the cone B_1 is not a component of F(Y): Yu, arXiv:2610.38812, Thm 1.3 gives pure dimension N − 2. So we cannot decide whether Z is a component of F(X) or lies in a larger family. If Z is a component, F(X) is non-reduced at index 0.

**Q1 status.** For c = 2 the largest index carrying a non-reduced F on a smooth CI is ≥ −1. Pointed cones cannot exceed 0. A CI analogue of Yu's Cor. 6.4 would put the threshold below 2. Indices 0 and 1 remain open.

## 2. Pencil-type lines in every codimension (Q4)

**Theorem 2.1.** Let K be an infinite field, c ≥ 1, n ≥ 3, and d_1, …, d_c ≥ 2 with Σ d_j ≥ c + 3. There is a smooth CI X ⊂ P^N_K of this type and a line L ⊂ X with N_{L/X} ≅ O(1)^{n−2} ⊕ O(i − n). In particular dim T_{[L]}F(X) = 2n − 4. So the necessary condition n ≥ 2 + ⌈e_x(W)/2⌉ of LCI Corollary C.1 holds with equality at x = [L] for W = F(X), in every codimension.

*Proof.* Use coordinates (s, t, x_2, …, x_N) and put L = {x_2 = … = x_N = 0}. Put

  G_j = x_{j+1} s^{d_j − 1} + x_{j+2} t^{d_j − 1} + R_j,  j = 1, …, c,

with R_j general in H⁰((x_2, …, x_N)²(d_j)). The normal matrix along L is the c × (c + 1) bidiagonal matrix with entries s^{d_j−1} at (j, j) and t^{d_j−1} at (j, j+1), padded by N − 2 − c zero columns. Deleting column k leaves a triangular matrix with minor ∏_{j<k} t^{d_j−1} ∏_{j≥k} s^{d_j−1}. The first and last minors have no common zero, so X is smooth along L.

The system (x)²(d_j) has base locus L and is unramified off L. Bertini, applied successively, makes X smooth of dimension n off L.

N_{L/X} is the sum of O(1)^{N−2−c} = O(1)^{n−2} (the zero columns) and the kernel K of O(1)^{c+1} → ⊕ O(d_j). K is a line bundle of degree c + 1 − Σ d_j = i − n ≤ −2. So h⁰ = 2(n − 2). ∎

Theorem 2.1 is elementary and probably folklore. We record it because it settles the attainment question exactly: by LCI Theorem C, e ≤ 2n − 4 always, so n ≥ 2 + ⌈e/2⌉ is attained precisely by pencil-type lines. The sharper question, whether a *prescribed* finite W of embedding dimension 2n − 4 can be the whole of F(X), remains open. That would need an isolated pencil-type line and no other lines.

## 3. The exact threshold for one reduced point (Q3 for the simplest W)

**Theorem 3.1.** Let K be an infinite field and N ≥ 3. The least degree d of a smooth hypersurface X ⊂ P^N_K with F(X) ≅ Spec K is **d = 2N − 2**.

More generally, for complete intersections of type (d_j) with n ≥ 2:

- if χ ≥ 1, F(X) is never a point;
- if χ = 0 and all d_j are odd, F(X) is never a point;
- if χ ≤ −1 and Σ_j ⌊(d_j + 1)/2⌋ ≥ N − 1, some smooth CI of that type has F(X) = one reduced K-point.

For hypersurfaces the last condition is automatic once d ≥ 2N − 3. This improves the range [2N − 3, 2N] of SLSB Theorems C and D for W = Spec K to the exact value.

*Proof.* (a) If χ ≥ 1, every nonempty component of F has dimension ≥ 1.

(b) Let χ = 0 and all d_j be odd. If F(X) is finite, it is the zero scheme of a regular section of E = ⊕ Sym^{d_j} U^∨ (rank = dim G), so its length is λ := ∫_G c_top(E), independent of X. We show λ ≥ 2 by exhibiting one X with F(X) finite and containing two disjoint lines L_1, L_2.

Take X general in ∏_j |I_{L_1 ∪ L_2}(d_j)|. It is smooth by Bertini off L_1 ∪ L_2 and by the rank argument below along them. The incidence counts:

- lines skew to both L_i: family of dimension 2N − 2, imposing Σ(d_j + 1) = 2N − 2 conditions (independent: three pairwise skew lines impose independent conditions on forms of degree ≥ 2), so finitely many;
- lines meeting exactly one L_i: dimension N, imposing Σ d_j = 2N − 2 − c ≥ N conditions (n ≥ 2);
- lines meeting both: dimension 2, imposing Σ(d_j − 1) = 2n − 2 ≥ 2 conditions.

The L_i are isolated: their normal matrices are general, and H⁰(O(1)^{N−1}) → ⊕ H⁰(O(d_j)) is a square map (2N − 2 = Σ(d_j + 1)). It is injective for the block choice below, since all d_j are odd. Hence F(X) is finite and contains two points, so λ ≥ 2 and F(X) is never a single point.

(c) Let χ ≤ −1. Fix a line L and take X general in ∏_j |I_L(d_j)|.

- Lines skew to L form a family of dimension 2N − 2 and impose Σ(d_j + 1) = 2N − 2 − χ > 2N − 2 independent conditions.
- Lines meeting L form a family of dimension N and impose Σ d_j ≥ 2N − 1 − c > N conditions.

So general X contains no other line.

*Normal bundle.* The normal partials of a general member are a general c × (N − 1) matrix (q_{jk}) of binary forms of degrees d_j − 1. Two open conditions on this matrix are needed.

- Rank c everywhere on L, so that X is smooth along L. This is nonempty since N − 1 ≥ c + 1, so the degeneracy locus has expected codimension ≥ 2.
- Injectivity of (l_k) ↦ (Σ_k l_k q_{jk})_j on H⁰(O(1))^{N−1}, so that h⁰(N_{L/X}) = 0. For nonemptiness, split the N − 1 columns into blocks of sizes m_j ≤ ⌊(d_j + 1)/2⌋, which is possible by hypothesis. In row j put s^{2a} t^{d_j − 1 − 2a} (a = 0, …, m_j − 1) in its block and 0 elsewhere. The products with s and t are the distinct monomials s^{2a} t^{·} and s^{2a+1} t^{·}, so the map is injective.

Bertini off L gives smoothness. Hence F(X) = {[L]} with zero tangent space: one reduced K-point.

*Hypersurfaces.* χ = 2N − 3 − d. For d = 2N − 3 (odd) part (b) applies, and d ≤ 2N − 4 falls under (a). For d = 2N − 2, (c) applies with ⌊(2N − 1)/2⌋ = N − 1. ∎

**Remark 3.2.** For N = 3 this is the classical fact that cubic surfaces have 27 lines while a general quartic surface containing a line contains no other. The value λ for hypersurfaces at d = 2N − 3 is the classical number of lines (27, 2875, …). Theorem 3.1 gives the exact universality threshold d_min(W, N) for W = Spec K in every N. For W = ∅ the answer d_min = 2N − 2 follows from the same count (no lines once χ < 0, by the classical result for general hypersurfaces).

## 4. Prior art and limits

- Theorem 1.1 transplants the Fermat cone of SLSB B.2 and Harris–Tschinkel into codimension ≥ 2 by cutting with hypersurfaces through the vertex. We found no statement of non-reducedness of Fano schemes of lines on smooth CIs of codimension ≥ 2 in the literature.
- Theorem 2.1 and Theorem 3.1 rest on standard normal-bundle and incidence counts. Theorem 3.1(c) for N = 3 is classical.
- Not done: indices 0 and 1 in codimension 2 (Q1); reducedness at index ≥ 2 (Q2); a prescribed fat point on a CI threefold.
