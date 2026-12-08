# Generic decidability of Manin's bilinear problem at a fixed shape

Written proof, not independently audited. Informal mathematics; no computation.

## 0. Setting, encoding, and what is claimed

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p with coordinate forms B_1, …, B_p. A *B-system of shape (r_L, r_R, s)* has left unknowns u_1, …, u_{r_L} ∈ Z^m, right unknowns v_1, …, v_{r_R} ∈ Z^n and s rows

  Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q ∈ Z^p   (1 ≤ q ≤ s).

(Manin's format has r_L = r_R; the rectangular shape costs nothing and contains BLIN_r, see the companion package on rank-one systems.) QBLIN(B) is the set of systems with an integer solution; it is Σ⁰₁-complete for every nonzero B when the shape is unrestricted (BilinearDiophantineUndecidability).

**Encoding and distribution.** The coefficient vector (a, c) ∈ Z^N, N = s r_L r_R + ps, is drawn uniformly from the height box [−H, H]^N; densities are limits as H → ∞ with the shape fixed. This is the standard height-box encoding at fixed shape, as in GenericDecidabilityOfStandardEncodings and GenericDecidabilityAtFixedShape.

**Notions.** A *generic algorithm* never answers wrongly and halts on a set of density 1 (Kapovich–Myasnikov–Schupp–Shpilrain). All decidability statements below are of this kind, with exceptional set contained in a proper Zariski-closed set, hence of density O(1/H) (Schwartz–Zippel).

**Notation.**
- R = ps, the number of scalar equations.
- U = Z^m / rad_L, V = Z^n / rad_R, of ranks m', n'; β: U × V → Z^p the induced map.
- ρ_B = min over nonzero μ ∈ Q̄^p of rank(μ·B), where μ·B = Σ μ_k B_k is an m × n matrix. ρ_B ≥ 1 iff B_1, …, B_p are linearly independent.
- For fixed u = (u_i), L_{a,u}: Z^{n r_R} → Z^R is the linear map v ↦ (Σ_{i,j} a^{(q)}_{ij} B_k(u_i, v_j))_{q,k}. The system reads L_{a,u} v = c. It is linear in v for fixed u.
- X_{a,c} ⊂ A^{m r_L + n r_R} is the affine variety of complex solutions, d_X = m r_L + n r_R − R.
- S_B is the finite set of primes ℓ for which, modulo ℓ, the forms B_k become dependent, or ρ_B or m' drops.

## 1. The wide regime: an integral Hasse principle for almost all systems

**Lemma 1.1 (block structure).** Call u *full* if the classes of u_1, …, u_{r_L} span U ⊗ C. For full u, the linear map a ↦ L_{a,u} is onto the space Mat_{s×r_R}(𝔅) of block matrices whose (q, j) block, a p × n matrix, lies in 𝔅 = {B(y, ·) : y ∈ C^m} (dimension m').

*Proof.* The (q, j) block of L_{a,u} is Σ_i a^{(q)}_{ij} B(u_i, ·). For fixed (q, j) these combinations fill the span of the B(u_i, ·), which is 𝔅 when u is full. Different (q, j) use disjoint coefficients. ∎

**Lemma 1.2 (codimension of rank deficiency).** In Mat_{s×r_R}(𝔅) the matrices of rank < R form a closed cone of codimension at least κ := r_R ρ_B − R + 1.

*Proof.* Rank < R means λᵀL = 0 for some nonzero λ = (λ_{qk}) ∈ C^{s×p}. Fix λ. Column block j imposes Σ_q (λ_q·B)(y_{qj}, ·) = 0, where block (q, j) is B(y_{qj}, ·) with y_{qj} ∈ U ⊗ C. This is a linear condition on (y_{1j}, …, y_{sj}) of rank e(λ) ≥ rank(λ_{q₀}·B) ≥ ρ_B, for any q₀ with λ_{q₀} ≠ 0. The conditions for different j involve disjoint variables, so {L : λᵀL = 0} has codimension r_R e(λ) ≥ r_R ρ_B. Taking the union over [λ] ∈ P^{R−1} loses at most R − 1 dimensions. ∎

**Hypothesis (W).** ρ_B ≥ 1, κ = r_R ρ_B − ps + 1 ≥ 2, and r_L ≥ m' + 1.

**Lemma 1.3.** Assume (W). For (a, c) outside a proper Zariski-closed set E ⊂ A^N:
(i) D_a := {u : rank L_{a,u} < R} has codimension ≥ 2 in A^{m r_L};
(ii) X_{a,c} is smooth (possibly empty);
(iii) Z_{a,c} := {(u, v) ∈ X_{a,c} : u ∈ D_a} has dimension ≤ d_X − 2.

*Proof.* Non-full u form a closed set of codimension ≥ r_L − m' + 1 ≥ 2: their classes lie in a hyperplane of U ⊗ C. Let J = {(a, u) : rank L_{a,u} < R}. Over full u the fibre in a has codimension ≥ κ ≥ 2, being the preimage of the cone of Lemma 1.2 under the linear surjection of Lemma 1.1. Over non-full u we bound by the codimension of the non-full locus. Hence dim J ≤ dim(a-space) + m r_L − 2.
(i) By the theorem on the dimension of fibres, {a : dim J_a ≥ m r_L − 1} is constructible of dimension ≤ dim J − (m r_L − 1) < dim(a-space). Its closure is proper.
(ii) For fixed a, the critical values of (u, v) ↦ (Q_{q,k}(u, v)) form a proper closed set of c (generic smoothness in characteristic 0). So the singular-fibre locus has dimension < N.
(iii) W = {(a, u, v) : rank L_{a,u} < R} maps onto the pairs (a, c = L_{a,u} v); the fibre over (a, c) is Z_{a,c}. dim W ≤ dim J + n r_R ≤ N − R + m r_L + n r_R − 2 = N + d_X − 2. The set of (a, c) with fibre dimension ≥ d_X − 1 is constructible of dimension ≤ N − 1. ∎

**Theorem 1.4 (PROVED).** Assume (W). For (a, c) ∉ E there is a finite set S(a) of primes, computable from a, such that

  (a, c) has an integer solution ⟺ (a, c) has a Z_ℓ-solution for every ℓ ∈ S(a).

At every prime ℓ ∉ S(a) every right side c is solvable over Z_ℓ. No archimedean condition occurs.

*Proof.* By Lemma 1.3(i) there is u_0 ∈ Z^{m r_L} with rank_Q L_{a,u_0} = R; find one by search. Let S(a) be the set of primes dividing the gcd of the R × R minors of L_{a,u_0}. For ℓ ∉ S(a), L_{a,u_0} is onto Z_ℓ^R, so every c is Z_ℓ-solvable.

(⟹) is trivial. (⟸) Fix ℓ ∈ S(a) and a Z_ℓ-solution x_ℓ = (u_ℓ, v_ℓ).

*Step 1 (perturbation).* X is smooth of pure dimension d_X at x_ℓ, so X(Q_ℓ) is an ℓ-adic manifold of dimension d_X near x_ℓ. A nonempty open subset of it is Zariski dense in a d_X-dimensional component. Since dim Z ≤ d_X − 2, Z(Q_ℓ) has empty interior there. Hence there is a Z_ℓ-solution arbitrarily close to x_ℓ, still called (u_ℓ, v_ℓ), with rank_{Q_ℓ} L_{a,u_ℓ} = R. Put Λ_ℓ = L_{a,u_ℓ}(Z_ℓ^{n r_R}), a finite-index Z_ℓ-submodule of Z_ℓ^R containing c.

*Step 2 (local constancy).* Let k_ℓ exceed the ℓ-adic valuation of the gcd of the R × R minors of L_{a,u_ℓ}, plus one. If u ≡ u_ℓ (mod ℓ^{k_ℓ}), then L_{a,u}(Z_ℓ^{n r_R}) + ℓΛ_ℓ = Λ_ℓ, so L_{a,u}(Z_ℓ^{n r_R}) = Λ_ℓ by Nakayama.

*Step 3 (sieve).* Let 𝒴 ⊂ A^{m r_L}_Z be the closed subscheme cut out by the R × R minors of L_{a,u}. Its generic fibre is D_a, of codimension ≥ 2. By Ekedahl's sieve with finitely many local conditions (T. Ekedahl 1991; B. Poonen, Duke Math. J. 118 (2003), Theorem 3.3; M. Bhargava's geometric sieve, arXiv:1402.0031), the set of u ∈ Z^{m r_L} with
- u ≡ u_ℓ (mod ℓ^{k_ℓ}) for ℓ ∈ S(a), and
- u mod ℓ ∉ 𝒴(F_ℓ) for ℓ ∉ S(a)

has density equal to a product of local factors. Each factor is positive: for ℓ ∉ S(a) the point u_0 mod ℓ is admissible. Finitely many vertical components of 𝒴 over primes of S(a) are absorbed into the local conditions. So such a u exists.

For it, c ∈ L_{a,u}(Z_ℓ^{n r_R}) for every ℓ: by Step 2 for ℓ ∈ S(a), by surjectivity mod ℓ otherwise. L_{a,u} has rank R over Q, so its image Λ is a full-rank lattice in Z^R, and Λ = ∩_ℓ (Λ ⊗ Z_ℓ) ∩ Z^R. Hence c = L_{a,u} v for some v ∈ Z^{n r_R}. ∎

**Corollary 1.5 (generic decidability; PROVED).** Under (W), QBLIN(B) restricted to shape (r_L, r_R, s) is generically decidable, with exceptional set of density O(1/H).

*Proof.* The algorithm runs the following checks.
1. Search for u_0 with a full-rank L_{a,u_0}; it exists off E. Compute S(a).
2. Using Gröbner bases, test codim D_a ≥ 2, smoothness of X_{a,c} (the ideal of X plus its Jacobian minors is (1)), and dim Z ≤ d_X − 2.
3. If a check fails, abstain. Otherwise decide Z_ℓ-solvability for ℓ ∈ S(a) and answer accordingly.

Z_ℓ-solvability of a polynomial system is decidable: the theory of Q_ℓ is decidable (Ax–Kochen, Ershov) and Z_ℓ is definable in it. The proof of Theorem 1.4 used only the checked properties, so the answer is always correct. All checks pass off E. ∎

The symmetric statement holds with the roles of u and v exchanged: r_L ρ_B ≥ ps + 1 and r_R ≥ n' + 1.

**Theorem 1.6 (the density of solvable systems; PROVED).** Under (W) the density ρ(B; r_L, r_R, s) of solvable systems exists and equals Π_ℓ σ_ℓ, where σ_ℓ is the Haar measure of {(a, c) ∈ Z_ℓ^N : Z_ℓ-solvable}. For ℓ ∉ S_B,

  1 − σ_ℓ ≤ 2 ℓ^{−κ},  κ = r_R ρ_B − ps + 1 ≥ 2.

Hence ρ ≥ Π_{ℓ∈S_B} σ_ℓ · Π_{ℓ∉S_B} (1 − 2ℓ^{−κ}) > 0. As r_R → ∞ with s fixed, ρ → Π_{ℓ∈S_B} σ_ℓ. In particular ρ → 1 when S_B = ∅, for example for B(u, v) = uv, or for multiplication in an order 𝒪 ≅ Z^m of a number field (p = m). For the order, ρ_B = 1, because over Q̄ the algebra 𝒪 ⊗ Q̄ splits as Q̄^m and projection to one factor gives a rank-one form. ρ_B = 1 also holds over every F̄_ℓ. The coordinate forms stay independent mod every ℓ, so S_B = ∅.

*Proof.* By Theorem 1.4, solvable ⟺ locally solvable off E, so it suffices to find the density of locally solvable systems.

Fix a full tuple u_* ∈ Z^{m r_L}, chosen as lifts of a Z-basis of U in the first m' slots and zeros elsewhere. If L_{a,u_*} mod ℓ has rank R, every c is Z_ℓ-solvable.

Let 𝒴' ⊂ A_Z^{s r_L r_R} be the closure of the generic fibre of {a : rank L_{a,u_*} < R}. Its codimension is ≥ κ ≥ 2 by Lemmas 1.1–1.2. For ℓ outside a finite set, reductions of 𝒴' agree with the rank condition mod ℓ. Local solvability sets are definable in Q_ℓ, hence have boundary of measure 0 (Denef). Ekedahl's sieve (Poonen, Theorem 3.3) then gives density = Π σ_ℓ.

For the bound: for ℓ ∉ S_B and fixed nonzero λ ∈ F_ℓ^{s×p}, the proof of Lemma 1.2 over F_ℓ gives Pr_a[λᵀ L_{a,u_*} ≡ 0] = ℓ^{−r_R e(λ)} ≤ ℓ^{−r_R ρ_B}. The block structure of Lemma 1.1 holds with u_* over F_ℓ because ℓ ∉ S_B. Summing over fewer than 2ℓ^{R−1} projective classes gives the bound. ∎

For B = uv the r_L slots give independent copies L_{a,e_i}, each an s × r_R matrix formed from the i-th rows of the coefficient matrices. This improves the bound to 1 − σ_ℓ ≤ (2ℓ^{s−1−r_R})^{r_L}.

## 2. The overdetermined regime

Let Γ: (C^m)^{r_L} × (C^n)^{r_R} → (C^p)^{r_L × r_R}, (u, v) ↦ (B(u_i, v_j)), be the Gram map. Let δ = δ(B; r_L, r_R) be the dimension of the closure of its image. The torus (u, v) ↦ (tu, t^{−1}v) and the radical directions lie in the fibres, so δ ≤ r_L m' + r_R n' − 1. More precisely, let g be the dimension of G = {(A, D) ∈ GL(U_C) × GL(V_C) : β(Au, Dv) = β(u, v)}. G acts on the classes and preserves Γ. Its action on full tuples is free: A is determined on a spanning set. So for r_L ≥ m', r_R ≥ n' we get δ ≤ r_L m' + r_R n' − g. For multiplication in an order, G contains the torus (𝒪 ⊗ C)^× acting by (u, v) ↦ (tu, t^{−1}v), so g ≥ m. For B = uv the image is the rank-≤1 matrices: δ = r_L + r_R − 1.

**Theorem 2.1 (PROVED).** If ps > δ, then off a proper Zariski-closed set the system has no complex solution. So QBLIN(B) at this shape is generically decidable (answer "no" when a Gröbner basis of the system is (1)). The density of solvable systems is O(1/H), and every ℓ-adic local density σ_ℓ equals 0.

*Proof.* The system is solvable over C iff the affine subspace {z : Σ_{ij} a^{(q)}_{ij} z_{ij} = c_q} meets the image of Γ. The incidence {(a, c, z) : z ∈ closure(im Γ), Σ a^{(q)} z = c_q} is a vector bundle of rank N − ps over closure(im Γ): for each z the ps conditions are independent, because c_q enters with coefficient −1. Its dimension δ + N − ps < N, so its image is not dense.

σ_ℓ = 0 because the proper closed set has Haar measure 0, and a system with a Z_ℓ-point has a C-point (through an embedding Q̄_ℓ ⊂ C). ∎

## 3. The seed, checked

The seed was: "random systems with many rows are almost all unsolvable for local reasons, mod Q or over R; those with few rows are almost all solvable".

- **Many rows. KILLED as stated, corrected.** For a fixed modulus Q, a positive proportion of systems is solvable mod Q: c ≡ 0 mod Q happens with probability ≈ Q^{−ps}, and then x = 0 works. So no fixed modulus and no finite set of moduli gives a density-1 obstruction. What is true (Theorem 2.1): for ps > δ almost every system has no complex point, so it is unsolvable over every Q_ℓ (σ_ℓ = 0 for each ℓ) and over R. The certificate is a Nullstellensatz identity, not a congruence.
- **Few rows. TRUE only in the limit.** At a fixed wide shape the density of solvable systems is Π σ_ℓ < 1. Example: B = uv, s = 1, r_L = r_R = 2. If all four coefficients are ≡ 0 and c ≢ 0 mod ℓ, there is no solution, so σ_ℓ ≤ 1 − ℓ^{−4}(1 − 1/ℓ). The density tends to 1 only as r_R → ∞ for primitive B (Theorem 1.6).
- **Over R.** The real place never obstructs in the wide regime: there is no archimedean factor in Theorem 1.4.

## 4. Where the shape leaves the two theorems

In terms of ps compared with r:
- ps ≤ r_R ρ_B − 1 (or symmetrically): Hasse principle for almost all systems, solvable density Π σ_ℓ > 0, generic decidability.
- ps > δ (in particular ps ≥ r_L m' + r_R n'): almost all systems have no complex point, density 0, generic decidability.
- In between: OPEN in general. For B = uv the band is max(r_L, r_R) ≤ s ≤ r_L + r_R − 1. The companion package BandsOfRandomRankOneBilinearSystems settles its top two rows (finite and curve cases) and identifies the rest as integral points on complete intersections of log general type.

For B = uv the wide regime is s < max(r_L, r_R), so the threshold ratio s/r is 1 for the Hasse regime against 2 for complex emptiness. For multiplication in an order of degree m (p = m' = n' = m, ρ_B = 1) the wide regime is ms ≤ r_R − 1, and complex emptiness holds at least from s ≥ 2r on, by §2 with g = m: the ratios are 1/m and 2.

## 5. Relation to the literature

- Birch's theorem and its bihomogeneous form (D. Schindler, *Bihomogeneous forms in many variables*, J. Théor. Nombres Bordeaux 26 (2014); L. Hochfilzer, arXiv:2305.16159, with a linear bound) count solutions of systems of bilinear forms by the circle method. Applied here they would need the number of variables to grow at least linearly in R with a large constant, and nonsingularity hypotheses on the forms.
- Theorem 1.4 uses instead the fibration of the system over u, which is linear in v, together with Ekedahl's sieve. The fibration method with linear fibres and Ekedahl's sieve are standard tools.
- The statement for random B-systems (a Hasse principle for 100% of systems once r_R ρ_B ≥ ps + 1, and the density formula) was not found in the literature.
- Poonen–Voloch (*Random Diophantine equations*, 2004) and Browning–Le Boudec–Sawin (Ann. of Math. 197 (2023)) treat projective hypersurfaces and rational points, not these families.

## 6. Self-check and weakest steps

1. Step 1 of Theorem 1.4 needs every Z_ℓ-point of X to be smooth (checked) and Z to contain no component of X. The dimension bound dim Z ≤ d_X − 2 is stronger than needed.
2. The sieve (Step 3) needs codim D_a ≥ 2 over Q. The vertical components over finitely many primes are handled by moving those primes into S(a) with explicit local conditions; the positivity of each factor uses the single point u_0.
3. Theorem 1.6 uses that the local solvability sets have measure-zero boundary (Denef's cell decomposition). This is the weakest step for the exact product formula; the lower bound for ρ does not need it.
4. The effective decision at ℓ ∈ S(a) is quoted (Ax–Kochen–Ershov); no complexity bound is claimed.
5. Not checked: whether (W) can be weakened to κ ≥ 1, which would add the boundary layer s = r_R ρ_B/p for B = uv.
