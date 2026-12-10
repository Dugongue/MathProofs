# Fixed-object universality for decision problems: proofs

Status: informal, not independently audited.

Throughout, (W_e)_{e∈ℕ} is a standard numbering of the computably enumerable (c.e.) subsets of ℕ, and K = {e : e ∈ W_e}.

## 0. Definitions

**Bilinear systems.** Let B : U × V → W be a ℤ-bilinear map of finitely generated free abelian groups. A *B-system* consists of unknowns u_1, …, u_p ∈ U, v_1, …, v_q ∈ V and equations

  Σ_{(i,j)} a^k_{ij} B(u_i, v_j) = c_k  (k = 1, …, s),  a^k_{ij} ∈ ℤ, c_k ∈ W.

Its *pattern* is Γ = (p, q, s, (a^k_{ij})); its *right side* is c = (c_1, …, c_s) ∈ W^s. The system is *one-term* if every equation has exactly one nonzero a^k_{ij}, equal to 1. We write Sol_B(Γ, c) for "the system (Γ, c) has a solution".

**Marked decision problems.** A marked decision problem is a class 𝒪 of finitely presented objects, for each X ∈ 𝒪 a finitely generated abelian group Mark(X) of markings (given by a computable presentation), and a property P of pairs (X, m), m ∈ Mark(X). For X and m_0, m_1, m_2 ∈ Mark(X) the *answer set* is

  R(X; m_0, m_1, m_2) = {(e, n) ∈ ℕ² : P(X, m_0 + e·m_1 + n·m_2)}.

**Pinned bilinear interface.** P has a pinned bilinear interface for B if there is a computable assignment Γ ↦ (X_Γ, m_Γ, λ_Γ), with X_Γ ∈ 𝒪, m_Γ ∈ Mark(X_Γ) and λ_Γ : W^s → Mark(X_Γ) a homomorphism, such that for every right side c ∈ W^s

  P(X_Γ, m_Γ + λ_Γ(c)) ⟺ Sol_B(Γ, c).

The point of the definition is locality: the object depends on the pattern only, and the right side enters linearly through the marking. A *one-term interface* is the same with Γ ranging over one-term patterns.

**Affine interface.** Same definition with B-systems replaced by affine systems Σ_i a_{k,i} x_i = c_k, unknowns x_i ∈ ℤ (or x_i ∈ ℕ).

## 1. The arithmetic core

### Lemma 1.1 (universal system with constants on the right)
There is a finite system 𝒮 of equations, each of one of the forms

  z = x + y,  z = x·y,  z = 1,  z = E,  z = N,

in integer unknowns, where E and N are two distinguished right-hand symbols occurring once each, such that for all e, n ∈ ℕ: 𝒮 with E := e, N := n has an integer solution ⟺ n ∈ W_e.

*Proof.* By the DPRM theorem applied to the c.e. relation {(e, n) : n ∈ W_e} there is U ∈ ℤ[a, b, x_1, …, x_k] with n ∈ W_e ⟺ ∃ x ∈ ℕ^k, U(e, n, x) = 0 (a universal Diophantine polynomial; Jones, J. Symbolic Logic 47 (1982), gives explicit ones). Replace each x_i by y_{i1}² + y_{i2}² + y_{i3}² + y_{i4}² with y ∈ ℤ⁴ (Lagrange); replace the parameters a, b by new unknowns z_E, z_N with the equations z_E = E, z_N = N. Write the resulting polynomial V(z_E, z_N, y) as a straight-line program from constants and the unknowns using + and ×. Constants are produced from one unknown `one` with one = 1: the equation one = zero + one forces zero = 0, the equation zero = m + one forces m = −1, and every integer constant is a sum of copies of one or m. The final value of the program is an unknown f together with the equation f = zero + zero (forcing f = 0). Each step is one of the five forms. The parameters appear only in z_E = E and z_N = N. ∎

### Theorem 1.2 (core, unimodular frame)
Let B : ℤ^r × ℤ^r → ℤ, B(x, y) = Σ_b x_b y_b, r ≥ 1. There is a pattern Γ* with coefficients in {0, ±1}, at most three terms per equation, and two indices k_E, k_N and a fixed c^0 ∈ ℤ^s such that

  Sol_B(Γ*, c^0 + e·ε_{k_E} + n·ε_{k_N}) ⟺ n ∈ W_e  for all e, n ∈ ℕ.

