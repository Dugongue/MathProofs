# Slot L3 Crossover Report: Universal Abelian Gromov–Witten Theory (`2608.16737`), Modular Noether–Lefschetz Series (`2611.37860`), & Reduced Curve-Counting Cycles on $A_4, A_6$

**Scope:** Deep extraction of Georg Oberdieck (`arXiv:2608.16737`, Aug 2026) and Luis García–François Greer–Aitor Iribar López (`arXiv:2611.37860`, Nov 2026), together with the reduced abelian Gromov–Witten (GW) and Calabi–Yau 4-fold (DT4 / GW) literature (1998–Nov 2026); rigorous geometric audit of Proposal 2 ($\mathcal{M}_3(K, d) \cap \mathsf{NL}_{6,m}$); and structural dimension/obstruction analysis of whether reduced GW curve-counting can produce higher-dimensional cycles on abelian fourfolds and sixfolds.

> **Epistemic Hygiene Note:** Every arXiv identifier in this report was verified via web search. Each entry is tagged `VERIFIED ARXIV / PEER-REVIEWED`, `HUMAN PREPRINT`, or `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`. No unverified AI preprints are relied upon for any theorem or reduction below.

---

## 1. Verified Literature Table

| Ref | Authors (Year) | Title | Identifier / Venue | Epistemic Status | Core Relevance to Slot L3 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **[BL99]** | J. Bryan, N. C. Leung (1998/1999) | *Generating functions for the number of curves on Abelian surfaces* | `arXiv:math/9802125`; *Duke Math. J.* 99 (1999) | `VERIFIED ARXIV / PEER-REVIEWED` | First reduced GW curve counts on abelian surfaces (primitive classes); proves Göttsche's quasimodular formulas via family GW + degeneration. |
| **[KL13]** | Y.-H. Kiem, J. Li (2010/2013) | *Localizing virtual cycles by cosections* | `arXiv:1007.3085`; *J. Amer. Math. Soc.* 26 (2013) | `VERIFIED ARXIV / PEER-REVIEWED` | Foundational cosection localization machine producing reduced virtual fundamental classes $[\cdot]^{\mathrm{red}}$ from holomorphic $2$-forms / semiregularity. |
| **[BOPY18]** | J. Bryan, G. Oberdieck, R. Pandharipande, Q. Yin (2015/2018) | *Curve counting on abelian surfaces and threefolds* | `arXiv:1506.00841`; *Algebraic Geometry* (2018) | `VERIFIED ARXIV / PEER-REVIEWED` | Reduced GW/PT curve counting on abelian surfaces and threefolds; primitive all-genus evaluations, quasimodularity, and multiple-cover conjectures. |
| **[Obe16]** | G. Oberdieck (2016) | *On reduced stable pair invariants* | `arXiv:1605.04631` | `VERIFIED ARXIV / PEER-REVIEWED` | Reduced stable pair obstruction theory via cosections and semiregularity on holomorphic symplectic / abelian targets. |
| **[OS16]** | G. Oberdieck, J. Shen (2016) | *Reduced Donaldson–Thomas invariants and the ring of dual numbers* | `arXiv:1612.03102` | `VERIFIED ARXIV / PEER-REVIEWED` | Algebraic construction of reduced DT invariants via dual-number deformations / semiregularity. |
| **[OP18a]** | G. Oberdieck, A. Pixton (2017/2018) | *Holomorphic anomaly equations and the Igusa cusp form conjecture* | `arXiv:1706.10100`; *Invent. Math.* | `VERIFIED ARXIV / PEER-REVIEWED` | Solves reduced GW of $S \times E$ (primitive); proves cycle-valued quasimodularity & HAE for GW classes of elliptic curves. |
| **[OP18b]** | G. Oberdieck, A. Pixton (2017/2019) | *Gromov–Witten theory of elliptic fibrations: Jacobi forms and holomorphic anomaly equations* | `arXiv:1709.01481`; *Geom. Topol.* | `VERIFIED ARXIV / PEER-REVIEWED` | Quasi-Jacobi forms and HAE for relative GW potentials of elliptic fibrations (including abelian surface fibrations). |
| **[CMT18]** | Y. Cao, D. Maulik, Y. Toda (2018) | *Genus zero Gopakumar–Vafa type invariants for Calabi–Yau 4-folds* | `arXiv:1801.02513`; *Adv. Math.* 338 (2018) | `VERIFIED ARXIV / PEER-REVIEWED` | Formulates DT4 / PT1 interpretation of Klemm–Pandharipande genus-0 GV invariants for CY4-folds. |
| **[OPT18]** | G. Oberdieck, D. Piyaratne, Y. Toda (2018) | *Donaldson–Thomas invariants of abelian threefolds and Bridgeland stability conditions* | `arXiv:1808.02735` | `VERIFIED ARXIV / PEER-REVIEWED` | Reduced DT invariants of abelian threefolds via Bridgeland wall-crossing. |
| **[CK19]** | Y. Cao, M. Kool (2019) | *Curve counting and DT/PT correspondence for Calabi–Yau 4-folds* | `arXiv:1903.12171`; *Adv. Math.* | `VERIFIED ARXIV / PEER-REVIEWED` | Hilbert schemes of curves and DT4/PT1 correspondences on CY4-folds. |
| **[Bue19]** | T.-H. Buelles (2019) | *Gromov–Witten classes of K3 surfaces* | `arXiv:1912.00389` | `VERIFIED ARXIV / PEER-REVIEWED` | Cycle-valued reduced GW classes of K3 surfaces respect tautological rings via monodromy. |
| **[BB21]** | Y. Bae, T.-H. Buelles (2020/2021) | *Curves on K3 surfaces in divisibility 2* | `arXiv:2006.00862`; *Forum Math. Sigma* 9 (2021) | `VERIFIED ARXIV / PEER-REVIEWED` | Proves MPT conjecture & HAE for reduced GW of K3 surfaces in divisibility 2 ($\Gamma_0(2)$ quasimodular forms) via degeneration + DR relations. |
| **[OT23]** | J. Oh, R. P. Thomas (2020/2023) | *Counting sheaves on Calabi–Yau 4-folds, I* (and *II*, `2305.16441`) | `arXiv:2009.05542`; *Duke Math. J.* 172 (2023) | `VERIFIED ARXIV / PEER-REVIEWED` | Algebraic virtual fundamental class for CY4 moduli of sheaves via localized square-root Euler classes of $\mathrm{SO}(r, \mathbb{C})$ bundles. |
| **[KP23]** | Y.-H. Kiem, H. Park (2020/2023) | *Localizing virtual cycles for Donaldson–Thomas invariants of Calabi–Yau 4-folds* | `arXiv:2012.13167`; *J. Algebraic Geom.* (2023) | `VERIFIED ARXIV / PEER-REVIEWED` | Isotropic cosection localization and reduced Oh–Thomas virtual classes $[\cdot]^{\mathrm{vir}}_{\mathrm{red}}$ for DT4 (vanishing on hyperkähler 4-folds). |
| **[Obe22]** | G. Oberdieck (2021/2022) | *Gromov–Witten theory and Noether–Lefschetz theory for holomorphic-symplectic varieties* | `arXiv:2102.11622`; *Forum Math. Sigma* | `VERIFIED ARXIV / PEER-REVIEWED` | Links family GW invariants, Noether–Lefschetz numbers, and reduced GW invariants for holomorphic-symplectic varieties (with abelian appendices). |
| **[Nes21a/b]** | D. Nesterov (2021) | *Quasimaps to moduli spaces of sheaves* / *...on a K3 surface* | `arXiv:2111.11417`; `arXiv:2111.11425` | `VERIFIED ARXIV / PEER-REVIEWED` | Quasimap wall-crossing with surjective cosections relating reduced GW of sheaf moduli spaces and reduced DT/PT of $S \times C$. |
| **[BKP22/24]** | Y. Bae, M. Kool, H. Park (2022, 2024) | *Counting surfaces on Calabi–Yau 4-folds I: Foundations* / *II: $\mathrm{DT}-\mathrm{PT}_0$ correspondence* | `arXiv:2208.09474`; `arXiv:2402.06526` | `HUMAN PREPRINT` | **Surface counting on CY4-folds** via reduced Oh–Thomas cycles on Hilbert schemes / stable pairs of 2D subschemes; deformation invariance along Hodge loci. |
| **[CMOP24]** | S. Canning, S. Molcho, D. Oprea, R. Pandharipande (2024/2025) | *Tautological projection for cycles on the moduli space of abelian varieties* | `arXiv:2401.15768`; *Algebraic Geometry* (2025) | `VERIFIED ARXIV / PEER-REVIEWED` | Canonical projection $\mathsf{taut}: \mathrm{CH}^*(\mathcal{A}_g)_\mathbb{Q} \to R^*(\mathcal{A}_g)$ via $\lambda_g|_{\partial \overline{\mathcal{A}}_g} = 0$. |
| **[GL24]** | F. Greer, C. Lian (2024) | *$d$-elliptic loci and the Torelli map* | `arXiv:2404.10826`; *Math. Res. Lett.* | `VERIFIED ARXIV / PEER-REVIEWED` | Connects genus-1 family GW virtual classes to Torelli pullbacks of $d$-elliptic Noether–Lefschetz loci $[\mathsf{NL}_{g,d}]$ on $\mathcal{A}_g$. |
| **[IL24]** | A. Iribar López (2024/2025) | *Noether–Lefschetz cycles on the moduli space of abelian varieties* | `arXiv:2411.09910`; to appear *Forum Math. Pi* | `VERIFIED ARXIV / PEER-REVIEWED` | $\mathsf{taut}$ is a ring homomorphism on the non-simple locus; proves $[\mathcal{A}_1 \times \mathcal{A}_{g-1}]$ non-tautological for $g=12$ and even $g \ge 16$; proves Greer–Lian after $\mathsf{taut}$. |
| **[Mar25]** | E. Markman (Feb 2025) | *Cycles on abelian $2n$-folds of Weil type from secant sheaves on abelian $n$-folds* | `arXiv:2502.03415` | `HUMAN PREPRINT` | Constructs algebraic Weil classes $W_K(A_{2n})$ for split Weil $2n$-folds via Chern classes of secant sheaves on $A_n$. |
| **[OP26]** | G. Oberdieck, R. Pandharipande (May 2026) | *The multiple cover formula for K3 and abelian surfaces* | `arXiv:2605.30008` | `HUMAN PREPRINT` | Proves descendent multiple cover formulas for K3 and abelian surfaces conditional on families GW/PT for $(S \times \mathbb{P}^1 / S_0 \cup S_\infty)$; proves reduced DT/PT wall-crossing. |
| **[Obe26]** | G. Oberdieck (app. B. Williams) (Aug 2026) | *Gromov–Witten theory of abelian varieties in families and modular forms* | `arXiv:2608.16737` | `HUMAN PREPRINT` | **Target 1:** GW theory of the universal abelian variety $\mathcal{X}_h \to \mathcal{A}_h$; conjectures cycle-valued $\mathrm{SL}_2(\mathbb{Z})$ quasimodularity & HAE; proves genus 2 after $\mathsf{taut}$ via quotient GW invariants & Shimura lifts. |
| **[KT26]** | I. Karpov, F. Thimm (Nov 2026) | *Universal Curve Counting in Calabi–Yau 4-folds* | `arXiv:2611.02717` | `HUMAN PREPRINT` | Extends Pardon's universal curve-counting to CY4-folds; proves corrected GW/PT correspondence with primary descendants (CMT) and Klemm–Pandharipande GV integrality. |
| **[GGIL26]** | L. García, F. Greer, A. Iribar López (Nov 2026) | *Symplectic Noether–Lefschetz modularity* | `arXiv:2611.37860` | `HUMAN PREPRINT` | **Target 2:** $\sum_d [\mathsf{NL}_{g,d}] q^d$ is a weight-$2g$ modular form valued in $H^{2g-2}(\mathcal{A}_g, \mathbb{Q})$; modularity gives **all** relations for $g \in \{2,\dots,7,12\}$ and even $16 \le g \le 6000$. |

