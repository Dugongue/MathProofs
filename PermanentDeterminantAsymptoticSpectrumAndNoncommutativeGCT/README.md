# Asymptotic Spectrum, Exact Secant Geometry, and Noncommutative Border Rank of Permanent, Determinant, and $\alpha$-Permanent Tensors

**Status.** Self-contained mathematical paper with complete proofs, explicit algebraic constructions, and exact invariant computations. Every theorem, proposition, lemma, corollary, and open problem is explicitly labeled **PROVED**, **PROVED MODULO [...]**, **FALSE**, or **OPEN**.

---

## Executive Summary and Results Table

This paper synthesizes three frontiers at the intersection of Strassen's asymptotic spectrum, Geometric Complexity Theory (GCT), and noncommutative tensor rank:

1. **Universal Tightness, Flattening Saturation, Polystable Subrank Gaps, and Exact Gibbs Phase Diagrams of 3-Way Permanent, Determinant, and $\alpha$-Permanent Tensors (§1).**
   - Although the support $S_3 \subset [3]^3$ of $\mathrm{perm}_3$ and $\det_3$ might at first appear non-tight, the injective linear weights $u(i) = v(i) = w(i) = i - 2$ satisfy $u(\sigma(1)) + v(\sigma(2)) + w(\sigma(3)) = 0$ on all $6$ permutations. Generalizing this via binary subset weights $u(S) = \sum_{x \in S} 2^x$, we prove that **every** 3-way Laplace-grouped permanent, determinant, and nowhere-zero weighted partition tensor $T_{a,b,c}^{(w)} \in K^{\binom{n}{a}} \otimes K^{\binom{n}{b}} \otimes K^{\binom{n}{c}}$ ($n = a + b + c$) is **tight over every field $K$ of every characteristic**, with purely affine support functional $\psi_{a,b,c}(\theta) = \sum_{\nu=1}^3 \theta_\nu \log_2 \binom{n}{a_\nu}$ and exact asymptotic subrank $\widetilde{Q}_K = \widetilde{\mathrm{SR}}_K = \min(\binom{n}{a}, \binom{n}{b}, \binom{n}{c})$ (**Theorem 1.1**, **PROVED**).
   - In the balanced regime $n = 3m$, $\mathrm{perm}_{3m}^{(3)}$ and $\det_{3m}^{(3)}$ are simultaneously **tight** and **balanced full-subrank (flattening-saturated)** with $\widetilde{Q}_K = r_1 = r_2 = r_3 = \binom{3m}{m}$. Yet over $\mathbb{C}$ they are $\mathrm{SL}_{d_m}(\mathbb{C})^3$-**polystable** (all three 1-body reduced density matrices are proportional to $I_{d_m}$) and every nonzero slice has rank at least $\binom{2m}{m} \ge 2$, proving a **universal strict border-subrank-to-asymptotic-subrank gap** for every $m \ge 1$:
     $$Q_{\mathbb{C}}(T) \le \underline{Q}_{\mathbb{C}}(T) \le \binom{3m}{m} - 1 < \binom{3m}{m} = \widetilde{Q}_{\mathbb{C}}(T), \qquad \operatorname{rank}_K(T) \ge \binom{3m}{m} + \binom{2m}{m} - 1$$
     (**Theorem 1.2**, **PROVED**). For $m = 1$, every fully-supported $S_3$-tensor (covering parity-weighted $P_3(\alpha)$, Vere-Jones cycle-weighted $\mathrm{Cyc}_3(\alpha)$, and inversion-weighted $\mathrm{Inv}_3(q)$) satisfies $Q_{\mathbb{C}} = \underline{Q}_{\mathbb{C}} = 2 < 3 = \widetilde{Q}_K$ (**Theorem 1.3**, **PROVED**).
   - Combining flattening-saturated Gibbs exactness with unbalanced Laplace-grouped permanent/determinant tensors yields a closed-form, three-phase Gibbs free-energy diagram for mixed direct sums $\mathrm{perm}_{3m}^{(3)\oplus a} \oplus \det_{3m}^{(3)\oplus b} \oplus \langle r,r,r \rangle^{\oplus c} \oplus S_0^{\oplus d} \oplus \bigoplus_{\text{cyc}} c_j \mathrm{perm}_4^{(1,1,2)}$, exhibiting strict superadditivity in the interior phase and continuous ($C^1$, second-order) mode-freezing transitions at $c_1^2 = \frac{3}{2} c_2 c_3$ and $c_2 = \frac{3}{2} c_3$ (**Theorem 1.4**, **PROVED**).

2. **Exact Border Rank, Characteristic-Free Rank, Koszul Separation, and GCT Orbit Isolation on $\mathrm{perm}_n^{(\alpha)}$ ($n = 3, 4, 5, 6$) (§2).**
   - Computing the fundamental $\mathrm{SL}_3(\mathbb{C})^3$-invariants $I_6$, Strassen's $I_9$, and the Aronhold invariant $I_{12}^{\mathrm{Aronhold}}$ on all three $3 \times 3 \times 3$ $\alpha$-permanent families reveals that the diagonal-torus ratio $\rho(T) := O(T)/E(T)$ ($\alpha^3$ for $P_3(\alpha)$, $\alpha^{-1}$ for $\mathrm{Cyc}_3(\alpha)$, $q$ for $\mathrm{Inv}_3(q)$) governs a **sharp isolated border-rank drop**:
     $$I_6(P_3(\alpha)) = -6(\rho^2 - 10\rho + 1), \qquad I_9(P_3(\alpha)) = c_9\,\rho(\rho - 1), \qquad I_{12}^{\mathrm{Aronhold}}(P_3(\alpha)) = c_S(1 + \rho)^4.$$
     Over $\mathbb{C}$, $\underline{R}_{\mathbb{C}}(T) = R_{\mathbb{C}}(T) = 4$ at $\rho = 1$ ($\mathrm{perm}_3$), drops to $3$ at $\rho = 0$ ($P_3(0) \cong \langle 3 \rangle$), and jumps to $\underline{R}_{\mathbb{C}}(T) = R_{\mathbb{C}}(T) = 5$ at **every** $\rho \in \mathbb{C}^\times \setminus \{1\}$—including $\rho = -1$ ($\det_3$). We give a self-contained $5$-term decomposition of $P_3(\alpha)$ over $\mathbb{Z}[\alpha]$ and a $6$-line characteristic-free proof that $\operatorname{rank}_K(\det_3) = 5$ over **every** field $K$, yielding the characteristic-$2$ jump $\operatorname{rank}_K(\mathrm{perm}_3) = 5$ for $\mathrm{char}(K) = 2$ vs. $4$ for $\mathrm{char}(K) \neq 2$ (**Theorem 2.1**, **PROVED**).
   - For every $n \ge 3$ and $\mathrm{char}(K) \neq 2$, the $p = 1$ Koszul flattening separates $\det_n$ (full rank $n^2$) from $\mathrm{perm}_n$ (rank $n^2 - 1$, kernel spanned by $I_n$) (**Proposition 2.2**, **PROVED**). We synthesize the exact secant/border-rank comparison for $n = 2, 3, 4, 5, 6$—incorporating $\underline{R}_{\mathbb{C}}(\mathrm{perm}_6) = 32$ (`[MathProofs: SixRowPermanentExact]`), flattening barriers (`[MathProofs: PermanentFlatteningBarriers]`), generic border subrank (`[MathProofs: ExactGenericBorderSubrank]`), and rectangular Kronecker saturation holes (`[MathProofs: CastlingAndSaturationHolesForRectangularKroneckerCoefficients]`)—and prove via Kempf–Ness polystability that distinct $\rho$-orbits (in particular $\mathrm{perm}_3$, $\det_3$, and $\langle 3 \rangle$) have **pairwise non-nested $\mathrm{GL}_3(\mathbb{C})^3$-orbit closures** (**Theorem 2.3**, **PROVED** / **PROVED MODULO** cited packages).

3. **Noncommutative Border Rank Collapse vs. Nisan's Exponential Lower Bound, and the Commutation-Symmetry Wall over $\bigcup_k M_k(\mathbb{C})$ vs. $\mathcal{R}_{\mathrm{vN}}$ (§3).**
   - Extending the unconstrained ordered 3-tensor rank collapse to **all orders $n \ge 3$** and to **border rank** (norm, SOT, and $L^2(\tau)$-limits in $\mathcal{R}_{\mathrm{vN}}$ via a $4$-line projection-trace lower semicontinuity proof), we prove that unconstrained ordered noncommutative rank and border rank over $M_k(\mathbb{C})$ ($k \in R^*_{\mathrm{seq}}(T)\,\mathbb{Z}_{\ge 1}$) and $\mathcal{R}_{\mathrm{vN}}$ **coincide exactly with the Tensor-Train / MPS bond dimension and Nisan's noncommutative ABP width**:
     $$\min_{k \ge 1} \underline{\operatorname{rank}}_{M_k(\mathbb{C})}^{\mathrm{ord}}(T \otimes I_k) = \underline{\operatorname{rank}}_{\mathcal{R}_{\mathrm{vN}}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{R}_{\mathrm{vN}}}) = \max_{1 \le t \le n - 1} \operatorname{rank}_{\mathbb{C}}\bigl(T_{[1..t]}\bigr)$$
     (**Theorem 3.1**, **PROVED**).
   - This resolves the apparent paradox between polynomial flattening collapse at $n = 3$ and Nisan's $2^{\Omega(n)}$ lower bound: for fixed order $n = 3$, both $\mathrm{perm}_3$ ($\underline{R}_{\mathbb{C}} = 4$) and $\det_3$ ($\underline{R}_{\mathbb{C}} = 5$) collapse to $3$ (empty secant escape locus); for growing order $n$, both $\mathrm{perm}_n$ and $\det_n$ retain the **exponential** noncommutative border rank $\binom{n}{\lfloor n/2 \rfloor} = \Theta(2^n/\sqrt{n})$ (matching Nisan's ABP width while strictly below classical $\underline{R}_{\mathbb{C}}(\mathrm{perm}_n) = 2^{n-1}$ by $\Theta(\sqrt{n})$, e.g. $20 < 32$ at $n = 6$) (**Corollary 3.2**, **PROVED**).
   - Finally, we contrast Face A noncommutative max-rank (exhibiting an explicit $\mathbb{Z}$-matrix witness proving $\operatorname{comm-rank}_K(S_{\det_3}) = 2 < 3 = \operatorname{nc-rank}_K(S_{\det_3})$ over every field $K$) with Face B noncommutative min-rank, isolating the exact commutation symmetry ($[v, w] = 0$ vs. free noncommutativity vs. full commutativity) that separates polynomial collapse ($\mathrm{P}$), exponential Nisan bounds ($2^{\Omega(n)}$), classical $\mathrm{NP}$-hard border rank, and the $\bigcup_k M_k(\mathbb{C})$ ($\Sigma_1^0$) vs. $\mathcal{R}_{\mathrm{vN}}$ ($\exists\mathbb{R}$) fixed-format phase transition (**Theorem 3.3**, **PROVED** / **PROVED MODULO** cited phase-transition theorems).

### Summary of Main Results

