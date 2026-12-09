# Wave 4 — Slot L1: Higher-Genus Base Covers ($g_0 \ge 1$), Generalized Prym–Tyurin Varieties & Brauer-Induction Cycle Transfer Audit

**Role:** Slot L1 (Literature & Structural Audit Scout)  
**Scope:** (a) Verified literature survey on higher-genus base covers ($g_0 \ge 1$), generalized Prym–Tyurin varieties, and Shimura subvarieties of $\mathcal{A}_g$; (b) exact moduli vs. monodromy rank budget for $g_0 \ge 1$ vs. $\mathbb{P}^1$; (c) ruthless audit of Brauer-induction cycle transfer on middle cohomology $\bigwedge_K^{2n} H^1(P)$; (d) concrete next-round computational tests for Slot 1.

---

## Executive Summary

1. **Front A (Higher-Genus Base Covers $g_0 \ge 1$ — Rigorous No-Go for Direct Dominance at $n \ge 3$):**
   The $-2d$ term in the $\mathbb{P}^1$ parabolic cohomology formula $\dim_K H^1_{\mathrm{par}}(\mathbb{P}^1 \setminus D, \mathbb{V}_\rho) = \sum \mathrm{rk}(\rho(g_j) - I_d) - 2d = 2n$ is **not a penalty — it is a $+2d$ moduli bonus** ($r_{\mathrm{eff}} \le 2n + 2d$). Passing to a punctured elliptic curve ($g_0 = 1$) **eliminates** this bonus and imposes the universal ceiling:
   $$\dim \mathcal{M}_{1, r_{\mathrm{eff}}} = r_{\mathrm{eff}} \le \sum_{j=1}^{r_{\mathrm{eff}}} \mathrm{rk}(\rho(g_j) - I_d) = 2n.$$
   Thus **no Galois (or non-Galois) cover of an elliptic curve can dominate $\mathcal{M}_n(K)$ for any $n \ge 3$**, falling short by at least $3$ dimensions for Weil sixfolds ($6 < 9$) and $8$ dimensions for Weil eightfolds ($8 < 16$), **regardless of $G$, $d$, $K$, or reflection-group structure**. For $g_0 \ge 2$, the universal bound is $\dim \mathcal{M}_{g_0, r_{\mathrm{eff}}} \le 2n + (g_0 - 1)(3 - 2d)$, which beats $2n$ **only** for $d = 1$ (abelian covers), peaking at $g_0 = n + 1, r_{\mathrm{eff}} = 0$ ($\dim \mathcal{M}_{n+1} = 3n$). At $n = 3$, this gives the **unique higher-genus equality** $3(3) = 9 = \dim \mathcal{M}_3(K)$ via étale cyclic covers of genus-$4$ curves, which however produce **split** Hermitian discriminant only (already covered by Markman `arXiv:2502.03415`). **Conclusion:** $\mathbb{P}^1$-base covers with high-rank $d \ge 4$ (specifically $G_{34}$ at $d=6$) remain the **only** viable curve-cover route to non-split $d = -2$ Weil sixfolds and Weil eightfolds.

2. **Front B (Ruthless Audit of Brauer-Induction Transfer on $\bigwedge_K^{2n} H^1$):**
   - **What Brauer induction CAN validly prove:** Because $\chi \mapsto [H^1_{\mathrm{par}}(\mathbb{V}_\chi)]$ is additive on the representation ring $R(G)$ and the Hermitian discriminant $\chi \mapsto \mathrm{disc}(H^1_{\mathrm{par}}(\mathbb{V}_\chi)) \in \mathbb{Q}^\times / N_{K/\mathbb{Q}}(K^\times)$ is additive-to-multiplicative on balanced virtual characters, Brauer's induction theorem $\chi_\rho = \sum c_i \mathrm{Ind}_{H_i}^G(\psi_i)$ ($c_i \in \mathbb{Z}$) **validly applies** to $H^1$-isogeny relations (Kani–Rosen / Lange–Recillas) and to verifying **$H^1$-lattice / discriminant / integrality conditions** (consistent with the verified abstract snippet of `hexagon:2610.00386v1`: *"If every local monodromy of a transfer datum is conjugate to its inverse, the lattice condition of the transfer theorem follows from Brauer's induction theorem"*).
   - **What Brauer induction CANNOT do (Fatal Obstructions for Direct Cycle Transfer):**
     1. **Nonlinearity of $\bigwedge_K^{2n}$:** Weil classes live in $W_K(P) = \bigwedge_K^{2n} H^1(P, \mathbb{Q}) \subset H^{2n}(P, \mathbb{Q})$, which is a degree-$2n$ exterior power, **not** an additive functor of $\chi_\rho \in R(G)$.
     2. **Krull–Schmidt collapse & dimension inflation:** For a generic simple Weil $2n$-fold $P_\rho$, any Brauer/Kani–Rosen relation embeds $P_\rho$ as a direct summand of a much larger cyclic-cover Prym $A_i = P(\widetilde{C}/\ker\psi_i \to \widetilde{C}/H_i)_{\psi_i} \sim P_\rho^{m_i} \times B_i$.
     3. **$K^\times$-weight obstruction to polarization contraction:** On $A_i \sim P_\rho \times B_i$, $W_K(A_i) = W_K(P_\rho) \otimes W_K(B_i)$ transforms by $\alpha^{\dim P + \dim B}$ under $\alpha \in K^\times$, whereas $W_K(P_\rho) \otimes \Theta_{B_i}^m$ transforms by $\alpha^{\dim P}(\alpha\bar{\alpha})^m \neq \alpha^{\dim P + 2m}$ for all $m \ge 1$. Thus Weil classes on $A_i$ **cannot** be contracted with divisor classes on $B_i$ to produce Weil classes on $P_\rho$; transfer requires an **algebraic Weil class on $B_i$** (Schoen compensation, automatic only when $\dim B_i = 2$ by Lefschetz $(1,1)$).

