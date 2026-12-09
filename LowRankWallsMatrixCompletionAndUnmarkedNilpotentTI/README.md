# Low-Rank Matrix Completion, Unmarked Nilpotent and Gorenstein TI-Completeness, the $(4,4)$ Incidence Wall, and Universal Number-Field Unit Detectors

This package resolves four sharp boundary walls across algebraic decidability, tensor isomorphism, incidence geometry, and arithmetic geometry:

1. **Rank-2 Partial Matrix Completion and Split-Signature $(2,2)$ Distance Geometry:** We break the rank-$2$ wall (`J:t:tau`, `J:c:mc3`, `J:q:semi(1)`) uniformly over **every** infinite field $K$ (of any characteristic, including $\operatorname{char}(K) = 2$) and more generally over **every** commutative local ring $(R, \mathfrak{m})$ with infinite residue field, proving uniform polynomial-time many-one equivalences
   $$\mathrm{Dist}_{Q_{(2,2)}}(R; \mathbf{c}) \equiv_{\mathrm{m}} \mathrm{MC}_2(R; \mathbf{c}) \equiv_{\mathrm{m}} \mathrm{H10}(R; \mathbf{c}).$$
   Over every infinite field $K$, this pins the exact rank threshold of $\mathrm{MC}_k(K)$ between $k = 1$ (uniformly in $\mathrm{P}$, independent of $K$) and $k = 2$ (uniformly $\mathrm{H10}(K)$-complete), and pinpoints the exact unit-group obstruction separating $\mathrm{MC}_2(\mathbb{Z})$ from $\mathrm{MC}_2(\mathbb{Q})$.
2. **Characteristic-Free Unmarked $\mathrm{TI}$-Completeness for 2-Step Nilpotent Lie Algebras and Socle-Degree-3 Gorenstein Algebras:** We prove self-contained, characteristic-free (including $\operatorname{char}(K) = 2$ and $K = \mathbb{F}_2$) unmarked $\mathrm{TI}$-completeness for:
   - finite-dimensional $2$-step nilpotent Lie algebras (with strictly alternating bracket $[x,x] = 0$), and
   - finite-dimensional standard-graded commutative local Gorenstein (Poincaré duality) algebras of socle degree $3$ (via Nagata idealization of radical-cube-zero padded algebras), together with Morita, derived Morita, and formal Poincaré duality DGA quasi-isomorphism consequences.
3. **Breaking the $(4,4)$ Incidence Wall:** Replacing the $5$-point multiplication line of `E:t:four` with a Menelaus triangle gadget, we sharpen `E:t:four` from $(\Delta, \lambda) = (4, 5)$ to **$(\Delta, \lambda) = (4, 4)$** uniformly over every infinite field $K$ in every characteristic, partially resolving `E:q:33`.
4. **Universal Number-Field Unit Detectors and Smooth Principal-Open Localization:** We give an exact classification of degree-$1$ unit detectors (existing iff $\mathcal{O}_K^\times$ is finite) and prove that **every** number field $K$—including mixed-signature fields such as $\mathbb{Q}(\sqrt[3]{2})$—admits a degree-$3$ integer-coefficient unit detector $h(T) = 1 + N_K^3 T^3 \in \mathbb{Z}[T]$ satisfying $h(t) \in \mathcal{O}_K^\times \iff t = 0$. Consequently, deciding the existence of $\mathcal{O}_K$-points on smooth principal opens $D(H) \subset \mathbb{A}^m_{\mathcal{O}_K}$ (with nonempty, smooth, geometrically integral, rational fibres over every prime of $\operatorname{Spec} \mathcal{O}_K$) is $1$-complete for **every** number field $K$.

Status tags: `PROVED` (complete self-contained proof here), `PROVED-MOD-CITED` (proved here modulo explicitly named published theorems or companion-paper results), `OPEN` (unresolved problem with documented obstruction).

---

## 1. Rank-2 Partial Matrix Completion and Split-Signature $(2,2)$ Distance Geometry

For a commutative unital ring $R$ and a finite (possibly empty) tuple of constants $\mathbf{c}$ in $R$, recall from companion-paper Corollary `J:c:mc3` that $\mathrm{MC}_k(R; \mathbf{c})$ is the decision problem: given a finite bipartite graph $G = (I, J, E)$ and edge labels $c_{ij} \in \mathbb{Z}[\mathbf{c}]$ for $(i, j) \in E$, decide whether there exist vectors $u_i \in R^k$ ($i \in I$) and $v_j \in R^k$ ($j \in J$) such that
$$u_i \cdot v_j = c_{ij} \qquad \text{for all } (i, j) \in E$$
(each pair $(i, j)$ appearing at most once). Similarly, let $Q_{(2,2)} \colon R^4 \to R$ be the split hyperbolic quadratic form of Witt index $2$,
$$Q_{(2,2)}(x_1, x_2, y_1, y_2) := x_1 y_1 + x_2 y_2,$$
which over any ring with $2 \in R^\times$ is equivalent to $a_1^2 + a_2^2 - b_1^2 - b_2^2$ (signature $(2,2)$ over $\mathbb{R}$), and remains nondegenerate in characteristic $2$. Let $\mathrm{Dist}_{Q_{(2,2)}}(R; \mathbf{c})$ be the decision problem: given a finite simple graph $(V, E)$ and edge labels $d_{ij} \in \mathbb{Z}[\mathbf{c}]$, decide whether there exist points $P_i \in R^4$ ($i \in V$) such that $Q_{(2,2)}(P_i - P_j) = d_{ij}$ for all $\{i, j\} \in E$.

### Lemma 1.1 (Rank-2 Arithmetic Gadgets over Commutative Rings) [`PROVED`]
Let $R$ be an arbitrary commutative unital ring (of any characteristic, including $\operatorname{char}(R) = 2$). Introduce frame unknowns $e_1, e_2$ (left) and $f_1, f_2$ (right) with $e_a \cdot f_b = \delta_{ab}$ ($a, b \in \{1, 2\}$), together with constant left vectors $e_{12}, e_{1,-1}$ specified by $e_{12} \cdot f_1 = 1$, $e_{12} \cdot f_2 = 1$, $e_{1,-1} \cdot f_1 = 1$, $e_{1,-1} \cdot f_2 = -1$. After normalizing the invertible frame $E^{\mathsf T} F = I_2$ via $u \mapsto E^{-1} u$, $v \mapsto E^{\mathsf T} v$ so that $e_1 = f_1 = (1, 0)$, $e_2 = f_2 = (0, 1)$, $e_{12} = (1, 1)$, and $e_{1,-1} = (1, -1)$, represent each scalar variable $v \in R$ by a left carrier $L_v = (1, v)$ (enforced by $L_v \cdot f_1 = 1$). Using fresh auxiliary vectors per gadget (so no pair $(i, j)$ is ever repeated):

1. **Copy ($v = w$):** For distinct carriers $L_v, L_w$, a fresh right vector $R$ with $e_2 \cdot R = 1$, $L_v \cdot R = 0$, $L_w \cdot R = 0$ forces $v = w$, and is satisfiable whenever $v = w$.
2. **Difference-equals-constant ($a - b = c$):** For distinct carriers $L_a, L_b$ and $c \in \mathbb{Z}[\mathbf{c}]$, a fresh right vector $R$ with $e_2 \cdot R = 1$, $L_b \cdot R = 0$, $L_a \cdot R = c$ forces $a - b = c$, and is satisfiable whenever $a - b = c$.
3. **Product ($x = yz$):** Fresh left vectors $L'_y, U$ and fresh right vectors $R_1, R_s, R_2, R_z$ subject to
   $$\begin{aligned}
   &e_1 \cdot R_1 = 0,\quad L_x \cdot R_1 = 1,\quad U \cdot R_1 = 1, \\
   &L'_y \cdot f_2 = 1,\quad e_{12} \cdot R_s = 0,\quad L_y \cdot R_s = 1,\quad L'_y \cdot R_s = -1, \\
   &e_2 \cdot R_2 = 0,\quad L'_y \cdot R_2 = 1,\quad U \cdot R_2 = 1, \\
   &e_2 \cdot R_z = 1,\quad L_z \cdot R_z = 0,\quad U \cdot R_z = 0
   \end{aligned}$$
   force $x = yz$ in every solution; conversely, they are satisfiable whenever $x = yz$ and $x, y, 1 - y \in R^\times$.
4. **Sum ($x + y = z$):** Fresh left vectors $L'_y, U, L_{z-1}$ and fresh right vectors $R_1, R_s, R_2, R_t, R_z^*$ subject to the first three lines of (3) (fixing $U = (y, x)$) together with
   $$\begin{aligned}
   &L_{z-1} \cdot f_1 = 1,\quad e_2 \cdot R_t = 1,\quad L_z \cdot R_t = 0,\quad L_{z-1} \cdot R_t = -1, \\
   &e_{1,-1} \cdot R_z^* = 0,\quad L_{z-1} \cdot R_z^* = 1,\quad U \cdot R_z^* = 1
   \end{aligned}$$
   force $x + y = z$ in every solution; conversely, they are satisfiable whenever $x + y = z$ and $x, y, 1 - y, z \in R^\times$.