---

## 2. Target 1: Deep Extraction of Oberdieck (`arXiv:2608.16737`) & Reduced Abelian GW Theory

### 2.1 Exact Theorems and Structure of Oberdieck (`arXiv:2608.16737`)
In **[Obe26]** (*Gromov–Witten theory of abelian varieties in families and modular forms*, with an appendix by Brandon Williams), Oberdieck shifts the enumerative geometry of abelian varieties from a fixed abelian surface/threefold ([BL99], [BOPY18], [OP26]) to the **universal principally polarized abelian variety** $\pi: \mathcal{X}_h \to \mathcal{A}_h$ of arbitrary dimension $h$:

1. **Family GW Classes vs. Fixed-Fiber Vanishing:**
   On a *fixed* abelian $h$-fold $A$, the unreduced virtual class $[\overline{M}_{g,n}(A, \beta)]^{\mathrm{vir}}$ vanishes identically for $\beta \neq 0$ because holomorphic $2$-forms $H^{2,0}(A)$ (of dimension $\binom{h}{2}$) induce surjective cosections of the obstruction sheaf ([KL13], [BOPY18]). Passing to the **relative moduli space** $\overline{M}_{g,n}(\mathcal{X}_h / \mathcal{A}_h, d)$ over $\mathcal{A}_h$ (parametrizing stable maps into fibers of $\pi: \mathcal{X}_h \to \mathcal{A}_h$ of fixed degree $d = \int_\beta \theta$ against the principal polarization $\theta$) has virtual dimension
   $$\mathrm{vdim}\big(\overline{M}_{g,n}(\mathcal{X}_h / \mathcal{A}_h, d)\big) = \dim \mathcal{A}_h + (1 - g)(h - 3) + n = \binom{h+1}{2} + (1 - g)(h - 3) + n.$$
   Deforming the fiber inside $\mathcal{A}_h$ **absorbs** the Noether–Lefschetz obstructions of non-tautological curve classes $\beta$, so the pushforward of $[\overline{M}_{g,n}(\mathcal{X}_h / \mathcal{A}_h, d)]^{\mathrm{vir}}$ (capped with insertions from $\mathcal{X}_h^n$ and $\psi$-classes) to $\mathrm{CH}^*(\mathcal{A}_h)$ and $\mathrm{CH}^*(\mathcal{X}_h)$ is **non-zero** and supported over Noether–Lefschetz loci!

