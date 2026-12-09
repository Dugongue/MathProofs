# Master Literature & Crossover Synthesis for the Hodge Conjecture Grind

**Date:** 2026-12-09  
**Target:** Active Hodge Conjecture development (`<local-path>`, Rounds 4–9)  
**Companion Worker Reports:**
1. **Worker 1 (Weil Sixfolds, Monodromy & Ball Quotients):** `w1_weil_sixfolds_monodromy_crossover.md`
2. **Worker 2 (Derived Categories, Secant Sheaves & Parity):** `w2_derived_secant_parity_crossover.md`
3. **Worker 3 (Complex Lagrangians, Smoothing & Calibrations):** `w3_lagrangian_calibration_crossover.md`
4. **Worker 4 (Arithmetic Lifting, $p$-adic/Prismatic VHC & Logic):** `w4_arithmetic_padic_logic_crossover.md`

---

## 1. Epistemic Hygiene & Baseline Alerts

- **Strict Source Tagging:** Every arXiv and Hexagon ID below was live-verified via `search_web`. AI-generated Hexagon preprints (`hexagon:2610.00246`, `2610.00387v2`, `2610.00371`, `2612.00468v1`, `2612.00734v1`) are **never** cited as proved results — they are treated strictly as heuristic testbeds to audit or refute.
- **Withdrawal Alert:** `arXiv:2609.27916` (Ningyi Li, powers of abelian/CM fourfolds) records an author reorganization/withdrawal — **do not cite unconditionally**.
- **Baseline Correction for Round 7 (`r7_a4`):** The rational Hodge Conjecture is now resolved in verified 2025–2026 arXiv literature for **all Weil fourfolds** (all $K$, all discriminants) and **discriminant $-1$ Weil sixfolds** (Markman `arXiv:2502.03415`, ICM 2026 `arXiv:2509.23403`; Floccari–Fu `arXiv:2504.13607`; van Geemen–Rapagnetta `arXiv:2607.18341`). However, Markman's cycles are **virtual** ($K_0$), leaving **non-split Weil sixfolds ($d \neq -1$)**, **higher Weil $2n$-folds ($2n \ge 8$)**, **effective/smooth $\eta_n$-null realization**, and **Ganz–Manin cancellation strict interiority** genuinely open.

---

## 2. Highest-Leverage Cross-Track Breakthroughs (Ranked)

### Priority 1 (Cross-Track Synergy — Slots 1 & 2): Brauer-Twisted Secant Sheaves in $D^b(X, \alpha)$ & 1-Twisted Semi-Homogeneous Bundles
- **Verified Anchors:** Ruoxi Li (`arXiv:2511.19282`, `arXiv:2605.30530`), Martin Olsson (`arXiv:2501.05599`, IMRN 2025), Z. Li–Z. Lu–Z. Tang (`arXiv:2510.22612`), Hotchkiss–Perry (`arXiv:2405.03315`), Markman (`arXiv:2509.23403`).
- **Why This Unblocks TWO Slots at Once:**
  - **Slot 2 (Parity & Gerbe Obstruction Kill):** Moving to a 2-torsion Brauer twist $\alpha = \exp(2\pi i B) \in \mathrm{Br}(X_4)[2]$:
    1. **Escapes the Engel–de Gaay Fortman–Schreieder parity wall** (`arXiv:2507.15704`, `r8_a2`): only $\mathcal{E}nd(\mathcal{E})$ is untwisted, and $c_2(\mathcal{E}nd(\mathcal{E})) = 2r c_2 - (r-1)c_1^2$ is automatically even for even rank $r$.
    2. **Cancels the 5/6 $\Delta_\theta(\Lambda^2 V)$ gerbe obstruction:** A 1-twisted semi-homogeneous bundle $E_B$ has nonzero Atiyah class $\mathrm{At}(E_B) = \mu \cdot \mathrm{id}$, giving $\kappa_{E_B}(\beta, 0, \alpha_\beta) = \big(\alpha_\beta - \frac{1}{2}\beta \lrcorner (\mu \wedge \mu)\big)\cdot \mathrm{id}$.
    3. Pulling back via a minimal trivializing isogeny $f: Y_4 \to X_4$ (`arXiv:2605.30530`) converts $\mathcal{E}$ into an untwisted object on a non-principally polarized abelian fourfold $Y_4$.
  - **Slot 1 (Non-Split Weil Sixfolds $d = -2$):** Twisting Markman's abelian 3-fold $B$ by $\alpha \in \mathrm{Br}(B)[2]$ shifts the twisted Mukai lattice $\widetilde{H}(B, \alpha)$ into the **non-split $d = -2$ discriminant class**, bypassing the rational-isotropic-splitting obstruction at $d = -2$!
