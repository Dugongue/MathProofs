# Round 8 Report (Agent 4): Local & Global Smoothing Obstructions of Reducible $\eta_2$-Null Cycles on $(E\times E)^2$, Higher-Order $\eta_n$-Null Contractions, & the $n \ge 3$ Voisin Cokernel Obstruction

**Role:** Agent 4 (Logic, Complexity & Obstruction Theorist — Round 8)  
**Companion Verification Script:** `work/r8_eta_null_smoothing_and_n34.py`  
**Prior Context:** Follows Round 7 (`reports/r7_a4_eta_null_subvarieties.md`), which proved that any smooth $\eta_2$-null (complex Lagrangian) surface $Z_0 \subset A_4$ in class $M_0(\omega^2 + w_1)$ on **any** split Weil fourfold (even $(E\times E)^2$) deforms unobstructedly to all orders over $\mathcal{M}_{\mathrm{Weil}}(2)$ by Voisin's theorem, whereas at $n \ge 3$ the contraction $\Phi_{\eta_n}: N_{Z_0/A_{2n}} \to \Omega^{n-1}_{Z_0}$ degenerates along $R_+ \in |K_{Z_0}|$ with cokernel $\mathcal{Q}$ of $c_1(\mathcal{Q}) = (n-2)K_{Z_0} \neq 0$. Every result below is tagged `PROVED`, `VERIFIED BY SYMPY`, `OPEN`, or `NO-GO`.

---

## Executive Verdict

A ruthless local, analytic, homological, and deformation-theoretic audit resolves both Round 8 questions with **sharp no-go obstructions**:

1. **No-Go for Smoothing the Reducible Split-Locus Cycle $Z_{\mathrm{red}} \subset (E \times E)^2$ (`[PROVED / VERIFIED BY SYMPY / NO-GO]`):**
   - On $(E \times E)^2$, the minimal reduced integral $\eta_2$-null Weil-slice cycle $Z_{\mathrm{red}} = 8 Z_{\mathrm{Weil}}$ in class $4(\omega^2 + w_1)$ consists of **$24$ smooth complex Lagrangian abelian surfaces**: $8$ graph components $S_g$ ($g \in G_{\mathrm{fin}} = \{(\sigma, \zeta_1, \zeta_2) \in S_2 \times \mu_4^2 : \zeta_1\zeta_2 = \operatorname{sgn}(\sigma)\}$; using $\mu_2 = \{\pm 1\}$ fails by leaving $4$ non-Weil cross-term monomials) plus $4$ parallel translates of each of the $4$ coordinate planes $C_{a,b} = \{z_a = p_a, z_b = q_b\}$ ($a \in \{1,2\}, b \in \{3,4\}$).
   - **Exact Intersection Census:** $[Z_{\mathrm{red}}]^2 = 512$ and $\sum_{i < j} (L_i \cdot L_j) = 256$:
     - $28$ Graph–Graph pairs: **always $0$-dimensional and transverse** regardless of translation ($24$ pairs with $4$ points, $4$ pairs with $16$ points; subtotal $160$).
     - $128$ Graph–Coord pairs: $64$ with $L_i \cdot L_j = 0$ (disjoint for generic translates; elliptic curve $E$ when aligned), $64$ with $L_i \cdot L_j = 1$ (subtotal $64$).
     - $120$ Coord–Coord pairs: $88$ with $L_i \cdot L_j = 0$, $32$ with $L_i \cdot L_j = 1$ (subtotal $32$).
   - **Sharp Local Smoothing Trap Resolved (`[PROVED / VERIFIED BY SYMPY]`):**
     - The local complex Lagrangian smoothing $Z_\varepsilon = \{z_1 z_3 = \varepsilon,\; z_2 z_4 = \varepsilon\} \cong \mathbb{C}^* \times \mathbb{C}^*$ indeed satisfies $\eta|_{Z_\varepsilon} \equiv 0$ (for $\eta = dz_1\wedge dz_3 + dz_2\wedge dz_4$), **BUT** its flat limit as $\varepsilon \to 0$ is the **4-plane complete intersection** $\{z_1 z_3 = 0, z_2 z_4 = 0\} = L_1 \cup L_2 \cup L_3 \cup L_4$ (meeting along $4$ lines), **NOT** the 2-plane node $L_1 \cup L_2$! (In $(E\times E)^2$, the global analogue $\{z_1 z_2 = \varepsilon_1, z_3 z_4 = \varepsilon_2\}$ smooths the $4$ coordinate planes to a product of two genus-$2$ curves $C_+ \times C_-$ in class $\omega_+\wedge\omega_-$, which has **zero** Weil component $w_1 = 0$.)
     - By contrast, the **2-plane transverse node** $X_0 = \{z_1 = z_2 = 0\} \cup \{z_3 = z_4 = 0\} \subset \mathbb{C}^4$ is **infinitesimally rigid** ($T^1_{X_0} = 0$, $\operatorname{depth}_0(\mathcal{O}_{X_0}) = 1$) AND **locally unsmoothable even analytically/non-Lagrangianly** in $B_\delta \subset \mathbb{C}^4$: by **Hartogs' Extension Theorem** ($H^1_c(M, \mathcal{O}_M) = 0$ for any Stein manifold $M$ of $\dim_{\mathbb{C}} M \ge 2$), any smooth complex surface in $B_\delta$ with boundary isotopic to $S^3_1 \sqcup S^3_2$ must be disconnected ($M_1 \sqcup M_2$), contradicting the linking number $\operatorname{lk}(S^3_1, S^3_2) = (L_1 \cdot L_2)_0 = +1$. The exact same Hartogs theorem kills **every** isolated $k$-plane transverse node ($k \ge 2$).
   - **Global Obstruction Across All Configurations (`[NO-GO]`):**
     - *Generically translated $Z_{\mathrm{red}}$:* All $256$ nodes are isolated 2-plane transverse nodes $\implies$ locally rigid ($T^1 = 0$) and analytically unsmoothable at every node.
     - *Untranslated $Z_{\mathrm{red}}$:* $25$ of the $46$ $E[2]$-intersections of graph components miss all $4$ coordinate planes ($16$ of mult $2$, $8$ of mult $4$, $1$ of mult $8$) $\implies$ $25$ locally unsmoothable pure-graph nodes. Even for *$E[2]$-diagonal-aligned* coordinate planes $C_{a,b}^{(t,t)}$ ($t \in E[2]$), $2$ isolated 4-plane pure-graph nodes remain.
     - *Pairwise curve-intersection global obstruction:* Along an aligned elliptic curve $E = S_g \cap C_{a,b}$, the union $S_g \cup_E C_{a,b}$ is locally Lagrangian-smoothable and Friedman $d$-semistable ($\mathcal{T}^1 \cong \mathcal{O}_E$), **yet globally obstructed in $A_4$**: the coboundary $\delta: H^0(E, \mathcal{O}_E(E)) \hookrightarrow H^1(S_g, \mathcal{O}_{S_g})$ is injective, forcing $H^0(S_g \cup_E C_{a,b}, N) \to H^0(E, \mathcal{T}^1)$ to be **identically zero**!

