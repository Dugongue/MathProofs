# The Universal Infinite-Domain Polynomial-Clone & Lawvere-Theory Dichotomy, Bilinear-Slice Synthesis for Finite-Dimensional Algebras, and Quantum Tensor-Network / Local-Unitary Realizability Walls

**Status:** Self-contained research monograph with complete proofs, symbolic verification summaries, and an adversarial Self-Audit & Kill Log. Every theorem states its exact status (**UNCONDITIONAL** vs. **CONDITIONAL**). Unifies and lifts the entire $2 \to 3$ algebraic, tensor, incidence, and Lie-group landscape of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md) through [w1_06_nonreductive_trichotomy_universal_covers_and_so3q.md](./w1_06_nonreductive_trichotomy_universal_covers_and_so3q.md) into a single clone-theoretic / Lawvere-theory framework, and applies it to quantum tensor networks (MPS/PEPS) and local-unitary quantum circuits.

---

## Executive Summary

Across six preceding monographs (`w1_01`–`w1_06`), sharp complexity phase transitions were proved across seemingly disparate domains: single ternary ring gates ($ab + 1 = c$ vs. $ab + c = 0$), partial $3$-tensors ($k = 1 \to 2$ for CP and symmetric rank; collapse to $k = 1$ for alternating $3$-forms), rank-$2$ partial matrices ($B_2(R)$ over all DVRs and semilocal rings with $|R/\mathfrak{m}| \ge 5$), pure-operation associative/commutative/Lie/Jordan/triple algebras ($\dim \le 2 \to 3$, commutative unital $\dim \le 3 \to 4$ via Witt-group $W_2(K)$ decoupling, $2$-step nilpotent Lie-triple collapse), and connected real Lie groups ($\mathsf{P}$ vs. $\mathrm{HT}(\mathbb{C})$ vs. $\exists\mathbb{R}$ vs. $\Sigma^0_1$).

This monograph establishes the **Unified Clone-Theoretic & Lawvere-Theory Architecture** explaining all of these walls from **one structural principle**—an infinite-domain analogue of Post's Lattice and the Schaefer / Bulatov–Zhuk CSP Dichotomy over infinite fields and commutative rings—and derives immediate **Quantum Information** corollaries for Matrix Product States (MPS) and local-unitary quantum circuits:

| Domain | Sub-Threshold / Decidable Regime | Universal / Hard Regime | Exact Clone / Lawvere Trigger |
| :--- | :--- | :--- | :--- |
| **Polynomial Clones $\mathrm{CSP}^+(K; \mathcal{F}, C)$** ($\mathrm{char}(K) = 0$) | **(U1)** Essential arity $\le 1$ (decidable); **(A)** Affine $\deg \le 1$ ($\mathsf{P}$); **(M)** Simultaneously affinely-conjugate monomials $a + \lambda \prod(x_i - a)^{e_i}$ (decidable / $\mathsf{NP}$ over $\mathbb{Z}, \overline{\mathbb{Q}}$) | **$\mathrm{HT}(K)$-complete** for all non-(A)/(M) polynomials linear in $\ge 1$ variable, all composable-additive $g(p(x)+q(y))$ (over $\overline{K}$; all $g(x+y)$ over any $K$), and all non-Type-M bilinear $u(x-\alpha)(y-\beta)+\gamma$ (all rings $R$) | Finite-difference descent $\Delta_\alpha^k$, affine-group commutator $[T_{x_1}^{-1}T_{x_2}, T_{x_1}^{-1}T_{x_3}]$, Vandermonde degree-drop, and $S_R$-synthesis |
| **Non-Algebraically-Closed Obstruction** ($\mathbb{Q}, \mathbb{R}$) | $f(x, y) = x^2 + y^2$ over $\mathbb{Q}$ and $x^2 + y^2 + 1$ over $\mathbb{R}$ admit **value-avoidance automorphisms** $\phi(r) = -r$ blocking first-order definability of $+$ on $K$ | $x^2 + y^2 + 1$ over $\mathbb{R}$ is **still $\exists\mathbb{R}$-complete** via **pp-interpretation** on $\mathbb{R}_{\ge 1}$ | Sharp separation between **pp-definability** and **pp-interpretability** over non-algebraically-closed fields |
| **Finite-Dimensional Algebras $(A, \star)$ & Lawvere Theories** | Decoupled Lawvere products $\mathbf{T}_{\mathrm{aff}} \times \mathbf{T}_{\mathrm{mult}}$ (all $\dim \le 2$ assoc., all $\dim \le 3$ comm. unital via $\log/W_2(K)$, abelian Lie, $\mathrm{rank}(\beta) \le 1$ nilpotent) | **$\mathrm{HT}(R)$-complete** whenever $(A, \star, B)$ admits a **pp-projectable rank-$2$ bilinear slice** $M \in \mathrm{GL}_2(R)$; complete **$\mathrm{rank}(\beta) \le 1 \to \ge 2$ dichotomy** for all $2$-step nilpotent algebras with $\dim A^2 = 1$ | Universal $M \in \mathrm{GL}_2(R)$ $S_R$-retract $\mathbf{T}_{S_R} \to \mathbf{T}_{(A, \star, B)}$ |
| **Quantum Tensor Networks (3-Site MPS / PEPS)** | Bond dimension **$D = 1$** (product states): $\mathsf{NP}$ over $\mathbb{C}, \mathbb{R}, \mathbb{Z}$ (multiplicative-binomial / sign-parity) | **Every bond dimension $D \ge 2$**: **$\mathrm{HT}(\mathbb{C})$-complete** (complex MPS), **$\exists\mathbb{R}$-complete** (real MPS), **$\mathrm{HT}(R)$-complete** (all rings $R$, entries in $\{0, \pm 1\}$); **fermionic Slater-determinant $3$-body states collapse to $D = 1$** | Open-boundary MPS gauge pinning $U M_I W = I_D$ + $5$-equation $S_R$-synthesis; exterior-form collapse |
| **Local-Unitary Quantum Gate Realizability** | Abelian phase-gate circuits ($\mathbb{T}^d$ with rational-angle Clifford/T phase constants): **$\mathsf{P}$** (Smith Normal Form) | **$\mathrm{SU}(2)$ / $\mathrm{PU}(2)$** with $\{iX, iY\}$ and **$\mathrm{SU}(d)$ / $\mathrm{U}(d)$** ($d \ge 2$) with explicit $3$-gate torsion set $\{t_0, iX_{12}, iY_{12}\}$: **$\exists\mathbb{R}$-complete** | Explicit diagonal torsion gate $t_0 = \mathrm{diag}(\zeta, \zeta, \zeta^2, \dots, \zeta^{d-1}) \in \mathrm{SU}(d)_{\mathrm{tors}}$ ($N = 1 + \binom{d}{2}$) pinning $\mathrm{SU}(2)_{12}$ |

### Headline Breakthroughs

1. **Master Theorem 1 (The Infinite-Domain Polynomial-Clone Dichotomy & Value-Avoidance Separation — UNCONDITIONAL):**
   Over any field $K$ of characteristic $0$, we establish the exact three-class sub-threshold collapse (**Unary U1**, **Affine A**, **Simultaneously Affinely-Conjugate Monomial M**) and prove $\mathrm{HT}(K)$-completeness via explicit finite-constant pp-definitions across all non-(A)/(M) polynomials linear in at least one essential variable, all composable-additive polynomials $g(p(x) + q(y))$ over $\overline{K}$ (and all $g(x + y)$ over every field $K$ of $\mathrm{char}(K) = 0$), all quadratic/binomial multiplicative-composable polynomials, and all non-Type-M bilinear polynomials $u(x - \alpha)(y - \beta) + \gamma$ over **every** commutative ring $R$. Simultaneously, we prove the **Value-Avoidance Automorphism Obstruction**: over $\mathbb{Q}$ and $\mathbb{R}$, $x^2 + y^2$ (resp. $x^2 + y^2 + 1$) admits automorphisms fixing any finite constant set $C$ while destroying $+$, proving that **pp-interpretability** (not direct pp-definability) is the true invariant of infinite-domain clone theory over non-algebraically-closed fields.
2. **Master Theorem 2 (The Universal Rank-$2$ Bilinear-Slice & Lawvere-Retract Synthesis Theorem — UNCONDITIONAL):**
   For **any** finite-rank free $R$-algebra $(A, \star)$ (associative or non-associative, unital or non-unital) over **any** commutative ring $R$ with $1 \neq 0$, the existence of a pp-projectable rank-$2$ bilinear slice with **arbitrary** coupling matrix $M \in \mathrm{GL}_2(R)$ unconditionally forces a uniform $S_R$-Lawvere retract and $\mathrm{PureComp}(A; \star; B) \equiv_m \mathrm{HT}(R)$. This subsumes $T_2(R)$, $M_2(R)$, $N_3(R)$, $R[x, y]/(x^2, y^2)$, $\mathfrak{aff}_1(R)$, $\mathfrak{h}_3(R)$, and $\mathrm{Sym}_2(R)$ (Jordan product) as immediate one-line corollaries, and yields a brand-new **complete $\mathrm{rank}(\beta) \le 1 \to \mathrm{rank}(\beta) \ge 2$ dichotomy** for all $2$-step nilpotent algebras $A_\beta = V \oplus K e_0$ with $\dim_K A^2 = 1$.
3. **Pioneer Corollary 3 (Quantum Information Walls: $D = 1 \to 2$ MPS/PEPS Phase Transition & Local-Unitary Gate Realizability — UNCONDITIONAL):**
   - **Bond-Dimension $D = 1 \to 2$ Wall:** Partial $3$-site open-boundary MPS completion is in $\mathsf{NP}$ at $D = 1$ (product states) over $\mathbb{C}, \mathbb{R}, \mathbb{Z}$, but jumps sharply at **$D = 2$** (and every $D \ge 2$) to **$\mathrm{HT}(\mathbb{C})$-complete** (complex MPS), **$\exists\mathbb{R}$-complete** (real MPS), and **$\mathrm{HT}(R)$-complete** over every commutative ring $R$ with $1 \neq 0$ using only specified amplitudes in $\{0, 1, -1\}$—while **fermionic / antisymmetric Slater-determinant $3$-body states** collapse all the way to **$D = 1$**.
   - **Local-Unitary Gate Realizability:** Abelian phase-gate circuit equations in $\mathbb{T}^d$ stay in **$\mathsf{P}$**, whereas fixed-architecture $\mathrm{SU}(d)$ / $\mathrm{U}(d)$ ($d \ge 2$) gate-equation realizability with an explicit $3$-gate torsion set $\{t_0, iX_{12}, iY_{12}\}$ ($2$ gates $\{iX, iY\}$ for single-qubit $\mathrm{SU}(2)$) is **$\exists\mathbb{R}$-complete**.

