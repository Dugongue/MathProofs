# Tensor-Network Bond-Dimension Frontiers, Parameterized Quantum Channels, and Algebraic Statistics

This note establishes sharp decidability, complexity, and continuity-vs.-measurability frontiers across three domains of mathematical physics, quantum information, and algebraic statistics:

1. **Exact Bond-Dimension Trichotomy for Tensor-Network Contraction Feasibility ($D = 1$ vs. $D = 2$ vs. $D = 3$):**
   We sharpen rank-$2$ partial matrix completion from infinite fields to **every** field $K$ of cardinality $|K| \ge 7$ (and every commutative local ring $(R, \mathfrak{m})$ with $|R/\mathfrak{m}| \ge 7$, in all characteristics including $\operatorname{char}(K) = 2$), and deduce a sharp bond-dimension trichotomy for bipartite / open-boundary MPS and PEPS tensor-network feasibility $\mathrm{TN}_D(R; \mathbf{c})$:
   - **$D = 1$ (product states):** uniformly in $\mathrm{P}$ over every field $K$ of fixed characteristic (independent of $K$), and in $\mathrm{NP}$ over $\mathbb{Z}$.
   - **$D = 2$ (minimal qubit bond):** uniformly $\mathrm{H10}(K; \mathbf{c})$-complete over every field $K$ with $|K| \ge 7$ — hence $\exists\mathbb{R}$-complete over $\mathbb{R}$, $\Sigma^0_1$-complete over $\mathbb{Q}$ (modulo Bhargava–Burungale 2026), $\mathrm{NP}$-complete over $\mathbb{F}_q$ for every $q \ge 7$ (including $\mathbb{F}_8$ in characteristic $2$), and realizing the full Turing degree spectrum across algebraic fields $K/\mathbb{Q}$.
   - **$D = 3$ (qutrit bond):** uniformly $\mathrm{H10}(R; \mathbf{c})$-complete over **every** commutative unital ring $R$ — hence $\Sigma^0_1$-complete over $\mathbb{Z}$, $\Sigma^0_1$-hard for continuous/smooth/holomorphic parameterized families over any complex domain $D \subset \mathbb{C}^n$ ($n \ge 2$) or real semialgebraic set $X \subseteq \mathbb{R}^N$ ($\dim_{\mathbb{R}} X \ge 2$), yet **decidable** over $1$-dimensional complex/real parameter curves and **decidable** for Borel-measurable / $L^\infty$ families in **every** parameter dimension $n \ge 1$.
2. **Complexity and Continuous-vs.-Measurable Cliff for Parameterized Quantum Channels (CPTP Maps):**
   Using a bounded rational universality reduction ($\mathrm{H10}(\mathbb{Q}) \le_{\mathrm{m}} \mathrm{H10}_{[-1,1]}(\mathbb{Q})$), uniformly bounded rank-$2$ Euclidean Gram completion, explicit trace-preserving slack Kraus blocks, and a uniformly bounded Nash-to-$C^0$ word-problem sandwich, we prove:
   - **Fixed Kraus-rank universality:** $\mathrm{CPTP}_{d, r}(\mathbb{C})$ and $\mathrm{CPTP}_{d, r}(\mathbb{R})$ are **$\exists\mathbb{R}$-complete** for every fixed Kraus rank $r \ge 3$; both **Rational-Choi** $\mathrm{CPTP}_{d, r}^{\mathrm{Choi}}(\mathbb{Q})$ and **Rational-Kraus** $\mathrm{CPTP}_{d, r}^{\mathrm{Kraus}}(\mathbb{Q})$ are **$\Sigma^0_1$-complete** for every fixed Kraus rank $r \ge 5$ (via Lagrange's four-square theorem and Bhargava–Burungale 2026).
   - **Parameterized quantum channel dimension and continuity dichotomy:** Over any real semialgebraic parameter set $X \subseteq \mathbb{R}^N$ (whose Zariski closure is defined over $\mathbb{R}_{\mathrm{alg}}$) and every fixed Kraus rank $r \ge 3$:
     - **Borel-measurable / $L^\infty$ families** of Kraus-rank-$\le r$ CPTP channels are **decidable** in **every** dimension $N \ge 1$;
     - **Continuous / $C^k$ / $C^\infty$ / $C^\omega$ / Nash families** are **decidable** when $\dim X \le 1$ (on real algebraic curves, and on all semialgebraic $X$ of $\dim \le 1$ for $C^0$), and **$\Sigma^0_1$-hard** when $\dim X \ge 2$ — even at **fixed** Hilbert space dimension $d = d_0(X)$ and **fixed** Kraus rank $r = 3$, with pure-basis input $|1\rangle\langle 1|$ and polynomial Hermitian observables.
3. **Algebraic Statistics — Exact $k = 1$ vs. $k \ge 2$ Transition and Continuity Cliff for Gaussian Factor Analysis:**
   For both general Gaussian Factor Analysis ($\Sigma = \Lambda \Lambda^{\mathsf T} + \Psi$, $\Psi \succeq 0$ diagonal, $\operatorname{rank}(\Lambda) \le k$) and Correlation-Matrix Factor Analysis ($\sigma_{ii} = 1$), we prove:
   - **$k = 1$:** uniformly in **$\mathrm{P}$** over both $\mathbb{R}$ and $\mathbb{Q}$;
   - **$k \ge 2$:** **$\exists\mathbb{R}$-complete** over $\mathbb{R}$ and **$\Sigma^0_1$-complete** over $\mathbb{Q}$ (for both rational loadings and rational covariance matrices);
   - **Parameterized families ($k \ge 2$):** **decidable** for Borel / $L^\infty$ families in every dimension $N \ge 1$ and for continuous/smooth/analytic/Nash families when $\dim X \le 1$, yet **$\Sigma^0_1$-hard** for continuous/smooth/analytic/Nash families whenever $\dim X \ge 2$.

Status tags: `PROVED` (complete self-contained proof here), `PROVED-MOD-CITED` (proved here modulo explicitly named published theorems or companion-paper results), `OPEN` (unresolved problem with documented obstruction).

---

## 1. Exact Bond-Dimension Frontier for Tensor-Network Contraction Feasibility

### 1.1. Formalization of $\mathrm{TN}_D(R; \mathbf{c})$, $\mathrm{MPS}_D$, and $\mathrm{PEPS}_D$

Let $R$ be a commutative unital ring and $\mathbf{c}$ a finite (possibly empty) tuple of constants in $R$.

- **Bipartite Tensor-Network Feasibility $\mathrm{TN}_D(R; \mathbf{c})$ at bond dimension $D \ge 1$:** Given finite physical index sets $I, J$, a subset of observed amplitude configurations $E \subseteq I \times J$, and target scalar amplitudes $c_{ij} \in \mathbb{Z}[\mathbf{c}]$ for $(i, j) \in E$, decide whether there exist site tensors $A^{[1]} \in R^{|I| \times D}$ and $A^{[2]} \in R^{D \times |J|}$ whose bond-$D$ contraction matches the prescribed amplitudes:
  $$\langle i, j \mid \psi \rangle := \sum_{\alpha = 1}^D A^{[1]}_{i, \alpha} A^{[2]}_{\alpha, j} = c_{ij} \qquad \text{for all } (i, j) \in E.$$
  Equivalently, $\mathrm{TN}_D(R; \mathbf{c})$ is the $2$-site open-boundary Matrix Product State (1D-MPS) amplitude realizability problem at bond dimension $D$, and coincides structurally with rank-$D$ partial matrix completion $\mathrm{MC}_D(R; \mathbf{c})$ (`J:c:mc3`).
- **$L$-Site Open-Boundary 1D-MPS Feasibility $\mathrm{MPS}_{D, L}(R; \mathbf{c})$ ($L \ge 2$):** Given local physical dimensions $d_1, \dots, d_L \ge 1$, a finite set $\Omega \subseteq \prod_{\ell=1}^L \{1, \dots, d_\ell\}$, and target amplitudes $c_{\mathbf{s}} \in \mathbb{Z}[\mathbf{c}]$ ($\mathbf{s} \in \Omega$), decide whether there exist site tensors $A^{[1]}_{s_1} \in R^{1 \times D}$, $A^{[\ell]}_{s_\ell} \in R^{D \times D}$ ($2 \le \ell \le L - 1$), and $A^{[L]}_{s_L} \in R^{D \times 1}$ such that
  $$A^{[1]}_{s_1} A^{[2]}_{s_2} \cdots A^{[L]}_{s_L} = c_{\mathbf{s}} \qquad \text{for all } \mathbf{s} = (s_1, \dots, s_L) \in \Omega.$$
- **$m \times n$ Open-Boundary 2D-PEPS Feasibility $\mathrm{PEPS}_{D, m \times n}(R; \mathbf{c})$ ($m \ge 1, n \ge 2$):** Given local physical dimensions on the $m \times n$ grid graph and target amplitudes $c_{\mathbf{s}} \in \mathbb{Z}[\mathbf{c}]$ ($\mathbf{s} \in \Omega$), decide whether there exist bond-dimension-$D$ site tensors on the $m \times n$ grid whose full contraction equals $c_{\mathbf{s}}$ for all $\mathbf{s} \in \Omega$.

### Lemma 1.1 (2-Site Retract into General MPS and PEPS) [`PROVED`]
For every commutative unital ring $R$, every bond dimension $D \ge 1$, every $L \ge 2$, and every $m \ge 1, n \ge 2$, there are uniform, $R$-independent polynomial-time many-one reductions
$$\mathrm{TN}_D(R; \mathbf{c}) \;\le_{\mathrm{m}}\; \mathrm{MPS}_{D, L}(R; \mathbf{c}) \;\le_{\mathrm{m}}\; \mathrm{PEPS}_{D, m \times n}(R; \mathbf{c}).$$

**Proof.**
Given a $\mathrm{TN}_D(R; \mathbf{c})$ instance $(I, J, E, (c_{ij}))$, set $d_1 = |I|$, $d_L = |J|$, $d_\ell = 1$ for $2 \le \ell \le L - 1$, and $\Omega = \{(i, 1, \dots, 1, j) : (i, j) \in E\}$ with target amplitude $c_{(i, 1, \dots, 1, j)} = c_{ij}$.
- If $(A^{[1]}, A^{[2]})$ solves $\mathrm{TN}_D$, setting $A^{[\ell]}_1 = I_D$ for $2 \le \ell \le L - 1$ and $A^{[L]}_j = A^{[2]}_j$ solves $\mathrm{MPS}_{D, L}$.
- Conversely, if $(A^{[1]}, \dots, A^{[L]})$ solves $\mathrm{MPS}_{D, L}$, set $B := A^{[2]}_1 \cdots A^{[L-1]}_1 \in R^{D \times D}$ and $\widetilde{A}^{[2]}_j := B A^{[L]}_j \in R^{D \times 1}$; then $A^{[1]}_i \widetilde{A}^{[2]}_j = c_{ij}$ solves $\mathrm{TN}_D$.

For $\mathrm{MPS}_{D, n} \le_{\mathrm{m}} \mathrm{PEPS}_{D, m \times n}$: place the $n$-site MPS along the top row $(1, 1), \dots, (1, n)$, give every site in rows $2, \dots, m$ physical dimension $1$, and observe that contracting all vertical bonds incident to rows $2, \dots, m$ yields a single fixed tensor on the $n$ vertical legs leaving row $1$; restricting all row-$1$ site tensors to have support only on index $1$ of each downward vertical leg (with rows $2, \dots, m$ set to the constant $1$ on index $(1, \dots, 1)$ and $0$ elsewhere) embeds $\mathrm{MPS}_{D, n}$ as a direct retract of $\mathrm{PEPS}_{D, m \times n}$. $\blacksquare$

---

### 1.2. Rank-2 Universality Down to Cardinality $|R/\mathfrak{m}| \ge 7$ (All Characteristics)

We recall the rank-$2$ arithmetic gadgets over any commutative unital ring $R$ (valid in all characteristics, including $\operatorname{char}(R) = 2$):

### Lemma 1.2 (Rank-2 Arithmetic Gadgets) [`PROVED`]
Let $R$ be an arbitrary commutative unital ring. Introduce frame unknowns $e_1, e_2$ (left) and $f_1, f_2$ (right) with $e_a \cdot f_b = \delta_{ab}$ ($a, b \in \{1, 2\}$), together with constant left vectors $e_{12}, e_{1,-1}$ specified by $e_{12} \cdot f_1 = 1$, $e_{12} \cdot f_2 = 1$, $e_{1,-1} \cdot f_1 = 1$, $e_{1,-1} \cdot f_2 = -1$. After normalizing $E^{\mathsf T} F = I_2$ via $u \mapsto E^{-1} u$, $v \mapsto E^{\mathsf T} v$ so that $e_1 = f_1 = (1, 0)$, $e_2 = f_2 = (0, 1)$, $e_{12} = (1, 1)$, $e_{1,-1} = (1, -1)$, represent each scalar variable $v \in R$ by a left carrier $L_v = (1, v)$ (enforced by $L_v \cdot f_1 = 1$). Using fresh auxiliary vectors per gadget:
1. **Copy ($v = w$):** $e_2 \cdot R = 1$, $L_v \cdot R = 0$, $L_w \cdot R = 0$ forces $v = w$, and is satisfiable whenever $v = w$ (take $R = (-v, 1)$).
2. **Difference-equals-constant ($a - b = c$):** $e_2 \cdot R = 1$, $L_b \cdot R = 0$, $L_a \cdot R = c$ forces $a - b = c$, and is satisfiable whenever $a - b = c$ (take $R = (-b, 1)$).
3. **Product ($x = yz$):** Fresh $L'_y, U$ (left) and $R_1, R_s, R_2, R_z$ (right) with
   $$\begin{aligned}
   &e_1 \cdot R_1 = 0,\quad L_x \cdot R_1 = 1,\quad U \cdot R_1 = 1, \\
   &L'_y \cdot f_2 = 1,\quad e_{12} \cdot R_s = 0,\quad L_y \cdot R_s = 1,\quad L'_y \cdot R_s = -1, \\
   &e_2 \cdot R_2 = 0,\quad L'_y \cdot R_2 = 1,\quad U \cdot R_2 = 1, \\
   &e_2 \cdot R_z = 1,\quad L_z \cdot R_z = 0,\quad U \cdot R_z = 0
   \end{aligned}$$
   force $x = yz$ in every solution; conversely, they are satisfiable whenever $x = yz$ and $x, y, 1 - y \in R^\times$ (no condition on $z$).
4. **Sum ($x + y = z$):** The first three lines of (3) (fixing $U = (y, x)$) together with fresh $L_{z-1}$ (left) and $R_t, R_z^*$ (right) satisfying
   $$\begin{aligned}
   &L_{z-1} \cdot f_1 = 1,\quad e_2 \cdot R_t = 1,\quad L_z \cdot R_t = 0,\quad L_{z-1} \cdot R_t = -1, \\
   &e_{1,-1} \cdot R_z^* = 0,\quad L_{z-1} \cdot R_z^* = 1,\quad U \cdot R_z^* = 1
   \end{aligned}$$
   force $x + y = z$ in every solution; conversely, they are satisfiable whenever $x + y = z$ and $x, y, 1 - y, z \in R^\times$ (notice $1 - x$ and $1 - z$ are **not** required to be units!).

**Proof.**
Since $E^{\mathsf T} F = I_2$, $E \in \mathrm{GL}_2(R)$, normalizing $E = F = I_2$.
(1)–(2): $e_2 \cdot R = 1$ and $L_b \cdot R = 0$ force $R = (-b, 1)$, so $L_a \cdot R = a - b$.
(3): $e_1 \cdot R_1 = 0$ gives $R_1 = (0, d_1)$; $L_x \cdot R_1 = U \cdot R_1 = 1$ gives $x d_1 = 1 = u_2 d_1$, so $u_2 = x$. Next $L'_y = (y', 1)$ and $R_s = (r, -r)$; $L_y \cdot R_s = 1$ and $L'_y \cdot R_s = -1$ give $r(1 - y) = 1 = r(1 - y')$, so $y' = y$ (valid identically when $2 = 0$ in $R$, where $-1 = 1$). Then $R_2 = (c_2, 0)$ with $y c_2 = 1 = u_1 c_2$ forces $u_1 = y$, so $U = (y, x)$. Finally $R_z = (-z, 1)$ gives $U \cdot R_z = x - yz = 0$. Conversely, when $x, y, 1 - y \in R^\times$, set $R_1 = (0, x^{-1})$, $R_s = ((1-y)^{-1}, -(1-y)^{-1})$, $L'_y = (y, 1)$, $R_2 = (y^{-1}, 0)$, $U = (y, x)$, $R_z = (-z, 1)$.
(4): The first three lines fix $U = (y, x)$. The $R_t$-equations force $L_{z-1} = (1, z - 1)$. From $e_{1,-1} \cdot R_z^* = 0$ we get $R_z^* = (d, d)$ (in every characteristic, including $\operatorname{char}(R) = 2$). Then $L_{z-1} \cdot R_z^* = z d = 1$ and $U \cdot R_z^* = (x + y) d = 1$ force $x + y = z$. Conversely, when $x, y, 1 - y, z \in R^\times$, set $R_z^* = (z^{-1}, z^{-1})$. $\blacksquare$