2. **Main Conjectures of [Obe26]:**
   - **Cycle-Valued Quasimodularity:** Summed over the polarization degree $d$, the generating series of Gromov–Witten classes of $\mathcal{X}_h \to \mathcal{A}_h$ form **cycle-valued quasimodular forms for $\mathrm{SL}_2(\mathbb{Z})$** (generalizing the genus-1 elliptic curve case [OP18a] to arbitrary fiber dimension $h$).
   - **Holomorphic Anomaly Equation (HAE):** These generating series satisfy a cycle-valued holomorphic anomaly equation controlling their dependence on the quasi-modular Eisenstein series $E_2(\tau)$.

3. **Main Proven Results of [Obe26]:**
   - **Genus $g = 1$ Specialization:** For $g = 1$, a fiber curve of degree $d$ is an elliptic curve $E \to A_h$ of degree $d$, which exists precisely over the codimension-$(h-1)$ Noether–Lefschetz locus $\mathsf{NL}_{h,d} \subset \mathcal{A}_h$. Inserting a fiber point class $\mathrm{ev}_1^*(\theta^h / h!)$ (codimension $h$) in $\overline{M}_{1,1}(\mathcal{X}_h / \mathcal{A}_h, d)$ yields a class of dimension $\dim \mathcal{A}_h + 1 - h = \dim \mathsf{NL}_{h,d}$ pushing forward to a multiple of $[\mathsf{NL}_{h,d}] \in \mathrm{CH}^{h-1}(\mathcal{A}_h)$. Thus [Obe26]'s genus-1 conjecture specializes directly to the Greer–Lian conjecture ([GL24]), proven after tautological projection $\mathsf{taut}$ by Iribar López ([IL24]) and unconditionally in cohomology by [GGIL26].
   - **Genus $g = 2$ Theorem (Main Technical Achievement):** Oberdieck **proves both conjectures (quasimodularity and HAE) in genus $g = 2$ after applying the [CMOP24] tautological projection $\mathsf{taut}: \mathrm{CH}^*(\mathcal{A}_h)_\mathbb{Q} \to R^*(\mathcal{A}_h)$**.
   - **Quotient Gromov–Witten Invariants & Shimura Lift Formula:** To achieve the genus-2 proof, Oberdieck introduces **quotient Gromov–Witten invariants**, indexed by the characteristic polynomial of the curve class (encoding the endomorphism/isogeny type of the abelian surface $\mathrm{Jac}(C_2) \to A_h$). Under explicit degree conditions, these quotient invariants determine all descendent GW invariants, and their tautological projections are given explicitly by the **Shimura lift of a product of two Eisenstein series** (via a modular identity proved in the joint appendix with Brandon Williams).

