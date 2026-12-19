# Unconditional Pairwise Basic-Closed Semialgebraic Union Universality via Commutator-Trace Obstructions, and Degenerate Limiting-Span Exclusions at $M = 4$

## Abstract

We resolve the **Diagonal Mixed-Spectrum Additivity Conjecture** (Part 6, Open Problem 2.8) unconditionally in full generality over every locally compact field $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, establishing **Unconditional Pairwise Basic-Closed Semialgebraic Union Universality** ($B_1 \cup B_2$ for arbitrary complexities $k_1, k_2 \ge 1$), and advance the degenerate low-dimensional limiting-span frontier for $\langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$ at $r = 11$.

1. **Commutator-Trace Obstruction, Full Diagonal Mixed-Spectrum Additivity, and Unconditional Pairwise Basic-Closed Union Universality (Section 1; ALL PROVED UNCONDITIONALLY):**
   - **Commutator-Trace Obstruction for Mode-$3$-Collapsed Approximations (Theorem 1.1; PROVED):** For any $r \ge 0$, $m \ge 2$ ($M := r + m$), and any $D_2 \in K^{m \times m}$ with at least two distinct eigenvalues in $\bar{K}$, no rank-$(M + 1)$ sequence $A^{(n)} = \sum_{j=1}^{M+1} u_j^{(n)} \otimes v_j^{(n)} \otimes (1, \epsilon_j^{(n)}, \delta_j^{(n)})$ with $\epsilon_j^{(n)}, \delta_j^{(n)} \to 0$ can converge to $(a_1 I_r) \oplus (a_2 I_m + b_2 D_2)$. The proof reduces the sequence via an exact rank-$1$ complementary projection $I_{M+1} - H_n = p_n q_n^\top$ to a commuting-limit pair $(B_n, C_n)$ whose exact rank-$\le 2$ commutator satisfies $\lim_{n \to \infty} \operatorname{Tr}([B_n, C_n]^2) = \frac{m+1}{2} F(t) \neq 0$ for a Zariski-generic shift $t \in K$ — completely bypassing the $2$-plane duality obstruction at $r_1 \ge 3$ (Part 6, Proposition 2.7).
   - **Full Grassmannian Closure and Coupled Hyperplane Closure (Theorem 1.2 & Lemma 1.3; PROVED):** Combining Theorem 1.1 with Dual-Basis Mode-$2$ Rank-$1$ Collapse proves $\operatorname{brank}_K(S) \ge N + 1$ for **all** $r_1, r_2 \ge 0$, **all** $s_1, s_2 \ge 2$, arbitrary diagonal $\Lambda_1, \Lambda_2$, arbitrary (reducible or irreducible) $K$-root-free $C_1^{\mathrm{rf}}, C_2^{\mathrm{rf}}$, and any hyperplane $H_1 \in \mathrm{Gr}(s_1 - 1, s_1)(K)$ — as well as $\operatorname{brank}_K(T|_{\bar{u}_0^\perp}) \ge N + 1$ for every coupled vector $\bar{u}_0 = (0, x_1, 0, x_2)$ ($x_1, x_2 \neq 0$).
   - **Full Diagonal Mixed-Spectrum Additivity (Theorem 1.4; PROVED):** Unconditionally over $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, for all $r_1, r_2 \ge 0$, all $s_1, s_2 \ge 2$, all diagonal $\Lambda_1, \Lambda_2$, and all $K$-root-free $C_1^{\mathrm{rf}}, C_2^{\mathrm{rf}}$,
     $$\operatorname{brank}_K\Bigl(\bigl(I_{r_1 + s_1}, \operatorname{diag}(\Lambda_1, C_1^{\mathrm{rf}})\bigr) \oplus \bigl(I_{r_2 + s_2}, \operatorname{diag}(\Lambda_2, C_2^{\mathrm{rf}})\bigr)\Bigr) = r_1 + s_1 + r_2 + s_2 + 2.$$
   - **Unconditional Pairwise Basic-Closed Semialgebraic Union Universality (Theorem 1.5 & Corollary 1.6; PROVED):** By Part 6 (Theorem 2.6), **every** union $B_1 \cup B_2$ of two arbitrary basic closed semialgebraic sets $B_1 = \bigcap_{i=1}^{k_1} \{f_i \ge 0\}$ and $B_2 = \bigcap_{j=1}^{k_2} \{g_j \ge 0\}$ in $\mathbb{R}^p$ (and every union of two $P_2(\mathbb{Q}_p)$-basic closed sets in $\mathbb{Q}_p^p$) of **arbitrary** complexities $k_1, k_2 \ge 1$ is an exact topological border-rank chart of format $(2k_1 + 2k_2) \times (2k_1 + 2k_2) \times 4$ with threshold $\operatorname{brank}_K \le 2k_1 + 2k_2 + 1$.

2. **Degenerate Low-Dimensional Limiting-Span Exclusions at $M = 4$ (Section 2; PROVED for generic Type-$4$ regardless of $(V_2, V_3)$, single-line block-support exclusion, and Johnson-graph elimination of invertible-line collapse; remaining narrow frontier isolated as OPEN):**
   - **Universal Generic Type-$4$ Elimination Regardless of $V_2, V_3$ (Theorem 2.1; PROVED):** No rank-$11$ approximation $T^{(n)} \to \langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$ can have a Type-$4$ mode $V_1 = K_1 \oplus K_2$ with $|A_1^{(1)}|, |A_2^{(1)}| \ge 3$ and at least one block having $\ge 2$ limiting vectors outside every $1$-dimensional line — regardless of $V_2$ and $V_3$.
   - **Single-Line Block-Support Exclusion (Proposition 2.2; PROVED):** If a mode has Type-$1$ collapse $\bar{w}_j = w_0 \in K_a \setminus \{0\}$ (support size $1$), neither of the other two modes can contain a spanning pair in $K_a$.
   - **Johnson-Graph Elimination of Invertible-Line / Support-$4$ Collapse (Theorem 2.3; PROVED):** Using the connectivity of the Johnson graph $J(11, 5)$ and the Universal Disjoint $5$-Vector Pairing Theorem, no rank-$11$ approximation can have mode $1$ with $\ge 7$ support-$4$ limiting vectors and $|A_a^{(1)}| \le 1$ for all $a$ (in particular, **any** support-$4$ Type-$1$ single-line collapse $V_1 = K u_0$) together with mode $2$ satisfying $|A_a^{(2)}| \le 1$ for all $a$ (in particular, any Type-$1$ mode with support size $\ge 2$ or any Type-$2\mathrm{b}$ mode with at most one vector per block) — regardless of mode $3$. The same argument eliminates $(1\text{-invertible}, 2\mathrm{a}\text{ on } K_a, V_3)$ whenever $|A_a^{(3)}| \le 1$.

---

## Master Status Table

| # | Result | Status |
|---|---|---|
| 1.1 | Commutator-Trace Obstruction for mode-$3$-collapsed rank-$(M+1)$ approximations to $(a_1 I_r) \oplus (a_2 I_m + b_2 D_2)$ over $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ | **PROVED** |
| 1.2 | Full Unconditional Grassmannian Closure $\operatorname{brank}_K(S) \ge N + 1$ for **all** $r_1, r_2 \ge 0$, **all** $s_1, s_2 \ge 2$, arbitrary diagonal $\Lambda_1, \Lambda_2$, and arbitrary $K$-root-free $C_1^{\mathrm{rf}}, C_2^{\mathrm{rf}}$ | **PROVED** |
| 1.3 | Coupled Hyperplane Closure Lemma $\operatorname{brank}_K(T|_{\bar{u}_0^\perp}) \ge N + 1$ for all $\bar{u}_0 = (0, x_1, 0, x_2)$ with $x_1, x_2 \neq 0$ | **PROVED** |
| 1.4 | **Full Diagonal Mixed-Spectrum Additivity** (Resolution of Part 6, Open Problem 2.8): $\operatorname{brank}_K((I_{r_1+s_1}, \operatorname{diag}(\Lambda_1, C_1^{\mathrm{rf}})) \oplus (I_{r_2+s_2}, \operatorname{diag}(\Lambda_2, C_2^{\mathrm{rf}}))) = r_1 + s_1 + r_2 + s_2 + 2$ for all $r_1, r_2 \ge 0$, $s_1, s_2 \ge 2$ | **PROVED** |
| 1.5 | **Unconditional Pairwise Basic-Closed Semialgebraic Union Universality ($B_1 \cup B_2$)** over $\mathbb{R}$ and $\mathbb{Q}_p$ for arbitrary complexities $k_1, k_2 \ge 1$ | **PROVED** |
| 1.6 | Explicit corollaries for $H \cup B_2$ ($k_1 = 1$, arbitrary $k_2 \ge 1$) and $B_1 \cup B_2$ ($k_1 = 2$, arbitrary $k_2 \ge 1$) | **PROVED** |
| 2.1 | Universal Generic Type-$4$ Elimination at $M = 4, r = 11$ regardless of $(V_2, V_3)$ | **PROVED** |
| 2.2 | Single-Line Block-Support Exclusion for support-$1$ Type-$1$ collapse | **PROVED** |
| 2.3 | Johnson-Graph Elimination of Support-$4$ Type-$1$ (and $\ge 7$-invertible) Collapse paired with any $|A_a^{(2)}| \le 1$ mode (or Type-$2\mathrm{a}$ with $|A_a^{(3)}| \le 1$) | **PROVED** |
| 2.4 | Full unconditional $\operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K) = 12$ (remaining narrow frontier: support-$\le 3$ Type-$1$, line-concentrated Type-$2\mathrm{a}$/Type-$4$, unspanned Type-$3$) | **OPEN** |

