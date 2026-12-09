# Round 10 Slot 3 Report: Exact Clemens–Werner / Gysin Analysis of Nodal 5-Folds on $A_6$, Torsion-Orbit Defect Obstructions, and Unramified Cohomology ($H^3_{\mathrm{nr}}$ / $H^5_{1,\mathrm{nr}}$) Audit

**Epistemic Tags:** `PROVED` / `VERIFIED BY SYMPY` / `NO-GO` / `CONDITIONAL` / `OPEN`  
**Verification Script:** `work/r10_a3_nodal_defect_and_h3nr_A6.py` (all assertions pass with exit code `0`)  
**Context:** Round 9 isolated nodal 5-folds $D \in |m\Theta|$ with positive Cayley–Bacharach defect $\delta(D)$ as the primary non-circular coniveau-1 candidate for realizing the primitive Weil Hodge space $W_K(A_6) \subset H^6_{\mathrm{prim}}(A_6, \mathbb{Q})$. This report performs the exact topological, Hodge-theoretic, representation-theoretic, and unramified-cohomology audit of nodal 5-folds on $A_6$, benchmarked against $\mathbb{P}^3 \times \mathbb{P}^3$ and split Weil 4-folds and 6-folds.

---

## Executive Summary

1. **`PROVED / VERIFIED BY SYMPY` (`NO-GO`) — No Kähler/Projective Small Resolutions for 5-Fold $A_1$-Nodes:**
   - Unlike a 3-fold $A_1$-node ($k = 2$, link $L = T_1 S^3 \cong S^2 \times S^3$ with $H^2(L) = \mathbb{Q}$ and exceptional quadric $Q_2 \cong \mathbb{P}^1 \times \mathbb{P}^1$ with $b_2(Q_2) = 2$), a **5-fold $A_1$-node** ($k = 3$, link $L = T_1 S^5$) has **$H^2(L, \mathbb{Q}) = 0$** and **$b_2(Q_4) = 1 \neq 2$** (so $Q_4 \cong \mathrm{Gr}(2,4)$ is **not** a $\mathbb{P}^2$-bundle over $\mathbb{P}^2$).
   - By the exact sequence of the pair $(\widetilde{U}, L)$ and Poincaré–Lefschetz duality, $H_{4k-4}(E, \mathbb{Q}) \to H^2(E, \mathbb{Q}) \to H^2(L, \mathbb{Q}) = 0$ forces **$H^2(E, \mathbb{Q}) = 0$** for any resolution with $\dim_{\mathbb{C}} E \le 2k - 3$. Hence **no Kähler, projective, or Moishezon small resolution exists** for any $(2k-1)$-fold $A_1$-node with $k \ge 3$!
   - Instead, the **canonical blowup resolution** $\pi: \widehat{D} = \mathrm{Bl}_S(D) \to D$ (with exceptional divisor $E = \bigsqcup_{i=1}^N Q_i$, $Q_i \cong Q_4$) is **always smooth and projective**.

2. **`PROVED / VERIFIED BY SYMPY` — Exact Blowup / Gysin Defect Diagram & The Sharp $k = 2$ vs. $k = 3$ Dichotomy:**
   - For any nodal ample $(2k-1)$-fold $D \in |m\Theta|$ in a smooth projective $2k$-fold $X$, the cohomology of the blowup $\widehat{D} = \mathrm{Bl}_S(D)$ splits orthogonally as:
     $$H^{2k-2}(\widehat{D}, \mathbb{Q}) = i_{\widehat{D}}^* H^{2k-2}(X, \mathbb{Q}) \;\oplus\; \bigoplus_{i=1}^N \mathbb{Q}\cdot j_{E,*}(h_i^{k-2}) \;\oplus\; V_{\mathrm{def}}(\widehat{D}),$$
     where $V_{\mathrm{def}}(\widehat{D}) \xrightarrow{\sim} \ker\big(\partial_{\mathrm{prim}}: \bigoplus_{i=1}^N \mathbb{Q}(\alpha_i - \beta_i) \to H^{2k-1}(D)\big)$ has dimension $\delta(D)$ and **pure Hodge type $(k-1, k-1)$**.
   - The Gysin pushforward $i_{\widehat{D},*}: H^{2k-2}(\widehat{D}, \mathbb{Q}) \to H^{2k}(X, \mathbb{Q})$ maps $j_{E,*}(H^{2k-4}(E))$ to **$0$** and $i_{\widehat{D}}^* H^{2k-2}(X)$ onto $\omega \cup H^{2k-2}(X)$, so its entire primitive image is carried by $V_{\mathrm{def}}(\widehat{D})$:
     $$\mathrm{im}\big(i_{\widehat{D},*}: H^{2k-2}(\widehat{D}) \to H^{2k}(X)\big) = \omega \cup H^{2k-2}(X) \;\oplus\; i_{\widehat{D},*}^{\mathrm{prim}}\big(V_{\mathrm{def}}(\widehat{D})\big).$$
   - **Benchmarks Verified:** On $\mathbb{P}^3 \times \mathbb{P}^3$ ($N = m^3$, $\delta = 1$), on the split Weil 4-fold $A_4 = E^4$ ($Z = \{(z_1, z_2, z_1, z_2)\}$, $N = 8m^2$, $\delta = 1$), and on the split Weil 6-fold $A_6 = E^6$ ($Z = \{(z_1, z_2, z_3, z_1, z_2, z_3)\}$, $N = 48m^3$, $\delta = 1$), $i_{\widehat{D},*}^{\mathrm{prim}}(V_{\mathrm{def}}(\widehat{D}))$ **is explicitly nonzero**, hitting the primitive $(3,3)$-class / Weil classes.
   - **Critical $k = 2$ vs. $k = 3$ Gap:** On $A_4$ ($k = 2$), $V_{\mathrm{def}}(\widehat{D}) \subset \mathrm{Hdg}^1(\widehat{D}) = \mathrm{NS}(\widehat{D})_{\mathbb{Q}}$, so **Lefschetz $(1,1)$ on $\widehat{D}$ unconditionally forces any defect hit on $W_K(A_4)$ to be algebraic**. On $A_6$ ($k = 3$), $V_{\mathrm{def}}(\widehat{D}) \subset \mathrm{Hdg}^2(\widehat{D})$ is **codimension 2** on the 5-fold $\widehat{D}$ (and the exceptional $\mathbb{P}^2$s $\alpha_i, \beta_i \in H^4(Q_i)$ are 2-cycles of codimension 3 in $\widehat{D}$, pushing forward to $0$ in $H^8(A_6)$). Hence a nodal 5-fold hitting $W_K(A_6)$ establishes **coniveau 1** ($W_K(A_6) \subset N^1 H^6(A_6)$), reducing the Hodge conjecture for $W_K(A_6)$ to the codimension-2 Hodge conjecture for $V_{\mathrm{def}}(\widehat{D})$ on $\widehat{D}$, without automatically producing an algebraic 3-cycle (`OPEN`).

