# Proofs

Status: informal written proofs, not independently audited.

Conventions. A *real line* on a real hypersurface X = V(F), F ∈ ℝ[x₀..x_N] homogeneous, is an ℝ-point of F(X), i.e. a line L ⊂ P^N defined over ℝ with L ⊂ X. Equivalently, there is a real 2-plane in ℝ^{N+1} on which F vanishes. [G] is Hexagon 2612.00619.

**Lemma 0.** Let S ⊂ P^N_ℝ be closed and X ⊃ S closed with X(ℝ) = S(ℝ). Then X and S have the same real lines.

*Proof.* A real line L ⊂ X has L(ℝ) ≅ ℝP¹ ⊂ X(ℝ) = S(ℝ). L(ℝ) is Zariski dense in L, and S is closed, so L ⊂ S. The converse holds since S ⊂ X. ∎

## 1. Row 1: universality of the space of real lines

[G, Thm 2.1] holds over every infinite field K, in particular K = ℝ. For W projective over ℝ it gives a smooth hypersurface X/ℝ with F(X) ≅ W and universal line W × P¹ embedded in X. Taking ℝ-points gives F(X)(ℝ) = W(ℝ), and the union of real lines is the image of W(ℝ) × ℝP¹, a closed embedding into X(ℝ).

**Corollary 1.1.** Let M be a compact smooth manifold. By the Nash–Tognoli theorem in the form of Akbulut–King, M is diffeomorphic to a nonsingular real algebraic set V ⊂ ℝ^n that is projectively closed. That is, the Zariski closure W₀ of V in P^n_ℝ has W₀(ℝ) = V, and W₀ is smooth along V. Resolve the singularities of W₀ (Hironaka, over ℝ). The centres lie over the singular locus, which has no real points, so the resolution W → W₀ is an isomorphism over a neighbourhood of W₀(ℝ). Then W is smooth and projective with W(ℝ) ≅ V ≅ M. By row 1, M ≅ F(X)(ℝ) with F(X) ≅ W smooth. ∎

## 2. Row 2: odd degree forces real lines

Let U be the tautological rank-2 bundle on G = Gr_ℝ(2, N+1) (dim 2N − 2). A real form F of degree d gives a continuous section s_F of E_d = Sym^d U^∨, whose zeros are the real lines on V(F). For d = 2N − 3, rank E_d = 2N − 2 = dim G.

**Proposition 2.1.** For d = 2N − 3 and N ≥ 2, the top Stiefel–Whitney number ⟨w_{2N−2}(E_d), [G]⟩ ∈ ℤ/2 is 1. Hence every continuous section of E_d has a zero, and every real hypersurface of degree 2N − 3 in P^N (any F, including F = 0) contains a real line.

*Proof.* For a section transverse to the zero section, the number of zeros mod 2 is ⟨w_top(E_d), [G]⟩. This holds for every real vector bundle of rank dim G over a closed manifold, with no orientability needed. Finashin–Kharlamov (arXiv:1112.3851) prove that for a generic real F of degree 2N − 3, the real lines counted with their intrinsic signs ±1 number (2N − 3)!!. They are finitely many and the section is transverse at each. The signed count is congruent mod 2 to the unsigned count, and (2N − 3)!! is odd, so w_top(E_d) ≠ 0. A nowhere-vanishing section would make w_top = 0, so every section vanishes somewhere. ∎

(For N = 3 this is the classical fact that every real cubic surface contains a real line.)

**Corollary 2.2.** Let d be odd and N ≥ (d + 3)/2. Every real hypersurface V(F) ⊂ P^N of degree d contains a real line.

*Proof.* Put N′ = (d + 3)/2, so d = 2N′ − 3. Choose any real linear subspace Π ≅ P^{N′} ⊂ P^N. The restriction F|_Π is a real form of degree d on Π, possibly zero. By Proposition 2.1 it vanishes on a real line L ⊂ Π, and then L ⊂ V(F). ∎

For even d the form x₀^d + … + x_N^d has V(F)(ℝ) = ∅, hence no real line.

## 3. Row 3: the even-degree dichotomy

Input: a dense integer form F of degree d in N + 1 variables. REAL-LINE_d asks whether V(F) has a real line.

**Membership in ∃ℝ (every d, dense or sparse).** V(F) has a real line iff there are u, v ∈ ℝ^{N+1} and t ∈ ℝ with

  F(u + j v) = 0 (j = 0, …, d),  F(v) = 0,  t · Σ_{a<b} (u_a v_b − u_b v_a)² = 1.

The first d + 2 equations say the binary form F(su + tv) of degree d has d + 2 zeros on ℝP¹, hence vanishes. The last says u, v are independent. Each F(u + j v) is a polynomial-size arithmetic formula: substitute the linear combinations into the given F. This is an ETR instance of polynomial size.

**d = 2.** A real quadric q contains a real line iff ℝ^{N+1} has a 2-dimensional subspace isotropic for q. The maximal isotropic dimension is n₀ + min(n₊, n₋), where (n₊, n₋, n₀) is the inertia. Exact symmetric Gaussian elimination over ℚ computes the inertia in polynomial time.

