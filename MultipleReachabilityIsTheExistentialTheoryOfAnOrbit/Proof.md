# Proofs

Conventions. R̄ = (R, +, ·, <). P is a d²-ary predicate interpreted as P_M = {M^n : n ∈ N}. Real algebraic constants are allowed in formulas, since they are ∅-definable in R̄. A sentence is **positive existential** (∃⁺) if it has the form ∃y [φ(y) ∧ ⋀_{i} P(y_{B_i})], with φ quantifier-free in the field language and each y_{B_i} a block of d² variables. It is **existential** (∃) if negated atoms ¬P(y_{B_j}) are also allowed. "Semialgebraic" means with real algebraic parameters.

## 1. Theorem 1: OMR ≡ MR ≡ Th_{∃+}

**(a) OMR_m → ∃⁺.** Given (M, S, T_1, …, T_m), the instance is positive iff

  ∃x ∃A ∃C_1 … C_{m−1} ∃B_1 … B_m [ P(A) ∧ ⋀ P(C_j) ∧ x ∈ S ∧ B_1 = A ∧ ⋀_{j<m} B_{j+1} = B_j M C_j ∧ ⋀_j B_j x ∈ T_j ].

If A = M^a and C_j = M^{c_j}, then B_j = M^{n_j} with n_1 = a and n_{j+1} = n_j + 1 + c_j. These are exactly the strictly increasing sequences of times. MR_m is the case T_1 = … = T_m.

**(b) ∃⁺ → OMR.** Let σ = ∃y [φ(y) ∧ ⋀_{i=1}^{ℓ} P(y_{B_i})]. Rename the blocks as matrix variables Y_1, …, Y_ℓ; if blocks overlap, add the equalities of the shared coordinates to φ. Eliminate the remaining variables by Tarski–Seidenberg, so σ ⟺ ∃n ∈ N^ℓ ψ(M^{n_1}, …, M^{n_ℓ}) with ψ semialgebraic. Split over the finitely many ordered set partitions π = (π_1 < … < π_k) of {1, …, ℓ} (the weak orders of n). For each π let ψ_π(Z_1, …, Z_k) := ψ(Y_i := Z_{block(i)}). Then

  σ ⟺ ⋁_π ∃ 0 ≤ ν_1 < … < ν_k  ψ_π(M^{ν_1}, …, M^{ν_k}).

For each π build an OMR_k instance on R^{d×d} × (R^{d×d})^k with

  M′(Y, Z_1, …, Z_k) = (MY, Z_1, …, Z_k),
  S_π = {(I, Z) : ψ_π(Z)},
  T_j = {(Y, Z) : Y = Z_j}.

M′ is rational, equals (I_d ⊗ M) ⊕ I_{kd²} in a vectorisation, and M′^ν(I, Z) = (M^ν, Z). So the instance is positive iff ∃Z ψ_π(Z) together with ν_1 < … < ν_k and M^{ν_j} = Z_j, which is the π-disjunct. The matrix M′ is diagonalizable iff M is, Spec M′ = Spec M ∪ {1}, the moduli generate the same group, and real spectrum is preserved. The targets T_j are linear subspaces.

**(c) ∃⁺ → MR.** Assume n ↦ M^n is injective on N. Otherwise M is eventually periodic, P_M is finite and everything is decidable by Tarski. Split over set partitions π of {1, …, ℓ} (equalities among the n_i only) into ∃ distinct ν_1, …, ν_k with ψ_π(M^ν). Use the M′ and S_π of (b), and add to S_π the condition that Z_1, …, Z_k are pairwise distinct. Take the single target T = ⋃_j {Y = Z_j}. Along the orbit of (I, Z) a visit at time ν means M^ν ∈ {Z_1, …, Z_k}. By injectivity each Z_j is hit at most once, and the Z_j are distinct. So "≥ k visits" holds iff every Z_j equals some M^{ν_j}, with the ν_j distinct. This is the π-disjunct. ∎

**1′.** Combine Theorem 1(b) with Goel's Theorems 1.1 and 1.2(1) applied to M′. For d = 2, Goel's Theorem 1.2(2) is not available for M′, since dim M′ > 2. But a diagonalizable planar M has either non-real conjugate eigenvalues of equal modulus (modulus rank ≤ 1, Theorem 1.1) or real spectrum of modulus rank ≤ 2 (Theorem 1.2(1)). Both properties pass to M′. ∎

## 2. Theorem 2: negated orbit atoms

