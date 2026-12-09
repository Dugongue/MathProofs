# Symplectic and Split-Signature Distance Geometry, Variational Critical-Point Compilers, and Determinantal/Control/Homology-Jump Universality

This document establishes unconditional, characteristic-independent universality and decidability-frontier theorems across three algebraic-geometric settings:
1. **Symplectic ($\mathrm{Sp}_6$) alternating pairing completion and split-signature $(3,3)$ quadratic distance geometry** over arbitrary commutative rings, contrasted with decidable positive-definite integral distance geometry;
2. **Scheme-isomorphic quadratic, degree-$\le 3$ critical-point, Hamiltonian, and quadratic vector-field compilers**, together with an effective **isolated versus positive-dimensional component dichotomy** over $\mathbb{Z}$ and over characteristic-$0$ fields;
3. **Unimodular determinantal, skew-circuit/ABP bilinear, linear-control, and two-term homology-jump compilers**, extended via complex and real analytic sandwich theorems to rings of holomorphic, smooth, and continuous functions.

Throughout, every ring $R$ is commutative with $1$, of arbitrary characteristic (including $\operatorname{char}(R) = 2$), and need not be a domain or Noetherian unless explicitly stated. Status tags denote:
- **`[PROVED]`**: proved completely and self-containedly herein;
- **`[PROVED-MOD-CITED]`**: proved completely herein modulo standard cited theorems (specifically: Matiyasevich's theorem, Gianni–Trager–Zacharias effective primary decomposition, and the proved theorems on universal rank-$3$ matrix completion, complex/real/convolution sandwich undecidability, one-variable decidability, field degree spectra, residue inheritance, and the Boolean Laurent semiring);
- **`[OPEN]`**: open problem.

---

## 1. Symplectic Pairing Completion and Split-Signature $(3,3)$ Distance Geometry

### 1.1 Background: Universal Rank-$3$ Matrix Completion

For a commutative ring $R$ and a tuple of named constants $\mathbf c$ in $R$, let $\mathrm{H10}_{\mathbb Z}(R; \mathbf c)$ denote the solvability problem for finite systems of polynomial equations over $\mathbb{Z}[\mathbf c]$ in $R$, and let $\mathrm{MC}_k(R; \mathbf c)$ denote the partial matrix completion problem of inner dimension $k$: given finite index sets $I, J$, a subset $E \subseteq I \times J$, and target entries $c_{ij} \in \mathbb{Z}[\mathbf c]$ for $(i,j) \in E$, decide whether there exist vectors $u_i \in R^k$ ($i \in I$) and $v_j \in R^k$ ($j \in J$) such that
$$u_i^{\mathsf T} v_j = c_{ij} \qquad \text{for all } (i,j) \in E.$$

By the **Universal Rank-$3$ Matrix Completion Theorem**, for every commutative ring $R$ with $1$ (of any characteristic, domain or not) there exist $R$-independent polynomial-time many-one reductions
$$\mathrm{MC}_3(R; \mathbf c) \equiv_{\mathrm m} \mathrm{H10}_{\mathbb Z}(R; \mathbf c).$$
In particular, $\mathrm{MC}_3(\mathbb{Z})$ is $\Sigma^0_1$-complete, whereas $\mathrm{MC}_1(\mathbb{Z}) \in \mathrm{NP}$ and $\mathrm{MC}_1(K)$ is polynomial-time decidable for every field $K$.

---

### 1.2 Symplectic ($\mathrm{Sp}_6$) Alternating Pairing Completion

On $R^6 = R^3 \oplus R^3$, define the standard symplectic (alternating bilinear) form
$$\omega\bigl((x, y), (x', y')\bigr) := x^{\mathsf T} y' - y^{\mathsf T} x' = \begin{pmatrix} x \\ y \end{pmatrix}^{\mathsf T} J_6 \begin{pmatrix} x' \\ y' \end{pmatrix}, \qquad J_6 := \begin{pmatrix} 0 & I_3 \\ -I_3 & 0 \end{pmatrix}.$$
Over every commutative ring $R$ (including $\operatorname{char}(R) = 2$), $\omega$ is alternating: $\omega(w, w) = x^{\mathsf T} y - y^{\mathsf T} x = 0$ and $\omega(w, w') = -\omega(w', w)$ for all $w, w' \in R^6$. Define the symplectic group
$$\mathrm{Sp}_6(R) := \{ F \in \mathrm{GL}_6(R) : F^{\mathsf T} J_6 F = J_6 \}.$$
Let $\mathrm{Symp}_6(R; \mathbf c)$ denote the alternating pairing completion problem in $(R^6, \omega)$: given a finite set of vertices $V$, a set $E$ of unordered pairs of distinct vertices, and targets $c_{uv} \in \mathbb{Z}[\mathbf c]$ for $\{u,v\} \in E$ (with a fixed orientation $(u,v)$ per edge), decide whether there exist vectors $w_v \in R^6$ ($v \in V$) such that $\omega(w_u, w_v) = c_{uv}$ for all $(u,v) \in E$.

**Theorem 1.1 (Universal $\mathrm{Sp}_6$-Alternating Pairing Completion) `[PROVED-MOD-CITED]`.**
*Let $R$ be any commutative ring with $1$ and $\mathbf c$ a tuple of constants in $R$.*
1. *There exist $R$-independent polynomial-time many-one reductions*
   $$\mathrm{H10}_{\mathbb Z}(R; \mathbf c) \equiv_{\mathrm m} \mathrm{MC}_3(R; \mathbf c) \equiv_{\mathrm m} \mathrm{Symp}_6(R; \mathbf c).$$
2. *For every $\mathrm{MC}_3$-instance $\mathcal I$ over $\mathbb{Z}[\mathbf c]$, the compiled $\mathrm{Symp}_6$-instance $\mathcal I_{\mathrm{symp}}$ satisfies a canonical $\mathrm{Sp}_6$-equivariant isomorphism of affine schemes over $\operatorname{Spec}\mathbb{Z}[\mathbf c]$:*
   $$\mathrm{Sol}_{\mathcal I_{\mathrm{symp}}} \;\cong\; \mathrm{Sp}_6 \times_{\operatorname{Spec}\mathbb{Z}} \mathrm{Sol}_{\mathcal I}.$$
   *In particular, the diagonal action of $\mathrm{Sp}_6(R)$ on $\mathrm{Sol}_{\mathcal I_{\mathrm{symp}}}(R)$ is free, and the quotient $\mathrm{Sp}_6(R) \backslash \mathrm{Sol}_{\mathcal I_{\mathrm{symp}}}(R)$ is canonically bijective to $\mathrm{Sol}_{\mathcal I}(R)$.*

*Proof.*
The reduction $\mathrm{Symp}_6(R; \mathbf c) \le_{\mathrm m} \mathrm{H10}_{\mathbb Z}(R; \mathbf c)$ simply writes out each bilinear equation $\omega(w_u, w_v) = c_{uv}$ in coordinates. For the reverse direction, by Universal Rank-$3$ Matrix Completion it suffices to reduce $\mathrm{MC}_3(R; \mathbf c)$ to $\mathrm{Symp}_6(R; \mathbf c)$.

Given an $\mathrm{MC}_3$-instance $\mathcal I$ with unknowns $u_i \in R^3$ ($i \in I$), $v_j \in R^3$ ($j \in J$), and equations $u_i^{\mathsf T} v_j = c_{ij}$ for $(i,j) \in E$, define the $\mathrm{Symp}_6$-instance $\mathcal I_{\mathrm{symp}}$ on unknown vectors $a_1, a_2, a_3, b_1, b_2, b_3 \in R^6$, $U_i \in R^6$ ($i \in I$), and $V_j \in R^6$ ($j \in J$) by the following constraints (each unordered pair of distinct unknowns constrained at most once):
1. **Symplectic frame:** $\omega(a_k, a_\ell) = 0$ and $\omega(b_k, b_\ell) = 0$ for $1 \le k < \ell \le 3$, and $\omega(a_k, b_\ell) = \delta_{k\ell}$ for $1 \le k, \ell \le 3$.
2. **Opposite Lagrangian subspaces:** $\omega(U_i, a_k) = 0$ for $i \in I, 1 \le k \le 3$, and $\omega(V_j, b_\ell) = 0$ for $j \in J, 1 \le \ell \le 3$.
3. **Cross pairings:** $\omega(U_i, V_j) = c_{ij}$ for $(i,j) \in E$.

Let $S$ be any commutative $\mathbb{Z}[\mathbf c]$-algebra and let $(a_k, b_\ell, U_i, V_j)$ be any $S$-point of $\mathrm{Sol}_{\mathcal I_{\mathrm{symp}}}$. Form the $6 \times 6$ matrix $F = [a_1\ a_2\ a_3\ b_1\ b_2\ b_3] \in M_6(S)$. Since $\omega$ is alternating, $\omega(a_k, a_k) = \omega(b_\ell, b_\ell) = 0$ and $\omega(b_\ell, a_k) = -\omega(a_k, b_\ell) = -\delta_{k\ell}$. Thus constraint (1) is equivalent to
$$F^{\mathsf T} J_6 F = J_6.$$
Because $J_6^2 = -I_6$, setting $G := -J_6 F^{\mathsf T} J_6 \in M_6(S)$ yields
$$G F = -J_6 (F^{\mathsf T} J_6 F) = -J_6^2 = I_6.$$
Over any commutative ring $S$, a square matrix with a left inverse is invertible with two-sided inverse $F^{-1} = G$, hence $F \in \mathrm{Sp}_6(S)$ (and $F^{-1} \in \mathrm{Sp}_6(S)$, since $(F^{-1})^{\mathsf T} J_6 F^{-1} = (F^{-1})^{\mathsf T} (F^{\mathsf T} J_6 F) F^{-1} = J_6$).

Set $\widetilde U_i := F^{-1} U_i = (u_i, y_i) \in S^3 \oplus S^3$ and $\widetilde V_j := F^{-1} V_j = (x_j, v_j) \in S^3 \oplus S^3$. By definition of $F$, $F^{-1} a_k = e_k$ and $F^{-1} b_\ell = e_{3+\ell}$ (the standard basis vectors of $S^6$). Since $F^{-1}$ preserves $\omega$:
- $0 = \omega(U_i, a_k) = \omega(\widetilde U_i, e_k) = -(y_i)_k$ for $k = 1, 2, 3$, so $y_i = 0$;
- $0 = \omega(V_j, b_\ell) = \omega(\widetilde V_j, e_{3+\ell}) = (x_j)_\ell$ for $\ell = 1, 2, 3$, so $x_j = 0$;
- $c_{ij} = \omega(U_i, V_j) = \omega\bigl((u_i, 0), (0, v_j)\bigr) = u_i^{\mathsf T} v_j$ for all $(i,j) \in E$.

Thus $((u_i), (v_j)) \in \mathrm{Sol}_{\mathcal I}(S)$. Conversely, for every $F \in \mathrm{Sp}_6(S)$ and every $((u_i), (v_j)) \in \mathrm{Sol}_{\mathcal I}(S)$, defining $a_k = F e_k$, $b_\ell = F e_{3+\ell}$, $U_i = F(u_i, 0)$, and $V_j = F(0, v_j)$ yields a solution in $\mathrm{Sol}_{\mathcal I_{\mathrm{symp}}}(S)$. These two constructions are mutually inverse and functorial in $S$, establishing the $\mathrm{Sp}_6$-equivariant scheme isomorphism $\mathrm{Sol}_{\mathcal I_{\mathrm{symp}}} \cong \mathrm{Sp}_6 \times_{\operatorname{Spec}\mathbb{Z}} \mathrm{Sol}_{\mathcal I}$ and both claims. $\blacksquare$

---

### 1.3 Split-Signature $(3,3)$ Quadratic Distance Geometry

On $R^6 = R^3 \oplus R^3$, define the split-signature $(3,3)$ hyperbolic quadratic form
$$Q(x, y) := x^{\mathsf T} y = x_1 y_1 + x_2 y_2 + x_3 y_3.$$
Over any ring where $2 \in R^\times$, $Q$ diagonalizes to $\sum_{k=1}^3 \xi_k^2 - \sum_{k=1}^3 \eta_k^2$ of signature $(3,3)$; in characteristic $2$, $Q$ is the Arf-invariant-$0$ hyperbolic quadratic form of dimension $6$. Its associated polar symmetric bilinear form is
$$B_Q(w, w') := Q(w + w') - Q(w) - Q(w') = x^{\mathsf T} y' + y^{\mathsf T} x' = \begin{pmatrix} x \\ y \end{pmatrix}^{\mathsf T} H_6 \begin{pmatrix} x' \\ y' \end{pmatrix}, \qquad H_6 := \begin{pmatrix} 0 & I_3 \\ I_3 & 0 \end{pmatrix}.$$
Over **every** commutative ring $R$ with $1$ (with no division by $2$), $Q(-w') = Q(w')$ and $B_Q(w, -w') = -B_Q(w, w')$, so the squared-distance polarization identity holds identically:
$$Q(w - w') = Q(w) + Q(w') - B_Q(w, w'). \tag{1.1}$$
Define the orthogonal group of the quadratic space $(R^6, Q)$ by
$$\mathrm{O}(Q)(R) := \{ F \in \mathrm{GL}_6(R) : Q(Fw) = Q(w) \text{ for all } w \in R^6 \}.$$
Note that in characteristic $2$, preserving $B_Q$ alone ($F^{\mathsf T} H_6 F = H_6$) is strictly weaker than $F \in \mathrm{O}(Q)(R)$; the proof below enforces $F \in \mathrm{O}(Q)(R)$ directly via isotropic frame constraints.

Let $\mathrm{Dist}_{Q_{(3,3)}}(R; \mathbf c)$ denote the distance realization problem in $(R^6, Q)$: given a finite undirected graph $G = (V, E)$ and target squared distances $d_{uv} \in \mathbb{Z}[\mathbf c]$ for $\{u,v\} \in E$, decide whether there exist points $p_v \in R^6$ ($v \in V$) such that $Q(p_u - p_v) = d_{uv}$ for all $\{u,v\} \in E$.

**Theorem 1.2 (Universal Split-Signature $(3,3)$ Distance Geometry) `[PROVED-MOD-CITED]`.**
*Let $R$ be any commutative ring with $1$ (including $\operatorname{char}(R) = 2$) and $\mathbf c$ a tuple of constants in $R$.*
1. *There exist $R$-independent polynomial-time many-one reductions*
   $$\mathrm{H10}_{\mathbb Z}(R; \mathbf c) \equiv_{\mathrm m} \mathrm{MC}_3(R; \mathbf c) \equiv_{\mathrm m} \mathrm{Dist}_{Q_{(3,3)}}(R; \mathbf c).$$
2. *For every $\mathrm{MC}_3$-instance $\mathcal I$ over $\mathbb{Z}[\mathbf c]$, the compiled distance instance $\mathcal I_{\mathrm{dist}}$ satisfies a canonical equivariant isomorphism of affine schemes over $\operatorname{Spec}\mathbb{Z}[\mathbf c]$:*
   $$\mathrm{Sol}_{\mathcal I_{\mathrm{dist}}} \;\cong\; \bigl(\mathbb{A}^6 \rtimes \mathrm{O}(Q)\bigr) \times_{\operatorname{Spec}\mathbb{Z}} \mathrm{Sol}_{\mathcal I},$$
   *where $\mathbb{A}^6 \rtimes \mathrm{O}(Q)$ is the affine isometry group scheme of $(R^6, Q)$.*

*Proof.*
Clearly $\mathrm{Dist}_{Q_{(3,3)}}(R; \mathbf c) \le_{\mathrm m} \mathrm{H10}_{\mathbb Z}(R; \mathbf c)$. Conversely, given an $\mathrm{MC}_3$-instance $\mathcal I$ ($u_i^{\mathsf T} v_j = c_{ij}$ for $(i,j) \in E$), define $\mathcal I_{\mathrm{dist}}$ on unknown points $p_0, a_1, a_2, a_3, b_1, b_2, b_3, U_i$ ($i \in I$), $V_j$ ($j \in J$) in $R^6$ by the following distance constraints (each unordered pair of distinct points constrained at most once):
1. **Isotropic anchor:** $Q(a_k - p_0) = 0$, $Q(b_\ell - p_0) = 0$, $Q(U_i - p_0) = 0$, and $Q(V_j - p_0) = 0$ for all $k, \ell \in \{1,2,3\}$, $i \in I$, $j \in J$.
2. **Hyperbolic frame:** $Q(a_k - a_\ell) = 0$ and $Q(b_k - b_\ell) = 0$ for $1 \le k < \ell \le 3$, and $Q(a_k - b_\ell) = -\delta_{k\ell}$ for $1 \le k, \ell \le 3$.
3. **Opposite isotropic planes:** $Q(U_i - a_k) = 0$ for $i \in I, 1 \le k \le 3$, and $Q(V_j - b_\ell) = 0$ for $j \in J, 1 \le \ell \le 3$.
4. **Cross distances:** $Q(U_i - V_j) = -c_{ij}$ for $(i,j) \in E$.

Let $S$ be any commutative $\mathbb{Z}[\mathbf c]$-algebra and let $(p_0, a_k, b_\ell, U_i, V_j)$ be any $S$-point of $\mathrm{Sol}_{\mathcal I_{\mathrm{dist}}}$. Translate all points by $-p_0$, setting $\bar a_k = a_k - p_0$, $\bar b_\ell = b_\ell - p_0$, $\bar U_i = U_i - p_0$, $\bar V_j = V_j - p_0$. By (1), every translated vector is isotropic: $Q(\bar a_k) = Q(\bar b_\ell) = Q(\bar U_i) = Q(\bar V_j) = 0$.

For any two isotropic vectors $w, w' \in S^6$, identity (1.1) gives $B_Q(w, w') = -Q(w - w')$, and $B_Q(w, w) = 2 Q(w) = 0$. Letting $F = [\bar a_1\ \bar a_2\ \bar a_3\ \bar b_1\ \bar b_2\ \bar b_3] \in M_6(S)$, constraint (2) implies
$$F^{\mathsf T} H_6 F = H_6.$$
Since $H_6^2 = I_6$, we have $(H_6 F^{\mathsf T} H_6) F = I_6$, so $F \in \mathrm{GL}_6(S)$ with $F^{-1} = H_6 F^{\mathsf T} H_6$. Moreover, for any $w = (x, y) \in S^3 \oplus S^3$, expanding $Q(Fw) = Q\bigl(\sum_k x_k \bar a_k + \sum_\ell y_\ell \bar b_\ell\bigr)$ using $Q(\sum_r t_r w_r) = \sum_r t_r^2 Q(w_r) + \sum_{r<s} t_r t_s B_Q(w_r, w_s)$ gives
$$Q(Fw) = \sum_{k=1}^3 x_k^2 \underbrace{Q(\bar a_k)}_{0} + \sum_{\ell=1}^3 y_\ell^2 \underbrace{Q(\bar b_\ell)}_{0} + \sum_{k,\ell=1}^3 x_k y_\ell \underbrace{B_Q(\bar a_k, \bar b_\ell)}_{\delta_{k\ell}} = x^{\mathsf T} y = Q(w).$$
Hence $F \in \mathrm{O}(Q)(S)$ (valid in all characteristics, including characteristic $2$), and therefore $F^{-1} \in \mathrm{O}(Q)(S)$ preserves both $Q$ and $B_Q$.

Set $\widetilde U_i = F^{-1} \bar U_i = (u_i, y_i)$ and $\widetilde V_j = F^{-1} \bar V_j = (x_j, v_j)$. Then:
- $0 = -Q(\bar U_i - \bar a_k) = B_Q(\bar U_i, \bar a_k) = B_Q(\widetilde U_i, e_k) = (y_i)_k$ for $k = 1, 2, 3$, so $y_i = 0$;
- $0 = -Q(\bar V_j - \bar b_\ell) = B_Q(\bar V_j, \bar b_\ell) = B_Q(\widetilde V_j, e_{3+\ell}) = (x_j)_\ell$ for $\ell = 1, 2, 3$, so $x_j = 0$;
- $c_{ij} = -Q(\bar U_i - \bar V_j) = B_Q(\bar U_i, \bar V_j) = B_Q\bigl((u_i, 0), (0, v_j)\bigr) = u_i^{\mathsf T} v_j$ for all $(i,j) \in E$.

Conversely, for any $(p_0, F) \in S^6 \rtimes \mathrm{O}(Q)(S)$ and any $((u_i), (v_j)) \in \mathrm{Sol}_{\mathcal I}(S)$, setting $a_k = p_0 + F e_k$, $b_\ell = p_0 + F e_{3+\ell}$, $U_i = p_0 + F(u_i, 0)$, and $V_j = p_0 + F(0, v_j)$ solves $\mathcal I_{\mathrm{dist}}$ in $S^6$. The two maps are mutually inverse and functorial in $S$. $\blacksquare$

---

### 1.4 Contrast: Decidability of Positive-Definite Integral Distance Geometry

**Theorem 1.3 (Decidability of Positive-Definite Integral Distance Feasibility) `[PROVED]`.**
*Let $d \ge 1$ and let $Q(v) = v^{\mathsf T} A v$ be any positive-definite quadratic form on $\mathbb{Z}^d$ (with symmetric $A \in M_d(\mathbb{Z})$ positive definite over $\mathbb{R}$). Then the problem of deciding, given a finite undirected graph $G = (V, E)$ and targets $c_e \in \mathbb{Z}$ ($e \in E$), whether there exist $p_v \in \mathbb{Z}^d$ ($v \in V$) satisfying $Q(p_u - p_v) = c_{uv}$ for all $\{u,v\} \in E$, is decidable.*

*Proof.*
If any $c_e < 0$, no solution exists since $Q(v) \ge 0$ for all $v \in \mathbb{R}^d$. Assume $c_e \ge 0$ for all $e \in E$. Decompose $G$ into connected components $G_1, \dots, G_r$. Because there are no constraints between distinct components, $G$ is feasible iff every component $G_s = (V_s, E_s)$ is feasible.

Since $A$ is positive definite over $\mathbb{R}$, Lagrange's completion of squares over $\mathbb{Q}$ writes $Q(v) = \sum_{j=1}^d \alpha_j \ell_j(v)^2$ with computable $\alpha_j \in \mathbb{Q}_{>0}$ and invertible $\mathbb{Q}$-linear forms $\ell_j$, giving an explicit computable rational constant $\kappa > 0$ such that $\|v\|_\infty \le \kappa \sqrt{Q(v)}$ for all $v \in \mathbb{R}^d$ (for the Euclidean form $Q(v) = \|v\|_2^2$, $\kappa = 1$). Fix a root vertex $v_0 \in V_s$. By translation invariance of $Q(p_u - p_v)$, $G_s$ is feasible iff it has a solution with $p_{v_0} = 0$. For any $v \in V_s$, choose a simple path $v_0 = w_0, w_1, \dots, w_t = v$ in $G_s$. Using the triangle inequality for $\|\cdot\|_\infty$ and $\sqrt{c_e} \le c_e$ for every integer $c_e \ge 0$ (which handles $c_e = 0$ uniformly without case-splitting),
$$\|p_v\|_\infty = \|p_v - p_{v_0}\|_\infty \le \sum_{j=0}^{t-1} \|p_{w_{j+1}} - p_{w_j}\|_\infty \le \kappa \sum_{j=0}^{t-1} \sqrt{c_{w_j w_{j+1}}} \le \kappa \sum_{e \in E_s} c_e =: M_s.$$
Thus every solution on $G_s$ with $p_{v_0} = 0$ lies in the finite effectively computable box $([- \lfloor M_s \rfloor, \lfloor M_s \rfloor]^d \cap \mathbb{Z}^d)^{V_s \setminus \{v_0\}}$. Exhaustive verification over this box for each component $G_s$ decides feasibility. $\blacksquare$

---

### 1.5 Transfer of Analytic Sandwiches, Convolution Algebras, and Field Degree Spectra

Because the reductions in Theorems 1.1 and 1.2 are $R$-independent and polynomial-time over every commutative ring $R$ with $1$, they transfer all structural decidability and undecidability theorems for $\mathrm{H10}_{\mathbb Z}(R; \mathbf c)$ verbatim.

**Theorem 1.4 (Analytic, Convolution, and Spectral Universality of $\mathrm{Symp}_6$ and $\mathrm{Dist}_{Q_{(3,3)}}$) `[PROVED-MOD-CITED]`.**
*Let $\mathcal P \in \{\mathrm{Symp}_6,\, \mathrm{Dist}_{Q_{(3,3)}}\}$.*
1. **Complex sandwich:** *For every ring $R$ with $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C(\mathbb{C}^2, \mathbb{C})$ (including $\mathcal{O}(\mathbb{C}^2)$, entire functions of finite order or exponential type, $C^\omega(\mathbb{C}^2, \mathbb{C})$, $C^\infty(\mathbb{C}^2, \mathbb{C})$, and $C(\mathbb{C}^2, \mathbb{C})$), $\mathcal P(R; z_1, z_2)$ is undecidable and $\Sigma^0_1$-hard, witnessed by a single $R$-independent computable family whose solvable instances admit polynomial realizations in $\mathbb{Q}[z_1, z_2]^6$. By contrast, $\mathcal P(R; z)$ is decidable (even with constants in $\overline{\mathbb{Q}}[z]$) for $R \in \{C(\mathbb{C}, \mathbb{C}),\, C^\infty(\mathbb{C}, \mathbb{C}),\, C^\omega(\mathbb{C}, \mathbb{C})\}$.*
2. **Real dimension dichotomy:** *For any semialgebraic $X \subseteq \mathbb{R}^N$ whose Zariski closure is defined over $\mathbb{R}_{\mathrm{alg}}$ (with coordinate functions as constants), $\mathcal P(R)$ is undecidable and $\Sigma^0_1$-hard for every $\mathcal{N}(\mathbb{R}^N)|_X \subseteq R \subseteq C(X, \mathbb{R})$ when $\dim X \ge 2$, and decidable for $C^0, C^k, C^\infty, C^\omega$, and Nash functions when $\dim X \le 1$ and $X$ is a real algebraic curve.*
3. **Convolution sandwich:** *For every discrete abelian group $G$ of torsion-free rank $\ge 4$ with $\mathbb{Z}$-independent $a_1, a_2, a_3, a_4 \in G$, setting $g_1 = \delta_{a_1} + 2\delta_{a_2}$ and $g_2 = \delta_{a_3} + 2\delta_{a_4}$, $\mathcal P(R; g_1, g_2)$ is undecidable and $\Sigma^0_1$-hard for every convolution ring $\mathbb{Q}[G] \subseteq R \subseteq C^*(G)$ (including $\ell^1(G)$ and $C^*(G)$). The same holds for $\mathbb{C}\delta_0 \oplus L^1(\mathbb{R}^4)$ (with two Schwartz constants) and for every commutative unital $C^*$-algebra $C(X, \mathbb{C})$ admitting a topological embedding $B^4 \hookrightarrow X$.*
4. **Field degree spectra and residue inheritance:**
   - *Every Turing degree $\mathbf d$ is realized as $\deg_T \mathcal P(K) = \deg_T \mathrm{Root}(K)$ for an algebraic PAC field $K$.*
   - *Over computable fields $K$, the Turing (and tt-) degrees of $\mathcal P(K)$ are precisely the c.e. degrees, each realized in characteristic $0$ and in every characteristic $p > 0$.*
   - *The pairs $(\deg_T \mathrm{Root}(K),\, \deg_T \mathcal P(K))$ over algebraic extensions $K/\mathbb{Q}$ are precisely the pairs $(\mathbf d, \mathbf e)$ with $\mathbf e$ $\mathrm{CEA}(\mathbf d)$.*
   - *For every field $L \supseteq \mathbb{Q}$ carrying a valuation with residue field $\mathbb{Q}$ (e.g. $\mathbb{Q}((t))$, $\mathbb{Q}(t)^h$, iterated Laurent/Puiseux series over $\mathbb{Q}$, and $\mathbb{Q}(V)$ for geometrically integral $V/\mathbb{Q}$ with a smooth $\mathbb{Q}$-point), $\mathcal P(L)$ is $\Sigma^0_1$-hard.*

*Proof.*
Immediate from Theorems 1.1 and 1.2 combined with the Complex Sandwich Theorem, the One-Complex-Variable Theorem, the Real Dimension Dichotomy, the Convolution Sandwich Theorem, the Field Degree Spectra Theorem, and the Residue Inheritance Theorem. $\blacksquare$

**Open Problem 1.5 `[OPEN]`.**
*Is split-signature $(2,2)$ quadratic distance realization $\mathrm{Dist}_{Q_{(2,2)}}(\mathbb{Z})$ (or rank-$2$ integer matrix completion $\mathrm{MC}_2(\mathbb{Z})$) decidable?*

---

## 2. Variational Critical-Point Compilers and the Isolated vs. Positive-Dimensional Dichotomy

### 2.1 Scheme-Isomorphic Quadratic Gate Compilation

**Theorem 2.1 (Scheme-Isomorphic Quadratic Compiler) `[PROVED]`.**
*Let $R$ be any commutative ring with $1$, and let $f_1, \dots, f_m \in R[x_1, \dots, x_n]$ be polynomials given by an arithmetic circuit of size $s$ (over $+, -, \cdot$, and constants from $R$). Then there exists a system $Q = (q_1, \dots, q_M)$ of polynomials of degree $\le 2$ in $R[x_1, \dots, x_n, z_1, \dots, z_N]$ with $N, M = O(s)$ such that*
$$R[x_1, \dots, x_n] / (f_1, \dots, f_m) \;\cong\; R[x_1, \dots, x_n, z_1, \dots, z_N] / (q_1, \dots, q_M)$$
*as $R$-algebras. Equivalently, $\operatorname{Spec} R[x]/(f) \cong \operatorname{Spec} R[x,z]/(q)$ as affine $R$-schemes, preserved under arbitrary base change $R \to S$ (preserving $S$-points, nilpotents, tangent spaces, singularities, fibers, and deformation functors).*

*Proof.*
Order the internal gates of the circuit topologically as $g_1, \dots, g_N$ and introduce a variable $z_r$ for each $g_r$. Each gate defines an equation $q_r := z_r - h_r(x, z_1, \dots, z_{r-1}) = 0$ where $h_r$ is either a constant $c \in R$, $-u$, $u + v$, or $u \cdot v$ (with $u, v \in \{x_1, \dots, x_n, z_1, \dots, z_{r-1}\}$), so $\deg(q_r) \le 2$. Append the linear output equations $z_{r_j} = 0$ ($j = 1, \dots, m$) for the output gates computing $f_1, \dots, f_m$.

Define an $R$-algebra homomorphism $\Phi: R[x, z] \to R[x]$ by $\Phi(x_i) = x_i$ and recursively $\Phi(z_r) = h_r(x, \Phi(z_1), \dots, \Phi(z_{r-1}))$. By induction on $r$, $\Phi(z_{r_j}) = f_j(x)$ and $\Phi(q_r) = 0$, so $\Phi((q)) \subseteq (f)$ and $\Phi$ descends to $\bar\Phi: R[x,z]/(q) \to R[x]/(f)$. Conversely, in $R[x, z]/(q)$, induction on $r$ shows $z_r \equiv \Phi(z_r) \pmod{(q)}$, hence $f_j(x) = \Phi(z_{r_j}) \equiv z_{r_j} \equiv 0 \pmod{(q)}$, so the inclusion $R[x] \hookrightarrow R[x,z]$ descends to $\bar\iota: R[x]/(f) \to R[x,z]/(q)$. Since $\bar\Phi \circ \bar\iota = \mathrm{id}$ on $x_i$ and $\bar\iota \circ \bar\Phi = \mathrm{id}$ on $x_i$ and $z_r$, $\bar\Phi$ and $\bar\iota$ are mutually inverse $R$-algebra isomorphisms. Base change $-\otimes_R S$ preserves isomorphisms of $R$-algebras. $\blacksquare$

---

### 2.2 Degree-$\le 3$ Critical-Point, Hamiltonian, and Quadratic Vector-Field Compilers

**Theorem 2.2 (Critical-Point, Hamiltonian, and Quadratic Vector-Field Compilers) `[PROVED]`.**
*Let $R$ be any commutative ring with $1$ and $q = (q_1, \dots, q_m)$ a quadratic system in $R[x_1, \dots, x_n]$ ($\deg q_i \le 2$), with affine scheme $X = \operatorname{Spec} R[x]/(q)$.*
1. **Lagrange-multiplier potential (degree $\le 3$, all characteristics):** *Define $W(x, \lambda) := \sum_{i=1}^m \lambda_i q_i(x) \in R[x_1, \dots, x_n, \lambda_1, \dots, \lambda_m]$, of total degree $\le 3$. Let $\operatorname{Crit}(W) := \operatorname{Spec} R[x, \lambda]/(\nabla_{x,\lambda} W)$ be the scheme of formal critical points ($\partial W/\partial \lambda_i = q_i(x) = 0$ and $\partial W/\partial x_j = \sum_i \lambda_i \partial q_i/\partial x_j = 0$). Then the projection $\pi: \operatorname{Crit}(W) \to X$ admits the canonical zero-multiplier section $\sigma: X \to \operatorname{Crit}(W)$, $x \mapsto (x, 0)$, satisfying $\pi \circ \sigma = \mathrm{id}_X$. Consequently, for every commutative $R$-algebra $S$,*
   $$\operatorname{Crit}(W)(S) \ne \emptyset \iff X(S) \ne \emptyset.$$
2. **Hamiltonian equilibrium:** *Let $N = n + m$, $q_{\mathrm{pos}} = (x, \lambda)$, and $H(q_{\mathrm{pos}}, p) := W(q_{\mathrm{pos}}) + \sum_{k=1}^N p_k^2 \in R[q_{\mathrm{pos}}, p]$ ($\deg H \le 3$), with equilibrium locus $\operatorname{Eq}(H) := \{ (q_{\mathrm{pos}}, p) : 2p = 0,\, \nabla W(q_{\mathrm{pos}}) = 0 \}$. For every commutative $R$-algebra $S$, $\operatorname{Eq}(H)(S) \ne \emptyset \iff X(S) \ne \emptyset$. If $2$ is a non-zero-divisor in $S$, every $S$-equilibrium satisfies $p = 0$; if $2 \in R^\times$, then $\operatorname{Eq}(H) \cong \operatorname{Crit}(W)$ as $R$-schemes.*
3. **Sharp degree thresholds over $\mathbb{Z}$:**
   - *Deciding whether a polynomial $W \in \mathbb{Z}[y_1, \dots, y_N]$ of degree $\le 3$ has an integral critical point (equivalently, whether a degree-$\le 3$ Hamiltonian $H$ has an integral equilibrium, or whether a quadratic vector field $V: \mathbb{Z}^N \to \mathbb{Z}^N$ has an integral zero) is $\Sigma^0_1$-complete.*
   - *For $\deg(W) \le 2$ (equivalently, affine-linear vector fields $V(y) = Ay + b$ over $\mathbb{Z}$), integral critical-point / equilibrium existence is decidable in polynomial time via Smith normal form.*

*Proof.*
(1) Formal differentiation gives $\partial W / \partial \lambda_i = q_i(x)$ and $\partial W / \partial x_j = \sum_{i=1}^m \lambda_i (\partial q_i / \partial x_j)$ with no denominators, valid in every characteristic. Clearly $(x, \lambda) \mapsto x$ maps $\operatorname{Crit}(W)$ into $X$, and $x \mapsto (x, 0)$ satisfies $\nabla_{x,\lambda} W(x, 0) = (0, q(x)) = 0$ on $X$, giving $\pi \circ \sigma = \mathrm{id}_X$. Thus $\operatorname{Crit}(W)(S) \ne \emptyset \iff X(S) \ne \emptyset$.

(2) The Hamiltonian vector field is $(\partial H/\partial p,\, -\partial H/\partial q_{\mathrm{pos}}) = (2p,\, -\nabla W(q_{\mathrm{pos}}))$. If $(q_{\mathrm{pos}}, p) \in \operatorname{Eq}(H)(S)$, then $\nabla W(q_{\mathrm{pos}}) = 0$, so $q_{\mathrm{pos}} \in \operatorname{Crit}(W)(S)$. Conversely, if $q_{\mathrm{pos}} \in \operatorname{Crit}(W)(S)$, then $(q_{\mathrm{pos}}, 0) \in \operatorname{Eq}(H)(S)$ in every characteristic. When $2$ is a non-zero-divisor in $S$, $2p = 0 \implies p = 0$; when $2 \in R^\times$, the ideal $(2p_1, \dots, 2p_N) = (p_1, \dots, p_N)$, giving $\operatorname{Eq}(H) \cong \operatorname{Crit}(W)$.

(3) Over $\mathbb{Z}$, $\Sigma^0_1$-membership is search, and $\Sigma^0_1$-hardness follows from Matiyasevich's theorem via Theorem 2.1 and (1)–(2) (noting that $\nabla W: \mathbb{Z}^{n+m} \to \mathbb{Z}^{n+m}$ is a square quadratic vector field). For $\deg(W) \le 2$, $\nabla W(y) = A y + b$ is affine-linear over $\mathbb{Z}$; computing the Smith normal form $U A V = \operatorname{diag}(d_1, \dots, d_r, 0, \dots, 0)$ decides $A y = -b$ over $\mathbb{Z}$ in polynomial time. $\blacksquare$

---

### 2.3 Energy Gaps and False-Positive Gaps of Decidable Relaxations

**Theorem 2.3 (Quartic Energy Gap and Complete False-Positive Gaps) `[PROVED-MOD-CITED]`.**
1. *For any quadratic system $q_1, \dots, q_m \in \mathbb{Z}[x_1, \dots, x_n]$, the quartic polynomial $E(x) := \sum_{i=1}^m q_i(x)^2$ satisfies $E(x) \in \mathbb{Z}_{\ge 0}$ for all $x \in \mathbb{Z}^n$, so either $\inf_{x \in \mathbb{Z}^n} E(x) = 0$ or $\inf_{x \in \mathbb{Z}^n} E(x) \ge 1$. Distinguishing $\inf_{\mathbb{Z}^n} E = 0$ from $\inf_{\mathbb{Z}^n} E \ge 1$ is $\Sigma^0_1$-complete.*
2. *Let $P \subseteq \mathbb{N}$ be any $\Sigma^0_1$-complete set and let $R \supseteq P$ be any decidable superset (a sound decidable relaxation of $P$). Then the false-positive gap $G := R \setminus P$ is $\Pi^0_1$-complete.*
3. *In particular, the convex-hull (interval) quotient of the Boolean Laurent semiring $\mathbb{B}[\mathbb{Z}]$—consisting of $\{\emptyset\} \cup \{[a, b] \cap \mathbb{Z} : a \le b\}$ under convexified union and Minkowski sum—has a decidable existential theory (via Presburger arithmetic), while solvability over $\mathbb{B}[\mathbb{Z}]$ is $\Sigma^0_1$-complete; hence the set of $\mathbb{B}[\mathbb{Z}]$-unsolvable systems that admit interval-quotient solutions is $\Pi^0_1$-complete.*

*Proof.*
(1) Immediate from $E(x) = 0 \iff \forall i,\, q_i(x) = 0$ on $\mathbb{Z}^n$ and Theorem 2.1.
(2) Since $P$ is undecidable and $R$ is decidable with $P \subseteq R$, $G = R \setminus P$ is nonempty; fix $g_0 \in G$. Because $\overline{G} = \overline{R} \cup P$ is $\Sigma^0_1$, $G \in \Pi^0_1$. Define the computable map $f(x) := x$ if $x \in R$, and $f(x) := g_0$ if $x \notin R$. If $x \notin P$ and $x \in R$, then $f(x) = x \in G$; if $x \notin P$ and $x \notin R$, then $f(x) = g_0 \in G$; if $x \in P$, then $x \in R$ so $f(x) = x \notin G$. Hence $\overline{P} \le_{\mathrm m} G$, so $G$ is $\Pi^0_1$-complete.
(3) For finite nonempty subsets $A, B \subseteq \mathbb{Z}$, $\mathrm{conv}(A + B) = \mathrm{conv}(A) + \mathrm{conv}(B)$ and $\mathrm{conv}(A \cup B) = \mathrm{conv}(\mathrm{conv}(A) \cup \mathrm{conv}(B))$, so $\mathrm{conv}$ is a surjective semiring homomorphism from $\mathbb{B}[\mathbb{Z}]$ onto the interval semiring $\mathcal I(\mathbb{Z})$. Representing each variable as either $\emptyset$ or an ordered pair $(a, b) \in \mathbb{Z}^2$ with $a \le b$, the operations $\emptyset \oplus X = X$, $[a,b] \oplus [c,d] = [\min(a,c), \max(b,d)]$, $\emptyset \odot X = \emptyset$, and $[a,b] \odot [c,d] = [a+c, b+d]$ are quantifier-free Presburger definable, so solvability over $\mathcal I(\mathbb{Z})$ is decidable and forms a sound relaxation of solvability over $\mathbb{B}[\mathbb{Z}]$. By the Boolean Laurent Semiring Theorem, solvability over $\mathbb{B}[\mathbb{Z}]$ is $\Sigma^0_1$-complete, so (2) applies. $\blacksquare$

---

### 2.4 Isolated vs. Positive-Dimensional Component Dichotomy

For any polynomial system $f = (f_1, \dots, f_m) \in \mathbb{Z}[x_1, \dots, x_n]$ defining $V = V(f) \subset \mathbb{A}^n_{\mathbb{Q}}$, decompose $V$ into
$$V = V^{(0)} \cup V^{(\ge 1)},$$
where $V^{(0)}$ is the union of all $0$-dimensional irreducible components of $V$ (the **geometrically isolated points** of $V(\mathbb{C})$) and $V^{(\ge 1)}$ is the union of all irreducible components of $V$ of dimension $\ge 1$.

**Theorem 2.4 (Isolated vs. Positive-Dimensional Component Dichotomy) `[PROVED-MOD-CITED]`.**
1. **Effective decomposition:** *Given $f = (f_1, \dots, f_m) \in \mathbb{Z}[x_1, \dots, x_n]$, one can effectively compute ideals $I^{(0)}, I^{(\ge 1)} \subset \mathbb{Q}[x_1, \dots, x_n]$ defining $V^{(0)}$ and $V^{(\ge 1)}$.*
2. **Over $\mathbb{Z}$ (sharp decidability split):**
   - *Deciding whether $V^{(0)}(\mathbb{Z}) \ne \emptyset$ (and computing the entire finite set $V^{(0)}(\mathbb{Z})$) is **decidable**.*
   - *In particular, deciding whether a polynomial $W \in \mathbb{Z}[y_1, \dots, y_N]$ (of any degree) has a **non-degenerate** integral critical point ($\nabla W(a) = 0$ and $\det \operatorname{Hess} W(a) \ne 0$) or a **geometrically isolated** integral critical point ($a \in \operatorname{Crit}(W)^{(0)}(\mathbb{Z})$) is **decidable**.*
   - *By contrast, deciding whether $V^{(\ge 1)}(\mathbb{Z}) \ne \emptyset$, whether $\operatorname{Crit}(W)^{(\ge 1)}(\mathbb{Z}) \ne \emptyset$, or whether $W$ has a **degenerate** integral critical point ($\nabla W(a) = 0$ and $\det \operatorname{Hess} W(a) = 0$) is **$\Sigma^0_1$-complete** (already for $\deg W \le 3$).*
3. **Over characteristic-$0$ fields (exact Turing-degree split):**
   - *For every field $K$ of characteristic $0$, deciding $V^{(0)}(K) \ne \emptyset$ (and likewise non-degenerate $K$-critical-point existence) is truth-table equivalent to $\mathrm{Root}(K)$ (uniformly in $K$), whereas deciding $V^{(\ge 1)}(K) \ne \emptyset$ (and $\operatorname{Crit}(W)^{(\ge 1)}(K) \ne \emptyset$ for $\deg W \le 3$) is many-one equivalent to $\mathrm{H10}(K)$.*
   - *Consequently, for every pair of Turing degrees $(\mathbf d, \mathbf e)$ with $\mathbf e$ $\mathrm{CEA}(\mathbf d)$, there exists an algebraic field $K/\mathbb{Q}$ in which isolated (and non-degenerate) critical-point existence has Turing degree $\mathbf d$, while positive-dimensional (and degenerate) cubic critical-point existence has Turing degree $\mathbf e$. In particular, there exists a computable algebraic field $K/\mathbb{Q}$ where isolated/non-degenerate critical-point existence is decidable, while degenerate cubic critical-point existence is $\Sigma^0_1$-complete.*

*Proof.*
(1) By effective primary decomposition in $\mathbb{Q}[x_1, \dots, x_n]$ (Gianni–Trager–Zacharias), we effectively compute the minimal primes $\mathfrak p_1, \dots, \mathfrak p_r$ of $(f)$ in $\mathbb{Q}[x_1, \dots, x_n]$ and the Krull dimension $\dim(\mathbb{Q}[x]/\mathfrak p_s)$ of each. Taking $I^{(0)} = \bigcap_{\dim \mathfrak p_s = 0} \mathfrak p_s$ and $I^{(\ge 1)} = \bigcap_{\dim \mathfrak p_s \ge 1} \mathfrak p_s$ (with empty intersection equal to $(1)$) yields the desired ideals.

(2) Since $\dim(\mathbb{Q}[x]/I^{(0)}) \le 0$, if $I^{(0)} \ne (1)$ then for each coordinate $x_k$ ($1 \le k \le n$), elimination (via Gröbner bases) effectively computes a nonzero univariate polynomial $g_k(x_k) \in I^{(0)} \cap \mathbb{Z}[x_k]$. Every $a = (a_1, \dots, a_n) \in V^{(0)}(\mathbb{Z})$ satisfies $g_k(a_k) = 0$ for all $k$. By the rational root theorem, the integer roots of each $g_k$ form a finite, effectively computable set; testing every tuple in their Cartesian product against generators of $I^{(0)}$ effectively computes $V^{(0)}(\mathbb{Z})$.

For any $W \in \mathbb{Z}[y_1, \dots, y_N]$, if $\nabla W(a) = 0$ and $\det \operatorname{Hess} W(a) \ne 0$, then by the holomorphic inverse function theorem $\nabla W: \mathbb{C}^N \to \mathbb{C}^N$ is a local biholomorphism at $a$, so $a$ is an isolated point of $\operatorname{Crit}(W)(\mathbb{C})$, i.e. $a \in \operatorname{Crit}(W)^{(0)}(\mathbb{Z})$. Computing the finite set $\operatorname{Crit}(W)^{(0)}(\mathbb{Z})$ and evaluating $\det \operatorname{Hess} W(a)$ at each point decides non-degenerate integral critical-point existence.

For the $\Sigma^0_1$-completeness half: clearing denominators in generators of $I^{(\ge 1)}$ gives $h_1, \dots, h_s \in \mathbb{Z}[x]$ whose common integer zeros are precisely $V^{(\ge 1)}(\mathbb{Z})$, proving $\Sigma^0_1$-membership. For hardness, given any Diophantine system $f(x) = 0$ in $\mathbb{Z}[x_1, \dots, x_n]$, compile it to a quadratic system $q(x, z) = 0$ by Theorem 2.1, form $W(x, z, \lambda, t) := \sum_i \lambda_i q_i(x, z)$ with one extra dummy variable $t$ not appearing in $W$. Because $t$ is unconstrained, every irreducible component of $\operatorname{Crit}(W)$ has dimension $\ge 1$, so $\operatorname{Crit}(W) = \operatorname{Crit}(W)^{(\ge 1)}$, and $\partial W/\partial t \equiv 0$ forces $\det \operatorname{Hess} W \equiv 0$ identically. Hence
$$V(f)(\mathbb{Z}) \ne \emptyset \iff \operatorname{Crit}(W)^{(\ge 1)}(\mathbb{Z}) \ne \emptyset \iff \exists a \in \mathbb{Z}^N\, (\nabla W(a) = 0 \wedge \det \operatorname{Hess} W(a) = 0).$$

(3) Over any characteristic-$0$ field $K$, each $0$-dimensional prime $\mathfrak p_s$ has $\mathbb{Q}[x]/\mathfrak p_s \cong L_s$, a finite extension of $\mathbb{Q}$ with an effectively computable primitive element $\alpha_s$ and minimal polynomial $\mu_s(T) \in \mathbb{Z}[T]$. Then $V^{(0)}(K) \ne \emptyset$ iff $\bigvee_{\dim \mathfrak p_s = 0} \exists t \in K\, (\mu_s(t) = 0)$, which is a computable positive Boolean combination of $\mathrm{Root}(K)$ queries; conversely, a univariate polynomial $\mu(T) \in \mathbb{Z}[T]$ has $V(\mu) = V(\mu)^{(0)}$, and for $W(y) = \int \mu(y)\, dy$ (multiplying by $\operatorname{lcm}(1, \dots, \deg\mu + 1)$ to clear denominators) every simple root of $\mu$ is a non-degenerate critical point of $W$ (passing to the squarefree part $\mu / \gcd(\mu, \mu')$ ensures all roots are simple). Thus both problems are $\equiv_{\mathrm{tt}} \mathrm{Root}(K)$. Meanwhile, the dummy-variable construction $W(x, z, \lambda, t)$ yields $\mathrm{H10}(K) \le_{\mathrm m} \{ W : \operatorname{Crit}(W)^{(\ge 1)}(K) \ne \emptyset \} \le_{\mathrm m} \mathrm{H10}(K)$ (using $I^{(\ge 1)}$ for the upper reduction). The Turing-degree realization then follows directly from the Field Degree Spectra Theorem. $\blacksquare$

---

## 3. Determinantal, Skew-Circuit Bilinear, Linear-Control, and Homology-Jump Compilers

### 3.1 Skew-Circuit / ABP Bilinear Compilation with $n + 1$ Left Variables

**Theorem 3.1 (Skew-Circuit / ABP Bilinear Compiler) `[PROVED]`.**
*Let $R$ be any commutative ring with $1$. Any system of polynomial equations $f_1(z) = \dots = f_m(z) = 0$ in $n$ variables $z_1, \dots, z_n$ over $R$ computed by a skew arithmetic circuit (where every multiplication gate multiplies an arbitrary gate by an input variable $z_i$ or a constant) of size $s$ compiles in linear time to a bilinear system of $O(s)$ equations of the form $\sum \alpha_{ij} x_i w_j = c$ using only $n + 1$ left variables $x_0, x_1, \dots, x_n$ and $O(s)$ right variables $w_0, (w_g)_{g}$, solvable in $R$ iff $f_1(z) = \dots = f_m(z) = 0$ is solvable in $R$.*

*Proof.*
Introduce left variables $x_0, x_1, \dots, x_n$ and right variables $w_0$ and $w_g$ (one per gate $g$). Impose the frame equation $x_0 w_0 = 1$, forcing $x_0 \in R^\times$ and $w_0 = x_0^{-1}$. Decode inputs by $z_i := x_i w_0$ and gate values by $v_g := x_0 w_g$ (so $w_g = v_g w_0$). Encode gates by purely bilinear equations:
- Input gate $g$ for $z_i$: $x_0 w_g - x_i w_0 = 0 \iff v_g = z_i$;
- Constant gate $g$ for $c \in R$: $x_0 w_g = c \iff v_g = c$;
- Addition gate $g = a + b$: $x_0 w_g - x_0 w_a - x_0 w_b = 0 \iff v_g = v_a + v_b$;
- Skew multiplication gate $g = z_i \cdot a$: $x_0 w_g - x_i w_a = 0$. Since $x_i w_a = x_i (v_a w_0) = (x_i w_0) v_a = z_i v_a$, this holds iff $v_g = z_i v_a$;
- Output gate $g$ constrained to $0$: $x_0 w_g = 0 \iff v_g = 0$.

Conversely, any solution $z \in R^n$ lifts via $x_0 = w_0 = 1$, $x_i = z_i$, and $w_g = v_g(z)$. $\blacksquare$

*Remark (Resource distinction).* For a general multiplication gate $g = a \cdot b$ between two internal gates, encoding $v_g = v_a v_b$ with a single bilinear product requires placing $a$ on the left (introducing a left variable $x_a$ with $x_a w_0 = x_0 w_a$), which increases the number of left variables to $O(s)$ rather than $n + 1$. Thus linear-size compilation with $n + 1$ left variables reflects the skew-circuit / algebraic branching program ($\mathrm{VBP}$) structure, not arbitrary arithmetic circuits ($\mathrm{VP}$).

---

### 3.2 Unimodular Determinantal Compiler over Arbitrary Commutative Rings

**Theorem 3.2 (Unimodular Determinantal Compiler) `[PROVED]`.**
*Let $R$ be any commutative ring with $1$ and let $P(x_1, \dots, x_n) \in R[x_1, \dots, x_n]$ be computed by an algebraic branching program (DAG with source $s$, sink $t \ne s$, and affine-linear edge weights in $R[x]_{\le 1}$) on $m \ge 2$ vertices. Then there exists an explicitly computable $(m+1) \times (m+1)$ affine-linear matrix pencil $M(x) \in M_{m+1}(R[x]_{\le 1})$ and unimodular matrices $Q_1(x), Q_2(x) \in \mathrm{SL}_{m+1}(R[x])$ such that*
$$Q_1(x) M(x) Q_2(x) = \begin{pmatrix} I_m & 0 \\ 0 & P(x) \end{pmatrix}. \tag{3.1}$$
*Consequently:*
1. *$\det M(x) = P(x)$, and $\operatorname{coker}\bigl(M(x): R[x]^{m+1} \to R[x]^{m+1}\bigr) \cong R[x]/(P(x))$ as $R[x]$-modules.*
2. *For every commutative $R$-algebra $S$ and every $a \in S^n$, specializing $x \mapsto a$ gives $\det M(a) = P(a)$,*
   $$\operatorname{coker}\bigl(M(a): S^{m+1} \to S^{m+1}\bigr) \cong S / (P(a)), \qquad \ker\bigl(M(a): S^{m+1} \to S^{m+1}\bigr) \cong \mathrm{Ann}_S(P(a)).$$
   *In particular, $\operatorname{coker} M(a) \cong S$ as an $S$-module iff $P(a) = 0$; and when $S = K$ is a field, $\dim_K \ker M(a) = \dim_K \operatorname{coker} M(a) = 1$ if $P(a) = 0$ and $0$ if $P(a) \ne 0$.*
3. *The symmetric affine-linear pencil $S(x) := \begin{pmatrix} 0 & M(x) \\ M(x)^{\mathsf T} & 0 \end{pmatrix} \in M_{2(m+1)}(R[x]_{\le 1})$ satisfies $\det S(x) = (-1)^{m+1} P(x)^2$; over any field $K$, $\dim_K \ker S(a) = 2$ if $P(a) = 0$ and $0$ otherwise.*

*Proof.*
Order the vertices $\{1, \dots, m\}$ topologically so that $s = 1$, $t = m$, and every directed edge $(u, v)$ has $u < v$. Let $A(x) \in M_m(R[x]_{\le 1})$ be the weighted adjacency matrix of the DAG. Since $A(x)$ is strictly upper triangular, $A(x)^m = 0$, so $B(x) := I_m - A(x)$ is unit upper triangular with $\det B(x) = 1$ and polynomial inverse
$$B(x)^{-1} = \sum_{k=0}^{m-1} A(x)^k \in \mathrm{SL}_m(R[x]).$$
The $(s, t)$-entry of $B(x)^{-1}$ is the sum of weights of all directed $s \to t$ paths, namely $e_s^{\mathsf T} B(x)^{-1} e_t = P(x)$. Define the affine-linear pencil
$$M(x) := \begin{pmatrix} B(x) & e_t \\ -e_s^{\mathsf T} & 0 \end{pmatrix} \in M_{m+1}(R[x]_{\le 1}),$$
and the unimodular matrices
$$L(x) := \begin{pmatrix} I_m & 0 \\ e_s^{\mathsf T} B(x)^{-1} & 1 \end{pmatrix}, \qquad U(x) := \begin{pmatrix} I_m & -B(x)^{-1} e_t \\ 0 & 1 \end{pmatrix} \in \mathrm{SL}_{m+1}(R[x]).$$
Direct block multiplication gives
$$L(x) M(x) U(x) = \begin{pmatrix} B(x) & e_t \\ 0 & e_s^{\mathsf T} B(x)^{-1} e_t \end{pmatrix} \begin{pmatrix} I_m & -B(x)^{-1} e_t \\ 0 & 1 \end{pmatrix} = \begin{pmatrix} B(x) & 0 \\ 0 & P(x) \end{pmatrix}.$$
Setting $Q_1(x) := \operatorname{diag}(B(x)^{-1}, 1) L(x) \in \mathrm{SL}_{m+1}(R[x])$ and $Q_2(x) := U(x) \in \mathrm{SL}_{m+1}(R[x])$ establishes (3.1).

Since $Q_1(x), Q_2(x)$ are unimodular, (1) and (2) follow immediately from (3.1) (noting for $\operatorname{coker} M(a) \cong S$ that $\mathrm{Ann}_S(S/(P(a))) = (P(a))$ equals $\mathrm{Ann}_S(S) = (0)$ iff $P(a) = 0$, valid over every commutative ring $S$ with $1$). For (3), swapping the two $(m+1)$-column blocks requires $(m+1)^2 \equiv m + 1 \pmod 2$ column transpositions, giving $\det S(x) = (-1)^{m+1} \det(M(x)) \det(M(x)^{\mathsf T}) = (-1)^{m+1} P(x)^2$, and $\ker S(a) = \ker(M(a)^{\mathsf T}) \oplus \ker(M(a))$. $\blacksquare$

---

### 3.3 Integral Matrix Singularity, Linear Control, and Two-Term Homology Jumps

**Theorem 3.3 (Integral Determinantal, Control, and Homology-Jump Completeness) `[PROVED]`.**
*Each of the following decision problems for an affine-linear integer matrix pencil $M(x) = M_0 + \sum_{i=1}^n x_i M_i \in M_N(\mathbb{Z}[x]_{\le 1})$ is $\Sigma^0_1$-complete (and already for a single fixed universal $n$ and $N$ with one varying integer parameter):*
1. **Integral matrix singularity (and spectral zero):** *Decide whether there exists $a \in \mathbb{Z}^n$ such that $\det M(a) = 0$ (equivalently, $0$ is an eigenvalue of $M(a)$, or of the symmetric pencil $S(a)$).*
2. **Linear control uncontrollability:** *For the affine-linear control family $(A = 0,\, B(x) = M(x))$, decide whether there exists $a \in \mathbb{Z}^n$ such that the linear system $\dot \xi = A \xi + B(a) \eta$ is uncontrollable over $\mathbb{Q}$ (i.e., the controllability matrix $[B(a)\ AB(a)\ \dots\ A^{N-1}B(a)]$ has rank $< N$).*
3. **Two-term homology jump:** *For the two-term free chain complex $C_\bullet(x): 0 \to \mathbb{Z}^N \xrightarrow{M(x)} \mathbb{Z}^N \to 0$, decide whether there exists $a \in \mathbb{Z}^n$ such that $H_0(C_\bullet(a) \otimes_{\mathbb{Z}} \mathbb{Q}) \ne 0$ (equivalently, $H_1(C_\bullet(a) \otimes_{\mathbb{Z}} \mathbb{Q}) \ne 0$, or $\operatorname{coker}_{\mathbb{Z}} M(a)$ has rank $\ge 1$, i.e., $\operatorname{coker}_{\mathbb{Z}} M(a) \cong \mathbb{Z}$).*

*Proof.*
$\Sigma^0_1$-membership of all three problems is immediate by searching $a \in \mathbb{Z}^n$ and checking $\det M(a) = 0$. For $\Sigma^0_1$-hardness, given any Diophantine polynomial $P \in \mathbb{Z}[x_1, \dots, x_n]$ (or a universal DPRM polynomial $P(t, x_1, \dots, x_n)$ with parameter $t$), represent $P$ by an ABP (for example, as a sum of monomial paths) and apply Theorem 3.2 to obtain $M(x) \in M_N(\mathbb{Z}[x]_{\le 1})$ with $Q_1(x) M(x) Q_2(x) = \operatorname{diag}(I_{N-1}, P(x))$. Since $A = 0$, the controllability matrix is $[M(a)\ 0\ \dots\ 0]$, which has rank $< N$ iff $\det M(a) = 0$. By Theorem 3.2(2), for every $a \in \mathbb{Z}^n$,
$$P(a) = 0 \iff \det M(a) = 0 \iff \operatorname{rank}_{\mathbb{Q}} M(a) < N \iff \dim_{\mathbb{Q}} H_0(C_\bullet(a) \otimes \mathbb{Q}) = 1 \iff \operatorname{coker}_{\mathbb{Z}} M(a) \cong \mathbb{Z}.$$
$\blacksquare$

---

### 3.4 Analytic Sandwich Extensions for Matrix Pencils, Control, and Homology Jumps

When transferring Theorem 3.3 from $\mathbb{Z}$ to rings of complex-valued functions $R \subseteq C(\mathbb{C}^2, \mathbb{C})$, a key algebraic subtlety arises: because $C(\mathbb{C}^2, \mathbb{C})$ contains $i = \sqrt{-1}$, a finite system $P_1 = \dots = P_k = 0$ cannot be collapsed to a single equation $\sum_{j=1}^k P_j^2 = 0$. Instead, the block-diagonal pencil $M = \operatorname{diag}(M_1, \dots, M_k)$ gives an exact **corank-$k$** reduction valid over every commutative ring $R$ with $1$, while over **real** function rings $R \subseteq C(X, \mathbb{R})$ the sum-of-squares collapse preserves **corank-$1$** singularity.

**Theorem 3.4 (Analytic and Convolution Sandwich Laws for Matrix Pencils, Control, and Homology Jumps) `[PROVED-MOD-CITED]`.**
1. **Complex sandwich ($\mathbb{C}^2$ vs. $\mathbb{C}$, corank-$k$):**
   *There is a computable map sending each integer Diophantine system $G$ to an affine-linear matrix pencil $M_G(z_1, z_2, u) \in M_N(\mathbb{Z}[z_1, z_2, u]_{\le 1})$ and an integer $k \ge 1$ such that, for every ring $R$ with*
   $$\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C(\mathbb{C}^2, \mathbb{C}),$$
   *the following are equivalent:*
   - *(a) $G$ has an integer solution;*
   - *(b) there exists $u \in R^n$ such that $\operatorname{rank}_{\mathbb{C}} M_G(z, u(z)) \le N - k$ for all $z \in \mathbb{C}^2$ (equivalently, all $(N - k + 1) \times (N - k + 1)$ minors of $M_G(z, u)$ vanish in $R$);*
   - *(c) there exists $u \in R^n$ such that the linear control system $(A = 0,\, B = M_G(z, u))$ has at least $k$ uncontrollable modes at every $z \in \mathbb{C}^2$;*
   - *(d) there exists $u \in R^n$ such that the two-term complex $0 \to R^N \xrightarrow{M_G(z,u)} R^N \to 0$ has $H_0 \cong R^k$ (equivalently, $\dim_{\mathbb{C}} H_0(z) = \dim_{\mathbb{C}} H_1(z) = k$ for all $z \in \mathbb{C}^2$).*
   *Moreover, when $G$ is solvable, $u$ can be chosen in $\mathbb{Q}[z_1, z_2]^n$. Hence all three problems (corank-$k$ matrix degeneracy, $k$-mode uncontrollability, and corank-$k$ homology jump) are undecidable and $\Sigma^0_1$-hard for every such $R$ (including $\mathcal{O}(\mathbb{C}^2)$, finite-order/exponential-type entire functions, $C^\omega$, $C^\infty$, and $C^0$ on $\mathbb{C}^2$).*
   *By contrast, over $C(\mathbb{C}, \mathbb{C})$, $C^\infty(\mathbb{C}, \mathbb{C})$, and $C^\omega(\mathbb{C}, \mathbb{C})$ (with affine pencils over $\overline{\mathbb{Q}}[z, u]$), all of these problems—both corank-$1$ and corank-$k$—are **decidable**.*
2. **Real dimension dichotomy ($\dim X \ge 2$ vs. $\dim X \le 1$, corank-$1$):**
   *Let $X \subseteq \mathbb{R}^d$ be a semialgebraic set whose Zariski closure is defined over $\mathbb{R}_{\mathrm{alg}}$.*
   - *If $\dim X \ge 2$, then for every ring $\mathcal{N}(\mathbb{R}^d)|_X \subseteq R \subseteq C(X, \mathbb{R})$ (including $C^0, C^k, C^\infty, C^\omega$, and Nash functions on $X$), **corank-$1$** matrix singularity ($\det M(x, u) = 0$ on $X$), **1-mode** linear-control uncontrollability ($\operatorname{rank}_{\mathbb{R}} B(x, u(x)) < N$ on $X$), and **corank-$1$** homology jump ($\operatorname{coker}_R M(x, u) \cong R$) for affine-linear pencils $M(x, u)$ are undecidable and $\Sigma^0_1$-hard.*
   - *If $\dim X \le 1$ and $X$ is a real algebraic curve, all of these problems (for both corank-$1$ and corank-$k$) are **decidable** over $C^0, C^k, C^\infty, C^\omega$, and Nash functions on $X$.*
3. **Convolution sandwich (corank-$k$):**
   *For every discrete abelian group $G$ of torsion-free rank $\ge 4$ and every convolution ring $\mathbb{Q}[G] \subseteq R \subseteq C^*(G)$ (with $g_1 = \delta_{a_1} + 2\delta_{a_2}$, $g_2 = \delta_{a_3} + 2\delta_{a_4}$), and for $\mathbb{C}\delta_0 \oplus L^1(\mathbb{R}^4)$ (with two Schwartz constants), corank-$k$ matrix degeneracy ($\operatorname{Fitt}_{k-1}(\operatorname{coker}_R M) = 0$), $k$-mode uncontrollability, and corank-$k$ homology jump ($\operatorname{coker}_R M \cong R^k$) for affine-linear pencils are undecidable and $\Sigma^0_1$-hard.*

*Proof.*
(1) Given $G$, let $S_G = \{P_1(z_1, z_2, u) = 0, \dots, P_k(z_1, z_2, u) = 0\}$ be the finite polynomial system over $\mathbb{Z}[z_1, z_2]$ from the Complex Sandwich Theorem, solvable in every $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C(\mathbb{C}^2, \mathbb{C})$ iff $G \in \mathrm{H10}(\mathbb{Z})$ (with solutions in $\mathbb{Q}[z_1, z_2]^n$ when solvable). Apply Theorem 3.2 to each $P_j$ to obtain an affine-linear pencil $M_j(z_1, z_2, u) \in M_{m_j + 1}(\mathbb{Z}[z_1, z_2, u]_{\le 1})$ with $Q_{1,j} M_j Q_{2,j} = \operatorname{diag}(I_{m_j}, P_j)$. Form the block-diagonal affine-linear pencil
$$M_G(z_1, z_2, u) := \operatorname{diag}(M_1, \dots, M_k) \in M_N(\mathbb{Z}[z_1, z_2, u]_{\le 1}), \qquad N := \sum_{j=1}^k (m_j + 1).$$
Then $M_G$ is $\mathrm{SL}_N(\mathbb{Z}[z_1, z_2, u])$-equivalent to $\operatorname{diag}(I_{N-k}, P_1, \dots, P_k)$. Hence for any commutative ring $R$ containing $\mathbb{Z}[z_1, z_2]$ and any $u \in R^n$:
- The ideal of $(N - k + 1) \times (N - k + 1)$ minors of $M_G(z, u)$ (which equals $\operatorname{Fitt}_{k-1}(\operatorname{coker}_R M_G(z, u))$) is precisely $(P_1(z, u), \dots, P_k(z, u)) \subseteq R$.
- Therefore, all $(N - k + 1)$-minors vanish in $R$ iff $P_1(z, u) = \dots = P_k(z, u) = 0$ in $R$.
- Since $R \subseteq C(\mathbb{C}^2, \mathbb{C})$, $P_j(z, u) = 0$ in $R$ iff $P_j(z, u(z)) = 0$ for all $z \in \mathbb{C}^2$, iff $\operatorname{rank}_{\mathbb{C}} M_G(z, u(z)) = N - k$ (equivalently $\le N - k$) for all $z \in \mathbb{C}^2$.
- Moreover, $\operatorname{coker}_R M_G(z, u) \cong \bigoplus_{j=1}^k R / (P_j(z, u))$ is isomorphic to $R^k$ iff its $(k-1)$-st Fitting ideal $(P_1(z, u), \dots, P_k(z, u))$ equals $\operatorname{Fitt}_{k-1}(R^k) = (0)$, iff $P_1(z, u) = \dots = P_k(z, u) = 0$ in $R$.

This proves (a)$\iff$(b)$\iff$(c)$\iff$(d). Over $C(\mathbb{C}, \mathbb{C})$, $C^\infty(\mathbb{C}, \mathbb{C})$, and $C^\omega(\mathbb{C}, \mathbb{C})$, the vanishing of all $(N - k + 1)$-minors of an affine pencil $M(z, u)$ is a finite system of polynomial equations over $\overline{\mathbb{Q}}[z]$, which is decidable by the One-Complex-Variable Theorem.

(2) By the Real Dimension Dichotomy, when $\dim X \ge 2$ there is a computable family of systems $P_1(x, u) = \dots = P_k(x, u) = 0$ over $\mathbb{Z}[x]$ whose solvability in every $\mathcal{N}(\mathbb{R}^d)|_X \subseteq R \subseteq C(X, \mathbb{R})$ is $\Sigma^0_1$-hard. Because $R \subseteq C(X, \mathbb{R})$ is real-valued,
$$P(x, u) := \sum_{j=1}^k P_j(x, u)^2 = 0 \text{ in } R \iff P_1(x, u) = \dots = P_k(x, u) = 0 \text{ in } R.$$
Applying Theorem 3.2 to the single polynomial $P$ produces a single affine-linear pencil $M(x, u) \in M_N(\mathbb{Z}[x, u]_{\le 1})$ with $\det M(x, u) = P(x, u)$ and $\operatorname{coker}_R M(x, u) \cong R/(P(x, u))$, yielding corank-$1$ undecidability. When $\dim X \le 1$ and $X$ is a real algebraic curve, the vanishing of minors is a finite polynomial system over $\mathbb{R}_{\mathrm{alg}}[x]$, decidable by the decidability half of the Real Dimension Dichotomy.

(3) Identical to (1), substituting the Convolution Sandwich Theorem for the Complex Sandwich Theorem. $\blacksquare$

**Open Problem 3.5 `[OPEN]`.**
*Is **corank-$1$** matrix singularity ($\exists u \in R^n,\, \det M(z_1, z_2, u) = 0$) for affine-linear pencils $M(z_1, z_2, u) \in M_N(\mathbb{Z}[z_1, z_2, u]_{\le 1})$ undecidable for every ring $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C(\mathbb{C}^2, \mathbb{C})$?*

---

## 4. Audited Edge Cases, Repaired Obstructions, and Necessary Conditions

For completeness and precision, we record six subtle technical obstructions and boundary cases verified during the proofs above:

1. **Characteristic $2$ in split-signature $(3,3)$ distance geometry (Repaired in Theorem 1.2):** Over a ring of characteristic $2$, the bilinear identity $F^{\mathsf T} H_6 F = H_6$ only forces $F$ to preserve the polar form $B_Q$, not the quadratic form $Q$ itself (since $B_Q(w, w) = 2Q(w) = 0$ automatically). Explicitly enforcing the isotropic anchor constraints $Q(a_k - p_0) = Q(b_\ell - p_0) = 0$ resolves this completely and forces $F \in \mathrm{O}(Q)(R)$ in all characteristics with zero division by $2$.
2. **Signature $(2,2)$ / rank-$2$ obstruction (Open Problem 1.5):** The rank-$3$ link gadget $L \cdot T = L' \cdot T = 0$ relies on a third coordinate to normalize $L = (1, \ell_2, \ell_3)$ while decoupling the link parameter $t$ from the copied coordinate. In inner dimension $2$ (and split signature $(2,2)$), arbitrary coordinate copying fails to close without additional equations; decidability of $\mathrm{MC}_2(\mathbb{Z})$ and $\mathrm{Dist}_{Q_{(2,2)}}(\mathbb{Z})$ remains open.
3. **Complex sum-of-squares obstruction in analytic matrix pencils (Repaired in Theorem 3.4):** Because $C(\mathbb{C}^2, \mathbb{C})$ contains $i = \sqrt{-1}$, collapsing $P_1 = \dots = P_k = 0$ to $\sum P_j^2 = 0$ fails over $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C(\mathbb{C}^2, \mathbb{C})$ (though it succeeds over real function rings $R \subseteq C(X, \mathbb{R})$). Passing to the block-diagonal pencil $\operatorname{diag}(M_1, \dots, M_k)$ recovers unconditional $\Sigma^0_1$-hardness for corank-$k$ degeneracy, $k$-mode uncontrollability, and corank-$k$ homology jumps over $\mathbb{C}^2$, while leaving corank-$1$ over $\mathbb{C}^2$ open (Open Problem 3.5).
4. **Scheme retraction vs. isomorphism in critical-point compilation (Clarified in Theorem 2.2):** The quadratic gate compiler (Theorem 2.1) produces a genuine scheme isomorphism $\operatorname{Spec} R[x]/(f) \cong \operatorname{Spec} R[x,z]/(q)$, whereas the Lagrange-multiplier compiler (Theorem 2.2(1)) produces a scheme-theoretic retraction $\pi: \operatorname{Crit}(W) \to X$ with zero-multiplier section $\sigma$ (not an isomorphism unless $X$ is a smooth complete intersection of codimension $m$). Likewise, the Hamiltonian equilibrium scheme $\operatorname{Eq}(H)$ is isomorphic to $\operatorname{Crit}(W)$ when $2 \in R^\times$, while *nonemptiness* of $\operatorname{Eq}(H)(S)$ is equivalent to $X(S) \ne \emptyset$ in every characteristic.
5. **Computable-real coercivity artifact vs. rational polynomial energy:** For a coercive analytic family $E_e(x) = x^2 + r_e$ with computable-real parameters $r_e \ge 0$, undecidability of $\min_{x \in \mathbb{R}} E_e(x) = 0$ reduces trivially to the undecidability of testing $r_e = 0$ for computable reals, and should not be conflated with the genuinely algebraic undecidability of Theorem 2.3(1) for integer-coefficient quartics over $\mathbb{Z}^n$.
6. **Bilinear compilation resource boundary (Clarified in Theorem 3.1):** Linear-size bilinear compilation with $n + 1$ left variables holds for skew circuits / algebraic branching programs ($\mathrm{VBP}$), whereas general arithmetic circuits ($\mathrm{VP}$) require $O(s)$ left variables (one per multiplication gate).
7. **Necessary condition for universal c.e. equivalence relations `[PROVED]`:** Any universal c.e. equivalence relation $E$ on $\mathbb{N}$ must have infinitely many distinct $\Sigma^0_1$-complete equivalence classes. Indeed, fixing a $\Sigma^0_1$-complete set $K \subseteq \mathbb{N}$ with $x_0 \in K$ and defining the c.e. equivalence relation $F$ on $\mathbb{N}^2$ by $(i, x) \mathrel{F} (j, y) \iff i = j \wedge (x = y \vee (x \in K \wedge y \in K))$, any computable reduction $f: \mathbb{N}^2 \to \mathbb{N}$ from $F$ to $E$ sends $\{ (i, x_0) : i \in \mathbb{N} \}$ to pairwise inequivalent representatives whose $E$-classes each many-one compute $K$ via $y \mapsto f(i, y)$.
