# Random bounded bilinear systems: a sharp satisfiability threshold, and the easy regimes

Written proof, not independently audited.

## 0. Model

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p, a prime Q, and a box Σ ⊂ Z of σ ≥ 2 integers that are distinct modulo Q (for example Σ = [−N, N] with Q > 2N, σ = 2N + 1, or Σ = {0, 1}). For r, s ≥ 1 the *random system* R(r, s) has

- coefficients a^{(q)}_{ij} (1 ≤ q ≤ s, 1 ≤ i, j ≤ r) independent and uniform in Z_Q;
- right sides c_q independent and uniform in Z_Q^p;
- rows Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) ≡ c_q (mod Q), unknowns u_i ∈ Σ^m, v_j ∈ Σ^n.

Write x = (u, v), T = σ^{r(m+n)} for the number of box assignments, F_a(x) ∈ (Z_Q^p)^s for the vector of row values, X = #{x : F_a(x) = c}. For two assignments x, x' put D_ij = B(u_i, v_j) − B(u'_i, v'_j) ∈ Z_Q^p and let ρ(x, x') be the dimension of the span of {D_ij}.

This is the modular form of the bounded B-system problem of the package FeasibleManinBilinearSystems; the integer model is treated in §4. The modular model is the one in which lattice-style cryptography is phrased.

**Definition 0.1.** B is *anisotropic modulo Q* if m = n and for every nonzero linear functional α: Z_Q^p → Z_Q the bilinear form γ_α(u, v) = α(B(u, v)) on Z_Q^m × Z_Q^m is nondegenerate.

Examples. (a) p = 1, B(u, v) = uᵀMv with det M ≠ 0 and Q ∤ det M. (b) B = multiplication in an order 𝒪 ≅ Z^m of a number field of degree m (p = m), and Q a prime with 𝒪/Q𝒪 a field: for α ≠ 0 and u ≠ 0 the functional v ↦ α(uv) is nonzero because v ↦ uv is bijective on the field 𝒪/Q𝒪.

## 1. Two counting lemmas

**Lemma 1.1.** A coset of a d-dimensional subspace of Z_Q^m contains at most σ^d points of Σ^m.

*Proof.* Choose d coordinates onto which the subspace projects isomorphically. On the coset, the other m − d coordinates are affine functions of these d modulo Q, and residues determine elements of Σ. ∎

**Lemma 1.2 (collisions of a Gram map).** Let γ(u, v) = uᵀMv on Z_Q^m × Z_Q^m with M invertible, and Γ(x) = (γ(u_i, v_j))_{i,j} ∈ Z_Q^{r×r}. Then

  #{(x, x') ∈ (Σ^{rm} × Σ^{rm})² : Γ(x) = Γ(x')} ≤ K · T,  K = 16 (m+1)⁴ r^m σ^{m²} Q^{m²/2}.

*Proof.* Say x has type (k, l) if span(u_1..u_r) has dimension k and span(v_1..v_r) has dimension l (over Z_Q). The number of x of type (k, l) is at most 4Q^{k(m−k)} σ^{rk} · 4Q^{l(m−l)} σ^{rl} ≤ 16 Q^{m²/2} σ^{r(k+l)} (choose the spans, fewer than 4Q^{k(m−k)} subspaces of dimension k, then points in them by Lemma 1.1).

Fix a matrix G and count x of type (k, l) with Γ(x) = G. Choose a set J of l indices with v_J a basis of span(v) (at most r^l choices) and their values (at most σ^{ml}). Each u_i satisfies the l independent linear equations u_iᵀ M v_j = G_ij (j ∈ J), so lies in a coset of dimension m − l: at most σ^{m−l} choices by Lemma 1.1. Now span(u) has dimension k, and each v_j (j ∉ J) satisfies u_iᵀ M v_j = G_ij for all i, k independent equations: at most σ^{m−k} choices. So at most r^m σ^{m²} σ^{r(m−l) + r(m−k)} such x.

Hence the number of colliding pairs with x of type (k, l) and x' of type (k', l') is at most

  16 Q^{m²/2} r^m σ^{m²} · min( σ^{r(k'+l') + r(2m−k−l)}, σ^{r(k+l) + r(2m−k'−l')} ) ≤ 16 Q^{m²/2} r^m σ^{m²} σ^{2rm},

because the two exponents sum to 4rm. Summing over at most (m+1)⁴ pairs of types gives the claim, since T = σ^{2rm}. ∎

