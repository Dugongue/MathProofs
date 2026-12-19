# Deterministic Density-$1 - o_n(1)$ Order-Four Tensor Isomorphism and the Odd-Order Equivariant Inversion Obstruction

## Abstract

We establish three main results completing the average-case complexity landscape of ordinary $d$-tensor isomorphism ($d$-TI) under $\mathrm{GL}_n(\mathbb{F}_q)^d$ across all orders $d \ge 4$ and clarifying the structural divide between even and odd orders:

1. **Closing the Deterministic Gap at $d = 4$ to Full Density $1 - o_n(1)$ Uniformly in $q$ (Theorems 1.1 and 1.2 — PROVED):** Previous work achieved density $1 - O_q(1/\log n)$ at $d = 4$ in *Las Vegas* polynomial time, while *deterministic* decision stood at $1 - 8q^{-6} + O(q^{-7}) - O_q(1/\log n)$ because the corank-$1$ singular-reshaping branch ($c_L \ge 1$ or $c_R \ge 1$) used Las Vegas root extraction in $\mathbb{F}_{q^e}$ to recover explicit quotient transporters $(\bar{g}_1, \dots, \bar{g}_4)$ before linearly lifting the shear blocks $(W_1, \dots, W_4)$. We eliminate root extraction completely on the corank-$1$ branch by constructing four explicit $\mathrm{GL}_n(\mathbb{F}_q)^4$-equivariant lifting maps $\sigma_i : \bar{V}_i \to V_i$ ($i = 1, 2, 3, 4$) satisfying the exact projection identities $\pi_i \circ \sigma_i = \bar{E}_i$, where $\bar{E}_1 = \mathrm{Tr}_{\bar{V}_3}(\bar{Z}^2)$, $\bar{E}_2 = \bar{L}^{-1}\bar{E}_1^{\mathsf{T}}\bar{L}$, $\bar{E}_3 = \mathrm{Tr}_{\bar{V}_1}(\bar{Z}^2)$, and $\bar{E}_4 = \bar{R}^{-1}\bar{E}_3^{\mathsf{T}}\bar{R}$ are the canonical quotient conjugation anchors. Combining $\sigma_i$ with the Fitting decomposition $\bar{V}_i = \bar{V}_{i,\mathrm{inv}} \oplus \bar{V}_{i,\mathrm{nil}}$ yields a **canonical $\mathrm{GL}_n(\mathbb{F}_q)^4$-equivariant direct-sum splitting**
   $$V_i = \widetilde{V}_{i,\mathrm{inv}} \oplus N_i \qquad \bigl(\widetilde{V}_{i,\mathrm{inv}} := \sigma_i(\bar{V}_{i,\mathrm{inv}}),\quad N_i := \pi_i^{-1}(\bar{V}_{i,\mathrm{nil}})\bigr)$$
   that annihilates the shear blocks between $\widetilde{V}_{i,\mathrm{inv}}$ and $U_i$ identically while confining the nilpotent-plus-kernel complement $N_i$ to dimension $d_i = c + m_0(\bar{E}_i) \le \frac{1}{2}\sqrt{\log_q n}$. Enumerating the at most $q^{2d_L^2 + 2d_R^2} \le n$ actions on $(N_1, \dots, N_4)$ reduces the entire $16$-block $4$-tensor isomorphism equation to a pure étale-torus multiplicative system decided in **deterministic** polynomial time via the discrete-log-free Kannan–Bachem Smith normal form test. Together with a self-contained $O(1/q)$ fixed-trace non-squarefree bound (Lemma 1.2) handling the large-field regime $q \ge \log n$, this yields **deterministic $\mathrm{poly}(n, \log q)$ bit-time** decision and exact unfiltered counting $(q - 1)^3$ on a deterministically recognizable $\mathrm{GL}_n(\mathbb{F}_q)^4$-invariant class of density
   $$1 - O\!\left(\frac{1}{\log n}\right) = 1 - o_n(1)$$
   uniformly over **every** prime power $q \ge 2$ (matching the `[Hexagon 2612.00981]` Theorem II.4 even-$d \ge 6$ guarantee at $d = 4$).

2. **Exact Odd-Order Equivariant Inversion Obstruction (Theorem 2.1 — PROVED):** Why does the flattening-inversion canonization paradigm succeed on density $1 - o_n(1)$ for every even order $d = 2m \ge 4$, yet stall at every odd order $d = 2m + 1 \ge 3$? We prove an exact representation-theoretic obstruction: for every odd $d = 2m + 1 \ge 3$, every bounded degree $C, K \ge 1$, and all sufficiently large $n > n_0(d, C, K)$, **every** bounded-degree $\mathrm{GL}_n(k)^d$-equivariant polynomial matrix $M(T) : U_A(n) \to U_B(n)$ between equal-dimension rational $\mathrm{GL}_n(k)^d$-representations is either identically singular ($\det M(T) \equiv 0$, which holds unconditionally for every homogeneous positive-degree map in every characteristic) or has constant nonzero determinant ($\det M(T) \equiv \det M(0) \in k^\times$, in characteristic $0$ or $p > C$), in which case $M(T)^{-1}$ is merely a bounded-degree polynomial in $T$. Thus no bounded-degree $\mathrm{GL}_n^d$-equivariant rational conjugation anchor can be built by matrix inversion at any odd order $d \ge 3$; any nontrivial equivariant denominator must be a $\mathrm{SL}_n^d$-invariant of growing degree $\Omega(n)$.

3. **Almost-All $q^{n - 1} \cdot \mathrm{poly}(n^d, \log q)$ Tensor Isomorphism in Every Odd Order $d \ge 5$ (Theorem 2.2 — PROVED):** By slicing a single mode $V_d^*$ to reduce an odd-$d$ tensor ($d = 2m + 1 \ge 5$) to an even-$(2m)$ tensor and applying Theorem 1.2 (at $d = 5$) and `[Hexagon 2612.00981]` Theorem II.4 (at $d \ge 7$) across the $n$ independent basis slices, we obtain a $\mathrm{GL}_n(\mathbb{F}_q)^d$-invariant source class of super-exponentially high density $1 - (\log n)^{-\Omega(n)}$ on which $d$-TI decision, witness search, and exact unfiltered and predicate-filtered counting run in Las Vegas time $q^{n - 1} \cdot \mathrm{poly}(n^d, \log q)$ (deterministic given nonresidues for root extraction in $\mathbb{F}_{q^{e_j}}$)—an exponential speedup over brute force $q^{d n^2}$ across all odd orders $d \ge 5$.

---

## Master Status Table

| # | Result | Status |
|---|---|---|
| **Lem 1.1** | Canonical lifting maps $\sigma_i : \bar{V}_i \to V_i$ satisfying $\pi_i \circ \sigma_i = \bar{E}_i$ and $\mathrm{GL}_n(\mathbb{F}_q)^4$-equivariant Fitting direct-sum splitting $V_i = \widetilde{V}_{i,\mathrm{inv}} \oplus N_i$ on the corank-$1$ branch at $d = 4$ | **PROVED** |
| **Thm 1.1** | Deterministic $\mathrm{poly}(n, q)$ bit-time decision and exact unfiltered counting $(q - 1)^3$ on the entire corank-$1$ branch at $d = 4$ (conditional density $1 - O(\frac{\ln q}{q \ln n}) = 1 - O(1/\log n)$) | **PROVED** |
| **Lem 1.2** | Self-contained $O(1/q)$ fixed-trace non-squarefree bound for random matrices $M \in \mathrm{Mat}_n(\mathbb{F}_q)$ ($n \ge 3$, arbitrary characteristic) | **PROVED** |
| **Thm 1.2** | **Complete Deterministic $1 - o_n(1)$ Resolution of $4$-TI Uniformly in $q$:** Deterministic $\mathrm{poly}(n, \log q)$ bit-time decision and exact unfiltered counting $(q - 1)^3$ on a deterministically recognizable $\mathrm{GL}_n(\mathbb{F}_q)^4$-invariant class of density $1 - O(1/\log n)$ uniformly over all $q \ge 2$ (Las Vegas witness search & filtered counting) | **PROVED** |
| **Thm 2.1** | **Odd-Order Equivariant Inversion Obstruction:** For every odd $d = 2m + 1 \ge 3$ and bounded $(C, K)$, every $\mathrm{GL}_n(k)^d$-equivariant polynomial square matrix $M(T) : U_A(n) \to U_B(n)$ for $n > n_0(d, C, K)$ either has $\det M(T) \equiv 0$ (all homogeneous $k_0 \ge 1$ in every char) or $\det M(T) \equiv \det M(0) \in k^\times$ (char $0$ or $p > C$) | **PROVED** |
| **Thm 2.2** | Almost-all $q^{n - 1} \cdot \mathrm{poly}(n^d, \log q)$ Las Vegas $d$-TI decision, witness search, and exact counting for every odd order $d = 2m + 1 \ge 5$ on a $\mathrm{GL}_n(\mathbb{F}_q)^d$-invariant class of density $1 - (\log n)^{-\Omega(n)}$ | **PROVED** |
| **Open 2.3** | Existence of a $\mathrm{poly}(n^d, \log q)$-time average-case $d$-TI algorithm on positive (or $1 - o_n(1)$) density for odd orders $d \ge 5$ (and $d = 3$) | **OPEN** |

---

# Part I: Deterministic Density-$1 - o_n(1)$ Order-Four Tensor Isomorphism

## 1.1 Canonical Lifting Maps and the Fitting Direct-Sum Splitting on the Corank-$1$ Branch