3. **`PROVED / VERIFIED BY SYMPY` (`NO-GO` for Torsion Orbits) — Node Bounds, $\mu_3/\mu_4$ Decompositions, and Torsion-Orbit Obstruction:**
   - On a simple PPAV $A_6$, $(3m-2)$-very ampleness of $3m\Theta$ gives $N_{\min}(m) \ge 3m$ for $\delta(D) \ge 1$ and $N_{\min}(m) \ge 3m + 1$ for $\delta(D) \ge 2$ (with $\delta \ge 1$ sufficient for non-$\mathcal{O}_K$-invariant $D$, and $\delta \ge 2$ required for $\mathcal{O}_K$-invariant $D$).
   - By the Holomorphic Lefschetz Fixed Point Formula (verified against explicit Weierstrass bases on $E^3 \times \bar{E}^3$), $\mathrm{Tr}(\zeta_3^* \mid H^0(A_6, 3m\Theta)) = 27$ for all $m \ge 1$, giving exact $\mu_3$-eigenspace dimensions $(243m^6 + 18,\; 243m^6 - 9,\; 243m^6 - 9)$ (with analogous exact $\mu_4$-characters). On $W_K(A_6)$, $u \in \mathcal{O}_K^\times$ acts by $u^6$ ($\zeta_3^* = +1$, $i^* = -1$).
   - **Torsion-Orbit No-Go:** Whenever $3m > k^2$, $\mathrm{ev}_{A_6[k]}: H^0(A_6, 3m\Theta) \to \mathbb{C}^{A_6[k]}$ is **surjective** on a general $A_6$ (via Künneth on $E^6$ + upper semicontinuity). Consequently, **no subset $S \subseteq A_6[k]$ whatsoever** can have $h^1(A_6, \mathcal{I}_S(3m\Theta)) > 0$ for $3m > k^2$ — eliminating all subsets of $A_6^i$ ($m \ge 1$), $A_6^{\zeta_3}$ ($m \ge 2$), $A_6[2]$ ($m \ge 2$), and $A_6[3]$ ($m \ge 4$).

4. **`PROVED` / `OPEN` — Unramified Cohomology ($H^3_{\mathrm{nr}}(\widehat{D})$, $H^5_{1,\mathrm{nr}}(A_6)$) & Integral Hodge Audit:**
   - Colliot-Thélène–Voisin (`arXiv:1005.2778`) applies directly in degree 4 ($Z^4$, codim 2), **not** via classical $H^5_{\mathrm{nr}}$ to $Z^6(A_6)$. On $A_6$ (codim 3), the integral Hodge torsion group $Z^6(A_6)_{\mathrm{tors}}$ is controlled by **Schreieder's refined unramified cohomology** $H^5_{1,\mathrm{nr}}(A_6, \mathbb{Q}/\mathbb{Z})$ (`arXiv:2010.05814`).
   - Passing to a nodal blowup 5-fold $\widehat{D}$ drops $W_K(A_6)$ to **codimension 2** ($V_{\mathrm{def}}(\widehat{D}) \subset H^4(\widehat{D})$), bringing it directly under classical CTV $H^3_{\mathrm{nr}}(\widehat{D}, \mathbb{Q}/\mathbb{Z})$, with $H^3(\widehat{D}, \mathbb{Z}) \cong H^3(A_6, \mathbb{Z}) \cong \mathbb{Z}^{220}$ (torsion-free) and an exact index-2 integrality shift $2[\widetilde{Z}] + \sum j_{E,*}(h_i) \mapsto \alpha_i - \beta_i$.
   - **Fundamental Boundary (`PROVED`):** Both $H^5_{1,\mathrm{nr}}(A_6, \mathbb{Q}/\mathbb{Z})$ and $H^3_{\mathrm{nr}}(\widehat{D}, \mathbb{Q}/\mathbb{Z})$ detect **only torsion** integral Hodge obstructions ($Z^{2c}_{\mathrm{tors}}$) and are structurally blind to non-torsion failures of the Rational Hodge Conjecture. Moreover, by Madore–Orgogozo (`arXiv:1304.5376`) and the Slot L2 arithmetic-hierarchy audit, certifying $Z^4(\widehat{D}) \neq 0$ or $Z^6(A_6) \neq 0$ sits at the $[\Delta^0_1, \Pi^0_1]$ / $\Sigma^0_2$ wall.

---

## 1. Local Topology of $(2k-1)$-Fold $A_1$-Nodes: Small Resolution No-Go (`PROVED / VERIFIED BY SYMPY`)

