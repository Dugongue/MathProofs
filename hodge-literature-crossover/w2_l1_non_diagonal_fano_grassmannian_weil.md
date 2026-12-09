# Wave 2 (Slot L1): Non-Diagonal, Fano, Grassmannian & Gushel–Mukai Intermediate-Jacobian Weil Scout

**Context & Strategic Trigger:**
Round 9 (`r9_a2_griffiths_weil_hypersurfaces.md`) exhaustively closed the **diagonal $\mu_m$-symmetric ($m \in \{3,4,6\}$, plus $\mu_4 \times \mu_2$) unweighted projective hypersurface and complete-intersection track** (33 families, $>26{,}000$ canonical weight configurations) for dominating $\mathrm{SU}(3,3)$ Weil sixfolds ($\dim 9$) and $\mathrm{SU}(4,4)$ Weil eightfolds ($\dim 16$), proving four structural collapse mechanisms:
1. *Dihedral Involution Collapse* ($\tau: x_a \leftrightarrow x_b$ forcing an invertible symmetric pairing $S$ and $\mathcal{A}_n$ collapse);
2. *Double-Solid Quotient Collapse* ($\sigma^3 = +1$ factoring through a smaller-moduli quotient);
3. *Reducible Discriminant / Hyperelliptic Prym Collapse* (block-diagonal quadric nets);
4. *Single-Coordinate Involution Collapse* ($\mu_2$ negating one coordinate, collapsing cohomology to a hyperplane section).

This report surveys verified 2015–2026 literature on **arXiv** and **Hexagon** (`hexagonmath.org`) for geometric constructions that escape these obstructions, updates the **2025–2026 frontier** on Weil sixfolds and eightfolds, and formulates **five concrete, technically explicit Crossover Proposals** with exact equivariant Hodge-number and period-rank tests for immediate execution.

---

## 1. Epistemic Frontier Update (2025–2026)

Before designing new searches, two major recent developments reshape the target landscape:
1. **Split Weil Sixfolds ($\mathrm{SU}(3,3)$, discriminant $-1$) are ALREADY SOLVED (`VERIFIED ARXIV / HUMAN PREPRINT`):** Eyal Markman (`arXiv:2502.03415`) proved that Weil classes are algebraic for **all** polarized abelian sixfolds of Weil type of discriminant $-1$ (for every imaginary quadratic field $K$) via **secant sheaves on abelian threefolds**, Orlov's derived equivalence, and semi-regularity—and deduced the full Hodge conjecture for abelian fourfolds of all discriminants via Schoen's degeneration.
2. **True Open Frontiers:**
   - **Non-split Weil sixfolds** ($\mathrm{SU}(3,3)$, discriminant $\delta \notin -N_{K/\mathbb{Q}}(K^\times)$): Two recent Hexagon preprints (`UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`, `hexagon:2610.00246`-series) claim algebraicity for $K = \mathbb{Q}(\sqrt{-3})$ (including discriminant $-2$ and all discriminants) via **complex reflection groups $G_{32}, G_{34}$**, covers of $\mathbb{P}^1$, and compensation/transfer theorems. Independently verified geometric constructions for non-split Weil sixfolds (especially for general $K$) remain a premier target.
   - **Weil eightfolds** ($\mathrm{SU}(4,4)$, $\dim 16$, both split discriminant $+1$ and non-split): Completely open in general.

---

## 2. Verified Literature Table

*Epistemic tags:*
- `VERIFIED ARXIV / PEER-REVIEWED`: Verified arXiv ID of a published or peer-reviewed foundational paper.
- `HUMAN PREPRINT`: Verified arXiv preprint (2024–2026) by established human researchers, pending or in journal review.
- `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`: Hexagon preprint (`hexagonmath.org`, late 2026) or AI-assisted preprint; treat claims as heuristic leads requiring independent proof verification.

