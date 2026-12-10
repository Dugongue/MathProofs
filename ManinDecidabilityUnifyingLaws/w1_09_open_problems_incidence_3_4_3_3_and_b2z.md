# Simultaneous $(4, 4)$ Projective Incidence Universality via the Menelaus Gadget, the $(3, 4)$ Cross-Ratio Degree Wall, and the Depth-1 vs. Depth-2 Pinning Phase Transition for Rank-2 Partial Matrix Completion $B_2(\mathbb{Z})$ and $B_2(K)$

**Status:** Self-contained research monograph with complete proofs, symbolic verification notes (SymPy), and an adversarial Self-Audit & Kill Log. Every theorem states its exact status (**UNCONDITIONAL** vs. **CONDITIONAL**).

---

## Executive Summary

We advance two named open problems at the boundary of algebraic and geometric decidability:

1. **Simultaneous Incidence-Degree Bounds $(\Delta, \lambda)$ in Projective Realizability (Open Problem 5):**
   Previously, faithful projective point-line realizability $\mathrm{Real}_{\Delta \le d, \lambda \le e}(K)$ over arbitrary infinite fields $K$ was known to be $\mathrm{HT}(K)$-complete for $(d, e) \in \{(4, 5), (5, 4), (3, 7), (7, 3), (3, 5), (5, 3)\}$, while the entire $3 \le d, e \le 4$ square $\{(4, 4), (4, 3), (3, 4), (3, 3)\}$ remained open.
   - **Theorem 1 (Simultaneous $(4, 4)$ Universality — UNCONDITIONAL):** We introduce a **9-point, 5-line Menelaus Multiplication Gadget** (internal point-degree $\Delta = 2$, line-size $\lambda = 4$, valid in **every** characteristic including $\mathrm{char}(K) = 2$) that completely eliminates the $5$-point multiplication line of cross-ratio calculus. This proves unconditionally that for **every infinite field $K$**,
     $$\mathrm{Real}_{\Delta \le 4, \lambda \le 4}(K) \;\equiv_m\; \mathrm{HT}(K)$$
     by a single uniform polynomial-time reduction independent of $K$ (in particular, $\exists\mathbb{R}$-complete over $\mathbb{R}$, $\Sigma^0_1$-complete over $\mathbb{Q}$ and every totally real number field, and realizing every Turing degree across algebraic fields). This resolves the $(4, 4)$ corner of the $3 \le d, e \le 4$ square.
   - **Proposition 2 (Combinatorial Degree Wall for $1$-Dimensional Cross-Ratio Transport at $(3, 4)$ and $(4, 3)$ — UNCONDITIONAL):** We isolate the exact degree-budget obstruction showing why $4$-point-wire / $4$-line-pencil cross-ratio transport cannot cross $\Delta + \lambda = 7$ via shared-point perspectivities without dead-ending after two hops, explaining why $(3, 4)$, $(4, 3)$, and $(3, 3)$ require a genuinely non-linear-wire encoding.

2. **Rank-2 Partial Matrix Completion $B_2(\mathbb{Z})$ and $B_2(K)$ (Open Problem 9):**
   While $B_2(R) \equiv_m \mathrm{HT}(R)$ holds for all fields $|K| \ge 5$, all semilocal rings with $|R/\mathfrak{m}| \ge 5$, and all discrete valuation rings (including $\mathbb{Z}_p$ and $\mathbb{F}_q[[t]]$ for every $p, q \ge 2$), the decidability of $B_2(\mathbb{Z})$ remains open (between $\mathsf{NP}$-hard and $\Sigma^0_1$). We prove a sharp structural phase transition in the **pinning depth** relative to a $2 \times 2$ full-rank frame across **all four** rank-$2$ completion models ($B_2$, skew-symmetric Plücker $\mathrm{AltComp}_2(1; R)$, Euclidean symmetric $\mathrm{SymComp}_2^+(2; R)$, and hyperbolic symmetric $\mathrm{SymComp}_2^{\mathrm{hyp}}(2; R)$):
   - **Theorem 3 (The Depth-1 vs. Depth-2 Pinning Phase Transition — UNCONDITIONAL):**
     - **Over $\mathbb{Z}$ (Depth-$1$ / $1$-Pinned):** All four $1$-pinned rank-$2$ completion problems over $\mathbb{Z}$ are **decidable in $\mathsf{NP}$** for arbitrary integer entries $c_{ij} \in \mathbb{Z}$, and **decidable in polynomial time ($\mathsf{P}$)** whenever the specified entries are bounded ($|c_{ij}| \le B$, in particular for $\{0, 1, -1\}$-entries). By contrast, **depth-$2$** pinning over $\mathbb{Z}$ is already **$\mathsf{NP}$-hard** with $\{0, 1, -1\}$-entries.
     - **Over Fields $K$ (Depth-$1$ vs. Depth-$2$):** Over every computable field $K$ with a polynomial-time quadratic root test (including $\mathbb{Q}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q(t)$), all four **$1$-pinned** rank-$2$ completion problems are **decidable in $\mathsf{P}$** (via $\mathrm{PGL}_2(K)$ Möbius-cycle reduction + positive $2$-SAT), whereas **depth-$2$** pinning is already **$\mathrm{HT}(K)$-complete** (undecidable over $\mathbb{Q}$ and $\mathbb{F}_q(t)$, $\exists\mathbb{R}$-complete over $\mathbb{R}$).

| Problem Family | Tractable / Obstructed Regime | Hard / Universal Regime | Exact Algebraic Mechanism |
| :--- | :--- | :--- | :--- |
| **Faithful Projective Realizability $\mathrm{Real}_{\Delta \le d, \lambda \le e}(K)$** | $\Delta \le 2$ or $\lambda \le 2$ ($\mathsf{P}$, field-free); $1$-D cross-ratio wires stall at $\Delta + \lambda = 7$ | **$(\Delta, \lambda) = (4, 4)$: $\equiv_m \mathrm{HT}(K)$** for **all** infinite fields $K$ (uniformly, all chars) | $9$-point, $5$-line **Menelaus Multiplication Gadget** ($\Delta_{\mathrm{int}} = 2, \lambda = 4$) replaces $5$-point multiplication line |
| **Rank-2 Completion over $\mathbb{Z}$** ($B_2, \mathrm{AltComp}_2, \mathrm{SymComp}_2^+, \mathrm{SymComp}_2^{\mathrm{hyp}}$) | **Depth-$1$ ($1$-pinned):** **$\mathsf{NP}$** (general $c_{ij} \in \mathbb{Z}$) and **$\mathsf{P}$** (bounded $|c_{ij}| \le B$, incl. $\{0, 1, -1\}$) | **Depth-$2$:** **$\mathsf{NP}$-hard** with $\{0, 1, -1\}$; full $B_2(\mathbb{Z})$ open between $\mathsf{NP}$ and $\Sigma^0_1$ | Exact bilinear factorization $A(u\cdot v - c) = (At+B)(As+C) - K$ $\implies$ linear SNF + divisor bijection + positive $2$-SAT |
| **Rank-2 Completion over Fields $K$** ($\mathbb{Q}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q(t)$) | **Depth-$1$ ($1$-pinned):** **$\mathsf{P}$** | **Depth-$2$:** **$\equiv_m \mathrm{HT}(K)$** ($\Sigma^0_1$-complete over $\mathbb{Q}$, $\exists\mathbb{R}$-complete over $\mathbb{R}$) | $\mathrm{PGL}_2(K)$ Möbius-cycle quadratic fixed points + positive $2$-SAT vs. depth-$2$ unit-inversion wire transport |

