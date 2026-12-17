# Exact Determinantal Complexity of Homogeneous Quadratic Forms in Characteristic 2: Universal Formula, the Arf Invariant, and Imperfect-Field Separations

## Proofs

---

## 1. Proof of Theorem 1.1

First verify that $\mathrm{qrad}(q) = \{v \in \mathrm{rad}(B_q) : q(v) = 0\}$ is a linear subspace and that $q$ descends to a non-degenerate form $\bar{q}$ on $\overline{V} = V / \mathrm{qrad}(q)$. For $u, v \in \mathrm{qrad}(q)$ and $\lambda \in \mathbb{F}$, $u + v, \lambda u \in \mathrm{rad}(B_q)$, $q(u + v) = q(u) + q(v) + B_q(u, v) = 0$, and $q(\lambda u) = \lambda^2 q(u) = 0$. For any $v \in V$ and $w \in \mathrm{qrad}(q)$, $q(v + w) = q(v) + q(w) + B_q(v, w) = q(v)$, so $\bar{q}(\bar{v}) := q(v)$ is well-defined; if $\bar{v} \in \mathrm{qrad}(\bar{q})$, then $q(v) = 0$ and $B_q(v, u) = 0$ for all $u \in V$, so $v \in \mathrm{qrad}(q)$ and $\bar{v} = 0$.

**(1)** Choose a complementary subspace $U \subseteq V$ to $\mathrm{qrad}(q)$, so $V = U \oplus \mathrm{qrad}(q)$, $\dim_{\mathbb{F}} U = R_{\mathrm{eff}}$, and $(U, q|_U) \cong (\overline{V}, \bar{q})$ has total-singularity index $\nu$. Set $W := \bigcap_{i=1}^k \ker(p_i|_U) \subseteq U$. Then $\dim_{\mathbb{F}} W \ge R_{\mathrm{eff}} - k$, and since every $p_i|_U$ vanishes identically on $W$, $q|_W = \sum_{i=1}^k (p_i|_W)(r_i|_W) \equiv 0$. Thus $W$ is totally singular in $(U, q|_U)$, whence $R_{\mathrm{eff}} - k \le \dim_{\mathbb{F}} W \le \nu$, i.e., $k \ge R_{\mathrm{eff}} - \nu$.

**(2)** Let $q(\mathbf{x}) = \det(L_0 + L_1(\mathbf{x}))$ with $L_0 + L_1(\mathbf{x}) \in M_m(\mathbb{F}[\mathbf{x}])$ and $r := \mathrm{rank}(L_0)$. Applying invertible scalar row and column operations (which scale $q$ by a nonzero scalar in $\mathbb{F}^\times$, preserving $R_{\mathrm{eff}}$ and $\nu$), we may assume $L_0 = \mathrm{diag}(I_r, 0_{m-r})$ and $L = \begin{pmatrix} I_r + A & B \\ C & E \end{pmatrix}$ with $A, B, C, E$ homogeneous linear. Every step below is characteristic-free:
- If $r = m$, then $q(0) = \det(I_m) = 1 \neq 0$, impossible.
- If $r \le m - 3$, every Leibniz term uses at least $m - r \ge 3$ entries from the last $m - r$ rows (all of degree $1$), so the degree-$2$ part vanishes, impossible.
- If $r = m - 2$, the degree-$2$ part is $\det(E) = e_{11} e_{22} + e_{12} e_{21}$ (a sum of $2$ linear products), so Part (1) forces $R_{\mathrm{eff}} - \nu \le 2$, contradicting $R_{\mathrm{eff}} - \nu \ge 3$.
- Hence $r = m - 1$. In $\mathbb{F}[[\mathbf{x}]]$, $(I_{m-1} + A)^{-1} = I_{m-1} - A + O(\mathbf{x}^2)$ and $\det(I_{m-1} + A) = 1 + \mathrm{tr}(A) + O(\mathbf{x}^2)$, so the Schur complement gives
  $$q(\mathbf{x}) = \det(I_{m-1} + A)\bigl(E - C(I_{m-1} + A)^{-1} B\bigr) = E + \bigl(\mathrm{tr}(A) E - C B\bigr) + O(\mathbf{x}^3).$$
  Matching degree $1$ forces $E = 0$, and matching degree $2$ gives $q = -C B = \sum_{i=1}^{m-1} c_i b_i$ (a sum of $m - 1$ linear products). Part (1) yields $m - 1 \ge R_{\mathrm{eff}} - \nu$, i.e., $m \ge R_{\mathrm{eff}} - \nu + 1$. $\square$