- **Immediate Action:**
  - **Slot 2:** Compute $\kappa_{E_B}|_{\Delta_\theta(\Lambda^2 V)}$ and the parity of $c_2(\mathcal{E}nd(\mathcal{E}))\cdot\theta$ for 1-twisted semi-homogeneous bundles on $(X_4, \theta)$ and trivializing isogenies $Y_4 \to X_4$.
  - **Slot 1:** Test $\widetilde{H}(B, \alpha)$ for $\alpha \in \mathrm{Br}(B)[2]$ to verify whether $\mathrm{ch}_3^\alpha(\mathcal{F})$ lands in $W_K(A_t)$ for $d = -2$.

---

### Priority 2 (Slot 1 — Directly Escapes the 1D-Fiber Relative-Square No-Go): $G_{33}$ ($d=5$, $r=14$) 2D-Fiber Direct 3-Fold
- **Verified Anchors:** Nagano–Shiga (`arXiv:2004.08081`), Couwenberg–Heckman–Looijenga (`arXiv:math/0311404`, IHES 2005), Greer–Tayou (`arXiv:2507.13299`, `arXiv:2603.01251`), García (`arXiv:2301.08733`).
- **Mechanism:** Unlike $G_{32}$ (order-3 reflections, where $r=14$ forces split $d=-1$), all 45 reflections in $G_{33}$ ($|G_{33}| = 51{,}840$, Burkhardt group) have **order 2**, each contributing a local determinant factor $2 \notin N(\mathbb{Q}(\sqrt{-3})^\times)$.
  - Taking **$r = 14$** (13 order-2 reflections + 1 element $g_1$ of $\mathrm{rk}(g_1 - I_5) = 3$) gives $\dim_K H^1_{\mathrm{par}} = 13 + 3 - 10 = 6$, **2-dimensional fibers** ($\dim \mathcal{M}_{0,14} - 9 = 2$), AND an **odd** power $2^{13} \equiv 2 \pmod{N(K^\times)}$ — **automatically non-split $d = -2$** whenever $g_1$'s local factor is a norm! (Similarly $r = 15$ gives 3D fibers.)
  - The 2D fiber $B_t$ sweeps out a **direct 3-fold** $\mathcal{T}_t \to B_t$ into $A_t$ (no Pontryagin product), completely escaping Round 4's 1D-Fiber Relative-Square No-Go. Because reflections are self-inverse $(R_w, R_w)$, Slot 1's Mehta–Seshadri + boundary clutching dominance proof ports directly.
- **Secondary Slot 1 Audit:** Stress-test Severn's heuristic `hexagon:2610.00246` (51 cyclic intermediate quotients on $G_{32}$) against the $\mathrm{NS}(J(C_s)) = \mathrm{NS}(A_t^4) \oplus \mathrm{NS}(B_s)$ splitting obstruction, and run the **Boundary $N^3$-Projection Test** (García `2301.08733`) using 3 independent rank-1 transvections $N_1, N_2, N_3$ to separate $W_K(A_t)$ from $\mathbb{Q}\omega^3$ in $\mathrm{Gr}^W_{12} H^6_{\lim}(A_t)$.
- **Immediate Action:** Build `work/r5_g33_2d_fiber_scout.py` to classify $G_{33}$ ($r=14, 15$) tuples with $\dim H^1_{\mathrm{par}} = 6$, signature $(3,3)$, and non-split $d=-2$, and port the Mehta–Seshadri boundary clutching dominance check.

---

