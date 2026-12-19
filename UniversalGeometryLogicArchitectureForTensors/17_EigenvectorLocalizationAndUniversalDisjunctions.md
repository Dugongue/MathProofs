# General-$M$ Codimension-$2$ Containment, Elimination of Two-Active-Block Configurations at $M = 4$, and Unconditional Mixed-Spectrum Border-Rank Additivity for $(I_3, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})) \oplus (I_{s_2}, C_2^{\mathrm{rf}})$

## Abstract

We advance the topological border-rank additivity program over locally compact fields $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ on two fronts: general-$M$ products of quadratic extensions $\langle K_1 \times \dots \times K_M \rangle_K$, and direct sums of companion pencils with $K$-eigenvalues.

1. **General-$M$ Codimension-$2$ Containment, Block-Coverage Sharpness, and Complete Elimination of Two-Active-Block Configurations at $M = 4$ (Section 1; PROVED for containment, $M = 2$ block coverage & sharpness, and all two-active-block configurations at $M = 4$; low-dimensional $\dim V_\ell \le 3$ regime at $M \ge 4$ isolated as OPEN).**
   - **General-$M$ Codimension-$2$ Containment (Theorem 1.1; PROVED):** For every $M \ge 2$ and every rank-$(3M-1)$ approximation $T^{(n)} \to \langle K_1 \times \dots \times K_M \rangle_K$ over $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, every $(M-1)$-tuple of factor vectors in each mode has limiting Grassmannian span containing at least one $2$-dimensional factor $K_i$. This gives a self-contained $10$-line proof of $\operatorname{brank}_K(\langle K_1 \times K_2 \rangle_K) = 6$ and of the Case-$3$ collapse at $M = 3$, and extends the obstruction to all $M \ge 2$.
   - **Complete Block-Coverage at $M = 2, r = 6$ and Sharpness at $r = 7$ (Theorem 1.2; PROVED):** No rank-$6$ approximation to $\langle K_1 \times K_2 \rangle_K$ can omit a block $K_i$ from the limiting vectors of any mode. Conversely, this threshold is sharp: we exhibit an explicit exact rank-$7$ algebraic family over $K$ whose normalized limiting vectors collapse completely into $\bar{u}_j \in K_1$ and $\bar{v}_j \in K_2$ for all $j = 1, \dots, 7$.
   - **Exact Limiting-Span Classification and Elimination of All Two-Active-Block Configurations at $M = 4$ (Theorems 1.3–1.4; PROVED):** For any rank-$11$ approximation to $\langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$, the span $V_\ell$ of the $11$ limiting vectors in each mode $\ell \in \{1, 2, 3\}$ satisfies $\dim_K V_\ell \le 4$; whenever $\dim_K V_\ell = 4$, $V_\ell = K_a \oplus K_b$ for a unique pair of blocks and every limiting vector in mode $\ell$ lies in $K_a \cup K_b$. Using $3$-term pair-plus-single kills against $\operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \rangle_K) = 9$ together with a $5$-vector mode-$3$ kill and eigenvector localization on $3$-planes in $K^4$, we eliminate **every** two-active-block configuration ($\dim_K V_1 = \dim_K V_2 = \dim_K V_3 = 4$) — closing the two-active-block frontier of Part 4 (both non-star configurations such as $\bar{u}_j \in K_1 \cup K_2$, $\bar{v}_j \in K_2 \cup K_3$, $\bar{w}_j \in K_3 \cup K_4$, and the star configuration $S_1 = \{1, 2\}, S_2 = \{1, 3\}, S_3 = \{1, 4\}$). The remaining frontier for $M = 4$ is isolated explicitly to low-dimensional limiting spans ($\dim_K V_\ell \le 3$ for at least one mode).

2. **Unconditional Resolution of the Mixed-Spectrum Direct Sum $(I_3, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})) \oplus (I_{s_2}, C_2^{\mathrm{rf}})$ for All $s_2 \ge 2$ (Section 2; PROVED).**
   Applying eigenvector localization and multi-mode hyperplane restriction directly to the $4 \times 5 \times 4$ Grassmannian closure problem of Part 4 (Proposition 2.2) and its higher-degree generalizations, we prove unconditionally over **both** $K = \mathbb{R}$ and $K = \mathbb{Q}_p$, for every $\lambda_0 \in K$, every $2 \times 2$ root-free matrix $C_1^{\mathrm{rf}} \in K^{2 \times 2}$, and every $s_2 \times s_2$ root-free matrix $C_2^{\mathrm{rf}} \in K^{s_2 \times s_2}$ ($s_2 \ge 2$ arbitrary):
   $$\operatorname{brank}_K\bigl(P_1 \oplus (I_{s_2}, C_2^{\mathrm{rf}})\bigr) = s_2 + 4, \qquad \operatorname{brank}_K\Bigl(\bigl(I_3, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})\bigr) \oplus \bigl(I_{s_2}, C_2^{\mathrm{rf}}\bigr)\Bigr) = s_2 + 5.$$
   In particular, for $s_2 = 2$, $\operatorname{brank}_{\mathbb{R}}(P_1 \oplus (I_2, J)) = 6$ and $\operatorname{brank}_{\mathbb{R}}((I_3, \operatorname{diag}(1, J)) \oplus (I_2, J)) = 7$ unconditionally — completely resolving the $r = 1$, $s_1 = 2$ multi-scale pole-cancelling frontier of Part 4 (Proposition 2.2 & Open Problem 2.3) without Puiseux expansions or valuation-profile restrictions. As a consequence, we obtain the first unconditional topological border-rank disjunction charts involving a mixed-spectrum degree-$3$ companion pencil:
   $$\{\theta \in K^p : \operatorname{brank}_K\bigl((I_3, C(Q_1(\theta))) \oplus (I_2, C(Q_2(\theta)))\bigr) \le 6\} = \{\theta \in K^p : Q_1(\theta) \in \mathcal{S}_3(K) \;\vee\; Q_2(\theta) \in \mathcal{S}_2(K)\}.$$

---

## Master Status Table

| # | Result | Status |
|---|---|---|
| 1.1 | General-$M$ Codimension-$2$ Containment Lemma: in any rank-$(3M-1)$ approximation to $\langle K_1 \times \dots \times K_M \rangle_K$ ($M \ge 2$, $K \in \{\mathbb{R}, \mathbb{Q}_p\}$), every $(M-1)$-tuple in each mode has limiting span containing some $K_i$ | **PROVED** |
| 1.2 | Complete Block-Coverage for $\langle K_1 \times K_2 \rangle_K$ at rank $6$ (no block can be omitted in any mode) and sharpness via an explicit exact rank-$7$ algebraic family with $\bar{u}_j \in K_1, \bar{v}_j \in K_2$ for all $j = 1, \dots, 7$ | **PROVED** |
| 1.3 | Exact Limiting-Span Classification at $M = 4, r = 11$: $\dim_K V_\ell \le 4$ for every mode $\ell$, and $\dim_K V_\ell = 4 \implies V_\ell = K_a \oplus K_b$ with every limiting vector in $K_a \cup K_b$ | **PROVED** |
| 1.4 | Complete elimination of **all** two-active-block configurations ($\dim_K V_1 = \dim_K V_2 = \dim_K V_3 = 4$) at $M = 4, r = 11$ (both non-star and star configurations) | **PROVED** |
| 1.5 | Whether $\operatorname{brank}_K(\langle K_1 \times \dots \times K_M \rangle_K) = 3M$ holds unconditionally for $M \ge 4$ (remaining frontier at $M = 4$: low-dimensional limiting spans $\dim_K V_\ell \le 3$) | **OPEN** |
| 2.1 | Unconditional resolution of the Grassmannian closure problem: $\operatorname{brank}_K(P_1 \oplus (I_{s_2}, C_2^{\mathrm{rf}})) = s_2 + 4$ for all $s_2 \ge 2$, $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, and all root-free $C_2^{\mathrm{rf}} \in K^{s_2 \times s_2}$ (in particular $\operatorname{brank}_{\mathbb{R}}(P_1 \oplus (I_2, J)) = 6$) | **PROVED** |
| 2.2 | Unconditional mixed-spectrum border-rank additivity: $\operatorname{brank}_K((I_3, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})) \oplus (I_{s_2}, C_2^{\mathrm{rf}})) = s_2 + 5$ for all $s_2 \ge 2$, $\lambda_0 \in K$, and root-free $C_1^{\mathrm{rf}} \in K^{2 \times 2}$, $C_2^{\mathrm{rf}} \in K^{s_2 \times s_2}$ (in particular $\operatorname{brank}_{\mathbb{R}}((I_3, \operatorname{diag}(1, J)) \oplus (I_2, J)) = 7$) | **PROVED** |
| 2.3 | Unconditional mixed-spectrum disjunction charts for $(I_3, C(Q_1(\theta))) \oplus (I_2, C(Q_2(\theta)))$ at threshold $\operatorname{brank}_K \le 6$ over $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ | **PROVED** |
| 2.4 | Full mixed-spectrum additivity for arbitrary $r \ge 2$, $s_1 \ge 3$, and $M \ge 3$ companion pencils (which yields full closed semialgebraic universality over $\mathbb{R}$) | **OPEN** |

---

## Conventions and Setup

Throughout, $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ is a locally compact field of characteristic $0$, equipped with its standard absolute value $|\cdot|_K$ and norm $\|\cdot\|$ (Euclidean on $\mathbb{R}^n$, max norm $\max_i |x_i|_p$ on $\mathbb{Q}_p^n$). Unit spheres $\{x \in K^n : \|x\| = 1\}$ and Grassmannians $\mathrm{Gr}(d, n)(K)$ are **compact**. For $T \in K^{a \times b \times c}$, $\operatorname{brank}_K T := \min\{r \in \mathbb{N} : T \in \overline{R_r(K)}\}$ denotes its topological border rank. For $d \ge 1$, $\mathcal{S}_d(K) \subseteq K^d$ denotes the closed set of coefficient tuples of monic degree-$d$ polynomials splitting completely into linear factors over $K$ (Part 1, Lemma 4.2). A matrix $C \in K^{s \times s}$ is called **$K$-root-free** (or simply *root-free*) if its characteristic polynomial has no roots in $K$ (equivalently, $a I_s + b C \in \mathrm{GL}_s(K)$ for all $(a, b) \in K^2 \setminus \{(0, 0)\}$).

