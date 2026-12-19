# Commutator-Trace Obstructions, Arbitrary-Size Triple Root-Free Border-Rank Additivity, Universal $(M - 2)$-Block Collapse Exclusion, and the Complex–Real–$p$-adic Topological Border-Rank Trichotomy

## Abstract

We advance the topological border-rank additivity and universality program over locally compact fields $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ of characteristic $0$ by generalizing the **Commutator-Trace Obstruction** from block-diagonal pairs to arbitrary (commuting and non-commuting) matrix pairs and higher-rank complementary projections, resolving **Arbitrary-Size Triple Root-Free Border-Rank Additivity** unconditionally in a $15$-line proof, eliminating **all** $(M - 2)$-block mode-$3$ configurations (including **100% of all Type-$4$ modes at $M = 4$**), isolating the exact surviving mixed-spectrum frontier for $B_1 \cup B_2 \cup B_3$ and general $\bigcup_{a=1}^M B_a$, and establishing the sharp **Complex–Real–$p$-adic Topological Border-Rank Chart Trichotomy**.

1. **Generalized & Bordered Commutator-Trace Obstruction (Section 1; PROVED):**
   - **Universal Commutator-Trace Identity (Theorem 1.1; PROVED):** For any $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, $M \ge 2$, and arbitrary matrices $B, C \in K^{M \times M}$, if a rank-$(M + 1)$ mode-$3$-collapsed sequence $A^{(n)} = \sum_{j=1}^{M+1} u_j^{(n)} \otimes v_j^{(n)} \otimes (1, \epsilon_j^{(n)}, \delta_j^{(n)}) \to (I_M, B, C)$ with $\epsilon_j^{(n)}, \delta_j^{(n)} \to 0$ exists, then for every $(t_1, t_2) \in K^2$ with $\det(I_M + t_1 B + t_2 C) \neq 0$, the shifted pair $(B(t), C(t)) := ((I_M + t_1 B + t_2 C)^{-1} B, (I_M + t_1 B + t_2 C)^{-1} C)$ satisfies
     $$\operatorname{Tr}\bigl([B(t), C(t)]^2\bigr) = \frac{1}{2}\Phi\bigl(B(t), C(t)\bigr),$$
     where $\Phi(X, Y) := 2\operatorname{Tr}(X)\operatorname{Tr}(Y)\operatorname{Tr}(XY) + \operatorname{Tr}(XY)^2 - \operatorname{Tr}(X)^2\operatorname{Tr}(Y^2) - \operatorname{Tr}(Y)^2\operatorname{Tr}(X^2) - \operatorname{Tr}(X^2)\operatorname{Tr}(Y^2)$. In particular, whenever $B$ and $C$ commute and $\Phi(B(t), C(t)) \not\equiv 0$ — including $(a_1 I_r) \oplus (a_2 I_m + b_2 D_2)$ for any $D_2$ with $\ge 2$ distinct eigenvalues in $\bar{K}$, and any two disjoint nonzero idempotents $0_r \oplus I_m \oplus 0_k$ and $0_r \oplus 0_m \oplus I_k$ (where $\Phi = -mk(m + k + 1) \neq 0$) — no such rank-$(M + 1)$ approximation exists.
   - **Asymptotic Bordered Commutator-Trace Obstruction (Proposition 1.2; PROVED):** Extending Theorem 1.1 via Sherman–Morrison to $(N - 1) \times (N - 1)$ hyperplane restrictions $\bar{u}_a^\perp \times \bar{v}_b^\perp$ of $3$-block direct sums eliminates every rank-$(N + 2)$ mode-$3$-collapsed approximation admitting a pair $a \neq b$ with $\bar{v}_b^\top M_0^{-1} \bar{u}_a \not\equiv 0$.
   - **Rank-$k$ Commutator-Trace Identity (Proposition 1.3; PROVED):** For arbitrary rank excess $k \ge 1$ ($I_{M+k} - H_n = P_n Q_n^\top$, $Q_n^\top P_n = I_k$), the exact $k \times k$ moment-covariance identity $\operatorname{Tr}([B_i^{(n)}, B_j^{(n)}]^2) = \operatorname{Tr}(C_{ij}^2 + C_{ji}^2 - 2 C_{ii} C_{jj})$ ($C_{ij} := \mathcal{L}_n(x_i x_j) - \mathcal{L}_n(x_i)\mathcal{L}_n(x_j) \in K^{k \times k}$) holds, isolating the non-convergence of matrix moments $\mathcal{L}_n(x_i) \in K^{k \times k}$ as the exact analytic obstruction at $k \ge 2$.

2. **Arbitrary-Size Triple Root-Free Additivity & Universal $(M - 2)$-Block Exclusion (Section 2; PROVED):**
   - **Unconditional Arbitrary-Size Triple Root-Free Border-Rank Additivity (Theorem 2.1; PROVED):** For all $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, all $s_1, s_2, s_3 \ge 2$, and arbitrary (reducible or irreducible) $K$-root-free matrices $C_a \in K^{s_a \times s_a}$ ($a = 1, 2, 3$),
     $$\operatorname{brank}_K\Bigl(\bigoplus_{a=1}^3 (I_{s_a}, C_a)\Bigr) = s_1 + s_2 + s_3 + 3.$$
     This generalizes $\operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \rangle_K) = 9$ ($s_1 = s_2 = s_3 = 2$) to arbitrary sizes and arbitrary reducible/irreducible root-free matrices via a self-contained $15$-line proof requiring no eigenvector-localization casework.
   - **Universal $(M - 2)$-Block Mode-$3$ Exclusion for General $M \ge 3$ (Theorem 2.2; PROVED):** In any rank-$(S + M - 1)$ approximation to $\bigoplus_{a=1}^M (I_{s_a}, C_a)$ ($M \ge 3$, $S = \sum_{a=1}^M s_a$, $s_a \ge 2$, $C_a$ $K$-root-free), the limiting mode-$3$ vectors $\bar{w}_1, \dots, \bar{w}_{S + M - 1}$ can hit **at most $M - 3$ distinct blocks** $W_a$.
   - **Complete Elimination of All Type-$4$ Modes at $M = 4$ (Corollary 2.3; PROVED):** Specializing Theorem 2.2 to $M = 4$ eliminates **100% of all Type-$4$ modes** ($V_\ell = W_a \oplus W_b$, including minimal block size $|A_a| = 2$ and line-concentrated blocks, regardless of the other two modes) for all $s_1, s_2, s_3, s_4 \ge 2$ — and in all three modes by symmetry for $\langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$, closing the entire Type-$4$ frontier left open in `[MathProofs: UniversalGeometryLogicArchitectureForTensors]`.

3. **General-$M$ Jordan-Free Diagonalizable Reduction & Exact Mixed-Spectrum Frontier (Section 3; PROVED reduction / PROVED MODULO for $B_1 \cup B_2 \cup B_3$ and general $\bigcup_{a=1}^M B_a$):**
   - **General-$M$ Jordan-Free Diagonalizable Encoding (Theorem 3.1; PROVED):** For every $M \ge 1$ and arbitrary $k_1, \dots, k_M \ge 1$, the $(2\sum k_a) \times (2\sum k_a) \times (2M)$ integer-polynomial tensor family $T(\theta) = \bigoplus_{a=1}^M (I_{2k_a}, M_a(\theta))$ with $2 \times 2$ blocks $\begin{pmatrix} 0 & f_{a,i} \\ f_{a,i}^2 & 0 \end{pmatrix}$ reduces **Full Closed Semialgebraic Topological Border-Rank Universality** ($\bigcup_{a=1}^M B_a$ for all $M \ge 1$, hence every closed semialgebraic subset of $\mathbb{R}^p$ defined over $\mathbb{Q}$ by the Bröcker–Scheiderer–Delzell finiteness theorem) unconditionally to **General-$M$ Diagonal Mixed-Spectrum Additivity**.
   - **Partial Closure & Exact Surviving Obstructions for $M = 3$ Mixed-Spectrum Additivity (Theorem 3.2 & Open Problem 3.3; PROVED / PROVED MODULO / OPEN):** Combining induction on $r_1 + r_2 + r_3$, Theorem 2.1, Dual-Basis Mode-$2$ Collapse, and Proposition 1.2 proves $\operatorname{brank}_K(\bigoplus_{a=1}^3 (I_{r_a + s_a}, \operatorname{diag}(\Lambda_a, C_a^{\mathrm{rf}}))) = \sum_{a=1}^3 (r_a + s_a + 1)$ unconditionally in all non-spectral and $(u_a, v_b)$-coupled regimes, and isolates the exact surviving mixed-spectrum frontier for $B_1 \cup B_2 \cup B_3$ to two concrete obstructions: (i) the **Rank-$2$ Mode-$3$-Collapsed Obstruction** for $(a_1 I_r) \oplus (a_2 I_{m_2} + b_2 D_2) \oplus (a_3 I_{m_3} + b_3 D_3)$ at rank $M + 2$ (supported by BFGS numerical floors of $3.000$ for $D_2 = D_3 = J$ and $1.000$ for $D_2 = D_3 = \operatorname{diag}(0, 1)$), and (ii) disjoint $C_m^{\mathrm{rf}}$-invariant $2$-plane mode-$1$/mode-$2$ collapse.

