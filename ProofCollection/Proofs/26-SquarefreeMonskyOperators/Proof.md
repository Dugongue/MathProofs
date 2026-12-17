# Complete Squarefree Monsky 2-Selmer Operators, Pure F_2-Linear-Algebraic Parity Laws, Paley Spectral Inversion, and Universal Four-Class Block Constructions

## Proofs

Throughout, $A = G + \operatorname{diag}(G\mathbf{1})$ obeys the two universal identities in $M_k(\mathbb{F}_2)$:
$$A\mathbf{1} = \mathbf{0}, \qquad \mathbf{1}^T A = \mathbf{1}^T(A^T + \boldsymbol{\alpha}\boldsymbol{\alpha}^T + D_\alpha) = (a_m + 1)\boldsymbol{\alpha}^T. \tag{1}$$

---

## 1. Proof of Theorems 1 and 2 (Odd Squarefree Case)

### Proof of Theorem 1

Under the $2$-descent Kummer map $\delta_2(x, y) = (x - n, x + n) \bmod (\mathbb{Q}^\times)^2$, $\delta_2(E_n(\mathbb{Q})[2]) = \langle (-n, n), (2, 2n) \rangle$. At $v = \infty$, $x + n > 0$ forces $b_2 > 0$; modding out by $E_n(\mathbb{Q})[2]$ selects a unique squarefree representative $(b_1, b_2)$ with $b_1 = \prod p_i^{x_i} > 0$ (odd) and $b_2 = 2^e \prod p_i^{y_i} > 0$.

At $v = 2$, $|E_n(\mathbb{Q}_2)/2E_n(\mathbb{Q}_2)| = 8$ and $x = 1/4$ yields $(5, 5) \in \delta_{2,2}(E_n(\mathbb{Q}_2)/2E_n(\mathbb{Q}_2))$, so the subgroup with $v_2(b_1) = 0$ is $\langle (5, 5), (-n, n) \rangle$, forcing $e = 0$ and the two $\mathbb{F}_2$-linear equations
$$\boldsymbol{\beta}^T(x + y) = 0, \qquad\text{and}\qquad \begin{cases} \boldsymbol{\alpha}^T x = 0 & \text{if } a_n = 1, \\ \boldsymbol{\alpha}^T y = 0 & \text{if } a_n = 0. \end{cases} \tag{2}$$

At each odd prime $p_i \mid n$, $|E_n(\mathbb{Q}_{p_i})/2E_n(\mathbb{Q}_{p_i})| = 4$, so the local image in $\mathbb{F}_2^4$ is spanned by $h_1 = (1, \alpha_i + d_i, 1, d_i)$ and $h_2 = (0, \beta_i, 1, \beta_i + d_i)$, which is cut out precisely by $(Gx)_i + (\alpha_i + \beta_i + d_i) x_i + \beta_i y_i = 0$ and $(Gy)_i + \beta_i x_i + (\beta_i + d_i) y_i = 0$, i.e., $L(G, \boldsymbol{\alpha}, \boldsymbol{\beta})\binom{x}{y} = \mathbf{0}$.

Using (1), the two block-row sums of $L$ are
$$(\mathbf{1}^T, \mathbf{0}^T) L = (a_n \boldsymbol{\alpha}^T + \boldsymbol{\beta}^T,\; \boldsymbol{\beta}^T), \qquad (\mathbf{0}^T, \mathbf{1}^T) L = (\boldsymbol{\beta}^T,\; (a_n + 1)\boldsymbol{\alpha}^T + \boldsymbol{\beta}^T). \tag{3}$$
In both parities of $a_n$, both $2$-adic equations (2) lie in the row space of $L$, proving $s_2(E_n/\mathbb{Q}) = \dim_{\mathbb{F}_2}\ker L(G, \boldsymbol{\alpha}, \boldsymbol{\beta})$. The specializations $\boldsymbol{\alpha} = \boldsymbol{\beta} = \mathbf{0}$ and $\boldsymbol{\alpha} = \mathbf{1}, \boldsymbol{\beta} = \mathbf{0}$ follow immediately using $A\mathbf{1} = \mathbf{0}$. $\square$

### Proof of Theorem 2

Set $P := \begin{pmatrix} 0 & I_k \\ I_k & 0 \end{pmatrix}$ and $B := P L = \begin{pmatrix} D_\beta & A + D_\beta \\ A + D_\alpha + D_\beta & D_\beta \end{pmatrix}$. Let $v_1 := (\mathbf{1}^T, \mathbf{0}^T)^T$, $v_2 := (\mathbf{0}^T, \mathbf{1}^T)^T$, $U := \operatorname{span}(v_1, v_2)$, and let $r_1, r_2$ be the column vectors of (2): $r_1 = (\boldsymbol{\alpha}^T, \mathbf{0}^T)^T$ (if $a_n = 1$) or $(\mathbf{0}^T, \boldsymbol{\alpha}^T)^T$ (if $a_n = 0$), $r_2 = (\boldsymbol{\beta}^T, \boldsymbol{\beta}^T)^T$, $W^\perp := \operatorname{span}(r_1, r_2)$, $W := (W^\perp)^\perp$.

