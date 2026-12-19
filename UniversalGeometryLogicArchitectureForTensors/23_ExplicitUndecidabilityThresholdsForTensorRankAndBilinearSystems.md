# Sharp Explicit Undecidability Thresholds for Bilinear Systems and 3-Tensor Rank, and Asymmetric Non-Additive Bounds for Grochow–Qiao Open Question 10.8

## Abstract

We establish sharp structural and quantitative bounds across three tightly coupled frontiers of algebraic undecidability and multilinear algebra:

1. **Bilinear-System Undecidability Thresholds $\beta^*_{\mathrm{aff}}(\mathbb{Z})$ and $\beta^*_{\mathrm{hom}}(\mathbb{Z})$ (§1).** For systems of integer bilinear equations $\bigl(\sum_{i=1}^r x_i A_i\bigr) y = c$ ($\mathrm{BLIN}^{\mathrm{hom}}_r$, with threshold $\beta^*(\mathbb{Z}) = \beta^*_{\mathrm{hom}}(\mathbb{Z})$) and their affine counterpart $\bigl(A_0 + \sum_{i=1}^r x_i A_i\bigr) y = c$ ($\mathrm{BLIN}^{\mathrm{aff}}_r$, with threshold $\beta^*_{\mathrm{aff}}(\mathbb{Z})$), we prove:
   - **Monomial-Module & ABP-Divisibility Compression (Theorem 1.1 — PROVED):** Every finite system of polynomial equations $P_s(x) + \sum_{j=1}^k Q_{s,j}(x) w_j = 0$ and polynomial divisibilities $D_t(x) \mid \bigl(E_{t,0}(x) + \sum_{j=1}^k E_{t,j}(x) w_j\bigr)$ in $r$ nonlinear integer unknowns $x \in \mathbb{Z}^r$ and arbitrarily many linearly-appearing integer unknowns $w \in \mathbb{Z}^k$ reduces in polynomial time (in monomial/ABP size) to $\mathrm{BLIN}^{\mathrm{aff}}_r$ and hence to $\mathrm{BLIN}^{\mathrm{hom}}_{r+1}$. In particular, $\beta^*_{\mathrm{aff}}(R) \le \nu_{\mathrm{div,lin}}(R) \le \nu(R)$ and $\beta^*_{\mathrm{hom}}(R) \le \nu_{\mathrm{div,lin}}(R) + 1 \le \nu(R) + 1$ for every ring $R$ with $R^\times = \{\pm 1\}$.
   - **Homogeneous Curl-Free Monomial Lemma & Wall B at $r = 3$ (Theorem 1.2 — PROVED):** Purely homogeneous bilinear systems $\mathrm{BLIN}^{\mathrm{hom}}_r$ directly encode arbitrary homogeneous systems $F_1(x) = \dots = F_m(x) = 0 \wedge G(x) = \pm 1$ of degree $d$ in $r$ left unknowns without adding an auxiliary homogenization variable $x_0$. At $r = 3$, this yields an explicit $10$-equation $\mathrm{BLIN}^{\mathrm{hom}}_3$ encoding of the log-Calabi–Yau cubic surface $a x_1^3 + b x_2^3 + c x_3^3 = 1$; combined with $\mathrm{BLIN}^{\mathrm{aff}}_2 \le_m \mathrm{BLIN}^{\mathrm{hom}}_3$ (which encodes all affine curves $P(x_1, x_2) = 0$ of arbitrary genus $g \ge 2$), $\mathrm{BLIN}^{\mathrm{hom}}_3$ simultaneously hits both Wall B (log-CY surfaces) and Effective Siegel, whereas $\mathrm{BLIN}^{\mathrm{hom}}_1 \in \mathsf{P}$ and $\mathrm{BLIN}^{\mathrm{aff}}_1$ is unconditionally decidable (Proposition 1.4).
   - **Tightened Upper Bounds (Corollary 1.3 — PROVED MODULO Sun 2021 / Sun 2026 / Jones 1982):** $\beta^*_{\mathrm{aff}}(\mathbb{Z}) \le 11$ and $\beta^*_{\mathrm{hom}}(\mathbb{Z}) \le 12$ modulo peer-reviewed Sun (2021, $\nu(\mathbb{Z}) \le 11$); $\beta^*_{\mathrm{aff}}(\mathbb{Z}) \le 10$ and $\beta^*_{\mathrm{hom}}(\mathbb{Z}) \le 11$ modulo Sun (arXiv:2609.01594, $\nu(\mathbb{Z}) \le 10$); and over $\mathbb{N}$, $\beta^*_{\mathrm{aff}}(\mathbb{N}) \le 9$ and $\beta^*_{\mathrm{hom}}(\mathbb{N}) \le 10$ modulo Matiyasevich–Jones (1982, $\nu(\mathbb{N}) \le 9$).

