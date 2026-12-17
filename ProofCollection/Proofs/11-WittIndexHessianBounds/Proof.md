# The Witt-Index Strengthening of the Mignon–Ressayre Hessian-Rank Lower Bound for Determinantal Complexity Over Arbitrary Fields

## Proofs

## 1. Proof of Theorem 2.1

Shift coordinates $\mathbf{x} = p + \mathbf{y}$ so $f(p + \mathbf{y}) = \ell_p(\mathbf{y}) + q_p(\mathbf{y}) + O(\mathbf{y}^3)$ with $\ell_p(\mathbf{y}) = \nabla f(p) \cdot \mathbf{y}$. Given $f(\mathbf{x}) = \det(L(\mathbf{x}))$ with $L(p + \mathbf{y}) = L_0 + L_1(\mathbf{y}) \in M_m(\mathbb{F}[\mathbf{y}])$, invertible row/column operations over $\mathbb{F}$ scale $\det$ by $c \in \mathbb{F}^\times$ (preserving $R$ and $\nu_{\mathbb{F}}(q_p)$) and put $L_0 = \mathrm{diag}(I_r, 0_{m-r})$, $r = \mathrm{rank}(L_0) \le m - 1$.

If $r \le m - 3$, the degree-$\le 2$ part of $\det(L_0 + L_1(\mathbf{y}))$ vanishes, contradicting $R \ge 1$. If $r = m - 2$, the degree-$\le 2$ part is the $2 \times 2$ determinant $\det(E(\mathbf{y}))$, whose degree-$1$ part vanishes (impossible if $\nabla f(p) \ne 0$) and whose degree-$2$ part is a sum of $2$ linear products, forcing $R - \nu_{\mathbb{F}}(q_p) \le 2$ by [07 Witt Index Of Quadrics](../07-WittIndexOfQuadrics/Proof.md) Lemma 2.1 (impossible if $R - \nu_{\mathbb{F}}(q_p) \ge 3$; if $1 \le R - \nu \le 2$, $r = m - 2 \ge 0$ already gives $m \ge 2$).

Thus in Case (1) ($\nabla f(p) \ne 0$) and Case (2) ($\nabla f(p) = 0$, $R - \nu \ge 3$), we must have $r = m - 1$. Writing $L(p + \mathbf{y}) = \begin{pmatrix} I_{m-1} + A(\mathbf{y}) & \mathbf{b}(\mathbf{y}) \\ \mathbf{c}(\mathbf{y})^T & d(\mathbf{y}) \end{pmatrix}$, the Schur complement in $\mathbb{F}[[\mathbf{y}]]$ gives
$$c \cdot f(p + \mathbf{y}) = d(\mathbf{y}) + \Bigl(d(\mathbf{y})\,\mathrm{tr}(A(\mathbf{y})) - \sum_{i=1}^{m-1} c_i(\mathbf{y}) b_i(\mathbf{y})\Bigr) + O(\mathbf{y}^3).$$
- In Case (1), $c \cdot q_p$ is a sum of $m$ linear products, so [07 Witt Index Of Quadrics](../07-WittIndexOfQuadrics/Proof.md) Lemma 2.1 gives $m \ge R - \nu_{\mathbb{F}}(q_p)$.
- In Case (2), matching degree $1$ forces $d(\mathbf{y}) = 0$, so $c \cdot q_p = -\sum_{i=1}^{m-1} c_i b_i$ is a sum of $m - 1$ linear products, giving $m \ge R - \nu_{\mathbb{F}}(q_p) + 1$.

Part (3) follows immediately from Parts (1)–(2) and [07 Witt Index Of Quadrics](../07-WittIndexOfQuadrics/Proof.md) Theorem 3.1 ($\nu_K(q_p) = \min_{v \in \Omega_K} \nu_{K_v}(q_p)$). $\square$

---

## 2. Proof of Theorem 3.1

(1) Expanding $\mathrm{per}_n(M_n)$ along the first row gives $(1 - n)(n - 1)! + (n - 1)(n - 1)! = 0$, while $\frac{\partial \mathrm{per}_n}{\partial x_{11}}(M_n) = \mathrm{per}_{n-1}(J_{n-1}) = (n - 1)! \ne 0$.