1. **Alternating restriction on $W$:** Since $A + A^T + D_\alpha = \boldsymbol{\alpha}\boldsymbol{\alpha}^T$, $B + B^T = \begin{pmatrix} 0 & \boldsymbol{\alpha}\boldsymbol{\alpha}^T \\ \boldsymbol{\alpha}\boldsymbol{\alpha}^T & 0 \end{pmatrix}$ and $u^T B u = \boldsymbol{\beta}^T(x + y) + (\boldsymbol{\alpha}^T x)(\boldsymbol{\alpha}^T y)$. On $W$, $r_1^T u = r_2^T u = 0$ forces $u^T(B + B^T)u' = 0$ and $u^T B u = 0$, so $B|_W$ is alternating and has even rank; its radical $K_W := \{w \in W : B w \in W^\perp\}$ satisfies $\dim K_W \equiv \dim W \pmod 2$.
2. **Exact sequence and image inclusion:** By (3), $U^T B = (W^\perp)^T$, so $B v \in U^\perp \iff v \in W$, giving $K_W = B^{-1}(W^\perp \cap U^\perp)$. Moreover, $B v_2 = r_2$ and $B(v_1 + v_2) = (\mathbf{0}^T, \boldsymbol{\alpha}^T)^T$. If $a_n = 0$ then $W^\perp \subseteq \operatorname{im}(B)$; if $a_n = 1$ then $r_1^T v_1 = a_n = 1 \ne 0$, so $W^\perp \cap U^\perp \subseteq \operatorname{span}(r_2) \subseteq \operatorname{im}(B)$. Thus $s_2(E_n/\mathbb{Q}) = \dim K_W - \dim(W^\perp \cap U^\perp)$.
3. **Pairing matrix:** The restriction $\rho : W^\perp \to U^*$ has rank equal to $\operatorname{rank}_{\mathbb{F}_2}(M_{UW})$ where $M_{UW} = \begin{pmatrix} r_1^T v_1 & r_1^T v_2 \\ r_2^T v_1 & r_2^T v_2 \end{pmatrix} = \begin{pmatrix} a_n & 0 \\ c_n & c_n \end{pmatrix}$. By rank-nullity, $\dim(W^\perp \cap U^\perp) = (2k - \dim W) - \operatorname{rank}(M_{UW})$, whence
   $$s_2(E_n/\mathbb{Q}) \equiv \dim W - (2k - \dim W) + \operatorname{rank}(M_{UW}) \equiv \operatorname{rank}(M_{UW}) \equiv a_n + c_n \pmod 2. \quad \square$$

---

## 2. Proof of Theorems 3 and 4

### Proof of Theorem 3

**(1)** For $T_k$ ($T_{ij} = 1 \iff i < j$), $A$ is upper triangular with $A_{ii} = (k - 1 - i) \bmod 2$ and $A_{ij} = 1$ ($i < j$). For $i < j$, $(A^2)_{ij} = A_{ii} + A_{jj} + (j - i - 1) \equiv 1 = A_{ij} \pmod 2$, so $A^2 = A$ and $\mathbb{F}_2^k = \ker(A) \oplus \ker(A + I_k)$, giving $s_2(T_k, \mathbf{0}) = k$.

**(2)** For Paley $P_q$ ($q \equiv 3 \pmod 4$), [22 Monsky Spectral Calculus](../22-MonskySpectralCalculus/Proof.md) Theorem 4 gives $A = T + I_q$ and $T^2 + T = \frac{q + 1}{4}(J_q - I_q)$ over $\mathbb{F}_2$. Thus on $\mathbf{1}^\perp$, $A$ satisfies $A^2 + A + \frac{q + 1}{4} I = 0$: if $q \equiv 3 \pmod 8$, neither $0$ nor $1$ is an eigenvalue on $\mathbf{1}^\perp$, giving $\dim\ker A = 1, \dim\ker(A + I) = 0, s_2(P_q, \mathbf{0}) = 1$; if $q \equiv 7 \pmod 8$, $A^2 = A$ on $\mathbf{1}^\perp$ (and on $\mathbf{1}$), giving $s_2(P_q, \mathbf{0}) = q$. Hence $s_2(P_q, \mathbf{1}) + s_2(P_q, \mathbf{0}) = q$.

