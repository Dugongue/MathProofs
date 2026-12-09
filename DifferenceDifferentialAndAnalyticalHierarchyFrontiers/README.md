# Analytical-Hierarchy Completeness of Difference-Differential and Partial Differential Equations, and the Formal-vs.-Convergent Power Series Dichotomy

This document establishes three suites of unconditional decidability- and complexity-frontier theorems for algebraic differential, difference-differential, and partial differential equations over complex and real function rings:

1. **Exact $\Sigma^1_1$-Completeness of One-Variable Difference-Differential Equations (Section 1):**
   - Adjoining the single unit shift $\sigma(f)(z) = f(z+1)$ to first-order algebraic ODEs over $\mathbb{Z}[z]$ jumps the complexity of solvability completely out of the arithmetical hierarchy to **$\Sigma^1_1$-hardness** across the entire sandwich $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C})$ (with $\sigma$ applied to a single unknown and no transcendental constants).
   - Matching $\Sigma^1_1$ upper bounds establish **exact $\Sigma^1_1$-completeness** of $\mathrm{H10}^{\mathrm{diff},\sigma}(R; z)$ for all six canonical rings $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$, $\mathcal{O}(\mathbb{C})$, $C^\omega(\mathbb{R}, \mathbb{R})$, $C^\omega(\mathbb{R}, \mathbb{C})$, $C^\infty(\mathbb{R}, \mathbb{R})$, and $C^\infty(\mathbb{R}, \mathbb{C})$—in sharp contrast to $\Sigma^0_1$-complete $\mathrm{H10}^{\mathrm{diff},\sigma}(\mathbb{C}[z]; z)$.
   - For the four analytic rings and $C^\infty(\mathbb{R}, \mathbb{R})$, even **single-equation** first-order difference-differential solvability is $\Sigma^1_1$-complete.

2. **Exact $\Sigma^1_1$-Completeness of Pure Two-Variable PDEs and $\Sigma^0_3$-Hardness of Pure One-Variable ODEs (Section 2):**
   - Using the first-order transport equation $\partial_1 U = \partial_2 U$ to implement the unit shift $\sigma$ purely differentially, we prove that **pure first-order algebraic PDEs** over $\mathbb{Z}[z_1, z_2]$ (with no shift operator) are **$\Sigma^1_1$-hard** across $\mathcal{O}_{\mathbb{R}}(\mathbb{C}^2) \subseteq R \subseteq C^\infty(\mathbb{R}^2, \mathbb{C})$ and **exact $\Sigma^1_1$-complete** for $\mathcal{O}_{\mathbb{R}}(\mathbb{C}^2)$, $\mathcal{O}(\mathbb{C}^2)$, $C^\omega(\mathbb{R}^2, \mathbb{R})$, $C^\omega(\mathbb{R}^2, \mathbb{C})$, $C^\infty(\mathbb{R}^2, \mathbb{R})$, and $C^\infty(\mathbb{R}^2, \mathbb{C})$ (including single-equation solvability for the four analytic rings and $C^\infty(\mathbb{R}^2, \mathbb{R})$).
   - For **pure one-variable algebraic ODEs** (no shift, no second variable), coupling the constant-free $\pm\sin(\pi z)$ gadget with a $\mathbb{Z}_{\ge 0}$-valued constant parameter lifts the lower bound across $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C})$ from $\Pi^0_2$-hard to **$\Sigma^0_3$-hard** (including single-equation solvability for the four analytic rings and $C^\infty(\mathbb{R}, \mathbb{R})$).

3. **Complete Resolution of the Local Power Series Germ Frontier: Convergent vs. Formal Dichotomy (Section 3):**
   - A **2-equation** first-order linear Euler irregular-singularity ODE $c' = 0$, $z^2 u' - (1 + c z) u = -z$ defines $\mathbb{Z}_{\ge 1}$ simultaneously across every differential ring $\mathbb{Z}[z] \subseteq R \subseteq \mathbb{C}\{z\}$ (and every Gevrey-$s$ ring $\mathbb{C}[[z]]_s$ with $0 \le s < 1$), proving that **$\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}\{z\}; z)$** (as well as $\mathbb{R}\{x\}$, $\mathbb{Q}\{z\}$, $\mathbb{C}[[z]]_{\mathrm{alg}}$, and $\mathcal{O}(U)$ for every open $U \ni 0$) is **undecidable and $\Sigma^0_1$-hard**. A linear $(N+1)$-equation generalization extends $\Sigma^0_1$-hardness to every finite Gevrey class $\mathbb{C}[[z]]_s$ ($0 \le s < \infty$).
   - Conversely, by $\mathrm{ACF}_0$-compactness, $\mathrm{H10}^{\mathrm{PDE}}(K[[z_1, \dots, z_m]]; z_1, \dots, z_m) \in \Pi^0_1$ for every algebraically closed field $K$ of characteristic $0$ with $\operatorname{trdeg}_{\mathbb{Q}}(K) \ge \aleph_0$ (in particular $K = \mathbb{C}$) and every $m \ge 1$. Hence **neither $\mathbb{Z}_{\ge 0}$ nor $\mathbb{Z}$ is existentially definable (Diophantine)** in $(\mathbb{C}[[z_1, \dots, z_m]], \partial_1, \dots, \partial_m; \mathbf{z})$ for any $m \ge 1$. Combined with Denef–Lipshitz (1984), this yields a sharp one-variable dichotomy: $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]; z)$ is **decidable**, whereas $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}\{z\}; z)$ is **$\Sigma^0_1$-hard**.
   - In $m \ge 9$ variables, a **single linear PDE** $\prod_{j=1}^m (1 - z_j) P(\theta_1, \dots, \theta_m) u = 1$ ($\theta_j = z_j \partial_j$) proves **exact $\Pi^0_1$-completeness** of $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, \dots, z_m]]; \mathbf{z})$, while combining it with the 2-equation Euler ODE proves **$\Sigma^0_2$-hardness** of $\mathrm{H10}^{\mathrm{PDE}}(R; \mathbf{z})$ across $\mathcal{O}_{\mathbb{R}}(\mathbb{D}^m) \subseteq R \subseteq \mathbb{C}\{z_1, \dots, z_m\}$, strictly separating convergent from formal multivariable PDE solvability.

Status tags denote:
- **`[PROVED]`**: proved completely and self-containedly herein;
- **`[PROVED-MOD-CITED]`**: proved completely herein modulo explicitly named theorems (Matiyasevich's / DPRM theorem, Kleene's $\Sigma^1_1$ normal form theorem, Weierstrass's interpolation theorem, Lagrange's four-square theorem, Jones's 9-variable universal Diophantine theorem, and Denef–Lipshitz (1984));
- **`[OPEN]`**: open problem.

---

## 0. Preliminaries: Two Constant-Free First-Order ODE Gadgets

For self-containedness, we recall two finite first-order algebraic ODE systems over $\mathbb{Z}[z]$:

1. **The $\mathbb{Z}_{\ge 0}$-constant gadget $\mathcal{N}(c, u, v)$:**
   $$c' = 0, \qquad z u' = c u, \qquad u - 1 = (z - 1) v. \tag{0.1}$$
   In every differential ring $\mathbb{Z}[z] \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C})$ (with $D = \frac{d}{dx}$), there exist $u, v \in R$ solving (0.1) if and only if $c \equiv n \in \mathbb{Z}_{\ge 0}$, with polynomial witness $(u, v) = (z^n, \sum_{j=0}^{n-1} z^j) \in \mathbb{Z}[z]^2$. Indeed, $c' = 0$ gives $c \equiv \gamma \in \mathbb{C}$, $u(1) = 1$, and $(x^{-\gamma} u(x))' = 0$ on $(0, 1]$ gives $u(x) = x^\gamma$, whose $k$-th derivative at $0^+$ diverges for $k = \max(0, \lfloor \operatorname{Re}\gamma \rfloor + 1)$ whenever $\gamma \notin \mathbb{Z}_{\ge 0}$.

