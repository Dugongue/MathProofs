# One-Variable Differential Sandwiches, $\Pi^0_2$-Hardness of Algebraic ODEs, and Single-Equation / Corank-1 Complex Analytic Universality

This document establishes two suites of unconditional decidability-frontier theorems:
1. **One-Variable Differential Hilbert's Tenth Problem ($\mathrm{H10}^{\mathrm{diff}}$):**
   - A **3-equation linear algebraic ODE** over $\mathbb{Z}[z]$ defines $\mathbb{Z}_{\ge 0}$ simultaneously in every holomorphic ring $\mathbb{Z}[z] \subseteq R \subseteq \mathcal{O}(U)$ (for any connected open $U \subseteq \mathbb{C}$ containing $0, 1$, including $\mathcal{O}(\mathbb{C})$) and every smooth ring $\mathbb{Z}[x] \subseteq R \subseteq C^\infty(I, \mathbb{C})$ (for any interval $I \subseteq \mathbb{R}$ containing $[0, 1]$), yielding a **1-Variable Differential Sandwich Theorem** ($\Sigma^0_1$-hardness for all such rings, contrasting with the decidability of plain $\mathrm{H10}$ for $C^\omega, C^\infty, C^0$ in one variable and the open status of plain $\mathrm{H10}(\mathcal{O}(\mathbb{C}); z)$).
   - An exact **regularity sharpness theorem** at finite $C^k$: in $C^k([0, 1], \mathbb{C})$ ($1 \le k < \infty$), the same 3-equation ODE defines precisely $\mathbb{Z}_{\ge 0} \cup \{\gamma \in \mathbb{C} : \operatorname{Re}(\gamma) > k\}$, whose intersection over all $k \ge 1$ is $\mathbb{Z}_{\ge 0}$.
   - A **Laurent / Meromorphic Differential Sandwich Theorem** defining $\mathbb{Z}$ across every $\mathbb{Z}[z, z^{-1}] \subseteq R \subseteq K((z))$ ($\operatorname{char} K = 0$), together with co-Diophantineness of $\mathbb{Z}_{\ge 0}$ in formal and convergent power series germs $K[[z]], \mathbb{C}\{z\}$.
   - A **12-equation first-order algebraic ODE gadget** defining $\pm \pi$ and $\pm \sin(\pi z)$ with no transcendental constants, proving a **$\Pi^0_2$-Hardness Sandwich** across $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C})$ (including $\mathcal{O}(\mathbb{C})$, $C^\omega(\mathbb{R})$, and $C^\infty(\mathbb{R})$) and a strict arithmetical-hierarchy separation from $\Sigma^0_1$-complete $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[z]; z)$.
2. **Single-Equation and Corank-1 Complex Analytic Sandwiches vs. Smooth Bump-Function Obstructions:**
   - Using the prime-valuation identity $a^2 - z_1 b^2 = 0 \iff a = b = 0$ in real-analytic rings, we resolve corank-$1$ matrix singularity, $1$-mode linear-control uncontrollability, and corank-$1$ two-term homology jumps as **$\Sigma^0_1$-hard** across **every** analytic ring $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C^\omega(\mathbb{C}^2, \mathbb{C})$ (including $\mathcal{O}(\mathbb{C}^2)$, finite-order/exponential-type entire functions, and $C^\omega(\mathbb{C}^2, \mathbb{C})$), as well as real-analytic convolution algebras $\mathbb{Q}[\mathbb{Z}^r] \subseteq R \subseteq C^\omega(\mathbb{T}^r, \mathbb{C})$ ($r \ge 4$).
   - Conversely, we prove a **Local Bump-Function No-Go Theorem**: every polynomial $Q(z, a_1, \dots, a_k) \in \mathbb{C}[z_1, \dots, z_n, a_1, \dots, a_k]$ ($k \ge 2$) with $Q(z, 0) \equiv 0$ admits a nonzero compactly supported smooth solution in $C^\infty_c(\mathbb{C}^n, \mathbb{C})^k$, establishing a sharp obstruction to black-box single-equation collapse in $C^\infty(\mathbb{C}^2, \mathbb{C})$ and $C(\mathbb{C}^2, \mathbb{C})$.
   - For a single equation in one unknown ($n = 1$), solvability coincides and is **decidable** across every ring $\mathbb{C}[z_1, \dots, z_m] \subseteq R \subseteq C(\mathbb{C}^m, \mathbb{C})$.

