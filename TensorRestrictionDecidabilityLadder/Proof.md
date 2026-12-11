# Proofs

Notation as in the README. R is a field or Z. A tensor T′ ∈ R^{m1}⊗R^{m2}⊗R^{m3} has *third-mode slices* X_1, …, X_{m3} (m1×m2 matrices), and (A,B,C)·T′ has third-mode slices Σ_l C_{kl}·A X_l Bᵀ (k = 1, …, n3). Permuting modes permutes the pattern, so up to symmetry the patterns are GGG, GGM, GMM and MMM.

Σ⁰₁ means recursively enumerable; Σ⁰₁-complete is with respect to many-one reductions.

## 0. Upper bounds

Every RES_P over Q or Z asks whether a system of polynomial equations with integer coefficients has a solution in Q or in Z. The unknowns are the entries of A, B, C, together with inverse matrices A⁻¹ etc. for the G-modes, subject to A·A⁻¹ = I. Enumerating candidate solutions shows that RES_P(Q), RES_P(Z) ∈ Σ⁰₁. Over F_q a witness (A, B, C) has polynomial size, so RES_P(F_q) ∈ NP.

Hilbert's tenth problem over Z is Σ⁰₁-complete (Matiyasevich–Robinson–Davis–Putnam). Bhargava–Burungale (arXiv 2611.16130) prove that Z is Diophantine in Q. So H10(Z) ≤ H10(Q), and H10(Q) is Σ⁰₁-complete.

## 1. GGG (prior art, recorded for the ladder)

Over a number field k, Sarkisyan's theorem decides, for an explicitly given linear algebraic k-group G acting rationally on k^N and two points x, y ∈ k^N, whether y ∈ G(k)·x (stated as Theorem 4.3 of arXiv 2512.21182, which quotes Sarkisyan's Theorem 4.1). Apply this to G = GL_{n1}×GL_{n2}×GL_{n3} acting on tensors. The earlier package RationalTensorTransporters writes out the cocycle reduction for this action. Over Z, Grunewald–Segal decide orbit equality for arithmetic groups; Grochow–Qiao–Stange–Sun (arXiv 2611.00735, §1) record that this covers tensor isomorphism over Z.

## 2. MMM (prior art)

Shitov's Theorem 2 (arXiv 1611.01559) constructs, in polynomial time from polynomials f_1, …, f_p over an integral domain R, a tensor T over R and an integer r. For every integral domain S ⊇ R, the f_i have a common zero in S if and only if rank_S T ≤ r. Moreover rank_S T ≤ r ⟺ T = (A,B,C)·⟨r⟩ over S, where ⟨r⟩ is the unit tensor. Take R = Z and S = Z (Shitov's Corollary 4), or S = Q together with Section 0, to get Σ⁰₁-completeness.

## 3. GGM

### Lemma 3.1 (single-slice source)
Let T be the n×n×1 tensor with single slice N, and let T′ have slices X_1, …, X_w (n×n). Then T ∈ RES_GGM(T′) if and only if some matrix in the R-span Λ of the X_l is equivalent to N, meaning UXV = N for some U, V ∈ GL_n(R). Over a field this means rank X = rank N. Over Z it means that X and N have the same Smith normal form.

*Proof.* (A,B,c)·T′ has the single slice A(Σ c_l X_l)Bᵀ with c ∈ R^{1×w}. ∎

### Construction 3.2
Start from a system of equations over Z, each of the form

  Σ_{0<i≤j≤m} a_{ij} z_i z_j + Σ_{0<i≤m} b_i z_i + c = 0.

Every system of integer polynomial equations can be put into this form in polynomial time by introducing new variables for products, with the same solutions in every commutative ring after projection. Index the rows and columns of symmetric (m+1)×(m+1) matrices M by 0, …, m. Let

  𝒦 = { M symmetric : Σ a_{ij} M_{ij} + Σ b_i M_{0i} + c·M_{00} = 0 for each equation }.

Put k = m+1, n = k + m + 1, ρ = k + 1, and

  𝒮 = { X(M) := diag(M_{00}·I_k, M) : M ∈ 𝒦 } ⊆ R^{n×n}.