2. **The $\pm\pi$ / $\pm\sin(\pi z)$ gadget $\mathcal{S}(\omega, \tilde{\omega}, c, s, C, S, w_0, w_1, w_2, u_0, u_1, h)$:**
   $$\begin{aligned}
   &\omega' = 0, \qquad \omega \tilde{\omega} = 1, \\
   &c' = -\omega s, \qquad s' = \omega c, \qquad c - 1 = z w_0, \qquad s = z w_1, \qquad s = (z - 1) w_2, \\
   &C' = -2\omega z S, \qquad S' = 2\omega z C, \qquad C - 1 = z u_0, \qquad S = z u_1, \qquad S = s h.
   \end{aligned} \tag{0.2}$$
   Let $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) := \{f \in \mathcal{O}(\mathbb{C}) : f(\mathbb{R}) \subseteq \mathbb{R}\}$, viewed as a subring of $C^\infty(\mathbb{R}, \mathbb{C})$ via restriction to $\mathbb{R}$. In every differential ring $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C})$, every solution of (0.2) satisfies $\omega \equiv \pm\pi$ and $s(x) = \pm\sin(\pi x)$ (since $(c \pm i s)' = \pm i \omega (c \pm i s)$ with initial value $1$ gives $s(x) = \sin(\omega x)$, $s(1) = 0$ gives $\omega = \pi k$ for $k \in \mathbb{Z} \setminus \{0\}$, $S(x) = \sin(\pi k x^2)$, and $S(1/k) = s(1/k) h(1/k) = 0$ forces $\sin(\pi/k) = 0$, hence $k = \pm 1$); conversely, $\omega = \pi$, $s(z) = \sin(\pi z)$, $S(z) = \sin(\pi z^2)$, and the removable-singularity quotients solve (0.2) in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$.

3. **The integer-valued-on-$\mathbb{Z}$ gadget $\mathcal{I}_{\omega, s}(f)$:**
   Given $(\omega, s)$ solving (0.2), introduce unknowns $(a_f, b_f, \tilde{f}, C_f, S_f, p_f, q_f, r_f)$ (plus auxiliary unknowns for $\mathcal{N}(a_f)$ and $\mathcal{N}(b_f)$) subject to
   $$\begin{aligned}
   &\mathcal{N}(a_f), \qquad \mathcal{N}(b_f), \qquad f - (a_f - b_f) = z \tilde{f}, \\
   &C_f' = -\omega f' S_f, \qquad S_f' = \omega f' C_f, \qquad C_f - 1 = z p_f, \qquad S_f = z q_f, \qquad S_f = s r_f.
   \end{aligned} \tag{0.3}$$
   In $C^\infty(\mathbb{R}, \mathbb{C})$, any solution has $f(0) = a_f - b_f \in \mathbb{Z}$ and $(C_f \pm i S_f)' = \pm i \omega f' (C_f \pm i S_f)$ with initial value $1$ at $0$, so $S_f(x) = \sin(\omega(f(x) - f(0)))$. Evaluating $S_f = s r_f$ at every $n \in \mathbb{Z}$ gives $\sin(\pm\pi(f(n) - f(0))) = 0$, forcing **$f(n) \in \mathbb{Z}$ for all $n \in \mathbb{Z}$**. Conversely, any $f \in \mathcal{O}_{\mathbb{R}}(\mathbb{C})$ with $f(\mathbb{Z}) \subseteq \mathbb{Z}$ satisfies (0.3) in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$ via $C_f(z) = \cos(\pi(f(z) - f(0)))$, $S_f(z) = \sin(\pi(f(z) - f(0)))$, and the removable-singularity quotients $p_f, q_f, r_f \in \mathcal{O}_{\mathbb{R}}(\mathbb{C})$. When $f(0) = 0$ is additionally required, we replace $\mathcal{N}(a_f), \mathcal{N}(b_f), f - (a_f - b_f) = z \tilde{f}$ by the single equation $f = z \tilde{f}$ and denote this zero-anchored variant by $\mathcal{I}^0_{\omega, s}(f)$.

---

## 1. Exact $\Sigma^1_1$-Completeness of One-Variable Algebraic Difference-Differential Equations

Let $(R, D, \sigma)$ be a commutative difference-differential ring with distinguished element $z \in R$ satisfying $D(z) = 1$ and $\sigma(z) = z + 1$. Denote by $\mathrm{H10}^{\mathrm{diff},\sigma}(R; z)$ the decision problem: given a finite system of algebraic difference-differential equations over $\mathbb{Z}[z]$,
$$P_j\bigl(z, \mathbf{u}, \mathbf{u}', \dots, \mathbf{u}^{(r)}, \sigma(\mathbf{u}), \dots, \sigma^k(\mathbf{u}), \dots\bigr) = 0 \qquad (1 \le j \le m),$$
decide whether there exists $\mathbf{u} \in R^n$ satisfying all equations in $R$.

### 1.1 Analytical Upper Bounds ($\Sigma^1_1$-Membership)

**Lemma 1.1 ($\Sigma^1_1$ Upper Bound for Canonical Analytic and Smooth Function Rings) `[PROVED]`.**
*Let $d \ge 1$. For each of the six rings*
$$R \in \bigl\{\mathcal{O}_{\mathbb{R}}(\mathbb{C}^d),\; \mathcal{O}(\mathbb{C}^d),\; C^\omega(\mathbb{R}^d, \mathbb{R}),\; C^\omega(\mathbb{R}^d, \mathbb{C}),\; C^\infty(\mathbb{R}^d, \mathbb{R}),\; C^\infty(\mathbb{R}^d, \mathbb{C})\bigr\},$$
*equipped with partial derivatives $\partial_1, \dots, \partial_d$ and coordinate unit shifts $\sigma_j(f)(z) = f(z + e_j)$, the solvability problem $\mathrm{H10}^{\mathrm{PDE},\boldsymbol{\sigma}}(R; z_1, \dots, z_d)$ belongs to $\Sigma^1_1$.*

*Proof.*
Represent each complex number $w = x + i y \in \mathbb{C}$ by a pair of fast Cauchy sequences of rationals $((p_k), (q_k)) \in (\mathbb{Q}^{\mathbb{N}})^2$ satisfying $|p_k - p_\ell| \le 2^{-\min(k,\ell)}$ and $|q_k - q_\ell| \le 2^{-\min(k,\ell)}$. In this coding, the ring operations on $\mathbb{C}$ are computable, and the relations $w = 0$, $\operatorname{Im}(w) = 0$, and $|w| \le B$ ($B \in \mathbb{Q}$) are $\Pi^0_1$ in the codes. Any countable array of complex numbers is therefore encoded by a single function $\eta \in \mathbb{N}^{\mathbb{N}}$.

- **Case 1: $R = \mathcal{O}(\mathbb{C}^d)$ (and $\mathcal{O}_{\mathbb{R}}(\mathbb{C}^d)$).**
  Encode $f \in \mathcal{O}(\mathbb{C}^d)$ by its Taylor coefficients $(a_\alpha)_{\alpha \in \mathbb{Z}_{\ge 0}^d} \in \mathbb{C}^{\mathbb{Z}_{\ge 0}^d}$. Entireness is the arithmetical ($\Pi^0_3$) condition
  $$\forall M \in \mathbb{Z}_{\ge 1}\; \exists N \in \mathbb{Z}_{\ge 0}\; \forall \alpha \in \mathbb{Z}_{\ge 0}^d\; \bigl(|\alpha| \ge N \implies |a_\alpha| \le M^{-|\alpha|}\bigr).$$
  Addition, Cauchy multiplication, and partial differentiation $\partial_j$ on Taylor coefficients are computable. For any entire $f$, the shifted function $\sigma_j(f)(z) = f(z + e_j) = \sum_\beta b_\beta z^\beta$ has Taylor coefficients given by the absolutely convergent series $b_\beta = \sum_{k \ge \beta_j} \binom{k}{\beta_j} a_{\beta + (k - \beta_j) e_j}$, so introducing the coefficient array $(b_\beta)$ and asserting convergence of the partial sums to $b_\beta$ for all $\beta$ is arithmetical. Equality of a difference-differential polynomial to $0$ is the arithmetical condition that every Taylor coefficient vanishes. For $\mathcal{O}_{\mathbb{R}}(\mathbb{C}^d)$, adjoin the arithmetical condition $\forall \alpha\, (\operatorname{Im}(a_\alpha) = 0)$. Thus existential solvability is $\Sigma^1_1$.

- **Case 2: $R = C^\infty(\mathbb{R}^d, \mathbb{C})$ (and $C^\infty(\mathbb{R}^d, \mathbb{R})$).**
  Encode $f \in C^\infty(\mathbb{R}^d, \mathbb{C})$ by the countable array $(c_{\alpha, q})_{\alpha \in \mathbb{Z}_{\ge 0}^d,\, q \in \mathbb{Q}^d}$ representing $(\partial^\alpha f(q))$. An array $(c_{\alpha, q})$ arises from a function $f \in C^\infty(\mathbb{R}^d, \mathbb{C})$ if and only if:
  1. For every $\alpha \in \mathbb{Z}_{\ge 0}^d$ and every $K \in \mathbb{Z}_{\ge 1}$, $q \mapsto c_{\alpha, q}$ is uniformly continuous on $[-K, K]^d \cap \mathbb{Q}^d$:
     $$\forall \varepsilon \in \mathbb{Q}_{>0}\; \exists \delta \in \mathbb{Q}_{>0}\; \forall q, q' \in [-K, K]^d \cap \mathbb{Q}^d\; \bigl(\|q - q'\|_\infty < \delta \implies |c_{\alpha, q} - c_{\alpha, q'}| \le \varepsilon\bigr).$$
     This guarantees a unique continuous extension $f_\alpha \in C(\mathbb{R}^d, \mathbb{C})$ for each $\alpha$.
  2. For every $\alpha \in \mathbb{Z}_{\ge 0}^d$, every $1 \le j \le d$, every $q \in \mathbb{Q}^d$, and every $h \in \mathbb{Q}_{>0}$, the 1D fundamental theorem of calculus holds along the rational segment from $q$ to $q + h e_j$, expressed via uniform Riemann-sum convergence:
     $$\forall \varepsilon \in \mathbb{Q}_{>0}\; \exists N_0 \in \mathbb{Z}_{\ge 1}\; \forall N \ge N_0\; \Bigl|c_{\alpha, q + h e_j} - c_{\alpha, q} - \frac{h}{N} \sum_{\ell=0}^{N-1} c_{\alpha + e_j, q + (\ell h / N) e_j}\Bigr| \le \varepsilon.$$
     By continuity of $f_\alpha$ and $f_{\alpha + e_j}$, this holds iff $f_\alpha(x + t e_j) - f_\alpha(x) = \int_0^t f_{\alpha + e_j}(x + s e_j)\, ds$ for all $x \in \mathbb{R}^d$ and $t \in \mathbb{R}$, i.e. $\partial_j f_\alpha = f_{\alpha + e_j}$ on $\mathbb{R}^d$, hence $f_0 \in C^\infty(\mathbb{R}^d, \mathbb{C})$ with $\partial^\alpha f_0 = f_\alpha$.

  Both (1) and (2) are arithmetical. Partial differentiation ($\alpha \mapsto \alpha + e_j$) and unit shifts ($q \mapsto q + e_j$) are computable index operations, and by continuity a polynomial relation holds identically on $\mathbb{R}^d$ iff it holds at every $q \in \mathbb{Q}^d$, which is arithmetical. For $C^\infty(\mathbb{R}^d, \mathbb{R})$, adjoin $\forall \alpha, q\, (\operatorname{Im}(c_{\alpha, q}) = 0)$. Thus existential solvability is $\Sigma^1_1$.

- **Case 3: $R = C^\omega(\mathbb{R}^d, \mathbb{C})$ (and $C^\omega(\mathbb{R}^d, \mathbb{R})$).**
  A function $f \in C^\infty(\mathbb{R}^d, \mathbb{C})$ belongs to $C^\omega(\mathbb{R}^d, \mathbb{C})$ if and only if it satisfies the Cauchy–Pringsheim bound:
  $$\forall K \in \mathbb{Z}_{\ge 1}\; \exists M \in \mathbb{Z}_{\ge 1}\; \forall \alpha \in \mathbb{Z}_{\ge 0}^d\; \forall q \in [-K, K]^d \cap \mathbb{Q}^d\; \bigl(|c_{\alpha, q}| \le M^{|\alpha| + 1} \alpha!\bigr), \tag{1.1}$$
  where $\alpha! = \alpha_1! \cdots \alpha_d!$. Indeed, if $f \in C^\omega(\mathbb{R}^d, \mathbb{C})$, then $f$ extends holomorphically to an open neighborhood $U \subseteq \mathbb{C}^d$ of $[-K, K]^d$; choosing $r > 0$ so that the closed polydisc $\overline{\Delta}(x, r) \subset U$ for all $x \in [-K, K]^d$ and letting $B := \sup |f|$ on the union of these polydiscs, Cauchy's integral formula gives $|\partial^\alpha f(x)| \le B \alpha! r^{-|\alpha|} \le M^{|\alpha|+1} \alpha!$ for $M = \lceil \max(B, r^{-1}, 1) \rceil$. Conversely, if (1.1) holds, then by continuity $|\partial^\alpha f(x)| \le M^{|\alpha|+1} \alpha!$ on $[-K, K]^d$; for any $x_0, x \in (-K, K)^d$ with $\|x - x_0\|_\infty < (2 d M)^{-1}$, the 1D integral Taylor remainder applied to $t \mapsto f(x_0 + t(x - x_0))$ at order $N$ is bounded by
  $$\frac{1}{N!} \sum_{|\alpha| = N} \frac{N!}{\alpha!} M^{N+1} \alpha! \|x - x_0\|_\infty^N = M \binom{N + d - 1}{d - 1} \bigl(M \|x - x_0\|_\infty\bigr)^N \le M (d M \|x - x_0\|_\infty)^N \le M 2^{-N} \longrightarrow 0,$$
  so $f$ equals its convergent multivariate Taylor series around $x_0$. Since (1.1) is arithmetical ($\Pi^0_3$), existential solvability in $C^\omega(\mathbb{R}^d, \mathbb{C})$ and $C^\omega(\mathbb{R}^d, \mathbb{R})$ is $\Sigma^1_1$. $\blacksquare$

---

### 1.2 $\Sigma^1_1$-Completeness Sandwich for One-Variable Difference-Differential Equations

**Theorem 1.2 ($\Sigma^1_1$-Completeness of One-Variable Algebraic Difference-Differential Equations) `[PROVED-MOD-CITED]`.**
1. *For every $\Sigma^1_1$ set $A \subseteq \mathbb{N}$, there is a computable map sending $e \in \mathbb{N}$ to a finite system $\mathcal{D}_e$ of first-order algebraic difference-differential equations over $\mathbb{Z}[z]$ (with the shift $\sigma$ applied to a single unknown $\alpha$ and no mixed $\sigma(u')$) such that, for **every** difference-differential ring $R$ with*
   $$\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C}),$$
   *$\mathcal{D}_e$ is solvable in $R$ if and only if $e \in A$.*
2. *Consequently, $\mathrm{H10}^{\mathrm{diff},\sigma}(R; z)$ is **$\Sigma^1_1$-hard** for every such $R$, and **exact $\Sigma^1_1$-complete** for all six canonical rings*
   $$\mathcal{O}_{\mathbb{R}}(\mathbb{C}),\quad \mathcal{O}(\mathbb{C}),\quad C^\omega(\mathbb{R}, \mathbb{R}),\quad C^\omega(\mathbb{R}, \mathbb{C}),\quad C^\infty(\mathbb{R}, \mathbb{R}),\quad C^\infty(\mathbb{R}, \mathbb{C}).$$
3. *For $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$, $\mathcal{O}(\mathbb{C})$, $C^\omega(\mathbb{R}, \mathbb{R})$, $C^\omega(\mathbb{R}, \mathbb{C})$, and $C^\infty(\mathbb{R}, \mathbb{R})$, even **single-equation** first-order algebraic difference-differential solvability over $\mathbb{Z}[z]$ is **$\Sigma^1_1$-complete**.*
4. *By contrast, $\mathrm{H10}^{\mathrm{diff},\sigma}(\mathbb{Z}[z]; z)$, $\mathrm{H10}^{\mathrm{diff},\sigma}(\mathbb{Q}[z]; z)$, and $\mathrm{H10}^{\mathrm{diff},\sigma}(\mathbb{C}[z]; z)$ are all **$\Sigma^0_1$-complete**.*

*Proof.*
(1) Let $\pi_{\mathrm{Cantor}}(a, b) := \frac{1}{2}(a + b)(a + b + 1) + b$ be the Cantor pairing bijection $\mathbb{Z}_{\ge 0}^2 \to \mathbb{Z}_{\ge 0}$, and for any function $\beta : \mathbb{Z}_{\ge 0} \to \mathbb{Z}_{\ge 0}$ define its iterated prefix code $\bar{\beta} : \mathbb{Z}_{\ge 0} \to \mathbb{Z}_{\ge 0}$ by
$$\bar{\beta}(0) = 0, \qquad \bar{\beta}(n + 1) = \pi_{\mathrm{Cantor}}\bigl(\bar{\beta}(n), \beta(n)\bigr).$$
Because $\pi_{\mathrm{Cantor}}$ has primitive recursive projections, $(n, \bar{\beta}(n))$ primitive recursively determines $(\beta(0), \dots, \beta(n-1))$. By Kleene's normal form theorem for $\Sigma^1_1$ sets, for any $\Sigma^1_1$ set $A \subseteq \mathbb{N}$ there is a primitive recursive relation $R_0(e, n, s)$ on $\mathbb{Z}_{\ge 0}^3$ such that
$$e \in A \iff \exists \beta : \mathbb{Z}_{\ge 0} \to \mathbb{Z}_{\ge 0}\; \forall n \in \mathbb{Z}_{\ge 0}\; R_0\bigl(e, n, \bar{\beta}(n)\bigr).$$
By Matiyasevich's theorem (DPRM) and Lagrange's four-square theorem, there is a polynomial $P \in \mathbb{Z}[e, n, s, y_1, \dots, y_r]$ such that for all $e, n, s \in \mathbb{Z}_{\ge 0}$,
$$R_0(e, n, s) \iff \exists (y_1, \dots, y_r) \in \mathbb{Z}^r,\; P(e, n, s, y_1, \dots, y_r) = 0.$$
Hence
$$e \in A \iff \exists \alpha, \beta : \mathbb{Z}_{\ge 0} \to \mathbb{Z}_{\ge 0}\; \Bigl(\alpha(0) = 0 \;\wedge\; \forall n \in \mathbb{Z}_{\ge 0}\; \bigl[2\alpha(n+1) = (\alpha(n)+\beta(n))(\alpha(n)+\beta(n)+1) + 2\beta(n) \;\wedge\; \exists \mathbf{y} \in \mathbb{Z}^r\, P(e, n, \alpha(n), \mathbf{y}) = 0\bigr]\Bigr). \tag{1.2}$$

For each $e \in \mathbb{N}$, define the finite first-order difference-differential system $\mathcal{D}_e$ over $\mathbb{Z}[z]$ as the union of:
- the $\pm\pi$ / $\pm\sin(\pi z)$ gadget $\mathcal{S}$ of (0.2);
- four zero-anchored integer-valued unknowns $g_1, g_2, g_3, g_4$ with $\mathcal{I}^0_{\omega, s}(g_l)$ ($1 \le l \le 4$), and the equation $\alpha = \sum_{l=1}^4 g_l^2$;
- four integer-valued unknowns $h_1, h_2, h_3, h_4$ with $\mathcal{I}_{\omega, s}(h_l)$ ($1 \le l \le 4$), and the equation $\beta = \sum_{l=1}^4 h_l^2$;
- $r + 4$ integer-valued unknowns $y_1, \dots, y_r, \gamma_1, \dots, \gamma_4$ with $\mathcal{I}_{\omega, s}(y_j)$ and $\mathcal{I}_{\omega, s}(\gamma_l)$;
- setting $N^- := z + 1 + \sum_{l=1}^4 \gamma_l^2$, the two divisibility equations (with new unknowns $H_1, H_2$):
  $$N^- \cdot \Bigl(2 \sigma(\alpha) - (\alpha + \beta)(\alpha + \beta + 1) - 2\beta\Bigr) = s H_1, \tag{1.3}$$
  $$N^- \cdot P(e, z, \alpha, y_1, \dots, y_r) = s H_2. \tag{1.4}$$

*Soundness.* Suppose $\mathcal{D}_e$ has a solution in $C^\infty(\mathbb{R}, \mathbb{C})$. By (0.2), $\omega \equiv \pm\pi$ and $s(x) = \pm\sin(\pi x)$. By (0.3), for every $n \in \mathbb{Z}$ all values $g_l(n), h_l(n), y_j(n), \gamma_l(n)$ lie in $\mathbb{Z}$, with $g_l(0) = 0$. Therefore $\alpha(n) = \sum_{l=1}^4 g_l(n)^2 \in \mathbb{Z}_{\ge 0}$, $\beta(n) = \sum_{l=1}^4 h_l(n)^2 \in \mathbb{Z}_{\ge 0}$ for all $n \in \mathbb{Z}$, and $\alpha(0) = 0$. For every $n \in \mathbb{Z}_{\ge 0}$, $N^-(n) = n + 1 + \sum_{l=1}^4 \gamma_l(n)^2 \ge 1 > 0$, while $s(n) = 0$. Evaluating (1.3) and (1.4) at $x = n \in \mathbb{Z}_{\ge 0}$ and cancelling $N^-(n) \neq 0$ yields
$$2\alpha(n + 1) = (\alpha(n) + \beta(n))(\alpha(n) + \beta(n) + 1) + 2\beta(n), \qquad P(e, n, \alpha(n), y_1(n), \dots, y_r(n)) = 0$$
for all $n \in \mathbb{Z}_{\ge 0}$. By (1.2), $e \in A$.

*Completeness.* Conversely, suppose $e \in A$, and choose $\alpha_0, \beta_0 : \mathbb{Z}_{\ge 0} \to \mathbb{Z}_{\ge 0}$ witnessing (1.2). For each $n \in \mathbb{Z}_{\ge 0}$, pick $(y_1^{(n)}, \dots, y_r^{(n)}) \in \mathbb{Z}^r$ with $P(e, n, \alpha_0(n), y_1^{(n)}, \dots, y_r^{(n)}) = 0$, write $\alpha_0(n) = \sum_{l=1}^4 (g_l^{(n)})^2$ and $\beta_0(n) = \sum_{l=1}^4 (h_l^{(n)})^2$ with $g_l^{(n)}, h_l^{(n)} \in \mathbb{Z}$ (using Lagrange's four-square theorem, with $g_l^{(0)} = 0$ since $\alpha_0(0) = 0$), and set $\gamma_l^{(n)} = 0$. For each $n \in \mathbb{Z}_{< 0}$, set $g_l^{(n)} = h_l^{(n)} = y_j^{(n)} = 0$ and choose $\gamma_1^{(n)}, \dots, \gamma_4^{(n)} \in \mathbb{Z}$ with $\sum_{l=1}^4 (\gamma_l^{(n)})^2 = -n - 1$, so $N^-(n) = 0$. By Weierstrass's interpolation theorem followed by the symmetrization $F(z) \mapsto \frac{1}{2}(F(z) + \overline{F(\bar{z})})$, lift each integer sequence on $\mathbb{Z}$ to an entire function in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$. Solve $\mathcal{S}$ in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$ with $\omega = \pi$ and $s(z) = \sin(\pi z)$, and solve all $\mathcal{I}_{\omega, s}$ and $\mathcal{I}^0_{\omega, s}$ gadgets in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$. The left-hand sides of (1.3) and (1.4) vanish at every $n \in \mathbb{Z}$ (the first factor vanishes for $n < 0$, the second for $n \ge 0$). Since the zeros of $\sin(\pi z)$ in $\mathbb{C}$ are precisely $\mathbb{Z}$ and are all simple, the quotients $H_1, H_2$ extend holomorphically to $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$. Thus $\mathcal{D}_e$ is solvable in $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R$.

(2) Taking $A$ to be any $\Sigma^1_1$-complete set gives $\Sigma^1_1$-hardness for every $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C})$; Lemma 1.1 ($d = 1$) gives $\Sigma^1_1$-membership for all six canonical rings.

(3) For any ring $\mathbb{Z}[z] \subseteq R \subseteq C^\omega(\mathbb{R}, \mathbb{C})$ (including $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$, $\mathcal{O}(\mathbb{C})$, $C^\omega(\mathbb{R}, \mathbb{R})$, $C^\omega(\mathbb{R}, \mathbb{C})$), the Taylor homomorphism $T_0 : R \hookrightarrow \mathbb{C}[[z]]$ is injective and $z$ is prime in $\mathbb{C}[[z]]$, so $a_1^2 - z a_2^2 = 0 \iff a_1 = a_2 = 0$ in $R$. Iterating this binary collapse reduces $\mathcal{D}_e$ to a single first-order difference-differential equation over $\mathbb{Z}[z]$. For $C^\infty(\mathbb{R}, \mathbb{R})$, the sum of squares $\sum P_j^2 = 0$ collapses $\mathcal{D}_e$ to a single equation.

(4) $\Sigma^0_1$-hardness for $\mathbb{Z}[z], \mathbb{Q}[z], \mathbb{C}[z]$ follows from (0.1) and DPRM; $\Sigma^0_1$-membership follows by enumerating polynomial degree bounds $D \ge 0$ and applying Hilbert's Nullstellensatz over $\mathbb{C}$ (or direct enumeration over $\mathbb{Z}[z], \mathbb{Q}[z]$). $\blacksquare$

---

## 2. Pure Two-Variable PDEs ($\Sigma^1_1$-Complete) vs. Pure One-Variable ODEs ($\Sigma^0_3$-Hard)

### 2.1 Transport-Equation Elimination of the Shift: $\Sigma^1_1$-Completeness of Pure 2-Variable PDEs

Remarkably, the shift operator $\sigma$ is completely unnecessary once a second variable is available: the linear first-order transport equation $\partial_1 U = \partial_2 U$ implements $\sigma$ purely differentially.

**Theorem 2.1 ($\Sigma^1_1$-Completeness of Pure First-Order Algebraic PDEs in Two Variables) `[PROVED-MOD-CITED]`.**
1. *For every $\Sigma^1_1$ set $A \subseteq \mathbb{N}$, there is a computable map sending $e \in \mathbb{N}$ to a finite system $\mathcal{P}_e$ of **pure first-order algebraic PDEs** over $\mathbb{Z}[z_1, z_2]$ (with $\partial_1, \partial_2$ and **no** shift operator) such that, for **every** partial differential ring $R$ with*
   $$\mathcal{O}_{\mathbb{R}}(\mathbb{C}^2) \subseteq R \subseteq C^\infty(\mathbb{R}^2, \mathbb{C}),$$
   *$\mathcal{P}_e$ is solvable in $R$ if and only if $e \in A$.*
2. *Consequently, $\mathrm{H10}^{\mathrm{PDE}}(R; z_1, z_2)$ is **$\Sigma^1_1$-hard** for every such $R$, and **exact $\Sigma^1_1$-complete** for all six canonical rings*
   $$\mathcal{O}_{\mathbb{R}}(\mathbb{C}^2),\quad \mathcal{O}(\mathbb{C}^2),\quad C^\omega(\mathbb{R}^2, \mathbb{R}),\quad C^\omega(\mathbb{R}^2, \mathbb{C}),\quad C^\infty(\mathbb{R}^2, \mathbb{R}),\quad C^\infty(\mathbb{R}^2, \mathbb{C}).$$
3. *For $\mathcal{O}_{\mathbb{R}}(\mathbb{C}^2)$, $\mathcal{O}(\mathbb{C}^2)$, $C^\omega(\mathbb{R}^2, \mathbb{R})$, $C^\omega(\mathbb{R}^2, \mathbb{C})$, and $C^\infty(\mathbb{R}^2, \mathbb{R})$, even **single-equation** first-order algebraic PDE solvability over $\mathbb{Z}[z_1, z_2]$ is **$\Sigma^1_1$-complete**.*

*Proof.*
(1) Take the 1-variable difference-differential system $\mathcal{D}_e$ of Theorem 1.2(1), in which $\sigma$ is applied only to the single unknown $\alpha$. Construct the pure first-order PDE system $\mathcal{P}_e$ over $\mathbb{Z}[z_1, z_2]$ as follows:
- Replace $z$ by $z_1$, replace $u'$ by $\partial_1 u$ for every unknown $u$ of $\mathcal{D}_e$, replace $\sigma(\alpha)$ by a fresh unknown $\alpha_+$, and adjoin $\partial_2 u = 0$ for every unknown $u$ of $\mathcal{D}_e$ as well as $\partial_2 \alpha_+ = 0$.
- Introduce three fresh unknowns $(U, V_0, V_1)$ subject to the **transport gadget**:
  $$\partial_1 U = \partial_2 U, \qquad U - \alpha = z_2 V_0, \qquad U - \alpha_+ = (z_2 - 1) V_1. \tag{2.1}$$

*Soundness.* Suppose $\mathcal{P}_e$ has a solution in $C^\infty(\mathbb{R}^2, \mathbb{C})$. Since $\partial_2 u = 0$ on $\mathbb{R}^2$, each unknown $u$ of $\mathcal{D}_e$ (and $\alpha_+$) depends only on $x_1$, i.e. $u(x_1, x_2) = \tilde{u}(x_1)$ for $\tilde{u} \in C^\infty(\mathbb{R}, \mathbb{C})$. Define $W(x, t) := U(x - t, t)$ on $\mathbb{R}^2$. Differentiating in $t$ gives
$$\frac{\partial W}{\partial t}(x, t) = -\partial_1 U(x - t, t) + \partial_2 U(x - t, t) = 0 \qquad \forall (x, t) \in \mathbb{R}^2,$$
so $W(x, t) = W(x, 0) = U(x, 0)$. Substituting $x = x_1 + x_2$, $t = x_2$ yields $U(x_1, x_2) = U(x_1 + x_2, 0)$. Evaluating $U - \alpha = x_2 V_0$ at $x_2 = 0$ gives $U(x_1, 0) = \tilde{\alpha}(x_1)$, hence $U(x_1, x_2) = \tilde{\alpha}(x_1 + x_2)$ on $\mathbb{R}^2$. Evaluating $U - \alpha_+ = (x_2 - 1) V_1$ at $x_2 = 1$ gives
$$\tilde{\alpha}_+(x_1) = U(x_1, 1) = \tilde{\alpha}(x_1 + 1) = \sigma(\tilde{\alpha})(x_1) \qquad \forall x_1 \in \mathbb{R}.$$
Restricting the remaining equations of $\mathcal{P}_e$ to $x_2 = 0$ produces a solution of $\mathcal{D}_e$ in $C^\infty(\mathbb{R}, \mathbb{C})$, so $e \in A$ by Theorem 1.2(1).

*Completeness.* Conversely, if $e \in A$, Theorem 1.2(1) yields a solution of $\mathcal{D}_e$ in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$. View each unknown $u(z_1)$ as an element of $\mathcal{O}_{\mathbb{R}}(\mathbb{C}^2)$ independent of $z_2$ (so $\partial_2 u = 0$), and set $\alpha_+(z_1, z_2) := \alpha(z_1 + 1)$, $U(z_1, z_2) := \alpha(z_1 + z_2)$,
$$V_0(z_1, z_2) := \int_0^1 \alpha'(z_1 + t z_2)\, dt, \qquad V_1(z_1, z_2) := \int_0^1 \alpha'\bigl(z_1 + 1 + t(z_2 - 1)\bigr)\, dt.$$
All functions lie in $\mathcal{O}_{\mathbb{R}}(\mathbb{C}^2)$ and satisfy (2.1) by the fundamental theorem of calculus. Thus $\mathcal{P}_e$ is solvable in $\mathcal{O}_{\mathbb{R}}(\mathbb{C}^2) \subseteq R$.

(2) $\Sigma^1_1$-hardness follows from (1); $\Sigma^1_1$-membership for all six rings is Lemma 1.1 ($d = 2$).

(3) For $\mathbb{Z}[z_1, z_2] \subseteq R \subseteq C^\omega(\mathbb{R}^2, \mathbb{C})$, $T_{(0,0)} : R \hookrightarrow \mathbb{C}[[z_1, z_2]]$ is injective and $z_1$ is prime in $\mathbb{C}[[z_1, z_2]]$, so $a_1^2 - z_1 a_2^2 = 0 \iff a_1 = a_2 = 0$ collapses $\mathcal{P}_e$ to a single first-order PDE; for $C^\infty(\mathbb{R}^2, \mathbb{R})$, sums of squares $\sum P_j^2 = 0$ collapses $\mathcal{P}_e$ to a single first-order PDE. $\blacksquare$

---

### 2.2 Lifting Pure One-Variable Algebraic ODEs to $\Sigma^0_3$-Hardness

For pure one-variable algebraic ODEs (no shift, no second variable), adjoining a single $\mathbb{Z}_{\ge 0}$-valued constant parameter via (0.1) lifts the lower bound across the entire entire-to-smooth sandwich from $\Pi^0_2$-hard to $\Sigma^0_3$-hard.

**Theorem 2.2 ($\Sigma^0_3$-Hardness Sandwich for Pure One-Variable Algebraic ODEs) `[PROVED-MOD-CITED]`.**
*For every $\Sigma^0_3$ set $A \subseteq \mathbb{N}$, there is a computable map sending $e \in \mathbb{N}$ to a finite system $\mathcal{O}_e$ of pure first-order algebraic ODEs over $\mathbb{Z}[z]$ such that, for **every** differential ring $R$ with*
$$\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C}),$$
*$\mathcal{O}_e$ is solvable in $R$ if and only if $e \in A$. Consequently, $\mathrm{H10}^{\mathrm{diff}}(R; z)$ is **$\Sigma^0_3$-hard** for every such $R$ (and single-equation first-order ODE solvability is $\Sigma^0_3$-hard for $\mathcal{O}_{\mathbb{R}}(\mathbb{C}), \mathcal{O}(\mathbb{C}), C^\omega(\mathbb{R}, \mathbb{R}), C^\omega(\mathbb{R}, \mathbb{C}), C^\infty(\mathbb{R}, \mathbb{R})$).*

