# Dimension Thresholds for Formal and Convergent PDEs, Exact $\Sigma^0_1$-Completeness of Algebraic Power Series, and the Sharp Gevrey-Union Collapse

This document establishes four suites of unconditional decidability- and complexity-frontier theorems for algebraic ordinary and partial differential equations over formal, convergent, algebraic, and Gevrey power series rings:

1. **Slashing the Dimension Threshold for Formal PDE $\Pi^0_1$-Completeness to $m = 3$ (Section 1):**
   - Encoding deterministic $2$-counter Minsky machines via slice decompositions $u_q = u_q^{(0)} + z_1 \tilde{u}_q$ ($\partial_1 u_q^{(0)} = 0$) and $u_q = u_q^{[0]} + z_2 \hat{u}_q$ ($\partial_2 u_q^{[0]} = 0$) in $K[[z_1, z_2, t]]$, we prove that **linear first-order PDE systems** over $\mathbb{Z}[z_1, z_2, t]$ (using only $\partial_1, \partial_2$, and not even $\partial_t$) are **$\Pi^0_1$-hard** over **every** field $K$ of characteristic $0$, and across every ring $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^3) \subseteq R \subseteq \mathbb{C}[[z_1, z_2, t]]$.
   - Combined with the $\mathrm{ACF}_0$-compactness $\Pi^0_1$ upper bound, this proves **exact $\Pi^0_1$-completeness** of $\mathrm{H10}^{\mathrm{PDE}}(K[[z_1, \dots, z_m]]; z_1, \dots, z_m)$ for every algebraically closed field $K$ of characteristic $0$ with $\operatorname{trdeg}_{\mathbb{Q}}(K) \ge \aleph_0$ (in particular $K = \mathbb{C}$) and **every $m \ge 3$**—slashing the previous $m \ge 9$ threshold down to $m = 3$ (and leaving $m = 2$ as the unique remaining dimension between decidability at $m = 1$ and $\Pi^0_1$-completeness at $m \ge 3$).

2. **Strict Formal-vs.-Convergent Separation ($\Sigma^0_2$-Hardness) at $m = 3$ (Section 2):**
   - Because the unique formal solution of a non-halting deterministic $2$-counter Minsky machine has coefficients in $\{0, 1\} \subset \mathbb{Q}$ with at most one monomial per $t^n$-slice and counter bounds $0 \le a_n, b_n \le n$, it converges absolutely on the unit polydisc $\mathbb{D}^3$.
   - Coupling the $2$-equation Euler irregular-singularity ODE $z_1^2 \partial_1 v - (1 + k z_1) v = -z_1$ (and its $(N+1)$-equation Gevrey-$s$ generalization) with a **$(\theta_1 - k)$-slice initialization gadget** and a Gödel-encoded $2$-counter simulation (whose coprime factor $r$ in $k = 2^{c_1} 3^{c_2} 5^{c_3} r$ is strictly invariant), we prove **$\Sigma^0_2$-hardness** of $\mathrm{H10}^{\mathrm{PDE}}(R; z_1, \dots, z_m)$ for **every $m \ge 3$**, every finite Gevrey index $s \in [0, \infty)$, and every ring
     $$\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^m) \subseteq R \subseteq \mathbb{C}[[z_1, \dots, z_m]]_s$$
     (including $\mathbb{Q}\{z_1, \dots, z_m\}$, $\mathbb{R}\{z_1, \dots, z_m\}$, $\mathbb{C}\{z_1, \dots, z_m\}$, $\mathcal{O}_{\mathbb{R}}(\mathbb{D}^m)$, and $\mathcal{O}(\mathbb{D}^m)$). Thus convergent and finite-Gevrey PDE solvability are **strictly harder** than formal PDE solvability already at $m = 3$.

3. **The Two-Variable Frontier $m = 2$: $\mathrm{co\text{-}H10}_2(\mathbb{Z})$-Hardness and Structural Obstructions (Section 3):**
   - At the sole remaining dimension $m = 2$, we prove that the complement of $2$-variable Diophantine solvability over $\mathbb{Z}$ ($\mathrm{co\text{-}H10}_2(\mathbb{Z})$) many-one reduces to **single-equation linear PDE solvability** in $K[[z_1, z_2]]$ for every field $K$ of characteristic $0$ (and across $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^2) \subseteq R \subseteq \mathbb{C}[[z_1, z_2]]$). Hence deciding $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, z_2]]; z_1, z_2)$ would immediately resolve the open problem of deciding arbitrary $2$-variable Diophantine equations over $\mathbb{Z}$.
   - We also isolate the two exact obstructions to lifting the $m = 3$ Minsky encoding to $m = 2$: the **backward-ghost obstruction** (dropping $t$ admits spurious formal solutions coming from $\infty$) and the **Hadamard-vs.-Cauchy obstruction** (encoding a tape or second counter in coefficients requires pointwise $t^n$-multiplication).

4. **Exact Complexity of the One-Variable Power Series Hierarchy and the Sharp Gevrey-Union Collapse (Section 4):**
   - **Exact $\Sigma^0_1$-completeness of algebraic power series:** Using Hensel lifting and an explicit Cayley–Hamilton $z$-degree bound, we prove that $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_{\mathrm{alg}}; z)$, $\mathrm{H10}^{\mathrm{diff}}(\mathbb{R}[[z]]_{\mathrm{alg}}; z)$, and $\mathrm{H10}^{\mathrm{diff}}(\mathbb{Q}[[z]]_{\mathrm{alg}}; z)$ are **exact $\Sigma^0_1$-complete**.
   - **$\Sigma^1_1$ upper bounds:** For every $m \ge 1$ and every rational $s \ge 0$, $\mathrm{H10}^{\mathrm{PDE}}(R; z_1, \dots, z_m) \in \Sigma^1_1$ for $R \in \{\mathbb{C}\{z_1, \dots, z_m\}, \mathbb{R}\{z_1, \dots, z_m\}, \mathcal{O}(\mathbb{D}^m), \mathcal{O}_{\mathbb{R}}(\mathbb{D}^m), \mathbb{C}[[z_1, \dots, z_m]]_s, \mathbb{R}[[z_1, \dots, z_m]]_s, \mathbb{C}[[z_1, \dots, z_m]]_{\mathrm{Gev}}\}$.
   - **Sharp Gevrey-Union Collapse (Decidability of $\mathbb{C}[[z]]_{\mathrm{Gev}}$):** Proving a self-contained **Single-Equation Formal Lifting Lemma** (via the indicial polynomial of the linearization) and combining it with Ritt's characteristic-set theorem and **Maillet's theorem (1903) / Malgrange (1989)**, we prove that a finite system of algebraic ODEs over $\mathbb{C}[z]$ is solvable in $\mathbb{C}[[z]]$ **if and only if** it is solvable in $\mathbb{C}[[z]]_{\mathrm{D\text{-}alg}}$ **if and only if** it is solvable in the Gevrey union $\mathbb{C}[[z]]_{\mathrm{Gev}} := \bigcup_{s < \infty} \mathbb{C}[[z]]_s$. By Denef–Lipshitz (1984), **$\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_{\mathrm{Gev}}; z)$ and $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_{\mathrm{D\text{-}alg}}; z)$ are decidable**—even though $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_s; z)$ is undecidable and $\Sigma^0_1$-hard for **every** finite $s \in [0, \infty)$!

Status tags denote:
- **`[PROVED]`**: proved completely and self-containedly herein;
- **`[PROVED-MOD-CITED]`**: proved completely herein modulo explicitly named published theorems (Minsky (1961), Matiyasevich / DPRM, Denef–Lipshitz (1984), Ritt–Kolchin characteristic-set theory, and Maillet (1903) / Malgrange (1989));
- **`[OPEN]`**: open problem.

---

## 0. Notation and Preliminaries

For $m \ge 1$, let $\mathbb{D}^m := \{z \in \mathbb{C}^m : |z_j| < 1 \text{ for all } 1 \le j \le m\}$ be the open unit polydisc, and define
$$\mathcal{O}_{\mathbb{R}}(\mathbb{D}^m) := \{f \in \mathcal{O}(\mathbb{D}^m) : f(\mathbb{D}^m \cap \mathbb{R}^m) \subseteq \mathbb{R}\}, \qquad \mathcal{O}_{\mathbb{Q}}(\mathbb{D}^m) := \mathcal{O}(\mathbb{D}^m) \cap \mathbb{Q}[[z_1, \dots, z_m]].$$
For $s \in [0, \infty)$, let $\mathbb{C}[[z_1, \dots, z_m]]_s$ be the partial differential ring of **Gevrey-$s$ power series**:
$$\mathbb{C}[[z_1, \dots, z_m]]_s := \Bigl\{\sum_{\alpha \in \mathbb{Z}_{\ge 0}^m} a_\alpha \mathbf{z}^\alpha \in \mathbb{C}[[z_1, \dots, z_m]] : \exists C, A > 0,\; \forall \alpha \in \mathbb{Z}_{\ge 0}^m,\; |a_\alpha| \le C A^{|\alpha|} (|\alpha|!)^s\Bigr\},$$
where $|\alpha| = \alpha_1 + \dots + \alpha_m$. In particular, $\mathbb{C}[[z_1, \dots, z_m]]_0 = \mathbb{C}\{z_1, \dots, z_m\}$ is the ring of convergent power series germs at $0$. Let $\mathbb{C}[[z]]_{\mathrm{Gev}} := \bigcup_{s \in [0, \infty)} \mathbb{C}[[z]]_s$ be the union of all finite Gevrey classes, let $\mathbb{C}[[z]]_{\mathrm{alg}}$ be the ring of formal power series algebraic over $\mathbb{C}(z)$, and let $\mathbb{C}[[z]]_{\mathrm{D\text{-}alg}}$ be the ring of formal power series differentially algebraic over $\mathbb{C}(z)$ (i.e., satisfying some nontrivial algebraic ODE over $\mathbb{C}[z]$). Write $\theta_j := z_j \partial_j$.