---

## (a) Verified Literature Table

Every identifier below was independently verified via web search during Wave 4. Sources are strictly tagged by peer-review / verification status.

| Reference | Authors & Title | ID / Venue | Epistemic Tag | Relevance to Wave 4 |
| :--- | :--- | :--- | :--- | :--- |
| **Patel–Zhang (2025)** | D. Patel, Y. Zhang, *Algebraicity of Hodge classes on some generalized Prym Varieties* | `arXiv:2506.13729` | `[VERIFIED — ARXIV]` | Revisits Schoen's Prym cycles via unramified geometric class field theory; proves algebraicity of generalized Weil-type Hodge classes on certain generalized Prym varieties. |
| **Markman (2025a)** | E. Markman, *Cycles on abelian $2n$-folds of Weil type from secant sheaves on abelian $n$-folds* | `arXiv:2502.03415` | `[VERIFIED — ARXIV]` | Proves algebraicity of Weil classes for **all** split abelian sixfolds of Weil type (discriminant $-1$, i.e. $\det H = -1$, all imaginary quadratic $K$) and deduces all Weil fourfolds via Schoen degeneration. |
| **Markman (2025b)** | E. Markman, *Secant sheaves and Weil classes on abelian varieties* | `arXiv:2509.23403` | `[VERIFIED — ARXIV]` | ICM 2026 survey of secant-sheaf construction for split Weil sixfolds and fourfolds. |
| **Floccari–Fu (2025)** | S. Floccari, L. Fu, *The Hodge conjecture for Weil fourfolds with discriminant $1$ via singular OG6-varieties* | `arXiv:2504.13607` | `[VERIFIED — ARXIV]` | Alternative hyper-Kähler (OG6) route to Weil fourfolds of discriminant $1$. |
| **Frediani–Penegini–Porru (2015/16)** | P. Frediani, M. Penegini, P. Porru, *Shimura varieties in the Torelli locus via Galois coverings of elliptic curves* | `arXiv:1508.00730` (*Geom. Dedicata* 181, 2016) | `[VERIFIED — PUBLISHED]` | Complete classification of Shimura subvarieties in $\mathcal{A}_g$ via Galois covers of $g_0 = 1, 2$ curves satisfying the sufficient rigidity/dimension condition. |
| **Frediani–Ghigi–Penegini (2014)** | P. Frediani, A. Ghigi, M. Penegini, *Shimura varieties in the Torelli locus via Galois coverings* | `arXiv:1402.0973` | `[VERIFIED — ARXIV]` | Foundational classification of PEL Shimura subvarieties via Galois covers of $\mathbb{P}^1$. |
| **Frediani–Ghigi–Spelta (2019)** | P. Frediani, A. Ghigi, I. Spelta, *Infinitely many Shimura varieties in the Jacobian locus for $g \le 4$* | `arXiv:1910.13245` | `[VERIFIED — ARXIV]` | Infinitely many Shimura subvarieties in $\mathcal{T}_g$ for $g \le 4$. |
| **Mohajer–Zuo (2014)** | A. Mohajer, K. Zuo, *On Shimura subvarieties generated by families of abelian covers of $\mathbb{P}^1$* | `arXiv:1402.1900` | `[VERIFIED — ARXIV]` | Abelian covers of $\mathbb{P}^1$ and Shimura subvarieties in $\mathcal{A}_g$. |
| **Frediani–Grosselli–Mohajer (2021)** | P. Frediani, G. P. Grosselli, A. Mohajer, *Higher dimensional Shimura varieties in the Prym loci of ramified double covers* | `arXiv:2101.09016` | `[VERIFIED — ARXIV]` | Higher-dimensional Shimura subvarieties in ramified double-cover Prym loci via Galois covers of $\mathbb{P}^1$. |
| **Grosselli–Mohajer (2021)** | G. P. Grosselli, A. Mohajer, *Shimura subvarieties in the Prym locus of ramified Galois coverings* | `arXiv:2106.05704` (*Collect. Math.*) | `[VERIFIED — PUBLISHED]` | Criteria and computational search for Shimura subvarieties in Prym loci of ramified Galois covers. |
| **Frediani–Grosselli (2020)** | P. Frediani, G. P. Grosselli, *Shimura curves in the Prym loci of ramified double covers* | `arXiv:2007.09646` (*Int. J. Math.*) | `[VERIFIED — PUBLISHED]` | 1D PEL Shimura curves generically contained in ramified Prym loci. |
| **Mohajer (2018)** | A. Mohajer, *On Shimura subvarieties of the Prym locus* | `arXiv:1804.10131` | `[VERIFIED — ARXIV]` | Structural study of Shimura subvarieties inside Prym loci. |
| **Moonen–Oort (2011/13)** | B. Moonen, F. Oort, *The Torelli locus and special subvarieties* | `arXiv:1112.0933` (*Handbook of Moduli*) | `[VERIFIED — PUBLISHED]` | Standard reference on Coleman–Oort / Oort conjectures and special subvarieties in $\mathcal{T}_g$. |
| **Lange–Ortega (2009)** | H. Lange, A. Ortega, *Prym varieties of triple coverings* | `arXiv:0911.5224` (*IMRN*) | `[VERIFIED — PUBLISHED]` | Geometry, polarization, and Prym map for triple coverings of curves. |
| **Lange–Ortega (2015)** | H. Lange, A. Ortega, *The Prym map of degree-7 cyclic coverings* | `arXiv:1501.07511` | `[VERIFIED — ARXIV]` | Dominance / generic injectivity of cyclic Prym maps. |
| **Lange–Ortega (2016)** | H. Lange, A. Ortega, étale cyclic coverings of hyperelliptic curves | `arXiv:1601.04082` | `[VERIFIED — ARXIV]` | Prym varieties of étale cyclic covers of hyperelliptic curves. |
| **Carocca–Lange–Rodríguez (2022)** | A. Carocca, H. Lange, R. E. Rodríguez, *Decomposition of Jacobians by Prym Varieties* | Springer LNM (2022) | `[VERIFIED — PUBLISHED]` | Comprehensive treatment of Kani–Rosen / group-algebra isogeny decompositions of Jacobians into Prym–Tyurin factors. |
| **Ortega (2006)** | A. Ortega, *Prym–Tyurin varieties coming from correspondences with fixed points* | `arXiv:math/0606538` | `[VERIFIED — ARXIV]` | Prym–Tyurin constructions via correspondences. |
| **Kani–Rosen (1989)** | E. Kani, M. Rosen, *Idempotent relations and factors of Jacobians* | *Math. Ann.* 284 (1989) | `[VERIFIED — PUBLISHED]` | Foundational theorem turning Brauer / idempotent relations in $\mathbb{Q}[G]$ into isogenies of products of quotient Jacobians. |
| **Lange–Recillas (2004)** | H. Lange, S. Recillas, *Abelian varieties with group action* | *J. Reine Angew. Math.* 575 (2004) | `[VERIFIED — PUBLISHED]` | Group-algebra isogeny decomposition of $J(\widetilde{C})$ via $\mathbb{Q}[G]$-idempotents. |
| **Rojas (2007)** | A. M. Rojas, *Group actions on Jacobian varieties* | *Rev. Mat. Iberoam.* 23 (2007) | `[VERIFIED — PUBLISHED]` | Geometric signatures and explicit dimension/polarization formulas for isotypic factors. |
| **Severn (2026a)** | B. Severn, *A transfer theorem for Weil classes on Prym–Tyurin factors of Galois covers* | `hexagon:2610.00386v1` | `[UNVERIFIED PREPRINT (HEURISTIC ONLY)]` | Proposes a transfer theorem for Weil classes on Prym–Tyurin factors; claims that if every local monodromy is conjugate to its inverse, the "lattice condition" follows from Brauer's induction theorem. |
| **Severn (2026b)** | B. Severn, *Weil classes on every abelian sixfold of Weil type for $\mathbb{Q}(\sqrt{-3})$* | `hexagon:2610.00387` | `[UNVERIFIED PREPRINT (HEURISTIC ONLY)]` | Applies `2610.00386` to $G_{34}$ (eightfolds $\to$ sixfolds via compensation) for $K = \mathbb{Q}(\sqrt{-3})$. |

