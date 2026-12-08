# Short isomorphisms of class-2 nilpotent groups are NP-hard to find

Written proof, not independently audited.

## 0. Setting

An integral alternating tensor A: Z^n × Z^n → Z^m (alternating Z-bilinear) whose values span Z^m defines the torsion-free class-≤2 nilpotent group

  G_A = ⟨x_1, …, x_n, z_1, …, z_m | z_k central, [x_i, x_j] = z^{A(e_i, e_j)}⟩,

with normal form x_1^{p_1} ⋯ x_n^{p_n} z^{c} (p ∈ Z^n, c ∈ Z^m) and Mal'cev coordinates (p, c). Since the values span Z^m, [G_A, G_A] = ⟨z⟩ ≅ Z^m and G_A^{ab} ≅ Z^n.

**Lemma 0.1 (isomorphisms = pseudo-isometries).** Homomorphisms G_A → G_B that are isomorphisms correspond to triples (P, Q, c) with P ∈ GL_n(Z), Q ∈ GL_m(Z), c ∈ (Z^m)^n arbitrary, and

  B(Pu, Pv) = Q A(u, v) for all u, v,   (∗)

via φ(x_j) = x^{Pe_j} z^{c_j}, φ(z_k) = z^{Qe_k}.

*Proof.* In class 2 the commutator of x^{p} z^{c} and x^{q} z^{d} is z^{B(p,q)}, so the relations of G_A are respected iff (∗) holds. P is the induced map on abelianisations and Q the induced map on derived subgroups; φ is bijective iff both are (five lemma). ∎

*Height.* The height of φ is the largest absolute value of a Mal'cev coordinate of φ(x_j), φ(z_k). Taking c = 0 shows: the least height of an isomorphism G_A → G_B equals min max(‖P‖_∞, ‖Q‖_∞) over pseudo-isometries (P, Q); and every isomorphism of height ≤ N has ‖P‖_∞ ≤ N.

**Problem BISO_N.** Given A, B (entries in binary), decide whether G_A → G_B has an isomorphism of height ≤ N.

## 1. Result

**Theorem 1 (PROVED).** For every fixed N ≥ 1, BISO_N is NP-complete under deterministic polynomial-time many-one reductions. Hardness holds on instances where G_A and G_B are always isomorphic, both equal to H_3(Z)^k × Z^r (H_3 the integral Heisenberg group), i.e. B is a second presentation of the same group. Membership holds also with N part of the input in unary or binary.

So deciding *whether two presentations of the same class-2 group admit a short isomorphism* is NP-complete, although the isomorphism problem on these inputs is trivial.

*Membership.* Guess P, Q with entries in [−N, N], check det P, det Q = ±1 (Bareiss) and (∗). ∎

## 2. The gadget

**The fixed form.** Let Y = Z^{2k} with basis a_1, b_1, …, a_k, b_k, R = Z^r, V = Y ⊕ R, W = Z^k, and

  A(a_i, b_i) = w_i = −A(b_i, a_i), all other pairings of basis vectors 0 (in particular R = rad A).

Then G_A = H_3(Z)^k × Z^r. Write A_Y for the restriction to Y.

**Lemma 2.1 (blocks are permuted).** If (g, Q) is a pseudo-isometry of A_Y, then g maps each block Y_i = ⟨a_i, b_i⟩ onto some block Y_{π(i)}.

*Proof.* For y = Σ(α_i a_i + β_i b_i), the map A(y, ·): Y → W ⊗ Q has image spanned by the w_i with (α_i, β_i) ≠ 0, so its rank is the number of blocks on which y is nonzero. From A(gy, gv) = Q A(y, v) the rank of A(gy, ·) equals that of A(y, ·). So g maps the set of rank-1 vectors, which is ∪_i (Y_i ∖ 0), to itself. A rank-2 sublattice contained in a finite union of the rank-2 sublattices Y_j lies in one of them (a Q-vector space is not a finite union of proper subspaces). Since g is invertible, it permutes the blocks. ∎

**Lemma 2.2 (shape of the automorphisms).** Every pseudo-isometry (M, Q) of A has, in the decomposition V = Y ⊕ R, the block form M = [[g, 0], [h, κ]] with (g, Q) a pseudo-isometry of A_Y, h: Y → R arbitrary, κ ∈ GL(R).

*Proof.* A(Mρ, Mv) = Q A(ρ, v) = 0 for ρ ∈ R and all v, and M is onto, so M(R) ⊆ rad A = R. The induced map on V/R = Y is g, and (∗) only sees classes modulo R. ∎

**The bounded lattice problem.** Fix N ≥ 1. An instance I = (C′, t) consists of a matrix C′ ∈ {0, 1}^{s × r} and t ∈ Z^s; it asks whether

  ∃ h ∈ [−N, N]^r with |(C′h)_ρ − t_ρ| ≤ N for every row ρ.

**Lemma 2.3.** This problem is NP-complete for every fixed N ≥ 1.

*Proof.* From positive 1-in-3-SAT with variables x_1, …, x_r. For each variable two rows equal to e_x, with targets t = N (giving x ≥ 0) and t = −(N−1) (giving x ≤ 1); together with |x| ≤ N they force x ∈ {0, 1}. For each clause (a, b, c) two rows equal to e_a + e_b + e_c with targets 1 − N (sum ≤ 1) and 1 + N (sum ≥ 1). A 0/1 assignment satisfies all rows iff it is a 1-in-3 solution. ∎

## 3. The reduction

