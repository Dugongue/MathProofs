# Generic solvability of random bilinear (Manin) systems over C and R

Written proof, not independently audited.

## 0. Setting

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p. A B-system of shape (I, J, R) has unknowns u_1, …, u_I ∈ k^m and v_1, …, v_J ∈ k^n and R rows

 Σ_{i ≤ I, j ≤ J} a^{(q)}_{ij} B(u_i, v_j) = c_q,  a^{(q)}_{ij} ∈ Z, c_q ∈ Z^p (q = 1, …, R),

with k = C or R. Over C (and over every nonzero commutative C-algebra) Manin's problem is polynomial-time equivalent to the Nullstellensatz problem HN for every nonzero B (companion package ManinBilinearProblemOverFieldsAndFunctionRings). Over R it lies between HN and ∃R, depending on the archimedean places of the centre of B.

**Distribution.** Height box H: all a^{(q)}_{ij} and all coordinates of the c_q independent and uniform in {−H, …, H}; density means H → ∞ at fixed (B, I, J, R).

**Tensor form.** Write A: k^{IJ} → k^R for the coefficient map, (AY)_q = Σ a^{(q)}_{ij}Y_{ij}, and view B as a linear map k^m ⊗ k^n → k^p. Then the system says

 (A ⊗ B)(U ⊗ V) = c ∈ k^R ⊗ k^p,  U = (u_i) ∈ k^I ⊗ k^m, V = (v_j) ∈ k^J ⊗ k^n.

So the solvable right-hand sides form the image of the rank-one (Segre) cone of (Im) × (Jn) matrices under the linear map A ⊗ B. Write Φ_A(U, V) = (A ⊗ B)(U ⊗ V). Let r_L, r_R be the dimensions of the left and right radicals of B over C, m' = m − r_L, n' = n − r_R, and let G_B = {(g, h) ∈ GL_{m'} × GL_{n'} : β(gu, hv) = β(u, v)} be the autotopy group of the induced nondegenerate map β on the radical quotients.

## 1. Zero–one law over C and the generic bit

**Theorem 1.1 (PROVED).** Over C, the density of solvable systems of shape (I, J, R) tends to b(B, I, J, R) ∈ {0, 1} at rate O(1/H), where b = 1 iff Φ_A: C^{Im} × C^{Jn} → C^{Rp} is dominant for generic A, iff the Jacobian of Φ_A has rank Rp at a generic point (A, U, V).

*Proof.* The joint map (A, U, V) ↦ (A, Φ_A(U, V)) has constructible image in the (A, c)-space. By the zero–one law of the companion package RandomNullstellensatzInstancesAndSmalesSeventeenthProblem (Theorem 1.1), the density is 0 or 1 according to whether this image is dense, i.e. whether Φ_A is dominant for generic A. Dominance of a morphism of irreducible varieties is equivalent to full generic rank of its differential (characteristic 0). ∎

**Computing b.** Evaluating the Jacobian at a random integer point modulo a random prime gives, in randomised polynomial time in (B, I, J, R) (unary), a rank that is ≤ the generic rank, with equality with high probability. Full rank at the sampled point *certifies* b = 1 (one-sided). So the coarse algorithm "answer b" is available in randomised polynomial time even when the shape is part of the input.

## 2. Necessary conditions, and a naive count killed

**Proposition 2.1 (PROVED).** If b = 1 then:
(a) the values of B span C^p (otherwise every c_q must lie in a proper subspace, which a random c avoids);
(b) Rp ≤ min(I, RJ)·m' + J n' − 1 and Rp ≤ I m' + min(J, RI)·n' − 1;
(c) if I ≥ m' or J ≥ n', then Rp ≤ I m' + J n' − dim G_B.

*Proof.* (b) Φ_A(U, V)_q = Σ_j B(w_{qj}, v_j) with w_{qj} = Σ_i a^{(q)}_{ij}u_i. So Φ_A factors through the linear map U ↦ (w_{qj}) mod left radical, whose rank is ≤ min(I, RJ)·m', followed by a map invariant under (w, V) ↦ (λw, λ^{−1}V) and under right-radical translations of the v_j. The image therefore has dimension ≤ min(I, RJ)m' + Jn' − 1. The other inequality is symmetric. (c) Φ_A is constant on the orbits of G_B acting by (u_i, v_j) ↦ (g u_i, h v_j) on the radical quotients, and on radical translations. If I ≥ m', generic u_i span the left quotient, so g u_i = u_i for all i forces g = 1; then β(u, hv) = β(u, v) for all u forces (h − 1)v ∈ right radical = 0, so h = 1. Hence generic orbits have dimension dim G_B, and the generic fibre has dimension ≥ I r_L + J r_R + dim G_B. Similarly if J ≥ n'. ∎