The same holds for every B : U × V → ℤ that is unimodular (after a choice of bases B(x, y) = xᵀGy with G ∈ GL_r(ℤ): substitute y ↦ Gy).

*Proof.* Unknowns: frame vectors E_1, …, E_r ∈ U, F_1, …, F_r ∈ V with the r² equations B(E_a, F_b) = δ_ab. Writing E, F for the r × r integer matrices with rows E_a, F_b, these say E Fᵀ = I, so E ∈ GL_r(ℤ) and F = E^{−T}. The substitution u ↦ uE^{−1}, v ↦ vEᵀ preserves B (B(uE^{−1}, vEᵀ) = uE^{−1}Evᵀ) and sends the frame to the standard basis; it is a bijection on solutions. So without loss of generality E_a = F_a = ε_a.

For each unknown z of 𝒮 introduce u_z ∈ U, v_z ∈ V with

  B(u_z, F_b) = 0, B(E_b, v_z) = 0 (2 ≤ b ≤ r),  B(u_z, F_1) − B(E_1, v_z) = 0.

In the standard frame these say u_z = v_z = z·ε_1 for an integer z. Encode the relations of 𝒮:
- z = x + y: B(u_x, F_1) + B(u_y, F_1) − B(u_z, F_1) = 0;
- z = x·y: B(u_x, v_y) − B(u_z, F_1) = 0 (since B(xε_1, yε_1) = xy);
- z = 1, z = E, z = N: B(u_z, F_1) = 1, = E, = N.

Solutions of 𝒮 and of the B-system correspond bijectively (modulo the frame change). The parameters occur only as right sides of two equations, with coefficient 1. ∎

### Theorem 1.3 (core, arbitrary nonzero B over ℤ)
Let B : U × V → W be bilinear, U, V, W finitely generated free, with B ⊗ ℚ ≠ 0. There are a pattern Γ*, indices k_1, k_2, a fixed c^0 ∈ W^s and w* ∈ W of infinite order with

  Sol_B(Γ*, c^0 + e·w*·ε_{k_1} + n·w*·ε_{k_2}) ⟺ n ∈ W_e.

*Status: proved modulo* the compiler of the proof of Manin's Conjecture 7.2 (repository package BilinearDiophantineUndecidability, PROOF.md, Theorem 1, sha 6ef5a65) together with the readout-and-pinning argument of PortfolioTop30/ManinExtensions.md §2 (sha c5fef31) and Koymans–Pagano (arXiv 2412.01768, Thm 1.2: ℤ is Diophantine over every O_K). The pinning step (one equation B(P_s e_a, f_b) = t·δ forces the centre element to equal t·s, by torsion-freeness) and the realisation of a fixed raw family with two varying right sides were checked independently on 2026-12-10, including a machine-checked formal version whose only open hypothesis is the derived Diophantine predicate for O_K pulled back to the centroid. Sketch: the centroid C of B (after reducing by the radicals) is an order in a product of number fields; a minimal idempotent piece gives a residue map C → O_K whose image is an order; Koymans–Pagano plus DPRM give a fixed Diophantine description of the universal relation over that order, which the frame compiler turns into a B-system whose only non-fixed data are two right sides t·δ, δ = B(P_s e_a, f_b) ≠ 0. Put w* = δ. ∎

## 2. Transfer

### Theorem 2.1 (fixed-object universality)
If a marked decision problem P has a pinned bilinear interface for some B with B ⊗ ℚ ≠ 0, then there are one object X* ∈ 𝒪 and markings m_0, m_1, m_2 ∈ Mark(X*) with

  R(X*; m_0, m_1, m_2) = {(e, n) : n ∈ W_e}.

*Proof.* Take Γ* from Theorem 1.3 (or 1.2), X* = X_{Γ*}, m_0 = m_{Γ*} + λ(c^0), m_1 = λ(w*ε_{k_1}), m_2 = λ(w*ε_{k_2}). By linearity of λ, m_0 + e m_1 + n m_2 = m_{Γ*} + λ(c^0 + e w* ε_{k_1} + n w* ε_{k_2}), and the interface property gives the claim. ∎