### 2.2 Behavior of $[\overline{M}_{g,n}(A_h, \beta)]^{\mathrm{red}}$ on Abelian Fourfolds ($h = 4$) and Sixfolds ($h = 6$)
Let $A_h$ be a fixed abelian $h$-fold with $h^{2,0}(A_h) = \binom{h}{2}$ ($6$ for $h=4$; $15$ for $h=6$). The reduced obstruction theory removes $r(\beta) \le \binom{h}{2}$ trivial obstruction summands arising from surjective cosections $\mathrm{Ob} \to H^{2,0}(A_h)^\vee$ ([KL13], [BOPY18], [Obe16]). The reduced virtual dimension is:
$$\mathrm{vdim}^{\mathrm{red}}\big(\overline{M}_{g,n}(A_h, \beta)\big) = (1 - g)(h - 3) + n + r(\beta), \qquad r(\beta) \le \binom{h}{2}.$$
Because $A_h$ acts freely by translation on $\overline{M}_{g,0}(A_h, \beta)$ (for $\beta \neq 0$), the **reduced virtual dimension modulo translations** is
$$\mathrm{vdim}^{\mathrm{red}}\big(\overline{M}_{g,0}(A_h, \beta) / A_h\big) = (1 - g)(h - 3) + r(\beta) - h.$$
For a **simple** abelian $h$-fold $A_h$, any non-constant map $f: C_g \to A_h$ from a smooth curve of genus $g$ must have $g \ge h$ (since $\mathrm{Alb}(C_g) = \mathrm{Jac}(C_g)$ has dimension $g$ and must dominate $A_h$). Plugging $g \ge h$ and the absolute maximum $r(\beta) = \binom{h}{2}$ into the formula gives an **exact Schottky-codimension identity**:
$$\mathrm{vdim}^{\mathrm{red}}\big(\overline{M}_{g,0}(A_h, \beta) / A_h\big) \le (1 - h)(h - 3) + \binom{h}{2} - h = -\frac{(h-2)(h-3)}{2} = -\mathrm{codim}_{\mathcal{A}_h}(\mathcal{J}_h).$$

| Dimension $h$ | $h^{2,0}(A_h) = \binom{h}{2}$ | Max $\mathrm{vdim}^{\mathrm{red}}(\overline{M}_{g,0}/A_h)$ for $g \ge h$ | Schottky codim $\binom{h-2}{2}$ | Pushforward Behavior to $\mathrm{CH}^*(\mathcal{X}_h)$ & $\mathrm{CH}^*(\mathcal{A}_h)$ |
| :---: | :---: | :---: | :---: | :--- |
| $h = 2$ | $1$ | $g - 2 \ge 0$ (grows with $g$) | $0$ | Rich non-trivial reduced counts in all genera ([BL99], [BOPY18], [OP26]). |
| $h = 3$ | $3$ | $0$ (independent of $g$) | $0$ | Rigid 0D reduced counts modulo $A_3$ in all genera ([BOPY18], [OPT18]). |
| **$h = 4$** | **$6$** | **$3 - g \le -1$** | **$1$** | **Strictly negative** on simple $A_4$! Non-vanishing only over Noether–Lefschetz loci ($g < 4$, e.g. $g = 1, 2$ in [Obe26]) or the Schottky divisor $\mathcal{J}_4$. |
| **$h = 6$** | **$15$** | **$12 - 3g \le -6$** | **$6$** | **Heavily negative ($\le -6$)** on simple $A_6$! Non-vanishing only over Noether–Lefschetz loci ($g < 6$) in families $\mathcal{X}_6 \to \mathcal{A}_6$. |

**Takeaway on Tautological vs. Non-Tautological Pushforwards:**
- In [Obe26], pushing forward family GW classes from $\overline{M}_{g,n}(\mathcal{X}_h / \mathcal{A}_h, d)$ to $\mathrm{CH}^*(\mathcal{A}_h)$ produces **non-tautological** Noether–Lefschetz cycles: at $g = 1$, $[\mathsf{NL}_{h,d}]$ (non-tautological at $h = 6$ by [COP24]/[GGIL26], detected by $\Delta_{12}$); at $g = 2$, abelian-surface Noether–Lefschetz loci $\mathsf{NL}^{(2)}_{h, \text{poly}}$ (codimension $2(h-2)$ in $\mathcal{A}_h$, i.e., codimension $4$ in $\mathcal{A}_4$ and codimension $8$ in $\mathcal{A}_6$).
- However, pushing forward to the fiber $\mathrm{CH}^*(A_h)$ of a **general simple** $A_4$ or $A_6$ yields **zero** (for $g < h$ the moduli space is empty; for $g \ge h$ the reduced virtual dimension modulo $A_h$ is strictly negative).

---

## 3. Target 2: Deep Extraction of GGIL26 (`arXiv:2611.37860`) & Geometric Audit of $\mathcal{M}_3(K, d) \cap \mathsf{NL}_{6,m}$

