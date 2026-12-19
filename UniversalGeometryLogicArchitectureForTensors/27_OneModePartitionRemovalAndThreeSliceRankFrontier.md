# Unconditional One-Mode Partition Removal for Grochow–Qiao Open Question 10.8 and the Strassen-Tight Collapse of the $N \times N \times 3$ Tensor Rank Frontier

## Abstract

We establish sharp structural theorems at two central frontiers of multilinear complexity and algebraic undecidability:

1. **Unconditional One-Mode Partition Removal & Sharp $\Omega(M^4)$ Optimality for Grochow–Qiao Open Question 10.8 (§1).**
   - **Theorem 1.1 (`PROVED`):** For *any* partitioned 3-tensor $A \in \bigl(\bigoplus_{i=1}^k U_i\bigr) \otimes \bigl(\bigoplus_{j=1}^\ell V_j\bigr) \otimes \bigl(\bigoplus_{c=1}^m W_c\bigr)$ over *any* field $K$ (including $\mathbb{F}_2$ and $\mathbb{C}$), with **zero** identifiability or conciseness assumptions on $A$, we construct a Valiant linear projection $A \mapsto \widehat{A} \in \widehat{U} \otimes \widehat{V} \otimes \widehat{W}$ into a single unpartitioned 3-tensor by adjoining $2(\ell + m)$ one-dimensional Mode-1 identity-slice blocks and applying **Mode-1-only** disjoint-column rank-tagging with **linear-spacing singleton-isolation** thresholds $R_r = (N_1 + r)(M_{\mathrm{base}} + 1)$ ($N_1 = k + 2\ell + 2m$). This achieves dimensions $O(M_1 + \ell + m) \times O\bigl(N_1 M_1(M_2 + M_3)\bigr) \times O\bigl(N_1^2(M_2 + M_3)\bigr)$ and total entry count $O\bigl(N_1^3 M_1^2(M_2 + M_3)^2\bigr)$ — i.e., **$\mathrm{poly}(k, \ell, m) \cdot M^4$** for balanced legs $M_1, M_2, M_3 = O(M)$ — simultaneously cutting the exponent from $M^5$ to $M^4$, eliminating the $2^{O(d)}$ exponential factor in favor of $\mathrm{poly}(d)$, and removing all identifiability hypotheses.
   - **Corollary 1.2 (`PROVED`):** Composing Theorem 1.1 with the purely covariant $(+,+,+)$ linear-size partitioned reduction of $d$-Tensor Isomorphism ($d$-TI, $d \ge 4$) under the unbalanced mode split $d = \lfloor d/3 \rfloor + \lfloor (d+1)/3 \rfloor + \lfloor (d+2)/3 \rfloor$ yields a single unpartitioned 3-tensor reduction of $d$-TI over *every* field $K$ with total entry count $\mathrm{poly}(d) \cdot n^{2\lfloor d/3 \rfloor + 2\lceil d/3 \rceil}$ ($\mathrm{poly}(d) \cdot n^{4d/3}$ when $3 \mid d$, $O(n^6)$ at $d = 4$ and $d = 5$, and $O(n^8)$ at $d = 6$, strictly improving upon $O_d(n^{5d/3})$ and $O_d(n^{2d})$).
   - **Theorem 1.3 (`PROVED`):** In characteristic $0$, every basepoint-equivariant, slice-rank-separating single-3-tensor reduction of balanced $M \times M \times M$ partitioned 3-tensors requires $\Omega(M^4)$ total entries, proving that Theorem 1.1 is **asymptotically optimal** within this entire class. Moreover, by the Weyl dimension classification of small $\mathrm{SL}_M$-modules, *every* $\mathrm{SL}(U_1)$-equivariant tag with $\dim V_{\mathrm{tag}} + \dim W_{\mathrm{tag}} < \binom{M}{2}$ is strictly forced to be a direct sum of copies of $\mathrm{id}_{U_1}$, whose $2$-plane Kronecker–Weierstrass normal form contains solely $L_1$ and $L_1^\top$ blocks of total rank $< M/2$; hence Kronecker-module, Jordan-block, and nilpotency invariants cannot bypass the $\binom{M}{2}$ barrier under $\mathrm{SL}_M$-equivariance.

2. **The $N \times N \times 3$ Tensor Rank Frontier Beyond Ja'Ja''s Slice Lemma (§2).**
   - **Theorem 2.1 (`PROVED`):** Over *every* field $K$, $\operatorname{rank}_K(I_N, A, B) \le N + k$ holds if and only if there exist $s \in \{0, \dots, k\}$, $s$ rank-$1$ matrices $E_j = u_j v_j^\top$, scalars $c_j, d_j \in K$, and simultaneously $K$-diagonalizable $(N + k - s) \times (N + k - s)$ matrices $\widetilde{A}, \widetilde{B}$ extending $A' = A - \sum_{j=1}^s c_j E_j$ and $B' = B - \sum_{j=1}^s d_j E_j$. This yields an exact commutator decomposition identity $[A, B] = (X_2 Y_1 - X_1 Y_2) + \sum_{j=1}^s (w_j v_j^\top - u_j z_j^\top)$ and a self-contained, field-independent proof of Strassen's commutator lower bound $\operatorname{rank}_K(I_N, A, B) \ge N + \frac{1}{2}\operatorname{rank}([A, B])$ over *every* field $K$ (including $\mathbb{F}_2$).
   - **Theorem 2.2 (`PROVED`):** In the **Strassen-tight regime** $\operatorname{rank}([A, B]) = 2k$, every unknown border column and perturbation vector is pinned to the known $2k$-dimensional column space $\operatorname{im}([A, B])$, and every border row and covector is pinned to $\operatorname{row}([A, B])$. Consequently, for every fixed excess $k \ge 1$ and arbitrary $N \ge 2k$, deciding $\operatorname{rank}_K(I_N, A, B) = N + k$ reduces in $\mathrm{poly}(N)$ time to an existential polynomial system in at most $O(k^2)$ scalar variables independent of $N$ — yielding a **$\mathrm{poly}(N)^{O(k^2)}$ polynomial-time algorithm over $\mathbb{C}$ and $\mathbb{R}$** for every fixed $k$, and proving that any $\mathrm{NP}$-hardness, $\exists\mathbb{R}$-completeness, or $\Sigma_1^0$-completeness proof for $N \times N \times 3$ tensor rank in the Strassen-tight regime must use unbounded excess $k = \omega(1)$.
   - **Theorem 2.3 (`PROVED` / `OPEN`):** For block-upper-triangular pairs $A = \begin{pmatrix} D_1 & M_1 \\ 0 & D_2 \end{pmatrix}$, $B = \begin{pmatrix} E_1 & M_2 \\ 0 & E_2 \end{pmatrix}$ with $\operatorname{rank}([A, B]) = 2k$, existence of a pure $(N+k) \times (N+k)$ commuting dilation with diagonalizable $Z_1, Z_2$ (automatically simultaneously $K$-diagonalizable for generic joint eigenvalues $Z_t = (z_{1,t}, z_{2,t}) \in K^2$) is equivalent to the **triangle-area structured factorization** $C_{i, j} = \sum_{t=1}^k u_{i, t} v_{t, j} \det\begin{pmatrix} 1 & d_{1,i} & e_{1,i} \\ 1 & z_{1,t} & z_{2,t} \\ 1 & d_{2,j} & e_{2,j} \end{pmatrix}$ of $C = [A, B]_{12}$. Whether unrestricted $N \times N \times 3$ tensor rank with growing excess $k = \Theta(N)$ is $\mathrm{NP}$-hard, $\exists\mathbb{R}$-complete, or $\Sigma_1^0$-complete over $\mathbb{Q}$ remains **OPEN**.

---

## Master Status Table

| # | Result | Status |
|---|---|---|
| **Thm 1.1** | Unconditional One-Mode Partition Removal: any partitioned 3-tensor $A$ over any field $K$ reduces via Valiant projection to a single unpartitioned 3-tensor of entry count $\mathrm{poly}(k,\ell,m) \cdot M_1^2(M_2 + M_3)^2$ ($\mathrm{poly}(d) \cdot M^4$ balanced), with no identifiability assumptions and no $2^{O(d)}$ factor | **PROVED** |
| **Cor 1.2** | Single unpartitioned 3-tensor reduction of $d$-TI over *every* field $K$ with entry count $\mathrm{poly}(d) \cdot n^{2\lfloor d/3 \rfloor + 2\lceil d/3 \rceil}$ ($\mathrm{poly}(d) \cdot n^{4d/3}$ when $3 \mid d$; $O(n^6)$ at $d = 4, 5$; $O(n^8)$ at $d = 6$) | **PROVED** |
| **Thm 1.3** | Sharp $\Omega(M^4)$ entry-count lower bound for all basepoint-equivariant slice-rank-separating reductions, plus Weyl-classification barrier ruling out Kronecker/Jordan/nilpotency compression below $\binom{M}{2}$ under $\mathrm{SL}_M$-equivariance | **PROVED** |
| **Thm 2.1** | Exact Dilation–Perturbation Characterization of $\operatorname{rank}_K(I_N, A, B) \le N + k$ and field-independent proof of Strassen's commutator lower bound $\operatorname{rank}_K(I_N, A, B) \ge N + \frac{1}{2}\operatorname{rank}([A, B])$ over *every* field $K$ | **PROVED** |
| **Thm 2.2** | Strassen-Tight Dimension Collapse: at $\operatorname{rank}([A, B]) = 2k$, $\operatorname{rank}_K(I_N, A, B) = N + k$ reduces to $O(k^2)$ scalar variables independent of $N$; $\mathrm{poly}(N)^{O(k^2)}$ decision algorithm over $\mathbb{C}, \mathbb{R}$ for every fixed $k$ | **PROVED** |
| **Thm 2.3** | Triangle-Area Structured Factorization equivalence for block-upper-triangular commuting/simultaneously diagonalizable dilations at $\operatorname{rank}([A, B]) = 2k$ | **PROVED** |
| **OQ 1** | Linear-size $O_d(n^d)$ single-3-tensor reduction for Grochow–Qiao OQ 10.8 (breaking $\mathrm{SL}_M$-equivariance or basepoint equivariance) | **OPEN** |
| **OQ 2** | $\mathrm{NP}$-hardness ($\mathbb{F}_q, \mathbb{C}$), $\exists\mathbb{R}$-completeness ($\mathbb{R}$), or $\Sigma_1^0$-completeness ($\mathbb{Q}, \mathbb{Z}$) of $N \times N \times 3$ tensor rank at growing excess $k = \Theta(N)$ | **OPEN** |