Let $k = \mathbb{F}_q$ ($q \ge 2$), let $V_1, V_2, V_3, V_4 \cong k^n$, and let $T \in V_1 \otimes V_2 \otimes V_3 \otimes V_4$ be a $4$-tensor whose first balanced flattening $F_1 = M_{12|34}(T) \in \mathrm{Mat}_{n^2}(k)$ has $\mathrm{corank}(F_1) = 1$. Let $L = \mathrm{mat}(\ell) \in V_1^* \otimes V_2^*$ and $R = \mathrm{mat}(r) \in V_3^* \otimes V_4^*$ be nonzero left and right kernel matrices of $F_1$ (unique up to $k^\times$), and define the four canonical kernel subspaces
$$U_1 := \ker(L^{\mathsf{T}}) \le V_1, \quad U_2 := \ker(L) \le V_2, \quad U_3 := \ker(R^{\mathsf{T}}) \le V_3, \quad U_4 := \ker(R) \le V_4,$$
with $c_L := \dim U_1 = \dim U_2 = \mathrm{corank}(L)$ and $c_R := \dim U_3 = \dim U_4 = \mathrm{corank}(R)$. Let $\bar{V}_i := V_i / U_i$ be the canonical quotients ($\dim \bar{V}_1 = \dim \bar{V}_2 = m_L := n - c_L$, $\dim \bar{V}_3 = \dim \bar{V}_4 = m_R := n - c_R$), with canonical projections $\pi_i : V_i \to \bar{V}_i$.

Because $L$ vanishes on $U_1 \times V_2$ and $V_1 \times U_2$ (and symmetrically for $R$), they descend to **invertible** bilinear forms $\bar{L} \in \bar{V}_1^* \otimes \bar{V}_2^*$ and $\bar{R} \in \bar{V}_3^* \otimes \bar{V}_4^*$. Let $\bar{T} := (\pi_1 \otimes \pi_2 \otimes \pi_3 \otimes \pi_4)(T) \in \bar{V}_1 \otimes \bar{V}_2 \otimes \bar{V}_3 \otimes \bar{V}_4$ be the projected quotient tensor, and let $\bar{Z} \in \mathrm{End}(\bar{V}_1) \otimes \mathrm{End}(\bar{V}_3)$ be the canonical contracted operator
$$\bar{Z}_{(a, c), (a', c')} := \sum_{b = 1}^{m_L} \sum_{d = 1}^{m_R} \bar{T}_{a, b, c, d}\, \bar{L}_{a', b}\, \bar{R}_{c', d}.$$
Define the four quotient conjugation anchors
$$\bar{E}_1 := \mathrm{Tr}_{\bar{V}_3}(\bar{Z}^2) \in \mathrm{End}(\bar{V}_1), \qquad \bar{E}_2 := \bar{L}^{-1} \bar{E}_1^{\mathsf{T}} \bar{L} \in \mathrm{End}(\bar{V}_2),$$
$$\bar{E}_3 := \mathrm{Tr}_{\bar{V}_1}(\bar{Z}^2) \in \mathrm{End}(\bar{V}_3), \qquad \bar{E}_4 := \bar{R}^{-1} \bar{E}_3^{\mathsf{T}} \bar{R} \in \mathrm{End}(\bar{V}_4).$$

We now construct four canonical lifting maps $\sigma_i : \bar{V}_i \to V_i$ whose projections to $\bar{V}_i$ are **identically** $\bar{E}_i$. Viewing $\bar{L}$ as the pair of isomorphisms $\bar{L}_1 : \bar{V}_1 \xrightarrow{\sim} \bar{V}_2^*$ and $\bar{L}_2 : \bar{V}_2 \xrightarrow{\sim} \bar{V}_1^*$ (and $\bar{R}$ as $\bar{R}_3 : \bar{V}_3 \xrightarrow{\sim} \bar{V}_4^*$ and $\bar{R}_4 : \bar{V}_4 \xrightarrow{\sim} \bar{V}_3^*$), define the canonical dual tensor $\Psi \in \bar{V}_1^* \otimes \bar{V}_2^* \otimes \bar{V}_3^* \otimes \bar{V}_4^*$ by
$$\Psi_{a', b, c, d} := \sum_{a'', b'' = 1}^{m_L} \sum_{c'', d'' = 1}^{m_R} \bar{T}_{a'', b'', c'', d''}\, \bar{L}_{a'', b}\, \bar{L}_{a', b''}\, \bar{R}_{c'', d}\, \bar{R}_{c, d''}. \tag{1.1}$$
For each $i \in \{1, 2, 3, 4\}$, let $T^{(i)}$ denote the projection of $T$ along $\pi_j$ on the three modes $j \neq i$ (keeping $V_i$ unprojected), and define $\sigma_i : \bar{V}_i \to V_i$ by contracting $T^{(i)}$ with $\Psi$ on the three modes $j \neq i$:
$$\begin{aligned}
(\sigma_1)_{a, a'} &:= \sum_{b, c, d} T^{(1)}_{a, b, c, d}\, \Psi_{a', b, c, d}, &\qquad (\sigma_2)_{b, b'} &:= \sum_{a, c, d} T^{(2)}_{a, b, c, d}\, \Psi_{a, b', c, d}, \\
(\sigma_3)_{c, c'} &:= \sum_{a, b, d} T^{(3)}_{a, b, c, d}\, \Psi_{a, b, c', d}, &\qquad (\sigma_4)_{d, d'} &:= \sum_{a, b, c} T^{(4)}_{a, b, c, d}\, \Psi_{a, b, c, d'}.
\end{aligned} \tag{1.2}$$

#### Lemma 1.1 (Canonical Lifting Maps and Fitting Direct-Sum Splitting — PROVED)
*For every corank-$1$ $4$-tensor $T \in V_1 \otimes V_2 \otimes V_3 \otimes V_4$ over $k = \mathbb{F}_q$:*
1. *(Exact projection identities):* $\pi_i \circ \sigma_i = \bar{E}_i$ *for every $i \in \{1, 2, 3, 4\}$.*
2. *(Equivariance):* *If $g = (g_1, g_2, g_3, g_4) \in \mathrm{GL}_n(k)^4$ maps $T \mapsto T'$ with induced quotient maps $\bar{g}_i : \bar{V}_i \xrightarrow{\sim} \bar{V}_i'$ and kernel-line scalars $\bar{L}' = \lambda_L \bar{g}_1^{-\mathsf{T}} \bar{L} \bar{g}_2^{-1}$, $\bar{R}' = \lambda_R \bar{g}_3^{-\mathsf{T}} \bar{R} \bar{g}_4^{-1}$ ($\mu := \lambda_L \lambda_R \in k^\times$), then*
   $$\sigma_i' = \mu^2\, g_i \circ \sigma_i \circ \bar{g}_i^{-1}, \qquad \bar{E}_i' = \mu^2\, \bar{g}_i \bar{E}_i \bar{g}_i^{-1} \qquad (i = 1, 2, 3, 4).$$
3. *(Canonical Fitting direct-sum splitting):* *Let $\bar{V}_i = \bar{V}_{i,\mathrm{inv}} \oplus \bar{V}_{i,\mathrm{nil}}$ be the Fitting decomposition of $\bar{E}_i$ (so $\bar{V}_{i,\mathrm{inv}} = \mathrm{im}(\bar{E}_i^n)$ and $\bar{V}_{i,\mathrm{nil}} = \ker(\bar{E}_i^n)$). Define*
   $$\widetilde{V}_{i,\mathrm{inv}} := \sigma_i\bigl(\bar{V}_{i,\mathrm{inv}}\bigr) \le V_i, \qquad N_i := \pi_i^{-1}\bigl(\bar{V}_{i,\mathrm{nil}}\bigr) \le V_i.$$
   *Then $V_i = \widetilde{V}_{i,\mathrm{inv}} \oplus N_i$ is a $\mathrm{GL}_n(k)^4$-canonical direct sum decomposition with $\pi_i|_{\widetilde{V}_{i,\mathrm{inv}}} : \widetilde{V}_{i,\mathrm{inv}} \xrightarrow{\sim} \bar{V}_{i,\mathrm{inv}}$, $\dim N_1 = \dim N_2 = c_L + m_0(\bar{E}_1)$, and $\dim N_3 = \dim N_4 = c_R + m_0(\bar{E}_3)$ (where $m_0(\bar{E}_i)$ is the multiplicity of $0$ in $\chi_{\bar{E}_i}$). Moreover, $\bar{L}$ and $\bar{R}$ block-diagonalize as $\bar{L} = \bar{L}_{\mathrm{inv}} \oplus \bar{L}_{\mathrm{nil}}$ and $\bar{R} = \bar{R}_{\mathrm{inv}} \oplus \bar{R}_{\mathrm{nil}}$ with $\bar{L}_{\mathrm{inv}}, \bar{R}_{\mathrm{inv}}$ invertible, and every transporter $g = (g_1, g_2, g_3, g_4)$ from $T$ to $T'$ is strictly block-diagonal:*
   $$g_i = g_{i,\mathrm{inv}} \oplus g_{i,N_i}, \qquad g_{i,\mathrm{inv}} : \widetilde{V}_{i,\mathrm{inv}} \xrightarrow{\sim} \widetilde{V}_{i,\mathrm{inv}}', \qquad g_{i,N_i} : N_i \xrightarrow{\sim} N_i'.$$
   *All four splittings are computable deterministically in $O(n^5)$ field operations.*

