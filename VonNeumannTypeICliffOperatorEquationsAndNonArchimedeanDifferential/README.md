# The Noncommutative Type-I Measurable Cliff, Operator Equations in $\mathcal{B}(\mathcal{H})$ and Properly Infinite Factors, Non-Archimedean Differential Sandwiches, and Automatic Finite Generation in Rigid Geometry

This note establishes three families of theorems advancing the operator-algebraic, non-Archimedean differential, and rigid-analytic Diophantine decidability frontiers:

1. **The Noncommutative Type-I Measurable Cliff and Properly Infinite Factors ($\mathcal{B}(\mathcal{H})$, Type $\mathrm{II}_\infty$, Type $\mathrm{III}$):**
   - For every finite Type $\mathrm{I}$ von Neumann algebra $\mathcal{M} = \bigoplus_{j=1}^r M_{n_j}(L^\infty(D_j, \mu_j; \mathbb{C})) \oplus \bigoplus_{l=1}^q M_{m_l}(\mathbb{C})$ (with bounded semialgebraic open $D_j \subset \mathbb{C}^{d_j}$), solvability of finite systems of noncommutative polynomial equations—and even **$*$-polynomial equations** involving adjoints $X_t^*$—with bounded semialgebraic (in particular, polynomial) matrix constants is **decidable**, contrasting sharply with the $\Sigma^0_1$-hardness of $M_n(C(\overline{D}, \mathbb{C}))$ for $d \ge 2$ (and giving a $\Pi^0_1$-hard noncommutative continuity gap).
   - Crossing from finite Type $\mathrm{I}$ to infinite Type $\mathrm{I}_\infty$, we prove that in the **full bounded operator algebra $\mathcal{B}(\mathcal{H})$** on a separable Hilbert space $\mathcal{H} \cong H^2(\mathbb{D}^2)$, the exact commutant of the two commuting unilateral shifts $T_1 = S \otimes I$ and $T_2 = I \otimes S$ is $\{T_1, T_2\}' = H^\infty(\mathbb{D}^2)$, yielding a **uniform operator-algebra sandwich** showing that $\mathrm{Eq}(\mathcal{A}; T_1, T_2)$ is **undecidable ($\Sigma^0_1$-hard)** for every unital $\mathbb{Q}$-subalgebra $\mathcal{A} \subseteq \mathcal{B}(\mathcal{H})$ containing $T_1, T_2$ (including $\mathcal{B}(\mathcal{H})$ itself). This exhibits a sharp **normal-vs-nonnormal commutant dichotomy** ($L^\infty(\mathbb{T}^2)$ decidable vs. $H^\infty(\mathbb{D}^2)$ $\Sigma^0_1$-hard).
   - Via a self-contained slice-map commutant identity, this extends to **every properly infinite factor $\mathcal{M}$ on a separable Hilbert space**—covering all Type $\mathrm{I}_\infty$, Type $\mathrm{II}_\infty$ (including $L(F_2) \mathbin{\bar{\otimes}} \mathcal{B}(\mathcal{H})$ and the hyperfinite $\mathrm{II}_\infty$ factor), and Type $\mathrm{III}$ factors—using at most $4$ operator constants.
   - Conversely, we exhibit an explicit diagonal operator in the essential commutant $\{T_1, T_2\}_e' \setminus (H^\infty(\mathbb{D}^2) + \mathcal{K})$, identifying a concrete obstruction to lifting the commutant method to the Calkin algebra $\mathcal{Q}(\mathcal{H})$.
2. **Non-Archimedean Differential Sandwich Theorem (Discrete and Nondiscrete, Including $\mathbb{C}_p$):**
   - Because $|n| \le 1$ for all $n \in \mathbb{Z}$ in every non-Archimedean field $L$, partial differentiation $\partial_{z_j}$ is a **contractive** derivation on both the Tate algebra $L\langle z_1, \dots, z_m\rangle$ and the bounded open-polydisc algebra $\mathcal{O}_b(D^\circ_m(L))$.
   - For **every** complete non-Archimedean valued field $L$ of characteristic $0$ (discrete or nondiscrete, including $\mathbb{Q}_p$ and $\mathbb{C}_p$) and every $m \ge 1$, a single $3$-equation first-order algebraic ODE using only $\partial_1 = \frac{\partial}{\partial z_1}$ defines precisely $\mathbb{Z}_{\ge 0}$ across every differential ring $\mathbb{Z}[z_1] \subseteq R \subseteq L\langle z_1, \dots, z_m\rangle$, proving $\Sigma^0_1$-hardness of $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}_p\langle z_1, \dots, z_m\rangle; z_1)$ (bypassing the nondiscrete closed-unit-ball obstruction for plain $\mathrm{H10}$).
   - Shifting the evaluation anchor from $1$ to any $a \in \mathfrak{m}_L \setminus \{0\}$ (e.g., $a = p$) gives a unified differential sandwich across $\mathbb{Z}[a, a^{-1}, z_1] \subseteq R \subseteq \mathcal{O}(D^\circ_m(L))$, proving $\Sigma^0_1$-hardness of $\mathrm{H10}^{\mathrm{diff}}(\mathcal{O}_b(D^\circ_m(\mathbb{C}_p)); p, z_1)$ and $\mathrm{H10}^{\mathrm{diff}}(\mathcal{O}(D^\circ_m(\mathbb{C}_p)); p, z_1)$.
3. **Automatic Finite Generation in Dimension $1$ and Unconditional Dichotomy for $1$-Dimensional Rigid Analytic Spaces:**
   - Every subring $k[t] \subseteq R \subseteq \mathcal{O}_{F, S}$ of the $S$-integers of a function field $F/k$ of transcendence degree $1$ over a perfect field $k$ ($S$ finite nonempty, $t \notin \overline{k}$) is **automatically** a finitely generated $k[u]$-module for an explicit $u \in R$, hence a finitely generated Noetherian $k$-algebra; the same holds for every $k$-subalgebra of a finite product of finitely generated $k$-domains of Krull dimension $\le 1$ (sharp at dimension $1$, as witnessed by $k + x k[x, y] \subset k[x, y]$).
   - Combining this with an existential definition of the topologically nilpotent ideal $\mathcal{O}(X)^{\circ\circ} = \{f \in \mathcal{O}(X) : \exists h \in \mathcal{O}(X)^\circ,\; f^e = \pi h\}$ removes the finite-generation hypothesis completely in dimension $1$, yielding an **unconditional finite/infinite-dimensional decidability dichotomy** for all $1$-dimensional quasi-compact reduced rigid analytic spaces over non-Archimedean local fields.

Every major statement is tagged `[PROVED]` (complete self-contained proof herein), `[PROVED-MOD-CITED]` (proved herein modulo explicitly named published or companion-paper theorems), or `[OPEN]`.

---

## 1. The Noncommutative Type-I Measurable Cliff and Properly Infinite Operator Algebras

For a unital ring (resp. unital $*$-ring) $\mathcal{B}$ and a finite tuple $\mathbf{C} = (C_1, \dots, C_s)$ in $\mathcal{B}$, let $\mathrm{Eq}(\mathcal{B}; \mathbf{C})$ (resp. $\mathrm{Eq}^*(\mathcal{B}; \mathbf{C})$) denote the decision problem for solvability in $\mathcal{B}$ of finite systems of noncommutative polynomial equations $P_1(X_1, \dots, X_m) = \dots = P_k(X_1, \dots, X_m) = 0$ with $P_\ell \in \mathbb{Z}\langle C_1, \dots, C_s, X_1, \dots, X_m\rangle$ (resp. $P_\ell \in \mathbb{Z}\langle C_1, \dots, C_s, C_1^*, \dots, C_s^*, X_1, \dots, X_m, X_1^*, \dots, X_m^*\rangle$).

### 1.1 Decidability of Polynomial and $*$-Polynomial Equations in Finite Type $\mathrm{I}$ von Neumann Algebras

Throughout this subsection, $\mathbb{R}_{\mathrm{alg}}$ denotes the field of real algebraic numbers, $\mu_j$ denotes Lebesgue measure on $\mathbb{C}^{d_j} \cong \mathbb{R}^{2 d_j}$, and a *semialgebraic* set or function means one defined by a quantifier-free formula over $\mathbb{R}_{\mathrm{alg}}$.

#### Theorem 1.1 (The Noncommutative Type-$\mathrm{I}_n$ Measurable Cliff) `[PROVED-MOD-CITED]`
Let
$$\mathcal{M} = \bigoplus_{j=1}^r M_{n_j}\big(L^\infty(D_j, \mu_j; \mathbb{C})\big) \;\oplus\; \bigoplus_{l=1}^q M_{m_l}(\mathbb{C})$$
be a finite Type $\mathrm{I}$ von Neumann algebra, where $r, q \ge 0$, $n_j, m_l \ge 1$, and each $D_j \subseteq \mathbb{C}^{d_j}$ ($d_j \ge 1$) is a nonempty bounded semialgebraic open set defined over $\mathbb{R}_{\mathrm{alg}}$. Let $\mathbf{C} = (C_1, \dots, C_s)$ be any finite tuple of elements of $\mathcal{M}$ whose matrix entries in each diffuse summand $M_{n_j}(L^\infty(D_j, \mu_j; \mathbb{C}))$ are bounded semialgebraic functions on $D_j$ defined over $\mathbb{R}_{\mathrm{alg}}$ (in particular, polynomial matrices over $\overline{\mathbb{Q}}[z_1, \dots, z_{d_j}]$) and whose entries in each atomic summand $M_{m_l}(\mathbb{C})$ lie in $\overline{\mathbb{Q}}$. Then:
1. **(Decidability of polynomial and $*$-polynomial equations)** Both $\mathrm{Eq}(\mathcal{M}; \mathbf{C})$ and $\mathrm{Eq}^*(\mathcal{M}; \mathbf{C})$ are **decidable**.
2. **(Bounded Borel, unbounded Borel, $L^0$, and $L^\infty(\mathbb{T}^d)$ matrix algebras)** The same decidability holds when $L^\infty(D_j, \mu_j; \mathbb{C})$ is replaced by $B_b(D_j, \mathbb{C})$, $B(D_j, \mathbb{C})$, $L^0(D_j, \mu_j; \mathbb{C})$, or $L^\infty(\mathbb{T}^{d_j}, \mu_{\mathrm{Haar}}; \mathbb{C})$ (with rational trigonometric polynomial matrix constants).
3. **(Sharp noncommutative Type-$\mathrm{I}_n$ continuity cliff)** For every $n \ge 1$ and $d \ge 2$ on the open unit ball $D_1 \subset \mathbb{C}^d$,
   - $\mathrm{Eq}(M_n(C(\overline{D_1}, \mathbb{C})); E_{11}, S, z_1 I_n, z_2 I_n)$ is **undecidable ($\Sigma^0_1$-hard)**, whereas
   - $\mathrm{Eq}^*(M_n(L^\infty(D_1, \mu; \mathbb{C})); E_{11}, S, z_1 I_n, z_2 I_n)$ is **decidable**, and the continuity gap $\mathrm{Eq}(M_n(L^\infty(D_1, \mu; \mathbb{C})); E_{11}, S, z_1 I_n, z_2 I_n) \setminus \mathrm{Eq}(M_n(C(\overline{D_1}, \mathbb{C})); E_{11}, S, z_1 I_n, z_2 I_n)$ is **$\Pi^0_1$-hard**.