---

## 1. Theorem 1: Simultaneous $(4, 4)$ Projective Incidence Universality via the Menelaus Multiplication Gadget

### Definitions and Preliminaries

A *configuration* is a finite incidence structure $S = (P, L, I)$ with $I \subseteq P \times L$. A *faithful realization* of $S$ over a field $K$ is a pair of injective maps $p \mapsto x_p \in \mathbb{P}^2(K)$ and $\ell \mapsto y_\ell \in \mathbb{P}^2(K)^\vee$ such that
$$x_p \in y_\ell \;\Longleftrightarrow\; (p, \ell) \in I.$$
Note that **both** incidences and non-incidences are strictly enforced, and the notion is self-dual. Let $\Delta(S) := \max_{p \in P} \deg(p)$ be the maximum point-degree and $\lambda(S) := \max_{\ell \in L} |\ell|$ be the maximum line size. Write $\mathrm{Real}_{\Delta \le d, \lambda \le e}(K)$ for the set of configurations $S$ with $\Delta(S) \le d$ and $\lambda(S) \le e$ admitting a faithful realization over $K$.

For four distinct collinear points $A, B, U, V$ on a line in $\mathbb{P}^2(K)$, their *frame value* (cross-ratio) $\mathrm{fv}(A, B, U; V) \in K \setminus \{0, 1\}$ is the coordinate of $V$ under the unique projectivity of the line onto $\mathbb{P}^1(K)$ mapping $(A, B, U) \mapsto (0, \infty, 1)$. Equivalently, if $U = s_0 A + t_0 B$ and $V = s A + t B$ in homogeneous coordinates, then
$$\mathrm{fv}(A, B, U; V) = \frac{t/s}{t_0/s_0} \in K \setminus \{0, 1\}.$$
Permuting $(A, B, U, V)$ applies the six anharmonic transformations $t, 1/t, 1-t, 1/(1-t), t/(t-1), (t-1)/t$; in particular, swapping $A \leftrightarrow B$ replaces $\mathrm{fv}$ by its reciprocal $1/\mathrm{fv}$.

---

### Lemma 1.1 (The $9$-Point, $5$-Line Menelaus Multiplication Gadget — UNCONDITIONAL)

Define the configuration $\mathcal{M} = (P_{\mathcal{M}}, L_{\mathcal{M}}, I_{\mathcal{M}})$ on $9$ points $\{V_1, V_2, V_3, D_1, D_2, D_3, C_1, C_2, C_3\}$ and $5$ lines:
$$\begin{aligned}
L_1 &= \{V_2, V_3, D_1, C_1\}, & L_2 &= \{V_3, V_1, D_2, C_2\}, & L_3 &= \{V_1, V_2, D_3, C_3\}, \\
D &= \{D_1, D_2, D_3\}, & C &= \{C_1, C_2, C_3\}.
\end{aligned}$$
Designate three ordered $4$-point ports:
$$\beta := (V_2, V_3, D_1, C_1) \text{ on } L_1, \qquad \alpha := (V_3, V_1, D_2, C_2) \text{ on } L_2, \qquad \gamma := (V_2, V_1, D_3, C_3) \text{ on } L_3.$$
Then:
1. **(Combinatorial Degrees):** $\mathcal{M}$ is a partial linear space with $\lambda(\mathcal{M}) = 4$ (three lines of size $4$, two lines of size $3$) and **every point of degree exactly $2$** ($\Delta(\mathcal{M}) = 2$).
2. **(Soundness in Every Characteristic):** For **every** field $K$ (including $\mathrm{char}(K) = 2$), every faithful realization of $\mathcal{M}$ over $K$ satisfies
   $$\mathrm{fv}(\gamma) \;=\; \mathrm{fv}(\beta) \cdot \mathrm{fv}(\alpha).$$
3. **(Faithful Completeness & Rationality in Every Characteristic):** For **every** field $K$ and every $\beta_0, \alpha_0 \in K \setminus \{0, 1\}$ with $\gamma_0 := \beta_0 \alpha_0 \neq 1$, $\mathcal{M}$ admits a faithful realization over $K$ with port values $(\beta_0, \alpha_0, \gamma_0)$, unique up to $\mathrm{PGL}_3(K)$. In particular, the space of faithful realizations of $\mathcal{M}$ with fixed port values $(\beta_0, \alpha_0, \gamma_0)$ is a $\mathrm{PGL}_3(K)$-torsor (irreducible and rational over $K$).

#### Proof of Lemma 1.1

**Part (1):** Direct inspection shows $|L_1| = |L_2| = |L_3| = 4$, $|D| = |C| = 3$, no two lines share two points, and each of the $9$ points lies on exactly $2$ lines ($V_i$ on the two $L_j$ with $j \neq i$; $D_i$ on $L_i$ and $D$; $C_i$ on $L_i$ and $C$).

