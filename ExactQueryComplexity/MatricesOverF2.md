# Query complexity of matrix properties over F_2

All matrices are over F_2. Every entry is one input bit; a query reads one entry. N is the number of input bits. For a matrix A, |A| is its Hamming weight (number of 1 entries), E_ij is the matrix unit, J the all-ones matrix, 1 the all-ones vector, e_i the standard basis vector. N(a,b,k) is the number of a x b matrices of rank k (N(a,b,0)=1, and N=0 if k<0 or k>min(a,b)); |GL_k| = N(k,k,k). For a 0/1 function f, "signed count" means Σ_{x: f(x)=1} (-1)^{|x|}; it is nonzero iff deg f = N (stated criterion).

Functions.
- SING_n(A) = [det A = 0], A n x n, N = n^2. INV_n = 1 - SING_n.
- RANK_{<=r}(A) = [rank A <= r], A m x n, N = mn, 0 <= r < min(m,n) (otherwise constant). RANK_{=k} similarly.
- SYMSING_n: input = upper triangle including the diagonal of a symmetric A, N = n(n+1)/2; value [det A = 0].
- ALTSING_n: input = strict upper triangle of an alternating (symmetric, zero-diagonal) A, i.e. a graph G on n vertices, N = n(n-1)/2; value [Pf A = 0] = [G has an even number of perfect matchings]. Constant 1 for n odd, so n is even below.
- PM_n: A n x n read as a bipartite graph; value 1 iff the support contains a perfect matching (integer permanent > 0). Note INV_n(A) = [number of perfect matchings is odd].
- PERM_n(A) = [A is a permutation matrix] (equivalently: A is the identity up to a row permutation).
- SQZERO_n(A) = [A^2 = 0].
- SOLV_{m,n}(A,b) = [Ax = b is solvable], A m x n, b in F_2^m, N = mn + m.

## Results table

| # | Statement | Status |
|---|---|---|
| 1 | Σ_{A in GL_n(F_2)} (-1)^{|A|} = -2^{n-1} |GL_{n-1}(F_2)| | PROVED |
| 2 | Σ_{rank A <= r} (-1)^{|A|} = 2^r N(m-1,n-1,r); Σ_{rank A = k} (-1)^{|A|} = 2^k N(m-1,n-1,k) - 2^{k-1} N(m-1,n-1,k-1), never 0 for 0<=k<=min(m,n) | PROVED |
| 3 | deg RANK_{<=r} = deg RANK_{=k} = mn for all nonconstant cases; deg SING_n = n^2 | PROVED |
| 4 | s_1(RANK_{<=r}) = mn; hence s = bs = C = C_1 = bs_1 = D = deg = mn; RANK_{<=r} (in particular SING_n) is evasive | PROVED |
| 5 | Sensitivity of SING_n at invertible A equals |A^{-1}|; s_0(SING_n) = n^2 - n + 1 (max weight of an invertible matrix) | PROVED |
| 6 | Free-set criterion for invertibility certificates; C_0(SING_n) = n^2 - 1 for n >= 2 (C_0(SING_1) = 1) | PROVED |
| 7 | bs_0(SING_n) = n^2 - floor(n/2) | PROVED |
| 8 | RANK_{<=r}: s_0 = r^2 + r + 1, bs_0 = (r+1)^2 - floor((r+1)/2), C_0 = (r+1)^2 - 1 (r >= 1), C_0 = 1 (r = 0) | PROVED |
| 9 | deg_2(RANK_{<=r}) <= min(n(m-r), m(n-r)), with an exact Plücker criterion for every coefficient; equality for r in {0, 1, min-1} and for all r when min(m,n) is a power of 2; deg_2 SING_n = n | PARTIAL |
| 10 | SYMSING_n: s_0 = N (at A = I), so s = bs = C = D = N, evasive; deg_2 = n | PROVED |
| 11 | SYMSING_n: the signed count of invertible symmetric matrices is F(n) = ε_n 2^{floor(n^2/4)}, ε_n = +1 iff n ≡ 0, 2 (mod 8); hence deg SYMSING_n = n(n+1)/2 for every n | PROVED |
| 12 | ALTSING_n (n even): signed count of graphs with an odd number of perfect matchings = (-1)^{n/2} 2^{(n/2)(n/2-1)}; deg = N; deg_2 = n/2; s_0 = N (at K_n), evasive; s_1 = floor(n^2/3) | PROVED |
| 13 | PM_n: s_1 = bs_1 = C_1 = n; s_0 = bs_0 = C_0 = floor((n+1)^2/4); deg_2 PM_n = n^2 (vs deg_2 INV_n = n); full comparison table with INV_n | PROVED (deg PM uses a known theorem) |
| 14 | PERM_n: s_1 = bs_1 = C_1 = D = deg = N; s_0 = 1; bs_0 = C_0 = n (n >= 2) | PROVED |
| 15 | SQZERO_n: s_1 = N for n >= 2, so evasive; but deg SQZERO_2 = 3 < 4 | PROVED |
| 16 | SOLV_{m,n}: signed count = Σ_{A: all columns even} 2^{rank A} > 0, so deg = D = mn + m for all m,n (evasive); s_0 = s = N when m <= n. "v in rowspace(A)" with v an input is SOLV of the transpose | PROVED |