**Proof.**
(1) A finite $*$-polynomial system $P_1(X, X^*) = \dots = P_k(X, X^*) = 0$ is solvable in the direct sum $\mathcal{M}$ if and only if its projection to each summand is solvable.
- In an atomic summand $M_m(\mathbb{C})$, writing each matrix unknown $X_t = (\alpha_{t, a, b} + i \beta_{t, a, b})_{1 \le a, b \le m}$ (so $(X_t^*)_{a, b} = \alpha_{t, b, a} - i \beta_{t, b, a}$) translates the system entrywise and into real and imaginary parts as a finite real polynomial system over $\mathbb{R}_{\mathrm{alg}}$ in $2 m^2$ real unknowns, whose solvability in $\mathbb{R}$ is decidable by Tarski's theorem for $\mathrm{RCF} = \mathrm{Th}(\mathbb{R}; +, \cdot, <, 0, 1)$.
- In a diffuse summand $M_n(L^\infty(D, \mu; \mathbb{C}))$, write each matrix unknown $X_t = (\alpha_{t, a, b} + i \beta_{t, a, b})_{1 \le a, b \le n}$ with $\alpha_{t, a, b}, \beta_{t, a, b} \in L^\infty(D, \mu; \mathbb{R})$, so $(X_t^*)_{a, b} = \alpha_{t, b, a} - i \beta_{t, b, a}$. Expanding matrix products and separating real and imaginary parts yields a finite system of **commutative** polynomial equations $Q_\nu(f(x), u) = 0$ ($\nu = 1, \dots, N$) in $M := 2 m n^2$ real unknowns $u \in L^\infty(D, \mu; \mathbb{R})^M$, where $f = (f_1, \dots, f_L) \colon D \to \mathbb{R}^L$ is the tuple of real and imaginary parts of the bounded semialgebraic entries of the constants $C_1, \dots, C_s$.

  We verify that solvability of $Q(f(x), u) = 0$ in $L^\infty(D, \mu; \mathbb{R})^M$ is equivalent to the first-order $\mathrm{RCF}$ sentence:
  $$\exists K > 0,\; \forall w \in D,\; \forall \varepsilon > 0,\; \exists x \in D,\; \exists u \in [-K, K]^M,\; \big(\|x - w\|^2 < \varepsilon^2 \;\wedge\; Q(f(x), u) = 0\big). \tag{1.1}$$
  Indeed, for each $K > 0$, let $E_K := \{x \in D : \exists u \in [-K, K]^M,\; Q(f(x), u) = 0\}$. Since $D$ and the graph of $f$ are semialgebraic, $E_K$ is semialgebraic by Tarski–Seidenberg.
  - If $[u] \in L^\infty(D, \mu; \mathbb{R})^M$ solves $Q(f(x), u) = 0$, put $K := \max_j \|u_j\|_\infty + 1$. Then $D \setminus E_K$ is contained in a $\mu$-null set, so $\mu(D \setminus E_K) = 0$. Since $D$ is open, every nonempty open ball in $D$ has positive Lebesgue measure and therefore meets $E_K$; hence $E_K$ is dense in $D$, proving (1.1).
  - Conversely, suppose (1.1) holds. Since $\mathrm{RCF}$ is real closed, there exists $K_0 \in \mathbb{R}_{\mathrm{alg}} \cap (0, \infty)$ such that $E_{K_0}$ is dense in $D$. Because $D$ is open, $\operatorname{int}(D \setminus E_{K_0}) = \emptyset$. By semialgebraic cell decomposition (Bochnak–Coste–Roy, Theorem 2.3.1 and Proposition 2.8.2), a semialgebraic set in $\mathbb{R}^{2d}$ with empty interior has semialgebraic dimension $\le 2d - 1$, hence is contained in a proper real algebraic hypersurface and has Lebesgue measure $0$; thus $\mu(D \setminus E_{K_0}) = 0$. Applying cylindrical algebraic decomposition to the semialgebraic projection $Z_{K_0} := \{(x, u) \in E_{K_0} \times [-K_0, K_0]^M : Q(f(x), u) = 0\} \twoheadrightarrow E_{K_0}$ yields a piecewise-continuous semialgebraic (hence Borel-measurable) section $u \colon E_{K_0} \to [-K_0, K_0]^M$. Extending $u$ by $0$ on the $\mu$-null Borel set $D \setminus E_{K_0}$ produces $[u] \in L^\infty(D, \mu; \mathbb{R})^M$ solving $Q(f(x), u) = 0$ $\mu$-a.e. on $D$.

  Since (1.1) is a computable first-order sentence in $\mathrm{RCF}$, Tarski's decision procedure decides solvability in each summand, hence in $\mathcal{M}$.

(2) The exact same entrywise real-and-imaginary reduction reduces $M_n(B_b(D, \mathbb{C}))$, $M_n(B(D, \mathbb{C}))$, $M_n(L^0(D, \mu; \mathbb{C}))$, and $M_n(L^\infty(\mathbb{T}^d, \mu_{\mathrm{Haar}}; \mathbb{C}))$ (via the rational stereographic parametrization $t_k \mapsto (1 - t_k^2 + 2 i t_k)/(1 + t_k^2)$ of $S^1$) to $\mathrm{RCF}$ sentences: for $B_b(D, \mathbb{C})$ one replaces density of $E_K$ by $E_K = D$; for $B(D, \mathbb{C})$ one drops the bound $K$; for $L^0(D, \mu; \mathbb{C})$ one drops $K$ and retains density.

(3) With $E_{11}$ the $(1, 1)$ matrix unit and $S = \sum_{i=1}^{n-1} E_{i, i+1} + E_{n, 1}$ the cyclic shift matrix, a matrix $X \in M_n(R)$ commutes with $E_{11}$ and $S$ iff $X$ commutes with every $E_{ij} = S^{n - i + 1} E_{11} S^{j - 1}$ iff $X = r I_n$ is scalar. Adding $[X_t, E_{11}] = [X_t, S] = 0$ to the companion-paper sandwich family $S'_G$ on $D_1 \subset \mathbb{C}^d$ ($d \ge 2$, Theorem `D:t:sandwichB`) yields $\Sigma^0_1$-hardness for $M_n(C(\overline{D_1}, \mathbb{C}))$. On the other hand, every $S'_G$ admits a bounded Borel (piecewise-holomorphic) solution on $D_1$ (by local analytic solvability of the lifted elliptic-curve system $\hat{S}_G$ at every point of $\overline{D_1}$ and compactness of $\overline{D_1}$), which lifts to a scalar-matrix solution in $M_n(L^\infty(D_1, \mu; \mathbb{C}))$. Hence $G \notin \mathrm{H10}(\mathbb{Z})$ reduces to the continuity gap, proving $\Pi^0_1$-hardness. $\blacksquare$

---

### 1.2 Operator Equations in $\mathcal{B}(\mathcal{H})$: The Exact Bidisc-Shift Commutant Theorem

Let $\mathbb{D}^2 := \{(z_1, z_2) \in \mathbb{C}^2 : |z_1| < 1,\; |z_2| < 1\}$ be the open unit bidisc, and let $H^2(\mathbb{D}^2)$ be its Hardy space:
$$H^2(\mathbb{D}^2) := \Big\{f(z_1, z_2) = \sum_{m, n \ge 0} a_{m, n} z_1^m z_2^n \in \mathcal{O}(\mathbb{D}^2) : \|f\|_{H^2}^2 := \sum_{m, n \ge 0} |a_{m, n}|^2 < \infty\Big\},$$
with inner product $\langle \sum a_{m, n} z_1^m z_2^n,\, \sum b_{m, n} z_1^m z_2^n \rangle_{H^2} = \sum_{m, n \ge 0} a_{m, n} \overline{b_{m, n}}$ and orthonormal basis $e_{m, n} := z_1^m z_2^n$ ($m, n \ge 0$). Under the isometric isomorphism $H^2(\mathbb{D}^2) \cong \ell^2(\mathbb{Z}_{\ge 0}) \otimes \ell^2(\mathbb{Z}_{\ge 0})$, the two coordinate multiplication operators
$$(T_1 f)(z_1, z_2) := z_1 f(z_1, z_2), \qquad (T_2 f)(z_1, z_2) := z_2 f(z_1, z_2)$$
are the two commuting unilateral shifts $T_1 = S \otimes I$ and $T_2 = I \otimes S$ in $\mathcal{B}(H^2(\mathbb{D}^2))$. Both are isometries ($T_1^* T_1 = T_2^* T_2 = I$) and satisfy $T_1 T_2 = T_2 T_1$.

Let $H^\infty(\mathbb{D}^2)$ be the Banach algebra of bounded holomorphic functions on $\mathbb{D}^2$ with norm $\|\phi\|_\infty := \sup_{w \in \mathbb{D}^2} |\phi(w)|$.

#### Lemma 1.2 (Exact Commutant of the Bidisc Shifts) `[PROVED]`
The commutant $\{T_1, T_2\}' := \{A \in \mathcal{B}(H^2(\mathbb{D}^2)) : A T_1 = T_1 A \text{ and } A T_2 = T_2 A\}$ is precisely
$$\{T_1, T_2\}' = \{M_\phi : \phi \in H^\infty(\mathbb{D}^2)\},$$
where $(M_\phi f)(z) = \phi(z) f(z)$. Moreover, $\phi \mapsto M_\phi$ is an isometric Banach-algebra isomorphism $H^\infty(\mathbb{D}^2) \xrightarrow{\sim} \{T_1, T_2\}'$ sending $z_1 \mapsto T_1$ and $z_2 \mapsto T_2$.