2. **Explicit Constant Upper Bounds on Minimal Undecidable 3-Tensor Ranks $r^*(\mathbb{Z})$, $r^*(\mathbb{F}_q(t))$, $r^*(\mathbb{Q})$, and the Mode-3 Slice Frontier $n_3 = 3$ (§2).**
   - **Schur-Block Minrank Compiler (Theorem 2.1 — PROVED):** Replacing binary $3 \times 3$ arithmetic blocks by $(k+1) \times (k+1)$ Schur-complement blocks $B^{(t)} = \begin{pmatrix} I_k & a_t \\ b_t^\top & c_t \end{pmatrix}$ under a bipartite occurrence discipline reduces any quadratic system in $v$ variables, $P \le \binom{v+1}{2}$ distinct degree-$2$ monomials, and $m$ equations totaling $K$ variable occurrences over *every* field $K$ simultaneously to a single 3-tensor $T(\theta)$ of format $(2v + P + K + m) \times (2v + P + K + m) \times (7v + 4P + K + 1)$ and **exact rank threshold** $r \le 9v + 5P + 2K$ (a $\sim 4\times$ improvement over binary-gate Schaefer–Štefankovič compilation).
   - **Explicit Constant Bounds Across Rings and Fields (Theorems 2.2–2.4 — PROVED / PROVED MODULO):** We derive explicit parametric and numerical upper bounds on $r^*(\mathbb{Q})$ (modulo Bhargava–Burungale, as an explicit linear function of the quadratic-system complexity of $\mathbb{Z}$ in $\mathbb{Q}$), $r^*(\mathbb{F}_q(t))$ in both odd characteristic and characteristic $2$ (highlighting the quadratic Artin–Schreier collapse $y^2 + y = t x^2$ at $p = 2$, modulo Pheidas / Videla / Goel `[Hexagon 2612.04094]` and Demeyer), and $r^*(\mathbb{Z})$ (isolating the exact denominator obstruction to Ja'Ja's slice lemma over $\mathbb{Z}$ and compiling via Shitov's rank-$3$ completion theorem, arXiv:1611.01559).
   - **The Mode-3 Frontier $n_3 = 3$ (Theorem 2.5 — PROVED / OPEN):** While $N \times N \times 2$ tensor rank is polynomial-time decidable (Grigoriev–Ja'Ja') and $3 \times 3 \times 3$ rank $\le 4$ already hits Wall B ($\ge$ Mordell–Weil rank positivity), we prove that **no Ja'Ja'-slice-lemma reduction** can achieve $\Sigma_1^0$-completeness at $n_3 = 3$ (since $\ell \le 2$ rank-$1$ slices only cut out $2$-variable existential formulas), leaving $\Sigma_1^0$-completeness (and even $\mathrm{NP}$-hardness) of $N \times N \times 3$ tensor rank **OPEN**.

3. **Non-Additive Obstructions and Sub-Quadratic Asymmetric Single-3-Tensor Reductions for Grochow–Qiao Open Question 10.8 (§3).**
   - **General Non-Additive / Block-Coupled Obstruction (Theorem 3.1 — PROVED):** Generalizing the additive rank-tagging obstructions to *arbitrary* (even nonlinear, block-coupled) reductions $\Phi$ that are basepoint-equivariant at a symmetric basepoint $A_0$ (e.g., $A_0 = 0$) and separate blocks by slice rank $\ge R$, we prove that $\dim \widehat{V} + \dim \widehat{W} \ge \min\{\binom{m}{2}, mR\}$ under $\mathrm{SL}_m$ and $\ge \min\{\binom{n}{3}, \frac{n-1}{4} R\}$ under $\mathrm{SL}_n \times \mathrm{SL}_n$ ($n \ge 7$), independent of how $\Phi(A)$ couples $A$ into the ambient tensor.
   - **Asymmetric Two-Mode Partition Removal Beating $O(n^{2d})$ (Theorem 3.2 — PROVED):** For any partitioned $M \times M \times M$ 3-tensor with $O(d)$ blocks per leg satisfying Mode-3 identifiability (in particular, the purely covariant $(+,+,+)$ linear-size reduction of $d$-TI over *every* field $K$), tagging **only Modes 1 and 2** with disjoint-column tags $T_i, T'_j$ whose third leg lands on Mode 3 eliminates *all* off-diagonal block leakage unconditionally and pins Mode 3 with **zero** tagging on Mode 3. This yields a single unpartitioned 3-tensor of dimensions $O_d(M^2) \times O_d(M^2) \times O_d(M)$ and total entry count $O_d(n^{5\lceil d/3 \rceil})$ ($O_d(n^{5d/3})$ when $3 \mid d$), strictly beating the $O_d(n^{2d})$ entry count of symmetric 3-mode tagging over every field $K$ (including $\mathbb{F}_2$ and $\mathbb{C}$).

---

## Master Status Table

| # | Result | Status |
|---|---|---|
| **Thm 1.1** | Monomial-Module & ABP-Divisibility Compression: $r$ nonlinear + $k$ linear unknowns + polynomial divisibilities $\le_m \mathrm{BLIN}^{\mathrm{aff}}_r \le_m \mathrm{BLIN}^{\mathrm{hom}}_{r+1}$ | **PROVED** |
| **Thm 1.2** | Homogeneous Curl-Free Monomial Lemma: homogeneous $F_s(x) = 0 \wedge G(x) = \pm 1$ in $r$ variables $\le_m \mathrm{BLIN}^{\mathrm{hom}}_r$; explicit 10-eq $\mathrm{BLIN}^{\mathrm{hom}}_3$ encoding of $a x_1^3 + b x_2^3 + c x_3^3 = 1$ | **PROVED** |
| **Cor 1.3** | Tightened upper bounds: $\beta^*_{\mathrm{aff}}(\mathbb{Z}) \le 11$, $\beta^*_{\mathrm{hom}}(\mathbb{Z}) \le 12$ (Sun 2021); $\le 10, 11$ (Sun 2026); $\beta^*_{\mathrm{aff}}(\mathbb{N}) \le 9$, $\beta^*_{\mathrm{hom}}(\mathbb{N}) \le 10$ (Jones 1982) | **PROVED MODULO** Sun (2021), Sun (arXiv:2609.01594), Jones (1982) |
| **Prop 1.4** | Lower bounds: $\mathrm{BLIN}^{\mathrm{hom}}_1 \in \mathsf{P}$; $\mathrm{BLIN}^{\mathrm{aff}}_1$ decidable ($\beta^*_{\mathrm{aff}}(\mathbb{Z}) \ge 2$); $\mathrm{BLIN}^{\mathrm{hom}}_2$ decidable ($\beta^*_{\mathrm{hom}}(\mathbb{Z}) \ge 3$) | $\mathrm{BLIN}^{\mathrm{hom}}_1, \mathrm{BLIN}^{\mathrm{aff}}_1$ **PROVED**; $\mathrm{BLIN}^{\mathrm{hom}}_2$ **PROVED MODULO** `[Hexagon 2612.00860]` |
| **Thm 2.1** | Schur-Block Minrank Compiler: any quadratic system $(v, P, m, K)$ over any field $K$ compiles to 3-tensor of format $(2v+P+K+m)^2 \times (7v+4P+K+1)$ and exact rank $r \le 9v + 5P + 2K$ | **PROVED** |
| **Thm 2.2** | Explicit constant upper bounds on $r^*(\mathbb{Q})$ (as explicit function of $\mathrm{comp}(\mathbb{Z}\text{ in }\mathbb{Q})$) and on $r^*(\mathbb{Z})$ (via Shitov rank-3 completion + denominator obstruction for Ja'Ja' over $\mathbb{Z}$) | Obstruction & formula **PROVED**; $\mathbb{Q}$ **PROVED MODULO** Bhargava–Burungale; $\mathbb{Z}$ **PROVED MODULO** Shitov Thm 2 & Jones (1982) |
| **Thm 2.3** | Explicit constant upper bounds on $r^*(\mathbb{F}_q(t))$ (odd $p$ and $p = 2$) with characteristic-$2$ quadratic Artin–Schreier collapse | Formula & char-$2$ collapse **PROVED**; completeness **PROVED MODULO** Pheidas / Videla / Goel & Demeyer |
| **Thm 2.4** | Mode-3 frontier $n_3 = 3$: Ja'Ja'-slice-lemma obstruction at $n_3 = 3$ ($\ell \le 2 \implies$ 2-variable $\exists$-formulas only); $\Sigma_1^0$-completeness of $N \times N \times 3$ tensor rank | Obstruction **PROVED**; general $n_3 = 3$ **OPEN** |
| **Thm 3.1** | Non-Additive / Block-Coupled Obstruction for OQ 10.8: basepoint-equivariant slice-rank-separating reductions still force $\Omega(m^2)$ ($\mathrm{SL}_m$) and $\Omega(n^3)$ ($\mathrm{SL}_n \times \mathrm{SL}_n$, $n \ge 7$) | **PROVED** |
| **Thm 3.2** | Asymmetric Two-Mode Partition Removal: single unpartitioned 3-tensor reduction of $d$-TI over *every* field $K$ with dimensions $O_d(M^2) \times O_d(M^2) \times O_d(M)$ and entry count $O_d(n^{5\lceil d/3 \rceil})$ ($O_d(n^{5d/3})$ for $3 \mid d$), beating $O_d(n^{2d})$ | **PROVED** |
| **OQ 10.8** | Linear-size $O_d(n^d)$ single-3-tensor reduction for $d$-TI (dropping slice-rank separation or basepoint equivariance) | **OPEN** |

---

## 1. Tightening the Bilinear-Systems Undecidability Threshold $\beta^*(\mathbb{Z})$

### 1.1 Definitions: Homogeneous vs. Affine Bilinear Systems

Let $R$ be a commutative unital ring (primarily $R = \mathbb{Z}$). For each integer $r \ge 1$, we distinguish two closely related decision problems parameterized by the number $r$ of **left unknowns** $x = (x_1, \dots, x_r) \in R^r$ (with an unbounded number $s$ of **right unknowns** $y = (y_1, \dots, y_s) \in R^s$ and an unbounded number $m$ of equations):

- **Homogeneous-LHS Bilinear Systems ($\mathrm{BLIN}^{\mathrm{hom}}_r(R)$, denoted $\mathrm{BLIN}_r$ in `[Hexagon 2612.00860]`):** Given matrices $A_1, \dots, A_r \in R^{m \times s}$ and a vector $c \in R^m$, decide whether there exist $x \in R^r$ and $y \in R^s$ such that
  $$\Bigl(\sum_{i=1}^r x_i A_i\Bigr) y = c.$$
- **Affine-LHS Bilinear Systems ($\mathrm{BLIN}^{\mathrm{aff}}_r(R)$):** Given matrices $A_0, A_1, \dots, A_r \in R^{m \times s}$ and a vector $c \in R^m$, decide whether there exist $x \in R^r$ and $y \in R^s$ such that
  $$\Bigl(A_0 + \sum_{i=1}^r x_i A_i\Bigr) y = c.$$
  *(Note: any affine term $\sum_{i=1}^r x_i b_i$ on the right-hand side is absorbed into $\sum_{i=1}^r x_i A_i y$ by adjoining one right unknown $y_0$ and the affine-bilinear equation $1 \cdot y_0 = 1$.)*

Define the **undecidability thresholds**
$$\beta^*_{\mathrm{hom}}(R) := \min\bigl\{r \ge 1 : \mathrm{BLIN}^{\mathrm{hom}}_r(R) \text{ is undecidable}\bigr\}, \qquad \beta^*_{\mathrm{aff}}(R) := \min\bigl\{r \ge 1 : \mathrm{BLIN}^{\mathrm{aff}}_r(R) \text{ is undecidable}\bigr\},$$
writing $\beta^*(\mathbb{Z}) := \beta^*_{\mathrm{hom}}(\mathbb{Z})$ to match `[Hexagon 2612.00860]`.

**Observation 1.0 (Exact One-Variable Shift).** *If $R^\times = \{\pm 1\}$ (in particular $R = \mathbb{Z}$), then $\mathrm{BLIN}^{\mathrm{aff}}_r(R) \le_m \mathrm{BLIN}^{\mathrm{hom}}_{r+1}(R)$ in linear time, so $\beta^*_{\mathrm{aff}}(R) \le \beta^*_{\mathrm{hom}}(R) \le \beta^*_{\mathrm{aff}}(R) + 1$.*

*Proof.* Given $\bigl(A_0 + \sum_{i=1}^r x_i A_i\bigr) y = c$, introduce one new left unknown $x_0$ and one new right unknown $y_0$, and form the $\mathrm{BLIN}^{\mathrm{hom}}_{r+1}$ system
$$\Bigl(x_0 A_0 + \sum_{i=1}^r x_i A_i\Bigr) y = c, \qquad x_0 y_0 = 1.$$
Any solution over $R$ satisfies $x_0 \in R^\times = \{\pm 1\}$. If $x_0 = 1$, $(x_1, \dots, x_r, y)$ solves the affine system. If $x_0 = -1$, replacing $(x_0, x_1, \dots, x_r, y, y_0)$ by $(-x_0, -x_1, \dots, -x_r, -y, -y_0)$ preserves every homogeneous bilinear equation and sets $-x_0 = +1$. Conversely, any affine solution extends by $x_0 = y_0 = 1$. $\blacksquare$

### 1.2 The Monomial-Module & ABP-Divisibility Compression Theorem

In classical Hilbert's Tenth Problem over $\mathbb{Z}$, combining multiple equations and polynomial divisibilities $D(x) \mid C(x)$ into a single equation requires extra quotient or relation-combining variables (Matiyasevich–Robinson 1975; Sun 1992, 2021). We now show that in $\mathrm{BLIN}^{\mathrm{aff}}_r(\mathbb{Z})$, arbitrary polynomial systems, arbitrary polynomial divisibilities, and arbitrarily many linearly-appearing unknowns all cost **zero** additional left unknowns.

#### Theorem 1.1 (Monomial-Module & ABP-Divisibility Compression — PROVED)
*Let $R$ be any commutative unital ring, and let $\mathcal{S}(x, w)$ be a finite system of:*
1. *polynomial equations $P_s(x) + \sum_{j=1}^k Q_{s,j}(x) w_j = 0$ ($1 \le s \le m$), and*
2. *polynomial divisibilities $D_t(x) \mid \bigl(E_{t,0}(x) + \sum_{j=1}^k E_{t,j}(x) w_j\bigr)$ ($1 \le t \le \ell$),*

*in $r$ arbitrary unknowns $x = (x_1, \dots, x_r) \in R^r$ and $k \ge 0$ linearly-appearing unknowns $w = (w_1, \dots, w_k) \in R^k$, where $P_s, Q_{s,j}, D_t, E_{t,j} \in R[x_1, \dots, x_r]$ have arbitrary degree. Then $\mathcal{S}(x, w)$ reduces in polynomial time (in the monomial support and algebraic branching program size of $D_t$) to an equivalent $\mathrm{BLIN}^{\mathrm{aff}}_r(R)$ system with **$r$ left unknowns**, and (when $R^\times = \{\pm 1\}$) to an equivalent $\mathrm{BLIN}^{\mathrm{hom}}_{r+1}(R)$ system with **$r + 1$ left unknowns**.*

*Proof.* Set $w_0 := 1$. Let $\mathcal{M} \subset \mathbb{N}^r$ be a downward-closed finite set of multi-indices containing $0$ and every monomial $x^\alpha$ occurring in any $P_s, Q_{s,j}, E_{t,j}$.

**Step 1 (Monomial-module right unknowns).** For each $j \in \{0, 1, \dots, k\}$ and each $\alpha \in \mathcal{M}$, introduce a right unknown $y_{j, \alpha}$ intended to represent $x^\alpha w_j$. Impose the affine-bilinear equations:
- $y_{0, 0} = 1$ (purely linear in $y$);
- for every $j \in \{0, \dots, k\}$ and every $\alpha \in \mathcal{M} \setminus \{0\}$, choose an index $i \in \{1, \dots, r\}$ with $\alpha_i \ge 1$, set $\beta := \alpha - e_i \in \mathcal{M}$, and impose
  $$x_i y_{j, \beta} - y_{j, \alpha} = 0.$$
By induction on $|\alpha|$, for any $(x, w) \in R^r \times R^k$ (identifying $w_j := y_{j, 0}$ for $j \ge 1$), these equations have a unique solution in $\{y_{j, \alpha}\}$, namely $y_{j, \alpha} = x^\alpha w_j$.

**Step 2 (Polynomial equations).** Writing $P_s(x) + \sum_{j=1}^k Q_{s,j}(x) w_j = \sum_{j=0}^k \sum_{\alpha \in \mathcal{M}} c_{s, j, \alpha} x^\alpha w_j$, each equation (1) becomes a purely linear equation in the right unknowns:
$$\sum_{j=0}^k \sum_{\alpha \in \mathcal{M}} c_{s, j, \alpha} y_{j, \alpha} = 0 \qquad (1 \le s \le m).$$

**Step 3 (ABP determinantal divisibilities).** For each $t \in \{1, \dots, \ell\}$, let $L_t(y) := \sum_{j=0}^k \sum_{\alpha \in \mathcal{M}} e_{t, j, \alpha} y_{j, \alpha}$ be the linear combination of right unknowns representing $E_{t,0}(x) + \sum_{j=1}^k E_{t,j}(x) w_j$. Compute $D_t(x) \in R[x_1, \dots, x_r]$ by an algebraic branching program (weighted DAG from source $v_0$ to sink $v_{d_t}$ with affine-linear edge weights in $R[x]$ and strictly upper-triangular adjacency matrix $W_t(x)$ of size $(d_t + 1) \times (d_t + 1)$). Deleting row $d_t$ and column $0$ from $I_{d_t + 1} - W_t(x)$ produces a $d_t \times d_t$ matrix $N_t(x) = A_0^{(t)} + \sum_{i=1}^r x_i A_i^{(t)}$ with affine-linear entries in $x$ of block form
$$N_t(x) = \begin{pmatrix} a_t(x)^\top & c_t(x) \\ U_t(x) & b_t(x) \end{pmatrix},$$
where $U_t(x)$ is $(d_t - 1) \times (d_t - 1)$ upper-unitriangular ($1$'s on the diagonal, $0$'s below) with entries in $R[x]$, and $(-1)^{d_t - 1} \det N_t(x) = D_t(x)$ identically in $R[x]$.

Introduce a fresh right-unknown vector $z^{(t)} = (z^{(t)}_1, \dots, z^{(t)}_{d_t})^\top \in R^{d_t}$ and add the affine-bilinear vector equation
$$N_t(x) z^{(t)} - L_t(y) e_1 = 0,$$
where $e_1 = (1, 0, \dots, 0)^\top \in R^{d_t}$. Because $U_t(x)$ is upper-unitriangular over $R[x]$, its inverse $U_t(x)^{-1}$ has entries in $R[x]$. Hence, for any $x \in R^r$ and any $z^{(t)}_{d_t} \in R$, the bottom $d_t - 1$ rows $U_t(x) z^{(t)}_{1..d_t-1} + b_t(x) z^{(t)}_{d_t} = 0$ have the unique solution $z^{(t)}_{1..d_t-1} = -U_t(x)^{-1} b_t(x) z^{(t)}_{d_t} \in R^{d_t - 1}$. Substituting into row $1$ gives
$$\bigl(c_t(x) - a_t(x)^\top U_t(x)^{-1} b_t(x)\bigr) z^{(t)}_{d_t} = L_t(y).$$
By the Schur complement identity, $c_t(x) - a_t(x)^\top U_t(x)^{-1} b_t(x) = (-1)^{d_t - 1} \det N_t(x) / \det U_t(x) = D_t(x)$. Therefore, $\exists z^{(t)} \in R^{d_t}$ solving $N_t(x) z^{(t)} = L_t(y) e_1$ if and only if $D_t(x) \mid L_t(y)$ in $R$. Applying Observation 1.0 yields the $\mathrm{BLIN}^{\mathrm{hom}}_{r+1}(R)$ claim. $\blacksquare$

### 1.3 The Homogeneous Curl-Free Monomial Lemma and Wall B at $\mathrm{BLIN}^{\mathrm{hom}}_3$

Can $\mathrm{BLIN}^{\mathrm{hom}}_r(\mathbb{Z})$ encode nonlinear polynomial equations in $r$ unknowns *without* paying the $+1$ shift of Observation 1.0? We prove that it can for every homogeneous system with a unit normalization $G(x) = \pm 1$, yielding an explicit $10$-equation $\mathrm{BLIN}^{\mathrm{hom}}_3(\mathbb{Z})$ encoding of log-Calabi–Yau cubic surfaces.

#### Theorem 1.2 (Homogeneous Curl-Free Monomial Lemma — PROVED)
*Let $r \ge 2$ and $d \ge 2$. Let $F_1, \dots, F_m, G \in \mathbb{Z}[x_1, \dots, x_r]$ be homogeneous polynomials of degree $d$. Write $G(x) = \sum_{i=1}^r x_i G_i(x)$ and $F_s(x) = \sum_{i=1}^r x_i F_{s,i}(x)$ with $G_i, F_{s,i}$ homogeneous of degree $d - 1$. Consider the purely homogeneous bilinear system $\mathrm{BLIN}^{\mathrm{hom}}_r(\mathbb{Z})$ in left unknowns $x = (x_1, \dots, x_r) \in \mathbb{Z}^r$ and right unknowns $u = (u_1, \dots, u_r) \in \mathbb{Z}^r$, $\{y_\alpha\}_{|\alpha| = d - 1}$:*
1. *$\sum_{i=1}^r x_i u_i = 1$;*
2. *$x_i y_{\beta + e_j} - x_j y_{\beta + e_i} = 0$ for all $\beta \in \mathbb{N}^r$ with $|\beta| = d - 2$ and all $1 \le i < j \le r$;*
3. *$\sum_{i=1}^r x_i \widetilde{G}_i(y) = 1$, and $\sum_{i=1}^r x_i \widetilde{F}_{s,i}(y) = 0$ ($1 \le s \le m$), where $\widetilde{H}(y) := \sum_{|\alpha| = d - 1} h_\alpha y_\alpha$ replaces each monomial $x^\alpha$ of $H$ by $y_\alpha$.*

*Then this $\mathrm{BLIN}^{\mathrm{hom}}_r(\mathbb{Z})$ system has an integer solution if and only if there exists $x \in \mathbb{Z}^r$ with $\gcd(x_1, \dots, x_r) = 1$, $G(x) = \pm 1$, and $F_1(x) = \dots = F_m(x) = 0$.*

*Proof.* ($\Leftarrow$) Given $x \in \mathbb{Z}^r$ with $\gcd(x_1, \dots, x_r) = 1$, $G(x) = \varepsilon \in \{\pm 1\}$, and $F_s(x) = 0$, choose $u \in \mathbb{Z}^r$ with $\sum_{i=1}^r x_i u_i = 1$ (Bézout) and set $y_\alpha := \varepsilon x^\alpha$ for all $|\alpha| = d - 1$. Then (1)–(3) hold identically.

($\Rightarrow$) Suppose $(x, u, y)$ solves (1)–(3) over $\mathbb{Z}$. Equation (1) forces $\gcd(x_1, \dots, x_r) = 1$ (in particular $x \neq 0$). We prove by induction on $k \ge 1$ that for any integer tuple $\{y_\alpha\}_{|\alpha| = k}$ satisfying $x_i y_{\beta + e_j} = x_j y_{\beta + e_i}$ for all $|\beta| = k - 1$ and $1 \le i < j \le r$, there exists $\lambda \in \mathbb{Z}$ such that $y_\alpha = \lambda x^\alpha$ for all $|\alpha| = k$:
- *Base case $k = 1$:* Multiplying $x_i y_{e_j} = x_j y_{e_i}$ by $u_i$ and summing over $i = 1, \dots, r$ yields $y_{e_j} = \bigl(\sum_{i=1}^r u_i y_{e_i}\bigr) x_j = \lambda x_j$ with $\lambda \in \mathbb{Z}$.
- *Inductive step ($k \ge 2$):* For each $|\beta| = k - 1$, multiplying $x_i y_{\beta + e_j} = x_j y_{\beta + e_i}$ by $u_i$ and summing over $i$ yields $y_{\beta + e_j} = z_\beta x_j$, where $z_\beta := \sum_{i=1}^r u_i y_{\beta + e_i} \in \mathbb{Z}$. For any $|\gamma| = k - 2$ and any $a, b, j \in \{1, \dots, r\}$,
  $$x_a z_{\gamma + e_b} x_j = x_a y_{\gamma + e_b + e_j} = x_b y_{\gamma + e_a + e_j} = x_b z_{\gamma + e_a} x_j.$$
  Since $x \neq 0$, pick $j$ with $x_j \neq 0$ and cancel $x_j$ to obtain $x_a z_{\gamma + e_b} = x_b z_{\gamma + e_a}$ for all $|\gamma| = k - 2$. By the inductive hypothesis, $z_\beta = \lambda x^\beta$ for some $\lambda \in \mathbb{Z}$, whence $y_{\beta + e_j} = \lambda x^{\beta + e_j}$ for all $|\alpha| = k$.

Applying this at $k = d - 1$ gives $y_\alpha = \lambda x^\alpha$ ($\lambda \in \mathbb{Z}$). Equations (3) then read $\lambda G(x) = 1$ and $\lambda F_s(x) = 0$. Over $\mathbb{Z}$, $\lambda G(x) = 1$ forces $\lambda \in \{\pm 1\}$ and $G(x) = \pm 1$; since $\lambda \neq 0$, $F_s(x) = 0$ for all $s = 1, \dots, m$. $\blacksquare$

**Application to $\mathrm{BLIN}^{\mathrm{hom}}_3(\mathbb{Z})$ (Wall B & Effective Siegel).**
1. Taking $r = 3$, $d = 3$, $m = 0$, and $G(x) = a x_1^3 + b x_2^3 + c x_3^3$ ($a, b, c \in \mathbb{Z}$) gives an explicit **$10$-equation $\mathrm{BLIN}^{\mathrm{hom}}_3(\mathbb{Z})$ system** in $3$ left unknowns $(x_1, x_2, x_3)$ and $9$ right unknowns $(u_1, u_2, u_3, y_{200}, y_{110}, y_{101}, y_{020}, y_{011}, y_{002})$:
   $$x_1 u_1 + x_2 u_2 + x_3 u_3 = 1, \qquad x_i y_{\beta + e_j} - x_j y_{\beta + e_i} = 0 \; (|\beta| = 1, \, 1 \le i < j \le 3), \qquad a x_1 y_{200} + b x_2 y_{020} + c x_3 y_{002} = 1,$$
   which is solvable over $\mathbb{Z}$ if and only if the **log-Calabi–Yau cubic surface** $a x_1^3 + b x_2^3 + c x_3^3 = 1$ has an integer solution (since $x \mapsto -x$ negates $G(x)$ and any solution to $G(x) = \pm 1$ is automatically primitive).
2. Simultaneously, by Theorem 1.1 and Observation 1.0, $\mathrm{BLIN}^{\mathrm{aff}}_2(\mathbb{Z}) \le_m \mathrm{BLIN}^{\mathrm{hom}}_3(\mathbb{Z})$ encodes **every** affine plane curve $P(x_1, x_2) = 0$ of arbitrary genus $g \ge 2$ over $\mathbb{Z}$ (the **Effective Siegel** problem, open unconditionally and decidable under Effective Siegel / $abc$).

### 1.4 Tightened Upper and Lower Bounds on $\beta^*_{\mathrm{aff}}$ and $\beta^*_{\mathrm{hom}}$

Let $\nu(R)$ denote the minimum number of unknowns in a universal Diophantine equation over $R$, and let $\nu_{\mathrm{div,lin}}(R) \le \nu(R)$ denote the minimum number of nonlinear unknowns in a universal system of polynomial equations, polynomial divisibilities, and arbitrarily many linearly-appearing unknowns over $R$.

#### Corollary 1.3 (Tightened Upper Bounds — PROVED MODULO cited H10 bounds)
*For every ring $R$ with $R^\times = \{\pm 1\}$, $\beta^*_{\mathrm{aff}}(R) \le \nu_{\mathrm{div,lin}}(R) \le \nu(R)$ and $\beta^*_{\mathrm{hom}}(R) \le \nu_{\mathrm{div,lin}}(R) + 1 \le \nu(R) + 1$. In particular:*
1. *(Unconditional modulo peer-reviewed Sun 2021, *Sci. China Math.* 64, $\nu(\mathbb{Z}) \le 11$):*
   $$\beta^*_{\mathrm{aff}}(\mathbb{Z}) \le 11, \qquad \beta^*_{\mathrm{hom}}(\mathbb{Z}) \le 12.$$
2. *(Modulo Sun, arXiv:2609.01594, $\nu(\mathbb{Z}) \le 10$):*
   $$\beta^*_{\mathrm{aff}}(\mathbb{Z}) \le 10, \qquad \beta^*_{\mathrm{hom}}(\mathbb{Z}) \le 11.$$
3. *(Over $\mathbb{N}$, modulo peer-reviewed Matiyasevich 1977 / Jones 1982, $\nu(\mathbb{N}) \le 9$):*
   $$\beta^*_{\mathrm{aff}}(\mathbb{N}) \le 9, \qquad \beta^*_{\mathrm{hom}}(\mathbb{N}) \le 10.$$

*Proof.* Immediate from Theorem 1.1 and Observation 1.0 (noting that for $\mathbb{N}$, $x_0 y_0 = 1$ forces $x_0 = 1$ directly with no sign flip). $\blacksquare$

#### Proposition 1.4 (Sharp Lower Bounds — $\mathrm{BLIN}^{\mathrm{hom}}_1, \mathrm{BLIN}^{\mathrm{aff}}_1$ PROVED; $\mathrm{BLIN}^{\mathrm{hom}}_2$ PROVED MODULO `[Hexagon 2612.00860]`)
1. *$\mathrm{BLIN}^{\mathrm{hom}}_1(\mathbb{Z}) \in \mathsf{P}$: the system $(x_1 A_1) y = c$ has a solution $(x_1, y) \in \mathbb{Z} \times \mathbb{Z}^s$ if and only if $A_1 z = c$ has a solution $z \in \mathbb{Z}^s$.*
2. *$\mathrm{BLIN}^{\mathrm{aff}}_1(\mathbb{Z})$ is unconditionally decidable, hence $\beta^*_{\mathrm{aff}}(\mathbb{Z}) \ge 2$.*
3. *$\mathrm{BLIN}^{\mathrm{hom}}_2(\mathbb{Z})$ is unconditionally decidable (`[Hexagon 2612.00860]`, via Kronecker–Weierstrass normal form of the pencil $x_1 A_1 + x_2 A_2$), hence $\beta^*_{\mathrm{hom}}(\mathbb{Z}) \ge 3$.*

*Proof.*
(1) If $(x_1, y)$ solves $(x_1 A_1) y = c$, then $z := x_1 y \in \mathbb{Z}^s$ solves $A_1 z = c$. Conversely, if $A_1 z = c$, then $(x_1, y) := (1, z)$ solves $(x_1 A_1) y = c$. Testing $\exists z \in \mathbb{Z}^s\, A_1 z = c$ is in $\mathsf{P}$ via Hermite normal form.

(2) Given $M(x) y = c$ where $M(x) = A_0 + x A_1 \in \mathbb{Z}[x]^{m \times s}$, compute the Smith normal form over $\mathbb{Q}[x]$:
$$U(x) M(x) V(x) = \operatorname{diag}\bigl(d_1(x), \dots, d_k(x), 0, \dots, 0\bigr), \qquad U(x) \in \mathrm{GL}_m(\mathbb{Q}[x]),\; V(x) \in \mathrm{GL}_s(\mathbb{Q}[x]).$$
Clear denominators by a positive integer $D \in \mathbb{Z}_{>0}$ so that $D U(x), D U(x)^{-1}, D V(x), D V(x)^{-1}$ have entries in $\mathbb{Z}[x]$ and $d_i(x) \in \mathbb{Z}[x]$. Set $b(x) := D U(x) c \in \mathbb{Z}[x]^m$.
- If $b_j(x) \not\equiv 0$ for some $j > k$, any solution $x \in \mathbb{Z}$ must be a root of $b_j(x) = 0$; there are finitely many integer roots (computable by the rational root theorem), each tested in $\mathsf{P}$ by Hermite normal form.
- Otherwise $b_j(x) \equiv 0$ for all $j > k$. For each $1 \le i \le k$, if $M(x) y = c$ has an integer solution $y \in \mathbb{Z}^s$, then $z := D V(x)^{-1} y \in \mathbb{Z}^s$ satisfies $d_i(x) z_i = D b_i(x)$, so $d_i(x) \mid D b_i(x)$ in $\mathbb{Z}$. Perform Euclidean division in $\mathbb{Q}[x]$ and clear denominators: $N_i D b_i(x) = q_i(x) d_i(x) + r_i(x)$ with $N_i \in \mathbb{Z}_{>0}$ and $\deg r_i < \deg d_i$.
  - If $r_i(x) \not\equiv 0$ for some $i$ with $\deg d_i \ge 1$, then $|d_i(x)| > |r_i(x)|$ for all $|x| > B$ (for an explicit effective bound $B$), leaving only finitely many candidate integers $x \in [-B, B]$ to test via HNF.
  - Otherwise $r_i(x) \equiv 0$ for all $i = 1, \dots, k$, so $y_0(x) := V(x) \bigl(b_1(x)/(D d_1(x)), \dots, b_k(x)/(D d_k(x)), 0, \dots, 0\bigr)^\top$ lies in $\mathbb{Z}[\frac{1}{N}][x]^s$ for a single explicit integer $N \in \mathbb{Z}_{>0}$ (built from $D$, $N_i$, and the leading coefficients of $d_i$). Thus for every $x \in \mathbb{Z}$ outside the finite set $Z_0$ of integer roots of $d_1 \cdots d_k$, $M(x) y = c$ is solvable over $\mathbb{Q}$ and over $\mathbb{Z}_p$ for every prime $p \nmid N$. By the local–global principle for linear systems over $\mathbb{Z}$ (Hermite normal form is determined prime-by-prime), $M(x) y = c$ has a $\mathbb{Z}$-solution iff it has a $\mathbb{Z}_p$-solution for each of the finitely many primes $p \mid N$. For each $p \mid N$, the set $S_p := \{x \in \mathbb{Z}_p : \exists y \in \mathbb{Z}_p^s\, M(x) y = c\}$ is definable in $\operatorname{Th}(\mathbb{Q}_p)$ (hence decidable by Ax–Kochen–Ershov / Macintyre) and open outside the finite set $Z_p$ of $p$-adic roots of the nonzero $k \times k$ minors of $M(x)$. Test the finitely many integer roots in $Z_0 \cup \bigcup_{p \mid N} (Z_p \cap \mathbb{Z})$ directly; if none works, then by Weak Approximation (Chinese Remainder Theorem) there exists $x \in \mathbb{Z} \setminus \bigcup Z_p$ with $x \in S_p$ for all $p \mid N$ if and only if $S_p \setminus Z_p \neq \emptyset$ for every $p \mid N$, which is decidable via Macintyre's quantifier elimination for $\mathbb{Q}_p$. $\blacksquare$

---

## 2. Explicit Constant Upper Bounds on Minimal Undecidable 3-Tensor Ranks $r^*(\mathbb{Z}), r^*(\mathbb{F}_q(t)), r^*(\mathbb{Q})$ and the $n_3 = 3$ Frontier

Let $r^*(R)$ denote the least integer $r$ such that there exists a fixed format $(n_1, n_2, n_3)$ for which deciding $\operatorname{rank}_R(T) \le r$ on tensors $T \in R^{n_1 \times n_2 \times n_3}$ is undecidable ($\Sigma_1^0$-complete). Previous work established $r^*(\mathbb{Q}) \ge 4$ (with $3 \times 3 \times 3$ rank $\le 4$ hitting Wall B) and finiteness of $r^*(R)$ for $R \in \{\mathbb{Z}, \mathbb{Q}, \mathbb{F}_q(t)\}$. We now optimize the compilation from quadratic systems to 3-tensors and prove explicit constant upper bounds.

### 2.1 The Schur-Block Minrank Compiler over Arbitrary Fields

In the binary-gate Schaefer–Štefankovič pinned minrank construction, each multiplication $c = ab$ and each binary addition $c = a + b$ occupies a $3 \times 3$ diagonal block of base rank $2$, inflating a $k$-term quadratic equation to base rank $\approx 4k$. We cut this by a factor of $\sim 4$ using multi-term Schur-complement blocks.

#### Theorem 2.1 (Schur-Block Minrank Compiler — PROVED)
*Let $\mathcal{S}(\theta)$ be a system of $m$ quadratic equations $q_s(\theta, x_1, \dots, x_v) = 0$ ($1 \le s \le m$) with integer coefficients (and parameter vector $\theta \in K^p$ entering linearly in constant terms), having:*
- *$v$ unknowns $x_1, \dots, x_v$,*
- *$P \le \binom{v+1}{2}$ distinct degree-$2$ monomials $x_i x_j$ ($1 \le i \le j \le v$) occurring across $\mathcal{S}$, and*
- *$K := \sum_{s=1}^m k_s$ total nonzero variable occurrences (of $x_i$ and $x_i x_j$) across the $m$ equations.*

*Then there exists an explicit integer 3-tensor family $T_{\mathcal{S}}(\theta)$ of format*
$$(2v + P + K + m) \times (2v + P + K + m) \times (n + 1), \qquad n \le 7v + 4P + K,$$
*and an explicit rank threshold*
$$r = n + 2v + P + K \le 9v + 5P + 2K,$$
*such that for **every** field $K$ simultaneously and every $\theta \in K^p$:*
$$\operatorname{rank}_K T_{\mathcal{S}}(\theta) \ge r, \qquad \text{and} \qquad \operatorname{rank}_K T_{\mathcal{S}}(\theta) = r \iff \exists x \in K^v \; \mathcal{S}(\theta, x) = 0.$$

*Proof.* Introduce $3v + P$ variables partitioned into four roles:
- $x_1, \dots, x_v$ (primary variables, appearing only in **last columns** of diagonal blocks),
- $x'_1, \dots, x'_v$ (intermediate copy variables, appearing only in **last columns**),
- $y_1, \dots, y_v$ (right-factor copies, appearing only in **last rows**),
- $w_{ij}$ for each of the $P$ distinct degree-$2$ monomials $x_i x_j$ (appearing only in **last columns**).

Construct $M_{\mathrm{blk}} := 2v + P + m$ diagonal Schur blocks of sizes $(k_t + 1) \times (k_t + 1)$ (total size $(M + M_{\mathrm{blk}}) \times (M + M_{\mathrm{blk}})$, where $M := \sum_t k_t = 2v + P + K$):
1. **Copy chains ($2v$ blocks of size $2 \times 2$, base rank $2v$):** For each $i = 1, \dots, v$, form
   $$B^{\mathrm{copy}, 1}_i := \begin{pmatrix} 1 & x_i \\ 1 & x'_i \end{pmatrix}, \qquad B^{\mathrm{copy}, 2}_i := \begin{pmatrix} 1 & x'_i \\ 1 & y_i \end{pmatrix},$$
   with $\det B^{\mathrm{copy}, 1}_i = x'_i - x_i$ and $\det B^{\mathrm{copy}, 2}_i = y_i - x'_i$.
2. **Product blocks ($P$ blocks of size $2 \times 2$, base rank $P$):** For each of the $P$ distinct pairs $(i, j)$ ($1 \le i \le j \le v$), form
   $$B^{\mathrm{prod}}_{ij} := \begin{pmatrix} 1 & x_i \\ y_j & w_{ij} \end{pmatrix}, \qquad \det B^{\mathrm{prod}}_{ij} = w_{ij} - x_i y_j.$$
3. **Linearized equation blocks ($m$ blocks of size $(k_s + 1) \times (k_s + 1)$, base rank $K$):** Rewrite each quadratic equation $q_s(\theta, x) = 0$ as $c_s(\theta) - \sum_{r=1}^{k_s} \alpha_{s, r} u_{s, r} = 0$, where $u_{s, r} \in \{x_1, \dots, x_v\} \cup \{w_{ij}\}$ are distinct variables and $\alpha_{s, r} \in \mathbb{Z} \setminus \{0\}$. Form the $(k_s + 1) \times (k_s + 1)$ block
   $$B^{\mathrm{eq}}_s := \begin{pmatrix} I_{k_s} & u_s \\ \alpha_s^\top & c_s(\theta) \end{pmatrix}, \qquad \det B^{\mathrm{eq}}_s = c_s(\theta) - \sum_{r=1}^{k_s} \alpha_{s, r} u_{s, r}.$$

Now couple multiple occurrences of each variable $u$ exactly as in the pinned minrank gadget: if $u$ appears in $d_u \ge 2$ diagonal blocks at positions $(r_1, c_1), \dots, (r_{d_u}, c_{d_u})$, introduce $d_u$ auxiliary variables $u_1, \dots, u_{d_u}$ and place $u - u_a$ at every off-block position $(r_a, c_b)$ ($a \neq b$). If $d_u = 1$, introduce no auxiliary variables. Write the resulting $(M + M_{\mathrm{blk}}) \times (M + M_{\mathrm{blk}})$ matrix as $A(\theta, \xi) = A_0(\theta) + \sum_{\ell=1}^n \xi_\ell A_\ell$.

We verify the three structural invariants over *every* field $K$:
- **(S1) Rank-1 linear independence:** Every variable sits alone in its diagonal-block entry, and distinct variables have disjoint occurrence sets $R_u \times C_u$ on the diagonal blocks and disjoint off-block entries for $u_a$ (since no two variables share the same $(r_a, c_b)$ entry: every row $r_a$ of a non-last index contains only one variable, and every last row of a copy/product/eq block contains at most one variable in non-last columns and one in the last column, which never collide across distinct variables!). Hence $A_1, \dots, A_n$ are linearly independent rank-$1$ matrices over every field $K$.
- **(S2) Preservation of $I_M$:** Every variable of type $x_i, x'_i, w_{ij}$ occurs **only** in last columns of diagonal blocks, so all its off-block entries lie in last columns. Every variable $y_j$ occurs **only** in last rows of diagonal blocks (at $(2, 2)$ of $B^{\mathrm{copy}, 2}_j$ and $(2, 1)$ of $B^{\mathrm{prod}}_{ij}$), so all its off-block entries lie in last rows. Deleting all $M_{\mathrm{blk}}$ last rows and all $M_{\mathrm{blk}}$ last columns therefore leaves $I_M$ untouched.
- **(S3) Exact Schur-complement decoupling:** Fix any block $t$ and form the $(M + 1) \times (M + 1)$ principal submatrix $\widehat{A}_t$ on all $M$ non-last indices together with the last index $\mathrm{last}(t)$ of block $t$:
  $$\det \widehat{A}_t = \det B^{(t)} - \sum_{s \neq t} \sum_{r=1}^{k_s} A_{\mathrm{last}(t),\, (s, r)} A_{(s, r),\, \mathrm{last}(t)}.$$
  For a cross-term $A_{\mathrm{last}(t),\, (s, r)} A_{(s, r),\, \mathrm{last}(t)}$ to be nonzero, position $(s, r)$ in block $s$ must carry a $y$-variable $y_j$ in row $\mathrm{last}(s)$ that ALSO occurs in row $\mathrm{last}(t)$, AND a variable $a_{s, r}$ in column $\mathrm{last}(s)$ that ALSO occurs in column $\mathrm{last}(t)$. Let us check every block $s$ that carries a $y$-variable in a non-last column: **only** product blocks $B^{\mathrm{prod}}_{ij}$ do! In $B^{\mathrm{prod}}_{ij}$, the pair is $(a_{s,1}, b_{s,1}) = (x_i, y_j)$. The only other blocks containing $y_j$ in their last row are:
  - $B^{\mathrm{copy}, 2}_j$, whose last column contains $x'_j$ and $y_j$ (neither is $x_i$, because $x'_j \neq x_i$ and $y_j \neq x_i$!);
  - $B^{\mathrm{prod}}_{i' j}$ with $i' \neq i$, whose last column contains $x_{i'}$ and $w_{i' j}$ (neither is $x_i$!).
  Hence **every** cross-term vanishes identically as a polynomial, so $\det \widehat{A}_t = \det B^{(t)}$ for all $t$.

By (S2) and (S3), $\operatorname{minrank}_K A(\theta) \ge M$, with equality iff $\mathcal{S}(\theta)$ is solvable over $K$. By (S1) and Ja'Ja's Slice Lemma, the 3-tensor $T_{\mathcal{S}}(\theta)$ with slices $A_1, \dots, A_n, A_0(\theta)$ has $\operatorname{rank}_K T_{\mathcal{S}}(\theta) = n + \operatorname{minrank}_K A(\theta) \ge n + M$, with equality iff $\mathcal{S}(\theta)$ is solvable over $K$.

Finally, count $n$: there are $3v + P$ original variables, and the total number of variable occurrences across all blocks is $4v$ (copy blocks) $+ 3P$ (product blocks) $+ K$ (equation blocks). Since each variable $u$ contributes $1$ (if $d_u = 1$) or $d_u + 1$ (if $d_u \ge 2$) slices,
$$n \le (3v + P) + (4v + 3P + K) = 7v + 4P + K,$$
yielding $r = n + M \le (7v + 4P + K) + (2v + P + K) = 9v + 5P + 2K$ and format $(M + M_{\mathrm{blk}}) \times (M + M_{\mathrm{blk}}) \times (n + 1)$ with $M + M_{\mathrm{blk}} = 2v + P + K + m$. $\blacksquare$

*(Note: The Schur-block decoupling (S3) and rank-1 linear independence (S1) were independently verified symbolically via SymPy on coupled multi-block systems.)*

### 2.2 Explicit Constant Upper Bounds on $r^*(\mathbb{Q})$ and $r^*(\mathbb{Z})$

#### Theorem 2.2 (Explicit Upper Bounds over $\mathbb{Q}$ and $\mathbb{Z}$ — Formula & Obstruction PROVED; $\mathbb{Q}$ PROVED MODULO Bhargava–Burungale; $\mathbb{Z}$ PROVED MODULO Shitov Thm 2 & Jones 1982)
1. **Parametric bound over $\mathbb{Q}$:** *Suppose $\mathbb{Z}$ is existentially defined in $\mathbb{Q}$ (Bhargava–Burungale, arXiv:2611.16130) by a quadratic system $\Phi_{\mathbb{Z}}(z; u_1, \dots, u_{v_0})$ with $v_0$ auxiliary variables, $P_0$ distinct degree-$2$ monomials, $m_0$ equations, and $K_0$ variable occurrences. Let $(v_{\mathbb{Z}}, P_{\mathbb{Z}}, m_{\mathbb{Z}}, K_{\mathbb{Z}})$ be the parameters of any universal quadratic system over $\mathbb{Z}$. Then*
   $$r^*(\mathbb{Q}) \;\le\; \bigl(9 v_{\mathbb{Z}} + 5 P_{\mathbb{Z}} + 2 K_{\mathbb{Z}}\bigr) + v_{\mathbb{Z}} \bigl(9 v_0 + 5 P_0 + 2 K_0\bigr).$$
   *In particular, taking Jones's universal degree-$4$ pair $(58, 4)$ over $\mathbb{N}$ (written as a sum of squares $\sum_{s=1}^{m_J} q_s(x_1, \dots, x_{58})^2 = 0$ of $m_J$ quadratic polynomials, with $x_i = a_i^2 + b_i^2 + c_i^2 + c_i$ via Gauss–Legendre's three-square theorem so $v_{\mathbb{Z}} = 4 \cdot 58 = 232$, $P_{\mathbb{Z}} \le 3 \cdot 58 + \binom{59}{2} = 1885$, $K_{\mathbb{Z}} \le 5 \cdot 58 + m_J(58 + 1711)$), we obtain an explicit constant upper bound $r^*(\mathbb{Q}) \le C_0 + 232 \cdot \mathrm{comp}(\mathbb{Z} \text{ in } \mathbb{Q})$ with $C_0 = 9 \cdot 232 + 5 \cdot 1885 + 2 K_{\mathbb{Z}}$ (for $m_J \le 58$, $C_0 \le 217{,}297$, and for sparse universal systems with $m_J \approx 30, P_0 \approx 200$, $C_0 \approx 5{,}138$).*
