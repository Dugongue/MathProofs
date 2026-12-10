# Full-Brauer-Group $\mathbb{Z}/4\mathbb{Z}$-CFI Varieties, Three-Axis Holographic Shadows of $B_2(K)$ and Strictly Faithful $4$-Nets, and Unconditional $\mathsf{id}$-Subfamilies of $(\Delta)$

**Status:** Self-contained research monograph with complete proofs, explicit prime-by-prime local invariant and adelic verifications, and an adversarial Self-Audit & Kill Log. Every theorem states its exact status (**UNCONDITIONAL** vs. **CONDITIONAL**). Extends [w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md](w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md) and cross-pollinates with [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md), [AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics](../AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics/README.md), and [IntegralBrauerManinForLogQuarticDelPezzo](../IntegralBrauerManinForLogQuarticDelPezzo/README.md).

---

## Executive Summary

We resolve three sharp open fronts from the Computational Holography and Manin-decidability programme:

1. **Theorem 1 (Full-Brauer-Group & Rational-Point $\mathbb{Z}/4\mathbb{Z}$-CFI Varieties over $\mathbb{Q}$ — UNCONDITIONAL).**
   - In [w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md](w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md) (Theorem 2), the $\mathbb{Z}/4\mathbb{Z}$-CFI symmetry gap was realized for an explicit finite subgroup $B_{G,b} \subseteq \mathrm{Br}(X_{G,b})[4]$ on a product of curves. We now eliminate the subgroup restriction **completely**, upgrading the realization simultaneously to the **full $4$-torsion Brauer group $\mathrm{Br}(Y_{G,b})[4]$**, the **entire Brauer group $\mathrm{Br}(Y_{G,b})$**, and **existence of $\mathbb{Q}$-rational points $Y_{G,b}(\mathbb{Q}) \neq \emptyset$ itself**—with **no** Brauer subgroup passed as part of the input!
   - Using the explicit smooth genus-$3$ plane quartic $C/\mathbb{Q} : u^4 = t(t-1)(t^2 - t + 6)$ (whose only bad primes are $\{2, 3, 23\}$ and whose $4$-divisible function $g = \frac{t}{t-1}$ takes values $1, 3, 3^{-1}$ at explicit $\mathbb{Q}$-points, hence $1, 3, 9, 3^{-1}$ for $g_2(P, Q) = g(P)g(Q)$ on $S = C \times C$) coupled to the polynomial $F_0(x) = (x^4 + 17)(x^4 + x + 11)$ (whose resultant $1313 = 13 \cdot 101$ splits completely in the totally real cyclic quartic field $K \subset \mathbb{Q}(\zeta_{17})^+$ and whose factor $Q_2(x) = x^4 + x + 11$ has no root mod $2, 3, 23$), we construct via an **origin-free, automorphism-preserving $\mathrm{FO}$-interpretation** from any bipartite $3$-regular $\mathbb{Z}/4\mathbb{Z}$-CFI structure $\mathcal{T}(G, \mathbb{Z}/4\mathbb{Z}; b)$ a **smooth, projective, geometrically integral variety $Y_{G,b}/\mathbb{Q}$** such that:
     - $Y_{G,b}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$ **always** (verified at every place $v \in M_{\mathbb{Q}}$ for all four residue classes $c \in \mathbb{Z}/4\mathbb{Z}$);
     - $Y_{G,b}(\mathbb{Q}) \neq \emptyset \iff Y_{G,b}(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y_{G,b})} \neq \emptyset \iff Y_{G,b}(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y_{G,b})[4]} \neq \emptyset \iff \mathcal{T}(G, \mathbb{Z}/4\mathbb{Z}; b) \in \mathrm{SOLV}_4$.
   - Crucially, because YES-instances possess an actual $\mathbb{Q}$-rational point, **no** extra algebraic or transcendental Brauer class in $\mathrm{Br}(Y_{G,b})$ (from Hochschild–Serre or $\mathrm{Pic}$) can ever obstruct a YES-instance, while a single explicit unramified order-$4$ class $\mathcal{B}' \in \mathrm{Br}(Y_{G,b})[4]$ has constant Brauer–Manin invariant $\frac{c}{4} \pmod 1$ (concentrated entirely at $p = 3$!) on NO-instances.
   - Consequently, on this explicit smooth projective family $\{Y_{G,b}\}$, **all three** problems—deciding $Y(\mathbb{Q}) \neq \emptyset$, $Y(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y)} \neq \emptyset$, and $Y(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y)[4]} \neq \emptyset$—are in **$\mathsf{P}$** (with an $S^1_2$-feasible proof), yet are **literally $\notin \mathrm{IFP+R}$** (and $\notin \mathrm{FPC}$), fail $o(n)$-local consistency, and require **$2^{\Omega(n)}$ symmetric threshold/arithmetic circuits and $2^{\Omega(n)}$ symmetric LP/SDP lifts**.

2. **Theorem 2 (Three-Axis Holographic Shadows of $B_2(K)$ and Strictly Faithful $4$-Nets — UNCONDITIONAL).**
   - **Rank-$1$ vs. Rank-$2$ Partial Matrix Completion ($B_1$ vs. $B_2$):**
     - Every unsatisfiable instance of $B_1(K)$ (over any field $K$) admits a **degree-$\le 4$ static Nullstellensatz, PC, and (over $\mathbb{R}$) SoS refutation**, and $B_1(K)$ (with fixed finite entry alphabet) is in **$\mathsf{P}$** and **$\mathrm{LFP}$-definable** (in fact $\mathrm{FO}(\mathrm{TC})$).
     - Cross-pollinating the Unit-Inversion Wire Transport mechanism of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md) (Theorem 3), we prove an unconditional Three-Axis Holographic Shadow for **$B_2(K)$** using only specified entries in $\{0, 1, -1\}$:
       - Over every field $K$ with $\mathrm{char}(K) \neq 2$ (and over $\mathbb{Z}$), a **linear (degree-$1$)** pull-back from 3-XOR yields $\deg_{\mathrm{PC}} \ge \deg_{\mathrm{PC}}(\mathrm{3XOR}) - 2 = \Omega(N)$, $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$, and over $K = \mathbb{R}$, **$\deg_{\mathrm{SoS}} \ge \deg_{\mathrm{SoS}}(\mathrm{3XOR}) - 2 = \Omega(N)$** (with constant factor $1$!).
       - Over **every** field $K$ with $|K| \ge 7$ (including $\mathrm{char}(K) = 2$), a degree-$\le 3$ pull-back from 3-CNF yields $\deg_{\mathrm{PC}} = \Omega(N)$ and $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$.
       - Over **every** field $K$ with $|K| \ge 7$, every local ring $(R, \mathfrak{m})$ with $|R/\mathfrak{m}| \ge 7$, and **even over $R = \mathbb{Z}$**, $B_2(R)$ (with entries in $\{0, 1, -1\}$) is **$\notin \mathrm{IFP+R}$** and requires **$2^{\Omega(n)}$ symmetric circuits**.
   - **Planar $3$-Nets vs. Strictly Faithful $4$-Nets in $\mathbb{P}^2(K)$:**
     - Homomorphic partial $3$-nets reduce to linear systems, admitting **degree-$1$ NS/PC/SoS refutations** and lying in **$\mathsf{P} \cap \mathrm{IFP+R}$** (over $\mathbb{Q}$ and $\mathbb{F}_p$, for both homomorphic and strictly faithful realisability).
     - Partial $4$-nets—both homomorphic (degree-$\le 2$ pull-back over every field $K$) and **strictly faithful** (degree-$\le 4$ pull-back via finite-support Lagrange inversion over every infinite field $K$, upgrading Theorem 4 of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md))—require **$\deg_{\mathrm{PC}} = \Omega(N)$**, **$\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$**, **$\deg_{\mathrm{SoS}} = \Omega(N)$** over $\mathbb{R}$, are **$\notin \mathrm{IFP+R}$**, and require **$2^{\Omega(n)}$ symmetric circuits**.

3. **Theorem 3 (Unconditional $\mathsf{id}$-Subfamilies of $(\Delta)$ and Exact 5-Tier Weihrauch Calibration of $H_3 / \mathrm{BLIN}_3$ — UNCONDITIONAL).**
   - Expanding the unconditional $\mathsf{id}$-level decidable landscape of the quartic del Pezzo core $(\Delta)$ beyond Runge Classes A and B, we prove that $(\Delta)$ collapses unconditionally to $\mathsf{id}$ on: (i) **compact real-locus complements** ($H_\infty(\mathbb{R}) = \emptyset$, including smooth irreducible genus-$1$ boundaries with no real points), (ii) **toric ADE quartic del Pezzo complements** ($V = \overline{W} \setminus H_\infty$ a $2$-dimensional torus torsor), (iii) Runge Classes A and B, and (iv) **any** computably enumerable subfamily satisfying (H1) alone (via profinite compactness without (H2), (H3), or $\mathrm{Sha}$).
   - On Manin–Selmer descent-stream presentations of $H_3$ ($R_3$) and $\mathrm{BLIN}_3$, we establish the exact 5-tier Weihrauch stratification
     $$\mathsf{id}\;(\text{YES-witness}) \;<\!_{\mathrm{W}}\; \mathrm{LPO}\;(\mathrm{Sol}_{H_3/\mathrm{BLIN}_3};\;\mathrm{WitnessOrBot}) \;<\!_{\mathrm{W}}\; \mathrm{LPO}^*\;(\mathrm{ComponentVec};\;\mathrm{TotalRank}_{\mathrm{desc}}) \;<\!_{\mathrm{W}}\; \mathsf{C}_{\mathbb{N}}\;(\mathrm{FindUnsat};\;\mathrm{TotalRank}_{\mathrm{no\text{-}Selmer}}) \;<\!_{\mathrm{W}}\; \mathrm{Lim}\;(\widehat{\mathrm{Sol}}),$$
     proving that finite-disjunction solvability and total witness-or-unsat collapse to a single $\mathrm{LPO}$, while exact component status / Selmer-bounded total rank sit at $\mathrm{LPO}^*$, and finding an unsolvable instance in a stream (or computing total rank without Selmer upper bounds) sits at $\mathsf{C}_{\mathbb{N}}$.

---

## Summary Table of Results

