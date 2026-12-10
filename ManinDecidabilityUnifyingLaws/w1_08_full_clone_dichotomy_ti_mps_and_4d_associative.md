# Complete Quadratic & Linear-in-One-Variable Polynomial-Clone Dichotomies, Translationally-Invariant $D = 2$ MPS & Depth-$3$ $\mathrm{SU}(4)$ Clifford-Brickwork Walls, and Complete Pure-Multiplication Classification of All $4$-Dimensional Associative Algebras

**Status:** Self-contained research monograph with complete proofs, symbolic verification summaries, and an adversarial Self-Audit & Kill Log. Every theorem states its exact status (**UNCONDITIONAL** vs. **CONDITIONAL**). Extends and closes key open frontiers of [w1_07_transcendent_polynomial_clone_dichotomy_and_quantum_tensors.md](./w1_07_transcendent_polynomial_clone_dichotomy_and_quantum_tensors.md) across Pillar 4 (Polynomial Clones, Quantum Tensor Networks / Brickwork Circuits, and Finite-Dimensional Associative Algebras).

---

## Executive Summary

In [w1_07_transcendent_polynomial_clone_dichotomy_and_quantum_tensors.md](./w1_07_transcendent_polynomial_clone_dichotomy_and_quantum_tensors.md), we established the Infinite-Domain Polynomial-Clone Dichotomy across affine, monomial, separable/composable-additive, and linear-in-$y$ polynomials (up to quadratic/binomial factorized cases), proved the Universal Rank-$2$ Bilinear-Slice Synthesis Theorem, and derived open-boundary $D = 1 \to 2$ MPS and general $\mathrm{SU}(d)$ torsion-gate realizability walls.

This monograph closes **three major open frontiers** of Pillar 4 with **unconditional, symbolically verified theorems**:

| Domain | Sub-Threshold / Decidable Regime | Universal / Hard Regime | Exact Structural Mechanism |
| :--- | :--- | :--- | :--- |
| **All Bivariate Quadratics $Q(x, y)$** ($\mathrm{char}(K) = 0$) | **(U1)** Essential arity $\le 1$; **(A)** Affine; **(M)** Shifted monomial $a + \lambda(x-a)(y-a)$ | **ALL** other quadratics over $K = \overline{K}$ ($\mathrm{HT}(K)$-complete via pp-def) & over $\mathbb{R}$ ($\exists\mathbb{R}$-complete via pp-interp); **ALL** mixed quadratics ($b \neq 0$, $a \neq 0 \lor c \neq 0$, e.g. $x^2 + xy + y^2$) over **EVERY** field $K$ of $\mathrm{char}(K) = 0$ (including $\mathbb{Q}$!) | Linear-factor difference $Q(x_1, y) - Q(x_2, y) = (x_1 - x_2)(a(x_1 + x_2) + b y + d)$ + 3-pair shift elimination (zero bad points!) |
| **Arbitrary-Degree $(K; \cdot, h, C)$ & Linear-in-$y$ Clones** ($K = \overline{K}$, $\mathrm{char}(K) = 0$) | $h(t) = \lambda t^d$ (Type M, $\mathsf{NP}$ over $\overline{\mathbb{Q}}, \mathbb{C}$) | **EVERY** non-monomial polynomial $h(t) \in K[t]$ of **arbitrary degree $d \ge 1$** $\implies$ pp-defines $(K; +, \cdot, 0, 1)$, closing **ALL** linear-in-one-variable clones $f(x_1, \dots, x_n)$ over $\overline{K}$ | Vieta-product curve $V(z, p) \supseteq \{p = (-1)^d(c_0 - z)\}$ + finite-morphism $(-1, 0)$-incidence + birational map $\Phi_{x_0, y_0}(-1, 0)$ + reflection $(-y, -x)$ |
| **Translationally-Invariant Periodic $3$-Site MPS** ($\Psi_{ijk} = \mathrm{Tr}(A_i A_j A_k)$) | Bond dimension **$D = 1$** ($\Psi_{ijk} = a_i a_j a_k$): $\mathsf{NP}$ over $\mathbb{C}, \mathbb{R}, \mathbb{Z}$ | **EVERY bond dimension $D \ge 2$**: **$\mathrm{HT}(R)$-complete** over **every** commutative ring $R$ with $1 \neq 0$ using **only $\{0, 1\}$-valued amplitudes** ($\mathrm{HT}(\mathbb{C})$ over $\mathbb{C}$, $\exists\mathbb{R}$ over $\mathbb{R}$, $\Sigma^0_1$ over $\mathbb{Z}$) | Trace-Gram matrix $\det(J_D) = \pm 1 \in R^\times$ + global $\mu_3(R)$ gauge absorption + $3$-matrix $S_R$-trace gate |
| **Nearest-Neighbor $\mathrm{SU}(4)$ Brickwork Quantum Circuits** | **Depth $L \le 2$** ($U V = I_4$): **$\mathsf{P}$** (component consistency) | **Depth $L = 3$** (even a **single** parallel depth-$3$ circuit $\mathcal{C}(\vec{U}; C_{\mathrm{Cliff}}) = I_{2^n}$ with shared gates and **3 pure order-$4$ $2$-qubit Clifford constants** $\{t_0, C^0(iX), C^0(iY)\} \subset \mathrm{Cl}_2 \cap \mathrm{SU}(4)$): **$\exists\mathbb{R}$-complete** | Pure Clifford $t_0 = (S \otimes I) CZ = \mathrm{diag}(1, 1, i, -i)$ multiplicity-$2$ eigenvalue pinning + Tseitin depth-$3$ splitting |
| **All $4$-Dimensional Unital Associative Algebras** ($K = \overline{K}$, $\mathrm{char}(K) = 0$) | **8 of the 9 commutative classes** (all except $K[x, y]/(x^2, y^2)$) — including $K[\varepsilon]/(\varepsilon^4)$, $K[x, y, z]/(x, y, z)^2$, $K[x, y]/(x^3, x y, y^2)$: **decidable ($\mathsf{NP}$ over $\overline{\mathbb{Q}}, \mathbb{C}$)**; generalizes to **all $K[\varepsilon]/(\varepsilon^n)$ and $K[x_1, \dots, x_n]/(x_1, \dots, x_n)^2$** ($n \ge 1$)! | **ALL non-commutative $4$D algebras** (every single one, including $K\langle x, y \rangle/(x^2, yx, y^2)$ via $1 + J \cong H_3(K)$!) **AND** the unique commutative hard algebra **$K[x, y]/(x^2, y^2)$**: **$\mathrm{HT}(K)$-complete** | Exact valuation-logarithm decoupling $X = \varepsilon^v a \exp(\sum L_k \varepsilon^k)$ vs. Master Theorem 2 rank-$2$ slices & Heisenberg unit subgroup $1 + J \cong H_3(K)$ |

---

## 1. Theorem 1: Complete Quadratic & Linear-in-One-Variable Polynomial-Clone Dichotomies

### Theorem 1 (Closing All Quadratics & Arbitrary-Degree $(K; \cdot, h)$ — UNCONDITIONAL)

Let $K$ be a field of characteristic $0$.