For any partial differential ring $(R, \partial_1, \dots, \partial_m)$ with distinguished elements $z_1, \dots, z_m$ satisfying $\partial_i z_j = \delta_{ij}$, denote by $\mathrm{H10}^{\mathrm{PDE}}(R; z_1, \dots, z_m)$ (or $\mathrm{H10}^{\mathrm{diff}}(R; z)$ when $m = 1$) the existential solvability problem for finite systems of algebraic PDEs over $\mathbb{Z}[z_1, \dots, z_m]$ with solutions in $R$.

We recall two facts used as inputs in Sections 1–2:
- **($\mathrm{ACF}_0$-Compactness $\Pi^0_1$ Upper Bound):** For every algebraically closed field $K$ of characteristic $0$ with $\operatorname{trdeg}_{\mathbb{Q}}(K) \ge \aleph_0$ (in particular $K = \mathbb{C}$) and every $m \ge 1$, a finite system of algebraic PDEs over $\mathbb{Z}[z_1, \dots, z_m]$ is solvable in $K[[z_1, \dots, z_m]]$ if and only if it is solvable modulo $(z_1, \dots, z_m)^M$ for every $M \ge 1$; hence $\mathrm{H10}^{\mathrm{PDE}}(K[[z_1, \dots, z_m]]; \mathbf{z}) \in \Pi^0_1$.
- **(Euler Irregular-Singularity Gevrey Sandwich):** For every integer $N \ge 1$, the $(N+1)$-equation first-order linear ODE system over $\mathbb{Z}[z]$
  $$\mathcal{E}_N(c, v_0, \dots, v_{N-1}): \qquad c' = 0, \qquad z v_j' = v_{j+1} \;\; (0 \le j \le N - 2), \qquad z^2 v_{N-1}' - c z v_{N-1} - v_0 = -z \tag{0.1}$$
  has a solution $(v_0, \dots, v_{N-1}) \in R^N$ in any differential ring $\mathbb{Z}[z] \subseteq R \subseteq \mathbb{C}[[z]]_s$ with $0 \le s < N$ if and only if $c \equiv k \in \mathbb{Z}_{\ge 1}$, in which case the unique solution is a tuple of polynomials $v_0, \dots, v_{N-1} \in \mathbb{Z}[z]$ (for $N = 1$, this is the $2$-equation system $c' = 0$, $z^2 v' - (1 + c z) v = -z$ valid for all $0 \le s < 1$, in particular $\mathbb{C}\{z\}$).

---

## 1. Exact $\Pi^0_1$-Completeness of Formal PDEs in Three Variables ($m = 3$)

A **deterministic $2$-counter Minsky machine** $M$ consists of a finite set of states $Q = \{1, 2, \dots, S\}$ with start state $q_{\mathrm{start}} = 1$ and halt state $q_{\mathrm{halt}} = S$, where each non-halting state $q \in \{1, \dots, S - 1\}$ is assigned one of four instruction types acting on counter pairs $(a, b) \in \mathbb{Z}_{\ge 0}^2$:
- $\mathrm{INC}_1(q \to q')$: $(q, a, b) \mapsto (q', a + 1, b)$;
- $\mathrm{INC}_2(q \to q')$: $(q, a, b) \mapsto (q', a, b + 1)$;
- $\mathrm{DEC}_1(q \to q_{\mathrm{pos}}, q_{\mathrm{zero}})$: if $a > 0$, $(q, a, b) \mapsto (q_{\mathrm{pos}}, a - 1, b)$; if $a = 0$, $(q, 0, b) \mapsto (q_{\mathrm{zero}}, 0, b)$;
- $\mathrm{DEC}_2(q \to q_{\mathrm{pos}}, q_{\mathrm{zero}})$: if $b > 0$, $(q, a, b) \mapsto (q_{\mathrm{pos}}, a, b - 1)$; if $b = 0$, $(q, a, 0) \mapsto (q_{\mathrm{zero}}, a, 0)$.

### 1.1 Slice Decomposition in Characteristic $0$

**Lemma 1.1 (Unique Slice Decomposition in Characteristic $0$) `[PROVED]`.**
*Let $K$ be any field of characteristic $0$. For every $f \in K[[z_1, z_2, t]]$, there exist unique $f^{(0)}, \tilde{f} \in K[[z_1, z_2, t]]$ such that*
$$\partial_1 f^{(0)} = 0 \qquad \text{and} \qquad f = f^{(0)} + z_1 \tilde{f}. \tag{1.1}$$
*Explicitly, if $f = \sum_{a, b, n \ge 0} c_{a, b, n} z_1^a z_2^b t^n$, then $f^{(0)} = \sum_{b, n \ge 0} c_{0, b, n} z_2^b t^n$ and $\tilde{f} = \sum_{a \ge 1, b, n \ge 0} c_{a, b, n} z_1^{a-1} z_2^b t^n$. In particular, extraction of the $t^n$-coefficient $[t^n] \in K[[z_1, z_2]]$ commutes with $f \mapsto f^{(0)}$ and $f \mapsto \tilde{f}$. Symmetrically, there exist unique $f^{[0]}, \hat{f} \in K[[z_1, z_2, t]]$ with $\partial_2 f^{[0]} = 0$ and $f = f^{[0]} + z_2 \hat{f}$.*

*Proof.*
Since $\operatorname{char} K = 0$, $\partial_1(\sum d_{a, b, n} z_1^a z_2^b t^n) = \sum_{a \ge 1} a d_{a, b, n} z_1^{a-1} z_2^b t^n = 0$ holds if and only if $d_{a, b, n} = 0$ for all $a \ge 1$, i.e. $f^{(0)} \in K[[z_2, t]]$. Setting $z_1 = 0$ in $f = f^{(0)} + z_1 \tilde{f}$ forces $f^{(0)} = \sum_{b, n \ge 0} c_{0, b, n} z_2^b t^n$. Then $z_1 \tilde{f} = f - f^{(0)} = z_1 \sum_{a \ge 1, b, n \ge 0} c_{a, b, n} z_1^{a-1} z_2^b t^n$, and since $K[[z_1, z_2, t]]$ is an integral domain, $\tilde{f}$ is uniquely determined by the stated formula. The symmetric claim for $(z_2, \partial_2)$ is identical. $\blacksquare$

*Remark 1.2 (Necessity of $\operatorname{char} K = 0$).* If $\operatorname{char} K = p > 0$, then $\ker(\partial_1) = K[[z_1^p, z_2, t]]$, so the decomposition (1.1) fails to be unique (e.g. $z_1^p = z_1^p + z_1 \cdot 0 = 0 + z_1 \cdot z_1^{p-1}$).

### 1.2 The Three-Variable Linear First-Order Minsky PDE System

Given a deterministic $2$-counter Minsky machine $M$ with states $Q = \{1, \dots, S\}$, define the finite system $\mathcal{M}_M$ of **linear first-order PDEs** over $\mathbb{Z}[z_1, z_2, t]$ (using only $\partial_1, \partial_2$, and no $\partial_t$) in unknowns $u_1, \dots, u_S$ together with slice auxiliaries $(u_q^{(0)}, \tilde{u}_q)$ for each $\mathrm{DEC}_1$ state $q$ and $(u_q^{[0]}, \hat{u}_q)$ for each $\mathrm{DEC}_2$ state $q$:

1. **Slice decompositions:**
   - For each $q$ of type $\mathrm{DEC}_1$: $\partial_1 u_q^{(0)} = 0$ and $u_q = u_q^{(0)} + z_1 \tilde{u}_q$.
   - For each $q$ of type $\mathrm{DEC}_2$: $\partial_2 u_q^{[0]} = 0$ and $u_q = u_q^{[0]} + z_2 \hat{u}_q$.
2. **Transition balance equations:** For each $r \in \{1, \dots, S\}$, define the incoming transition sum
   $$\mathrm{In}_M(r) := \sum_{\mathrm{INC}_1(q \to r)} t z_1 u_q + \sum_{\mathrm{INC}_2(q \to r)} t z_2 u_q + \sum_{\mathrm{DEC}_1(q \to r, \cdot)} t \tilde{u}_q + \sum_{\mathrm{DEC}_1(q \to \cdot, r)} t u_q^{(0)} + \sum_{\mathrm{DEC}_2(q \to r, \cdot)} t \hat{u}_q + \sum_{\mathrm{DEC}_2(q \to \cdot, r)} t u_q^{[0]}, \tag{1.2}$$
   and impose
   $$u_1 = 1 + \mathrm{In}_M(1), \qquad u_r = \mathrm{In}_M(r) \quad (2 \le r \le S). \tag{1.3}$$
3. **Non-halting equation:**
   $$u_S = 0. \tag{1.4}$$

**Theorem 1.3 (Exact $\Pi^0_1$-Completeness of Formal PDEs for Every $m \ge 3$) `[PROVED-MOD-CITED]`.**
1. *(Characteristic-$0$ Linear First-Order PDE Encoding `[PROVED]`)* *For every deterministic $2$-counter Minsky machine $M$ and every field $K$ of characteristic $0$, the linear first-order PDE system $\mathcal{M}_M$ has a solution in $K[[z_1, z_2, t]]$ if and only if $M$ started in $(1, 0, 0)$ never halts. Whenever $M$ never halts, the unique formal solution has Taylor coefficients in $\{0, 1\} \subset \mathbb{Q}$ and converges absolutely on $\mathbb{D}^3$, hence belongs to $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^3)$.*
2. *(Universal $\Pi^0_1$-Hardness at $m = 3$ `[PROVED-MOD-CITED]`)* *For every $m \ge 3$, linear first-order PDE solvability (and single-equation nonlinear first-order PDE solvability) over $\mathbb{Z}[z_1, \dots, z_m]$ is **$\Pi^0_1$-hard** in $K[[z_1, \dots, z_m]]$ for every field $K$ of characteristic $0$, and in every partial differential ring $R$ with $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^m) \subseteq R \subseteq \mathbb{C}[[z_1, \dots, z_m]]$.*
3. *(Exact $\Pi^0_1$-Completeness for $m \ge 3$ `[PROVED-MOD-CITED]`)* *For every algebraically closed field $K$ of characteristic $0$ with $\operatorname{trdeg}_{\mathbb{Q}}(K) \ge \aleph_0$ (in particular $K = \mathbb{C}$) and every $m \ge 3$, $\mathrm{H10}^{\mathrm{PDE}}(K[[z_1, \dots, z_m]]; z_1, \dots, z_m)$ is **exact $\Pi^0_1$-complete**.*

