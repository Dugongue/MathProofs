# One-commutator systems in class-two groups, and the fibre form of the law: proofs

Status: informal, not independently audited. Proved modulo Diekert–Elder (arXiv 1701.03297, Theorem 14.2) where decidability is claimed.

## 0. Setting
G is a finitely generated group of nilpotency class 2, γ_2 = [G, G] ≤ Z(G), Ḡ = G/Z(G), and β : Ḡ × Ḡ → γ_2, β(x̄, ȳ) = [x, y], the (well-defined, ℤ-bilinear, alternating) commutator form (CommutatorInterfaceForGroupEquations, §1). A *one-commutator system* is a finite set of equations [s, s′] = c, where each of s, s′ is an unknown or a constant of G and c ∈ G is a constant. A *two-commutator system* allows [s_1, s_1′][s_2, s_2′] = c. Since commutators depend only on classes in Ḡ and every class lifts (Lemma 1.1 there), a one-commutator system over G is solvable iff the β-system β(x̄, ȳ) = c, with constants replaced by their classes, is solvable in Ḡ (and unsolvable if some c ∉ γ_2).

## 1. Cyclic commutator subgroup: a complete dichotomy

### Theorem 1.1
Let γ_2(G) be infinite cyclic. Then Ḡ ≅ ℤ^{2m} for some m ≥ 1 and β is a nondegenerate alternating form of rank 2m with values in γ_2 ≅ ℤ, and:
1. m = 1 ⇒ one-commutator systems over G are decidable;
2. m ≥ 2 ⇒ there is one fixed coefficient-free one-commutator system with right sides z^{c} (z a generator of γ_2, c from a fixed finite set) except two right sides z^{Ne}, z^{Nn} (N a fixed positive integer), which is solvable iff n ∈ W_e;
3. for every m ≥ 1, two-commutator systems have such a fixed universal system.

*Proof.* If x̄ ∈ Ḡ has finite order k then β(x̄, ȳ)^k = β(x̄^k, ȳ) = 1, so β(x̄, ȳ) = 1 for all ȳ (γ_2 torsion-free), so x ∈ Z(G) and x̄ = 1: Ḡ is torsion-free, hence ℤ^q. β has trivial radical by definition of Z(G), so it is a nondegenerate alternating form on ℤ^q, q = 2m, m ≥ 1 since G is not abelian.

(1) m = 1: β = d·det for some d ≥ 1 in a basis of Ḡ. The β-system is a system det(x̄, ȳ) = c/d (unsolvable if d ∤ c), with unknowns and constant vectors, one family or two. Theorem A of RankTwoIntegerMatrixCompletionIsDecidable handles it (its reduction treats every equation det(x, y) = c through A_i^{−1}B_j ∈ L(c), whether x, y belong to the same family or not; a constant vector k = hKe_1 enters as the constant matrix K).

(2) m ≥ 2: β has rank ≥ 4 ≥ 3. Take the fixed universal pattern Γ_β of RankLawForIntegralBilinearForms, Theorem 2.1, for the cross form β on Ḡ × Ḡ, with its row unknowns and column unknowns as distinct group unknowns. Each equation β(u, v) = c becomes [x_u, y_v] = z^{c}; by §0 the group system is solvable iff Γ_β is. N = d_1d_2d_3 from that theorem.

(3) Two-term β-systems over any nonzero integral form have a fixed universal pattern (ThreeMechanismsPhaseDiagram, Theorem 1.1); translate each term into a commutator. ∎

So, for the class of groups to which Duchin–Liang–Shapiro's single-equation algorithm applies (class 2, rank-one commutator subgroup): a *single* equation is always decidable (DLS, arXiv 1401.2471), *systems of one-commutator equations* are decidable exactly when G/Z(G) ≅ ℤ², and *systems of two-commutator equations* are always universal. H_3(ℤ) is on the decidable side; every higher Heisenberg group H_{2m+1}(ℤ), m ≥ 2, already has a universal one-commutator system.