---

## (b) Exact Higher-Genus ($g_0 \ge 1$) Monodromy & Moduli Budget vs. $\mathbb{P}^1$

### 1. The Universal Parabolic Cohomology Formula

Let $C_0$ be a smooth projective curve of genus $g_0 \ge 0$ with $r$ marked branch points $D = \{p_1, \dots, p_r\} \subset C_0$, and let $f: \widetilde{C} \to C_0$ be a connected Galois cover with finite group $G$. Let $\rho: G \to \mathrm{GL}_d(K)$ be a **non-trivial irreducible** $K$-representation of dimension $d \ge 1$ (where $K$ is an imaginary quadratic field), and let $\mathbb{V}_\rho$ be the associated rank-$d$ local system on $U = C_0 \setminus D$.

Because $\rho$ is irreducible and non-trivial, $H^0(U, \mathbb{V}_\rho) = H^2_c(U, \mathbb{V}_\rho) = 0$. By the Euler–Poincaré formula on $U$ ($\chi(U) = 2 - 2g_0 - r$):
$$\dim_K H^1(U, \mathbb{V}_\rho) = d(2g_0 - 2 + r).$$
Removing the local invariant spaces $V_\rho^{g_j}$ at each puncture $p_j$ (of dimension $d - \mathrm{rk}(\rho(g_j) - I_d)$) yields the **exact parabolic cohomology dimension**:
$$\dim_K H^1_{\mathrm{par}}(C_0 \setminus D, \mathbb{V}_\rho) = (2g_0 - 2)d + \sum_{j=1}^{r} \mathrm{rk}(\rho(g_j) - I_d).$$