**Lemma 1.3 (rigidity of spanning assignments).** Suppose the reduction β_Q of B modulo Q has zero left and right radicals. If u_1..u_r span Z_Q^m, v_1..v_r span Z_Q^n and B(u_i, v_j) ≡ B(u'_i, v'_j) for all i, j, then there is a unique (A, D) ∈ GL_m(Z_Q) × GL_n(Z_Q) with β_Q(Au, Dv) = β_Q(u, v) for all u, v and u'_i = Au_i, v'_j = Dv_j.

*Proof.* If Σ μ_j v'_j = 0 then β_Q(u_i, Σ μ_j v_j) = 0 for all i, so Σ μ_j v_j = 0 (u spans, zero right radical). So every relation among the v'_j holds among the v_j, rank(v') ≥ rank(v) = n, and v' spans. Symmetrically u' spans. Then u_i ↦ u'_i is well defined and linear: if Σ λ_i u_i = 0 then β_Q(Σ λ_i u'_i, v'_j) = 0 for all j, so Σ λ_i u'_i = 0. Same for D. β_Q(Au_i, Dv_j) = β_Q(u_i, v_j) on spanning sets gives the identity. A is injective because Au = 0 forces β_Q(u, v_j) = 0 for all j. ∎

**Lemma 1.4.** Pr[u_1..u_r uniform in Σ^m do not span Z_Q^m] ≤ Q^m σ^{−r}.

*Proof.* They lie in one of fewer than Q^m hyperplanes, each containing at most σ^{m−1} box points (Lemma 1.1). ∎

## 2. The sharp threshold

**Theorem 2.1 (first moment; PROVED for every B).** E[X] = T · Q^{−ps}. Hence Pr[R(r, s) is satisfiable] ≤ T Q^{−ps}.

*Proof.* For each x, c is uniform and independent of a, so Pr[F_a(x) = c] = Q^{−ps} exactly. Markov. ∎

**Theorem 2.2 (second moment; PROVED for anisotropic B).** If B is anisotropic modulo Q, then with K as in Lemma 1.2,

  E[X²] ≤ E[X]² + Q^p K · E[X],  so  Pr[R(r, s) is satisfiable] ≥ 1 / (1 + Q^p K / E[X]).

*Proof.* For a pair x, x', Pr[F_a(x) = c = F_a(x')] = Pr[F_a(x) = c] · Pr_a[Σ_{ij} a^{(q)}_{ij} D_ij = 0 ∀q] = Q^{−ps} Q^{−sρ(x,x')}, since c is independent of a and, for each q, a^{(q)} ↦ Σ a^{(q)}_{ij} D_ij is a linear map onto span{D_ij}. Pairs with ρ = p contribute at most T² Q^{−2ps} = E[X]². If ρ < p there is α ≠ 0 with α(D_ij) = 0, that is Γ_α(x) = Γ_α(x') for the Gram map of γ_α; γ_α is nondegenerate by anisotropy, so Lemma 1.2 bounds the number of such pairs by K T for each α up to scaling, and there are fewer than Q^p such α. Their contribution is at most Q^{−ps} · Q^p K T = Q^p K E[X]. Paley–Zygmund: Pr[X > 0] ≥ E[X]²/E[X²]. ∎

**Corollary 2.3 (sharp threshold with a window of constant width).** Let B be anisotropic modulo Q and put s* = r(m+n) log σ / (p log Q) (so that T = Q^{p s*}). Then

- Pr[sat] ≤ Q^{−p(s − s*)};
- Pr[sat] ≥ 1 − Q^p K Q^{−p(s* − s)}, which tends to 1 as soon as p(s* − s) ≥ p + m²/2 + (m log r + m² log σ + 4 log(m+1) + log 16)/log Q + ω(1).

For Q ≥ r the window has width O(m² / p + 1) rows, independent of r. In the ratio s/r the threshold is at s/r = 2m log σ / (p log Q); for fixed Q it is a constant, and it tends to 0 as Q grows.

**Proposition 2.4 (the hypothesis matters).** For B(u, v) = u_1 v on Z² × Z → Z (left radical spanned by the second coordinate) E[X] = σ^{3r} Q^{−s}, but X = σ^r · X', where X' counts solutions of the reduced system with B'(u_1, v) = u_1 v, and Pr[X > 0] = Pr[X' > 0] ≤ σ^{2r} Q^{−s}. So the first-moment location is wrong by a factor 3/2 in s; for degenerate B the threshold is governed by the reduced map, and Theorem 2.2 needs at least nondegeneracy.