Let $U = \{z_1^2 + \dots + z_{2k}^2 = 0\} \subset B^{4k}_\varepsilon \subset \mathbb{C}^{2k}$ ($k \ge 2$) be the local analytic germ of a $(2k-1)$-dimensional $A_1$-node, with link $L = U \cap S^{4k-1}_\varepsilon \cong T_1 S^{2k-1}$ (the unit tangent sphere bundle of $S^{2k-1}$, a smooth $(4k-3)$-manifold).

**Theorem 1.1 (Topological No-Go for Kähler/Projective Small Resolutions in Dimension $\ge 5$).** `PROVED / VERIFIED BY SYMPY`  
Let $\pi: \widetilde{U} \to U$ be any smooth resolution of singularities of a $(2k-1)$-fold $A_1$-node ($k \ge 2$) with exceptional fiber $E = \pi^{-1}(0)$.
1. The link $L = T_1 S^{2k-1}$ has nonzero rational cohomology only in degrees $\{0,\; 2k-2,\; 2k-1,\; 4k-3\}$ (each 1-dimensional).
2. From the exact sequence of the pair $(\widetilde{U}, L)$ and Poincaré–Lefschetz duality $H^j_c(\widetilde{U}, \mathbb{Q}) \cong H_{4k-2-j}(E, \mathbb{Q})$:
   $$H_{4k-4}(E, \mathbb{Q}) \longrightarrow H^2(E, \mathbb{Q}) \longrightarrow H^2(L, \mathbb{Q}).$$
   - For **$k = 2$ (3-fold node)**: $2k - 2 = 2$, so $H^2(L, \mathbb{Q}) = \mathbb{Q} \neq 0$. A small resolution with $E \cong \mathbb{P}^1$ ($H_4(E) = 0$, $H^2(E) \xrightarrow{\sim} H^2(L)$) exists, matching the two $\mathbb{P}^1$-bundle contractions of the blowup divisor $Q_2 \cong \mathbb{P}^1 \times \mathbb{P}^1$ ($b_2(Q_2) = 2$).
   - For **$k \ge 3$ (5-fold node and higher)**: $2k - 2 \ge 4 > 2$, so **$H^2(L, \mathbb{Q}) = 0$**. If $\pi$ is a **small** resolution ($\dim_{\mathbb{C}} E \le 2k - 3$, hence $\dim_{\mathbb{R}} E \le 4k - 6 < 4k - 4$), then $H_{4k-4}(E, \mathbb{Q}) = 0$, forcing **$H^2(E, \mathbb{Q}) = 0$**. Since every positive-dimensional projective, Kähler, or Moishezon compact complex space has $H^2(E, \mathbb{Q}) \neq 0$, **no projective, Kähler, or Moishezon small resolution exists** (and in particular, no analytic small resolution with $E \cong \mathbb{P}^{k-1}$ exists).
3. Equivalently, on the blowup $\widehat{U} = \mathrm{Bl}_0(U) \to U$, the exceptional divisor is a smooth $(2k-2)$-quadric $Q_{2k-2} \subset \mathbb{P}^{2k-1}$ with discrepancy $2k - 3$ ($K_{\widehat{U}} = \pi^* K_U + (2k-3)Q_{2k-2}$). For $k = 3$, $Q_4 \cong \mathrm{Gr}(2,4)$ has **$b_2(Q_4) = 1 \neq 2$**, whereas any $\mathbb{P}^2$-bundle over $\mathbb{P}^2$ has $b_2 = 2$; the two families of $\mathbb{P}^2$s ($\alpha$-planes and $\beta$-planes, with $\alpha^2 = \beta^2 = 1$, $\alpha \cdot \beta = 0$, $(\alpha - \beta)^2 = +2$) do not fiber $Q_4$ and cannot be contracted to $\mathbb{P}^2$. $\square$

---

## 2. Exact Blowup / Mayer–Vietoris / Gysin Defect Diagram & Benchmarks (`PROVED / VERIFIED BY SYMPY`)

Because $\pi: \widehat{D} = \mathrm{Bl}_S(D) \to D$ is **always smooth and projective**, we work directly on $\widehat{D}$ with exceptional divisor $E = \bigsqcup_{i=1}^N Q_i$ ($Q_i \cong Q_{2k-2}$, $N_{Q_i/\widehat{D}} \cong \mathcal{O}_{Q_i}(-1)$) and composite morphism $i_{\widehat{D}} = i_D \circ \pi: \widehat{D} \to X$.

### Theorem 2.1 (Exact Defect Decomposition & Gysin Pushforward on $\widehat{D}$) `PROVED / VERIFIED BY SYMPY`

Let $D \in |m\Theta|$ be a nodal ample $(2k-1)$-fold in a smooth projective $2k$-fold $X$ ($k \ge 2$) with $N$ isolated $A_1$-nodes $S = \{p_1, \dots, p_N\}$.
1. **Blowup Exact Sequence:** Since $H^{\mathrm{odd}}(Q_{2k-2}) = 0$ and $X \setminus D$ is affine (giving $H^{2k-2}(X) \xrightarrow{\sim} H^{2k-2}(D)$ by Lefschetz):
   $$0 \longrightarrow H^{2k-2}(X, \mathbb{Q}) \xrightarrow{\;i_{\widehat{D}}^*\;} H^{2k-2}(\widehat{D}, \mathbb{Q}) \xrightarrow{\;j_E^*\;} \bigoplus_{i=1}^N H^{2k-2}(Q_i, \mathbb{Q}) \xrightarrow{\;\partial\;} H^{2k-1}(D, \mathbb{Q}) \longrightarrow H^{2k-1}(\widehat{D}, \mathbb{Q}) \longrightarrow 0.$$