---

## 2. Proof of Lemma 2.1 and Theorem 2.2

### Proof of Lemma 2.1

Let $W \subseteq \overline{V}$ be a maximal totally singular subspace ($\dim_{\mathbb{F}} W = \nu$). Note that $W$ is totally isotropic for $B_{\bar{q}}$ since $B_{\bar{q}}(w_1, w_2) = \bar{q}(w_1 + w_2) + \bar{q}(w_1) + \bar{q}(w_2) = 0$ for all $w_1, w_2 \in W$. If $w \in W \cap \mathrm{rad}(B_{\bar{q}})$, then $\bar{q}(w) = 0$ and $w \in \mathrm{rad}(B_{\bar{q}})$, so $w \in \mathrm{qrad}(\bar{q}) = \{0\}$; thus $W \cap \mathrm{rad}(B_{\bar{q}}) = \{0\}$.

Consequently, the linear map $W \to \overline{V}^*$, $w \mapsto B_{\bar{q}}(w, -)$, is injective, so for any basis $e_1, \dots, e_\nu$ of $W$ there exist $f_1, \dots, f_\nu \in \overline{V}$ satisfying $B_{\bar{q}}(e_i, f_j) = \delta_{ij}$. Define
$$\tilde{f}_i := f_i + \bar{q}(f_i) e_i + \sum_{j < i} B_{\bar{q}}(f_i, f_j) e_j \qquad (1 \le i \le \nu).$$
Direct computation in characteristic $2$ (using $\bar{q}(e_a) = 0$ and $B_{\bar{q}}(e_a, e_b) = 0$) yields:
- $B_{\bar{q}}(e_k, \tilde{f}_i) = B_{\bar{q}}(e_k, f_i) = \delta_{ki}$;
- $\bar{q}(\tilde{f}_i) = \bar{q}(f_i) + \bar{q}(f_i) B_{\bar{q}}(f_i, e_i) + \sum_{j < i} B_{\bar{q}}(f_i, f_j) B_{\bar{q}}(f_i, e_j) = \bar{q}(f_i) + \bar{q}(f_i) = 0$;
- for $k < i$, $B_{\bar{q}}(\tilde{f}_i, \tilde{f}_k) = B_{\bar{q}}(f_i, f_k) + B_{\bar{q}}(f_i, f_k) = 0$.

Therefore $U_H := \mathrm{span}\{e_1, \tilde{f}_1, \dots, e_\nu, \tilde{f}_\nu\} \cong H^{\oplus \nu}$ is non-singular of dimension $2\nu$ (so $2\nu \le R_{\mathrm{eff}}$), yielding the orthogonal decomposition $\overline{V} = U_H \oplus^\perp U_H^\perp$. Moreover, $U_{\mathrm{an}} := U_H^\perp$ is anisotropic (if $v \in U_H^\perp \setminus \{0\}$ satisfied $\bar{q}(v) = 0$, then $W \oplus \mathbb{F} v$ would be totally singular of dimension $\nu + 1$, contradicting maximality of $\nu$).