**KILLED: "b = 1 iff Rp ≤ I m' + J n' − dim G_B".** Take B(u, v) = u·v with u ∈ C (m = 1) and v ∈ C² (n = p = 2), so G_B = {(λ, λ^{−1}·1)} has dimension 1 and there are no radicals. Take J = 1, R = 2 and any I ≥ 3. The count gives Rp = 4 ≤ I + 2 − 1. But the rows read α_q(u)·v = c_q with α_q(u) = Σ_i a^{(q)}_i u_i scalar, so c_1 and c_2 must be parallel, which fails for random c: b = 0. Proposition 2.1(b) detects this, since min(I, RJ) = 2 gives 2 + 2 − 1 = 3 < 4.

## 3. Exact thresholds

**Theorem 3.1 (scalar B; PROVED).** For B(u, v) = uv (m = n = p = 1), b = 1 iff R ≤ I + J − 1.

*Proof.* Here Φ_A = A ∘ Seg with Seg(u, v) = uv^T, whose image is the irreducible cone X of I × J matrices of rank ≤ 1, of dimension I + J − 1. If R > I + J − 1, A(X) has dimension < R. If R ≤ I + J − 1, fix a smooth point x ∈ X with tangent space T_x X of dimension I + J − 1 ≥ R. The set of linear maps A: C^{IJ} → C^R whose restriction to the fixed subspace T_x X is surjective is nonempty and Zariski open, so for generic A the differential of A|_X at x is surjective and A|_X is dominant. ∎

**Theorem 3.2 (étale B; PROVED).** Let K be a commutative semisimple Q-algebra of dimension k (e.g. a number field) and B the multiplication of an order of K in a Z-basis (m = n = p = k). Over C, b = 1 iff R ≤ I + J − 1.

*Proof.* K ⊗ C ≅ C^k through the k embeddings σ_1, …, σ_k. This is a linear change of coordinates, invertible over C, on u, v and on the target, and it turns B into coordinatewise multiplication. The system becomes k independent scalar systems Σ a^{(q)}_{ij} σ_t(u_i)σ_t(v_j) = σ_t(c_q), with the *same* integer matrix A and right-hand sides (σ_t(c_q))_{t,q}, an invertible linear image of the random c. It is solvable iff each scalar system is. The joint map is the product of k copies of the scalar Φ_A, so it is dominant iff the scalar one is (Theorem 3.1). ∎

**Theorem 3.3 (scalar-times-vector; PROVED).** For B(u, v) = u·v with u ∈ C and v ∈ C^n (m = 1, p = n), b = 1 iff R ≤ J, or (n ≤ J and n(R − J) ≤ I − 1).

*Proof.* Let W_i be the J × R matrix (a^{(q)}_{ij})_{j,q} and W(u) = Σ_i u_iW_i; let V be the J × n matrix with rows v_j and C the n × R matrix with columns c_q. The system is V^T W(u) = C. If R ≤ J, W(u) has rank R for generic A and suitable u, and V^T W(u) = C is solvable for every C. If R > J, the rows of C must lie in the row space of W(u), of dimension ≤ J: impossible for random C if n > J. If n ≤ J, the J-dimensional row spaces of W(u) form a family of dimension ≤ I − 1 in the Grassmannian Gr(J, R), and those containing the row space of C (a random n-dimensional space) form a Schubert condition of codimension n(R − J). So b = 0 if n(R − J) > I − 1. Conversely let n(R − J) ≤ I − 1 and compute the differential of (u, V) ↦ V^T W(u) at a convenient point. Take u = e_1 and W_1 = [I_J | 0], so the row space P of W(u) is the first J coordinates. The differential is (u̇, V̇) ↦ V̇^T W_1 + V^T W(u̇). The first term fills all n × R matrices with rows in P; modulo these, the second term is u̇ ↦ Σ_{i ≥ 2} u̇_i V^T Y_i, where Y_i is the last R − J columns of W_i. With V of rank n, V^T maps J × (R − J) matrices onto n × (R − J) matrices, so we can choose Y_2, …, Y_I with V^T Y_i spanning C^{n(R−J)}, since I − 1 ≥ n(R − J). The differential is then surjective at this point, so the generic rank is full and b = 1. ∎

**Remark (the dimension bounds are not sufficient).** For scalar and étale B the bound of Proposition 2.1(c) is sharp. For scalar-times-vector it is not, and neither is (b): with J = 2, n = 3, R = 3 and I ≥ 6, all three inequalities of Proposition 2.1 hold (9 ≤ 11, 9 ≤ I + 5, 9 ≤ I + 5), but n > J < R, so b = 0 by Theorem 3.3. The obstruction is that the rows of C must lie in a J-dimensional subspace, which a pure dimension count does not see. A closed formula for b for every B is **OPEN**. Theorem 1.1 shows b is computable, and certifiable from one side, in randomised polynomial time.

## 4. Errorless algorithms

**Theorem 4.1 (linearisation; PROVED, technique KNOWN).** If R ≥ IJ + 1, there is a deterministic polynomial-time errorless algorithm (bit model, height box) that answers NO correctly over both C and R on all but an O(1/H) fraction of instances and abstains otherwise.

