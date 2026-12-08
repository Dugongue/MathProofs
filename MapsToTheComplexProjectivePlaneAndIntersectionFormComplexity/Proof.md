# Maps to CP² of given degree and the complexity of intersection-form representation

Status: written proof, not independently audited.

## 0. Setting and encodings

M is a closed oriented topological 4-manifold. Its intersection form Q_M on H²(M; Z)/torsion ≅ Z^b is unimodular. The input is a Gram matrix G of Q_M (a b × b symmetric integer matrix, entries in binary) and an integer n in binary. REP(G, n) asks: is there x ∈ Z^b with xᵀGx = n?

For compact 4-manifolds with boundary, G is any nondegenerate symmetric integer matrix (Section 5).

"Smooth" means that M carries a smooth structure; we never need to decide this from G. Statements about smooth M are promise problems: the input G is the form of some smooth M.

## 1. Degrees of maps to CP² are exactly the values of the intersection form

**Theorem 1 (classical; restated).** For every closed oriented 4-manifold M,
D(M, CP²) = { ⟨x², [M]⟩ : x ∈ H²(M; Z) } = { Q_M(x̄, x̄) : x̄ ∈ H²(M)/torsion }.

Proof.
- M has the homotopy type of a CW complex (Kirby–Siebenmann), with H^k(M; A) = 0 for k ≥ 5 and every coefficient group A.
- CP^∞ = K(Z, 2), so maps M → CP^∞ correspond to classes x ∈ H²(M; Z).
- The inclusion CP² → CP^∞ has homotopy fibre S⁵. The obstructions to compressing a map M → CP^∞ into CP² lie in H^{k+1}(M; π_k(S⁵)). For k ≤ 4 the coefficients vanish; for k ≥ 5 the group H^{k+1}(M; ·) vanishes. So every x is f*(u) for some f : M → CP², where u generates H²(CP²).
- Then deg f = ⟨f*(u²), [M]⟩ = ⟨x², [M]⟩, because ⟨u², [CP²]⟩ = 1.
- Torsion classes pair to zero with everything under the cup product into H⁴(M; Z) ≅ Z.
- The same obstruction groups H^k(M; π_k(S⁵)) vanish for all k, so the lift is unique up to homotopy: [M, CP²] → H²(M; Z), f ↦ f*u, is a bijection. ∎

So "d ∈ D(M, CP²)" and REP(G, d) are the same problem. Everything below is about REP.

## 2. Indefinite forms: always in P

**Theorem 2.** If Q_M is indefinite, then:
- odd type with b ≥ 3 gives D(M, CP²) = Z;
- odd type with b = 2 gives Z ∖ (4Z + 2);
- even type gives 2Z.

Rank, signature and type are computable in polynomial time from G. Hence REP ∈ P on indefinite inputs.

Proof.
- Classification (Serre; Milnor–Husemoller): an odd indefinite unimodular form is p⟨1⟩ ⊕ q⟨−1⟩ with p, q ≥ 1. An even indefinite one is aE₈ ⊕ cH with c ≥ 1.
- x² + y² − z² represents every integer:
  - x = 0 and y² − z² = (y − z)(y + z) give every odd number and every multiple of 4;
  - for n ≡ 2 (mod 4), take x = 1 and write n − 1 (odd) as y² − z².
  Negating the form gives the same for x² − y² − z².
- In rank 2, x² − y² takes exactly the values ≢ 2 (mod 4).
- H gives 2xy, which is every even number. An even lattice has only even values.
- The type is odd iff some diagonal entry of G is odd. The signature comes from rational Gaussian elimination in polynomial time. ∎

## 3. Smooth definite forms: in P except rank 2

**Theorem 3.** Let M be smooth with definite form (positive, say). Then:
- b ≥ 4: D(M, CP²) = Z_{≥0};
- b = 3: D(M, CP²) = Z_{≥0} ∖ {4^a(8c + 7)};
- b = 2: D(M, CP²) = {sums of two squares};
- b = 1: the squares;
- b = 0: {0}.

So smooth-definite REP is in P for b ≠ 2. For b = 2 it is the two-squares problem: in NP ∩ coNP, and in P given the factorization of n.

