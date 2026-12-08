# Short isomorphisms of stem class-2 nilpotent groups are NP-hard to find

Written proof, not independently audited.

This continues the package BoundedHeightNilpotentIsomorphism, which proved NP-completeness of the bounded-height isomorphism problem for torsion-free class-2 nilpotent groups using groups with an abelian direct factor, and left the stem case (centre equal to the derived subgroup) open. Here the stem case is settled, already with two central generators.

## 0. Setting (as in the earlier package)

An integral alternating tensor A: Z^n × Z^n → Z^m whose values span Z^m defines

  G_A = ⟨x_1, …, x_n, z_1, …, z_m | z_k central, [x_i, x_j] = z^{A(e_i, e_j)}⟩,

with Mal'cev coordinates (p, c) for x^{p} z^{c}. Then [G_A, G_A] = ⟨z⟩ ≅ Z^m, G_A^{ab} ≅ Z^n, and Z(G_A) = {x^p z^c : A(p, ·) = 0}. So G_A is **stem** (Z(G_A) = [G_A, G_A]) iff rad A = 0.

**Lemma 0.1 (earlier package).** Isomorphisms G_A → G_B are the maps x_j ↦ x^{Pe_j} z^{c_j}, z_k ↦ z^{Qe_k} with P ∈ GL_n(Z), Q ∈ GL_m(Z), c arbitrary and

  B(Pu, Pv) = Q A(u, v) for all u, v.   (∗)

The least height of an isomorphism is min max(‖P‖_∞, ‖Q‖_∞) over pseudo-isometries (P, Q) (take c = 0), and every isomorphism of height ≤ N has ‖P‖_∞, ‖Q‖_∞ ≤ N.

**Problem SBISO_N.** Given integral alternating A, B with zero radical and spanning values (entries in binary), decide whether there is an isomorphism G_A → G_B of height ≤ N.

## 1. Result

**Theorem 1 (PROVED).** For every fixed N ≥ 1, SBISO_N is NP-complete under deterministic polynomial-time many-one reductions. Hardness holds on instances with m = 2 central generators where G_A and G_B are two presentations of the same stem group

  H_{2a+1}(Z) × H_{2b+1}(Z),  a ≠ b,

H_{2a+1}(Z) the integral Heisenberg group of rank-2a abelianisation and cyclic centre. Membership holds with N in unary or binary.

*Membership.* Guess P, Q with entries in [−N, N], check det P, det Q = ±1 and (∗). ∎

## 2. The gadget

Fix the instance size data r ≥ 1 and u ≥ 2 with u ≠ r + 1. Let

- E = Z^{2r+2} with basis a_1, b_1, ρ_1, …, ρ_r, σ_1, …, σ_r;
- F = Z^{2u} with basis a_2, b_2, …, a_{u+1}, b_{u+1};
- V = E ⊕ F, W = Z^2 with basis w_1, w_2.

Define A: V × V → W by

  A(a_1, b_1) = w_1, A(ρ_l, σ_l) = w_1 (1 ≤ l ≤ r), A(a_i, b_i) = w_2 (2 ≤ i ≤ u + 1),

alternating, all other pairings of basis vectors 0. So A restricted to E is w_1 times a unimodular symplectic form ω_E, A restricted to F is w_2 times a unimodular symplectic form ω_F, and A(E, F) = 0. Then rad A = 0, the values span W, and G_A = H_{2r+3}(Z) × H_{2u+1}(Z), a stem group.

Write R = ⟨ρ_1, …, ρ_r⟩ (an isotropic sublattice of E) and S = ⟨σ_1, …, σ_r⟩.

**Lemma 2.1 (the two blocks are preserved).** If (M, Q) is a pseudo-isometry of A, then M(E) = E and M(F) = F; M|_E is a similitude of ω_E with multiplier ±1 and M|_F one of ω_F with multiplier ±1, and Q w_1 = ±w_1, Q w_2 = ±w_2.