### 3.1 Exact Theorems of [IL24] (`arXiv:2411.09910`) and [GGIL26] (`arXiv:2611.37860`)
- **Iribar López ([IL24], `arXiv:2411.09910`, *Noether–Lefschetz cycles on the moduli space of abelian varieties*):**
  1. Proves that the [CMOP24] tautological projection $\mathsf{taut}: \mathrm{CH}^*(\mathcal{A}_g)_\mathbb{Q} \to R^*(\mathcal{A}_g)$ restricts to a **ring homomorphism** on cycles supported on the non-simple locus.
  2. Using Hecke correspondences and Torelli pullback, proves that $[\mathcal{A}_1 \times \mathcal{A}_{g-1}] = [\mathsf{NL}_{g,1}] \notin R^{g-1}(\mathcal{A}_g)$ for $g = 12$ and all even $g \ge 16$.
  3. Proves the Greer–Lian genus-1 family GW conjecture ([GL24]) after applying $\mathsf{taut}$.
- **García–Greer–Iribar López ([GGIL26], `arXiv:2611.37860`, Nov 27, 2026, *Symplectic Noether–Lefschetz modularity*):**
  1. **Modularity Theorem:** Let $\mathsf{NL}_{g,d} \subset \mathcal{A}_g$ (codimension $g - 1$) be the $d$-elliptic Noether–Lefschetz locus of ppavs admitting a degree-$d$ homomorphism from an elliptic curve (and more generally on $\mathcal{A}_g(N)$). The generating series
     $$\Phi_g(\tau) := \sum_{d \ge 0} [\mathsf{NL}_{g,d}]\, q^d \in H^{2g-2}(\mathcal{A}_g, \mathbb{Q})[[q]]$$
     is a **modular form of weight $2g$** (for $\mathrm{SL}_2(\mathbb{Z})$ at level $N=1$, and vector-valued at level $N$) valued in the rational cohomology $H^{2g-2}(\mathcal{A}_g, \mathbb{Q})$.
  2. **Proof Method:** Constructs capped homology classes using the **Borel–Serre boundary** in orthogonal arithmetic quotients, paired with **Kudla–Millson theta series** and **Mathai–Quillen forms**.
  3. **Completeness of Modular Relations:** Proves that for $g \in \{2, 3, 4, 5, 6, 7, 12\}$ and **all even $16 \le g \le 6000$**, modularity is the **complete and exclusive source of linear relations** among the classes $[\mathsf{NL}_{g,d}] \in H^{2g-2}(\mathcal{A}_g, \mathbb{Q})$. In particular, at $g = 6$:
     $$M_{12}(\mathrm{SL}_2(\mathbb{Z})) = \mathbb{C} E_{12} \oplus \mathbb{C} \Delta_{12} \implies \dim_\mathbb{Q} \mathrm{Span}\big\{[\mathsf{NL}_{6,d}]\big\}_{d \ge 0} = 2,$$
     where $E_{12}$ governs the tautological part $\mathsf{taut}([\mathsf{NL}_{6,d}])$ and the **Ramanujan cusp form $\Delta_{12}$** governs the unique non-tautological direction $[\mathsf{NL}_{6,d}]_{\mathrm{nt}} \in H^{10}(\mathcal{A}_6, \mathbb{Q})$.

### 3.2 Rigorous Geometric Audit of Proposal 2: $\mathcal{M}_3(K, d) \cap \mathsf{NL}_{6,m}$
In our prior report (`w_l3_tautological_ring_ag_non_tautological_cycles.md`), Proposal 2 proposed detecting the purely non-tautological Weil sixfold class $[\mathcal{M}_3(K, d)] \in H^{24}(\mathcal{A}_6, \mathbb{Q})$ (codimension $12$, with $\mathsf{taut}([\mathcal{M}_3(K, d)]) = 0$) by pairing it against $\sum_m [\mathsf{NL}_{6,m}] q^m \in H^{10}(\mathcal{A}_6)[[q]]$ and $\gamma \in R^4(\mathcal{A}_6)$ ($12 + 5 + 4 = 21 = \dim \mathcal{A}_6$).