**d odd.** If N ≥ (d + 3)/2 the answer is yes (Corollary 2.2). Otherwise N < (d + 3)/2 is bounded in terms of the fixed d. The input then has a fixed number of variables and a fixed degree, and the ETR sentence above has a bounded number of variables (2N + 3) and bounded degree. Renegar's algorithm decides it in time polynomial in the bit size.

**Theorem 3.1.** For every even d ≥ 4, REAL-LINE_d is ∃ℝ-hard under polynomial-time many-one reductions, and therefore ∃ℝ-complete.

*Proof.* Source problem: given f ∈ ℤ[x₁..x_n] as a list of monomials (exponents in unary), decide whether f has a zero in [−1, 1]^n. This is ∃ℝ-complete (Schaefer 2013, Lemma 3.9; Schaefer–Cardinal–Miltzow, Thm 2.4).

Step 1: a projective scheme W cut by quadrics with W(ℝ) ≠ ∅ iff the instance is yes, and with no real points at infinity. Use homogeneous coordinates x₀, x_i, y_i (1 ≤ i ≤ n) and, for each monomial x^α = x_{i₁} ⋯ x_{i_k} of f (repeated indices listed), gate coordinates p_{α,1}, …, p_{α,k} and slacks q_{α,1}, …, q_{α,k}. Impose:

- x_i² + y_i² = x₀² for all i;
- p_{α,1} x₀ = x_{i₁} x₀ (i.e. p_{α,1} = x_{i₁} after x₀ = 1), and p_{α,l} x₀ = p_{α,l−1} x_{i_l} for l ≥ 2;
- p_{α,l}² + q_{α,l}² = x₀² for all α, l;
- (Σ_α c_α p_{α,k(α)} + c₀ x₀) · v = 0 for every coordinate v, where c₀ is the constant term.

All are quadrics; the last family generates the same ideal sheaf as the linear form, because multiplying by all coordinates is harmless (cf. [G, §13]).

Real points. If x₀ = 0, the first and third families force x_i = y_i = p = q = 0, so there is no real point. If x₀ = 1, then x ∈ [−1, 1]^n, the gates compute the monomials, and every gate value lies in [−1, 1] because it is a product of numbers in [−1, 1]. So the slacks q exist, the y_i exist, and the last equation says f(x) = 0. Hence W(ℝ) ≠ ∅ iff f has a zero in the cube. W has poly(size f) coordinates and equations.

Step 2: S = W × P¹. Embed by O(2) ⊠ O(1) (Veronese of degree 2, then Segre), with coordinates z_{ab,i} = ξ_a ξ_b u_i, where ξ runs over all homogeneous coordinates of the ambient P^M of W. The image of P^M × P¹ is cut out by binomial quadrics in z. For each quadric Q(x) of W and i ∈ {0, 1}, Q(x) u_i is a *linear* form in z. These linear forms and binomials generate the ideal sheaf of S. By [G, §2.1] with a = 2, F(S) = W, so the real lines of S are W(ℝ).

Step 3: one quartic. Let γ₁, …, γ_t be the generators (linear forms and binomial quadrics) and Σ_z := Σ z_{ab,i}². Put

  F := Σ_{deg γ = 1} γ² · Σ_z + Σ_{deg γ = 2} γ²,

a form of degree 4. At a real point z ≠ 0 we have Σ_z > 0, so F(z) = 0 iff all γ(z) = 0. Hence V(F)(ℝ) = S(ℝ), and by Lemma 0 V(F) and S have the same real lines, namely W(ℝ). For even d ≥ 6 use F · Σ_z^{(d−4)/2}, which has the same real zero set. The dense coefficient vector has O(dim⁴) entries, computed in polynomial time.

So f has a zero in the cube iff V(F) has a real line. ∎

**Row 4: N fixed.** For fixed N, the ETR sentence above has 2N + 3 variables, d + 3 equations of degree ≤ max(d, 4), and bit size polynomial in the input. Renegar's algorithm runs in time (#eq · deg)^{O(#var)} · poly(bits), which is polynomial for fixed N.

## 4. Row 5: smooth sparse hypersurfaces

Apply Theorem 4 of ComplexityOfDetectingLinesOnSmoothHypersurfacesOverTheComplexNumbers to the quadric system W of Step 1. Its forms have degree ≤ 2, as required there. It outputs a sparse integer F of degree 2N + 1 with the following properties.
- (A) Always, S = W × P¹ ⊂ V(F), so W(ℝ) ≠ ∅ implies a real line.
- (B) With probability ≥ 1 − 2^{−j}, V(F) is smooth and every complex line lies in S. Then the real lines are exactly F(S)(ℝ) = W(ℝ).

So SMOOTH-REAL-LINE (sparse) is ∃ℝ-hard under randomised reductions. Yes-instances are always mapped correctly, and no-instances are mapped to smooth no-instances with probability ≥ 1 − 2^{−j}. Membership in ∃ℝ is as above, since the sparse F is given by a polynomial-size formula. ∎

Remark. The degree here, 2N + 1, is odd but larger than 2N − 3, so Corollary 2.2 does not apply. The hardness lives just above the forcing range, as over ℂ.