*Proof.* For generic A (rank IJ), the tensor W = (B(u_i, v_j))_{ij} ∈ C^{IJ} ⊗ C^p satisfies (A ⊗ id_p)W = c, and A ⊗ id_p is injective with image of dimension IJp < Rp. If c is not in that image (checked by exact rational linear algebra) answer NO. Abstain if rank A < IJ or c lies in the image; both are proper closed conditions. ∎

The companion package BoundedBilinearSystemsAsStructuredQuadraticSystems shows that for R ≥ IJ the tensor W can be recovered and a solution found. Between the generic threshold (I + J − 1 for scalar and étale B) and IJ, certifying unsolvability is **OPEN**. Known Gröbner-basis bounds for generic bilinear systems (Faugère–Safey El Din–Spaenlehauer, degree of regularity min(I, J) + 1) give Macaulay matrices of size exponential in min(I, J) there. This is the complex analogue of the middle window of random bounded systems in the companion package RandomBoundedBilinearSystemsSharpThreshold.

## 5. Over the reals the archimedean places of B decide

**Theorem 5.1 (scalar B over R; PROVED).**
(a) If R ≤ max(I, J), the density of real-solvable systems is 1.
(b) If R ≥ I + J, it is 0.
(c) If max(I, J) < R ≤ I + J − 1, the limit density is positive.
(d) For (I, J, R) = (2, 2, 3) the limit density lies strictly between 0 and 1.

*Proof.* (a) Say R ≤ I. With v = e_1, the rows read M u = c with M = (a^{(q)}_{i1}) a random R × I matrix, of rank R off a proper closed set; then every c is attained. (b) Theorem 3.1. (c) The complex Jacobian has full rank on a nonempty Zariski-open set, which contains real points, so the real image of Φ_A contains an open set. The solvable set of (A, c) is a semialgebraic cone with nonempty interior, and the companion volume law (Theorem 1.2 there) gives a positive limit. (d) The real rank-≤ 1 2 × 2 matrices are the cone {Q = 0} for Q = det, a quadratic form of signature (2, 2). For generic A: R^4 → R^3, ker A = Rk with Q(k) ≠ 0. Then c is solvable iff the line Y_0 + Rk (with AY_0 = c) meets {Q = 0}, iff the discriminant D(Y_0) = B_Q(Y_0, k)² − Q(k)Q(Y_0) ≥ 0. Writing Y_0 = αk + Y' with Y' Q-orthogonal to k gives D = −Q(k)Q(Y'). Q restricted to k^⊥ has signature (1, 2) or (2, 1), so D is a nondegenerate indefinite form on R^4/Rk ≅ R^3. Hence the solvable c form a cone that has nonempty interior and whose complement also has nonempty interior. Averaging over A gives a limit density strictly in (0, 1). ∎

**Theorem 5.2 (étale B over R; PROVED).** Let B be as in Theorem 3.2, with K having r_1 real and r_2 complex places.
(a) If r_1 = 0 (K totally imaginary), the real density obeys the complex zero–one law: it tends to 1 if R ≤ I + J − 1 and to 0 otherwise.
(b) If r_1 ≥ 1, then at (I, J, R) = (2, 2, 3) the real density lies strictly between 0 and 1. In general it is 1 for R ≤ max(I, J) and 0 for R ≥ I + J.

*Proof.* K ⊗ R ≅ R^{r_1} × C^{r_2}, so the real system splits into r_1 real scalar systems and r_2 complex scalar systems, all with the same real A and with right-hand sides that are independent linear coordinates of c. (a) Each complex factor is a complex scalar system with real A. The set of A for which Φ_A is dominant is Zariski open and nonempty, so it contains generic real A. For such A the non-attained c lie on a proper complex hypersurface, whose real points have measure zero. For R ≥ I + J the complex image has real dimension ≤ 2(I + J − 1) < 2R. (b) The real factors behave as in Theorem 5.1(d) and the complex factors as in (a). The events concern disjoint coordinates of c, so the joint solvable set again has nonempty interior and a complement with nonempty interior. ∎

So over R the average-case behaviour of Manin's problem depends on B through its archimedean places, exactly as the worst-case class does in the companion package: a real place brings ∃R-type behaviour (densities strictly between 0 and 1, no trivial coarse rule), while totally imaginary multiplication maps give the complex zero–one law.

## 6. Self-check

- Theorem 1.1 treats A as part of the random data; the dominance criterion is for generic A, and the exceptional set in (A, c)-space is a proper closed set.
- Theorem 3.1: the tangent-space argument uses a fixed point x and generic A, which is legitimate because the set of A making the differential at x surjective is Zariski open and nonempty.
- Theorem 3.3: the specific point has W_1 = [I_J | 0], which is not generic, but lower semicontinuity of rank makes full rank at one point imply full generic rank.
- Theorem 5.1(c) needs a real point of the full-rank locus; the locus is a nonempty Zariski-open subset of a real affine space, so it has real points.
- Weakest step: Theorem 5.2(b) for general shapes. Only (2, 2, 3) is proved to have density strictly between 0 and 1; whether this holds throughout max(I, J) < R ≤ I + J − 1 is OPEN (the upper bound < 1 is the missing half).