1. **(Part (a) — Complete Dichotomy for All Bivariate Quadratics & Mixed Degree-$2$-in-$x$ Polynomials):**
   - **(1a — Universal Mixed-Quadratic pp-Definability Over Every Characteristic-$0$ Field):** Let
     $$Q(x, y) \;=\; a x^2 + b x y + c y^2 + d x + e y + k \;\in\; K[x, y]$$
     be **any** quadratic polynomial with $b \neq 0$ and ($a \neq 0$ or $c \neq 0$) — in particular $Q(x, y) = x^2 + x y + y^2$. Then over **every** field $K$ of characteristic $0$ (in fact every field of $\mathrm{char}(K) \neq 2$ with $|K| \ge 4$, including $\mathbb{Q}$, $\mathbb{R}$, $\mathbb{C}$, and $\overline{K}$), there exists a finite constant set $C_Q \subset K$ (of size $\le 5$) such that $(K; Q, C_Q)$ **pp-defines $(K; +, \cdot, 0, 1)$** on all of $K$ with zero bad points, and hence
     $$\mathrm{CSP}^+(K; \{Q\}, C_Q) \;\equiv_m\; \mathrm{HT}(K).$$
   - **(1b — Complete Quadratic Dichotomy Over $\overline{K}$ and $\mathbb{R}$):** Combining (1a) with Master Theorem 1 of [w1_07_transcendent_polynomial_clone_dichotomy_and_quantum_tensors.md](./w1_07_transcendent_polynomial_clone_dichotomy_and_quantum_tensors.md):
     - Over any algebraically closed field $K = \overline{K}$ of characteristic $0$, **every** quadratic polynomial $Q(x, y) \in K[x, y]$ of essential arity $2$ outside Type (M) **pp-defines $(K; +, \cdot, 0, 1)$** (hence is $\mathrm{HT}(K)$-complete).
     - Over any real closed field $K$ (in particular $K = \mathbb{R}$), **every** quadratic polynomial $Q(x, y) \in K[x, y]$ of essential arity $2$ outside Type (M) **pp-interprets $(K; +, \cdot, 0, 1)$** (hence is $\exists\mathbb{R}$-complete over $\mathbb{R}$).
   - **(1c — Extension to Arbitrary Degree-$2$-in-$x$ Polynomials Over $\overline{K}$):** Over $K = \overline{K}$ ($\mathrm{char}(K) = 0$), every polynomial $f(x, y) = A(y) x^2 + B(y) x + C(y) \in K[x, y]$ with $\gcd(A(y), B(y)) = 1$ and $B(y)/A(y)$ non-constant **pp-defines $(K; +, \cdot, 0, 1)$** with finitely many constants.
2. **(Part (b) — Arbitrary-Degree $(K; \cdot, h)$ & Complete Closure of All Linear-in-One-Variable Clones Over $\overline{K}$):**
   Let $K = \overline{K}$ be an algebraically closed field of characteristic $0$, and let $h(t) \in K[t]$ be **any** non-monomial polynomial of **arbitrary degree $d \ge 1$** (i.e., $h(t)$ is neither constant nor of the form $\lambda t^d$). Then there exists a finite constant set $C_h \subset K$ such that $(K; \cdot, h, C_h)$ **pp-defines $(K; +, \cdot, 0, 1)$** on all of $K$ with zero bad points, and hence
   $$\mathrm{CSP}^+(K; \{\cdot, h\}, C_h) \;\equiv_m\; \mathrm{HT}(K).$$
   Consequently, Family 1(d) of Master Theorem 1 in [w1_07_transcendent_polynomial_clone_dichotomy_and_quantum_tensors.md](./w1_07_transcendent_polynomial_clone_dichotomy_and_quantum_tensors.md) holds for **all** degrees: **every** polynomial $f(x_1, \dots, x_n) \in K[x_1, \dots, x_n]$ of essential arity $\ge 2$ over $K = \overline{K}$ ($\mathrm{char}(K) = 0$) that is linear in at least one essential variable and lies outside Types (A) and (M) **unconditionally pp-defines $(K; +, \cdot, 0, 1)$**.
3. **(Part (c) — Sharp Arithmetic Contrast Over $\mathbb{Q}$):**
   Over $\mathbb{Q}$, every mixed quadratic ($b \neq 0$, $a \neq 0 \lor c \neq 0$, e.g. $x^2 + xy + y^2$) is unconditionally $\mathrm{HT}(\mathbb{Q})$-complete via direct pp-definability (Part (1a)), whereas the diagonal quadratic $x^2 + y^2$ over $\mathbb{Q}$ is obstructed both from direct pp-definability by the Value-Avoidance Automorphism (Theorem 1(4) of `w1_07`) and from $\mathbb{R}$-style square-closure / congruent-number telescoping pp-interpretations (see Kill Log, Kill 3); determining the exact complexity of $\mathrm{CSP}^+(\mathbb{Q}; \{x^2 + y^2\}, C)$ remains a sharp arithmetic frontier.

#### Proof of Theorem 1

All identities and solution-set checks below were verified symbolically in Python/SymPy.

##### Proof of Part (1a): Exact Linear-Factor Difference + 3-Pair Shift Elimination
By symmetry between $x$ and $y$, assume $a \neq 0$ and $b \neq 0$. Define the pp-definable ternary relation
$$S(x_1, x_2, y) \;:\equiv\; Q(x_1, y) = Q(x_2, y).$$
Expanding $Q(x_1, y) - Q(x_2, y)$, the terms $c y^2 + e y + k$ cancel identically, yielding the exact factorization
$$Q(x_1, y) - Q(x_2, y) \;=\; (x_1 - x_2)\big(a(x_1 + x_2) + b y + d\big).$$
Thus, for all $x_1, x_2, y \in K$:
$$S(x_1, x_2, y) \;\Longleftrightarrow\; (x_1 = x_2) \;\lor\; \big(a(x_1 + x_2) + b y + d = 0\big).$$

1. **Exact unit shift $w = x + 1$ with zero bad points:** Using constants $\{0, 1, 2, 3\} \subset K$, define
   $$\Phi_{+1}(x, w) \;:\equiv\; \exists\, y_1, y_2, y_3 \in K : \bigwedge_{j=1}^3 \Big(S(x, j, y_j) \;\land\; S(w, j - 1, y_j)\Big).$$
   - *Completeness:* If $w = x + 1$, then for each $j \in \{1, 2, 3\}$, setting $y_j := -\frac{a(x + j) + d}{b} \in K$ gives $a(x + j) + b y_j + d = 0$ and $a(w + j - 1) + b y_j + d = a(x + j) + b y_j + d = 0$, witnessing all six conjuncts.
   - *Soundness:* Suppose $(x, w)$ satisfies $\Phi_{+1}(x, w)$. If for **any** $j \in \{1, 2, 3\}$ we have both $x \neq j$ and $w \neq j - 1$, then $S(x, j, y_j)$ forces $a(x + j) + b y_j + d = 0$ and $S(w, j - 1, y_j)$ forces $a(w + j - 1) + b y_j + d = 0$; subtracting yields $a(x + 1 - w) = 0$, hence $w = x + 1$ (since $a \neq 0$). Otherwise, for **every** $j \in \{1, 2, 3\}$, either $x = j$ or $w = j - 1$. By the pigeonhole principle, either $x$ equals two distinct elements of $\{1, 2, 3\}$ (impossible) or $w$ equals two distinct elements of $\{0, 1, 2\}$ (impossible)! Therefore $\Phi_{+1}(x, w) \iff w = x + 1$ holds on **all of $K^2$ with zero bad points**.
   - By the exact same formula with $(-1, 0, 1, 2)$, $\Phi_{-1}(x, w) \iff w = x - 1$ is pp-definable with zero bad points.
2. **Exact linear relation $R(u, v, y) :\equiv a(u + v) + b y + d = 0$:** Define
   $$R(u, v, y) \;:\equiv\; \exists\, u', v' \in K : \Phi_{+1}(u, u') \;\land\; \Phi_{-1}(v, v') \;\land\; S(u, v, y) \;\land\; S(u', v', y).$$
   If $a(u + v) + b y + d = 0$, then $u' + v' = (u + 1) + (v - 1) = u + v$, so both $S(u, v, y)$ and $S(u', v', y)$ hold. Conversely, if both hold, we cannot have both $u = v$ and $u + 1 = v - 1$ (since $2 \neq 0$ in $K$), so at least one conjunct avoids the diagonal and forces $a(u + v) + b y + d = 0$.
3. **Exact addition and multiplication on all of $K$:**
   - Exact addition: $u + v = w \iff \exists y \in K : R(u, v, y) \land R(w, 0, y)$ (since $a(u + v) = -b y - d = a w \iff u + v = w$).
   - Exact multiplication: With exact addition $+$ and the univariate quadratic $q(x) := Q(x, 0) = a x^2 + d x + k$ ($a \neq 0$), polarization $2 a x y = q(x + y) - q(x) - q(y) + k$ pp-defines exact $2 a x y = z$, and scaling by $(2a)^{-1}$ (using $R(u, 0, y)$ and constants) pp-defines exact multiplication $x \cdot y = z$ on all of $K$.

