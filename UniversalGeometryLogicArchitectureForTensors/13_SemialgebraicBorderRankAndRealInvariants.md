# Eigenvector Localization for $\operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \rangle_K) = 9$, Zero-Sum Rank-$1$ Obstructions for Direct-Sum Pencils, and Real/$p$-adic Waring Topological Border-Rank Charts

## Abstract

We resolve the central open border-rank additivity problem for triple products of quadratic extensions over locally compact fields $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, advance the lower-bound theory for direct sums of companion pencils with $K$-eigenvalues, and initiate the systematic theory of real and $p$-adic symmetric (Waring) topological border-rank charts.

1. **Unconditional Resolution of $\operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \rangle_K) = 9$ via Eigenvector Localization (Section 1; PROVED).** For $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ and **any** three quadratic field extensions $K_1, K_2, K_3 / K$ (in particular $\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 3}$), we prove unconditionally that
   $$\operatorname{brank}_K\bigl(\langle K_1 \times K_2 \times K_3 \rangle_K\bigr) = 9,$$
   completely closing the diagonal-pole-cancelling multi-scale Case-3 frontier. The proof requires no Puiseux expansions or valuation-profile casework: after reducing to Case 3 and killing two mode-$3$ vectors to obtain a rank-$\le 6$ approximation $A^{(n)} \to \langle K_1 \times K_2 \rangle_K$, killing two further mode-$3$ vectors yields either a direct contradiction to $\operatorname{brank}_K(\langle K_i \rangle_K) = 3$ or an invertible $4 \times 4$ relative slice $P_n \to \operatorname{diag}(c_1 I_2, c_2 I_2)$ ($c_1 \neq c_2 \in K$) whose eigenvectors $\tilde{v}_j^{(n)}$ are forced into $K_1$, contradicting the Case-3 collapse $\bar{v}_j \in K_2$. We also explain via an explicit $6 \times 6$ counterexample why single-subspace $\mathcal{R}$-diagonalizability alone cannot yield a contradiction without eigenvector localization. As an immediate consequence, every $3$-way disjunction $\{f_1 \ge 0 \vee f_2 \ge 0 \vee f_3 \ge 0\} \subseteq \mathbb{R}^p$ (and every $3$-way quadratic disjunction $\{f_1 \in P_2 \vee f_2 \in P_2 \vee f_3 \in P_2\} \subseteq \mathbb{Q}_p^p$) is realized as a topological border-rank chart ($\operatorname{brank}_K \le 8$). We also derive the resulting $3$-mode inductive obstruction for $M = 4$ and isolate the two-active-block frontier for $M \ge 4$.
2. **Zero-Sum Rank-$1$ Span Obstruction and Arbitrary-Order Balanced Impossibility for $P_{B_1} \oplus P_{B_2}$ with $K$-Eigenvalues (Section 2; PROVED for balanced arbitrary-order degenerations; pole-cancelling multi-scale isolated as OPEN).** For $T = (I_{1+s_1}, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})) \oplus (I_{s_2}, C_2^{\mathrm{rf}})$ ($s_1, s_2 \ge 2$, $D = 1 + s_1 + s_2$, where $C_1^{\mathrm{rf}}, C_2^{\mathrm{rf}}$ have no $K$-eigenvalues), we prove a field-uniform **Zero-Sum Rank-$1$ Span Obstruction**: no $s + 2$ rank-$1$ matrices $R_1, \dots, R_{s+2} \in \mathrm{Mat}_{s \times s}(K)$ ($s = s_1 + s_2$) can satisfy $\sum_{j=1}^{s+2} R_j = 0$ while spanning $(C_1^{\mathrm{rf}} - \lambda_0 I_{s_1}) \oplus 0$, $0 \oplus I_{s_2}$, and $0 \oplus C_2^{\mathrm{rf}}$. This eliminates all arbitrary-order ($d \ge 1$) balanced collapsed degenerations ($v(w_{j,k}) \ge d$ for $k = 1, 2, 3$) of $T$ over every infinite field $K$. We also reduce $\operatorname{brank}_{\mathbb{R}}((I_3, \operatorname{diag}(1, J)) \oplus (I_2, J)) = 6$ to the $4 \times 5 \times 4$ Grassmannian rank-$1$-span closure problem for $P_1 \oplus (I_2, J)$ and isolate the remaining multi-scale frontier for full real topological border-rank universality.
3. **Real and $p$-adic Symmetric (Waring) Topological Border-Rank Charts (Section 3; PROVED).** We establish the exact definability converse for symmetric (Waring) topological border-rank charts over $\mathbb{R}$ and $\mathbb{Q}_p$, prove a sharp **weighted vs. unweighted $p$-adic dichotomy** for binary cubics —
   $$\operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{wt}}(3x^2 y + f(\theta) y^3) \le 2 \iff f(\theta) \in P_2(\mathbb{Q}_p), \qquad \operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{unwt}}(3x^2 y + 16 f(\theta) y^3) \le 2 \iff f(\theta) \in P_6(\mathbb{Q}_p)$$
   (for every prime $p$, including $p = 2, 3$) — and prove via the cubic direct sum $\sum_{i=1}^k (3 x_i^2 y_i + f_i(\theta) y_i^3)$ together with Theorem 1.1 that every basic closed semialgebraic set $\bigcap_{i=1}^k \{f_i \ge 0\}$, every $2$-way disjunction, and every $3$-way disjunction $\{f_1 \ge 0 \vee f_2 \ge 0 \vee f_3 \ge 0\}$ is a real Waring topological border-rank chart (and analogously for $\bigcap_{i=1}^k \{f_i \in P_2(\mathbb{Q}_p)\}$ and $2$-way/$3$-way quadratic disjunctions in $p$-adic weighted Waring topological border rank).

---

## Master Status Table

| # | Result | Status |
|---|---|---|
| 1.1 | Unconditional border-rank additivity for triple products of quadratic extensions: $\operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \rangle_K) = 9$ for all $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ and all quadratic field extensions $K_1, K_2, K_3 / K$ (in particular $\operatorname{brank}_{\mathbb{R}}(\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 3}) = 9$) | **PROVED** |
| 1.2 | Explicit $6 \times 6$ counterexample showing single-subspace $\mathcal{R}$-diagonalizability on $H_J$ with $\overline{H_J} = K_1 \times K_2$ cannot alone yield a contradiction (eigenvector localization is essential) | **PROVED** |
| 1.3 | Real and $p$-adic $3$-way disjunction charts: $\{f_1 \ge 0 \vee f_2 \ge 0 \vee f_3 \ge 0\} \subseteq \mathbb{R}^p$ and $\{f_1 \in P_2 \vee f_2 \in P_2 \vee f_3 \in P_2\} \subseteq \mathbb{Q}_p^p$ are topological border-rank charts ($\operatorname{brank}_K \le 8$ on $6 \times 6 \times 6$ integer families) | **PROVED** |
| 1.4 | $3$-mode inductive obstruction for $M = 4$ (no block $K_i$ can be simultaneously hit by distinct limiting vectors in all three modes) and isolation of the two-active-block frontier for $\operatorname{brank}_K(\langle K_1 \times \dots \times K_M \rangle_K) = 3M$ ($M \ge 4$) | **PROVED** (obstruction) / **OPEN** ($M \ge 4$) |
| 2.1 | Zero-Sum Rank-$1$ Span Obstruction and arbitrary-order balanced impossibility for $T = (I_{1+s_1}, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})) \oplus (I_{s_2}, C_2^{\mathrm{rf}})$ ($s_1, s_2 \ge 2$): no uniform-order ($d \ge 1$) degeneration with $v(w_{j,k}) \ge d$ ($k = 1, 2, 3$) can approximate $T$ at rank $D + 1$ | **PROVED** |
| 2.2 | Reduction of $\operatorname{brank}_{\mathbb{R}}((I_3, \operatorname{diag}(1, J)) \oplus (I_2, J)) = 6$ to the $4 \times 5 \times 4$ Grassmannian rank-$1$-span closure problem for $P_1 \oplus (I_2, J)$ (numerical BFGS floor $= 0.500000$) | **PROVED** (reduction) / **OPEN** (multi-scale closure) |
| 2.3 | Whether $\operatorname{brank}_{\mathbb{R}}(\bigoplus_{a=1}^M P_{B_a}(\theta)) = \sum_{a=1}^M (d_a + 1)$ holds for all $M \ge 2$ with $K$-eigenvalues (which yields full real topological border-rank universality for all closed semialgebraic sets) | **OPEN** |
| 3.1 | Converse definability upper bound for real and $p$-adic symmetric (Waring) topological border-rank charts (weighted and unweighted) | **PROVED** |
| 3.2 | Exact binary-gap cubic forms and weighted vs. unweighted $p$-adic dichotomy: $\operatorname{sbrank}_{\mathbb{R}}(3x^2 y + f y^3) \le 2 \iff f \ge 0$; $\operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{wt}}(3x^2 y + f y^3) \le 2 \iff f \in P_2(\mathbb{Q}_p)$; $\operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{unwt}}(3x^2 y + 16 f y^3) \le 2 \iff f \in P_6(\mathbb{Q}_p)$ (all primes $p$) | **PROVED** |
| 3.3 | Real and $p$-adic Waring topological border-rank charts realize all basic closed intersections $\bigcap_{i=1}^k \{f_i \ge 0\}$ (resp. $\bigcap_{i=1}^k \{f_i \in P_2(\mathbb{Q}_p)\}$) and all $2$-way and $3$-way disjunctions ($\operatorname{sbrank}_K \le 5, 8$) | **PROVED** |

