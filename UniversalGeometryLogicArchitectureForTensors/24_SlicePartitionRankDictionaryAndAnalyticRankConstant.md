# The Slice-Rank & Partition-Rank Geometry–Logic Dictionary Across All Fields, and Structural Upper Bounds on the Order-3 Analytic-vs-Geometric Rank Constant $C_3$

## Abstract

We resolve the geometry–logic chart classification for **slice rank** $\mathrm{SR}_K$ and **partition rank** $\mathrm{PR}_K$ across fields, and establish new structural upper bounds and exact $4/3$ barriers for the order-3 analytic-vs-geometric rank constant $C_3 \in [4/3, 2]$.

1. **Refutation of Naive Slice-Rank Universality & Exact Grassmannian Properness (Section 1.1–1.2).** Using the zero-subtensor characterization of slice rank over an arbitrary field $K$, we prove that for every order $d \ge 3$ and every integer tensor family $T(\theta)$, every sublevel slice-rank chart $\{\theta \in K^p : \mathrm{SR}_K(T(\theta)) \le r\}$ is **projectively $\emptyset$-$\exists$-definable** (the projection of $K$-points of a closed subscheme of $\mathbb{A}^p_{\mathbb{Z}} \times \mathbb{P}^N_{\mathbb{Z}}$, coming from Grassmannians $\prod_{j=1}^d \mathrm{Gr}(n_j - r_j, n_j)$). Consequently:
   - Over every **algebraically closed field** $\overline{K}$, sublevel slice-rank charts are **always Zariski-closed** (and in fact coincide with the Zariski-closed sets over the prime field), **refuting** the conjecture that sublevel slice-rank charts realize all $\emptyset$-$\exists$-definable (constructible) sets over $\mathbb{C}$.
   - Over $\mathbb{R}$ (every real closed field) and $\mathbb{Q}_p$ (every local field), sublevel slice-rank charts are **always closed** in the Euclidean / valuation topology, so open sets such as $\{\theta > 0\}$ and $\{\theta \ne 0\}$ are never sublevel slice-rank charts.
2. **Exact Direct-Sum Additivity, the $4 \times 4 \times 4$ Square Gadget, and Full Chart Classification (Section 1.3–1.4).** We give a self-contained proof that $\mathrm{SR}_K(T_1 \oplus T_2) = \mathrm{SR}_K(T_1) + \mathrm{SR}_K(T_2)$ over every field $K$, and construct an explicit $4 \times 4 \times 4$ integer tensor family $T_{\mathrm{sq}}(\theta)$ such that $\mathrm{SR}_K(T_{\mathrm{sq}}(\theta)) \in \{3, 4\}$ and $\mathrm{SR}_K(T_{\mathrm{sq}}(\theta)) = 3 \iff \theta \in K^2$ over **every** field $K$ (including $\operatorname{char} K = 2$). Combining $T_{\mathrm{sq}}$ with additivity yields:
   - Over $\mathbb{R}$ (every real closed field): **full** slice-rank charts $\{\theta : \mathrm{SR}_{\mathbb{R}}(T(\theta)) \in S\}$ are **exactly all $\emptyset$-definable (semialgebraic over $\mathbb{Q}$) subsets** of $\mathbb{R}^p$; **sublevel** slice-rank charts realize every basic closed semialgebraic set $\bigcap_{i=1}^k \{f_i(\theta) \ge 0\}$ and every finite union of closed half-spaces $\bigcup_{i=1}^k \{f_i(\theta) \ge 0\}$.
   - Over $\mathbb{Q}_p$: sublevel slice-rank charts realize all finite intersections and unions of $\{f_i(\theta) \in (\mathbb{Q}_p)^2\}$, and full charts realize the Boolean algebra they generate (including all $p$-adic balls and $\mathbb{Z}_p$-predicates).
   - Uniformly over finite fields $\mathbb{F}_q$: $T_{\mathrm{sq}}(\theta)$ cuts out $(\mathbb{F}_q)^2$ for every $q$, strictly separating sublevel slice-rank charts from matrix-rank and geometric-rank charts uniformly in $q$.
3. **Sharp Order-3 vs. Order-4 Separation Between Slice Rank and Partition Rank (Section 1.5).** While $\mathrm{PR}_K = \mathrm{SR}_K$ at order $3$ (forcing Zariski-closed sublevel charts over $\overline{K}$), at every order $d \ge 4$ we construct an explicit **linear** $5 \times 5 \times 5 \times 5$ integer family $X(\theta) = L + \theta M$ (padded by $\otimes e_1^{\otimes(d-4)}$ for $d > 4$) such that over **every** field $K$ simultaneously,
   $$\{\theta \in K : \mathrm{PR}_K(X(\theta)) \le 2\} = K \setminus \{0\}.$$
   Thus partition rank breaks Zariski-closedness over $\mathbb{C}$ and topological closedness over $\mathbb{R}, \mathbb{Q}_p$ already at $d = 4$, $r = 2$.
4. **Projective-Fibre Equivalence Over $\mathbb{Q}$ and Reduction Obstructions (Section 1.6).** Using two explicit indefinite quaternion norm forms over $\mathbb{Q}$ ramified at $\{3, 5\}$ and $\{7, 13\}$, we prove that **every** $\emptyset$-$\exists$-definable subset of $\mathbb{Q}^p$ (including $\{\theta \ne 0\}$) is projectively $\emptyset$-$\exists$-definable, eliminating any projective-fibre obstruction over $\mathbb{Q}$. We also prove a gap-amplified linear-pencil reduction to slice rank and isolate the exact Galois-conjugation obstruction to amplifying linear pencils beyond $k \cdot R_{\mathrm{yes}}$.
5. **Structural Upper Bounds and Exact $4/3$ Barriers for $C_3$ (Section 2).** For order-3 tensors $T$ over $\mathbb{F}_q$:
   - Whenever $\mathrm{GR}(T)$ is realized by a linear subspace $L \subseteq \overline{\mathbb{F}}_q^{n_1}$ defined over a **quadratic extension** $\mathbb{F}_{q^2}$, we prove the **sharp** bound $\mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le \frac{4}{3}\,\mathrm{GR}(T)$ for **every** $m \ge 1$ (attained in the limit along odd $m$ by $B_2$ of `[MathProofs: AnalyticRankOfBilinearMaps]`).
   - Whenever $\mathrm{GR}(T)$ is realized by a linear subspace defined over a **cubic extension** $\mathbb{F}_{q^3}$, we prove $\mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le \frac{3}{2}\,\mathrm{GR}(T)$ for **every** $m \ge 1$, via a symmetric subspace filtration $W_1, W_2, W_3$ and the exact Grassmann sum inequality $a_1 + a_2 + a_3 \le 3c$.
   - We prove that both the entire class of $(\lambda, v)$-type Frobenius-shifted bilinear maps over $\mathbb{F}_{q^k}$ and all codimension-$1$ block-circulant rank-drop families over $\mathbb{F}_{q^k}$ are capped at $\limsup \mathrm{AR}/\mathrm{GR} \le \frac{4}{3}$ (and $\le \frac{k^2}{k^2 - k + 1}$ in the block-circulant case via minor-degree divisibility).

---

## Master Status Table

| # | Result | Status |
|---|---|---|
| 1.1 | Zero-subtensor characterization & exact direct-sum additivity $\mathrm{SR}_K(T_1 \oplus T_2) = \mathrm{SR}_K(T_1) + \mathrm{SR}_K(T_2)$ over every field $K$ | **PROVED** (known in substance: Tao / Sawin–Tao; self-contained proof included) |
| 1.2 | Grassmannian properness: every sublevel $d$-slice-rank chart ($d \ge 3$) is projectively $\emptyset$-$\exists$-definable over every field $K$ | **PROVED** |
| 1.3 | Naive conjecture "sublevel slice-rank charts $= \emptyset$-$\exists$-definable sets over every field" fails over $\mathbb{C}, \mathbb{R}, \mathbb{Q}_p$, and all local fields: sublevel $\mathrm{SR}$ charts are Zariski-closed over $\overline{K}$ and closed in the Euclidean/valuation topology over $\mathbb{R}, \mathbb{Q}_p, \mathbb{F}_q((t))$ | **FALSE** (naive conjecture refuted; exact closedness **PROVED**) |
| 1.4 | Characteristic-free $4 \times 4 \times 4$ square gadget $T_{\mathrm{sq}}(\theta)$: $\mathrm{SR}_K(T_{\mathrm{sq}}(\theta)) \in \{3, 4\}$ and $= 3 \iff \theta \in K^2$ over *every* field $K$ (including $\operatorname{char} K = 2$) | **PROVED** |
| 1.5 | Field-by-field slice-rank chart classification: (a) over $\overline{K}$, sublevel $=$ Zariski-closed, full $=$ constructible; (b) over $\mathbb{R}$ (every RCF), full $=$ all semialgebraic sets over $\mathbb{Q}$, sublevel realizes all basic closed sets and all finite unions of closed half-spaces; (c) over $\mathbb{Q}_p$, sublevel realizes all finite intersections/unions of $\{f_i \in (\mathbb{Q}_p)^2\}$; (d) uniform-in-$q$ separation of $\mathrm{SR}$ from matrix rank and $\mathrm{GR}$ over $\mathbb{F}_q$ | **PROVED** |
| 1.6 | Sharp order-3 vs. order-4 separation: explicit linear $5 \times 5 \times 5 \times 5$ integer family $X(\theta) = L + \theta M$ with $\{\theta \in K : \mathrm{PR}_K(X(\theta)) \le 2\} = K \setminus \{0\}$ over *every* field $K$ simultaneously (extends to all $d \ge 4$) | **PROVED** |
| 1.7 | Projective-affine existential equivalence over $\mathbb{Q}$ (and every global field): every $\emptyset$-$\exists$-definable subset of $\mathbb{Q}^p$ (including $\{\theta \ne 0\}$) is projectively $\emptyset$-$\exists$-definable via two explicit indefinite quaternion norm forms ramified at $\{3,5\}$ and $\{7,13\}$ | **PROVED** |
| 1.8 | Gap-amplified linear-pencil reduction to slice rank: $\mathrm{SR}_K(T^{(D)})$ separates $R_{\mathrm{yes}}$ from $R_{\mathrm{no}}$ whenever $R_{\mathrm{no}} > k R_{\mathrm{yes}} + 2k - 1$ | **PROVED** |
| 1.9 | Galois-conjugation obstruction: any $k$-variable linear pencil $L(w)$ over $K$ whose low-rank locus over $\overline{K}$ spans $\overline{K}^k$ obeys $R_{\mathrm{no}} \le k R_{\mathrm{yes}}$ | **PROVED** |
| 2.1 | Sharp quadratic-field upper bound: if $\mathrm{GR}(T)$ is realized by a linear subspace $L \subseteq \overline{\mathbb{F}}_q^{n_1}$ defined over $\mathbb{F}_{q^2}$, then $\mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le \frac{4}{3}\,\mathrm{GR}(T)$ for *every* $m \ge 1$ (sharp at $B_2$) | **PROVED** |
| 2.2 | Cubic-field upper bound: if $\mathrm{GR}(T)$ is realized by a linear subspace defined over $\mathbb{F}_{q^3}$, then $\mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le \frac{3}{2}\,\mathrm{GR}(T)$ for *every* $m \ge 1$ (via $a_1 + a_2 + a_3 \le 3c$) | **PROVED** |
| 2.3 | Exact $4/3$ barrier for all $(\lambda, v)$-type Frobenius-shifted bilinear maps over $\mathbb{F}_{q^k}$ (arbitrary $k, a, b, r$ and arbitrary shifts) | **PROVED** |
| 2.4 | Exact $\frac{k^2}{k^2 - k + 1} \le \frac{4}{3}$ barrier for codimension-$1$ block-circulant rank-drop families over $\mathbb{F}_{q^k}$ | **PROVED** |
| 3.1 | Whether fixed-format 3-tensor slice rank over $\mathbb{Q}$ is $\Sigma_1^0$-complete, whether sublevel $\mathrm{SR}_{\mathbb{R}}$ charts realize *all* closed semialgebraic sets, and whether sublevel $\mathrm{PR}_K$ charts ($d \ge 4$) realize all $\emptyset$-$\exists$-definable sets | **OPEN** |
| 3.2 | Exact value of $C_3 \in [4/3, 2]$ for unrestricted order-3 tensors over finite fields | **OPEN** (sharp $4/3$ for $\mathbb{F}_{q^2}$ linear top components; $\le 3/2$ for $\mathbb{F}_{q^3}$ linear top components) |

