# XOR functions of matrix rank over F_2: exact Fourier spectra, exact parity decision tree depth, and communication

## Setting and notation

All matrices are over F_2. Three input spaces V are studied, with the input bits listed:

- M = M_{m x n}: all m x n matrices; bits a_ij, N = mn; mu = min(m,n).
- Sym_n: symmetric n x n matrices; bits a_ij with i <= j (diagonal included), N = n(n+1)/2.
- Alt_n: alternating n x n matrices (symmetric, zero diagonal); bits a_ij with i < j, N = C(n,2); M_n := floor(n/2). Alternating matrices have even rank.

For phi : {0, 1, 2, ...} -> {0,1} put f = phi(rank A) on V, and F(A, B) = f(A + B), the XOR function (Alice holds A, Bob holds B). [rank <= K] means phi(k) = [k <= K]; the indicator [rank = k] means phi(j) = [j = k].

**Fourier conventions.** For f : V -> {0,1} and a character beta, the unnormalised coefficient is S_f(beta) = Σ_{A in V} f(A) (-1)^{<A, beta>}, and hat f(beta) = 2^{-N} S_f(beta). The pairings: on M, beta = B in M and <A, B> = Σ a_ij b_ij; on Alt_n, beta = B in Alt_n and <A, B> = Σ_{i<j} a_ij b_ij; on Sym_n, beta = Q a quadratic form Q(x) = Σ_{i<=j} q_ij x_i x_j on F_2^n, and <Q, A> = Σ_{i<=j} q_ij a_ij. The *sparsity* of f is the number of beta with S_f(beta) != 0. The *granularity* gran(f) is the least k >= 0 with hat f(beta) in 2^{-k} Z for all beta, i.e. the maximum of N - v_2(S_f(beta)) over beta with S_f(beta) != 0 (floored at 0). v_2 is the 2-adic valuation and [a, b]_q the Gaussian binomial (0 unless 0 <= b <= a); [a,b]_q ≡ 1 (mod q) when nonzero.

**Quadratic forms (dual of Sym_n).** A quadratic form Q has an alternating polar form B_Q(x, y) = Q(x + y) + Q(x) + Q(y) of rank 2m, radical R of dimension rho = n - 2m, and Q|_R is linear. Q is *parabolic* if Q|_R != 0. lambda(Q) = Σ_x (-1)^{Q(x)} is 0 for parabolic Q and ±2^{n-m} otherwise; the sign is the type (plus or minus; minus needs m >= 1).

**Measures.** D_xor(f): least depth of a parity decision tree (each node queries the parity of an arbitrary subset of input bits, adaptively). deg_2: F_2-degree. D_cc(F): deterministic communication complexity. f is *parity-evasive* if D_xor(f) = N.

**Companion results used.** From the companion package ExactQueryComplexityII, file SymmetricAndAlternatingMatrices ("SAM"): item 1 (Lemma 1.2 bordering; Lemma 1.4 recursions, in particular (aZ)), item 2 (Theorem 2(a): A_{2r}(n,m) = 4^r P_r(n-2, m-1) for m >= 1; Theorem 2(c) for B of maximal rank), items 3, 4. For an alternating B of rank 2m, P_h(n,m) = Σ_{A in Alt_n, rank A = 2h} (-1)^{<A,B>} and A_{2r}(n,m) = Σ_{h<=r} P_h(n,m); for a quadratic form Q, S_k(Q) = Σ_{A in Sym_n, rank A = k} (-1)^{<Q,A>} and Pi_K(Q) = Σ_{k<=K} S_k(Q). Quoted in full:

> (SAM 3) Let Q have polar rank 2m and radical of dimension rho = n - 2m. Then Pi_{2r+1}(Q) = lambda(Q) A_{2r}(n,m); and Pi_{2r}(Q) = 4^r P_r(n-1, m) if Q is parabolic, = 2^rho A_{2r}(n,m) - (2^rho - 1) 4^r P_r(n-1, m) if Q|_R = 0 and rho >= 1, = A_{2r}(n,m) if rho = 0.

So the Fourier coefficient of [rank <= K] on Sym_n at Q is Pi_K(Q), that of [rank <= 2r] on Alt_n at B is A_{2r}(n, rank(B)/2), and that of [rank = k] is S_k = Pi_k - Pi_{k-1}.

**Recent papers used.** Jason Luo, "A Subpolynomial Bound for the Log-Rank Problem" (Hexagon 2612.02635), main theorem: every finite sign matrix of real rank r >= 1 has D_cc <= exp(C sqrt(log r log log r)) for an absolute constant C. Song and Zhang, "Communication is Bounded by Cubic Root of Rank" (Hexagon 2612.01226), main theorem: every finite total Boolean matrix of real rank r >= 1 has D_cc = O(r^{1/3} log^7(2r)). Yuran Xiu, "A Polynomial Separation for Adaptive Fourier-Overlap Parity Decision Trees" (Hexagon 2610.00308): the rule that at each nonconstant restriction queries a nonzero character gamma maximising C_g(gamma) = |S(g) ∩ (S(g) + gamma)| (S(g) the Fourier support of the current restriction, as a ±1 function) can be polynomially worse than an optimal parity decision tree.

## Results table

