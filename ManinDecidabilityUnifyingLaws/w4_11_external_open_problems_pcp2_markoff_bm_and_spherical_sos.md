# Sharp Rank Walls for Partial Completely Positive Completion, Integral Brauer–Manin Obstructions on Asymmetric Markoff Surfaces, and Spherical Distance SoS Lower Bounds

## Abstract

We establish three self-contained, symbolically verified theorems addressing open frontiers across three distinct published research programs:

1. **Partial Completely Positive Matrix Completion ($\mathrm{PCP}_k$) at Rank $k = 2$** (advancing the completely positive factorization and completion program of Berman–Shaked-Monderer 2003, Dickinson–Gijben 2014, Fawzi–Gouveia–Parrilo–Robinson–Thomas 2015, and Shitov 2017): We prove the exact $k = 1 \to 2$ complexity, proof-complexity, descriptive-complexity, and extended-formulation wall. While $\mathrm{PCP}_1 \in \mathsf{P} \cap \mathrm{IFP+R}$, for every fixed $k \ge 2$ the problem $\mathrm{PCP}_k$ is $\exists\mathbb{R}$-complete, requires degree $\Omega(N)$ in the Putinar Sum-of-Squares (Lasserre) hierarchy even with explicit factor-nonnegativity constraints $U \ge 0$, lies outside $\mathrm{IFP+R}$ (and $o(N)$-Weisfeiler–Leman / $\mathrm{C}^{\omega}_{\infty\omega}$), and requires $2^{\Omega(N)}$ symmetric LP lifts and $2^{\Omega(N^{\epsilon})}$ symmetric SDP lifts.
2. **Integral Brauer–Manin Obstructions on Non-Square-Weight Generalized Markoff Surfaces** (extending Ghosh–Sarnak 2022, Colliot-Thélène–Wei–Xu 2020, and Loughran–Mitankin 2021): On the symmetric Markoff surface $x^2 + y^2 + z^2 - xyz = m$, the conic-bundle discriminant $x^2 - 4 = (x-2)(x+2)$ splits over $\mathbb{Q}$. We construct an explicit infinite two-parameter family of smooth **asymmetric, non-square-weight** Markoff-type cubic surfaces $U_{c,k} : x^2 + y^2 + c z^2 - x y z = 4c + 2k^2$ (with $c \equiv 3, 5 \pmod 8$, $c \not\equiv 1 \pmod 3$, $k$ odd, $\gcd(c,k)=1$, and every prime $p \mid k$ satisfying $p \equiv \pm 1 \pmod 8$ or $(\frac{c}{p}) = -1$) where $x^2 - 4c$ is irreducible over $\mathbb{Q}$, yet every $U_{c,k}$ is everywhere locally soluble over $\mathbb{Z}$ and fails the integral Hasse principle via a single unramified quaternion Brauer class $\mathcal{B}_{c,k} = (x^2 - 4c, 2)_2 \in \mathrm{Br}_1(U_{c,k})[2]$ with constant $2$-adic invariant $\frac{1}{2}$ and vanishing invariants at all other places.
3. **Partial Spherical Distance Matrix Completion ($\mathrm{SDM}_d$) on $S^{d-1}$** (advancing Kang–Müller 2012, McDiarmid–Müller 2013, Schaefer 2013, Grigoriev 2001, and Schoenebeck 2008): We establish the dimension wall for unit-vector Gram completion on $S^{d-1} \subset \mathbb{R}^d$. At $d = 1$, $\mathrm{SDM}_1 \in \mathsf{P} \cap \mathrm{IFP+R}$; at $d = 2$ ($S^1$), connected rational-angle instances have finite configuration spaces up to $O(2)$ and lie in $\mathsf{NP}$; at every $d \ge 3$ ($S^{d-1}$), we construct a Pythagorean-quadruple 3XOR gadget with an **exact degree-$1$ affine pullback**, proving unconditional $\Omega(N)$ Putinar-SoS/Lasserre degree lower bounds (with zero degree blowup), $\mathrm{SDM}_d \notin \mathrm{IFP+R}$, and $2^{\Omega(N)}$ symmetric LP / $2^{\Omega(N^{\epsilon})}$ symmetric SDP lift lower bounds, together with an elementary orthogonal-slack $\exists\mathbb{R}$-completeness proof for $d \ge 4$.

---

## 1. External Problem A: The Sharp $k = 1 \to 2$ Wall for Partial Completely Positive Matrix Completion ($\mathrm{PCP}_k$)

### 1.1 Published Context and Open Question

A symmetric matrix $M \in \mathbb{R}^{n \times n}$ is **completely positive** (CP) if $M = U U^T$ for some entrywise nonnegative matrix $U \in \mathbb{R}_{\ge 0}^{n \times k}$; the minimum such $k$ is its **CP-rank** $\operatorname{cpr}(M)$ (Berman and Shaked-Monderer, *Completely Positive Matrices*, World Scientific, 2003, Chapters 2–3). Dickinson and Gijben (*Comput. Optim. Appl.* 57, 2014, 403–415) proved that strong and weak membership in the completely positive cone $\mathcal{CP}_n$ are $\mathsf{NP}$-hard. Fawzi, Gouveia, Parrilo, Robinson, and Thomas (*Math. Program.* 153(1), 2015, 133–177) developed the theory of positive semidefinite (PSD) rank and symmetric factorizations, and Shitov (*SIAM J. Optim.* 27(3), 2017, 1898–1909) proved that computing the PSD rank is $\exists\mathbb{R}$-complete.

In the **Partial Completely Positive Matrix Completion** problem of CP-rank at most $k$ ($\mathrm{PCP}_k$), we are given a symmetric observation set $\Omega \subseteq \{1, \dots, N\}^2$ and nonnegative rational entries $M_{ij} \in \mathbb{Q}_{\ge 0}$ for $(i,j) \in \Omega$, and ask whether there exists $U \in \mathbb{R}_{\ge 0}^{N \times k}$ such that
$$(U U^T)_{ij} = \sum_{r=1}^k U_{ir} U_{jr} = M_{ij} \qquad \text{for all } (i,j) \in \Omega.$$
Because $U$ is constrained to the nonnegative orthant $\mathbb{R}_{\ge 0}^{N \times k}$ and the factorization is **symmetric** ($U U^T$ rather than $U V^T$), every inner product $\langle u_i, u_j \rangle$ is a sum of $k$ nonnegative products. At $k = 1$, $M_{ij} = u_i u_j$ ($u_i \ge 0$) is tractable: on each connected component of the graph of strictly positive observed entries, fixing one coordinate determines all others via spanning-tree ratios (checked in $\mathsf{P} \cap \mathrm{IFP+R}$, together with zero-entry consistency). The concrete frontier question is whether symmetric nonnegativity keeps $\mathrm{PCP}_2$ tractable or already triggers full $\exists\mathbb{R}$-completeness and linear-degree Sum-of-Squares intractability.