---

## 1. Master Theorem 1: The Infinite-Domain Polynomial-Clone Dichotomy

Let $R$ be a commutative ring with $1 \neq 0$ (and $K$ a field of characteristic $0$). Given a finite set of polynomials $\mathcal{F} \subseteq R[x_1, \dots, x_n]$ and a finite set of constants $C \subseteq R$, the **positive-existential polynomial constraint satisfaction problem** $\mathrm{CSP}^+(R; \mathcal{F}, C)$ (equivalently $\mathrm{Th}_\exists^+(R; \mathcal{F}, C)$) asks whether a finite conjunction of atomic equations
$$f(x_{i_1}, \dots, x_{i_n}) = x_j \qquad (f \in \mathcal{F}), \qquad x_k = c \qquad (c \in C)$$
admits a solution in $R$. A polynomial $f(x_1, \dots, x_n) \in K[x_1, \dots, x_n]$ has **essential arity** $r$ if exactly $r$ variables have nonzero partial derivative $\partial_{x_i} f \not\equiv 0$.

### Lemma 1.1 (Three Universal Sub-Threshold Collapse Lemmas — UNCONDITIONAL)

Let $K$ be a computable field of characteristic $0$ equipped with an effective univariate polynomial factoring algorithm (including $\mathbb{Q}$, $\mathbb{R}_{\mathrm{alg}}$, $\overline{\mathbb{Q}}$, and every number field), and let $C \subset K$ be any finite set of constants.

1. **(Type U1 — Unary / Essential Arity $\le 1$):** For any univariate polynomial $g \in K[x]$, $\mathrm{CSP}^+(K; \{g\}, C)$ is **decidable**.
2. **(Type A — Affine / Linear Clones):** If every $f \in \mathcal{F}$ has $\deg(f) \le 1$, then $\mathrm{CSP}^+(K; \mathcal{F}, C) \in \mathsf{P}$ (and $\mathrm{CSP}^+(\mathbb{Z}; \mathcal{F}, C) \in \mathsf{P}$).
3. **(Type M — Simultaneously Affinely-Conjugate Monomial Clones):** Suppose there exists a **single** shift $a \in K$ such that every $f \in \mathcal{F}$ has the form
   $$f(x_1, \dots, x_n) = a + \lambda_f \prod_{i=1}^n (x_i - a)^{e_{f, i}} \qquad (\lambda_f \in K^\times,\; e_{f, i} \in \mathbb{Z}_{\ge 0}).$$
   Then $\mathrm{CSP}^+(K; \mathcal{F}, C)$ reduces in $\mathsf{NP}$ to multiplicative-binomial equations over $(K^\times, \cdot)$: it is **in $\mathsf{NP}$** over $\overline{\mathbb{Q}}$ (and $\mathbb{C}$), **in $\mathsf{NP}$** over $\mathbb{Z}$ (when $a, \lambda_f \in \mathbb{Z}$), and **decidable** over $\mathbb{Q}$, $\mathbb{R}_{\mathrm{alg}}$, and every number field.

#### Proof of Lemma 1.1
1. **Type U1:** Every atom has the form $g(x_i) = x_j$ or $x_i = c$. Apply **congruence closure** in polynomial time: whenever $g(x_i) = x_j$ and $g(x_i) = x_k$ both appear, merge $x_j$ and $x_k$ (if two distinct constants merge, immediately reject). The quotient directed graph $G = (V, E)$ (with edge $u \to v$ for $g(u) = v$) has out-degree $\le 1$ at every vertex, so each weakly connected component is either (a) a directed tree rooted at a sink $r$, or (b) a directed cycle $C_L$ of length $L \ge 1$ with directed trees flowing into $C_L$.
   - *Constant-free tree component:* Let $h(v)$ be the maximum length of a directed path ending at $v$ (with $h(v) = 0$ at leaves), and let $H$ be the maximum depth in the component. Setting $x_v := g^{H - h(v)}(0)$ satisfies $g(x_u) = x_v$ on every edge $u \to v$, so every constant-free tree is unconditionally satisfiable.
   - *Constant-free cycle component:* Let $v_0 \in C_L$ be a cycle vertex and let $H$ be the maximum depth of any tree node flowing into $C_L$. Pick $k \ge 0$ with $k L \ge H$. Every solution must satisfy $g^L(x_{v_0}) = x_{v_0}$ (finitely many roots in $K$, all computable by factoring $g^L(t) - t \in K[t]$); for each candidate root $r_0 \in K$, every node $u$ at distance $d$ upstream of a cycle vertex $v_j$ requires $g^d(x_u) = x_{v_j}$, checked inductively upward by factoring $g(t) - \alpha = 0$ in $K$.
   - *Constant-anchored component:* Pick any vertex $v_0$ pinned to a constant $c_0 \in C$. All vertices reachable forward from $v_0$ are uniquely determined by iterating $g$ (verify consistency with all other constants and cycle closures). All vertices upstream of $v_0$ at distance $d$ satisfy $g^d(x_u) = c_0$, yielding a finite tree of computable roots in $K$ to search. Thus solvability is decidable.
2. **Type A:** Every atom is a linear equation over $K$ (or $\mathbb{Z}$), decided in $\mathsf{P}$ by Gaussian elimination (or Hermite/Smith Normal Form).
3. **Type M:** Under the single global affine bijection $u_i := x_i - a$, every atom $f(x_{i_1}, \dots, x_{i_n}) = x_j$ becomes the pure monomial equation $\lambda_f \prod_{t=1}^n u_{i_t}^{e_{f, t}} = u_j$, and $x_k = c$ becomes $u_k = c - a$. Nondeterministically guess the subset $Z \subseteq V$ of variables assigned $0$, verify zero-propagation consistency (for each atom, $u_j \in Z \iff \exists t$ with $e_{f, t} \ge 1$ and $u_{i_t} \in Z$), and delete all atoms with $u_j \in Z$. The remaining system is a finite system of multiplicative-binomial equations $\prod u_i^{m_{r, i}} = \gamma_r$ in the abelian group $K^\times$.
   - Over $\overline{\mathbb{Q}}$ (or $\mathbb{C}$), $K^\times$ is a **divisible** abelian group, so putting the integer exponent matrix $M = (m_{r, i})$ into Smith Normal Form $P M Q = D = \mathrm{diag}(d_1, \dots, d_s, 0, \dots, 0)$ transforms the system into $y_i^{d_i} = \eta_i$ ($i \le s$, always solvable in $\overline{\mathbb{Q}}^\times$) and $1 = \eta_j$ ($j > s$, checked directly in $\mathsf{P}$)! Thus $\mathrm{CSP}^+(\overline{\mathbb{Q}}; \mathcal{F}, C) \in \mathsf{NP}$.
   - Over $\mathbb{Z}$, prime-factorization exponent systems lie in $\mathsf{NP}$ (cf. Theorem A(1) of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md)); over $\mathbb{Q}$, $\mathbb{R}_{\mathrm{alg}}$, and number fields $K$, finitely generated subgroups of $K^\times$ reduce via Dirichlet's unit theorem and ideal factorization to linear Diophantine systems plus finite torsion checks, hence are decidable. $\square$

---

### Master Theorem 1 (The Ring-Clone & Polynomial-Clone Dichotomy — UNCONDITIONAL)

Let $K$ be a field of characteristic $0$, let $R$ be a commutative ring with $1 \neq 0$, and let $f(x_1, \dots, x_n)$ be a polynomial of **essential arity $\ge 2$** lying **outside** Types (A) and (M).

1. **(Family 1 — Polynomials Linear in at Least One Essential Variable):**
   Suppose $f(x_1, \dots, x_n) \in K[x_1, \dots, x_n]$ admits a $2$-variable constant specialization $g(x, y) := f(x, y, \vec{c}) = A(x) y + B(x)$ (with $A \not\equiv 0$) that is neither Type (A) nor Type (M). Then there exists a finite constant set $C_f \subset K$ such that $(K; f, C_f)$ **pp-defines $(K; +, \cdot, 0, 1)$** (hence $\mathrm{CSP}^+(K; \{f\}, C_f) \equiv_m \mathrm{HT}(K)$) in every one of the following cases:
   - **(1a) Constant coefficient $A(x) = c \in K^\times$, $\deg B \ge 2$:** over **every** field $K$ of $\mathrm{char}(K) = 0$.
   - **(1b) Non-collinear $B(x) \notin K \cdot A(x) + K$ (with $\deg A \ge 1$):** over **every** field $K$ of $\mathrm{char}(K) = 0$.
   - **(1c) Bilinear / shifted-product $g(x, y) = u(x - \alpha)(y - \beta) + \gamma$ with $(\alpha, \beta, \gamma)$ not all equal:** over **every** field $K$ (arbitrary characteristic!), and over **every** commutative ring $R$ with $u \in R^\times$ and $(\gamma - \alpha \in R^\times \text{ or } \gamma - \beta \in R^\times)$.
   - **(1d) Factorized $g(x, y) = A(x)(y - \gamma) + \gamma$ with $A(x)$ non-monomial in $(x - \gamma)$:** over **every** algebraically closed field $K = \overline{K}$ of $\mathrm{char}(K) = 0$ whenever $A(u + \gamma)$ is linear, binomial ($c u^D + b u^m$, $0 \le m < D$), or quadratic ($\deg A = 2$).