**Proof.**
Since $E^{\mathsf T} F = I_2$, $\det(E)\det(F) = 1$, so $E \in \mathrm{GL}_2(R)$; replacing $u \mapsto E^{-1} u$ and $v \mapsto E^{\mathsf T} v$ preserves all pairings $u \cdot v$ and makes $E = F = I_2$.

(1) $e_2 \cdot R = 1$ gives $R = (r_1, 1)$; $L_v \cdot R = L_w \cdot R = 0$ gives $r_1 + v = 0 = r_1 + w$, hence $v = w$ (conversely take $R = (-v, 1)$).

(2) $e_2 \cdot R = 1$ and $L_b \cdot R = 0$ give $R = (-b, 1)$, and $L_a \cdot R = c$ gives $a - b = c$ (conversely take $R = (-b, 1)$).

(3) Write $U = (u_1, u_2)$. From $e_1 \cdot R_1 = 0$ we get $R_1 = (0, d_1)$; then $L_x \cdot R_1 = 1$ gives $x d_1 = 1$ (so $d_1 \in R^\times$ with $d_1^{-1} = x$), and $U \cdot R_1 = 1$ gives $u_2 d_1 = 1$, forcing $u_2 = x$. Next, $L'_y \cdot f_2 = 1$ gives $L'_y = (y', 1)$, and $e_{12} \cdot R_s = 0$ gives $R_s = (r, -r)$. Then $L_y \cdot R_s = 1$ gives $r(1 - y) = 1$ (so $r \in R^\times$), while $L'_y \cdot R_s = -1$ gives $r(y' - 1) = -1$, i.e., $r(1 - y') = 1$. Subtracting yields $r(y' - y) = 0$, and multiplying by $r^{-1}$ forces $y' = y$ (this holds identically when $2 = 0$ in $R$, where $-1 = 1$ and $r(1+y) = 1 = r(1+y')$). Next, $e_2 \cdot R_2 = 0$ gives $R_2 = (c_2, 0)$; $L'_y \cdot R_2 = 1$ gives $y c_2 = 1$, and $U \cdot R_2 = 1$ gives $u_1 c_2 = 1$, forcing $u_1 = y$. Thus $U = (y, x)$. Finally, $e_2 \cdot R_z = 1$ and $L_z \cdot R_z = 0$ give $R_z = (-z, 1)$, so $U \cdot R_z = 0$ gives $-yz + x = 0$, i.e., $x = yz$. Conversely, when $x = yz$ and $x, y, 1 - y \in R^\times$, setting $R_1 = (0, x^{-1})$, $R_s = ((1-y)^{-1}, -(1-y)^{-1})$, $L'_y = (y, 1)$, $R_2 = (y^{-1}, 0)$, $U = (y, x)$, and $R_z = (-z, 1)$ satisfies all equations.

(4) As in (3), the first three lines force $U = (y, x)$. From $L_{z-1} \cdot f_1 = 1$ we get $L_{z-1} = (1, w)$; from $e_2 \cdot R_t = 1$ and $L_z \cdot R_t = 0$ we get $R_t = (-z, 1)$; and $L_{z-1} \cdot R_t = -1$ gives $-z + w = -1$, so $L_{z-1} = (1, z - 1)$. From $e_{1,-1} \cdot R_z^* = 0$ we get $R_z^* = (d, d)$ (in every characteristic, including $\operatorname{char}(R) = 2$, where $r_1 + r_2 = 0 \implies r_1 = r_2$). Then $L_{z-1} \cdot R_z^* = 1$ gives $(1 + z - 1)d = z d = 1$ (so $d = z^{-1} \in R^\times$), and $U \cdot R_z^* = 1$ gives $(y + x)d = 1$, forcing $x + y = z$. Conversely, when $x + y = z$ and $x, y, 1 - y, z \in R^\times$, setting $L_{z-1} = (1, z-1)$, $R_t = (-z, 1)$, and $R_z^* = (z^{-1}, z^{-1})$ satisfies all equations. In every gadget, all auxiliary vectors are fresh and distinct, so no left-right pair $(i, j)$ is used more than once. $\blacksquare$

### Theorem 1.2 (Universal Rank-2 Matrix Completion over Infinite Fields and Local Rings) [`PROVED`]
Let $R$ be either an **arbitrary infinite field** $K$ (of any characteristic, including $\operatorname{char}(K) = 2$) or an **arbitrary commutative local ring** $(R, \mathfrak{m})$ with infinite residue field $k = R/\mathfrak{m}$, and let $\mathbf{c}$ be any finite tuple of constants in $R$. Then there are uniform, $R$-independent polynomial-time many-one reductions
$$\mathrm{MC}_2(R; \mathbf{c}) \equiv_{\mathrm{m}} \mathrm{H10}(R; \mathbf{c}).$$

**Proof.**
The reduction $\mathrm{MC}_2(R; \mathbf{c}) \le_{\mathrm{m}} \mathrm{H10}(R; \mathbf{c})$ is immediate by expanding the dot products $u_{i,1} v_{j,1} + u_{i,2} v_{j,2} = c_{ij}$.

For $\mathrm{H10}(R; \mathbf{c}) \le_{\mathrm{m}} \mathrm{MC}_2(R; \mathbf{c})$, let $F$ be a finite system of polynomial equations over $\mathbb{Z}[\mathbf{c}]$. In polynomial time, rewrite $F$ into an equivalent gate system $G$ in unknowns $x_1, \dots, x_N$, where each gate has one of the three forms:
- constant gate $x_i = c$ ($c \in \mathbb{Z}[\mathbf{c}]$),
- addition gate $x_i + x_j = x_k$,
- multiplication gate $x_i x_j = x_k$.

Introduce masked unknowns $a_1, \dots, a_N, b_1, \dots, b_N$ (intended to represent $x_i = a_i - b_i$) and one fresh masking unknown $\tau_g$ for each addition or multiplication gate $g$. Construct the $\mathrm{MC}_2$ instance $M_F$ using the frame and constant vectors of Lemma 1.1, one left carrier $L_v$ for each variable $v$, and:
- For each constant gate $x_i = c$: apply Lemma 1.1(2) to enforce $a_i - b_i = c$.
- For each addition gate $g \colon x_i + x_j = x_k$: introduce fresh running-sum variables $s_{g,1}, \dots, s_{g,6}$ and apply Lemma 1.1(4) (Sum) and Lemma 1.1(1) (Copy) to enforce
  $$s_{g,1} = \tau_g + a_i,\quad s_{g,2} + b_i = s_{g,1},\quad s_{g,3} = s_{g,2} + a_j,\quad s_{g,4} + b_j = s_{g,3},\quad s_{g,5} + a_k = s_{g,4},\quad s_{g,6} = s_{g,5} + b_k,\quad s_{g,6} = \tau_g.$$
- For each multiplication gate $g \colon x_i x_j = x_k$: introduce fresh product variables $p_{g,1}, \dots, p_{g,4}$ and running-sum variables $s_{g,1}, \dots, s_{g,6}$, and apply Lemma 1.1(3) (Product), Lemma 1.1(4) (Sum), and Lemma 1.1(1) (Copy) to enforce
  $$p_{g,1} = a_i a_j,\quad p_{g,2} = a_i b_j,\quad p_{g,3} = b_i a_j,\quad p_{g,4} = b_i b_j,$$
  $$s_{g,1} = \tau_g + p_{g,1},\quad s_{g,2} + p_{g,2} = s_{g,1},\quad s_{g,3} + p_{g,3} = s_{g,2},\quad s_{g,4} = s_{g,3} + p_{g,4},\quad s_{g,5} + a_k = s_{g,4},\quad s_{g,6} = s_{g,5} + b_k,\quad s_{g,6} = \tau_g.$$

Clearly $F \mapsto M_F$ is computable in polynomial time, independent of $R$, and uses every left-right pair at most once.

**Soundness:** Suppose $M_F$ has a solution in $R^2$. After normalizing the frame, each carrier $L_v = (1, v)$ yields an element $v \in R$, and Lemma 1.1 guarantees that all masked equations hold in $R$. Set $x_i := a_i - b_i \in R$. For each constant gate, $x_i = a_i - b_i = c$. For each addition gate $g$, summing the six running-sum identities gives $s_{g,6} = \tau_g + (a_i - b_i) + (a_j - b_j) - (a_k - b_k)$; since $s_{g,6} = \tau_g$, cancelling $\tau_g$ yields $x_i + x_j = x_k$. For each multiplication gate $g$, summing the six running-sum identities gives $s_{g,6} = \tau_g + (a_i - b_i)(a_j - b_j) - (a_k - b_k)$; cancelling $\tau_g$ yields $x_i x_j = x_k$. Hence $x$ solves $G$ (and $F$) in $R$.

**Completeness:** Suppose $G$ has a solution $\xi = (\xi_1, \dots, \xi_N) \in R^N$. Let $k = R/\mathfrak{m}$ be the residue field of $R$ (when $R = K$ is a field, $\mathfrak{m} = 0$ and $k = K$), and write $\bar{r} \in k$ for the reduction of $r \in R$ modulo $\mathfrak{m}$. Treat $(a_1, \dots, a_N, (\tau_g)_g)$ as indeterminates over $R$ and set $b_i := a_i - \xi_i$. Then every intermediate variable $v$ of the masked system is a polynomial $P_v(a, \tau) \in R[a, \tau]$ whose reduction $\overline{P}_v(a, \tau) \in k[a, \tau]$ is **nonconstant**:
- $\overline{P}_{a_i} = a_i$ and $\overline{P}_{b_i} = a_i - \bar{\xi}_i$ have degree $1$ in $a_i$;
- each product polynomial $\overline{P}_{p_{g,r}}$ has degree-$2$ homogeneous leading part $a_i a_j \neq 0$;
- each running-sum polynomial $\overline{P}_{s_{g,r}}$ has the form $\tau_g + Q_{g,r}(a)$ with $Q_{g,r}$ independent of $\tau_g$, hence has degree $1$ in $\tau_g$ with leading coefficient $1$.

Therefore, for every masked variable $v$, the polynomial $\overline{P}_v(a, \tau)(\overline{P}_v(a, \tau) - 1) \in k[a, \tau]$ is nonzero. Because $k$ is an infinite field, a finite product of nonzero polynomials in $k[a, \tau]$ does not vanish identically on $k^{N + M}$ (where $M$ is the number of addition/multiplication gates). Choose $(\bar{a}, \bar{\tau}) \in k^{N + M}$ where $\overline{P}_v(\bar{a}, \bar{\tau}) \notin \{0, 1\}$ for every $v$, and lift arbitrarily to $(a, \tau) \in R^{N + M}$, setting $b_i = a_i - \xi_i \in R$. Then for every masked variable $v$, both $v$ and $1 - v$ have nonzero image in $k = R/\mathfrak{m}$; since $(R, \mathfrak{m})$ is local, $v \in R^\times$ and $1 - v \in R^\times$. Moreover $s_{g,6} = \tau_g$ holds identically because $\xi$ solves $G$. By Lemma 1.1, every gadget is satisfiable in $R^2$, yielding a solution to $M_F$. $\blacksquare$

### Theorem 1.3 (Split-Signature $(2,2)$ Distance Geometry Reduction and Universality) [`PROVED`]
1. For **every** commutative unital ring $R$ (of any characteristic, including $\operatorname{char}(R) = 2$) and any finite tuple $\mathbf{c}$ in $R$, there is a uniform, $R$-independent polynomial-time many-one reduction
   $$\mathrm{MC}_2(R; \mathbf{c}) \le_{\mathrm{m}} \mathrm{Dist}_{Q_{(2,2)}}(R; \mathbf{c}).$$
2. Consequently, for every infinite field $K$ (of any characteristic) and every commutative local ring $(R, \mathfrak{m})$ with infinite residue field,
   $$\mathrm{Dist}_{Q_{(2,2)}}(R; \mathbf{c}) \equiv_{\mathrm{m}} \mathrm{MC}_2(R; \mathbf{c}) \equiv_{\mathrm{m}} \mathrm{H10}(R; \mathbf{c})$$
   via uniform, $R$-independent polynomial-time reductions.

**Proof.**
(1) Let $B(X, Y) := Q_{(2,2)}(X) + Q_{(2,2)}(Y) - Q_{(2,2)}(X - Y)$ be the polar bilinear form of $Q_{(2,2)}$. Explicitly, writing $X = (x, y) \in R^2 \oplus R^2$ and $X' = (x', y') \in R^2 \oplus R^2$, we have
$$Q_{(2,2)}(x, y) = x \cdot y, \qquad B\bigl((x, y), (x', y')\bigr) = x \cdot y' + x' \cdot y.$$
Given an $\mathrm{MC}_2(R; \mathbf{c})$ instance $u_i \cdot v_j = c_{ij}$ ($(i, j) \in E$), build a $\mathrm{Dist}_{Q_{(2,2)}}(R; \mathbf{c})$ instance with five frame vertices $O, E_1, E_2, F_1, F_2$, one vertex $P_i$ per $i \in I$, and one vertex $Q_j$ per $j \in J$, with prescribed $Q_{(2,2)}$-distances:
- Frame: $Q(E_a - O) = Q(F_b - O) = Q(E_1 - E_2) = Q(F_1 - F_2) = 0$ and $Q(E_a - F_b) = -\delta_{ab}$ for $a, b \in \{1, 2\}$.
- Left subspace constraint: $Q(P_i - O) = Q(P_i - E_1) = Q(P_i - E_2) = 0$ for all $i \in I$.
- Right subspace constraint: $Q(Q_j - O) = Q(Q_j - F_1) = Q(Q_j - F_2) = 0$ for all $j \in J$.
- Pairings: $Q(P_i - Q_j) = -c_{ij}$ for all $(i, j) \in E$.

If $(u_i, v_j)$ solves the $\mathrm{MC}_2$ instance, set $O = (0, 0)$, $E_1 = (e_1, 0)$, $E_2 = (e_2, 0)$, $F_1 = (0, e_1)$, $F_2 = (0, e_2)$, $P_i = (u_i, 0)$, and $Q_j = (0, v_j)$; direct evaluation confirms every distance constraint.

Conversely, suppose the distance instance has a solution in $R^4$. Translating all points by $-O$, we may assume $O = 0$. Then $Q(E_a) = Q(F_b) = 0$, $B(E_1, E_2) = 0$, $B(F_1, F_2) = 0$, and $B(E_a, F_b) = Q(E_a) + Q(F_b) - Q(E_a - F_b) = \delta_{ab}$. Thus the $4 \times 4$ matrix $M$ with columns $E_1, E_2, F_1, F_2$ satisfies $M^{\mathsf T} J M = J$, where $J = \begin{pmatrix} 0 & I_2 \\ I_2 & 0 \end{pmatrix}$ is the Gram matrix of $B$. Since $\det(J) = 1$, $\det(M)^2 = 1$, so $M \in \mathrm{GL}_4(R)$ and $(E_1, E_2, F_1, F_2)$ is a free $R$-basis of $R^4$ with Gram matrix $J$.

For each $i \in I$, expand $P_i = u_{i,1} E_1 + u_{i,2} E_2 + \beta_{i,1} F_1 + \beta_{i,2} F_2$. From $Q(P_i) = 0$ and $Q(P_i - E_a) = 0$, we obtain $0 = B(P_i, E_a) = \beta_{i,a}$ for $a = 1, 2$, so $P_i = u_{i,1} E_1 + u_{i,2} E_2$. Symmetrically, $Q_j = v_{j,1} F_1 + v_{j,2} F_2$. Then for every $(i, j) \in E$,
$$-c_{ij} = Q(P_i - Q_j) = Q(P_i) + Q(Q_j) - B(P_i, Q_j) = -(u_{i,1} v_{j,1} + u_{i,2} v_{j,2}) = - u_i \cdot v_j,$$
so $u_i \cdot v_j = c_{ij}$.

(2) Immediate from (1), Theorem 1.2, and the trivial reduction $\mathrm{Dist}_{Q_{(2,2)}}(R; \mathbf{c}) \le_{\mathrm{m}} \mathrm{H10}(R; \mathbf{c})$. $\blacksquare$

### Corollary 1.4 (The Sharp Rank Threshold for Matrix Completion over Fields) [`PROVED-MOD-CITED`]
1. For every infinite field $K$, the exact decidability/complexity threshold of partial matrix completion $\mathrm{MC}_k(K)$ occurs between **$k = 1$** (uniformly in $\mathrm{P}$, depending only on $\operatorname{char}(K)$, by companion-paper Corollary `J:c:mc3(2)`) and **$k = 2$** (uniformly many-one equivalent to $\mathrm{H10}(K)$ by Theorem 1.2).
2. In particular:
   - $\mathrm{MC}_2(\mathbb{F}_q(t); t)$ and $\mathrm{Dist}_{Q_{(2,2)}}(\mathbb{F}_q(t); t)$ are $\Sigma^0_1$-complete for every prime power $q$ (including even $q$, by Pheidas 1991 and Videla 1994);
   - $\mathrm{MC}_2(\mathbb{R})$ and $\mathrm{Dist}_{Q_{(2,2)}}(\mathbb{R})$ are $\exists\mathbb{R}$-complete;
   - $\mathrm{MC}_2(\mathbb{Q}) \equiv_{\mathrm{m}} \mathrm{Dist}_{Q_{(2,2)}}(\mathbb{Q}) \equiv_{\mathrm{m}} \mathrm{H10}(\mathbb{Q})$ (hence $\Sigma^0_1$-complete modulo the undecidability of $\mathrm{H10}(\mathbb{Q})$ cited in the companion paper);
   - $\mathrm{MC}_2(K)$ and $\mathrm{Dist}_{Q_{(2,2)}}(K)$ inherit the entire field degree spectrum of companion-paper Section `s:fields` (`C:t:spectra`, `C:t:psc`, `C:t:residue`). $\blacksquare$

> **Remark 1.5 (The Remaining Open Wall: $\mathrm{MC}_2(\mathbb{Z})$)** [`OPEN`]
> Theorem 1.2 resolves companion-paper Question `J:q:semi(1)` over every infinite field (including $\mathbb{Q}$) and every local ring with infinite residue field, while pinpointing the exact algebraic obstruction over $\mathbb{Z}$: Lemma 1.1(3)–(4) require $x, y, 1 - y, z \in R^\times$, whereas $\mathbb{Z}^\times = \{\pm 1\}$ has no element $y$ with both $y$ and $1 - y$ units. Determining whether $\mathrm{MC}_2(\mathbb{Z})$ is decidable or $\Sigma^0_1$-complete remains `OPEN`.

---

## 2. Characteristic-Free Unmarked $\mathrm{TI}$-Completeness for 2-Step Nilpotent Lie Algebras and Socle-Degree-3 Gorenstein Algebras

Throughout this section, $K$ is an **arbitrary field** (including $\operatorname{char}(K) = 2$ and $K = \mathbb{F}_2$). Recall that a **Lie algebra** over $K$ is a $K$-vector space $L$ equipped with a bilinear bracket $[\cdot, \cdot] \colon L \times L \to L$ that is **alternating** ($[x, x] = 0$ for all $x \in L$, which in characteristic $2$ is strictly stronger than skew-symmetry $[x, y] = [y, x]$) and satisfies the Jacobi identity; it is **$2$-step nilpotent** if $[[L, L], L] = 0$ (which implies the Jacobi identity automatically).

We also recall the **Isotopy Straightening** lemma (self-contained in 4 lines): if $E, F$ are finite-dimensional unital associative $K$-algebras and $(f, g, h)$ is a triple of linear isomorphisms $E \to F$ with $f(x)g(y) = h(xy)$, then $a = f(1)$ and $b = g(1)$ are units in $F$ (since $L_a = h \circ g^{-1}$ and $R_b = h \circ f^{-1}$ are bijective) and $\sigma(x) = a^{-1} h(x) b^{-1}$ is a unital algebra isomorphism $E \xrightarrow{\sim} F$; hence unmarked isomorphism of finite-dimensional unital associative algebras reduces in polynomial time to $\mathrm{TI}$ over every field $K$.

### Theorem 2.1 (Unmarked 2-Step Nilpotent Lie Algebra $\mathrm{TI}$-Completeness in All Characteristics) [`PROVED`]
Let $K$ be an **arbitrary** field (including $\operatorname{char}(K) = 2$ and $K = \mathbb{F}_2$).
1. There is a polynomial-time construction assigning to every concise bilinear map $B \colon U \times V \to W$ ($\dim U = a \ge 1$, $\dim V = b \ge 1$, $\dim W = c \ge 1$) a finite-dimensional $2$-step nilpotent Lie algebra $\mathfrak{L}(B)$ over $K$ of dimension $O((a+b)^2 + c)$ such that for any two concise bilinear maps $B_1, B_2 \colon U \times V \to W$ of the same dimensions $(a, b, c)$:
   $$B_1 \cong_{\mathrm{TI}} B_2 \iff \mathfrak{L}(B_1) \cong_{\mathrm{Lie}} \mathfrak{L}(B_2)$$
   (unmarked Lie algebra isomorphism).
2. Conversely, unmarked isomorphism of finite-dimensional $2$-step nilpotent Lie algebras over $K$ reduces in polynomial time to $\mathrm{TI}$ over $K$.
3. Over any fixed finite field $\mathbb{F}_q$ (including $\mathbb{F}_2$), unmarked isomorphism of finite-dimensional $2$-step nilpotent Lie algebras is **$\mathrm{TI}$-complete**.

**Proof.**
**(1) Forward reduction ($\mathrm{TI} \le_P \mathrm{2StepNilLieIso}$):**
Choose auxiliary $K$-vector spaces $E$ of dimension $e = a + b + 1$ and $F$ of dimension $f = 2(a + b + 1)$. Set
$$U' = U \oplus E, \qquad V' = V \oplus F, \qquad W' = W \oplus (U \otimes F) \oplus (E \otimes V) \oplus (E \otimes F),$$
and define $B' \colon U' \times V' \to W'$ by
$$B'\bigl((u, e_0),\, (v, f_0)\bigr) = \bigl(B(u, v),\, u \otimes f_0,\, e_0 \otimes v,\, e_0 \otimes f_0\bigr).$$
Because $B$ is concise (in particular surjective onto $W$) and the remaining three components are identity maps on tensor products, the linearization $\beta' \colon U' \otimes V' \to W'$ is surjective with $\ker \beta' = \ker \beta \subseteq U \otimes V$.

Define $\mathfrak{L}(B) := U' \oplus V' \oplus W'$ with bilinear bracket determined by
$$[\mathfrak{L}(B), W'] = 0, \qquad [U', U'] = 0, \qquad [V', V'] = 0, \qquad [u', v'] = B'(u', v'), \qquad [v', u'] = -B'(u', v')$$
for $u' \in U'$, $v' \in V'$. For any $x = (u', v', w') \in \mathfrak{L}(B)$,
$$[x, x] = [u', u'] + [u', v'] + [v', u'] + [v', v'] = B'(u', v') - B'(u', v') = 0,$$
so the bracket is **strictly alternating** in **every** characteristic (including $\operatorname{char}(K) = 2$). Surjectivity of $\beta'$ gives $[\mathfrak{L}(B), \mathfrak{L}(B)] = W'$, and $[\mathfrak{L}(B), W'] = 0$ gives $[[\mathfrak{L}(B), \mathfrak{L}(B)], \mathfrak{L}(B)] = 0$, so $\mathfrak{L}(B)$ is a $2$-step nilpotent Lie algebra.

Let $\mu \colon (U' \oplus V') \times (U' \oplus V') \to W'$ be the alternating bilinear map induced by the bracket on $\mathfrak{L}(B)/W' = U' \oplus V'$:
$$\mu\bigl((u'_1, v'_1), (u'_2, v'_2)\bigr) = B'(u'_1, v'_2) - B'(u'_2, v'_1).$$
Call a subspace $A \subseteq U' \oplus V'$ **abelian** if $\mu(x, y) = 0$ for all $x, y \in A$. Clearly $U'$ and $V'$ are abelian, of dimensions $2a + b + 1 > a + b$ and $2a + 3b + 2 > a + b$.

*Claim:* Every abelian subspace $A \subseteq U' \oplus V'$ satisfies either $A \subseteq U'$, or $A \subseteq V'$, or $\dim A \le a + b$.

Write each $x \in A$ as $x = (u(x), e(x), v(x), f(x)) \in U \oplus E \oplus V \oplus F$, with $u'(x) = (u(x), e(x))$ and $v'(x) = (v(x), f(x))$. Projecting $\mu(x, y) = 0$ onto $(E \otimes V) \oplus (E \otimes F) = E \otimes V'$ and onto $(U \otimes F) \oplus (E \otimes F) = U' \otimes F$ yields, for all $x, y \in A$:
$$(\dagger)\quad e(x) \otimes v'(y) - e(y) \otimes v'(x) = 0 \in E \otimes V',$$
$$(\ddagger)\quad u'(x) \otimes f(y) - u'(y) \otimes f(x) = 0 \in U' \otimes F.$$
- **Case 1:** There exists $x \in A$ with $e(x) \neq 0$ and $v'(x) \neq 0$. Choose $\alpha \in E^*$ with $\alpha(e(x)) = 1$. Applying $\alpha \otimes \mathrm{id}_{V'}$ to $(\dagger)$ gives $v'(y) = t(y) v'(x)$ for all $y \in A$, where $t(y) = \alpha(e(y)) \in K$. Substituting into $(\dagger)$ gives $(t(y) e(x) - e(y)) \otimes v'(x) = 0$; since $v'(x) \neq 0$, this forces $e(y) = t(y) e(x)$ for all $y \in A$ (in **every** characteristic, including $\operatorname{char}(K) = 2$). Thus $y \mapsto (e(y), v'(y))$ has image dimension $\le 1$ and kernel in $U$, giving $\dim A \le a + 1 \le a + b$ (since $b \ge 1$).
- **Case 2:** For every $x \in A$, either $e(x) = 0$ or $v'(x) = 0$. Since no vector space over any field (including $\mathbb{F}_2$) is a union of two proper subspaces, either $v'(A) = 0$ (whence $A \subseteq U'$) or $e(A) = 0$.
- **Case 3:** $e(A) = 0$. Applying the identical dichotomy to $(\ddagger)$ yields either $\dim A \le b + 1 \le a + b$ (since $a \ge 1$), or $u'(A) = 0$ (whence $A \subseteq V'$), or $f(A) = 0$ (whence $A \subseteq U \oplus V$ and $\dim A \le a + b$).

This proves the claim. Thus $U'$ and $V'$ are the **unique** maximal abelian subspaces of $\mathfrak{L}(B)/[\mathfrak{L}(B), \mathfrak{L}(B)]$ of dimension $> a + b$, distinguished intrinsically by $\dim U' = 2a + b + 1 < 2a + 3b + 2 = \dim V'$.

If $(P, Q, R)$ transports $B_1$ to $B_2$, extending by $\mathrm{id}_E, \mathrm{id}_F$ and the induced tensor maps on $W'$ gives $\mathfrak{L}(B_1) \cong_{\mathrm{Lie}} \mathfrak{L}(B_2)$. Conversely, any Lie isomorphism $\sigma \colon \mathfrak{L}(B_1) \xrightarrow{\sim} \mathfrak{L}(B_2)$ preserves $W'_i = [\mathfrak{L}(B_i), \mathfrak{L}(B_i)]$, hence induces $\bar{\sigma} \colon U' \oplus V' \to U' \oplus V'$ and $R' \colon W'_1 \to W'_2$ intertwining $\mu_1, \mu_2$. By the claim, $\bar{\sigma}$ restricts to linear isomorphisms $P' \colon U' \to U'$ and $Q' \colon V' \to V'$, so $(P' \otimes Q')(C_1) = C_2$ where $C_i = \ker \beta'_i = \ker \beta_i \subseteq U \otimes V$. Let $U_{0,i} \subseteq U$ and $V_{0,i} \subseteq V$ be the minimal left and right support spaces of $C_i$; then $P'(U_{0,1}) = U_{0,2}$ and $Q'(V_{0,1}) = V_{0,2}$. Extending $P'|_{U_{0,1}}$ to $P \in \mathrm{GL}(U)$ and $Q'|_{V_{0,1}}$ to $Q \in \mathrm{GL}(V)$ satisfies $(P \otimes Q)(C_1) = C_2$, and surjectivity of $\beta_1, \beta_2$ yields a unique $R \in \mathrm{GL}(W)$ transporting $B_1$ to $B_2$.

**(2) Reverse reduction ($\mathrm{2StepNilLieIso} \le_P \mathrm{TI}$):**
Given $2$-step nilpotent Lie algebras $L_1, L_2$ over $K$, compute $Z_i = Z(L_i)$ and $D_i = [L_i, L_i] \subseteq Z_i$ in polynomial time. If $(\dim L_1, \dim Z_1, \dim D_1) \neq (\dim L_2, \dim Z_2, \dim D_2)$, reject; if $D_1 = D_2 = 0$, accept. Otherwise, let $\bar{\mu}_i \colon (L_i/Z_i) \times (L_i/Z_i) \to D_i$ be the induced alternating bilinear map (which is surjective onto $D_i$ and has zero radical in $L_i/Z_i$). Note that $L_1 \cong_{\mathrm{Lie}} L_2$ if and only if $\bar{\mu}_1$ and $\bar{\mu}_2$ are $(P, P, R)$-equivalent (any Lie isomorphism induces such $(P, R)$; conversely, choosing complements $V_i$ to $Z_i$ in $L_i$ and $A_i$ to $D_i$ in $Z_i$, any $(P, R)$ intertwining $\bar{\mu}_1, \bar{\mu}_2$ lifts to a Lie isomorphism $V_1 \oplus A_1 \oplus D_1 \xrightarrow{\sim} V_2 \oplus A_2 \oplus D_2$).

Form the finite-dimensional unital associative $K$-algebra
$$E(\bar{\mu}_i) := K \cdot 1 \oplus (L_i / Z_i) \oplus D_i$$
with multiplication $(c, u, w)(c', u', w') = (cc',\, cu' + c'u,\, cw' + c'w + \bar{\mu}_i(u, u'))$. Since $J_i = (L_i/Z_i) \oplus D_i$ satisfies $J_i^3 = 0$, $E(\bar{\mu}_i)$ is associative and split local with Jacobson radical $J_i$ and $J_i^2 = D_i$ (as $\bar{\mu}_i$ is surjective). Any $(P, P, R)$-equivalence $\bar{\mu}_1 \to \bar{\mu}_2$ yields a unital algebra isomorphism $\mathrm{id}_K \oplus P \oplus R \colon E(\bar{\mu}_1) \xrightarrow{\sim} E(\bar{\mu}_2)$; conversely, any unital algebra isomorphism $\sigma \colon E(\bar{\mu}_1) \xrightarrow{\sim} E(\bar{\mu}_2)$ preserves $J_i$ and $J_i^2 = D_i$, inducing $P \colon J_1/J_1^2 \xrightarrow{\sim} J_2/J_2^2$ and $R \colon D_1 \xrightarrow{\sim} D_2$ with $R\bar{\mu}_1(u, u') = \bar{\mu}_2(Pu, Pu')$. Thus $L_1 \cong_{\mathrm{Lie}} L_2 \iff E(\bar{\mu}_1) \cong_{\mathrm{Alg}} E(\bar{\mu}_2)$, which reduces in polynomial time to $\mathrm{TI}$ via Isotopy Straightening on the multiplication tensors of $E(\bar{\mu}_1)$ and $E(\bar{\mu}_2)$.

**(3)** Over fixed $\mathbb{F}_q$, non-concise input tensors are handled in polynomial time by comparing flattening ranks and compressing to concise supports before applying (1); combining with (2) yields $\mathrm{TI}$-completeness. $\blacksquare$

---

We now resolve the unmarked socle-degree-$3$ Gorenstein algebra problem in **all** characteristics (including $\operatorname{char}(K) = 2$ and $K = \mathbb{F}_2$) by combining the radical-cube-zero padded algebra with **Nagata idealization** (trivial extension).

### Theorem 2.2 (Unmarked Socle-Degree-3 Gorenstein Algebra $\mathrm{TI}$-Completeness in All Characteristics) [`PROVED`]
Let $K$ be an **arbitrary** field (including $\operatorname{char}(K) = 2$ and $K = \mathbb{F}_2$).
1. There is a polynomial-time construction assigning to every concise bilinear map $B \colon U \times V \to W$ ($\dim U = a \ge 1$, $\dim V = b \ge 1$, $\dim W = c \ge 1$) a finite-dimensional standard-graded commutative split local Gorenstein (Poincaré duality) $K$-algebra $G(B)$ of socle degree $3$ and dimension $O((a+b)^2 + c)$ such that for any two concise bilinear maps $B_1, B_2 \colon U \times V \to W$ of the same dimensions $(a, b, c)$:
   $$B_1 \cong_{\mathrm{TI}} B_2 \iff G(B_1) \cong_{\mathrm{Alg}} G(B_2)$$
   (unmarked $K$-algebra isomorphism).
2. Over any fixed finite field $\mathbb{F}_q$ (including $\mathbb{F}_2$), unmarked isomorphism of standard-graded commutative split local Gorenstein algebras of socle degree $3$ is **$\mathrm{TI}$-complete**.
3. On this same Gorenstein family, **Morita equivalence**, **derived Morita equivalence**, and **quasi-isomorphism of the associated formal simply-connected Poincaré duality DGAs** (placing $G_1, G_2, G_3$ in even degrees $2, 4, 6$ with $d = 0$) all coincide with algebra isomorphism and are therefore $\mathrm{TI}$-complete in all characteristics.

**Proof.**
**(1) Construction of $G(B)$:**
Let $E, F, U', V', W', B'$ be as in the proof of Theorem 2.1 (with $e = a + b + 1 \ge 3$ and $f = 2(a + b + 1) \ge 6$). Let $A(B) = K \cdot 1 \oplus X \oplus Y$ be the commutative split local standard-graded $K$-algebra with $J_A = X \oplus Y$, $J_A^3 = 0$, $X = U' \oplus V'$, $Y = W'$, and commutative multiplication determined by $U' \cdot U' = V' \cdot V' = 0$, $u' \cdot v' = v' \cdot u' = B'(u', v')$, and $J_A \cdot Y = 0$. (As shown in Theorem 2.1 / the symmetric counterpart of Step 2 there, $U'$ and $V'$ are the unique maximal totally annihilating subspaces of $X$ of dimension $> a + b$, and every totally annihilating subspace $M \subseteq X$ satisfies $M \subseteq U'$, or $M \subseteq V'$, or $\dim M \le a + b$.)

Form the **Nagata idealization** (trivial extension) of $A(B)$ by its $K$-linear dual $A(B)^*$:
$$G(B) := A(B) \ltimes A(B)^* = K \cdot 1 \oplus (X \oplus Y^*) \oplus (Y \oplus X^*) \oplus K \cdot \omega,$$
where $\omega = 1^* \in A(B)^*$, and multiplication is $(r, \psi)(r', \psi') = (rr',\, r \cdot \psi' + r' \cdot \psi)$ with $(r \cdot \psi')(s) = \psi'(rs)$. Because $A(B)$ is commutative and associative, so is $G(B)$. Equip $G(B)$ with the grading $G_0 = K$, $G_1 = X \oplus Y^*$, $G_2 = Y \oplus X^*$, $G_3 = K\omega$:
- For any nonzero $x = (u', v') \in X$: if $u' \neq 0$ then $x \cdot F = u' \otimes F \subseteq U' \otimes F \subseteq Y$ has dimension $f$; if $v' \neq 0$ then $x \cdot E = E \otimes v' \subseteq E \otimes V' \subseteq Y$ has dimension $e$. Hence $\operatorname{Ann}_X(X) = 0$.
- Consequently, the image of $X \times Y^* \to X^*$ has zero annihilator in $X$ and therefore equals $X^*$. Since $X \cdot X = Y$ (by surjectivity of $\beta'$), we have $G_1^2 = Y \oplus X^* = G_2$.
- The canonical evaluation pairing $G_1 \times G_2 = (X \oplus Y^*) \times (Y \oplus X^*) \to K\omega$, $((x, \phi), (y, \psi)) \mapsto (\psi(x) + \phi(y))\omega$, is nondegenerate, and $G_2^2 = G_1 G_3 = 0$. Thus $G(B)$ is a standard-graded commutative split local Gorenstein algebra of socle degree $3$ (maximal ideal $\mathfrak{m} = G_1 \oplus G_2 \oplus G_3$, $\mathfrak{m}^4 = 0$, socle $\operatorname{Ann}_{G(B)}(\mathfrak{m}) = G_3 = K\omega$), in **every** characteristic.

**Intrinsic characterization of $Y^* \subseteq G_1$:**
*Claim:* $Y^*$ is the **unique** subspace $L \subseteq G_1 = X \oplus Y^*$ of dimension $\ge \dim Y^*$ satisfying $L^2 = 0$ in $G_2$.

*Proof of Claim:* Let $L \subseteq X \oplus Y^*$ satisfy $L^2 = 0$ in $G_2 = Y \oplus X^*$. Let $M := \pi_X(L) \subseteq X$ be the projection of $L$ onto $X$, and let $L_0 := L \cap Y^* = \ker(\pi_X|_L)$, so $\dim L = \dim L_0 + \dim M$. For all $(x_1, \phi_1), (x_2, \phi_2) \in L$, vanishing of the product $(x_1 x_2,\, x_1 \cdot \phi_2 + x_2 \cdot \phi_1) = 0$ implies:
1. $M \cdot M = 0$ in $Y$ (so $M$ is totally annihilating in $X$), and
2. for every $x \in M$ and every $(0, \psi) \in L_0$, $x \cdot \psi = 0$ in $X^*$, i.e., $\psi(x \cdot X) = 0$.

Thus $L_0 \subseteq (M \cdot X)^\perp \subseteq Y^*$, whence $\dim L_0 \le \dim Y^* - \dim(M \cdot X)$. Suppose for contradiction that $M \neq 0$, and put $k = \dim M \ge 1$. Since $M$ is totally annihilating in $X$:
- **Case 1:** $M \subseteq U'$. Then $M \cdot F = M \otimes F \subseteq U' \otimes F \subseteq Y$ has dimension $kf$, so
  $$\dim L \le \dim Y^* - kf + k = \dim Y^* - k(f - 1) < \dim Y^*$$
  (as $f \ge 6$).
- **Case 2:** $M \subseteq V'$. Then $M \cdot E = E \otimes M \subseteq E \otimes V' \subseteq Y$ has dimension $ke$, so
  $$\dim L \le \dim Y^* - ke + k = \dim Y^* - k(e - 1) < \dim Y^*$$
  (as $e \ge 3$).
- **Case 3:** $M \not\subseteq U'$ and $M \not\subseteq V'$. Then $\dim M \le a + b$ (by the identical 3-case argument of Theorem 2.1, using $(\dagger)$ and $(\ddagger)$ with $+$ signs). Picking any nonzero $x_0 \in M$, we showed above that $\dim(x_0 \cdot X) \ge \min(e, f) = a + b + 1$. Therefore
  $$\dim L \le \dim Y^* - (a + b + 1) + (a + b) = \dim Y^* - 1 < \dim Y^*.$$

In every case $M \neq 0$ forces $\dim L < \dim Y^*$. Hence $\dim L \ge \dim Y^*$ forces $M = 0$, i.e., $L = Y^*$. This proves the Claim.

**Equivalence of $\mathrm{TI}$ and unmarked isomorphism:**
If $B_1 \cong_{\mathrm{TI}} B_2$, then $A(B_1) \cong_{\mathrm{Alg}} A(B_2)$ and hence $G(B_1) \cong_{\mathrm{Alg}} G(B_2)$. Conversely, let $\sigma \colon G(B_1) \xrightarrow{\sim} G(B_2)$ be any unmarked $K$-algebra isomorphism. Then $\sigma(\mathfrak{m}_1^j) = \mathfrak{m}_2^j$ for all $j \ge 1$, so $\sigma$ induces a graded $K$-algebra isomorphism
$$\bar{\sigma} = \operatorname{gr}(\sigma) \colon G(B_1) = \operatorname{gr}_{\mathfrak{m}_1}(G(B_1)) \xrightarrow{\;\sim\;} \operatorname{gr}_{\mathfrak{m}_2}(G(B_2)) = G(B_2).$$
By the Claim, $\bar{\sigma}_1(Y_1^*) = Y_2^*$. Since $G(B_i)_1 \cdot Y_i^* = X_i^*$ in $G(B_i)_2$, it follows that $\bar{\sigma}_2(X_1^*) = X_2^*$. Passing to the quotients $X_i = G(B_i)_1 / Y_i^*$ and $Y_i = G(B_i)_2 / X_i^*$, $\bar{\sigma}$ induces linear isomorphisms $P_X \colon X_1 \xrightarrow{\sim} X_2$ and $P_Y \colon Y_1 \xrightarrow{\sim} Y_2$ intertwining the induced multiplication $X_i \times X_i \to Y_i$ (well-defined modulo $Y_i^*$ and $X_i^*$ since $G(B_i)_1 \cdot Y_i^* = X_i^*$). Thus $\mathrm{id}_K \oplus P_X \oplus P_Y \colon A(B_1) \xrightarrow{\sim} A(B_2)$ is a $K$-algebra isomorphism. By the mode-recovery argument (identical to Step 3 of Theorem 2.1), $A(B_1) \cong_{\mathrm{Alg}} A(B_2)$ implies $B_1 \cong_{\mathrm{TI}} B_2$.

**(2)** Immediate from (1) together with Isotopy Straightening for the reverse reduction to $\mathrm{TI}$.

**(3)** Because $G(B)$ is commutative and split local, every finitely generated projective module is free (so Morita equivalence implies isomorphism), derived Morita equivalence preserves $HH^0(G) = Z(G) = G$ (Rickard's theorem), and any zigzag of DGA quasi-isomorphisms induces a graded cohomology algebra isomorphism $H^*(G(B_1)) \cong H^*(G(B_2))$, i.e., $G(B_1) \cong_{\mathrm{Alg}} G(B_2)$. $\blacksquare$

---

## 3. Breaking the $(4,4)$ Incidence Wall

Recall from companion-paper Section `s:incidence` (`E:t:four`, `E:q:33`) that a faithful realization of a finite configuration $S = (P, L, I)$ over a field $K$ consists of injective maps $p \mapsto x_p \in \mathbb{P}^2(K)$ and $\ell \mapsto y_\ell \in \mathbb{P}^2(K)^\vee$ with $x_p \in y_\ell \iff (p, \ell) \in I$. Here $\Delta(S) = \max_p \deg p$ is the maximum point-degree and $\lambda(S) = \max_\ell \#\{p : (p, \ell) \in I\}$ is the maximum line size. Companion-paper Theorem `E:t:four` proves universality for $(\Delta, \lambda) = (4, 5)$, where the *sole* lines of size $5$ are the multiplication lines $\{A, B, U, P, Q\}$. We eliminate all $5$-point lines using a Menelaus triangle gadget without increasing $\Delta$ above $4$.

### Lemma 3.1 (The Menelaus Multiplication Gadget) [`PROVED`]
Define the **Menelaus gadget** $\mathcal{M}$ to be the incidence configuration with $9$ points $\{A, B, C, U_1, U_2, U_3, P_1, P_2, P_3\}$ and $5$ lines:
$$\ell_1 = \{B, C, U_1, P_1\}, \quad \ell_2 = \{C, A, U_2, P_2\}, \quad \ell_3 = \{A, B, U_3, P_3\}, \quad m_U = \{U_1, U_2, U_3\}, \quad m_P = \{P_1, P_2, P_3\}.$$
Designate the three ordered $4$-point ports
$$\alpha = (A, B, U_3, P_3) \text{ on } \ell_3, \qquad \beta = (B, C, U_1, P_1) \text{ on } \ell_1, \qquad \gamma = (A, C, U_2, P_2) \text{ on } \ell_2.$$
Let $K$ be an arbitrary field (of any characteristic, including $\operatorname{char}(K) = 2$).
1. Every point of $\mathcal{M}$ has degree $2$, and every line has size $3$ or $4$.
2. In every faithful realization of $\mathcal{M}$ over $K$, the three port frame values satisfy $\mathrm{fv}(\gamma) = \mathrm{fv}(\alpha) \cdot \mathrm{fv}(\beta)$.
3. Conversely, for every $\alpha, \beta \in K \setminus \{0, 1\}$ with $\gamma := \alpha\beta \neq 1$, $\mathcal{M}$ admits a faithful realization over $K$ with port values $\mathrm{fv}(\ell_3) = \alpha$, $\mathrm{fv}(\ell_1) = \beta$, and $\mathrm{fv}(\ell_2) = \gamma$.

**Proof.**
(1) Direct count: each of $A, B, C$ lies on two sides of the triangle; each $U_i$ lies on $\ell_i$ and $m_U$; each $P_i$ lies on $\ell_i$ and $m_P$; $|\ell_i| = 4$ and $|m_U| = |m_P| = 3$.

(2) In a faithful realization over $K$, the three points $A, B, C$ are non-collinear (otherwise $\ell_1 = \ell_2 = \ell_3$, contradicting injectivity on lines). Apply $\mathrm{PGL}_3(K)$ to normalize $A = [1:0:0]$, $B = [0:1:0]$, $C = [0:0:1]$, so $\ell_3 = \{Z=0\}$, $\ell_1 = \{X=0\}$, $\ell_2 = \{Y=0\}$. By faithfulness, $m_U$ contains none of $A, B, C$, so its equation is $c_1 X + c_2 Y + c_3 Z = 0$ with $c_1 c_2 c_3 \neq 0$; rescaling coordinates by $\operatorname{diag}(c_1^{-1}, c_2^{-1}, c_3^{-1})$ normalizes $m_U$ to $X + Y + Z = 0$, giving
$$U_3 = [1 : -1 : 0], \qquad U_1 = [0 : 1 : -1], \qquad U_2 = [1 : 0 : -1].$$
Similarly, $m_P$ contains none of $A, B, C$, so its equation is $a X + b Y + c Z = 0$ with $abc \neq 0$, giving
$$P_3 = [1 : -a/b : 0], \qquad P_1 = [0 : 1 : -b/c], \qquad P_2 = [1 : 0 : -a/c].$$
In the standard charts on $\ell_3, \ell_1, \ell_2$ sending $(A, B, U_3)$, $(B, C, U_1)$, $(A, C, U_2)$ respectively to $(0, \infty, 1)$, the coordinates of $[x:y:0]$, $[0:y:z]$, $[x:0:z]$ are $-y/x$, $-z/y$, $-z/x$. Hence
$$\mathrm{fv}(A, B, U_3; P_3) = \frac{a}{b}, \qquad \mathrm{fv}(B, C, U_1; P_1) = \frac{b}{c}, \qquad \mathrm{fv}(A, C, U_2; P_2) = \frac{a}{c},$$
so $\mathrm{fv}(\gamma) = \mathrm{fv}(\alpha)\cdot\mathrm{fv}(\beta)$ (valid in every characteristic, including $\operatorname{char}(K) = 2$).

(3) Given $\alpha, \beta \in K \setminus \{0, 1\}$ with $\gamma = \alpha\beta \neq 1$, set $a = \gamma$, $b = \beta$, $c = 1$ in the model above:
$$A = [1:0:0],\quad B = [0:1:0],\quad C = [0:0:1],\quad U_3 = [1:-1:0],\quad U_1 = [0:1:-1],\quad U_2 = [1:0:-1],$$
$$P_3 = [1:-\alpha:0],\quad P_1 = [0:1:-\beta],\quad P_2 = [1:0:-\gamma],$$
$$\ell_1: X = 0,\quad \ell_2: Y = 0,\quad \ell_3: Z = 0,\quad m_U: X+Y+Z = 0,\quad m_P: \gamma X + \beta Y + Z = 0.$$
All $9$ points are distinct because $\alpha, \beta, \gamma \notin \{0, 1\}$, and all $5$ lines are distinct. Every prescribed incidence holds by construction. For non-incidences: $A, B, C$ do not lie on $m_U$ ($1 \neq 0$) or $m_P$ ($\gamma, \beta, 1 \neq 0$); $U_3, U_1, U_2$ do not lie on $m_P$ because $\gamma - \beta = \beta(\alpha - 1) \neq 0$, $\beta - 1 \neq 0$, and $\gamma - 1 \neq 0$; $P_3, P_1, P_2$ do not lie on $m_U$ because $1 - \alpha \neq 0$, $1 - \beta \neq 0$, and $1 - \gamma \neq 0$; and no $U_i$ or $P_i$ lies on $\ell_j$ for $j \neq i$ since its two nonzero coordinates correspond to the vertices of $\ell_i$. Thus the realization is faithful. $\blacksquare$

### Theorem 3.2 (Universality at Simultaneous Incidence Bound $(\Delta, \lambda) = (4, 4)$) [`PROVED-MOD-CITED`]
There is a polynomial-time map $F \mapsto S_F$ from finite polynomial systems over $\mathbb{Z}$ to incidence configurations with
$$\Delta(S_F) \le 4 \qquad \text{and} \qquad \lambda(S_F) \le 4$$
such that for **every** infinite field $K$ (of any characteristic),
$$S_F \in \mathrm{Real}(K) \iff F \text{ has a zero in } K^n.$$
In particular, $\mathrm{Real}_{\Delta \le 4, \lambda \le 4}(K) \equiv_{\mathrm{m}} \mathrm{H10}(K)$ uniformly over every infinite field $K$.

**Proof.**
Follow the proof of companion-paper Theorem `E:t:four` verbatim (using the masked value program $\Phi_F$ of `E:l:program`, $4$-point wires, and relays of `E:l:relay`), replacing every $5$-point multiplication line by a Menelaus gadget $\mathcal{M}$ from Lemma 3.1, with one relay attached to each of its three ports $\ell_3, \ell_1, \ell_2$.

**Degree and line-size count:**
- Every wire has line size $4$ and receives at most $3$ relays, so its points have degree $\le 1 + 3 = 4$.
- Every relay has line sizes $3$ and $4$, internal points $R_k$ of degree $3$, and centres $Z_1, Z_2$ of degree $4$, and adds $+1$ to the degree of each point of its two ports.
- On each Menelaus gadget $\mathcal{M}$ with one relay on each of $\ell_1, \ell_2, \ell_3$:
  - each line has size $3$ or $4$;
  - each of $A, B, C$ has degree $2$ inside $\mathcal{M}$ and belongs to two ports, hence has total degree $2 + 2 = 4$;
  - each of $U_1, U_2, U_3, P_1, P_2, P_3$ has degree $2$ inside $\mathcal{M}$ and belongs to one port, hence has total degree $2 + 1 = 3$.

Hence $\Delta(S_F) \le 4$ and $\lambda(S_F) \le 4$, and $|S_F|$ is linear in $|\Phi_F|$ (polynomial in $|F|$).

**Soundness and Completeness:**
If $S_F \in \mathrm{Real}(K)$, relays preserve frame values (`E:l:relay(a)`), Menelaus gadgets enforce $\gamma = \alpha\beta$ (Lemma 3.1(2)), and all port values lie in $K \setminus \{0, 1\}$, so `E:l:program(a)` yields a zero of $F$ in $K^n$. Conversely, if $F$ has a zero in $K^n$, take a solution of $\Phi_F$ in $K \setminus \{0, 1\}$ from `E:l:program(b)`, place each wire and each Menelaus gadget in its faithful standard model (Lemma 3.1(3)), move each node model by an independent element of $\mathrm{PGL}_3(K)$, and attach the relays one by one via `E:l:relay(b)`. As in `E:t:four`, the parameter space $\Pi$ is irreducible and rational over $K$ (so $\Pi(K)$ is Zariski-dense), and every faithfulness condition is a non-identically-vanishing polynomial on $\Pi$; hence a generic point of $\Pi(K)$ gives a faithful realization of $S_F$. $\blacksquare$

> **Remark 3.3 (Status of Companion-Paper Question `E:q:33`):**
> Theorem 3.2 removes $(4, 4)$ from the open list of `E:q:33`: the known uniformly universal pairs $(d, e)$ over all infinite fields are now $(4, 4)$, $(3, 5)$, and $(5, 3)$, leaving only $(3, 4)$, $(4, 3)$, and $(3, 3)$ open.

---

## 4. Universal Number-Field Unit Detectors and Smooth Principal-Open Localization

Let $K$ be a number field with ring of integers $\mathcal{O}_K$. A **polynomial unit detector** for $\mathcal{O}_K$ is a polynomial $h \in \mathcal{O}_K[T]$ such that
$$h(t) \in \mathcal{O}_K^\times \iff t = 0 \qquad \text{for all } t \in \mathcal{O}_K.$$
Earlier constructions established unit detectors for totally real fields ($h(T) = 1 + T^2$) and imaginary quadratic fields ($h(T) = 1 + 5T$), leaving mixed-signature fields with infinite unit group (such as $K = \mathbb{Q}(\sqrt[3]{2})$) open. We classify degree-$1$ unit detectors exactly and prove that a **degree-$3$ integer-coefficient unit detector exists for every number field $K$**.

### Proposition 4.1 (Exact Obstruction for Degree-$1$ Unit Detectors) [`PROVED`]
Let $K$ be a number field. A degree-$1$ polynomial unit detector $h(T) = u_0 + cT \in \mathcal{O}_K[T]$ ($c \neq 0$) exists **if and only if** $\mathcal{O}_K^\times$ is finite (i.e., $K = \mathbb{Q}$ or $K$ is imaginary quadratic).

**Proof.**
($\Leftarrow$) If $K = \mathbb{Q}$ or $K$ is imaginary quadratic, then every $u \in \mathcal{O}_K^\times \setminus \{1\}$ has $|N_{K/\mathbb{Q}}(u - 1)| \in \{1, 2, 3, 4\}$, none of which is divisible by $5^{[K:\mathbb{Q}]} \ge 5$, so $h(T) = 1 + 5T$ satisfies $1 + 5t \in \mathcal{O}_K^\times \iff t = 0$.

($\Rightarrow$) Suppose $\mathcal{O}_K^\times$ is infinite, and let $h(T) = u_0 + cT \in \mathcal{O}_K[T]$ with $h(0) = u_0 \in \mathcal{O}_K^\times$ and $c \in \mathcal{O}_K \setminus \{0\}$. Since the quotient ring $\mathcal{O}_K / c\mathcal{O}_K$ is finite, its unit group $(\mathcal{O}_K / c\mathcal{O}_K)^\times$ is finite. Therefore the reduction homomorphism $\mathcal{O}_K^\times \to (\mathcal{O}_K / c\mathcal{O}_K)^\times$ has infinite kernel. Pick any unit $v \in \mathcal{O}_K^\times \setminus \{1\}$ with $v \equiv 1 \pmod{c\mathcal{O}_K}$; then $u_0 v - u_0 = u_0(v - 1) = c t$ for some $t \in \mathcal{O}_K \setminus \{0\}$, giving $h(t) = u_0 v \in \mathcal{O}_K^\times$ with $t \neq 0$. $\blacksquare$

### Theorem 4.2 (Universal Degree-$3$ Integer-Coefficient Unit Detector for Every Number Field) [`PROVED-MOD-CITED`]
Let $K$ be an **arbitrary** number field (of any degree and any signature, including mixed-signature fields such as $K = \mathbb{Q}(\sqrt[3]{2})$). There exists a positive integer $N_K \in \mathbb{Z}_{\ge 1}$ such that the polynomial
$$h_K(T) := 1 + N_K^3 T^3 \in \mathbb{Z}[T] \subseteq \mathcal{O}_K[T]$$
satisfies
$$h_K(t) \in \mathcal{O}_K^\times \iff t = 0 \qquad \text{for all } t \in \mathcal{O}_K.$$

**Proof.**
Consider the set
$$S_K := \{x \in \mathcal{O}_K : 1 + x^3 \in \mathcal{O}_K^\times\}.$$
We first show that $S_K$ is finite. By Dirichlet's unit theorem, $\mathcal{O}_K^\times$ is a finitely generated abelian group, so the quotient $\mathcal{O}_K^\times / (\mathcal{O}_K^\times)^2$ is finite; fix a finite set $\mathcal{E} \subset \mathcal{O}_K^\times$ of coset representatives. For every $x \in S_K$, we can write $1 + x^3 = \varepsilon y^2$ for some $\varepsilon \in \mathcal{E}$ and $y \in \mathcal{O}_K^\times \subset \mathcal{O}_K$. Multiplying by $\varepsilon^2$ and setting $X = \varepsilon x \in \mathcal{O}_K$ and $Y = \varepsilon^2 y \in \mathcal{O}_K$, we obtain an $\mathcal{O}_K$-integral point $(X, Y)$ on the Mordell elliptic curve
$$E_\varepsilon \colon \quad Y^2 = X^3 + \varepsilon^3.$$
Because $\varepsilon \neq 0$ and $\operatorname{char}(K) = 0$, the cubic $X^3 + \varepsilon^3$ has three distinct roots in $\overline{\mathbb{Q}}$, so $E_\varepsilon$ is a smooth affine curve of genus $1$ over $K$. By Siegel's theorem on integral points on curves of genus $\ge 1$ over number fields (Siegel 1929; effectively by Baker–Coates 1970), $E_\varepsilon(\mathcal{O}_K)$ is finite for each $\varepsilon \in \mathcal{E}$. Since $\mathcal{E}$ is finite and $x = \varepsilon^{-1} X$, the set $S_K$ is finite.

Now let $S_K \setminus \{0\} = \{\alpha_1, \dots, \alpha_M\}$ (possibly empty), and define
$$N_K := 1 + \max\bigl(\{0\} \cup \{|N_{K/\mathbb{Q}}(\alpha_j)| : 1 \le j \le M\}\bigr) \in \mathbb{Z}_{\ge 1}.$$
Set $h_K(T) := 1 + N_K^3 T^3 \in \mathbb{Z}[T]$. Clearly $h_K(0) = 1 \in \mathcal{O}_K^\times$. Conversely, suppose $t \in \mathcal{O}_K$ satisfies $h_K(t) = 1 + (N_K t)^3 \in \mathcal{O}_K^\times$. Then $N_K t \in S_K$. If $t \neq 0$, then $N_K t = \alpha_j$ for some $1 \le j \le M$, so taking norms yields
$$N_K^{[K:\mathbb{Q}]} \cdot |N_{K/\mathbb{Q}}(t)| = |N_{K/\mathbb{Q}}(\alpha_j)|.$$
Since $t \neq 0$, $|N_{K/\mathbb{Q}}(t)| \ge 1$, whence $N_K \le N_K^{[K:\mathbb{Q}]} \le |N_{K/\mathbb{Q}}(\alpha_j)| < N_K$, a contradiction. Therefore $t = 0$. $\blacksquare$

### Corollary 4.3 (Universal Smooth Principal-Open Localization over Every Ring of Integers $\mathcal{O}_K$) [`PROVED-MOD-CITED`]
Let $K$ be an **arbitrary** number field with ring of integers $\mathcal{O}_K$.
1. Fix any rational prime $p \nmid \operatorname{disc}(K)$ (so $p \notin (K^\times)^2$) and $N_K \in \mathbb{Z}_{\ge 1}$ as in Theorem 4.2. Given any finite polynomial system $f_1(x) = \dots = f_r(x) = 0$ over $\mathcal{O}_K$ in $x = (x_1, \dots, x_n)$, define the polynomial
   $$H(x, t_1, \dots, t_r) := \prod_{i=1}^r \Bigl(1 + N_K^3 \bigl(t_i^2 - p f_i(x)^2\bigr)^3\Bigr) \in \mathcal{O}_K[x, t_1, \dots, t_r].$$
   Then the principal open subscheme
   $$U := D(H) = \operatorname{Spec} \mathcal{O}_K[x, t, y] / \bigl(H(x, t) y - 1\bigr) \subset \mathbb{A}^{n+r}_{\mathcal{O}_K}$$
   is **smooth over $\mathcal{O}_K$** of relative dimension $n + r$, **every fibre** $U_{\kappa(\mathfrak{p})}$ over every prime $\mathfrak{p} \in \operatorname{Spec} \mathcal{O}_K$ is a nonempty principal open of $\mathbb{A}^{n+r}_{\kappa(\mathfrak{p})}$ (hence smooth, geometrically integral, and rational over $\kappa(\mathfrak{p})$), and the projection $(x, t, y) \mapsto x$ induces a bijection
   $$U(\mathcal{O}_K) \xrightarrow{\;\sim\;} Z(f_1, \dots, f_r)(\mathcal{O}_K).$$
2. For **every** number field $K$, deciding whether a smooth principal open $D(H) \subset \mathbb{A}^m_{\mathcal{O}_K}$ (with all fibres nonempty, smooth, geometrically integral, and rational) has an $\mathcal{O}_K$-point is **$1$-complete** (and $\Sigma^0_1$-complete). When $K/\mathbb{Q}$ is Galois, the same holds for parameter-free equations over $\mathbb{Z}$.

**Proof.**
(1) Since $p \nmid \operatorname{disc}(K)$, $p$ is unramified in $K$, so for any prime $\mathfrak{q} \mid p$ in $\mathcal{O}_K$ we have $v_{\mathfrak{q}}(p) = 1$ (odd), whence $p \notin (K^\times)^2$. Thus $t_i^2 - p f_i(x)^2 = 0 \iff t_i = 0$ and $f_i(x) = 0$ in $\mathcal{O}_K$. A product in $\mathcal{O}_K$ is a unit iff every factor is a unit; therefore, by Theorem 4.2,
$$H(x, t) \in \mathcal{O}_K^\times \iff \forall i,\; 1 + N_K^3(t_i^2 - p f_i(x)^2)^3 \in \mathcal{O}_K^\times \iff \forall i,\; t_i = 0 \text{ and } f_i(x) = 0.$$
Hence $H(x, t) y = 1$ has a solution $(x, t, y) \in \mathcal{O}_K^{n+r+1}$ iff $f_1(x) = \dots = f_r(x) = 0$, $t = 0$, and $y = 1$. Smoothness of $U = D(H) \subset \mathbb{A}^{n+r}_{\mathcal{O}_K}$ over $\mathcal{O}_K$ is immediate. For any prime $\mathfrak{p} \in \operatorname{Spec} \mathcal{O}_K$:
- if $N_K \in \mathfrak{p}$, then every factor of $H$ reduces to $1 \pmod{\mathfrak{p}}$, so $\overline{H} = 1 \neq 0$;
- if $N_K \notin \mathfrak{p}$, then in the $i$-th factor the coefficient of $t_i^6$ is $N_K^3 \notin \mathfrak{p}$, so each factor is a nonzero polynomial in the integral domain $\kappa(\mathfrak{p})[x, t_1, \dots, t_r]$, whence their product $\overline{H}$ is nonzero.

Thus every fibre $U_{\kappa(\mathfrak{p})} = D(\overline{H}) \subset \mathbb{A}^{n+r}_{\kappa(\mathfrak{p})}$ is a nonempty principal open of affine space, hence smooth, geometrically integral, and rational over $\kappa(\mathfrak{p})$.

(2) By Koymans–Pagano (2025) and companion-paper Theorem `J:t:fg` (and `J:t:lattice(d)` for Galois $K/\mathbb{Q}$), $\mathrm{H10}(\mathcal{O}_K)$ (resp. $\mathrm{H10}_{\mathbb{Z}}(\mathcal{O}_K)$) is $1$-complete. Part (1) gives a computable many-one reduction to smooth principal opens, and solvability is c.e., so Myhill's theorem yields $1$-completeness. (Note that because $N_K, p \in \mathbb{Z}$, $H$ has integer coefficients whenever $f_1, \dots, f_r$ have integer coefficients.) $\blacksquare$