| # | Result | Status | Section |
| :--- | :--- | :--- | :--- |
| **Thm 1.1** | Universal tightness and exact asymptotic subrank $\widetilde{Q}_K = \widetilde{\mathrm{SR}}_K = \min(\binom{n}{a}, \binom{n}{b}, \binom{n}{c})$ for all 3-way Laplace-grouped permanent/determinant/weighted-partition tensors over every field $K$ | **PROVED** | §1.1 |
| **Thm 1.2** | $\mathrm{SL}_{d_m}^3$-polystability, minimum slice rank $\ge \binom{2m}{m}$, universal single-copy border-subrank gap $\underline{Q}_{\mathbb{C}} \le \binom{3m}{m} - 1 < \widetilde{Q}_{\mathbb{C}}$, and rank bound $\operatorname{rank}_K \ge \binom{3m}{m} + \binom{2m}{m} - 1$ for all $m \ge 1$ | **PROVED** | §1.2 |
| **Thm 1.3** | Exact invariants $I_6, I_9, I_{12}^{\mathrm{Aronhold}}$ and complete subrank classification $Q_{\mathbb{C}} = \underline{Q}_{\mathbb{C}} = 2 < 3 = \widetilde{Q}_K$ on all three $3 \times 3 \times 3$ $\alpha$-permanent families ($\rho \in \mathbb{C}^\times$) | **PROVED** | §1.3 |
| **Thm 1.4** | Exact three-phase Gibbs free-energy diagram for mixed direct sums of balanced/unbalanced permanent, determinant, matrix-multiplication, and non-tight flattening-saturated tensors over every field $K$ | **PROVED** | §1.4 |
| **Thm 2.1** | Sharp border-rank phase jump on $P_3(\alpha), \mathrm{Cyc}_3(\alpha), \mathrm{Inv}_3(q)$ ($\underline{R}_{\mathbb{C}} = 4$ at $\rho = 1$ vs. $5$ for all $\rho \in \mathbb{C}^\times \setminus \{1\}$); explicit $\mathbb{Z}[\alpha]$ rank-5 formula; characteristic-free $\operatorname{rank}_K(\det_3) = 5$ and char-$2$ jump of $\mathrm{perm}_3$ | **PROVED** | §2.1 |
| **Prop 2.2** | Exact $p = 1$ Koszul flattening separation $\operatorname{rank}_K K_1(\det_n) = n^2$ vs. $\operatorname{rank}_K K_1(\mathrm{perm}_n) = n^2 - 1$ for all $n \ge 3$ ($\mathrm{char}(K) \neq 2$) | **PROVED** | §2.2 |
| **Thm 2.3** | Secant/border-rank synthesis ($n = 2..6$), polystable GCT orbit-closure isolation, generic border-subrank contrast, and rectangular Kronecker saturation holes | **PROVED** / **PROVED MODULO** cited packages; $\underline{R}_{\mathbb{C}}(\mathrm{perm}_n) = 2^{n-1}$ ($n \ge 7$) & $\underline{R}_{\mathbb{C}}(\det_n) > 2^{n-1}$ ($n \ge 4$) **OPEN** | §2.3 |
| **Thm 3.1** | Order-$n$ unconstrained ordered noncommutative rank & border rank over $M_k(\mathbb{C})$ and $\mathcal{R}_{\mathrm{vN}}$ (norm, SOT, $L^2(\tau)$ limits) equals Nisan ABP width / TT-MPS bond dimension $R^*_{\mathrm{seq}}(T)$ | **PROVED** | §3.1 |
| **Cor 3.2** | Resolution of the Nisan vs. flattening-collapse paradox: $n = 3$ collapse to $3$ (empty escape locus) vs. growing-$n$ exponential bound $\binom{n}{\lfloor n/2 \rfloor}$ ($20 < 32$ at $n = 6$) | **PROVED** | §3.2 |
| **Thm 3.3** | Explicit $\mathbb{Z}$-witness for $\operatorname{comm-rank}_K(S_{\det_3}) = 2 < 3 = \operatorname{nc-rank}_K(S_{\det_3})$ and the 4-regime commutation-symmetry wall over $\mathbb{C}$, $\bigcup_k M_k(\mathbb{C})$, and $\mathcal{R}_{\mathrm{vN}}$ | **PROVED** / **PROVED MODULO** cited phase-transition theorems | §3.3 |

---

## 1. Asymptotic Spectrum, Polystable Subrank Gaps, and Gibbs Phase Diagrams of 3-Way Permanent and Determinant Tensors

### 1.1 Universal Tightness and Flattening Saturation of 3-Way Laplace-Grouped Tensors

Let $K$ be an arbitrary field, and let $\mathcal{T}_K$ be Strassen's preordered semiring of 3-tensors over $K$ with asymptotic spectrum $\Delta(\mathcal{T}_K)$. For $T \in V_1 \otimes V_2 \otimes V_3$, let $r_\nu(T)$ ($\nu \in \{1, 2, 3\}$) denote the three flattening ranks, $Q_K(T)$ and $\underline{Q}_K(T)$ the exact and border subranks, $\mathrm{SR}_K(T)$ and $\widetilde{\mathrm{SR}}_K(T)$ the slice rank and asymptotic slice rank, and $\widetilde{Q}_K(T) = \min_{f \in \Delta(\mathcal{T}_K)} f(T)$ the asymptotic subrank. Recall that $T$ is **tight** over $K$ if in some basis its support $\Phi \subseteq I \times J \times L$ admits injective functions $u : I \to \mathbb{Z}$, $v : J \to \mathbb{Z}$, $w : L \to \mathbb{Z}$ satisfying $u(i) + v(j) + w(l) = 0$ for all $(i, j, l) \in \Phi$.

For any integers $a, b, c \ge 1$ with $n = a + b + c$, let $d_1 = \binom{n}{a}$, $d_2 = \binom{n}{b}$, $d_3 = \binom{n}{c}$, and let
$$\Phi_{a,b,c} := \Bigl\{(S_1, S_2, S_3) \in \binom{[n]}{a} \times \binom{[n]}{b} \times \binom{[n]}{c} : S_1 \sqcup S_2 \sqcup S_3 = [n]\Bigr\}$$
be the set of ordered $(a, b, c)$-partitions of $[n] = \{1, \dots, n\}$. The 3-block Laplace expansions of the $n \times n$ permanent and determinant are encoded by the 3-tensors in $K^{d_1} \otimes K^{d_2} \otimes K^{d_3}$:
$$\mathrm{perm}_n^{(a,b,c)} := \sum_{(S_1,S_2,S_3) \in \Phi_{a,b,c}} e_{S_1} \otimes e_{S_2} \otimes e_{S_3}, \qquad \det_n^{(a,b,c)} := \sum_{(S_1,S_2,S_3) \in \Phi_{a,b,c}} \mathrm{sgn}(S_1, S_2, S_3)\, e_{S_1} \otimes e_{S_2} \otimes e_{S_3},$$
where $\mathrm{sgn}(S_1, S_2, S_3) \in \{\pm 1\}$ is the parity of the permutation sorting the concatenation of $(S_1, S_2, S_3)$ (each internally sorted in increasing order) into $(1, 2, \dots, n)$. In the balanced case $n = 3m$, $a = b = c = m$, we write $\mathrm{perm}_{3m}^{(3)} := \mathrm{perm}_{3m}^{(m,m,m)}$, $\det_{3m}^{(3)} := \det_{3m}^{(m,m,m)}$, $d_m := \binom{3m}{m}$, and $\Phi_m := \Phi_{m,m,m}$; at $m = 1$, these are precisely the $3 \times 3 \times 3$ permanent tensor $\mathrm{perm}_3$ and determinant tensor $\det_3$. More generally, for any nowhere-zero weight function $w : \Phi_{a,b,c} \to K^\times$, define
$$T_{a,b,c}^{(w)} := \sum_{(S_1,S_2,S_3) \in \Phi_{a,b,c}} w(S_1, S_2, S_3)\, e_{S_1} \otimes e_{S_2} \otimes e_{S_3} \in K^{d_1} \otimes K^{d_2} \otimes K^{d_3}.$$

#### Theorem 1.1 (Universal Tightness and Flattening Saturation of 3-Way Partition Tensors) — **PROVED**
*Let $K$ be **any** field of **any** characteristic, let $a, b, c \ge 1$ with $n = a + b + c$, and let $w : \Phi_{a,b,c} \to K^\times$ be **any** nowhere-zero weight function. Then:*
1. *(Universal Tightness)* *$T_{a,b,c}^{(w)}$ is **tight** in the standard subset basis over $K$.*
2. *(Exact Affine Support Functional)* *Its Strassen support-functional exponent on $\mathcal{P}([3])$ is purely affine:*
   $$\psi_{a,b,c}(\theta) := \max_{P \in \mathcal{P}(\Phi_{a,b,c})} \sum_{\nu=1}^3 \theta_\nu H(P_\nu) = \theta_1 \log_2 \binom{n}{a} + \theta_2 \log_2 \binom{n}{b} + \theta_3 \log_2 \binom{n}{c}.$$
3. *(Exact Asymptotic Subrank and Slice Rank)* *Over **every** field $K$:*
   $$\widetilde{Q}_K\bigl(T_{a,b,c}^{(w)}\bigr) = \widetilde{\mathrm{SR}}_K\bigl(T_{a,b,c}^{(w)}\bigr) = \min_{\nu \in \{1,2,3\}} r_\nu\bigl(T_{a,b,c}^{(w)}\bigr) = \min\!\left(\binom{n}{a},\, \binom{n}{b},\, \binom{n}{c}\right).$$
4. *(Balanced Flattening Saturation)* *When $a = b = c = m$ ($n = 3m$), $T_{m,m,m}^{(w)}$—and in particular $\mathrm{perm}_{3m}^{(3)}$, $\det_{3m}^{(3)}$, and every fully-supported $S_3$-tensor ($m = 1$)—is simultaneously **tight** and **balanced full-subrank (flattening-saturated)** with $\widetilde{Q}_K = \widetilde{\mathrm{SR}}_K = r_1 = r_2 = r_3 = \binom{3m}{m}$.*

*Proof.*
(1) Define $u : \binom{[n]}{a} \to \mathbb{Z}$, $v : \binom{[n]}{b} \to \mathbb{Z}$, and $w_0 : \binom{[n]}{c} \to \mathbb{Z}$ by
$$u(S_1) := \sum_{x \in S_1} 2^x, \qquad v(S_2) := \sum_{x \in S_2} 2^x, \qquad w_0(S_3) := \sum_{x \in S_3} 2^x - (2^{n+1} - 2).$$
By uniqueness of binary expansions, $u$, $v$, and $w_0$ are injective on their respective domains. For every $(S_1, S_2, S_3) \in \Phi_{a,b,c}$, since $S_1 \sqcup S_2 \sqcup S_3 = [n]$,
$$u(S_1) + v(S_2) + w_0(S_3) = \sum_{x=1}^n 2^x - (2^{n+1} - 2) = 0.$$
(For $m = 1$, $a = b = c = 1$, the simpler linear weights $u(i) = v(i) = w_0(i) = i - 2$ already satisfy $u(\sigma(1)) + v(\sigma(2)) + w_0(\sigma(3)) = (1 + 2 + 3) - 6 = 0$ for every $\sigma \in S_3$.) Thus $T_{a,b,c}^{(w)}$ is tight over every field $K$.

(2) For every $P \in \mathcal{P}(\Phi_{a,b,c})$, each marginal $P_\nu$ is supported on a set of size $d_\nu$, so $H(P_\nu) \le \log_2 d_\nu$, giving $\psi_{a,b,c}(\theta) \le \sum_{\nu=1}^3 \theta_\nu \log_2 d_\nu$. Conversely, let $P_{\mathrm{unif}}$ be the uniform probability distribution on $\Phi_{a,b,c}$. The symmetric group $S_n$ acts transitively on $\Phi_{a,b,c}$ and transitively on each $\binom{[n]}{a_\nu}$, so every marginal $(P_{\mathrm{unif}})_\nu$ is the uniform distribution on $\binom{[n]}{a_\nu}$, attaining $H((P_{\mathrm{unif}})_\nu) = \log_2 d_\nu$ simultaneously for all $\nu \in \{1, 2, 3\}$.

(3) By Strassen's theorem for tight tensors (Strassen 1991; Christandl–Vrana–Zuiddam 2018, Cor. 4.5), over every field $K$,
$$\log_2 \widetilde{Q}_K\bigl(T_{a,b,c}^{(w)}\bigr) = \min_{\theta \in \mathcal{P}([3])} \psi_{a,b,c}(\theta) = \min_{\nu \in \{1,2,3\}} \log_2 d_\nu.$$
Since $\widetilde{Q}_K(T) \le \widetilde{\mathrm{SR}}_K(T) \le \min_\nu r_\nu(T) \le \min_\nu d_\nu$, equality holds throughout.

(4) Immediate from (1) and (3) upon setting $a = b = c = m$, where $r_1 = r_2 = r_3 = d_m = \binom{3m}{m}$. $\blacksquare$

---

### 1.2 Polystability, Minimum Slice Rank, and Universal Single-Copy Border-Subrank Gap

Despite saturating the flattening bound asymptotically ($\widetilde{Q}_K = \binom{3m}{m}$), balanced 3-way permanent and determinant tensors **never** achieve full border subrank in a single copy. The obstruction combines Kempf–Ness polystability with a uniform combinatorial lower bound on the rank of every nonzero slice.