Inside $U_{\mathrm{an}}$, let $U_{\mathrm{rad}} := \mathrm{rad}(B_{\bar{q}}|_{U_{\mathrm{an}}})$ ($\dim = t$) and choose any complement $U_{\mathrm{ns}}$ so $U_{\mathrm{an}} = U_{\mathrm{ns}} \oplus^\perp U_{\mathrm{rad}}$. Because $B_{\bar{q}}|_{U_{\mathrm{ns}}}$ is a non-degenerate alternating bilinear form, $\dim U_{\mathrm{ns}} = 2m$ is even and $U_{\mathrm{ns}}$ admits a symplectic basis giving $\bar{q}|_{U_{\mathrm{ns}}} = \sum_{j=1}^m (a_j x_j^2 + x_j y_j + b_j y_j^2)$ (with $a_j, b_j \neq 0$ by anisotropy). On $U_{\mathrm{rad}}$, $B_{\bar{q}} \equiv 0$, so $\bar{q}|_{U_{\mathrm{rad}}} = \sum_{\ell=1}^t c_\ell z_\ell^2$ ($c_\ell \neq 0$). If $\mathbb{F}$ is perfect, every $c_\ell = \gamma_\ell^2$ is a square, so $\sum_{\ell=1}^t c_\ell z_\ell^2 = (\sum_{\ell=1}^t \gamma_\ell z_\ell)^2$; anisotropy then forces $t \le 1$. $\square$

### Proof of Theorem 2.2

**Case 1: $1 \le R_{\mathrm{eff}} - \nu \le 2$.** Universally $\mathrm{dc}_{\mathbb{F}}(q) \ge \deg(q) = 2$. Since $2\nu \le R_{\mathrm{eff}}$ and $R_{\mathrm{eff}} - \nu \le 2$, we have $\nu \le 2$, leaving five pairs $(R_{\mathrm{eff}}, \nu) \in \{(1, 0), (2, 0), (2, 1), (3, 1), (4, 2)\}$. By Lemma 2.1, every such form reduces to one of six canonical forms, each with an explicit $2 \times 2$ determinantal representation over $\mathbb{F}$ (using $-1 = +1$ in $\mathrm{char}(\mathbb{F}) = 2$):
- $(1, 0)$: $c z^2 = \det\begin{pmatrix} c z & 0 \\ 0 & z \end{pmatrix}$;
- $(2, 0)$, $(m, t) = (1, 0)$: $a x^2 + x y + b y^2 = \det\begin{pmatrix} x & b y \\ y & a x + y \end{pmatrix}$;
- $(2, 0)$, $(m, t) = (0, 2)$ (imperfect): $c_1 z_1^2 + c_2 z_2^2 = \det\begin{pmatrix} c_1 z_1 & c_2 z_2 \\ z_2 & z_1 \end{pmatrix}$;
- $(2, 1)$: $x y = \det\begin{pmatrix} x & 0 \\ 0 & y \end{pmatrix}$;
- $(3, 1)$: $x y + c z^2 = \det\begin{pmatrix} x & c z \\ z & y \end{pmatrix}$;
- $(4, 2)$: $x_1 y_1 + x_2 y_2 = \det\begin{pmatrix} x_1 & x_2 \\ y_2 & y_1 \end{pmatrix}$.

Thus $\mathrm{dc}_{\mathbb{F}}(q) = 2$ whenever $1 \le R_{\mathrm{eff}} - \nu \le 2$.

**Case 2: $R_{\mathrm{eff}} - \nu \ge 3$.** Theorem 1.1(2) gives $\mathrm{dc}_{\mathbb{F}}(q) \ge R_{\mathrm{eff}} - \nu + 1$. For the upper bound, in the decomposition of Lemma 2.1 each $2$-plane summand writes as $a_j x_j^2 + x_j y_j + b_j y_j^2 = x_j(a_j x_j + y_j) + (b_j y_j) y_j$ ($2$ products), each hyperbolic plane $u_i v_i$ is $1$ product, and each diagonal term $c_\ell z_\ell^2 = (c_\ell z_\ell) z_\ell$ is $1$ product, expressing $q$ as a sum of $k := \nu + 2m + t = R_{\mathrm{eff}} - \nu$ products $\sum_{i=1}^k p_i r_i$ of homogeneous linear forms. The $(k + 1) \times (k + 1)$ arrowhead matrix
$$M(\mathbf{x}) := \begin{pmatrix} I_k & \mathbf{r}(\mathbf{x}) \\ \mathbf{p}(\mathbf{x})^T & 0 \end{pmatrix}$$
satisfies $\det(M(\mathbf{x})) = -\sum_{i=1}^k p_i(\mathbf{x}) r_i(\mathbf{x}) = q(\mathbf{x})$ in characteristic $2$, proving $\mathrm{dc}_{\mathbb{F}}(q) \le k + 1 = R_{\mathrm{eff}} - \nu + 1$. $\square$