### Theorem 1.3 (Rank-2 Universality over All Fields and Local Rings with Residue Size $\ge 7$) [`PROVED`]
Let $R$ be either an **arbitrary field $K$ with $|K| \ge 7$** (finite or infinite, of any characteristic including $\operatorname{char}(K) = 2$, e.g., $\mathbb{F}_7, \mathbb{F}_8, \mathbb{F}_9, \dots$) or an **arbitrary commutative local ring $(R, \mathfrak{m})$ with residue field size $|R/\mathfrak{m}| \ge 7$**, and let $\mathbf{c}$ be any finite tuple of constants in $R$. Then there are uniform, $R$-independent polynomial-time many-one reductions
$$\mathrm{TN}_2(R; \mathbf{c}) \;=\; \mathrm{MC}_2(R; \mathbf{c}) \;\equiv_{\mathrm{m}}\; \mathrm{H10}(R; \mathbf{c}).$$

**Proof.**
$\mathrm{MC}_2(R; \mathbf{c}) \le_{\mathrm{m}} \mathrm{H10}(R; \mathbf{c})$ is immediate. For the converse, rewrite any finite polynomial system $F$ over $\mathbb{Z}[\mathbf{c}]$ in polynomial time into a gate system $G$ in unknowns $x_1, \dots, x_N$ with constant gates ($x_i = c$), addition gates ($x_i + x_j = x_k$), and multiplication gates ($x_i x_j = x_k$).

Introduce masked unknowns $a_1, \dots, a_N, b_1, \dots, b_N$ (representing $x_i = a_i - b_i$) and build the $\mathrm{MC}_2$ instance $M_F$ using Lemma 1.2 (paying careful attention to which operand enters the $y$-slot of each Sum gadget, since only $y$ requires $1 - y \in R^\times$):
- **Constant gate $x_i = c$:** apply Lemma 1.2(2) to enforce $a_i - b_i = c$.
- **Addition gate $g \colon x_i + x_j = x_k$:** introduce a fresh mask $\tau_g$ and running sums $r_1, \dots, r_6$, and apply Lemma 1.2(4) (Sum $x + y = z$, with the second operand in the $y$-slot) and Lemma 1.2(1) (Copy):
  $$\tau_g + a_i = r_1,\quad r_2 + b_i = r_1,\quad r_2 + a_j = r_3,\quad r_4 + b_j = r_3,\quad r_5 + a_k = r_4,\quad r_5 + b_k = r_6,\quad r_6 = \tau_g.$$
- **Multiplication gate $g \colon x_i x_j = x_k$:** introduce products $p_{g,1}, \dots, p_{g,4}$, three independent masks $\tau_{g,1}, \tau_{g,2}, \tau_{g,3}$, and auxiliary variables $s_1, s_2, u_g, v_g, r_1, \dots, r_6$:
  - Products (Lemma 1.2(3), $x = yz$):
    $$p_{g,1} = a_i a_j,\qquad p_{g,2} = a_i b_j,\qquad p_{g,3} = b_i a_j,\qquad p_{g,4} = b_i b_j.$$
  - Block 1 (Sum $x + y = z$ with $p_{g,1}, p_{g,2}$ in the $x$-slot):
    $$p_{g,1} + \tau_{g,1} = s_1,\qquad p_{g,2} + u_g = s_1.$$
  - Block 2 (Sum $x + y = z$ with $p_{g,4}, p_{g,3}$ in the $x$-slot):
    $$p_{g,4} + \tau_{g,2} = s_2,\qquad p_{g,3} + v_g = s_2.$$
  - Block 3 (Sum $x + y = z$ with $u_g, \tau_{g,1}, v_g, \tau_{g,2}, a_k, b_k$ in the $y$-slot, plus Copy):
    $$\tau_{g,3} + u_g = r_1,\quad r_2 + \tau_{g,1} = r_1,\quad r_2 + v_g = r_3,\quad r_4 + \tau_{g,2} = r_3,\quad r_5 + a_k = r_4,\quad r_5 + b_k = r_6,\quad r_6 = \tau_{g,3}.$$

**Soundness:** In any solution in $R^2$, normalize the frame and set $x_i := a_i - b_i$. Constant and addition gates hold immediately by telescoping the running sums. For a multiplication gate $g$, Block 1 gives $u_g - \tau_{g,1} = p_{g,1} - p_{g,2}$, Block 2 gives $v_g - \tau_{g,2} = p_{g,4} - p_{g,3}$, and telescoping Block 3 with $r_6 = \tau_{g,3}$ gives
$$a_k - b_k = (u_g - \tau_{g,1}) + (v_g - \tau_{g,2}) = p_{g,1} - p_{g,2} - p_{g,3} + p_{g,4} = (a_i - b_i)(a_j - b_j) = x_i x_j.$$

**Completeness:** Let $\xi \in R^N$ solve $G$, let $k = R/\mathfrak{m}$ ($|k| \ge 7$), and write $\bar{r} \in k$ for the reduction modulo $\mathfrak{m}$. Remember that an element $r \in R$ is a unit iff $\bar{r} \neq 0$, and $1 - r \in R^\times$ iff $\bar{r} \neq 1$.
1. For each $i \in \{1, \dots, N\}$, choose $\bar{a}_i \in k \setminus \{0, 1, \bar{\xi}_i, \bar{\xi}_i + 1\}$ (at most $4 < 7 \le |k|$ forbidden values), lift to $a_i \in R$, and set $b_i = a_i - \xi_i$. Then $a_i, 1 - a_i, b_i, 1 - b_i \in R^\times$.
2. For each addition gate $g$: the $y$-slots are in $\{a_i, b_i, a_j, b_j, a_k, b_k\}$ (already $\notin \{0, 1\}$ mod $\mathfrak{m}$). The $x, z$-slots are $\{\tau_g, r_1, \dots, r_5\}$ (with $r_6 = \tau_g$), each of the form $\tau_g + c_m$ for constants $c_m$ already fixed. Thus $\bar{\tau}_g$ need only avoid at most $6 < 7 \le |k|$ values in $k$. Lift to $\tau_g \in R$; all unit conditions of Lemma 1.2(4) hold.
3. For each multiplication gate $g$:
   - In the four Product gadgets, $p_{g,r} \in R^\times$ (product of units) and the $y$-slot is $a_i$ or $b_i$ (already $\notin \{0, 1\}$ mod $\mathfrak{m}$).
   - In Block 1, $s_1 = \tau_{g,1} + p_{g,1}$ and $u_g = \tau_{g,1} + p_{g,1} - p_{g,2}$. We require $\bar{\tau}_{g,1} \notin \{0, 1\}$ ($2$ values), $\bar{s}_1 \neq 0$ ($1$ value), and $\bar{u}_g \notin \{0, 1\}$ ($2$ values) — at most $5 < 7 \le |k|$ forbidden values for $\bar{\tau}_{g,1}$.
   - Identically, Block 2 imposes at most $5 < 7 \le |k|$ forbidden values on $\bar{\tau}_{g,2}$, guaranteeing $\bar{\tau}_{g,2}, \bar{v}_g \notin \{0, 1\}$.
   - In Block 3, all six $y$-slots lie in $\{u_g, \tau_{g,1}, v_g, \tau_{g,2}, a_k, b_k\}$, all already $\notin \{0, 1\}$ mod $\mathfrak{m}$. The $x, z$-slots $\{\tau_{g,3}, r_1, \dots, r_5\}$ impose at most $6 < 7 \le |k|$ forbidden values on $\bar{\tau}_{g,3}$.