---

## Conventions and Prerequisites

Throughout, $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ is a locally compact field of characteristic $0$, equipped with its standard norm $\|\cdot\|$ (Euclidean on $\mathbb{R}^n$, max norm on $\mathbb{Q}_p^n$), so unit spheres and Grassmannians $\mathrm{Gr}(d, n)(K)$ are compact. We write $P_2(K) := \{x^2 : x \in K\}$ (so $P_2(\mathbb{R}) = [0, \infty)$), and call $C \in K^{s \times s}$ **$K$-root-free** if $\chi_C(\lambda) = \det(\lambda I_s - C)$ has no roots in $K$. Note that because $\operatorname{char}(K) = 0$, every $K$-root-free matrix $C \in K^{s \times s}$ ($s \ge 2$) has at least two distinct eigenvalues in the algebraic closure $\bar{K}$: otherwise $\chi_C(\lambda) = (\lambda - \alpha)^s$ for a single $\alpha \in \bar{K}$, forcing $\alpha = \operatorname{Tr}(C) / s \in K$, a contradiction.

We rely on the following established results from Parts 5 and 6:
- **Universal Non-Invariance of Hyperplanes (Part 6, Lemma 2.1):** For every $s \ge 2$, every $K$-root-free $C \in K^{s \times s}$ (reducible or irreducible), and every hyperplane $H \in \mathrm{Gr}(s - 1, s)(K)$, (1) $H(a^0 I_s + b^0 C)$ has full row rank $s - 1$ for all $(a^0, b^0) \neq (0, 0)$; (2) $\operatorname{rowspace}(H(a I_s + b C)) \subseteq \operatorname{rowspace}(H(a^0 I_s + b^0 C))$ implies $(a, b) \in K(a^0, b^0)$; (3) the $s$ mode-$2$ slices of $(H, H C)$ are linearly independent.
- **Split-Pencil Hyperplane Restriction (Part 6, Lemma 2.2):** For diagonal $\Lambda \in K^{r \times r}$ ($r \ge 1$) and $\bar{u} = (x, y) \in K^r \oplus E$ with $x \neq 0$, restricting $(I_r, \Lambda) \oplus \mathcal{R}$ to $\bar{u}^\perp \times (V_1 \oplus E) \times K^4$ (for an explicit coordinate hyperplane $V_1 \subset K^r$) yields a tensor isomorphic to $(I_{r-1}, \Lambda') \oplus \mathcal{R}$ with $\Lambda'$ diagonal.
- **Jordan-Free Diagonalizable Semialgebraic Encoding (Part 6, Theorem 2.6):** For any $B_1 = \bigcap_{i=1}^{k_1} \{f_i \in P_2(K)\}$ and $B_2 = \bigcap_{j=1}^{k_2} \{g_j \in P_2(K)\}$ ($f_i, g_j \in \mathbb{Z}[\theta]$), the $(2k_1 + 2k_2) \times (2k_1 + 2k_2) \times 4$ integer-polynomial tensor family $T(\theta) := (I_{2k_1}, M_1(\theta)) \oplus (I_{2k_2}, M_2(\theta))$ with $M_1(\theta) := \bigoplus_{i=1}^{k_1} \begin{pmatrix} 0 & f_i \\ f_i^2 & 0 \end{pmatrix}$ and $M_2(\theta) := \bigoplus_{j=1}^{k_2} \begin{pmatrix} 0 & g_j \\ g_j^2 & 0 \end{pmatrix}$ satisfies $\operatorname{brank}_K T(\theta) \le 2k_1 + 2k_2 + 1$ for $\theta \in B_1 \cup B_2$, and is $K$-equivalent to a diagonal mixed-spectrum direct sum with $s_1, s_2 \ge 2$ even for $\theta \notin B_1 \cup B_2$.
- **At $M = 4$:** Codimension-$2$ Containment (Part 5, Theorem 1.1), No $4$-Term Approximation on a $3$-Plane in $K_b \times K_c$ (Part 5, Lemma 1.1a), Universal Block-Avoidance Lemma (Part 6, Lemma 1.1), and Universal Disjoint $5$-Vector Pairing Theorem (Part 6, Theorem 1.3).

---

## 1. Commutator-Trace Obstructions, Full Diagonal Mixed-Spectrum Additivity, and Pairwise Basic-Closed Union Universality

### 1.1 The Commutator-Trace Obstruction for Mode-$3$-Collapsed Approximations

The key mechanism overcoming the $r_1 \ge 3$ duality obstruction of Part 6 (Proposition 2.7) is a purely algebraic noncommutativity obstruction: when a rank-$(M + 1)$ approximation to a direct sum of an $r \times r$ identity slice and an $m \times m$ non-scalar pencil ($M = r + m$) has all $M + 1$ mode-$3$ vectors collapsing to $(1, 0, 0)$, normalizing by a Zariski-generic invertible slice produces a commuting-limit pair $(B_n, C_n)$ obtained from two $o(1)$ diagonal matrices via a single **rank-$1$ complementary projection** $I_{M+1} - H_n = p_n q_n^\top$. Its exact commutator has rank at most $2$, and the limit of $\operatorname{Tr}([B_n, C_n]^2)$ is completely determined by the characteristic polynomial of $s_1 B_n + s_2 C_n$ — yielding a nonzero invariant that contradicts commutativity of the limit.

**Theorem 1.1 (Commutator-Trace Obstruction; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, let $r \ge 0$ and $m \ge 2$ with $M := r + m$, and let $D_2 \in K^{m \times m}$ be any matrix having at least two distinct eigenvalues in $\bar{K}$. Consider the $M \times M \times 3$ tensor*
$$A := (a_1 I_r) \oplus (a_2 I_m + b_2 D_2).$$
*Then there does **not** exist a sequence of rank-$(M + 1)$ tensors*
$$A^{(n)} = \sum_{j=1}^{M+1} u_j^{(n)} \otimes v_j^{(n)} \otimes (1, \epsilon_j^{(n)}, \delta_j^{(n)}) \longrightarrow A$$
*such that $\epsilon_j^{(n)} \to 0$ and $\delta_j^{(n)} \to 0$ as $n \to \infty$ for all $j = 1, \dots, M + 1$.*

*Proof.* Suppose for contradiction that such a sequence exists. Let $U_n, V_n \in K^{M \times (M+1)}$ have columns $u_j^{(n)}, v_j^{(n)}$, and set $D_\epsilon^{(n)} := \operatorname{diag}(\epsilon_1^{(n)}, \dots, \epsilon_{M+1}^{(n)}) \to 0_{M+1}$ and $D_\delta^{(n)} := \operatorname{diag}(\delta_1^{(n)}, \dots, \delta_{M+1}^{(n)}) \to 0_{M+1}$. Then the three mode-$3$ slices of $A^{(n)}$ satisfy
$$U_n V_n^\top \longrightarrow \begin{pmatrix} I_r & 0 \\ 0 & 0_m \end{pmatrix}, \qquad U_n D_\epsilon^{(n)} V_n^\top \longrightarrow \begin{pmatrix} 0_r & 0 \\ 0 & I_m \end{pmatrix}, \qquad U_n D_\delta^{(n)} V_n^\top \longrightarrow \begin{pmatrix} 0_r & 0 \\ 0 & D_2 \end{pmatrix}.$$

**Step 1 (Choice of a generic spectral shift $t \in K$).** Let $\mu_1, \dots, \mu_m \in \bar{K}$ be the eigenvalues of $D_2$ counted with algebraic multiplicity. Since $D_2$ has at least two distinct eigenvalues in $\bar{K}$, at least one eigenvalue $\mu^* \in \bar{K}$ is nonzero, and its multiplicity $m^*$ satisfies $1 \le m^* < m$. Define the rational function $F(t) \in K(t)$ by
$$\tilde{D}_2(t) := (I_m + t D_2)^{-1} D_2, \qquad F(t) := \operatorname{Tr}\bigl(\tilde{D}_2(t)\bigr)^2 - m \operatorname{Tr}\bigl(\tilde{D}_2(t)^2\bigr).$$
(Note that $\det(I_m + t D_2)$ is not identically zero since its value at $t = 0$ is $1$.) In the formal Laurent expansion of $F(t)$ at $t = -1 / \mu^* \in \bar{K}$ (in powers of $z := 1 + t \mu^*$),
$$\operatorname{Tr}\bigl(\tilde{D}_2(t)\bigr) = \sum_{i=1}^m \frac{\mu_i}{1 + t \mu_i} = \frac{m^* \mu^*}{z} + O(1), \qquad \operatorname{Tr}\bigl(\tilde{D}_2(t)^2\bigr) = \sum_{i=1}^m \frac{\mu_i^2}{(1 + t \mu_i)^2} = \frac{m^* (\mu^*)^2}{z^2} + O(z^{-1}),$$
so the leading term of $F(t)$ at $z = 0$ is
$$F(t) = \frac{m^*(m^* - m)(\mu^*)^2}{z^2} + O(z^{-1}).$$
Since $\operatorname{char}(K) = 0$, $m^* \ge 1$, $m^* - m < 0$, and $\mu^* \neq 0$, we have $m^*(m^* - m)(\mu^*)^2 \neq 0$, so $F(t)$ is a nonzero rational function. Because $K$ is infinite, choose $t \in K$ such that $\det(I_m + t D_2) \neq 0$ and $F(t) \neq 0$. Set $\tau_1 := \operatorname{Tr}(\tilde{D}_2(t))$ and $\tau_2 := \operatorname{Tr}(\tilde{D}_2(t)^2)$, so $\tau_1^2 - m \tau_2 = F(t) \neq 0$.

**Step 2 (Normalization and rank-$1$ complementary projection).** Define
$$M_n := U_n\bigl(I_{M+1} + D_\epsilon^{(n)} + t D_\delta^{(n)}\bigr) V_n^\top \longrightarrow \begin{pmatrix} I_r & 0 \\ 0 & I_m + t D_2 \end{pmatrix} \in \mathrm{GL}_M(K).$$
For all sufficiently large $n$, both $M_n \in \mathrm{GL}_M(K)$ and $I_{M+1} + D_\epsilon^{(n)} + t D_\delta^{(n)} \in \mathrm{GL}_{M+1}(K)$ are invertible. Define
$$Z_n := M_n^{-1} U_n \in K^{M \times (M+1)}, \qquad W_n := \bigl(I_{M+1} + D_\epsilon^{(n)} + t D_\delta^{(n)}\bigr) V_n^\top \in K^{(M+1) \times M},$$
$$D_1^{(n)} := \bigl(D_\epsilon^{(n)} + t D_\delta^{(n)}\bigr)\bigl(I_{M+1} + D_\epsilon^{(n)} + t D_\delta^{(n)}\bigr)^{-1}, \qquad D_2^{(n)} := D_\delta^{(n)}\bigl(I_{M+1} + D_\epsilon^{(n)} + t D_\delta^{(n)}\bigr)^{-1}.$$
Then $D_1^{(n)}, D_2^{(n)}$ are diagonal matrices converging to $0_{M+1}$, $Z_n W_n = I_M$, and the matrices $B_n := Z_n D_1^{(n)} W_n$ and $C_n := Z_n D_2^{(n)} W_n$ satisfy
$$B_n \longrightarrow \begin{pmatrix} 0_r & 0 \\ 0 & I_m \end{pmatrix}, \qquad C_n \longrightarrow \begin{pmatrix} 0_r & 0 \\ 0 & \tilde{D}_2(t) \end{pmatrix}.$$
Set $H_n := W_n Z_n \in K^{(M+1) \times (M+1)}$. Since $H_n^2 = W_n (Z_n W_n) Z_n = H_n$ and $\operatorname{rank}(H_n) = \operatorname{Tr}(H_n) = \operatorname{Tr}(Z_n W_n) = M$, the complementary projection $I_{M+1} - H_n$ has rank $1$. Thus there exist $p_n, q_n \in K^{M+1}$ such that
$$I_{M+1} - H_n = p_n q_n^\top, \qquad q_n^\top p_n = \operatorname{Tr}(I_{M+1} - H_n) = 1.$$
Define $X_n := D_1^{(n)} H_n = D_1^{(n)} - (D_1^{(n)} p_n) q_n^\top$ and $Y_n := D_2^{(n)} H_n = D_2^{(n)} - (D_2^{(n)} p_n) q_n^\top$. By cyclicity of trace ($\operatorname{Tr}(Z_n (\cdots) W_n) = \operatorname{Tr}((\cdots) H_n)$), every noncommutative word $w$ of degree $\ge 1$ satisfies $\operatorname{Tr}(w(B_n, C_n)) = \operatorname{Tr}(w(X_n, Y_n))$.

**Step 3 (Exact moment limits via formal Laurent expansion).** For $f \in K[x, y]$, define $L_n(f) := q_n^\top f(D_1^{(n)}, D_2^{(n)}) p_n$. For any $s_1, s_2 \in K$, set $D^{(n)} := s_1 D_1^{(n)} + s_2 D_2^{(n)} \to 0_{M+1}$. Working in the formal power series ring $K[[\lambda^{-1}]]$, Sylvester's determinant identity and the matrix determinant lemma give
$$\det\bigl(I_M - \lambda^{-1}(s_1 B_n + s_2 C_n)\bigr) = \det\bigl(I_{M+1} - \lambda^{-1}(s_1 X_n + s_2 Y_n)\bigr)$$
$$= \det\Bigl((I_{M+1} - \lambda^{-1} D^{(n)}) + \lambda^{-1}(D^{(n)} p_n) q_n^\top\Bigr)$$
$$= \det\bigl(I_{M+1} - \lambda^{-1} D^{(n)}\bigr) \cdot \left(1 + \sum_{k=1}^\infty L_n\bigl((s_1 x + s_2 y)^k\bigr) \lambda^{-k}\right).$$
Write $\det(I_{M+1} - \lambda^{-1} D^{(n)}) = 1 + a_1^{(n)} \lambda^{-1} + a_2^{(n)} \lambda^{-2} + \cdots$ (where $a_1^{(n)}, a_2^{(n)} \to 0$ since $D^{(n)} \to 0_{M+1}$) and $\det(I_M - \lambda^{-1}(s_1 B_n + s_2 C_n)) = 1 + b_1^{(n)} \lambda^{-1} + b_2^{(n)} \lambda^{-2} + \cdots$. Since $s_1 B_n + s_2 C_n \to \operatorname{diag}(0_r, s_1 I_m + s_2 \tilde{D}_2(t))$, we have
$$b_1^{(n)} \longrightarrow -\operatorname{Tr}\bigl(s_1 I_m + s_2 \tilde{D}_2(t)\bigr) = -m s_1 - \tau_1 s_2,$$
$$b_2^{(n)} \longrightarrow e_2\bigl(s_1 I_m + s_2 \tilde{D}_2(t)\bigr) = \frac{m(m - 1)}{2} s_1^2 + (m - 1)\tau_1 s_1 s_2 + \frac{\tau_1^2 - \tau_2}{2} s_2^2.$$
Equating coefficients of $\lambda^{-1}$ and $\lambda^{-2}$ yields $a_1^{(n)} + L_n(s_1 x + s_2 y) = b_1^{(n)}$ and $a_2^{(n)} + a_1^{(n)} L_n(s_1 x + s_2 y) + L_n((s_1 x + s_2 y)^2) = b_2^{(n)}$. Letting $n \to \infty$ and evaluating at $(s_1, s_2) \in \{(1, 0), (0, 1), (1, 1)\}$ (using $\operatorname{char}(K) = 0$) gives the exact moment limits:
$$L_n(x) \to -m, \qquad L_n(y) \to -\tau_1, \qquad L_n(x^2) \to \frac{m(m - 1)}{2}, \qquad L_n(xy) \to \frac{m - 1}{2}\tau_1, \qquad L_n(y^2) \to \frac{\tau_1^2 - \tau_2}{2}.$$

**Step 4 (Exact rank-$\le 2$ commutator trace).** Since $D_1^{(n)}$ and $D_2^{(n)}$ are diagonal, they commute ($D_1^{(n)} D_2^{(n)} = D_2^{(n)} D_1^{(n)}$), so direct expansion gives the exact identity
$$[X_n, Y_n] = X_n Y_n - Y_n X_n = u_2 v_2^\top - u_1 v_1^\top,$$
where $u_1 := D_1^{(n)} p_n$, $u_2 := D_2^{(n)} p_n$, $v_1^\top := q_n^\top D_2^{(n)} - L_n(y) q_n^\top$, and $v_2^\top := q_n^\top D_1^{(n)} - L_n(x) q_n^\top$. Computing inner products gives
$$v_2^\top u_2 = v_1^\top u_1 = L_n(xy) - L_n(x) L_n(y), \qquad v_2^\top u_1 = L_n(x^2) - L_n(x)^2, \qquad v_1^\top u_2 = L_n(y^2) - L_n(y)^2.$$
Therefore,
$$\operatorname{Tr}\bigl([B_n, C_n]^2\bigr) = \operatorname{Tr}\bigl([X_n, Y_n]^2\bigr) = 2\bigl(L_n(xy) - L_n(x) L_n(y)\bigr)^2 - 2\bigl(L_n(x^2) - L_n(x)^2\bigr)\bigl(L_n(y^2) - L_n(y)^2\bigr).$$
As $n \to \infty$, the left-hand side converges to $\operatorname{Tr}([\operatorname{diag}(0_r, I_m), \operatorname{diag}(0_r, \tilde{D}_2(t))]^2) = 0$. On the right-hand side, substituting the limits from Step 3 yields
$$L_n(x^2) - L_n(x)^2 \to -\frac{m(m + 1)}{2}, \qquad L_n(xy) - L_n(x) L_n(y) \to -\frac{m + 1}{2}\tau_1, \qquad L_n(y^2) - L_n(y)^2 \to -\frac{\tau_1^2 + \tau_2}{2},$$
so the right-hand side converges to
$$2\left(-\frac{m + 1}{2}\tau_1\right)^2 - 2\left(-\frac{m(m + 1)}{2}\right)\left(-\frac{\tau_1^2 + \tau_2}{2}\right) = \frac{m + 1}{2}(\tau_1^2 - m \tau_2) = \frac{m + 1}{2} F(t) \neq 0,$$
a contradiction. $\blacksquare$

---

### 1.2 Full Grassmannian Closure, Coupled Hyperplane Closure, and Diagonal Mixed-Spectrum Additivity

We now combine Theorem 1.1 with Dual-Basis Mode-$2$ Rank-$1$ Collapse to prove Grassmannian Closure for **all** $(r_1, s_1, r_2, s_2)$ in a single uniform induction.

**Theorem 1.2 (Full Unconditional Grassmannian Closure; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, $r_1, r_2 \ge 0$, $s_1, s_2 \ge 2$, and $N := r_1 + s_1 + r_2 + s_2$. Let $\Lambda_1 = \operatorname{diag}(\lambda_1, \dots, \lambda_{r_1}) \in K^{r_1 \times r_1}$, $\Lambda_2 = \operatorname{diag}(\mu_1, \dots, \mu_{r_2}) \in K^{r_2 \times r_2}$, let $C_1^{\mathrm{rf}} \in K^{s_1 \times s_1}$ and $C_2^{\mathrm{rf}} \in K^{s_2 \times s_2}$ be arbitrary $K$-root-free matrices (reducible or irreducible), and let $H_1 \in \mathrm{Gr}(s_1 - 1, s_1)(K)$ be any hyperplane. Then the $(N - 1) \times N \times 4$ tensor*
$$S := \Bigl((I_{r_1}, \Lambda_1) \oplus (H_1, H_1 C_1^{\mathrm{rf}})\Bigr) \oplus \bigl(I_{r_2 + s_2}, \operatorname{diag}(\Lambda_2, C_2^{\mathrm{rf}})\bigr)$$
*satisfies $\operatorname{brank}_K(S) \ge N + 1$ (with equality whenever $s_1 = 2$ or $(H_1, H_1 C_1^{\mathrm{rf}})$ is Kronecker-equivalent to $L_{s_1 - 1}$).*

*Proof.* We induct on $r_1 + r_2 \ge 0$. The base case $r_1 = 0$ (for all $r_2 \ge 0$, including $r_1 = r_2 = 0$) is Part 6 (Theorem 2.3). Assume $r_1 \ge 1$ and the result holds for all smaller values of $r_1 + r_2$. Suppose for contradiction that $S^{(n)} = \sum_{j=1}^N \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to S$ with unit-norm limits $\bar{u}_j \in K^{N - 1} = E_1^{\mathrm{sp}} \oplus H_1 \oplus E_2^{\mathrm{sp}} \oplus E_2^{\mathrm{rf}}$, $\bar{v}_j \in K^N$, and $\bar{w}_j \in K^4$.

- **Step 1 (Mode-$3$ collapse):** By the right-inverse argument of Part 6 (Theorem 2.3, Step 1) and Part 6 (Lemma 2.1(1)-(2)), for every $k \in \{1, \dots, N\}$,
  $$\bar{w}_k \in \mathcal{W}_1 \cup \mathcal{W}_2, \qquad \mathcal{W}_1 := \bigcup_{i=1}^{r_1} K(1, \lambda_i, 0, 0), \qquad \mathcal{W}_2 := \bigcup_{m=1}^{r_2} K(0, 0, 1, \mu_m).$$
- **Step 2 (Mode-$1$ collapse into $H_1$):** If some $\bar{u}_k$ has a nonzero $E_1^{\mathrm{sp}}$-component (resp. $E_2^{\mathrm{sp}}$-component), then by Part 6 (Lemma 2.2), restricting $S^{(n)}$ to $(u_k^{(n)})^\perp$ in mode $1$ and the complementary coordinate hyperplane in mode $2$ kills term $k$ and leaves $N - 1$ terms converging to $S$ with $r_1$ (resp. $r_2$) decreased by $1$, contradicting the induction hypothesis. By Part 6 (Lemma 2.1(3)), the $N$ mode-$2$ slices of $S$ are linearly independent; restricting $S^{(n)}$ to $(u_k^{(n)})^\perp$ leaves $N - 1$ terms, so some nonzero mode-$2$ slice has every column proportional to $\bar{u}_k$, which forces $\bar{u}_k$ to have zero $E_2^{\mathrm{rf}}$-component (since $C_2^{\mathrm{rf}}$ is $K$-root-free). Hence $\bar{u}_k \in H_1$ for all $k = 1, \dots, N$.
- **Step 3 (Dual-Basis Mode-$2$ Rank-$1$ Collapse):** Since the $N$ mode-$2$ slices of $S$ are linearly independent and $S^{(n)}$ has $N$ terms, $v_1^{(n)}, \dots, v_N^{(n)}$ form a basis of $K^N$ for all large $n$. Let $y_1^{(n)}, \dots, y_N^{(n)}$ be the dual basis ($\langle v_i^{(n)}, y_j^{(n)} \rangle = \delta_{ij}$), normalized to $\hat{y}_j^{(n)} := y_j^{(n)} / \|y_j^{(n)}\| \to \bar{y}_j \in K^N$ ($\|\bar{y}_j\| = 1$). Then for every $j \in \{1, \dots, N\}$, $S_2(\bar{y}_j) = c_j \bar{u}_j \bar{w}_j^\top$ ($c_j \neq 0$). Since $\bar{u}_j \in H_1$, all rows of $S_2(\bar{y}_j)$ outside $H_1$ vanish, forcing $(\bar{y}_j)_2^{\mathrm{sp}} = 0$ and $(\bar{y}_j)_2^{\mathrm{rf}} = 0$, and hence columns $3, 4$ of $S_2(\bar{y}_j)$ to vanish. Therefore $\bar{w}_j \in \mathcal{W}_1 = \bigcup_{i=1}^{r_1} K(1, \lambda_i, 0, 0)$ for **all** $j = 1, \dots, N$.
- **Step 4 (Restriction and Commutator-Trace Contradiction):** Since $\operatorname{rank}(H_1) = s_1 - 1$, choose an $(s_1 - 1)$-dimensional subspace $V_1^{\mathrm{rf}} \subset E_1^{\mathrm{rf}}$ such that $H_1|_{V_1^{\mathrm{rf}}} : V_1^{\mathrm{rf}} \to H_1$ is an isomorphism. Restrict $S^{(n)}$ to $K^{N - 1} \times (E_1^{\mathrm{sp}} \oplus V_1^{\mathrm{rf}} \oplus E_2^{\mathrm{sp}} \oplus E_2^{\mathrm{rf}}) \times \{b_1 = 0\}$ (i.e., drop the second coordinate of $w_j^{(n)}$). Since every $\bar{w}_j \in \mathcal{W}_1$ has nonzero first coordinate and vanishing third and fourth coordinates, rescaling each term puts the restricted mode-$3$ vectors in the form $(1, \epsilon_j^{(n)}, \delta_j^{(n)})$ with $\epsilon_j^{(n)}, \delta_j^{(n)} \to 0$ for all $j = 1, \dots, N$. After identifying $H_1|_{V_1^{\mathrm{rf}}}$ with $I_{s_1 - 1}$, the restricted $(N - 1) \times (N - 1) \times 3$ sequence of rank $N$ converges to
  $$(a_1 I_{r_1 + s_1 - 1}) \oplus \bigl(a_2 I_{r_2 + s_2} + b_2 \operatorname{diag}(\Lambda_2, C_2^{\mathrm{rf}})\bigr).$$
  Because $C_2^{\mathrm{rf}}$ is $K$-root-free ($s_2 \ge 2$) and $\operatorname{char}(K) = 0$, $D_2 := \operatorname{diag}(\Lambda_2, C_2^{\mathrm{rf}})$ has at least two distinct eigenvalues in $\bar{K}$. This contradicts Theorem 1.1 (with $r = r_1 + s_1 - 1$, $m = r_2 + s_2$, $M = N - 1$). $\blacksquare$

To deduce Full Diagonal Mixed-Spectrum Additivity from Theorem 1.2, we also rule out coupled mode-$1$ hyperplanes $\bar{u}_0^\perp$ where $\bar{u}_0$ has nonzero components in both $E_1^{\mathrm{rf}}$ and $E_2^{\mathrm{rf}}$.

**Lemma 1.3 (Coupled Hyperplane Closure Lemma; PROVED).** *Under the hypotheses of Theorem 1.2, let $T := (I_{r_1 + s_1}, \operatorname{diag}(\Lambda_1, C_1^{\mathrm{rf}})) \oplus (I_{r_2 + s_2}, \operatorname{diag}(\Lambda_2, C_2^{\mathrm{rf}})) \in K^{N \times N \times 4}$, and let $\bar{u}_0 = (0, x_1, 0, x_2) \in E_1^{\mathrm{sp}} \oplus E_1^{\mathrm{rf}} \oplus E_2^{\mathrm{sp}} \oplus E_2^{\mathrm{rf}}$ satisfy $x_1 \neq 0$ and $x_2 \neq 0$. Then the $(N - 1) \times N \times 4$ restricted tensor $S_{\mathrm{c}} := T|_{\bar{u}_0^\perp \times K^N \times K^4}$ satisfies $\operatorname{brank}_K(S_{\mathrm{c}}) \ge N + 1$.*

*Proof.* We induct on $r_1 + r_2 \ge 0$. Suppose $S_{\mathrm{c}}^{(n)} = \sum_{j=1}^N \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to S_{\mathrm{c}}$ with unit-norm limits $\bar{u}_j \in \bar{u}_0^\perp$, $\bar{v}_j \in K^N$, $\bar{w}_j \in K^4$.

- **Step 1 (Mode-$3$ collapse):** For any $m \in \{1, \dots, N\}$, set $L_n := (w_m^{(n)})^\perp \to L \in \mathrm{Gr}(3, 4)(K)$. If $L$ contains $s_0 = (a_1^0, b_1^0, a_2^0, b_2^0)$ with $T(s_0) \in \mathrm{GL}_N(K)$, then $S_{\mathrm{c}}(s_0)$ has full row rank $N - 1$. By the right-inverse argument, for every $y = (a_1, b_1, a_2, b_2) \in L$, $\operatorname{rowspace}(S_{\mathrm{c}}(y)) \subseteq \operatorname{rowspace}(S_{\mathrm{c}}(s_0))$, meaning $u^\top T(y) T(s_0)^{-1} \in \bar{u}_0^\perp$ for all $u \in \bar{u}_0^\perp$, which is equivalent to $M \bar{u}_0 \in K \bar{u}_0$ for $M := T(y) T(s_0)^{-1} = \operatorname{diag}(M_1^{\mathrm{sp}}, M_1^{\mathrm{rf}}, M_2^{\mathrm{sp}}, M_2^{\mathrm{rf}})$. Writing $M \bar{u}_0 = \alpha \bar{u}_0$ gives $M_1^{\mathrm{rf}} x_1 = \alpha x_1$ and $M_2^{\mathrm{rf}} x_2 = \alpha x_2$. Since $x_1 \neq 0$, $x_2 \neq 0$, and $C_1^{\mathrm{rf}}, C_2^{\mathrm{rf}}$ are $K$-root-free, this forces $(a_1, b_1) = \alpha(a_1^0, b_1^0)$ and $(a_2, b_2) = \alpha(a_2^0, b_2^0)$, i.e., $y = \alpha s_0$ for all $y \in L$, contradicting $\dim_K L = 3$. In the base case $r_1 = r_2 = 0$, such $s_0 \in L$ always exists, yielding an immediate contradiction. For $r_1 + r_2 \ge 1$, $L$ must coincide with one of the hyperplanes $\{a_1 + \lambda_i b_1 = 0\}$ or $\{a_2 + \mu_m b_2 = 0\}$, so $\bar{w}_m \in \mathcal{W}_1 \cup \mathcal{W}_2$ for all $m = 1, \dots, N$.
- **Step 2 (Mode-$1$ collapse):** Since $E_1^{\mathrm{sp}} \oplus E_2^{\mathrm{sp}} \subseteq \bar{u}_0^\perp$, if any $\bar{u}_m \in \bar{u}_0^\perp$ has a nonzero $E_1^{\mathrm{sp}}$- or $E_2^{\mathrm{sp}}$-component, Part 6 (Lemma 2.2) kills term $m$ and reduces $r_1 + r_2$ by $1$, contradicting the induction hypothesis. Hence $\bar{u}_m \in \bar{u}_0^\perp \cap (E_1^{\mathrm{rf}} \oplus E_2^{\mathrm{rf}})$ for all $m = 1, \dots, N$.
- **Step 3 (Dual-Basis contradiction):** A mode-$2$ slice $S_{\mathrm{c}, 2}(v)$ vanishes if and only if both $v$ and $\operatorname{diag}(\Lambda_1, C_1^{\mathrm{rf}}, \Lambda_2, C_2^{\mathrm{rf}}) v$ lie in $K \bar{u}_0$; since $x_1 \neq 0$ and $C_1^{\mathrm{rf}}$ is $K$-root-free, this forces $v = 0$. Thus the $N$ mode-$2$ slices of $S_{\mathrm{c}}$ are linearly independent, so $v_1^{(n)}, \dots, v_N^{(n)}$ form a basis of $K^N$ and the normalized dual basis $\hat{y}_j^{(n)} \to \bar{y}_j$ satisfies $S_{\mathrm{c}, 2}(\bar{y}_j) = c_j \bar{u}_j \bar{w}_j^\top$ ($c_j \neq 0$). By Step 1, either $\bar{w}_j \in \mathcal{W}_1 \subset K^2 \times \{0\}^2$ or $\bar{w}_j \in \mathcal{W}_2 \subset \{0\}^2 \times K^2$. In the former case, columns $3, 4$ of $S_{\mathrm{c}, 2}(\bar{y}_j)$ vanish; since $x_1 \neq 0$, $(E_2^{\mathrm{sp}} \oplus E_2^{\mathrm{rf}}) \cap K \bar{u}_0 = \{0\}$, so the projection $\pi_{\bar{u}_0^\perp}$ is injective on $E_2^{\mathrm{sp}} \oplus E_2^{\mathrm{rf}}$, forcing $(\bar{y}_j)_2 = 0$. Then columns $1, 2$ are $\pi_{\bar{u}_0^\perp}((\bar{y}_j)_1, 0)$ and $\pi_{\bar{u}_0^\perp}(\operatorname{diag}(\Lambda_1, C_1^{\mathrm{rf}})(\bar{y}_j)_1, 0)$, which have rank $1$, so some nontrivial linear combination lies in $\ker \pi_{\bar{u}_0^\perp} = K \bar{u}_0$. Since $x_2 \neq 0$, $(E_1^{\mathrm{sp}} \oplus E_1^{\mathrm{rf}}) \cap K \bar{u}_0 = \{0\}$, forcing $(a I + b C_1^{\mathrm{rf}})(\bar{y}_j)_1^{\mathrm{rf}} = 0$, hence $(\bar{y}_j)_1^{\mathrm{rf}} = 0$ and $\bar{y}_j \in E_1^{\mathrm{sp}} \setminus \{0\}$. Then $\bar{u}_j \in K \pi_{\bar{u}_0^\perp}(\bar{y}_j) = K \bar{y}_j \subseteq E_1^{\mathrm{sp}}$, contradicting Step 2. The case $\bar{w}_j \in \mathcal{W}_2$ is symmetric. $\blacksquare$

**Theorem 1.4 (Full Unconditional Diagonal Mixed-Spectrum Additivity; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, $r_1, r_2 \ge 0$, $s_1, s_2 \ge 2$, $\Lambda_1 \in K^{r_1 \times r_1}$ and $\Lambda_2 \in K^{r_2 \times r_2}$ be arbitrary diagonal matrices, and $C_1^{\mathrm{rf}} \in K^{s_1 \times s_1}$ and $C_2^{\mathrm{rf}} \in K^{s_2 \times s_2}$ be arbitrary $K$-root-free matrices (reducible or irreducible). Then*
$$\operatorname{brank}_K\Bigl(\bigl(I_{r_1 + s_1}, \operatorname{diag}(\Lambda_1, C_1^{\mathrm{rf}})\bigr) \oplus \bigl(I_{r_2 + s_2}, \operatorname{diag}(\Lambda_2, C_2^{\mathrm{rf}})\bigr)\Bigr) = r_1 + s_1 + r_2 + s_2 + 2.$$

*Proof.* Set $N := r_1 + s_1 + r_2 + s_2$. Subadditivity gives $\operatorname{brank}_K(T) \le (r_1 + s_1 + 1) + (r_2 + s_2 + 1) = N + 2$. For the lower bound, we induct on $r_1 + r_2 \ge 0$. Suppose for contradiction that $T^{(n)} = \sum_{j=1}^{N+1} \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to T$, and write the unit-norm limit of $u_1^{(n)}$ as $\bar{u}_1 = (x_1^{\mathrm{sp}}, x_1^{\mathrm{rf}}, x_2^{\mathrm{sp}}, x_2^{\mathrm{rf}}) \in E_1^{\mathrm{sp}} \oplus E_1^{\mathrm{rf}} \oplus E_2^{\mathrm{sp}} \oplus E_2^{\mathrm{rf}}$.
- If $x_1^{\mathrm{sp}} \neq 0$ (resp. $x_2^{\mathrm{sp}} \neq 0$), then by Part 6 (Lemma 2.2), restricting $T^{(n)}$ to $(u_1^{(n)})^\perp$ in mode $1$ and the complementary coordinate hyperplane in mode $2$ kills term $1$ and leaves $N$ terms converging to $T$ with $r_1$ (resp. $r_2$) decreased by $1$, contradicting the induction hypothesis.
- Otherwise $x_1^{\mathrm{sp}} = 0$ and $x_2^{\mathrm{sp}} = 0$ (which holds automatically in the base case $r_1 = r_2 = 0$). Restricting $T^{(n)}$ to $(u_1^{(n)})^\perp \times K^N \times K^4$ kills term $1$ and leaves $N$ terms converging to $T|_{\bar{u}_1^\perp}$:
  - if $x_1^{\mathrm{rf}} \neq 0$ and $x_2^{\mathrm{rf}} = 0$, this contradicts Theorem 1.2 with $H_1 = (x_1^{\mathrm{rf}})^\perp \subset E_1^{\mathrm{rf}}$;
  - if $x_1^{\mathrm{rf}} = 0$ and $x_2^{\mathrm{rf}} \neq 0$, swapping blocks $1$ and $2$ contradicts Theorem 1.2;
  - if $x_1^{\mathrm{rf}} \neq 0$ and $x_2^{\mathrm{rf}} \neq 0$, this contradicts Lemma 1.3. $\blacksquare$

### 1.3 Unconditional Pairwise Basic-Closed Semialgebraic Union Universality

Combining Theorem 1.4 with the Jordan-free diagonalizable encoding of Part 6 (Theorem 2.6) immediately yields full unconditional universality for pairwise unions of basic closed semialgebraic sets over both $\mathbb{R}$ and $\mathbb{Q}_p$.

**Theorem 1.5 (Unconditional Pairwise Basic-Closed Semialgebraic Union Universality; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, let $k_1, k_2 \ge 1$ be arbitrary positive integers, and let $B_1 = \{\theta \in K^p : f_1(\theta) \in P_2(K), \dots, f_{k_1}(\theta) \in P_2(K)\}$ and $B_2 = \{\theta \in K^p : g_1(\theta) \in P_2(K), \dots, g_{k_2}(\theta) \in P_2(K)\}$ be any two basic closed sets ($f_i, g_j \in \mathbb{Z}[\theta]$; for $K = \mathbb{R}$, $P_2(\mathbb{R}) = [0, \infty)$, so $B_1, B_2 \subseteq \mathbb{R}^p$ are completely arbitrary basic closed semialgebraic sets). Let $T(\theta) := (I_{2k_1}, M_1(\theta)) \oplus (I_{2k_2}, M_2(\theta))$ be the $(2k_1 + 2k_2) \times (2k_1 + 2k_2) \times 4$ integer-polynomial tensor family of Part 6 (Theorem 2.6), where*
$$M_1(\theta) := \bigoplus_{i=1}^{k_1} \begin{pmatrix} 0 & f_i(\theta) \\ f_i(\theta)^2 & 0 \end{pmatrix}, \qquad M_2(\theta) := \bigoplus_{j=1}^{k_2} \begin{pmatrix} 0 & g_j(\theta) \\ g_j(\theta)^2 & 0 \end{pmatrix}.$$
*Then*
$$B_1 \cup B_2 = \bigl\{\theta \in K^p : \operatorname{brank}_K T(\theta) \le 2k_1 + 2k_2 + 1\bigr\}.$$

*Proof.* By Part 6 (Theorem 2.6), if $\theta \in B_1 \cup B_2$ then $\operatorname{brank}_K T(\theta) \le 2k_1 + 2k_2 + 1$, whereas if $\theta \notin B_1 \cup B_2$ then $T(\theta)$ is $K$-equivalent to a diagonal mixed-spectrum direct sum with $r_1 + s_1 = 2k_1$, $r_2 + s_2 = 2k_2$, and $s_1, s_2 \ge 2$ even. By Theorem 1.4, $\operatorname{brank}_K T(\theta) = 2k_1 + 2k_2 + 2 > 2k_1 + 2k_2 + 1$ for every $\theta \notin B_1 \cup B_2$. $\blacksquare$

**Corollary 1.6 (Unbounded-Complexity Halfspace and $2$-Inequality Unions; PROVED).** *Specializing Theorem 1.5 over $K \in \{\mathbb{R}, \mathbb{Q}_p\}$:*
1. *For any single inequality $H = \{f \in P_2(K)\}$ ($k_1 = 1$) and any basic closed set $B_2 = \bigcap_{j=1}^{k_2} \{g_j \in P_2(K)\}$ of arbitrary complexity $k_2 \ge 1$, $H \cup B_2$ is an exact topological border-rank chart of format $(2 + 2k_2) \times (2 + 2k_2) \times 4$ with threshold $\operatorname{brank}_K \le 2k_2 + 3$.*
2. *For any $2$-inequality basic closed set $B_1 = \{f_1 \in P_2(K) \wedge f_2 \in P_2(K)\}$ ($k_1 = 2$) and any $B_2$ of arbitrary complexity $k_2 \ge 1$, $B_1 \cup B_2$ is an exact topological border-rank chart of format $(4 + 2k_2) \times (4 + 2k_2) \times 4$ with threshold $\operatorname{brank}_K \le 2k_2 + 5$.* $\blacksquare$

---

## 2. Degenerate Low-Dimensional Limiting-Span Exclusions at $M = 4$

We now return to rank-$11$ approximations $T^{(n)} = \sum_{j=1}^{11} \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to \langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$ over $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, adopting the notation $V_\ell$, $A_a^{(\ell)}$, and the five limiting-span types ($4$, $3$, $2\mathrm{a}$, $2\mathrm{b}$, $1$) of Part 6 (Section 1).

### 2.1 Universal Generic Type-$4$ Elimination Regardless of $(V_2, V_3)$

In Part 6 (Theorems 1.2, 1.4, and 1.5), a Type-$4$ mode $V_1 = K_1 \oplus K_2$ was eliminated when $V_2$ was Type $4$, Type $2\mathrm{a}$, or Type $3$ with a spanned block. We now eliminate every non-degenerate Type-$4$ mode with **no hypothesis whatsoever** on $V_2$ or $V_3$.

**Theorem 2.1 (Universal Generic Type-$4$ Elimination Regardless of $V_2, V_3$; PROVED).** *In any rank-$11$ approximation $T^{(n)} \to \langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$, suppose mode $1$ has Type $4$, with $V_1 = K_1 \oplus K_2$ and $\{1, \dots, 11\} = A_1^{(1)} \sqcup A_2^{(1)}$. Then at least one of the following extreme degeneracies must hold:*
1. *One block has minimal size: $|A_1^{(1)}| = 2$ or $|A_2^{(1)}| = 2$; or*
2. *Both blocks are line-concentrated: for each $i \in \{1, 2\}$, there exists a $1$-dimensional line $L_i \subset K_i$ containing all but at most one vector of $\{\bar{u}_j : j \in A_i^{(1)}\}$.*

*In particular, no rank-$11$ approximation can have a Type-$4$ mode with $|A_1^{(1)}|, |A_2^{(1)}| \ge 3$ and at least one block having $\ge 2$ limiting vectors outside every line — regardless of $V_2$ and $V_3$.*

*Proof.* We first establish a universal Possibility-$2$ collapse for $5$-subsets whose complement spans both $K_1$ and $K_2$ in mode $1$.

- **Claim:** *For every $5$-element subset $S \subset \{1, \dots, 11\}$ whose complement $R := S^c$ ($|R| = 6$) contains a spanning pair $P_1 \subset A_1^{(1)}$ for $K_1$ and a spanning pair $P_2 \subset A_2^{(1)}$ for $K_2$, we have*
  $$V(S)^\perp \subseteq K_1 \times K_2 \qquad \text{and} \qquad W(S)^\perp \subseteq K_1 \times K_2.$$
  *Proof of Claim:* By symmetry between modes $2$ and $3$, it suffices to prove $W(S)^\perp \subseteq K_1 \times K_2$. By Part 5 (Theorem 1.1), $K_a \subseteq W(S)$ for some $a \in \{1, 2, 3, 4\}$. Suppose for contradiction that $W(S)^\perp$ contains an invertible element in $K_a^\perp$ (Possibility 1):
  - If $a \in \{3, 4\}$, then $A_a^{(1)} = \emptyset$, contradicting Part 6 (Lemma 1.1).
  - If $a \in \{1, 2\}$ and $|A_a^{(1)}| \ge 3$, then at most one index $j \in \{1, \dots, 11\}$ can satisfy $\bar{v}_j \in K_a$: indeed, if $j \in A_a^{(2)}$ is not the unique element of $A_a^{(1)}$ outside a line in $K_a$, then $A_a^{(1)} \setminus \{j\}$ still contains a spanning pair $P_a'$ for $K_a$ in mode $1$, and killing $P_a'$ in mode $1$ together with $j$ in mode $2$ kills $3$ distinct terms and leaves $8$ terms converging to $\langle K_a^\perp \rangle_K$, contradicting $\operatorname{brank}_K(\langle K_a^\perp \rangle_K) = 9$. Thus $|A_a^{(2)}| \le 1$, so $|R \cap A_a^{(2)}| \le 1$, contradicting Part 6 (Lemma 1.1).
  - If $a \in \{1, 2\}$ and $|A_a^{(1)}| = 2$, then $\pi_a(V_1) = K_{3 - a}$ misses **both** $K_3$ and $K_4$, so supplying $2 + 2 = 4$ projected eigenvectors in $K_3$ and $K_4$ requires $|R \cap A_a^{(1)}| \ge 4$, contradicting $|A_a^{(1)}| = 2$.
  Hence Possibility 1 fails for all $a \in \{1, 2, 3, 4\}$, so $W(S)^\perp \subseteq K_b \times K_c$ for some $\{b, c\} \subset \{1, 2, 3, 4\} \setminus \{a\}$. If $1 \notin \{b, c\}$ (resp. $2 \notin \{b, c\}$), killing $P_1 \subset R$ (resp. $P_2 \subset R$) in mode $1$ leaves $4$ terms converging to $\langle K_b \times K_c \rangle_K|_{L'}$, contradicting Part 5 (Lemma 1.1a). Thus $\{b, c\} = \{1, 2\}$.

Now suppose neither (1) nor (2) holds: $|A_1^{(1)}| \ge 3$, $|A_2^{(1)}| \ge 3$, and (without loss of generality) $A_2^{(1)}$ has at least $2$ vectors outside every line in $K_2$ (which also forces $|A_2^{(1)}| \ge 4$). We construct **disjoint** $5$-subsets $S_2, S_3 \subset \{1, \dots, 11\}$ (with $\{1, \dots, 11\} = S_2 \sqcup S_3 \sqcup \{c\}$) such that both $S_2^c$ and $S_3^c$ contain spanning pairs for $K_1$ and $K_2$:
1. Since $A_2^{(1)}$ has at least $2$ vectors outside every line in $K_2$, $A_2^{(1)}$ contains two **disjoint** spanning pairs $Q_2, Q_2' \subset A_2^{(1)}$ for $K_2$ (pick a spanning pair $\{x, y\}$; if $A_2^{(1)} \setminus \{x, y\}$ spans $K_2$, take a spanning pair inside it; otherwise $A_2^{(1)} \setminus \{x, y\}$ lies in a single line $L$, so $x, y \notin L$ and since $|A_2^{(1)}| \ge 4$ we pick distinct $z, w \in A_2^{(1)} \setminus \{x, y\} \subset L$ and set $Q_2 = \{x, z\}$, $Q_2' = \{y, w\}$). Place $Q_2 \subset S_3$ and $Q_2' \subset S_2$.
2. Since $|A_1^{(1)}| \ge 3$ and $A_1^{(1)}$ spans $K_1$, pick $c \in A_1^{(1)}$ such that $A_1^{(1)} \setminus \{c\}$ contains at least two elements outside $K \bar{u}_c$ — or if $A_1^{(1)}$ has a unique element $z_1$ outside a line $L_1$, set $c := z_1$ (then every element of $A_1^{(1)} \setminus \{c\}$ is non-proportional to $\bar{u}_c$). Distribute $A_1^{(1)} \setminus \{c\}$ and $A_2^{(1)} \setminus (Q_2 \cup Q_2')$ into $S_2$ and $S_3$ so that $|S_2| = |S_3| = 5$ and both $S_2 \cap A_1^{(1)}$ and $S_3 \cap A_1^{(1)}$ contain an element non-proportional to $\bar{u}_c$ (always possible since $|S_2 \setminus Q_2'| = |S_3 \setminus Q_2| = 3 \ge 1$ and $|A_1^{(1)} \setminus \{c\}| \ge 2$).

Then $S_2 \cap S_3 = \emptyset$, $S_2^c = S_3 \cup \{c\}$ contains $Q_2$ (spanning $K_2$) and a spanning pair for $K_1$ (using $c$), and $S_3^c = S_2 \cup \{c\}$ contains $Q_2'$ (spanning $K_2$) and a spanning pair for $K_1$ (using $c$). By the Claim, $V(S_2)^\perp \subseteq K_1 \times K_2$ and $W(S_3)^\perp \subseteq K_1 \times K_2$, contradicting Part 6 (Theorem 1.3(1)). $\blacksquare$

### 2.2 Single-Line Block-Support Exclusion and Johnson-Graph Elimination of Support-$4$ Collapse

For any vector $x = (x_1, x_2, x_3, x_4) \in K_1 \times K_2 \times K_3 \times K_4$, define its **block support** $\operatorname{supp}(x) := \{a \in \{1, 2, 3, 4\} : x_a \neq 0\}$. A vector $x$ is invertible in $K_1 \times K_2 \times K_3 \times K_4$ if and only if $|\operatorname{supp}(x)| = 4$.

**Proposition 2.2 (Single-Line Block-Support Exclusion; PROVED).** *In any rank-$11$ approximation $T^{(n)} \to \langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$, if mode $3$ has Type-$1$ collapse $\bar{w}_j = w_0 \in K_a \setminus \{0\}$ ($|\operatorname{supp}(w_0)| = 1$), then neither mode $1$ nor mode $2$ can contain a spanning pair inside $K_a$ (i.e., $\dim \operatorname{span}\{\bar{u}_j : j \in A_a^{(1)}\} \le 1$ and $\dim \operatorname{span}\{\bar{v}_j : j \in A_a^{(2)}\} \le 1$).*

*Proof.* Suppose $P_1 \subset A_a^{(1)}$ ($|P_1| = 2$) spans $K_a$ in mode $1$. Pick any $j \in \{1, \dots, 11\} \setminus P_1$. Since $\bar{w}_j = w_0 \in K_a$, we have $K_a^\perp \subseteq w_0^\perp$, while $U(P_1)^\perp = K_a^\perp$. Restricting $T^{(n)}$ to $U_n(P_1)^\perp \times K^8 \times ((w_j^{(n)})^\perp \cap K_a^\perp)$ (more precisely, choosing $6$-planes $L_n \subseteq (w_j^{(n)})^\perp$ converging to $K_a^\perp$) kills $P_1 \cup \{j\}$ ($3$ distinct terms) and leaves $8$ terms converging to $\langle K_a^\perp \rangle_K$, contradicting $\operatorname{brank}_K(\langle K_a^\perp \rangle_K) = 9$. $\blacksquare$

We next eliminate **all** support-$4$ (invertible) Type-$1$ single-line collapses (and more generally any mode with $\ge 7$ invertible limiting vectors) paired with any mode having $|A_a^{(\ell)}| \le 1$ for all $a$, via the connectivity of the Johnson graph $J(11, 5)$.

**Theorem 2.3 (Johnson-Graph Elimination of Support-$4$ Collapse; PROVED).** *In any rank-$11$ approximation $T^{(n)} \to \langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$, suppose mode $1$ has at least $7$ limiting vectors $\bar{u}_j$ with $|\operatorname{supp}(\bar{u}_j)| = 4$ and satisfies $|A_a^{(1)}| \le 1$ for all $a \in \{1, 2, 3, 4\}$ (in particular, this holds for **every** support-$4$ Type-$1$ single-line collapse $V_1 = K u_0$ with $u_0 \in \prod_{a=1}^4 K_a^\times$). Then:*
1. *Neither mode $2$ nor mode $3$ can satisfy $|A_a^{(\ell)}| \le 1$ for all $a \in \{1, 2, 3, 4\}$ (in particular, neither can be Type $1$ with $|\operatorname{supp}| \ge 2$, nor Type $2\mathrm{b}$ with at most one vector per block) — **regardless of the third mode**.*
2. *Mode $2$ cannot be Type $2\mathrm{a}$ ($V_2 = K_b$) if $|A_b^{(3)}| \le 1$.*

*Proof.*
**(1)** Assume mode $2$ satisfies $|A_a^{(2)}| \le 1$ for all $a \in \{1, 2, 3, 4\}$. Since $|A_a^{(1)}| \le 1$ and $|A_a^{(2)}| \le 1$ for every $a \in \{1, 2, 3, 4\}$, Part 6 (Lemma 1.1) eliminates Possibility 1 for **every** $5$-element subset $S \in \binom{[11]}{5}$ in **all three modes**. Thus there exist well-defined maps
$$I_1, I_2, I_3 : \binom{[11]}{5} \longrightarrow \binom{[4]}{2}$$
such that $U(S_1)^\perp \subseteq K_{I_1(S_1)}$, $V(S_2)^\perp \subseteq K_{I_2(S_2)}$, and $W(S_3)^\perp \subseteq K_{I_3(S_3)}$ for all $S_1, S_2, S_3 \in \binom{[11]}{5}$.

For every $S_1 \in \binom{[11]}{5}$, since $5 + 7 = 12 > 11$, $S_1$ contains at least one index $j$ with $|\operatorname{supp}(\bar{u}_j)| = 4$. Because $\bar{u}_j \in U(S_1)$ is orthogonal to $U(S_1)^\perp$ and has nonzero component in every block $K_r$, $U(S_1)^\perp$ contains **no** block $K_r$ ($r \in \{1, 2, 3, 4\}$).

Now let $S_1, S_2 \in \binom{[11]}{5}$ be any disjoint pair ($S_1 \cap S_2 = \emptyset$). By Part 6 (Theorem 1.3(1)), $I_1(S_1) \neq I_2(S_2)$; by Part 6 (Theorem 1.3(2)), $|I_1(S_1) \cap I_2(S_2)| \neq 1$ (which would force $K_r \subseteq U(S_1)^\perp$ for the unique element $r \in I_1(S_1) \setminus I_2(S_2)$). Hence $I_1(S_1) \cap I_2(S_2) = \emptyset$, i.e.,
$$I_2(S_2) = [4] \setminus I_1(S_1) \qquad \forall\, S_1 \cap S_2 = \emptyset.$$
By the exact same argument applied to modes $1$ and $3$,
$$I_3(S_3) = [4] \setminus I_1(S_1) \qquad \forall\, S_1 \cap S_3 = \emptyset.$$
Consequently:
- For every $S \in \binom{[11]}{5}$, choosing any $S_1 \in \binom{[11]}{5}$ disjoint from $S$ yields $I_2(S) = [4] \setminus I_1(S_1) = I_3(S)$.
- For any two $5$-subsets $S, S' \in \binom{[11]}{5}$ with $|S \cap S'| = 4$, we have $|S \cup S'| = 6$, so $S_1 := [11] \setminus (S \cup S')$ is a $5$-subset disjoint from both $S$ and $S'$. Hence $I_2(S) = [4] \setminus I_1(S_1) = I_2(S')$.

Since the Johnson graph $J(11, 5)$ (whose edges connect $5$-subsets with $|S \cap S'| = 4$) is connected, $I_2$ is **constant** on $\binom{[11]}{5}$: $I_2(S) \equiv I_0$ for all $S$. Therefore $I_3(S) = I_2(S) \equiv I_0$ for all $S$ as well. Picking any disjoint pair $(S_2, S_3) \in \binom{[11]}{5}^2$ gives $I_2(S_2) = I_0 = I_3(S_3)$, contradicting Part 6 (Theorem 1.3(1)).

**(2)** Suppose $V_2 = K_b$ (Type $2\mathrm{a}$) and $|A_b^{(3)}| \le 1$. Then $|A_a^{(1)}| \le 1$ for all $a$ eliminates Possibility 1 in modes $2$ and $3$; in mode $1$, $A_a^{(2)} = \emptyset$ eliminates Possibility 1 for all $a \neq b$, while $|A_b^{(3)}| \le 1$ eliminates Possibility 1 for $a = b$. Hence $I_1, I_2, I_3 : \binom{[11]}{5} \to \binom{[4]}{2}$ are again globally defined, and the identical Johnson-graph argument yields a contradiction. $\blacksquare$

**Open Problem 2.4 (Remaining Narrow Degenerate Frontier for $\operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K) = 12$; OPEN).** *Combining Part 6 (Theorems 1.2, 1.4, 1.5) with Theorems 2.1, 2.3 and Proposition 2.2, closing $\operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K) = 12$ unconditionally now reduces to the narrow degenerate configurations where:*
1. *Every Type-$4$ mode (if any) has $|A_i^{(\ell)}| = 2$ or both blocks line-concentrated;*
2. *Every Type-$1$ mode has support size $|\operatorname{supp}(x)| \le 3$ (or is paired only with modes having $|A_a^{(\ell)}| \ge 2$ for some block $a$);*
3. *Remaining $(3, 3, \le 3)$ / $(3, 2\mathrm{b}, \le 3)$ / $(2\mathrm{b}, 2\mathrm{b}, \le 3)$ configurations with unspanned blocks, or line-concentrated $(2\mathrm{a}, 2\mathrm{a}, 2\mathrm{a})$.*

---

## References

- J. Bochnak, M. Coste, and M.-F. Roy, *Real Algebraic Geometry*, Springer (1998).
- V. de Silva and L.-H. Lim, *Tensor rank and the ill-posedness of the best low-rank approximation problem*, SIAM J. Matrix Anal. Appl. 30 (2008), 1084–1127.
- J. Ja'Ja', *Optimal evaluation of pairs of bilinear forms*, SIAM J. Comput. 8 (1979), 443–462.
- A. Macintyre, *On definable subsets of $p$-adic fields*, J. Symbolic Logic 41 (1976), 605–610.
- V. Strassen, *Rank and optimal computation of generic tensors*, Linear Algebra Appl. 52/53 (1983), 645–685.
- A. Tarski, *A Decision Method for Elementary Algebra and Geometry* (1951).