*Proof.*
By definition of $\Sigma^0_3$, there is a primitive recursive relation $R_1(e, k, n, m)$ such that
$$e \in A \iff \exists k \in \mathbb{Z}_{\ge 0}\; \forall n \in \mathbb{Z}_{\ge 0}\; \exists m \in \mathbb{Z}_{\ge 0}\; R_1(e, k, n, m).$$
By Matiyasevich's theorem (DPRM) and Lagrange's four-square theorem, there is a polynomial $P \in \mathbb{Z}[e, k, n, y_1, \dots, y_r]$ such that for all $e, k, n \in \mathbb{Z}_{\ge 0}$,
$$\exists m \in \mathbb{Z}_{\ge 0}\; R_1(e, k, n, m) \iff \exists (y_1, \dots, y_r) \in \mathbb{Z}^r,\; P(e, k, n, y_1, \dots, y_r) = 0.$$
Hence
$$e \in A \iff \exists k \in \mathbb{Z}_{\ge 0}\; \forall n \in \mathbb{Z}\; \exists (y_1, \dots, y_r, \alpha_1, \dots, \alpha_4) \in \mathbb{Z}^{r+4},\; \Bigl(n + 1 + \sum_{l=1}^4 \alpha_l^2\Bigr) P(e, k, n, y_1, \dots, y_r) = 0. \tag{2.2}$$