For quadratic field extensions $K_1, \dots, K_M$ of $K$, we identify $K^{2M} \cong K_1 \times \dots \times K_M$ with the nondegenerate trace pairing $\langle \alpha, \beta \rangle := \sum_{i=1}^M \operatorname{Tr}_{K_i/K}(\alpha_i \beta_i)$, under which $K_i^\perp = \prod_{r \neq i} K_r$ and the multiplication tensor $\langle K_1 \times \dots \times K_M \rangle_K \in K^{2M} \otimes K^{2M} \otimes K^{2M}$ is completely $3$-mode symmetric. For any sequence of tensors $T^{(n)} = \sum_{j=1}^r \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to T$ with unit-norm factors, by compactness we always pass to a subsequence so that $u_j^{(n)} \to \bar{u}_j$, $v_j^{(n)} \to \bar{v}_j$, $w_j^{(n)} \to \bar{w}_j$, and for every subset $S \subseteq \{1, \dots, r\}$, the spans $U_n(S) := \operatorname{span}_K\{u_j^{(n)} : j \in S\}$, $V_n(S)$, $W_n(S)$ have constant dimensions and converge in the corresponding Grassmannians to limiting subspaces $U(S), V(S), W(S)$.

We recall two established results from Parts 1–4:
- $\operatorname{brank}_K(\langle K_1 \rangle_K) = 3$, $\operatorname{brank}_K(\langle K_1 \times K_2 \rangle_K) = 6$, and $\operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \rangle_K) = 9$ (Part 1, Theorem 4.4; Part 2, Theorem 3.1; Part 4, Theorem 1.1).
- For any two $K$-root-free matrices $C_1^{\mathrm{rf}} \in K^{s_1 \times s_1}$ and $C_2^{\mathrm{rf}} \in K^{s_2 \times s_2}$ ($s_1, s_2 \ge 2$), $\operatorname{brank}_K((I_{s_1}, C_1^{\mathrm{rf}}) \oplus (I_{s_2}, C_2^{\mathrm{rf}})) = s_1 + s_2 + 2$ (Part 2, Theorem 3.1).

---

## 1. General-$M$ Codimension-$2$ Containment and Elimination of Two-Active-Block Configurations at $M = 4$

### 1.1 General-$M$ Codimension-$2$ Containment

We begin with a uniform, elementary generalization of Part 2 (Lemma 4.1) to all $M \ge 2$.