*Proof.* For y = y_E + y_F, the image of A(y, ·): V → W ⊗ Q is spanned by w_1 if y_E ≠ 0 (ω_E is nondegenerate) together with w_2 if y_F ≠ 0. So rank A(y, ·) is the number of blocks on which y is nonzero. From A(My, Mv) = Q A(y, v) and M onto, rank A(My, ·) = rank A(y, ·). Hence M maps the set of rank-1 vectors, (E ∖ 0) ∪ (F ∖ 0), into itself. The Q-span L of M(E) is contained in E_Q ∪ F_Q, so L = (L ∩ E_Q) ∪ (L ∩ F_Q), and a vector space that is a union of two subspaces equals one of them: M(E) ⊆ E_Q or M(E) ⊆ F_Q. Likewise for F. Since M is injective and E ∩ F = 0, M maps the two blocks to different blocks; since rank E = 2r + 2 ≠ 2u = rank F, it maps each block into itself. E and F are saturated (coordinate sublattices), so M(E) ⊆ E; the same for M^{−1}, so M(E) = E, and M(F) = F. Then Q w_1 is the value of A on M(E) × M(E), which spans Z w_1, so Q w_1 = ±w_1; likewise Q w_2 = ±w_2, and (∗) restricted to each block is the similitude statement. ∎

**Lemma 2.2 (the transvection).** For x ∈ Z^r let τ_x: V → V fix b_1, every ρ_l and every basis vector of F, and send

  a_1 ↦ a_1 + Σ_l x_l ρ_l,  σ_l ↦ σ_l − x_l b_1.

Then τ_x ∈ GL(V), det τ_x = 1, and (τ_x, I) is a pseudo-isometry of A.

*Proof.* τ_x − 1 maps into ⟨ρ, b_1⟩ and vanishes there, so (τ_x − 1)^2 = 0 and τ_x is unipotent. On F nothing changes, and A(E, F) = 0 is kept since τ_x(E) = E. On E check ω_E on images of basis pairs: ω(a_1 + x·ρ, b_1) = 1; ω(a_1 + x·ρ, σ_l − x_l b_1) = x_l − x_l = 0; ω(a_1 + x·ρ, ρ_l) = 0 since R is isotropic; ω(σ_l − x_l b_1, σ_k − x_k b_1) = 0; ω(ρ_l, σ_k − x_k b_1) = δ_{lk}; ω(b_1, σ_l − x_l b_1) = 0. These agree with ω on the basis pairs. ∎

**The bounded lattice problem (earlier package, Lemma 2.3).** For fixed N ≥ 1: given C′ ∈ {0, 1}^{s × r} and t ∈ Z^s, decide whether some h ∈ [−N, N]^r has |(C′h)_j − t_j| ≤ N for all rows j. This is NP-complete (from positive 1-in-3-SAT; the hard instances force h ∈ {0, 1}^r).

## 3. The reduction

Given (C′, t) with s rows and r ≥ 1 columns, take u = s + 1 if s + 1 ≠ r + 1, and u = s + 2 otherwise (so u ≥ 2 and u ≠ r + 1). Assign the s constraint rows to s of the basis vectors a_3, b_3, …, a_{u+1}, b_{u+1} of F (there are 2(u − 1) ≥ s of them). Define a target vector t̂ ∈ Z^V supported on F ∪ {a_1}:

- t̂_{a_1} = −1;
- t̂_{a_2} = N (the guard row);
- t̂ at the s constraint rows equal to t; all other entries 0.

Define the integer matrix C on V as the identity plus:

- column a_1 gets the extra entries −t̂ in the rows of F (so C a_1 = a_1 − t̂_F, whose a_1-entry is 1 and whose F-part is −t̂_F);
- column ρ_l gets the extra entries of column l of C′, placed in the constraint rows of F.

Write C = I + Z. Z has nonzero entries only in rows of F and only in columns a_1, ρ_1, …, ρ_r of E, so Z^2 = 0, C^{−1} = I − Z, and C ∈ GL(V), integral, with entries bounded by max(N, ‖t‖_∞, 1). Put

  B := A ∘ (C^{−1} × C^{−1}).

B is integral, alternating, rad B = 0, its values span W, it is computed in polynomial time, and G_B ≅ G_A.

**Translating isomorphisms.** (P, Q) satisfies (∗) for (A, B) iff M := C^{−1}P is a pseudo-isometry of A with multiplier Q. So the pseudo-isometries for (A, B) are exactly P = CM with (M, Q) as in Lemma 2.1.

**Completeness.** Let x ∈ {0, 1}^r solve (C′, t). Take M = τ_x, Q = I, so P = Cτ_x. Its columns:
- column a_1: C(a_1 + x·ρ) = a_1 − t̂_F + Σ_l x_l (ρ_l + C′ e_l). Entries: 1 in row a_1; −N in the guard row a_2; (C′x)_j − t_j ∈ [−N, N] in constraint row j; x_l ∈ {0, 1} in row ρ_l; 0 elsewhere.
- column σ_l: σ_l − x_l b_1, entries in {0, ±1}.
- column ρ_l: ρ_l + C′e_l, entries in {0, 1}.
- every other column: a standard basis vector.
So ‖P‖_∞ ≤ N, ‖Q‖_∞ = 1, and an isomorphism of height ≤ N exists.