Over a field, T′ has as slices any basis of 𝒮. Over Z, its slices are a Z-basis of the saturated lattice 𝒮_Q ∩ Z^{n×n}, computed by Hermite normal form. The source is N = diag(I_ρ, 0).

### Proposition 3.3 (fields)
Over any field F, 𝒮 contains a matrix of rank exactly ρ if and only if the system has a solution in F^m.

*Proof.* Let X = X(M) with M ∈ 𝒦 and t = M_00.
- If t = 0, then rank X = rank M ≤ m+1 = k < ρ.
- If t ≠ 0, then rank X = k + rank M, and M ≠ 0. So rank X = ρ ⟺ rank M = 1.

A symmetric rank-one matrix with M_00 = t ≠ 0 equals x yᵀ = y xᵀ with x_0 y_0 = t. Then y is proportional to x, so M = t·w wᵀ with w = (1, z) and z_i = M_{0i}/t. The defining conditions of 𝒦 are homogeneous linear in M; dividing by t turns them into the original equations at z. Conversely, a solution z gives M = (1,z)(1,z)ᵀ ∈ 𝒦 and X(M) of rank ρ. ∎

(The conditions use the individual entries M_{ij}, i ≤ j, so the argument is valid in every characteristic, including 2.)

### Proposition 3.4 (integers)
Over Z, the lattice Λ = 𝒮_Q ∩ Z^{n×n} contains a matrix with Smith form diag(I_ρ, 0) if and only if the system has a solution in Z^m.

*Proof.* An integer matrix has Smith form diag(I_ρ, 0) if and only if it has rank ρ and the gcd of its ρ×ρ minors (the determinantal divisor d_1⋯d_ρ) equals 1.

By Proposition 3.3 over Q, rank ρ forces t = M_00 ≠ 0 and rank M = 1. Consider a ρ×ρ minor of the block-diagonal X(M) = diag(t·I_k, M), choosing r_1 rows and c_1 columns from the first block. It vanishes unless r_1 = c_1. It also vanishes unless the chosen rows and columns of t·I_k coincide, and unless the remaining (ρ − r_1)-minor of M is nonzero, which forces ρ − r_1 ≤ 1. Since r_1 ≤ k = ρ − 1, the nonzero ρ-minors are exactly ±t^k·M_{ij}. Their gcd is |t|^k·content(M). This equals 1 if and only if t = ±1 and content(M) = 1.

With t = ±1, M = t·(1,z)(1,z)ᵀ and z_i = t·M_{0i} ∈ Z. The 𝒦-conditions are homogeneous, so z solves the system. Conversely, an integral solution gives M = (1,z)(1,z)ᵀ, which is integral, lies in 𝒦, has content 1 (M_00 = 1), and gives X(M) ∈ Λ with Smith form diag(I_ρ, 0). ∎

### Theorem 3.5
RES_GGM is Σ⁰₁-complete over Z (unconditionally) and over Q. It is NP-complete over every finite field F_q, and polynomial-time equivalent to the existential theory of the reals over R. All of this holds already for single-slice sources N = diag(I_ρ, 0).

*Proof.* Lemma 3.1 with Propositions 3.3 and 3.4 reduces solvability of quadratic systems over R to RES_GGM(R).
- Over Z this is H10(Z), which is Σ⁰₁-complete.
- Over Q it is H10(Q), which is Σ⁰₁-complete by Section 0.
- Over F_q, quadratic systems are NP-complete: encode Boolean circuits with z(z−1) = 0 and gate equations such as z_c = z_a z_b and z_c = 1 − z_a.
- Over R, quadratic systems are ∃R-complete.
Upper bounds are in Section 0, and over R the problem is itself an existential sentence. ∎

### Corollary 3.6 (fixed format, fixed source)
There are fixed n, w, ρ such that the following problem is undecidable over Q and over Z: given T′ ∈ R^n⊗R^n⊗R^w, decide whether diag(I_ρ, 0) ∈ RES_GGM(T′).

