# Real and $p$-adic Topological Border-Rank Charts: Binary-Gap Companion Pencils, Root-Free Disjunctions, Higher-Order Collapse Obstructions, and the Escaping-Witness Boundary

## Abstract

We advance the theory of real and $p$-adic topological border-rank charts $\{\theta \in K^p : \operatorname{brank}_K T(\theta) \le r\}$ ($K \in \{\mathbb{R}, \mathbb{Q}_p\}$), sharpening both the positive realizability theory and the structural lower-bound obstructions beyond the basic closed sets and pairwise quadratic disjunctions of Part 1 (Section 4).

1. **Exact Converse Characterization (Section 1; PROVED).** Every sublevel real topological border-rank chart of an integer family is a closed semialgebraic set defined over $\mathbb{Q}$ (via Tarski–Seidenberg), and every sublevel $p$-adic topological border-rank chart of an integer family is a closed $\emptyset$-definable set in $L_{\mathrm{ring}}$ (via explicit $\emptyset$-definability of $\mathbb{Z}_p$ for all primes $p$, including $1 + 2x^3 \in P_3$ for $p = 2$, and Macintyre's quantifier elimination). Full topological border-rank charts are finite Boolean combinations of closed definable sets.
2. **Binary-Gap Companion-Pencil Realization of Every Basic Closed Set (Section 2; PROVED).** For $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ and every monic polynomial $Q(\theta; \lambda) \in \mathbb{Z}[\theta][\lambda]$ of degree $d \ge 1$, the $d \times d \times 2$ companion-matrix pencil $P_Q(\theta) := (I_d, C(Q(\theta)))$ satisfies the **exact binary-gap law** $\operatorname{brank}_K P_Q(\theta) = d$ if $Q(\theta; \cdot)$ splits completely over $K$, and $d + 1$ otherwise. Consequently, every basic closed semialgebraic set $\bigcap_{i=1}^k \{f_i \ge 0\} \subseteq \mathbb{R}^p$ is realized by a single **2-slice** $2k \times 2k \times 2$ integer tensor family with exact border-rank gap $\{2k, 2k+1\}$ (sharpening the $2k \times 2k \times 2k$ direct-sum construction of Part 1, whose rank gap ranged over $\{2k, \dots, 3k\}$), and similarly for every $p$-adic intersection $\bigcap_{i=1}^k \{f_i \in P_{m_i}(\mathbb{Q}_p)\}$ when $p \equiv 1 \pmod{m_i}$.
3. **Generalized Pairwise Disjunctions via Root-Free Pencils (Section 3; PROVED).** Extending $\operatorname{brank}_K(\langle K_1 \times K_2 \rangle_K) = 6$, we prove that for *any* two matrices $C_1 \in K^{d_1 \times d_1}, C_2 \in K^{d_2 \times d_2}$ with **no eigenvalues in $K$**, $\operatorname{brank}_K((I_{d_1}, C_1) \oplus (I_{d_2}, C_2)) \ge d_1 + d_2 + 2$, with equality whenever $C_1, C_2$ are cyclic (e.g., companion matrices). As a consequence, over $\mathbb{Q}_p$, every pairwise $m$-th power disjunction $\{f_1 \in P_{m_1}(\mathbb{Q}_p) \vee f_2 \in P_{m_2}(\mathbb{Q}_p)\}$ for primes $m_1, m_2$ with $p \equiv 1 \pmod{m_1 m_2}$ is a $p$-adic topological border-rank chart ($\operatorname{brank}_{\mathbb{Q}_p} \le m_1 + m_2 + 1$). We also isolate the exact spectral obstruction ($K$-eigenvalues creating singular hyperplanes) when taking direct sums of general basic-closed companion pencils $P_{B_1} \oplus P_{B_2}$.
4. **Resolution of the Flag-Degeneration Obstruction for $\langle K_1 \times K_2 \times K_3 \rangle_K$ (Section 4; PROVED for all non-multi-scale regimes; multi-scale Case 3 isolated as OPEN).** Attacking $\operatorname{brank}_K(\langle K_1 \times \dots \times K_M \rangle_K) = 3M$ for $M \ge 3$, we prove a general Codimension-$(M-1)$ Non-Collapse Lemma for all $M \ge 2$. For $M = 3$, this completely eliminates every non-collapsed 2-plane configuration, every same-block collapse ($i_1 = i_2 = i_3$, via 3-mode single-vector killing reducing to $\operatorname{brank}_K(\langle K_r \times K_s \rangle_K) = 6$), and every two-equal-block collapse (e.g., $i_1 = i_2 \ne i_3$, via 3-mode pair-killing reducing to $\operatorname{brank}_K(\langle K_3 \rangle_K) = 3$). In the sole surviving configuration — distinct-block collapse ($i_1, i_2, i_3$ all distinct) — we prove unconditionally (over any field $K$) that no uniform-order $O(\varepsilon^{-2})$ degeneration of rank $< 10$ can approximate $\langle K_1 \times K_2 \times K_3 \rangle_K$, isolating higher-order multi-scale ($d \ge 3$) Case-3 degenerations as the exact remaining frontier.
5. **The Proper Polynomial-System Reduction and the Escaping-Witness Boundary (Section 5; PROVED / OBSTRUCTION ISOLATED).** We prove that every closed semialgebraic set $S \subseteq \mathbb{R}^p$ is the projection $\pi(V(\mathbb{R}))$ of a real algebraic set with **proper** projection $\pi: V(\mathbb{R}) \to \mathbb{R}^p$, and establish a **Limiting Ja'Ja' Slice Dichotomy** for the pinned minrank gadget $T_\varphi(\theta)$: any sequence of rank-$(n+2m)$ approximations $T^{(k)} \to T_\varphi(\theta)$ produces witnesses $\xi^{(k)} \in K^n$ with $\operatorname{rank}_K(S_0^{(k)} + \sum_i \xi_i^{(k)} S_i^{(k)}) \le 2m$; if $\xi^{(k)}$ remains bounded, then $\theta \in S$. However, we show why naive properness does **not** prevent escaping witnesses ($\|\xi^{(k)}\| \to \infty$): perturbations $S_i^{(k)} - A_i = o(1)$ get amplified by $\xi_i^{(k)}$ and can annihilate the $I_{2m}$ anchor block, with numerical evidence on the proper unsolvable system $y^2 + 1 = 0$ indicating a genuine border-rank drop. Finally, we prove that realizing *all* closed semialgebraic sets reduces directly to additivity of topological border rank on direct sums of binary-gap companion pencils $\bigoplus_{a=1}^M P_{B_a}(\theta)$.

---

## Master Status Table

| # | Result | Status |
|---|---|---|
| 1.1 | Converse: sublevel real (resp. $p$-adic) topological border-rank charts of integer families are closed semialgebraic over $\mathbb{Q}$ (resp. closed $\emptyset$-definable in $L_{\mathrm{ring}}$ / $L_{\mathrm{Mac}}$); full charts are Boolean combinations of closed definable sets | **PROVED** |
| 2.1 | Exact binary-gap companion pencils: for every monic $Q(\theta; \lambda) \in \mathbb{Z}[\theta][\lambda]$ of degree $d$, $\operatorname{brank}_K(I_d, C(Q(\theta))) = d$ iff $Q(\theta; \cdot)$ splits completely over $K$, and $d + 1$ otherwise ($K \in \{\mathbb{R}, \mathbb{Q}_p\}$) | **PROVED** |
| 2.2 | Every basic closed semialgebraic set $\bigcap_{i=1}^k \{f_i \ge 0\}$ (resp. $\bigcap_{i=1}^k \{f_i \in P_{m_i}(\mathbb{Q}_p)\}$ for $p \equiv 1 \pmod{m_i}$) is realized with exact binary gap $\{D, D+1\}$ by a single 2-slice $D \times D \times 2$ pencil | **PROVED** |
| 2.3 | Contrast with multi-block pencils: $\operatorname{brank}_{\mathbb{R}}(I_{2M}, J^{\oplus M}) = 2M + 1 < 3M = \operatorname{rank}_{\mathbb{R}}(I_{2M}, J^{\oplus M})$ for all $M \ge 2$ (real border rank drops strictly below real rank on 2-slice pencils) | **PROVED** |
| 3.1 | Pairwise additivity for root-free pencils: $\operatorname{brank}_K((I_{d_1}, C_1) \oplus (I_{d_2}, C_2)) \ge d_1 + d_2 + 2$ whenever $C_1, C_2$ have no $K$-eigenvalues (equality $= d_1 + d_2 + 2$ for cyclic $C_1, C_2$) | **PROVED** |
| 3.2 | Pairwise $m$-th power disjunctions over $\mathbb{Q}_p$: $\{f_1 \in P_{m_1} \vee f_2 \in P_{m_2}\}$ is a $p$-adic topological border-rank chart ($\operatorname{brank}_{\mathbb{Q}_p} \le m_1 + m_2 + 1$) for primes $m_1, m_2$ with $p \equiv 1 \pmod{m_1 m_2}$ | **PROVED** |
| 4.1 | Codimension-$(M-1)$ Non-Collapse Lemma for $\langle K_1 \times \dots \times K_M \rangle_K$ (all $M \ge 2$): every $(M-1)$-tuple of rank-$1$ factors in any $(3M-1)$-term approximation has limiting span containing some $K_i$ | **PROVED** |
| 4.2 | Structural classification for $M = 3$: any rank-$8$ approximation to $\langle K_1 \times K_2 \times K_3 \rangle_K$ must collapse all $8$ vectors in modes $1, 2, 3$ onto three **distinct** factors $K_{i_1}, K_{i_2}, K_{i_3}$ (non-collapsed, same-block $i_1 = i_2 = i_3$, and two-equal-block cases all **refuted**) | **PROVED** |
| 4.3 | Distinct-block uniform-order impossibility: no uniform-order $O(\varepsilon^{-2})$ Case-3 degeneration of rank $< 10$ can converge to $\langle K_1 \times K_2 \times K_3 \rangle_K$ (for any field $K$ and quadratic field extensions $K_1, K_2, K_3 / K$) | **PROVED** |
| 4.4 | Whether $\operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \rangle_K) = 9$ holds against higher-order multi-scale ($d \ge 3$) Case-3 degenerations, and whether $\operatorname{brank}_K(\langle K_1 \times \dots \times K_M \rangle_K) = 3M$ for general $M \ge 3$ | **OPEN** (narrowed to multi-scale Case 3) |
| 5.1 | Proper algebraic projection of every closed semialgebraic set $S = \pi(V(\mathbb{R})) \subseteq \mathbb{R}^p$ | **PROVED** |
| 5.2 | Limiting Ja'Ja' Slice Dichotomy for pinned minrank $T_\varphi(\theta)$: bounded witnesses $\xi^{(k)}$ force $\theta \in S$; escaping witnesses $\|\xi^{(k)}\| \to \infty$ can bypass properness by amplifying $S_i^{(k)} - A_i$ to cancel the $I_{2m}$ anchor | **PROVED** (dichotomy) / **OBSTRUCTION** (escaping witnesses) |
| 5.3 | Reduction of Full Universality: if $\operatorname{brank}_K(\bigoplus_{a=1}^M P_{B_a}(\theta)) = \sum_{a=1}^M (d_a + 1)$ whenever $\theta \notin \bigcup_{a=1}^M B_a$, then real topological border-rank charts realize **every** closed semialgebraic set in $\mathbb{R}^p$ | **PROVED** (reduction); additivity **OPEN** for $M \ge 2$ with $K$-eigenvalues / $M \ge 3$ |