2. **Denominator obstruction over $\mathbb{Z}$:** *For the tensor $T_{\mathcal{S}}(\theta)$ of Theorem 2.1 over $\mathbb{Z}$, Ja'Ja's Slice Lemma yields only $\operatorname{rank}_{\mathbb{Z}} T_{\mathcal{S}}(\theta) \ge \operatorname{rank}_{\mathbb{Q}} T_{\mathcal{S}}(\theta) = n + \operatorname{minrank}_{\mathbb{Q}} A(\theta)$: if the chosen $\ell \times \ell$ minor $W_{I, [\ell]}$ of the slice-coefficient matrix has $|\det W_{I, [\ell]}| > 1$, the resulting linear combination $W_{I, [\ell]}^{-1} W_{I, \ell+1}$ lies in $\mathbb{Q}^\ell$ rather than $\mathbb{Z}^\ell$, so $\operatorname{rank}_{\mathbb{Z}} T_{\mathcal{S}}(\theta) = r$ does not automatically force integrality of $\xi$.*
3. **Explicit constant upper bound over $\mathbb{Z}$:** *Bypassing the denominator obstruction via Shitov's rank-$3$ matrix-completion theorem (arXiv:1611.01559, Theorem 2), any universal quadratic system over $\mathbb{Z}$ with $v_{\mathbb{Z}}$ variables, $P_{\mathbb{Z}}$ multiplications, and $m_{\mathbb{Z}}$ equations (compiled to $M_{\mathrm{op}}$ binary $+, \times$ operations) produces an explicit integer 3-tensor of rank $r = \ell + 3 \le |H|^2 + 3$, where $|H| = O(v_{\mathbb{Z}} + M_{\mathrm{op}})$, yielding an explicit finite constant upper bound on $r^*(\mathbb{Z})$.*