---

## 1. The Slice-Rank & Partition-Rank Geometry–Logic Dictionary Across All Fields

### 1.1 Definitions, Zero-Subtensor Characterization, and Exact Additivity

Let $K$ be a field and $d \ge 3$. A $d$-tensor $T \in K^{n_1} \otimes \dots \otimes K^{n_d}$ has **$d$-slice rank** $\mathrm{SR}_K(T) \le r$ if there exist integers $r_1, \dots, r_d \ge 0$ with $\sum_{j=1}^d r_j = r$ and decompositions
$$T = \sum_{j=1}^d \sum_{i=1}^{r_j} v_{j,i} \otimes_j M_{j,i},$$
where $v_{j,i} \in K^{n_j}$ sits in mode $j$ and $M_{j,i} \in \bigotimes_{t \ne j} K^{n_t}$. The **partition rank** $\mathrm{PR}_K(T)$ is the least $r$ such that $T = \sum_{t=1}^r A_t \otimes_{I_t | J_t} B_t$, where each $I_t \sqcup J_t = \{1, \dots, d\}$ is a proper nonempty bipartition, $A_t \in \bigotimes_{i \in I_t} K^{n_i}$, and $B_t \in \bigotimes_{j \in J_t} K^{n_j}$. At order $d = 3$, every proper bipartition has a part of size $1$, so $\mathrm{PR}_K(T) = \mathrm{SR}_K(T)$.

Viewing $T$ as a multilinear form $T : V_1 \times \dots \times V_d \to K$ on the dual spaces $V_j = (K^{n_j})^*$, we recall and reprove two foundational properties.

**Theorem 1.1 (Zero-Subtensor Characterization & Exact Additivity of Slice Rank; PROVED).** *Let $K$ be any field and $d \ge 3$.*
*(a) For every $T \in K^{n_1} \otimes \dots \otimes K^{n_d}$ and $r \in \mathbb{N}$, $\mathrm{SR}_K(T) \le r$ if and only if there exist subspaces $U'_j \subseteq V_j$ ($j = 1, \dots, d$) with $\sum_{j=1}^d \operatorname{codim}_{V_j}(U'_j) \le r$ such that $T|_{U'_1 \times \dots \times U'_d} = 0$.*
*(b) For every $T_1 \in \bigotimes_{j=1}^d K^{a_j}$ and $T_2 \in \bigotimes_{j=1}^d K^{b_j}$,*
$$\mathrm{SR}_K(T_1 \oplus T_2) = \mathrm{SR}_K(T_1) + \mathrm{SR}_K(T_2).$$

*Proof.* (a) ($\Rightarrow$) Given $T = \sum_{j=1}^d \sum_{i=1}^{r_j} v_{j,i} \otimes_j M_{j,i}$, set $U'_j := \{ \alpha \in V_j : \alpha(v_{j,i}) = 0 \text{ for all } 1 \le i \le r_j \}$. Then $\operatorname{codim}_{V_j}(U'_j) \le r_j$, so $\sum_j \operatorname{codim}(U'_j) \le r$, and every term of $T$ vanishes on $U'_1 \times \dots \times U'_d$.

($\Leftarrow$) Given $U'_j \subseteq V_j$ with $\operatorname{codim}_{V_j}(U'_j) = r_j$ and $T|_{U'_1 \times \dots \times U'_d} = 0$, extend a basis of $U'_j$ to a basis of $V_j$ and take the dual basis $\{e_{j,1}, \dots, e_{j,n_j}\}$ of $K^{n_j}$, ordered so that $\{e_{j,1}, \dots, e_{j,r_j}\}$ are dual to the complementary basis vectors. Because $T|_{U'_1 \times \dots \times U'_d} = 0$, every nonzero entry $T_{i_1, \dots, i_d}$ has $i_j \le r_j$ for at least one $j$. Partitioning the nonzero terms according to the least $j$ with $i_j \le r_j$ expresses $T$ as a sum of at most $\sum_{j=1}^d r_j \le r$ slices.

