# Spectral and Structural Calculus of the Monsky 2-Selmer Tournament Operator Over F_4: Paley All-or-Nothing Dichotomy, Strong-Component Block-Diagonalization, Full Even-Spectrum Realizability, and Lexicographic Composition Laws

## Proofs

Throughout, for any $k$-vertex tournament $T \in M_k(\mathbb{F}_2)$ ($T_{ii} = 0$, $T + T^T = J_k - I_k$) with $D := \mathrm{diag}(T\mathbf{1})$ and $A := T + D$:
- $A\mathbf{1} = T\mathbf{1} + D\mathbf{1} = \mathbf{0}$ over $\mathbb{F}_2$, hence $A J_{k, \ell} = 0$ and $M(T)\mathbf{1} = \mathbf{1}$;
- $(\mathbf{1}^T A)_j = \mathrm{in}_T(j) + \mathrm{out}_T(j) = k - 1 \pmod 2$, hence $\mathbf{1}^T A = (k - 1)\mathbf{1}^T$ and $J_{\ell, k} A = (k - 1) J_{\ell, k}$.

---

## 1. Proof of Theorem 1 and Theorem 2

### Proof of Theorem 1

For $E_n : y^2 = x(x - n)(x + n)$ ($n = p_1 \cdots p_k$, all $p_i \equiv 3 \pmod 8$), the full $2$-descent Kummer embedding $\delta_2 : E_n(\mathbb{Q}) / 2 E_n(\mathbb{Q}) \hookrightarrow \mathbb{Q}(S, 2) \times \mathbb{Q}(S, 2)$ ($S = \{\infty, 2, p_1, \dots, p_k\}$), $(x, y) \mapsto (x - n, x + n) \bmod (\mathbb{Q}^\times)^2$, maps the four $2$-torsion points to
$$\delta_2(\mathcal{O}) = (1, 1), \quad \delta_2(0, 0) = (-n, n), \quad \delta_2(n, 0) = (2, 2n), \quad \delta_2(-n, 0) = (-2n, 2)$$
(since $x - n \equiv x(x + n)$ at $x = n$ gives $2n^2 \equiv 2$, and $x + n \equiv x(x - n)$ at $x = -n$ gives $2n^2 \equiv 2$).

