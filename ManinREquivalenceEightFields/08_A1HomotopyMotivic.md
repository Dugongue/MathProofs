# Crossover Theorems: Manin $R$-Equivalence and Morel–Voevodsky $\mathbb{A}^1$-Homotopy Theory

Three self-contained theorems connecting `UniversalManinREquivalence/UniversalRChains.md` and `EightManinClassTheorems/EightManinClassTheorems.md` to Morel–Voevodsky $\mathbb{A}^1$-homotopy theory, Voevodsky's motivic categories $\mathbf{DM}^{\mathrm{eff}}$ and $\mathbf{DM}^{\mathrm{bir}}$, and naive $\mathbb{A}^1$-chain geometry.

**Preliminaries.** For any smooth proper $X/\mathbb{Q}$ and any field extension $K/\mathbb{Q}$: (1) by properness, naive $\mathbb{A}^1$-chain distance $d_{\mathbb{A}^1, X_K}(x, y)$ coincides with Manin $R$-chain length and $\mathcal{S}(X)(K) = X(K)/R$; (2) by Asok–Morel (2011, Thm. 2.4.3) and filtered colimits, $X(K)/R \xrightarrow{\sim} \pi_0^{\mathbb{A}^1}(X)(K)$; (3) by Shimizu (2020, Cor. 4.2 & Rem. 4.10(2)), $\operatorname{Hom}_{\mathcal{SH}^{S^1}(K)}(\mathbf{1}_K, M_{S^1}(X_K)) \cong H_0^{\mathbb{A}^1}(X_K; \mathbb{Z})(K) \cong \mathbb{Z}[\pi_0^{\mathbb{A}^1}(X)(K)] \cong \mathbb{Z}[X(K)/R]$.

---

## Theorem 1 (Transfer-Free vs. With-Transfers Dichotomy: $\mathcal{SH}^{S^1}$ vs. $\mathbf{DM}^{\mathrm{eff}}$ and $\mathbf{DM}^{\mathrm{bir}}$)

### Statement
Let $A/\mathbb{Q}$ be $y^2 = x^3 - 2$ ($x_0 = O$, $P = (3,5)$) with Chow–Künneth decomposition $h(A) = \mathbb{1} \oplus h_1(A) \oplus \mathbb{L}$ in $\mathrm{CHM}^{\mathrm{eff}}(\mathbb{Q}) \hookrightarrow \mathbf{DM}^{\mathrm{eff}}(\mathbb{Q})$.

**(a) (Unconditional).** There exist a smooth projective geometrically integral canonically polarized variety $Y_{\mathrm{diag}}/\mathbb{Q}$ and $j \colon A \hookrightarrow Y_{\mathrm{diag}}$ over $\mathbb{Q}$ such that:
1. *(With transfers)* $h_1(j) \colon h_1(A) \to h(Y_{\mathrm{diag}})$ factors in $\mathrm{CHM}^{\mathrm{eff}}(\mathbb{Q}) \hookrightarrow \mathbf{DM}^{\mathrm{eff}}(\mathbb{Q})$ through a finite direct sum $\bigoplus_{s=1}^r h(\operatorname{Spec}\kappa(z_s))(1)[2]$ of twisted Artin motives (inside $\mathbf{DM}^{\mathrm{eff}}(\mathbb{Q})(1)$). Consequently, $s_0(M_1(j)) = 0$ in $\mathbf{DM}^{\mathrm{bir}}(\mathbb{Q})$, $\widetilde{j}_* \colon \operatorname{CH}_0(A_K)^0 \to \operatorname{CH}_0(Y_{\mathrm{diag}, K})^0$ is $0$ for every $K/\mathbb{Q}$, $\operatorname{Alb}(j) = 0$, and $j_* \colon H_1(A_{\mathbb{C}}, \mathbb{Z}) \to H_1(Y_{\mathrm{diag}, \mathbb{C}}, \mathbb{Z})$ is $0$.
2. *(Without transfers)* $j_* \colon \pi_0^{\mathbb{A}^1}(A)(\mathbb{Q}) = A(\mathbb{Q}) \hookrightarrow \pi_0^{\mathbb{A}^1}(Y_{\mathrm{diag}})(\mathbb{Q})$ and $\widetilde{H}_0^{\mathbb{A}^1}(j)(\mathbb{Q}) \colon \widetilde{\mathbb{Z}}[A(\mathbb{Q})] \hookrightarrow \widetilde{\mathbb{Z}}[\pi_0^{\mathbb{A}^1}(Y_{\mathrm{diag}})(\mathbb{Q})]$ are **injective**, so the kernel of the transfer-addition map $\tau_{Y_{\mathrm{diag}}}(\mathbb{Q}) \colon H_0^{\mathbb{A}^1}(Y_{\mathrm{diag}}; \mathbb{Z})(\mathbb{Q}) \to \operatorname{CH}_0(Y_{\mathrm{diag}})$ contains an infinite-rank free abelian subgroup.