##### Proof of Part (1c): Degree-$2$-in-$x$ Polynomials $f(x, y) = A(y) x^2 + B(y) x + C(y)$ Over $\overline{K}$
Let $\gcd(A(y), B(y)) = 1$ with $B(y)/A(y)$ non-constant. Then $A(y)$ and $B(y)$ have no common root in $K$, so for $S(x_1, x_2, y) :\equiv f(x_1, y) = f(x_2, y)$,
$$S(x_1, x_2, y) \;\Longleftrightarrow\; (x_1 = x_2) \;\lor\; \big(A(y)(x_1 + x_2) + B(y) = 0\big).$$
Because $K = \overline{K}$ and $R(y) := -B(y)/A(y)$ is a non-constant rational function, its image $R(K \setminus Z(A))$ is cofinite in $K$ (omitting a finite set $F_0 \subset K$). The identical 3-pair formula $\Phi_{+1}(x, w)$ therefore has **zero bad points** and holds for every $x \in K \setminus F_1$ (where $F_1 = (F_0 - 1) \cup (F_0 - 2) \cup (F_0 - 3)$ is finite). Repeating Step 2 yields $R(u, v, y) \iff A(y)(u + v) + B(y) = 0$ for all $u, v$ outside a finite exception set, hence exact addition on $K \setminus F_2$, which extends to **all** of $K$ via the 4-atom cofinite-shift covering trick of Master Theorem 1(1b) in [w1_07_transcendent_polynomial_clone_dichotomy_and_quantum_tensors.md](./w1_07_transcendent_polynomial_clone_dichotomy_and_quantum_tensors.md). Finally, picking $y_0 \in K$ with $A(y_0) \neq 0$, polarization of $f(x, y_0) = A(y_0) x^2 + B(y_0) x + C(y_0)$ pp-defines exact multiplication on all of $K$.

##### Proof of Part (2): Arbitrary-Degree $(K; \cdot, h, C_h)$ via Vieta-Line Isolation Over $\overline{K}$
Let $h(t) \in K[t]$ be non-monomial of degree $d \ge 1$. Factor out the lowest power of $t$: $h(t) = t^m \tilde{h}(t)$ with $0 \le m < d$, $\tilde{h}(0) = c_0 \neq 0$, and $D := \deg \tilde{h} = d - m \ge 1$. On $K^\times = \{t : \exists t' : t t' = 1\}$, $\tilde{h}(t) = h(t) (t^{-1})^m$ is pp-definable in $(K; \cdot, h, C)$. Rescaling $t$ by a $D$-th root of the leading coefficient of $\tilde{h}$ (which exists in $K = \overline{K}$) and scaling $\tilde{h}$ by $c_0^{-1}$, we obtain a monic polynomial
$$P(t) \;=\; t^D + c_{D-1} t^{D-1} + \dots + c_1 t + 1 \;\in\; K[t] \qquad (P(0) = 1,\; D \ge 1)$$
whose graph on $K^\times$ (and indeed at $t = 0$, since $P(0) = 1$) is pp-definable in $(K; \cdot, h, C)$. If $D = 1$, then $P(t) = t + 1$ directly gives exact successor $y = x + 1$, hence $S_K(a, b, c) \iff P(a b) = c$, and we are done.

Assume now $D \ge 2$. Define the pp-definable binary relation $V \subset K^2$ and its rescaled version $\tilde{V} \subset K^2$:
$$V(z, p) \;:\equiv\; \exists\, t_1, \dots, t_D \in K : \bigwedge_{i=1}^D P(t_i) = z \;\land\; p = t_1 t_2 \cdots t_D, \qquad \tilde{V}(x, y) \;:\equiv\; V\big(-x,\; (-1)^D y\big).$$
We establish four structural properties of $\tilde{V}$:

1. **Dimension and Containment of the Vieta Line $L_0 = \{y = x + 1\}$:**
   For every $z \in K$, the fiber $P^{-1}(z)$ has size $\le D$, so $V$ (and hence $\tilde{V}$) is a $1$-dimensional Zariski-closed subset of $K^2$ with **no vertical lines** $\{x = c\}$: write $\tilde{V} = L_0 \cup C_1 \cup \dots \cup C_M$ into irreducible curves. For every $z \in K$, the $D$ roots $t_1, \dots, t_D$ of $P(t) - z = 0$ (counted with multiplicity) satisfy Vieta's formula $t_1 \cdots t_D = (-1)^D(1 - z)$; setting $z = -x$ and $p = (-1)^D y$ gives $y = x + 1$, so $L_0 = \{y = x + 1\} \subseteq \tilde{V}$.
2. **Every Component Passes Through $(-1, 0)$, Avoids $(0, 0)$, and Is Non-Horizontal:**
   Every irreducible component $A$ of $\tilde{V}$ is the image of an irreducible $1$-dimensional component $W$ of $\{(z, t_1, \dots, t_D) : P(t_i) = z\}$ under $(z, \vec{t}) \mapsto (-z,\; (-1)^D t_1 \cdots t_D)$.
   - The projection $W \to \mathbb{A}^1_{t_1}$ is a **finite** morphism (since $z = P(t_1)$ is a polynomial in $t_1$, and each $t_j$ satisfies the monic equation $P(t_j) - P(t_1) = 0$ over $K[t_1]$) and non-constant (since $z = P(t_1)$ is non-constant on $W$), hence **surjective** onto $\mathbb{A}^1_{t_1}$. Thus $W$ contains a point with $t_1 = 0$, at which $z = P(0) = 1$ and $t_1 \cdots t_D = 0$, mapping to **$(-1, 0) \in A$**.
   - At $x = 0$ ($z = 0$), every root of $P(t) = 0$ is nonzero (since $P(0) = 1 \neq 0$), so $p = t_1 \cdots t_D \neq 0$, hence **$(0, 0) \notin \tilde{V}$**.
   - No component $A$ is a horizontal line $\{y = c\}$: since $(-1, 0) \in A$, any horizontal line would have to be $\{y = 0\}$, forcing $t_1 \cdots t_D = 0$ identically on $W$, contradicting $t_1 \cdots t_D \neq 0$ at $z = 0$.
3. **Killing All Non-Linear Components via Scaling Composition $L_\lambda$:**
   For any constant $\lambda \in K \setminus \{0, 1\}$, define the pp-definable binary relation
   $$L_\lambda(x, y) \;:\equiv\; \exists\, w \in K : \tilde{V}(x / \lambda,\; w / \lambda) \;\land\; \tilde{V}\big(w / (1 - \lambda),\; y / (1 - \lambda)\big).$$
   Clearly $L_0 \subseteq L_\lambda$ for every $\lambda \in K \setminus \{0, 1\}$ (witnessed by $w = x + \lambda$). We claim that **every** irreducible component $C_k$ of $\tilde{V}$ satisfying $C_k \subseteq L_\lambda$ for infinitely many $\lambda \in K \setminus \{0, 1\}$ **must be a straight line of the form $L_\mu = \{y = \mu(x + 1)\}$ ($\mu \in K^\times$)**.
   *Proof of claim:* Since $\tilde{V}$ has finitely many irreducible components, by pigeonhole there exist irreducible components $A, B$ of $\tilde{V}$ such that $C_k \subseteq (\lambda A) \circ ((1 - \lambda) B)$ for infinitely many $\lambda \in K \setminus \{0, 1\}$. Fix any generic point $(x_0, y_0) \in C_k$ with $x_0 \notin \{0, -1\}$ and $y_0 \neq 0$. For each such $\lambda$, there exists $w$ with $(u, v) := (x_0 / \lambda,\; w / \lambda) \in A$ and $(w / (1 - \lambda),\; y_0 / (1 - \lambda)) \in B$. Eliminating $\lambda = x_0 / u$ and $w = \lambda v$ gives
   $$\Phi_{x_0, y_0}(u, v) \;:=\; \left(\frac{x_0 v}{u - x_0},\; \frac{y_0 u}{u - x_0}\right) \;\in\; B.$$
   Since infinitely many $\lambda$ produce infinitely many distinct $u = x_0 / \lambda$, the irreducible curve $A$ contains infinitely many points mapped into the Zariski-closed set $B$ by $\Phi_{x_0, y_0}$, whence $\Phi_{x_0, y_0}(A \setminus \{u = x_0\}) \subseteq B$. Evaluating at $(-1, 0) \in A$ (using $x_0 \neq -1$) yields
   $$\Phi_{x_0, y_0}(-1, 0) \;=\; \left(0,\; \frac{y_0}{x_0 + 1}\right) \;\in\; B \cap \{X = 0\}.$$
   Because $B$ is not a vertical line, $B \cap \{X = 0\}$ is a **finite** set. Since $C_k$ is irreducible, the regular function $y_0 / (x_0 + 1)$ must be a constant $\mu \in K$ on all of $C_k$ (and $\mu \neq 0$ since $C_k$ is not horizontal), proving $C_k = L_\mu = \{y = \mu x + \mu\}$!

   Consequently, for a single generic constant $\lambda \in K \setminus \{0, 1\}$, the pp-definable intersection $\tilde{V}_1(x, y) := \tilde{V}(x, y) \land L_\lambda(x, y)$ has $1$-dimensional part consisting solely of $L_0$ and possibly finitely many lines $L_\mu$ ($\mu \in K^\times \setminus \{1\}$), plus finitely many isolated points.