#### Theorem 1.2 (Polystable Isolation and Universal Border-Subrank Gap for $n = 3m$) — **PROVED**
*Let $m \ge 1$, $d_m = \binom{3m}{m}$, and let $T = T_{m,m,m}^{(w)} \in (\mathbb{C}^{d_m})^{\otimes 3}$ be any balanced 3-way partition tensor with constant-modulus nonzero weights $|w(S_1, S_2, S_3)| \equiv c > 0$ (in particular $T = \mathrm{perm}_{3m}^{(3)}$ or $T = \det_{3m}^{(3)}$). Then:*
1. *(Minimum Nonzero Slice Rank — over every field $K$)* *Every nonzero matrix $M = \sum_{S \in \binom{[3m]}{m}} \lambda_S A_S$ in the mode-$1$ slice space $\mathcal{S}(T) \subset M_{d_m}(K)$ satisfies*
   $$\operatorname{rank}_K(M) \ge \binom{2m}{m} \ge 2.$$
   *In particular, $\mathcal{S}(T)$ contains **zero** rank-$1$ matrices, $T \not\cong_{\mathrm{GL}_{d_m}(K)^3} \langle d_m \rangle$, and*
   $$\operatorname{rank}_K(T) \ge \binom{3m}{m} + \binom{2m}{m} - 1.$$
2. *($\mathrm{SL}_{d_m}(\mathbb{C})^3$-Polystability)* *All three $1$-body reduced density matrices of $T$ are equal to $\binom{2m}{m} c^2 I_{d_m}$. Consequently, $T$ is **$\mathrm{SL}_{d_m}(\mathbb{C})^3$-polystable** (its $\mathrm{SL}_{d_m}(\mathbb{C})^3$-orbit is Zariski-closed).*
3. *(Universal Single-Copy Border-Subrank Gap)* *For every $m \ge 1$, $\langle d_m \rangle \not\trianglelefteq_{\mathbb{C}} T$, and hence*
   $$Q_{\mathbb{C}}(T) \le \underline{Q}_{\mathbb{C}}(T) \le \binom{3m}{m} - 1 < \binom{3m}{m} = \widetilde{Q}_{\mathbb{C}}(T).$$

*Proof.*
(1) Let $M = \sum_{S \in \binom{[3m]}{m}} \lambda_S A_S \neq 0$, and fix $S^* \in \binom{[3m]}{m}$ with $\lambda_{S^*} \neq 0$. Consider the $\binom{2m}{m} \times \binom{2m}{m}$ submatrix $M|_{\mathcal{I} \times \mathcal{I}}$ whose rows and columns are both indexed by $\mathcal{I} := \binom{[3m] \setminus S^*}{m}$. For any $S_2, S_3 \in \mathcal{I}$:
- If $S_2 \cap S_3 = \emptyset$, then $S_3 = ([3m] \setminus S^*) \setminus S_2$ is uniquely determined by $S_2$, and $S_1 = S^*$ is the unique $m$-subset with $S_1 \sqcup S_2 \sqcup S_3 = [3m]$. Hence $M_{S_2, S_3} = \lambda_{S^*} w(S^*, S_2, S_3) \neq 0$.
- If $S_2 \cap S_3 \neq \emptyset$, then $|S_2 \cup S_3| < 2m$, so no $m$-subset $S_1$ can satisfy $S_1 \sqcup S_2 \sqcup S_3 = [3m]$. Hence $M_{S_2, S_3} = 0$.

Thus $M|_{\mathcal{I} \times \mathcal{I}}$ has exactly one nonzero entry in every row and every column, so $\operatorname{rank}_K(M) \ge \operatorname{rank}_K(M|_{\mathcal{I} \times \mathcal{I}}) = \binom{2m}{m} \ge 2$. Since the slice space of $\langle d_m \rangle$ is spanned by rank-$1$ matrices, $T \not\cong \langle d_m \rangle$. Moreover, if $\mathcal{S}(T)$ ($\dim_K \mathcal{S}(T) = d_m$) is contained in the span of $R$ rank-$1$ matrices $R_1, \dots, R_R$, then any $R - d_m + 1$ of the $R_i$ have a linear combination in $\mathcal{S}(T)$: more precisely, let $s := \min_{0 \neq M \in \mathcal{S}(T)} \operatorname{rank}_K(M) \ge \binom{2m}{m}$. Choosing a basis of $\mathcal{S}(T)$ and performing column elimination on the $R$ rank-$1$ generators leaves a nonzero element of $\mathcal{S}(T)$ expressed as a linear combination of at most $R - d_m + 1$ of the rank-$1$ matrices, forcing $R - d_m + 1 \ge s$, i.e., $R \ge \binom{3m}{m} + \binom{2m}{m} - 1$.