2. **(Family 2 — Separable & Composable-Additive Polynomials $g(p(x) + q(y))$):**
   Suppose $f(x, y) = g(p(x) + q(y)) \in K[x, y]$ with $\deg g \cdot \max(\deg p, \deg q) \ge 2$ and $\deg p, \deg q \ge 1$.
   - **(2a)** If $\deg p = \deg q = 1$ (e.g. $f(x, y) = g(x + y)$ for **any** nonlinear $g$, including $(x + y)^d$ for all $d \ge 2$), then over **every** field $K$ of $\mathrm{char}(K) = 0$, $(K; f, C_f)$ **pp-defines $(K; +, \cdot, 0, 1)$** with zero bad branches, so $\mathrm{CSP}^+(K; \{f\}, C_f) \equiv_m \mathrm{HT}(K)$.
   - **(2b)** Over **every** algebraically closed field $K = \overline{K}$ of $\mathrm{char}(K) = 0$, for **all** degrees of $g, p, q$, $(K; f, C_f)$ **pp-defines $(K; +, \cdot, 0, 1)$**, so $\mathrm{CSP}^+(K; \{f\}, C_f) \equiv_m \mathrm{HT}(K)$.
   - **(2c)** Over **every** real closed field $K$ (in particular $K = \mathbb{R}$), every diagonal quadratic $f(x, y) = a x^2 + c y^2 + d x + e y + k$ ($a, c \neq 0$) **pp-interprets $(K; +, \cdot, 0, 1)$**, so $\mathrm{CSP}^+(\mathbb{R}; \{f\}, C_f) \equiv_m \exists\mathbb{R}$.
3. **(Family 3 — Ring-Uniform Quadratic-Linear Wall):**
   For **every** commutative ring $R$ with $2 \in R^\times$ and units $u, v \in R^\times$, $f(x, y) = u x^2 + v y + c$ **uniformly pp-defines $(R; +, \cdot, 0, 1)$** via a ring-independent pp-formula, so $\mathrm{CSP}^+(R; \{f\}, C_f) \equiv_m \mathrm{HT}(R)$.
4. **(Family 4 — Value-Avoidance Automorphism Obstruction Over Non-Algebraically-Closed Fields):**
   Let $(K, f)$ be either $(\mathbb{Q}, x^2 + y^2)$ or $(\mathbb{R}, x^2 + y^2 + 1)$. For **every** finite constant set $C \subset K$, there exists an automorphism $\phi \in \mathrm{Aut}(K; f, C)$ fixing $C$ pointwise while failing to preserve addition. Consequently, **no first-order formula** (and hence no pp-formula) in $(K; f, C)$ can define $+$ or $\cdot$ on the whole domain $K$. Combined with (2c), $(\mathbb{R}; x^2 + y^2 + 1, \{0, 1\})$ rigorously separates **pp-definability** (impossible) from **pp-interpretability** ($\exists\mathbb{R}$-complete).

#### Proof of Master Theorem 1

All algebraic identities in Parts (1)–(3) were symbolically verified in SymPy.