2. **Higher-Order Contractions $\iota_{\xi_C}^k \eta_n$ & the $n \ge 3$ Voisin Cokernel Obstruction (`[PROVED / VERIFIED BY SYMPY]`):**
   - **All-Order Cohomological Annihilation by $[Z_0]$ (`[PROVED / VERIFIED BY SYMPY]`):** For $n = 2, 3, 4$, let $\mathbb{V}_{\binom{2n}{n}} := \bigoplus_{k=0}^n \operatorname{span}\{\iota_{\xi_C}^k \eta_n : C \in M_{n\times n}(\mathbb{C})\} \subset H^n(A_{2n}, \mathbb{C})$ be the $\mathrm{SU}(n,n)$-sub-local-system generated by $\eta_n$ (dimensions $6$, $20$, $70$, with $\iota_{\xi_C}^n \eta_n = c_n \det(C)\,\overline{\eta_n}$ for $c_2 = -2$, $c_3 = -6i$, $c_4 = -24$). By exact exterior-algebra verification,
     $$[Z_0] \wedge \mathbb{V}_{\binom{2n}{n}} \;=\; 0 \quad\text{identically in } H^{2n}(A_{2n}, \mathbb{C}) \qquad (n = 2, 3, 4),$$
     and all $36$ basis forms of $\iota_{\xi_C}^2 \eta_4 \in H^{2,2}(A_8)$ are strictly primitive on $A_8$ ($\Lambda = 0$).
   - **Sharp Indefiniteness Caveat at $n \ge 3$ (`[PROVED / VERIFIED BY SYMPY]`):** Unlike $n = 2$ (where $[Z_0]\wedge \mathbb{V}_6 = 0 \implies j_0^*(\mathbb{V}_6) = 0$ unconditionally), at $n \ge 3$ the forms $\omega \wedge \iota_{\xi_C}^k \eta_n$ do **not** vanish pointwise on $\eta_n$-null planes. Hence $j_0^*(\mathbb{V}_{20}) = 0$ at $n = 3$ is unconditional when $q(Z_0) = 6$, and $j_0^*(\mathbb{V}_{70}) = 0$ at $n = 4$ holds when $j_0^*$ is surjective on $H^{2,0}$ and $H^{1,1}$ (otherwise $j_0^*(\iota_{\xi_C}^k \eta_n)$ for $1 \le k \le n-1$ is only forced to be $Q^{(n-k,k)}$-isotropic and orthogonal to $j_0^* H^n(A_{2n})$).
   - **Exact Cokernel Obstruction to Voisin Unobstructedness at $n \ge 3$ (`[PROVED]`):** From $0 \to N_{Z_0/A_{2n}} \xrightarrow{\Phi_{\eta_n}} \Omega^{n-1}_{Z_0} \to \mathcal{Q} \to 0$ ($\operatorname{supp}(\mathcal{Q}) = R_+ \in |K_{Z_0}|$), the true first-order deformation obstruction $\mathrm{obs}_1(\xi_C) = \pi_N(\xi_C|_{Z_0}) \in H^1(Z_0, N_{Z_0/A_{2n}})$ satisfies $\Phi_*(\mathrm{obs}_1(\xi_C)) = j_0^*[\iota_{\xi_C}\eta_n] \in H^1(\Omega^{n-1}_{Z_0})$. Thus $j_0^*[\iota_{\xi_C}\eta_n] = 0$ does **NOT** force $\mathrm{obs}_1(\xi_C) = 0$ at $n \ge 3$; instead, it forces $\mathrm{obs}_1(\xi_C)$ into the **cokernel obstruction space**
     $$\ker\!\left(\Phi_*: H^1(N_{Z_0}) \to H^1(\Omega^{n-1}_{Z_0})\right) \;\cong\; \frac{H^0(Z_0, \mathcal{Q})}{\operatorname{im}\!\big(H^0(Z_0, \Omega^{n-1}_{Z_0}) \to H^0(Z_0, \mathcal{Q})\big)}.$$
     Explicitly, solving $\bar{\partial}\alpha = j_0^*(\iota_{\xi_C}\eta_n)$ produces a canonical holomorphic section $\sigma(\xi_C) = [\alpha \bmod \operatorname{im}\Phi_{\eta_n}] \in H^0(Z_0, \mathcal{Q})$ with $\partial(\sigma(\xi_C)) = \mathrm{obs}_1(\xi_C)$. Thus **Voisin's theorem breaks down at $n \ge 3$**: both first-order lifting ($\ker\Phi_*$) and higher-order unobstructedness ($H^2(N_{Z_0})$ no longer controlled by $H^2(\Omega^{n-1}_{Z_0})$) fail along $R_+$.
   - **Exact Hilbert-Scheme Expected Dimensions $\chi(N_{Z_0/A_{2n}})$ & $\chi(\mathcal{Q})$ (`[PROVED / VERIFIED BY SYMPY]`):**
     - **$n = 2$:** $\chi(N_{Z_0/A_4}) = -\frac{1}{2} c_2 = -16 M_0^2 V < 0$ (massively overdetermined, yet smooth of dim $q(Z_0) \ge 4$ by Voisin!), $\chi(\mathcal{Q}) = K^2 - 2c_2 = 0$.
     - **$n = 3$:** $\chi(N_{Z_0/A_6}) = \frac{1}{2} K^3 - \frac{25}{24} K c_2 - \frac{1}{2} c_3 = \mathbf{\frac{1}{2}[Z_0]^2 + \chi(\mathcal{O}_{Z_0})} = 324 M_0^2 V + \chi(\mathcal{O}_{Z_0})$, and $\chi(\mathcal{Q}) = -\frac{1}{2} K^3 + \frac{13}{12} K c_2 + c_3 = -324 M_0^2 V - 2\chi(\mathcal{O}_{Z_0}) + \frac{1}{2} c_3$.
     - **$n = 4$:** $\chi(N_{Z_0/A_8}) = \frac{-31 K^4 + 79 K^2 c_2 + 74 K c_3 + 3 c_2^2 + 29 c_4}{180}$ and $\chi(\mathcal{Q}) = \frac{2 K^4 - 5 K^2 c_2 - 4 K c_3 - 4 c_4}{12}$.