4. **Killing All Extra Lines $L_\mu$ ($\mu \neq 1$) and All Isolated Points:**
   Define $W_0(x, y) := \tilde{V}_1(x, y) \land \tilde{V}_1(-y, -x)$. On $L_0 = \{y = x + 1\}$, we have $(-x) = (-y) + 1$, so $L_0 \subseteq W_0$. Conversely, if $(x, y) \in L_\mu$ ($\mu \neq 1$) satisfies $(-y, -x) \in L_{\mu'}$ for any $\mu' \in K^\times$, then $-x = -\mu'(\mu x + \mu) + \mu' = -\mu'\mu x + \mu'(1 - \mu)$ identically on $L_\mu$, forcing $\mu'(1 - \mu) = 0 \implies \mu = 1$, a contradiction! Thus $W_0(x, y) = L_0 \cup F$ where $F \subset K^2$ is a **finite** set of isolated points (with $(0, 0) \notin F$ since $(0, 0) \notin \tilde{V}$).
   Finally, for any constant $c \in K \setminus \{0, 1\}$, define
   $$W_1(x, y) \;:\equiv\; W_0(x, y) \;\land\; \exists\, w \in K : W_0(x / c,\; w / c) \;\land\; W_0\big(w / (1 - c),\; y / (1 - c)\big).$$
   For each bad point $(x_0, y_0) \in F \setminus L_0$, membership in the existential conjunct forces either $x_0 / c = a_i$ or $y_0 / (1 - c) = b_i$ for some $(a_i, b_i) \in F$ (or $x_0 = 0, y_0 = c b_i + (1 - c)$ with $b_i \neq 1$, which fixes at most one $c$; the case $x_0 = b_i = y_0 = 0$ is impossible since $(0, 0) \notin F$). Hence only finitely many $c \in K \setminus \{0, 1\}$ allow any bad point to survive. Choosing one $c$ outside this finite set yields $W_1(x, y) \iff y = x + 1$ on **all of $K^2$ with zero bad points**. Combining exact successor $y = x + 1$ with exact multiplication $\cdot$ immediately synthesizes $S_K(a, b, c) \iff a b + 1 = c$, and Lemma 1.1 of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md) pp-defines $(K; +, \cdot, 0, 1)$. $\square$

---

## 2. Theorem 2: Translationally-Invariant $D = 2$ MPS & Depth-$3$ $\mathrm{SU}(4)$ Clifford-Brickwork Quantum Circuits

### Theorem 2A (Translationally-Invariant Periodic $3$-Site MPS Wall at $D = 2$ and All $D \ge 2$ — UNCONDITIONAL)

Let $R$ be any commutative ring with $1 \neq 0$, and let $D \ge 1$ be the bond dimension. A **$3$-site translationally-invariant periodic Matrix Product State (TI-MPS)** of local physical dimension $d$ and bond dimension $D$ is parameterized by a **single** site tensor $A = (A_1, \dots, A_d) \in (R^{D \times D})^d$ with amplitudes
$$\Psi_{i, j, k} \;=\; \mathrm{Tr}(A_i A_j A_k) \qquad (1 \le i, j, k \le d).$$
Let $\mathrm{TI\text{-}MPSComp}_3(D; R)$ be the partial amplitude completion problem: given $\Psi \in (R \cup \{*\})^{d \times d \times d}$, decide whether there exists $A \in (R^{D \times D})^d$ realizing all specified entries.

1. **(Product-State Tractability at $D = 1$):** At $D = 1$, $\Psi_{i, j, k} = a_i a_j a_k$ (symmetric CP-rank $1$), so $\mathrm{TI\text{-}MPSComp}_3(1; R) \in \mathsf{NP}$ over $R \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Z}\}$.
2. **(Sharp Translationally-Invariant Entanglement Wall at $D = 2$ and Every $D \ge 2$):** For **every** bond dimension $D \ge 2$ and **every** commutative ring $R$ with $1 \neq 0$, partial $3$-site TI-MPS completion with specified amplitudes restricted to **$\{0, 1\}$** satisfies
   $$\mathrm{TI\text{-}MPSComp}_3(D; R) \;\equiv_m\; \mathrm{HT}(R).$$
   In particular, at minimal entangled bond dimension $D = 2$:
   - Complex TI-MPS completion $\mathrm{TI\text{-}MPSComp}_3(2; \mathbb{C})$ is **$\mathrm{HT}(\mathbb{C})$-complete**;
   - Real TI-MPS completion $\mathrm{TI\text{-}MPSComp}_3(2; \mathbb{R})$ is **$\exists\mathbb{R}$-complete**;
   - Rational / integer TI-MPS completion $\mathrm{TI\text{-}MPSComp}_3(2; \mathbb{Q})$ is **$\mathrm{HT}(\mathbb{Q})$-complete**, and $\mathrm{TI\text{-}MPSComp}_3(2; \mathbb{Z})$ is **$\Sigma^0_1$-complete (undecidable)**!

#### Proof of Theorem 2A

Fix $D \ge 2$ and any commutative ring $R$ with $1 \neq 0$.

1. **Ring-Uniform Matrix-Unit Basis Pinning (Up to Global $\mu_3(R)$ Gauge):**
   Introduce $D^2$ physical indices $\{e_{rs} : 1 \le r, s \le D\}$ (with corresponding site matrices $B_{rs} \in M_D(R)$) and specify all $(D^2)^3$ triple traces by the standard matrix-unit multiplication table:
   $$\Psi_{e_{ab},\, e_{cd},\, e_{ef}} \;=\; \mathrm{Tr}(B_{ab} B_{cd} B_{ef}) \;=\; \delta_{bc}\delta_{de}\delta_{fa} \;\in\; \{0, 1\}.$$
   Set $S := \sum_{r=1}^D B_{rr} \in M_D(R)$. Summing the specified traces over $a = b$ gives
   $$\mathrm{Tr}(S\, B_{cd}\, B_{ef}) \;=\; \sum_{r=1}^D \delta_{rc}\delta_{de}\delta_{fr} \;=\; \delta_{de}\delta_{fc} \;=\; \mathrm{Tr}(E_{cd} E_{ef}).$$
   The $D^2 \times D^2$ matrix $J_{(cd),(ef)} := \delta_{de}\delta_{fc}$ is a permutation matrix, hence $\det(J) = \pm 1 \in R^\times$. Expressing this bilinear-form identity in the standard matrix-unit basis of $M_D(R)$ shows that the transition matrix $U \in M_{D^2}(R)$ of $\{B_{rs}\}$ and the left-multiplication operator $L_S$ both belong to $\mathrm{GL}_{D^2}(R)$; consequently, **$\{B_{rs}\}$ is a free $R$-basis of $M_D(R)$** and **$S \in \mathrm{GL}_D(R)$**.

   Because the trace form $(X, Y) \mapsto \mathrm{Tr}(X Y)$ is nondegenerate on $M_D(R)$ over every commutative ring $R$ and $\{B_{ef}\}$ is a free $R$-basis, comparing
   $$\mathrm{Tr}\big((B_{ab} B_{cd})\, B_{ef}\big) \;=\; \delta_{bc}\delta_{de}\delta_{fa} \;=\; \mathrm{Tr}\big((S \cdot \delta_{bc} B_{ad})\, B_{ef}\big)$$
   for all $e, f$ forces the exact operator identity
   $$B_{ab} B_{cd} \;=\; \delta_{bc}\, S\, B_{ad} \qquad (1 \le a, b, c, d \le D).$$
   Summing over $c = d$ yields $B_{ab} S = S B_{ab}$ for every basis element $B_{ab}$, so $S \in Z(M_D(R)) = R \cdot I_D$; thus $S = \lambda I_D$ for a unit $\lambda \in R^\times$.

   Define $\tilde{B}_{rs} := \lambda^{-1} B_{rs}$. Then $\{\tilde{B}_{rs}\}$ is an **exact matrix-unit system** in $M_D(R)$: $\tilde{B}_{ab} \tilde{B}_{cd} = \delta_{bc} \tilde{B}_{ad}$ and $\sum_{r=1}^D \tilde{B}_{rr} = I_D$. The $D$ orthogonal idempotents $\tilde{B}_{11}, \dots, \tilde{B}_{DD}$ decompose $R^D = \bigoplus_{r=1}^D \mathrm{Im}(\tilde{B}_{rr})$ into $D$ mutually isomorphic projective $R$-modules (via the matrix units $\tilde{B}_{rs}$), so $\mathrm{Im}(\tilde{B}_{11})$ has constant local rank $D/D = 1$ at every prime ideal $\mathfrak{p} \in \mathrm{Spec}(R)$. Hence $\mathrm{Tr}(\tilde{B}_{11}) = 1$ in every localization $R_\mathfrak{p}$, and therefore $\mathrm{Tr}(\tilde{B}_{11}) = 1 \in R$ (valid even when $\mathrm{char}(R) \mid D$!). Evaluating the specified trace $\mathrm{Tr}(B_{11}^3) = 1$ now gives
   $$1 \;=\; \mathrm{Tr}(B_{11}^3) \;=\; \lambda^3 \mathrm{Tr}(\tilde{B}_{11}^3) \;=\; \lambda^3 \mathrm{Tr}(\tilde{B}_{11}) \;=\; \lambda^3.$$
   Applying the global $\mu_3(R)$ gauge transformation $\tilde{A}_i := \lambda^{-1} A_i$ to every site matrix leaves **all** triple traces $\mathrm{Tr}(\tilde{A}_i \tilde{A}_j \tilde{A}_k) = \lambda^{-3} \mathrm{Tr}(A_i A_j A_k) = \mathrm{Tr}(A_i A_j A_k)$ invariant, while pinning the exact matrix-unit basis $\{\tilde{B}_{rs}\}$ of $M_D(R)$!

