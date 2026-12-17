# Exact Real Hessian Signatures and Factor-of-2 Determinantal Complexity Lower Bounds for Symmetric Permanents, Hafnians, and Elementary Symmetric Polynomials

## Proofs

Throughout, we apply [11 Witt Index Hessian Bounds](../11-WittIndexHessianBounds/Proof.md) Theorem 2.1 over $\mathbb{R}$: at any regular real zero $p$ of $f \in \mathbb{R}[x_1, \dots, x_N]$, $\mathrm{dc}_{\mathbb{R}}(f) \ge \max(n_+, n_-)$, where $(n_+, n_-)$ is the real signature of $H_f(p)$.

---

## 1. Proof of Theorem 2.1 ($\mathrm{per}_n^{\mathrm{sym}}$)

For $n = 2$, $\mathrm{per}_2^{\mathrm{sym}}(a, b, c) = ac + b^2$ has Hessian signature $(2, 1) = (2, \binom{2}{2})$. For $n \ge 3$, $M_n$ is a symmetric regular zero of $\mathrm{per}_n^{\mathrm{sym}}$ ($\frac{\partial \mathrm{per}_n^{\mathrm{sym}}}{\partial x_{11}}(M_n) = (n - 1)! \ne 0$). Intersecting the $S_{n-1} \times S_{n-1}$-orthogonal decomposition of $M_n(\mathbb{R})$ ([11 Witt Index Hessian Bounds](../11-WittIndexHessianBounds/Proof.md), Theorem 3.1) with $\mathrm{Sym}_n(\mathbb{R})$ yields three pairwise orthogonal $S_{n-1}$-invariant subspaces (writing $X = \begin{pmatrix} x_{11} & \mathbf{u}^T \\ \mathbf{u} & Y \end{pmatrix}$, $Y \in \mathrm{Sym}_{n-1}(\mathbb{R})$):
1. **$V_{\mathrm{doubly}}^{\mathrm{sym}}$ ($\dim = \frac{(n-1)(n-2)}{2}$)**: $x_{11} = 0$, $\mathbf{u} = \mathbf{0}$, $Y\mathbf{1} = \mathbf{0}$. Since $H = -2(n-3)! I$ on $V_{\mathrm{doubly}}$, this contributes $(0,\; \frac{(n-1)(n-2)}{2})$.
2. **$V_{\mathrm{rc}}^{\mathrm{sym}}$ ($\dim = 2(n-2)$)**: $x_{11} = 0$, $\mathbf{u} \perp \mathbf{1}$, $Y = \mathbf{1}\mathbf{w}^T + \mathbf{w}\mathbf{1}^T$ ($\mathbf{w} \perp \mathbf{1}$). On each of the $n - 2$ orthogonal $2$-dimensional fibres $(u, w)$, $X^T H X / (n-2)! = -2u^2 - 4(n-2)uw + 4(n-2)w^2$, with determinant $-4n(n-2) < 0$ (signature $(1, 1)$). Total contribution: $(n - 2,\; n - 2)$.
3. **$V_0^{\mathrm{sym}}$ ($\dim = 3$)**: $X = a E_{11} + b(\sum_{j=2}^n E_{1j} + \sum_{i=2}^n E_{i1}) + d J_{n-1}$. Setting $b = c$ in [11 Witt Index Hessian Bounds](../11-WittIndexHessianBounds/Proof.md) Theorem 3.1 gives $X^T H X / ((n-2)!(n-1)^2) = 2d(a + 2(n-2)b - (n-2)d) + 2b^2 \cong H \oplus \langle +2 \rangle$, contributing $(2, 1)$.

Summing gives $n_+ = n$ and $n_- = \frac{(n-1)(n-2)}{2} + (n-2) + 1 = \binom{n}{2}$. Applying [11 Witt Index Hessian Bounds](../11-WittIndexHessianBounds/Proof.md) Theorem 2.1 gives Part (2). $\square$

---

## 2. Proof of Theorem 3.1 ($\mathrm{haf}_{2m}$)

(1) Grouping perfect matchings by the partner of vertex $1$ gives $\mathrm{haf}_{2m}(M_{2m}^{\mathrm{haf}}) = (-(2m - 2) + (2m - 2))(2m - 3)!! = 0$ and $\frac{\partial \mathrm{haf}_{2m}}{\partial X_{12}}(M_{2m}^{\mathrm{haf}}) = (2m - 3)!! \ne 0$.