| ID | Authors & Year | Title | Epistemic Tag | Relevance to Escaping `r9_a2` |
| :--- | :--- | :--- | :--- | :--- |
| `arXiv:2502.03415` | E. Markman (2025) | *Cycles on abelian $2n$-folds of Weil type from secant sheaves on abelian $n$-folds* | `HUMAN PREPRINT` | **Benchmark breakthrough:** Proves algebraicity of Weil classes for **all discriminant $-1$ Weil sixfolds** (and all Weil fourfolds) via secant sheaves on abelian $n$-folds; bypasses Fano hypersurfaces entirely. |
| `arXiv:2504.13607` | S. Floccari, L. Fu (2025) | *The Hodge conjecture for Weil fourfolds with discriminant 1 via singular OG6-varieties* | `HUMAN PREPRINT` | Geometric proof for discriminant-1 Weil fourfolds via singular O'Grady 6-folds (OG6). |
| `arXiv:2607.18341` | B. van Geemen, A. Rapagnetta (2026) | *Hyperkähler sixfolds, abelian fourfolds of Weil type and a Hodge class* | `HUMAN PREPRINT` | Simplified explicit proof for general trivial-discriminant Weil fourfolds via maps to $K3^{[3]}$-type hyperkähler sixfolds. |
| `arXiv:2603.20268` | A. Mostaed (2026) | *McMullen's Curve, the Weil Locus, and the Hodge Conjecture for Abelian Sixfolds* | `HUMAN PREPRINT` | Studies intersections of Kobayashi-geodesic curves with the Weil locus $\mathcal{W}_K$ of abelian sixfolds via André–Oort and Ax–Schanuel. |
| `arXiv:2205.00483` | B. van Geemen (2022) | *Fourfolds of Weil type and the spinor map* | `VERIFIED ARXIV / PEER-REVIEWED` | Explicit families of Weil fourfolds via half-spin representations of $\mathrm{SO}(8)$ and Kuga–Satake correspondences; template for spinor-variety lifts. |
| `arXiv:2108.02087` | B. van Geemen (2021) | *Weil Classes and Decomposable Abelian Fourfolds* | `VERIFIED ARXIV / PEER-REVIEWED` | Analyzes deformations of Hodge classes from decomposable abelian fourfolds to Weil fourfolds. |
| `arXiv:1805.11574` | E. Markman (2018) | *The monodromy of generalized Kummer varieties and algebraic cycles on their intermediate Jacobians* | `VERIFIED ARXIV / PEER-REVIEWED` | Establishes Abel–Jacobi surjectivity onto $J^3(X)$ (a Weil fourfold) for generalized Kummer manifolds. |
| `arXiv:2106.06979` | C. Voisin (2021) | *Footnotes to papers of O'Grady and Markman* | `VERIFIED ARXIV / PEER-REVIEWED` | Generalizes $J^3(X)$ Weil-type constructions to hyperkähler manifolds with $b_3(X) \neq 0$ and proves algebraicity of Kuga–Satake for generalized Kummer type. |
| `arXiv:1510.05448` | O. Debarre, A. Kuznetsov (2015) | *Gushel–Mukai varieties: classification and birationalities* | `VERIFIED ARXIV / PEER-REVIEWED` | Linear-algebraic classification of GM varieties ($\dim 3\text{--}6$) via Lagrangian EPW subspaces $A \subset \bigwedge^3 V_6$ and automorphism groups. |
| `arXiv:2002.05620` | O. Debarre, A. Kuznetsov (2020) | *Gushel–Mukai varieties: intermediate Jacobians* | `VERIFIED ARXIV / PEER-REVIEWED` | Proves $J(X)$ ($\dim 10$) of GM threefolds and fivefolds is isomorphic to the Albanese of the double EPW surface; 20-dim period image. |
| `arXiv:2101.01959` | O. Debarre, K. G. O'Grady (2021) | *Gushel–Mukai varieties with many symmetries and an explicit irrational Gushel–Mukai threefold* | `VERIFIED ARXIV / PEER-REVIEWED` | Constructs GM varieties across dimensions with large non-abelian symmetries (including faithful $\mathrm{PSL}(2,\mathbb{F}_{11})$ on $J(X_3)$) from symmetric EPW sextics. |
| `arXiv:2207.01118` | L. Fu, B. Moonen (2022) | *Algebraic cycles on Gushel–Mukai varieties* | `VERIFIED ARXIV / PEER-REVIEWED` | Motivic and Chow-group structure of GM varieties; relates $H^5(X_5)$ and $H^3(X_3)$ to EPW geometries. |
| `arXiv:1801.09586` | E. Fatighenti, G. Mongardi (2018) | *A note on a Griffiths-type ring for complete intersections in Grassmannians* | `VERIFIED ARXIV / PEER-REVIEWED` | Direct Grassmannian analogue of Slot 2's Griffiths Jacobian-ring engine, worked out on degree-10 Fano fourfolds/fivefolds. |
| `arXiv:2111.13030` | M. Bernardara, E. Fatighenti, L. Manivel, F. Tanturri (2021) | *Fano fourfolds of K3 type* | `VERIFIED ARXIV / PEER-REVIEWED` | Database of 64 Fano fourfolds of K3 type as zero loci of homogeneous vector bundles on flag manifolds / Grassmannians; blueprint for odd-dim level-1 lifts. |
| `arXiv:2509.12186` | P. Montero, I. Rosas-Soto (2025) | *Algebraic cycles of some Fano varieties with Hodge structure of level one* | `HUMAN PREPRINT` | Studies Chow groups and integral Hodge conjecture for level-1 Fano fivefolds and **quartic double fivefolds** ($\mathbb{P}(1^6, 2)$). |
| `arXiv:2308.07186` | S. Yang, X. Yu, Z. Zhu (2023) | *Automorphism groups of cubic fivefolds and fourfolds* | `VERIFIED ARXIV / PEER-REVIEWED` | Complete classification of all 20 maximal finite automorphism groups of smooth cubic fivefolds (including non-abelian / non-diagonal groups). |
| `arXiv:1905.11547` | R. Laza, Z. Zheng (2019) | *Automorphisms and Periods of Cubic Fourfolds* | `VERIFIED ARXIV / PEER-REVIEWED` | Symplectic automorphism classification of cubic fourfolds via Leech lattice and global Torelli. |
| `arXiv:2606.11754` | J. Fu, S. Wang, Z. Zheng (2026) | *Non-symplectic Indices of Automorphism Groups of Smooth Cubic Fourfolds* | `HUMAN PREPRINT` | Bounds and classifies non-symplectic indices of smooth cubic fourfolds with prescribed symplectic group. |
| `arXiv:2405.05932` | S. Billi, A. Grossi (2024) | *Non-symplectic Automorphisms of Prime Order of O'Grady's Tenfolds and Cubic Fourfolds* | `HUMAN PREPRINT` | Lattice-theoretic classification of prime-order non-symplectic automorphisms on $\mathrm{OG}_{10}$ and cubic fourfolds. |
| `arXiv:2106.13287` | J. Song (2021) | *A special Debarre–Voisin fourfold* | `VERIFIED ARXIV / PEER-REVIEWED` | Studies $\mathrm{PSL}(2,\mathbb{F}_{11})$-invariant Debarre–Voisin fourfold $X_6^{\sigma_0} \subset \mathrm{Gr}(6,10)$ and order-11 symplectic automorphisms. |
| `arXiv:2611.04602` | R. Akazawa (2026) | *K3 Categories and Mukai Homomorphisms for Debarre–Voisin Varieties* | `HUMAN PREPRINT` | Derived categories, Hodge isometries, and discriminant/period geometry of Debarre–Voisin varieties. |
| `arXiv:2202.00301` | G. Kapustka, M. Kapustka, G. Mongardi (2022) | *EPW sextics vs EPW cubes* | `VERIFIED ARXIV / PEER-REVIEWED` | Relates double EPW sextics ($K3^{[2]}$) and double EPW cubes ($K3^{[3]}$, 6-folds) via Lagrangian EPW data. |
| `arXiv:2405.15510` / `2505.15717` | (2024) / F. Rizzo (2025) | *On birational automorphisms of double EPW-cubes* / *On the fixed locus of the antisymplectic involution of an EPW cube* | `HUMAN PREPRINT` | Automorphism and antisymplectic involution geometry of 6-dimensional double EPW cubes. |
| `arXiv:2105.03171` | R. Laterveer (2021) | *Motives and the Pfaffian–Grassmannian equivalence* | `VERIFIED ARXIV / PEER-REVIEWED` | Motivic correspondences between Grassmannian linear sections and Pfaffian varieties. |
| `hexagon:2610.00246`-series | Hexagon preprints (2026) | *Weil classes on every abelian sixfold of Weil type for $\mathbb{Q}(\sqrt{-3})$* & *Algebraicity of Weil classes on non-split abelian sixfolds of Weil type over $\mathbb{Q}(\sqrt{-3})$ with Hermitian determinant $-2$* | `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)` | Claims algebraicity of Weil classes on non-split $\mathbb{Q}(\sqrt{-3})$ Weil sixfolds via Prym–Tyurin varieties of 13-point $\mathbb{P}^1$-covers with complex reflection monodromy $G_{32}$ and $G_{34}$-transfer/compensation arguments. |
| `hexagon:2610.00259v1` | P. van Hoften, J. Sempliner (2026) | *The Hodge Conjecture for CM abelian varieties* | `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)` | Hexagon preprint claiming the Hodge conjecture for CM abelian varieties (contextualized in `hexagon:2611.00244v3`). |

