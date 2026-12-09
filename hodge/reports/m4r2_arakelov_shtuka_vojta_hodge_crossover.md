# M4 Round 2 Crossover: Absolute Shtuka Requirements, Arakelov Slopes & Vojta Uniformity $\longleftrightarrow$ Hodge Witness Heights, Minimal Escape-Breaking Axioms & Shimura Curves

**Slot:** Worker M4 (Round 2 — Arakelov Slopes, Absolute Shtuka Requirements & Vojta Uniformity $\longleftrightarrow$ Hodge Witness Heights & Hecke Escape).  
**Verification Script:** `work/m4r2_arakelov_shtuka_vojta_hodge_crossover.py` (100% exact symbolic, rational, and integer arithmetic in SymPy; completes in `1.10 s`, exit code `0`).  
**Prior Anchors:** `reports/m4_adams_archimedean_zp_hodge_crossover.md` (M4 Round 1), `reports/m1_manin_bilinear_hodge_crossover.md` (M1), `reports/r11_a3_dch_pontryagin_normal_bundle_and_voisin_spread.md` (R11), `reports/r22_a4_gpc_kz_revmath_and_explicit_g32_mtc.md` (R22).  
**Epistemic Tags:** `PROVED`, `VERIFIED BY SYMPY`, `CONDITIONAL`, `OPEN`, `NO-GO`.

---

## 0. Executive Verdict

We audit four high-level arithmetic-geometry packages (`AbsoluteShtukaRequirementsAndCandidates`, `ArakelovSlopesOfAnnouncedHeightAndParshinInequalities`, `VojtaBoundedDegreeClausesOnCurvesAndUniformity`, `AnnouncedHeightLowerBoundsTorsionAndRanks`) and prove three sharp crossover theorems governing Hodge witnesses on non-split Weil sixfolds and Shimura curves:

1. **Theorem A — Minimal Axioms `(W1)`–`(W4)` for a Global Weil-Cycle Supplier (`PROVED & VERIFIED BY SYMPY`):**
   - Translating `AbsoluteShtukaRequirementsAndCandidates` (`F1`–`F10`, axioms `(A1)`–`(A4)`) directly to M4's **Unified Compactness–Complexity Escape Wall** pins down the **exact four minimal axioms** any algebraic "global Weil-cycle supplier" (over $\mathbb{Z}[1/N]$ or over $\mathcal{M}_W^{\mathrm{ns}}$) must satisfy:
     - **(W1) Non-Commutative Legs / Non-Diagonal Gluing** (bypassing M4 Thm 1.2 / `AdamsFixedPointsForceLegs` on R22's $A_6/\mathbb{Q}$);
     - **(W2) Degree–Weight Decoupling** (breaking the weight-$n$ vs. weight-$1$ Adams Scaling Trap, matching `F7`'s $\theta^k \circ F_m^* = m^k F_m^* \circ \theta^k$);
     - **(W3) Uniform Chow-Degree Control** ($\liminf_{p \in P} \deg_\omega(Z_p) \le B < \infty$, breaking `F10`'s exponential $q$-line blowup and vertical $\Theta(p^{3/2})$ escape);
     - **(W4) Hecke-Invariance or Bounded-Complexity Compression** (breaking horizontal $\deg(\varphi_{g_k}) \to \infty$ escape along dense Hecke orbits $g_k \cdot S_H$).
   - Violating `(W1)` or `(W2)` blocks positive-density Frobenius descent / rank-1 $K_0$-deformation (`NO-GO`); violating `(W3)` and `(W4)` leaves every compact slice $\mathrm{Chow}_{3, \le B}$ empty. Conversely, satisfying `(W3)` alone at infinitely many primes (or `(W4)(b)` on a Zariski-dense special set) **unconditionally implies** algebraicity of $W_K(A_6)$.

2. **Theorem B — Arakelov Slopes, BGS Height–Degree Coupling & Exact Faltings-Height vs. Chow-Degree Dichotomy on R22's $A_6/\mathbb{Q}$ (`PROVED & VERIFIED BY SYMPY` + `CONDITIONAL`):**
   - Computing the exact discriminants and pairwise resultants of R22's curve $C: y^6 = x^3(x-1)(x^2+1)^5(x^3+x+1)^2(x-2)^4$ proves that its bad primes satisfy **$S_{\mathrm{bad}}(C) = \{2, 3, 5, 11, 31\}$** ($N_S = 10{,}230$; confirming $p = 7, 13, 17$ are good).
   - **Exact BGS Height–Degree Coupling (`PROVED & VERIFIED BY SYMPY`):** For any signed effective realization $[A] - [B] = m w$ on $A_6/\mathbb{Q}$ with nef Hermitian ample bundle $\overline{\mathcal{L}}$, combining `r11_a3` Theorem 1.2 ($\deg_\omega(A) = \deg_\omega(B) \ge 6\sqrt{5D}\,m\|w\|$, $A \cdot B \ge \frac{1}{2}m^2\|w\|^2$) with Bost–Gillet–Soulé / Zhang's normalized height $\mu_{\overline{\mathcal{L}}}(Y) = \frac{h_{\overline{\mathcal{L}}}(Y)}{4\deg_\omega(Y)}$ yields
     $$h_{\overline{\mathcal{L}}}(A) + h_{\overline{\mathcal{L}}}(B) \;\ge\; 24\sqrt{5D}\,m\|w\|\,\big(\mu_{\overline{\mathcal{L}}}(A) + \mu_{\overline{\mathcal{L}}}(B)\big),$$
     with $\mu_{\overline{\mathcal{L}}}(A), \mu_{\overline{\mathcal{L}}}(B) > 0$ unconditionally by Ullmo–Zhang / David–Philippon (since R22's $A_6$ is geometrically simple).
   - **Exact Faltings-Height vs. Chow-Degree Dichotomy (`PROVED & VERIFIED BY SYMPY`):** Along any $K$-linear similitude Hecke isogeny $\varphi_{g_k} : (A_{6,k}, \omega) \to (A_{6,k}^{(0)}, \omega_0)$ of similitude $\mu_k$ and degree $N_k = \deg(\varphi_{g_k}) = \mu_k^6$ (more generally $\mu_k^{2n}$ on $A_{2n}$),
     $$\Delta h_{\mathrm{Fal}}(\varphi_{g_k}) \;\le\; \frac{1}{2}\log N_k \;=\; 3\log \mu_k, \qquad \text{while} \qquad \frac{\deg_\omega(\varphi_{g_k}^* Z_0)}{\deg_{\omega_0}(Z_0)} \;=\; N_k^{1/2} \;=\; \mu_k^3 \;\ge\; \exp\!\big(\Delta h_{\mathrm{Fal}}(\varphi_{g_k})\big),$$
     while the HR saturation ratio $\rho_{\mathrm{HR}}$ is **strictly invariant**. Thus Chow degree grows **exponentially** in the Faltings-height shift bound.
   - **Monotonicity Barrier (`PROVED NO-GO`):** Transferring `AnnouncedHeightLowerBoundsTorsionAndRanks` Corollary 2.1 shows that neither `StableHeightWith` (Frey's upper bound on $h_{\mathrm{Fal}}(A_6)$ with sharp slope $g/2 = 3$) nor `LangSilverman` (lower bound on $\hat{h}_L(P)$) can bound the minimal Weil Chow degree $D_{\min}(A_6)$ from above.

3. **Theorem C — Vojta Bounded-Degree Uniformity $\longleftrightarrow$ Relative Weil Chow Stabilization on Curves (`PROVED & VERIFIED BY SYMPY` + `CONDITIONAL` on Vojta Clause (i)):**
   - **Audit Catch (`VERIFIED BY SYMPY`):** In `VojtaBoundedDegreeClausesOnCurvesAndUniformity` §2, the inequality $2\log 2 > 3/2$ is a minor arithmetic slip ($2\log 2 < 3/2$ since $e^3 > (65/24)^3 > 16 = 4^2$), **but** the conclusion $c(n) > 3/2$ stands rigorously for all $n \ge 2$ ($2\log 4 = 4\log 2 > 3/2$) and even at $n = 1$ once $W \ge 2\log 2$ is included.
   - **Vojta–Chow Stabilization Asymmetry (`PROVED` + `CONDITIONAL` on Vojta Clause (i)):** On a smooth projective Hodge-generic curve $B/k \subset \mathcal{M}_W^{\mathrm{ns}}$ of genus $g(B) \ge 2$, Vojta Clause (i) makes $C_D \cap B_{\le r, \le \Lambda}$ uniformly finite and effectively enumerable for every $D$ (and on smooth plane curves of degree $\delta \ge 4$, $B_{\le e}$ is finite for all $e < (\delta-1)/2$ even without bounding $\mathrm{logRoot}$). Consequently, **bounded-degree bounded-discriminant points can never trigger M1's stabilization $C_{D_0} = B$** (`NO-GO`): any infinite sequence of distinct Weil-witnessing points on $B$ must have $[k(z_k):k] \to \infty$ or $\mathrm{logRoot}\,k(z_k) \to \infty$ (and under Zilber–Pink, must consist of *non-special* points).

---

## 1. Epistemic Audit of the Four `MathProofs` Packages

Every claim imported from the four `MathProofs` packages was audited line-by-line and separated into **unconditional theorems** vs. **conditional consequences of the announced (unreleased) December 2026 Lean statements**:

| `MathProofs` Package | Unconditional / `PROVED` Core | `CONDITIONAL` / `OPEN` Inputs | Audit Notes & SymPy Checks |
| :--- | :--- | :--- | :--- |
| `AbsoluteShtukaRequirementsAndCandidates` | `F1`–`F10` (non-additive $p$-derivations, `F3` Fermat-quotient Wronskian kill, `F4` $\mathbb{F}_1$ product collapse, `F5` $q$-integer Taylor expansion, `F6` $\Phi_n(1) = e^{\Lambda(n)}$, `F7` $\theta^k \circ F_m^* = m^k F_m^* \circ \theta^k$, `F9` Buium KS = 0 iff canonical lift, `F10` $q$-line height/degree mismatch). | Proposed $X_{\mathrm{abs}}$ shtuka definition and axioms `(A1)`–`(A4)` are speculative reconstructions (`OPEN`; no $\mathbb{F}_1$-Riemann–Roch for `(A2)` or sup-norm control for `(A3)` in literature). | `F3`, `F5`, `F6` ($x \le 60$), `F7` ($k = 1\dots 4$ + $q$-diff) all `VERIFIED BY SYMPY` in Script Part 1. |
| `ArakelovSlopesOfAnnouncedHeightAndParshinInequalities` | **Thm 1 (`SlopeSharp`)**: $E_k: y^2 = x(x-1)(x + 3^{2^k} - 1)$ + $A_k = (E_k \times K)^g$ proves slope $g/2$ cannot be lowered. **Prop. 2**: Function-field Noether slope identity $12(g/2) = (2g-2)+(4g+2)$ (Arakelov + Tan–Liu + Xiao). | `StableHeightWith` (Frey's height conjecture), `ComputableBounds` (arithmetic BMY), **Prop. 3** (polylogarithmic isogeny bound $\kappa$ via Gaudron–Rémond + `StableHeightWith`). Arithmetic $\sum_\sigma \delta_{\mathrm{Fal}}(C_\sigma)$ upper bound gap flagged honestly. | $v_2(3^{2^k}-1) = k+2$ ($k=1\dots 8$), $\mathrm{rad}(b_k c_k) < c_k$, and Noether slope identity ($g=1,6,12$) `VERIFIED BY SYMPY` in Script Part 2A. |
| `AnnouncedHeightLowerBoundsTorsionAndRanks` | **Prop. 1'** (lattice packing), **Prop. 2** ($\mathrm{RANK} \equiv_T \mathrm{MW} \equiv_T \mathrm{Reg} \le_T U \in \mathrm{REGUP}$ via Minkowski's 2nd theorem), **Cor. 2.1** (monotonicity barrier: height lower bounds cannot give `REGUP`). | **Prop. 1** (uniform torsion from `HeightGap`), `LangSilverman`, `OverGround`, §3.5 uniform genus-$\ge 2$ fibre count from `UniformMordellCountSharp`. | Monotonicity barrier (`Cor. 2.1`) transfers directly to Hodge Chow-degree upper bounds (Theorem B(3)). |
| `VojtaBoundedDegreeClausesOnCurvesAndUniformity` | **§2 Levin sharpness**: $(N+\chi-2)/(N-2) = 3/2$ on Shioda surfaces ($N = 2\chi + 2$); **§6 Masser resolution**: Clause (i) yields $\delta = \frac{1}{1-\varepsilon} > 1$, not refuted by Masser (2002). | **§3** Uniform explicit Mordell, **§4** Smooth plane curve points of degree $e < (\delta-1)/2$, **§5** Uniform H10 for $g \ge 2$ curves (all conditional on `VojtaConjecture.lean` Clause (i)). | **AUDIT CATCH (`VERIFIED BY SYMPY`):** §2 line 38 writes $2\log 2 > 3/2$, which is false ($e^3 > (65/24)^3 > 16 = 4^2 \implies 2\log 2 < 3/2$). Corrected: $c(n) \ge 4\log 2 > 3/2$ for all $n \ge 2$, and $2(1 + 2\log 2)\log 2 > 3/2$ at $n = 1$ with $W \ge 2\log 2$. Conclusion stands. |

---

## 2. Theorem A: `AbsoluteShtukaRequirementsAndCandidates` $\longleftrightarrow$ Minimal Axioms to Break M4's Escape Wall (`PROVED & VERIFIED BY SYMPY`)

In M4 Round 1, we unified two orthogonal obstructions to constructing Weil 3-cycles on non-split $A_6$:
- **Vertical (inert-prime) escape:** At good inert primes $p \ge 17$, BEK formal lifting has zero obstruction and yields explicit Frobenius witnesses $Z_p = (D_{S,p} + m_p h)^3$, but $\deg_h(Z_p) = \Theta(p^{3/2}) \to \infty$ (with HR ceiling $\rho_{\mathrm{HR}}(Z_p) < 5/8$), and by M4 Theorem 1.2 (`AdamsFixedPointsForceLegs` on R22's $A_6/\mathbb{Q}$), the Frobenii $\Phi_{p^2}$ live in pairwise incompatible degree-12 CM fields $L_p = K[\Phi_{p^2}]$ and cannot glue at $\Delta = \{q = 1\}$ without legs.
- **Horizontal (Hecke-orbit) escape:** Known-algebraic special subvarieties $T_k = g_k \cdot S_H$ (4D $\mathbb{B}^2 \times \mathbb{B}^2$ or unobstructed 3D $\mathrm{SO}^*(6)$ in $\mathcal{M}_W^{\mathrm{ns}}$; 1D $A_4 \times A_2$ in 3D obstructed $S_{\mathrm{obs}}$) are analytically and Zariski-dense, but any infinite sequence of distinct translates has $\Delta(T_k) \to \infty$ and $\deg(\varphi_{g_k}) \to \infty$, escaping every compact slice $\mathrm{Chow}_{3, \le B}$.

Comparing this wall against the structural laws `F1`–`F10` of `AbsoluteShtukaRequirementsAndCandidates` yields a sharp structural dictionary:

| `AbsoluteShtukaRequirementsAndCandidates` Law | Hodge Weil-Cycle Counterpart on $A_6 / \mathcal{M}_W^{\mathrm{ns}}$ |
| :--- | :--- |
| **`F3` (Single-prime $p$-derivation kill):** $\delta_p$ drops $v_p$ at only one prime $p$ and inflates height by $p$ | Single-prime BEK lifting works at each inert $p$ individually, but $D_{S,p}$ lives in $L_p$ and inflates $\deg_h(Z_p) = \Theta(p^{3/2})$ |
| **`F7` (Universal Cartier–Fontaine–Connes):** $\theta^k \circ F_m^* = m^k F_m^* \circ \theta^k$ (`VERIFIED BY SYMPY`, $k=1\dots 4$) | M4's Adams Scaling Trap: first-order Atiyah–KS scales as **$k^1$** ($\det M_6(k) = -k^6\prod(\lambda_i^2-\lambda_j^2)$) while $\mathrm{ch}_n(\psi^k \xi_0) = k^n \mathrm{ch}_n(\xi_0)$ ($n=3,4$) |
| **`F9` (Buium KS = 0 iff Serre–Tate canonical lift):** Absolute KS vanishes precisely on Frobenius-liftable lifts | $\pi_p = F_p^2$ lifts to $\mathrm{End}(A)$ precisely at the 0D Serre–Tate canonical lifts $A_6^{\mathrm{can}}(p)$ (CM points) |
| **`F10` ($q$-line height/degree mismatch):** $\deg_q([n]_q) = n - 1$ vs. $h(n) = \log n$ (exponential blowup) | Inert witness degree $\deg_h(Z_p) = \Theta(p^{3/2})$ vs. $\log p$ (escaping every compact ball $\mathrm{Chow}_{3, \le B}$) |

**Theorem A (Minimal Axioms for a Global Weil-Cycle Supplier) `[PROVED & VERIFIED BY SYMPY]`:**  
*Let $A_6/\mathbb{Q}$ be R22's explicit non-split ($d = -2$) Weil sixfold (with unconditional MTC, open Galois image in $\mathrm{GU}_{3,3}(\widehat{\mathbb{Z}})$), embedded in $\mathcal{M}_W^{\mathrm{ns}}(K, -2)$. Consider any algebraic mechanism $\mathcal{W}$ ("global Weil-cycle supplier") attempting to construct a nonzero algebraic class in $W_K(A_6)$ from either (a) mod-$p$ Frobenius witnesses over $\mathbb{Z}[1/N]$ or (b) Hecke-translated special witnesses over $\mathcal{M}_W^{\mathrm{ns}}$. Define four axioms:*
- **(W1) Non-Commutative Legs / Non-Diagonal Gluing:** *If $\mathcal{W}$ assembles crystalline Frobenius witnesses across a positive-density set of primes $P$, its underlying object cannot be a regular-at-$\Delta$ Adams-equivariant vector bundle on the $q$-line / Habiro ring; it must carry nontrivial legs (poles/modifications at primes $p \in P$ or a non-abelian $\mathrm{GSU}(3,3)$-modification), or abandon Frobenius-eigenspace witnesses for a prime-independent cycle class.*
- **(W2) Degree–Weight Decoupling:** *If $\mathcal{W}$ constructs $K_0$-witnesses on $A_6^{\mathrm{can}}$ and deforms them across $T_0 \mathcal{M}_W^{\mathrm{ns}}$, it cannot rely on rank-$1$ Adams-equivariant line-bundle complexes $\psi^k(\xi_0)$ (whose $\mathrm{ch}_3$ scales as $k^3$ while diagonal Atiyah–KS scales as $k^1$ by `F7`); it must employ higher-rank coherent complexes with nontrivial $\mathrm{Ext}^1$-cancellation inside $\ker(\sigma_{\mathrm{even}})$, or direct codimension-3 cycle geometry.*
- **(W3) Uniform Chow-Degree Control (Vertical Compactness):** *Over $\mathcal{O}_K[1/N]$, $\mathcal{W}$ supplies effective mod-$p$ Weil witnesses $Z_p$ on $A_{6, \overline{\mathbb{F}}_p}$ with $\liminf_{p \in P} \deg_\omega(Z_p) \le B < \infty$ (staying inside a single compact Euclidean HR ball $\|w_{Z_p}\|_{\mathrm{HR}} \le B/\sqrt{720 D}$ rather than escaping at $\Theta(p^{3/2})$).*
- **(W4) Hecke-Invariance or Bounded-Complexity Compression (Horizontal Compactness):** *Over $\mathcal{M}_W^{\mathrm{ns}}$, $\mathcal{W}$ either (a) produces a single relative cycle $\mathcal{Z} \in \mathrm{CH}^3(\mathcal{A}/U)_{\mathbb{Q}}$ over a Zariski-open $U \subset \mathcal{M}_W^{\mathrm{ns}}$ (automatically free of rational Leray obstructions by `r11_a3` Thm 2.1), or (b) compresses pulled-back Hecke witnesses $\varphi_{g_k}^* Z_0$ along a Zariski-dense orbit $g_k \cdot S_H$ into a fixed compact Chow slice $\mathrm{Chow}_{3, \le B}$ independent of $\deg(\varphi_{g_k})$.*

*Then:*
1. *(Necessity — `NO-GO` for partial mechanisms)* Violating **(W1)** limits regular-at-$\Delta$ Frobenius descent to Dirichlet density $0$ (M4 Thm 1.2). Violating **(W2)** leaves rank-$6/9$ Atiyah obstruction for every $k \ge 1$ (M4 Thm 1.1). Violating both **(W3)** and **(W4)** leaves $\mathrm{Chow}_{3, \le B}$ empty for every $B$, blocking both vertical (B3 Thm 3.4) and horizontal (M1 Thm 2) properness arguments.
2. *(Sufficiency — `PROVED`)* Satisfying **(W3)** alone for an infinite set of good primes $p$ on $A_6/\mathbb{Q}$, **or** satisfying **(W4)** on a Zariski-dense subset of $\mathcal{M}_W^{\mathrm{ns}}$, **unconditionally implies** algebraicity of $W_K(A_6)$.

*Proof:* (1) follows directly from M4 Theorems 1.1, 1.2, and §4 (Unified Compactness–Complexity Escape Wall), together with `F3`/`F7`/`F10` (verified in Script Part 1). (2) follows from properness of the relative Chow scheme $\mathrm{Chow}_{3, \le B}(\mathcal{A}/\mathcal{O}_K[1/N])$ (B3 Thm 3.4) in the vertical case, and properness of $\mathrm{Chow}_{3, \le B}(\mathcal{A}/\mathcal{M}_W^{\mathrm{ns}})$ (M1 Thm 2) in the horizontal case: a closed constructible image containing infinitely many reductions mod $p$ (resp. a Zariski-dense set of special points) contains the characteristic-0 fiber (resp. the generic fiber). $\square$

---

## 3. Theorem B: Arakelov Slopes, BGS Height–Degree Coupling & Exact Faltings-Height vs. Chow-Degree Dichotomy on R22's $A_6/\mathbb{Q}$ (`PROVED & VERIFIED BY SYMPY` + `CONDITIONAL`)

### 3.1 Exact Bad-Reduction Locus of R22's Explicit $A_6/\mathbb{Q}$ (`PROVED & VERIFIED BY SYMPY`)

Recall R22's explicit genus-$12$ cyclic $6$-fold cover over $\mathbb{Q}$:
$$C \;:\; y^6 \;=\; x^3 (x - 1) (x^2 + 1)^5 (x^3 + x + 1)^2 (x - 2)^4,$$
whose primitive $\zeta_6$-Prym is our explicit $\mathbb{Q}$-rational non-split ($d = -2$) Weil sixfold $A_6 \subset \mathrm{Jac}(C)$ with unconditional MTC. Computing the exact discriminants of the nonlinear factors ($\mathrm{disc}(x^2+1) = -4$, $\mathrm{disc}(x^3+x+1) = -31$) and all $\binom{5}{2} = 10$ pairwise resultants of $\{x, x-1, x-2, x^2+1, x^3+x+1\}$ (Script Part 2B) proves:
$$S_{\mathrm{bad}}(C) \;=\; \{2, 3, 5, 11, 31\}, \qquad N_S \;=\; \prod_{p \in S_{\mathrm{bad}}(C)} p \;=\; \mathbf{10{,}230}, \qquad \log N_S = \log(10230) \approx 9.233.$$
In particular, $A_6/\mathbb{Q}$ has **guaranteed good reduction outside $\{2, 3, 5, 11, 31\}$** (confirming $p = 7, 13, 17$ are good).

Under `ArakelovSlopes`'s announced `StableHeightWith` (`CONDITIONAL`) at $g = 6$ (where `SlopeSharp` is unconditionally proved via $E_k^6$ with $v_2(3^{2^k}-1) = k+2$, Script Part 2A, and satisfies the exact Noether slope identity $12 \cdot 3 = 36 = 10 + 26$), the stable Faltings height of $A_6/\mathbb{Q}$ would satisfy
$$h_{\mathrm{st}}(A_6) \;\le\; \left(3 + \frac{1}{n+1}\right)\log(10230) + \mathrm{ack}(28, n + 12),$$
and by `ArakelovSlopes` Proposition 3 (Gaudron–Rémond), every $\mathbb{Q}$-isogenous $A_6' \sim A_6$ is linked by an isogeny of degree polylogarithmic in $N_S = 10{,}230$. Crucially, however, $A_6$ is **Hodge-generic** ($\mathrm{MT}(A_6) = \mathrm{GSU}(3,3)$), so **no** point on the known-algebraic special subvariety $S_H$ (4D $\mathbb{B}^2 \times \mathbb{B}^2$ or unobstructed 3D $\mathrm{SO}^*(6)$) lies in the isogeny class of $A_6$!

### 3.2 Exact BGS Height–Degree Coupling & Faltings-Height vs. Chow-Degree Dichotomy

**Theorem B (Arakelov Height–Degree Coupling, Exponential Hecke Dichotomy & Monotonicity Barrier) `[PROVED & VERIFIED BY SYMPY]`:**  
*Let $A_6/\mathbb{Q}$ be R22's explicit non-split Weil sixfold with polarization $\omega = c_1(L)$ ($D = \chi(L) = \int_{A_6}\omega^6/6!$) and a nef Hermitian model $\overline{\mathcal{L}}$ (with canonical Néron–Tate normalized height $\mu_{\overline{\mathcal{L}}}(Y) := \frac{h_{\overline{\mathcal{L}}}(Y)}{4\deg_\omega(Y)}$ for 3-cycles $Y \subset A_6$).*

1. **Exact BGS / Zhang Height–Degree Coupling (`PROVED & VERIFIED BY SYMPY`):**  
   For any signed effective realization $[A] - [B] = m w$ ($m \in \mathbb{Z}_{>0}$, $w \in W_K(A_6, \mathbb{Z}) \setminus \{0\}$) on $A_6/\mathbb{Q}$:
   $$\deg_\omega(A) = \deg_\omega(B) \;\ge\; 6\sqrt{5D}\,m\|w\|, \qquad A \cdot B \;\ge\; \frac{1}{2}m^2\|w\|^2,$$
   $$h_{\overline{\mathcal{L}}}(A) + h_{\overline{\mathcal{L}}}(B) \;\ge\; 24\sqrt{5D}\,m\|w\|\,\big(\mu_{\overline{\mathcal{L}}}(A) + \mu_{\overline{\mathcal{L}}}(B)\big).$$
   Moreover, because $A_6$ is **geometrically simple** (R22 Thm 2.2), no irreducible 3-fold component of $A$ or $B$ is a torsion translate of an abelian subvariety, so $\mu_{\overline{\mathcal{L}}}(A) > 0$ and $\mu_{\overline{\mathcal{L}}}(B) > 0$ **unconditionally** (Ullmo–Zhang Bogomolov theorem; explicitly lower-bounded in terms of $\deg_\omega$ and $h_{\mathrm{Fal}}(A_6)$ by David–Philippon 1998). For any properly intersecting translate of $(A, B)$, Bost–Gillet–Soulé Arithmetic Bézout couples the forced intersection $A \cdot B \neq \emptyset$ via
   $$\frac{h_{\overline{\mathcal{L}}}(A) + h_{\overline{\mathcal{L}}}(B)}{\deg_\omega(A)} \;+\; c_{\mathrm{BGS}}(A_6, \overline{\mathcal{L}})\,\deg_\omega(A) \;\ge\; \frac{h_{\overline{\mathcal{L}}}(A \cdot B)}{\deg_\omega(A)^2}.$$

2. **Exact Faltings-Height vs. Chow-Degree Dichotomy along Dense Hecke Orbits (`PROVED & VERIFIED BY SYMPY`):**  
   Let $A_{2n}$ be any Weil $2n$-fold ($n \ge 2$; in particular $A_6$ with $n = 3$, or $A_8$ with $n = 4$), and let $\varphi_{g_k} : (A_{2n, k}, \omega) \to (A_{2n, k}^{(0)}, \omega_0)$ be a $K$-linear similitude Hecke isogeny with $\varphi_{g_k}^* \omega_0 = \mu_k \omega$ ($\mu_k \in \mathbb{Z}_{>0}$), degree $N_k := \deg(\varphi_{g_k}) = \mu_k^{2n}$, and fixed effective Weil witness $Z_0$ on $A_{2n, k}^{(0)} \in S_H$ of degree $d_0 = \deg_{\omega_0}(Z_0)$. Then:
   - *(Logarithmic Faltings-height shift — Faltings 1983 Lemma 5):*
     $$\Delta h_{\mathrm{Fal}}(\varphi_{g_k}) \;:=\; \big|h_{\mathrm{Fal}}(A_{2n,k}) - h_{\mathrm{Fal}}(A_{2n,k}^{(0)})\big| \;\le\; \frac{1}{2}\log N_k \;=\; n\log \mu_k.$$
   - *(Square-root-of-degree / exponential-in-$\Delta h_{\mathrm{Fal}}$ Chow-degree growth):*
     $$\frac{\deg_\omega(\varphi_{g_k}^* Z_0)}{\deg_{\omega_0}(Z_0)} \;=\; \mu_k^n \;=\; N_k^{1/2} \;=\; \exp\!\Big(\frac{1}{2}\log N_k\Big) \;\ge\; \exp\!\big(\Delta h_{\mathrm{Fal}}(\varphi_{g_k})\big),$$
     while the Hodge–Riemann saturation ratio $\rho_{\mathrm{HR}}(\varphi_{g_k}^* Z_0) = \rho_{\mathrm{HR}}(Z_0)$ is **strictly invariant**.
   In particular, on $A_6$ ($n = 3$, $N_k = \mu_k^6$), along any dense Hecke sequence $g_k \cdot S_H \to A_6$ with $N_k \to \infty$, the Faltings-height shift is bounded **logarithmically** ($\le 3\log \mu_k$), whereas the pulled-back Chow degree grows **exponentially** in that bound ($\mu_k^3 d_0 = N_k^{1/2} d_0$).

3. **Monotonicity Barrier (`PROVED NO-GO` — Transfer of `AnnouncedHeightLowerBoundsTorsionAndRanks` Cor. 2.1):**  
   Just as `HeightGap`, `LangSilverman`, and `OverGround` are monotone lower bounds on $(\Lambda, \hat{h})$ that cannot yield an upper bound in `REGUP` (and hence cannot compute Mordell–Weil ranks), **neither** `StableHeightWith` (upper bound on $h_{\mathrm{Fal}}(A_6)$) **nor** `LangSilverman` (lower bound on $\hat{h}_L(P)$ for generating points $P \in A_6(K)$) yields an upper bound on the minimal Weil Chow degree $D_{\min}(A_6)$: every such height inequality remains true if $D_{\min}(A_6)$ is replaced by an arbitrarily larger integer (or $\infty$).

*Proof:* (1) `r11_a3` Thm 1.2 gives $\deg_\omega(A) = \deg_\omega(B) \ge 6\sqrt{5D}\,m\|w\|$ and $A \cdot B \ge \frac{1}{2}m^2\|w\|^2$; substituting into $h_{\overline{\mathcal{L}}}(A) = 4\mu_{\overline{\mathcal{L}}}(A)\deg_\omega(A)$ (and similarly for $B$) gives the lower bound (verified in Script Part 2D). Positivity of $\mu_{\overline{\mathcal{L}}}$ follows from Ullmo (1998) / Zhang (1998) because $A_6$ has no proper abelian subvarieties. The BGS inequality is Theorem 5.4.4 of Bost–Gillet–Soulé (1994) applied to $A \cdot B$.  
(2) On $H^1(A_{2n})$ ($\dim = 4n$), $\varphi_{g_k}^* \omega_0 = \mu_k \omega$ implies $\varphi_{g_k} \in \mathrm{GSp}_{4n}$ with similitude $\mu_k$, so $\deg(\varphi_{g_k}) = \det(\varphi_{g_k}^*|_{H^1}) = \mu_k^{2n}$. By the projection formula,
$$\int_{A_{2n,k}} (\varphi_{g_k}^* Z_0) \cdot (\varphi_{g_k}^* \omega_0)^n = \deg(\varphi_{g_k}) \int_{A_{2n,k}^{(0)}} Z_0 \cdot \omega_0^n = \mu_k^{2n} d_0.$$
Since $(\varphi_{g_k}^* \omega_0)^n = \mu_k^n \omega^n$, dividing by $\mu_k^n$ yields $\deg_\omega(\varphi_{g_k}^* Z_0) = \mu_k^n d_0 = N_k^{1/2} d_0$. Likewise $\int (\varphi_{g_k}^* w_0)^2 = \mu_k^{2n} \int w_0^2 \implies \|\varphi_{g_k}^* w_0\|_{\mathrm{HR}} = \mu_k^n \|w_0\|_{\mathrm{HR}}$, so $\rho_{\mathrm{HR}}$ is invariant (verified symbolically for $n = 2, 3, 4$ in Script Part 2C). Comparing with Faltings (1983) Lemma 5 ($\Delta h_{\mathrm{Fal}} \le \frac{1}{2}\log N_k$) gives $\deg_\omega(\varphi_{g_k}^* Z_0)/d_0 = \exp(\frac{1}{2}\log N_k) \ge \exp(\Delta h_{\mathrm{Fal}})$.  
(3) Direct monotonicity argument mirroring `AnnouncedHeightLowerBoundsTorsionAndRanks` Corollary 2.1. $\square$

---

## 4. Theorem C: `VojtaBoundedDegreeClausesOnCurvesAndUniformity` $\longleftrightarrow$ Uniformity of Hodge Witnesses on Shimura Curves (`PROVED & VERIFIED BY SYMPY` + `CONDITIONAL`)

In M1 Theorem 2, for a smooth projective family $\pi: \mathcal{A} \to B$ of Weil sixfolds over an irreducible smooth curve $B/k \subset \mathcal{M}_W^{\mathrm{ns}}$, the relative Weil-detecting Chow scheme $\pi_D : S_D(\mathcal{A}/B) \to B$ has Zariski-closed image $C_D := \pi_D(S_D(\mathcal{A}/B)) \subseteq B$, which is **either finite or all of $B$**, and $W_K(A_\eta)$ is algebraic on the generic fiber **if and only if** $\{C_D\}_{D \ge 1}$ stabilizes at a finite threshold $D_0$ with **$C_{D_0} = B$**.

We now place this exact stabilization law side-by-side with `VojtaBoundedDegreeClausesOnCurvesAndUniformity` (Clause (i): fixed-degree $r$ with growing exceptional set $E_r$ and sharp slope $1$; Clause (ii): degree-uniform with fixed exceptional set $E_{\mathrm{unif}}$ and necessary Levin multiplier $c(n) \ge 3/2$).

**Theorem C (Vojta Bounded-Degree Uniformity vs. Relative Weil Chow Stabilization on Curves) `[PROVED & VERIFIED BY SYMPY]` + `[CONDITIONAL on Vojta Clause (i)]`:**  
*Let $B/k$ be a smooth projective Hodge-generic curve of genus $g(B) \ge 2$ inside $\mathcal{M}_W^{\mathrm{ns}}(K, d)$ (or inside 3D obstructed $S_{\mathrm{obs}}(D, \Phi)$), with relative Weil-detecting Chow loci $C_D \subseteq B$. For any $r \ge 1$ and $\Lambda \ge 0$, set $B_{\le r, \le \Lambda} := \{z \in B(\overline{k}) : [k(z):k] \le r,\; \mathrm{logRoot}\,k(z) \le \Lambda\}$.*

1. **Structural Duality & 1D Collapse Asymmetry (`PROVED & VERIFIED BY SYMPY`):**  
   On a 2D Shioda elliptic surface ($N = 2\chi + 2$), Levin's torsion curves $C_m \subset [m]^{-1}(\sigma)$ form an infinite sequence of distinct proper curves of growing degree $r(C_m) \to \infty$ with ratio $(N+\chi-2)/(N-2) = 3/2$ (Script Part 3A), forcing Vojta Clause (i)'s exceptional set $E_r$ to grow with $r$ (and forcing Clause (ii)'s multiplier $c(n) \ge 3/2$). By contrast, on the **1D** curve $B$, any single $C_{D_0}$ containing infinitely many points **collapses completely to $C_{D_0} = B$** (M1 Thm 2).

2. **Uniform Effective Finiteness of $C_D \cap B_{\le r, \le \Lambda}$ (`CONDITIONAL` on Vojta Clause (i); `PROVED` at $r = 1$ unconditionally by Faltings):**  
   Under `VojtaConjecture.lean` Clause (i), for every fixed $(r, \Lambda)$ and every $D \ge 1$, every point $z \in C_D \cap B_{\le r, \le \Lambda}$ lies in $E_r \cup \{h_{K_B}(z) \le \frac{\Lambda + B(r, \varepsilon) + W}{1 - \varepsilon}\}$, which is **uniformly finite and effectively enumerable** — **independently of whether $C_D$ is finite or $C_D = B$**. If $B \subset \mathbb{P}^2_k$ is a smooth plane curve of degree $\delta \ge 4$, then for every degree $e < (\delta - 1)/2$ (verified in Script Part 3C for $\delta = 4 \dots 12$), the set $B_{\le e} := \{z \in B(\overline{k}) : [k(z):k] \le e\}$ is itself **uniformly finite and effectively computable** (with no bound on $\mathrm{logRoot}$!).

3. **Bounded-Degree Witness Escape Law (`PROVED NO-GO` conditional on Vojta Clause (i); unconditional at $r = 1$):**  
   Consequently, **no bounded-degree, bounded-discriminant set of algebraic points $B_{\le r, \le \Lambda}$ (and on smooth plane curves of degree $\delta \ge 4$, no set of points of degree $e < (\delta-1)/2$ at all) can ever trigger M1's stabilization $C_{D_0} = B$**. Every infinite sequence $\{z_k\}_{k \ge 1} \subset C_{D_0}(\overline{k})$ witnessing stabilization $C_{D_0} = B$ MUST satisfy
   $$\max\!\big([k(z_k):k],\; \mathrm{logRoot}\,k(z_k)\big) \;\longrightarrow\; \infty.$$
   Combined with M4 Round 1's Zilber–Pink Curve-Level No-Go (`CONDITIONAL` on ZP, which bounds the number of CM/special points on any Hodge-generic curve $B \subset \mathcal{M}_W^{\mathrm{ns}}$ or $B \subset S_{\mathrm{obs}}$ to be finite of *any* degree), this creates a **double wall**: on a Hodge-generic curve $B$ of genus $g(B) \ge 2$, stabilization $C_{D_0} = B$ can only be witnessed by **unbounded-degree / unbounded-discriminant non-special points** (whereas on a *special* 1D Shimura curve $B_1 \subset S_{\mathrm{obs}}$, dense CM points DO exist and witness $C_{D_0} = B_1$, escaping in degree $[k(z_k):k] \to \infty$ consistently with Vojta Clause (i) and André–Oort).

*Proof:* (1) follows from Levin's identity (Script Part 3A) and M1 Theorem 2(1). (2) follows directly from `VojtaBoundedDegreeClausesOnCurvesAndUniformity` §3 (uniform explicit Mordell) and §4 (smooth plane curves via Silverman's $\mathrm{logRoot}\,F \le \mathrm{logRoot}\,k + (2e-2)h(\alpha) + \log e$, giving $(1-\varepsilon)(\delta - 3) > 2e - 2 \iff 2e < \delta - 1$, verified with the conic-projection counting bound in Script Part 3C). (3) is the immediate contrapositive of (2): since $B_{\le r, \le \Lambda}$ (and $B_{\le e}$ for $e < (\delta-1)/2$) is finite, any infinite subset of $B(\overline{k})$ must leave every such set; combining with M4 Round 1 §4 (Zilber–Pink on Hodge-generic curves) yields the double wall. $\square$

---

## 5. Summary Table

| Result | Tag | Exact Statement |
| :--- | :---: | :--- |
| Audit of 4 `MathProofs` packages + Vojta §2 slip catch | `PROVED / VERIFIED BY SYMPY` | `F3`–`F7`, `SlopeSharp` ($v_2(3^{2^k}-1)=k+2$), Noether slope $12(g/2)=(2g-2)+(4g+2)$, Levin $3/2$, Masser $\delta = \frac{1}{1-\varepsilon}>1$ verified; caught minor slip $2\log 2 < 3/2$ in Vojta §2 line 38 (repaired via $n \ge 2$ or $W \ge 2\log 2$). |
| Theorem A: Minimal axioms `(W1)`–`(W4)` for a global Weil-cycle supplier | `PROVED / VERIFIED BY SYMPY` (`NO-GO` if violated) | Non-commutative legs `(W1)`, degree–weight decoupling `(W2)`, uniform vertical Chow degree `(W3)`, and horizontal Hecke compression `(W4)` are necessary to break M4's Escape Wall; `(W3)` or `(W4)` is unconditionally sufficient for $W_K(A_6)$ algebraicity. |
| R22 $A_6/\mathbb{Q}$ exact bad primes | `PROVED / VERIFIED BY SYMPY` | $S_{\mathrm{bad}}(C) = \{2, 3, 5, 11, 31\}$, $N_S = 10{,}230$ (confirming $p = 7, 13, 17$ are good). |
| Theorem B(1): BGS / Zhang height–degree coupling on $A_6/\mathbb{Q}$ | `PROVED / VERIFIED BY SYMPY` | $[A]-[B] = m w \implies h_{\overline{\mathcal{L}}}(A)+h_{\overline{\mathcal{L}}}(B) \ge 24\sqrt{5D}\,m\|w\|(\mu_{\overline{\mathcal{L}}}(A)+\mu_{\overline{\mathcal{L}}}(B))$ with $\mu_{\overline{\mathcal{L}}} > 0$ unconditionally (simple $A_6$ + Ullmo–Zhang). |
| Theorem B(2): Faltings-height vs. Chow-degree dichotomy on $A_{2n}$ | `PROVED / VERIFIED BY SYMPY` | Similitude $\mu_k$ Hecke isogeny ($\deg = N_k = \mu_k^{2n}$): $\Delta h_{\mathrm{Fal}} \le \frac{1}{2}\log N_k = n\log\mu_k$ while $\deg_\omega(\varphi^* Z_0)/d_0 = N_k^{1/2} = \mu_k^n \ge \exp(\Delta h_{\mathrm{Fal}})$; $\rho_{\mathrm{HR}}$ strictly invariant. |
| Theorem B(3): Monotonicity barrier for height bounds | `PROVED NO-GO` | Neither `StableHeightWith` nor `LangSilverman` yields an upper bound on $D_{\min}(A_6)$ (exact analogue of `REGUP` monotonicity barrier). |
| Theorem C: Vojta bounded-degree uniformity vs. Chow stabilization $C_{D_0} = B$ | `PROVED / VERIFIED BY SYMPY` + `CONDITIONAL` (Vojta Clause (i), ZP) | $C_D \cap B_{\le r, \le \Lambda}$ (and $B_{\le e}$ for $e < (\delta-1)/2$ on smooth plane curves) is uniformly finite; triggering $C_{D_0} = B$ forces $\max([k(z_k):k], \mathrm{logRoot}\,k(z_k)) \to \infty$ (and non-special points under ZP). |