Define $\mathcal{O}_e$ as the union of:
- the $\mathbb{Z}_{\ge 0}$-constant gadget $\mathcal{N}(k, u_k, v_k)$ of (0.1);
- the $\pm\pi$ / $\pm\sin(\pi z)$ gadget $\mathcal{S}$ of (0.2);
- the integer-valued gadgets $\mathcal{I}_{\omega, s}(y_j)$ ($1 \le j \le r$) and $\mathcal{I}_{\omega, s}(\alpha_l)$ ($1 \le l \le 4$) of (0.3);
- the divisibility equation $\bigl(z + 1 + \sum_{l=1}^4 \alpha_l^2\bigr) P(e, k, z, y_1, \dots, y_r) = s H$.

*Soundness.* Any solution in $C^\infty(\mathbb{R}, \mathbb{C})$ has $k \equiv k_0 \in \mathbb{Z}_{\ge 0}$, $\omega \equiv \pm\pi$, $s(x) = \pm\sin(\pi x)$, and $y_j(n), \alpha_l(n) \in \mathbb{Z}$ for all $n \in \mathbb{Z}$. Evaluating the divisibility equation at $x = n \in \mathbb{Z}_{\ge 0}$ (where $s(n) = 0$ and $n + 1 + \sum_{l=1}^4 \alpha_l(n)^2 \ge 1$) forces $P(e, k_0, n, y_1(n), \dots, y_r(n)) = 0$ for all $n \in \mathbb{Z}_{\ge 0}$, so $e \in A$ by (2.2).