---

## 3. Five Actionable Crossover Proposals Escaping `r9_a2`'s No-Go

Each proposal below specifically defeats the moduli-vs-level-1 squeeze and the four collapse theorems of `r9_a2`, and includes an exact computational test ready for the other chat's SymPy/finite-field engine.

---

### Crossover 1: $\mu_m$-Symmetric Gushel–Mukai Fivefolds & EPW Lagrangian Families (`arXiv:2002.05620`, `arXiv:1801.09586`, `arXiv:2101.01959`)

- **Ambient Geometry:** Smooth ordinary Gushel–Mukai (GM) fivefold $X_5 = \mathrm{Gr}(2, V_5) \cap Q \subset \mathbb{P}(\bigwedge^2 V_5) = \mathbb{P}^9$ (or special GM fivefold: double cover of $\mathrm{Gr}(2, V_5)$ branched along a quadric section).
  - **Hodge numbers:** Pure **Hodge level 1** with $h^{3,2}(X_5) = 10$ ($\dim J(X_5) = 10$).
  - **Ambient moduli:** $\dim \mathcal{M}_5^{\mathrm{GM}} = 25$ (from $h^0(\mathrm{Gr}(2,5), \mathcal{O}(2)) - 1 - \dim\mathrm{PGL}(5) = 50 - 1 - 24 = 25$); the period map to $\mathcal{A}_{10}$ factors through the **20-dimensional** moduli space of Lagrangian EPW subspaces $A \subset \bigwedge^3 V_6$ (`arXiv:2002.05620`), where $\dim \mathrm{LG}(10, 20) - \dim\mathrm{PGL}(6) = 55 - 35 = 20$.
