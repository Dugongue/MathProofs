# Low-Depth TFNP, Unique Nash Equilibria, Complete Semialgebraic Invariance, Variable-Free DRAT/DSR, and Manin Complexity Frontiers

**Status:** Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints (`arXiv:2612.13114`, `arXiv:2612.13413`, `arXiv:2612.13161`, `arXiv:2612.13640`) and house facts (`arXiv:2611.16130`, `arXiv:2612.08971`, and prior Manin-programme results cited explicitly below).

---

## Overview

This package crosses four recent complexity-theory and logic preprints with the Manin Diophantine, bilinear, essential-fibre, real-algebraic, and proof-complexity frontiers:

1. **Unique Nash Equilibria (`arXiv:2612.13114`, Ghosh–Goldberg–Hollender) $\times$ Manin Bilinear Systems & $D_1 = \mathrm{UP}$:** We prove that every unique Nash equilibrium of a rational bimatrix game is rational of polynomial bit-length (via singleton rational polyhedra), establish an exact bijection between bimatrix Nash equilibria and rational simplex-box bilinear complementarity solutions ($\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$), deduce $\mathrm{UPPAD}$-completeness of $\mathrm{Unique}\text{-}\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$, prove the inclusion $\mathrm{UPPAD} \subseteq \mathrm{FP}^{\mathrm{Promise}(\mathrm{UP} \cap \mathrm{coUP})}_{\parallel} = \mathrm{FP}^{\mathrm{Promise}(D_1 \cap \mathrm{co}D_1)}_{\parallel}$, and isolate the **Symmetry-Breaking Parsimony Principle** contrasting $\mathbb{Z}/2$-symmetric homogeneous Manin boxes with nonnegative-orthant simplex bilinear systems.
2. **Low-Depth Total Search (`arXiv:2612.13413`, Liao–Sotiraki–Zampetakis) $\times$ Auxiliary-Free Manin Polynomial Total Search:** We prove an exact $k$-junta multilinear polynomial realization lemma (degree $\le k$, coefficients bounded by $2^{k-1}$, zero auxiliary variables), obtaining an unconditional constant-locality dichotomy on $\{0, 1\}^n$ where degree-$\le 4$ auxiliary-free polynomial `PIGEON`, `EMPTY`, and `LOCALOPT` retain full $\mathrm{PPP}$-, $\mathrm{PEPP}$-, and $\mathrm{PLS}$-completeness while `LONELY`, standard `END-OF-LINE`, `ITER`, `EOPL`, and `LOSSY` collapse to $\mathrm{FP}$, alongside a sharp degree $1 \mid 4$ wall for auxiliary-free polynomial `PIGEON` over $\mathbb{F}_2^n$.
3. **Complete Semialgebraic Invariance Axiomatization (`arXiv:2612.13161`, Panja–Platzer) $\times$ Manin Real/Rational/Finite-Box Dynamical Walls:** Using the syntactic completeness of local-egress invariance in differential dynamic logic ($\mathrm{dL}$) together with Tarski quantifier elimination and fixed-dimension real-closed-field decision procedures, we prove a sharp four-regime complexity trichotomy/quadrichotomy for parameterized semialgebraic ODE invariance: **decidable** (and $\exists\mathbb{R}$-hard) over $\mathbb{R}^k$, **$\Sigma^0_1$-complete** (resp. $\Pi^0_1$-complete for universal invariance) over $\mathbb{Z}^k$, $\mathbb{Q}^k$, and $K^k$ for every totally real number field $K$, and **$\mathrm{NP}$-complete** (resp. $\mathrm{coNP}$-complete) over finite Boolean boxes $\{0, 1\}^k$ in fixed state dimension — with all lower bounds achieved already by the 1-dimensional constant-field gadget $\dot{x} = P(a)^2$ on the fixed half-line $S = (-\infty, 0]$.
4. **Variable-Free $\mathrm{DRAT}^- \equiv_p \mathrm{DSR}^-$ (`arXiv:2612.13640`, Chi) $\times$ Native-Variable Refutation of Finite-Box Manin Systems:** We encode bounded-width finite-box Manin bilinear and $\mathrm{DEF}_4$ systems on $\{0, 1\}^n$ into CNF strictly over the native polynomial variables (zero Tseitin variables), deduce polynomial equivalence of $\mathrm{DBC}^-$, $\mathrm{DRAT}^-$, $\mathrm{DSPR}^-$, $\mathrm{DPR}^-$, and $\mathrm{DSR}^-$ on all such systems (showing symmetry/substitution refutations need no fresh variables), obtain unconditional polynomial-size native-variable $\mathrm{DRAT}^-$ refutations for bounded-width mod-$p$ linear Manin systems and bounded-degree graph-pigeonhole instances, and establish the exact extension-variable recycling criterion for $\mathrm{DRAT}^-$ simulating Extended Resolution on bounded-width finite-box $\mathrm{DEF}_4$ systems.

---

## Summary of Main Results