##### Proof of Part (1a): Finite-Difference Descent Operator
Let $g(x, y) = B(x) + c y$ with $c \in K^\times$ and $\deg B = d \ge 2$. Since $B$ is nonconstant, pick $x_0, x_1 \in K$ with $\delta := B(x_1) - B(x_0) \neq 0$, and set $\alpha := \delta / c \neq 0$. Then
$$y' = y + \alpha \;\Longleftrightarrow\; g(x_0, y') = g(x_1, y)$$
pp-defines exact translation $\tau_\alpha(y) = y + \alpha$. Now define a sequence of pp-definable bivariate functions $f_0, f_1, \dots, f_{d-1} : K^2 \to K$ inductively by $f_0(x, y) := g(x, y)$ and
$$f_k(x, y) = z \;\Longleftrightarrow\; \exists x' : \tau_\alpha(x) = x' \;\land\; f_{k-1}(x', y) = f_{k-1}(x, z) \qquad (1 \le k \le d - 1).$$
By induction, $f_k(x, y) = y + B_k(x)$ where $B_1(x) = c^{-1}(B(x + \alpha) - B(x))$ and $B_k(x) = B_{k-1}(x + \alpha) - B_{k-1}(x) = c^{-1} \Delta_\alpha^k B(x)$. Since $\mathrm{char}(K) = 0$ and $\alpha \neq 0$, $\deg B_k = d - k$ for every $k \le d - 1$. In particular:
- $f_{d-1}(x, y) = y + (\mu x + \nu)$ with $\mu = c^{-1} d! \, a_d \alpha^{d-1} \neq 0$ (where $a_d \neq 0$ is the leading coefficient of $B$). Fixing constants $0, -\nu/\mu, (1 - \nu)/\mu$ immediately pp-defines exact addition $x + y = z$ and scalar multiplication by any rational $q \in \mathbb{Q}$ (and by $\mu$).
- $f_{d-2}(x, 0) = B_{d-2}(x) = A_2 x^2 + A_1 x + A_0$ with $A_2 = \frac{1}{2} c^{-1} d! \, a_d \alpha^{d-2} \neq 0$. Polarization
  $$2 A_2 x y = B_{d-2}(x + y) - B_{d-2}(x) - B_{d-2}(y) + A_0$$
  using addition $+$ pp-defines exact multiplication $x \cdot y = z$ (using constant $2 A_2$ or scaling by $1/(2 A_2)$).

##### Proof of Part (1b): Affine-Group Commutator + Linear-in-$y$ Reduction
Let $g(x, y) = A(x) y + B(x)$ with $\deg A \ge 1$ and $B(x) \notin K \cdot A(x) + K$. For any $x \in K$ with $A(x) \neq 0$, the map $T_x(y) := g(x, y) = A(x) y + B(x)$ is an invertible affine transformation in $\mathrm{Aff}_1(K)$, and both $T_x$ and $T_x^{-1}$ are pp-definable ($y' = T_x(y) \iff g(x, y) = y'$). Because $1, A(x), B(x)$ are $K$-linearly independent, there exist $x_1, x_2, x_3 \in K$ with $A(x_i) \neq 0$ such that
$$\det \begin{pmatrix} A(x_1) & B(x_1) & 1 \\ A(x_2) & B(x_2) & 1 \\ A(x_3) & B(x_3) & 1 \end{pmatrix} \neq 0.$$
Direct composition in $\mathrm{Aff}_1(K)$ (verified symbolically) shows that the commutator $U := [T_{x_1}^{-1} T_{x_2},\; T_{x_1}^{-1} T_{x_3}]$ has slope $1$ and translation
$$\tau \;=\; \frac{1}{A(x_1)^2} \det \begin{pmatrix} A(x_1) & B(x_1) & 1 \\ A(x_2) & B(x_2) & 1 \\ A(x_3) & B(x_3) & 1 \end{pmatrix} \;\neq\; 0,$$
so $U(y) = y + \tau$ pp-defines a nonzero translation $\tau \neq 0$. Now define the ternary relation
$$\Phi(x, z, w) \;:\equiv\; \exists\, y \in K : g(x, y) = z \;\land\; g(x, y + \tau) = w.$$
For every $x \in K \setminus Z(A)$ (where $Z(A) = \{r \in K : A(r) = 0\}$ is finite), as $y$ ranges over $K$, $z = A(x) y + B(x)$ ranges over all of $K$, and $g(x, y + \tau) = g(x, y) + \tau A(x) = z + \tau A(x)$; hence $\Phi(x, z, w) \iff w = z + \tau A(x)$ for all $x \notin Z(A)$ (while for $x \in Z(A)$, $z = w = B(x)$ still satisfies $w = z + \tau A(x)$).

Set $d := \deg A \ge 1$ and define $\Phi_0 := \Phi$ and, inductively for $1 \le k \le d - 1$,
$$\Phi_k(x, z, w) \;:\equiv\; \exists\, u \in K : \Phi_{k-1}(x + \tau, z, u) \;\land\; \Phi_{k-1}(x, w, u).$$
By induction, there is a finite exception set $F_k \subset K$ (of size $|F_k| \le 2^k d$) such that for all $x \in K \setminus F_k$ and all $z, w \in K$, $\Phi_k(x, z, w) \iff w = z + \tau \Delta_\tau^k A(x)$ (and for $x \in F_k$, $\Phi_k(x, z, w)$ still implies $w = z + \tau \Delta_\tau^k A(x)$). At $k = d - 1$, $L(x) := \tau \Delta_\tau^{d-1} A(x) = \mu x + \nu$ ($\mu = \tau d! \, a_d \tau^{d-1} \neq 0$) is a **bijective linear function** on $K$. Exact addition $u + v = w$ on **all** of $K$ (covering every $(u, v, w) \in K^3$ with zero exceptions) is now pp-defined by the four-atom conjunction:
$$u + v = w \;\Longleftrightarrow\; \exists\, s_1, s_2, u_1, v_1 \in K : \Phi_{d-1}(s_1, 0, u_1) \;\land\; \Phi_{d-1}(s_2, u_1, u) \;\land\; \Phi_{d-1}(s_1, v, v_1) \;\land\; \Phi_{d-1}(s_2, v_1, w).$$
Indeed, the four conjuncts force $u_1 = L(s_1)$, $u = L(s_1) + L(s_2)$, $v_1 = v + L(s_1)$, and $w = v + L(s_1) + L(s_2) = v + u$. Conversely, given any $u, v, w \in K$ with $u + v = w$, because $K$ is infinite and $F_{d-1}$ is finite, there exists $s_1 \in K \setminus F_{d-1}$ such that $s_2 := L^{-1}(u - L(s_1)) \notin F_{d-1}$ (excluding at most $2|F_{d-1}|$ values of $s_1$); then $s_1, s_2 \notin F_{d-1}$ witness all four conjuncts. Once exact addition $+$ is pp-defined on all of $K$, $A(x) y = g(x, y) - g(x, 0)$ is pp-definable, and applying $d - 1$ finite differences in $x$ yields $(\mu' x + \nu') y$ ($\mu' \neq 0$), hence exact multiplication $x \cdot y = z$ on all of $K$.

##### Proof of Part (1c): Bilinear Polynomials Over Every Field $K$ and Commutative Ring $R$
Let $g(x, y) = u(x - \alpha)(y - \beta) + \gamma$ with $u \in R^\times$ and (by symmetry) $\delta := \gamma - \beta \in R^\times$. Represent each $a \in R$ by $y_a := \beta + \delta a$ (so $0 \leftrightarrow \beta$ and $1 \leftrightarrow \beta + \delta$).
1. **Exact successor $c = a + 1$:** Setting $x = \alpha + u^{-1}$ yields $g(\alpha + u^{-1}, y_a) = y_a + (\gamma - \beta) = \beta + \delta(a + 1) = y_{a + 1}$, so $c = a + 1 \iff g(\alpha + u^{-1}, y_a) = y_c$.
2. **Coordinate transfer $y_a \mapsto x_a := \alpha + u^{-1} a$:** Impose $g(x_a, \beta + \delta) = g(\alpha + u^{-1}, y_a)$. Expanding both sides gives $u(x_a - \alpha)\delta + \gamma = (\beta + \delta a) + (\gamma - \beta) = \delta a + \gamma$, which—since $u, \delta \in R^\times$—uniquely pins $x_a = \alpha + u^{-1} a$ for every $a \in R$.
3. **Exact multiplication $a b = c$:** Compute $g(x_a, y_b) = u(u^{-1} a)(\delta b) + \gamma = \delta a b + \gamma$ and $g(\alpha + u^{-1}, y_c) = \delta c + \gamma$. Thus
   $$a b = c \;\Longleftrightarrow\; \exists\, x_a \in R : g(x_a, \beta + \delta) = g(\alpha + u^{-1}, y_a) \;\land\; g(x_a, y_b) = g(\alpha + u^{-1}, y_c).$$
Combining exact multiplication and exact successor synthesizes $S_R(a, b, c) \iff ab + 1 = c$, and Lemma 1.1 of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md) pp-defines $(R; +, \cdot, 0, 1)$ uniformly over **every** commutative ring $R$.

##### Proof of Part (1d): Factorized $g(x, y) = A(x)(y - \gamma) + \gamma$ Over $K = \overline{K}$
Shift coordinates to $u = x - \gamma, v = y - \gamma$, so $g$ becomes $h(u) \cdot v$ where $h(u) = A(u + \gamma)$ is NOT a pure monomial $\lambda u^D$. Since $K = \overline{K}$, $h : K \to K$ is surjective, so exact multiplication $a \cdot b = c$ is pp-defined by $\exists u : g(u, 1) = a \land g(u, b) = c$, alongside the univariate map $u \mapsto h(u) = g(u, 1)$.
- **If $h(u) = a u + b$ ($a, b \neq 0$):** $u \mapsto h(a^{-1} u) = u + b$ gives exact translation + multiplication $\implies S_K$.
- **If $h(u) = c u^D + b u^m$ ($0 \le m < D$, $b, c \neq 0$):** For $u \in K^\times$ ($\exists u' : u u' = 1$), $h(u) (u')^m = c u^{D - m} + b$. Since $K = \overline{K}$, $u \mapsto c u^{D - m}$ surjects $K^\times \to K^\times$, pp-defining $s + b = t$ on $s \in K^\times$; extending to $s = 0$ via the $K^\times$-shift trick (below) yields $S_K$.
- **If $h(u) = a u^2 + b u + c$ ($a, b \neq 0$):** Rescaling $h$ and $u$ puts $h(u) = u^2 - u + c_0$.
  - If $c_0 = 0$ ($h(u) = u^2 - u = u(u - 1)$): the relation $A_1(p, s) :\equiv p \cdot s = h(-p) \land h(s) = h(-p)$ holds iff $(s = p + 1) \lor (p = s = 0)$ (verified symbolically). Then for **every** $p \in K$ (including $p = 0$ and $p = -1$),
    $$s = p + 1 \;\Longleftrightarrow\; \exists\, u, u', v, v', w, w' : u u' = 1 \land v v' = 1 \land w w' = 1 \land A_1(-u, v) \land A_1(p u', w u') \land A_1(w v', s v').$$
    Indeed, $v \neq 0$ kills the bad branch of $A_1(-u, v)$ (forcing $v = 1 - u$), $w \neq 0$ kills the bad branch of $A_1(p u', w u')$ (forcing $w = p + u$), and $w \neq 0$ kills the bad branch of $A_1(w v', s v')$ (forcing $s = w + v = p + 1$); conversely, since $|K| \ge 4$, any $u \in K \setminus \{0, 1, -p\}$ witnesses all six conjuncts!
  - If $c_0 \neq 0$: direct factorization (verified in SymPy) gives
    $$h(u) - h(v) = (u - v)(u + v - 1), \qquad h(h(u)/c_0) - h(u v / c_0) = \frac{u(u + v - 1)(c_0 + u^2 - uv - u)}{c_0^2}.$$
    Imposing $h(u) = h(v) \land h(h(u)/c_0) = h(u v/c_0) \land u \in K^\times$ holds iff $(u + v = 1 \land u \neq 0) \lor (u = v = c_0)$. Scaling to $S(x, y, z) :\equiv \exists z' : z z' = 1 \land P(x z', y z')$ yields $(x + y = z \land x, z \neq 0) \lor (x = y = c_0 z \land z \neq 0)$, and the two-shift conjunction $S(x, y, z) \land S(x, u, x') \land S(z, u, z') \land S(x', y, z')$ (with $u \in K^\times$, using $2u$ if $c_0 = 1$) kills the single bad ray and yields exact addition on $K^\times$, hence $S_K$ on all of $K$.

##### Proof of Part (2): Composable-Additive $g(p(x) + q(y))$ and Vandermonde Degree-Drop
- **Part (2a) ($f(x, y) = g(x + y)$ with $\deg g = d \ge 2$ over ANY field $K$ of $\mathrm{char}(K) = 0$):**
  Pick $d$ distinct constants $c_1, \dots, c_d \in K$. For any $x, x' \in K$, consider the univariate polynomial $H(t) := g(t + x) - g(t + x' - 1) \in K[t]$. The leading $t^d$ terms cancel, so $\deg_t H \le d - 1$, and its $t^{d-1}$ coefficient is $d a_d (x + 1 - x')$ (where $a_d \neq 0$ is the leading coefficient of $g$). Thus:
  $$\bigwedge_{i=1}^d f(x, c_i) = f(x', c_i - 1) \;\Longleftrightarrow\; \bigwedge_{i=1}^d H(c_i) = 0 \;\Longleftrightarrow\; H(t) \equiv 0 \;\Longleftrightarrow\; x' = x + 1.$$
  By the identical argument, $x \mapsto x + c_i$ is pp-definable for each $i = 1, \dots, d$, and
  $$\bigwedge_{i=1}^d f(x + c_i, y) = f(z + c_i, 0) \;\Longleftrightarrow\; \tilde{H}(t) := g(t + x + y) - g(t + z) \equiv 0 \;\Longleftrightarrow\; x + y = z$$
  pp-defines exact addition $+$ on all of $K$! Combining $+$ with the nonlinear univariate polynomial $g(x) = f(x, 0)$ via $(d - 2)$ finite differences $\Delta_1^{d-2} g$ produces a quadratic, and polarization yields exact multiplication $\cdot$.
- **Part (2b) ($f(x, y) = g(p(x) + q(y))$ over $K = \overline{K}$):**
  Since $K = \overline{K}$, $p, q, g : K \to K$ are all surjective. Pick $x_0, y_0$ with $p(x_0) = q(y_0) = 0$, and for $d = \deg g$ distinct constants $c_1, \dots, c_d \in K$, pick $y_i, \tilde{y}_i \in K$ with $q(y_i) = c_i$ and $q(\tilde{y}_i) = c_i - 1$. The exact same Vandermonde degree-drop argument pp-defines $p(x) + p(y) = p(z)$ on $U := p(x)$ (with equivalence $p(x) = p(x')$ pp-defined by $\bigwedge_{i=1}^d f(x, y_i) = f(x', y_i)$). Now $p(f(x, y_0)) = (p \circ g)(p(x))$ is a polynomial in $U = p(x)$ of degree $\deg(p)\deg(g) \ge 2$ (if $\deg g = 1$ and $\deg p \ge 2$, then $f(x, y) = a_1(p(x) + q(y)) + a_0$ already pp-defines $u + v = w$ directly on $K$ in $3$ atoms $\exists x, y : f(x, y_0) = u \land f(x_0, y) = v \land f(x, y) = w$!). Finite differences of $(p \circ g)(U)$ yield full ring arithmetic $(+, \cdot)$ on $U = p(x)$. Finally, since $u = f(a, y_0) = g(U_a)$ is a surjective polynomial in $U_a$, we lift addition and multiplication back to the original domain $K$:
  $$u + v = w \;\Longleftrightarrow\; \exists a, b, c : f(a, y_0) = u \land f(b, y_0) = v \land f(c, y_0) = w \land g(U_a) + g(U_b) = g(U_c),$$
  and identically for $u \cdot v = w$.
- **Part (2c) (Diagonal quadratics $f(x, y) = a x^2 + c y^2 + d x + e y + k$ over real closed $K$, e.g. $\mathbb{R}$):**
  Completing squares gives $f(x, y) = a(x - x_0)^2 + c(y - y_0)^2 + k_0$. Encoding $u \in K_{\ge 0}$ by $t_u := a u + k_0$ (pinned by $\exists x : f(x, y_0) = t_u$), if $a c > 0$ (rescaling $y$ by $\sqrt{a/c} \in K$), $f(x, y)$ directly pp-defines addition on $K_{\ge 0}$, and $f(t_u, y_0)$ gives a quadratic in $u \ge 0$, hence multiplication on $K_{\ge 0}$ via $(u + v)^2 = u^2 + v^2 + 2uv$ (all nonnegative!). Representing arbitrary $r \in K$ as $r = r_+ - r_-$ ($r_+, r_- \ge 0$) pp-interprets $(K; +, \cdot, 0, 1)$, proving $\mathrm{CSP}^+(\mathbb{R}; \{f\}, C_f) \equiv_m \exists\mathbb{R}$. If $a c < 0$, then $f(x, y_0) - k_0 = a(x - x_0)^2$ and $f(x_0, y) - k_0 = -|c|(y - y_0)^2$, so $f(x, y) = k_0 \iff a(x-x_0)^2 = |c|(y-y_0)^2$ transfers $u \in K_{\ge 0}$ between $x$ and $y$, and $f(x, y) = t_{u - v}$ directly implements subtraction on $K_{\ge 0}$, again pp-interpreting $(K; +, \cdot, 0, 1)$.

##### Proof of Part (3): Ring-Uniform $f(x, y) = u x^2 + v y + c$ ($2, u, v \in R^\times$)
Rescaling constants (or working directly with $f_0(x, y) = x^2 + y$ without loss of generality via constants $0, 1, c, u^{-1}, v^{-1}$):
1. **Successor:** $x' = x + 1 \iff f_0(1, x) = x'$.
2. **Odd-double map $2 b + 1 = x$:** $\exists a : f_0(1, b) = a \land f_0(a, 0) = f_0(b, x)$ (since $(b + 1)^2 = b^2 + x \iff 2b + 1 = x$).
3. **Exact addition $x + y = z$:** Since $2 \in R^\times$, every $x \in R$ has a unique $b = (x - 1)/2 \in R$ with $2b + 1 = x$, and setting $a = b + 1$ gives $a^2 - b^2 = 2b + 1 = x$. Thus:
   $$x + y = z \;\Longleftrightarrow\; \exists\, a, b \in R : (2b + 1 = x) \;\land\; f_0(1, b) = a \;\land\; f_0(a, y) = f_0(b, z)$$
   (since $a^2 + y = b^2 + z \iff (a^2 - b^2) + y = z \iff x + y = z$).
4. **Exact multiplication $2xy = z$:** Using $+$ and squaring $f_0(\cdot, 0)$, $(x + y)^2 = x^2 + y^2 + z$, and dividing by $2 \in R^\times$ gives $xy = z$.

##### Proof of Part (4): Value-Avoidance Automorphism Obstruction
Let $C \subset K$ be any finite set of constants.
- For $(\mathbb{Q}; x^2 + y^2, C)$: $\mathrm{Im}(f) = \{a^2 + b^2 : a, b \in \mathbb{Q}\} \subseteq \mathbb{Q}_{\ge 0}$. Pick any positive integer $r \equiv 3 \pmod 4$ (e.g., a large prime $p \equiv 3 \pmod 4$) such that $r, -r \notin C$ and $r + 1 \in \mathrm{Im}(f)$ (for instance, $r = 4 m^2 - 1$ for sufficiently large $m$, which is $\equiv 3 \pmod 4$, hence not a sum of two squares in $\mathbb{Q}$, while $r + 1 = (2m)^2 \in \mathrm{Im}(f)$!). Define the bijection $\phi : \mathbb{Q} \to \mathbb{Q}$ by $\phi(r) = -r$, $\phi(-r) = r$, and $\phi(x) = x$ for all $x \notin \{r, -r\}$. Then $\phi$ fixes $C$ pointwise, and for all $x, y \in \mathbb{Q}$, $\phi(x)^2 + \phi(y)^2 = x^2 + y^2 \in \mathrm{Im}(f)$, which never lies in $\{r, -r\}$, so $\phi(f(x, y)) = f(x, y) = f(\phi(x), \phi(y))$. Thus $\phi \in \mathrm{Aut}(\mathbb{Q}; f, C)$, yet $\phi(r + 1) = r + 1 \neq -r + 1 = \phi(r) + \phi(1)$, so $+$ is **not** first-order definable on $\mathbb{Q}$ in $(\mathbb{Q}; f, C)$!
- For $(\mathbb{R}; x^2 + y^2 + 1, C)$: $\mathrm{Im}(f) = [1, \infty)$. Pick any $r \in (0, 1)$ with $r, -r \notin C$ (possible since $C$ is finite). Then $r, -r \notin \mathrm{Im}(f)$, so swapping $r \leftrightarrow -r$ while fixing $\mathbb{R} \setminus \{r, -r\}$ is an automorphism of $(\mathbb{R}; x^2 + y^2 + 1, C)$ fixing $C$ pointwise while violating $\phi(r + r) = \phi(r) + \phi(r)$ (pick $r \in (1/2, 1)$ so $2r \in (1, 2) \subset \mathrm{Im}(f)$ is fixed!). Hence $+$ is not first-order definable on $\mathbb{R}$, even though $\mathrm{CSP}^+(\mathbb{R}; \{x^2 + y^2 + 1\}, \{0, 1\}) \equiv_m \exists\mathbb{R}$ by Part (2c)! $\square$

---

## 2. Master Theorem 2: The Universal Bilinear-Slice & Lawvere-Theory Synthesis Criterion

We now lift Master Theorem 1 from scalar polynomials to **arbitrary finite-rank bilinear algebras $(A, \star)$** (associative, commutative, Lie, Jordan, or non-associative) over any commutative ring $R$ with $1 \neq 0$, and formulate the overarching **Lawvere-Theory Dichotomy Principle** that unifies `w1_01`–`w1_07`.

### Definition 2.1 (pp-Projectable Rank-$2$ Bilinear Slice)

Let $R$ be a commutative ring with $1 \neq 0$, and let $(A, \star)$ be a finitely generated free $R$-module with an $R$-bilinear product $\star : A \times A \to A$. A **pp-projectable rank-$2$ bilinear slice** of $(A, \star)$ with finite constant set $B \subseteq A$ consists of:
1. a rank-$1$ free $R$-direct summand $L = R \cdot e_0 \subseteq A$ (the **readout line**, with $0, e_0 \in B$ and $L$ pp-definable in $(A; \star, B)$);
2. three pp-definable maps (in $(A; \star, B)$): a **left $2$-wire extractor** $\pi_L = (\pi_{L, 1}, \pi_{L, 2}) : A \to L^2$, a **right $2$-wire extractor** $\pi_R = (\pi_{R, 1}, \pi_{R, 2}) : A \to L^2$, and a **product readout** $\pi_{\mathrm{out}} : A \to L$;
such that:
- **(Wire Surjectivity):** $\pi_L : A \to L^2$ and $\pi_R : A \to L^2$ are surjective onto $L^2$;
- **(Invertible Rank-$2$ Bilinear Coupling):** There exists a matrix $M \in \mathrm{GL}_2(R)$ such that for all $X, Y \in A$, writing $\pi_L(X) = (x_1 e_0, x_2 e_0)$ and $\pi_R(Y) = (y_1 e_0, y_2 e_0)$,
  $$\pi_{\mathrm{out}}(X \star Y) \;=\; \big((x_1, x_2)\, M\, (y_1, y_2)^T\big)\, e_0.$$

### Master Theorem 2 (Bilinear-Slice Synthesis, Nilpotent Rank Dichotomy & Lawvere-Retract Law — UNCONDITIONAL)

1. **(Universal Bilinear-Slice Synthesis):** Let $R$ be **any** commutative ring with $1 \neq 0$, and let $(A, \star)$ be a finite-rank free $R$-algebra admitting a pp-projectable rank-$2$ bilinear slice with finite constant set $B \subseteq A$ and **arbitrary** $M \in \mathrm{GL}_2(R)$. Then $(A; \star, B)$ uniformly pp-interprets $(R; +, \cdot, 0, 1)$ via a ring-independent $S_R$-synthesis, and hence
   $$\mathrm{PureComp}(A; \star; B) \;\equiv_m\; \mathrm{HT}(R).$$
2. **(Unified Recovery of All Pure-Operation Algebra Walls):** Each of the following pure-operation $\mathrm{HT}(R)$-completeness theorems from [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md)–[w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md](./w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md) is an immediate one-line specialization of Part (1):
   - Associative $T_2(R)$ and $M_2(R)$ ($L = R E_{12}$, $M = I_2$);
   - Commutative non-unital $N_3(R)$ ($L = R e_3$, $M = \binom{0\; 1}{1\; 0}$);
   - Commutative unital $R[x, y]/(x^2, y^2)$ ($L = R xy$, $M = \binom{0\; 1}{1\; 0}$ on $\mathfrak{m}$);
   - Lie algebras $\mathfrak{aff}_1(R)$ and $\mathfrak{h}_3(R)$ ($L = R E$ resp. $R e_3$, $M = \binom{0\; 1}{-1\; 0}$);
   - Jordan algebra $(\mathrm{Sym}_2(R), \bullet)$ ($L = R F$, $M = \binom{0\; 1}{1\; 0}$).
3. **(New Complete Dichotomy for All $2$-Step Nilpotent Algebras with $\dim A^2 = 1$):** Let $K$ be any field, $V$ a finite-dimensional $K$-vector space, $\beta : V \times V \to K$ **any** bilinear form (symmetric, skew-symmetric, or arbitrary non-symmetric), and $A_\beta := V \oplus K e_0$ the $2$-step nilpotent $K$-algebra with multiplication $(v_1, c_1) \star (v_2, c_2) := (0, \beta(v_1, v_2))$. Then:
   - If **$\mathrm{rank}(\beta) \le 1$**: $\mathrm{PureComp}(A_\beta; \star; B)$ reduces in $\mathsf{NP}$ to purely multiplicative equations over $(K, \cdot)$ (decidable over $\mathbb{Q}, \mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{F}_q(t)$, and every number field).
   - If **$\mathrm{rank}(\beta) \ge 2$**: there exists a finite basis-derived constant set $B \subset A_\beta$ of size $\le \dim V + 2$ such that
     $$\mathrm{PureComp}(A_\beta; \star; B) \;\equiv_m\; \mathrm{HT}(K).$$
4. **(The Lawvere-Theory Dichotomy Principle):** Every algebraic/relational structure $\mathcal{A}$ in our programme falls into one of two Lawvere-theoretic regimes:
   - **Decoupled Lawvere Product ($\mathbf{T}_{\mathcal{A}} \rightsquigarrow \mathbf{T}_{\mathrm{unary}} \times \mathbf{T}_{\mathrm{aff}} \times \mathbf{T}_{\mathrm{mult}}$):** Whenever $\mathcal{A}$ decomposes (up to finite nondeterministic case-splitting) into non-interacting unary, additive/abelian, and multiplicative clones—including all $\dim \le 2$ associative algebras, all $\dim \le 3$ commutative unital algebras (via $\log$ / exponent-$4$ Witt group $W_2(K)$ decoupling in $K[\varepsilon]/(\varepsilon^3)$), abelian Lie groups $\mathbb{R}^a \times \mathbb{T}^b$, $2$-step nilpotent Lie triple algebras, and $\mathrm{rank}(\beta) \le 1$ nilpotent algebras—$\mathrm{CSP}^+(\mathcal{A})$ collapses to linear algebra / SNF / multiplicative-binomial equations.
   - **$S_R$-Lawvere Retract ($\mathbf{T}_{S_R} \to \mathbf{T}_{\mathcal{A}}^{\mathrm{pp}}$):** Whenever $\mathcal{A}$ admits a pp-interpretation of the single-ternary-gate Lawvere theory $\mathbf{T}_{S_R}$ (Morita-equivalent to the Lawvere theory $\mathbf{T}_{\mathrm{Ring}_R}$ of commutative $R$-algebras by Lemma 1.1 of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md)), $\mathrm{CSP}^+(\mathcal{A})$ is unconditionally $\mathrm{HT}(R)$-hard (hitting $\mathrm{HT}(\mathbb{C})$, $\exists\mathbb{R}$, $\mathrm{HT}(\mathbb{Q})$, or $\Sigma^0_1$ according to the exact ring $R \in \{\mathbb{C}, \mathbb{R}, \mathbb{Q}, \mathbb{Z}\}$ synthesized).

#### Proof of Master Theorem 2

**Part (1):** Encode each $x \in R$ by $Z_x := x e_0 \in L$ (with $0 \leftrightarrow 0$, $1 \leftrightarrow e_0$). Given $Z_a = a e_0, Z_b = b e_0, Z_c = c e_0 \in L$, we pp-define $S_R(a, b, c) \iff a b + 1 = c$ for **arbitrary** $M = \binom{m_{11}\; m_{12}}{m_{21}\; m_{22}} \in \mathrm{GL}_2(R)$ as follows (verified symbolically in SymPy). Introduce existential witnesses $X_1, X_2, X_3, Y \in A$ subject to:
$$\pi_L(X_1) = (e_0, 0), \qquad \pi_L(X_2) = (0, e_0), \qquad \pi_L(X_3) = (Z_a, e_0),$$
and
$$\pi_{\mathrm{out}}(X_1 \star Y) = Z_b, \qquad \pi_{\mathrm{out}}(X_2 \star Y) = e_0, \qquad \pi_{\mathrm{out}}(X_3 \star Y) = Z_c.$$
Write $\pi_R(Y) = (y_1 e_0, y_2 e_0)$. The first two product equations assert
$$M \begin{pmatrix} y_1 \\ y_2 \end{pmatrix} = \begin{pmatrix} b \\ 1 \end{pmatrix}.$$
Because $M \in \mathrm{GL}_2(R)$, this linear system has a **unique** solution $(y_1, y_2)^T = M^{-1} \binom{b}{1} \in R^2$ for every $b \in R$, and by surjectivity of $\pi_R$, a witness $Y \in A$ realizing $(y_1 e_0, y_2 e_0)$ always exists. Substituting $m_{11} y_1 + m_{12} y_2 = b$ and $m_{21} y_1 + m_{22} y_2 = 1$ into the third product equation gives
$$\pi_{\mathrm{out}}(X_3 \star Y) = \big(a(m_{11} y_1 + m_{12} y_2) + (m_{21} y_1 + m_{22} y_2)\big) e_0 = (a b + 1) e_0 = Z_c \;\Longleftrightarrow\; a b + 1 = c.$$
By Lemma 1.1 and Corollary 1.2 of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md), $(A; \star, B)$ uniformly pp-interprets $(R; +, \cdot, 0, 1)$, so $\mathrm{PureComp}(A; \star; B) \equiv_m \mathrm{HT}(R)$.

**Part (2):** Direct inspection of the extractors in [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md)–[w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md](./w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md) confirms each satisfies Definition 2.1 with the stated $L$ and $M \in \mathrm{GL}_2(R)$. (For $R[x, y]/(x^2, y^2)$, restricting $X, Y$ to the maximal ideal $\mathfrak{m} = R x \oplus R y \oplus R xy$ is pp-defined by $X \cdot xy = 0$, on which $(a x + b y + c xy)(p x + q y + r xy) = (a q + b p) xy$.)

**Part (3):**
- If $\mathrm{rank}(\beta) = 0$, $A_\beta$ is the zero algebra ($\mathsf{P}$). If $\mathrm{rank}(\beta) = 1$, then $\beta(v_1, v_2) = \lambda(v_1) \mu(v_2)$ for linear functionals $\lambda, \mu \in V^\vee$, so every equation $X \star Y = Z$ becomes $z_0 = \lambda(X)\mu(Y)$ and $Z_V = 0$ (decoupling into multiplicative-binomial equations for $\lambda(X), \mu(Y)$ plus linear constraints on $V$).
- If $\mathrm{rank}(\beta) \ge 2$, let $K_L := \ker_L(\beta)$ and $K_R := \ker_R(\beta)$ be the left and right radicals of $\beta$, and set $r := \mathrm{rank}(\beta) = \dim(V/K_L) = \dim(V/K_R) \ge 2$. Pick bases $\{u_1, \dots, u_r\}$ of a complement of $K_L$ and $\{w_1, \dots, w_r\}$ of a complement of $K_R$ such that the $r \times r$ Gram matrix $G = (\beta(u_i, w_j))_{1 \le i, j \le r} = I_r$ is the identity matrix! Take constants $B := \{0, e_0, u_1, \dots, u_r, w_1, \dots, w_r\} \subset A_\beta$.
  - Pin the readout line $L = K e_0$ as $\{Z \in A_\beta : \exists X, Y : Z = X \star Y\}$ (surjective onto $L$ since $\beta \neq 0$).
  - Pin the $2$-dimensional left slice $V_L^{(2)} := \mathrm{span}(u_1, u_2) \oplus K_L \oplus K e_0$ by imposing $X \star w_k = 0$ for all $k = 3, \dots, r$; symmetrically pin $V_R^{(2)} := \mathrm{span}(w_1, w_2) \oplus K_R \oplus K e_0$ by imposing $u_k \star Y = 0$ for all $k = 3, \dots, r$.
  - On $V_L^{(2)} \times V_R^{(2)}$, elements of $K_L, K_R, K e_0$ annihilate all products, and the pp-definable extractors
    $$\pi_L(X) := (X \star w_1,\; X \star w_2), \qquad \pi_R(Y) := (u_1 \star Y,\; u_2 \star Y), \qquad \pi_{\mathrm{out}}(Z) := Z$$
    satisfy $\pi_{\mathrm{out}}(X \star Y) = (x_1 y_1 + x_2 y_2) e_0$ with $M = I_2 \in \mathrm{GL}_2(K)$!
  - Applying Part (1) immediately yields $\mathrm{PureComp}(A_\beta; \star; B) \equiv_m \mathrm{HT}(K)$.

**Part (4)** summarizes the functorial correspondence between pp-interpretations and many-one reductions of $\mathrm{CSP}^+$. $\square$

---

## 3. Pioneer Corollary 3: Quantum Information Walls (Partial MPS/PEPS Completion & Local-Unitary Gate Realizability)

We now apply the Universal Ternary-Synthesis Law (`w1_01`), Exterior-Form Collapse (`w1_02`), and the Compact Connected Lie Group Dichotomy (`w1_04`) directly to two central decision problems in **Quantum Information Theory**.

### Definition 3.1 (Partial $3$-Site Matrix Product State Completion $\mathrm{MPSComp}_3(D; R)$)

Let $R$ be a commutative ring with $1 \neq 0$ (physically $R = \mathbb{C}$ for general quantum states or $R = \mathbb{R}$ for real/time-reversal-symmetric quantum states), and let $D \ge 1$ be the **bond dimension** (entanglement rank across each bipartition cut). A $3$-site open-boundary **Matrix Product State (MPS)** of local physical dimensions $(d_1, d_2, d_3)$ and bond dimension $D$ is a state tensor $\Psi \in R^{d_1 \times d_2 \times d_3}$ represented by site tensors $A^{(1)}_{i_1} \in R^D$ ($1 \le i_1 \le d_1$), $A^{(2)}_{i_2} \in R^{D \times D}$ ($1 \le i_2 \le d_2$), and $A^{(3)}_{i_3} \in R^D$ ($1 \le i_3 \le d_3$) via contraction:
$$\Psi_{i_1, i_2, i_3} \;=\; \big(A^{(1)}_{i_1}\big)^T A^{(2)}_{i_2}\, A^{(3)}_{i_3} \;=\; \sum_{\alpha = 1}^D \sum_{\beta = 1}^D A^{(1)}_{i_1; \alpha}\, A^{(2)}_{i_2; \alpha, \beta}\, A^{(3)}_{i_3; \beta}.$$
Given a partially specified amplitude tensor $\Psi \in (R \cup \{*\})^{d_1 \times d_2 \times d_3}$ (e.g., partial tomographic measurement outcomes in the computational basis), **$\mathrm{MPSComp}_3(D; R)$** asks whether there exist bond-dimension-$D$ MPS tensors realizing all specified entries of $\Psi$.

### Pioneer Corollary 3A (Bond-Dimension $D = 1 \to 2$ Phase Transition for Partial MPS/PEPS & Fermionic $D = 1$ Collapse — UNCONDITIONAL)

1. **(Product-State Tractability at $D = 1$):** At bond dimension $D = 1$ (zero entanglement, $\Psi_{i_1, i_2, i_3} = A^{(1)}_{i_1} A^{(2)}_{i_2} A^{(3)}_{i_3}$), $\mathrm{MPSComp}_3(1; R)$ is identical to CP-rank-$1$ partial $3$-tensor completion:
   - $\mathrm{MPSComp}_3(1; \mathbb{C}) \in \mathsf{NP}$ (and $\mathrm{MPSComp}_3(1; \overline{\mathbb{Q}}) \in \mathsf{NP}$, via Lemma 1.1(3) on the divisible group $\mathbb{C}^\times$);
   - $\mathrm{MPSComp}_3(1; \mathbb{R}) \in \mathsf{NP}$ (reduces in $\mathsf{NP}$ to linear systems over $(\mathbb{R}_{>0}, \cdot) \cong (\mathbb{R}, +)$ plus sign-parity linear algebra over $\mathbb{F}_2$);
   - $\mathrm{MPSComp}_3(1; \mathbb{Z})$ is $\mathsf{NP}$-complete (Theorem C(1) of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md)).