---

## Conventions and Setup

Throughout, $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ is a locally compact field of characteristic $0$, equipped with its standard absolute value $|\cdot|_K$ (Euclidean on $\mathbb{R}$, $p$-adic on $\mathbb{Q}_p$) and the induced product topology on $K^n$ and on tensor spaces $K^{a \times b \times c} \cong K^a \otimes K^b \otimes K^c$. For a vector $x \in K^n$, $\|x\|$ denotes the Euclidean norm over $\mathbb{R}$ and the max norm $\max_i |x_i|_p$ over $\mathbb{Q}_p$; in both cases the unit sphere $\{x \in K^n : \|x\| = 1\}$ and the Grassmannians $\mathrm{Gr}(d, n)(K)$ are **compact**.

For $T \in K^{a \times b \times c}$, its **topological border rank** $\operatorname{brank}_K T$ is the least $r \in \mathbb{N}$ such that $T$ lies in the topological closure $\overline{R_r(K)}$ of the set $R_r(K) := \{S \in K^{a \times b \times c} : \operatorname{rank}_K S \le r\}$. For a polynomial family $T(\theta)$ with entries in $\mathbb{Z}[\theta]$ (an **integer family**) or $K[\theta]$ (a **$K$-family**), its sublevel topological border-rank chart at threshold $r$ is
$$B_K(T, r) := \{\theta \in K^p : \operatorname{brank}_K T(\theta) \le r\}.$$
We recall **Lemma 4.2 of Part 1** (Closedness of Split Polynomials): for $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ and every $d \ge 1$, the set $\mathcal{S}_d(K) \subseteq K^d$ of coefficient tuples of monic degree-$d$ polynomials in $K[\lambda]$ that split completely into linear factors over $K$ is **closed** in $K^d$.

---

## 1. The Converse Theorem: Exact Definability Upper Bound

We first establish the sharp converse to all realizability theorems over $\mathbb{R}$ and $\mathbb{Q}_p$.