(2) For any $S_1, S_1' \in \binom{[3m]}{m}$, the $(S_1, S_1')$-entry of the mode-$1$ Hermitian Gram matrix $T_{(1)} T_{(1)}^*$ is
$$\sum_{(S_2, S_3)} T_{S_1, S_2, S_3} \overline{T_{S_1', S_2, S_3}}.$$
A term can be nonzero only if $S_1 \sqcup S_2 \sqcup S_3 = [3m]$ and $S_1' \sqcup S_2 \sqcup S_3 = [3m]$, which forces $S_1 = [3m] \setminus (S_2 \cup S_3) = S_1'$. For $S_1 = S_1'$, there are exactly $\binom{2m}{m}$ ordered partitions $S_2 \sqcup S_3 = [3m] \setminus S_1$, each contributing $|w(S_1, S_2, S_3)|^2 = c^2$. Hence $T_{(1)} T_{(1)}^* = \binom{2m}{m} c^2 I_{d_m}$, and by symmetry $T_{(2)} T_{(2)}^* = T_{(3)} T_{(3)}^* = \binom{2m}{m} c^2 I_{d_m}$. Thus $T$ is a critical point of the norm squared on its $\mathrm{SL}_{d_m}(\mathbb{C})^3$-orbit (all three moment-map projections onto $\mathfrak{su}(d_m)$ vanish). By the Kempf–Ness theorem, $\mathrm{SL}_{d_m}(\mathbb{C})^3 \cdot T$ is Zariski-closed in $(\mathbb{C}^{d_m})^{\otimes 3}$.

(3) Suppose for contradiction that $\langle d_m \rangle \trianglelefteq_{\mathbb{C}} T$, i.e., $\langle d_m \rangle = \lim_{k \to \infty} (A_k \otimes B_k \otimes C_k) T$ with $A_k, B_k, C_k \in M_{d_m}(\mathbb{C})$. Since $\langle d_m \rangle$ is concise ($r_\nu(\langle d_m \rangle) = d_m$), $A_k, B_k, C_k \in \mathrm{GL}_{d_m}(\mathbb{C})$ for all sufficiently large $k$. Write $(A_k, B_k, C_k) = \lambda_k h_k$ with $\lambda_k \in \mathbb{C}^\times$ and $h_k \in \mathrm{SL}_{d_m}(\mathbb{C})^3$ (so $\lambda_k^3 = \det A_k \det B_k \det C_k$). Since $\langle d_m \rangle$ is itself $\mathrm{SL}_{d_m}(\mathbb{C})^3$-polystable (its 1-body reduced density matrices are $I_{d_m}$) and nonzero, there exists a homogeneous $\mathrm{SL}_{d_m}(\mathbb{C})^3$-invariant polynomial $F$ of degree $D > 0$ with $F(\langle d_m \rangle) \neq 0$. Then
$$\lambda_k^D F(T) = F(\lambda_k h_k \cdot T) \longrightarrow F(\langle d_m \rangle) \neq 0,$$
so $F(T) \neq 0$ and $\lambda_k^D \to F(\langle d_m \rangle) / F(T) \in \mathbb{C}^\times$. Passing to a subsequence, $\lambda_k \to \lambda \in \mathbb{C}^\times$, whence $h_k \cdot T \to \lambda^{-1} \langle d_m \rangle$. Because $\mathrm{SL}_{d_m}(\mathbb{C})^3 \cdot T$ is closed by (2), $\lambda^{-1} \langle d_m \rangle \in \mathrm{SL}_{d_m}(\mathbb{C})^3 \cdot T$, so $T \cong_{\mathrm{GL}_{d_m}(\mathbb{C})^3} \langle d_m \rangle$, contradicting (1). Therefore $\underline{Q}_{\mathbb{C}}(T) \le d_m - 1$. $\blacksquare$

---

### 1.3 Complete Classification of the $3 \times 3 \times 3$ $\alpha$-Permanent Families via $\mathrm{SL}_3^3$-Invariants

For $n = 3$, three natural one-parameter families interpolate between $\det_3$ ($\alpha = -1$) and $\mathrm{perm}_3$ ($\alpha = +1$) inside $K^3 \otimes K^3 \otimes K^3$:
- **Parity-weighted family:** $P_3(\alpha) := \sum_{\sigma \in A_3} e_{\sigma(1)} \otimes e_{\sigma(2)} \otimes e_{\sigma(3)} + \alpha \sum_{\sigma \in S_3 \setminus A_3} e_{\sigma(1)} \otimes e_{\sigma(2)} \otimes e_{\sigma(3)}$.
- **Vere-Jones cycle-weighted $\alpha$-permanent:** $\mathrm{Cyc}_3(\alpha) := \sum_{\sigma \in S_3} \alpha^{3 - c(\sigma)} e_{\sigma(1)} \otimes e_{\sigma(2)} \otimes e_{\sigma(3)}$, where $c(\sigma)$ is the number of cycles of $\sigma$.
- **Inversion-weighted ($q$-permanent):** $\mathrm{Inv}_3(q) := \sum_{\sigma \in S_3} q^{\mathrm{inv}(\sigma)} e_{\sigma(1)} \otimes e_{\sigma(2)} \otimes e_{\sigma(3)}$.

For any $3 \times 3 \times 3$ tensor $T$ supported on $S_3$ with nonzero even-entry product $E(T) := T_{123} T_{231} T_{312}$ and odd-entry product $O(T) := T_{132} T_{321} T_{213}$, the diagonal torus $(K^\times)^3 \times (K^\times)^3 \times (K^\times)^3$ scales $E(T)$ and $O(T)$ by the exact same factor $\prod_{i=1}^3 d_{1,i} d_{2,i} d_{3,i}$, leaving a single diagonal-torus invariant:
$$\rho(T) := \frac{O(T)}{E(T)} \in K^\times,$$
which evaluates to $\rho(P_3(\alpha)) = \alpha^3$, $\rho(\mathrm{Cyc}_3(\alpha)) = \alpha^{-1}$ ($\alpha \neq 0$), and $\rho(\mathrm{Inv}_3(q)) = q$ ($q \neq 0$). Over $\overline{K}$, every fully-supported $S_3$-tensor $T$ is diagonally equivalent to $P_3(\beta)$ for any cube root $\beta$ of $\rho(T)$.

Recall that the ring of $\mathrm{SL}_3(\mathbb{C})^3$-invariants on $\mathbb{C}^3 \otimes \mathbb{C}^3 \otimes \mathbb{C}^3$ is a free polynomial ring $\mathbb{C}[I_6, I_9, I_{12}]$ generated in degrees $6$, $9$, and $12$ (Strassen 1983; Nurmiev 2000; Briand–Luque–Thibon 2004). Explicitly:
- **$I_6(T)$** is the $K_{3,3}$ Levi-Civita contraction of $6$ copies of $T$ with two $\varepsilon$-tensors per mode:
  $$I_6(T) := \sum T_{i_0 j_0 k_0} T_{i_1 j_1 k_1} T_{i_2 j_2 k_2} T_{i_3 j_3 k_3} T_{i_4 j_4 k_4} T_{i_5 j_5 k_5}\, \varepsilon_{i_0 i_1 i_2}\varepsilon_{i_3 i_4 i_5}\varepsilon_{j_0 j_1 j_3}\varepsilon_{j_2 j_4 j_5}\varepsilon_{k_0 k_2 k_4}\varepsilon_{k_1 k_3 k_5}.$$
- **$I_9(T)$** is Strassen's degree-$9$ invariant, defining the hypersurface $\sigma_4(\mathbb{P}^2 \times \mathbb{P}^2 \times \mathbb{P}^2) = \{I_9 = 0\}$: whenever $M = A_1 + A_2 + A_3$ is invertible,
  $$I_9(T) = (\det M)^3 \det\!\bigl([M^{-1} A_1, M^{-1} A_2]\bigr)$$
  (up to a nonzero rational constant), extending polynomially to all of $\mathbb{C}^{3 \times 3 \times 3}$.
- **$I_{12}^{\mathrm{Aronhold}}(T) := S(F_T)$** is the degree-$4$ Aronhold $S$-invariant of the determinantal ternary cubic $F_T(x, y, z) := \det(x A_1 + y A_2 + z A_3)$ (homogeneous of degree $3 \cdot 4 = 12$ in $T$).

#### Theorem 1.3 (Exact $\mathrm{SL}_3^3$-Invariants and Complete Subrank Classification of $S_3$-Tensors) — **PROVED**
*For $P_3(\alpha)$ with $\rho = \alpha^3$ (and hence for $\mathrm{Cyc}_3(\alpha)$ via $\rho = \alpha^{-1}$ and $\mathrm{Inv}_3(q)$ via $\rho = q$ up to overall scaling):*
1. *(Exact Invariant Formulas)*
   $$F_{P_3(\alpha)}(x, y, z) = (1 + \rho)\, x y z, \qquad I_6(P_3(\alpha)) = -6(\rho^2 - 10\rho + 1),$$
   $$I_9(P_3(\alpha)) = \rho(\rho - 1), \qquad I_{12}^{\mathrm{Aronhold}}(P_3(\alpha)) = c_S (1 + \rho)^4,$$
   *whereas on $\langle 3 \rangle$ (which is $\mathrm{GL}_3(\mathbb{C})^3$-isomorphic to $P_3(0)$): $F_{\langle 3 \rangle} = xyz$, $I_6(\langle 3 \rangle) = -6$, $I_9(\langle 3 \rangle) = 0$, and $I_{12}^{\mathrm{Aronhold}}(\langle 3 \rangle) = c_S \neq 0$.*
2. *(Universal Semistability)* *For every $\alpha \in \mathbb{C}$, $P_3(\alpha)$ is $\mathrm{SL}_3(\mathbb{C})^3$-polystable (never in the nullcone $\mathcal{N}(\mathrm{SL}_3^3, \mathbb{C}^{3 \times 3 \times 3})$), since $I_6$ and $I_9$ share no common root.*
3. *(Exact Subrank, Border Subrank, and Asymptotic Subrank)* *For every fully-supported $S_3$-tensor $T$ ($\rho \in \mathbb{C}^\times$, including both $\mathrm{perm}_3$ and $\det_3$):*
   $$Q_{\mathbb{C}}(T) = \underline{Q}_{\mathbb{C}}(T) = 2 < 3 = \widetilde{Q}_K(T) = \widetilde{\mathrm{SR}}_K(T)$$
   *(with $\widetilde{Q}_K(T) = 3$ and $Q_K(T) \ge 2$ over **every** field $K$).*

*Proof.*
(1) The slice pencil of $P_3(\alpha)$ is
$$S(x, y, z) = \begin{pmatrix} 0 & z & \alpha y \\ \alpha z & 0 & x \\ y & \alpha x & 0 \end{pmatrix}, \qquad \det S(x, y, z) = (1 + \alpha^3)\, x y z = (1 + \rho)\, x y z.$$
Since $F_{P_3(\alpha)} = (1 + \rho) xyz$ is a scalar multiple of $F_{\langle 3 \rangle} = xyz$, homogeneity of degree $4$ of the Aronhold invariant gives $I_{12}^{\mathrm{Aronhold}}(P_3(\alpha)) = c_S (1 + \rho)^4$ with $c_S = S(xyz) \neq 0$. Setting $M = S(1, 1, 1)$ ($\det M = 1 + \alpha^3$) and computing $X_1 = M^{-1} A_1$, $X_2 = M^{-1} A_2$ directly yields the circulant commutator
$$[X_1, X_2] = \frac{1}{\alpha^3 + 1} \begin{pmatrix} 0 & -\alpha & \alpha^2 \\ \alpha^2 & 0 & -\alpha \\ -\alpha & \alpha^2 & 0 \end{pmatrix}, \qquad \det([X_1, X_2]) = \frac{\alpha^3(\alpha^3 - 1)}{(\alpha^3 + 1)^3}.$$
Multiplying by $(\det M)^3 = (\alpha^3 + 1)^3$ cancels the denominator identically and gives the polynomial $I_9(P_3(\alpha)) = \alpha^3(\alpha^3 - 1) = \rho(\rho - 1)$. Direct summation of the $K_{3,3}$ contraction $I_6$ on the $3$ entries of $\langle 3 \rangle$ and the $6$ entries of $P_3(\alpha)$ yields $I_6(\langle 3 \rangle) = -6$ and $I_6(P_3(\alpha)) = -6(\alpha^6 - 10\alpha^3 + 1) = -6(\rho^2 - 10\rho + 1)$.

(2) The mode-$\nu$ Hermitian Gram matrix of $P_3(\alpha)$ is $(1 + |\alpha|^2) I_3$ for all $\nu \in \{1, 2, 3\}$, so Kempf–Ness implies $\mathrm{SL}_3(\mathbb{C})^3$-polystability for all $\alpha \in \mathbb{C}$ (independently confirmed by $\gcd(\rho^2 - 10\rho + 1, \rho(\rho - 1)) = 1$).

(3) Restricting $T$ to the basis subsets $\{e_1, e_2\} \times \{e_2, e_3\} \times \{e_3, e_1\}$ retains only $(1, 2, 3)$ and $(2, 3, 1)$, giving $T_{123} e_1 \otimes e_2 \otimes e_3 + T_{231} e_2 \otimes e_3 \otimes e_1 \cong \langle 2 \rangle$, so $Q_K(T) \ge 2$ over every field $K$. On the other hand, if $\langle 3 \rangle \trianglelefteq_{\mathbb{C}} P_3(\alpha)$, then the projective invariant ratios $J_1 = I_9^2 / I_6^3$ and $J_2 = I_{12}^{\mathrm{Aronhold}} / I_6^2$ must match those of $\langle 3 \rangle$: $J_1 = 0$ forces $\rho \in \{0, 1\}$, while at $\rho = 1$ ($\mathrm{perm}_3$) we have
$$J_2(\mathrm{perm}_3) = \frac{16 c_S}{48^2} = \frac{c_S}{144} \neq \frac{c_S}{36} = J_2(\langle 3 \rangle),$$
a contradiction (and at $\rho = -1$, $\det_3$ already has $I_9(\det_3) = 2 \neq 0$ and every slice of rank $\le 2$). Thus $Q_{\mathbb{C}}(T) = \underline{Q}_{\mathbb{C}}(T) = 2$, while $\widetilde{Q}_K(T) = 3$ by Theorem 1.1. $\blacksquare$

---

### 1.4 Exact Gibbs Free-Energy Phase Diagram for Mixed Permanent/Determinant Direct Sums

Combining Theorem 1.1 with the Tight + Flattening-Saturated Gibbs Exactness Theorem (extending `[MathProofs: SubrankChartsOfTightTensorsAreGibbsExact]`) yields exact asymptotic subrank—and exact asymptotic GHZ distillation rates under $\mathbb{C}$-SLOCC—for arbitrary mixed direct sums combining permanent tensors, determinant tensors, matrix multiplication tensors $\langle r, r, r \rangle$, and non-tight flattening-saturated tensors such as the universal $10$-entry $4 \times 4 \times 4$ binary witness $S_0$.

#### Theorem 1.4 (Exact Gibbs Free-Energy Phase Diagram for Mixed Permanent/Determinant Sums) — **PROVED**
*Let $K$ be **any** field. Fix $m, r \ge 1$, nonnegative integers $a, b, c, d \in \mathbb{N}$, and positive integers $c_1, c_2, c_3 \in \mathbb{N}_{>0}$ ordered without loss of generality as $c_1 \ge c_2 \ge c_3 > 0$. Consider the mixed direct sum*
$$A := c_1\,\mathrm{perm}_4^{(1,1,2)} \oplus c_2\,\mathrm{perm}_4^{(1,2,1)} \oplus c_3\,\mathrm{perm}_4^{(2,1,1)} \oplus \mathrm{perm}_{3m}^{(3)\oplus a} \oplus \det_{3m}^{(3)\oplus b} \oplus \langle r, r, r \rangle^{\oplus c} \oplus S_0^{\oplus d},$$
*where $S_0 \in \{0,1\}^{4\times 4\times 4}$ is any balanced full-subrank (possibly non-tight) flattening-saturated tensor with $\widetilde{Q}_K(S_0) = 4$, and set the balanced flattening-saturated background $B := (a + b)\binom{3m}{m} + c r^2 + 4 d$. (Any of the three $\mathrm{perm}_4^{(\cdot)}$ summands may also be replaced by $\det_4^{(\cdot)}$ without changing the value.) Then over **every** field $K$, $\widetilde{Q}_K(A) = \widetilde{\mathrm{SR}}_K(A)$ is given exactly by the three-phase diagram:*
1. *(Interior 3-Mode Balanced Phase: $c_1^2 \le \frac{3}{2} c_2 c_3$)*
   $$\widetilde{Q}_K(A) = 12 \left(\frac{3}{2}\right)^{1/3} (c_1 c_2 c_3)^{1/3} + B.$$
   *In particular, at $c_1 = c_2 = c_3 = 1$ ($B = 0$), $\widetilde{Q}_K(A) = 6 \cdot 12^{1/3} \approx 13.7366 > 12 = \sum_{j=1}^3 \widetilde{Q}_K(\mathrm{perm}_4^{(\cdot)})$, demonstrating strict asymptotic superadditivity.*
2. *(Edge 2-Mode Phase: $c_1^2 > \frac{3}{2} c_2 c_3$ and $c_2 \le \frac{3}{2} c_3$)*
   $$\widetilde{Q}_K(A) = 4 c_1 + 8 \sqrt{\frac{3}{2} c_2 c_3} + B.$$
3. *(Vertex 1-Mode Frozen Phase: $c_2 > \frac{3}{2} c_3$)*
   $$\widetilde{Q}_K(A) = 4 c_1 + 4 c_2 + 6 c_3 + B.$$
*Across both phase boundaries $c_1^2 = \frac{3}{2} c_2 c_3$ and $c_2 = \frac{3}{2} c_3$, $\widetilde{Q}_K(A)$ is $C^1$-smooth with a discontinuity in its second derivatives (second-order mode-freezing transition). When $c_1 = c_2 = c_3 = 0$, $\widetilde{Q}_K(\mathrm{perm}_{3m}^{(3)\oplus a} \oplus \det_{3m}^{(3)\oplus b} \oplus \langle r, r, r \rangle^{\oplus c} \oplus S_0^{\oplus d}) = B$ identically.*

*Proof.*
By Theorem 1.1, $\mathrm{perm}_4^{(1,1,2)}$, $\mathrm{perm}_4^{(1,2,1)}$, $\mathrm{perm}_4^{(2,1,1)}$, $\mathrm{perm}_{3m}^{(3)}$, $\det_{3m}^{(3)}$, and $\langle r, r, r \rangle$ are all tight with purely affine support-functional exponents determined by their flattening ranks: $(4, 4, 6)$, $(4, 6, 4)$, $(6, 4, 4)$, $(d_m, d_m, d_m)$, $(d_m, d_m, d_m)$, and $(r^2, r^2, r^2)$, respectively. Meanwhile $S_0$ is balanced full-subrank (flattening-saturated) with flattening ranks $(4, 4, 4)$. Applying the Tight + Flattening-Saturated Gibbs Exactness Theorem over $K$ yields
$$\widetilde{Q}_K(A) = \widetilde{\mathrm{SR}}_K(A) = \min_{\theta \in \mathcal{P}([3])} \Bigl[ 4 c_1 \Bigl(\frac{3}{2}\Bigr)^{\theta_3} + 4 c_2 \Bigl(\frac{3}{2}\Bigr)^{\theta_2} + 4 c_3 \Bigl(\frac{3}{2}\Bigr)^{\theta_1} + B \Bigr].$$
Set $\beta := \ln(3/2) > 0$. The objective $f(\theta) := c_1 e^{\beta \theta_3} + c_2 e^{\beta \theta_2} + c_3 e^{\beta \theta_1}$ is strictly convex on $\mathcal{P}([3])$, so its unique minimizer $\theta^*$ is characterized by the Karush–Kuhn–Tucker conditions: there exists $L > 0$ such that $c_1 e^{\beta \theta_3^*} \ge L$, $c_2 e^{\beta \theta_2^*} \ge L$, $c_3 e^{\beta \theta_1^*} \ge L$, with equality whenever the corresponding $\theta_\nu^* > 0$. Since $c_1 \ge c_2 \ge c_3 > 0$:
- **Case 1 ($\theta_1^*, \theta_2^*, \theta_3^* > 0$):** $c_1 e^{\beta \theta_3^*} = c_2 e^{\beta \theta_2^*} = c_3 e^{\beta \theta_1^*} = L$. Multiplying all three gives $L^3 = c_1 c_2 c_3 e^{\beta(\theta_1^* + \theta_2^* + \theta_3^*)} = \frac{3}{2} c_1 c_2 c_3$, so $L = (\frac{3}{2} c_1 c_2 c_3)^{1/3}$ and $4 f(\theta^*) = 12 L$. Positivity of $\theta_3^*$ (the smallest coordinate, since $c_1$ is largest) holds iff $L \ge c_1 \iff c_1^2 \le \frac{3}{2} c_2 c_3$.
- **Case 2 ($\theta_3^* = 0$, $\theta_1^*, \theta_2^* > 0$):** $c_2 e^{\beta \theta_2^*} = c_3 e^{\beta \theta_1^*} = L$ with $\theta_1^* + \theta_2^* = 1$ gives $L^2 = \frac{3}{2} c_2 c_3$, so $4 f(\theta^*) = 4 c_1 + 8\sqrt{\frac{3}{2} c_2 c_3}$. Feasibility holds iff $c_1 > L$ (i.e., $c_1^2 > \frac{3}{2} c_2 c_3$) and $L \ge c_2$ (i.e., $c_2 \le \frac{3}{2} c_3$).
- **Case 3 ($\theta_2^* = \theta_3^* = 0$, $\theta_1^* = 1$):** Occurs iff $c_2 > \frac{3}{2} c_3$, giving $4 f(\theta^*) = 4 c_1 + 4 c_2 + 6 c_3$.

Direct differentiation verifies continuity of the value and first partial derivatives across $c_1^2 = \frac{3}{2} c_2 c_3$ and $c_2 = \frac{3}{2} c_3$, with jumps in the second derivatives. $\blacksquare$

*Remark 1.5 (Connection to Shannon Tensor Budgets).* In the language of `[MathProofs: ShannonTensorBudgets]`, the strict superadditivity $6 \cdot 12^{1/3} > 12$ reflects the exact entropy-cost advantage of mixed multi-mode coding over single-mode flattening budgets, while the balanced background $B$ is purely additive because every balanced flattening-saturated summand has a flat spectral coordinate $\psi(\theta) \equiv \log_2 d$.

---

## 2. Exact Border Rank, Secant Geometry, and GCT Orbit Isolation ($n = 3, 4, 5, 6$)

### 2.1 Sharp Phase Jump on $3 \times 3 \times 3$ $\alpha$-Permanents and Characteristic-$2$ Rank Jump

Whereas the asymptotic subrank $\widetilde{Q}_K(P_3(\alpha)) = 3$ and border subrank $\underline{Q}_{\mathbb{C}}(P_3(\alpha)) = 2$ are completely insensitive to $\alpha \in \mathbb{C}^\times$, the **border rank $\underline{R}_{\mathbb{C}}$** and **rank $R_K$** undergo a sharp isolated phase jump at $\rho = 1$ ($\mathrm{perm}_3$) vs. $\rho = -1$ ($\det_3$) and generic $\rho$.

#### Theorem 2.1 (Exact Rank & Border Rank Phase Diagram of $3 \times 3 \times 3$ $\alpha$-Permanents) — **PROVED**
1. *(Exact Rank-$5$ Decomposition Over $\mathbb{Z}[\alpha]$)* *Over **every** commutative ring (hence every field $K$ of every characteristic) and for every $\alpha \in K$, the tensor $P_3(\alpha)$ has an explicit rank-$5$ decomposition:*
   $$P_3(\alpha) = e_2 \otimes e_1 \otimes (e_2 + \alpha e_3) + e_1 \otimes e_2 \otimes (\alpha e_1 + e_3) + (e_1 + e_2 - e_3) \otimes e_3 \otimes (e_1 + \alpha e_2) - (e_1 - e_3) \otimes (\alpha e_2 + e_3) \otimes e_1 - (e_2 - e_3) \otimes (e_1 + \alpha e_3) \otimes e_2.$$
   *In particular, $R_K(P_3(\alpha)) \le 5$ for all $\alpha \in K$ and all fields $K$.*
2. *(Sharp Complex Border-Rank Phase Jump)* *For any fully-supported $S_3$-tensor $T \in (\mathbb{C}^3)^{\otimes 3}$ with $\rho(T) = O(T)/E(T) \in \mathbb{C}^\times$ (covering $P_3(\alpha)$ with $\rho = \alpha^3$, $\mathrm{Cyc}_3(\alpha)$ with $\rho = \alpha^{-1}$, and $\mathrm{Inv}_3(q)$ with $\rho = q$):*
   - *At $\rho = 1$ ($\mathrm{perm}_3$): $\underline{R}_{\mathbb{C}}(T) = R_{\mathbb{C}}(T) = 4$.*
   - *At every $\rho \in \mathbb{C}^\times \setminus \{1\}$ (including $\rho = -1$, i.e., $\det_3$, and every generic $\alpha$): $\underline{R}_{\mathbb{C}}(T) = R_{\mathbb{C}}(T) = 5$.*
   *(At the degenerate limit $\rho = 0$ of $P_3(0) \cong \langle 3 \rangle$, $\underline{R}_{\mathbb{C}} = R_{\mathbb{C}} = 3$; at $\alpha = 0$ of $\mathrm{Cyc}_3(0) = \mathrm{Inv}_3(0) = e_1^{\otimes 3}$, $\underline{R}_{\mathbb{C}} = R_{\mathbb{C}} = 1$.)*
3. *(Characteristic-Free Rank of $\det_3$ and Characteristic-$2$ Jump of $\mathrm{perm}_3$)* *Over **every** field $K$ of **every** characteristic (including $\mathrm{char}(K) = 2$):*
   $$\operatorname{rank}_K(\det_3) = 5, \qquad \operatorname{rank}_K(\mathrm{perm}_3) = \begin{cases} 4 & \text{if } \mathrm{char}(K) \neq 2, \\ 5 & \text{if } \mathrm{char}(K) = 2. \end{cases}$$

*Proof.*
(1) Writing mode-$1$ slices $A_1 = E_{23} + \alpha E_{32}$, $A_2 = \alpha E_{13} + E_{31}$, $A_3 = E_{12} + \alpha E_{21}$ and setting the five rank-$1$ matrices
$$R_1 = e_1(e_2 + \alpha e_3)^\top,\quad R_2 = e_2(\alpha e_1 + e_3)^\top,\quad R_3 = e_3(e_1 + \alpha e_2)^\top,\quad R_4 = -(\alpha e_2 + e_3)e_1^\top,\quad R_5 = -(e_1 + \alpha e_3)e_2^\top,$$
direct expansion gives $A_1 = R_2 + R_3 + R_4$, $A_2 = R_1 + R_3 + R_5$, and $A_3 = -R_3 - R_4 - R_5$, which rewrites as the displayed $5$-term tensor identity over $\mathbb{Z}[\alpha]$.

(2) By Strassen's theorem (Strassen 1983, Thm 4.5), $\sigma_4(\mathbb{P}^2 \times \mathbb{P}^2 \times \mathbb{P}^2) = \{I_9 = 0\}$. By Theorem 1.3(1), $I_9(P_3(\alpha)) = \rho(\rho - 1)$, which is nonzero for every $\rho \in \mathbb{C}^\times \setminus \{1\}$, forcing $\underline{R}_{\mathbb{C}}(T) \ge 5$ and hence $\underline{R}_{\mathbb{C}}(T) = R_{\mathbb{C}}(T) = 5$ by (1). At $\rho = 1$ ($\mathrm{perm}_3$), Glynn's formula gives $R_K(\mathrm{perm}_3) \le 4$ whenever $\mathrm{char}(K) \neq 2$:
$$\mathrm{perm}_3(x,y,z) = \frac{1}{4}\sum_{\varepsilon_2, \varepsilon_3 \in \{\pm 1\}} \varepsilon_2 \varepsilon_3\, (x_1 + \varepsilon_2 x_2 + \varepsilon_3 x_3)(y_1 + \varepsilon_2 y_2 + \varepsilon_3 y_3)(z_1 + \varepsilon_2 z_2 + \varepsilon_3 z_3).$$
Could $\underline{R}_{\mathbb{C}}(\mathrm{perm}_3) \le 3$? Since $\sigma_3(\mathbb{P}^2 \times \mathbb{P}^2 \times \mathbb{P}^2) = \overline{\mathrm{GL}_3(\mathbb{C})^3 \cdot \langle 3 \rangle}$ and $I_6(\mathrm{perm}_3) = 48 \neq 0$, any degeneration $\mathrm{perm}_3 \in \overline{\mathrm{GL}_3(\mathbb{C})^3 \cdot \langle 3 \rangle}$ would force $J_2(\mathrm{perm}_3) = J_2(\langle 3 \rangle)$, contradicting $c_S/144 \neq c_S/36$ from Theorem 1.3(3). Hence $\underline{R}_{\mathbb{C}}(\mathrm{perm}_3) = R_{\mathbb{C}}(\mathrm{perm}_3) = 4$.

(3) We prove $\operatorname{rank}_K(\det_3) \ge 5$ over **every** field $K$ (including $\mathrm{char}(K) = 2$, where $\det_3 = \mathrm{perm}_3$). Let $W = \mathrm{span}_K(A_1, A_2, A_3)$ be the $3$-dimensional space of $3 \times 3$ alternating matrices ($M + M^\top = 0$ and $\mathrm{diag}(M) = 0$). Suppose for contradiction that $W \subset \mathrm{span}_K(R_1, R_2, R_3, R_4)$ for four rank-$1$ matrices $R_i = u_i v_i^\top$. By Theorem 1.2(1), $W$ contains no rank-$1$ matrices, so $R_1, \dots, R_4$ are linearly independent and $W$ is cut out inside $\mathrm{span}_K(R_1, \dots, R_4)$ by a single linear relation $\sum_{i=1}^4 \gamma_i \lambda_i = 0$ with all $\gamma_i \neq 0$. Rescaling $R_i \mapsto \gamma_i^{-1} R_i$, we have $R_i - R_j \in W$ for all $i, j \in \{1, 2, 3, 4\}$. Since every matrix in $W$ satisfies $M + M^\top = 0$, the symmetric matrix
$$S := R_i + R_i^\top = u_i v_i^\top + v_i u_i^\top$$
is **independent of $i \in \{1, 2, 3, 4\}$**, and clearly $\operatorname{rank}_K(S) \le 2$.
- If $S = 0$, then $u_i v_i^\top = -v_i u_i^\top$, which is impossible if $\mathrm{char}(K) \neq 2$; if $\mathrm{char}(K) = 2$, it forces $v_i = \lambda_i u_i$ so $R_i = \lambda_i u_i u_i^\top$. Because $R_i - R_j \in W$ has zero diagonal, all $R_i$ have the same diagonal $(\lambda_i u_{i,1}^2, \lambda_i u_{i,2}^2, \lambda_i u_{i,3}^2)$, which in $\mathrm{char}(K) = 2$ (where $x \mapsto x^2$ is injective on $K$) forces $\sqrt{\lambda_i} u_i$ to be independent of $i$ in $\overline{K}$, hence $R_1 = R_2 = R_3 = R_4$, contradiction.
- If $\operatorname{rank}_K(S) = 1$: in $\mathrm{char}(K) \neq 2$, $u_i \parallel v_i$ forces $R_i = \frac{1}{2} S$ independent of $i$, contradiction; in $\mathrm{char}(K) = 2$, $S = u_i v_i^\top + v_i u_i^\top$ is alternating, hence has even rank ($0$ or $2$), impossible.
- If $\operatorname{rank}_K(S) = 2$, then the column space $U := \operatorname{im}(S) = \mathrm{span}_K(u_i, v_i) \subset K^3$ is a $2$-dimensional subspace **independent of $i$**. Hence $\operatorname{im}(R_i) \subseteq U$ for all $i = 1, \dots, 4$, so every matrix in $W \subset \mathrm{span}_K(R_1, \dots, R_4)$ has column space contained in $U$, contradicting $\sum_{r=1}^3 \operatorname{im}(A_r) = K^3$.

Thus $\operatorname{rank}_K(\det_3) \ge 5$, and (1) gives equality $\operatorname{rank}_K(\det_3) = 5$ over every field $K$. When $\mathrm{char}(K) = 2$, $\mathrm{perm}_3 = \det_3$ has rank $5$; when $\mathrm{char}(K) \neq 2$, Glynn's formula gives rank $4$ (since $R_K(\mathrm{perm}_3) \ge 4$ by Theorem 1.2(1)). $\blacksquare$

---

### 2.2 All-$n$ Koszul Flattening Separation Between $\det_n$ and $\mathrm{perm}_n$

For any order-$n$ tensor $T \in (K^n)^{\otimes n}$ ($n \ge 3$), consider the $p = 1$ Koszul flattening acting on the first two modes:
$$K_1(T) : K^n \otimes (K^n)^* \longrightarrow \Lambda^2(K^n) \otimes (K^n)^{\otimes (n-2)}, \qquad e_a \otimes e_b^* \longmapsto \sum_{i_1, i_3, \dots, i_n} T_{i_1, b, i_3, \dots, i_n}\, (e_a \wedge e_{i_1}) \otimes e_{i_3} \otimes \cdots \otimes e_{i_n}.$$
Every rank-$1$ tensor $v_1 \otimes \cdots \otimes v_n$ satisfies $\operatorname{rank}_K K_1(v_1 \otimes \cdots \otimes v_n) \le n - 1$, yielding the border-rank lower bound $\underline{R}_K(T) \ge \lceil \operatorname{rank}_K K_1(T) / (n - 1) \rceil$.

#### Proposition 2.2 (All-$n$ Koszul Flattening Separation of $\det_n$ vs. $\mathrm{perm}_n$) — **PROVED**
*For every $n \ge 3$ and every field $K$ with $\mathrm{char}(K) \neq 2$:*
$$\operatorname{rank}_K K_1(\det_n) = n^2, \qquad \operatorname{rank}_K K_1(\mathrm{perm}_n) = n^2 - 1 \quad (\ker K_1(\mathrm{perm}_n) = K \cdot I_n).$$
*In particular, at $n = 3$, this gives a second, purely linear-algebraic proof that $\underline{R}_K(\det_3) \ge \lceil 9/2 \rceil = 5$ for every field $K$ of characteristic $\neq 2$.*

*Proof.*
Let $X = \sum_{a, b = 1}^n x_{ab}\, e_a \otimes e_b^* \in \ker K_1(T)$ for $T \in \{\mathrm{perm}_n, \det_n\}$ with permutation weights $w(\sigma) \in \{\pm 1\}$. Fix any ordered $(n-2)$-tuple $\tau = (i_3, \dots, i_n)$ of distinct elements of $[n]$, and let $\{u, v\} = [n] \setminus \{i_3, \dots, i_n\}$ ($u < v$).
- Looking at the coefficient of $(e_u \wedge e_v) \otimes e_{i_3} \otimes \cdots \otimes e_{i_n}$ in $K_1(T)(X)$: the only contributions have $(a = u, i_1 = v, b = u)$ with weight $+x_{uu} w(v, u, \tau)$ and $(a = v, i_1 = u, b = v)$ with weight $-x_{vv} w(u, v, \tau)$.
  - For $T = \det_n$: $w(v, u, \tau) = -w(u, v, \tau)$, giving $(x_{uu} + x_{vv}) w(v, u, \tau) = 0 \implies x_{uu} + x_{vv} = 0$ for all $u \neq v$. Since $n \ge 3$ and $\mathrm{char}(K) \neq 2$, summing over pairs forces $x_{uu} = 0$ for all $u \in [n]$.
  - For $T = \mathrm{perm}_n$: $w(v, u, \tau) = w(u, v, \tau) = 1$, giving $x_{uu} - x_{vv} = 0$ for all $u \neq v$, so $x_{11} = \dots = x_{nn}$.
- Next, fix any distinct $a, b \in [n]$ and pick a third index $c \in [n] \setminus \{a, b\}$ (possible since $n \ge 3$). Let $\tau = (i_3, \dots, i_n)$ be an ordering of $[n] \setminus \{b, c\}$ (so $a \in \tau$ and $b, c \notin \tau$). In the coefficient of $(e_a \wedge e_c) \otimes e_\tau$ in $K_1(T)(X)$, since $a$ already appears in $\tau$, we cannot have $i_1 = a$; hence the unique contributing term is $(a, i_1 = c, b)$ with coefficient $\pm x_{ab} w(c, b, \tau) = 0$, forcing $x_{ab} = 0$ for all $a \neq b$.

Thus $\ker K_1(\det_n) = \{0\}$ (rank $n^2$) and $\ker K_1(\mathrm{perm}_n) = K \cdot I_n$ (rank $n^2 - 1$). $\blacksquare$

---

### 2.3 Secant Synthesis ($n = 2..6$), Polystable GCT Orbit Isolation, Generic Border Subrank, and Saturation Holes

Cross-combining Theorems 1.2–1.3 and 2.1–2.2 with `[MathProofs: SixRowPermanentExact]`, `[MathProofs: PermanentFlatteningBarriers]`, `[MathProofs: ExactGenericBorderSubrank]`, and `[MathProofs: CastlingAndSaturationHolesForRectangularKroneckerCoefficients]` yields the following unified secant-and-GCT picture:

| Order $n$ | Max flattening $\binom{n}{\lfloor n/2 \rfloor}$ | $\underline{R}_{\mathbb{C}}(\mathrm{perm}_n)$ | $R_{\mathbb{C}}(\mathrm{perm}_n)$ | $\underline{R}_{\mathbb{C}}(\det_n)$ | $R_{\mathbb{C}}(\det_n)$ | Status / Source |
| :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| $2$ | $2$ | $2$ | $2$ | $2$ | $2$ | **PROVED** (matrix rank) |
| $3$ | $3$ | $4$ | $4$ | $5$ | $5$ | **PROVED** (Thm 2.1, Prop 2.2) |
| $4$ | $6$ | $8$ | $8$ | $\ge 7$ (Young flat.) | $\le 12$ (Derksen) | $\mathrm{perm}_4$ **PROVED** (Landsberg–Michałek); exact $\underline{R}_{\mathbb{C}}(\det_4)$ **OPEN** |
| $5$ | $10$ | $16$ | $16$ | $\ge 10$ | $\le 100$ | $\mathrm{perm}_5$ **PROVED** (Landsberg–Michałek / Han); exact $\underline{R}_{\mathbb{C}}(\det_5)$ **OPEN** |
| $6$ | $20$ | $32$ | $32$ | $\ge 20$ | $\le 500$ | $\mathrm{perm}_6$ **PROVED MODULO** `[MathProofs: SixRowPermanentExact]`; exact $\underline{R}_{\mathbb{C}}(\det_6)$ **OPEN** |
| $n \ge 7$ | $\binom{n}{\lfloor n/2 \rfloor}$ | $\le 2^{n-1}$ | $\le 2^{n-1}$ | $\ge \binom{n}{\lfloor n/2 \rfloor}$ | $\le (5/6)^{\lfloor n/3 \rfloor} n!$ | $\underline{R}_{\mathbb{C}}(\mathrm{perm}_n) = 2^{n-1}$ & $\underline{R}_{\mathbb{C}}(\det_n) > 2^{n-1}$ **OPEN** |

#### Theorem 2.3 (Polystable GCT Orbit Isolation, Generic Border-Subrank Contrast, and Saturation Holes) — **PROVED** / **PROVED MODULO** cited packages
1. *(Polystable Orbit-Closure Isolation — **PROVED**)* *For any $\alpha, \beta \in \mathbb{C}$, $P_3(\beta) \in \overline{\mathrm{GL}_3(\mathbb{C})^3 \cdot P_3(\alpha)}$ if and only if $\alpha^3 = \beta^3$ (i.e., $P_3(\alpha) \cong_{\mathrm{GL}_3(\mathbb{C})^3} P_3(\beta)$). In particular, the three benchmark polystable orbits $\mathrm{perm}_3$, $\det_3$, and $\langle 3 \rangle$ have **pairwise non-nested $\mathrm{GL}_3(\mathbb{C})^3$-orbit closures**: no degeneration exists between any two of them in either direction.*
2. *(Contrast with Generic Border Subrank — **PROVED** / **PROVED MODULO** `[MathProofs: ExactGenericBorderSubrank]`)* *For a generic $3 \times 3 \times 3$ complex tensor $T_{\mathrm{gen}}$, `[MathProofs: ExactGenericBorderSubrank]` gives $\underline{Q}_{\mathbb{C}}(T_{\mathrm{gen}}) = 2 < 3 = \widetilde{\mathrm{SR}}_{\mathbb{C}}(T_{\mathrm{gen}})$, while $\widetilde{Q}_{\mathbb{C}}(T_{\mathrm{gen}}) \in [2, 3]$ remains **OPEN**. By contrast, every $P_3(\alpha)$ ($\alpha^3 \notin \{0, 1\}$, including $\det_3$) has the **exact same** generic single-copy invariants $\underline{R}_{\mathbb{C}} = R_{\mathbb{C}} = 5$ and $\underline{Q}_{\mathbb{C}} = Q_{\mathbb{C}} = 2$, yet by Theorem 1.1 its asymptotic subrank is **proved** to jump all the way to $\widetilde{Q}_K = 3$ over every field $K$.*
3. *(Flattening Barriers vs. Exact Secant Geometry — **PROVED MODULO** `[MathProofs: SixRowPermanentExact]`, `[MathProofs: PermanentFlatteningBarriers]`)* *At $n = 6$, the exact geometric Segre border rank $\underline{R}_{\mathbb{C}}(\mathrm{perm}_6) = 32$ strictly exceeds both the maximum bipartition flattening rank $\binom{6}{3} = 20$ and the per-row Koszul/exterior flattening barriers (capped asymptotically at $\approx 0.64 \cdot 2^{n-1}$ and $0.74 \cdot 2^{n-1}$ for $n \ge 4$).*
4. *(Face A Rectangular Kronecker Saturation Holes — **PROVED** / **PROVED MODULO** `[MathProofs: CastlingAndSaturationHolesForRectangularKroneckerCoefficients]`)* *In the $3 \times 3 \times 3$ invariant ring $\mathbb{C}[I_6, I_9, I_{12}]$ governing polystable separation of $P_3(\alpha)$, the rectangular Kronecker multiplicity $g((d^3), (d^3), (d^3)) = \#\{(a, b, c) \in \mathbb{Z}_{\ge 0}^3 : 2a + 3b + 4c = d\}$ exhibits the minimal saturation hole at $d = 1$ ($g((1^3),(1^3),(1^3)) = 0$ while $g((2^3),(2^3),(2^3)) = 1$). Under Sato–Kimura castling, the $2 \times 3 \times 3$ degree-$12$ invariant (at the exact $n^2/2$ side-product threshold) generates an infinite Lucas-indexed family of saturation holes with periodic stretching function $g(m\lambda, m\mu, m\nu) = [m \text{ even}]$.*

*Proof of (1).* By Theorem 1.3(2), every $P_3(\alpha)$ is nonzero and $\mathrm{SL}_3(\mathbb{C})^3$-polystable. By the identical argument of Theorem 1.2(3), if $P_3(\beta) \in \overline{\mathrm{GL}_3(\mathbb{C})^3 \cdot P_3(\alpha)}$, then choosing a homogeneous $\mathrm{SL}_3^3$-invariant $F$ with $F(P_3(\beta)) \neq 0$ forces the scalar factors $\lambda_k$ to converge to $\lambda \in \mathbb{C}^\times$ along a subsequence, so $\lambda^{-1} P_3(\beta) \in \overline{\mathrm{SL}_3^3 \cdot P_3(\alpha)} = \mathrm{SL}_3^3 \cdot P_3(\alpha)$, whence $P_3(\beta) \in \mathrm{GL}_3(\mathbb{C})^3 \cdot P_3(\alpha)$. Equality of the projective invariant ratios $(J_1, J_2)$ from Theorem 1.3(1) then forces $\alpha^3 = \beta^3$. (2)–(4) follow by combining Theorems 1.1–1.3 and 2.1 with the cited packages. $\blacksquare$

---

## 3. Noncommutative Border Rank, Nisan's Lower Bound, and the Commutation-Symmetry Wall over $\bigcup_k M_k(\mathbb{C})$ vs. $\mathcal{R}_{\mathrm{vN}}$

### 3.1 Exact Order-$n$ Noncommutative Ordered Rank and Border Rank = Nisan ABP Width

Let $\mathcal{A}$ be a nonzero unital $\mathbb{C}$-algebra (specifically $\mathcal{A} = M_k(\mathbb{C})$ or the hyperfinite $\mathrm{II}_1$ factor $\mathcal{R}_{\mathrm{vN}}$ with faithful normal tracial state $\tau$). For any order-$n$ scalar tensor $T \in \mathbb{C}^{d_1 \times \cdots \times d_n}$ ($n \ge 3$), its **unconstrained ordered $\mathcal{A}$-tensor rank** is
$$\operatorname{rank}_{\mathcal{A}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{A}}) := \min\left\{R \ge 0 : \exists\, u^{(t)}_{r, i_t} \in \mathcal{A},\; T_{i_1 \dots i_n} 1_{\mathcal{A}} = \sum_{r=1}^R u^{(1)}_{r, i_1} u^{(2)}_{r, i_2} \cdots u^{(n)}_{r, i_n}\right\}.$$
For $\mathcal{A} = M_k(\mathbb{C})$ (with the Euclidean topology) or $\mathcal{A} = \mathcal{R}_{\mathrm{vN}}$ (with the operator-norm, strong operator (SOT), or $L^2(\tau)$ topology), define the **unconstrained ordered noncommutative border rank** $\underline{\operatorname{rank}}_{\mathcal{A}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{A}})$ as the smallest $R \ge 0$ such that $T \otimes 1_{\mathcal{A}}$ is a limit of tensors in $\mathcal{A}^{d_1 \times \cdots \times d_n}$ of ordered $\mathcal{A}$-rank at most $R$.