| # | Statement | Status |
|---|---|---|
| 0 | Tools: D_xor >= gran, D_xor >= deg_2, D_xor >= affine certificate size, sparsity <= 4^{D_xor}; real rank of the communication matrix of F = sparsity of f; full sparsity 2^N implies D_cc(F) = N + 1 | PROVED (standard) |
| 1 | M_{m x n}: closed formula for every Fourier coefficient of [rank <= r]; every coefficient has v_2 = C(r+1,2), independent of the character. Every nonconstant phi(rank) has full sparsity 2^{mn} and gran = mn - C(k*+1,2), k* = least k with phi(k) != phi(k+1) | PROVED |
| 2 | Alt_n: v_2(A_{2r}(n,m)) = r(r+1) (r <= M_n - 1) and v_2(P_h(n,m)) = h(h-1) (h <= M_n) for every m. Every nonconstant phi(rank) has full sparsity 2^{C(n,2)} and gran = C(n,2) - h*(h*+1), h* = least h with phi(2h) != phi(2h+2) | PROVED |
| 3 | Sym_n thresholds: [rank <= 2r] has full sparsity, every coefficient of valuation r(r+1), gran = N - r(r+1). [rank <= 2r+1] vanishes exactly at the parabolic Q; sparsity Σ_{B in Alt_n} 2^{rank B} (fraction of 2^N -> 0.5606 for n even, 0.4396 for n odd); gran = N - ceil(n/2) - r(r+1) | PROVED |
| 4 | Sym_n, any phi: the coefficient at a parabolic Q vanishes iff phi(2h) = phi(2h+1) for all h; at a non-parabolic Q it can vanish only under a 2-adic coincidence (a-b)(a+b+1) = n - m; if phi(0) != phi(1), full sparsity, gran = N, parity-evasive | PROVED |
| 5 | Sym_n indicators: [rank = 0], [rank = 2r+1] (2r+1 <= n-1), [rank = n] (n odd) full; [rank = n] (n even) vanishes exactly at parabolic Q; [rank = 2r] vanishes at (a) n = 2r+1, polar rank 2, plus type and (b) n = 4h, 2r = n/2, nondegenerate minus type, and nowhere outside the classes with n - m = 2r | PROVED; that (a), (b) are the only zeros inside the classes n - m = 2r: PARTIAL (exact check n <= 40) |
| 6 | M_{m x n}: D_xor(phi(rank)) = mn - C(k*+1,2) = gran for every nonconstant phi. D_xor[rank <= r] = mn - C(r+1,2), D_xor[rank = r] = mn - C(r,2) (r >= 1), D_xor(SING_n) = n(n+1)/2: not parity-evasive | PROVED |
| 7 | Alt_n: D_xor(phi(rank)) = C(n,2) - h*(h*+1) = gran; D_xor(ALTSING_n) = n^2/4 | PROVED |
| 8 | Reduction: for A in Sym_n with diagonal d, A' = A + dd^T, Â = [[A', d],[d^T, 0]]: rank A = (rank A' + rank Â)/2, [rank A <= 2r] = [rank Â <= 2r], [rank A <= 2r+1] = [rank A' <= 2r] | PROVED |
| 9 | Sym_n even thresholds: D_xor[rank <= 2r] = N - r(r+1) = gran | PROVED |
| 10 | Sym_n odd thresholds: N - ceil(n/2) - r(r+1) <= D_xor[rank <= 2r+1] <= N - (r+1)^2, with equality on the right when r = 0 (D_xor[rank <= 1] = N - 1, above gran by ceil(n/2) - 1) and when n = 2r+2. D_xor(SYMSING_n) = floor((n+1)^2/4) for all n | PROVED (bounds, equality cases); equality for r >= 1, n >= 2r+3 OPEN |
| 11 | No affine plane of Sym_n consists of matrices of rank <= 1; constructions of large affine subspaces of bounded rank / rank bounded below; exact maxima for small sizes | PROVED (rank <= 1, constructions); general maxima cited (known) or enumeration-only |
| 12 | Communication: D_cc(F) = N + 1 = log_2 rank M_F + 1 for every full-sparsity case above; for odd symmetric thresholds N <= D_cc <= N + 1 and log_2 rank M_F = N - O(1); placement against the Luo and Song–Zhang bounds | PROVED; exact D_cc of odd symmetric thresholds OPEN |
| 13 | Xiu's rule: for every full-sparsity rank function all first queries tie (the rule is vacuous at the root); best maximizing policy attains D_xor, worst has depth N in all computed cases | PROVED (root); rest enumeration-only |

---

## 0. Tools

**Lemma 0.1.** Let T be a parity decision tree of depth d computing f : F_2^N -> {0,1}. Then (i) hat f(beta) in 2^{-d} Z for every beta, so gran(f) <= d; (ii) deg_2 f <= d; (iii) sparsity(f) <= 4^d; (iv) every input lies in an affine subspace of codimension <= d on which f is constant.

*Proof.* The inputs reaching a leaf form an affine subspace L of codimension c <= d; this is (iv). f = Σ over 1-leaves of 1_L, and for L = x_0 + W of codimension c, hat 1_L(beta) = 2^{-c} (-1)^{<x_0, beta>} [beta in W^⊥], in 2^{-c} Z and nonzero on 2^c characters; at most 2^d leaves give (i), (iii). Over F_2, 1_L is a product of at most d affine forms: (ii). ∎

