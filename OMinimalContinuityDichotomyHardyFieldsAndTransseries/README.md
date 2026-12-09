# The O-Minimal Continuity, Dimension, and Differentiation Dichotomy, the Origin-vs.-Infinity Differential Law for Hardy Fields and Transseries, and Topological Collapse of Transcendental Polynomial Subrings

This note establishes three interconnected suites of decidability-frontier theorems unifying o-minimal geometry, real-analytic/smooth function rings, algebraic ordinary differential equations, Hardy fields, and logarithmic-exponential transseries:

1. **The Grand O-Minimal Continuity, Dimension, and Differentiation Dichotomy Law (Section 1):**
   For any o-minimal expansion $\mathcal{R}$ of the real field $(\mathbb{R}, +, \cdot)$ and any $\mathcal{R}$-definable set $X \subseteq \mathbb{R}^n$, we prove all four pillars governing Hilbert's tenth problem $\mathrm{H10}$ and its differential counterpart $\mathrm{H10}^{\mathrm{diff}}$:
   - **Pillar 1 (O-Minimal Definable & Measurable Cliff — All Dimensions):** Without continuity, for every $n \ge 1$ and every ring $\mathcal{F}(\mathcal{R}, X) \subseteq R \subseteq \mathbb{R}^X$ (including Borel functions $B(X, \mathbb{R})$), as well as bounded definable functions $\mathcal{F}_b(\mathcal{R}, D) \subseteq R \subseteq \ell^\infty(D, \mathbb{R})$ and $L^\infty(D, \mu; \mathbb{R})$ on bounded open $\mathcal{R}$-definable $D \subseteq \mathbb{R}^n$, $\mathrm{H10}(R; g_1, \dots, g_r)$ reduces to a single first-order sentence in $\mathcal{R}$ via o-minimal definable choice, hence is **decidable** whenever $\mathrm{Th}(\mathcal{R}, \mathbf{a})$ is decidable (unconditionally for $\mathbb{R}_{\mathrm{alg}}$; conditional on Schanuel's Conjecture for $\mathbb{R}_{\exp}$ via Macintyre–Wilkie).
   - **Pillar 2 (Unconditional Continuous O-Minimal Sandwich — $\dim X \ge 2$):** For **every** o-minimal expansion $\mathcal{R}$ of $(\mathbb{R}, +, \cdot)$ (regardless of whether $\mathrm{Th}(\mathcal{R})$ is decidable), every real-algebraic-closure semialgebraic $X \subseteq \mathbb{R}^N$ with $\dim X \ge 2$, and every regularity $r \in \{0, 1, \dots, \infty, \omega\}$, $\mathrm{H10}(\mathcal{F}^r(\mathcal{R}, X); x_1, \dots, x_N)$ is **unconditionally $\Sigma^0_1$-hard** via the global Nash sandwich $\mathcal{N}(\mathbb{R}^N)|_X \subseteq \mathcal{F}^r(\mathcal{R}, X) \subseteq C(X, \mathbb{R})$.
   - **Pillar 3 (1-Dimensional Continuous O-Minimal Transfer and Decidability — $\dim X \le 1$):** For every o-minimal expansion $\mathcal{R}$ of $(\mathbb{R}, +, \cdot)$, every $\mathcal{R}$-definable $X \subseteq \mathbb{R}^n$ with $\dim X \le 1$, and any $\mathcal{R}$-definable constants $g_1, \dots, g_r \colon X \to \mathbb{R}$ (possibly discontinuous), solvability of finite polynomial systems over $\mathbb{Z}[g_1, \dots, g_r]$ in $\mathcal{F}^0(\mathcal{R}, X)$ **coincides** with solvability in $C(X, \mathbb{R})$. Moreover, via a dovetailed pair of first-order YES- and NO-certificates built from Hardt's triviality theorem and o-minimal curve selection, whenever $\mathcal{R}$ has a computable language and decidable $\mathrm{Th}(\mathcal{R}, \mathbf{a})$, $\mathrm{H10}(R; g_1, \dots, g_r)$ is **decidable** for every ring $\mathcal{F}^0(\mathcal{R}, X) \subseteq R \subseteq C(X, \mathbb{R})$.
   - **Pillar 4 (1-Dimensional Differential O-Minimal Collapse & Exact Nash Completeness):** Adjoining $\frac{d}{dx}$ on any interval $I \subseteq \mathbb{R}$ containing $[0, 1]$ (or any nonempty open interval) makes $\mathrm{H10}^{\mathrm{diff}}(\mathcal{F}^\infty(\mathcal{R}, I); x)$ **unconditionally $\Sigma^0_1$-hard** for **every** o-minimal expansion $\mathcal{R}$ via a 3-equation first-order algebraic ODE. Furthermore, via a discriminant-based finite-$C^K$ rigidity theorem for algebraic branches, $\mathrm{H10}^{\mathrm{diff}}(\mathcal{N}(\mathbb{R}); x)$ is **$\Sigma^0_1$-complete**, strictly separating global Nash differential rings from $\Pi^0_2$-hard $C^\omega(\mathbb{R})$ and $C^\infty(\mathbb{R})$.
2. **The Origin-vs.-Infinity Differential Dichotomy for Germs, Hardy Fields, and Transseries $\mathbb{T}_{\mathrm{LE}}$ (Section 2):**
   - For plain $\mathrm{H10}$ of o-minimal germs at $0 \in \mathbb{R}^n$, $\mathcal{F}^0(\mathcal{R}, \mathbb{R}^n)_0$ is **decidable iff $n \le 2$** and $\Sigma^0_1$-hard for $n \ge 3$ (and $\mathcal{F}^k(\mathcal{R}, \mathbb{R}^n)_0$ is $\Sigma^0_1$-hard for all $0 \le k < \infty$, $n \ge 3$), while $\mathcal{F}^\infty(\mathcal{R}, \mathbb{R}^n)_0$ and $\mathcal{F}^\omega(\mathcal{R}, \mathbb{R}^n)_0$ are **unconditionally decidable for every $n \ge 1$**.
   - With $\frac{d}{dx}$ at $0 \in \mathbb{R}$, a **2-equation Euler ODE** $c' = 0,\; x^2 u' - (1 + c x) u = -x$ defines $\mathbb{Z}_{\ge 1}$ across **every** differential ring $\mathbb{Z}[x] \subseteq R \subseteq \mathbb{C}\{x\}$ (covering $\mathbb{R}\{x\}$, $\mathbb{C}\{x\}$, $\mathcal{N}(\mathbb{R})_0 = \mathcal{F}^\infty(\mathbb{R}_{\mathrm{alg}}, \mathbb{R})_0$, $\mathcal{F}^\infty(\mathbb{R}_{\mathrm{an}}, \mathbb{R})_0$, and $\mathcal{F}^\omega(\mathcal{R}, \mathbb{R})_0$ for all o-minimal $\mathcal{R}$), yielding unconditional **$\Sigma^0_1$-hardness**. By contrast, we prove an explicit **Smooth Germ Obstruction**: the same Euler ODE admits a $C^\infty$ germ solution in $C^\infty(\mathbb{R})_0$ for **every** $c \in \mathbb{R}$.
   - At $+\infty$, we establish a sharp **Hardy-Field & Transseries Dichotomy**:
     - For **convergent Puiseux Hardy fields** $\mathcal{H}(\mathbb{R}_{\mathrm{alg}})$ and $\mathcal{H}(\mathbb{R}_{\mathrm{an}})$ (and every differential ring $\mathbb{Z}[x, x^{-1}] \subseteq R \subseteq \bigcup_{q \ge 1} \mathbb{C}\{x^{-1/q}\}[x^{1/q}]$), the $\infty$-transformed 2-equation Euler ODE $c' = 0,\; x u' + (x + c) u = 1$ defines $\mathbb{Z}_{\ge 1}$, making $\mathrm{H10}^{\mathrm{diff}}(R; x)$ **unconditionally $\Sigma^0_1$-hard** (while $x u' = c u,\; u w = 1$ existentially defines $\mathbb{Q}$).
     - For the differential field $\mathbb{T}_{\mathrm{LE}}$ of **logarithmic-exponential transseries** (and every **maximal Hardy field**), using the shift automorphism $x \mapsto x + c$ and the Aschenbrenner–van den Dries–van der Hoeven decidability theorem, the full first-order theory $\mathrm{Th}(\mathbb{T}_{\mathrm{LE}}; +, \cdot, \le, \partial, 0, 1, x)$—and hence **$\mathrm{H10}^{\mathrm{diff}}(\mathbb{T}_{\mathrm{LE}}; x)$**—is **decidable**.
3. **Topological Collapse of Transcendental Polynomial Subrings (Section 3):**
   For any $k \ge 2$ algebraically independent $\mathcal{R}$-definable continuous functions $g_1, \dots, g_k \in \mathcal{F}^0(\mathcal{R}, \mathbb{R})$ (such as $x, e^x$ in $\mathbb{R}_{\exp}$), the polynomial subring $\mathbb{R}[g_1, \dots, g_k] \cong \mathbb{R}[T_1, \dots, T_k]$ has **unconditionally $\Sigma^0_1$-complete** $\mathrm{H10}$, whereas the ambient 1-dimensional rings $\mathcal{F}^0(\mathcal{R}, \mathbb{R})$ and $C(\mathbb{R}, \mathbb{R})$ with constants $g_1, \dots, g_k$ collapse to **decidability** whenever $\mathrm{Th}(\mathcal{R}, \mathbf{a})$ is decidable (conditional on Schanuel's Conjecture for $\mathbb{R}_{\exp}$).

Status tags: **`[PROVED]`** denotes a complete self-contained proof herein; **`[PROVED-MOD-CITED]`** denotes a complete proof herein modulo explicitly named published or companion-paper theorems; **`[OPEN]`** denotes an open problem.

---

## 1. The Grand O-Minimal Continuity, Dimension, and Differentiation Dichotomy Law

### 1.1 Notation and Preliminaries

Let $\mathcal{R} = (\mathbb{R}, +, \cdot, <, 0, 1, \dots)$ be an **o-minimal expansion** of the real field $(\mathbb{R}, +, \cdot)$ in a first-order language $\mathcal{L}$. (Note that the order $<$ is already definable in $(\mathbb{R}, +, \cdot)$ by $a < b \iff \exists t\; (t \neq 0 \wedge b - a = t^2)$.) Throughout, "$\mathcal{R}$-definable" means first-order definable in $\mathcal{R}$ with parameters from $\mathbb{R}$; when we need to track parameters for decidability, we specify a finite tuple $\mathbf{a} \in \mathbb{R}^p$ defining the base set $X$ and constants $g_1, \dots, g_r$, and write $\mathrm{Th}(\mathcal{R}, \mathbf{a})$ for the complete first-order theory of $(\mathcal{R}, \mathbf{a})$ in $\mathcal{L}(\mathbf{a})$.

For an $\mathcal{R}$-definable set $X \subseteq \mathbb{R}^n$, we denote:
- $\mathcal{F}(\mathcal{R}, X)$: the ring of all $\mathcal{R}$-definable functions $X \to \mathbb{R}$;
- $\mathcal{F}_b(\mathcal{R}, X)$: the subring of bounded functions in $\mathcal{F}(\mathcal{R}, X)$;
- $\mathcal{F}^0(\mathcal{R}, X)$: the ring of all continuous $\mathcal{R}$-definable functions $X \to \mathbb{R}$;
- $\mathcal{F}^k(\mathcal{R}, X)$ ($1 \le k \le \infty$) and $\mathcal{F}^\omega(\mathcal{R}, X)$: the rings of $\mathcal{R}$-definable functions $X \to \mathbb{R}$ that are restrictions of $C^k$ (resp. $C^\omega$) functions on some open neighborhood of $X$ in $\mathbb{R}^n$ (when $X$ is an open set or a closed interval $I \subseteq \mathbb{R}$, this is simply $C^k(I, \mathbb{R}) \cap \mathcal{F}(\mathcal{R}, I)$, resp. $C^\omega(I, \mathbb{R}) \cap \mathcal{F}(\mathcal{R}, I)$);
- $\mathcal{N}(\mathbb{R}^n) = \mathcal{F}^\omega(\mathbb{R}_{\mathrm{alg}}, \mathbb{R}^n)$: the ring of global Nash functions on $\mathbb{R}^n$ (real-analytic semialgebraic functions).

For a commutative unital ring $R$ and distinguished elements $g_1, \dots, g_r \in R$, $\mathrm{H10}(R; g_1, \dots, g_r)$ is the decision problem for solvability in $R$ of finite systems of polynomial equations $P_1(g, u) = \dots = P_k(g, u) = 0$ with $P_j \in \mathbb{Z}[g_1, \dots, g_r, u_1, \dots, u_m]$. When $(R, D)$ is a differential ring containing $x$ with $D(x) = 1$, $\mathrm{H10}^{\mathrm{diff}}(R; x)$ is the decision problem for solvability in $R$ of finite systems of algebraic differential equations $P_j(x, \mathbf{u}, \mathbf{u}', \dots, \mathbf{u}^{(s)}) = 0$ over $\mathbb{Z}[x]$.

We recall four foundational properties of every o-minimal expansion $\mathcal{R}$ of $(\mathbb{R}, +, \cdot)$ (van den Dries, *Tame Topology and O-Minimal Structures*, 1998):
- **(O1) Cell decomposition** (Ch. 3, Thm. 2.11): Every $\mathcal{R}$-definable set $S \subseteq \mathbb{R}^n$ partitions into finitely many $\mathcal{R}$-definable cells; each cell is locally closed in $\mathbb{R}^n$ (hence Borel), and every $\mathcal{R}$-definable function $f \colon S \to \mathbb{R}^m$ is continuous on each cell of a suitable finite cell decomposition of $S$ (hence Borel-measurable).
- **(O2) Definable choice** (Ch. 6, Prop. 1.2): If $Z \subseteq X \times \mathbb{R}^m$ is $\mathcal{R}$-definable and its projection $\pi \colon Z \to X$ is surjective, then there exists an $\mathcal{R}$-definable section $u \colon X \to \mathbb{R}^m$ with $(x, u(x)) \in Z$ for all $x \in X$.
- **(O3) Curve selection and definable path-connectedness** (Ch. 6, Thm. 1.5 & Prop. 3.2): If $A \subseteq \mathbb{R}^d$ is $\mathcal{R}$-definable and $p \in \overline{A} \setminus A$, there exists a continuous $\mathcal{R}$-definable map $\alpha \colon [0, 1) \to \mathbb{R}^d$ with $\alpha(0) = p$ and $\alpha((0, 1)) \subseteq A$. Every $\mathcal{R}$-definable set has finitely many connected components, each of which is $\mathcal{R}$-definable, clopen in the set, and definably path-connected.
- **(O4) Hardt's triviality theorem** (Ch. 9, Thm. 1.2): If $f \colon Z \to X$ is a continuous $\mathcal{R}$-definable map between $\mathcal{R}$-definable sets, there is a finite partition $X = \bigsqcup_{i=1}^k X_i$ into $\mathcal{R}$-definable sets such that for each $i$, $f|_{f^{-1}(X_i)} \colon f^{-1}(X_i) \to X_i$ is $\mathcal{R}$-definably trivial: there exist an $\mathcal{R}$-definable set $F_i$ and an $\mathcal{R}$-definable homeomorphism $h_i \colon f^{-1}(X_i) \xrightarrow{\sim} X_i \times F_i$ commuting with the projections to $X_i$.

---

### 1.2 Pillar 1: The O-Minimal Definable and Measurable Cliff (All Dimensions)

**Lemma 1.1 (O-Minimal Measure-Zero Equivalence) `[PROVED-MOD-CITED]`.**
*Let $\mathcal{R}$ be any o-minimal expansion of $(\mathbb{R}, +, \cdot)$ and let $B \subseteq \mathbb{R}^n$ ($n \ge 1$) be $\mathcal{R}$-definable. Let $\mu$ denote $n$-dimensional Lebesgue measure. Then $\mu(B) = 0 \iff \operatorname{int}(B) = \emptyset \iff \dim(B) \le n - 1$.*

*Proof.*
If $\operatorname{int}(B) \neq \emptyset$, then $B$ contains a nonempty open ball, so $\mu(B) > 0$. By (O1), $B = \bigsqcup_{i=1}^k C_i$ is a finite union of $\mathcal{R}$-definable cells, and $\dim(B) = \max_i \dim(C_i)$. An $n$-cell in $\mathbb{R}^n$ is open, so $\operatorname{int}(B) = \emptyset \iff \dim(B) \le n - 1$. Finally, every cell $C \subseteq \mathbb{R}^n$ of dimension $d < n$ is (up to a coordinate permutation) the graph of a continuous function $f \colon U \to \mathbb{R}^{n-d}$ over an open cell $U \subseteq \mathbb{R}^d$, which is Borel and has $\mu_n(C) = 0$ by Fubini's theorem. Thus $\dim(B) \le n - 1 \implies \mu(B) = 0$. $\blacksquare$

**Theorem 1.2 (Pillar 1 — O-Minimal Definable and Measurable Cliff) `[PROVED-MOD-CITED]`.**
*Let $\mathcal{R}$ be an o-minimal expansion of $(\mathbb{R}, +, \cdot)$, let $X \subseteq \mathbb{R}^n$ ($n \ge 1$) be a nonempty $\mathcal{R}$-definable set, and let $g_1, \dots, g_r \colon X \to \mathbb{R}$ be $\mathcal{R}$-definable functions, all defined over parameters $\mathbf{a} \in \mathbb{R}^p$.*
1. *(Unbounded Definable / Borel Sandwich)* *For **every** ring $R$ with*
   $$\mathcal{F}(\mathcal{R}, X) \subseteq R \subseteq \mathbb{R}^X$$
   *(in particular $R = \mathcal{F}(\mathcal{R}, X)$, $R = B(X, \mathbb{R})$, and $R = \mathbb{R}^X$), a finite polynomial system $P(g, u) = 0$ over $\mathbb{Z}[g_1, \dots, g_r]$ is solvable in $R$ if and only if*
   $$\mathcal{R} \models \forall x \in X \; \exists u \in \mathbb{R}^m \; P(g(x), u) = 0.$$
2. *(Bounded Definable and $L^\infty$ Sandwich)* *Suppose $D \subseteq \mathbb{R}^n$ is a nonempty open $\mathcal{R}$-definable set and $g_1, \dots, g_r \in \mathcal{F}_b(\mathcal{R}, D)$ are bounded. Then:*
   - *for every ring $R$ with $\mathcal{F}_b(\mathcal{R}, D) \subseteq R \subseteq \ell^\infty(D, \mathbb{R})$ (including bounded Borel functions $B_b(D, \mathbb{R})$), $P(g, u) = 0$ is solvable in $R$ iff $\mathcal{R} \models \exists M > 0 \; \forall x \in D \; \exists u \in [-M, M]^m \; P(g(x), u) = 0$;*
   - *for the Lebesgue Banach algebra $L^\infty(D, \mu; \mathbb{R})$, $P(g, u) = 0$ is solvable in $L^\infty(D, \mu; \mathbb{R})$ iff*
     $$\mathcal{R} \models \exists M > 0 \; \forall w \in D \; \forall \varepsilon > 0 \; \exists x \in D \; \big(\|x - w\| < \varepsilon \;\wedge\; \exists u \in [-M, M]^m \; P(g(x), u) = 0\big).$$
3. *(Decidability)* *Whenever $\mathrm{Th}(\mathcal{R}, \mathbf{a})$ is decidable—in particular unconditionally for $\mathcal{R} = \mathbb{R}_{\mathrm{alg}}$ (Tarski), and conditional on Schanuel's Conjecture for $\mathcal{R} = \mathbb{R}_{\exp}$ with $\emptyset$-definable $X, g_1, \dots, g_r$ (Macintyre–Wilkie 1996)—$\mathrm{H10}(R; g_1, \dots, g_r)$ is **decidable** for every ring $R$ in (1) and (2), in **every** dimension $n \ge 1$.*

*Proof.*
(1) Note first that $\mathcal{F}(\mathcal{R}, X) \subseteq B(X, \mathbb{R}) \subseteq \mathbb{R}^X$ by (O1). If $u \in (\mathbb{R}^X)^m$ solves $P(g, u) = 0$, pointwise evaluation gives $\forall x \in X \; \exists u \in \mathbb{R}^m \; P(g(x), u) = 0$. Conversely, if this sentence holds in $\mathcal{R}$, then $Z := \{(x, u) \in X \times \mathbb{R}^m : P(g(x), u) = 0\}$ is $\mathcal{R}$-definable and projects onto $X$. By o-minimal definable choice (O2), $Z \to X$ admits an $\mathcal{R}$-definable section $u \in \mathcal{F}(\mathcal{R}, X)^m \subseteq R^m$.

(2) For $\mathcal{F}_b(\mathcal{R}, D) \subseteq R \subseteq \ell^\infty(D, \mathbb{R})$, necessity is immediate with $M = \max_j \sup_{x \in D} |u_j(x)|$; conversely, if $M > 0$ exists, applying (O2) to $Z_M := \{(x, u) \in D \times [-M, M]^m : P(g(x), u) = 0\} \twoheadrightarrow D$ yields $u \in \mathcal{F}_b(\mathcal{R}, D)^m \subseteq R^m$.

For $L^\infty(D, \mu; \mathbb{R})$, set $E_M := \{x \in D : \exists u \in [-M, M]^m,\; P(g(x), u) = 0\}$, which is $\mathcal{R}$-definable. If $[u] \in L^\infty(D, \mu; \mathbb{R})^m$ solves $P(g, u) = 0$, put $M := \max_j \|u_j\|_\infty + 1$; then $\mu(D \setminus E_M) = 0$, so every open ball in $D$ meets $E_M$, i.e., $E_M$ is dense in $D$. Conversely, if $E_M$ is dense in $D$ for some $M > 0$, then since $D$ is open, $\operatorname{int}(D \setminus E_M) = \emptyset$; by Lemma 1.1, $\mu(D \setminus E_M) = 0$. Applying (O2) to $Z_M|_{E_M} \twoheadrightarrow E_M$ produces a bounded $\mathcal{R}$-definable (hence Borel) section $u \colon E_M \to [-M, M]^m$; extending $u$ by $0$ on the $\mu$-null set $D \setminus E_M$ yields $[u] \in L^\infty(D, \mu; \mathbb{R})^m$ solving $P(g, u) = 0$ $\mu$-a.e.

(3) Each characterizing condition in (1)–(2) is computably constructed from $P$ as a single first-order sentence in $\mathcal{L}(\mathbf{a})$, hence decidable from $\mathrm{Th}(\mathcal{R}, \mathbf{a})$. $\blacksquare$

---

### 1.3 Pillar 2: Unconditional Continuous O-Minimal Sandwich ($\dim X \ge 2$)

**Theorem 1.3 (Pillar 2 — Unconditional Continuous O-Minimal Sandwich) `[PROVED-MOD-CITED]`.**
*Let $\mathcal{R}$ be **any** o-minimal expansion of $(\mathbb{R}, +, \cdot)$ (with no decidability hypothesis on $\mathrm{Th}(\mathcal{R})$), and let $X \subseteq \mathbb{R}^N$ be any semialgebraic set with $\dim X \ge 2$ whose Zariski closure is defined over the real algebraic numbers $\mathbb{R}_{\mathrm{alg}}$. Then for every regularity $r \in \{0, 1, \dots, \infty, \omega\}$,*
$$\mathcal{N}(\mathbb{R}^N)|_X \subseteq \mathcal{F}^\omega(\mathcal{R}, X) \subseteq \mathcal{F}^r(\mathcal{R}, X) \subseteq \mathcal{F}^0(\mathcal{R}, X) \subseteq C(X, \mathbb{R}),$$
*and consequently $\mathrm{H10}(\mathcal{F}^r(\mathcal{R}, X); x_1, \dots, x_N)$ is **unconditionally undecidable and $\Sigma^0_1$-hard** (even when $\mathrm{Th}(\mathcal{R})$ is decidable, e.g., for $\mathbb{R}_{\mathrm{alg}}$ and $\mathbb{R}_{\exp}$).*

*Proof.*
Every global Nash function $f \in \mathcal{N}(\mathbb{R}^N)$ is real-analytic on $\mathbb{R}^N$ and has a semialgebraic graph. Since $\mathcal{R}$ expands $(\mathbb{R}, +, \cdot)$ (in which $<$ is definable), every semialgebraic set is $\mathcal{R}$-definable, so $f|_X \in \mathcal{F}^\omega(\mathcal{R}, X)$. Thus $\mathcal{N}(\mathbb{R}^N)|_X \subseteq \mathcal{F}^r(\mathcal{R}, X) \subseteq C(X, \mathbb{R})$ for every $r \in \{0, 1, \dots, \infty, \omega\}$. By companion-paper Theorem `D:t:real`(1), there is a single computable family of polynomial systems over $\mathbb{Z}[x_1, \dots, x_N]$ that is solvable in every ring $R$ with $\mathcal{N}(\mathbb{R}^N)|_X \subseteq R \subseteq C(X, \mathbb{R})$ if and only if a word in a fixed finitely presented group is trivial. Hence $\mathrm{H10}(\mathcal{F}^r(\mathcal{R}, X); x_1, \dots, x_N)$ is undecidable and $\Sigma^0_1$-hard. $\blacksquare$

---

### 1.4 Pillar 3: 1-Dimensional Continuous O-Minimal Transfer and Decidability ($\dim X \le 1$)

We now prove that in dimension $\le 1$, continuous solvability in $C(X, \mathbb{R})$ and continuous $\mathcal{R}$-definable solvability in $\mathcal{F}^0(\mathcal{R}, X)$ coincide, and that both are decidable from $\mathrm{Th}(\mathcal{R}, \mathbf{a})$ without assuming effective cell decomposition in $\mathcal{R}$.

**Lemma 1.4 (1-Dimensional Hardt-Trivial Section Criterion) `[PROVED-MOD-CITED]`.**
*Let $\mathcal{R}$ be any o-minimal expansion of $(\mathbb{R}, +, \cdot)$, let $X \subseteq \mathbb{R}^n$ be a nonempty $\mathcal{R}$-definable set with $\dim X \le 1$, and let $Z \subseteq X \times \mathbb{R}^m$ be an $\mathcal{R}$-definable set with projection $\pi \colon Z \to X$. Then there exist:*
- *a finite set $V = \{p_1, \dots, p_v\} \subseteq X$ ($v \ge 0$),*
- *a finite partition $X \setminus V = \bigsqcup_{\ell=1}^e E_\ell$ ($e \ge 0$) into nonempty $\mathcal{R}$-definable sets equipped with $\mathcal{R}$-definable homeomorphisms $\gamma_\ell \colon (0, 1) \xrightarrow{\sim} E_\ell$, and*
- *for each $\ell \in \{1, \dots, e\}$, a finite partition $Z|_{E_\ell} = \bigsqcup_{j=1}^{r_\ell} W_{\ell, j}$ ($r_\ell \ge 0$) into pairwise disjoint nonempty $\mathcal{R}$-definable subsets that are relatively open in $Z|_{E_\ell}$,*

*such that the following three conditions are equivalent:*
1. *$\pi \colon Z \to X$ admits a continuous section $s \in C(X, \mathbb{R})^m$;*
2. *$\pi \colon Z \to X$ admits a continuous $\mathcal{R}$-definable section $s \in \mathcal{F}^0(\mathcal{R}, X)^m$;*
3. *there exist $u_i \in Z_{p_i}$ ($1 \le i \le v$) and $j_\ell \in \{1, \dots, r_\ell\}$ ($1 \le \ell \le e$) such that for all $1 \le \ell \le e$ and $1 \le i \le v$,*
   $$p_i \in \overline{E_\ell} \;\Longrightarrow\; (p_i, u_i) \in \overline{W_{\ell, j_\ell}}.$$

*Proof.*
*Construction of $(V, (E_\ell, \gamma_\ell), (W_{\ell, j}))$.*
By o-minimal cell decomposition (O1), $X$ decomposes into finitely many $0$-cells and $1$-cells. Let $V_0$ be the finite set of $0$-cells and $E'_1, \dots, E'_{e_0}$ the $1$-cells. Each $1$-cell $E'_\ell$ is $\mathcal{R}$-definably homeomorphic to an open interval, hence to $(0, 1)$. For $\ell \neq \ell'$, by o-minimal dimension theory $\dim(\overline{E'_{\ell'}} \setminus E'_{\ell'}) < \dim E'_{\ell'} = 1$, so $\overline{E'_{\ell'}} \cap E'_\ell$ is finite. Adding the finite set $\bigcup_{\ell \neq \ell'} (\overline{E'_{\ell'}} \cap E'_\ell)$ to $V_0$ and subdividing each $E'_\ell$ at those finitely many points, we obtain a finite set $V_1 \subseteq X$ and open $1$-cells $E''_\ell$ such that $\overline{E''_{\ell'}} \cap E''_\ell = \emptyset$ for all $\ell \neq \ell'$.

Next, apply Hardt's triviality theorem (O4) to the projection $\pi \colon Z|_{E''_\ell} \to E''_\ell$ on each $E''_\ell \cong (0, 1)$. This partitions each $E''_\ell$ into finitely many points (which we add to $V_1$) and finitely many open subintervals over each of which $\pi$ is $\mathcal{R}$-definably trivial. Finally, subdivide every remaining edge at its midpoint (adding the midpoints to the vertex set) to obtain $V = \{p_1, \dots, p_v\} \subseteq X$ and $X \setminus V = \bigsqcup_{\ell=1}^e E_\ell$ with $\mathcal{R}$-definable homeomorphisms $\gamma_\ell \colon (0, 1) \xrightarrow{\sim} E_\ell$. Because we subdivided at midpoints and ensured $\overline{E_{\ell'}} \cap E_\ell = \emptyset$ ($\ell \neq \ell'$):
- (a) each $E_\ell$ is open in $X$ (since $V$ is finite, hence closed in $X$, and $E_\ell$ is disjoint from $\overline{E_{\ell'}}$ for $\ell' \neq \ell$);
- (b) by o-minimal monotonicity of $\gamma_\ell \colon (0, 1) \to \mathbb{R}^n$, as $t \to 0^+$ (resp. $t \to 1^-$), $\gamma_\ell(t)$ either converges to a unique limit $p_\ell^- \in \mathbb{R}^n$ (resp. $p_\ell^+ \in \mathbb{R}^n$) or satisfies $\|\gamma_\ell(t)\| \to \infty$; if $p_\ell^\pm \in X$, then $p_\ell^\pm \in V$, and because of midpoint subdivision, $p_\ell^- \neq p_\ell^+$ whenever both limits exist;
- (c) for each $\ell$, there is an $\mathcal{R}$-definable homeomorphism $h_\ell \colon Z|_{E_\ell} \xrightarrow{\sim} E_\ell \times F_\ell$ commuting with the projection to $E_\ell$.

By (O3), each fibre $F_\ell$ has finitely many connected components $C_{\ell, 1}, \dots, C_{\ell, r_\ell}$, each $\mathcal{R}$-definable, clopen in $F_\ell$, and definably path-connected. Set $W_{\ell, j} := h_\ell^{-1}(E_\ell \times C_{\ell, j})$; then $Z|_{E_\ell} = \bigsqcup_{j=1}^{r_\ell} W_{\ell, j}$ partitions $Z|_{E_\ell}$ into pairwise disjoint, nonempty, relatively open $\mathcal{R}$-definable subsets.

*(2) $\Rightarrow$ (1).* Immediate from $\mathcal{F}^0(\mathcal{R}, X) \subseteq C(X, \mathbb{R})$.

*(1) $\Rightarrow$ (3).* Let $s \in C(X, \mathbb{R})^m$ be a continuous section of $Z \to X$. Set $u_i := s(p_i) \in Z_{p_i}$ for $1 \le i \le v$. For each $1 \le \ell \le e$, since $E_\ell = \gamma_\ell((0, 1))$ is connected and $s$ is continuous, the graph $\{(x, s(x)) : x \in E_\ell\}$ is a nonempty connected subset of $Z|_{E_\ell} = \bigsqcup_{j=1}^{r_\ell} W_{\ell, j}$. Because the $W_{\ell, j}$ are pairwise disjoint and relatively open in $Z|_{E_\ell}$, we must have $r_\ell \ge 1$ and $\{(x, s(x)) : x \in E_\ell\} \subseteq W_{\ell, j_\ell}$ for a unique $j_\ell \in \{1, \dots, r_\ell\}$. Whenever $p_i \in \overline{E_\ell}$, picking a sequence $x_k \in E_\ell$ with $x_k \to p_i$ yields $(p_i, u_i) = \lim_{k \to \infty} (x_k, s(x_k)) \in \overline{W_{\ell, j_\ell}}$.

*(3) $\Rightarrow$ (2).* Assume $(u_1, \dots, u_v)$ and $(j_1, \dots, j_e)$ satisfy (3). Fix $\ell \in \{1, \dots, e\}$ and pull back $W_{\ell, j_\ell}$ via $\gamma_\ell \times \mathrm{id}_{\mathbb{R}^m}$ to the $\mathcal{R}$-definable set $\widetilde{W}_\ell \subseteq (0, 1) \times \mathbb{R}^m$, which is $\mathcal{R}$-definably homeomorphic to $(0, 1) \times C_{\ell, j_\ell}$ over $(0, 1)$.
- If $\lim_{t \to 0^+} \gamma_\ell(t) = p_i \in V$, then $p_i \in \overline{E_\ell}$, so $(p_i, u_i) \in \overline{W_{\ell, j_\ell}}$ by (3). By (b), $p_i$ cannot also be $\lim_{t \to 1^-} \gamma_\ell(t)$, so any sequence $(x_k, w_k) \in W_{\ell, j_\ell}$ converging to $(p_i, u_i)$ has $\gamma_\ell^{-1}(x_k) \to 0^+$; hence $(0, u_i) \in \overline{\widetilde{W}_\ell}$. By curve selection (O3), there is a continuous $\mathcal{R}$-definable curve $\alpha(\tau) = (t(\tau), y(\tau))$ on $[0, \delta)$ with $\alpha(0) = (0, u_i)$ and $\alpha((0, \delta)) \subseteq \widetilde{W}_\ell$. By o-minimal monotonicity, shrinking $\delta > 0$, $t \colon [0, \delta) \to [0, \varepsilon_\ell)$ is a continuous strictly increasing $\mathcal{R}$-definable bijection ($\varepsilon_\ell < 1/3$). Setting $\tilde{s}_\ell^-(t) := y(t^{-1}(t))$ yields a continuous $\mathcal{R}$-definable section of $\widetilde{W}_\ell$ on $(0, \varepsilon_\ell]$ with $\lim_{t \to 0^+} \tilde{s}_\ell^-(t) = u_i$.
- Similarly, if $\lim_{t \to 1^-} \gamma_\ell(t) = p_{i'} \in V$, we obtain a continuous $\mathcal{R}$-definable section $\tilde{s}_\ell^+$ of $\widetilde{W}_\ell$ on $[1 - \varepsilon_\ell, 1)$ with $\lim_{t \to 1^-} \tilde{s}_\ell^+(t) = u_{i'}$.
- Using the trivialization $\widetilde{W}_\ell \cong (0, 1) \times C_{\ell, j_\ell}$ and definable path-connectedness of $C_{\ell, j_\ell}$ (O3):
  - if both endpoints lie in $V$, join the two fibre points at $t = \varepsilon_\ell$ and $t = 1 - \varepsilon_\ell$ by a continuous $\mathcal{R}$-definable path in $C_{\ell, j_\ell}$ parametrized by $[\varepsilon_\ell, 1 - \varepsilon_\ell]$ to glue $\tilde{s}_\ell^-$ and $\tilde{s}_\ell^+$ into a continuous $\mathcal{R}$-definable section $\tilde{s}_\ell$ on $(0, 1)$;
  - if only one endpoint (say $0$) lies in $V$, extend $\tilde{s}_\ell^-$ across $[\varepsilon_\ell, 1)$ by the constant-in-$C_{\ell, j_\ell}$ section through $(\varepsilon_\ell, \tilde{s}_\ell^-(\varepsilon_\ell))$ (and symmetrically if only $1$ lies in $V$);
  - if neither endpoint lies in $V$, pick any point $c \in C_{\ell, j_\ell}$ and take the constant-in-$C_{\ell, j_\ell}$ section over $(0, 1)$.

Set $s_\ell := \tilde{s}_\ell \circ \gamma_\ell^{-1} \in \mathcal{F}^0(\mathcal{R}, E_\ell)^m$. Define $s \colon X \to \mathbb{R}^m$ by $s(p_i) := u_i$ for $p_i \in V$ and $s(x) := s_\ell(x)$ for $x \in E_\ell$. Then $s$ is $\mathcal{R}$-definable and $(x, s(x)) \in Z$ for all $x \in X$. Continuity on each $E_\ell$ holds because $E_\ell$ is open in $X$ by (a) and $s|_{E_\ell} = s_\ell$ is continuous. Continuity at each $p_i \in V$ holds because $X = V \sqcup \bigsqcup_{\ell=1}^e E_\ell$ is a finite union, $V \setminus \{p_i\}$ and all $E_\ell$ with $p_i \notin \overline{E_\ell}$ are bounded away from $p_i$, and for every $\ell$ with $p_i \in \overline{E_\ell}$ we constructed $\lim_{x \in E_\ell,\, x \to p_i} s_\ell(x) = u_i = s(p_i)$. Thus $s \in \mathcal{F}^0(\mathcal{R}, X)^m$. $\blacksquare$

**Theorem 1.5 (Pillar 3 — 1-Dimensional Continuous O-Minimal Transfer and Decidability) `[PROVED-MOD-CITED]`.**
*Let $\mathcal{R}$ be any o-minimal expansion of $(\mathbb{R}, +, \cdot)$, let $X \subseteq \mathbb{R}^n$ be a nonempty $\mathcal{R}$-definable set with $\dim X \le 1$, and let $g_1, \dots, g_r \colon X \to \mathbb{R}$ be $\mathcal{R}$-definable functions, all defined over parameters $\mathbf{a} \in \mathbb{R}^p$.*
1. *(Exact Continuous-Definable Transfer)* *For **every** ring $R$ with*
   $$\mathcal{F}^0(\mathcal{R}, X) \subseteq R \subseteq C(X, \mathbb{R}),$$
   *a finite polynomial system $P(g, u) = 0$ over $\mathbb{Z}[g_1, \dots, g_r]$ is solvable in $R$ if and only if it is solvable in $\mathcal{F}^0(\mathcal{R}, X)$ (if and only if it is solvable in $C(X, \mathbb{R})$).*
2. *(Decidability)* *If $\mathcal{L}$ is computably presented and $\mathrm{Th}(\mathcal{R}, \mathbf{a})$ is decidable, then $\mathrm{H10}(R; g_1, \dots, g_r)$ is **decidable** for every ring $R$ with $\mathcal{F}^0(\mathcal{R}, X) \subseteq R \subseteq C(X, \mathbb{R})$. In particular:*
   - *for $\mathcal{R} = \mathbb{R}_{\mathrm{alg}}$ and any semialgebraic $X$ ($\dim X \le 1$) and semialgebraic $g_1, \dots, g_r$ over $\mathbb{R}_{\mathrm{alg}}$, $\mathrm{H10}(R; g_1, \dots, g_r)$ is **unconditionally decidable**;*
   - *for $\mathcal{R} = \mathbb{R}_{\exp}$ and $X = \mathbb{R}$ or $[0, 1]$ with constants $x, e^x$, $\mathrm{H10}(\mathcal{F}^0(\mathbb{R}_{\exp}, X); x, e^x) = \mathrm{H10}(C(X, \mathbb{R}); x, e^x)$ is **decidable conditional on Schanuel's Conjecture** (via Macintyre–Wilkie 1996).*

*Proof.*
(1) Apply Lemma 1.4 to the $\mathcal{R}$-definable set $Z := \{(x, u) \in X \times \mathbb{R}^m : P(g(x), u) = 0\}$.

(2) Given $P(g, u) = 0$ over $\mathbb{Z}[g_1, \dots, g_r]$, run two dovetailed searches using the decision procedure for $\mathrm{Th}(\mathcal{R}, \mathbf{a})$:
- **YES-search (witnessing a continuous $\mathcal{R}$-definable section):** Enumerate all $\mathcal{L}(\mathbf{a})$-formulas $\varphi(x, u, \mathbf{y})$ (with $x \in \mathbb{R}^n$, $u \in \mathbb{R}^m$, parameter tuple $\mathbf{y} \in \mathbb{R}^q$) and test in $\mathrm{Th}(\mathcal{R}, \mathbf{a})$ the first-order sentence
  $$\exists \mathbf{b} \in \mathbb{R}^q \; \Big(\text{``}\varphi(\cdot, \cdot, \mathbf{b}) \text{ is the graph of a continuous function } u \colon X \to \mathbb{R}^m \text{ solving } P(g(x), u(x)) = 0\text{''}\Big).$$
  (Both functionality $\forall x \in X\, \exists! u\, \varphi(x, u, \mathbf{b})$ and $\varepsilon$-$\delta$ continuity on $X$ are first-order.) If true, halt and output **SOLVABLE**.
- **NO-search (witnessing a topological obstruction certificate):** Enumerate all tuples of nonnegative integers $(v, e, r_1, \dots, r_e)$ and all tuples of $\mathcal{L}(\mathbf{a})$-formulas $\big((\Gamma_\ell(t, x, \mathbf{y}))_{\ell=1}^e,\; (\Psi_{\ell, j}(x, u, \mathbf{y}))_{1 \le \ell \le e,\, 1 \le j \le r_\ell}\big)$, and test in $\mathrm{Th}(\mathcal{R}, \mathbf{a})$ the first-order sentence asserting that there exist $p_1, \dots, p_v \in X$ and $\mathbf{b} \in \mathbb{R}^q$ such that:
  1. for each $\ell \in \{1, \dots, e\}$, $\Gamma_\ell(\cdot, \cdot, \mathbf{b})$ is the graph of a continuous function $\gamma_\ell \colon (0, 1) \to X \setminus \{p_1, \dots, p_v\}$ whose images $E_\ell := \gamma_\ell((0, 1))$ partition $X \setminus \{p_1, \dots, p_v\}$;
  2. for each $\ell \in \{1, \dots, e\}$, the sets $W_{\ell, j} := \Psi_{\ell, j}(\cdot, \cdot, \mathbf{b})$ ($1 \le j \le r_\ell$) are pairwise disjoint, relatively open subsets of $Z|_{E_\ell}$ whose union is $Z|_{E_\ell}$;
  3. for every tuple $(j_1, \dots, j_e) \in \prod_{\ell=1}^e \{1, \dots, r_\ell\}$, there is **no** tuple $(u_1, \dots, u_v) \in \prod_{i=1}^v Z_{p_i}$ satisfying $\bigwedge_{\ell=1}^e \bigwedge_{i=1}^v \big(p_i \in \overline{E_\ell} \to (p_i, u_i) \in \overline{W_{\ell, j_\ell}}\big)$.
  (Every condition in (1)–(3)—continuity of $\gamma_\ell$, partitioning, relative openness in $Z|_{E_\ell}$, and closure membership $p_i \in \overline{E_\ell}$ and $(p_i, u_i) \in \overline{W_{\ell, j_\ell}}$—is first-order in $\mathcal{L}(\mathbf{a})$.) If true, halt and output **UNSOLVABLE**.

*Correctness and termination.*
- If the YES-search halts, $P(g, u) = 0$ has a solution in $\mathcal{F}^0(\mathcal{R}, X)^m \subseteq R^m$.
- If the NO-search halts, then no continuous section $s \in C(X, \mathbb{R})^m$ can exist: on each connected set $E_\ell = \gamma_\ell((0, 1))$, the connected graph $\{(x, s(x)) : x \in E_\ell\} \subseteq \bigsqcup_{j=1}^{r_\ell} W_{\ell, j}$ must lie in a single relatively open piece $W_{\ell, j_\ell}$, and setting $u_i := s(p_i) \in Z_{p_i}$ would violate condition (3) by continuity of $s$ at $p_i$.
- By Lemma 1.4, if $P(g, u) = 0$ is solvable in $R$, then it has a solution in $\mathcal{F}^0(\mathcal{R}, X)^m$, so the YES-search halts; if it is unsolvable in $R$, then the Hardt-trivial decomposition of Lemma 1.4 satisfies conditions (1)–(3) of the NO-search, so the NO-search halts. Thus the dovetailed algorithm terminates on every input and decides $\mathrm{H10}(R; g_1, \dots, g_r)$. $\blacksquare$

---

### 1.5 Pillar 4: 1-Dimensional Differential O-Minimal Collapse and Exact $\Sigma^0_1$-Completeness of $\mathcal{N}(\mathbb{R})$

First, note that for any open set or interval $I \subseteq \mathbb{R}$, $\mathcal{F}^\infty(\mathcal{R}, I)$ and $\mathcal{F}^\omega(\mathcal{R}, I)$ are differential rings under $D = \frac{d}{dx}$ because the derivative $f'(x) = \lim_{h \to 0} \frac{f(x+h) - f(x)}{h}$ is first-order definable from $f$ in $(\mathbb{R}, +, \cdot, <)$.

**Theorem 1.6 (Pillar 4 — 1-Dimensional Differential O-Minimal Collapse) `[PROVED-MOD-CITED]`.**
*Let $\mathcal{R}$ be **any** o-minimal expansion of $(\mathbb{R}, +, \cdot)$, and let $I \subseteq \mathbb{R}$ be any interval containing $[0, 1]$ (for example $I = [0, 1]$ or $I = \mathbb{R}$; more generally, any nonempty open interval $I \subseteq \mathbb{R}$). Then for every differential ring $R$ with*
$$\mathbb{Z}[x] \subseteq R \subseteq C^\infty(I, \mathbb{R})$$
*(in particular $R = \mathcal{N}(I) = \mathcal{F}^\omega(\mathbb{R}_{\mathrm{alg}}, I)$, $R = \mathcal{F}^\omega(\mathcal{R}, I)$, and $R = \mathcal{F}^\infty(\mathcal{R}, I)$), $\mathrm{H10}^{\mathrm{diff}}(R; x)$ is **unconditionally undecidable and $\Sigma^0_1$-hard**, already for first-order algebraic ODEs.*

*Proof.*
Assume $[0, 1] \subseteq I$ (if $I$ is an arbitrary nonempty open interval, pick distinct $a, b \in I \cap \mathbb{Q}$ and apply the affine change of variable $w = (x - a)/(b - a)$). Consider the 3-equation first-order algebraic ODE system over $\mathbb{Z}[x]$:
$$\mathcal{N}(c, u, v): \qquad c' = 0, \qquad x u' = c u, \qquad u - 1 = (x - 1) v.$$
If $c = n \in \mathbb{Z}_{\ge 0}$, then $(u, v) = \bigl(x^n, \sum_{j=0}^{n-1} x^j\bigr) \in \mathbb{Z}[x]^2 \subseteq R^2$ solves $\mathcal{N}(n, u, v)$. Conversely, if $(c, u, v) \in C^\infty(I, \mathbb{R})^3$ solves $\mathcal{N}(c, u, v)$, then $c \equiv \gamma \in \mathbb{R}$ on $[0, 1]$ and $u(1) = 1$. On $(0, 1]$, $(x^{-\gamma} u)' = x^{-\gamma - 1}(x u' - \gamma u) = 0$, so $u(x) = x^\gamma$ on $(0, 1]$. If $\gamma \notin \mathbb{Z}_{\ge 0}$, put $k := \max(0, \lfloor \gamma \rfloor + 1) \in \mathbb{Z}_{\ge 0}$; then $u^{(k)}(x) = \bigl(\prod_{j=0}^{k-1} (\gamma - j)\bigr) x^{\gamma - k}$ has nonzero leading factor and exponent $\gamma - k < 0$, so $|u^{(k)}(x)| \to +\infty$ as $x \to 0^+$, contradicting $u \in C^\infty([0, 1], \mathbb{R})$. Thus $c \in \mathbb{Z}_{\ge 0}$. Encoding each integer unknown $m_j$ of a Diophantine system $G(m_1, \dots, m_s) = 0$ as $c_j^+ - c_j^-$ via two copies of $\mathcal{N}$ reduces $\mathrm{H10}(\mathbb{Z})$ to $\mathrm{H10}^{\mathrm{diff}}(R; x)$, giving $\Sigma^0_1$-hardness by Matiyasevich's theorem. $\blacksquare$

While $\mathrm{H10}^{\mathrm{diff}}(C^\omega(\mathbb{R}); x)$ and $\mathrm{H10}^{\mathrm{diff}}(C^\infty(\mathbb{R}); x)$ are $\Pi^0_2$-hard (via the ODE definition of $\sin(\pi x)$, which has infinitely many zeros), o-minimal rings forbid infinitely many zeros. For global Nash functions $\mathcal{N}(\mathbb{R}) = \mathcal{F}^\infty(\mathbb{R}_{\mathrm{alg}}, \mathbb{R})$, we obtain an exact completeness theorem and a strict arithmetical-hierarchy separation:

**Lemma 1.7 (Effective $C^K$-Rigidity for Algebraic Branches) `[PROVED]`.**
*Let $Q(x, y) \in \mathbb{R}[x, y]$ be a squarefree polynomial of total degree $D \ge 1$ with $\deg_y Q \ge 1$, and let $u \colon \mathbb{R} \to \mathbb{R}$ be a function satisfying $Q(x, u(x)) = 0$ for all $x \in \mathbb{R}$. If $u \in C^{D^3 + 1}(\mathbb{R}, \mathbb{R})$, then $u$ is real-analytic on $\mathbb{R}$ (i.e., $u \in \mathcal{N}(\mathbb{R})$).*

*Proof.*
Write $Q(x, y) = \sum_{j=0}^d a_j(x) y^j$ with $1 \le d \le D$ and $a_d(x) \not\equiv 0$. Setting $w := a_d(x) y$ gives the monic polynomial
$$\widetilde{Q}(x, w) := a_d(x)^{d-1} Q\bigl(x, w/a_d(x)\bigr) = w^d + \sum_{j=0}^{d-1} a_j(x) a_d(x)^{d - 1 - j} w^j \in \mathbb{R}[x, w],$$
which is squarefree in $\mathbb{R}(x)[w]$ (hence its $w$-discriminant $\widetilde{\Delta}(x) := \operatorname{Disc}_w(\widetilde{Q}) \in \mathbb{R}[x]$ is nonzero) and satisfies $\deg_x(\widetilde{Q}) \le d D \le D^2$, whence $\deg_x(\widetilde{\Delta}) \le (2d - 1) D^2 \le 2 D^3$.

Fix any $x_0 \in \mathbb{R}$ and put $t := x - x_0$. Because $\widetilde{Q}$ is monic in $w$ with polynomial coefficients in $t$, every Puiseux root $w_1(t), \dots, w_d(t) \in \bigcup_{q \ge 1} \mathbb{C}[[t^{1/q}]]$ of $\widetilde{Q}(x_0 + t, w) = 0$ has valuation $\operatorname{ord}_t(w_i) \ge 0$, so $\operatorname{ord}_t(w_i - w_j) \ge 0$ for all $i \neq j$, and
$$\operatorname{ord}_t(\widetilde{\Delta}) = \sum_{1 \le i < j \le d} 2 \operatorname{ord}_t(w_i - w_j) \le \deg_x(\widetilde{\Delta}) \le 2 D^3.$$
On $(x_0, x_0 + \varepsilon)$, $u$ is a real Puiseux branch $u_+(t) = \sum_{k=0}^\infty c_k t^{k/q}$ ($q \ge 1$) of $Q(x_0 + t, y) = 0$, which converges for small $t > 0$. If any non-integer exponent occurs in $u_+(t)$ with nonzero coefficient, let $\alpha_0 \notin \mathbb{Z}_{\ge 0}$ be the least such exponent. Since $u \in C^{D^3 + 1}(\mathbb{R}, \mathbb{R})$, we must have $\alpha_0 > D^3 + 1$. A Galois conjugate Puiseux branch $\tilde{u}_+(t)$ over $\mathbb{C}((t^{1/q}))$ then satisfies $\operatorname{ord}_t(u_+ - \tilde{u}_+) = \alpha_0 > D^3 + 1$. Multiplying by $a_d(x_0 + t)$ (which has $\operatorname{ord}_t(a_d) \ge 0$) yields two distinct branches $w_+ = a_d u_+$ and $\tilde{w}_+ = a_d \tilde{u}_+$ of $\widetilde{Q}$ with $\operatorname{ord}_t(w_+ - \tilde{w}_+) \ge \alpha_0 > D^3 + 1$, forcing $\operatorname{ord}_t(\widetilde{\Delta}) \ge 2 \operatorname{ord}_t(w_+ - \tilde{w}_+) > 2 D^3$, contradiction.

Hence $u_+(t) \in \mathbb{R}\{t\}$ is a convergent power series on $(0, \varepsilon)$, and by the same argument $u$ agrees with a convergent power series $u_-(t) \in \mathbb{R}\{t\}$ on $(-\varepsilon, 0)$. Since $u \in C^{D^3 + 1}(\mathbb{R}, \mathbb{R})$, $u_+$ and $u_-$ agree to order $> D^3 + 1$ at $t = 0$. If $u_+ \neq u_-$ as formal power series, then $a_d u_+$ and $a_d u_-$ are distinct branches of $\widetilde{Q}$ with $\operatorname{ord}_t(a_d u_+ - a_d u_-) > D^3 + 1$, again contradicting $\operatorname{ord}_t(\widetilde{\Delta}) \le 2 D^3$. Thus $u_+ = u_-$, so $u$ is real-analytic at $x_0$. Since $x_0 \in \mathbb{R}$ was arbitrary, $u \in \mathcal{N}(\mathbb{R})$. $\blacksquare$

**Theorem 1.8 (Exact $\Sigma^0_1$-Completeness of $\mathrm{H10}^{\mathrm{diff}}(\mathcal{N}(\mathbb{R}); x)$ and Strict Hierarchy Separation) `[PROVED-MOD-CITED]`.**
*The differential Diophantine problem $\mathrm{H10}^{\mathrm{diff}}(\mathcal{N}(\mathbb{R}); x)$ (equivalently $\mathrm{H10}^{\mathrm{diff}}(\mathcal{F}^\infty(\mathbb{R}_{\mathrm{alg}}, \mathbb{R}); x)$) is **$\Sigma^0_1$-complete**. In particular, it is strictly simpler in the arithmetical hierarchy than the $\Pi^0_2$-hard problems $\mathrm{H10}^{\mathrm{diff}}(C^\omega(\mathbb{R}, \mathbb{R}); x)$ and $\mathrm{H10}^{\mathrm{diff}}(C^\infty(\mathbb{R}, \mathbb{R}); x)$.*

*Proof.*
$\Sigma^0_1$-hardness is Theorem 1.6. For $\Sigma^0_1$-membership, let $P(x, \mathbf{u}, \mathbf{u}', \dots, \mathbf{u}^{(r)}) = 0$ be a finite algebraic ODE system over $\mathbb{Z}[x]$ in $m$ unknowns. By Lemma 1.7, a tuple $\mathbf{u} = (u_1, \dots, u_m)$ lies in $\mathcal{N}(\mathbb{R})^m$ and solves $P = 0$ if and only if there exist an integer $D \ge 1$ and semialgebraic formulas $\varphi_1(x, y, \mathbf{b}), \dots, \varphi_m(x, y, \mathbf{b})$ (in $\mathcal{L}_{\mathrm{OR}} = \{+, \cdot, <, 0, 1\}$) such that $\mathrm{RCF} = \mathrm{Th}(\mathbb{R}_{\mathrm{alg}})$ satisfies the first-order sentence asserting the existence of parameters $\mathbf{b}$ and coefficients of squarefree polynomials $Q_1, \dots, Q_m \in \mathbb{R}[x, y]$ of total degree $\le D$ (with $\deg_y Q_j \ge 1$) such that each $\varphi_j(\cdot, \cdot, \mathbf{b})$ is the graph of a $C^K$ function $u_j \colon \mathbb{R} \to \mathbb{R}$ with $K := \max(r, D^3 + 1)$ satisfying $Q_j(x, u_j(x)) = 0$ for all $x \in \mathbb{R}$ and $P(x, \mathbf{u}(x), \dots, \mathbf{u}^{(r)}(x)) = 0$ for all $x \in \mathbb{R}$. (For each fixed finite $K$, $C^K$-regularity and the $K$-th derivative are first-order definable in $\mathrm{RCF}$, and squarefreeness of $Q_j$ of bounded degree $D$ is first-order via $\operatorname{Disc}_y(Q_j) \not\equiv 0$.) Enumerating $(D, \varphi_1, \dots, \varphi_m)$ and deciding each $\mathrm{RCF}$-sentence by Tarski's algorithm places $\mathrm{H10}^{\mathrm{diff}}(\mathcal{N}(\mathbb{R}); x)$ in $\Sigma^0_1$. $\blacksquare$

---

## 2. The Origin-vs.-Infinity Differential Dichotomy: Germs at $0$ vs. Hardy Fields and Transseries $\mathbb{T}_{\mathrm{LE}}$

### 2.1 Plain $\mathrm{H10}$ for O-Minimal Germs at $0 \in \mathbb{R}^n$

For any o-minimal expansion $\mathcal{R}$ of $(\mathbb{R}, +, \cdot)$ and $r \in \{0, 1, \dots, \infty, \omega\}$, let $\mathcal{F}^r(\mathcal{R}, \mathbb{R}^n)_0$ denote the ring of germs at $0 \in \mathbb{R}^n$ of $C^r$ $\mathcal{R}$-definable functions, with coordinate constants $x_1, \dots, x_n$.

**Theorem 2.1 (O-Minimal Germ Dimension-Regularity Dichotomy) `[PROVED-MOD-CITED]`.**
*Let $\mathcal{R}$ be **any** o-minimal expansion of $(\mathbb{R}, +, \cdot)$ (no decidability assumption on $\mathrm{Th}(\mathcal{R})$ needed).*
1. *(Continuous germs)* *$\mathrm{H10}(\mathcal{F}^0(\mathcal{R}, \mathbb{R}^n)_0; x_1, \dots, x_n)$ is **decidable if and only if $n \le 2$**, and **$\Sigma^0_1$-hard** for every $n \ge 3$.*
2. *(Finite-regularity $C^k$ germs)* *For every finite $k \in \mathbb{Z}_{\ge 0}$ and every $n \ge 3$, $\mathrm{H10}(\mathcal{F}^k(\mathcal{R}, \mathbb{R}^n)_0; x_1, \dots, x_n)$ is **undecidable ($\Sigma^0_1$-hard)**.*
3. *(Smooth and analytic germs)* *For every $n \ge 1$, $\mathrm{H10}(\mathcal{F}^\infty(\mathcal{R}, \mathbb{R}^n)_0; x_1, \dots, x_n)$ and $\mathrm{H10}(\mathcal{F}^\omega(\mathcal{R}, \mathbb{R}^n)_0; x_1, \dots, x_n)$ coincide with $\mathrm{H10}(\mathbb{R}[[x_1, \dots, x_n]]; x_1, \dots, x_n)$ and are **unconditionally decidable**.*

*Proof.*
For every $r \in \{0, 1, \dots, \infty, \omega\}$, every semialgebraic $C^r$ germ at $0 \in \mathbb{R}^n$ is $\mathcal{R}$-definable, giving the sandwich
$$\mathrm{SA}^r(\mathbb{R}^n)_0 \subseteq \mathcal{F}^r(\mathcal{R}, \mathbb{R}^n)_0 \subseteq C^r(\mathbb{R}^n)_0.$$
(1) When $n \le 2$, companion-paper Theorem `D:t:germs`(1) shows that a system over $\mathbb{Z}[x_1, \dots, x_n]$ has a solution in $C^0(\mathbb{R}^n)_0$ iff it has a solution in $\mathrm{SA}^0(\mathbb{R}^n)_0$, and this is decidable; the sandwich immediately forces $\mathrm{H10}(\mathcal{F}^0(\mathcal{R}, \mathbb{R}^n)_0; \mathbf{x}) = \mathrm{H10}(C^0(\mathbb{R}^n)_0; \mathbf{x})$.

(2) (and $n \ge 3$ in (1)) For $n \ge 3$ and $0 \le k < \infty$, the cone-construction family in the proof of companion-paper Theorem `D:t:germs`(2) has witnesses $F = |x|^M \Phi(x/|x|)$, $H = |x|^{k+1} g_h(\Phi)^{-1/2}$ built from a Nash null-homotopy $\Phi$ on $S^2$, which are **semialgebraic** $C^k$ germs at $0 \in \mathbb{R}^n$ (hence in $\mathrm{SA}^k(\mathbb{R}^n)_0 \subseteq \mathcal{F}^k(\mathcal{R}, \mathbb{R}^n)_0$), while solvability in $C^k(\mathbb{R}^n)_0$ forces triviality of the word $w$ in the fixed finitely presented group. Thus the sandwich makes $\mathrm{H10}(\mathcal{F}^k(\mathcal{R}, \mathbb{R}^n)_0; \mathbf{x})$ undecidable and $\Sigma^0_1$-hard.

(3) Since $\mathcal{N}(\mathbb{R}^n)_0 \subseteq \mathcal{F}^\omega(\mathcal{R}, \mathbb{R}^n)_0 \subseteq \mathcal{F}^\infty(\mathcal{R}, \mathbb{R}^n)_0 \subseteq C^\infty(\mathbb{R}^n)_0$ and companion-paper Theorem `D:t:germs`(2) proves that solvability in $\mathcal{N}(\mathbb{R}^n)_0$, $C^\omega(\mathbb{R}^n)_0$, $C^\infty(\mathbb{R}^n)_0$, and $\mathbb{R}[[x_1, \dots, x_n]]$ all coincide and are decidable for every $n \ge 1$, the sandwich yields (3). $\blacksquare$

---

### 2.2 Differential Analytic Germs at $0 \in \mathbb{R}$ vs. the Smooth Germ Obstruction

When $\frac{d}{dx}$ is adjoined at $0 \in \mathbb{R}$, the global 3-equation ODE $x u' = c u,\; u - 1 = (x - 1) v$ fails because $x - 1$ is a unit in local germs at $0$. Instead, the **irregular singular Euler ODE** defines $\mathbb{Z}_{\ge 1}$ in just **two equations**:

**Lemma 2.2 (2-Equation Euler ODE Definition of $\mathbb{Z}_{\ge 1}$ in Convergent Germs) `[PROVED]`.**
*Consider the 2-equation first-order linear algebraic ODE system over $\mathbb{Z}[x]$:*
$$\mathcal{E}_{\mathrm{Euler}}(c, u): \qquad c' = 0, \qquad x^2 u' - (1 + c x) u = -x. \tag{2.1}$$
*Let $(R, \frac{d}{dx})$ be **any** differential ring satisfying $\mathbb{Z}[x] \subseteq R \subseteq \mathbb{C}\{x\}$ (in particular $\mathbb{R}\{x\}$, $\mathbb{C}\{x\}$, $\mathcal{N}(\mathbb{R})_0 = \mathcal{F}^\infty(\mathbb{R}_{\mathrm{alg}}, \mathbb{R})_0$, $\mathcal{F}^\infty(\mathbb{R}_{\mathrm{an}}, \mathbb{R})_0$, and $\mathcal{F}^\omega(\mathcal{R}, \mathbb{R})_0$ for every o-minimal expansion $\mathcal{R}$ of $(\mathbb{R}, +, \cdot)$). Then for $c \in R$, there exists $u \in R$ solving $\mathcal{E}_{\mathrm{Euler}}(c, u)$ if and only if $c$ is a constant in $\mathbb{Z}_{\ge 1}$. When $c = m \in \mathbb{Z}_{\ge 1}$, the unique solution is the polynomial*
$$u_m(x) = \sum_{k=1}^{m} \left(\prod_{j=1}^{k-1} (j - m)\right) x^k \in \mathbb{Z}[x] \subseteq R.$$

*Proof.*
If $(c, u) \in \mathbb{C}\{x\}^2$ solves (2.1), then $c \in \mathbb{C}$ is constant. Writing $u(x) = \sum_{k=0}^\infty a_k x^k \in \mathbb{C}\{x\}$ and comparing coefficients of $x^k$ in $x^2 u' - (1 + c x) u = -x$ gives:
- $k = 0$: $-a_0 = 0 \implies a_0 = 0$;
- $k = 1$: $-a_1 - c a_0 = -1 \implies a_1 = 1$;
- $k \ge 2$: $(k - 1 - c) a_{k-1} - a_k = 0 \implies a_k = (k - 1 - c) a_{k-1}$.

By induction, $a_k = \prod_{j=1}^{k-1} (j - c)$ for all $k \ge 1$.
- If $c = m \in \mathbb{Z}_{\ge 1}$, then $a_k = 0$ for all $k \ge m + 1$, so $u = u_m \in \mathbb{Z}[x] \subseteq R$ is a solution.
- If $c \notin \mathbb{Z}_{\ge 1}$, then $a_k \neq 0$ for all $k \ge 1$ and $|a_{k+1}/a_k| = |k - c| \to \infty$ as $k \to \infty$, so $\sum_{k=1}^\infty a_k x^k$ has radius of convergence $0$, contradicting $u \in \mathbb{C}\{x\}$. $\blacksquare$

**Theorem 2.3 (Differential Analytic Germ Sandwich) `[PROVED-MOD-CITED]`.**
*For every differential ring $\mathbb{Z}[x] \subseteq R \subseteq \mathbb{C}\{x\}$—including $\mathbb{R}\{x\}$, $\mathbb{C}\{x\}$, $\mathcal{N}(\mathbb{R})_0 = \mathcal{F}^\infty(\mathbb{R}_{\mathrm{alg}}, \mathbb{R})_0$, $\mathcal{F}^\infty(\mathbb{R}_{\mathrm{an}}, \mathbb{R})_0$, and $\mathcal{F}^\omega(\mathcal{R}, \mathbb{R})_0$ for every o-minimal expansion $\mathcal{R}$ of $(\mathbb{R}, +, \cdot)$—$\mathrm{H10}^{\mathrm{diff}}(R; x)$ is **unconditionally undecidable and $\Sigma^0_1$-hard**.*

*Proof.*
Encode each integer unknown $m_j \in \mathbb{Z}$ of a Diophantine system $G(m_1, \dots, m_s) = 0$ as $c_j^+ - c_j^-$ with $c_j^+, c_j^- \in \mathbb{Z}_{\ge 1}$ via two copies of $\mathcal{E}_{\mathrm{Euler}}$ (Lemma 2.2), and apply Matiyasevich's theorem. (Note that $\mathcal{F}^\infty(\mathbb{R}_{\mathrm{alg}}, \mathbb{R})_0 = \mathcal{N}(\mathbb{R})_0 \subseteq \mathbb{R}\{x\}$ by Lemma 1.7, and $\mathcal{F}^\infty(\mathbb{R}_{\mathrm{an}}, \mathbb{R})_0 = \mathbb{R}\{x\}$ because every $\mathbb{R}_{\mathrm{an}}$-definable germ on $(0, \varepsilon)$ has a convergent Puiseux expansion by Denef–van den Dries 1988.) $\blacksquare$

Crucially, the analytic upper bound $R \subseteq \mathbb{C}\{x\}$ in Lemma 2.2 **cannot** be relaxed to $C^\infty(\mathbb{R})_0$:

**Proposition 2.4 (Smooth Germ Obstruction for the Euler ODE in $C^\infty(\mathbb{R})_0$) `[PROVED]`.**
*For **every** real constant $c \in \mathbb{R}$, the Euler ODE $x^2 u' - (1 + c x) u = -x$ admits a smooth germ solution $u \in C^\infty(\mathbb{R})_0$ (with Taylor series $\sum_{k=1}^\infty \bigl(\prod_{j=1}^{k-1} (j - c)\bigr) x^k$ at $0$).*

*Proof.*
Fix $c \in \mathbb{R}$ and define $u \colon (-1, 1) \to \mathbb{R}$ by
$$u(x) := \begin{cases}
x^c e^{-1/x} \int_x^1 t^{-c-1} e^{1/t} \, dt & \text{if } x \in (0, 1), \\
0 & \text{if } x = 0, \\
(-x)^c e^{-1/x} \int_0^x (-t)^{-c-1} e^{1/t} \, dt & \text{if } x \in (-1, 0),
\end{cases}$$
where the integral on $(-1, 0)$ converges because $e^{1/t} \to 0$ faster than any power of $|t|$ as $t \to 0^-$. Direct differentiation using the integrating factors $\mu_+(x) = x^{-c} e^{1/x}$ on $(0, 1)$ and $\mu_-(x) = (-x)^{-c} e^{1/x}$ on $(-1, 0)$ (both satisfying $\mu_\pm'(x) = -x^{-2}(1 + c x) \mu_\pm(x)$) shows that $x^2 u'(x) - (1 + c x) u(x) = -x$ for all $x \in (-1, 1) \setminus \{0\}$.

Put $a_k := \prod_{j=1}^{k-1} (j - c)$ ($k \ge 1$). For any integer $N > |c| + 2$, let $P_N(x) := \sum_{k=1}^N a_k x^k$ and $R_N(x) := u(x) - P_N(x)$. Since $x^2 P_N' - (1 + c x) P_N = -x + a_{N+1} x^{N+1}$, the remainder satisfies
$$x^2 R_N'(x) - (1 + c x) R_N(x) = -a_{N+1} x^{N+1} \qquad \text{on } (-1, 1) \setminus \{0\}. \tag{2.2}$$
- On $(-1, 0)$, integrating $(\mu_- R_N)' = -a_{N+1} x^{N-1} \mu_-$ from $0$ to $x$ and substituting $s = -1/t$ gives
  $$|R_N(x)| \le |a_{N+1}| (-x)^c e^{-1/x} \int_{-1/x}^\infty s^{-(N+1-c)} e^{-s} \, ds \le |a_{N+1}| (-x)^c e^{-1/x} (-x)^{N+1-c} e^{1/x} = |a_{N+1}| |x|^{N+1}.$$
- On $(0, 1)$, integrating $(\mu_+ R_N)' = -a_{N+1} x^{N-1} \mu_+$ from $x$ to $1$ gives
  $$R_N(x) = x^c e^{-1/x} \Bigl(e R_N(1) + a_{N+1} \int_x^1 t^{N-1-c} e^{1/t} \, dt\Bigr).$$
  Put $\delta_N := \frac{1}{2(N + 1 - c)}$. For $0 < t \le \delta_N$, $\frac{d}{dt}\bigl(-t^{N+1-c} e^{1/t}\bigr) = t^{N-1-c} e^{1/t} (1 - (N + 1 - c) t) \ge \frac{1}{2} t^{N-1-c} e^{1/t}$, so for $0 < x \le \delta_N$, $\int_x^{\delta_N} t^{N-1-c} e^{1/t} \, dt \le 2 x^{N+1-c} e^{1/x}$. Since the remaining term is $O(x^c e^{-1/x}) = o(x^{N+1})$, we obtain $R_N(x) = O(|x|^{N+1})$ as $x \to 0^\pm$.

Differentiating (2.2) inductively shows that for every $k \ge 0$, choosing $N > 2k + |c| + 2$ yields $R_N^{(k)}(x) = O(|x|^{N + 1 - 2k}) \to 0$ as $x \to 0^\pm$, hence $\lim_{x \to 0^\pm} u^{(k)}(x) = P_N^{(k)}(0) = k! a_k$. By induction using the mean value theorem, $u \in C^\infty((-1, 1), \mathbb{R})$ with $u^{(k)}(0) = k! a_k$. $\blacksquare$

---

### 2.3 At $+\infty$: The Hardy-Field & Transseries Dichotomy

For any o-minimal expansion $\mathcal{R}$ of $(\mathbb{R}, +, \cdot)$, the ring $\mathcal{H}(\mathcal{R})$ of germs at $+\infty$ of $\mathcal{R}$-definable functions $(a, +\infty) \to \mathbb{R}$ is a **Hardy field** (every definable function is eventually nonzero or identically $0$, and eventually $C^k$ for every $k$, so $\mathcal{H}(\mathcal{R})$ is a real closed ordered differential field containing $x$ with $x' = 1$).

At $+\infty$, we discover a sharp **internal dichotomy** between polynomially bounded convergent Hardy fields ($\mathcal{H}(\mathbb{R}_{\mathrm{alg}})$, $\mathcal{H}(\mathbb{R}_{\mathrm{an}})$) and Liouville-closed transseries / maximal Hardy fields ($\mathbb{T}_{\mathrm{LE}}$):

**Theorem 2.5 (Convergent Puiseux Hardy-Field Undecidability at $+\infty$) `[PROVED-MOD-CITED]`.**
*Let $\mathcal{P}_{\mathrm{conv}}(\infty) := \bigcup_{q=1}^\infty \mathbb{C}\{x^{-1/q}\}[x^{1/q}]$ be the differential field of convergent Puiseux series at $+\infty$, and let $(R, \frac{d}{dx})$ be **any** differential ring with*
$$\mathbb{Z}[x, x^{-1}] \subseteq R \subseteq \mathcal{P}_{\mathrm{conv}}(\infty)$$
*(in particular, the Hardy fields $\mathcal{H}(\mathbb{R}_{\mathrm{alg}})$ and $\mathcal{H}(\mathbb{R}_{\mathrm{an}})$). Then:*
1. *The 2-equation first-order algebraic ODE system over $\mathbb{Z}[x]$*
   $$\mathcal{E}_\infty(c, u): \qquad c' = 0, \qquad x u' + (x + c) u = 1 \tag{2.3}$$
   *has a solution $u \in R$ if and only if $c \in \mathbb{Z}_{\ge 1}$ (with witness $u_m(x) = \sum_{k=1}^m \bigl(\prod_{j=1}^{k-1} (j - m)\bigr) x^{-k} \in \mathbb{Z}[x^{-1}]$ when $c = m \in \mathbb{Z}_{\ge 1}$). Consequently, $\mathrm{H10}^{\mathrm{diff}}(R; x)$ is **unconditionally undecidable and $\Sigma^0_1$-hard**.*
2. *In $\mathcal{H}(\mathbb{R}_{\mathrm{alg}})$ and $\mathcal{H}(\mathbb{R}_{\mathrm{an}})$, the 3-equation ODE $c' = 0,\; x u' = c u,\; u w = 1$ existentially defines precisely the rational field $\mathbb{Q}$.*

*Proof.*
Note first that $\mathcal{H}(\mathbb{R}_{\mathrm{alg}}) \subseteq \mathcal{H}(\mathbb{R}_{\mathrm{an}}) \subseteq \mathcal{P}_{\mathrm{conv}}(\infty)$: every $\mathbb{R}_{\mathrm{an}}$-definable germ $f(x)$ at $+\infty$ corresponds to the $\mathbb{R}_{\mathrm{an}}$-definable germ $f(1/t)$ on $(0, \varepsilon)$, which has a convergent Puiseux expansion $\sum_{n \ge n_0} b_n t^{n/q}$ (Denef–van den Dries 1988).

(1) For $c = m \in \mathbb{Z}_{\ge 1}$, setting $a_k := \prod_{j=1}^{k-1} (j - m)$ ($1 \le k \le m$) gives $a_1 = 1$, $a_{k+1} = (k - m) a_k$ for $1 \le k < m$, and $(m - m) a_m = 0$, so $u_m(x) = \sum_{k=1}^m a_k x^{-k} \in \mathbb{Z}[x^{-1}] \subseteq R$ satisfies
$$x u_m' + (x + m) u_m = a_1 + \sum_{k=1}^{m-1} \bigl(a_{k+1} + (m - k) a_k\bigr) x^{-k} + (m - m) a_m x^{-m} = 1.$$
Conversely, suppose $(c, u) \in \mathcal{P}_{\mathrm{conv}}(\infty)^2$ solves (2.3). Then $c \in \mathbb{C}$ is constant, and $u(x) = \sum_{n \ge n_0} b_n x^{-n/q}$ ($q \in \mathbb{Z}_{\ge 1}$, $b_{n_0} \neq 0$). Comparing the leading exponent in $x u' + c u + x u = 1$:
- if $n_0 < q$, then $x u$ has leading term $b_{n_0} x^{1 - n_0/q}$ of positive exponent $1 - n_0/q > 0$, which cannot cancel against $x u' + c u$ (exponents $\le -n_0/q$) or $1$, impossible;
- if $n_0 > q$, all terms on the left have strictly negative exponents, contradicting the RHS $1$.

Hence $n_0 = q$ and $b_q = 1$. For every $n > q$, comparing the coefficient of $x^{1 - n/q}$ in $x u' + c u + x u = 1$ yields
$$b_n + \left(c - \frac{n - q}{q}\right) b_{n - q} = 0 \implies b_n = \left(\frac{n - q}{q} - c\right) b_{n - q}.$$
Since $b_r = 0$ for $0 < r < q$, induction gives $b_n = 0$ whenever $q \nmid n$, and $b_{kq} = \prod_{j=1}^{k-1} (j - c)$ for all $k \ge 1$. If $c \notin \mathbb{Z}_{\ge 1}$, then $b_{kq} \neq 0$ for all $k \ge 1$ and $|b_{(k+1)q} / b_{kq}| = |k - c| \to \infty$, so $\sum_{k=1}^\infty b_{kq} x^{-k}$ diverges for every $x$, contradicting $u \in \mathcal{P}_{\mathrm{conv}}(\infty)$. Thus $c \in \mathbb{Z}_{\ge 1}$. Encoding $\mathbb{Z}$ as $\mathbb{Z}_{\ge 1} - \mathbb{Z}_{\ge 1}$ gives $\Sigma^0_1$-hardness by Matiyasevich's theorem.

(2) In $\mathcal{H}(\mathbb{R}_{\mathrm{alg}}) \subseteq \mathcal{H}(\mathbb{R}_{\mathrm{an}})$, if $c = p/q \in \mathbb{Q}$ ($q \ge 1$), then $u = x^{p/q}$ and $w = x^{-p/q}$ are semialgebraic germs at $+\infty$ solving $x u' = c u,\; u w = 1$. Conversely, if $(c, u, w)$ solves the system in $\mathcal{P}_{\mathrm{conv}}(\infty)$, then $u = \sum_{n \ge n_0} b_n x^{-n/q}$ ($b_{n_0} \neq 0$), and comparing the leading exponent $x^{-n_0/q}$ in $x u' = c u$ forces $c = -n_0/q \in \mathbb{Q}$. $\blacksquare$

In stark contrast to Theorem 2.5, passing to the differential field $\mathbb{T}_{\mathrm{LE}}$ of **logarithmic-exponential transseries** (or to any **maximal Hardy field**) restores full decidability:

**Theorem 2.6 (Decidability of $\mathrm{H10}^{\mathrm{diff}}(\mathbb{T}_{\mathrm{LE}}; x)$ and Maximal Hardy Fields) `[PROVED-MOD-CITED]`.**
*Let $\mathbb{T}_{\mathrm{LE}}$ be the ordered differential field of logarithmic-exponential transseries with distinguished element $x > \mathbb{R}$ ($x' = 1$), and let $\mathcal{H}_{\max}$ be any maximal Hardy field containing $x$. Then:*
1. *The full first-order theory $\mathrm{Th}(\mathbb{T}_{\mathrm{LE}}; +, \cdot, \le, \partial, 0, 1, x) = \mathrm{Th}(\mathcal{H}_{\max}; +, \cdot, \le, \partial, 0, 1, x)$ is **decidable**.*
2. *In particular, $\mathrm{H10}^{\mathrm{diff}}(\mathbb{T}_{\mathrm{LE}}; x)$ and $\mathrm{H10}^{\mathrm{diff}}(\mathcal{H}_{\max}; x)$ are **decidable**.*
3. *(Explicit failure of the undecidability gadgets)* *In $\mathbb{T}_{\mathrm{LE}}$, for **every** $\alpha \in \mathbb{R}$, $x u' = \alpha u,\; u w = 1$ is solved by $u = x^\alpha = \exp(\alpha \log x) \in \mathbb{T}_{\mathrm{LE}}^\times$, and $x u' + (x + \alpha) u = 1$ is solved by the divergent transseries $u = \sum_{k=1}^\infty \bigl(\prod_{j=1}^{k-1}(j - \alpha)\bigr) x^{-k} \in \mathbb{R}[[x^{-1}]] \subset \mathbb{T}_{\mathrm{LE}}$ (and every first-order linear ODE $u' + a u = b$ over $\mathbb{T}_{\mathrm{LE}}$ is solvable because $\mathbb{T}_{\mathrm{LE}}$ is Liouville closed).*

*Proof.*
By Aschenbrenner–van den Dries–van der Hoeven (2017, *Asymptotic Differential Algebra and Model Theory of Transseries*, Ch. 16, Thm. 16.6.1 & Cor. 16.6.3), the complete first-order theory $T^{\mathrm{nl}} := \mathrm{Th}(\mathbb{T}_{\mathrm{LE}}; +, \cdot, \le, \partial, 0, 1)$ in the language $\mathcal{L}_{\mathrm{ODF}} = \{+, \cdot, \le, \partial, 0, 1\}$ is axiomatized as the theory of $\omega$-free Newtonian Liouville-closed $H$-fields with small derivation, and is **decidable**. By Aschenbrenner–van den Dries–van der Hoeven (2024, *Maximal Hardy fields*), every maximal Hardy field $\mathcal{H}_{\max}$ is a model of $T^{\mathrm{nl}}$, hence $\mathrm{Th}(\mathcal{H}_{\max}; +, \cdot, \le, \partial, 0, 1) = T^{\mathrm{nl}}$.

To adjoin the constant $x$ (satisfying $x' = 1$), observe that in $\mathbb{T}_{\mathrm{LE}}$ the constant field is $\mathbb{R}$, so the set of elements $t \in \mathbb{T}_{\mathrm{LE}}$ satisfying $t' = 1$ is precisely $\{x + c : c \in \mathbb{R}\}$. For every $c \in \mathbb{R}$, right-composition $\tau_c(f) := f(x + c)$ is an automorphism of the ordered differential field $(\mathbb{T}_{\mathrm{LE}}, +, \cdot, \le, \partial, 0, 1)$ sending $x \mapsto x + c$ (and fixing $\mathbb{R}$ pointwise). Consequently, for every $\mathcal{L}_{\mathrm{ODF}}$-formula $\varphi(t)$ in one free variable,
$$\mathbb{T}_{\mathrm{LE}} \models \varphi(x) \quad \Longleftrightarrow \quad \mathbb{T}_{\mathrm{LE}} \models \exists t \; \bigl(t' = 1 \;\wedge\; \varphi(t)\bigr).$$
(The same holds in any maximal Hardy field $\mathcal{H}_{\max}$, where $f(x) \mapsto f(x + c)$ is likewise an automorphism of $(\mathcal{H}_{\max}, +, \cdot, \le, \partial, 0, 1)$ since $\mathcal{H}_{\max}$ is closed under real translations by maximality: if $f \in \mathcal{H}_{\max}$ then $f(x + c)$ generates a Hardy field with $\mathcal{H}_{\max}$—or even simpler, the $\mathcal{L}_{\mathrm{ODF}}$-sentence $\forall t_1, t_2\; (t_1' = 1 \wedge t_2' = 1 \to (\varphi(t_1) \leftrightarrow \varphi(t_2)))$ holds in $\mathbb{T}_{\mathrm{LE}}$, hence holds in every model of $T^{\mathrm{nl}}$!) Thus $\mathrm{Th}(\mathbb{T}_{\mathrm{LE}}; +, \cdot, \le, \partial, 0, 1, x) = \mathrm{Th}(\mathcal{H}_{\max}; +, \cdot, \le, \partial, 0, 1, x)$ reduces computably to $T^{\mathrm{nl}}$ and is decidable. Parts (2) and (3) follow immediately. $\blacksquare$

---

## 3. Topological Collapse of Transcendental Polynomial Subrings ($\mathbb{R}[x, e^x]$ vs. $\mathcal{F}^0(\mathbb{R}_{\exp}, \mathbb{R})$)

A striking consequence of Pillar 3 (Theorem 1.5) is the sharp divergence between the **Krull dimension** of a polynomial subring generated by transcendental $\mathcal{R}$-definable functions and the **topological dimension** of the ambient 1-dimensional function ring:

**Theorem 3.1 (Krull-Dimension vs. Topological-Dimension Dichotomy on $\mathbb{R}$) `[PROVED-MOD-CITED]`.**
*Let $\mathcal{R}$ be an o-minimal expansion of $(\mathbb{R}, +, \cdot)$ in a computable language $\mathcal{L}$, and let $g_1, \dots, g_k \in \mathcal{F}^0(\mathcal{R}, \mathbb{R})$ ($k \ge 2$) be algebraically independent over $\mathbb{R}$, defined over parameters $\mathbf{a} \in \mathbb{R}^p$ (for example, $g_1(x) = x$, $g_2(x) = e^x$ in $\mathbb{R}_{\exp}$).*
1. *(Polynomial subring — unconditionally $\Sigma^0_1$-complete)* *The subring $\mathbb{R}[g_1, \dots, g_k] \subseteq \mathcal{F}^0(\mathcal{R}, \mathbb{R})$ is isomorphic to $\mathbb{R}[T_1, \dots, T_k]$, and $\mathrm{H10}(\mathbb{R}[g_1, \dots, g_k]; g_1, \dots, g_k)$ is **unconditionally $\Sigma^0_1$-complete**.*
2. *(Ambient continuous o-minimal and $C^0$ rings — decidable)* *Whenever $\mathrm{Th}(\mathcal{R}, \mathbf{a})$ is decidable, $\mathrm{H10}(R; g_1, \dots, g_k)$ is **decidable** for every ring $\mathcal{F}^0(\mathcal{R}, \mathbb{R}) \subseteq R \subseteq C(\mathbb{R}, \mathbb{R})$.*
3. *(Concrete exponential case)* *In the chain $\mathbb{R}[x, e^x] \subsetneq \mathcal{F}^0(\mathbb{R}_{\exp}, \mathbb{R}) \subsetneq C(\mathbb{R}, \mathbb{R})$ with constants $(x, e^x)$:*
   - *$\mathrm{H10}(\mathbb{R}[x, e^x]; x, e^x)$ is **unconditionally $\Sigma^0_1$-complete**;*
   - *$\mathrm{H10}(\mathcal{F}^0(\mathbb{R}_{\exp}, \mathbb{R}); x, e^x) = \mathrm{H10}(C(\mathbb{R}, \mathbb{R}); x, e^x)$ is **decidable conditional on Schanuel's Conjecture**.*

*Proof.*
(1) Algebraic independence of $g_1, \dots, g_k$ over $\mathbb{R}$ gives a ring isomorphism $\mathbb{R}[g_1, \dots, g_k] \cong B[T_k]$ where $B = \mathbb{R}[T_1, \dots, T_{k-1}]$ is an integral domain of characteristic $0$ (with $k - 1 \ge 1$). By Denef (1978, *The Diophantine problem for polynomial rings and fields of rational functions*, Trans. AMS 242), $\mathrm{H10}(B[T_k]; T_k)$—and hence $\mathrm{H10}(\mathbb{R}[T_1, \dots, T_k]; T_1, \dots, T_k)$—is undecidable and $\Sigma^0_1$-hard. For $\Sigma^0_1$-membership, a finite polynomial system over $\mathbb{Z}[T_1, \dots, T_k]$ has a solution in $\mathbb{R}[T_1, \dots, T_k]$ iff for some degree bound $D \in \mathbb{Z}_{\ge 0}$, the unknown real coefficients of $u_j \in \mathbb{R}[T_1, \dots, T_k]_{\le D}$ satisfy the resulting finite polynomial system over $\mathbb{Z}$ in $\mathbb{R}$, which is decidable for each $D$ by Tarski's theorem. Enumerating $D = 0, 1, 2, \dots$ places $\mathrm{H10}(\mathbb{R}[g_1, \dots, g_k]; g_1, \dots, g_k)$ in $\Sigma^0_1$.

(2)–(3) Follow directly from Theorem 1.5(2) (since $\dim \mathbb{R} = 1$) and Macintyre–Wilkie (1996) for $\mathrm{Th}(\mathbb{R}_{\exp})$. $\blacksquare$

---

## 4. Summary Phase Diagram and Open Problems

| Ring / Structure | Domain / Point | Language / Operator | Complexity of $\mathrm{H10}$ / $\mathrm{H10}^{\mathrm{diff}}$ | Theorem |
| :--- | :--- | :--- | :--- | :--- |
| $\mathcal{F}(\mathcal{R}, X) \subseteq R \subseteq \mathbb{R}^X$, $L^\infty(D, \mu)$ | Any $X \subseteq \mathbb{R}^n$, $n \ge 1$ | Plain, $\mathcal{R}$-def. $\mathbf{g}$ | **Decidable** (if $\mathrm{Th}(\mathcal{R}, \mathbf{a})$ dec.) | Thm. 1.2 |
| $\mathcal{F}^r(\mathcal{R}, X)$ ($0 \le r \le \omega$) | Semialg. $X$, $\dim X \ge 2$ | Plain, $x_1, \dots, x_N$ | **$\Sigma^0_1$-hard** (uncond., all $\mathcal{R}$) | Thm. 1.3 |
| $\mathcal{F}^0(\mathcal{R}, X) \subseteq R \subseteq C(X, \mathbb{R})$ | $\mathcal{R}$-def. $X$, $\dim X \le 1$ | Plain, $\mathcal{R}$-def. $\mathbf{g}$ | **Decidable** (if $\mathrm{Th}(\mathcal{R}, \mathbf{a})$ dec.) | Thm. 1.5 |
| $\mathbb{R}[x, e^x]$ vs. $\mathcal{F}^0(\mathbb{R}_{\exp}, \mathbb{R})$ | $X = \mathbb{R}$ | Plain, $(x, e^x)$ | **$\Sigma^0_1$-complete** vs. **Decidable** (cond. Schanuel) | Thm. 3.1 |
| $\mathcal{F}^\infty(\mathcal{R}, I)$, $\mathcal{F}^\omega(\mathcal{R}, I)$ | $I \supseteq [0, 1]$ | $\mathrm{H10}^{\mathrm{diff}}$, $x$ | **$\Sigma^0_1$-hard** (uncond., all $\mathcal{R}$) | Thm. 1.6 |
| $\mathcal{N}(\mathbb{R}) = \mathcal{F}^\infty(\mathbb{R}_{\mathrm{alg}}, \mathbb{R})$ | $\mathbb{R}$ | $\mathrm{H10}^{\mathrm{diff}}$, $x$ | **$\Sigma^0_1$-complete** ($<_{\mathrm{T}}$ $\Pi^0_2$-hard $C^\omega(\mathbb{R})$) | Thm. 1.8 |
| $\mathcal{F}^0(\mathcal{R}, \mathbb{R}^n)_0$ | Germs at $0 \in \mathbb{R}^n$ | Plain, $x_1, \dots, x_n$ | **Decidable iff $n \le 2$** ($\Sigma^0_1$-hard $n \ge 3$) | Thm. 2.1 |
| $\mathcal{F}^\infty(\mathcal{R}, \mathbb{R}^n)_0$, $\mathcal{F}^\omega(\mathcal{R}, \mathbb{R}^n)_0$ | Germs at $0 \in \mathbb{R}^n$ | Plain, $x_1, \dots, x_n$ | **Decidable** (uncond., all $n \ge 1$) | Thm. 2.1 |
| $\mathbb{Z}[x] \subseteq R \subseteq \mathbb{C}\{x\}$ (incl. $\mathcal{F}^\omega(\mathcal{R}, \mathbb{R})_0$) | Germs at $0 \in \mathbb{R}$ | $\mathrm{H10}^{\mathrm{diff}}$, $x$ | **$\Sigma^0_1$-hard** (2-eq. Euler ODE) | Thm. 2.3 |
| $\mathcal{H}(\mathbb{R}_{\mathrm{alg}})$, $\mathcal{H}(\mathbb{R}_{\mathrm{an}})$ | Hardy fields at $+\infty$ | $\mathrm{H10}^{\mathrm{diff}}$, $x$ | **$\Sigma^0_1$-hard** (2-eq. $\infty$-Euler ODE) | Thm. 2.5 |
| $\mathbb{T}_{\mathrm{LE}}$, maximal Hardy fields $\mathcal{H}_{\max}$ | Transseries / $+\infty$ | Full $\mathrm{Th}$ & $\mathrm{H10}^{\mathrm{diff}}$, $x$ | **Decidable** | Thm. 2.6 |

**Open Problem 4.1 (Differential Smooth Germs and Exponential Hardy Fields) `[OPEN]`.**
1. *Is $\mathrm{H10}^{\mathrm{diff}}(C^\infty(\mathbb{R})_0; x)$ decidable or undecidable? (Proposition 2.4 shows that the Euler ODE fails to obstruct $C^\infty(\mathbb{R})_0$, placing it alongside the open problem $\mathrm{H10}^{\mathrm{diff}}(\mathbb{R}[[x]]; x)$.)*
2. *What is the status of $\mathrm{H10}^{\mathrm{diff}}(\mathcal{H}(\mathbb{R}_{\exp}); x)$ and $\mathrm{H10}^{\mathrm{diff}}(\mathcal{H}(\mathbb{R}_{\mathrm{an},\exp}); x)$? (They lie strictly between $\Sigma^0_1$-hard $\mathcal{H}(\mathbb{R}_{\mathrm{an}})$ and decidable $\mathbb{T}_{\mathrm{LE}}$, and unlike $\mathcal{H}(\mathbb{R}_{\mathrm{an}})$, they contain $x^\alpha$ for all $\alpha \in \mathbb{R}$, yet unlike $\mathbb{T}_{\mathrm{LE}}$, they do not contain the exponential integral $\int_x^\infty t^{-1} e^{-t}\, dt$.)*
3. *For $\mathcal{R} = \mathbb{R}_{\exp}$ on $X = \mathbb{R}$, is $\mathrm{H10}^{\mathrm{diff}}(\mathcal{F}^\infty(\mathbb{R}_{\exp}, \mathbb{R}); x)$ $\Sigma^0_1$-complete (conditional on Schanuel's Conjecture), matching Theorem 1.8 for $\mathcal{N}(\mathbb{R})$?*