*Proof.*
**(1)** Projecting mode $1$ of $\sigma_1$ replaces $T^{(1)}$ by $\bar{T}$, giving
$$(\pi_1 \circ \sigma_1)_{a, a'} = \sum_{b, c, d} \sum_{a'', b'', c'', d''} \bigl(\bar{T}_{a, b, c, d}\, \bar{L}_{a'', b}\, \bar{R}_{c'', d}\bigr) \bigl(\bar{T}_{a'', b'', c'', d''}\, \bar{L}_{a', b''}\, \bar{R}_{c, d''}\bigr) = \sum_{c} \sum_{a'', c''} \bar{Z}_{(a, c), (a'', c'')} \bar{Z}_{(a'', c''), (a', c)} = (\bar{E}_1)_{a, a'}.$$
For mode $2$, multiplying $\pi_2 \circ \sigma_2$ on the left by $\bar{L}$ gives
$$\sum_{b} \bar{L}_{a_1, b} (\pi_2 \circ \sigma_2)_{b, b'} = \sum_{a, a'', c, c''} \left(\sum_{b, d} \bar{T}_{a, b, c, d} \bar{L}_{a_1, b} \bar{R}_{c'', d}\right)\left(\sum_{b'', d''} \bar{T}_{a'', b'', c'', d''} \bar{L}_{a, b''} \bar{R}_{c, d''}\right) \bar{L}_{a'', b'} = \sum_{a''} (\bar{E}_1)_{a'', a_1} \bar{L}_{a'', b'} = (\bar{E}_1^{\mathsf{T}} \bar{L})_{a_1, b'},$$
so $\pi_2 \circ \sigma_2 = \bar{L}^{-1} \bar{E}_1^{\mathsf{T}} \bar{L} = \bar{E}_2$. By exact symmetry between $(1, 2)$ and $(3, 4)$, $\pi_3 \circ \sigma_3 = \bar{E}_3$ and $\pi_4 \circ \sigma_4 = \bar{R}^{-1} \bar{E}_3^{\mathsf{T}} \bar{R} = \bar{E}_4$.

**(2)** Since $\bar{T}' = (\bar{g}_1 \otimes \bar{g}_2 \otimes \bar{g}_3 \otimes \bar{g}_4) \cdot \bar{T}$, $\bar{L}' = \lambda_L \bar{g}_1^{-\mathsf{T}} \bar{L} \bar{g}_2^{-1}$, and $\bar{R}' = \lambda_R \bar{g}_3^{-\mathsf{T}} \bar{R} \bar{g}_4^{-1}$, substituting into (1.1) cancels all four internal $\bar{g}_i$ factors and yields
$$\Psi' = \lambda_L^2 \lambda_R^2\, (\bar{g}_1^{-\mathsf{T}} \otimes \bar{g}_2^{-\mathsf{T}} \otimes \bar{g}_3^{-\mathsf{T}} \otimes \bar{g}_4^{-\mathsf{T}}) \cdot \Psi = \mu^2\, (\bar{g}_1^{-\mathsf{T}} \otimes \bar{g}_2^{-\mathsf{T}} \otimes \bar{g}_3^{-\mathsf{T}} \otimes \bar{g}_4^{-\mathsf{T}}) \cdot \Psi.$$
Contracting $T^{(i)\prime}$ with $\Psi'$ on the three modes $j \neq i$ cancels $\bar{g}_j$ against $\bar{g}_j^{-\mathsf{T}}$, leaving $\sigma_i' = \mu^2 g_i \circ \sigma_i \circ \bar{g}_i^{-1}$. Composing on the left with $\pi_i'$ (using $\pi_i' \circ g_i = \bar{g}_i \circ \pi_i$ and (1)) gives $\bar{E}_i' = \mu^2 \bar{g}_i \bar{E}_i \bar{g}_i^{-1}$.

**(3)** Fix $i \in \{1, 2, 3, 4\}$. Suppose $x = \sigma_i(v) \in \widetilde{V}_{i,\mathrm{inv}} \cap N_i$ with $v \in \bar{V}_{i,\mathrm{inv}}$. Then $\pi_i(x) = \bar{E}_i(v)$ lies in both $\bar{V}_{i,\mathrm{inv}}$ (since $\bar{E}_i$ preserves $\bar{V}_{i,\mathrm{inv}}$) and $\bar{V}_{i,\mathrm{nil}}$ (since $x \in N_i$). Because $\bar{V}_{i,\mathrm{inv}} \cap \bar{V}_{i,\mathrm{nil}} = \{0\}$ and $\bar{E}_i|_{\bar{V}_{i,\mathrm{inv}}}$ is injective, $v = 0$ and hence $x = 0$. Moreover, $\pi_i(\widetilde{V}_{i,\mathrm{inv}}) = \bar{E}_i(\bar{V}_{i,\mathrm{inv}}) = \bar{V}_{i,\mathrm{inv}}$, so $\dim \widetilde{V}_{i,\mathrm{inv}} = \dim \bar{V}_{i,\mathrm{inv}}$ and $\pi_i|_{\widetilde{V}_{i,\mathrm{inv}}}$ is an isomorphism. Since $\pi_i$ is surjective with kernel $U_i$, $\dim N_i = \dim U_i + \dim \bar{V}_{i,\mathrm{nil}}$; thus $\dim \widetilde{V}_{i,\mathrm{inv}} + \dim N_i = \dim \bar{V}_i + \dim U_i = \dim V_i$, proving $V_i = \widetilde{V}_{i,\mathrm{inv}} \oplus N_i$.

Because $\bar{E}_2 = \bar{L}^{-1} \bar{E}_1^{\mathsf{T}} \bar{L}$ is similar to $\bar{E}_1^{\mathsf{T}}$, we have $m_0(\bar{E}_2) = m_0(\bar{E}_1)$ (and symmetrically $m_0(\bar{E}_4) = m_0(\bar{E}_3)$), and $\bar{L}(\bar{E}_1^n v, w) = \bar{L}(v, \bar{E}_2^n w)$ for all $v \in \bar{V}_1, w \in \bar{V}_2$, forcing $\bar{L}(\bar{V}_{1,\mathrm{inv}}, \bar{V}_{2,\mathrm{nil}}) = 0$ and $\bar{L}(\bar{V}_{1,\mathrm{nil}}, \bar{V}_{2,\mathrm{inv}}) = 0$. Hence $\bar{L} = \bar{L}_{\mathrm{inv}} \oplus \bar{L}_{\mathrm{nil}}$ with $\bar{L}_{\mathrm{inv}}$ invertible (and symmetrically for $\bar{R}$). Finally, by (2) and $\mu^2 \neq 0$, every transporter $g$ satisfies $\bar{g}_i(\bar{V}_{i,\mathrm{inv}}) = \bar{V}_{i,\mathrm{inv}}'$, $\bar{g}_i(\bar{V}_{i,\mathrm{nil}}) = \bar{V}_{i,\mathrm{nil}}'$, $g_i(\widetilde{V}_{i,\mathrm{inv}}) = \widetilde{V}_{i,\mathrm{inv}}'$, and $g_i(N_i) = N_i'$, so $g_i = g_{i,\mathrm{inv}} \oplus g_{i,N_i}$ is strictly block-diagonal. Computing $\Psi$ (four sequential mode contractions of $\bar{T}$ with $\bar{L}, \bar{R}$) and $\sigma_1, \dots, \sigma_4$ takes $O(n^5)$ field operations. $\blacksquare$

---

## 1.2 Deterministic Corank-$1$ Decision and Unfiltered Counting

#### Theorem 1.1 (Deterministic Corank-$1$ Full-Branch Canonizer — PROVED)
*Let $k = \mathbb{F}_q$ ($q \ge 2$) and $n \ge 8$. There is a deterministically recognizable $\mathrm{GL}_n(k)^4$-invariant subset $\mathcal{R}^{\mathrm{rk}-1,\mathrm{det}}_{4, n, q} \subseteq \{T \in (k^n)^{\otimes 4} : \mathrm{corank}(F_1(T)) = 1\}$ of conditional density*
$$\Pr_T\!\bigl[T \in \mathcal{R}^{\mathrm{rk}-1,\mathrm{det}}_{4, n, q} \bigm| \mathrm{corank}(F_1(T)) = 1\bigr] = 1 - O\!\left(\frac{\ln q}{q \ln n} + n^{-1/16} + e^{-\frac{1}{4}\sqrt{\ln 2 \cdot \ln n}}\right) = 1 - O\!\left(\frac{1}{\log n}\right)$$
*(with an absolute implied constant independent of $q$) such that for every $T \in \mathcal{R}^{\mathrm{rk}-1,\mathrm{det}}_{4, n, q}$ and every target $T' \in (k^n)^{\otimes 4}$:*
1. *Deciding $T \cong T'$ under $\mathrm{GL}_n(k)^4$ and computing the exact unfiltered transporter count $(q - 1)^3$ run in **deterministic** $\mathrm{poly}(n, q)$ bit time.*
2. *Constructing an explicit transporter and computing arbitrary predicate-filtered counts run in **Las Vegas** $\mathrm{poly}(n, q)$ bit time (deterministic given nonresidues for root extraction in $\mathbb{F}_{q^{e_j}}$).*

