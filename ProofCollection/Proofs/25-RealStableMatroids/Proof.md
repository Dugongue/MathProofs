# Real Determinantal Complexity of Real-Stable and Lorentzian Polynomials, Matroid Basis Polynomials, and the Standard Immanant

## Proofs

---

## 1. Proof of Theorem 1

**(1)** Since $f$ is real-stable with $f > 0$ on $\mathbb{R}_{>0}^n$, its open hyperbolicity cone $C(f)$ contains $\mathbb{R}_{>0}^n$ and is convex by Gårding's theorem (1959). At a regular boundary zero $p \in \partial C(f)$ ($\nabla f(p) \ne 0$), $\nabla f(p)$ points into $C(f)$ and the supporting hyperplane $\{p + w : \nabla f(p) \cdot w = 0\}$ is disjoint from the open convex cone $C(f)$. Since $f$ changes sign across the smooth hypersurface $\partial C(f)$ near $p$, in a neighborhood $U$ of $p$ we have $U \cap \{f > 0\} = U \cap C(f)$. Thus for every $v \in \ker(\nabla f(p))$ and all sufficiently small $t \in \mathbb{R}$, $p + t v \notin C(f) \implies f(p + t v) \le 0$. Taylor expansion $f(p + t v) = \frac{1}{2} t^2 v^T H_f(p) v + O(t^3) \le 0$ forces $v^T H_f(p) v \le 0$. Because $\ker(\nabla f(p))$ has codimension $1$, Cauchy's interlacing theorem yields $n_+(H_f(p)) \le 1$.