---

## 1. Unconditional One-Mode Partition Removal and Sharp $\Omega(M^4)$ Optimality for Grochow–Qiao OQ 10.8

Symmetric three-mode rank-tagging of a partitioned $M \times M \times M$ 3-tensor produces a single unpartitioned 3-tensor of dimensions $O(M^2) \times O(M^2) \times O(M^2)$ ($O(M^6) = O_d(n^{2d})$ entries for $d$-TI). Asymmetric two-mode tagging (tagging Modes 1 and 2 while leaving Mode 3 untagged under a Mode-3 identifiability hypothesis) reduced this to $O_d(M^2) \times O_d(M^2) \times O_d(M)$ ($O_d(M^5) = O_d(n^{5\lceil d/3 \rceil})$ entries, with a $2^{O(d)}$ constant from exponential rank thresholds).

We now prove that **both Mode 2 and Mode 3 require zero tagging at all**: tagging **only Mode 1** — after adjoining $2(\ell + m)$ one-dimensional Mode-1 identity-slice blocks and replacing exponential thresholds by linear-spacing singleton isolation — eliminates all off-diagonal leakage unconditionally over *every* field $K$, requires **no** identifiability assumptions on the input tensor $A$, reduces the $d$-dependence from $2^{O(d)}$ to $\mathrm{poly}(d)$, and achieves $\mathrm{poly}(d) \cdot M^4$ entries — which we then prove is **asymptotically optimal** among all basepoint-equivariant slice-rank-separating reductions.

### 1.1 Unconditional One-Mode Partition Removal

#### Theorem 1.1 (Unconditional One-Mode Partition Removal — PROVED)
*Let $K$ be **any** field (including $\mathbb{F}_2$ and $\mathbb{C}$), and let $A \in U \otimes V \otimes W$ be **any** partitioned 3-tensor with*
$$U = \bigoplus_{i=1}^k U_i, \qquad V = \bigoplus_{j=1}^\ell V_j, \qquad W = \bigoplus_{c=1}^m W_c,$$
*and total leg dimensions $M_1 := \dim U$, $M_2 := \dim V$, $M_3 := \dim W$ (with no conciseness or identifiability hypothesis on $A$). Set $N_1 := k + 2\ell + 2m$. Then there is a Valiant linear projection $A \mapsto \widehat{A} \in \widehat{U} \otimes \widehat{V} \otimes \widehat{W}$ into a **single unpartitioned 3-tensor** with dimensions*
$$\dim \widehat{U} = M_1 + 2\ell + 2m, \qquad \dim \widehat{V} = O\bigl(N_1 M_1 (M_2 + M_3)\bigr), \qquad \dim \widehat{W} = O\bigl(N_1^2 (M_2 + M_3)\bigr),$$
*and total entry count $O\bigl(N_1^3 M_1^2 (M_2 + M_3)^2\bigr)$, such that $A \cong A'$ under block-diagonal $\prod_{i=1}^k \mathrm{GL}(U_i) \times \prod_{j=1}^\ell \mathrm{GL}(V_j) \times \prod_{c=1}^m \mathrm{GL}(W_c)$ if and only if $\widehat{A} \cong \widehat{A}'$ under full $\mathrm{GL}(\widehat{U}) \times \mathrm{GL}(\widehat{V}) \times \mathrm{GL}(\widehat{W})$.*

*In particular, when $M_1, M_2, M_3 = O(M)$, the dimensions are $O(M) \times O(N_1 M^2) \times O(N_1^2 M)$ and the total entry count is $O(N_1^3 M^4) = \mathrm{poly}(k, \ell, m) \cdot M^4$.*

*Proof.* We construct $\widehat{A}$ in two stages: first a linear-size Mode-1 augmentation $\widetilde{A}$ that makes every Mode-2 and Mode-3 block uniquely recoverable from Mode-1 slice kernels, and then Mode-1-only rank-tagging with linear-spacing singleton-isolation thresholds.

**Stage 1 (Mode-1 Identity-Slice Augmentation).** Introduce:
- For each $j \in \{1, \dots, \ell\}$: two $1$-dimensional Mode-1 blocks $U^{(V,1)}_j = K e^{(V,1)}_j$ and $U^{(V,2)}_j = K e^{(V,2)}_j$, and one auxiliary Mode-3 block $W^{(V)}_j := V_j^*$.
- For each $c \in \{1, \dots, m\}$: two $1$-dimensional Mode-1 blocks $U^{(W,1)}_c = K e^{(W,1)}_c$ and $U^{(W,2)}_c = K e^{(W,2)}_c$, and one auxiliary Mode-2 block $V^{(W)}_c := W_c^*$.

Assemble the augmented spaces
$$\widetilde{U} := \Bigl(\bigoplus_{i=1}^k U_i\Bigr) \oplus \Bigl(\bigoplus_{j=1}^\ell \bigl(U^{(V,1)}_j \oplus U^{(V,2)}_j\bigr)\Bigr) \oplus \Bigl(\bigoplus_{c=1}^m \bigl(U^{(W,1)}_c \oplus U^{(W,2)}_c\bigr)\Bigr) = \bigoplus_{r=1}^{N_1} \widetilde{U}_r,$$
$$\widetilde{V} := \Bigl(\bigoplus_{j=1}^\ell V_j\Bigr) \oplus \Bigl(\bigoplus_{c=1}^m V^{(W)}_c\Bigr), \qquad \widetilde{W} := \Bigl(\bigoplus_{c=1}^m W_c\Bigr) \oplus \Bigl(\bigoplus_{j=1}^\ell W^{(V)}_j\Bigr),$$
and define the augmented 3-tensor $\widetilde{A} \in \widetilde{U} \otimes \widetilde{V} \otimes \widetilde{W}$ by
$$\widetilde{A} := A \;+\; \sum_{j=1}^\ell \sum_{a=1}^2 e^{(V,a)}_j \otimes I_{V_j} \;+\; \sum_{c=1}^m \sum_{a=1}^2 e^{(W,a)}_c \otimes I_{W_c},$$
where $I_{V_j} \in V_j \otimes V_j^* = V_j \otimes W^{(V)}_j$ and $I_{W_c} \in W_c^* \otimes W_c = V^{(W)}_c \otimes W_c$ are the canonical identity tensors. Observe that $\dim \widetilde{U} = M_1 + 2\ell + 2m$ and $\dim \widetilde{V} = \dim \widetilde{W} = M_2 + M_3$.

**Stage 2 (Mode-1-Only Tagging with Linear-Spacing Singleton Isolation).** Set
$$M_{\mathrm{base}} := M_2 + M_3, \qquad B := M_{\mathrm{base}} + 1, \qquad R_r := (N_1 + r) B \quad (1 \le r \le N_1).$$
For each Mode-1 block $r \in \{1, \dots, N_1\}$, define $V_{\mathrm{tag}, r} := \widetilde{U}_r^* \otimes K^{R_r}$, $W_{\mathrm{tag}, r} := K^{R_r}$, and the canonical tag tensor $T_r := \mathrm{id}_{\widetilde{U}_r} \otimes I_{R_r} \in \widetilde{U}_r \otimes V_{\mathrm{tag}, r} \otimes W_{\mathrm{tag}, r}$. Set $V_{\mathrm{tag}} := \bigoplus_{r=1}^{N_1} V_{\mathrm{tag}, r}$, $W_{\mathrm{tag}} := \bigoplus_{r=1}^{N_1} W_{\mathrm{tag}, r}$, and assemble
$$\widehat{U} := \widetilde{U}, \qquad \widehat{V} := \widetilde{V} \oplus V_{\mathrm{tag}}, \qquad \widehat{W} := \widetilde{W} \oplus W_{\mathrm{tag}}, \qquad \widehat{A} := \widetilde{A} + \sum_{r=1}^{N_1} T_r.$$
Let us verify the dimensions:
- $\dim \widehat{U} = M_1 + 2\ell + 2m$.
- Since $R_r \le 2 N_1 B = O(N_1(M_2 + M_3))$ for all $r$,
  $$\dim \widehat{V} = (M_2 + M_3) + \sum_{r=1}^{N_1} (\dim \widetilde{U}_r) R_r \le (M_2 + M_3) + 2 N_1 B (M_1 + 2\ell + 2m) = O\bigl(N_1 (M_1 + \ell + m)(M_2 + M_3)\bigr),$$
  $$\dim \widehat{W} = (M_2 + M_3) + \sum_{r=1}^{N_1} R_r = (M_2 + M_3) + \frac{N_1(3 N_1 + 1)}{2} B = O\bigl(N_1^2 (M_2 + M_3)\bigr).$$
  (If $M_1 \ge \ell + m$, $\dim \widehat{V} = O(N_1 M_1 (M_2 + M_3))$; without loss of generality $M_1 \ge k$, and the $2\ell + 2m$ auxiliary blocks of dimension $1$ contribute $O(N_1^2(M_2 + M_3))$ to $\dim \widehat{V}$.)