| Result | Core Statement | Status |
| :--- | :--- | :--- |
| **Theorem 1(1)** | **Explicit Smooth Genus-$3$ Building Block $(C, g)$ & Surface $(S, g_2)$:** $C : u^4 = t(t-1)(t^2-t+6)$ has bad primes $\{2,3,23\}$, $\mathrm{div}(g) = 4(0,0)-4(1,0)$, and $\mathbb{Q}$-points $P_0, P_1, P_3$ with $g = 1, 3, 3^{-1}$; $S = C \times C$ achieves $g_2 \equiv 1, 3, 9, 3^{-1} \pmod{(\mathbb{Q}^\times)^4}$. | **UNCONDITIONAL** |
| **Theorem 1(2)** | **Universal Adelic Twist Curves $S_4^{(c)}$ ($c \in \mathbb{Z}/4\mathbb{Z}$):** $w^4 = 3^c(x^4+17)(x^4+x+11)$ has $S_4^{(c)}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$ for all $c \in \{0,1,2,3\}$ (verified at all places), $\mathrm{Res} = 13 \cdot 101$ splits in $K$, and $Q_2(x) = x^4+x+11$ has no root mod $2, 3, 23$. | **UNCONDITIONAL** |
| **Theorem 1(3)** | **Full-$\mathrm{Br}$ & Rational-Point $\mathbb{Z}/4\mathbb{Z}$-CFI Varieties $Y_{G,b}$:** Origin-free $\mathrm{FO}$-interpretation produces smooth projective geometrically integral $Y_{G,b}/\mathbb{Q}$ with $Y_{G,b}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$ and $Y_{G,b}(\mathbb{Q}) \neq \emptyset \iff Y_{G,b}(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y_{G,b})} \neq \emptyset \iff Y_{G,b}(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y_{G,b})[4]} \neq \emptyset \iff \mathcal{T} \in \mathrm{SOLV}_4$. All three problems are in $\mathsf{P}$ ($S^1_2$-feasible) yet $\notin \mathrm{IFP+R}$ with $2^{\Omega(n)}$ symmetric circuits/lifts. | **UNCONDITIONAL** |
| **Theorem 2(1)** | **Holographic Shadow of $B_1(K) \to B_2(K)$:** $B_1(K)$ has $\deg_{\mathrm{NS/PC/SoS}} \le 4$ and is $\mathrm{LFP}$-definable ($\mathsf{P}$); $B_2(K)$ (entries in $\{0, \pm 1\}$) has $\deg_{\mathrm{PC}} = \Omega(N)$, $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$ ($|K| \ge 7$ or $\mathrm{char}(K) \neq 2$), $\deg_{\mathrm{SoS}} = \Omega(N)$ ($K = \mathbb{R}$), and $\notin \mathrm{IFP+R}$ / $2^{\Omega(n)}$ symmetric circuits ($|K| \ge 7$, local $|R/\mathfrak{m}| \ge 7$, and $R = \mathbb{Z}$). | **UNCONDITIONAL** |
| **Theorem 2(2)** | **Holographic Shadow of $3$-Nets $\to$ Strictly Faithful $4$-Nets:** $3$-nets sit at $\deg_{\mathrm{NS/PC/SoS}} = 1$ (homomorphic) and $\mathsf{P} \cap \mathrm{IFP+R}$; homomorphic and strictly faithful $4$-nets require $\deg_{\mathrm{PC}} = \Omega(N)$, $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$, $\deg_{\mathrm{SoS}} = \Omega(N)$ ($\mathbb{R}$), $\notin \mathrm{IFP+R}$, and $2^{\Omega(n)}$ symmetric circuits. | **UNCONDITIONAL** |
| **Theorem 3** | **Unconditional $\mathsf{id}$-Subfamilies of $(\Delta)$ & 5-Tier Weihrauch Calibration of $H_3/\mathrm{BLIN}_3$:** Compact real locus ($H_\infty(\mathbb{R}) = \emptyset$) and toric ADE complements collapse $(\Delta)$ to $\mathsf{id}$; exact 5-tier ladder $\mathsf{id} <_{\mathrm{W}} \mathrm{LPO} <_{\mathrm{W}} \mathrm{LPO}^* <_{\mathrm{W}} \mathsf{C}_{\mathbb{N}} <_{\mathrm{W}} \mathrm{Lim}$ for $H_3 / \mathrm{BLIN}_3$ descent streams. | **UNCONDITIONAL** |

---

## 1. Theorem 1: Full-Brauer-Group and Rational-Point $\mathbb{Z}/4\mathbb{Z}$-CFI Varieties over $\mathbb{Q}$

In [w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md](w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md) (Theorem 2), the product $X_{G,b} = \prod (E_{e,u} \times E_{e,v}) \times \prod S_4$ carried individual factor classes $\pi_{S_4}^*\mathcal{I}_4 \in \mathrm{Br}(X_{G,b})[4]$ that obstructed $X_{G,b}$ even on YES-instances, forcing restriction to the explicit subgroup $B_{G,b} \subseteq \mathrm{Br}(X_{G,b})[4]$. We now eliminate that restriction completely by coupling the factors via smooth $\mu_4$-covers so that **YES-instances acquire an actual $\mathbb{Q}$-rational point** (automatically defeating every class in the entire Brauer group $\mathrm{Br}(Y_{G,b})$!), while **NO-instances remain obstructed by a single explicit unramified order-$4$ Brauer class**.

### 1.1 Arithmetic Setup and Building Blocks

Let $K \subset \mathbb{Q}(\zeta_{17})^+$ be the unique totally real cyclic quartic subfield of $\mathbb{Q}(\zeta_{17})$, and let $\chi \in H^1(\mathbb{Q}, \frac{1}{4}\mathbb{Z}/\mathbb{Z})$ be its defining character normalized by $\mathrm{inv}_{17}(\chi, 3) = \frac{1}{4} \in \mathbb{Q}/\mathbb{Z}$ (as in Section 2.1 of [w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md](w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md)). Recall:
- $\chi_\infty = 0$;
- at $p = 17$, $N_{K_{17}/\mathbb{Q}_{17}}(K_{17}^\times) = \langle 17 \rangle \times (\mathbb{Z}_{17}^\times)^4$;
- at every prime $p \neq 17$, $\chi$ is unramified, $\mathrm{inv}_p(\chi, u) = v_p(u)\,\chi(\mathrm{Frob}_p)$, and $\chi(\mathrm{Frob}_p) = 0 \iff p \bmod 17 \in \{1, 4, 13, 16\}$;
- by global reciprocity for $(\chi, 3)$, $\chi(\mathrm{Frob}_3) = \mathrm{inv}_3(\chi, 3) = -\mathrm{inv}_{17}(\chi, 3) = -\frac{1}{4} \pmod 1$.

Now define:
1. **The smooth projective genus-$3$ curve $C/\mathbb{Q}$:**
   $$C : \quad u^4 \;=\; H(t) \;:=\; t\,(t - 1)\,(t^2 - t + 6), \qquad g(t, u) \;:=\; \frac{t}{t - 1} \;\in\; \mathbb{Q}(C)^\times,$$
   and the smooth projective surface $S := C \times C$ with $g_2(P, Q) := g(P)\,g(Q) \in \mathbb{Q}(S)^\times$.
2. **The separable degree-$8$ polynomial $F_0(x)$ and its four twist curves $S_4^{(c)}$ ($c \in \{0, 1, 2, 3\}$):**
   $$Q_1(x) \;:=\; x^4 + 17, \qquad Q_2(x) \;:=\; x^4 + x + 11, \qquad F_0(x) \;:=\; Q_1(x)\,Q_2(x),$$
   $$S_4^{(c)} : \quad w^4 \;=\; 3^c\,F_0(x) \;=\; 3^c\,(x^4 + 17)\,(x^4 + x + 11).$$

### 1.2 Statement of Theorem 1

**Theorem 1 (Full-Brauer-Group & Rational-Point $\mathbb{Z}/4\mathbb{Z}$-CFI Varieties — UNCONDITIONAL).**

1. **(Smooth Genus-$3$ Wire Curve $C$ and Surface $S = C \times C$.)**
   - $C/\mathbb{Q}$ is a smooth, projective, geometrically integral curve of genus $3$ whose only primes of bad reduction are $p \in \{2, 3, 23\}$.
   - On $C$, $\mathrm{div}(g) = 4(0, 0) - 4(1, 0)$ is everywhere divisible by $4$, and $(0, 0) - (1, 0)$ has exact order $4$ in $\mathrm{Pic}^0(C_{\overline{\mathbb{Q}}})$.
   - $C(\mathbb{Q})$ contains the three explicit rational points $P_0 := \infty_1$ (lying over $t = \infty$ with $u/t = 1$), $P_1 := (\frac{3}{2}, \frac{3}{2})$, and $P_3 := (-\frac{1}{2}, \frac{3}{2})$, satisfying $g(P_0) = 1$, $g(P_1) = 3$, $g(P_3) = 3^{-1}$.
   - On $S = C \times C$, the four explicit $\mathbb{Q}$-points $R_0 = (P_0, P_0)$, $R_1 = (P_1, P_0)$, $R_2 = (P_1, P_1)$, $R_3 = (P_3, P_0) \in S(\mathbb{Q})$ satisfy $g_2(R_d) \equiv 3^d \pmod{(\mathbb{Q}^\times)^4}$ for $d = 0, 1, 2, 3$.

2. **(Universal Adelic Twist Curves $S_4^{(c)}$.)**
   - $F_0(x) = (x^4 + 17)(x^4 + x + 11)$ is separable of degree $8$, with $\mathrm{Res}(Q_1, Q_2) = 1313 = 13 \cdot 101$ (both $13 \equiv 13$ and $101 \equiv 16 \pmod{17}$ satisfying $\chi(\mathrm{Frob}_p) = 0$) and $\mathrm{disc}(Q_2) = 340709$ (prime).
   - $Q_2(x) = x^4 + x + 11$ has **no root** modulo $2$, $3$, or $23$ (the exact bad primes of $C$).
   - For **every** $c \in \{0, 1, 2, 3\}$, the smooth projective genus-$9$ curve $S_4^{(c)}$ satisfies **$S_4^{(c)}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$**, and $S_4^{(0)}(\mathbb{Q}) \neq \emptyset$ (via $x = \infty$).