---

## Conventions and Setup

Throughout, $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ is a locally compact field of characteristic $0$, equipped with its standard absolute value $|\cdot|_K$ (Euclidean on $\mathbb{R}$, $p$-adic on $\mathbb{Q}_p$) and norm $\|\cdot\|$ (Euclidean norm on $\mathbb{R}^n$, max norm $\max_i |x_i|_p$ on $\mathbb{Q}_p^n$). In both topologies, the unit sphere $\{x \in K^n : \|x\| = 1\}$ and the Grassmannians $\mathrm{Gr}(d, n)(K)$ are **compact**.

For $T \in K^{a \times b \times c}$, $\operatorname{rank}_K T$ denotes its $K$-tensor rank and $\operatorname{brank}_K T := \min\{r \in \mathbb{N} : T \in \overline{R_r(K)}\}$ denotes its **topological border rank**. For a monic polynomial $Q(\lambda) \in K[\lambda]$ of degree $d$, $C(Q) \in K^{d \times d}$ denotes its companion matrix, and $\mathcal{S}_d(K) \subseteq K^d$ denotes the closed set of coefficient tuples of monic degree-$d$ polynomials that split completely into linear factors over $K$ (Part 1, Lemma 4.2). For $m \ge 2$, $P_m(\mathbb{Q}_p) := \{x^m : x \in \mathbb{Q}_p\}$ denotes the closed set of $m$-th powers in $\mathbb{Q}_p$. We denote by $\mathcal{R} = \bigcup_{N \ge 1} \mathbb{R}((t^{1/N}))$ the real closed Puiseux field with valuation $v: \mathcal{R}^\times \to \mathbb{Q}$, valuation ring $\mathcal{O} = \{v \ge 0\}$, maximal ideal $\mathfrak{m} = \{v > 0\}$, and residue field $\mathcal{O}/\mathfrak{m} \cong \mathbb{R}$.

---

## 1. Unconditional Proof of $\operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \rangle_K) = 9$ via Eigenvector Localization

### 1.1 Main Theorem

Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ and let $K_1, K_2, K_3$ be any three quadratic field extensions of $K$. Identify $K^6 \cong K_1 \times K_2 \times K_3$ with the nondegenerate trace pairing $\langle \alpha, \beta \rangle := \sum_{i=1}^3 \operatorname{Tr}_{K_i/K}(\alpha_i \beta_i)$, under which $K_i^\perp = \prod_{r \ne i} K_r$ and the multiplication tensor $T = \langle K_1 \times K_2 \times K_3 \rangle_K \in K^6 \otimes K^6 \otimes K^6$ is completely $3$-mode symmetric:
$$T(\alpha, \beta, \gamma) = \sum_{i=1}^3 \operatorname{Tr}_{K_i/K}(\alpha_i \beta_i \gamma_i).$$
We recall two established facts from Part 1 and Part 2:
- $\operatorname{brank}_K(\langle K_i \rangle_K) = 3$ and $\operatorname{brank}_K(\langle K_i \times K_j \rangle_K) = 6$ for $i \neq j$ (Part 1, Theorem 4.4; Part 2, Theorem 3.1).
- **Codimension-$2$ Non-Collapse and Case-3 Classification (Part 2, Lemma 4.1 & Theorem 4.2):** For any sequence $T^{(n)} = \sum_{j=1}^8 \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to T$ with unit-norm factors converging to $\bar{u}_j, \bar{v}_j, \bar{w}_j$, there is a permutation $(i_1, i_2, i_3)$ of $(1, 2, 3)$ such that $\bar{u}_j \in K_{i_1}$, $\bar{v}_j \in K_{i_2}$, and $\bar{w}_j \in K_{i_3}$ for all $j = 1, \dots, 8$; moreover, for **every** pair of distinct indices $\{a, b\} \subset \{1, \dots, 8\}$, the $2$-planes satisfy
  $$\operatorname{span}_K(u_a^{(n)}, u_b^{(n)}) \to K_{i_1}, \qquad \operatorname{span}_K(v_a^{(n)}, v_b^{(n)}) \to K_{i_2}, \qquad \operatorname{span}_K(w_a^{(n)}, w_b^{(n)}) \to K_{i_3}$$
  in $\mathrm{Gr}(2, 6)(K)$ (in particular, every pair is linearly independent for all sufficiently large $n$, because a $1$-dimensional limit cannot contain any $2$-dimensional factor $K_i$).

We now close the entire multi-scale Case-3 frontier in one stroke.

**Theorem 1.1 (Exact Topological Border Rank of Triple Products of Quadratic Extensions; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, and let $K_1, K_2, K_3$ be any three quadratic field extensions of $K$. Then*
$$\operatorname{brank}_K\bigl(\langle K_1 \times K_2 \times K_3 \rangle_K\bigr) = 9.$$
*In particular, $\operatorname{brank}_{\mathbb{R}}(\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 3}) = 9$.*

*Proof.* Since $\operatorname{rank}_K \langle K_i \rangle_K = 3$, subadditivity gives $\operatorname{brank}_K T \le \operatorname{rank}_K T \le 9$.

Suppose for contradiction that $\operatorname{brank}_K T \le 8$, so there exists a sequence
$$T^{(n)} = \sum_{j=1}^8 \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \longrightarrow T = \langle K_1 \times K_2 \times K_3 \rangle_K$$
in $K^6 \otimes K^6 \otimes K^6$ with $\|u_j^{(n)}\| = \|v_j^{(n)}\| = \|w_j^{(n)}\| = 1$. Passing to a subsequence by compactness of the unit sphere in $K^6$, we have $u_j^{(n)} \to \bar{u}_j$, $v_j^{(n)} \to \bar{v}_j$, and $w_j^{(n)} \to \bar{w}_j$ for all $j = 1, \dots, 8$.

**Step 1 (Case-3 reduction and projection to $K_1 \times K_2$).**
By Part 2 (Lemma 4.1 and Theorem 4.2), after relabeling $(1, 2, 3)$, we have $\bar{u}_j \in K_1$, $\bar{v}_j \in K_2$, $\bar{w}_j \in K_3$ for all $j = 1, \dots, 8$, and for every pair $\{a, b\} \subset \{1, \dots, 8\}$,
$$\operatorname{span}_K(u_a^{(n)}, u_b^{(n)}) \to K_1, \qquad \operatorname{span}_K(v_a^{(n)}, v_b^{(n)}) \to K_2, \qquad \operatorname{span}_K(w_a^{(n)}, w_b^{(n)}) \to K_3$$
in $\mathrm{Gr}(2, 6)(K)$.

Set $H_n := \operatorname{span}_K(w_7^{(n)}, w_8^{(n)})^\perp \subset (K^6)^*$. Then $H_n \to K_3^\perp = K_1 \times K_2$ in $\mathrm{Gr}(4, 6)(K)$. Choose a basis of $H_n$ converging to the standard basis of $K_1 \times K_2$, identifying $H_n \cong K^4$. Restricting $T^{(n)}$ to $(K_1 \oplus K_2) \times (K_1 \oplus K_2) \times H_n$ annihilates terms $7$ and $8$ and yields a sequence of $4 \times 4 \times 4$ tensors of rank $\le 6$:
$$A^{(n)} = \sum_{j=1}^6 \mu_j^{(n)} \tilde{u}_j^{(n)} \otimes \tilde{v}_j^{(n)} \otimes \tilde{w}_j^{(n)} \longrightarrow A := \langle K_1 \times K_2 \rangle_K \in K^4 \otimes K^4 \otimes K^4.$$
Here:
- $\tilde{u}_j^{(n)}$ is the unit-norm rescaling of $\pi_{12}(u_j^{(n)})$ (where $\pi_{12}: K^6 \to K_1 \oplus K_2$ is the coordinate projection). Since $\bar{u}_j \in K_1 \subset K_1 \oplus K_2$ has $\|\bar{u}_j\| = 1$, $\pi_{12}(u_j^{(n)}) \to \bar{u}_j \neq 0$, so $\tilde{u}_j^{(n)} \to \bar{u}_j \in K_1$. Furthermore, since $\pi_{12}$ is the identity on $K_1$, $\operatorname{span}_K(\tilde{u}_a^{(n)}, \tilde{u}_b^{(n)}) = \pi_{12}(\operatorname{span}_K(u_a^{(n)}, u_b^{(n)})) \to K_1$ in $\mathrm{Gr}(2, 4)(K)$ for every pair $\{a, b\} \subset \{1, \dots, 6\}$.
- Symmetrically, $\tilde{v}_j^{(n)} \to \bar{v}_j \in K_2$ and $\operatorname{span}_K(\tilde{v}_a^{(n)}, \tilde{v}_b^{(n)}) \to K_2$ in $\mathrm{Gr}(2, 4)(K)$ for every pair $\{a, b\} \subset \{1, \dots, 6\}$.
- If $\tilde{w}_j^{(n)} = 0$ for some $j \in \{1, \dots, 6\}$ along a subsequence, then $A^{(n)}$ would have rank $\le 5$ along that subsequence, giving $\operatorname{brank}_K(\langle K_1 \times K_2 \rangle_K) \le 5$, contradicting $\operatorname{brank}_K(\langle K_1 \times K_2 \rangle_K) = 6$. Thus $\tilde{w}_j^{(n)} \neq 0$ for all $j = 1, \dots, 6$ and all large $n$, and we normalize $\|\tilde{w}_j^{(n)}\| = 1$.