## 2. Free nilpotent class-two groups

Let N_n = N_{n,2} be the free nilpotent group of class 2 and rank n ≥ 2. Then Z(N_n) = γ_2(N_n), Ḡ = ℤ^n and γ_2 ≅ Λ²ℤ^n, with β(x̄, ȳ) = x̄ ∧ ȳ.

### Theorem 2.1
For every n ≥ 2, one-commutator systems over N_{n,2} are decidable.

*Proof.* By §0 we must decide systems x_i ∧ y_j = c_ij in ℤ^n with unknown and constant vectors (one family or two). Facts used:
(a) For x, y ∈ ℤ^n with x ∧ y ≠ 0, let P be the saturation of span(x, y) (a rank-2 direct summand) with basis a, b. Then a ∧ b is primitive in Λ²ℤ^n (a, b extend to a basis of ℤ^n) and x ∧ y = det_P(x, y)·(a ∧ b), det_P the determinant in the basis a, b. So a nonzero right side c must be k·ω with ω a primitive decomposable bivector, which is decidable (Plücker relations and content); then P = P_c = {v : v ∧ c = 0 in Λ³} is determined by c, both x and y lie in P_c, and det_P(x, y) = ±k (the sign fixed by an orientation of P_c).
(b) x ∧ y = 0 iff x, y are linearly dependent.

*Step 1.* Reject if some nonzero c_ij is not of the form k·ω as in (a), if an equation between constants fails, or if a constant occurs in an equation with right side c ≠ 0 without lying in P_c. Every unknown occurring only in equations with right side 0 is set to 0; this satisfies all its equations, and they are deleted. Every remaining unknown x occurs in some equation with c ≠ 0, so x ≠ 0 and x ∈ P_c for every such c.

*Step 2.* If a remaining unknown x lies in two distinct planes P_c, P_{c′}, then x ∈ P_c ∩ P_{c′}, which is 0 (reject) or a line ℤp. Then x = λp with λ ≠ 0, and from any of its nonzero equations, x ∧ y = λ(p ∧ y) = c gives λ | content(c): finitely many guesses, after which x is a constant. Likewise a zero equation x ∧ y = 0 between remaining unknowns in different planes P ≠ P′ forces both onto the line P ∩ P′ (both are nonzero): finitely many guesses, both become constants. A zero equation x ∧ k = 0 with a constant k ∉ P_x (k ≠ 0) forces x onto P_x ∩ ℚk: finitely many guesses. Repeat until stable (each step turns an unknown into a constant).

*Step 3.* Now every remaining unknown lies in exactly one plane P, and every remaining equation involves only unknowns and constants of one plane: either x ∧ y = c with c ∈ ℤω_P (i.e. det_P(x, y) = k), or x ∧ y = 0 with both in P (det_P(x, y) = 0), or the same with one side a constant of P. In the basis of P these are systems of determinant equations with constants, decidable by Theorem A (with constants, as in Theorem 1.1(1)). Distinct planes share no unknown, so the system is solvable iff every plane system is, for one of the finitely many guesses. ∎

### Theorem 2.2
For every n ≥ 2 there is a fixed two-commutator system over N_{n,2}, with constants, realising every c.e. set through two right sides.

