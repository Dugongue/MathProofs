# Universal Witt-Index Formula and Hasse–Minkowski Local-Global Principle for the Determinantal Complexity of Homogeneous Quadrics

## Proofs

## 1. Proofs of Lemmas 2.1–2.2 and Theorem 2.3

### Proof of Lemma 2.1
Choose a complementary subspace $U \subseteq V = \mathbb{F}^n$ to $\mathrm{rad}(q)$, so $\dim_{\mathbb{F}} U = R$ and $(U, q|_U) \cong (\overline{V}, \bar{q})$ is non-degenerate of Witt index $\nu_{\mathbb{F}}(q)$. Consider
$$W := \bigcap_{i=1}^k \ker(p_i|_U) \subseteq U.$$
Whether or not $p_1|_U, \dots, p_k|_U$ are linearly independent, $\dim_{\mathbb{F}} W = R - \dim\mathrm{span}\{p_i|_U\} \ge R - k$. On $W$, every $p_i$ vanishes, so $q|_W \equiv 0$. Since $\mathrm{char}(\mathbb{F}) \ne 2$, polarization gives $B_q(w_1, w_2) = \frac{1}{2}(q(w_1+w_2) - q(w_1) - q(w_2)) = 0$ for all $w_1, w_2 \in W$, so $W$ is totally isotropic in $(U, q|_U)$. Hence $R - k \le \dim_{\mathbb{F}} W \le \nu_{\mathbb{F}}(q)$, i.e., $k \ge R - \nu_{\mathbb{F}}(q)$. $\square$

### Proof of Lemma 2.2
By invertible scalar row and column operations (multiplying $q$ by a scalar $c \in \mathbb{F}^\times$, which preserves the number of linear-product terms), we may assume $L_0 = \mathrm{diag}(I_r, 0)$ and $L = \begin{pmatrix} I_r + A & B \\ C & E \end{pmatrix}$ with $A, B, C, E$ homogeneous linear. If $r = m$, then $q(0) = \det(I_m) = 1 \ne 0$, impossible. If $r \le m - 3$, every term in the Leibniz expansion of $\det(L)$ uses at least $m - r \ge 3$ entries from the last $m - r$ rows, so the degree-$2$ homogeneous part vanishes, contradicting $q \ne 0$. If $r = m - 2$, the degree-$2$ part is $\det(E) = e_{11} e_{22} - e_{12} e_{21}$ ($2$ products). If $r = m - 1$, the Schur complement in $\mathbb{F}[[\mathbf{x}]]$ gives
$$\det(L) = \det(I_{m-1} + A)\big(E - C(I_{m-1} + A)^{-1} B\big) = E + (\mathrm{tr}(A) E - C B) + O(\mathbf{x}^3);$$
matching degree $1$ forces $E = 0$, and matching degree $2$ gives $c \cdot q = -CB = -\sum_{i=1}^{m-1} c_i b_i$ ($m - 1$ products). $\square$

### Proof of Theorem 2.3
**Case 1 ($1 \le R - \nu \le 2$):** Universally $\mathrm{dc}_{\mathbb{F}}(q) \ge \deg(q) = 2$. Since $0 \le 2\nu \le R$ and $R - \nu \le 2$, we have $\nu \le 2$ and exactly five pairs $(R, \nu)$: $(1,0), (2,0), (2,1), (3,1), (4,2)$. By Witt decomposition and diagonalization of $q_{\mathrm{an}}$ ($\mathrm{char}(\mathbb{F}) \ne 2$), after an invertible $\mathbb{F}$-linear change of variables, $q$ takes one of five forms ($a, b \in \mathbb{F}^\times$), each with an explicit $2 \times 2$ determinant over $\mathbb{F}$:
- $(1,0)$: $a x^2 = \det\begin{pmatrix} ax & 0 \\ 0 & x \end{pmatrix}$;
- $(2,0)$: $a x^2 + b y^2 = \det\begin{pmatrix} ax & by \\ -y & x \end{pmatrix}$;
- $(2,1)$: $xy = \det\begin{pmatrix} x & 0 \\ 0 & y \end{pmatrix}$;
- $(3,1)$: $xy + az^2 = \det\begin{pmatrix} x & az \\ -z & y \end{pmatrix}$;
- $(4,2)$: $x_1 y_1 + x_2 y_2 = \det\begin{pmatrix} x_1 & -x_2 \\ y_2 & y_1 \end{pmatrix}$.
Hence $\mathrm{dc}_{\mathbb{F}}(q) = 2$.

**Case 2 ($R - \nu \ge 3$):** For the lower bound, let $q = \det(L_0 + L_1)$ with $L \in M_m(\mathbb{F}[\mathbf{x}])$ and $r = \mathrm{rank}(L_0)$. By Lemma 2.2(1), $r \in \{m - 2, m - 1\}$. If $r = m - 2$, Lemma 2.2(2) and Lemma 2.1 force $R - \nu \le 2$, contradiction. Hence $r = m - 1$, and Lemma 2.2(3) plus Lemma 2.1 yield $m - 1 \ge R - \nu$, i.e., $m \ge R - \nu + 1$.