---

## 1. Signed count of GL_n(F_2)

**Theorem 1.** S_n := Σ_{A invertible} (-1)^{|A|} = -2^{n-1} |GL_{n-1}(F_2)|.

*Proof.* This is the case m = n, r = n-1 of Theorem 2 (sum over singular = 2^{n-1} N(n-1,n-1,n-1), and the sum over all matrices is 0). Direct version: build A row by row; let E be the even-weight hyperplane of F_2^n. For a subspace W, Σ_{v notin W} (-1)^{|v|} = -Σ_{v in W}(-1)^{|v|}, which is -|W| if W ⊆ E and 0 otherwise. Let a(k) be the signed count of independent k-tuples spanning a subspace inside E. Appending a vector: from a span inside E, vectors in E \ W (sign +1, 2^{n-1} - 2^k of them) stay inside E, vectors outside E (sign -1, 2^{n-1} of them) leave E; from a span not inside E, the signed sum over admissible next vectors is 0. So a(k+1) = (2^{n-1} - 2^k) a(k), a(0) = 1, and S_n = -2^{n-1} a(n-1) = -2^{n-1} Π_{k=0}^{n-2}(2^{n-1} - 2^k) = -2^{n-1}|GL_{n-1}|. ∎

Checks: n = 1: GL_1 = {[1]}, S_1 = -1 = -2^0·1. n = 2: the six invertible matrices have weights 2,2,3,3,3,3, signed sum -2 = -2·1. n = 3: S_3 = -4·6 = -24.

## 2. Signed counts by rank

**Theorem 2.** For m x n matrices, σ(k) := Σ_{rank A = k} (-1)^{|A|} = 2^k N(m-1,n-1,k) - 2^{k-1} N(m-1,n-1,k-1), and Σ_{rank A <= r}(-1)^{|A|} = 2^r N(m-1,n-1,r). Moreover σ(k) != 0 for 0 <= k <= min(m,n).

*Proof.* Read A as m rows in F_2^n; the sign is the product of the row parities. Track the span W and whether W ⊆ E (E the even hyperplane of F_2^n). From W ⊆ E: appending v in W (sign +, 2^k choices) keeps the state; v in E\W (sign +) raises the dimension inside E; v notin E (sign -, 2^{n-1} choices) raises the dimension and leaves E. From W not inside E, Σ_{v in W}(-1)^{|v|} = 0 and Σ_{v notin W}(-1)^{|v|} = 0, so every continuation contributes 0. Hence a tuple contributes only if (i) all rows lie in E, or (ii) the first m-1 rows lie in E and the last row is outside E. Rows in E ≅ F_2^{n-1}, so
σ(k) = N(m,n-1,k) - 2^{n-1} N(m-1,n-1,k-1).
With b = n-1 and the row-appending recursion N(m,b,k) = 2^k N(m-1,b,k) + (2^b - 2^{k-1}) N(m-1,b,k-1), summing over k <= r telescopes:
Σ_{k<=r} N(m,b,k) = 2^r N(m-1,b,r) + 2^b Σ_{k<=r-1} N(m-1,b,k),
and subtracting 2^{n-1}Σ_{k<=r-1}N(m-1,b,k) = 2^bΣ_{k<=r-1}N(m-1,b,k) leaves 2^r N(m-1,n-1,r). Then σ(k) is the difference of consecutive partial sums.
Nonvanishing: if k > min(m-1,n-1) the first term is 0 and the second is nonzero (k = min(m,n) gives -2^{k-1}N(m-1,n-1,k-1) != 0). Otherwise N(a,b,k) = 2^{k(k-1)/2}·(odd) for k <= min(a,b) (the 2-power of Π_{i<k}(2^a-2^i)(2^b-2^i)/(2^k-2^i)), so the 2-adic valuations of the two terms are k + k(k-1)/2 and k-1 + (k-1)(k-2)/2, which differ for k >= 1; k = 0 gives σ = 1. ∎

Checks: r = 0: only A = 0, sum 1 = 2^0 N(m-1,n-1,0). m = n, r = n-1 gives 2^{n-1}|GL_{n-1}| = -S_n. m = 1, n = 2, k = 1: rank-1 row vectors 10, 01, 11 have signed sum -1-1+1 = -1; formula 2·N(0,1,1) - 1·N(0,1,0) = 0 - 1 = -1.

## 3. Full real degree

