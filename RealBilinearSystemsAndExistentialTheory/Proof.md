# Real solutions of fixed-form Manin bilinear systems: the existential theory of the reals versus complex Nullstellensatz

Written proof, not independently audited.

## 0. Setting

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p. A B-system S has integer coefficients and right sides in binary, with left unknowns u_i and right unknowns v_j (Manin's Conjecture 7.2 language; see the feasible Manin package, §0). RBSys(B) is the set of B-systems with a real solution. RBSys_box(B) is the set of pairs (S, N), N in binary, with a real solution in [−N, N].

Reference problems:
- HN_ℝ: does a finite system of integer polynomials have a common real zero? This is ∃R-complete (Schaefer–Cardinal–Miltzow compendium).
- HN_ℂ: does a finite system of integer polynomials have a common complex zero? It is NP-hard, in PSPACE, and in AM under GRH (Koiran 1996).

Notation as in the feasible Manin package: β, U, V, the adjoint ring 𝒜 and its centre C, all over Z. The adjoint and centre conditions are linear equations over Z, so 𝒜 ⊗ ℝ is the real adjoint algebra and C_ℝ := C ⊗ ℝ is its centre. C_ℝ is a finite product of local Artinian ℝ-algebras R_k with residue fields K_k ∈ {ℝ, ℂ}.

**Lemma 0.1 (compiler over ℝ).** Let P be a system of gates x + y = z, xy = z, x = 1, x = 0 in variables x_1, …, x_s. The centre compiler of the feasible Manin package (one frame, ring variables carried by columns, adjoint and centre rows, gate rows, constants 1_C and 0 only) produces in polynomial time a B-system S_P whose real solutions correspond to triples (g, X, λ): g ∈ Aut(β)(ℝ), X ∈ C_ℝ^s a solution of P in the ring C_ℝ, and λ a choice of radical lifts.

*Proof.* The frame lemma holds over ℝ: the frame rows define (A, D) with β(Au, Dv) = β(u, v), injective since β ⊗ ℝ has zero radicals. In the normalised frame, the adjoint and centre rows say (L_X, R_X) ∈ C_ℝ, and the gate rows say the ring identities hold. Each row is a sum of β-terms, so applying g^{−1} normalises any solution. ∎

**Lemma 0.2.** An integer gate system P is solvable in C_ℝ iff it is solvable in every residue field K_k. Hence: if some K_k = ℝ, P is solvable in C_ℝ iff it has a real solution; if every K_k = ℂ, iff it has a complex solution.

*Proof.* A solution in C_ℝ = Π R_k projects to each R_k and then to K_k. Conversely each R_k contains a coefficient field mapping onto K_k: ℝ·1 when K_k = ℝ, and ℝ[J] with J² = −1 when K_k = ℂ, where J lifts i by Hensel's lemma (x² + 1 is separable). A real solution embeds in every R_k, and a complex solution embeds in every R_k with K_k = ℂ. ∎

Every integer polynomial system converts in polynomial time into a gate system with the same real (and complex) solvability. Binary coefficients use doubling gates.

## 1. Real character implies ∃R-completeness

**Theorem 1.1 (PROVED).** If C_ℝ has an ℝ-algebra homomorphism to ℝ (equivalently, some residue field of C ⊗ Q has a real embedding), then RBSys(B) and RBSys_box(B) are ∃R-complete under polynomial-time many-one reductions.

*Proof.* Membership: an existential first-order sentence over ℝ. Hardness: HN_ℝ ≤ RBSys(B) by P ↦ S_P (Lemmas 0.1, 0.2). For the box version, start from the ∃R-complete variant of HN_ℝ asking for a zero in a ball of radius 1 (Schaefer–Štefankovič). Gate values are then bounded by 2^{poly}. The normalised solution has frame coordinates equal to the fixed lifts, and each column is x·(fixed lift), since a real solution embeds diagonally as x·1_C. So all coordinates lie in [−N, N] for an N = 2^{poly} written in binary. ∎

The scalar case B(u, v) = uv (C = Z) is the known ∃R-completeness of bilinear feasibility; see e.g. arXiv:2604.17061. Theorem 1.1 extends it to every fixed B whose centre has a real point.

## 2. Complex type is equivalent to HN_ℂ

Call B *of complex type* if there are J ∈ C_ℝ with J² = −1 and a complex structure J_W on the real span W′ of the image of β ⊗ ℝ such that β(J_L u, v) = J_W β(u, v) for all u, v. Here J = (J_L, J_R), and β(J_L u, v) = β(u, J_R v) holds automatically. Then β ⊗ ℝ is ℂ-bilinear for the complex structures J_L, J_R, J_W.

**Theorem 2.1 (PROVED).** If B is of complex type, RBSys(B) is polynomial-time equivalent to HN_ℂ. Example: complex multiplication B_ℂ: Z[i] × Z[i] → Z[i] (as Z² × Z² → Z²), for which C = Z[i].

*Proof.* ≤: with J as complex structure, a B-system is the system of complex equations Σ a_{ij} β(u_i, v_j) = c_s in W′ (infeasible at once if some c_s ∉ W′). Its coefficients are algebraic numbers, since J and J_W may be chosen algebraic (the conditions are polynomial equations over Q with a real solution, hence with a real algebraic one). Replace each algebraic constant α by a new variable constrained by the minimal polynomial of α. A solution with a conjugate α′ maps to one with α by an automorphism of ℂ taking α′ to α. ≥: J ∈ C_ℝ with J² = −1 rules out a real character, so every residue field is ℂ, and P ↦ S_P is a reduction from HN_ℂ by Lemmas 0.1 and 0.2. For B_ℂ: an adjoint pair (L, R) of real-linear maps with (Lu)v = u(Rv) has R = multiplication by a := L(1) (put u = 1), and then Lu = au. So 𝒜 = C = Z[i], and B_ℂ is of complex type with J = i, J_W = i. ∎

**Corollary 2.2.** For B of complex type, RBSys(B) ∈ AM under GRH. If it were ∃R-hard, then ∃R ≤_p HN_ℂ, which would put ∃R in AM under GRH. That is not known.

## 3. The centre does not decide: an ∃R-complete form whose centre is Z[i]

Let U = V = Z[i]² ≅ Z⁴ and let B_K: U × V → Z⁷ list the real and imaginary parts of the four products u_a v_b (a, b ∈ {1, 2}), except Re(u_1 v_1). Equivalently B_K = π ∘ ⊗_ℂ, where ⊗_ℂ: ℂ² × ℂ² → ℂ⁴ ≅ ℝ⁸ and π deletes one real coordinate, so that ker π = K := ℝ·(e_1 ⊗ f_1), a real line that is not a complex subspace.

**Proposition 3.1 (PROVED).** (a) B_K is nondegenerate. (b) Its real adjoint algebra is {(λ, λ) : λ ∈ ℂ}, so C = Z[i], C_ℝ = ℂ, and C_ℝ has no real character. (c) RBSys(B_K) and RBSys_box(B_K) are ∃R-complete.

*Proof.* (a) If u_2 ≠ 0, take v = f_1: both parts of u_2v_1 are listed. So u_2 = 0. Then v = f_2 gives u_1 = 0. The right radical is symmetric.

(b) Let (L, R) be real-linear with Φ(u, v) := (Lu) ⊗ v − u ⊗ (Rv) ∈ K for all u, v. Write L = L_+ + L_−, R = R_+ + R_− (complex-linear and antilinear parts). Replace (u, v) by (e^{iθ}u, e^{iψ}v):

  Φ = e^{i(θ+ψ)}X + e^{i(ψ−θ)}Y − e^{i(θ−ψ)}Z,

with X = L_+u ⊗ v − u ⊗ R_+v, Y = L_−u ⊗ v, Z = u ⊗ R_−v. Separating the real trigonometric components cos(θ+ψ), sin(θ+ψ), cos(ψ−θ), sin(ψ−θ), membership in K for all θ, ψ gives X, iX ∈ K, Y − Z ∈ K and i(Y + Z) ∈ K. Since K ∩ iK = 0, X = 0, so L_+ ⊗ 1 = 1 ⊗ R_+ and L_+ = R_+ = λ ∈ ℂ. Also Y, Z ∈ K + iK = ℂ(e_1 ⊗ f_1) for all u, v. Taking v = f_2 gives L_−u ⊗ f_2 ∈ ℂ(e_1 ⊗ f_1), so L_− = 0, and likewise R_− = 0. Conversely (λ, λ) is adjoint. The integral points are Z[i].

(c) Membership is clear. For hardness, compile a gate system P by Lemma 0.1. Every ring value is a complex number X, and its normalised unknowns are the columns X·(basis vectors). For each ring variable add the row

  B_K(x^X_{e_1}, b_{f_1}) = 0,

where x^X_{e_1} is the unknown carrying the column of the basis vector e_1 and b_{f_1} is the frame unknown for f_1. In the normalised frame it reads π(X·e_1 ⊗ f_1) = 0, i.e. X·(e_1 ⊗ f_1) ∈ K, i.e. X ∈ ℝ. In a frame g = (A, D) ∈ Aut(β)(ℝ) the unknowns are A(Xe_1) and Df_1, and B_K(AXe_1, Df_1) = B_K(Xe_1, f_1), so the condition does not depend on the frame. The augmented system is solvable iff P has a real solution. The box version is as in Theorem 1.1. ∎

So the real character of the centre is sufficient but not necessary for ∃R-completeness. A real direction in the kernel of the pairing (here the line K) can force reality even when the centre is ℂ.

## 4. Status of the dichotomy

**Conjecture 4.1.** For every nonzero integral B, RBSys(B) is either ∃R-complete or polynomial-time equivalent to HN_ℂ, the latter exactly when B is of complex type.

Proved parts: complex type ⇒ ≡ HN_ℂ (Theorem 2.1); real character ⇒ ∃R-complete (Theorem 1.1); the example of §3. Open: B whose centre has no real character, and which is not of complex type, but for which no single real-forcing row as in §3 is available. Products such as B_ℂ ⊕ B_K (one complex-type factor, one real-forcing factor, independent unknowns in each factor) are ∃R-complete by the §3 argument applied in the second factor. The idempotent separating the factors is a constant of C, so the compiler can place every ring variable in the second factor.

## 5. Self-check

- Lemma 0.2 needs coefficient fields in Artinian local ℝ-algebras. For residue field ℂ, Hensel lifting of a root of x² + 1 through the nilpotent maximal ideal supplies J.
- In §3(c) the reality row uses an unknown of X and a frame unknown. Its right side is 0 ∈ Z⁷ and its coefficients are integers, so it is a legal B_K-row.
- In §3(b) the cos/sin separation for the frequencies ±(ψ − θ) mixes Y and Z. This was handled by the pair of conditions Y − Z ∈ K and i(Y + Z) ∈ K, not by treating them as independent frequencies.
- In the §4 product remark the factor idempotent (0, 1) ∈ C(B_ℂ ⊕ B_K) = Z[i] × Z[i] is integral, so the constant gate is allowed.
- Weakest step: the bounded-ball ∃R-completeness is quoted (Schaefer–Štefankovič), and so is Koiran's AM bound under GRH.

## References

M. Schaefer, J. Cardinal, T. Miltzow, The existential theory of the reals as a complexity class: a compendium, arXiv:2407.18006. M. Schaefer, D. Štefankovič, Fixed points, Nash equilibria, and the existential theory of the reals, Theory Comput. Syst. 60 (2017). P. Koiran, Hilbert's Nullstellensatz is in the polynomial hierarchy, J. Complexity 12 (1996). arXiv:2604.17061 (∃R-completeness of bilinear feasibility). F. Manin, Rational homotopy type and computability, arXiv:2007.10632. Repository package FeasibleManinBilinearSystems.