Given I = (C′, t) with s rows, take k = s + 2 blocks. Index the rows of C′ by the 2s basis vectors a_i, b_i of blocks 3, …, s + 2, using only s of them (unused rows: zero row of C′ and target 0). Reserve
- row a_1: target t_{a_1} = −1 and C′-row 0;
- row b_1: target 0 and C′-row 0;
- a *guard row* a_2: target t_{a_2} = N and C′-row 0.
Extend C′ to a 2k × r matrix and t to t ∈ Z^{2k} accordingly (all entries listed; every other row is 0).

Let T ∈ GL(Y) be the identity except T a_1 = −t; its (a_1, a_1) entry is 1, so det T = 1. Let

  C = [[T, C′], [0, I_r]] ∈ GL_n(Z)  (n = 2k + r),  B := A ∘ (C^{−1} × C^{−1}).

C^{−1} = [[T^{−1}, −T^{−1}C′], [0, I_r]] with T^{−1} the identity except T^{−1}a_1 = 2a_1 + t (indeed T = I + v a_1^⊤ with v = −t − a_1, v_{a_1} = 0, so T^{−1} = I − v a_1^⊤). B is integral, computed in polynomial time, its values span W, and G_B ≅ G_A.

**Translating isomorphisms.** (P, Q) satisfies B(Pu, Pv) = Q A(u, v) iff M := C^{−1}P is a pseudo-isometry of A with multiplier Q. By Lemma 2.2, P = CM with M = [[g, 0], [h, κ]], so

  P = [[Tg + C′h, C′κ], [h, κ]].

For a basis vector e_j of Y, column j of P is (T g e_j + C′h_j ; h_j), where h_j = h e_j.

**Completeness.** Let x ∈ {0,1}^r solve I (any solution of the 1-in-3 instance). Take g = I, Q = I, κ = I, h a_1 = x and h e_j = 0 for the other basis vectors. Column a_1 of P is (−t + C′x ; x): its entries are 1 in row a_1, −N in the guard row, 0 in row b_1, (C′x)_ρ − t_ρ ∈ [−N, N] in the constraint rows, and x ∈ {0,1}^r below. The other Y-columns are standard basis vectors. The R-columns are (C′ ; I), with entries in {0, 1}. So ‖P‖_∞ ≤ N and ‖Q‖_∞ = 1: an isomorphism of height ≤ N exists.

**Soundness.** Let φ be an isomorphism of height ≤ N; then ‖P‖_∞ ≤ N. Since g is invertible, some basis vector e_j has γ := (g e_j)_{a_1} ≠ 0. By Lemma 2.1, g e_j lies in a single block, which must be Y_1: g e_j = γ a_1 + δ b_1. Then T g e_j = −γ t + δ b_1, and column j of P is (−γ t + δ b_1 + C′h_j ; h_j).
- Guard row a_2: |−γ N| ≤ N, so γ = ±1.
- Constraint rows ρ (in blocks ≥ 3): |(C′h_j)_ρ − γ t_ρ| ≤ N. With h* := γ h_j this reads |(C′h*)_ρ − t_ρ| ≤ N, and ‖h*‖_∞ = ‖h_j‖_∞ ≤ N.
So h* solves I. ∎

This proves Theorem 1.

## 4. Consequences and remarks

- **Tensor form.** The same proof shows: deciding whether two integral alternating tensors are pseudo-isometric by some (P, Q) with ‖P‖_∞ ≤ N (or max(‖P‖_∞, ‖Q‖_∞) ≤ N) is NP-complete for every fixed N ≥ 1, even on pairs that are always pseudo-isometric over Z.
- **Witness growth is not the issue.** On every hard instance an isomorphism of height max(N, ‖t‖_∞ + 1) exists (take h = 0), so the hardness is not caused by huge least witnesses; it is a statement at a fixed height. It is independent of the separate phenomenon that least integral isomorphisms can be exponentially large in general. No inapproximability of the least height is claimed (the gap is additive 1).
- **Contrast with finite fields.** Over F_q the analogous decision problem (alternating pseudo-isometry, i.e. class-2 exponent-p group isomorphism for p odd) is in NP ∩ coAM, so it is not NP-complete unless the polynomial hierarchy collapses. The height bound over Z is what creates the NP-hardness: it turns the coset of the integral automorphism group into a closest-vector problem in the ℓ∞ norm (the shear block h).
- **Relation to feasible Manin 7.2.** There, bounded solvability of B-systems is NP-complete and unbounded solvability is undecidable; here the unbounded problem on the hard instances is trivially "yes", and the bounded problem is NP-complete. Both say the box, not the algebra, carries the NP-hardness on these families.

## 5. Self-check and weakest step

- Lemma 2.1 is the only structural input; it needs the w_i to be linearly independent (they are a basis of W).
- In soundness only the column with γ ≠ 0 is used, and only rows outside block 1 except the guard; δ is unconstrained and harmless because row b_1 carries target 0 and a zero C′-row.
- The R-columns impose no condition in the soundness direction; in the completeness direction κ = I keeps them in {0, 1}.
- The groups have an abelian direct factor Z^r (the radical). **Weakest point / open:** NP-hardness for *stem* groups (Z(G) = [G, G], equivalently rad A = 0) is not proved; the shear h, which carries the lattice problem, lives in the radical.

## References

R. Baer (class-2 groups and bilinear maps); J. A. Grochow, Y. Qiao, Isomorphism problems for tensors, groups, and cubic forms (arXiv 1907.00309) for the finite-field side and TI ∈ NP ∩ coAM; P. van Emde Boas, Another NP-complete partition problem and the complexity of computing short vectors in a lattice (1981); T. J. Schaefer (1-in-3-SAT); E. H. Bareiss (fraction-free determinants); F. Grunewald, D. Segal (decidability of isomorphism of f.g. nilpotent groups). Repository package: FeasibleManinBilinearSystems.