**Lemma 0.2 (re-coordinatisation).** If on an affine subspace W, f = g(y_1(x), ..., y_t(x)) with affine y_i whose linear parts are independent on the direction space of W, then D_xor(f|_W) <= D_xor(g).

*Proof.* A parity of the y_i is a parity query in x up to complementing the answer, and x -> (y_i(x)) maps W onto F_2^t. ∎

All upper bounds below are procedures that query some parities and then exhibit the function, on the current affine subspace, as a known function of independent affine forms.

**Lemma 0.3 (communication).** Let M_F be the 2^N x 2^N matrix F(A,B) = f(A+B). (i) rank_R M_F = sparsity(f). (ii) D_cc(F) >= log_2(rank M_F + rank(J - M_F)) >= log_2(2 sparsity(f) - 1), and D_cc(F) <= N + 1. (iii) Full sparsity implies D_cc(F) = N + 1. (iv) D_cc(F) <= 2 D_xor(f).

*Proof.* (i) M_F = H diag(hat f) H, H the invertible character table. (ii) A protocol of cost c partitions M_F into <= 2^c monochromatic rectangles; the 1-rectangles sum to M_F and the 0-rectangles to J - M_F, and rank(J - M_F) >= rank M_F - 1. Upper bound: Alice sends A, Bob answers. (iii) 2^c >= 2^{N+1} - 1 > 2^N. (iv) A parity of A + B is the XOR of a parity of A and one of B. ∎

## 1. General m x n matrices: the spectrum

Write T_r = [rank A <= r] on M_{m x n}, 0 <= r <= mu - 1. As T_r(PAQ) = T_r(A) and <PAQ, B> = <A, P^T B Q^T>, S_{T_r}(B) depends only on s = rank B; write it Ŝ_r(s).

**Theorem 1.** (a) For 0 <= r <= mu - 1 and 0 <= s <= mu,

  Ŝ_r(s) = Σ_{j=0}^{r} (-1)^j 2^{C(j+1,2) + m(r-j)} [n-r-1+j, j]_2 [n-s, r-j]_2.

(b) v_2(Ŝ_r(s)) = C(r+1,2) for every s. Hence T_r has full sparsity and gran(T_r) = mn - C(r+1,2).
(c) For nonconstant phi on {0..mu} with k* = min{k : phi(k) != phi(k+1)}, every coefficient of phi(rank A) is nonzero of valuation C(k*+1,2): full sparsity, gran = mn - C(k*+1,2). For [rank = r]: gran = mn - C(r,2) (r >= 1), mn (r = 0).

*Proof.* (a) For a subspace U of F_2^n of dimension u let W_U = {A : AU = 0} (rows in U^⊥), |W_U| = 2^{m(n-u)}, with annihilator W_U^⊥ = {B : rows of B in U}. So g_u(A) = #{U : dim u, AU = 0} = [n - rank A, u]_2 has S_{g_u}(B) = 2^{m(n-u)} #{U ⊇ rowspace B, dim u} = 2^{m(n-u)} [n-s, u-s]_2. With nullity d = n - rank A and d_0 = n - r >= 1, T_r = [d >= d_0]. Gaussian inversion (F(d) = Σ_u [d,u]_q G(u) iff G(u) = Σ_d (-1)^{u-d} q^{C(u-d,2)} [u,d]_q F(d); known) gives [d >= d_0] = Σ_u [d,u]_2 c_u with c_u = Σ_{d=d_0}^{u} (-1)^{u-d} 2^{C(u-d,2)} [u,d]_2 = (-1)^{u-d_0} 2^{C(u-d_0+1,2)} [u-1, d_0-1]_2, by the identity Σ_{t=0}^{T} (-1)^t q^{C(t,2)} [a,t]_q = (-1)^T q^{C(T+1,2)} [a-1,T]_q (true for T = 0; consecutive differences of the right side equal (-1)^T q^{C(T,2)}(q^T [a-1,T]_q + [a-1,T-1]_q) = (-1)^T q^{C(T,2)} [a,T]_q by q-Pascal). Then Ŝ_r(s) = Σ_{u >= d_0} c_u 2^{m(n-u)} [n-s, n-u]_2; put u = d_0 + j.
(b) Nonzero terms have valuation e(j) = C(j+1,2) + m(r-j), and e(j+1) - e(j) = j + 1 - m < 0 for j + 1 <= r <= m - 1. The j = r term (-1)^r 2^{C(r+1,2)} [n-1, r]_2 is nonzero (r <= n-1), so it alone has least valuation.
(c) With delta_k = phi(k) - phi(k+1), f = phi(mu) + Σ_k delta_k T_k; the summands have distinct valuations C(k+1,2) < mn. ∎

(Known: Ŝ_r - Ŝ_{r-1} are the eigenvalues of the bilinear forms scheme, Delsarte 1978.)

## 2. Alternating matrices: the spectrum

**Theorem 2.** For all n and 0 <= 2m <= n, with M = M_n: (i) v_2(A_{2r}(n,m)) = r(r+1) for 0 <= r <= M - 1; (ii) v_2(P_h(n,m)) = h(h-1) for 0 <= h <= M. Consequently every nonconstant phi(rank) on Alt_n has every coefficient nonzero of valuation h*(h*+1): full sparsity, gran = C(n,2) - h*(h*+1). For [rank = 2h], h >= 1: gran = C(n,2) - (h-1)h.