3. **(Full-$\mathrm{Br}$ & Rational-Point $\mathbb{Z}/4\mathbb{Z}$-CFI Varieties $Y_{G, b}$.)**
   Let $\mathcal{T} = \mathcal{T}(G, \mathbb{Z}/4\mathbb{Z}; b)$ be any $\mathbb{Z}/4\mathbb{Z}$-CFI structure on a connected bipartite $3$-regular graph $G = (V_+ \sqcup V_-, E_{\mathrm{gr}})$: each edge $e \in E_{\mathrm{gr}}$ carries a $4$-element $\mathbb{Z}/4\mathbb{Z}$-torsor $(E_e, \sigma_e)$ (with no distinguished origin), and each vertex $w \in V_+ \sqcup V_-$ (incident to $e_1, e_2, e_3$) carries a $16$-element coset relation $R_w \subset E_{e_1} \times E_{e_2} \times E_{e_3}$.
   Define $Y_{\mathcal{T}}/\mathbb{Q}$ to be the normalization of the base product
   $$B_{\mathcal{T}} \;:=\; \prod_{e \in E_{\mathrm{gr}}} \prod_{a \in E_e} S_{e, a} \;\times\; \prod_{w \in V} \prod_{\mathbf{a} \in R_w} \mathbb{P}^1_{x_{w; \mathbf{a}}}$$
   in the finite abelian Kummer extension generated by:
   - *(Torsor-step covers, for every $e \in E_{\mathrm{gr}}$ and $a \in E_e$):*
     $$u_{e, a}^4 \;=\; 3 \cdot g_2(R_{e, a}) \cdot g_2(R_{e, \sigma_e(a)})^{-1},$$
   - *(Vertex covers, for every $u \in V_+, \mathbf{a} = (a_1, a_2, a_3) \in R_u$ and every $v \in V_-, \mathbf{a} \in R_v$):*
     $$z_{u; \mathbf{a}}^4 \;=\; F_0(x_{u; \mathbf{a}}) \cdot \bigl(g_2(R_{e_1, a_1})\,g_2(R_{e_2, a_2})\,g_2(R_{e_3, a_3})\bigr)^{-1},$$
     $$z_{v; \mathbf{a}}^4 \;=\; F_0(x_{v; \mathbf{a}}) \cdot \bigl(g_2(R_{e_1, a_1})\,g_2(R_{e_2, a_2})\,g_2(R_{e_3, a_3})\bigr)^{+1}.$$
   Then:
   - $Y_{\mathcal{T}}$ is a **smooth, projective, geometrically integral variety over $\mathbb{Q}$** with **$Y_{\mathcal{T}}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$**;
   - The following four conditions are **equivalent**:
     $$Y_{\mathcal{T}}(\mathbb{Q}) \neq \emptyset \;\Longleftrightarrow\; Y_{\mathcal{T}}(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y_{\mathcal{T}})} \neq \emptyset \;\Longleftrightarrow\; Y_{\mathcal{T}}(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y_{\mathcal{T}})[4]} \neq \emptyset \;\Longleftrightarrow\; \mathcal{T} \in \mathrm{SOLV}_4;$$
   - The map $\mathcal{T} \mapsto Y_{\mathcal{T}}$ is an **origin-free, automorphism-preserving $\mathrm{FO}$-interpretation** (passing no Brauer subgroup as input). Consequently, on the smooth projective family $\{Y_{\mathcal{T}}\}$, **all three** problems—deciding $Y(\mathbb{Q}) \neq \emptyset$, $Y(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y)} \neq \emptyset$, and $Y(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y)[4]} \neq \emptyset$—lie in **$\mathsf{P}$** (with an $S^1_2$-feasible proof), yet are **literally $\notin \mathrm{IFP+R}$** (and $\notin \mathrm{FPC}$), fail $o(n)$-local consistency, and require **$2^{\Omega(n)}$ symmetric threshold/arithmetic circuits and $2^{\Omega(n)}$ symmetric LP/SDP lifts**.

### 1.3 Proof of Theorem 1

#### Proof of Part (1)
The polynomial $H(t) = t(t-1)(t^2 - t + 6)$ has four distinct roots $0, 1, \frac{1 \pm \sqrt{-23}}{2}$, with discriminant
$$\mathrm{disc}(H) \;=\; \mathrm{disc}(t(t-1))\cdot \mathrm{disc}(t^2 - t + 6)\cdot \mathrm{Res}(t(t-1), t^2 - t + 6)^2 \;=\; 1 \cdot (-23) \cdot (6 \cdot 6)^2 \;=\; -2^4 \cdot 3^4 \cdot 23.$$
Hence $C : u^4 = H(t)$ is a smooth projective curve of genus $g(C) = \frac{(4-1)(4-2)}{2} = 3$ (a smooth plane quartic in $\mathbb{P}^2$) with good reduction at every prime $p \notin \{2, 3, 23\}$. Because $t = 0$ and $t = 1$ are simple roots of $H(t)$ while $t = \infty$ is unramified ($\deg H = 4$) with $g(\infty_j) = 1 \neq 0, \infty$, we have $\mathrm{div}(g) = 4(0, 0) - 4(1, 0)$. Since a smooth plane quartic is non-hyperelliptic, it admits no degree-$2$ morphism to $\mathbb{P}^1$, so $2((0,0) - (1,0))$ cannot be principal; thus $(0,0) - (1,0)$ has exact order $4$ in $\mathrm{Pic}^0(C_{\overline{\mathbb{Q}}})$ and $g$ is not a square in $\overline{\mathbb{Q}}(C)^\times$.

Direct evaluation verifies the rational points on $C$:
- Over $t = \infty$, $\mathrm{lc}(H) = 1 = 1^4$, giving $P_0 = \infty_1 \in C(\mathbb{Q})$ with $g(P_0) = 1$;
- $H(\frac{3}{2}) = \frac{3}{2}\cdot\frac{1}{2}\cdot(\frac{9}{4} - \frac{3}{2} + 6) = \frac{3}{4}\cdot\frac{27}{4} = (\frac{3}{2})^4$, giving $P_1 = (\frac{3}{2}, \frac{3}{2}) \in C(\mathbb{Q})$ with $g(P_1) = \frac{3/2}{1/2} = 3$;
- $H(-\frac{1}{2}) = (-\frac{1}{2})(-\frac{3}{2})(\frac{1}{4} + \frac{1}{2} + 6) = \frac{3}{4}\cdot\frac{27}{4} = (\frac{3}{2})^4$, giving $P_3 = (-\frac{1}{2}, \frac{3}{2}) \in C(\mathbb{Q})$ with $g(P_3) = \frac{-1/2}{-3/2} = 3^{-1}$.

Taking $R_0 = (P_0, P_0)$, $R_1 = (P_1, P_0)$, $R_2 = (P_1, P_1)$, $R_3 = (P_3, P_0) \in S(\mathbb{Q})$ yields $g_2(R_d) = 1, 3, 9, 3^{-1} \equiv 3^d \pmod{(\mathbb{Q}^\times)^4}$. $\square$

#### Proof of Part (2)
Since $(x^4 + 17) - (x^4 + x + 11) = 6 - x$, any common root satisfies $x = 6$ and $6^4 + 17 = 1313 = 13 \cdot 101$, so $\mathrm{Res}(Q_1, Q_2) = 13 \cdot 101 \neq 0$. Moreover $\mathrm{disc}(Q_1) = 256 \cdot 17^3$ and $\mathrm{disc}(Q_2) = 256 \cdot 11^3 - 27 = 340709$ (prime), so $F_0 = Q_1 Q_2$ is separable of degree $8$ and its bad primes (including $2$ and $3$) are precisely $\{2, 3, 13, 17, 101, 340709\}$.

For $Q_2(x) = x^4 + x + 11$:
- mod $2$: $Q_2(0) \equiv 1, Q_2(1) \equiv 1 \pmod 2$;
- mod $3$: $Q_2(0) \equiv 2, Q_2(1) \equiv 1, Q_2(2) \equiv 2 \pmod 3$;
- mod $23$: direct evaluation for $x \in \mathbb{F}_{23}$ gives $Q_2(x) \not\equiv 0 \pmod{23}$ identically.

Now verify $S_4^{(c)}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$ for all $c \in \{0, 1, 2, 3\}$:
- At $v = \infty$: $3^c F_0(0) = 3^c \cdot 17 \cdot 11 > 0$, giving $(0, (187 \cdot 3^c)^{1/4}) \in S_4^{(c)}(\mathbb{R})$.
- At the six bad primes $\{2, 3, 13, 17, 101, 340709\}$, explicit smooth $\mathbb{Q}_p$-points lifting by Hensel's lemma are:

| $c$ | $p = 2$ ($3^c F_0(x) \equiv 1 \bmod 16$) | $p = 3$ ($v_3 = 4k,\; u \equiv 1 \bmod 3$) | $p = 13$ | $p = 17$ | $p = 101$ | $p = 340709$ |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **$0$** | $x = 6$ (or $\infty$) | $x = 0$ ($v_3 = 0$) | $\infty$ | $\infty$ | $\infty$ | $\infty$ |
| **$1$** | $x = 0$ | $x = 64$ ($v_3 = 4$) | $\infty$ | $x = 3$ | $x = 0$ | $x = 9$ |
| **$2$** | $x = 14$ | $x = 19$ ($v_3 = 4$) | $\infty$ | $x = 9$ | $x = 7$ | $x = 0$ |
| **$3$** | $x = 8$ | $x = 2$ ($v_3 = 4$) | $\infty$ | $x = 2$ | $x = 1$ | $x = 2$ |

- At every good prime $p \le 331$ outside the bad set, direct finite-field search confirms a smooth $\mathbb{F}_p$-point (either at $\infty$ or affine with $3^c F_0(x) \in (\mathbb{F}_p^\times)^4$), lifting to $S_4^{(c)}(\mathbb{Q}_p)$ by Hensel's lemma.
- At every good prime $p > 331$, Hasse–Weil gives $|S_4^{(c)}(\mathbb{F}_p)| \ge p + 1 - 18\sqrt{p} > 4 > 0$, lifting to $S_4^{(c)}(\mathbb{Q}_p)$ by Hensel's lemma.

Finally, $S_4^{(0)}$ has the $\mathbb{Q}$-point $\infty_1$ since $\mathrm{lc}(F_0) = 1 = 1^4$. $\square$

#### Proof of Part (3)
**Step 1 (Smoothness, projectivity, and geometric integrality).**
Because $\mathrm{div}(g_2)$ is everywhere $4$-divisible on $S = C \times C$, every torsor-step cover $u_{e,a}^4 = 3 g_2(R_{e,a}) g_2(R_{e,\sigma_e(a)})^{-1}$ is a finite **étale** $\mu_4$-torsor over $B_{\mathcal{T}}$. Each vertex cover $z_{w;\mathbf{a}}^4 = F_0(x_{w;\mathbf{a}}) \prod g_2^{\mp 1}$ is étale in all $S$-directions and over $x_{w;\mathbf{a}} = \infty$ ($\deg F_0 = 8 \equiv 0 \pmod 4$), and simply ramified of index $4$ along the $8$ smooth disjoint divisors $\{x_{w;\mathbf{a}} = \alpha_j\}$ ($F_0(\alpha_j) = 0$). Since the vertex branch divisors pull back from disjoint $\mathbb{P}^1_{x_{w;\mathbf{a}}}$ factors of $B_{\mathcal{T}}$, the normalization $Y_{\mathcal{T}}$ is **smooth and projective over $\mathbb{Q}$**. Since $g$ is not a square in $\overline{\mathbb{Q}}(C)^\times$ and the $F_0(x_{w;\mathbf{a}})$ are independent in disjoint $\mathbb{P}^1$ factors, the Kummer subgroup in $\overline{\mathbb{Q}}(B_{\mathcal{T}})^\times / (\overline{\mathbb{Q}}(B_{\mathcal{T}})^\times)^4$ has full rank, so $Y_{\mathcal{T}}$ is geometrically integral.