*Proof.*
(1) Let $(q_n, a_n, b_n)$ ($n \ge 0$) denote the deterministic configuration sequence of $M$ starting from $(q_0, a_0, b_0) = (1, 0, 0)$ (defined for all $n \ge 0$ if $M$ never halts, or for $0 \le n \le N$ if $M$ first enters $q_N = S$ at step $N \ge 1$).

Consider any solution of (1)–(2) (without yet imposing $u_S = 0$) in $K[[z_1, z_2, t]]$. We prove by induction on $n$ that as long as $q_0, \dots, q_{n-1} \neq S$ (for $n \ge 0$),
$$[t^n] u_r = \begin{cases} z_1^{a_n} z_2^{b_n} & \text{if } r = q_n, \\ 0 & \text{if } r \neq q_n. \end{cases} \tag{1.5}$$
- *Base case $n = 0$:* Every term in $\mathrm{In}_M(r)$ is divisible by $t$, so $[t^0] \mathrm{In}_M(r) = 0$ for all $r$. Equation (1.3) gives $[t^0] u_1 = 1 = z_1^0 z_2^0$ and $[t^0] u_r = 0$ for $r \neq 1$.
- *Inductive step:* Assume (1.5) holds at step $n$ and $q_n \neq S$. By Lemma 1.1, for every $q \neq q_n$, $[t^n] u_q = 0$ forces $[t^n] u_q^{(0)} = [t^n] \tilde{u}_q = 0$ (when $q$ is $\mathrm{DEC}_1$) and $[t^n] u_q^{[0]} = [t^n] \hat{u}_q = 0$ (when $q$ is $\mathrm{DEC}_2$). Thus only state $q = q_n$ contributes to $[t^{n+1}] \mathrm{In}_M(r)$:
  - If $\mathrm{INC}_1(q_n \to q_{n+1})$, then $[t^{n+1}](t z_1 u_{q_n}) = z_1^{a_n + 1} z_2^{b_n} = z_1^{a_{n+1}} z_2^{b_{n+1}}$.
  - If $\mathrm{INC}_2(q_n \to q_{n+1})$, then $[t^{n+1}](t z_2 u_{q_n}) = z_1^{a_n} z_2^{b_n + 1} = z_1^{a_{n+1}} z_2^{b_{n+1}}$.
  - If $\mathrm{DEC}_1(q_n \to q_{\mathrm{pos}}, q_{\mathrm{zero}})$: by Lemma 1.1 applied to $[t^n] u_{q_n} = z_1^{a_n} z_2^{b_n}$, when $a_n > 0$ we have $[t^n] u_{q_n}^{(0)} = 0$ and $[t^n] \tilde{u}_{q_n} = z_1^{a_n - 1} z_2^{b_n}$ (so $q_{\mathrm{pos}} = q_{n+1}$ receives $z_1^{a_{n+1}} z_2^{b_{n+1}}$ and $q_{\mathrm{zero}}$ receives $0$); when $a_n = 0$ we have $[t^n] u_{q_n}^{(0)} = z_2^{b_n}$ and $[t^n] \tilde{u}_{q_n} = 0$ (so $q_{\mathrm{zero}} = q_{n+1}$ receives $z_1^{a_{n+1}} z_2^{b_{n+1}}$ and $q_{\mathrm{pos}}$ receives $0$).
  - The $\mathrm{DEC}_2$ case is symmetric.

  Because the machine is deterministic, no other state contributes to $[t^{n+1}] \mathrm{In}_M(r)$, establishing (1.5) at $n + 1$.

Now evaluate the halting condition (1.4):
- If $M$ **halts** at a first step $N \ge 1$ ($q_N = S$, $q_0, \dots, q_{N-1} \neq S$), then (1.5) forces $[t^N] u_S = z_1^{a_N} z_2^{b_N} \neq 0$, contradicting $u_S = 0$. Hence $\mathcal{M}_M$ has no solution in $K[[z_1, z_2, t]]$.
- If $M$ **never halts** ($q_n \neq S$ for all $n \ge 0$), then (1.5) defines a unique formal solution of (1)–(3) in $K[[z_1, z_2, t]]$, given explicitly by
  $$u_r(z_1, z_2, t) = \sum_{\substack{n \ge 0 \\ q_n = r}} z_1^{a_n} z_2^{b_n} t^n \qquad (1 \le r \le S), \tag{1.6}$$
  with $u_S = 0$ identically, and with slice auxiliaries $u_q^{(0)}, \tilde{u}_q, u_q^{[0]}, \hat{u}_q$ given by the corresponding sub-sums (and shifted exponents $a_n - 1$ or $b_n - 1$). Since $a_0 = b_0 = 0$ and each transition changes $a, b$ by at most $1$, we have $0 \le a_n, b_n \le n$ for all $n \ge 0$. For every $(z_1, z_2, t) \in \mathbb{D}^3$,
  $$\sum_{n=0}^\infty |z_1|^{a_n} |z_2|^{b_n} |t|^n \le \sum_{n=0}^\infty |t|^n = \frac{1}{1 - |t|} < \infty,$$
  so every $u_r$ and every slice auxiliary converges absolutely on $\mathbb{D}^3$ with coefficients in $\{0, 1\} \subset \mathbb{Q}$, hence belongs to $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^3)$.

(2) By Minsky's theorem (1961), the non-halting problem for deterministic $2$-counter Minsky machines started on $(1, 0, 0)$ is $\Pi^0_1$-complete. Viewing $\mathcal{M}_M$ as a PDE system in $m \ge 3$ variables (with $z_3 = t$ and $z_4, \dots, z_m$ unused) gives $\Pi^0_1$-hardness for linear first-order PDE systems in $K[[z_1, \dots, z_m]]$ and across $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^m) \subseteq R \subseteq \mathbb{C}[[z_1, \dots, z_m]]$. Since $t$ is prime in $K[[z_1, \dots, z_m]]$ (so $A^2 - t B^2 = 0 \iff A = B = 0$), iterated binary collapse reduces $\mathcal{M}_M$ to a single nonlinear first-order algebraic PDE over $\mathbb{Z}[z_1, \dots, z_m]$.

(3) Combine (2) with the $\mathrm{ACF}_0$-compactness $\Pi^0_1$ upper bound recalled in Section 0. $\blacksquare$

---

## 2. Strict Formal-vs.-Convergent Separation ($\Sigma^0_2$-Hardness) at $m = 3$

We now lift the $3$-variable Minsky PDE system to **$\Sigma^0_2$-hardness** for convergent and finite-Gevrey power series germs in $m \ge 3$ variables. A key subtlety in local germs $\mathbb{C}\{z_1, z_2, t\}$ is that one cannot evaluate at $z_1 = 1$ to normalize $z_1^k$; we bypass this completely using a **$(\theta_1 - k)$-slice initialization gadget** and a **coprime-invariant Gödel encoding** of $2$-counter machines.

### 2.1 The $(\theta_1 - k)$-Slice Initialization Gadget

**Lemma 2.1 (Loading an Existential Integer Parameter $k \in \mathbb{Z}_{\ge 1}$ in Local Germs) `[PROVED]`.**
*Let $K$ be a field of characteristic $0$, let $k \in \mathbb{Z}_{\ge 1}$, and consider the three first-order algebraic PDEs in unknowns $(u_0, u_0^{(=k)}, \tilde{u}_0)$ over $\mathbb{Z}[z_1, z_2, t, k]$:*
$$u_0 = 1 + t z_1 (u_0 - u_0^{(=k)}), \qquad u_0 = u_0^{(=k)} + (z_1 \partial_1 - k) \tilde{u}_0, \qquad (z_1 \partial_1 - k) u_0^{(=k)} = 0. \tag{2.1}$$
*Then for every solution $(u_0, u_0^{(=k)}, \tilde{u}_0) \in K[[z_1, z_2, t]]^3$ of (2.1),*
$$u_0 = \sum_{n=0}^k t^n z_1^n \qquad \text{and} \qquad u_0^{(=k)} = t^k z_1^k.$$
*Conversely, $(u_0, u_0^{(=k)}, \tilde{u}_0) = \bigl(\sum_{n=0}^k t^n z_1^n,\; t^k z_1^k,\; \sum_{n=0}^{k-1} \frac{1}{n - k} t^n z_1^n\bigr) \in \mathbb{Q}[z_1, t]^3 \subset \mathcal{O}_{\mathbb{Q}}(\mathbb{D}^3)^3$ solves (2.1).*

*Proof.*
For any $f = \sum_{a, b, n \ge 0} c_{a, b, n} z_1^a z_2^b t^n \in K[[z_1, z_2, t]]$, we have $(z_1 \partial_1 - k) f = \sum_{a, b, n \ge 0} (a - k) c_{a, b, n} z_1^a z_2^b t^n$.
- From $(z_1 \partial_1 - k) u_0^{(=k)} = 0$ and $\operatorname{char} K = 0$, every nonzero monomial $z_1^a z_2^b t^n$ in $u_0^{(=k)}$ has $a = k$.
- From $u_0 - u_0^{(=k)} = (z_1 \partial_1 - k) \tilde{u}_0$, the $z_1^k$-slice of $u_0 - u_0^{(=k)}$ vanishes identically.