**Step 2 (Secondary mode-$3$ killing and subspace dichotomy).**
Because the $4$ mode-$3$ slices of $A = \langle K_1 \times K_2 \rangle_K$ are linearly independent, $\operatorname{span}_K(\tilde{w}_1^{(n)}, \dots, \tilde{w}_6^{(n)}) = K^4$ for all large $n$. Passing to a subsequence and relabeling $\{1, \dots, 6\}$, we may assume that $\tilde{w}_5^{(n)}, \tilde{w}_6^{(n)}$ are linearly independent for all large $n$. Define
$$L_n := \operatorname{span}_K(\tilde{w}_5^{(n)}, \tilde{w}_6^{(n)})^\perp \in \mathrm{Gr}(2, 4)(K),$$
and pass to a further subsequence so that $L_n \to L \in \mathrm{Gr}(2, 4)(K)$. On $L_n$, terms $5$ and $6$ vanish, so for every $s \in L_n$,
$$A^{(n)}(s) = \sum_{j=1}^4 \mu_j^{(n)} \langle \tilde{w}_j^{(n)}, s \rangle\, \tilde{u}_j^{(n)} (\tilde{v}_j^{(n)})^\top \tag{1.1}$$
is a linear combination of the $4$ rank-$1$ matrices $\tilde{u}_j^{(n)} (\tilde{v}_j^{(n)})^\top$ ($1 \le j \le 4$). We analyze the $2$-plane $L \subset K_1 \times K_2$:

- **Case A ($L = K_1$).** Put $M_n^{(2)} := \operatorname{span}_K(\tilde{v}_1^{(n)}, \tilde{v}_2^{(n)})^\perp \in \mathrm{Gr}(2, 4)(K)$. By Step 1, $M_n^{(2)} \to K_2^\perp = K_1$. Restricting $A^{(n)}$ to $K_1 \times M_n^{(2)} \times L_n$ annihilates the four distinct terms $\{1, 2, 5, 6\}$, yielding a sequence of $2 \times 2 \times 2$ tensors of rank $\le 6 - 4 = 2$ converging to $A|_{K_1 \times K_1 \times K_1} = \langle K_1 \rangle_K$. Thus $\operatorname{brank}_K(\langle K_1 \rangle_K) \le 2$, contradicting $\operatorname{brank}_K(\langle K_1 \rangle_K) = 3$.

- **Case B ($L = K_2$).** Put $M_n^{(1)} := \operatorname{span}_K(\tilde{u}_1^{(n)}, \tilde{u}_2^{(n)})^\perp \in \mathrm{Gr}(2, 4)(K)$. By Step 1, $M_n^{(1)} \to K_1^\perp = K_2$. Restricting $A^{(n)}$ to $M_n^{(1)} \times K_2 \times L_n$ annihilates $\{1, 2, 5, 6\}$, yielding rank $\le 2$ tensors converging to $\langle K_2 \rangle_K$, contradicting $\operatorname{brank}_K(\langle K_2 \rangle_K) = 3$.

- **Case C ($L \neq K_1$ and $L \neq K_2$: Eigenvector Localization).** Since $\dim_K L = 2$, both $L \cap (K_1 \times \{0\})$ and $L \cap (\{0\} \times K_2)$ are proper subspaces of $L$. Since $K$ is infinite, there exists $s_0 = (z_1, z_2) \in L$ with $z_1 \in K_1^\times$ and $z_2 \in K_2^\times$, so $A(s_0) \in \mathrm{GL}_4(K)$ is invertible. Choose $y = (w_1, w_2) \in L$ linearly independent from $s_0$, and pick $s_0^{(n)}, y^{(n)} \in L_n$ converging to $s_0, y$.

  For all sufficiently large $n$, $A^{(n)}(s_0^{(n)}) \to A(s_0)$ is invertible. Writing $U_n := (\tilde{u}_1^{(n)}, \dots, \tilde{u}_4^{(n)}) \in K^{4 \times 4}$, $V_n := (\tilde{v}_1^{(n)}, \dots, \tilde{v}_4^{(n)}) \in K^{4 \times 4}$, and diagonal matrices $D_0^{(n)}, D_1^{(n)}$ from (1.1), we have
  $$A^{(n)}(s_0^{(n)}) = U_n D_0^{(n)} V_n^\top \in \mathrm{GL}_4(K), \qquad A^{(n)}(y^{(n)}) = U_n D_1^{(n)} V_n^\top.$$
  In particular, $U_n, V_n, D_0^{(n)} \in \mathrm{GL}_4(K)$, and the matrix
  $$P_n := A^{(n)}(y^{(n)})^\top \bigl(A^{(n)}(s_0^{(n)})^\top\bigr)^{-1} = \bigl(V_n D_1^{(n)} U_n^\top\bigr)\bigl(U_n^{-\top} (D_0^{(n)})^{-1} V_n^{-1}\bigr) = V_n \bigl(D_1^{(n)} (D_0^{(n)})^{-1}\bigr) V_n^{-1}$$
  is $K$-diagonalizable with exact eigenvector equations
  $$P_n \tilde{v}_j^{(n)} = \alpha_j^{(n)} \tilde{v}_j^{(n)} \qquad (1 \le j \le 4), \tag{1.2}$$
  where $\alpha_j^{(n)} := (D_1^{(n)})_{jj} / (D_0^{(n)})_{jj} \in K$.

  As $n \to \infty$, $P_n \to P := A(y)^\top (A(s_0)^\top)^{-1}$. Since $\chi_{P_n} \in \mathcal{S}_4(K)$ for all large $n$ and $\mathcal{S}_4(K)$ is closed (Part 1, Lemma 4.2), $\chi_P \in \mathcal{S}_4(K)$ splits completely over $K$. The eigenvalues of $P$ are the eigenvalues of multiplication by $w_1/z_1$ on $K_1$ and by $w_2/z_2$ on $K_2$. Because $K_1/K$ and $K_2/K$ are quadratic field extensions, an element of $K_i$ has minimal polynomial splitting over $K$ if and only if it lies in $K$. Hence
  $$\frac{w_1}{z_1} = c_1 \in K \qquad \text{and} \qquad \frac{w_2}{z_2} = c_2 \in K.$$
  Because $y = (c_1 z_1, c_2 z_2)$ and $s_0 = (z_1, z_2)$ are linearly independent, we must have $c_1 \neq c_2$. Consequently, $P$ acts as scalar multiplication by $c_1$ on $K_1$ and by $c_2$ on $K_2$:
  $$P = \begin{pmatrix} c_1 I_2 & 0 \\ 0 & c_2 I_2 \end{pmatrix}, \qquad \chi_P(\lambda) = (\lambda - c_1)^2 (\lambda - c_2)^2.$$
  Since the coefficients of $\chi_{P_n}(\lambda) = \prod_{j=1}^4 (\lambda - \alpha_j^{(n)})$ converge to those of $\chi_P(\lambda)$, the roots $\alpha_1^{(n)}, \dots, \alpha_4^{(n)} \in K$ are uniformly bounded in $|\cdot|_K$. Passing to a subsequence by local compactness of $K$, $\alpha_j^{(n)} \to \bar{\alpha}_j \in K$ for each $j$, with $\prod_{j=1}^4 (\lambda - \bar{\alpha}_j) = (\lambda - c_1)^2 (\lambda - c_2)^2$. Thus exactly two indices (say $j = 1, 2$) satisfy $\bar{\alpha}_j = c_1$. Passing to the limit $n \to \infty$ in (1.2) for $j = 1$ yields
  $$P \bar{v}_1 = c_1 \bar{v}_1 \implies \bar{v}_1 \in \ker(P - c_1 I_4) = K_1.$$
  Yet $\|\bar{v}_1\| = 1$ and $\bar{v}_1 \in K_2$, contradicting $K_1 \cap K_2 = \{0\}$. $\blacksquare$

### 1.2 Why Single-Subspace $\mathcal{R}$-Diagonalizability Alone Cannot Suffice

It is instructive to note why the two-stage reduction and eigenvector localization of Theorem 1.1 are structurally necessary, and why a naive single-stage argument on $H_J = \operatorname{span}_{\mathcal{R}}(w_7, w_8)^\perp$ over $\mathcal{R}$ cannot succeed without using the Case-3 collapse of $u_j, v_j$.

**Proposition 1.2 (Existence of Simultaneously $\mathcal{R}$-Diagonalizable $6 \times 6$ Pencils Reducing to $\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 2} \oplus 0$; PROVED).** *There exists a $4$-dimensional subspace $\mathcal{M} = \{S(x) : x \in \mathcal{R}^4\} \subset \mathrm{Mat}_6(\mathcal{O})$ of simultaneously $\mathcal{R}$-diagonalizable $6 \times 6$ matrices ($S(x) = U \operatorname{diag}(\ell_1(x), \dots, \ell_6(x)) V^\top$ with $U, V \in \mathrm{GL}_6(\mathcal{R})$ and $\ell_j \in (\mathcal{R}^4)^*$) such that*
$$S(x) \equiv (x_1 I_2 + x_2 J) \oplus (x_3 I_2 + x_4 J) \oplus 0_2 \pmod{\mathfrak{m}} \qquad \forall x \in \mathcal{O}^4.$$
*In particular, on a single $4$-dimensional slice subspace $H_J$ with $\overline{H_J} = K_1 \times K_2$, simultaneous $\mathcal{R}$-diagonalizability of $T(t)|_{H_J}$ (and real-rootedness of $S(a)^{-1} S(b)$) imposes no contradiction on its own.*