Status tags denote:
- **`[PROVED]`**: proved completely and self-containedly herein;
- **`[PROVED-MOD-CITED]`**: proved completely herein modulo explicitly named theorems (DPRM / Matiyasevich's theorem, Weierstrass's interpolation theorem, Lagrange's four-square theorem, and the Complex/Convolution Sandwich and Unimodular Determinantal Compiler theorems);
- **`[OPEN]`**: open problem.

---

## 1. The One-Variable Differential Sandwich Theorem and the Arithmetical Hierarchy of Algebraic ODEs

Let $(R, D)$ be a commutative differential ring with $1$ containing a distinguished element $z \in R$ with $D(z) = 1$ (we write $f' := D(f)$). Let $\mathrm{H10}^{\mathrm{diff}}(R; z)$ denote the decision problem: given a finite system of algebraic differential equations
$$P_1(z, \mathbf{u}, \mathbf{u}', \dots, \mathbf{u}^{(r)}) = \dots = P_m(z, \mathbf{u}, \mathbf{u}', \dots, \mathbf{u}^{(r)}) = 0, \qquad P_j \in \mathbb{Z}[z, \mathbf{u}, \mathbf{u}', \dots, \mathbf{u}^{(r)}],$$
decide whether there exists a tuple $\mathbf{u} \in R^n$ satisfying all equations in $R$. (All undecidability constructions below use **only first-order** algebraic ODEs, i.e. $r = 1$.)

### 1.1 The 3-Equation Differential Definition of $\mathbb{Z}_{\ge 0}$ and the 1-Variable Differential Sandwich

Consider the 3-equation first-order algebraic ODE system over $\mathbb{Z}[z]$ in unknowns $(c, u, v)$:
$$\mathcal{N}(c, u, v): \qquad c' = 0, \qquad z u' = c u, \qquad u - 1 = (z - 1) v. \tag{1.1}$$

**Lemma 1.1 (Differential Definition of $\mathbb{Z}_{\ge 0}$ in Holomorphic and Smooth Rings) `[PROVED]`.**
*Let $(R, D)$ be a differential ring satisfying either:*
- *(H) $\mathbb{Z}[z] \subseteq R \subseteq \mathcal{O}(U)$ for a connected open set $U \subseteq \mathbb{C}$ containing $0$ and $1$, with $D = \frac{d}{dz}$; or*
- *(S) $\mathbb{Z}[x] \subseteq R \subseteq C^\infty(I, \mathbb{C})$ for an interval $I \subseteq \mathbb{R}$ containing $[0, 1]$, with $z = x$ and $D = \frac{d}{dx}$.*

*Then for $c \in R$, there exist $u, v \in R$ satisfying $\mathcal{N}(c, u, v)$ if and only if $c$ is a constant function taking a value in $\mathbb{Z}_{\ge 0}$. Moreover, for every $n \in \mathbb{Z}_{\ge 0}$, the system $\mathcal{N}(n, u, v)$ is solved in $\mathbb{Z}[z]$ by $(u, v) = \bigl(z^n,\, \sum_{j=0}^{n-1} z^j\bigr)$ (with $v = 0$ when $n = 0$).*

*Proof.*
*Sufficiency.* For every $n \in \mathbb{Z}_{\ge 0}$, setting $c = n$, $u = z^n$, and $v = \sum_{j=0}^{n-1} z^j$ (empty sum $0$ for $n = 0$) gives $(c, u, v) \in \mathbb{Z}[z]^3 \subseteq R^3$ satisfying $c' = 0$, $z u' = n z^n = c u$, and $(z - 1) v = z^n - 1 = u - 1$.

*Necessity under (H).* Suppose $(c, u, v) \in \mathcal{O}(U)^3$ solves (1.1). Since $U$ is connected and $c' = 0$, $c \equiv \gamma$ for some constant $\gamma \in \mathbb{C}$. Evaluating $u - 1 = (z - 1) v$ at $1 \in U$ gives $u(1) = 1$, so $u \not\equiv 0$ on $U$. Expand $u(z) = \sum_{k=0}^\infty a_k z^k$ on an open disc $B(0, \rho) \subseteq U$. By the identity principle on connected $U$, not all $a_k$ vanish; let $n := \min\{k \in \mathbb{Z}_{\ge 0} : a_k \neq 0\}$. Comparing the $z^n$-coefficient of $z u'(z) = \gamma u(z)$ yields $n a_n = \gamma a_n$. Since $a_n \neq 0$, we obtain $\gamma = n \in \mathbb{Z}_{\ge 0}$. (In fact, comparing $z^k$ for $k > n$ forces $a_k = 0$, so $u(z) = z^n$ on all of $U$.)

*Necessity under (S).* Suppose $(c, u, v) \in C^\infty(I, \mathbb{C})^3$ solves (1.1). Since $[0, 1] \subseteq I$ is connected and $c' = 0$, $c \equiv \gamma \in \mathbb{C}$ on $[0, 1]$. Evaluating $u - 1 = (x - 1) v$ at $x = 1$ gives $u(1) = 1$. On $(0, 1]$, define the $C^\infty$ function $g(x) := x^{-\gamma} u(x) = \exp(-\gamma \ln x)\, u(x)$ (using the real logarithm $\ln x$). Differentiating gives
$$g'(x) = x^{-\gamma - 1}\bigl(x u'(x) - \gamma u(x)\bigr) = 0 \qquad \text{for all } x \in (0, 1],$$
so $g(x) \equiv g(1) = 1^{-\gamma} u(1) = 1$, i.e. $u(x) = x^\gamma$ on $(0, 1]$. Suppose for contradiction that $\gamma \notin \mathbb{Z}_{\ge 0}$, and put
$$k := \max\bigl(0,\, \lfloor \operatorname{Re}\gamma \rfloor + 1\bigr) \in \mathbb{Z}_{\ge 0}.$$
On $(0, 1]$, differentiating $k$ times yields
$$u^{(k)}(x) = C_k x^{\gamma - k}, \qquad C_k := \prod_{j=0}^{k-1} (\gamma - j)$$
(with empty product $C_0 = 1$). Because $\gamma \notin \mathbb{Z}_{\ge 0}$, every factor $\gamma - j$ is nonzero, so $C_k \neq 0$. Moreover, $\operatorname{Re}(\gamma - k) < 0$: if $\operatorname{Re}\gamma < 0$, then $k = 0$ and $\operatorname{Re}(\gamma - k) = \operatorname{Re}\gamma < 0$; if $\operatorname{Re}\gamma \ge 0$, then $k = \lfloor \operatorname{Re}\gamma \rfloor + 1 > \operatorname{Re}\gamma$. Consequently,
$$|u^{(k)}(x)| = |C_k|\, x^{\operatorname{Re}(\gamma) - k} \longrightarrow +\infty \qquad \text{as } x \to 0^+,$$
contradicting $u \in C^\infty([0, 1], \mathbb{C})$. Thus $\gamma \in \mathbb{Z}_{\ge 0}$. $\blacksquare$

**Theorem 1.2 (One-Variable Differential Sandwich Theorem) `[PROVED-MOD-CITED]`.**
*There is a computable map $G \mapsto D_G$ from finite systems of integer polynomial equations to finite systems of first-order algebraic ODEs with coefficients in $\mathbb{Z}[z]$ such that, for every differential ring $(R, D)$ satisfying either (H) or (S) of Lemma 1.1, $D_G$ is solvable in $R$ if and only if $G$ has an integer solution. When $G$ is solvable, $D_G$ has a polynomial solution in $\mathbb{Z}[z]$. In particular, $\mathrm{H10}^{\mathrm{diff}}(R; z)$ is undecidable and $\Sigma^0_1$-hard for:*
- *$\mathbb{Z}[z]$, $\mathbb{Q}[z]$, $\mathbb{C}[z]$;*
- *$\mathcal{O}(\mathbb{C})$, entire functions of finite order, of order $\le \rho$, and of exponential type;*
- *$\mathcal{O}(U)$ and $A^\infty(U) = \mathcal{O}(U) \cap C^\infty(\overline{U})$ for every connected open $U \subseteq \mathbb{C}$ containing $0$ and $1$;*
- *global Nash functions $\mathcal{N}(\mathbb{R})$, $C^\omega(\mathbb{R}, \mathbb{R})$, $C^\omega(\mathbb{R}, \mathbb{C})$, $C^\infty(\mathbb{R}, \mathbb{R})$, $C^\infty(\mathbb{R}, \mathbb{C})$, and $C^\infty([0, 1], \mathbb{C})$.*

*Proof.*
Given a finite system $G(m_1, \dots, m_s) = 0$ over $\mathbb{Z}$, introduce unknowns $(c_j^+, u_j^+, v_j^+, c_j^-, u_j^-, v_j^-)$ for $1 \le j \le s$, and let $D_G$ consist of $\mathcal{N}(c_j^+, u_j^+, v_j^+)$, $\mathcal{N}(c_j^-, u_j^-, v_j^-)$ ($1 \le j \le s$), together with $G(c_1^+ - c_1^-, \dots, c_s^+ - c_s^-) = 0$. By Lemma 1.1, a solution in $R$ forces $c_j^+, c_j^- \in \mathbb{Z}_{\ge 0}$, so $m_j := c_j^+ - c_j^- \in \mathbb{Z}$ solves $G$; conversely, any integer solution $m_j = a_j - b_j$ ($a_j, b_j \in \mathbb{Z}_{\ge 0}$) lifts to a solution of $D_G$ in $\mathbb{Z}[z]$. Undecidability and $\Sigma^0_1$-hardness follow from Matiyasevich's theorem. $\blacksquare$

**Corollary 1.3 (Arbitrary Open Domains) `[PROVED-MOD-CITED]`.**
*Let $I \subseteq \mathbb{R}$ be any nonempty open interval (or let $U \subseteq \mathbb{C}$ be any connected open set with $U \cap \mathbb{R} \neq \emptyset$). Then $\mathrm{H10}^{\mathrm{diff}}(R; z)$ is undecidable and $\Sigma^0_1$-hard for every differential ring $\mathbb{Z}[z] \subseteq R \subseteq C^\infty(I, \mathbb{C})$ (respectively $\mathbb{Z}[z] \subseteq R \subseteq \mathcal{O}(U)$). If $i = \sqrt{-1}$ is adjoined as a constant, the same holds for every nonempty connected open $U \subseteq \mathbb{C}$.*

*Proof.*
Choose distinct $a, b \in I \cap \mathbb{Q}$ (resp. $a, b \in U \cap \mathbb{Q}$, or $a, b \in U \cap \mathbb{Q}[i]$ when $i$ is named) and replace $z$ in (1.1) by the affine coordinate $w = (z - a)/(b - a)$, clearing denominators (noting $w' = (b - a)^{-1}$, so $w \frac{du}{dw} = c u$ becomes $(z - a) u' = c u$, and $u - 1 = (z - b) v$). Lemma 1.1 transfers verbatim. $\blacksquare$

*Remark (Contrast with plain $\mathrm{H10}$).* Without $D = \frac{d}{dz}$, $\mathrm{H10}(R; x)$ is decidable for $C^\omega(\mathbb{R})$, $C^\infty(\mathbb{R})$, and $\mathcal{N}(\mathbb{R})$ (by the Real Dimension Dichotomy, $\dim = 1$), and $\mathrm{H10}(\mathcal{O}(\mathbb{C}); z)$ is a longstanding open problem. Adding a single first-order differentiation operator collapses all of these rings simultaneously into a uniform undecidable sandwich.

---

### 1.2 Exact Sharpness of the $C^\infty$ Boundary at Finite Regularity $C^k$

**Proposition 1.4 (Exact Solution Locus of $\mathcal{N}$ in $C^k([0, 1], \mathbb{C})$) `[PROVED]`.**
*For every finite integer $k \ge 1$, the set of $c \in C^k([0, 1], \mathbb{C})$ for which there exist $u, v \in C^k([0, 1], \mathbb{C})$ satisfying $\mathcal{N}(c, u, v)$ (system (1.1)) is precisely the set of constant functions with values in*
$$S_k := \mathbb{Z}_{\ge 0} \;\cup\; \{ \gamma \in \mathbb{C} : \operatorname{Re}(\gamma) > k \}.$$
*In $C^k([0, 1], \mathbb{R})$, the corresponding set of values is precisely $\mathbb{Z}_{\ge 0} \cup (k, \infty)$. In particular, $\bigcap_{k=1}^\infty S_k = \mathbb{Z}_{\ge 0}$.*

*Proof.*
As in Lemma 1.1, any solution $(c, u, v) \in C^k([0, 1], \mathbb{C})^3$ has $c \equiv \gamma \in \mathbb{C}$ and $u(x) = x^\gamma$ on $(0, 1]$.
- If $\gamma \in \mathbb{Z}_{\ge 0}$, then $(u, v) = (x^\gamma, \sum_{j=0}^{\gamma - 1} x^j) \in \mathbb{Z}[x]^2 \subset C^k([0, 1], \mathbb{C})^2$.
- If $\operatorname{Re}(\gamma) > k$, then for every $0 \le m \le k$, $u^{(m)}(x) = C_m x^{\gamma - m}$ on $(0, 1]$ satisfies $\operatorname{Re}(\gamma - m) > 0$, hence $\lim_{x \to 0^+} u^{(m)}(x) = 0$. By induction on $m$ using the mean value theorem, $u$ extends to $C^k([0, 1], \mathbb{C})$ with $u^{(m)}(0) = 0$ for all $0 \le m \le k$. For $v(x) = (u(x) - 1)/(x - 1)$: on $[0, 3/4]$, $x - 1 \le -1/4$ is smooth and nonvanishing so $v \in C^k([0, 3/4], \mathbb{C})$; on $[1/2, 1]$, $u(x) = x^\gamma$ is $C^\infty$, so $v(x) = \int_0^1 \gamma (1 + t(x - 1))^{\gamma - 1}\, dt$ is $C^\infty$ on $[1/2, 1]$. Hence $v \in C^k([0, 1], \mathbb{C})$.
- If $\gamma \notin \mathbb{Z}_{\ge 0}$ and $\operatorname{Re}(\gamma) < k$, then $m := \max(0, \lfloor \operatorname{Re}\gamma \rfloor + 1)$ satisfies $m \le k$, $C_m \neq 0$, and $\operatorname{Re}(\gamma - m) < 0$, so $|u^{(m)}(x)| = |C_m| x^{\operatorname{Re}(\gamma) - m} \to +\infty$ as $x \to 0^+$, contradicting $u \in C^k([0, 1], \mathbb{C})$.
- If $\gamma \notin \mathbb{Z}_{\ge 0}$ and $\operatorname{Re}(\gamma) = k$, then $\gamma = k + i \beta$ with $\beta \in \mathbb{R} \setminus \{0\}$, so $C_k \neq 0$ and $u^{(k)}(x) = C_k e^{i \beta \ln x}$ has no limit as $x \to 0^+$, contradicting $u \in C^k([0, 1], \mathbb{C})$. $\blacksquare$

---

### 1.3 Laurent / Meromorphic Differential Sandwich and Local Power Series Germs

In the formal power series ring $K[[z]]$ and the convergent germ ring $\mathbb{C}\{z\}$, the element $z - 1$ is a unit, so system (1.1) admits the trivial solution $u = 0$, $v = (1 - z)^{-1}$ for every constant $c$. Passing to the fraction field (or allowing poles at $0$) restores an exact sandwich over arbitrary fields of characteristic $0$, while in $K[[z]]$ and $\mathbb{C}\{z\}$ the complement of $\mathbb{Z}_{\ge 0}$ is positively definable.

**Theorem 1.5 (Laurent / Meromorphic Differential Sandwich and Germ Co-Diophantineness) `[PROVED-MOD-CITED]`.**
1. *(Laurent / Meromorphic Sandwich)* *Let $K$ be any field of characteristic $0$. In every differential ring $R$ with $\mathbb{Z}[z, z^{-1}] \subseteq R \subseteq K((z))$ (with $D = \frac{d}{dz}$)—including $\mathbb{Z}[z, z^{-1}]$, $\mathbb{Q}(z)$, $\mathbb{C}(z)$, $\mathcal{M}(\mathbb{C})$, $\mathcal{M}(U)$ for any connected open $U \ni 0$, $\mathbb{C}(\{z\})$, and $K((z))$—the 3-equation first-order ODE system*
   $$\mathcal{Z}(c, u, w): \qquad c' = 0, \qquad z u' = c u, \qquad u w = 1 \tag{1.2}$$
   *has a solution $(u, w) \in R^2$ if and only if $c \in \mathbb{Z}$ (with witness $(u, w) = (z^n, z^{-n}) \in \mathbb{Z}[z, z^{-1}]^2$ when $c = n \in \mathbb{Z}$). Consequently, $\mathrm{H10}^{\mathrm{diff}}(R; z)$ is undecidable and $\Sigma^0_1$-hard for every such $R$, via a single $R$-independent computable family.*
2. *(Co-Diophantineness of $\mathbb{Z}_{\ge 0}$ in Power Series Germs)* *For every field $K$ of characteristic $0$, in the differential ring $K[[z]]$ (and in $\mathbb{C}\{z\}$ when $K = \mathbb{C}$), the 2-equation first-order ODE system*
   $$c' = 0, \qquad (1 - z)(z u' - c u) = 1 \tag{1.3}$$
   *is solvable if and only if $c \in K \setminus \mathbb{Z}_{\ge 0}$. Consequently, $\mathbb{Z}_{\ge 0}$ is $\neg\exists$-definable (co-Diophantine) in $(K[[z]], D; z)$ and in $(\mathbb{C}\{z\}, D; z)$, and the $\exists\forall$-theory of both differential rings is undecidable.*

*Proof.*
(1) For $n \in \mathbb{Z}$, $(c, u, w) = (n, z^n, z^{-n}) \in \mathbb{Z}[z, z^{-1}]^3$ solves (1.2). Conversely, if $(c, u, w) \in K((z))^3$ solves (1.2), then $\operatorname{char}(K) = 0$ and $c' = 0$ imply $c \in K$. Since $u w = 1$, $u \neq 0$, so $u = \sum_{k=n}^\infty a_k z^k$ for some $n \in \mathbb{Z}$ with $a_n \in K^\times$. Comparing the $z^n$-coefficient of $z u' = c u$ gives $n a_n = c a_n$, hence $c = n \in \mathbb{Z}$. Substituting (1.2) for each integer unknown of a Diophantine system $G$ yields $\Sigma^0_1$-hardness by Matiyasevich's theorem.

(2) In $K[[z]]$, $c' = 0 \iff c \in K$, and $1 - z$ is a unit with inverse $\sum_{k=0}^\infty z^k$. Thus (1.3) is equivalent to $z u' - c u = \sum_{k=0}^\infty z^k$. Writing $u = \sum_{k=0}^\infty a_k z^k$, comparing coefficients of $z^k$ ($k \ge 0$) gives
$$(k - c) a_k = 1 \qquad \text{for all } k \in \mathbb{Z}_{\ge 0}.$$
If $c \in \mathbb{Z}_{\ge 0}$, the $k = c$ equation reads $0 = 1$, impossible. If $c \in K \setminus \mathbb{Z}_{\ge 0}$, then $a_k = (k - c)^{-1} \in K$ yields the unique solution $u(z) = \sum_{k=0}^\infty \frac{z^k}{k - c} \in K[[z]]$. When $K = \mathbb{C}$, $|k - c|^{-1/k} \to 1$, so $u$ has radius of convergence $1$ and lies in $\mathbb{C}\{z\}$. Thus $\mathbb{Z}_{\ge 0} = \{c \in K : \neg \exists u\, (1 - z)(z u' - c u) = 1\}$ is $\forall$-definable, and replacing each integer unknown in DPRM yields undecidability of the $\exists\forall$-theory. $\blacksquare$

---

### 1.4 Defining $\pm \pi$ and $\pm \sin(\pi z)$ via Algebraic ODEs: $\Pi^0_2$-Hardness Sandwich and Strict Separation from $\mathbb{C}[z]$

Let $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) := \{f \in \mathcal{O}(\mathbb{C}) : f(\mathbb{R}) \subseteq \mathbb{R}\}$ be the differential ring of entire functions that are real-valued on $\mathbb{R}$, viewed as a subring of $C^\infty(\mathbb{R}, \mathbb{C})$ via restriction to $\mathbb{R}$.

**Lemma 1.6 (Constant-Free ODE Definition of $\pm \pi$ and $\pm \sin(\pi z)$) `[PROVED]`.**
*Consider the 12-equation first-order algebraic ODE system $\mathcal{S}(\omega, \tilde{\omega}, c, s, C, S, w_0, w_1, w_2, u_0, u_1, h)$ over $\mathbb{Z}[z]$:*
$$\begin{aligned}
&\omega' = 0, \qquad \omega \tilde{\omega} = 1, \\
&c' = -\omega s, \qquad s' = \omega c, \qquad c - 1 = z w_0, \qquad s = z w_1, \qquad s = (z - 1) w_2, \\
&C' = -2\omega z S, \qquad S' = 2\omega z C, \qquad C - 1 = z u_0, \qquad S = z u_1, \qquad S = s h.
\end{aligned} \tag{1.4}$$
*For every differential ring $R$ with $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C})$ (including $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$, $\mathcal{O}(\mathbb{C})$, $C^\omega(\mathbb{R}, \mathbb{R})$, $C^\omega(\mathbb{R}, \mathbb{C})$, $C^\infty(\mathbb{R}, \mathbb{R})$, and $C^\infty(\mathbb{R}, \mathbb{C})$):*
1. *Every solution of (1.4) in $R$ satisfies $\omega \equiv \pm \pi$ and $s(x) = \pm \sin(\pi x)$.*
2. *System (1.4) has a solution in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$ with $\omega = \pi$ and $s(z) = \sin(\pi z)$.*