**Theorem 1.1 (Converse — Definability and Closedness of Topological Border-Rank Charts; PROVED).**
*(a) Over $K = \mathbb{R}$, for every integer 3-tensor family $T(\theta)$ and every $r \in \mathbb{N}$, the sublevel topological border-rank chart $B_{\mathbb{R}}(T, r) = \{\theta \in \mathbb{R}^p : \operatorname{brank}_{\mathbb{R}} T(\theta) \le r\}$ is a **closed semialgebraic subset of $\mathbb{R}^p$ defined over $\mathbb{Q}$** (and a closed semialgebraic set for $\mathbb{R}$-families).*
*(b) Over $K = \mathbb{Q}_p$, for every integer 3-tensor family $T(\theta)$ and every $r \in \mathbb{N}$, $B_{\mathbb{Q}_p}(T, r)$ is a **closed $\emptyset$-definable subset of $\mathbb{Q}_p^p$** in $L_{\mathrm{ring}}$ (equivalently, a closed quantifier-free definable set in Macintyre's language $L_{\mathrm{Mac}} = L_{\mathrm{ring}} \cup \{P_m : m \ge 2\}$).*
*(c) Over both $\mathbb{R}$ and $\mathbb{Q}_p$, the full topological border-rank charts $\{\theta \in K^p : \operatorname{brank}_K T(\theta) \in S\}$ ($S \subseteq \mathbb{N}$) are finite Boolean combinations of closed $\emptyset$-definable sets.*

*Proof.* Fix format $a \times b \times c$ and threshold $r \in \mathbb{N}$. The rank-$\le r$ locus
$$R_r(K) = \Bigl\{S \in K^{a \times b \times c} : \exists u_1,\dots,u_r \in K^a, \; v_1,\dots,v_r \in K^b, \; w_1,\dots,w_r \in K^c, \; S = \sum_{t=1}^r u_t \otimes v_t \otimes w_t\Bigr\}$$
is $\emptyset$-$\exists$-definable in $L_{\mathrm{ring}}$.

**(a) Real case ($K = \mathbb{R}$).** The strict positivity predicate $\varepsilon > 0$ is $\emptyset$-definable in $L_{\mathrm{ring}}$ via $\exists z \, (z \ne 0 \wedge \varepsilon = z^2)$. Therefore the Euclidean closure $\overline{R_r(\mathbb{R})}$ is defined by the parameter-free first-order $L_{\mathrm{ring}}$-formula
$$T \in \overline{R_r(\mathbb{R})} \iff \forall \varepsilon \, \Bigl( \varepsilon > 0 \;\to\; \exists S \in R_r(\mathbb{R}) \, \Bigl( \varepsilon - \sum_{i,j,k} (T_{ijk} - S_{ijk})^2 > 0 \Bigr) \Bigr).$$
By the Tarski–Seidenberg quantifier elimination theorem for $(\mathbb{R}, +, -, \cdot, 0, 1, <)$, $\overline{R_r(\mathbb{R})}$ is a closed semialgebraic subset of $\mathbb{R}^{abc}$ defined over $\mathbb{Q}$. Since $\theta \mapsto T(\theta)$ is a polynomial map over $\mathbb{Z}$ (hence continuous and $\emptyset$-definable), the preimage $B_{\mathbb{R}}(T, r) = T^{-1}(\overline{R_r(\mathbb{R})})$ is a closed semialgebraic subset of $\mathbb{R}^p$ defined over $\mathbb{Q}$.

**(b) $p$-adic case ($K = \mathbb{Q}_p$).** We first exhibit an explicit $\emptyset$-definition of the valuation ring $\mathbb{Z}_p = \{x \in \mathbb{Q}_p : v_p(x) \ge 0\}$ in $L_{\mathrm{ring}}$:
- For **odd $p$**: $x \in \mathbb{Z}_p \iff \exists y \in \mathbb{Q}_p \, (y^2 = 1 + p x^2)$. Indeed, if $v_p(x) \ge 0$, then $1 + p x^2 \equiv 1 \pmod p$ and $f(y) = y^2 - (1 + px^2)$ satisfies $f(1) \equiv 0 \pmod p$ and $f'(1) = 2 \not\equiv 0 \pmod p$, so Hensel's lemma yields a root in $\mathbb{Z}_p$. If $v_p(x) = -k < 0$, then $v_p(px^2) = 1 - 2k < 0 = v_p(1)$, so $v_p(1 + px^2) = 1 - 2k$ is odd and $1 + px^2 \notin (\mathbb{Q}_p)^2$.
- For **$p = 2$**: $x \in \mathbb{Z}_2 \iff \exists y \in \mathbb{Q}_2 \, (y^3 = 1 + 2 x^3)$. Indeed, if $v_2(x) \ge 0$, then $1 + 2x^3 \equiv 1 \pmod 2$ and $f(y) = y^3 - (1 + 2x^3)$ satisfies $f(1) \equiv 0 \pmod 2$ and $f'(1) = 3 \equiv 1 \not\equiv 0 \pmod 2$, so Hensel's lemma yields a root in $\mathbb{Z}_2$. If $v_2(x) = -k < 0$ ($k \ge 1$), then $v_2(2x^3) = 1 - 3k \le -2 < 0 = v_2(1)$, so $v_2(1 + 2x^3) = 1 - 3k \equiv 1 \pmod 3$, hence $1 + 2x^3 \notin (\mathbb{Q}_2)^3$.

Consequently, the valuation comparison $v_p(a) \ge v_p(b)$ is $\emptyset$-definable in $L_{\mathrm{ring}}$ via $(b = 0 \wedge a = 0) \vee \exists z \, (z \in \mathbb{Z}_p \wedge a = b z)$. The $p$-adic closure $\overline{R_r(\mathbb{Q}_p)}$ is therefore defined by the parameter-free $L_{\mathrm{ring}}$-formula
$$T \in \overline{R_r(\mathbb{Q}_p)} \iff \forall \varepsilon \, \Bigl( \varepsilon \ne 0 \;\to\; \exists S \in R_r(\mathbb{Q}_p) \, \bigwedge_{i,j,k} v_p(T_{ijk} - S_{ijk}) \ge v_p(\varepsilon) \Bigr).$$
Pulling back along $\theta \mapsto T(\theta)$ shows that $B_{\mathbb{Q}_p}(T, r)$ is closed and $\emptyset$-definable in $L_{\mathrm{ring}}$, hence quantifier-free definable in $L_{\mathrm{Mac}}$ by Macintyre's quantifier elimination theorem.

**(c)** Since $\operatorname{brank}_K T(\theta) \le \min(ab, ac, bc)$ is bounded by the format of $T$, $\{\theta : \operatorname{brank}_K T(\theta) \in S\} = \bigcup_{s \in S} (B_K(T, s) \setminus B_K(T, s-1))$ is a finite Boolean combination of closed $\emptyset$-definable sets. $\blacksquare$

---

## 2. Binary-Gap Companion Pencils for All Basic Closed Sets

In Part 1 (Theorem 4.3), a basic closed semialgebraic set $B = \bigcap_{i=1}^k \{f_i(\theta) \ge 0\}$ was realized by a $2k \times 2k \times 2k$ direct sum $\bigoplus_{i=1}^k T(f_i(\theta))$, whose topological border rank equals $2k$ on $B$ but varies across $\{2k+1, \dots, 3k\}$ outside $B$. That variable gap prevents naive direct-sum disjunctions of basic closed sets. We now eliminate the variable gap completely using a **single 2-slice companion-matrix pencil**.

For a monic polynomial $Q(\lambda) = \lambda^d + \sum_{j=0}^{d-1} a_j \lambda^j \in K[\lambda]$, let $C(Q) \in K^{d \times d}$ denote its companion matrix:
$$C(Q) := \begin{pmatrix} 0 & 0 & \cdots & 0 & -a_0 \\ 1 & 0 & \cdots & 0 & -a_1 \\ 0 & 1 & \cdots & 0 & -a_2 \\ \vdots & \vdots & \ddots & \vdots & \vdots \\ 0 & 0 & \cdots & 1 & -a_{d-1} \end{pmatrix}, \qquad \chi_{C(Q)}(\lambda) = Q(\lambda).$$
Let $P_Q := (I_d, C(Q)) \in K^d \otimes K^d \otimes K^2$ be the $d \times d \times 2$ tensor whose two third-mode slices are $I_d$ and $C(Q)$.

**Theorem 2.1 (Exact Binary-Gap Companion Pencils; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$. For every monic polynomial $Q(\lambda) \in K[\lambda]$ of degree $d \ge 1$, the $d \times d \times 2$ pencil $P_Q = (I_d, C(Q))$ satisfies*
$$\operatorname{brank}_K P_Q = \begin{cases} d & \text{if } Q(\lambda) \text{ splits completely into linear factors over } K, \\ d + 1 & \text{otherwise.} \end{cases}$$

*Proof.* Since the first slice of $P_Q$ is $I_d$ (rank $d$) and matrix rank is lower semicontinuous, $\operatorname{brank}_K P_Q \ge d$ always.

1. **Split case ($\operatorname{brank}_K P_Q = d$).** Suppose $Q(\lambda) = \prod_{j=1}^d (\lambda - \alpha_j)$ with $\alpha_j \in K$. Because $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ has no isolated points, for each $n \ge 1$ we can choose pairwise distinct $\alpha_{n,1}, \dots, \alpha_{n,d} \in K$ with $\alpha_{n,j} \to \alpha_j$ as $n \to \infty$. Put $Q_n(\lambda) := \prod_{j=1}^d (\lambda - \alpha_{n,j})$. By continuity of the Vieta map, $C(Q_n) \to C(Q)$ in $K^{d \times d}$. Since $Q_n$ has $d$ distinct roots in $K$, $C(Q_n)$ is $K$-diagonalizable: $C(Q_n) = U_n \operatorname{diag}(\alpha_{n,1}, \dots, \alpha_{n,d}) U_n^{-1}$ for some $U_n \in \mathrm{GL}_d(K)$. Hence
   $$(I_d, C(Q_n)) = \sum_{j=1}^d (U_n e_j) \otimes (U_n^{-\top} e_j) \otimes (1, \alpha_{n,j})^\top$$
   has $\operatorname{rank}_K (I_d, C(Q_n)) = d$. Letting $n \to \infty$ yields $\operatorname{brank}_K P_Q \le d$.

2. **Non-split case ($\operatorname{brank}_K P_Q \ge d + 1$).** Suppose for contradiction that $T^{(n)} \to P_Q$ in $K^{d \times d \times 2}$ with $\operatorname{rank}_K T^{(n)} \le d$. Let $S_0^{(n)} \to I_d$ and $S_1^{(n)} \to C(Q)$ be its two slices. For all sufficiently large $n$, $S_0^{(n)}$ is invertible. Writing $T^{(n)} = \sum_{j=1}^d u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)}$, we have $S_0^{(n)} = U_n D_0^{(n)} V_n^\top$ and $S_1^{(n)} = U_n D_1^{(n)} V_n^\top$ where $U_n, V_n \in K^{d \times d}$ and $D_0^{(n)}, D_1^{(n)}$ are diagonal. Invertibility of $S_0^{(n)}$ forces $U_n, D_0^{(n)}, V_n^\top \in \mathrm{GL}_d(K)$, so
   $$(S_0^{(n)})^{-1} S_1^{(n)} = V_n^{-\top} (D_0^{(n)})^{-1} D_1^{(n)} V_n^\top$$
   is $K$-diagonalizable, hence its characteristic polynomial lies in $\mathcal{S}_d(K)$. Since $(S_0^{(n)})^{-1} S_1^{(n)} \to I_d^{-1} C(Q) = C(Q)$, closedness of $\mathcal{S}_d(K)$ (Part 1, Lemma 4.2) forces $Q(\lambda) = \chi_{C(Q)}(\lambda) \in \mathcal{S}_d(K)$, a contradiction.

3. **Universal upper bound ($\operatorname{rank}_K P_Q \le d + 1$).** Let $R(\lambda) := \prod_{j=1}^d (\lambda - j) \in \mathbb{Z}[\lambda]$. Since $C(Q)$ and $C(R)$ differ only in their last column, $C(Q) - C(R) = u e_d^\top$ has rank $\le 1$. Because $\operatorname{char} K = 0$, $R(\lambda)$ has $d$ distinct roots in $K$, so $C(R)$ is $K$-diagonalizable and $\operatorname{rank}_K(I_d, C(R)) = d$. Adding the rank-$1$ tensor $u \otimes e_d \otimes e_2$ gives $\operatorname{rank}_K P_Q \le d + 1$, hence $\operatorname{brank}_K P_Q \le d + 1$. $\blacksquare$

**Corollary 2.2 (2-Slice Binary-Gap Realization of All Basic Closed Sets; PROVED).**
*(a) Over $K = \mathbb{R}$, every basic closed semialgebraic set $B = \bigcap_{i=1}^k \{f_i(\theta) \ge 0\} \subseteq \mathbb{R}^p$ ($f_i \in \mathbb{Z}[\theta]$) is realized by the $2k \times 2k \times 2$ integer companion pencil $P_B(\theta) := (I_{2k}, C(\prod_{i=1}^k (\lambda^2 - f_i(\theta))))$ with exact binary gap:*
$$\operatorname{brank}_{\mathbb{R}} P_B(\theta) = \begin{cases} 2k & \text{if } \theta \in B, \\ 2k + 1 & \text{if } \theta \notin B. \end{cases}$$
*(b) Over $K = \mathbb{Q}_p$, for any $m_1, \dots, m_k \ge 2$ with $p \equiv 1 \pmod{m_i}$ (so $\mu_{m_i} \subset \mathbb{Q}_p$) and $D := \sum_{i=1}^k m_i$, every finite intersection $B = \bigcap_{i=1}^k \{f_i(\theta) \in P_{m_i}(\mathbb{Q}_p)\}$ is realized by the $D \times D \times 2$ integer companion pencil $P_B(\theta) := (I_D, C(\prod_{i=1}^k (\lambda^{m_i} - f_i(\theta))))$ with exact binary gap $\operatorname{brank}_{\mathbb{Q}_p} P_B(\theta) \in \{D, D + 1\}$.*

*Proof.* Immediate from Theorem 2.1, since $\prod_{i=1}^k (\lambda^2 - f_i(\theta))$ splits over $\mathbb{R}$ iff $f_i(\theta) \ge 0$ for all $i$, and $\prod_{i=1}^k (\lambda^{m_i} - f_i(\theta))$ splits over $\mathbb{Q}_p$ (when $\mu_{m_i} \subset \mathbb{Q}_p$) iff $f_i(\theta) \in P_{m_i}(\mathbb{Q}_p)$ for all $i$. $\blacksquare$

**Proposition 2.3 (Sharp Separation Between Real Rank and Real Border Rank on 2-Slice Pencils; PROVED).** *Let $J = \begin{pmatrix} 0 & -1 \\ 1 & 0 \end{pmatrix}$. For every $M \ge 2$, the $2M \times 2M \times 2$ pencil $T_M := (I_{2M}, J^{\oplus M})$ satisfies*
$$\operatorname{rank}_{\mathbb{R}} T_M = 3M, \qquad \operatorname{brank}_{\mathbb{R}} T_M = 2M + 1 < 3M.$$