**(b) (Conditional on $\mathbb{Z}$ Diophantine in $\mathbb{Q}$).** There exist $Y/\mathbb{Q}$ and $j \colon A \hookrightarrow Y$ satisfying all of (1) with a computable sequence $(P_i) \subset A(\mathbb{Q})$ such that $[j(P_i)] = [j(P_j)]$ in $\pi_0^{\mathbb{A}^1}(Y)(\mathbb{Q})$ is a universal c.e. equivalence relation (naive $\mathbb{A}^1$-chain distance $4$ for distinct equivalent pairs), while adding transfers kills $\widetilde{H}_0^{\mathbb{A}^1}(j)(K)$ in $\operatorname{CH}_0(Y_K)$ for every $K/\mathbb{Q}$.

### Sources Combined
- `UniversalManinREquivalence/UniversalRChains.md` (§§1–3, §5); Fulton Prop. 1.8 / Bloch–Srinivas (1983); Voevodsky (2000) / Kahn–Sujatha; Asok–Morel (2011); Shimizu (2020).

### Proof
Take $Y_{\mathrm{diag}}$ (resp. $Y$) from `UniversalRChains.md` §5 (resp. §§1–3). By Property 3 applied to $K = \mathbb{Q}(A)$, $j_*([\eta_A] - [x_0]) = 0$ in $\operatorname{CH}_0(Y_{\mathbb{Q}(A)})$, so $[\Gamma_j] - [A \times \{j(x_0)\}]$ restricts to $0$ on $U \times Y$ for some nonempty open $U = A \setminus \{z_1, \dots, z_r\}$. By Fulton's localization sequence, $[\Gamma_j] - [\Gamma_j] \circ p_0 = \sum_{s=1}^r (\iota_s \times \mathrm{id}_Y)_*(\alpha_s) = \sum_{s=1}^r \alpha_s \circ \iota_s^*$ in $\operatorname{CH}_1(A \times Y)$, where $\iota_s^* \colon h(A) \to h(\operatorname{Spec}\kappa(z_s))(1)[2]$ and $\alpha_s \colon h(\operatorname{Spec}\kappa(z_s))(1)[2] \to h(Y)$. Precomposing with $p_1 = [\Delta_A] - p_0 - p_2$ (using $p_0 \circ p_1 = 0$) factors $h_1(j)$ through $\bigoplus_s h(\operatorname{Spec}\kappa(z_s))(1)[2] \in \mathbf{DM}^{\mathrm{eff}}(\mathbb{Q})(1)$, giving $s_0(M_1(j)) = 0$, $\operatorname{Alb}(j) = 0$, and $H_1(j; \mathbb{Z}) = 0$. Parts (2) and (b) follow from Asok–Morel, Shimizu, and the rational-point bipartite graph of `UniversalRChains.md`. $\square$

### Why New
Lifts the pointwise Chow vanishing of `UniversalRChains.md` via Bloch–Srinivas localization to an explicit motivic factorization in $\mathrm{CHM}^{\mathrm{eff}}(\mathbb{Q}) \hookrightarrow \mathbf{DM}^{\mathrm{eff}}(\mathbb{Q})$ and exhibits a sharp transfer-free vs. with-transfers dichotomy on the exact same morphism $j \colon A \hookrightarrow Y$.

### Weakest Step
Invokes Voevodsky's fully faithful embedding $\mathrm{CHM}^{\mathrm{eff}}(\mathbb{Q}) \hookrightarrow \mathbf{DM}^{\mathrm{eff}}(\mathbb{Q})$, Asok–Morel (Thm. 2.4.3), and Shimizu (Cor. 4.2).

---

## Theorem 2 (Exact Word-Length Identity and Non-Computable Unboundedness of Naive $\mathbb{A}^1$-Chain Distance)