Hence, for every $n \ge 0$, $[t^n] u_0^{(=k)}$ is uniquely determined as the $z_1^k$-slice of $[t^n] u_0$, and $[t^n](u_0 - u_0^{(=k)})$ is uniquely determined as the sum of all $z_1^a$-terms of $[t^n] u_0$ with $a \neq k$. Inducting on $n \ge 0$ in $u_0 = 1 + t z_1 (u_0 - u_0^{(=k)})$:
- $[t^0] u_0 = 1 = z_1^0$; since $k \ge 1$, $[t^0] u_0^{(=k)} = 0$ and $[t^0](u_0 - u_0^{(=k)}) = 1$.
- For $0 \le n < k$: $[t^n] u_0 = z_1^n$ gives $[t^n] u_0^{(=k)} = 0$ and $[t^{n+1}] u_0 = z_1^{n+1}$.
- At $n = k$: $[t^k] u_0 = z_1^k$ gives $[t^k] u_0^{(=k)} = z_1^k$ and $[t^k](u_0 - u_0^{(=k)}) = 0$.
- For all $n > k$: $[t^n] u_0 = 0$ and $[t^n] u_0^{(=k)} = 0$.

Thus $u_0 = \sum_{n=0}^k t^n z_1^n$ and $u_0^{(=k)} = t^k z_1^k$. The converse is immediate since $(z_1 \partial_1 - k) \sum_{n=0}^{k-1} \frac{1}{n-k} t^n z_1^n = \sum_{n=0}^{k-1} t^n z_1^n = u_0 - u_0^{(=k)}$. $\blacksquare$

### 2.2 Coprime-Invariant $2$-Counter Simulation and $\Sigma^0_2$-Hardness at $m = 3$

**Lemma 2.2 (Coprime-Invariant $2$-Counter Machine Reduction for $\Sigma^0_2$ Sets) `[PROVED-MOD-CITED]`.**
*For every $\Sigma^0_2$ set $A \subseteq \mathbb{N}$, there is a computable map sending $e \in \mathbb{N}$ to a deterministic $2$-counter Minsky machine $M_e^{(2)}$ such that*
$$e \in A \iff \exists k \in \mathbb{Z}_{\ge 1},\; \bigl(M_e^{(2)} \text{ started in } (1, k, 0) \text{ never halts}\bigr). \tag{2.2}$$

*Proof.*
Since $A \in \Sigma^0_2$, there is a c.e. set $W \subseteq \mathbb{N} \times \mathbb{Z}_{\ge 1}$ such that $e \in A \iff \exists m \in \mathbb{Z}_{\ge 1}\, ((e, m) \notin W)$. By Minsky's theorem (1961), for each $e \in \mathbb{N}$ we effectively construct a deterministic $3$-counter Minsky machine $M_e^{(3)}$ on counters $(c_1, c_2, c_3)$ that: (i) zeroes $c_2$ and $c_3$; (ii) halts immediately if $c_1 = 0$; (iii) otherwise searches for a witness that $(e, c_1) \in W$, halting if and only if $(e, c_1) \in W$.

Now compile $M_e^{(3)}$ into a deterministic $2$-counter Minsky machine $M_e^{(2)}$ on counters $(a, b)$ using Minsky's Gödel encoding $a = 2^{c_1} 3^{c_2} 5^{c_3} r$ (with $b = 0$ between simulated steps):
- To increment $c_j$ (associated prime $p_j \in \{2, 3, 5\}$): empty $a$ into $b$ adding $p_j$ to $b$ per decrement of $a$, then move $b$ back to $a$ one-for-one, sending $(a, 0) \mapsto (p_j a, 0)$.
- To test whether $c_j = 0$ and decrement $c_j$ when $c_j > 0$: subtract $p_j$ from $a$ cyclically using $p_j$ states, incrementing $b$ after each full block of $p_j$ decrements. If $a$ hits $0$ at residue $0$, move $b$ back to $a$ (yielding $(a/p_j, 0)$) and take the $c_j > 0$ branch; if $a$ hits $0$ at residue $i \in \{1, \dots, p_j - 1\}$, add $i$ to $a$ and move $b$ back to $a$ multiplying by $p_j$ (restoring $(a, 0)$) and take the $c_j = 0$ branch.

For any $k \in \mathbb{Z}_{\ge 1}$, write $k = 2^{c_1} 3^{c_2} 5^{c_3} r$ with $\gcd(r, 30) = 1$, where $c_1 = v_2(k)$. Since $p_j \mid (2^{c_1} 3^{c_2} 5^{c_3} r) \iff c_j > 0$ and multiplying/dividing by $p_j$ preserves $r$, the coprime factor $r$ is completely invariant and invisible to every step of $M_e^{(2)}$. Thus $M_e^{(2)}$ started on $(1, k, 0)$ never halts if and only if $v_2(k) \ge 1$ and $(e, v_2(k)) \notin W$. Taking $k = 2^m$ (for $\Rightarrow$) and $m = v_2(k)$ (for $\Leftarrow$) yields (2.2). $\blacksquare$

**Theorem 2.3 ($\Sigma^0_2$-Hardness of Convergent and Finite-Gevrey PDEs for Every $m \ge 3$) `[PROVED-MOD-CITED]`.**
*Let $m \ge 3$ and $s \in [0, \infty)$. For every partial differential ring $R$ with*
$$\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^m) \subseteq R \subseteq \mathbb{C}[[z_1, \dots, z_m]]_s$$
*(in particular, $\mathbb{Q}\{z_1, \dots, z_m\}$, $\mathbb{R}\{z_1, \dots, z_m\}$, $\mathbb{C}\{z_1, \dots, z_m\}$, $\mathcal{O}_{\mathbb{R}}(\mathbb{D}^m)$, $\mathcal{O}(\mathbb{D}^m)$, and $\mathbb{C}[[z_1, \dots, z_m]]_s$), $\mathrm{H10}^{\mathrm{PDE}}(R; z_1, \dots, z_m)$ is **$\Sigma^0_2$-hard** (even for first-order algebraic PDEs, and for single-equation first-order PDEs). In particular, for every $m \ge 3$ and every $s \in [0, \infty)$, $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, \dots, z_m]]_s; \mathbf{z})$ is strictly harder than $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, \dots, z_m]]; \mathbf{z})$.*

*Proof.*
Let $N := \lfloor s \rfloor + 1 > s$ (so $N = 1$ for convergent germs $s = 0$). Given a $\Sigma^0_2$ set $A \subseteq \mathbb{N}$ and $e \in \mathbb{N}$, let $M_e^{(2)}$ be the $2$-counter Minsky machine of Lemma 2.2 with states $\{1, \dots, S\}$. Setting $z_3 = t$, define the first-order PDE system $\mathcal{P}_{e, N}$ over $\mathbb{Z}[z_1, \dots, z_m]$ as the union of:
1. $\partial_j k = 0$ for all $1 \le j \le m$, and the $(N + 1)$-equation Euler ODE $\mathcal{E}_N(k, v_0, \dots, v_{N-1})$ of (0.1) in the variable $z_1$ (with $\partial_1$);
2. the load-$k$ gadget (2.1) in unknowns $(u_0, u_0^{(=k)}, \tilde{u}_0)$;
3. the slice decompositions (1.1), the modified transition balance equations
   $$u_1 = t u_0^{(=k)} + \mathrm{In}_{M_e^{(2)}}(1), \qquad u_r = \mathrm{In}_{M_e^{(2)}}(r) \quad (2 \le r \le S), \tag{2.3}$$
   and the non-halting equation $u_S = 0$.

*Soundness in $\mathbb{C}[[z_1, \dots, z_m]]_s$:* Suppose $\mathcal{P}_{e, N}$ has a solution in $\mathbb{C}[[z_1, \dots, z_m]]_s$. From $\partial_j k = 0$, $k \in \mathbb{C}$ is constant. Restricting $v_0, \dots, v_{N-1}$ to $z_2 = \dots = z_m = 0$ gives a solution in $\mathbb{C}[[z_1]]_s$ to $\mathcal{E}_N(k, \dots)$, which forces $k \in \mathbb{Z}_{\ge 1}$ by (0.1). Restricting $u_0, u_0^{(=k)}, \tilde{u}_0, u_1, \dots, u_S$ and all slice auxiliaries to $z_4 = \dots = z_m = 0$ gives a solution in $\mathbb{C}[[z_1, z_2, t]]$. By Lemma 2.1, $t u_0^{(=k)} = t^{k+1} z_1^k$. Inducting on $n \ge 0$ in (2.3) shows $[t^n] u_r = 0$ for all $0 \le n \le k$ and all $1 \le r \le S$, while $[t^{k+1}] u_1 = z_1^k$ and $[t^{k+1}] u_r = 0$ for $2 \le r \le S$. From step $k + 1$ onward, the proof of Theorem 1.3(1) shows that $u_1, \dots, u_S$ trace the deterministic run of $M_e^{(2)}$ started in $(1, k, 0)$. Since $u_S = 0$, $M_e^{(2)}$ never halts on $(1, k, 0)$, so $e \in A$ by Lemma 2.2.

*Completeness in $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^m)$:* Conversely, if $e \in A$, choose $k \in \mathbb{Z}_{\ge 1}$ such that $M_e^{(2)}$ never halts on $(1, k, 0)$. Solve $\mathcal{E}_N(k, v_0, \dots, v_{N-1})$ in $\mathbb{Z}[z_1] \subset \mathcal{O}_{\mathbb{Q}}(\mathbb{D}^m)$ via (0.1), and solve (2.1) in $\mathbb{Q}[z_1, t] \subset \mathcal{O}_{\mathbb{Q}}(\mathbb{D}^m)$ via Lemma 2.1. For $n \ge k + 1$, let $(q_{n - k - 1}, a_{n - k - 1}, b_{n - k - 1})$ be the configuration of $M_e^{(2)}$ after $n - k - 1$ steps from $(1, k, 0)$. Since $a_0 = k$, $b_0 = 0$, and each step changes $a, b$ by at most $1$, we have $0 \le a_{n - k - 1} \le k + (n - k - 1) = n - 1 < n$ and $0 \le b_{n - k - 1} \le n - k - 1 < n$ for all $n \ge k + 1$. Thus the unique formal solution $u_r = \sum_{n \ge k+1,\, q_{n-k-1} = r} z_1^{a_{n-k-1}} z_2^{b_{n-k-1}} t^n$ (and all slice auxiliaries) has coefficients in $\{0, 1\} \subset \mathbb{Q}$ and converges absolutely on $\mathbb{D}^m$ (majorized by $\sum_{n \ge 0} |t|^n$), hence lies in $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^m) \subseteq R$. Binary collapse via $A^2 - t B^2 = 0$ yields single-equation $\Sigma^0_2$-hardness. Strict separation from $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, \dots, z_m]]; \mathbf{z})$ follows from Theorem 1.3(3) ($\Pi^0_1$-completeness). $\blacksquare$