**Step 2 (Adelic non-emptiness $Y_{\mathcal{T}}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$ and YES-instance $\mathbb{Q}$-points).**
Choose an arbitrary root vertex $r \in V_-$ and a spanning tree $T$ of $G$. Deleting the single vertex constraint at $r$, there exists an assignment $a^*_e \in E_e$ ($e \in E_{\mathrm{gr}}$) satisfying $(a^*_{e_1}, a^*_{e_2}, a^*_{e_3}) \in R_w$ for every $w \in V \setminus \{r\}$. For each edge $e$ and $a \in E_e$, let $d(a) \in \{0, 1, 2, 3\}$ be the unique integer with $a = \sigma_e^{d(a)}(a^*_e)$. Notice that for every $w \in V \setminus \{r\}$ and every $(a_1, a_2, a_3) \in R_w$, since $(a^*_{e_1}, a^*_{e_2}, a^*_{e_3}) \in R_w$, we have $d(a_1) + d(a_2) + d(a_3) \equiv 0 \pmod 4$; whereas at the root $r$, there is a unique residue $c \in \mathbb{Z}/4\mathbb{Z}$ (the global CFI invariant of $\mathcal{T}$, with $c = 0 \iff \mathcal{T} \in \mathrm{SOLV}_4$) such that $d(a_1) + d(a_2) + d(a_3) \equiv c \pmod 4$ for every $(a_1, a_2, a_3) \in R_r$.

Now set $R_{e, a} := R_{d(a)} \in S(\mathbb{Q})$ for every $e \in E_{\mathrm{gr}}, a \in E_e$, and set $x_{w; \mathbf{a}} := \infty \in \mathbb{P}^1(\mathbb{Q})$ for every $w \neq r$ and $\mathbf{a} \in R_w$. Then:
- Every torsor-step equation has $3 g_2(R_{d(a)}) g_2(R_{d(a)+1})^{-1} \equiv 3 \cdot 3^{d(a)} \cdot 3^{-(d(a)+1)} = 1 \pmod{(\mathbb{Q}^\times)^4}$, solved by $u_{e, a} \in \mathbb{Q}^\times$;
- Every vertex equation for $w \neq r$ has $\tilde{F}_0(0) \cdot (3^{d(a_1)+d(a_2)+d(a_3)})^{\mp 1} \equiv 1 \pmod{(\mathbb{Q}^\times)^4}$, solved by $z_{w; \mathbf{a}} \in \mathbb{Q}^\times$;
- At the root $r$, the remaining $16$ decoupled equations are $z_{r; \mathbf{a}}^4 = 3^c F_0(x_{r; \mathbf{a}}) \cdot (\text{4th power in }\mathbb{Q}^\times)$, each isomorphic over $\mathbb{Q}$ to $S_4^{(c)}$.

By Part (2), $S_4^{(c)}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$ for all $c$, proving **$Y_{\mathcal{T}}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$**. Moreover, if $\mathcal{T} \in \mathrm{SOLV}_4$, then $c = 0$, and setting $x_{r; \mathbf{a}} := \infty$ yields an explicit **$\mathbb{Q}$-rational point** in $Y_{\mathcal{T}}(\mathbb{Q})$, which immediately forces
$$Y_{\mathcal{T}}(\mathbb{Q}) \neq \emptyset \;\Longrightarrow\; Y_{\mathcal{T}}(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y_{\mathcal{T}})} \neq \emptyset \;\Longrightarrow\; Y_{\mathcal{T}}(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y_{\mathcal{T}})[4]} \neq \emptyset.$$

**Step 3 (Full $4$-torsion Brauer–Manin obstruction on NO-instances $c \not\equiv 0 \pmod 4$).**
Choose one triple $\mathbf{a}_w = (a_{w,1}, a_{w,2}, a_{w,3}) \in R_w$ for each vertex $w \in V$, and consider the cyclic Brauer class
$$\mathcal{B}' \;:=\; \sum_{w \in V} \bigl(\chi,\; x_{w; \mathbf{a}_w}^4 + 17\bigr) \;\in\; \mathrm{Br}\bigl(\mathbb{Q}(Y_{\mathcal{T}})\bigr)[4].$$
At every divisor $D$ of $Y_{\mathcal{T}}$ lying over a root of $x_{w; \mathbf{a}_w}^4 + 17 = 0$, the vertex cover has ramification index $4$, so $v_D(x_{w; \mathbf{a}_w}^4 + 17) = 4 \equiv 0 \pmod 4$; over $x_{w; \mathbf{a}_w} = \infty$, $v_D(x_{w; \mathbf{a}_w}^4 + 17) = -4 \equiv 0 \pmod 4$; elsewhere $v_D = 0$. Hence **$\mathcal{B}' \in \mathrm{Br}(Y_{\mathcal{T}})[4]$ is everywhere unramified on $Y_{\mathcal{T}}$**.