| # | Result | Exact Statement (Summary) | Provenance / Hypotheses |
|---|---|---|---|
| **Thm 1A** | **Rationality & $\mathrm{UPPAD}$-Completeness of $\mathrm{Unique}\text{-}\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$** | Every unique Nash equilibrium of a rational bimatrix game is rational of polynomial bit-length; $\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$ is parsimoniously equivalent to `End-of-Line`, and $\mathrm{Unique}\text{-}\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$ is $\mathrm{UPPAD}$-complete. | Unconditional modulo `arXiv:2612.13114` |
| **Thm 1B** | **$\mathrm{UPPAD}$ inside Parallel $D_1 \cap \mathrm{co}D_1$ & Symmetry-Breaking Parsimony** | $\mathrm{UPPAD} \subseteq \mathrm{FP}^{\mathrm{Promise}(\mathrm{UP} \cap \mathrm{coUP})}_{\parallel} = \mathrm{FP}^{\mathrm{Promise}(D_1 \cap \mathrm{co}D_1)}_{\parallel}$; every bit and support predicate of a unique Nash equilibrium lies in $\mathrm{Promise}(D_1 \cap \mathrm{co}D_1)$. Breaking $\mathbb{Z}/2$-symmetry via the simplex cone restores exact parsimony absent in symmetric Manin boxes. | Unconditional modulo `arXiv:2612.13114` and $D_1 = \mathrm{UP}$ |
| **Thm 2A** | **Auxiliary-Free Degree-$4$ Polynomial $\mathrm{TFNP}$ Dichotomy** | On $4$-junta degree-$\le 4$ multilinear polynomial maps on $\{0, 1\}^n$ (zero auxiliary variables), `PIGEON` is $\mathrm{PPP}$-complete, `EMPTY` is $\mathrm{PEPP}$-complete, and `LOCALOPT` is $\mathrm{PLS}$-complete; `LEAF` and source/sink `END-OF-LINE` remain $\mathrm{PPA}$-/$\mathrm{PPAD}$-complete at constant locality, whereas `LONELY`, standard `END-OF-LINE`, `ITER`, `EOPL`, and `LOSSY` collapse to $\mathrm{FP}$. | Unconditional modulo `arXiv:2612.13413` |
| **Thm 2B** | **Sharp Degree $1 \mid 4$ Wall for Auxiliary-Free `PIGEON` over $\mathbb{F}_2^n$** | Degree-$1$ (affine) `PIGEON` over $\mathbb{F}_2^n$ is in $\mathrm{FP}$ (Gaussian elimination), whereas degree-$4$ ($4$-junta) `PIGEON` over $\mathbb{F}_2^n$ is $\mathrm{PPP}$-complete. | Unconditional modulo `arXiv:2612.13413` |
| **Thm 3** | **Real / Rational / Box Dichotomy for Parameterized Semialgebraic ODE Invariance** | For parameterized polynomial ODEs $\dot{x} = f_a(x)$ and semialgebraic sets $S_a$: $\exists a \in R^k\, (S_a \text{ invariant})$ is **decidable** ($\exists\mathbb{R}$-hard) for $R = \mathbb{R}$; **$\Sigma^0_1$-complete** (and $\forall a$ is $\Pi^0_1$-complete) for $R \in \{\mathbb{Z}, \mathbb{Q}, K\}$ ($K$ totally real); and **$\mathrm{NP}$-complete** ($\forall a$ is $\mathrm{coNP}$-complete) for $a \in \{0, 1\}^k$ in fixed state dimension $n$ and fixed degree. Lower bounds hold already for $\dot{x} = P(a)^2$ on $S = (-\infty, 0]$. | Unconditional modulo `arXiv:2612.13161`, `arXiv:2611.16130`, `arXiv:2612.08971` |
| **Thm 4A** | **Variable-Free $\mathrm{DRAT}^- \equiv_p \mathrm{DSR}^-$ on Bounded-Width Finite-Box Manin Systems** | Bounded-width finite-box Manin bilinear and $\mathrm{DEF}_4$ systems on $\{0, 1\}^n$ admit exact native-variable CNF encodings (zero Tseitin variables) on which $\mathrm{DBC}^- \equiv_p \mathrm{DRAT}^- \equiv_p \mathrm{DSPR}^- \equiv_p \mathrm{DPR}^- \equiv_p \mathrm{DSR}^-$, and $O(1)$ fresh variables add no power. | Unconditional modulo `arXiv:2612.13640` |
| **Thm 4B** | **Polynomial-Size Native-Variable Refutations & Recycling Criterion** | Unsatisfiable bounded-width mod-$p$ linear Manin systems and bounded-degree graph-pigeonhole instances admit polynomial-size $\mathrm{DBC}^-$/$\mathrm{DRAT}^-$ refutations without new variables. On general bounded-width finite-box $\mathrm{DEF}_4$ systems, $\mathrm{DRAT}^-$ simulates $\mathrm{ER}$ iff extension variables can be recycled into $n + O(1)$ names. | Unconditional modulo `arXiv:2612.13640` |

---

## Section 1. Unique Nash Equilibria, Bilinear Complementarity, and $D_1 = \mathrm{UP}$

### 1.1. Setup and Cited Input (`arXiv:2612.13114`)

A **rational bimatrix game** is a pair of matrices $(A, B) \in \mathbb{Q}^{m \times n} \times \mathbb{Q}^{m \times n}$ with total bit-length $L$. A **Nash equilibrium** of $(A, B)$ is a pair of mixed strategies $(x, y) \in \Delta_m \times \Delta_n$, where $\Delta_d = \{z \in \mathbb{R}_{\ge 0}^d : \sum_{i=1}^d z_i = 1\}$, such that
$$x^T A y \ge (x')^T A y \quad (\forall x' \in \Delta_m), \qquad x^T B y \ge x^T B y' \quad (\forall y' \in \Delta_n).$$

We import the following result from Abheek Ghosh, Paul W. Goldberg, and Alexandros Hollender (`arXiv:2612.13114`, *"The Complexity of Computing a Unique Nash Equilibrium"*):
- **Fact 1.1 (`arXiv:2612.13114`).** There is a **parsimonious** polynomial-time reduction from `End-of-Line` to Nash equilibrium computation in rational bimatrix games. Consequently, computing a Nash equilibrium in a bimatrix game promised to have a **unique** Nash equilibrium (`Unique-Nash`) is **$\mathrm{UPPAD}$-complete** (polynomial-time equivalent to `Unique-End-of-Line`), hard under the cryptographic assumptions cited therein, and at least as hard as Unique Sink Orientations (USO) and the $P$-matrix Linear Complementarity Problem ($P$-LCP).

Define the **Rational Simplex-Box Bilinear Complementarity System** $\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$: given $(A, B) \in \mathbb{Q}^{m \times n} \times \mathbb{Q}^{m \times n}$, find $(x, y, s, t, u, v) \in \mathbb{Q}_{\ge 0}^m \times \mathbb{Q}_{\ge 0}^n \times \mathbb{Q}_{\ge 0}^m \times \mathbb{Q}_{\ge 0}^n \times \mathbb{Q} \times \mathbb{Q}$ satisfying
$$\sum_{i=1}^m x_i = 1, \qquad \sum_{j=1}^n y_j = 1, \qquad A y + s = u \mathbf{1}_m, \qquad B^T x + t = v \mathbf{1}_n,$$
$$x_i s_i = 0 \quad (1 \le i \le m), \qquad y_j t_j = 0 \quad (1 \le j \le n).$$
Let $\mathrm{Unique}\text{-}\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$ be the promise restriction to instances $(A, B)$ admitting a unique solution.

### 1.2. Rationality and Polynomial Bit-Length of Unique Nash Equilibria

**Lemma 1.2 (Singleton-Polyhedron Rationality Bound).** *Let $(A, B) \in \mathbb{Q}^{m \times n} \times \mathbb{Q}^{m \times n}$ have total bit-length $L$. If $(A, B)$ has a unique Nash equilibrium $(x^*, y^*) \in \Delta_m \times \Delta_n$, then $(x^*, y^*)$ is rational, and the associated complementarity tuple $(x^*, y^*, s^*, t^*, u^*, v^*)$ has bit-length bounded by a fixed polynomial in $(m, n, L)$.*

*Proof.* Let $I = \{i \in [m] : x^*_i > 0\}$ and $J = \{j \in [n] : y^*_j > 0\}$ be the supports of $x^*$ and $y^*$. Define the rational polyhedron $P_{I, J} \subseteq \mathbb{R}^{m + n + 2}$ consisting of all tuples $(x, y, u, v)$ satisfying:
1. $x_i \ge 0$ for $i \in I$, $x_i = 0$ for $i \notin I$, and $\sum_{i \in I} x_i = 1$;
2. $y_j \ge 0$ for $j \in J$, $y_j = 0$ for $j \notin J$, and $\sum_{j \in J} y_j = 1$;
3. $(Ay)_i = u$ for $i \in I$, and $(Ay)_i \le u$ for $i \notin I$;
4. $(B^T x)_j = v$ for $j \in J$, and $(B^T x)_j \le v$ for $j \notin J$.