To obtain an abelian $2n$-fold of Weil type $P_\rho$ (where $\dim_\mathbb{C} P_\rho = 2n$ and $\dim_K H^1(P_\rho, \mathbb{Q}) = 2n$, assuming minimal Schur index $s_K = 1$; if $s_K > 1$ the required rank is even stricter), we must have:
$$(2g_0 - 2)d + \sum_{j=1}^{r_{\mathrm{eff}}} \mathrm{rk}(\rho(g_j) - I_d) = 2n, \tag{$\star$}$$
where $r_{\mathrm{eff}} := \#\{j : \rho(g_j) \neq I_d\}$ is the number of **$\rho$-effective** branch points.

> **Crucial Forgetful-Map Reduction:** Any branch point $p_j$ with $\rho(g_j) = I_d$ contributes $0$ to $\mathbb{V}_\rho$; moving $p_j$ does **not** deform the local system $\mathbb{V}_\rho$ or the polarized $K$-Hodge structure $H^1_{\mathrm{par}}(C_0 \setminus D, \mathbb{V}_\rho)$. Therefore, the Prym–Tyurin period map $\mathcal{H}(C_0, G, \mathbf{c}) \to \mathcal{M}_n(K)$ **always factors through $\mathcal{M}_{g_0, r_{\mathrm{eff}}}$** (up to a finite étale Hurwitz cover).

### 2. The Universal Moduli-Dimension Ceiling (All $g_0 \ge 0$, All $d \ge 1$)

Since every $\rho$-effective branch point satisfies $\mathrm{rk}(\rho(g_j) - I_d) \ge 1$, equation $(\star)$ immediately implies:
$$r_{\mathrm{eff}} \le \sum_{j=1}^{r_{\mathrm{eff}}} \mathrm{rk}(\rho(g_j) - I_d) = 2n - (2g_0 - 2)d.$$
Substituting this into $\dim \mathcal{M}_{g_0, r_{\mathrm{eff}}}$ yields the **Master Comparison Theorem**:

| Base Genus $g_0$ | Effective Moduli $\dim \mathcal{M}_{g_0, r_{\mathrm{eff}}}$ | Exact Upper Bound (from $(\star)$) | Effect of Increasing $d$ | Target $\dim \mathcal{M}_n(K) = n^2$ ($n=2, 3, 4$) |
| :--- | :--- | :--- | :--- | :--- |
| **$g_0 = 0$ ($\mathbb{P}^1$)** | $r_{\mathrm{eff}} - 3$ | **$2n + 2d - 3$** | **$+2d$ BONUS** (higher $d$ helps!) | $n=3$: beats $9$ for $d \ge 4$; $n=4$: beats $16$ for $d \ge 6$ |
| **$g_0 = 1$ (elliptic)** | $r_{\mathrm{eff}}$ (for $r_{\mathrm{eff}} \ge 1$) | **$2n$** | **Independent of $d$** | $n=2$: $4 = 4$ (exact); **$n=3$: $6 < 9$ (NO-GO)**; **$n=4$: $8 < 16$ (NO-GO)** |
| **$g_0 \ge 2$ (higher genus)** | $3g_0 - 3 + r_{\mathrm{eff}}$ | **$2n + (g_0 - 1)(3 - 2d)$** | **$-2(g_0-1)d$ PENALTY** for $d \ge 2$! | For $d \ge 2$: strictly $< 2n < n^2$ for all $n \ge 3$! |

### 3. Why $g_0 = 1$ Fails Completely for Weil Sixfolds ($n=3$) and Eightfolds ($n=4$)

- **Diagnosis of the Wave 4 hypothesis:** It is tempting to think that removing the $-2d$ term in $g_0 = 1$ helps reach $r = 10$ or $r = 11$ branch points. In reality, **removing $-2d$ destroys the budget**: at $g_0 = 1$, $\sum_{j=1}^{r_{\mathrm{eff}}} \mathrm{rk}(\rho(g_j) - I_d) = 6$ forces $r_{\mathrm{eff}} \le 6$ (never $10$ or $11$!).
- **No non-Galois escape:** If $P$ is a simple Prym–Tyurin factor of a non-Galois cover $Y \to C_0$, passing to the Galois closure $\widetilde{C} \to C_0$ decomposes $J(Y)$ into $G$-isotypic factors, so $P$ still arises from an irreducible $\rho$ of $G$ and obeys the **exact same ceiling** $\dim(\text{image}) \le 2n$.
- **No reducible escape:** If $\rho = \rho_1 \oplus \rho_2$ is reducible, $P_\rho \sim P_{\rho_1} \times P_{\rho_2}$ is non-simple and lands in a proper product Shimura subvariety $\mathcal{M}_{n_1}(K) \times \mathcal{M}_{n_2}(K) \subsetneq \mathcal{M}_n(K)$.
- **What $g_0 = 1$ CAN do:**
  1. At $n = 2$ (Weil fourfolds): $r_{\mathrm{eff}} = 4 = \dim \mathcal{M}_2(K)$ is achieved **iff** all $4$ local monodromies are complex reflections ($\mathrm{rk}(g_j - I_d) = 1$) with $[a,b] g_1 g_2 g_3 g_4 = 1$. (Already superseded for the Hodge conjecture by Markman `arXiv:2502.03415`.)
  2. Proper PEL Shimura subvarieties of dimension $\le 6$ inside $\mathcal{M}_3(K)$ (as classified in Frediani–Penegini–Porru `arXiv:1508.00730`), which **cannot** prove the Hodge conjecture for the generic Weil sixfold.

### 4. The Unique Higher-Genus Equality: $g_0 = 4, d = 1, r_{\mathrm{eff}} = 0$ (Étale Cyclic Covers)