1. **Place $v = \infty$:** Over $\mathbb{R}$, $x(x - n)(x + n) \ge 0$ forces $x + n > 0$ on both real components ($x > n$ and $-n < x < 0$), so $b_2 > 0$. Modding out by $E_n(\mathbb{Q})[2] = \langle (-n, n), (2, 2n) \rangle$ (which flips the sign and $2$-adic valuation parity of $b_1$), every coset in $S^{(2)}(E_n/\mathbb{Q}) / E_n(\mathbb{Q})[2]$ has a unique representative $(b_1, b_2)$ with $b_1 > 0$ odd ($b_1 \mid n$) and $b_2 > 0$ ($b_2 \mid 2n$).
2. **Place $v = 2$:** $|E_n(\mathbb{Q}_2) / 2 E_n(\mathbb{Q}_2)| = 2 |E_n(\mathbb{Q}_2)[2]| = 8$. Evaluating at $x = 1/4$ gives $x(x^2 - n^2) = 4^{-3}(1 - 16 n^2) \in (\mathbb{Q}_2^\times)^2$ and $x \pm n \equiv 5 \pmod 8$ (as $n$ is odd), so $\delta_{2, 2}(E_n(\mathbb{Q}_2)/2E_n(\mathbb{Q}_2)) = E_n(\mathbb{Q})[2] \cdot \{(1, 1), (5, 5)\}$. Hence our normalized representative satisfies $2 \nmid b_2$ (so $b_1 = \prod_{i \in I} p_i$, $b_2 = \prod_{j \in J} p_j$ with indicator vectors $x, y \in \mathbb{F}_2^k$) and $(b_1, b_2) \equiv (1, 1)$ or $(5, 5) \pmod 8$. Because $3^r \bmod 8 \in \{1, 3\}$ is never $5$, this forces $b_1 \equiv b_2 \equiv 1 \pmod 8$, i.e., $\mathbf{1}^T x = \mathbf{1}^T y = 0$ in $\mathbb{F}_2$.
3. **Places $v = p_i$ ($1 \le i \le k$):** Since $p_i$ is odd, $|E_n(\mathbb{Q}_{p_i}) / 2 E_n(\mathbb{Q}_{p_i})| = |E_n(\mathbb{Q}_{p_i})[2]| = 4$, so the local Kummer image in $(\mathbb{Q}_{p_i}^\times / (\mathbb{Q}_{p_i}^\times)^2)^2 \cong \mathbb{F}_2^4$ is the $2$-dimensional subspace spanned by $\delta_{2, p_i}(-n, n)$ and $\delta_{2, p_i}(2, 2n)$. In coordinates $(v_1, \lambda_1, v_2, \lambda_2) = (x_i, (Tx)_i, y_i, (Ty)_i)$ (with $d_i := \sum_{j \neq i} T_{ij} \in \mathbb{F}_2$ and $\left(\frac{-1}{p_i}\right) = \left(\frac{2}{p_i}\right) = -1$),
   $$\delta_{2, p_i}(-n, n) = (1,\, 1 + d_i,\, 1,\, d_i), \qquad \delta_{2, p_i}(2, 2n) = (0,\, 1,\, 1,\, 1 + d_i).$$
   Membership in their span is $(v_1, \lambda_1, v_2, \lambda_2) = v_1(1, 1 + d_i, 1, d_i) + (v_1 + v_2)(0, 1, 1, 1 + d_i)$, which is equivalent to
   $$(Tx)_i = d_i x_i + y_i \iff (Ax)_i + y_i = 0, \qquad (Ty)_i = x_i + (1 + d_i) y_i \iff x_i + ((A + I_k) y)_i = 0.$$
   Eliminating $y = Ax$ yields $(A^2 + A + I_k) x = \mathbf{0}$ in $\mathbb{F}_2^k$.
4. **Automatic redundancy of $\mathbf{1}^T x = \mathbf{1}^T y = 0$:** Since $\mathbf{1}^T A = (k - 1)\mathbf{1}^T$, if $k$ is odd then $\mathbf{1}^T A = \mathbf{0} \implies \mathbf{1}^T y = 0$ and $\mathbf{1}^T (A^2 + A + I_k) x = \mathbf{1}^T x = 0$; if $k$ is even then $\mathbf{1}^T A = \mathbf{1}^T \implies \mathbf{1}^T (A^2 + A + I_k) x = 3\mathbf{1}^T x = \mathbf{1}^T x = 0$ and $\mathbf{1}^T y = \mathbf{1}^T A x = \mathbf{1}^T x = 0$.

Thus $S^{(2)}(E_n/\mathbb{Q}) / E_n(\mathbb{Q})[2] \cong \ker(A^2 + A + I_k)$. Because $t^2 + t + 1$ is irreducible over $\mathbb{F}_2$, $A$ makes $\ker(A^2 + A + I_k)$ an $\mathbb{F}_4$-vector space, proving that $s_2(E_n/\mathbb{Q}) = 2\dim_{\mathbb{F}_4}\ker M(T_n)$ is always even. $\square$

### Proof of Theorem 2

For the transitive tournament $T_k$ ($T_{ij} = 1 \iff i < j$), $A = T_k + \mathrm{diag}(T_k\mathbf{1})$ is upper triangular over $\mathbb{F}_2$, so $M(T_k) = A^2 + A + I_k$ is upper triangular with $(i, i)$ diagonal entries $a_{ii}^2 + a_{ii} + 1 = 1$ in $\mathbb{F}_2$. Thus $M(T_k)$ is unit upper triangular, $\det_{\mathbb{F}_2} M(T_k) = 1$, and $s_2(E_n/\mathbb{Q}) = 0$, forcing $\mathrm{rank}\,E_n(\mathbb{Q}) = 0$, $\Sha(E_n/\mathbb{Q})[2^\infty] = 0$, and $n$ non-congruent. Infinitude for every $k \ge 1$ follows inductively by Dirichlet's theorem and the Chinese Remainder Theorem (imposing $p_j \equiv 3 \pmod 8$ and $(\frac{p_i}{p_j}) = +1$ for $1 \le i < j$). $\square$

