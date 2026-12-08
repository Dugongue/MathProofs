# The permanent of a 0/1 matrix as a point count on a parabola with quadratic data

## 0. Results

For integers b, h ≥ 1 and a ∈ Z put

 N_{b,h}(a) = #{(x, y) ∈ Z² : 0 ≤ x < 2^h, x² − b y = a} = #{x ∈ [0, 2^h) : x² ≡ a (mod b)}.

- **Theorem 1 (Boolean #P functions).** Let f : {0,1}^* → N be in #P. For every N there are integers b_N, h_N and a polynomial P_N ∈ Z[t₁, …, t_N] of total degree ≤ 2 such that f(A) = N_{b_N,h_N}(P_N(A)) for every A ∈ {0,1}^N. The integers b_N, h_N and the coefficients of P_N have poly(N) bits and are computable in time poly(N).
- **Theorem 2 (the permanent, explicitly).** For every n there are b_n, h_n and a quadratic polynomial P_n in the n² entries such that
  perm(A) = #{(x, y) ∈ Z² : 0 ≤ x < 2^{h_n}, x² − b_n y = P_n(A)} for every A ∈ {0,1}^{n×n}.
  The construction is direct: perfect matchings → subset sum → quadratic congruence. It goes through no machine and no Cook–Levin tableau.
- **Corollary 3.** For A ∈ {−1, 0, 1}^{n×n}, perm(A) = N_{b,h}(P⁺(A)) − N_{b,h}(P⁻(A)) with quadratic P^±.
- **Remark 4 (bounded integer entries).** On [0, M]^{n×n} the same holds with P_n an integer-valued polynomial of degree ≤ 2M.
- **Proposition 5 (no global identity).** No identity perm(A) = N_{b,h}(P(A)) with fixed (b, h) holds on all of Z^{n×n} for n ≥ 1. Nor does it hold on [0, M]^{n×n} for all M with fixed (b, h).

So on the Boolean cube the permanent, a polynomial of degree n with dc(perm) = Ω(m³) and VNP-complete, factors as a fixed *counting functional* N_{b,h} composed with a polynomial map of degree 2. All of the hardness sits in N_{b,h}: counting square roots of a residue in an initial window. This is a precise Diophantine statement linking the Boolean side (#P) and the algebraic side (perm as a polynomial).

## 1. The engine (from the companion package)

The companion package PointCountsOfTwoUnknownQuadraticsAndTodasTheorem, §2, proves the following.

**Window lemma.** Let c₁, …, c_m be positive integers, s an integer with s ≢ 0 mod 3, and C* ≥ Σ c_i, |s|. Put:
- q = 3^e > 2C*;
- P_i = p_i^{λ_i} > 16mq, powers of distinct primes p_i ≥ 5;
- K = ∏ P_i, K_i = K/P_i, b = qK;
- r_i ∈ [1, 2q) with r_i ≡ c_i K_i^{−1} mod q and p_i ∤ r_i;
- θ_i = K_i r_i, H = Σ θ_i (so H < K/8).

Then for every a ≡ H² (mod K) with a ≡ s² (mod q), and every window [0, W] with H ≤ W < K − H, the integers x ∈ [0, W] with x² ≡ a mod b are in bijection with {ε ∈ {±1}^m : Σ ε_i c_i = s}.

The proof (residues mod P_i give the signs; the window forces x = Σ ε_i θ_i; mod q gives Σ ε_i c_i = ±s; the global sign is fixed by x ≥ 0) uses only these congruences and size bounds. In particular it allows c_i, s, r_i and H to vary with a parameter, provided all bounds hold uniformly.

**Uniform choices.** Suppose the items c_i(A) and s(A) depend on a parameter A ranging over a finite set, with 0 < c_i(A) ≤ C*, s(A) ≢ 0 mod 3 and |s(A)| ≤ C* for all A. Then q, the P_i, K and b can be fixed once, and r_i(A) chosen for each A. Since H(A) < K/8 for every A, the window W = ⌊K/4⌋ works for all A. Pick h with K/8 < 2^h ≤ K/4 + 1; then [0, 2^h) ⊆ [0, K − H) and contains [0, H(A)].

## 2. Theorem 2

Let A = (a_ij) ∈ {0,1}^{n×n}. Work in base B = 3(n² + 2), so B ≡ 0 mod 3 and B > n² + 2.

**Items.** For (i, j) ∈ [n]²:

 c_ij(A) = B^i + B^{n+j} + (1 − a_ij)·B^{2n+1},

and a forced item c₀ = B^{2n+2} + 1.

**Target.** T = Σ_{k=1}^{2n} B^k + c₀.

**Subsets hitting T.**
- Column sums: position k ≤ 2n receives at most n contributions of 1, position 2n+1 at most n², and position 2n+2 and position 0 only c₀. All are < B, so there are no carries.
- So a subset with sum T contains c₀, contains no item with a_ij = 0 (position 2n+1 must be 0), and has exactly one item in each row position i and each column position n + j.
- Hence such subsets are exactly the permutations σ with a_{iσ(i)} = 1, and their number is perm(A).

**Signed target.** s(A) = 2T − Σ c_ij(A) − c₀ = 2Σ_k B^k + c₀ − Σ_{ij}(B^i + B^{n+j}) − (n² − |A|)B^{2n+1}, where |A| = Σ a_ij.
- Every term except c₀ is a multiple of B ≡ 0 mod 3, so s(A) ≡ c₀ ≡ 1 mod 3.
- s(A) and every c_ij(A) are affine in A.
- C* := Σ_{ij}(B^i + B^{n+j} + B^{2n+1}) + c₀ bounds all items, their sum and |s(A)|, uniformly in A.

**Quadratic data.** Fix q, P_ij, K, b, h as in §1 (they depend on n only). For each (i, j) choose r⁰_ij and r¹_ij, the admissible r for a_ij = 0 and for a_ij = 1, and set r_ij(A) = r⁰_ij + a_ij(r¹_ij − r⁰_ij). On {0,1} this is the required residue, and it is affine in A. Then H(A) = Σ K_ij r_ij(A) is affine in A.

Let e_K, e_q be the CRT idempotents for b = qK (e_K ≡ 1 mod K, e_K ≡ 0 mod q; e_q ≡ 0 mod K, e_q ≡ 1 mod q), and put

 P_n(A) = H(A)²·e_K + s(A)²·e_q.

Then P_n(A) ≡ H(A)² mod K and ≡ s(A)² mod q, and deg P_n ≤ 2.

**Conclusion.** By the window lemma, #{x ∈ [0, 2^h) : x² ≡ P_n(A) mod b} = #{ε : Σ ε c(A) = s(A)} = perm(A). Each such x gives exactly one y = (x² − P_n(A))/b ∈ Z. ∎

The bijection is explicit. From x, read the sign of each (i, j) from x mod P_ij, and the chosen pairs (i, j) are the permutation (up to the global sign fixed in §1). From σ, x = |Σ ε_ij θ_ij(A)|.

## 3. Theorem 1

Let M be a nondeterministic polynomial-time machine with f(A) = #acc_M(A).

**Cook–Levin, parsimoniously.** For input length N, the tableau construction gives a 3-CNF φ_N(u₁, …, u_N, w) such that, for every A ∈ {0,1}^N, the assignments w with φ_N(A, w) true are in bijection with accepting computations on A. Normalise all computations to the same length; the tableau and Tseitin auxiliaries are determined by the computation. Here u is a block of input variables.

**Subset sum.** Apply Lemma 1.1 of the companion package to φ_N, treating u_i as ordinary variables. Then pin u_i = a_i with one forbidden digit F = B^{L+1}:

 t_{u_i}(A) = t_{u_i} + (1 − a_i)F, f_{u_i}(A) = f_{u_i} + a_i F,

with target digit 0 at position L+1. Choose B ≡ 0 mod 3 and B > max(6, N), so that column sums stay below B.

- A subset with sum T may not contain the F-carrying item of either pair, so it picks t_{u_i} iff a_i = 1. Its count is f(A).
- Each pair contributes exactly F to the total, so C(A) is independent of A, and with the forced item c₀ = B^{L+2} + 1, s ≡ 1 mod 3 is constant.
- Only the 2N items of the input pairs depend on A, and they depend affinely.

Section 2 then applies verbatim (r affine on {0,1}, H affine, P_N = H²e_K + s²e_q of degree ≤ 2). ∎

## 4. Corollary 3 and Remark 4

**Corollary 3.** Write A = A⁺ − A⁻ with A^± ∈ {0,1}^{n×n} entrywise (a_ij = 1 ↦ (1, 0), −1 ↦ (0, 1), 0 ↦ (0, 0)). Then perm(A) = Σ_σ Π_i (a⁺_{iσ(i)} − a⁻_{iσ(i)}) = #{σ, even number of negative entries} − #{σ, odd number}. Both counts are #P functions of (A⁺, A⁻) ∈ {0,1}^{2n²}, so Theorem 1 applies to each. For explicit P^± one can also run §2 with an extra parity digit. ∎

**Remark 4.** For A ∈ [0, M]^{n×n}, perm(A) = #{(σ, ℓ₁, …, ℓ_n) : 0 ≤ ℓ_i < a_{iσ(i)}}. Use items (i, j, ℓ), ℓ < M, with row and column digits, and a forbidden digit carrying the indicator [ℓ ≥ a_ij]. As a function of a_ij ∈ [0, M], this indicator is an integer-valued polynomial of degree ≤ M (Lagrange interpolation). The residues r_{ijℓ}(A) are interpolated the same way, so H has degree ≤ M and P has degree ≤ 2M. As in §2, take B ≡ 0 mod 3 and the forced item c₀ = B^{top} + 1. Then s(A) varies with A but stays ≡ 1 mod 3, which is all the window lemma needs. Subsets with sum T pick one item per row and per column, and the different ℓ for the same (i, j) give different subsets, so they are in bijection with the pairs (σ, ℓ). This remark is a sketch; the Boolean statements above are the results.

## 5. Proposition 5

For fixed (b, h), N_{b,h} takes values in [0, 2^h]. perm is unbounded on Z^{n×n} (perm(tI) = tⁿ), and on [0, M]^{n×n} it reaches Mⁿ. So neither identity can hold. ∎

The Boolean restriction is therefore the natural scope. The degree-2 bound is the content of Theorems 1 and 2.

## 6. What this does and does not say about VP versus VNP

- The identity is between functions on the cube. VP ≠ VNP (treated as proved in this project, Hexagon 2611.00954, ineffective) and dc(perm) = Ω(m³) concern perm as a formal polynomial. On the cube, Theorem 1 shows that every #P function, permanent or not, has the same shape N_{b,h} ∘ (quadratic). So the shape carries no algebraic information that distinguishes perm. What distinguishes perm in Theorem 2 is that its subset-sum data are explicit and affine in A, without a tableau.
- The counting functional a ↦ N_{b,h}(a) is a function of one integer modulo b, periodic with period b. For each n, perm is hard on the cube iff this functional is hard on the image of P_n. The image is a set of 2^{n²} residues on a quadric of dimension n² in Z/b.
- No separation is claimed or implied.

## 7. Self-check

- **Uniformity.** q, P_ij, K, b, h depend on n only. The bounds H(A) < K/8 and |s(A)|, Σ c(A) ≤ C* hold for all A at once, which is what lets one window serve every A.
- **Affine interpolation.** r_ij(A) is affine only on {0,1}. P_n is a polynomial identity only in the sense that its values on the cube are the required residues; off the cube it means nothing.
- **Integer versus natural y.** y = (x² − P_n(A))/b may be negative. We count (x, y) ∈ Z² with x in the window. A natural-number version with no window would need ν reduced mod b, which is not polynomial in A.
- **Weakest step.** Theorem 1 relies on a parsimonious Cook–Levin plus Tseitin encoding (standard). The degree count needs every A-dependence to enter through items that are affine on {0,1}, which the forbidden-digit trick provides. Remark 4 is only sketched.
- **Open.** Can deg P be lowered to 1 on the cube, i.e. perm(A) = N_{b,h}(λ(A)) with λ affine?