---

## 3. The Two-Variable Frontier ($m = 2$): $\mathrm{co\text{-}H10}_2(\mathbb{Z})$-Hardness and Obstructions

Theorem 1.3 and Denef–Lipshitz (1984) pinch the formal power series dimension threshold down to the **single remaining dimension $m = 2$**:
- $m = 1$: $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]; z)$ is **decidable**;
- $m = 2$: $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, z_2]]; z_1, z_2) \in \Pi^0_1$;
- $m \ge 3$: $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, \dots, z_m]]; \mathbf{z})$ is **exact $\Pi^0_1$-complete**.

We show that even at $m = 2$, proving decidability is at least as hard as solving Hilbert's Tenth Problem in two integer variables ($\mathrm{H10}_2(\mathbb{Z})$), a famous open problem in number theory.

**Theorem 3.1 ($\mathrm{co\text{-}H10}_2(\mathbb{Z})$-Hardness of Single-Equation Linear PDEs in Two Variables) `[PROVED]`.**
*Let $\mathrm{co\text{-}H10}_2(\mathbb{Z})$ denote the problem of deciding, given $P \in \mathbb{Z}[X, Y]$, whether $P(x, y) \neq 0$ for all $(x, y) \in \mathbb{Z}^2$. For every field $K$ of characteristic $0$ and every polynomial $P \in \mathbb{Z}[X, Y]$, set*
$$Q(X, Y) := P(X, Y) P(-X, Y) P(X, -Y) P(-X, -Y) \in \mathbb{Z}[X, Y].$$
*Then the single linear PDE*
$$(1 - z_1)(1 - z_2)\, Q(\theta_1, \theta_2)\, u = 1 \tag{3.1}$$
*has a solution $u \in K[[z_1, z_2]]$ if and only if $P(x, y) \neq 0$ for all $(x, y) \in \mathbb{Z}^2$. When this holds, the unique solution is $u(z_1, z_2) = \sum_{a, b \ge 0} Q(a, b)^{-1} z_1^a z_2^b \in \mathcal{O}_{\mathbb{Q}}(\mathbb{D}^2)$. Consequently, $\mathrm{co\text{-}H10}_2(\mathbb{Z})$ many-one reduces to single-equation linear PDE solvability in $K[[z_1, z_2]]$ (for every $\operatorname{char} K = 0$) and in every ring $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^2) \subseteq R \subseteq \mathbb{C}[[z_1, z_2]]$.*

*Proof.*
Clearly $\exists (x, y) \in \mathbb{Z}^2\, (P(x, y) = 0) \iff \exists (a, b) \in \mathbb{Z}_{\ge 0}^2\, (Q(a, b) = 0)$. In $K[[z_1, z_2]]$, $(1 - z_1)(1 - z_2)$ is a unit with inverse $\sum_{a, b \ge 0} z_1^a z_2^b$. Writing $u = \sum_{a, b \ge 0} c_{a, b} z_1^a z_2^b$ and noting $Q(\theta_1, \theta_2)(z_1^a z_2^b) = Q(a, b) z_1^a z_2^b$, (3.1) is equivalent to $Q(a, b)\, c_{a, b} = 1$ for all $(a, b) \in \mathbb{Z}_{\ge 0}^2$. This has a solution in $K[[z_1, z_2]]$ iff $Q(a, b) \neq 0$ for all $(a, b) \in \mathbb{Z}_{\ge 0}^2$. In that case, $Q(a, b) \in \mathbb{Z} \setminus \{0\}$ gives $|c_{a, b}| = |Q(a, b)|^{-1} \le 1$ and $c_{a, b} \in \mathbb{Q}$, so $u \in \mathcal{O}_{\mathbb{Q}}(\mathbb{D}^2)$. $\blacksquare$

### Structural Obstructions at $m = 2$

Two concrete obstructions explain why the $m = 3$ Minsky construction does not directly descend to $m = 2$:
1. **The Backward-Ghost Obstruction (dropping $t$ in $\mathbb{C}[[z_1, z_2]]$):** If one omits $t$ from $\mathcal{M}_M$ and scales transitions by a constant $\lambda \in \mathbb{C}^\times$ (e.g., $\lambda = 1/2$ to make loops convergent), the decrement operator $\tilde{u}_q$ shifts $z_1$-degrees *downward*. For the halting $1$-counter machine $\mathrm{DEC}_1(1 \to 1, S)$, the equations $u_1 = 1 + \lambda \tilde{u}_1$ and $u_S = \lambda u_1^{(0)} = 0$ give $c_0 = 0$ and $c_a = -\lambda^{-a}$ for $a \ge 1$, yielding the spurious **ghost solution** $u_1(z_1) = \sum_{a \ge 1} (-\lambda^{-a}) z_1^a = -\frac{z_1}{\lambda - z_1} \in \mathbb{C}\{z_1\}$ even though the machine halts in one step! In $m = 3$, multiplying every transition by $t$ makes the operator strictly contractive in the $t$-adic topology, eliminating all ghost solutions.
2. **The Hadamard-vs.-Cauchy Obstruction (encoding a tape or second counter in coefficients in $\mathbb{C}[[x, t]]$):** Representing a Turing machine's two half-tapes as $L(x, t) = \sum_n L_n(x) t^n$ and $R(x, t) = \sum_n R_n(x) t^n$ (or a second counter $b_n$ as $[t^n] v_q = b_n x^{a_n}$) uses only two variables $(x, t)$, and all shifts/increments are linear. However, branching on the scanned symbol $[x^0] R_n(x)$ (or on $b_n = 0$ vs. $b_n > 0$) requires multiplying two series **pointwise in $t^n$** (Hadamard product in $t$), whereas multiplication in $\mathbb{C}[[x, t]]$ is the **Cauchy convolution** in $(x, t)$.

**Open Problem 3.2 (The Sole Remaining Formal Dimension Threshold) `[OPEN]`.**
*Is $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, z_2]]; z_1, z_2)$ $\Pi^0_1$-complete, decidable, or of intermediate c.e./co-c.e. degree? (By Theorem 3.1, decidability would imply decidability of $\mathrm{H10}_2(\mathbb{Z})$.)*

---

## 4. Exact Complexity of the One-Variable Power Series Hierarchy and the Sharp Gevrey-Union Collapse

We now determine the exact complexity of $\mathrm{H10}^{\mathrm{diff}}(R; z)$ across the entire one-variable power series hierarchy
$$\mathbb{C}[z] \;\subsetneq\; \mathbb{C}[[z]]_{\mathrm{alg}} \;\subsetneq\; \mathbb{C}\{z\} \;\subsetneq\; \mathbb{C}[[z]]_s \;\subsetneq\; \mathbb{C}[[z]]_{\mathrm{Gev}} \;\subsetneq\; \mathbb{C}[[z]]_{\mathrm{D\text{-}alg}} \;\subsetneq\; \mathbb{C}[[z]]$$
(and establish $\Sigma^1_1$ upper bounds for all convergent and Gevrey rings in arbitrary dimension $m \ge 1$).

### 4.1 Exact $\Sigma^0_1$-Completeness of Algebraic Power Series $\mathbb{C}[[z]]_{\mathrm{alg}}$

**Theorem 4.1 (Exact $\Sigma^0_1$-Completeness of Algebraic Power Series ODEs) `[PROVED-MOD-CITED]`.**
*For $K \in \{\mathbb{Q}, \mathbb{R}, \mathbb{C}\}$, $\mathrm{H10}^{\mathrm{diff}}(K[[z]]_{\mathrm{alg}}; z)$ is **exact $\Sigma^0_1$-complete**.*

*Proof.*
$\Sigma^0_1$-hardness for $K \in \{\mathbb{Q}, \mathbb{R}, \mathbb{C}\}$ follows immediately from the $2$-equation Euler ODE (0.1) ($N = 1$, which has polynomial witnesses in $\mathbb{Z}[z] \subset K[[z]]_{\mathrm{alg}}$) and Matiyasevich's theorem. It remains to prove $\mathrm{H10}^{\mathrm{diff}}(K[[z]]_{\mathrm{alg}}; z) \in \Sigma^0_1$.

Let $S = \{P_1 = 0, \dots, P_s = 0\}$ be a finite system of algebraic ODEs over $\mathbb{Z}[z]$ in unknowns $u_1, \dots, u_n$ of order at most $q$. We show that $S$ has a solution in $K[[z]]_{\mathrm{alg}}^n$ if and only if there exist positive integers $d_1, \dots, d_n \ge 1$, $e_1, \dots, e_n \ge 0$, $r \ge 0$, and polynomials $F_j(z, Y) = \sum_{i=0}^{d_j} a_{j, i}(z) Y^i \in K[z, Y]$ ($\deg_z a_{j, i} \le e_j$) and $\bar{u}_j(z) \in K[z]$ ($\deg_z \bar{u}_j < M + r$, with $M$ defined explicitly below) satisfying a finite system of polynomial equations and inequations over $K$:

1. **Non-degeneracy and separability:** For each $1 \le j \le n$,
   $$a_{j, d_j}(z) \neq 0 \quad (\text{i.e., at least one coefficient of } a_{j, d_j} \text{ is nonzero}), \qquad \operatorname{ord}_z\bigl(\partial_Y F_j(z, \bar{u}_j(z))\bigr) \le r.$$