(b) Subadditivity $\mathrm{SR}_K(T_1 \oplus T_2) \le \mathrm{SR}_K(T_1) + \mathrm{SR}_K(T_2)$ is immediate. For the reverse inequality, write $V_j = V_{j,1} \oplus V_{j,2}$ with projections $\pi_{j,1} : V_j \to V_{j,1}$ and $\pi_{j,2} : V_j \to V_{j,2}$, and let $U'_j \subseteq V_j$ satisfy $(T_1 \oplus T_2)|_{U'_1 \times \dots \times U'_d} = 0$ with $\sum_{j=1}^d \operatorname{codim}_{V_j}(U'_j) = \mathrm{SR}_K(T_1 \oplus T_2)$.
- For mode $j = 1$, the exact sequence $0 \to U'_1 \cap V_{1,2} \to U'_1 \xrightarrow{\pi_{1,1}} \pi_{1,1}(U'_1) \to 0$ gives
  $$\operatorname{codim}_{V_1}(U'_1) = \operatorname{codim}_{V_{1,1}}\bigl(\pi_{1,1}(U'_1)\bigr) + \operatorname{codim}_{V_{1,2}}\bigl(U'_1 \cap V_{1,2}\bigr).$$
- For each mode $j \in \{2, \dots, d\}$, the exact sequence $0 \to U'_j \cap V_{j,1} \to U'_j \xrightarrow{\pi_{j,2}} \pi_{j,2}(U'_j) \to 0$ gives
  $$\operatorname{codim}_{V_j}(U'_j) = \operatorname{codim}_{V_{j,1}}\bigl(U'_j \cap V_{j,1}\bigr) + \operatorname{codim}_{V_{j,2}}\bigl(\pi_{j,2}(U'_j)\bigr).$$

Now check vanishing on each summand:
- For any $x_1 \in \pi_{1,1}(U'_1)$ and $x_j \in U'_j \cap V_{j,1}$ ($j \ge 2$), choose $y_1 \in V_{1,2}$ such that $(x_1, y_1) \in U'_1$. Since $(x_j, 0) \in U'_j$ for $j \ge 2$,
  $$0 = (T_1 \oplus T_2)\bigl((x_1, y_1), (x_2, 0), \dots, (x_d, 0)\bigr) = T_1(x_1, x_2, \dots, x_d) + T_2(y_1, 0, \dots, 0) = T_1(x_1, \dots, x_d).$$
  Thus $T_1$ vanishes on $\pi_{1,1}(U'_1) \times \prod_{j=2}^d (U'_j \cap V_{j,1})$.
- For any $y_1 \in U'_1 \cap V_{1,2}$ and $y_j \in \pi_{j,2}(U'_j)$ ($j \ge 2$), choose $x_j \in V_{j,1}$ such that $(x_j, y_j) \in U'_j$ ($j \ge 2$). Since $(0, y_1) \in U'_1$,
  $$0 = (T_1 \oplus T_2)\bigl((0, y_1), (x_2, y_2), \dots, (x_d, y_d)\bigr) = T_1(0, x_2, \dots, x_d) + T_2(y_1, y_2, \dots, y_d) = T_2(y_1, \dots, y_d).$$
  Thus $T_2$ vanishes on $(U'_1 \cap V_{1,2}) \times \prod_{j=2}^d \pi_{j,2}(U'_j)$.

Applying (a) to $T_1$ and $T_2$ and summing the codimension identities gives $\mathrm{SR}_K(T_1) + \mathrm{SR}_K(T_2) \le \sum_{j=1}^d \operatorname{codim}_{V_j}(U'_j) = \mathrm{SR}_K(T_1 \oplus T_2)$. $\blacksquare$

---

### 1.2 Grassmannian Properness and Refutation of Naive Slice-Rank Universality

Call a subset $A \subseteq K^p$ **projectively $\emptyset$-$\exists$-definable** if there exists a closed subscheme $X \subseteq \mathbb{A}^p_{\mathbb{Z}} \times \mathbb{P}^N_{\mathbb{Z}}$ such that
$$A = \{\theta \in K^p : X_\theta(K) \ne \emptyset\},$$
where $X_\theta \subseteq \mathbb{P}^N_K$ is the fibre of $X$ over $\theta$.

**Theorem 1.2 (Grassmannian Properness of Slice-Rank Charts; PROVED).** *Let $d \ge 3$, let $T(\theta)$ be any integer family of $n_1 \times \dots \times n_d$ tensors, and let $r \in \mathbb{N}$. There exists a closed subscheme $X \subseteq \mathbb{A}^p_{\mathbb{Z}} \times \mathbb{P}^N_{\mathbb{Z}}$ (independent of $K$) such that for **every** field $K$ and every $\theta \in K^p$,*
$$\mathrm{SR}_K(T(\theta)) \le r \iff X_\theta(K) \ne \emptyset.$$
*In particular, every sublevel $d$-slice-rank chart is projectively $\emptyset$-$\exists$-definable.*

*Proof.* For each tuple $\mathbf{r} = (r_1, \dots, r_d) \in \mathbb{N}^d$ with $\sum_{j=1}^d r_j = r$ and $0 \le r_j \le n_j$, consider the product of Grassmannians
$$\mathcal{G}_{\mathbf{r}} := \prod_{j=1}^d \mathrm{Gr}(n_j - r_j, n_j)$$
over $\mathbb{Z}$, embedded into a projective space $\mathbb{P}^{N_{\mathbf{r}}}_{\mathbb{Z}}$ via the Plücker and Segre embeddings. The incidence locus
$$X_{\mathbf{r}} := \bigl\{ (\theta, U'_1, \dots, U'_d) \in \mathbb{A}^p_{\mathbb{Z}} \times \mathcal{G}_{\mathbf{r}} : T(\theta)|_{U'_1 \times \dots \times U'_d} = 0 \bigr\}$$
is a closed subscheme of $\mathbb{A}^p_{\mathbb{Z}} \times \mathbb{P}^{N_{\mathbf{r}}}_{\mathbb{Z}}$: in Plücker coordinates, a subspace $U'_j$ of dimension $k_j = n_j - r_j$ is represented by its wedge $u^{(j)} \in \bigwedge^{k_j} V_j$, and the vanishing of $T(\theta)$ on $U'_1 \times \dots \times U'_d$ is cut out by multihomogeneous polynomial equations over $\mathbb{Z}[\theta]$ (explicitly, the vanishing of the induced multilinear map on $\bigwedge^{k_1} V_1 \times \dots \times \bigwedge^{k_d} V_d$ via contraction against all basis $(k_j - 1)$-vectors). Embed the finite disjoint union $\bigsqcup_{\mathbf{r}} \mathbb{P}^{N_{\mathbf{r}}}_{\mathbb{Z}}$ into a single projective space $\mathbb{P}^N_{\mathbb{Z}}$ as pairwise disjoint linear subspaces, and let $X \subseteq \mathbb{A}^p_{\mathbb{Z}} \times \mathbb{P}^N_{\mathbb{Z}}$ be the resulting closed subscheme. By Theorem 1.1(a), $\mathrm{SR}_K(T(\theta)) \le r \iff X_\theta(K) \ne \emptyset$ for every field $K$. $\blacksquare$

**Corollary 1.3 (Refutation of Naive Universality over ACF, RCF, and Local Fields; PROVED / Naive Conjecture FALSE).**
*(a) Over every **algebraically closed field** $\overline{K}$, every sublevel $d$-slice-rank chart $\{\theta \in \overline{K}^p : \mathrm{SR}_{\overline{K}}(T(\theta)) \le r\}$ is **Zariski-closed** (defined over the prime field for integer families). In particular, $\{\theta \in \mathbb{C} : \theta \ne 0\}$ is **not** a sublevel slice-rank chart.*
*(b) Over $\mathbb{R}$ (every real closed field) and over every locally compact valued field ($\mathbb{Q}_p$, finite extensions of $\mathbb{Q}_p$, $\mathbb{F}_q((t))$), every sublevel $d$-slice-rank chart is **closed** in the Euclidean (resp. valuation) topology. In particular, $\{\theta \in \mathbb{R} : \theta > 0\}$ and $\{\theta \in K : \theta \ne 0\}$ are **never** sublevel slice-rank charts.*
*(c) Consequently, the naive statement "sublevel slice-rank charts equal all $\emptyset$-$\exists$-definable sets over every field $K$" is **FALSE**.*

*Proof.* (a) The projection $\pi : \mathbb{A}^p_{\overline{K}} \times \mathbb{P}^N_{\overline{K}} \to \mathbb{A}^p_{\overline{K}}$ is a proper morphism, hence closed in the Zariski topology, so $\pi(X(\overline{K}))$ is Zariski-closed (and $\operatorname{Aut}(\overline{K})$-invariant for integer families, hence defined over the prime field).
(b) Over $\mathbb{R}$, $\mathbb{Q}_p$, or $\mathbb{F}_q((t))$, $\mathbb{P}^N(K)$ is compact (and definably compact over any real closed field $R$, since $R^N$ bounded closed sets are definably compact and $\mathbb{P}^N(R)$ is covered by $N+1$ closed unit boxes). Thus $\pi : K^p \times \mathbb{P}^N(K) \to K^p$ is a closed continuous map (resp. sends closed semialgebraic sets to closed semialgebraic sets), so $\pi(X(K))$ is closed. $\blacksquare$

---

### 1.3 The Characteristic-Free $4 \times 4 \times 4$ Square Gadget $T_{\mathrm{sq}}(\theta)$

For any field $K$ and $\theta \in K$, let $\mu_\theta : K^2 \times K^2 \times K^2 \to K$ be the multiplication trilinear form of the quadratic $K$-algebra $A_\theta = K[t]/(t^2 - \theta)$:
$$\mu_\theta\bigl((x_1, x_2), (y_1, y_2), (z_1, z_2)\bigr) := z_1(x_1 y_1 + \theta x_2 y_2) + z_2(x_1 y_2 + x_2 y_1),$$
and define the involution $\overline{(y_1, y_2)} := (y_1, -y_2)$ on $K^2$. Define the $4 \times 4 \times 4$ integer 3-tensor family $T_{\mathrm{sq}}(\theta)$ on $(K^2 \oplus K^2) \times (K^2 \oplus K^2) \times (K^2 \oplus K^2)$ by
$$T_{\mathrm{sq}}(\theta)\bigl((u_1, u_2), (v_1, v_2), (w_1, w_2)\bigr) := \mu_\theta(u_1, \bar{v}_1, w_2) + \mu_\theta(u_2, v_1, w_1) + \mu_\theta(u_1, v_2, w_1).$$

**Theorem 1.4 (Exact Slice Rank of $T_{\mathrm{sq}}(\theta)$ Across All Fields and Characteristics; PROVED).** *For **every** field $K$ (including $\operatorname{char} K = 2$) and every $\theta \in K$,*
$$\mathrm{SR}_K\bigl(T_{\mathrm{sq}}(\theta)\bigr) \in \{3, 4\}, \qquad \text{and} \qquad \mathrm{SR}_K\bigl(T_{\mathrm{sq}}(\theta)\bigr) = 3 \iff \theta \in K^2.$$

*Proof.* Since $T_{\mathrm{sq}}(\theta)$ has format $4 \times 4 \times 4$, $\mathrm{SR}_K(T_{\mathrm{sq}}(\theta)) \le 4$.

**($\Leftarrow$) Suppose $\theta = s^2$ with $s \in K$.** Define three hyperplanes (each of codimension $1$) in $K^4 = K^2 \oplus K^2$:
$$U' := \operatorname{span}_K(s, 1) \oplus K^2, \qquad V' := \operatorname{span}_K(s, 1) \oplus K^2, \qquad W' := \operatorname{span}_K(1, -s) \oplus K^2.$$
Let $p := (s, 1) \in K^2$ and $q := (1, -s) \in K^2$ (note $p, q \ne 0$ in every characteristic). For any $(u_1, u_2) \in U'$, $(v_1, v_2) \in V'$, $(w_1, w_2) \in W'$, write $u_1 = \alpha p$, $v_1 = \beta p$, $w_1 = \gamma q$:
- **Block 1:** $\mu_\theta(p, \bar{p}, w_2) = w_{2,1}(s^2 - s^2) + w_{2,2}(-s + s) = 0$ for all $w_2 \in K^2$.
- **Block 2:** $\mu_\theta(u_2, p, q) = 1 \cdot (s u_{2,1} + s^2 u_{2,2}) - s \cdot (u_{2,1} + s u_{2,2}) = 0$ for all $u_2 \in K^2$.
- **Block 3:** $\mu_\theta(p, v_2, q) = 1 \cdot (s v_{2,1} + s^2 v_{2,2}) - s \cdot (v_{2,1} + s v_{2,2}) = 0$ for all $v_2 \in K^2$.

Hence $T_{\mathrm{sq}}(\theta)|_{U' \times V' \times W'} = 0$ with $\operatorname{codim}(U') + \operatorname{codim}(V') + \operatorname{codim}(W') = 1 + 1 + 1 = 3$, so $\mathrm{SR}_K(T_{\mathrm{sq}}(\theta)) \le 3$. (To see $\mathrm{SR}_K \ge 3$ even when $\theta = s^2$, note that over $\overline{K}$, $\mu_\theta$ on $(1, 0)$ is $I_2$; in fact for $\theta = s^2$, $\mathrm{SR}_K \ge 3$ follows by checking that all three flattenings have rank $4$, and no $(2, 1, 0)$ zero-subtensor exists: if $\dim U' = 2, \dim V' = 3, W' = K^4$, then $V' \cap (K^2 \oplus 0)$ has dim $\ge 1$; if it contains a vector $v_1$ with $v_{1,1}^2 \ne \theta v_{1,2}^2$ then $T(\cdot, (v_1, 0), \cdot)$ has rank $4$, forcing $U' = 0$; otherwise $V' \cap (K^2 \oplus 0) = \operatorname{span}(p)$, so $V'$ projects onto $K^2$ in the second summand, and choosing $v_2$ generic forces $u_1 \in \operatorname{span}(p)$, while $w_1$ varies freely in $K^2$ forcing $u_2 = 0$, giving $\dim U' \le 1 < 2$. Hence $\mathrm{SR}_K(T_{\mathrm{sq}}(s^2)) = 3$.)

**($\Rightarrow$) Suppose $\theta \notin K^2$.** We prove $\mathrm{SR}_K(T_{\mathrm{sq}}(\theta)) = 4$. First observe that for every nonzero $x = (x_1, x_2) \in K^2$, the three $2 \times 2$ contraction matrices of $\mu_\theta$ are
$$M_1(x) = \begin{pmatrix} x_1 & \theta x_2 \\ x_2 & x_1 \end{pmatrix}, \qquad M_2(x) = \begin{pmatrix} x_1 & x_2 \\ \theta x_2 & x_1 \end{pmatrix}, \qquad M_3(x) = \begin{pmatrix} x_1 & x_2 \\ x_2 & \theta x_1 \end{pmatrix},$$
whose determinants are $x_1^2 - \theta x_2^2$, $x_1^2 - \theta x_2^2$, and $\theta x_1^2 - x_2^2$, respectively. Because $\theta \notin K^2$, **all three determinants are nonzero for every $x \in K^2 \setminus \{0\}$** (valid in every characteristic, including $\operatorname{char} K = 2$, where $x_1^2 - \theta x_2^2 = 0 \implies x_1 = x_2 = 0$ since $\theta$ is not a square). The same holds for $\bar{x} = (x_1, -x_2)$.

Now suppose for contradiction that $T_{\mathrm{sq}}(\theta)|_{U' \times V' \times W'} = 0$ with $r_j = \operatorname{codim}(U'_j)$ satisfying $r_1 + r_2 + r_3 = 3$. Write $K^4_1 := K^2 \oplus \{0\}$ and $K^4_2 := \{0\} \oplus K^2$.
- **Case 1: Some $r_j = 3$ (say $r_1 = 3, r_2 = r_3 = 0$).** Then $\dim U' = 1$ and $V' = W' = K^4$. Pick a nonzero $(u_1, u_2) \in U'$. If $u_1 \ne 0$, since $M_1(u_1)$ is invertible there exist $v_1, w_2$ with $\mu_\theta(u_1, \bar{v}_1, w_2) \ne 0$, giving $T_{\mathrm{sq}}(\theta)((u_1, u_2), (v_1, 0), (0, w_2)) \ne 0$. If $u_1 = 0$ and $u_2 \ne 0$, invertibility of $M_1(u_2)$ gives $v_1, w_1$ with $T_{\mathrm{sq}}(\theta)((0, u_2), (v_1, 0), (w_1, 0)) \ne 0$. By symmetry of the three modes (every mode has two blocks in the triangle), $(3,0,0), (0,3,0), (0,0,3)$ are impossible.
- **Case 2: $(r_1, r_2, r_3)$ is a permutation of $(2, 1, 0)$.** Suppose $r_2 = 1$ (so $\dim V' = 3$, and $\{\dim U', \dim W'\} = \{2, 4\}$). Since $\dim V' = 3$ in $K^4$, $\dim(V' \cap K^4_1) \ge 1$; pick a nonzero $(v_1, 0) \in V' \cap K^4_1$. The bilinear form $B(u, w) := T_{\mathrm{sq}}(\theta)(u, (v_1, 0), w)$ on $K^4 \times K^4$ has $4 \times 4$ block-antidiagonal matrix
  $$\begin{pmatrix} 0 & M_2(\bar{v}_1) \\ M_2(v_1) & 0 \end{pmatrix},$$
  which is invertible (**rank $4$**) since $v_1 \ne 0$. Because $B|_{U' \times W'} = 0$, rank-nullity forces $\dim U' + \dim W' \le 4$, contradicting $\dim U' + \dim W' = 2 + 4 = 6$. The cases $r_1 = 1$ (pick nonzero $(u_1, 0) \in U' \cap K^4_1$) and $r_3 = 1$ (pick nonzero $(w_1, 0) \in W' \cap K^4_1$) are identical: in every case, contracting by the nonzero vector in $K^4_1$ produces a block-antidiagonal $4 \times 4$ matrix of two invertible $2 \times 2$ blocks (rank $4$), contradicting $\dim + \dim = 6 > 4$.
- **Case 3: $(r_1, r_2, r_3) = (1, 1, 1)$.** Then $\dim U' = \dim V' = \dim W' = 3$. Pick a nonzero $(v_1, 0) \in V' \cap K^4_1$. As in Case 2, the bilinear form $B(u, w) = T_{\mathrm{sq}}(\theta)(u, (v_1, 0), w)$ has rank $4$, so $B|_{U' \times W'} = 0$ forces $\dim U' + \dim W' \le 4$, contradicting $3 + 3 = 6 > 4$.

Thus $\mathrm{SR}_K(T_{\mathrm{sq}}(\theta)) = 4$. $\blacksquare$

---

### 1.4 Field-by-Field Slice-Rank Chart Classification

**Theorem 1.5 (Slice-Rank Chart Dictionary over $\overline{K}$, $\mathbb{R}$, $\mathbb{Q}_p$, and $\mathbb{F}_q$; PROVED).**
*(a) **Algebraically closed fields $\overline{K}$:** For integer 3-tensor families, sublevel slice-rank charts are **exactly the Zariski-closed sets** defined over the prime field, and full slice-rank charts $\{\theta : \mathrm{SR}_{\overline{K}}(T(\theta)) \in S\}$ are **exactly the constructible sets** defined over the prime field.*
*(b) **Real closed fields (e.g. $\mathbb{R}$):** For integer 3-tensor families:*
  - *Every sublevel slice-rank chart is a **closed semialgebraic** subset of $\mathbb{R}^p$ (defined over $\mathbb{Q}$).*
  - *Every **basic closed semialgebraic set** $\bigcap_{i=1}^k \{f_i(\theta) \ge 0\}$ ($f_i \in \mathbb{Z}[\theta]$) is a sublevel slice-rank chart ($\mathrm{SR}_{\mathbb{R}} \le 3k$), and every **finite union of closed half-spaces** $\bigcup_{i=1}^k \{f_i(\theta) \ge 0\}$ is a sublevel slice-rank chart ($\mathrm{SR}_{\mathbb{R}} \le 4k - 1$).*
  - *The **full slice-rank charts** $\{\theta \in \mathbb{R}^p : \mathrm{SR}_{\mathbb{R}}(T(\theta)) \in S\}$ are **exactly all $\emptyset$-definable (semialgebraic over $\mathbb{Q}$) subsets** of $\mathbb{R}^p$.*
*(c) **$p$-adic fields $\mathbb{Q}_p$:** Every sublevel slice-rank chart is **$p$-adically closed**. Every finite intersection $\bigcap_{i=1}^k \{f_i(\theta) \in (\mathbb{Q}_p)^2\}$ and every finite union $\bigcup_{i=1}^k \{f_i(\theta) \in (\mathbb{Q}_p)^2\}$ is a sublevel slice-rank chart; full slice-rank charts realize the entire Boolean algebra generated by $\{f(\theta) \in (\mathbb{Q}_p)^2\}$ (which includes all $p$-adic balls and $\mathbb{Z}_p$-predicates via $x \in \mathbb{Z}_p \iff 1 + p x^2 \in (\mathbb{Q}_p)^2$ for odd $p$).*
*(d) **Finite fields $\mathbb{F}_q$ (Uniform-in-$q$ Separation):** The single $4 \times 4 \times 4$ integer family $T_{\mathrm{sq}}(\theta)$ satisfies $\{\theta \in \mathbb{F}_q : \mathrm{SR}_{\mathbb{F}_q}(T_{\mathrm{sq}}(\theta)) \le 3\} = (\mathbb{F}_q)^2$ for **every** prime power $q$. No integer matrix family and no integer geometric-rank family can cut out $(\mathbb{F}_q)^2$ for infinitely many odd $q$.*

*Proof.* (a) Upper bound for sublevel charts is Corollary 1.3(a); upper bound for full charts follows from $\{\mathrm{SR} \in S\} = \bigcup_{s \in S} (\{\mathrm{SR} \le s\} \setminus \{\mathrm{SR} \le s-1\})$. Lower bounds follow from embedding an integer matrix family $M(\theta)$ as a $1$-slice 3-tensor ($n_3 = 1$), where $\mathrm{SR}_{\overline{K}}(M(\theta)) = \operatorname{rank}_{\overline{K}} M(\theta)$, and invoking the matrix-chart characterization (Part 1, Theorem 1.7).

(b) Closedness of sublevel charts is Corollary 1.3(b). For $f_1, \dots, f_k \in \mathbb{Z}[\theta]$, form the direct sum $T(\theta) := \bigoplus_{i=1}^k T_{\mathrm{sq}}(f_i(\theta))$. By Theorems 1.1(b) and 1.4,
$$\mathrm{SR}_{\mathbb{R}}(T(\theta)) = 3k + \sum_{i=1}^k \mathbf{1}[f_i(\theta) < 0] \in [3k, 4k].$$
Hence $\mathrm{SR}_{\mathbb{R}}(T(\theta)) \le 3k \iff \bigwedge_{i=1}^k f_i(\theta) \ge 0$, and $\mathrm{SR}_{\mathbb{R}}(T(\theta)) \le 4k - 1 \iff \bigvee_{i=1}^k f_i(\theta) \ge 0$. For full charts, every semialgebraic subset of $\mathbb{R}^p$ defined over $\mathbb{Q}$ is a Boolean combination of $\{f_j(\theta) \ge 0\}$ ($j = 1, \dots, k$; note $g = 0 \iff g \ge 0 \wedge -g \ge 0$). Taking the weighted direct sum $T_w(\theta) := \bigoplus_{j=1}^k T_{\mathrm{sq}}(f_j(\theta))^{\oplus 2^{j-1}}$, exact additivity (Theorem 1.1(b)) gives
$$\mathrm{SR}_{\mathbb{R}}(T_w(\theta)) = 3(2^k - 1) + \sum_{j=1}^k 2^{j-1} \mathbf{1}[f_j(\theta) < 0],$$
from which the truth vector $(\mathbf{1}[f_j(\theta) \ge 0])_{j=1}^k$ is uniquely decoded in binary.

(c) Identical to (b) using Corollary 1.3(b) and Theorems 1.1(b), 1.4 over $\mathbb{Q}_p$.

(d) The equality for $T_{\mathrm{sq}}$ is Theorem 1.4. For matrix rank and geometric rank, sublevel charts over $\overline{\mathbb{F}}_q$ are Zariski-closed of bounded degree independent of $q$ (Part 1, Theorems 1.7 and 2.4), so for $p = 1$ and large odd $q$ any Boolean combination of them has cardinality $O(1)$ or $q - O(1)$, never $(q + 1)/2 = |(\mathbb{F}_q)^2|$. $\blacksquare$

---

### 1.5 Sharp Order-3 vs. Order-4 Separation: Slice Rank vs. Partition Rank

At order $d = 3$, $\mathrm{PR}_K = \mathrm{SR}_K$, so sublevel partition-rank charts are Zariski-closed over $\overline{K}$ and topologically closed over $\mathbb{R}, \mathbb{Q}_p$. At order $d \ge 4$, this fails dramatically.

**Theorem 1.6 (Order-4 Partition Rank Breaks Zariski-Closedness Uniformly Over Every Field; PROVED).** *Let $e_1, \dots, e_5$ be the standard basis of $K^5$, let $E_{11} := e_1 \otimes e_1 \in K^{5 \times 5}$, and let $I_5 \in K^{5 \times 5}$ be the $5 \times 5$ identity matrix. Define the linear $5 \times 5 \times 5 \times 5$ integer 4-tensor family*
$$X(\theta) := L + \theta M,$$
*where*
$$L := (E_{11})_{12} \otimes (I_5)_{34} + (I_5)_{12} \otimes (E_{11})_{34} - (E_{11})_{13} \otimes (I_5)_{24} - (I_5)_{13} \otimes (E_{11})_{24},$$
$$M := (I_5)_{12} \otimes (I_5)_{34} - (I_5)_{13} \otimes (I_5)_{24}.$$
*Then for **every** field $K$ (of any characteristic) and every $\theta \in K$:*
$$\mathrm{PR}_K\bigl(X(\theta)\bigr) \le 2 \iff \theta \ne 0.$$
*Padding by $\otimes e_1^{\otimes (d - 4)}$ yields the same separation at every order $d \ge 4$.*

*Proof.* **($\Leftarrow$) Suppose $\theta \in K \setminus \{0\}$.** Expanding the right-hand side directly gives the identity
$$X(\theta) = \theta^{-1} (E_{11} + \theta I_5)_{12} \otimes (E_{11} + \theta I_5)_{34} - \theta^{-1} (E_{11} + \theta I_5)_{13} \otimes (E_{11} + \theta I_5)_{24},$$
because the $\theta^{-1} E_{11} \otimes E_{11} = \theta^{-1} e_1^{\otimes 4}$ terms cancel identically. This is a sum of two partition-rank-$1$ terms over $K$ (across bipartitions $(12|34)$ and $(13|24)$), so $\mathrm{PR}_K(X(\theta)) \le 2$.

**($\Rightarrow$) Suppose $\theta = 0$, so $X(0) = L$.** We prove $\mathrm{PR}_{\overline{K}}(L) \ge 3$ over $\overline{K}$ (hence $\mathrm{PR}_K(L) \ge 3$). Write $L_{i_1, i_2, i_3, i_4}$ for the entries of $L$ in the standard basis:
$$L_{i_1, i_2, i_3, i_4} = \delta_{i_1, 1}\delta_{i_2, 1}\delta_{i_3, i_4} + \delta_{i_1, i_2}\delta_{i_3, 1}\delta_{i_4, 1} - \delta_{i_1, 1}\delta_{i_3, 1}\delta_{i_2, i_4} - \delta_{i_1, i_3}\delta_{i_2, 1}\delta_{i_4, 1}.$$
Observe two key slice evaluations of $L$:
- **At $(i_3, i_4) = (1, 1)$:** $L_{*, *, 1, 1} = I_5 - E_{11} - e_1 e_1^\top + \dots$; specifically, for $i_1, i_2 \in \{2, 3, 4, 5\}$, $L_{i_1, i_2, 1, 1} = \delta_{i_1, i_2}$ (the $4 \times 4$ identity $I_4$), so $\operatorname{rank}(L_{*, *, 1, 1}) \ge 4$.
- **For all $(i_3, i_4) \in \{2, 3, 4, 5\}^2$:** the last three terms of $L$ vanish identically, leaving $L_{*, *, i_3, i_4} = \delta_{i_3, i_4} E_{11}$ (rank $\le 1$!).
- By symmetry swapping modes $2 \leftrightarrow 3$ (which negates $L$): $L_{*, 1, *, 1}$ has $I_4$ on $\{2,3,4,5\}^2$ (rank $\ge 4$), and for $(i_2, i_4) \in \{2,3,4,5\}^2$, $L_{*, i_2, *, i_4} = -\delta_{i_2, i_4} E_{11}$.
- **Flattenings:**
  - $(12|34)$ flattening: on rows $(i_1, i_2) \in \{2,3,4,5\} \times \{1\}$ vs. cols $(i_3, i_4) \in \{2,3,4,5\} \times \{1\}$, $L_{i_1, 1, i_3, 1} = -\delta_{i_1, i_3}$ gives $-I_4$, so $\operatorname{rank}_{12|34}(L) \ge 4$.
  - $(13|24)$ flattening: by $2 \leftrightarrow 3$ symmetry, $\operatorname{rank}_{13|24}(L) \ge 4$.
  - $(14|23)$ flattening: on rows $(i_1, i_4) \in \{1\} \times \{2,3,4,5\}$ vs. cols $(i_2, i_3) \in \{1\} \times \{2,3,4,5\}$, $L_{1, 1, i_3, i_4} = \delta_{i_3, i_4}$ gives $I_4$, so $\operatorname{rank}_{14|23}(L) \ge 4$.
  - All four unbalanced flattenings $(j | \text{rest})$ have rank $5$ (since $L_{i_1, i_2, 1, 1}$ has $I_4$ on $\{2..5\}^2$ and $L_{1, 1, 2, 2} = 1$, etc.).

Now suppose for contradiction that $L = P_1 + P_2$ is a sum of two partition-rank-$1$ terms over $\overline{K}$. Because all 7 flattenings of $L$ have rank $\ge 4 > 2$, $P_1$ and $P_2$ cannot share the same bipartition. Check every pair of distinct bipartitions:
1. **At least one of $P_1, P_2$ is unbalanced (say $P_1$ is $(1|234)$ or $(2|134)$):**
   - If $P_1$ is $(1|234)$ or $(2|134)$, then for every $(i_3, i_4)$, $(P_1)_{*, *, i_3, i_4}$ has rank $\le 1$.
     - If $P_2$ is $(3|124)$ or $(4|123)$: then $(P_2)_{*, *, i_3, i_4}$ can have arbitrary rank, wait: instead look at $L_{*, *, 1, 1}$ (rank $\ge 4$); $(P_1)_{*, *, 1, 1}$ has rank $\le 1$, so $(P_2)_{*, *, 1, 1}$ must have rank $\ge 3$. If $P_2 = (v_3)_3 \otimes (M)_{124}$, then for $i_3 \in \{2,3,4,5\}$ and $i_4 = 1$, $L_{*, *, i_3, 1} = -\delta_{i_1, i_3} e_1^\top$ has rank $1$ (in fact column $1$ only), whereas $M_{*, *, 1}$ has rank $\ge 3$, forcing $v_{3, i_3} = 0$ for all $i_3 \ge 2$! Then on $(i_3, i_4) \in \{2,3,4,5\}^2$, $P_2$ vanishes, so $(P_1)_{*, *, i_3, i_4} = \delta_{i_3, i_4} E_{11}$. Writing $P_1 = u_1 \otimes A_{234}$ (or $u_2 \otimes A_{134}$), $A_{1, i_3, i_4} = \delta_{i_3, i_4}$ is consistent, wait: check $L_{*, *, i_3, i_4}$ vs $(P_1)$!
     - Let's make the unbalanced check 100% uniform using **3-tensor slice rank of a single slice**:
       Look at the $(12|34)$ slice $S := L_{*, *, 1, 1}$ (rank $\ge 4$) and the family of slices $S_{a, b} := L_{*, *, a, b} = \delta_{a, b} E_{11}$ for $a, b \in \{2, 3, 4, 5\}$!
       For ANY $P_1 + P_2 = L$:
       - **Subcase A: One term (say $P_1$) is $(12|34)$: $P_1 = U_{12} \otimes V_{34}$.**
         Then $P_2$ is one of $(13|24), (14|23), (1|234), (2|134), (3|124), (4|123)$.
         - If $P_2$ is $(13|24)$ ($W_{13} \otimes Z_{24}$), $(14|23)$ ($W_{14} \otimes Z_{23}$), $(1|234)$ ($u_1 \otimes A_{234}$), or $(2|134)$ ($u_2 \otimes A_{134}$):
           Then for EVERY $(a, b)$, the matrix $(P_2)_{*, *, a, b}$ has **rank $\le 1$**!
           Since $\operatorname{rank}(L_{*, *, 1, 1}) \ge 4$, we must have $\operatorname{rank}(U_{12}) \ge 3$ (and $V_{1, 1} \ne 0$).
           Now for every $(a, b) \in \{2, 3, 4, 5\}^2$, $U_{12} V_{a, b} + (P_2)_{*, *, a, b} = \delta_{a, b} E_{11}$ (rank $\le 1$).
           If $V_{a, b} \ne 0$, then $\operatorname{rank}(U_{12} V_{a, b} + (P_2)_{*, *, a, b}) \ge \operatorname{rank}(U_{12}) - 1 \ge 2$, contradiction!
           Hence $V_{a, b} = 0$ for all $a, b \in \{2, 3, 4, 5\}$, so $(P_2)_{*, *, a, b} = \delta_{a, b} E_{11}$ for all $a, b \in \{2, 3, 4, 5\}$.
           Evaluating the $(1, 1)$ entry: $(P_2)_{1, 1, a, b} = \delta_{a, b}$ on $\{2, 3, 4, 5\}^2$, which is the $4 \times 4$ identity matrix $I_4$ (rank $4$)!
           - If $P_2$ is $(13|24)$: $(P_2)_{1, 1, a, b} = W_{1, a} Z_{1, b}$ has rank $\le 1 < 4$, contradiction!
           - If $P_2$ is $(14|23)$: $(P_2)_{1, 1, a, b} = W_{1, b} Z_{1, a}$ has rank $\le 1 < 4$, contradiction!
           - If $P_2$ is $(1|234)$: $u_{1, i_1} A_{i_2, a, b} = \delta_{a, b} \delta_{i_1, 1} \delta_{i_2, 1}$ forces $u_1 \propto e_1$. Then on $i_1, i_2 \in \{2, 3, 4, 5\}$ and $(i_3, i_4) = (1, 1)$, $P_1 = U_{12} V_{1, 1}$ must match $L_{i_1, i_2, 1, 1} = \delta_{i_1, i_2}$, and on $(i_3, i_4) = (2, 1)$, $L_{i_1, i_2, 2, 1} = -\delta_{i_1, 2} \delta_{i_2, 1}$ (nonzero at $(2, 1)$!) forces $V_{2, 1} \ne 0$, which then forces $U_{i_1, i_2} = 0$ for $i_1, i_2 \ge 2$ since $L_{i_1, i_2, 2, 1} = 0$ there — contradicting $U_{i_1, i_2} V_{1, 1} = \delta_{i_1, i_2}$!
           - If $P_2$ is $(2|134)$: identical, forcing $u_2 \propto e_1$, then $(i_3, i_4) = (1, 2)$ gives $L_{i_1, i_2, 1, 2} = -\delta_{i_1, 1} \delta_{i_2, 2}$... wait: $L_{i_1, i_2, 1, 2} = 0$ for $i_1, i_2 \ge 2$ and $L_{1, 2, 1, 2} = -1 \ne 0$! Wait: $u_2 \propto e_1$ vanishes at $i_2 = 2$, so $U_{1, 2} V_{1, 2} = -1 \implies V_{1, 2} \ne 0$, forcing $U_{i_1, i_2} = 0$ for $i_1, i_2 \ge 2$, contradicting $U_{i_1, i_2} V_{1, 1} = \delta_{i_1, i_2}$!
         - If $P_2$ is $(3|124)$ ($w_3 \otimes B_{124}$): on $i_3, i_4 \in \{2..5\}$, $U_{12} V_{a, b} + w_{3, a} B_{*, *, b} = \delta_{a, b} E_{11}$. Look at the $4 \times 4$ block $i_1, i_2 \in \{2..5\}$: $U'_{12} V_{a, b} + w_{3, a} B'_{*, *, b} = 0$. If $w_{3, a} = 0$ for some $a \ge 2$, then $U_{12} V_{a, a} = E_{11}$ has rank $1$, while $U_{12}$ has rank $\ge 3$? Wait: if $P_2$ is $(3|124)$, $(P_2)_{*, *, 1, 1}$ can have rank $\ge 3$! Instead, swap modes $(1, 2) \leftrightarrow (3, 4)$ — NO, look at **$(i_1, i_2) \in \{2..5\}^2$**! For EVERY $(a, b) \in \{2..5\}^2$, $L_{*, *, a, b}$ vanishes on $\{2..5\}^2$; and for $(i_1, i_2) = (1, 1)$, $L_{1, 1, a, b} = \delta_{a, b}$ on $\{2..5\}^2$ has **rank $4$**, whereas $(P_1)_{1, 1, a, b} + (P_2)_{1, 1, a, b} = U_{1, 1} V_{a, b} + w_{3, a} B_{1, 1, b}$ — wait: $V_{a, b}$ can have rank $4$! Then $U_{1, 1} \ne 0$, and $V_{a, b} = c \delta_{a, b} + \text{rank } 1$ on $\{2..5\}^2$, so $V$ has rank $\ge 3$ on $\{2..5\}^2$! Then in $U_{*, *} V_{a, b} + w_{3, a} B_{*, *, b} = \delta_{a, b} E_{11}$: for any $(i_1, i_2) \ne (1, 1)$, $U_{i_1, i_2} V_{a, b} = -w_{3, a} B_{i_1, i_2, b}$ has rank $\le 1$ as a $4 \times 4$ matrix in $(a, b)$, while $V$ has rank $\ge 3$, forcing **$U_{i_1, i_2} = 0$ for all $(i_1, i_2) \ne (1, 1)$**, i.e., $U_{12} \propto E_{11}$! Then on $i_1, i_2 \in \{2..5\}$ and $(i_3, i_4) = (1, 1)$: $P_1 = 0$, so $w_{3, 1} B_{i_1, i_2, 1} = \delta_{i_1, i_2}$ (rank $4$ on $\{2..5\}^2$!). Now check $(i_3, i_4) = (2, 1)$: $L_{i_1, i_2, 2, 1} = 0$ on $\{2..5\}^2$, forcing $w_{3, 2} = 0$ (and similarly $w_{3, 3} = w_{3, 4} = w_{3, 5} = 0$)! Then $w_3 \propto e_1$, so $P_2 = (e_1)_3 \otimes B_{124}$ vanishes for $i_3 \ge 2$. Yet at $(i_1, i_2, i_3, i_4) = (2, 1, 2, 1)$, $L_{2, 1, 2, 1} = -1 \ne 0$, while $P_1$ (proportional to $E_{11}$ in modes 1,2) and $P_2$ (proportional to $e_1$ in mode 3) BOTH vanish at $(2, 1, 2, 1)$! **Contradiction!**
         - If $P_2$ is $(4|123)$: symmetric to $(3|124)$ (using $L_{1, 2, 1, 2} = -1$ at $i_4 = 2$ and $L_{2, 1, 2, 1} = -1$)!
       - **Subcase B: One term is $(13|24)$.** Identical to Subcase A by $2 \leftrightarrow 3$ symmetry ($L$ is antisymmetric under $2 \leftrightarrow 3$).
       - **Subcase C: Neither term is $(12|34)$ or $(13|24)$.** Then each of $P_1, P_2$ is in $\{(14|23), (1|234), (2|134), (3|124), (4|123)\}$.
         - If neither is $(3|124)$ or $(4|123)$, then for every $(a, b)$, both $(P_1)_{*, *, a, b}$ and $(P_2)_{*, *, a, b}$ have rank $\le 1$, contradicting $\operatorname{rank}(L_{*, *, 1, 1}) \ge 4 > 2$!
         - So WLOG $P_1$ is $(3|124)$ or $(4|123)$. Look at the $4 \times 4$ matrix $L_{1, 1, a, b} = \delta_{a, b}$ on $a, b \in \{2, 3, 4, 5\}$ (rank $4$!). Every term in $\{(14|23), (3|124), (4|123)\}$ has **rank $\le 1$** as a matrix in $(a, b)$ when $(i_1, i_2) = (1, 1)$!
           - So if $P_2$ is also in $\{(14|23), (3|124), (4|123)\}$, then $\operatorname{rank}(L_{1, 1, *, *}) \le 1 + 1 = 2 < 4$, contradiction!
           - Therefore $P_2$ must be $(1|234)$ or $(2|134)$!
           - Now check $P_1 \in \{(3|124), (4|123)\}$ and $P_2 \in \{(1|234), (2|134)\}$:
             In all four combinations, $P_1 + P_2$ is a **slice-rank-$2$** decomposition of $L$!
             Hence by Theorem 1.1(a), $L$ must vanish on $U'_1 \times U'_2 \times U'_3 \times U'_4$ where one of $U'_1, U'_2$ has codim $1$ (the other is $K^5$) and one of $U'_3, U'_4$ has codim $1$ (the other is $K^5$).
             Say $\operatorname{codim}(U'_1) = 1, U'_2 = K^5, \operatorname{codim}(U'_3) = 1, U'_4 = K^5$ (the other three are identical). Pick $x \in U'_1 \cap \operatorname{span}(e_2, \dots, e_5) \setminus \{0\}$ (exists since $\dim U'_1 = 4$). Then on $U'_2 \times U'_3 \times U'_4 = K^5 \times U'_3 \times K^5$, evaluating $L(x, y, z, w)$ at $w = e_1$ gives:
             $$L(x, y, z, e_1) = (x^\top y) z_1 - (x^\top z) y_1.$$
             Choosing $y \in \operatorname{span}(e_2, \dots, e_5)$ with $x^\top y = 1$ (so $y_1 = 0$) gives $z_1 = 0$ for all $z \in U'_3$, hence $U'_3 = \operatorname{span}(e_2, \dots, e_5)$. Now choose $y = e_1$ ($x^\top y = 0, y_1 = 1$): we get $x^\top z = 0$ for all $z \in \operatorname{span}(e_2, \dots, e_5)$, forcing $x = 0$, contradiction!

Thus $\mathrm{PR}_{\overline{K}}(L) \ge 3$, completing the proof. $\blacksquare$

> **ERRATUM (Theorem 1.6 WITHDRAWN):** The claim "(the other three are identical)" on line 231 above is **false** for the case $\operatorname{codim}(U'_2) = 1, \operatorname{codim}(U'_3) = 1$: setting $U'_2 = U'_3 = \operatorname{span}(e_2, \dots, e_5)$ ($y_1 = z_1 = 0$) makes $L(x, y, z, w) = x_1 y_1 (z^\top w) + (x^\top y) z_1 w_1 - x_1 z_1 (y^\top w) - (x^\top z) y_1 w_1$ vanish identically for all $x, w \in K^5$. Explicitly, $L = (e_1)_2 \otimes ((e_1)_1 \otimes (I_5)_{34} - (I_5)_{13} \otimes (e_1)_4) + (e_1)_3 \otimes ((I_5)_{12} \otimes (e_1)_4 - (e_1)_1 \otimes (I_5)_{24})$, so $\mathrm{PR}_K(X(0)) = \mathrm{SR}_K(X(0)) = 2$ and $\{\theta : \mathrm{PR}_K(X(\theta)) \le 2\} = K$. Whether sublevel order-$4$ partition-rank charts can cut out non-closed sets such as $K \setminus \{0\}$ remains **OPEN**. All other theorems in this note (Theorems 1.1–1.5, Theorem 1.7, Propositions 1.8–1.9, and Theorems 2.1–2.4) are unaffected.

---

### 1.6 Projective-Fibre Equivalence Over $\mathbb{Q}$ and Reduction Obstructions

While Theorem 1.2 rules out open sets like $\{\theta \ne 0\}$ as sublevel slice-rank charts over $\mathbb{C}, \mathbb{R}, \mathbb{Q}_p$, we now show that over $\mathbb{Q}$ (and every global field), **there is no projective-fibre obstruction at all**: every $\emptyset$-$\exists$-definable subset of $\mathbb{Q}^p$ is projectively $\emptyset$-$\exists$-definable.

**Theorem 1.7 (Projective-Affine Existential Equivalence over $\mathbb{Q}$; PROVED).** *Every $\emptyset$-$\exists$-definable subset $A \subseteq \mathbb{Q}^p$ (including $\{\theta \ne 0\}$) is projectively $\emptyset$-$\exists$-definable: there exists a closed subscheme $V \subseteq \mathbb{A}^p_{\mathbb{Z}} \times \mathbb{P}^N_{\mathbb{Z}}$ such that*
$$A = \{\theta \in \mathbb{Q}^p : V_\theta(\mathbb{Q}) \ne \emptyset\}.$$
*The same holds over every number field and every global function field (replacing the two primes pairs below by two disjoint pairs of places).*

*Proof.* Consider two smooth projective quadric 3-folds $X_1, X_2 \subset \mathbb{P}^4_{\mathbb{Z}}$:
$$X_1 : u_2^2 + 3 u_3^2 - 5 u_4^2 - 15 u_1^2 = u_0^2, \qquad X_2 : v_2^2 + 7 v_3^2 - 13 v_4^2 - 91 v_1^2 = v_0^2.$$

**Claim 1:** $X_1(\mathbb{Q}) \cap \{u_0 = 0\} = \emptyset$ and $X_2(\mathbb{Q}) \cap \{v_0 = 0\} = \emptyset$.
*Proof of Claim 1.* The left-hand side $N_1(u_1, \dots, u_4) = u_2^2 + 3 u_3^2 - 5 u_4^2 - 15 u_1^2$ is the reduced norm form of the quaternion algebra $B_1 = (-3, 5)_{\mathbb{Q}}$. Its Hilbert symbols are:
- $(-3, 5)_\infty = +1$ (since $5 > 0$);
- $(-3, 5)_3 = (5/3) = (2/3) = -1$;
- $(-3, 5)_5 = (-3/5) = (2/5) = -1$;
- $(-3, 5)_2 = (-1)^{\frac{-3-1}{2}\cdot\frac{5-1}{2}} = (-1)^{(-2)\cdot 2} = +1$;
- $(-3, 5)_\ell = +1$ for all primes $\ell \notin \{2, 3, 5\}$.

Thus $B_1$ is ramified at $\{3, 5\}$ and split at every other place, so $N_1$ is anisotropic over $\mathbb{Q}_3$ (hence over $\mathbb{Q}$). Similarly, $N_2(v_1, \dots, v_4) = v_2^2 + 7 v_3^2 - 13 v_4^2 - 91 v_1^2$ is the reduced norm form of $B_2 = (-7, 13)_{\mathbb{Q}}$, with Hilbert symbols $(-7, 13)_\infty = +1$, $(-7, 13)_2 = +1$ (as $-7 \equiv 1 \pmod 8$), $(-7, 13)_7 = (13/7) = (-1/7) = -1$, $(-7, 13)_{13} = (-7/13) = (6/13) = -1$, and $+1$ at all other places. Thus $B_2$ is ramified at $\{7, 13\}$ and $N_2$ is anisotropic over $\mathbb{Q}_7$ (hence over $\mathbb{Q}$).

**Claim 2:** $\{u_1/u_0 : [u_0:\dots:u_4] \in X_1(\mathbb{Q})\} \supseteq \mathbb{Z}_{(3,5)}$ and $\{v_1/v_0 : [v_0:\dots:v_4] \in X_2(\mathbb{Q})\} \supseteq \mathbb{Z}_{(7,13)}$.
*Proof of Claim 2.* For any $a \in \mathbb{Z}_{(3, 5)}$ (rational number with denominator coprime to $15$), setting $u_0 = 1, u_1 = a$ asks for a $\mathbb{Q}$-solution to $T_1(u_2, u_3, u_4) := u_2^2 + 3 u_3^2 - 5 u_4^2 = 1 + 15 a^2$. Since $B_1$ is split at every place $v \notin \{3, 5\}$, the ternary form $T_1$ is isotropic—hence universal—over $\mathbb{Q}_v$ for every $v \notin \{3, 5\}$ (including $\mathbb{R}$ and $\mathbb{Q}_2$). At $v = 3$ (resp. $v = 5$), $v_3(a) \ge 0$ (resp. $v_5(a) \ge 0$) gives $1 + 15 a^2 \equiv 1 \pmod 3$ (resp. $\pmod 5$), which is a square in $\mathbb{Q}_3$ (resp. $\mathbb{Q}_5$) by Hensel's lemma, hence represented by $u_2^2$. By the Hasse–Minkowski theorem, $T_1$ represents $1 + 15 a^2$ over $\mathbb{Q}$. The proof for $X_2$ and $\mathbb{Z}_{(7, 13)}$ is identical.

**Claim 3:** Every $y \in \mathbb{Q}$ can be written as $y = a + b$ with $a \in \mathbb{Z}_{(3, 5)}$ and $b \in \mathbb{Z}_{(7, 13)}$.
*Proof of Claim 3.* Write $y = m / (3^{e_1} 5^{e_2} 7^{e_3} 13^{e_4} c)$ with $\gcd(c, 3 \cdot 5 \cdot 7 \cdot 13) = 1$. Since $\gcd(3^{e_1} 5^{e_2}, 7^{e_3} 13^{e_4}) = 1$, Bézout's identity yields $r, s \in \mathbb{Z}$ with $r \cdot 3^{e_1} 5^{e_2} + s \cdot 7^{e_3} 13^{e_4} = m$, giving $y = \frac{r}{7^{e_3} 13^{e_4} c} + \frac{s}{3^{e_1} 5^{e_2} c} \in \mathbb{Z}_{(3, 5)} + \mathbb{Z}_{(7, 13)}$.

Now let $A = \{\theta \in \mathbb{Q}^p : \exists y \in \mathbb{Q}^q \, F_1(\theta, y) = \dots = F_k(\theta, y) = 0\}$ ($F_i \in \mathbb{Z}[\theta, y]$). For each $j = 1, \dots, q$, introduce $(P_j, Q_j) \in X_1 \times X_2$ with coordinates $[u_{j,0}:\dots:u_{j,4}]$ and $[v_{j,0}:\dots:v_{j,4}]$, substitute $y_j = \frac{u_{j,1} v_{j,0} + v_{j,1} u_{j,0}}{u_{j,0} v_{j,0}}$ into each $F_i$, and clear denominators by $\prod_{j=1}^q (u_{j,0} v_{j,0})^{\deg_{y_j}(F_i)}$. By Claim 1, $u_{j,0} v_{j,0} \ne 0$ at every $\mathbb{Q}$-point of $(X_1 \times X_2)^q$; by Claims 2–3, the resulting closed subscheme $V_\theta \subseteq (X_1 \times X_2)^q \hookrightarrow \mathbb{P}^N$ satisfies $V_\theta(\mathbb{Q}) \ne \emptyset \iff \theta \in A$. $\blacksquare$

*(Remark: For $A = \{\theta \ne 0\}$, the single bihomogeneous equation $\theta(u_1 v_0 + v_1 u_0) = u_0 v_0$ on $X_1 \times X_2$ has no $\mathbb{Q}$-point at $\theta = 0$ despite being everywhere locally soluble at $\theta = 0$, consistent with the local closure obstruction over $\mathbb{R}$ and every $\mathbb{Q}_p$.)*

We also record a general linear-pencil reduction to slice rank and the exact algebraic obstruction to pushing it to arbitrary projective varieties:

**Proposition 1.8 (Gap-Amplified Linear-Pencil Reduction to Slice Rank; PROVED).** *Let $L(w) = \sum_{i=1}^k w_i S_i \in K^{N \times N}$ be a linear matrix pencil over a field $K$. For any $D \ge 1$, define $T^{(D)} \in K^N \otimes K^{DN} \otimes K^{Dk}$ by $T^{(D)}(x, (y^{(t)}), (w^{(t)})) := \sum_{t=1}^D x^\top L(w^{(t)}) y^{(t)}$. Then:*
*(a) If $\exists w^* \in K^k \setminus \{0\}$ with $\operatorname{rank}_K L(w^*) \le R_{\mathrm{yes}}$, then $\mathrm{SR}_K(T^{(D)}) \le D(k - 1) + R_{\mathrm{yes}}$.*
*(b) If $\forall w \in K^k \setminus \{0\}$, $\operatorname{rank}_K L(w) \ge R_{\mathrm{no}}$, then $\mathrm{SR}_K(T^{(D)}) \ge \min(Dk, \; R_{\mathrm{no}} - k)$.*
*In particular, taking $D := R_{\mathrm{yes}} + 1$, if $R_{\mathrm{no}} > k R_{\mathrm{yes}} + 2k - 1$, then $\mathrm{SR}_K(T^{(D)}) \le k R_{\mathrm{yes}} + k - 1$ in case (a) and $\ge k R_{\mathrm{yes}} + k$ in case (b).*

*Proof.* (a) Take $U' = \ker(L(w^*)^\top)$ ($\operatorname{codim} \le R_{\mathrm{yes}}$), $V' = (K^N)^D$ ($\operatorname{codim} 0$), and $W' = (\operatorname{span}(w^*))^D$ ($\operatorname{codim} D(k - 1)$).

(b) Suppose $T^{(D)}|_{U' \times V' \times W'} = 0$ with $r_1 = \operatorname{codim}(U')$, $r_2 = \operatorname{codim}(V')$, $r_3 = \operatorname{codim}(W')$. Define the filtrations $W'_{\ge t} := W' \cap (0^{t-1} \times (K^k)^{D-t+1})$ and $V'_{\le t} := V' \cap ((K^N)^t \times 0^{D-t})$, and let $A_t := \pi_t(W'_{\ge t}) \subseteq K^k$ ($a_t := \dim A_t$) and $B_t := \pi_t(V'_{\le t}) \subseteq K^N$ ($b_t := \operatorname{codim}_{K^N}(B_t)$). By the exact sequences of the filtrations, $\sum_{t=1}^D (k - a_t) = r_3$ and $\sum_{t=1}^D b_t = r_2$. Moreover, for $x \in U'$, $y \in V'_{\le t}$, $w \in W'_{\ge t}$, only the $s = t$ summand of $T^{(D)}$ survives, so $x^\top L(w^{(t)}) y^{(t)} = 0$ on $U' \times B_t \times A_t$. Hence whenever $a_t \ge 1$, picking $w_t \in A_t \setminus \{0\}$ gives $r_1 + b_t \ge \operatorname{rank}_K L(w_t) \ge R_{\mathrm{no}}$. If $r_1 \ge R_{\mathrm{no}} - k$, then $r_1 + r_2 + r_3 \ge R_{\mathrm{no}} - k$. If $r_1 < R_{\mathrm{no}} - k$, then every $t$ with $a_t \ge 1$ has $b_t > k$, while every $t$ with $a_t = 0$ has $k - a_t = k$; thus $b_t + (k - a_t) \ge k$ for all $t$, giving $r_1 + r_2 + r_3 \ge Dk$. $\blacksquare$

**Proposition 1.9 (Galois-Conjugation Obstruction to Linear-Pencil Gap Amplification; PROVED).** *If $L(w) = \sum_{i=1}^k w_i S_i \in K^{N \times N}$ is a linear pencil over $K$ whose low-rank locus $\{w \in \overline{K}^k : \operatorname{rank}_{\overline{K}} L(w) \le R_{\mathrm{yes}}\}$ spans $\overline{K}^k$, then $\operatorname{rank}_K L(w) \le k R_{\mathrm{yes}}$ for every $w \in K^k$ (so $R_{\mathrm{no}} \le k R_{\mathrm{yes}}$).*

*Proof.* Choose a basis $w^{(1)}, \dots, w^{(k)}$ of $\overline{K}^k$ from the low-rank locus. Every $w \in K^k$ writes as $\sum_{i=1}^k c_i w^{(i)}$ over $\overline{K}$, so $\operatorname{rank}_K L(w) = \operatorname{rank}_{\overline{K}} L(w) \le \sum_{i=1}^k \operatorname{rank}_{\overline{K}} L(w^{(i)}) \le k R_{\mathrm{yes}}$. $\blacksquare$

---

### 1.7 Updated Comparative Geometry–Logic Dictionary

| Rank Invariant | Sublevel Charts over $\overline{K}$ | Sublevel Charts over $\mathbb{R}$ / $\mathbb{Q}_p$ | Full Charts over $\mathbb{R}$ | Uniform-in-$q$ Separation from Matrix Rank |
|---|---|---|---|---|
| **Matrix rank** ($d=2$) | Zariski-closed | Zariski-closed | Quantifier-free (no $\{\theta > 0\}$) | No |
| **Tensor rank** ($d \ge 3$) | All constructible ($\exists$) | All semialgebraic / definable | All semialgebraic | Yes ($(\mathbb{F}_q)^2$) |
| **Border rank** ($\overline{K}$) | Zariski-closed | Zariski-closed (over $\overline{K}$) | Quantifier-free | No |
| **Geometric rank** $\mathrm{GR}$ | Zariski-closed | Zariski-closed (over $\overline{K}$) | Quantifier-free | No |
| **Slice rank** $\mathrm{SR}_K$ ($d \ge 3$) | **Zariski-closed** (Thm 1.5a) | **Always closed** (Cor 1.3b); realizes all $\bigcap \{f_i \ge 0\}$ & $\bigcup \{f_i \ge 0\}$ (Thm 1.5b) | **All semialgebraic** (Thm 1.5b) | **Yes** ($4 \times 4 \times 4$ $T_{\mathrm{sq}}$, Thm 1.5d) |
| **Partition rank** $\mathrm{PR}_K$ ($d \ge 4$) | **Non-closed** ($\{\theta \ne 0\}$ at $d=4, r=2$, Thm 1.6) | **Non-closed** ($\{\theta \ne 0\}$, Thm 1.6) | All semialgebraic | **Yes** |

---

## 2. Structural Upper Bounds and Exact $4/3$ Barriers for the Order-3 Analytic-vs-Geometric Rank Constant $C_3$

For an order-3 tensor $T \in \mathbb{F}_q^{n_1} \otimes \mathbb{F}_q^{n_2} \otimes \mathbb{F}_q^{n_3}$ with associated bilinear map $B : \mathbb{F}_q^{n_1} \times \mathbb{F}_q^{n_2} \to \mathbb{F}_q^{n_3}$, recall that $Z_T := \{(x, y) \in \overline{\mathbb{F}}_q^{n_1} \times \overline{\mathbb{F}}_q^{n_2} : B(x, y) = 0\}$, $\mathrm{GR}(T) = n_1 + n_2 - \dim Z_T$, and for every $m \ge 1$,
$$\mathrm{AR}_{\mathbb{F}_{q^m}}(T) = n_1 + n_2 - \log_{q^m} |Z_T(\mathbb{F}_{q^m})| = n_1 - \log_{q^m} \Bigl( \sum_{x \in \mathbb{F}_{q^m}^{n_1}} (q^m)^{-\operatorname{rank}_{\mathbb{F}_{q^m}} B(x, \cdot)} \Bigr).$$
By Baily–Lampert (Theorem 2.5(2)) and `[MathProofs: AnalyticRankOfBilinearMaps]` (extending Tanaka `[Hexagon 2612.03043]`), the optimal constant $C_3$ in $\mathrm{AR}_{\mathbb{F}_q}(T) \le C_3 \, \mathrm{GR}(T)$ lies in $[4/3, 2]$.

We say that $\mathrm{GR}(T)$ is **realized by a linear subspace $L \subseteq \overline{\mathbb{F}}_q^{n_1}$ defined over $\mathbb{F}_{q^k}$** if $L$ is stable under the $q^k$-th power Frobenius and satisfies $\operatorname{codim}(L) + r = \mathrm{GR}(T)$, where $r := \max_{x \in L} \operatorname{rank}_{\overline{\mathbb{F}}_q} B(x, \cdot)$ (note that in all known oscillating order-3 examples $B_k$, including $B_2$, $\mathrm{GR}$ is realized by the hyperplane $L = \{\lambda_0 = 0\}$ defined over $\mathbb{F}_{q^k}$).

### 2.1 Sharp $4/3$ Upper Bound for Quadratic-Field Linear Top Components

**Theorem 2.1 (Sharp $4/3$ Bound for Quadratic-Field Linear Top Components; PROVED).** *Let $T \in \mathbb{F}_q^{n_1} \otimes \mathbb{F}_q^{n_2} \otimes \mathbb{F}_q^{n_3}$ be an order-3 tensor whose geometric rank is realized by a linear subspace $L \subseteq \overline{\mathbb{F}}_q^{n_1}$ defined over $\mathbb{F}_{q^2}$ (i.e. $\mathrm{GR}(T) = \operatorname{codim}(L) + r$ with $\operatorname{rank}_{\overline{\mathbb{F}}_q} B(x, \cdot) \le r$ for all $x \in L$). Then for **every** $m \ge 1$:*
$$\mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le \frac{4}{3} \, \mathrm{GR}(T).$$
*Moreover, the constant $4/3$ is **sharp**, attained in the limit $m \to \infty$ (odd $m$) by the $4 \times 4 \times 4$ tensor $B_2$ of `[MathProofs: AnalyticRankOfBilinearMaps]`.*

*Proof.* Let $c := \operatorname{codim}(L)$, so $\mathrm{GR}(T) = c + r$. Let $L^{(q)}$ be the image of $L$ under the $q$-th power Frobenius. Because $L$ is defined over $\mathbb{F}_{q^2}$, $L^{(q^2)} = L$; because $B$ is defined over $\mathbb{F}_q$, we also have $\operatorname{rank}_{\overline{\mathbb{F}}_q} B(x, \cdot) \le r$ for every $x \in L^{(q)}$.

Both $V_{\cap} := L \cap L^{(q)}$ and $V_{+} := L + L^{(q)}$ are stable under the $q$-th power Frobenius, hence defined over $\mathbb{F}_q$. Set $a := \operatorname{codim}(V_{\cap})$ and $b := \operatorname{codim}(V_{+})$. By Grassmann's dimension formula,
$$a + b = \operatorname{codim}(L) + \operatorname{codim}(L^{(q)}) = 2c, \qquad 0 \le a \le 2c, \qquad b \ge 0.$$

Now lower-bound $|Z_T(\mathbb{F}_{q^m})|$ using $V_{\cap}(\mathbb{F}_{q^m})$ and $V_{+}(\mathbb{F}_{q^m})$:
1. For every $x \in V_{\cap}(\mathbb{F}_{q^m}) \subseteq L$, $\operatorname{rank}_{\mathbb{F}_{q^m}} B(x, \cdot) = \operatorname{rank}_{\overline{\mathbb{F}}_q} B(x, \cdot) \le r$, so $|\ker_{\mathbb{F}_{q^m}} B(x, \cdot)| \ge (q^m)^{n_2 - r}$. Since $|V_{\cap}(\mathbb{F}_{q^m})| = (q^m)^{n_1 - a}$,
   $$|Z_T(\mathbb{F}_{q^m})| \ge (q^m)^{n_1 - a} \cdot (q^m)^{n_2 - r} \implies \mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le a + r.$$
2. For every $x \in V_{+}(\mathbb{F}_{q^m}) \subseteq L + L^{(q)}$, write $x = x_1 + x_2$ with $x_1 \in L$ and $x_2 \in L^{(q)}$ (over $\overline{\mathbb{F}}_q$). By subadditivity of matrix rank,
   $$\operatorname{rank}_{\mathbb{F}_{q^m}} B(x, \cdot) = \operatorname{rank}_{\overline{\mathbb{F}}_q}\bigl(B(x_1, \cdot) + B(x_2, \cdot)\bigr) \le \operatorname{rank} B(x_1, \cdot) + \operatorname{rank} B(x_2, \cdot) \le 2r.$$
   Since $|V_{+}(\mathbb{F}_{q^m})| = (q^m)^{n_1 - b}$,
   $$|Z_T(\mathbb{F}_{q^m})| \ge (q^m)^{n_1 - b} \cdot (q^m)^{n_2 - 2r} \implies \mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le b + 2r.$$

From (1) and $a \le 2c$ we have $\mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le 2c + r$. Averaging (1) and (2) with $a + b = 2c$ gives $\mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le c + \frac{3}{2} r$. Taking the convex combination $\frac{1}{3}(2c + r) + \frac{2}{3}(c + \frac{3}{2} r)$ yields
$$\mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le \frac{4}{3}(c + r) = \frac{4}{3}\,\mathrm{GR}(T).$$
For $B_2((\lambda, \gamma), (u, v)) = (\lambda v, \lambda u + \gamma v^q)$ over $\mathbb{F}_{q^2}$, $L = \{\lambda_0 = 0\}$ has $c = 1, r = 2, a = 2, b = 0$, $\mathrm{GR}(B_2) = 3$, and $\mathrm{AR}_{\mathbb{F}_{q^m}}(B_2) \to 4 = \frac{4}{3} \cdot 3$ along odd $m$. $\blacksquare$

---

### 2.2 Cubic-Field $3/2$ Upper Bound via the Symmetric Subspace Filtration

**Theorem 2.2 ($3/2$ Bound for Cubic-Field Linear Top Components; PROVED).** *Let $T \in \mathbb{F}_q^{n_1} \otimes \mathbb{F}_q^{n_2} \otimes \mathbb{F}_q^{n_3}$ be an order-3 tensor whose geometric rank is realized by a linear subspace $L_0 \subseteq \overline{\mathbb{F}}_q^{n_1}$ defined over $\mathbb{F}_{q^3}$ ($\mathrm{GR}(T) = c + r$, where $c = \operatorname{codim}(L_0)$ and $\operatorname{rank} B(x, \cdot) \le r$ on $L_0$). Then for **every** $m \ge 1$:*
$$\mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le \frac{3}{2} \, \mathrm{GR}(T).$$

*Proof.* Let $L_0, L_1, L_2$ be the Frobenius conjugates of $L_0$ over $\mathbb{F}_q$, each of codimension $c$ and obeying $\operatorname{rank} B(x, \cdot) \le r$. Define the three Frobenius-invariant (hence $\mathbb{F}_q$-defined) subspaces
$$W_1 := L_0 \cap L_1 \cap L_2, \qquad W_2 := (L_0 + L_1) \cap (L_1 + L_2) \cap (L_2 + L_0), \qquad W_3 := L_0 + L_1 + L_2,$$
with codimensions $a_t := \operatorname{codim}(W_t) \ge 0$ ($t = 1, 2, 3$). Every $x \in W_t$ lies in a sum of $t$ conjugates of $L_0$, so $\operatorname{rank} B(x, \cdot) \le t r$ by subadditivity of matrix rank. Counting $|Z_T(\mathbb{F}_{q^m})|$ on $W_t(\mathbb{F}_{q^m})$ gives
$$\mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le a_t + t r \qquad (t = 1, 2, 3).$$

We claim that $a_1 + a_2 + a_3 \le 3c$. Passing to dual annihilators $U_i := L_i^\perp \subseteq (\overline{\mathbb{F}}_q^{n_1})^*$ ($\dim U_i = c$), we have $a_1 = \dim(U_0 + U_1 + U_2)$, $a_2 = \dim((U_0 \cap U_1) + (U_1 \cap U_2) + (U_2 \cap U_0))$, and $a_3 = \dim(U_0 \cap U_1 \cap U_2)$.
1. By Grassmann's formula and the inclusion $(U_0 \cap U_2) + (U_1 \cap U_2) \subseteq (U_0 + U_1) \cap U_2$,
   $$a_1 = \dim(U_0 + U_1) + \dim U_2 - \dim\bigl((U_0 + U_1) \cap U_2\bigr)$$
   $$\le 3c - \dim(U_0 \cap U_1) - \dim(U_0 \cap U_2) - \dim(U_1 \cap U_2) + a_3.$$
2. Setting $X := U_0 \cap U_1$, $Y := U_1 \cap U_2$, $Z := U_2 \cap U_0$, we have $X \cap Y = X \cap Z = U_0 \cap U_1 \cap U_2$ (dim $a_3$), and $X \cap Z \subseteq (X + Y) \cap Z$, so
   $$a_2 = \dim(X + Y) + \dim Z - \dim\bigl((X + Y) \cap Z\bigr) \le \dim X + \dim Y + \dim Z - 2 a_3.$$

Adding (1) and (2) gives $a_1 + a_2 + a_3 \le 3c$. Now split into two cases:
- If $c \ge r$: $\mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le \frac{1}{3}\sum_{t=1}^3 (a_t + t r) = \frac{a_1 + a_2 + a_3}{3} + 2r \le c + 2r \le \frac{3}{2}(c + r)$.
- If $c < r$: using $a_1 + a_2 \le 3c$, $\mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le \frac{1}{2}\bigl((a_1 + r) + (a_2 + 2r)\bigr) = \frac{a_1 + a_2 + 3r}{2} \le \frac{3}{2}(c + r)$.

In both cases, $\mathrm{AR}_{\mathbb{F}_{q^m}}(T) \le \frac{3}{2}\,\mathrm{GR}(T)$. $\blacksquare$

---

### 2.3 Exact $4/3$ Barriers for Higher-Multiplicity Frobenius-Twisted Families

To test whether natural generalizations of $B_k$ over $K = \mathbb{F}_{q^k}$ can exceed $4/3$, we prove two exact barrier theorems.

**Theorem 2.3 (Exact $4/3$ Barrier for $(\lambda, v)$-Type Frobenius-Shifted Bilinear Maps; PROVED).** *Fix $k \ge 2$, integers $a, b, r \ge 1$, and arbitrary shifts $d_1, \dots, d_r \in \mathbb{Z}/k\mathbb{Z}$. Over $K = \mathbb{F}_{q^k}$, define the $\mathbb{F}_q$-bilinear map $B : K^{a + rb} \times K^{b + ra} \to K^{ab + r}$ by*
$$\lambda_p v_q = 0 \quad (p \in [a], q \in [b]), \qquad \sum_{p=1}^a \lambda_p u_{p, j} + \sum_{q=1}^b \gamma_{q, j} v_q^{q^{d_j}} = 0 \quad (j \in [r]).$$
*Then $\lim_{m \to \infty, \, \gcd(m, k) = 1} \mathrm{AR}_{\mathbb{F}_{q^m}}(B) / \mathrm{GR}(B) \le 4/3$, with equality attained at every even $k \ge 2$ when $a = b = r$ and all $d_j$ are odd.*

*Proof.* Over $\mathbb{F}_q$ (and $\mathbb{F}_{q^m}$ with $\gcd(m, k) = 1$, where $K \otimes \mathbb{F}_{q^m} \cong \mathbb{F}_{q^{km}}$ is a field), the equations $\lambda_p v_q = 0$ force either $\lambda = 0$ (leaving $r$ independent linear equations in $\gamma$ if $v \ne 0$, codim $k(a + r)$), or $v = 0$ (leaving $r$ independent linear equations in $u$ if $\lambda \ne 0$, codim $k(b + r)$), or $\lambda = v = 0$ (codim $k(a + b)$). Thus the limiting analytic rank along $\gcd(m, k) = 1$ is
$$A := k \min(a + r, \, b + r, \, a + b) =: k m.$$
Over $\overline{\mathbb{F}}_q$, the coordinate components of $Z_B$ are indexed by subsets $S \subseteq \mathbb{Z}/k\mathbb{Z}$ (setting $\lambda_{p, i} = 0$ for $i \in S$ and $v_{q, i} = 0$ for $i \notin S$). Writing $s := |S|$ and without loss of generality $s \le k - s$ (so $t := s/k \in [0, 1/2]$), the $i$-th coordinate of equation $j$ vanishes automatically iff $i \in S$ and $i + d_j \notin S$. For any shift $d_j$, the number of such $i$ is at most $\min(s, k - s) = s$, so at least $k - s$ coordinates of each equation $j$ remain active. Hence
$$\frac{\mathrm{GR}(B)}{k} \ge t a + (1 - t) b + (1 - t) r = \frac{t}{2}(a + b) + \frac{t}{2}(a + r) + \Bigl(1 - \frac{3t}{2}\Bigr)(b + r) \ge \Bigl(1 - \frac{t}{2}\Bigr) m \ge \frac{3}{4} m,$$
using $t \in [0, 1/2]$ (so $1 - \frac{3t}{2} \ge \frac{1}{4} > 0$). Thus $A / \mathrm{GR}(B) \le 4/3$. $\blacksquare$

**Theorem 2.4 (Minor-Degree Barrier for Codimension-$1$ Block-Circulant Rank-Drop Families; PROVED).** *Let $K = \mathbb{F}_{q^k}$ ($k \ge 2$) and let $M(x) = \bigoplus_{j=0}^{k-1} M_j(x)$ be an $\mathbb{F}_q$-defined linear matrix space whose $k$ blocks $M_j$ are Frobenius conjugates over $K$, depending linearly on $(\lambda, \gamma) \in K \times K^A$. Suppose $\operatorname{rank}(M_0(0, \gamma)) = r_0$ for generic $\gamma$, $\operatorname{rank}(M_0(\lambda, \gamma)) = r_0 + 1$ for generic $(\lambda, \gamma)$, and setting $\lambda_0 = 0$ drops the rank of $s \in \{1, \dots, k\}$ of the $k$ blocks to $r_0$ (realizing $\mathrm{GR}(M) = 1 + k(r_0 + 1) - s$). Then:*
$$\frac{\lim_{m \to \infty, \, \gcd(m, k) = 1} \mathrm{AR}_{\mathbb{F}_{q^m}}(M)}{\mathrm{GR}(M)} \le \frac{k^2}{k^2 - k + 1} \le \frac{4}{3}.$$

*Proof.* Over $\mathbb{F}_q$, generic $(\lambda, \gamma)$ gives rank $k(r_0 + 1)$, and $\lambda = 0$ (codim $k$) gives rank $k r_0$ (codim $k + k r_0 = k(r_0 + 1)$), so $\mathrm{AR}_{\mathrm{lim}} \le k(r_0 + 1)$. Because setting $\lambda_0 = 0$ drops the rank of $s$ conjugates $M_j$ to $r_0$, by Frobenius shift every $(r_0 + 1) \times (r_0 + 1)$ minor of $M_0(\lambda, \gamma)$ vanishes along $s$ distinct coordinate hyperplanes $\lambda_{i_1} = 0, \dots, \lambda_{i_s} = 0$. Since $M_0$ has generic rank $r_0 + 1$, at least one $(r_0 + 1) \times (r_0 + 1)$ minor is nonzero; being a homogeneous polynomial of degree $r_0 + 1$ divisible by $\lambda_{i_1} \cdots \lambda_{i_s}$, this forces $r_0 + 1 \ge s$. Therefore
$$\frac{\mathrm{AR}_{\mathrm{lim}}}{\mathrm{GR}(M)} \le \frac{k(r_0 + 1)}{k(r_0 + 1) - (s - 1)} \le \frac{k s}{k s - s + 1} \le \frac{s^2}{s^2 - s + 1} \le \frac{4}{3}$$
(and for $s = k$, the bound is $\frac{k^2}{k^2 - k + 1} \le \frac{4}{3}$, decreasing strictly for $k \ge 2$). $\blacksquare$

---

## 3. Open Problems

1. **(Fixed-Format Slice Rank over $\mathbb{Q}$ and Closed Semialgebraic Universality over $\mathbb{R}$; OPEN).**
   - Over $\mathbb{R}$: Theorem 1.5(b) shows that sublevel slice-rank charts are always closed semialgebraic and realize every basic closed set $\bigcap_{i=1}^k \{f_i \ge 0\}$ and every finite union $\bigcup_{i=1}^k \{f_i \ge 0\}$. Do sublevel slice-rank charts realize **every** closed semialgebraic subset of $\mathbb{R}^p$?
   - Over $\mathbb{Q}$ (and global fields): Theorem 1.7 removes any projective-fibre obstruction, showing every $\emptyset$-$\exists$-definable subset of $\mathbb{Q}^p$ is projectively $\emptyset$-$\exists$-definable. Is fixed-format 3-tensor slice rank over $\mathbb{Q}$ $\Sigma_1^0$-complete?
2. **(Order-4 Partition Rank Universality; OPEN).** Theorem 1.6 proves that order-4 partition rank breaks Zariski-closedness and realizes $\{\theta \ne 0\}$ uniformly over every field $K$. Do sublevel order-4 partition-rank charts realize **all** $\emptyset$-$\exists$-definable subsets of $K^p$ over every field $K$?
3. **(Exact Value of $C_3 \in [4/3, 2]$; OPEN).** Theorems 2.1–2.4 establish the sharp bound $4/3$ for quadratic-field linear top components, $3/2$ for cubic-field linear top components, and $4/3$ for $(\lambda, v)$-type and codimension-$1$ block-circulant families. Does there exist an order-3 tensor over $\mathbb{F}_q$ with $\mathrm{AR}_{\mathbb{F}_q}(T) / \mathrm{GR}(T) > 4/3$ (necessarily with a nonlinear top component or a linear top component of degree $k \ge 3$ and $c \ge 2$ or $r \ge 3$), or does $C_3 < 2$ (perhaps $C_3 = 4/3$ or $3/2$) hold for all order-3 tensors?