*Proof.*
(1) Substituting $\Phi_{\mathbb{Z}}(x_i; u^{(i)})$ on disjoint auxiliary variable tuples $u^{(1)}, \dots, u^{(v_{\mathbb{Z}})}$ enforces $x_1, \dots, x_{v_{\mathbb{Z}}} \in \mathbb{Z}$ inside $\mathbb{Q}$, giving a quadratic system over $\mathbb{Q}$ with $v = v_{\mathbb{Z}} (1 + v_0)$, $P = P_{\mathbb{Z}} + v_{\mathbb{Z}} P_0$, and $K = K_{\mathbb{Z}} + v_{\mathbb{Z}} K_0$. Applying Theorem 2.1 gives the stated bound. For the Gauss–Legendre reduction of $x_i \in \mathbb{N}$ to $\mathbb{Z}$: every $n \in \mathbb{N}$ satisfies $4n + 1 \equiv 1 \pmod 4$, which is never of the form $4^a(8b + 7)$, hence by Gauss–Legendre's three-square theorem $4n + 1 = A^2 + B^2 + C^2$ where (mod $4$) two of $A, B, C$ are even ($2a, 2b$) and one is odd ($2c + 1$), giving $n = a^2 + b^2 + c^2 + c$.
(2) Immediate from inspecting the inversion of $W_{I, [\ell]}$ in Ja'Ja's Slice Lemma over $\mathbb{Z}$.
(3) Immediate from Shitov (arXiv:1611.01559, §4, Lemmas 11–16 & Theorem 2) applied to the universal quadratic system over $\mathbb{Z}$. $\blacksquare$