2. **Cleared-denominator algebraic equations:** Whenever $F_j(z, u_j) = 0$ with $\partial_Y F_j(z, u_j) \neq 0$, differentiating gives $u_j' = -\partial_z F_j(z, u_j) / \partial_Y F_j(z, u_j)$, and inductively every $u_j^{(k)}$ ($1 \le k \le q$) is an explicit rational function of $(z, u_j)$ with denominator dividing $(\partial_Y F_j(z, u_j))^{2k - 1}$ and numerator polynomial of explicitly bounded degree in $(z, u_j)$ (with coefficients polynomial in the coefficients of $F_j$). Substituting these expressions into $P_\ell(z, \mathbf{u}, \dots, \mathbf{u}^{(q)})$ and clearing denominators by multiplying by a fixed power of $\prod_{j=1}^n \partial_Y F_j(z, u_j)$ produces explicit polynomials $Q_\ell(z, Y_1, \dots, Y_n) \in K[z, Y_1, \dots, Y_n]$ ($1 \le \ell \le s$) whose $z$- and $Y$-degrees are computably bounded in terms of $(d_j, e_j, S)$, such that $P_\ell(z, \mathbf{u}, \dots) = 0 \iff Q_\ell(z, \mathbf{u}) = 0$.
3. **Explicit Cayley–Hamilton $z$-degree bound $B$:** Since $a_{j, d_j}(z) \neq 0$, the finite $K(z)$-algebra $A := K(z)[Y_1, \dots, Y_n]/(F_1, \dots, F_n)$ has basis $\{Y_1^{k_1} \cdots Y_n^{k_n} : 0 \le k_j < d_j\}$ of dimension $D := \prod_{j=1}^n d_j$. Reducing any monomial $Y_1^{m_1} \cdots Y_n^{m_n}$ modulo $(F_1, \dots, F_n)$ multiplies by at most $m_j$ factors of $a_{j, d_j}(z)^{-1}$ and increases $z$-degree by at most $e_j m_j$. Hence for each $1 \le \ell \le s$, the $D \times D$ matrix $M_{Q_\ell}$ of multiplication by $Q_\ell$ on $A$ has entries of the form $p_{\mu \nu}(z) / \Delta_\ell(z)$, where $\Delta_\ell(z) := \prod_{j=1}^n a_{j, d_j}(z)^{\deg_{Y_j}(Q_\ell) + d_j} \neq 0$ and $\deg_z p_{\mu \nu} \le B_0 := \deg_z(Q_\ell) + \sum_{j=1}^n e_j (\deg_{Y_j}(Q_\ell) + d_j)$. Setting
   $$G_\ell(z, T) := \det\bigl(\Delta_\ell(z) T I_D - \Delta_\ell(z) M_{Q_\ell}\bigr) = \sum_{i=0}^D g_{\ell, i}(z) T^i \in K[z, T],$$
   we have $g_{\ell, D}(z) = \Delta_\ell(z)^D \neq 0$, $\deg_z g_{\ell, i} \le B := D \cdot \max_{\ell} \bigl(B_0 + \sum_{j=1}^n e_j (\deg_{Y_j}(Q_\ell) + d_j)\bigr)$, and $G_\ell(z, Q_\ell) = 0$ in $A$ by Cayley–Hamilton.
4. **Hensel jet conditions:** Set $M := \max(r + 1, B + 1)$, and impose
   $$F_j\bigl(z, \bar{u}_j(z)\bigr) \equiv 0 \pmod{z^{M + r}} \quad (1 \le j \le n), \qquad Q_\ell\bigl(z, \bar{u}_1(z), \dots, \bar{u}_n(z)\bigr) \equiv 0 \pmod{z^{B + 1}} \quad (1 \le \ell \le s). \tag{4.1}$$

*Soundness:* Suppose $(F_j, \bar{u}_j)$ satisfies (1) and (4.1). Let $r_j := \operatorname{ord}_z(\partial_Y F_j(z, \bar{u}_j)) \le r$. Writing $u_j = \bar{u}_j + z^M h_j$ and expanding $F_j(z, \bar{u}_j + z^M h_j) = F_j(z, \bar{u}_j) + z^M \partial_Y F_j(z, \bar{u}_j) h_j + z^{2M} h_j^2 R_j(z, \bar{u}_j, z^M h_j)$, dividing by $z^{M + r_j}$ (valid since $M + r \ge M + r_j$ and $M - r_j \ge 1$) recursively determines a unique $h_j \in K[[z]]$, hence a unique $u_j \in K[[z]]_{\mathrm{alg}}$ with $F_j(z, u_j) = 0$ and $u_j \equiv \bar{u}_j \pmod{z^M}$. Since $M > r$, $\partial_Y F_j(z, u_j) \neq 0$, and the evaluation homomorphism $A \to K((z))$ sending $Y_j \mapsto u_j$ sends $Q_\ell \mapsto w_\ell := Q_\ell(z, \mathbf{u}) \in K[[z]]$, so $G_\ell(z, w_\ell) = 0$. Moreover, $w_\ell \equiv Q_\ell(z, \bar{\mathbf{u}}) \equiv 0 \pmod{z^{B + 1}}$ (as $M \ge B + 1$). If $w_\ell \neq 0$, let $i_0 \in \{0, \dots, D\}$ be minimal with $g_{\ell, i_0}(z) \neq 0$ (which exists since $g_{\ell, D} \neq 0$); dividing $G_\ell(z, w_\ell) = 0$ by $w_\ell^{i_0}$ gives $g_{\ell, i_0}(z) = -\sum_{i > i_0} g_{\ell, i}(z) w_\ell^{i - i_0}$, impossible since $\operatorname{ord}_z(g_{\ell, i_0}) \le \deg_z g_{\ell, i_0} \le B$ while the right-hand side has $z$-order at least $B + 1$. Thus $w_\ell = 0$, hence $P_\ell(z, \mathbf{u}, \dots) = 0$ for all $\ell$.

*Completeness:* Conversely, if $\mathbf{u} \in K[[z]]_{\mathrm{alg}}^n$ solves $S$, let $F_j \in K[z, Y]$ be the minimal (hence separable, as $\operatorname{char} K = 0$) polynomial of $u_j$ over $K(z)$ cleared of denominators, so $a_{j, d_j}(z) \neq 0$ and $r_j := \operatorname{ord}_z(\partial_Y F_j(z, u_j)) < \infty$. Taking $r := \max_j r_j$, $d_j := \deg_Y F_j$, $e_j := \max_i \deg_z a_{j, i}$, and $\bar{u}_j := u_j \bmod z^{M + r}$ satisfies (1) and (4.1).

*$\Sigma^0_1$-membership:* For each fixed integer tuple $(d_1, \dots, d_n, e_1, \dots, e_n, r)$, the existence of coefficients of $(F_j, \bar{u}_j)$ in $K$ satisfying (1) and (4.1) is a finite existential first-order sentence in the theory of fields: decidable for $K = \mathbb{C}$ ($\mathrm{ACF}_0$, via Hilbert's Nullstellensatz), decidable for $K = \mathbb{R}$ ($\mathrm{RCF}$, via Tarski's theorem), and c.e. for $K = \mathbb{Q}$ (by direct enumeration of rational coefficients). Existentially quantifying over $(d_j, e_j, r) \in \mathbb{Z}_{\ge 0}^{2n+1}$ places $\mathrm{H10}^{\mathrm{diff}}(K[[z]]_{\mathrm{alg}}; z)$ in $\Sigma^0_1$. $\blacksquare$

---

### 4.2 Analytical Upper Bounds ($\Sigma^1_1$-Membership) for Convergent and Gevrey Germs

**Proposition 4.2 ($\Sigma^1_1$ Upper Bound for Convergent and Gevrey Power Series Rings) `[PROVED]`.**
*Let $m \ge 1$ and let $s \in \mathbb{Q}_{\ge 0}$. For every partial differential ring*
$$R \in \bigl\{\mathbb{C}\{z_1, \dots, z_m\},\; \mathbb{R}\{z_1, \dots, z_m\},\; \mathcal{O}(\mathbb{D}^m),\; \mathcal{O}_{\mathbb{R}}(\mathbb{D}^m),\; \mathbb{C}[[z_1, \dots, z_m]]_s,\; \mathbb{R}[[z_1, \dots, z_m]]_s,\; \mathbb{C}[[z_1, \dots, z_m]]_{\mathrm{Gev}}\bigr\},$$
*the solvability problem $\mathrm{H10}^{\mathrm{PDE}}(R; z_1, \dots, z_m)$ belongs to $\Sigma^1_1$.*

*Proof.*
Encode each unknown $u_j = \sum_{\alpha \in \mathbb{Z}_{\ge 0}^m} a_{j, \alpha} \mathbf{z}^\alpha$ by fast Cauchy sequences of rationals for the countable array $(a_{j, \alpha}) \in \mathbb{C}^{\mathbb{Z}_{\ge 0}^m}$ (a single real $\eta \in \mathbb{N}^{\mathbb{N}}$). In this coding, the ring operations on $\mathbb{C}$ are computable, and the relations $w = 0$, $\operatorname{Im}(w) = 0$, and $|w| \le B$ ($B \in \mathbb{Q}$) are $\Pi^0_1$. Satisfaction of a finite PDE system $P_\ell = 0$ is the arithmetical ($\Pi^0_1$) condition that every $\mathbf{z}^\beta$-coefficient of $P_\ell$ vanishes. Writing $s = p/q$ with $p \in \mathbb{Z}_{\ge 0}, q \in \mathbb{Z}_{\ge 1}$, the growth conditions are all arithmetical:
- For $\mathbb{C}[[z_1, \dots, z_m]]_s$ (and $\mathbb{C}\{z_1, \dots, z_m\}$ when $s = 0$): $\exists C, A \in \mathbb{Z}_{\ge 1}\, \forall \alpha \in \mathbb{Z}_{\ge 0}^m\, \bigl(|a_{j, \alpha}|^q \le C^q A^{q |\alpha|} (|\alpha|!)^p\bigr)$ ($\Sigma^0_2$).
- For $\mathbb{C}[[z_1, \dots, z_m]]_{\mathrm{Gev}} = \bigcup_{N=1}^\infty \mathbb{C}[[z_1, \dots, z_m]]_N$: $\exists N, C, A \in \mathbb{Z}_{\ge 1}\, \forall \alpha\, \bigl(|a_{j, \alpha}| \le C A^{|\alpha|} (|\alpha|!)^N\bigr)$ ($\Sigma^0_2$).
- For $\mathcal{O}(\mathbb{D}^m)$: $\forall K \in \mathbb{Z}_{\ge 1}\, \exists C \in \mathbb{Z}_{\ge 1}\, \forall \alpha\, \bigl(|a_{j, \alpha}| \le C (1 + 1/K)^{|\alpha|}\bigr)$ ($\Pi^0_3$).
- For real subrings, adjoin $\forall \alpha\, (\operatorname{Im}(a_{j, \alpha}) = 0)$ ($\Pi^0_1$).