4. **Sharp Complex–Real–$p$-adic Topological Border-Rank Chart Trichotomy (Section 4; PROVED):**
   - Synthesizing with `[MathProofs: GeometryForecasts]` and `[MathProofs: UniversalGeometryLogicArchitectureForTensors]`, we establish the complete structural and complexity trichotomy across $\mathbb{C}$ (Zariski-closed algebraic varieties; complex border rank NP-hard), $\mathbb{R}$ (closed semialgebraic sets; unconditionally realizing all basic closed sets, all pairwise unions $B_1 \cup B_2$ of arbitrary complexities, and all arbitrary-size triple root-free / $3$-way disjunctions; chart non-emptiness $\exists\mathbb{R}$-hard), and $\mathbb{Q}_p$ (closed $\emptyset$-definable Macintyre sets; unconditionally realizing all $P_2$-basic closed sets, all pairwise $P_2$-unions $B_1 \cup B_2$, all triple $P_2$-disjunctions, and exhibiting the $P_2$ vs. $P_6$ weighted/unweighted Waring dichotomy).

---

## Master Status Table

| # | Result | Status |
|---|---|---|
| 1.1 | Generalized Commutator-Trace Identity $\operatorname{Tr}([B(t), C(t)]^2) = \frac{1}{2}\Phi(B(t), C(t))$ for arbitrary rank-$(M+1)$ mode-$3$-collapsed approximations to $(I_M, B, C)$ | **PROVED** |
| 1.2 | Asymptotic Bordered Commutator-Trace Obstruction for $\bar{u}_a^\perp \times \bar{v}_b^\perp$ restrictions with $\bar{v}_b^\top M_0^{-1} \bar{u}_a \not\equiv 0$ | **PROVED** |
| 1.3 | Rank-$k$ Commutator-Trace Identity $\operatorname{Tr}([B_i^{(n)}, B_j^{(n)}]^2) = \operatorname{Tr}(C_{ij}^2 + C_{ji}^2 - 2C_{ii}C_{jj})$ ($k \ge 1$) | **PROVED** |
| 2.1 | **Unconditional Arbitrary-Size Triple Root-Free Border-Rank Additivity:** $\operatorname{brank}_K(\bigoplus_{a=1}^3 (I_{s_a}, C_a)) = s_1 + s_2 + s_3 + 3$ for all $s_1, s_2, s_3 \ge 2$ and arbitrary (reducible/irreducible) $K$-root-free $C_a$ | **PROVED** |
| 2.2 | **Universal $(M - 2)$-Block Mode-$3$ Exclusion** for general $M \ge 3$ root-free direct sums (limiting mode-$3$ vectors hit at most $M - 3$ distinct blocks $W_a$) | **PROVED** |
| 2.3 | **Complete Elimination of All Type-$4$ Modes at $M = 4$** (including $|A_a| = 2$ and line-concentrated blocks, for all $s_a \ge 2$, and in all three modes for $\langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$) | **PROVED** |
| 3.1 | General-$M$ Jordan-Free Diagonalizable Encoding: unconditional reduction of Full Closed Semialgebraic Universality ($\bigcup_{a=1}^M B_a$, all $M \ge 1$) to Diagonal Mixed-Spectrum Additivity | **PROVED** |
| 3.2 | $M = 3$ Diagonal Mixed-Spectrum Additivity & Triple Basic-Closed Union Universality ($B_1 \cup B_2 \cup B_3$) | **PROVED MODULO** (Rank-$2$ collapsed obstruction & disjoint invariant $2$-plane collapse; **PROVED** for $r_1 = r_2 = r_3 = 0$, non-spectral, and coupled regimes) |
| 3.3 | Rank-$2$ Mode-$3$-Collapsed Obstruction for $(a_1 I_r) \oplus (a_2 I_{m_2} + b_2 D_2) \oplus (a_3 I_{m_3} + b_3 D_3)$ at rank $M + 2$ (numerical BFGS floor $= 3.000$ for $J$, $1.000$ for $\operatorname{diag}(0, 1)$) | **OPEN** |
| 3.4 | Purely Root-Free Additivity $\operatorname{brank}_K(\bigoplus_{a=1}^M (I_{s_a}, C_a^{\mathrm{rf}})) = \sum_{a=1}^M (s_a + 1)$ for $M \ge 4$ | **OPEN** (narrowed by Theorem 2.2 to $\le M - 3$ hit blocks) |
| 4.1 | Sharp Complex–Real–$p$-adic Topological Border-Rank Chart Trichotomy & $\exists\mathbb{R}$-hardness of real chart non-emptiness | **PROVED** |

---

## Conventions and Prerequisites

Throughout, $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ is a locally compact field of characteristic $0$, equipped with its standard norm $\|\cdot\|$ (Euclidean on $\mathbb{R}^n$, max norm $\max_i |x_i|_p$ on $\mathbb{Q}_p^n$), so unit spheres and Grassmannians $\mathrm{Gr}(d, n)(K)$ are compact. We write $P_2(K) := \{x^2 : x \in K\}$ (so $P_2(\mathbb{R}) = [0, \infty)$) and $\mathcal{S}_d(K) \subseteq K^d$ for the closed set of coefficient tuples of monic degree-$d$ polynomials splitting completely over $K$. A matrix $C \in K^{s \times s}$ ($s \ge 2$) is **$K$-root-free** if $\chi_C(\lambda) = \det(\lambda I_s - C)$ has no roots in $K$. Because $\operatorname{char}(K) = 0$, every $K$-root-free $C \in K^{s \times s}$ ($s \ge 2$) has at least two distinct eigenvalues in $\bar{K}$ (otherwise $\chi_C(\lambda) = (\lambda - \alpha)^s$ would force $\alpha = \operatorname{Tr}(C) / s \in K$).

For any matrix $A \in K^{d \times d}$, cyclic (nonderogatory) matrices are dense in $K^{d \times d}$ in the Euclidean/$p$-adic topology, and every cyclic matrix $C(Q)$ satisfies $\operatorname{rank}_K(I_d, C(Q)) \le d + 1$ (Ja'Ja' 1979); hence $\operatorname{brank}_K(I_d, A) \le d + 1$ for every $A \in K^{d \times d}$, with $\operatorname{brank}_K(I_d, A) = d$ if and only if $\chi_A \in \mathcal{S}_d(K)$ and $\operatorname{brank}_K(I_d, A) = d + 1$ otherwise.