By Lemma 1.2, every gadget is satisfiable in $R^2$. $\blacksquare$

---

### 1.3. The Sharp $D = 1$ vs. $D = 2$ vs. $D = 3$ Bond-Dimension Trichotomy

### Theorem 1.4 (Exact Bond-Dimension Trichotomy for Tensor-Network Feasibility) [`PROVED-MOD-CITED`]
Let $\mathrm{TN}_D(R; \mathbf{c})$ be the bipartite (2-site MPS) bond-$D$ tensor-network feasibility problem.
1. **($D = 1$, product states):**
   - For every field $K$ of characteristic $0$ (resp. fixed characteristic $p > 0$), $\mathrm{TN}_1(K)$ (entries in $\mathbb{Z}$) is the same **polynomial-time decidable** language, independent of $K$ (companion-paper Corollary `J:c:mc3(2)`).
   - Over $\mathbb{Z}$, $\mathrm{TN}_1(\mathbb{Z})$ is in **$\mathrm{NP}$** (companion-paper Theorem `J:t:tau`).
2. **($D = 2$, minimal qubit bond):**
   For every field $K$ with $|K| \ge 7$ (finite or infinite, of any characteristic) and every commutative local ring $(R, \mathfrak{m})$ with $|R/\mathfrak{m}| \ge 7$, $\mathrm{TN}_2(R; \mathbf{c}) \equiv_{\mathrm{m}} \mathrm{H10}(R; \mathbf{c})$ uniformly in polynomial time (Theorem 1.3). Consequently:
   - $\mathrm{TN}_2(\mathbb{R})$ is **$\exists\mathbb{R}$-complete**;
   - $\mathrm{TN}_2(\mathbb{Q}) \equiv_{\mathrm{m}} \mathrm{H10}(\mathbb{Q})$ is **$\Sigma^0_1$-complete** (modulo Bhargava–Burungale 2026);
   - $\mathrm{TN}_2(\mathbb{F}_q)$ is **$\mathrm{NP}$-complete** for every prime power $q \ge 7$ (including $\mathbb{F}_8$ in characteristic $2$);
   - $\mathrm{TN}_2(\mathbb{F}_q(t); t)$ is **$\Sigma^0_1$-complete** for every prime power $q$ (Pheidas 1991, Videla 1994);
   - across algebraic fields $K/\mathbb{Q}$, $\mathrm{TN}_2(K)$ realizes the **full Turing degree spectrum** and arbitrary CEA pairs with $\mathrm{Root}(K)$ (companion-paper Section `s:fields`: `C:t:spectra`, `C:t:psc`, `C:t:residue`).
3. **($D = 3$, qutrit bond):**
   For **every** commutative unital ring $R$ (of any characteristic, domain or not), $\mathrm{TN}_3(R; \mathbf{c}) \equiv_{\mathrm{m}} \mathrm{H10}(R; \mathbf{c})$ uniformly in polynomial time (companion-paper Corollary `J:c:mc3(1)`). Consequently:
   - $\mathrm{TN}_3(\mathbb{Z})$ is **$\Sigma^0_1$-complete**;
   - **Complex parameter domains ($n \ge 2$):** for every nonempty open set $D \subseteq \mathbb{C}^n$ ($n \ge 2$) and every ring $\mathbb{Q}[z_1, \dots, z_n] \subseteq R \subseteq C(D, \mathbb{C})$ (including holomorphic $\mathcal{O}(D)$, bounded holomorphic $H^\infty(D)$, smooth $C^\infty(D)$, and continuous $C(D, \mathbb{C})$ families of bond-$3$ tensor networks), $\mathrm{TN}_3(R; z_1, \dots, z_n)$ is **$\Sigma^0_1$-hard** (companion-paper Theorem `D:t:sandwich` and Corollary `D:c:examples(i)`);
   - **Real parameter manifolds ($\dim X \ge 2$):** for every semialgebraic set $X \subseteq \mathbb{R}^N$ with $\dim_{\mathbb{R}} X \ge 2$ (whose Zariski closure is defined over $\mathbb{R}_{\mathrm{alg}}$) and every ring $\mathcal{N}(\mathbb{R}^N)|_X \subseteq R \subseteq C(X, \mathbb{R})$ (Nash, $C^\omega$, $C^\infty$, $C^k$, $C^0$), $\mathrm{TN}_3(R; x_1, \dots, x_N)$ is **$\Sigma^0_1$-hard** (companion-paper Theorem `D:t:real(1)`);
   - **$1$-dimensional parameter curves:** $\mathrm{TN}_3(R; z)$ is **decidable** for $R \in \{C(\mathbb{C}, \mathbb{C}), C^\infty(\mathbb{C}, \mathbb{C}), C^\omega(\mathbb{C}, \mathbb{C})\}$ (companion-paper Theorem `D:t:onevar`), and $\mathrm{TN}_3(R; x)$ is **decidable** for $C^0, C^k, C^\infty, C^\omega, \mathcal{N}$ on any real algebraic curve $X$ of dimension $\le 1$ (and for $C^0$ on any semialgebraic $X$ of dimension $\le 1$; companion-paper Theorem `D:t:real(2)`);
   - **Measurable / $L^\infty$ families in every dimension $n \ge 1$:** for every nonempty bounded semialgebraic open $D \subseteq \mathbb{C}^n$ or $\mathbb{R}^n$ (defined over $\mathbb{R}_{\mathrm{alg}}$), $\mathrm{TN}_3(R; z)$ is **decidable** for $R \in \{B(D), B_b(D), L^\infty(D, \mu), L^0(D, \mu)\}$ (by the Measurable-vs.-Continuous Cliff theorem: piecewise-continuous semialgebraic selection + Tarski–Seidenberg).
4. **General $L$-site MPS and 2D-PEPS:** By Lemma 1.1, every hardness result in (2) and (3) holds verbatim for $\mathrm{MPS}_{D, L}$ ($L \ge 2$) and $\mathrm{PEPS}_{D, m \times n}$ ($m \ge 1, n \ge 2$). $\blacksquare$

> **Remark 1.5 (Sharpness of $L = 2$ at $D = 1$):** For $L \ge 3$ sites at $D = 1$, an $\mathrm{MPS}_{1, L}(K)$ instance is a monomial system $\prod_{\ell=1}^L a^{(\ell)}_{s_\ell} = c_{\mathbf{s}}$. Over a field $K$, setting every variable not appearing in a nonzero equation to $0$ eliminates all zero equations, leaving a pure multiplicative system in $K^\times$. Unlike the bipartite ($L = 2$) case—whose incidence matrix is totally unimodular—for $L \ge 3$ this can express $x^m = c$ ($c \in \mathbb{Q}^\times$), whose solvability depends on $K^\times / (K^\times)^m$ (still far below $\mathrm{H10}(K)$, but no longer independent of $K$).

---

## 2. Complexity and Continuous-vs.-Measurable Cliff for Parameterized Quantum Channels (CPTP Maps)

### 2.1. Problem Formulation and Automatic Norm Bounds

Fix a Hilbert space dimension $d \ge 1$ and a Kraus rank bound $r \ge 1$. A linear map $\Phi \colon M_d(\mathbb{C}) \to M_d(\mathbb{C})$ is **completely positive and trace-preserving (CPTP)** of **Kraus rank $\le r$** iff there exist Kraus operators $K_1, \dots, K_r \in M_d(\mathbb{C})$ such that
$$\Phi(\rho) = \sum_{\alpha=1}^r K_\alpha \rho K_\alpha^\dagger \qquad \text{and} \qquad \sum_{\alpha=1}^r K_\alpha^\dagger K_\alpha = I_d.$$
Equivalently, its **Choi matrix** $J(\Phi) = \sum_{a, b=1}^d E_{ab} \otimes \Phi(E_{ab}) \in M_{d^2}(\mathbb{C})$ satisfies
$$J(\Phi) = \sum_{\alpha=1}^r \operatorname{vec}(K_\alpha)\operatorname{vec}(K_\alpha)^\dagger \succeq 0, \qquad \operatorname{rank}(J(\Phi)) \le r, \qquad \mathrm{Tr}_{\mathrm{out}}(J(\Phi)) = I_d.$$
Define the vectors $\mathbf{k}_{p, a} := \big((K_1)_{p, a}, \dots, (K_r)_{p, a}\big)^{\mathsf T} \in \mathbb{C}^r$ for $1 \le p, a \le d$. Then:
1. $J(\Phi)_{(a, p), (b, q)} = \langle \mathbf{k}_{q, b},\, \mathbf{k}_{p, a} \rangle := \mathbf{k}_{q, b}^\dagger \mathbf{k}_{p, a}$ is the Gram matrix of $\{\mathbf{k}_{p, a}\}_{1 \le p, a \le d} \subset \mathbb{C}^r$;
2. the trace-preserving condition $\mathrm{Tr}_{\mathrm{out}}(J(\Phi)) = I_d$ is equivalent to
   $$\sum_{p=1}^d \langle \mathbf{k}_{p, b},\, \mathbf{k}_{p, a} \rangle = \delta_{ab} \qquad \text{for all } 1 \le a, b \le d;$$
3. **automatic uniform boundedness:** for every $a \in \{1, \dots, d\}$, $\sum_{p=1}^d \|\mathbf{k}_{p, a}\|^2 = 1$, hence
   $$|(K_\alpha)_{p, a}| \le 1 \quad \text{and} \quad |J(\Phi)_{(a, p), (b, q)}| \le 1 \qquad \text{for all } \alpha, a, b, p, q,$$
   and $\|V\|_F^2 = \sum_{\alpha=1}^r \|K_\alpha\|_F^2 = \mathrm{Tr}(J(\Phi)) = d$.
4. For the pure basis input $\rho = |1\rangle\langle 1| = E_{11}$ and Hermitian observables $E_{pp}$, $H^+_{pq} := E_{pq} + E_{qp}$, $H^-_{pq} := i(E_{pq} - E_{qp})$ ($p \neq q$):
   $$\mathrm{Tr}(E_{pp}\Phi(|1\rangle\langle 1|)) = \|\mathbf{k}_{p, 1}\|^2, \qquad \mathrm{Tr}(H^+_{pq}\Phi(|1\rangle\langle 1|)) = 2\operatorname{Re}\langle \mathbf{k}_{q, 1}, \mathbf{k}_{p, 1}\rangle, \qquad \mathrm{Tr}(H^-_{pq}\Phi(|1\rangle\langle 1|)) = 2\operatorname{Im}\langle \mathbf{k}_{q, 1}, \mathbf{k}_{p, 1}\rangle.$$

We consider the **CPTP Channel Realizability Problem** $\mathrm{CPTP}_{d, r}$: given $d$ (in unary), Hermitian matrices $\rho_j, M_j \in M_d(\mathbb{Z}[i])$ (or over $\mathbb{Z}[i][x_1, \dots, x_N]$ in the parameterized setting), and targets $c_j \in \mathbb{Z}$ (or $\mathbb{Q}$, or $\mathbb{Z}[x]$), decide whether there exists a Kraus-rank-$\le r$ CPTP channel $\Phi$ satisfying $\mathrm{Tr}(M_j \Phi(\rho_j)) = c_j$ for all $j$. Over $\mathbb{Q}$, we distinguish two natural variants:
- **Rational-Choi** $\mathrm{CPTP}_{d, r}^{\mathrm{Choi}}(\mathbb{Q})$: there exists a real symmetric rational Choi matrix $J \in M_{d^2}(\mathbb{Q})_+$ of rank $\le r$ with $\mathrm{Tr}_{\mathrm{out}}(J) = I_d$ satisfying the constraints;
- **Rational-Kraus** $\mathrm{CPTP}_{d, r}^{\mathrm{Kraus}}(\mathbb{Q})$: there exist rational Kraus operators $K_1, \dots, K_r \in M_d(\mathbb{Q})$ with $\sum_{\alpha=1}^r K_\alpha^{\mathsf T} K_\alpha = I_d$ satisfying the constraints.

---

### 2.2. Bounded Real and Rational Universality Lemmas

Because CPTP channels are automatically bounded ($\|(K_\alpha)\| \le 1$), any reduction from $\mathrm{H10}(\mathbb{R})$ or $\mathrm{H10}(\mathbb{Q})$ must first compress arbitrary solutions into $[-1, 1]^n$ without losing soundness.