Hence existential solvability lies in $\Sigma^1_1$ in every case. $\blacksquare$

---

### 4.3 The Sharp Gevrey-Union Collapse: Decidability of $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_{\mathrm{Gev}}; z)$

Although $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_s; z)$ is **undecidable and $\Sigma^0_1$-hard** for **every** finite Gevrey index $s \in [0, \infty)$ (via (0.1)), we now prove that their directed union $\mathbb{C}[[z]]_{\mathrm{Gev}} = \bigcup_{s < \infty} \mathbb{C}[[z]]_s$ collapses all the way back to **decidable**. The key technical engine is a completely elementary formal lifting lemma.

**Lemma 4.3 (Single-Equation Formal Lifting Lemma) `[PROVED]`.**
*Let $A \in \mathbb{C}[z]\{u_1, \dots, u_m, y\}$ be a differential polynomial of order $r \ge 0$ in $y$, and suppose $(\mathbf{u}, y) \in \mathbb{C}[[z]]^m \times \mathbb{C}[[z]]$ satisfies*
$$A(\mathbf{u}, y) = 0 \qquad \text{and} \qquad S(\mathbf{u}, y) \neq 0, \qquad \text{where } S := \frac{\partial A}{\partial y^{(r)}}.$$
*Then there exist integers $M_0 \ge 1$ and $c \ge 0$ (depending on $A, \mathbf{u}, y$) such that for every $M \ge M_0$ and every $\tilde{\mathbf{u}} \in \mathbb{C}[[z]]^m$ with $\tilde{\mathbf{u}} \equiv \mathbf{u} \pmod{z^M}$, there exists a (unique) $\tilde{y} \in \mathbb{C}[[z]]$ with $\tilde{y} \equiv y \pmod{z^{M - c}}$ satisfying $A(\tilde{\mathbf{u}}, \tilde{y}) = 0$.*

*Proof.*
For $0 \le j \le r$, set $c_j(z) := \frac{\partial A}{\partial y^{(j)}}(\mathbf{u}, y) \in \mathbb{C}[[z]]$, and consider the linearized differential operator $L(w) := \sum_{j=0}^r c_j(z) w^{(j)}$. Since $c_r(z) = S(\mathbf{u}, y) \neq 0$, the Fuchsian shift
$$\mu := \min_{0 \le j \le r} \bigl(\operatorname{ord}_z(c_j) - j\bigr) \in \mathbb{Z}$$
is finite (with $\mu \ge -r$). For every $m \in \mathbb{Z}_{\ge 0}$,
$$L(z^m) = I(m) z^{m + \mu} + O(z^{m + \mu + 1}), \qquad I(m) := \sum_{\substack{0 \le j \le r \\ \operatorname{ord}_z(c_j) - j = \mu}} \bigl([z^{\mu + j}] c_j\bigr)\, m(m - 1) \cdots (m - j + 1) \in \mathbb{C}[m].$$
Because the largest $j$ achieving $\operatorname{ord}_z(c_j) - j = \mu$ contributes a nonzero leading term of degree $j$ in $m$, the indicial polynomial $I(m)$ is **nonzero**, hence has only finitely many integer roots. Choose $K_0 \in \mathbb{Z}_{\ge 1}$ strictly larger than all integer roots of $I(m)$ and strictly larger than $\max(r, |\mu|)$. Let $R_u \ge 0$ be the maximum derivative order of $\mathbf{u}$ appearing in $A$, and set
$$c := R_u + |\mu| + r, \qquad M_0 := K_0 + 2c + 1.$$