**Theorem 1.1 (General-$M$ Codimension-$2$ Containment Lemma; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, let $M \ge 2$, and let $K_1, \dots, K_M$ be quadratic field extensions of $K$. Suppose*
$$T^{(n)} = \sum_{j=1}^{3M-1} \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \longrightarrow T = \langle K_1 \times \dots \times K_M \rangle_K$$
*with unit-norm factors. Then in every mode $\ell \in \{1, 2, 3\}$ and for every $(M-1)$-element subset $J \subset \{1, \dots, 3M-1\}$, the limiting span of the vectors indexed by $J$ contains at least one $2$-dimensional factor $K_i$ ($i \in \{1, \dots, M\}$).*

*Proof.* By $3$-mode symmetry, take mode $3$ and fix $J \subset \{1, \dots, 3M-1\}$ with $|J| = M - 1$. Since $\dim_K W_n(J) \le M - 1$, its orthogonal complement $W_n(J)^\perp \subseteq K^{2M}$ has dimension $\ge 2M - (M - 1) = M + 1$. Choose an $(M + 1)$-dimensional subspace $L_n \subseteq W_n(J)^\perp$, and pass to a subsequence so that $L_n \to L \in \mathrm{Gr}(M + 1, 2M)(K)$. Note that $L \subseteq W(J)^\perp$.

We claim that $L$ contains **no** invertible element $s_0 = (z_1, \dots, z_M) \in K_1^\times \times \dots \times K_M^\times$. Suppose for contradiction that such $s_0 \in L$ exists. Pick $s_0^{(n)} \in L_n$ converging to $s_0$. Since $T(s_0) \in \mathrm{GL}_{2M}(K)$, $T^{(n)}(s_0^{(n)}) \in \mathrm{GL}_{2M}(K)$ for all sufficiently large $n$. On $L_n$, all $M - 1$ terms indexed by $J$ vanish, so for every $s \in L_n$,
$$T^{(n)}(s) = \sum_{j \notin J} \lambda_j^{(n)} \langle w_j^{(n)}, s \rangle \, u_j^{(n)} (v_j^{(n)})^\top = U_n D_s^{(n)} V_n^\top$$
is a sum of $2M$ rank-$1$ matrices, with $U_n, V_n, D_{s_0^{(n)}}^{(n)} \in \mathrm{GL}_{2M}(K)$. Hence for every $y = (w_1, \dots, w_M) \in L$ and $y^{(n)} \in L_n$ converging to $y$, the relative slice
$$P_n(y) := T^{(n)}(y^{(n)})^\top \bigl(T^{(n)}(s_0^{(n)})^\top\bigr)^{-1} = V_n \bigl(D_{y^{(n)}}^{(n)} (D_{s_0^{(n)}}^{(n)})^{-1}\bigr) V_n^{-1}$$
is $K$-diagonalizable, so $\chi_{P_n(y)} \in \mathcal{S}_{2M}(K)$. Passing to the limit $n \to \infty$ and using closedness of $\mathcal{S}_{2M}(K)$, $\chi_{P(y)} \in \mathcal{S}_{2M}(K)$ splits completely over $K$, where $P(y) = T(y)^\top (T(s_0)^\top)^{-1}$ acts on $K_i$ as multiplication by $w_i / z_i$. Because each $K_i / K$ is a quadratic field extension, multiplication by $w_i / z_i$ on $K_i$ has $K$-split characteristic polynomial if and only if $w_i / z_i \in K$. Thus $w_i \in K z_i$ for all $i = 1, \dots, M$. Since $y \in L$ was arbitrary,
$$L \subseteq K z_1 \times K z_2 \times \dots \times K z_M,$$
giving $M + 1 = \dim_K L \le M$, a contradiction.

Therefore $L \subseteq \bigcup_{i=1}^M K_i^\perp$. Because $K$ is infinite, a $K$-vector space cannot be a finite union of proper subspaces, so $L \subseteq K_{i_0}^\perp$ for some $i_0 \in \{1, \dots, M\}$. In fact, the same argument applies to **every** $(M+1)$-dimensional subspace of $W(J)^\perp$, so $W(J)^\perp$ itself contains no invertible element (otherwise an invertible element could be extended to an $(M+1)$-subspace of $W(J)^\perp$). Hence $W(J)^\perp \subseteq K_{i_0}^\perp$, which dualizes to $K_{i_0} \subseteq W(J)$. $\blacksquare$

*(Remark: For $M = 2$, $|J| = 1$ gives $\dim_K W(J) = 1 < 2 = \dim_K K_{i_0}$, yielding an immediate $10$-line proof of $\operatorname{brank}_K(\langle K_1 \times K_2 \rangle_K) = 6$. For $M = 3$, $|J| = 2$ forces $W(J) = K_{i_0}$ for every pair $J$, immediately recovering the Case-$3$ collapse of Part 2.)*

The exact same dimension-counting argument on a $3$-plane inside $K_b \times K_c$ yields a reusable lemma that will be crucial in Section 1.3.

**Lemma 1.1a (No $4$-Term Approximation on a $3$-Plane in $K_b \times K_c$; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, let $K_b, K_c$ be quadratic field extensions of $K$, and let $L_n' \in \mathrm{Gr}(3, 4)(K)$ converge to $L' \in \mathrm{Gr}(3, 4)(K)$ inside $K_b \times K_c$. Then no sequence of rank-$\le 4$ tensors on $K^4 \times K^4 \times L_n'$ can converge to $\langle K_b \times K_c \rangle_K|_{L'}$.*

*Proof.* Since $\dim_K L' = 3 > 2 = \dim_K K_b = \dim_K K_c$ and $K$ is infinite, $L'$ contains an invertible element $s_0 = (z_b, z_c) \in K_b^\times \times K_c^\times$. By the exact same relative-slice argument as Theorem 1.1, a rank-$\le 4$ approximation forces $L' \subseteq K z_b \times K z_c$, contradicting $3 = \dim_K L' \le 2$. $\blacksquare$

---

### 1.2 Complete Block-Coverage at $M = 2, r = 6$ and Sharpness at $r = 7$

At the exact border rank $r = 3M$ (deficit $0$), eigenvector localization imposes a sharp structural restriction for $M = 2$ that fails immediately at $r = 3M + 1 = 7$.

**Theorem 1.2 (Complete Block-Coverage at $M = 2, r = 6$ and Sharpness at $r = 7$; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ and let $K_1, K_2$ be quadratic field extensions of $K$.*
1. *(Complete Block-Coverage at $r = 6$):* In any rank-$6$ approximation $A^{(n)} = \sum_{j=1}^6 \mu_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to \langle K_1 \times K_2 \rangle_K$ with unit-norm limits $\bar{u}_j, \bar{v}_j, \bar{w}_j$, for every mode $\ell \in \{1, 2, 3\}$ and every block $i \in \{1, 2\}$, at least one limiting vector in mode $\ell$ lies in $K_i$.
2. *(Sharpness at $r = 7$):* There exists an explicit exact rank-$7$ algebraic family $A(t) = \langle K_1 \times K_2 \rangle_K$ (constant for all $t \in K^\times$) whose unit-norm factor limits as $t \to 0$ satisfy $\bar{u}_j \in K_1$ and $\bar{v}_j \in K_2$ for **all** $j = 1, \dots, 7$.

*Proof.*
**(1)** Suppose for contradiction that $\bar{v}_j \notin K_1$ for all $j = 1, \dots, 6$.

First, we claim that for every pair $J = \{a, b\} \subset \{1, \dots, 6\}$, the limiting span $W(J)$ in mode $3$ satisfies $W(J) \in \{K_1, K_2\}$. Indeed, choose a $2$-plane $L_n \subseteq W_n(J)^\perp$ converging to $L \in \mathrm{Gr}(2, 4)(K)$. If $L$ contains an invertible element $s_0 = (z_1, z_2) \in K_1^\times \times K_2^\times$, then the relative-slice argument of Theorem 1.1 on the $4$ surviving terms gives $L \subseteq K z_1 \times K z_2$, hence $L = K z_1 \times K z_2$. Picking $y = (c_1 z_1, c_2 z_2) \in L$ with $c_1 \neq c_2 \in K$, the $K$-diagonalizable matrices $P_n(y) = A^{(n)}(y^{(n)})^\top (A^{(n)}(s_0^{(n)})^\top)^{-1}$ converge to $P(y) = \operatorname{diag}(c_1 I_2, c_2 I_2)$ with exact eigenvectors $v_j^{(n)}$ ($j \notin J$). By local compactness of $K$, the $4$ eigenvalues converge to $(c_1, c_1, c_2, c_2)$, so exactly two indices $j \notin J$ satisfy $P(y)\bar{v}_j = c_1 \bar{v}_j$, forcing $\bar{v}_j \in \ker(P(y) - c_1 I_4) = K_1$, contradicting $\bar{v}_j \notin K_1$. Thus $L$ contains no invertible element, so $L \in \{K_1, K_2\}$ and hence $W(J) = L^\perp \in \{K_1, K_2\}$.

Since $W(\{a, b\}) \in \{K_1, K_2\}$ for every pair $\{a, b\}$, all $\bar{w}_j$ lie in $K_1 \cup K_2$; moreover, we cannot have $\bar{w}_a \in K_1$ and $\bar{w}_b \in K_2$ (as their span would contain neither $K_1$ nor $K_2$). Thus either $W(\{a, b\}) = K_1$ for all pairs (so mode $3$ omits $K_2$) or $W(\{a, b\}) = K_2$ for all pairs (so mode $3$ omits $K_1$).

By the identical argument applied to mode $1$ (still using that mode $2$ omits $K_1$), all pairs in mode $1$ converge to a single block $K_{i_1}$. Applying the argument once more to mode $2$ (using that mode $3$ omits a block), all pairs in mode $2$ converge to $K_2$. By the pigeonhole principle on $3$ modes and $2$ blocks $\{1, 2\}$, at least two modes collapse to the same block $K_{i^*}$. Killing a pair $\{1, 2\}$ in one of these modes and a disjoint pair $\{3, 4\}$ in the other restricts $A^{(n)}$ to $K_{3-i^*}$ in all three modes while killing $4$ distinct terms $\{1, 2, 3, 4\}$, leaving $6 - 4 = 2$ terms converging to $\langle K_{3-i^*} \rangle_K$, contradicting $\operatorname{brank}_K(\langle K_{3-i^*} \rangle_K) = 3$.

**(2)** Write $K_1 = K(\sqrt{\delta_1})$ and $K_2 = K(\sqrt{\delta_2})$ ($\delta_1, \delta_2 \in K^\times \setminus P_2(K)$). The standard rank-$3$ decomposition of $\langle K_1 \rangle_K$ in the basis $\{1, \sqrt{\delta_1}\}$ is $\sum_{j=1}^3 u_j \otimes v_j \otimes w_j$ with
$$u_1 = v_1 = (1, 0), \; w_1 = (1, -1); \qquad u_2 = v_2 = (0, 1), \; w_2 = (\delta_1, -1); \qquad u_3 = v_3 = (1, 1), \; w_3 = (0, 1).$$
Direct computation gives the rank-$1$ identity
$$\sum_{j=1}^3 u_j w_j^\top = \begin{pmatrix} 1 & 0 \\ \delta_1 & 0 \end{pmatrix} = \begin{pmatrix} 1 \\ \delta_1 \end{pmatrix} \begin{pmatrix} 1 & 0 \end{pmatrix}.$$
Let $\sum_{j=4}^6 u_j' \otimes v_j' \otimes w_j'$ be the analogous rank-$3$ decomposition of $\langle K_2 \rangle_K$ (so $\sum_{j=4}^6 v_j' (w_j')^\top = (1, \delta_2)^\top (1, 0)$). Embed $K_1, K_2 \hookrightarrow K_1 \times K_2$ and define for $t \in K^\times$:
$$A(t) := \sum_{j=1}^3 u_j \otimes \bigl(t^{-1}(1, \delta_2)_{K_2} + v_j\bigr) \otimes w_j + \sum_{j=4}^6 \bigl(t^{-1}(1, \delta_1)_{K_1} + u_j'\bigr) \otimes v_j' \otimes w_j' - t^{-1} (1, \delta_1)_{K_1} \otimes (1, \delta_2)_{K_2} \otimes \bigl((1, 0)_{K_1} + (1, 0)_{K_2}\bigr).$$
The $t^{-1}$ coefficient cancels identically in both $K_1 \otimes K_2 \otimes K_1$ and $K_1 \otimes K_2 \otimes K_2$, leaving $A(t) = \langle K_1 \times K_2 \rangle_K$ for every $t \in K^\times$, while as $t \to 0$ the unit-norm mode-$1$ factors all lie in $K_1$ and the unit-norm mode-$2$ factors all lie in $K_2$. $\blacksquare$

---

### 1.3 Exact Limiting-Span Classification and Complete Elimination of Two-Active-Block Configurations at $M = 4$

We now specialize Theorem 1.1 to $M = 4$ ($r = 11$ terms on $K^8 = K_1 \times K_2 \times K_3 \times K_4$). Let $T^{(n)} = \sum_{j=1}^{11} \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to \langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$, and define the limiting-vector spans
$$V_1 := \operatorname{span}_K\{\bar{u}_1, \dots, \bar{u}_{11}\}, \qquad V_2 := \operatorname{span}_K\{\bar{v}_1, \dots, \bar{v}_{11}\}, \qquad V_3 := \operatorname{span}_K\{\bar{w}_1, \dots, \bar{w}_{11}\} \subseteq K^8.$$

**Theorem 1.3 (Exact Limiting-Span Classification at $M = 4$; PROVED).** *In any rank-$11$ approximation $T^{(n)} \to \langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$, every mode $\ell \in \{1, 2, 3\}$ satisfies $\dim_K V_\ell \le 4$. Moreover, if $\dim_K V_\ell = 4$, then there is a unique pair of blocks $\{a, b\} \subset \{1, 2, 3, 4\}$ such that $V_\ell = K_a \oplus K_b$, **every** limiting vector in mode $\ell$ lies in $K_a \cup K_b$, and the limiting vectors in $K_a$ (resp. $K_b$) span $K_a$ (resp. $K_b$).*

*Proof.* Work in mode $3$ (so $V_3 = \operatorname{span}_K\{\bar{w}_1, \dots, \bar{w}_{11}\}$). By Theorem 1.1, every linearly independent triple $\{b_1, b_2, b_3\} \subset \{\bar{w}_1, \dots, \bar{w}_{11}\}$ spans a $3$-space containing some block $K_i$.

Suppose first that $\dim_K V_3 \ge 5$, and choose $5$ linearly independent vectors $B = \{b_1, \dots, b_5\} \subset \{\bar{w}_1, \dots, \bar{w}_{11}\}$. There are $\binom{5}{3} = 10$ triples in $B$, each spanning a $3$-space containing some $K_i$. For a fixed block $K_i$: if two distinct triples $T_1, T_2 \subset B$ both contain $K_i$, then $K_i \subseteq \operatorname{span}(T_1) \cap \operatorname{span}(T_2) = \operatorname{span}(T_1 \cap T_2)$, forcing $|T_1 \cap T_2| = 2$ and $K_i = \operatorname{span}(T_1 \cap T_2)$. Because $B$ is linearly independent and the blocks $K_i$ are mutually independent, at most one pair in $B$ can span a given $K_i$, and the pairs spanning distinct blocks must be pairwise disjoint. Let $c$ be the number of blocks spanned by a pair in $B$; then $c \le \lfloor 5/2 \rfloor = 2$. Each such block covers $3$ triples in $B$, while each of the remaining $4 - c$ blocks covers at most $1$ triple. Hence the total number of covered triples is at most $3c + (4 - c) = 2c + 4 \le 8 < 10$, a contradiction. Thus $\dim_K V_3 \le 4$.

Now suppose $\dim_K V_3 = 4$, and pick a basis $B = \{b_1, b_2, b_3, b_4\} \subset \{\bar{w}_1, \dots, \bar{w}_{11}\}$ of $V_3$. There are $\binom{4}{3} = 4$ triples in $B$. Let $c \le 2$ be the number of blocks spanned by a pair in $B$:
- If $c = 0$, the $4$ triples must contain $4$ distinct blocks $K_1, K_2, K_3, K_4$, giving $K^8 \subseteq V_3$, impossible since $\dim_K V_3 = 4$.
- If $c = 1$, say $\operatorname{span}(b_1, b_2) = K_1$, then the two remaining triples $\{b_1, b_3, b_4\}$ and $\{b_2, b_3, b_4\}$ must contain two distinct further blocks $K_2, K_3$, giving $K_1 \oplus K_2 \oplus K_3 \subseteq V_3$ ($\dim \ge 6 > 4$), impossible.
- Hence $c = 2$: after relabeling, $\operatorname{span}(b_1, b_2) = K_a$ and $\operatorname{span}(b_3, b_4) = K_b$, so $V_3 = K_a \oplus K_b$.

Finally, suppose some $\bar{w}_j \in V_3 = K_a \oplus K_b$ does not lie in $K_a \cup K_b$, so $\bar{w}_j = (x_a, x_b)$ with $x_a \in K_a^\times$ and $x_b \in K_b^\times$. Pick $b \in \{b_1, b_2\}$ not proportional to $x_a$ and $b' \in \{b_3, b_4\}$ not proportional to $x_b$. Then $\{b, b', \bar{w}_j\}$ is linearly independent, yet its span intersects $K_a$ only in $K b$ and $K_b$ only in $K b'$, hence contains no block $K_i$, contradicting Theorem 1.1. $\blacksquare$

We now completely eliminate **every** two-active-block configuration ($\dim_K V_1 = \dim_K V_2 = \dim_K V_3 = 4$) at $M = 4$, closing the frontier isolated in Part 4 (Corollary 1.4).

**Theorem 1.4 (Complete Elimination of All Two-Active-Block Configurations at $M = 4$; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ and let $K_1, K_2, K_3, K_4$ be quadratic field extensions of $K$. No rank-$11$ approximation $T^{(n)} \to \langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$ can satisfy $\dim_K V_1 = \dim_K V_2 = \dim_K V_3 = 4$.*

*Proof.* Suppose for contradiction that $\dim_K V_1 = \dim_K V_2 = \dim_K V_3 = 4$. By Theorem 1.3, each mode $\ell \in \{1, 2, 3\}$ has a unique pair of active blocks $S_\ell \subset \{1, 2, 3, 4\}$ ($|S_\ell| = 2$), partitioning $\{1, \dots, 11\}$ into two index sets (each spanning its corresponding block):
- mode $1$: $\{1, \dots, 11\} = \bigsqcup_{i \in S_1} A_i$ with $|A_i| \ge 2$ and $\operatorname{span}\{\bar{u}_j : j \in A_i\} = K_i$;
- mode $2$: $\{1, \dots, 11\} = \bigsqcup_{i \in S_2} B_i$ with $|B_i| \ge 2$ and $\operatorname{span}\{\bar{v}_j : j \in B_i\} = K_i$;
- mode $3$: $\{1, \dots, 11\} = \bigsqcup_{i \in S_3} C_i$ with $|C_i| \ge 2$ and $\operatorname{span}\{\bar{w}_j : j \in C_i\} = K_i$.

**Step 1 (Pair-plus-single $3$-term kill on shared blocks).** Suppose a block $i \in \{1, 2, 3, 4\}$ belongs to at least two of $S_1, S_2, S_3$ — say $i \in S_1 \cap S_2$. We claim that $|A_i \cup B_i| \le 2$, hence $|A_i| = |B_i| = 2$ and $A_i = B_i$.

Indeed, suppose $|A_i \cup B_i| \ge 3$. Since $A_i$ spans $K_i$, choose a pair $P = \{p, q\} \subseteq A_i$ with $\bar{u}_p, \bar{u}_q$ linearly independent, so $U_n(P) \to K_i$ and $U_n(P)^\perp \to K_i^\perp = \prod_{r \neq i} K_r$.
- If there exists $t \in B_i \setminus P$, then since $\bar{v}_t \in K_i = (K_i^\perp)^\perp$, we can choose a $6$-dimensional subspace $H_n^{(2)} \subseteq (v_t^{(n)})^\perp$ converging to $K_i^\perp$. Restricting $T^{(n)}$ to $U_n(P)^\perp \times H_n^{(2)} \times K_i^\perp$ annihilates the $3$ distinct terms $\{p, q, t\}$, leaving $11 - 3 = 8$ terms converging to $\langle \prod_{r \neq i} K_r \rangle_K$, contradicting Part 4 (Theorem 1.1: $\operatorname{brank}_K = 9$).
- Otherwise $B_i \subseteq P$, so $|B_i| = 2$ and $B_i = P$ spans $K_i$ in mode $2$. Since $|A_i \cup B_i| \ge 3$, there exists $t \in A_i \setminus B_i$, and symmetrically killing $B_i$ in mode $2$ and $t$ in mode $1$ leaves $8$ terms converging to $\langle \prod_{r \neq i} K_r \rangle_K$, the same contradiction.

**Step 2 (Combinatorial reduction to the Star Configuration).** For each $i \in \{1, 2, 3, 4\}$, let $d_i := |\{\ell \in \{1, 2, 3\} : i \in S_\ell\}|$, so $d_1 + d_2 + d_3 + d_4 = 6$ and $0 \le d_i \le 3$. Let $N_2 := \{i : d_i \ge 2\}$. By Step 1, if some mode $\ell$ satisfies $S_\ell \subseteq N_2$, then both parts of the partition of $\{1, \dots, 11\}$ in mode $\ell$ have size $2$, giving $11 = 2 + 2 = 4$, impossible.
- If $|N_2| \ge 3$, at most one block lies outside $N_2$, so at least two of $S_1, S_2, S_3$ are subsets of $N_2$ (contradiction).
- If $|N_2| = 2$, say $N_2 = \{1, 2\}$ with $d_3, d_4 \le 1$, then $d_1 + d_2 \ge 4$:
  - if $d_1 = d_2 = 3$, then $S_1 = S_2 = S_3 = \{1, 2\} \subseteq N_2$;
  - if $\{d_1, d_2\} = \{3, 2\}$ and $\{d_3, d_4\} = \{1, 0\}$, then two modes have $S_\ell = \{1, 2\} \subseteq N_2$;
  - if $d_1 = d_2 = 2$ and $d_3 = d_4 = 1$, then the three pairs $S_1, S_2, S_3$ have $6$ endpoints with $2$ outside $N_2$, so by pigeonhole some pair has both endpoints in $N_2$, i.e., $S_\ell = \{1, 2\} \subseteq N_2$ (contradiction in all cases).
- Hence $|N_2| \le 1$. Since $d_1 + d_2 + d_3 + d_4 = 6$, this forces $|N_2| = 1$ with $\{d_1, d_2, d_3, d_4\} = \{3, 1, 1, 1\}$.

After relabeling blocks, we must be in the **Star Configuration**:
$$S_1 = \{1, 2\}, \qquad S_2 = \{1, 3\}, \qquad S_3 = \{1, 4\},$$
where by Step 1, $A_1 = B_1 = C_1 = \{10, 11\}$ (spanning $K_1$ in all three modes), and for all $j \in \{1, \dots, 9\}$, $\bar{u}_j \in K_2$, $\bar{v}_j \in K_3$, $\bar{w}_j \in K_4$ (with $\{1, \dots, 9\}$ spanning $K_2, K_3, K_4$ in modes $1, 2, 3$ respectively).

**Step 3 (Elimination of the Star Configuration via $5$-vector killing and eigenvector localization).** Choose a linearly independent pair $P_1 \subset \{1, \dots, 9\}$ in mode $1$ (spanning $K_2$) and a linearly independent pair $P_2 \subset \{1, \dots, 9\}$ in mode $2$ (spanning $K_3$). Since $|P_1 \cup P_2| \le 4$, extend $P_1 \cup P_2$ to a $4$-element subset $Q \subset \{1, \dots, 9\}$, and set
$$S := \{1, \dots, 9\} \setminus Q \quad (|S| = 5), \qquad R := \{1, \dots, 11\} \setminus S = Q \cup \{10, 11\} \quad (|R| = 6).$$
Pick any $3$-element subset $J \subset S$. By Theorem 1.1, $W(J)$ (and hence $W(S)$) contains some block $K_a$ ($a \in \{1, 2, 3, 4\}$). Choose a $3$-dimensional subspace $L_n' \subseteq W_n(S)^\perp$ converging to $L' \in \mathrm{Gr}(3, 8)(K)$. Then $L' \subseteq W(S)^\perp \subseteq K_a^\perp = \prod_{r \neq a} K_r$, and restricting $T^{(n)}$ to $K_a^\perp \times K_a^\perp \times L_n'$ kills the $5$ terms in $S$, leaving the $6$ terms indexed by $R$ converging to $\langle \prod_{r \neq a} K_r \rangle_K|_{L'}$.

There are two possibilities for the $3$-plane $L' \subset \prod_{r \neq a} K_r$:

- **Possibility 1 ($L'$ contains an invertible element $s_0 \in \prod_{r \neq a} K_r^\times$).** By the relative-slice argument of Theorem 1.1 on the $6$ surviving terms indexed by $R$, $L' = \prod_{r \neq a} K z_r$. Picking $y = (c_r z_r)_{r \neq a} \in L'$ with the three scalars $c_r \in K$ pairwise distinct, eigenvector localization forces exactly $2$ of the $6$ normalized projected mode-$1$ vectors $\{\tilde{u}_j^{(n)} : j \in R\}$ (and similarly mode-$2$ vectors $\{\tilde{v}_j^{(n)} : j \in R\}$) to converge into $K_r$ for **each** $r \in \{1, 2, 3, 4\} \setminus \{a\}$. We check all four values of $a$:
  - $a = 4$: for $j \in R$, $\bar{u}_j \in K_1 \cup K_2 \subset K_4^\perp$, so $\tilde{u}_j^{(n)} \to \bar{u}_j \in K_1 \cup K_2$, leaving $0 < 2$ vectors converging into $K_3$.
  - $a = 1$: for $j \in Q$ ($|Q| = 4$), $\bar{u}_j \in K_2 \subset K_1^\perp$, so $\tilde{u}_j^{(n)} \to \bar{u}_j \in K_2$, leaving at most $|R \setminus Q| = 2$ vectors to supply the $2 + 2 = 4$ eigenvectors required in $K_3$ and $K_4$.
  - $a = 2$: for $j \in R$, $\bar{v}_j \in K_1 \cup K_3 \subset K_2^\perp$, so $\tilde{v}_j^{(n)} \to \bar{v}_j \in K_1 \cup K_3$, leaving $0 < 2$ vectors converging into $K_4$.
  - $a = 3$: for $j \in R$, $\bar{u}_j \in K_1 \cup K_2 \subset K_3^\perp$, so $\tilde{u}_j^{(n)} \to \bar{u}_j \in K_1 \cup K_2$, leaving $0 < 2$ vectors converging into $K_4$.
  All four cases are impossible.

- **Possibility 2 ($L'$ contains no invertible element in $\prod_{r \neq a} K_r$).** Since $K$ is infinite, $L' \subseteq K_b \times K_c$ for some two-element subset $\{b, c\} \subset \{1, 2, 3, 4\} \setminus \{a\}$. We verify that in every one of the $\binom{4}{2} = 6$ choices of $\{b, c\}$, we can kill a pair of terms inside $R$ in mode $1$ or mode $2$ whose limiting span lies in $(K_b \times K_c)^\perp$, reducing to $6 - 2 = 4$ terms converging to $\langle K_b \times K_c \rangle_K|_{L'}$ and contradicting Lemma 1.1a:
  - if $1 \notin \{b, c\}$ (i.e., $\{b, c\} \in \{\{2, 3\}, \{2, 4\}, \{3, 4\}\}$): kill $\{10, 11\} \subset R$ in mode $1$ (since $U_n(\{10, 11\}) \to K_1 \perp (K_b \times K_c)$);
  - if $\{b, c\} \in \{\{1, 3\}, \{1, 4\}\}$: kill $P_1 \subset Q \subset R$ in mode $1$ (since $U_n(P_1) \to K_2 \perp (K_b \times K_c)$);
  - if $\{b, c\} = \{1, 2\}$: kill $P_2 \subset Q \subset R$ in mode $2$ (since $V_n(P_2) \to K_3 \perp (K_1 \times K_2)$).

Every case leads to a contradiction. $\blacksquare$

*(Remark on Open Problem 1.5: Theorem 1.4 eliminates the entire $\dim_K V_1 = \dim_K V_2 = \dim_K V_3 = 4$ regime at $M = 4$. The remaining open frontier for $\operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K) = 12$ consists of low-dimensional limiting spans where $\dim_K V_\ell \le 3$ for at least one mode — for instance, $V_1 = K_1 \oplus K x$, $V_2 = K_2 \oplus K y$, $V_3 = K_3 \oplus K z$ with off-block vectors $x, y, z$ supported on all three complementary blocks, or single-block collapse $\bar{u}_j \in K_1, \bar{v}_j \in K_2, \bar{w}_j \in K_3$, where a $5$-vector mode-$3$ kill can land in Possibility 2 with $L' \subset K_1 \times K_2$ and no available $2$-term kill in mode $1$ or mode $2$.)*

---

## 2. Unconditional Mixed-Spectrum Border-Rank Additivity for $(I_3, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})) \oplus (I_{s_2}, C_2^{\mathrm{rf}})$

We now resolve the $4 \times 5 \times 4$ Grassmannian closure problem of Part 4 (Proposition 2.2) and the minimal mixed-spectrum border-rank problem $(I_3, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})) \oplus (I_{s_2}, C_2^{\mathrm{rf}})$ unconditionally for **all** $s_2 \ge 2$ over **both** $K = \mathbb{R}$ and $K = \mathbb{Q}_p$.

### 2.1 Resolution of the Generalized Grassmannian Closure Problem

Fix $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, $\lambda_0 \in K$, $s_2 \ge 2$, and a $K$-root-free matrix $C_2^{\mathrm{rf}} \in K^{s_2 \times s_2}$. Consider the $(2 + s_2) \times (3 + s_2) \times 4$ tensor $S := P_1 \oplus (I_{s_2}, C_2^{\mathrm{rf}})$ with mode-$3$ slices
$$S(a_1, b_1, a_2, b_2) = \begin{pmatrix} a_1 + \lambda_0 b_1 & 0 & 0 & 0 \\ 0 & b_1 & a_1 & 0 \\ 0 & 0 & 0 & a_2 I_{s_2} + b_2 C_2^{\mathrm{rf}} \end{pmatrix} \in K^{(2 + s_2) \times (3 + s_2)}. \tag{2.1}$$
*(Note: When $K = \mathbb{R}$, $\lambda_0 = 1$, $s_2 = 2$, and $C_2^{\mathrm{rf}} = J$, this is verbatim the $4 \times 5 \times 4$ tensor of Part 4, Proposition 2.2.)*

We first record a clean lower bound on $2$-dimensional row restrictions of root-free pencils.

**Lemma 2.1a (Row-Restriction Lower Bound for Root-Free Pencils; PROVED).** *Let $C \in K^{s \times s}$ ($s \ge 2$) be $K$-root-free, and let $H \in \mathrm{Gr}(2, s)(K)$ be any $2$-dimensional subspace. Then the $2 \times s \times 2$ tensor $(H, H C)$ (obtained by restricting mode $1$ of $(I_s, C)$ to $H$) satisfies $\operatorname{brank}_K(H, H C) \ge 3$.*

*Proof.* The mode-$2$ flattening image of $(H, H C)$ is the subspace $H + C^\top H \subseteq K^s$.
- If $H$ is **not** $C^\top$-invariant, then $\dim_K(H + C^\top H) \ge 3$, so the mode-$2$ flattening rank is $\ge 3$, forcing $\operatorname{brank}_K(H, H C) \ge 3$.
- If $H$ **is** $C^\top$-invariant, then $C^\top|_H \in \mathrm{End}_K(H) \cong K^{2 \times 2}$ has no eigenvalues in $K$ (since $C^\top$ has no eigenvalues in $K$), so $(H, H C)$ is equivalent to $(I_2, C_0)$ with $C_0 \in K^{2 \times 2}$ root-free, which has $\operatorname{brank}_K(I_2, C_0) = 3$. $\blacksquare$

**Theorem 2.1 (Unconditional Border Rank of $P_1 \oplus (I_{s_2}, C_2^{\mathrm{rf}})$ for All $s_2 \ge 2$; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, $\lambda_0 \in K$, $s_2 \ge 2$, and let $C_2^{\mathrm{rf}} \in K^{s_2 \times s_2}$ be $K$-root-free. Then the $(2 + s_2) \times (3 + s_2) \times 4$ tensor $S = P_1 \oplus (I_{s_2}, C_2^{\mathrm{rf}})$ of (2.1) satisfies*
$$\operatorname{brank}_K(S) = s_2 + 4.$$
*In particular, for $K = \mathbb{R}$, $\lambda_0 = 1$, $s_2 = 2$, $C_2^{\mathrm{rf}} = J$, $\operatorname{brank}_{\mathbb{R}}(P_1 \oplus (I_2, J)) = 6$.*

*Proof.* Since $\operatorname{rank}_K(P_1) = 3$ and $\operatorname{brank}_K(I_{s_2}, C_2^{\mathrm{rf}}) = s_2 + 1$ (Part 2, Theorem 2.1), subadditivity gives $\operatorname{brank}_K(S) \le s_2 + 4$.

Suppose for contradiction that there exists a sequence of rank-$\le (s_2 + 3)$ tensors
$$S^{(n)} = \sum_{j=1}^{s_2 + 3} \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \longrightarrow S$$
with unit-norm factors converging to $\bar{u}_j \in K^{2+s_2}$, $\bar{v}_j \in K^{3+s_2}$, $\bar{w}_j \in K^4$.

**Step 1 (Mode-$3$ collapse onto $K(1, \lambda_0, 0, 0)$).** Fix any $k \in \{1, \dots, s_2 + 3\}$ (say $k = s_2 + 3$) and set $L_n := (w_k^{(n)})^\perp \to L := \bar{w}_k^\perp \in \mathrm{Gr}(3, 4)(K)$. On $L_n$, term $k$ vanishes, so $S^{(n)}(s) = U_n D_s^{(n)} V_n^\top$ for all $s \in L_n$, with $U_n \in K^{(2+s_2) \times (2+s_2)}$ and $V_n \in K^{(3+s_2) \times (2+s_2)}$.

Suppose $L \neq \{a_1 + \lambda_0 b_1 = 0\}$. Since $\dim_K L = 3$, $L$ is contained in neither $\{a_1 + \lambda_0 b_1 = 0\}$ nor $\{a_2 = b_2 = 0\}$, so there exists $s_0 = (a_1^0, b_1^0, a_2^0, b_2^0) \in L$ with $a_1^0 + \lambda_0 b_1^0 \neq 0$ and $(a_2^0, b_2^0) \neq (0, 0)$. Because $C_2^{\mathrm{rf}}$ is $K$-root-free, $a_2^0 I_{s_2} + b_2^0 C_2^{\mathrm{rf}} \in \mathrm{GL}_{s_2}(K)$, so $S(s_0)$ has full row rank $2 + s_2$. Pick $s_0^{(n)} \in L_n$ converging to $s_0$. For all large $n$, $\operatorname{rank} S^{(n)}(s_0^{(n)}) = 2 + s_2$, forcing $U_n, D_{s_0^{(n)}}^{(n)} \in \mathrm{GL}_{2+s_2}(K)$. Choose a fixed right inverse $R_0 \in K^{(3+s_2) \times (2+s_2)}$ with $S(s_0) R_0 = I_{2+s_2}$; then for all large $n$, $S^{(n)}(s_0^{(n)}) R_0 \in \mathrm{GL}_{2+s_2}(K)$ converges to $I_{2+s_2}$, so $R_n := R_0 (S^{(n)}(s_0^{(n)}) R_0)^{-1}$ is a right inverse of $S^{(n)}(s_0^{(n)})$ converging to $R_0$.

For every $y = (a_1, b_1, a_2, b_2) \in L$ and $y^{(n)} \in L_n$ converging to $y$, we have $S^{(n)}(y^{(n)}) = Q_n(y) S^{(n)}(s_0^{(n)})$, where
$$Q_n(y) := U_n D_{y^{(n)}}^{(n)} (D_{s_0^{(n)}}^{(n)})^{-1} U_n^{-1} = S^{(n)}(y^{(n)}) R_n \longrightarrow Q(y) := S(y) R_0.$$
Hence $S(y) = Q(y) S(s_0)$ and $\chi_{Q(y)} \in \mathcal{S}_{2+s_2}(K)$ for all $y \in L$. From $S(y) = Q(y) S(s_0)$, the row space of $S(y)$ is contained in $\operatorname{rowspace}(S(s_0))$, so row $2$ of $S(y)$, namely $(0, b_1, a_1, 0)$, must be a scalar multiple of $(0, b_1^0, a_1^0, 0)$ for all $y \in L$. Since $(a_1^0, b_1^0) \neq (0, 0)$ and $\dim_K L = 3$, this forces $L = \{a_1^0 b_1 - b_1^0 a_1 = 0\} \supseteq \{0\} \times \{0\} \times K^2$. Choosing $y = (0, 0, a_2, b_2) \in L$ with $(a_2, b_2)$ not proportional to $(a_2^0, b_2^0)$, we obtain
$$Q(y) = \operatorname{diag}\Bigl(0, 0, (a_2 I_{s_2} + b_2 C_2^{\mathrm{rf}})(a_2^0 I_{s_2} + b_2^0 C_2^{\mathrm{rf}})^{-1}\Bigr).$$
Since $C_2^{\mathrm{rf}}$ is $K$-root-free, the bottom-right $s_2 \times s_2$ block has no eigenvalues in $K$, contradicting $\chi_{Q(y)} \in \mathcal{S}_{2+s_2}(K)$. Therefore $L = \{a_1 + \lambda_0 b_1 = 0\}$, so $\bar{w}_k \in K(1, \lambda_0, 0, 0)$ for **all** $k = 1, \dots, s_2 + 3$.

**Step 2 (Mode-$1$ collapse into $\operatorname{span}(e_1, e_2)$).** Change basis in mode $3$ to $e_1' := (1, \lambda_0, 0, 0)^\top$, $e_2' := (-\lambda_0, 1, 0, 0)^\top$ (or $(0, 1, 0, 0)^\top$ if $\lambda_0 = 0$; in all cases $e_1', e_2'$ span $K^2 \times \{0\}^2$ with $a_1 + \lambda_0 b_1 = 0$ on $e_2'$ and nonzero on $e_1'$), $e_3' := (0, 0, 1, 0)^\top$, $e_4' := (0, 0, 0, 1)^\top$. Then $\bar{w}_k \in K e_1'$ for all $k = 1, \dots, s_2 + 3$.

The $3 + s_2$ mode-$2$ slices of $S$ are linearly independent, spanning the $(3 + s_2)$-dimensional space of $(2 + s_2) \times 4$ matrices
$$V_S = \left\{\begin{pmatrix} d_1 & 0 & 0 & 0 \\ d_2 & d_3 & 0 & 0 \\ 0 & 0 & d & C_2^{\mathrm{rf}} d \end{pmatrix} : d_1, d_2, d_3 \in K, \; d \in K^{s_2}\right\}.$$
Fix any $k \in \{1, \dots, s_2 + 3\}$ and set $H_n := (u_k^{(n)})^\perp \to H := \bar{u}_k^\perp \in \mathrm{Gr}(1 + s_2, 2 + s_2)(K)$. Restricting $S^{(n)}$ to $H_n$ in mode $1$ kills term $k$, leaving a rank-$\le (s_2 + 2)$ tensor converging to $S|_{H \times K^{3+s_2} \times K^4}$. Thus the $3 + s_2$ mode-$2$ slices of $S|_{H \times K^{3+s_2} \times K^4}$ must be linearly dependent: there exists a nonzero $M(d_1, d_2, d_3, d) \in V_S$ such that $h^\top M = 0$ for all $h \in \bar{u}_k^\perp$, meaning every column of $M$ is a scalar multiple of $\bar{u}_k$. Columns $3$ and $4$ of $M$ are $(0, 0, d^\top)^\top$ and $(0, 0, (C_2^{\mathrm{rf}} d)^\top)^\top$. Because $C_2^{\mathrm{rf}}$ has no eigenvalues in $K$, $d$ and $C_2^{\mathrm{rf}} d$ are linearly independent whenever $d \neq 0$, so they cannot both be multiples of $\bar{u}_k$ unless $d = 0$. Since $M \neq 0$, at least one of columns $1, 2$ is nonzero and lies in $\operatorname{span}(e_1, e_2)$, forcing $\bar{u}_k \in \operatorname{span}(e_1, e_2)$ for **all** $k = 1, \dots, s_2 + 3$.

**Step 3 (Final contradiction via three subcases on $\bar{u}_1, \dots, \bar{u}_{s_2+3} \in \operatorname{span}(e_1, e_2)$).**
- **Subcase 3a:** Some two $\bar{u}_a, \bar{u}_b$ are linearly independent, hence span $\operatorname{span}(e_1, e_2)$. Pick a third index $c \notin \{a, b\}$. Set $K_n := \operatorname{span}(u_a^{(n)}, u_b^{(n)})^\perp \to \operatorname{span}(e_3, \dots, e_{2+s_2})$ in mode $1$, and choose a $2$-plane $M_n \subseteq (w_c^{(n)})^\perp$ converging to $\operatorname{span}(e_3', e_4')$ in mode $3$ (possible since $\bar{w}_c \in K e_1' \perp \operatorname{span}(e_3', e_4')$). Restricting $S^{(n)}$ to $K_n \times \operatorname{span}(e_4, \dots, e_{3+s_2}) \times M_n$ kills the $3$ distinct terms $\{a, b, c\}$ and leaves $(s_2 + 3) - 3 = s_2$ terms converging to $(I_{s_2}, C_2^{\mathrm{rf}})$, contradicting $\operatorname{brank}_K(I_{s_2}, C_2^{\mathrm{rf}}) = s_2 + 1$.
- **Subcase 3b:** All $\bar{u}_k$ are proportional to a single unit vector $u_0 = (\alpha, \beta, 0, \dots, 0)^\top$ with $\alpha \neq 0$. Set $H_n := (u_{s_2+3}^{(n)})^\perp \to H = u_0^\perp = \operatorname{span}\{(-\beta, \alpha, 0, \dots, 0)^\top, e_3, \dots, e_{2+s_2}\}$ in mode $1$, and $L_n := (w_{s_2+2}^{(n)})^\perp \to (e_1')^\perp = \operatorname{span}(e_2', e_3', e_4')$ in mode $3$. Restricting $S^{(n)}$ to $H_n \times \operatorname{span}(e_3, e_4, \dots, e_{3+s_2}) \times L_n$ (using that on $e_2'$, row $2$ of $S$ is $(0, 1, -\lambda_0, 0)$ if $\lambda_0 \neq 0$ or $(0, 1, 0, 0)$ if $\lambda_0 = 0$, so choosing $e_2$ or $e_3$ in mode $2$ gives a nonzero scalar $\alpha \neq 0$!) kills terms $\{s_2 + 2, s_2 + 3\}$ and leaves $s_2 + 1$ terms converging to $\langle K \rangle_K \oplus (I_{s_2}, C_2^{\mathrm{rf}})$. Yet $\operatorname{brank}_K(\langle K \rangle_K \oplus (I_{s_2}, C_2^{\mathrm{rf}})) = s_2 + 2$ (a rank-$\le (s_2 + 1)$ approximation would force $\operatorname{diag}(0, C_2^{\mathrm{rf}}) = A(0, 0, 1) A(1, 1, 0)^{-1}$ to split over $K$, impossible), contradiction!
- **Subcase 3c:** All $\bar{u}_k$ are proportional to $e_2 = (0, 1, 0, \dots, 0)^\top$. Set $H_n := (u_{s_2+3}^{(n)})^\perp \to H = e_2^\perp = \operatorname{span}(e_1, e_3, \dots, e_{2+s_2})$ in mode $1$. Restricting $S^{(n)}$ to $H_n \times \operatorname{span}(e_1, e_4, \dots, e_{3+s_2}) \times \operatorname{span}(e_1', e_3', e_4')$ kills term $s_2 + 3$ and yields a rank-$\le (s_2 + 2)$ approximation
  $$A^{(n)} = \sum_{j=1}^{s_2 + 2} \mu_j^{(n)} \tilde{u}_j^{(n)} \otimes \tilde{v}_j^{(n)} \otimes \tilde{w}_j^{(n)} \longrightarrow A := \langle K \rangle_K \oplus (I_{s_2}, C_2^{\mathrm{rf}}) \in K^{(1+s_2) \times (1+s_2) \times 3},$$
  where every term is nonzero for large $n$ (since $\operatorname{brank}_K(A) = s_2 + 2$) and $\tilde{w}_j^{(n)} \to \pm e_1'$ for **all** $j = 1, \dots, s_2 + 2$.

  Now pick any $(s_2 - 1)$-element subset $J \subset \{1, \dots, s_2 + 2\}$ (say $J = \{4, \dots, s_2 + 2\}$) and choose a $2$-plane $Q_n \subseteq \tilde{U}_n(J)^\perp \subset K^{1+s_2}$ converging to $Q \in \mathrm{Gr}(2, 1 + s_2)(K)$. On $Q_n$, the $(s_2 - 1)$ terms in $J$ vanish, leaving $3$ terms $\{1, 2, 3\}$ for the mode-$1$ slices $A_1(u) = \begin{pmatrix} u_0 & 0 & 0 \\ 0 & u' & (C_2^{\mathrm{rf}})^\top u' \end{pmatrix} \in K^{(1+s_2) \times 3}$ ($u = (u_0, u') \in K \oplus K^{s_2}$).
  - If $Q$ contains an element $u^{(0)} = (u_0, u')$ with $u_0 \neq 0$ and $u' \neq 0$, then since $C_2^{\mathrm{rf}}$ is $K$-root-free, $u'$ and $(C_2^{\mathrm{rf}})^\top u'$ are linearly independent, so $\operatorname{rank} A_1(u^{(0)}) = 3$ (full column rank). For every $u \in Q$ and $u^{(n)} \in Q_n$ converging to $u$, $A_1^{(n)}(u^{(n)}) = A_1^{(n)}(u^{(0,n)}) R_n(u)$, where $R_n(u) = W_n D_u^{(n)} (D_{u^{(0)}}^{(n)})^{-1} W_n^{-1} \in K^{3 \times 3}$ is $K$-diagonalizable with exact eigenvectors $\tilde{w}_1^{(n)}, \tilde{w}_2^{(n)}, \tilde{w}_3^{(n)}$. Passing to the limit, $\operatorname{colspace}(A_1(u)) \subseteq \operatorname{colspace}(A_1(u^{(0)}))$ and $\chi_{R(u)} \in \mathcal{S}_3(K)$ force $Q = K(u_0, 0) \oplus K(0, u')$. Taking $u = (0, u') \in Q$ gives $R(u) = \operatorname{diag}(0, 1, 1)$, so eigenvector localization forces two of $\bar{\tilde{w}}_1, \bar{\tilde{w}}_2, \bar{\tilde{w}}_3$ into $\ker(R(u) - I_3) = \operatorname{span}(e_3', e_4')$, contradicting $\bar{\tilde{w}}_j \in K e_1'$!
  - Therefore $Q$ contains no element with $u_0 \neq 0$ and $u' \neq 0$. Since $\dim_K Q = 2 > 1$ and $K$ is infinite, $Q \subseteq \{0\} \times K^{s_2}$. Now kill one further term $\tilde{w}_3^{(n)}$ in mode $3$ (since $\bar{\tilde{w}}_3 \in K e_1'$, $(\tilde{w}_3^{(n)})^\perp \to \operatorname{span}(e_3', e_4')$). Restricting $A^{(n)}$ to $Q_n \times (\{0\} \times K^{s_2}) \times (\tilde{w}_3^{(n)})^\perp$ kills $J \cup \{3\}$ ($s_2$ distinct terms), leaving $(s_2 + 2) - s_2 = 2$ terms converging to $(Q, Q C_2^{\mathrm{rf}})$, contradicting Lemma 2.1a ($\operatorname{brank}_K(Q, Q C_2^{\mathrm{rf}}) \ge 3$)! $\blacksquare$

---

### 2.2 Unconditional Mixed-Spectrum Additivity for $(I_3, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})) \oplus (I_{s_2}, C_2^{\mathrm{rf}})$

We now combine Theorem 2.1 with eigenvector localization on the $(s_2 + 3)$-term quotient pencil to prove exact border-rank additivity for $(I_3, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})) \oplus (I_{s_2}, C_2^{\mathrm{rf}})$ unconditionally for all $s_2 \ge 2$ over $K \in \{\mathbb{R}, \mathbb{Q}_p\}$.

**Theorem 2.2 (Unconditional Mixed-Spectrum Border-Rank Additivity for $r = 1, s_1 = 2$, All $s_2 \ge 2$; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, let $\lambda_0 \in K$, let $C_1^{\mathrm{rf}} \in K^{2 \times 2}$ be $K$-root-free, and let $C_2^{\mathrm{rf}} \in K^{s_2 \times s_2}$ ($s_2 \ge 2$) be $K$-root-free. Then*
$$\operatorname{brank}_K\Bigl(\bigl(I_3, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})\bigr) \oplus \bigl(I_{s_2}, C_2^{\mathrm{rf}}\bigr)\Bigr) = s_2 + 5 = (3 + 1) + (s_2 + 1).$$
*In particular, $\operatorname{brank}_{\mathbb{R}}((I_3, \operatorname{diag}(1, J)) \oplus (I_2, J)) = 7$.*

*Proof.* Subadditivity gives $\operatorname{brank}_K(T) \le 4 + (s_2 + 1) = s_2 + 5$. Suppose for contradiction that there exists a sequence of rank-$\le (s_2 + 4)$ tensors
$$T^{(n)} = \sum_{j=1}^{s_2 + 4} \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \longrightarrow T = \bigl(I_3, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})\bigr) \oplus \bigl(I_{s_2}, C_2^{\mathrm{rf}}\bigr) \in K^{(3+s_2) \times (3+s_2) \times 4}$$
with unit-norm factors converging to $\bar{u}_j, \bar{v}_j \in K^{3+s_2}$ and $\bar{w}_j \in K^4$. Write $K^{3+s_2} = K e_1 \oplus E_1^{\mathrm{rf}} \oplus E_2^{\mathrm{rf}}$ with $\dim E_1^{\mathrm{rf}} = 2$, $\dim E_2^{\mathrm{rf}} = s_2$, and $E^{\mathrm{rf}} := E_1^{\mathrm{rf}} \oplus E_2^{\mathrm{rf}}$.

**Step 1 (Mode-$3$ collapse onto $K(1, \lambda_0, 0, 0)$).** For any $k \in \{1, \dots, s_2 + 4\}$, set $L_n := (w_k^{(n)})^\perp \to L := \bar{w}_k^\perp \in \mathrm{Gr}(3, 4)(K)$. On $L_n$, $T^{(n)}(s)$ is a sum of $s_2 + 3$ rank-$1$ matrices in $K^{(3+s_2) \times (3+s_2)}$. If $L \neq \{a_1 + \lambda_0 b_1 = 0\}$, then $L$ contains $s_0 = (a_1^0, b_1^0, a_2^0, b_2^0)$ with $a_1^0 + \lambda_0 b_1^0 \neq 0$, $(a_1^0, b_1^0) \neq (0, 0)$, and $(a_2^0, b_2^0) \neq (0, 0)$, so $T(s_0) \in \mathrm{GL}_{3+s_2}(K)$. Then for every $y = (a_1, b_1, a_2, b_2) \in L$, $T(y) T(s_0)^{-1}$ has $K$-split characteristic polynomial; since $C_1^{\mathrm{rf}}$ and $C_2^{\mathrm{rf}}$ are $K$-root-free, this forces $(a_1, b_1) \in K(a_1^0, b_1^0)$ and $(a_2, b_2) \in K(a_2^0, b_2^0)$, giving $3 = \dim_K L \le 2$, contradiction. Hence $\bar{w}_k \in K(1, \lambda_0, 0, 0)$ for all $k = 1, \dots, s_2 + 4$.

**Step 2 (Mode-$1$ and Mode-$2$ collapse into $E^{\mathrm{rf}}$).** If some $\bar{u}_k \notin E^{\mathrm{rf}}$ (i.e., its $e_1$-coordinate is nonzero), then $\bar{u}_k^\perp \in \mathrm{Gr}(2 + s_2, 3 + s_2)(K)$ projects isomorphically onto $E^{\mathrm{rf}}$. Restricting $T^{(n)}$ to $(u_k^{(n)})^\perp \times E^{\mathrm{rf}} \times K^4$ kills term $k$ and leaves $s_2 + 3$ terms converging to a tensor equivalent to $(I_2, C_1^{\mathrm{rf}}) \oplus (I_{s_2}, C_2^{\mathrm{rf}})$, contradicting $\operatorname{brank}_K((I_2, C_1^{\mathrm{rf}}) \oplus (I_{s_2}, C_2^{\mathrm{rf}})) = s_2 + 4$ (Part 2, Theorem 3.1). Thus $\bar{u}_k \in E^{\mathrm{rf}}$ (and symmetrically $\bar{v}_k \in E^{\mathrm{rf}}$) for all $k = 1, \dots, s_2 + 4$.

**Step 3 (No limiting vector in $E_1^{\mathrm{rf}}$).** We claim that $\bar{u}_k \notin E_1^{\mathrm{rf}}$ and $\bar{v}_k \notin E_1^{\mathrm{rf}}$ for **all** $k = 1, \dots, s_2 + 4$. Indeed, suppose $\bar{u}_k \in E_1^{\mathrm{rf}} \setminus \{0\}$. Because $C_1^{\mathrm{rf}} \in K^{2 \times 2}$ has irreducible quadratic characteristic polynomial over $K$, the subalgebra $K[C_1^{\mathrm{rf}}] \subset \mathrm{Mat}_2(K)$ is a field isomorphic to a quadratic extension of $K$, so its unit group $K[C_1^{\mathrm{rf}}]^\times$ acts transitively on $E_1^{\mathrm{rf}} \setminus \{0\}$ while commuting with $C_1^{\mathrm{rf}}$. Conjugating by an element of $K[C_1^{\mathrm{rf}}]^\times$, we may assume $\bar{u}_k = e_2 \in E_1^{\mathrm{rf}}$ (in a basis where $C_1^{\mathrm{rf}}$ is in companion form). Restricting $T^{(n)}$ to $(u_k^{(n)})^\perp$ in mode $1$ kills term $k$ and yields a rank-$\le (s_2 + 3)$ approximation to a tensor equivalent to $S = P_1 \oplus (I_{s_2}, C_2^{\mathrm{rf}})$ of (2.1), contradicting Theorem 2.1! By transposition symmetry ($T^\top \cong T$), $\bar{v}_k \notin E_1^{\mathrm{rf}}$ as well.

**Step 4 (Reduction to the quotient pencil $A = c_2 I_2 \oplus (c_3 I_{s_2} + c_4 C_2^{\mathrm{rf}})$).** Change basis in mode $3$ to $e_1', e_2', e_3', e_4'$ as in Theorem 2.1 (so $\bar{w}_k \in K e_1'$ for all $k$ and $a_1 + \lambda_0 b_1 = 0$ on $e_2'$). Set $L_n := (w_{s_2+4}^{(n)})^\perp \to L = \operatorname{span}(e_2', e_3', e_4')$. On $L$, row $1$ and column $1$ of $T$ vanish, and on $E^{\mathrm{rf}} \times E^{\mathrm{rf}}$ the slice $T(e_2')$ equals $(C_1^{\mathrm{rf}} - \lambda_0 I_2) \oplus 0_{s_2}$ (up to a nonzero scalar). Since $C_1^{\mathrm{rf}} - \lambda_0 I_2 \in \mathrm{GL}_2(K)$, changing basis on $E_1^{\mathrm{rf}}$ turns $T|_{E^{\mathrm{rf}} \times E^{\mathrm{rf}} \times L}$ into the $(2 + s_2) \times (2 + s_2) \times 3$ tensor
$$A(c_2, c_3, c_4) = c_2 I_2 \oplus (c_3 I_{s_2} + c_4 C_2^{\mathrm{rf}}).$$
Restricting $T^{(n)}$ to $E^{\mathrm{rf}} \times E^{\mathrm{rf}} \times L_n$ kills term $s_2 + 4$ and yields a rank-$\le (s_2 + 3)$ approximation
$$A^{(n)} = \sum_{j=1}^{s_2 + 3} \mu_j^{(n)} \tilde{u}_j^{(n)} \otimes \tilde{v}_j^{(n)} \otimes \tilde{w}_j^{(n)} \longrightarrow A.$$
Because $\bar{u}_j, \bar{v}_j \in E^{\mathrm{rf}}$, the normalized projections satisfy $\tilde{u}_j^{(n)} \to \bar{u}_j \in E^{\mathrm{rf}}$ and $\tilde{v}_j^{(n)} \to \bar{v}_j \in E^{\mathrm{rf}}$ (and by Step 3, $\bar{u}_j, \bar{v}_j \notin E_1^{\mathrm{rf}}$ for all $j = 1, \dots, s_2 + 3$). Note also that $\operatorname{brank}_K(A) = s_2 + 3$ (a rank-$\le (s_2 + 2)$ approximation would force $\operatorname{diag}(0_2, C_2^{\mathrm{rf}}) = A(0, 0, 1) A(1, 1, 0)^{-1}$ to split over $K$), so every term of $A^{(n)}$ is nonzero for all large $n$.

**Step 5 (Secondary mode-$3$ collapse onto $K e_2'$).** Fix any $k \in \{1, \dots, s_2 + 3\}$ and set $M_n := (\tilde{w}_k^{(n)})^\perp \to M \in \mathrm{Gr}(2, 3)(K)$. On $M_n$, $A^{(n)}$ has $s_2 + 2$ terms. If $M \neq \{0\} \times K^2$, then $M$ contains an invertible element $s_0 = (c_2^0, c_3^0, c_4^0)$ with $c_2^0 \neq 0$ and $(c_3^0, c_4^0) \neq (0, 0)$, so $A(s_0) \in \mathrm{GL}_{2+s_2}(K)$. By the relative-slice argument, $M = K(c_2^0, 0, 0) \oplus K(0, c_3^0, c_4^0)$. Taking $y = (0, c_3^0, c_4^0) \in M$ gives $P(y) = A(y) A(s_0)^{-1} = \operatorname{diag}(0_2, I_{s_2})$, so eigenvector localization forces two of the $s_2 + 2$ surviving $\bar{u}_j$'s into $\ker(P(y)) = E_1^{\mathrm{rf}}$, contradicting Step 3! Hence $M = \{0\} \times K^2$, so $\bar{\tilde{w}}_k \in K e_2'$ for **all** $k = 1, \dots, s_2 + 3$.

**Step 6 (Mode-$1$/Mode-$2$ $s_2$-tuple collapse onto $E_2^{\mathrm{rf}}$ and final contradiction).** Because $\operatorname{span}_K(\tilde{u}_1^{(n)}, \dots, \tilde{u}_{s_2+3}^{(n)}) = K^{2+s_2}$ for all large $n$, pass to a subsequence so that a fixed $(2 + s_2)$-element subset $B_1 \subset \{1, \dots, s_2 + 3\}$ forms a basis of $K^{2+s_2}$ in mode $1$, and symmetrically a fixed $(2 + s_2)$-element subset $B_2 \subset \{1, \dots, s_2 + 3\}$ forms a basis of $K^{2+s_2}$ in mode $2$.

Take **any** $s_2$-element subset $J \subset B_1$, and set $Q_n := \tilde{U}_n(J)^\perp \to Q \in \mathrm{Gr}(2, 2 + s_2)(K)$. On $Q_n$, the $s_2$ terms in $J$ vanish, leaving $3$ terms for the mode-$1$ slices $A_1(u) = \begin{pmatrix} u_1 & 0 & 0 \\ 0 & u_2 & (C_2^{\mathrm{rf}})^\top u_2 \end{pmatrix} \in K^{(2+s_2) \times 3}$ ($u = (u_1, u_2) \in E_1^{\mathrm{rf}} \oplus E_2^{\mathrm{rf}}$).
- If $Q$ contains an element $(u_1, u_2)$ with $u_1 \neq 0$ and $u_2 \neq 0$, then $\operatorname{rank} A_1(u_1, u_2) = 3$, and by the exact same eigenvector localization as Subcase 3c of Theorem 2.1, $Q = K(u_1, 0) \oplus K(0, u_2)$ and $R(0, u_2) = \operatorname{diag}(0, 1, 1)$ forces two of the $3$ surviving $\bar{\tilde{w}}_j$'s into $\operatorname{span}(e_3', e_4')$, contradicting Step 5 ($\bar{\tilde{w}}_j \in K e_2'$)!
- Hence $Q \subseteq E_1^{\mathrm{rf}}$ or $Q \subseteq E_2^{\mathrm{rf}}$.
- If $Q \subseteq E_2^{\mathrm{rf}}$, pick any $c \notin J$ and restrict $A^{(n)}$ to $Q_n \times E_2^{\mathrm{rf}} \times (\tilde{w}_c^{(n)})^\perp$ (using $\bar{\tilde{w}}_c \in K e_2' \implies (\tilde{w}_c^{(n)})^\perp \to \operatorname{span}(e_3', e_4')$). This kills $J \cup \{c\}$ ($s_2 + 1$ distinct terms), leaving $(s_2 + 3) - (s_2 + 1) = 2$ terms converging to $(Q, Q C_2^{\mathrm{rf}})$, contradicting Lemma 2.1a!
- Therefore $Q = E_1^{\mathrm{rf}}$, i.e., $\tilde{U}_n(J) \to E_2^{\mathrm{rf}}$ for **every** $s_2$-subset $J \subset B_1$.

Symmetrically, $\tilde{V}_n(J') \to E_2^{\mathrm{rf}}$ for **every** $s_2$-subset $J' \subset B_2$. Now pick any $2$-element subset $\{a, b\} \subset B_2$. Since $|B_1 \setminus \{a, b\}| \ge (s_2 + 2) - 2 = s_2$, pick an $s_2$-subset $P \subseteq B_1 \setminus \{a, b\}$.
- Since $P \subset B_1$ has size $s_2$, $\tilde{U}_n(P)^\perp \to E_1^{\mathrm{rf}}$.
- Since $\{a, b\} \subset B_2$ extends to an $s_2$-subset $J' \subset B_2$ with $\tilde{V}_n(J') \to E_2^{\mathrm{rf}}$, we have $\lim \tilde{V}_n(\{a, b\}) \subseteq E_2^{\mathrm{rf}}$, so there exists a $2$-dimensional subspace $H_n^{(2)} \subseteq \tilde{V}_n(\{a, b\})^\perp$ converging to $E_1^{\mathrm{rf}}$.

Restricting $A^{(n)}$ to $\tilde{U}_n(P)^\perp \times H_n^{(2)} \times K e_2'$ kills the $s_2 + 2$ distinct terms $P \cup \{a, b\}$, leaving $(s_2 + 3) - (s_2 + 2) = 1$ term converging to $A(e_2')|_{E_1^{\mathrm{rf}} \times E_1^{\mathrm{rf}}} = I_2$, contradicting $\operatorname{rank}_K(I_2) = 2$! $\blacksquare$

---

### 2.3 Corollary: Unconditional Mixed-Spectrum Disjunction Charts

**Corollary 2.3 (Mixed-Spectrum Disjunction Topological Border-Rank Charts; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, and let $Q_1(\theta, \lambda) \in \mathbb{Z}[\theta][\lambda]$ (degree $3$, monic) and $Q_2(\theta, \lambda) \in \mathbb{Z}[\theta][\lambda]$ (degree $2$, monic) be polynomial families. Consider the $5 \times 5 \times 4$ integer tensor family $T(\theta) := (I_3, C(Q_1(\theta))) \oplus (I_2, C(Q_2(\theta)))$. Then:*
$$\{\theta \in K^p : \operatorname{brank}_K T(\theta) \le 6\} = \{\theta \in K^p : Q_1(\theta) \in \mathcal{S}_3(K) \;\vee\; Q_2(\theta) \in \mathcal{S}_2(K)\}.$$
*(In particular, over $K = \mathbb{R}$, for $Q_1(\theta, \lambda) = \lambda^3 + a(\theta)\lambda + b(\theta)$ and $Q_2(\theta, \lambda) = \lambda^2 - f(\theta)$, this realizes every disjunction $\{-4 a(\theta)^3 - 27 b(\theta)^2 \ge 0 \;\vee\; f(\theta) \ge 0\}$ at $\operatorname{brank}_{\mathbb{R}} \le 6$.)*

*Proof.* By Part 2 (Theorem 2.1), $\operatorname{brank}_K(I_d, C(Q)) = d$ if $Q \in \mathcal{S}_d(K)$ and $d + 1$ otherwise. If $Q_1(\theta) \in \mathcal{S}_3(K)$, then $\operatorname{brank}_K T(\theta) \le 3 + 3 = 6$; if $Q_2(\theta) \in \mathcal{S}_2(K)$, then $\operatorname{brank}_K T(\theta) \le 4 + 2 = 6$. Conversely, if $Q_1(\theta) \notin \mathcal{S}_3(K)$ and $Q_2(\theta) \notin \mathcal{S}_2(K)$, then:
- over $K = \mathbb{R}$: $Q_1(\theta)$ has a unique simple real root $\lambda_0 \in \mathbb{R}$ and a complex conjugate pair, so $(I_3, C(Q_1(\theta))) \cong (I_3, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}}))$, and Theorem 2.2 gives $\operatorname{brank}_{\mathbb{R}} T(\theta) = 7 > 6$;
- over $K = \mathbb{Q}_p$: either $Q_1(\theta)$ is irreducible over $\mathbb{Q}_p$ (in which case both $C(Q_1(\theta))$ and $C(Q_2(\theta))$ are $\mathbb{Q}_p$-root-free, so Part 2, Theorem 3.1 gives $\operatorname{brank}_{\mathbb{Q}_p} T(\theta) = 3 + 2 + 2 = 7 > 6$), or $Q_1(\theta)$ factors as $(\lambda - \lambda_0) g(\lambda)$ with $g$ irreducible quadratic over $\mathbb{Q}_p$, in which case $(I_3, C(Q_1(\theta))) \cong (I_3, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}}))$ and Theorem 2.2 again gives $\operatorname{brank}_{\mathbb{Q}_p} T(\theta) = 7 > 6$. $\blacksquare$

*(Remark: The same proof extends verbatim to $(I_3, C(Q_1(\theta))) \oplus (I_{s_2}, C(Q_2(\theta)))$ at threshold $\operatorname{brank}_K \le s_2 + 4$ whenever $Q_2(\theta)$ is either completely $K$-split or $K$-root-free at every $\theta \in K^p$.)*

---

## Summary of Remaining Frontiers

1. **Low-Dimensional Limiting-Span Regime for $\operatorname{brank}_K(\langle K_1 \times \dots \times K_M \rangle_K) = 3M$ ($M \ge 4$, Section 1):** Theorems 1.1–1.4 establish General-$M$ Codimension-$2$ Containment for all $M \ge 2$, sharp block-coverage at $M = 2$, and complete elimination of all two-active-block configurations ($\dim_K V_1 = \dim_K V_2 = \dim_K V_3 = 4$) at $M = 4$. The remaining frontier for $M = 4$ is ruling out low-dimensional limiting spans ($\dim_K V_\ell \le 3$ for at least one mode, where $5$-vector mode-$3$ kills can land on a $3$-plane $L' \subset K_a \times K_b$ with no $2$-term kill available in modes $1$ or $2$).
2. **Higher Split Dimension ($r \ge 2$), Higher Root-Free First Block ($s_1 \ge 3$), and $M \ge 3$ Mixed-Spectrum Direct Sums (Section 2):** Theorems 2.1–2.2 unconditionally resolve the entire $r = 1, s_1 = 2, s_2 \ge 2$ family over both $\mathbb{R}$ and $\mathbb{Q}_p$, closing Part 4 (Proposition 2.2) and the minimal $r = 1$ case of Open Problem 2.3. Extending Step 3 of Theorem 2.2 to $s_1 \ge 3$ (especially reducible $C_1^{\mathrm{rf}}$ such as $J^{\oplus k}$ over $\mathbb{R}$, where $K[C_1^{\mathrm{rf}}]^\times$ is no longer transitive on $E_1^{\mathrm{rf}} \setminus \{0\}$) and to $r \ge 2$ and $M \ge 3$ is the exact remaining step toward full closed semialgebraic universality over $\mathbb{R}$.

---

## References

- J. Bochnak, M. Coste, and M.-F. Roy, *Real Algebraic Geometry*, Springer (1998).
- V. de Silva and L.-H. Lim, *Tensor rank and the ill-posedness of the best low-rank approximation problem*, SIAM J. Matrix Anal. Appl. 30 (2008), 1084–1127.
- J. Ja'Ja', *Optimal evaluation of pairs of bilinear forms*, SIAM J. Comput. 8 (1979), 443–462.
- A. Macintyre, *On definable subsets of $p$-adic fields*, J. Symbolic Logic 41 (1976), 605–610.
- V. Strassen, *Rank and optimal computation of generic tensors*, Linear Algebra Appl. 52/53 (1983), 645–685.
- A. Tarski, *A Decision Method for Elementary Algebra and Geometry* (1951).
