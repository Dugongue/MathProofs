# Bilinear systems with both sides short: rank-one SIS, one-wayness, and linearisation

Written proof, not independently audited.

## 0. Setting

B: Z^m × Z^n → Z^p is a fixed nonzero bilinear map; |B| denotes the largest absolute value of an entry of the coordinate matrices B_k. Public coefficients a = (a^{(q)}_{ij}) ∈ Z_q^{s×r_L×r_R}, q prime. Define

  f_a(u, v)_q = Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) ∈ Z_q^p,  u ∈ Z^{m r_L}, v ∈ Z^{n r_R},

the **table** T(u, v) = (B(u_i, v_j))_{i,j} ∈ Z^{p×r_L r_R}, and the coefficient matrix A ∈ Z_q^{s×r_L r_R}, A_{q,(i,j)} = a^{(q)}_{ij}. Then

  f_a(u, v) = A·T(u, v)ᵀ, column by column: the k-th output coordinate is A·T_k with T_k = (B_k(u_i, v_j))_{i,j}.

So a bilinear system with both sides unknown is a linear system in the table, and the table is a "rank-one" object: for B(u, v) = uv on Z (m = n = p = 1), T = u vᵀ is a rank-one matrix. Both sides short is therefore **SIS (or ISIS) restricted to rank-one solutions**.

**Homogeneous problem BilSIS_{s,r_L,r_R,q,β}.** Given uniform a, find u, v with all coordinates in [−β, β], T(u, v) ≠ 0, and f_a(u, v) ≡ 0 (mod q).

The condition T ≠ 0 is the right non-triviality condition. Asking only u ≠ 0 and v ≠ 0 makes the problem trivial whenever B has a short isotropic pair B(e, g) = 0 with e, g ≠ 0 (for instance whenever m > p): take u = (e, 0, …), v = (g, 0, …). For B = d·uv, T ≠ 0 iff u ≠ 0 and v ≠ 0.

Fact 0.1 (GPV; see the companion package SISHashesFromFixedBilinearMaps): SIS_{s,m0,q,β} on uniform matrices is as hard as worst-case SIVP_{β·Õ(√s)} in dimension s, for m0, β polynomial and q ≥ β·ω(√(s log s)). That hardness is an ASSUMPTION.

## 1. Both sides short is sandwiched between two SIS problems

**Theorem 1.1 (PROVED).** Fix e ∈ Z^m and g ∈ Z^n with b = B(e, g) ≠ 0; constants depending on B. Let C_B = mn|B|.
(a) (lower bound) An algorithm solving BilSIS with bound β and probability ε solves SIS_{s, r_L r_R, q, C_Bβ²} (ℓ∞ bound; ℓ₂ bound C_Bβ²√(r_L r_R)) with probability ε. So BilSIS is hard assuming worst-case SIVP_γ in dimension s.
(b) (upper bound) An algorithm solving SIS_{s, r_R, q, β} with probability ε solves BilSIS with bound max(‖e‖_∞, β‖g‖_∞) with probability ε.

*Proof.* (a) Given a uniform X ∈ Z_q^{s×r_L r_R}, set A = X; the coefficients a are then exactly uniform. A solution has T ≠ 0, so some T_k ≠ 0, and A·T_k ≡ 0. The entries satisfy |B_k(u_i, v_j)| ≤ mn|B|β² < q, so T_k is a nonzero short SIS solution.
(b) The slice A₁ = (a^{(q)}_{1j})_{q,j} is a uniform s × r_R matrix. Given y with A₁y ≡ 0, ‖y‖_∞ ≤ β, y ≠ 0, put u₁ = e, u_i = 0 (i ≥ 2), v_j = y_j g. Then f_a(u, v)_q = (Σ_j a^{(q)}_{1j} y_j)·b ≡ 0 and T₁ⱼ = y_j b, which is nonzero for some j. ∎

So, for fixed B, making *both* sides short and secret does not move the problem out of the SIS world. It is at least as hard as SIS with r_L r_R columns and at most as hard as SIS with r_R columns, both with s rows. Bilinearity buys neither extra hardness nor an attack beyond SIS.

## 2. One-wayness of the planted bilinear map in the compressing regime

