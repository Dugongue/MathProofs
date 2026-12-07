# P10: Uncomputability of the Smallest Arithmetic Circuit over $\mathbb{Q}$

## Summary of Results

We establish two unconditional theorems and one conditional halting-completeness corollary for **P10** (*"The smallest arithmetic circuit over $\mathbb{Q}$ is uncomputable"*), clarifying the exact computability-theoretic boundary:

1. **Theorem 1 (Unconditional Upper Bound — All Standard Models).** For every standard model of arithmetic circuits over $\mathbb{Q}$ with arbitrary rational constants (total $\{+, \times\}$ gate size $S_{\mathbb{Q}}$, nonscalar multiplicative complexity $L_\times^{\mathbb{Q}}$, multiplicative-and-division complexity $L_{\times,/}^{\mathbb{Q}}$, formula size, depth-3 $\Sigma\Pi\Sigma$ size, ABP width — single-output or multi-output), the minimum-circuit-size decision problem $\mathrm{MinArithCircuit}_{\mathbb{Q}}$ satisfies
   $$\mathrm{MinArithCircuit}_{\mathbb{Q}} \le_m \mathrm{HTP}(\mathbb{Q}),$$
   where $\mathrm{HTP}(\mathbb{Q})$ is Hilbert's Tenth Problem over $\mathbb{Q}$. Consequently, **P10 cannot be proved unconditionally without proving $\mathrm{HTP}(\mathbb{Q})$ is undecidable**. (By contrast, if constants are restricted to $\{0, 1\}$, the problem is trivially decidable by finite enumeration of size-$\le s$ DAGs.)
2. **Theorem 2 (Exact Multiplicative Complexity of Completion Systems — Unconditional, Any Characteristic).** For any $p \times q$ partial matrix $A_0$ over a field $K$ with $b$ blank positions $S = \{(r_j, c_j)\}_{j=1}^b$ (blanks set to $0$ in $A_0$), define the multi-output system of $b + 1$ bilinear forms
   $$F_T = (f_0, f_1, \dots, f_b), \qquad f_0(x, y) = x^T A_0 y, \quad f_j(x, y) = x_{r_j} y_{c_j}.$$
   Then over every field $K$ (for $L_\times^K$) and every infinite field $K$ (for $L_{\times,/}^K$, allowing arbitrary divisions):
   $$L_\times^K(F_T) = L_{\times,/}^K(F_T) = \operatorname{rank}_K(T) = b + \operatorname{mr}_K(A_0),$$
   where $\operatorname{mr}_K(A_0) = \min_{s \in K^b} \operatorname{rank}_K\!\left(A_0 + \sum_{j=1}^b s_j E_j\right)$ is the minimum completion rank.
3. **Theorem 3 (Exact $\mathrm{HTP}(\mathbb{Q})$-Equivalence & Fixed-Dimension One-Parameter Family).**
   - Deciding $L_\times^{\mathbb{Q}}(F) \le r$ (or $L_{\times,/}^{\mathbb{Q}}(F) \le r$) for explicit multi-output quadratic forms $F \in \mathbb{Q}[x, y]^m$ is **computably many-one equivalent to $\mathrm{HTP}(\mathbb{Q})$** (unconditionally, via Theorem 2 + Shitov 2016).
   - Combining Theorem 2 with `TensorHaltingThresholds/Rank.md`, conditional on a Diophantine definition of $\mathbb{Z}$ in $\mathbb{Q}$, there exist **fixed** dimensions $(p, q, b)$, a **fixed** integer threshold $r = b + 2$, and a one-parameter family $F_T(n) = (f_0(n), f_1, \dots, f_b)$ varying in a **single** integer coefficient $n \ge 0$ of $f_0$, such that $L_\times^{\mathbb{Q}}(F_T(n)) = L_{\times,/}^{\mathbb{Q}}(F_T(n)) \in \{r, r+1\}$ for all $n$, and deciding whether $L_\times^{\mathbb{Q}}(F_T(n)) = r$ is **$\Sigma_1^0$-complete** (halting-complete).

---

## 1. Proof of Theorem 1 (Unconditional Upper Bound)

