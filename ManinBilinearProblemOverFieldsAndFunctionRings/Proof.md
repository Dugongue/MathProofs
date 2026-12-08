# Manin's bilinear problem over fields and function rings

Written proof, not independently audited.

## 0. Setting

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p (an integer array). For a commutative unital ring R, a B-system over R is a finite set of rows

  Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q,  a^{(q)}_{ij} ∈ Z, c_q ∈ Z^p,

with unknowns u_i ∈ R^m, v_j ∈ R^n; BL_R(B) is the set of B-systems solvable over R. This is Manin's coefficient-only language with the unknowns moved to R. When coefficients are allowed in a subring Λ ⊆ R we write BL_R(B; Λ). PolySys_R is the set of finite systems of polynomials with integer coefficients that have a common zero in R^N. HN = PolySys_C (Hilbert's Nullstellensatz problem), ∃R = PolySys_ℝ (feasibility over the reals).

Notation of the source proof: β: U × V → W the map induced on the radical quotients, 𝒜 its adjoint ring, C = Z(𝒜) the centre, a commutative ring free of finite rank over Z; C_Q = C ⊗ Q is a finite product of local Artinian Q-algebras whose residue fields F_1, …, F_s are number fields.

## 1. Two transfer lemmas

**Lemma 1.1 (homomorphism invariance; PROVED).** If there are unital ring homomorphisms R → R' and R' → R, then BL_R(B) = BL_{R'}(B) and PolySys_R = PolySys_{R'}.

*Proof.* Apply the homomorphism to every coordinate of a solution; B, the coefficients and the right sides are integers, so every row is preserved. ∎

**Lemma 1.2 (compiler over a field of characteristic 0; PROVED).** Let k be a field of characteristic 0 and C_k = C ⊗ k.
(a) BL_k(B) ≤_p PolySys_k (write unknowns in coordinates).
(b) PolySys_{C_k} ≤_p BL_k(B): there is a polynomial-time map F ↦ S_F with F solvable in C_k ⟺ S_F solvable over k.
(c) If some residue field F_i embeds in k, then BL_k(B) ≡_p PolySys_k.

*Proof.* (b) Radicals, the adjoint ring and the centre are kernels of integer linear maps, and k is flat over Z, so over k they are the base changes: β_k has zero radicals on U_k × V_k, 𝒜_k = 𝒜 ⊗ k, and Z(𝒜_k) = C_k. The frame lemma holds over k with a simpler proof: β_k(Au, Dv) = β_k(u, v) forces A injective (Au = 0 gives β(u, ·) = 0), hence invertible. Compile F, written as a circuit of additions, multiplications and the constants 0, 1 (integer coefficients in binary by doubling chains), with the frame and centre rows of the source proof. A solution over k normalises to a frame-standard solution whose ring variables are elements of C_k solving F; conversely an element solution of F in C_k with the standard frame gives a solution over k. Size is linear in the circuit.
(c) The embedding F_i → k gives a homomorphism C_k → F_i ⊗ k → k, and k → C_k is the scalar map. By Lemma 1.1, PolySys_{C_k} = PolySys_k; combine (a) and (b). ∎

## 2. Every complex algebra gives the Nullstellensatz problem

**Theorem 2.1 (PROVED).** Let R be any nonzero commutative C-algebra. Then BL_R(B) = BL_C(B), and BL_C(B) ≡_p HN for every nonzero B. In particular this holds for
- C[z], C[[z]], C(z), the field of meromorphic functions on C;
- the entire functions O(C) and the holomorphic functions on any domain;
- C^ω(C), C^∞(C), C(C, C), and C(X) for any nonempty topological space X.

Consequently, for each such R and each nonzero B: BL_R(B) is decidable, NP-hard under deterministic polynomial-time reductions, in PSPACE, and in the counting hierarchy; and it lies in AM, from the announced ExtendedRiemannHypothesis (statement ExtendedRiemannHypothesis.Statement, GRH for all Dedekind zeta functions; announced December 2026, full proof not yet public), via Koiran's theorem.