*Proof.* Rows depend on u_i only through its first coordinate. ∎

**Open 2.5.** The threshold for nondegenerate but non-anisotropic B (for example B(u, v) = (u_1 v_1, u_2 v_2), or a pencil containing degenerate forms). Conjecture: Pr[sat] → 1 iff E of the number of solutions of every "quotient" system (B composed with a projection of Z_Q^p, restricted to its nondegenerate part) tends to infinity. Not proved.

## 3. Easy regimes

**Lemma 3.1 (realising a known Gram tensor; PROVED for every B).** Given z_ij ∈ Z_Q^p (1 ≤ i, j ≤ r), one decides in time poly(r) · r^{m+n} σ^{m² + n²} whether there are u_i ∈ Σ^m, v_j ∈ Σ^n with B(u_i, v_j) ≡ z_ij for all i, j, and finds one. The same holds over Q with rational linear algebra.

*Proof.* Guess k, l, index sets I, J (|I| = k, |J| = l) and values u_I ∈ Σ^{mk}, v_J ∈ Σ^{nl}, each family linearly independent, with B(u_I, v_J) = z_IJ. Put

  C_i = {u ∈ Σ^m ∩ span(u_I) : B(u, v_j) = z_ij for all j ∈ J},
  D_j = {v = Σ_{l∈J} μ_l v_l ∈ Σ^n : Σ_l μ_l z_il = z_ij for all i}.

(The μ_l are unique since v_J is independent.) Accept iff every C_i and D_j is nonempty. Soundness: pick u_i ∈ C_i, v_j ∈ D_j (with u_I, v_J the guessed values); then B(u_i, v_j) = Σ_l μ_l B(u_i, v_l) = Σ_l μ_l z_il = z_ij. Completeness: for a solution, take I, J bases of the spans; the true values lie in C_i, D_j. Each C_i, D_j is found by enumerating Σ^m or Σ^n. ∎

**Theorem 3.2 (linearisation; PROVED for every B).** If the s × r² matrix (a^{(q)}_{ij}) has rank r² over Z_Q, then the system is decided (and solved) in time poly(r, s, log Q) · r^{m+n} σ^{m²+n²}. For R(r, s) this rank condition fails with probability at most Q^{r² − s}/(Q − 1). Consequently, for s ≥ r² + log_Q T + ω(log r / log Q) (so for all s ≥ r² + O(r) when Q is fixed), BQBLIN on R(r, s) is solved in errorless average polynomial time.

*Proof.* The rows read, coordinatewise in Z_Q^p, Σ_{ij} a^{(q)}_{ij} z_ij = c_q in the unknowns z_ij = B(u_i, v_j); full column rank determines z (or shows inconsistency), then Lemma 3.1. The column-by-column bound: the k-th column lies in the span of the previous ones with probability at most Q^{k−1−s}; sum over k ≤ r². On the failure event run brute force in time T · poly; the expected time is poly when Q^{s − r²} ≥ T · r^{ω(1)}. ∎

**Proposition 3.3 (below the threshold, uniform equals planted; PROVED for anisotropic B).** Let P_plant be the distribution of (a, F_a(x)) with x uniform in the box, and P_unif that of (a, c). Then the statistical distance is at most (1/2) · (Q^p K / E[X])^{1/2}.

*Proof.* Collision probability of P_plant given a, averaged over a: T^{−2} Σ_{x,x'} Q^{−sρ(x,x')} ≤ Q^{−ps} + Q^p K / T, by the count in Theorem 2.2. The standard bound (statistical distance from uniform on a set of size Q^{ps} is at most (1/2) (Q^{ps} · collision − 1)^{1/2}, applied for each a and averaged with Jensen) gives the claim. ∎

So below the threshold, a solver for uniformly random satisfiable systems is the same thing as an inverter of the planted map (a, x) ↦ (a, F_a(x)), studied in the companion package PlantedBilinearMapOneWayness. That package also shows that the planted map is inverted in time Q^{n k} · poly whenever s ≥ r(r − k) + ω(1) (a kernel attack in the style of Goubin–Courtois), so search is easy for s ≥ r² − O(r) with Q polynomial.

