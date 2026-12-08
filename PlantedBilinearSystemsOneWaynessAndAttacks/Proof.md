# Planted bounded bilinear systems as one-way function candidates: an MQ reduction and the polynomial-time regimes

Written proof, not independently audited.

## 0. Setting and the candidate

B: Z^m × Z^n → Z^p is a fixed nonzero bilinear map; B-systems, the adjoint ring and the frame lemma are as in FeasibleManinBilinearSystems §0. ‖B‖ := mn · max |B^t_{kl}|, so |B(u, v)_t| ≤ ‖B‖ N² for u, v in the box [−N, N].

**The planted map.** For parameters (r, s, M, N):

  f_B(a, U, V) = (a, c),  c_q = Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j),

with a uniform in [−M, M]^{s × r × r} and U ∈ ([−N, N]^m)^r, V ∈ ([−N, N]^n)^r uniform. Inverting means: given (a, c), output any (U', V') in the box with f_B(a, U', V') = (a, c). The field version replaces Z by F_q, the box by all of F_q^m, F_q^n, and [−M, M] by F_q.

## 1. Field version: what is already settled

From the companion package BoundedBilinearSystemsAsStructuredQuadraticSystems (Theorems 2.1, 3.1): over F_q, f_B is invertible in polynomial time with probability 1 − q^{−k} when ρ r ≥ s p' + k (one-sided underdetermination), and deterministically when the coefficient array has rank r² (s ≥ r²) and either p' = 1 or q is polynomially bounded. This section adds a hardness reduction.

**Theorem 1.1 (MQ reduces to scalar B-systems; PROVED).** Let F be F_q, or Z with the box [−N, N]. Let P = (P_1, …, P_{s'}) be quadratic polynomials in z = (z_1, …, z_n), P_q(z) = Σ_{k,l} Q^{(q)}_{kl} z_k z_l + Σ_k L^{(q)}_k z_k + κ_q. Given right sides c ∈ F^{s'}, form the scalar B-system (B(x, y) = xy) in x = (x_0, …, x_n), y = (y_0, …, y_n), so r = n + 1, with s = s' + n + 1 rows:

- (R_q)  Σ_{k,l ≥ 1} Q^{(q)}_{kl} x_k y_l + Σ_{k ≥ 1} L^{(q)}_k x_k y_0 + (κ_q − c_q) x_0 y_0 = 0, for q ≤ s';
- (N)  x_0 y_0 = 1;
- (E_k)  x_k y_0 − x_0 y_k = 0, for 1 ≤ k ≤ n.

Then:
(a) over F_q, the solutions of this system correspond bijectively to pairs (z, t) with P(z) = c and t ∈ F_q^*, by x = t z, x_0 = t, y_0 = t^{−1}, y_k = t^{−1} z_k;
(b) over Z, the solutions in [−N, N] correspond bijectively to pairs (z, ε) with z ∈ [−N, N]^n, P(z) = c, ε = ±1, by x_0 = y_0 = ε, x = ε z, y = z.
Both maps and their inverses are computable in linear time.

*Proof.* (a) (N) gives x_0 = t ≠ 0, y_0 = t^{−1}. (E_k) gives y_k = x_k y_0 / x_0 = x_k t^{−2}. Put z = x/t. Then x_k y_l = z_k z_l, x_k y_0 = z_k, x_0 y_0 = 1, so (R_q) reads P_q(z) − c_q = 0. Conversely the displayed assignment satisfies every row. (b) Over Z, (N) forces x_0 = y_0 = ε ∈ {±1}; (E_k) reads ε x_k = ε y_k, so y_k = x_k; with z = ε x = y the rows (R_q) read P_q(z) = c_q (x_k y_l = z_k z_l and x_k y_0 = z_k since ε² = 1). The box is preserved because it is symmetric. ∎

**Corollary 1.2 (CONDITIONAL on the MQ assumption).** Let D'_{n,s'} be the distribution on scalar B-systems obtained by applying Theorem 1.1 to a uniformly random quadratic map P: F_q^n → F_q^{s'} and c = P(z) for uniform z, with planted solution (t z, (t, t^{−1}z)) for uniform t (and optionally followed by a uniformly random equivalence (k, g, h) of the companion package, Proposition 1.5, which maps solutions bijectively and computably). Any algorithm that inverts f_B on D'_{n,s'} with probability δ inverts planted MQ(n, s', q) with probability δ in the same time up to an additive polynomial. So: if planted MQ(n, s', q) is one-way (the MQ assumption, as used for instance by Sakumoto, Shirai and Hiwatari for MQ-based identification), then the scalar bilinear planted map is one-way on D'_{n,s'}.

*Proof.* Given (P, c), build the system, apply the random equivalence, run the inverter, undo the equivalence, read z = x/x_0 (or z = y for the box version). By Theorem 1.1 the planted (z, t) is uniform over the pairs, and the induced distribution on systems is exactly D'_{n,s'}. ∎

*Remarks.* (i) The image instances have r = n + 1 and s = s' + n + 1 rows, so for the hard MQ regime s' = Θ(n) they sit at s/r ≈ 2, inside the window r < s < r² left open by the companion package; this is consistent with Theorems 2.1 and 3.1 there. (ii) The reduction says nothing about uniform coefficient arrays: D'_{n,s'} has n + 1 fixed sparse rows, visible even after the equivalence as an (n+1)-dimensional subspace of rank-2 slices. Whether uniform planted bilinear systems are as hard as planted MQ is not shown. (iii) For B other than scalar the reduction needs a way to force left unknowns onto a line, which the B-system language (no named vectors) does not obviously provide; the centre compiler gives ring circuits over C ⊗ F_q, whose solutions need not lie in F_q. OPEN for general B.

## 2. Integer box: the Gram tensor suffices (fixed B and N)

**Theorem 2.1 (PROVED).** Fix B and N. Given a B-system and a tensor G = (G_{ij}) ∈ (Z^p)^{r×r} that equals (B(u*_i, v*_j)) for some solution (U*, V*) in the box, a solution in the box is computed in deterministic time O(r^{n+2}) · (2N + 1)^{n² + m + n} · poly(input), polynomial for fixed B and N (and for N given in unary).

*Proof.* Enumerate every set J of at most n indices and every choice of values v_j ∈ [−N, N]^n for j ∈ J. For each i, search u ∈ [−N, N]^m with B(u, v_j) = G_{ij} for all j ∈ J; call the result u'_i (abort the guess if none). For each j, search v ∈ [−N, N]^n with B(u'_i, v) = G_{ij} for all i; call it v'_j. Check the system. Correctness for the guess J = a Q-basis of span{v*_j} (size ≤ n), v_j = v*_j: each u'_i satisfies B(u'_i − u*_i, v*_j) = 0 for j ∈ J, hence (by linearity) for all j, so B(u'_i, v*_j) = G_{ij} for all i, j; then v*_j passes the second search, and any v'_j found satisfies B(u'_i, v'_j) = G_{ij} for all i. So (U', V') has Gram tensor G and solves every row, since each row is a linear function of the Gram tensor. ∎