*Proof.* If S is solvable over R, pick a maximal ideal 𝔪; L = R/𝔪 is a field containing C. If S had no zero in Q̄^N, the Nullstellensatz over Q̄ would give 1 = Σ g_t f_t with g_t ∈ Q̄[x], and then with coefficients in a number field contained in L, contradicting solvability over L. So S has a zero in Q̄ ⊂ C. Conversely C → R. Hence BL_R(B) = BL_C(B). Every residue field F_i is a number field and embeds in C, so Lemma 1.2(c) gives BL_C(B) ≡_p PolySys_C = HN. The complexity facts are those of HN: NP-hardness by x_t² = x_t and clause products; PSPACE (effective Nullstellensatz); counting hierarchy (Andrews–Garg–Schost, as quoted in the package DegreeBoundedHilbertTenthOverPolynomialRings); AM under GRH for Dedekind zeta functions (Koiran 1996), which is exactly the announced statement. ∎

So Manin's conjecture fails over every complex algebra, and in a strong way: the coefficient-only language cannot tell C[z] from O(C) from C(C, C). This contrasts with Hilbert's tenth problem with the constant z, which is undecidable over C[z] (Denef), open over O(C), and decidable over C(C, C) (packages of HilbertTenthFunctionRingsAndProductSystemsIndex).

**Theorem 2.2 (naming one constant; PROVED from KNOWN).**
(a) BL_{C[z]}(B; Z[z]) is Σ⁰₁-complete for every nonzero B.
(b) BL_{O(C)}(B; Z[z]) ≡_m H10(O(C)) with coefficients in Z[z], whose decidability is OPEN.