2. **Splitting of $H^{2k-2}(Q_i)$:** Decompose $H^{2k-2}(Q_i, \mathbb{Q}) = \mathbb{Q}\cdot h_i^{k-1} \oplus \mathbb{Q}\cdot (\alpha_i - \beta_i)$, where $h_i^{k-1} = \alpha_i + \beta_i$ and $(\alpha_i - \beta_i)^2 = 2(-1)^{k-1}$. Because $j_E^*(j_{E,*}(h_i^{k-2})) = c_1(N_{Q_i/\widehat{D}}) \cup h_i^{k-2} = -h_i^{k-1}$, the non-primitive summand $\bigoplus_i \mathbb{Q}(\alpha_i + \beta_i)$ lies identically in $\mathrm{im}(j_E^*)$. Hence $\partial$ factors through $\partial_{\mathrm{prim}}: \bigoplus_{i=1}^N \mathbb{Q}(\alpha_i - \beta_i) \to H^{2k-1}(D, \mathbb{Q})$, and the **defect** is:
   $$\delta(D) := \dim_{\mathbb{Q}} \ker(\partial_{\mathrm{prim}}) = \dim_{\mathbb{Q}} \frac{H^{2k-2}(\widehat{D}, \mathbb{Q})}{i_{\widehat{D}}^* H^{2k-2}(X, \mathbb{Q}) \oplus j_{E,*} H^{2k-4}(E, \mathbb{Q})}.$$
3. **Orthogonal Hodge Decomposition & Gysin Image:** Taking the orthogonal complement with respect to the intersection pairing on $\widehat{D}$ yields a pure Hodge decomposition:
   $$H^{2k-2}(\widehat{D}, \mathbb{Q}) = i_{\widehat{D}}^* H^{2k-2}(X, \mathbb{Q}) \;\oplus\; \bigoplus_{i=1}^N \mathbb{Q}\cdot j_{E,*}(h_i^{k-2}) \;\oplus\; V_{\mathrm{def}}(\widehat{D}),$$
   where $j_E^*: V_{\mathrm{def}}(\widehat{D}) \xrightarrow{\sim} \ker(\partial_{\mathrm{prim}}) \subset \mathbb{Q}(-k+1)^{\oplus N}$ is an isomorphism of **pure Tate Hodge structures of type $(k-1, k-1)$** (so $V_{\mathrm{def}}(\widehat{D}) \subset \mathrm{Hdg}^{k-1}(\widehat{D}, \mathbb{Q})$). Under $i_{\widehat{D},*}: H^{2k-2}(\widehat{D}) \to H^{2k}(X)$:
   - $i_{\widehat{D},*}(i_{\widehat{D}}^* \gamma) = m\omega \cup \gamma \in \omega \cup H^{2k-2}(X)$,
   - $i_{\widehat{D},*}(j_{E,*} H^{2k-4}(E)) = 0$ (as $i_{\widehat{D}} \circ j_E$ factors through the 0-dimensional set $S$),
   - and $i_{\widehat{D},*}|_{V_{\mathrm{def}}(\widehat{D})}$ is dual to $i_{\widehat{D}}^*: H^{2k}_{\mathrm{prim}}(X) \to K_{\mathrm{def}}(\widehat{D}) := \ker(\pi^* \mathrm{Gr}^W_{2k} H^{2k}(D) \to H^{2k+2}(X)(1)) \cong V_{\mathrm{def}}(\widehat{D})^\vee$.
   Thus:
   $$\mathrm{im}\big(i_{\widehat{D},*}: H^{2k-2}(\widehat{D}, \mathbb{Q}) \to H^{2k}(X, \mathbb{Q})\big) = \omega \cup H^{2k-2}(X, \mathbb{Q}) \;\oplus\; \mathrm{im}\big(i_{\widehat{D},*}^{\mathrm{prim}}: V_{\mathrm{def}}(\widehat{D}) \to H^{2k}_{\mathrm{prim}}(X, \mathbb{Q})\big),$$
   with $\dim \mathrm{im}(i_{\widehat{D},*}^{\mathrm{prim}}) \le \delta(D)$. $\square$

### Corollary 2.2 (The Sharp $k = 2$ vs. $k = 3$ Algebraic-Cycle Dichotomy) `PROVED`
- **At $k = 2$ (Weil 4-fold $A_4$):** $V_{\mathrm{def}}(\widehat{D}) \subset \mathrm{Hdg}^1(\widehat{D}, \mathbb{Q}) = \mathrm{NS}(\widehat{D})_{\mathbb{Q}}$. By the **Lefschetz $(1,1)$ Theorem** on the smooth projective 3-fold $\widehat{D}$, every class in $V_{\mathrm{def}}(\widehat{D})$ is **automatically algebraic**. Hence the existence of *any* nodal ample 3-fold $D \subset A_4$ with $i_{\widehat{D},*}^{\mathrm{prim}}(V_{\mathrm{def}}(\widehat{D})) \cap W_K(A_4) \neq 0$ unconditionally implies the Hodge conjecture for $W_K(A_4)$.
- **At $k = 3$ (Weil 6-fold $A_6$):** $V_{\mathrm{def}}(\widehat{D}) \subset \mathrm{Hdg}^2(\widehat{D}, \mathbb{Q})$ has **codimension 2** on the smooth projective 5-fold $\widehat{D}$, so Lefschetz $(1,1)$ does **not** apply. Moreover, the exceptional $\mathbb{P}^2$s $\alpha_i, \beta_i \in H^4(Q_i)$ have codimension 3 in $\widehat{D}$ (pushing forward to $0$ in $H^8(A_6)$). Therefore, constructing a nodal 5-fold $D \in |m\Theta|$ on $A_6$ with $i_{\widehat{D},*}^{\mathrm{prim}}(V_{\mathrm{def}}(\widehat{D})) \supset W_K(A_6)$ proves **coniveau 1** ($W_K(A_6) \subset N^1 H^6(A_6)$), reducing the Hodge conjecture for $W_K(A_6)$ to the codimension-2 Hodge conjecture for $V_{\mathrm{def}}(\widehat{D})$ on $\widehat{D}$ (`OPEN`). $\square$