---

## 1. Exact Component Decomposition & Intersection Census of $Z_{\mathrm{red}} \subset (E \times E)^2$

Let $E = \mathbb{C}/(\mathbb{Z} + i\mathbb{Z})$ and $A_4 = (E \times E)^2$ with $+i$-coordinates $(z_1, z_2)$, $-i$-coordinates $(z_3, z_4)$, and $\eta_2 = dz_3 \wedge dz_4 - dz_1 \wedge dz_2$.

### Proposition 1.1 (Minimal Reduced Integral Cycle $Z_{\mathrm{red}}$ & Pairwise Intersections) `[PROVED / VERIFIED BY SYMPY]`
1. *Necessity of Full $\mu_4$:* In $G_{\mathrm{fin}} = \{(\sigma, \zeta_1, \zeta_2) \in S_2 \times \mu_4^2 : \zeta_1\zeta_2 = \operatorname{sgn}(\sigma)\}$ (order $8$), restricting to the order-$4$ subgroup $\mu_2 = \{\pm 1\}$ fails to cancel $4$ non-Weil cross-term monomials (such as $dz_1 \wedge d\bar{z}_3 \wedge dz_4 \wedge d\bar{z}_2$, where $\zeta_1\bar{\zeta}_2 = \zeta_1\zeta_2 = +1$). Thus all $8$ graph abelian surfaces
   $$S_{(\mathrm{id}, \zeta_1, \zeta_2)} = \{z_1 = \zeta_1 z_3,\; z_2 = \zeta_2 z_4\} \;\;(\zeta_1\zeta_2 = +1), \qquad S_{((12), \zeta_1, \zeta_2)} = \{z_1 = \zeta_1 z_4,\; z_2 = \zeta_2 z_3\} \;\;(\zeta_1\zeta_2 = -1)$$
   are required.