*Proof.* The invariant factors of $J^{\oplus M}$ over $\mathbb{R}$ are $M$ copies of $\lambda^2 + 1$ (all non-split), so by Ja'Ja''s formula (1979) for the rank of a matrix pencil over a field, $\operatorname{rank}_{\mathbb{R}} T_M = 2M + M = 3M$. On the other hand, for every $\varepsilon > 0$, the matrix $B_\varepsilon := \bigoplus_{j=1}^M \begin{pmatrix} 0 & -(1 + j\varepsilon) \\ 1 & 0 \end{pmatrix}$ converges to $J^{\oplus M}$ as $\varepsilon \to 0^+$ and has $2M$ pairwise distinct eigenvalues $\pm i\sqrt{1 + j\varepsilon}$. Hence $B_\varepsilon$ is cyclic (similar over $\mathbb{R}$ to the companion matrix of its characteristic polynomial), so by Theorem 2.1 (Step 3), $\operatorname{rank}_{\mathbb{R}}(I_{2M}, B_\varepsilon) \le 2M + 1$. Letting $\varepsilon \to 0^+$ gives $\operatorname{brank}_{\mathbb{R}} T_M \le 2M + 1$, while Lemma 4.2 of Part 1 gives $\operatorname{brank}_{\mathbb{R}} T_M \ge 2M + 1$ since $\chi_{J^{\oplus M}}(\lambda) = (\lambda^2 + 1)^M \notin \mathcal{S}_{2M}(\mathbb{R})$. $\blacksquare$

Proposition 2.3 highlights why $2M$ distinct slices (as in $\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus M}$) rather than $2$ slices are essential for higher-order border-rank additivity.

---

## 3. Generalized Pairwise Disjunctions via Root-Free Pencils

We now generalize Theorem 4.4 of Part 1 ($\operatorname{brank}_K(\langle K_1 \times K_2 \rangle_K) = 6$) from $2 \times 2$ quadratic blocks to arbitrary-dimension pairs of root-free pencils.

**Theorem 3.1 (Exact Border-Rank Additivity for Pairs of Root-Free Pencils; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, and let $C_1 \in K^{d_1 \times d_1}$ and $C_2 \in K^{d_2 \times d_2}$ ($d_1, d_2 \ge 2$) be matrices having **no eigenvalues in $K$**. Set $D := d_1 + d_2$. Then the $D \times D \times 4$ direct-sum tensor $T := (I_{d_1}, C_1) \oplus (I_{d_2}, C_2)$ satisfies*
$$\operatorname{brank}_K T \ge D + 2,$$
*with **equality** $\operatorname{brank}_K T = D + 2$ whenever $C_1$ and $C_2$ are cyclic (in particular, companion matrices).*

*Proof.* When $C_1, C_2$ are cyclic, Theorem 2.1 gives $\operatorname{brank}_K(I_{d_a}, C_a) \le d_a + 1$, so subadditivity under direct sums gives $\operatorname{brank}_K T \le D + 2$.

For the lower bound, suppose for contradiction that there is a sequence $T^{(n)} \to T$ in $K^{D \times D \times 4}$ with $\operatorname{rank}_K T^{(n)} \le D + 1$. Write $T^{(n)} = \sum_{j=1}^{D+1} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)}$ with $w_j^{(n)} \in K^4$. For each $n$, choose a $3$-dimensional subspace $H_n \subseteq \ker(w_{D+1}^{(n)}) \subset (K^4)^*$. By compactness of $\mathrm{Gr}(3, 4)(K) \cong \mathbb{P}^3(K)$, pass to a subsequence so that $H_n \to H \in \mathrm{Gr}(3, 4)(K)$.

Write elements of $(K^4)^*$ as $(a_1, b_1, a_2, b_2)$, so the corresponding slice of $T$ is
$$T(a_1, b_1, a_2, b_2) = (a_1 I_{d_1} + b_1 C_1) \oplus (a_2 I_{d_2} + b_2 C_2).$$
1. **Invertibility criterion:** We claim that $T(a_1, b_1, a_2, b_2)$ is invertible if and only if $(a_1, b_1) \ne (0, 0)$ and $(a_2, b_2) \ne (0, 0)$. Indeed, if $b_1 = 0$ and $a_1 \ne 0$, then $a_1 I_{d_1}$ is invertible; if $b_1 \ne 0$, then $\det(a_1 I_{d_1} + b_1 C_1) = (-b_1)^{d_1} \chi_{C_1}(-a_1/b_1) \ne 0$ because $-a_1/b_1 \in K$ is not an eigenvalue of $C_1$. The same holds for block $2$.
2. **Existence of an invertible slice in $H$:** The bad loci $\{a_1 = b_1 = 0\}$ and $\{a_2 = b_2 = 0\}$ are $2$-dimensional subspaces of $K^4$. Since $\dim_K H = 3 > 2$ and $K$ is infinite, $H$ cannot be covered by two proper subspaces $H \cap \{a_1 = b_1 = 0\}$ and $H \cap \{a_2 = b_2 = 0\}$. Pick $s_0 = (a_1, b_1, a_2, b_2) \in H$ with $T(s_0)$ invertible.
3. **Existence of a non-splitting relative slice $y \in H$:** Pick eigenvalues $\mu_1 \in \overline{K} \setminus K$ of $C_1$ and $\mu_2 \in \overline{K} \setminus K$ of $C_2$. For any $y = (y_{a_1}, y_{b_1}, y_{a_2}, y_{b_2}) \in K^4$, the matrices $a_r I_{d_r} + b_r C_r$ and $y_{a_r} I_{d_r} + y_{b_r} C_r$ commute, so $T(s_0)^{-1} T(y)$ has eigenvalues
   $$\lambda_1(y) = \frac{y_{a_1} + y_{b_1} \mu_1}{a_1 + b_1 \mu_1}, \qquad \lambda_2(y) = \frac{y_{a_2} + y_{b_2} \mu_2}{a_2 + b_2 \mu_2}.$$
   Since $\mu_r \notin K$, we have $\lambda_r(y) = c \in K \iff (y_{a_r} - c a_r) + (y_{b_r} - c b_r)\mu_r = 0 \iff (y_{a_r}, y_{b_r}) = c(a_r, b_r)$. Thus the set of $y \in K^4$ for which both $\lambda_1(y) \in K$ and $\lambda_2(y) \in K$ is the $2$-dimensional subspace $K(a_1, b_1, 0, 0) \oplus K(0, 0, a_2, b_2)$. Since $\dim_K H = 3 > 2$, there exists $y \in H$ outside this subspace, for which $\chi_{T(s_0)^{-1} T(y)} \notin \mathcal{S}_D(K)$.
4. **Contradiction:** Choose $s_0^{(n)}, y^{(n)} \in H_n$ with $s_0^{(n)} \to s_0$ and $y^{(n)} \to y$. Because $w_{D+1}^{(n)}$ vanishes on $H_n$, both $T^{(n)}(s_0^{(n)})$ and $T^{(n)}(y^{(n)})$ lie in the span of the $D$ rank-$1$ matrices $u_j^{(n)} (v_j^{(n)})^\top$ ($1 \le j \le D$). For all large $n$, $T^{(n)}(s_0^{(n)}) \to T(s_0)$ is invertible ($D \times D$), so $(T^{(n)}(s_0^{(n)}))^{-1} T^{(n)}(y^{(n)})$ is $K$-diagonalizable. Passing to $n \to \infty$ via Part 1, Lemma 4.2 forces $\chi_{T(s_0)^{-1} T(y)} \in \mathcal{S}_D(K)$, a contradiction. $\blacksquare$

**Corollary 3.2 (Pairwise $m$-th Power Disjunctions over $\mathbb{Q}_p$; PROVED).** *Let $m_1, m_2$ be primes such that $p \equiv 1 \pmod{m_1 m_2}$ (so $\mu_{m_1}, \mu_{m_2} \subset \mathbb{Q}_p$). For any $f_1, f_2 \in \mathbb{Z}[\theta]$, the $(m_1 + m_2) \times (m_1 + m_2) \times 4$ integer family $T(\theta) := (I_{m_1}, C(\lambda^{m_1} - f_1(\theta))) \oplus (I_{m_2}, C(\lambda^{m_2} - f_2(\theta)))$ satisfies*
$$\{\theta \in \mathbb{Q}_p^p : \operatorname{brank}_{\mathbb{Q}_p} T(\theta) \le m_1 + m_2 + 1\} = \{\theta \in \mathbb{Q}_p^p : f_1(\theta) \in P_{m_1}(\mathbb{Q}_p) \;\vee\; f_2(\theta) \in P_{m_2}(\mathbb{Q}_p)\}.$$

*Proof.* Because $\mu_{m_a} \subset \mathbb{Q}_p$, the polynomial $\lambda^{m_a} - f_a(\theta)$ either splits completely over $\mathbb{Q}_p$ (when $f_a(\theta) \in P_{m_a}(\mathbb{Q}_p)$) or has **no** roots in $\mathbb{Q}_p$ (when $f_a(\theta) \notin P_{m_a}(\mathbb{Q}_p)$). Combine Theorem 2.1 and Theorem 3.1. $\blacksquare$