- **Why it escapes `r9_a2`:**
  - The ambient variety $\mathrm{Gr}(2, V_5)$ is non-projective, with Plücker quadric relations coupling all 10 coordinates via $\mathrm{SL}(V_5)$.
  - A diagonal $\mu_m$-action on $V_5$ (extended to $V_6 = V_5 \oplus \mathbb{C}$ preserving the symplectic form on $\bigwedge^3 V_6$, i.e., $\det(\sigma|_{V_6}) = \pm 1$) acts linearly on $\bigwedge^3 V_6$ (dimension 20) and on the Plücker quadrics—**avoiding** single-coordinate $\mu_2$-collapse and breaking projective dihedral coordinate swaps when the weight multiplicities on $V_6$ are asymmetric.
  - Because $h^{3,2}(X_5) = 10$, a $\mu_3$-action can split $10 = 4 + 3 + 3$ (yielding a **$(3,3)$ Weil sixfold** $J_\omega(X_5)$), and a $\mu_4$-action can split $10 = 2 + 3 + 2 + 3$ or $1 + 4 + 1 + 4$ (yielding a **$(3,3)$** or **$(4,4)$** Weil factor!).
- **Exact Computational Tests for Slot 2:**
  1. **Equivariant EPW Lagrangian Moduli Count (fast linear algebra):** For every canonical weight vector $w = (w_1,\dots,w_6) \in (\mathbb{Z}/m\mathbb{Z})^6$ ($m \in \{3,4,6\}$) satisfying $\sum_{j=1}^6 w_j \equiv 0 \pmod m$ (symplectic action on $\bigwedge^3 V_6$):
     - Decompose $\bigwedge^3 V_6 = \bigoplus_{a \in \mathbb{Z}/m\mathbb{Z}} U_a$ (note $\dim U_a = \dim U_{-a}$ by symplectic duality).
     - The invariant Lagrangian Grassmannian is $\mathrm{LG}(10, 20)^\sigma \cong \mathrm{LG}(U_0) \times \mathrm{LG}(U_{m/2}) \times \prod_{0 < a < m/2} \mathrm{Gr}(k_a, U_a)$ (where $k_a = \dim(A \cap U_a)$ and $k_{-a} = \dim U_a - k_a$!).
     - **Key insight:** Choosing $k_a \neq k_{-a}$ breaks $\sigma \mapsto \sigma^{-1}$ symmetry at the level of the EPW Lagrangian $A$, directly **killing Dihedral Involution Collapse**!
     - Compute $\dim \mathcal{M}_{\mathrm{EPW}}^{\sigma, (k_a)} = \dim \mathrm{LG}(10,20)^\sigma - \dim \mathrm{PGL}(V_6)^\sigma$ and filter for $\ge 9$ (for $(3,3)$) or $\ge 16$ (for $(4,4)$).
  2. **Equivariant $\chi_y$-Genus & Fatighenti–Mongardi Griffiths Ring (`arXiv:1801.09586`):** Compute $[H^{3,2}(X_5)] \in R(\mu_m)$ via equivariant Borel–Weil–Bott on $\mathrm{Gr}(2, V_5) \cap Q$ and verify exact infinitesimal period-map rank over $\mathbb{F}_{10007}$ plus the symmetric-pairing diagnostic $\dim\{S : M_g S = (M_g S)^T\} = 0$.

---