**Corollary 2.2 (PROVED).** For fixed B and N, BQBLIN_N(B) restricted to systems whose s × r² coefficient matrix has rank r² is in deterministic polynomial time (in the worst case, not only on average): solve for G by exact linear algebra (G is unique if it exists; reject if there is no integral solution) and apply Theorem 2.1; if a box solution exists its Gram tensor is this G and Theorem 2.1 finds a solution, so if every guess fails, reject. In particular the NP-hard instances of FeasibleManinBilinearSystems all have coefficient rank below r², as they must unless P = NP; their rows are local (each involves O(1) unknowns), so s = O(r) there.

## 3. Integer box: a low-density lattice attack

**Theorem 3.1 (PROVED, using the LLL/Babai guarantee, KNOWN).** Fix B and N and put K_0 = ‖B‖N², d = r², T = (2^{d/2} + 1) r K_0. If

  s · log(2M + 1) ≥ d · log(2T + 1) + log(1/ε),

then with probability at least 1 − ε over a, the planted map f_B is inverted in deterministic polynomial time on every image point. Since log T = d/2 · log 2 + O(log r), the condition holds as soon as log₂ M ≥ (r²/s)(r²/2 + O(log r)) + log(1/ε)/s; e.g. s = r and coefficients of about r³/2 bits.

*Proof.* The system splits into p systems a · G^t = c^t (t ≤ p), G^t ∈ Z^{r²}, all with the same s × r² integer matrix a. Let Λ = {δ ∈ Z^{r²} : a δ = 0}. Probability step: for fixed nonzero δ, each row a^{(q)} uniform in [−M, M]^{r²} satisfies ⟨a^{(q)}, δ⟩ = 0 with probability at most 1/(2M + 1) (condition on all coordinates but one where δ is nonzero), independently over q. Union over the (2T + 1)^d vectors with ‖δ‖_∞ ≤ T: with probability at least 1 − ε, Λ has no nonzero vector of ℓ∞ norm ≤ T, hence none of ℓ2 norm ≤ T. Algorithm, for each t: compute an integer solution G_0 of a G_0 = c^t (Hermite normal form; one exists, G*^t), an LLL-reduced basis of Λ, and Babai's nearest-plane vector λ ∈ Λ for the target G_0. Babai's guarantee gives ‖G_0 − λ‖_2 ≤ 2^{d/2} dist(G_0, Λ) ≤ 2^{d/2} ‖G*^t‖_2 ≤ 2^{d/2} r K_0. Then (G_0 − λ) − G*^t ∈ Λ has ℓ2 norm ≤ T, so it is 0 and G_0 − λ = G*^t. Having G* = (G*^t)_t, apply Theorem 2.1. ∎

