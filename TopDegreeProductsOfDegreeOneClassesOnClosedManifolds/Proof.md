# Proofs

Notation as in README §2. "Rank law" means RankLawForIntegralBilinearForms (3c0fe10). It provides:
- (RL-U) for every integral bilinear map B : ℤ^a × ℤ^c → ℤ of rank ≥ 3, a fixed *cross pattern*: unknowns u_1, …, u_s ∈ ℤ^a and v_1, …, v_t ∈ ℤ^c, prescriptions B(u_i, v_j) = Π_ij on a fixed set of pairs, all Π_ij fixed except two that are linear in (e, n), solvable iff n ∈ W_e (Thm 2.1);
- (RL-D) decidability of cross systems for every B of rank ≤ 2 (Thm 1.1), and of one-family systems for rank ≤ 2 forms in the cases listed there (Thm 1.2, 4.1), modulo Diekert–Elder.

## Lemma 1

Let v ∈ ℤ^n, n ≥ 2. If v = 0 take p_1 = 0. Otherwise v = g·v′ with g ≥ 1 and v′ primitive. The functional x ↦ ⟨x, v′⟩ is onto ℤ, so ℤ^n = ℤw ⊕ L with ⟨w, v′⟩ = 1 and L = v′^⊥ free of rank n − 1. Let p_1, …, p_{n−1} be a basis of L. Then (w, p_1, …, p_{n−1}) is a basis of ℤ^n, so det(w, p) = ±1.

The vector ×(p) is integral, because its coordinates are (n−1)-minors. It is orthogonal to each p_k, since det(p_k, p) = 0. So it lies in L^⊥ ∩ ℤ^n = ℚv′ ∩ ℤ^n = ℤv′. Write ×(p) = k·v′. Then ±1 = det(w, p) = ⟨w, ×(p)⟩ = k. Replacing p_1 by ±g·p_1 gives ×(p) = v. ∎

## Decomposable forms: normal form

Let ω ≠ 0 be an alternating integral n-form on ℤ^b with ω ⊗ ℚ decomposable. Its radical R = {x : ω(x, ·, …, ·) = 0} is saturated, since it is the kernel of a map into a torsion-free group. It has corank n, because over ℚ, ω = α_1 ∧ … ∧ α_n with independent α_i, and R ⊗ ℚ = ∩ ker α_i. So π : ℤ^b → ℤ^b/R ≅ ℤ^n is onto, and ω descends to a nonzero alternating n-form on ℤ^n. That form equals m·det for some integer m ≠ 0. Hence ω(x_1, …, x_n) = m·det(πx_1, …, πx_n).

## Theorem 1

Take the cross pattern (RL-U) for the standard pairing ⟨·,·⟩ on ℤ^n, which has rank n ≥ 3. Form the table 𝒯 in unknowns u_i ∈ ℤ^b and p_{j,1}, …, p_{j,n−1} ∈ ℤ^b with prescriptions

  ω(u_i, p_{j,1}, …, p_{j,n−1}) = m·Π_ij on the pattern's pairs (i, j).

*From 𝒯 to the pattern.* Put ū_i = πu_i and v_j = ×(πp_{j,1}, …, πp_{j,n−1}). Then m⟨ū_i, v_j⟩ = m·det(ū_i, πp_j) = m·Π_ij. Since m ≠ 0, the pattern is solved.

*From the pattern to 𝒯.* Given (ū, v), use Lemma 1 to write v_j = ×(q_{j,1}, …, q_{j,n−1}) with q ∈ ℤ^n. Lift ū_i and q_{j,k} along the surjection π. The prescriptions of 𝒯 then hold.

So 𝒯 is solvable iff n ∈ W_e. No constants are used. The two variable entries remain linear in (e, n), after multiplication by the fixed m. ∎

## Theorem 2