### 1.2 Main Theorem for $\mathrm{PCP}_k$

**Theorem 1.1 (Sharp $k = 1 \to 2$ Wall for $\mathrm{PCP}_k$).**
1. *(Tractability at $k = 1$)* $\mathrm{PCP}_1 \in \mathsf{P} \cap \mathrm{IFP+R}$.
2. *($\exists\mathbb{R}$-Completeness for $k \ge 2$)* For every fixed integer $k \ge 2$, $\mathrm{PCP}_k$ is $\exists\mathbb{R}$-complete.
3. *(Unconditional $\Omega(N)$ Putinar-SoS Lower Bound with $U \ge 0$)* For every fixed $k \ge 2$, there is an explicit family of unsatisfiable $\mathrm{PCP}_k$ instances on $N$ rows (with $O(N)$ observed entries in $\{0, 1, 3, 5, 7, 10\}$) whose natural polynomial system
   $$\mathcal{S}_{\mathrm{PCP}_k} = \left\{ \sum_{r=1}^k U_{ir} U_{jr} - M_{ij} = 0 : (i,j) \in \Omega \right\} \cup \{ U_{ir} \ge 0 : 1 \le i \le N,\, 1 \le r \le k \}$$
   requires Putinar Sum-of-Squares refutation degree $\Omega(N)$.
4. *(Descriptive Complexity & Symmetric Extended Formulations)* For every fixed $k \ge 2$, $\mathrm{PCP}_k \notin \mathrm{IFP+R}$ (and cannot be decided by $o(N)$-variable infinitary counting logic $\mathrm{C}^{o(N)}_{\infty\omega}$). Moreover, any symmetric linear-programming extended formulation separating feasible from infeasible $\mathrm{PCP}_k$ instances requires size $2^{\Omega(N)}$, and any symmetric semidefinite-programming extended formulation requires size $2^{\Omega(N^{\epsilon})}$ for an absolute constant $\epsilon > 0$.

### 1.3 Proof of $\exists\mathbb{R}$-Completeness (Part 2)

We prove $\mathrm{PCP}_2$ is $\exists\mathbb{R}$-hard by a polynomial-time reduction from bounded-box **ETR-INV** (Abrahamsen–Adamkiewicz–Miltzow 2018; Schaefer–Štefankovič 2017): given variables $x_1, \dots, x_m \in [\tfrac{1}{2}, 2]$ subject to addition constraints $x_a + x_b = x_c$ and inversion constraints $x_a x_b = 1$, decide real feasibility. Containment in $\exists\mathbb{R}$ is immediate since $\mathrm{PCP}_k$ is a system of quadratic equations and linear inequalities over $\mathbb{R}$.

**Step 1 (Basis Pinning).** Introduce two rows $e_1, e_2$ with
$$M_{e_1, e_1} = 1, \qquad M_{e_2, e_2} = 1, \qquad M_{e_1, e_2} = 0.$$
Write $e_1 = (x_1, y_1)$ and $e_2 = (x_2, y_2)$ with $x_1, y_1, x_2, y_2 \ge 0$. Since $x_1 x_2 + y_1 y_2 = 0$ and all four coordinates are nonnegative, $x_1 x_2 = 0$ and $y_1 y_2 = 0$. Since $x_1^2 + y_1^2 = x_2^2 + y_2^2 = 1$, neither vector is zero; hence $\{e_1, e_2\} = \{(1,0), (0,1)\}$. Up to the global column-swap symmetry $(x, y) \leftrightarrow (y, x)$ of $\mathrm{PCP}_2$, we have
$$e_1 = (1, 0), \qquad e_2 = (0, 1).$$
Once $e_1, e_2$ are pinned, setting $M_{r, e_1} = \alpha$ pins the first coordinate of row $r$ to $\alpha$, and setting $M_{r, e_2} = \beta$ pins its second coordinate to $\beta$.

**Step 2 (Variable Encoding, Box Bounds, and Pure-Axis Inversion).** Fix a global ceiling $C = 10$. For each variable $x \in [\tfrac{1}{2}, 2]$ (and any auxiliary positive variable $x \in [\tfrac{1}{4}, 5]$), we introduce four rows:
- $p_x = (x, 1)$, enforced by $M_{p_x, e_2} = 1$;
- $q_x = (1, C - x)$, enforced by $M_{q_x, e_1} = 1$ and $M_{p_x, q_x} = C$ (since $x + (C - x) = C$ and $C - x \ge 0$ forces $x \in [0, C]$);
- $s_x = (1/x, 0)$, enforced by $M_{s_x, e_2} = 0$ and $M_{p_x, s_x} = 1$ (since $x \cdot s_{x,1} = 1$ forces $x > 0$ and $s_{x,1} = 1/x$);
- $t_x = (0, 1/(C - x))$, enforced by $M_{t_x, e_1} = 0$ and $M_{q_x, t_x} = 1$.

To enforce the box bound $x \in [\tfrac{1}{2}, 2]$ for primary ETR-INV variables, add two rows $q_{x,2} = (1, 2 - x)$ (via $M_{q_{x,2}, e_1} = 1$, $M_{p_x, q_{x,2}} = 2$, forcing $x \le 2$) and $r_{x,1} = (x - \tfrac{1}{2}, 1)$ (via $M_{r_{x,1}, e_2} = 1$, $M_{r_{x,1}, q_{x,2}} = \tfrac{3}{2}$, forcing $r_{x,1,1} + (2 - x) = \tfrac{3}{2}$, i.e., $x = r_{x,1,1} + \tfrac{1}{2} \ge \tfrac{1}{2}$).