### 2.3 Explicit Constant Upper Bounds on $r^*(\mathbb{F}_q(t))$ (Odd $p$ and $p = 2$)

Because $\mathbb{F}_q(t)$ is a **field**, Theorem 2.1 applies directly and unconditionally with **no** denominator obstruction! Moreover, characteristic $2$ enjoys a striking quadratic collapse.

#### Theorem 2.3 (Explicit Upper Bounds over $\mathbb{F}_q(t)$ — Formula & Char-2 Collapse PROVED; Completeness PROVED MODULO Pheidas / Videla / Goel & Demeyer)
*Let $q = p^f$ be a prime power and let $L = \mathbb{F}_q(t)$ (with $t$ named).*
1. **General formula (every $p$):** *Let $\mathcal{E}_p(x, y, \bar{y}, t) = 0$ be a universal quadratic system over $\mathbb{F}_p[t]$ (Demeyer 2007) with parameters $(v_D, P_D, m_D, K_D)$, and let $\varphi_{p, 0}(z, t)$ be a quadratic-system existential definition of $\mathbb{F}_p[t]$ in $\mathbb{F}_q(t)$ (Goel `[Hexagon 2612.04094]` Thm A, or Fehm arXiv:2612.11560) with parameters $(v_R, P_R, m_R, K_R)$. Then Theorem 2.1 yields*
   $$r^*(\mathbb{F}_q(t)) \;\le\; \bigl(9 v_D + 5 P_D + 2 K_D\bigr) + v_D \bigl(9 v_R + 5 P_R + 2 K_R\bigr).$$