2. **(Sharp Entanglement Wall at $D = 2$ and All $D \ge 2$):** For **every** bond dimension $D \ge 2$ and **every** commutative ring $R$ with $1 \neq 0$, partial $3$-site open-boundary MPS completion (and hence partial $2$D PEPS completion on any lattice with $\ge 3$ sites) with specified amplitudes in $\{0, 1, -1\}$ satisfies
   $$\mathrm{MPSComp}_3(D; R) \;\equiv_m\; \mathrm{HT}(R).$$
   In particular, at the minimal entangled bond dimension $D = 2$:
   - **Complex $3$-site MPS completion** $\mathrm{MPSComp}_3(2; \mathbb{C})$ is **$\mathrm{HT}(\mathbb{C})$-complete** (Hilbert's Nullstellensatz $\mathrm{HN}_\mathbb{C}$);
   - **Real $3$-site MPS completion** $\mathrm{MPSComp}_3(2; \mathbb{R})$ is **$\exists\mathbb{R}$-complete**;
   - **Rational / integer $3$-site MPS completion** $\mathrm{MPSComp}_3(2; \mathbb{Q})$ is **$\mathrm{HT}(\mathbb{Q})$-complete**, and $\mathrm{MPSComp}_3(2; \mathbb{Z})$ is **$\Sigma^0_1$-complete (undecidable)**!
3. **(Fermionic / Slater-Determinant Collapse to $D = 1$):** For $3$-body **fermionic** (totally antisymmetric) states $\Psi \in \bigwedge^3 R^d$, partial amplitude completion to a **single Slater determinant** $\Psi = u \wedge v \wedge w$ (antisymmetrized rank $D = 1$, zero beyond-exchange correlation!) is already **$\mathrm{HT}(R)$-complete** over **every** commutative ring $R$ with $1 \neq 0$ with specified entries in $\{0, 1, -1\}$ (in particular $\mathrm{HT}(\mathbb{C})$-complete over $\mathbb{C}$ and $\exists\mathbb{R}$-complete over $\mathbb{R}$).

#### Proof of Pioneer Corollary 3A
- **Part (1)** follows immediately from Lemma 1.1(3) and Theorem C(1) of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md).
- **Part (2):** Fix $D \ge 2$ and any commutative ring $R$ with $1 \neq 0$. Note that open-boundary $3$-site MPS admits the global gauge symmetry $(A^{(1)}_{i_1}, A^{(2)}_{i_2}, A^{(3)}_{i_3}) \mapsto (G_1^T A^{(1)}_{i_1},\; G_1^{-1} A^{(2)}_{i_2} G_2^{-1},\; G_2 A^{(3)}_{i_3})$ for arbitrary $G_1, G_2 \in \mathrm{GL}_D(R)$. Write $u_i := A^{(1)}_i \in R^D$, $M_j := A^{(2)}_j \in R^{D \times D}$, and $w_k := A^{(3)}_k \in R^D$, so $\Psi_{i, j, k} = u_i^T M_j w_k$.
  1. **Gauge-Frame Pinning:** Introduce $D$ left indices $e_1, \dots, e_D$, $D$ right indices $f_1, \dots, f_D$, and one middle index $I$, and specify the $D \times D$ identity block
     $$\Psi_{e_r, I, f_s} = \delta_{r, s} \in \{0, 1\} \qquad (1 \le r, s \le D).$$
     Then $U M_I W = I_D$ where $U = (u_{e_1}, \dots, u_{e_D})^T$ and $W = (w_{f_1}, \dots, w_{f_D})$, forcing $U, M_I, W \in \mathrm{GL}_D(R)$. Applying the MPS gauge transformation $G_1 = (U^T)^{-1}$ and $G_2 = W^{-1}$ pins $u_{e_r} = \mathbf{e}_r$, $w_{f_s} = \mathbf{e}_s$, and $M_I = I_D$!
  2. **Fixed Gadget Tensors:** Pin $u_{\mathrm{sum}} = (1, 1, 0, \dots, 0)^T$ via $\Psi_{u_{\mathrm{sum}}, I, f_1} = \Psi_{u_{\mathrm{sum}}, I, f_2} = 1$ and $\Psi_{u_{\mathrm{sum}}, I, f_r} = 0$ ($r \ge 3$). Pin the symplectic copy matrix $M_J = \left(\begin{smallmatrix} 0 & 1 \\ -1 & 0 \end{smallmatrix}\right) \oplus 0_{D-2}$ via $\Psi_{e_r, J, f_s} = (M_J)_{r, s} \in \{0, 1, -1\}$.
  3. **Scalar Encoding & Inter-Site Wire Copy:** Encode each variable $x \in R$ by a site-$3$ vector $w_x = (x, 1, 0, \dots, 0)^T$ (pinned by $\Psi_{e_2, I, w_x} = 1$ and $\Psi_{e_r, I, w_x} = 0$ for $r \ge 3$; the constant $1$ is $w_1$ with $\Psi_{e_1, I, w_1} = 1$). To copy $x$ to a site-$1$ vector $u_x = (x, 1, 0, \dots, 0)^T$, pin $\Psi_{u_x, I, f_2} = 1$, $\Psi_{u_x, I, f_r} = 0$ ($r \ge 3$), and impose $\Psi_{u_x, J, w_x} = 0$, which expands to $u_{x, 1} - x = 0 \iff u_{x, 1} = x$.
  4. **Single $S_R(a, b, c)$ Gate ($a b + 1 = c$):** Given $u_a = (a, 1, 0, \dots, 0)^T$, $w_b = (b, 1, 0, \dots, 0)^T$, and $w_c = (c, 1, 0, \dots, 0)^T$, introduce one middle tensor $M_c$ and impose:
     - $\Psi_{e_1, M_c, f_1} = 1$, and $\Psi_{e_r, M_c, f_s} = 0$ for all $(r, s) \notin \{(1, 1), (2, 2)\}$, forcing $M_c = \mathrm{diag}(1, \mu, 0, \dots, 0)$ for some $\mu \in R$;
     - $\Psi_{u_{\mathrm{sum}}, M_c, w_c} = 1$, which expands to $c + \mu = 1 \iff \mu = 1 - c$;
     - $\Psi_{u_a, M_c, w_b} = 0$, which expands to $a b + (1 - c) = 0 \iff a b + 1 = c$!
  All specified entries lie in $\{0, 1, -1\}$, and every step was verified symbolically in SymPy. By Corollary 1.2 of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md), $\mathrm{MPSComp}_3(D; R) \equiv_m \mathrm{HT}(R)$.