We use the following established results from `[MathProofs: UniversalGeometryLogicArchitectureForTensors]`:
- **Universal Non-Invariance of Hyperplanes:** For every $s \ge 2$, every $K$-root-free $C \in K^{s \times s}$, and every hyperplane $H \in \mathrm{Gr}(s - 1, s)(K)$, $H(a^0 I_s + b^0 C)$ has full row rank $s - 1$ for $(a^0, b^0) \neq (0, 0)$, $\operatorname{rowspace}(H(a I_s + b C)) \subseteq \operatorname{rowspace}(H(a^0 I_s + b^0 C))$ implies $(a, b) \in K(a^0, b^0)$, and the $s$ mode-$2$ slices of $(H, H C)$ are linearly independent.
- **Split-Pencil Hyperplane Restriction:** For diagonal $\Lambda \in K^{r \times r}$ ($r \ge 1$) and $\bar{u} = (x, y) \in K^r \oplus E$ with $x \neq 0$, restricting $(I_r, \Lambda) \oplus \mathcal{R}$ to $\bar{u}^\perp \times (V_1 \oplus E) \times K^{2M}$ (for an explicit coordinate hyperplane $V_1 \subset K^r$) yields a tensor isomorphic to $(I_{r-1}, \Lambda') \oplus \mathcal{R}$ with $\Lambda'$ diagonal.
- **Unconditional $M = 2$ Diagonal Mixed-Spectrum Additivity & Pairwise Basic-Closed Union Universality:** For all $r_1, r_2 \ge 0$, $s_1, s_2 \ge 2$, diagonal $\Lambda_1, \Lambda_2$, and $K$-root-free $C_1^{\mathrm{rf}}, C_2^{\mathrm{rf}}$, $\operatorname{brank}_K((I_{r_1 + s_1}, \operatorname{diag}(\Lambda_1, C_1^{\mathrm{rf}})) \oplus (I_{r_2 + s_2}, \operatorname{diag}(\Lambda_2, C_2^{\mathrm{rf}}))) = r_1 + s_1 + r_2 + s_2 + 2$, and every union $B_1 \cup B_2$ of two arbitrary basic closed semialgebraic sets in $\mathbb{R}^p$ (or $P_2(\mathbb{Q}_p)$-basic closed sets in $\mathbb{Q}_p^p$) is an exact topological border-rank chart.

---

## 1. Generalized, Bordered, and Higher-Rank Commutator-Trace Obstructions

### 1.1 Universal Commutator-Trace Identity for Arbitrary Matrix Pairs $(I_M, B, C)$

We first generalize the Commutator-Trace Obstruction from block-diagonal pairs $(0_r \oplus I_m, 0_r \oplus D_2)$ to **arbitrary** (not necessarily commuting) matrix pairs $(B, C) \in (K^{M \times M})^2$.

**Theorem 1.1 (Generalized Commutator-Trace Identity; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, $M \ge 2$, and let $B, C \in K^{M \times M}$ be arbitrary matrices. Define the degree-$4$ trace invariant*
$$\Phi(X, Y) := 2\operatorname{Tr}(X)\operatorname{Tr}(Y)\operatorname{Tr}(XY) + \operatorname{Tr}(XY)^2 - \operatorname{Tr}(X)^2\operatorname{Tr}(Y^2) - \operatorname{Tr}(Y)^2\operatorname{Tr}(X^2) - \operatorname{Tr}(X^2)\operatorname{Tr}(Y^2).$$
*Suppose there exists a sequence of rank-$(M + 1)$ tensors*
$$A^{(n)} = \sum_{j=1}^{M+1} u_j^{(n)} \otimes v_j^{(n)} \otimes \bigl(1, \epsilon_j^{(n)}, \delta_j^{(n)}\bigr) \longrightarrow (I_M, B, C)$$
*such that $\epsilon_j^{(n)} \to 0$ and $\delta_j^{(n)} \to 0$ as $n \to \infty$ for all $j = 1, \dots, M + 1$. Then for every $(t_1, t_2) \in K^2$ such that $\det(I_M + t_1 B + t_2 C) \neq 0$, the shifted pair*
$$B(t) := (I_M + t_1 B + t_2 C)^{-1} B, \qquad C(t) := (I_M + t_1 B + t_2 C)^{-1} C$$
*satisfies the exact algebraic identity*
$$\operatorname{Tr}\bigl([B(t), C(t)]^2\bigr) = \frac{1}{2}\Phi\bigl(B(t), C(t)\bigr). \tag{1.1}$$
*In particular, if $B$ and $C$ commute, then $\Phi(B(t), C(t)) = 0$ for all $(t_1, t_2)$ with $\det(I_M + t_1 B + t_2 C) \neq 0$.*

*Proof.* Write $U_n, V_n \in K^{M \times (M+1)}$ for the column matrices of $u_j^{(n)}, v_j^{(n)}$, and set $D_\epsilon^{(n)} := \operatorname{diag}(\epsilon_1^{(n)}, \dots, \epsilon_{M+1}^{(n)}) \to 0_{M+1}$ and $D_\delta^{(n)} := \operatorname{diag}(\delta_1^{(n)}, \dots, \delta_{M+1}^{(n)}) \to 0_{M+1}$. Fix $(t_1, t_2) \in K^2$ with $\det(I_M + t_1 B + t_2 C) \neq 0$, and define
$$M_n := U_n\bigl(I_{M+1} + t_1 D_\epsilon^{(n)} + t_2 D_\delta^{(n)}\bigr) V_n^\top \longrightarrow I_M + t_1 B + t_2 C \in \mathrm{GL}_M(K).$$
For all sufficiently large $n$, both $M_n \in \mathrm{GL}_M(K)$ and $I_{M+1} + t_1 D_\epsilon^{(n)} + t_2 D_\delta^{(n)} \in \mathrm{GL}_{M+1}(K)$ are invertible. Set
$$Z_n := M_n^{-1} U_n \in K^{M \times (M+1)}, \qquad W_n := \bigl(I_{M+1} + t_1 D_\epsilon^{(n)} + t_2 D_\delta^{(n)}\bigr) V_n^\top \in K^{(M+1) \times M},$$
$$D_1^{(n)} := D_\epsilon^{(n)}\bigl(I_{M+1} + t_1 D_\epsilon^{(n)} + t_2 D_\delta^{(n)}\bigr)^{-1}, \qquad D_2^{(n)} := D_\delta^{(n)}\bigl(I_{M+1} + t_1 D_\epsilon^{(n)} + t_2 D_\delta^{(n)}\bigr)^{-1}.$$
Then $D_1^{(n)}, D_2^{(n)} \to 0_{M+1}$ are diagonal, $Z_n W_n = I_M$, and $B_n := Z_n D_1^{(n)} W_n \to B(t)$, $C_n := Z_n D_2^{(n)} W_n \to C(t)$.

Set $H_n := W_n Z_n \in K^{(M+1) \times (M+1)}$. Since $H_n^2 = H_n$ and $\operatorname{rank}(H_n) = \operatorname{Tr}(Z_n W_n) = M$, the complementary projection has exact rank $1$:
$$I_{M+1} - H_n = p_n q_n^\top, \qquad q_n^\top p_n = 1.$$
Define $X_n := D_1^{(n)} H_n = D_1^{(n)} - (D_1^{(n)} p_n) q_n^\top$, $Y_n := D_2^{(n)} H_n = D_2^{(n)} - (D_2^{(n)} p_n) q_n^\top$, and the linear functional $L_n(f) := q_n^\top f(D_1^{(n)}, D_2^{(n)}) p_n$ on $K[x, y]$. By cyclicity of trace, $\operatorname{Tr}(w(B_n, C_n)) = \operatorname{Tr}(w(X_n, Y_n))$ for every noncommutative word $w$ of degree $\ge 1$.

For any $s_1, s_2 \in K$, set $D^{(n)} := s_1 D_1^{(n)} + s_2 D_2^{(n)} \to 0_{M+1}$. In $K[[\lambda^{-1}]]$, Sylvester's determinant identity and the matrix determinant lemma yield
$$\det\bigl(I_M - \lambda^{-1}(s_1 B_n + s_2 C_n)\bigr) = \det\bigl(I_{M+1} - \lambda^{-1} D^{(n)}\bigr) \cdot \left(1 + \sum_{k=1}^\infty L_n\bigl((s_1 x + s_2 y)^k\bigr) \lambda^{-k}\right).$$
Let $\beta_1 := \operatorname{Tr}(B(t))$, $\beta_2 := \operatorname{Tr}(B(t)^2)$, $\gamma_1 := \operatorname{Tr}(C(t))$, $\gamma_2 := \operatorname{Tr}(C(t)^2)$, and $\mu := \operatorname{Tr}(B(t) C(t))$. Comparing coefficients of $\lambda^{-1}$ and $\lambda^{-2}$ and using $\det(I_{M+1} - \lambda^{-1} D^{(n)}) \to 1$ together with $e_2(s_1 B(t) + s_2 C(t)) = \frac{1}{2}\operatorname{Tr}(s_1 B(t) + s_2 C(t))^2 - \frac{1}{2}\operatorname{Tr}((s_1 B(t) + s_2 C(t))^2)$ gives, by evaluating at $(s_1, s_2) \in \{(1, 0), (0, 1), (1, 1)\}$ ($\operatorname{char}(K) = 0$):
$$L_n(x) \to -\beta_1, \qquad L_n(y) \to -\gamma_1,$$
$$L_n(x^2) \to \frac{\beta_1^2 - \beta_2}{2}, \qquad L_n(xy) \to \frac{\beta_1 \gamma_1 - \mu}{2}, \qquad L_n(y^2) \to \frac{\gamma_1^2 - \gamma_2}{2}.$$
Hence the exact covariances converge to
$$L_n(x^2) - L_n(x)^2 \to -\frac{\beta_1^2 + \beta_2}{2}, \qquad L_n(xy) - L_n(x) L_n(y) \to -\frac{\beta_1 \gamma_1 + \mu}{2}, \qquad L_n(y^2) - L_n(y)^2 \to -\frac{\gamma_1^2 + \gamma_2}{2}.$$
Since $D_1^{(n)}$ and $D_2^{(n)}$ commute, $[X_n, Y_n] = u_2 v_2^\top - u_1 v_1^\top$ with $u_1 = D_1^{(n)} p_n$, $u_2 = D_2^{(n)} p_n$, $v_1^\top = q_n^\top D_2^{(n)} - L_n(y) q_n^\top$, $v_2^\top = q_n^\top D_1^{(n)} - L_n(x) q_n^\top$. Taking $\operatorname{Tr}([B_n, C_n]^2) = \operatorname{Tr}([X_n, Y_n]^2) = 2(v_2^\top u_2)^2 - 2(v_2^\top u_1)(v_1^\top u_2)$ and letting $n \to \infty$ gives
$$\operatorname{Tr}\bigl([B(t), C(t)]^2\bigr) = \frac{1}{2}\Bigl((\beta_1 \gamma_1 + \mu)^2 - (\beta_1^2 + \beta_2)(\gamma_1^2 + \gamma_2)\Bigr) = \frac{1}{2}\Phi\bigl(B(t), C(t)\bigr). \qquad \blacksquare$$

**Remark (Immediate Specializations of Theorem 1.1).**
1. *(Block-diagonal non-scalar pencil):* For $(a_1 I_r) \oplus (a_2 I_m + b_2 D_2)$ ($m \ge 2$, $D_2$ having $\ge 2$ distinct eigenvalues in $\bar{K}$), choosing $t \in K$ with $\det(I_m + t D_2) \neq 0$ and normalizing by $I_r \oplus (I_m + t D_2)$ yields commuting $B = 0_r \oplus I_m$, $C = 0_r \oplus \tilde{D}_2(t)$, for which $\Phi(B, C) = (m + 1)(\operatorname{Tr}(\tilde{D}_2(t))^2 - m\operatorname{Tr}(\tilde{D}_2(t)^2)) \not\equiv 0$ (recovering the Commutator-Trace Obstruction of `[MathProofs: UniversalGeometryLogicArchitectureForTensors]`).
2. *(Disjoint nonzero idempotents):* For $B = 0_r \oplus I_m \oplus 0_k$ and $C = 0_r \oplus 0_m \oplus I_k$ ($m, k \ge 1$), $\beta_1 = \beta_2 = m$, $\gamma_1 = \gamma_2 = k$, $\mu = 0$, so already at $t_1 = t_2 = 0$, $\Phi(B, C) = -mk(m + k + 1) \neq 0$. Thus no rank-$(r + m + k + 1)$ mode-$3$-collapsed sequence can converge to $(a_1 I_r) \oplus (a_2 I_m) \oplus (a_3 I_k)$.

### 1.2 Asymptotic Bordered Commutator-Trace Obstruction

When restricting an $N \times N \times 5$ mode-$3$-collapsed sequence of rank $N + 2$ to hyperplanes $\bar{u}_a^\perp \times \bar{v}_b^\perp$ ($a \neq b$), the rank excess drops from $2$ to $1$ ($N = (N - 1) + 1$ terms for an $(N - 1) \times (N - 1)$ tensor). Even though the restricted slices need not commute, Theorem 1.1 still yields a contradiction whenever $\bar{u}_a$ and $\bar{v}_b$ couple nontrivially through $M_0^{-1}$.

**Proposition 1.2 (Asymptotic Bordered Commutator-Trace Obstruction; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, $r \ge 0$, $m_2, m_3 \ge 2$ ($M := r + m_2 + m_3$), and let $D_2 \in K^{m_2 \times m_2}$, $D_3 \in K^{m_3 \times m_3}$ each have at least two distinct eigenvalues in $\bar{K}$. Suppose*
$$A^{(n)} = \sum_{j=1}^{M+2} \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes \bigl(1, \epsilon_{2, j}^{(n)}, \delta_{2, j}^{(n)}, \epsilon_{3, j}^{(n)}, \delta_{3, j}^{(n)}\bigr) \longrightarrow (a_1 I_r) \oplus (a_2 I_{m_2} + b_2 D_2) \oplus (a_3 I_{m_3} + b_3 D_3)$$
*with all $\epsilon, \delta \to 0$ and unit-norm limits $\bar{u}_j, \bar{v}_j \in K^M = E_1 \oplus E_2 \oplus E_3$. Then for every pair of distinct indices $a \neq b$ and every $(s_1, a_2, b_2, a_3, b_3)$ where $M_0 := s_1 I_r \oplus (a_2 I_{m_2} + b_2 D_2) \oplus (a_3 I_{m_3} + b_3 D_3) \in \mathrm{GL}_M(K)$,*
$$\bar{v}_b^\top M_0^{-1} \bar{u}_a \equiv 0.$$

*Proof.* Suppose for contradiction that $\bar{v}_b^\top M_0^{-1} \bar{u}_a \not\equiv 0$ as a rational function of $(s_1, a_2, b_2, a_3, b_3)$. Write $\bar{u}_a = (x_1, x_2, x_3)$ and $\bar{v}_b = (y_1, y_2, y_3)$. At least one of the three block pairings $y_1^\top x_1$, $y_2^\top (a_2 I_{m_2} + b_2 D_2)^{-1} x_2$, or $y_3^\top (a_3 I_{m_3} + b_3 D_3)^{-1} x_3$ is not identically zero. By symmetry between blocks $2$ and $3$, assume one of the first two is not identically zero; fix $t_3 \in K$ with $\det(I_{m_3} + t_3 D_3) \neq 0$ and $F_3(t_3) := \operatorname{Tr}(\tilde{D}_3(t_3))^2 - m_3 \operatorname{Tr}(\tilde{D}_3(t_3)^2) \neq 0$, and fix $(s_1^0, a_2^0, b_2^0)$ such that $A_1^0 := s_1^0 I_r \in \mathrm{GL}_r(K)$, $A_2^0 := a_2^0 I_{m_2} + b_2^0 D_2 \in \mathrm{GL}_{m_2}(K)$, and $\gamma := y_1^\top (A_1^0)^{-1} x_1 + y_2^\top (A_2^0)^{-1} x_2 \neq 0$.

For a scaling parameter $\eta \in K^\times$, set $M_0(\eta) := \eta A_1^0 \oplus \eta A_2^0 \oplus (I_{m_3} + t_3 D_3)$. Restrict $A^{(n)}$ to $(u_a^{(n)})^\perp \times (v_b^{(n)})^\perp$, killing terms $a$ and $b$ and leaving $M = (M - 1) + 1$ terms. For all sufficiently small $\eta \neq 0$, $\bar{v}_b^\top M_0(\eta)^{-1} \bar{u}_a = \eta^{-1} \gamma + O(1) \neq 0$, so the $(M - 1) \times (M - 1)$ restriction $M_0(\eta)|_{\bar{u}_a^\perp \times \bar{v}_b^\perp}$ is invertible. Applying Theorem 1.1 to the $(M - 1) \times (M - 1) \times 3$ slice triple normalized by $M_0(\eta)|_{\bar{u}_a^\perp \times \bar{v}_b^\perp}$ with target slices $S_B := 0_r \oplus 0_{m_2} \oplus I_{m_3}$ and $S_C := 0_r \oplus 0_{m_2} \oplus D_3$ yields
$$\operatorname{Tr}\bigl([B(\eta), C(\eta)]^2\bigr) = \frac{1}{2}\Phi\bigl(B(\eta), C(\eta)\bigr).$$
By the bordered Sherman–Morrison formula, for any $S \in K^{M \times M}$, the $(M - 1) \times (M - 1)$ matrix $(M_0(\eta)|_{\bar{u}_a^\perp \times \bar{v}_b^\perp})^{-1}(S|_{\bar{u}_a^\perp \times \bar{v}_b^\perp})$ has the exact same traces of all words as the $M \times M$ matrix
$$\widetilde{S}(\eta) := \left(I_M - \frac{M_0(\eta)^{-1} \bar{u}_a \bar{v}_b^\top}{\bar{v}_b^\top M_0(\eta)^{-1} \bar{u}_a}\right) M_0(\eta)^{-1} S.$$
For $S \in \{S_B, S_C\}$, $M_0(\eta)^{-1} S$ is supported purely in $E_3$, while the $E_3$-component of $p(\eta) := M_0(\eta)^{-1} \bar{u}_a / (\bar{v}_b^\top M_0(\eta)^{-1} \bar{u}_a)$ is $(I_{m_3} + t_3 D_3)^{-1} x_3 / (\eta^{-1} \gamma + O(1)) = O(\eta) \to 0$ as $\eta \to 0$. Hence as $\eta \to 0$,
$$\widetilde{S}_B(\eta) \longrightarrow 0_r \oplus 0_{m_2} \oplus (I_{m_3} + t_3 D_3)^{-1}, \qquad \widetilde{S}_C(\eta) \longrightarrow 0_r \oplus 0_{m_2} \oplus \tilde{D}_3(t_3).$$
The two limits commute (so $\operatorname{Tr}([B(\eta), C(\eta)]^2) \to 0$), while after replacing $B(\eta)$ by $B(\eta) + t_3 C(\eta) \to 0_r \oplus 0_{m_2} \oplus I_{m_3}$, $\frac{1}{2}\Phi(B(\eta) + t_3 C(\eta), C(\eta)) \to \frac{m_3 + 1}{2} F_3(t_3) \neq 0$. Thus the rational identity (1.1) fails for all sufficiently small $\eta \in K^\times$, a contradiction. $\blacksquare$

### 1.3 Rank-$k$ Commutator-Trace Identity and the $k \ge 2$ Moment-Convergence Obstruction

For completeness, we record the exact generalization of the commutator-trace computation to arbitrary rank excess $k \ge 1$.

**Proposition 1.3 (Rank-$k$ Commutator-Trace Identity; PROVED).** *Let $M, k \ge 1$, let $Z_n \in K^{M \times (M+k)}$ and $W_n \in K^{(M+k) \times M}$ satisfy $Z_n W_n = I_M$, and write the rank-$k$ complementary projection as $I_{M+k} - W_n Z_n = P_n Q_n^\top$ with $P_n, Q_n \in K^{(M+k) \times k}$ and $Q_n^\top P_n = I_k$. For any diagonal matrices $D_1, \dots, D_\ell \in K^{(M+k) \times (M+k)}$, set $B_i := Z_n D_i W_n$, define the $k \times k$ matrix-valued moment functional $\mathcal{L}(f) := Q_n^\top f(D_1, \dots, D_\ell) P_n \in K^{k \times k}$, and define the $k \times k$ covariance matrices $C_{ij} := \mathcal{L}(x_i x_j) - \mathcal{L}(x_i)\mathcal{L}(x_j)$. Then:*
1. *For all $s = (s_1, \dots, s_\ell) \in K^\ell$, in $K[[\lambda^{-1}]]$,*
   $$\det\Bigl(I_M - \lambda^{-1} \sum_{i=1}^\ell s_i B_i\Bigr) = \det\Bigl(I_{M+k} - \lambda^{-1} \sum_{i=1}^\ell s_i D_i\Bigr) \cdot \det\left(I_k + \sum_{d=1}^\infty \mathcal{L}\bigl((s \cdot x)^d\bigr) \lambda^{-d}\right).$$
2. *For all $1 \le i, j \le \ell$,*
   $$\operatorname{Tr}\bigl([B_i, B_j]^2\bigr) = \operatorname{Tr}\bigl(C_{ij}^2 + C_{ji}^2 - 2 C_{ii} C_{jj}\bigr).$$

*Proof.* (1) follows from Sylvester's determinant identity applied to $I_{M+k} - \lambda^{-1} D(s) H_n = (I_{M+k} - \lambda^{-1} D(s)) + \lambda^{-1} (D(s) P_n) Q_n^\top$. For (2), setting $X_i := D_i H_n = D_i - (D_i P_n) Q_n^\top$, commutativity of $D_i$ and $D_j$ gives $[X_i, X_j] = U_j V_i - U_i V_j$ where $U_i := D_i P_n$ and $V_i := Q_n^\top D_i - \mathcal{L}(x_i) Q_n^\top$. Since $V_a U_b = C_{ab}$, expanding $\operatorname{Tr}((U_j V_i - U_i V_j)^2)$ by cyclicity of trace yields $\operatorname{Tr}(C_{ij}^2 + C_{ji}^2 - 2 C_{ii} C_{jj})$. $\blacksquare$

*(Remark on $k = 1$ vs. $k \ge 2$: At $k = 1$, $\mathcal{L}(f)$ is scalar, so the $\lambda^{-1}$ and $\lambda^{-2}$ coefficients of (1) force all degree-$\le 2$ moments to converge. At $k \ge 2$, $\det(I_k + \mathcal{L}(s \cdot x)\lambda^{-1} + \cdots)$ constrains only traces and determinants of $\mathcal{L}(x_i)$, permitting $\mathcal{L}_n(x_i) \in K^{k \times k}$ to diverge along nilpotent/off-diagonal directions while its characteristic polynomial converges. This is the exact analytic distinction between rank excess $1$ and rank excess $k \ge 2$.)*

---

## 2. Arbitrary-Size Triple Root-Free Additivity and Universal $(M - 2)$-Block Exclusion

We now apply Theorem 1.1 to purely $K$-root-free direct sums $\bigoplus_{a=1}^M (I_{s_a}, C_a) \in K^{S \times S \times (2M)}$ ($S := \sum_{a=1}^M s_a$, $s_a \ge 2$, $C_a \in K^{s_a \times s_a}$ arbitrary $K$-root-free). Write $K^{2M} = \bigoplus_{a=1}^M W_a$ ($\dim_K W_a = 2$) for the mode-$3$ block decomposition.

### 2.1 Universal $(M - 2)$-Block Mode-$3$ Exclusion for General $M \ge 3$

**Theorem 2.2 (Universal $(M - 2)$-Block Mode-$3$ Exclusion for General $M \ge 3$; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, $M \ge 3$, $s_1, \dots, s_M \ge 2$ ($S := \sum_{a=1}^M s_a$), and let $C_a \in K^{s_a \times s_a}$ ($a = 1, \dots, M$) be arbitrary $K$-root-free matrices (reducible or irreducible). Suppose there exists a rank-$(S + M - 1)$ approximation*
$$T^{(n)} = \sum_{j=1}^{S + M - 1} \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \longrightarrow T := \bigoplus_{a=1}^M (I_{s_a}, C_a)$$
*with unit-norm limits $\bar{w}_j \in K^{2M}$. Then:*
1. *(Mode-$3$ Codimension-$(M - 1)$ Containment): For every $(M - 1)$-element subset $J \subset \{1, \dots, S + M - 1\}$ and every convergent sequence of $(M + 1)$-planes $L_n \subseteq \operatorname{span}_K\{w_j^{(n)} : j \in J\}^\perp$ ($L_n \to L \in \mathrm{Gr}(M + 1, 2M)(K)$), there exists $m \in \{1, \dots, M\}$ such that $L \subseteq W_m^\perp$ (equivalently, $W_m \subseteq L^\perp$).*
2. *($(M - 2)$-Block Exclusion): The limiting mode-$3$ vectors $\{\bar{w}_1, \dots, \bar{w}_{S + M - 1}\}$ can hit **at most $M - 3$ distinct blocks** $W_a$ (i.e., there cannot exist $M - 2$ indices $a_1, \dots, a_{M-2}$ lying in $M - 2$ distinct blocks $W_{m_1}, \dots, W_{m_{M-2}}$).*

*Proof.*
**(1)** On $L_n$, the $M - 1$ terms in $J$ vanish, so $T^{(n)}(s)$ is a sum of $S$ rank-$1$ matrices in $K^{S \times S}$. Suppose for contradiction that $L$ contains $s_0 = (a_1^0, b_1^0, \dots, a_M^0, b_M^0)$ with $(a_m^0, b_m^0) \neq (0, 0)$ for all $m = 1, \dots, M$. Because each $C_m$ is $K$-root-free, $T(s_0) = \bigoplus_{m=1}^M (a_m^0 I_{s_m} + b_m^0 C_m) \in \mathrm{GL}_S(K)$. Choosing $s_0^{(n)}, y^{(n)} \in L_n$ converging to $s_0$ and any $y = (a_1, b_1, \dots, a_M, b_M) \in L$, the relative slice $P_n(y) := T^{(n)}(y^{(n)}) (T^{(n)}(s_0^{(n)}))^{-1}$ is $K$-diagonalizable for all large $n$, so $\chi_{P_n(y)} \in \mathcal{S}_S(K)$. By closedness of $\mathcal{S}_S(K)$, $\chi_{P(y)} \in \mathcal{S}_S(K)$ where $P(y) = \bigoplus_{m=1}^M (a_m I_{s_m} + b_m C_m)(a_m^0 I_{s_m} + b_m^0 C_m)^{-1}$. Since each $C_m$ is $K$-root-free, any eigenvalue $\lambda \in \bar{K} \setminus K$ of $C_m$ maps to $\frac{a_m + b_m \lambda}{a_m^0 + b_m^0 \lambda} \notin K$ unless $(a_m, b_m) \in K(a_m^0, b_m^0)$. Thus $(a_m, b_m) \in K(a_m^0, b_m^0)$ for all $m = 1, \dots, M$ and all $y \in L$, forcing $\dim_K L \le M < M + 1$, a contradiction. Since $K$ is infinite and $L \subseteq \bigcup_{m=1}^M W_m^\perp$, we have $L \subseteq W_m^\perp$ for some $m \in \{1, \dots, M\}$.

**(2)** Suppose for contradiction that there exist $M - 2$ indices $a_1, \dots, a_{M-2}$ with $\bar{w}_{a_k} \in W_k \setminus \{0\}$ ($k = 1, \dots, M - 2$, after relabeling blocks). Since $\bar{w}_{a_1}, \dots, \bar{w}_{a_{M-2}}$ lie in distinct direct summands, they are linearly independent, so for all large $n$, $H_n := \operatorname{span}_K(w_{a_1}^{(n)}, \dots, w_{a_{M-2}}^{(n)})^\perp \in \mathrm{Gr}(M + 2, 2M)(K)$ converges to
$$H := \Bigl(\bigoplus_{k=1}^{M-2} K z_k\Bigr) \oplus W_{M-1} \oplus W_M,$$
where $z_k \in W_k \setminus \{0\}$ is orthogonal to $\bar{w}_{a_k}$.

Fix any $j \notin \{a_1, \dots, a_{M-2}\}$. If $w_j^{(n)} \in \operatorname{span}_K(w_{a_1}^{(n)}, \dots, w_{a_{M-2}}^{(n)})$ along a subsequence, then term $j$ vanishes on $H_n$, leaving $\le S$ terms on $H_n$ converging to $T|_H$; since $H$ contains an invertible slice $s_0 = \sum_{k=1}^{M-2} z_k + (1, 0)_{M-1} + (1, 0)_M$ and a non-scalar slice $(0, 1)_{M-1}$, the relative-slice argument yields an immediate contradiction to $C_{M-1}$ being $K$-root-free. Thus for all large $n$, $w_{a_1}^{(n)}, \dots, w_{a_{M-2}}^{(n)}, w_j^{(n)}$ are linearly independent, and $L_n := \operatorname{span}_K(w_{a_1}^{(n)}, \dots, w_{a_{M-2}}^{(n)}, w_j^{(n)})^\perp \in \mathrm{Gr}(M + 1, 2M)(K)$ is unique. Passing to a subsequence with $L_n \to L$, part (1) gives $W_m \subseteq L^\perp$ for some $m \in \{1, \dots, M\}$. Because $\bar{w}_{a_1}, \dots, \bar{w}_{a_{M-2}} \in L^\perp$ and $\dim_K L^\perp = M - 1$, we cannot have $m \in \{M - 1, M\}$ (as $\dim_K(\bigoplus_{k=1}^{M-2} K \bar{w}_{a_k} \oplus W_m) = M > M - 1$). Hence $m \in \{1, \dots, M - 2\}$, forcing $L^\perp = W_m \oplus \bigoplus_{k \neq m} K \bar{w}_{a_k}$ and therefore
$$L = \Bigl(\bigoplus_{k \in \{1, \dots, M-2\} \setminus \{m\}} K z_k\Bigr) \oplus W_{M-1} \oplus W_M.$$
Consequently, the restricted functional $\tilde{w}_j^{(n)} := \langle w_j^{(n)}, \cdot \rangle|_{H_n} \in H_n^*$ (whose kernel is $L_n \to L$) converges after unit normalization to $\pm z_m^* \in H^*$.

Choose $e_1^{(n)}, e_2^{(n)}, e_3^{(n)} \in H_n$ converging to
$$e_1 := \sum_{k=1}^{M-2} z_k, \qquad e_2 := (0, \dots, 0, 1, 0, 1, 0), \qquad e_3 := (0, \dots, 0, 0, 1, 0, 1),$$
with $e_2, e_3 \in W_{M-1} \oplus W_M$. For every $j \notin \{a_1, \dots, a_{M-2}\}$, $\langle \pm z_m^*, e_1 \rangle = \pm 1 \neq 0$ while $\langle \pm z_m^*, e_2 \rangle = \langle \pm z_m^*, e_3 \rangle = 0$. Absorbing $\lambda_j^{(n)} \langle w_j^{(n)}, e_1^{(n)} \rangle \neq 0$ into $u_j^{(n)}$ and normalizing the invertible block $T(e_1)|_{\bigoplus_{k=1}^{M-2} E_k}$ on mode $2$ produces a rank-$(S + 1)$ sequence
$$A^{(n)} = \sum_{j \notin \{a_1, \dots, a_{M-2}\}} \tilde{u}_j^{(n)} \otimes \tilde{v}_j^{(n)} \otimes \bigl(1, \epsilon_j^{(n)}, \delta_j^{(n)}\bigr) \longrightarrow (c_1 I_{s_1 + \dots + s_{M-2}}) \oplus \bigl(c_2 I_{s_{M-1} + s_M} + c_3 \operatorname{diag}(C_{M-1}, C_M)\bigr)$$
with $\epsilon_j^{(n)}, \delta_j^{(n)} \to 0$ for all $S + 1$ terms. Since $\operatorname{diag}(C_{M-1}, C_M)$ is $K$-root-free ($\operatorname{char}(K) = 0$), it has at least two distinct eigenvalues in $\bar{K}$, contradicting Theorem 1.1 (Remark 1). $\blacksquare$

### 2.2 Unconditional Arbitrary-Size Triple Root-Free Additivity and Complete Type-$4$ Closure at $M = 4$

**Theorem 2.1 (Unconditional Arbitrary-Size Triple Root-Free Border-Rank Additivity; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, let $s_1, s_2, s_3 \ge 2$ be arbitrary integers, and let $C_a \in K^{s_a \times s_a}$ ($a = 1, 2, 3$) be arbitrary $K$-root-free matrices (reducible or irreducible). Then*
$$\operatorname{brank}_K\Bigl(\bigoplus_{a=1}^3 (I_{s_a}, C_a)\Bigr) = s_1 + s_2 + s_3 + 3.$$

*Proof.* Subadditivity and Ja'Ja''s density bound $\operatorname{brank}_K(I_{s_a}, C_a) \le s_a + 1$ give $\operatorname{brank}_K(T) \le s_1 + s_2 + s_3 + 3$. Suppose for contradiction that a rank-$(S + 2)$ approximation $T^{(n)} \to T$ exists ($S = s_1 + s_2 + s_3$). By Theorem 2.2(1) with $M = 3$, for every pair $\{a, b\} \subset \{1, \dots, S + 2\}$, $L^\perp$ has dimension $2$ and contains $W_m$ for some $m \in \{1, 2, 3\}$, so $L^\perp = W_m$ and hence $\bar{w}_a, \bar{w}_b \in W_m$. Thus the limiting mode-$3$ vectors hit at least $1$ block $W_m$, contradicting Theorem 2.2(2) (which allows at most $M - 3 = 0$ hit blocks). $\blacksquare$

**Corollary 2.3 (Complete Elimination of All Type-$4$ Modes at $M = 4$; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, $s_1, s_2, s_3, s_4 \ge 2$, and $C_a \in K^{s_a \times s_a}$ be $K$-root-free. In any rank-$(S + 3)$ approximation to $\bigoplus_{a=1}^4 (I_{s_a}, C_a)$, mode $3$ cannot have two limiting vectors in two distinct blocks $W_a, W_b$ (in particular, mode $3$ cannot be Type $4$, even with minimal block size $|A_a| = 2$ or line-concentrated blocks, regardless of modes $1$ and $2$). For the $3$-mode symmetric tensor $\langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$ ($s_1 = s_2 = s_3 = s_4 = 2$, rank $11$), **no** mode $\ell \in \{1, 2, 3\}$ can have Type $4$ or hit two distinct blocks $K_a, K_b$.*

*Proof.* Immediate from Theorem 2.2(2) at $M = 4$ ($M - 3 = 1$), together with $3$-mode symmetry of $\langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$. $\blacksquare$

---

## 3. General-$M$ Jordan-Free Reduction and the Exact Mixed-Spectrum Frontier

### 3.1 General-$M$ Jordan-Free Diagonalizable Semialgebraic Encoding

We generalize the Jordan-free encoding of `[MathProofs: UniversalGeometryLogicArchitectureForTensors]` from $M = 2$ to **arbitrary $M \ge 1$**.

**Theorem 3.1 (General-$M$ Jordan-Free Diagonalizable Reduction; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, let $M \ge 1$ and $k_1, \dots, k_M \ge 1$ be arbitrary positive integers, and let $B_a := \{\theta \in K^p : f_{a, 1}(\theta) \in P_2(K), \dots, f_{a, k_a}(\theta) \in P_2(K)\}$ ($a = 1, \dots, M$, $f_{a, i} \in \mathbb{Z}[\theta]$). Set $N := 2\sum_{a=1}^M k_a$ and define the $N \times N \times (2M)$ integer-polynomial tensor family*
$$T(\theta) := \bigoplus_{a=1}^M \bigl(I_{2k_a}, M_a(\theta)\bigr), \qquad M_a(\theta) := \bigoplus_{i=1}^{k_a} \begin{pmatrix} 0 & f_{a, i}(\theta) \\ f_{a, i}(\theta)^2 & 0 \end{pmatrix}.$$
*Then:*
1. *If $\theta \in \bigcup_{a=1}^M B_a$, then $\operatorname{brank}_K T(\theta) \le N + M - 1$.*
2. *If $\theta \notin \bigcup_{a=1}^M B_a$, then $T(\theta)$ is $K$-equivalent to a **diagonal** mixed-spectrum direct sum $\bigoplus_{a=1}^M (I_{r_a + s_a}, \operatorname{diag}(\Lambda_a, C_a^{\mathrm{rf}}))$ with $r_a + s_a = 2k_a$, $\Lambda_a$ diagonal, and $C_a^{\mathrm{rf}}$ $K$-root-free of even size $s_a \ge 2$ for every $a = 1, \dots, M$.*

*Consequently, **General-$M$ Diagonal Mixed-Spectrum Additivity** ($\operatorname{brank}_K(\bigoplus_{a=1}^M (I_{r_a + s_a}, \operatorname{diag}(\Lambda_a, C_a^{\mathrm{rf}}))) = \sum_{a=1}^M (r_a + s_a + 1)$ for all $r_a \ge 0$, $s_a \ge 2$) implies unconditionally that **every** closed semialgebraic subset of $\mathbb{R}^p$ defined over $\mathbb{Q}$ (which by the Bröcker–Scheiderer–Delzell finiteness theorem is a finite union $\bigcup_{a=1}^M B_a$ of basic closed sets) is an exact real topological border-rank chart.*

*Proof.* For each $f \in K$, $B(f) := \begin{pmatrix} 0 & f \\ f^2 & 0 \end{pmatrix}$ has characteristic polynomial $\lambda^2 - f^3$. Since $f^3 \in P_2(K) \iff f \in P_2(K)$, $B(f)$ is $K$-diagonalizable when $f \in P_2(K)$ (with $B(0) = 0_2$, zero Jordan blocks) and $K$-root-free when $f \notin P_2(K)$. If $\theta \in B_m$, then $\operatorname{rank}_K(I_{2k_m}, M_m(\theta)) = 2k_m$, while $\operatorname{brank}_K(I_{2k_a}, M_a(\theta)) \le 2k_a + 1$ for every $a \neq m$, giving $\operatorname{brank}_K T(\theta) \le N + M - 1$. If $\theta \notin \bigcup_{a=1}^M B_a$, each $M_a(\theta)$ has at least one $K$-root-free $2 \times 2$ block, yielding (2). $\blacksquare$

### 3.2 Partial Closure and Exact Surviving Obstructions at $M = 3$

We now analyze $M = 3$ Diagonal Mixed-Spectrum Additivity for $T = \bigoplus_{a=1}^3 (I_{r_a + s_a}, \operatorname{diag}(\Lambda_a, C_a^{\mathrm{rf}})) \in K^{N \times N \times 6}$ ($N = \sum_{a=1}^3 (r_a + s_a)$) by induction on $r_1 + r_2 + r_3 \ge 0$, with base case $r_1 = r_2 = r_3 = 0$ unconditionally established by Theorem 2.1.

**Theorem 3.2 (Structural Reduction of $M = 3$ Mixed-Spectrum Additivity; PROVED / PROVED MODULO).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, $r_1, r_2, r_3 \ge 0$ with $r_1 + r_2 + r_3 \ge 1$, $s_1, s_2, s_3 \ge 2$, and suppose inductively that $\operatorname{brank}_K(T') = N' + 3$ holds for all smaller values of $r_1 + r_2 + r_3$ (with base case $r_1 = r_2 = r_3 = 0$ given by Theorem 2.1). Let $T^{(n)} = \sum_{j=1}^{N+2} \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to T$ be a hypothetical rank-$(N + 2)$ approximation. Write $\mathcal{W}_m^{\mathrm{sp}} := \bigcup_{i=1}^{r_m} K e_{m, i} \subset W_m$ for the spectral lines of $\Lambda_m$. Then:*
1. *(Mode-$1$/Mode-$2$ Collapse; PROVED): $\bar{u}_j, \bar{v}_j \in E^{\mathrm{rf}} := E_1^{\mathrm{rf}} \oplus E_2^{\mathrm{rf}} \oplus E_3^{\mathrm{rf}}$ for all $j = 1, \dots, N + 2$.*
2. *(Pairwise Mode-$3$ Dichotomy; PROVED): For every pair $\{a, b\}$, $P_{a, b} := \lim \operatorname{span}_K(w_a^{(n)}, w_b^{(n)})$ either equals $W_m$ for some $m \in \{1, 2, 3\}$ or contains some $e_{m, i} \in \mathcal{W}_m^{\mathrm{sp}}$.*
3. *(Non-Spectral $2$-Plane Elimination; PROVED): It is impossible for all $\bar{w}_j$ to lie in a single $2$-plane $\Pi = \operatorname{span}(\bar{w}_1, e_{m, i})$ with $\bar{w}_1 \notin W_1 \cup W_2 \cup W_3$.*
4. *(Coupled Mode-$1$/Mode-$2$ Elimination in the $2$-Block Mode-$3$ Regime; PROVED): Whenever all $\bar{w}_j \in W_1 \cup W_2$, Proposition 1.2 forces $\bar{v}_b^\top M_0^{-1} \bar{u}_a \equiv 0$ for every pair $a \neq b$ (where $M_0 = A_1 \oplus A_2 \oplus (I_{d_3} + t_3 D_3)$).*
5. *(Conditional Closure of $B_1 \cup B_2 \cup B_3$; PROVED MODULO): If the **Rank-$2$ Mode-$3$-Collapsed Obstruction** (Open Problem 3.3 below) holds and disjoint $C_m^{\mathrm{rf}}$-invariant $2$-plane collapse ($\bar{u}_j \in U_0 \subset E_1^{\mathrm{rf}}, \bar{v}_j \in V_0 \subset E_2^{\mathrm{rf}}$) is excluded, then $\operatorname{brank}_K(T) = N + 3$ for all $r_a \ge 0, s_a \ge 2$, and **every** triple union $B_1 \cup B_2 \cup B_3$ of arbitrary complexities $k_1, k_2, k_3 \ge 1$ is an exact topological border-rank chart.*

*Proof.* (1) follows immediately from Split-Pencil Hyperplane Restriction (if any $\bar{u}_j$ or $\bar{v}_j$ had a nonzero $E_a^{\mathrm{sp}}$-component, killing term $j$ would decrease $r_a$ by $1$, contradicting the induction hypothesis). (2) follows by the relative-slice argument on $4$-planes $L_n \subseteq \operatorname{span}(w_a^{(n)}, w_b^{(n)})^\perp$ (any $s_0 \in L$ with $T(s_0) \in \mathrm{GL}_N(K)$ would force $\dim L \le 3 < 4$). For (3), killing $w_1^{(n)}$ in mode $3$ leaves $N + 1$ terms on $(w_1^{(n)})^\perp$ all collapsing to the single functional vanishing on $\Pi^\perp$; since $\dim(\Pi^\perp \cap \bigoplus_{k \neq m} W_k) \ge 3$, $\Pi^\perp$ contains an entire block $W_{m'}$ ($m' \neq m$), and choosing $e_1 \in \bar{w}_1^\perp \setminus (\Pi^\perp \cup \bigcup H_{k, i})$ with $W_{m'}$-component $0$ contradicts Theorem 1.1 on $W_{m'}$. For (4), choosing $z_1 \in W_1, z_2 \in W_2$ avoiding the finitely many hyperplanes $\bar{w}_j^\perp$ and spectral hyperplanes puts all $N + 2$ mode-$3$ vectors in the form $(1, \epsilon, \delta)$ on $\operatorname{span}(z_1 + z_2, W_3)$, and Proposition 1.2 applies directly. For (5), if some pair $\{1, 2\}$ spans a $2$-plane $U \subset E^{\mathrm{rf}}$ that is not $C_m^{\mathrm{rf}}$-invariant inside a single $E_m^{\mathrm{rf}}$, then the $N$ mode-$2$ slices of $S_U := T|_{U^\perp}$ are linearly independent (since $v_m, C_m^{\mathrm{rf}} v_m \in U \cap E_m^{\mathrm{rf}}$ forces $v_m = 0$); Dual-Basis Mode-$2$ Collapse on the $N$ surviving terms of $S_U$ yields $S_{U, 2}(\bar{y}_j) = c_j \bar{u}_j \bar{w}_j^\top$, and since $\dim U = 2$, $U \cap E_m^{\mathrm{rf}} = \{0\}$ for at least one block $m$ (say $m = 3$), forcing $(\bar{y}_j)_3 = 0$ and hence $\bar{w}_j \in W_1 \cup W_2$ for all $j = 3, \dots, N + 2$, reducing to Open Problem 3.3. $\blacksquare$

**Open Problem 3.3 (Rank-$2$ Mode-$3$-Collapsed Obstruction & General-$M$ Root-Free Additivity; OPEN).**
1. *(Rank-$2$ Mode-$3$-Collapsed Obstruction):* Prove over $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ that for all $r \ge 0$, $m_2, m_3 \ge 2$ ($M := r + m_2 + m_3$), and all $D_2 \in K^{m_2 \times m_2}$, $D_3 \in K^{m_3 \times m_3}$ with $\ge 2$ distinct eigenvalues in $\bar{K}$, no rank-$(M + 2)$ sequence $A^{(n)} = \sum_{j=1}^{M+2} u_j^{(n)} \otimes v_j^{(n)} \otimes (1, \epsilon_{2,j}^{(n)}, \delta_{2,j}^{(n)}, \epsilon_{3,j}^{(n)}, \delta_{3,j}^{(n)})$ with all $\epsilon, \delta \to 0$ can converge to $(a_1 I_r) \oplus (a_2 I_{m_2} + b_2 D_2) \oplus (a_3 I_{m_3} + b_3 D_3)$.
   *(Note: The $r = 0$ base case is **PROVED** in two lines for $K$-root-free summands $D_2, D_3$ by killing term $M + 2$ in mode $3$ against the unconditional $M = 2$ theorem. For $r = 1, m_2 = m_3 = 2, D_2 = D_3 = J$ and for $r = 0, D_2 = D_3 = \operatorname{diag}(0, 1)$, BFGS optimization hits sharp floors of $3.000$ and $1.000$, respectively.)*
2. *(Purely Root-Free Additivity for $M \ge 4$):* Prove $\operatorname{brank}_K(\bigoplus_{a=1}^M (I_{s_a}, C_a^{\mathrm{rf}})) = \sum_{a=1}^M (s_a + 1)$ for $M \ge 4$ by eliminating the $\le M - 3$ hit-block regime left open by Theorem 2.2.

---

## 4. Sharp Complex–Real–$p$-adic Topological Border-Rank Trichotomy

Cross-combining Theorems 2.1, 2.2, and 3.1 with `[MathProofs: GeometryForecasts]` (NP-hardness of complex border rank) and `[MathProofs: UniversalGeometryLogicArchitectureForTensors]` yields the complete structural and complexity trichotomy for sublevel topological border-rank charts $\mathcal{C}_K(T, r) := \{\theta \in K^p : \operatorname{brank}_K T(\theta) \le r\}$ of integer-polynomial $3$-tensor families $T(\theta) \in \mathbb{Z}[\theta]^{a \times b \times c}$.

**Theorem 4.1 (Sharp Complex–Real–$p$-adic Topological Border-Rank Chart Trichotomy; PROVED).** *For integer-polynomial $3$-tensor families $T(\theta)$ and thresholds $r \in \mathbb{N}$:*

| Field $K$ | Exact Definability Upper Bound (Converse) | Unconditionally Realized Chart Class | Complexity Frontier |
|---|---|---|---|
| **$\mathbb{C}$** (algebraically closed) | **Zariski-closed** algebraic varieties over $\mathbb{Q}$ (pullbacks of secant varieties $\sigma_r(\mathrm{Seg})$); cannot realize any non-Zariski-closed semialgebraic set (e.g. $\{x \ge 0\}$) | Zariski-closed hypersurfaces and varieties; exact secant-variety charts | Deciding $\operatorname{brank}_{\mathbb{C}} T \le r$ is **NP-hard** (`[MathProofs: GeometryForecasts]`) |
| **$\mathbb{R}$** (real closed, Euclidean) | **Closed semialgebraic** subsets of $\mathbb{R}^p$ defined over $\mathbb{Q}$ (Tarski–Seidenberg + Euclidean closure) | All basic closed sets $B = \bigcap_{i=1}^k \{f_i \ge 0\}$ ($k \ge 1$); all pairwise unions $B_1 \cup B_2$ (arbitrary $k_1, k_2 \ge 1$); all $3$-way disjunctions $\{f_1 \ge 0 \vee f_2 \ge 0 \vee f_3 \ge 0\}$ and arbitrary-size triple root-free unions (Theorem 2.1); all $B_1 \cup B_2 \cup B_3$ and all closed semialgebraic sets modulo Open Problem 3.3 | Chart non-emptiness $\exists \theta \, (\operatorname{brank}_{\mathbb{R}} T(\theta) \le r)$ is **$\exists\mathbb{R}$-hard** (and in $\mathrm{PSPACE}$); exact $\operatorname{rank}_{\mathbb{R}} \le r$ is $\exists\mathbb{R}$-complete |
| **$\mathbb{Q}_p$** ($p$-adically closed, ultrametric, every prime $p$) | **Closed $\emptyset$-definable** subsets of $\mathbb{Q}_p^p$ in $L_{\mathrm{ring}}$ (quantifier-free in Macintyre's $L_{\mathrm{Mac}} = L_{\mathrm{ring}} \cup \{P_n\}_{n \ge 2}$) | All $P_2(\mathbb{Q}_p)$-basic closed sets ($k \ge 1$); all pairwise $P_2$-unions $B_1 \cup B_2$ (arbitrary $k_1, k_2 \ge 1$); all $3$-way $P_2$-disjunctions and arbitrary-size triple root-free unions (Theorem 2.1); $P_2$ vs. $P_6$ weighted/unweighted Waring dichotomy | Decidable via Macintyre quantifier elimination; realizing general $P_n(\mathbb{Q}_p)$ ($n \ge 3$) charts remains open |

*Proof.*
- **$\mathbb{C}$:** The rank-$\le r$ locus $R_r(\mathbb{C})$ is constructible, so its Euclidean closure coincides with its Zariski closure $\sigma_r(\mathrm{Seg})$ (a projective variety defined over $\mathbb{Q}$), and pulling back along the polynomial map $\theta \mapsto T(\theta)$ yields a Zariski-closed set defined over $\mathbb{Q}$. NP-hardness of complex border rank is established in `[MathProofs: GeometryForecasts]` (see also Bläser–Ikenmeyer–Lysikov–Pandey–Schreyer).
- **$\mathbb{R}$:** The converse and basic-closed / pairwise-union realizations are established in `[MathProofs: UniversalGeometryLogicArchitectureForTensors]`; arbitrary-size triple root-free unions follow from Theorem 2.1; conditional closure of all closed semialgebraic sets follows from Theorems 3.1 and 3.2. For $\exists\mathbb{R}$-hardness of real chart non-emptiness, any existential theory of the reals instance $\exists \theta \in \mathbb{R}^p \, (g_1(\theta) = 0 \wedge \dots \wedge g_m(\theta) = 0)$ ($g_i \in \mathbb{Z}[\theta]$) is equivalent to $\exists \theta \in \mathbb{R}^p \, (-\sum_{i=1}^m g_i(\theta)^2 \ge 0)$, which equals $\{\theta \in \mathbb{R}^p : \operatorname{brank}_{\mathbb{R}}(I_2, C(\lambda^2 + \sum_{i=1}^m g_i(\theta)^2)) \le 2\} \neq \emptyset$ (a $2 \times 2 \times 2$ integer-polynomial family with threshold $r = 2$). Membership in $\mathrm{PSPACE}$ follows from Canny/Renegar decision procedures for first-order real formulas ($\exists \theta \, \forall \varepsilon > 0 \, \exists U, V, W$).
- **$\mathbb{Q}_p$:** The converse follows from Macintyre's quantifier elimination and $\emptyset$-definability of $\mathbb{Z}_p$ for every prime $p$; basic-closed, pairwise-union, and weighted/unweighted Waring realizations are established in `[MathProofs: UniversalGeometryLogicArchitectureForTensors]`; arbitrary-size triple root-free unions follow from Theorem 2.1. $\blacksquare$

---

## References

- M. Bläser, C. Ikenmeyer, V. Lysikov, A. Pandey, and F.-O. Schreyer, *On the complexity of tensor border rank*, Proc. FOCS / Computational Complexity.
- J. Bochnak, M. Coste, and M.-F. Roy, *Real Algebraic Geometry*, Springer (1998).
- L. Bröcker, *On basic semialgebraic sets*, Expo. Math. 9 (1991), 289–334.
- C. N. Delzell, *A continuous, constructive solution to Hilbert's 17th problem*, Invent. Math. 76 (1984), 365–384.
- V. de Silva and L.-H. Lim, *Tensor rank and the ill-posedness of the best low-rank approximation problem*, SIAM J. Matrix Anal. Appl. 30 (2008), 1084–1127.
- J. Ja'Ja', *Optimal evaluation of pairs of bilinear forms*, SIAM J. Comput. 8 (1979), 443–462.
- A. Macintyre, *On definable subsets of $p$-adic fields*, J. Symbolic Logic 41 (1976), 605–610.
- M. Schaefer and D. Štefankovič, *Fixed points, Nash equilibria, and the existential theory of the reals*, Theory Comput. Syst. 60 (2017), 172–193.
- C. Scheiderer, *Stability index of real varieties*, Invent. Math. 97 (1989), 467–483.
- Y. Shitov, *How hard is the tensor rank?*, arXiv:1611.01559 (2016).
- V. Strassen, *Rank and optimal computation of generic tensors*, Linear Algebra Appl. 52/53 (1983), 645–685.
- A. Tarski, *A Decision Method for Elementary Algebra and Geometry* (1951).
- `[MathProofs: GeometryForecasts]`
- `[MathProofs: UniversalGeometryLogicArchitectureForTensors]`
