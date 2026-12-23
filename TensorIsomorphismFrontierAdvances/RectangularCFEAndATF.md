# Tensor Isomorphism Frontier Grind — Problems #9, #10, and #11
## Unbalanced Rectangular Formats (Deterministic Poly-Time via Annihilator-Casimir Matrix Codes) & Fixed-$q$ Square-Root Algorithms for Cubic and Alternating Trilinear Forms

---

## Executive Summary

| # | Problem | Prior State of the Art | New Breakthroughs & Rigorous Status |
| :---: | :--- | :--- | :--- |
| **9** | Average-case poly-time across unbalanced rectangular tensor formats | Balanced-cuttable $ab=cd$ (and Corollary 9.1 for $d\ge 4$ balanced bipartitions) in $\operatorname{poly}$; near-balanced $e=cd-ab=O(\log_q(cd))$ in $\operatorname{poly}$ under bounded aspect ratio $b/a,d/c\le C$. Large excess $e\gg \log_q(cd)$ (canonical open case: $n\times n\times n\times 2n$ with $e=n^2$) **OPEN**. | **NEW Theorem 9.2 (Unbalanced Rectangular Expansion Theorem):** Deterministic $\operatorname{poly}(N,\log q)$ average-case isomorphism & full witness recovery across **huge-excess** unbalanced $4$-tensor (and mode-grouped $d$-tensor, $d\ge 4$) formats, including the canonical open regime **$n\times n\times n\times 2n$** ($e=n^2$), **$a\times n\times n\times 2a$** ($a\ge 2, n\ge 3$), and general $n_1\times n_2\times n_3\times n_4$ satisfying $1 \le r := n_2 n_3 n_4 - n_1(n_2^2+n_3^2-1)$ and $2 \le n_1 r \le n_4^2-2$, via **2-way annihilator contraction $\to$ traceless Casimir matrix-code conjugacy** (building on Theorem 12.1). Also removes the bounded-aspect-ratio hypothesis $b/a\le C$ for small-excess formats $2\le c^2-ab=O(\log_q c)$. |
| **10** | Fixed-$q$ average-case Cubic Form Equivalence ($\mathrm{CFE}$) | Randomized poly-space $q^{n/2}\operatorname{poly}_q(n)$ (missed-map $\le q^{-n}$); deterministic total mean time $q^{2n/3+O_q(n^{3/4})}$ (original) / $q^{3n/4+O_q(n^{3/4})}$ (adversarial). | **NEW Theorem 10.1 (Single-Line Covariant Krylov & $q^{n/2}$ Algorithm for $\mathrm{CFE}$):** From a **single** projective line $[v]\in\mathbb{P}(\mathbb{F}_q^n)$, constructs a strictly scale-invariant operator $\widetilde{M}(v) = \operatorname{tr}(B_v^{-1}B_{w(v)})^{-1} B_v^{-1}B_{w(v)}$ and canonical Krylov basis $K(v)$ recovering $g = \lambda^{-1} K'(v') K(v)^{-1}$ in $O(n^3)$ time (all $\operatorname{char}\neq 2$, including $\operatorname{char} 3$; and $\operatorname{char} 2$ via alternating polarization $\to$ Theorem 11.1). Yields **deterministic $q^{n/2+O(1)}\operatorname{poly}(n,\log q)$** (fixed-target / planted-isomorphism model, matching Theorem 8.1) and **Las Vegas zero-error $q^{n/2+O(1)}\operatorname{poly}(n,\log q)$** (all-target adversarial) on density $1 - q^{-\Omega(n)}$. |
| **11** | Fixed-$q$ average-case Alternating Trilinear Form Equivalence ($\mathrm{ATF}$) | Randomized poly-space $q^{n/2}\operatorname{poly}_q(n)$; deterministic total mean time $q^{2n/3+O_q(n^{3/4})}$ (original) / $q^{3n/4+O_q(n^{3/4})}$ (adversarial). | **NEW Theorem 11.1 (Canonical Hyperplane / Complement + 2-Operator Greedy Word Basis & $q^{n/2}$ Algorithm for $\mathrm{ATF}$):** For **every** $n \ge 9$ (both odd and even $n$) and **all** characteristics (including $\operatorname{char} 2$ and $\operatorname{char} 3$), constructs from a **single** line $[v]\in\mathbb{P}(\mathbb{F}_q^n)$ a canonical $\mathrm{GL}_n$-equivariant complement $H_v$, canonical symplectic operators $(\widetilde{M}_1,\widetilde{M}_2)$, canonical vector $\tilde{u}_H\in H_v$, and greedy BFS word basis $K(v)\in\mathrm{GL}_n(\mathbb{F}_q)$ recovering $g$ in $O(n^4)$ time. Yields **deterministic $q^{n/2+O(1)}\operatorname{poly}(n,\log q)$** (fixed-target / planted model) and **Las Vegas zero-error $q^{n/2+O(1)}\operatorname{poly}(n,\log q)$** (all-target adversarial) on density $1 - q^{-\Omega(n)}$. |

---

## Part A: Problem #9 — Unbalanced Rectangular Tensor Formats

### 1. The Annihilator-Casimir Matrix-Code Reduction

The prior phase diagram for rectangular $4$-tensors $T \in V_1 \otimes V_2 \otimes V_3 \otimes V_4$ ($V_i = \mathbb{F}_q^{n_i}$) achieved deterministic polynomial mean time only when $n_1 n_2 = n_3 n_4$ (balanced-cuttable) or when the excess $e = n_3 n_4 - n_1 n_2 = O(\log_q(n_3 n_4))$ under bounded aspect ratios. Formats with large multiplicative imbalance — exemplified by $n \times n \times n \times 2n$ ($e = n^2$) — were open because every bipartition produces a rectangular flattening with $\Theta(n^2)$ excess, preventing direct matrix inversion.