If ω = 0, every prescription reads 0 = c. Now let ω ≠ 0. Pick c_1, …, c_n ∈ ℤ^b with ω(c) ≠ 0 and set η(x, y, z) = ω(x, y, z, c_4, …, c_n). This is a nonzero alternating integral 3-form. CupProductGates Theorem A, parts 2 and 3, gives a universal η-table with at most one constant. Its proof uses only the form, not the manifold (that package's consequences table says so explicitly). Every η-prescription is an ω-prescription with the constants c_4, …, c_n. So at most (n − 3) + 1 = n − 2 constants are used. ∎

## Corollary 1

- n = 1: H¹ = ℤ and ω(x) = x, so the prescriptions are x_i = c, which is trivial.
- n = 2: this is the intersection form on H¹ of a surface, symplectic of rank 2g. RankLaw 4.1 makes it decidable for g ≤ 1 and universal for g ≥ 2.
- n ≥ 3: ω_M is an alternating integral n-form. If it is nonzero, Theorem 2 applies, and Theorem 1 applies when it is decomposable over ℚ. If it is zero, the problem is trivial.
- A nonzero alternating n-form needs b_1 ≥ n. When b_1 = n, the space Λ^n is one-dimensional, so the form is decomposable.
- T^n: ω = det (H*(T^n) is the exterior algebra).
- A nilmanifold G/Γ with G non-abelian has b_1 = dim(G/[G, G]) < n.
- A simply connected M has b_1 = 0. ∎

## Corollary 2

Let X be compact Kähler of complex dimension d, so n = 2d. Then

  H¹(X; ℂ) = H^{1,0} ⊕ H^{0,1}, with H^{0,1} the complex conjugate of H^{1,0}.

The product of 2d degree-one classes lies in H^{2d}(X; ℂ) = H^{d,d}. Expand each class into its (1,0) and (0,1) parts. Only the terms with exactly d factors of type (1,0) and d of type (0,1) survive. So ω_X ⊗ ℂ ≠ 0 iff some α_1 ∧ … ∧ α_d ∧ β̄_1 ∧ … ∧ β̄_d ≠ 0 in cohomology, with α_i, β_i holomorphic 1-forms.

- If every product α_1 ∧ … ∧ α_d of holomorphic 1-forms vanishes as a form, then all such terms vanish.
- If some η = α_1 ∧ … ∧ α_d ≠ 0, then η is a nonzero holomorphic d-form. In that case i^{d²} ∫_X η ∧ η̄ > 0, so the class of η ∧ η̄ is nonzero. Holomorphic forms are harmonic and closed, so this is a cohomology statement.

Some wedge of d holomorphic 1-forms is nonzero iff the differential of the Albanese map alb : X → Alb(X) has rank d somewhere. The pullbacks of the translation-invariant 1-forms on Alb(X) are exactly H^{1,0}. Rank d somewhere is equivalent to alb being generically finite onto its image, i.e. maximal Albanese dimension.

Finally, ω_X ⊗ ℂ ≠ 0 iff ω_X ≠ 0 on the lattice H¹(X; ℤ)/torsion, which spans H¹(X; ℂ). Since d ≥ 2 gives n ≥ 4 ≥ 3, Corollary 1 applies.

Examples:
- complex tori: alb = id;
- C_1 × … × C_d with g(C_i) ≥ 1: alb is finite onto its image;
- ℂP^d and K3: q = 0;
- q < d: the image of alb has dimension ≤ q < d. ∎

## Theorem 3

Poincaré duality over ℤ makes F^p × F^{n−p} → ℤ, (x, y) ↦ ⟨x ∪ y, [M]⟩, a perfect pairing of free groups of rank b_p. When p ≠ n − p the unknowns of degree p and n − p are of different sorts, and an instance is literally a cross system for a bilinear form of rank b_p. Apply (RL-D) for b_p ≤ 2 and (RL-U) for b_p ≥ 3. Unknowns that occur in no prescription are irrelevant. An unknown may occur in several prescriptions; cross systems allow this. ∎

## Theorem 4

(a) With the constants inserted, every prescription of the cross pattern (RL-U) for B = T_p(…, ·_i, …, ·_j, …) is a prescription of Π(M; p).

(b) This is Theorem 2 applied to the 3-form that remains.

(c) Write T = λ·ℓ_1 ⊗ … ⊗ ℓ_r with ℓ_i : F^{p_i} → ℤ and λ ≠ 0. Each prescription reads λ·∏_k ℓ_{i_k}(x_k) = c, where x_k is the unknown or constant in slot k. Decide an instance as follows.
- For each prescription with c ≠ 0, every factor ℓ(x) is a nonzero divisor of c/λ, which leaves finitely many choices.
- For each prescription with c = 0, choose one slot whose factor vanishes.
- Each combination of choices is a finite system of linear equations ℓ_i(x) = t over the free groups F^{p}. Integer linear systems are decidable (Smith normal form).

The instance is solvable iff one of the finitely many linear systems is solvable. (In particular, the problem is in NP when the values are given in unary.) ∎

## Corollary 3

- ℂP³: F² = ℤh and h³ = 1, so μ(x, y, z) = xyz is rank one, and Theorem 4(c) applies.
- (ℂP¹)³: F² = ℤa ⊕ ℤb ⊕ ℤc with a² = b² = c² = 0 and abc = 1. So μ(x, y, z) = Σ_{σ ∈ S_3} x_{σ1} y_{σ2} z_{σ3}. Contracting with z = a + b + c gives B(x, y) = Σ_{i ≠ j} x_i y_j, with matrix J − I. Its determinant is 2, so the rank is 3. Theorem 4(a) applies with one constant.
- ℂP³ # ℂP³ # ℂP³: μ = Σ x_i y_i z_i, and the contraction by (1, 1, 1) is the identity, of rank 3. ∎

## Theorem 5

- 4-forms. Let ω be an alternating integral 4-form. If ω(c_1, c_2, c_3, c_4) ≠ 0, then the contraction by c_4 is a nonzero 3-form, and Theorem 2 applies with n = 4. The decomposable case is Theorem 1.
- Complexity of T³. Fix the constant a = e_3. The form B(u, q) = det(u, e_3, q) is a nonzero integral bilinear form of rank 2. FeasibleManinBilinearSystems (0eaa0f3), as summarised in the round-one index, shows: for every nonzero integral bilinear B, one-term B-systems with unknowns in a box are NP-complete. Membership in NP is clear for boxed unknowns. ∎

## Remarks on sharpness

- Theorem 1 needs decomposability only to make the dual slot exhaustive. For ω = ω_1 ∧ ω_2 on Σ₂ × Σ₂ the n − 1 free slots do not fill ℤ^b. Whether a constant-free table exists is open.
- Theorem 4 leaves exactly the forms whose two-slot contractions all have rank ≤ 2 and which are not rank one. For symmetric cubics these are the cones over binary cubics and a few degenerate "ℓ · Q" types. This is the cohomological face of Conjecture G.