---

## 2. Proof of Theorems 3, 4, and 5

### Proof of Theorem 3

**Upper bound:** Since $M(T)\mathbf{1} = \mathbf{1} \neq \mathbf{0}$, $\operatorname{rank}_{\mathbb{F}_2} M(T) \ge 1$, so $s_2(T) \le k - 1$. Since $s_2(T)$ is even (Theorem 1(3)), $s_2(T) \le 2\lfloor(k - 1)/2\rfloor$.

**Attainment:** We use two recursive constructions:
- *Source extension:* For $\widehat{T} = \begin{pmatrix} 0 & \mathbf{1}^T \\ \mathbf{0} & T \end{pmatrix}$ of size $k$, $\widehat{A} = \begin{pmatrix} a_0 & \mathbf{1}^T \\ \mathbf{0} & A \end{pmatrix}$ ($a_0 = (k-1)\bmod 2$), so $M(\widehat{T}) = \begin{pmatrix} 1 & * \\ \mathbf{0} & M(T) \end{pmatrix}$ and $s_2(\widehat{T}) = s_2(T)$ (also immediate from Theorem 6(1) below!).
- *2-vertex cycle extension:* Given an odd-size tournament $T_W$ ($|W| = 2m - 1$) with $M(T_W) = J_{2m - 1}$, define $T_{2m + 1} := \begin{pmatrix} 0 & 1 & \mathbf{0}^T \\ 0 & 0 & \mathbf{1}^T \\ \mathbf{1} & \mathbf{0} & T_W \end{pmatrix}$. Then $A = \begin{pmatrix} 1 & 1 & \mathbf{0}^T \\ 0 & 1 & \mathbf{1}^T \\ \mathbf{1} & \mathbf{0} & A_W + I_{2m-1} \end{pmatrix}$. Using $\mathbf{1}^T\mathbf{1} = 1$, $A_W\mathbf{1} = \mathbf{0}$, and $\mathbf{1}^T A_W = \mathbf{0}$ (since $2m - 1$ is odd),
  $$A^2 = \begin{pmatrix} 1 & 0 & \mathbf{1}^T \\ 1 & 1 & \mathbf{0}^T \\ \mathbf{0} & \mathbf{1} & A_W^2 + I_{2m-1} \end{pmatrix} \implies M(T_{2m+1}) = A^2 + A + I_{2m+1} = \begin{pmatrix} 1 & 1 & \mathbf{1}^T \\ 1 & 1 & \mathbf{1}^T \\ \mathbf{1} & \mathbf{1} & M(T_W) \end{pmatrix} = J_{2m+1},$$
  giving $s_2(T_{2m+1}) = 2m$.

Starting from $M(T_1) = J_1$ ($s_2 = 0$), cycle extension attains $s_2(T_{2m+1}) = 2m$ for all odd $k = 2m + 1$, and source extension yields $s_2(\widehat{T}_{2m-1}) = 2m - 2$ for all even $k = 2m$. $\square$

### Proof of Theorem 4