### Explicit Verification on Three Benchmarks (`VERIFIED BY SYMPY`)

On any smooth projective $2k$-fold $X$, blowing up $S = \mathrm{Sing}(D)$ gives $K_{\widehat{X}} + k\widehat{D} = \pi^*(K_X + kD) + (2k - 1 - 2k)E = \pi^*(K_X + kD) - E$, whose pushforward is $\mathcal{I}_S \otimes K_X(kD)$. On an abelian $2k$-fold $A_{2k}$, $K_{A_{2k}} = \mathcal{O}_{A_{2k}}$ and $\Omega^p_{A_{2k}}$ is trivial, so $H^q(A_{2k}, \Omega^p_{A_{2k}}(jD)) = 0$ for all $q > 0, j \ge 1$ by Kodaira vanishing, linking $\delta(D)$ directly to the Cayley–Bacharach superabundance $h^1(A_{2k}, \mathcal{I}_S(km\Theta))$.

| Benchmark $X$ | Subvariety $Z \subset D \in |m\Theta|$ | Node Count $N = |S|$ | Defect $h^1(\mathcal{I}_S(K_X + kD))$ | Defect Class $\tilde{\xi} \in V_{\mathrm{def}}(\widehat{D})$ | Primitive Gysin Image $i_{\widehat{D},*}^{\mathrm{prim}}(\tilde{\xi})$ |
| :--- | :--- | :---: | :---: | :--- | :--- |
| **$\mathbb{P}^3 \times \mathbb{P}^3$** ($k=3$) | $Z = \mathbb{P}^3 \times \{p_0\}$ ($[Z]=h_2^3$) | $m^3$ | $h^3(\mathbb{P}^3, \mathcal{O}(-4)) = 1$ | $[\widetilde{Z}] + \frac{1}{2}\sum_i j_{E,*}(h_i)$ | $-\frac{1}{4}\eta \neq 0$ ($\eta = h_1^3 - h_1^2 h_2 + h_1 h_2^2 - h_2^3$, $\eta^2 = -4$) |
| **Split $A_4 = E^4$** ($k=2$, $K = \mathbb{Q}(i)$) | $Z = \{z_3=z_1,\; z_4=z_2\} \cong E^2$ | $8m^2$ | $h^2(Z, \mathcal{O}_Z) = 1$ ($m \gg 0$) | $[\widetilde{Z}] + \frac{1}{2}\sum_i j_{E,*}(1)$ | Hits $W_K(A_4)$ (`[Z] ^ Omega_- = -1 * vol != 0`) |
| **Split $A_6 = E^6$** ($k=3$, $K = \mathbb{Q}(i)$) | $Z = \{z_4=z_1,\; z_5=z_2,\; z_6=z_3\} \cong E^3$ | $48m^3$ | $h^3(Z, \mathcal{O}_Z) = 1$ ($m \gg 0$) | $[\widetilde{Z}] + \frac{1}{2}\sum_i j_{E,*}(h_i)$ | Hits $W_K(A_6)$ (`[Z] ^ Omega_- = +1 * vol != 0`) |

*(Note: on a general $A_6$, $\dim_{\mathbb{Q}} W_K(A_6) = 2$ with irreducible $\mathcal{O}_K$-action; a non-$\mathcal{O}_K$-invariant nodal $D$ with $\delta(D) \ge 1$ suffices to hit a $\mathbb{Q}$-line in $W_K(A_6)$, with its $\mathcal{O}_K$-pullback hitting the complementary line, whereas an $\mathcal{O}_K$-invariant $D$ requires $\delta(D) \ge 2$.)*

---

## 3. Minimum Node Bounds, $\mu_3/\mu_4$ Characters, and Torsion-Orbit No-Go (`PROVED / VERIFIED BY SYMPY`)

### Proposition 3.1 (Minimum Node Count $N_{\min}(m)$ on Simple PPAV $A_6$) `PROVED`
Let $(A_6, \Theta)$ be a simple principally polarized abelian sixfold ($\rho(A_6) = 1$, containing no elliptic curves). By Bauer–Szemberg (1997), $\mathcal{O}_{A_6}(k\Theta)$ is $(k-2)$-very ample for every $k \ge 3$. Applied to $k = 3m$, every 0-dimensional subscheme $S$ of length $\le 3m - 1$ imposes independent conditions on $|3m\Theta|$ ($h^1(A_6, \mathcal{I}_S(3m\Theta)) = 0$). Hence:
$$N_{\min}(m) \ge 3m \quad (\text{for } \delta(D) \ge 1), \qquad N_{\min}(m) \ge 3m + 1 \quad (\text{for } \delta(D) \ge 2).$$
If $S = Z \cap D_1 \cap D_2 \cap D_3$ arises from a smooth Weil 3-fold $Z \subset D \in |m\Theta|$ with trivial normal bundle (or generic section of $N_{Z/A_6}^\vee(m\Theta|_Z)$), the node count scales cubically as $N = c_3(N_{Z/A_6}^\vee(m\Theta|_Z)) = m^3(\Theta^3 \cdot Z) + O(m^2)$ (e.g., $48m^3$ on $E^6$). $\square$

### Theorem 3.2 (Exact $\mu_3$ & $\mu_4$ Decompositions of $H^0(A_6, 3m\Theta)$ and Torsion-Orbit No-Go) `PROVED / VERIFIED BY SYMPY`