*Proof.* Since $\operatorname{rank}_{\mathbb{R}}(\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 2}) = 6$, choose an exact rank-$6$ real decomposition
$$(x_1 I_2 + x_2 J) \oplus (x_3 I_2 + x_4 J) = \sum_{j=1}^6 u_j v_j^\top \ell_j(x) \qquad (u_j, v_j \in \mathbb{R}^4, \; \ell_j \in (\mathbb{R}^4)^*).$$
Choose any $\alpha_j, \beta_j \in \mathbb{R}^2$ ($1 \le j \le 6$) such that $\hat{u}_j := (u_j, t \alpha_j) \in \mathcal{O}^6$ and $\hat{v}_j := (v_j, t \beta_j) \in \mathcal{O}^6$ each form a basis of $\mathcal{R}^6$ (generic $\alpha_j, \beta_j$ suffice, since $\operatorname{rank}_{\mathbb{R}}(u_1, \dots, u_6) = 4$). Then $S(x) := \sum_{j=1}^6 \hat{u}_j \hat{v}_j^\top \ell_j(x) = U \operatorname{diag}(\ell_1(x), \dots, \ell_6(x)) V^\top$ is simultaneously $\mathcal{R}$-diagonalizable over $\mathcal{R}$ and satisfies $S(x) \equiv (x_1 I_2 + x_2 J) \oplus (x_3 I_2 + x_4 J) \oplus 0_2 \pmod{\mathfrak{m}}$. $\blacksquare$

*(Remark: Even for a single $2$-slice $4 \times 4$ pencil $S(x) = \begin{pmatrix} x_1 I_2 + x_2 J & t B_0(x) \\ t C_0(x) & 0 \end{pmatrix}$ with $B_0, C_0 \in \mathrm{Mat}_2(\mathbb{R}[x_1, x_2]_1)$, the block inverse $S(a)^{-1} = O(t^{-2})$ blows up and $S(a)^{-1} S(b)$ has eigenvalues equal to those of $C_0(a)^{-1} C_0(b)$ and $B_0(a)^{-1} B_0(b)$ — completely erasing the complex eigenvalues of $A(a)^{-1} A(b)$. Theorem 1.1 bypasses this rank-deficiency mechanism by passing to the $4 \times 4$ quotient $A^{(n)} \to \langle K_1 \times K_2 \rangle_K$, where $A(s_0)$ is genuinely invertible modulo $\mathfrak{m}$, and confronting the resulting eigenvectors with the Case-3 collapse $\bar{v}_j \in K_2$.)*

### 1.3 Consequences: $3$-Way Disjunction Charts and the $M \ge 4$ Frontier

**Corollary 1.3 (Real and $p$-adic $3$-Way Disjunction Topological Border-Rank Charts; PROVED).**
*(a) Over $K = \mathbb{R}$, for any polynomials $f_1, f_2, f_3 \in \mathbb{Z}[\theta]$, the $6 \times 6 \times 6$ integer tensor family $T(\theta) := \bigoplus_{i=1}^3 \bigl(I_2, C(\lambda^2 - f_i(\theta))\bigr)$ satisfies*
$$\{\theta \in \mathbb{R}^p : \operatorname{brank}_{\mathbb{R}} T(\theta) \le 8\} = \{\theta \in \mathbb{R}^p : f_1(\theta) \ge 0 \;\vee\; f_2(\theta) \ge 0 \;\vee\; f_3(\theta) \ge 0\}.$$
*(b) Over $K = \mathbb{Q}_p$ (for every prime $p$), the same $6 \times 6 \times 6$ integer family satisfies*
$$\{\theta \in \mathbb{Q}_p^p : \operatorname{brank}_{\mathbb{Q}_p} T(\theta) \le 8\} = \{\theta \in \mathbb{Q}_p^p : f_1(\theta) \in P_2(\mathbb{Q}_p) \;\vee\; f_2(\theta) \in P_2(\mathbb{Q}_p) \;\vee\; f_3(\theta) \in P_2(\mathbb{Q}_p)\}.$$

*Proof.* By Part 2 (Theorem 2.1), $\operatorname{brank}_K(I_2, C(\lambda^2 - f_i(\theta))) = 2$ if $\lambda^2 - f_i(\theta)$ splits over $K$ (i.e., $f_i(\theta) \ge 0$ over $\mathbb{R}$, or $f_i(\theta) \in P_2(\mathbb{Q}_p)$ over $\mathbb{Q}_p$), and $3$ otherwise. If at least one $f_i(\theta)$ splits, subadditivity gives $\operatorname{brank}_K T(\theta) \le 2 + 3 + 3 = 8$. If none of $f_1(\theta), f_2(\theta), f_3(\theta)$ splits, then $K_i := K[t]/(t^2 - f_i(\theta))$ are three quadratic field extensions of $K$ and $T(\theta) \cong \langle K_1 \times K_2 \times K_3 \rangle_K$, so Theorem 1.1 gives $\operatorname{brank}_K T(\theta) = 9 > 8$. $\blacksquare$

**Corollary 1.4 ($3$-Mode Inductive Obstruction for $M = 4$ and Remaining Frontier for $M \ge 4$; PROVED / OPEN).**
*(a) **PROVED:** Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ and let $K_1, K_2, K_3, K_4$ be quadratic field extensions of $K$. In any rank-$11$ approximation $T^{(n)} = \sum_{j=1}^{11} \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to \langle K_1 \times K_2 \times K_3 \times K_4 \rangle_K$ with normalized limits $\bar{u}_j, \bar{v}_j, \bar{w}_j$, there cannot exist a block $i \in \{1, 2, 3, 4\}$ and three distinct indices $j, k, \ell \in \{1, \dots, 11\}$ such that $\bar{u}_j \in K_i$, $\bar{v}_k \in K_i$, and $\bar{w}_\ell \in K_i$.*
*(b) **OPEN:** Whether $\operatorname{brank}_K(\langle K_1 \times \dots \times K_M \rangle_K) = 3M$ holds for $M \ge 4$.*

*Proof of (a).* If $\bar{u}_j, \bar{v}_k, \bar{w}_\ell \in K_i$ with $j, k, \ell$ distinct, then the hyperplanes $(u_j^{(n)})^\perp, (v_k^{(n)})^\perp, (w_\ell^{(n)})^\perp$ converge to hyperplanes containing $K_i^\perp = \prod_{r \neq i} K_r$. Choosing $6$-dimensional subspaces $L_n^{(a)}$ inside these hyperplanes converging to $\prod_{r \neq i} K_r$ kills the three distinct terms $j, k, \ell$ and yields rank-$\le 8$ approximations to $\langle \prod_{r \neq i} K_r \rangle_K$, contradicting Theorem 1.1. $\blacksquare$

*(Remark on $M = 4$: Unlike $M = 3$, Part 2 Lemma 4.1 for $M = 4$ requires every $3$-tuple of limiting vectors in each mode to span a subspace containing some $K_i$, which permits **two** active blocks per mode — for instance $\bar{u}_j \in K_1 \cup K_2$, $\bar{v}_j \in K_2 \cup K_3$, $\bar{w}_j \in K_3 \cup K_4$, which avoids the $3$-mode obstruction of Corollary 1.4(a). Ruling out two-active-block configurations for $M = 4$ is the exact next step toward general-$M$ additivity.)*

---

## 2. Zero-Sum Rank-$1$ Span Obstruction for $P_{B_1} \oplus P_{B_2}$ with $K$-Eigenvalues

We now turn to the direct sum of two companion pencils $T = (I_{d_1}, C_1) \oplus (I_{d_2}, C_2) \in K^{D \times D \times 4}$ ($D = d_1 + d_2$) when $C_1$ or $C_2$ possesses $K$-eigenvalues in addition to non-$K$ eigenvalues. Recall from Part 3 (Theorem 3.2) that in the minimal split-dimension case $r = \dim E^{\mathrm{split}} = 1$, where
$$T = \bigl(I_{1+s_1},\, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})\bigr) \oplus \bigl(I_{s_2},\, C_2^{\mathrm{rf}}\bigr), \qquad s_1, s_2 \ge 2, \quad s := s_1 + s_2, \quad D = s + 1,$$
every rank-$(D+1)$ approximation $T^{(n)} \to T$ collapses modes $1$ and $2$ strictly into $E^{\mathrm{rf}} = \{0\} \times K^s$ ($v(\pi_1 u_j) \ge 1, v(\pi_2 v_j) \ge 1$) and collapses mode $3$ onto the single spectral line $K(1, \lambda_0, 0, 0)$. Changing basis in mode $3$ to the slices
$$S_0 = \operatorname{diag}(1, I_{s_1}, 0), \quad S_1 = \operatorname{diag}(0, C_1^{\mathrm{rf}} - \lambda_0 I_{s_1}, 0), \quad S_2 = \operatorname{diag}(0, 0, I_{s_2}), \quad S_3 = \operatorname{diag}(0, 0, C_2^{\mathrm{rf}}),$$
every normalized Laurent degeneration $T(t) = \sum_{j=1}^{D+1} c_j t^{-d_j} u_j(t) \otimes v_j(t) \otimes w_j(t) = T + O(t)$ over $K((t))$ satisfies $v(w_{j, 0}) = 0$ and $v(w_{j, 1}), v(w_{j, 2}), v(w_{j, 3}) \ge 1$ for all $j = 1, \dots, s + 2$.

We now eliminate **all** arbitrary-order ($d \ge 1$) balanced collapsed degenerations ($d_j = d$, $v(w_{j,k}) \ge d$ for $k = 1, 2, 3$) via an elementary, field-uniform rank-$1$ span obstruction.