*Completeness.* If $e \in A$, choose $k_0 \in \mathbb{Z}_{\ge 0}$ witnessing (2.2), solve $\mathcal{N}(k_0, z^{k_0}, \sum_{j=0}^{k_0 - 1} z^j)$ in $\mathbb{Z}[z]$, choose integer witnesses $(y_1^{(n)}, \dots, y_r^{(n)}, \alpha_1^{(n)}, \dots, \alpha_4^{(n)})$ for every $n \in \mathbb{Z}$ via (2.2), lift to $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$ by Weierstrass interpolation and symmetrization, and divide by $\sin(\pi z)$ to obtain $H \in \mathcal{O}_{\mathbb{R}}(\mathbb{C})$. Single-equation collapse follows as in Theorem 1.2(3). $\blacksquare$

**Open Problem 2.3 `[OPEN]`.**
*What is the exact complexity of pure one-variable $\mathrm{H10}^{\mathrm{diff}}(\mathcal{O}(\mathbb{C}); z)$ between $\Sigma^0_3$-hard (Theorem 2.2) and $\Sigma^1_1$ (Lemma 1.1)? In particular, can pure one-variable algebraic ODEs without a shift operator reach $\Pi^0_3$ or $\Sigma^1_1$?*

---

## 3. Complete Resolution of the Local Power Series Frontier: Convergent vs. Formal Dichotomy