- **Part (3)** is an immediate restatement of Theorem 2(2) of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](./w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md) ($\mathrm{AltComp}_3(1; R) \equiv_m \mathrm{HT}(R)$ for all commutative rings $R$ with $1 \neq 0$). $\square$

---

### Pioneer Corollary 3B (Local-Unitary Quantum Gate Realizability Dichotomy — UNCONDITIONAL)

For a compact unitary gate group $G \subseteq \mathrm{U}(d)$ and a finite set of fixed finite-order (Clifford / rational-phase) gates $C \subset G_{\mathrm{tors}}$, let $\mathrm{GateReal}(G; C) := \mathrm{Th}_\exists^+(G; \cdot, C)$ denote the **fixed-architecture quantum circuit realizability problem**: given a finite system of gate-circuit identities $W_r(U_1, \dots, U_m; C) = I_d$ ($1 \le r \le s$) in unknown unitary gates $U_1, \dots, U_m \in G$ and fixed gates $C$, decide whether a realizing tuple $(U_1, \dots, U_m) \in G^m$ exists.

1. **(Abelian Phase-Gate Circuits — Tractable):** For the diagonal phase-gate torus $G = \mathrm{U}(1)^d \cong \mathbb{T}^d$ (or $\mathrm{S}(\mathrm{U}(1)^d) \cong \mathbb{T}^{d-1}$) with **any** finite set $C \subset G_{\mathrm{tors}}$ of rational-angle phase gates (such as $Z, S, T, R_k$),
   $$\mathrm{GateReal}(G; C) \in \mathsf{P}.$$