Throughout, M is diagonalizable and lies in Goel's classes: modulus rank ≤ 1, or real spectrum with modulus rank ≤ 2. We assume the announced effective Subspace theorem, through Goel's Theorem 3.4 and Propositions 5.2 and 6.2. Pass to Goel's normal form (Lemma 4.1): after splitting the times into residues mod L and removing the kernel, M is invertible and block-diagonal, with
- positive eigenvalues r^{q_i} and blocks r^{q_j}R_{θ_j} (rank ≤ 1; the rotation group torsion-free), or
- eigenvalues β_1^{p_i}β_2^{q_i} (real rank 2).

Residue splitting and kernel removal are Presburger operations on the time variables, so the class of problems below is preserved. In normal form n ↦ M^n is injective on Z, unless M = I, which is trivial.

**G-sets and G-instances.** A *G-set* is a set of the form

  G(Π, ν, W) = { a ∈ Π : ν(a) ∈ N^ℓ, (M^{ν_1(a)}, …, M^{ν_ℓ(a)}) ∈ W } ⊆ Z^k,

where Π ⊆ Z^k is Presburger-definable, ν: Z^k → Z^ℓ is an integer affine map and W is semialgebraic. A *G-instance* asks whether a G-set is non-empty.

**Lemma 2.1 (Goel).** G-instances are decidable.

*Proof.* Write Π as a finite union of sets C ∩ (w + Λ), with C a closed rational polyhedron and w + Λ an affine lattice, and parametrise w + Λ by Z^{k′} affinely. The conditions ν(a) ≥ 0 are rational inequalities and join C. By Goel's Lemma 4.2, M^{ν_i(a)} is a fixed semialgebraic function of:
- the scales r^{ν_i(a)} and torus points θ^{ν_i(a)} (rank ≤ 1); or
- (β_1^{ν_i(a)}, β_2^{ν_i(a)}) (real rank 2).

The exponents are affine in a. So the question is an instance of Goel's Proposition 5.2, with p = 0, affine scale map a ↦ (ν_i(a))_i and affine torus homomorphism a ↦ (θ^{ν_i(a)})_i. Equivalently it is an instance of Proposition 6.2, with L^{(1)} = L^{(2)} = ν up to the exponent matrices (p_i), (q_i). Both propositions allow arbitrary computable affine exponent maps and closed rational polyhedra. ∎

**Closure properties.** A finite intersection of G-sets is a G-set: take the product of the ν's and of the W's. The complement in Z^k of a G-set is a finite union of G-sets:

  Z^k \ G(Π, ν, W) = (Z^k \ Π) ∪ (Π ∩ {some ν_i < 0}) ∪ G(Π ∩ {ν ≥ 0}, ν, W^c). The first two pieces are Presburger sets, which are G-sets with W = everything. So finite Boolean combinations of G-sets are finite unions of G-sets, effectively.

**Lemma 2.2 (orbit membership of a semialgebraic function).** Let U ⊆ (R^{d×d})^ℓ be semialgebraic, h: U → R^{d×d} semialgebraic, Π ⊆ Z^k Presburger and ν: Z^k → Z^ℓ affine. Write x(a) := (M^{ν_i(a)})_i. Then

  E := { a ∈ Π : ν(a) ≥ 0, x(a) ∈ U, h(x(a)) ∈ P_M }

is effectively a finite union of G-sets.

*Proof.* Induction on dim U. If U = ∅ there is nothing to prove. Let Γ ⊂ (C^{d×d})^{ℓ+1} be the graph of h and V its Zariski closure. Then dim V = dim Γ = dim U. Let pr: V → (C^{d×d})^ℓ be the first projection, V_∞ := {v ∈ V : dim_v pr^{-1}(pr(v)) ≥ 1}, a closed subvariety, and Z_∞ := Zariski closure of pr(V_∞). Since the fibres of pr|V_∞ have dimension ≥ 1, dim Z_∞ ≤ dim V − 1 = dim U − 1. All of this is computable by elimination theory.

*Split Π.* The set Π_∞ := {a ∈ Π : x(a) ∈ Z_∞} is the solution set of polynomial equations in the torus coordinates of x(a). By Goel's Theorem 3.4(a), with Remark 3.6 for the affine constants, it is a computable finite union of affine sublattices intersected with Π, hence Presburger. Let Π_fin := Π \ Π_∞, also Presburger.

*On Π_∞.* E ∩ Π_∞ is the set E′ for the restriction h′ = h|_{U ∩ Z_∞} and Π_∞. Here dim(U ∩ Z_∞) ≤ dim U − 1, so the induction hypothesis applies.