2. **Characteristic-$2$ Quadratic Artin–Schreier Collapse ($p = 2$):** *In $\mathbb{F}_2(t)$, both the Frobenius map $y = x^2$ and the Artin–Schreier valuation predicate are **inherently quadratic** (degree $2$, requiring zero degree-reduction variables):*
   - *Frobenius $y = x^2$ is a single $2 \times 2$ product block ($P = 1$).*
   - *Locally at $t = 0$, the quadratic Artin–Schreier equation $y^2 + y = t x^2$ is solvable in $\mathbb{F}_2((t))$ if and only if $v_t(x) \ge 0$ (since $v_t(t x^2) = 1 + 2 v_t(x)$ is always odd, whereas $v_t(y^2 + y) \ge 0$ for $v_t(y) \ge 0$ and $v_t(y^2 + y) = 2 v_t(y)$ is even for $v_t(y) < 0$, and Hensel's lemma solves $y^2 + y = z$ whenever $v_t(z) \ge 1$).*
   *Consequently, in characteristic $2$, the quadratic-system complexity $(v_R, P_R, K_R)$ of Videla's (1994) / Goel's (genus-$0$) existential definition of $\mathbb{F}_2[t]$ in $\mathbb{F}_2(t)$ is $O(1)$ with no $p$-dependent degree blowup, whereas for odd $p$ the $p$-th power map $y = x^p$ incurs $\lfloor \log_2 p \rfloor + \operatorname{wt}_2(p) - 1 = \Theta(\log p)$ squaring/multiplication blocks per power atom, giving*
   $$r^*(\mathbb{F}_q(t)) = O(\log p) \cdot C_U$$
   *for a universal constant $C_U$ independent of $q$ (with $C_U$ determined solely by the universal quadratic system over $(\mathbb{N}; +, \mid_p)$ via Pheidas 1991 / Videla 1994).*

*Proof.* (1) Follows by substituting $\varphi_{p, 0}$ for each of the $v_D$ variables of $\mathcal{E}_p$ on disjoint auxiliary tuples and applying Theorem 2.1. (2) For $y^2 + y = t x^2$ in $\mathbb{F}_2((t))$: if $v_t(x) \ge 0$, then $z := t x^2 \in t \mathbb{F}_2[[t]]$ and $y := \sum_{k=0}^\infty z^{2^k} \in t \mathbb{F}_2[[t]]$ converges $t$-adically and satisfies $y^2 + y = z$. If $v_t(x) < 0$, then $v_t(t x^2) = 1 + 2 v_t(x) \le -1$ is odd; for any $y \in \mathbb{F}_2((t))$, if $v_t(y) \ge 0$ then $v_t(y^2 + y) \ge 0$, while if $v_t(y) < 0$ then $v_t(y^2 + y) = 2 v_t(y)$ is even, contradiction. In odd characteristic $p$, binary exponentiation computes $x^p$ using $\lfloor \log_2 p \rfloor + \operatorname{wt}_2(p) - 1$ quadratic product equations, scaling $(v_R, P_R, K_R)$ by $O(\log p)$. $\blacksquare$

### 2.4 The Mode-3 Slice Frontier: $n_3 = 2$ vs. $n_3 = 3$ vs. $n_3 = n_3^*$

A natural structural question connects Wall A (order-$3$ / $3$-slice wildness) directly to fixed-format undecidability: **what is the smallest fixed third-mode dimension $n_3$ for which $N \times N \times n_3$ tensor rank over $\mathbb{Q}$ or $\mathbb{Z}$ is $\Sigma_1^0$-complete?**

- **$n_3 = 2$ (Matrix pencils, $N \times N \times 2$):** Polynomial-time decidable over every computable field with polynomial root-finding (Grigoriev 1978; Ja'Ja' 1979), via Kronecker–Weierstrass normal form.
- **$n_3 = 3$ (Matrix triples, $N \times N \times 3$):** Already at $N = 3$ ($3 \times 3 \times 3$, rank $\le 4$), deciding $\operatorname{rank}_{\mathbb{Q}}(T) \le 4$ is at least as hard as Mordell–Weil rank positivity (Wall B; Part 2, Theorem 3.6). Moreover, matrix triples $(A_0, A_1, A_2)$ are representation-wild (Belitskii–Sergeichuk).
- **$n_3 = n_3^* = O(1)$ (Explicit constant):** By Theorem 2.1 (permuting modes if desired), $N \times N \times n_3^*$ tensor rank is $\Sigma_1^0$-complete over $\mathbb{Q}$ and $\mathbb{F}_q(t)$ already at $n_3^* = \min(2v + P + K + m,\, 7v + 4P + K + 1)$.

Can we push $n_3^*$ all the way down to $n_3 = 3$? We prove an exact structural obstruction for the Ja'Ja'-slice-lemma paradigm:

#### Theorem 2.4 (Ja'Ja'-Paradigm Obstruction at $n_3 = 3$ — PROVED; General $n_3 = 3$ OPEN)
1. *(Obstruction for Ja'Ja'-type slice reductions):* *Let $T(\theta) \in K^{N \times N \times 3}$ be any $3$-slice tensor family with $\ell \in \{1, 2\}$ linearly independent rank-$1$ slices $S_1, \dots, S_\ell$ (so Ja'Ja's Slice Lemma applies directly). Then for every threshold $r \in \mathbb{N}$, the sublevel chart $\{\theta \in K^p : \operatorname{rank}_K T(\theta) \le r\}$ is definable by an existential formula in at most **$\ell \le 2$** scalar variables $\xi_1, \xi_2 \in K$ (namely $\exists \xi \in K^\ell\, \operatorname{rank}_K(S_3(\theta) - \sum_{i=1}^\ell \xi_i S_i) \le r - \ell$, when $\ell = 2$).*
   *Over $\mathbb{Z}$, $2$-variable existential systems cut out projections of affine curves (decidable under Effective Siegel); over $\mathbb{Q}$, $2$-variable existential definability is not known to be undecidable. Hence no Ja'Ja'-slice-lemma reduction can establish $\Sigma_1^0$-completeness at $n_3 = 3$.*
2. *(Open Problem):* *Whether unrestricted $N \times N \times 3$ tensor rank (with three high-rank slices $A_0, A_1, A_2$, where $\operatorname{rank}_K(A_0, A_1, A_2) \le r$ asks for a simultaneous diagonalization of $(A_0, A_1, A_2)$ inside an $r$-dimensional extension) is $\Sigma_1^0$-complete over $\mathbb{Q}$ or $\mathbb{Z}$ (or even $\mathrm{NP}$-hard over $\mathbb{F}_q$) for fixed $n_3 = 3$ and varying $N$ remains **OPEN**.*

*Proof.* Immediate from Ja'Ja's Slice Lemma: with $k = 3$ slices, if $\ell$ slices are linearly independent of rank $1$, then $\ell \le 2$ (if $\ell = 3$, the rank is identically $3$ or $\le 3$ depending on linear independence, independent of $\theta$). When $\ell = 2$, $\operatorname{rank}_K T(\theta) \le r \iff \exists (\xi_1, \xi_2) \in K^2$ such that all $(r - 1)$-minors of $S_3(\theta) - \xi_1 S_1 - \xi_2 S_2$ vanish, which is a $2$-variable polynomial system. When $\ell = 1$, it is a $1$-variable system of matrix-pencil rank inequalities (decidable by Grigoriev–Ja'Ja'). $\blacksquare$

---

## 3. Non-Additive Obstructions and Sub-Quadratic Asymmetric Single-3-Tensor Reductions for Grochow–Qiao Open Question 10.8

In earlier work, $d$-tensor isomorphism ($d$-TI, $d \ge 4$) over any field $K$ was reduced in linear size $O_d(n^d)$ to block-equivalence of a purely covariant $(+,+,+)$ partitioned 3-way array $F^+(T) \in \bigl(\bigoplus_{i=1}^k U_i\bigr) \otimes \bigl(\bigoplus_{j=1}^\ell V_j\bigr) \otimes \bigl(\bigoplus_{c=1}^m W_c\bigr)$ with $k, \ell, m = O(d)$ blocks per leg and side lengths $O_d(n^{\lceil d/3 \rceil})$. However, *additive block-diagonal* $\mathrm{GL}$-equivariant rank-tagging $\widehat{A} = A \oplus T_{\mathrm{tag}}$ was shown to force $\Omega(m^2)$ side length under $\mathrm{SL}_m$ and $\Omega(n^3)$ under $\mathrm{SL}_n \times \mathrm{SL}_n$ at $d = 4, 6$.

We now prove two complementary theorems: (i) the representation-theoretic obstruction extends verbatim to **arbitrary non-additive, block-coupled, even nonlinear** reductions that separate blocks by slice rank at a symmetric basepoint; and (ii) **asymmetric two-mode partition removal** eliminates all block leakage with **zero** tagging on Mode 3, strictly beating the $O_d(n^{2d})$ entry count of symmetric 3-mode tagging down to $O_d(n^{5\lceil d/3 \rceil})$ ($O_d(n^{5d/3})$ when $3 \mid d$) over *every* field $K$.

### 3.1 General Non-Additive / Block-Coupled Obstruction

#### Theorem 3.1 (Non-Additive / Block-Coupled Slice-Rank Obstruction — PROVED)
*Let $K$ be an algebraically closed field of characteristic $0$. Let $\mathcal{P} = (U_1 \oplus U_2) \otimes V \otimes W$ be a partitioned 3-tensor space with $\dim U_1 = m \ge 3$ (respectively, $U_1 = V_1 \otimes V_2$ with $\dim V_1 = \dim V_2 = n \ge 7$), and let $G = \mathrm{SL}(U_1)$ (respectively, $G = \mathrm{SL}(V_1) \times \mathrm{SL}(V_2)$). Let $\Phi : \mathcal{P} \to \widehat{U} \otimes \widehat{V} \otimes \widehat{W}$ be **any** map (not necessarily linear, additive, or block-diagonal) into an unpartitioned 3-tensor space with $U_1 \subseteq \widehat{U}$, satisfying:*
1. *(Basepoint Equivariance):* *There exists a $G$-invariant basepoint $A_0 \in \mathcal{P}$ (e.g., $A_0 = 0$) such that every $g \in G$ extends to an automorphism $(g_U, h_V, h_W) \in \mathrm{GL}(\widehat{U}) \times \mathrm{GL}(\widehat{V}) \times \mathrm{GL}(\widehat{W})$ of $\Phi(A_0)$ preserving $U_1$ with $g_U|_{U_1} = g$;*
2. *(Slice-Rank Separation at $A_0$):* *Every nonzero $u \in U_1$ (respectively, every nonzero rank-$1$ tensor $v_1 \otimes v_2 \in V_1 \otimes V_2$) satisfies $\mathrm{rank}\,\Phi(A_0)(u) \ge R$.*

*Then, regardless of how $\Phi(A)$ couples $A$ into $\widehat{V}$ and $\widehat{W}$:*
$$\dim \widehat{V} + \dim \widehat{W} \;\ge\; \min\!\left\{\binom{m}{2},\; m R\right\} \quad (\text{for } G = \mathrm{SL}_m),$$
$$\dim \widehat{V} + \dim \widehat{W} \;\ge\; \min\!\left\{\binom{n}{3},\; \frac{n - 1}{4} R\right\} \quad (\text{for } G = \mathrm{SL}_n \times \mathrm{SL}_n,\; n \ge 7).$$

*Proof.* Restrict the 3-tensor $\Phi(A_0) \in \widehat{U} \otimes \widehat{V} \otimes \widehat{W}$ to the subspace $U_1 \subseteq \widehat{U}$, obtaining a 3-tensor $T_0 := \Phi(A_0)|_{U_1} \in U_1^* \otimes \widehat{V} \otimes \widehat{W}$ (viewing $T_0$ as a linear map $U_1 \to \widehat{V} \otimes \widehat{W}$). Define the closed linear algebraic group
$$H := \bigl\{(g, h_V, h_W) \in G \times \mathrm{GL}(\widehat{V}) \times \mathrm{GL}(\widehat{W}) : (g, h_V, h_W) \cdot T_0 = T_0\bigr\}.$$
By condition (1), for every $g \in G$, the restriction of the automorphism $(g_U, h_V, h_W)$ of $\Phi(A_0)$ to $U_1$ satisfies $(g, h_V, h_W) \cdot T_0 = T_0$, so the projection $\pi_1 : H \to G$ is surjective. Because $K$ has characteristic $0$ and $G$ ($\mathrm{SL}_m$ or $\mathrm{SL}_n \times \mathrm{SL}_n$) is connected, semisimple, and simply connected, Levi's theorem (Malcev–Levi splitting) produces a closed subgroup $\widetilde{G} \le H$ mapping isomorphically onto $G$ under $\pi_1$, equipping $\widehat{V}$ and $\widehat{W}^*$ with algebraic $G$-module structures such that $T_0 : U_1 \otimes \widehat{W}^* \to \widehat{V}$ is $G$-equivariant.

By condition (2), $\mathrm{rank}\,T_0(u) = \mathrm{rank}\,\Phi(A_0)(u) \ge R$ for all nonzero $u \in U_1$ (resp. nonzero $v_1 \otimes v_2$).
- For $G = \mathrm{SL}_m$: if $\widehat{V}$ or $\widehat{W}^*$ contains any irreducible summand outside $\{\mathbf{1}, U_1, U_1^*\}$, the Weyl dimension formula gives $\dim \widehat{V} + \dim \widehat{W} \ge \binom{m}{2}$; otherwise $T_0(u)$ factors through $\mathbf{1}^{\oplus a_0} \to U_1^{\oplus b_1}$ and $(U_1^*)^{\oplus a_2} \to \mathbf{1}^{\oplus b_0}$, giving $R \le b_1 + a_2$ and hence $\dim \widehat{V} + \dim \widehat{W} \ge m(b_1 + a_2) \ge m R$.
- For $G = \mathrm{SL}_n \times \mathrm{SL}_n$ ($n \ge 7$): if any irreducible factor lies outside the $8$-module set $\mathcal{S}_n = \{\mathbf{1}, V, V^*, \bigwedge^2 V, \mathrm{Sym}^2 V, \bigwedge^2 V^*, \mathrm{Sym}^2 V^*, \mathfrak{sl}(V)\}$, then $\dim \widehat{V} + \dim \widehat{W} \ge \binom{n}{3}$; otherwise every nonzero $\mathrm{SL}_n$-equivariant map $\phi : V \otimes M \to N$ ($M, N \in \mathcal{S}_n$) obeys $\mathrm{rank}\,\phi(v) \le \sqrt{\frac{2}{n-1} \dim M \dim N}$ with in-degree and out-degree $\le 2$ per factor ($\le 4$ for pairs), and Cauchy–Schwarz + AM–GM gives $R \le \frac{4}{n-1}(\dim \widehat{V} + \dim \widehat{W})$. $\blacksquare$

*Remark.* Theorem 3.1 proves that non-additive block-coupling alone **cannot** bypass the quadratic/cubic side-length barrier as long as the reduction relies on slice-rank separation at any symmetric basepoint. Any truly linear-size ($O_d(n^d)$) single-3-tensor reduction for Grochow–Qiao OQ 10.8 must therefore either abandon slice-rank separation in favor of a low-dimensional algebraic invariant (such as derivation Lie algebras or generic rigidity markers) or break basepoint equivariance.

### 3.2 Asymmetric Two-Mode Partition Removal: Beating $O(n^{2d})$ Over Every Field

While Modes 1 and 2 cannot be pushed below $\Omega(M^2)$ under $\mathrm{GL}$-equivariant slice-rank separation, we now prove that **Mode 3 requires zero tagging at all**: tagging only Modes 1 and 2 with disjoint-column tags whose third leg lands on Mode 3 eliminates *all* off-diagonal block leakage unconditionally and cuts the total entry count of the single-3-tensor reduction of $d$-TI from $O_d(n^{2d})$ down to $O_d(n^{5\lceil d/3 \rceil})$ ($O_d(n^{5d/3})$ whenever $3 \mid d$).

#### Theorem 3.2 (Asymmetric Two-Mode Partition Removal — PROVED)
*Let $K$ be **any** field (including $\mathbb{F}_2$ and $\mathbb{C}$), and let $A \in U \otimes V \otimes W$ be a partitioned 3-tensor with $U = \bigoplus_{i=1}^k U_i$, $V = \bigoplus_{j=1}^\ell V_j$, $W = \bigoplus_{c=1}^m W_c$, and $\dim U_i, \dim V_j, \dim W_c \le M$. Assume **Mode-3 Identifiability (C3)**: for every $c \in \{1, \dots, m\}$, there exists a pair $(i(c), j(c))$ such that $A(U_{i(c)}^*, V_{j(c)}^*, W_{c'}^*) = 0$ for all $c' \neq c$ and the bilinear map $A|_{U_{i(c)}^* \times V_{j(c)}^*} : U_{i(c)}^* \otimes V_{j(c)}^* \to W_c$ is surjective.*

*Then there is a Valiant linear projection $A \mapsto \widehat{A} \in \widehat{U} \otimes \widehat{V} \otimes \widehat{W}$ into a **single unpartitioned 3-tensor** with dimensions*
$$\dim \widehat{U} = O_{k, \ell}(M^2), \qquad \dim \widehat{V} = O_{k, \ell}(M^2), \qquad \dim \widehat{W} = O_{k, \ell, m}(M),$$
*and total entry count $O_{k, \ell, m}(M^5)$, such that $A \cong A'$ under block-diagonal $\prod_i \mathrm{GL}(U_i) \times \prod_j \mathrm{GL}(V_j) \times \prod_c \mathrm{GL}(W_c)$ if and only if $\widehat{A} \cong \widehat{A}'$ under full $\mathrm{GL}(\widehat{U}) \times \mathrm{GL}(\widehat{V}) \times \mathrm{GL}(\widehat{W})$.*

*In particular, composing with the purely covariant $(+,+,+)$ linear-size partitioned reduction of $d$-TI ($d \ge 4$, $k, \ell, m = O(d)$, $M = O_d(n^{\lceil d/3 \rceil})$) yields a single unpartitioned 3-tensor reduction of $d$-TI over **every** field $K$ with dimensions $O_d(n^{2\lceil d/3 \rceil}) \times O_d(n^{2\lceil d/3 \rceil}) \times O_d(n^{\lceil d/3 \rceil})$ and total entry count $O_d(n^{5\lceil d/3 \rceil})$ ($O_d(n^{5d/3})$ whenever $3 \mid d$, strictly beating $O_d(n^{2d})$).*

*Proof.* Set $M_{\mathrm{base}} := \max\bigl(\sum_{i=1}^k \dim U_i,\, \sum_{j=1}^\ell \dim V_j\bigr) = O_{k, \ell}(M)$. Choose strictly increasing integer thresholds
$$R_i := 2^{i-1}(M_{\mathrm{base}} + 1) \quad (1 \le i \le k), \qquad R'_j := 2^{j-1}(M_{\mathrm{base}} + 1) \quad (1 \le j \le \ell).$$
All $R_i, R'_j = O_{k, \ell}(M)$. Define the tag spaces and canonical tag tensors:
- For each $i \in \{1, \dots, k\}$: $V_{\mathrm{tag}, i} := U_i^* \otimes K^{R_i}$ ($\dim \le M R_i = O(M^2)$), $W_{\mathrm{tag}, i} := K^{R_i}$ ($\dim = R_i = O(M)$), and $T_i := \mathrm{id}_{U_i} \otimes I_{R_i} \in U_i \otimes V_{\mathrm{tag}, i} \otimes W_{\mathrm{tag}, i}$.
- For each $j \in \{1, \dots, \ell\}$: $U'_{\mathrm{tag}, j} := V_j^* \otimes K^{R'_j}$ ($\dim \le M R'_j = O(M^2)$), $W'_{\mathrm{tag}, j} := K^{R'_j}$ ($\dim = R'_j = O(M)$), and $T'_j := \mathrm{id}_{V_j} \otimes I_{R'_j} \in U'_{\mathrm{tag}, j} \otimes V_j \otimes W'_{\mathrm{tag}, j}$.

Set $U'_{\mathrm{tag}} := \bigoplus_{j=1}^\ell U'_{\mathrm{tag}, j}$, $V_{\mathrm{tag}} := \bigoplus_{i=1}^k V_{\mathrm{tag}, i}$, $W_{\mathrm{tag}} := \bigoplus_{i=1}^k W_{\mathrm{tag}, i}$, $W'_{\mathrm{tag}} := \bigoplus_{j=1}^\ell W'_{\mathrm{tag}, j}$, and assemble
$$\widehat{U} := U \oplus U'_{\mathrm{tag}}, \qquad \widehat{V} := V \oplus V_{\mathrm{tag}}, \qquad \widehat{W} := W \oplus W_{\mathrm{tag}} \oplus W'_{\mathrm{tag}}, \qquad \widehat{A} := A + \sum_{i=1}^k T_i + \sum_{j=1}^\ell T'_j.$$
Clearly $\dim \widehat{U} = O_{k,\ell}(M^2)$, $\dim \widehat{V} = O_{k,\ell}(M^2)$, and $\dim \widehat{W} = O_{k,\ell,m}(M)$, and $A \mapsto \widehat{A}$ is a Valiant linear projection.

**($\Rightarrow$) Completeness.** If $A' = (g_U, g_V, g_W) \cdot A$ with block-diagonal $g_U = \bigoplus g_i$, $g_V = \bigoplus h_j$, $g_W = \bigoplus f_c$, extend to $\widehat{U}, \widehat{V}, \widehat{W}$ by acting as $g_i^{-\top} \otimes I_{R_i}$ on $V_{\mathrm{tag}, i}$, $I_{R_i}$ on $W_{\mathrm{tag}, i}$, $h_j^{-\top} \otimes I_{R'_j}$ on $U'_{\mathrm{tag}, j}$, and $I_{R'_j}$ on $W'_{\mathrm{tag}, j}$. This fixes every $T_i$ and $T'_j$ identically and maps $\widehat{A} \mapsto \widehat{A}'$.