Proof.
- Donaldson's diagonalization theorem: G is equivalent to I_b.
- Then apply Lagrange (b ≥ 4), Legendre (b = 3) and Fermat–Euler (b = 2).
- coNP certificate for b = 2: the factorization of n with primality certificates (Pratt, or AKS), exhibiting a prime ≡ 3 (mod 4) to an odd power. ∎

**Theorem 3' (counting, a corollary of known results).** On M = #4 CP² (form I₄), the number of homotopy classes of maps M → CP² of degree n (by the bijection in Theorem 1, this is #{x ∈ Z⁴ : x² = n} = r₄(n)) is
r₄(n) = 8 Σ_{d | n, 4 ∤ d} d (Jacobi).

Computing n ↦ r₄(n) is equivalent to factoring under randomized polynomial-time Turing reductions:
- Given the factorization, the formula evaluates r₄(n).
- Conversely, for odd m, r₄(m) = 8σ(m), and σ(2^a m) = (2^{a+1} − 1)σ(m). So an r₄ oracle computes σ everywhere.
- Bach, Miller and Shallit (Sums of divisors, perfect numbers and factoring, SIAM J. Comput. 15, 1986) show that factoring is random-polynomial-time reducible to computing σ.

Status: KNOWN-derived. The exact form of the Bach–Miller–Shallit reduction (which σ-values it queries) is cited, not re-read. Since σ is available at every argument here, this does not matter.

## 4. Topological definite forms: in NP, polynomial for each fixed rank, hardness open

Freedman: every unimodular form is the intersection form of a closed simply connected topological 4-manifold. For odd forms there are two such manifolds, distinguished by the Kirby–Siebenmann invariant.

**Theorem 4.**
(a) Definite REP (rank and G in the input) is in NP.
(b) For each fixed definite unimodular L, REP_L is in P.
(c) Smoothability of a closed simply connected definite topological 4-manifold, given by (G, ks), is in NP ∩ coNP.

Proof.
(a) G is positive definite and integral with det G = 1, so G⁻¹ = adj G is integral with entries of polynomial bit length.
  - For every real x, |x|² ≤ (xᵀGx) · λ_max(G⁻¹) ≤ (xᵀGx) · tr(G⁻¹).
  - So a solution of xᵀGx = n has |x_i| ≤ (n · tr G⁻¹)^{1/2}: polynomially many bits.
  - The witness is x.

(b) Three cases by rank.
  - Rank ≤ 7: L ≅ I_b (definite unimodular lattices of rank ≤ 7 are diagonal; the first non-diagonal one is E₈), so Theorem 3 applies.
  - Rank ≥ 5: Tartakowsky's theorem. Every sufficiently large n that is represented by L over every Z_p is represented by L.
    - At odd p, a unimodular Z_p-lattice of rank ≥ 3 is isotropic, so it represents every element of Z_p.
    - At p = 2, representability depends only on n mod 2^c for a constant c = c(L).
    - So REP_L is: a congruence test mod 2^c, plus a finite exceptional list.
  - This is a polynomial-time algorithm for each L. The exceptional list is finite; we claim only membership in P, not uniformity in L.

(c) Necessity and sufficiency of the criterion.
  - A smooth definite M has diagonal form (Donaldson) and ks = 0.
  - Conversely, if G ≅ I_b and ks = 0, then M is homeomorphic to #b CP² by Freedman's classification, which is smooth.
  - "G ≅ I_b" (the lattice has an orthonormal basis) is in NP ∩ coNP by C. Hunkenschröder (Deciding whether a lattice has an orthonormal basis is in co-NP, arXiv:1910.03838); NP membership is trivial. ∎

**What is open.** Is definite unimodular REP (rank in the input) NP-hard?

The natural route glues a hard lattice L (Section 5) to a complement K with discriminant form −q_L. Then
U = L ⊕_glue K
is unimodular and definite, and REP_U(n) = REP_L(n) provided every nonzero vector of K^# has norm > n.

Such K exist: by the mass formula, for ranks polynomial in n and log det L. We do not have an explicit polynomial-time construction, and explicit unimodular lattices of minimum growing linearly with the rank are not known. Without such a K we cannot say whether the NP-hardness that holds for bounded manifolds (Section 5) survives the passage to closed manifolds. The seed claim "topological definite = NP-hard" is therefore OPEN, not proved.

## 5. Bounded smooth definite 4-manifolds: NP-complete