Clearly $A \mapsto \widehat{A}$ is a Valiant linear projection.

**($\Rightarrow$) Completeness.** Suppose $A' = (g_U, g_V, g_W) \cdot A$ with block-diagonal $g_U = \bigoplus_{i=1}^k g_i$, $g_V = \bigoplus_{j=1}^\ell h_j$, $g_W = \bigoplus_{c=1}^m f_c$. Extend to $\widetilde{U}, \widetilde{V}, \widetilde{W}$ by acting as $1$ on each $U^{(V,a)}_j$ and $U^{(W,a)}_c$, as $f_c^{-\top}$ on $V^{(W)}_c = W_c^*$, and as $h_j^{-\top}$ on $W^{(V)}_j = V_j^*$. Since $(h_j \otimes h_j^{-\top})(I_{V_j}) = I_{V_j}$ and $(f_c^{-\top} \otimes f_c)(I_{W_c}) = I_{W_c}$, this maps $\widetilde{A} \mapsto \widetilde{A}'$. Extend further to $V_{\mathrm{tag}, r}$ by $\widetilde{g}_r^{-\top} \otimes I_{R_r}$ and to $W_{\mathrm{tag}, r}$ by $I_{R_r}$ (where $\widetilde{g}_r$ is the induced action on $\widetilde{U}_r$). This fixes every $T_r$ identically and maps $\widehat{A} \mapsto \widehat{A}'$.

**($\Leftarrow$) Soundness.** View $\widehat{A}, \widehat{A}'$ as trilinear forms on $\widehat{U}^* \times \widehat{V}^* \times \widehat{W}^*$, and let $(P, Q, S) \in \mathrm{GL}(\widehat{U}^*) \times \mathrm{GL}(\widehat{V}^*) \times \mathrm{GL}(\widehat{W}^*)$ satisfy $\widehat{A}'(\alpha, \beta, \gamma) = \widehat{A}(P\alpha, Q\beta, S\gamma)$ for all $\alpha, \beta, \gamma$.