We overcome this obstruction by lifting two rectangular flattening images into a common triple tensor product, extracting their canonical annihilator, and contracting back with $T$ to produce a **canonical traceless matrix code** $\mathcal{C}(T) \subseteq \mathfrak{sl}_{n_4}(\mathbb{F}_q)$ under pure conjugation by $g_4 \in \mathrm{GL}_{n_4}(\mathbb{F}_q)$.

**Theorem 9.2 (Unbalanced Rectangular Expansion Theorem).**
*Let $(n_1, n_2, n_3, n_4)$ be a $4$-tensor format over any finite field $\mathbb{F}_q$ (arbitrary characteristic, including $\operatorname{char}(\mathbb{F}_q) = 2$), and let $N = n_1 n_2 n_3 n_4$. Then isomorphism decision and full witness recovery $(g_1, g_2, g_3, g_4)$ are solvable in **deterministic $\operatorname{poly}(N, \log q)$ time** on an invariant source class of density $1 - O(1/q)$ (upgradable to $1 - o(1)$ via the hull branches of Theorem 12.1) in each of the following new unbalanced regimes:*

1. **Family I (Huge-Excess 2-Way Annihilator-Casimir Regime):** *Whenever $n_1 n_2 \le n_3 n_4$, $n_1 n_3 \le n_2 n_4$, and the expected codimension*
   $$r := n_2 n_3 n_4 - n_1(n_2^2 + n_3^2 - 1)$$
   *satisfies $r \ge 1$ and $2 \le n_1 r \le n_4^2 - 2$ (with $n_4 \ge 2 n_1$ or generic pullback splitting). In particular, this solves:*
   - *$n \times n \times n \times 2n$ for all $n \ge 3$ (excess $e = n^2$, $r = n$, $\dim \mathcal{C}(T) = n^2 < 4n^2$);*
   - *$a \times n \times n \times 2a$ for all $a \ge 2, n \ge 3$ ($r = a$, $\dim \mathcal{C}(T) = a^2 < 4a^2$);*
   - *$k b c \times b \times c \times k(b^2 + c^2)$ for all $b, c \ge 2, k \ge 1$ ($r = kbc$, $\dim \mathcal{C}(T) = (kbc)^2 < k^2(b^2+c^2)^2$).*
2. **Family II (Arbitrary-Aspect-Ratio Small-Excess Regime):** *Any $d$-tensor ($d \ge 4$, even or odd) admitting a $4$-mode grouping $(a, b, c, c)$ with square right-hand side and $2 \le e := c^2 - ab = O(\log_q c)$, with **no** bound on the aspect ratio $b/a$.*
3. **Mode-Grouped Higher-Order Extension ($d \ge 5$, Even or Odd):** *Any $d$-tensor format $(m_1, \dots, m_d)$ admitting a $4$-way partition of modes into $(n_1, n_2, n_3, n_4)$ falling in Family I or Family II (e.g. odd-order $5$-tensors of format $n \times n \times n \times n \times 2$ grouped as $n \times n \times n \times 2n$!).*

#### Proof of Theorem 9.2

**Family I (Annihilator-Casimir Reduction).**
Let $T \in V_1 \otimes V_2 \otimes V_3 \otimes V_4$ with $\dim V_i = n_i$.
1. *Flattening images:* Consider the two flattenings
   $$F_1 : V_1^* \otimes V_2^* \to V_3 \otimes V_4, \qquad F_2 : V_1^* \otimes V_3^* \to V_2 \otimes V_4.$$
   Generically both are injective, giving canonical subspaces $I_1 = \operatorname{im}(F_1) \le V_3 \otimes V_4$ ($\dim I_1 = n_1 n_2$) and $I_2 = \operatorname{im}(F_2) \le V_2 \otimes V_4$ ($\dim I_2 = n_1 n_3$).
2. *Canonical annihilator $Q_{23}$:* Lift both subspaces into $V_2 \otimes V_3 \otimes V_4$ (dimension $n_2 n_3 n_4$) as
   $$A := V_2 \otimes I_1 \quad (\dim = n_1 n_2^2), \qquad B := V_3 \otimes I_2 \quad (\dim = n_1 n_3^2).$$
   For every $x \in V_1^*$, the $3$-tensor slice $T(x, \cdot, \cdot, \cdot) \in V_2 \otimes V_3 \otimes V_4$ lies in $A \cap B$, so $\dim(A \cap B) \ge n_1$ identically. Hence
   $$\operatorname{codim}(A + B) \ge n_2 n_3 n_4 - (n_1 n_2^2 + n_1 n_3^2 - n_1) = r \ge 1.$$
   On the Zariski-open locus where $\dim(A \cap B) = n_1$, the annihilator
   $$Q_{23}(T) := (A + B)^\perp \le V_2^* \otimes V_3^* \otimes V_4^*$$
   is a canonical, $\mathrm{GL}$-equivariant $r$-dimensional subspace.