---

## 3. Proof of Corollaries 3.1 and 3.2

### Proof of Corollary 3.1

**(1)** Over an algebraically closed field $\overline{\mathbb{F}}$ of characteristic $2$, every quadratic polynomial $a \tau^2 + \tau + b = 0$ has a root in $\overline{\mathbb{F}}$, so every $2$-plane $a x^2 + x y + b y^2$ is isotropic and splits as $H$. Thus $m = 0$ and $t \in \{0, 1\}$ in Lemma 2.1, giving $\nu_{\overline{\mathbb{F}}}(q) = \lfloor R_{\mathrm{eff}}/2 \rfloor$ and $R_{\mathrm{eff}} - \nu_{\overline{\mathbb{F}}}(q) = \lceil R_{\mathrm{eff}}/2 \rceil$.

**(2)** Over $\mathbb{F}_{2^a}$, non-singular quadratic forms of even dimension $2s$ are classified up to isometry by their Arf invariant $\mathrm{Arf}(q) \in \mathbb{F}_2$: if $\mathrm{Arf}(q) = 0$ then $q \cong H^{\oplus s}$ ($\nu = s$, $R_{\mathrm{eff}} - \nu = s$), while if $\mathrm{Arf}(q) = 1$ then $q \cong H^{\oplus (s-1)} \oplus (x^2 + x y + \alpha y^2)$ with $\mathrm{Tr}_{\mathbb{F}_{2^a}/\mathbb{F}_2}(\alpha) = 1$ ($\nu = s - 1$, $R_{\mathrm{eff}} - \nu = s + 1$). Substituting into Theorem 2.2 yields the stated formula.

**(3)** Since $\mathbb{F}_{2^a}$ is perfect, Lemma 2.1 gives $t = 1$ for odd $R_{\mathrm{eff}} = 2s + 1$, so after scaling the last variable $q \cong q_{\mathrm{ns}} \oplus z^2$. If $\mathrm{Arf}(q_{\mathrm{ns}}) = 1$, then its anisotropic plane $x^2 + x y + \alpha y^2$ together with $z^2$ has the nontrivial singular vector $(0, 1, \sqrt{\alpha})$ (as $\alpha + (\sqrt{\alpha})^2 = 0$), splitting off an additional hyperbolic plane. Hence $\nu_{\mathbb{F}_{2^a}}(q) = s$ in all cases, giving $R_{\mathrm{eff}} - \nu = s + 1 = \lceil R_{\mathrm{eff}}/2 \rceil$ and $\mathrm{dc}_{\mathbb{F}_{2^a}}(q) = \mathrm{dc}_{\overline{\mathbb{F}}_2}(q)$. $\square$

### Proof of Corollary 3.2

Suppose $f_0^2 + \sum_{i=1}^r t_i f_i^2 = 0$ with $f_0, \dots, f_r \in \mathbb{F}_2[t_1, \dots, t_r]$. Every monomial appearing in $f_0^2$ has even exponent in every $t_j$, whereas every monomial appearing in $t_i f_i^2$ has odd exponent in $t_i$ and even exponent in all $t_j$ ($j \neq i$). Hence distinct summands share no monomials, forcing $f_0 = \cdots = f_r = 0$. Therefore $q$ is anisotropic over $\mathbb{F} = \mathbb{F}_2(t_1, \dots, t_r)$ with $\mathrm{qrad}(q) = \{0\}$, $R_{\mathrm{eff}}(q) = r + 1 \ge 3$, and $\nu_{\mathbb{F}}(q) = 0$, so Theorem 2.2 gives $\mathrm{dc}_{\mathbb{F}}(q) = r + 2$. Over $\overline{\mathbb{F}}$, $q = (z_0 + \sum_{i=1}^r \sqrt{t_i} z_i)^2$ has $R_{\mathrm{eff}} = 1$, so $\mathrm{dc}_{\overline{\mathbb{F}}}(q) = 2$. $\square$