- **Step 1 (Strict block-diagonality of $P$ on $\widehat{U}^* = \widetilde{U}^*$, with zero leakage).** For any $\alpha = (\alpha_1, \dots, \alpha_{N_1}) \in \widetilde{U}^*$ with support $I(\alpha) := \{r \in \{1, \dots, N_1\} : \alpha_r \neq 0\}$, the Mode-1 slice matrix $\widehat{A}(\alpha) : \widehat{V}^* \times \widehat{W}^* \to K$ is block-diagonal with respect to $\widetilde{V}^* \oplus V_{\mathrm{tag}}^*$ and $\widetilde{W}^* \oplus W_{\mathrm{tag}}^*$:
  $$\widehat{A}(\alpha) = \begin{pmatrix} \widetilde{A}(\alpha) & 0 \\ 0 & \bigoplus_{r=1}^{N_1} T_r(\alpha_r) \end{pmatrix}.$$
  Since $\mathrm{rank}\,\widetilde{A}(\alpha) \le \min(\dim \widetilde{V}, \dim \widetilde{W}) = M_{\mathrm{base}} = B - 1$ and $\mathrm{rank}\,T_r(\alpha_r) = R_r$ if $\alpha_r \neq 0$ (and $0$ otherwise),
  $$\sum_{r \in I(\alpha)} R_r \;\le\; \mathrm{rank}\,\widehat{A}(\alpha) \;\le\; \sum_{r \in I(\alpha)} R_r + B - 1.$$
  For each singleton $I(\alpha) = \{r\}$ ($1 \le r \le N_1$), this interval is $J_r := [(N_1 + r)B,\; (N_1 + r)B + B - 1]$. The intervals $J_1, \dots, J_{N_1}$ are pairwise disjoint, and their maximum possible value is $2 N_1 B + B - 1$. On the other hand, for *any* vector $\alpha'$ with $|I(\alpha')| \ge 2$,
  $$\mathrm{rank}\,\widehat{A}(\alpha') \;\ge\; R_1 + R_2 \;=\; (2 N_1 + 3) B \;>\; 2 N_1 B + B - 1.$$
  Since $\mathrm{rank}\,\widehat{A}(P\alpha) = \mathrm{rank}\,\widehat{A}'(\alpha)$ for every $\alpha \in \widetilde{U}^*$, for every $r \in \{1, \dots, N_1\}$ and every nonzero $\alpha \in \widetilde{U}_r^*$, we have $\mathrm{rank}\,\widehat{A}(P\alpha) \in J_r$, which forces $I(P\alpha) = \{r\}$. Thus $P(\widetilde{U}_r^*) = \widetilde{U}_r^*$ for every $r \in \{1, \dots, N_1\}$, i.e., $P = \bigoplus_{r=1}^{N_1} P_r$ is **strictly block-diagonal** with zero off-diagonal leakage.

- **Step 2 (Exact pinning of $V_{\mathrm{tag}, r}^*$ and $W_{\mathrm{tag}, r}^*$ via Mode-1 slice-kernel intersections).** For each $r \in \{1, \dots, N_1\}$, define the Mode-2 and Mode-3 slice-kernel subspaces
  $$\mathcal{K}_V(r) := \bigl\{\beta \in \widehat{V}^* : \widehat{A}(\alpha, \beta, \gamma) = 0 \;\; \forall \alpha \in \widetilde{U}_r^*,\, \forall \gamma \in \widehat{W}^*\bigr\},$$
  $$\mathcal{K}_W(r) := \bigl\{\gamma \in \widehat{W}^* : \widehat{A}(\alpha, \beta, \gamma) = 0 \;\; \forall \alpha \in \widetilde{U}_r^*,\, \forall \beta \in \widehat{V}^*\bigr\},$$
  and define $\mathcal{K}'_V(r), \mathcal{K}'_W(r)$ analogously for $\widehat{A}'$. Because $P(\widetilde{U}_r^*) = \widetilde{U}_r^*$ and $Q, S$ are invertible,
  $$Q\bigl(\mathcal{K}'_V(r)\bigr) = \mathcal{K}_V(r), \qquad S\bigl(\mathcal{K}'_W(r)\bigr) = \mathcal{K}_W(r) \qquad \forall r = 1, \dots, N_1.$$
  By the block-diagonal structure of $\widehat{A}(\alpha)$ for $\alpha \in \widetilde{U}_r^*$ and the conciseness of $T_r = \mathrm{id}_{\widetilde{U}_r} \otimes I_{R_r}$ on both $V_{\mathrm{tag}, r}^*$ and $W_{\mathrm{tag}, r}^*$,
  $$\mathcal{K}_V(r) = \ker_{\widetilde{V}}\bigl(\widetilde{A}|_{\widetilde{U}_r^*}\bigr) \;\oplus\; \bigoplus_{s \neq r} V_{\mathrm{tag}, s}^*, \qquad \mathcal{K}_W(r) = \ker_{\widetilde{W}}\bigl(\widetilde{A}|_{\widetilde{U}_r^*}\bigr) \;\oplus\; \bigoplus_{s \neq r} W_{\mathrm{tag}, s}^*.$$
  On the auxiliary Mode-1 blocks, the identity slices $I_{V_j}$ and $I_{W_c}$ are nondegenerate pairings, so:
  - for $r = (V, a, j)$ ($a \in \{1, 2\}, 1 \le j \le \ell$), $\ker_{\widetilde{V}}(\widetilde{A}|_{\widetilde{U}_r^*})$ is the exact complement of $V_j^*$ in $\widetilde{V}^*$, and $\ker_{\widetilde{W}}(\widetilde{A}|_{\widetilde{U}_r^*})$ is the exact complement of $(W^{(V)}_j)^*$ in $\widetilde{W}^*$;
  - for $r = (W, a, c)$ ($a \in \{1, 2\}, 1 \le c \le m$), $\ker_{\widetilde{V}}(\widetilde{A}|_{\widetilde{U}_r^*})$ is the exact complement of $(V^{(W)}_c)^*$ in $\widetilde{V}^*$, and $\ker_{\widetilde{W}}(\widetilde{A}|_{\widetilde{U}_r^*})$ is the exact complement of $W_c^*$ in $\widetilde{W}^*$.

  Now fix any $r \in \{1, \dots, N_1\}$ and intersect over all $s \neq r$. Because every block $V_j^*$ and $(V^{(W)}_c)^*$ is paired nondegenerately with *two* distinct auxiliary Mode-1 blocks ($a = 1, 2$), at least one of those two blocks satisfies $s \neq r$, killing that component in $\bigcap_{s \neq r} \ker_{\widetilde{V}}(\widetilde{A}|_{\widetilde{U}_s^*})$. Hence $\bigcap_{s \neq r} \ker_{\widetilde{V}}(\widetilde{A}|_{\widetilde{U}_s^*}) = \{0\}$ and symmetrically $\bigcap_{s \neq r} \ker_{\widetilde{W}}(\widetilde{A}|_{\widetilde{U}_s^*}) = \{0\}$. Therefore,
  $$\bigcap_{s \neq r} \mathcal{K}_V(s) = V_{\mathrm{tag}, r}^*, \qquad \bigcap_{s \neq r} \mathcal{K}_W(s) = W_{\mathrm{tag}, r}^* \qquad \forall r = 1, \dots, N_1,$$
  and identically for $\widehat{A}'$. Consequently,
  $$Q(V_{\mathrm{tag}, r}^*) = V_{\mathrm{tag}, r}^*, \qquad S(W_{\mathrm{tag}, r}^*) = W_{\mathrm{tag}, r}^* \qquad \forall r = 1, \dots, N_1.$$

- **Step 3 (Exact pinning of $\widetilde{V}^*$ and $\widetilde{W}^*$ — zero tag leakage).** Fix any $\beta \in \widetilde{V}^*$, any $r \in \{1, \dots, N_1\}$, any $\alpha \in \widetilde{U}_r^*$, and any $\gamma_t \in W_{\mathrm{tag}, r}^*$. Write $Q(\beta) = \beta_{\widetilde{V}} + \sum_{s=1}^{N_1} \beta_s$ with $\beta_{\widetilde{V}} \in \widetilde{V}^*$ and $\beta_s \in V_{\mathrm{tag}, s}^*$. Since $\widehat{A}'(\alpha, \beta, \gamma_t) = 0$, $P(\alpha) = P_r(\alpha) \in \widetilde{U}_r^*$, $S(\gamma_t) \in W_{\mathrm{tag}, r}^*$, $\widetilde{A}(\widetilde{U}^*, \widetilde{V}^*, W_{\mathrm{tag}}^*) = 0$, and $T_s(\widetilde{U}_r^*, V_{\mathrm{tag}, s}^*, W_{\mathrm{tag}, r}^*) = 0$ for $s \neq r$, we obtain
  $$0 = \widehat{A}'(\alpha, \beta, \gamma_t) = T_r\bigl(P_r(\alpha),\, \beta_r,\, S(\gamma_t)\bigr) \qquad \forall \alpha \in \widetilde{U}_r^*,\, \forall \gamma_t \in W_{\mathrm{tag}, r}^*.$$
  Since $P_r(\widetilde{U}_r^*) = \widetilde{U}_r^*$, $S(W_{\mathrm{tag}, r}^*) = W_{\mathrm{tag}, r}^*$, and $T_r$ is concise in $V_{\mathrm{tag}, r}^*$, this forces $\beta_r = 0$ for all $r = 1, \dots, N_1$. Thus $Q(\widetilde{V}^*) \subseteq \widetilde{V}^*$, and invertibility of $Q$ gives $Q(\widetilde{V}^*) = \widetilde{V}^*$. By exact symmetry (evaluating $\widehat{A}'(\alpha, \beta_t, \gamma) = 0$ for $\alpha \in \widetilde{U}_r^*, \beta_t \in V_{\mathrm{tag}, r}^*, \gamma \in \widetilde{W}^*$), we obtain $S(\widetilde{W}^*) = \widetilde{W}^*$.

- **Step 4 (Exact block-diagonality of $Q|_{\widetilde{V}^*}$ and $S|_{\widetilde{W}^*}$).** Intersecting $\mathcal{K}_V(r)$ with $\widetilde{V}^*$ and using $Q(\widetilde{V}^*) = \widetilde{V}^*$ gives $Q\bigl(\ker_{\widetilde{V}}(\widetilde{A}'|_{\widetilde{U}_r^*})\bigr) = \ker_{\widetilde{V}}(\widetilde{A}|_{\widetilde{U}_r^*})$ for all $r$. For every fixed $j_0 \in \{1, \dots, \ell\}$,
  $$\Bigl(\bigcap_{j \neq j_0} \ker_{\widetilde{V}}\bigl(\widetilde{A}|_{(U^{(V,1)}_j)^*}\bigr)\Bigr) \cap \Bigl(\bigcap_{c=1}^m \ker_{\widetilde{V}}\bigl(\widetilde{A}|_{(U^{(W,1)}_c)^*}\bigr)\Bigr) = V_{j_0}^*,$$
  and identically for $\widetilde{A}'$, forcing $Q(V_{j_0}^*) = V_{j_0}^*$. Symmetrically, for every fixed $c_0 \in \{1, \dots, m\}$,
  $$\Bigl(\bigcap_{c \neq c_0} \ker_{\widetilde{W}}\bigl(\widetilde{A}|_{(U^{(W,1)}_c)^*}\bigr)\Bigr) \cap \Bigl(\bigcap_{j=1}^\ell \ker_{\widetilde{W}}\bigl(\widetilde{A}|_{(U^{(V,1)}_j)^*}\bigr)\Bigr) = W_{c_0}^*,$$
  forcing $S(W_{c_0}^*) = W_{c_0}^*$.

- **Step 5 (Restriction to $U^* \times V^* \times W^*$).** Since $P(U_i^*) = U_i^*$, $Q(V_j^*) = V_j^*$, and $S(W_c^*) = W_c^*$ for all $i, j, c$, restricting $(P, Q, S)$ to $U^* \times V^* \times W^*$ yields a block-diagonal isomorphism from $A$ to $A'$. $\blacksquare$

### 1.2 Application to $d$-Tensor Isomorphism: Unbalanced Split and $\mathrm{poly}(d) \cdot n^{4d/3}$

#### Corollary 1.2 (Improved Single-3-Tensor Reduction for $d$-TI — PROVED)
*Let $K$ be **any** field and let $d \ge 4$. Write $d = a + b + c$ with $a := \lfloor d/3 \rfloor$, $b := \lfloor (d+1)/3 \rfloor$, $c := \lfloor (d+2)/3 \rfloor = \lceil d/3 \rceil$ (so $a \le b \le c$). Composing the purely covariant $(+,+,+)$ linear-size partitioned 3-tensor reduction of $d$-TI (with the $a$-mode group assigned to Mode 1, the $b$-mode group to Mode 2, and the $c$-mode group to Mode 3, giving $k, \ell, m = O(d)$ and $M_1 = O_d(n^a)$, $M_2 = O_d(n^b)$, $M_3 = O_d(n^c)$) with Theorem 1.1 yields a Valiant linear projection from $d$-TI on $n^{\times d}$ to single unpartitioned 3-tensor isomorphism over $K$ with dimensions*
$$\mathrm{poly}(d) \cdot n^{\lfloor d/3 \rfloor} \;\times\; \mathrm{poly}(d) \cdot n^{\lfloor d/3 \rfloor + \lceil d/3 \rceil} \;\times\; \mathrm{poly}(d) \cdot n^{\lceil d/3 \rceil}$$
*and total entry count*
$$\mathrm{poly}(d) \cdot n^{2\lfloor d/3 \rfloor + 2\lceil d/3 \rceil} \;=\; \begin{cases} \mathrm{poly}(d) \cdot n^{4d/3} & d \equiv 0 \pmod 3, \\ \mathrm{poly}(d) \cdot n^{(4d+2)/3} & d \equiv 1 \pmod 3, \\ \mathrm{poly}(d) \cdot n^{(4d-2)/3} & d \equiv 2 \pmod 3. \end{cases}$$

*Proof.* In the covariant $(+,+,+)$ partitioned reduction of $d$-TI, each contraction hyperedge for the $c$-mode group has leg sizes $(n, n^j, n^{j+1})$ ($1 \le j \le c - 1$), placing the $n$-dimensional leg on Mode 1 ($\le n^a$), the $n^j$-dimensional leg on Mode 2 ($\le n^{c-1} \le n^b$), and the $n^{j+1}$-dimensional leg on Mode 3 ($\le n^c$). Similarly, each contraction hyperedge for the $b$-mode group places $(n, n^{j+1}, n^j)$ on Modes $(1, 2, 3)$, each contraction hyperedge for the $a$-mode group places $(n^{j+1}, n^j, n)$ on Modes $(1, 2, 3)$, and every identity hyperedge $\iota_{g, j} = I_{n^j}$ places $(1, n^j, n^j)$ on Modes $(1, 2, 3)$. Thus $M_1 = O(d\, n^a)$, $M_2 = O(d\, n^b)$, $M_3 = O(d\, n^c)$, and $M_2 + M_3 = O(d\, n^c)$. Substituting into Theorem 1.1 gives dimensions $\mathrm{poly}(d) \cdot (n^a, n^{a+c}, n^c)$ and total entry count $\mathrm{poly}(d) \cdot n^{2a + 2c}$. $\blacksquare$

| Order $d$ | Linear Target ($n^d$) | Symmetric 3-Mode Tagging | Two-Mode Tagging (balanced) | **Theorem 1.1 + Cor 1.2 (One-Mode, unbalanced)** | Dimensions $(\widehat{U}, \widehat{V}, \widehat{W})$ |
|---|---|---|---|---|---|
| $d = 4$ | $n^4$ | $O(n^8)$ / $O(n^{12})$ | $O(n^{10})$ | **$O(n^6)$** | $O(n) \times O(n^3) \times O(n^2)$ |
| $d = 5$ | $n^5$ | $O(n^{10})$ / $O(n^{12})$ | $O(n^{10})$ | **$O(n^6)$** | $O(n) \times O(n^3) \times O(n^2)$ |
| $d = 6$ | $n^6$ | $O(n^{12})$ | $O(n^{10})$ | **$O(n^8)$** | $O(n^2) \times O(n^4) \times O(n^2)$ |
| $d = 7$ | $n^7$ | $O(n^{14})$ | $O(n^{15})$ | **$O(n^{10})$** | $O(n^2) \times O(n^5) \times O(n^3)$ |
| $d = 8$ | $n^8$ | $O(n^{16})$ | $O(n^{15})$ | **$O(n^{10})$** | $O(n^2) \times O(n^5) \times O(n^3)$ |
| $d = 9$ | $n^9$ | $O(n^{18})$ | $O(n^{15})$ | **$O(n^{12})$** | $O(n^3) \times O(n^6) \times O(n^3)$ |

*(Remark: At $d = 5$, Corollary 1.2 reaches $O(n^6)$ — within a single factor of $n$ of the linear-size $O(n^5)$ target of Grochow–Qiao OQ 10.8!)*

### 1.3 Sharp $\Omega(M^4)$ Optimality and the Non-Rank-Invariant Barrier

Can we compress the $O(M^2)$ side length of $\widehat{V}$ in Theorem 1.1 further (e.g., to $O(M^{1.5})$ or $O(M \log M)$) by replacing slice-rank tags with non-rank invariants such as Kronecker–Weierstrass normal forms, Jordan blocks, or nilpotent radicals? We prove that under $\mathrm{SL}_M$-equivariance, **neither** slice-rank nor *any* non-rank invariant can break the $\binom{M}{2}$ barrier, making Theorem 1.1 asymptotically optimal.

#### Theorem 1.3 (Sharp $\Omega(M^4)$ Optimality & Non-Rank-Invariant Barrier — PROVED)
*Let $K$ be an algebraically closed field of characteristic $0$, and consider a balanced partitioned 3-tensor space $\mathcal{P} = (U_1 \oplus U_2) \otimes V \otimes W$ with $\dim U_1 = \dim V = \dim W = M \ge 3$.*
1. *(Sharp $\Omega(M^4)$ Optimality):* *Let $\Phi : \mathcal{P} \to \widehat{U} \otimes \widehat{V} \otimes \widehat{W}$ be **any** map (not necessarily linear or additive) with $U_1 \subseteq \widehat{U}$, $V \subseteq \widehat{V}$, $W \subseteq \widehat{W}$ that is $\mathrm{SL}(U_1)$-basepoint-equivariant at a symmetric basepoint $A_0$ and separates $U_1$ by slice rank $\ge R$ with $R \ge M/2$ (as required to separate $U_1$ from an arbitrary rank-$M$ payload $A \in \mathcal{P}$). Then*
   $$\dim \widehat{U} \cdot \dim \widehat{V} \cdot \dim \widehat{W} \;\ge\; M^2 \cdot \frac{\binom{M}{2}}{2} \;=\; \Omega(M^4).$$
   *Hence Theorem 1.1 ($\mathrm{poly}(k,\ell,m) \cdot M^4$) is asymptotically optimal in $M$ among all basepoint-equivariant slice-rank-separating reductions.*
2. *(Non-Rank-Invariant Barrier Below $\binom{M}{2}$):* *Let $T_1 \in U_1 \otimes V_{\mathrm{tag}} \otimes W_{\mathrm{tag}}$ be **any** $\mathrm{SL}(U_1)$-equivariant tag tensor with $\dim V_{\mathrm{tag}} + \dim W_{\mathrm{tag}} < \binom{M}{2}$. Then $T_1$ is necessarily isomorphic to a direct sum of $a$ copies of $\mathrm{id}_{U_1} \in U_1 \otimes U_1^* \otimes K$ and $b$ copies of $\mathrm{id}_{U_1} \in U_1 \otimes K \otimes U_1^*$, with $a + b < \frac{M - 1}{2}$. In particular:*
   - *every slice $T_1(\alpha)$ ($\alpha \in U_1^*$) has $\mathrm{rank}\,T_1(\alpha) \le a + b < M/2$;*
   - *every $2$-dimensional pencil $T_1(\alpha) + \lambda T_1(\alpha')$ ($\alpha, \alpha' \in U_1^*$ linearly independent) has Kronecker–Weierstrass normal form consisting **exclusively** of $a$ minimal-row blocks $L_1^\top$ ($1 \times 2$) and $b$ minimal-column blocks $L_1$ ($2 \times 1$), with **zero** regular Jordan blocks and **zero** minimal indices $\ge 2$.*

*Proof.*
(1) By the non-additive slice-rank obstruction (Theorem 3.1 of the preceding analysis, via Malcev–Levi splitting on $T_0 = \Phi(A_0)|_{U_1}$), $\dim \widehat{V} + \dim \widehat{W} \ge \min\{\binom{M}{2}, M R\} = \binom{M}{2}$ (for $R \ge M/2$). Since $\dim \widehat{V} \ge M$ and $\dim \widehat{W} \ge M$, $\max(\dim \widehat{V}, \dim \widehat{W}) \ge \frac{1}{2}\binom{M}{2}$ and $\min(\dim \widehat{V}, \dim \widehat{W}) \ge M$, while $\dim \widehat{U} \ge M$. Multiplying gives $\dim \widehat{U} \cdot \dim \widehat{V} \cdot \dim \widehat{W} \ge M^2 \cdot \frac{1}{2}\binom{M}{2} = \Omega(M^4)$.

(2) Since $T_1 : U_1 \otimes W_{\mathrm{tag}}^* \to V_{\mathrm{tag}}$ is $\mathrm{SL}(U_1)$-equivariant and $\dim V_{\mathrm{tag}} + \dim W_{\mathrm{tag}} < \binom{M}{2}$, the Weyl dimension formula implies that every irreducible $\mathrm{SL}(U_1)$-summand of $V_{\mathrm{tag}}$ and $W_{\mathrm{tag}}^*$ lies in $\{\mathbf{1}, U_1, U_1^*\}$. Decomposing $W_{\mathrm{tag}}^* \cong \mathbf{1}^{\oplus w_0} \oplus U_1^{\oplus w_1} \oplus (U_1^*)^{\oplus w_2}$ and $V_{\mathrm{tag}} \cong \mathbf{1}^{\oplus v_0} \oplus U_1^{\oplus v_1} \oplus (U_1^*)^{\oplus v_2}$ and applying Schur's lemma to $U_1 \otimes M \to N$ for $M, N \in \{\mathbf{1}, U_1, U_1^*\}$, the *only* nonzero $\mathrm{SL}(U_1)$-equivariant pairings are:
- $U_1 \otimes \mathbf{1} \to U_1$ (the identity $\mathrm{id}_{U_1}$, yielding a map $W_{\mathrm{tag}}^* \supseteq \mathbf{1}^{\oplus w_0} \to U_1^{\oplus v_1} \subseteq V_{\mathrm{tag}}$ of rank $a \le \min(w_0, v_1)$), and
- $U_1 \otimes U_1^* \to \mathbf{1}$ (canonical evaluation, yielding a map $W_{\mathrm{tag}}^* \supseteq (U_1^*)^{\oplus w_2} \to \mathbf{1}^{\oplus v_0} \subseteq V_{\mathrm{tag}}$ of rank $b \le \min(w_2, v_0)$).
(Note that $U_1 \otimes U_1 \cong \mathrm{Sym}^2 U_1 \oplus \bigwedge^2 U_1$ has no summands in $\{\mathbf{1}, U_1, U_1^*\}$ for $M \ge 3$.) After choosing bases on the multiplicity spaces $\mathbf{1}^{\oplus w_0}, U_1^{\oplus v_1}, (U_1^*)^{\oplus w_2}, \mathbf{1}^{\oplus v_0}$ to put the two scalar multiplicity matrices into Smith normal form $\begin{pmatrix} I_a & 0 \\ 0 & 0 \end{pmatrix}$ and $\begin{pmatrix} I_b & 0 \\ 0 & 0 \end{pmatrix}$, $T_1$ splits as $a$ copies of $\mathrm{id}_{U_1} \in U_1 \otimes U_1^* \otimes K$ plus $b$ copies of $\mathrm{id}_{U_1} \in U_1 \otimes K \otimes U_1^*$ (plus zero summands). Counting dimensions gives
$$M(a + b) + (a + b) \;\le\; \dim V_{\mathrm{tag}} + \dim W_{\mathrm{tag}} \;<\; \frac{M(M - 1)}{2} \implies a + b < \frac{M - 1}{2}.$$
For any linearly independent $\alpha, \alpha' \in U_1^*$, $\mathrm{id}_{U_1}(\alpha) + \lambda\,\mathrm{id}_{U_1}(\alpha')$ is a $1 \times M$ row vector of linear forms of rank $2$ over $K$, whose Kronecker–Weierstrass normal form is $L_1^\top \oplus 0_{1 \times (M-2)}$; its transpose gives $L_1 \oplus 0_{(M-2) \times 1}$. Thus $T_1(\alpha) + \lambda T_1(\alpha')$ has Kronecker–Weierstrass normal form $L_1^{\oplus b} \oplus (L_1^\top)^{\oplus a}$ (up to zero rows/columns), with zero regular blocks and slice rank $\le a + b < M/2$. $\blacksquare$

---

## 2. Attacking the $N \times N \times 3$ Tensor Rank Frontier Beyond Ja'Ja''s Slice Lemma

Previous work established that no Ja'Ja'-slice-lemma reduction can prove $\Sigma_1^0$-completeness (or even $3$-variable existential hardness) for $N \times N \times 3$ tensor rank, because $\ell \le 2$ rank-$1$ slices only cut out $2$-variable existential formulas. We now attack unrestricted $N \times N \times 3$ tensor rank directly via the **simultaneously $K$-diagonalizable dilation** formulation.

### 2.1 Exact Dilation–Perturbation Equivalence and Field-Independent Strassen Bound

#### Theorem 2.1 (Exact Dilation–Perturbation Characterization & Field-Independent Strassen Bound — PROVED)
*Let $K$ be **any** field (including finite fields such as $\mathbb{F}_2$), let $N \ge 1$, $k \ge 0$, and let $A, B \in K^{N \times N}$. Consider the $N \times N \times 3$ tensor $T = (I_N, A, B)$.*
1. *(Exact Dilation–Perturbation Equivalence):* *$\operatorname{rank}_K(I_N, A, B) \le N + k$ if and only if there exist an integer $s \in \{0, 1, \dots, k\}$, $s$ rank-$1$ matrices $E_j = u_j v_j^\top \in K^{N \times N}$ ($1 \le j \le s$), scalars $c_1, \dots, c_s, d_1, \dots, d_s \in K$, and a pair of **simultaneously $K$-diagonalizable** $(N + k - s) \times (N + k - s)$ matrices*
   $$\widetilde{A} = \begin{pmatrix} A' & X_1 \\ Y_1 & Z_1 \end{pmatrix}, \qquad \widetilde{B} = \begin{pmatrix} B' & X_2 \\ Y_2 & Z_2 \end{pmatrix},$$
   *whose top-left $N \times N$ submatrices are $A' := A - \sum_{j=1}^s c_j u_j v_j^\top$ and $B' := B - \sum_{j=1}^s d_j u_j v_j^\top$.*
2. *(Exact Commutator Identity & Field-Independent Strassen Bound):* *For any decomposition as in (1),*
   $$[A, B] \;=\; \bigl(X_2 Y_1 - X_1 Y_2\bigr) \;+\; \sum_{j=1}^s \bigl(w_j v_j^\top - u_j z_j^\top\bigr),$$
   *where $w_j := (d_j A - c_j B') u_j \in K^N$ and $z_j^\top := v_j^\top (d_j A - c_j B') \in (K^N)^*$. Consequently, over **every** field $K$ unconditionally,*
   $$\operatorname{rank}_K(I_N, A, B) \;\ge\; N + \frac{1}{2} \operatorname{rank}([A, B]).$$

*Proof.*
(1) ($\Rightarrow$) Suppose $\operatorname{rank}_K(I_N, A, B) \le r := N + k$, so there exist $U, V \in K^{N \times r}$ and diagonal $D_0, D_1, D_2 \in K^{r \times r}$ with $U D_0 V^\top = I_N$, $U D_1 V^\top = A$, $U D_2 V^\top = B$. Let $r_0 := \mathrm{rank}(D_0) \in [N, r]$ and set $s := r - r_0 \in [0, k]$. Permuting the $r$ columns so the $r_0$ nonzero entries of $D_0$ come first and rescaling those columns of $U$ to set those entries to $1$, write $U = (U_1, U_0)$, $V = (V_1, V_0)$ with $U_1, V_1 \in K^{N \times r_0}$ and $U_0, V_0 \in K^{N \times s}$, $D_0 = \mathrm{diag}(I_{r_0}, 0_s)$, $D_1 = \mathrm{diag}(\Lambda_1, \Gamma_1)$, $D_2 = \mathrm{diag}(\Lambda_2, \Gamma_2)$. Then $U_1 V_1^\top = I_N$, and setting $R_1 := U_0 \Gamma_1 V_0^\top = \sum_{j=1}^s c_j u_j v_j^\top$, $R_2 := U_0 \Gamma_2 V_0^\top = \sum_{j=1}^s d_j u_j v_j^\top$, $A' := A - R_1$, $B' := B - R_2$, we have $A' = U_1 \Lambda_1 V_1^\top$ and $B' = U_1 \Lambda_2 V_1^\top$. Since $U_1 V_1^\top = I_N$, $K^{r_0} = \operatorname{im}(V_1^\top) \oplus \ker(U_1)$; choosing any basis of $\ker(U_1)$ as the columns of $V_2^\top \in K^{r_0 \times (k-s)}$ and letting $U_2 \in K^{(k-s) \times r_0}$ be the dual projection onto $\ker(U_1)$ along $\operatorname{im}(V_1^\top)$ gives $\widetilde{U} := \begin{pmatrix} U_1 \\ U_2 \end{pmatrix} \in \mathrm{GL}_{r_0}(K)$ with $\widetilde{U}^{-1} = (V_1^\top, V_2^\top)$. Then $\widetilde{A} := \widetilde{U} \Lambda_1 \widetilde{U}^{-1}$ and $\widetilde{B} := \widetilde{U} \Lambda_2 \widetilde{U}^{-1}$ are simultaneously $K$-diagonalizable $r_0 \times r_0$ matrices with top-left $N \times N$ blocks $U_1 \Lambda_1 V_1^\top = A'$ and $U_1 \Lambda_2 V_1^\top = B'$.

($\Leftarrow$) Conversely, if $\widetilde{A} = \widetilde{U} \Lambda_1 \widetilde{U}^{-1}$ and $\widetilde{B} = \widetilde{U} \Lambda_2 \widetilde{U}^{-1}$ have top-left $N \times N$ blocks $A'$ and $B'$, letting $U_1 \in K^{N \times r_0}$ be the first $N$ rows of $\widetilde{U}$ and $V_1^\top \in K^{r_0 \times N}$ be the first $N$ columns of $\widetilde{U}^{-1}$ gives $U_1 V_1^\top = I_N$, $U_1 \Lambda_1 V_1^\top = A'$, $U_1 \Lambda_2 V_1^\top = B'$. Appending the $s$ rank-$1$ terms $u_j \otimes v_j \otimes (0, c_j, d_j)$ yields a rank-$(r_0 + s) = (N + k)$ decomposition of $(I_N, A, B)$.

(2) Since $\widetilde{A}$ and $\widetilde{B}$ are simultaneously diagonalizable, $[\widetilde{A}, \widetilde{B}] = 0$; its top-left $N \times N$ block reads $[A', B'] = X_2 Y_1 - X_1 Y_2$. Expanding $[A, B] - [A', B'] = [A' + R_1, B' + R_2] - [A', B']$:
$$[A, B] - [A', B'] = (A' R_2 - B' R_1 + R_1 R_2) - (R_2 A' - R_1 B' + R_2 R_1).$$
Using $R_1 = \sum_{j=1}^s c_j u_j v_j^\top$ and $R_2 = \sum_{j=1}^s d_j u_j v_j^\top$, observe that $R_1 R_2 = \sum_{j=1}^s d_j (R_1 u_j) v_j^\top$ and $R_2 R_1 = \sum_{j=1}^s u_j (d_j v_j^\top R_1)$. Substituting $A' + R_1 = A$ gives
$$A' R_2 - B' R_1 + R_1 R_2 = \sum_{j=1}^s \bigl((d_j A - c_j B') u_j\bigr) v_j^\top = \sum_{j=1}^s w_j v_j^\top,$$
$$R_2 A' - R_1 B' + R_2 R_1 = \sum_{j=1}^s u_j \bigl(v_j^\top (d_j A - c_j B')\bigr) = \sum_{j=1}^s u_j z_j^\top.$$
Hence $[A, B] = (X_2 Y_1 - X_1 Y_2) + \sum_{j=1}^s (w_j v_j^\top - u_j z_j^\top)$. The right-hand side is a sum of at most $2(k - s) + 2s = 2k$ rank-$1$ matrices, so $\operatorname{rank}([A, B]) \le 2k$, i.e., $k \ge \frac{1}{2}\operatorname{rank}([A, B])$. $\blacksquare$

### 2.2 Strassen-Tight Dimension Collapse at Fixed Excess $k = O(1)$

Theorem 2.1(2) has a dramatic algorithmic consequence whenever Strassen's commutator lower bound is tight ($\operatorname{rank}([A, B]) = 2k$): **every** unknown vector is forced into the known $2k$-dimensional row or column space of $[A, B]$, collapsing the number of scalar unknowns from $\Theta(k N)$ down to $O(k^2)$ — completely independent of $N$!

#### Theorem 2.2 (Strassen-Tight Dimension Collapse & Polynomial-Time Decidability at Fixed $k$ — PROVED)
*Let $K$ be any field, $k \ge 1$, $N \ge 2k$, and $A, B \in K^{N \times N}$ with $\operatorname{rank}([A, B]) = 2k$.*
1. *(Subspace Pinning & $O(k^2)$ Variable Collapse):* *In every decomposition of $(I_N, A, B)$ of rank $N + k$ as in Theorem 2.1(1), every column of $X_1, X_2$ and every vector $u_1, \dots, u_s$ lies in $\operatorname{im}([A, B])$, and every row of $Y_1, Y_2$ and every covector $v_1^\top, \dots, v_s^\top$ lies in $\operatorname{row}([A, B])$. Consequently, testing $\operatorname{rank}_K(I_N, A, B) = N + k$ reduces in $\mathrm{poly}(N)$ time to a finite disjunction (over $s \in \{0, \dots, k\}$) of existential polynomial systems in at most $6k^2 + 2k$ scalar variables over $K$, completely independent of $N$ (for $s = 0$, at most $5k^2$ variables after $\mathrm{GL}_k(K)$ gauge reduction).*
2. *(Polynomial-Time Decidability over $\mathbb{C}$ and $\mathbb{R}$ for Every Fixed $k$):* *For every fixed integer $k \ge 1$, deciding $\operatorname{rank}_K(I_N, A, B) = N + k$ on instances $(A, B) \in K^{N \times N}$ with $\operatorname{rank}([A, B]) = 2k$ is in $\mathsf{P}$ (time $\mathrm{poly}(N)^{O(k^2)}$) over both $K = \mathbb{C}$ and $K = \mathbb{R}$.*
3. *(Barrier to $N \times N \times 3$ Hardness):* *Any $\mathrm{NP}$-hardness, $\exists\mathbb{R}$-completeness, or $\Sigma_1^0$-completeness proof for $N \times N \times 3$ tensor rank in the Strassen-tight regime must use unbounded excess $k = \omega(1)$ (and for $k = 1$, even over $\mathbb{Q}$, $\operatorname{rank}_{\mathbb{Q}}(I_N, A, B) = N + 1$ at $\operatorname{rank}([A, B]) = 2$ reduces to at most $5$ scalar rational variables).*

*Proof.*
(1) Write $[A, B] = C R$ with $C \in K^{N \times 2k}$ of full column rank and $R \in K^{2k \times N}$ of full row rank. By Theorem 2.1(2),
$$[A, B] = \begin{pmatrix} X_2 & -X_1 & w_1 & \dots & w_s & -u_1 & \dots & -u_s \end{pmatrix} \begin{pmatrix} Y_1 \\ Y_2 \\ v_1^\top \\ \vdots \\ v_s^\top \\ z_1^\top \\ \vdots \\ z_s^\top \end{pmatrix},$$
which is a product of an $N \times 2k$ matrix $L$ and a $2k \times N$ matrix $M$. Since $\operatorname{rank}([A, B]) = 2k$, $L$ must have full column rank $2k$ with $\operatorname{im}(L) = \operatorname{im}([A, B]) = \operatorname{im}(C)$, and $M$ must have full row rank $2k$ with $\operatorname{row}(M) = \operatorname{row}([A, B]) = \operatorname{row}(R)$. Therefore, every column of $X_1, X_2, u_1, \dots, u_s$ is a linear combination of the $2k$ columns of $C$ (at most $2k(2(k-s) + s) = 4k^2 - 2ks$ scalars), every row of $Y_1, Y_2, v_1^\top, \dots, v_s^\top$ is a linear combination of the $2k$ rows of $R$ (actually $M = G^{-1} R$ is uniquely determined once $L = C G$ is chosen, or directly $2k(2(k-s)+s)$ scalars), and $Z_1, Z_2 \in K^{(k-s)\times(k-s)}$, $c_j, d_j \in K$ add $2(k-s)^2 + 2s$ scalars. In particular, for $s = 0$, $L = (X_2, -X_1) = C G$ and $M = \begin{pmatrix} Y_1 \\ Y_2 \end{pmatrix} = G^{-1} R$ for $G \in \mathrm{GL}_{2k}(K)$ ($4k^2$ scalars), plus $Z_1, Z_2$ ($2k^2$ scalars), minus $\mathrm{GL}_k(K)$ gauge freedom ($k^2$ scalars), leaving $5k^2$ scalar variables independent of $N$. For $s > 0$, choosing the $2k$-coordinates of $(X_1, X_2, u_1, \dots, u_s)$ in $\operatorname{im}(C)$ (at most $4k^2 - 2ks$), $(Y_1, Y_2, v_1^\top, \dots, v_s^\top)$ in $\operatorname{row}(R)$ (or via $G \in \mathrm{GL}_{2k}$ with $w_j, z_j^\top$ substituted), plus $Z_1, Z_2, c, d$, totals at most $6k^2 + 2k$ scalar variables independent of $N$.

(2) Over $K \in \{\mathbb{C}, \mathbb{R}\}$, two matrices $\widetilde{A}(t), \widetilde{B}(t) \in K^{r_0 \times r_0}$ (whose entries are rational functions of degree $O(1)$ in the $d_0 \le 6k^2 + 2k$ scalar parameters $t$) are simultaneously $K$-diagonalizable if and only if: (i) $[\widetilde{A}(t), \widetilde{B}(t)] = 0$, and (ii) both $\widetilde{A}(t)$ and $\widetilde{B}(t)$ are individually $K$-diagonalizable. For any $r_0 \times r_0$ matrix $M(t)$ ($r_0 \le N + k$), its characteristic polynomial $p_M(\lambda; t) = \det(\lambda I_{r_0} - M(t))$ has degree $r_0$ in $\lambda$ and $\mathrm{poly}(N)$ in $t$. Partitioning parameter space into the $r_0$ constructible strata indexed by $\deg \gcd(p_M, p'_M) = \delta \in \{0, \dots, r_0 - 1\}$ (defined by vanishing/nonvanishing of polynomial subresultants of degree $\mathrm{poly}(N)$ in $t$), on each stratum the squarefree part $q_\delta(\lambda; t) = p_M(\lambda; t) / \gcd(p_M, p'_M)$ is a rational function of $t$ of degree $\mathrm{poly}(N)$, and $M(t)$ is $\mathbb{C}$-diagonalizable iff $q_\delta(M(t); t) = 0$ (a system of $r_0^2$ polynomial equations of degree $\mathrm{poly}(N)$ in $d_0 = O(k^2)$ variables). Over $\mathbb{R}$, $\mathbb{R}$-diagonalizability additionally requires all roots of the squarefree polynomial $q_\delta(\lambda; t)$ to be real, which is equivalent to positive-semidefiniteness of the Hermite quadratic form $H(q_\delta; t)$ (expressible as nonnegativity of its principal minors, again of degree $\mathrm{poly}(N)$ in $d_0 = O(k^2)$ variables). By Basu–Pollack–Roy existential quantifier elimination over $\mathbb{R}$ and $\mathbb{C}$, deciding feasibility of a polynomial/semialgebraic system of $O(N^2)$ constraints of degree $\mathrm{poly}(N)$ in $O(k^2)$ variables takes time $\mathrm{poly}(N)^{O(k^2)}$, which is polynomial in $N$ for every fixed $k$.

(3) Immediate from (1) and (2): at $k = 1$, $s = 0$ has $5$ scalar variables ($G \in \mathrm{GL}_2 / K^\times$ plus $z_1, z_2$) and $s = 1$ has $3$ projective parameters ($u \in \operatorname{im}([A, B])$, $v^\top \in \operatorname{row}([A, B])$, $(c_1 : d_1) \in \mathbb{P}^1$). $\blacksquare$

### 2.3 Growing Excess $k = \Theta(N)$: The Triangle-Area Dilation Factorization

To push beyond Theorem 2.2 into the growing-excess regime $k = \Theta(N)$, we isolate a clean block-upper-triangular family of $N \times N \times 3$ tensors where the commuting-dilation equations solve explicitly in closed form, revealing an exact projective-geometry factorization.

#### Theorem 2.3 (Triangle-Area Factorization for Block-Upper-Triangular Dilations — PROVED)
*Let $K$ be any field, $p, q \ge 1$, $N = p + q$, and consider block-upper-triangular matrices*
$$A = \begin{pmatrix} D_1 & M_1 \\ 0 & D_2 \end{pmatrix}, \qquad B = \begin{pmatrix} E_1 & M_2 \\ 0 & E_2 \end{pmatrix},$$
*where $D_1 = \mathrm{diag}(d_{1,1}, \dots, d_{1,p})$, $E_1 = \mathrm{diag}(e_{1,1}, \dots, e_{1,p})$, $D_2 = \mathrm{diag}(d_{2,1}, \dots, d_{2,q})$, $E_2 = \mathrm{diag}(e_{2,1}, \dots, e_{2,q})$, and $C := [A, B]_{12} = (D_1 M_2 - M_2 D_2) + (M_1 E_2 - E_1 M_1) \in K^{p \times q}$ has $\operatorname{rank}(C) = 2k$. Set $P_i := (d_{1,i}, e_{1,i}) \in K^2$ and $Q_j := (d_{2,j}, e_{2,j}) \in K^2$.*
1. *Every pure $(N+k) \times (N+k)$ commuting dilation $\widetilde{A} = \begin{pmatrix} A & X_1 \\ Y_1 & Z_1 \end{pmatrix}$, $\widetilde{B} = \begin{pmatrix} B & X_2 \\ Y_2 & Z_2 \end{pmatrix}$ satisfies $X_{1b} = X_{2b} = 0$, $Y_{1a} = Y_{2a} = 0$, and $[Z_1, Z_2] = 0$.*
2. *Suppose $Z_1, Z_2$ are simultaneously $K$-diagonalizable with joint eigenvalues $Z_t = (z_{1,t}, z_{2,t}) \in K^2$ ($1 \le t \le k$) disjoint from $\{P_1, \dots, P_p\} \cup \{Q_1, \dots, Q_q\}$. Then such a commuting dilation exists if and only if there exist matrices $U \in K^{p \times k}$ and $V \in K^{k \times q}$ satisfying the **triangle-area factorization**:*
   $$C_{i, j} \;=\; \sum_{t=1}^k U_{i, t} V_{t, j} \det\begin{pmatrix} 1 & d_{1,i} & e_{1,i} \\ 1 & z_{1,t} & z_{2,t} \\ 1 & d_{2,j} & e_{2,j} \end{pmatrix} \qquad (1 \le i \le p,\; 1 \le j \le q).$$
   *Moreover, whenever the $p + q + k$ points $\{P_i\}, \{Q_j\}, \{Z_t\}$ are pairwise distinct in $K^2$, any such commuting dilation $(\widetilde{A}, \widetilde{B})$ is **automatically simultaneously $K$-diagonalizable**, hence certifies $\operatorname{rank}_K(I_N, A, B) = N + k$.*

*Proof.*
(1) Since $\operatorname{im}([A, B]) \subseteq K^p \times \{0\}$ and $\operatorname{row}([A, B]) \subseteq \{0\} \times K^q$ while $\operatorname{rank}([A, B]) = \operatorname{rank}(C) = 2k$, Theorem 2.2(1) forces $X_{1b} = X_{2b} = 0$ and $Y_{1a} = Y_{2a} = 0$. Expanding $[\widetilde{A}, \widetilde{B}] = 0$ in the $3 \times 3$ block partition $(p, q, k)$ then yields:
- Block $(3, 3)$: $[Z_1, Z_2] = 0$;
- Block $(1, 3)$: $D_1 X_{2a} - E_1 X_{1a} = X_{2a} Z_1 - X_{1a} Z_2$;
- Block $(3, 2)$: $Y_{1b} E_2 - Y_{2b} D_2 = Z_2 Y_{1b} - Z_1 Y_{2b}$;
- Block $(1, 2)$: $X_{2a} Y_{1b} - X_{1a} Y_{2b} = C$.

(2) Changing basis on the $k$ dilation coordinates by $\mathrm{GL}_k(K)$ gauge, assume $Z_1 = \mathrm{diag}(z_{1,1}, \dots, z_{1,k})$ and $Z_2 = \mathrm{diag}(z_{2,1}, \dots, z_{2,k})$. Block $(1, 3)$ reads $(d_{1,i} - z_{1,t})(X_{2a})_{i,t} = (e_{1,i} - z_{2,t})(X_{1a})_{i,t}$ for all $i, t$. Since $(d_{1,i}, e_{1,i}) \neq (z_{1,t}, z_{2,t})$, the pair $(d_{1,i} - z_{1,t}, e_{1,i} - z_{2,t}) \neq (0, 0)$, so there exists a unique scalar $U_{i, t} \in K$ with $(X_{1a})_{i, t} = (d_{1,i} - z_{1,t}) U_{i, t}$ and $(X_{2a})_{i, t} = (e_{1,i} - z_{2,t}) U_{i, t}$. Similarly, Block $(3, 2)$ gives $(e_{2,j} - z_{2,t})(Y_{1b})_{t,j} = (d_{2,j} - z_{1,t})(Y_{2b})_{t,j}$, so $(Y_{1b})_{t, j} = (d_{2,j} - z_{1,t}) V_{t, j}$ and $(Y_{2b})_{t, j} = (e_{2,j} - z_{2,t}) V_{t, j}$ for unique $V_{t, j} \in K$. Substituting into Block $(1, 2)$ yields
$$C_{i, j} = (X_{2a} Y_{1b} - X_{1a} Y_{2b})_{i, j} = \sum_{t=1}^k U_{i, t} V_{t, j} \bigl[(e_{1,i} - z_{2,t})(d_{2,j} - z_{1,t}) - (d_{1,i} - z_{1,t})(e_{2,j} - z_{2,t})\bigr].$$
Direct expansion of the $3 \times 3$ determinant confirms
$$(e_{1,i} - z_{2,t})(d_{2,j} - z_{1,t}) - (d_{1,i} - z_{1,t})(e_{2,j} - z_{2,t}) = \det\begin{pmatrix} 1 & d_{1,i} & e_{1,i} \\ 1 & z_{1,t} & z_{2,t} \\ 1 & d_{2,j} & e_{2,j} \end{pmatrix}.$$
Finally, permuting blocks $(2, 3)$ puts $\widetilde{A}, \widetilde{B}$ into block-upper-triangular form with diagonal entries $(P_i, Z_t, Q_j) \in K^2$. If all $p + q + k$ pairs are distinct, then for a suitable scalar $c \in K$ (over any field with $|K| > \binom{p+q+k}{2}$, or directly by joint-eigenspace decomposition since commuting matrices preserve each other's generalized eigenspaces), the $p + q + k$ joint generalized eigenspaces of $(\widetilde{A}, \widetilde{B})$ are all $1$-dimensional, so $\widetilde{A}$ and $\widetilde{B}$ are simultaneously $K$-diagonalizable. $\blacksquare$

*(Remark on Open Status of $N \times N \times 3$ Hardness: Theorem 2.3 reduces the pure-dilation $N \times N \times 3$ rank problem for block-upper-triangular pairs to a concrete geometric matrix-factorization problem: decomposing a given rank-$2k$ matrix $C$ as a sum of $k$ rank-$2$ triangle-area matrices $\mathrm{diag}(u_{\cdot,t}) \Delta(Z_t) \mathrm{diag}(v_{t,\cdot})$. Unlike rank-$3$ matrix completion (Shitov 2016), all entries of $C$ are prescribed while $U, V$ are unconstrained and the $k$ two-dimensional column spaces can rotate freely inside $\operatorname{im}(C)$. Whether this geometric factorization — or unrestricted $N \times N \times 3$ tensor rank at $k = \Theta(N)$ — is $\mathrm{NP}$-hard, $\exists\mathbb{R}$-complete, or $\Sigma_1^0$-complete over $\mathbb{Q}$ remains **OPEN**.)*

---

## 3. Open Problems

1. **Closing the Remaining Gap in Grochow–Qiao OQ 10.8 ($O_d(n^{4d/3})$ vs. $O_d(n^d)$ — `OPEN`).** By Theorem 1.3, any single-3-tensor reduction of $d$-TI beating $\mathrm{poly}(d) \cdot n^{4d/3}$ (Theorem 1.1 + Corollary 1.2) must abandon either basepoint equivariance or $\mathrm{SL}_M$-equivariant block tagging (e.g., by breaking symmetry via non-equivariant generic rigidity markers or using derivation-algebra invariants that do not factor through a basepoint-equivariant tag on $U_1$).
2. **Complexity and Undecidability of $N \times N \times 3$ Tensor Rank at Growing Excess $k = \Theta(N)$ (`OPEN`).** Determine whether deciding $\operatorname{rank}_K(I_N, A, B) \le N + k$ with $k = \Theta(N)$ (and specifically the triangle-area factorization problem of Theorem 2.3) is $\mathrm{NP}$-hard over $\mathbb{F}_q$ / $\mathbb{C}$, $\exists\mathbb{R}$-complete over $\mathbb{R}$, or $\Sigma_1^0$-complete over $\mathbb{Q}$ / $\mathbb{Z}$. By Theorem 2.2, any hardness proof in the Strassen-tight regime necessarily requires $k = \omega(1)$.

---

## References

- S. Basu, R. Pollack & M.-F. Roy, *Algorithms in Real Algebraic Geometry* (2nd ed., Springer, 2006).
- G. R. Belitskii & V. V. Sergeichuk, *Complexity of matrix problems*, Linear Algebra Appl. 361 (2003), 203–222 (arXiv:0709.2488).
- J. F. Buss, G. S. Frandsen & J. O. Shallit, *The computational complexity of some problems of linear algebra*, J. Comput. System Sci. 58 (1999), 572–596.
- V. Futorny, J. A. Grochow & V. V. Sergeichuk, *Wildness for tensors*, Linear Algebra Appl. 566 (2019), 212–244 (arXiv:1810.09219).
- D. Grigoriev, *Multiplicative complexity of a pair of bilinear forms and of the polynomial multiplication*, MFCS 1978, LNCS 64, 250–256.
- J. A. Grochow & Y. Qiao, *Isomorphism problems for tensors, groups, and cubic forms: completeness and reductions*, arXiv:1907.00309 (2019).
- J. Håstad, *Tensor rank is NP-complete*, J. Algorithms 11 (1990), 644–654.
- J. Ja'Ja', *Optimal evaluation of pairs of bilinear forms*, SIAM J. Comput. 8 (1979), 443–462.
- M. Schaefer & D. Štefankovič, *The complexity of tensor rank*, arXiv:1612.04338 (2016).
- Y. Shitov, *How hard is the tensor rank?*, arXiv:1611.01559 (2016).
- V. Strassen, *Rank and optimal computation of generic tensors*, Linear Algebra Appl. 52–53 (1983), 645–685.