2. *Coordinate Completion:* Completing $Z_{\mathrm{avg}} = \frac{1}{8}\sum_{g \in G_{\mathrm{fin}}} S_g$ to the Weil slice requires adding $\frac{1}{2}\omega_+\wedge\omega_- = \frac{1}{2}\sum_{a\in\{1,2\}, b\in\{3,4\}} [C_{a,b}]$, where $C_{a,b} = \{z_a = p_a, z_b = q_b\}$ are also $\eta_2$-null. Clearing denominators gives the reduced integral cycle of **$24$ smooth complex Lagrangian abelian surfaces**
   $$Z_{\mathrm{red}} \;=\; \sum_{g \in G_{\mathrm{fin}}} S_g \;+\; \sum_{a \in \{1,2\},\, b \in \{3,4\}} \sum_{r=1}^4 C_{a,b}^{(r)}, \qquad [Z_{\mathrm{red}}] = 4(\omega^2 + w_1), \qquad [Z_{\mathrm{red}}]^2 = 512.$$
3. *Exact Pairwise Intersection Table (`work/r8_eta_null_smoothing_and_n34.py`):* Since $[L_i]^2 = 0$ for every abelian surface component, $\sum_{1 \le i < j \le 24} (L_i \cdot L_j) = \frac{1}{2}[Z_{\mathrm{red}}]^2 = 256$:

| Pair Type | Total Pairs | Intersection Multiplicity Distribution | Subtotal $\sum L_i \cdot L_j$ | Set-Theoretic Intersection |
| :--- | :---: | :--- | :---: | :--- |
| **Graph–Graph** $(S_g, S_{g'})$ | $28$ | $24$ pairs with $4$; $4$ pairs with $16$ | $160$ | **Always $0$-dim transverse** ($\det M \neq 0$, $|\det M|^2 = L_i\cdot L_j$) |
| **Graph–Coord** $(S_g, C_{a,b}^{(r)})$ | $128$ | $64$ pairs with $0$; $64$ pairs with $1$ | $64$ | $0$: disjoint (generic) or curve $E$ (aligned); $1$: $1$ transverse pt |
| **Coord–Coord** $(C_{a,b}^{(r)}, C_{a',b'}^{(s)})$ | $120$ | $88$ pairs with $0$; $32$ pairs with $1$ | $32$ | $0$: disjoint (generic) or curve $E$ (aligned); $1$: $1$ transverse pt |
| **Total** | **$276$** | **$256$ transverse points (generic translates)** | **$256$** | **No triple points for generic translates** |

*Proof.* Verified by exact exterior algebra and explicit $2 \times 2$ $\mathbb{Z}[i]$-matrix determinants $\det M \in \{\pm 2, \pm(1\pm i)\}$ in `work/r8_eta_null_smoothing_and_n34.py`. $\square$

---

## 2. Local & Global Smoothing Obstructions of $Z_{\mathrm{red}} \subset (E \times E)^2$

### Theorem 2.1 (Local Non-Smoothability of Transverse $k$-Plane Nodes vs. 4-Plane Complete Intersections) `[PROVED / VERIFIED BY SYMPY / NO-GO]`
1. *(4-Plane Complete Intersection Smoothing — The Flat-Limit Trap):* On $(\mathbb{C}^4, \eta = dz_1\wedge dz_3 + dz_2\wedge dz_4)$, the smooth surface $Z_\varepsilon = \{z_1 z_3 = \varepsilon,\; z_2 z_4 = \varepsilon\} \cong \mathbb{C}^* \times \mathbb{C}^*$ is complex Lagrangian ($\eta|_{Z_\varepsilon} \equiv 0$), **but** its flat limit as $\varepsilon \to 0$ is the **4-plane complete intersection** $\{z_1 z_3 = 0, z_2 z_4 = 0\} = L_1 \cup L_2 \cup L_3 \cup L_4$ (meeting along four lines), **not** the 2-plane node $L_1 \cup L_2$. Globally on $(E\times E)^2$, the analogous smoothing $\{z_1 z_2 = \varepsilon_1, z_3 z_4 = \varepsilon_2\}$ smooths the four coordinate planes $C_{1,3}\cup C_{2,4}\cup C_{1,4}\cup C_{2,3}$ to a product of two genus-$2$ curves $C_+ \times C_-$ in class $\omega_+\wedge\omega_-$, which has **zero** Weil class ($w_1 = 0$).
2. *(Algebraic Infinitesimal Rigidity of $L_1 \cup L_2$):* Let $X_0 = \{z_1 = z_2 = 0\} \cup \{z_3 = z_4 = 0\} \subset \mathbb{C}^4$, with ideal $I = (z_1 z_3, z_1 z_4, z_2 z_3, z_2 z_4)$ and $\operatorname{depth}_0(\mathcal{O}_{X_0}) = 1$. From the four syzygies $z_2(z_1 z_j) - z_1(z_2 z_j) = 0$ on $L_1$ and $z_4(z_i z_3) - z_3(z_i z_4) = 0$ on $L_2$, every $\phi \in \operatorname{Hom}(I/I^2, \mathcal{O}_{X_0})$ has the form $\phi(z_i z_j)|_{L_1} = z_i a_j(z_1, z_2)$, $\phi(z_i z_j)|_{L_2} = z_j b_i(z_3, z_4)$, which is realized by the ambient vector field $v = b_1\partial_{z_1} + b_2\partial_{z_2} + a_3\partial_{z_3} + a_4\partial_{z_4} \in \operatorname{Der}(\mathbb{C}^4)$ (verified symbolically in `work/r8_eta_null_smoothing_and_n34.py`). Hence
   $$T^1_{X_0} \;=\; \operatorname{Ext}^1_{\mathcal{O}_{X_0}}(\Omega^1_{X_0}, \mathcal{O}_{X_0}) \;=\; 0.$$
3. *(Unconditional Analytic Non-Smoothability of Any Isolated $k$-Plane Transverse Node, $k \ge 2$):* Let $X_0 = \bigcup_{r=1}^k L_r \subset \mathbb{C}^4$ ($k \ge 2$) be any union of smooth complex 2-planes meeting pairwise transversely at $0$ (and disjoint on $B_\delta \setminus \{0\}$). Then $X_0$ admits **no** local smoothing to a smooth complex surface $X_\varepsilon \subset B_\delta$ (even non-Lagrangian).

*Proof of (3).* Suppose $X_\varepsilon \subset B_\delta \subset \mathbb{C}^4$ is a smooth complex surface converging to $X_0$. For small $\varepsilon \neq 0$, $X_\varepsilon \cap \partial B_\delta$ is a smooth 3-manifold isotopic in $S^7 = \partial B_\delta$ to $\bigsqcup_{r=1}^k S^3_r$, with pairwise linking numbers $\operatorname{lk}(S^3_r, S^3_s) = (L_r \cdot L_s)_0 = +1$. Since $X_\varepsilon \cap B_\delta$ is a closed complex submanifold of $B_\delta$ of complex dimension $2 \ge 2$, it is Stein; by **Hartogs' Extension Theorem** ($H^1_c(M, \mathcal{O}_M) = 0$ for every connected Stein manifold $M$ of $\dim_{\mathbb{C}} M \ge 2$), every connected component of $X_\varepsilon \cap B_\delta$ has **connected** boundary. Therefore $X_\varepsilon \cap B_\delta = \bigsqcup_{r=1}^k M_r$ must be disconnected with $\partial M_r \simeq S^3_r$, forcing $\operatorname{lk}(S^3_1, S^3_2) = M_1 \cdot M_2 = 0$, contradicting $+1$. $\square$

### Theorem 2.2 (Global Obstruction Across All Configurations of $Z_{\mathrm{red}}$) `[PROVED / VERIFIED BY SYMPY / NO-GO]`
1. *(Generic Translates):* $Z_{\mathrm{red}}^{\mathrm{gen}}$ has $256$ isolated 2-plane transverse nodes and no curve intersections; by Theorem 2.1(2)–(3), it is locally rigid ($T^1 = 0$) and analytically unsmoothable at every node.
2. *(Untranslated & $E[2]$-Aligned Configurations):*
   - In the untranslated $Z_{\mathrm{red}}$, $46$ points of $E[2]^4$ lie on $\ge 2$ graph components $S_g$, and **$25$ of them miss all $4$ untranslated coordinate planes $C_{a,b}$** ($16$ two-plane nodes, $8$ four-plane nodes, and $1$ eight-plane node at $(\frac{1+i}{2})^4$).
   - Even when the $16$ coordinate planes are placed at the $E[2]$-diagonal translates $C_{a,b}^{(t,t)} = \{z_a = t, z_b = t\}$ ($t \in E[2]$), **$2$ isolated 4-plane pure-graph nodes still remain**.
   By Theorem 2.1(3), every such isolated pure-graph node is unconditionally locally unsmoothable.
3. *(Global Homological Obstruction Along Curve Intersections):* Along an aligned elliptic curve $E = S_g \cap C_{a,b}$ (e.g. $S_{(\mathrm{id},1,1)} \cap C_{1,3} = \{z_1 = z_3 = 0, z_2 = z_4\}$), the union $X = S_g \cup_E C_{a,b}$ lies as a Cartier divisor in the abelian threefold $B = \{z_1 = z_3\}$, is locally complex-Lagrangian smoothable ($\{u_1 = 0, u_2 v_1 = \varepsilon\}$), and is Friedman $d$-semistable ($\mathcal{T}^1_X \cong N_{E/S_g} \otimes N_{E/C_{a,b}} \cong \mathcal{O}_E$). Yet in the exact sequence on $S_g \cong E_1 \times E_2$,
   $$0 \to H^0(S_g, \mathcal{O}_{S_g}) \xrightarrow{\;\sim\;} H^0(S_g, \mathcal{O}_{S_g}(E)) \xrightarrow{\;0\;} H^0(E, \mathcal{O}_E(E)) \xrightarrow{\;\delta\;} H^1(S_g, \mathcal{O}_{S_g}),$$
   $h^0(\mathcal{O}_{S_g}(E)) = h^0(E_1, \mathcal{O}_{E_1}(0)) = 1$, so the coboundary $\delta: \mathbb{C} \hookrightarrow H^1(S_g, \mathcal{O}_{S_g})$ is **injective**, forcing the global smoothing map $H^0(X, N_{X/A_4}) \to H^0(E, \mathcal{T}^1_X) \cong \mathbb{C}$ to be **identically zero**. $\square$

---

## 3. Higher-Order $\eta_n$-Null Contractions & the $n \ge 3$ Voisin Cokernel Obstruction

### Theorem 3.1 (All-Order Annihilation $[Z_0] \wedge \mathbb{V}_{\binom{2n}{n}} = 0$ & Indefiniteness Caveat at $n \ge 3$) `[PROVED / VERIFIED BY SYMPY]`
*Let $Z_0 \subset A_{2n}$ be a smooth $\eta_n$-null $n$-fold in class $M_0(\omega^n + \frac{n!}{2^{n-1}} w_1)$ ($n = 2, 3, 4$), and let $\mathbb{V}_{\binom{2n}{n}} := \bigoplus_{k=0}^n \operatorname{span}\{\iota_{\xi_C}^k \eta_n : C \in M_{n\times n}(\mathbb{C})\} \subset H^n(A_{2n}, \mathbb{C})$ be the $\mathrm{SU}(n,n)$-sub-local-system generated by $\eta_n$.*
1. *(Exact Top-Order Formula & Full Annihilation by $[Z_0]$):* By Poincaré duality on $A_{2n}$, $v \in \ker(Q^{(n-k, k)}_{[Z_0]}) \iff [Z_0] \wedge v = 0$ in $H^{2n-k, n+k}(A_{2n})$. Exact exterior-algebra verification (`work/r8_eta_null_smoothing_and_n34.py`) proves:

| $n$ | $\dim \mathbb{V}$ | Bidegree Breakdown $(k = 0, \dots, n)$ | Top Contraction $\iota_{\xi_C}^n \eta_n$ | $[Z_0] \wedge \mathbb{V} = 0$? | Sufficient Condition for $j_0^*(\mathbb{V}) = 0$ |
| :---: | :---: | :--- | :--- | :---: | :--- |
| **$2$** | **$6$** | $1 + 4 + 1$ | $-2\det(C)\,\overline{\eta_2}$ | **YES** | **Unconditional** (any $q(Z_0) \ge 4$) |
| **$3$** | **$20$** | $1 + 9 + 9 + 1$ | $-6i\det(C)\,\overline{\eta_3}$ | **YES** | $q(Z_0) = 6$ (unconditional for $k = 0, 3$) |
| **$4$** | **$70$** | $1 + 16 + 36 + 16 + 1$ | $-24\det(C)\,\overline{\eta_4}$ | **YES** | $h^{2,0}(Z_0) = 28$ & $j_0^*$ surj. on $H^{1,1}$ (uncond. for $k=0,4$) |

2. *(Failure of Pointwise Primitivity at $n \ge 3$):* For $n = 4, k = 2$, all $36$ basis forms of $\iota_{\xi_C}^2 \eta_4$ satisfy $\Lambda_{A_8}(v) = 0$ (strictly primitive on $A_8$). However, explicit pullback to a generic $\eta_n$-null plane $P = \mathrm{graph}(L)$ ($\det L = \zeta_n$) shows $(\omega \wedge \iota_{\xi_C}^k \eta_n)|_P \not\equiv 0$ for $n \ge 3$, $1 \le k \le n-1$. Consequently, unlike $n = 2$ (where $\omega_{Z_0} \in j_0^* H^{1,1}(A_4)$ forces primitivity on $Z_0$), at $n \ge 3$ the vanishing $[Z_0] \wedge v = 0$ only guarantees $j_0^* v = 0$ when the positive/negative Lefschetz complement on $Z_0$ is already spanned by $j_0^* H^*(A_{2n})$ (e.g. $q(Z_0) = 6$ for $n = 3$). $\square$

### Theorem 3.2 (Exact Cokernel Obstruction to Voisin's Theorem at $n \ge 3$) `[PROVED]`
*For any smooth $\eta_n$-null $n$-fold $Z_0 \subset A_{2n}$ ($n \ge 3$), consider the short exact sequence from Round 7 Theorem 2.1:*
$$0 \longrightarrow N_{Z_0/A_{2n}} \xrightarrow{\;\Phi_{\eta_n}\;} \Omega^{n-1}_{Z_0} \longrightarrow \mathcal{Q} \longrightarrow 0, \qquad \operatorname{supp}(\mathcal{Q}) = R_+ \in |K_{Z_0}|, \quad c_1(\mathcal{Q}) = (n-2)K_{Z_0} \neq 0,$$
*and its long exact cohomology sequence:*
$$0 \to H^0(N_{Z_0}) \to H^0(\Omega^{n-1}_{Z_0}) \to H^0(\mathcal{Q}) \xrightarrow{\;\partial\;} H^1(N_{Z_0}) \xrightarrow{\;\Phi_*\;} H^1(\Omega^{n-1}_{Z_0}) \to H^1(\mathcal{Q}) \to H^2(N_{Z_0}) \to \dots$$
1. *(Exact Location of the First-Order Obstruction):* For $\xi_C \in T_0\mathcal{M}_{\mathrm{Weil}}(n)$, the true first-order obstruction to deforming $Z_0 \subset A_{2n}$ along $\xi_C$ is $\mathrm{obs}_1(\xi_C) := \pi_N(\xi_C|_{Z_0}) \in H^1(Z_0, N_{Z_0/A_{2n}})$, and by naturality $\Phi_*(\mathrm{obs}_1(\xi_C)) = j_0^*[\iota_{\xi_C}\eta_n] \in H^1(Z_0, \Omega^{n-1}_{Z_0})$. Therefore, even when $j_0^*[\iota_{\xi_C}\eta_n] = 0$, the obstruction $\mathrm{obs}_1(\xi_C)$ does **not** automatically vanish; it lies in
   $$\ker(\Phi_*) \;=\; \operatorname{im}\!\big(\partial: H^0(Z_0, \mathcal{Q}) \to H^1(Z_0, N_{Z_0/A_{2n}})\big) \;\cong\; \frac{H^0(Z_0, \mathcal{Q})}{\operatorname{im}\!\big(H^0(Z_0, \Omega^{n-1}_{Z_0}) \to H^0(Z_0, \mathcal{Q})\big)}.$$
2. *(Explicit Dolbeault Construction of the Cokernel Obstruction Class):* Whenever $j_0^*[\iota_{\xi_C}\eta_n] = 0$, choose $\alpha \in A^{n-1,0}(Z_0)$ with $\bar{\partial}\alpha = j_0^*(\iota_{\xi_C}\eta_n) = \Phi_{\eta_n}(\pi_N(\xi_C|_{Z_0}))$. Projecting to $\mathcal{Q}$ gives $\bar{\partial}(\alpha \bmod \operatorname{im}\Phi_{\eta_n}) \equiv 0$, defining a canonical global holomorphic section $\sigma(\xi_C) := [\alpha \bmod \operatorname{im}\Phi_{\eta_n}] \in H^0(Z_0, \mathcal{Q})$ whose coboundary is $\partial(\sigma(\xi_C)) = \mathrm{obs}_1(\xi_C) \in H^1(Z_0, N_{Z_0/A_{2n}})$.
3. *(Breakdown of Voisin Unobstructedness at $n \ge 3$):* Because $\mathcal{Q} \neq 0$ along $R_+ \neq \emptyset$, Voisin's theorem fails at $n \ge 3$ on **two independent fronts**: (i) first-order vanishing of $j_0^*[\iota_{\xi_C}\eta_n]$ leaves a residual obstruction $\partial(\sigma(\xi_C)) \in \ker(\Phi_*)$ whenever $H^0(\Omega^{n-1}_{Z_0}) \to H^0(\mathcal{Q})$ is not surjective; (ii) higher-order obstructions in $H^2(N_{Z_0})$ are no longer controlled by the $T^1$-lifting / semiregularity map on $H^2(\Omega^{n-1}_{Z_0})$ because $H^1(\mathcal{Q}) \to H^2(N_{Z_0}) \to H^2(\Omega^{n-1}_{Z_0})$ has nontrivial kernel. $\square$

---

## 4. Exact Hilbert-Scheme Expected Dimensions $\chi(N_{Z_0/A_{2n}})$ & $\chi(\mathcal{Q})$ ($n = 2, 3, 4$)

Using $T_{A_{2n}}|_{Z_0} \cong \mathcal{O}_{Z_0}^{\oplus 2n}$ (so $\operatorname{ch}(N_{Z_0/A_{2n}}) = 2n - \operatorname{ch}(T_{Z_0})$) and $\Omega^{n-1}_{Z_0} \cong T_{Z_0} \otimes K_{Z_0}$, exact Hirzebruch–Riemann–Roch in `work/r8_eta_null_smoothing_and_n34.py` yields:

### Theorem 4.1 (Exact HRR Formulas for $\chi(N_{Z_0/A_{2n}})$, $\chi(\Omega^{n-1}_{Z_0})$, and $\chi(\mathcal{Q})$) `[PROVED / VERIFIED BY SYMPY]`

| $n$ | $\chi(\mathcal{O}_{Z_0})$ | Expected Hilbert Dim $\chi(N_{Z_0/A_{2n}})$ | $\chi(\Omega^{n-1}_{Z_0})$ | Cokernel $\chi(\mathcal{Q}) = \chi(\Omega^{n-1}) - \chi(N)$ |
| :---: | :--- | :--- | :--- | :--- |
| **$2$** | $\dfrac{K^2 + c_2}{12}$ | $\dfrac{-5 K^2 + 7 c_2}{6} \;\xrightarrow{K^2=2c_2}\; \mathbf{-\dfrac{1}{2} c_2 = -16 M_0^2 V}$ | $\dfrac{K^2 - 5 c_2}{6} \;\xrightarrow{K^2=2c_2}\; -\dfrac{1}{2} c_2$ | $K^2 - 2 c_2 \;\xrightarrow{K^2=2c_2}\; \mathbf{0}$ |
| **$3$** | $-\dfrac{K c_2}{24}$ | $\dfrac{1}{2} K^3 - \dfrac{25}{24} K c_2 - \dfrac{1}{2} c_3 = \mathbf{\dfrac{1}{2}[Z_0]^2 + \chi(\mathcal{O}_{Z_0})}$ | $\dfrac{K c_2 + 12 c_3}{24} = -\chi(\mathcal{O}_{Z_0}) + \dfrac{1}{2} c_3$ | $-\dfrac{1}{2} K^3 + \dfrac{13}{12} K c_2 + c_3 = -324 M_0^2 V - 2\chi(\mathcal{O}_{Z_0}) + \dfrac{1}{2} c_3$ |
| **$4$** | $\dfrac{-K^4 + 4 K^2 c_2 - K c_3 + 3 c_2^2 - c_4}{720}$ | $\dfrac{-31 K^4 + 79 K^2 c_2 + 74 K c_3 + 3 c_2^2 + 29 c_4}{180}$ | $\dfrac{-K^4 + 4 K^2 c_2 + 14 K c_3 + 3 c_2^2 - 31 c_4}{180}$ | $\dfrac{2 K^4 - 5 K^2 c_2 - 4 K c_3 - 4 c_4}{12}$ |

*Key Structural Highlights:*
- **$n = 2$:** $\chi(N_{Z_0/A_4}) = -16 M_0^2 V < 0$ is strictly negative (massively overdetermined Hilbert scheme!), yet Voisin's theorem forces the actual Hilbert scheme to be smooth of dimension $q(Z_0) \ge 4$.
- **$n = 3$:** The exact identity $\chi(N_{Z_0/A_6}) = \frac{1}{2}[Z_0]^2 + \chi(\mathcal{O}_{Z_0}) = 324 M_0^2 V + \chi(\mathcal{O}_{Z_0})$ holds for **every** smooth threefold in an abelian sixfold (using $[Z_0]^2 = K^3 - 2 K c_2 - c_3 = 648 M_0^2 V$ from Round 7 Theorem 1.1). Since $\chi(\mathcal{O}_{Z_0}) \le 0$ by generic vanishing (Green–Lazarsfeld), $\chi(N_{Z_0/A_6})$ balances $+324 M_0^2 V$ against $-\frac{1}{24} K c_2$, while $\mathcal{Q}$ is supported on the canonical surface $R_+ \in |K_{Z_0}|$ so $\chi(\mathcal{Q}) = h^0(\mathcal{Q}) - h^1(\mathcal{Q}) + h^2(\mathcal{Q})$. $\square$

---

## 5. Strategic Synthesis

1. **No Naive Smoothing Route to the Hodge Conjecture on Split Weil Fourfolds (`[NO-GO]`):** Smoothing the reducible split-locus cycle $Z_{\mathrm{red}} \subset (E \times E)^2$ into a smooth $\eta_2$-null surface is blocked at the local level (isolated $k$-plane transverse nodes have $T^1 = 0$ and fail Hartogs' connected-boundary theorem for Stein surfaces) AND at the global level (curve-aligned pairs $S_g \cup_E C_{a,b}$ have zero global smoothing map into $H^0(E, \mathcal{T}^1)$). Any construction of a smooth $\eta_2$-null surface $Z_0 \subset (E\times E)^2$ in class $M_0(\omega^2 + w_1)$ (which would immediately prove RHC for all split Weil fourfolds by Round 7 Theorem 4.1) must therefore arise by a genuinely non-perturbative method (e.g., high-degree complete intersections / Brill–Noether / Prym-type constructions) rather than smoothing $Z_{\mathrm{red}}$.
2. **Sharp $n = 2$ vs. $n \ge 3$ Deformation Dichotomy (`[PROVED / OPEN]`):** While $[Z_0] \wedge \mathbb{V}_{\binom{2n}{n}} = 0$ persists for $n = 3, 4$, Voisin all-order unobstructedness is strictly an **$n = 2$ phenomenon**: at $n \ge 3$, both pointwise non-primitivity of $\iota_{\xi_C}^k\eta_n$ and the canonical ramification cokernel $\mathcal{Q}$ on $R_+ \in |K_{Z_0}|$ obstruct lifting $j_0^*[\iota_{\xi_C}\eta_n] = 0$ to $\mathrm{obs}_1(\xi_C) = 0 \in H^1(N_{Z_0/A_{2n}})$. Whether $\partial(\sigma(\xi_C))$ actually vanishes for hypothetical smooth $\eta_n$-null $n$-folds ($n \ge 3$) remains **`[OPEN]`**.