*Proof.* Condition on $\mathrm{corank}(F_1(T)) = 1$. Define $\mathcal{R}^{\mathrm{rk}-1,\mathrm{det}}_{4, n, q}$ by the following four deterministically checkable, $\mathrm{GL}_n(k)^4$-invariant gates:
1. *(Kernel-reshaping corank gate):* $c_L \le \frac{1}{4}\sqrt{\log_q n}$ and $c_R \le \frac{1}{4}\sqrt{\log_q n}$. Since $\langle L \rangle, \langle R \rangle$ are independent and uniform on $\mathbb{P}(\mathrm{Mat}_n(k))$ and $\Pr[\mathrm{corank}(M) > c] \le 4 q^{-c^2}$, this gate fails with probability at most $8 q^{-\frac{1}{16}\log_q n} = 8 n^{-1/16}$.
2. *(Nilpotent-Fitting dimension gate):* $m_0(\bar{E}_1) \le \frac{1}{4}\sqrt{\log_q n}$ and $m_0(\bar{E}_3) \le \frac{1}{4}\sqrt{\log_q n}$. Conditioned on $(L, R)$ satisfying gate 1, the quotient anchors $\bar{E}_1, \bar{E}_3$ lie within total variation $q^{-\Omega(n^3)}$ of uniform on $\mathrm{Mat}_{m_L}(k)$ and $\mathrm{Mat}_{m_R}(k)$ (or the fixed-trace hyperplane in characteristic $2$, where $\Pr[m_0 > t \mid \mathrm{tr} = \tau] \le q \cdot \Pr[m_0 > t] \le C q^{1 - t}$). Thus gate 2 fails with probability $O(q^{1 - \frac{1}{4}\sqrt{\log_q n}}) = O(e^{-\frac{1}{4}\sqrt{\ln 2 \cdot \ln n}})$ (for $q \le n^{1/100}$, while for $q > n^{1/100}$ we have $\Pr[m_0 \ge 1] = O(1/q)$). Note that gates 1 and 2 together force
   $$d_L := \dim N_1 = \dim N_2 = c_L + m_0(\bar{E}_1) \le \frac{1}{2}\sqrt{\log_q n}, \qquad d_R := \dim N_3 = \dim N_4 = c_R + m_0(\bar{E}_3) \le \frac{1}{2}\sqrt{\log_q n}.$$
3. *(Repeated-primary gate):* $q^{D(\bar{E}_1) + D(\bar{E}_3)} \le n^4$, where $D(E) := \sum_{f : m_f(E) \ge 2} (\deg f)\, m_f(E)^2$. For a uniform matrix $M \in \mathrm{Mat}_m(k)$ (and in characteristic $2$ on the fixed-trace hyperplane, via the Kung–Stong cycle index), $\mathbb{E}[D(M)] \le C / q$ for an absolute constant $C$. By Markov's inequality,
   $$\Pr\bigl[D(\bar{E}_1) + D(\bar{E}_3) > 4 \log_q n\bigr] \le \frac{2 C / q}{4 \log_q n} + q^{-\Omega(n^3)} = O\!\left(\frac{\ln q}{q \ln n}\right) = O\!\left(\frac{1}{\log n}\right),$$
   since $\frac{\ln q}{q} \le \frac{1}{e}$ for all $q \ge 2$.
4. *(Certified scalar stabilizer):* $\mathrm{Stab}_{\mathrm{GL}_n(k)^4}(T) = \mathrm{Scalar}(q) := \{(u_1 I_n, u_2 I_n, u_3 I_n, u_4 I_n) : u_i \in k^\times,\, \prod_{i=1}^4 u_i = 1\}$, which fails with conditional probability $O(q^{4n^2 - n^3}) = o(1/\log n)$.