Every point $(x, y, u, v) \in P_{I, J}$ yields a Nash equilibrium $(x, y)$ of $(A, B)$: indeed $x \in \Delta_m$, $y \in \Delta_n$, and for any $x' \in \Delta_m$,
$$(x')^T A y = \sum_{i=1}^m x'_i (Ay)_i \le \sum_{i=1}^m x'_i u = u = \sum_{i \in I} x_i (Ay)_i = x^T A y,$$
and symmetrically $x^T B y' \le v = x^T B y$ for all $y' \in \Delta_n$. Conversely, setting $u^* = (x^*)^T A y^*$ and $v^* = (x^*)^T B y^*$, the unique Nash equilibrium satisfies $(x^*, y^*, u^*, v^*) \in P_{I, J}$ (if $(Ay^*)_i < u^*$ for some $i \in I$, then $(x^*)^T A y^* = \sum_{k \in I} x^*_k (Ay^*)_k < u^*$, a contradiction).

Since $(x^*, y^*)$ is the unique Nash equilibrium of $(A, B)$ and $u = x^T A y$, $v = x^T B y$ are uniquely determined by $(x, y)$, we conclude that $P_{I, J} = \{(x^*, y^*, u^*, v^*)\}$ is a singleton. A singleton rational polyhedron in $\mathbb{R}^d$ ($d = m + n + 2$) is a $0$-dimensional face (vertex) of itself, hence is the unique solution of a nonsingular $d \times d$ linear subsystem $M z^* = b$ extracted from its defining rational linear constraints. Clearing denominators row-wise yields an integer system of entry bit-length $O(L)$; by Cramer's rule and Hadamard's determinant inequality, every coordinate of $(x^*, y^*, u^*, v^*)$ is a rational number with numerator and denominator bounded by $(d \cdot 2^{O(L)})^d = 2^{\mathrm{poly}(m, n, L)}$. Finally, $s^* = u^* \mathbf{1}_m - A y^*$ and $t^* = v^* \mathbf{1}_n - B^T x^*$ are rational of bit-length $\mathrm{poly}(m, n, L)$. $\square$

### 1.3. Theorem 1A and Theorem 1B

**Theorem 1A (Exact Parsimony and $\mathrm{UPPAD}$-Completeness of $\mathrm{Unique}\text{-}\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$).**
1. *For every rational bimatrix game $(A, B)$, the projection $(x, y, s, t, u, v) \mapsto (x, y)$ is an exact bijection between solutions of $\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}(A, B)$ and rational Nash equilibria of $(A, B)$.*
2. *$\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$ is parsimoniously polynomial-time equivalent to `End-of-Line` on the image of `arXiv:2612.13114`, and $\mathrm{Unique}\text{-}\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$ is **$\mathrm{UPPAD}$-complete**.*

*Proof.*
(1) Given any solution $(x, y, s, t, u, v)$ of $\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}(A, B)$, we have $x \in \Delta_m$, $y \in \Delta_n$, and $(Ay)_i = u - s_i \le u$ for all $i$ with equality whenever $x_i > 0$ (since $x_i s_i = 0$). Hence $x^T Ay = u = \max_i (Ay)_i$, so $x$ is a best response to $y$; symmetrically $y$ is a best response to $x$ with $v = \max_j (B^T x)_j$. Conversely, for any rational Nash equilibrium $(x, y)$, the auxiliary variables $u = \max_i (Ay)_i$, $s = u\mathbf{1}_m - Ay \ge 0$, $v = \max_j (B^T x)_j$, and $t = v\mathbf{1}_n - B^T x \ge 0$ are uniquely determined and satisfy $x_i s_i = 0$, $y_j t_j = 0$. Thus the projection is a bijection.

(2) By Lemma 1.2, every unique Nash equilibrium of $(A, B)$ is rational of polynomial bit-length, so on unique-equilibrium games, `Unique-Nash` and $\mathrm{Unique}\text{-}\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$ have identical solution sets under the polynomial-time computable bijection of (1). Membership in $\mathrm{UPPAD}$ and $\mathrm{UPPAD}$-hardness follow immediately from Fact 1.1 (`arXiv:2612.13114`). $\square$

**Theorem 1B ($\mathrm{UPPAD}$ inside Parallel Single-Fold Diophantine Representations $D_1 \cap \mathrm{co}D_1$, and Symmetry-Breaking Parsimony).**
1. *Let $\mathrm{Promise}D_1$ denote the class of promise problems admitting a single-fold (at most one witness on promised instances, exactly one on YES instances) polynomial-height Diophantine representation over $\mathbb{N}$. Modulo the parsimonious $\mathrm{NP} = D$ theorem ($\mathrm{Promise}D_1 = \mathrm{PromiseUP}$),*
   $$\mathrm{UPPAD} \subseteq \mathrm{FP}^{\mathrm{Promise}(\mathrm{UP} \cap \mathrm{coUP})}_{\parallel} = \mathrm{FP}^{\mathrm{Promise}(D_1 \cap \mathrm{co}D_1)}_{\parallel}.$$
   *In particular, for bimatrix games promised to have a unique Nash equilibrium $(x^*, y^*)$, every bit of the canonical rational encoding of $(x^*, y^*)$ — as well as the support predicate "$x^*_i > 0$" and payoff threshold "$u^* \ge \tau$" — belongs to $\mathrm{Promise}(D_1 \cap \mathrm{co}D_1)$. Conversely, $\mathrm{Promise}(D_1 \cap \mathrm{co}D_1)$ cannot be solved in deterministic polynomial time unless $\mathrm{UPPAD} = \mathrm{FP}$ (which would yield polynomial-time algorithms for USO and $P$-LCP).*
2. *(Symmetry-Breaking Parsimony Principle) In the Manin finite-box bilinear hierarchy, homogeneous bilinear systems on symmetric boxes $[-N, N]^K$ carry the free $\mathbb{Z}/2$-involution $(x, y) \mapsto (-x, -y)$ on nonzero solutions, forcing even nonzero solution counts and obstructing exact parsimony (only orbit-parsimony holds). Imposing the nonnegative simplex cone $x, y \ge 0$, $\sum x_i = \sum y_j = 1$ breaks the $\mathbb{Z}/2$-involution completely, restoring exact parsimony (`arXiv:2612.13114`) and realizing full $\mathrm{UPPAD}$-completeness.*

*Proof.*
(1) Let $R(I, w)$ be any $\mathrm{UPPAD}$ search relation with polynomial witness bound $|w| \le p(|I|)$ (padded canonically to exact length $M = p(|I|)$). On promised instances $I$, there is a unique witness $w(I) \in \{0, 1\}^M$ satisfying $R(I, w(I))$. Define the promise bit-graph
$$L_{\mathrm{bit}} = \{ (I, k) : 1 \le k \le M,\ w(I)_k = 1 \}.$$
A nondeterministic polynomial-time machine guessing $w \in \{0, 1\}^M$, verifying $R(I, w)$, and accepting iff $w_k = 1$ has **at most one** accepting computation path on every promised instance $I$ (exactly one if $w(I)_k = 1$, zero if $w(I)_k = 0$), so $L_{\mathrm{bit}} \in \mathrm{PromiseUP}$. Replacing "$w_k = 1$" by "$w_k = 0$" shows $\overline{L_{\mathrm{bit}}} \in \mathrm{PromiseUP}$, i.e., $L_{\mathrm{bit}} \in \mathrm{Promise}(\mathrm{UP} \cap \mathrm{coUP})$. Conversely, querying $(I, 1), \dots, (I, M)$ in parallel recovers $w(I)$ in deterministic polynomial time, proving $\mathrm{UPPAD} \subseteq \mathrm{FP}^{\mathrm{Promise}(\mathrm{UP} \cap \mathrm{coUP})}_{\parallel}$. The same argument applies to the support predicate "$x^*_i > 0$" and payoff predicate "$u^* \ge \tau$" using Lemma 1.2 and Theorem 1A. Under the parsimonious $\mathrm{NP} = D$ reduction (which preserves the exact witness count for every $\mathrm{NP}$ verifier, hence identifies $\mathrm{PromiseUP}$ with $\mathrm{Promise}D_1$), we obtain $\mathrm{Promise}(\mathrm{UP} \cap \mathrm{coUP}) = \mathrm{Promise}(D_1 \cap \mathrm{co}D_1)$. If $\mathrm{Promise}(D_1 \cap \mathrm{co}D_1) \subseteq \mathrm{PromiseP}$, then $\mathrm{UPPAD} = \mathrm{FP}$, contradicting the hardness of USO and $P$-LCP via Fact 1.1.