**Theorem 3.** For 0 <= r < min(m,n), deg RANK_{<=r} = mn, and deg RANK_{=k} = mn for 0 <= k <= min(m,n). In particular deg SING_n = deg INV_n = n^2.

*Proof.* The signed counts in Theorem 2 are nonzero (2^r N(m-1,n-1,r) > 0 because r <= min(m-1,n-1)); apply the full-degree criterion. ∎

## 4. Sensitivity of RANK_{<=r} at 1-inputs; evasiveness

Lemma (rank-one update). rank(A + uv^T) = rank A + 1 iff u notin col(A) and v notin row(A). (If u in col A then col(A+uv^T) ⊆ col A; symmetrically for v; if both fail, extend bases and compute in the normal form.)

**Theorem 4.** For 0 <= r < min(m,n), s_1(RANK_{<=r}) = mn. Hence s = bs = C = D = deg = mn, s_1 = bs_1 = C_1 = mn, and RANK_{<=r} is evasive. In particular SING_n is evasive with s_1 = n^2.

*Proof.* Choose an r-dimensional subspace U of the even-weight hyperplane of F_2^m and an r-dimensional subspace V of the even-weight hyperplane of F_2^n (possible since r <= min(m,n)-1), and A of rank r with col A = U, row A = V. No e_i lies in U and no e_j lies in V, so by the lemma every flip A + E_ij has rank r+1: all mn bits are sensitive. The rest follows from s <= bs <= C <= D <= N and Theorem 3. ∎

For SING_n an explicit witness is A = I + P with P the cyclic shift: (I+P)x = 0 iff x is constant, so rank n-1 with left and right kernel spanned by 1, and adj(A) = 1·1^T, so det(A + E_ij) = adj(A)_{ji} = 1 for all i,j. n = 2: A = J, every flip gives an invertible matrix.

## 5. Sensitivity of SING_n at invertible inputs

**Theorem 5.** If A is invertible and B = A^{-1}, then flipping (i,j) makes A singular iff B_{ji} = 1. Hence s_0(SING_n) = max{|B| : B invertible} = n^2 - n + 1.

*Proof.* det(A + E_ij) = det A + adj(A)_{ji} = 1 + B_{ji}. For the maximum: two all-ones rows are equal, so at most one row of an invertible matrix is all ones and the weight is <= n^2 - (n-1). The rows 1, 1+e_2, ..., 1+e_n span e_2, ..., e_n and 1, so this matrix is invertible with weight n^2-n+1. ∎

Checks: n = 1: 1. n = 2: 3 (A = [[1,1],[1,0]], A^{-1} = [[0,1],[1,1]]). n = 3: 7.

## 6. Certificates of invertibility

**Lemma 6 (free sets).** Let A be invertible, B = A^{-1}, and F a set of positions. Every matrix agreeing with A off F is invertible iff for every partial matching M ⊆ F (positions with distinct rows and distinct columns), with row set R and column set T, det B[T,R] = 0.

*Proof.* For X supported on F, det(A+X) = det(I + BX). Using det(I + M) = Σ_T det M[T,T] and Cauchy–Binet, det(I + BX) = Σ_{M} x^M det B[T(M), R(M)], summing over partial matchings M ⊆ F (signs vanish in characteristic 2). Distinct M give distinct multilinear monomials, so this function is identically 1 iff every coefficient with M nonempty is 0. ∎

**Theorem 6.** C_0(SING_n) = n^2 - 1 for n >= 2, and C_0(SING_1) = 1.

*Proof.* Upper bound: an invertible B with n >= 2 has a zero entry B_{ji} = 0, and the single position (i,j) is free by Lemma 6, so the other n^2 - 1 entries certify. Lower bound: let B' = J + diag(1,...,1,0) (the matrix of Theorem 5, symmetric, invertible) and A = B'^{-1}. The zeros of B^T = B' are exactly (k,k), k < n. A free set must consist of such positions, and two of them (k,k),(l,l) form a matching with minor det [[0,1],[1,0]] = 1. So every free set has size <= 1, and every certificate has size >= n^2 - 1. ∎

Checks: n = 2: 3 (for A = I: fix (1,1), (2,2) = 1 and (2,1) = 0; triangular). Compare s_0 = n^2 - n + 1: equal for n <= 2, strictly smaller for n >= 3.

## 7. Block sensitivity of SING_n at invertible inputs

**Theorem 7.** bs_0(SING_n) = n^2 - floor(n/2).

*Proof.* Upper bound: at invertible A with w = |A^{-1}|, a block either contains a sensitive single position (at most w disjoint such blocks) or consists only of insensitive positions and then has size >= 2. So bs <= w + floor((n^2 - w)/2) = floor((n^2 + w)/2) <= floor((2n^2 - n + 1)/2) = n^2 - ceil((n-1)/2) = n^2 - floor(n/2).
Lower bound: take A from Theorem 6. Its n^2 - n + 1 sensitive singletons are blocks; pair the n - 1 insensitive positions (k,k), k < n, into floor((n-1)/2) pairs; flipping a pair {(k,k),(l,l)} gives det(I + BX) = 1 + 0 + 0 + det[[0,1],[1,0]] = 0. Total n^2 - n + 1 + floor((n-1)/2) = n^2 - floor(n/2). ∎