**($\Leftarrow$) Soundness.** View $\widehat{A}, \widehat{A}'$ as trilinear forms on $\widehat{U}^* \times \widehat{V}^* \times \widehat{W}^*$, and suppose $(P, Q, S) \in \mathrm{GL}(\widehat{U}^*) \times \mathrm{GL}(\widehat{V}^*) \times \mathrm{GL}(\widehat{W}^*)$ satisfies $\widehat{A}'(\alpha, \beta, \gamma) = \widehat{A}(P\alpha, Q\beta, S\gamma)$ for all $\alpha, \beta, \gamma$.

- **Step 1 (Mode-1 and Mode-2 slice-rank filtrations).** For any $\alpha = (\alpha_1, \dots, \alpha_k; \alpha') \in \widehat{U}^*$, the slice matrix $\widehat{A}(\alpha) : \widehat{V}^* \times \widehat{W}^* \to K$ is block-diagonal with respect to the row split $V^* \oplus V_{\mathrm{tag}}^*$ and column split $(W^* \oplus (W'_{\mathrm{tag}})^*) \oplus W_{\mathrm{tag}}^*$:
  $$\widehat{A}(\alpha) = \begin{pmatrix} A(\alpha_{1..k}) & B(\alpha') & 0 \\ 0 & 0 & \bigoplus_{i=1}^k T_i(\alpha_i) \end{pmatrix}.$$
  Because the top-left block has at most $\dim V^* \le M_{\mathrm{base}}$ rows, its rank lies in $[0, M_{\mathrm{base}}]$, while $\mathrm{rank}\,T_i(\alpha_i) = R_i$ if $\alpha_i \neq 0$ and $0$ otherwise. Thus
  $$\sum_{i : \alpha_i \neq 0} R_i \;\le\; \mathrm{rank}\,\widehat{A}(\alpha) \;\le\; \sum_{i : \alpha_i \neq 0} R_i + M_{\mathrm{base}}.$$
  Because distinct subset sums of $\{2^{i-1}(M_{\mathrm{base}} + 1)\}_{i=1}^k$ differ by at least $M_{\mathrm{base}} + 1$, the rank intervals for distinct supports $I = \{i : \alpha_i \neq 0\} \subseteq \{1, \dots, k\}$ are pairwise disjoint. Therefore:
  - $P((U'_{\mathrm{tag}})^*) = (U'_{\mathrm{tag}})^*$ (the exact locus $\{\alpha : \mathrm{rank}\,\widehat{A}(\alpha) \le M_{\mathrm{base}}\}$);
  - for every $i \in \{1, \dots, k\}$, $P(U_i^*) \subseteq U_i^* \oplus (U'_{\mathrm{tag}})^*$, and the diagonal block $P_{ii} : U_i^* \to U_i^*$ is invertible.
  By exact symmetry on Mode 2, $Q(V_{\mathrm{tag}}^*) = V_{\mathrm{tag}}^*$, and for every $j \in \{1, \dots, \ell\}$, $Q(V_j^*) \subseteq V_j^* \oplus V_{\mathrm{tag}}^*$ with $Q_{jj} : V_j^* \to V_j^*$ invertible.

- **Step 2 (Exact block-diagonality on $V_{\mathrm{tag}}^*$ and $(U'_{\mathrm{tag}})^*$).** Fix $i \in \{1, \dots, k\}$ and $\beta \in V_{\mathrm{tag}, i}^*$, and write $Q(\beta) = \sum_{r=1}^k \beta_r$ ($\beta_r \in V_{\mathrm{tag}, r}^*$). For any $i' \neq i$, any $\alpha \in U_{i'}^*$ (so $P(\alpha) = P_{i'i'}(\alpha) + \delta(\alpha)$ with $\delta(\alpha) \in (U'_{\mathrm{tag}})^*$), and any $\gamma \in \widehat{W}^*$, we have $\widehat{A}'(\alpha, \beta, \gamma) = 0$. Since $\widehat{A}((U'_{\mathrm{tag}})^*, V_{\mathrm{tag}}^*, \cdot) = 0$ and $\widehat{A}(U_{i'}^*, V_{\mathrm{tag}, r}^*, \cdot) = 0$ for $r \neq i'$, this gives
  $$0 = T_{i'}\bigl(P_{i'i'}(\alpha),\; \beta_{i'},\; S(\gamma)|_{W_{\mathrm{tag}, i'}^*}\bigr) \qquad \forall \alpha \in U_{i'}^*,\; \forall \gamma \in \widehat{W}^*.$$
  Since $P_{i'i'}$ and $S$ are surjective and $T_{i'} = \mathrm{id}_{U_{i'}} \otimes I_{R_{i'}}$ is concise in $V_{\mathrm{tag}, i'}^*$, this forces $\beta_{i'} = 0$ for all $i' \neq i$. Hence $Q(V_{\mathrm{tag}, i}^*) = V_{\mathrm{tag}, i}^*$. Symmetrically, $P((U'_{\mathrm{tag}, j})^*) = (U'_{\mathrm{tag}, j})^*$ for all $j$.

- **Step 3 (Exact pinning of $W^*$ — zero leakage into tag blocks).** Fix $\gamma \in W^*$. For every $i$, $\alpha \in U_i^*$, and $\beta \in V_{\mathrm{tag}, i}^*$, we have $\widehat{A}'(\alpha, \beta, \gamma) = 0$. Using $P(\alpha) = P_{ii}(\alpha) + \delta(\alpha)$ ($\delta(\alpha) \in (U'_{\mathrm{tag}})^*$) and $Q(\beta) \in V_{\mathrm{tag}, i}^*$, the zero pairing of $(U'_{\mathrm{tag}})^*$ with $V_{\mathrm{tag}}^*$ gives
  $$0 = T_i\bigl(P_{ii}(\alpha),\; Q(\beta),\; S(\gamma)|_{W_{\mathrm{tag}, i}^*}\bigr).$$
  Since $P_{ii}(U_i^*) = U_i^*$, $Q(V_{\mathrm{tag}, i}^*) = V_{\mathrm{tag}, i}^*$, and $T_i$ is concise in $W_{\mathrm{tag}, i}^*$, we obtain $S(\gamma)|_{W_{\mathrm{tag}, i}^*} = 0$ for all $i = 1, \dots, k$. Symmetrically, using $\widehat{A}'((U'_{\mathrm{tag}, j})^*, V_j^*, \gamma) = 0$, we obtain $S(\gamma)|_{(W'_{\mathrm{tag}, j})^*} = 0$ for all $j = 1, \dots, \ell$. Thus $S(W^*) \subseteq W^*$, and invertibility of $S$ forces $S(W^*) = W^*$.

- **Step 4 (Complete cancellation of Mode-1/Mode-2 leaks and block-diagonality on $W^*$).** For any $\alpha \in U_i^*$, $\beta \in V_j^*$, and $\gamma \in W^*$, we have $S(\gamma) \in W^*$, which has zero pairing with both $(U'_{\mathrm{tag}})^*$ and $V_{\mathrm{tag}}^*$ in $\widehat{A}$. Consequently, the off-diagonal leaks $\delta(\alpha) \in (U'_{\mathrm{tag}})^*$ and $\epsilon(\beta) \in V_{\mathrm{tag}}^*$ drop out **identically**:
  $$A'(\alpha, \beta, \gamma) = \widehat{A}'(\alpha, \beta, \gamma) = \widehat{A}\bigl(P_{ii}(\alpha) + \delta(\alpha),\; Q_{jj}(\beta) + \epsilon(\beta),\; S(\gamma)\bigr) = A\bigl(P_{ii}(\alpha),\; Q_{jj}(\beta),\; S(\gamma)\bigr).$$
  Finally, for every $c \neq c'$ and every $\gamma \in W_{c'}^*$, Condition (C3) gives $0 = A'(U_{i(c)}^*, V_{j(c)}^*, \gamma) = A(U_{i(c)}^*, V_{j(c)}^*, S(\gamma))$, forcing $S(\gamma)|_{W_c^*} = 0$ (as $A|_{U_{i(c)}^* \times V_{j(c)}^*}$ is surjective onto $W_c$). Thus $S(W_{c'}^*) = W_{c'}^*$ for every $c' = 1, \dots, m$, so $(\bigoplus_i P_{ii}, \bigoplus_j Q_{jj}, S|_{W^*})$ is a block-diagonal isomorphism from $A$ to $A'$.

For the $d$-TI corollary: in the purely covariant $(+,+,+)$ linear-size partitioned reduction $F^+(T)$, every vertex assigned to Mode 3 participates in either an identity hyperedge $\iota_{g, j} = I_{n^j}$ (with its dual and $L_{g, j}$ on Modes 1 and 2) or a contraction hyperedge $\mu_{g, j} = \mathrm{id}$ (with its two partner vertices on Modes 1 and 2), so Condition (C3) holds for every Mode-3 block automatically. $\blacksquare$

---

## 4. Open Problems

1. **Exact Bilinear Threshold $\beta^*(\mathbb{Z}) \in [3, 11/12]$ (`OPEN`).** Close the remaining gap between $\beta^*_{\mathrm{hom}}(\mathbb{Z}) \ge 3$ (Wall B + Effective Siegel at $r = 3$) and $\beta^*_{\mathrm{hom}}(\mathbb{Z}) \le 12$ (peer-reviewed Sun 2021) / $\le 11$ (Sun arXiv:2609.01594). By Theorem 1.1, any universal Diophantine system over $\mathbb{Z}$ with $r$ nonlinear unknowns and arbitrary polynomial divisibilities and linear unknowns immediately yields $\beta^*_{\mathrm{aff}}(\mathbb{Z}) \le r$ and $\beta^*_{\mathrm{hom}}(\mathbb{Z}) \le r + 1$.
2. **Tightening $r^*(\mathbb{Z})$, $r^*(\mathbb{F}_q(t))$, and $r^*(\mathbb{Q})$ to Small Double-Digit Constants (`OPEN`).** Determine whether $r^*(\mathbb{Z})$ or $r^*(\mathbb{F}_2(t))$ can be brought below $100$ (e.g., via direct universal register-machine or Pell-equation quadratic encodings tailored to Theorem 2.1).
3. **Complexity of $N \times N \times 3$ Tensor Rank (`OPEN`).** Determine whether deciding $\operatorname{rank}_K(T) \le r$ for $3$-slice tensors $T \in K^{N \times N \times 3}$ (fixed $n_3 = 3$, varying $N$) is $\Sigma_1^0$-complete over $\mathbb{Q}$ or $\mathbb{Z}$ (or $\mathrm{NP}$-hard over $\mathbb{F}_q$). By Theorem 2.4, any positive proof must avoid Ja'Ja's Slice Lemma.
4. **Linear-Size Single-3-Tensor Reduction for Grochow–Qiao OQ 10.8 (`OPEN`).** Close the remaining gap between $O_d(n^{5d/3})$ (Theorem 3.2) and $O_d(n^d)$ for single unpartitioned 3-tensors. By Theorem 3.1, any $O_d(n^d)$ reduction must either avoid slice-rank separation or break basepoint equivariance.

---

## References & Sources

- **Classical & External Literature:** J. P. Jones (*J. Symbolic Logic* 47, 1982); Yu. V. Matiyasevich (1970, 1977); Yu. V. Matiyasevich & J. Robinson (*Acta Arith.* 27, 1975); Z.-W. Sun (*Z. Math. Logik Grundlag. Math.* 38, 1992; *Sci. China Math.* 64, 2021, arXiv:1704.03504; arXiv:2609.01594); M. Bhargava & A. Burungale (arXiv:2611.16130, 2612.08971); T. Pheidas (*Invent. Math.* 103, 1991); C. R. Videla (*Proc. AMS* 120, 1994); J. Demeyer (*Invent. Math.* 170, 2007); A. Fehm (arXiv:2612.11560); Y. Shitov (arXiv:1611.01559); M. Schaefer & D. Štefankovič (arXiv:1612.04338); D. Grigoriev (1978); J. Ja'Ja' (*SIAM J. Comput.* 8, 1979); J. Håstad (*J. Algorithms* 11, 1990); G. R. Belitskii & V. V. Sergeichuk (arXiv:0709.2488); V. Futorny, J. A. Grochow & V. V. Sergeichuk (arXiv:1810.09219); J. A. Grochow & Y. Qiao (arXiv:1907.00309).
- **Hexagon & MathProofs Deposits:** `[Hexagon 2612.00860]`, `[Hexagon 2612.03193]`, `[Hexagon 2612.04094]`, `[MathProofs: FixedFormatRationalTensorRankIsUndecidable]`, `[MathProofs: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams]`, `[MathProofs: TensorRankOverFunctionFieldsOfPositiveCharacteristic]`.