Fix any $M \ge M_0$ and any $\tilde{\mathbf{u}} \in \mathbb{C}[[z]]^m$ with $\tilde{\mathbf{u}} \equiv \mathbf{u} \pmod{z^M}$, and set $M' := M - c \ge K_0 + c + 1$. Note that $M' > \mu + 2r + 1$ (since $K_0 > |\mu|$ and $c \ge r + |\mu|$) and $M' > K_0$. Write $\tilde{y} = y + w$ with $w = \sum_{m = M'}^\infty w_m z^m \in z^{M'} \mathbb{C}[[z]]$. By Taylor's expansion of $A(\tilde{\mathbf{u}}, y + w)$ in $(w, w', \dots, w^{(r)})$,
$$A(\tilde{\mathbf{u}}, y + w) = A(\tilde{\mathbf{u}}, y) + \widetilde{L}(w) + Q(z, w), \tag{4.2}$$
where:
1. Since $\tilde{\mathbf{u}} \equiv \mathbf{u} \pmod{z^M}$ and derivatives of order $\le R_u$ drop $z$-order by at most $R_u$,
   $$\operatorname{ord}_z\bigl(A(\tilde{\mathbf{u}}, y)\bigr) = \operatorname{ord}_z\bigl(A(\tilde{\mathbf{u}}, y) - A(\mathbf{u}, y)\bigr) \ge M - R_u = M' + |\mu| + r \ge M' + \mu.$$
2. $\widetilde{L}(w) = \sum_{j=0}^r \tilde{c}_j(z) w^{(j)}$ has $\tilde{c}_j(z) := \frac{\partial A}{\partial y^{(j)}}(\tilde{\mathbf{u}}, y) \equiv c_j(z) \pmod{z^{M - R_u}}$. Because $M - R_u = M' + |\mu| + r > \mu + r \ge \mu + j$ for all $0 \le j \le r$, $\widetilde{L}$ has the **exact same** Fuchsian shift $\mu$ and **exact same** indicial polynomial $I(m)$ as $L$. In particular, $\operatorname{ord}_z(\widetilde{L}(w)) \ge M' + \mu$, and for each $m \ge M'$,
   $$[z^{m + \mu}] \widetilde{L}(w) = I(m) w_m + \text{(linear combination of } w_{M'}, \dots, w_{m - 1}\text{)}.$$
3. $Q(z, w)$ is a finite sum of terms $a(z) w^{(j_1)} \cdots w^{(j_q)}$ with $q \ge 2$, $0 \le j_i \le r$, and $a(z) \in \mathbb{C}[[z]]$. Its $z$-order satisfies $\operatorname{ord}_z(Q(z, w)) \ge 2(M' - r) > M' + \mu$. Moreover, a product $w_{k_1} \cdots w_{k_q} z^{\operatorname{ord}_z(a) + \sum_{i=1}^q (k_i - j_i)}$ (with $k_i \ge M'$) contributes to $[z^{m + \mu}]$ only if $\sum_{i=1}^q (k_i - j_i) \le m + \mu$, which implies (as $M' > r$ and $q \ge 2$)
   $$k_1 \le m + \mu + r - (q - 1)(M' - r) \le m + \mu + 2r - M' \le m - 1,$$
   and symmetrically $k_i \le m - 1$ for every $1 \le i \le q$. Thus $[z^{m + \mu}] Q(z, w)$ depends only on $w_{M'}, \dots, w_{m - 1}$.

From (1)–(3), all coefficients of $A(\tilde{\mathbf{u}}, y + w)$ of order $< M' + \mu$ vanish automatically, and for every $m \ge M'$ the vanishing of $[z^{m + \mu}] A(\tilde{\mathbf{u}}, y + w)$ takes the form $I(m) w_m = \Phi_m(w_{M'}, \dots, w_{m-1})$. Since $m \ge M' > K_0$ implies $I(m) \neq 0$, this uniquely determines $w_m$ recursively for all $m \ge M'$, giving $\tilde{y} = y + w \in \mathbb{C}[[z]]$ with $\tilde{y} \equiv y \pmod{z^{M - c}}$ and $A(\tilde{\mathbf{u}}, \tilde{y}) = 0$. $\blacksquare$

**Theorem 4.4 (Gevrey-Transfer Theorem and Decidability of $\mathbb{C}[[z]]_{\mathrm{Gev}}$) `[PROVED-MOD-CITED]`.**
1. *(Exact Solvability Equivalence)* *For every finite system $S$ of algebraic ODEs over $\mathbb{C}[z]$, the following are equivalent:*
   - *(a) $S$ has a solution in $\mathbb{C}[[z]]^n$;*
   - *(b) $S$ has a solution in $\mathbb{C}[[z]]_{\mathrm{D\text{-}alg}}^n$;*
   - *(c) $S$ has a solution in $\mathbb{C}[[z]]_{\mathrm{Gev}}^n = \bigl(\bigcup_{s < \infty} \mathbb{C}[[z]]_s\bigr)^n$.*
2. *(Decidability and Non-Diophantineness)* *Consequently, $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_{\mathrm{Gev}}; z)$ and $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_{\mathrm{D\text{-}alg}}; z)$ are **decidable**, and neither $\mathbb{Z}_{\ge 0}$ nor $\mathbb{Z}$ is existentially definable in $(\mathbb{C}[[z]]_{\mathrm{Gev}}, d/dz; z)$—even though $\mathbb{Z}_{\ge 1}$ is existentially definable and $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_s; z)$ is **$\Sigma^0_1$-hard** for every finite $s \in [0, \infty)$.*

*Proof.*
(1) **(c) $\Rightarrow$ (a)** is trivial since $\mathbb{C}[[z]]_{\mathrm{Gev}} \subset \mathbb{C}[[z]]$.

**(b) $\Rightarrow$ (c):** If $f \in \mathbb{C}[[z]]_{\mathrm{D\text{-}alg}}$, then $f$ satisfies some nontrivial algebraic ODE $P(z, f, \dots, f^{(r)}) = 0$ over $\mathbb{C}[z]$. Choosing $P \neq 0$ of minimal order $r$ and minimal degree in $Y_r$ ensures $\frac{\partial P}{\partial Y_r}(z, f, \dots, f^{(r)}) \neq 0$. By **Maillet's theorem (1903)** (Malgrange, *Asymptotic Anal.* 2, 1989), $f \in \mathbb{C}[[z]]_{\mathrm{Gev}}$.

**(a) $\Rightarrow$ (b):** Suppose $\mathbf{y} = (y_1, \dots, y_n) \in \mathbb{C}[[z]]^n$ solves $S$, and let $\mathfrak{p} := \{F \in \mathbb{C}[z]\{y_1, \dots, y_n\} : F(\mathbf{y}) = 0\}$. Since $\mathbb{C}[[z]]$ is a differential integral domain, $\mathfrak{p}$ is a prime differential ideal containing $S$. Fix the elimination ranking $y_1 < y_2 < \dots < y_n$ (where every derivative of $y_i$ is ranked below every derivative of $y_j$ whenever $i < j$). By Ritt–Kolchin characteristic-set theory, $\mathfrak{p}$ admits a characteristic set $\mathcal{A} = \{A_1, \dots, A_p\} \subset \mathfrak{p}$ whose leaders $y_{j_1}^{(r_1)}, \dots, y_{j_p}^{(r_p)}$ have pairwise distinct indices $1 \le j_1 < j_2 < \dots < j_p \le n$ (since $\mathcal{A}$ is autoreduced), such that:
- each $A_k$ involves only variables $y_i$ with $i \le j_k$ (and $y_{j_k}$ up to order $r_k$);
- the product $H := \prod_{k=1}^p I_k S_k$ of the initials $I_k$ and separants $S_k := \frac{\partial A_k}{\partial y_{j_k}^{(r_k)}}$ does not belong to $\mathfrak{p}$, so $H(\mathbf{y}) \neq 0$ in $\mathbb{C}[[z]]$;
- for every $F \in \mathfrak{p}$, there exists $e \ge 0$ with $H^e F \in [\mathcal{A}]$ (the differential ideal generated by $\mathcal{A}$).

Let $N := \operatorname{ord}_z(H(\mathbf{y})) < \infty$. Apply Lemma 4.3 to each equation $A_k = 0$ (with dependent variable $y_{j_k}$ and parameters $(y_i)_{i < j_k}$, using $S_k(\mathbf{y}) \neq 0$), obtaining constants $(M_{0, k}, c_k)$ for $1 \le k \le p$. Define integers $L_p, L_{p-1}, \dots, L_0$ backwards by $L_p := N + 1$ and $L_{k-1} := \max(M_{0, k}, L_k + c_k)$ for $k = p, \dots, 1$.

Now define $\tilde{\mathbf{y}} = (\tilde{y}_1, \dots, \tilde{y}_n) \in \mathbb{C}[[z]]^n$ inductively for $i = 1, \dots, n$:
- If $i \notin \{j_1, \dots, j_p\}$ (a free differential indeterminate), set $\tilde{y}_i := y_i \bmod z^{L_0} \in \mathbb{C}[z]$.
- If $i = j_k$, then by induction $\tilde{y}_\ell \equiv y_\ell \pmod{z^{L_{k-1}}}$ for all $\ell < j_k$; Lemma 4.3 yields $\tilde{y}_{j_k} \in \mathbb{C}[[z]]$ with $\tilde{y}_{j_k} \equiv y_{j_k} \pmod{z^{L_k}}$ solving $A_k(\tilde{y}_1, \dots, \tilde{y}_{j_k}) = 0$.

By construction, $\mathcal{A}(\tilde{\mathbf{y}}) = 0$ and $\tilde{\mathbf{y}} \equiv \mathbf{y} \pmod{z^{N + 1}}$ (as $L_0 \ge L_1 \ge \dots \ge L_p = N + 1$). Therefore $H(\tilde{\mathbf{y}}) \equiv H(\mathbf{y}) \not\equiv 0 \pmod{z^{N + 1}}$, so $H(\tilde{\mathbf{y}}) \neq 0$ in $\mathbb{C}[[z]]$. For every $F \in S \subseteq \mathfrak{p}$, $H(\tilde{\mathbf{y}})^e F(\tilde{\mathbf{y}}) = 0$ implies $F(\tilde{\mathbf{y}}) = 0$, so $\tilde{\mathbf{y}}$ solves $S$.

Finally, every non-leader $\tilde{y}_i \in \mathbb{C}[z]$ is differentially algebraic over $\mathbb{C}(z)$. By induction on $k = 1, \dots, p$, since $S_k(\tilde{\mathbf{y}}) \neq 0$ (as $S_k \mid H$), substituting $(\tilde{y}_\ell)_{\ell < j_k}$ into $A_k$ yields a nontrivial algebraic ODE for $\tilde{y}_{j_k}$ over $\mathbb{C}(z)\langle \tilde{y}_\ell : \ell < j_k \rangle$. By transitivity of differential algebraicity, every $\tilde{y}_1, \dots, \tilde{y}_n$ belongs to $\mathbb{C}[[z]]_{\mathrm{D\text{-}alg}}$.

(2) By (1), $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_{\mathrm{Gev}}; z)$ and $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_{\mathrm{D\text{-}alg}}; z)$ have the exact same yes-instances as $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]; z)$, which is **decidable** by Denef–Lipshitz (*Math. Ann.* 267, 1984). Non-definability of $\mathbb{Z}_{\ge 0}$ and $\mathbb{Z}$ follows immediately from Matiyasevich's theorem. $\blacksquare$

---

## 5. Summary Complexity Table and Remaining Open Frontiers

| Differential Ring $R$ | Variables / Operators | Complexity of $\mathrm{H10}$ | Status |
| :--- | :--- | :--- | :--- |
| $\mathbb{C}[z]$ | $m = 1$, $d/dz$ | **Exact $\Sigma^0_1$-complete** | Standard / (0.1) |
| $\mathbb{Q}[[z]]_{\mathrm{alg}}, \mathbb{R}[[z]]_{\mathrm{alg}}, \mathbb{C}[[z]]_{\mathrm{alg}}$ | $m = 1$, $d/dz$ | **Exact $\Sigma^0_1$-complete** | **Theorem 4.1** |
| $\mathbb{C}\{z\}, \mathbb{R}\{z\}, \mathbb{C}[[z]]_s$ ($0 \le s < \infty$) | $m = 1$, $d/dz$ | **$\Sigma^0_1$-hard**, $\in \Sigma^1_1$ | (0.1) & **Prop. 4.2** |
| $\mathbb{C}[[z]]_{\mathrm{Gev}} = \bigcup_{s < \infty} \mathbb{C}[[z]]_s$, $\mathbb{C}[[z]]_{\mathrm{D\text{-}alg}}$ | $m = 1$, $d/dz$ | **Decidable** (Gevrey-union collapse!) | **Theorem 4.4** |
| $\mathbb{C}[[z]]$ | $m = 1$, $d/dz$ | **Decidable** | Denef–Lipshitz (1984) |
| $\mathbb{C}[[z_1, z_2]]$ | $m = 2$, $\partial_1, \partial_2$ | **$\mathrm{co\text{-}H10}_2(\mathbb{Z})$-hard**, $\in \Pi^0_1$ | **Theorem 3.1** |
| $\mathbb{C}[[z_1, \dots, z_m]]$ ($m \ge 3$) | $m \ge 3$, $\partial_1, \dots, \partial_m$ | **Exact $\Pi^0_1$-complete** (linear 1st-order PDEs!) | **Theorem 1.3** |
| $\mathbb{Q}\{\mathbf{z}\}, \mathbb{R}\{\mathbf{z}\}, \mathbb{C}\{\mathbf{z}\}, \mathcal{O}(\mathbb{D}^m), \mathbb{C}[[\mathbf{z}]]_s$ ($m \ge 3$) | $m \ge 3$, $\partial_1, \dots, \partial_m$ | **$\Sigma^0_2$-hard**, $\in \Sigma^1_1$ (strictly above $\mathbb{C}[[\mathbf{z}]]$) | **Theorem 2.3 & Prop. 4.2** |

### Sharpened Open Problems

1. **Open Problem 5.1 (Exact Complexity of $1$-Variable Convergent Germs) `[OPEN]`:** *What is the exact complexity of $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}\{z\}; z)$ between $\Sigma^0_1$-hard and $\Sigma^1_1$? In particular, can a $1$-variable algebraic ODE over $\mathbb{Z}[z]$ encode a $\Pi^0_1$-hard or $\Sigma^0_2$-hard problem solely through local convergence at $z = 0$ (despite Denef–Lipshitz decidability of formal $1$-variable ODEs and the absence of infinite discrete zero sets in germs)?*
2. **Open Problem 5.2 (Two-Variable Formal and Convergent PDEs) `[OPEN]`:** *Determine the exact complexity of $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, z_2]]; z_1, z_2)$ (between $\mathrm{co\text{-}H10}_2(\mathbb{Z})$-hard and $\Pi^0_1$) and of $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}\{z_1, z_2\}; z_1, z_2)$ (between $\Sigma^0_1$-hard and $\Sigma^1_1$).*
3. **Open Problem 5.3 (Pure One-Variable Entire ODEs) `[OPEN]`:** *For pure $1$-variable algebraic ODEs over $\mathcal{O}(\mathbb{C})$ (without a shift operator or second variable), can the known $\Sigma^0_3$-hardness lower bound be pushed to $\Pi^0_3$ or $\Sigma^1_1$, or is there a structural obstruction preventing coupling of values $f(n)$ and $f(n+1)$ across $\mathbb{Z}$?*