**Proof.**
First, for every $w = (w_1, w_2) \in \mathbb{D}^2$, define the Szegő reproducing kernel
$$k_w(z_1, z_2) := \sum_{m, n \ge 0} \overline{w_1}^m \overline{w_2}^n z_1^m z_2^n = \frac{1}{(1 - \overline{w_1} z_1)(1 - \overline{w_2} z_2)}.$$
Since $|w_1|, |w_2| < 1$, we have $\|k_w\|_{H^2}^2 = (1 - |w_1|^2)^{-1} (1 - |w_2|^2)^{-1} \in (0, \infty)$, so $k_w \in H^2(\mathbb{D}^2) \setminus \{0\}$. For every $f = \sum_{m, n \ge 0} a_{m, n} z_1^m z_2^n \in H^2(\mathbb{D}^2)$, Cauchy–Schwarz ensures absolute convergence of $\sum_{m, n \ge 0} a_{m, n} w_1^m w_2^n = f(w)$, and
$$\langle f, k_w \rangle_{H^2} = \sum_{m, n \ge 0} a_{m, n} w_1^m w_2^n = f(w).$$
In particular, norm convergence in $H^2(\mathbb{D}^2)$ implies pointwise convergence on $\mathbb{D}^2$.

($\supseteq$) Let $\phi \in H^\infty(\mathbb{D}^2)$ and $f \in H^2(\mathbb{D}^2)$. For any $g(z) = \sum_{m, n \ge 0} c_{m, n} z_1^m z_2^n \in \mathcal{O}(\mathbb{D}^2)$ and any $r \in (0, 1)$, Parseval's identity on $\mathbb{T}^2$ gives
$$\frac{1}{(2\pi)^2} \int_0^{2\pi} \int_0^{2\pi} |g(r e^{i\theta_1}, r e^{i\theta_2})|^2 \, d\theta_1 d\theta_2 = \sum_{m, n \ge 0} |c_{m, n}|^2 r^{2m + 2n},$$
whose supremum over $r \in (0, 1)$ is $\sum_{m, n \ge 0} |c_{m, n}|^2$ by monotone convergence. Applying this to $g = \phi f \in \mathcal{O}(\mathbb{D}^2)$ yields, for every $r \in (0, 1)$,
$$\frac{1}{(2\pi)^2} \int_0^{2\pi} \int_0^{2\pi} |\phi(r e^{i\theta_1}, r e^{i\theta_2}) f(r e^{i\theta_1}, r e^{i\theta_2})|^2 \, d\theta_1 d\theta_2 \le \|\phi\|_\infty^2 \cdot \frac{1}{(2\pi)^2} \int_0^{2\pi} \int_0^{2\pi} |f(r e^{i\theta_1}, r e^{i\theta_2})|^2 \, d\theta_1 d\theta_2 \le \|\phi\|_\infty^2 \|f\|_{H^2}^2.$$
Taking $\sup_{0 < r < 1}$ shows $\phi f \in H^2(\mathbb{D}^2)$ with $\|\phi f\|_{H^2} \le \|\phi\|_\infty \|f\|_{H^2}$. Thus $M_\phi \in \mathcal{B}(H^2(\mathbb{D}^2))$ with $\|M_\phi\| \le \|\phi\|_\infty$, and clearly $M_\phi T_j = T_j M_\phi$ ($j = 1, 2$), so $M_\phi \in \{T_1, T_2\}'$.

($\subseteq$) Let $A \in \{T_1, T_2\}'$, and set $\phi := A(1) \in H^2(\mathbb{D}^2) \subseteq \mathcal{O}(\mathbb{D}^2)$ (where $1 = e_{0, 0}$). For every polynomial $p(z_1, z_2) \in \mathbb{C}[z_1, z_2]$, commutation of $A$ with $T_1, T_2$ gives
$$A(p) = A\big(p(T_1, T_2) 1\big) = p(T_1, T_2) A(1) = p \cdot \phi.$$
Given any $f \in H^2(\mathbb{D}^2)$, its partial Taylor sums $p_N$ converge to $f$ in $H^2(\mathbb{D}^2)$, so $A(p_N) \to A(f)$ in $H^2(\mathbb{D}^2)$, hence pointwise on $\mathbb{D}^2$; simultaneously $A(p_N)(w) = \phi(w) p_N(w) \to \phi(w) f(w)$ for every $w \in \mathbb{D}^2$. Thus $(A f)(w) = \phi(w) f(w)$ for all $f \in H^2(\mathbb{D}^2)$ and $w \in \mathbb{D}^2$.

Consequently, for every $w \in \mathbb{D}^2$ and every $f \in H^2(\mathbb{D}^2)$,
$$\langle f, A^* k_w \rangle_{H^2} = \langle A f, k_w \rangle_{H^2} = (A f)(w) = \phi(w) f(w) = \langle f, \overline{\phi(w)} k_w \rangle_{H^2},$$
so $A^* k_w = \overline{\phi(w)} k_w$. Since $k_w \neq 0$, taking norms yields
$$|\phi(w)| \|k_w\|_{H^2} = \|A^* k_w\|_{H^2} \le \|A^*\| \|k_w\|_{H^2} = \|A\| \|k_w\|_{H^2} \implies |\phi(w)| \le \|A\|$$
for all $w \in \mathbb{D}^2$. Therefore $\phi \in H^\infty(\mathbb{D}^2)$ with $\|\phi\|_\infty \le \|A\|$, and $A = M_\phi$. Combining both inequalities gives $\|M_\phi\| = \|\phi\|_\infty$, and $\phi = M_\phi(1)$ gives injectivity. $\blacksquare$

#### Theorem 1.3 (The $\mathcal{B}(\mathcal{H})$ Operator-Equation Sandwich Theorem) `[PROVED-MOD-CITED]`
Let $\mathcal{H} \cong H^2(\mathbb{D}^2)$ be a separable infinite-dimensional complex Hilbert space, and let $T_1 = S \otimes I$ and $T_2 = I \otimes S$ in $\mathcal{B}(\mathcal{H})$ be the two commuting unilateral shifts. There is a computable map $G \mapsto \mathcal{S}_G$ from finite systems of integer Diophantine equations to finite systems of noncommutative polynomial equations over $\mathbb{Z}\langle T_1, T_2 \rangle$ such that, for **every** unital $\mathbb{Q}$-subalgebra $\mathcal{A} \subseteq \mathcal{B}(\mathcal{H})$ containing $T_1$ and $T_2$—including:
- the polynomial algebra $\mathbb{Q}[T_1, T_2]$ and the bidisc algebra $A(\mathbb{D}^2)$,
- the analytic Toeplitz algebra $H^\infty(\mathbb{D}^2)$ and the Toeplitz $C^*$-algebra $\mathcal{T}(\mathbb{D}^2) = \mathcal{T} \otimes \mathcal{T}$,
- the **full bounded operator algebra $\mathcal{B}(\mathcal{H})$** (the Type $\mathrm{I}_\infty$ factor),

the system $\mathcal{S}_G$ is solvable in $\mathcal{A}$ if and only if $G \in \mathrm{H10}(\mathbb{Z})$ (and when solvable, admits a solution in $\mathbb{Q}[T_1, T_2]$). In particular, $\mathrm{Eq}(\mathcal{B}(\mathcal{H}); T_1, T_2)$ and $\mathrm{Eq}^*(\mathcal{B}(\mathcal{H}); T_1, T_2)$ are **undecidable ($\Sigma^0_1$-hard)**.

**Proof.**
Let $D_1 = \{(z_1, z_2) \in \mathbb{C}^2 : |z_1|^2 + |z_2|^2 < 1\} \subset \mathbb{D}^2$ be the open unit ball, and let $G \mapsto S'_G(z_1, z_2; u_1, \dots, u_M)$ be the computable sandwich reduction of companion-paper Theorem `D:t:sandwichB` on $D_1$. Form the noncommutative system $\mathcal{S}_G$ over $\mathbb{Z}\langle T_1, T_2 \rangle$ in unknowns $X_1, \dots, X_M$ consisting of $S'_G(T_1, T_2; X_1, \dots, X_M) = 0$ (with any fixed factor ordering in each monomial) together with the $2M$ commutator equations
$$X_j T_1 - T_1 X_j = 0, \qquad X_j T_2 - T_2 X_j = 0 \qquad (1 \le j \le M).$$
- ($\Rightarrow$) If $G \in \mathrm{H10}(\mathbb{Z})$, then by Theorem `D:t:sandwichB`, $S'_G$ admits a solution $u \in \mathbb{Q}[z_1, z_2]^M$. Since $T_1 T_2 = T_2 T_1$, setting $X_j := u_j(T_1, T_2) \in \mathbb{Q}[T_1, T_2] \subseteq \mathcal{A}$ solves $S'_G$ and commutes with $T_1, T_2$, hence solves $\mathcal{S}_G$ in $\mathcal{A}$.
- ($\Leftarrow$) Suppose $X \in \mathcal{A}^M \subseteq \mathcal{B}(\mathcal{H})^M$ solves $\mathcal{S}_G$. By the commutator equations and Lemma 1.2, each $X_j = M_{\phi_j}$ for a unique $\phi_j \in H^\infty(\mathbb{D}^2)$, and $(\phi_1, \dots, \phi_M)$ solves $S'_G$ in $H^\infty(\mathbb{D}^2)$. Restricting to $D_1 \subset \mathbb{D}^2$ yields a solution of $S'_G$ in $C(D_1, \mathbb{C})$, so $G \in \mathrm{H10}(\mathbb{Z})$ by Theorem `D:t:sandwichB`.

Undecidability and $\Sigma^0_1$-hardness follow from Matiyasevich's theorem. $\blacksquare$

> **Remark 1.4 (The Normal-vs-Nonnormal Commutant Dichotomy in $\mathcal{B}(\mathcal{H})$).** Theorem 1.3 depends crucially on the *non-normality* of the commuting isometries $T_1, T_2$. If instead $U_1 = U \otimes I$ and $U_2 = I \otimes U$ are the two commuting *bilateral* shifts (unitary, hence normal) on $\ell^2(\mathbb{Z}^2) \cong L^2(\mathbb{T}^2)$, then by Fuglede's theorem $\{U_1, U_2\}' = \{U_1, U_1^*, U_2, U_2^*\}' = L^\infty(\mathbb{T}^2, \mu_{\mathrm{Haar}}; \mathbb{C})$, whose Diophantine problem is **decidable** by Theorem 1.1(2). Non-normality of $T_1, T_2$ locks the commutant to *holomorphic* $H^\infty(\mathbb{D}^2)$ rather than *measurable* $L^\infty(\mathbb{T}^2)$, crossing the measurable-vs-analytic cliff inside $\mathcal{B}(\mathcal{H})$ itself.