**Theorem 2.1 (Zero-Sum Rank-$1$ Span Obstruction and Arbitrary-Order Balanced Impossibility for $P_{B_1} \oplus P_{B_2}$ with $r = 1$; PROVED).**
*(a) **Zero-Sum Rank-$1$ Span Obstruction:** Let $K$ be any infinite field, let $s_1, s_2 \ge 2$ with $s := s_1 + s_2$, and let $C_1^{\mathrm{rf}} \in K^{s_1 \times s_1}$ and $C_2^{\mathrm{rf}} \in K^{s_2 \times s_2}$ be matrices with **no eigenvalues in $K$**. Fix any $\lambda_0 \in K$, and define the three $s \times s$ block-diagonal matrices*
$$S_1^{\mathrm{rf}} := \begin{pmatrix} C_1^{\mathrm{rf}} - \lambda_0 I_{s_1} & 0 \\ 0 & 0 \end{pmatrix}, \qquad S_2^{\mathrm{rf}} := \begin{pmatrix} 0 & 0 \\ 0 & I_{s_2} \end{pmatrix}, \qquad S_3^{\mathrm{rf}} := \begin{pmatrix} 0 & 0 \\ 0 & C_2^{\mathrm{rf}} \end{pmatrix}.$$
*Then there do **not** exist $s + 2$ rank-$\le 1$ matrices $R_1, \dots, R_{s+2} \in \mathrm{Mat}_{s \times s}(K)$ such that*
$$\sum_{j=1}^{s+2} R_j = 0 \qquad \text{and} \qquad S_1^{\mathrm{rf}}, S_2^{\mathrm{rf}}, S_3^{\mathrm{rf}} \in \operatorname{span}_K(R_1, \dots, R_{s+2}).$$
*(b) **Arbitrary-Order Balanced Impossibility:** For $T = (I_{1+s_1}, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})) \oplus (I_{s_2}, C_2^{\mathrm{rf}}) \in K^{D \times D \times 4}$ ($D = s + 1$) and **every** order $d \ge 1$, no uniform-order rank-$(D+1)$ Laurent degeneration $T(t) = \sum_{j=1}^{s+2} c_j t^{-d} u_j(t) \otimes v_j(t) \otimes w_j(t) = T + O(t)$ over $K((t))$ with $v(w_{j, 0}) = 0$ and $v(w_{j, 1}), v(w_{j, 2}), v(w_{j, 3}) \ge d$ for all $j = 1, \dots, s + 2$ exists.*

*Proof.*
**(a)** Suppose for contradiction that such rank-$\le 1$ matrices $R_1, \dots, R_{s+2} \in \mathrm{Mat}_{s \times s}(K)$ exist, and write
$$S_m^{\mathrm{rf}} = \sum_{j=1}^{s+2} c_{m, j} R_j \qquad (m = 1, 2, 3)$$
with $c_{m, j} \in K$. Fix any index $k_0 \in \{1, \dots, s + 2\}$. Subtracting $c_{m, k_0} \sum_{j=1}^{s+2} R_j = 0$ eliminates $R_{k_0}$:
$$S_m^{\mathrm{rf}} = \sum_{j \neq k_0} \tilde{c}_{m, j} R_j, \qquad \tilde{c}_{m, j} := c_{m, j} - c_{m, k_0} \qquad (m = 1, 2, 3).$$
Since $S_2^{\mathrm{rf}} \neq 0$, there exists an index $k_1 \neq k_0$ such that $(\tilde{c}_{2, k_1}, \tilde{c}_{3, k_1}) \neq (0, 0)$. Consider the $2$-dimensional subspace $L \subset \operatorname{span}_K(S_1^{\mathrm{rf}}, S_2^{\mathrm{rf}}, S_3^{\mathrm{rf}})$ defined by cancelling the $R_{k_1}$-coefficient:
$$L := \bigl\{x_1 S_1^{\mathrm{rf}} + x_2 S_2^{\mathrm{rf}} + x_3 S_3^{\mathrm{rf}} : x_1 \tilde{c}_{1, k_1} + x_2 \tilde{c}_{2, k_1} + x_3 \tilde{c}_{3, k_1} = 0\bigr\} \subseteq \operatorname{span}_K\{R_j : j \notin \{k_0, k_1\}\}.$$
Because $(\tilde{c}_{2, k_1}, \tilde{c}_{3, k_1}) \neq (0, 0)$, the defining equation of $L$ does not force $x_1 = 0$, and also admits a nonzero solution with $x_1 = 0$:
- Pick a nonzero $M_2 = c S_2^{\mathrm{rf}} + d S_3^{\mathrm{rf}} \in L$ (so $(c, d) \neq (0, 0)$).
- Pick $M_1' = S_1^{\mathrm{rf}} + a' S_2^{\mathrm{rf}} + b' S_3^{\mathrm{rf}} \in L$. Adding $M_2$ to $M_1'$ if $(a', b') = (0, 0)$ yields $M_1 = S_1^{\mathrm{rf}} + a S_2^{\mathrm{rf}} + b S_3^{\mathrm{rf}} \in L$ with $(a, b) \neq (0, 0)$.

Since $C_1^{\mathrm{rf}}$ and $C_2^{\mathrm{rf}}$ have no eigenvalues in $K$, both $C_1^{\mathrm{rf}} - \lambda_0 I_{s_1}$ and $a I_{s_2} + b C_2^{\mathrm{rf}}$ are invertible, so $M_1 \in \mathrm{GL}_s(K)$. Because $M_1, M_2$ lie in the span of the $s$ rank-$\le 1$ matrices $\{R_j : j \notin \{k_0, k_1\}\}$, invertibility of $M_1$ forces each $R_j = p_j q_j^\top$ ($j \notin \{k_0, k_1\}$) to have rank $1$, with $\{p_j : j \notin \{k_0, k_1\}\}$ and $\{q_j : j \notin \{k_0, k_1\}\}$ both bases of $K^s$, and $M_1^{-1} M_2$ is $K$-diagonalizable with column eigenvectors $\{q_j\}$ (and $M_2 M_1^{-1}$ has column eigenvectors $\{p_j\}$).

On the other hand,
$$M_1^{-1} M_2 = \begin{pmatrix} 0_{s_1} & 0 \\ 0 & (a I_{s_2} + b C_2^{\mathrm{rf}})^{-1}(c I_{s_2} + d C_2^{\mathrm{rf}}) \end{pmatrix}.$$
Since $C_2^{\mathrm{rf}}$ has no eigenvalues in $K$, the bottom-right $s_2 \times s_2$ block splits completely over $K$ if and only if $(c, d) = \mu (a, b)$ for some $\mu \in K^\times$, in which case $M_1^{-1} M_2 = 0_{s_1} \oplus \mu I_{s_2}$ (and likewise $M_2 M_1^{-1} = 0_{s_1} \oplus \mu I_{s_2}$).

Consequently, the $s$ rank-$1$ matrices $\{R_j : j \notin \{k_0, k_1\}\}$ partition into two subsets $B_1$ (of size $s_1$, corresponding to eigenvalue $0$, with $p_j, q_j \in E_1^{\mathrm{rf}}$) and $B_2$ (of size $s_2$, corresponding to eigenvalue $\mu$, with $p_j, q_j \in E_2^{\mathrm{rf}}$). Because $\{p_j : j \in B_1\}$ and $\{q_j : j \in B_1\}$ are bases of $E_1^{\mathrm{rf}}$, the sum $A_1 := \sum_{j \in B_1} p_j q_j^\top$ has exact rank $s_1$; similarly $A_2 := \sum_{j \in B_2} p_j q_j^\top$ has exact rank $s_2$. Therefore
$$\operatorname{rank}_K\Bigl(\sum_{j \notin \{k_0, k_1\}} R_j\Bigr) = \operatorname{rank}_K(A_1 \oplus A_2) = s_1 + s_2 = s \ge 4.$$
Yet $\sum_{j=1}^{s+2} R_j = 0$ implies $\sum_{j \notin \{k_0, k_1\}} R_j = -(R_{k_0} + R_{k_1})$, which has rank $\le 2 < 4 \le s$, a contradiction.

**(b)** Suppose $T(t) = \sum_{j=1}^{s+2} c_j t^{-d} u_j(t) \otimes v_j(t) \otimes w_j(t) = T + O(t)$ satisfies $v(w_{j, 0}) = 0$ and $v(w_{j, k}) \ge d$ ($k = 1, 2, 3$). Write $\tilde{u}_j^{(0)} := [t^0]\pi_{\mathrm{rf}}(u_j) \in K^s$, $\tilde{v}_j^{(0)} := [t^0]\pi_{\mathrm{rf}}(v_j) \in K^s$, $w_{j, 0}^{(0)} := [t^0] w_{j, 0} \in K^\times$, and $w_{j, k}^* := [t^d] w_{j, k} \in K$ ($k = 1, 2, 3$). Define the $s + 2$ rank-$\le 1$ matrices $R_j := c_j w_{j, 0}^{(0)} \tilde{u}_j^{(0)} (\tilde{v}_j^{(0)})^\top \in \mathrm{Mat}_{s \times s}(K)$.
- On the $(\mathrm{rf}, \mathrm{rf}, 0)$ block at order $t^{-d}$ ($-d < 0$), $T(t) = T + O(t)$ gives $\sum_{j=1}^{s+2} R_j = 0$.
- On the $(\mathrm{rf}, \mathrm{rf}, k)$ block ($k = 1, 2, 3$), every summand has valuation $\ge -d + d = 0$, so reading the $t^0$ coefficient gives
  $$S_k^{\mathrm{rf}} = \sum_{j=1}^{s+2} c_j w_{j, k}^* \tilde{u}_j^{(0)} (\tilde{v}_j^{(0)})^\top = \sum_{j=1}^{s+2} \frac{w_{j, k}^*}{w_{j, 0}^{(0)}} R_j \qquad (k = 1, 2, 3).$$