*Proof.*
(1) Let a solution in $C^\infty(\mathbb{R}, \mathbb{C})$ be given. Since $\omega' = 0$ and $\omega \tilde{\omega} = 1$, $\omega \in \mathbb{C}^\times$ is a nonzero constant. Set $p := c + i s$ and $q := c - i s$. Then $p' = c' + i s' = i \omega p$ and $q' = -i \omega q$, with initial values $p(0) = c(0) + i s(0) = 1$ and $q(0) = 1$ (from $c - 1 = x w_0$ and $s = x w_1$). Hence $(p e^{-i \omega x})' = 0$ and $(q e^{i \omega x})' = 0$ on $\mathbb{R}$, giving $p(x) = e^{i \omega x}$, $q(x) = e^{-i \omega x}$, and therefore $c(x) = \cos(\omega x)$, $s(x) = \sin(\omega x)$. Evaluating $s = (x - 1) w_2$ at $x = 1$ gives $\sin(\omega) = 0$, so $\omega = \pi k$ for some $k \in \mathbb{Z} \setminus \{0\}$.

Similarly, setting $P := C + i S$ and $Q := C - i S$ gives $P' = 2 i \omega x P$ and $Q' = -2 i \omega x Q$ with $P(0) = Q(0) = 1$, whence $P(x) = e^{i \omega x^2}$, $Q(x) = e^{-i \omega x^2}$, and $S(x) = \sin(\omega x^2) = \sin(\pi k x^2)$. Evaluating $S = s h$ at $x = 1/k \in \mathbb{R}$ (where $s(1/k) = \sin(\pi) = 0$) yields
$$0 = S(1/k) = \sin(\pi / k),$$
forcing $1/k \in \mathbb{Z}$, hence $k = \pm 1$, $\omega = \pm \pi$, and $s(x) = \pm \sin(\pi x)$.