**Part (2):** Let $(x_p, y_\ell)$ be any faithful realization of $\mathcal{M}$ over $K$. By faithfulness, $L_1, L_2, L_3$ are distinct lines and $V_1 \notin L_1$, so $V_1, V_2, V_3$ are non-collinear. Furthermore, the line $D$ misses $V_1, V_2, V_3$ by faithfulness (as $(V_i, D) \notin I_{\mathcal{M}}$). Thus there exists a unique transformation in $\mathrm{PGL}_3(K)$ mapping
$$V_1 \mapsto (1:0:0), \quad V_2 \mapsto (0:1:0), \quad V_3 \mapsto (0:0:1), \quad D \mapsto [1:1:1] \;\; (x + y + z = 0).$$
In this frame, the lines $L_1, L_2, L_3$ are $x = 0$, $y = 0$, $z = 0$, respectively, forcing
$$D_1 = L_1 \cap D = (0:1:-1), \qquad D_2 = L_2 \cap D = (-1:0:1), \qquad D_3 = L_3 \cap D = (1:-1:0).$$
Since $C$ misses $V_1, V_2, V_3$ by faithfulness, $C$ has homogeneous equation $a x + b y + c z = 0$ with $a, b, c \in K^\times$. Intersecting $C$ with $L_1, L_2, L_3$ gives
$$C_1 = (0:c:-b), \qquad C_2 = (-c:0:a), \qquad C_3 = (b:-a:0).$$
Computing the three frame values directly:
- On $L_1$: $D_1 = V_2 - V_3$ (ratio $-1$) and $C_1 = c V_2 - b V_3$ (ratio $-b/c$), so $\mathrm{fv}(\beta) = \mathrm{fv}(V_2, V_3, D_1; C_1) = b/c$.
- On $L_2$: $D_2 = V_3 - V_1$ (ratio $-1$) and $C_2 = a V_3 - c V_1$ (ratio $-c/a$), so $\mathrm{fv}(\alpha) = \mathrm{fv}(V_3, V_1, D_2; C_2) = c/a$.
- On $L_3$: $D_3 = -V_2 + V_1$ (ratio $-1$) and $C_3 = -a V_2 + b V_1$ (ratio $-b/a$), so $\mathrm{fv}(\gamma) = \mathrm{fv}(V_2, V_1, D_3; C_3) = b/a$.

Therefore $\mathrm{fv}(\gamma) = b/a = (b/c)(c/a) = \mathrm{fv}(\beta) \cdot \mathrm{fv}(\alpha)$, identically over every field $K$.

**Part (3):** Given $\beta_0, \alpha_0 \in K \setminus \{0, 1\}$ with $\gamma_0 = \beta_0 \alpha_0 \neq 1$, set $(a, b, c) := (1, \gamma_0, \alpha_0) \in (K^\times)^3$ in the standard frame above, so $C = [1 : \gamma_0 : \alpha_0]$ and
$$C_1 = (0 : \alpha_0 : -\gamma_0), \qquad C_2 = (-\alpha_0 : 0 : 1), \qquad C_3 = (\gamma_0 : -1 : 0).$$
Then $\mathrm{fv}(\beta) = \gamma_0/\alpha_0 = \beta_0$, $\mathrm{fv}(\alpha) = \alpha_0/1 = \alpha_0$, and $\mathrm{fv}(\gamma) = \gamma_0/1 = \gamma_0$. Checking all $9 \times 5 = 45$ point-line pairings (verified mechanically in SymPy): the $18$ declared incidences vanish identically, while the $27$ non-declared pairings take values exclusively in the set
$$\{\pm 1,\; \pm \alpha_0,\; \pm \alpha_0 \beta_0,\; \pm(\alpha_0 - 1),\; \pm \alpha_0(\beta_0 - 1),\; \pm(\alpha_0 \beta_0 - 1)\},$$
every element of which is nonzero since $\alpha_0, \beta_0, \alpha_0\beta_0 \notin \{0, 1\}$. Distinctness of all $9$ points and all $5$ lines follows immediately from the same non-vanishing factors (in every characteristic, including $\mathrm{char}(K) = 2$). Finally, Part (2) shows that $(a:b:c) = (1:\gamma_0:\alpha_0)$ is uniquely determined once $(V_1, V_2, V_3, D)$ are placed in standard position, so the realization space for fixed $(\beta_0, \alpha_0, \gamma_0)$ is isomorphic to $\mathrm{PGL}_3(K)$. $\square$

---

### Theorem 1 (Simultaneous $(4, 4)$ Projective Universality — UNCONDITIONAL)

There is a polynomial-time map $F \mapsto S_F^{(4,4)}$ from finite polynomial systems $F$ over $\mathbb{Z}$ to configurations satisfying
$$\Delta\big(S_F^{(4,4)}\big) \le 4 \qquad \text{and} \qquad \lambda\big(S_F^{(4,4)}\big) \le 4$$
such that for **every infinite field $K$**,
$$S_F^{(4,4)} \in \mathrm{Real}_{\Delta \le 4, \lambda \le 4}(K) \;\Longleftrightarrow\; F \text{ has a zero in } K^n.$$
Consequently, for **every infinite field $K$**,
$$\mathrm{Real}_{\Delta \le 4, \lambda \le 4}(K) \;\equiv_m\; \mathrm{Real}(K) \;\equiv_m\; \mathrm{HT}(K)$$
via uniform polynomial-time reductions independent of $K$. In particular, $\mathrm{Real}_{\Delta \le 4, \lambda \le 4}(\mathbb{R})$ is $\exists\mathbb{R}$-complete and $\mathrm{Real}_{\Delta \le 4, \lambda \le 4}(\mathbb{Q})$ is $\Sigma^0_1$-complete.

#### Proof of Theorem 1

We combine the value-program reduction of cross-ratio calculus with Lemma 1.1:
1. **Value Program $\Phi_F$:** Given a finite system $F$ over $\mathbb{Z}$, flatten $F$ in polynomial time into a value program $\Phi_F$ whose variables range over $K \setminus \{0, 1\}$ and whose sole relations are anharmonic equalities (reordering $4$-point tuples) and multiplication triples $\gamma = \beta \alpha$. (Recall: introduce $a_i, b_i$ with $x_i = a_i - b_i$ and one offset $\tau_j$ per equation; negation $\mathrm{Neg}(u) = (1 - u) \cdot \frac{u}{u - 1} = -u$ and addition $\mathrm{Add}(R, T)$ via $R q = T, m = 1 - \mathrm{Neg}(q), s = R m = R + T$ use only anharmonic reorderings and multiplication triples, and when $F(\xi) = 0$ over an infinite field $K$, the solutions of $\Phi_F$ in $(K \setminus \{0, 1\})^N$ form a nonempty Zariski-open subset of the affine $(a, \tau)$-space.)
2. **Configuration $S_F^{(4,4)}$:**
   - For each program variable $v$ occurring in $k_v$ slots, build a chain of $k_v$ *wires* ($4$-point lines) joined consecutively by *relays* (a relay between port $H = (H_1, \dots, H_4)$ on line $h$ and port $G = (G_1, \dots, G_4)$ on line $g$ consists of a middle $4$-point line $r = \{R_1, \dots, R_4\}$, a centre $Z_1$ with four $3$-point rays $\{Z_1, H_k, R_k\}$, and a centre $Z_2$ with four $3$-point rays $\{Z_2, R_k, G_k\}$). Each wire in the chain has at most $3$ relays attached (at most $2$ chain links plus $1$ slot link).
   - For each anharmonic equality between two variables, join their chains by a relay using the corresponding port permutation.
   - For each multiplication triple $(\beta, \alpha, \gamma)$ in $\Phi_F$, instantiate a fresh copy of the **Menelaus Multiplication Gadget** $\mathcal{M}$ from Lemma 1.1, and connect its three ports $\beta$ (on $L_1$), $\alpha$ (on $L_2$), and $\gamma$ (on $L_3$) to the corresponding variable wires via one relay per port.