### Statement
Let $Y_{\mathrm{eight}}/\mathbb{Q}$ be the unconditional variety of `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix), with $x_u = j(A_u b) \in Y_{\mathrm{eight}}(\mathbb{Q})$ ($u \in F_r$) and finite generating set $H_{\mathrm{gen}}$ of $H = \{(u, v) \in F_r \times F_r : q(u) = q(v)\}$. For **every** field extension $K/\mathbb{Q}$:
1. $[x_u] = [x_v]$ in $\pi_0^{\mathbb{A}^1}(Y_{\mathrm{eight}})(K) \iff q(u) = q(v)$ in $G$.
2. $d_{\mathbb{A}^1, Y_{\mathrm{eight}, K}}(x_u, x_v) = \|(v u^{-1}, 1)\|_{H_{\mathrm{gen}}} \in \mathbb{N} \cup \{\infty\}$ (exact identity).
3. There is **no computable function** $f \colon F_r \times F_r \to \mathbb{N}$ bounding $d_{\mathbb{A}^1, Y_{\mathrm{eight}, K}}(x_u, x_v)$ on equivalent pairs; for every $d \ge 1$, $\sim_{\mathbb{A}^1}^{\le d}$ is strictly finer than equality in $\pi_0^{\mathbb{A}^1}(Y_{\mathrm{eight}})(K)$.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix); Asok–Morel (2011, Thm. 2.4.3).

### Proof
Each generator step in $H_{\mathrm{gen}}^{\pm 1}$ is realized by a single $\mathbb{A}^1_K$-morphism on an edge conic, giving $d_{\mathbb{A}^1} \le \|(vu^{-1}, 1)\|_{H_{\mathrm{gen}}}$. Conversely, any $\mathbb{A}^1$-chain of length $L$ from $x_u$ to $x_v$ extends to $\mathbb{P}^1$-steps trapped in $Z_{\mathrm{eight}, K}$; grouping maximal contiguous blocks inside edge interiors (which are pairwise disjoint) yields a vertex walk of length $k \le L$ in $B_0(K)$ obeying $l_k h_k (A_u b) = m'_k (A_v b)$ with $\|h_k\|_{H_{\mathrm{gen}}} \le k \le L$. Infinite order of $P$ and taking determinants in $\mathrm{SL}_2(\mathbb{Z})$ forces $l_k = m'_k > 0$ and $h_k = (vu^{-1}, 1)$, giving $\|(vu^{-1}, 1)\|_{H_{\mathrm{gen}}} \le L$. A computable bound $f(u, v)$ would decide the word problem of $G$ by enumerating words of length $\le f(u, v)$ in $H_{\mathrm{gen}}^{\pm 1}$. $\square$

### Why New
Proves that scalar isogeny edges $[2], [M_0]$ cannot shortcut a single $\mathbb{A}^1$-step between marked points, giving an exact word-length identity for $d_{\mathbb{A}^1}$ and an unconditional smooth projective simply connected variety with non-computably unbounded naive $\mathbb{A}^1$-chain distance.

### Weakest Step
Completely elementary modulo Asok–Morel (Thm. 2.4.3) and `EightManinClassTheorems.md` (Appendix).

---

## Theorem 3 (Unconditional $\mathbb{A}^1$-Rigid Birational Contraction Collapsing Full Second-Order Arithmetic in $\pi_0^{\mathbb{A}^1}$)

### Statement
Unconditionally, applying the isolated-fibre envelope of `UniversalManinREquivalence/UniversalRChains.md` (§3) to $Z_{\mathrm{eight}}$ yields a smooth projective canonically polarized $Y^*/\mathbb{Q}$, a normal projective $S^*/\mathbb{Q}$ with unique singular point $s$ ($S^*(\mathbb{Q}) = \{s\}$), and a proper birational contraction $h \colon Y^* \to S^*$ with $h^{-1}(s) = Z_{\mathrm{eight}}$ such that:
1. $h_{S^*}$ is $\mathbb{A}^1$-invariant (hence $\mathbb{A}^1$-local with $\pi_0^{\mathbb{A}^1}(h_{S^*}) = h_{S^*}$), and for every connected $U \in \mathrm{Sm}_{\mathbb{Q}}$, every $\mathbb{A}^1$-homotopy $f \colon \mathbb{A}^1_U \to Y^*$ either is constant or factors scheme-theoretically through $Z_{\mathrm{eight}} \hookrightarrow Y^*$.
2. For every $K/\mathbb{Q}$, $h_* \colon \pi_0^{\mathbb{A}^1}(Y^*)(K) \to S^*(K)$ is bijective over $S^*(K) \setminus \{s\}$ with $h_*^{-1}(s) = Z_{\mathrm{eight}}(K)/R$ (and collapses all of $\pi_0^{\mathbb{A}^1}(Y^*)(\mathbb{Q})$ to $\{s\}$).
3. Inside $h_*^{-1}(s)$, $R_{Y^*}$ retains c.e.-universality with non-computably unbounded $d_{\mathbb{A}^1}$, the full $\Sigma^0_{s+1}$ prenex hierarchy over $\mathbb{C}$, full second-order arithmetic over $\mathbb{R}$ and every finite $K/\mathbb{Q}_p$, and $\Pi^1_1$-completeness of the common theory over all $K/\mathbb{Q}$. In particular, $h$ is an isomorphism outside a single rational point yet fails dramatically to be an $\mathbb{A}^1$-weak equivalence.

### Sources Combined
- `UniversalManinREquivalence/UniversalRChains.md` (§3); `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix, Thms. 2–5); Morel–Voevodsky (1999); Asok–Morel (2011).