(2) Set $\omega = \pi$, $\tilde{\omega} = \pi^{-1}$, $c(z) = \cos(\pi z)$, $s(z) = \sin(\pi z)$, $C(z) = \cos(\pi z^2)$, $S(z) = \sin(\pi z^2)$, all of which lie in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$. The zeros of $s(z) = \sin(\pi z)$ in $\mathbb{C}$ are precisely $\mathbb{Z}$ and are all simple ($s'(n) = \pi (-1)^n \neq 0$). Since $c(0) = C(0) = 1$, $s(0) = s(1) = S(0) = 0$, and $S(n) = \sin(\pi n^2) = 0$ for all $n \in \mathbb{Z}$, the quotients $w_0, w_1, w_2, u_0, u_1$, and $h(z) = \sin(\pi z^2)/\sin(\pi z)$ have only removable singularities and belong to $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$. $\blacksquare$

**Theorem 1.7 ($\Pi^0_2$-Hardness Sandwich for Entire and Smooth Differential Rings, and Strict Separation from $\mathbb{C}[z]$) `[PROVED-MOD-CITED]`.**
1. *There is a computable map from $\mathbb{N}$ to finite systems $\mathcal{E}_e$ of first-order algebraic ODEs over $\mathbb{Z}[z]$ such that, for every differential ring $R$ with*
   $$\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C})$$
   *(including $\mathcal{O}(\mathbb{C})$, $C^\omega(\mathbb{R}, \mathbb{R})$, $C^\omega(\mathbb{R}, \mathbb{C})$, $C^\infty(\mathbb{R}, \mathbb{R})$, and $C^\infty(\mathbb{R}, \mathbb{C})$), $\mathcal{E}_e$ is solvable in $R$ if and only if $e \in \mathrm{Tot}$ (a fixed $\Pi^0_2$-complete set). Consequently, $\mathrm{H10}^{\mathrm{diff}}(R; z)$ is **$\Pi^0_2$-hard** for every such $R$, while $\mathrm{H10}^{\mathrm{diff}}(\mathcal{O}(\mathbb{C}); z) \in \Sigma^1_1$.*
2. *By contrast, $\mathrm{H10}^{\mathrm{diff}}(\mathbb{Z}[z]; z)$, $\mathrm{H10}^{\mathrm{diff}}(\mathbb{Q}[z]; z)$, and $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[z]; z)$ are all **$\Sigma^0_1$-complete**. In particular, $\mathrm{H10}^{\mathrm{diff}}(\mathcal{O}(\mathbb{C}); z)$ is strictly harder than $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[z]; z)$.*

*Proof.*
(1) By Matiyasevich's theorem, there is a polynomial $P \in \mathbb{Z}[e, n, y_1, \dots, y_r]$ such that the $\Pi^0_2$-complete set $\mathrm{Tot}$ satisfies
$$e \in \mathrm{Tot} \iff \forall n \in \mathbb{Z}_{\ge 0},\; \exists y_1, \dots, y_r \in \mathbb{Z},\; P(e, n, y_1, \dots, y_r) = 0.$$
By Lagrange's four-square theorem, an integer $n \in \mathbb{Z}$ satisfies $n < 0$ iff $-n - 1 \in \mathbb{Z}_{\ge 0}$ iff there exist $\alpha_1, \dots, \alpha_4 \in \mathbb{Z}$ with $n + 1 + \sum_{l=1}^4 \alpha_l^2 = 0$. Therefore, setting $Q(e, n, y_1, \dots, y_r, \alpha_1, \dots, \alpha_4) := (n + 1 + \alpha_1^2 + \alpha_2^2 + \alpha_3^2 + \alpha_4^2)\, P(e, n, y_1, \dots, y_r)$ and $m := r + 4$, we have
$$e \in \mathrm{Tot} \iff \forall n \in \mathbb{Z},\; \exists (y_1, \dots, y_m) \in \mathbb{Z}^m,\; Q(e, n, y_1, \dots, y_m) = 0. \tag{1.5}$$

Define the finite first-order ODE system $\mathcal{E}_e$ over $\mathbb{Z}[z]$ as the union of:
- the $\pm \pi$ / $\pm \sin(\pi z)$ gadget $\mathcal{S}$ of (1.4);
- for each $j = 1, \dots, m$: unknowns $f_j, a_j, b_j, \tilde{f}_j, C_j, S_j, p_j, q_j, r_j$ (plus auxiliary unknowns for $\mathcal{N}$) subject to the $\mathbb{Z}_{\ge 0}$-gadgets $\mathcal{N}(a_j, \dots)$ and $\mathcal{N}(b_j, \dots)$ of (1.1), the anchoring equation $f_j - (a_j - b_j) = z \tilde{f}_j$, and
  $$C_j' = -\omega f_j' S_j, \qquad S_j' = \omega f_j' C_j, \qquad C_j - 1 = z p_j, \qquad S_j = z q_j, \qquad S_j = s r_j;$$
- the divisibility equation $Q(e, z, f_1, \dots, f_m) = s H$.