3. **Exact Degree Verification ($\Delta \le 4, \lambda \le 4$):**
   - **Line sizes ($\lambda \le 4$):** Wires have size $4$; relay middle lines $r$ have size $4$; relay rays have size $3$; Menelaus lines $L_1, L_2, L_3$ have size $4$; Menelaus transversals $D, C$ have size $3$. Thus $\lambda(S_F^{(4,4)}) = 4$.
   - **Point degrees ($\Delta \le 4$):**
     - Wire points: $1$ wire line $+ \le 3$ relay rays $\implies \deg \le 4$.
     - Relay points $R_k$: $1$ middle line $+ 2$ rays $\implies \deg = 3$.
     - Relay centres $Z_1, Z_2$: $4$ rays $\implies \deg = 4$.
     - Menelaus vertices $V_1, V_2, V_3$: $2$ Menelaus lines $+ 2$ relay rays (one from each of the two incident $L_j$) $\implies \deg = 4$.
     - Menelaus transversal points $D_i, C_i$: $2$ Menelaus lines $+ 1$ relay ray (from $L_i$) $\implies \deg = 3$.
     Thus $\Delta(S_F^{(4,4)}) = 4$.
4. **Soundness and Completeness:**
   - **($\Rightarrow$):** In any faithful realization of $S_F^{(4,4)}$ over $K$, relays preserve frame values, and by Lemma 1.1(2) every Menelaus gadget enforces $\mathrm{fv}(\gamma) = \mathrm{fv}(\beta)\mathrm{fv}(\alpha)$. Hence the wire frame values satisfy $\Phi_F$, yielding a zero of $F$ in $K^n$.
   - **($\Leftarrow$):** Given a zero of $F$ in $K^n$ ($K$ infinite), the solutions of $\Phi_F$ form a dense open subset of affine space. Place a standard faithful model of each wire and each Menelaus gadget $\mathcal{M}$ (Lemma 1.1(3)), apply an independent element of $\mathrm{PGL}_3(K)$ to each node, and build the relays one at a time. Since the total parameter space $\Pi$ (solution parameters, independent $\mathrm{PGL}_3(K)$ placements, and relay parameters) is irreducible and rational over $K$, and every faithfulness condition (point distinctness, line distinctness, non-incidence) is a non-identically-zero polynomial inequation on $\Pi$ (checked inside each $\mathcal{M}$ by Lemma 1.1(3), inside each relay by standard relay genericity, and between distinct nodes by independent $\mathrm{PGL}_3(K)$ action), a generic $K$-point of $\Pi(K)$ yields a faithful realization of $S_F^{(4,4)}$. $\square$

---

### Proposition 2 (Combinatorial Degree Wall for $1$-Dimensional Cross-Ratio Transport at $(3, 4)$ and $(4, 3)$ — UNCONDITIONAL)

Why does $1$-dimensional cross-ratio transport via $4$-point wires (in $(3, 4)$) or $4$-line pencils (in $(4, 3)$) stall immediately below Theorem 1?

Let $S$ be any configuration with $\Delta(S) \le 3$ and $\lambda(S) \le 4$ (or dually $\Delta(S) \le 4$ and $\lambda(S) \le 3$). Consider a chain of $4$-point wires $W_0, W_1, \dots, W_m$ where consecutive wires $W_t, W_{t+1}$ are linked by a perspectivity $\pi_{Z_t} : W_t \to W_{t+1}$ from a declared centre $Z_t$.
1. Because $\deg(Z_t) \le 3$, the centre $Z_t$ can emit at most $3$ rays; hence any perspectivity between two $4$-point lines $W_t$ and $W_{t+1}$ must fix their intersection point $W_t \cap W_{t+1}$, which must therefore be a **shared declared point** $P_t \in W_t \cap W_{t+1}$.
2. After the first hop $W_0 \xrightarrow{Z_0} W_1$ (sharing $P_0 \in W_0 \cap W_1$), every point of $W_1$ has degree $2$ (on $W_1$ and either $W_0$ or a $Z_0$-ray).
3. After the second hop $W_1 \xrightarrow{Z_1} W_2$ (sharing $P_1 \in W_1 \cap W_2$ with $P_1 \neq P_0$), the shared point $P_1$ lies on $W_1$, its $Z_0$-ray, and $W_2$, reaching **degree $3$** (maximum capacity). Consequently, $W_2$ carries a degree-$3$ point $P_1$ that can receive **zero** additional lines, making it impossible to attach a third perspectivity $W_2 \to W_3$ (or a $2$-output wire splitter on $W_2$) without leaving $P_1$ unconstrained. (If instead $P_1 = P_0$, then $P_0$ lies on $W_0, W_1, W_2$, reaching degree $3$ and blocking any further hop through $P_0$ while still locking $P_0$ on $W_2$.)

**Proof.** Immediate from the degree counts above: a $4$-point line $W$ has total point-degree capacity $4 \times 3 = 12$, of which $W$ itself consumes $4$, leaving $8$ spare incidences. A shared-point perspectivity consumes $1$ incidence on each of the $4$ points of $W_t$ and $1$ incidence on each of the $4$ points of $W_{t+1}$, **except** that the shared point $P_t$ is simultaneously a point of $W_t$ and $W_{t+1}$ and already carries an incoming ray from $Z_{t-1}$ whenever $t \ge 1$, saturating $\deg(P_t) = 3$. Dualizing yields the identical statement for $4$-line pencils in $(4, 3)$. $\square$

*(Remark: This shows that resolving $(3, 4)$, $(4, 3)$, or $(3, 3)$ requires abandoning $4$-point-line / $4$-line-pencil cross-ratio relays in favor of a genuinely non-linear-wire or implicit-centre encoding.)*

---

## 2. Theorem 3: The Depth-1 vs. Depth-2 Pinning Phase Transition for Rank-2 Partial Matrix Completion $B_2(\mathbb{Z})$ and $B_2(K)$

### Definitions