Checks: n = 1: 1; n = 2: 3 (= C_0); n = 3: 8 (= C_0); n = 4: 14 < C_0 = 15.

Summary for SING_n (n >= 2): N = D = deg = s = s_1 = bs = bs_1 = C = C_1 = n^2; s_0 = n^2 - n + 1; bs_0 = n^2 - floor(n/2); C_0 = n^2 - 1; deg_2 = n (det is a multilinear F_2 polynomial of degree n). For INV_n swap the indices 0 and 1.

## 8. Zero-side measures of RANK_{<=r}

**Theorem 8.** For 0 <= r < min(m,n), with ρ = r + 1: s_0 = ρ^2 - ρ + 1, bs_0 = ρ^2 - floor(ρ/2), C_0 = ρ^2 - 1 if r >= 1 and C_0 = 1 if r = 0.

*Proof.* A 0-input with a sensitive set of flips has rank exactly ρ (one flip changes rank by at most one; for blocks the reduction below suffices). Let A have rank >= ρ and fix a ρ x ρ invertible submatrix Bm on rows I, columns J. Any flip or block whose result has rank <= r must make the I x J minor singular, so its restriction to I x J is nonempty and is a sensitive position/block of SING_ρ at Bm; disjoint blocks have disjoint restrictions. Hence s_0 <= s_0(SING_ρ), bs_0 <= bs_0(SING_ρ). Also a certificate of invertibility for Bm (all other entries left free) certifies rank >= ρ, so C_0 <= C_0(SING_ρ).
Lower bounds: A = [[Bm, 0],[0, 0]] with Bm the extremal matrix of Theorems 5-7. Flips and blocks inside the block act as for SING_ρ. For certificates: if a set S of positions has S ∩ (I x J) not a certificate for Bm, set the free block entries to make the block singular and all other free entries to 0; the result has rank <= r. So C_0 >= C_0(SING_ρ). Insert the values from Theorems 5-7 (C_0(SING_1) = 1). ∎

## 9. F_2-degree of RANK_{<=r}

**Lemma 9.** Over F_2 (as functions), [rank A <= r] = Σ_K [K^T A = 0], summed over all (m-r)-dimensional subspaces K of F_2^m.

*Proof.* The number of such K inside (col A)^⊥, of dimension m - rank A, is the Gaussian binomial [m - rank A choose m - r]_2, which is 0 if rank A > r and odd otherwise (a Gaussian binomial is a polynomial in q with constant term 1). ∎

**Theorem 9.** (a) The F_2 coefficient of the monomial x_S (S a set of positions, S_j = the rows of S in column j) equals the parity of the number of r-dimensional V ⊆ F_2^m with V ∩ F_2^{S_j} = 0 for all j; equivalently, with U_j = [m] \ S_j, the number of V whose Plücker coordinates p_{U_j}(V) are all nonzero. (b) deg_2 RANK_{<=r} <= min(n(m-r), m(n-r)). (c) Equality holds when r = 0, when r = 1, when r = min(m,n) - 1, and for every r when min(m,n) is a power of 2.

*Proof.* (a) Each [K^T A = 0] is the indicator of the subspace L of matrices with columns in V = K^⊥; the Möbius coefficient of a subspace indicator at S is |L ∩ F_2^S| mod 2 = [L ∩ F_2^S = 0], and L ∩ F_2^S = ⊕_j (V ∩ F_2^{S_j}). V ∩ F_2^{S_j} = 0 iff projection to the coordinates U_j is injective iff the minor p_{U_j} is nonzero. (b) A nonzero coefficient needs |S_j| <= m - r for every column; apply the same to the transpose. (c) Let m <= n. r = 0: S = everything, count 1. r = 1: take U_j = {j} for j <= m (repeat for j > m): the only line with all coordinates nonzero is <1>, count 1. r = m-1: U_j = [m]\{j}: the only hyperplane avoiding every e_j is the even-weight one, count 1. m = 2^a, any r: take U_j = the m cyclic shifts of {0,...,r-1}. The cyclic group of order 2^a acts on the counted set; orbits have even size except fixed points. Invariant subspaces of F_2[x]/(x^m - 1) = F_2[x]/((x+1)^m) are the ideals ((x+1)^k), one per dimension, so the only fixed V is the cyclic code generated by g = (x+1)^{m-r}. Any r cyclically consecutive positions are an information set of a cyclic code of dimension r (a codeword vanishing on them is, after a shift, a multiple of g of degree < deg g, hence 0), so this V is counted: count odd. In each case |S| = n(m - r). ∎