Let $\mathcal{M}$ be any standard arithmetic circuit model over $\mathbb{Q}$ with arbitrary rational scalar constants (e.g., fan-in-2 $\{+, \times\}$ circuits, nonscalar multiplicative circuits, circuits with divisions, formulas, ABPs). Given an explicit polynomial $f \in \mathbb{Q}[x_1,\dots,x_n]$ (or tuple $F = (f_1,\dots,f_m)$) by its nonzero monomials and rational coefficients, and an integer size bound $s \ge 0$:

1. There are only **finitely many** syntactic DAG topologies $G$ of size at most $s$ (specifying gate types, wire connections, input variable leaves, and rational-constant placeholder slots $c_1, \dots, c_k$).
2. For each division-free topology $G$, expanding the formal polynomial computed by $G$ in $\mathbb{Q}[c_1,\dots,c_k][x_1,\dots,x_n]$ produces a polynomial of total $x$-degree at most $2^s$, whose coefficients are explicit integer polynomials $P_{G,\alpha}(c) \in \mathbb{Z}[c_1,\dots,c_k]$. Matching each monomial $x^\alpha$ against the target coefficient $a_\alpha \in \mathbb{Q}$ yields a finite polynomial system
   $$\mathcal{S}_G : \quad P_{G,\alpha}(c) - a_\alpha = 0 \qquad (\forall \alpha \text{ appearing in } G \text{ or } f).$$
   (If division gates are allowed, clear denominators formally as rational functions $N_G(c, x) / D_G(c, x)$: $N_G / D_G = f$ with $D_G \not\equiv 0$ is equivalent to $N_G(c, x) - f(x) D_G(c, x) \equiv 0$ together with $\exists x_0 \in \mathbb{Q}^n,\; y \cdot D_G(c, x_0) = 1$ for a fresh variable $y \in \mathbb{Q}$ and $x_0 \in \mathbb{Q}^n$.)
3. Over $\mathbb{Q}$, a finite system $\mathcal{S}_G = \{q_1(c) = 0, \dots, q_t(c) = 0\}$ is equivalent to the **single** polynomial equation $Q_G(c) := \sum_{i=1}^t q_i(c)^2 = 0$, since a sum of squares in $\mathbb{Q}$ vanishes iff each term vanishes.
4. A finite disjunction $\bigvee_{G} \exists c^{(G)} \in \mathbb{Q}^{k_G},\; Q_G(c^{(G)}) = 0$ over all size-$\le s$ topologies $G$ is equivalent to the single polynomial equation $\prod_G Q_G(c^{(G)}) = 0$ (or with a shared vector $c$ of length $\max_G k_G$, $\prod_G Q_G(c) = 0$).

All steps are computable. Thus $\mathrm{MinArithCircuit}_{\mathbb{Q}} \le_m \mathrm{HTP}(\mathbb{Q})$. $\square$

---

## 2. Proof of Theorem 2 (Exact Multiplicative Complexity of Completion Systems)

Let $K$ be a field, $A_0 \in K^{p \times q}$ a matrix vanishing on the $b$ blank positions $S = \{(r_j, c_j)\}_{j=1}^b$, and $E_j = e_{r_j} e_{c_j}^T$. Define $f_0(x, y) = x^T A_0 y$ and $f_j(x, y) = x_{r_j} y_{c_j}$ ($1 \le j \le b$).

### Upper bound: $L_{\times,/}^K(F_T) \le L_\times^K(F_T) \le b + \operatorname{mr}_K(A_0)$
Choose $s_1, \dots, s_b \in K$ so that $A = A_0 + \sum_{j=1}^b s_j E_j$ has rank $r_0 = \operatorname{mr}_K(A_0)$. Write $A = \sum_{\ell=1}^{r_0} u_\ell v_\ell^T$ with $u_\ell \in K^p$, $v_\ell \in K^q$. Compute the $r_0$ products $(u_\ell^T x)(v_\ell^T y)$ and the $b$ products $f_j = x_{r_j} y_{c_j}$ using $b + r_0$ nonscalar multiplications. Then $f_0 = \sum_{\ell=1}^{r_0} (u_\ell^T x)(v_\ell^T y) - \sum_{j=1}^b s_j f_j$ is a $K$-linear combination of these $b + r_0$ products.