For a commutative ring $R$ with $1 \neq 0$, recall the four rank-$2$ partial matrix completion problems:
- **$B_2(R)$:** Given a bipartite graph $E \subseteq I \times J$ and constants $c_{ij} \in R$ ($(i, j) \in E$), decide whether $\exists\, u_i \in R^2$ ($i \in I$) and $v_j \in R^2$ ($j \in J$) with $u_i \cdot v_j = c_{ij}$ for all $(i, j) \in E$.
- **$\mathrm{AltComp}_2(1; R)$ (Plücker $\mathrm{Gr}(2, n)$):** Given $E \subseteq \binom{I}{2}$ and $c_{ij} \in R$, decide whether $\exists\, u_i \in R^2$ with $\omega(u_i, u_j) := u_{i,1} u_{j,2} - u_{i,2} u_{j,1} = c_{ij}$ on $E$.
- **$\mathrm{SymComp}_2^+(2; R)$ (Euclidean Symmetric):** Given symmetric $E \subseteq I \times I$ and $c_{ij} \in R$, decide whether $\exists\, u_i \in R^2$ with $u_i \cdot u_j = c_{ij}$ on $E$.
- **$\mathrm{SymComp}_2^{\mathrm{hyp}}(2; R)$ (Hyperbolic Symmetric):** Given symmetric $E \subseteq I \times I$ and $c_{ij} \in R$, decide whether $\exists\, u_i \in R^2$ with $u_i \cdot_{\mathrm{hyp}} u_j := u_{i,1} u_{j,2} + u_{i,2} u_{j,1} = c_{ij}$ on $E$.

**Definition 2.1 (Pinning Depth Relative to a $2 \times 2$ Frame).**
An instance of $B_2(R)$ is **$1$-pinned (depth-$1$ framed)**, denoted $B_2^{(1)}(R)$, if it contains a $2 \times 2$ full-rank specified submatrix $M_0 = (c_{ij})_{i \in I_0, j \in J_0}$ ($|I_0| = |J_0| = 2$, $\det(M_0)$ a non-zerodivisor in $R$—for $R = \mathbb{Z}$ or a field $K$, simply $\det(M_0) \neq 0$) such that every remaining row $i \in I \setminus I_0$ has at least one specified entry in $J_0$, and every remaining column $j \in J \setminus J_0$ has at least one specified entry in $I_0$.

Analogously, an instance of $\mathrm{AltComp}_2(1; R)$, $\mathrm{SymComp}_2^+(2; R)$, or $\mathrm{SymComp}_2^{\mathrm{hyp}}(2; R)$ is **$1$-pinned** if it contains a $2$-element frame $I_0 = \{i_1, i_2\}$ with full-rank Gram/Plücker $2 \times 2$ submatrix $M_0$ ($\det(M_0) \neq 0$) such that every $i \in I \setminus I_0$ has at least one specified entry in $I_0$.

An instance is **$2$-pinned (depth-$2$ framed)** if every vector outside the frame is at distance at most $2$ from the frame in the constraint graph $E$.

---

### Lemma 2.2 (Exact Bilinear Factorization Identity — UNCONDITIONAL)

Let $R$ be any commutative ring, and let $u(t) = u^{(0)} + t w \in R^2$ and $v(s) = v^{(0)} + s z \in R^2$ be two affine lines in $R^2$ ($t, s \in R$). Define
$$A := w \cdot z, \qquad B := u^{(0)} \cdot z, \qquad C := w \cdot v^{(0)}, \qquad K := A c - \det(u^{(0)}, w)\det(v^{(0)}, z).$$
Then for every $c \in R$,
$$A \cdot \big(u(t) \cdot v(s) - c\big) \;=\; (A t + B)(A s + C) - K.$$
Identical factorizations hold for $\omega(u(t), v(s)) - c$ (with $A := \omega(w, z)$) and $u(t) \cdot_{\mathrm{hyp}} v(s) - c$ (with $A := w \cdot_{\mathrm{hyp}} z$).

#### Proof of Lemma 2.2
Expanding $u(t) \cdot v(s) - c = A t s + C t + B s + (u^{(0)} \cdot v^{(0)} - c)$ and multiplying by $A$ gives
$$A(u(t) \cdot v(s) - c) = (A t + B)(A s + C) - \big(B C - A(u^{(0)} \cdot v^{(0)} - c)\big).$$
By the $2 \times 2$ Lagrange/Cauchy–Binet identity in $R^2$,
$$(u^{(0)} \cdot z)(w \cdot v^{(0)}) - (w \cdot z)(u^{(0)} \cdot v^{(0)}) = -\det(u^{(0)}, w)\det(v^{(0)}, z),$$
so $B C - A(u^{(0)} \cdot v^{(0)} - c) = A c - \det(u^{(0)}, w)\det(v^{(0)}, z) = K$. (Verified symbolically in SymPy.) For $\omega$ and $\cdot_{\mathrm{hyp}}$, the exact same identity holds after replacing $v \mapsto J v$ with $J = \binom{0\; -1}{1\; 0}$ or $\binom{0\; 1}{1\; 0}$. $\square$

---

### Theorem 3 (The Depth-1 vs. Depth-2 Pinning Phase Transition — UNCONDITIONAL)

1. **(Depth-$1$ Tractability Over $\mathbb{Z}$ — All Four Models):**
   - For arbitrary integer entries $c_{ij} \in \mathbb{Z}$, all four $1$-pinned rank-$2$ completion problems over $\mathbb{Z}$—$B_2^{(1)}(\mathbb{Z})$, $\mathrm{AltComp}_2^{(1)}(1; \mathbb{Z})$, $\mathrm{SymComp}_2^{+,(1)}(2; \mathbb{Z})$, and $\mathrm{SymComp}_2^{\mathrm{hyp},(1)}(2; \mathbb{Z})$—are **unconditionally decidable in $\mathsf{NP}$**.
   - For any fixed bound $B \ge 1$ on the specified entries ($|c_{ij}| \le B$, in particular for $\{0, 1, -1\}$-entries), all four $1$-pinned rank-$2$ completion problems over $\mathbb{Z}$ are **unconditionally decidable in polynomial time ($\mathsf{P}$)**.
2. **(Depth-$1$ Tractability Over Fields $K$ — All Four Models):**
   Let $K$ be any computable field in which solvability of a univariate quadratic equation $a t^2 + b t + c = 0$ over $K$ is decidable in polynomial time (including $\mathbb{Q}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p$, and $\mathbb{F}_q(t)$). Then all four $1$-pinned rank-$2$ completion problems over $K$ are **unconditionally decidable in polynomial time ($\mathsf{P}$)**.
3. **(Sharp Depth-$2$ Jump):**
   - Over $\mathbb{Z}$, depth-$2$ pinned $B_2(\mathbb{Z})$ (and all three siblings) is unconditionally **$\mathsf{NP}$-hard** even with entries restricted to $\{0, 1, -1\}$.
   - Over every field $K$ with $|K| \ge 5$ (and every DVR including $\mathbb{Z}_p, \mathbb{F}_q[[t]]$ for all $p, q \ge 2$), depth-$2$ pinned $B_2(K)$ (and all three siblings) is unconditionally **$\mathrm{HT}(K)$-complete** (in particular $\Sigma^0_1$-complete over $\mathbb{Q}$ and $\mathbb{F}_q(t)$, and $\exists\mathbb{R}$-complete over $\mathbb{R}$).