2. **(Single-Qubit $\mathrm{SU}(2)$ / $\mathrm{PU}(2)$ and Multi-Qubit / Qudit $\mathrm{SU}(d)$ / $\mathrm{U}(d)$ — $\exists\mathbb{R}$-Complete):**
   - For single-qubit gates $G = \mathrm{SU}(2)$ with the $2$-gate Pauli constant set $C_2 = \{i X, i Y\}$ (equivalently $G = \mathrm{PU}(2) = \mathrm{SO}(3)$ with $\{X, Y\}$ up to global phase),
     $$\mathrm{GateReal}(\mathrm{SU}(2); \{iX, iY\}) \;\equiv_m\; \mathrm{GateReal}(\mathrm{PU}(2); \{X, Y\}) \;\equiv_m\; \exists\mathbb{R}.$$
   - For **every** dimension $d \ge 3$ (in particular $n$-qubit unitary groups $\mathrm{SU}(2^n)$ and $\mathrm{U}(2^n)$ for every $n \ge 2$), set $N := 1 + \frac{d(d-1)}{2}$ and $\zeta := e^{2\pi i / N}$, and define the explicit finite-order diagonal phase gate
     $$t_0 := \mathrm{diag}\big(\zeta,\; \zeta,\; \zeta^2,\; \zeta^3,\; \dots,\; \zeta^{d-1}\big) \in \mathrm{SU}(d)_{\mathrm{tors}}$$
     together with the two embedded Pauli gates $i X_{12}, i Y_{12} \in \mathrm{SU}(2)_{12} \times I_{d-2} \subset \mathrm{SU}(d)_{\mathrm{tors}}$ acting on $\mathrm{span}(|0\rangle, |1\rangle)$. Then
     $$\mathrm{GateReal}\big(\mathrm{SU}(d); \{t_0, iX_{12}, iY_{12}\}\big) \;\equiv_m\; \mathrm{GateReal}\big(\mathrm{U}(d); \{t_0, iX_{12}, iY_{12}\}\big) \;\equiv_m\; \exists\mathbb{R}.$$