### Priority 3 (Slot 2 — Off-Jacobian Even-$m$ + Reduced DT4): Dominant Prym $\mathcal{P}_5 \twoheadrightarrow \mathcal{A}_4$ & Reduced Oh–Thomas Virtual Cycles
- **Verified Anchors:** Engel–de Gaay Fortman–Schreieder (`arXiv:2507.15704`, `2507.15695`, `2512.04902`), Patel–Zhang (`arXiv:2506.13729`), Oh–Thomas (`arXiv:2009.05542`, `2305.16441`), Kiem–Park (`arXiv:2012.13167`), Bae–Kool–Park (`arXiv:2208.09474`, Geom. Topol. 2026; `2402.06526`), Markman (`arXiv:2509.23079`).
- **Mechanisms:**
  1. **Dominant Prym Locus ($\mathcal{P}_5 \twoheadrightarrow \mathcal{A}_4$):** The Abel–Prym curve has class $2\gamma_3$ (even!), matching the surviving even $m = 2, 4$ Mukai vectors ($v = 2\cos\theta$ or $\cos\theta + \sin\theta$) and **eliminating the Schottky normal obstruction $\xi_{\mathrm{Sch}}$ automatically** because $\mathcal{P}_5$ dominates $\mathcal{A}_4$.
  2. **Negative $\mathrm{vdim}_{\mathbb{C}}$ Is NOT a No-Go:** Kiem–Park (`2012.13167`) and Bae–Kool–Park (`2208.09474`) show that when $h^{2,0}(X_4) = 6 > 0$, removing the non-degenerate 12-dim orbit summand $W^2$ lifts $\mathrm{vdim}_{\mathbb{C}} = 1 - 4Dm$ by $+6$, and isotropic Hodge cosections further lift $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}}$. A nonzero reduced Oh–Thomas virtual cycle proves the **variational Hodge conjecture without Buchweitz–Flenner semiregularity**.
  3. **Heuristic Special-Locus Check:** Independently test `hexagon:2612.00468v1` (whether $\gamma_3 = \theta^3/6$ is algebraic on $\mathcal{A}_4(\zeta_3) \setminus \mathcal{J}_4$) as an off-Jacobian $m=1$ sanity check.

---

### Priority 4 (Slot 3/4 — Escapes Hartogs & $n \ge 3$ Cokernel $\mathcal{Q}$): Blowup + $d$-Semistable Normal-Crossing Log-Lagrangian Bridges & Equivariant $L_\infty$ Semiregularity
- **Verified Anchors:** Höring–Lazić–Lehn (`arXiv:2610.31497`, Oct 2026), C. Lehn (`arXiv:1112.1887`), Z. Ran (`arXiv:1311.2656`), Perry (`arXiv:2604.00511`), Bandiera–Manetti (`arXiv:2111.12985`), Bogomolov–Tschinkel (`arXiv:math/0006135`), Krämer–Weissauer (`arXiv:1111.4947`, `1309.3754`).
- **Mechanisms:**
  1. **Bypassing Hartogs' Extension No-Go (`r8_a4`):** Blowing up $A_4 = (E\times E)^2$ at the 256 isolated transverse nodes of $Z_{\mathrm{red}}^{\mathrm{gen}}$ separates branches into skew $(-1)$-lines $\ell_1, \ell_2 \subset E_p \cong \mathbb{P}^3$. Bridging each pair with two planes $H_{p,1} \cup_{m_p} H_{p,2} \subset \mathbb{P}^3$ yields **exact Friedman $d$-semistability** ($\mathcal{T}^1|_{\ell_i} \cong \mathcal{O}(-1)\otimes \mathcal{O}(+1) \cong \mathcal{O}_{\mathbb{P}^1}$) with a **1-dimensional singular locus** (Hartogs does not apply!) and $\pi^*\eta_2|_{E_p} \equiv 0$. Crucially, each component $\widetilde{L}_i$ now has $n_i \ge 8$ boundary lines vs. $h^1(\mathcal{O}_{\widetilde{L}_i}) = 2$, escaping Round 8's single-curve coboundary injection!
  2. **Bypassing the $n \ge 3$ Cokernel $\mathcal{Q}$:** Replace single-form contraction $\Phi_{\eta_n}$ by the full equivariant Buchweitz–Flenner / $L_\infty$ Atiyah-class semiregularity map $\sigma: \mathrm{Ext}^2(\mathcal{O}_{Z_0}, \mathcal{O}_{Z_0}) \to \bigoplus_q H^{q+2}(\Omega^q_{A_{2n}})$ (`arXiv:2604.00511`, `2111.12985`), which uses all $\Omega^q_{A_6}$, not just $\eta_3$.
  3. **Smooth $\eta_2$-Null Surface Test:** Test Bogomolov–Tschinkel's explicit smooth non-fibered Lagrangian surfaces (`math/0006135`) for a nonzero $w_1$ component, and constrain minimal-invariant smooth $\eta_2$-null surfaces via Krämer–Weissauer Tannaka groups (`1111.4947`, `1309.3754`).