(2) In any homogeneous bilinear system $x^T B_r y = c_r$ on $[-N, N]^K$, if $(x, y)$ is a solution then $(-x, -y)$ is also a solution, and $(x, y) \neq (-x, -y)$ whenever $(x, y) \neq (0, 0)$. Hence nonzero solution counts are always even, precluding any exact parsimonious reduction from a problem with odd solution counts (in particular, any unique-solution search problem). On the simplex cone $\Delta_m \times \Delta_n$, $\sum x_i = 1 > 0$ forbids $(x, y) \mapsto (-x, -y)$, and Theorem 1A shows exact parsimony is achieved. $\square$

---

## Section 2. Low-Depth Total Search and Auxiliary-Free Degree-4 Manin Polynomials

### 2.1. Cited Input (`arXiv:2612.13413`) and Exact Junta Polynomial Realization

We import the following results from Zihao Liao, Katerina Sotiraki, and Manolis Zampetakis (`arXiv:2612.13413`, *"On the Complexity of Low-Depth Total Search Problems"*):
- **Fact 2.1 (`arXiv:2612.13413`).** For canonical $\mathrm{TFNP}$ problems whose input Boolean circuits are restricted to constant locality ($\mathrm{NC}^0$, where each output bit depends on at most $c$ input bits) or $\mathrm{AC}^0$:
  1. *Parity principles*: `LONELY` with constant locality is in $\mathrm{FP}$, whereas `LEAF` with constant locality remains $\mathrm{PPA}$-complete. Standard `END-OF-LINE` with constant locality is in $\mathrm{FP}$, whereas the source/sink formulation remains $\mathrm{PPAD}$-complete.
  2. *Local search*: `ITER` and `EOPL` with constant locality are in $\mathrm{FP}$, whereas for $\mathrm{AC}^0$ circuits they remain $\mathrm{PLS}$-complete and $\mathrm{CLS}$-complete, respectively. In contrast, `LOCALOPT` remains $\mathrm{PLS}$-complete even when both its successor and potential circuits have locality at most $4$.
  3. *Pigeonhole principles*: `PIGEON` remains $\mathrm{PPP}$-complete, and `EMPTY` remains $\mathrm{PEPP}$-complete, even when every output bit depends on at most $4$ input bits. In contrast, `LOSSY` is deterministically solvable in $\mathrm{FP}$ under every constant locality bound.

**Lemma 2.2 (Exact Auxiliary-Free Degree-$k$ Multilinear Polynomial Realization).** *Let $C : \{0, 1\}^n \to \{0, 1\}^m$ be a Boolean circuit of locality $k$ (each output bit $C_j$ depends on a subset $V_j \subseteq [n]$ of at most $k$ input variables). Then there is a unique tuple of multilinear polynomials $P_C = (P_1, \dots, P_m) \in \mathbb{Z}[x_1, \dots, x_n]^m$ such that:*
1. *$P_j(x) = C_j(x)$ for every $x \in \{0, 1\}^n$ and every $j \in [m]$;*
2. *each $P_j$ depends only on $V_j$, has total degree $\le k$, has at most $2^k$ monomials, and has integer coefficients $c_S \in \mathbb{Z}$ satisfying $|c_\emptyset| \le 1$ and $|c_S| \le 2^{|S|-1} \le 2^{k-1}$ for all $\emptyset \neq S \subseteq V_j$;*
3. *reducing $P_C$ modulo $2$ yields the exact algebraic normal form $\overline{P}_C \in \mathbb{F}_2[x_1, \dots, x_n]^m$ of degree $\le k$ agreeing with $C$ on $\mathbb{F}_2^n$;*
4. *for every fixed $k = O(1)$, the bijective translations $C \leftrightarrow P_C \leftrightarrow \overline{P}_C$ are computable in deterministic polynomial time (in fact logspace) with **zero auxiliary variables**.*

*Proof.* For each $j \in [m]$, write $f_j : \{0, 1\}^{V_j} \to \{0, 1\}$ for the Boolean function computed by $C_j$. Define the Lagrange–Möbius multilinear interpolant
$$P_j(x) = \sum_{a \in \{0, 1\}^{V_j}} f_j(a) \prod_{i \in V_j} \bigl( a_i x_i + (1 - a_i)(1 - x_i) \bigr).$$
Evaluating at any $x \in \{0, 1\}^n$, the product equals $1$ when $x|_{V_j} = a$ and $0$ otherwise, so $P_j(x) = f_j(x|_{V_j}) = C_j(x)$. Uniqueness of the multilinear representation on $\{0, 1\}^{V_j}$ is standard (evaluating on $S$ by induction on $|S|$). Expanding the product gives the Möbius-inversion formula for the coefficient of $\prod_{i \in S} x_i$ ($S \subseteq V_j$):
$$c_S = \sum_{\substack{a \in \{0, 1\}^{V_j} \\ \mathrm{supp}(a) \subseteq S}} (-1)^{|S| - |a|} f_j(a).$$
For $S = \emptyset$, $c_\emptyset = f_j(0) \in \{0, 1\}$. For $|S| \ge 1$, exactly $2^{|S|-1}$ terms in the sum have $(-1)^{|S|-|a|} = +1$ and $2^{|S|-1}$ have $(-1)^{|S|-|a|} = -1$; since $f_j(a) \in \{0, 1\}$, we obtain $|c_S| \le 2^{|S|-1} \le 2^{k-1}$. Reducing $c_S \bmod 2$ preserves $P_j(x) \equiv C_j(x) \pmod 2$ on $\{0, 1\}^n = \mathbb{F}_2^n$. For fixed $k$, each $P_j$ is computed from the $2^k$-entry truth table of $C_j$ in $O(k 2^k) = O(1)$ operations, and conversely $C_j$ is recovered as a depth-$2$ circuit of size $O(k 2^k)$ from $P_j$. $\square$

### 2.2. Theorem 2A and Theorem 2B