### Lower bound: $L_\times^K(F_T) \ge b + \operatorname{mr}_K(A_0)$ (and $L_{\times,/}^K(F_T) \ge b + \operatorname{mr}_K(A_0)$ for infinite $K$)
Suppose a general arithmetic circuit over $K$ computes $f_0, f_1, \dots, f_b$ using $m$ nonscalar multiplications (and divisions, when $K$ is infinite).

**Step 1 (Degree-2 homogenization, following Strassen 1973).**
If the circuit has division gates, every denominator is a nonzero rational function in $K(x, y)$; since $K$ is infinite, there exists a point $(x_0, y_0) \in K^{p+q}$ at which no denominator vanishes. (If the circuit is division-free, take $(x_0, y_0) = (0, 0)$ over any field $K$.) Shift coordinates by $x = x_0 + u$, $y = y_0 + v$. Every gate $g$ then expands as a formal power series $g = g_0 + g_1 + g_2 + \cdots \in K[[u, v]]$, where $g_d$ is homogeneous of degree $d$ in $z = (u, v)$. Note that for each $k \in \{0, \dots, b\}$, the homogeneous degree-2 part of $f_k(x_0 + u, y_0 + v)$ is **identical** to $f_k(u, v)$.

Track the $K$-linear subspace $W_t \subseteq \mathrm{Sym}^2((K^{p+q})^*)$ spanned by the homogeneous degree-2 parts $g_2$ of all gates computed up to step $t$:
- Inputs $u_i, v_j$ and scalar constants have $g_2 = 0$.
- A linear combination $\alpha g + \beta h$ has $(\alpha g + \beta h)_2 = \alpha g_2 + \beta h_2 \in W_{t-1}$.
- A nonscalar multiplication $g \cdot h$ has
  $$(g \cdot h)_2 = g_0 h_2 + h_0 g_2 + g_1 h_1 \in W_{t-1} + K \cdot (g_1 h_1).$$
- A division $g / h$ (with $h_0 \in K^\times$) has
  $$\frac{g}{h} = \frac{1}{h_0}(g_0 + g_1 + g_2)\left(1 - \frac{h_1}{h_0} - \frac{h_2}{h_0} + \frac{h_1^2}{h_0^2}\right) + O(|z|^3),$$
  so its homogeneous degree-2 part is
  $$\left(\frac{g}{h}\right)_2 = \frac{1}{h_0} g_2 - \frac{g_0}{h_0^2} h_2 + \frac{h_1}{h_0^2}\!\left(\frac{g_0}{h_0} h_1 - g_1\right) \in W_{t-1} + K \cdot \left(h_1 \cdot \left(\frac{g_0}{h_0} h_1 - g_1\right)\right).$$

Thus each of the $m$ nonscalar multiplication or division gates adds **at most one** product of linear forms $P_\ell(z) = L_\ell(z) M_\ell(z)$ to the spanning set. Hence $f_0, f_1, \dots, f_b \in W := \operatorname{span}_K\{P_1, \dots, P_m\}$.

**Step 2 (Quotienting by the blank monomials).**
Let $U = \operatorname{span}_K\{f_1, \dots, f_b\} \subseteq W$. Because $f_1, \dots, f_b$ are distinct monomials $u_{r_j} v_{c_j}$, they are linearly independent, so $\dim U = b$ and $\dim(W / U) = \dim W - b \le m - b$. Since the cosets $\overline{P}_1, \dots, \overline{P}_m$ span $W / U$, there is a subset $I \subseteq \{1, \dots, m\}$ of size $|I| \le m - b$ whose cosets span $W / U$. Because $f_0 \in W$, there exist $\alpha_\ell \in K$ ($\ell \in I$) and $s_1, \dots, s_b \in K$ such that
$$f_0(u, v) + \sum_{j=1}^b s_j f_j(u, v) = \sum_{\ell \in I} \alpha_\ell L_\ell(u, v) M_\ell(u, v).$$