We now completely resolve the existential decidability problem for local power series germs $\mathbb{C}\{z\}$ and $\mathbb{C}[[z]]$, revealing a sharp dichotomy between convergent (and Gevrey) power series and formal power series—both in one variable and in several variables.

### 3.1 The 2-Equation Irregular-Singularity ODE Sandwich for Convergent and Gevrey Power Series

For $s \in [0, \infty)$, let $\mathbb{C}[[z]]_s$ denote the differential ring of **Gevrey-$s$ power series**:
$$\mathbb{C}[[z]]_s := \Bigl\{\sum_{m=0}^\infty a_m z^m \in \mathbb{C}[[z]] : \exists C, A > 0,\; \forall m \ge 0,\; |a_m| \le C A^m (m!)^s\Bigr\}.$$
In particular, $\mathbb{C}[[z]]_0 = \mathbb{C}\{z\}$ is the ring of convergent power series germs at $0$. Let $\theta := z \frac{d}{dz}$.

**Theorem 3.1 (Irregular-Singularity Differential Sandwich for $\mathbb{C}\{z\}$ and Gevrey Classes) `[PROVED-MOD-CITED]`.**
1. *(2-Equation Convergent-Germ Sandwich)* *Consider the 2-equation first-order linear ODE system over $\mathbb{Z}[z]$:*
   $$\mathcal{E}_{\mathrm{conv}}(c, u): \qquad c' = 0, \qquad z^2 u' - (1 + c z) u = -z. \tag{3.1}$$
   *For every real $s \in [0, 1)$ and every differential ring $R$ with*
   $$\mathbb{Z}[z] \subseteq R \subseteq \mathbb{C}[[z]]_s$$
   *(including $\mathbb{Z}[z]$, $\mathbb{Q}[z]$, $\mathbb{C}[z]$, $\mathbb{C}[[z]]_{\mathrm{alg}}$, $\mathbb{Q}\{z\}$, $\mathbb{R}\{x\}$, $\mathbb{C}\{z\}$, and $\mathcal{O}(U)$ for **every** connected open $U \subseteq \mathbb{C}$ containing $0$), there exists $u \in R$ solving (3.1) if and only if $c \equiv n \in \mathbb{Z}_{\ge 1}$, in which case the unique solution is the polynomial $u(z) = \sum_{m=1}^n \bigl(\prod_{j=1}^{m-1} (j - n)\bigr) z^m \in \mathbb{Z}[z]$.*
2. *(Arbitrary Finite Gevrey Index)* *For every integer $N \ge 1$, the $(N + 1)$-equation first-order linear ODE system*
   $$c' = 0, \qquad z u_j' = u_{j+1} \;\; (0 \le j \le N - 2), \qquad z^2 u_{N-1}' - c z u_{N-1} - u_0 = -z \tag{3.2}$$
   *(equivalent to $c' = 0$ and $z \theta^{N-1}(\theta - c) u_0 - u_0 = -z$) has a solution $(u_0, \dots, u_{N-1}) \in R^N$ in any differential ring $\mathbb{Z}[z] \subseteq R \subseteq \mathbb{C}[[z]]_s$ with $0 \le s < N$ if and only if $c \equiv n \in \mathbb{Z}_{\ge 1}$, with polynomial witnesses $u_0, \dots, u_{N-1} \in \mathbb{Z}[z]$.*
3. *Consequently, $\mathrm{H10}^{\mathrm{diff}}(R; z)$ is **undecidable and $\Sigma^0_1$-hard** for every differential ring $\mathbb{Z}[z] \subseteq R \subseteq \mathbb{C}[[z]]_s$ ($0 \le s < \infty$), and in particular for $\mathbb{C}\{z\}$, $\mathbb{R}\{x\}$, $\mathbb{Q}\{z\}$, $\mathbb{C}[[z]]_{\mathrm{alg}}$, and $\mathcal{O}(U)$ for every open $U \ni 0$.*

*Proof.*
(1) is the $N = 1$ case of (2), so we prove (2) directly for every integer $N \ge 1$. Suppose $(c, u_0, \dots, u_{N-1}) \in \mathbb{C}[[z]]_s^{N+1}$ solves (3.2) with $0 \le s < N$. Since $c' = 0$ in $\mathbb{C}[[z]]$, $c \in \mathbb{C}$ is constant. Write $u_0(z) = \sum_{m=0}^\infty a_m z^m$. From $u_{j+1} = \theta(u_j)$, induction gives $u_{N-1}(z) = \theta^{N-1}(u_0)(z) = \sum_{m=0}^\infty m^{N-1} a_m z^m$. Substituting into $z^2 u_{N-1}' - c z u_{N-1} - u_0 = -z$ yields
$$-a_0 - a_1 z + \sum_{m=2}^\infty \Bigl((m - 1)^{N-1}(m - 1 - c) a_{m-1} - a_m\Bigr) z^m = -z.$$
Comparing coefficients gives $a_0 = 0$, $a_1 = 1$, and $a_m = (m - 1)^{N-1}(m - 1 - c) a_{m-1}$ for all $m \ge 2$, whence
$$a_m = \bigl((m - 1)!\bigr)^{N-1} \prod_{j=1}^{m-1} (j - c) \qquad \text{for all } m \ge 1 \tag{3.3}$$
(with empty product $a_1 = 1$).

- **If $c = n \in \mathbb{Z}_{\ge 1}$:** the factor $j = n$ vanishes for $m = n + 1$, so $a_m = 0$ for all $m \ge n + 1$, while $a_m \in \mathbb{Z}$ for $1 \le m \le n$. Hence $u_0 \in \mathbb{Z}[z]$ and $u_j = \theta^j(u_0) \in \mathbb{Z}[z] \subseteq R$ for all $0 \le j \le N - 1$.
- **If $c \in \mathbb{C} \setminus \mathbb{Z}_{\ge 1}$:** every factor $j - c$ is nonzero. Set $R_0 := \lceil |c| \rceil + 1$. For all $j \ge 2 R_0$, $|j - c| \ge j - |c| \ge j/2$. Therefore, for all $m > 2 R_0$,
  $$|a_m| \ge \kappa_c \cdot 2^{-m} \cdot \bigl((m - 1)!\bigr)^N = \frac{\kappa_c}{2^m m^N} (m!)^N, \qquad \kappa_c := \frac{\prod_{j=1}^{2R_0 - 1} |j - c|}{(2R_0 - 1)!} > 0.$$
  Since $N - s > 0$, for every $C, A > 0$ we have
  $$\frac{|a_m|}{C A^m (m!)^s} \ge \frac{\kappa_c}{C (2A)^m m^N} (m!)^{N - s} \longrightarrow +\infty \qquad \text{as } m \to \infty$$
  (as $m! \ge (m/e)^m$). Thus $u_0 \notin \mathbb{C}[[z]]_s$, a contradiction.

(3) Replacing each integer unknown $m_j$ of a Diophantine system $G(m_1, \dots, m_q) = 0$ by $c_j^+ - c_j^-$ with $c_j^+, c_j^- \in \mathbb{Z}_{\ge 1}$ defined by (3.2) reduces $\mathrm{H10}(\mathbb{Z})$ to $\mathrm{H10}^{\mathrm{diff}}(R; z)$ (with polynomial witnesses in $\mathbb{Z}[z]$ whenever $G$ is solvable). Undecidability and $\Sigma^0_1$-hardness follow from Matiyasevich's theorem. $\blacksquare$

---

### 3.2 $\Pi^0_1$ Upper Bound and Non-Diophantineness of $\mathbb{Z}_{\ge 0}$ in Formal Power Series $\mathbb{C}[[z_1, \dots, z_m]]$

In stark contrast to Theorem 3.1, over formal power series $K[[z_1, \dots, z_m]]$ with $K$ algebraically closed of infinite transcendence degree (in particular $K = \mathbb{C}$), solvability is completely controlled by finite jet truncations.

**Theorem 3.2 ($\Pi^0_1$ Upper Bound, Non-Diophantineness of $\mathbb{Z}_{\ge 0}$, and One-Variable Formal-vs.-Convergent Dichotomy) `[PROVED-MOD-CITED]`.**
*Let $K$ be any algebraically closed field of characteristic $0$ with $\operatorname{trdeg}_{\mathbb{Q}}(K) \ge \aleph_0$ (in particular $K = \mathbb{C}$), and let $m \ge 1$.*
1. *(Jet-Truncation Principle `[PROVED]`)* *A finite system $S$ of algebraic PDEs over $\mathbb{Z}[z_1, \dots, z_m]$ has a solution in $K[[z_1, \dots, z_m]]^n$ if and only if, for every $M \ge 1$, $S$ has a truncated solution modulo $(z_1, \dots, z_m)^M$ in $(K[z_1, \dots, z_m]/(z_1, \dots, z_m)^M)^n$.*
2. *($\Pi^0_1$ Upper Bound `[PROVED]`)* *Consequently, $\mathrm{H10}^{\mathrm{PDE}}(K[[z_1, \dots, z_m]]; z_1, \dots, z_m) \in \Pi^0_1$ for every $m \ge 1$.*
3. *(Non-Diophantineness Obstruction `[PROVED-MOD-CITED]`)* *No $\Sigma^0_1$-hard problem can many-one reduce to $\mathrm{H10}^{\mathrm{PDE}}(K[[z_1, \dots, z_m]]; z_1, \dots, z_m)$. In particular, **neither $\mathbb{Z}_{\ge 0}$ nor $\mathbb{Z}$ is existentially definable (Diophantine)** in $(K[[z_1, \dots, z_m]], \partial_1, \dots, \partial_m; z_1, \dots, z_m)$ for any $m \ge 1$.*
4. *(Sharp One-Variable Dichotomy `[PROVED-MOD-CITED]`)* *For $m = 1$, $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]; z)$ is **decidable** (Denef–Lipshitz 1984), whereas $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}\{z\}; z)$ is **undecidable and $\Sigma^0_1$-hard** (Theorem 3.1).*