*Soundness.* Suppose $\mathcal{E}_e$ has a solution in $C^\infty(\mathbb{R}, \mathbb{C})$. By Lemma 1.6(1), $\omega = \pm \pi$ and $s(x) = \pm \sin(\pi x)$. By Lemma 1.1, $a_j, b_j \in \mathbb{Z}_{\ge 0}$, so $f_j(0) = a_j - b_j \in \mathbb{Z}$. For each $j$, $U_j := C_j + i S_j$ and $V_j := C_j - i S_j$ satisfy $U_j' = i \omega f_j' U_j$, $V_j' = -i \omega f_j' V_j$, and $U_j(0) = V_j(0) = 1$, hence $U_j(x) = e^{i \omega (f_j(x) - f_j(0))}$, $V_j(x) = e^{-i \omega (f_j(x) - f_j(0))}$, and
$$S_j(x) = \sin\bigl(\omega (f_j(x) - f_j(0))\bigr).$$
For every $n \in \mathbb{Z}$, $s(n) = 0$, so $S_j(n) = s(n) r_j(n) = 0$, which forces $\pm \pi (f_j(n) - f_j(0)) \in \pi \mathbb{Z}$, hence $f_j(n) \in f_j(0) + \mathbb{Z} = \mathbb{Z}$. Evaluating $Q(e, x, f_1(x), \dots, f_m(x)) = s(x) H(x)$ at $x = n \in \mathbb{Z}$ gives $Q(e, n, f_1(n), \dots, f_m(n)) = 0$ for all $n \in \mathbb{Z}$. By (1.5), $e \in \mathrm{Tot}$.

*Completeness.* Conversely, suppose $e \in \mathrm{Tot}$. By (1.5), for each $n \in \mathbb{Z}$ choose $(y_1^{(n)}, \dots, y_m^{(n)}) \in \mathbb{Z}^m$ with $Q(e, n, y_1^{(n)}, \dots, y_m^{(n)}) = 0$. By Weierstrass's interpolation theorem, for each $j = 1, \dots, m$ there exists $F_j \in \mathcal{O}(\mathbb{C})$ with $F_j(n) = y_j^{(n)}$ for all $n \in \mathbb{Z}$. Replacing $F_j(z)$ by $f_j(z) := \frac{1}{2}\bigl(F_j(z) + \overline{F_j(\bar{z})}\bigr)$ yields $f_j \in \mathcal{O}_{\mathbb{R}}(\mathbb{C})$ with $f_j(n) = y_j^{(n)} \in \mathbb{Z}$ for all $n \in \mathbb{Z}$. Take the solution of $\mathcal{S}$ in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$ from Lemma 1.6(2) ($\omega = \pi$, $s(z) = \sin(\pi z)$), choose $a_j, b_j \in \mathbb{Z}_{\ge 0}$ with $a_j - b_j = f_j(0) \in \mathbb{Z}$ (solving $\mathcal{N}$ in $\mathbb{Z}[z]$), and set $C_j(z) = \cos(\pi(f_j(z) - f_j(0)))$, $S_j(z) = \sin(\pi(f_j(z) - f_j(0)))$. Since $S_j(n) = 0$ and $Q(e, n, f_1(n), \dots, f_m(n)) = 0$ at every simple zero $n \in \mathbb{Z}$ of $\sin(\pi z)$, the quotients $r_j(z) = S_j(z)/\sin(\pi z)$ and $H(z) = Q(e, z, f_1(z), \dots, f_m(z))/\sin(\pi z)$ extend to $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$. Thus $\mathcal{E}_e$ is solvable in $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R$.

For the $\Sigma^1_1$ upper bound on $\mathrm{H10}^{\mathrm{diff}}(\mathcal{O}(\mathbb{C}); z)$: an entire function is encoded by its sequence of Taylor coefficients $(a_n)_{n \ge 0} \in \mathbb{C}^{\mathbb{N}}$ subject to the arithmetical condition $\forall M \in \mathbb{N}\; \exists N \in \mathbb{N}\; \forall n \ge N\; (|a_n| < M^{-n})$, and each algebraic ODE is a countable conjunction of polynomial equations in the Taylor coefficients, hence arithmetical.

(2) $\Sigma^0_1$-hardness for $\mathbb{Z}[z], \mathbb{Q}[z], \mathbb{C}[z]$ is Theorem 1.2. For $\Sigma^0_1$-membership: a finite ODE system over $\mathbb{Z}[z]$ has a solution in $\mathbb{C}[z]$ iff for some degree bound $D \in \mathbb{Z}_{\ge 0}$, the unknown coefficients $(c_{j, d})_{0 \le d \le D}$ of $u_j(z) = \sum_{d=0}^D c_{j, d} z^d$ satisfy the resulting finite polynomial system over $\mathbb{Z}$ in $\mathbb{C}$. For each $D$, solvability over $\mathbb{C}$ is decidable by Hilbert's Nullstellensatz (via Gröbner bases); enumerating $D = 0, 1, 2, \dots$ puts $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[z]; z)$ in $\Sigma^0_1$ (and for $\mathbb{Z}[z], \mathbb{Q}[z]$ one enumerates tuples of polynomials directly). $\blacksquare$

### 1.5 Open Problems

**Open Problem 1.8 `[OPEN]`.**
*What is the exact complexity of $\mathrm{H10}^{\mathrm{diff}}(\mathcal{O}(\mathbb{C}); z)$ between $\Pi^0_2$-hard and $\Sigma^1_1$? In particular, is $\mathrm{H10}^{\mathrm{diff}}(\mathcal{O}(\mathbb{C}); z)$ $\Sigma^1_1$-complete (despite the locality of algebraic ODEs, which lack an explicit shift operator $f(z + 1)$)?*

**Open Problem 1.9 `[OPEN]`.**
*Are the purely existential problems $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]; z)$ and $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}\{z\}; z)$ decidable or undecidable? (Theorem 1.5(2) shows their $\exists\forall$-theories are undecidable, while Theorem 1.5(1) shows $\mathrm{H10}^{\mathrm{diff}}$ of their fraction fields $\mathbb{C}((z))$ and $\mathbb{C}(\{z\})$ is $\Sigma^0_1$-hard.)*

---

## 2. Single-Equation and Corank-1 Complex Analytic Sandwiches vs. Smooth Bump-Function Obstructions

Over real function rings $R \subseteq C(X, \mathbb{R})$, a finite system $P_1 = \dots = P_k = 0$ collapses to the single equation $\sum_{j=1}^k P_j^2 = 0$. Over complex function rings $R \subseteq C(\mathbb{C}^2, \mathbb{C})$, sums of squares fail because $i \in R$. We now show that over **all real-analytic and holomorphic rings** $R \subseteq C^\omega(\mathbb{C}^2, \mathbb{C})$, a single variable $z_1$ provides a universal single-equation collapse, resolving corank-$1$ matrix singularity, $1$-mode uncontrollability, and corank-$1$ homology jumps—whereas over **$C^\infty(\mathbb{C}^2, \mathbb{C})$ and $C(\mathbb{C}^2, \mathbb{C})$**, a sharp local bump-function obstruction forbids every polynomial collapse.

### 2.1 Prime-Valuation Single-Equation Collapse over Complex Analytic Rings

**Lemma 2.1 (Single-Equation Collapse over Complex Real-Analytic Rings) `[PROVED]`.**
*Let $D \subseteq \mathbb{C}^m$ ($m \ge 1$) be a connected open set intersecting the hyperplane $\{z_1 = 0\}$, and let $R$ be any ring with $\mathbb{Z}[z_1] \subseteq R \subseteq C^\omega(D, \mathbb{C})$. Define polynomials $Q_k(z_1; a_1, \dots, a_k) \in \mathbb{Z}[z_1, a_1, \dots, a_k]$ recursively by a balanced binary tree:*
- *$Q_1(z_1; a_1) := a_1$,*
- *$Q_2(z_1; a_1, a_2) := a_1^2 - z_1 a_2^2$,*
- *for $k \ge 3$ with $r = \lfloor k/2 \rfloor$, $Q_k(z_1; a_1, \dots, a_k) := Q_2\bigl(z_1;\, Q_r(z_1; a_1, \dots, a_r),\, Q_{k-r}(z_1; a_{r+1}, \dots, a_k)\bigr)$.*

*Then for all $a_1, \dots, a_k \in R$,*
$$Q_k(z_1; a_1, \dots, a_k) = 0 \text{ in } R \quad \Longleftrightarrow \quad a_1 = a_2 = \dots = a_k = 0 \text{ in } R.$$