*On Π_fin.* Consider (a, n′) ↦ (x(a), M^{n′}) on Z^{k+1}. By Theorem 3.4(a) again, Λ := {(a, n′) : (x(a), M^{n′}) ∈ V} is a computable finite union of affine lattices Λ_t ⊆ Z^{k+1}. Let K_t := {n′ : (0, n′) ∈ Λ_t − Λ_t} be the vertical part of the lattice of Λ_t. If K_t ≠ 0 and a ∈ pr(Λ_t), then (x(a), M^{n′}) ∈ V for infinitely many n′, which give infinitely many distinct points M^{n′} by injectivity. So pr^{-1}(x(a)) is infinite, x(a) ∈ pr(V_∞) ⊆ Z_∞, and a ∉ Π_fin. Hence for a ∈ Π_fin only the Λ_t with K_t = 0 contribute. On such a Λ_t the projection is injective, pr(Λ_t) is an affine lattice, and n′ = α_t(a) for an integer affine function α_t on pr(Λ_t). If h(x(a)) = M^{n′} with n′ ≥ 0, then (a, n′) ∈ Λ. Therefore

  E ∩ Π_fin = ⋃_{t : K_t = 0} G( Π_fin ∩ pr(Λ_t), (ν, α_t), Γ ∩ (U × R^{d×d}) ),

where the exponent map (ν, α_t) carries the condition α_t(a) ≥ 0 and the target set is the semialgebraic graph Γ. ∎

**Lemma 2.3 (removing negated atoms from the real variables).** Every ∃-sentence σ is effectively equivalent to a finite disjunction of sentences

  ∃g_1 … g_ℓ [ ⋀ P(g_i) ∧ ψ(g) ∧ ⋀_{j∈J} ¬P(h_j(g)) ],

with ψ semialgebraic and h_j semialgebraic functions defined on ψ.

*Proof.* Write σ = ∃g ∃w [φ(g, w) ∧ ⋀ P(g_i) ∧ ⋀_{j} ¬P(π_j(g, w))]. Here g collects the positively asserted blocks and π_j(g, w) is the j-th negated block, a tuple of coordinates of (g, w). Take a cylindrical algebraic decomposition of the set {φ} with the g-coordinates first. It gives finitely many cells C, each lying over a cell B_C of g-space, with fibres C_g connected Nash cells for g ∈ B_C. For each (C, j) the set B_{C,j} := {g ∈ B_C : w ↦ π_j(g, w) is constant on C_g} is semialgebraic. On it the constant value is a semialgebraic function h_{C,j}(g).

*Claim.* For g fixed, {w : φ(g, w) ∧ ⋀_j π_j(g, w) ∉ P_M} ≠ ∅ iff there is a cell C with g ∈ B_C and h_{C,j}(g) ∉ P_M for every j with g ∈ B_{C,j}.
- (⇐) Take such a C. For j with π_j non-constant on C_g and p ∈ P_M, the set C_g ∩ π_j^{-1}(p) is closed in C_g with empty interior. If it had interior, the Nash map π_j would equal p on an open subset of the connected Nash manifold C_g, hence everywhere, by the identity theorem. Since P_M is countable, the union over p and j is meagre in C_g, and C_g is a Baire space. So some w ∈ C_g avoids all of them. For constant π_j the value h_{C,j}(g) ∉ P_M.
- (⇒) If every cell has a j with π_j ≡ h_{C,j}(g) ∈ P_M on C_g, then every w in the fibre violates some negated atom.

Expanding "for every j with g ∈ B_{C,j}" over the finitely many subsets of indices gives the stated disjunction. ∎

**Proof of Theorem 2.** By Lemma 2.3 it suffices to decide ∃g ∈ P_M^ℓ [ψ(g) ∧ ⋀_{j∈J} h_j(g) ∉ P_M]. With g_i = M^{a_i}, a ∈ N^ℓ, this asks whether

  G(N^ℓ, id, ψ) ∩ ⋂_{j} (Z^ℓ \ E_j)

is non-empty, where E_j is the set of Lemma 2.2 for h_j. By Lemma 2.2 and the closure properties, this set is an effective finite union of G-sets. Lemma 2.1 decides each. ∎

## 3. Theorem 3: a Jordan block makes the positive existential theory Σ⁰₁-complete

Membership: an ∃⁺-sentence is ∃n ∈ N^ℓ ψ(M^n), and each ψ(M^n) is decidable by Tarski. So Th_{∃+} ∈ Σ⁰₁.

Hardness. Let J_k(λ), k ≥ 2, λ ≠ 0, be a Jordan block of M, and let c ∈ GL_d(Q̄) put M in Jordan form with this block first. For n ≥ d,

  (c^{-1}M^n c)_{11} = λ^n,  (c^{-1}M^n c)_{12} = nλ^{n−1}.

So ν(A) := λ(c^{-1}Ac)_{12}/(c^{-1}Ac)_{11} is a semialgebraic function, computed through real and imaginary parts, with ν(M^n) = n for n ≥ d. Given a Diophantine equation Q(x_1, …, x_s) = 0 over N, form

  ∃C_1 … C_s [ ⋀ P(C_i) ∧ Q(ν(M^d C_1) − d, …, ν(M^d C_s) − d) = 0 ].