This contradicts part (a). $\blacksquare$

### 2.2 Reduction of the Minimal $r = 1$ Case to a $4 \times 5 \times 4$ Grassmannian Closure Problem

We also record a clean structural reduction of the minimal $r = 1$ open case $T = (I_3, \operatorname{diag}(1, J)) \oplus (I_2, J) \in \mathbb{R}^{5 \times 5 \times 4}$ (border rank threshold $6$) to a single $4 \times 5 \times 4$ tensor whose mode-$2$ flattening rank equals the target rank $5$.

**Proposition 2.2 (Reduction to Grassmannian Rank-$1$-Span Closure; PROVED).** *Consider the $4 \times 5 \times 4$ real tensor $S := P_1 \oplus (I_2, J)$ whose $4$ mode-$3$ slices are*
$$S(a_1, b_1, a_2, b_2) = \begin{pmatrix} a_1 + b_1 & 0 & 0 & 0 & 0 \\ 0 & b_1 & a_1 & 0 & 0 \\ 0 & 0 & 0 & a_2 & -b_2 \\ 0 & 0 & 0 & b_2 & a_2 \end{pmatrix}.$$
*(a) The $5$ mode-$2$ slices of $S$ are linearly independent, spanning a $5$-dimensional subspace $V_S \in \mathrm{Gr}(5, 16)(\mathbb{R})$ (equivalently, in a basis of $\mathbb{R}^4$ with $(1, 1, 0, 0) \mapsto e_1$, $V_S = \left\{\begin{pmatrix} c_1 & 0 & 0 & 0 \\ c_2 & c_3 & 0 & 0 \\ 0 & 0 & c_4 & -c_5 \\ 0 & 0 & c_5 & c_4 \end{pmatrix}\right\}$). Consequently, $\operatorname{brank}_{\mathbb{R}}(S) \le 5$ holds if and only if $V_S$ lies in the Euclidean closure of the set of $5$-planes in $\mathrm{Gr}(5, 16)(\mathbb{R})$ spanned by $5$ rank-$1$ matrices.*
*(b) If $\operatorname{brank}_{\mathbb{R}}(T) \le 5$ for $T = (I_3, \operatorname{diag}(1, J)) \oplus (I_2, J)$ — or more precisely, if $\operatorname{brank}_{\mathbb{R}}(T) \le 5$ is replaced by the threshold $6$: if $T^{(n)} \to T$ has rank $\le 6$ with $\bar{u}_6 \in E_1^{\mathrm{rf}}$ — then restricting mode $1$ to $(u_6^{(n)})^\perp$ yields $\operatorname{brank}_{\mathbb{R}}(S) \le 5$.*

*Proof.*
**(a)** The $5$ mode-$2$ slices of $S$ have disjoint nonzero supports in $\mathrm{Mat}_{4 \times 4}(\mathbb{R})$, so they are linearly independent. For any sequence $S^{(n)} = \sum_{j=1}^5 u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to S$, the $5$ mode-$2$ slices of $S^{(n)}$ are linearly independent for all large $n$, forcing $v_1^{(n)}, \dots, v_5^{(n)}$ to be a basis of $\mathbb{R}^5$; hence the $5$-dimensional mode-$2$ slice space of $S^{(n)}$ equals $\operatorname{span}\{u_j^{(n)} (w_j^{(n)})^\top : 1 \le j \le 5\}$ and converges to $V_S$ in $\mathrm{Gr}(5, 16)(\mathbb{R})$. Conversely, any sequence of $5$-planes $\operatorname{span}\{u_j^{(n)} (w_j^{(n)})^\top\} \to V_S$ lifts directly to a sequence of rank-$\le 5$ tensors converging to $S$.

**(b)** If $\bar{u}_6 \in E_1^{\mathrm{rf}} \setminus \{0\}$, then by $\mathrm{GL}_2(\mathbb{R})$-transitivity of the centralizer of $J$ on $E_1^{\mathrm{rf}} \setminus \{0\}$, we may assume $\bar{u}_6 = (0, 1, 0, 0, 0)^\top$. Then $(u_6^{(n)})^\perp \to \operatorname{span}(e_1, e_3, e_4, e_5)$, and restricting mode $1$ of $T^{(n)}$ to $(u_6^{(n)})^\perp$ kills term $6$ and yields rank-$\le 5$ tensors converging to $S$ (up to row/column permutation). $\blacksquare$

*(Numerical observation: Across $15$ random BFGS trials on $S$ at real rank $5$, every trial hits an exact floor of $\frac{1}{2}\|S - \hat{S}\|_F^2 = 0.500000$; across $10$ collapsed-regime Grassmannian least-squares trials on $V_S$, every trial hits a floor of $0.250000$, strongly supporting $\operatorname{brank}_{\mathbb{R}}(S) = 6$.)*

**Open Problem 2.3 (Multi-Scale Collapse for $P_{B_1} \oplus P_{B_2}$ and Full Real Topological Border-Rank Universality; OPEN).** *Theorem 2.1 eliminates all arbitrary-order balanced collapsed degenerations of $T = (I_{1+s_1}, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})) \oplus (I_{s_2}, C_2^{\mathrm{rf}})$. Ruling out pole-cancelling multi-scale collapsed degenerations ($v(w_{j,k}) < d_j$) for $P_{B_1} \oplus P_{B_2}$ (including $r \ge 2$) and extending to $M \ge 3$ remains open; by Part 2 (Theorem 5.3), this is the exact remaining hurdle to proving that sublevel real topological border-rank charts realize every closed semialgebraic subset of $\mathbb{R}^p$ defined over $\mathbb{Q}$.*

---

## 3. Real and $p$-adic Symmetric (Waring) Topological Border-Rank Charts

We now initiate the parallel theory for **symmetric $3$-tensors**, equivalently homogeneous cubic forms $f \in \mathrm{Sym}^3(K^n) \cong K[x_1, \dots, x_n]_3$ ($K \in \{\mathbb{R}, \mathbb{Q}_p\}$).

### 3.1 Definitions and Exact Definability Converse

For $f \in \mathrm{Sym}^3(K^n)$, define:
- the **weighted Waring rank** $\operatorname{srank}_K^{\mathrm{wt}}(f) := \min\{r \in \mathbb{N} : f(x) = \sum_{j=1}^r c_j \ell_j(x)^3,\; c_j \in K,\; \ell_j \in (K^n)^*\}$;
- the **unweighted Waring rank** $\operatorname{srank}_K^{\mathrm{unwt}}(f) := \min\{r \in \mathbb{N} : f(x) = \sum_{j=1}^r \ell_j(x)^3,\; \ell_j \in (K^n)^*\}$.

Over $K = \mathbb{R}$, every scalar is a cube ($c_j = (c_j^{1/3})^3$), so $\operatorname{srank}_{\mathbb{R}}^{\mathrm{wt}}(f) = \operatorname{srank}_{\mathbb{R}}^{\mathrm{unwt}}(f) =: \operatorname{srank}_{\mathbb{R}}(f)$. Over $K = \mathbb{Q}_p$, $P_3(\mathbb{Q}_p) \subsetneq \mathbb{Q}_p$, so weighted and unweighted Waring ranks are distinct invariants. Write $SR_r^{\mathrm{wt}}(K)$ and $SR_r^{\mathrm{unwt}}(K)$ for the corresponding rank-$\le r$ loci in $\mathrm{Sym}^3(K^n)$, and define the **symmetric (Waring) topological border ranks**
$$\operatorname{sbrank}_K^{\mathrm{wt}}(f) := \min\bigl\{r \in \mathbb{N} : f \in \overline{SR_r^{\mathrm{wt}}(K)}\bigr\}, \qquad \operatorname{sbrank}_K^{\mathrm{unwt}}(f) := \min\bigl\{r \in \mathbb{N} : f \in \overline{SR_r^{\mathrm{unwt}}(K)}\bigr\}$$
(with $\operatorname{sbrank}_{\mathbb{R}} := \operatorname{sbrank}_{\mathbb{R}}^{\mathrm{wt}} = \operatorname{sbrank}_{\mathbb{R}}^{\mathrm{unwt}}$). Every cubic form $f \in \mathrm{Sym}^3(K^n)$ corresponds to a symmetric $3$-tensor $T_f \in K^{n \times n \times n}$ via polarization ($T_f(x, x, x) = f(x)$), and $f = \sum_{j=1}^r c_j \ell_j^3$ implies $T_f = \sum_{j=1}^r c_j \ell_j^{\otimes 3}$, whence
$$\operatorname{brank}_K(T_f) \le \operatorname{sbrank}_K^{\mathrm{wt}}(f) \le \operatorname{sbrank}_K^{\mathrm{unwt}}(f). \tag{3.1}$$

**Theorem 3.1 (Converse — Exact Definability Upper Bound for Waring Topological Border-Rank Charts; PROVED).**
*(a) Over $K = \mathbb{R}$, for every integer cubic form family $f_\theta \in \mathbb{Z}[\theta][x_1, \dots, x_n]_3$ and every $r \in \mathbb{N}$, the sublevel real Waring topological border-rank chart $\{\theta \in \mathbb{R}^p : \operatorname{sbrank}_{\mathbb{R}}(f_\theta) \le r\}$ is a **closed semialgebraic subset of $\mathbb{R}^p$ defined over $\mathbb{Q}$**.*
*(b) Over $K = \mathbb{Q}_p$, for every integer cubic form family $f_\theta$ and every $r \in \mathbb{N}$, both $\{\theta \in \mathbb{Q}_p^p : \operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{wt}}(f_\theta) \le r\}$ and $\{\theta \in \mathbb{Q}_p^p : \operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{unwt}}(f_\theta) \le r\}$ are **closed $\emptyset$-definable subsets of $\mathbb{Q}_p^p$** in $L_{\mathrm{ring}}$ (quantifier-free definable in $L_{\mathrm{Mac}}$).*