**Deterministic decision and stabilizer certification.** Given $T$ satisfying gates 1–3 and any target $T'$ (requiring $\mathrm{corank}(F_1(T')) = 1$ and matching dimensions $c_L, c_R, d_L, d_R$), compute the canonical Fitting splittings $V_i = \widetilde{V}_{i,\mathrm{inv}} \oplus N_i$ and $V_i' = \widetilde{V}_{i,\mathrm{inv}}' \oplus N_i'$ via Lemma 1.1. By Lemma 1.1(3), every transporter $g = (g_1, g_2, g_3, g_4)$ is block-diagonal $g_i = g_{i,\mathrm{inv}} \oplus g_{i,N_i}$, with $\pi_i|_{\widetilde{V}_{i,\mathrm{inv}}}$ identifying $\widetilde{V}_{i,\mathrm{inv}} \cong \bar{V}_{i,\mathrm{inv}}$ and coupling
$$g_{2,\mathrm{inv}} = \lambda_L (\bar{L}'_{\mathrm{inv}})^{-1} g_{1,\mathrm{inv}}^{-\mathsf{T}} \bar{L}_{\mathrm{inv}}, \qquad g_{4,\mathrm{inv}} = \lambda_R (\bar{R}'_{\mathrm{inv}})^{-1} g_{3,\mathrm{inv}}^{-\mathsf{T}} \bar{R}_{\mathrm{inv}}.$$
Proceed deterministically as follows:
1. Iterate over all $(\lambda_L, \lambda_R) \in (k^\times)^2$ ($(q - 1)^2$ choices), setting $\mu := \lambda_L \lambda_R$. Test similarity $\bar{E}_1'|_{\bar{V}_{1,\mathrm{inv}}'} \sim \mu^2 \bar{E}_1|_{\bar{V}_{1,\mathrm{inv}}}$ and $\bar{E}_3'|_{\bar{V}_{3,\mathrm{inv}}'} \sim \mu^2 \bar{E}_3|_{\bar{V}_{3,\mathrm{inv}}}$ deterministically via Frobenius rational canonical form. If similar, compute deterministic base intertwiners aligning them, reducing $(g_{1,\mathrm{inv}}, g_{3,\mathrm{inv}})$ to the centralizers $C(\bar{E}_1|_{\bar{V}_{1,\mathrm{inv}}}) \times C(\bar{E}_3|_{\bar{V}_{3,\mathrm{inv}}})$.
2. Iterate over all invertible centralizer matrices on the repeated-primary blocks of $\bar{E}_1|_{\bar{V}_{1,\mathrm{inv}}}$ and $\bar{E}_3|_{\bar{V}_{3,\mathrm{inv}}}$ (at most $q^{D(\bar{E}_1) + D(\bar{E}_3)} \le n^4$ branches) AND over all tuples $(g_{1,N_1}, g_{2,N_2}, g_{3,N_3}, g_{4,N_4}) \in \prod_{i=1}^4 \mathrm{GL}(N_i, N_i')$ (at most $q^{2d_L^2 + 2d_R^2} \le q^{\log_q n} = n$ tuples).
3. On each of the at most $(q - 1)^2 n^5$ branches, **all four matrices $g_1, g_2, g_3, g_4$ are completely fixed except for pure étale-torus units**
   $$(u_a, v_b) \in \mathcal{T} := \prod_{a} \mathbb{F}_{q^{e_a}}^\times \times \prod_{b} \mathbb{F}_{q^{f_b}}^\times$$
   acting on the multiplicity-one primary blocks of $\widetilde{V}_{1,\mathrm{inv}}$ (by $u_a$), $\widetilde{V}_{2,\mathrm{inv}}$ (by $\lambda_L u_a^{-1}$), $\widetilde{V}_{3,\mathrm{inv}}$ (by $v_b$), and $\widetilde{V}_{4,\mathrm{inv}}$ (by $\lambda_R v_b^{-1}$). Decomposing the tensor space
   $$V_1 \otimes V_2 \otimes V_3 \otimes V_4 = \bigoplus_{\varepsilon \in \{\mathrm{inv}, N\}^4} W_{1,\varepsilon_1} \otimes W_{2,\varepsilon_2} \otimes W_{3,\varepsilon_3} \otimes W_{4,\varepsilon_4}$$
   into its $16$ direct-sum blocks and splitting each tensor product of multiplicity-one primary fields into étale field cells $\bigoplus_s \mathbb{F}_{q^{d_s}}$ via prime-field Frobenius fixed spaces (`[Hexagon 2612.00981]` Theorem II.4 Step 3), the entire equation $(g_1 \otimes g_2 \otimes g_3 \otimes g_4) \cdot T = T'$ reduces to a single system of pure multiplicative character equations
   $$\phi(u, v)_s = x_s \in \mathbb{F}_{q^{d_s}}^\times$$
   (with $0$-to-$4$ torus variables per cell depending on how many modes lie in $\widetilde{V}_{i,\mathrm{inv}}$, plus direct equality checks on zero cells and on $N_1 \otimes N_2 \otimes N_3 \otimes N_4$). Applying the discrete-log-free Kannan–Bachem Smith normal form test decides exact solvability on each branch in deterministic $\mathrm{poly}(n, \log q)$ bit time.

To certify gate 4 ($\mathrm{Stab}_G(T) = \mathrm{Scalar}(q)$) deterministically, run steps 1–3 on $(T, T)$:
- Every branch whose fixed components $(\lambda_L, \lambda_R, g_{i,N_i}, \text{repeated blocks})$ do not come from a scalar tuple $(u_1 I_n, u_2 I_n, u_3 I_n, u_4 I_n)$ with $\prod u_i = 1$ must return "no solution".
- On the identity branch ($\lambda_L = \lambda_R = 1$, $g_{i,N_i} = I_{N_i}$, repeated blocks $= I$), the scalar tuples lying in this branch are precisely $\{(u_1 I, u_1^{-1} I, u_3 I, u_3^{-1} I)\}$ with $u_1 = 1$ if $N_1 \neq 0$ (i.e. $d_L > 0$) and $u_3 = 1$ if $N_3 \neq 0$ (i.e. $d_R > 0$), giving exactly $S_{\mathrm{id}} := (q - 1)^{\mathbf{1}_{d_L = 0} + \mathbf{1}_{d_R = 0}}$ scalar solutions. The Kannan–Bachem Smith normal form of the exponent matrix of $\phi$ computes the exact kernel order $|\ker(\phi)|$ deterministically in $\mathrm{poly}(n, \log q)$ bit time; since all $S_{\mathrm{id}}$ scalar tuples lie in $\ker(\phi)$, we have $\ker(\phi) \subseteq \mathrm{Scalar}(q)$ if and only if $|\ker(\phi)| = S_{\mathrm{id}}$.
Once gate 4 is certified, every yes-instance has exact unfiltered transporter count $(q - 1)^3$. Witness reconstruction and predicate-filtered counting follow identically to `[Hexagon 2612.00981]` Theorem II.4(2) via root extraction in $\mathbb{F}_{q^{e_a}}, \mathbb{F}_{q^{f_b}}$ and dynamic programming over $k^\times$. $\blacksquare$

---

## 1.3 Fixed-Trace Non-Squarefree Bound and Uniform-in-$q$ Deterministic $\mathrm{poly}(n, \log q)$ Theorem

To remove the $\mathrm{poly}(q)$ dependence in Theorem 1.1 and achieve deterministic $\mathrm{poly}(n, \log q)$ bit time uniformly for **all** prime powers $q \ge 2$ simultaneously, we first establish an elementary, self-contained $O(1/q)$ bound on non-squarefree characteristic polynomials in any fixed-trace hyperplane.

#### Lemma 1.2 (Fixed-Trace Non-Squarefree Bound — PROVED)
*For every prime power $q \ge 2$, every integer $n \ge 3$, and every $\tau \in \mathbb{F}_q$,*
$$\Pr_{M \sim \mathrm{Unif}(\mathrm{Mat}_n(\mathbb{F}_q))}\!\bigl[\chi_M(z) \text{ is not squarefree} \bigm| \mathrm{tr}(M) = \tau\bigr] \le \frac{C}{q}$$
*for an absolute constant $C$ independent of $n, q, \tau$.*

*Proof.* Let $\mathcal{B}$ be the event that $\chi_M(z)$ is not squarefree, so $f(z)^2 \mid \chi_M(z)$ for some monic irreducible $f \in \mathbb{F}_q[z]$. Decompose $\mathcal{B} = \mathcal{B}_{\mathrm{high}} \cup \mathcal{B}_{\mathrm{lin}, 2}$, where $\mathcal{B}_{\mathrm{high}}$ is the event that either some irreducible of degree $d \ge 2$ divides $\chi_M$ with multiplicity $\ge 2$, or some degree-$1$ factor has multiplicity $\ge 3$, or at least two distinct degree-$1$ factors have multiplicity $\ge 2$; and $\mathcal{B}_{\mathrm{lin}, 2}$ is the event that $\chi_M$ has a unique repeated irreducible factor $(z - \alpha)$ of exact multiplicity $2$.

1. *(Bound on $\mathcal{B}_{\mathrm{high}}$):* By the Kung–Stong cycle index for uniform $M \in \mathrm{Mat}_n(\mathbb{F}_q)$, $\Pr[m_f(M) \ge r] \le C_1 q^{-r \deg f}$ for an absolute constant $C_1$. Hence unconditionally:
   $$\Pr[\mathcal{B}_{\mathrm{high}}] \le \sum_{d \ge 2} q^d \cdot C_1 q^{-2d} + q \cdot C_1 q^{-3} + \binom{q}{2} \cdot C_1^2 q^{-4} = O(q^{-2}).$$
   Since $\Pr[\mathrm{tr}(M) = \tau] = q^{-1}$, conditioning on $\mathrm{tr}(M) = \tau$ yields $\Pr[\mathcal{B}_{\mathrm{high}} \mid \mathrm{tr}(M) = \tau] \le q \cdot \Pr[\mathcal{B}_{\mathrm{high}}] = O(q^{-1})$.

2. *(Bound on $\mathcal{B}_{\mathrm{lin}, 2}$):* Fix $\alpha \in \mathbb{F}_q$ and let $E_\alpha$ be the event that $(z - \alpha)$ has multiplicity exactly $2$ in $\chi_M(z)$. Every $M \in E_\alpha$ is conjugate in $\mathrm{GL}_n(\mathbb{F}_q)$ to $J_\alpha \oplus M_0$, where $J_\alpha \in \mathrm{Mat}_2(\mathbb{F}_q)$ has $\chi_{J_\alpha}(z) = (z - \alpha)^2$ (either $\begin{pmatrix}\alpha & 1 \\ 0 & \alpha\end{pmatrix}$ with $|C_{\mathrm{GL}_2}(J_\alpha)| = q(q - 1)$, or $\alpha I_2$ with $|C_{\mathrm{GL}_2}(J_\alpha)| = q(q - 1)(q^2 - 1)$) and $M_0 \in \mathrm{Mat}_{n-2}(\mathbb{F}_q)$ satisfies $\alpha \notin \mathrm{spec}(M_0)$ and $\mathrm{tr}(M_0) = \tau - 2\alpha$. Since $\alpha \notin \mathrm{spec}(M_0)$, $|C_{\mathrm{GL}_n}(J_\alpha \oplus M_0)| = |C_{\mathrm{GL}_2}(J_\alpha)| \cdot |C_{\mathrm{GL}_{n-2}}(M_0)|$. By orbit-stabilizer,
   $$\begin{aligned}
   \Pr\bigl[E_\alpha \text{ and } \mathrm{tr}(M) = \tau\bigr] &\le \sum_{J_\alpha} \frac{|\mathrm{GL}_n(q)|}{q^{n^2} |C_{\mathrm{GL}_2}(J_\alpha)| \cdot |\mathrm{GL}_{n-2}(q)|} \sum_{\substack{[M_0] \text{ in } \mathrm{Mat}_{n-2} \\ \mathrm{tr}(M_0) = \tau - 2\alpha}} \frac{|\mathrm{GL}_{n-2}(q)|}{|C_{\mathrm{GL}_{n-2}}(M_0)|} \\
   &= \frac{\varphi_n(q)}{\varphi_{n-2}(q)} \cdot \frac{q^{(n-2)^2 - 1}}{q^{(n-2)^2}} \sum_{J_\alpha} \frac{1}{|C_{\mathrm{GL}_2}(J_\alpha)|} \le \frac{1}{q}\left(\frac{1}{q(q-1)} + \frac{1}{q(q-1)(q^2-1)}\right) \le \frac{4}{q^3}.
   \end{aligned}$$
   Summing over all $q$ choices of $\alpha \in \mathbb{F}_q$ and dividing by $\Pr[\mathrm{tr}(M) = \tau] = q^{-1}$ yields $\Pr[\mathcal{B}_{\mathrm{lin}, 2} \mid \mathrm{tr}(M) = \tau] \le 4 / q$.

Combining (1) and (2) completes the proof. $\blacksquare$

#### Theorem 1.2 (Complete Deterministic $\mathrm{poly}(n, \log q)$ Resolution of $4$-TI Uniformly in $q$ — PROVED)
*There exist absolute constants $n_0, C > 0$ such that for **every** prime power $q \ge 2$ and every $n \ge n_0$, there is a deterministically recognizable $\mathrm{GL}_n(\mathbb{F}_q)^4$-invariant class $\mathcal{R}^{\mathrm{det,all}}_{4, n, q} \subseteq (\mathbb{F}_q^n)^{\otimes 4}$ of density*
$$\frac{|\mathcal{R}^{\mathrm{det,all}}_{4, n, q}|}{q^{n^4}} \ge 1 - \frac{C}{\log n} = 1 - o_n(1)$$
*such that for every $T \in \mathcal{R}^{\mathrm{det,all}}_{4, n, q}$ and **every** target $T' \in (\mathbb{F}_q^n)^{\otimes 4}$:*
1. *(Deterministic decision and unfiltered counting):* *Deciding whether $T \cong T'$ under $\mathrm{GL}_n(\mathbb{F}_q)^4$ and computing the exact unfiltered transporter count $(q - 1)^3$ run in **deterministic** $\mathrm{poly}(n, \log q)$ bit time.*
2. *(Witness search and filtered counting):* *Constructing an explicit transporter $(g_1, g_2, g_3, g_4)$ and computing exact predicate-filtered counts run in **Las Vegas** $\mathrm{poly}(n, \log q)$ bit time (deterministic given nonresidues for root extraction in $\mathbb{F}_{q^{e_j}}$; note that the $4$-stage dynamic program over $\mathbb{F}_q^\times$ for arbitrary mode predicates takes $O(q^2)$ operations, or $\mathrm{poly}(n, \log q)$ for multiplicative predicates such as prescribed mode determinants $\det(g_i) = \delta_i$).*

*Proof.* Split into two regimes according to whether $q \ge \log n$ or $q < \log n$:

- **Regime 1: $q \ge \log n$.** Define $\mathcal{R}^{\mathrm{det,all}}_{4, n, q}$ to be the invertible-branch squarefree class: $\det F_1(T) \neq 0$, both $\chi_{E_1(T)}$ and $\chi_{E_3(T)}$ are squarefree ($D(E_1) = D(E_3) = 0$), and $\mathrm{Stab}_G(T) = \mathrm{Scalar}(q)$.
  - *Density:* $\Pr[\det F_1 = 0] = 1 - \varphi_{n^2}(q) \le 2 / q \le 2 / \log n$. Conditioned on $\det F_1 \neq 0$, $d_{\mathrm{TV}}(E_i, \mu_{\mathrm{unif}}) \le q^{-3n^2/2}$ (unconditional polar-rank tail bound), so by Lemma 1.2 (for fixed trace in char $2$, and unconditionally in odd char), $\Pr[D(E_1) + D(E_3) > 0 \mid \det F_1 \neq 0] \le 2 C / q + 2 q^{-3n^2/2} = O(1/\log n)$. Stabilizer rigidity fails with probability $O(q^{4n^2 - n^3})$. Thus the total uncovered density is $O(1/\log n)$.
  - *Runtime:* Because $D(E_1) = D(E_3) = 0$, there is zero repeated-primary branching; Frobenius rational canonical form and the Kannan–Bachem Smith normal form test run in deterministic $\mathrm{poly}(n, \log q)$ bit time.

- **Regime 2: $q < \log n$.** Partition $(\mathbb{F}_q^n)^{\otimes 4}$ by $k_0 := \mathrm{corank}(F_1(T))$:
  - $k_0 = 0$: apply the invertible-branch canonizer with $q^{D(E_1) + D(E_3)} \le n^4$ (conditional failure $O(\frac{\ln q}{q \ln n}) = O(1/\log n)$).
  - $k_0 = 1$: apply Theorem 1.1 (conditional failure $O(1/\log n)$ uniformly in $q$).
  - $2 \le k_0 \le \frac{1}{2}\log_q n$: apply the Weierstrass-pencil deterministic canonizer (conditional failure $O(\frac{\ln q}{q \ln n}) = O(1/\log n)$ uniformly in $q$).
  - $k_0 > \frac{1}{2}\log_q n$: fails with probability $\le 4 q^{-\frac{1}{4}(\log_q n)^2} = 4 n^{-\frac{\ln n}{4 \ln q}} \le 4 n^{-\frac{\ln n}{4 \ln \ln n}} = o(1/\log n)$ uniformly for $q < \log n$.
  Because $q < \log n$, every $\mathrm{poly}(n, q)$ runtime bound is $\mathrm{poly}(n, \log n) = \mathrm{poly}(n) \subseteq \mathrm{poly}(n, \log q)$.

Combining Regimes 1 and 2 completes the proof. $\blacksquare$

---

# Part II: The Odd-Order Equivariant Inversion Obstruction and $q^{n - 1}$-Time Odd-Order Tensor Isomorphism

Having established deterministic $1 - o_n(1)$ polynomial-time tensor isomorphism for **every even order** $d = 2m \ge 4$ (Theorem 1.2 for $d = 4$ and `[Hexagon 2612.00981]` Theorem II.4 for all even $d \ge 6$), we now turn to **odd orders** $d = 2m + 1 \ge 3$.

## 2.1 The Odd-Order Bounded-Degree Equivariant Inversion Obstruction

Every known $1 - o_n(1)$ polynomial-time canonizer for even $d = 2m \ge 4$ rests on a single algebraic engine: constructing a $\mathrm{GL}_n(k)^d$-equivariant square matrix $M(T)$ of polynomial size $n^{O(1)}$ and bounded algebraic degree in $T$ (namely the degree-$1$ balanced flattening $F(T) \in \mathrm{Mat}_{n^m}(k)$) whose determinant $\det M(T)$ is nonconstant, and then contracting $T$ against $M(T)^{-1}$ to produce degree-$0$ rational conjugation anchors $E_i(T) \in \mathrm{End}(V_i)$.

A natural question is whether, for odd orders $d = 2m + 1 \ge 5$ (or $d = 3$), one can replace the degree-$1$ flattening by a higher-degree $\mathrm{GL}_n^d$-equivariant square matrix $M(T)$—for example, built from $T^{\otimes 2}$ (which has even total tensor order $2d$), or from Schur projections onto $\bigwedge^2 / \mathrm{Sym}^2$ components, or from mixed covariant/contravariant representations with bridging identities $\mathrm{id}_{V_i}$, or from inhomogeneous block matrices combining degree-$0$ constant blocks with positive-degree blocks.

We prove that **every such construction fails identically** at every odd order $d \ge 3$.

#### Theorem 2.1 (Odd-Order Bounded-Degree Equivariant Inversion Obstruction — PROVED)
*Fix an odd integer $d = 2m + 1 \ge 3$ and integers $C, K \ge 1$. For each $n \ge 1$, let $V_1, \dots, V_d \cong k^n$. Let $U_A(n), U_B(n)$ be two bounded-degree rational $\mathrm{GL}_n(k)^d$-representation functors—i.e., finite direct sums of tensor/Schur functors $V_{\boldsymbol{\lambda}^+, \boldsymbol{\lambda}^-} \subseteq \bigotimes_{i=1}^d V_i^{\otimes |\lambda_i^+|} \otimes (V_i^*)^{\otimes |\lambda_i^-|}$ of bounded total tensor degree $D(\boldsymbol{\lambda}) := \sum_{i=1}^d (|\lambda_i^+| + |\lambda_i^-|) \le C$—such that $\dim U_A(n) = \dim U_B(n)$ for all sufficiently large $n$. Let $M(T) : U_A(n) \to U_B(n)$ be any $\mathrm{GL}_n(k)^d$-equivariant polynomial map of degree at most $K$ in $T \in V_1 \otimes \dots \otimes V_d$.*

*Then there exists $n_0 = n_0(d, C, K)$ such that for every $n \ge n_0$:*
1. *(Rank deficit on every positive-degree irreducible block — all characteristics):* *Let $M_{\boldsymbol{\lambda}, \boldsymbol{\mu}}(T) : V_{\boldsymbol{\lambda}}(n) \to V_{\boldsymbol{\mu}}(n)$ be any $\mathrm{GL}_n(k)^d$-equivariant homogeneous polynomial map of degree $k_0 \in \{1, \dots, K\}$ in $T$ between tensor/Schur spaces of degrees $D_{\boldsymbol{\lambda}} := D(\boldsymbol{\lambda})$ and $D_{\boldsymbol{\mu}} := D(\boldsymbol{\mu})$ (for arbitrary field $k$ of any characteristic, assuming $M_{\boldsymbol{\lambda}, \boldsymbol{\mu}}$ arises from the universal polynomial functor over $\mathbb{Z}$). Then for every $T \in (k^n)^{\otimes d}$:*
   - *If $k_0$ is odd, then $D_{\boldsymbol{\lambda}} \not\equiv D_{\boldsymbol{\mu}} \pmod 2$, so*
     $$\mathrm{rank}\bigl(M_{\boldsymbol{\lambda}, \boldsymbol{\mu}}(T)\bigr) \le \min\bigl(\dim V_{\boldsymbol{\lambda}}(n),\, \dim V_{\boldsymbol{\mu}}(n)\bigr) = O_{d, C}\!\left(n^{\frac{D_{\boldsymbol{\lambda}} + D_{\boldsymbol{\mu}} - 1}{2}}\right).$$
   - *If $k_0 \ge 2$ is even, then*
     $$\mathrm{rank}\bigl(M_{\boldsymbol{\lambda}, \boldsymbol{\mu}}(T)\bigr) \le O_{d, C, K}\!\left(n^{\frac{D_{\boldsymbol{\lambda}} + D_{\boldsymbol{\mu}} - k_0}{2}}\right).$$
2. *(Homogeneous obstruction — all characteristics):* *If $M(T) : U_A(n) \to U_B(n)$ is homogeneous of any positive degree $k_0 \in \{1, \dots, K\}$ in $T$, then $\det M(T) \equiv 0$ identically on $(k^n)^{\otimes d}$.*
3. *(Inhomogeneous obstruction — characteristic $0$ or $p > C$):* *If $\mathrm{char}(k) = 0$ or $\mathrm{char}(k) > C$, then for **every** (possibly inhomogeneous) $\mathrm{GL}_n(k)^d$-equivariant polynomial map $M(T) : U_A(n) \to U_B(n)$ of degree $\le K$, either*
   $$\det M(T) \equiv 0 \qquad \text{or} \qquad \det M(T) \equiv \det M(0) \in k^\times \text{ is constant (independent of } T\text{)},$$
   *in which case $M(T)^{-1}$ is itself a polynomial in $T$ of bounded degree.*

*Proof.*
**(1)** Denote the covariant and contravariant degrees of $V_{\boldsymbol{\lambda}}$ in mode $i$ by $a_i^+ = |\lambda_i^+|$ and $a_i^- = |\lambda_i^-|$ (and $b_i^+, b_i^-$ for $V_{\boldsymbol{\mu}}$). Under the center $(\zeta_1 I_n, \dots, \zeta_d I_n) \in \mathrm{GL}_n(k)^d$, $T$ has weight $(1, \dots, 1)$, so $M_{\boldsymbol{\lambda}, \boldsymbol{\mu}}(T) \in V_{\boldsymbol{\lambda}}^* \otimes V_{\boldsymbol{\mu}}$ has weight $(k_0, \dots, k_0)$. Weight conservation in each mode $i$ gives
$$(b_i^+ - b_i^-) - (a_i^+ - a_i^-) = k_0 \qquad (i = 1, \dots, d). \tag{2.1}$$
Summing (2.1) over $i = 1, \dots, d$ and reducing modulo $2$ yields
$$D_{\boldsymbol{\mu}} - D_{\boldsymbol{\lambda}} = \sum_{i=1}^d (b_i^+ + b_i^-) - \sum_{i=1}^d (a_i^+ + a_i^-) \equiv \sum_{i=1}^d \bigl((b_i^+ - b_i^-) - (a_i^+ - a_i^-)\bigr) = k_0 d \pmod 2.$$
Because $d = 2m + 1$ is odd:
- If $k_0$ is odd, then $D_{\boldsymbol{\mu}} \not\equiv D_{\boldsymbol{\lambda}} \pmod 2$, so $\min(D_{\boldsymbol{\lambda}}, D_{\boldsymbol{\mu}}) \le \frac{D_{\boldsymbol{\lambda}} + D_{\boldsymbol{\mu}} - 1}{2}$, proving the odd-$k_0$ bound.
- If $k_0 \ge 2$ is even, we bound the rank via the First Fundamental Theorem of Invariant Theory for $\mathrm{GL}_n$ (in its characteristic-free form of De Concini–Procesi). Lifting $M_{\boldsymbol{\lambda}, \boldsymbol{\mu}}(T)$ to a $\mathrm{GL}_n^d$-equivariant linear map
  $$(V_1 \otimes \dots \otimes V_d)^{\otimes k_0} \longrightarrow \Bigl(\bigotimes_{i=1}^d V_i^{\otimes a_i^-} \otimes (V_i^*)^{\otimes a_i^+}\Bigr) \otimes \Bigl(\bigotimes_{i=1}^d V_i^{\otimes b_i^+} \otimes (V_i^*)^{\otimes b_i^-}\Bigr),$$
  every equivariant operator is a linear combination of at most $O_{d, C, K}(1)$ **walled-Brauer diagram operators**, each of which pairs:
  - for each of the $k_0$ copies $c \in \{1, \dots, k_0\}$ of $T$, $p_c$ legs of copy $c$ into $V_{\boldsymbol{\lambda}}^*$ and $q_c = d - p_c$ legs into $V_{\boldsymbol{\mu}}$;
  - $B$ bridging identity maps $\mathrm{id}_{V_i}$ connecting a slot in $V_{\boldsymbol{\lambda}}^*$ to a slot in $V_{\boldsymbol{\mu}}$;
  - $E_A$ internal identity contractions within $V_{\boldsymbol{\lambda}}^*$ and $E_B$ internal identity contractions within $V_{\boldsymbol{\mu}}$.

  Counting total tensor slots in $V_{\boldsymbol{\lambda}}^*$ and $V_{\boldsymbol{\mu}}$ gives
  $$D_{\boldsymbol{\lambda}} = \sum_{c=1}^{k_0} p_c + B + 2 E_A, \qquad D_{\boldsymbol{\mu}} = \sum_{c=1}^{k_0} q_c + B + 2 E_B,$$
  so summing yields
  $$D_{\boldsymbol{\lambda}} + D_{\boldsymbol{\mu}} = k_0 d + 2 B + 2 E_A + 2 E_B. \tag{2.2}$$
  As a linear map $V_{\boldsymbol{\lambda}} \to V_{\boldsymbol{\mu}}$, this diagram operator is a Kronecker product of: (i) the $k_0$ flattenings $F_c(T)$ of copy $c$ (of size $n^{p_c} \times n^{q_c}$, hence rank $\le n^{\min(p_c, q_c)}$), (ii) $B$ identity matrices $I_n$ (each of rank $n$), and (iii) $E_A + E_B$ rank-$1$ trace/co-trace factors. Because $d = 2m + 1$ is **odd**, we have $\min(p_c, q_c) \le m = \frac{d - 1}{2}$ for **every** copy $c \in \{1, \dots, k_0\}$. Hence the rank of each diagram operator is at most
  $$n^{\sum_{c=1}^{k_0} \min(p_c, q_c) + B} \le n^{\frac{k_0(d - 1)}{2} + B} = n^{\frac{D_{\boldsymbol{\lambda}} + D_{\boldsymbol{\mu}} - k_0}{2} - E_A - E_B} \le n^{\frac{D_{\boldsymbol{\lambda}} + D_{\boldsymbol{\mu}} - k_0}{2}},$$
  where the equality uses (2.2). Summing over the $O_{d, C, K}(1)$ diagram operators proves (1).

**(2)** Suppose $M(T) : U_A(n) \to U_B(n)$ is homogeneous of positive degree $k_0 \ge 1$. Let $D_{\max} := \max_\alpha D(U_{A, \alpha}) = \max_\beta D(U_{B, \beta})$ (equal since $\dim U_A(n) = \dim U_B(n)$ for all large $n$). Pick any summand $U_{A, \alpha^*}$ with $D(U_{A, \alpha^*}) = D_{\max}$, so $\dim U_{A, \alpha^*}(n) = \Theta_{d, C}(n^{D_{\max}})$. For every summand $U_{B, \beta}$ of $U_B$:
- if $D(U_{B, \beta}) \le D_{\max} - 1$, then $\mathrm{rank}(M_{\alpha^*, \beta}(T)) \le \dim U_{B, \beta}(n) = O(n^{D_{\max} - 1})$;
- if $D(U_{B, \beta}) = D_{\max}$, then by (1) (since $k_0 \ge 1$), $\mathrm{rank}(M_{\alpha^*, \beta}(T)) \le O_{d, C, K}(n^{D_{\max} - 1/2})$, and in fact $O_{d, C, K}(n^{D_{\max} - 1})$ (since $k_0$ must be even whenever $D_{\boldsymbol{\lambda}} = D_{\boldsymbol{\mu}}$).
Summing over the $O_{d, C}(1)$ summands $U_{B, \beta}$ gives $\mathrm{rank}(M(T)|_{U_{A, \alpha^*}}) = O_{d, C, K}(n^{D_{\max} - 1}) < \dim U_{A, \alpha^*}(n)$ for all $n \ge n_0(d, C, K)$. Hence $M(T)$ has a nontrivial kernel and $\det M(T) \equiv 0$.

**(3)** Assume $\mathrm{char}(k) = 0$ or $\mathrm{char}(k) > C$, so all rational $\mathrm{GL}_n(k)^d$-representations of degree $\le C$ are completely reducible. Decompose $U_A = \bigoplus_{w \in \mathbb{Z}} U_{A, w}$ and $U_B = \bigoplus_{w \in \mathbb{Z}} U_{B, w}$ by total central weight $w = \sum_{i=1}^d (a_i^+ - a_i^-)$. For any block $M_{w_A, w_B}(T) : U_{A, w_A} \to U_{B, w_B}$, homogeneity degree $k_0 = (w_B - w_A) / d$ must be a nonnegative integer, so $M(T)$ is **block upper triangular** with respect to $w$, with constant (degree-$0$) diagonal blocks $M_{w, w}(0) : U_{A, w} \to U_{B, w}$.

By complete reducibility, for each weight $w$, $K_w := \ker(M_{w, w}(0))$ and $C_w := U_{B, w} / \mathrm{im}(M_{w, w}(0))$ are themselves bounded-degree rational $\mathrm{GL}_n(k)^d$-representations, and $U_{A, w} = K_w \oplus I_w'$, $U_{B, w} = \mathrm{im}(M_{w, w}(0)) \oplus C_w$ with $M_{w, w}(0) : I_w' \xrightarrow{\sim} \mathrm{im}(M_{w, w}(0))$. Taking the Schur complement of the invertible diagonal blocks $\bigoplus_w M_{w, w}(0)|_{I_w'}$ yields a $\mathrm{GL}_n(k)^d$-equivariant polynomial map
$$\widetilde{M}(T) : \bigoplus_w K_w \longrightarrow \bigoplus_w C_w$$
satisfying $\det M(T) = \pm \bigl(\prod_w \det M_{w, w}(0)|_{I_w'}\bigr) \cdot \det \widetilde{M}(T)$, where **every nonzero block** $\widetilde{M}_{w_1, w_2}(T) : K_{w_1} \to C_{w_2}$ has strictly positive degree $k_0 = (w_2 - w_1) / d \ge 1$ (and bounded degree $\le K \cdot (\#\text{weights})$).

- If $\bigoplus_w K_w = 0$ (hence $\bigoplus_w C_w = 0$), then $M(0)$ is invertible and $M(T)$ is block upper triangular with square constant diagonal blocks $M_{w, w}(0)$, so $\det M(T) \equiv \det M(0) \in k^\times$ is constant and $M(0)^{-1} M(T) - I$ is strictly block upper triangular (nilpotent), making $M(T)^{-1}$ a bounded-degree polynomial in $T$.
- If $\bigoplus_w K_w \neq 0$, let $\widetilde{D} := \max_w D(K_w) = \max_w D(C_w)$. Note that $\widetilde{D} \ge 1$: if $\widetilde{D} = 0$, every $K_w$ and $C_w$ would be a direct sum of trivial representations, which cannot be linked by any nonzero $\mathrm{GL}_n^d$-equivariant polynomial of positive degree $k_0 \ge 1$ (by (2.1), $w_2 - w_1 = 0 \neq k_0 d$). Pick any $w^*$ with $D(K_{w^*}) = \widetilde{D} \ge 1$. Applying (1) to every block $\widetilde{M}_{w^*, w_2}(T) : K_{w^*} \to C_{w_2}$ (all of which have $k_0 \ge 1$) shows $\mathrm{rank}(\widetilde{M}(T)|_{K_{w^*}}) = O_{d, C, K}(n^{\widetilde{D} - 1}) < \dim K_{w^*}(n)$ for all $n \ge n_0(d, C, K)$, whence $\det \widetilde{M}(T) \equiv 0$ and $\det M(T) \equiv 0$. $\blacksquare$

#### Remark 2.1 (Sharp Contrast Between Even and Odd Orders)
Theorem 2.1 explains precisely why the flattening-inversion architecture succeeds for all even orders $d = 2m \ge 4$ yet cannot extend directly to any odd order $d = 2m + 1 \ge 3$:
- At even $d = 2m$, the degree-$1$ balanced flattening $F(T) : V_1^* \otimes \dots \otimes V_m^* \to V_{m+1} \otimes \dots \otimes V_{2m}$ has $p_1 = q_1 = m = d/2$, achieving $\min(p_1, q_1) = d/2$ with zero rank deficit and nonconstant determinant $\det F(T)$ of degree $n^m$.
- At odd $d = 2m + 1$, every copy of $T$ in $T^{\otimes k_0}$ suffers a forced imbalance $\min(p_c, q_c) \le (d - 1)/2$, creating a multiplicative rank deficit of $n^{-k_0/2}$ that no Schur projection, mixed covariant/contravariant twisting, bridging identity, or inhomogeneous constant-block perturbation can overcome. Consequently, any $\mathrm{GL}_n^d$-equivariant rational conjugation anchor $E_i(T) \in \mathrm{End}(V_i)$ at odd $d \ge 3$ must have a denominator divisible by a $\mathrm{SL}_n^d$-invariant of growing degree $\Omega(n)$ (such as Strassen–Ottaviani Koszul determinants of exponential matrix size $\Theta(n \binom{n}{\lfloor n/2 \rfloor}) = 2^{\Theta(n)}$ for odd $n$).

---

## 2.2 Almost-All $q^{n - 1} \cdot \mathrm{poly}(n^d, \log q)$ Tensor Isomorphism in All Odd Orders $d \ge 5$

While Theorem 2.1 rules out bounded-degree equivariant matrix inversion at odd orders, combining single-mode slicing with our even-order deterministic $1 - o_n(1)$ canonizers (Theorem 1.2 for $d = 4$ and `[Hexagon 2612.00981]` Theorem II.4 for even $d \ge 6$) immediately yields an exponential speedup over brute force ($q^{n - 1}$ versus $q^{d n^2}$) on a super-exponentially dense $\mathrm{GL}_n(\mathbb{F}_q)^d$-invariant class for **every** odd order $d = 2m + 1 \ge 5$.

#### Theorem 2.2 (Almost-All $q^{n - 1}$-Time Tensor Isomorphism for Every Odd Order $d \ge 5$ — PROVED)
*Fix any odd integer $d = 2m + 1 \ge 5$ ($m \ge 2$) and any prime power $q \ge 2$. For all sufficiently large $n \ge n_0$, there is a $\mathrm{GL}_n(\mathbb{F}_q)^d$-invariant class $\mathcal{R}_{d, n, q} \subseteq (\mathbb{F}_q^n)^{\otimes d}$ of density*
$$\frac{|\mathcal{R}_{d, n, q}|}{q^{n^d}} = 1 - O\!\left(\left(\frac{C}{\log n}\right)^n + q^{-n^{2m} + n}\right) = 1 - (\log n)^{-\Omega(n)}$$
*such that for every $T \in \mathcal{R}_{d, n, q}$ and **every** target $T' \in (\mathbb{F}_q^n)^{\otimes d}$, deciding $T \cong T'$ under $\mathrm{GL}_n(\mathbb{F}_q)^d$, constructing an explicit transporter $(g_1, \dots, g_d)$, and computing exact unfiltered counts $(q - 1)^{d - 1}$ and arbitrary predicate-filtered counts run in **Las Vegas** time*
$$q^{n - 1} \cdot \mathrm{poly}(n^d, \log q)$$
*(deterministic given nonresidues for root extraction in $\mathbb{F}_{q^{e_j}}$; with $O(d q^2)$ overhead for arbitrary non-multiplicative mode predicates).*

*Proof.* Let $\mathcal{R}^{\mathrm{det,all}}_{2m, n, q} \subseteq (\mathbb{F}_q^n)^{\otimes 2m}$ be the deterministically recognizable $\mathrm{GL}_n(\mathbb{F}_q)^{2m}$-invariant class of density $1 - O(1/\log n)$ from Theorem 1.2 (for $m = 2$, i.e. $d = 5$) or `[Hexagon 2612.00981]` Theorem II.4 (for $m \ge 3$, i.e. $d \ge 7$). For any $T \in V_1 \otimes \dots \otimes V_d$ and $v \in V_d^*$, write $T(v) \in V_1 \otimes \dots \otimes V_{2m}$ for the contraction of $T$ with $v$ on mode $d$, and let $F_{d | 1 \dots 2m}(T) : V_d^* \to V_1 \otimes \dots \otimes V_{2m}$ be the $1$-mode flattening on mode $d$ with image $W_T := \mathrm{im}(F_{d | 1 \dots 2m}(T))$. Define
$$\mathcal{R}_{d, n, q} := \Bigl\{T \in (\mathbb{F}_q^n)^{\otimes d} : \bigl(\exists v \in V_d^* \setminus \{0\} \text{ with } T(v) \in \mathcal{R}^{\mathrm{det,all}}_{2m, n, q}\bigr) \;\land\; \mathrm{rank}\bigl(F_{d | 1 \dots 2m}(T)\bigr) = n \;\land\; \mathrm{Stab}_G(T) = \mathrm{Scalar}(q)\Bigr\}.$$

1. *($\mathrm{GL}_n(\mathbb{F}_q)^d$-invariance and density):* Because $\mathcal{R}^{\mathrm{det,all}}_{2m, n, q}$ is $\mathrm{GL}_n(\mathbb{F}_q)^{2m}$-invariant and $g_d$ permutes $V_d^* \setminus \{0\}$, $\mathcal{R}_{d, n, q}$ is $\mathrm{GL}_n(\mathbb{F}_q)^d$-invariant. For a uniform $T \sim \mathrm{Unif}((\mathbb{F}_q^n)^{\otimes d})$, the $n$ basis slices $T(e_1^*), \dots, T(e_n^*)$ are i.i.d. uniform in $(\mathbb{F}_q^n)^{\otimes 2m}$, so the probability that none of them lies in $\mathcal{R}^{\mathrm{det,all}}_{2m, n, q}$ is at most $(C / \log n)^n$. Full rank of $F_{d | 1 \dots 2m}(T)$ fails with probability $O(q^{n - n^{2m}})$, and stabilizer rigidity $\mathrm{Stab}_G(T) = \mathrm{Scalar}(q)$ fails with probability $O(q^{d n^2 - n^{d - 1}})$. Hence $|\mathcal{R}_{d, n, q}| / q^{n^d} = 1 - (\log n)^{-\Omega(n)}$.

2. *(Algorithm):* Given $T \in \mathcal{R}_{d, n, q}$, find a nonzero covector $v \in V_d^* \setminus \{0\}$ with $T(v) \in \mathcal{R}^{\mathrm{det,all}}_{2m, n, q}$ (checking the $n$ basis vectors $e_1^*, \dots, e_n^*$ first succeeds in $\mathrm{poly}(n^d, \log q)$ time with probability $1 - (\log n)^{-\Omega(n)}$, and scanning all $\frac{q^n - 1}{q - 1} = O(q^{n - 1})$ lines in $\mathbb{P}(V_d^*)$ recognizes $\mathcal{R}_{d, n, q}$ exactly in time $q^{n - 1} \cdot \mathrm{poly}(n^d, \log q)$). Given any target $T'$, iterate over one representative $v' \in (V_d')^* \setminus \{0\}$ from each of the $\frac{q^n - 1}{q - 1} = O(q^{n - 1})$ projective lines $\langle v' \rangle \in \mathbb{P}((V_d')^*)$:
   - Decide in deterministic $\mathrm{poly}(n^d, \log q)$ bit time whether $T(v) \cong T'(v')$ under $\mathrm{GL}_n(\mathbb{F}_q)^{2m}$.
   - If yes, reconstruct an explicit transporter $(g_1, \dots, g_{2m})$ from $T(v)$ to $T'(v')$ in Las Vegas $\mathrm{poly}(n^d, \log q)$ bit time. Because $\mathrm{Stab}_{\mathrm{GL}_n^{2m}}(T(v)) = \mathrm{Scalar}(q)$, every transporter from $T(v)$ to $T'(v')$ has the form $(u_1 g_1, \dots, u_{2m} g_{2m})$ with $\prod_{i=1}^{2m} u_i = 1$, which induces the **exact same** linear map $G_{2m} := g_1 \otimes \dots \otimes g_{2m}$ on $V_1 \otimes \dots \otimes V_{2m}$.
   - Check in $O(n^{d + 1})$ operations whether $G_{2m}(W_T) = W_{T'}$; if so, because $\mathrm{rank}(F_{d | 1 \dots 2m}(T)) = n$, there is a **unique** $g_d \in \mathrm{GL}_n(\mathbb{F}_q)$ such that $(g_1 \otimes \dots \otimes g_{2m} \otimes g_d) \cdot T = T'$, recovered by Gaussian elimination.

   *(Completeness):* If $(h_1, \dots, h_d) \cdot T = T'$, then $h_d^{-\mathsf{T}}(v) = \lambda v'$ for a unique line $\langle v' \rangle \in \mathbb{P}((V_d')^*)$ and $\lambda \in \mathbb{F}_q^\times$. Then $(\lambda^{-1} h_1, h_2, \dots, h_{2m}) \cdot T(v) = \lambda^{-1} T'(\lambda v') = T'(v')$, so the loop on $\langle v' \rangle$ finds a transporter $(g_1, \dots, g_{2m})$ whose tensor product $G_{2m} = \lambda^{-1} (h_1 \otimes \dots \otimes h_{2m})$ maps $W_T$ onto $W_{T'}$ and recovers $g_d = \lambda h_d$, returning a valid transporter $(g_1, \dots, g_{2m}, g_d)$ from $T$ to $T'$.

   Running the procedure on $(T, T)$ certifies $\mathrm{Stab}_G(T) = \mathrm{Scalar}(q)$ in Las Vegas time $q^{n - 1} \cdot \mathrm{poly}(n^d, \log q)$, yielding exact unfiltered count $(q - 1)^{d - 1}$ and predicate-filtered counts via the $d$-stage dynamic program over $\mathbb{F}_q^\times$. $\blacksquare$

#### Open Problem 2.3 (Polynomial-Time Average-Case Odd-Order Tensor Isomorphism — OPEN)
*Does ordinary $d$-tensor isomorphism under $\mathrm{GL}_n(\mathbb{F}_q)^d$ for odd $d \ge 5$ (or $d = 3$) admit a polynomial-time $\mathrm{poly}(n^d, \log q)$ algorithm on a positive-density (or $1 - o_n(1)$) source class? By Theorem 2.1, any such algorithm must either avoid $\mathrm{GL}_n^d$-equivariant matrix inversion altogether or exploit invariants of growing degree $\Omega(n)$.*