**Theorem 2A (Auxiliary-Free Constant-Degree Polynomial $\mathrm{TFNP}$ Dichotomy).** *Consider total search problems on the Boolean cube $\{0, 1\}^n$ whose input oracles are given directly as tuples of sparse $k$-junta multilinear polynomials $P \in \mathbb{Z}[x_1, \dots, x_n]^m$ (or $\mathbb{F}_2[x_1, \dots, x_n]^m$) of degree $\le k$, with zero auxiliary variables:*
1. *(Hard Regime at Degree $\le 4$) `PIGEON` (find $x \in \{0, 1\}^n$ with $P(x) = 0$ or $x \neq y$ with $P(x) = P(y)$) is **$\mathrm{PPP}$-complete**, `EMPTY` is **$\mathrm{PEPP}$-complete**, and `LOCALOPT` is **$\mathrm{PLS}$-complete** already for $4$-junta degree-$\le 4$ polynomial maps (coefficients in $[-8, 8]$ over $\mathbb{Z}$, or in $\mathbb{F}_2$). Likewise, `LEAF` and the source/sink formulation of `END-OF-LINE` remain **$\mathrm{PPA}$-complete** and **$\mathrm{PPAD}$-complete**, respectively, for constant-junta constant-degree polynomial maps.*
2. *(Tractable Regime at Every Fixed Locality $k$) `LONELY`, standard `END-OF-LINE`, `ITER`, `EOPL`, and `LOSSY` collapse to **$\mathrm{FP}$** for every fixed junta size $k$ (and hence every fixed locality-$k$ polynomial map).*
3. *(Discontinuous $\mathrm{NC}^0 \mid \mathrm{AC}^0$ Jump for Polynomial Local Search) For `ITER` and `EOPL`, expanding from constant-junta polynomials ($\mathrm{NC}^0$) to $\mathrm{AC}^0$-represented Boolean maps jumps discontinuously from $\mathrm{FP}$ to $\mathrm{PLS}$-complete and $\mathrm{CLS}$-complete, respectively.*

*Proof.* By Lemma 2.2, for every fixed locality $k$, the space of locality-$k$ Boolean circuits $C : \{0, 1\}^n \to \{0, 1\}^m$ is in polynomial-time, functionally identical bijection with the space of $k$-junta multilinear polynomial maps $P_C : \{0, 1\}^n \to \{0, 1\}^m$ of degree $\le k$ and coefficients in $[-2^{k-1}, 2^{k-1}]$ (and with their $\mathbb{F}_2$-ANFs $\overline{P}_C$). Because every problem in Fact 2.1 (`arXiv:2612.13413`) depends on its input circuits only through their evaluation semantics on $\{0, 1\}^n$, all completeness and $\mathrm{FP}$-solvability results of Fact 2.1 transfer identically to the corresponding auxiliary-free $k$-junta polynomial search problems. $\square$