*Proof.* Identical to Part 2 (Theorem 1.1): $SR_r^{\mathrm{wt}}(K)$ and $SR_r^{\mathrm{unwt}}(K)$ are $\emptyset$-$\exists$-definable in $L_{\mathrm{ring}}$, the Euclidean/valuation closures $\overline{SR_r^{\mathrm{wt}}(K)}$ and $\overline{SR_r^{\mathrm{unwt}}(K)}$ are $\emptyset$-definable in $L_{\mathrm{ring}}$ (using the $\emptyset$-definability of $\mathbb{Z}_p$ for all primes $p$), and pulling back along the polynomial map $\theta \mapsto f_\theta$ preserves closedness and $\emptyset$-definability; Tarski–Seidenberg and Macintyre's quantifier elimination conclude. $\blacksquare$

### 3.2 Exact Binary-Gap Cubic Forms and the Weighted vs. Unweighted $p$-adic Dichotomy

For a binary cubic form $f(x, y) = a x^3 + 3 b x^2 y + 3 c x y^2 + d y^3 \in K[x, y]_3$, its **Hessian quadratic form** is
$$H_f(x, y) := \det \begin{pmatrix} a x + b y & b x + c y \\ b x + c y & c x + d y \end{pmatrix} = (ac - b^2) x^2 + (ad - bc) x y + (bd - c^2) y^2,$$
with discriminant $\operatorname{disc}(H_f) := (ad - bc)^2 - 4(ac - b^2)(bd - c^2)$.

**Lemma 3.2 (Hessian Discriminant Covariance; PROVED).** *For any $g \in \mathrm{GL}_2(K)$ and any $f \in \mathrm{Sym}^3(K^2)$,*
$$\operatorname{disc}(H_{f \circ g}) = (\det g)^6 \operatorname{disc}(H_f).$$

*Proof.* Write $H_f(x, y) = \det\bigl(\frac{1}{6} \nabla^2 f(x, y)\bigr)$. By the chain rule, $\nabla^2(f \circ g)(v) = g^\top (\nabla^2 f)(g v) g$, so $H_{f \circ g}(v) = (\det g)^2 H_f(gv)$. If $Q_f \in \mathrm{Sym}_2(K)$ is the symmetric matrix of the quadratic form $H_f$, then the symmetric matrix of $H_{f \circ g}$ is $Q_{f \circ g} = (\det g)^2 g^\top Q_f g$, whose determinant is $\det(Q_{f \circ g}) = (\det g)^4 (\det g)^2 \det(Q_f) = (\det g)^6 \det(Q_f)$. Since $\operatorname{disc}(H_f) = -4 \det(Q_f)$, the identity follows. $\blacksquare$

**Theorem 3.3 (Exact Binary-Gap Cubic Forms and Weighted vs. Unweighted $p$-adic Dichotomy; PROVED).**
*(a) **Real case ($K = \mathbb{R}$):** For every $a \in \mathbb{R}$, the binary cubic $q_a(x, y) := 3 x^2 y + a y^3$ satisfies*
$$\operatorname{sbrank}_{\mathbb{R}}(q_a) = \begin{cases} 2 & \text{if } a \ge 0, \\ 3 & \text{if } a < 0. \end{cases}$$
*(b) **$p$-adic weighted case ($K = \mathbb{Q}_p$, every prime $p$ including $p = 2, 3$):** For every $a \in \mathbb{Q}_p$,*
$$\operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{wt}}(q_a) = \begin{cases} 2 & \text{if } a \in P_2(\mathbb{Q}_p), \\ 3 & \text{if } a \notin P_2(\mathbb{Q}_p). \end{cases}$$
*(c) **$p$-adic unweighted case ($K = \mathbb{Q}_p$, every prime $p$ including $p = 2, 3$):** For every $a \in \mathbb{Q}_p$,*
$$\operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{unwt}}(3 x^2 y + 16 a y^3) \le 2 \iff a \in P_6(\mathbb{Q}_p).$$

*Proof.* Observe first that $H_{q_a}(x, y) = -x^2 + a y^2$ is never identically zero, so $q_a$ is never a pure cube (its $1$-flattening has rank $2$), giving $\operatorname{sbrank}_K^{\mathrm{wt}}(q_a) \ge \operatorname{brank}_K(T_{q_a}) \ge 2$ for all $a \in K$. Moreover, the algebraic identity
$$3 x^2 y + a y^3 = \frac{1}{2}(x + y)^3 - \frac{1}{2}(x - y)^3 + (a - 1) y^3$$
holds over every field of characteristic $0$, giving $\operatorname{sbrank}_K^{\mathrm{wt}}(q_a) \le \operatorname{srank}_K^{\mathrm{wt}}(q_a) \le 3$ for all $a \in K$.

For the symmetric $3$-tensor $T_{q_a}$ of $q_a(x, y) = 3 x^2 y + a y^3$, the two slices are
$$S_x = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}, \qquad S_y = \begin{pmatrix} 1 & 0 \\ 0 & a \end{pmatrix}, \qquad S_x^{-1} S_y = \begin{pmatrix} 0 & a \\ 1 & 0 \end{pmatrix} = C(\lambda^2 - a). \tag{3.2}$$
Hence $T_{q_a}$ is $\mathrm{GL}_2(K)$-equivalent to the companion pencil $(I_2, C(\lambda^2 - a))$.

**(a) and (b).** If $a = c^2$ with $c \in K^\times$, then the exact identity
$$3 x^2 y + c^2 y^3 = \frac{1}{2c}(x + c y)^3 - \frac{1}{2c}(x - c y)^3 \tag{3.3}$$
gives $\operatorname{sbrank}_K^{\mathrm{wt}}(q_a) \le \operatorname{srank}_K^{\mathrm{wt}}(q_a) \le 2$. If $a = 0$, then taking $\varepsilon_n \to 0$ in $K^\times$ yields
$$3 x^2 y = \lim_{n \to \infty} \frac{1}{\varepsilon_n}\bigl((x + \varepsilon_n y)^3 - x^3\bigr) \in \overline{SR_2^{\mathrm{wt}}(K)},$$
so $\operatorname{sbrank}_K^{\mathrm{wt}}(q_0) = 2$. Conversely, if $a \notin P_2(K)$ (i.e., $a < 0$ over $\mathbb{R}$, or $a \notin P_2(\mathbb{Q}_p)$ over $\mathbb{Q}_p$), then by (3.1), (3.2), and Part 2 (Theorem 2.1),
$$\operatorname{sbrank}_K^{\mathrm{wt}}(q_a) \ge \operatorname{brank}_K(T_{q_a}) = \operatorname{brank}_K\bigl(I_2, C(\lambda^2 - a)\bigr) = 3.$$

**(c)** Put $h_a(x, y) := 3 x^2 y + 16 a y^3 = q_{16 a}(x, y)$. Its Hessian discriminant is $\operatorname{disc}(H_{h_a}) = 4(16 a) = 2^6 a$.
- ($\Rightarrow$) For any $f = \ell_1^3 + \ell_2^3 \in SR_2^{\mathrm{unwt}}(\mathbb{Q}_p)$: if $\ell_1, \ell_2$ are linearly dependent, then $H_f \equiv 0$ and $\operatorname{disc}(H_f) = 0 \in P_6(\mathbb{Q}_p)$; if $\ell_1, \ell_2$ are linearly independent, then $f = (u^3 + v^3) \circ g$ for $g \in \mathrm{GL}_2(\mathbb{Q}_p)$, and since $H_{u^3 + v^3}(u, v) = uv$ has $\operatorname{disc} = 1$, Lemma 3.2 gives $\operatorname{disc}(H_f) = (\det g)^6 \in P_6(\mathbb{Q}_p)$. Because $z \mapsto z^6$ is continuous and proper on the locally compact field $\mathbb{Q}_p$, $P_6(\mathbb{Q}_p)$ is **closed** in $\mathbb{Q}_p$. Hence $h_a \in \overline{SR_2^{\mathrm{unwt}}(\mathbb{Q}_p)}$ implies $2^6 a = \operatorname{disc}(H_{h_a}) \in P_6(\mathbb{Q}_p)$, so $a \in P_6(\mathbb{Q}_p)$.
- ($\Leftarrow$) If $a = t^6$ with $t \in \mathbb{Q}_p^\times$, put $c := 4 t^3$, so $c^2 = 16 t^6 = 16 a$ and $\frac{1}{2c} = (2t)^{-3} \in P_3(\mathbb{Q}_p)$. Substituting into (3.3) gives
  $$h_a(x, y) = \bigl((2t)^{-1}(x + 4 t^3 y)\bigr)^3 + \bigl(-(2t)^{-1}(x - 4 t^3 y)\bigr)^3 \in SR_2^{\mathrm{unwt}}(\mathbb{Q}_p).$$
  If $a = 0$, then $h_0(x, y) = 3 x^2 y = \lim_{m \to \infty} \bigl((p^{-m} x + p^{2m} y)^3 + (-p^{-m} x)^3\bigr) \in \overline{SR_2^{\mathrm{unwt}}(\mathbb{Q}_p)}$. $\blacksquare$