**What is left (OPEN, conjectured hard).**
- Refutation above the threshold: for s* + ω(1) ≤ s ≤ r² − ω(r), a random system is unsatisfiable with high probability, but no polynomial-time certificate is known. This is the analogue of refuting random k-SAT at linear density (Feige's hypothesis).
- Search below the threshold: for s ≤ s* − O(1), a random system is satisfiable with high probability and indistinguishable from a planted one; finding a solution is inverting the planted map, which the companion package reduces from LWE with binary errors in a parameter window (for p = 1).

## 4. The integer model

Over Z, with coefficients uniform in [−A, A] and right sides uniform in [−H, H]^p, the first-moment bound reads Pr[sat] ≤ T (2H + 1)^{−ps} (same proof: c is uniform and independent). The values of the rows are concentrated, which gives an easy regime of a different kind.

**Proposition 4.1 (out-of-reach refutation; PROVED).** For each row q and output coordinate k, |Σ_{ij} a^{(q)}_{ij} B_k(u_i, v_j)| ≤ N² ‖B_k‖₁ · r · ‖a^{(q)}‖_op, where ‖B_k‖₁ is the sum of the absolute values of the coefficients of the k-th coordinate form and ‖·‖_op the spectral norm, computed in polynomial time. If |c_{q,k}| exceeds this bound, the system is certified unsatisfiable. For random a, ‖a^{(q)}‖_op ≤ C A r^{1/2} except with probability e^{−r} (standard net argument), so when H ≥ r^{3/2+ε} A N² max_k ‖B_k‖₁ · C, the certificate fails with probability at most (r^{−ε})^{ps} + s e^{−r}.

*Proof.* Σ_{ij} a_ij B_k(u_i, v_j) = Σ_{c,d} B_{k,cd} · (U_c)ᵀ a (V_d), where U_c = (u_{1c}, …, u_{rc}) and V_d likewise; |U_cᵀ a V_d| ≤ ‖U_c‖ ‖V_d‖ ‖a‖_op ≤ r N² ‖a‖_op. The probability that c_{q,k} lands in an interval of length ≤ 2H r^{−ε} is at most r^{−ε} per coordinate, independently. ∎

So in the integer model with right sides uniform on the full range of possible values (H of order r² A), random systems are unsatisfiable and refuted in polynomial time except on a polynomially small fraction; the interesting integer model has c at the scale A r of typical values, where the modular analysis above is the right guide.

## 5. Self-check

- Theorem 2.1 is exact because c is independent of a and uniform; no assumption on B.
- Theorem 2.2: the factorisation Pr[F_a(x) = c = F_a(x')] = Q^{−ps} Pr_a[a·D = 0] uses only that c is uniform and independent of a. The reduction "ρ < p ⟹ Γ_α collides" is exact. Lemma 1.2 needs Q prime (subspace counts), M invertible mod Q (so the equations in the type count are independent), and Σ injective mod Q (Lemma 1.1).
- Lemma 1.2, second count: the equations u_iᵀ M v_j = G_ij for j ∈ J are independent because M v_J has rank l; for j ∉ J the k equations are independent because span(u) has dimension k and M is invertible.
- Lemma 3.1 does not need nondegeneracy: degenerate directions are absorbed by enumerating Σ^m and Σ^n.
- Proposition 3.3 uses the collision-probability form of the leftover hash lemma.
- Weakest step: the type count in Lemma 1.2 (the crude factors Q^{m²/2} r^m σ^{m²} enter the window width only through log_Q K). Corollary 2.3 is stated for B anisotropic modulo Q; the general nondegenerate case is Open 2.5.

## References

C. Paley, A. Zygmund (second moment inequality). A. M. Odlyzko, On subspaces spanned by random selections of ±1 vectors, J. Combin. Theory Ser. A 47 (1988). L. Goubin, N. Courtois, Cryptanalysis of the TTM cryptosystem, ASIACRYPT 2000 (kernel attack on MinRank). A. Kipnis, A. Shamir, Cryptanalysis of the HFE public key cryptosystem by relinearization, CRYPTO 1999. U. Feige, Relations between average case complexity and approximation complexity, STOC 2002. R. Impagliazzo, L. Levin, M. Luby, Pseudo-random generation from one-way functions, STOC 1989 (leftover hash lemma). P. Ayre, A. Coja-Oghlan, P. Gao, N. Müller, The satisfiability threshold for random linear equations, Combinatorica 40 (2020) (the linear analogue). Repository package FeasibleManinBilinearSystems.