*Proof.* Induction on n (n <= 1: P_0 = 1). (i), m >= 1: A_{2r}(n,m) = 4^r P_r(n-2, m-1) (SAM 2(a)), r <= M_{n-2}, valuation 2r + r(r-1). (i), m = 0: (aZ) with B' = 0 gives A_{2r}(n,0) = 4^r A_{2r}(n-1,0) + (2^{n-1} - 4^r) A_{2r-2}(n-1,0). As 2r <= n - 2, the second term has valuation 2r + (r-1)r = r(r+1); the first has valuation 2r + r(r+1), or (if n = 2M, r = M - 1, so A_{2r}(n-1,0) = 2^{C(n-1,2)}) 2r + C(2M-1,2) > r(r+1). (ii) P_h = A_{2h} - A_{2h-2}: valuations h(h+1), (h-1)h for h <= M - 1. For h = M: if m >= 1, A_{2M}(n,m) = 0 (sum of a nontrivial character), so P_M = -A_{2M-2}; if m = 0, A_{2M} = 2^{C(n,2)} of valuation > (M-1)M. The consequence follows as in Theorem 1(c). ∎

(Known: P_h are the eigenvalues of the alternating forms scheme, Delsarte–Goethals 1975. Their closed form gives A_{2r}(n,i) = Σ_{j=0}^{r} (-1)^{r-j} 4^{C(r-j+1,2)} [M-j-1, r-j]_4 [M-i, j]_4 c^j, c = 2^{n-1} (n even), 2^n (n odd); checked exactly against the transform for n <= 6.)

## 3. Symmetric matrices: thresholds

**Theorem 3.** Let 0 <= K <= n - 1.
(a) K = 2r: v_2(Pi_{2r}(Q)) = r(r+1) for every Q; full sparsity; gran = N - r(r+1).
(b) K = 2r+1: Pi_{2r+1}(Q) = 0 iff Q is parabolic; otherwise v_2 = n - m + r(r+1). Sparsity sp_n = Σ_{B in Alt_n} 2^{rank B} = Σ_h 4^h [n,2h]_2 g(h), g(h) = 2^{h(h-1)} Π_{i=1}^{h}(2^{2i-1} - 1); gran = N - ceil(n/2) - r(r+1).

*Proof.* (b) SAM 3: Pi_{2r+1} = lambda(Q) A_{2r}(n,m); lambda = 0 iff parabolic, else |lambda| = 2^{n-m}; r <= M_n - 1, so A_{2r} != 0 of valuation r(r+1) (Theorem 2). Least valuation at m = M_n. Count: the forms with polar B are Q_1 + ℓ (2^n of them) and Q|_R runs uniformly over R^*, so 2^{rank B} are non-parabolic; g(h) counts nondegenerate alternating forms on F_2^{2h} (known).
(a) Parabolic: 4^r P_r(n-1,m), 2m <= n-1, r <= M_{n-1}: valuation r(r+1). rho = 0: A_{2r}(n,m), r <= n/2 - 1: r(r+1). Q|_R = 0, rho >= 1: (2^rho - 1)4^r P_r(n-1,m) has valuation r(r+1), and 2^rho A_{2r}(n,m) has valuation rho + r(r+1), or, if 2r = n - 1, A_{2r} = 2^{C(n,2)}[m=0], valuation > r(r+1). ∎

sp_n / 2^N = E_B[2^{-rho(B)}]. The fraction of nonsingular matrices in Alt_{2k} is Π_{i=1}^{k}(1 - 2^{1-2i}) >= 0.4194..., and of corank-one matrices in Alt_{2k+1} is 2(1 - 2^{-2k-1}) Π_{i=1}^{k}(1 - 2^{1-2i}); hence sp_n / 2^N > 0.36 for all n >= 1. Values sp_n = 1, 5, 29, 589, 14509, 1183085, 118183661, 38582643181 (n = 1..8).

## 4. Symmetric matrices: every function of the rank

**Theorem 4.** f = phi(rank A) on Sym_n, phi nonconstant, delta_K = phi(K) - phi(K+1).
(a) At parabolic Q, S_f(Q) = 0 iff delta_{2h} = 0 for all 2h <= n-1.
(b) At non-parabolic Q of polar rank 2m, with v_{2r} = r(r+1), v_{2r+1} = n - m + r(r+1): S_f(Q) != 0 unless the minimum of v_K over {K : delta_K != 0} is attained at some 2a and 2b+1, which needs (a-b)(a+b+1) = n - m.
(c) If phi(0) != phi(1), every coefficient is odd: full sparsity, gran = N, D_xor = N.

*Proof.* S_f(Q) = phi(n) 2^N [Q=0] + Σ_K delta_K Pi_K(Q) and Theorem 3; within each parity the valuations are distinct, and the constant term has valuation N > all v_K. (c) delta_0 Pi_0 = ±1, all other terms even. ∎

## 5. Symmetric matrices: indicators

**Theorem 5.** On Sym_n: (i) [rank = 0], [rank = 2r+1] (2r+1 <= n-1), and [rank = n] (n odd) have full sparsity. (ii) For n even, [rank = n] vanishes exactly at parabolic Q (sparsity sp_n). (iii) For r >= 1, 2r <= n - 1, S_{2r}(Q) != 0 at parabolic Q and at non-parabolic Q with n - m != 2r; it vanishes at (a) n = 2r+1, Q of polar rank 2 and plus type ((2^n - 1)(2^{n-1} - 1) forms), and (b) n = 4h, 2r = n/2, Q nondegenerate of minus type (g(n/2) 2^{n/2-1}(2^{n/2} - 1) forms).

