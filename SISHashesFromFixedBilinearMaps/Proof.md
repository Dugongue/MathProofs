# SIS hashes from a fixed bilinear map: exact uniformity, a lower bound for every B, and the degenerate regimes

Written proof, not independently audited.

## 0. Setting and dictionary

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p, with coordinate forms B_k(u, v) = uᵀ B_k v (B_k an integer m × n matrix, 1 ≤ k ≤ p). For w ∈ Z^n let Φ(w) be the p × m integer matrix of u ↦ B(u, w); its k-th row is (B_k w)ᵀ. Φ is linear in w.

A *B-system* (Manin's language; see the package FeasibleManinBilinearSystems) has rows Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q with unknowns on both sides and no fixed vectors inside the pairings. Lattice cryptography needs public random data. In this language the public data can only sit in the coefficients. The dictionary used throughout:

- If the right unknowns are forced to a frame b_1, …, b_n with b_l = f_l (frame rows B(a_i, b_l) = B(e_i, f_l); see §5 of the companion package IntegerBoxVersusModularBilinearSystems for how the box and q make these rows exact), then a row Σ_{i,l} w_{qi,l} B(u_i, b_l) equals Σ_i B(u_i, w_{qi}) with w_{qi} = Σ_l w_{qi,l} f_l. Huge coefficients w_{qi,l} ∈ [0, q) are allowed in a B-system.
- So the **B-hash** with key W = (w_{qi}) ∈ (Z_q^n)^{s×r},

  h_W(u_1, …, u_r) = ( Σ_{i=1}^r B(u_i, w_{qi}) )_{q=1..s} ∈ Z_q^{ps},  u_i ∈ [−N, N]^m,

  is the left-hand side of a B-system with r left unknowns, coefficients the coordinates of the key, and frame right unknowns.
- As a matrix, h_W(u) = M(W)u mod q, where M(W) is the ps × mr block matrix whose (q, i) block is Φ(w_{qi}).

**B-SIS_{s,r,q,β}**: given W, find u ∈ Z^{mr} with u ≠ 0, ‖u‖ ≤ β and M(W)u ≡ 0 (mod q). A collision u ≠ u' of h_W on the box gives u − u' with ‖u − u'‖_∞ ≤ 2N. Here β < q throughout, so a nonzero short u is nonzero mod q.

**SIS_{n0,m0,q,β}** is the usual problem for a uniform matrix in Z_q^{n0×m0}. We use the following.

**Fact 0.1 (KNOWN; Ajtai 1996, Micciancio–Regev 2004, Gentry–Peikert–Vaikuntanathan 2008, Thm 9.2).** For m0 = poly(n0), β = poly(n0) and prime q ≥ β·ω(√(n0 log n0)), solving SIS_{n0,m0,q,β} with non-negligible probability is at least as hard as solving SIVP_γ on every n0-dimensional lattice, γ = β·Õ(√n0). Micciancio–Peikert 2013 lower q to β·n0^δ.

The worst-case base SIVP_γ with γ ≥ √n0 is not NP-hard unless NP ⊆ coNP (GapSVP_{√n} ∈ NP ∩ coNP, Aharonov–Regev 2005). This is how such reductions avoid the Feigenbaum–Fortnow / Bogdanov–Trevisan barriers. Everything below is a reduction; the hardness of SIVP_γ is an ASSUMPTION.

Throughout q is a prime not dividing a fixed nonzero integer D_B: the product of the nonzero elementary divisors of all B_k, and of the maximal nonzero minors of the flattening w ↦ (B_k w)_k and of the stacked matrix [B_1 | … | B_p]. For such q every rank computed below is the same over F_q as over Q.

## 1. Exact uniformity: when the B-hash is Ajtai's hash

Call B **V-surjective** if the linear map Φ: Q^n → Q^{p×m} is onto, i.e. the flattening of the tensor B along V has rank pm. This needs n ≥ pm.

**Theorem 1.1 (PROVED).** (a) If W is uniform in (Z_q^n)^{s×r} and B is V-surjective, then M(W) is exactly uniform on Z_q^{ps×mr}. Hence B-SIS_{s,r,q,β} *is* SIS_{ps,mr,q,β}, and by Fact 0.1 the B-hash is collision resistant assuming worst-case SIVP_γ in dimension ps, γ = β·Õ(√(ps)).
(b) If B is not V-surjective, M(W) is never uniform: each block lies in the proper subspace 𝓛_q = Φ(F_q^n) ⊊ F_q^{p×m}.

*Proof.* (a) Φ mod q is a surjective linear map F_q^n → F_q^{p×m} (q ∤ D_B). It sends the uniform distribution to the uniform distribution, and the blocks are independent because the w_{qi} are. (b) is immediate. ∎

**Corollary 1.2 (the seed's parametrisation; PROVED).** Take the key in the form w_{qi} = Σ_j a^{(q)}_{ij} v_j with a, v uniform mod q and r_R right vectors v_j. Then W = 𝐀V with 𝐀 ∈ F_q^{sr×r_R} and V ∈ F_q^{r_R×n} both uniform. If r_R ≥ n + k, the distribution of W is within statistical distance q^{−k}/(q−1) of uniform. So Theorem 1.1(a) holds up to that distance.

*Proof.* If rank V = n, then 𝐀 ↦ 𝐀V is a surjective linear map onto F_q^{sr×n}, so 𝐀V is exactly uniform. Pr[rank V < n] ≤ Σ_{i<n} q^{i−r_R} ≤ q^{n−r_R}/(q−1). ∎

Examples. B(u, v) = uᵀv (p = 1, n = m) is V-surjective. So is a symmetric form uᵀGv with q ∤ det G: for quadratic forms the discriminant matters only through whether q divides it. The trace form B(u, v) = Tr_{K/Q}(uv) on an order O of degree d, with q ∤ disc(O), is V-surjective (p·m = d = n). So *trace forms give exactly unstructured Ajtai SIS*. Multiplication maps of orders are not V-surjective (n = d < d²) and give module-SIS (companion package ModuleSISFromMultiplicationAndTraceMaps).

## 2. A lower bound for every left-nondegenerate B

**Proposition 2.1 (trivial attack; PROVED).** If B has a nonzero left radical (some u₀ ∈ Z^m, u₀ ≠ 0, with B(u₀, ·) = 0), then B-SIS is solved for every key by (u₀, 0, …, 0), whose norm is a constant depending only on B. If the radical is zero over Q but q ∤ D_B fails, the mod-q radical lattice L_q = {u ∈ Z^m : B(u, ·) ≡ 0 mod q} has fixed dimension m. Its shortest vector is found exactly in polynomial time, and it breaks the hash iff λ₁(L_q) ≤ β.

So assume B is **left-nondegenerate**: no nonzero x ∈ F_q^m has xᵀB_k = 0 for all k. Let ρ_k = rank B_k.

**Theorem 2.2 (PROVED).** Let B be left-nondegenerate mod q and let W be uniform. Suppose an algorithm solves B-SIS_{s,r,q,β} with probability ε. Then for some k ∈ {1..p} with ρ_k ≥ 1 there is an algorithm, of the same running time plus poly, that solves SIS_{s, ρ_k r, q, C_B β} with probability ≥ ε/p. Here C_B depends only on B. Hence, by Fact 0.1, the B-hash is collision resistant assuming worst-case SIVP_γ in dimension s, γ = β·Õ(√s).

*Proof.* Fix k. Over Z take the Smith form B_k = P_k diag(d_1, …, d_ρ, 0, …) Q_k with P_k ∈ GL_m(Z), Q_k ∈ GL_n(Z), ρ = ρ_k; q ∤ d_t. Then uᵀB_k w = Σ_{t≤ρ} d_t (P_kᵀu)_t (Q_k w)_t.

Given a uniform X ∈ Z_q^{s×ρr} with entries x_{q,(i,t)}, put y_t = d_t^{−1} x_{q,(i,t)} for t ≤ ρ, take y_t uniform for t > ρ, and set w_{qi} = Q_k^{−1} y. The w_{qi} are i.i.d. uniform (Q_k^{−1} is a bijection mod q), so W is a correctly distributed key whatever k is. Row (q, k) of M(W)u then equals

  Σ_{i,t} x_{q,(i,t)} z_{i,t} = (Xz)_q,  where z_{i,t} = (P_kᵀu_i)_t for t ≤ ρ.

Run the solver and get u ≠ 0 with M(W)u ≡ 0, in particular Xz ≡ 0. ‖z‖ ≤ ‖P_k‖·‖u‖ =: C_B β. z ≢ 0 (mod q) iff u_iᵀB_k ≢ 0 for some i. Since u ≢ 0, some u_i ≢ 0, and by left-nondegeneracy some k has u_iᵀB_k ≢ 0. Call such a k *good for u*.

The key's distribution does not depend on k, so the solver's output u is independent of k. Summing over k: Σ_k Pr[success and k good for u] ≥ ε. So some fixed k₀ has Pr ≥ ε/p, and the reduction with k₀ solves SIS_{s,ρ_{k₀}r} with probability ≥ ε/p. (Running all p reductions in parallel needs no knowledge of k₀.) ∎

**Proposition 2.3 (upper bound and tightness; PROVED).** (a) Every B-SIS instance is an SIS instance with ps rows. So for every B, worst-case SVP_{γ'} on the mr-dimensional lattice Λ^⊥(M(W)) solves B-SIS whenever γ'·√(mr)·q^{ps/(mr)} ≤ β (Minkowski).
(b) Suppose some short u₀ ∈ Z^m makes v ↦ B(u₀, v) have rank 1, i.e. B(u₀, w) = λ(w)·b₀ with λ a linear form and b₀ ∈ Z^p. Then B-SIS_{s,r,q,‖u₀‖β} reduces to SIS_{s,r,q,β} on the uniform matrix (λ(w_{qi}))_{q,i}: put u_i = z_i u₀.
(c) For B = multiplication in R = Z[x]/(x^d − 1), B-SIS is equivalent to SIS in dimension s, both ways. Theorem 2.2 gives the lower bound. For the upper bound apply (b) with u₀ = 1 + x + … + x^{d−1}: then u₀w = ε(w)u₀, where ε(w) = w(1) is the augmentation, and ε(w) is uniform in Z_q. So the dimension s in Theorem 2.2 cannot be improved for general B.

*Proof.* (a) Λ^⊥ has determinant ≤ q^{ps}. (b) Σ_i B(z_i u₀, w_{qi}) = (Σ_i z_i λ(w_{qi}))b₀, and u ≠ 0 iff z ≠ 0. λ(w) is uniform when λ ≠ 0 mod q. (c) x·u₀ = u₀ in R, so u₀·w = w(1)·u₀, and u₀ ≢ 0 mod q. ∎

So for a **fixed** B, the effective SIS dimension of the B-hash lies between s (Theorem 2.2) and ps (Proposition 2.3(a)). It equals ps exactly for V-surjective B (Theorem 1.1) and s for B = multiplication in Z[x]/(x^d − 1). Algebraic structure costs at most the constant factor p. Ring-SIS weaknesses become asymptotic only when B is allowed to grow with the security parameter.

## 3. The seed's literal regime is degenerate

The seed proposed a, v uniform with r_L = r_R = r left and right unknowns and s rows. Write T(u) = (B(u_i, v_j))_{i,j} ∈ Z_q^{p r²} and let A ∈ Z_q^{s×r²} be the coefficient matrix with A_{q,(i,j)} = a^{(q)}_{ij}. Then h(u) = (A ⊗ I_p)T(u).

**Proposition 3.1 (PROVED).** If s ≥ r_L r_R and A has trivial kernel (probability ≥ 1 − q^{r_L r_R − s}/(q−1) for uniform a), then h(u) ≡ 0 iff every u_i lies in the m-dimensional lattice Λ_v = {x ∈ Z^m : B(x, v_j) ≡ 0 mod q for all j}. A shortest nonzero vector of Λ_v (dimension m is fixed) is found exactly in polynomial time, and B-SIS is decided and solved exactly: a solution exists iff λ₁(Λ_v) ≤ β.

*Proof.* (A ⊗ I_p)T = 0 with A injective forces T = 0, and T = 0 decouples into the r_L conditions on each u_i separately. Exact SVP in fixed dimension takes polynomial time (Lenstra; Kannan). ∎

So the seed's statement ("an SIS instance close to uniform") is false for s ≥ r_L r_R. It is right for keys as in Corollary 1.2 with r_R ≥ n + k, where the number of right vectors is decoupled from the number of left unknowns.

## 4. Self-check

- Theorem 1.1 uses only linearity of Φ and independence of the w_{qi}. The block layout of M(W) differs from a standard SIS matrix by a fixed permutation of rows and columns, which preserves uniformity and norms.
- Theorem 2.2: the decisive point is that the key distribution does not depend on the embedded coordinate k. I checked that the y_t for t > ρ are fresh, so the w_{qi} are exactly uniform. The SIS instance widths ρ_k r differ between k; the conclusion is stated for some k, and each width is covered by Fact 0.1.
- Norms: ‖·‖ means ℓ₂ in Fact 0.1; the box gives ‖u‖₂ ≤ 2N√(mr) for collisions.
- Proposition 3.1 is entirely mod q; no lifting to Z is used.
- Weakest step: Fact 0.1 is quoted with its usual conditions (q prime, β, m0 polynomial). Theorem 2.2 loses a factor p in success probability and a constant C_B = max_k ‖P_k‖ in the norm. These are harmless for fixed B, but must be tracked if B grows.

## References

M. Ajtai, Generating hard instances of lattice problems, STOC 1996. D. Micciancio, O. Regev, Worst-case to average-case reductions based on Gaussian measures, FOCS 2004 / SICOMP 2007. C. Gentry, C. Peikert, V. Vaikuntanathan, Trapdoors for hard lattices and new cryptographic constructions, STOC 2008. D. Micciancio, C. Peikert, Hardness of SIS and LWE with small parameters, CRYPTO 2013. D. Aharonov, O. Regev, Lattice problems in NP ∩ coNP, JACM 2005. J. Feigenbaum, L. Fortnow, Random-self-reducibility of complete sets, SICOMP 1993. A. Bogdanov, L. Trevisan, On worst-case to average-case reductions for NP problems, SICOMP 2006. C. Peikert, Z. Pepin, Algebraically structured LWE, revisited, TCC 2019 (LWE defined by an arbitrary bilinear map, i.e. order-three tensor; the LWE counterpart of the B-hash). H. W. Lenstra Jr., Integer programming with a fixed number of variables, 1983; R. Kannan, 1987. F. Manin, Rational homotopy type and computability, arXiv:2007.10632 (bilinear systems).