*Exact-oracle threshold.* With an exact closest-vector oracle the same argument needs only T = 2 r K_0, i.e. s log(2M + 1) ≳ r² log(4 r K_0): the Gram tensor is then information-theoretically determined. Below that, for small coefficients M = O(1) and s ≪ r² log r, the coset G* + Λ contains many tensors of the right size and linearisation alone does not determine the Gram tensor. This is the analogue, for linearised bilinear systems, of the Lagarias–Odlyzko and Coster–Joux–LaMacchia–Odlyzko–Schnorr–Stern low-density attacks on knapsacks, whose method is used here unchanged.

## 4. Integer box: exhaustive one-sided search

**Proposition 4.1 (PROVED).** Guessing V ∈ ([−N, N]^n)^r and solving the integer linear system in U inverts f_B in time (2N + 1)^{rn} · poly whenever the planted V gives a linear map U ↦ f_a(U, V) of full column rank rm (then U is the unique rational solution, checked against the box). Without full column rank the remaining problem is a bounded integer linear system, i.e. a short-integer-solution type problem.

## 5. Where a hardness conjecture can live

Summary of the polynomial-time regimes for the integer box with B, N fixed:
- coefficient rank r² (s ≥ r²): worst-case polynomial (Corollary 2.2);
- large coefficients, log M ≳ r⁴/(2s): planted instances polynomial (Theorem 3.1);
- field reductions F_q: solving mod q (easy when ρ r ≥ s p', companion Theorem 2.1) gives solutions mod q, not box solutions; no attack follows.

**Conjecture 5.1 (CONJECTURE).** For scalar B, N = 1, M = 1, and r ≤ s ≤ r^{2−γ} (0 < γ ≤ 1), inverting the planted integer map f_B with non-negligible probability requires time superpolynomial in r. Best attacks known to us: exhaustive one-sided search 3^{r}·poly (Proposition 4.1); linearisation plus lattice reduction in dimension r² − s, whose target (the Gram tensor) is not unique below the exact-oracle threshold; Gröbner and MinRank attacks over F_q do not apply to the box directly. No reduction from a named assumption to this uniform distribution is known; Corollary 1.2 covers only the structured distribution D' and only over F_q (its box version reduces bounded integer MQ, which is not a standard named assumption).

## 6. Self-check

- Theorem 1.1 (b): (E_k) reads ε x_k = ε y_k, so y_k = x_k without using ε² = 1; the substitution z = ε x then makes x_k y_l = ε² z_k z_l = z_k z_l and x_k y_0 = ε x_k = z_k. Checked.
- Theorem 1.1 (a): the bijection (z, t) ↦ solution is (q − 1)-to-1 onto z, so the planted z is uniform in Corollary 1.2. Checked.
- Theorem 2.1: the second search uses all i, not only a subset, so v'_j matches the whole column of G. Checked.
- Theorem 3.1: the union bound uses ℓ∞ ≤ T to cover all ℓ2 ≤ T vectors; Babai's factor 2^{d/2} is the standard bound for LLL with parameter 3/4 (Babai 1986). The number of rows s may exceed or fall below rank a; only the kernel matters.
- Weakest step: none in the proofs; the security content is Corollary 1.2, which is conditional on the MQ assumption and covers a structured distribution only, and Conjecture 5.1, which is unsupported by any reduction.

## References

K. Sakumoto, T. Shirai, H. Hiwatari, Public-key identification schemes based on multivariate quadratic polynomials, CRYPTO 2011. J. C. Lagarias, A. M. Odlyzko, Solving low-density subset sum problems, J. ACM 1985. M. J. Coster, A. Joux, B. A. LaMacchia, A. M. Odlyzko, C. P. Schnorr, J. Stern, Improved low-density subset sum algorithms, Comput. Complexity 1992. A. K. Lenstra, H. W. Lenstra, L. Lovász, Factoring polynomials with rational coefficients, Math. Ann. 1982. L. Babai, On Lovász' lattice reduction and the nearest lattice point problem, Combinatorica 1986. Repository packages: FeasibleManinBilinearSystems, BoundedBilinearSystemsAsStructuredQuadraticSystems.