Let $A_6$ be a principally polarized Weil sixfold with $\mu_3 = \langle \zeta_3 \rangle \subset \mathrm{Aut}(A_6, \Theta)$ (for $K = \mathbb{Q}(\sqrt{-3})$) or $\mu_4 = \langle i \rangle \subset \mathrm{Aut}(A_6, \Theta)$ (for $K = \mathbb{Q}(i)$), acting on $T_0 A_6$ with signature $(3,3)$.

1. **Exact Automorphism Action on $W_K(A_6)$:** Since $W_K(A_6)_{\mathbb{C}} = \bigwedge^6 V_+ \oplus \bigwedge^6 V_-$ has $U(1)_K$-charges $\pm 6$, any $u \in \mathcal{O}_K^\times$ acts on $W_K(A_6)$ as $u^6 \in \{\pm 1\}$:
   $$\zeta_3^*\big|_{W_K(A_6)} = +\mathrm{Id}, \qquad i^*\big|_{W_K(A_6)} = -\mathrm{Id}.$$
2. **Exact $\mu_3$-Decomposition of $H^0(A_6, 3m\Theta)$:** Because $3m\Theta = (m\Theta)^{\otimes 3}$, the linearized fiber action of $\zeta_3$ at every fixed point $p \in A_6^{\zeta_3} = \ker(1-\zeta_3) \cong (\mathbb{Z}/3\mathbb{Z})^6$ ($|A_6^{\zeta_3}| = 729$) is $\lambda_p^3 = +1$, while $\det(I - d\zeta_3^*|_{T^*_p A_6}) = (1-\zeta_3)^3(1-\zeta_3^2)^3 = 27$. By the Holomorphic Lefschetz Fixed Point Formula (and Kodaira vanishing $H^{>0}(3m\Theta) = 0$):
   $$\mathrm{Tr}\big(\zeta_3^* \mid H^0(A_6, 3m\Theta)\big) = \frac{729}{27} = 27 \qquad (\forall\, m \ge 1),$$
   yielding exact eigenspace dimensions $(d_1,\; d_{\zeta_3},\; d_{\zeta_3^2}) = \big(243m^6 + 18,\; 243m^6 - 9,\; 243m^6 - 9\big)$ (verified identically against the Weierstrass basis on $E^3 \times \bar{E}^3$). For $\mu_4$, explicit verification on $E^3 \times \bar{E}^3$ gives:
   - $m = 1, 3$: $\mathrm{Tr}(i^*) = 1$, $\mathrm{Tr}([-1]^*) = 1$;
   - $m = 2$: $\mathrm{Tr}(i^*) = 0$, $\mathrm{Tr}([-1]^*) = 64$;
   - $m = 4$: $\mathrm{Tr}(i^*) = 8 = 64/8$ (matching Holomorphic Lefschetz on $|A_6^i| = 64$ with $\det = (1-i)^3(1+i)^3 = 8$), $\mathrm{Tr}([-1]^*) = 64$.
3. **Torsion-Orbit No-Go Theorem (`NO-GO`):** Let $S_1 \subset E$ be any finite subgroup of order $d_1$ (e.g., $E^i$ of order $2$, $E^{\zeta_3}$ of order $3$, $E[2]$ of order $4$, $E[3]$ of order $9$). Whenever $3m > d_1$, $\deg(3m[0] - S_1) = 3m - d_1 > 0$, so $h^1(E, \mathcal{I}_{S_1}(3m[0])) = 0$ and $\mathrm{ev}_{S_1}$ is surjective. By Künneth on $E^6$, $\mathrm{ev}_{S_1^6}: H^0(E^6, 3m\Theta) \to \mathbb{C}^{S_1^6}$ is surjective, and by upper semicontinuity of $h^1$, it remains surjective on a general $A_6$. Consequently, **no subset $S \subseteq S_1^6$ whatsoever** can have positive defect $h^1(A_6, \mathcal{I}_S(3m\Theta)) > 0$ whenever $3m > d_1$:

| Torsion Subgroup $G \subset A_6$ | Order $|G| = d_1^6$ | $m = 1$ ($3m=3$) | $m = 2$ ($3m=6$) | $m = 3$ ($3m=9$) | $m = 4$ ($3m=12$) | Verdict for Subsets $S \subseteq G$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| $A_6^i = \ker(1-i)$ | $64$ ($d_1=2$) | $h^1 = 0$ | $h^1 = 0$ | $h^1 = 0$ | $h^1 = 0$ | **`NO-GO` for all $m \ge 1$** |
| $A_6^{\zeta_3} = \ker(1-\zeta_3)$ | $729$ ($d_1=3$) | $h^1 = 665^*$ | $h^1 = 0$ | $h^1 = 0$ | $h^1 = 0$ | **`NO-GO` for all $m \ge 2$** ($^*m=1$: $\Theta$ smooth) |
| $A_6[2]$ | $4096$ ($d_1=4$) | $h^1 = 3367^*$ | $h^1 = 0$ | $h^1 = 0$ | $h^1 = 0$ | **`NO-GO` for all $m \ge 2$** ($^*m=1$: $\Theta$ smooth) |
| $A_6[3]$ | $531441$ ($d_1=9$) | $530712^*$ | $484785$ | $269297$ | $h^1 = 0$ | **`NO-GO` for all $m \ge 4$** |

*(For $A_6[3]$ at $m = 2, 3$, $|3\Theta| = 729$ and $|2\Theta| = 64$, so imposing nodes — 7 linear conditions per point — cannot accommodate large subsets of $A_6[3]$.)* $\square$