M^d C_i = M^{d+c_i}, so ν(M^d C_i) − d = c_i ranges over N. The sentence is true iff Q has a solution in N. H10 over N is undecidable, so Th_{∃+} is Σ⁰₁-complete (Matiyasevich). Combined with Theorem 1(b), OMR and MR for the matrices (I ⊗ M) ⊕ I_k are undecidable. This is the positive existential refinement of Hieronymi–Walsberg–Xu, arXiv:1809.02273, Corollary 4.3, whose function h(a^i, a^j) = i/j is the quotient of two such ν's. ∎

## 4. Remark: dimension 9 with a hypersurface target (superseded)

The sibling package UnipotentMultipleReachabilityIsIntegerPointsOnSemialgebraicSets proves the stronger statement, with nine hyperplanes as target. We keep this variant because it uses a single algebraic hypersurface as target and shows that the step c of the shear can itself carry an unknown.

We use the following fact, as stated by Karimov–Kelmendi–Ouaknine–Worrell (arXiv:2403.06515, introduction): Hilbert's tenth problem is undecidable for 9 variables. Matiyasevich and Jones proved it in the stronger form that there is a polynomial U(κ, x_1, …, x_9) ∈ Z[κ, x] such that {κ ∈ N : ∃x ∈ N^9 U(κ, x) = 0} is Σ⁰₁-complete (cited by name, not opened).

Coordinates (u, c, w_3, …, w_9) ∈ R^9. Let

  M_9: (u, c, w) ↦ (u + c, c, w),

that is, M_9 = J_2(1) ⊕ I_7 ∈ Q^{9×9}, so M_9^n(u, c, w) = (u + nc, c, w). For a polynomial Q(x_1, …, x_9) put

  S_Q = { (u, c, w) : c ≥ 1, u ≤ 0, and, writing z_j := w_j/c: c < z_3 < z_4 < … < z_9 and c^D · Q(−u/c, c − 1, z_3 − c − 1, z_4 − z_3 − 1, …, z_9 − z_8 − 1) = 0 },

with D large enough to clear denominators (c ≥ 1, so this is semialgebraic). Targets:

  T_1 = {u = 0}, T_2 = {u = c²}, T_j = {u = w_j} (3 ≤ j ≤ 9);  T = T_1 ∪ … ∪ T_9 = {u(u − c²)∏_{j}(u − w_j) = 0}.

T_1 and T_j are hyperplanes, T_2 is a quadric and T is a hypersurface of degree 10, all independent of Q.

*Visits.* For x = (u, c, w) ∈ S_Q the orbit coordinate u + nc is strictly increasing in n, because c ≥ 1. It equals 0 at n = −u/c, equals c² at n = −u/c + c, and equals w_j at n = −u/c + z_j. On S_Q these nine values are strictly increasing: 0 < c² < c z_3 < … < c z_9. So each value is attained at most once, at most at one real time.

(⇒) Suppose x ∈ S_Q visits T at least 9 times. Then all nine values are attained at natural times n_1 < … < n_9. So a := −u/c ∈ N, a + c ∈ N, and a + z_j ∈ N. Hence c ∈ Z_{≥1} and z_j ∈ Z, and with c < z_3 < … < z_9 the numbers

  x_1 = a, x_2 = c − 1, x_3 = z_3 − c − 1, x_j = z_j − z_{j−1} − 1 (j ≥ 4)

lie in N and satisfy Q(x) = 0.

(⇐) Given x ∈ N^9 with Q(x) = 0, put a = x_1, c = x_2 + 1, z_3 = c + 1 + x_3, z_j = z_{j−1} + 1 + x_j, w_j = c z_j and u = −ac. This point lies in S_Q and visits T_1, …, T_9 at the times a < a + c < a + z_3 < … < a + z_9.

So MR_9(M_9, S_Q, T) and OMR_9(M_9, S_Q; T_1, …, T_9) are both positive iff Q has a solution in N^9. Taking Q = U(κ, ·) gives a computable one-parameter family κ ↦ S_κ on which MR_9 is Σ⁰₁-hard. Membership in Σ⁰₁ holds as in §3. ∎

*Comparison.* KKOW encode Q through a size-10 Jordan block and a hyperplane, at dimension 10. Here the nilpotent step c is itself an unknown, forced to be an integer by the second visit, which saves one coordinate. The price is a nonlinear target. For OMR the price is a single quadric target T_2, since the other targets can be hyperplanes. Whether MR_9 with a hyperplane target is undecidable in dimension 9 is not settled here.