Let $T \in M_q(\mathbb{Z})$ be the adjacency matrix of $P_q$ ($q \equiv 3 \pmod 4$). Because the affine group $\{x \mapsto a^2 x + b : a \in \mathbb{F}_q^\times, b \in \mathbb{F}_q\}$ acts transitively on directed edges and non-edges, $P_q$ is doubly regular: every vertex has out-degree $\frac{q - 1}{2}$, $(T^2)_{ii} = 0$, $(T^2)_{ij} = \frac{q - 3}{4}$ if $T_{ij} = 1$, and $(T^2)_{ij} = \frac{q + 1}{4}$ if $T_{ij} = 0$ ($i \neq j$). Using $T^T = J_q - I_q - T$ gives the exact $\mathbb{Z}$-identity
$$T^2 = \frac{q - 3}{4} T + \frac{q + 1}{4}(J_q - I_q - T) = \frac{q + 1}{4}(J_q - I_q) - T.$$
Since $\frac{q - 1}{2}$ is odd, $A = T + I_q$ over $\mathbb{F}_2$, so $M(P_q) = (T + I_q)^2 + (T + I_q) + I_q = T^2 + T + I_q$. Reducing modulo $2$:
- If $q \equiv 3 \pmod 8$, $\frac{q + 1}{4}$ is odd, so $T^2 = J_q + I_q + T \implies M(P_q) = J_q \implies s_2(P_q) = q - 1$.
- If $q \equiv 7 \pmod 8$, $\frac{q + 1}{4}$ is even, so $T^2 = T \implies M(P_q) = I_q \implies s_2(P_q) = 0$. $\square$

### Proof of Theorem 5

Since $k$ is odd, $\gcd(k, 2) = 1$, so $\mu_k(\overline{\mathbb{F}}_2)$ consists of $k$ distinct roots of unity, and the Vandermonde vectors $v_\zeta := (1, \zeta, \dots, \zeta^{k-1})^T$ form an eigenbasis of $\overline{\mathbb{F}}_2^k$ for every circulant matrix. Here $A v_\zeta = \hat{a}(\zeta) v_\zeta$, so $M(T) v_\zeta = (\hat{a}(\zeta)^2 + \hat{a}(\zeta) + 1) v_\zeta$. At $\zeta = 1$, $\hat{a}(1) = \frac{k-1}{2} + \frac{k-1}{2} = 0$ (not a root). Hence $s_2(T) = \dim_{\overline{\mathbb{F}}_2}\ker M(T) = |\{\zeta \in \mu_k(\overline{\mathbb{F}}_2) \setminus \{1\} : \hat{a}(\zeta) \in \mathbb{F}_4 \setminus \mathbb{F}_2\}|$. $\square$

---

## 3. Proof of Theorems 6, 7, and 8

### Proof of Theorem 6

**(1)** Let $\epsilon := k_2 \bmod 2 \in \mathbb{F}_2$. In $T = \begin{pmatrix} T_1 & J \\ 0 & T_2 \end{pmatrix}$ ($J = J_{k_1, k_2}$), $A = \begin{pmatrix} A_1 + \epsilon I_{k_1} & J \\ 0 & A_2 \end{pmatrix}$. Computing $M(T) = A^2 + A + I$ blockwise over $\mathbb{F}_2$:
- Top-left: $(A_1 + \epsilon I)^2 + (A_1 + \epsilon I) + I = M(T_1)$ (as $\epsilon^2 + \epsilon = 0$).
- Bottom-right: $M(T_2)$; bottom-left: $0$.
- Top-right: $(A_1 + \epsilon I) J + J A_2 + J = A_1 J + (1 + \epsilon) J + J A_2 = 0 + (1 + \epsilon) J + (1 + \epsilon) J = 0$ (since $A_1 J = 0$ and $J A_2 = (k_2 - 1) J = (1 + \epsilon) J$).

Thus $M(T_1 \Rightarrow T_2) = M(T_1) \oplus M(T_2)$ and $s_2(T_1 \Rightarrow T_2) = s_2(T_1) + s_2(T_2)$.

**(2)** Every tournament condenses to a transitive ordering $C_1 \Rightarrow \cdots \Rightarrow C_r$ of its strongly connected components; iterating (1) gives $M(T) \cong \bigoplus_{i=1}^r M(C_i)$ and $s_2(T) = \sum_{i=1}^r s_2(C_i)$.