### Corollary 2.2 (one fixed object is a programming language)
In the situation of 2.1 put R_e = {n : P(X*, m_0 + e m_1 + n m_2)}. Then R_e = W_e for every e. Consequently:
1. (*Section completeness*) for e_0 with W_{e_0} = K, the one-parameter problem n ↦ P(X*, m_0 + e_0 m_1 + n m_2) is Σ⁰₁-complete;
2. (*Rice for a fixed object*) for every nontrivial property 𝒬 of c.e. sets, {e : R_e ∈ 𝒬} is undecidable;
3. (*Index sets*) the following questions about the one fixed object X* have the stated exact complexity: R_e = ∅ (Π⁰₁-complete); R_e finite (Σ⁰₂-complete); R_e infinite (Π⁰₂-complete); R_e = ℕ (Π⁰₂-complete); R_e = R_{e'} (Π⁰₂-complete as a set of pairs); R_e cofinite (Σ⁰₃-complete); R_e decidable (Σ⁰₃-complete); R_e Turing-equivalent to K (Σ⁰₄-complete).

*Proof.* R_e = W_e is immediate from 2.1. Then every statement is the corresponding classical statement about the index sets of c.e. sets (Rice; the index-set computations are in Soare, *Recursively enumerable sets and degrees*, Springer 1987, chapter IV), transported along the identity e ↦ e. Hardness transfers because the sets are literally equal, membership upper bounds because P(X*, ·) restricted to this family is c.e. ∎

## 3. The affine ceiling

### Theorem 3.1
Let Γ be an affine pattern with s equations and p unknowns, and let c^0, d_1, d_2 ∈ ℤ^s. Then

  A = {(e, n) ∈ ℤ² : ∃ x ∈ ℤ^p, Σ_i a_{k,i} x_i = c^0_k + e d_{1,k} + n d_{2,k} for all k}

is empty or a coset of a subgroup of ℤ², computable from the data. If the unknowns range over ℕ, the set A ∩ ℕ² is semilinear (a finite union of linear sets), computable from the data.

*Proof.* Let L = AZ^p ⊆ ℤ^s (A the coefficient matrix) and φ : ℤ² → ℤ^s/L, φ(e, n) = c^0 + e d_1 + n d_2 mod L. Then A = φ^{−1}(0), the fibre of an affine map of abelian groups: empty or a coset of ker(φ − φ(0)). Smith normal form of A computes L, hence the coset. For ℕ-unknowns, A ∩ ℕ² is defined by an existential Presburger formula, hence semilinear (Ginsburg–Spanier, Pacific J. Math. 16 (1966)), and Presburger quantifier elimination computes it. ∎

### Corollary 3.2 (what the interface must contain)
No marked decision problem acquires fixed-object universality through an affine interface: for every fixed pattern the answer set is a coset or a semilinear set, in particular decidable, uniformly. Bilinear systems in which one argument is a fixed constant vector (B(u_i, v^0_j) with v^0_j given) are affine. Hence the minimal mechanism is a pairing in which *both* arguments are unknown. With one unknown family and a symmetric or alternating pairing (equations in B(u_i, u_j)) universality still holds, because B(u_i, u_j) with two disjoint index families is a bipartite system for the restricted form, which is unimodular if B is (Theorem 1.2 applies with U = V = L).

*Proof.* Theorem 3.1. For the last sentence: in the proof of 1.2 use unknowns u_z, E_a from one copy of L and v_z, F_b from the same L; the equations only mention B(u-type, v-type), so the system is the bipartite one. ∎

## 4. One-term systems and matrix completion

Here B is the standard pairing on ℤ^r. A one-term system with frame equations is exactly an integer matrix completion problem:

### Lemma 4.1
Let M be a partial integer matrix whose prescribed entries contain an r × r identity block on rows ℰ and columns ℱ. Then M has an integer completion of rank ≤ r iff the one-term system "B(u_i, v_j) = M_ij for (i, j) prescribed" (u_i ∈ ℤ^r for rows, v_j ∈ ℤ^r for columns) has a solution.

*Proof.* (⇐) the matrix (B(u_i, v_j)) = UVᵀ has rank ≤ r. (⇒) A completion M' of rank ≤ r has rank exactly r on the identity block, so every row is in the span of the rows ℰ and M' = M'[:, ℱ] · M'[ℰ, :] (the standard identity M' = M'[:, ℱ](M'[ℰ, ℱ])^{−1}M'[ℰ, :]). Put u_i = row i of M'[:, ℱ], v_j = column j of M'[ℰ, :]; both are integral. ∎

### Theorem 4.2 (rank 1 is decidable)
For r = 1, solvability of one-term systems u_i v_j = c_ij ((i, j) ∈ E) over ℤ is decidable.

*Proof.* Let G⁺ be the bipartite graph of edges with c_ij ≠ 0 and G⁰ that of edges with c_ij = 0. In a solution, every vertex of G⁺ is nonzero, and on each connected component of G⁺ the value at one vertex determines all others (v_j = c_ij/u_i, etc.); a vertex value must divide one of its nonzero c's, so each component has finitely many candidate assignments, all computable. A G⁰-edge with both ends in G⁺ is unsatisfiable (product of nonzeros); all vertices outside G⁺ are set to 0, which satisfies every G⁰-edge meeting them. So the system is solvable iff every G⁺-component has a consistent integral candidate and no G⁰-edge joins two G⁺-vertices. ∎

### Theorem 4.3 (rank 3, one term, fixed pattern)
For r = 3 there is a fixed one-term pattern Γ° with prescribed values in {−1, 0, 1, 2} except two values e and n, such that the system is solvable iff n ∈ W_e. Equivalently (Lemma 4.1) there is a fixed partial integer matrix M(e, n), whose entries are fixed except two entries equal to e and n, with an integer rank-3 completion iff n ∈ W_e.

The undecidability of integer rank-3 completion is due to Shitov (arXiv 1611.01559, Theorem 7: rank-three completion over a commutative ring is polynomial-time equivalent to polynomial systems over it). What is added here is the fixed-pattern form with the parameters in two entries; the construction below is independent of Shitov's.

*Proof.* Frame: rows E_1, E_2, E_3 and columns F_1, F_2, F_3 with B(E_a, F_b) = δ_ab; as in 1.2 we may assume they are the standard basis. A row u is *pinned* in coordinate b to value α by the one-term equation B(u, F_b) = α; similarly columns via B(E_b, v) = α.

Carriers. For an integer unknown x:
- row carriers R^1(x) = (x, 1, 1), R^2(x) = (1, x, 1), R^3(x) = (1, 1, x) (two coordinates pinned to 1, one free);
- column carriers C^1(x), C^2(x), C^3(x) likewise;
- auxiliary rows A(s) = (1, 0, s), A'(s) = (0, 1, s);
- product columns D(y, w) = (y, w, 1) and sum columns S(a, b) = (a, b, 1).

Linear links. For b ≠ b′, B(R^b(x), C^{b′}(y)) = x + y + 1 (the third coordinate contributes 1·1). So the equation B(R^b(x), C^{b′}(y)) = 1 forces y = −x. Chaining R^1 → C^2 → R^3 → C^1 → R^2 → C^3 → R^1 one obtains copies of any variable (up to sign, fixed by the parity of the chain) in every carrier type. Further B(A(s), C^1(t)) = t + s and B(A'(s), C^2(t)) = t + s, so the equations B(A(s), C^1(t)) = 0, B(A'(s), C^2(t)) = 0 force s = −t. Also B(A(s), D(y, w)) = y + s and B(A'(s), D(y, w)) = w + s, and the same for S(a, b).

Every link with right side as above negates the variable it transmits; passing through one additional row carrier changes the parity, so any copy can be given either sign.

Multiplication z = xy: take R^1(x), a product column D(y′, w), with B(R^1(x), D) = xy′ + w + 1 = 1, so w = −xy′. Link y′ to y: B(A(s), D) = 0 gives s = −y′, and B(A(s), C^1(t)) = 0 gives t = −s = y′; choose t to be a column copy of y carrying +y, so y′ = y. Link w to z the same way through A′ and C^2 (choose the copy carrying −z), so w = −z. Hence z = xy.

Addition z = x + y: a sum column S(a, b) linked as above to a = x, b = y, and the row R^3(s″) with B(R^3(s″), S) = a + b + s″ = 0 and s″ linked to −z. Hence z = x + y.

Constants: B(R^1(z), F_1) = z is a one-term equation, so z = 1, z = e, z = n are pins with right sides 1, e, n.

Each link uses only coordinates that are free on one side and pinned on the other, except the single product term in the multiplication gadget, so every equation is exactly the stated affine or product relation; every unknown that does not occur in a prescribed entry is unconstrained. Applying this to the system 𝒮 of Lemma 1.1 gives Γ°. Prescribed values: frame and pins in {0, 1}, links in {0, 1}, constants 1, e, n. So all fixed prescribed entries lie in {0, 1}. ∎

**Remark.** For r = 2 the same carriers fail: the auxiliary rows needed to read a coordinate of a two-free-coordinate column are frame rows. Whether integer rank-2 completion (one-term, r = 2) is decidable is open here.

## 5. Instances

### 5.1 Universal Diophantine equation (Matiyasevich, Jones)
𝒪 = {polynomials over ℤ}, Mark = the constant coefficients. B = multiplication ℤ × ℤ → ℤ (r = 1). The interface is the identity. Theorem 2.1 returns a fixed polynomial with two parameters in constant terms whose solvability set is the universal relation: the universal Diophantine equation. Recovered, not new.

### 5.2 Homotopy extension on one fixed CW pair
Let Y be a simply connected finite complex that is not a rational H-space, d the least degree with Y_d not a rational H-space. Manin's construction for his Theorem 8.1 (arXiv 2007.10632, §8) assigns to every B_Y-system (B_Y the rational cohomology pairing of Y_d, integral on a lattice) a finite CW pair (X_Γ, A_Γ), A_Γ a wedge of spheres, depending on the coefficients only, in which the right side c_q is carried by the map on the q-th distinguished d-sphere. With the uniform-scaling form of Manin's Lemma 8.4 (constants independent of the right sides; FibrewiseLifting §6 in ManinExtensionComplexityAndFibrewise, sha 6ef5a65) the right side enters as f|S^d_q = R c_q γ for a fixed γ ∈ π_d(Y) and fixed R, which is linear. So "f extends over X" has a pinned bilinear interface with Mark(X_Γ, A_Γ) = ⊕_q π_d(Y). Theorem 2.1 and Corollary 2.2: there is one finite CW pair (X*, A*) and one map description with two degrees (e, n) on two spheres such that extendability ⟺ n ∈ W_e; for the one fixed pair, "the set of extendable degrees is finite" is Σ⁰₂-complete, "cofinite" Σ⁰₃-complete, "decidable" Σ⁰₃-complete, "Turing-complete" Σ⁰₄-complete. (Maps must be described by degrees on a fixed CW structure; with fixed triangulations there are only finitely many simplicial maps.) The section completeness is in ManinExtensions §2; the index-set statements are new.

Comparison with Čadek–Krčál–Matoušek–Vokřínek–Wagner (arXiv 1302.2370, Theorem 1.1): (a) fixes the target, (b) fixes the source pair; here pair, target and the map off two spheres are all fixed.

### 5.3 Cross-Gram realisation in a fixed lattice
Let L be an integral lattice with a unimodular sublattice summand on which the form is B (examples: the hyperbolic plane U; any even unimodular lattice; the Néron–Severi lattice of an elliptic K3 surface with a section, which contains U; H_3(T⁶; ℤ) with the intersection form, unimodular alternating of rank 20). Consider: given a partial integer matrix C on index sets I × J, are there classes x_i, y_j ∈ L with ⟨x_i, y_j⟩ = C_ij on the prescribed entries?

(a) *Partial*: let L be unimodular of rank r with Gram matrix G. Because the x's and the y's are independent families, the substitution y ↦ Gy (a bijection of ℤ^r) turns ⟨x, y⟩ into the standard pairing. Hence with linear combinations of entries allowed (Theorem 1.2, r ≥ 1), or with single entries only (Theorem 4.3, r ≥ 3, using a rank-3 piece: fix all coordinates beyond the third to 0 by pins against frame vectors), there is a fixed partial pattern with two varying entries realising every c.e. set. For a nondegenerate non-unimodular L (for example the Néron–Severi lattice U ⊕ (root lattices) of an elliptic K3 surface with a section) the same holds with linear combinations allowed, by Theorem 1.3 (proved modulo the cited compiler).

(b) *Full*: if every entry is prescribed and L = Λ is unimodular of rank r, a realisation exists iff rank C ≤ r: decidable. Proof: change variables so that ⟨x, y⟩ = xᵀy; necessity is clear; for sufficiency let L′ be the saturation of the row lattice of C in ℤ^J, free of rank ρ ≤ r with basis matrix Q (ρ × |J|); then C = PQ with P integral; pad P and Q with zero columns/rows to inner dimension r.

So cross-Gram realisation in one fixed lattice is decidable when the Gram data are complete and Σ⁰₁-complete, already for one fixed pattern, when they are partial. For the alternating intersection form on 3-cycles of T⁶ this is the statement that partial intersection-number data of integral 3-cycles are universal and complete data are decidable (the physical problem, with special Lagrangian and tadpole conditions, is a separate question; the complete-data decidability matches the brane-spectrum observation that the full chiral matrix is decidable).

### 5.4 Integer matrix completion
Theorem 4.2 and 4.3: rank ≤ 1 decidable; rank 3 a fixed pattern with two varying entries is universal (undecidability of rank-3 completion: Shitov 1611.01559). Over ℚ the same construction works with GL_3(ℚ) frames, so rational rank-3 completion with a fixed pattern realises every set Diophantine over ℚ; since ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130), it realises every c.e. set: rational rank-3 matrix completion is undecidable, with a fixed pattern.

### 5.5 One fixed plane configuration over ℚ
**[Corrected 2026-12-10: see `Correction-5.5.md`. The statement holds, and is now proved in full, for weak configurations (incidences and non-incidences prescribed, coincidences allowed); the matroid reading and the appeal to Sturmfels below are not justified.]** *Original text: proved modulo the von Staudt–Sturmfels encoding* (Sturmfels, Bull. AMS 17 (1987), which turns a polynomial system over ℤ into a planar incidence configuration whose rational realisations, relative to a projective frame, correspond to rational solutions, with non-degeneracy enforced by the construction): apply it to the fixed rational system obtained from Lemma 1.1 by forcing integrality of all unknowns with the Diophantine definition of ℤ in ℚ. The parameters e, n become the coordinates of two marked points on the base line relative to the frame points 0, 1, ∞, i.e. two cross-ratios. Result: there is one finite incidence configuration in the rational projective plane with two marked quadruples of collinear points such that it has a rational realisation with the two cross-ratios equal to (e, n) iff n ∈ W_e. In particular rational realisability of a fixed configuration with one prescribed cross-ratio is Σ⁰₁-complete. Sturmfels proved that rational realisability of matroids is equivalent to H10(ℚ); with Bhargava–Burungale this becomes undecidable, and the statement above is its fixed-object form.

## 6. Comparison with Mnëv–Vakil

Mnëv's universality theorem (realisation spaces of rank-3 oriented matroids realise every primary semialgebraic set up to stable equivalence) and Vakil's Murphy's law (Invent. Math. 164 (2006): every singularity type over ℤ occurs on the Hilbert scheme and many other moduli spaces) say that *as the object varies*, the space of realisations takes every possible shape. Theorem 2.1 says that *with the object fixed*, the set of markings for which a realisation exists takes every possible c.e. shape. The two are linked by 5.4–5.5: Mnëv's configurations are rank-3 matrices with prescribed zero patterns, and Theorem 4.3 is the integer and fixed-object counterpart (prescribed values rather than prescribed zeros). What is new compared with Mnëv–Vakil is (i) the object is fixed; (ii) the universality is of the answer set of a decision problem, and comes with the exact index-set complexities of Corollary 2.2; (iii) a sharp mechanism: pinned bilinear interfaces suffice (Theorem 2.1) and affine ones never suffice (Theorem 3.1).

## 7. Non-instances and open questions

1. **Degree sets.** The realisation of symmetric c.e. sets as D(M, N) of closed 8-manifolds (SymmetricComputablyEnumerableDegreeSets) has a target depending on the set (the hyperbolic factor P needs vol(P) > v_3‖Y‖ with Y set-dependent), so it is not a fixed-target interface. Open: is there one closed manifold N and a computable family M_e with D(M_e, N) = {0} ∪ W_e ∪ (−W_e)?
2. **Rank-2 completion over ℤ** (one-term, r = 2): open.
3. **Rings.** Theorem 1.3 over finitely generated base rings with infinite image ideal: expected from the finite-image dichotomy (which is largely Garreta–Miasnikov–Ovchinnikov arXiv 1805.02573 Lemma 4.1 plus Koymans–Pagano), not proved here in fixed-pattern form.
4. **Necessity in general.** Theorem 3.1 shows affine interfaces never suffice; we do not prove that every fixed-object-universal problem has a bilinear interface (it need not: Novikov–Boone groups and universal Turing machines are fixed-object universal through other encodings). The claim is about interfaces, not about problems.