- **Immediate Action:** Compute the global $24 \times 256$ coboundary/incidence matrix of the blown-up bridged cycle $\widetilde{Z}_{\mathrm{red}}$ to test for a strictly positive global smoothing vector.

---

### Priority 5 (Slot 4 — Round 10): Unconditional $\Delta^0_1$ Abelian Fourfold Cycle Bounds, Algorithmic Atypical Hodge Loci, & CM Spreading-Out Threshold
- **Verified Anchors:** Broe (`arXiv:2608.28651`), Broe–Jiang (`arXiv:2611.30237`), Fu–Huang–Li (`arXiv:2609.38801`), Binda–Lundemo–Merici–Park (`arXiv:2601.14146`), Xiaowen Hu (`arXiv:2507.12458`), Howe–Klevdal (`arXiv:2603.22610`), Jiang–Shankar (`arXiv:2609.25703`), Baldi–Urbanik (`arXiv:2406.16628`, rev. Sep 2026), Baldi–Binyamini–Urbanik (`arXiv:2606.08882`), van Hoften–Sempliner (`hexagon:2610.00259`), U. Michigan notes (`hexagon:2611.00244`).
- **Mechanisms:**
  1. **Unconditional $\Delta^0_1$ Cycle Basis for All Abelian Fourfolds over $\mathbb{F}_q$:** Plugging Broe–Jiang (`2611.30237`, Tate conjecture for all abelian fourfolds) into Slot 4's Post–Tate Dichotomy (`r9_a4` Thm 1.3(4)) unconditionally gives a **computable minimal cycle degree bound $B(q, A, 2)$**.
  2. **Splitting $\mathrm{Hdg}_{\overline{\mathbb{Q}}}$ Complexity:** Baldi–Urbanik (`2406.16628`) compute **atypical positive-dimensional Hodge loci (level $\ge 3$)** algorithmically from Picard–Fuchs equations, dropping them from $\Pi^0_1$ to **$\Delta^0_1$** and isolating true $\Pi^0_1$ period-vanishing hardness strictly to **0-dimensional / typical** loci.
  3. **Exact CM-to-Non-CM Spreading-Out Barrier:** Combining `hexagon:2610.00259` + Binda–Lundemo–Merici–Park (`2601.14146`, semistable Hyodo–Kato BEK) + Howe–Klevdal (`2603.22610`, counterexample to local $p$-adic André–Oort) + Xiaowen Hu (`2507.12458`, $W_n(k)$ Chern character) shows horizontal Weil classes lift formally over $W_n$ automatically, isolating the *entire* gap to **algebraization of formal $K_0$-towers** (= uniform denominator/degree bound, matching Slot 4's Modular Lattice Tree threshold $\limsup(n - v_p(N_n)) = \infty$).
- **Immediate Action:** Build `work/r10_exotic_surface_degree_E0_4.py` extending `r9_a4` Thm 1.5 ($\deg_\Theta(C) \ge \sqrt{p+1}$) to **codimension-2 exotic surfaces on $A_4 = E_0^4$** ($b_4 = 70$, supersingular $\bar{m}_2 = 70$ at $p \equiv 3 \pmod 4$) and map Hu's $W_n(k)$ Chern-character denominators onto the Modular Lattice Tree threshold.