*Proof.* (i) [rank = 2r+1]: valuations n - m + r(r+1) and r(r+1) differ, and at parabolic Q only -Pi_{2r} remains. [rank = n], n odd: S = 2^N[Q=0] - Pi_{n-1}, an even threshold. (ii) S_n = -Pi_{n-1} for Q != 0. (iii) Valuations of Pi_{2r}, Pi_{2r-1} coincide iff n - m = 2r. (b): n = 2m, r = m/2; by SAM 2(c), 4: Pi_{2r} = Psi_r(m), Pi_{2r-1} = lambda Psi_{r-1}(m), Psi_j(m) = (-1)^j 4^{C(j+1,2)}[m-1,j]_4, and Psi_r/Psi_{r-1} = -4^r(4^{m-r}-1)/(4^r-1) = -2^m; so S_{2r} = (-2^m - lambda)Psi_{r-1}, zero iff minus type. (a): n = 2r+1, m = 1, rho = 2r-1. With a_h(k) = #alternating k x k of rank 2h, SAM 2(a) gives A_{2j}(n,1) = 4^j a_j(n-2) and P_r(n-1,1) = 4^r a_r(2r-2) - 4^{r-1} a_{r-1}(2r-2) = -4^{r-1} g(r-1). So Pi_{2r} = 2^{2r-1}4^r a_r(2r-1) - (2^{2r-1}-1)4^r P_r(n-1,1) = (2^{2r-1}-1)4^{2r-1} g(r-1), and Pi_{2r-1} = lambda 4^{r-1} a_{r-1}(2r-1) = lambda 4^{r-1}(2^{2r-1}-1) g(r-1). For lambda = +2^{2r} these are equal; for lambda = -2^{2r}, S_{2r} = 2 Pi_{2r} != 0. Counts: 3 of the 4 forms with Q|_R = 0 over each rank-2 B are of plus type; 2^{m-1}(2^m-1) minus-type forms per nondegenerate B. ∎

**Missing step (PARTIAL).** Nonvanishing of S_{2r}(Q) in the remaining classes with n - m = 2r (2r+1 < n < 4r, and the other type in (a), (b)) is not proved; it was checked exactly (closed forms reduced mod the prime 2^61 - 1) for all n <= 40, 400 classes, finding only (a), (b). A proof needs a closed form of Pi_{2r}(Q)/(2^{n-m} A_{2r-2}(n,m)); for m = 2 the computed values equal -3(2^{2r-1}-1)/(2^{2r-1}+1).

## 6. General matrices: exact parity decision tree depth

**Theorem 6.** For nonconstant phi, D_xor(phi(rank A)) on M_{m x n} = mn - C(k*+1,2) = gran. In particular D_xor[rank <= r] = mn - C(r+1,2), D_xor[rank = r] = mn - C(r,2) (r >= 1), D_xor(SING_n) = n(n+1)/2; phi(rank) is parity-evasive iff phi(0) != phi(1).

*Proof.* Lower bound: Lemma 0.1, Theorem 1(c). Upper bound, column elimination: state (p, k, Y), Y an (m-k) x (n-p) matrix of independent affine forms with rank A = k + rank Y; possible values I = [k, k + min(m-k, n-p)]; stop when phi is constant on I. A step queries the first column y of Y (m - k parities). If y = 0 drop it (Z-step). Otherwise take g with gy = e_1: gY = [[1,w],[0,Y'']], rank Y = 1 + rank Y'' (column operations clear w), and Y'' has independent affine entries (N-step). Cost = Σ_steps (m - k_before).
Case k >= k*+1 at the stop: cost <= z m + Σ_{i<k}(m-i) <= mn - C(k,2) <= mn - C(k*+1,2). Case k <= k*: since phi is constant on [0,k*] and jumps at k*, max I <= k*. An N-step keeps max I and raises min I inside [0,k*], so the last step is a Z-step that lowered max I from k*+1 to k*, forcing z = n - k*; the last Z-step costs m - k, so cost <= (n-k*)m + km - C(k+1,2) <= mn - C(k*+1,2) (increasing in k). ∎

## 7. Alternating matrices: exact parity decision tree depth

**Theorem 7.** For nonconstant phi, D_xor(phi(rank A)) on Alt_n = C(n,2) - h*(h*+1) = gran. D_xor[rank <= 2r] = C(n,2) - r(r+1); D_xor(ALTSING_n) = n^2/4.

*Proof.* Lower: Lemma 0.1, Theorem 2. Upper, symplectic elimination: state (s, h, Y), Y alternating s x s of independent affine forms, rank A = 2h + rank Y; I = {2h, ..., 2h + 2floor(s/2)}. Query the first row y (s-1 parities). y = 0: drop the vertex. y != 0: G = diag(1,g) with g sending y to e_1 makes the first row e_2; in [[H,X],[X^T,Y'']] the first row of X is 0, X^T H X = 0, so rank Y = 2 + rank Y'', a principal submatrix of GYG^T (congruence is a bijection of Alt_s). Cost = C(n,2) - savings; an N-step at size s saves s - 2, the final residual of size s_f saves C(s_f,2). Stopping with h >= h*+1: N-steps at sizes with gaps >= 2, last >= 2, savings >= h(h-1) >= h*(h*+1). Stopping with h <= h*: max I <= 2h*, the last step is a Z-step from s_f+1 with s_f = 2t+1, t = h* - h, earlier N-steps at sizes >= s_f + 1 + 2i: savings >= Σ_{i=1}^h (s_f - 1 + 2i) + C(s_f,2) = h*(h*+1) + t^2. ∎