**(3)** By [22 Monsky Spectral Calculus](../22-MonskySpectralCalculus/Proof.md) Theorem 3, $A(T^{(m)})^2 + A(T^{(m)}) + I_k = J_k$. If $Av = 0$ then $v = J_k v \in \mathbb{F}_2\mathbf{1}$ ($\dim\ker A = 1$); if $Av = v$ then $v = J_k v \in \mathbb{F}_2\mathbf{1}$, forcing $v = 0$ since $A\mathbf{1} = \mathbf{0}$. Hence $s_2(T^{(m)}, \mathbf{0}) = 1$.

**(4)** Permuting into pairs $(x_i, y_i)$, $\widetilde{L}(T_k, \boldsymbol{\sigma})$ is block-upper-triangular with $2 \times 2$ diagonal blocks $D_i = \begin{pmatrix} a_i + 1 + \sigma_i & \sigma_i \\ \sigma_i & a_i + \sigma_i \end{pmatrix}$. Every $\sigma_i = 1$ block has $\det D_i = 1$ (rank $2$), while the single $\sigma_{j_0} = 0$ block has rank $1$. Thus $\operatorname{rank}\widetilde{L} \ge 2k - 1 \implies s_2 \le 1$, and Theorem 2 forces $s_2 \equiv 2k - 1 \equiv 1 \pmod 2$, giving $s_2 = 1$. $\square$

### Proof of Theorem 4

**(1)** When $(q/p) = +1$ for all $p \mid n$ ($q \equiv 1 \pmod 4$), $G$ splits as $G_n \oplus (0)$, so $L(nq) \cong L(n) \oplus L(q)$. For $q \equiv 1 \pmod 8$, $L(q) = 0_{2\times 2}$ (nullity $2$); for $q \equiv 5 \pmod 8$, $L(q) = J_2$ (nullity $1$).

**(2)** Grouping coordinates by blocks $B_1, \dots, B_r$, $\widetilde{L}$ is block-upper-triangular, and each diagonal block depends on the rest of the chain only via the parity shift $\delta \in \{0, 1\}$ added to the out-degree of its unique $3 \pmod 4$ prime. Direct check over $\mathbb{F}_2$ shows all three block types $L_3(\delta)$, $L_{31}(\delta)$, $L_{57}(\delta)$ are invertible for both $\delta \in \{0, 1\}$:
- $\det L_3(\delta) = \delta(\delta + 1) + 1 = 1$;
- $L_{31}(\delta) v = 0 \implies x_2 = x_1, y_2 = y_1$ and $\delta x_1 + y_1 = x_1 + (\delta + 1) y_1 = 0 \implies v = 0$;
- $L_{57}(\delta) v = 0 \implies x_1 = \delta x_2, y_1 = (1 + \delta) y_2, x_2 = y_1, x_1 + y_2 = (\delta(1 + \delta) + 1) y_2 = y_2 = 0 \implies v = 0$.

Hence $\widetilde{L}$ is invertible ($s_2 = 0$), and adjoining an isolated $5 \pmod 8$ prime gives $s_2 = 1$ by Part (1). $\square$

---

## 3. Proof of Theorems 5 and 6 (Even Squarefree Case)

### Proof of Theorem 5

On $E_{2m} : y^2 = x(x - 2m)(x + 2m)$, $\delta_2(E_{2m}(\mathbb{Q})[2]) = \langle (-2m, 2m), (2, m) \rangle$. Modding out with $b_2 > 0$ gives a unique representative $(b_1, b_2)$ with $b_1 = \prod p_i^{x_i} > 0$ (odd) and $b_2 = 2^e \prod p_i^{y_i} > 0$, parametrized by $u = (x, y, e)^T \in \mathbb{F}_2^{2k+1}$.

At $v = 2$, the $4$-element subgroup of $\delta_{2,2}(E_{2m}(\mathbb{Q}_2)/2E_{2m}(\mathbb{Q}_2))$ with $v_2(b_1) = 0$ is generated by $(-m, 2)$ and $(3, 7)$ (if $a_m = 0$) or $(7, 3)$ (if $a_m = 1$), cut out precisely by:
$$\begin{aligned}
r_1^T u &:= \boldsymbol{\alpha}^T x + \boldsymbol{\alpha}^T y + (1 + a_m) e = 0, \\
r_2^T u &:= (\boldsymbol{\beta} + a_m \boldsymbol{\alpha})^T y = 0, \\
r_3^T u &:= \boldsymbol{\beta}^T x + (1 + a_m)\boldsymbol{\alpha}^T y + c_m e = 0.
\end{aligned} \tag{4}$$
At each $p_i \mid m$, $\langle (-2m, 2m), (2, m) \rangle$ has generators $(1, \alpha_i + \beta_i + d_i, 1, \beta_i + d_i)$ and $(0, \beta_i, 1, d_i)$, yielding the first $2k$ rows of $L_{\mathrm{even}} u = \mathbf{0}$. By (1), the top and bottom $k$-row sums of the odd-prime block are $(a_m\boldsymbol{\alpha}^T, \boldsymbol{\beta}^T, 0) = r_2^T + a_m r_1^T$ and $(\boldsymbol{\beta}^T, (1 + a_m)\boldsymbol{\alpha}^T, c_m) = r_3^T$, so $r_2^T, r_3^T$ lie automatically in the row space of $L_{\mathrm{even}}$. Hence $s_2(E_{2m}/\mathbb{Q}) = \dim_{\mathbb{F}_2}\ker L_{\mathrm{even}}$. $\square$