#### Proof of Pioneer Corollary 3B
- **Part (1)** is Theorem 1(1) of [w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md](./w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md).
- **Part (2):** For $d = 2$, $iX, iY \in \mathrm{SU}(2)$ correspond under the standard isomorphism $\mathrm{SU}(2) \cong S^3(\mathbb{H})$ to $i, j$ (with $(iX)(iY) = -XY = -iZ \leftrightarrow k$), so Theorem 4 of [w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md](./w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md) and Lemma 1.2 of [w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md](./w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md) yield $\exists\mathbb{R}$-completeness immediately.
  For $d \ge 3$, the exponent sum of $t_0$ is $1 + \sum_{k=1}^{d-1} k = 1 + \frac{d(d-1)}{2} = N \equiv 0 \pmod N$, so $\det(t_0) = \zeta^N = 1$ and $t_0 \in \mathrm{SU}(d)_{\mathrm{tors}}$ has finite order $N$. Because $1 < 2 < \dots < d - 1 < 1 + \frac{d(d-1)}{2} = N$ for every $d \ge 3$ (verified explicitly for $d = 3, \dots, 8$), the eigenvalues $\zeta, \zeta^2, \dots, \zeta^{d-1}$ are pairwise distinct, with $\zeta$ having multiplicity $2$ on $\mathrm{span}(|0\rangle, |1\rangle)$ and each $\zeta^k$ ($2 \le k \le d - 1$) having multiplicity $1$. Hence the centralizer $Z_{\mathrm{U}(d)}(t_0) = \mathrm{U}(2) \times \mathrm{U}(1)^{d-2}$ (and $Z_{\mathrm{SU}(d)}(t_0) = \mathrm{S}(\mathrm{U}(2) \times \mathrm{U}(1)^{d-2})$) is block-diagonal and connected, and the single-commutator set
  $$H := \big\{ [U, V] : U t_0 = t_0 U \;\land\; V t_0 = t_0 V \big\}$$
  equals **exactly** $\mathrm{SU}(2)_{12} \times I_{d-2}$ (by Goto's single-commutator formula $[e^{(\theta/2)i}, j] = e^{\theta i}$). Restricting all circuit variables to $H$ reduces $\mathrm{GateReal}(\mathrm{SU}(2); \{iX, iY\})$ directly to $\mathrm{GateReal}(G; \{t_0, iX_{12}, iY_{12}\})$ for both $G = \mathrm{SU}(d)$ and $G = \mathrm{U}(d)$. $\square$

---

## 4. Adversarial Self-Audit & Kill Log

Every conjecture, edge case, and intermediate gadget was actively attacked before inclusion. Below is the complete Kill Log of false starts, sharp counterexamples, and refinements discovered during this investigation:

1. **KILL 1 — Univariate Nonlinear Polynomials $f(x) = x^2 + x$:**
   - *Initial naive draft:* "Every non-affine, non-monomial polynomial $f \in K[x_1, \dots, x_n]$ is $\mathrm{HT}(K)$-complete."
   - *Kill:* A univariate polynomial $g(x) = x^2 + x$ has **essential arity $1$**, so $\mathrm{CSP}^+(K; \{g\}, C)$ has no binary operation and reduces via congruence closure to functional-graph root-finding, which is **decidable** over every computable field with factoring (Lemma 1.1(1)).
   - *Fix:* Essential arity $\ge 2$ is a mandatory hypothesis in Master Theorem 1.

2. **KILL 2 — Shifted Monomials With Unequal Shifts ($xy + 1$ vs. $a + \lambda(x - a)^d(y - a)^e$):**
   - *Initial naive draft:* "Exclude all polynomials of the form $b + \lambda \prod (x_i - a_i)^{e_i}$ as multiplicative."
   - *Kill:* $S_R(x, y) = xy + 1$ has the form $b + \lambda(x - a_1)(y - a_2)$ with $a_1 = a_2 = 0, b = 1$, yet is **$\mathrm{HT}(R)$-complete** over every ring $R$! A polynomial is conjugate to a pure monomial under a global clone bijection $u = x - a$ **if and only if** all input shifts and the output shift coincide ($a_1 = \dots = a_n = b = a$).
   - *Fix:* Type (M) is defined strictly as $a + \lambda \prod (x_i - a)^{e_i}$ with a single shared shift $a$, and Master Theorem 1(1c) proves that **any** shift mismatch ($\gamma \neq \alpha$ or $\gamma \neq \beta$) immediately triggers $\mathrm{HT}(R)$-completeness.

3. **KILL 3 — Direct pp-Definability of $+$ for $x^2 + y^2$ Over $\mathbb{Q}$ and $x^2 + y^2 + 1$ Over $\mathbb{R}$:**
   - *Initial naive draft:* "Every non-Type-A/M bivariate quadratic pp-defines $(K; +, \cdot, 0, 1)$ on $K$ over every field $K$ of $\mathrm{char}(K) = 0$."
   - *Kill:* For $(\mathbb{Q}; x^2 + y^2, C)$ and $(\mathbb{R}; x^2 + y^2 + 1, C)$, choosing $r$ with $r, -r \notin \mathrm{Im}(f) \cup C$ yields a genuine automorphism $\phi \in \mathrm{Aut}(K; f, C)$ swapping $r \leftrightarrow -r$ while fixing $C$ pointwise and destroying $+$. Moreover, telescoping differences of squares $x = p^2 - q^2, y = r^2 - p^2$ fails over $\mathbb{Q}$ at $x = y = 1$ (since $1$ is not a congruent number).
   - *Fix:* Promoted this obstruction to **Master Theorem 1(4)** (the Value-Avoidance Automorphism Obstruction), cleanly separating **pp-definability** from **pp-interpretability** (which still yields $\exists\mathbb{R}$-completeness over $\mathbb{R}$ in Master Theorem 1(2c)).

4. **KILL 4 — Circular Scaling in General Mixed Quadratic $Q(x, y) = a x^2 + b x y + c y^2$:**
   - *Initial draft:* Attempted to pp-define exact scaling $y = -\frac{b}{2c} x$ via $Q(x, y) = Q(0, \lambda' x)$ where $\lambda' = \sqrt{\frac{4ac - b^2}{4c^2}}$.
   - *Kill:* Writing $Q(0, \lambda' x)$ presupposes linear scaling $x \mapsto \lambda' x$, which is circular! While the zero-scaling $3$-equation gadget $Q(x, 1) = Q(y, -1) \land Q(y, 1) = Q(z, -1) \land Q(x, 2) = Q(z, -2)$ legitimately pins $(y = x + b/a) \lor (x = y = 0)$ with only a single isolated bad point $(0, 0)$, full $\mathrm{HT}(K)$-completeness for arbitrary non-separable degree-$\ge 2$ polynomials (such as $x^2 + xy + y^2$ or $t^3 + t + 1$ with $\cdot$) remains an open frontier and is explicitly excluded from overclaiming.

5. **KILL 5 — Naive Identification of Open-Boundary MPS ($D = 2$) with CP-Rank-$2$ Tensors:**
   - *Initial draft:* Claimed $\mathrm{MPSComp}_3(2; R) \equiv_m \mathrm{HT}(R)$ directly from CP-rank-$2$ completion (`w1_01` Theorem C).
   - *Kill:* Open-boundary $D = 2$ MPS allows arbitrary $2 \times 2$ middle matrices $M_{i_2} \in R^{2 \times 2}$ (not just diagonal matrices as in CP-rank $2$), so a CP-rank-$2$ gadget could be cheated by off-diagonal entries of $M_{i_2}$.
   - *Fix:* Constructed a **brand-new, direct, 5-equation gauge-pinned $S_R$-synthesis** specifically for open-boundary $D$-bond MPS (valid for every $D \ge 2$ and every commutative ring $R$ with $1 \neq 0$, verified symbolically in SymPy).

6. **KILL 6 — Naive $\mathrm{SU}(3)$ Torsion Gate $t_0 = \mathrm{diag}(1, 1, \omega_3)$:**
   - *Initial draft:* Proposed $t_0 = \mathrm{diag}(1, 1, \omega_3, \dots, \omega_d)$ with $\prod \omega_j = 1$ for all $d \ge 3$.
   - *Kill:* At $d = 3$, $\det(t_0) = \omega_3 = 1$ forces $t_0 = I_3$ (trivial!).
   - *Fix:* Replaced by the universal formula $N = 1 + \frac{d(d-1)}{2}$, $t_0 = \mathrm{diag}(\zeta, \zeta, \zeta^2, \dots, \zeta^{d-1}) \in \mathrm{SU}(d)_{\mathrm{tors}}$ (giving $t_0 = \mathrm{diag}(i, i, -1)$ at $d = 3$), verified for all $d \ge 3$.

---

## 5. Open Frontiers for Pillar 4

1. **The Full Arbitrary-Degree Polynomial-Clone Dichotomy Over $\mathbb{C}$ ($\overline{K}$):** Close the remaining non-separable case (e.g., $f(x, y) = x^2 + xy + y^2$ and $(K; \cdot, h(t), K)$ for arbitrary degree-$d \ge 3$ non-binomial $h(t)$) using algebraic-geometric / Hrushovski–Zilber or effective elimination methods, and determine whether $\mathrm{CSP}^+(\mathbb{Q}; \{x^2 + y^2\}, C)$ is $\mathrm{HT}(\mathbb{Q})$-complete via pp-interpretation.
2. **Complete Classification of All Finite-Dimensional Associative & Lie Algebras Under Pure Multiplication:** Master Theorem 2(3) completely classifies all $2$-step nilpotent algebras with $\dim A^2 = 1$; extending this to arbitrary nilpotent algebras ($\dim A^2 \ge 2$) and arbitrary associative algebras of dimension $\ge 4$ would complete the pure-operation algebra classification.
3. **Periodic-Boundary MPS ($D = 2$), Translationally-Invariant MPS, and Bounded-Depth Quantum Circuits:** Extend Pioneer Corollary 3A from open-boundary MPS to **translationally-invariant** MPS ($A^{(1)} = A^{(2)} = A^{(3)} = A$) and bounded-depth local-unitary brickwork circuits (where each gate lies in $\mathrm{SU}(4)$ on nearest-neighbor qubits).