**(2)** For multiaffine real-stable $f(x) = x_1 g(x_{\setminus 1}) + h(x_{\setminus 1})$ with $g = \partial_1 f \not\equiv 0$, we have $g > 0$ on $\mathbb{R}_{>0}^{n-1}$, so $p(a) = (-h(a_{\setminus 1})/g(a_{\setminus 1}), a_2, \dots, a_n)$ is well-defined with $f(p(a)) = 0$ and $\partial_1 f(p(a)) = g(a_{\setminus 1}) > 0$. For all $t > 0$, $f(p(a) + t e_1) = t g(a_{\setminus 1}) > 0$, and for $t > h(a_{\setminus 1})/g(a_{\setminus 1})$ we have $p(a) + t e_1 \in \mathbb{R}_{>0}^n \subset C(f)$; hence the open ray $\{p(a) + t e_1 : t > 0\}$ lies in $C(f)$, proving $p(a) \in \partial C(f)$. Moreover, $e_1^T H_f(p(a)) e_1 = \partial_1^2 f(p(a)) = 0$, while $H_f(p(a)) e_1 = (0, \nabla g(a_{\setminus 1})) \ne 0$ (by Euler's identity $a_{\setminus 1}\cdot \nabla g(a_{\setminus 1}) = (d - 1) g(a_{\setminus 1}) > 0$ since $d \ge 2$). Because any negative semidefinite matrix $H \preceq 0$ with $e_1^T H e_1 = 0$ satisfies $H e_1 = 0$, $H_f(p(a))$ cannot be negative semidefinite, forcing $n_+(H_f(p(a))) = 1$ and $\operatorname{rank} H_f(p(a)) \ge 2$.

**(3)–(4)** By [11 Witt Index Hessian Bounds](../11-WittIndexHessianBounds/Proof.md) Theorem 2.1(1), at any regular zero $p$, $\mathrm{dc}_{\mathbb{R}}(f) \ge R - \nu_{\mathbb{R}}(q_p) = \max(n_+, n_-) \ge R - 1$. Part (4) is the immediate contrapositive of (2). $\square$

---

## 2. Proof of Theorem 2

**(1)** At any regular zero $p$ of $f_M(x) = \det(M(x))$ ($M(x) \in \mathrm{Sym}_d(\mathbb{R}[x])$), $M(p)$ has corank $1$ (if corank $\ge 2$, then $\nabla f_M(p) = 0$). In an orthonormal eigenbasis of $M(p)$ where $M(p) = \operatorname{diag}(0, \mu_2, \dots, \mu_d)$ with $\gamma := \mu_2 \cdots \mu_d \ne 0$, expanding $\det(M(p) + M(y))$ to second order in $y \in \mathbb{R}^n$ gives
$$q_p(y) = \frac{1}{2} y^T H_{f_M}(p) y = \gamma\left(M(y)_{11}\sum_{j=2}^d \frac{M(y)_{jj}}{\mu_j} - \sum_{j=2}^d \frac{M(y)_{1j}^2}{\mu_j}\right).$$
This quadratic form depends on $y$ only through the $d + 1$ linear functionals $M(y)_{11}, \dots, M(y)_{1d}$ and $\sum_{j=2}^d \mu_j^{-1} M(y)_{jj}$, proving $\operatorname{rank} H_{f_M}(p) \le d + 1$. Moreover, $\max(n_+, n_-) \le \mathrm{dc}_{\mathbb{R}}(f_M) \le d$ follows from [11 Witt Index Hessian Bounds](../11-WittIndexHessianBounds/Proof.md) Theorem 2.1(1). Direct exact evaluation at $p(\mathbf{1})$ for $K_4$ ($16$ trees), $K_5$ ($125$ trees), and $K_{3,3}$ ($81$ trees) confirms $\operatorname{sig} = (1, 3), (1, 4), (1, 5)$ respectively, proving $\mathrm{dc}_{\mathbb{R}}(f_{M(G)}) = V - 1$ sharply.

**(2)–(3)** Direct exact evaluation of $H_{f_{F_7}}(p(\mathbf{1}))$ ($28$ bases, $n = 7, d = 3$) and $H_{f_{V_8}}(p(\mathbf{1}))$ ($65$ bases, $n = 8, d = 4$) gives full rank with exact signatures $(3, 4)$ and $(1, 7)$ respectively. Applying Theorem 1(4) and [11 Witt Index Hessian Bounds](../11-WittIndexHessianBounds/Proof.md) Theorem 2.1(1) proves $f_{F_7}$ is not real-stable, $\mathrm{dc}_{\mathbb{R}}(f_{F_7}) \ge 4$, and $\mathrm{dc}_{\mathbb{R}}(f_{V_8}) \ge 7$. $\square$

---

## 3. Proof of Theorem 3

**(1)** By character orthogonality, $\mathrm{imm}_{(n-1, 1)}(J_n) = \sum_{\sigma \in S_n}(\operatorname{fix}(\sigma) - 1) = n! - n! = 0$. For the $(i, j)$-th partial derivative at $J_n$, summing $\operatorname{fix}(\sigma) - 1$ over $S_{ij} := \{\sigma \in S_n : \sigma(i) = j\}$ ($|S_{ij}| = (n - 1)!$) gives $\sum_{\tau \in S_{n-1}}\operatorname{fix}(\tau) = (n - 1)! > 0$ when $i = j$, and $(n - 2)(n - 2)! - (n - 1)! = -(n - 2)!$ when $i \ne j$ (since each $m \notin \{i, j\}$ is fixed by $(n - 2)!$ elements of $S_{ij}$ while neither $i$ nor $j$ is fixed). Hence $\nabla \mathrm{imm}_{(n-1, 1)}(J_n) \ne 0$ and $J_n$ is a regular real zero.

**(2)** For $i \ne k$ and $j \ne \ell$, $H_{(i,j),(k,\ell)} = \sum_{\sigma(i) = j,\, \sigma(k) = \ell}(\operatorname{fix}(\sigma) - 1)$. Counting fixed points among the remaining $n - 2$ indices yields $\widetilde{H} := H / (n - 3)!$ with entries (for $i \ne k, j \ne \ell$):
$$\widetilde{H}_{(i,j),(k,\ell)} = \begin{cases} 2(n - 2) & \text{if } i = j \text{ and } k = \ell, \\ n - 3 & \text{if } (i = j, k \ne \ell) \text{ or } (i \ne j, k = \ell), \\ 0 & \text{if } i = \ell \text{ and } k = j, \\ -1 & \text{if } (i = \ell, k \ne j) \text{ or } (k = j, i \ne \ell), \\ -2 & \text{if } i, j, k, \ell \text{ are pairwise distinct}, \end{cases}$$
and $0$ whenever $i = k$ or $j = \ell$. Because $\widetilde{H}$ commutes with conjugation $X \mapsto P_\sigma X P_\sigma^T$ ($\sigma \in S_n$), $M_n(\mathbb{R})$ splits into four pairwise orthogonal $\widetilde{H}$-invariant subspaces:
- **Trivial subspace** $\mathcal{V}_{\mathrm{triv}} = \operatorname{span}\{I_n, J_n - I_n\}$ ($\dim = 2$): in the orthonormal basis $\{n^{-1/2} I_n,\; (n(n-1))^{-1/2}(J_n - I_n)\}$,
  $$T_{\mathrm{triv}} = \begin{pmatrix} 2(n - 1)(n - 2) & \sqrt{n - 1}(n - 2)(n - 3) \\ \sqrt{n - 1}(n - 2)(n - 3) & -2(n - 2)^2 \end{pmatrix},$$
  with $\det(T_{\mathrm{triv}}) = -(n - 2)^2(n - 1)^3 < 0$ for all $n \ge 3$ ($1$ positive, $1$ negative eigenvalue).
- **Skew-symmetric standard subspace** $\mathcal{V}_{\mathrm{skew}} = \{(v_i - v_j)_{i \ne j} : \sum_i v_i = 0\}$ ($\dim = n - 1$): $\widetilde{H}|_{\mathcal{V}_{\mathrm{skew}}} = +(n - 2) I$ ($n - 1$ positive eigenvalues).
- **Symmetric standard subspace** $\mathcal{V}_{\mathrm{sym}}$ ($\dim = 2(n - 1)$, spanned for each zero-sum unit vector $v \in \mathbb{R}^n$ by $\operatorname{diag}(v)$ and $(2(n-2))^{-1/2}(v_i + v_j)_{i \ne j}$): on each of the $n - 1$ orthogonal copies,
  $$T_{\mathrm{std}} = \begin{pmatrix} -2(n - 2) & -(n - 3)\sqrt{2(n - 2)} \\ -(n - 3)\sqrt{2(n - 2)} & 3n - 8 \end{pmatrix},$$
  with $\det(T_{\mathrm{std}}) = -2(n - 2)(n^2 - 3n + 1) < 0$ for *all* $n \ge 3$ (contributing $n - 1$ positive and $n - 1$ negative eigenvalues for every $n \ge 3$).
- **Doubly-centered off-diagonal complement** $\mathcal{V}_\perp = \{X \in M_n(\mathbb{R}) : X_{ii} = 0,\; \sum_j X_{ij} = \sum_i X_{ij} = 0\}$ ($\dim = n^2 - 3n + 1$): for every $X \in \mathcal{V}_\perp$ and $i \ne j$,
  $$(\widetilde{H} X)_{ij} = -\sum_{\ell \ne i, j} X_{j\ell} - \sum_{k \ne i, j} X_{ki} - 2\sum_{\substack{k, \ell \notin \{i, j\} \\ k \ne \ell}} X_{k\ell} = X_{ji} + X_{ji} - 2(X_{ij} + X_{ji}) = -2 X_{ij},$$
  so $\widetilde{H}|_{\mathcal{V}_\perp} = -2 I$ ($n^2 - 3n + 1$ negative eigenvalues).

Summing for all $n \ge 3$: $n_+ = 1 + (n - 1) + (n - 1) = 2n - 1$ and $n_- = 1 + (n - 1) + (n^2 - 3n + 1) = (n - 1)^2$ ($n_+ + n_- = n^2$). Applying [11 Witt Index Hessian Bounds](../11-WittIndexHessianBounds/Proof.md) Theorem 2.1(1) gives $\mathrm{dc}_{\mathbb{R}}(\mathrm{imm}_{(n-1, 1)}) \ge \max(2n - 1, (n - 1)^2)$. $\square$