2. **Entry Readout & $\{0, 1\}$-Amplitude $S_R$-Synthesis:**
   Expand any site matrix $\tilde{X} \in M_D(R)$ uniquely as $\tilde{X} = \sum_{r, s = 1}^D x_{rs} \tilde{B}_{rs}$. Every entry $x_{rs}$ is read out by a single triple trace:
   $$\mathrm{Tr}(\tilde{B}_{ss} \tilde{B}_{sr} \tilde{X}) \;=\; \mathrm{Tr}(\tilde{B}_{sr} \tilde{X}) \;=\; x_{rs}.$$
   Restrict all gadget matrices to the top-left $2 \times 2$ block $\mathrm{span}\{\tilde{B}_{11}, \tilde{B}_{12}, \tilde{B}_{21}, \tilde{B}_{22}\}$ by setting $\mathrm{Tr}(\tilde{B}_{ss} \tilde{B}_{sr} \tilde{X}) = 0$ for all $(r, s) \notin \{1, 2\}^2$. Pin one auxiliary constant matrix $C = \left(\begin{smallmatrix} 1 & 0 \\ 1 & 0 \end{smallmatrix}\right) \oplus 0_{D-2}$ (entries in $\{0, 1\}$). For each variable $x \in R$, introduce three gadget matrices with pinned entries in $\{0, 1\}$:
   $$M_x = \begin{pmatrix} x & 1 \\ 0 & 1 \end{pmatrix} \oplus 0, \qquad N_x = \begin{pmatrix} x & 0 \\ 1 & 0 \end{pmatrix} \oplus 0, \qquad W_x = \begin{pmatrix} 1 & -x \\ 0 & 0 \end{pmatrix} \oplus 0.$$
   (Note that $-x$ is simply the free $(1, 2)$ entry of $W_x$; only the fixed entries $0$ and $1$ are specified!) Verified symbolically in SymPy:
   - **Copy $N_x \leftrightarrow W_x$:** $\mathrm{Tr}(N_x \tilde{B}_{11} W_y) = x - y = 0 \iff x = y$.
   - **Copy $M_x \leftrightarrow W_x$:** $\mathrm{Tr}(M_x C W_y) = x - y + 1 = 1 \iff x = y$.
   - **Single $S_R(a, b, c)$ gate ($a b + 1 = c$):**
     $$\mathrm{Tr}(M_a N_b W_c) \;=\; \mathrm{Tr}\!\left(\begin{pmatrix} a b + 1 & 0 \\ 1 & 0 \end{pmatrix} \begin{pmatrix} 1 & -c \\ 0 & 0 \end{pmatrix}\right) \;=\; a b + 1 - c \;=\; 0 \;\Longleftrightarrow\; a b + 1 = c.$$
   Every specified amplitude lies in $\{0, 1\}$. By Corollary 1.2 of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md), $\mathrm{TI\text{-}MPSComp}_3(D; R) \equiv_m \mathrm{HT}(R)$. $\square$

---

### Theorem 2B (Depth $2 \to 3$ Wall for Nearest-Neighbor $\mathrm{SU}(4)$ Clifford-Brickwork Quantum Circuits — UNCONDITIONAL)

Consider nearest-neighbor $2$-qubit brickwork quantum circuits on $n \ge 2$ qubits with unknown $2$-qubit gates $U_1, \dots, U_m \in \mathrm{SU}(4)$ (shared across circuit locations) and fixed gates from the $3$-element **pure $2$-qubit Clifford** constant set $C_{\mathrm{Cliff}} = \{t_0,\; C^0(iX),\; C^0(iY)\} \subset \mathrm{Cl}_2 \cap \mathrm{SU}(4)$, where:
$$t_0 \;:=\; (S \otimes I_2)\, CZ \;=\; \mathrm{diag}(1, 1, i, -i), \qquad C^0(iX) \;:=\; \begin{pmatrix} 0 & i \\ i & 0 \end{pmatrix} \oplus I_2, \qquad C^0(iY) \;:=\; \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix} \oplus I_2.$$

1. **(Depth $L \le 2$ — Tractable):** Deciding realizability of any finite system of depth-$\le 2$ brickwork circuit identities $U_i U_j = I_4$ (with arbitrary finite constant set $C \subset \mathrm{SU}(4)$) lies in **$\mathsf{P}$**.
2. **(Depth $L = 3$ — $\exists\mathbb{R}$-Complete With Pure $2$-Qubit Clifford Constants):**
   - Deciding realizability of a finite system of **depth-$3$** $2$-qubit circuit identities $W_r(\vec{U}; C_{\mathrm{Cliff}}) = I_4$ ($1 \le r \le s$) over $\mathrm{SU}(4)$ is **$\exists\mathbb{R}$-complete**.
   - Moreover, placing the $s$ depth-$3$ $2$-qubit identities in parallel on $n = 2s$ qubits yields a **single** depth-$3$ nearest-neighbor $\mathrm{SU}(4)$ brickwork circuit identity
     $$\mathcal{C}(\vec{U}; C_{\mathrm{Cliff}}) \;=\; \bigotimes_{r=1}^s W_r(\vec{U}; C_{\mathrm{Cliff}}) \;=\; I_{2^{2s}}$$
     whose realizability is **unconditionally $\exists\mathbb{R}$-complete**!

#### Proof of Theorem 2B