**Soundness.** Let an isomorphism of height ≤ N be given, with pseudo-isometry (P, Q), ‖P‖_∞ ≤ N, and P = CM. By Lemma 2.1, M(E) = E, so M|_E is invertible and some basis vector e_j of E has γ := (M e_j)_{a_1} ≠ 0. Write M e_j = γ a_1 + δ b_1 + ρ + σ with ρ = Σ h_l ρ_l ∈ R, σ ∈ S, h ∈ Z^r. Then column j of P is

  C(M e_j) = γ(a_1 − t̂_F) + δ b_1 + Σ_l h_l(ρ_l + C′e_l) + σ.

Its F-part is −γ t̂_F + C′h placed in the constraint rows, because only the columns a_1 and ρ_l of C reach into F.
- Guard row a_2: |−γ N| ≤ N, so γ = ±1.
- Rows ρ_l: |h_l| ≤ N.
- Constraint row j: |(C′h)_j − γ t_j| ≤ N. With h* := γ h this is |(C′h*)_j − t_j| ≤ N (multiply by γ = ±1), and ‖h*‖_∞ ≤ N.
So h* solves (C′, t). ∎

The hard instances of the bounded lattice problem are those of the 1-in-3 reduction, so this proves Theorem 1, with a = r + 1 and b = u.

## 4. Remarks

- **What replaced the radical shear.** In the earlier package the free parameter h was a homomorphism into the radical Z^r. Here it is the parameter of a symplectic transvection a_1 ↦ a_1 + x·ρ inside one Heisenberg factor, compensated on S. Soundness never needs to know the full integral symplectic group of E: it only uses that M keeps E inside E, which is enforced by the second central generator and the rank difference.
- **Two central generators suffice.** The earlier construction had one central generator per block. Here m = 2. The case m = 1 (a single Heisenberg group H_{2n+1}(Z), i.e. "does a given unimodular alternating Gram matrix have a symplectic basis with entries ≤ N") is not covered: then M ranges over all of GSp^±_{2n}(Z) and the constraint rows are no longer protected. OPEN.
- **Witness size is not the issue.** On every hard instance an isomorphism of height max(N, ‖t‖_∞ + 1) exists (M = I gives P = C).
- **Directly decomposable.** The hard groups are direct products of two Heisenberg groups. Hardness on directly indecomposable stem groups is OPEN.
- **Tensor form.** Bounded-height integral pseudo-isometry of nondegenerate alternating tensors with 2-dimensional value space is NP-complete for every fixed bound N ≥ 1, even on always-pseudo-isometric pairs.
- **Contrast.** Over F_q, alternating pseudo-isometry is TI-complete and in NP ∩ coAM (Grochow–Qiao), so not NP-complete unless the polynomial hierarchy collapses. Over Z without a height bound, isomorphism of f.g. nilpotent groups is decidable (Grunewald–Segal). The height bound alone creates NP-hardness, and does so already for stem groups.

## 5. Self-check and weakest step

- Lemma 2.1 uses only the rank count and saturation; the rank difference u ≠ r + 1 is arranged in §3.
- Z^2 = 0 needs the rows of Z (in F) to be disjoint from its columns (in E). They are.
- In completeness the guard entry is exactly −N and the a_1-entry is 1; both are within N for N ≥ 1.
- In soundness, δ and σ are unconstrained and harmless: the rows b_1 and σ_l carry no target and no C′ entries.
- The F-part of column j involves no unknown from M|_F: the column C(Me_j) only sees M e_j ∈ E.
- **Weakest step:** the inherited NP-completeness of the bounded lattice problem (a direct 1-in-3 encoding, re-checked for N = 1: rows with targets N and −(N − 1) force h_l ∈ {0, 1}, clause rows with targets 1 − N and 1 + N force sum 1).

## References

R. Baer (class-2 groups and alternating maps); F. Grunewald, D. Segal (decidability of isomorphism of f.g. nilpotent groups); J. A. Grochow, Y. Qiao, Isomorphism problems for tensors, groups, and cubic forms (arXiv 1907.00309); P. van Emde Boas (1981, ℓ∞ closest vector); T. J. Schaefer (1-in-3-SAT). Repository packages: BoundedHeightNilpotentIsomorphism, FeasibleManinBilinearSystems.
