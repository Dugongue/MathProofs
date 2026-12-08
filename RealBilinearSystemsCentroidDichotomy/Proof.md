# Real solvability of fixed-form bilinear systems: the centroid decides

Written proof, not independently audited.

This package proves the dichotomy conjectured in the repository package RealBilinearSystemsAndExistentialTheory (Conjecture 4.1 there). It also shows that the box changes the answer exactly on the complex side, at least for complex multiplication.

## 0. Setting and imported facts

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p. A B-system has left unknowns u_i, right unknowns v_j and rows Σ a^{(s)}_{ij} B(u_i, v_j) = c_s with integer coefficients a^{(s)}_{ij} and right sides c_s ∈ Z^p, all in binary (Manin's Conjecture 7.2 language).
- RBSys(B): the B-systems with a real solution.
- RBSys_box(B): the pairs (S, N), N a positive integer in binary, such that S has a real solution with every coordinate in [−N, N].

Notation (as in FeasibleManinBilinearSystems):
- U = Z^m/rad_L, V = Z^n/rad_R, and β: U × V → W = Z^p the induced map, with zero radicals (also after ⊗ℝ, since radicals are defined over Q). Bases e_i of U, f_j of V.
- 𝒜 = {(L, R) : β(Lu, v) = β(u, Rv)} is the adjoint ring and C its centre. C_ℝ = C ⊗ ℝ is the centre of 𝒜 ⊗ ℝ, because the defining conditions are linear over Z.
- β̃: U ⊗_Z V → W is the linear map with β̃(u ⊗ v) = β(u, v), N_Z = ker β̃ and N_ℝ = N_Z ⊗ ℝ. W′ ⊆ W ⊗ ℝ is the real span of the image.

Reference problems:
- HN_ℝ, real solvability of integer polynomial systems: ∃R-complete. Its version with a ball of radius 1 is also ∃R-complete (Schaefer–Štefankovič).
- HN_ℂ, complex solvability: NP-hard, in PSPACE, and in AM under GRH (Koiran 1996).

Imported from RealBilinearSystemsAndExistentialTheory (re-checked for this package, no defect found):
- **Lemma 0.1 (compiler over ℝ).** For a gate system P (gates x + y = z, xy = z, x = 1, x = 0), the centre compiler produces in polynomial time a B-system S_P. Its real solutions are the tuples (g, X, λ): g = (A, D) ∈ Aut(β)(ℝ) is the frame (a_i = Ae_i, b_j = Df_j); X ∈ C_ℝ^s solves P in the ring C_ℝ; λ is a choice of radical lifts. The ring variable X is carried by left unknowns x^X_i, which equal A L_X e_i in the frame g.
- **Theorem 2.1 there.** If B is of complex type, then RBSys(B) ≡_p HN_ℂ. Complex type means that there are J ∈ C_ℝ with J² = −1 and a linear J_W on W′ with β(J_L u, v) = J_W β(u, v).

## 1. The centroid

**Definition.** The centroid of β is

  Cent(β) = {(L, R) ∈ End U × End V : there is M ∈ End(W′) with β(Lu, v) = M β(u, v) = β(u, Rv) for all u, v}.

It is defined over Z by linear conditions, so Cent(β) ⊗ ℝ is the real centroid.

**Lemma 1.1.** (a) Cent(β) ⊆ C. In particular Cent(β) is a commutative ring with 1, and Cent_ℝ := Cent(β) ⊗ ℝ is a commutative ℝ-subalgebra of C_ℝ.
(b) For X ∈ C_ℝ: X ∈ Cent_ℝ ⟺ (L_X ⊗ 1) N_ℝ ⊆ N_ℝ ⟺ (L_X ⊗ 1) κ ∈ N_ℝ for every κ in a fixed Z-basis of N_Z.
(c) B is of complex type ⟺ Cent_ℝ contains an element J with J² = −1 ⟺ Cent_ℝ has no ℝ-algebra homomorphism to ℝ.

*Proof.* (a) An element of Cent(β) is an adjoint pair. If (L, R) ∈ Cent(β) and (L′, R′) ∈ 𝒜, then
  β(LL′u, v) = M β(L′u, v) = M β(u, R′v) = β(Lu, R′v) = β(L′Lu, v).
Since the right radical is zero, LL′ = L′L; the same holds on the right. So Cent(β) commutes with 𝒜 and lies in 𝒜, hence in C.

(b) If X ∈ Cent_ℝ with M, then β̃((L_X ⊗ 1)t) = M β̃(t) for every tensor t, so N_ℝ is preserved. Conversely, if N_ℝ is preserved, then M(β̃(t)) := β̃((L_X ⊗ 1)t) is well defined on W′. It satisfies β(L_X u, v) = M β(u, v), and β(u, R_X v) = β(L_X u, v) because X ∈ 𝒜. The last equivalence is linearity.

(c) If J ∈ Cent_ℝ with J² = −1 and M = J_W, then β(J_L u, v) = J_W β(u, v), and J_W² = −1 on W′ because β̃((J_L² ⊗ 1)t) = −β̃(t). So B is of complex type. Conversely, for complex type, β̃((J_L ⊗ 1)t) = J_W β̃(t) by linearity, so N_ℝ is preserved and J ∈ Cent_ℝ by (b).

For the second equivalence: Cent_ℝ is a finite-dimensional commutative ℝ-algebra, so it is a product of local Artinian algebras R_k with residue fields ℝ or ℂ. A real character exists iff some residue field is ℝ. If every residue field is ℂ, each R_k contains a square root of −1 lifting i by Hensel's lemma (x² + 1 is separable), and their tuple is J. If J² = −1, no character χ exists, since χ(J)² = −1. ∎

## 2. The dichotomy

**Theorem 2.1 (PROVED).** For every nonzero integral bilinear map B exactly one of the following holds.
(i) Cent(β) ⊗ ℝ has a real character. Then RBSys(B) and RBSys_box(B) are ∃R-complete under polynomial-time many-one reductions.
(ii) Cent(β) ⊗ ℝ has no real character, equivalently B is of complex type. Then RBSys(B) ≡_p HN_ℂ.

Which case holds is decidable from B. Compute Cent(β) ⊗ Q by linear algebra over Q, then its semisimple quotient, a product of number fields. Case (i) holds iff one of these fields has a real embedding.

*Proof.* (ii) is Lemma 1.1(c) together with Theorem 2.1 of the imported package.

(i) Membership in ∃R is clear, since a B-system is an existential sentence over ℝ. For hardness, let P be a gate system with integer constants; every integer polynomial system converts to one with the same real solvability. Form S_P by Lemma 0.1. For every ring variable X and every κ = Σ κ_{ij} e_i ⊗ f_j in a fixed Z-basis of N_Z, add the *centroid row*

  Σ_{i,j} κ_{ij} B(x^X_i, b_j) = 0.

This is a legal B-row: integer coefficients, right side 0. Its number is a constant depending on B, so the output has polynomial size.

*What the row says.* In the frame g = (A, D) the unknowns are x^X_i ≡ A L_X e_i and b_j ≡ D f_j modulo the radicals, and β(A·, D·) = β. So the row reads Σ κ_{ij} β(L_X e_i, f_j) = β̃((L_X ⊗ 1)κ) = 0. By Lemma 1.1(b), all centroid rows of X together say exactly X ∈ Cent_ℝ.

So the augmented system is solvable iff P has a solution in the ring Cent_ℝ: every gate value lies in Cent_ℝ, and the gates are ring identities in C_ℝ ⊇ Cent_ℝ.
- If P has a real solution x, then x·1 ∈ Cent_ℝ is a solution in Cent_ℝ (1 ∈ Cent_ℝ, and constants 0 and 1 go to 0 and 1).
- Conversely, if χ: Cent_ℝ → ℝ is a real character, then χ maps a solution in Cent_ℝ to a real solution, because χ is a unital ring homomorphism.
Hence HN_ℝ ≤_p RBSys(B).

*Box.* Start from the radius-1 ball version of HN_ℝ. Then gate values satisfy |x| ≤ 2^{poly}. The solution built above uses the standard frame with fixed lifts, and the columns x·(fixed lift of e_i) and x·(fixed lift of f_j). All its coordinates are at most 2^{poly}·(a constant of B), and this bound N is written in binary in polynomial time. The centroid rows hold there. Soundness does not use the box. ∎

*Remarks.*
- Theorem 1.1 of the imported package (a real character on C_ℝ itself) is the special case Cent_ℝ = C_ℝ, or more generally the case where the character of C_ℝ restricts to Cent_ℝ.
- Its Proposition 3.1 (the form B_K with centre Z[i]) is the case Cent(β_K) = Z: there the centroid row is the single reality row used there.
- The centre C_ℝ can be ℂ while Cent_ℝ = ℝ. The centre was the wrong invariant; the centroid is the right one.

**Corollary 2.2.** For B of complex type, RBSys(B) ∈ AM under GRH. For B not of complex type it is ∃R-complete. So, unless ∃R ⊆ AM under GRH, the two cases are different complexity classes. That inclusion is not known, and nothing here claims a separation.

**Examples.**
- Scalar product uv: Cent = Z, so case (i).
- Quaternion multiplication ℍ × ℍ → ℍ over the Lipschitz or Hurwitz order: the adjoint pairs are (right multiplication by a, left multiplication by a), so 𝒜 ≅ ℍ, C = Z and Cent = Z. Case (i): real quaternion bilinear systems are ∃R-complete.
- Complex multiplication B_ℂ: Cent = Z[i], so case (ii).
- B_K from the imported package: C = Z[i] but Cent = Z, so case (i).

**Remark 2.3 (complex solutions).** Over ℂ every B-system is a polynomial system, so complex solvability is ≤ HN_ℂ. Conversely, every residue field of C ⊗ ℂ is ℂ, so the compiler gives HN_ℂ ≤ complex solvability. Hence complex solvability of B-systems is ≡_p HN_ℂ for every nonzero B, and there is no dichotomy over ℂ.

## 3. The box breaks complex type: complex multiplication

Let B_ℂ: Z² × Z² → Z² be multiplication in Z[i], with coordinates (Re, Im) in the basis 1, i. A B_ℂ-system has complex unknowns u_i, v_j, rows Σ a_{ij} u_i v_j = c_s with a_{ij} ∈ Z and c_s ∈ Z[i], and box condition |Re|, |Im| ≤ N on every unknown.

**Theorem 3.1 (PROVED).** RBSys_box(B_ℂ) is ∃R-complete, while RBSys(B_ℂ) ≡_p HN_ℂ (so it is in AM under GRH).

*Proof.* The second claim is case (ii) of Theorem 2.1. Membership of the box problem in ∃R is clear.

*Source.* RBSys_box(uv), real bilinear systems with integer data and a real solution in [−N, N]. It is ∃R-complete by case (i) of Theorem 2.1 applied to B = uv. Map an instance (S, N), with left unknowns x_i, right unknowns z_j and rows Σ a_{ij} x_i z_j = c_s, to the B_ℂ-instance (S′, N) built from the following gadgets.

1. **Frame pinning.** Unknowns u_0 (left) and v_0 (right) with the row u_0 v_0 = 2N² i. In the box |u_0|, |v_0| ≤ √2 N, so |u_0 v_0| = 2N² forces |u_0| = |v_0| = √2 N. Hence u_0 is a corner N(±1 ± i) of the square. The rescaling (u, v) ↦ (μ⁻¹u, μv) with μ ∈ {±1, ±i} preserves every product u_i v_j, hence every row, and maps the square to itself. So we may assume u_0 = N(1 + i), and then v_0 = 2N² i/u_0 = N(1 + i).
2. **Rotated frames.** A right unknown v_0′ with u_0 v_0′ = −2N². It forces v_0′ = i v_0 = N(−1 + i), which is in the box. A left unknown u_0′ with u_0′ v_0 = −2N² forces u_0′ = i u_0.
3. **Linear relations.** For left unknowns, a row Σ_k a_k p_k v_0 + Σ_k b_k q_k v_0′ = c with integer a_k, b_k says Σ a_k p_k + i Σ b_k q_k = c/(N(1 + i)). So affine relations with Gaussian-integer coefficients and constants in Z[i]/(N(1 + i)) are available. Right unknowns use u_0 and u_0′ in the same way.
4. **Reality gadget for a left unknown x.** Add left unknowns y, y′ with y = N + ix and y + y′ = 2N, by item 3; the constants are N = N²(1 + i)/(N(1 + i)) and 2N. Then Re y = N − Im x and Re y′ = N + Im x. The box gives Re y ≤ N and Re y′ ≤ N, so Im x ≥ 0 and Im x ≤ 0. Hence x is real.
   Completeness: if x ∈ [−N, N] is real, then y = N + ix and y′ = N − ix have real parts N and imaginary parts ±x, so they are in the box. The same gadget, using u_0 and u_0′, makes a right unknown real.
5. Copy every row of S verbatim, with x_i, z_j as left and right unknowns of S′, and attach a reality gadget to each.

*Soundness.* After the normalisation of item 1, every x_i and z_j is real and in [−N, N], and the copied rows are the rows of S. So (S, N) is a yes-instance.

*Completeness.* Take a real solution of S in [−N, N]. Put u_0 = v_0 = N(1 + i), u_0′ = i u_0, v_0′ = i v_0, and the gadget values of item 4. Every coordinate is in [−N, N].

The map is polynomial-time, with coefficients of size O(log N). ∎

**Conjecture 3.2.** RBSys_box(B) is ∃R-complete for every nonzero B. Case (i) is Theorem 2.1 and B_ℂ is Theorem 3.1. For a general complex-type B, the obstruction is that the box is not Aut(β)(ℝ)-invariant: the pinning in item 1 used multiplicativity of the modulus, which a general complex-type B lacks. OPEN.

## 4. Self-check

- Centroid rows use frame unknowns b_j and the left columns of X. The frame transforms by an element of Aut(β)(ℝ), and Aut(β) preserves β exactly, so the condition is frame-independent. The right side is 0, so no constant has to be transported.
- Radical lifts: β kills radical components, so every row, the centroid rows included, depends only on classes.
- Lemma 1.1(b) uses W′, the real span of the image. M need only be defined there, which is all that the complex-type definition asks of J_W.
- In Theorem 3.1 the normalisation by μ is applied to a given solution; the instance is fixed. The row u_0 v_0′ = −2N² determines v_0′ = −2N²/u_0, which equals i v_0 because u_0 v_0 = 2N² i.
- The source of Theorem 3.1 must carry its own box N, and the same N is used in the target. The gadget forces |x| ≤ N through |Im y| ≤ N, which matches the source box exactly.
- Weakest step: the imported compiler over ℝ (Lemma 0.1) and the imported reduction RBSys(B) ≤ HN_ℂ for complex type. Both were re-read, not re-derived line by line. The ball version of ∃R-completeness and Koiran's AM bound are quoted.

## References

- M. Schaefer, J. Cardinal, T. Miltzow, The existential theory of the reals as a complexity class: a compendium, arXiv:2407.18006.
- M. Schaefer, D. Štefankovič, Fixed points, Nash equilibria, and the existential theory of the reals, Theory Comput. Syst. 60 (2017).
- P. Koiran, Hilbert's Nullstellensatz is in the polynomial hierarchy, J. Complexity 12 (1996).
- A. Myasnikov, Definable invariants of bilinear mappings, Siberian Math. J. 31 (1990), and J. B. Wilson, Decomposing p-groups via Jordan algebras, J. Algebra 322 (2009): centroids of bilinear maps.
- F. Manin, Rational homotopy type and computability, arXiv:2007.10632 (Conjecture 7.2).
- Repository packages: FeasibleManinBilinearSystems; RealBilinearSystemsAndExistentialTheory.
