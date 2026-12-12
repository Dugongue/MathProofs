# Proofs

Notation:
- K is a number field, given by a minimal polynomial; elements of K are written in a power basis.
- For a closed subscheme X ⊂ ℙ^N_K, F(X) ⊂ Gr(2, N+1) is its Fano scheme of lines. The K-lines of X are exactly the K-points of F(X).
- LINE_c(K) is the problem: given forms over K defining a smooth complete intersection X of codimension c, does X contain a K-line?
- H10(K) is the problem: does a polynomial over K have a zero in K^n?
- For a projective scheme W, κ(W) := max_e (dim{x : e_x(W) = e} + e), where e_x is the embedding dimension. For smooth W, κ(W) = 2 dim W.

## 0. Inputs

- **(U) Universality** (2612.00619, Theorem 2.1). For W projective over an infinite field there is a smooth hypersurface H with F(H) ≅ W and universal line W × ℙ¹. The construction takes S = W × ℙ¹, embedded by L^a ⊠ O(1) with a ≥ 2, and a general hypersurface containing S. The identification is scheme-theoretic.
- **(C) Fixed ambient** (SchemeOfLinesSharpBounds, Theorem C(2), stated over any infinite field). For every N′ ≥ κ(W) + 3 and all d ≫ 0, a smooth degree-d hypersurface in ℙ^{N′} has F ≅ W. The proof projects S generically to ℙ^{N′} and then applies the coefficient-ideal argument of (U).
- **(CI)** (LinesOnCompleteIntersections, Theorem A). For every c ≥ 1 and N ≥ κ(W) + 2 + c there is a smooth complete intersection of codimension c in ℙ^N with F ≅ W.
- **(Y) Encodings** (SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount). For every K there is a computable map f ↦ Y_f from nonconstant f ∈ K[x_1, …, x_n] to smooth projective geometrically integral (SPGI) K-varieties of dimension n + 2. It satisfies Y_f(K) ≠ ∅ ⇔ f has a zero in K^n, and Y_f(K_v) ≠ ∅ for every place v. Taking products with ℙ^k gives every dimension d ≥ n + 2 with the same properties.
- **(★)** ℤ is Diophantine in K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971). So H10(K) is Σ⁰₁-complete. By definition of n_K it is already many-one complete for polynomials in n_K unknowns.

## 1. Effective realisation over K

**Lemma 1.1.** There is an algorithm that, given K, a projective K-scheme W ⊂ ℙ^r_K, integers c ≥ 1 and N ≥ κ(W) + 2 + c, and a flag "supply a point", outputs forms over K. They define a smooth complete intersection X ⊂ ℙ^N_K of codimension c with F(X) ≅ W. If the flag is set, the algorithm also outputs a K-point p_0 ∈ X.

*Proof.* We run a dovetailed search over the following data:
- the twist a ≥ 2;
- a K-linear projection π : ℙ^M → ℙ^N, where ℙ^M ⊇ S = W × ℙ¹ is the Segre–Veronese ambient;
- if the flag is set, a point p_0 ∈ ℙ^N(K);
- degrees d_1, …, d_c;
- tuples of forms G_j with coefficients in 𝒪_K, lying in the ideal of S′ := π(S) ⊔ {p_0}.

For each candidate we check four things, each by Gröbner bases over K. These are exact computations in K. The checks are performed after base change to K̄, which is decidable by elimination over K.
1. π|_S is a closed immersion. Check that the ideal of π(S) pulls back to that of S, and that the differential has full rank on all charts.
2. p_0 ∉ π(S).
3. X = V(G_1, …, G_c) is a smooth complete intersection. Use the Jacobian criterion on the standard charts.
4. On every standard chart of Gr(2, N+1), the binary-form coefficient ideals of (G_j) and of the generators of I_{S′} coincide. This is the test in the proof of 2612.00619, Theorem 26.1.

Test 4 gives F(X) = F(S′). The scheme F(S′) is F(π(S)), because a line cannot meet the isolated reduced point p_0 in a positive-dimensional family (2612.00619, proof of Theorem 26.1). By (U), F(π(S)) ≅ F(S) ≅ W.

The search halts. (C) and (CI) are proved by showing that, for each degree large enough, the good tuples contain a nonempty Zariski-open subset of an affine space over K; the general projections form a nonempty open set as well. Adding the isolated reduced point p_0 does not affect the counts; see LinesOnCompleteIntersections, proof of Theorem E. The 𝒪_K-points of an affine space are Zariski dense, so the enumeration meets the good set. ∎