A sharp geometric audit reveals **two major findings** — one a **crucial technical caveat (excess intersection + boundary)**, and one an **unexpected positive breakthrough (direct algebraic bridge to Markman's split Weil fourfolds!)**:

#### Finding 1: Complete Geometric Classification of $\mathcal{M}_3(K, d) \cap \mathsf{NL}_{6,m}$
Let $A_6 \in \mathcal{M}_3(K, d) \cap \mathsf{NL}_{6,m}$, so $A_6$ has $\mathcal{O}_K = \mathbb{Z}[\omega]$ action of signature $(3,3)$ and discriminant $d$, and contains an elliptic curve $E \subset A_6$ of polarization degree $m$. Let $B := E + \omega(E) \subset A_6$. Because $\omega$ satisfies a quadratic equation over $\mathbb{Z}$, $B$ is **always a $K$-invariant abelian subvariety of dimension $1$ or $2$**, yielding **exactly two exhaustive geometric strata**:

| Stratum of $\mathcal{M}_3(K, d) \cap \mathsf{NL}_{6,m}$ | Geometry of $B = E + \omega(E)$ & Orthogonal Complement $B^\perp$ | Actual Dimension | Expected Dim ($9 - 5 = 4$) | Excess Dimension | Status of Weil Classes $W_K(A_6)$ |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Case A (CM Elliptic)** $\omega(E) = E$ | $B = E$ has CM by $K$ (signature $(1,0)$ or $(0,1)$, rigid: $\dim = 0$); $B^\perp = A_5$ has $K$-action of signature **$(2,3)$ or $(3,2)$** ($\dim \mathcal{M}_{(2,3)}(K) = 2 \cdot 3 = 6$). | **$6$** | $4$ | **$+2$** | $A_5$ is not a Weil variety; $W_K(A_6) = \bigwedge^6_K H^1(A_6)$ mixes $H^1(E)$ and $H^1(A_5)$ (still Hodge, not directly split into $A_4$). |
| **Case B (Non-CM Elliptic)** $\omega(E) \neq E$ | $B \sim E^2$ is a $K$-invariant **abelian surface** of signature $(1,1)$ ($\dim = 1$); $B^\perp = A_4$ is a **Weil fourfold** of signature $(2,2)$ ($\dim \mathcal{M}_2(K, d') = 2 \cdot 2 = 4$). | **$5$** | $4$ | **$+1$** | **MAJOR POSITIVE:** When $d(B) \equiv d(A_6) \pmod{\mathrm{Nm}(K^\times)}$, $A_4$ is a **SPLIT Weil fourfold** ($d(A_4) \equiv +1$), where $W_K(A_4)$ is **100% algebraic by Markman (`2502.03415`)**! |

#### Finding 2: Algebraic Bridge $W_K(B \times A_4) = W_K(B) \wedge W_K(A_4)$ on Case B
On any Case B point $A_6 \sim B \times A_4$ (where $B$ has signature $(1,1)$ and $A_4$ has signature $(2,2)$):
$$W_K(A_6) = \bigwedge^6_K H^1(A_6, \mathbb{Q}) = \Big(\bigwedge^2_K H^1(B, \mathbb{Q})\Big) \otimes_K \Big(\bigwedge^4_K H^1(A_4, \mathbb{Q})\Big) = W_K(B) \wedge W_K(A_4).$$
- Since $\dim B = 2$, $W_K(B) \subset H^{1,1}(B, \mathbb{Q})$ is **unconditionally algebraic** by the Lefschetz $(1,1)$ theorem!
- A signature-$(1,1)$ Hermitian form on $K^2$ can realize **any** negative discriminant $d(B) < 0$ (e.g. $\mathrm{diag}(1, -2)$ gives $d(B) = -2$).
- Whenever $m$ is chosen so that $B = E + \omega(E)$ carries discriminant $d(B) \equiv -2 \pmod{\mathrm{Nm}(K^\times)}$ inside the **non-split** Weil sixfold locus $\mathcal{M}_3(K, -2)$, the complementary Weil fourfold $A_4 = B^\perp$ has discriminant
  $$d(A_4) \equiv \frac{d(A_6)}{d(B)} = \frac{-2}{-2} = +1 \pmod{\mathrm{Nm}(K^\times)},$$
  making $A_4$ a **split Weil fourfold**! By **Markman ([Mar25], `arXiv:2502.03415`)** (and Schoen / van Geemen), $W_K(A_4)$ is algebraic. Thus **every Weil class in $W_K(A_6)$ is already algebraic along a 5-dimensional dense family of Case B loci inside the 9-dimensional non-split locus $\mathcal{M}_3(K, -2)$**!

#### Finding 3: Technical Audit of the Proposal 2 Modular Pairing
Because **both** Case A (excess dim $2$) and Case B (excess dim $1$) fail transversality, and because $\mathcal{M}_3(K, d)$ is non-compact (a signature-$(3,3)$ Hermitian space over $K$ always has positive Witt index), evaluating $\int [\mathcal{M}_3(K, d)] \cdot [\mathsf{NL}_{6,m}] \cdot \gamma$ requires two corrections to the naive formulation:
1. **Excess Intersection Formula:** One must apply Fulton–MacPherson excess intersection, integrating $c_2(\mathcal{E}_{\mathrm{exc}, A}) \cdot \gamma$ over the $6$-dimensional Case A locus and $c_1(\mathcal{E}_{\mathrm{exc}, B}) \cdot \gamma$ over the $5$-dimensional Case B locus.
2. **Borel–Serre / Boundary Regularization:** Unlike $\lambda_6$, a general $\gamma \in R^4(\mathcal{A}_6)$ does **not** vanish on $\partial \overline{\mathcal{A}}_6$. To preserve exact modularity in the sense of [GGIL26] (`2611.37860`), the pairing must be performed against a **Borel–Serre capped class** (as in [GGIL26]) rather than an arbitrary toroidal closure.

---

## 4. Target 3: Can Reduced GW Produce Higher-Dimensional Cycles on $A_4$ or $A_6$? (Comparison with DT4 & Markman)

We test whether reduced GW evaluation maps $\mathrm{ev}_*: \overline{M}_{g,n}(A_h, \beta) \to A_h^n$ can construct higher-dimensional algebraic cycles (specifically **surfaces** in $H^{2,2}(A_4)$ or **3-folds** in $H^{3,3}(A_6)$), and compare with DT4 and Markman's secant sheaves:

### 4.1 Exact Dimension Obstruction for Reduced GW Evaluation Cycles
Consider pushing forward the reduced virtual class along $\mathrm{ev}_1: \overline{M}_{g,2}(A_h, \beta) \to A_h$ after fixing $\mathrm{ev}_2$ at the origin $0 \in A_h$ (which breaks $A_h$-translation invariance; by diagonal $A_h$-equivariance, any 2-point correspondence $(\mathrm{ev}_1, \mathrm{ev}_2)_*[\overline{M}_{g,2}]^{\mathrm{red}}$ is pulled back via $(x,y) \mapsto x - y$ from this exact cycle on $A_h$). Its dimension is:
$$d_{\mathrm{cycle}}(h, g) = \mathrm{vdim}^{\mathrm{red}}\big(\overline{M}_{g,2}(A_h, \beta)\big) - h = (1 - g)(h - 3) + 2 + r(\beta) - h.$$
For a **simple** abelian $h$-fold $A_h$, any curve spanning $A_h$ has $g \ge h$. Using the absolute upper bound $r(\beta) \le \binom{h}{2} = h^{2,0}(A_h)$:
$$d_{\mathrm{cycle}}(h, g) \le (1 - h)(h - 3) + 2 + \frac{h(h-1)}{2} - h = -\frac{1}{2} h^2 + \frac{5}{2} h - 1.$$
Evaluating this exact upper bound:
- **$h = 2$ (abelian surface):** $d_{\mathrm{cycle}} \le 2$ (and grows as $g$ for $g \ge 2$).
- **$h = 3$ (abelian threefold):** $d_{\mathrm{cycle}} \le 2$ (produces divisors/surfaces $C - C \subset A_3$).
- **$h = 4$ (abelian fourfold):** $d_{\mathrm{cycle}} \le \mathbf{1}$ at $g = 4$, and $\le 0$ for $g \ge 5$! **Strictly limited to 1-cycles/curves — CANNOT directly sweep out surfaces ($d = 2$) on a simple $A_4$!**
- **$h = 6$ (abelian sixfold):** $d_{\mathrm{cycle}} \le \mathbf{-4}$ for all $g \ge 6$! **Strictly obstructed / empty for all simple $A_6$!**

### 4.2 Structural Comparison: Reduced GW vs. DT4 vs. Markman's Secant Sheaves

| Mechanism | Native Cycle Dimension | Virtual / Deformation Behavior on $A_4$ and $A_6$ | Can It Hit $W_K(A_4) \subset H^{2,2}$ or $W_K(A_6) \subset H^{3,3}$? |
| :--- | :--- | :--- | :--- |
| **Reduced GW (`[BOPY18]`, `[Obe26]`, `[KT26]`)** | **1-cycles (curves)**; in families, NL loci on $\mathcal{A}_h$ | On simple $A_4$, evaluation cycles have $\dim \le 1$; on simple $A_6$, $\mathrm{vdim}^{\mathrm{red}} - 6 \le -6$. By **[KT26]** (`2611.02717`), CY4 GW is equivalent to PT1 (still 1-cycles!). | **NO (directly).** Strictly limited to 1-cycles on $A_4$ and obstructed on $A_6$. Only indirect route: Pontryagin products $C * C$ (if $C$ exists on $A_4$) or family NL degenerations on $\mathcal{A}_h$. |
| **DT4 for 2D Sheaves / Surfaces (`[OT23]`, `[KP23]`, `[BKP22/24]`)** | **2-cycles (surfaces)** on CY4-folds | Reduced Oh–Thomas virtual class $[\mathrm{Hilb}^{\mathrm{surf}}(A_4)]^{\mathrm{vir}}_{\mathrm{red}}$ is **deformation-invariant along Hodge loci** ([BKP22], `2208.09474`). | **YES (in principle for $A_4$):** Natively counts algebraic surfaces in $H^{2,2}(A_4, \mathbb{Z})$ along the Weil Hodge locus $\mathcal{M}_2(K, d)$! Does **not** extend natively to CY6 / $A_6$ (no $\mathrm{SO}(r, \mathbb{C})$ self-duality on $A_6$). |
| **Markman's Secant Sheaves (`[Mar25]`, `2502.03415`)** | **Arbitrary codimension $n$** via $\mathrm{ch}_n(\mathcal{E})$ on $A_{2n}$ | Hyperholomorphic / projectively flat deformations of twisted sheaves on $A_{2n}$ deform across the entire Weil locus $\mathcal{M}_n(K, d_{\mathrm{split}})$. | **YES for split $A_{2n}$ ($n = 2, 3, \dots$):** Directly produces algebraic classes spanning $W_K(A_{2n})$. Main open problem: extending to **non-split** $d = -2$ at $n = 3$ ($A_6$). |

---

## 5. Concrete Actionable Crossover Proposals

### Proposal 1: Deform Markman's Split Weil Classes from the 5D Case B Locus ($B^{(1,1)} \times A_4^{(2,2)}$) into the 9D Non-Split Locus $\mathcal{M}_3(K, -2)$
- **Target:** Construct algebraic cycles spanning $W_K(A_6)$ on the non-split Weil sixfold locus $\mathcal{M}_3(K, -2) \subset \mathcal{A}_6$.
- **Method:** By §3.2 Finding 2, inside $\mathcal{M}_3(K, -2)$ there is an explicit **5-dimensional** locus $\mathcal{Z}_{B, A_4} \subset \mathcal{M}_3(K, -2) \cap \mathsf{NL}_{6, m}$ parametrizing $A_6 \sim B \times A_4$ where $B$ is a signature-$(1,1)$ abelian surface of discriminant $d(B) = -2$ and $A_4$ is a **split** Weil fourfold ($d(A_4) = +1$). On $\mathcal{Z}_{B, A_4}$, $W_K(A_6) = W_K(B) \wedge W_K(A_4)$ is realized by an explicit **outer tensor product of sheaves** $\mathcal{L}_B \boxtimes \mathcal{F}_{A_4}$ (where $\mathcal{L}_B$ is a line bundle on $B$ with $c_1(\mathcal{L}_B) \in W_K(B)$ and $\mathcal{F}_{A_4}$ is Markman's secant sheaf on $A_4$ from `2502.03415`).
- **Actionable Test:** Compute the **Kuranishi obstruction / Azumaya Brauer class** (à la Markman / Verbitsky hyperholomorphic deformation theory) to deforming the twisted sheaf $\mathcal{L}_B \boxtimes \mathcal{F}_{A_4}$ from the codimension-$4$ sublocus $\mathcal{Z}_{B, A_4} \subset \mathcal{M}_3(K, -2)$ to a general non-split $A_6 \in \mathcal{M}_3(K, -2)$! Since $\mathcal{Z}_{B, A_4}$ has codimension $4$ (much smaller than a CM point of codimension $9$), the first-order deformation equations along the normal bundle $N_{\mathcal{Z}/\mathcal{M}_3}$ are sharply constrained and directly computable.

### Proposal 2: Excess-Intersection Evaluation of the $\Delta_{12}$ Pairing on $\mathcal{M}_3(K, d) \cap \mathsf{NL}_{6, m}$ via [GGIL26]
- **Target:** Rigorously prove $[\mathcal{M}_3(K, d)] \neq 0$ in $H^{24}(\mathcal{A}_6, \mathbb{Q})$ (establishing a *new* purely non-tautological cycle on $\mathcal{A}_6$, independent of $[\mathcal{A}_1 \times \mathcal{A}_5]$).
- **Method:** Repair the naive Proposal 2 from `w_l3` using §3.2 Findings 1 & 3: evaluate the [GGIL26] (`2611.37860`) Borel–Serre capped pairing of $[\mathcal{M}_3(K, d)]$ with $\sum_m [\mathsf{NL}_{6, m}] q^m$ against $\gamma \in R^4(\mathcal{A}_6)$ via Fulton–MacPherson excess intersection on Case A ($\dim 6$, capping with $c_2(\mathcal{E}_{\mathrm{exc}, A})$) and Case B ($\dim 5$, capping with $c_1(\mathcal{E}_{\mathrm{exc}, B})$).
- **Outcome:** Because $\mathsf{taut}([\mathcal{M}_3(K, d)]) = 0$, the $E_{12}$ coefficient must vanish identically, giving a **built-in arithmetic cross-check** on the excess-bundle Chern classes; any non-zero $\Delta_{12}$ coefficient immediately proves $[\mathcal{M}_3(K, d)] \neq 0 \in H^{24}_{\mathrm{nt}}(\mathcal{A}_6, \mathbb{Q})$.

### Proposal 3: Apply Oberdieck's Genus-2 Quotient GW Invariants (`2608.16737`) to Intersect $\mathcal{M}_3(K, -2)$ with Abelian-Surface Loci $\mathsf{NL}^{(2)}_{6, \mathrm{poly}}$
- **Target:** Exploit the **exact** match between Oberdieck's genus-2 theorem in [Obe26] (`2608.16737`) and the Case B decomposition $A_6 \sim B \times A_4$!
- **Method:** In [Obe26], genus-2 family GW invariants of $\mathcal{X}_6 \to \mathcal{A}_6$ are indexed by the characteristic polynomial of the curve class and localize on the **abelian-surface Noether–Lefschetz loci** $\mathsf{NL}^{(2)}_{6, \mathrm{poly}} \subset \mathcal{A}_6$ (codimension $2(6 - 2) = 8$, parametrizing $A_6$ containing an abelian surface $B$). Notice that $B \subset A_6$ in Case B is **literally** a $K$-invariant abelian surface of signature $(1,1)$, whose codimension in $\mathcal{M}_3(K, -2)$ is $9 - 5 = 4$ (vs. $8$ in $\mathcal{A}_6$, still excess, but directly controlled by Shimura lifts of products of Eisenstein series!).
- **Outcome:** Connects the **Shimura lift** generating series of [Obe26] directly to the counting of split-Weil-fourfold degenerations $B \times A_4 \subset \mathcal{M}_3(K, -2)$, testing whether [Obe26]'s genus-2 classes carry non-tautological components (detected by Siegel/elliptic cusp forms) beyond $\mathsf{taut}$.

### Proposal 4: Redirect CY4 Curve-Counting Efforts from Reduced GW to Bae–Kool–Park Surface DT4 (`2208.09474`, `2402.06526`) for Non-Split Weil Fourfolds
- **Target:** Obtain an independent, computable enumerative proof of algebraicity (or virtual surface count) for $W_K(A_4) \subset H^{2,2}(A_4, \mathbb{Q})$ on Weil fourfolds.
- **Method:** By §4.1, reduced GW (and by [KT26] `2611.02717`, PT1) on a simple $A_4$ is **provably incapable** of producing surfaces ($d_{\mathrm{cycle}} \le 1$). Instead, apply the **Bae–Kool–Park reduced Oh–Thomas surface-counting framework** ([BKP22/24], `2208.09474`, `2402.06526`) to the Hilbert scheme of surfaces in a Weil class $\gamma \in W_K(A_4) + m \theta^2$ on $A_4 \in \mathcal{M}_2(K, d)$: because [BKP22] proves **deformation invariance of reduced surface DT4 invariants along Hodge loci**, computing a single **non-zero** reduced surface DT4 invariant at a split/product point $E_1 \times E_2 \times E_3 \times E_4 \in \mathcal{M}_2(K, d)$ would immediately prove the **non-emptiness of the Hilbert scheme of algebraic surfaces** in class $\gamma$ on **every** $A_4 \in \mathcal{M}_2(K, d)$!
- **Caveat to Check First:** Verify via [KP23] (`2012.13167`) whether the $6$ holomorphic $2$-forms on $A_4$ induce too many isotropic cosections on the surface moduli space (causing the reduced DT4 invariant to vanish identically on $A_4$, just as hyperkähler 4-folds vanish under a single cosection unless reduced to the exact Hodge-locus codimension).