---

### 1.3 Extension to Type $\mathrm{II}_\infty$ Factors and Every Properly Infinite Factor

#### Theorem 1.5 (Undecidability of Operator Equations in Properly Infinite Factors: Types $\mathrm{I}_\infty$, $\mathrm{II}_\infty$, $\mathrm{III}$) `[PROVED-MOD-CITED]`
1. **(Slice-map commutant identity — self-contained)** Let $\mathcal{N} \subseteq \mathcal{B}(\mathcal{K})$ be any factor ($Z(\mathcal{N}) = \mathbb{C} \cdot 1_{\mathcal{K}}$), and let $\{A_1, \dots, A_r\} \subset \mathcal{N}$ be a finite subset satisfying $\{A_1, \dots, A_r\}' \cap \mathcal{N} = \mathbb{C} \cdot 1_{\mathcal{K}}$ (for instance, generators of $\mathcal{N}$ as a von Neumann algebra together with their adjoints). In the tensor-product von Neumann algebra $\mathcal{M} := \mathcal{N} \mathbin{\bar{\otimes}} \mathcal{B}(H^2(\mathbb{D}^2))$, the relative commutant of the $r + 2$ constants $\mathbf{C} := (A_1 \otimes 1, \dots, A_r \otimes 1,\; 1 \otimes T_1,\; 1 \otimes T_2)$ is
   $$\mathcal{M} \cap \mathbf{C}' = 1_{\mathcal{N}} \otimes H^\infty(\mathbb{D}^2) \cong H^\infty(\mathbb{D}^2).$$
   Consequently, $\mathrm{Eq}(\mathcal{M}; \mathbf{C})$ is **undecidable ($\Sigma^0_1$-hard)**.
2. **(Explicit Type $\mathrm{II}_\infty$ factors)** For every finitely generated ICC discrete group $\Gamma = \langle s_1, \dots, s_k \rangle$ (for example $\Gamma = F_2$), the Type $\mathrm{II}_\infty$ factor $\mathcal{M} = L(\Gamma) \mathbin{\bar{\otimes}} \mathcal{B}(\mathcal{H})$ has **undecidable ($\Sigma^0_1$-hard)** $\mathrm{Eq}(\mathcal{M}; \mathbf{C})$ with the explicit $2k + 2$ constants $(\lambda_{s_j} \otimes 1, \lambda_{s_j^{-1}} \otimes 1, 1 \otimes T_1, 1 \otimes T_2)$.
3. **(All properly infinite factors on a separable Hilbert space)** For **every** properly infinite factor $\mathcal{M}$ acting on a separable Hilbert space—covering every Type $\mathrm{I}_\infty$, Type $\mathrm{II}_\infty$ (including the hyperfinite $\mathrm{II}_\infty$ factor $R_{0, 1}$), and Type $\mathrm{III}$ factor—there exist four constants $C_1, C_2, C_3, C_4 \in \mathcal{M}$ such that $\mathrm{Eq}(\mathcal{M}; C_1, C_2, C_3, C_4)$ is **undecidable ($\Sigma^0_1$-hard)**.

**Proof.**
(1) Clearly $1_{\mathcal{N}} \otimes H^\infty(\mathbb{D}^2) \subseteq \mathcal{M} \cap \mathbf{C}'$. Conversely, let $X \in \mathcal{M} \cap \mathbf{C}'$. For each pair $\xi, \eta \in H^2(\mathbb{D}^2)$, define the bounded operator $R_{\xi, \eta}(X) \in \mathcal{B}(\mathcal{K})$ via the bounded sesquilinear form
$$\langle R_{\xi, \eta}(X) u, v \rangle_{\mathcal{K}} := \langle X (u \otimes \xi),\, v \otimes \eta \rangle_{\mathcal{K} \otimes H^2(\mathbb{D}^2)} \qquad (u, v \in \mathcal{K}).$$
For every $B' \in \mathcal{N}'$, the operator $B' \otimes 1$ commutes with $\mathcal{N} \otimes \mathcal{B}(H^2(\mathbb{D}^2))$ and hence with $X \in \mathcal{M} = (\mathcal{N} \otimes \mathcal{B}(H^2(\mathbb{D}^2)))''$; therefore $B'$ commutes with $R_{\xi, \eta}(X)$, giving $R_{\xi, \eta}(X) \in \mathcal{N}'' = \mathcal{N}$.

Moreover, since $X$ commutes with $A_j \otimes 1$ ($1 \le j \le r$), for all $u, v \in \mathcal{K}$ we have
$$\langle R_{\xi, \eta}(X) A_j u, v \rangle = \langle X (A_j u \otimes \xi), v \otimes \eta \rangle = \langle (A_j \otimes 1) X (u \otimes \xi), v \otimes \eta \rangle = \langle X (u \otimes \xi), A_j^* v \otimes \eta \rangle = \langle A_j R_{\xi, \eta}(X) u, v \rangle,$$
so $R_{\xi, \eta}(X) \in \{A_1, \dots, A_r\}' \cap \mathcal{N} = \mathbb{C} \cdot 1_{\mathcal{K}}$. Thus there is a unique scalar $\lambda(\xi, \eta) \in \mathbb{C}$ with $R_{\xi, \eta}(X) = \lambda(\xi, \eta) 1_{\mathcal{K}}$. Fixing a unit vector $u_0 \in \mathcal{K}$, the bounded sesquilinear form $\lambda(\xi, \eta) = \langle X(u_0 \otimes \xi), u_0 \otimes \eta \rangle$ defines a unique operator $B \in \mathcal{B}(H^2(\mathbb{D}^2))$ with $\langle B \xi, \eta \rangle = \lambda(\xi, \eta)$. Then for all $u, v \in \mathcal{K}$ and $\xi, \eta \in H^2(\mathbb{D}^2)$,
$$\langle X(u \otimes \xi), v \otimes \eta \rangle = \langle R_{\xi, \eta}(X) u, v \rangle = \lambda(\xi, \eta) \langle u, v \rangle = \langle (1_{\mathcal{N}} \otimes B)(u \otimes \xi), v \otimes \eta \rangle,$$
whence $X = 1_{\mathcal{N}} \otimes B$. Finally, commutation of $X$ with $1 \otimes T_1$ and $1 \otimes T_2$ forces $B \in \{T_1, T_2\}' = H^\infty(\mathbb{D}^2)$ by Lemma 1.2. Adding the $r + 2$ commutator equations $[X_t, C_l] = 0$ to the sandwich family $S'_G$ gives $\mathrm{H10}(H^\infty(\mathbb{D}^2); z_1, z_2) \le_{\mathrm{m}} \mathrm{Eq}(\mathcal{M}; \mathbf{C})$, hence $\Sigma^0_1$-hardness.

(2) When $\Gamma = \langle s_1, \dots, s_k \rangle$ is ICC, $L(\Gamma)$ is a $\mathrm{II}_1$ factor generated as a von Neumann algebra by $\{\lambda_{s_j}, \lambda_{s_j^{-1}} : 1 \le j \le k\}$, so $\{\lambda_{s_j}, \lambda_{s_j^{-1}}\}' \cap L(\Gamma) = Z(L(\Gamma)) = \mathbb{C} \cdot 1$. Apply (1).

(3) If $\mathcal{M}$ is any properly infinite factor on a separable Hilbert space, then $1_{\mathcal{M}}$ decomposes as a countable orthogonal sum $1_{\mathcal{M}} = \sum_{n=1}^\infty p_n$ of projections equivalent to $1_{\mathcal{M}}$, inducing a $*$-isomorphism $\mathcal{M} \cong \mathcal{M} \mathbin{\bar{\otimes}} \mathcal{B}(H^2(\mathbb{D}^2))$. By Wogen's theorem (1969), every properly infinite von Neumann algebra on a separable Hilbert space is singly generated as a von Neumann algebra by a single operator $W \in \mathcal{M}$, hence by the two self-adjoint operators $A_1 = \frac{1}{2}(W + W^*)$ and $A_2 = \frac{1}{2i}(W - W^*)$, which satisfy $\{A_1, A_2\}' \cap \mathcal{M} = Z(\mathcal{M}) = \mathbb{C} \cdot 1$. Apply (1) with $r = 2$. $\blacksquare$

---

### 1.4 Obstruction in the Calkin Algebra $\mathcal{Q}(\mathcal{H})$ and Open Problems

Let $\mathcal{K}(\mathcal{H}) \subset \mathcal{B}(\mathcal{H})$ be the ideal of compact operators and $\pi \colon \mathcal{B}(\mathcal{H}) \twoheadrightarrow \mathcal{Q}(\mathcal{H}) = \mathcal{B}(\mathcal{H})/\mathcal{K}(\mathcal{H})$ the Calkin quotient map. In $\mathcal{Q}(H^2(\mathbb{D}^2))$, the relative commutant of $\{\pi(T_1), \pi(T_2)\}$ is the image of the *essential commutant* $\{T_1, T_2\}_e' := \{A \in \mathcal{B}(H^2(\mathbb{D}^2)) : [A, T_1], [A, T_2] \in \mathcal{K}\}$. Unlike Lemma 1.2, this essential commutant does **not** collapse to $H^\infty(\mathbb{D}^2) + \mathcal{K}$:

#### Proposition 1.6 (Essential-Commutant Obstruction for Bidisc Shifts in $\mathcal{Q}(\mathcal{H})$) `[PROVED]`
Let $A \in \mathcal{B}(H^2(\mathbb{D}^2))$ be the diagonal operator $A e_{m, n} := \sin(\ln(1 + m + n))\, e_{m, n}$ in the orthonormal basis $e_{m, n} = z_1^m z_2^n$. Then:
1. $A$ is self-adjoint and $A \in \{T_1, T_2\}_e'$ (so $\pi(A)$ commutes with $\pi(T_1)$ and $\pi(T_2)$ in $\mathcal{Q}(H^2(\mathbb{D}^2))$);
2. $A \notin H^\infty(\mathbb{D}^2) + \mathcal{K}(H^2(\mathbb{D}^2))$.

**Proof.**
(1) Clearly $A = A^*$ and $\|A\| \le 1$. Since $(A T_1 - T_1 A) e_{m, n} = (c_{m+1, n} - c_{m, n}) e_{m+1, n}$ and $(A T_2 - T_2 A) e_{m, n} = (c_{m, n+1} - c_{m, n}) e_{m, n+1}$ where $c_{m, n} = \sin(\ln(1 + m + n))$, the mean value theorem gives
$$|c_{m+1, n} - c_{m, n}| = |c_{m, n+1} - c_{m, n}| \le \ln\Big(1 + \frac{1}{1 + m + n}\Big) \le \frac{1}{1 + m + n} \longrightarrow 0 \qquad \text{as } m + n \to \infty.$$
Hence $[A, T_1]$ and $[A, T_2]$ are norm limits of finite-rank operators, hence compact.