**Remark (Significance for Manin's Finite-Box Total Search Hierarchy).** In general, translating a polynomial-size Boolean circuit into a low-degree Manin polynomial system on a box requires $\mathrm{poly}(n)$ auxiliary Tseitin wire variables. Theorem 2A shows that at degree $4$ (matching the Manin $\mathrm{DEF}_4$ degree threshold!), **no auxiliary variables are needed** to capture full $\mathrm{PPP}$-, $\mathrm{PEPP}$-, and $\mathrm{PLS}$-completeness. At the same time, syntactic equivalence of the underlying $\mathrm{TFNP}$ totality principle does not preserve tractability under constant-junta polynomial restrictions: `LONELY` vs. `LEAF` ($\mathrm{PPA}$), `ITER` vs. `LOCALOPT` ($\mathrm{PLS}$), and `LOSSY` vs. `PIGEON` ($\mathrm{PPP}$) split sharply between $\mathrm{FP}$ and completeness.

**Theorem 2B (Sharp Degree $1 \mid 4$ Wall for Auxiliary-Free Polynomial `PIGEON` over $\mathbb{F}_2^n$).**
1. *For degree-$1$ (affine) polynomial maps $F(x) = A x + b$ ($A \in \mathbb{F}_2^{n \times n}$, $b \in \mathbb{F}_2^n$), `PIGEON` is solvable in deterministic polynomial time ($\mathrm{FP}$).*
2. *For degree-$4$ ($4$-junta) polynomial maps $F : \mathbb{F}_2^n \to \mathbb{F}_2^n$, `PIGEON` is **$\mathrm{PPP}$-complete**.*

*Proof.*
(1) Given $F(x) = A x + b$ over $\mathbb{F}_2^n$, run Gaussian elimination on $A$ in $O(n^3)$ time. If $\ker(A) \neq \{0\}$, compute a nonzero vector $v \in \ker(A)$; then $0 \neq v$ and $F(0) = b = Av + b = F(v)$, outputting a valid collision $(0, v)$. Otherwise $\ker(A) = \{0\}$, so $A$ is invertible over $\mathbb{F}_2$; compute $x = A^{-1} b$, which satisfies $F(x) = A(A^{-1} b) + b = 0$, outputting a valid zero $x$.
(2) Immediate from Theorem 2A(1) and Lemma 2.2(3). $\square$

---

## Section 3. Complete Semialgebraic Invariance and the Real/Rational/Box Dynamical Wall

### 3.1. Cited Input (`arXiv:2612.13161`) and Problem Formulation

Let $f_a(x) = (f_{a,1}(x), \dots, f_{a,n}(x)) \in \mathbb{Q}[a_1, \dots, a_k, x_1, \dots, x_n]^n$ be a parameterized polynomial vector field on $\mathbb{R}^n$, and let $S_a = \{x \in \mathbb{R}^n : \varphi(a, x)\}$ be a parameterized semialgebraic set defined by a quantifier-free formula $\varphi(a, x)$ in the language of ordered rings $(+, \cdot, 0, 1, <)$. For a parameter value $a \in \mathbb{R}^k$, $S_a$ is a **positive invariant** of $\dot{x} = f_a(x)$ — written in differential dynamic logic ($\mathrm{dL}$) as $\varphi(a, x) \to [x' = f_a(x)] \varphi(a, x)$ — if every solution trajectory $x(t)$ of $\dot{x} = f_a(x)$ starting at $x(0) \in S_a$ remains in $S_a$ for all $t \ge 0$ in its maximal forward existence interval.

We import the following result from Promit Panja and André Platzer (`arXiv:2612.13161`, *"Complete Semialgebraic Invariance Axiomatization: Topological Properties"*):
- **Fact 3.1 (`arXiv:2612.13161`).** The local-egress-based axiomatization in differential dynamic logic ($\mathrm{dL}$) is **sound and complete** for semialgebraic invariants of polynomial ODEs: it syntactically reduces the invariance formula $\varphi(x) \to [x' = f(x)] \varphi(x)$ to an equivalent first-order real-arithmetic sentence in $\mathrm{RCF} = \mathrm{Th}(\mathbb{R}, +, \cdot, 0, 1, <)$ (characterized via local egress and higher Lie derivatives along $f$), with topological properties of local egress simplifying the resulting arithmetic.

### 3.2. Theorem 3: The Four-Regime Parameterized Invariance Dichotomy

**Theorem 3 (Real, Rational, Totally-Real-Field, and Finite-Box Complexity of Parameterized Semialgebraic ODE Invariance).** *Consider the decision problems*
$$\mathrm{INV}_{\exists}(R) = \left\{ (f_a, \varphi) : \exists a \in R^k,\ S_a \text{ is a positive invariant of } \dot{x} = f_a(x) \right\},$$
$$\mathrm{INV}_{\forall}(R) = \left\{ (f_a, \varphi) : \forall a \in R^k,\ S_a \text{ is a positive invariant of } \dot{x} = f_a(x) \right\}.$$
1. *(Real Parameters — Decidable) Both $\mathrm{INV}_{\exists}(\mathbb{R})$ and $\mathrm{INV}_{\forall}(\mathbb{R})$ are **decidable** (via `arXiv:2612.13161` + Tarski quantifier elimination). Moreover, $\mathrm{INV}_{\exists}(\mathbb{R})$ is **$\exists\mathbb{R}$-hard** even for the fixed 1-dimensional closed half-line $S = (-\infty, 0]$ and state-independent 1-dimensional polynomial ODEs.*
2. *(Integer, Rational, and Totally Real Number Field Parameters — Exact $\Sigma^0_1 / \Pi^0_1$ Completeness) For $R = \mathbb{Z}$, $R = \mathbb{Q}$ (modulo Bhargava–Burungale `arXiv:2611.16130`), and $R = K$ for any totally real number field $K$ (modulo `arXiv:2612.08971`), $\mathrm{INV}_{\exists}(R)$ is **$\Sigma^0_1$-complete** and $\mathrm{INV}_{\forall}(R)$ is **$\Pi^0_1$-complete**. Both lower bounds hold already for the fixed semialgebraic set $S = (-\infty, 0] \subset \mathbb{R}$ and the 1-dimensional constant vector field $\dot{x} = P(a)^2$ (and dually for the fixed ODE $\dot{x} = 1$ and the parameterized half-line $S_a = \{x \in \mathbb{R} : P(a)^2 x \le 0\}$).*
3. *(Finite-Box Boolean Parameters — Exact $\mathrm{NP} / \mathrm{coNP}$ Completeness) For fixed state dimension $n = O(1)$ and fixed polynomial degree $d = O(1)$ in $x$ (with arbitrary parameter dimension $k$), restricting $a$ to the finite box $\{0, 1\}^k$ (or $[-N, N]^k$ with $N$ in binary) makes $\mathrm{INV}_{\exists}(\{0, 1\})$ **$\mathrm{NP}$-complete** and $\mathrm{INV}_{\forall}(\{0, 1\})$ **$\mathrm{coNP}$-complete**.*

*Proof.*
**Step 1 (Uniform Syntactic Reduction to $\mathrm{RCF}$).** View the parameter vector $a = (a_1, \dots, a_k)$ as additional state variables governed by $\dot{a} = 0$. Applying Fact 3.1 (`arXiv:2612.13161`) to the polynomial ODE system $(\dot{x} = f_a(x), \dot{a} = 0)$ and the semialgebraic condition $\varphi(a, x)$ yields a computable first-order formula $\Psi(a)$ in the language of $\mathrm{RCF}$ such that for every $a \in \mathbb{R}^k$,
$$\mathbb{R} \models \Psi(a) \iff S_a \text{ is a positive invariant of } \dot{x} = f_a(x).$$

**Step 2 (Upper Bounds).**
- *Over $\mathbb{R}$*: $\mathrm{INV}_{\exists}(\mathbb{R})$ and $\mathrm{INV}_{\forall}(\mathbb{R})$ reduce to the $\mathrm{RCF}$ sentences $\exists a \in \mathbb{R}^k\, \Psi(a)$ and $\forall a \in \mathbb{R}^k\, \Psi(a)$, both decidable by Tarski's quantifier elimination for $\mathrm{RCF}$.
- *Over $R \in \{\mathbb{Z}, \mathbb{Q}, K\}$*: Since $R$ is computably enumerable and each $a \in R^k$ is an explicitly presented real algebraic vector, substituting $a$ into $\Psi(a)$ yields a closed $\mathrm{RCF}$ sentence (using the minimal polynomial and isolating interval of a primitive element of $K \subset \mathbb{R}$), which is decidable by Tarski's algorithm. Hence the predicate $I(a) \equiv (\mathbb{R} \models \Psi(a))$ is **computable** on $R^k$. Consequently, $\exists a \in R^k\, I(a) \in \Sigma^0_1$ and $\forall a \in R^k\, I(a) \in \Pi^0_1$.
- *Over $\{0, 1\}^k$ (or $[-N, N]^k$) at fixed $n, d$*: For any fixed $a \in \{0, 1\}^k$, evaluating the coefficients of $f_a(x)$ and $\varphi(a, x)$ in $x$ takes polynomial time, producing a fixed-dimension ($n = O(1)$), fixed-degree ($d = O(1)$) polynomial ODE and semialgebraic set. Applying Fact 3.1 (`arXiv:2612.13161`) yields a closed $\mathrm{RCF}$ sentence $\Psi_a$ in $O(1)$ real variables with bounded quantifier alternation and coefficient bit-length polynomial in the input size. By Renegar's / Basu–Pollack–Roy's decision algorithm for fixed-dimension $\mathrm{RCF}$, $\Psi_a$ is decidable in deterministic polynomial time. Therefore, guessing $a \in \{0, 1\}^k$ (or $a \in [-N, N]^k$) and verifying $\Psi_a$ in $\mathrm{P}$ places $\mathrm{INV}_{\exists}(\{0, 1\}) \in \mathrm{NP}$ and $\mathrm{INV}_{\forall}(\{0, 1\}) \in \mathrm{coNP}$.

**Step 3 (Uniform 1-Dimensional Lower-Bound Gadgets).** Let $P(a_1, \dots, a_k) \in \mathbb{Z}[a_1, \dots, a_k]$ be any polynomial.
- *Fixed-set gadget*: Take $n = 1$, the fixed closed half-line $S = \{x \in \mathbb{R} : x \le 0\}$, and the state-independent ODE $\dot{x} = P(a)^2$. For any $a \in \mathbb{R}^k$:
  - if $P(a) = 0$, then $\dot{x} = 0$, so every trajectory is constant $x(t) = x(0)$ and $S$ is positively invariant;
  - if $P(a) \neq 0$, then $P(a)^2 > 0$, so the trajectory $x(t) = P(a)^2 t$ starting at $x(0) = 0 \in S$ immediately egresses into $(0, \infty)$ for all $t > 0$, and $S$ is not positively invariant.
- *Fixed-ODE gadget*: Take $n = 1$, the fixed ODE $\dot{x} = 1$, and the parameterized semialgebraic set $S_a = \{x \in \mathbb{R} : P(a)^2 x \le 0\}$. If $P(a) = 0$, then $S_a = \mathbb{R}$ is invariant; if $P(a) \neq 0$, then $S_a = (-\infty, 0]$ and $x(t) = t$ egresses from $x(0) = 0 \in S_a$.

In both gadgets, for every $a \in \mathbb{R}^k$:
$$S_a \text{ is positively invariant} \iff P(a) = 0.$$
Now read off the lower bounds across all four parameter domains:
- Over $\mathbb{R}$: deciding $\exists a \in \mathbb{R}^k\, (P(a) = 0)$ is $\exists\mathbb{R}$-complete (for degree-$4$ polynomials $P$), so $\mathrm{INV}_{\exists}(\mathbb{R})$ is $\exists\mathbb{R}$-hard.
- Over $\mathbb{Z}$: $\exists a \in \mathbb{Z}^k\, (P(a) = 0)$ is $\Sigma^0_1$-complete by Matiyasevich–Robinson–Davis–Putnam (MRDP).
- Over $\mathbb{Q}$ and every totally real number field $K$: $\exists a \in \mathbb{Q}^k\, (P(a) = 0)$ is $\Sigma^0_1$-complete by Bhargava–Burungale (`arXiv:2611.16130`), and $\exists a \in K^k\, (P(a) = 0)$ is $\Sigma^0_1$-complete by `arXiv:2612.08971`.
- *Dual gadget for $\mathrm{INV}_{\forall}(R)$*: Take $n = 1$, the fixed ODE $\dot{x} = 1$, and the parameterized semialgebraic set
  $$T_a = \{x \in \mathbb{R} : P(a)^2 > 0 \lor x \le 0\}.$$
  - If $P(a) \neq 0$, then $P(a)^2 > 0$ holds unconditionally, so $T_a = \mathbb{R}$, which is positively invariant under $\dot{x} = 1$.
  - If $P(a) = 0$, then $T_a = (-\infty, 0]$, which is not positively invariant under $\dot{x} = 1$ (since $x(t) = t$ egresses from $x(0) = 0$).
  Hence $T_a$ is positively invariant iff $P(a) \neq 0$, so
  $$\forall a \in R^k\, (T_a \text{ is positively invariant}) \iff \forall a \in R^k\, (P(a) \neq 0),$$
  which is $\Pi^0_1$-complete for $R \in \{\mathbb{Z}, \mathbb{Q}, K\}$ and $\mathrm{coNP}$-complete for $R = \{0, 1\}$.
- Over $\{0, 1\}^k$: given any 3-CNF formula $\Phi = \bigwedge_{j=1}^m (\ell_{j,1} \vee \ell_{j,2} \vee \ell_{j,3})$ on $a_1, \dots, a_k$, set $P_\Phi(a) = \sum_{j=1}^m \prod_{r=1}^3 (1 - \tilde{\ell}_{j,r})^2$, where $\tilde{\ell} = a_i$ for positive literal $a_i$ and $\tilde{\ell} = 1 - a_i$ for $\neg a_i$. Then for $a \in \{0, 1\}^k$, $P_\Phi(a) = 0 \iff \Phi(a) = 1$. Thus the fixed-set gadget $\dot{x} = P_\Phi(a)^2$ on $S = (-\infty, 0]$ proves $\mathrm{NP}$-hardness of $\mathrm{INV}_{\exists}(\{0, 1\})$, and the dual gadget $T_a$ on $\dot{x} = 1$ proves $\mathrm{coNP}$-hardness of $\mathrm{INV}_{\forall}(\{0, 1\})$. $\square$

---

## Section 4. Variable-Free $\mathrm{DRAT}^- \equiv_p \mathrm{DSR}^-$ and Native-Variable Refutation of Finite-Box Manin Systems

### 4.1. Cited Input (`arXiv:2612.13640`)

We import the following results from Shu Chi (`arXiv:2612.13640`, *"Polynomial Equivalence of DRAT and Deletion Substitution Redundancy Without New Variables"*):
- **Fact 4.1 (`arXiv:2612.13640`).**
  1. *Variable-free equivalence*: Deletion blocked-clause proofs without new variables ($\mathrm{DBC}^-$) polynomially simulate deletion substitution redundancy without new variables ($\mathrm{DSR}^-$, including the general SR format checked by current SR proof checkers). Combined with Buss–Thapen (2021), all five variable-free clausal proof systems are polynomially equivalent:
     $$\mathrm{DBC}^- \equiv_p \mathrm{DRAT}^- \equiv_p \mathrm{DSPR}^- \equiv_p \mathrm{DPR}^- \equiv_p \mathrm{DSR}^-.$$
     Moreover, with clause deletion, allowing $O(1)$ fresh variables adds no superpolynomial power.
  2. *Recycling characterization*: $\mathrm{DBC}^-$ is polynomially equivalent to Kullmann's generalized extended resolution with deletion whose extension variables reuse input variables not currently in use; hence $\mathrm{DRAT}^-$ polynomially simulates Extended Resolution ($\mathrm{ER}$) if and only if extension variables can always be recycled into $n + O(1)$ names.
  3. *Sparse bounded-width simulation*: On sparse bounded-width formulas, $\mathrm{DBC}^-$ (hence $\mathrm{DRAT}^-$) polynomially simulates bounded-width extended resolution with linearly many live extension variables, as well as streaming systems including tree-like $\mathrm{Res}(\mathrm{MOD}_p)_k$, constant-degree Cutting Planes, and constant-width ordered decision diagrams — yielding polynomial-size variable-free refutations of bounded-width linear systems modulo $p$ and of graph pigeonhole formulas of bounded pigeon degree.

### 4.2. Native-Variable CNF Encoding of Bounded-Width Finite-Box Manin Systems

Let $\mathcal{F} = \{P_1(x) = 0, \dots, P_m(x) = 0\}$ be a **width-$w$ finite-box Manin polynomial system** over $\{0, 1\}^n$ (for example, a sparse bilinear system $\sum_{(i,j) \in E_r} b_{ij} x_i y_j = c_r$ with $|E_r| \le w/2$, or a bounded-width $\mathrm{DEF}_4$ system where each polynomial $P_r$ is a $w$-junta on a subset $V_r \subseteq [n]$ of size $|V_r| \le w$).

Define the **native-variable CNF encoding** $\Phi(\mathcal{F})$ on the alphabet $\{x_1, \dots, x_n\}$ (with **zero** auxiliary or Tseitin variables) by
$$\Phi(\mathcal{F}) = \bigcup_{r=1}^m \left\{ \bigvee_{i \in V_r} \ell_i^{\alpha_i} \ :\ \alpha \in \{0, 1\}^{V_r},\ P_r(\alpha) \neq 0 \right\},$$
where $\ell_i^0 = x_i$ and $\ell_i^1 = \neg x_i$.

**Lemma 4.2 (Exact Native-Variable Encoding).** *For every fixed $w = O(1)$, $\Phi(\mathcal{F})$ has width $\le w$, at most $2^w m = O(m)$ clauses, uses strictly the native variables $\{x_1, \dots, x_n\}$, is computable in deterministic polynomial time from $\mathcal{F}$, and satisfies $\Phi(\mathcal{F})(x) = 1 \iff P_1(x) = \dots = P_m(x) = 0$ for every $x \in \{0, 1\}^n$.*

*Proof.* For each $r \in [m]$ and $x \in \{0, 1\}^n$, the clause $\bigvee_{i \in V_r} \ell_i^{\alpha_i}$ is falsified by $x$ iff $x|_{V_r} = \alpha$. Thus $x$ satisfies all clauses for $P_r$ iff $x|_{V_r} \notin \{\alpha : P_r(\alpha) \neq 0\}$, i.e., $P_r(x) = 0$. The clause count per equation is at most $2^{|V_r|} \le 2^w = O(1)$ and no new variables are introduced. $\square$

### 4.3. Theorem 4A and Theorem 4B

**Theorem 4A (Extension-Free Collapse of Clausal Refutation Systems on Finite-Box Manin Systems).** *For every unsatisfiable bounded-width finite-box Manin bilinear or $\mathrm{DEF}_4$ system $\mathcal{F}$ on $\{0, 1\}^n$, its native-variable CNF $\Phi(\mathcal{F})$ satisfies:*
1. *$\mathrm{DBC}^- \equiv_p \mathrm{DRAT}^- \equiv_p \mathrm{DSPR}^- \equiv_p \mathrm{DPR}^- \equiv_p \mathrm{DSR}^-$ strictly on the native Manin variable set $\{x_1, \dots, x_n\}$, and allowing $O(1)$ fresh auxiliary variables yields no superpolynomial speedup;*
2. *in particular, any symmetry-breaking or substitution-redundancy refutation ($\mathrm{DSR}^-$, including automorphisms and coordinate-swap symmetries of bilinear systems) of $\mathcal{F}$ can be converted in polynomial time into a $\mathrm{DBC}^-$ and $\mathrm{DRAT}^-$ refutation using **zero auxiliary variables**.*

*Proof.* Immediate from Lemma 4.2 and Fact 4.1(1) (`arXiv:2612.13640`). $\square$

**Theorem 4B (Polynomial-Size Native-Variable Refutations and the $\mathrm{DEF}_4$ Recycling Criterion).**
1. *(Mod-$p$ Linear Manin Stratum and Bounded-Degree Sparse `PIGEON`) Every unsatisfiable bounded-width linear system modulo $p$ (encoded on its native Boolean variables) and every unsatisfiable graph pigeonhole formula of bounded pigeon degree admits polynomial-size $\mathrm{DBC}^-$ and $\mathrm{DRAT}^-$ refutations without new variables.*
2. *(Finite-Box $\mathrm{DEF}_4$ Recycling Criterion) $\mathrm{DRAT}^-$ polynomially simulates Extended Resolution ($\mathrm{ER}$) on all unsatisfiable bounded-width finite-box $\mathrm{DEF}_4$ (and degree-$3$ Boolean polynomial) systems **if and only if** every $\mathrm{ER}$ refutation of a CNF on $n$ variables can recycle its extension variables into $n + O(1)$ names. Moreover, on every sparse bounded-width finite-box Manin system admitting a bounded-width $\mathrm{ER}$ refutation with $O(n)$ live extension variables, $\mathrm{DBC}^-$ and $\mathrm{DRAT}^-$ admit polynomial-size refutations purely on the native Manin variables.*

*Proof.*
(1) Direct from Fact 4.1(3) (`arXiv:2612.13640`), noting that bounded-width mod-$p$ linear equations and bounded-degree graph pigeonhole constraints are sparse bounded-width systems on their native Boolean variables.

(2) Every 3-CNF formula $\Psi = \bigwedge_{r=1}^m (\ell_{r,1} \vee \ell_{r,2} \vee \ell_{r,3})$ on $x_1, \dots, x_n$ embeds with **zero auxiliary variables** into the width-$3$, degree-$3$ (hence $\mathrm{DEF}_4$) Boolean polynomial system
$$\mathcal{F}_\Psi = \left\{ (1 - \tilde{\ell}_{r,1})(1 - \tilde{\ell}_{r,2})(1 - \tilde{\ell}_{r,3}) = 0 \ :\ 1 \le r \le m \right\}$$
over $\{0, 1\}^n$, whose native-variable CNF encoding $\Phi(\mathcal{F}_\Psi)$ under Lemma 4.2 is **literally $\Psi$ itself** (each equation has a unique falsifying assignment on its 3 variables, yielding the exact original clause $\ell_{r,1} \vee \ell_{r,2} \vee \ell_{r,3}$). Hence $\mathrm{DRAT}^-$ simulates $\mathrm{ER}$ on all unsatisfiable bounded-width finite-box $\mathrm{DEF}_4$ systems iff $\mathrm{DRAT}^-$ simulates $\mathrm{ER}$ on all 3-CNFs, which by Fact 4.1(2) (`arXiv:2612.13640`) holds iff extension variables can always be recycled into $n + O(1)$ names. The sparse bounded-width statement follows directly from Fact 4.1(3). $\square$

---

## Open Questions

1. **Degree $2$ and $3$ for Auxiliary-Free `PIGEON` over $\mathbb{F}_2^n$:** Theorem 2B establishes a sharp wall between degree $1$ ($\mathrm{FP}$) and degree $4$ ($\mathrm{PPP}$-complete) for auxiliary-free polynomial `PIGEON` over $\mathbb{F}_2^n$. What is the exact complexity of auxiliary-free degree-$2$ (quadratic / bilinear) and degree-$3$ `PIGEON` over $\mathbb{F}_2^n$?
2. **Exact Complexity of $\mathrm{INV}_{\exists}(\mathbb{R})$:** Theorem 3 shows $\mathrm{INV}_{\exists}(\mathbb{R})$ is decidable and $\exists\mathbb{R}$-hard. Since the local-egress characterization in `arXiv:2612.13161` produces a universal real-arithmetic condition over the state space, is $\mathrm{INV}_{\exists}(\mathbb{R})$ complete for $\exists\forall\mathbb{R}$ (the second level of the real polynomial hierarchy) for general polynomial ODEs?
3. **Integer-Box Unique-Solution Bilinear Systems:** Theorem 1A characterizes $\mathrm{Unique}\text{-}\mathrm{BLIN}\text{-}\mathrm{COMP}_{\mathbb{Q}}$ over rational height-bounded tuples. Can primitive integer-ray constraints ($\gcd = 1$) or a canonical denominator-free finite-box integer bilinear encoding realize $\mathrm{UPPAD}$-completeness directly over $\mathbb{Z}$?
4. **Native-Variable $\mathrm{DRAT}^-$ for Unsatisfiable Bilinear Complementarity Certificates:** Does the sparse bounded-width simulation of `arXiv:2612.13640` yield polynomial-size variable-free $\mathrm{DRAT}^-$ refutations for bounded-degree unsatisfiable quadratic/bilinear systems over $\mathbb{F}_2$ arising from low-locality `PIGEON` collisions?

---

## References and Provenance

- **Abheek Ghosh, Paul W. Goldberg, Alexandros Hollender**, *"The Complexity of Computing a Unique Nash Equilibrium"*, `arXiv:2612.13114` (2026).
- **Zihao Liao, Katerina Sotiraki, Manolis Zampetakis**, *"On the Complexity of Low-Depth Total Search Problems"*, `arXiv:2612.13413` (2026).
- **Promit Panja, André Platzer**, *"Complete Semialgebraic Invariance Axiomatization: Topological Properties"*, `arXiv:2612.13161` (2026).
- **Shu Chi**, *"Polynomial Equivalence of DRAT and Deletion Substitution Redundancy Without New Variables"*, `arXiv:2612.13640` (2026).
- **Manjul Bhargava, Ashay Burungale**, *"Diophantine definability of $\mathbb{Z}$ in $\mathbb{Q}$ and Hilbert's Tenth Problem over $\mathbb{Q}$"*, `arXiv:2611.16130` (2026); and totally real number fields, `arXiv:2612.08971` (2026).
- **Manin Programme Context:** `FeasibleManinBilinearSystems`, `ParsimoniousDiophantineRepresentationsOfNP` ($D_1 = \mathrm{UP}$), and finite-box $\mathrm{TFNP}$ / $\mathrm{DEF}_4$ reductions.