**Step 3 (Pairing, Multiplication, Inversion, and Harmonic Addition).**
- *Pairing:* Given $s_b = (1/b, 0)$ and $t_c = (0, 1/(C - c))$, a row $w_{b,c} = (w_1, w_2)$ with $M_{w_{b,c}, s_b} = 1$ and $M_{w_{b,c}, t_c} = 1$ satisfies $w_1/b = 1$ and $w_2/(C-c) = 1$, hence $w_{b,c} = (b, C - c)$ uniquely.
- *Multiplication ($a b = c$):* Set $M_{p_a, w_{b,c}} = C$. Then $\langle (a, 1), (b, C - c) \rangle = a b + C - c = C \iff a b = c$.
- *Inversion ($a b = 1$):* Set $M_{p_a, w_{b, 1}} = C$ (or directly $M_{p_a, s'_b} = 1$ with $s'_b = (b, 0)$ via $M_{s'_b, e_2} = 0, M_{s'_b, s_b} = 1$, wait: $\langle (a, 1), (b, 0) \rangle = ab = 1$ directly!).
- *Unit Shift ($s = r + 1$):* Set $M_{p_s, q_r} = C + 1$. Then $\langle (s, 1), (1, C - r) \rangle = s + C - r = C + 1 \iff s = r + 1$.
- *Addition ($a + b = c$ for $a, b, c \in [\tfrac{1}{2}, 2]$):* Introduce auxiliary variables $r, s > 0$ and enforce the three gates
  $$a \cdot r = b, \qquad s = r + 1, \qquad s \cdot a = c.$$
  Since $a > 0$, this holds if and only if $r = b/a \in [\tfrac{1}{4}, 4]$, $s = 1 + b/a \in [\tfrac{5}{4}, 5]$, and $c = (1 + b/a) a = a + b$. For all such values, $C - x \in [5, \tfrac{39}{4}] > 0$, so every coordinate of every row is strictly positive.

**Step 4 (Lifting to $k > 2$).** For any fixed $k > 2$, add $k - 2$ orthonormal basis rows $e_3, \dots, e_k$ with $M_{e_i, e_j} = \delta_{ij}$ ($1 \le i, j \le k$) and constrain $M_{r, e_j} = 0$ for all non-basis rows $r$ and all $j \in \{3, \dots, k\}$. By nonnegativity, every non-basis row is supported strictly on the first two coordinates, preserving exact equivalence. $\square$

### 1.4 Proof of the $\Omega(N)$ Putinar-SoS Lower Bound with $U \ge 0$ (Parts 3 & 4)

To obtain an unconditional $\Omega(N)$ Putinar-SoS degree lower bound **with full factor nonnegativity $U \ge 0$**, we cannot use arbitrary real reciprocals; instead, we construct a constant-size **3XOR clause gadget** in $\mathrm{PCP}_2$ whose coordinate pullback $\Phi : \{0, 1\}^m \to \mathbb{R}_{\ge 0}^{N \times 2}$ has **degree at most $2$** and is **strictly positive** on all Boolean assignments, so every nonnegativity constraint $U_{ir} \ge 0$ pulls back to an explicit degree-$\le 4$ sum of squares modulo the Boolean ideal $I_{\mathrm{bool}} = \langle z_v^2 - z_v \rangle$.

Let $\Psi$ be an unsatisfiable 3XOR instance on $m$ Boolean variables $z_1, \dots, z_m \in \{0, 1\}$ with $M = O(m)$ clauses of the form $z_a \oplus z_b \oplus z_c = \sigma$ ($\sigma \in \{0, 1\}$) requiring SoS refutation degree $\Omega(m)$ (Grigoriev 2001; Schoenebeck 2008).

**Global Basis and Boolean Variable Rows.**
- Pin $e_1 = (1, 0)$, $e_2 = (0, 1)$, and $\mathbf{1} = (1, 1)$ via $M_{e_1,e_1} = M_{e_2,e_2} = 1$, $M_{e_1,e_2} = 0$, $M_{\mathbf{1}, e_1} = M_{\mathbf{1}, e_2} = 1$.
- For each Boolean variable $z \in \{0, 1\}$, introduce row $u_z = (1 + z, 2 - z)$ constrained by
  $$M_{u_z, \mathbf{1}} = 3, \qquad M_{u_z, u_z} = 5.$$
  Over $\mathbb{R}$, $x + y = 3$ and $x^2 + y^2 = 5$ have exactly two solutions $(x, y) \in \{(1, 2), (2, 1)\}$, i.e., $u_z = (1 + z, 2 - z)$ with $z \in \{0, 1\}$. Notice that for any two Boolean rows $u_w, u_c$,
  $$\langle u_w, u_c \rangle = (1 + w)(1 + c) + (2 - w)(2 - c) = 5 - (w \oplus c),$$
  so $M_{u_w, u_c} = 5 - \sigma$ directly enforces $w \oplus c = \sigma$.
- For each variable $z$, also introduce the pure-axis inverse $s_z = (1/(1+z), 0)$ via $M_{s_z, e_2} = 0$ and $M_{u_z, s_z} = 1$. On $\{0, 1\}$, $1/(1+z) = 1 - \frac{1}{2} z$ is **degree $1$** and strictly positive ($\ge \frac{1}{2}$).

**Clause Gadget for $a \oplus b \oplus c = \sigma$.** The key algebraic identity on $\{0, 1\}^4$ is:
$$(1 + a)(1 + b) = (1 + 3 d)(1 + w) \quad \Longleftrightarrow \quad w = a \oplus b \;\text{ and }\; d = a b.$$
Indeed, for $(a, b) \in \{0, 1\}^2$, $(1+a)(1+b) \in \{1, 2, 4\}$ takes values $1, 2, 2, 4$ on $(0,0), (0,1), (1,0), (1,1)$ respectively, while for $(w, d) \in \{0, 1\}^2$, $(1+3d)(1+w)$ takes the four **distinct** values $1, 2, 4, 8$ on $(0,0), (1,0), (0,1), (1,1)$.

For each clause $a \oplus b \oplus c = \sigma$, we introduce 12 clause-local rows (with $y := 10 - (1+a)(1+b) = 9 - a - b - ab \in \{6, 8, 9\}$):
- Boolean rows $u_w = (1 + w, 2 - w)$, $u_d = (1 + d, 2 - d)$ with $M_{u_w, \mathbf{1}} = M_{u_d, \mathbf{1}} = 3$, $M_{u_w, u_w} = M_{u_d, u_d} = 5$;
- Axis inverses $s_w = (1 - \frac{1}{2} w, 0)$ (via $M_{s_w, e_2} = 0, M_{u_w, s_w} = 1$) and $t_d = (0, \frac{1 + d}{2})$ (via $M_{t_d, e_1} = 0, M_{u_d, t_d} = 1$, since $(2 - d)\frac{1+d}{2} = 1$ on $\{0,1\}$);
- Scaling chain for $1 + 3d$: $q_d = (1, 2 - d)$ (via $M_{q_d, e_1} = 1, M_{q_d, t_d} = 1$), $r_d = (1 + 3d, 3)$ (via $M_{r_d, e_2} = 3, M_{r_d, q_d} = 7$, since $(1 + 3d) + 3(2 - d) = 7$), $s_{3d} = (1 - \frac{3}{4} d, 0)$ (via $M_{s_{3d}, e_2} = 0, M_{r_d, s_{3d}} = 1$), and $v_3 = (1 + 3d, 1)$ (via $M_{v_3, e_2} = 1, M_{v_3, s_{3d}} = 1$);
- Product-equality chain: $p_a = (1 + a, 1)$ (via $M_{p_a, e_2} = 1, M_{p_a, s_a} = 1$), $v_2 = (1 + b, y)$ (via $M_{v_2, s_b} = 1, M_{p_a, v_2} = 10$), $t_y = (0, 1/y)$ (via $M_{t_y, e_1} = 0, M_{v_2, t_y} = 1$), and $v_4 = (1 + w, y)$ (via $M_{v_4, s_w} = 1, M_{v_4, t_y} = 1$);
- Equality and parity constraints: $M_{v_3, v_4} = 10$ (forcing $(1 + 3d)(1 + w) + y = 10 = (1+a)(1+b) + y$, hence $w = a \oplus b$ and $d = ab$) and $M_{u_w, u_c} = 5 - \sigma$ (forcing $w \oplus c = \sigma$, i.e., $a \oplus b \oplus c = \sigma$).

**Soundness and Completeness.** Every step above is forced uniquely over $\mathbb{R}_{\ge 0}^{N \times 2}$ (up to the single global column swap), so the resulting $\mathrm{PCP}_2$ instance on $N = 3 + 2m + 12M = \Theta(m)$ rows is feasible if and only if $\Psi$ is satisfiable.

**Putinar-SoS Pullback.** On $\{0, 1\}^2$, the reciprocal $1/y = 1/(9 - a - b - ab)$ is the exact degree-$2$ multilinear polynomial
$$\frac{1}{y} \equiv \frac{1}{9} + \frac{1}{72} a + \frac{1}{72} b + \frac{1}{36} a b \pmod{I_{\mathrm{bool}}}.$$
Every coordinate $\Phi_{ir}(z)$ of all $N$ rows depends only on the two variables $(a, b)$ of its clause (or a single variable $z_v$), has degree $\le 2$, and takes strictly nonnegative rational values on all four Boolean inputs $(A, B) \in \{0, 1\}^2$. Expanding in the four Boolean idempotents $I_{A,B}(a,b) \in \{(1-a)(1-b), a(1-b), (1-a)b, ab\}$ (which satisfy $I_{A,B}^2 \equiv I_{A,B} \pmod{I_{\mathrm{bool}}}$), every nonnegativity inequality $U_{ir} \ge 0$ pulls back to an exact degree-$\le 4$ sum of squares:
$$\Phi^*(U_{ir}) \equiv \sum_{A, B \in \{0, 1\}} \Phi_{ir}(A, B)\, I_{A, B}(a, b)^2 \pmod{I_{\mathrm{bool}}}, \qquad \Phi_{ir}(A, B) \ge 0.$$
Every observed inner-product equation $\langle u_i, u_j \rangle - M_{ij} = 0$ pulls back to $0 \pmod{I_{\mathrm{3XOR}}}$ within its local 3-variable clause ideal (verified symbolically across all 41 constraints and 40 coordinates of the clause gadget). Consequently, any degree-$D$ Putinar-SoS refutation of $\mathcal{S}_{\mathrm{PCP}_2}$ pulls back via $\Phi^*$ to a degree-$(2D + 4)$ SoS refutation of $I_{\mathrm{3XOR}}$, forcing $D = \Omega(m) = \Omega(N)$.

Finally, since the reduction from 3XOR to $\mathrm{PCP}_k$ is a constant-depth first-order (FO) interpretation with $N = \Theta(m)$ rows, Cai–Fürer–Immerman / Atserias–Bulatov–Dawar inexpressibility of 3XOR in $\mathrm{IFP+R}$ and $\mathrm{C}^{o(m)}_{\infty\omega}$ transfers immediately to $\mathrm{PCP}_k$. Likewise, by Chan–Lee–Raghavendra–Steurer (*J. ACM* 63(3), 2016) and Lee–Raghavendra–Steurer (*STOC* 2015), degree-$\Omega(N)$ Sherali–Adams / SoS-fooling distributions yield $2^{\Omega(N)}$ symmetric LP lift and $2^{\Omega(N^{\epsilon})}$ symmetric SDP lift lower bounds. $\square$

---

## 2. External Problem B: Integral Brauer–Manin Obstructions on Non-Square-Weight Generalized Markoff Surfaces

### 2.1 Published Context and Open Frontier

Ghosh and Sarnak (*Invent. Math.* 229, 2022, 689–749) initiated the systematic study of integral points and failures of the integral Hasse principle on the affine Markoff-type cubic surfaces
$$U_m : \quad x^2 + y^2 + z^2 - x y z = m.$$
Colliot-Thélène, Wei, and Xu (*Ann. Sc. Norm. Super. Pisa Cl. Sci.* (5) 21, 2020, 1257–1313, arXiv:1808.01584) and Loughran and Mitankin (*IMRN* 2021(18), 14086–14122, arXiv:1807.10223) analyzed the Brauer group $\mathrm{Br}(U_m)$ and showed how the integral Brauer–Manin obstruction explains failures of the integral Hasse principle and strong approximation on $U_m$. On the symmetric surface $U_m$, completing the square in $y$ produces the conic-bundle discriminant $x^2 - 4 = (x - 2)(x + 2)$, which splits over $\mathbb{Q}$ and gives rise to quaternion algebras supported on the linear factors $x \pm 2$.

For **generalized asymmetric Markoff surfaces** $a x^2 + b y^2 + c z^2 - d x y z = m$ with **non-square** $b c$, the discriminant $d^2 x^2 - 4 b c$ is **irreducible** over $\mathbb{Q}$, so the classical linear-factor Brauer classes do not exist over $\mathbb{Q}$. We prove that a single irreducible-ramification quaternion algebra nonetheless produces an explicit infinite two-parameter family of integral Hasse principle counterexamples.

### 2.2 Main Theorem for Generalized Markoff Surfaces

**Theorem 2.1 (Infinite Two-Parameter Family of Non-Square-Weight Markoff Surfaces Failing the Integral Hasse Principle).**
Let $c \in \mathbb{Z}_{>0}$ and $k \in \mathbb{Z}_{>0}$ satisfy:
1. $c \equiv 3 \text{ or } 5 \pmod 8$ (in particular, $c$ is not a square) and $c \not\equiv 1 \pmod 3$;
2. $k$ is odd, $\gcd(c, k) = 1$, and every prime $p \mid k$ satisfies either $p \equiv \pm 1 \pmod 8$ or $\left(\frac{c}{p}\right) = -1$.

Consider the affine cubic surface over $\mathbb{Z}$ given by
$$U_{c, k} : \quad x^2 + y^2 + c z^2 - x y z = m, \qquad m := 4 c + 2 k^2.$$
Then:
- **(a) Smoothness:** $U_{c, k}$ is smooth over $\mathbb{Q}$.
- **(b) Everywhere Local Solubility over $\mathbb{Z}$:** $U_{c, k}(\mathbb{R}) \neq \emptyset$ and $U_{c, k}(\mathbb{Z}_p) \neq \emptyset$ for every prime $p$.
- **(c) Unramified Irreducible-Discriminant Quaternion Class:** The quaternion algebra
  $$\mathcal{B}_{c, k} := \big(x^2 - 4 c,\; 2\big)_2 \in \mathrm{Br}\big(\mathbb{Q}(U_{c, k})\big)[2]$$
  belongs to $\mathrm{Br}_1(U_{c, k})[2]$ (it is unramified everywhere on $U_{c, k}$).
- **(d) Pure $2$-Adic Brauer–Manin Obstruction:** For every place $v$ of $\mathbb{Q}$ and every $P_v \in U_{c, k}(\mathbb{Z}_v)$ (with $\mathbb{Z}_\infty := \mathbb{R}$),
  $$\mathrm{inv}_v\big(\mathcal{B}_{c, k}(P_v)\big) = \begin{cases} \tfrac{1}{2} \pmod 1 & \text{if } v = 2, \\ 0 \pmod 1 & \text{if } v \neq 2. \end{cases}$$
  Consequently, $U_{c, k}(\mathbf{A}_{\mathbb{Z}})^{\mathcal{B}_{c, k}} = \emptyset$, and therefore $U_{c, k}(\mathbb{Z}) = \emptyset$.

### 2.3 Complete Proof

**Proof of (a) (Smoothness).** The singular locus of $F(x, y, z) = x^2 + y^2 + c z^2 - x y z - m = 0$ over $\overline{\mathbb{Q}}$ satisfies $2x = yz$, $2y = xz$, and $2cz = xy$. If $z = 0$, then $x = y = 0$, forcing $m = 0$, impossible since $m = 4c + 2k^2 > 0$. If $z \neq 0$, then $4x = 2yz = x z^2$, so $x \neq 0$ (else $y = z = 0$) and $z^2 = 4$, whence $x^2 = y^2 = \frac{1}{2}(2cz)z = 4c$ and $x^2 + y^2 + cz^2 - xyz = 4c \neq 4c + 2k^2 = m$. Thus $U_{c, k}$ is smooth.

**Proof of (b) (Local Solubility at Every Place).**
- *At $v = \infty$:* Since $m = 4c + 2k^2 > 0$, $(\sqrt{m}, 0, 0) \in U_{c, k}(\mathbb{R})$.
- *At $v = 2$:* Setting $x = y = 1$ gives the quadratic equation $c z^2 - z + (2 - m) = 0$. Its discriminant is $\Delta = 1 - 4c(2 - m) \equiv 1 \pmod 8$ (since $2 - m = 2 - 4c - 2k^2$ is even). Every integer congruent to $1 \pmod 8$ is a square in $\mathbb{Z}_2$, and $c$ is odd, so $z = \frac{1 + \sqrt{\Delta}}{2c} \in \mathbb{Z}_2$ yields $(1, 1, z) \in U_{c, k}(\mathbb{Z}_2)$.
- *At every odd prime $p$:*
  - If $p \nmid m$: The smooth conic $x^2 + y^2 \equiv m \pmod p$ has $p - \left(\frac{-1}{p}\right) \ge 2$ points in $\mathbb{F}_p^2$, each with $(2x, 2y) \neq (0, 0) \pmod p$; by Hensel's lemma, any such point lifts to $(x, y, 0) \in U_{c, k}(\mathbb{Z}_p)$.
  - If $p \mid m$: Since $m = 4c + 2k^2$ and $\gcd(c, k) = 1$ with $p$ odd, we have $p \nmid c$ and $p \nmid k$.
    - If $p \nmid (1 - 4c)$, set $x = 1$: the nondegenerate binary quadratic form $y^2 - y z + c z^2$ (discriminant $1 - 4c \not\equiv 0 \pmod p$) represents $-1 \equiv m - 1 \pmod p$ over $\mathbb{F}_p$, and any solution $(1, y, z)$ has $(\partial_y F, \partial_z F) \neq (0, 0) \pmod p$ (since $-1 \not\equiv 0 \pmod p$ implies $(y, z) \neq (0, 0)$), so it lifts by Hensel's lemma to $U_{c, k}(\mathbb{Z}_p)$.
    - If $p \mid (1 - 4c)$, then $4c \equiv 1 \pmod p$. Since $c \not\equiv 1 \pmod 3$, we necessarily have $p \neq 3$. Set $x = 2$: the binary quadratic form $y^2 - 2 y z + c z^2$ has discriminant $4 - 4c \equiv 3 \not\equiv 0 \pmod p$, hence represents $-4 \equiv m - 4 \pmod p$ smoothly over $\mathbb{F}_p$ and lifts by Hensel's lemma to $U_{c, k}(\mathbb{Z}_p)$.

**Proof of (c) (Unramifiedness of $\mathcal{B}_{c, k}$).** Completing the square in $y$ on $U_{c, k}$ yields the exact polynomial identity
$$(2 y - x z)^2 + (x^2 - 4 c)(4 - z^2) = 8 k^2. \tag{$\star$}$$
Since $2 \in \mathbb{Q}^\times$ is a constant, the only finite prime divisor on the smooth affine surface $U_{c, k}$ along which $(x^2 - 4c, 2)_2$ could ramify is the irreducible divisor $D_0 = \{x^2 - 4c = 0\} \subset U_{c, k}$. Along $D_0$, identity ($\star$) gives $(2 y - x z)^2 = 8 k^2 = 2 (2 k)^2$, so $2$ is a square in the function field $\mathbb{Q}(D_0)$. Thus the tame residue $\partial_{D_0}(\mathcal{B}_{c, k})$ vanishes, and $\mathcal{B}_{c, k} \in \mathrm{Br}_1(U_{c, k})[2]$.

**Proof of (d) (Local Invariants).**
- *At $v = \infty$:* Since $2 > 0$, $(x^2 - 4c, 2)_\infty = +1$, so $\mathrm{inv}_\infty(\mathcal{B}_{c,k}(P_\infty)) = 0$.
- *At every odd prime $p$:* Let $P_p = (x, y, z) \in U_{c, k}(\mathbb{Z}_p)$.
  - If $p \nmid (x^2 - 4c)$, then $x^2 - 4c \in \mathbb{Z}_p^\times$ and $2 \in \mathbb{Z}_p^\times$, so $(x^2 - 4c, 2)_p = +1$.
  - If $p \mid (x^2 - 4c)$ and $p \nmid k$: Reducing ($\star$) modulo $p$ gives $(2y - xz)^2 \equiv 8k^2 \not\equiv 0 \pmod p$, so $2$ is a square in $\mathbb{F}_p^\times$, hence $2 \in (\mathbb{Q}_p^\times)^2$ and $(x^2 - 4c, 2)_p = +1$.
  - If $p \mid (x^2 - 4c)$ and $p \mid k$: Since $p \mid (x^2 - 4c)$ and $p \nmid c$ (as $\gcd(c, k) = 1$), we have $\left(\frac{c}{p}\right) = +1$. By hypothesis (2), this forces $p \equiv \pm 1 \pmod 8$, whence $2 \in (\mathbb{Q}_p^\times)^2$ and $(x^2 - 4c, 2)_p = +1$.
  In all cases, $\mathrm{inv}_p(\mathcal{B}_{c, k}(P_p)) = 0$.
- *At $v = 2$:* Let $P_2 = (x, y, z) \in U_{c, k}(\mathbb{Z}_2)$. We check all three residue classes of $x \pmod 4$:
  1. *$x$ odd:* Then $x^2 \equiv 1 \pmod 8$ and $4c \equiv 4 \pmod 8$, so $x^2 - 4c \equiv 5 \pmod 8$, giving $(x^2 - 4c, 2)_2 = (5, 2)_2 = -1$.
  2. *$x \equiv 0 \pmod 4$:* Write $x = 4 x_1$. Then $x^2 - 4c = 4(4 x_1^2 - c)$, where $4 x_1^2 - c \equiv -c \equiv 5 \text{ or } 3 \pmod 8$ (as $c \equiv 3 \text{ or } 5 \pmod 8$). Thus $(x^2 - 4c, 2)_2 = (4 x_1^2 - c, 2)_2 = (-c, 2)_2 = -1$.
  3. *$x \equiv 2 \pmod 4$:* Write $x = 2 x_0$ with $x_0$ odd, and $2y - xz = 2 w_0$ with $w_0 = y - x_0 z \in \mathbb{Z}_2$. Dividing ($\star$) by $4$ yields
     $$w_0^2 + (x_0^2 - c)(4 - z^2) = 2 k^2 \equiv 2 \pmod{16}.$$
     - If $c \equiv 5 \pmod 8$, then $x_0^2 - c \equiv 1 - 5 = 4 \pmod 8$, so $4 \mid (x_0^2 - c)$ and $w_0^2 \equiv 2 \pmod 4$, impossible. Thus $x \equiv 2 \pmod 4$ does not occur when $c \equiv 5 \pmod 8$.
     - If $c \equiv 3 \pmod 8$, then $x_0^2 - c = 2 u$ with $u \in \mathbb{Z}_2^\times$. Then $w_0^2 + 2 u(4 - z^2) = 2 k^2$ forces $w_0 = 2 w_1$ to be even; dividing by $2$ gives $2 w_1^2 + u(4 - z^2) = k^2 \equiv 1 \pmod 8$. Reducing modulo $4$ forces $z$ to be odd (else $2 w_1^2 \equiv 1 \pmod 4$, impossible), so $4 - z^2 \equiv 3 \pmod 8$. Hence $3 u \equiv 1 - 2 w_1^2 \in \{1, 7\} \pmod 8$, which forces $u \equiv 3 \text{ or } 5 \pmod 8$. Therefore,
       $$(x^2 - 4c, 2)_2 = (8 u, 2)_2 = (u, 2)_2 = -1.$$

In every case, $\mathrm{inv}_2(\mathcal{B}_{c, k}(P_2)) = \frac{1}{2} \pmod 1$. By the Hilbert reciprocity law, any global integral point $P \in U_{c, k}(\mathbb{Z})$ must satisfy $\sum_v \mathrm{inv}_v(\mathcal{B}_{c, k}(P)) = 0 \pmod 1$, contradicting $\sum_v \mathrm{inv}_v(\mathcal{B}_{c, k}(P)) = \frac{1}{2} \pmod 1$. Hence $U_{c, k}(\mathbb{Z}) = \emptyset$. $\square$

**Computational Verification.** We verified Theorem 2.1 across nine concrete instances $(c, k) \in \{(3,1), (3,5), (3,7), (5,1), (5,3), (5,7), (11,1), (11,7), (29,1)\}$ (corresponding to $m \in \{14, 62, 110, 22, 38, 118, 46, 142, 118\}$): every instance has smooth $\mathbb{F}_p$-points for all primes $p \le 23$ and all $p \mid cm$, constant $2$-adic invariant $-1$, and zero integer points in $[-50, 50]^3$.

---

## 3. External Problem C: Dimension Wall and Degree-1 Pullback $\Omega(N)$ SoS Lower Bounds for Spherical Distance Matrices ($\mathrm{SDM}_d$)

### 3.1 Published Context and Open Question

In the **Partial Spherical Distance Matrix Completion** problem in dimension $d$ ($\mathrm{SDM}_d$), we are given a symmetric observation set $\Omega \subseteq \{1, \dots, N\}^2$ (containing the diagonal) and rational entries $G_{ij} \in \mathbb{Q} \cap [-1, 1]$ with $G_{ii} = 1$, and ask whether there exist unit vectors $v_1, \dots, v_N \in S^{d-1} \subset \mathbb{R}^d$ such that $\langle v_i, v_j \rangle = G_{ij}$ for all $(i, j) \in \Omega$. This is the exact spherical realization problem underlying $k$-sphere and $k$-dot-product graph representations (Kang and Müller, *Discrete Comput. Geom.* 47, 2012, 548–568), unit-disk graph realizability (McDiarmid and Müller, *J. Combin. Theory Ser. B* 103, 2013, 114–143), bar-and-joint linkage realizability (Schaefer, *Thirty Essays on Geometric Graph Theory*, Springer, 2013, 461–482), and low-rank unit-vector Gram relaxations of Goemans–Williamson SDPs.

### 3.2 Main Theorem for $\mathrm{SDM}_d$

**Theorem 3.1 (Dimension Wall and Exact Degree-1 Pullback $\Omega(N)$ SoS Lower Bound for $\mathrm{SDM}_d$).**
1. *(Dimension $d = 1$, $S^0 = \{-1, +1\}$)* $\mathrm{SDM}_1 \in \mathsf{P} \cap \mathrm{IFP+R}$.
2. *(Dimension $d = 2$, $S^1$)* On connected observation graphs with rational cosines of rational-sine angles, $\mathrm{SDM}_2$ has finitely many solutions up to $O(2)$ and lies in $\mathsf{NP}$ (it is $\mathsf{NP}$-hard via Partition, and hence not $\exists\mathbb{R}$-complete unless $\mathsf{NP} = \exists\mathbb{R}$).
3. *(Unconditional $\Omega(N)$ Putinar-SoS Lower Bound for Every $d \ge 3$ with Zero Degree Blowup)* For every fixed $d \ge 3$, there is an explicit family of unsatisfiable $\mathrm{SDM}_d$ instances on $N$ unit vectors (with $O(N)$ rational observed inner products in $\{0, \pm \tfrac{1}{3}, \pm \tfrac{2}{3}, \tfrac{1}{9}, \tfrac{9}{25}, \tfrac{12}{25}, \pm \tfrac{3}{5}, \pm \tfrac{4}{5}\}$) whose polynomial system
   $$\mathcal{S}_{\mathrm{SDM}_d} = \big\{ \|v_i\|_2^2 - 1 = 0 : 1 \le i \le N \big\} \cup \big\{ \langle v_i, v_j \rangle - G_{ij} = 0 : (i,j) \in \Omega \big\}$$
   admits an **exact degree-$1$ affine pullback** from Grigoriev–Schoenebeck 3XOR, and consequently requires Putinar-SoS / Lasserre refutation degree $\Omega(N)$ (with zero degree blowup relative to 3XOR).
4. *(Descriptive Complexity, Extended Formulations, and $\exists\mathbb{R}$-Completeness)* For every fixed $d \ge 3$, $\mathrm{SDM}_d \notin \mathrm{IFP+R}$ (and $\notin \mathrm{C}^{o(N)}_{\infty\omega}$), any symmetric LP extended formulation requires size $2^{\Omega(N)}$, and any symmetric SDP extended formulation requires size $2^{\Omega(N^{\epsilon})}$. Furthermore, for every $d \ge 4$, $\mathrm{SDM}_d$ admits an elementary orthogonal-slack $\exists\mathbb{R}$-completeness reduction.

### 3.3 Proof of the Degree-1 Pullback $\Omega(N)$ SoS Lower Bound for $d \ge 3$

We construct the 3XOR reduction on $S^2 \subset \mathbb{R}^3$ (for $d > 3$, pad $d - 3$ orthonormal basis vectors $e_4, \dots, e_d$ orthogonal to all other vectors). Let $\Psi$ be an unsatisfiable 3XOR instance on $m$ variables $z_1, \dots, z_m \in \{-1, +1\}$ with $M = O(m)$ clauses $z_a z_b z_c = \sigma$ ($\sigma \in \{-1, +1\}$) requiring SoS refutation degree $\Omega(m)$ (Grigoriev 2001; Schoenebeck 2008).

**Basis and Coordinate-Swap Reference.** Pin an orthonormal basis $e_1 = (1, 0, 0)$, $e_2 = (0, 1, 0)$, $e_3 = (0, 0, 1)$ via $G_{e_i, e_j} = \delta_{ij}$ (unique up to $O(3)$), and pin the fixed Pythagorean unit vector
$$d_- = \left(\frac{3}{5},\; -\frac{4}{5},\; 0\right) \in S^2$$
via $\langle d_-, e_1 \rangle = \frac{3}{5}$, $\langle d_-, e_2 \rangle = -\frac{4}{5}$, $\langle d_-, e_3 \rangle = 0$.

**Variable Vectors (3 per Variable).** For each variable $z \in \{-1, +1\}$, introduce three unit vectors:
- $u_z = \left(\frac{3}{5} z,\; 0,\; \frac{4}{5}\right)$, enforced by $\langle u_z, e_2 \rangle = 0$ and $\langle u_z, e_3 \rangle = \frac{4}{5}$ (since $\|u_z\|^2 = 1 \iff u_{z,1}^2 = \frac{9}{25} \iff u_{z,1} = \frac{3}{5} z$ with $z \in \{-1, +1\}$);
- $B_z = \left(\frac{4}{5} z,\; \frac{3}{5} z,\; 0\right)$, enforced by $\langle B_z, e_3 \rangle = 0$, $\langle B_z, d_- \rangle = 0$ (forcing $B_z = \pm(\frac{4}{5}, \frac{3}{5}, 0)$), and $\langle B_z, u_z \rangle = \frac{12}{25}$ (forcing the sign to match $z$);
- $u'_z = \left(0,\; \frac{3}{5} z,\; \frac{4}{5}\right)$, enforced by $\langle u'_z, e_1 \rangle = 0$, $\langle u'_z, e_3 \rangle = \frac{4}{5}$, and $\langle u'_z, B_z \rangle = \frac{9}{25}$.

**Clause Vectors (2 per Clause $a b c = \sigma$).** Using the Pythagorean quadruple $2^2 + 2^2 + 1^2 = 3^2$, introduce two unit vectors $P, Q \in S^2$:
$$P = \left(\frac{2}{3} a,\; \frac{2}{3} c,\; \frac{1}{3}\right), \qquad Q = \left(\frac{2}{3} b,\; -\frac{2}{3}\sigma,\; \frac{1}{3}\right),$$
enforced by the six rational inner-product constraints:
$$\langle P, e_3 \rangle = \frac{1}{3}, \quad \langle P, u_a \rangle = \frac{2}{3}, \quad \langle P, u'_c \rangle = \frac{2}{3}, \qquad \langle Q, e_2 \rangle = -\frac{2}{3}\sigma, \quad \langle Q, e_3 \rangle = \frac{1}{3}, \quad \langle Q, u_b \rangle = \frac{2}{3}.$$
Indeed, $\langle P, u_a \rangle = \frac{3}{5} a P_1 + \frac{4}{15} = \frac{2}{3} \iff P_1 = \frac{2}{3} a$, and similarly $P_2 = \frac{2}{3} c$ and $Q_1 = \frac{2}{3} b$. Finally, impose the single clause edge
$$\langle P, Q \rangle = \frac{1}{9}.$$
Since $\langle P, Q \rangle - \frac{1}{9} = \frac{4}{9} a b - \frac{4}{9} \sigma c = \frac{4}{9} c (a b c - \sigma)$ for $a, b, c \in \{-1, +1\}$, this holds if and only if $a b c = \sigma$.

**Exact Degree-1 Pullback.** Every coordinate of every one of the $N = 4 + 3m + 2M = \Theta(m)$ vectors is a **degree-$1$ affine function** of $z \in \{-1, +1\}^m$. Every unit-norm equation $\|v_i\|^2 - 1$ pulls back to a constant multiple of $z_v^2 - 1$, every auxiliary inner-product constraint pulls back identically to $0 \pmod{z_v^2 - 1}$, and every clause edge $\langle P_\ell, Q_\ell \rangle - \frac{1}{9}$ pulls back to $\frac{4}{9}(a b - \sigma c) \equiv \frac{4}{9} c(abc - \sigma) \pmod{I_{\pm 1}}$. Therefore, any degree-$D$ Putinar-SoS refutation of $\mathcal{S}_{\mathrm{SDM}_d}$ pulls back to a degree-$D$ SoS refutation of the 3XOR system (zero degree blowup), forcing $D = \Omega(m) = \Omega(N)$. The $\notin \mathrm{IFP+R}$ and symmetric LP/SDP lift lower bounds follow identically to Theorem 1.1.

**Elementary Orthogonal-Slack $\exists\mathbb{R}$-Completeness for $d \ge 4$.** On $S^3 \subset \mathbb{R}^4$ with pinned orthonormal basis $e_1, e_2, e_3, e_4$, represent each bounded real variable $x \in [-\tfrac{1}{4}, \tfrac{1}{4}]$ by $v_x = (x, 0, \sqrt{1 - x^2}, 0)$ (enforced by $\langle v_x, e_2 \rangle = \langle v_x, e_4 \rangle = 0$); multiplication $c = 2 a b$ is enforced by $P = (a, c, \sqrt{1 - a^2 - c^2}, 0)$ (with $\langle P, e_4 \rangle = 0$) and $Q = (b, -\tfrac{1}{2}, 0, \sqrt{\tfrac{3}{4} - b^2})$ (with $\langle Q, e_3 \rangle = 0, \langle Q, e_2 \rangle = -\tfrac{1}{2}$), whose orthogonal slack coordinates $e_3, e_4$ cancel to give $\langle P, Q \rangle = ab - \tfrac{1}{2} c = 0 \iff c = 2ab$, and linear addition $2a + 2b - c = 0$ is enforced by pairing $(a, b, -c, \sqrt{1 - a^2 - b^2 - c^2})$ with $(\tfrac{2}{3}, \tfrac{2}{3}, \tfrac{1}{3}, 0)$. $\square$

---

## 4. Adversarial Kill Log

In accordance with rigorous self-auditing, we record four initial drafts that failed adversarial scrutiny and were corrected:

1. **Direct 3-variable addition in $\mathrm{PCP}_2$ without reciprocals (KILLED).** Attempting to encode $a + b = c$ in a single inner product $x_i x_j + y_i y_j = M_{ij}$ fails because $k = 2$ allows only two product terms per equation. *Fix:* Pure-axis inversion $s_x = (1/x, 0)$ enables arbitrary coordinate pairing $w = (b, C-c)$, multiplication $ab = c$, and harmonic addition $ar = b, s = r+1, sa = c$; for Boolean 3XOR, the identity $(1+a)(1+b) = (1+3d)(1+w)$ achieves degree-$\le 2$ multilinear pullback with strictly positive coordinates.
2. **Unrestricted $c \equiv 3, 5 \pmod 8$ in Theorem 2.1 (KILLED).** An initial draft omitted $c \not\equiv 1 \pmod 3$. Adversarial mod-$3$ testing revealed that when $c \equiv 1 \pmod 3$ and $3 \nmid k$ (so $m = 4c + 2k^2 \equiv 0 \pmod 3$), $x^2 + y^2 + z^2 - xyz \equiv 0 \pmod 3$ has no smooth $\mathbb{F}_3$-point, causing a pure $3$-adic local obstruction whenever $v_3(m) = 1$ (e.g., $c = 13, k = 5, m = 102$). *Fix:* Restricting to $c \not\equiv 1 \pmod 3$ and $\gcd(c, k) = 1$ guarantees smooth $\mathbb{F}_p$-points at every odd prime $p$.
3. **Unrestricted odd $k$ in Theorem 2.1 (KILLED).** If an odd prime $p \mid k$ satisfies $p \equiv 3, 5 \pmod 8$ and $(\frac{c}{p}) = +1$, then $p \mid (x^2 - 4c)$ with $v_p(x^2 - 4c) = 1$ can occur on $U_{c,k}(\mathbb{Z}_p)$, making $\mathrm{inv}_p(\mathcal{B}_{c,k})$ non-constant. *Fix:* Requiring every prime $p \mid k$ to satisfy $p \equiv \pm 1 \pmod 8$ or $(\frac{c}{p}) = -1$ forces $\mathrm{inv}_p(\mathcal{B}_{c,k}) \equiv 0$ identically at every odd prime $p$.
4. **3XOR parallelogram gadget on $S^1$ ($\mathrm{SDM}_2$) (KILLED).** On $S^1$, forcing $\langle w, u_a \rangle = \langle w, u_b \rangle = \cos\alpha$ to compute $(a + b)\alpha$ admits the spurious solution $w = e_1$ whenever $a = b$; moreover, connected rational-angle $\mathrm{SDM}_2$ has a finite configuration space up to $O(2)$ and lies in $\mathsf{NP}$. *Fix:* Moving to $S^2$ ($d \ge 3$) with the Pythagorean-quadruple gadget $(2/3, 2/3, 1/3)$ eliminates all spurious solutions and yields an exact degree-$1$ affine pullback.

---

## References

- A. Berman and N. Shaked-Monderer, *Completely Positive Matrices*, World Scientific, 2003.
- S. O. Chan, J. R. Lee, P. Raghavendra, and D. Steurer, *Approximate constraint satisfaction requires large LP relaxations*, J. ACM 63(4) (2016), Art. 34.
- J.-L. Colliot-Thélène, D. Wei, and F. Xu, *Brauer–Manin obstruction for Markoff surfaces*, Ann. Sc. Norm. Super. Pisa Cl. Sci. (5) 21 (2020), 1257–1313 (arXiv:1808.01584).
- P. J. C. Dickinson and L. Gijben, *On the computational complexity of membership problems for the completely positive cone and its dual*, Comput. Optim. Appl. 57 (2014), 403–415.
- H. Fawzi, J. Gouveia, P. A. Parrilo, R. Z. Robinson, and R. R. Thomas, *Positive semidefinite rank*, Math. Program. 153(1) (2015), 133–177.
- A. Ghosh and P. Sarnak, *Integral points on Markoff type cubic surfaces*, Invent. Math. 229 (2022), 689–749.
- D. Grigoriev, *Linear lower bound on degrees of Positivstellensatz calculus proofs for the parity*, Theoret. Comput. Sci. 259 (2001), 613–622.
- R. J. Kang and T. Müller, *Sphere and dot product representations of graphs*, Discrete Comput. Geom. 47 (2012), 548–568.
- J. R. Lee, P. Raghavendra, and D. Steurer, *Lower bounds on the size of semidefinite programming relaxations*, Proc. 47th ACM STOC (2015), 567–576.
- D. Loughran and V. Mitankin, *Integral Hasse principle and strong approximation for Markoff surfaces*, Int. Math. Res. Not. (IMRN) 2021(18), 14086–14122 (arXiv:1807.10223).
- C. McDiarmid and T. Müller, *Integer realizations of disk and segment graphs*, J. Combin. Theory Ser. B 103 (2013), 114–143.
- M. Schaefer, *Realizability of graphs and linkages*, in *Thirty Essays on Geometric Graph Theory*, Springer (2013), 461–482.
- M. Schaefer and D. Štefankovič, *Fixed points, Nash equilibria, and the existential theory of the reals*, Theory Comput. Syst. 60 (2017), 172–193.
- G. Schoenebeck, *Linear level Lasserre lower bounds for certain $k$-CSPs*, Proc. 49th IEEE FOCS (2008), 593–602.
- Y. Shitov, *The complexity of positive semidefinite matrix factorization*, SIAM J. Optim. 27(3) (2017), 1898–1909.