### 3.3 Basic Closed Sets, $2$-Way Disjunctions, and $3$-Way Disjunctions as Waring Topological Border-Rank Charts

Combining Theorem 3.3 with Theorem 1.1 and the direct-sum cubic family
$$F_k(\theta; x_1, y_1, \dots, x_k, y_k) := \sum_{i=1}^k \bigl(3 x_i^2 y_i + f_i(\theta) y_i^3\bigr) \in \mathbb{Z}[\theta][x_1, y_1, \dots, x_k, y_k]_3$$
yields our main realizability theorem for symmetric (Waring) topological border-rank charts.

**Theorem 3.4 (Basic Closed Sets, $2$-Way Disjunctions, and $3$-Way Disjunctions as Waring Topological Border-Rank Charts; PROVED).** *Let $f_1, \dots, f_k \in \mathbb{Z}[\theta]$ ($k \ge 1$) and let $F_k(\theta) \in \mathrm{Sym}^3(\mathbb{Z}[\theta]^{2k})$ be the integer cubic form family defined above.*
1. *(Basic closed intersections — all $k \ge 1$):*
   $$\{\theta \in \mathbb{R}^p : \operatorname{sbrank}_{\mathbb{R}}(F_k(\theta)) \le 2k\} = \bigcap_{i=1}^k \{\theta \in \mathbb{R}^p : f_i(\theta) \ge 0\},$$
   $$\{\theta \in \mathbb{Q}_p^p : \operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{wt}}(F_k(\theta)) \le 2k\} = \bigcap_{i=1}^k \{\theta \in \mathbb{Q}_p^p : f_i(\theta) \in P_2(\mathbb{Q}_p)\}.$$
2. *($2$-way disjunctions — $k = 2$):*
   $$\{\theta \in \mathbb{R}^p : \operatorname{sbrank}_{\mathbb{R}}(F_2(\theta)) \le 5\} = \{\theta \in \mathbb{R}^p : f_1(\theta) \ge 0 \;\vee\; f_2(\theta) \ge 0\},$$
   $$\{\theta \in \mathbb{Q}_p^p : \operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{wt}}(F_2(\theta)) \le 5\} = \{\theta \in \mathbb{Q}_p^p : f_1(\theta) \in P_2(\mathbb{Q}_p) \;\vee\; f_2(\theta) \in P_2(\mathbb{Q}_p)\}.$$
3. *($3$-way disjunctions — $k = 3$):*
   $$\{\theta \in \mathbb{R}^p : \operatorname{sbrank}_{\mathbb{R}}(F_3(\theta)) \le 8\} = \{\theta \in \mathbb{R}^p : f_1(\theta) \ge 0 \;\vee\; f_2(\theta) \ge 0 \;\vee\; f_3(\theta) \ge 0\},$$
   $$\{\theta \in \mathbb{Q}_p^p : \operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{wt}}(F_3(\theta)) \le 8\} = \{\theta \in \mathbb{Q}_p^p : f_1(\theta) \in P_2(\mathbb{Q}_p) \;\vee\; f_2(\theta) \in P_2(\mathbb{Q}_p) \;\vee\; f_3(\theta) \in P_2(\mathbb{Q}_p)\}.$$

*Proof.* By (3.2), the symmetric $3$-tensor $T_{F_k(\theta)} \in K^{2k \times 2k \times 2k}$ of $F_k(\theta)$ is $\mathrm{GL}_{2k}(K)$-equivalent to the direct sum $\bigoplus_{i=1}^k (I_2, C(\lambda^2 - f_i(\theta)))$.
1. If $f_i(\theta) \in P_2(K)$ for all $i = 1, \dots, k$ (i.e., $f_i(\theta) \ge 0$ for $K = \mathbb{R}$, or $f_i(\theta) \in P_2(\mathbb{Q}_p)$ for $K = \mathbb{Q}_p$), then Theorem 3.3 and subadditivity give $\operatorname{sbrank}_K^{\mathrm{wt}}(F_k(\theta)) \le 2k$. Conversely, if $\operatorname{sbrank}_K^{\mathrm{wt}}(F_k(\theta)) \le 2k$, then by (3.1), $\operatorname{brank}_K(T_{F_k(\theta)}) \le 2k$. Restricting $T_{F_k(\theta)}$ to the $2$-dimensional slice pencil $(S_x, S_y) = (\bigoplus_{i=1}^k S_{x_i}, \bigoplus_{i=1}^k S_{y_i})$ shows that $S_x^{-1} S_y = \bigoplus_{i=1}^k C(\lambda^2 - f_i(\theta))$ has characteristic polynomial $\prod_{i=1}^k (\lambda^2 - f_i(\theta)) \in \mathcal{S}_{2k}(K)$ (Part 2, Theorem 2.1), forcing $f_i(\theta) \in P_2(K)$ for all $i = 1, \dots, k$.
2. For $k = 2$: if $f_1(\theta) \in P_2(K)$ or $f_2(\theta) \in P_2(K)$, Theorem 3.3 gives $\operatorname{sbrank}_K^{\mathrm{wt}}(F_2(\theta)) \le 2 + 3 = 5$. If neither lies in $P_2(K)$, then $T_{F_2(\theta)} \cong \langle K_1 \times K_2 \rangle_K$, so (3.1) and Part 1 (Theorem 4.4) give $\operatorname{sbrank}_K^{\mathrm{wt}}(F_2(\theta)) \ge \operatorname{brank}_K(\langle K_1 \times K_2 \rangle_K) = 6 > 5$.
3. For $k = 3$: if some $f_i(\theta) \in P_2(K)$, Theorem 3.3 gives $\operatorname{sbrank}_K^{\mathrm{wt}}(F_3(\theta)) \le 2 + 3 + 3 = 8$. If none of $f_1(\theta), f_2(\theta), f_3(\theta)$ lies in $P_2(K)$, then $T_{F_3(\theta)} \cong \langle K_1 \times K_2 \times K_3 \rangle_K$, so (3.1) and **Theorem 1.1** give $\operatorname{sbrank}_K^{\mathrm{wt}}(F_3(\theta)) \ge \operatorname{brank}_K(\langle K_1 \times K_2 \times K_3 \rangle_K) = 9 > 8$. $\blacksquare$

*(Note: By the identical argument using Theorem 3.3(c), for unweighted $p$-adic Waring topological border rank on $H_k(\theta) := \sum_{i=1}^k (3 x_i^2 y_i + 16 f_i(\theta) y_i^3)$, if $f_i(\theta) \in P_6(\mathbb{Q}_p)$ for all $i$, then $\operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{unwt}}(H_k(\theta)) \le 2k$; conversely, $\operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{unwt}}(H_k(\theta)) \le 2k$ implies $f_i(\theta) \in P_2(\mathbb{Q}_p)$ for all $i$ via (3.1). Whether $\operatorname{sbrank}_{\mathbb{Q}_p}^{\mathrm{unwt}}(H_k(\theta)) \le 2k$ forces $f_i(\theta) \in P_6(\mathbb{Q}_p)$ for $k \ge 2$ is an interesting open question on $p$-adic symmetric border-rank additivity.)*

---

## Summary of Remaining Frontiers

1. **General-$M$ Additivity for $\langle K_1 \times \dots \times K_M \rangle_K$ ($M \ge 4$, Section 1):** Theorem 1.1 settles $M = 3$ unconditionally over both $\mathbb{R}$ and $\mathbb{Q}_p$ via eigenvector localization, and Corollary 1.4 eliminates same-block $3$-mode hits for $M = 4$. The remaining frontier for $M \ge 4$ is ruling out two-active-block configurations (e.g., $\bar{u}_j \in K_1 \cup K_2$, $\bar{v}_j \in K_2 \cup K_3$, $\bar{w}_j \in K_3 \cup K_4$).
2. **Pole-Cancelling Multi-Scale Collapsed Degenerations of $P_{B_1} \oplus P_{B_2}$ and Full Real Universality (Section 2):** Theorem 2.1 eliminates all arbitrary-order balanced collapsed degenerations of $(I_{1+s_1}, \operatorname{diag}(\lambda_0, C_1^{\mathrm{rf}})) \oplus (I_{s_2}, C_2^{\mathrm{rf}})$, and Proposition 2.2 reduces the minimal case $(I_3, \operatorname{diag}(1, J)) \oplus (I_2, J)$ to the $4 \times 5 \times 4$ Grassmannian rank-$1$-span closure problem for $P_1 \oplus (I_2, J)$. Closing the multi-scale regime for $M \ge 2$ with $K$-eigenvalues will complete full real topological border-rank universality via Part 2 (Theorem 5.3).

---

## References

- J. Bochnak, M. Coste, and M.-F. Roy, *Real Algebraic Geometry*, Springer (1998).
- P. Comon and B. Mourrain, *Decomposition of quantics in sums of powers of linear forms*, Signal Processing 53 (1996), 93–107.
- V. de Silva and L.-H. Lim, *Tensor rank and the ill-posedness of the best low-rank approximation problem*, SIAM J. Matrix Anal. Appl. 30 (2008), 1084–1127.
- J. Ja'Ja', *Optimal evaluation of pairs of bilinear forms*, SIAM J. Comput. 8 (1979), 443–462.
- J. M. Landsberg and Z. Teitler, *On the ranks and border ranks of symmetric tensors*, Found. Comput. Math. 10 (2010), 339–366.
- A. Macintyre, *On definable subsets of $p$-adic fields*, J. Symbolic Logic 41 (1976), 605–610.
- A. Tarski, *A Decision Method for Elementary Algebra and Geometry* (1951).