For the upper bound, Witt decomposition and diagonalization write $q = \sum_{i=1}^\nu u_i v_i + \sum_{j=1}^{R - 2\nu} a_j w_j^2$ ($a_j \in \mathbb{F}^\times$), a sum of $k := R - \nu$ products $\sum_{\ell=1}^k p_\ell r_\ell$. The $(k+1) \times (k+1)$ Schur-complement matrix
$$\det \begin{pmatrix} 0 & \mathbf{p}^T \\ -\mathbf{r} & I_k \end{pmatrix} = \mathbf{p}^T \mathbf{r} = q$$
proves $\mathrm{dc}_{\mathbb{F}}(q) \le k + 1 = R - \nu + 1$. $\square$

---

## 2. Proofs of Theorem 3.1 and Corollary 3.2

### Proof of Theorem 3.1
(1) Every totally isotropic $K$-subspace remains totally isotropic over $K_v$, so $\nu_K(q) \le t := \min_{v \in \Omega_K} \nu_{K_v}(q) \in \{0, \dots, \lfloor R/2 \rfloor\}$. We prove $\nu_K(q) \ge t$ by induction on $t \ge 0$ (noting $R \ge 2t$). The base case $t = 0$ is trivial (including the zero-rank form $R = 0$). For $t \ge 1$, $\bar{q}$ is isotropic over every $K_v$, hence isotropic over $K$ by the **Hasse–Minkowski Theorem**. Thus $\bar{q} \cong_K H \oplus q'$ for a non-degenerate form $q'$ of rank $R - 2 \ge 0$. By **Witt's Cancellation Theorem** over every completion $K_v$, $\nu_{K_v}(q') = \nu_{K_v}(q) - 1 \ge t - 1$. By induction, $\nu_K(q') \ge t - 1$, so $\nu_K(q) = 1 + \nu_K(q') \ge t$.

(2) Define $f(s) := 2$ ($1 \le s \le 2$) and $f(s) := s + 1$ ($s \ge 3$). Since $f$ is monotone non-decreasing on $\mathbb{Z}_{\ge 1}$, Theorem 2.3 and Part (1) give
$$\mathrm{dc}_K(q) = f\big(R - \nu_K(q)\big) = f\!\left(\max_{v \in \Omega_K}\big(R - \nu_{K_v}(q)\big)\right) = \max_{v \in \Omega_K} f\big(R - \nu_{K_v}(q)\big) = \max_{v \in \Omega_K} \mathrm{dc}_{K_v}(q). \qquad \square$$

### Proof of Corollary 3.2
(1) Over $\mathbb{F}_{p^a}$ ($p$ odd), every $3$-variable quadratic form is isotropic (Chevalley–Warning), so $R_{\mathrm{an}} \in \{0, 1, 2\}$ with $R_{\mathrm{an}} \equiv R \pmod 2$. For odd $R$, $R_{\mathrm{an}} = 1$ and $R - \nu = \lceil R/2 \rceil$, matching $\overline{\mathbb{F}}_{p^a}$. For even $R = 2k$, $\bar{q} \cong H^{\oplus k}$ ($R_{\mathrm{an}} = 0$) iff $(-1)^k \det(H_{\bar{q}}) \in (\mathbb{F}_{p^a}^\times)^2$; otherwise $R_{\mathrm{an}} = 2$ and $R - \nu = k + 1$, giving $\mathrm{dc} = 2$ ($R = 2$), $4$ ($R = 4$), and $k + 2$ ($R \ge 6$) by Theorem 2.3.

(2) Over any non-Archimedean local field $K_v / \mathbb{Q}_p$, every $5$-variable quadratic form is isotropic, so $R_{\mathrm{an}} \le 4$ with $R_{\mathrm{an}} \equiv R \pmod 2$. Hence $R_{\mathrm{an}} \le 4$ (even $R$) and $R_{\mathrm{an}} \le 3$ (odd $R$), giving $R - \nu = (R + R_{\mathrm{an}})/2 \le \lfloor R/2 \rfloor + 2$ in both parities, and $\mathrm{dc}_{K_v}(q) \le \lfloor R/2 \rfloor + 3$ by Theorem 2.3. At $R = 4$, the norm form of the unique division quaternion algebra over $\mathbb{Q}_p$ is anisotropic ($\nu = 0$, $R - \nu = 4$), attaining $\mathrm{dc}_{\mathbb{Q}_p} = 5$.

(3) Immediate from Theorem 3.1(2) and Part (2), since for $R \ge 5$ every complex place has $\mathrm{dc}_{\mathbb{C}}(q) = \lceil R/2 \rceil + 1 \le \lfloor R/2 \rfloor + 2$, while every non-Archimedean place has $\mathrm{dc}_{K_v}(q) \le \lfloor R/2 \rfloor + 3$. $\square$