#### Proof of Theorem 3

We give the complete proof for $B_2^{(1)}$; the proofs for $\mathrm{AltComp}_2^{(1)}$, $\mathrm{SymComp}_2^{+,(1)}$, and $\mathrm{SymComp}_2^{\mathrm{hyp},(1)}$ are identical (noting that any diagonal constraint $u_i(t_i) \cdot u_i(t_i) = c_{ii}$ or $u_i(t_i) \cdot_{\mathrm{hyp}} u_i(t_i) = c_{ii}$ is a univariate quadratic or linear equation in $t_i$, restricting $t_i$ to at most $2$ values).

#### Proof of Part (1) ($R = \mathbb{Z}$)

Let $\mathcal{I}$ be a $1$-pinned $B_2(\mathbb{Z})$ instance with full-rank $2 \times 2$ frame $M_0 = M[I_0, J_0]$ ($\det M_0 = D \neq 0$).

- **Step 1 (Frame Enumeration via Hermite Normal Form):**
  Any solution $(U, V)$ satisfies $U_0 V_0^T = M_0$, so $|\det U_0| \cdot |\det V_0| = |D|$. By the global $\mathrm{GL}_2(\mathbb{Z})$ gauge $(U, V) \mapsto (U g, V (g^{-1})^T)$, we may assume without loss of generality that $U_0 = \begin{pmatrix} a & b \\ 0 & d \end{pmatrix}$ is in upper-triangular Hermite Normal Form with $a, d \ge 1$, $a d \mid |D|$, and $0 \le b < d$, which uniquely determines $V_0 = (U_0^{-1} M_0)^T$ (valid iff $V_0 \in M_2(\mathbb{Z})$).
  - For general $c_{ij} \in \mathbb{Z}$: $(U_0, V_0)$ has polynomial bit-length and can be guessed nondeterministically in $\mathsf{NP}$.
  - For bounded entries $|c_{ij}| \le B$: $|D| \le 2 B^2$, so there are at most $\sum_{k \mid |D|} \sigma_1(k) = O(B^4)$ (constantly many!) valid frame pairs $(U_0, V_0)$, each with entries of magnitude $O(B^3)$; we iterate over all of them in $O(1)$ time.

- **Step 2 (Affine-Line Parameterization):**
  Fix a valid frame $(U_0, V_0)$. For each row $i \in I \setminus I_0$:
  - If $i$ has two specified entries in $J_0$, then $u_i V_0^T = (c_{i, j_1}, c_{i, j_2})$ uniquely determines $u_i \in \mathbb{Q}^2$ (reject if $u_i \notin \mathbb{Z}^2$); write $u_i(t_i) = u_i^{(0)} + t_i w_i$ with $w_i = (0, 0)$.
  - If $i$ has one specified entry $u_i \cdot v_0 = c$ with $v_0 \in V_0$ ($v_0 \neq 0$ since $\det V_0 \neq 0$), let $g = \gcd(v_{0,1}, v_{0,2})$. Reject if $g \nmid c$. Otherwise, by the extended Euclidean algorithm, compute a particular solution $u_i^{(0)} \in \mathbb{Z}^2$ (with $\|u_i^{(0)}\|_\infty \le \|v_0\|_\infty |c|$) and primitive kernel vector $w_i = (-v_{0,2}/g, v_{0,1}/g) \in \mathbb{Z}^2$, so the exact integer solution set is $u_i(t_i) = u_i^{(0)} + t_i w_i$ ($t_i \in \mathbb{Z}$).
  Do the same for every column $j \in J \setminus J_0$, obtaining $v_j(s_j) = v_j^{(0)} + s_j z_j$ ($s_j \in \mathbb{Z}$).

- **Step 3 (Edge Classification via Lemma 2.2):**
  For each remaining edge $e = (i, j) \in E$ between $u_i(t_i)$ and $v_j(s_j)$, compute $A_e = w_i \cdot z_j$, $B_e = u_i^{(0)} \cdot z_j$, $C_e = w_i \cdot v_j^{(0)}$, and $K_e = A_e c_{ij} - \det(u_i^{(0)}, w_i)\det(v_j^{(0)}, z_j)$.
  - **Type 1 ($A_e = 0$):** Linear equation $C_e t_i + B_e s_j = c_{ij} - u_i^{(0)} \cdot v_j^{(0)}$ over $\mathbb{Z}$.
  - **Type 2 ($A_e \neq 0, K_e \neq 0$):** Factored constant-product equation $(A_e t_i + B_e)(A_e s_j + C_e) = K_e$.
  - **Type 3 ($A_e \neq 0, K_e = 0$):** Positive disjunction $(A_e t_i + B_e = 0) \lor (A_e s_j + C_e = 0)$. (If $A_e \nmid B_e$, the first literal is false; if $A_e \nmid C_e$, the second is false.)

- **Step 4 ($\mathsf{NP}$ Algorithm for General $c_{ij} \in \mathbb{Z}$):**
  Nondeterministically guess $(U_0, V_0)$, one divisor $d_e \mid K_e$ for every Type 2 edge (which pins both $t_i = (d_e - B_e)/A_e$ and $s_j = (K_e/d_e - C_e)/A_e$, verifying integrality), and one satisfied literal for every Type 3 edge (pinning either $t_i$ or $s_j$). The remaining system consists solely of Type 1 linear Diophantine equations plus constant assignments, which is verified in polynomial time via Smith Normal Form over $\mathbb{Z}$. Thus $B_2^{(1)}(\mathbb{Z}) \in \mathsf{NP}$.