*Proof.* Write a_1, a_2 for the first two generators, e_1, e_2 their classes. The one-commutator equation [x, a_1] = [a_2, a_1]^k forces x̄ = (x_1, k, 0, …, 0) with x_1 free (x̄ ∧ e_1 = Σ_{b ≥ 2} x_b e_b ∧ e_1); similarly [y, a_2] = [a_1, a_2]^k forces ȳ = (k, y_2, 0, …, 0). So integers s can be carried by R(s) = (s, 1, 0, …) and C(s) = (1, s, 0, …). With det = det on span(e_1, e_2): det(R(s), C(t)) = st − 1, det(R(s), e_2) = s, det(e_1, C(t)) = t. Hence with at most two commutators per equation we have: z = st + κ ([R(s), C(t)][R(z), a_2]^{±1} = constant), t = ±s + κ ([R(s), a_2][a_1, C(t)] = constant), and pins s = κ, s = e, s = n ([R(s), a_2] = constant). Products, two-variable linear relations and pins give addition by Robinson's identity (ThreeMechanismsPhaseDiagram, Theorem 1.1) and hence the universal system 𝒮 of FixedObjectUniversalityForDecisionProblems, Lemma 1.1. ∎

(Systems with arbitrarily many commutators per equation are undecidable in every N(2, q): Duchin–Liang–Shapiro, Theorem 4, which we opened; their equations have many commutator factors.)

### Remark 2.3 (central quotients)
H_5(ℤ) is the quotient of N_{4,2} by the central subgroup ker(ω), ω : Λ²ℤ⁴ → ℤ the symplectic functional. One-commutator systems are decidable in N_{4,2} (Theorem 2.1) and universal in its central quotient H_5(ℤ) (Theorem 1.1(2)). So decidability of one-commutator systems does not pass to central quotients: a scalar shadow of a vector-valued form can be harder than the form, because one prescribed value of ω constrains a pair far less than one prescribed value of ∧.

## 3. The fibre form of the law

### 3.1 The global symmetry-group law is refuted
A tempting form of the law: "a one-term bilinear problem is decidable iff the automorphism group of the form acting on the unknowns is virtually free". For ∧ on ℤ³ (that is, N_{3,2}) the automorphism group contains GL_3(ℤ) (x ↦ gx, c ↦ Λ²g·c), which is not virtually free, yet one-commutator systems are decidable (Theorem 2.1). What the proof uses is the group acting on a *nonzero fibre* {(x, y) : x ∧ y = c}: it lives in the stabiliser of the plane P_c, acting on P_c through SL_2(ℤ), which is virtually free.

### 3.2 The fibre picture
For a bilinear map β : U × V → W over ℤ and c ≠ 0, let F_c = {(x, y) : β(x, y) = c} and let s(c) be the rank of the span of the vectors occurring in F_c.
- Scalar forms of rank ρ: s(c) = ρ; decidable iff ρ ≤ 2 (RankLawForIntegralBilinearForms).
- ∧ on ℤ^n: s(c) = 2 for every c ≠ 0; decidable (Theorem 2.1).
- Direct sums of forms of rank ≤ 2 (e.g. H_3(ℤ) × H_3(ℤ)): equations split into independent rank-2 systems; decidable.
- Matrix multiplication M_2(ℤ) × M_2(ℤ) → M_2(ℤ): s(c) = 4 for invertible c, yet one-term systems X_iY_j = C_ij are block-patterned rank-2 integer completions (rows of the X's against columns of the Y's), hence decidable by Theorem A. So s(c) ≤ 2 is not necessary.
- Roman'kov (J. Group Theory 19 (2016), as quoted by Levine, arXiv 2009.10651, introduction; we have not opened Roman'kov's paper) gives a finitely generated class-2 group in which single equations [X_1, X_2] = g are undecidable. In the language above this is a vector-valued β whose *fibre membership problem* (is c in the image?) is undecidable: a single equation, not a system, is already universal-type. So for vector-valued forms the law must contain the fibre problem itself, not only a rank.

### Question 3.3
For vector-valued β, is the following true: one-term β-systems are decidable iff (i) fibre membership is decidable and (ii) every nonzero fibre lies, after the substitutions allowed by one-term equations, in a product of rank-2 scalar pieces (as for ∧, direct sums and M_2)? We do not have a precise formulation that we can prove; the cases above are the evidence, and the scalar case (cyclic commutator subgroup) is settled by Theorem 1.1.