(2) For $n = 2$, $\mathrm{per}_2 = x_{11} x_{22} + x_{12} x_{21}$ has Hessian signature $(2, 2) = (2(2) - 2, 2^2 - 2(2) + 2)$. For $n \ge 3$, the Hessian entry $H_{(i_1, j_1), (i_2, j_2)}$ ($i_1 \ne i_2, j_1 \ne j_2$) equals $(n - 2)!$ if $1 \in \{i_1, i_2, j_1, j_2\}$, and $-2(n - 3)!$ if $i_1, i_2, j_1, j_2 \ge 2$. Under the $S_{n-1} \times S_{n-1}$ symmetry of $M_n$, $M_n(\mathbb{R})$ splits into four pairwise orthogonal $H$-invariant subspaces (writing $X = \begin{pmatrix} x_{11} & \mathbf{u}^T \\ \mathbf{v} & Y \end{pmatrix}$):
1. **$V_{\mathrm{doubly}}$ ($\dim = (n - 2)^2$)**: $x_{11} = 0$, $\mathbf{u} = \mathbf{v} = \mathbf{0}$, $Y\mathbf{1} = \mathbf{0}$, $\mathbf{1}^T Y = \mathbf{0}$. Inclusion–exclusion gives $\sum_{i'\ne i, j'\ne j} Y_{i'j'} = Y_{ij}$, so $H|_{V_{\mathrm{doubly}}} = -2(n - 3)! I_{(n-2)^2}$, contributing $(0, (n - 2)^2)$.
2. **$V_{\mathrm{row}}$ ($\dim = 2(n - 2)$)**: $x_{11} = 0$, $\mathbf{v} = \mathbf{0}$, $\mathbf{u} \perp \mathbf{1}$, $Y = \mathbf{1}\mathbf{w}^T$ with $\mathbf{w} \perp \mathbf{1}$. Direct computation gives $(HX)_{1,j} = -(n-2)!(n-1)w_j$ and $(HX)_{i,j} = -(n-2)! u_j + 2(n-2)! w_j$ ($i, j \ge 2$), so $X^T H X / (n-2)! = 2(n-1)\sum_{j=2}^n (w_j^2 - u_j w_j)$. Each of the $n - 2$ orthogonal $2$-dimensional fibres has determinant $-(n-1)^2 < 0$, contributing $(n - 2, n - 2)$.
3. **$V_{\mathrm{col}}$ ($\dim = 2(n - 2)$)**: By transpose symmetry ($M_n^T = M_n$), identically $(n - 2, n - 2)$.
4. **$V_0$ ($\dim = 4$)**: $X = a E_{11} + b\sum_{j=2}^n E_{1j} + c\sum_{i=2}^n E_{i1} + d J_{n-1}$. Computing $X^T H X / ((n-2)!(n-1)^2)$ yields $2ad + 2bc + 2(n-2)(b+c)d - 2(n-2)d^2 = 2d(a + (n-2)(b+c-d)) + 2bc \cong H \oplus H$, contributing $(2, 2)$.

Summing gives $n_+ = 2n - 2$ and $n_- = (n - 2)^2 + 2(n - 2) + 2 = n^2 - 2n + 2$ ($n_+ + n_- = n^2$, $n_- \ge n_+$ for all $n \ge 2$). Part (3) follows from Theorem 2.1(1). $\square$

---

## 3. Proof of Theorem 4.1

Writing $z = 1 + w$, $F_{d, N}(\mathbf{y}, 1 + w) = (1 + w)^{d-2}\sum_{i=1}^N y_i^2 + y_1^d$. For $d \ge 3$, $q_p(\mathbf{y}, w) = \sum_{i=1}^N y_i^2$; for $d = 2$, $q_p(\mathbf{y}, w) = 2 y_1^2 + \sum_{i=2}^N y_i^2$. In all cases $d \ge 2$, $p = (0, \dots, 0, 1)$ is a singular zero whose quadratic Taylor form $q_p$ is positive definite of rank $R = N$ and real Witt index $\nu_{\mathbb{R}}(q_p) = 0$. Since $R - \nu_{\mathbb{R}} = N \ge 3$, Theorem 2.1(2) gives $\mathrm{dc}_{\mathbb{R}}(F_{d, N}) \ge N + 1$ (attained at $d = 2$ by [07 Witt Index Of Quadrics](../07-WittIndexOfQuadrics/Proof.md) Theorem 2.3). $\square$