(2) For $m = 2$, $\mathrm{haf}_4 = X_{12}X_{34} + X_{13}X_{24} + X_{14}X_{23}$ has constant Hessian of signature $(3, 3)$. For $m \ge 3$, set $k := 2m - 2 \ge 4$. For vertex-disjoint edges $e_1, e_2$, the rescaled Hessian entry $H_{e_1, e_2} / (2m - 5)!!$ equals $1$ if $\{1, 2\} \cap (e_1 \cup e_2) \ne \emptyset$, and $\alpha := -\frac{4}{k-3}$ if $\{1, 2\} \cap (e_1 \cup e_2) = \emptyset$. Under $S_k$ permuting $\{3, \dots, 2m\}$, the space of hollow symmetric $2m \times 2m$ matrices decomposes into three pairwise orthogonal $H$-invariant subspaces:
1. **$V_{\mathrm{doubly}}^{\mathrm{haf}}$ ($\dim = \frac{k(k-3)}{2} = 2m^2 - 7m + 5$)**: $a = 0$, $\mathbf{u} = \mathbf{v} = \mathbf{0}$, $Y\mathbf{1} = \mathbf{0}$. Inclusion–exclusion gives $H = -\frac{4}{k-3} I$, contributing $(0,\; 2m^2 - 7m + 5)$.
2. **$V_{\mathrm{std}}^{\mathrm{haf}}$ ($\dim = 3(k - 1) = 6m - 9$)**: $a = 0$, $\mathbf{u}, \mathbf{v} \perp \mathbf{1}$, $Y_{ij} = w_i + w_j$ ($\mathbf{w} \perp \mathbf{1}$). On each of the $k - 1 = 2m - 3$ orthogonal $3$-dimensional fibres $(u, v, w)$, direct summation gives
   $$G_3 = \begin{pmatrix} 0 & -1 & -(k-2) \\ -1 & 0 & -(k-2) \\ -(k-2) & -(k-2) & 4(k-2) \end{pmatrix}.$$
   With $p := (u - v)/2$ and $q := (u + v)/2$, the quadratic form decouples as $2p^2 + (-2q^2 - 4(k-2)qw + 4(k-2)w^2)$; the $2 \times 2$ block has determinant $-4k(k-2) < 0$ (signature $(1, 1)$), so each fibre has signature $(2, 1)$, contributing $(4m - 6,\; 2m - 3)$.
3. **$V_0^{\mathrm{haf}}$ ($\dim = 4$)**: constant on $\{1,2\}$ ($a$), $\{1\}\times\{3,\dots,2m\}$ ($b$), $\{2\}\times\{3,\dots,2m\}$ ($c$), and $\binom{\{3,\dots,2m\}}{2}$ ($d$). Direct counting yields the quadratic form $\binom{k}{2}[2d(a + (k-2)(b+c-d)) + 4bc] \cong H \oplus H$, contributing $(2, 2)$.

Summing gives $n_+ = 4m - 4$ and $n_- = 2m^2 - 5m + 4$ ($n_+ + n_- = \binom{2m}{2}$, with $n_- \ge n_+$ for $m \ge 4$ and $n_+ = 8 > 7 = n_-$ at $m = 3$). Applying [11 Witt Index Hessian Bounds](../11-WittIndexHessianBounds/Proof.md) Theorem 2.1 gives Part (3). $\square$

---

## 3. Proof of Theorem 4.1 ($e_d$)

(1) $e_d(p) = -\frac{n-d}{d}\binom{n-1}{d-1} + \binom{n-1}{d} = 0$, and $\frac{\partial e_d}{\partial x_1}(p) = \binom{n-1}{d-1} > 0$.

(2) All diagonal entries of $H := H_{e_d}(p)$ vanish. For $j \ge 2$, $H_{1,j} = \alpha := \binom{n-2}{d-2} > 0$; for $2 \le i < j \le n$, $H_{i,j} = \beta := -\frac{n-d}{d}\binom{n-3}{d-3} + \binom{n-3}{d-2} = \frac{2}{d}\binom{n-3}{d-2} > 0$ (with $\binom{n-3}{-1} = 0$ at $d = 2$). On $\{(0, \mathbf{w}) : \mathbf{w} \perp \mathbf{1}_{n-1}\}$ ($\dim = n - 2$), $H = -\beta I_{n-2}$ ($n - 2$ negative eigenvalues); on its $2$-dimensional orthogonal complement $\mathrm{span}\{e_1, \frac{1}{\sqrt{n-1}}(0, \mathbf{1}_{n-1})\}$, $H$ has matrix $\begin{pmatrix} 0 & \alpha\sqrt{n-1} \\ \alpha\sqrt{n-1} & \beta(n-2) \end{pmatrix}$ of determinant $-\alpha^2(n-1) < 0$ (signature $(1, 1)$). Hence $H_{e_d}(p)$ has signature $(1, n - 1)$, and [11 Witt Index Hessian Bounds](../11-WittIndexHessianBounds/Proof.md) Theorem 2.1 yields $\mathrm{dc}_{\mathbb{R}}(e_d) \ge n - 1$. (For $d = 2, n \ge 4$, $e_2$ is a rank-$n$ quadratic form of signature $(1, n - 1)$, so [07 Witt Index Of Quadrics](../07-WittIndexOfQuadrics/Proof.md) Theorem 2.3 gives $\mathrm{dc}_{\mathbb{R}}(e_2) = n$.) $\square$