*Proof.*
(1) The ($\Rightarrow$) direction is immediate by reducing modulo $\mathfrak{m}^M$, where $\mathfrak{m} = (z_1, \dots, z_m)$. For ($\Leftarrow$), expand each unknown $u_j = \sum_{\alpha \in \mathbb{Z}_{\ge 0}^m} c_{j, \alpha} \mathbf{z}^\alpha$, and consider the countable first-order theory $T$ in the language of rings augmented by constant symbols $\{c_{j, \alpha} : 1 \le j \le n,\, \alpha \in \mathbb{Z}_{\ge 0}^m\}$ consisting of:
- the axioms $\mathrm{ACF}_0$ of algebraically closed fields of characteristic $0$;
- for every equation $P_\ell = 0$ of $S$ and every multi-index $\beta \in \mathbb{Z}_{\ge 0}^m$, the polynomial equation over $\mathbb{Z}$ asserting that the $\mathbf{z}^\beta$-coefficient of $P_\ell(\mathbf{z}, \mathbf{u}, \dots)$ vanishes.

Every finite subset $T_0 \subset T$ mentions only multi-indices with $|\beta| < M$ for some $M \ge 1$, hence is satisfied in $K$ by the truncated solution modulo $\mathfrak{m}^M$. By the compactness theorem and the downward Löwenheim–Skolem theorem, $T$ has a countable model $L \models \mathrm{ACF}_0$. Because $\operatorname{trdeg}_{\mathbb{Q}}(L) \le \aleph_0 \le \operatorname{trdeg}_{\mathbb{Q}}(K)$ and $K$ is algebraically closed of characteristic $0$, there exists a field embedding $\iota : L \hookrightarrow K$. Setting $u_j := \sum_{\alpha \in \mathbb{Z}_{\ge 0}^m} \iota(c_{j, \alpha}) \mathbf{z}^\alpha \in K[[z_1, \dots, z_m]]$ yields a formal power series solution of $S$.

(2) For each fixed $M \ge 1$, the existence of a solution modulo $\mathfrak{m}^M$ over $K$ is a finite polynomial system over $\mathbb{Z}$ in finitely many variables over an algebraically closed field of characteristic $0$, which is decidable by Hilbert's Nullstellensatz (via Gröbner bases over $\mathbb{Q}$). By (1), solvability in $K[[z_1, \dots, z_m]]$ is a universal quantification over $M \ge 1$ of a decidable predicate, hence lies in $\Pi^0_1$.

(3) If a $\Sigma^0_1$-hard set many-one reduced to $\mathrm{H10}^{\mathrm{PDE}}(K[[z_1, \dots, z_m]]; \mathbf{z}) \in \Pi^0_1$, then $\Sigma^0_1 \subseteq \Pi^0_1$, a contradiction. If $\mathbb{Z}_{\ge 0}$ or $\mathbb{Z}$ were existentially definable in $(K[[z_1, \dots, z_m]], \partial_1, \dots, \partial_m; \mathbf{z})$, then $\mathrm{H10}(\mathbb{Z})$ would many-one reduce to it by Matiyasevich's theorem, contradiction.

(4) Combine Theorem 3.1 with the decidability of $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]; z)$ proved by Denef and Lipshitz (*Mathematische Annalen* 267, 1984). $\blacksquare$

---

### 3.3 Multivariable Formal $\Pi^0_1$-Completeness vs. Convergent $\Sigma^0_2$-Hardness

In several variables ($m \ge 9$), the $\Pi^0_1$ upper bound of Theorem 3.2(2) is exact—even for a **single linear PDE**—while convergent germs jump strictly higher to $\Sigma^0_2$-hardness. Let $\mathbb{D}^m := \{z \in \mathbb{C}^m : |z_j| < 1 \text{ for all } 1 \le j \le m\}$ be the open unit polydisc, let $\mathcal{O}_{\mathbb{R}}(\mathbb{D}^m) := \{f \in \mathcal{O}(\mathbb{D}^m) : f(\mathbb{D}^m \cap \mathbb{R}^m) \subseteq \mathbb{R}\}$, and set $\theta_j := z_j \partial_j$.

**Theorem 3.3 (Multivariable Formal $\Pi^0_1$-Completeness vs. Convergent $\Sigma^0_2$-Hardness) `[PROVED-MOD-CITED]`.**
*Let $m \ge 9$.*
1. *(Single Linear PDE $\Pi^0_1$-Hardness Across All Characteristic-$0$ Power Series Rings)* *For every field $K$ of characteristic $0$ and every polynomial $P \in \mathbb{Z}[X_1, \dots, X_m]$, the single linear PDE*
   $$\prod_{j=1}^m (1 - z_j) \cdot P(\theta_1, \dots, \theta_m) u = 1 \tag{3.4}$$
   *has a solution $u \in K[[z_1, \dots, z_m]]$ if and only if $P(n_1, \dots, n_m) \neq 0$ for all $(n_1, \dots, n_m) \in \mathbb{Z}_{\ge 0}^m$. When this holds, the unique solution is $u(\mathbf{z}) = \sum_{\mathbf{n} \in \mathbb{Z}_{\ge 0}^m} P(\mathbf{n})^{-1} \mathbf{z}^{\mathbf{n}}$, which lies in $\mathcal{O}_{\mathbb{R}}(\mathbb{D}^m)$ when $K = \mathbb{C}$. Consequently, single-equation linear PDE solvability is **$\Pi^0_1$-hard** in $K[[z_1, \dots, z_m]]$ for every field $K$ of characteristic $0$, and in every ring $\mathcal{O}_{\mathbb{R}}(\mathbb{D}^m) \subseteq R \subseteq \mathbb{C}[[z_1, \dots, z_m]]$.*
2. *(Exact $\Pi^0_1$-Completeness for Formal Power Series)* *For every algebraically closed field $K$ of characteristic $0$ with $\operatorname{trdeg}_{\mathbb{Q}}(K) \ge \aleph_0$ (in particular $K = \mathbb{C}$), $\mathrm{H10}^{\mathrm{PDE}}(K[[z_1, \dots, z_m]]; z_1, \dots, z_m)$ is **exact $\Pi^0_1$-complete**.*
3. *(Strict Separation: $\Sigma^0_2$-Hardness for Convergent Germs)* *For every partial differential ring $R$ with*
   $$\mathcal{O}_{\mathbb{R}}(\mathbb{D}^m) \subseteq R \subseteq \mathbb{C}\{z_1, \dots, z_m\}$$
   *(including $\mathcal{O}(\mathbb{D}^m)$ and $\mathbb{C}\{z_1, \dots, z_m\}$), $\mathrm{H10}^{\mathrm{PDE}}(R; z_1, \dots, z_m)$ is **$\Sigma^0_2$-hard**, and hence strictly harder than $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, \dots, z_m]]; z_1, \dots, z_m)$.*