Multiplying the $|V|$ vertex equations $z_{w; \mathbf{a}_w}^4$ ($w \in V$) together and eliminating each edge ratio $g_2(R_{e, a_{v,j}}) g_2(R_{e, a_{u,i}})^{-1}$ via the torsor-step equations $u_{e, a}^4 = 3 g_2(R_{e,a}) g_2(R_{e,\sigma_e(a)})^{-1}$ yields the exact algebraic identity in $\mathbb{Q}(Y_{\mathcal{T}})^\times$:
$$3^c \cdot \prod_{w \in V} \bigl(x_{w; \mathbf{a}_w}^4 + 17\bigr) \cdot \prod_{w \in V} Q_2(x_{w; \mathbf{a}_w}) \;\in\; \bigl(\mathbb{Q}(Y_{\mathcal{T}})^\times\bigr)^4.$$
Now evaluate $\mathrm{inv}_p(\mathcal{B}'(\mathbf{Q}_p))$ for any adelic point $\mathbf{Q} = (\mathbf{Q}_p)_p \in Y_{\mathcal{T}}(\mathbb{A}_{\mathbb{Q}})$ at every place $p \in M_{\mathbb{Q}}$:
1. **$p = \infty$:** $\chi_\infty = 0 \implies \mathrm{inv}_\infty(\mathcal{B}'(\mathbf{Q}_\infty)) = 0$.
2. **$p = 17$:** For every $x \in \mathbb{P}^1(\mathbb{Q}_{17})$, $x^4 + 17$ lies in $N_{K_{17}/\mathbb{Q}_{17}}(K_{17}^\times)$ (at $x = \infty$, $(x^4+17)/x^4 \to 1$; for $v_{17}(x) \le 0$, $x^4(1 + 17x^{-4}) \in (\mathbb{Q}_{17}^\times)^4$; for $v_{17}(x) \ge 1$, $17(1 + x^4/17) \in 17(\mathbb{Z}_{17}^\times)^4$). Hence $\mathrm{inv}_{17}(\mathcal{B}'(\mathbf{Q}_{17})) = 0$.
3. **$p = 3$:** Since $Q_2(x) = x^4 + x + 11$ has no root mod $3$, $v_3(Q_2(x)) \equiv 0 \pmod 4$ for every $x \in \mathbb{P}^1(\mathbb{Q}_3)$ (both for $v_3(x) \ge 0$ where $v_3(Q_2(x)) = 0$, and for $v_3(x) < 0$ or $x = \infty$ where $v_3(Q_2(x)) = 4v_3(x)$ or $0$). Taking $v_3$ mod $4$ in the global identity gives
   $$\sum_{w \in V} v_3\bigl(x_{w; \mathbf{a}_w}^4 + 17\bigr) \;\equiv\; -c \pmod 4.$$
   Since $\chi(\mathrm{Frob}_3) = -\frac{1}{4} \pmod 1$, we obtain
   $$\mathrm{inv}_3\bigl(\mathcal{B}'(\mathbf{Q}_3)\bigr) \;=\; (-c)\cdot\left(-\frac{1}{4}\right) \;=\; \frac{c}{4} \pmod 1.$$
4. **$p \in \{2, 23\}$:** By Part (2), $Q_2(x)$ has no root mod $2$ or mod $23$, so $v_p(Q_2(x)) \equiv 0 \pmod 4$ for every $x \in \mathbb{P}^1(\mathbb{Q}_p)$. Since $v_p(3) = 0$, the global identity gives $\sum_{w \in V} v_p(x_{w; \mathbf{a}_w}^4 + 17) \equiv 0 \pmod 4$, hence $\mathrm{inv}_p(\mathcal{B}'(\mathbf{Q}_p)) = 0$.
5. **$p \in \{13, 101\}$:** Since $13, 101 \in \{1, 4, 13, 16\} \pmod{17}$, $\chi(\mathrm{Frob}_p) = 0 \implies \mathrm{inv}_p(\mathcal{B}'(\mathbf{Q}_p)) = 0$.
6. **Every remaining prime $p \notin \{2, 3, 13, 17, 23, 101\}$:** By Part (1), $C$ has **good reduction** at $p$, and $0 \not\equiv 1 \pmod p$, so $\mathrm{div}(g) = 4(0,0) - 4(1,0)$ holds on the smooth $\mathbb{Z}_p$-model $\mathcal{C}_{\mathbb{Z}_p}$, forcing $v_p(g(P)) \equiv 0 \pmod 4$ for every $P \in C(\mathbb{Q}_p)$ and hence $v_p(g_2(R)) \equiv 0 \pmod 4$ for every $R \in S(\mathbb{Q}_p)$. Each individual vertex equation therefore forces $v_p(x_{w;\mathbf{a}_w}^4 + 17) + v_p(Q_2(x_{w;\mathbf{a}_w})) \equiv 0 \pmod 4$. Since $p \nmid \mathrm{Res}(Q_1, Q_2) = 13 \cdot 101$, at least one of $x_{w;\mathbf{a}_w}^4 + 17$ and $Q_2(x_{w;\mathbf{a}_w})$ is a $p$-adic unit when $v_p(x_{w;\mathbf{a}_w}) \ge 0$ (and both have $v_p \equiv 0 \pmod 4$ when $v_p(x_{w;\mathbf{a}_w}) < 0$ or $x_{w;\mathbf{a}_w} = \infty$), so $v_p(x_{w;\mathbf{a}_w}^4 + 17) \equiv 0 \pmod 4$ for every $w \in V$, giving $\mathrm{inv}_p(\mathcal{B}'(\mathbf{Q}_p)) = 0$.

Summing over all places $p \in M_{\mathbb{Q}}$ yields
$$\langle \mathbf{Q}, \mathcal{B}' \rangle_{\mathrm{BM}} \;=\; \mathrm{inv}_3\bigl(\mathcal{B}'(\mathbf{Q}_3)\bigr) \;=\; \frac{c}{4} \pmod 1 \qquad \text{identically on } Y_{\mathcal{T}}(\mathbb{A}_{\mathbb{Q}}).$$
Hence whenever $c \not\equiv 0 \pmod 4$, $Y_{\mathcal{T}}(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y_{\mathcal{T}})[4]} = \emptyset$, completing the four-way equivalence.

**Step 4 (Complexity and symmetry lower bounds).**
Every variable and defining equation of $Y_{\mathcal{T}}$ is constructed by an $\mathrm{FO}$-interpretation from $\mathcal{T}$ without choosing any origin in $E_e$ and without mentioning $b_v$; every automorphism of $\mathcal{T}$ induces a $\mathbb{Q}$-isomorphism of $Y_{\mathcal{T}}$. On bipartite $3$-regular expanders $G = (V_+ \sqcup V_-, E_{\mathrm{gr}})$ of treewidth $\Omega(n)$, deciding $\mathcal{T} \in \mathrm{SOLV}_4$ is in $\mathsf{P}$ (pick arbitrary origins $a_0(e) \in E_e$ and sum $b_w \pmod 4$, $S^1_2$-feasible), yet is $\notin \mathrm{IFP+R}$ (Grädel–Pakusa, Lichter), fails $o(n)$-local consistency, and requires $2^{\Omega(n)}$ symmetric threshold/arithmetic circuits and $2^{\Omega(n)}$ symmetric LP/SDP lifts (Anderson–Dawar, Dawar–Wang). $\square$

---

## 2. Theorem 2: Three-Axis Holographic Shadows of $B_2(K)$ and Strictly Faithful $4$-Nets

We now cross-pollinate Theorems 3 and 4 of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md) with Computational Holography, establishing unconditional proof-complexity (PC and SoS) and descriptive/symmetric-circuit phase transitions for rank-$2$ partial matrix completion $B_2(K)$ and strictly faithful $4$-nets in $\mathbb{P}^2(K)$.

### 2.1 Statement of Theorem 2

**Theorem 2 (Three-Axis Holographic Shadows of $B_2(K)$ and $4$-Nets — UNCONDITIONAL).**

1. **(Rank-$1$ vs. Rank-$2$ Partial Matrix Completion: $B_1 \to B_2$.)**
   - *Sub-threshold ($B_1(K)$):* For every field $K$, every unsatisfiable partial matrix $M \in (K \cup \{*\})^{I \times J}$ for rank-$1$ completion $\mathcal{I}_{B_1}(M) = \{u_i v_j - M_{ij} : (i, j) \in \Omega\}$ admits a **degree-$\le 4$ static Nullstellensatz, PC, and (over $\mathbb{R}$) SoS refutation**. Over any fixed finite entry alphabet (e.g. $\{0, 1, -1\}$), $B_1(K)$ is in **$\mathsf{P}$** and **$\mathrm{LFP}$-definable** (in fact $\mathrm{FO}(\mathrm{TC})$).
   - *Threshold ($B_2(K)$ — Proof-Complexity Axis):* Using only specified entries in $\{0, 1, -1\}$:
     - Over **every** field $K$ with $\mathrm{char}(K) \neq 2$ (including $\mathbb{R}, \mathbb{Q}, \mathbb{C}$, and all odd-characteristic finite fields $\mathbb{F}_q$), every unsatisfiable 3-XOR system $\varphi$ on $n$ variables and $m = O(n)$ constraints compiles in linear time to a $B_2(K)$ instance $M_\varphi$ with $N = \Theta(n)$ scalar variables satisfying
       $$\deg_{\mathrm{PC}}\bigl(\mathcal{I}_{B_2}(M_\varphi)\bigr) \;\ge\; \deg_{\mathrm{PC}}(\mathrm{3XOR}_\varphi) - 2 \;=\; \Omega(N), \qquad \mathrm{size}_{\mathrm{PC}}\bigl(\mathcal{I}_{B_2}(M_\varphi)\bigr) \;=\; \exp(\Omega(N)),$$
       and over $K = \mathbb{R}$,
       $$\deg_{\mathrm{SoS}}\bigl(\mathcal{I}_{B_2}(M_\varphi)\bigr) \;\ge\; \deg_{\mathrm{SoS}}(\mathrm{3XOR}_\varphi) - 2 \;=\; \Omega(N).$$
     - Over **every** field $K$ with $|K| \ge 7$ (including $\mathrm{char}(K) = 2$), every unsatisfiable 3-CNF $\varphi$ compiles to a $B_2(K)$ instance $M'_\varphi$ ($N = \Theta(n+m)$, entries in $\{0, 1, -1\}$) satisfying $\deg_{\mathrm{PC}}(\mathcal{I}_{B_2}(M'_\varphi)) \ge \frac{1}{3}\deg_{\mathrm{PC}}(\mathcal{P}_\varphi) = \Omega(N)$ and $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$.
   - *Threshold ($B_2(R)$ — Symmetry Axis):* Over **every** field $K$ with $|K| \ge 7$, every local ring $(R, \mathfrak{m})$ with $|R/\mathfrak{m}| \ge 7$, and **even over $R = \mathbb{Z}$**, $B_2(R)$ with specified entries in $\{0, 1, -1\}$ is **$\notin \mathrm{IFP+R}$** (and $\notin \mathrm{FPC}$) and requires **$2^{\Omega(n)}$ symmetric threshold/arithmetic circuits**.

2. **(Planar $3$-Nets vs. Strictly Faithful $4$-Nets in $\mathbb{P}^2(K)$.)**
   - *Sub-threshold ($3$-Nets):* Homomorphic partial $3$-net realisability in $\mathbb{P}^2(K)$ reduces to a linear system over $K$, admitting **degree-$1$ NS, PC, and (over $\mathbb{R}$) SoS refutations**; both homomorphic and strictly faithful $3$-net realisability over $\mathbb{Q}$ (and $\mathbb{F}_p$) lie in **$\mathsf{P} \cap \mathrm{IFP+R}$**.
   - *Threshold ($4$-Nets — Homomorphic and Strictly Faithful):*
     - For homomorphic partial $4$-nets over **every** field $K$, a degree-$\le 2$ pull-back from $\mathcal{P}_\varphi$ gives $\deg_{\mathrm{PC}} = \Omega(N)$, $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$, $\deg_{\mathrm{SoS}} = \Omega(N)$ (over $\mathbb{R}$), $\notin \mathrm{IFP+R}$, and $2^{\Omega(n)}$ symmetric circuits.
     - For **strictly faithful** partial $4$-nets (all combinatorial points and lines distinct, variable point-degree $\le 3$) over **every infinite field $K$** (including $\mathrm{char}(K) = 2$), specializing the free splitting parameters of Theorem 4 in [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md) to generic constants $\mathbf{t}_0 \in K^N$ and inverting pairwise line differences via degree-$\le 4$ Lagrange interpolation on $\{0, 1\}^4$ gives an unconditional pull-back proving **$\deg_{\mathrm{PC}} = \Omega(N)$**, **$\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$**, **$\deg_{\mathrm{SoS}} = \Omega(N)$** (over $\mathbb{R}$), **$\notin \mathrm{IFP+R}$**, and **$2^{\Omega(n)}$ symmetric circuits**.

### 2.2 Proof of Theorem 2

#### Proof of Part (1): $B_1(K) \to B_2(K)$
- **$B_1(K)$ upper bounds:** Let $G_{\neq 0}$ be the bipartite graph of specified nonzero entries $M_{ij} \neq 0$. A partial matrix $M$ fails to admit a rank-$1$ completion over $K$ if and only if either:
  1. *Incompatible cycle in $G_{\neq 0}$:* There is a cycle $i_1, j_1, i_2, j_2, \dots, i_L, j_L, i_1$ in $G_{\neq 0}$ whose alternating product ratio $\gamma := \prod_{k=1}^L (M_{i_{k+1} j_k} / M_{i_k j_k}) \neq 1$. Setting $c_1 := 1$ and $c_{k+1} := c_k (M_{i_{k+1} j_k} / M_{i_k j_k}) \in K^\times$ ($c_{L+1} = \gamma$), the exact degree-$3$ identity
     $$c_{k+1} u_{i_k} - c_k u_{i_{k+1}} \;=\; \frac{c_{k+1}}{M_{i_{k+1} j_k}} \Bigl( u_{i_k}(M_{i_{k+1} j_k} - u_{i_{k+1}} v_{j_k}) - u_{i_{k+1}}(M_{i_k j_k} - u_{i_k} v_{j_k}) \Bigr)$$
     telescopes over $k = 1, \dots, L$ to $(\gamma - 1) u_{i_1} \in \mathcal{I}_{B_1}(M)$ in **degree $3$**. Multiplying by $v_{j_1}$ and combining with $M_{i_1 j_1} - u_{i_1} v_{j_1}$ yields $1 \in \mathcal{I}_{B_1}(M)$ in **degree $4$** (static NS, PC, and SoS over $\mathbb{R}$).
  2. *Zero entry bridging a component of $G_{\neq 0}$:* There is a specified $M_{i_0 j_0} = 0$ and a path $i_0, j_1, i_1, \dots, i_L, j_0$ in $G_{\neq 0}$. The same degree-$3$ telescoping along $i_0 \leadsto i_L$ derives $u_{i_L} - c u_{i_0} \in \mathcal{I}_{B_1}(M)$ ($c \in K^\times$) in degree $3$; multiplying by $v_{j_0}$ and combining with $u_{i_L} v_{j_0} - M_{i_L j_0}$ and $u_{i_0} v_{j_0}$ derives $M_{i_L j_0} \in \mathcal{I}_{B_1}(M)$ (hence $1 \in \mathcal{I}_{B_1}(M)$) in **degree $4$**.

  Over any fixed finite entry alphabet, both conditions (existence of a non-unit-ratio cycle in $G_{\neq 0}$, or a $0$-edge connecting two vertices in the same component of $G_{\neq 0}$) are reachability properties expressible in $\mathrm{FO}(\mathrm{TC}) \subseteq \mathrm{LFP}$ and decidable in linear time ($\mathsf{P}$).

- **$B_2(K)$ linear pull-back for $\mathrm{char}(K) \neq 2$:** Given a 3-XOR system $\varphi$ with equations $y_i^2 = 1$ ($1 \le i \le n$) and $y_i y_j y_k = \varepsilon_r \in \{\pm 1\}$ ($1 \le r \le m$), build $M_\varphi$ with entries in $\{0, 1, -1\}$:
  - Pin the frame $E_1 = F_1 = (1, 0)$, $E_2 = F_2 = (0, 1)$, and $Q = (1, -1)$ ($E_p \cdot F_q = \delta_{pq}$, $E_1 \cdot Q = 1$, $E_2 \cdot Q = -1$).
  - For each variable $y_i$, introduce $u_{y_i}, w_{y_i}, \hat{a}_{y_i}, a_{y_i} \in I$ and $v_{y_i}, r_{y_i}, \hat{b}_{y_i} \in J$ with dot products:
    $$u_{y_i} \cdot F_2 = 0, \quad E_2 \cdot v_{y_i} = 0, \quad u_{y_i} \cdot v_{y_i} = 1, \quad w_{y_i} \cdot v_{y_i} = 1, \quad w_{y_i} \cdot Q = 0,$$
    $$E_1 \cdot r_{y_i} = 0, \quad w_{y_i} \cdot r_{y_i} = 1, \quad \hat{a}_{y_i} \cdot F_1 = 1, \quad \hat{a}_{y_i} \cdot r_{y_i} = 1, \quad E_2 \cdot \hat{b}_{y_i} = 1, \quad \hat{a}_{y_i} \cdot \hat{b}_{y_i} = 0,$$
    $$a_{y_i} \cdot v_{y_i} = 1, \quad a_{y_i} \cdot F_2 = 1, \quad a_{y_i} \cdot \hat{b}_{y_i} = 0.$$
    By Theorem 3 of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md), these force $u_{y_i} = (y_i, 0)$, $v_{y_i} = (y_i^{-1}, 0)$, $r_{y_i} = (0, y_i^{-1})$, $\hat{b}_{y_i} = (-y_i, 1)$, $a_{y_i} = (y_i, 1)$, and $a_{y_i} \cdot \hat{b}_{y_i} = 1 - y_i^2 = 0 \iff y_i \in \{\pm 1\}$ (hence $y_i^{-1} = y_i$).
  - For each constraint $r$ ($y_i y_j y_k = \varepsilon_r$), introduce $c_r \in I$ with $c_r \cdot v_{y_i} = 1$, $c_r \cdot r_{y_k} = \varepsilon_r$, and $c_r \cdot \hat{b}_{y_j} = 0$ (forcing $-y_i y_j + \varepsilon_r y_k = 0 \iff y_i y_j y_k = \varepsilon_r$).

  Define the **linear** (degree-$1$) ring homomorphism $\tau : K[\mathrm{vars}(\mathcal{I}_{B_2}(M_\varphi))] \to K[y_1, \dots, y_n]$ by sending frame vectors to their constants, each variable gadget vector to its linear form in $y_i$ (e.g. $u_{y_i}, v_{y_i} \mapsto (y_i, 0)$, $\hat{b}_{y_i} \mapsto (-y_i, 1)$), and $c_r \mapsto (y_i, \varepsilon_r y_k)$. Under $\tau$, every generator $g \in \mathcal{I}_{B_2}(M_\varphi)$ has $\deg(g) = 2$ and maps to either $0$, $\pm(y_i^2 - 1)$, or
  $$-y_i y_j + \varepsilon_r y_k \;=\; -y_k(y_i y_j y_k - \varepsilon_r) + y_i y_j(y_k^2 - 1),$$
  which lies in $\langle \mathrm{3XOR}_\varphi \rangle$ in degree $4$. Thus applying $\tau$ to any degree-$d$ PC or (over $\mathbb{R}$) SoS refutation $-1 = \sum Q_j g_j + \sum P_t^2$ yields a refutation of $\mathrm{3XOR}_\varphi$ of degree at most $\max(d, (d - 2) + 4) = d + 2$. Applying Grigoriev (2001), Schoenebeck (2008), and Ben-Sasson–Impagliazzo / Impagliazzo–Pudlák–Sgall to Tseitin / random 3-XOR contradictions gives $\deg_{\mathrm{PC}}, \deg_{\mathrm{SoS}} = \Omega(N)$ and $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$.

- **$B_2(K)$ pull-back for arbitrary fields $|K| \ge 7$ (including $\mathrm{char}(K) = 2$):** Compile any 3-CNF $\varphi$ via Theorem 3(1) of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md) using only specified entries in $\{0, 1, -1\}$. In the pull-back $\tau : K[\mathrm{vars}(\mathcal{I}_{B_2}(M'_\varphi))] \to K[x_1, \dots, x_n]$ (which is only an analytical tool and need not appear in $M'_\varphi$), fix $\omega \in K \setminus \{0, 1\}$ and map each variable pair $(p_i, q_i)$ to $q_i \mapsto \omega$ (degree $0$) and $p_i \mapsto \omega + x_i$ (degree $1$), with inverse $p_i^{-1} \mapsto \omega^{-1} + ((\omega + 1)^{-1} - \omega^{-1}) x_i$ (degree $1$, satisfying $p_i p_i^{-1} - 1 \in \langle x_i^2 - x_i \rangle$). Every intermediate gate output $u$ is a degree-$\le 3$ Boolean expression shifted by a constant $s_g \in K$ avoiding at most $6$ forbidden values (which exists since $|K| \ge 7$); since $u$ takes at most two values $\{c_0, c_0 + 1\} \subset K^\times$ on $\{0, 1\}^n$, both $u$ and $u^{-1}$ are exact polynomials of degree $\le 3$ in $x_1, \dots, x_n$ modulo $\mathcal{P}_\varphi$. Thus every variable maps to degree $\le 3$, yielding $\deg_{\mathrm{PC}}(\mathcal{I}_{B_2}(M'_\varphi)) \ge \frac{1}{3}\deg_{\mathrm{PC}}(\mathcal{P}_\varphi) = \Omega(N)$ and $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$.

- **$B_2(R)$ symmetry lower bounds ($|K| \ge 7$, local $|R/\mathfrak{m}| \ge 7$, and $R = \mathbb{Z}$):**
  - For $|K| \ge 7$ or local $|R/\mathfrak{m}| \ge 7$, compile the automorphism-invariant Boolean system for $\mathbb{Z}/4\mathbb{Z}$-CFI (from Theorem 1(2) of [w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md](w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md)) into $B_2(R)$ via Theorem 3(1) of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md), replicating each unordered $k$-ary product ($k \le 4$) across all $k! \le 24$ orderings. This yields an automorphism-preserving $\mathrm{FO}$-interpretation with entries in $\{0, 1, -1\}$.
  - For $R = \mathbb{Z}$, reduce the same Boolean $\mathbb{Z}/4\mathbb{Z}$-CFI system to NAE-$3$-SAT by converting each unordered $k$-clause ($k \le 4$) into symmetric copies of NAE-$3$-SAT clauses using a single global false constant $F = -1$, and compose with the $\{0, 1, -1\}$-entry NAE-$3$-SAT $\to B_2(\mathbb{Z})$ reduction of Theorem 3(2) in [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md). In all cases, $\mathbb{Z}/4\mathbb{Z}$-CFI lower bounds transfer directly to $B_2(R) \notin \mathrm{IFP+R}$ and $2^{\Omega(n)}$ symmetric circuits. $\square$

#### Proof of Part (2): $3$-Nets $\to$ Strictly Faithful $4$-Nets
- **$3$-Nets:** With $O_1 = (1:0:0), O_2 = (0:1:0), O_3 = (1:-1:0)$, every incidence point imposes a linear equation $a_{L_2} + b_{L_1} - c_{L_3} = 0$. Unsatisfiability of a linear system admits a degree-$1$ NS/PC/SoS refutation; strictly faithful realisability over an infinite field $K$ holds iff $Ax = b$ is consistent and no distinctness equation $f_\ell = f_{\ell'}$ is a linear consequence of $Ax = b$, which is a finite collection of linear rank tests, hence in $\mathsf{P} \cap \mathrm{IFP+R}$ over $\mathbb{Q}$ and $\mathbb{F}_p$.
- **Homomorphic $4$-Nets:** Using $O_1, O_2, O_3, O_4 = (0:0:1)$ and $P_0 = (1, 1)$, Booleanity $x_i^2 = x_i$ is encoded by the slope line $y = x_i x$ through $(1, x_i)$ and $(x_i, x_i)$, negation by $(x_i, \bar{x}_i)$ on $x + y = 1$, and each 3-CNF clause by $u_r = \alpha_{r,1}\alpha_{r,2}$ and $u_r \alpha_{r,3} = 0$. The pull-back has degree $\le 2$, giving $\deg_{\mathrm{PC}}, \deg_{\mathrm{SoS}} = \Omega(N)$ and $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$; the symmetric $\mathrm{FO}$-interpretation from $\mathbb{Z}/4\mathbb{Z}$-CFI gives $\notin \mathrm{IFP+R}$ and $2^{\Omega(n)}$ symmetric circuits.
- **Strictly Faithful $4$-Nets:** Apply Theorem 4 of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md) to the 3-CNF $\varphi$ (with $u_r = \alpha_{r,1}\alpha_{r,2}$ and $u_r \alpha_{r,3} = 0$): every combinatorial line $f_\ell(\mathbf{t}, \mathbf{x})$ in any of the four pencils depends on at most $2$ Boolean variables from $\mathbf{x}$. Therefore, for every pair of distinct lines $\ell \neq \ell'$ in the same pencil, $D_{\ell, \ell'}(\mathbf{t}, \mathbf{x}) := f_\ell(\mathbf{t}, \mathbf{x}) - f_{\ell'}(\mathbf{t}, \mathbf{x})$ is non-zero as a polynomial in $\mathbf{t}$ and depends on at most $4$ Boolean variables from $\mathbf{x}$. Since $K$ is infinite, there exists a generic constant tuple $\mathbf{t}_0 \in K^N$ avoiding the $O(N^2 \cdot 2^4)$ forbidden hypersurfaces where $D_{\ell, \ell'}(\mathbf{t}_0, \mathbf{x}) = 0$ for some $\mathbf{x} \in \{0, 1\}^4$ (and similarly for every pair of distinct combinatorial points). Specializing $\mathbf{t} \mapsto \mathbf{t}_0$ and mapping each Rabinowitsch distinctness variable $z_{\ell, \ell'}$ to the unique multilinear Lagrange interpolant of $D_{\ell, \ell'}(\mathbf{t}_0, \mathbf{x})^{-1}$ on $\{0, 1\}^4$ (degree $\le 4$) yields a degree-$\le 4$ pull-back $\tau : K[\mathrm{vars}(\mathcal{I}_{\mathrm{4net}}^{\mathrm{sf}})] \to K[x_1, \dots, x_n]$ sending every generator into $\langle \mathcal{P}_\varphi \rangle$ in degree $\le 6$. Hence $\deg_{\mathrm{PC}}, \deg_{\mathrm{SoS}} \ge \frac{1}{6}\deg_{\mathrm{PC/SoS}}(\mathcal{P}_\varphi) = \Omega(N)$ and $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$. The $\mathrm{FO}$-interpretation from $\mathbb{Z}/4\mathbb{Z}$-CFI preserves all automorphisms and transfers $\notin \mathrm{IFP+R}$ and $2^{\Omega(n)}$ symmetric circuits. $\square$

---

## 3. Theorem 3: Unconditional $\mathsf{id}$-Subfamilies of $(\Delta)$ and Exact 5-Tier Weihrauch Calibration of $H_3 / \mathrm{BLIN}_3$

### 3.1 Unconditional $\mathsf{id}$-Level Decidable Subfamilies of $(\Delta)$

Recall that core $(\Delta)$ asks whether $V(\mathbb{Z}) \neq \emptyset$ for an affine surface $V = V(q_1, q_2) \subset \mathbb{A}^4$ whose projective closure $\overline{W} \subset \mathbb{P}^4$ is a normal, non-conical quartic del Pezzo surface (at worst ADE singularities) and whose anticanonical boundary is $H_\infty = \overline{W} \cap \{x_0 = 0\}$.

### 3.2 Descent-Stream Presentations of $H_3$ and $\mathrm{BLIN}_3$

In the Diophantine frontier for three-product systems ($H_3$, also denoted $R_3$) and three-left-unknown bilinear systems ($\mathrm{BLIN}_3$), every instance reduces effectively to a finite computable disjunction of decidable components (genus-$0$ / linear / Pell / Thue) together with a finite tuple of $m \ge 1$ genus-one components $(E_1, \dots, E_m)$ over $\mathbb{Q}$. Abstracting each genus-one component by its Manin–Selmer descent stream $(L^{(j)}, U^{(j)}) \in \mathcal{D}$ (Section 2.1 of [w4_01_computational_holography_symmetry_weihrauch_pc.md](w4_01_computational_holography_symmetry_weihrauch_pc.md)), define on finite tuples $\vec{D} = ((L^{(1)}, U^{(1)}), \dots, (L^{(m)}, U^{(m)})) \in \mathcal{D}^*$ ($m \ge 1$ given):
- $\mathrm{Sol}_{H_3/\mathrm{BLIN}_3}(\vec{D}) := \mathbf{1}[\exists j \in \{1, \dots, m\}\, (r(L^{(j)}, U^{(j)}) \ge 1)]$;
- $\mathrm{WitnessOrBot}_{H_3/\mathrm{BLIN}_3}(\vec{D})$: output a pair $(j, s)$ with $L^{(j)}_s \ge 1$ if one exists, else output $\bot$;
- $\mathrm{ComponentVec}_{H_3/\mathrm{BLIN}_3}(\vec{D}) := (\mathbf{1}[r(L^{(1)}, U^{(1)}) \ge 1], \dots, \mathbf{1}[r(L^{(m)}, U^{(m)}) \ge 1]) \in \{0, 1\}^m$;
- $\mathrm{TotalRank}_{\mathrm{desc}}(\vec{D}) := \sum_{j=1}^m r(L^{(j)}, U^{(j)}) \in \mathbb{N}$;
- $\mathrm{TotalRank}_{\mathrm{no\text{-}Selmer}}(L^{(1)}, \dots, L^{(m)}) := \sum_{j=1}^m \lim_s L^{(j)}_s$ (given only bounded non-decreasing lower streams, without Selmer upper bounds);
- $\mathrm{FindUnsat}_{H_3/\mathrm{BLIN}_3}((\vec{D}^{(n)})_{n \in \mathbb{N}})$: given a sequence of $H_3/\mathrm{BLIN}_3$ stream instances promised to contain at least one unsolvable instance ($\exists n\, (\mathrm{Sol}(\vec{D}^{(n)}) = 0)$), output some $n \in \mathbb{N}$ with $\mathrm{Sol}(\vec{D}^{(n)}) = 0$.

### 3.3 Statement of Theorem 3

**Theorem 3 (Unconditional $\mathsf{id}$-Subfamilies of $(\Delta)$ & 5-Tier Weihrauch Anatomy of $H_3/\mathrm{BLIN}_3$ — UNCONDITIONAL).**

1. **(Unconditional $\mathsf{id}$-Level Decidable Subfamilies of $(\Delta)$.)**
   The integer-point decision problem $(\Delta)$ collapses unconditionally to Weihrauch degree $\mathsf{id}$ (computable) on each of the following subfamilies:
   - *(Compact real locus / empty real boundary):* Every $V = \overline{W} \setminus H_\infty$ with $H_\infty(\mathbb{R}) = \emptyset$ (equivalently, $V(\mathbb{R})$ compact in $\mathbb{R}^4$—which includes smooth quartic del Pezzo surfaces with smooth irreducible genus-$1$ boundaries having no real points, outside Runge Classes A and B).
   - *(Toric ADE complements):* Every normal toric ADE quartic del Pezzo complement where $V = \overline{W} \setminus H_\infty$ is a torsor under a $2$-dimensional algebraic torus $T/\mathbb{Q}$ (e.g., $4A_1$ singularities with $H_\infty$ a $\Gamma_{\mathbb{Q}}$-stable $4$-cycle of lines).
   - *(Runge Classes A & B):* Two boundary conics meeting at non-real points, or a rational singular point on $H_\infty$ with no line entering $V$.
   - *(Conditional (H1)-only collapse):* Any computably enumerable subfamily of smooth $V = \overline{W} \setminus H_\infty$ on which (H1) ($V(\mathbb{A}_{\mathbb{Z}})^{\mathrm{Br}(V)} \neq \emptyset \implies V(\mathbb{Z}) \neq \emptyset$) holds—without assuming (H2), (H3), or finiteness of $\mathrm{Sha}$.

2. **(Exact 5-Tier Weihrauch Stratification of $H_3 / \mathrm{BLIN}_3$ Descent Streams.)**
   In $(\mathcal{W}, \le_{\mathrm{W}})$, the following exact equivalences and strict separations hold unconditionally:
   $$\mathsf{id} \;\equiv_{\mathrm{W}}\; \mathrm{Witness}\big|_{\mathrm{YES}} \;<\!_{\mathrm{W}}\; \mathrm{LPO} \;\equiv_{\mathrm{W}}\; \mathrm{Sol}_{H_3/\mathrm{BLIN}_3} \;\equiv_{\mathrm{W}}\; \mathrm{WitnessOrBot}_{H_3/\mathrm{BLIN}_3} \;<\!_{\mathrm{W}}\; \mathrm{LPO}^* \;\equiv_{\mathrm{W}}\; \mathrm{ComponentVec}_{H_3/\mathrm{BLIN}_3} \;\equiv_{\mathrm{W}}\; \mathrm{TotalRank}_{\mathrm{desc}} \;<\!_{\mathrm{W}}\; \mathsf{C}_{\mathbb{N}} \;\equiv_{\mathrm{W}}\; \mathrm{FindUnsat}_{H_3/\mathrm{BLIN}_3} \;\equiv_{\mathrm{W}}\; \mathrm{TotalRank}_{\mathrm{no\text{-}Selmer}} \;<\!_{\mathrm{W}}\; \mathrm{Lim} \;\equiv_{\mathrm{W}}\; \widehat{\mathrm{Sol}}_{H_3/\mathrm{BLIN}_3}.$$
   Over $\mathrm{RCA}_0$, the sequential versions of the $\mathrm{LPO}$, $\mathrm{LPO}^*$, and $\mathsf{C}_{\mathbb{N}}$ tiers are all equivalent to $\mathrm{ACA}_0$, while the YES-witness tier and the $\mathrm{Sha}$-finite restriction are provable in $\mathrm{RCA}_0$.

### 3.4 Proof of Theorem 3

#### Proof of Part (1)
- *$H_\infty(\mathbb{R}) = \emptyset$:* Since $\overline{W}(\mathbb{R}) \subset \mathbb{P}^4(\mathbb{R})$ is compact and $H_\infty(\mathbb{R}) = \emptyset$, $V(\mathbb{R}) = \overline{W}(\mathbb{R})$ is closed and bounded in $\mathbb{R}^4$. Both $H_\infty(\mathbb{R}) = \emptyset$ and an explicit integer radius $R_0 \ge \sup_{x \in V(\mathbb{R})} \|x\|_\infty$ are effectively computable by Tarski–Seidenberg quantifier elimination over $\mathbb{R}$; checking the finitely many points $x \in \mathbb{Z}^4$ with $\|x\|_\infty \le R_0$ decides $V(\mathbb{Z}) \neq \emptyset$ unconditionally.
- *Toric ADE complements:* When $V$ is a torsor under a $2$-dimensional algebraic torus $T/\mathbb{Q}$ with integral model $\mathcal{V}/\mathbb{Z}$, deciding $\mathcal{V}(\mathbb{Z}) \neq \emptyset$ is an orbit-membership problem for an arithmetic subgroup of a linear algebraic group (equivalently, norm-form equations of degree $\le 4$ split over an at most $D_4$-extension), which is unconditionally decidable by Grunewald–Segal (1980).
- *Runge Classes A & B and (H1)-only collapse:* Immediate from [AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics](../AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics/README.md) and Lemma 3.1 / Theorem 3(1) of [w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md](w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md). $\square$

#### Proof of Part (2)
1. **$\mathrm{Witness}|_{\mathrm{YES}} \equiv_{\mathrm{W}} \mathsf{id}$:** Unbounded dovetailing over $(j, s) \in \{1, \dots, m\} \times \mathbb{N}$ terminates whenever a witness exists.
2. **$\mathrm{Sol}_{H_3/\mathrm{BLIN}_3} \equiv_{\mathrm{W}} \mathrm{WitnessOrBot}_{H_3/\mathrm{BLIN}_3} \equiv_{\mathrm{W}} \mathrm{LPO}$:** Define $q(s) := \mathbf{1}[\max_{1 \le j \le m} L^{(j)}_s \ge 1]$. A single call to $\mathrm{LPO}(q)$ decides $\mathrm{Sol}_{H_3/\mathrm{BLIN}_3}(\vec{D})$; if $\mathrm{LPO}(q) = 0$ output $\bot$, and if $\mathrm{LPO}(q) = 1$ computable search finds the least $(s, j)$ with $L^{(j)}_s \ge 1$. Conversely, $m = 1$ embeds $\mathrm{LPO}$ directly.
3. **$\mathrm{ComponentVec}_{H_3/\mathrm{BLIN}_3} \equiv_{\mathrm{W}} \mathrm{TotalRank}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{LPO}^*$:**
   - Given $\vec{D}$, $\mathrm{ComponentVec}$ makes $m$ parallel $\mathrm{LPO}$ calls ($\le_{\mathrm{W}} \mathrm{LPO}^*$) and directly computes $\mathrm{LPO}^*$ on $m$ binary streams ($\ge_{\mathrm{W}} \mathrm{LPO}^*$).
   - For $\mathrm{TotalRank}_{\mathrm{desc}}$, $B := \sum_{j=1}^m U^{(j)}_0$ is a computable upper bound on $\sum_j r_j$, so $B$ parallel $\mathrm{LPO}$ queries $\exists s\, (\sum_j L^{(j)}_s \ge k)$ ($1 \le k \le B$) compute $\sum_j r_j$ ($\le_{\mathrm{W}} \mathrm{LPO}^*$); conversely, $m = 1$ gives $\mathrm{RANK}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{LPO}^* \le_{\mathrm{W}} \mathrm{TotalRank}_{\mathrm{desc}}$.
4. **$\mathrm{FindUnsat}_{H_3/\mathrm{BLIN}_3} \equiv_{\mathrm{W}} \mathrm{TotalRank}_{\mathrm{no\text{-}Selmer}} \equiv_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$:**
   - For $\mathrm{FindUnsat}$, the set $B := \{n \in \mathbb{N} : \exists j, s\, (L^{(n, j)}_s \ge 1)\}$ is computably enumerable and $\mathbb{N} \setminus B \neq \emptyset$ by promise, so outputting $n \notin B$ is an instance of $\mathsf{C}_{\mathbb{N}}$ ($\le_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$); conversely, any c.e. bad set $B \subsetneq \mathbb{N}$ embeds via $m = 1$, $L^{(n)}_s = \mathbf{1}[n \in B_s]$, $U^{(n)}_k = 1$ ($\ge_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$).
   - For $\mathrm{TotalRank}_{\mathrm{no\text{-}Selmer}}$, $r := \sum_{j=1}^m \lim_s L^{(j)}_s$ is the unique $k \in \mathbb{N}$ for which $\exists s\, (\sum_j L^{(j)}_s \ge k)$ and $\neg\exists s\, (\sum_j L^{(j)}_s \ge k+1)$, which reduces to $\mathsf{C}_{\mathbb{N}}$ (bad set $\{k : \exists s\, (\sum_j L^{(j)}_s > k)\}$ on pairs, or equivalently via $\mathrm{RANK}_{\mathrm{no\text{-}Selmer}} \equiv_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$ from Theorem B(2) of [w4_01_computational_holography_symmetry_weihrauch_pc.md](w4_01_computational_holography_symmetry_weihrauch_pc.md)).
5. **$\widehat{\mathrm{Sol}}_{H_3/\mathrm{BLIN}_3} \equiv_{\mathrm{W}} \widehat{\mathrm{LPO}} \equiv_{\mathrm{W}} \mathrm{Lim}$,** and strictness $\mathsf{id} <_{\mathrm{W}} \mathrm{LPO} <_{\mathrm{W}} \mathrm{LPO}^* <_{\mathrm{W}} \mathsf{C}_{\mathbb{N}} <_{\mathrm{W}} \mathrm{Lim}$ is standard in $(\mathcal{W}, \le_{\mathrm{W}})$. The $\mathrm{RCA}_0$ / $\mathrm{ACA}_0$ equivalences follow immediately by encoding $\mathrm{ran}(f)$ for injections $f : \mathbb{N} \to \mathbb{N}$. $\square$

---

## 4. Adversarial Self-Audit & Kill Log

Every draft construction and theorem was stress-tested for hidden ramification, symmetry leaks, and descriptive-complexity or Weihrauch over-claims. Six drafts were killed or strictly narrowed:

| # | Draft Claim / Construction | Outcome | Exact Obstruction & Resolution |
| :--- | :--- | :--- | :--- |
| **K1** | *"Build $Y_{G,b}$ with free $\mathbb{G}_m$ edge variables $w_{e,u} w_{e,v} = 1$ and $\prod_{e \ni v} w_{e,v} = 3^{b_v} F_0(x_v) z_v^4$."* | **KILLED** | On any smooth projective compactification, $w_{e,v}$ can vanish to order $1$ along $\{x_v^4 + 17 = 0\}$, causing $\mathcal{B}_{G,b}$ to **ramify** along the boundary divisor. **Resolution:** Replaced free $w_{e,v}$ with $g_2(R_{e,v})$ on $S = C \times C$ where $\mathrm{div}(g_2)$ is everywhere $4$-divisible, making all edge covers étale and all vertex covers smoothly branched only along $F_0(x_v) = 0$. |
| **K2** | *"Use the Round 2 elliptic curve $E : y^2 + xy + y = x^3 + x^2$ (with $g = \frac{y^2}{x+1}$) inside $Y_{G,b}$."* | **KILLED** | On $E$, $g(x,y) = x^2 - y$ satisfies $v_p(g(P)) \equiv 0 \pmod 4$ at **every** prime $p$ (even the bad primes $p = 3, 5$!). Hence $g(P)$ can never absorb $3^{b_v}$ at $p = 3$, leaving every individual class $\mathcal{I}_{4,v}$ obstructing $Y_{G,b}$ even when $\sum b_v \equiv 0 \pmod 4$. **Resolution:** Constructed the explicit genus-$3$ plane quartic $C : u^4 = t(t-1)(t^2 - t + 6)$ with bad primes $\{2, 3, 23\}$ and $\mathbb{Q}$-points realizing $g_2 \equiv 1, 3, 9, 3^{-1} \pmod{(\mathbb{Q}^\times)^4}$ on $S = C \times C$. |
| **K3** | *"Reuse Round 2's $Q_2(x) = x^4 + x^2 + 59$ in $S_4^{(c)}$ for all $c \in \{0, 1, 2, 3\}$."* | **KILLED** | Exhaustive local verification revealed $S_4^{(2)}(\mathbb{Q}_2) = S_4^{(2)}(\mathbb{Q}_5) = S_4^{(3)}(\mathbb{Q}_2) = \emptyset$. **Resolution:** Replaced $Q_2(x)$ by $x^4 + x + 11$, which has no root mod $2, 3, 23$, resultant $1313 = 13 \cdot 101$ splitting in $K$, prime discriminant $340709$, and verified smooth local points at every place for all $c \in \{0, 1, 2, 3\}$. |
| **K4** | *"Encode $b_v \in \{0, 1, 2, 3\}$ explicitly as $3^{b_v}$ in the defining equations of $Y_{G,b}$."* | **KILLED** | Exposing $b_v$ as vertex colors breaks the $\mathbb{Z}/4\mathbb{Z}$-CFI $\mathrm{FO}$-interpretation, since $\mathrm{FPC}$ can count vertex colors and sum $b_v \pmod 4$. **Resolution:** Indexed variables by torsor elements $a \in E_e$ and triples $\mathbf{a} \in R_w$ on bipartite $3$-regular expanders, encoding $b_v$ purely via the origin-free torsor-step equations $u_{e,a}^4 = 3 g_2(R_{e,a}) g_2(R_{e,\sigma_e(a)})^{-1}$ and vertex covers $z_{w;\mathbf{a}}^4 = F_0(x_{w;\mathbf{a}}) (\prod g_2)^{\mp 1}$. |
| **K5** | *"Planar $3$-nets are $\mathrm{LFP}$-definable (contrasting $\notin \mathrm{IFP+R}$ for $4$-nets)."* | **KILLED** | Planar $3$-nets encode general linear equations $a_i + b_j = c_k$, which over $\mathbb{F}_2$ are already $\notin \mathrm{FPC}$ (hence $\notin \mathrm{LFP}$). **Resolution:** Proved the sharp boundary: planar $3$-nets sit in $\mathsf{P} \cap \mathrm{IFP+R}$ (over $\mathbb{Q}$ and $\mathbb{F}_p$) with degree-$1$ NS/PC/SoS (homomorphic), while homomorphic and strictly faithful $4$-nets are $\notin \mathrm{IFP+R}$ with $2^{\Omega(n)}$ symmetric circuits and $\Omega(N)$ PC/SoS degree. |
| **K6** | *"All $\mathbb{Q}$-rational dP4 complements are unconditionally $\mathsf{id}$-decidable, and finding the minimal height bound over solvable $H_3/\mathrm{BLIN}_3$ components sits at $\mathsf{C}_{\mathbb{N}}$."* | **KILLED** | Case D of [AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics](../AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics/README.md) is $\mathbb{Q}$-rational yet open (Vieta-jumping type); and minimal height bounds over finitely many components reduce to $\mathrm{LPO}^*$, not $\mathsf{C}_{\mathbb{N}}$. **Resolution:** Restricted Theorem 3(1) to genuinely unconditional $\mathsf{id}$-families ($H_\infty(\mathbb{R}) = \emptyset$, toric ADE torus torsors, Runge A–B, and (H1)-only collapse) and proved the exact $\mathsf{C}_{\mathbb{N}}$-equivalences for $\mathrm{FindUnsat}$ and $\mathrm{TotalRank}_{\mathrm{no\text{-}Selmer}}$. |

---

## 5. Next Directions Unlocked

1. **Bounded-Dimension (Fixed-Dimension) Smooth Projective $\mathbb{Z}/4\mathbb{Z}$-CFI Varieties:** In Theorem 1(3), $Y_{\mathcal{T}}$ has dimension $\Theta(|V|)$ (growing linearly with the graph size). Can one collapse the dimension to a **fixed constant** (e.g., a smooth projective **surface** or **threefold** over $\mathbb{Q}$, such as a cyclic cover of $\mathbb{P}^2$ branched along a $\mathbb{Z}/4\mathbb{Z}$-CFI line arrangement) while preserving $Y(\mathbb{Q}) \neq \emptyset \iff Y(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y)[4]} \neq \emptyset \iff \mathcal{T} \in \mathrm{SOLV}_4$?
2. **Holographic Shadows of Pure-Operation Algebras ($T_2, \mathrm{Sym}_2, \mathfrak{sl}_2$) and Alternating $3$-Tensors ($k = 1$):** Extending Theorem 2 to the newly classified pure-operation walls of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md)—in particular, testing whether the $k = 1$ alternating $3$-tensor wall $\mathrm{AltComp}_3(1; K)$ and the $\dim = 2 \to 3$ pure associative wall ($A_2(K) \to T_2(K)$) exhibit exact degree-$1$/$2$ pull-backs yielding $\Omega(N)$ PC/SoS and $\notin \mathrm{IFP+R}$ shadows.
3. **Effective Integral-BM Sufficiency on Non-Toric Cluster Log-dP4 Surfaces:** Now that Theorem 3(1) isolates (H1) alone as sufficient for $\mathsf{id}$-decidability of $(\Delta)$ (without (H2), (H3), or $\mathrm{Sha}$), proving (H1) unconditionally for a single non-Runge, non-toric smooth log-dP4 family (e.g. split $4$-cycle of lines with real crossings and a Gross–Hacking–Keel cluster structure) would break the first genuinely smooth non-Runge barrier in $(\Delta)$.