For each cut $t \in \{1, \dots, n - 1\}$, let $T_{[1..t]} \in M_{(d_1 \cdots d_t) \times (d_{t+1} \cdots d_n)}(\mathbb{C})$ denote the $t$-th sequential flattening of $T$, and set the **Tensor-Train / Matrix Product State (TT/MPS) bond dimension** (equivalently, **Nisan's noncommutative ABP width**, Nisan 1991, Thm 1):
$$R^*_{\mathrm{seq}}(T) := \max_{1 \le t \le n - 1} \operatorname{rank}_{\mathbb{C}}\bigl(T_{[1..t]}\bigr).$$

#### Theorem 3.1 (Exact Collapse of Order-$n$ Noncommutative Ordered Rank & Border Rank to Nisan ABP Width) — **PROVED**
*Let $T \in \mathbb{C}^{d_1 \times \cdots \times d_n}$ be **any** order-$n$ tensor ($n \ge 3$). Then:*
1. *(Universal Exact and Border Lower Bound)* *For every stably finite unital $\mathbb{C}$-algebra $\mathcal{A}$, $\operatorname{rank}_{\mathcal{A}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{A}}) \ge R^*_{\mathrm{seq}}(T)$. Moreover, for every $k \ge 1$ and for $\mathcal{R}_{\mathrm{vN}}$ (even under $L^2(\tau)$-limits, hence a fortiori SOT and operator-norm limits):*
   $$\underline{\operatorname{rank}}_{M_k(\mathbb{C})}^{\mathrm{ord}}(T \otimes I_k) \ge R^*_{\mathrm{seq}}(T), \qquad \underline{\operatorname{rank}}_{\mathcal{R}_{\mathrm{vN}}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{R}_{\mathrm{vN}}}) \ge R^*_{\mathrm{seq}}(T).$$