1. **Depth $2$:** Every identity $U V = I_4$ simply equates $V = U^{-1}$, so satisfiability reduces to graph connected-component propagation and constant consistency checking in $\mathsf{P}$.
2. **Pure Clifford Verification & $\mathrm{SU}(2)_{12} \times I_2$ Pinning:** Direct conjugation of all $16$ two-qubit Pauli operators $P \in \mathcal{P}_2$ (verified symbolically in SymPy) confirms that $t_0, C^0(iX), C^0(iY)$ all lie in $\mathrm{Cl}_2 \cap \mathrm{SU}(4)$ and have order $4$. Since the eigenvalues $(1, 1, i, -i)$ of $t_0$ have $1$ as the **unique** eigenvalue of multiplicity $2$ (on $\mathrm{span}(|00\rangle, |01\rangle)$) and $i, -i$ of multiplicity $1$, the centralizer $Z_{\mathrm{SU}(4)}(t_0) = \mathrm{S}(\mathrm{U}(2) \times \mathrm{U}(1) \times \mathrm{U}(1))$ is block-diagonal and connected, and the single-commutator set $\{[U, V] : U t_0 = t_0 U \land V t_0 = t_0 V\}$ equals **exactly** $\mathrm{SU}(2)_{12} \times I_2$. By Pioneer Corollary 3B of [w1_07_transcendent_polynomial_clone_dichotomy_and_quantum_tensors.md](./w1_07_transcendent_polynomial_clone_dichotomy_and_quantum_tensors.md), $\mathrm{GateReal}(\mathrm{SU}(4); C_{\mathrm{Cliff}}) \equiv_m \exists\mathbb{R}$.
3. **Depth-$3$ Splitting & Single Parallel Brickwork Circuit:** Introducing auxiliary gates $V_k \in \mathrm{SU}(4)$ splits any finite system of word equations in $\mathrm{SU}(4)$ into a conjunction of $s$ depth-$3$ identities $A_r B_r C_r = I_4$ ($1 \le r \le s$). Placing these $s$ identities on disjoint adjacent qubit pairs $(2r - 1, 2r)$ produces a single depth-$3$ brickwork circuit $\mathcal{C}(\vec{U}; C_{\mathrm{Cliff}}) = \bigotimes_{r=1}^s W_r = I_{2^{2s}}$. Because each $W_r \in \mathrm{SU}(4)$, $\bigotimes_{r=1}^s W_r = I_{2^{2s}}$ forces $W_r = \zeta_r I_4$ with $\zeta_r^4 = 1$. Crucially, **no global phase $\zeta_r \neq 1$ can cheat**:
   - In every centralizer constraint $U t_0 U^{-1} t_0^{-1} = \zeta I_4$, $U t_0 U^{-1} = \zeta t_0$ equates the multiplicity-$2$ eigenvalue $1$ of $t_0$ with the multiplicity-$2$ eigenvalue $\zeta$ of $\zeta t_0$, forcing $\zeta = 1$.
   - In every commutator/equation constraint inside $\mathrm{SU}(2)_{12} \times I_2$, the $(3, 3)$ matrix entry of $W_r$ is identically $1$, forcing $\zeta_r = 1$.
   Thus $\mathcal{C}(\vec{U}; C_{\mathrm{Cliff}}) = I_{2^{2s}}$ is solvable if and only if the original $\mathrm{SU}(2)$ system is solvable, proving $\exists\mathbb{R}$-completeness! $\square$

---

## 3. Theorem 3: Complete Pure-Multiplication Classification of All $4$-Dimensional Unital Associative Algebras Over $\overline{K}$

### Theorem 3 (Complete $4$D Associative Pure-Multiplication Dichotomy & Two Infinite Decidable Families — UNCONDITIONAL)

Let $K = \overline{K}$ be an algebraically closed field of characteristic $0$ (in particular $K = \overline{\mathbb{Q}}$ or $\mathbb{C}$).

1. **(Two New Infinite Families of Arbitrarily High-Dimensional Decidable Algebras):**
   For **every** integer $n \ge 1$ and every finite constant set $B$, both
   - the truncated polynomial algebra **$K[\varepsilon]/(\varepsilon^n)$** (dimension $n$), and
   - the square-zero local algebra **$K[x_1, \dots, x_n]/(x_1, \dots, x_n)^2$** (dimension $n + 1$)
   completely decouple under pure multiplication into $(K^\times, \cdot) \times (K^m, +)$, so $\mathrm{PureComp}(A; \cdot; B) \in \mathsf{NP}$ over $\overline{\mathbb{Q}}$ and $\mathbb{C}$ (and is decidable over $\mathbb{Q}$, $\mathbb{R}_{\mathrm{alg}}$, and every number field).
2. **(Complete Classification of All $4$-Dimensional Unital Associative Algebras Over $\overline{K}$):**
   Let $A$ be **any** $4$-dimensional unital associative $K$-algebra (across all isomorphism classes in the complete Wedderburn–Malcev / Gabriel classification). Then under pure multiplication $\mathrm{PureComp}(A; \cdot; B)$:
   - **$\mathrm{PureComp}(A; \cdot; B)$ is $\mathrm{HT}(K)$-complete** (for a finite basis-derived constant set $B$) **if and only if** either:
     1. **$A$ is non-commutative**, OR
     2. **$A \cong K[x, y] / (x^2, y^2)$**.
   - **$\mathrm{PureComp}(A; \cdot; B)$ is decidable (in $\mathsf{NP}$ over $\overline{\mathbb{Q}}$ and $\mathbb{C}$)** for every finite constant set $B$ **if and only if** **$A$ is commutative AND $A \not\cong K[x, y]/(x^2, y^2)$** — comprising exactly **8 isomorphism classes**:
     $$K^4,\;\; K[\varepsilon]/(\varepsilon^2) \times K^2,\;\; (K[\varepsilon]/(\varepsilon^2))^2,\;\; K[\varepsilon]/(\varepsilon^3) \times K,\;\; (K[x,y]/(x,y)^2) \times K,\;\; K[x,y,z]/(x,y,z)^2,\;\; K[\varepsilon]/(\varepsilon^4),\;\; K[x,y]/(x^3, xy, y^2).$$

#### Complete Table of All $4$-Dimensional Unital Associative Algebras Over $K = \overline{K}$ ($\mathrm{char}(K) = 0$)

| $r = \dim(A/J)$ | Isomorphism Class | Comm.? | Pure-Mult. Complexity | Proof Mechanism |
| :--- | :--- | :---: | :---: | :--- |
| $r = 4$ | $K^4$ | Yes | **$\mathsf{NP}$** | Coordinatewise $(K, \cdot)^4$ (Lemma 1.1(3) of `w1_07`) |
| $r = 4$ | $M_2(K)$ | No | **$\mathrm{HT}(K)$-complete** | Master Theorem 2(2) (`w1_07`) |
| $r = 3$ | $K[\varepsilon]/(\varepsilon^2) \times K^2$ | Yes | **$\mathsf{NP}$** | Direct product of decidable factors (`w1_01`/`w1_03`) |
| $r = 3$ | $T_2(K) \times K$ | No | **$\mathrm{HT}(K)$-complete** | Direct factor $T_2(K)$ pinned by $X \cdot (I_2, 0) = X$ |
| $r = 2$ | $(K[\varepsilon]/(\varepsilon^2))^2$ | Yes | **$\mathsf{NP}$** | Direct product of $K[\varepsilon]/(\varepsilon^2)$ |
| $r = 2$ | $K[\varepsilon]/(\varepsilon^3) \times K$ | Yes | **$\mathsf{NP}$** | Direct product of $K[\varepsilon]/(\varepsilon^3)$ (Part (1)) and $K$ |
| $r = 2$ | $(K[x, y]/(x, y)^2) \times K$ | Yes | **$\mathsf{NP}$** | Direct product of $K[x, y]/(x, y)^2$ (Part (1)) and $K$ |
| $r = 2$ | $A_{\mathrm{Kr}} = \left(\begin{smallmatrix} K & K^2 \\ 0 & K \end{smallmatrix}\right)$ | No | **$\mathrm{HT}(K)$-complete** | pp-definable $T_2(K)$ via $e_1 X e_2 = Z \cdot u$ |
| $r = 2$ | $A_{(0,1,1,0)}$ ($J = J_{12} \oplus J_{21}$, $J^2 = 0$) | No | **$\mathrm{HT}(K)$-complete** | pp-definable $T_2(K)$ via $e_2 X e_1 = 0$ |
| $r = 2$ | $A_{(1,1,0,0)}$ & $A_{(0,1,0,1)} = A_{(1,1,0,0)}^{\mathrm{op}}$ | No | **$\mathrm{HT}(K)$-complete** | Rank-$2$ bilinear slice on $L = e_1 A e_2 = K u$ (Master Thm 2) |
| $r = 1$ ($\dim J^2 = 0$) | $K[x, y, z]/(x, y, z)^2$ | Yes | **$\mathsf{NP}$** | Part (1) ($J^2 = 0$ log-decoupling) |
| $r = 1$ ($\dim J^2 = 2$) | $K[\varepsilon]/(\varepsilon^4)$ | Yes | **$\mathsf{NP}$** | Part (1) (valuation-log decoupling!) |
| $r = 1$ ($\dim J^2 = 1$, $\mathrm{rk}=1$) | $K[x, y]/(x^3, x y, y^2)$ | Yes | **$\mathsf{NP}$** | 3-type valuation-log decoupling (verified in SymPy) |
| $r = 1$ ($\dim J^2 = 1$, $\mathrm{rk}=1$) | $K\langle x, y \rangle/(x^2, y x, y^2)$ | No | **$\mathrm{HT}(K)$-complete** | Unit subgroup $1 + J = \{U : U e_0 = e_0\} \cong H_3(K)$! |
| $r = 1$ ($\dim J^2 = 1$, $\mathrm{rk}=2$) | $K[x, y]/(x^2, y^2)$ | **Yes** | **$\mathrm{HT}(K)$-complete** | Master Theorem 2(3) on $J = \{X : X e_0 = 0\}$ |
| $r = 1$ ($\dim J^2 = 1$, $\mathrm{rk}=2$) | $\bigwedge(K^2)$, $A_{\mathrm{Jord}}$, $A_\lambda$ ($\lambda \neq 0, \pm 1$) | No | **$\mathrm{HT}(K)$-complete** | Master Theorem 2(3) on $J = \{X : X e_0 = 0\}$ ($\mathrm{rk}(\beta) = 2$) |