**Step 3 (Polarization / symmetric bilinear rank — works in every characteristic).**
Let $A = A_0 + \sum_{j=1}^b s_j E_j$. For any quadratic form $q(z)$ on $z = (u, v) \in K^{p+q}$, consider its polar bilinear form $B_q(z, z') := q(z + z') - q(z) - q(z')$.
- For $q(u, v) = u^T A v$, we have $B_q((u, v), (u', v')) = u^T A v' + u'^T A v$, whose $(p+q) \times (p+q)$ matrix is
  $$Q_A = \begin{pmatrix} 0 & A \\ A^T & 0 \end{pmatrix}, \qquad \operatorname{rank}_K(Q_A) = 2 \operatorname{rank}_K(A).$$
- For each product of linear forms $P_\ell(z) = (w_\ell^T z)(w'_\ell{}^T z)$, we have
  $$B_{P_\ell}(z, z') = (w_\ell^T z)(w'_\ell{}^T z') + (w'_\ell{}^T z)(w_\ell^T z'),$$
  whose matrix is $w_\ell w'_\ell{}^T + w'_\ell w_\ell^T$, of rank **at most $2$** (over every field $K$, including $\operatorname{char}(K) = 2$).

By linearity of polarization and subadditivity of matrix rank:
$$2 \operatorname{rank}_K(A) = \operatorname{rank}_K(Q_A) \le \sum_{\ell \in I} \operatorname{rank}_K\!\left(\alpha_\ell(w_\ell w'_\ell{}^T + w'_\ell w_\ell^T)\right) \le 2 |I| \le 2(m - b).$$
Dividing by $2$ gives $\operatorname{mr}_K(A_0) \le \operatorname{rank}_K(A) \le m - b$, hence $m \ge b + \operatorname{mr}_K(A_0)$. $\square$

---

## 3. Proof of Theorem 3 and Honest Audit of Remaining Gaps

- **Part 1 ($\mathrm{MultComplexity}_{\mathbb{Q}} \equiv_m \mathrm{HTP}(\mathbb{Q})$):** Upper bound is Theorem 1; lower bound combines Theorem 2 with Shitov (2016, arXiv:1611.01559, Theorem 2 & Theorem 7), which reduces $\mathrm{HTP}(\mathbb{Q})$ to deciding $\operatorname{mr}_{\mathbb{Q}}(A_0) \le 3$ for explicit integer partial matrices $A_0$.
- **Part 2 (Fixed-dimension one-parameter family):** Directly substitute the partial matrix family $A(n)$ from `TensorHaltingThresholds/Rank.md` (which uses `RankTwoAndRingUniversality/RankTwoCompletion.md` and assumes a Diophantine definition of $\mathbb{Z}$ in $\mathbb{Q}$) into Theorem 2. Since $\operatorname{mr}_{\mathbb{Q}}(A(n)) = 2$ iff $n \in H$ and $3$ otherwise, $L_\times^{\mathbb{Q}}(F_T(n)) = L_{\times,/}^{\mathbb{Q}}(F_T(n)) = b + 2$ iff $n \in H$ and $b + 3$ otherwise.

### Remaining Open Gaps for Full P10
1. **$\mathrm{HTP}(\mathbb{Q})$ undecidability:** By Theorem 1, P10 is unconditionally $\le_m \mathrm{HTP}(\mathbb{Q})$, so unconditional uncomputability requires a verified proof that $\mathrm{HTP}(\mathbb{Q})$ is undecidable (the repository notes Glazer's claimed Diophantine definition of $\mathbb{Z}$ in $\mathbb{Q}$ has an incomplete Lean formalization).
2. **Multi-output vs. Single-output & Total Gate Size:** Theorem 3 resolves **multi-output** nonscalar multiplicative complexity $L_\times^{\mathbb{Q}}(F)$ and $L_{\times,/}^{\mathbb{Q}}(F)$. For a **single** polynomial $f(x_1,\dots,x_n)$ (measuring either $L_\times^{\mathbb{Q}}(f)$ or total $\{+,\times\}$ gate count $S_{\mathbb{Q}}(f)$), naive packaging $f = \sum_{k=0}^b z_k f_k(x, y)$ loses exactness because Baur–Strassen introduces a factor-of-3 slack and single-output circuits can share $z_k$-multiplications across variables. Closing the single-output total-gate reduction $\mathrm{HTP}(\mathbb{Q}) \le_m S_{\mathbb{Q}}(\text{single } f)$ remains open.