(2) Suppose for contradiction that $A = M_\phi + K$ with $\phi \in H^\infty(\mathbb{D}^2)$ and $K \in \mathcal{K}$. Since $A$ is self-adjoint, $M_\phi - M_\phi^* = K^* - K \in \mathcal{K}$. For every $r \in (0, 1)$ and $w = (r e^{i\theta_1}, r e^{i\theta_2}) \in \mathbb{D}^2$, the normalized reproducing kernels $\hat{k}_w := k_w / \|k_w\|_{H^2}$ converge weakly to $0$ as $r \uparrow 1$ (since $\langle e_{m, n}, \hat{k}_w \rangle = w_1^m w_2^n \sqrt{(1 - |w_1|^2)(1 - |w_2|^2)} \to 0$). Since $K^* - K$ is compact, $\|(K^* - K) \hat{k}_w\| \to 0$, so
$$2 i \operatorname{Im}\phi(w) = \langle (M_\phi - M_\phi^*) \hat{k}_w, \hat{k}_w \rangle = \langle (K^* - K) \hat{k}_w, \hat{k}_w \rangle \longrightarrow 0 \qquad \text{as } r \uparrow 1,$$
uniformly in $(\theta_1, \theta_2) \in \mathbb{T}^2$. By the maximum principle for the harmonic function $\operatorname{Im}\phi$ on $\mathbb{D}^2$, $\operatorname{Im}\phi \equiv 0$, so the holomorphic function $\phi$ is a real constant $c \in \mathbb{R}$. Then $A - c I = K$ would be compact, forcing $c_{m, n} = \sin(\ln(1 + m + n)) \to c$ as $m + n \to \infty$, which is false since $\sin(\ln(1 + k))$ accumulates at every point of $[-1, 1]$. $\blacksquare$

> **Open Problem 1.7** `[OPEN]`
> 1. **(Calkin algebra)** Does there exist a finite tuple $\mathbf{c}$ in the Calkin algebra $\mathcal{Q}(\mathcal{H})$ such that $\mathrm{Eq}(\mathcal{Q}(\mathcal{H}); \mathbf{c})$ is undecidable?
> 2. **($\mathrm{II}_1$ factors)** Theorem 1.1 resolves finite Type $\mathrm{I}$ von Neumann algebras as decidable, while Theorem 1.5 resolves all properly infinite factors (Types $\mathrm{I}_\infty$, $\mathrm{II}_\infty$, $\mathrm{III}$) as $\Sigma^0_1$-hard. What is the decidability status of $\mathrm{Eq}(\mathcal{M}; \mathbf{c})$ for a Type $\mathrm{II}_1$ factor $\mathcal{M}$ (such as the hyperfinite $\mathrm{II}_1$ factor $R$ or $L(F_2)$)?

---

## 2. The Non-Archimedean Differential Sandwich Theorem

Let $(L, |\cdot|)$ be a complete non-Archimedean valued field with valuation ring $\mathcal{O}_L = \{c \in L : |c| \le 1\}$ and maximal ideal $\mathfrak{m}_L = \{c \in L : |c| < 1\}$. For $m \ge 1$, consider the four fundamental non-Archimedean $L$-algebras of analytic functions:
- **Entire analytic functions:** $\mathcal{O}(\mathbb{A}^{m,\mathrm{an}}_L) := \{\sum_{\alpha \in \mathbb{N}^m} a_\alpha z^\alpha \in L[[z_1, \dots, z_m]] : \forall R > 0,\; |a_\alpha| R^{|\alpha|} \to 0\}$;
- **Tate algebra (closed unit polydisc):** $L\langle z_1, \dots, z_m\rangle := \{\sum_{\alpha \in \mathbb{N}^m} a_\alpha z^\alpha : |a_\alpha| \to 0 \text{ as } |\alpha| \to \infty\}$, with $\|f\| := \sup_\alpha |a_\alpha|$;
- **Bounded open-polydisc algebra:** $\mathcal{O}_b(D^\circ_m(L)) := \{\sum_{\alpha \in \mathbb{N}^m} a_\alpha z^\alpha : \|f\| := \sup_\alpha |a_\alpha| < \infty\}$;
- **All open-polydisc analytic functions:** $\mathcal{O}(D^\circ_m(L)) := \{\sum_{\alpha \in \mathbb{N}^m} a_\alpha z^\alpha : \forall \rho \in (0, 1),\; |a_\alpha| \rho^{|\alpha|} \to 0\}$.

Note the chain of inclusions:
$$L[z_1, \dots, z_m] \subset \mathcal{O}(\mathbb{A}^{m,\mathrm{an}}_L) \subset L\langle z_1, \dots, z_m\rangle \subset \mathcal{O}_b(D^\circ_m(L)) \subset \mathcal{O}(D^\circ_m(L)) \subset L[[z_1, \dots, z_m]].$$

#### Lemma 2.1 (Contractivity of Non-Archimedean Partial Derivations) `[PROVED]`
For every complete non-Archimedean valued field $(L, |\cdot|)$, every $m \ge 1$, and every $1 \le j \le m$, the formal partial derivative $\partial_j := \frac{\partial}{\partial z_j}$ on $L[[z_1, \dots, z_m]]$ restricts to a derivation on each of $\mathcal{O}(\mathbb{A}^{m,\mathrm{an}}_L)$, $L\langle z_1, \dots, z_m\rangle$, $\mathcal{O}_b(D^\circ_m(L))$, and $\mathcal{O}(D^\circ_m(L))$. Moreover, on $L\langle z_1, \dots, z_m\rangle$ and $\mathcal{O}_b(D^\circ_m(L))$, $\partial_j$ is **contractive**: $\|\partial_j f\| \le \|f\|$.

**Proof.**
Because $|\cdot|$ is non-Archimedean, $|n| = |1 + \dots + 1| \le 1$ for every $n \in \mathbb{Z}_{\ge 1}$. For $f = \sum_\alpha a_\alpha z^\alpha$, we have $\partial_j f = \sum_{\alpha_j \ge 1} \alpha_j a_\alpha z^{\alpha - e_j}$, and for every $\alpha$ with $\alpha_j \ge 1$ and every $r > 0$,
$$|\alpha_j a_\alpha| r^{|\alpha| - 1} \le r^{-1} |a_\alpha| r^{|\alpha|}.$$
Taking $r = 1$ gives $|\alpha_j a_\alpha| \le |a_\alpha|$, proving both invariance and contractivity $\|\partial_j f\| \le \|f\|$ on $L\langle z_1, \dots, z_m\rangle$ and $\mathcal{O}_b(D^\circ_m(L))$; taking arbitrary $r = R > 0$ (resp. $r = \rho \in (0, 1)$) proves invariance of $\mathcal{O}(\mathbb{A}^{m,\mathrm{an}}_L)$ (resp. $\mathcal{O}(D^\circ_m(L))$). $\blacksquare$

For a differential ring $(R, \partial_1)$ with distinguished elements $\mathbf{c}$, let $\mathrm{H10}^{\mathrm{diff}}(R; \mathbf{c})$ denote the decision problem for solvability in $R$ of finite systems of algebraic differential equations over $\mathbb{Z}[\mathbf{c}]$ using $\partial_1$.

#### Theorem 2.2 (Non-Archimedean Differential Sandwich Theorem) `[PROVED-MOD-CITED]`
Let $(L, |\cdot|)$ be **any** complete non-Archimedean valued field of **characteristic $0$** (discrete or nondiscrete, including $\mathbb{Q}_p$, every finite extension of $\mathbb{Q}_p$, and $\mathbb{C}_p$), and let $m \ge 1$. Equip all rings below with the **single** partial derivation $\partial_1 = \frac{\partial}{\partial z_1}$.

1. **(Closed-polydisc / Tate differential sandwich — no extra constants)** Consider the $3$-equation first-order algebraic ODE system over $\mathbb{Z}[z_1]$:
   $$\mathcal{N}_1(c, u, v): \qquad \partial_1 c = 0, \qquad z_1 \partial_1 u = c u, \qquad u - 1 = (z_1 - 1) v. \tag{2.1}$$
   For **every** differential ring $R$ with
   $$\mathbb{Z}[z_1] \subseteq R \subseteq L\langle z_1, \dots, z_m\rangle$$
   (including $\mathbb{Z}[z_1]$, $L[z_1, \dots, z_m]$, $\mathcal{O}(\mathbb{A}^{m,\mathrm{an}}_L)$, and $L\langle z_1, \dots, z_m\rangle$), an element $c \in R$ admits $(u, v) \in R^2$ solving (2.1) **if and only if** $c \in \mathbb{Z}_{\ge 0}$ (with witness $(u, v) = (z_1^n, \sum_{j=0}^{n-1} z_1^j) \in \mathbb{Z}[z_1]^2$ when $c = n$). Consequently, there is a single computable family $G \mapsto D_G$ of first-order algebraic ODEs over $\mathbb{Z}[z_1]$ proving that $\mathrm{H10}^{\mathrm{diff}}(R; z_1)$ is **undecidable ($\Sigma^0_1$-hard)** for every such $R$—in particular for $\mathbb{C}_p\langle z_1, \dots, z_m\rangle$ and $\mathbb{Q}_p\langle z_1, \dots, z_m\rangle$.

2. **(Open-polydisc / $\mathcal{O}_b$ differential sandwich)** Assume $|\cdot|$ is nontrivial, and fix any $a \in \mathfrak{m}_L \setminus \{0\}$ (so $0 < |a| < 1$; e.g., $a = p$ when $L = \mathbb{Q}_p$ or $\mathbb{C}_p$). Consider the $3$-equation first-order algebraic ODE system over $\mathbb{Z}[a, z_1]$:
   $$\mathcal{N}_a(c, u, v): \qquad \partial_1 c = 0, \qquad z_1 \partial_1 u = c u, \qquad u - 1 = (z_1 - a) v. \tag{2.2}$$
   For **every** differential ring $R$ with
   $$\mathbb{Z}[a, a^{-1}, z_1] \subseteq R \subseteq \mathcal{O}(D^\circ_m(L))$$
   (including $L[z_1, \dots, z_m]$, $\mathcal{O}(\mathbb{A}^{m,\mathrm{an}}_L)$, $L\langle z_1, \dots, z_m\rangle$, $\mathcal{O}_b(D^\circ_m(L))$, and $\mathcal{O}(D^\circ_m(L))$), an element $c \in R$ admits $(u, v) \in R^2$ solving (2.2) **if and only if** $c \in \mathbb{Z}_{\ge 0}$ (with witness $(u, v) = (a^{-n} z_1^n,\, a^{-n} \sum_{j=0}^{n-1} a^{n-1-j} z_1^j) \in \mathbb{Z}[a, a^{-1}, z_1]^2$ when $c = n$). Consequently, $\mathrm{H10}^{\mathrm{diff}}(R; a, z_1)$ is **undecidable ($\Sigma^0_1$-hard)** for every such $R$—in particular for $\mathcal{O}_b(D^\circ_m(\mathbb{C}_p))$ and $\mathcal{O}(D^\circ_m(\mathbb{C}_p))$ with $a = p$.