Checks: SING_n: n(n-(n-1)) = n. 2 x n, r = 1: [rank <= 1] = [a=0] + [b=0] + [a=b] mod 2 (rows a,b), degree n. 3 x 3, r = 1: S = off-diagonal: 13 matrices of rank <= 1 with zero diagonal (odd), degree 6.

Missing step: the lower bound n(m-r) for 2 <= r <= m-2 when m is not a power of 2 (first case m = 5, r = 2).

## 10. Symmetric singularity

**Theorem 10.** s_0(SYMSING_n) = N = n(n+1)/2. Hence s = bs = C = D = N and SYMSING_n is evasive. deg_2 SYMSING_n = n.

*Proof.* At A = I, flipping a diagonal input makes a zero row; flipping the input (i,j), i < j, makes rows i and j both equal to e_i + e_j. So every input bit is sensitive. For deg_2: det of a symmetric matrix as an F_2 polynomial in the upper-triangle variables is Σ_σ Π a_{iσ(i)}; σ and σ^{-1} give the same monomial, so only involutions survive, and different involutions give different multilinear monomials (fixed points give a_ii, 2-cycles give a_ij). The identity gives degree n, the maximum. ∎

General fact used below: for symmetric invertible A and B = A^{-1}, flipping the input (i,j), i < j, gives det = 1 + B_ij + B_ii B_jj, and flipping (i,i) gives det = 1 + B_ii (by det(I + B[e_i e_j][e_j e_i]^T) = det(I_2 + ...)).

## 11. Real degree of symmetric singularity: the signed count of invertible symmetric matrices

Notation. Sym_n is the set of symmetric n x n matrices over F_2 and GS_n its invertible members. For A in Sym_n let d(A) be its diagonal (a vector), e(A) the number of ones strictly above the diagonal and w(A) = e(A) + |d(A)| the number of ones among the input bits. Two standard facts: x^T A x = <d(A), x> for every x, and 1^T A 1 = |d(A)| mod 2.

For invertible A put u(A) = A^{-1} d(A) and τ(A) = <d(A), u(A)> = d^T A^{-1} d. Then u(A) = diag(A^{-1}): with B = A^{-1}, x^T B x = <diag B, x>, and substituting x = Ay gives <d(A), y> = y^T A y = <A diag B, y> for all y, so A diag B = d(A).

Define four signed sums over GS_n, each equal to 1 for n = 0:

F(n) = Σ (-1)^{w(A)},  E(n) = Σ (-1)^{e(A)},  K(n) = Σ (-1)^{w(A) + τ(A)},  H(n) = Σ (-1)^{e(A) + τ(A)}.

F(n) is the signed count of INV for symmetric input, so deg SYMSING_n = N iff F(n) != 0.

**Theorem 11.** For n >= 2,

F(n) = 2^{n-1} H(n-2),  H(n) = -2^{n-1} K(n-2),  K(n) = 2^{n-1} E(n-2),  E(n) = -2^{n-1} F(n-2).

Consequently F(n) = 2^{4n-16} F(n-8) for n >= 8, and

**F(n) = ε_n 2^{floor(n^2/4)}, with ε_n = +1 if n ≡ 0 or 2 (mod 8) and ε_n = -1 otherwise.**

In particular F(n) != 0, so **deg SYMSING_n = n(n+1)/2 for every n**.