### Lemma 2.1 (Bounded Real and Rational Universality) [`PROVED-MOD-CITED`]
Let $\mathrm{H10}_{[-1,1]}(K)$ denote the solvability in $([-1, 1] \cap K)^n$ of finite gate systems over $\mathbb{Z}$ (with constants in $\{-2, -1, 0, 1, 1/2\}$) whose intermediate gate variables all lie in $[-2, 2]$.
1. **(Real case, polynomial-time):** $\mathrm{H10}(\mathbb{R}) \le_{\mathrm{m}}^{\mathrm{P}} \mathrm{H10}_{[-1,1]}(\mathbb{R})$.
2. **(Rational case, polynomial-time):** $\mathrm{H10}(\mathbb{Q}) \le_{\mathrm{m}}^{\mathrm{P}} \mathrm{H10}_{[-1,1]}(\mathbb{Q})$.

**Proof.**
First rewrite any finite polynomial system $P_1(x) = \dots = P_m(x) = 0$ over $\mathbb{Z}$ in polynomial time into a gate system $G$ in unknowns $x_1, \dots, x_N$ with constant gates $x_i = c$ ($c \in \{-1, 0, 1\}$), addition gates $x_i + x_j = x_k$, and multiplication gates $x_i x_j = x_k$.

**(1) Over $\mathbb{R}$:** By the Grigor'ev–Vorobjov / Basu–Pollack–Roy root-size bound (*Algorithms in Real Algebraic Geometry*, Theorem 13.15), if $G$ has bit-length $L$ and is solvable in $\mathbb{R}^N$, then it has a solution in $[-2^{2^{c L}}, 2^{2^{c L}}]^N$ for an explicit universal constant $c > 0$. Set $K := \lceil c L \rceil + 1$ and introduce auxiliary variables $u_0, \dots, u_K$ with $u_0 = 1/2$ and $u_{t+1} = u_t^2$ ($0 \le t < K$), so $u_K = 2^{-2^K} \in (0, 1/2]$. Replace $x_i$ by $y_i / u_K$ in $G$:
- constant gate $x_i = c \in \{-1, 0, 1\}$ becomes $y_i = c u_K$;
- addition gate $x_i + x_j = x_k$ becomes $y_i + y_j = y_k$;
- multiplication gate $x_i x_j = x_k$ becomes $w_g = y_i y_j$ and $w_g = u_K y_k$.

Soundness is immediate since $u_K > 0$ (set $x_i = y_i / u_K$). Conversely, if $x \in [-2^{2^{c L}}, 2^{2^{c L}}]^N$ solves $G$, then $y_i = u_K x_i \in [-1/2, 1/2]$ and $w_g = y_i y_j \in [-1/4, 1/4]$ solve the rescaled gate system with every variable in $[-1/2, 1/2]$.

**(2) Over $\mathbb{Q}$:** Introduce unknowns $(z, y_1, \dots, y_N, a, b, c)$ and form the system $\widetilde{G}$:
- $z^2 + y_1^2 + \dots + y_N^2 = z$ (decomposed via running sums $s_k = \sum_{i=1}^k y_i^2$, $s_N + z^2 = z$);
- $a^2 + b^2 = 1$ and $a^2 - 2 b^2 = z c$;
- for each gate of $G$: $y_i = c_i z$ (for $x_i = c_i \in \{-1, 0, 1\}$), $y_i + y_j = y_k$ (for $x_i + x_j = x_k$), and $w_g = y_i y_j$, $w_g = z y_k$ (for $x_i x_j = x_k$).

*Soundness:* Suppose $\widetilde{G}$ has a solution in $\mathbb{Q}$ (even without assuming any bound on $c$). If $z = 0$, then $a^2 - 2b^2 = 0$ and $a^2 + b^2 = 1$ give $3b^2 = 1$, impossible in $\mathbb{Q}$. Hence $z \neq 0$, and $x_i := y_i / z \in \mathbb{Q}$ solves $G$.

*Completeness:* Suppose $x \in \mathbb{Q}^N$ solves $G$. Set $z := (1 + \sum_{i=1}^N x_i^2)^{-1} \in (0, 1] \cap \mathbb{Q}$ and $y_i := x_i z \in [-1/2, 1/2] \cap \mathbb{Q}$; then $z^2 + \sum y_i^2 = z$, $s_k \in [0, 1]$, and $w_g = y_i y_j \in [-1/4, 1/4]$. Since $S^1(\mathbb{Q}) = \{(\frac{1-t^2}{1+t^2}, \frac{2t}{1+t^2}) : t \in \mathbb{Q}\} \cup \{(-1, 0)\}$ is dense in $S^1(\mathbb{R})$ and $(\sqrt{2/3}, \sqrt{1/3}) \in S^1(\mathbb{R})$ satisfies $a^2 - 2b^2 = 0$, choose $(a, b) \in S^1(\mathbb{Q})$ so close to $(\sqrt{2/3}, \sqrt{1/3})$ that $|a^2 - 2b^2| \le z$. Setting $c := (a^2 - 2b^2)/z \in [-1, 1] \cap \mathbb{Q}$ solves $\widetilde{G}$ with every variable and every gate intermediate (including $a^2, b^2, 2b^2$) in $[-2, 2]$. $\blacksquare$

---

### 2.3. Uniformly Bounded Rank-2 Euclidean Gram Completion

### Lemma 2.2 (Uniformly Bounded Rank-2 Euclidean Gram Gadgets) [`PROVED`]
Let $G$ be a gate system over $\mathbb{Z}$ (constants in $\{-2, -1, 0, 1, 1/2\}$) in $N$ unknowns, and let $B \ge 2$ be a rational bound. Let $M_G$ be the masked rank-$2$ system of Theorem 1.3 (with $L_v = (\delta, \delta v)$ scaled by $\delta > 0$). Put $C_0 := B + 2$, $M_0 := 10 (2 C_0 + 2)^2$, and $\delta_0 := \frac{1}{10 M_0} \in \mathbb{Q}_{>0}$.
1. **(Constant-mask boundedness):** If $\xi \in [-B, B]^N$ solves $G$ over $K \in \{\mathbb{R}, \mathbb{Q}\}$, then choosing the **constant** masks $a_i := C_0$ (for all $i$) and $\tau_g = \tau_{g,1} = \tau_{g,2} = \tau_{g,3} := M_0$ (for all gates $g$) satisfies all unit conditions of Lemma 1.2 with every masked variable $v$ obeying
   $$|v| \le 3 M_0, \qquad |v| \ge 2 \text{ (when } v \in K^\times \text{ is required)}, \qquad |1 - v| \ge 1 \text{ (when } 1 - v \in K^\times \text{ is required)}.$$
2. **(Strict Euclidean norm bound):** Scaling the orthonormal frame $e_1, e_2$ and all gadget vectors of Lemma 1.2 by $\delta_0$ (so $L_v = (\delta_0, \delta_0 v)$, $R_1 = (0, \delta_0 / x)$, $R_s = (\delta_0/(1-y), -\delta_0/(1-y))$, $R_2 = (\delta_0 / y, 0)$, $R_z^* = (\delta_0 / z, \delta_0 / z)$, $U = (\delta_0 y, \delta_0 x)$, $L_{z-1} = (\delta_0, \delta_0(z-1))$, etc., with all prescribed dot products multiplied by $\delta_0^2$), every gadget vector $u_p \in K^2$ satisfies
   $$\|u_p\|^2 \le \frac{1}{4}.$$
3. **(Parameterized continuity / Nash preservation):** If $\xi \colon X \to [-B, B]^N$ is a continuous (resp. $C^k$, $C^\infty$, $C^\omega$, global Nash) solution of $G$ on $X \subseteq \mathbb{R}^N$, then with the **same constant masks** $a_i = C_0$ and $\tau = M_0$, every gadget vector $u_p \colon X \to \mathbb{R}^2$ is continuous (resp. $C^k$, $C^\infty$, $C^\omega$, global Nash) and satisfies $\|u_p(x)\|^2 \le \frac{1}{4}$ for all $x \in X$.

**Proof.**
Since $|\xi_i| \le B$, setting $a_i = B + 2 = C_0$ gives $a_i \ge 2$ and $b_i = a_i - \xi_i \in [2, 2B + 2] \subseteq [2, 2 C_0]$. Hence every product $p_{g, r} \in [4, 4 C_0^2]$. In every addition gate and every Block 1–3 of every multiplication gate, each shift $c_m$ added to $\tau$ satisfies $|c_m| \le 6 \cdot 4 C_0^2 + 6 \cdot 2 C_0 \le M_0 - 2$, so $\tau + c_m \in [2, 2 M_0]$ everywhere. Thus every variable $v$ appearing in a unit-required slot satisfies $v \ge 2$ (hence $v \ge 2$ and $|1 - v| = v - 1 \ge 1$), and every variable satisfies $|v| \le 2 M_0$. Checking each rescaled vector of Lemma 1.2 with $\delta_0 = \frac{1}{10 M_0}$:
- $\|L_v\|^2 = \delta_0^2(1 + v^2) \le \frac{1 + 4 M_0^2}{100 M_0^2} < \frac{1}{4}$;
- $\|U\|^2 = \delta_0^2(x^2 + y^2) \le \frac{8 M_0^2}{100 M_0^2} < \frac{1}{4}$;
- $\|R_1\| = \delta_0 / |x| \le \frac{1}{20 M_0} < \frac{1}{2}$, $\|R_2\| = \delta_0 / |y| < \frac{1}{2}$;
- $\|R_s\| = \sqrt{2}\,\delta_0 / |1 - y| \le \frac{\sqrt{2}}{10 M_0} < \frac{1}{2}$, $\|R_z^*\| = \sqrt{2}\,\delta_0 / |z| \le \frac{\sqrt{2}}{20 M_0} < \frac{1}{2}$.

Finally, since every denominator $x, y, 1 - y, z$ is bounded below by $1$ everywhere on $X$, the rational expressions defining $u_p(x)$ preserve $C^0, C^k, C^\infty, C^\omega$, and global Nash regularity. $\blacksquare$

---

### 2.4. Fixed Kraus-Rank Universality for CPTP Channels over $\mathbb{R}$ and $\mathbb{Q}$

### Theorem 2.3 (Fixed Kraus-Rank Universality for CPTP Channels) [`PROVED-MOD-CITED`]
1. **(Real/Complex CPTP, $r \ge 3$):** For every fixed Kraus rank $r \ge 3$, the CPTP channel realizability problem $\mathrm{CPTP}_{d, r}(\mathbb{C})$ (and its real counterpart $\mathrm{CPTP}_{d, r}(\mathbb{R})$) is **$\exists\mathbb{R}$-complete**, even when restricted to the single pure basis input $\rho = |1\rangle\langle 1|$ and Hermitian observables $M_j \in M_d(\mathbb{Z}[i])$.
2. **(Rational-Choi and Rational-Kraus CPTP, $r \ge 5$):** For every fixed Kraus rank $r \ge 5$, both $\mathrm{CPTP}_{d, r}^{\mathrm{Choi}}(\mathbb{Q})$ and $\mathrm{CPTP}_{d, r}^{\mathrm{Kraus}}(\mathbb{Q})$ are **$\Sigma^0_1$-complete** (modulo Bhargava–Burungale 2026), even restricted to $\rho = |1\rangle\langle 1|$ and Hermitian observables $M_j \in M_d(\mathbb{Z})$.