*Proof.* Lemma 1.2(b) works with coefficients in Λ = Z[z] ⊆ R: the extra gate X = z is the row β(x^X_i, b_j) − z·β(a_i, b_j) = 0, and the centre over R is C ⊗ R. A homomorphism C ⊗ R → R over R exists (residue field F_i → C ⊆ R), and R → C ⊗ R is the scalar map; so polynomial systems over R with Z[z] coefficients reduce to BL_R(B; Z[z]), and conversely by coordinates. For R = C[z] the former is undecidable (Denef 1978: Hilbert's tenth problem over D[z], D a domain of characteristic 0, with coefficients in Z[z]) and c.e. (solutions are polynomials with algebraic coefficients, which can be enumerated, since a solvable system over C[z] with Z[z] coefficients is solvable over Q̄[z] by the same Nullstellensatz argument applied degree by degree to the coefficient system). ∎

## 3. The reals

**Theorem 3.1.** For every nonzero B:
(a) HN ≤_p BL_ℝ(B) ≤_p ∃R. (PROVED)
(b) If some residue field F_i has a real embedding, BL_ℝ(B) is ∃R-complete. (PROVED)
(c) For B_K the multiplication of the ring of integers of an imaginary quadratic field K (in a Z-basis), BL_ℝ(B_K) ≡_p HN. (PROVED)
(d) Whether BL_ℝ(B) ≡_p HN whenever no residue field has a real embedding: OPEN.

*Proof.* (b) Lemma 1.2(c) with k = ℝ, and ∃R-completeness of PolySys_ℝ (Schaefer). (a) The upper bound is coordinates. If some F_i is real, use (b) and HN ≤_p ∃R (real and imaginary parts). Otherwise every local factor of C_ℝ = C ⊗ ℝ is a local Artinian ℝ-algebra with residue field C; by Hensel's lemma (the polynomial x² + 1 is separable) it contains a root of x² + 1 and hence a copy of C, so C → C_ℝ (diagonally) and C_ℝ → C (a residue map). By Lemma 1.1 PolySys_{C_ℝ} = HN, and Lemma 1.2(b) gives HN ≤_p BL_ℝ(B). (c) O_K ⊗ ℝ ≅ C as rings, and B_K becomes complex multiplication, so a B_K-system over ℝ is a polynomial system over C whose right sides lie in O_K. Adjoin an unknown θ with its minimal polynomial; complex conjugation exchanges the two embeddings of K, so solvability does not depend on the root. This is an HN instance. ∎

So over ℝ the complexity of Manin's problem depends on B through the archimedean places of its centre: a real place gives ∃R, the imaginary quadratic multiplication maps give HN. Unless ∃R ≤_p HN (not known; HN ∈ AM under GRH while ∃R is not known to lie in the polynomial hierarchy), these are different classes.

## 4. Finite fields and their algebras

Let p be prime and B_p = B mod p. If B_p = 0 the problem is trivial (solvable iff all c_q ≡ 0 mod p). Assume B_p ≠ 0; the radical quotients, adjoint ring and centre C_{(p)} are now taken over F_p, and C_{(p)} ⊗ F_q is the centre over F_q.

**Theorem 4.1.**
(a) BL_{F_q}(B) is NP-complete. (KNOWN in this repository: finite value module case of Top10CrossoverProofs/BilinearComplexityTrichotomy.)
(b) BL_R(B) = BL_{F_q}(B) for every F_q-algebra R with an F_q-point (a homomorphism R → F_q), for example F_q[t], F_q[[t]] and F_q-valued function rings on a nonempty set. In particular BL_{F_q[t]}(B) is NP-complete, while BL_{F_q[t]}(B; Z[t]) is Σ⁰₁-complete (Denef's theorem in characteristic p, with the compiler of Theorem 2.2). (PROVED from KNOWN)
(c) BL_R(B) = BL_{F̄_p}(B) ≡_p HN_p (systems over F_p solvable over F̄_p) for every nonzero commutative F̄_p-algebra R. (PROVED, same argument as Theorem 2.1)
(d) Counting over F_q: on the compiled instances S_φ of the companion package FeasibleManinBilinearSystems, built over F_q, the number of solutions is |Aut_{F_q}(β_q)| · q^{ρ} · #SAT(φ), where ρ = (number of left unknowns)·dim rad_L + (number of right unknowns)·dim rad_R; so counting is #P-complete with an explicit factor. (PROVED)
(e) For every B-system over F_q the number of solutions is ≡ [all c_q = 0] modulo q − 1. Hence for q ≥ 3 no polynomial-time map f has #sol(f(φ)) = #SAT(φ) unless NP ⊆ RP. For q = 2 and B = uv the count of S_φ is exactly #SAT(φ). (PROVED)

*Proof.* (b), (c) as in Lemma 1.1 and Theorem 2.1 (for (c): a solution over a residue field L ⊇ F̄_p gives one over F̄_p by the Nullstellensatz over F̄_p). For F_q[t] with coefficient t, compile Denef's undecidable systems as in Theorem 2.2. (d) The companion construction works verbatim over F_q: the centre is a finite-dimensional commutative F_q-algebra, which has a primitive idempotent; frames over a field are automatically invertible; every assignment's multiset of carried values is the same; each class in U has exactly q^{dim rad_L} lifts. (e) The group F_q^× acts by (u_i, v_j) ↦ (λu_i, λ^{-1}v_j), preserving every term; for λ ≠ 1 the only fixed point is the zero assignment. If ℓ is a prime dividing q − 1, a parsimonious f would put Mod_ℓ SAT in P, and Valiant–Vazirani isolation (a unique solution has count 1 ≢ 0 mod ℓ) gives NP ⊆ RP. For q = 2, B = uv: U = V = W = F_2, Aut = {(1,1)}, centre F_2, e = 1, so the bijection of the companion package is the whole solution set. ∎

## 5. Self-check

- Theorem 2.1 needs R commutative and nonzero; the Nullstellensatz step uses only that a solution over a field extension of Q̄ forces a solution over Q̄.
- Lemma 1.2(b) needs the centre over k to be C ⊗ k; it is the joint kernel of the integer linear maps "is adjoint" and "commutes with a basis of 𝒜", and kernels commute with flat base change.
- Theorem 3.1(a), complex-only case: Hensel's lemma applies in each local Artinian factor because x² + 1 has a simple root modulo the maximal ideal.
- Theorem 2.2(a), c.e. upper bound: enumerate candidate polynomial solutions with coefficients in Q̄ (exact arithmetic in number fields); a system with Z[z] coefficients solvable over C[z] is solvable over Q̄[z] because, for each degree bound, the coefficient system is a polynomial system over Q.
- Weakest step: Koiran's theorem as the route to AM (quoted; that it needs GRH only for Dedekind zeta functions is taken from his statement, as in the package DegreeBoundedHilbertTenthOverPolynomialRings).

## References

F. Manin, Rational homotopy type and computability, arXiv:2007.10632. J. Denef, The Diophantine problem for polynomial rings and fields of rational functions, Trans. AMS 242 (1978); The Diophantine problem for polynomial rings of positive characteristic (1979). P. Koiran, Hilbert's Nullstellensatz is in the polynomial hierarchy, J. Complexity 12 (1996). M. Schaefer, Complexity of some geometric and topological problems (∃R), 2009. L. G. Valiant, V. V. Vazirani (1986). Repository packages: BilinearDiophantineUndecidability, ManinBilinearManuscript, Top10CrossoverProofs, DegreeBoundedHilbertTenthOverPolynomialRings, HilbertTenthFunctionRingsAndProductSystemsIndex, FeasibleManinBilinearSystems. The announced ExtendedRiemannHypothesis is due to L. Alpöge (announced December 2026, full proof not yet public).