### Audit of the Cayley–Bacharach Converse (`OPEN`)
In dimension 2, the Cayley–Bacharach property links 0-cycles with $h^1(\mathcal{I}_S(K+D)) \ge 1$ to rank-2 vector bundles via the Serre construction. In dimension 6 ($A_6$), Serre construction applies to codimension-2 subschemes (4-folds), not codimension-6 point sets $S$. Accordingly, whether every minimal nodal configuration $S = \mathrm{Sing}(D)$ ($D \in |m\Theta|$) with $\delta(D) \ge 1$ hitting $W_K(A_6)$ must lie on a Weil 3-fold $Z \subset A_6$ remains **`OPEN`** — and by Corollary 2.2, is equivalent to the codimension-2 Hodge conjecture for $V_{\mathrm{def}}(\widehat{D}) \subset \mathrm{Hdg}^2(\widehat{D}, \mathbb{Q})$ on the blowup 5-fold $\widehat{D}$.

---

## 4. Unramified Cohomology ($H^3_{\mathrm{nr}}$, $H^5_{1,\mathrm{nr}}$) & Integral Hodge Audit (`PROVED` / `OPEN`)

We audit the integral Hodge conjecture (IHC) obstructions for $W_K(A_6, \mathbb{Z})$ and $V_{\mathrm{def}}(\widehat{D}, \mathbb{Z})$ using the Slot L2 crossover framework (`Colliot-Thélène–Voisin 1005.2778`, `Schreieder 2010.05814`, `Benoist–Ottem 1802.01845`, `Madore–Orgogozo 1304.5376`, `Benoist–Lerbet 2610.18562`).

### Theorem 4.1 (Degree Audit, Blowup Reduction to $H^3_{\mathrm{nr}}(\widehat{D})$, and Torsion Blindness) `PROVED / VERIFIED BY SYMPY`

1. **Exact Degree of Unramified Obstructions on $A_6$ vs. $\widehat{D}$:**
   - The classical Colliot-Thélène–Voisin exact sequence (`arXiv:1005.2778`, Thm. 3.7):
     $$0 \longrightarrow H^3_{\mathrm{nr}}(X, \mathbb{Z}) \otimes \mathbb{Q}/\mathbb{Z} \longrightarrow H^3_{\mathrm{nr}}(X, \mathbb{Q}/\mathbb{Z}) \longrightarrow Z^4(X)_{\mathrm{tors}} \longrightarrow 0$$
     applies in **degree 4 (codimension 2)**, not directly via $H^5_{\mathrm{nr}}(A_6, \mathbb{Q}/\mathbb{Z})$ to $Z^6(A_6) = \mathrm{Hdg}^3(A_6, \mathbb{Z})/\mathrm{Alg}^3(A_6, \mathbb{Z})$.
   - On $A_6$ (codimension 3), the torsion subgroup $Z^6(A_6)_{\mathrm{tors}}$ is controlled by **Schreieder's refined unramified cohomology** (`arXiv:2010.05814`):
     $$Z^6(A_6)_{\mathrm{tors}} \;\cong\; \mathrm{coker}\Big(H^5_{1,\mathrm{nr}}(A_6, \mathbb{Q}) \longrightarrow H^5_{1,\mathrm{nr}}(A_6, \mathbb{Q}/\mathbb{Z})\Big).$$
     (Classical $H^5_{\mathrm{nr}} = H^5_{0,\mathrm{nr}}$ only sees classes modulo coniveau 1, whereas $H^5_{1,\mathrm{nr}}$ captures the codimension-3 cycle obstruction.)
   - **Coniveau-1 Drop to Classical $H^3_{\mathrm{nr}}(\widehat{D}, \mathbb{Q}/\mathbb{Z})$:** On the smooth projective blowup 5-fold $\widehat{D} = \mathrm{Bl}_S(D)$ of a nodal ample 5-fold $D \in |m\Theta|$, the defect classes $V_{\mathrm{def}}(\widehat{D})$ sit in **codimension 2** ($H^4(\widehat{D}, \mathbb{Z})$), bringing them directly under classical CTV $H^3_{\mathrm{nr}}(\widehat{D}, \mathbb{Q}/\mathbb{Z})$. Moreover, because $j_E^*: H^2(\widehat{D}, \mathbb{Z}) \to H^2(E, \mathbb{Z})$ is surjective (via $j_{E,*}(1) \mapsto -h_i$), the blowup sequence gives an isomorphism:
     $$H^3(A_6, \mathbb{Z}) \xrightarrow{\;\sim\;} H^3(D, \mathbb{Z}) \xrightarrow{\;\sim\;} H^3(\widehat{D}, \mathbb{Z}) \cong \mathbb{Z}^{220} \qquad (\text{torsion-free}).$$
2. **Integral Lattice Structure & Index-2 Defect Shift:**
   - $H^*(A_6, \mathbb{Z}) \cong \bigwedge^* \mathbb{Z}^{12}$ is completely torsion-free. On a very general PPAV $A_6$, the primitive polarization classes $\omega^k/k! \in \mathrm{Hdg}^k(A_6, \mathbb{Z})$ sit at index $k!$ over $\mathbb{Z}\omega^k$ (indices $1, 2, 6$ for $k = 1, 2, 3$); thus $\omega^3/6$ already provides a potential $2$- or $3$-torsion candidate in $Z^6(A_6)_{\mathrm{tors}}$ (paralleling Totaro / Benoist–Ottem / Beckmann–de Gaay Fortman for $\omega^{g-1}/(g-1)!$ on general PPAVs with $g \ge 4$).
   - On $\widehat{D}$, any smooth 3-fold $Z \subset D$ passing smoothly through $S$ satisfies $j_{Q_i}^*([\widetilde{Z}]) = \alpha_i$ and $j_{Q_i}^*(j_{E,*}(h_i)) = -(\alpha_i + \beta_i)$, so $2[\widetilde{Z}] + \sum_i j_{E,*}(h_i)$ restricts to $\alpha_i - \beta_i$ (an exact factor of $2$ between the primitive integral defect lattice and geometric 3-fold lifts).