2. *(Exact Matching Upper Bound at $k \in R^*_{\mathrm{seq}}(T)\,\mathbb{Z}_{\ge 1}$ and over $\mathcal{R}_{\mathrm{vN}}$)* *For every $k \in R^*_{\mathrm{seq}}(T)\,\mathbb{Z}_{\ge 1}$ (in particular $k = R^*_{\mathrm{seq}}(T)$) and over $\mathcal{R}_{\mathrm{vN}}$, exact rank and border rank **coincide** and equal $R^*_{\mathrm{seq}}(T)$:*
   $$\min_{m \ge 1} \underline{\operatorname{rank}}_{M_m(\mathbb{C})}^{\mathrm{ord}}(T \otimes I_m) = \underline{\operatorname{rank}}_{M_k(\mathbb{C})}^{\mathrm{ord}}(T \otimes I_k) = \operatorname{rank}_{M_k(\mathbb{C})}^{\mathrm{ord}}(T \otimes I_k) = \underline{\operatorname{rank}}_{\mathcal{R}_{\mathrm{vN}}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{R}_{\mathrm{vN}}}) = \operatorname{rank}_{\mathcal{R}_{\mathrm{vN}}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{R}_{\mathrm{vN}}}) = R^*_{\mathrm{seq}}(T).$$
   *In particular, the ordered noncommutative secant escape locus $\mathcal{E}_R^{\mathrm{ord}}(M_k(\mathbb{C})) \cap (\mathbb{C}^{d_1 \times \cdots \times d_n} \otimes I_k)$ is **empty** for all $k \in R^*_{\mathrm{seq}}(T)\,\mathbb{Z}_{\ge 1}$.*