**(3)** For $T^{\mathrm{op}} = T^T$, $A^{\mathrm{op}} = T^T + D + (k - 1) I_k = A^T + (k - 1) I_k$. Since $(k - 1)^2 + (k - 1) = 0$ in $\mathbb{F}_2$, $M(T^{\mathrm{op}}) = (A^T)^2 + A^T + I_k = M(T)^T$, so $s_2(T^{\mathrm{op}}) = s_2(T)$. $\square$

### Proof of Theorem 7

For $j = 0$, take the transitive tournament $T_k^{\mathrm{trans}}$ ($s_2 = 0$). For $1 \le j \le \lfloor(k - 1)/2\rfloor$, take $T := T_{2j + 1} \Rightarrow T_{k - 2j - 1}^{\mathrm{trans}}$ where $s_2(T_{2j + 1}) = 2j$ (Theorem 3). By Theorem 6(1), $s_2(T) = 2j + 0 = 2j$. Dirichlet's theorem and the Chinese Remainder Theorem realize every $k$-vertex tournament $T$ by infinitely many $k$-tuples of primes $p_i \equiv 3 \pmod 8$. $\square$

### Proof of Theorem 8

Set $\varepsilon_2 := k_2 \bmod 2 \in \mathbb{F}_2$. In $T_1 \circ T_2$, vertex $(i, j)$ has out-degree $k_2 \mathrm{out}_{T_1}(i) + \mathrm{out}_{T_2}(j) \equiv \varepsilon_2 (D_1)_{ii} + (D_2)_{jj} \pmod 2$, so
$$A = T_1 \otimes J_{k_2} + \varepsilon_2 D_1 \otimes I_{k_2} + I_{k_1} \otimes A_2.$$

**(1) $k_2$ even ($\varepsilon_2 = 0$):** Since $J_{k_2}^2 = 0$, $A_2 J_{k_2} = 0$, and $J_{k_2} A_2 = J_{k_2}$ over $\mathbb{F}_2$,
$$A^2 = T_1 \otimes J_{k_2} + I_{k_1} \otimes A_2^2 \implies M(T_1 \circ T_2) = A^2 + A + I = I_{k_1} \otimes M(T_2),$$
giving $s_2(T_1 \circ T_2) = k_1 \cdot s_2(T_2)$.

**(2) $k_2$ odd ($\varepsilon_2 = 1$):** Here $P := J_{k_2}$ and $Q := I_{k_2} + J_{k_2}$ are complementary orthogonal idempotents ($P^2 = P$, $Q^2 = Q$, $PQ = QP = 0$, $P + Q = I_{k_2}$) decomposing $\mathbb{F}_2^{k_2} = (\mathbb{F}_2 \cdot \mathbf{1}) \oplus \mathbf{1}^\perp$. Since $A_2 P = P A_2 = 0$, $A$ decomposes block-diagonally on $\mathbb{F}_2^{k_1} \otimes (\mathrm{im}(P) \oplus \mathrm{im}(Q))$ as:
- $A_1$ on $\mathbb{F}_2^{k_1} \otimes \mathrm{im}(P) \cong \mathbb{F}_2^{k_1}$, so $M$ acts as $M(T_1)$;
- $(D_1)_{ii} I + A_2|_{\mathbf{1}^\perp}$ on the $i$-th copy of $\mathbf{1}^\perp$, so $M$ acts as $((D_1)_{ii} I + A_2)^2 + ((D_1)_{ii} I + A_2) + I = M(T_2)|_{\mathbf{1}^\perp}$.

Because $k_2$ is odd, $\mathbf{1}^T M(T_2) = \mathbf{1}^T$, so $\ker M(T_2) \subseteq \mathbf{1}^\perp$, giving $\dim_{\mathbb{F}_2}\ker(M(T_2)|_{\mathbf{1}^\perp}) = s_2(T_2)$ and $s_2(T_1 \circ T_2) = s_2(T_1) + k_1 \cdot s_2(T_2)$. $\square$