*Proof.* Write A in Sym_n as a bordered matrix A = [[A', b],[b^T, c]] with A' in Sym_{n-1}, b in F_2^{n-1}, c in F_2, and write d' = d(A').

**Lemma A (bordering).**
(i) If A' is invertible, with u' = u(A'), then A is invertible iff c = 1 + <u', b>, and in that case τ(A) = τ(A') + 1.
(ii) If A' is singular, then A is invertible iff A' has a one-dimensional kernel <k> and <k, b> = 1 (c is arbitrary). In that case τ(A) = <d', v> for any v with A'v = d'; such v exists, the value does not depend on its choice, and so τ(A) depends only on A'.

*Proof of Lemma A.* (i) The Schur complement is s = c + b^T A'^{-1} b = c + <u', b>, and A is invertible iff s = 1. For s = 1 the inverse is [[A'^{-1} + A'^{-1} b b^T A'^{-1}, A'^{-1} b],[b^T A'^{-1}, 1]], so with d(A) = (d', c): τ(A) = d'^T A'^{-1} d' + <b, A'^{-1} d'>^2 + c = τ(A') + <u', b> + c = τ(A') + s.
(ii) If the kernel of A' has dimension at least 2, then rank A <= rank A' + 2 <= n - 1. Let the kernel be <k>. If <k, b> = 0, then (k, 0) is a kernel vector of A. If <k, b> = 1 and A(x, t) = 0, then A'x + tb = 0; pairing with k gives t = 0, so x is 0 or k, and the last row gives <b, x> = 0, so x = 0. For τ: solve A(v, t) = (d', c). Pairing the first block A'v + tb = d' with k gives t = <k, d'> = k^T A' k = 0. Hence A'v = d' and τ(A) = <d', v> + ct = <d', v>. Two solutions v differ by k and <d', k> = 0. ∎

**Lemma B (Laplacian parametrization).** For M in Sym_m let L(M) = [[M, M1],[1^T M, 1^T M 1]] in Sym_{m+1}. Then M -> L(M) is a bijection from Sym_m onto {A' in Sym_{m+1} : A'1 = 0}; the kernel of L(M) is exactly <1> iff M is invertible; e(L(M)) ≡ w(M) (mod 2); and for M invertible, v = (u(M), 0) solves L(M) v = d(L(M)), with <d(L(M)), v> = τ(M).

*Proof.* A symmetric matrix with zero row sums is determined by its leading m x m block. If M is invertible, L(M) has rank at least m and kills 1; if Mx = 0 with x != 0, then (x, 0) is a kernel vector outside <1>. e(L(M)) = e(M) + |M1| and |M1| ≡ 1^T M 1 ≡ |d(M)|. Finally M u(M) = d(M), and the last coordinate is 1^T M u(M) = <d(M), 1> = 1^T M 1. ∎

**Lemma C (inverse with all-ones diagonal).** For k >= 1 let GS_k^1 = {A in GS_k : u(A) = 1}; equivalently A1 = d(A), i.e. the off-diagonal part of A has even row sums. Deleting the last row and column is a bijection from GS_k^1 onto GS_{k-1}, and if A goes to A'' then e(A) ≡ e(A'') and w(A) ≡ e(A'') + 1 + τ(A'') (mod 2). Hence

Σ_{A in GS_k^1} (-1)^{w(A)} = -H(k-1),  Σ_{A in GS_k^1} (-1)^{e(A)} = E(k-1).

*Proof.* The matrices with A1 = d(A) are exactly A = [[A'', h],[h^T, t]] with A'' in Sym_{k-1} and t arbitrary and h = A''1 + d(A'') forced; the last row condition |h| ≡ 0 holds automatically because 1^T A'' 1 ≡ |d(A'')|. If A'' is invertible, Lemma A(i) says A is invertible for exactly one t, namely t = 1 + <u'', h> = 1 + <A'' u'', 1> + <u'', d''> = 1 + |d''| + τ(A''). If A'' has kernel <k>, then <k, h> = <A''k, 1> + <k, d''> = 0 + k^T A'' k = 0, so by Lemma A(ii) A is never invertible. This gives the bijection. Since |h| is even, e(A) ≡ e(A''); and |d(A)| = |d''| + t ≡ 1 + τ(A''). ∎

**The four recursions.** Sum over (A', b, c) using Lemma A.

- F(n), sign (-1)^{w(A') + |b| + c}. Singular A' contribute 0 because c is free. For invertible A' the sum over b is Σ_b (-1)^{w(A') + |b| + 1 + <u', b>} = -(-1)^{w(A')} 2^{n-1} [u' = 1]. So F(n) = -2^{n-1} Σ_{GS_{n-1}^1} (-1)^{w} = 2^{n-1} H(n-2) by Lemma C.
- K(n), sign (-1)^{w(A') + |b| + c + τ(A)}. Singular A' contribute 0 because c is free and τ(A) does not depend on c. For invertible A' the exponent is w(A') + τ(A') + |b| + <u', b> (mod 2), and the sum over b is (-1)^{w(A') + τ(A')} 2^{n-1} [u' = 1]. When u' = 1, τ(A') = |d'|, so the sign is (-1)^{e(A')}. So K(n) = 2^{n-1} Σ_{GS_{n-1}^1} (-1)^{e} = 2^{n-1} E(n-2).
- E(n), sign (-1)^{e(A') + |b|}. Invertible A' contribute 0 because Σ_b (-1)^{|b|} = 0 (c is determined by b). For A' with kernel <k>, Σ_c Σ_{b : <k,b> = 1} (-1)^{|b|} = -2^{n-1} [k = 1]. By Lemma B, E(n) = -2^{n-1} Σ_{M in GS_{n-2}} (-1)^{w(M)} = -2^{n-1} F(n-2).
- H(n), sign (-1)^{e(A') + |b| + τ(A)}. Invertible A' contribute 0 as for E(n), because τ(A) = τ(A') + 1 does not depend on b. For singular A' the sign is (-1)^{e(A') + τ(A)} with τ(A) depending only on A', and the same sum over (b, c) gives -2^{n-1} [k = 1]. By Lemma B, H(n) = -2^{n-1} Σ_{M in GS_{n-2}} (-1)^{w(M) + τ(M)} = -2^{n-1} K(n-2).

**Solving.** For n = 1 the only matrix is [1], with w = 1, e = 0, τ = 1: F(1) = -1, E(1) = 1, K(1) = 1, H(1) = -1. The recursions give F(2) = 2H(0) = 2, F(3) = 4H(1) = -4, F(4) = 8H(2) = 8·(-2K(0)) = -16, F(5) = 16H(3) = 16·(-4K(1)) = -64, F(6) = 32H(4) = 32·(-8K(2)) = 32·(-8·2E(0)) = -512, F(7) = 64H(5) = 64·(-16K(3)) = 64·(-16·4E(1)) = -4096. Composing the four recursions, F(n) = 2^{n-1}·(-2^{n-3})·2^{n-5}·(-2^{n-7}) F(n-8) = 2^{4n-16} F(n-8). Since floor(n^2/4) - floor((n-8)^2/4) = 4n - 16, the closed form follows by induction from the eight values F(0), ..., F(7) = 1, -1, 2, -4, -16, -64, -512, -4096. ∎

Checks by hand. n = 2: the invertible symmetric matrices are I (w = 2), the swap matrix (w = 1), and the two matrices with exactly one diagonal one and off-diagonal one (w = 2 each); F(2) = 1 - 1 + 1 + 1 = 2. E(2) = 1 - 1 - 1 - 1 = -2 = -2F(0).

Remark. The same recursions give the other three sums in closed form; all four have absolute value 2^{floor(n^2/4)} and signs of period 8 in n.

## 12. Alternating singularity: graphs with an odd number of perfect matchings

**Theorem 12.** Let n be even and U(n) = Σ (-1)^{|E(G)|} over graphs G on n labelled vertices with an odd number of perfect matchings. Then U(n) = (-1)^{n/2} 2^{(n/2)(n/2 - 1)}. Consequently deg ALTSING_n = N. Also deg_2 ALTSING_n = n/2, s_0 = N (so s = bs = C = D = N, evasive), and s_1 = floor(n^2/3).

*Proof.* Over F_2, Pf(A) = number of perfect matchings mod 2, and Pf is multilinear with ∂Pf/∂a_uv = Pf(A - u - v). Let T(n) = Σ_A (-1)^{|A| + Pf A}; then U(n) = -T(n)/2 for n >= 2. Expanding along vertex n, Pf A = Σ_j a_{jn} p_j with p_j = Pf(A' - j), A' the induced (n-1)-vertex part; summing over the last column gives T(n) = 2^{n-1} Σ_{A': p(A') = 1}(-1)^{|A'|}. For odd order, A'p = 0, and p != 0 iff rank A' = n-2, in which case p spans the kernel; so p = 1 iff A'1 = 0 (all degrees even) and Pf(A' - (n-1)) = 1. Deleting vertex n-1 is a bijection from such A' onto graphs A'' on n-2 vertices with Pf A'' = 1 (the deleted column is the degree-parity vector of A''), and |A'| ≡ |A''| because the number of odd-degree vertices is even. So T(n) = 2^{n-1} U(n-2) and U(n) = -2^{n-2} U(n-2), U(0) = 1.
deg_2: Pf is the sum of the (n-1)!! matching monomials, all of degree n/2. s_0: at K_n ((n-1)!! odd perfect matchings), flipping uv changes the count parity by (n-3)!!, odd. s_1: at singular A only rank n-2 can be sensitive; the Pfaffian adjugate P (P_uv = Pf(A-u-v)) satisfies AP = 0 and is alternating, so P = k1 ∧ k2 for a basis of the 2-dimensional kernel. Label each vertex u by (k1_u, k2_u) in F_2^2; P_uv = 1 iff the labels are distinct and nonzero. With a, b, c vertices on the three nonzero labels the count is ab + bc + ca <= floor(n^2/3) (balanced), and every 2-dimensional K is the radical of some alternating form of rank n-2. ∎

Checks: n = 2: U = -1 (one edge). n = 4: U = 4; directly, Σ(-1)^{|x| + Pf} = Π over the three disjoint variable pairs of (1-1-1-1) = -8, U = 4. s_1(ALTSING_4) = 5.

## 13. Perfect matching versus determinant on the same bits

**Theorem 13.** For PM_n: s_1 = bs_1 = C_1 = n; s_0 = bs_0 = C_0 = floor((n+1)^2/4); hence s = bs = C = max(n, floor((n+1)^2/4)). deg_2 PM_n = n^2.

*Proof.* PM is monotone. At a 1-input only deletions matter, and a sensitive edge lies in every perfect matching, so s_1 <= n, with equality at A = I; C_1 <= n (a perfect matching); at A = J the n rows are disjoint blocks, so bs_1 = n. By Frobenius–König (known), A has no perfect matching iff it contains an r x s zero submatrix with r + s = n + 1; such a rectangle is a 0-certificate of size rs <= floor((n+1)^2/4). Let k = ceil((n+1)/2) and let A have zeros exactly on rows 1..k times columns 1..n+1-k. Adding any (i,j) in the rectangle creates a perfect matching (i -> j; the other k-1 rectangle rows -> the k-1 columns outside it; the remaining n-k rows -> the remaining n-k rectangle columns, all ones). So s_0 >= k(n+1-k) and s_0 = bs_0 = C_0. For deg_2: the F_2 and real Möbius coefficients agree mod 2, and the real coefficient of the full monomial is ±1 because K_{n,n} is matching-covered (known: Beniamini–Nisan; this also gives deg PM_n = n^2, and D = n^2 is known from Yao's theorem on monotone bipartite properties). Direct check n = 2: subsets of {a,b,c,d} containing {a,d} or {b,c}: 4 + 4 - 1 = 7, odd. ∎

| measure | INV_n = [odd number of perfect matchings] | PM_n = [at least one perfect matching] |
|---|---|---|
| D, deg | n^2 | n^2 (known) |
| deg_2 | n | n^2 |
| s_1 / bs_1 / C_1 | n^2-n+1 / n^2-floor(n/2) / n^2-1 | n / n / n |
| s_0 / bs_0 / C_0 | n^2 / n^2 / n^2 | floor((n+1)^2/4) three times |
| s | n^2 | floor((n+1)^2/4) (n >= 2) |

## 14. Permutation matrices

**Theorem 14.** PERM_n: s_1 = bs_1 = C_1 = D = deg = N = n^2; s_0 = 1; bs_0 = C_0 = n for n >= 2.

*Proof.* Every flip of a permutation matrix changes its weight, so s_1 = N. Signed count (-1)^n n! != 0 gives deg = N. A 0-input next to a permutation matrix is P ± E_ij, and in both cases the forced row and column show the neighbouring permutation is unique: s_0 = 1. C_0 <= n: a row or column with two ones gives a size-2 certificate; otherwise some row is zero, a size-n certificate. bs_0 >= n at A = 0: the n cyclic shift permutation matrices have disjoint supports. ∎

## 15. A^2 = 0

**Theorem 15.** For n >= 2, s_1(SQZERO_n) = N, so SQZERO_n is evasive; deg SQZERO_2 = 3.

*Proof.* If A^2 = 0: diagonal flips are always sensitive (entry (i,i) of (A+E_ii)^2 is 1). For i != j, (A+E_ij)^2 = (Ae_i)e_j^T + e_i(e_j^T A); if both terms are nonzero they are equal rank-one matrices only if Ae_i = e_i, impossible for nilpotent A. So (i,j) is insensitive iff column i and row j of A are zero. A = (e_1+e_2)1^T satisfies A^2 = 0 and has no zero column, so every bit is sensitive. For n = 2 the 1-inputs are 0, E_12, E_21, J; the coefficient of x_11 x_12 x_21 is -f(0) + f(E_12) + f(E_21) = 1, and the signed count is 1 - 1 - 1 + 1 = 0, so deg = 3. ∎

So SQZERO_2 is evasive without full degree.

## 16. Solvability of Ax = b

**Theorem 16.** The signed count of SOLV_{m,n} is Σ_{A: every column of even weight} 2^{rank A} > 0. Hence deg = D = mn + m for all m, n >= 1. If m <= n then s_0 = N.

*Proof.* Σ_A (-1)^{|A|} Σ_{b in col A}(-1)^{|b|}; the inner sum is |col A| if col A lies in the even hyperplane and 0 otherwise; that condition means every column is even, which forces |A| even. For s_0 (m <= n): take A of rank m-1 with col A = even hyperplane of F_2^m and row A inside the even hyperplane of F_2^n, and b of odd weight. Every b-flip makes b even, hence solvable; every A-flip raises the rank to m (rank-one lemma), hence solvable. ∎

Checks: m = n = 1: 1-inputs (0,0),(1,0),(1,1), signed count 1 - 1 + 1 = 1 = Σ_{A=0} 2^0. m = 2, n = 1: signed count 3. "v is in the row space of A", with (A, v) as input, is SOLV for A^T and has the same measures.

---

## Open questions

1. deg_2 RANK_{<=r} = max(m,n)(min(m,n) - r) for all r? First case not covered by the proof: 5 x 5, r = 2 (exhaustive enumeration gives 15 there and 10 for r = 3, as conjectured). Equivalently: is there a family of r-subsets of [m] for which the number of r-dimensional subspaces of F_2^m with all those Plücker coordinates nonzero is odd?
2. Exact s_1, bs_1, C_1 of SYMSING_n; exact bs_1, C_1 of ALTSING_n (between floor(n^2/3) and n(n-1)/2). Enumeration gives s_1(SYMSING_n) = 3, 5, 8, 12 for n = 2, 3, 4, 5, which fits N - n + 2.
3. deg and deg_2 of SQZERO_n, and every measure of nilpotence, idempotence and A^2 = I.
4. s_1 of SOLV_{m,n} and s_0 for m > n.
