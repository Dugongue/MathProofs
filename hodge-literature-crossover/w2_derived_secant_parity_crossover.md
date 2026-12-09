# Worker 2 Report: Derived Categories, Secant Sheaves & Integral-Hodge Parity Literature Crossover

**Target Context:** [r8_a2_schottky_and_linfty_obstruction.md](../hodge/reports/r8_a2_schottky_and_linfty_obstruction.md)  
**Scope:** Concrete mathematical crossovers from 2020–2026 arXiv & Hexagon literature to unblock Slot 2 after the Round 8 No-Go results (Engel–de Gaay Fortman–Schreieder parity kill of odd $m = A^2+B^2$, first-order Schottky + 5/6 coupled Poisson+gerbe obstruction of $\mathcal{E}$, negative DT4 $\mathrm{vdim}_{\mathbb{C}} = 1 - 4Dm \le -7$, and the two-spinor fiber-product algebra $R^* \cong \Lambda^*(L_+) \times_{\mathbb{C}} \Lambda^*(L_-)$).

---

## 1. Verified Literature Table

Every arXiv ID and Hexagon ID below was verified via live web search during this session. Epistemic provenance is strictly tagged.

| ID | Authors & Title | Year / Venue | Epistemic Status | Core Relevance to Slot 2 |
|:---|:---|:---|:---|:---|
| [`arXiv:2507.15704`](https://arxiv.org/abs/2507.15704) | P. Engel, O. de Gaay Fortman, S. Schreieder — *Matroids and the integral Hodge conjecture for abelian varieties* | 2025 | `HUMAN PREPRINT` | Proves every algebraic 1-cycle on a very general PPAV $(X_g, \theta)$ ($g \ge 4$) is an **even** multiple of $\gamma_{g-1} = \theta^{g-1}/(g-1)!$ (while Prym curves realize $2\gamma_3$ on very general $X_4 \in \mathcal{A}_4$). Source of the Round 8 Parity No-Go. |
| [`arXiv:2507.15695`](https://arxiv.org/abs/2507.15695) | P. Engel, O. de Gaay Fortman, S. Schreieder — *Combinatorics and Hodge theory of degenerations of abelian varieties: A survey of the Mumford construction* | 2025 | `HUMAN PREPRINT` | Technical survey of multivariable Mumford degenerations underlying the matroidal parity obstruction. |
| [`arXiv:2512.04902`](https://arxiv.org/abs/2512.04902) | P. Engel, O. de Gaay Fortman, S. Schreieder — *Optimality of the Prym-Tyurin construction for $\mathcal{A}_6$* | 2025 | `HUMAN PREPRINT` | Determines the exact minimal algebraic curve multiple ($6\gamma_5$) on very general $X_6 \in \mathcal{A}_6$, showing how Prym-Tyurin constructions saturate the minimal surviving multiple. |
| [`arXiv:2202.05230`](https://arxiv.org/abs/2202.05230) | T. Beckmann, O. de Gaay Fortman — *Integral Fourier transforms and the integral Hodge conjecture for one-cycles on abelian varieties* | 2022 / *Compos. Math.* | `VERIFIED ARXIV / PEER-REVIEWED` | Lifts Fourier–Mukai transforms to integral Chow groups; proves IHC for 1-cycles on PPAVs whose minimal class $\gamma_{g-1}$ is algebraic. |
| [`arXiv:2502.03415`](https://arxiv.org/abs/2502.03415) | E. Markman — *Cycles on abelian $2n$-folds of Weil type from secant sheaves on abelian $n$-folds* | 2025 | `HUMAN PREPRINT` | Constructs Weil classes on abelian $2n$-folds via Orlov's equivalence and secant sheaves on abelian $n$-folds; settles $2n=6$ (disc. $-1$) and via Schoen degeneration settles abelian fourfolds of Weil type. |
| [`arXiv:2509.23079`](https://arxiv.org/abs/2509.23079) | E. Markman — *Secant sheaves on abelian $n$-folds with real multiplication and Weil classes on abelian $2n$-folds with complex multiplication* | 2025 (rev. 2026) | `HUMAN PREPRINT` | Generalizes secant sheaves to abelian $n$-folds with **real multiplication** $F$, enlarging the spinor-secant space beyond $\mathrm{span}(\cos\theta, \sin\theta)$. |
| [`arXiv:2509.23403`](https://arxiv.org/abs/2509.23403) | E. Markman — *Secant sheaves and Weil classes on abelian varieties* | 2025 (rev. Feb 2026, ICM 2026) | `HUMAN PREPRINT` | ICM 2026 synthesis of the secant-sheaf + equivariant semiregularity + spin-representation program. |
| [`arXiv:1805.11574`](https://arxiv.org/abs/1805.11574) | E. Markman — *The monodromy of generalized Kummer varieties and algebraic cycles on their intermediate Jacobians* | 2018 | `VERIFIED ARXIV / PEER-REVIEWED` | Realizes Weil abelian fourfolds as $J^3(\mathrm{Kum}_n)$ and links hyperholomorphic sheaves to Weil classes. |
| [`arXiv:2106.06979`](https://arxiv.org/abs/2106.06979) | C. Voisin — *Footnotes to papers of O'Grady and Markman* | 2021 | `VERIFIED ARXIV / PEER-REVIEWED` | Expands Kuga–Satake and intermediate Jacobian geometry for generalized Kummer manifolds. |
| [`arXiv:1912.02659`](https://arxiv.org/abs/1912.02659) | K. G. O'Grady — *Modular sheaves on hyperkähler varieties* | 2019 / *Alg. Geom.* 2022 | `VERIFIED ARXIV / PEER-REVIEWED` | Defines modular sheaves whose discriminants satisfy deformation-invariance conditions across polarized moduli. |
| [`arXiv:2202.01184`](https://arxiv.org/abs/2202.01184) | T. Beckmann — *Atomic objects on hyper-Kähler manifolds* | 2022 / *J. Alg. Geom.* 2025 | `VERIFIED ARXIV / PEER-REVIEWED` | Introduces atomic objects (cohomologically 1-obstructed sheaves/complexes) and proves formality / LLV-structure of their $\mathrm{Ext}^*$ algebras. |
| [`arXiv:2411.18528`](https://arxiv.org/abs/2411.18528) | A. Bottini — *O'Grady's tenfolds from stable bundles on hyper-Kähler fourfolds* | 2024 | `HUMAN PREPRINT` | Constructs projectively hyperholomorphic / modular rank-$\ge 2$ bundles via atomic objects and derived equivalences. |
| [`arXiv:2603.23033`](https://arxiv.org/abs/2603.23033) | A. Bottini, E. Macrì, P. Stellari — *Hyper-Kähler varieties: Lagrangian fibrations, atomic sheaves, and categories* | 2026 | `HUMAN PREPRINT` | 2025 Summer Institute survey covering atomic sheaves, stability conditions, and derived categories. |
| [`arXiv:2501.05599`](https://arxiv.org/abs/2501.05599) | M. Olsson — *Twisted derived categories and Rouquier functors* | 2025 / *IMRN* 2025 | `VERIFIED ARXIV / PEER-REVIEWED` | Describes $\mathrm{Aut}(D^b(X, \alpha))$ and Rouquier functors for $\mathbb{G}_m$-gerbes over abelian varieties. |
| [`arXiv:2510.22612`](https://arxiv.org/abs/2510.22612) | Z. Li, Z. Lu, Z. Tang — *Derived isogenies between abelian varieties* | 2025 (rev. 2026) | `HUMAN PREPRINT` | Proves derived Torelli for twisted abelian varieties and links twisted derived equivalences to principal isogenies. |
| [`arXiv:2511.19282`](https://arxiv.org/abs/2511.19282) | Ruoxi Li — *Point Objects and Derived Equivalences of Twisted Derived Categories of Abelian Varieties* | 2025 (rev. Oct 2026) | `HUMAN PREPRINT` | Classifies **1-twisted semi-homogeneous vector bundles** on $\mathbb{G}_m$-gerbes over abelian varieties and twisted Fourier–Mukai partners. |
| [`arXiv:2605.30530`](https://arxiv.org/abs/2605.30530) | Ruoxi Li — *Minimal Trivializing Isogenies of $\mathbb{G}_m$-gerbes over Abelian Varieties and Period-Index Problem* | 2026 | `HUMAN PREPRINT` | Uses 1-twisted semi-homogeneous bundles and $\mu_n$-lifts to construct minimal trivializing isogenies $f : Y \to X$ killing a Brauer class $\alpha$. |
| [`arXiv:2405.03315`](https://arxiv.org/abs/2405.03315) | J. Hotchkiss, A. Perry — *The period-index conjecture for abelian threefolds and Donaldson-Thomas theory* | 2024 | `HUMAN PREPRINT` | Connects Brauer classes on abelian varieties to reduced DT invariants and Hodge classes on twisted derived categories. |
| [`arXiv:2009.05542`](https://arxiv.org/abs/2009.05542) | J. Oh, R. P. Thomas — *Counting sheaves on Calabi-Yau 4-folds, I* | 2020 | `VERIFIED ARXIV / PEER-REVIEWED` | Constructs algebraic DT4 virtual cycles via square-root Euler classes of orthogonal obstruction bundles. |
| [`arXiv:2305.16441`](https://arxiv.org/abs/2305.16441) | J. Oh, R. P. Thomas — *Counting sheaves on Calabi-Yau 4-folds, II* | 2023 | `VERIFIED ARXIV / PEER-REVIEWED` | Matches algebraic Oh–Thomas cycles with Borisov–Joyce cycles via Kuranishi structures. |
| [`arXiv:2012.13167`](https://arxiv.org/abs/2012.13167) | Y.-H. Kiem, H. Park — *Localizing virtual cycles for Donaldson-Thomas invariants of Calabi-Yau 4-folds* | 2020 | `VERIFIED ARXIV / PEER-REVIEWED` | Proves Oh–Thomas virtual cycles localize to the zero locus of an **isotropic cosection**, producing reduced virtual cycles. |
| [`arXiv:2208.09474`](https://arxiv.org/abs/2208.09474) | Y. Bae, M. Kool, H. Park — *Counting surfaces on Calabi-Yau 4-folds I: Foundations* | 2022 / *Geom. Topol.* 2026 | `VERIFIED ARXIV / PEER-REVIEWED` | Constructs **reduced Oh–Thomas virtual cycles** via cosection localization, proves deformation invariance along Hodge loci, and proves the **variational Hodge conjecture** whenever the reduced cycle is nonzero. |
| [`arXiv:2402.06526`](https://arxiv.org/abs/2402.06526) | Y. Bae, M. Kool, H. Park — *Counting surfaces on Calabi-Yau 4-folds II: $\mathrm{DT}$-$\mathrm{PT}_0$ correspondence* | 2024 | `HUMAN PREPRINT` | Extends reduced DT4/PT0 invariants and Lefschetz reduction principles to 3D DT/PT. |
| [`arXiv:2506.13729`](https://arxiv.org/abs/2506.13729) | D. Patel, Y. Zhang — *Algebraicity of Hodge classes on some generalized Prym Varieties* | 2025 | `HUMAN PREPRINT` | Revisits Schoen's cycle constructions on generalized Prym varieties. |
| `hexagon:2612.00468v1` | F. Alderliefste — *Abelian fourfolds with an automorphism of order three and the integral Hodge conjecture for one-cycles* | Dec 2026 / Hexagon | `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)` | Claims $\gamma_3 = \theta^3/6$ is algebraic on every PPAV $(X_4, \theta)$ with an order-3 automorphism $\rho^2+\rho+1=0$. Unrefereed repository (AI-assisted submissions); **treat strictly as heuristic until independently verified**. |

---

## 2. Five Concrete Mathematical Crossover Proposals for Slot 2

### Crossover 1 (Highest Leverage): Brauer-Twisted Secant Sheaves in $D^b(X_4, \alpha)$ & 1-Twisted Semi-Homogeneous Bundles
*Simultaneously attacks **both** the Engel–de Gaay Fortman–Schreieder Parity No-Go AND the 5/6 $\Delta_\theta(\Lambda^2 V)$ gerbe obstruction!*

- **Grounded In:** Ruoxi Li (`arXiv:2511.19282`, `arXiv:2605.30530`), Li–Lu–Tang (`arXiv:2510.22612`), Olsson (`arXiv:2501.05599`), Hotchkiss–Perry (`arXiv:2405.03315`).
- **Why Round 8 Hit a Double Wall:**
  1. In `r8`, any untwisted object $\mathcal{E}' \in D^b(X_4)$ with $v(\mathcal{E}') = A\cos\theta + B\sin\theta$ and odd $m = A^2+B^2$ produces an algebraic 1-cycle $c_2(\mathcal{E}') \cdot \theta = 3(A+B^2)\gamma_3$, violating `arXiv:2507.15704`.
  2. In `r8` Theorem 2, $\mathcal{E} = \mathrm{Cone}(\mathcal{O}_{X_4} \to F)[-1]$ was killed along 5 of the 6 coupled Poisson+gerbe directions $\Delta_\theta(\Lambda^2 V)$ specifically because $\mathrm{At}(\mathcal{O}_{X_4}) = 0$, leaving $\kappa_{\mathcal{O}_{X_4}}(\beta, 0, \alpha_\beta) = \alpha_\beta \cdot \mathrm{id}$ completely uncancelled.
- **The Crossover Mechanism:**
  Replace $D^b(X_4)$ with the **Brauer-twisted derived category** $D^b(X_4, \alpha)$ for a 2-torsion Brauer class $\alpha = \exp(2\pi i B) \in \mathrm{Br}(X_4)[2]$ (with $B$-field $B \in \frac{1}{2}H^2(X_4, \mathbb{Z})$), and replace $\mathcal{O}_{X_4}$ with a **1-twisted semi-homogeneous vector bundle** $E_B \in D^b(X_4, \alpha)$ (Ruoxi Li `arXiv:2511.19282`, `arXiv:2605.30530`):
  1. **Parity Escape:** A twisted object $\mathcal{E} \in D^b(X_4, \alpha)$ has no untwisted Chern classes in $CH^*(X_4)$; only its $B$-twisted Mukai vector $v^B(\mathcal{E}) = e^{-B}\mathrm{ch}(\mathcal{E})$ is defined, and its untwisted Azumaya algebra $\mathcal{E}nd(\mathcal{E}) \in D^b(X_4)$ has $c_2(\mathcal{E}nd(\mathcal{E})) = 2r c_2 - (r-1)c_1^2$. Whenever $r$ is even (or $2 \mid (r-1)$ and $2 \mid c_1^2$), $c_2(\mathcal{E}nd(\mathcal{E})) \cdot \theta$ is **automatically an even multiple of $\gamma_3$**, completely bypassing the Engel–de Gaay Fortman–Schreieder parity obstruction even for $m=1$! Moreover, under Markman's $A_4 \to A_8$ Orlov machine, $\mathcal{E} \boxtimes \mathcal{E}^\vee$ lives in $D^b(X_4 \times X_4, p_1^*\alpha \cdot p_2^*\alpha^{-1})$, whose twisted Fourier–Mukai transform (Olsson `2501.05599`, Li–Lu–Tang `2510.22612`) is still controlled by a twisted Mukai vector whose discriminant / $\mathcal{E}nd$ cycles are untwisted algebraic classes!
  2. **$\Delta_\theta(\Lambda^2 V)$ Cancellation:** Unlike $\mathcal{O}_{X_4}$, a 1-twisted semi-homogeneous bundle $E_B$ has **nonzero** Atiyah class $\mathrm{At}(E_B) = \mu \cdot \mathrm{id}_{E_B} \in H^1(X_4, \Omega^1_{X_4}) \otimes \mathrm{End}(E_B)$ (where $\mu = c_1(E_B)/r \in \frac{1}{2}H^2(X_4, \mathbb{Z})$). Therefore its coupled Poisson+gerbe obstruction is
     $$\kappa_{E_B}(\beta, 0, \alpha_\beta) = \Big(\alpha_\beta - \tfrac{1}{2}\beta \lrcorner (\mu \wedge \mu)\Big) \cdot \mathrm{id}_{E_B},$$
     so choosing $\mu$ to satisfy $\frac{1}{2}\beta \lrcorner (\mu \wedge \mu) = \alpha_\beta$ (or building a secant cone of two twisted semi-homogeneous bundles) can cancel $\Delta_\theta(\Lambda^2 V)$!
  3. **Minimal Trivializing Isogeny Translation:** By Ruoxi Li (`arXiv:2605.30530`), pulling back along a minimal trivializing isogeny $f : Y_4 \to X_4$ killing $\alpha$ converts $\mathcal{E} \in D^b(X_4, \alpha)$ into an **untwisted** object $f^*\mathcal{E} \in D^b(Y_4)$ on a **non-principally polarized** abelian fourfold $(Y_4, f^*\theta)$!
- **Next-Round Test / Script for Slot 2 (`work/r9_twisted_secant_test.py`):**
  1. Symbolically compute $\kappa_{E_B}(\beta, 0, \alpha_\beta)$ for $B \in \frac{1}{2}H^2(X_4, \mathbb{Z})$ and check exact cancellation on $\Delta_\theta(\Lambda^2 V)$.
  2. Enumerate all rank-$r$ twisted Mukai vectors $v^B = e^{-B}\mathrm{ch}(\mathcal{E}) = A\cos\theta + B'\sin\theta$ with $2B \in H^2(X_4, \mathbb{Z})$ (e.g. $B = \frac{1}{2}\theta$, or $B = \frac{1}{2}\gamma$ for a non-Hodge 2-torsion class) and verify twisted Riemann–Roch integrality + parity of $c_2(\mathcal{E}nd(\mathcal{E})) \cdot \theta$.

---

### Crossover 2: Very General Prym Construction for Even $m \ge 2$ ($v = 2\cos\theta$, $\cos\theta + \sin\theta$) & Non-Principal Polarizations $(1,1,1,2)$ / $(1,1,2,2)$
*Eliminates the Schottky obstruction $\xi_{\mathrm{Sch}}$ at the source by working on the dominant Prym locus $\mathcal{P}_5 \twoheadrightarrow \mathcal{A}_4$!*

- **Grounded In:** Engel–de Gaay Fortman–Schreieder (`arXiv:2507.15704`, `arXiv:2512.04902`), Patel–Zhang (`arXiv:2506.13729`).
- **Mathematical Insight:**
  - `r8`'s explicit object $\mathcal{E}$ lived on the codimension-1 Jacobian locus $\mathcal{J}_4 \subset \mathcal{A}_4$, which forced the non-vanishing Schottky normal obstruction $\kappa_{\mathcal{E}}(\xi_{\mathrm{Sch}}) \neq 0$.
  - However, in dimension $g = 4$, the Prym map $\mathcal{P}_5 \to \mathcal{A}_4$ is **dominant** (every very general PPAV $X_4 \in \mathcal{A}_4$ is a Prym variety $\mathrm{Prym}(\tilde{C}/C)$ of a genus-5 étale double cover!), and as explicitly highlighted in `arXiv:2507.15704`, the Abel–Prym curve $C_{\mathrm{Prym}} \subset X_4$ has cohomology class **$2\gamma_3$** — matching the exact minimal surviving even parity!
  - Furthermore, Markman's $A_4 \to A_8$ Weil-type construction does **not** require a principal polarization ($D=1$): any polarization $\lambda$ of type $(1,1,1,2)$ ($D=2$) or $(1,1,2,2)$ ($D=4$) works, and on $(Y_4, \lambda)$ with $2 \mid D$ the pullbacks from PPAVs automatically have even curve classes and alter the $\binom{j}{3}$ line-bundle integrality test (which killed $v = \cos\theta + \sin\theta$ at $D=1$ because $\frac{2}{3} \notin \mathbb{Z}$!).
- **Next-Round Test / Script for Slot 2 (`work/r9_prym_even_m_test.py`):**
  1. On a very general PPAV $X_4 = \mathrm{Prym}(\tilde{C}/C)$ ($[\mathrm{Abel\text{-}Prym}] = 2\gamma_3$, Prym surface $[W_2^{\mathrm{Prym}}] = 2\gamma_2$ or $4\gamma_2$), solve for the exact Mukai vectors of cones $\mathrm{Cone}(\mathcal{O}_{X_4}^{\oplus r} \to i_* G)[-1]$ supported on $W_2^{\mathrm{Prym}}$ targeting $v = 2\cos\theta$ ($m=4$) and $v = \cos\theta + \sin\theta$ ($m=2$). Because $\mathcal{P}_5 \twoheadrightarrow \mathcal{A}_4$ is dominant, any such object has **$\kappa(\xi_{\mathrm{Sch}}) = 0$ automatically**!
  2. Run the $\binom{j}{3}$ line-bundle integrality test and Hirzebruch–Riemann–Roch for $v = A\cos\lambda + B\sin\lambda$ across non-principal polarization types $(1,1,1,d)$ ($d=2,3,4$) and $(1,1,2,2)$ to find the smallest $(D, m)$ with integral Chern classes and even $c_2 \cdot \lambda$.

---

### Crossover 3: Reduced Oh–Thomas / DT4 Virtual Cycles via Hodge-Theoretic Cosections (Overcoming $\mathrm{vdim}_{\mathbb{C}} = 1 - 4Dm \le -7$)
*Replaces Buchweitz–Flenner semiregularity with the Bae–Kool–Park Variational Hodge Theorem via Kiem–Park isotropic cosection localization!*

- **Grounded In:** Oh–Thomas (`arXiv:2009.05542`, `arXiv:2305.16441`), Kiem–Park (`arXiv:2012.13167`), Bae–Kool–Park (`arXiv:2208.09474` [Geom. Topol. 2026], `arXiv:2402.06526`), Hotchkiss–Perry (`arXiv:2405.03315`).
- **Mathematical Insight:**
  - In `r8` Section 4.2, the negative naive DT4 virtual dimension $\mathrm{vdim}_{\mathbb{C}}(\mathcal{M}_{X_4}(v)) = 1 - 4Dm \le -3$ ($\le -7$ for $m=2$) was flagged as severe overdetermination.
  - **Crucial correction from DT4 theory:** On a Calabi–Yau 4-fold with $h^{2,0} > 0$ (here $X_4$ has $h^{2,0} = 6$, $h^{1,0} = 4$), the **naive** Oh–Thomas virtual cycle vanishes identically, and the naive $\mathrm{vdim}_{\mathbb{C}}$ is misleading! By **Kiem–Park (`arXiv:2012.13167`)** and **Bae–Kool–Park (`arXiv:2208.09474`)**, whenever the orthogonal obstruction sheaf $\mathrm{Ext}^2(\mathcal{E}', \mathcal{E}')$ admits an **isotropic cosection** of rank $r_{\mathrm{iso}}$ (coming from the semiregularity map $\sigma_{\mathcal{E}'} : \mathrm{Ext}^2 \to HT^2(X_4)^\vee$ or the $H^{0,2}(X_4)$-cosection), one obtains a **reduced Oh–Thomas virtual cycle** of **higher** virtual dimension:
    $$\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}} = \mathrm{vdim}_{\mathbb{C}} + r_{\mathrm{iso}}$$
    (and removing a non-degenerate trivial summand of rank $2k$ — such as the $12$-dimensional orbit summand $W^2$ from `r8` Section 4.2 — raises $\mathrm{vdim}_{\mathbb{C}}$ by $+k = +6$!).
  - **Why this matters for Hodge:** Bae–Kool–Park (`arXiv:2208.09474`) prove that if the **reduced** Oh–Thomas virtual cycle on a family of CY4s over a Hodge locus is **nonzero**, then the **variational Hodge conjecture** holds along that Hodge locus — *even when naive semiregularity fails and naive $\mathrm{vdim}_{\mathbb{C}} < 0$*!
- **Next-Round Test / Script for Slot 2 (`work/r9_dt4_cosection_signature.py`):**
  1. Using the exact two-spinor algebra $R^* = \Lambda^*(L_+) \times_{\mathbb{C}} \Lambda^*(L_-)$ from `r8` Section 4.2, compute the **exact quadratic form $B$** (Serre duality) on $W^2 \cong \mathbb{C}^{12}$ and verify its maximal isotropic subspace dimension ($= 6$, since $W^2 = \Lambda^2 L_+ \oplus \Lambda^2 L_-$ is split orthogonal!).
  2. Check whether the Hodge-theoretic semiregularity map $\sigma : \mathrm{Ext}^2(\mathcal{E}', \mathcal{E}') \to (HT^2(X_4)/\mathfrak{m}_4)^\vee$ ($\dim = 12$) restricts to an **isotropic** cosection on $\Lambda^2 L_+$ (or $H^{0,2}(X_4)$), and compute the exact **reduced** Oh–Thomas virtual dimension $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}}$ for $m = 2$ ($D=1$) after quotienting by the free $(X_4 \times \hat{X}_4)$-orbit ($\dim = 8$).

---

### Crossover 4: Real-Multiplication Secant Sheaves (Markman `2509.23079`) & Atomic/Modular Sheaf Comparison (`2202.01184`, `2411.18528`)
*Enlarges the secant Mukai-vector space beyond $\mathrm{span}(\cos\theta, \sin\theta)$ so that pure-spinor sums with real slopes can be realized by semi-homogeneous bundles!*

- **Grounded In:** Markman (`arXiv:2502.03415`, `arXiv:2509.23079`, `arXiv:2509.23403`, `arXiv:1805.11574`), Beckmann (`arXiv:2202.01184`), O'Grady (`arXiv:1912.02659`), Bottini (`arXiv:2411.18528`), Bottini–Macrì–Stellari (`arXiv:2603.23033`).
- **Mathematical Insight:**
  - On a very general PPAV $X_4$ ($\mathrm{NS}(X_4) = \mathbb{Z}\theta$), $\cos\theta = \frac{1}{2}(e^{i\theta} + e^{-i\theta})$ is a secant vector of two *complex-conjugate* pure spinors $e^{\pm i\theta}$, neither of which is algebraic.
  - In **`arXiv:2509.23079`**, Markman shifts to abelian $n$-folds with **real multiplication** $\mathcal{O}_F \hookrightarrow \mathrm{End}(X_4)$ (for a totally real field $F$, e.g. $F = \mathbb{Q}(\sqrt{d})$ giving a 6-dimensional Hilbert modular locus in $\mathcal{A}_4$). Now $\mathrm{NS}(X_4)_{\mathbb{Q}}$ has rank $\ge 2$, spanned by $\theta_1, \theta_2$, opening up **real-slope secant vectors** such as $v = \frac{1}{2}(e^{\theta_1} + e^{\theta_2})$ or $\cos(\theta_1)\cos(\theta_2)$ that CAN be realized by direct sums or extensions of **actual semi-homogeneous vector bundles** (whose deformation theory is completely controlled and whose $\mathrm{Ext}^*$ algebra is formal, mirroring Beckmann's **atomic objects** `arXiv:2202.01184`!).
  - **Structural Bridge to `r8` Section 4.2:** Notice that the two-spinor fiber-product algebra $R^* = \Lambda^*(L_+) \times_{\mathbb{C}} \Lambda^*(L_-)$ discovered in `r8` is the exact abelian-fourfold analogue of Beckmann's atomic-object $\mathrm{Ext}^*$-algebra on hyper-Kähler fourfolds (`arXiv:2202.01184`, `arXiv:2603.23033`). In Bottini (`arXiv:2411.18528`), atomic/modular bundles of rank $\ge 2$ deform over the full Hodge locus precisely because their Mukai vector is **projectively hyperholomorphic** (invariant under a 1-codimensional or LLV-parabolic subalgebra), NOT because semiregularity is injective!
- **Next-Round Test / Script for Slot 2 (`work/r9_rm_secant_bundles.py`):**
  1. On an abelian fourfold $X_4$ with real multiplication by $\mathbb{Q}(\sqrt{d})$ ($\mathrm{NS} = \langle \theta_1, \theta_2 \rangle$), compute the kernel $\mathfrak{m}_{\mathrm{RM}} = \ker(o_v) \subset HT^2(X_4)$ for Markman's RM-secant Mukai vectors (`2509.23079`).
  2. Test whether a rank-2 or rank-4 extension $\mathrm{Cone}(E_1 \to E_2)$ of **semi-homogeneous vector bundles** $E_1, E_2$ realizes an RM-secant vector with $\kappa|_{\mathfrak{m}_{\mathrm{RM}}} = 0$.

---

### Crossover 5 (Heuristic / Special-Locus Testbed): Order-3 Automorphism Locus $\mathcal{A}_4(\zeta_3)$ & Independent Audit of `hexagon:2612.00468v1`
*Tests whether the parity obstruction vanishes on the 4-dimensional Weil-type locus $\mathcal{A}_4(\zeta_3) \subset \mathcal{A}_4$!*

- **Grounded In:** Beckmann–de Gaay Fortman (`arXiv:2202.05230`, `VERIFIED ARXIV / PEER-REVIEWED`) + Floris Alderliefste (`hexagon:2612.00468v1`, `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`).
- **Mathematical Insight:**
  - The Engel–de Gaay Fortman–Schreieder Parity No-Go (`arXiv:2507.15704`) applies to **very general** PPAVs in $\mathcal{A}_4$. It does **not** forbid $v = \cos\theta$ ($m=1$) on special loci where the minimal curve class $\gamma_3 = \theta^3/6$ IS algebraic.
  - `hexagon:2612.00468v1` claims that on every PPAV $(X_4, \theta)$ with an order-3 automorphism $\rho^2+\rho+1=0$ (a 4-dimensional ball-quotient locus $\mathcal{A}_4(\zeta_3) \subset \mathcal{A}_4$ which is *already* of Weil type with $K = \mathbb{Q}(\sqrt{-3})$ and intersects $\mathcal{J}_4$ in dimension $\le 2$!), the minimal class $\gamma_3 = \theta^3/6$ is algebraic (and hence IHC for 1-cycles holds by Beckmann–de Gaay Fortman `2202.05230`).
  - **Strict Epistemic Caution:** Because `hexagon:2612.00468v1` is an unrefereed Hexagon preprint (where AI-assisted proofs are hosted without peer review), Slot 2 **must not cite it as a proved theorem**, but rather use it as a **targeted heuristic**: check whether a general $(X_4, \theta, \rho) \in \mathcal{A}_4(\zeta_3) \setminus \mathcal{J}_4$ actually carries an algebraic curve of class $\gamma_3$ and an object $\mathcal{E}' \in D^b(X_4)$ with $v(\mathcal{E}') = \cos\theta$!
- **Next-Round Test / Script for Slot 2:**
  Independently verify (via intermediate Jacobians of $\mathbb{Z}/3$-cubic threefolds / $\mathcal{A}_4(\zeta_3)$ period geometry) whether $\gamma_3 = \theta^3/6$ is algebraic on $\mathcal{A}_4(\zeta_3)$, and check whether the Schottky normal direction $\xi_{\mathrm{Sch}}$ is tangent to $\mathcal{A}_4(\zeta_3)$ at $\mathcal{J}_4 \cap \mathcal{A}_4(\zeta_3)$.

---

## 3. Recommended Priority Order for Slot 2 (Round 9)

1. **Immediate Priority 1 (Crossover 1 — Twisted Secant Sheaves in $D^b(X_4, \alpha)$):** Run `r9_twisted_secant_test.py` first. It is the **only** mechanism that attacks *both* the Engel–de Gaay Fortman–Schreieder parity wall AND the 5/6 $\Delta_\theta(\Lambda^2 V)$ gerbe obstruction simultaneously, backed by Ruoxi Li (`2511.19282`, `2605.30530`) and Olsson (`2501.05599`).
2. **Immediate Priority 2 (Crossover 2 — Dominant Prym Locus $\mathcal{P}_5 \twoheadrightarrow \mathcal{A}_4$ for Even $m=2,4$ + Non-Principal Polarizations):** Run `r9_prym_even_m_test.py` to kill the Schottky obstruction $\xi_{\mathrm{Sch}}$ automatically and test non-principal polarizations $(1,1,1,2)$ and $(1,1,2,2)$.
3. **Immediate Priority 3 (Crossover 3 — Reduced Oh–Thomas Virtual Dimension):** Run `r9_dt4_cosection_signature.py` to test whether Kiem–Park / Bae–Kool–Park cosection localization lifts $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}}$ to $\ge 0$ for $m=2$.
4. **Secondary Track (Crossovers 4 & 5):** Explore Markman's RM-secant locus (`2509.23079`) and independently audit the $\mathcal{A}_4(\zeta_3)$ heuristic (`hexagon:2612.00468v1`).