### Proof
Since $S^*$ has no geometric rational curves, any $\mathbb{A}^1_U \to S^*$ ($U \in \mathrm{Sm}_{\mathbb{Q}}$ connected) is constant on geometric fibres, hence constant since $S^*$ is separated and $\mathbb{A}^1_U$ reduced, proving $\mathbb{A}^1$-rigidity of $h_{S^*}$. For $f \colon \mathbb{A}^1_U \to Y^*$, $h \circ f = g_0 \circ \mathrm{pr}_U$: if $g_0(U) \not\subseteq \{s\}$, $f$ is constant on the dense open $g_0^{-1}(S^*\setminus\{s\})$ and hence everywhere; if $g_0(U) \subseteq \{s\}$, $g_0$ factors scheme-theoretically through $s$ and $f$ factors through $h^{-1}(s) = Z_{\mathrm{eight}}$. Parts (2)–(3) follow because every nonconstant rational curve in $Y^*_K$ lies in $Z_{\mathrm{eight}, K}$, preserving all readouts and upper bounds of `EightManinClassTheorems.md` Theorems 2–5 verbatim. $\square$

### Why New
Fuses `UniversalRChains.md` §3 and `EightManinClassTheorems.md` unconditionally into a single birational contraction onto an $\mathbb{A}^1$-rigid normal variety, establishing scheme-theoretic isolation of $\mathbb{A}^1$-homotopies over arbitrary smooth bases $U$ and collapsing full second-order arithmetic in $\pi_0^{\mathbb{A}^1}$ to one point.

### Weakest Step
Checked that none of the upper-bound proofs in `EightManinClassTheorems.md` Theorems 2–5 uses simple connectedness of $Y_{\mathrm{eight}}$.

---

## Candidates Examined and Killed

| Candidate | Reason Killed |
|---|---|
| $M_1(j) = 0$ in $\mathbf{DM}^{\mathrm{eff}}(\mathbb{Q})$ | **False / Unproved:** $\operatorname{Hom}_{\mathbf{DM}^{\mathrm{eff}}}(M_1(A), \mathbb{Z}(1)[2]) = A(\mathbb{Q}) \neq 0$; vanishing holds in $\mathbf{DM}^{\mathrm{bir}}(\mathbb{Q})$ (Theorem 1). |
| Balwe–Hogadi–Sawant iterated sheaf $\mathcal{S}^d(Y_{\mathrm{eight}})$ fails to stabilize on fields $K$ | **Category error:** $\mathcal{S}$ takes the full transitive closure before sheafification, so $\mathcal{S}(Y_{\mathrm{eight}})(K) = \pi_0^{\mathbb{A}^1}(Y_{\mathrm{eight}})(K)$ at $d = 1$. What fails to stabilize is finite-step $d_{\mathbb{A}^1}$ (Theorem 2). |
| Contraction $h \colon Y \to S$ is an $\mathbb{A}^1$-weak equivalence | **False:** $s \in S$ is singular and $h_*$ collapses an infinite $\pi_0^{\mathbb{A}^1}$-fibre to $\{s\}$ (Theorem 3). |
| $\pi_1^{\mathbb{A}^1}(Y)$ has undecidable word problem | **Blocked:** No known identification of $\pi_1^{\mathbb{A}^1}(Y)$ with the graph fundamental group of $Z$. |