**Line-planted distribution P_N.** Take x ∈ [−N, N]^{r_L} and y ∈ [−N, N]^{r_R} uniform, set u*_i = x_i e and v*_j = y_j g, and publish (a, c = f_a(u*, v*)) with a uniform. Then c_q = t_q·b with t = A·vec(x yᵀ). For B = d·uv this is the fully uniform planted distribution.

**Lemma 2.1 (PROVED).** H_∞(x yᵀ) ≥ min(r_L, r_R)·log₂(2N+1) − 1.

*Proof.* Pr[x yᵀ = 0] = Pr[x = 0 or y = 0] ≤ 2(2N+1)^{−min(r_L, r_R)}. For Z₀ ≠ 0 of rank one, x is d·x₀ with x₀ the primitive generator of the column space of Z₀, 1 ≤ |d| ≤ N, and then y is determined. So the probability is at most 2N(2N+1)^{−r_L−r_R} ≤ (2N+1)^{−min}. ∎

**Theorem 2.2 (PROVED).** Suppose min(r_L, r_R)·log₂(2N+1) ≥ s·log₂ q + 2 log₂(1/ε₀) + 1 and q > 2|B|mnN'², where N' is the box in which the inverter's output lies. Suppose an algorithm, given (a, c) from P_N, finds some (u, v) in the box [−N', N'] with f_a(u, v) = c, with probability δ. Then it solves SIS_{s, r_L r_R + 1, q, β}, with β = max(C_B N'², |b|_∞) (ℓ∞), with probability ≥ δ − ε₀. So the planted map is one-way assuming worst-case SIVP_γ in dimension s.

*Proof.* By the leftover hash lemma (the maps z ↦ Az, A uniform, are universal on Z_q^{r_L r_R}, and z = vec(x yᵀ) has entries of size < q/2, so it is injective mod q), (A, A·vec(x yᵀ)) is ε₀-close to (A, t) with t uniform. Given a uniform SIS instance [X | t₀] ∈ Z_q^{s×(r_L r_R+1)}, set A = X, t = −t₀ and c_q = t_q·b. This is ε₀-close to P_N. Choose k with b_k ≠ 0. An output (u, v) gives A·T_k = b_k t = −b_k t₀, so [X | t₀]·(T_k, b_k) ≡ 0, with b_k ≢ 0 mod q. ∎

The compressing condition says the planted map loses information; there the theorem is the bilinear analogue of "Ajtai's function is one-way". In the injective regime (s large) the planted map is a candidate one-way *injection*, analogous to LWE without noise; §3 shows where it fails.

## 3. Attacks: where planted bilinear systems are easy

**Theorem 3.1 (linearisation; PROVED).** Fix B. If s ≥ r_L r_R, A has trivial kernel mod q (probability ≥ 1 − q^{r_L r_R − s}/(q−1)), and q > 2|B|mnN², then a planted instance (a, f_a(u*, v*)) with u*, v* in [−N, N] is solved in polynomial time: the algorithm outputs some (u, v) in [−N, N] with f_a(u, v) = c.

*Proof.* Solve A·T_k = c_{·,k} mod q for each k. This gives T(u*, v*) mod q, and hence over Z, since its entries are below q/2 in absolute value. It remains to solve the **complete-table problem**: given t_{ij} = B(u*_i, v*_j) for all i, j, find (u, v) in the box with B(u_i, v_j) = t_{ij}.

Let S be the Q-span of the classes of the u*_i modulo the left radical, of dimension κ ≤ m. Guess indices i₁, …, i_κ whose classes form a basis of S (at most r_L^m choices), and guess the values u_{i_l} = u*_{i_l} (at most (2N+1)^{mκ} choices; this is polynomial for fixed m when N is polynomial in the input size).

For each j, find v_j in the box with B(u_{i_l}, v_j) = t_{i_l j} for all l. This is an integer feasibility problem in fixed dimension n, solved by Lenstra's algorithm, and v*_j is a solution.

For each i, find u_i in the box with B(u_i, v_j) = t_{ij} for all j (fixed dimension m, Lenstra). u*_i is a solution: its class is Σ_l λ_l [u*_{i_l}], so B(u*_i, v_j) = Σ_l λ_l t_{i_l j} = B(u*_i, v*_j) = t_{ij}, because v_j and v*_j pair identically with every u*_{i_l}.

