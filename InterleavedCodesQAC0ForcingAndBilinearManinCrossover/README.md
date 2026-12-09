# Interleaved Codes, QAC$^0$ Walls, Graph Forcing Parameters, and Finite-Field / $\{0,1\}$-Box Bilinear Manin Systems

> **Status**: Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00865`.

## Overview

We establish a three-part crossover linking recent advances in coding theory, constant-depth quantum circuits, and graph matching complexity to the structure of finite-field and $\{0,1\}$-box bilinear Manin systems:

1. **Interleaved Codes, Expander Extraction, and Bilinear-Syndrome Testing / Fibre Bounds** (`arXiv:2612.13557` + `hexagon:2612.00865`): We represent the $r$-interleaving $C^{(r)} \subseteq \mathbb{F}_q^{r \times n}$ of a linear code $C = \ker(H)$ as a linear-syndrome hull containing the rank-$\le \rho$ finite-field bilinear Manin variety $C^{(r)}_{\le \rho} = \{X Y : X Y H^\top = 0\}$. Combining Athamnah–Harsha–Khanna–Putterman–Shankar–Sudan (`arXiv:2612.13557`) with an unconditional local-projection obstruction, we prove a sharp **syndrome-vs.-rank local-testability dichotomy**: the interleaved syndrome hull $C^{(r)}$ is robustly locally testable with parameters independent of $r$, whereas the bilinear rank-$\le \rho$ subvariety $C^{(r)}_{\le \rho}$ is **zero-error locally indistinguishable** from rank-$(\rho+1)$ codewords (at column-Hamming distance $\ge \delta_0$) under every adaptive tester of query complexity $t \le \rho$. For $p$-tolerant $\ell$-box constrained syndrome fibres, we give an exact bijection with list recovery, yielding (conditionally on `hexagon:2612.00865`) sharp $1/\varepsilon$ fibre-multiplicity coefficients and a strict separation over $\mathbb{F}_4$ with $2$-element boxes ($\ge 1 + \frac{1}{2}\log_4 3$) against uniform unstructured codebooks.
2. **$\mathrm{QAC}^0/\infty$ Walls for $\{0,1\}$-Box Bilinear and Trilinear Manin Evaluations** (`arXiv:2612.13584`): Using Gretta–Joshi's ancilla-compression theorem and $\mathrm{QAC}^0/\infty$ Parity barrier (`arXiv:2612.13584`), we prove via pivot-coordinate Hoeffding concentration that every $\{0,1\}$-box bilinear form $B(x, y) = x^\top M y \bmod 2$ of $\mathbb{F}_2$-rank $r = N^{\Omega(1)}$ (and every trilinear form with high-rank generic slices) has **negligible average-case correlation** with every $O(1)$-depth $\mathrm{QAC}$ circuit of $\mathrm{poly}(N)$ multi-qubit gates, even with unbounded quantum advice. We further derive a no-$\mathrm{QAC}^0$-PRG wall for expanding $\{0,1\}$-box bilinear Manin maps and contrast it with coherent coordinate lookup (which lies in $\mathrm{QAC}^0$).
3. **Unique-Witness Pinning and Single-Fold Projection Hierarchy for Pure Bilinear $\{0,1\}$-Box Systems** (`arXiv:2612.13418`): We prove that for any balanced bipartite graph $G = (U, V; E)$, the pure bilinear $\{0,1\}$-box Manin system $X Y^\top = I_n$ ($X, Y \in \{0,1\}^{n \times n}$, $\mathrm{supp}(X), \mathrm{supp}(Y) \subseteq E$) automatically forces $X = Y = P_M$, giving a parsimonious bijection with the perfect matchings of $G$. Translating Lü–Deng–Wu (`arXiv:2612.13418`) through this bijection yields an exact $\mathrm{P}/\mathrm{UL} \subsetneq \mathrm{NP}\text{-complete} \subsetneq \Sigma_2^p\text{-complete}$ complexity stratification for unique-witness verification, minimum coordinate pinning ($f, \mathrm{af}$), worst-case coordinate pinning ($F, \mathrm{Af}$ at $\Delta \le 3$), and minimum single-fold projection dimension ($\mathrm{sfdim} = \mathrm{gf}$ and $\mathrm{sfdim}_+ = \mathrm{cf}$ at $\Delta \le 5$).

---

## Summary of Results

| Theorem | Statement | Provenance & Conditions |
| :--- | :--- | :--- |
| **Theorem 1.1** | Dimension-free ($r$-independent) robust local testability for interleaved bilinear-syndrome hulls $C^{(r)} = \{W : W H^\top = 0\}$; elementary random-projection distance preservation below $\delta_0/2$ | Unconditional modulo `arXiv:2612.13557` (random-projection lemma unconditional) |
| **Theorem 1.2** | Zero-error local indistinguishability wall: every rank-$(\rho+1)$ matrix $W \in C^{(r)}$ has $\delta_{\mathrm{col}}(W, C^{(r)}_{\le \rho}) \ge \delta_0$, yet every adaptive tester of query complexity $t \le \rho$ with perfect completeness accepts $W$ with probability $1$ | Unconditional |
| **Theorem 1.3** | Exact bijection between $p$-tolerant $\ell$-box linear/bilinear syndrome fibres and list recovery; sharp $1/\varepsilon$ worst-case fibre-multiplicity coefficient and strict $\mathbb{F}_4$ pair-box separation ($\ge 1 + \frac{1}{2}\log_4 3$) over unstructured codebooks | Structural bridge unconditional; sharp coefficient and $\mathbb{F}_4$ separation **Conditional on `hexagon:2612.00865`** |
| **Theorem 2.1** | Average-case $\mathrm{QAC}^0/\infty$ correlation wall: every bilinear form $x^\top M y \bmod 2$ of rank $r = N^{\Omega(1)}$ (and every trilinear form with high-rank generic slices) has negligible correlation with $\mathrm{QAC}^0/\infty$ circuits of $\mathrm{poly}(N)$ multi-qubit gates | Unconditional modulo `arXiv:2612.13584` |
| **Theorem 2.2** | No-$\mathrm{QAC}^0$-PRG wall for $\{0,1\}$-box bilinear Manin maps (any secure bilinear PRG requires $\Omega(\log\log\log N)$ $\mathrm{QAC}$ depth with $\mathrm{poly}(N)$ ancillae) and coherent-lookup vs. bilinear-aggregation separation | Unconditional modulo `arXiv:2612.13584` |
| **Theorem 3.1** | Pure bilinear $\{0,1\}$-box characterization of perfect matchings: $X Y^\top = I_n$ on $\{0,1\}^E \times \{0,1\}^E$ forces $X = Y = P_M$ (parsimonious bijection) | Unconditional |
| **Theorem 3.2** | Exact $\mathrm{P}/\mathrm{UL} \subsetneq \mathrm{NP}\text{-complete} \subsetneq \Sigma_2^p\text{-complete}$ stratification for unique-witness verification, minimum pinning ($\mathrm{pin}_1^{\min}, \mathrm{pin}_0^{\min}$), worst-case pinning ($\mathrm{pin}_1^{\max}, \mathrm{pin}_0^{\max}$ at $\Delta \le 3$), and single-fold projection dimension ($\mathrm{sfdim}, \mathrm{sfdim}_+$ at $\Delta \le 5$) of $\mathcal{B}(G)$ | Unconditional modulo `arXiv:2612.13418` and $\mathrm{NL} = \mathrm{UL}$ |

---

## Part 1: Interleaved Codes, Expander Extraction, and Finite-Field Bilinear Manin Systems

### 1.1 Preliminaries and Bilinear-Syndrome Dictionary

Let $\mathbb{F}_q$ be a finite field and let $C = \ker(H) \subseteq \mathbb{F}_q^n$ be a linear code of dimension $k = \dim_{\mathbb{F}_q}(C)$ and relative minimum Hamming distance $\delta_0 = d(C)/n > 0$, where $H \in \mathbb{F}_q^{(n-k) \times n}$ is a full-rank parity-check matrix.

For an integer $r \ge 1$, the **$r$-interleaving** of $C$ is the $\mathbb{F}_q$-linear subspace
$$C^{(r)} := \big\{ W \in \mathbb{F}_q^{r \times n} : W H^\top = 0 \big\} \subseteq (\mathbb{F}_q^r)^n,$$
viewed as length-$n$ words over the column alphabet $\Sigma_r = \mathbb{F}_q^r$. The **column-Hamming distance** between $W, W' \in \mathbb{F}_q^{r \times n}$ is
$$\delta_{\mathrm{col}}(W, W') := \frac{1}{n} \big|\{ j \in [n] : W_{\cdot, j} \neq W'_{\cdot, j} \}\big|,$$
and $\delta_{\mathrm{col}}(W, \mathcal{A}) := \min_{W' \in \mathcal{A}} \delta_{\mathrm{col}}(W, W')$ for any subset $\mathcal{A} \subseteq \mathbb{F}_q^{r \times n}$.

For any rank bound $1 \le \rho \le \min(r, k)$, the **rank-$\le \rho$ interleaved bilinear Manin system** associated with $H$ is the solution variety of the bilinear equation $X Y H^\top = 0$:
$$C^{(r)}_{\le \rho} := \big\{ X Y \in \mathbb{F}_q^{r \times n} : X \in \mathbb{F}_q^{r \times \rho},\ Y \in \mathbb{F}_q^{\rho \times n},\ (X Y) H^\top = 0 \big\} = \{ W \in C^{(r)} : \mathrm{rank}_{\mathbb{F}_q}(W) \le \rho \}.$$
Thus $C^{(r)}$ is the linear-syndrome hull of the finite-field bilinear Manin system $B_H(X, Y) := X Y H^\top = 0$, while $C^{(r)}_{\le \rho}$ is its image in $\mathbb{F}_q^{r \times n}$.

Recall from Athamnah–Harsha–Khanna–Putterman–Shankar–Sudan (`arXiv:2612.13557`) that a code $C \subseteq \Sigma^n$ specified by a family of local views $\mathcal{V}$ (subsets $v \subseteq [n]$ with local codes $C_v \subseteq \Sigma^v$) is **robustly locally testable** if every codeword $c \in C$ satisfies $c|_v \in C_v$ for all $v \in \mathcal{V}$, and for every word $w \in \Sigma^n$, the average local distance $\mathbb{E}_{v \in \mathcal{V}}[\delta(w|_v, C_v)]$ approximates $\delta(w, C)$ up to a constant factor and small additive error. The main theorem of `arXiv:2612.13557` proves via an **expander extraction theorem** and **oblivious soundness** that if $C$ is a robustly locally testable code of high distance whose testing graph is sufficiently expanding, then for every $r \ge 1$, the $r$-interleaving $C^{(r)}$ is robustly locally testable with quantitative robustness parameters **independent of $r$**.

---

### 1.2 Dimension-Free Local Testing of the Syndrome Hull vs. Random Projection

**Theorem 1.1 (Dimension-Free Robust Local Testing for Interleaved Bilinear-Syndrome Hulls).**
*Let $C = \ker(H) \subseteq \mathbb{F}_q^n$ be a linear code of high relative distance $\delta_0 = \Omega(1)$ that is robustly locally testable with respect to a local-view family $\mathcal{V}$ whose testing graph is sufficiently expanding in the sense of `arXiv:2612.13557`. Then:*

1. *(Dimension-free soundness across the entire distance regime, modulo `arXiv:2612.13557`)* For every $r \ge 1$ and every $W \in \mathbb{F}_q^{r \times n}$ (in particular, every candidate product $W = X Y$ of a bilinear Manin system), the local view tester checking $(W|_v) \in C_v^{(r)}$ satisfies
   $$\mathbb{E}_{v \in \mathcal{V}}\big[\delta_{\mathrm{col}}(W|_v, C_v^{(r)})\big] \ge \alpha \, \delta_{\mathrm{col}}(W, C^{(r)}) - \varepsilon,$$
   where the robustness parameters $\alpha > 0$ and $\varepsilon \ge 0$ depend only on $C$ and $\mathcal{V}$ and are **completely independent of $r$** (and of the factor rank $\rho$).
2. *(Unconditional unique-decoding random-projection lemma)* Independently of `arXiv:2612.13557` and for **any** linear code $C \subseteq \mathbb{F}_q^n$ of relative distance $\delta_0$, if $W \in \mathbb{F}_q^{r \times n}$ satisfies $\delta_{\mathrm{col}}(W, C^{(r)}) < \delta_0 / 2$, then for a uniformly random row-combination vector $\mathbf{u} \sim \mathrm{Unif}(\mathbb{F}_q^r)$,
   $$\mathbb{E}_{\mathbf{u} \in \mathbb{F}_q^r}\big[\delta(\mathbf{u}^\top W, C)\big] = \left(1 - \frac{1}{q}\right) \delta_{\mathrm{col}}(W, C^{(r)}) \qquad \text{and} \qquad \Pr_{\mathbf{u} \in \mathbb{F}_q^r}\!\Big[\delta(\mathbf{u}^\top W, C) = \delta_{\mathrm{col}}(W, C^{(r)})\Big] \ge 1 - \frac{\delta_{\mathrm{col}}(W, C^{(r)}) n}{q}.$$

*Proof.*
Part 1 is an immediate specialization of the main interleaving theorem of `arXiv:2612.13557` to the linear code $C = \ker(H)$ over $\Sigma = \mathbb{F}_q$: a matrix $W \in \mathbb{F}_q^{r \times n}$ lies in $C^{(r)}$ if and only if each of its $r$ rows lies in $C$, which is equivalent to $W H^\top = 0$, and the bundled symbol alphabet is $\Sigma^r = \mathbb{F}_q^r$ with column-Hamming metric $\delta_{\mathrm{col}}$.

For Part 2, let $W^* \in C^{(r)}$ attain $\delta_{\mathrm{col}}(W, W^*) = \delta_{\mathrm{col}}(W, C^{(r)}) < \delta_0 / 2$, and set $E := W - W^*$. Let $S := \{ j \in [n] : E_{\cdot, j} \neq 0 \}$ be the set of nonzero columns of $E$, so $|S| = \delta_{\mathrm{col}}(W, C^{(r)}) n < (\delta_0 / 2) n$. For every $\mathbf{u} \in \mathbb{F}_q^r$, we have
$$\mathbf{u}^\top W = \mathbf{u}^\top W^* + \mathbf{u}^\top E,$$
where $\mathbf{u}^\top W^* \in C$ (by linearity of $C$) and $\mathrm{supp}(\mathbf{u}^\top E) \subseteq S$, so $|\mathrm{supp}(\mathbf{u}^\top E)| \le |S| < d(C)/2$. Because the Hamming ball of radius $< d(C)/2$ around $\mathbf{u}^\top W$ contains at most one codeword of $C$, $\mathbf{u}^\top W^*$ is **necessarily** the unique nearest codeword to $\mathbf{u}^\top W$ in $C$. Hence, for every $\mathbf{u} \in \mathbb{F}_q^r$,
$$\delta(\mathbf{u}^\top W, C) = \frac{1}{n} \big|\mathrm{supp}(\mathbf{u}^\top E)\big| = \frac{1}{n} \sum_{j \in S} \mathbf{1}[\mathbf{u}^\top E_{\cdot, j} \neq 0].$$
For each $j \in S$, the vector $E_{\cdot, j} \in \mathbb{F}_q^r$ is nonzero, so the hyperplane $\{ \mathbf{u} \in \mathbb{F}_q^r : \mathbf{u}^\top E_{\cdot, j} = 0 \}$ has cardinality $q^{r-1}$, giving $\Pr_{\mathbf{u}}[\mathbf{u}^\top E_{\cdot, j} \neq 0] = 1 - 1/q$. Taking expectations yields $\mathbb{E}_{\mathbf{u}}[\delta(\mathbf{u}^\top W, C)] = (1 - 1/q)|S|/n = (1 - 1/q)\delta_{\mathrm{col}}(W, C^{(r)})$, and taking a union bound over $j \in S$ gives $\Pr_{\mathbf{u}}[\exists j \in S : \mathbf{u}^\top E_{\cdot, j} = 0] \le |S|/q = \delta_{\mathrm{col}}(W, C^{(r)}) n / q$. $\square$

*Remark (Why expander extraction is essential).* Part 2 fails beyond the unique-decoding radius $\delta_0/2$, where $\mathbf{u}^\top W^*$ need not be the nearest codeword to $\mathbf{u}^\top W$ and random linear combinations can collapse closer to other codewords; moreover, the exact-equality bound requires $q > n$. Part 1 (`arXiv:2612.13557`) bypasses both obstructions, yielding $r$-independent robustness over small fields (including $\mathbb{F}_2$) across the entire distance range.

---

### 1.3 Zero-Error Local Indistinguishability Wall for Bilinear Rank Constraints

Theorem 1.1 shows that the *linear-syndrome* constraint $W H^\top = 0$ is robustly locally testable with $O(1)$ view size and $r$-independent soundness. We now prove unconditionally that testing the *bilinear rank constraint* $W \in C^{(r)}_{\le \rho}$ hits an exact information-theoretic wall at query complexity $\rho$.

**Theorem 1.2 (Zero-Error Local Indistinguishability Wall for Rank-Bounded Interleaved Bilinear Systems — Unconditional).**
*Let $C \subseteq \mathbb{F}_q^n$ be any linear code of dimension $k$ and relative minimum distance $\delta_0 > 0$. Fix integers $1 \le \rho < \min(r, k)$, and let $W \in C^{(r)}$ be any interleaved codeword of rank $\mathrm{rank}_{\mathbb{F}_q}(W) = \rho + 1$. Then:*
1. *(Macroscopic column-Hamming distance)* $\delta_{\mathrm{col}}(W, C^{(r)}_{\le \rho}) \ge \delta_0$.
2. *(Exact local indistinguishability)* For every subset $v \subseteq [n]$ of at most $\rho$ columns, there exists $W^{(v)} \in C^{(r)}_{\le \rho}$ such that $W^{(v)}|_v = W|_v$.
3. *(Adaptive query barrier)* Every randomized adaptive column-query tester $T$ for $C^{(r)}_{\le \rho}$ with perfect completeness (accepting all $W' \in C^{(r)}_{\le \rho}$ with probability $1$) and query complexity $t \le \rho$ accepts $W$ with probability $1$, and hence has **zero soundness** at distance $\delta_0$.

*Proof.*
*(1)* Let $W' \in C^{(r)}_{\le \rho}$ be arbitrary. Since $\mathrm{rank}_{\mathbb{F}_q}(W') \le \rho < \rho + 1 = \mathrm{rank}_{\mathbb{F}_q}(W)$, we have $W - W' \neq 0$. Because $C^{(r)}$ is an $\mathbb{F}_q$-linear subspace, $W - W' \in C^{(r)} \setminus \{0\}$, so at least one row $c$ of $W - W'$ is a nonzero codeword of $C$. Thus $c$ has Hamming weight at least $\delta_0 n$. Every coordinate $j \in [n]$ with $c_j \neq 0$ corresponds to a nonzero column $(W - W')_{\cdot, j} \neq 0$, whence $\delta_{\mathrm{col}}(W, W') \ge \delta_0$. Taking the minimum over $W' \in C^{(r)}_{\le \rho}$ gives $\delta_{\mathrm{col}}(W, C^{(r)}_{\le \rho}) \ge \delta_0$.

*(2)* Fix any subset $v \subseteq [n]$ with $|v| \le \rho$. Let $U := \mathrm{colspan}_{\mathbb{F}_q}(W|_v) \subseteq \mathbb{F}_q^r$. Clearly $\dim_{\mathbb{F}_q}(U) \le |v| \le \rho$. Choose any linear projection $P : \mathbb{F}_q^r \to \mathbb{F}_q^r$ with $\mathrm{im}(P) = U$ and $P|_U = \mathrm{id}_U$, and define
$$W^{(v)} := P W \in \mathbb{F}_q^{r \times n}.$$
We verify all three required properties:
- Every row of $W^{(v)}$ is an $\mathbb{F}_q$-linear combination of the rows of $W \in C^{(r)}$. Since $C$ is a linear code, every row of $W^{(v)}$ belongs to $C$, so $W^{(v)} \in C^{(r)}$.
- Every column of $W^{(v)}$ lies in $\mathrm{im}(P) = U$, so $\mathrm{rank}_{\mathbb{F}_q}(W^{(v)}) \le \dim_{\mathbb{F}_q}(U) \le \rho$. Hence $W^{(v)} \in C^{(r)}_{\le \rho}$.
- For every $j \in v$, the column $W_{\cdot, j}$ lies in $U = \mathrm{colspan}_{\mathbb{F}_q}(W|_v)$, so $W^{(v)}_{\cdot, j} = P(W_{\cdot, j}) = W_{\cdot, j}$. Thus $W^{(v)}|_v = W|_v$.

*(3)* By Yao's principle / conditioning on the random tape of $T$, it suffices to consider any deterministic adaptive decision tree $D$ of depth at most $\rho$ that accepts every $W' \in C^{(r)}_{\le \rho}$. Execute $D$ on input $W$, and let $v \subseteq [n]$ ($|v| \le \rho$) be the set of columns queried along the resulting root-to-leaf path. By Part (2), there exists $W^{(v)} \in C^{(r)}_{\le \rho}$ such that $W^{(v)}|_v = W|_v$. Because $D$ is deterministic and receives identical column vectors at every queried index in $v$ on inputs $W$ and $W^{(v)}$, it follows the exact same root-to-leaf path on both inputs. Since $D$ accepts $W^{(v)} \in C^{(r)}_{\le \rho}$, $D$ must accept $W$. Averaging over the random coins of $T$, $T$ accepts $W$ with probability $1$. $\square$

---

### 1.4 Box-Constrained Bilinear Syndrome Fibres and Sharp List-Recovery Multiplicity

Consider now a finite-field linear or rank-$1$ bilinear Manin system with **bounded coordinate boxes** and error tolerance: given a parity-check matrix $H \in \mathbb{F}_q^{(n-k) \times n}$ of $C = \ker(H)$, input coordinate boxes $S_1, \dots, S_n \subseteq \mathbb{F}_q$ with $|S_j| = \ell$, and an error tolerance $p \in (0, 1 - \ell/q)$, define the **$p$-tolerant $\ell$-box syndrome fibre**
$$\mathcal{F}_p(H; S_1, \dots, S_n) := \big\{ x \in \mathbb{F}_q^n : H x = 0,\ \big|\{ j \in [n] : x_j \notin S_j \}\big| \le p n \big\}.$$
Likewise, for a normalized rank-$1$ bilinear system $X Y H^\top = 0$ with $X = \mathbf{a} \in \mathbb{F}_q^r \setminus \{0\}$ fixed and column-wise boxes $T_1, \dots, T_n \subseteq \mathbb{F}_q^r$ satisfying $|\{c \in \mathbb{F}_q : c \mathbf{a} \in T_j\}| \le \ell$, the $Y$-fibre $\{ \mathbf{b} \in \mathbb{F}_q^n : (\mathbf{a} \mathbf{b}^\top) H^\top = 0,\ |\{j : b_j \mathbf{a} \notin T_j\}| \le p n \}$ is identically $\mathcal{F}_p(H; S_1(\mathbf{a}), \dots, S_n(\mathbf{a}))$ where $S_j(\mathbf{a}) := \{c \in \mathbb{F}_q : c \mathbf{a} \in T_j\}$.

Let $L_{\max}(H; \ell, p) := \max_{|S_1|=\dots=|S_n|=\ell} |\mathcal{F}_p(H; S_1, \dots, S_n)|$ denote the worst-case $p$-tolerant $\ell$-box fibre size of $H$.

**Theorem 1.3 (Box-Constrained Bilinear Syndrome Fibres via List Recovery — Structural Bridge Unconditional; Sharp Bounds Conditional on `hexagon:2612.00865`).**
1. *(Unconditional structural bridge)* For every parity-check matrix $H \in \mathbb{F}_q^{(n-k) \times n}$ of $C = \ker(H)$, $L_{\max}(H; \ell, p)$ equals the maximum output list size of $C$ under $(p, \ell)$-list recovery. For any $r$-interleaved system $W H^\top = 0$ ($W \in \mathbb{F}_q^{r \times n}$) whose $i$-th row is constrained to a $p$-tolerant $\ell$-box $(S_1^{(i)}, \dots, S_n^{(i)})$, the total solution fibre cardinality is bounded by $L_{\max}(H; \ell, p)^r$ (with equality when each row achieves the worst-case box tuple).
2. *(Conditional on `hexagon:2612.00865`)* Fix $q$, $\ell$, and $p \in (0, 1 - \ell/q)$, and let $H \in \mathbb{F}_q^{(n-k) \times n}$ be the parity-check matrix of a uniformly random linear code $C \subseteq \mathbb{F}_q^n$ at rate $R = R_{\mathrm{cap}}(q, \ell, p) - \varepsilon$ (in the asymptotic regime $n \to \infty$ at each fixed gap $\varepsilon > 0$, followed by $\varepsilon \to 0$). Then the sharp coefficient $\kappa^*(q, \ell, p)$ of the reciprocal gap $1/\varepsilon$ in the worst-case $p$-tolerant $\ell$-box fibre size of $H$ is given by the finite-dimensional entropy optimization of `hexagon:2612.00865` (whose dimension is independent of $\varepsilon$).
3. *(Conditional on `hexagon:2612.00865`: strict $\mathbb{F}_4$ pair-box separation)* Over $\mathbb{F}_4$ with $2$-element coordinate boxes ($\ell = 2$, capturing in particular $\{0,1\}$-box embeddings in $\mathbb{F}_4^n$), throughout the interior radius range $p \in (0, 1/2)$, the sharp $1/\varepsilon$-coefficient satisfies the strict lower bound
   $$\kappa^*(4, 2, p) \ge 1 + \frac{1}{2}\log_4 3,$$
   strictly exceeding both the previously conjectured coefficient and the uniform fixed-size codebook coefficient throughout $p \in (0, 1/2)$. In particular, **linear-algebraic Manin syndrome fibres strictly amplify worst-case $2$-box solution multiplicity** relative to unstructured random codebooks of the same rate over $\mathbb{F}_4$.

*Proof.*
Part 1 follows directly from the definitions: $x \in \mathcal{F}_p(H; S_1, \dots, S_n)$ if and only if $x \in \ker(H) = C$ and $x$ agrees with $S_j$ outside at most $p n$ coordinates, which is the exact definition of $(p, \ell)$-list recovery. For the $r$-interleaved system $W H^\top = 0$, the constraint decomposes row-by-row as $W_{i, \cdot} \in \mathcal{F}_p(H; S^{(i)})$ for $i = 1, \dots, r$, so the solution fibre is the Cartesian product $\prod_{i=1}^r \mathcal{F}_p(H; S^{(i)})$, of cardinality $\prod_{i=1}^r |\mathcal{F}_p(H; S^{(i)})| \le L_{\max}(H; \ell, p)^r$.

Parts 2 and 3 follow immediately by transporting the main theorem and the explicit $(q, \ell) = (4, 2)$ witness bound of `hexagon:2612.00865` through the exact bijection of Part 1. $\square$

---

## Part 2: Power and Limitations of $\mathrm{QAC}^0$ vs. $\{0,1\}$-Box Bilinear Manin Evaluations

### 2.1 Average-Case $\mathrm{QAC}^0/\infty$ Rank Wall for $\{0,1\}$-Box Bilinear and Trilinear Forms

Recall from Gretta–Joshi (`arXiv:2612.13584`) that:
- *(Result 1, Ancilla Compression & $\mathrm{QAC}^0/\infty$ Parity Barrier)* Any $O(1)$-depth $\mathrm{QAC}$ circuit can be compressed so that its ancilla count is polynomial in its size (number of multi-qubit gates) while exactly preserving the induced channel on designated target registers. Consequently, even with arbitrarily large quantum advice ($\mathrm{QAC}^0/\infty$), no $O(1)$-depth $\mathrm{QAC}$ circuit with $\mathrm{poly}(m)$ multi-qubit gates can achieve non-negligible correlation with $\mathrm{Parity}_m$ on uniform inputs in $\{0,1\}^m$.
- *(Result 2, Strong Pseudo-Randomness $\iff$ Fanout/Parity)* Classical PRGs and strong pseudo-random unitaries (PRUs) are equivalent to Fanout/Parity and hence unachievable in $\mathrm{QAC}^0$ (requiring $\Omega(\log\log\log N)$ depth in $\mathrm{QAC}$ with $\mathrm{poly}(N)$ ancillae).
- *(Result 3, Coherent Indexing)* For any fixed index state (not necessarily classical), coherent indexing on every data input can be implemented cleanly in $\mathrm{QAC}^0$.

We now prove a sharp **average-case rank wall** for $\{0,1\}$-box bilinear and trilinear Manin evaluations over $\mathbb{F}_2$.

**Theorem 2.1 (Average-Case $\mathrm{QAC}^0/\infty$ Rank Wall for $\{0,1\}$-Box Bilinear and Trilinear Manin Forms — Unconditional modulo `arXiv:2612.13584`).**
1. *(Bilinear forms)* Let $M \in \mathbb{F}_2^{N \times N}$ be any binary matrix of $\mathbb{F}_2$-rank $r = \mathrm{rank}_{\mathbb{F}_2}(M) = N^{\Omega(1)}$, and consider the $\{0,1\}$-box bilinear Manin form
   $$B_M(x, y) := x^\top M y \bmod 2 \qquad (x, y \in \{0,1\}^N).$$
   Then every $O(1)$-depth $\mathrm{QAC}$ circuit with $\mathrm{poly}(N)$ multi-qubit gates — **even with arbitrarily large quantum advice** ($\mathrm{QAC}^0/\infty$) — has **negligible correlation** with $B_M(x, y)$ over uniform $(x, y) \in \{0,1\}^N \times \{0,1\}^N$:
   $$\left|\Pr_{x, y \sim \mathrm{Unif}(\{0,1\}^N)}\big[\mathcal{C}(x, y) = B_M(x, y)\big] - \frac{1}{2}\right| = N^{-\omega(1)}.$$
   In particular, this holds for the inner product $\mathrm{IP}_N(x, y) = \sum_{i=1}^N x_i y_i \bmod 2$ ($M = I_N$, $r = N$).
2. *(Trilinear / degree-$3$ Manin forms)* Let $T(x, y, z) = \sum_{i,j,k=1}^N T_{ijk} x_i y_j z_k \bmod 2$ be a $\{0,1\}$-box trilinear form, and for each $z \in \{0,1\}^N$ let $M(z) \in \mathbb{F}_2^{N \times N}$ be the slice matrix $M(z)_{ij} := \sum_{k=1}^N T_{ijk} z_k \bmod 2$. If there exists $r = N^{\Omega(1)}$ such that $\Pr_{z \sim \mathrm{Unif}(\{0,1\}^N)}[\mathrm{rank}_{\mathbb{F}_2}(M(z)) \ge r] \ge 1 - N^{-\omega(1)}$, then every $\mathrm{QAC}^0/\infty$ circuit with $\mathrm{poly}(N)$ multi-qubit gates has negligible correlation with $T(x, y, z)$ over uniform $(x, y, z) \in \{0,1\}^{3N}$.

*Proof.*
*(1)* Let $V := \mathrm{im}(M) = \{ M y : y \in \mathbb{F}_2^N \} \subseteq \mathbb{F}_2^N$, so $\dim_{\mathbb{F}_2}(V) = r$. Choose a set $P \subseteq [N]$ of $r$ pivot coordinates for $V$ (i.e., the coordinate projection $\pi_P : V \to \mathbb{F}_2^r$ is a linear **bijection**).

When $y \sim \mathrm{Unif}(\mathbb{F}_2^N)$, the vector $v := M y$ is uniformly distributed over $V$, and therefore $\pi_P(v)$ is uniformly distributed over $\mathbb{F}_2^r$. Moreover, projecting onto $P$ cannot increase Hamming weight: $w(v) \ge w(\pi_P(v))$ for every $v \in V$. Applying Hoeffding's inequality to the sum of $r$ independent $\mathrm{Bernoulli}(1/2)$ coordinates of $\pi_P(v)$ gives
$$\Pr_{y \sim \mathrm{Unif}(\mathbb{F}_2^N)}\!\Big[ w(M y) \le \frac{r}{4} \Big] \le \Pr_{u \sim \mathrm{Unif}(\mathbb{F}_2^r)}\!\Big[ w(u) \le \frac{r}{4} \Big] \le \exp\!\left( -2 \cdot \frac{(r/4)^2}{r} \right) = e^{-r/8}.$$

Now suppose for contradiction that some $\mathrm{QAC}^0/\infty$ circuit $\mathcal{C}$ with $\mathrm{poly}(N)$ multi-qubit gates achieves non-negligible correlation $\gamma \ge N^{-c}$ (for a constant $c > 0$) with $B_M(x, y)$ over uniform $(x, y) \in \{0,1\}^{2N}$. Without loss of generality (negating the output bit via a single-qubit $X$ gate if needed), assume
$$\mathbb{E}_{y}\big[\gamma_y\big] = \gamma \ge N^{-c}, \qquad \text{where } \gamma_y := \Pr_{x \sim \mathrm{Unif}(\{0,1\}^N)}\big[\mathcal{C}(x, y) = (M y)^\top x\big] - \frac{1}{2} \in \left[-\frac{1}{2}, \frac{1}{2}\right].$$
Let $G := \{ y \in \{0,1\}^N : w(M y) > r/4 \}$. Since $\Pr_y[y \notin G] \le e^{-r/8}$ and $\gamma_y \le 1/2$, we have
$$\mathbb{E}_{y \in G}[\gamma_y] \ge \frac{\gamma - \frac{1}{2} e^{-r/8}}{\Pr[G]} \ge \gamma - \frac{1}{2} e^{-r/8}.$$
Because $r = N^{\Omega(1)}$, we have $\frac{1}{2} e^{-r/8} \le \gamma / 2$ for all sufficiently large $N$, so there exists a **fixed** vector $y^* \in G$ such that
$$m := w(M y^*) > \frac{r}{4} = N^{\Omega(1)} \qquad \text{and} \qquad \gamma_{y^*} \ge \frac{\gamma}{2} \ge \frac{1}{2} N^{-c}.$$
Let $I := \mathrm{supp}(M y^*) \subseteq [N]$ (so $|I| = m$) and $J := [N] \setminus I$. Then $B_M(x, y^*) = \bigoplus_{i \in I} x_i = \mathrm{Parity}_m(x|_I)$, independent of $x|_J$. Averaging $\gamma_{y^*}$ over $x|_J \sim \mathrm{Unif}(\{0,1\}^{N-m})$, there exists a fixed assignment $x_J^* \in \{0,1\}^{N-m}$ such that
$$\Pr_{x_I \sim \mathrm{Unif}(\{0,1\}^m)}\big[\mathcal{C}(x_I, x_J^*, y^*) = \mathrm{Parity}_m(x_I)\big] - \frac{1}{2} \ge \frac{\gamma}{2} \ge \frac{1}{2} N^{-c}.$$
Hardwiring the classical strings $x_J^*$ and $y^*$ into the input registers of $\mathcal{C}$ uses only single-qubit $X$ gates (adding $0$ multi-qubit gates and at most $1$ layer of single-qubit gates, which can be absorbed into depth $O(1)$). Since $m = N^{\Omega(1)}$, the resulting $\mathrm{QAC}^0/\infty$ circuit has $\mathrm{poly}(N) = \mathrm{poly}(m)$ multi-qubit gates and achieves non-negligible correlation $\ge \frac{1}{2} N^{-c} = m^{-O(1)}$ with $\mathrm{Parity}_m$ on uniform inputs in $\{0,1\}^m$, contradicting Result 1 of `arXiv:2612.13584`.

*(2)* Suppose $\mathcal{C}$ is a $\mathrm{QAC}^0/\infty$ circuit with $\mathrm{poly}(N)$ multi-qubit gates achieving correlation $\gamma \ge N^{-c}$ with $T(x, y, z)$. Let $H := \{ z \in \{0,1\}^N : \mathrm{rank}_{\mathbb{F}_2}(M(z)) \ge r \}$. By hypothesis $\Pr_z[z \notin H] = N^{-\omega(1)} \le \gamma / 2$ for large $N$, so there exists a fixed $z^* \in H$ on which the hardwired circuit $\mathcal{C}(\cdot, \cdot, z^*)$ achieves correlation $\ge \gamma / 2$ with the bilinear form $B_{M(z^*)}(x, y)$ of rank $\ge r = N^{\Omega(1)}$. This contradicts Part (1). $\square$

---

### 2.2 No-$\mathrm{QAC}^0$-PRG Wall for Bilinear Manin Maps and Coherent-Lookup Separation

**Theorem 2.2 (Pseudo-Randomness Wall and Coherent-Lookup Separation for $\{0,1\}$-Box Bilinear Manin Systems — Unconditional modulo `arXiv:2612.13584`).**
1. *(No $\mathrm{QAC}^0$ bilinear PRG)* Let $f_B : \{0,1\}^N \to \{0,1\}^{N+1}$ be any length-expanding $\{0,1\}$-box bilinear Manin map (for instance, a binary-knapsack or planted bilinear system over $\mathbb{F}_2$). If $f_B$ is computable in $\mathrm{QAC}^0$, then $f_B$ is **not** a secure classical pseudorandom generator (and its reversible unitary implementation is not a strong PRU). Equivalently, every secure $\{0,1\}$-box bilinear PRG family requires $\Omega(\log\log\log N)$ $\mathrm{QAC}$-depth with $\mathrm{poly}(N)$ ancillae.
2. *(Local witness access vs. global bilinear aggregation)* Within $\mathrm{QAC}^0$, there is a sharp structural separation between:
   - **Coherent coordinate lookup** in a $\{0,1\}$-box witness $D \in \{0,1\}^N$ at any fixed index state $|\psi\rangle$ (cleanly in $\mathrm{QAC}^0$ by Result 3 of `arXiv:2612.13584`), and
   - **Global high-rank bilinear aggregation** $B_M(x, y) = x^\top M y \bmod 2$ with $\mathrm{rank}_{\mathbb{F}_2}(M) = N^{\Omega(1)}$ (outside $\mathrm{QAC}^0/\infty$ even for non-negligible average-case correlation, by Theorem 2.1).

*Proof.*
Part 1 follows directly from Result 2 of `arXiv:2612.13584` (which establishes that classical PRGs and strong PRUs are equivalent to Fanout/Parity and therefore impossible in $\mathrm{QAC}^0$, inheriting the $\Omega(\log\log\log N)$ $\mathrm{QAC}$-depth lower bound with $\mathrm{poly}(N)$ ancillae). Part 2 combines Result 3 of `arXiv:2612.13584` with Theorem 2.1. $\square$

---

## Part 3: Graph Forcing Parameters and Unique-Witness Pinning in Pure Bilinear $\{0,1\}$-Box Manin Systems

### 3.1 Pure Bilinear $\{0,1\}$-Box Characterization of Perfect Matchings

Let $G = (U, V; E)$ be a balanced bipartite graph with $|U| = |V| = n$ and biadjacency matrix $A_G \in \{0,1\}^{n \times n}$. Consider the **pure bilinear $\{0,1\}$-box Manin system** $\mathcal{B}(G)$ in matrix variables $X, Y \in \{0,1\}^{n \times n}$ supported on $E$ (i.e., $X_{ij} = Y_{ij} = 0$ whenever $(u_i, v_j) \notin E$):
$$\mathcal{B}(G): \qquad X Y^\top = I_n, \qquad X, Y \in \{0,1\}^{n \times n}, \qquad \mathrm{supp}(X), \mathrm{supp}(Y) \subseteq E.$$
Remarkably, this pure bilinear equation **automatically forces $X = Y$** without any auxiliary linear constraints, and its solution set is in parsimonious bijection with the perfect matchings of $G$.

**Theorem 3.1 (Pure Bilinear $\{0,1\}$-Box Characterization of Perfect Matchings — Unconditional).**
*For every balanced bipartite graph $G = (U, V; E)$ on $n + n$ vertices, a pair $(X, Y) \in \{0,1\}^{n \times n} \times \{0,1\}^{n \times n}$ with $\mathrm{supp}(X), \mathrm{supp}(Y) \subseteq E$ satisfies $X Y^\top = I_n$ if and only if $X = Y = P_M$ is the permutation matrix of a perfect matching $M$ of $G$. In particular, $|\mathrm{Sol}(\mathcal{B}(G))| = \mathrm{perm}(A_G)$.*

*Proof.*
($\Leftarrow$) If $M$ is a perfect matching of $G$ and $X = Y = P_M$, then $\mathrm{supp}(P_M) = M \subseteq E$ and $P_M P_M^\top = I_n$.

($\Rightarrow$) Suppose $X, Y \in \{0,1\}^{n \times n}$ satisfy $\mathrm{supp}(X), \mathrm{supp}(Y) \subseteq E$ and $X Y^\top = I_n$.
1. For each $i \in [n]$, the diagonal equation $\sum_{j=1}^n X_{ij} Y_{ij} = (X Y^\top)_{ii} = 1$ with entries in $\{0,1\}$ implies that there is a **unique** index $j_i \in [n]$ such that $X_{i, j_i} = Y_{i, j_i} = 1$.
2. For every pair of distinct indices $i \neq i'$ in $[n]$, the off-diagonal equation $\sum_{j=1}^n X_{ij} Y_{i'j} = (X Y^\top)_{i i'} = 0$ with nonnegative terms implies
   $$X_{i, j_{i'}} = X_{i, j_{i'}} Y_{i', j_{i'}} = 0 \qquad \text{and} \qquad Y_{i', j_i} = X_{i, j_i} Y_{i', j_i} = 0.$$
3. If $j_i = j_{i'}$ for some $i \neq i'$, then $1 = X_{i, j_i} = X_{i, j_{i'}} = 0$, a contradiction. Therefore $i \mapsto j_i$ is a bijection $[n] \to [n]$.
4. Consequently, for every $i \in [n]$ and every $k \in [n] \setminus \{j_i\}$, we may write $k = j_{i'}$ for a unique $i' \neq i$, and Step 2 yields $X_{i, k} = X_{i, j_{i'}} = 0$ and $Y_{i, k} = Y_{i, j_{i'}} = 0$.

Thus $X = Y = P_M$, where $M := \{ (u_i, v_{j_i}) : i \in [n] \} \subseteq E$ is a perfect matching of $G$. $\square$

---

### 3.2 Coordinate-Pinning and Single-Fold Projection Dictionary

For a connected matchable bipartite graph $G = (U, V; E)$, write $\mathcal{F}(G) := \{ X \in \{0,1\}^E : (X, X) \in \mathrm{Sol}(\mathcal{B}(G)) \}$ for the solution fibre of $\mathcal{B}(G)$ (identified with the set of perfect matchings of $G$ by Theorem 3.1). For any subsets $S, T \subseteq E$, denote the coordinate-pinned fibre by
$$\mathcal{F}_G(S \mapsto 1,\ T \mapsto 0) := \big\{ X \in \mathcal{F}(G) : X_e = 1\ \forall e \in S,\ X_e = 0\ \forall e \in T \big\}.$$
We define six intrinsic **unique-witness pinning** and **single-fold projection** parameters of the bilinear Manin system $\mathcal{B}(G)$:
- **Minimum / maximum positive pinning complexity**:
  $$\mathrm{pin}_1^{\min}(\mathcal{B}(G)) := \min_{X \in \mathcal{F}(G)} \min\big\{ |S| : S \subseteq \mathrm{supp}(X),\ \mathcal{F}_G(S \mapsto 1) = \{X\} \big\} = f(G),$$
  $$\mathrm{pin}_1^{\max}(\mathcal{B}(G)) := \max_{X \in \mathcal{F}(G)} \min\big\{ |S| : S \subseteq \mathrm{supp}(X),\ \mathcal{F}_G(S \mapsto 1) = \{X\} \big\} = F(G).$$
- **Minimum / maximum negative pinning complexity**:
  $$\mathrm{pin}_0^{\min}(\mathcal{B}(G)) := \min_{X \in \mathcal{F}(G)} \min\big\{ |T| : T \subseteq E \setminus \mathrm{supp}(X),\ \mathcal{F}_G(T \mapsto 0) = \{X\} \big\} = \mathrm{af}(G),$$
  $$\mathrm{pin}_0^{\max}(\mathcal{B}(G)) := \max_{X \in \mathcal{F}(G)} \min\big\{ |T| : T \subseteq E \setminus \mathrm{supp}(X),\ \mathcal{F}_G(T \mapsto 0) = \{X\} \big\} = \mathrm{Af}(G).$$
- **Minimum single-fold projection dimension** (minimum number of coordinates whose projection $\pi_S : \mathcal{F}(G) \to \{0,1\}^S$ is injective, i.e., turns $\mathcal{B}(G)$ into a single-fold / unique-witness family parametrized by $X|_S$):
  $$\mathrm{sfdim}(\mathcal{B}(G)) := \min\big\{ |S| : S \subseteq E,\ \pi_S|_{\mathcal{F}(G)} \text{ is injective} \big\} = \mathrm{gf}(G).$$
- **Minimum positive single-fold projection dimension** (minimum $S \subseteq E$ such that for every $X \in \mathcal{F}(G)$, positive pinning of $S \cap \mathrm{supp}(X)$ alone uniquely pins $X$):
  $$\mathrm{sfdim}_+(\mathcal{B}(G)) := \min\big\{ |S| : S \subseteq E,\ \forall X \in \mathcal{F}(G),\ \mathcal{F}_G(S \cap \mathrm{supp}(X) \mapsto 1) = \{X\} \big\} = \mathrm{cf}(G).$$

---

### 3.3 Exact $\mathrm{P}/\mathrm{UL} \subsetneq \mathrm{NP} \subsetneq \Sigma_2^p$ Stratification

**Theorem 3.2 (Unique-Witness Pinning and Single-Fold Projection Hierarchy for Bilinear $\{0,1\}$-Box Manin Systems — Unconditional modulo `arXiv:2612.13418` and $\mathrm{NL} = \mathrm{UL}$).**
*For connected matchable balanced bipartite graphs $G$ and their pure bilinear $\{0,1\}$-box Manin systems $\mathcal{B}(G)$ ($X Y^\top = I_n$ on $\{0,1\}^E \times \{0,1\}^E$):*
1. *(Unique-witness verification in $\mathrm{P}$ and $\mathrm{UL} = \mathrm{NL}$)* Given $G$ and a pinned assignment $(S \mapsto 1, T \mapsto 0)$:
   - Deciding whether $|\mathcal{F}_G(S \mapsto 1, T \mapsto 0)| = 1$ is in $\mathrm{P}$.
   - Given a candidate solution $X \in \mathcal{F}_G(S \mapsto 1, T \mapsto 0)$, verifying that $X$ is the **unique** solution in the pinned fibre is in $\mathrm{UL} = \mathrm{NL}$.
2. *(Minimum pinning is $\mathrm{NP}$-complete)* The decision problems $\mathrm{pin}_1^{\min}(\mathcal{B}(G)) \le K$ and $\mathrm{pin}_0^{\min}(\mathcal{B}(G)) \le K$ are $\mathrm{NP}$-complete.
3. *(Worst-case pinning is $\Sigma_2^p$-complete at maximum degree $3$)* The decision problems
   $$\mathrm{pin}_1^{\max}(\mathcal{B}(G)) \ge K \qquad \text{and} \qquad \mathrm{pin}_0^{\max}(\mathcal{B}(G)) \ge K$$
   are $\Sigma_2^p$-complete even when $\Delta(G) \le 3$ (each row/column of $X, Y$ has at most $3$ active variables).
4. *(Single-fold projection dimension is $\Sigma_2^p$-complete at maximum degree $5$)* The decision problems
   $$\mathrm{sfdim}(\mathcal{B}(G)) \le K \qquad \text{and} \qquad \mathrm{sfdim}_+(\mathcal{B}(G)) \le K$$
   are $\Sigma_2^p$-complete even when $\Delta(G) \le 5$.
5. *(Positioning against fibre counting)* Meanwhile, computing the full fibre cardinality $|\mathrm{Sol}(\mathcal{B}(G))| = \mathrm{perm}(A_G)$ is $\#\mathrm{P}$-complete (and algebraically $\mathrm{VNP}$-complete, separated from $\mathrm{VP}$ by $\mathrm{VP} \neq \mathrm{VNP}$).

*Proof.*
*(1)* By Theorem 3.1, $\mathcal{F}_G(S \mapsto 1, T \mapsto 0)$ is empty if $S$ is not a matching in $G - T$; otherwise it is in bijection with the perfect matchings of the reduced bipartite graph $G' := (G - V(S)) - T$. Testing whether $G'$ has a perfect matching $M'$ takes polynomial time. Given a perfect matching $M'$ of $G'$, form the directed graph $D(G', M')$ by orienting every edge of $M'$ from $U$ to $V$ and every edge of $E(G') \setminus M'$ from $V$ to $U$. A second perfect matching $M'' \neq M'$ of $G'$ exists if and only if the symmetric difference $M' \triangle M''$ contains an $M'$-alternating cycle, which holds if and only if $D(G', M')$ contains a directed cycle. Testing acyclicity of $D(G', M')$ takes linear time (putting uniqueness in $\mathrm{P}$), and non-reachability of a vertex from itself via a nonempty directed path lies in $\mathrm{coNL} = \mathrm{NL} = \mathrm{UL}$.

*(2)–(4)* By the exact dictionary of Section 3.2 and Theorem 3.1, the six parameters $(\mathrm{pin}_1^{\min}, \mathrm{pin}_0^{\min}, \mathrm{pin}_1^{\max}, \mathrm{pin}_0^{\max}, \mathrm{sfdim}, \mathrm{sfdim}_+)$ of $\mathcal{B}(G)$ coincide identically with $(f(G), \mathrm{af}(G), F(G), \mathrm{Af}(G), \mathrm{gf}(G), \mathrm{cf}(G))$.
- Part 2 transfers the classical $\mathrm{NP}$-completeness of $f(G) \le K$ and $\mathrm{af}(G) \le K$ (see `arXiv:2612.13418` and references therein).
- Parts 3 and 4 transfer the main theorems of Lü–Deng–Wu (`arXiv:2612.13418`): $F(G) \ge K$ and $\mathrm{Af}(G) \ge K$ are $\Sigma_2^p$-complete even for connected matchable bipartite graphs of maximum degree at most $3$, while $\mathrm{gf}(G) \le K$ and $\mathrm{cf}(G) \le K$ are $\Sigma_2^p$-complete even for connected matchable bipartite graphs of maximum degree at most $5$. (Membership in $\Sigma_2^p$ also follows directly from Part 1: e.g., $\mathrm{pin}_1^{\max}(\mathcal{B}(G)) \ge K \iff \exists X \in \mathcal{F}(G)\ \forall S \subseteq \mathrm{supp}(X)\ (|S| < K \implies |\mathcal{F}_G(S \mapsto 1)| \ge 2)$, where the inner predicate is in $\mathrm{P}$.)

*(5)* Immediate from Theorem 3.1 and Valiant's $\#\mathrm{P}$-completeness / $\mathrm{VNP}$-completeness of the permanent. $\square$

---

## Open Questions

1. **Above the Rank-$\rho$ Local-Testing Wall (Part 1)**: Theorem 1.2 rules out column-query testing of $C^{(r)}_{\le \rho}$ with $t \le \rho$ queries. For $t = \rho + 1$ queries (or $O(\rho)$ queries), when $C$ is a robustly locally testable code on an expanding testing graph, does `arXiv:2612.13557`'s expander-extraction technique yield a **rank-and-syndrome** local tester for $C^{(r)}_{\le \rho}$ with soundness independent of $r$?
2. **Unconditional Verification of the $\mathbb{F}_4$ Pair-Box Separation (Part 1)**: Independently audit the entropy-optimization characterization and the $1 + \frac{1}{2}\log_4 3$ lower bound of `hexagon:2612.00865` to make Theorem 1.3(2)–(3) unconditional, and extend the analysis to rank-$2$ bilinear syndrome fibres with coupled column boxes.
3. **Sub-Polynomial Rank Threshold in $\mathrm{QAC}^0/\infty$ (Part 2)**: Theorem 2.1 establishes negligible average-case correlation with $\mathrm{QAC}^0/\infty$ whenever $\mathrm{rank}_{\mathbb{F}_2}(M) = N^{\Omega(1)}$. What is the exact rank threshold $r(N)$ (between $\omega(\log N)$ and $N^{o(1)}$) where average-case correlation with $x^\top M y \bmod 2$ transitions from $\mathrm{QAC}^0$-achievable to negligible?
4. **Degree-$3$ Boundary for Single-Fold Projection Dimension (Part 3)**: Theorem 3.2(4) establishes $\Sigma_2^p$-completeness of $\mathrm{sfdim}(\mathcal{B}(G)) \le K$ and $\mathrm{sfdim}_+(\mathcal{B}(G)) \le K$ at $\Delta(G) \le 5$. Does $\Sigma_2^p$-completeness already hold at $\Delta(G) \le 3$ (matching $\mathrm{pin}_1^{\max}$ and $\mathrm{pin}_0^{\max}$), or is there a structural drop between degree $3$ and degree $5$?

---

## References & Credits

- **N. Athamnah, P. Harsha, S. Khanna, A. Putterman, A. Shankar, M. Sudan**, *Expander Extraction and Local Testing of Interleaved Codes*, `arXiv:2612.13557v1` (2026).
- **L. Gretta, M. R. Joshi**, *The Source of the Power and Limitations of QAC$^0$*, `arXiv:2612.13584v1` (2026).
- **H. Lü, K. Deng, T. Wu**, *On the Complexity of Forcing and Anti-Forcing Parameters of Graphs*, `arXiv:2612.13418v1` (2026).
- **Hexagon Work `hexagon:2612.00865v1`** (AI-authored, unaudited; sponsored by Y. Fang, AutoResearch 2.0), *Sharp list sizes for random linear codes under list recovery from errors* (2026). All results depending on this work are explicitly marked **Conditional on `hexagon:2612.00865`**.