*Proof.*
By induction on $k$, it suffices to prove the case $k = 2$: $a_1^2 - z_1 a_2^2 = 0$ in $R \iff a_1 = a_2 = 0$ in $R$. The ($\Leftarrow$) direction is trivial. For ($\Rightarrow$), pick $p = (0, p_2, \dots, p_m) \in D \cap \{z_1 = 0\}$. Writing $z_j - p_j = x_j + i y_j$ in real coordinates $(x_1, y_1, \dots, x_m, y_m)$ centered at $p$, the Taylor expansion homomorphism
$$T_p: C^\omega(D, \mathbb{C}) \longrightarrow \mathbb{C}[[x_1, y_1, \dots, x_m, y_m]]$$
is injective by the identity principle for real-analytic functions on the connected open set $D$. Applying $T_p$ yields $T_p(a_1)^2 = (x_1 + i y_1)\, T_p(a_2)^2$ in the formal power series ring $\mathbb{C}[[x_1, y_1, \dots, x_m, y_m]]$, which is a unique factorization domain. Since $x_1 + i y_1$ is a nonzero homogeneous linear form, it is a prime element of $\mathbb{C}[[x_1, y_1, \dots, x_m, y_m]]$. Let $v$ denote the $(x_1 + i y_1)$-adic valuation. If $T_p(a_1)$ or $T_p(a_2)$ were nonzero, both would be nonzero and would satisfy $2 v(T_p(a_1)) = 1 + 2 v(T_p(a_2))$, contradicting parity. Hence $T_p(a_1) = T_p(a_2) = 0$, and by injectivity of $T_p$, $a_1 = a_2 = 0$ in $R$. $\blacksquare$

### 2.2 Single-Equation and Corank-1 Complex Analytic Sandwich

**Theorem 2.2 (Single-Equation and Corank-1 Complex Analytic Sandwich) `[PROVED-MOD-CITED]`.**
*There is a computable map sending each integer Diophantine system $G$ to a single polynomial $F_G(z_1, z_2, u) \in \mathbb{Z}[z_1, z_2, u]$ and an affine-linear matrix pencil $M_G(z_1, z_2, u) \in M_N(\mathbb{Z}[z_1, z_2, u]_{\le 1})$ with $\det M_G = F_G$ such that, for **every** ring $R$ with*
$$\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C^\omega(\mathbb{C}^2, \mathbb{C})$$
*(including $\mathbb{Q}[z_1, z_2]$, $\mathbb{C}[z_1, z_2]$, $\mathcal{O}(\mathbb{C}^2)$, entire functions of finite order, of order $\le \rho$, and of exponential type, and $C^\omega(\mathbb{C}^2, \mathbb{C})$), the following are equivalent:*
1. *$G$ has an integer solution;*
2. *there exists $u \in R^n$ such that $F_G(z_1, z_2, u) = 0$ in $R$;*
3. *there exists $u \in R^n$ such that $\det M_G(z_1, z_2, u) = 0$ in $R$ (corank-$1$ matrix singularity);*
4. *there exists $u \in R^n$ such that the linear control system $(A = 0,\, B = M_G(z, u))$ is uncontrollable at every $z \in \mathbb{C}^2$ ($1$-mode uncontrollability);*
5. *there exists $u \in R^n$ such that the two-term free chain complex $0 \to R^N \xrightarrow{M_G(z, u)} R^N \to 0$ has $H_0 \cong R$ (corank-$1$ homology jump).*

*Moreover, when $G$ is solvable, $u$ can be chosen in $\mathbb{Q}[z_1, z_2]^n$. Hence single-equation $\mathrm{H10}$, corank-$1$ matrix singularity, $1$-mode uncontrollability, and corank-$1$ homology jumps are all undecidable and $\Sigma^0_1$-hard for every such $R$.*

*Proof.*
By the Complex Sandwich Theorem, there is a computable map sending $G$ to a finite system $S_G = \{P_1(z_1, z_2, u) = \dots = P_k(z_1, z_2, u) = 0\}$ over $\mathbb{Z}[z_1, z_2]$ solvable in every $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C(\mathbb{C}^2, \mathbb{C})$ iff $G$ has an integer solution (with witness in $\mathbb{Q}[z_1, z_2]^n$ when solvable). Put $F_G(z_1, z_2, u) := Q_k(z_1; P_1(z_1, z_2, u), \dots, P_k(z_1, z_2, u)) \in \mathbb{Z}[z_1, z_2, u]$ as in Lemma 2.1. By Lemma 2.1, for every $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C^\omega(\mathbb{C}^2, \mathbb{C})$ and every $u \in R^n$, $F_G(z_1, z_2, u) = 0$ in $R$ iff $P_1(z_1, z_2, u) = \dots = P_k(z_1, z_2, u) = 0$ in $R$. This proves (1)$\iff$(2).

Represent $F_G$ by an algebraic branching program (e.g. as a sum of monomial paths) and apply the Unimodular Determinantal Compiler to obtain an affine-linear pencil $M_G(z_1, z_2, u) \in M_N(\mathbb{Z}[z_1, z_2, u]_{\le 1})$ and unimodular $Q_1, Q_2 \in \mathrm{SL}_N(\mathbb{Z}[z_1, z_2, u])$ with $Q_1 M_G Q_2 = \operatorname{diag}(I_{N-1}, F_G)$. Then $\det M_G(z, u) = F_G(z, u)$ and $\operatorname{coker}_R M_G(z, u) \cong R / (F_G(z, u))$. Since $R \subseteq C^\omega(\mathbb{C}^2, \mathbb{C})$, $F_G(z, u) = 0$ in $R$ iff $\det M_G(z, u(z)) = 0$ for all $z \in \mathbb{C}^2$ iff $\operatorname{rank}_{\mathbb{C}} M_G(z, u(z)) < N$ for all $z \in \mathbb{C}^2$ iff $\mathrm{Ann}_R(\operatorname{coker}_R M_G(z, u)) = (F_G(z, u)) = (0)$ iff $\operatorname{coker}_R M_G(z, u) \cong R$. Thus (2)$\iff$(3)$\iff$(4)$\iff$(5). $\blacksquare$

**Corollary 2.3 (Local Domains and Real-Analytic Convolution Algebras) `[PROVED-MOD-CITED]`.**
1. *For every connected open $D \subseteq \mathbb{C}^m$ ($m \ge 2$) intersecting $\{z_1 = 0\}$ (e.g. any polydisc or ball centered at $0$) and every ring $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C^\omega(D, \mathbb{C})$ (including $\mathcal{O}(D)$ and $H^\infty(D)$), single-equation $\mathrm{H10}$, corank-$1$ matrix singularity, $1$-mode uncontrollability, and corank-$1$ homology jumps are undecidable and $\Sigma^0_1$-hard.*
2. *For every free abelian group $G = \mathbb{Z}^r$ ($r \ge 4$) with basis elements $a_1, a_2, a_3, a_4$ and constants $g_1 = \delta_{a_1} + 2\delta_{a_2}$, $g_2 = \delta_{a_3} + 2\delta_{a_4}$, single-equation $\mathrm{H10}$ and corank-$1$ matrix singularity / uncontrollability / homology jump are undecidable and $\Sigma^0_1$-hard for every convolution ring $\mathbb{Q}[G] \subseteq R \subseteq C^\omega(\mathbb{T}^r, \mathbb{C})$ (where $C^\omega(\mathbb{T}^r, \mathbb{C}) \subset \ell^1(G)$ consists of Fourier series with exponentially decaying coefficients).*

*Proof.*
(1) Combine the localized Complex Sandwich Theorem on $D$ with Lemma 2.1 and the proof of Theorem 2.2.
(2) Under the Fourier transform, $\mathbb{Q}[G] \subseteq R \subseteq C^\omega(\mathbb{T}^r, \mathbb{C})$ on the connected real-analytic manifold $\mathbb{T}^r$. At the identity character $\theta = 0 \in \mathbb{T}^r$, the constant $g_1 - 3 = e^{i\theta_1} + 2 e^{i\theta_2} - 3 = i(\theta_1 + 2\theta_2) + O(|\theta|^2)$ has nonzero homogeneous linear part $i(\theta_1 + 2\theta_2)$, hence is a prime element of the UFD $\mathbb{C}[[\theta_1, \dots, \theta_r]]$. Replacing $z_1$ by $g_1 - 3$ in Lemma 2.1 collapses the Convolution Sandwich system to a single equation over every $\mathbb{Q}[G] \subseteq R \subseteq C^\omega(\mathbb{T}^r, \mathbb{C})$, and the Unimodular Determinantal Compiler yields corank-$1$ undecidability. $\blacksquare$

---

### 2.3 Local Bump-Function No-Go Theorem for $C^\infty(\mathbb{C}^m, \mathbb{C})$ and $C(\mathbb{C}^m, \mathbb{C})$

The upper bound $R \subseteq C^\omega(\mathbb{C}^2, \mathbb{C})$ in Lemma 2.1 and Theorem 2.2 is sharp for any black-box single-equation collapse:

**Theorem 2.4 (No-Go for Single-Equation Collapse in $C^\infty$ and $C^0$ Complex Rings) `[PROVED]`.**
*Let $m \ge 1$ and $k \ge 2$, and let $Q(z_1, \dots, z_m, a_1, \dots, a_k) \in \mathbb{C}[z_1, \dots, z_m, a_1, \dots, a_k]$ be **any** polynomial satisfying $Q(z, 0, \dots, 0) \equiv 0$. Then there exists a nonzero compactly supported smooth tuple $(a_1, \dots, a_k) \in C^\infty_c(\mathbb{C}^m, \mathbb{C})^k \setminus \{0\}$ such that*
$$Q\bigl(z,\, a_1(z), \dots, a_k(z)\bigr) \equiv 0 \qquad \text{on } \mathbb{C}^m.$$
*In particular, no polynomial $Q(z, a_1, \dots, a_k)$ can enforce $a_1 = \dots = a_k = 0$ in $C^r(\mathbb{C}^m, \mathbb{C})$ for any $0 \le r \le \infty$.*

*Proof.*
Setting $a_3 = \dots = a_k = 0$ reduces immediately to the case $k = 2$, with $Q(z, a, b) \in \mathbb{C}[z_1, \dots, z_m, a, b]$ satisfying $Q(z, 0, 0) \equiv 0$. If $Q \equiv 0$, any nonzero $(a, b) \in C^\infty_c(\mathbb{C}^m, \mathbb{C})^2$ works. Assume $Q \not\equiv 0$, and let $P \in \mathbb{C}[z, a, b]$ be an irreducible factor of $Q$ with $P(z, 0, 0) \equiv 0$. Since $P(z, 0, 0) \equiv 0$ and $P \not\equiv 0$, $P$ has positive degree in $(a, b)$. If $P$ is independent of $a$ (resp. $b$), then setting $b \equiv 0$ (resp. $a \equiv 0$) and choosing any nonzero $a \in C^\infty_c(\mathbb{C}^m, \mathbb{C})$ (resp. $b$) solves $P = 0$.

Otherwise, write $P(z, a, b) = \sum_{d \ge d_0} P_d(z, a, b)$ where $P_d$ is homogeneous of degree $d$ in $(a, b)$ and $P_{d_0} \not\equiv 0$ ($d_0 \ge 1$). Applying an invertible $\mathbb{C}$-linear change of variables $(a, b) \mapsto (a, b + \lambda a)$ (or swapping $a, b$), we may assume $P_{d_0}(z, 1, 0) \not\equiv 0$, so $P(z, a, 0) \not\equiv 0$ and $\deg_a P \ge 1$.

Over the algebraically closed field $\overline{\mathbb{C}(z)}$, the polynomial $P(z, a, b) \in \overline{\mathbb{C}(z)}[a, b]$ satisfies $P(z, 0, 0) = 0$ and $P(z, a, 0) \not\equiv 0$. By the Newton–Puiseux theorem, there exist an integer $q \ge 1$ and a formal series $a(t) = \sum_{j=1}^\infty c_j t^j \in \overline{\mathbb{C}(z)}[[t]]$ such that $P(z, a(t), t^q) = 0$. Because $P$ is irreducible over $\mathbb{C}(z)$ of characteristic $0$, $P$ and $\partial_a P$ are coprime in $\mathbb{C}(z)[a, b]$, so their $a$-resultant $\operatorname{Res}_a(P, \partial_a P) \in \mathbb{C}(z)[b]$ is nonzero; hence $P(z, a, t^q)$ has no repeated roots in $\overline{\mathbb{C}(z)((t))}$, and therefore
$$\frac{\partial P}{\partial a}\bigl(z, a(t), t^q\bigr) = \alpha t^r + O(t^{r+1})$$
for some $r \in \mathbb{Z}_{\ge 0}$ and nonzero $\alpha \in \overline{\mathbb{C}(z)}^\times$.

Put $a_0(t) := \sum_{j=1}^{r+1} c_j t^j$, so $a(t) - a_0(t) = O(t^{r+2})$. Expanding $P(z, a_0(t) + t^{r+1} \tilde{w}, t^q)$ in powers of $\tilde{w}$:
- $P(z, a_0(t), t^q) = P(z, a(t) - (a(t) - a_0(t)), t^q) = O(t^r \cdot t^{r+2}) + O(t^{2r+4}) = O(t^{2r+2})$;
- $\frac{\partial P}{\partial a}(z, a_0(t), t^q)\, t^{r+1} \tilde{w} = \alpha t^{2r+1} \tilde{w} + O(t^{2r+2}) \tilde{w}$;
- for every $l \ge 2$, $\frac{1}{l!} \frac{\partial^l P}{\partial a^l}(z, a_0(t), t^q)\, t^{l(r+1)} \tilde{w}^l = O(t^{2r+2}) \tilde{w}^l$.

Dividing by $t^{2r+1}$ yields a polynomial $\widetilde{P}(z, \tilde{w}, t) \in L[t, \tilde{w}]$ over the finite algebraic extension $L := \mathbb{C}(z)(c_1, \dots, c_{r+1}, \alpha)$ of $\mathbb{C}(z)$ satisfying
$$\widetilde{P}(z, 0, 0) = 0, \qquad \frac{\partial \widetilde{P}}{\partial \tilde{w}}(z, 0, 0) = \alpha \neq 0.$$
Choose $z^{(0)} \in \mathbb{C}^m$ outside the finite branch and polar locus of $c_1, \dots, c_{r+1}, \alpha$ over $\mathbb{C}^m$ with $\alpha(z^{(0)}) \neq 0$. On a small ball $B(z^{(0)}, \varepsilon) \subset \mathbb{C}^m$, the branches $c_1(z), \dots, c_{r+1}(z), \alpha(z)$ are holomorphic. By the holomorphic implicit function theorem applied to $\widetilde{P}(z, \tilde{w}, t) = 0$ at $(z^{(0)}, 0, 0)$, there exists $\delta > 0$ and a holomorphic function $\tilde{w}(z, t)$ on $B(z^{(0)}, \varepsilon) \times \{|t| < \delta\}$ with $\tilde{w}(z, 0) \equiv 0$ and $\widetilde{P}(z, \tilde{w}(z, t), t) \equiv 0$. Setting
$$a(z, t) := \sum_{j=1}^{r+1} c_j(z) t^j + t^{r+1} \tilde{w}(z, t), \qquad b(z, t) := t^q$$
gives holomorphic functions on $B(z^{(0)}, \varepsilon) \times \{|t| < \delta\}$ with $a(z, 0) = b(z, 0) = 0$ and $P(z, a(z, t), b(z, t)) \equiv 0$. Pick any nonzero bump function $\tau \in C^\infty_c(B(z^{(0)}, \varepsilon), \mathbb{C})$ with $\|\tau\|_\infty < \delta$, and define $(a(z), b(z)) := (a(z, \tau(z)), b(z, \tau(z)))$ on $B(z^{(0)}, \varepsilon)$ and $(0, 0)$ outside. Then $(a, b) \in C^\infty_c(\mathbb{C}^m, \mathbb{C})^2 \setminus \{0\}$ (since $b(z) = \tau(z)^q \not\equiv 0$) and $Q(z, a(z), b(z)) \equiv 0$ on $\mathbb{C}^m$. $\blacksquare$

---

### 2.4 Decidability of Univariate Single-Equation $\mathrm{H10}$ over $C(\mathbb{C}^m, \mathbb{C})$

**Proposition 2.5 (Decidability of Univariate Single-Equation $\mathrm{H10}$ on $\mathbb{C}^m$) `[PROVED]`.**
*Let $m \ge 1$ and let $F(z_1, \dots, z_m, u) \in \overline{\mathbb{Q}}[z_1, \dots, z_m, u]$ be a single polynomial in one unknown $u$. For every ring $R$ with $\mathbb{C}[z_1, \dots, z_m] \subseteq R \subseteq C(\mathbb{C}^m, \mathbb{C})$, the equation $F(z, u) = 0$ has a solution $u \in R$ if and only if either $F \equiv 0$ or $F$ has a factor of the form $u - p(z)$ with $p \in \overline{\mathbb{Q}}[z_1, \dots, z_m]$. Consequently, univariate single-equation $\mathrm{H10}$ is **decidable** for every such $R$.*

*Proof.*
If $F \equiv 0$, $u = 0$ works. Assume $F \not\equiv 0$. Replacing $F$ by its squarefree part and dividing out its content in $\overline{\mathbb{Q}}[z]$ preserves the set of solutions in $C(\mathbb{C}^m, \mathbb{C})$ (by continuity on the dense complement of the zero locus of the content). Thus we may assume $F(z, u) = \sum_{j=0}^d a_j(z) u^j$ is primitive and squarefree in $u$, with $d \ge 1$, $a_d \not\equiv 0$, and $u$-discriminant $\Delta(z) \not\equiv 0$.