## 8. The symmetric-to-alternating reduction

**Lemma 8.** A in Sym_n with diagonal d; A' = A + dd^T (alternating), Â = [[A', d],[d^T, 0]] in Alt_{n+1}. Then rank A = rank A' + [d not in col A'], rank Â = rank A' + 2[d not in col A'], so rank A = (rank A' + rank Â)/2, [rank A <= 2r+1] = [rank A' <= 2r], [rank A <= 2r] = [rank Â <= 2r].

*Proof.* [[1, d^T],[d, A']] has rank 1 + rank(A' + dd^T) = 1 + rank A. By SAM Lemma 1.2 (border b = d, corner 1): rank k'+2 if d is not in col A'; if d = A'y, rank k' + 1 because y^T A' y = 0 != 1. The alternating border gives rank Â. The threshold statements follow since rank A' is even. ∎

## 9. Symmetric even thresholds: exact depth

**Theorem 9.** For 2r <= n - 1, D_xor[rank <= 2r] on Sym_n = N - r(r+1) = gran.

*Proof.* Lower: Theorem 3(a). Upper: query the diagonal d (n parities); then the entries a_ij + d_i d_j of A' are independent affine forms and f = [rank Â <= 2r]. If d = 0: Theorem 7 on Alt_n, total N - r(r+1). If d != 0, r = 0: f = 0. If d != 0, r >= 1: with g d = e_1 the symplectic step at the border vertex (row known, no cost) gives rank Â = 2 + rank Y'', Y'' an (n-1) x (n-1) alternating matrix of independent affine forms, f = [rank Y'' <= 2r-2]; Theorem 7 gives total n + C(n-1,2) - r(r-1) = N - r(r+1) - (n-1-2r) <= N - r(r+1). ∎

## 10. Symmetric odd thresholds

**Theorem 10.** For 2r+1 <= n-1: (i) D_xor[rank <= 2r+1] <= N - (r+1)^2; (ii) >= N - ceil(n/2) - r(r+1); (iii) D_xor[rank <= 1] = N - 1 (n >= 2); (iv) for n = 2r+2 equality N - n^2/4; with Theorem 9, D_xor(SYMSING_n) = floor((n+1)^2/4) for all n.

*Proof.* (i) f = [rank A' <= 2r]. State (s, h, C): C symmetric s x s of independent affine forms, f = [rank C' <= 2(r-h)], C' = C + diag(C)diag(C)^T; output 1 when floor(s/2) <= r - h, output 0 when h > r. A step queries delta = c_11 and the s - 1 forms c_1j + delta c_jj (independent); cost s. Zero row: vertex isolated in C'; the remaining symmetric matrix on coordinates 2..s (diagonal c_jj, off-diagonal c_jk) is still free (the relations learned fix the c_1j), state (s-1, h). Nonzero row: G = diag(1,g) as in Theorem 7; since diag(gC~g^T) = g diag(C~), the residual is the alternating part of a free symmetric matrix of size s-2, state (s-2, h+1). Savings (from C(s+1,2) entries): N-step at size s saves s - 1, final residual s_f saves C(s_f+1,2). Output 0 needs r+1 N-steps: savings >= Σ_{j=0}^{r}(2j+1) = (r+1)^2. Output 1 cannot follow an N-step (same stopping test before), so ends with a Z-step from s_f + 1, s_f = 2t+1, t = r-h: savings >= Σ_{i=1}^{h}(s_f + 2i) + C(s_f+1,2) = (r+1)^2 + t^2.
(ii) Lemma 0.1, Theorem 3(b). (iii) Upper: (i). Lower: the leaf containing 0 is a linear space of matrices of rank <= 1, of dimension <= 1 by Proposition 11(a). (iv) gran = N - (r+1)^2 when n = 2r+2. SYMSING_n: n odd, even threshold n-1, N - r(r+1) = (n+1)^2/4; n even, n(n+2)/4. ∎

**Missing step (OPEN, Conjecture 10.1).** D_xor[rank <= 2r+1] = N - (r+1)^2 for r >= 1, n >= 2r+3. Granularity cannot be improved by restriction (gran(f|_W) <= gran(f), since the restricted coefficients are averages over cosets of the annihilator), and the certificate at 0 is too weak for r >= 1 (0 lies in a linear space of rank <= 2r+1 matrices of dimension C(r+1,2) + r(n-r) + 1). First open case: Sym_5, [rank <= 3]: 10 <= D_xor <= 11.

So symmetric matrices give the first rank functions where D_xor exceeds granularity: [rank <= 1] has D_xor = N - 1 against gran = N - ceil(n/2).

## 11. Affine subspaces of bounded rank

By Lemma 0.1(iv), the least codimension of an affine subspace through x on which f is constant bounds D_xor below; linear changes of variables of V preserve D_xor, so the question is the largest affine subspace of V inside {rank <= r}, {rank > r}, or the nonsingular matrices.

**Proposition 11.** (a) Every affine subspace of Sym_n consisting of matrices of rank <= 1 has dimension <= 1.
(b) Constructions. M_{m x n}, m <= n: matrices with all rows outside r fixed rows zero (dimension nr, rank <= r); [[I_{r+1} + U, *],[*, *]] with U strictly upper triangular (dimension mn - C(r+2,2), rank >= r+1; for r+1 = n, I + strictly upper triangular, dimension C(n,2), nonsingular). Sym_n: matrices supported on a K x K principal block (dimension C(K+1,2), rank <= K); [[X, Y],[Y^T, z vv^T]] with X of size r, v fixed, z in F_2 (dimension C(r+1,2) + r(n-r) + 1, rank <= 2r+1). Alt_n: matrices supported on 2r+1 vertices (dimension C(2r+1,2)) or with every edge meeting r fixed vertices (dimension C(r,2) + r(n-r)), rank <= 2r.

*Proof.* (a) The rank <= 1 symmetric matrices are 0 and vv^T (v != 0), pairwise distinct. An affine plane is four distinct elements with zero sum. With 0 among them: three distinct v_iv_i^T sum to 0, impossible (if v_3 = v_1 + v_2 the sum is v_1v_2^T + v_2v_1^T != 0; if independent the rank is 3). Without 0: four distinct nonzero v_i spanning dimension 3 or 4 (dimension 2 has only 3 nonzero vectors); dimension 4 gives rank 4; in dimension 3 either v_4 = v_1 + v_2 (sum v_3v_3^T + v_1v_2^T + v_2v_1^T != 0) or v_4 = v_1 + v_2 + v_3 (sum Σ_{i != j <= 3} v_iv_j^T != 0). (b) Immediate from the block shapes. ∎

(Known: max(m,n)·r is the maximum dimension of a linear space of m x n matrices of rank <= r (Flanders; Meshulam for all fields); C(n,2) is the maximum dimension of an affine space of nonsingular matrices, and codimension C(r+2,2) for rank >= r+1, by results of de Seguins Pazzis. Not reproved here; the small-size data below agree.)

## 12. Communication complexity and the log-rank bounds

**Theorem 12.** (a) For every full-sparsity f above (all nonconstant phi(rank) on M_{m x n} and Alt_n; on Sym_n the even thresholds, every phi with phi(0) != phi(1), the indicators of Theorem 5(i)): rank M_F = 2^N and D_cc(F) = N + 1 = log_2 rank M_F + 1.
(b) Odd thresholds on Sym_n (and nonsingularity, n even): rank M_F = sp_n in (0.36·2^N, 2^N), so log_2 rank M_F = N - c_n with c_n -> 0.83 (n even), 1.19 (n odd), and N <= D_cc(F) <= N + 1.
(c) D_xor / log_2 rank M_F = 1 - C(k*+1,2)/(mn) on M_{m x n}, 1 - h*(h*+1)/C(n,2) on Alt_n; for singularity it tends to 1/2, the least value allowed by Lemma 0.1(iii).

*Proof.* (a) Lemma 0.3(iii). (b) rank(J - M_F) = sparsity of 1 - f = sp_n (the coefficient at 0 is neither 0 nor 2^N), so 2^{D_cc} >= 2 sp_n > 2^{N-1}; bounds on sp_n in Section 3. (c) Theorems 1, 2, 6, 7. ∎

**Placement.** Luo's theorem (Hexagon 2612.02635) gives D_cc <= exp(O(sqrt(log r log log r))) and Song–Zhang (Hexagon 2612.01226) give O(r^{1/3} log^7(2r)) for every Boolean matrix of real rank r. For rank functions, D_cc = log_2 r + 1 exactly (full sparsity) or log_2 r + O(1): the log-rank conjecture holds with exponent 1 and additive constant 1, and these functions attain the universal lower bound D_cc >= log_2(2r - 1) exactly in the full case. They are at the opposite extreme from the matrices the new bounds address. The atypical members: the odd symmetric thresholds (the only thresholds with non-full spectrum, a constant fraction 0.56 or 0.44 of 2^N), and symmetric [rank <= 1], where D_xor exceeds granularity. Relative to dim V, D_xor is smallest for singularity on all three spaces (about N/2).

## 13. Xiu's maximum-overlap rule

**Proposition 13.** If f has full sparsity, the support of g = 1 - 2f contains every nonzero character, so C_g(gamma) is the same for all gamma != 0. Hence every first query is a maximizer for every full-sparsity function of Theorems 1–5.

*Proof.* hat g(alpha) = -2 hat f(alpha) for alpha != 0. ∎

So on rank functions the rule is vacuous at the root and the depth depends on tie-breaking; the computed best tie-breaking attains D_xor and the worst gives depth N (data below).

---

## Enumeration-only data

Exhaustive C++ computations. None is used in a proof.

**Spectra.** M_{m x n} for (m,n) in {(1,1),(1,2),(2,2),(2,3),(2,4),(3,3),(3,4),(4,4)}, all thresholds and indicators: no zero coefficient; Theorem 1(a) exact; granularity as stated. Alt_n, n <= 6: no zero, valuations r(r+1), Delsarte–Goethals partial sums exact. Sym_n, n <= 5: coefficients depend only on (polar rank, radical type, lambda); zero sets exactly as in Theorems 3, 5 (e.g. [rank = 2] on Sym_3: 21 zeros; on Sym_4: 168; [rank <= 1] on Sym_4: 435 zeros = parabolic forms; [rank = 4] on Sym_5: 465). Closed forms for n <= 12 and the modular check for n <= 40 as stated in Section 5.

**D_xor by exhaustive search** (exact):

| space | function | N | gran | deg_2 | D_xor |
|---|---|---|---|---|---|
| M_2x2 | rank<=0, <=1; =1, =2 | 4 | 4, 3; 4, 3 | 4, 2; 4, 2 | 4, 3; 4, 3 |
| M_2x3 | rank<=1; =2 | 6 | 5; 5 | 3; 3 | 5; 5 |
| M_2x4 | rank<=1; =2 | 8 | 7; 7 | 4; 4 | 7; 7 |
| M_3x3 | rank<=1, <=2; =2, =3 | 9 | 8, 6; 8, 6 | 6, 3; 6, 3 | 8, 6; 8, 6 |
| M_3x3 | rank in {0,2}, {1,3}, {1,2} | 9 | 9 | 9 | 9 |
| Alt_4 | rank<=0, <=2; =2 | 6 | 6, 4; 6 | 6, 2; 6 | 6, 4; 6 |
| Alt_5 | rank<=2; =2; =4 | 10 | 8; 10; 8 | 5; 10; 5 | 8; 10; 8 |
| Alt_6 | rank in {0,2} | 15 | 13 | 9 | 13 |
| Sym_2 | rank<=0, <=1; =1, =2 | 3 | 3, 2; 3, 2 | 3, 2; 3, 2 | 3, 2; 3, 2 |
| Sym_3 | rank<=0, <=1, <=2 | 6 | 6, 4, 4 | 6, 4, 3 | 6, **5**, 4 |
| Sym_3 | rank=1, =2, =3 | 6 | 6, 4, 4 | 6, 4, 3 | 6, **5**, 4 |
| Sym_4 | rank<=1, <=2, <=3 | 10 | 8, 8, 6 | 8, 5, 4 | **9**, 8, 6 |
| Sym_4 | rank=1, =2, =3, =4 | 10 | 10, 8, 8, 6 | 10, 8, 5, 4 | 10, **9**, 8, 6 |
| Sym_4 | rank in {0,2}, {0,3} | 10 | 10, 10 | 10, 10 | 10, 10 |

Bold: D_xor > gran; all other entries have D_xor = gran. The symmetric indicator values fit D_xor[rank = 2r+1] = N - r(r+1) and D_xor[rank = 2r] = N - r^2 (r >= 1).

**Xiu's rule** (depth over all maximizing policies, best / worst tie-breaking):

| space | function | D_xor | best | worst |
|---|---|---|---|---|
| M_2x2 | rank<=1 | 3 | 3 | 4 |
| M_2x3 | rank<=0; <=1 | 6; 5 | 6; 5 | 6; 6 |
| M_2x4 | rank<=1 | 7 | 7 | 8 |
| M_3x3 | rank<=1; <=2 | 8; 6 | 8; 6 | 9; 9 |
| Sym_2 | rank<=1 | 2 | 2 | 3 |
| Sym_3 | rank<=1; <=2 | 5; 4 | 5; 4 | 6; 6 |
| Sym_4 | rank<=1; <=3 | 9; 6 | 9; 6 | 10; 10 |
| Alt_4 | rank<=2 | 4 | 4 | 6 |

**Largest affine subspaces** (exhaustive, maximum over base points of each orbit; "a / b" = inside {rank <= r} / inside its complement):

| space | r | max affine dimension |
|---|---|---|
| M_2x2 | 1 | 2 / 1 |
| M_2x3 | 1 | 3 / 3 |
| M_2x4 | 1 | 4 / 5 |
| M_3x3 | 1 | 3 / 6 |
| M_3x3 | 2 | 6 / 3 |
| Sym_2 | 1 | 1 / 1 |
| Sym_3 | 1 | 1 / 4 |
| Sym_3 | 2 | 3 / 2 |
| Sym_4 | 1 | 1 / (not computed) |
| Sym_4 | 3 | 6 / 4 |
| Alt_4 | 2 | 3 / 2 |

The certificate lower bound N - (max dimension) reaches D_xor only for symmetric [rank <= 1] among the computed cases.

## Open questions

1. (Conjecture 10.1) D_xor[rank <= 2r+1] = N - (r+1)^2 on Sym_n for r >= 1, n >= 2r+3; first case Sym_5, [rank <= 3] (10 or 11).
2. Prove that the zeros of [rank = 2r] on Sym_n inside the classes n - m = 2r are exactly families (a), (b) (verified n <= 40).
3. D_xor of the indicators on Sym_n: is it N - r(r+1) for [rank = 2r+1] and N - r^2 for [rank = 2r]? Is phi(rank) on Sym_n parity-evasive only if phi(0) != phi(1)?
4. Exact D_cc of the odd symmetric thresholds: N or N + 1?
5. Xiu's rule on rank functions: does the best maximizing policy always attain D_xor, and the worst always reach N?
6. Reprove, in the style above, the maximum dimension of affine subspaces of bounded rank on Sym_n and Alt_n (data in the last table).