The geometric invariants can be checked over K̄ ⊂ ℂ:
- K_X = O_X(Σd_j − N − 1) is ample once Σd_j ≥ N + 2. Large degrees are allowed.
- Pic(X_{K̄}) = ℤ by Grothendieck–Lefschetz when dim X ≥ 3. Here N ≥ 2(n_K + 2) + 3 forces dim X ≥ 3.

## 2. Theorem 1

**Hardness.** Let f ∈ K[x_1, …, x_{n_K}]. Compute Y_f of dimension d ≥ n_K + 2 by (Y). It is smooth, so κ(Y_f) = 2d. Apply Lemma 1.1 with N = 2d + 2 + c and the point flag set. The output X_f satisfies:
- X_f has a K-line ⇔ Y_f(K) ≠ ∅ ⇔ f has a zero in K^{n_K};
- F(X_f) ≅ Y_f is SPGI of dimension d;
- F(X_f)(K_v) ≅ Y_f(K_v) ≠ ∅ for every v, because the isomorphism is over K and so commutes with base change to K_v;
- X_f carries the supplied K-point p_0.

H10(K) restricted to n_K unknowns is many-one Σ⁰₁-complete by (★), so LINE_c(K) is Σ⁰₁-hard under these promises.

For 1′: when f has n unknowns, the same construction gives Fano dimension n + 2 and ambient ℙ^{2n+5+c}, which is ℙ^{2n+7} for c = 1.

**Membership (1″).** F(X) is computable from the forms of X by elimination: substitute a universal 2 × (N+1) matrix with an identity minor on each standard chart of the Grassmannian. Its K-points are the K-points of finitely many affine K-schemes A_i, each given by finitely many polynomials g_{i,1}, …, g_{i,s}.

Over K we combine a system of polynomials into one polynomial without sums of squares, as follows. Let L/K be an extension of degree s, given by a computable primitive element, for example K(2^{1/s}) whenever x^s − 2 stays irreducible over K; one can always search for such a field. The norm form N_{L/K}(Σ_k y_k ω_k) is anisotropic over K. So g_{i,1} = … = g_{i,s} = 0 holds exactly when N_{L/K}(Σ_k g_{i,k} ω_k) = 0.

A disjunction over the charts i is a product, with disjoint variable tuples. The result is a single polynomial over K that has a zero iff X has a K-line. Every step is uniform in K. ∎

## 3. Corollary 2

**Hasse principle.** HP(X) means: if F(X)(K_v) ≠ ∅ for all v, then F(X)(K) ≠ ∅. Local solubility at all places is decidable for a projective K-scheme: finitely many bad places are handled by Hensel's lemma and finite search, and Lang–Weil handles the rest. So HP is Σ⁰₁. On the instances X_f of §2 the hypothesis holds, so HP(X_f) holds ⇔ f has a zero. This gives Σ⁰₁-completeness. The complementary set {locally lined everywhere, no K-line} is Π⁰₁, and it is Π⁰₁-complete by the same reduction.

**r-planes.** Use S = W × ℙ^r with the embedding L^a ⊠ O(1) in (U). By 2612.00619 §2.3, F_r(H) ≅ W and F_j(H) ≅ W × Gr(j+1, r+1) for 1 ≤ j ≤ r. So K-rational r-planes on H correspond to K-points of W. The search of Lemma 1.1 is unchanged, with W × ℙ^r in place of W × ℙ¹ and the paper's padded ambient space. We do not claim a fixed ambient here: (C) was proved for S = W × ℙ¹ only. ∎

## 4. Remarks

- **Over ℚ.** The case K = ℚ with growing ambient space is 2612.00619, Theorem 26.1. Our package LinesOnCompleteIntersections Theorem E is its complete-intersection analogue. What is new here is every K, the fixed ambient space, and SPGI, everywhere locally soluble Fano schemes.
- **Decidable regions.**
  - Over ℝ and over K̄ the problem is decidable, by Tarski and by elimination.
  - For odd degree d and N ≥ ψ_K(d), every hypersurface over K contains K-lines, by Birch's theorem on forms of odd degree over number fields. The answer there is always yes.
  - Universality needs d large compared with N, so it stays outside Birch's range.