*Proof.*
1. Over Z, take Matiyasevich's universal polynomial U(a; x_1, …, x_ν) with a fixed number ν of unknowns, ranging over Z after Lagrange's four squares. The set {a : ∃x ∈ Z^ν, U(a,x) = 0} is undecidable.
2. Over Q, add, for each x_i, the fixed Bhargava–Burungale Diophantine definition of Z inside Q. This keeps the shape fixed.
3. Treat a as a new variable z_a with the single linear equation z_a − a = 0. Then reduce to quadratic form in a fixed way.
4. Construction 3.2 now has fixed m, hence fixed n and ρ, and the parameter a enters only one linear condition of 𝒦.
5. Pad the slice list of T′ by zero slices to the fixed length w = dim{symmetric (m+1)×(m+1)} (zero slices do not change the span).
6. Over Z, the saturation step does not change the number of slices after the same padding.
Hence a decision procedure for this fixed format would decide the universal set. ∎

### Corollary 3.7 (the sharp line over finite fields)
Over F_q, RES_GGG ∈ NP ∩ coAM (known; Grochow–Qiao). If RES_GGG were NP-hard, then coNP ⊆ AM and the polynomial hierarchy would collapse to its second level (Boppana–Håstad–Zachos). RES_GGM is NP-complete by Theorem 3.5. So freeing one of the three modes is exactly where NP-completeness appears, unless PH collapses. Over Q and Z the same step goes from decidable (Section 1) to Σ⁰₁-complete.

## 4. One G mode: the SPAN-R1 core

SPAN-R1(R): given linearly independent matrices X_1, …, X_r, is the space 𝒯 = span(X_l) spanned by rank-one matrices that it contains?

### Proposition 4.1
Over a field, SPAN-R1 reduces to RES_MMG (and so, after permuting modes, to RES_GMM). Specifically, put T = Σ_l X_l ⊗ e_l, which is concise in mode 3. Then 𝒯 is spanned by rank-one members ⟺ T = (A,B,C)·⟨r⟩ with C ∈ GL_r ⟺ rank T = r.

*Proof.*
- (⇒) Suppose rank-one R_i = a_i b_iᵀ ∈ 𝒯 (i ≤ r) form a basis and X_l = Σ_i γ_{li} R_i. Then T = Σ_i a_i⊗b_i⊗(Σ_l γ_{li} e_l), and the matrix C with these columns is invertible because Γ is (the X_l and the R_i are two bases of 𝒯).
- (⇐) Suppose T = Σ_i a_i⊗b_i⊗c_i with C invertible. Each X_l is a combination of the r matrices a_i b_iᵀ. Their span contains the r-dimensional 𝒯, so it equals 𝒯, and each a_i b_iᵀ lies in 𝒯.
- For the last equivalence: rank T ≥ r because mode-3 conciseness gives flattening rank r. Any decomposition of length r has mode-3 vectors spanning the r-dimensional mode-3 space, so the C it defines is invertible. ∎

Whether SPAN-R1 over Q is decidable is open. The rational rank-one points of 𝒯 form X(Q) for X = P(𝒯) ∩ Segre, and the question is whether X(Q) spans P(𝒯). The trick of Section 3 does not apply. Spanning is not monotone under the direct sums used there: in a block-diagonal space the rank-one elements are those of the blocks, so spanning holds iff it holds for each block, and no rank bound can isolate the homogenising coordinate.

## 5. Closures (decidable)

Let Φ_P be the morphism (A,B,C) ↦ (A,B,C)·T′ on G_P, the product of GL's and matrix affine spaces prescribed by P. G_P is a rational variety over Q, so G_P(Q) is Zariski-dense in G_P. Hence the Zariski closure of Φ_P(G_P(Q)) equals that of Φ_P(G_P(Q̄)), because Φ_P(closure of S) ⊆ closure of Φ_P(S). Its ideal is obtained over Q by elimination from the graph ideal (with u·det = 1 for each G-mode). Testing a rational T against the generators decides membership. This covers orbit-closure (degeneration) containment for P = GGG and restriction-closure for all P.

The border-rank case and its Euclidean and p-adic variants are in UncomputableMultiplicationCounts. Degeneration defined by curves over Q[ε] is a different notion; its decidability is open there and here.