### Crossover 2: Weighted Projective / Double-Cover Fivefolds — $\mu_m$-Symmetric Quartic Double Fivefolds (`arXiv:2509.12186`)

- **Ambient Geometry:** Smooth **quartic double fivefold** $Y = \{w^2 = F_4(x_0,\dots,x_5)\} \subset \mathbb{P}(1^6, 2)$ (double cover of $\mathbb{P}^5$ branched along a smooth quartic fourfold $B_4 = \{F_4 = 0\} \subset \mathbb{P}^5$), whose algebraic cycles and integral Hodge conjecture were recently analyzed by Montero–Rosas-Soto (`arXiv:2509.12186`).
  - **Hodge numbers of $H^5(Y)$:** By the Steenbrink–Griffiths residue formula for double covers of $\mathbb{P}^N$ ($N=5$, $d=2r=4$), $H^{5-q, q}(Y) \cong R(F_4)_{4q - 4}$:
    - $h^{4,1}(Y) = \dim R(F_4)_0 = 1$ (supported on a **single** character $\chi_0 = W \pmod m$!),
    - $h^{3,2}(Y) = \dim R(F_4)_4 = \binom{9}{4} - 6 \binom{6}{1} = 90$!
  - **Moduli dimension:** $\dim \mathcal{M}(B_4 \subset \mathbb{P}^5) = 126 - 1 - 35 = 90$.