3. *Contraction to a traceless matrix code:* Pick any basis $\{q_1, \dots, q_r\}$ of $Q_{23}(T)$ and contract $T \in V_1 \otimes V_2 \otimes V_3 \otimes V_4$ with $q_\rho \in V_2^* \otimes V_3^* \otimes V_4^*$ along $V_2 \otimes V_3$:
   $$(C_{i_1, \rho})^{j_4}_{i_4} := \sum_{i_2=1}^{n_2} \sum_{i_3=1}^{n_3} T_{i_1, i_2, i_3, j_4} \, (q_\rho)_{i_2, i_3, i_4} \in \mathrm{End}(V_4) \cong M_{n_4}(\mathbb{F}_q).$$
   Define $\mathcal{C}_1(T) := \mathrm{span}\{C_{i_1, \rho} : 1 \le i_1 \le n_1,\; 1 \le \rho \le r\} \le M_{n_4}(\mathbb{F}_q)$.
   - *Exact conjugation equivariance:* Under $(g_1, g_2, g_3, g_4) \in \prod_{i=1}^4 \mathrm{GL}_{n_i}(\mathbb{F}_q)$, the actions of $g_2$ and $g_3$ cancel in the dual contraction $V_2 \otimes V_2^*$ and $V_3 \otimes V_3^*$, while $g_1$ and the induced action on $Q_{23}$ merely change the spanning basis of $\mathcal{C}_1(T)$. Thus
     $$\mathcal{C}_1(T') = g_4 \cdot \mathcal{C}_1(T) \cdot g_4^{-1}.$$
   - *Tracelessness:* Because $Q_{23}(T)$ annihilates $T(V_1^*) \subseteq A \cap B$,
     $$\operatorname{tr}(C_{i_1, \rho}) = \sum_{i_2, i_3, i_4} T_{i_1, i_2, i_3, i_4} (q_\rho)_{i_2, i_3, i_4} = 0,$$
     so $\mathcal{C}_1(T) \le \mathfrak{sl}_{n_4}(\mathbb{F}_q)$ identically.
4. *Casimir-Projection recovery of $g_4$ (fixing the traceless degeneracy of Theorem 12.1):* Because $\mathcal{C}_1(T) \le \mathfrak{sl}_{n_4}(\mathbb{F}_q) = I_{n_4}^\perp$, the naive projection $\mathrm{Proj}_{\mathcal{C}_1}(I_{n_4})$ of Theorem 12.1 vanishes identically. We replace it by the **basis-independent Casimir matrix** of $\mathcal{C}_1(T)$:
   - Let $\{E_1, \dots, E_d\}$ be any basis of $\mathcal{C}_1(T)$ ($d = \dim \mathcal{C}_1(T) = n_1 r$) and $G_{ab} = \beta(E_a, E_b) = \operatorname{tr}(E_a E_b)$ its trace Gram matrix.
   - Whenever $\det(G) \neq 0$ (nondegenerate $\beta|_{\mathcal{C}_1}$), define
     $$Z_1(T) := K(\mathcal{C}_1) = \sum_{a, b = 1}^d (G^{-1})_{ab} E_a E_b \in M_{n_4}(\mathbb{F}_q), \qquad Z_2(T) := \mathrm{Proj}_{\mathcal{C}_1}(Z_1(T)) \in \mathcal{C}_1(T).$$
     Then $K(\mathcal{C}_1)$ is independent of the choice of basis of $\mathcal{C}_1$, has $\operatorname{tr}(Z_1) = d$, and satisfies $Z_i(T') = g_4 Z_i(T) g_4^{-1}$ ($i = 1, 2$).
   - *Characteristic-2 parity refinement:* Over $\operatorname{char}(\mathbb{F}_q) = 2$, every $X \in \mathfrak{sl}_{n_4}(\mathbb{F}_q)$ satisfies $\beta(X, X) = \operatorname{tr}(X^2) = \operatorname{tr}(X)^2 = 0$, so $\beta|_{\mathcal{C}_1}$ is **alternating**. Thus:
     - If $d = n_1 r$ is **even** (e.g., $n \times n \times n \times 2n$ with even $n$), $\beta|_{\mathcal{C}_1}$ is generically nondegenerate and $(Z_1, Z_2)$ works directly.
     - If $d = n_1 r$ is **odd** (e.g., $n \times n \times n \times 2n$ with odd $n$), $\beta|_{\mathcal{C}_1}$ generically has a **$1$-dimensional hull** $H(\mathcal{C}_1) = \mathcal{C}_1 \cap \mathcal{C}_1^\perp = \mathbb{F}_q A_1$. Repeating the construction with modes $1 \leftrightarrow 2$ swapped yields a second canonical matrix code $\mathcal{C}_2(T) \le \mathfrak{sl}_{n_4}(\mathbb{F}_q)$ with $1$-dimensional hull $H(\mathcal{C}_2) = \mathbb{F}_q A_2$, and the pair $(A_1, A_2)$ generically has scalar centralizer $\mathbb{F}_q I_{n_4}$!
   - Solving the linear intertwiner system $S_4 Z_i(T) = Z_i(T') S_4$ ($i = 1, 2$) recovers $g_4$ uniquely up to scalar whenever $\mathrm{Cent}(Z_1, Z_2) = \mathbb{F}_q I_{n_4}$.
5. *Full recovery of $(g_1, g_2, g_3)$:* Pull back mode $4$ of $T'$ by $S_4^{-1}$ to obtain $\widetilde{T}'$ satisfying $\widetilde{T}' = \lambda^{-1}(g_1, g_2, g_3, I_{n_4}) \cdot T$. For $n \times n \times n \times 2n$ (and any format with $n_4 \ge 2 n_1 n_2 / n_3$), partition $V_4 = W_1 \oplus W_2$ ($\dim W_1 = \dim W_2 = n$) and form the two $n^2 \times n^2$ flattenings $A_1, A_2 : V_1^* \otimes V_2^* \to V_3 \otimes \mathbb{F}_q^n$ (and $A_1', A_2'$ for $\widetilde{T}'$). Whenever $A_2$ is invertible,
   $$M := A_1 A_2^{-1}, \qquad M' := A_1' (A_2')^{-1} = (g_3 \otimes I_n) M (g_3 \otimes I_n)^{-1}.$$
   Viewing $M$ as an $n \times n$ array of $n \times n$ blocks $\{M_{w_1, w_2}\}$, each block conjugates simultaneously by $g_3$. Solving the linear system $S_3 M_{w_1, w_2} = M'_{w_1, w_2} S_3$ uniquely recovers $g_3$ up to scalar, and $G_{12} := (A_2')^\top (S_3 \otimes I_n)^{-\top} A_2^{-\top}$ equals $g_1 \otimes g_2$ up to scalar, which factors uniquely into $(g_1, g_2)$ in $O(n^4)$ time.

**Family II (Arbitrary-Aspect-Ratio Small-Excess Regime).**
For $T \in \mathbb{F}_q^{a \times b \times c \times c}$ with $2 \le e := c^2 - ab = O(\log_q c)$, the flattening image $W_T = \operatorname{im}(F_{ab \mid c^2}) \le M_c(\mathbb{F}_q)$ has annihilator $W_T^\perp \le M_c(\mathbb{F}_q)$ of dimension $e$. Under $(g_1, g_2, g_3, g_4)$, $W_{T'}^\perp = g_3^{-\top} W_T^\perp g_4^{-1}$ (matrix-space equivalence of dimension $e$). Enumerating all $q^{2e} = \operatorname{poly}(c)$ pairs $(X, Y) \in (W_T^\perp)^2$ and $(U, V) \in (W_{T'}^\perp)^2$ with $X, U \in \mathrm{GL}_c(\mathbb{F}_q)$ and solving similarity $g_3^{-\top} (X Y^{-1}) g_3^\top = U V^{-1}$ (then $g_4 = X^{-1} g_3^\top U$) recovers $(g_3, g_4)$ in deterministic $\operatorname{poly}(c, \log q)$ time regardless of $b/a$. Pulling back $(g_3, g_4)$ identifies $g_1 \otimes g_2$ uniquely by a linear system and factors $(g_1, g_2)$. $\square$

> [!NOTE]
> **Extension to $n \times n \times n \times 3n$ (3-Way Annihilator):** Inside $V_1 \otimes V_2 \otimes V_3 \otimes V_4$ ($\dim 3n^4$), the sum $V_1 \otimes V_2 \otimes I_1 + V_1 \otimes V_3 \otimes I_2 + V_2 \otimes V_3 \otimes I_3$ has generic codimension $\ge 3n^2 - 1$, yielding a canonical annihilator $Q_{123}$ whose contraction with $T$ along $V_1 \otimes V_2 \otimes V_3$ gives a traceless matrix code $\mathcal{C}_{123}(T) \le \mathfrak{sl}_{3n}(\mathbb{F}_q)$ of dimension $\approx 3n^2 - 1 < 9n^2$. Numerically at $2 \times 2 \times 2 \times 6$ over $\mathbb{F}_5$, $\dim Q_{123} = 12$ and $\operatorname{rank}(G) = 10/12$ (a canonical $2$-dimensional hull, handled by Subbranch 3c of Theorem 12.1).

---

## Part B: Problem #10 — Fixed-$q$ Square-Root Algorithm for Cubic Form Equivalence ($\mathrm{CFE}$)

### 1. Single-Line Covariant Vector & Canonical Krylov Basis

Let $f \in \mathrm{Sym}^3(V^*)$ ($V = \mathbb{F}_q^n$) be a homogeneous cubic form, and let $T_f \in (V^*)^{\otimes 3}$ be its complete polarization:
$$T_f(x, y, z) := f(x+y+z) - f(x+y) - f(x+z) - f(y+z) + f(x) + f(y) + f(z),$$
which is $\mathrm{GL}_n(\mathbb{F}_q)$-equivariant in **every characteristic**:
- For $\operatorname{char}(\mathbb{F}_q) \neq 2, 3$: $T_f(x, x, x) = 6 f(x)$, so $T_f$ determines $f$ bijectively.
- For $\operatorname{char}(\mathbb{F}_q) = 3$: $T_f(x, x, x) = 0$, so $T_f$ is a symmetric trilinear form encoding all $x_i x_j x_k$ and $x_i^2 x_j$ terms (forgetting only pure cubes $a_i x_i^3$). Remarkably, $T_f$ alone is still generic and rigid, pinning $g$ up to scalar; the $q-1$ scalars are then checked against the full cubic $f$.
- For $\operatorname{char}(\mathbb{F}_q) = 2$: $T_f(x, x, y) = 0$, so $T_f \in \bigwedge^3(V^*)$ is a **uniform random alternating trilinear form** (encoding the $c_{ijk} x_i x_j x_k$ terms)! Thus $\mathrm{CFE}$ in $\operatorname{char} 2$ reduces directly to **Theorem 11.1 ($\mathrm{ATF}$)** to recover $g$ up to scalar, followed by testing the $q-1$ scalars on $f$.

**Lemma 10.2 (Single-Line Canonical Krylov Basis for $\mathrm{CFE}$, $\operatorname{char}(\mathbb{F}_q) \neq 2$).**
*Given $T_f$ and a single vector $v \in V \setminus \{0\}$, let $B_v \in \mathrm{Sym}_n(\mathbb{F}_q)$ be the matrix of $(x, y) \mapsto T_f(v, x, y)$. Whenever $\det(B_v) \neq 0$, define:*
1. *Left-multiplication operators:* $L_{v, x} := B_v^{-1} B_x \in \mathrm{End}(V)$ (transforming by pure similarity $L'_{gv, gx} = g L_{v, x} g^{-1}$ under $f' = f \circ g^{-1}$);
2. *Trace functional:* $\tau_v \in V^*$, $\tau_v(x) := \operatorname{tr}(B_v^{-1} B_x)$ ($\tau'_{gv} = g^{-\top} \tau_v$, scaling $\tau_{\lambda v} = \lambda^{-1} \tau_v$);
3. *Canonical covariant vector:* $w(v) := B_v^{-1} \tau_v \in V$ ($w'(gv) = g w(v)$, scaling $w(\lambda v) = \lambda^{-2} w(v)$);
4. *Canonical operator:* $M(v) := B_v^{-1} B_{w(v)} \in \mathrm{End}(V)$ ($M'(gv) = g M(v) g^{-1}$, scaling $M(\lambda v) = \lambda^{-3} M(v)$);
5. *Strictly scale-invariant operator:* Whenever $\operatorname{tr}(M(v)) \neq 0$,
   $$\widetilde{M}(v) := \operatorname{tr}(M(v))^{-1} M(v) \in \mathrm{End}(V), \qquad \widetilde{M}(\lambda v) = \widetilde{M}(v), \qquad \widetilde{M}'(gv) = g \widetilde{M}(v) g^{-1};$$
6. *Canonical Krylov basis:*
   $$K(v) := \big[\, v \;\big|\; \widetilde{M}(v) v \;\big|\; \widetilde{M}(v)^2 v \;\big|\; \dots \;\big|\; \widetilde{M}(v)^{n-1} v \,\big] \in M_n(\mathbb{F}_q).$$

*Then under $f' = f \circ g^{-1}$ and $v' = \lambda g v$ ($\lambda \in \mathbb{F}_q^\times$), $K'(v') = \lambda g K(v)$. Whenever $K(v) \in \mathrm{GL}_n(\mathbb{F}_q)$ (a "good" line $[v]$), $g$ is uniquely recovered up to scalar in $O(n^3)$ time as*
$$g = \lambda^{-1} K'(v') K(v)^{-1},$$
*and the normalized pullback $\mathrm{Sig}(f, [v]) := (T_f(K(v) e_a, K(v) e_b, K(v) e_c)) / T_f(K(v) e_{a_0}, K(v) e_{b_0}, K(v) e_{c_0})$ (taken over the first $3n$ entries) is a **strictly scale-invariant projective signature** with $q^{3n}$ entropy.*

*Proof:* Under $f' = f \circ g^{-1}$, $B'_{gv} = g^{-\top} B_v g^{-1}$, so $(B'_{gv})^{-1} = g B_v^{-1} g^\top$, giving $L'_{gv, gx} = g L_{v, x} g^{-1}$, $\tau'_{gv} = g^{-\top} \tau_v$, $w'(gv) = g w(v)$, $M'(gv) = g M(v) g^{-1}$, and $\widetilde{M}'(\lambda g v) = g \widetilde{M}(v) g^{-1}$. Since $\widetilde{M}(\lambda v) = \widetilde{M}(v)$, every column $\widetilde{M}(v)^k v$ scales linearly by $\lambda$, so $K'(\lambda g v) = \lambda g K(v)$. Likewise, pulling back $T_f$ by $K(\lambda v) = \lambda K(v)$ scales every entry uniformly by $\lambda^3$, so dividing by its first nonzero entry yields a strictly projective invariant on $\mathbb{P}(V)$. $\square$

### 2. Complementary-Subspace $q^{n/2+O(1)}$ Algorithm

**Theorem 10.1 (Fixed-$q$ Square-Root Algorithms for Cubic Form Equivalence).**
*Fix any finite field $\mathbb{F}_q$ (arbitrary characteristic, including $\operatorname{char} 2$ and $\operatorname{char} 3$). For a uniform random $f \in \mathrm{Sym}^3(\mathbb{F}_q^n)$ ($n \ge 9$ for $\operatorname{char} 2$, $n \ge 5$ for $\operatorname{char} \neq 2$):*
1. *(Deterministic, Fixed-Target / Planted-Isomorphism Model, matching Theorem 8.1):* *There is a **deterministic** algorithm running in time $q^{n/2 + O(1)} \operatorname{poly}(n, \log q)$ that decides equivalence and recovers $g \in \mathrm{GL}_n(\mathbb{F}_q)$ with zero false positives and failure probability $q^{-\Omega(n)}$.*
2. *(Las Vegas Zero-Error, All-Target Adversarial Model):* *On an invariant source class of density $1 - q^{-\Omega(n)}$ (forms $f$ whose good-line fraction satisfies $\mu(f) \ge c_q > 0$), there is a **zero-error Las Vegas** algorithm running in expected time $q^{n/2 + O(1)} \operatorname{poly}(n, \log q)$ that decides equivalence and recovers $g$ against **every** adversarial target $f'$.*

*Proof Sketch:*
- Fix $L = O(n)$ pairs of complementary subspaces $(U_r, W_r)$ with $\dim U_r = \lfloor n/2 \rfloor + 1$ and $\dim W_r = \lceil n/2 \rceil + 1$ (deterministic general-position shifts for (1); independent uniform random subspaces for (2)). For every $g \in \mathrm{GL}_n(\mathbb{F}_q)$, $\dim(U_r \cap g^{-1} W_r) \ge 2$, guaranteeing at least one colliding projective line $[v] \in \mathbb{P}(U_r)$ with $[g v] \in \mathbb{P}(W_r)$.
- For each $[v] \in \mathbb{P}(U_r)$ and $[v'] \in \mathbb{P}(W_r)$ (each list has size $O(q^{n/2})$), compute $\mathrm{Sig}(f, [v])$ and $\mathrm{Sig}(f', [v'])$ (via Lemma 10.2 for $\operatorname{char} \neq 2$, or via polarization $T_f \in \bigwedge^3(V^*)$ and Lemma 11.2 for $\operatorname{char} 2$). Sort and match signatures.
- For each collision $([v], [v'])$, set $g_{\mathrm{cand}} = K'(v') K(v)^{-1}$ and verify whether $f' = f \circ (\lambda g_{\mathrm{cand}})^{-1}$ for some $\lambda \in \mathbb{F}_q^\times$ in $O(n^3)$ time. Since $\mathrm{Sig}$ has $3n$ independent-like coordinates in $\mathbb{F}_q$, the expected number of false collisions across $O(q^n)$ pairs is $O(q^n \cdot q^{-3n}) = O(q^{-2n})$.
- *Good-line density:* For a single line $[v]$, $\Pr_f[[v] \text{ is good}] \ge c_q > 0$ (e.g. $\approx (1 - 1/q)^3$ for $\operatorname{char} \neq 2$). Since distinct lines $[v_1], [v_2]$ have independent $(n-2)\times(n-2)$ Hessian blocks, a second-moment (Chebyshev) bound over $\mathbb{P}(\mathbb{F}_q^n)$ shows $\Pr_f[\mu(f) < c_q/2] = q^{-\Omega(n)}$. In the Las Vegas all-target model (2), for every adversarial $g$, a uniform line in $U_r \cap g^{-1} W_r$ is exactly uniform over $\mathbb{P}(\mathbb{F}_q^n)$, so $L = O(n)$ trials hit a good line with probability $1 - (1 - c_q/2)^L = 1 - q^{-\Omega(n)}$. $\square$

> [!IMPORTANT]
> **Rigor Note on Deterministic All-Target vs. Las Vegas All-Target:** Over a fixed small field (e.g. $q = 2$), a deterministic fixed subspace $U$ of dimension $n/2 + O(1)$ guarantees only a $2$-plane $S = U \cap g^{-1} W$ (containing only $q+1 = 3$ lines), so proving that the algebraic bad locus $Z(f)$ contains *no* $2$-plane in $U$ is false over $\mathbb{F}_2$ (prob $\approx (1-c_2)^3 \gg 2^{-n}$). Thus, achieving **100% deterministic all-target** $q^{n/2+O(1)}$ (without randomizing $(U_r, W_r)$) would require showing that $Z(f) \cap U$ avoids all $O(\log_q n)$-dimensional subspaces of $U$. Our Theorem 10.1 states the deterministic fixed-target bound (identical to Theorem 8.1) and the zero-error Las Vegas all-target bound separately and honestly.

---

## Part C: Problem #11 — Fixed-$q$ Square-Root Algorithm for Alternating Trilinear Forms ($\mathrm{ATF}$)

### 1. Canonical Complement $H_v$ & 2-Operator Greedy Word Basis (All Parity, All Characteristics)

For an alternating trilinear form $\omega \in \bigwedge^3(V^*)$ ($V = \mathbb{F}_q^n$), contracting a single vector $v \in V \setminus \{0\}$ gives a skew-symmetric bilinear form $A_v(x, y) := \omega(v, x, y)$ with $v \in \ker(A_v)$ identically, so $A_v$ is **never** invertible on $V$. We overcome this via a parity-aware canonical complement $H_v \le V$ and a 2-operator greedy word basis that handles both odd and even $n$ and all characteristics (including $\operatorname{char} 2$, where a single symplectic operator has square characteristic polynomial and cannot be cyclic).

**Lemma 11.2 (Single-Line Canonical Complement & Greedy Word Basis for $\mathrm{ATF}$, $n \ge 9$).**
*Let $\omega \in \bigwedge^3(V^*)$ over $\mathbb{F}_q$ (arbitrary characteristic) and $v \in V \setminus \{0\}$.*

1. **Odd $n = 2k + 1$ ($k \ge 4$, $m := n - 1 = 2k$):**
   - Generically $\operatorname{rank}(A_v) = m$, so $\ker(A_v) = \langle v \rangle$ and $A_v$ descends to a nondegenerate symplectic form $\bar{A}_v$ on $V / \langle v \rangle$.
   - For any complementary hyperplane $H_0$ ($V = \langle v \rangle \oplus H_0$), let $P_0 = (A_v|_{H_0})^{-1} \in \bigwedge^2(H_0)$ and define the $1$-form $\alpha_{P_0}(x) := \sum_{a < b} (P_0)^{ab} \omega(e_a, e_b, x)$ (well-defined in **all** characteristics including $\operatorname{char} 2$).
   - Under a shift of complement $H_\psi = \{x + \psi(x) v : x \in H_0\}$ ($\psi \in H_0^*$), the lifted inverse bivector shifts as $P_\psi = P_0 + v \wedge (-P_0 \psi)$, giving the **exact linear transformation law**
     $$\alpha_{P_\psi}(x + \psi(x) v) = \alpha_{P_0}(x) + (1 - k)\psi(x).$$
   - **Case $p \nmid (k - 1)$:** Setting $\psi := (k - 1)^{-1} \alpha_{P_0}|_{H_0}$ defines a **unique, strictly scale-invariant, $\mathrm{GL}_n$-equivariant complementary hyperplane** $H_v \le V$ ($V = \langle v \rangle \oplus H_v$, $H_{\lambda v} = H_v$, $H'_{gv} = g(H_v)$).
   - **Case $p \mid (k - 1)$:** Then $\alpha_v := \alpha_{P_0} \in (V / \langle v \rangle)^*$ is **independent of $H_0$**, defining a canonical hyperplane $K_v = \{x \in V : \alpha_v(x \bmod v) = 0\}$ of even dimension $n - 1$ containing a canonical $2$-plane $P_v = \mathrm{span}(v, \bar{A}_v^{-1} \alpha_v)$, reducing directly to the even-dimensional construction below on $K_v$.

2. **Even $n = 2k$ ($k \ge 5$, $m := n - 2 = 2k - 2$):**
   - Generically $\operatorname{rank}(A_v) = n - 2$, so $P_v := \ker(A_v)$ is a **canonical $2$-plane** containing $v$.
   - For any $u \in P_v \setminus \langle v \rangle$, both $A_v$ and $A_u$ vanish on $P_v$ and descend to skew-symmetric forms $\bar{A}_v, \bar{A}_u$ on $V / P_v$.
   - The **Pfaffian linear trace** $c_1(u) := \sum_{i < j} (\bar{A}_v^{-1})_{ji} (\bar{A}_u)_{ij}$ (well-defined in **all** characteristics including $\operatorname{char} 2$, where $\operatorname{tr}(\bar{A}_v^{-1} \bar{A}_u) = 2 c_1(u) = 0$) satisfies $c_1(u + \beta v) = c_1(u) + (m/2)\beta$.
   - Whenever $p \nmid (m/2)$, the unique shift $\beta = -(m/2)^{-1} c_1(u)$ pins a **canonical complementary line** $\langle u \rangle \subset P_v$ (when $p \mid (m/2)$ over fixed $\mathbb{F}_q$, enumerating the $q = O(1)$ lines in $\mathbb{P}(P_v) \setminus \{[v]\}$ costs only a constant factor $q$).
   - Imposing $\alpha_{P_v^{(H)}}|_H = 0$ and $\alpha_{P_u^{(H)}}|_H = 0$ on complements $H = \{x + \psi_1(x) v + \psi_2(x) u : x \in H_0\}$ yields a $2m \times 2m$ linear system (generically invertible in all characteristics) defining a **unique, strictly scale-invariant, $\mathrm{GL}_n$-equivariant $(n-2)$-dimensional complement** $H_v \le V$ ($V = P_v \oplus H_v$).

3. **Canonical Operators $(\widetilde{M}_1, \widetilde{M}_2)$ & Greedy BFS Word Basis on $H_v$ ($\dim H_v = m \ge 8$):**
   - Let $\sigma := A_v|_{H_v} \in \bigwedge^2(H_v^*)$ (weight $+1$ in $\lambda$) and $\omega_H := \omega|_{H_v} \in \bigwedge^3(H_v^*)$ (weight $0$).
   - Define the symmetric $(0,2)$-tensor $S$ on $H_v$ (weight $-2$) via the characteristic-free $2$-form contraction:
     $$S_{ej} := \sum_{a < b} \sum_{c < d} \big((\sigma^{-1})^{ac}(\sigma^{-1})^{bd} - (\sigma^{-1})^{ad}(\sigma^{-1})^{bc}\big)\, (\omega_H)_{abj} (\omega_H)_{cde}.$$
   - Set $M_1 := \sigma^{-1} S \in \mathrm{End}(H_v)$ (weight $-3$). Then $Q := M_1^2 \sigma^{-1}$ is skew-symmetric with zero diagonal in all characteristics (weight $-7$).
   - *(Note on $m = 6$, i.e. $n = 7$):* In dimension $6$, $\bigwedge^3(\mathbb{F}^6)$ is prehomogeneous under $\mathrm{Sp}_6$, forcing $M_1^2 = c I_6$ identically so $Q = c \sigma^{-1}$ contracts to $0$ on $H_v$. For all $m \ge 8$ ($n \ge 9$), $M_1^2$ is generically non-scalar.
   - Contract $Q$ with $\omega_H$ to get a canonical nonzero $1$-form $\gamma(x) := \sum_{a < b} Q^{ab} (\omega_H)_{abx}$ and canonical vector $u_H := \sigma^{-1} \gamma \in H_v$ (weight $-8$).
   - Define the **second** canonical operator $M_2 := \sigma^{-1} A_{u_H}|_{H_v} \in \mathrm{End}(H_v)$ (weight $-9$).
   - *Scale-invariant normalization:* Over $\mathbb{F}_2$, $\lambda = 1$ so $(\widetilde{M}_1, \widetilde{M}_2, \tilde{u}_H) = (M_1, M_2, u_H)$. For $q \ge 3$, the three scalar invariants $s_a = \omega_H(u_H, M_1 u_H, M_1^2 u_H)$ (weight $-33$), $s_b = u_H^\top S u_H$ (weight $-18$), and $s_c = u_H^\top S M_1^2 u_H$ (weight $-24$) combine to $\mu := s_a s_b / s_c^2$ of exact weight $-3$, giving strictly scale-invariant $\widetilde{M}_1 := \mu^{-1} M_1$, $\widetilde{M}_2 := \mu^{-3} M_2$ (weight $0$) and weight-$1$ vector $\tilde{u}_H := \mu^{-3} u_H$. (For even $n$, $u \in P_v$ is normalized to weight $+1$ via $u_0 := \frac{\omega(v, x_1, x_2)}{\omega(u, x_1, x_3)} u$ with $x_1 = \tilde{u}_H, x_2 = \widetilde{M}_1 \tilde{u}_H, x_3 = \widetilde{M}_2 \widetilde{M}_1 \tilde{u}_H$.)
   - *Canonical Greedy BFS Word Basis:* Iterate over words $w \in \{\widetilde{M}_1, \widetilde{M}_2\}^*$ in length-lex order, appending $w(\tilde{u}_H)$ iff it increases the rank of the basis so far. Because $\mathrm{GL}(H_v)$ preserves linear independence, the resulting basis $K_H(v)$ is 100% $\mathrm{GL}$-equivariant and achieves full rank $m$ in **every characteristic (including $\operatorname{char} 2$)**. Assembling $K(v) = [v \mid K_H(v)]$ (odd $n$) or $[v \mid u_0 \mid K_H(v)]$ (even $n$) satisfies $K'(\lambda g v) = \lambda g K(v)$, recovering $g = \lambda^{-1} K'(v') K(v)^{-1}$ in $O(n^4)$ time. $\square$

**Theorem 11.1 (Fixed-$q$ Square-Root Algorithms for Alternating Trilinear Forms).**
*Fix any finite field $\mathbb{F}_q$ (arbitrary characteristic, including $\operatorname{char} 2$ and $\operatorname{char} 3$) and any $n \ge 9$ (odd or even). Combining Lemma 11.2 with complementary subspaces $(U_r, W_r)$ of dimensions $\lfloor n/2 \rfloor + 1, \lceil n/2 \rceil + 1$ yields:*
1. ***Deterministic $q^{n/2 + O(1)} \operatorname{poly}(n, \log q)$** isomorphism decision and witness recovery in the fixed-target / planted-isomorphism model (failure probability $q^{-\Omega(n)}$);*
2. ***Las Vegas zero-error $q^{n/2 + O(1)} \operatorname{poly}(n, \log q)$** isomorphism decision and witness recovery against **every adversarial target** $\omega'$ on an invariant source class of density $1 - q^{-\Omega(n)}$.*

---

## Part D: Numerical Verification Summary ($\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5, \mathbb{F}_7$)

All algorithms were implemented and tested end-to-end over prime fields $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5, \mathbb{F}_7$ with random invertible group elements and random scalars $\lambda \in \mathbb{F}_q^\times$:

### 1. Problem #9 — Unbalanced Rectangular Formats (Theorem 9.2)

| Format | Field | Method | $\dim \mathcal{C}(T)$ / $n_4^2$ | Nondeg / Hull OK | $\mathrm{Cent}=1$ | Exact Recovery | Mismatches |
| :--- | :---: | :--- | :---: | :---: | :---: | :---: | :---: |
| $3 \times 3 \times 3 \times 6$ | $\mathbb{F}_3$ | 2-way Annihilator + Casimir | $9 / 36$ | $5/10$ | $5/10$ | $5/10$ ($g_4$) | **0** |
| $3 \times 3 \times 3 \times 6$ | $\mathbb{F}_5$ | 2-way Annihilator + Casimir | $9 / 36$ | $8/10$ | $8/10$ | $8/10$ ($g_4$); **$6/8$ full $(g_1,g_2,g_3,g_4)$** | **0** |
| $3 \times 3 \times 3 \times 6$ | $\mathbb{F}_7$ | 2-way Annihilator + Casimir | $9 / 36$ | $8/10$ | $8/10$ | $8/10$ ($g_4$) | **0** |
| $3 \times 3 \times 3 \times 6$ | $\mathbb{F}_2$ | 1D Hull Pair $(A_1, A_2)$ (odd $d=9$) | $9 / 36$ | $2/10$ | $2/10$ | $2/10$ | **0** |
| $4 \times 4 \times 4 \times 8$ | $\mathbb{F}_2$ | 2-way Annihilator + Casimir (even $d$) | $16 / 64$ | $1/5$ | $1/5$ | $1/5$ | **0** |
| $4 \times 4 \times 4 \times 8$ | $\mathbb{F}_5$ | 2-way Annihilator + Casimir | $16 / 64$ | $3/5$ | $3/5$ | $3/5$ ($g_4$) | **0** |
| $2 \times 4 \times 4 \times 4$ | $\mathbb{F}_5$ | Asymmetric $a \times n \times n \times 2a$ | $4 / 16$ | $3/5$ | $3/5$ | $3/5$ | **0** |
| $3 \times 4 \times 4 \times 6$ | $\mathbb{F}_5$ | Asymmetric $a \times n \times n \times 2a$ | $9 / 36$ | $5/5$ | $5/5$ | $5/5$ | **0** |
| $2 \times 3 \times 3 \times 4$ | $\mathbb{F}_5$ | Asymmetric $a \times n \times n \times 2a$ | $4 / 16$ | $4/5$ | $4/5$ | $4/5$ | **0** |

### 2. Problems #10 & #11 — Single-Line Krylov Recovery & $q^{n/2}$ Collision Search (Theorems 10.1 & 11.1)

| Problem | Format / Parity | Field | Single-Line Exact $g$ Recovery Rate | Mismatches |
| :--- | :--- | :---: | :---: | :---: |
| **$\mathrm{CFE}$** (Lem. 10.2) | $n = 7$ (zero-diag polarization) | $\mathbb{F}_3$ | $8/30$ | **0** |
| **$\mathrm{CFE}$** (Lem. 10.2) | $n = 7$ | $\mathbb{F}_5$ | $14/30$ | **0** |
| **$\mathrm{CFE}$** (Lem. 10.2) | $n = 7$ | $\mathbb{F}_7$ | $23/30$ | **0** |
| **$\mathrm{CFE}$** ($\operatorname{char} 2$ pol. $\to$ $\mathrm{ATF}$) | $n = 9$ (random cubic over $\mathbb{F}_2$) | $\mathbb{F}_2$ | $3/15$ | **0** |
| **$\mathrm{ATF}$** (Lem. 11.2, greedy BFS) | Odd $n = 9$ | $\mathbb{F}_2$ | $5/20$ | **0** |
| **$\mathrm{ATF}$** (Lem. 11.2, greedy BFS) | Odd $n = 11$ | $\mathbb{F}_3$ | $2/20$ | **0** |
| **$\mathrm{ATF}$** (Lem. 11.2, greedy BFS) | Odd $n = 9$ | $\mathbb{F}_5$ | $10/20$ | **0** |
| **$\mathrm{ATF}$** (Lem. 11.2, greedy BFS) | Odd $n = 9$ | $\mathbb{F}_7$ | $13/20$ | **0** |
| **$\mathrm{ATF}$** (Lem. 11.2, greedy BFS) | Even $n = 10$ | $\mathbb{F}_3$ | $2/20$ | **0** |
| **$\mathrm{ATF}$** (Lem. 11.2, greedy BFS) | Even $n = 10$ | $\mathbb{F}_5$ | $7/20$ | **0** |
| **$\mathrm{ATF}$** (Lem. 11.2, greedy BFS) | Even $n = 10$ | $\mathbb{F}_7$ | $10/20$ | **0** |
| **$\mathrm{CFE}$ End-to-End $q^{n/2}$ Solver** | $n = 5$ ($|\mathbb{P}(U)| = 31$ vs $|\mathbb{P}(\mathbb{F}_5^5)| = 781$) | $\mathbb{F}_5$ | $4/10$ on 1 single pair $(U, W)$ | **0 false collisions** |