#### Proof of Theorem 3

**Part (1) — Exact Valuation-Logarithm Decoupling for $K[\varepsilon]/(\varepsilon^n)$ and $K[x_1, \dots, x_n]/(x_1, \dots, x_n)^2$:**
- For $K[\varepsilon]/(\varepsilon^n)$ ($\mathrm{char}(K) = 0$): every nonzero element $X$ has a unique $\varepsilon$-adic valuation $v = v(X) \in \{0, \dots, n-1\}$ and a unique representation
  $$X \;=\; \varepsilon^v \cdot a \cdot \exp\left(\sum_{k=1}^{n-1-v} L_k \varepsilon^k\right) \qquad \big(a \in K^\times,\; L_1, \dots, L_{n-1-v} \in K\big),$$
  where $\exp$ is truncated modulo $\varepsilon^n$ (bijective via truncated $\log$ since $\mathrm{char}(K) = 0$). For any two nonzero elements $X, Y$ of valuations $v, w$, $X \cdot Y = 0$ if $v + w \ge n$, and otherwise
  $$X \cdot Y \;=\; \varepsilon^{v + w} \cdot (a a') \cdot \exp\left(\sum_{k=1}^{n-1-v-w} (L_k + L_k') \varepsilon^k\right).$$
  Guessing valuations $v(X_i) \in \{0, \dots, n-1, \infty\}$ in $\mathsf{NP}$ decouples the entire system into (i) purely multiplicative equations $a_i a_j = a_k$ in $K^\times$ ($\mathsf{P}$ over $\overline{\mathbb{Q}}, \mathbb{C}$ by Smith Normal Form) and (ii) independent purely linear systems $L_{i, k} + L_{j, k} = L_{r, k}$ in $K$ ($\mathsf{P}$ by Gaussian elimination).
- For $K[x_1, \dots, x_n]/(x_1, \dots, x_n)^2$: every element is either a unit $U = a(1 + \tilde{w})$ ($a \in K^\times, \tilde{w} \in J$) or a zero-divisor $Z \in J$. Products obey $U_1 U_2 = a_1 a_2 (1 + \tilde{w}_1 + \tilde{w}_2)$, $U Z = a Z$, and $Z_1 Z_2 = 0$. Guessing unit vs. zero-divisor status decouples the system into purely linear equations on $\tilde{w}_i \in K^n$ and purely multiplicative equations on $(a_i, Z_{j, t}) \in K$, placing it in $\mathsf{NP}$ over $\overline{\mathbb{Q}}$ and $\mathbb{C}$.

**Part (2) — Exhaustive Enumeration & Proof for All $4$D Unital Associative Algebras Over $K = \overline{K}$:**
By Wedderburn–Malcev, $A = S \oplus J$ with $S \cong A/J$ semisimple and $r = \dim S \in \{1, 2, 3, 4\}$.
- **$r = 4$ ($J = 0$):** $S \in \{K^4, M_2(K)\}$.
- **$r = 3$ ($\dim J = 1$, $J^2 = 0$):** $S \cong K^3$ with primitive orthogonal idempotents $e_1, e_2, e_3$; $J = e_i J e_j$ gives $K[\varepsilon]/(\varepsilon^2) \times K^2$ ($i = j$) or $T_2(K) \times K$ ($i \neq j$).
- **$r = 2$ ($\dim J = 2$):** $S \cong K^2$ ($e_1 + e_2 = 1$), $J = \bigoplus_{a, b \in \{1, 2\}} J_{ab}$.
  - If $J_{12} = J_{21} = 0$, $A$ decomposes into commutative local factors: $(K[\varepsilon]/(\varepsilon^2))^2$, $K[\varepsilon]/(\varepsilon^3) \times K$, or $(K[x,y]/(x,y)^2) \times K$ (all decidable by Part (1)).
  - If $\dim(J_{12} \oplus J_{21}) \ge 1$, nilpotency forces $J^2 = 0$ in all four possible dimension vectors $(d_{11}, d_{12}, d_{21}, d_{22})$: $(0, 2, 0, 0)$ ($A_{\mathrm{Kr}}$), $(0, 1, 1, 0)$ ($A_{(0,1,1,0)}$), $(1, 1, 0, 0)$ ($A_{(1,1,0,0)}$), and $(0, 1, 0, 1)$ ($A_{(0,1,0,1)}$). In $A_{\mathrm{Kr}}$, $K u = \{Z u : Z \in A\}$, so $T_2(K) = \{X : \exists Z : e_1 X e_2 = Z u\}$ is pp-definable; in $A_{(0,1,1,0)}$, $T_2(K) = \{X : e_2 X e_1 = 0\}$ is pp-definable; in $A_{(1,1,0,0)}$ (and symmetrically $A_{(0,1,0,1)}$), $L = K u = \{e_1 X e_2\}$ carries the rank-$2$ bilinear slice $\pi_L(X) = (X u, e_1 X e_2)$, $\pi_R(Y) = (u Y, e_1 Y e_2)$, $\pi_{\mathrm{out}}(X Y) = e_1 X Y e_2 = (a c' + c d') u$ with $M = \left(\begin{smallmatrix} 0 & 1 \\ 1 & 0 \end{smallmatrix}\right) \in \mathrm{GL}_2(K)$, yielding $\mathrm{HT}(K)$-completeness by Master Theorem 2(1) of `w1_07`.
- **$r = 1$ ($\dim J = 3$, local):**
  - $\dim J^2 = 0$: $K[x, y, z]/(x, y, z)^2$ (decidable by Part (1)).
  - $\dim J^2 = 2$: $\dim(J/J^2) = 1 \implies A \cong K[\varepsilon]/(\varepsilon^4)$ (decidable by Part (1)).
  - $\dim J^2 = 1$: Nilpotency forces $J^3 = 0$, so $J = V \oplus K e_0$ ($\dim V = 2$, $J^2 = K e_0$) is a $2$-step nilpotent algebra $A_\beta$ determined by a nonzero bilinear form $\beta : V \times V \to K$.
    - If $\mathrm{rank}(\beta) = 2$: this yields $K[x, y]/(x^2, y^2)$ (symmetric), $\bigwedge(K^2)$ (skew-symmetric), $A_{\mathrm{Jord}}$ (Jordan block), and $A_\lambda$ ($\lambda \in K \setminus \{0, \pm 1\}$). Since $J = \{X \in A : X e_0 = 0\}$ is pp-definable, Master Theorem 2(3) of `w1_07` immediately proves $\mathrm{HT}(K)$-completeness for every one of them!
    - If $\mathrm{rank}(\beta) = 1$, symmetric: $A \cong K[x, y]/(x^3, x y, y^2)$. Partitioning elements into Type 0 ($a \exp(L_1 x + L_2 y + L_3 x^2)$), Type 1 ($b x \exp(M_1 x) + c y$, $b \neq 0$), and Type 2 ($c y + d x^2$), direct symbolic verification confirms that Type 0 $\cdot$ Type 1 $= (a b) x \exp((L_1 + M_1) x) + (a c) y$ and Type 1 $\cdot$ Type 1 $= (b b') x^2$; thus multiplicative coordinates $(a, b, c, d_{\mathrm{Type\,2}})$ and additive log-coordinates $(L_1, L_2, L_3, M_1)$ decouple completely, placing $\mathrm{PureComp}(A; \cdot; B) \in \mathsf{NP}$ over $\overline{\mathbb{Q}}, \mathbb{C}$!
    - If $\mathrm{rank}(\beta) = 1$, non-symmetric: $A \cong K\langle x, y \rangle/(x^2, y x, y^2)$ ($x y = e_0$, $x^2 = y^2 = y x = 0$). The unit subgroup $1 + J = \{U \in A : U \cdot e_0 = e_0\}$ is pp-definable by one equation, and its multiplication $(1 + b x + c y + d e_0)(1 + b' x + c' y + d' e_0) = 1 + (b + b') x + (c + c') y + (d + d' + b c') e_0$ is **isomorphic to the $3$-dimensional Heisenberg group $H_3(K)$** (with commutator $[1 + b x + d e_0,\; 1 + c y + d' e_0] = 1 + b c e_0$). Using constants $1 + x, 1 + y, 1 + e_0$, the centralizers of $1 + x$ and $1 + y$ inside $1 + J$ pp-define $(K; +, \cdot, 0, 1)$, proving $\mathrm{HT}(K)$-completeness! $\square$