- **Why it escapes `r9_a2`:**
  - `r9_a2` scanned only *unweighted* $\mathbb{P}^N$ and suffered a severe moduli ceiling (e.g., Theorem 4.2's quartic double *solid* had $\dim \mathcal{M}(B_4 \subset \mathbb{P}^3, \mu_3) = 7 < 9$).
  - Stepping up to $Y \subset \mathbb{P}(1^6, 2)$ boosts the ambient moduli from $19$ to **$90$** and $h^{3,2}$ from $10$ to **$90$**, while **every eigenspace $\chi \neq \chi_0, \bar\chi_0$ automatically has $h^{4,1}_\chi = h^{1,4}_\chi = 0$ (pure Hodge level 1!)**.
  - Because $w \mapsto -w$ acts by $-1$ on all of $H^5(Y)$, there is no $\sigma^3 = +1$ double-solid quotient collapse when $m$ is odd ($m=3, 5, 7$) or when $\sigma(w) = +w$ and $\sigma$ acts faithfully on $\mathbb{P}^5$.
  - Moreover, for **$m \in \{5, 7, 8, 9, 12\}$** (higher cyclic orders not scanned in `r9_a2`!) or $\mu_3 \times \mu_3$ on $\mathbb{P}^5$, the $90$-dimensional space $H^{3,2}(Y)$ can split into small balanced $(3,3)$ or $(4,4)$ eigenspaces while retaining $\dim \mathcal{M}_\sigma \ge 9$ or $16$!
- **Exact Computational Tests for Slot 2:**
  1. Reuse Slot 2's exact `hypersurface_hodge_jacobian` code directly on $R(F_4)$ for $F_4 \subset \mathbb{P}^5$ with grading $H^{4,1} = R(F_4)_0$, $H^{3,2} = R(F_4)_4$, $H^{2,3} = R(F_4)_8$ (socle degree $12$, $4+8=12$!).
  2. Scan all canonical $\mu_m$-weight vectors $w \in (\mathbb{Z}/m\mathbb{Z})^6$ for $m \in \{3, 4, 6, 5, 7, 8, 9, 12\}$ (and $\mu_3 \times \mu_2$, $\mu_4 \times \mu_2$) filtering for:
     - $h^{4,1}_\chi = 0$ (i.e., $\chi \not\equiv \pm(W - w_F)$),
     - $(h^{3,2}_\chi, h^{2,3}_\chi) = (3,3)$ with $\dim R(F_4)_4^{(w_F)} \ge 9$, or $(4,4)$ with $\dim R(F_4)_4^{(w_F)} \ge 16$,
     - Exact period-map multiplication rank $d\mathcal{P}_\chi : R(F_4)_4^{(w_F)} \to \mathrm{Hom}(R(F_4)_4^{(w_{\mathrm{in}})}, R(F_4)_8^{(w_{\mathrm{out}})})$ over $\mathbb{F}_{10007}$ and $\dim\{S : M_g S \text{ sym}\} = 0$.
  3. Also test **weighted projective Fano threefolds/fivefolds** of level 1 (e.g., $\{F_6 = 0\} \subset \mathbb{P}(1^4, 2)$ sextic double solid, $\{F_4 = 0\} \subset \mathbb{P}(1^5, 2)$, and cyclic triple covers $\{w^3 = F_3(x_0,\dots,x_5)\} \subset \mathbb{P}^6$ where $w$ carries a non-trivial $\mu_3$ action combined with an independent $\mu_m$ on $x_0,\dots,x_5$).

---

### Crossover 3: Non-Diagonal / Non-Abelian Symmetries & Complex Reflection Monodromy (`arXiv:2308.07186`, `arXiv:2101.01959`, Hexagon `2610.00246`-series)

- **Geometric Mechanism:** Abandon diagonal $\mu_m$-actions on $\mathbb{P}^N$ in favor of two non-diagonal symmetry paradigms:
  1. **Non-abelian / non-diagonal subgroups of $\mathrm{Aut}(Y)$ on cubic fivefolds & GM varieties:** Yang–Yu–Zhu (`arXiv:2308.07186`) classified all 20 maximal finite automorphism groups of smooth cubic fivefolds. Many admit a **non-diagonal** order-$m$ element (e.g., combining a permutation $3$-cycle on coordinates with a diagonal twist) or a **non-abelian subgroup $G$** with a non-self-dual irreducible representation $\rho$ ($\rho \not\cong \bar\rho$) whose isotypic component $H^5(Y)_\rho$ has Hodge type $(3,3)$ or $(4,4)$.
  2. **Complex reflection group covers of $\mathbb{P}^1$ (inspired by `hexagon:2610.00246`-series, `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`):** Prym–Tyurin varieties of branched covers $C \to \mathbb{P}^1$ whose monodromy / automorphism group is a complex reflection group ($G_{32}$, $G_{34}$, or Heisenberg-type extensions with center $\mu_3$ or $\mu_4$)—where the non-abelian group structure supplies a **non-split Hermitian form** (e.g., discriminant $-2$ over $\mathbb{Q}(\sqrt{-3})$) that cannot arise from diagonal abelian hypersurface quotients.
- **Why it escapes `r9_a2`:**
  - In `r9_a2`, Theorem 4.1 (*Dihedral Involution Collapse*) occurred because diagonal $\mu_6$-weights with $n_2 = n_4 = 1$ forced an automatic coordinate-swap involution $\tau: x_3 \leftrightarrow x_6$.
  - When a non-abelian group $G$ acts (e.g., $C_3 \rtimes C_4$, $A_5 \times \mu_3$, $\mathrm{PSL}_2(\mathbb{F}_{11})$ as in Debarre–O'Grady `arXiv:2101.01959`, or a monomial reflection group), the invariant polynomial space $H^0(\mathcal{O}(d))^G$ can be asymmetric between $\rho$ and $\bar\rho$ without admitting an outer conjugating involution $\tau$ in $\mathrm{PGL}(N+1)$.
- **Exact Computational Tests for Slot 2:**
  1. **Cubic 5-fold Non-Abelian Audit (`arXiv:2308.07186`):** For each of the 20 maximal finite groups $G \subset \mathrm{PGL}(7)$ acting on smooth cubic fivefolds (and their index-2/3 subgroups with nontrivial moduli $\dim R(F)_3^G \ge 9$), compute the character decomposition of $R(F)_2 \cong H^{3,2}(Y)$ and $R(F)_5 \cong H^{2,3}(Y)$ as $G$-modules, identify every non-real irreducible representation $\rho$ (or central $\mu_m$-character of $Z(G)$) with balanced signature $(3,3)$ or $(4,4)$, and run the exact finite-field period-map rank test over $\mathbb{F}_{10007}$.
  2. **Independent Verification of $G_{32}$/$G_{34}$ Cover Moduli (from Hexagon heuristic):** Compute the Riemann–Hurwitz genus, Chevalley–Weil equivariant Hodge decomposition $H^{1,0}(C)_\chi$, and Hermitian signature $(3,3)$ + discriminant $\det H \pmod{N_{K/\mathbb{Q}}(K^\times)}$ for $G_{32}$- and $G_{34}$-branched covers of $\mathbb{P}^1$ (with $13$ branch points, giving $10$-dimensional configuration moduli $\mathcal{M}_{0,13} \to \mathcal{M}_{\mathrm{SU}(3,3)}$ of dim $9$!). Check exact Kodaira–Spencer period-map rank via equivariant $H^0(C, \omega_C^{\otimes 2})^G$.

---

### Crossover 4: High-Index Odd-Dimensional Homogeneous-Space Complete Intersections (`arXiv:1801.09586`, `arXiv:2111.13030`)

- **Ambient Geometry:** Smooth odd-dimensional complete intersections in **Grassmannians** and **orthogonal/symplectic Grassmannians** with large ambient representation spaces:
  1. **$\mathrm{Gr}(2, 6) \cap (1, 1, 2)$** (Fano 5-fold of index 3) and **$\mathrm{Gr}(2, 6) \cap (1, 2, 2)$** (Fano 5-fold of index 2);
  2. **$\mathrm{Gr}(3, 6) \cap (1, 1, 1, 2)$** (Fano 5-fold, $\dim\mathrm{Gr}(3,6)=9$, index 6) and **$\mathrm{Gr}(3, 6) \cap (2, 2)$** (Fano 7-fold of index 2 in $\mathbb{P}^{19}$);
  3. **Spinor variety $\mathrm{OG}_+(5, 10) \subset \mathbb{P}^{15}$** ($\dim = 10$, index $8$): smooth $(1,1,1,1,2)$ Fano 5-fold of index 2, or $(1,1,2)$ Fano 7-fold of index 4 (directly echoing `r9_a2` Section 5 and van Geemen's spinor-map perspective `arXiv:2205.00483`).
- **Why it escapes `r9_a2`:**
  - The homogeneous ambient $G/P$ carries an irreducible representation $V_\lambda$ of much higher dimension than $\mathbb{P}^N$ for the same Fano dimension and index, breaking the projective Fano degree ceiling that capped cyclic $\mu_m$ moduli at $\dim \mathcal{M}_\sigma \le 11 < 16$ for $(4,4)$ in `r9_a2`.
  - Fatighenti–Mongardi (`arXiv:1801.09586`) provide the exact **Grassmannian Griffiths-type ring** for computing both $H^{p,q}(Y)$ and the infinitesimal period map $d\mathcal{P}$.
- **Exact Computational Tests for Slot 2:**
  1. Implement the **equivariant Borel–Weil–Bott / Koszul $\chi_y$-genus** for a maximal torus element $\sigma \in T \subset \mathrm{SL}(V_n)$ (or $\mathrm{Spin}(10)$) on $\mathrm{Gr}(2,6)$, $\mathrm{Gr}(3,6)$, and $\mathrm{OG}_+(5,10)$ complete intersections.
  2. Filter for odd-dimensional families with a Hodge-level-1 eigenspace of balanced signature $(3,3)$ (moduli $\ge 9$) or $(4,4)$ (moduli $\ge 16$), prioritizing **$(4,4)$ Weil eightfolds** where projective hypersurfaces had a global moduli deficit of $5$.
  3. Verify full period-map rank ($9/9$ or $16/16$) and $\dim\{S : M_g S \text{ sym}\} = 0$ in the Fatighenti–Mongardi Griffiths-type ring (`arXiv:1801.09586`).

---

### Crossover 5: Hyperkähler Sixfolds/Eightfolds & Secant-Sheaf / Kuga–Satake Lifts for Weil Eightfolds (`arXiv:2502.03415`, `arXiv:2504.13607`, `arXiv:2607.18341`, `arXiv:2106.06979`, `arXiv:2202.00301`)

- **Geometric Mechanism:** Pivot from Fano intermediate Jacobians to the **two geometric engines that actually succeeded in 2025–2026**:
  1. **Markman's Secant-Sheaf Lift to $n=4$ (`arXiv:2502.03415`):** Markman's construction builds cycles on an abelian $2n$-fold $X$ of split Weil type from secant sheaves on an abelian $n$-fold $B$, using Orlov's equivalence and semi-regularity to deform from the split locus. For $n=3$ (Weil sixfolds, discriminant $-1$), the obstruction vanishes and gives a complete proof. For **$n=4$ (Weil eightfolds, discriminant $+1$)**, the exact same secant-sheaf framework yields candidate algebraic cycles whose semi-regularity / obstruction map is the primary open hurdle.
  2. **Non-Symplectic $\mu_m$-Automorphisms on Hyperkähler Sixfolds & Eightfolds (LLSvS eightfolds `arXiv:1802.00192`, double EPW cubes `arXiv:2202.00301`/`2505.15717`, Debarre–Voisin fourfolds `arXiv:2106.13287`/`2611.04602`, $\mathrm{OG}_{10}$ `arXiv:2405.05932`) + $J^3(X)$ / Kuga–Satake (`arXiv:2106.06979`, `arXiv:2607.18341`):**
     - A non-symplectic $\mu_3$ or $\mu_4$ automorphism on a hyperkähler manifold $X$ of $K3^{[n]}$, $\mathrm{Kum}^n$, or $\mathrm{OG}_{10}$ type splits $H^2(X, \mathbb{Q})$ into a Hermitian lattice of signature $(1, r)$ (ball quotient!) and acts on $H^3(X)$ (when $b_3(X) \neq 0$, as in Voisin `arXiv:2106.06979`) or on the Kuga–Satake abelian variety $\mathrm{KS}(H^2(X))$.
     - By `arXiv:2607.18341` (van Geemen–Rapagnetta) and `arXiv:2504.13607` (Floccari–Fu), **hyperkähler sixfolds** ($K3^{[3]}$ and singular $\mathrm{OG}_6$) already realize Weil fourfolds via explicit correspondences; lifting to **$\mathrm{OG}_{10}$ / $K3^{[4]}$ / LLSvS eightfolds** with prime-order non-symplectic automorphisms (`arXiv:2405.05932`, `arXiv:2606.11754`) provides a lattice-theoretically classified arena for $\mathrm{SU}(3,3)$ and $\mathrm{SU}(4,4)$ Kuga–Satake / intermediate-Jacobian correspondences.
- **Exact Computational Tests for Slot 2:**
  1. **Lattice-Theoretic $\mathrm{SU}(3,3)$ / $\mathrm{SU}(4,4)$ Kuga–Satake & $b_3 \neq 0$ Audit:** For the classified prime-order non-symplectic isometries of $\Lambda_{K3^{[n]}}$, $\Lambda_{\mathrm{Kum}^n}$, and $\Lambda_{\mathrm{OG}_{10}}$ (`arXiv:2405.05932`), compute the Hermitian signature $(r_+, r_-)$ of the $\zeta_m$-eigenspace on $H^2_{\mathrm{tr}}(X)$ and the induced Clifford/Kuga–Satake Hodge structure, checking where $\mathrm{KS}(H^2_{\mathrm{tr}}(X))$ or $J^3(X)$ acquires a non-split $(3,3)$ or $(4,4)$ Weil factor with moduli $\ge 9$ or $16$.
  2. **Markman $n=4$ Obstruction Check (`arXiv:2502.03415`):** Symbolically compute the Chern character / Hodge-Weil projection and semi-regularity rank for the secant-sheaf correspondence on an abelian fourfold $B$ ($2n = 8$) to pinpoint whether the $n=4$ obstruction is purely cohomological or vanishes on a codimension-$0$ component of $\mathcal{M}_{\mathrm{SU}(4,4)}^{\mathrm{split}}$.

---

## 4. Recommended Execution Priority for the Other Chat

| Priority | Crossover | Target Frontier | Implementation Cost | Why First? |
| :---: | :--- | :--- | :---: | :--- |
| **1** | **Crossover 2:** $\mu_m$-Quartic Double Fivefolds $Y \subset \mathbb{P}(1^6, 2)$ | Non-split $\mathrm{SU}(3,3)$ & $\mathrm{SU}(4,4)$ | **Very Low** (reuses existing `R(F)` engine directly) | $h^{3,2}=90$, $\dim\mathcal{M}=90$, $h^{4,1}=1$ (trivial on $\chi \neq \chi_0$); 5-minute scan over $m \in \{3..12\}$. |
| **2** | **Crossover 1:** $\mu_m$-GM Fivefolds & Asymmetric EPW Lagrangians | Non-split $\mathrm{SU}(3,3)$ & $\mathrm{SU}(4,4)$ | **Low–Medium** (linear algebra on $\bigwedge^3 V_6$ + $\mathrm{Gr}(2,5)$) | Asymmetric $k_a \neq k_{-a}$ explicitly breaks dihedral involution collapse; 20-dim period image. |
| **3** | **Crossover 3:** $G_{32}/G_{34}$ Covers & Non-Abelian Cubic 5-Folds (`2308.07186`) | Non-split $\mathrm{SU}(3,3)$ ($\delta = -2$) | **Medium** (Chevalley–Weil + character tables) | Directly tests and independently verifies the Hexagon $G_{32}/G_{34}$ heuristic + non-diagonal cubic 5-folds. |
| **4** | **Crossover 4:** $\mathrm{Gr}(2,6)$, $\mathrm{Gr}(3,6)$, $\mathrm{OG}_+(5,10)$ CIs (`1801.09586`) | $\mathrm{SU}(4,4)$ Weil eightfolds | **Medium–High** (Borel–Weil–Bott + Grassmannian Griffiths ring) | High-index homogeneous ambients break the projective Fano moduli ceiling for $(4,4)$. |
| **5** | **Crossover 5:** Markman $n=4$ Secant Sheaves & HK Sixfold/Eightfold Lifts | $\mathrm{SU}(4,4)$ Weil eightfolds | **High** (derived/lattice theory) | Aligns with the exact 2025–2026 mechanisms (`2502.03415`, `2504.13607`, `2607.18341`) that proved Weil 4-folds & split 6-folds. |