**Proof.**
**Upper bounds:**
- Over $\mathbb{C}$ (resp. $\mathbb{R}$): writing $K_\alpha = A_\alpha + i B_\alpha$ with $A_\alpha, B_\alpha \in M_d(\mathbb{R})$ expresses $\sum_{\alpha=1}^r K_\alpha^\dagger K_\alpha = I_d$ and $\mathrm{Tr}(M_j \Phi(\rho_j)) = c_j$ as a polynomial-size system of quadratic real equations, placing $\mathrm{CPTP}_{d, r}(\mathbb{C}) \in \exists\mathbb{R}$.
- Over $\mathbb{Q}$: $\mathrm{CPTP}_{d, r}^{\mathrm{Kraus}}(\mathbb{Q}) \in \Sigma^0_1$ by enumerating $K_1, \dots, K_r \in M_d(\mathbb{Q})$. For $\mathrm{CPTP}_{d, r}^{\mathrm{Choi}}(\mathbb{Q}) \in \Sigma^0_1$, enumerate symmetric $J \in M_{d^2}(\mathbb{Q})$ and check the linear constraints, $\mathrm{Tr}_{\mathrm{out}}(J) = I_d$, $\operatorname{rank}(J) \le r$ (Gaussian elimination), and $J \succeq 0$ (all principal minors $\ge 0$, or Sylvester's criterion on a maximal nondegenerate principal submatrix).

**Lower bounds:**
Given a polynomial system $F$ over $\mathbb{Z}$, apply Lemma 2.1(1) (for $\mathbb{R}$) or Lemma 2.1(2) (for $\mathbb{Q}$) to obtain a gate system $G$ with $B = 2$, and apply Lemma 2.2 to obtain the bounded rank-$2$ Euclidean Gram instance in $M$ gadget vectors $u_1, \dots, u_M \in K^2$ (with $\|u_p\|^2 \le 1/4$ and frame vectors $e_1, e_2$ satisfying $e_\alpha \cdot e_\beta = \delta_0^2 \delta_{\alpha\beta}$).

Set $d := r + M + 1$, and choose the rational scaling factor $\eta := \frac{1}{2(r + M)} \in \mathbb{Q}_{>0}$ (so $\eta^2(r + M) \le \frac{1}{4}$). Prescribe the following linear constraints on $\Phi(|1\rangle\langle 1|)$ (governing the vectors $w_p := \mathbf{k}_{p, 1} \in \mathbb{C}^r$ for $1 \le p \le d$):
- **Orthonormal frame ($1 \le \alpha, \beta \le r$):**
  $$\|w_\alpha\|^2 = \eta^2 \delta_0^2, \qquad \operatorname{Re}\langle w_\beta, w_\alpha \rangle = \operatorname{Im}\langle w_\beta, w_\alpha \rangle = 0 \quad (\alpha \neq \beta).$$
  (In terms of $\Phi(|1\rangle\langle 1|)$, these are $\mathrm{Tr}(E_{\alpha\alpha}\Phi(|1\rangle\langle 1|)) = \eta^2 \delta_0^2$ and $\mathrm{Tr}(H^\pm_{\alpha\beta}\Phi(|1\rangle\langle 1|)) = 0$.)
- **Real 2D subspace restriction ($r + 1 \le p \le r + M$):**
  $$\operatorname{Re}\langle w_p, w_\alpha \rangle = \operatorname{Im}\langle w_p, w_\alpha \rangle = 0 \quad (3 \le \alpha \le r), \qquad \operatorname{Im}\langle w_p, w_1 \rangle = \operatorname{Im}\langle w_p, w_2 \rangle = 0.$$
- **Scaled Gram equations ($r + 1 \le p, q \le r + M$ and $1 \le \alpha \le 2$):** for every dot-product equation $u_p \cdot u_q = c_{pq}$ (or $u_p \cdot e_\alpha = c_{p\alpha}$) of Lemma 2.2, impose
  $$\operatorname{Re}\langle w_q, w_p \rangle = \eta^2 c_{pq} \qquad \text{(resp. } \operatorname{Re}\langle w_\alpha, w_p \rangle = \eta^2 c_{p\alpha}\text{)}.$$
- **Slack index ($p = d = r + M + 1$):** impose **no** constraints on $w_d$.

Clear the common rational denominator $\eta^{-2} \delta_0^{-2}$ from all observables/targets so every matrix entry lies in $\mathbb{Z}[i]$ (or $\mathbb{Z}$ for real/rational instances).

**Soundness:** Suppose a CPTP channel $\Phi$ of Kraus rank $\le r$ satisfies all constraints, with Choi matrix $J(\Phi) = V^\dagger V$ ($V \in M_{r \times d^2}(\mathbb{C})$). The frame constraints give $\langle w_\alpha, w_\beta \rangle = \eta^2 \delta_0^2 \delta_{\alpha\beta}$ ($1 \le \alpha, \beta \le r$), so $\hat{e}_\alpha := (\eta \delta_0)^{-1} w_\alpha$ ($1 \le \alpha \le r$) is an **orthonormal basis** of $\mathbb{C}^r$. For each $p \in \{r+1, \dots, r+M\}$, the subspace constraints force $\langle \hat{e}_\alpha, w_p \rangle = 0$ for $\alpha \ge 3$ and $\langle \hat{e}_1, w_p \rangle, \langle \hat{e}_2, w_p \rangle \in \mathbb{R}$. Hence $w_p = \eta (u_{p, 1} \hat{e}_1 + u_{p, 2} \hat{e}_2)$ with $u_p = (u_{p, 1}, u_{p, 2}) \in \mathbb{R}^2$ solving all Gram equations of Lemma 2.2. By Theorem 1.3 and Lemma 2.1, this yields a solution to $F$ in $\mathbb{R}$.

Moreover, if $J(\Phi) \in M_{d^2}(\mathbb{Q})_+$ (Rational-Choi, without even assuming rational Kraus operators!), then for every $p$ and $\alpha \in \{1, 2\}$,
$$u_{p, \alpha} = \eta^{-1} \langle \hat{e}_\alpha, w_p \rangle = (\eta^2 \delta_0)^{-1} \langle w_\alpha, w_p \rangle = (\eta^2 \delta_0)^{-1} J(\Phi)_{(1, p), (1, \alpha)} \in \mathbb{Q}!!$$
Hence $u_p \in \mathbb{Q}^2$, yielding a solution to $F$ in $\mathbb{Q}$.

**Completeness (explicit trace-preserving slack construction):**
Suppose $F$ has a solution in $\mathbb{R}$ (for (1)) or in $\mathbb{Q}$ (for (2)). By Lemmas 2.1 and 2.2, we obtain vectors $u_1, \dots, u_M \in K^2$ ($K = \mathbb{R}$ or $\mathbb{Q}$) with $\|u_p\|^2 \le 1/4$ solving the Gram system. Let $\hat{e}_1, \dots, \hat{e}_r$ be the standard orthonormal basis of $\mathbb{R}^r \subseteq \mathbb{C}^r$. Define the $a = 1$ block vectors $\mathbf{k}_{p, 1} \in K^r$ for $1 \le p \le d - 1$ by:
$$\mathbf{k}_{\alpha, 1} := \eta \delta_0 \hat{e}_\alpha \quad (1 \le \alpha \le r), \qquad \mathbf{k}_{r+p, 1} := \eta (u_{p, 1} \hat{e}_1 + u_{p, 2} \hat{e}_2) \quad (1 \le p \le M).$$
Compute the partial trace sum over $1 \le p \le d - 1$:
$$\sum_{p=1}^{d-1} \|\mathbf{k}_{p, 1}\|^2 = r \eta^2 \delta_0^2 + \eta^2 \sum_{p=1}^M \|u_p\|^2 \le \eta^2\Big(r + \frac{M}{4}\Big) \le \frac{r + M}{4(r + M)^2} \le \frac{1}{4}.$$
Hence the slack norm $s := 1 - \sum_{p=1}^{d-1} \|\mathbf{k}_{p, 1}\|^2$ satisfies $s \in [\frac{3}{4}, 1)$ (and $s \in \mathbb{Q}_{>0}$ when $K = \mathbb{Q}$).
- **For (1) ($r \ge 3$, $K = \mathbb{R}$):** Set the slack vector to $\mathbf{k}_{d, 1} := \sqrt{s}\, \hat{e}_1 \in \mathbb{R}^r$. Notice that $\mathbf{k}_{p, 1} \perp \hat{e}_3$ for **every** $p \in \{1, \dots, d\} \setminus \{3\}$ (a set of $d - 1$ indices!).
- **For (2) ($r \ge 5$, $K = \mathbb{Q}$):** By **Lagrange's four-square theorem**, write $s = q_1^2 + q_2^2 + q_3^2 + q_4^2$ with $q_1, q_2, q_3, q_4 \in \mathbb{Q}$ (if $s = a/b$ with $a, b \in \mathbb{Z}_{>0}$, express $ab = n_1^2 + n_2^2 + n_3^2 + n_4^2$ and set $q_t = n_t / b$). Set the slack vector to
  $$\mathbf{k}_{d, 1} := q_1 \hat{e}_1 + q_2 \hat{e}_2 + q_3 \hat{e}_4 + q_4 \hat{e}_5 \in \mathbb{Q}^r.$$
  Again, $\|\mathbf{k}_{d, 1}\|^2 = s$ **exactly in $\mathbb{Q}$**, and $\mathbf{k}_{p, 1} \perp \hat{e}_3$ for **every** $p \in \{1, \dots, d\} \setminus \{3\}$!

Finally, let $\pi \colon \{2, \dots, d\} \xrightarrow{\sim} \{1, \dots, d\} \setminus \{3\}$ be the bijection $\pi(3) = 1$ and $\pi(b) = b$ for $b \neq 3$, and define for every $b \in \{2, \dots, d\}$:
$$\mathbf{k}_{p, b} := \delta_{p, \pi(b)}\, \hat{e}_3 \qquad (1 \le p \le d).$$
Let us verify $\sum_{p=1}^d \langle \mathbf{k}_{p, b}, \mathbf{k}_{p, a} \rangle = \delta_{ab}$ for all $1 \le a, b \le d$:
- $a = b = 1$: $\sum_{p=1}^{d-1} \|\mathbf{k}_{p, 1}\|^2 + \|\mathbf{k}_{d, 1}\|^2 = (1 - s) + s = 1$;
- $a = b \ge 2$: $\|\hat{e}_3\|^2 = 1$;
- $a = 1, b \ge 2$: $\sum_{p=1}^d \langle \mathbf{k}_{p, b}, \mathbf{k}_{p, 1} \rangle = \langle \hat{e}_3, \mathbf{k}_{\pi(b), 1} \rangle = 0$ because $\pi(b) \neq 3$;
- $2 \le a < b$: $\sum_{p=1}^d \delta_{p, \pi(b)} \delta_{p, \pi(a)} \|\hat{e}_3\|^2 = 0$ because $\pi(a) \neq \pi(b)$.

Thus the Kraus operators $(K_\alpha)_{p, a} := (\mathbf{k}_{p, a})_\alpha$ define a valid Kraus-rank-$\le r$ CPTP channel satisfying all constraints — with $K_\alpha \in M_d(\mathbb{R})$ in (1) and $K_\alpha \in M_d(\mathbb{Q})$ (hence also $J(\Phi) \in M_{d^2}(\mathbb{Q})_+$) in (2). $\blacksquare$

---

### 2.5. Parameterized Quantum Channel Dimension & Continuity Dichotomy

Let $X \subseteq \mathbb{R}^N$ be a nonempty semialgebraic set whose Zariski closure is defined over $\mathbb{R}_{\mathrm{alg}}$. A **parameterized CPTP realizability instance** over $X$ at dimension $d$ and Kraus rank $r$ consists of Hermitian polynomial matrices $\rho_j(x), M_j(x) \in M_d(\mathbb{Z}[i][x_1, \dots, x_N])$ and target polynomials $c_j(x) \in \mathbb{Z}[x_1, \dots, x_N]$ ($1 \le j \le m$). For a ring of functions $\mathcal{F}$ on $X$, we ask whether there exist Kraus operators $K_1, \dots, K_r \in M_d(\mathcal{F} \otimes_{\mathbb{R}} \mathbb{C})$ satisfying $\sum_{\alpha=1}^r K_\alpha(x)^\dagger K_\alpha(x) = I_d$ and $\mathrm{Tr}(M_j(x) \sum_{\alpha=1}^r K_\alpha(x) \rho_j(x) K_\alpha(x)^\dagger) = c_j(x)$ on $X$ (or $\mu$-a.e. for $L^\infty$).

### Theorem 2.4 (Parameterized Quantum Channel Dimension & Continuity Dichotomy) [`PROVED-MOD-CITED`]
Fix any Kraus rank $r \ge 3$ and any nonempty semialgebraic set $X \subseteq \mathbb{R}^N$ whose Zariski closure is defined over $\mathbb{R}_{\mathrm{alg}}$.
1. **(Measurable / $L^\infty$ Cliff — Decidable in Every Dimension $N \ge 1$):**
   - For $\mathcal{F} \in \{\mathrm{SA}_{\mathrm{pw}, b}(X, \mathbb{R}),\, B_b(X, \mathbb{R}),\, B(X, \mathbb{R}),\, \mathbb{R}^X\}$, parameterized Kraus-rank-$\le r$ CPTP realizability over $X$ is **decidable** for every $N \ge 1$.
   - If $D \subseteq \mathbb{R}^N$ is any nonempty bounded semialgebraic open set defined over $\mathbb{R}_{\mathrm{alg}}$, then parameterized Kraus-rank-$\le r$ CPTP realizability in $L^\infty(D, \mu)$ (equivalently, $L^\infty$ Choi matrices $J \in L^\infty(D, M_{d^2}(\mathbb{C}))$ with $J \succeq 0$, $\operatorname{rank}(J) \le r$, $\mathrm{Tr}_{\mathrm{out}}(J) = I_d$ $\mu$-a.e., or $L^\infty$ Kraus operators $K_\alpha \in L^\infty(D, M_d(\mathbb{C}))$) is **decidable** for every $N \ge 1$.
2. **(1-Dimensional Curves — Decidable):**
   If $\dim X \le 1$ and $X$ is a real algebraic curve, parameterized Kraus-rank-$\le r$ CPTP realizability is **decidable** for $\mathcal{F} \in \{C^0(X), C^k(X), C^\infty(X), C^\omega(X), \mathcal{N}(X)\}$ (and for $C^0(X)$ on every semialgebraic $X$ of dimension $\le 1$).
3. **(Dimension $\ge 2$ — $\Sigma^0_1$-Hard at Fixed Dimension $d_0(X)$ and Fixed Kraus Rank $r \ge 3$):**
   If $\dim X \ge 2$, there exists a fixed Hilbert space dimension $d = d_0(X)$ (depending only on $X$ and $r$) and a computable family $w \mapsto \mathcal{C}_w$ of parameterized CPTP constraints (using only the pure basis input $\rho = |1\rangle\langle 1|$ and polynomial Hermitian observables $M_j(x) \in M_d(\mathbb{Z}[i][x])$) such that for **every** ring $\mathcal{F}$ with
   $$\mathcal{N}(\mathbb{R}^N)|_X \;\subseteq\; \mathcal{F} \;\subseteq\; C(X, \mathbb{R})$$
   (covering global Nash, real-analytic $C^\omega$, smooth $C^\infty$, $C^k$, and continuous $C^0$ families of Kraus-rank-$\le r$ CPTP channels on $X$), $\mathcal{C}_w$ is realizable by an $\mathcal{F}$-family of CPTP channels **if and only if** $w = 1$ in a fixed finitely presented group $G_0$ with $\Sigma^0_1$-complete word problem. In particular, parameterized CPTP realizability is **$\Sigma^0_1$-hard** for every such $\mathcal{F}$ (and $\Sigma^0_1$-complete for Nash families).

**Proof.**
**(1)** Separating real and imaginary parts $K_\alpha = A_\alpha + i B_\alpha$ yields a finite real polynomial system $P(x, A, B) = 0$ over $\mathbb{Z}[x]$ in $2 r d^2$ real unknowns. By the automatic norm bound of Section 2.1, every pointwise solution satisfies $(A, B) \in [-1, 1]^{2 r d^2}$.
- For $\mathcal{F} \in \{\mathrm{SA}_{\mathrm{pw}, b}(X), B_b(X), B(X), \mathbb{R}^X\}$, piecewise-continuous semialgebraic selection (Measurable-vs.-Continuous Cliff Theorem 1.3(1)) gives solvability in $\mathcal{F}$ iff $\forall x \in X,\; \exists (A, B) \in [-1, 1]^{2 r d^2},\; P(x, A, B) = 0$, which is first-order in $\mathrm{RCF}$ and hence decidable by Tarski–Seidenberg.
- For $L^\infty(D, \mu)$: if $[J] \in L^\infty(D, M_{d^2}(\mathbb{C}))$ is a $\mu$-a.e. Kraus-rank-$\le r$ CPTP Choi family solving the constraints, then on a co-null set $D \setminus N$ each $J(x)$ admits a Kraus factorization $(A(x), B(x)) \in [-1, 1]^{2 r d^2}$ solving $P(x, A(x), B(x)) = 0$. Hence $E_1 := \{x \in D : \exists (A, B) \in [-1, 1]^{2 r d^2},\; P(x, A, B) = 0\}$ is dense in $D$. By compactness of $[-1, 1]^{2 r d^2}$, $E_1$ is closed in $D$, so $E_1 = D$. Conversely, if $E_1 = D$, piecewise-continuous semialgebraic selection produces $(A, B) \in \mathrm{SA}_{\mathrm{pw}, b}(D, [-1, 1]^{2 r d^2}) \subseteq L^\infty(D, \mu)^{2 r d^2}$ (giving both $L^\infty$ Kraus operators and an $L^\infty$ Choi matrix). Again $E_1 = D$ is first-order in $\mathrm{RCF}$, hence decidable.

**(2)** Immediate from companion-paper Theorem `D:t:real(2)` applied to the real polynomial system $P(x, A, B) = 0$.

**(3)** We explicitly verify uniform boundedness of the Nash-to-$C^0$ sandwich of companion-paper Theorem `D:t:real(1)` so that it embeds strictly inside the CPTP manifold at fixed dimension $d_0(X)$ and fixed Kraus rank $r \ge 3$.

Recall the fixed data from the proof of `D:t:real(1)`: a finitely presented group $G_0$ with $\Sigma^0_1$-complete word problem, its presentation complex $K \subset \mathbb{R}^5$ with regular neighborhoods $N_1 \subset \operatorname{int} N_2$ (both retracting onto $K$), a polynomial $g \in \mathbb{Z}[y_1, \dots, y_5]$ with $g > 0$ on $N_1$ and $g < 0$ on $\partial N_2$, the component $Y_0$ of $\{g > 0\}$ containing $N_1$, and on $X$ a closed $2$-disc $D \subset X$ with boundary circle $C = \{\nu'(x) = 0\}$ where $\nu' = (\nu'_1, \dots, \nu'_{N-1}) \in \mathbb{Q}[x]^{N-1}$ is a submersion along $C$ with fixed Nash tubular neighborhood $T = \{|\nu'(x)| \le \tau_0\}$ and nearest-point retraction $\pi_C \colon T \to C$. Fix constants $R_0, \rho_0, c_2 > 0$ (independent of $w$) such that $N_2 \subseteq \{|y| \le R_0\}$, $\mathrm{dist}(N_1, \complement Y_0) \ge \rho_0$, and $g(y) \ge c_2$ on $\{y : \mathrm{dist}(y, N_1) \le \rho_0/2\}$.

Given a word $w$ in $G_0$, compute $P_w \in \mathbb{Q}[x]^5$ with $P_w(C) \subseteq N_1$ representing $w$ on $C$ as in `D:t:real(1)`. Let $d_w := \lceil \deg(P_w)/2 \rceil + 1$, and compute an explicit integer $B_w \ge 2$ such that:
- $|P_w(x)| \le B_w (1 + |x|^2)^{d_w - 1}$ for all $x \in \mathbb{R}^N$;
- on the compact tube $\overline{T}$, the difference quotient $\tilde{\delta}(x)$ of $P_w(\pi_C(x)) - P_w(x)$ along $\nu'(x)$ satisfies $|\tilde{\delta}(x)| \le B_w$;
- outside $T$ (where $|\nu'(x)| \ge \tau_0 > 0$), $\frac{R_0 + |P_w(x)|}{|\nu'(x)|(1 + |x|^2)^{d_w}} \le B_w$ for all $x \in \mathbb{R}^N$.

Consider the rescaled system $\widetilde{\Sigma}_w$ in unknowns $F = (F_1, \dots, F_5)$, $H$, and $\widetilde{Q} = (\widetilde{Q}_{i, a})_{1 \le i \le N-1,\, 1 \le a \le 5}$:
$$(\star)\qquad g(F) H^2 = 1, \qquad F_a - \sum_{i=1}^{N-1} \nu'_i(x)(1 + |x|^2)^{d_w} \widetilde{Q}_{i, a} = P_{w, a}(x) \quad (1 \le a \le 5).$$
- **Soundness ($C^0$):** Any continuous solution $(F, H, \widetilde{Q})$ on $X$ satisfies $F(X) \subseteq \{g > 0\}$ and $F|_C = P_w|_C$, so $F|_D$ null-homotopes $P_w|_C$ in $Y_0$, forcing $w = 1$ in $G_0$.
- **Uniformly bounded global Nash completeness:** If $w = 1$ in $G_0$, because $N_1$ retracts onto $K$, there is a semialgebraic null-homotopy $h \colon D \to N_1$ extending $P_w|_C$ and equal to $P_w \circ \pi_C$ on a collar of $C$ in $D$. Composing with the semialgebraic retraction $r \colon \mathbb{R}^N \to D$ yields $\tilde{G} = h \circ r \colon \mathbb{R}^N \to N_1$ with $\tilde{G} - P_w = \nu' \cdot \tilde{\delta}$, where $|\tilde{\delta}(x)| \le B_w (1 + |x|^2)^{d_w}$ on all of $\mathbb{R}^N$. Thus $\tilde{q}(x) := \tilde{\delta}(x) / (1 + |x|^2)^{d_w}$ is continuous semialgebraic on $\mathbb{R}^N$ with $|\tilde{q}(x)| \le B_w$ everywhere. By Efroymson's approximation theorem, there exists a global Nash map $\widetilde{Q} \colon \mathbb{R}^N \to \mathbb{R}^{5(N-1)}$ with
  $$|\widetilde{Q}(x) - \tilde{q}(x)| < \frac{\min(1, \rho_0)}{2(1 + |\nu'(x)|)(1 + |x|^2)^{d_w}} \qquad \forall x \in \mathbb{R}^N.$$
  Then $F(x) := P_w(x) + \nu'(x)(1 + |x|^2)^{d_w} \widetilde{Q}(x)$ and $H(x) := g(F(x))^{-1/2}$ are global Nash on $\mathbb{R}^N$ and satisfy the **explicit uniform bounds** on all of $\mathbb{R}^N$:
  $$|F(x)| \le R_0 + \rho_0, \qquad |H(x)| \le c_2^{-1/2}, \qquad |\widetilde{Q}_{i, a}(x)| \le B_w + 1.$$

**Embedding $(\star)$ into Kraus-rank-$r$ CPTP channels at fixed dimension $d_0(X)$:**
Notice that $g(F) H^2 = 1$ is a **fixed** integer-coefficient polynomial equation (independent of $w$!). Compile $g(F) H^2 = 1$ into a fixed gate system $G_0$ (with $N_0$ variables, all bounded by a fixed constant $B_0$ whenever $|F| \le R_0 + \rho_0$ and $|H| \le c_2^{-1/2}$), and apply Lemma 2.2 to $G_0$ with bound $B_0$, yielding $M_0$ gadget vectors in $\mathbb{R}^2$ (of norm $\le 1/2$ using constant masks $a_i = C_0, \tau = M_0$, completely independent of $w$!).

To incorporate the $5(N - 1)$ unknowns $\widetilde{Q}_{i, a}$ (which appear **only** linearly in $(\star)$ and need no masking!), add $5(N - 1)$ carrier vectors $w_{\widetilde{Q}_{i, a}}(x) = \eta_w \delta_0 (1, \widetilde{Q}_{i, a}(x)) \in \mathbb{R}^2$ (enforced by $\langle w_1, w_{\widetilde{Q}_{i, a}} \rangle = \eta_w^2 \delta_0^2$, where $w_1 = \eta_w \delta_0 \hat{e}_1$). Set the **fixed** Hilbert space dimension
$$d_0(X) := r + M_0 + 5(N - 1) + 1$$
(independent of $w$!), and choose the computable rational scaling $\eta_w := \frac{1}{2(B_w + 2) d_0(X)} \in \mathbb{Q}_{>0}$.

In the CPTP constraints on $\Phi_x(|1\rangle\langle 1|)$, include all constant-coefficient frame, real-2D-subspace, and Gram constraints of Theorem 2.3 (scaled by $\eta_w^2$) for $G_0$, plus the $5$ **polynomial-observable** linear constraints encoding the second part of $(\star)$: since $F_a = a_{F_a} - b_{F_a}$ and $a_{F_a}, b_{F_a}, \widetilde{Q}_{i, a}$ are each $\eta_w^{-2} \delta_0^{-1} \operatorname{Re}\langle w_2, w_\bullet \rangle$, the identity
$$(a_{F_a}(x) - b_{F_a}(x)) - \sum_{i=1}^{N-1} \nu'_i(x)(1 + |x|^2)^{d_w} \widetilde{Q}_{i, a}(x) = P_{w, a}(x)$$
is a single linear constraint $\mathrm{Tr}(M_a(x) \Phi_x(|1\rangle\langle 1|)) = 2 \eta_w^2 \delta_0 P_{w, a}(x)$ with Hermitian polynomial observable
$$M_a(x) := H^+_{a_{F_a}, 2} - H^+_{b_{F_a}, 2} - \sum_{i=1}^{N-1} \nu'_i(x)(1 + |x|^2)^{d_w} H^+_{\widetilde{Q}_{i, a}, 2} \in M_{d_0(X)}(\mathbb{Q}[x])$$
(clearing denominators to $\mathbb{Z}[x]$).

- **Soundness ($C^0$):** Any continuous CPTP family $\Phi_x$ on $X$ satisfying $\mathcal{C}_w$ has continuous Choi matrix $J(\Phi_x)$; extracting the continuous functions $a_{F_a}(x), b_{F_a}(x), \widetilde{Q}_{i, a}(x)$ as entries $(\eta_w^2 \delta_0)^{-1} J(\Phi_x)_{(1, \bullet), (1, 2)}$ gives a continuous solution of $(\star)$ on $X$, hence $w = 1$ in $G_0$.
- **Completeness (global Nash):** If $w = 1$ in $G_0$, the global Nash solution $(F, H, \widetilde{Q})$ of $(\star)$ yields global Nash vectors $\mathbf{k}_{p, 1}(x)$ ($1 \le p \le d_0(X) - 1$) via Lemma 2.2(3) satisfying
  $$\sum_{p=1}^{d_0(X) - 1} \|\mathbf{k}_{p, 1}(x)\|^2 \le \eta_w^2\Big(r + M_0 + 5(N-1)(1 + (B_w + 1)^2)\Big) \le \frac{1}{4} \qquad \forall x \in \mathbb{R}^N.$$
  Hence $s(x) := 1 - \sum_{p=1}^{d_0(X) - 1} \|\mathbf{k}_{p, 1}(x)\|^2 \ge \frac{3}{4} > 0$ everywhere on $\mathbb{R}^N$. Because $s(x)$ is global Nash and strictly positive on $\mathbb{R}^N$, $\sqrt{s(x)}$ is **global Nash** on $\mathbb{R}^N$! Setting $\mathbf{k}_{d_0(X), 1}(x) := \sqrt{s(x)}\, \hat{e}_1$ and $\mathbf{k}_{p, b}(x) := \delta_{p, \pi(b)} \hat{e}_3$ ($b \ge 2$) as in Theorem 2.3 produces a **global Nash family** of Kraus-rank-$\le r$ CPTP channels on $\mathbb{R}^N$ (hence lying in every $\mathcal{F}$ with $\mathcal{N}(\mathbb{R}^N)|_X \subseteq \mathcal{F} \subseteq C(X, \mathbb{R})$) realizing $\mathcal{C}_w$. $\blacksquare$

---

## 3. Algebraic Statistics: Gaussian Factor Analysis & Correlation-Matrix Completion

### 3.1. Problem Formulation

In the $k$-factor **Gaussian factor-analysis model**, an $n \times n$ covariance matrix $\Sigma \in \mathbb{S}^n_+$ admits a decomposition
$$\Sigma = \Lambda \Lambda^{\mathsf T} + \Psi, \qquad \Lambda \in \mathbb{R}^{n \times k},\quad \Psi = \operatorname{diag}(\psi_1, \dots, \psi_n) \succeq 0.$$
Writing $\lambda_1, \dots, \lambda_n \in \mathbb{R}^k$ for the rows of $\Lambda$, we have $\Sigma_{ij} = \lambda_i \cdot \lambda_j$ for $i \neq j$ and $\Sigma_{ii} = \|\lambda_i\|^2 + \psi_i$ (so specifying $\Sigma_{ii} = \sigma_{ii}$ is equivalent to $\|\lambda_i\|^2 \le \sigma_{ii}$).

- **Partial Factor-Analysis Realizability $\mathrm{FA}_k(K)$** ($K \in \{\mathbb{R}, \mathbb{Q}\}$): Given a finite simple graph $G = ([n], E)$, off-diagonal covariances $\sigma_{ij} \in \mathbb{Q}$ ($\{i, j\} \in E$), and diagonal variances $\sigma_{ii} \in \mathbb{Q}$ ($i \in D \subseteq [n]$), decide whether there exist $\Lambda \in K^{n \times k}$ and $\Psi = \operatorname{diag}(\psi_1, \dots, \psi_n) \in K^n_{\ge 0}$ matching the specified entries of $\Lambda \Lambda^{\mathsf T} + \Psi$. (For $K = \mathbb{Q}$, we also consider $\mathrm{FA}_k^{\mathrm{cov}}(\mathbb{Q})$: existence of a rational covariance matrix $\Sigma \in \mathbb{S}^n(\mathbb{Q})_+$ admitting a real decomposition $\Sigma = \Lambda \Lambda^{\mathsf T} + \Psi$ with $\Lambda \in \mathbb{R}^{n \times k}$, $\Psi \succeq 0$ diagonal.)
- **Correlation-Matrix Factor Analysis $\mathrm{CorrFA}_k(K)$:** The restriction of $\mathrm{FA}_k(K)$ where $D = [n]$ and $\sigma_{ii} = 1$ for all $i \in [n]$ (i.e., $\|\lambda_i\|^2 \le 1$ for all $i$).

---

### 3.2. Exact $k = 1$ vs. $k \ge 2$ Complexity Transition

### Theorem 3.1 (Exact $k = 1$ vs. $k \ge 2$ Transition for Gaussian Factor Analysis) [`PROVED-MOD-CITED`]
1. **($k = 1$, single-factor model — Polynomial Time):** Both $\mathrm{FA}_1(K)$ and $\mathrm{CorrFA}_1(K)$ are decidable in **polynomial time** for both $K = \mathbb{R}$ and $K = \mathbb{Q}$ (and $\mathrm{FA}_1^{\mathrm{cov}}(\mathbb{Q}) \in \mathrm{P}$).
2. **($k \ge 2$, multi-factor models — Universality):** For every fixed $k \ge 2$:
   - $\mathrm{FA}_k(\mathbb{R})$ and $\mathrm{CorrFA}_k(\mathbb{R})$ are **$\exists\mathbb{R}$-complete**;
   - $\mathrm{FA}_k(\mathbb{Q})$, $\mathrm{CorrFA}_k(\mathbb{Q})$, $\mathrm{FA}_k^{\mathrm{cov}}(\mathbb{Q})$, and $\mathrm{CorrFA}_k^{\mathrm{cov}}(\mathbb{Q})$ are **$\Sigma^0_1$-complete** (modulo Bhargava–Burungale 2026).

**Proof.**
**(1) $k = 1$:** Let $E_{\mathrm{nz}} = \{\{i, j\} \in E : \sigma_{ij} \neq 0\}$, $E_0 = E \setminus E_{\mathrm{nz}}$, and let $V_{\mathrm{nz}}$ be the set of vertices incident to $E_{\mathrm{nz}}$. Every $i \in V_{\mathrm{nz}}$ must have $\lambda_i \neq 0$, whereas setting $\lambda_i = 0$ for all $i \notin V_{\mathrm{nz}}$ satisfies all incident $E_0$-edges and requires only $\sigma_{ii} \ge 0$ for $i \in D \setminus V_{\mathrm{nz}}$. Reject if any edge of $E_0$ has both endpoints in $V_{\mathrm{nz}}$ or if $\sigma_{ii} < 0$ for some $i \in D$.

Now process each connected component $C$ of $(V_{\mathrm{nz}}, E_{\mathrm{nz}})$ independently (all ratios along spanning trees have bit-length at most $n \cdot \max \log|\sigma_{uv}|$, hence polynomial):
- **Non-bipartite $C$:** Find an odd cycle $i_0 - i_1 - \dots - i_{2m} - i_0$. Then $q_0 := \lambda_{i_0}^2 = \frac{\sigma_{i_0 i_1}\sigma_{i_2 i_3}\cdots\sigma_{i_{2m} i_0}}{\sigma_{i_1 i_2}\cdots\sigma_{i_{2m-1} i_{2m}}} \in \mathbb{Q}^\times$ is uniquely determined. Check $q_0 > 0$ (and for $\mathrm{FA}_1(\mathbb{Q})$, check $q_0 \in (\mathbb{Q}^\times)^2$ via polynomial-time integer square root on numerator and denominator). Fixing a spanning tree from $i_0$ determines $\lambda_i / \lambda_{i_0} \in \mathbb{Q}^\times$ (at even distance) and $\lambda_i \lambda_{i_0} \in \mathbb{Q}^\times$ (at odd distance) for all $i \in C$, hence uniquely determines $\lambda_i^2 \in \mathbb{Q}_{>0}$ and all products $\lambda_i \lambda_j \in \mathbb{Q}^\times$. Verify every non-tree edge in $C$ and $\lambda_i^2 \le \sigma_{ii}$ for all $i \in C \cap D$.
- **Bipartite $C = A \sqcup B$:** Fix $i_0 \in A$ and treat $t := \lambda_{i_0}^2 > 0$ as a single free parameter. Along a spanning tree, every $i \in A$ has $\lambda_i = \alpha_i \lambda_{i_0}$ and every $j \in B$ has $\lambda_j = \beta_j / \lambda_{i_0}$ with $\alpha_i, \beta_j \in \mathbb{Q}^\times$. Verify $\alpha_i \beta_j = \sigma_{ij}$ on all non-tree edges. The diagonal constraints $\lambda_i^2 \le \sigma_{ii}$ reduce to $\sigma_{ii} > 0$ ($i \in C \cap D$) and
  $$L := \max_{j \in B \cap D} \frac{\beta_j^2}{\sigma_{jj}} \;\le\; \min_{i \in A \cap D} \frac{\sigma_{ii}}{\alpha_i^2} =: U$$
  (with $L = 0$ if $B \cap D = \emptyset$, $U = +\infty$ if $A \cap D = \emptyset$). Over $\mathbb{R}$ (and for $\mathrm{FA}_1^{\mathrm{cov}}(\mathbb{Q})$, since choosing any rational $t \in [L, U] \cap \mathbb{Q}_{>0}$ makes every entry of $\Lambda \Lambda^{\mathsf T}$ rational!), this holds iff $L \le U$. Over $\mathbb{Q}$ ($\Lambda \in \mathbb{Q}^{n \times 1}$), we additionally need $t \in (\mathbb{Q}_{>0})^2 \cap [L, U]$: if $L < U$, density of $(\mathbb{Q}_{>0})^2$ in $\mathbb{R}_{>0}$ guarantees existence; if $L = U$, check $L \in (\mathbb{Q}_{>0})^2$ in polynomial time.

**(2) $k \ge 2$:** Membership in $\exists\mathbb{R}$ (over $\mathbb{R}$) is immediate by writing $\psi_i = t_i^2$. Over $\mathbb{Q}$, membership in $\Sigma^0_1$ holds for $\mathrm{FA}_k(\mathbb{Q})$ and $\mathrm{CorrFA}_k(\mathbb{Q})$ by enumerating $\Lambda \in \mathbb{Q}^{n \times k}$ and $\Psi \in \mathbb{Q}^n_{\ge 0}$, and for $\mathrm{FA}_k^{\mathrm{cov}}(\mathbb{Q})$ and $\mathrm{CorrFA}_k^{\mathrm{cov}}(\mathbb{Q})$ by enumerating $\Sigma \in \mathbb{S}^n(\mathbb{Q})$ and applying Tarski–Seidenberg to decide the $\mathrm{RCF}$ sentence $\exists \Lambda \in \mathbb{R}^{n \times k},\, \exists \psi \in \mathbb{R}_{\ge 0}^n,\, \Sigma = \Lambda\Lambda^{\mathsf T} + \operatorname{diag}(\psi)$.

For hardness, it suffices to reduce $\mathrm{H10}_{[-1,1]}(K)$ ($K \in \{\mathbb{R}, \mathbb{Q}\}$, Lemma 2.1) to $\mathrm{CorrFA}_k(K)$ (and $\mathrm{CorrFA}_k^{\mathrm{cov}}(\mathbb{Q})$). Apply Lemma 2.2 (with $B = 2$) to obtain the bounded rank-$2$ Euclidean Gram instance in $M$ gadget vectors $u_1, \dots, u_M \in K^2$ with $\|u_p\|^2 \le 1/4$ and frame vectors $e_1, e_2$ ($e_\alpha \cdot e_\beta = \delta_0^2 \delta_{\alpha\beta}$).

Construct a $\mathrm{CorrFA}_k$ instance ($\sigma_{ii} = 1$ for all $i$) with:
- **$2k$ frame vertices** $f_1, f'_1, \dots, f_k, f'_k$ with off-diagonal constraints:
  $$f_\alpha \cdot f'_\alpha = 1 \quad (1 \le \alpha \le k), \qquad f_\alpha \cdot f_\beta = 0 \quad (1 \le \alpha < \beta \le k).$$
- **$M$ gadget vertices** $v_1, \dots, v_M$ with off-diagonal constraints:
  $$v_p \cdot f_\alpha = 0 \quad (3 \le \alpha \le k),$$
  together with every dot-product equation $v_p \cdot v_q = c_{pq}$ (and $v_p \cdot f_\alpha = \delta_0^{-1} c_{p, \alpha}$ for $\alpha \in \{1, 2\}$) from Lemma 2.2.

*Soundness:* In any real solution $\lambda_i \in \mathbb{R}^k$ with $\|\lambda_i\|^2 \le 1$, Cauchy–Schwarz on $1 = f_\alpha \cdot f'_\alpha \le \|f_\alpha\| \|f'_\alpha\| \le 1$ forces $\|f_\alpha\| = 1$ and $f_\alpha = f'_\alpha$ for every $1 \le \alpha \le k$. Combined with $f_\alpha \cdot f_\beta = 0$ ($\alpha \neq \beta$), $(f_1, \dots, f_k)$ is an **orthonormal basis of $\mathbb{R}^k$**! For each $p \in \{1, \dots, M\}$, $v_p \cdot f_\alpha = 0$ ($\alpha \ge 3$) forces $v_p \in \operatorname{span}_{\mathbb{R}}(f_1, f_2)$, so $(v_p \cdot f_1, v_p \cdot f_2) \in \mathbb{R}^2$ solves Lemma 2.2 (and hence $G$ and $F$ in $\mathbb{R}$). Moreover, if $\Sigma = \Lambda\Lambda^{\mathsf T} + \Psi \in \mathbb{S}^n(\mathbb{Q})_+$ (even for $\mathrm{CorrFA}_k^{\mathrm{cov}}(\mathbb{Q})$!), every off-diagonal entry $v_p \cdot f_\alpha = \Sigma_{v_p, f_\alpha}$ lies in $\mathbb{Q}$, so $(v_p \cdot f_1, v_p \cdot f_2) \in \mathbb{Q}^2$, giving a solution to $F$ in $\mathbb{Q}$!

*Completeness:* Given a solution $u_1, \dots, u_M \in K^2$ ($K = \mathbb{R}$ or $\mathbb{Q}$) of Lemma 2.2 with $\|u_p\|^2 \le 1/4$, let $f_\alpha = f'_\alpha = \hat{e}_\alpha \in K^k$ be the standard orthonormal basis of $K^k$ (with $\psi_{f_\alpha} = \psi_{f'_\alpha} = 0$), and set $v_p = u_{p, 1} \hat{e}_1 + u_{p, 2} \hat{e}_2 \in K^k$ with $\psi_{v_p} := 1 - \|u_p\|^2 \in [\frac{3}{4}, 1] \cap K$. Every specified entry matches, $\Lambda \in K^{n \times k}$, and $\Psi \succeq 0$ is diagonal over $K$. $\blacksquare$

---

### 3.3. Parameterized Factor-Analysis Dimension & Continuity Dichotomy

### Theorem 3.2 (Parameterized Factor-Analysis Dimension & Continuity Dichotomy) [`PROVED-MOD-CITED`]
Fix any factor rank $k \ge 2$ and any nonempty semialgebraic set $X \subseteq \mathbb{R}^N$ whose Zariski closure is defined over $\mathbb{R}_{\mathrm{alg}}$. Consider parameterized Correlation-Matrix Factor Analysis $\mathrm{CorrFA}_k$ (with polynomial off-diagonal constraints $\sigma_{ij}(x) \in \mathbb{Z}[x]$ and $\sigma_{ii}(x) = 1$, or more generally polynomial linear combinations of off-diagonal entries $\sum_{\{i,j\}} a_{ij}(x) \Sigma_{ij}(x) = b(x)$).
1. **(Measurable / $L^\infty$ Cliff — Decidable in Every Dimension $N \ge 1$):**
   For $\mathcal{F} \in \{\mathrm{SA}_{\mathrm{pw}, b}(X), B_b(X), B(X), \mathbb{R}^X\}$ and (on any nonempty bounded semialgebraic open $D \subseteq \mathbb{R}^N$ defined over $\mathbb{R}_{\mathrm{alg}}$) for $L^\infty(D, \mu)$, parameterized $\mathrm{CorrFA}_k$ realizability is **decidable** for every $N \ge 1$.
2. **(1-Dimensional Curves — Decidable):**
   If $\dim X \le 1$ and $X$ is a real algebraic curve, parameterized $\mathrm{CorrFA}_k$ (and $\mathrm{FA}_k$) realizability is **decidable** for $\mathcal{F} \in \{C^0(X), C^k(X), C^\infty(X), C^\omega(X), \mathcal{N}(X)\}$ (and for $C^0(X)$ on every semialgebraic $X$ of dimension $\le 1$).
3. **(Dimension $\ge 2$ — $\Sigma^0_1$-Hard at Fixed Dimension $n_0(X)$):**
   If $\dim X \ge 2$, there exists a fixed matrix dimension $n = n_0(X)$ (independent of $w$) such that for **every** ring $\mathcal{F}$ with $\mathcal{N}(\mathbb{R}^N)|_X \subseteq \mathcal{F} \subseteq C(X, \mathbb{R})$, parameterized $\mathrm{CorrFA}_k$ realizability (with polynomial linear constraints on off-diagonal covariances, or directly with individual polynomial off-diagonal entries $\sigma_{ij}(x) \in \mathbb{Q}[x]$ when $X$ is compact!) is **$\Sigma^0_1$-hard** (and $\Sigma^0_1$-complete for Nash families).

**Proof.**
**(1)** Writing $\psi_i = t_i^2$, the constraints $\|\lambda_i(x)\|^2 + t_i(x)^2 = 1$ automatically bound every unknown $(\lambda_i(x), t_i(x)) \in [-1, 1]^{k+1}$ everywhere on $X$. Decidability for $B(X), B_b(X), \mathrm{SA}_{\mathrm{pw}, b}(X), L^\infty(D, \mu)$ follows identically to Theorem 2.4(1) via piecewise-continuous semialgebraic selection and Tarski–Seidenberg.

**(2)** Immediate from companion-paper Theorem `D:t:real(2)`.

**(3)** Embed the uniformly bounded Nash-to-$C^0$ system $(\star)$ from the proof of Theorem 2.4(3) into $\mathrm{CorrFA}_k$ exactly as in Theorem 3.1(2):
- Use the fixed $2k$ frame vertices $f_\alpha, f'_\alpha$ ($f_\alpha \cdot f'_\alpha = 1$, $f_\alpha \cdot f_\beta = 0$) and the fixed $M_0$ gadget vertices for $g(F) H^2 = 1$ (from Lemma 2.2(3) with constant masks $a_i = C_0, \tau = M_0$, giving $\|v_p(x)\|^2 \le 1/4$ on all of $\mathbb{R}^N$).
- Add $5(N - 1)$ carrier vertices $v_{\widetilde{Q}_{i, a}}(x) = \gamma_w (1, \widetilde{Q}_{i, a}(x), 0, \dots, 0)$ (enforced by $v_{\widetilde{Q}_{i, a}} \cdot f_1 = \gamma_w$, $v_{\widetilde{Q}_{i, a}} \cdot f_\alpha = 0$ for $\alpha \ge 3$), where $\gamma_w := \frac{1}{2(B_w + 2)}$ ensures $\|v_{\widetilde{Q}_{i, a}}(x)\|^2 \le \frac{1}{4}$ on all of $\mathbb{R}^N$.
- The $5$ linear constraints $F_a(x) - \sum_i \nu'_i(x)(1 + |x|^2)^{d_w} \widetilde{Q}_{i, a}(x) = P_{w, a}(x)$ are polynomial linear combinations of the off-diagonal covariances $\Sigma_{a_{F_a}, f_2}, \Sigma_{b_{F_a}, f_2}, \Sigma_{\widetilde{Q}_{i, a}, f_2}$. (When $X$ is compact, every polynomial $P_{w, a}(x)$ and $\nu'_i(x)$ is bounded on $X$ by an explicit constant $K_w$, so $(\star)$ can be compiled directly into individual off-diagonal entry constraints $\Sigma_{ij}(x) = \sigma_{ij}(x)$ via Lemma 2.2(3) with scaling $\delta_w = (10 M_w)^{-1}$!)
- In every Nash solution on $\mathbb{R}^N$, $\|v_p(x)\|^2 \le \frac{1}{4}$ for every gadget/carrier vertex $p$, so $\psi_p(x) := 1 - \|v_p(x)\|^2 \ge \frac{3}{4} > 0$ (and its square root $t_p(x) = \sqrt{\psi_p(x)}$) is **global Nash** on $\mathbb{R}^N$, while $\psi_{f_\alpha} = \psi_{f'_\alpha} = 0$. Soundness for $C(X, \mathbb{R})$ and completeness for $\mathcal{N}(\mathbb{R}^N)|_X$ follow verbatim as in Theorem 2.4(3). $\blacksquare$

---

## 4. Open Problems

> **Open Problem 4.1 (Remaining Low-Cardinality and Integer Rank-2 Walls)** [`OPEN`]
> 1. Theorem 1.3 establishes $\mathrm{TN}_2(K) = \mathrm{MC}_2(K) \equiv_{\mathrm{m}} \mathrm{H10}(K)$ for every field $K$ with $|K| \ge 7$. What is the complexity of $\mathrm{TN}_2(\mathbb{F}_q)$ for the four remaining small finite fields $q \in \{2, 3, 4, 5\}$?
> 2. Over $\mathbb{Z}$, $\mathbb{Z}^\times = \{\pm 1\}$ has no element $y$ with both $y$ and $1 - y$ units. Is $\mathrm{TN}_2(\mathbb{Z}) = \mathrm{MC}_2(\mathbb{Z})$ decidable or $\Sigma^0_1$-complete?

> **Open Problem 4.2 (Minimal Kraus-Rank Thresholds for CPTP Channels)** [`OPEN`]
> 1. Theorem 2.3–2.4 establish $\exists\mathbb{R}$-completeness and the $\dim X \ge 2$ continuity cliff for CPTP channels at Kraus rank $r \ge 3$ (and $\Sigma^0_1$-completeness over $\mathbb{Q}$ at $r \ge 5$). Are $\mathrm{CPTP}_{d, r}(\mathbb{C})$ and parameterized $\mathrm{CPTP}_{d, r}$ over $\dim X \ge 2$ already $\exists\mathbb{R}$-complete / $\Sigma^0_1$-hard at Kraus rank $r = 1$ (unitary channels) and $r = 2$ (qubit-environment channels), and are $\mathrm{CPTP}_{d, r}^{\mathrm{Choi}}(\mathbb{Q})$ and $\mathrm{CPTP}_{d, r}^{\mathrm{Kraus}}(\mathbb{Q})$ already $\Sigma^0_1$-complete at $r \in \{2, 3, 4\}$?
> 2. For **compact** $X$ of dimension $\ge 2$, Theorem 3.2(3) uses only individual off-diagonal covariance entries $\sigma_{ij}(x)$; for **non-compact** $X$ (such as $\mathbb{R}^2$), can the linear combination of off-diagonal entries in Theorem 3.2(3) be eliminated in favor of individual polynomial entries $\sigma_{ij}(x) \in \mathbb{Z}[x]$ (without rational denominators)?