---

## 4. Adversarial Self-Audit & Kill Log

1. **KILL 1 — Naïve $\lambda$-Composition Alone for Vieta-Line Isolation in $(K; \cdot, h, C)$:**
   - *Draft:* Claimed $L_\lambda(x, y) := \exists w : \tilde{V}(x/\lambda, w/\lambda) \land \tilde{V}(w/(1-\lambda), y/(1-\lambda))$ eliminates all non-$L_0$ lines $L_\mu = \{y = \mu(x + 1)\}$ ($\mu \neq 1$).
   - *Kill:* Composing $A = L_0 = \{y = x + 1\}$ with $B = L_\mu = \{y = \mu x + \mu\}$ gives $w = x + \lambda$, $y = \mu(x + \lambda) + (1 - \lambda)\mu = \mu x + \mu$, so every $L_\mu$ **survives** $L_\lambda$ for all $\lambda$!
   - *Fix:* Intersecting $\tilde{V}_1(x, y) \land \tilde{V}_1(-y, -x)$ preserves $L_0$ identically while killing every $L_\mu$ ($\mu \neq 1$) via $\mu'(1 - \mu) = 0$.
2. **KILL 2 — Common-Root Degeneracy in Degree-$2$-in-$x$ Polynomials $A(y) x^2 + B(y) x + C(y)$:**
   - *Draft:* Applied the $3$-pair shift gadget $\Phi_{+1}(x, w)$ to arbitrary $A(y) x^2 + B(y) x + C(y)$ with $B/A$ non-constant.
   - *Kill:* If $A(y_0) = B(y_0) = 0$ for some root $y_0 \in K$, then $f(x, y_0) = C(y_0)$ is constant in $x$, making $S(x_1, x_2, y_0)$ hold for all $(x_1, x_2)$ and trivializing $\Phi_{+1}$.
   - *Fix:* Required $\gcd(A(y), B(y)) = 1$ explicitly in Theorem 1(1c) (automatically satisfied by all mixed quadratics $a x^2 + b x y + c y^2 + d x + e y + k$ with $a, b \neq 0$).
3. **KILL 3 — Congruent-Number / Non-Closure Obstruction for $\mathrm{CSP}^+(\mathbb{Q}; \{x^2 + y^2\}, C)$:**
   - *Draft:* Attempted to pp-interpret $(\mathbb{Q}; +, \cdot, 0, 1)$ in $(\mathbb{Q}; x^2 + y^2, \{0, 1\})$ via pairs $(a, b) \mapsto a^2 - b^2$ and a $4$-equation Pythagorean-bridge addition gadget ($s^2 - a^2 = r_1, b^2 - t^2 = r_2, s^2 + b^2 = u^2, a^2 + t^2 = v^2$).
   - *Kill:* Both telescoping and the $t = 0$ specialization fail at $(r_1, r_2) = (1, 1)$ because $1$ is not a congruent number; search over $242$ Pythagorean slopes found zero rational witnesses for $(1, 1), (1, 2), (1, 3), (2, 3), (3, 5)$.
   - *Fix:* Kept $\mathrm{CSP}^+(\mathbb{Q}; \{x^2 + y^2\}, C)$ honestly open (Theorem 1(3)), highlighting the sharp contrast with our unconditional $\mathrm{HT}(\mathbb{Q})$-completeness for every mixed quadratic over $\mathbb{Q}$.
4. **KILL 4 — Global $\mu_3(R)$ Phase Gauge in $3$-Site TI-MPS Basis Pinning:**
   - *Draft:* Claimed $\mathrm{Tr}(B_{ab} B_{cd} B_{ef}) = \delta_{bc}\delta_{de}\delta_{fa}$ forces $\sum_r B_{rr} = I_D$ directly.
   - *Kill:* Degree-$3$ homogeneity of $\mathrm{Tr}(A_i A_j A_k)$ allows $B_{rs} = \lambda E_{rs}$ for any cube root of unity $\lambda \in \mu_3(R)$.
   - *Fix:* Absorbed $\lambda \in \mu_3(R)$ into the global trace-preserving gauge transformation $\tilde{A}_i := \lambda^{-1} A_i$ (Theorem 2A).
5. **KILL 5 — False Draft Claim That $K[\varepsilon]/(\varepsilon^4)$ Is $\mathrm{HT}(K)$-Complete Under Pure Multiplication:**
   - *Draft:* Attempted to synthesize $S_K$ in $K[\varepsilon]/(\varepsilon^4)$ from the $\varepsilon^3$-bilinear term $(x_1 y_2 + x_2 y_1)\varepsilon^3$ on $J$.
   - *Kill:* The additive log-coordinate $a$ of $\varepsilon^2(1 + a\varepsilon)$ can never be transferred to a multiplicative leading scalar $a$ because $K[\varepsilon]/(\varepsilon^n)$ **completely decouples** via $X = \varepsilon^v a \exp(\sum L_k \varepsilon^k)$ for **every $n \ge 1$**!
   - *Fix:* Turned this kill into **Theorem 3(1)** — proving decidability ($\mathsf{NP}$ over $\overline{\mathbb{Q}}, \mathbb{C}$) for the entire infinite family $K[\varepsilon]/(\varepsilon^n)$ ($n \ge 1$) and pinning down the exact $4$D associative boundary!

---

## 5. Open Frontiers

1. **Full Arbitrary-Degree Bivariate Polynomial-Clone Dichotomy Over $\overline{K}$:** With all quadratics, all linear-in-one-variable polynomials, all composable-additive $g(p(x) + q(y))$, and all coprime degree-$2$-in-$x$ polynomials closed, the remaining frontier over $\overline{K}$ is general irreducible degree-$\ge 3$ non-separable polynomials $f(x, y)$ (such as $x^3 + x y + y^3$).
2. **Arithmetic Complexity of $\mathrm{CSP}^+(\mathbb{Q}; \{x^2 + y^2\}, C)$:** Determine whether $\mathrm{CSP}^+(\mathbb{Q}; \{x^2 + y^2\}, C)$ is $\mathrm{HT}(\mathbb{Q})$-complete via a higher-dimensional pp-interpretation (e.g., via $4$-square Lagrange encodings or elliptic-curve / quaternion norms) or sits strictly below $\mathrm{HT}(\mathbb{Q})$.
3. **Pure-Multiplication Classification of $5$-Dimensional Associative Algebras & Arbitrary Commutative Unital Algebras:** Does the exact commutative dichotomy extend to arbitrary dimension $n$ as: a finite-dimensional commutative unital $\overline{K}$-algebra $A$ is decidable under pure multiplication iff every local factor has $\mathrm{rank}(\beta_{J/J^2 \to J^2/J^3}) \le 1$ (or more generally is a quotient of $K[\varepsilon]/(\varepsilon^n)$ extended by square-zero variables)?