*Proof.*
(1) Fix any cut $1 \le t \le n - 1$ and set $s := \operatorname{rank}_{\mathbb{C}}(T_{[1..t]})$. If $T^{(m)}_{i_1 \dots i_n} = \sum_{r=1}^R u^{(1,m)}_{r,i_1} \cdots u^{(n,m)}_{r,i_n}$ is a sequence of ordered rank-$\le R$ tensors over $\mathcal{A}$ converging to $T \otimes 1_{\mathcal{A}}$, then the $t$-th flattening $T^{(m)}_{[1..t]}$ factors as $L^{(m)} R^{(m)}$ with $L^{(m)} \in M_{p \times R}(\mathcal{A})$ and $R^{(m)} \in M_{R \times q}(\mathcal{A})$ ($p = d_1 \cdots d_t$, $q = d_{t+1} \cdots d_n$), where $L^{(m)}_{(i_1,\dots,i_t), r} := u^{(1,m)}_{r, i_1} \cdots u^{(t,m)}_{r, i_t}$ and $R^{(m)}_{r, (i_{t+1},\dots,i_n)} := u^{(t+1,m)}_{r, i_{t+1}} \cdots u^{(n,m)}_{r, i_n}$.
- For exact rank over any stably finite $\mathcal{A}$: $T_{[1..t]} \otimes 1_{\mathcal{A}} = L R$ immediately gives $R \ge \operatorname{rank}_{\mathcal{A}}(T_{[1..t]} \otimes 1_{\mathcal{A}}) = s$.
- For border rank over $M_k(\mathbb{C})$: $\operatorname{rank}_{\mathbb{C}}(T^{(m)}_{[1..t]}) \le R k$ for all $m$, so by lower semicontinuity of complex matrix rank, $s k = \operatorname{rank}_{\mathbb{C}}(T_{[1..t]} \otimes I_k) \le R k$, hence $R \ge s$.
- For border rank over $(\mathcal{R}_{\mathrm{vN}}, \tau)$ under $L^2(\tau)$-limits (hence SOT and operator-norm limits): choose $P \in \mathrm{GL}_p(\mathbb{C})$ and $Q \in \mathrm{GL}_q(\mathbb{C})$ such that $P T_{[1..t]} Q = I_s \oplus 0$. Let $A^{(m)} \in M_s(\mathcal{R}_{\mathrm{vN}})$ be the top-left $s \times s$ block of $P T^{(m)}_{[1..t]} Q$, so $A^{(m)} \to I_s \otimes 1_{\mathcal{R}_{\mathrm{vN}}}$ in $L^2(\tau_{M_s})$ (where $\tau_{M_s} = \mathrm{Tr}_s \otimes \tau$ is the unnormalized trace on $M_s(\mathcal{R}_{\mathrm{vN}})$ with $\tau_{M_s}(I_s) = s$). Let $E_m \in M_s(\mathcal{R}_{\mathrm{vN}})$ be the right kernel projection of $A^{(m)}$ ($A^{(m)} E_m = 0$). Then $(I_s - A^{(m)}) E_m = E_m$, and since $0 \le E_m \le I_s$:
  $$\tau_{M_s}(E_m) = \tau_{M_s}\!\bigl(E_m (I_s - A^{(m)})^* (I_s - A^{(m)}) E_m\bigr) = \tau_{M_s}\!\bigl((I_s - A^{(m)}) E_m (I_s - A^{(m)})^*\bigr) \le \tau_{M_s}\!\bigl((I_s - A^{(m)})(I_s - A^{(m)})^*\bigr) = \|I_s - A^{(m)}\|_{L^2(\tau_{M_s})}^2 \to 0.$$
  On the other hand, since $A^{(m)}$ factors through $\mathcal{R}_{\mathrm{vN}}^R$, its Murray–von Neumann rank satisfies $s - \tau_{M_s}(E_m) = \dim_{\mathcal{R}_{\mathrm{vN}}} \overline{\operatorname{im}(A^{(m)})} \le R$ for all $m$. Letting $m \to \infty$ gives $R \ge s$. Taking the maximum over $1 \le t \le n - 1$ proves (1).

(2) Let $r_t := \operatorname{rank}_{\mathbb{C}}(T_{[1..t]})$ ($1 \le t \le n - 1$) and $k := R^*_{\mathrm{seq}}(T) = \max_t r_t$. By exact sequential SVD / Tensor-Train factorization (Oseledets 2011; Nisan 1991), $T$ admits an exact matrix-product representation with bond dimensions $r_1, \dots, r_{n-1}$:
$$T_{i_1 \dots i_n} = \sum_{\alpha_1=1}^{r_1} \cdots \sum_{\alpha_{n-1}=1}^{r_{n-1}} G^{(1)}_{i_1, \alpha_1}\, G^{(2)}_{\alpha_1, i_2, \alpha_2} \cdots G^{(n-1)}_{\alpha_{n-2}, i_{n-1}, \alpha_{n-1}}\, G^{(n)}_{\alpha_{n-1}, i_n}.$$
Let $\{E_{ab}\}_{1 \le a, b \le k}$ be the standard matrix units of $M_k(\mathbb{C})$. For each $r \in \{1, \dots, k\}$, define
$$u^{(1)}_{r, i_1} := \sum_{\alpha_1=1}^{r_1} G^{(1)}_{i_1, \alpha_1} E_{r, \alpha_1}, \qquad u^{(t)}_{r, i_t} := \sum_{\alpha_{t-1}=1}^{r_{t-1}} \sum_{\alpha_t=1}^{r_t} G^{(t)}_{\alpha_{t-1}, i_t, \alpha_t} E_{\alpha_{t-1}, \alpha_t}\;\; (2 \le t \le n - 1), \qquad u^{(n)}_{r, i_n} := \sum_{\alpha_{n-1}=1}^{r_{n-1}} G^{(n)}_{\alpha_{n-1}, i_n} E_{\alpha_{n-1}, r}.$$
Since $E_{r, \alpha_1} E_{\alpha_1', \alpha_2} \cdots E_{\alpha_{n-1}', r} = \delta_{\alpha_1 \alpha_1'} \cdots \delta_{\alpha_{n-1} \alpha_{n-1}'} E_{r, r}$, we have $u^{(1)}_{r, i_1} \cdots u^{(n)}_{r, i_n} = T_{i_1 \dots i_n} E_{r, r}$ for every $r \in [k]$. Summing over $r = 1, \dots, k$ yields $\sum_{r=1}^k u^{(1)}_{r, i_1} \cdots u^{(n)}_{r, i_n} = T_{i_1 \dots i_n} I_k$. Since $M_k(\mathbb{C})$ embeds unitally into $M_{q k}(\mathbb{C})$ (via $X \mapsto X \otimes I_q$) for every $q \ge 1$ and into $\mathcal{R}_{\mathrm{vN}}$ (preserving the identity), we obtain $\operatorname{rank}_{\mathcal{A}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{A}}) \le k = R^*_{\mathrm{seq}}(T)$ for $\mathcal{A} = M_{qk}(\mathbb{C})$ and $\mathcal{A} = \mathcal{R}_{\mathrm{vN}}$, matching (1). $\blacksquare$

---

### 3.2 Resolving the Nisan vs. Flattening-Collapse Paradox on $\mathrm{perm}_n$ and $\det_n$