Let $u \in C(\mathbb{C}^m, \mathbb{C})$ satisfy $F(z, u(z)) \equiv 0$. On the dense open set $\Omega := \mathbb{C}^m \setminus \{a_d \Delta = 0\}$, the roots of $F(z, \cdot) = 0$ are simple and locally holomorphic by the holomorphic implicit function theorem, so $u|_\Omega$ is holomorphic. Because $u$ is continuous on $\mathbb{C}^m$, it is locally bounded near the complex hypersurface $\{a_d \Delta = 0\}$; by Riemann's removable singularity theorem, $u$ extends to an entire function $u \in \mathcal{O}(\mathbb{C}^m)$.

For all $z \in \mathbb{C}^m$, $w(z) := a_d(z) u(z) \in \mathcal{O}(\mathbb{C}^m)$ is a root of the monic polynomial $a_d(z)^{d-1} F(z, w / a_d(z)) = w^d + \sum_{j=0}^{d-1} b_j(z) w^j$ ($b_j \in \mathbb{C}[z]$). By Cauchy's root bound, $|w(z)| \le 1 + \max_j |b_j(z)| \le C (1 + |z|)^M$ on $\mathbb{C}^m$, so $w \in \mathbb{C}[z_1, \dots, z_m]$ by Liouville's theorem / Cauchy's estimates. Hence $u = w / a_d \in \mathbb{C}(z_1, \dots, z_m) \cap \mathcal{O}(\mathbb{C}^m) = \mathbb{C}[z_1, \dots, z_m]$ (any irreducible factor of the reduced denominator would produce a pole along its smooth locus). Thus $u - p(z)$ divides $F(z, u)$ in $\mathbb{C}[z, u]$ for $p = u \in \mathbb{C}[z]$; since $F \in \overline{\mathbb{Q}}[z, u]$ and $\overline{\mathbb{Q}}$ is algebraically closed, absolute factorization over $\overline{\mathbb{Q}}[z, u]$ effectively decides whether such a linear factor exists. $\blacksquare$

### 2.5 Open Problem

**Open Problem 2.6 `[OPEN]`.**
*Is multivariate single-equation $\mathrm{H10}$ ($\exists u \in R^n,\, F(z_1, z_2, u) = 0$, $n \ge 2$)—equivalently, corank-$1$ matrix singularity ($\exists u \in R^n,\, \det M(z_1, z_2, u) = 0$)—undecidable or decidable for $R = C^\infty(\mathbb{C}^2, \mathbb{C})$ and $R = C(\mathbb{C}^2, \mathbb{C})$? (Theorem 2.2 proves $\Sigma^0_1$-hardness up to $C^\omega(\mathbb{C}^2, \mathbb{C})$, while Theorem 2.4 proves that any reduction to $C^\infty$ or $C^0$ must bypass polynomial system-collapse and encode topological obstructions directly into a single hypersurface.)*

---

## 3. Audited Edge Cases and Boundary Summary

1. **Characteristic $p > 0$ in differential sandwiches:** In $\mathbb{F}_p((z))$ or $\mathbb{F}_p[z]$, $c' = 0$ defines the $p$-th power subring $\mathbb{F}_p((z^p))$ rather than the constant field $\mathbb{F}_p$, and $z (z^n)' = n z^n$ only determines $n \bmod p$. Characteristic $0$ is therefore essential in Lemma 1.1 and Theorem 1.5.
2. **Complex derivative $\partial_z$ on $C^\infty(\mathbb{C}, \mathbb{C})$:** On $C^\infty(\mathbb{C}, \mathbb{C})$, the equation $\partial_z c = 0$ allows arbitrary antiholomorphic functions $c(\bar{z})$ rather than constants. Thus the smooth sandwich Lemma 1.1(S) uses the real derivative $\frac{d}{dx}$ on $C^\infty(I, \mathbb{C})$ (or both $\partial_x, \partial_y$ on $C^\infty(\mathbb{C}, \mathbb{C})$ with $\partial_x c = \partial_y c = 0$).
3. **Sharp $C^k$ vs. $C^\infty$ boundary:** Proposition 1.4 shows that system (1.1) fails to isolate $\mathbb{Z}_{\ge 0}$ in $C^k([0, 1], \mathbb{C})$ for every finite $k \ge 1$ (allowing all $\gamma$ with $\operatorname{Re}\gamma > k$), while succeeding in $C^\infty([0, 1], \mathbb{C}) = \bigcap_{k \ge 1} C^k([0, 1], \mathbb{C})$.
4. **Local germ obstruction ($z - 1 \in R^\times$):** In $K[[z]]$ and $\mathbb{C}\{z\}$, $z - 1$ is invertible so (1.1) has the trivial solution $u = 0, v = (1 - z)^{-1}$ for all $c$; Theorem 1.5 resolves the fraction fields $K((z)), \mathbb{C}(\{z\})$ positively and gives co-Diophantineness of $\mathbb{Z}_{\ge 0}$ in $K[[z]], \mathbb{C}\{z\}$.
5. **Sharp $C^\omega$ vs. $C^\infty$ boundary in single-equation collapse:** Lemma 2.1 and Theorem 2.2 establish single-equation and corank-$1$ $\Sigma^0_1$-hardness across $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C^\omega(\mathbb{C}^2, \mathbb{C})$, while Theorem 2.4 proves that compactly supported smooth bump functions defeat every polynomial collapse $Q(z, a_1, \dots, a_k) = 0$ in $C^\infty(\mathbb{C}^2, \mathbb{C})$ and $C(\mathbb{C}^2, \mathbb{C})$.

| Problem | Ring $R$ | Complexity / Status | Reference |
| :--- | :--- | :--- | :--- |
| $\mathrm{H10}^{\mathrm{diff}}(R; z)$ | $\mathbb{Z}[z],\, \mathbb{Q}[z],\, \mathbb{C}[z]$ | $\Sigma^0_1$-complete | Thm. 1.2, Thm. 1.7(2) |
| $\mathrm{H10}^{\mathrm{diff}}(R; z)$ | $\mathbb{Z}[z] \subseteq R \subseteq \mathcal{O}(U)$ ($0, 1 \in U$) | $\Sigma^0_1$-hard | Thm. 1.2 |
| $\mathrm{H10}^{\mathrm{diff}}(R; x)$ | $\mathbb{Z}[x] \subseteq R \subseteq C^\infty([0, 1], \mathbb{C})$ | $\Sigma^0_1$-hard | Thm. 1.2 |
| $\mathrm{H10}^{\mathrm{diff}}(R; z)$ | $\mathbb{Z}[z, z^{-1}] \subseteq R \subseteq K((z))$ ($\operatorname{char} K = 0$) | $\Sigma^0_1$-hard | Thm. 1.5(1) |
| $\mathrm{H10}^{\mathrm{diff}}(R; z)$ | $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C})$ | $\Pi^0_2$-hard ($\mathcal{O}(\mathbb{C}) \in \Sigma^1_1$) | Thm. 1.7(1) |
| $\mathrm{Th}_{\exists\forall}^{\mathrm{diff}}(R; z)$ | $K[[z]]$, $\mathbb{C}\{z\}$ ($\operatorname{char} K = 0$) | Undecidable | Thm. 1.5(2) |
| Single-eq. $\mathrm{H10}$ / Corank-$1$ det. | $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C^\omega(\mathbb{C}^2, \mathbb{C})$ | $\Sigma^0_1$-hard | Thm. 2.2 |
| Single-eq. $\mathrm{H10}$ / Corank-$1$ det. | $\mathbb{Q}[\mathbb{Z}^r] \subseteq R \subseteq C^\omega(\mathbb{T}^r, \mathbb{C})$ ($r \ge 4$) | $\Sigma^0_1$-hard | Cor. 2.3(2) |
| Univariate single-eq. $\mathrm{H10}$ ($n = 1$) | $\mathbb{C}[z_1, \dots, z_m] \subseteq R \subseteq C(\mathbb{C}^m, \mathbb{C})$ | Decidable | Prop. 2.5 |
| Multivariate single-eq. $\mathrm{H10}$ ($n \ge 2$) | $C^\infty(\mathbb{C}^2, \mathbb{C})$, $C(\mathbb{C}^2, \mathbb{C})$ | Open (black-box collapse impossible) | Thm. 2.4, Open Prob. 2.6 |