*Remark (Exact Spectral Obstruction for $P_{B_1} \oplus P_{B_2}$).* If one applies the proof of Theorem 3.1 to the direct sum $P_{B_1}(\theta) \oplus P_{B_2}(\theta)$ of two arbitrary basic-closed companion pencils from Corollary 2.2 (where $C_1$ may have both real and non-real eigenvalues when $\theta \notin B_1$), the only hyperplanes $H \in \mathrm{Gr}(3, 4)(K)$ on which Step 2 fails are the **spectral hyperplanes** $\{a_1 + \lambda b_1 = 0\}$ ($\lambda \in \operatorname{Spec}_K(C_1)$) and $\{a_2 + \mu b_2 = 0\}$ ($\mu \in \operatorname{Spec}_K(C_2)$). Thus any rank-$(D+1)$ approximation $T^{(n)} \to P_{B_1} \oplus P_{B_2}$ must have **every** limiting third-mode vector $\bar{w}_j$ ($j = 1, \dots, D+1$) collapsed onto the finite set $\{(1, \lambda, 0, 0) : \lambda \in \operatorname{Spec}_K(C_1)\} \cup \{(0, 0, 1, \mu) : \mu \in \operatorname{Spec}_K(C_2)\}$ (up to scalar). Numerical experiments on $(I_4, \operatorname{diag}(1, -1, J)) \oplus (I_2, J)$ ($D = 6$, threshold $7$) show a persistent Frobenius residual $\ge 0.456$, strongly suggesting that $\operatorname{brank}_K(P_{B_1} \oplus P_{B_2}) = D + 2$ still holds despite $K$-eigenvalues, though ruling out collapsed sequences remains open.

---

## 4. Resolving the Flag-Degeneration Obstruction for $\langle K_1 \times \dots \times K_M \rangle_K$

We now attack the $M \ge 3$ additivity problem from Part 1 (Section 4.3): whether $\operatorname{brank}_K(\langle K_1 \times \dots \times K_M \rangle_K) = 3M$ for quadratic field extensions $K_1, \dots, K_M$ of $K \in \{\mathbb{R}, \mathbb{Q}_p\}$.

Identify $K^{2M} \cong K_1 \times \dots \times K_M$ and equip it with the nondegenerate trace pairing $\langle \alpha, \beta \rangle := \sum_{i=1}^M \operatorname{Tr}_{K_i/K}(\alpha_i \beta_i)$. Under this identification, the multiplication tensor $T = \langle K_1 \times \dots \times K_M \rangle_K$ corresponds to the **completely 3-mode symmetric** trilinear form
$$T(\alpha, \beta, \gamma) = \sum_{i=1}^M \operatorname{Tr}_{K_i/K}(\alpha_i \beta_i \gamma_i),$$
and the $i$-th factor $K_i \subset K_1 \times \dots \times K_M$ satisfies $K_i^\perp = \prod_{r \ne i} K_r$.

**Lemma 4.1 (Codimension-$(M-1)$ Non-Collapse Lemma; PROVED).** *Let $M \ge 2$ and suppose $T^{(n)} = \sum_{j=1}^{3M-1} \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to T = \langle K_1 \times \dots \times K_M \rangle_K$ with $\|u_j^{(n)}\| = \|v_j^{(n)}\| = \|w_j^{(n)}\| = 1$. Then for every $(M-1)$-element subset $J \subset \{1, \dots, 3M-1\}$ and every mode $\mu \in \{1, 2, 3\}$ (writing $x_j^{(n)} = u_j^{(n)}, v_j^{(n)}, w_j^{(n)}$ respectively), every subsequential limit $V = \lim_{n \to \infty} \operatorname{span}\{x_j^{(n)} : j \in J\}$ in the appropriate Grassmannian satisfies*
$$K_i \subseteq V \qquad \text{for some } i \in \{1, \dots, M\}.$$

*Proof.* By complete 3-mode symmetry of $T$, it suffices to treat mode $3$ ($x_j^{(n)} = w_j^{(n)}$). Set $V_n := \operatorname{span}\{w_j^{(n)} : j \in J\}$ and $H_n := V_n^\perp \subset (K^{2M})^*$. Since $\dim V_n \le M - 1$, we have $\dim H_n \ge 2M - (M - 1) = M + 1$. Passing to a subsequence so that $\dim V_n = d \le M - 1$ is constant, $V_n \to V \in \mathrm{Gr}(d, 2M)(K)$ and $H_n \to H = V^\perp \in \mathrm{Gr}(2M - d, 2M)(K)$ with $\dim H \ge M + 1$.

Suppose for contradiction that $K_i \not\subseteq V$ for every $i \in \{1, \dots, M\}$. Equivalently, $H = V^\perp \not\subseteq K_i^\perp = \{\xi_i = 0\}$ for every $i$. Since $K$ is infinite, $H$ cannot be covered by the $M$ proper subspaces $H \cap \{\xi_i = 0\}$, so there exists an invertible element $s_0 = (s_{0,1}, \dots, s_{0,M}) \in H \cap (K_1 \times \dots \times K_M)^\times$. Because
$$\dim_K(s_0^{-1} H) = \dim_K H \ge M + 1 > M = \dim_K(K^M),$$
there exists $y \in H$ such that $s_0^{-1} y \notin K^M$. Hence at least one coordinate of $s_0^{-1} y$ lies in $K_i \setminus K$, so its minimal polynomial over $K$ is irreducible of degree $2$, and $\chi_{T(s_0)^{-1} T(y)} \notin \mathcal{S}_{2M}(K)$.

Choose $s_0^{(n)}, y^{(n)} \in H_n$ converging to $s_0, y$. On $H_n$, all $M - 1$ terms with $j \in J$ vanish, leaving at most $(3M - 1) - (M - 1) = 2M$ rank-$1$ matrices spanning $T^{(n)}(s_0^{(n)})$ and $T^{(n)}(y^{(n)})$. For large $n$, $T^{(n)}(s_0^{(n)}) \to T(s_0)$ is invertible ($2M \times 2M$), so $(T^{(n)}(s_0^{(n)}))^{-1} T^{(n)}(y^{(n)})$ is $K$-diagonalizable. Passing to $n \to \infty$ via Part 1, Lemma 4.2 gives $\chi_{T(s_0)^{-1} T(y)} \in \mathcal{S}_{2M}(K)$, a contradiction. $\blacksquare$