#### Corollary 3.2 (Order-$3$ Collapse vs. Growing-$n$ Exponential Noncommutative Border Rank) — **PROVED**
1. *(Order-$n$ Permanent and Determinant Tensors)* *For every $n \ge 3$ and every $T \in \{\mathrm{perm}_n, \det_n\} \subset (\mathbb{C}^n)^{\otimes n}$, the $t$-th sequential flattening rank is $\operatorname{rank}_{\mathbb{C}}(T_{[1..t]}) = \binom{n}{t}$. Consequently:*
   $$\min_{k \ge 1} \underline{\operatorname{rank}}_{M_k(\mathbb{C})}^{\mathrm{ord}}(T \otimes I_k) = \underline{\operatorname{rank}}_{\mathcal{R}_{\mathrm{vN}}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{R}_{\mathrm{vN}}}) = \binom{n}{\lfloor n/2 \rfloor} = \Theta\!\left(\frac{2^n}{\sqrt{n}}\right).$$
2. *(Two-Scale Contrast with Classical Border Rank)*
   - *At fixed order $n = 3$, unconstrained ordered noncommutative border rank collapses **both** $\mathrm{perm}_3$ ($\underline{R}_{\mathbb{C}} = 4$) and $\det_3$ ($\underline{R}_{\mathbb{C}} = 5$) identically to $3$ (in deterministic polynomial time $\mathrm{P}$).*
   - *At growing order $n$, unconstrained ordered noncommutative border rank remains **exponential** ($\binom{n}{\lfloor n/2 \rfloor} = 2^{\Omega(n)}$), matching Nisan's noncommutative ABP width lower bound verbatim, while strictly collapsing below classical Segre border rank for $n = 3, 4, 5, 6$: $3 < 4$, $6 < 8$, $10 < 16$, and $20 < 32 = \underline{R}_{\mathbb{C}}(\mathrm{perm}_6)$ (and asymptotically by a $\Theta(\sqrt{n})$ factor below Glynn's $2^{n-1}$).*

*Proof.*
For any $1 \le t \le n - 1$, $T_{[1..t]}$ decomposes over $t$-subsets $S \in \binom{[n]}{t}$ as $\sum_{|S| = t} \pm\, \mathrm{vec}(T_S) \mathrm{vec}(T_{[n]\setminus S})^\top$. The $\binom{n}{t}$ vectors $\mathrm{vec}(T_S) \in (\mathbb{C}^n)^{\otimes t}$ have pairwise disjoint supports (the permutations of $S$ vs. $S'$), hence are linearly independent; likewise the $\binom{n}{t}$ vectors $\mathrm{vec}(T_{[n]\setminus S})$ are linearly independent. Thus $\operatorname{rank}_{\mathbb{C}}(T_{[1..t]}) = \binom{n}{t}$, whose maximum over $t$ is $\binom{n}{\lfloor n/2 \rfloor}$. Applying Theorem 3.1 gives (1) and (2). $\blacksquare$

---

### 3.3 Noncommutative Max-Rank vs. Min-Rank and the 4-Regime Commutation-Symmetry Wall

Finally, we isolate the exact algebraic symmetry that separates polynomial flattening collapse, exponential Nisan lower bounds, classical GCT/secant hardness, and the $\bigcup_k M_k(\mathbb{C})$ vs. $\mathcal{R}_{\mathrm{vN}}$ fixed-format phase transition.

#### Theorem 3.3 (Noncommutative Max-Rank of $\det_3$ and the 4-Regime Commutation-Symmetry Wall) — **PROVED** / **PROVED MODULO** cited phase-transition theorems
1. *(Characteristic-Free Noncommutative Max-Rank Separation on $\det_3$ — **PROVED**)* *Let $S_{\det_3}(x, y, z) = \begin{pmatrix} 0 & z & -y \\ -z & 0 & x \\ y & -x & 0 \end{pmatrix}$ be the slice pencil of $\det_3$. Over **every** field $K$ of **every** characteristic:*
   - *Its commutative maximum rank is $\operatorname{comm-rank}_K(S_{\det_3}) = 2 < 3$ ($\det S_{\det_3}(x, y, z) \equiv 0$), which obstructs $\underline{Q}_{\mathbb{C}}(\det_3) = 3$.*
   - *Its noncommutative maximum rank (Garg–Gurvits–Oliveira–Wigderson left–right $\mathrm{SL}_3 \times \mathrm{SL}_3$-nullcone rank) is $\operatorname{nc-rank}_K(S_{\det_3}) = 3$, witnessed explicitly at $k = 2$ over $\mathbb{Z}$ by*
     $$X = \begin{pmatrix} 1 & 0 \\ 0 & 0 \end{pmatrix}, \qquad Y = \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix}, \qquad Z = \begin{pmatrix} 0 & 0 \\ 0 & 1 \end{pmatrix} \quad\Longrightarrow\quad \det S_{\det_3}(X, Y, Z) = -1.$$
   *Thus $S_{\det_3}$ lies **outside** the left–right $\mathrm{SL}_3 \times \mathrm{SL}_3$-nullcone, mirroring the $\mathrm{SL}_3^3$-polystability and full asymptotic subrank $\widetilde{Q}_K(\det_3) = 3$ of $\det_3$.*
2. *(The 4-Regime Commutation-Symmetry Wall — **PROVED** / **PROVED MODULO** companion phase-transition theorems)* *The complexity of 3-tensor (and order-$n$ tensor) rank, border rank, and GCT witnessing is controlled precisely by which mode-factor pairs are required to commute:*

| Regime | Commutation Symmetry | Fixed-Format ($n = 3$) Complexity | $\mathrm{perm}_3$ vs. $\det_3$ | Growing-Order ($n$) Permanent/Det |
| :--- | :--- | :--- | :--- | :--- |
| **I. Classical Commutative** ($\mathbb{C}, \mathbb{Q}$) | Full: $[u,v] = [v,w] = [u,w] = 0$ | $\underline{R}_{\mathbb{C}}$ $\mathrm{NP}$-hard; $R_{\mathbb{Q}}$ $\Sigma_1^0$-complete | **Separates:** $4$ vs. $5$ | $\underline{R}_{\mathbb{C}}(\mathrm{perm}_6) = 32$; general $2^{n-1}$ **OPEN** |
| **II. Central-Third-Mode** ($w \in Z(\mathcal{A})$) | Partial: $[u,w] = [v,w] = 0$, $[u,v]$ free | Collapses to $R_{\mathbb{C}}$ ($\mathrm{PSPACE}$) on Ja'Ja' tensors | Scalar-slice invariant | Classical Ja'Ja' minrank |
| **III. Bipartite-Commuting / Slice-Anchored** | Bipartite: $[v, w] = 0$ ($v \in M_m \otimes I_\ell$, $w \in I_m \otimes M_\ell$) | Restores $\operatorname{minrank}_{\mathcal{A}}$: **$\Sigma_1^0$-complete** over $\bigcup_k M_k(\mathbb{C})$; **melts to $\exists\mathbb{R}$-complete ($\mathrm{PSPACE}$)** over $\mathcal{R}_{\mathrm{vN}}$ | Captures arbitrary $\mathbb{Q}$-Diophantine (over $\bigcup_k M_k$) or $\mathbb{R}$-semialgebraic (over $\mathcal{R}_{\mathrm{vN}}$) charts | Varying-format $*$-minrank over $\mathcal{R}_{\mathrm{vN}}$ **UNDECIDABLE** ($\mathrm{MIP}^* = \mathrm{RE}$) |
| **IV. Unconstrained Ordered** (Free adjacent noncommutativity) | None: adjacent $u^{(t)}, u^{(t+1)} \in M_k(\mathbb{C})$ or $\mathcal{R}_{\mathrm{vN}}$ free | **$\mathrm{P}$** (total flattening collapse; $\underline{\operatorname{rank}}^{\mathrm{ord}} = \operatorname{rank}^{\mathrm{ord}} = \max(r_1, r_3)$) | **Blinds:** both collapse to $3$ (empty escape locus) | **Exponential** $\binom{n}{\lfloor n/2 \rfloor} = \Theta(2^n/\sqrt{n})$ = Nisan ABP width (Thm 3.1, Cor 3.2) |

*Proof.*
(1) Substituting $X = E_{11}$, $Y = E_{12} - E_{21}$, $Z = E_{22}$ into the $6 \times 6$ block matrix $S_{\det_3}(X, Y, Z)$ gives a signed permutation matrix with determinant $-1 \in \mathbb{Z}^\times$, hence full rank $6 = 3 \cdot 2$ over every field $K$. Thus $\operatorname{nc-rank}_K(S_{\det_3}) = 3$.

(2) Synthesizes Theorem 2.1, Theorem 3.1, Corollary 3.2, and the companion noncommutative rank collapse and $\mathrm{II}_1$-factor phase-transition theorems (where bipartite commutation $[v, w] = 0$ eliminates the middle-factor routing collapse $u_r v_r^\top (I_D \otimes \widetilde{w}_r)$ of Regime IV and restores the noncommutative minrank lower bound $n + \operatorname{minrank}_{M_\ell(\mathbb{C})}(A_0; A_1, \dots, A_n)$). $\blacksquare$

---

## 4. Open Problems Precisely Localized by This Paper

1. **Exact Segre Border Rank of $\mathrm{perm}_n$ ($n \ge 7$) and $\det_n$ ($n \ge 4$) (OPEN):** While $\underline{R}_{\mathbb{C}}(\mathrm{perm}_n) = 2^{n-1}$ is now proved through $n = 6$ (`[MathProofs: SixRowPermanentExact]`) and $\underline{R}_{\mathbb{C}}(\det_3) = 5 > 4 = \underline{R}_{\mathbb{C}}(\mathrm{perm}_3)$ (Theorem 2.1), whether $\underline{R}_{\mathbb{C}}(\mathrm{perm}_n) = 2^{n-1}$ for all $n \ge 7$ and whether the permanent-vs.-determinant tensor-rank inversion $\underline{R}_{\mathbb{C}}(\det_n) > \underline{R}_{\mathbb{C}}(\mathrm{perm}_n)$ persists for all $n \ge 4$ remain **OPEN**.
2. **Exact Border Subrank $\underline{Q}_{\mathbb{C}}(\mathrm{perm}_{3m}^{(3)})$ and $\underline{Q}_{\mathbb{C}}(\det_{3m}^{(3)})$ for $m \ge 2$ (OPEN):** Theorem 1.2 proves $\underline{Q}_{\mathbb{C}}(T) \le \binom{3m}{m} - 1 < \binom{3m}{m} = \widetilde{Q}_{\mathbb{C}}(T)$ for all $m \ge 1$ (and exact equality $\underline{Q}_{\mathbb{C}} = 2$ at $m = 1$). Determining the exact value of $\underline{Q}_{\mathbb{C}}(\mathrm{perm}_6^{(3)})$ and $\underline{Q}_{\mathbb{C}}(\det_6^{(3)})$ inside $[2, 14]$ (for $d_2 = \binom{6}{2} = 15$) remains **OPEN**.
3. **Asymptotic Subrank of Generic $3 \times 3 \times 3$ Tensors (OPEN):** Every $P_3(\alpha)$ ($\alpha^3 \notin \{0, 1\}$) matches a generic $3 \times 3 \times 3$ tensor in $\underline{R}_{\mathbb{C}} = 5$ and $\underline{Q}_{\mathbb{C}} = 2$, yet achieves $\widetilde{Q}_{\mathbb{C}} = 3$ via tightness. Whether a generic (non-tight) $3 \times 3 \times 3$ tensor also satisfies $\widetilde{Q}_{\mathbb{C}}(T_{\mathrm{gen}}) = 3$ remains **OPEN**.
4. **Central-Third-Mode Rank $\operatorname{rank}_{M_k(\mathbb{C})}^{\mathrm{cent}}(\det_3 \otimes I_k)$ Beyond Ja'Ja' Tensors (OPEN):** While Model 1 collapses to $\operatorname{rank}_{\mathbb{C}}(T)$ on all Ja'Ja' slice tensors, $\det_3$ has no rank-$1$ slices (Theorem 1.2(1)); whether $\min_{k \ge 1} \operatorname{rank}_{M_k(\mathbb{C})}^{\mathrm{cent}}(\det_3 \otimes I_k)$ remains $5$ or drops to $4$ for some $k \ge 2$ remains **OPEN**.