Verify the output. A wrong guess yields either no candidate or a candidate that fails verification, and the correct guess yields a solution. ∎

**Proposition 3.2 (guessing one side; PROVED).** If (2N+1)^{m r_L} is polynomial, enumerate u. For u = u*, the system f_a(u*, v) = c is linear in v. If ps ≥ n r_R and this linear map is injective mod q, Gaussian elimination returns v*. The same holds with the sides exchanged.

**Heuristic 3.3 (algebraic attacks; KNOWN techniques, not reproved).** For B = uv, the planted problem mod q is rank-one MinRank: find a rank-one matrix in the affine space {T : A·vec(T) = c}, of dimension D = r_L r_R − s. When s > r_L + r_R the planted T is the unique rank-one point mod q, generically. Kipnis–Shamir relinearisation of the 2 × 2 minors, and the support-minors modelling of Bardet et al. (2020) at its first degree, are expected to run in polynomial time when s ≥ c·r_L r_R for a constant c (about 1/2 for the first degree of support minors). Generic bilinear Gröbner-basis bounds (Faugère–Safey El Din–Spaenlehauer 2011) are exponential in min(r_L, r_R). We did not derive the exact trade-off. Shortness is not used by these attacks.

**Conjecture 3.4 (CONJECTURE).** Let r_L, r_R → ∞ with s in the window

  max( r_L + r_R + 1, (m r_L + n r_R)·log(2N+1) / (p log q) ) < s < c₀·r_L r_R

for a small constant c₀. Then the planted map (u, v) ↦ (a, f_a(u, v)) is one-way. Best known attacks: Heuristic 3.3 (polynomial above c·r_L r_R); exhaustive guessing of one side, (2N+1)^{m·min(r_L, r_R)}; lattice reduction on the linearised ISIS for T, which finds short tables but not rank-one ones. No reduction to LWE or SIS is known in this window. A frame gadget gives LWE-hardness only on degenerate distributions in which one side is forced to a constant (companion package IntegerBoxVersusModularBilinearSystems, Theorem 3.3).

## 4. Self-check

- Theorem 1.1(a) uses that A = X makes the coefficients exactly uniform. The only property of the solution used is T ≠ 0 and the entry bound. I checked that T_k ≠ 0 over Z implies T_k ≢ 0 mod q, since its entries are below q in absolute value.
- Theorem 2.2: the reduction needs the inverter to succeed on (A, uniform t) rather than on the planted t; the leftover hash lemma pays ε₀ for this. If no box preimage exists for some t, the inverter simply fails there, and that is accounted for in δ − ε₀.
- Theorem 3.1: Lenstra's algorithm decides integer feasibility of linear systems in a fixed number of variables in polynomial time, including box constraints. The guess count is polynomial for fixed B.
- Weakest step: Heuristic 3.3 is not proved here; it is quoted as the expected behaviour of known algebraic attacks. Conjecture 3.4 is only as good as the attack list.

## References

C. Gentry, C. Peikert, V. Vaikuntanathan, STOC 2008. R. Impagliazzo, L. Levin, M. Luby, Pseudo-random generation from one-way functions, STOC 1989 (leftover hash lemma). H. W. Lenstra Jr., Integer programming with a fixed number of variables, Math. Oper. Res. 1983. A. Kipnis, A. Shamir, Cryptanalysis of the HFE public key cryptosystem by relinearization, CRYPTO 1999. M. Bardet, M. Bros, D. Cabarcas, P. Gaborit, R. Perlner, D. Smith-Tone, J.-P. Tillich, J. Verbel, Improvements of algebraic attacks for solving the rank decoding and MinRank problems, ASIACRYPT 2020. J.-C. Faugère, M. Safey El Din, P.-J. Spaenlehauer, Gröbner bases of bihomogeneous ideals generated by polynomials of bidegree (1,1), J. Symbolic Comput. 2011. S. Wang, Y. Zhu, D. Ma, R. Feng, Lattice-based key exchange on small integer solution problem, Sci. China Inf. Sci. 2014 (their "bilateral SIS" consists of two independent linear SIS instances, not a bilinear problem). F. Manin, arXiv:2007.10632.