**Theorem 5.** The following problem is NP-complete, and its counting version is #P-complete:
- Input: a framed link in S³ (equivalently its linking matrix G, positive definite).
- Question: for the smooth simply connected 2-handlebody X_G, is there a class in H₂(X_G) of self-intersection n?

The boundary ∂X_G is a rational homology sphere.

Proof.

*Realisation.*
- Every symmetric integer matrix is a linking matrix: take an unlink, and band each pair of components together g_ij times with the required sign, with framings g_ii.
- The 2-handlebody X_G is smooth, compact and simply connected, with H₂(X_G) = Z^b and intersection form G.
- The link diagram has size polynomial in Σ |g_ij|. So we use a reduction whose matrix entries are polynomially bounded (unary), and the hardness holds for links of polynomial size.

*The form.* Start from an instance (S₁, …, S_k) of X3C (exact cover by 3-sets) on U = {1, …, 3q}.
- Variables x_1, …, x_k (one per set) and y. For each element e of U put L_e(x, y) = Σ_{j : e ∈ S_j} x_j − y. Define
  Q(x, y) = 4 Σ_e L_e(x, y)² + Σ_j (2x_j − y)² + M y²,
  with M = 4⌈k/4⌉ + 1.
- Q is positive definite: Q = 0 forces y = 0 and then x = 0.
- Every cross term has an even coefficient, so the Gram matrix is integral. Its entries are O(k + q).
- Target: T = k + M.

*Analysis.*
- Choice of M: take M ∈ {4⌈k/4⌉ + 1, 4⌈k/4⌉ + 2} with k + M ≢ 0 (mod 4) (one of the two works). Then T = k + M ≢ 0 (mod 4) and M > k/8.
- If y is even, every summand of Q is ≡ 0 (mod 4): 4L_e², (2x_j − y)² and My² all are. Since T ≢ 0 (mod 4), y is odd.
- If |y| ≥ 3, then My² ≥ 9M > k + M = T, as soon as M > k/8. So y = ±1. By the symmetry (x, y) ↦ (−x, −y) we may take y = 1, which halves the count exactly.
- With y = 1: each (2x_j − 1)² ≥ 1, so Σ_j (2x_j − 1)² ≥ k. The total is T = k + M, so equality holds everywhere:
  - every x_j ∈ {0, 1};
  - every L_e = 0, that is, every element is covered exactly once.
- Conversely, an exact cover gives a solution.

So the norm-T vectors are in 2-to-1 correspondence with exact covers. X3C is NP-complete, and #X3C is #P-complete under parsimonious reductions (cited: Hunt, Marathe, Radhakrishnan and Stearns, J. Algorithms 1998). So the decision problem is NP-hard and the count is #P-hard under reductions that multiply by 2.

*Membership.* NP membership follows as in Theorem 4(a), with G⁻¹ having polynomially bounded denominators. ∎

Remark. The binary-coefficient version (subset sum, Q = N(c·x − ty)² + Σ(2x_j − y)² + My²) gives the same theorem for a Gram matrix written in binary.

## 6. One linear functional kills the smooth/topological distinction

A natural refinement asks for a degree-n map f : M → CP² with prescribed ω(f*u) = s for a given class ω ∈ H²(M). For a symplectic M this means: a class of square n and symplectic area s.

**Theorem 6.** The problem
LIN(G, ω, n, s): ∃ x ∈ Z^b with xᵀGx = n and ωᵀGx = s
is NP-complete, and its counting version is #P-complete under parsimonious reductions, in each of two smooth families:
(i) M = #k CP² (G = I_k, definite);
(ii) M = CP² # k(−CP²) (G = diag(1, −I_k), signature (1, k)), with ω² > 0.

Membership in NP holds for every definite G, and for every G of signature (1, b − 1) with ω² > 0.

Proof of hardness for (i). Start from an X3C instance (S_1, …, S_k) on U = {1, …, 3q}.
- Put β = k + 1, c_j = Σ_{e ∈ S_j} β^e, t = Σ_e β^e, B = 2q + 1.
- Set ω = a with a_j = 1 + B c_j, n = q and s = q + Bt.