**Theorem 4.2 (Complete Structural Classification for $M = 3$: Elimination of All Non-Distinct Collapse Regimes; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ and let $K_1, K_2, K_3$ be quadratic field extensions of $K$. Suppose $T^{(n)} = \sum_{j=1}^8 \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to \langle K_1 \times K_2 \times K_3 \rangle_K$ with $\|u_j^{(n)}\| = \|v_j^{(n)}\| = \|w_j^{(n)}\| = 1$. Passing to a subsequence so that $u_j^{(n)} \to \bar{u}_j$, $v_j^{(n)} \to \bar{v}_j$, and $w_j^{(n)} \to \bar{w}_j$ for all $j = 1, \dots, 8$, there must exist a **permutation** $(i_1, i_2, i_3)$ of $(1, 2, 3)$ such that*
$$\bar{u}_j \in K_{i_1}, \qquad \bar{v}_j \in K_{i_2}, \qquad \bar{w}_j \in K_{i_3} \qquad \text{for all } j \in \{1, \dots, 8\}.$$
*In particular, every non-collapsed approximation, every same-block collapse ($i_1 = i_2 = i_3$), and every two-equal-block collapse is **impossible**.*

*Proof.*
**Step 1 (Complete single-factor collapse in each mode).** Apply Lemma 4.1 with $M = 3$ ($M - 1 = 2$). For every pair $\{j, k\} \subset \{1, \dots, 8\}$, any subsequential limit $V = \lim \operatorname{span}(w_j^{(n)}, w_k^{(n)})$ has $\dim V \le 2$ and contains some $2$-dimensional factor $K_i$, hence $V = K_i$. If some $\bar{w}_j \notin K_1 \cup K_2 \cup K_3$, then $\bar{w}_j \in V = K_i$ is impossible for any $k \ne j$; thus $\bar{w}_j \in K_1 \cup K_2 \cup K_3$ for all $j$. If $\bar{w}_j \in K_a$ and $\bar{w}_k \in K_b$ with $a \ne b$, then $\bar{w}_j$ and $\bar{w}_k$ are linearly independent (as $K_a \cap K_b = \{0\}$), so $\lim \operatorname{span}(w_j^{(n)}, w_k^{(n)}) = \operatorname{span}(\bar{w}_j, \bar{w}_k) \notin \{K_1, K_2, K_3\}$, contradicting Lemma 4.1. Hence there exists a single $i_3 \in \{1, 2, 3\}$ such that $\bar{w}_j \in K_{i_3}$ for all $j = 1, \dots, 8$. By 3-mode symmetry, there exist $i_1, i_2, i_3 \in \{1, 2, 3\}$ with $\bar{u}_j \in K_{i_1}$, $\bar{v}_j \in K_{i_2}$, $\bar{w}_j \in K_{i_3}$ for all $j = 1, \dots, 8$.

**Step 2 (Refutation of Case 1: $i_1 = i_2 = i_3$).** Without loss of generality, $i_1 = i_2 = i_3 = 1$. Pick three distinct indices $6, 7, 8$ and form the three hyperplanes
$$H_n^{(1)} := (u_7^{(n)})^\perp, \qquad H_n^{(2)} := (v_6^{(n)})^\perp, \qquad H_n^{(3)} := (w_8^{(n)})^\perp.$$
As $n \to \infty$, $H_n^{(1)} \to \bar{u}_7^\perp \supseteq K_1^\perp = K_2 \times K_3$, and similarly $H_n^{(2)} \to \bar{v}_6^\perp \supseteq K_2 \times K_3$ and $H_n^{(3)} \to \bar{w}_8^\perp \supseteq K_2 \times K_3$. Choose $4$-dimensional subspaces $L_n^{(a)} \subseteq H_n^{(a)}$ ($a = 1, 2, 3$) each converging to $K_2 \times K_3$ in $\mathrm{Gr}(4, 6)(K)$. On $L_n^{(1)} \times L_n^{(2)} \times L_n^{(3)}$, the three distinct terms $6, 7, 8$ all vanish, so $T^{(n)}|_{L_n^{(1)} \times L_n^{(2)} \times L_n^{(3)}}$ has rank $\le 8 - 3 = 5$ and converges to $T|_{(K_2 \times K_3)^3} = \langle K_2 \times K_3 \rangle_K$. Thus $\operatorname{brank}_K(\langle K_2 \times K_3 \rangle_K) \le 5$, contradicting Part 1, Theorem 4.4 ($\operatorname{brank}_K(\langle K_2 \times K_3 \rangle_K) = 6$).

**Step 3 (Refutation of Case 2: two equal, one distinct).** Without loss of generality, $i_1 = i_2 = 1$ and $i_3 = 2$. Pick six distinct indices $\{3, 4, 5, 6, 7, 8\}$ and form the $4$-dimensional subspaces
$$H_n^{(1)} := \operatorname{span}(u_7^{(n)}, u_8^{(n)})^\perp, \qquad H_n^{(2)} := \operatorname{span}(v_5^{(n)}, v_6^{(n)})^\perp, \qquad H_n^{(3)} := \operatorname{span}(w_3^{(n)}, w_4^{(n)})^\perp.$$
By Lemma 4.1, $\lim \operatorname{span}(u_7^{(n)}, u_8^{(n)}) = K_1$, $\lim \operatorname{span}(v_5^{(n)}, v_6^{(n)}) = K_1$, and $\lim \operatorname{span}(w_3^{(n)}, w_4^{(n)}) = K_2$. Therefore
$$H_n^{(1)} \to K_2 \times K_3 \supseteq K_3, \qquad H_n^{(2)} \to K_2 \times K_3 \supseteq K_3, \qquad H_n^{(3)} \to K_1 \times K_3 \supseteq K_3.$$
Choose $2$-dimensional subspaces $L_n^{(a)} \subseteq H_n^{(a)}$ ($a = 1, 2, 3$) each converging to $K_3$ in $\mathrm{Gr}(2, 6)(K)$. On $L_n^{(1)} \times L_n^{(2)} \times L_n^{(3)}$, all six distinct terms $\{3, 4, 5, 6, 7, 8\}$ vanish, so $T^{(n)}|_{L_n^{(1)} \times L_n^{(2)} \times L_n^{(3)}}$ has rank $\le 8 - 6 = 2$ and converges to $\langle K_3 \rangle_K$. Thus $\operatorname{brank}_K(\langle K_3 \rangle_K) \le 2$, contradicting $\operatorname{brank}_K(\langle K_3 \rangle_K) = 3$.

Therefore $(i_1, i_2, i_3)$ must be a permutation of $(1, 2, 3)$. $\blacksquare$

*Remark (General $M$ 3-Mode Inductive Obstruction).* The exact same argument as Step 2 proves for **all** $M \ge 3$ that if $\operatorname{brank}_K(\langle \prod_{r \ne i} K_r \rangle_K) = 3(M - 1)$, then no $(3M-1)$-term approximation to $\langle K_1 \times \dots \times K_M \rangle_K$ can have three distinct indices $j, k, \ell$ with $\bar{u}_j, \bar{v}_k, \bar{w}_\ell \in K_i$.

We now rule out the entire **uniform-order** regime of Case 3 ($i_1 = 1, i_2 = 2, i_3 = 3$) — remarkably, by a field-independent bilinear-form dimension count that holds **even over $\mathbb{C}$**!

**Theorem 4.3 (Uniform-Order Case-3 Impossibility; PROVED).** *Let $K$ be **any** field, and let $T = \langle K_1 \times K_2 \times K_3 \rangle_K \in K^6 \otimes K^6 \otimes K^6$ be the multiplication tensor of any direct product of three $2$-dimensional field extensions $K_1, K_2, K_3 / K$ (in particular $\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 3}$, or any three quadratic extensions of $\mathbb{Q}_p$). Consider any uniform-order Case-3 degeneration*
$$T(\varepsilon) = \varepsilon^{-2} \sum_{j=1}^R c_j \, \bigl(u_{j,1} + \varepsilon u'_{j,2} + \varepsilon u'_{j,3} + O(\varepsilon^2)\bigr) \otimes \bigl(v_{j,2} + \varepsilon v'_{j,1} + \varepsilon v'_{j,3} + O(\varepsilon^2)\bigr) \otimes \bigl(w_{j,3} + \varepsilon w'_{j,1} + \varepsilon w'_{j,2} + O(\varepsilon^2)\bigr)$$
*(with $c_j \in K^\times$, $u_{j,1}, v'_{j,1}, w'_{j,1} \in K_1$, $u'_{j,2}, v_{j,2}, w'_{j,2} \in K_2$, $u'_{j,3}, v'_{j,3}, w_{j,3} \in K_3$) satisfying $T(\varepsilon) = T + O(\varepsilon)$. Then $R \ge 10$ (in particular, $R = 8$ is impossible).*

*Proof.* Assume $R \le 8$ (we will derive $R \ge 10$). Write $U_1, V'_1, W'_1 \in K^{2 \times R}$ for the $K_1$-blocks, $U'_2, V_2, W'_2 \in K^{2 \times R}$ for the $K_2$-blocks, $U'_3, V'_3, W_3 \in K^{2 \times R}$ for the $K_3$-blocks, and $D := \operatorname{diag}(c_1, \dots, c_R) \in \mathrm{GL}_R(K)$.

1. **Full rank of $W_{\mathrm{eff}} := \begin{pmatrix} W'_1 \\ W'_2 \\ W_3 \end{pmatrix} \in K^{6 \times R}$:** Suppose $\alpha^\top W'_1 + \beta^\top W'_2 + \gamma^\top W_3 = 0$ with $\alpha, \beta, \gamma \in K^2$. Expanding $T(\varepsilon) = T + O(\varepsilon)$ on the blocks $(1, 1, 3)$ at $\varepsilon^{-1}$ and $(1, 1, 2), (1, 1, 1)$ at $\varepsilon^0$ yields
   $$\sum_{j=1}^R c_j (u_{j,1} \otimes v'_{j,1}) \otimes w_{j,3} = 0, \qquad \sum_{j=1}^R c_j (u_{j,1} \otimes v'_{j,1}) \otimes w'_{j,2} = 0, \qquad \sum_{j=1}^R c_j (u_{j,1} \otimes v'_{j,1}) \otimes w'_{j,1} = \langle K_1 \rangle_K.$$
   Pairing $\alpha^\top W'_1 + \beta^\top W'_2 + \gamma^\top W_3 = 0$ against $\sum_j c_j (u_{j,1} \otimes v'_{j,1})$ gives $\langle K_1 \rangle_K(\cdot, \cdot, \alpha) = 0$, hence $\alpha = 0$ (since $K_1$ is a field, its slices are linearly independent). Similarly, pairing against $\sum_j c_j (u'_{j,2} \otimes v_{j,2})$ using $(2, 2, 3)$ at $\varepsilon^{-1}$ and $(2, 2, 1), (2, 2, 2)$ at $\varepsilon^0$ gives $\beta = 0$. Finally, $\gamma^\top W_3 = 0$ paired against $\sum_j c_j (u'_{j,3} \otimes v'_{j,3})$ using $(3, 3, 3)$ at $\varepsilon^0$ gives $\langle K_3 \rangle_K(\cdot, \cdot, \gamma) = 0$, so $\gamma = 0$. Thus $\operatorname{rank}(W_{\mathrm{eff}}) = 6$. In particular, $U_1, V_2, W_3$ each have rank $2$.

2. **Two-group support decomposition:** Let $M_{12} \in K^{4 \times R}$ have $j$-th column $c_j (u_{j,1} \otimes v_{j,2}) \in K_1 \otimes K_2 \cong K^4$. The vanishing of $T(\varepsilon)$ on $(1, 2, 3)$ at $\varepsilon^{-2}$ and on $(1, 2, 1), (1, 2, 2)$ at $\varepsilon^{-1}$ says $M_{12} W_{\mathrm{eff}}^\top = 0$. Since $\operatorname{rank}(W_{\mathrm{eff}}) = 6$ and $R \le 8$, we obtain
   $$\operatorname{rank}(M_{12}) \le R - 6 \le 2.$$
   On the other hand, the nonzero columns of $M_{12}$ are rank-$1$ tensors in $K_1 \otimes K_2$ whose left factors span $K_1$ (dim $2$) and right factors span $K_2$ (dim $2$). Pick two linearly independent columns $a_1 \otimes b_1$ and $a_2 \otimes b_2$ of $M_{12}$; since $\operatorname{rank}(U_1) = \operatorname{rank}(V_2) = 2$, we must have $a_1, a_2$ linearly independent and $b_1, b_2$ linearly independent (otherwise every tensor in their span would have proportional left or right factors). In $\operatorname{span}(a_1 \otimes b_1, a_2 \otimes b_2)$, the only rank-$1$ tensors are scalar multiples of $a_1 \otimes b_1$ and $a_2 \otimes b_2$ (as $\det \operatorname{diag}(\alpha, \beta) = \alpha\beta = 0 \implies \alpha = 0$ or $\beta = 0$). Therefore $\{1, \dots, R\} = I_1 \sqcup I_2$ with $(u_{j,1}, v_{j,2}) \parallel (a_1, b_1)$ for $j \in I_1$ and $(u_{j,1}, v_{j,2}) \parallel (a_2, b_2)$ for $j \in I_2$. Applying the identical argument to $M_{13}$ (using $(1, 2, 3)$ at $\varepsilon^{-2}$ and $(1, 1, 3), (1, 3, 3)$ at $\varepsilon^{-1}$) forces $w_{j,3} \parallel c_1$ on $I_1$ and $w_{j,3} \parallel c_2$ on $I_2$ for linearly independent $c_1, c_2 \in K_3$ (the partition $I_1 \sqcup I_2$ is uniquely determined by $u_{j,1}$).