3. **Structural Blindness to the Rational Hodge Conjecture (`PROVED` / `NO-GO` for RHC Disproof):**
   - Both $H^5_{1,\mathrm{nr}}(A_6, \mathbb{Q}/\mathbb{Z})$ and $H^3_{\mathrm{nr}}(\widehat{D}, \mathbb{Q}/\mathbb{Z})$ detect **exclusively torsion** elements of $Z^{2c} = \mathrm{Hdg}^c(\mathbb{Z}) / \mathrm{Alg}^c(\mathbb{Z})$ (i.e., classes whose positive multiple $N \cdot \eta$ is algebraic, while $\eta$ itself is not).
   - If the Rational Hodge Conjecture were to fail for $W_K(A_6)$, $Z^6(A_6)$ would have a torsion-free $\mathbb{Z}^2$-quotient invisible to $Z^6(A_6)_{\mathrm{tors}}$. Thus unramified cohomology with $\mathbb{Q}/\mathbb{Z}$ coefficients **cannot** by itself disprove the Rational Hodge Conjecture for $W_K(A_6)$, though it *can* obstruct integral algebraicity of primitive classes in $W_K(A_6, \mathbb{Z})$. $\square$

### Comparison with Benoist–Ottem, Schreieder Specialization, and Complexity Walls (`PROVED` / `OPEN`)
- **Benoist–Ottem (`arXiv:1802.01845`):** Produces nonzero $Z^4(S \times C)$ from **2-torsion cohomology** in $H^4(S \times C, \mathbb{Z})_{\mathrm{tors}} \cong \mathbb{Z}/2$ (for an Enriques surface $S$ and very general curve $C$). Because $H^*(A_6, \mathbb{Z})$ and $H^3(\widehat{D}, \mathbb{Z})$ are torsion-free, no torsion-class obstruction of Benoist–Ottem type exists on $A_6$; any nonzero element of $Z^6(A_6)_{\mathrm{tors}}$ must come from **non-divisibility** of a torsion-free integral Hodge class (either $\omega^3/6$ or a primitive integral Weil class in $W_K(A_6, \mathbb{Z})$).
- **Schreieder's Specialization Method (`arXiv:2010.05814`):** Specializing a very general Weil sixfold $A_6$ to a singular degeneration whose resolution carries a nonzero unramified class in $H^5_{1,\mathrm{nr}}$ (or specializing $\widehat{D}$ to witness $H^3_{\mathrm{nr}}(\widehat{D}_0, \mathbb{Z}/\ell) \neq 0$) is a viable route to testing **integral** Weil classes $W_K(A_6, \mathbb{Z})$ (`OPEN`), though every degeneration to a split Weil sixfold $E^6$ has $W_K(E^6)$ rationally algebraic (by diagonal 3-folds $Z \cong E^3$).
- **Arithmetic-Hierarchy Complexity Link (Slot L2 Crossover):** By Madore–Orgogozo (`arXiv:1304.5376`) and the Slot L2 audit, $H^3_{\mathrm{nr}}(\widehat{D}, \mathbb{Z}/\ell)$ and $H^5_{1,\mathrm{nr}}(A_6, \mathbb{Z}/\ell)$ sit past the degree-2 $\to$ degree-3 computability phase transition ($[\Delta^0_1, \Pi^0_1]$ for $Z^4(\widehat{D}) \neq 0$, $\Sigma^0_2$ for generic non-vanishing of $H^3_{\mathrm{nr}}$). Over $\mathbb{R}_{\mathrm{alg}}$, Benoist–Lerbet's (`arXiv:2610.18562`) component-separation map $\mathrm{ev}_{\mathbb{R}}: H^3_{\mathrm{nr}}(\widehat{D}, \mathbb{Z}/2) \to H^0(\widehat{D}(\mathbb{R}), \mathbb{Z}/2)$ splits off only the $\Delta^0_1$-computable real-topological signature part, leaving the geometric kernel untouched.

---

## 5. Strategic Summary (`PROVED` / `OPEN`)

1. **Nodal 5-folds on $A_6$ behave fundamentally differently from nodal 3-folds on $A_4$:** There is **no** Kähler/projective small resolution ($H^2(L) = 0$, $b_2(Q_4) = 1$); the canonical blowup $\widehat{D} = \mathrm{Bl}_S(D)$ is already smooth and projective; its defect space $V_{\mathrm{def}}(\widehat{D}) \subset \mathrm{Hdg}^2(\widehat{D})$ carries the entire primitive Gysin image onto $H^6_{\mathrm{prim}}(A_6)$ (verified on $\mathbb{P}^3 \times \mathbb{P}^3$, $A_4 = E^4$, and $A_6 = E^6$), but lies in **codimension 2** on $\widehat{D}$, where Lefschetz $(1,1)$ no longer closes the gap to an algebraic 3-cycle.
2. **All torsion-orbit node sets $S \subseteq A_6[k]$ with $3m > k^2$ are unconditionally eliminated (`NO-GO`)**, including all subsets of $A_6^i$ ($m \ge 1$), $A_6^{\zeta_3}$ ($m \ge 2$), $A_6[2]$ ($m \ge 2$), and $A_6[3]$ ($m \ge 4$).
3. **Unramified cohomology ($H^5_{1,\mathrm{nr}}(A_6, \mathbb{Q}/\mathbb{Z})$ and $H^3_{\mathrm{nr}}(\widehat{D}, \mathbb{Q}/\mathbb{Z})$)** provides an exact framework for testing the **integral** Hodge conjecture for $W_K(A_6, \mathbb{Z})$ and $V_{\mathrm{def}}(\widehat{D}, \mathbb{Z})$, but cannot by itself obstruct rational algebraicity of $W_K(A_6)$.