*Proof.*
(1) In $K[[z_1, \dots, z_m]]$, $\prod_{j=1}^m (1 - z_j)$ is a unit with inverse $\sum_{\mathbf{n} \in \mathbb{Z}_{\ge 0}^m} \mathbf{z}^{\mathbf{n}}$. Writing $u = \sum_{\mathbf{n} \in \mathbb{Z}_{\ge 0}^m} a_{\mathbf{n}} \mathbf{z}^{\mathbf{n}}$ and noting $\theta_j (\mathbf{z}^{\mathbf{n}}) = n_j \mathbf{z}^{\mathbf{n}}$, (3.4) is equivalent to
$$P(n_1, \dots, n_m)\, a_{\mathbf{n}} = 1 \qquad \text{for all } \mathbf{n} = (n_1, \dots, n_m) \in \mathbb{Z}_{\ge 0}^m.$$
This has a solution in $K[[z_1, \dots, z_m]]$ iff $P(\mathbf{n}) \neq 0$ for all $\mathbf{n} \in \mathbb{Z}_{\ge 0}^m$. In that case, since $P(\mathbf{n}) \in \mathbb{Z} \setminus \{0\}$, $|a_{\mathbf{n}}| = |P(\mathbf{n})|^{-1} \le 1$ and $a_{\mathbf{n}} \in \mathbb{Q} \subset \mathbb{R}$, so $u$ converges absolutely on $\mathbb{D}^m$ and lies in $\mathcal{O}_{\mathbb{R}}(\mathbb{D}^m)$. By Jones's 9-variable universal Diophantine theorem (1982) and DPRM, deciding whether $\forall \mathbf{n} \in \mathbb{Z}_{\ge 0}^9\, (P(\mathbf{n}) \neq 0)$ is $\Pi^0_1$-complete. (Note that (3.4) may be rewritten as a finite first-order linear PDE system by introducing auxiliary unknowns for partial derivatives $\partial^\alpha u$ of order $|\alpha| < \deg P$, all of which still lie in $\mathcal{O}_{\mathbb{R}}(\mathbb{D}^m)$.)

(2) Combine (1) with the $\Pi^0_1$ upper bound of Theorem 3.2(2).

(3) Let $A \subseteq \mathbb{N}$ be any $\Sigma^0_2$ set. Then there is a c.e. set $W \subseteq \mathbb{N}$ such that $e \in A \iff \exists k \in \mathbb{Z}_{\ge 1}\, (\pi_{\mathrm{Cantor}}(e, k) \notin W)$. Setting $W' := \{2x : x \in W\}$, Jones's 9-variable theorem gives a polynomial $P_{W'}(x, n_1, \dots, n_9) \in \mathbb{Z}[x, n_1, \dots, n_9]$ such that $x \in W' \iff \exists \mathbf{n} \in \mathbb{Z}_{\ge 0}^9\, (P_{W'}(x, \mathbf{n}) = 0)$. Putting $P(e, k, \mathbf{n}) := P_{W'}((e + k)(e + k + 1) + 2k, \mathbf{n}) \in \mathbb{Z}[e, k, n_1, \dots, n_9]$, we obtain
$$e \in A \iff \exists k \in \mathbb{Z}_{\ge 1}\; \forall (n_1, \dots, n_9) \in \mathbb{Z}_{\ge 0}^9,\; P(e, k, n_1, \dots, n_9) \neq 0.$$
Consider the PDE system in unknowns $(k, v, u)$ over $\mathbb{Z}[z_1, \dots, z_m]$:
$$\partial_j k = 0 \;\; (1 \le j \le m), \qquad z_1^2 \partial_1 v - (1 + k z_1) v = -z_1, \qquad \prod_{j=1}^9 (1 - z_j) \cdot P(e, k, \theta_1, \dots, \theta_9) u = 1. \tag{3.5}$$
*Soundness in $\mathbb{C}\{z_1, \dots, z_m\}$:* From $\partial_j k = 0$, $k \in \mathbb{C}$ is constant. Setting $z_2 = \dots = z_m = 0$ in $v \in \mathbb{C}\{z_1, \dots, z_m\}$ yields $w(z_1) := v(z_1, 0, \dots, 0) \in \mathbb{C}\{z_1\}$ solving $z_1^2 w' - (1 + k z_1) w = -z_1$, which forces $k \in \mathbb{Z}_{\ge 1}$ by Theorem 3.1(1). Setting $z_{10} = \dots = z_m = 0$ in the third equation yields a solution in $\mathbb{C}\{z_1, \dots, z_9\}$ to $\prod_{j=1}^9 (1 - z_j) P(e, k, \theta_1, \dots, \theta_9) \tilde{u} = 1$, forcing $P(e, k, \mathbf{n}) \neq 0$ for all $\mathbf{n} \in \mathbb{Z}_{\ge 0}^9$ by (1). Hence $e \in A$.
*Completeness in $\mathcal{O}_{\mathbb{R}}(\mathbb{D}^m)$:* If $e \in A$, choose $k \in \mathbb{Z}_{\ge 1}$ with $P(e, k, \mathbf{n}) \neq 0$ for all $\mathbf{n} \in \mathbb{Z}_{\ge 0}^9$, take the polynomial witness $v(z_1) \in \mathbb{Z}[z_1] \subset \mathcal{O}_{\mathbb{R}}(\mathbb{D}^m)$ from Theorem 3.1(1), and take $u(\mathbf{z}) = \sum_{\mathbf{n} \in \mathbb{Z}_{\ge 0}^9} P(e, k, \mathbf{n})^{-1} z_1^{n_1} \cdots z_9^{n_9} \in \mathcal{O}_{\mathbb{R}}(\mathbb{D}^m)$. Thus (3.5) is solvable in $\mathcal{O}_{\mathbb{R}}(\mathbb{D}^m) \subseteq R$. $\blacksquare$

---

## 4. Complexity Map and Open Frontiers

| Setting / Differential Ring $R$ | Operators | Complexity of $\mathrm{H10}$ | Status |
| :--- | :--- | :--- | :--- |
| $\mathbb{C}[z]$ | $d/dz$ or $(d/dz, \sigma)$ | **$\Sigma^0_1$-complete** | Thm 1.2(4) |
| $\mathbb{C}[[z]]$ | $d/dz$ | **Decidable** ($\in \Pi^0_1$, $\mathbb{Z}_{\ge 0}$ not Dioph.) | Thm 3.2(4) / DL84 |
| $\mathbb{C}\{z\}$, $\mathbb{R}\{x\}$, $\mathbb{C}[[z]]_s$ ($0 \le s < \infty$) | $d/dz$ | **$\Sigma^0_1$-hard** (2-eq. Euler ODE for $s < 1$) | Thm 3.1 |
| $\mathbb{C}[[z_1, \dots, z_m]]$ ($m \ge 9$) | $\partial_1, \dots, \partial_m$ | **$\Pi^0_1$-complete** ($\mathbb{Z}_{\ge 0}$ not Dioph.) | Thm 3.2, 3.3(2) |
| $\mathbb{C}\{z_1, \dots, z_m\}$, $\mathcal{O}(\mathbb{D}^m)$ ($m \ge 9$) | $\partial_1, \dots, \partial_m$ | **$\Sigma^0_2$-hard** (strictly above $\mathbb{C}[[z_1, \dots, z_m]]$) | Thm 3.3(3) |
| $\mathcal{O}(\mathbb{C}), C^\omega(\mathbb{R}), C^\infty(\mathbb{R})$ | $d/dz$ (pure ODE) | **$\Sigma^0_3$-hard**, $\in \Sigma^1_1$ | Thm 2.2, Lem 1.1 |
| $\mathcal{O}(\mathbb{C}), C^\omega(\mathbb{R}), C^\infty(\mathbb{R})$ | $d/dz, \sigma$ (diff.-diff.) | **$\Sigma^1_1$-complete** (single-eq. for analytic & $C^\infty(\mathbb{R}, \mathbb{R})$) | Thm 1.2 |
| $\mathcal{O}(\mathbb{C}^2), C^\omega(\mathbb{R}^2), C^\infty(\mathbb{R}^2)$ | $\partial_1, \partial_2$ (pure PDE) | **$\Sigma^1_1$-complete** (single-eq. for analytic & $C^\infty(\mathbb{R}^2, \mathbb{R})$) | Thm 2.1 |

### Audited Edge Cases & Open Problems

1. **Finite-order entire functions:** The $\Sigma^0_3$-hardness (Theorem 2.2) and $\Sigma^1_1$-hardness (Theorems 1.2, 2.1) constructions interpolate arbitrary integer sequences $(y^{(n)})$ on $\mathbb{Z}$ and compose with $\sin(\pi f(z))$, so witnesses necessarily have infinite order in general; $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$ (resp. $\mathcal{O}_{\mathbb{R}}(\mathbb{C}^2)$) is therefore the natural bottom of these higher-hierarchy sandwiches.
2. **Union of all Gevrey classes $\mathbb{C}[[z]]_{\mathrm{Gev}} := \bigcup_{s < \infty} \mathbb{C}[[z]]_s$:** For each fixed $N \ge 1$, the unique formal solution of (3.2) for $c \notin \mathbb{Z}_{\ge 1}$ is Gevrey-$N$, hence still lies in $\mathbb{C}[[z]]_{\mathrm{Gev}}$.
3. **Open Problem 4.1 `[OPEN]`:** *What is the exact complexity of $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}\{z\}; z)$ (between $\Sigma^0_1$-hard and $\Sigma^1_1$) and of $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_{\mathrm{Gev}}; z)$?*
4. **Open Problem 4.2 `[OPEN]`:** *For formal power series in $2 \le m \le 8$ variables, what is the minimum $m$ for which $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, \dots, z_m]]; z_1, \dots, z_m)$ is $\Pi^0_1$-complete (versus decidable at $m = 1$)?*