**Proof.**
We prove (1) and (2) in parallel. Let $R_{\mathrm{top}} := L\langle z_1, \dots, z_m\rangle$ with anchor $b = 1$ in (1), and $R_{\mathrm{top}} := \mathcal{O}(D^\circ_m(L))$ with anchor $b = a \in \mathfrak{m}_L \setminus \{0\}$ in (2). Denote $z' := (z_2, \dots, z_m)$ (empty when $m = 1$) and $R'_{\mathrm{top}} := L\langle z'\rangle$ in (1), $R'_{\mathrm{top}} := \mathcal{O}(D^\circ_{m-1}(L))$ in (2) (with $R'_{\mathrm{top}} = L$ when $m = 1$).

*Sufficiency.* For every $n \in \mathbb{Z}_{\ge 0}$, setting $c = n$, $u = b^{-n} z_1^n$, and $v = b^{-n} \sum_{j=0}^{n-1} b^{n - 1 - j} z_1^j$ (empty sum $0$ for $n = 0$) gives $(c, u, v)$ in $\mathbb{Z}[z_1]^3$ (for $b = 1$) or $\mathbb{Z}[a, a^{-1}, z_1]^3$ (for $b = a$), hence in $R^3$. Direct verification gives $\partial_1 c = 0$, $z_1 \partial_1 u = n b^{-n} z_1^n = c u$, and $(z_1 - b) v = b^{-n}(z_1^n - b^n) = u - 1$.

*Necessity.* First verify that evaluation at $z_1 = b$ defines a ring homomorphism $\mathrm{ev}_{z_1 = b} \colon R_{\mathrm{top}} \to R'_{\mathrm{top}}$:
- In (1) ($b = 1$): if $f = \sum_{k=0}^\infty \sum_{\alpha' \in \mathbb{N}^{m-1}} f_{k, \alpha'} z_1^k (z')^{\alpha'} \in L\langle z_1, \dots, z_m\rangle$, then $|f_{k, \alpha'}| \to 0$ as $k + |\alpha'| \to \infty$, so $g_{\alpha'} := \sum_{k=0}^\infty f_{k, \alpha'}$ converges in $L$ for every $\alpha'$, and $|g_{\alpha'}| \le \sup_{k \ge 0} |f_{k, \alpha'}| \to 0$ as $|\alpha'| \to \infty$; hence $\mathrm{ev}_{z_1 = 1}(f) = \sum_{\alpha'} g_{\alpha'} (z')^{\alpha'} \in L\langle z'\rangle$.
- In (2) ($0 < |a| < 1$): for any $\rho \in (|a|, 1)$ and $f = \sum_{k, \alpha'} f_{k, \alpha'} z_1^k (z')^{\alpha'} \in \mathcal{O}(D^\circ_m(L))$, we have $|f_{k, \alpha'} a^k| \le |f_{k, \alpha'}| \rho^k \to 0$ as $k \to \infty$, so $g_{\alpha'} := \sum_{k=0}^\infty f_{k, \alpha'} a^k$ converges in $L$, and $|g_{\alpha'}| \rho^{|\alpha'|} \le \sup_{k \ge 0} |f_{k, \alpha'}| \rho^{k + |\alpha'|} \to 0$ as $|\alpha'| \to \infty$; hence $\mathrm{ev}_{z_1 = a}(f) \in \mathcal{O}(D^\circ_{m-1}(L))$.

Now let $(c, u, v) \in R_{\mathrm{top}}^3$ solve $\mathcal{N}_b(c, u, v)$. View $R_{\mathrm{top}} \subseteq R'_{\mathrm{top}}[[z_1]]$.
1. Write $c = \sum_{k=0}^\infty c_k z_1^k$ with $c_k \in R'_{\mathrm{top}}$. Since $\partial_1 c = \sum_{k=1}^\infty k c_k z_1^{k-1} = 0$ and $\operatorname{char}(L) = 0$, we have $c_k = 0$ for all $k \ge 1$; hence $c = c_0 \in R'_{\mathrm{top}}$.
2. Applying the ring homomorphism $\mathrm{ev}_{z_1 = b}$ to $u - 1 = (z_1 - b) v$ gives $\mathrm{ev}_{z_1 = b}(u) = 1 \neq 0$, so $u \neq 0$ in $R_{\mathrm{top}}$.
3. Write $u = \sum_{k=0}^\infty u_k z_1^k$ with $u_k \in R'_{\mathrm{top}}$. Since $u \neq 0$, there exists $n \in \mathbb{Z}_{\ge 0}$ with $u_n \neq 0$ in $R'_{\mathrm{top}}$. Comparing the $z_1^n$-coefficient of $z_1 \partial_1 u = c u$ yields
   $$(n - c) u_n = 0 \qquad \text{in } R'_{\mathrm{top}}.$$
   Because $R'_{\mathrm{top}} \subseteq L[[z_2, \dots, z_m]]$ is an **integral domain** and $u_n \neq 0$, we conclude $c = n \in \mathbb{Z}_{\ge 0}$.

Finally, for any integer Diophantine system $G(m_1, \dots, m_s) = 0$, encoding each integer unknown $m_j = c_j^+ - c_j^-$ via $\mathcal{N}_b(c_j^+, u_j^+, v_j^+)$ and $\mathcal{N}_b(c_j^-, u_j^-, v_j^-)$ yields a computable reduction from $\mathrm{H10}(\mathbb{Z})$ to $\mathrm{H10}^{\mathrm{diff}}(R; z_1)$ (in (1)) or $\mathrm{H10}^{\mathrm{diff}}(R; a, z_1)$ (in (2)). Undecidability and $\Sigma^0_1$-hardness follow from Matiyasevich's theorem. $\blacksquare$

> **Remark 2.3 (Contrast with Plain $\mathrm{H10}$ and Characteristic $p > 0$).**
> 1. Over the nondiscrete field $\mathbb{C}_p$, power-root unit-ball definitions $y^\ell = 1 + \pi x^\ell$ define an unbounded set in $\mathbb{C}_p\langle z\rangle$, leaving plain $\mathrm{H10}(\mathbb{C}_p\langle z\rangle; z)$ open. Theorem 2.2 shows that adjoining the single contractive derivation $\frac{d}{dz}$ collapses both $\mathbb{C}_p\langle z_1, \dots, z_m\rangle$ and $\mathcal{O}_b(D^\circ_m(\mathbb{C}_p))$ unconditionally into $\Sigma^0_1$-hard differential sandwiches.
> 2. The hypothesis $\operatorname{char}(L) = 0$ is sharp: in positive characteristic $p > 0$ (e.g., $L = \mathbb{F}_q((s))$), $\partial_1 c = 0$ defines the $p$-th power subring $R^p$ rather than constants, and $z_1 \partial_1 (z_1^n) = n z_1^n$ only determines $n \bmod p$.

---

## 3. Automatic Finite Generation in Dimension $1$ and Unconditional Dichotomy for $1$-Dimensional Rigid Analytic Spaces

### 3.1 Automatic Finite Generation for Subrings of $S$-Integers and $1$-Dimensional Subdirect Products

#### Theorem 3.1 (Automatic Finite Generation in Dimension $1$) `[PROVED]`
Let $k$ be a perfect field (for example, any finite field $k = \mathbb{F}_q$).
1. **(Subrings of $S$-integers of $1$-dimensional function fields)** Let $F / k$ be a finitely generated field extension of transcendence degree $1$, let $S$ be a finite nonempty set of places of $F / k$, and let $\mathcal{O}_{F, S} := \{x \in F : v_{\mathfrak{p}}(x) \ge 0 \text{ for all } \mathfrak{p} \notin S\}$. Then for **every** subring $R$ with
   $$k[t] \subseteq R \subseteq \mathcal{O}_{F, S} \qquad (t \in \mathcal{O}_{F, S} \setminus \overline{k}),$$
   there exists an element $u \in R$ whose pole set is precisely $S_R := \{\mathfrak{p} \in S : \exists x \in R,\; v_{\mathfrak{p}}(x) < 0\}$, and $R$ is a **finitely generated $k[u]$-module**. In particular, $R$ is automatically a **finitely generated Noetherian $k$-algebra** of Krull dimension $1$.
2. **(Arbitrary $k$-subalgebras of finite products of $1$-dimensional domains)** Let $B_1, \dots, B_m$ be finitely generated $k$-domains of Krull dimension $\le 1$. Then **every** $k$-subalgebra $A \subseteq \prod_{j=1}^m B_j$ is automatically a **finitely generated $k$-algebra**.
3. **(Sharpness at dimension $1$)** Statement (1)–(2) fails in dimension $2$: the subring $R := k + x k[x, y] \subset k[x, y]$ contains $k[x]$ yet is neither finitely generated over $k$ nor Noetherian.

**Proof.**
(1) Let $S_R := \{\mathfrak{p} \in S : \exists x \in R,\; v_{\mathfrak{p}}(x) < 0\}$. Since $t \in R$ is transcendental over $k$, $t$ has at least one pole in $S$, so $S_R$ is finite and nonempty; by definition, $R \subseteq \mathcal{O}_{F, S_R}$.

Write $S_R = \{\mathfrak{p}_1, \dots, \mathfrak{p}_d\}$ ($d \ge 1$), and for each $1 \le j \le d$ choose $x_j \in R$ with $v_{\mathfrak{p}_j}(x_j) < 0$. Define positive integers $e_1, \dots, e_d$ inductively by $e_1 := 1$ and
$$e_j := 1 + \max\big\{e_\ell |v_{\mathfrak{p}_i}(x_\ell)| : 1 \le i \le d,\; 1 \le \ell < j\big\} \qquad (2 \le j \le d),$$
and set $u := \sum_{j=1}^d x_j^{e_j} \in R$. We claim that the pole set of $u$ is precisely $S_R$:
- For every $\mathfrak{p} \notin S_R$, each $x_j \in R \subseteq \mathcal{O}_{F, S_R}$ has $v_{\mathfrak{p}}(x_j) \ge 0$, so $v_{\mathfrak{p}}(u) \ge 0$.
- Fix any $\mathfrak{p}_i \in S_R$, and let $J_i := \{j \in \{1, \dots, d\} : v_{\mathfrak{p}_i}(x_j) < 0\}$. Since $i \in J_i$, $J_i$ is nonempty; set $j^* := \max J_i$. For every $j \in J_i$ with $j < j^*$, we have $v_{\mathfrak{p}_i}(x_{j^*}) \le -1$, so
  $$v_{\mathfrak{p}_i}(x_{j^*}^{e_{j^*}}) = e_{j^*} v_{\mathfrak{p}_i}(x_{j^*}) \le -e_{j^*} < -e_j |v_{\mathfrak{p}_i}(x_j)| = v_{\mathfrak{p}_i}(x_j^{e_j}) < 0,$$
  while for $j \notin J_i$ we have $v_{\mathfrak{p}_i}(x_j^{e_j}) \ge 0$. By the strict ultrametric triangle inequality for $v_{\mathfrak{p}_i}$, $v_{\mathfrak{p}_i}(u) = v_{\mathfrak{p}_i}(x_{j^*}^{e_{j^*}}) < 0$.

Thus the pole set of $u$ is precisely $S_R$. In particular, $u$ is transcendental over $k$, so $[F : k(u)] < \infty$.

We next verify that $\mathcal{O}_{F, S_R}$ is the integral closure of $k[u]$ in $F$: since $\mathcal{O}_{F, S_R} = \bigcap_{\mathfrak{p} \notin S_R} \mathcal{O}_{\mathfrak{p}}$ is an intersection of discrete valuation rings containing $k[u]$, it is integrally closed in $F$ and contains the integral closure of $k[u]$. Conversely, for any $y \in \mathcal{O}_{F, S_R}$, let $f(X) = X^n + a_{n-1} X^{n-1} + \dots + a_0 \in k(u)[X]$ be its minimal polynomial over $k(u)$. Every valuation $v$ of $k(u)$ with $v(u) \ge 0$ extends only to places $\mathfrak{p}$ of $F$ with $v_{\mathfrak{p}}(u) \ge 0$, i.e., $\mathfrak{p} \notin S_R$; hence $y$ and all its conjugates in a normal closure have nonnegative valuation at every extension of $v$, so every $a_j \in k(u)$ satisfies $v(a_j) \ge 0$ for all finite places $v$ of $k(u)$, giving $a_j \in k[u]$.

Now we show that $\mathcal{O}_{F, S_R}$ is a finitely generated $k[u]$-module (handling both $\operatorname{char}(k) = 0$ and inseparable extensions in $\operatorname{char}(k) = p > 0$). If $\operatorname{char}(k) = 0$, put $v := u$ and $F_1 := F$. If $\operatorname{char}(k) = p > 0$, choose $e \ge 0$ so that for a finite generating set $y_1, \dots, y_N$ of $F / k(u)$, each $y_i^{p^e}$ is separable over $k(u)$, and set $v := u^{1/p^e}$ in an algebraic closure of $F$. Since $k$ is perfect, the $p^e$-th root of every coefficient of the minimal polynomial of $y_i^{p^e}$ over $k(u)$ lies in $k(v)$, so each $y_i$ is separable over $k(v)$. Thus $F_1 := F(v)$ is a finite **separable** extension of $k(v)$. Let $B_1$ be the integral closure of the PID $k[v]$ in $F_1$. Choose a $k(v)$-basis $w_1, \dots, w_M \in B_1$ of $F_1$; since $\operatorname{Tr}_{F_1 / k(v)}$ is nondegenerate, $B_1$ embeds into the dual free $k[v]$-module $\sum_{i=1}^M k[v] w_i^*$ and is therefore a finitely generated $k[v]$-module. Because $k[v]$ is a free $k[u]$-module of rank $p^e$ (or $1$ in char $0$), $B_1$ is a finitely generated $k[u]$-module. Since $k[u]$ is Noetherian and $R \subseteq \mathcal{O}_{F, S_R} \subseteq B_1$ is a $k[u]$-submodule, $R$ is a finitely generated $k[u]$-module, hence a finitely generated Noetherian $k$-algebra.

(2) For each $1 \le j \le m$, let $R_j := \mathrm{pr}_j(A) \subseteq B_j$, and let $F_j := \operatorname{Frac}(B_j)$ (a finitely generated field extension of $k$ of transcendence degree $\le 1$).
- If every element of $R_j$ is algebraic over $k$, then $R_j$ lies in the algebraic closure $k_j$ of $k$ in $F_j$. By Noether normalization, $F_j$ is finite over $k$ or $k(t)$, so $[k_j : k] < \infty$; hence $R_j$ is a finite-dimensional $k$-vector space.
- Otherwise, $\dim B_j = 1$ and $R_j$ contains an element $t_j$ transcendental over $k$. Since $B_j = k[b_1, \dots, b_\ell]$ is finitely generated over $k$, the set $S_j$ of places of $F_j / k$ at which at least one generator $b_i$ has a pole is finite and nonempty, and $k[t_j] \subseteq R_j \subseteq B_j \subseteq \mathcal{O}_{F_j, S_j}$. By (1), there exists $u_j \in R_j$ such that $R_j$ is a finitely generated $k[u_j]$-module.

Let $I \subseteq \{1, \dots, m\}$ be the set of indices in the second case. For each $j \in I$, lift $u_j \in R_j = \mathrm{pr}_j(A)$ to an element $\tilde{u}_j \in A$, and let $C := k[\{\tilde{u}_j : j \in I\}] \subseteq A$. Then $C$ is a finitely generated $k$-algebra, hence Noetherian by Hilbert's Basis Theorem. For every $j \notin I$, $R_j$ is finite-dimensional over $k$ and thus a finitely generated $C$-module; for every $j \in I$, $\mathrm{pr}_j(C) \supseteq k[u_j]$ and $R_j$ is a finitely generated $k[u_j]$-module, hence also a finitely generated $C$-module. Therefore $\prod_{j=1}^m R_j$ is a finitely generated $C$-module. Since $A \subseteq \prod_{j=1}^m R_j$ is a $C$-submodule and $C$ is Noetherian, $A$ is a finitely generated $C$-module, hence a finitely generated $k$-algebra.

(3) For $R = k + x k[x, y] \subset k[x, y]$, any finite subset $f_1, \dots, f_r \in R$ has $f_i = c_i + x g_i(x, y)$ with $c_i \in k$ and $D := \max_i \deg_y g_i < \infty$. Every product of two or more elements $f_i - c_i$ is divisible by $x^2$, so every element of $k[f_1, \dots, f_r]$ has coefficient of $x^1$ of $y$-degree at most $D$; thus $x y^{D+1} \notin k[f_1, \dots, f_r]$. Similarly, the ideal $(x, x y, x y^2, \dots)$ of $R$ is not finitely generated. $\blacksquare$

#### Corollary 3.2 (Universal Undecidability for Subrings of $\mathcal{O}_{F, S}$) `[PROVED-MOD-CITED]`
Let $F / \mathbb{F}_q$ be any global function field, let $S$ be any finite nonempty set of places of $F$, and let $R$ be any subring with $\mathbb{F}_q[t] \subseteq R \subseteq \mathcal{O}_{F, S}$ ($t \notin \overline{\mathbb{F}_q}$). Then $R$ is an infinite finitely generated commutative ring, and there exists a finite tuple $\mathbf{c}$ in $R$ such that $\mathrm{H10}(R; \mathbf{c})$ is **undecidable ($\Sigma^0_1$-hard)**.

**Proof.**
By Theorem 3.1(1), $R$ is a finitely generated $\mathbb{F}_q$-algebra (infinite since it contains $\mathbb{F}_q[t]$). Apply companion-paper Theorem `J:t:fg`. $\blacksquare$

---

### 3.2 Existential Definability of $\mathcal{O}(X)^{\circ\circ}$ and Unconditional $1$-Dimensional Rigid Analytic Dichotomy

Let $K$ be a non-Archimedean local field (a finite extension of $\mathbb{Q}_p$ or $\mathbb{F}_q((s))$) with uniformizer $\pi$ and finite residue field $k$. Let $X$ be a quasi-compact reduced rigid analytic space over $K$ with finite affinoid cover $X = \bigcup_{i=1}^s \operatorname{Sp} \mathcal{A}_i$, supremum norm $\|f\|_{\mathrm{sup}} := \max_{1 \le i \le s} \|f|_{\operatorname{Sp} \mathcal{A}_i}\|_{\mathrm{sup}}$, closed unit ball $\mathcal{O}(X)^\circ := \{f \in \mathcal{O}(X) : \|f\|_{\mathrm{sup}} \le 1\}$, topologically nilpotent ideal $\mathcal{O}(X)^{\circ\circ} := \{f \in \mathcal{O}(X) : \|f\|_{\mathrm{sup}} < 1\}$, and reduced residue algebra $\widetilde{\mathcal{O}(X)} := \mathcal{O}(X)^\circ / \mathcal{O}(X)^{\circ\circ}$.

#### Lemma 3.3 (Existential Definability of $\mathcal{O}(X)^{\circ\circ}$ and Reduced-Residue Transfer) `[PROVED-MOD-CITED]`
For every quasi-compact reduced rigid analytic space $X$ over a non-Archimedean local field $K$, there exists an integer $e \ge 1$ such that $\|\mathcal{O}(X) \setminus \{0\}\|_{\mathrm{sup}} \subseteq |\pi|^{\frac{1}{e}\mathbb{Z}}$. Consequently:
1. For every $f \in \mathcal{O}(X)$,
   $$f \in \mathcal{O}(X)^{\circ\circ} \iff \exists h \in \mathcal{O}(X)^\circ,\; f^e = \pi h.$$
2. For every finite tuple $\mathbf{c}$ in $\mathcal{O}(X)^\circ$ with reduced image $\widetilde{\mathbf{c}}$ in $\widetilde{\mathcal{O}(X)}$, there is a computable many-one reduction
   $$\mathrm{H10}\big(\widetilde{\mathcal{O}(X)}; \widetilde{\mathbf{c}}\big) \le_{\mathrm{m}} \mathrm{H10}\big(\mathcal{O}(X); \pi, \mathbf{c}\big).$$

**Proof.**
By Bosch–Güntzer–Remmert (6.2.1/4 and 6.2.4/1), each reduced $K$-affinoid algebra $\mathcal{A}_i$ has power-multiplicative supremum norm taking values in $\{0\} \cup |\pi|^{\frac{1}{e_i}\mathbb{Z}}$ for some $e_i \ge 1$. Since $\mathcal{O}(X) \hookrightarrow \prod_{i=1}^s \mathcal{A}_i$ is a closed isometric embedding, $\|\cdot\|_{\mathrm{sup}}$ on $\mathcal{O}(X)$ is power-multiplicative and takes values in $\{0\} \cup |\pi|^{\frac{1}{e}\mathbb{Z}}$ with $e := \operatorname{lcm}(e_1, \dots, e_s)$.

(1) If $f \in \mathcal{O}(X)^{\circ\circ}$, then $\|f\|_{\mathrm{sup}} < 1$, hence $\|f\|_{\mathrm{sup}} \le |\pi|^{1/e}$, so $\|f^e\|_{\mathrm{sup}} = \|f\|_{\mathrm{sup}}^e \le |\pi|$; setting $h := \pi^{-1} f^e \in \mathcal{O}(X)^\circ$ gives $f^e = \pi h$. Conversely, if $f^e = \pi h$ with $h \in \mathcal{O}(X)^\circ$, then $\|f\|_{\mathrm{sup}}^e = \|f^e\|_{\mathrm{sup}} = |\pi| \|h\|_{\mathrm{sup}} \le |\pi| < 1$, so $f \in \mathcal{O}(X)^{\circ\circ}$.

(2) Choose a prime $\ell > e$ with $\ell \nmid e \cdot \operatorname{char}(k)$ (in particular, $\operatorname{char}(k) \nmid \ell$ and $\ell \nmid e$). We verify that for every $x \in \mathcal{O}(X)$, $x \in \mathcal{O}(X)^\circ \iff \exists y \in \mathcal{O}(X),\; y^\ell = 1 + \pi x^\ell$:
- If $\|x\|_{\mathrm{sup}} \le 1$, then $\|\pi x^\ell\|_{\mathrm{sup}} \le |\pi| < 1$. Since $\operatorname{char}(k) \nmid \ell$, every binomial coefficient $\binom{1/\ell}{j}$ lies in $\mathcal{O}_K$, so $y := \sum_{j=0}^\infty \binom{1/\ell}{j} (\pi x^\ell)^j$ converges in $\mathcal{O}(X)$ and satisfies $y^\ell = 1 + \pi x^\ell$.
- Conversely, if $\|x\|_{\mathrm{sup}} > 1$, then $\|x\|_{\mathrm{sup}} \ge |\pi|^{-1/e}$ and hence $\|\pi x^\ell\|_{\mathrm{sup}} = |\pi| \|x\|_{\mathrm{sup}}^\ell \ge |\pi|^{1 - \ell/e} > 1$ (since $\ell > e$). By the strict ultrametric triangle inequality, $\|1 + \pi x^\ell\|_{\mathrm{sup}} = |\pi| \|x\|_{\mathrm{sup}}^\ell$. If $y^\ell = 1 + \pi x^\ell$ for some $y \in \mathcal{O}(X)$, writing $\|x\|_{\mathrm{sup}} = |\pi|^{a/e}$ and $\|y\|_{\mathrm{sup}} = |\pi|^{b/e}$ ($a, b \in \mathbb{Z}$) gives $\ell b / e = 1 + \ell a / e$, i.e., $\ell(b - a) = e$, contradicting $\ell > e$.

Given a finite polynomial system $P_1(x) = \dots = P_J(x) = 0$ over $\widetilde{\mathcal{O}(X)}$ with lifts $\widetilde{P}_j$ over $\mathbb{Z}[\mathbf{c}]$, form the system in $\mathcal{O}(X)$:
$$y_i^\ell = 1 + \pi x_i^\ell \;\;(1 \le i \le n), \qquad w_j^\ell = 1 + \pi h_j^\ell, \qquad \widetilde{P}_j(x)^e = \pi h_j \;\;(1 \le j \le J).$$
By (1) and the $\mathcal{O}(X)^\circ$-definition, solutions in $\mathcal{O}(X)$ correspond precisely to tuples $x_i \in \mathcal{O}(X)^\circ$ with $\widetilde{P}_j(x) \in \mathcal{O}(X)^{\circ\circ}$ for all $j$, i.e., solutions of $P_1 = \dots = P_J = 0$ in $\widetilde{\mathcal{O}(X)}$. $\blacksquare$

#### Theorem 3.4 (Unconditional Finite/Infinite-Dimensional Dichotomy for $1$-Dimensional Rigid Analytic Spaces) `[PROVED-MOD-CITED]`
Let $K$ be a non-Archimedean local field with uniformizer $\pi$ and finite residue field $k$. Let $X$ be **any** quasi-compact reduced rigid analytic space over $K$ of **dimension $\le 1$** (covered by finitely many reduced affinoid subdomains $\operatorname{Sp} \mathcal{A}_i$ with $\dim \mathcal{A}_i \le 1$, with no affinoid or finite-generation hypothesis on $\mathcal{O}(X)$). Then:
1. **(Finite-dimensional case)** If $\dim_K \mathcal{O}(X) < \infty$, then $\mathcal{O}(X) \cong \prod_{j=1}^r K_j$ is a finite product of finite field extensions $K_j / K$. When $\operatorname{char}(K) = 0$, $\mathrm{H10}(\mathcal{O}(X); \mathbf{c})$ is **decidable** for every finite tuple $\mathbf{c}$ of computable constants.
2. **(Infinite-dimensional case — unconditional)** If $\dim_K \mathcal{O}(X) = \infty$, then $\widetilde{\mathcal{O}(X)}$ is **automatically** an infinite finitely generated $k$-algebra, and there exists a finite tuple $\mathbf{c}$ in $\mathcal{O}(X)^\circ$ such that $\mathrm{H10}(\mathcal{O}(X); \pi, \mathbf{c})$ is **undecidable ($\Sigma^0_1$-hard)** (in all characteristics!).

**Proof.**
(1) A finite-dimensional reduced commutative $K$-algebra is Artinian reduced, hence a finite product $\prod_{j=1}^r K_j$ of finite extensions of $K$. When $\operatorname{char}(K) = 0$, each $K_j$ is a finite extension of $\mathbb{Q}_p$, whose first-order theory with computable parameters is decidable by Ax–Kochen–Ershov and Macintyre.

(2) Assume $\dim_K \mathcal{O}(X) = \infty$. First, the restriction map $\mathcal{O}(X)^\circ \hookrightarrow \prod_{i=1}^s \mathcal{A}_i^\circ$ satisfies $f \in \mathcal{O}(X)^{\circ\circ} \iff \forall i,\; f|_{\operatorname{Sp} \mathcal{A}_i} \in \mathcal{A}_i^{\circ\circ}$, so it induces an injective $k$-algebra homomorphism
$$\widetilde{\mathcal{O}(X)} \hookrightarrow \prod_{i=1}^s \widetilde{\mathcal{A}_i}.$$
Since $K$ is a local field and each $\mathcal{A}_i$ is a reduced $K$-affinoid algebra of dimension $d_i \le 1$, each $\widetilde{\mathcal{A}_i} = \mathcal{A}_i^\circ / \mathcal{A}_i^{\circ\circ}$ is a reduced finitely generated $k$-algebra of Krull dimension $d_i \le 1$ (Bosch–Güntzer–Remmert, 6.3.4/1 and 6.4.1/3). Let $\mathfrak{p}_{i, 1}, \dots, \mathfrak{p}_{i, r_i}$ be the minimal primes of $\widetilde{\mathcal{A}_i}$; since $\widetilde{\mathcal{A}_i}$ is reduced, $\widetilde{\mathcal{A}_i} \hookrightarrow \prod_{l=1}^{r_i} (\widetilde{\mathcal{A}_i} / \mathfrak{p}_{i, l})$. Each $B_{i, l} := \widetilde{\mathcal{A}_i} / \mathfrak{p}_{i, l}$ is a finitely generated $k$-domain of Krull dimension $\le 1$. Therefore $\widetilde{\mathcal{O}(X)}$ embeds into $\prod_{i, l} B_{i, l}$, so by Theorem 3.1(2), $\widetilde{\mathcal{O}(X)}$ is **automatically a finitely generated $k$-algebra**.

Next, $\widetilde{\mathcal{O}(X)}$ must be infinite: if $\widetilde{\mathcal{O}(X)}$ were finite, then being reduced it would be a finite product of finite fields $\prod_{j=1}^r k_j$; since $(\mathcal{O}(X)^{\circ\circ})^e \subseteq \pi \mathcal{O}(X)^\circ$, $\mathcal{O}(X)^\circ$ is $\mathcal{O}(X)^{\circ\circ}$-adically complete, so Hensel's lemma would lift the idempotents to split $\mathcal{O}(X) \cong \prod_{j=1}^r B_j$ where each $B_j$ is a complete valued field extension of $K$ of degree $\le e [k_j : k] < \infty$, contradicting $\dim_K \mathcal{O}(X) = \infty$.

Thus $\widetilde{\mathcal{O}(X)}$ is an infinite finitely generated commutative ring. By companion-paper Theorem `J:t:fg`, there is a finite tuple $\widetilde{\mathbf{c}}$ in $\widetilde{\mathcal{O}(X)}$ such that $\mathrm{H10}(\widetilde{\mathcal{O}(X)}; \widetilde{\mathbf{c}})$ is undecidable and $\Sigma^0_1$-hard. Lifting $\widetilde{\mathbf{c}}$ to a finite tuple $\mathbf{c}$ in $\mathcal{O}(X)^\circ$ and applying Lemma 3.3(2) yields $\Sigma^0_1$-hardness of $\mathrm{H10}(\mathcal{O}(X); \pi, \mathbf{c})$. $\blacksquare$

> **Open Problem 3.5** `[OPEN]`
> Does Theorem 3.4(2) extend unconditionally to quasi-compact reduced rigid analytic spaces $X$ of dimension $\ge 2$ over a non-Archimedean local field $K$? (By Theorem 3.1(3), automatic finite generation of $\widetilde{\mathcal{O}(X)}$ fails at dimension $2$, so resolving dimension $\ge 2$ requires either proving finite generation of $\widetilde{\mathcal{O}(X)}$ geometrically for quasi-compact rigid spaces or proving undecidability of $\mathrm{H10}(R; \mathbf{c})$ for non-finitely-generated subrings $R \subseteq \prod_{j=1}^m B_j$ of finitely generated $\mathbb{F}_q$-domains.)