For $g_0 \ge 2$, the term $(g_0 - 1)(3 - 2d)$ is positive **if and only if $d = 1$** (abelian/cyclic covers). For $d = 1$:
- $r_{\mathrm{eff}} = 2n - 2g_0 + 2 \ge 0 \implies g_0 \le n + 1$.
- $\dim \mathcal{M}_{g_0, r_{\mathrm{eff}}} = 2n + g_0 - 1 \le 3n$, with maximum at **$g_0 = n + 1, r_{\mathrm{eff}} = 0$** (unramified cyclic covers $\widetilde{C} \to C_0$).
- Comparing $3n$ with $n^2$:
  - **$n = 2$ ($g_0 = 3$):** $6 > 4$ (2D fibers — Schoen's classical étale triple cover of a genus-$3$ curve).
  - **$n = 3$ ($g_0 = 4$):** **$9 = 9$ (exact equality!)**. By Chevalley–Weil for an étale cover, $H^{1,0}(\widetilde{C})_\chi$ has dimension $g_0 - 1 = 3$ for every nontrivial character $\chi$ of $\mathbb{Z}/m\mathbb{Z}$ ($m \ge 3$), giving **automatic balanced signature $(3,3)$** (e.g. $m = 3$ for $K = \mathbb{Q}(\sqrt{-3})$, $m = 4$ for $K = \mathbb{Q}(i)$).
  - **$n \ge 4$:** $3n < n^2$ ($12 < 16$ at $n = 4$), so higher-genus covers fail for all $n \ge 4$.
- **Why $g_0 = 4, d = 1, r = 0$ does NOT reach non-split $d = -2$:** For an unramified cyclic cover $\widetilde{C} \to C_0$, the symplectic form on $H_1(C_0, \mathbb{Z}) \cong \mathbb{Z}^{2g_0}$ induces a **hyperbolic (split)** Hermitian form on $H^1(P, \mathbb{Q}) \cong K^{2(g_0 - 1)}$ (of determinant $(-1)^{g_0 - 1}$, i.e. split discriminant). Thus étale cyclic covers of genus-$4$ curves only hit the **split** component $\mathcal{M}_3^{\mathrm{split}}(K)$, whose Weil classes are **already proved algebraic** by Markman (`arXiv:2502.03415`).

---

## (c) Ruthless Audit of Brauer-Induction Cycle Transfer on $\bigwedge_K^{2n} H^1(P)$

Both `hexagon:2610.00386v1` and `hexagon:2610.00387` (`[UNVERIFIED PREPRINT (HEURISTIC ONLY)]`) invoke **Brauer's induction theorem** in connection with a transfer theorem for Weil classes on Prym–Tyurin factors $P_\rho \subset J(\widetilde{C})$. Specifically, the verified abstract summary states:

> *"If every local monodromy of a transfer datum is conjugate to its inverse, the lattice condition of the transfer theorem follows from Brauer's induction theorem."*

We audit **both** the valid $H^1$/lattice role of Brauer induction and the **fatal obstructions** if Brauer induction is conflated with cycle transfer in middle cohomology $H^{2n}(P_\rho)$.

### 1. What Brauer Induction & Kani–Rosen Actually Give (100% Valid on $H^1$ & $R(G)$)

1. **Additive $H^1$ decomposition (Kani–Rosen 1989; Lange–Recillas 2004; Rojas 2007):**
   Brauer's induction theorem expresses any irreducible character $\chi_\rho \in R(G)$ as an **integer** virtual combination
   $$\chi_\rho = \sum_i c_i \, \mathrm{Ind}_{H_i}^G(\psi_i), \qquad c_i \in \mathbb{Z},$$
   where each $H_i \le G$ is an elementary subgroup and $\psi_i: H_i \to \mathbb{C}^\times$ is a 1-dimensional character.
   Because $H^1(\widetilde{C}, \mathbb{Q})$ is an **additive** functor of $\chi \in R(G)$, this induces a virtual isogeny relation in $K_0(\mathrm{AV} \otimes \mathbb{Q})$:
   $$[P_\rho]^{\oplus d} \quad (\text{or } [J(\widetilde{C})_\rho]) = \sum_i c_i \, [A_i],$$
   where $A_i := P(\widetilde{C}/\ker\psi_i \to \widetilde{C}/H_i)_{\psi_i}$ is the $\psi_i$-isotypic Prym factor of the cyclic cover $\widetilde{C}/\ker\psi_i \to \widetilde{C}/H_i$.
2. **Automatic Balanced Signature under $g_j \sim g_j^{-1}$:**
   If every local monodromy $g_j$ is conjugate to $g_j^{-1}$ in $G$, then for every character $\chi$ of $G$, the eigenvalues of $\chi(g_j)$ come in complex-conjugate pairs $\{\zeta, \zeta^{-1}\}$. In Chevalley–Weil:
   $$\mathrm{mult}(\chi, H^{1,0}(\widetilde{C})) = -d_\chi + \sum_{j=1}^r \sum_{k=1}^{m_j - 1} \frac{k}{m_j} \mathrm{mult}(\zeta_{m_j}^k, \chi(g_j)) = -d_\chi + \frac{1}{2} \sum_{j=1}^r \mathrm{rk}(\chi(g_j) - I_{d_\chi}) = \frac{1}{2}\dim_\mathbb{C} H^1_{\mathrm{par}}(\mathbb{P}^1 \setminus D, \mathbb{V}_\chi).$$
   Hence **every** representation $\chi \in R(G)$ automatically has balanced Hodge signature $(n_\chi, n_\chi)$!
3. **Homomorphism property for discriminants / lattice invariants:**
   Because the determinant of a direct sum of Hermitian spaces is **multiplicative** ($\det(V \oplus W) = \det(V)\det(W)$), the discriminant map
   $$\chi \longmapsto \mathrm{disc}\bigl(H^1_{\mathrm{par}}(\mathbb{P}^1 \setminus D, \mathbb{V}_\chi)\bigr) \in \mathbb{Q}^\times / N_{K/\mathbb{Q}}(K^\times)$$
   (and analogously any $\mathbb{Z}$-linear lattice/period/class-group invariant defined on $R(G)$) **is** a group homomorphism on balanced virtual characters. Therefore, Brauer's induction theorem **can validly reduce a lattice/discriminant/integrality condition on $\rho$ to elementary subgroups $(H_i, \psi_i)$**.

### 2. Three Fatal Obstructions to Transferring Weil Classes via Brauer Induction Alone

If one attempts to use Brauer's induction theorem to **transfer algebraic Weil classes** from the cyclic-cover Pryms $A_i$ to $P_\rho$ in middle cohomology $W_K(P_\rho) = \bigwedge_K^{2n} H^1(P_\rho, \mathbb{Q}) \subset H^{2n}(P_\rho, \mathbb{Q})$, the argument fails at three distinct points:

1. **Obstruction 1 — Nonlinearity of Exterior Powers ($\bigwedge_K^{2n}$ is a $\lambda$-ring operation, NOT additive):**
   For any direct sum $V \oplus W$,
   $$\bigwedge_K^{2n}(V \oplus W) = \bigoplus_{a+b = 2n} \bigwedge_K^a V \otimes_K \bigwedge_K^b W \neq \bigwedge_K^{2n} V \oplus \bigwedge_K^{2n} W.$$
   A virtual relation $\chi_\rho = \sum c_i \mathrm{Ind}_{H_i}^G(\psi_i)$ in $R(G)$ does **not** express $W_K(P_\rho)$ as a linear combination of $W_K(A_i)$. Even for a genuine (unsigned) isogeny $P_\rho \times B \sim \prod A_i$, the middle cohomology mixes cross-terms $\bigwedge^a H^1(P_\rho) \otimes \bigwedge^b H^1(B)$.

2. **Obstruction 2 — Krull–Schmidt Collapse & Dimension Inflation of $A_i$:**
   For a generic (hence **simple**, $\mathrm{End}^0(P_\rho) = K$) Weil $2n$-fold $P_\rho$, Poincaré complete reducibility / Krull–Schmidt in $\mathrm{AV} \otimes \mathbb{Q}$ implies that $P_\rho$ cannot decompose into smaller abelian varieties; instead, for any $(H_i, \psi_i)$ with $m_i = \langle \rho|_{H_i}, \psi_i \rangle_{H_i} \ge 1$, $P_\rho^{m_i}$ sits as a direct summand inside the **strictly larger** cyclic-cover Prym $A_i$:
   $$A_i \sim P_\rho^{m_i} \times B_i, \qquad \dim A_i = \sum_{\sigma \in \widehat{G}} \langle \sigma|_{H_i}, \psi_i \rangle_{H_i} \cdot \dim P_\sigma \gg 2n.$$
   Simply embedding $P_\rho$ as an isogeny factor of a larger Jacobian/Prym $A_i$ gives **no** algebraicity of $W_K(P_\rho)$ (every abelian variety is an isogeny factor of a Jacobian!).

3. **Obstruction 3 — The $K^\times$-Weight Obstruction to Polarization Contraction (Why Only Schoen Compensation Works):**
   Suppose $A_i \sim P_\rho \times B_i$ with both $P_\rho$ and $B_i$ of Weil type for $K$ (which is forced when $g_j \sim g_j^{-1}$!). Then:
   $$W_K(A_i) = \bigwedge_K^{\dim P_\rho + \dim B_i} H^1(A_i) = W_K(P_\rho) \otimes_K W_K(B_i) \subset H^{\dim P_\rho + \dim B_i}(A_i).$$
   Can we contract a Weil class in $W_K(A_i)$ with a power of a polarization $\Theta_{B_i}^m \in H^{2m}(B_i)$ ($2m = \dim B_i$) to recover $W_K(P_\rho)$? **NO!**
   - Under $\alpha \in K^\times$, $W_K(B_i) = \bigwedge_K^{2m} H^1(B_i)$ transforms by the character $\alpha \mapsto \alpha^{2m}$.
   - A $K$-Hermitian polarization $\Theta_{B_i} \in H^{1,1}(B_i)$ transforms by $\alpha \mapsto \alpha \bar{\alpha} = N_{K/\mathbb{Q}}(\alpha)$, so $\Theta_{B_i}^m$ transforms by $(\alpha\bar{\alpha})^m$.
   - Since $\alpha^{2m} \neq (\alpha\bar{\alpha})^m$ on $K^\times$ for every $m \ge 1$, **$W_K(B_i)$ and $\Theta_{B_i}^m$ lie in orthogonal $K^\times$-isotypic subspaces of $H^{2m}(B_i)$**!
   - **Consequence:** Contracting $W_K(A_i)$ to $W_K(P_\rho)$ requires an **algebraic Weil class in $W_K(B_i)^\vee$**, NOT a polarization! This is **Schoen's compensation mechanism**, which is automatic **only** when $\dim B_i = 2$ (where $W_K(B_i) \subset H^{1,1}(B_i)$ is algebraic by the Lefschetz $(1,1)$ theorem), or when $B_i$ itself has already-known algebraic Weil classes.

### 3. Verdict on `hexagon:2610.00386v1` / `2610.00387`

- **If** `hexagon:2610.00386v1` uses Brauer induction **strictly** to verify an $H^1$-level lattice/discriminant condition (while obtaining the actual algebraic cycle in $H^{2n}(P_\rho)$ from a **separate** geometric mechanism — e.g., an explicit correspondence, secant sheaf, or degeneration/monodromy argument), then the Brauer step itself is mathematically sound — **but** the actual cycle-construction step must be independently verified (we have no verified proof of that mechanism in peer-reviewed literature).
- **If** `hexagon:2610.00386v1` claims that Brauer induction transfers algebraic Weil classes from $\widetilde{C}/H_i$ to $P_\rho$, that claim is **mathematically false** by Obstructions 1–3.

---

## (d) Concrete Next-Round Computational Tests for Slot 1

Given the two decisive findings above (higher-genus $g_0 \ge 1$ is closed for non-split Weil sixfolds/eightfolds, and Brauer induction cannot bypass $H^{2n}$ cycle construction), Slot 1 should focus on **three high-leverage computational tests**:

1. **Test 1 — Exact $G_{34}$ ($d = 6$, $g_0 = 0$) Transfer & Complement Audit:**
   - For the Wave 3 $G_{34}$ rank-6 reflection tuple ($r = 13$ for direct $d = -2$ Weil sixfolds; $r = 20$ for split Weil eightfolds), compute the **full isotypic decomposition** of $H^1(\widetilde{C}, \mathbb{Q})$ across all irreducible representations $\sigma \in \widehat{G}_{34}$, and check whether **any** elementary subgroup $(H_i, \psi_i)$ in a Brauer decomposition of $\chi_6$ has $\dim B_i = \dim A_i - \dim P_{\chi_6} \le 2$ (the **only** case where Schoen compensation works automatically on $A_i$!).
   - Expected outcome: $\dim A_i \gg 6$ for every elementary subgroup $H_i \le G_{34}$, quantitatively confirming Obstruction 2 & 3 on the actual $G_{34}$ cover.

2. **Test 2 — Explicit Hermitian Discriminant Verification for $G_{34}$ ($r = 13$ and $r = 20$) via Brauer Homomorphism:**
   - Use the **valid** additive-to-multiplicative discriminant homomorphism $\chi \mapsto \mathrm{disc}(H^1_{\mathrm{par}}(\mathbb{P}^1 \setminus D, \mathbb{V}_\chi)) \in \mathbb{Q}^\times / N_{K/\mathbb{Q}}(K^\times)$ on $G_{34}$ (where every order-$2$ reflection satisfies $g_j = g_j^{-1}$, so $g_j \sim g_j^{-1}$ holds automatically!) to verify independently whether the $r = 13$ reflection tuple genuinely hits the **non-split** discriminant $d = -2$ for $K = \mathbb{Q}(\sqrt{-3})$ (and check all $2^{\text{rank}}$ Hurwitz braid orbits for discriminant classes).

3. **Test 3 — Infinitesimal Torelli / Dominance Check for the Unique $g_0 = 4, d = 1$ Split Sixfold Case:**
   - On a generic non-hyperelliptic genus-$4$ curve $C_0 = Q \cap F_3 \subset \mathbb{P}^3$ with a nontrivial $3$-torsion line bundle $\eta \in \mathrm{Pic}^0(C_0)[3] \setminus \{\mathcal{O}\}$ (resp. $4$-torsion for $K = \mathbb{Q}(i)$), verify symbolically that the multiplication map
     $$H^0(C_0, \omega_{C_0} \otimes \eta) \otimes H^0(C_0, \omega_{C_0} \otimes \eta^{-1}) \longrightarrow H^0(C_0, \omega_{C_0}^{\otimes 2}) \qquad (3 \times 3 \to 9)$$
     is an isomorphism (confirming dominance of $\mathcal{R}_4^{(3)} \to \mathcal{M}_3^{\mathrm{split}}(\mathbb{Q}(\sqrt{-3}))$), and check whether Patel–Zhang's unramified geometric class field theory cycle (`arXiv:2506.13729`) recovers a non-zero Weil class on this 9-dimensional split family.