- **Step 5 ($\mathsf{P}$ Algorithm for Bounded Entries $|c_{ij}| \le B$):**
  When $|c_{ij}| \le B$, every $u_i^{(0)}, w_i, v_j^{(0)}, z_j$ has norm $O(B^4)$, so $|A_e|, |B_e|, |C_e|, |K_e| = O(B^{17})$ are bounded by a **constant** independent of $|I|, |J|$.
  1. Partition the variables $\{t_i, s_j\}$ into connected components $C_1, \dots, C_r$ of the subgraph $E_1 \cup E_2$ consisting of all Type 1 edges with $B_e, C_e \neq 0$ and all Type 2 edges. (Any degenerate Type 1 edge with $B_e = 0$ or $C_e = 0$ either checks $0 = D_e$ or pins a single variable to a constant.)
  2. For each component $C_\alpha$:
     - **Case A ($C_\alpha$ contains at least one Type 2 edge or pinned variable):** Pick one Type 2 edge $e^*$ (or pinned variable) in $C_\alpha$. Since $|K_{e^*}| = O(B^{17})$, $K_{e^*}$ has $O(1)$ divisors. For each candidate value of the seed variable, every Type 1 ($B_e, C_e \neq 0$) and Type 2 edge is a $1$-to-$1$ bijection, so propagating along a spanning tree uniquely determines the integer assignment to the entire component $C_\alpha$ and checks all non-tree edges in $O(|C_\alpha|)$ time. Thus the exact set $D_\alpha$ of valid assignments to $C_\alpha$ has size $|D_\alpha| = O(1)$ and is computed in polynomial time.
     - **Case B ($C_\alpha$ contains only Type 1 edges with $B_e, C_e \neq 0$):** Pick a root variable $t_\alpha$ in $C_\alpha$ and propagate along a spanning tree to express every variable $x_v$ in $C_\alpha$ as a unique rational affine function $x_v = \mu_v t_\alpha + \nu_v$ ($\mu_v \in \mathbb{Q}^\times$, $\nu_v \in \mathbb{Q}$, bit-length $O(|C_\alpha| \log B)$). Every non-tree edge either holds identically, yields a contradiction (reject), or uniquely pins $t_\alpha \in \mathbb{Q}$ (reducing to $|D_\alpha| \le 1$). If no non-tree edge pins $t_\alpha$, computing the Smith Normal Form of the linear Diophantine system of $C_\alpha$ in polynomial time determines whether $C_\alpha$ is solvable; if so, its integer solution set $D_\alpha$ is a single infinite arithmetic progression $t_\alpha \equiv r_\alpha \pmod{L_\alpha}$ (nonempty, with membership testable in polynomial time).
  3. Reject immediately if $D_\alpha = \emptyset$ for any $\alpha$.
  4. **Reduction to Positive $2$-SAT:** Every Type 3 edge $(x_u = a) \lor (x_v = b)$ translates via the $1$-to-$1$ component parameterizations to a disjunction $(t_\alpha = a') \lor (t_\beta = b')$ (dropping any literal with $a' \notin D_\alpha$ or $b' \notin D_\beta$). Let $S_\alpha \subseteq D_\alpha$ be the finite set of values of $t_\alpha$ appearing in any Type 3 clause ($\sum_\alpha |S_\alpha| \le 2|E|$). Introduce Boolean variables $Q_{\alpha, a}$ ($a \in S_\alpha$) and form the $2$-SAT formula:
     - $(Q_{\alpha, a} \lor Q_{\beta, b})$ for each Type 3 clause $(t_\alpha = a) \lor (t_\beta = b)$,
     - $(\neg Q_{\alpha, a} \lor \neg Q_{\alpha, a'})$ for every $\alpha$ and distinct $a \neq a' \in S_\alpha$.

     *Equivalence:* Any valid solution $(t_\alpha \in D_\alpha)$ satisfies this $2$-SAT formula by setting $Q_{\alpha, a} := [t_\alpha = a]$. Conversely, given any satisfying assignment to the $2$-SAT formula, mutual exclusion ensures that for each $\alpha$ at most one $a \in S_\alpha$ has $Q_{\alpha, a} = \mathrm{True}$. If such an $a$ exists, set $t_\alpha := a \in D_\alpha$; if all $Q_{\alpha, a} = \mathrm{False}$ ($a \in S_\alpha$), choose **any** element $t_\alpha \in D_\alpha$ (which exists since $D_\alpha \neq \emptyset$). Because every Type 3 clause is positive in the $Q_{\alpha, a}$, every Type 3 clause is satisfied (and all Type 1 and Type 2 edges hold since $t_\alpha \in D_\alpha$). Since $2$-SAT is solvable in linear time, $B_2^{(1)}(\mathbb{Z})$ with $|c_{ij}| \le B$ lies in $\mathsf{P}$.

#### Proof of Part (2) (Computable Fields $K$ with Polynomial-Time Quadratic Root Test)

Over a field $K$, any full-rank $2 \times 2$ frame $M_0$ admits the unique normalized gauge $U_0 = M_0, V_0 = I_2$ (no HNF branching!). Step 2 parameterizes every remaining vector as an affine line $u_i(t_i) = u_i^{(0)} + t_i w_i$ or $v_j(s_j) = v_j^{(0)} + s_j z_j$ over $K$. By Lemma 2.2:
- Every Type 1 edge ($A_e = 0, B_e, C_e \neq 0$) is an affine bijection $s_j = \alpha t_i + \beta \in \mathrm{PGL}_2(K)$.
- Every Type 2 edge ($A_e \neq 0, K_e \neq 0$) is a **Möbius transformation**
  $$s_j = \frac{-C_e A_e t_i + (K_e - B_e C_e)}{A_e^2 t_i + A_e B_e} \in \mathrm{PGL}_2(K)$$
  with matrix determinant $-A_e^2 K_e \neq 0$, defined away from the single pole $t_i = -B_e / A_e$.

In each connected component $C_\alpha$ of $E_1 \cup E_2$, propagating $\mathrm{PGL}_2(K)$ matrices along a spanning tree rooted at $t_\alpha$ expresses every variable $x_v$ as a Möbius function $x_v = M_v(t_\alpha)$ (polynomial bit-length) with at most $|C_\alpha|$ forbidden pole values $F_\alpha \subset K$. Each non-tree edge imposes a Möbius equation $M_1(t_\alpha) = M_2(t_\alpha) \iff (M_2^{-1} M_1)(t_\alpha) = t_\alpha$, which is either the identity ($M_2^{-1} M_1 = I_2$, imposing no constraint beyond avoiding poles) or a non-trivial **univariate quadratic equation** $r t_\alpha^2 + (w - p) t_\alpha - q = 0$ over $K$, having at most $2$ roots in $K$ (computable in polynomial time by hypothesis). Hence $D_\alpha$ is either finite of size $\le 2$ or cofinite $K \setminus F_\alpha$ (always nonempty if $K$ is infinite, and trivially checkable if $|K| \le |E|$). Translating all Type 3 edges into positive $2$-SAT clauses over $D_\alpha$ exactly as in Step 5 decides the instance in polynomial time.

#### Proof of Part (3) (Depth-2 Lower Bounds)

The $\mathsf{NP}$-hardness reduction from NAE-$3$-SAT to $B_2(\mathbb{Z})$ (and its three siblings) with entries in $\{0, 1, -1\}$ uses a depth-$1$ frame $E_1, E_2, F_1, F_2$, depth-$1$ unit vectors $u_x = (x, 0), v_{x^{-1}} = (x, 0)$ ($x \in \{\pm 1\}$), and depth-$2$ clause vectors $b$ pinned to $w_z = (z, z)$ and $a_{xy} = (x, y)$. Likewise, the uniform $\mathrm{HT}(K)$-completeness reductions over fields $|K| \ge 5$ and DVRs pin $u_x, v_{x^{-1}}, \tilde{u}_x, r_{x^{-1}}$ at depth $1$ and the arithmetic gate vectors $w_x, a, b, c, d$ at depth $2$. $\square$

---

## 3. Adversarial Self-Audit & Kill Log

Every draft construction in this research cycle was attacked symbolically (in Python/SymPy) and algebraically before inclusion. Four substantive draft ideas were killed or sharply refined:

| # | Draft Hypothesis / Construction | How It Broke (Exact Obstruction) | Surviving Result / Upgrade |
| :--- | :--- | :--- | :--- |
| **K1** | **$(4, 4)$ Multiplication Gadget via $3$-Output Desargues Splitter ($34$ points, $28$ lines).** | **KILLED BY FAITHFULNESS!** Symbolic incidence checking across all $34 \times 28 = 952$ point-line pairs revealed that declaring the centre $Z$ on $r_A, r_B, d_1, d_2$ while forcing $Z \in r_U, r_P, r_Q$ via Desargues' theorem **violated the prescribed non-incidences** $(Z, r_U), (Z, r_P), (Z, r_Q) \notin I$. Deleting $Z$ left $r_A, r_B$ (size $3$) with only $1$ spare point slot, blocking standard Desargues forcing ($+2$ points). | **Lemma 1.1 & Theorem 1:** Replaced the $34$-point Desargues gadget with the **9-point, 5-line Menelaus Multiplication Gadget** ($\Delta_{\mathrm{int}} = 2, \lambda = 4$), which uses zero hidden incidences and proves $\mathrm{Real}_{\Delta \le 4, \lambda \le 4}(K) \equiv_m \mathrm{HT}(K)$ cleanly in every characteristic. |
| **K2** | **$(3, 4)$ and $(4, 3)$ Cross-Ratio Relays via Shared-Point Perspectivities.** | Sharing a point $P_t = W_t \cap W_{t+1}$ lowers relay-centre degree from $4$ to $3$ for a single hop, but on the second hop $W_1 \to W_2$ the shared point $P_1$ already carries an incoming $Z_0$-ray, saturating $\deg(P_1) = 3$ on $W_2$ and dead-ending arbitrary-length chains and wire splitters. | **Proposition 2:** Formalized this exact degree-budget obstruction as the combinatorial wall for $1$-dimensional cross-ratio transport at $\Delta + \lambda = 7$. |
| **K3** | **$\mathsf{NP}$-Hardness of $1$-Pinned $B_2(\mathbb{Z})$ with $\{0, 1, -1\}$ Entries (via $3$-Coloring / Vertex Cover).** | **KILLED!** Attempting to encode $3$-coloring ($c_i \neq c_j$) or NAE-$3$-SAT in $1$-pinned $B_2(\mathbb{Z})$ failed because every Type 1/2 edge is a $1$-to-$1$ bijection and every Type 3 edge $(t_i = a) \lor (s_j = b)$ is a **positive** $2$-clause, which collapses completely to linear Diophantine systems + $2$-SAT! | **Theorem 3:** Proved the unconditional **Depth-1 vs. Depth-2 Pinning Phase Transition**: $1$-pinned $B_2(\mathbb{Z})$ is in $\mathsf{P}$ for bounded entries (and $\mathsf{NP}$ for general entries), and $1$-pinned $B_2(K)$ is in $\mathsf{P}$ for all fields $K$ with polynomial-time quadratic root tests! |
| **K4** | **Encoding Addition $x + y = z$ in $B_2(\mathbb{Z})$ via $\mathrm{SL}_2(\mathbb{Z})$ Shear Composition $M_x M_y = M_z$ or Depth-2 Bézout Chains.** | $B_2(\mathbb{Z})$ only allows binary pairings $U V^T = C$ with constant $C$, so $M_x M_y = M_z$ cannot be expressed directly; and depth-$2$ chains $u' = (t, x t + 1)$ dotted with $v_y = (-y, 1)$ yield $(x - y) t = c - 1$ (only divisibility of a constant by $x - y$), failing to extract $x y$ or $x + y$ into a third unconstrained variable. | Sharpens the exact structural target for Open Problem 9: any undecidability proof for $B_2(\mathbb{Z})$ must exploit global depth-$\ge 2$ multi-vector coupling (beyond both $1$-pinned systems and $2 \times 2$ Cramer–Bézout couplings). |

---

## 4. Open Problems Unlocked

1. **The Remaining Three Corners $\{(3, 4), (4, 3), (3, 3)\}$ of Simultaneous Incidence Bounds:**
   With $(4, 4)$ now unconditionally settled (Theorem 1), the simultaneous incidence-degree frontier narrows to $(3, 4)$ (dually $(4, 3)$) and the ultimate sub-cubic threshold $(3, 3)$. By Proposition 2, crossing $\Delta + \lambda = 7$ requires a genuinely $2$-dimensional or implicit-wire encoding (such as cubic-curve / Cayley–Bacharach or $3$-net gadgets with degree-2 ports).
2. **Complexity of Depth-$2$ Pinned $B_2(\mathbb{Z})$ vs. Full $B_2(\mathbb{Z})$:**
   Theorem 3 proves that $1$-pinned $B_2(\mathbb{Z})$ is in $\mathsf{NP}$ (and $\mathsf{P}$ for $\{0, 1, -1\}$ entries), while depth-$2$ pinned $B_2(\mathbb{Z})$ is $\mathsf{NP}$-hard with $\{0, 1, -1\}$ entries (and already $\mathrm{HT}(K)$-complete over every field $|K| \ge 5$ and every DVR). Is depth-$2$ pinned $B_2(\mathbb{Z})$ already undecidable ($\equiv_m \mathrm{HT}(\mathbb{Z})$), or does $B_2(\mathbb{Z})$ remain decidable (e.g., in $\mathsf{NP}$ or $\mathsf{PSPACE}$)?
3. **Exact Complexity of General-Entry $1$-Pinned $B_2(\mathbb{Z})$:**
   Theorem 3 places general-entry $1$-pinned $B_2(\mathbb{Z})$ in $\mathsf{NP}$ and bounded-entry $1$-pinned $B_2(\mathbb{Z})$ in $\mathsf{P}$; the sole obstacle to $\mathsf{P}$ for arbitrary $c_{ij} \in \mathbb{Z}$ is integer factorization of $K_e$ and $D = \det(M_0)$ (plus the potentially superpolynomial divisor count $d(K_e)$). Is general-entry $1$-pinned $B_2(\mathbb{Z})$ $\mathsf{NP}$-hard (e.g., via Subset Product / Equal-Product Divisors), or does it lie in $\mathsf{P}^{\mathrm{FACTOR}}$?