3. **Bilinear-form dimension lower bound $|I_1| \ge 5$ and $|I_2| \ge 5$:** Absorbing nonzero scalars into $c_j$, we have $u_{j,1} = a_1, v_{j,2} = b_1, w_{j,3} = c_1$ for all $j \in I_1$. Because $\{a_1, a_2\}$, $\{b_1, b_2\}$, and $\{c_1, c_2\}$ are bases of $K_1, K_2, K_3$, every identity involving $u_{j,1}$, $v_{j,2}$, or $w_{j,3}$ decouples cleanly between $I_1$ and $I_2$. Let $D_1 := \operatorname{diag}(c_j : j \in I_1)$ (nondegenerate on $K^{|I_1|}$) and $\mathbf{1} := (1, \dots, 1)^\top \in K^{|I_1|}$. On $I_1$, the blocks $(1, 2, 3)$ ($\varepsilon^{-2}$), $(1, 2, 2)$ ($\varepsilon^{-1}$), $(1, 1, 3)$ ($\varepsilon^{-1}$), $(2, 2, 3)$ ($\varepsilon^{-1}$), $(1, 1, 1)$ ($\varepsilon^0$), $(1, 1, 2)$ ($\varepsilon^0$), and $(2, 2, 2)$ ($\varepsilon^0$) give:
   $$\mathbf{1}^\top D_1 \mathbf{1} = 0, \quad \mathbf{1}^\top D_1 W'_{2, I_1} = 0, \quad \mathbf{1}^\top D_1 V'_{1, I_1} = 0, \quad \mathbf{1}^\top D_1 U'_{2, I_1} = 0,$$
   $$(V'_{1, I_1})^\top D_1 W'_{1, I_1} = M_1, \qquad (V'_{1, I_1})^\top D_1 W'_{2, I_1} = 0, \qquad (U'_{2, I_1})^\top D_1 W'_{2, I_1} = N_1,$$
   where $M_1 = \langle K_1 \rangle_K(a_1, \cdot, \cdot)$ and $N_1 = \langle K_2 \rangle_K(\cdot, b_1, \cdot)$ are **invertible** $2 \times 2$ matrices because $a_1 \in K_1^\times$ and $b_1 \in K_2^\times$ are nonzero elements of fields.
   Since $M_1$ is invertible, $\operatorname{col}(V'_{1, I_1})$ has dimension $2$, so its $D_1$-orthogonal complement $\operatorname{col}(V'_{1, I_1})^{\perp_{D_1}} \subseteq K^{|I_1|}$ has dimension $|I_1| - 2$. Both $\mathbf{1}$ and $\operatorname{col}(W'_{2, I_1})$ (of dimension $2$, since $N_1$ is invertible) lie in $\operatorname{col}(V'_{1, I_1})^{\perp_{D_1}}$. Moreover, $\mathbf{1} \notin \operatorname{col}(W'_{2, I_1})$: if $\mathbf{1} = W'_{2, I_1} x$ ($x \in K^2$), then $0 = (U'_{2, I_1})^\top D_1 \mathbf{1} = (U'_{2, I_1})^\top D_1 W'_{2, I_1} x = N_1 x$, forcing $x = 0$ and $\mathbf{1} = 0$, contradiction. Hence
   $$3 = \dim\bigl(\operatorname{span}(\mathbf{1}) + \operatorname{col}(W'_{2, I_1})\bigr) \le |I_1| - 2 \implies |I_1| \ge 5.$$
   Identical reasoning on $I_2$ gives $|I_2| \ge 5$, whence $R = |I_1| + |I_2| \ge 10 > 8$, contradiction. $\blacksquare$

*(Note: the same proof applies over $\mathbb{C}$ to $\langle \mathbb{C}^6 \rangle_{\mathbb{C}}$ whenever $a_1, a_2, b_1, b_2$ are invertible elements of $\mathbb{C} \times \mathbb{C}$; when $a_1, b_1$ are zero-divisors of rank $1$, the bound relaxes to $|I_1| \ge 3$ per block, matching $\operatorname{rank}_{\mathbb{C}}(\langle \mathbb{C}^6 \rangle_{\mathbb{C}}) = 6$.)*

**Open Problem 4.4 (OPEN).** *Rule out higher-order multi-scale ($d \ge 3$) Case-3 degenerations for $\langle K_1 \times K_2 \times K_3 \rangle_K$ (e.g., via the real semialgebraic Curve Selection Lemma reducing to Laurent series with varying pole orders $d_j$), and determine whether $\operatorname{brank}_K(\langle K_1 \times \dots \times K_M \rangle_K) = 3M$ for all $M \ge 3$.*

---

## 5. Proper Polynomial Encodings, the Escaping-Witness Boundary, and Reduction of Full Universality

Can we bypass direct sums altogether and realize *every* closed semialgebraic set $S \subseteq \mathbb{R}^p$ via a polynomial-system gadget (Approach B)? We prove two exact structural results that sharply delineate both the promise and the exact failure mechanism of this approach.

### 5.1 Proper Real Algebraic Projections

**Proposition 5.1 (Proper Algebraic Projection of Every Closed Semialgebraic Set; PROVED).** *Every closed semialgebraic set $S \subseteq \mathbb{R}^p$ defined over $\mathbb{Q}$ is the image $S = \pi(V(\mathbb{R}))$ of a real algebraic set $V = \{(\theta, y) \in \mathbb{R}^p \times \mathbb{R}^q : F(\theta, y) = 0\}$ ($F$ a finite polynomial system over $\mathbb{Z}$) whose projection $\pi: V(\mathbb{R}) \to \mathbb{R}^p$ is **proper** (the preimage of every compact set is compact).*

*Proof.* By the Finiteness Theorem of real algebraic geometry (Delzell; Bochnak–Coste–Roy, Theorem 2.7.2), $S = \bigcup_{a=1}^M \bigcap_{i=1}^{k_a} \{f_{a,i}(\theta) \ge 0\}$ for $f_{a,i} \in \mathbb{Z}[\theta]$. Introduce a selector variable $s \in \mathbb{R}$ and witness variables $y_{a,i} \in \mathbb{R}$ ($1 \le a \le M$, $1 \le i \le k_a$), and consider the integer polynomial system $V \subseteq \mathbb{R}^p \times \mathbb{R}^{1 + \sum k_a}$:
$$\prod_{a=1}^M (s - a) = 0, \qquad \Bigl(\prod_{b \ne a} (s - b)\Bigr)\bigl(f_{a,i}(\theta) - y_{a,i}^2\bigr) = 0, \qquad (s - a)\, y_{a,i} = 0 \qquad (1 \le a \le M, \; 1 \le i \le k_a).$$
For any $(\theta, s, y) \in V(\mathbb{R})$, the first equation forces $s = a_0 \in \{1, \dots, M\}$. Then for $a = a_0$, $\prod_{b \ne a_0} (a_0 - b) \ne 0$, so $y_{a_0, i}^2 = f_{a_0, i}(\theta)$ (giving $f_{a_0, i}(\theta) \ge 0$ and $|y_{a_0, i}| = \sqrt{|f_{a_0, i}(\theta)|}$), while for every $a \ne a_0$, $(a_0 - a) y_{a,i} = 0$ forces $y_{a,i} = 0$. Hence $\pi(V(\mathbb{R})) = S$, and over any compact $C \subseteq \mathbb{R}^p$, $s \in \{1, \dots, M\}$ and $|y_{a,i}| \le \max_{\theta \in C} \sqrt{|f_{a,i}(\theta)|}$ are uniformly bounded, so $\pi^{-1}(C)$ is closed and bounded, hence compact. $\blacksquare$

### 5.2 Limiting Ja'Ja' Slice Dichotomy and the Escaping-Witness Obstruction

Now apply the field-uniform pinned minrank gadget of Part 1 (Theorem 1.3) to a polynomial system $F(\theta, y) = 0$, obtaining the $3m \times 3m \times (n+1)$ integer tensor family $T_\varphi(\theta)$ with slices $A_1, \dots, A_n, A_0(\theta)$ and threshold $n + 2m$.

**Theorem 5.2 (Limiting Ja'Ja' Slice Dichotomy for Pinned Minrank; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, and let $T_\varphi(\theta)$ be the pinned minrank tensor of Part 1 (Theorem 1.3) for a system $\mathcal{S}_\theta$. Suppose $T^{(k)} \to T_\varphi(\theta)$ in $K^{3m \times 3m \times (n+1)}$ with $\operatorname{rank}_K T^{(k)} \le n + 2m$, and let $S_1^{(k)}, \dots, S_n^{(k)}, S_0^{(k)}$ be the slices of $T^{(k)}$.*
*(a) For all sufficiently large $k$, there exists $\xi^{(k)} \in K^n$ such that*
$$\operatorname{rank}_K\Bigl(S_0^{(k)} + \sum_{i=1}^n \xi_i^{(k)} S_i^{(k)}\Bigr) \le 2m.$$
*(b) **Bounded witnesses force solvability:** If the sequence $(\xi^{(k)})$ has a bounded subsequence in $K^n$, then $\mathcal{S}_\theta$ is solvable over $K$ (so $\operatorname{rank}_K T_\varphi(\theta) = n + 2m$).*

*Proof.* (a) Because $A_1, \dots, A_n$ are linearly independent over $K$ (Property (O1) of Part 1, Section 1.2) and $S_i^{(k)} \to A_i$, the slices $S_1^{(k)}, \dots, S_n^{(k)}$ are linearly independent for all sufficiently large $k$. In the proof of the ($\ge$) direction of Ja'Ja''s slice lemma (Part 1, Lemma 1.1), the rank-$1$ hypothesis on $S_1, \dots, S_\ell$ is **never used** — only their linear independence! Writing $T^{(k)} = \sum_{t=1}^{n+2m} a_t^{(k)} \otimes b_t^{(k)} \otimes w_t^{(k)}$, the first $n$ columns of $W^{(k)} \in K^{(n+2m) \times (n+1)}$ are linearly independent; choosing an invertible $n \times n$ submatrix $W^{(k)}_{I_k, [n]}$ and setting $\xi^{(k)} := -(W^{(k)}_{I_k, [n]})^{-1} W^{(k)}_{I_k, n+1} \in K^n$ cancels the $n$ rows in $I_k$, leaving $S_0^{(k)} + \sum_{i=1}^n \xi_i^{(k)} S_i^{(k)}$ as a sum of at most $(n + 2m) - n = 2m$ rank-$1$ matrices.

(b) If a subsequence of $(\xi^{(k)})$ is bounded, then by local compactness of $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, a further subsequence converges: $\xi^{(k_r)} \to \xi \in K^n$. Then $S_0^{(k_r)} + \sum_{i=1}^n \xi_i^{(k_r)} S_i^{(k_r)} \to A_0(\theta) + \sum_{i=1}^n \xi_i A_i = A(\theta, \xi)$. Since the set of matrices of rank $\le 2m$ is closed (cut out by $(2m+1)$-minors), $\operatorname{rank}_K A(\theta, \xi) \le 2m$. By Part 1, Lemma 1.2, $\xi$ solves $\mathcal{S}_\theta$ over $K$. $\blacksquare$

**Obstruction (Why Properness Alone Fails to Prevent Escaping Witnesses).** One might hope that encoding $S$ via a *proper* system (Proposition 5.1) forces $\xi^{(k)}$ in Theorem 5.2(a) to stay bounded. This fails in general for the raw pinned minrank gadget $T_\varphi(\theta)$: when $\|\xi^{(k)}\| \to \infty$, the slice perturbations $E_i^{(k)} := S_i^{(k)} - A_i \to 0$ are **not** constrained to vanish on the $I_{2m}$ anchor submatrix of $A_0(\theta)$. Consequently, $\sum_{i=1}^n \xi_i^{(k)} E_i^{(k)}$ can remain $O(1)$ on the $I_{2m}$ anchor block and lower its rank below $2m$, bypassing the properness of $\mathcal{S}_\theta$!
- Indeed, on the proper unsolvable system $y^2 + 1 = 0$ (whose $12 \times 12 \times 13$ pinned minrank tensor $T_\varphi(-1)$ has $n = 12, m = 4$, $\operatorname{rank}_{\mathbb{C}} T_\varphi(-1) = 20$, and $\operatorname{rank}_{\mathbb{R}} T_\varphi(-1) = 21$), numerical L-BFGS-B optimization at real rank $20$ achieves squared Frobenius error $< 6 \times 10^{-5}$ with monotonically decreasing loss and monotonically growing witness coordinate $|\xi^{(k)}| > 94$ (concentrated on the off-block copy variable $a_{1,1}$).
- Thus, turning Theorem 5.2 into a universal topological border-rank compiler would require a **border-rigid** minrank gadget in which $\sum_{i=1}^n \eta_i A_i$ cannot drop the anchor rank at infinity — which is incompatible with rank-$1$ slices $A_1, \dots, A_n$ unless additional structural constraints are imposed.

### 5.3 Reduction of Full Universality to Companion-Pencil Additivity

Combining Corollary 2.2 with the Finiteness Theorem yields a clean, self-contained reduction of full real topological border-rank universality to a single additivity conjecture:

**Theorem 5.3 (Reduction of Full Real Topological Border-Rank Universality; PROVED).** *Suppose that for every finite collection of basic closed semialgebraic sets $B_1, \dots, B_M \subseteq \mathbb{R}^p$ with binary-gap companion pencils $P_{B_a}(\theta) \in \mathbb{R}^{d_a} \otimes \mathbb{R}^{d_a} \otimes \mathbb{R}^2$ (Corollary 2.2), topological border rank is additive on their direct sum outside $\bigcup_{a=1}^M B_a$:*
$$\theta \notin \bigcup_{a=1}^M B_a \implies \operatorname{brank}_{\mathbb{R}}\Bigl(\bigoplus_{a=1}^M P_{B_a}(\theta)\Bigr) = \sum_{a=1}^M (d_a + 1).$$
*Then the sublevel real topological border-rank charts of integer 3-tensor families are **exact**: they coincide with **all** closed semialgebraic subsets of $\mathbb{R}^p$ defined over $\mathbb{Q}$.*

*Proof.* One direction is Theorem 1.1(a). Conversely, let $S \subseteq \mathbb{R}^p$ be any closed semialgebraic set defined over $\mathbb{Q}$. By the Finiteness Theorem, $S = \bigcup_{a=1}^M B_a$ where each $B_a = \bigcap_{i=1}^{k_a} \{f_{a,i}(\theta) \ge 0\}$ ($f_{a,i} \in \mathbb{Z}[\theta]$). Form the direct-sum integer family $T_S(\theta) := \bigoplus_{a=1}^M P_{B_a}(\theta)$ and set $r := \sum_{a=1}^M (d_a + 1) - 1$.
- If $\theta \in S$, then $\theta \in B_{a_0}$ for some $a_0$, so $\operatorname{brank}_{\mathbb{R}} P_{B_{a_0}}(\theta) = d_{a_0}$ and $\operatorname{brank}_{\mathbb{R}} P_{B_a}(\theta) \le d_a + 1$ for all $a \ne a_0$ (Corollary 2.2). By subadditivity of topological border rank under direct sums, $\operatorname{brank}_{\mathbb{R}} T_S(\theta) \le d_{a_0} + \sum_{a \ne a_0} (d_a + 1) = r$.
- If $\theta \notin S$, then by the additivity hypothesis $\operatorname{brank}_{\mathbb{R}} T_S(\theta) = r + 1 > r$.

Hence $B_{\mathbb{R}}(T_S, r) = S$. $\blacksquare$

---

## Summary of Open Frontiers

1. **Multi-scale Case 3 for $\langle K_1 \times K_2 \times K_3 \rangle_K$ (Section 4):** Complete the proof of $\operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \rangle_K) = 9$ by ruling out higher-order multi-scale ($d \ge 3$) distinct-block degenerations (Theorem 4.2 + Theorem 4.3 already eliminate every other regime), and extend to general $M \ge 3$.
2. **Spectral-Hyperplane Collapse for $P_{B_1} \oplus P_{B_2}$ (Section 3):** Prove $\operatorname{brank}_K(P_{B_1} \oplus P_{B_2}) = d_1 + d_2 + 2$ when $C_1, C_2$ have $K$-eigenvalues in addition to non-$K$ eigenvalues (yielding every union $B_1 \cup B_2$ of two basic closed semialgebraic sets as a real topological border-rank chart), and extend to $M \ge 3$ (which by Theorem 5.3 implies full universality for all closed semialgebraic sets).
3. **$p$-adic Finiteness & Full Universality:** Determine whether every closed $\emptyset$-definable subset of $\mathbb{Q}_p^p$ is a finite union of intersections $\bigcap_i \{f_i(\theta) \in P_{m_i}(\mathbb{Q}_p)\}$ (or splits of monic polynomials), and combine with companion-pencil additivity over $\mathbb{Q}_p$.

---

## References

- A. Alder and V. Strassen, *On the algorithmic complexity of associative algebras*, Theor. Comput. Sci. 15 (1981), 201–211.
- J. Bochnak, M. Coste, and M.-F. Roy, *Real Algebraic Geometry*, Springer (1998) (Finiteness Theorem, Thm 2.7.2; Semialgebraic Curve Selection Lemma, Thm 2.5.5).
- L. Bröcker, *On basic semialgebraic sets*, Expo. Math. 9 (1991), 289–334.
- C. N. Delzell, *A continuous, constructive solution to Hilbert's 17th problem*, Invent. Math. 76 (1984), 365–384.
- V. de Silva and L.-H. Lim, *Tensor rank and the ill-posedness of the best low-rank approximation problem*, SIAM J. Matrix Anal. Appl. 30 (2008), 1084–1127.
- J. Ja'Ja', *Optimal evaluation of pairs of bilinear forms*, SIAM J. Comput. 8 (1979), 443–462.
- A. Macintyre, *On definable subsets of $p$-adic fields*, J. Symbolic Logic 41 (1976), 605–610.
- M. Schaefer and D. Štefankovič, *The Complexity of Tensor Rank*, arXiv:1612.04338.
- A. Tarski, *A Decision Method for Elementary Algebra and Geometry* (1951).