### Proof of Theorem 6

Let $P_{\mathrm{even}} := \operatorname{diag}(P, 1)$, $B_{\mathrm{even}} := P_{\mathrm{even}} L_{\mathrm{even}}$, $U := \operatorname{span}(v_1, v_2, v_3)$ ($v_1 = (\mathbf{1}^T, \mathbf{0}^T, 0)^T$, $v_2 = (\mathbf{0}^T, \mathbf{1}^T, 0)^T$, $v_3 = (\mathbf{0}^T, \mathbf{0}^T, 1)^T$), $W_{\mathrm{even}}^\perp := \operatorname{span}(r_1, r_2, r_3)$, $W_{\mathrm{even}} := (W_{\mathrm{even}}^\perp)^\perp$.

1. **Alternating restriction on $W_{\mathrm{even}}$:** Substituting $a_1 = a_2 + (1 + a_m)e$, $c_2 = a_m a_2$, $c_1 = (1 + a_m)a_2 + c_m e$ from (4) into $u^T(B_{\mathrm{even}} + B_{\mathrm{even}}^T)u'$ and $u^T B_{\mathrm{even}} u$ cancels every term pairwise in $\mathbb{F}_2$, so $B_{\mathrm{even}}|_{W_{\mathrm{even}}}$ is alternating and $\dim K_W \equiv \dim W_{\mathrm{even}} \pmod 2$.
2. **Exact sequence and image inclusion:** Since $v_1^T B_{\mathrm{even}} = r_3^T$, $v_2^T B_{\mathrm{even}} = r_2^T + a_m r_1^T$, $v_3^T B_{\mathrm{even}} = r_1^T$, we have $K_W = B_{\mathrm{even}}^{-1}(W_{\mathrm{even}}^\perp \cap U^\perp)$. Computing $B_{\mathrm{even}} v_1 = (\boldsymbol{\beta}^T, \boldsymbol{\alpha}^T, a_m)^T$, $B_{\mathrm{even}} v_2 = (\mathbf{0}^T, \boldsymbol{\beta}^T, a_m)^T$, $B_{\mathrm{even}} v_3 = (\boldsymbol{\beta}^T, \mathbf{0}^T, 1 + a_m)^T$, and $M_{UW}^{\mathrm{even}} = \begin{pmatrix} a_m & a_m & 1 + a_m \\ 0 & c_m + a_m & 0 \\ c_m & 0 & c_m \end{pmatrix}$:
   - $(a_m, c_m) = (0, 1)$: rank $3$, $W_{\mathrm{even}}^\perp \cap U^\perp = \{0\}$;
   - $(0, 0)$: rank $1$, $W_{\mathrm{even}}^\perp \cap U^\perp = \operatorname{span}(r_2, r_3) = \operatorname{span}(B_{\mathrm{even}} v_2, B_{\mathrm{even}} v_1)$;
   - $(1, 0)$: rank $2$, $W_{\mathrm{even}}^\perp \cap U^\perp = \operatorname{span}(r_3) = \operatorname{span}(B_{\mathrm{even}} v_3)$;
   - $(1, 1)$: rank $2$, $W_{\mathrm{even}}^\perp \cap U^\perp = \operatorname{span}(r_2) = \operatorname{span}(B_{\mathrm{even}}(v_1 + v_2 + v_3))$.
   Hence $W_{\mathrm{even}}^\perp \cap U^\perp \subseteq \operatorname{im}(B_{\mathrm{even}})$ in all four cases, and rank-nullity on $\dim V = 2k + 1$ gives
   $$s_2(E_{2m}/\mathbb{Q}) = \dim K_W - \dim(W_{\mathrm{even}}^\perp \cap U^\perp) \equiv 1 + \operatorname{rank}(M_{UW}^{\mathrm{even}}) \equiv a_m \pmod 2. \quad \square$$