Let x ∈ Z^k satisfy |x|² = q and a·x = s.
- Since |x_j| ≤ x_j² for integers, |Σ_j x_j| ≤ q.
- Reducing a·x = s mod B gives Σ x_j ≡ q (mod B). Since |Σ x_j − q| ≤ 2q < B, we get Σ x_j = q.
- Then Σ x_j(x_j − 1) = |x|² − Σ x_j = 0. Each term is ≥ 0, so x ∈ {0, 1}^k.
- Now Σ_j c_j x_j = t. Both sides are base-β expansions with digits < β (each digit on the left counts the chosen sets containing e, at most k < β). So each element is covered exactly once.

Conversely, every exact cover's indicator vector is a solution. The correspondence is a bijection, so the reduction is parsimonious.

Proof of hardness for (ii). Write x = (d; m) and ω = (A; a), with a and the X3C data as in (i). Take n = −q, s = −(q + Bt), and
A = |s| + |a|(1 + ⌈√q⌉) + 1 (|a| rounded up to an integer).
- x² = n gives |m|² = d² + q.
- ω·x = s reads Ad − a·m = s.
- If d ≠ 0, then A|d| ≤ |s| + |a| · |m| ≤ |s| + |a|(|d| + √q) < A|d|, a contradiction.
- So d = 0, and the conditions become |m|² = q and a·m = q + Bt, which is (i).
- ω² = A² − |a|² > 0.

Membership in NP.
- Definite case: as in Theorem 4(a).
- Signature (1, b − 1) with ω² > 0: the form P(x) = 2(ω·x)²/ω² − x² is positive definite. On solutions, P(x) = 2s²/ω² − n.
- After scaling by ω², P is integral with polynomially bounded entries. The argument of Theorem 4(a) bounds x by polynomially many bits. ∎

Comment. Without ω, smooth closed definite REP is in P (except b = 2), while with one linear functional it is NP-complete on the simplest smooth manifolds. So the complexity jump comes from the functional, not from exotic intersection forms. For b⁺ ≥ 2, where ω^⊥ is indefinite, the slice is an indefinite inhomogeneous quadric and we do not settle the complexity (compare the inhomogeneous question left open by the companion package on indefinite ternary quadric families).

## 7. Degree sets between simply connected 4-manifolds

Duan and Wang (Non-zero degree maps between 2n-manifolds, Acta Math. Sinica 20, 2004; cited, not re-read) show: for closed oriented M and simply connected N, a map of degree d with H²-pullback matrix A exists iff Aᵀ G_M A = d G_N.

**Corollary 7.**
(a) If M is definite, membership d ∈ D(M, N) is in NP: column i of A has G_M-norm d (G_N)_{ii}, which is bounded as in Theorem 4(a).
(b) For N = CP², this is REP (Theorem 1), so the table of Sections 2–4 applies verbatim.
(c) For M = #k CP² and N with definite form G_N, 1 ∈ D(M, N) iff G_N ≅ I_r with r ≤ k.
  - A degree-one map makes the unimodular lattice G_N a sublattice of I_k, hence an orthogonal summand, hence diagonal by Eichler's unique decomposition into indecomposables.
  - Conversely, the collapse #k CP² → #r CP² has degree one.
  - "G_N ≅ I_r" is in NP ∩ coNP by Hunkenschröder's theorem.

## 8. Self-check (adversarial pass)

- Theorem 1 for non-simply-connected M: torsion in H² is harmless, because x² only sees x mod torsion. Checked.
- Theorem 5 mod-4 step: we need T ≢ 0 (mod 4) and M > k/8. Choosing M ∈ {4⌈k/4⌉ + 1, …, 4⌈k/4⌉ + 3} with k + M ≢ 0 (mod 4) always works. Checked.
- In Theorem 5 the summand 4 Σ_e L_e² has coefficient 4, so for y even it is ≡ 0 (mod 4); and (2x_j − y)² ≡ 0 (mod 4) when y is even. Checked.
- Theorem 6(ii): the bound |a·m| ≤ |a| · |m| and |m| = (d² + q)^{1/2} ≤ |d| + √q. Checked; A is an integer, using ⌈√q⌉.
- Theorem 4(b): Tartakowsky needs rank ≥ 5. Ranks 5–7 are diagonal anyway, and rank ≥ 8 uses it. The p = 2 local condition for a fixed unimodular lattice is a congruence condition. Checked.
- Theorem 3' uses σ(2^a m) = (2^{a+1} − 1)σ(m). Checked.

Weakest step: the cited parsimonious #P-completeness of #X3C (Theorems 5 and 6, counting part). The decision parts need only the NP-completeness of X3C (Karp).
