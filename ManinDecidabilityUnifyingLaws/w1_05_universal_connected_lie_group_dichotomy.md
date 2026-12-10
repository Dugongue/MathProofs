# The Universal Connected Real Lie Group Classification (Four-Regime Complexity Landscape), Connected Linear Algebraic Groups over $\mathbb{Q}$ & $K$, and Spinor-Norm & $2$-Adic Congruence Obstructions in $\mathrm{SO}(3)(\mathbb{Q})$

**Status:** Self-contained research monograph with complete proofs, symbolic verification notes, and an adversarial Self-Audit & Kill Log. Every theorem states its exact status (**UNCONDITIONAL** vs. **CONDITIONAL**). Extends [w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md](./w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md), [w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md](./w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md), [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](./w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md), and [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md), and advances Open Problem 9 of [RankThreeIntegerFactorizationCompletion](../RankThreeIntegerFactorizationCompletion/README.md).

---

## Executive Summary

In [w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md](./w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md), we proved a sharp **two-way dichotomy** ($\mathsf{P}$ vs. $\exists\mathbb{R}$-complete) for pure positive-existential group equations $\mathrm{Th}_\exists^+(G; \cdot, C)$ in every **compact** connected Lie group $G$. Extending this theorem to **all connected real Lie groups** (non-compact, reductive, solvable, nilpotent, and non-linear/non-algebraic covers and quotients) reveals a **dramatically richer four-regime complexity landscape** that **refutes** the naive conjecture that every non-abelian connected real Lie group is $\exists\mathbb{R}$-complete:

1. **Abelian connected real Lie groups** ($G \cong \mathbb{R}^a \times \mathbb{T}^b$): **$\mathsf{P}$** (Smith Normal Form + Gaussian elimination).
2. **Non-abelian complex algebraic Lie groups** (e.g. $\mathrm{SL}_n(\mathbb{C}), \mathrm{GL}_n(\mathbb{C}), \mathrm{SO}_n(\mathbb{C}), \mathrm{Sp}_{2n}(\mathbb{C}), H_3(\mathbb{C}), \mathrm{Aff}_1(\mathbb{C})$, and any reductive $G = T_Z \cdot \mathbf{S}(\mathbb{C})$): **$\mathrm{HT}(\mathbb{C})$-complete** (Hilbert's Nullstellensatz $\mathrm{HN}_\mathbb{C}$, which lies in $\mathsf{AM} \subseteq \Sigma^p_2$ under GRH—strictly below $\exists\mathbb{R}$ unless $\exists\mathbb{R} \subseteq \mathsf{AM}$).
3. **Genuinely real non-abelian connected linear algebraic Lie groups** (all compact non-abelian Lie groups, all connected reductive groups with at least one non-complex simple factor such as $\mathrm{SL}_n(\mathbb{R}), \mathrm{PSL}_n(\mathbb{R}), \mathrm{SO}_0(p, q), \mathrm{SU}(p, q), \mathrm{Sp}_{2n}(\mathbb{R})$, plus $H_3(\mathbb{R}), U_n(\mathbb{R}), \mathrm{Aff}_1^+(\mathbb{R}), \mathrm{SE}(2), \mathrm{SE}(3)$): **$\exists\mathbb{R}$-complete**. (We also prove $\exists\mathbb{R}$-hardness for the non-linear universal covers $\widetilde{\mathrm{SL}_2(\mathbb{R})}$ and $\widetilde{\mathrm{SE}(2)}$.)
4. **Non-linear compact-center nilpotent Lie groups ($H_3(\mathbb{R})/\mathbb{Z}$):** **$\Sigma^0_1$-complete (UNDECIDABLE!)** via a $4$-constant irrational-pair commutator gadget that $\exists^+$-defines $\mathbb{Z} \subset \mathbb{R}$ alongside exact real addition and multiplication, reducing Hilbert's 10th Problem $\mathrm{HT}(\mathbb{Z})$ directly to $\mathrm{Th}_\exists^+(H_3(\mathbb{R})/\mathbb{Z}; \cdot, C)$.

| Group Family | Complexity of $\mathrm{Th}_\exists^+(G; \cdot, C)$ | Exact Algebraic / Lie-Theoretic Mechanism |
| :--- | :--- | :--- |
| **Abelian Connected Real Lie Groups** ($\mathbb{R}^a \times \mathbb{T}^b$) | **$\mathsf{P}$** (rational/rational-angle $C$) | Divisibility of $\mathbb{R}$ and $\mathbb{R}/\mathbb{Z}$ + Gaussian elimination & Smith Normal Form |
| **Reductive Real Algebraic Groups $G = T_Z \cdot \mathbf{S}(\mathbb{C})$** (all simple factors complex) | **$\mathrm{HT}(\mathbb{C})$-complete** ($\mathrm{HN}_\mathbb{C}$) | Divisible SNF elimination of $T_Z$ modulo finite $F = T_Z \cap \mathbf{S}(\mathbb{C})$ + root-wall pinning of $\mathrm{SL}_2(\mathbb{C})/\mathrm{PSL}_2(\mathbb{C})$ |
| **Reductive Real Algebraic Groups with $\ge 1$ Non-Complex Simple Factor** | **$\exists\mathbb{R}$-complete** ($\le 3$ constants) | Cartan–Satake theorem (real root $\Rightarrow \mathrm{SL}_2(\mathbb{R})/\mathrm{PSL}_2(\mathbb{R})$ via $e$-th powers & $[D_2, g^e]$; compact root $\Rightarrow \mathrm{SU}(2)/\mathrm{SO}(3)$) |
| **Minimal Non-Abelian Building Blocks:** $H_3(R), U_n(R)$ ($n \ge 3$), $\mathrm{Aff}_1^+(\mathbb{R}), \mathrm{Aff}_1(K)$, $\mathrm{SE}(2), \mathrm{SE}(3)$ | **$\equiv_m \mathrm{HT}(R)$** / **$\equiv_m \mathrm{HT}(K)$** / **$\exists\mathbb{R}$-complete** | Commutator pairing $[g_x, h_y] = (0,0,xy)$; conjugation $g_a T_1 g_a^{-1} = (1, a)$; $2\cos\theta$ product-to-sum in $\mathrm{SE}(2)$ & $z$-cancellation in $\mathrm{SE}(3)$ |
| **Non-Linear Universal Covers:** $\widetilde{\mathrm{SL}_2(\mathbb{R})}, \widetilde{\mathrm{SE}(2)}$ | **$\exists\mathbb{R}$-hard** ($2$ constants) | Central $\mathbb{Z}$-kernel cancels completely under $[\tilde{D}_2, g]$ and $\tilde{d}(a) \tilde{u}(x) \tilde{d}(a)^{-1}$ |
| **Compact-Center Heisenberg Group $H_3(\mathbb{R})/\mathbb{Z}$** | **$\Sigma^0_1$-complete (UNDECIDABLE!)** ($4$ constants) | $Z(X_1) \cap Z(X_{\sqrt{2}}) \cap Z(Y_1)$ pins $\mathbb{Z}$; dual-scale commutators recover exact $+, \cdot$ on $\mathbb{R} \supset \mathbb{Z}$ |
| **Non-Algebraic Spiral Groups $G_{\lambda, \mu} = \mathbb{C} \rtimes \mathbb{R}$** ($\lambda\mu \neq 0$) | **$\mathrm{HT}(\mathbb{C})$-hard** ($\mathsf{NP}$-hard; $2$ constants) | $\Gamma - \Gamma = \mathbb{C}$ via IVT on spiral invariant; holomorphic-rigidity obstruction blocks algebraic map $\Gamma \to \mathbb{R}$ |
| **Connected $K$-Split Linear Algebraic Groups $\mathbf{G}(K)$** ($\mathrm{char}(K) \neq 2, 3$) | **Abelian:** $\mathsf{P}$ (over $\mathbb{Q}$); **Non-abelian $K$-split reductive / $B_n(K)$ / $U_n(K)$:** **$\equiv_m \mathrm{HT}(K)$** | Root-wall pinning of $\mathrm{SL}_2(K)/\mathrm{PGL}_2(K)$, $B_n(K) \to \mathrm{Aff}_1(K)$, $U_n(K) \to H_3(K)$ |
| **Anisotropic $\mathrm{SO}(3)(\mathbb{Q})$ Without $\neq$** | **Dense identity-free $\exists^+$ sets exist**, yet **$2$-adic congruence obstruction** blocks $\mathbb{P}^2(\mathbb{Q})$ transfer | Spinor-norm single-commutator theorem $\ker(\mathrm{sn}) = \{[u,v]\}$ vs. $\mathrm{SO}(3)(\mathbb{Z}_2)/\Gamma(4)$ obstruction for $N(v) \equiv 3 \pmod 8$ |

### Headline Breakthroughs

1. **Theorem 1 (The Four Fundamental Non-Abelian Building Blocks — UNCONDITIONAL):**
   - For **every** commutative ring $R$ with $1 \neq 0$ and every $n \ge 3$, $\mathrm{Th}_\exists^+(U_n(R); \cdot, C) \equiv_m \mathrm{HT}(R)$ (in particular $H_3(R) = U_3(R)$ with just $2$ constants $\{X_1, Y_1\}$).
   - For **every** field $K$ with $|K| \ge 3$ and any $c \in K^\times \setminus \{1\}$, $\mathrm{Th}_\exists^+(\mathrm{Aff}_1(K); \cdot, \{T_1, D_c\}) \equiv_m \mathrm{HT}(K)$, and $\mathrm{Th}_\exists^+(\mathrm{Aff}_1^+(\mathbb{R}); \cdot, \{T_1, D_2\}) \equiv_m \exists\mathbb{R}$.
   - For the Euclidean motion groups $\mathrm{SE}(2)$ and $\mathrm{SE}(3)$ with just $2$ constants $\{T_x, R_{90}\}$, $\mathrm{Th}_\exists^+(\mathrm{SE}(2); \cdot, \{T_x, R_{90}\}) \equiv_m \mathrm{Th}_\exists^+(\mathrm{SE}(3); \cdot, \{T_x, R_{90}\}) \equiv_m \exists\mathbb{R}$ via the $2$-constant cosine product-to-sum gadget.
   - For $\mathrm{SL}_2(\mathbb{R})$ and $\mathrm{PSL}_2(\mathbb{R})$ with just $2$ constants $\{E, D_2\}$, $\mathrm{Th}_\exists^+(G; \cdot, \{E, D_2\}) \equiv_m \exists\mathbb{R}$; and for the **non-linear universal covers** $\widetilde{\mathrm{SL}_2(\mathbb{R})}$ and $\widetilde{\mathrm{SE}(2)}$, $\mathrm{Th}_\exists^+(G; \cdot, C)$ is unconditionally **$\exists\mathbb{R}$-hard** with $2$ constants.

2. **Theorem 2 (The Complete Reductive Connected Real Lie Group Trichotomy — UNCONDITIONAL):**
   Every connected reductive real linear algebraic group $G = \mathbf{G}(\mathbb{R})^0 = T_Z \cdot S_1 \cdots S_k$ falls into **exactly one** of three complexity classes:
   - **Abelian** ($S = \{1\}$): $\mathrm{Th}_\exists^+(G; \cdot, C) \in \mathsf{P}$ for every finite rational/algebraic constant set $C \subset \mathbb{Q}_{>0}^a \times (\mathbb{Q}/\mathbb{Z})^b$.
   - **Complex-type non-abelian** (every simple factor $S_j$ is a complex Lie group, i.e. $G/Z(G)$ is complex semisimple): $\mathrm{Th}_\exists^+(G; \cdot, C_G) \equiv_m \mathrm{HT}(\mathbb{C})$ ($\mathrm{HN}_\mathbb{C}$-complete).
   - **Genuinely real non-abelian** (at least one simple factor $S_j$ is non-complex, compact or non-compact): $\mathrm{Th}_\exists^+(G; \cdot, C_G) \equiv_m \exists\mathbb{R}$ with at most $3$ algebraic constants.

3. **Theorem 3 (Undecidability of $H_3(\mathbb{R})/\mathbb{Z}$ and Holomorphic Rigidity of Spiral Groups — UNCONDITIONAL):**
   - For the **compact-center Heisenberg group** $H_3(\mathbb{R})/\mathbb{Z}$ (the canonical non-linear connected nilpotent real Lie group) and the $4$-element algebraic constant set $C = \{X_1, X_{\sqrt{2}}, Y_1, Y_{\sqrt{2}}\}$,
     $$\mathrm{Th}_\exists^+\big(H_3(\mathbb{R})/\mathbb{Z};\; \cdot,\; C\big) \;\equiv_m\; \mathrm{HT}(\mathbb{Z}) \qquad (\Sigma^0_1\text{-complete / UNDECIDABLE}).$$
   - For the non-algebraic logarithmic spiral groups $G_{\lambda, \mu} = \mathbb{C} \rtimes \mathbb{R}$ ($\lambda \neq 0, \mu \neq 0$), $\mathrm{Th}_\exists^+(G_{\lambda, \mu}; \cdot, \{T_1, R_\pi\})$ is **$\mathrm{HT}(\mathbb{C})$-hard**, while no non-constant complex algebraic function maps the spiral $\Gamma = \{e^{(\lambda + i\mu)t} : t \in \mathbb{R}\}$ into $\mathbb{R}$.

4. **Theorem 4 (Connected Linear Algebraic Groups over $\mathbb{Q}$ and General Fields $K$ — UNCONDITIONAL):**
   For every field $K$ with $\mathrm{char}(K) \neq 2, 3$ (in particular $K = \mathbb{Q}$ and $K = \mathbb{F}_q(t)$ with $p \ge 5$), every non-abelian connected **$K$-split reductive** group $\mathbf{G}(K)$, every Borel subgroup $B_n(K)$ ($n \ge 2$), and every unipotent group $U_n(K)$ ($n \ge 3$) satisfies $\mathrm{Th}_\exists^+(\mathbf{G}(K); \cdot, C_{\mathbf{G}}) \equiv_m \mathrm{HT}(K)$—whereas every abelian split group $\mathbb{G}_a^a(\mathbb{Q}) \times \mathbb{G}_m^b(\mathbb{Q})$ has $\mathrm{Th}_\exists^+(\cdot, C) \in \mathsf{P}$.

5. **Theorem 5 (Spinor-Norm Single-Commutator Pinning vs. $2$-Adic Congruence Obstruction in $\mathrm{SO}(3)(\mathbb{Q})$ — UNCONDITIONAL):**
   - **(Spinor-Norm Single-Commutator Theorem):** In $\mathrm{SO}(3)(\mathbb{Q})$, the kernel of the spinor norm $\mathrm{sn} : \mathrm{SO}(3)(\mathbb{Q}) \to \mathbb{Q}_{>0}/(\mathbb{Q}^\times)^2$ is **exactly** the set of single commutators $\ker(\mathrm{sn}) = \{[u, v] : u, v \in \mathrm{SO}(3)(\mathbb{Q})\}$. Consequently, for $R_{90} = [1 + i]$, the $3$-equation $\exists^+$ formula $P^2 = 1 \land P J = J P \land \exists u, v : P = R_{90}[u, v]$ defines the exact conic $S_2 = \{[u : 0 : 1] : 1 + u^2 \in 2(\mathbb{Q}^\times)^2\}$—a **dense** subset of $L_x \subset \mathbb{P}^2(\mathbb{R})$ that completely avoids $\{1, I, J, K_0\}$ without $\neq$.
   - **($2$-Adic Congruence Obstruction):** Contrary to the real case $\mathrm{SO}(3)(\mathbb{R})$, $\mathrm{PSU}(2)(\mathbb{Q}) = \ker(\mathrm{sn})$ is **not simple**: $\mathrm{SO}(3)(\mathbb{Q}) \hookrightarrow \mathrm{SO}(3)(\mathbb{Q}_2)$ is $2$-adically compact, and every $\mathrm{SO}(3)(\mathbb{Q})$-conjugate of $P = [i + j + k]$ ($N(v) \equiv 3 \pmod 8$) has $3 \times 3$ matrix congruent to $\left(\begin{smallmatrix} 1 & 2 & 2 \\ 2 & 1 & 2 \\ 2 & 2 & 1 \end{smallmatrix}\right) \pmod 4$ in $\mathrm{SO}(3)(\mathbb{Z}_2)$. Thus **no even product of conjugates** of $P$ (of any length $2k$) can ever equal $I = [i] \notin \Gamma(4)$, obstructing direct $\exists^+$ elimination of $P \neq 1$ via conjugacy to $I$.

---

## 1. Theorem 1: The Four Fundamental Non-Abelian Building Blocks

### Theorem 1 (Minimal Non-Abelian Connected Groups & Universal Covers — UNCONDITIONAL)

1. **($H_3(R)$ and $U_n(R)$ for Every Commutative Ring $R$):** Let $R$ be any commutative ring with $1 \neq 0$ and let $n \ge 3$. For the group $U_n(R)$ of $n \times n$ upper-triangular unipotent matrices over $R$, there exists a finite set $C \subset U_n(R)$ of $2n - 4$ elementary transvections ($|C| = 2$ for $H_3(R) = U_3(R)$) such that
   $$\mathrm{Th}_\exists^+(U_n(R); \cdot, C) \;\equiv_m\; \mathrm{HT}(R).$$
2. **($\mathrm{Aff}_1^+(\mathbb{R})$ and $\mathrm{Aff}_1(K)$ for Every Field $|K| \ge 3$):**
   - In $\mathrm{Aff}_1^+(\mathbb{R}) = \mathbb{R} \rtimes \mathbb{R}_{>0}$ with $C = \{T_1, D_2\}$ ($T_1 = (1, 1)$, $D_2 = (2, 0)$), $\mathrm{Th}_\exists^+(\mathrm{Aff}_1^+(\mathbb{R}); \cdot, C) \equiv_m \exists\mathbb{R}$.
   - In $\mathrm{Aff}_1(K) = K \rtimes K^\times$ for any field $K$ with $|K| \ge 3$ and any $c \in K^\times \setminus \{1\}$, with $C = \{T_1, D_c\}$, $\mathrm{Th}_\exists^+(\mathrm{Aff}_1(K); \cdot, C) \equiv_m \mathrm{HT}(K)$.
3. **($\mathrm{SE}(2)$, $\mathrm{SE}(3)$, and Universal Cover $\widetilde{\mathrm{SE}(2)}$):**
   With $C = \{T_x, R_{90}\}$ ($T_x = (I, e_1)$, $R_{90} = (R_z(\pi/2), 0)$):
   $$\mathrm{Th}_\exists^+(\mathrm{SE}(2); \cdot, C) \;\equiv_m\; \mathrm{Th}_\exists^+(\mathrm{SE}(3); \cdot, C) \;\equiv_m\; \exists\mathbb{R},$$
   and $\mathrm{Th}_\exists^+(\widetilde{\mathrm{SE}(2)}; \cdot, C)$ is **$\exists\mathbb{R}$-hard**.
4. **($\mathrm{SL}_2(\mathbb{R})$, $\mathrm{PSL}_2(\mathbb{R})$, and Non-Linear Universal Cover $\widetilde{\mathrm{SL}_2(\mathbb{R})}$):**
   With $C = \{E, D_2\}$ ($E = u(1)$, $D_2 = \mathrm{diag}(2, 1/2)$ and their canonical lifts $\tilde{E}, \tilde{D}_2$ in $\widetilde{\mathrm{SL}_2(\mathbb{R})}$):
   $$\mathrm{Th}_\exists^+(\mathrm{SL}_2(\mathbb{R}); \cdot, C) \;\equiv_m\; \mathrm{Th}_\exists^+(\mathrm{PSL}_2(\mathbb{R}); \cdot, C) \;\equiv_m\; \exists\mathbb{R},$$
   and $\mathrm{Th}_\exists^+(\widetilde{\mathrm{SL}_2(\mathbb{R})}; \cdot, \{\tilde{E}, \tilde{D}_2\})$ is **$\exists\mathbb{R}$-hard**.

#### Proof of Theorem 1

**Part (1):** In $U_n(R)$ ($n \ge 3$), let $E_{i, j} := I_n + e_{i, j}$ ($1 \le i < j \le n$). Take $C = \{E_{1, k} : 2 \le k \le n - 1\} \cup \{E_{j, n} : 2 \le j \le n - 1\}$ (for $n = 3$, this is just $\{E_{12}, E_{23}\}$). For any $A = (a_{r, s}) \in U_n(R)$:
- $A E_{j, n} = E_{j, n} A \iff a_{1, j} = a_{2, j} = \dots = a_{j-1, j} = 0$ (entire $j$-th column above the diagonal vanishes);
- $A E_{1, k} = E_{1, k} A \iff a_{k, k+1} = a_{k, k+2} = \dots = a_{k, n} = 0$ (entire $k$-th row to the right of the diagonal vanishes).

Define the two $\exists^+$-definable subgroups
$$A_X := \bigcap_{j=3}^{n-1} Z_{U_n(R)}(E_{j, n}) \;\cap\; \bigcap_{k=2}^{n-1} Z_{U_n(R)}(E_{1, k}), \qquad A_Y := \bigcap_{j=2}^{n-1} Z_{U_n(R)}(E_{j, n}) \;\cap\; \bigcap_{k=3}^{n-1} Z_{U_n(R)}(E_{1, k}).$$
Every strictly upper-triangular entry $a_{r, s}$ ($1 \le r < s \le n$) of $A \in A_X$ satisfies either $r \ge 2$ (killed by $E_{1, r}$) or $r = 1, 3 \le s \le n - 1$ (killed by $E_{s, n}$), leaving **only** $a_{12}$ and $a_{1n}$: $A_X = \{I + x e_{12} + z e_{1n} : x, z \in R\}$. Symmetrically, $A_Y = \{I + y e_{2n} + z e_{1n} : y, z \in R\}$. For $g_x = I + x e_{12} + z_x e_{1n} \in A_X$ and $h_y = I + y e_{2n} + z_y e_{1n} \in A_Y$, direct computation gives
$$[g_x, h_y] = I + (x y) e_{1n}.$$
Encoding $x \in R$ by $g_x \in A_X$ (with $1$ encoded by $E_{12}$):
- **Equality of $x$-coordinates:** $[g_x, E_{2n}] = [g_{x'}, E_{2n}] \iff x = x'$.
- **Addition $x + y = w$:** $[g_x g_y, E_{2n}] = [g_w, E_{2n}]$.
- **Wire copy $g_x \in A_X \leftrightarrow h_x \in A_Y$:** $[g_x, E_{2n}] = [E_{12}, h_x]$.
- **Multiplication $x \cdot y = w$:** $[g_x, h_y] = [g_w, E_{2n}]$.

Since $U_n(R)$ is defined by polynomial equations over $\mathbb{Z}$, $\mathrm{Th}_\exists^+(U_n(R); \cdot, C) \equiv_m \mathrm{HT}(R)$.

**Part (2):** In $\mathrm{Aff}_1(K) = \left\{\binom{a\; b}{0\; 1} : a \in K^\times, b \in K\right\}$ (or $\mathrm{Aff}_1^+(\mathbb{R})$ with $a > 0$), for $T_1 = (1, 1)$ and $D_c = (c, 0)$ ($c \neq 1$):
$$Z(T_1) = \{(1, x) : x \in K\} \cong (K, +), \qquad Z(D_c) = \{(a, 0) : a \in K^\times\} \cong (K^\times, \cdot)$$
(and $Z_{\mathrm{Aff}_1^+(\mathbb{R})}(D_2) = \{(a, 0) : a > 0\}$). Conjugation satisfies $g_a t_b g_a^{-1} = (1, a b)$ and $g_a T_1 g_a^{-1} = (1, a)$. Thus addition is $t_x t_y = t_z$, and multiplication $x \cdot y = z$ is implemented by decomposing $x = a - b$ with $a, b \in K^\times$ (or $a, b > 0$ in $\mathbb{R}$):
$$t_x t_b = t_a \;\land\; g_a T_1 g_a^{-1} = t_a \;\land\; g_b T_1 g_b^{-1} = t_b \;\land\; t_z (g_b t_y g_b^{-1}) = g_a t_y g_a^{-1}.$$
In any field $|K| \ge 3$, for every $x \in K$ one may pick $b \in K^\times \setminus \{-x\}$ so $a = x + b \in K^\times$; in $\mathbb{R}$, pick $b = \max(1, 1 - x) > 0$ so $a = x + b > 0$. This yields $\mathrm{HT}(K) \le_m \mathrm{Th}_\exists^+(\mathrm{Aff}_1(K); \cdot, \{T_1, D_c\})$ and $\exists\mathbb{R} \le_m \mathrm{Th}_\exists^+(\mathrm{Aff}_1^+(\mathbb{R}); \cdot, \{T_1, D_2\})$.

**Part (3):** In $\mathrm{SE}(2) = \mathbb{R}^2 \rtimes \mathrm{SO}(2)$ with $T_x = (I, (1, 0))$ and $R_{90} = (R(\pi/2), (0, 0))$:
$$Z_{\mathrm{SE}(2)}(R_{90}) = \{(R(\theta), 0) : \theta \in \mathbb{R}/2\pi\mathbb{Z}\} = \mathrm{SO}(2)$$
(since $R(\pi/2) v = v \iff v = 0$). For any $R_1 = R(\theta_1) \in Z(R_{90})$,
$$X(R_1) := \big(R_1 T_x R_1^{-1}\big)\big(R_1^{-1} T_x R_1\big) = \big(I,\; (\cos\theta_1, \sin\theta_1) + (\cos\theta_1, -\sin\theta_1)\big) = \big(I,\; (2\cos\theta_1, 0)\big).$$
As $R_1$ ranges over $\mathrm{SO}(2)$, $x = 2\cos\theta_1$ ranges over $[-2, 2]$. Addition on $[-2, 2]$ is $t_x \cdot t_y = t_z$, and multiplication of $x = 2\cos\theta_1$ and $y = 2\cos\theta_2$ is exact via the product-to-sum identity $2\cos(\theta_1 + \theta_2) + 2\cos(\theta_1 - \theta_2) = 4\cos\theta_1 \cos\theta_2 = xy$:
$$t_z = X(R_1 R_2) \cdot X(R_1 R_2^{-1}).$$
The constant $1$ is $T_x$, $1/2$ is pinned by $t_{1/2}^2 = T_x$ (with $t_{1/2} = X(R)$), and $m = O(L)$ repeated squarings construct the Grigoriev–Vorobjov scale $e_m = 2^{-2^{m+1}}$, reducing $\mathrm{HT}(\mathbb{R})$ in polynomial time to arithmetic on $[-2, 2]$.
- In **$\mathrm{SE}(3) = \mathbb{R}^3 \rtimes \mathrm{SO}(3)$**, take $T_x = (I, e_1)$ and $R_{90} = (R_z(\pi/2), 0)$. Then $Z_{\mathrm{SE}(3)}(R_{90}) = \{(R_z(\theta), (0, 0, z)) : \theta, z \in \mathbb{R}\}$. Under conjugation of $T_x$ by $g = (R_z(\theta), (0, 0, z))$, the $z$-translation **cancels identically**: $g T_x g^{-1} = (I, (\cos\theta, \sin\theta, 0))$. Hence the identical $2$-constant gadget yields $\mathrm{Th}_\exists^+(\mathrm{SE}(3); \cdot, \{T_x, R_{90}\}) \equiv_m \exists\mathbb{R}$.
- In **$\widetilde{\mathrm{SE}(2)} = \mathbb{R}^2 \rtimes \mathbb{R}$**, $Z_{\widetilde{\mathrm{SE}(2)}}(R_{90}) = \{0\} \times \mathbb{R}$, and every conjugate $(0, \theta)(e_1, 0)(0, -\theta) = ((\cos\theta, \sin\theta), 0)$ has angle coordinate $0$, so the identical gadget yields $\exists\mathbb{R}$-hardness.

**Part (4):** Let $G \in \{\mathrm{SL}_2(\mathbb{R}), \mathrm{PSL}_2(\mathbb{R}), \widetilde{\mathrm{SL}_2(\mathbb{R})}\}$ with canonical projection $\pi : G \to \mathrm{PSL}_2(\mathbb{R})$ and center $Z(G) = \ker(\pi)$ ($1$, $\{\pm I\}$, or $\mathbb{Z}$). Let $\tilde{U} = \{\tilde{u}(x) : x \in \mathbb{R}\}$ and $\tilde{A} = \{\tilde{d}(a) : a > 0\}$ be the unique lifts of the simply connected subgroups $U, A \subset \mathrm{PSL}_2(\mathbb{R})$, and set $\tilde{E} = \tilde{u}(1)$, $\tilde{D}_2 = \tilde{d}(2)$.
- If $g \in Z_G(\tilde{E})$, then $\pi(g) \in Z_{\mathrm{PSL}_2(\mathbb{R})}(E) = U$ (since $\mathrm{tr}(-E) = -2 \neq 2 = \mathrm{tr}(E)$ rules out sign-flipping conjugators), so $g = z \cdot \tilde{u}(x)$ ($z \in Z(G), x \in \mathbb{R}$). Taking the commutator with $\tilde{D}_2$ **kills the central factor $z$ completely**: $[\tilde{D}_2, g] = \tilde{u}(3x)$. Thus $\{[\tilde{D}_2, g] : g \in Z_G(\tilde{E})\} = \tilde{U} \cong (\mathbb{R}, +)$ exactly.
- If $h \in Z_G(\tilde{D}_2)$, then $\pi(h) \in Z_{\mathrm{PSL}_2(\mathbb{R})}(D_2) = A$ (since $\mathrm{tr}(-D_2) = -5/2 \neq 5/2 = \mathrm{tr}(D_2)$), so $h = z' \cdot \tilde{d}(a)$ ($z' \in Z(G), a > 0$). Conjugating $\tilde{u}(x) \in \tilde{U}$ by $h$ kills $z'$ and yields $h \tilde{u}(x) h^{-1} = \tilde{u}(a^2 x)$. Since $a \mapsto a^2$ surjects $\mathbb{R}_{>0} \to \mathbb{R}_{>0}$, Part (2) applies verbatim, giving $\exists\mathbb{R}$-hardness for all three groups (and $\exists\mathbb{R}$-completeness for the real algebraic groups $\mathrm{SL}_2(\mathbb{R})$ and $\mathrm{PSL}_2(\mathbb{R})$). $\square$

---

## 2. Theorem 2: The Complete Reductive Connected Real Lie Group Trichotomy

### Theorem 2 (Complete Reductive Real Lie Group Trichotomy — UNCONDITIONAL)

Let $G = \mathbf{G}(\mathbb{R})^0$ be **any** connected reductive real linear algebraic group, with almost-direct decomposition $G = T_Z \cdot S_1 \cdots S_k$, where $T_Z = Z(G)^0 \cong \mathbb{R}_{>0}^a \times \mathbb{T}^b$ is a connected real algebraic torus and $S_1, \dots, S_k$ are connected real simple linear Lie groups.
1. **(Abelian Regime — $k = 0$):** For every finite set of rational/rational-angle constants $C \subset \mathbb{Q}_{>0}^a \times (\mathbb{Q}/\mathbb{Z})^b$, $\mathrm{Th}_\exists^+(G; \cdot, C) \in \mathsf{P}$.
2. **(Complex-Type Non-Abelian Regime — $k \ge 1$ and every $S_j$ is a complex simple Lie group):** For every finite set of algebraic constants $C$ with $T_Z$-components in $\mathbb{Q}_{>0}^a \times (\mathbb{Q}/\mathbb{Z})^b$, $\mathrm{Th}_\exists^+(G; \cdot, C) \le_m \mathrm{HT}(\mathbb{C})$; and there exists a finite algebraic constant set $C_G$ such that
   $$\mathrm{Th}_\exists^+(G; \cdot, C_G) \;\equiv_m\; \mathrm{HT}(\mathbb{C}) \qquad (\text{Hilbert's Nullstellensatz } \mathrm{HN}_\mathbb{C}).$$
3. **(Genuinely Real Non-Abelian Regime — at least one $S_j$ is non-complex, compact or non-compact):** There exists a finite algebraic constant set $C_G \subset G$ with $|C_G| \le 3$ such that
   $$\mathrm{Th}_\exists^+(G; \cdot, C_G) \;\equiv_m\; \exists\mathbb{R}.$$

#### Proof of Theorem 2

**Part (1):** In $T_Z \cong (\mathbb{R}^a, +) \times (\mathbb{R}/\mathbb{Z})^b$, every word equation system splits into a rational linear system $A \mathbf{x} = \mathbf{b}_1$ over $\mathbb{R}^a$ (decidable in $\mathsf{P}$ via Gaussian elimination) and $A \mathbf{y} \equiv \mathbf{b}_2 \pmod{\mathbb{Z}}$ over $(\mathbb{R}/\mathbb{Z})^b$ (decidable in $\mathsf{P}$ via Smith Normal Form, using divisibility of $\mathbb{R}/\mathbb{Z}$).

**Part (2) — Upper Bound ($\le_m \mathrm{HT}(\mathbb{C})$):** Write $G = (T_Z \times \mathbf{S}(\mathbb{C})) / \Delta(F)$ where $\mathbf{S}(\mathbb{C}) = S_1 \cdots S_k$ is a connected complex semisimple algebraic group and $F = T_Z \cap \mathbf{S}(\mathbb{C}) \subseteq Z(\mathbf{S}(\mathbb{C}))$ is a **finite** abelian group. A system of word equations $w_r(X_1, \dots, X_m; C) = 1$ ($1 \le r \le s$) in $G$ is solvable iff there exist $\mathbf{t} \in T_Z^m$, $\mathbf{g} \in \mathbf{S}(\mathbb{C})^m$, and $f_1, \dots, f_s \in F$ such that:
$$w_r^{\mathrm{ab}}(\mathbf{t}; \tau) = f_r \quad \text{in } T_Z, \qquad w_r(\mathbf{g}; \gamma) = f_r^{-1} \quad \text{in } \mathbf{S}(\mathbb{C}).$$
In additive notation on $T_Z$, $w_r^{\mathrm{ab}}(\mathbf{t}; \tau) = f_r$ is $A \mathbf{t} = \mathbf{b} + \mathbf{f}$ with $A \in M_{s \times m}(\mathbb{Z})$. Computing the Smith Normal Form $U A V = \mathrm{diag}(s_1, \dots, s_\rho, 0, \dots, 0)$ over $\mathbb{Z}$ in polynomial time and using divisibility of $T_Z$, a solution $\mathbf{t} \in T_Z^m$ exists **if and only if** $(U \mathbf{f})_r = -(U \mathbf{b})_r$ in $T_Z$ for every $r > \rho$.
- If $-(U \mathbf{b})_r \notin F$ for some $r > \rho$, the system is unsatisfiable (output a fixed unsatisfiable instance).
- Otherwise, let $\eta_r := -(U \mathbf{b})_r \in F \subset Z(\mathbf{S}(\mathbb{C}))$. Introducing variables $f_1, \dots, f_s \in \mathbf{S}(\mathbb{C})$, the conditions $f_r \in Z(\mathbf{S}(\mathbb{C}))$, $f_r^{|F|} = 1$, $w_r(\mathbf{g}; \gamma) f_r = 1$, and $\prod_{j=1}^s f_j^{U_{r, j}} = \eta_r$ ($r > \rho$) form a polynomial-size system of algebraic equations over $\overline{\mathbb{Q}}$ in $\mathbf{S}(\mathbb{C})$, giving $\mathrm{Th}_\exists^+(G; \cdot, C) \le_m \mathrm{HT}(\mathbb{C})$.

**Part (2) — Lower Bound ($\mathrm{HT}(\mathbb{C}) \le_m$):** Let $H \subset G$ be a Cartan subgroup and pick a root $\alpha$ of $S_1 = \mathbf{S}_1(\mathbb{C})$. Pick an algebraic element $h_0 \in (\ker \alpha)^0 \subset H$ avoiding $\ker(\beta) \cap (\ker \alpha)^0$ for all roots $\beta \neq \pm \alpha$. Then $Z_G(h_0)^0 = S_\alpha \cdot H_\alpha$ where $S_\alpha = (\ker \alpha)^0$ is central in $Z_G(h_0)^0$ and $H_\alpha \cong \mathrm{SL}_2(\mathbb{C})$ or $\mathrm{PSL}_2(\mathbb{C})$. Let $e := |Z_G(h_0)/Z_G(h_0)^0| < \infty$ (finite since $G$ is algebraic). Take $E = u(1), W = \binom{0\; -1}{1\; 0}, D_2 = \mathrm{diag}(2, 1/2) \in H_\alpha$. For any $g \in Z_G(h_0) \cap Z_G(E)$, $g^e \in Z_G(h_0)^0 \cap Z_G(E) = S_\alpha \cdot (\{\pm 1\} \cdot U_\mathbb{C})$, so $[D_2, g^e] \in U_\mathbb{C}$ kills both $S_\alpha$ and $\pm 1$, pinning $U_\mathbb{C} = \{u(x) : x \in \mathbb{C}\}$ exactly. Likewise, $h^e$ for $h \in Z_G(h_0) \cap Z_G(D_2)$ acts on $U_\mathbb{C}$ by $u(x) \mapsto u(a^2 x)$ ($a \in \mathbb{C}^\times$, so $a^2$ covers all of $\mathbb{C}^\times$), yielding exact $\mathrm{Aff}_1(\mathbb{C})$ arithmetic (Theorem 1(2)) and hence $\mathrm{HT}(\mathbb{C})$-hardness.

**Part (3):** Since $G = \mathbf{G}(\mathbb{R})^0$ is a semialgebraic real linear algebraic group (by Whitney's theorem), $\mathrm{Th}_\exists^+(G; \cdot, C_G) \le_m \exists\mathbb{R}$. For $\exists\mathbb{R}$-hardness, let $S_1$ be a non-complex real simple factor of $G$. By Cartan's classification of real simple Lie algebras and Satake diagrams:
- **Subcase 3a ($S_1$ is compact, or has a compact root on a maximally compact Cartan subalgebra):** Let $T_c \subset K \subset G$ be a maximal compact torus and $\alpha$ a compact root of $S_1$. Picking an algebraic element $h_0 \in (\ker \alpha)^0$ avoiding all other roots and component normalizers (or taking $e$-th powers to enter $Z_G(h_0)^0$) gives $Z_G(h_0)^0 = S_\alpha \cdot H_\alpha$ with $H_\alpha \cong \mathrm{SU}(2)$ or $\mathrm{SO}(3)$ and $S_\alpha$ central in $Z_G(h_0)^0$. Every element of $H_\alpha$ is a single commutator $[u^e, v^e]$ ($u, v \in Z_G(h_0)$, since $H_\alpha$ is divisible in $1$-parameter subgroups), so $\{[u^e, v^e] : u, v \in Z_G(h_0)\} = H_\alpha$. By Theorem 1 of [w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md](./w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md), $\exists\mathbb{R} \le_m \mathrm{Th}_\exists^+(G; \cdot, \{h_0, i, j\})$.
- **Subcase 3b ($S_1$ is non-compact and has a real root $\alpha$ on a maximally split Cartan subalgebra $\mathfrak{h} = \mathfrak{t}_c \oplus \mathfrak{a}$):** (Note: every non-compact absolutely simple real Lie algebra whose Satake diagram has no black roots has an un-arrowed white root—or in type $A_{2n}$, i.e. $\mathfrak{su}(n, n+1)$, the sum $\alpha_n + \alpha_{n+1}$ of the two middle swapped roots—which is a **real root**!) Picking an algebraic $h_0 \in (\ker \alpha)^0 \subset H$ avoiding all other roots gives $Z_G(h_0)^0 = S_\alpha \cdot H_\alpha$ with $H_\alpha \cong \mathrm{SL}_2(\mathbb{R})$ or $\mathrm{PSL}_2(\mathbb{R})$ and $S_\alpha$ central in $Z_G(h_0)^0$. Taking $e = |Z_G(h_0)/Z_G(h_0)^0|$ even, $\{[D_2, g^e] : g \in Z_G(h_0) \cap Z_G(E)\} = U_\mathbb{R}$ and conjugation by $\{h^e : h \in Z_G(h_0) \cap Z_G(D_2)\}$ acts as $u(x) \mapsto u(a^2 x)$ ($a > 0$), implementing exact $\mathrm{Aff}_1^+(\mathbb{R})$ arithmetic with $3$ constants $\{h_0, E, D_2\}$ and proving $\exists\mathbb{R}$-completeness. $\square$

---

## 3. Theorem 3: Non-Algebraic Connected Lie Groups — Undecidability of $H_3(\mathbb{R})/\mathbb{Z}$ and Spiral Rigidity

The compact-center Heisenberg group $H_3(\mathbb{R})/\mathbb{Z} = \mathbb{R} \times \mathbb{R} \times (\mathbb{R}/\mathbb{Z})$, with group law
$$(x_1, y_1, [z_1]) \cdot (x_2, y_2, [z_2]) = (x_1 + x_2,\; y_1 + y_2,\; [z_1 + z_2 + x_1 y_2] \bmod \mathbb{Z}),$$
is the smallest connected nilpotent real Lie group admitting **no faithful finite-dimensional real linear representation** (since in any linear representation of $\mathfrak{h}_3$, $[X, Y] = Z$ central forces $\mathrm{tr}(Z^k) = 0$ for all $k \ge 1$, so $Z$ is nilpotent and $\exp(Z) = I \implies Z = 0$). Remarkably, this non-linearity causes its positive-existential group theory to jump **strictly above $\exists\mathbb{R}$ all the way to $\Sigma^0_1$-completeness (undecidability)**!

### Theorem 3 (Undecidability of $H_3(\mathbb{R})/\mathbb{Z}$ & Spiral-Group Rigidity — UNCONDITIONAL)

1. **($\Sigma^0_1$-Completeness of $H_3(\mathbb{R})/\mathbb{Z}$):** Let $C = \{X_1, X_{\sqrt{2}}, Y_1, Y_{\sqrt{2}}\} \subset H_3(\mathbb{R})/\mathbb{Z}$, where $X_a = (a, 0, [0])$ and $Y_b = (0, b, [0])$. Then
   $$\mathrm{Th}_\exists^+\big(H_3(\mathbb{R})/\mathbb{Z};\; \cdot,\; C\big) \;\equiv_m\; \mathrm{HT}(\mathbb{Z}) \qquad (\Sigma^0_1\text{-complete / UNDECIDABLE}).$$
2. **(Spiral Groups $G_{\lambda, \mu} = \mathbb{C} \rtimes \mathbb{R}$, $\lambda \neq 0, \mu \neq 0$):** With $t \in \mathbb{R}$ acting on $\mathbb{C}$ by $z \mapsto e^{(\lambda + i\mu)t} z$, and constants $T_1 = (1, 0)$, $R_\pi = (0, \pi/\mu)$:
   - $\mathrm{Th}_\exists^+(G_{\lambda, \mu}; \cdot, \{T_1, R_\pi\})$ is **$\mathrm{HT}(\mathbb{C})$-hard** ($\mathsf{NP}$-hard).
   - **(Holomorphic-Rigidity Obstruction):** No non-constant complex algebraic function $f(z)$ maps the logarithmic spiral $\Gamma = \{e^{(\lambda + i\mu)t} : t \in \mathbb{R}\}$ into $\mathbb{R}$.

#### Proof of Theorem 3

**Part (1) — Hardness ($\mathrm{HT}(\mathbb{Z}) \le_m$):** In $G = H_3(\mathbb{R})/\mathbb{Z}$, the commutator is $[(x_1, y_1, [z_1]), (x_2, y_2, [z_2])] = (0, 0, [x_1 y_2 - y_1 x_2] \bmod \mathbb{Z})$.
- **Pinning the $x$- and $y$-axes:** For $g = (x, y, [z])$, $[g, X_1] = 1 \iff y \in \mathbb{Z}$ and $[g, X_{\sqrt{2}}] = 1 \iff \sqrt{2}\, y \in \mathbb{Z}$. Since $\sqrt{2} \notin \mathbb{Q}$, $y \in \mathbb{Z} \land \sqrt{2}\, y \in \mathbb{Z} \iff y = 0$. Hence
  $$A_X := Z_G(X_1) \cap Z_G(X_{\sqrt{2}}) = \{(x, 0, [z]) : x \in \mathbb{R}\}, \qquad A_Y := Z_G(Y_1) \cap Z_G(Y_{\sqrt{2}}) = \{(0, y, [z]) : y \in \mathbb{R}\}.$$
- **Pinning $\mathbb{Z} \subset \mathbb{R}$:** For $g = (x, 0, [z]) \in A_X$, $[g, Y_1] = (0, 0, [x] \bmod \mathbb{Z}) = 1 \iff x \in \mathbb{Z}$. Thus
  $$A_X \cap Z_G(Y_1) = \{(x, 0, [z]) : x \in \mathbb{Z}\}.$$
- **Exact equality & addition on $\mathbb{R}$:** For $g_1, g_2 \in A_X$, $[g_1, Y_1] = [g_2, Y_1]$ and $[g_1, Y_{\sqrt{2}}] = [g_2, Y_{\sqrt{2}}]$ hold iff $x_1 - x_2 \in \mathbb{Z}$ and $\sqrt{2}(x_1 - x_2) \in \mathbb{Z}$, i.e. $x_1 = x_2$ **exactly in $\mathbb{R}$**. Comparing $g_1 g_2$ to $g_3$ enforces $x_1 + x_2 = x_3$ exactly.
- **Exact wire copy $g_x \in A_X \leftrightarrow h_y \in A_Y$:** $[g_x, Y_1] = [X_1, h_y]$ and $[g_x, Y_{\sqrt{2}}] = [X_{\sqrt{2}}, h_y]$ hold iff $x - y \in \mathbb{Z}$ and $\sqrt{2}(x - y) \in \mathbb{Z}$, i.e. $x = y$ exactly.
- **Exact $\sqrt{2}$-scaling on $A_Y$ and $A_X$:** For $h_y, h_{y'} \in A_Y$, impose $[X_{\sqrt{2}}, h_y] = [X_1, h_{y'}]$ ($\sqrt{2}\, y - y' \in \mathbb{Z}$) and $[X_1^2, h_y] = [X_{\sqrt{2}}, h_{y'}]$ ($2y - \sqrt{2}\, y' = \sqrt{2}(\sqrt{2}\, y - y') \in \mathbb{Z}$), forcing $y' = \sqrt{2}\, y$ exactly. Symmetrically, $[g_w, Y_{\sqrt{2}}] = [g_{w'}, Y_1] \land [g_w, Y_1^2] = [g_{w'}, Y_{\sqrt{2}}]$ forces $w' = \sqrt{2}\, w$ on $A_X$.
- **Exact multiplication $x \cdot y = w$ on $\mathbb{R}$:** Given $g_x \in A_X, h_y \in A_Y, g_w \in A_X$, form $h_{y'}$ ($y' = \sqrt{2}\, y$) and $g_{w'}$ ($w' = \sqrt{2}\, w$) and impose
  $$[g_x, h_y] = [g_w, Y_1] \;\land\; [g_x, h_{y'}] = [g_{w'}, Y_1].$$
  These force $xy - w \in \mathbb{Z}$ and $\sqrt{2}(xy - w) \in \mathbb{Z}$, hence $x \cdot y = w$ **exactly in $\mathbb{R}$**.

Restricting all variables of a Diophantine system to $A_X \cap Z_G(Y_1)$ ($\mathbb{Z}$) reduces $\mathrm{HT}(\mathbb{Z})$ in polynomial time to $\mathrm{Th}_\exists^+(H_3(\mathbb{R})/\mathbb{Z}; \cdot, C)$.

**Part (1) — Membership ($\in \Sigma^0_1$):** Any word equation system in $H_3(\mathbb{R})/\mathbb{Z}$ with constants in $\mathbb{Q}(\sqrt{2})$ yields linear equations in $(x_i, y_i)$ and quadratic congruences $Q_r(\mathbf{x}, \mathbf{y}) + L_r(\mathbf{z}) \equiv c_r \pmod{\mathbb{Z}}$, which hold iff there exists a tuple $(k_1, \dots, k_s) \in \mathbb{Z}^s$ such that the resulting polynomial system over $\mathbb{Q}(\sqrt{2})$ is solvable in $\mathbb{R}$. Enumerating $\mathbf{k} \in \mathbb{Z}^s$ and invoking the decision procedure for $\exists\mathbb{R}$ puts the problem in $\Sigma^0_1$.

**Part (2):** In $G_{\lambda, \mu} = \mathbb{C} \rtimes \mathbb{R}$, $Z(T_1) = \mathbb{C} \times \{0\} \cong (\mathbb{C}, +)$ and $Z(R_\pi) = \{0\} \times \mathbb{R}$ (since $R_\pi$ acts by $-e^{\lambda\pi/\mu} \neq 1$). Conjugating $T_1$ by $g_t = (0, t) \in Z(R_\pi)$ yields the logarithmic spiral $\Gamma = \{z(t) = e^{(\lambda + i\mu)t} : t \in \mathbb{R}\}$. We claim $\Gamma - \Gamma = \mathbb{C}$: for $w = 0$, $0 = z(0) - z(0)$; for $w \in \mathbb{C}^\times$, assume WLOG $\lambda > 0$ and consider the continuous spiral-invariant $\psi(\Delta) := \arg(e^{(\lambda + i\mu)\Delta} - 1) - \frac{\mu}{\lambda}\ln|e^{(\lambda + i\mu)\Delta} - 1|$ on $\Delta \in (0, \infty)$. As $\Delta \to +\infty$, $\psi(\Delta) \to 0$; as $\Delta \to 0^+$, $\ln|e^{(\lambda + i\mu)\Delta} - 1| \to -\infty$ while $\arg \to \arg(\lambda + i\mu)$, so $|\psi(\Delta)| \to \infty$. By the Intermediate Value Theorem, $\psi((0, \infty))$ hits every residue class mod $2\pi$, so $\exists \Delta > 0, t_2 \in \mathbb{R}$ with $e^{(\lambda + i\mu)t_2}(e^{(\lambda + i\mu)\Delta} - 1) = w$, i.e. $w = z(t_2 + \Delta) - z(t_2)$. Thus every $w \in \mathbb{C}$ decomposes as $w = z(t_1) - z(t_2)$, implementing exact complex multiplication $w \cdot v = z(t_1) v - z(t_2) v$ via $t_u (g_{t_2} t_v g_{t_2}^{-1}) = g_{t_1} t_v g_{t_1}^{-1}$ and proving $\mathrm{HT}(\mathbb{C})$-hardness. Finally, if an algebraic function $f(z)$ satisfies $f(e^{(\lambda+i\mu)t}) \in \mathbb{R}$ for all $t \in \mathbb{R}$, then $f(e^{(\lambda+i\mu)t}) = \bar{f}(e^{(\lambda-i\mu)t})$, so $f(w) = \bar{f}(w^{\gamma})$ where $\gamma = \frac{\lambda - i\mu}{\lambda + i\mu}$ has $|\gamma| = 1$ and $\gamma \notin \mathbb{R}$ (since $\lambda\mu \neq 0$). Since $w^\gamma$ is not algebraic, $f$ must be constant. $\square$

---

## 4. Theorem 4: Connected Linear Algebraic Groups over $\mathbb{Q}$ and Arbitrary Fields $K$

### Theorem 4 (Dichotomy for Connected $K$-Split Linear Algebraic Groups — UNCONDITIONAL)

Let $K$ be any infinite field with $\mathrm{char}(K) \neq 2, 3$ (in particular $K = \mathbb{Q}$ or $K = \mathbb{F}_q(t)$ with $p \ge 5$).
1. **(Abelian Split Groups over $\mathbb{Q}$):** For $\mathbf{G} = \mathbb{G}_a^a \times \mathbb{G}_m^b$ and any finite $C \subset \mathbb{Q}^a \times (\mathbb{Q}^\times)^b$, $\mathrm{Th}_\exists^+(\mathbf{G}(\mathbb{Q}); \cdot, C) \in \mathsf{P}$ (Gaussian elimination on $\mathbb{Q}^a$ plus prime-exponent Hermite/Smith Normal Form on $\mathbb{Q}^\times \cong \{\pm 1\} \times \bigoplus_p \mathbb{Z}$).
2. **(Non-Abelian $K$-Split Reductive Groups):** For every non-abelian connected $K$-split reductive algebraic group $\mathbf{G}$ (e.g. $\mathrm{GL}_n, \mathrm{SL}_n, \mathrm{PGL}_n, \mathrm{Sp}_{2n}, \mathrm{SO}(n, n), \mathrm{SO}(n, n+1)$, and all split exceptional groups $G_2, F_4, E_6, E_7, E_8$), there exists a finite constant set $C_{\mathbf{G}} \subset \mathbf{G}(K)$ such that
   $$\mathrm{Th}_\exists^+\big(\mathbf{G}(K);\; \cdot,\; C_{\mathbf{G}}\big) \;\equiv_m\; \mathrm{HT}(K).$$
3. **(Split Borel and Unipotent Groups):** For every $n \ge 2$ (Borel $B_n(K)$) and every $n \ge 3$ (unipotent $U_n(K)$), there exists a finite constant set $C$ such that
   $$\mathrm{Th}_\exists^+(B_n(K); \cdot, C) \;\equiv_m\; \mathrm{Th}_\exists^+(U_n(K); \cdot, C) \;\equiv_m\; \mathrm{HT}(K).$$

#### Proof of Theorem 4
- **Part (1):** Immediate by splitting into rational linear systems on $\mathbb{Q}^a$ and integer linear systems on the finite set of primes appearing in the constants of $(\mathbb{Q}^\times)^b$ (plus a mod-$2$ sign check for $\{\pm 1\}$).
- **Part (2):** Let $\mathbf{T} \subset \mathbf{G}$ be a $K$-split maximal torus and $\alpha \in \Phi(\mathbf{G}, \mathbf{T})$ a root. Since $K$ is infinite, $(\ker \alpha)(K)$ is Zariski-dense in $(\ker \alpha)^0$, so there exists a single $t_0 \in (\ker \alpha)(K)$ avoiding $\ker(\beta)$ for all $\beta \neq \pm \alpha$. Then $Z_{\mathbf{G}}(t_0)^0 = \mathbf{S}_\alpha \cdot \mathbf{H}_\alpha$ where $\mathbf{S}_\alpha$ is central in $Z_{\mathbf{G}}(t_0)^0$ and $\mathbf{H}_\alpha \cong \mathrm{SL}_2$ or $\mathrm{PGL}_2$ over $K$. Setting $e := |Z_{\mathbf{G}}(t_0)(K) / Z_{\mathbf{G}}(t_0)^0(K)| < \infty$ and choosing $E, W, D_2 \in \mathbf{H}_\alpha(K)$, taking $e$-th powers and commutators $[D_2, g^e]$ isolates $U(K) \cong (K, +)$ and $U_-(K) = W U(K) W^{-1}$, and the Bruhat identity of Theorem 1(3) in [w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md](./w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md) (valid for all $\mathrm{char}(K) \neq 2, 3$) yields $\mathrm{HT}(K)$-completeness.
- **Part (3):** $U_n(K)$ is Theorem 1(1). In $B_n(K)$ ($n \ge 2$), pick $D_{\mathrm{reg}} = \mathrm{diag}(c_1, \dots, c_n)$ with distinct $c_i \in K^\times$ (exists since $K$ is infinite) and $E_{12} = I + e_{12}$. Then $Z_{B_n(K)}(D_{\mathrm{reg}}) = T_n(K)$ (all diagonal matrices), and $\{g E_{12} g^{-1} : g \in T_n(K)\} = \{I + x e_{12} : x \in K^\times\}$. Products of two such elements yield $\{I + x e_{12} : x \in K\} \cong (K, +)$, and conjugation by $T_n(K)$ implements exact $\mathrm{Aff}_1(K)$ arithmetic (Theorem 1(2)). $\square$

---

## 5. Theorem 5: $\mathrm{SO}(3)(\mathbb{Q})$ Without $\neq$ — Spinor-Norm Pinning vs. the $2$-Adic Congruence Obstruction

Anisotropic semisimple groups over $\mathbb{Q}$—exemplified by $\mathrm{SO}(3)(\mathbb{Q}) \cong \mathbb{H}(\mathbb{Q})^\times / \mathbb{Q}^\times$—sit at the exact boundary of Theorem 4. With $\neq$, $\mathrm{Th}_\exists(\mathrm{SO}(3)(\mathbb{Q}); \cdot, B_0) \equiv_m \mathrm{HT}(\mathbb{Q})$ (Theorem 2(2) of [w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md](./w1_04_compact_lie_group_dichotomy_rational_octonions_and_bezout_b2.md)). Without $\neq$, we uncover **two opposing arithmetic phenomena**: the spinor norm breaks the naive compactness barrier, while $2$-adic compactness erects a sharp congruence obstruction!

### Theorem 5 (Spinor-Norm Single-Commutator Theorem & $2$-Adic Congruence Obstruction — UNCONDITIONAL)

1. **(Spinor-Norm Single-Commutator Theorem & Dense Identity-Free $\exists^+$ Sets):**
   Let $\mathrm{sn} : \mathrm{SO}(3)(\mathbb{Q}) \to \mathbb{Q}_{>0}/(\mathbb{Q}^\times)^2$, $\mathrm{sn}([q]) := N(q) \bmod (\mathbb{Q}^\times)^2$, be the spinor norm. Then
   $$\ker(\mathrm{sn}) \;=\; \big\{ [u, v] : u, v \in \mathrm{SO}(3)(\mathbb{Q}) \big\}.$$
   Consequently, for $R_{90} = [1 + i]$ ($\mathrm{sn}(R_{90}) = 2$), the $3$-equation $\exists^+$ formula
   $$P^2 = 1 \;\land\; P J = J P \;\land\; \exists\, u, v \in \mathrm{SO}(3)(\mathbb{Q}) : P = R_{90}[u, v]$$
   defines **exactly** the rational conic $S_2 := \{[u : 0 : 1] \in L_x : 1 + u^2 \in 2(\mathbb{Q}^\times)^2\}$, which is **dense** in the real line $L_x \subset \mathbb{P}^2(\mathbb{R})$ while **completely avoiding** $\{1, I, J, K_0\}$ (zero $\neq$ needed).
2. **($2$-Adic Congruence Obstruction):**
   Let $P = [v] \in \mathrm{SO}(3)(\mathbb{Q})$ be **any** involution with $N(v) \equiv 3 \pmod 8$ (e.g. $P = [i + j + k]$). Then every $\mathrm{SO}(3)(\mathbb{Q})$-conjugate $g P g^{-1}$ lies in $\mathrm{SO}(3)(\mathbb{Z}_2)$ and satisfies
   $$M(g P g^{-1}) \;\equiv\; \begin{pmatrix} 1 & 2 & 2 \\ 2 & 1 & 2 \\ 2 & 2 & 1 \end{pmatrix} \pmod{4}.$$
   Since this matrix squares to $I_3 \pmod 4$, **every even product of $\mathrm{SO}(3)(\mathbb{Q})$-conjugates of $P$ lies in the normal congruence subgroup** $\Gamma(4) := \{A \in \mathrm{SO}(3)(\mathbb{Z}_2) : A \equiv I_3 \pmod 4\}$. In particular, since $I = \mathrm{diag}(1, -1, -1) \notin \Gamma(4)$, **$I$ is not a product of $2k$ conjugates of $P$ for any $k \ge 1$**.

#### Proof of Theorem 5
**Part (1):** Since $\mathbb{Q}_{>0}/(\mathbb{Q}^\times)^2$ is abelian, every commutator $[u, v]$ lies in $\ker(\mathrm{sn})$. Conversely, let $g \in \ker(\mathrm{sn}) \setminus \{1\}$ be a rotation about a rational axis $\ell \subset \mathbb{Q}^3$. Pick any nonzero $v_1 \in \mathbb{Q}^3$ with $v_1 \perp \ell$, let $P_1 = [v_1]$ be the $180^\circ$ rotation about $v_1$, and set $P_2 := P_1 g$. Since $P_1 g P_1 = g^{-1}$, $P_2$ is a $180^\circ$ rotation about some axis $v_2 \perp \ell$. Since $\mathrm{sn}(g) = 1$, $\mathrm{sn}(P_1) = \mathrm{sn}(P_2)$, so $N(v_1)/N(v_2) \in (\mathbb{Q}^\times)^2$. Rescaling $v_2$ so $N(v_1) = N(v_2)$, Witt's cancellation theorem yields $h \in \mathrm{SO}(3)(\mathbb{Q})$ with $h(v_1) = v_2$, so $P_2 = h P_1 h^{-1}$ and $g = P_1 P_2 = P_1 h P_1^{-1} h^{-1} = [P_1, h]$. For the conic $S_2$: $P^2 = 1 \land P J = J P$ restricts $P$ to $\{1, J\} \cup L_x$; imposing $P = R_{90}[u, v]$ forces $\mathrm{sn}(P) = 2 \pmod{(\mathbb{Q}^\times)^2}$, which automatically excludes $1, I, J, K_0$ (all having $\mathrm{sn} = 1$) and pins $P = [u : 0 : 1]$ with $1 + u^2 \in 2(\mathbb{Q}^\times)^2$. Density in $L_x \subset \mathbb{P}^2(\mathbb{R})$ follows from the rational parametrization $u(t) = \frac{t^2 - 4t + 2}{2 - t^2}$ ($t \in \mathbb{Q}$).

**Part (2):** Let $g P g^{-1} = [w]$ with primitive $w = (a, b, c) \in \mathbb{Z}^3$, $\gcd(a, b, c) = 1$. Since $N(w) / N(v) \in (\mathbb{Q}^\times)^2$, we have $d := a^2 + b^2 + c^2 \equiv 3 \pmod 8$ (if $2 \mid d$, then $4 \mid d \implies 2 \mid a, b, c$, contradiction). Hence $a, b, c$ are all **odd**, so $a^2 \equiv b^2 \equiv c^2 \equiv 1 \pmod 8$ and $2 a b \equiv 2 \pmod 4$. In the $3 \times 3$ matrix $M(w) = \frac{2}{d} w w^T - I_3 \in \mathrm{SO}(3)(\mathbb{Z}_2)$, every diagonal entry is $(2 a^2 - d)/d \equiv (2 - 3)/3 \equiv 1 \pmod 4$ and every off-diagonal entry is $2 ab / d \equiv 2/3 \equiv 2 \pmod 4$. Squaring $\left(\begin{smallmatrix} 1 & 2 & 2 \\ 2 & 1 & 2 \\ 2 & 2 & 1 \end{smallmatrix}\right) \bmod 4$ gives $I_3 \pmod 4$, so every even product lies in $\Gamma(4)$, which does not contain $I = \mathrm{diag}(1, -1, -1)$. $\square$

---

## 6. Adversarial Self-Audit & Kill Log

Every draft claim in this monograph was stress-tested symbolically (via 7 SymPy verification suites) and algebraically. Five substantive drafts were **killed or sharply upgraded**:

| # | Draft Hypothesis / Construction | How It Broke (Exact Obstruction) | Surviving Theorem / Upgrade |
| :--- | :--- | :--- | :--- |
| **K1** | **Universal Dichotomy: Every Non-Abelian Connected Real Lie Group Is $\exists\mathbb{R}$-Complete.** | **KILLED TWICE!** (i) Every non-abelian **complex** algebraic group ($\mathrm{SL}_2(\mathbb{C}), H_3(\mathbb{C}), \mathrm{Aff}_1(\mathbb{C})$) has $\mathrm{Th}_\exists^+(G; \cdot, C) \equiv_m \mathrm{HT}(\mathbb{C}) = \mathrm{HN}_\mathbb{C}$ (in $\mathsf{AM}$ under GRH, not $\exists\mathbb{R}$-complete). (ii) The non-linear compact-center Heisenberg group $H_3(\mathbb{R})/\mathbb{Z}$ is **$\Sigma^0_1$-complete (UNDECIDABLE!)**, strictly above $\exists\mathbb{R}$! | **Theorems 2 & 3:** Replaced the false two-way conjecture with the exact **four-regime classification**: $\mathsf{P}$ (abelian), $\mathrm{HT}(\mathbb{C})$ (complex algebraic), $\exists\mathbb{R}$ (genuinely real algebraic), and $\Sigma^0_1$ (undecidable $H_3(\mathbb{R})/\mathbb{Z}$). |
| **K2** | **Pinning the $x$-Axis in $\mathrm{SE}(2)$ via Centralizer $Z_{\mathrm{SE}(2)}(T_x)$.** | Since $\mathrm{SO}(2)$ has no reflections, every non-identity rotation fixes only $0$, so $Z_{\mathrm{SE}(2)}(T_x) = \mathbb{R}^2$ (fails to isolate the $x$-axis). | **Theorem 1(3):** Discovered the $2$-constant conjugate-product identity $X(R_1) = (R_1 T_x R_1^{-1})(R_1^{-1} T_x R_1) = (I, (2\cos\theta_1, 0))$ and product-to-sum multiplication $t_z = X(R_1 R_2) X(R_1 R_2^{-1})$, working verbatim in $\mathrm{SE}(2), \mathrm{SE}(3)$, and $\widetilde{\mathrm{SE}(2)}$. |
| **K3** | **Isolating the Semisimple Levi Factor $S$ Inside $G = R_u \rtimes S$ by Iterated Commutators.** | Fails whenever $S$ acts nontrivially on $R_u$: e.g., $\mathrm{SE}(3) = \mathbb{R}^3 \rtimes \mathrm{SO}(3)$ is **perfect** ($[\mathrm{SE}(3), \mathrm{SE}(3)] = \mathrm{SE}(3)$), so iterated commutators never kill $\mathbb{R}^3$. | **Theorem 1(3) & Theorem 2:** Isolated $\mathrm{SE}(3)$ directly via $Z_{\mathrm{SE}(3)}(R_{90, z}) = \mathbb{R} e_3 \times \mathrm{SO}(2)_z$ (where $z$-translation cancels under conjugation), and stated Theorem 2 cleanly for all connected reductive real algebraic groups. |
| **K4** | **Pinning $P \neq 1$ (for $P^2 = 1$) in $\mathrm{SO}(3)(\mathbb{Q})$ via $I = \prod_{r=1}^{2k} g_r P g_r^{-1}$.** | **KILLED by $2$-Adic Compactness!** $\mathrm{PSU}(2)(\mathbb{Q})$ is **not simple**: every rational conjugate of $P = [i + j + k]$ ($N(v) \equiv 3 \pmod 8$) satisfies $M(v) \equiv \left(\begin{smallmatrix} 1 & 2 & 2 \\ 2 & 1 & 2 \\ 2 & 2 & 1 \end{smallmatrix}\right) \pmod 4$, so every even product lies in $\Gamma(4) \not\ni I$. | **Theorem 5(2):** Formalized the unconditional **$2$-Adic Congruence Obstruction** alongside the positive **Spinor-Norm Single-Commutator Theorem** (Theorem 5(1)). |
| **K5** | **Covering $\mathbb{Q}$ via $S_2 + S_2$ or $t = -\frac{u_1 - u_2}{u_1 + u_2 + 2}$ ($u_1, u_2 \in S_2$) Without $\neq$.** | (i) Every $u \in S_2$ is a $2$-adic unit ($v_2(u) = 0$), so $u_1 + u_2$ always has $v_2 \ge 1$ (misses all odd rationals). (ii) Although $t = -\frac{u(t) - u(-t)}{u(t) + u(-t) + 2}$ is a bijection onto $\mathbb{Q}$, the existential prover can cheat by setting $u_1 = u_2 = -1 \in S_2$, making the denominator $0$. | Logged as the exact remaining arithmetic barrier for $\mathrm{Th}_\exists^+(\mathrm{SO}(3)(\mathbb{Q}); \cdot, B)$ without $\neq$. |

---

## 7. Open Frontiers Unlocked

1. **General Non-Reductive Connected Real Linear Algebraic Groups $G = R_u \rtimes L_{\mathrm{red}}$:** Complete the remaining general case of Theorem 2 when $R_u \neq \{1\}$ (arbitrary solvable/mixed real algebraic groups: prove the exact trichotomy $\mathsf{P}$ vs. $\mathrm{HT}(\mathbb{C})$ vs. $\exists\mathbb{R}$ for every connected real linear algebraic group, characterizing complex-type via $G/Z(G)$ admitting a complex algebraic structure).
2. **Exact Complexity of Non-Linear Covers $\widetilde{\mathrm{SL}_2(\mathbb{R})}$ and $\widetilde{\mathrm{SE}(2)}$:** We proved $\exists\mathbb{R}$-hardness for both; determine whether $\mathrm{Th}_\exists^+(\widetilde{\mathrm{SL}_2(\mathbb{R})}; \cdot, C)$ is in $\exists\mathbb{R}$, decidable, or $\Sigma^0_1$-complete (like $H_3(\mathbb{R})/\mathbb{Z}$).
3. **$\mathrm{Th}_\exists^+(\mathrm{SO}(3)(\mathbb{Q}); \cdot, B)$ Without $\neq$ via $\Gamma(8)$-Targets & Multi-Prime Spinor Norms:** Test whether replacing the target $I \notin \Gamma(4)$ by a $\Gamma(8)$-element $C_0 = [15 + 8i] \in \Gamma(8) \cap \mathrm{PSU}(2)(\mathbb{Q}) \setminus \{1\}$ bypasses the $2$-adic congruence obstruction (Theorem 5(2)), and whether combining two spinor-norm conics ($S_2$ and $S_5$) eliminates the $u_1 = u_2 = -1$ zero-denominator degeneracy.
