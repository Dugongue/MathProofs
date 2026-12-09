# Worker 1 Report: Weil Sixfold, Monodromy & Prym/Ball-Quotient Literature Crossover

**Target:** Unblocking non-split Weil sixfolds (specifically $\mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), d = -2)$ and higher Weil $2n$-folds) after the Round 4 unconditional dominance proof of $G_{32}$ ($r = 13$) and the **1D-Fiber Relative-Square No-Go**.

**Epistemic Hygiene Legend:**
- `VERIFIED ARXIV / PEER-REVIEWED`: Verified via `search_web` on `arxiv.org` / journal record.
- `HUMAN PREPRINT`: Verified human-authored arXiv preprint (2025–2026, not yet peer-reviewed).
- `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`: Hexagon (`hexagonmath.org`) or unverified AI-assisted preprint — **never** cited as proof; used solely as a hypothesis/stress-test source.

---

## 1. Verified Literature Table (New / Complementary to `agent1_literature_audit.md`)

| Paper / Identifier | Authors & Year | Status | Core Result / Mechanism | Relevance to Non-Split Weil Sixfolds |
| :--- | :--- | :--- | :--- | :--- |
| [`arXiv:2607.18341`](https://arxiv.org/abs/2607.18341) | Bert van Geemen, Antonio Rapagnetta (July 2026) | `HUMAN PREPRINT` | New proof of HC for general Weil fourfolds ($d=1$) via a map to a $K3^{[3]}$-type hyperkähler sixfold $X$, pulling back $c_2(T_X) \in H^{2,2}(X)$ to the Weil class. | **High.** Extends Floccari–Fu's OG6 route (`2504.13607`) to smooth $K3^{[3]}$ double covers; suggests Chern-class pullback ($c_3$ or twisted $\mathrm{ch}_3$) as a 3-cycle mechanism for Weil sixfolds. |
| [`arXiv:2509.23403`](https://arxiv.org/abs/2509.23403) | Eyal Markman (Sept 2025 / Feb 2026, ICM 2026) | `VERIFIED ARXIV / PEER-REVIEWED` (ICM Proceedings) | Expository + structural synthesis of secant sheaves & Orlov equivalences for split Weil $2n$-folds ($d = -1$, all $K$ for $2n = 6$). | **High.** Pinpoints the exact algebraic obstruction to non-split $d = -2$: lack of a rational isotropic splitting of the spinor/Mukai lattice, motivating Brauer-twisted secant sheaves. |
| [`arXiv:2603.20268`](https://arxiv.org/abs/2603.20268) | Amir Mostaed (March 2026) | `HUMAN PREPRINT` | Studies super-atypical intersection $V \cap \mathcal{W}_K$ of McMullen's Kobayashi-geodesic curve with the Weil locus in Hilbert modular sixfolds; proves finiteness & degree-12 CM structure via André–Oort & Ax–Schanuel. | **Medium.** Confirms isolated 1D special curves yield only CM points with stubborn Weil classes; validates focusing on dominant families ($G_{32}, G_{33}$). |
| [`arXiv:2004.08081`](https://arxiv.org/abs/2004.08081) | Atsuhira Nagano, Hironori Shiga (2020) | `VERIFIED ARXIV / PEER-REVIEWED` | Constructs Hermitian modular forms and inverse period maps for K3 families via the rank-5 Shephard–Todd group **$G_{33}$** ($G_{33}/\{\pm 1\} \cong \mathrm{PSp}_4(\mathbb{F}_3)$, Burkhardt group). | **Very High.** Direct geometric & lattice-theoretic bridge to our **$G_{33}$ ($d = 5$)** 2D-fiber direct 3-fold candidate. |
| [`arXiv:math/0311404`](https://arxiv.org/abs/math/0311404) | Wim Couwenberg, Gert Heckman, Eduard Looijenga (2004; *Publ. Math. IHÉS* 101, 2005) | `VERIFIED ARXIV / PEER-REVIEWED` | Dunkl connections & complex-hyperbolic ball-quotient structures on reflection arrangement complements of $G_{32}, G_{33}, G_{34}$. | **High.** Supplies exact root systems, parabolic flat strata, and ball-quotient/monodromy data for $G_{33}$ and $G_{34}$ boundary degenerations. |
| [`arXiv:1705.09006`](https://arxiv.org/abs/1705.09006) | Nils Bruin, Brett Nasserden (2017) | `VERIFIED ARXIV / PEER-REVIEWED` | Arithmetic & rationality of the Burkhardt quartic threefold ($\mathrm{PSp}_4(\mathbb{F}_3)$-invariant, birational to $\mathcal{A}_2(3)$). | **Medium.** Geometric interpretation of $G_{33}/\{\pm 1\}$-quotients and level-3 abelian surface strata at the boundary of $G_{33}$ families. |
| [`arXiv:2507.13299`](https://arxiv.org/abs/2507.13299) & [`arXiv:2603.01251`](https://arxiv.org/abs/2603.01251) | François Greer, Salim Tayou (2025–2026) | `HUMAN PREPRINT` | Proves the cohomological Kudla conjecture for compactified unitary Shimura varieties (signature $(n+1, 1)$): modularity of Kudla–Millson special cycle generating series up to middle degree. | **Medium-High.** Boundary-extension machinery for special cycles on toroidal compactifications of unitary Shimura varieties. |
| [`arXiv:2301.08733`](https://arxiv.org/abs/2301.08733) | Luis E. García (2023) | `VERIFIED ARXIV / PEER-REVIEWED` | Analyzes Kudla–Millson forms under 1-variable degenerations of Hodge structure (nilpotent orbits & Clemens–Schmid). | **High.** Directly applicable to testing non-vanishing of candidate 3-cycles at the 4-node unipotent boundary $\Delta_{\mathrm{node}}$ of $G_{32}$ / $G_{33}$. |
| [`arXiv:2612.00332`](https://arxiv.org/abs/2612.00332) | Ari Shnidman, Naomi Sweeting (Dec 2026) | `HUMAN PREPRINT` | Proves non-vanishing of modified diagonal cycles $\Delta_C$ in Griffiths groups $\mathrm{Gr}_1(C^3)$ and $\mathrm{Gr}_1(E_u^3)$ via tropical Ceresa classes. | **Medium.** Relevant to normal-function / Griffiths-group invariants of 1-parameter curve families (bypassing homological triviality of $\Delta_C$). |
| [`arXiv:math/0211304`](https://arxiv.org/abs/math/0211304) | Kenji Koike (2002) | `VERIFIED ARXIV / PEER-REVIEWED` | Proves dominance of a Prym map for Weil sixfolds over $\mathbb{Q}(i)$ ($d = 1$), deducing algebraicity of Weil classes via Schoen's method. | **High.** Benchmark template for how a dominant Prym map + Schoen's cycle construction produces a non-trivial 3-cycle on a Weil sixfold. |
| [`arXiv:math/0103111`](https://arxiv.org/abs/math/0103111) | Bert van Geemen, Alessandro Verra (2001) | `VERIFIED ARXIV / PEER-REVIEWED` | 6D family of quaternionic Prym 8-folds; proves HC for general member via Schoen's method. | **Medium.** Shows how non-abelian/quaternionic symmetry twists inside Prym varieties produce algebraic middle-degree cycles. |
| [`arXiv:2010.08857`](https://arxiv.org/abs/2010.08857) | J. S. Milne (2020) | `VERIFIED ARXIV / PEER-REVIEWED` | Expressibility of Hodge classes on CM abelian varieties in terms of Lefschetz (divisor) classes and split Weil classes. | **Diagnostic.** Clarifies why Lefschetz pushforwards alone cannot reach non-split Weil classes without non-trivial correspondence entanglement. |
| [`arXiv:2005.03524`](https://arxiv.org/abs/2005.03524) | Gregorio Baldi, Emmanuel Ullmo (2020; *Annals of Math.*, 2023) | `VERIFIED ARXIV / PEER-REVIEWED` | Special subvarieties of non-arithmetic ball quotients via Mumford–Tate domains and unlikely intersections. | **Context.** Governs Zariski-closure & equidistribution of special loci inside ball-quotient/reflection families. |
| `hexagon:2610.00246` | Benjamin Severn (Oct 2026, Hexagon) | `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)` | Claims algebraicity of Weil classes on $\mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), -2)$ using $G_{32}$ ($r = 13$) + a "Lefschetz-class correspondence (via Milne's theorem) from 51 cyclic intermediate quotients" + certified rank-9 period map. | **Stress-test target only.** Same $G_{32}$ family Slot 1 just proved unconditionally dominant! Must be audited for a likely fatal Lefschetz-ring obstruction (see Crossover 2 below). |

---

## 2. Concrete Crossover Proposals

### Crossover 1 (Highest Priority): $G_{33}$ ($d = 5$, Burkhardt Group) Direct 3-Fold via $\ge 2$D Fibers & Odd-Count Order-2 Reflections

**Target Bottleneck:** The **1D-Fiber Relative-Square No-Go** proved in `r4_a1_g32_unconditional_dominance.md` (for $G_{32}$, $d=4$, increasing to $r=14$ forces all reflections to be order-3 and forces split $d=-1$).

**Mathematical Mechanism (combining Nagano–Shiga `2004.08081` + Couwenberg–Heckman–Looijenga `math/0311404` + Slot 1's Round 4 boundary clutching):**
1. **Why $G_{33}$ ($d = 5$) breaks the $G_{32}$ rank-4 parity trap:**
   - $G_{33} \subset \mathrm{U}(5, \mathbb{Q}(\sqrt{-3}))$ has order $|G_{33}| = 51{,}840 = 2^7 \cdot 3^4 \cdot 5$ (with $G_{33}/\{\pm 1\} \cong \mathrm{PSp}_4(\mathbb{F}_3)$, the Burkhardt group).
   - Crucially, **all 45 reflections in $G_{33}$ have order 2** (eigenvalues $(-1, 1, 1, 1, 1)$, parabolic weight $1/2$, $\mathrm{rk}(g - I_5) = 1$).
   - Each order-2 reflection contributes a local Hermitian determinant factor of $2 \notin N(\mathbb{Q}(\sqrt{-3})^\times)$ (since $2$ is inert in $\mathbb{Q}(\sqrt{-3})$)!
2. **Exact Riemann–Hurwitz & Fiber-Dimension Budget:**
   - For an irreducible rank-$5$ local system on $\mathbb{P}^1 \setminus D$ ($|D| = r$), parabolic cohomology satisfies:
     $$\dim_K H^1_{\mathrm{par}}(\mathbb{P}^1 \setminus D, \mathbb{V}_\rho) = \sum_{j=1}^r \mathrm{rk}(g_j - I_5) - 2d = \sum_{j=1}^r \mathrm{rk}(g_j - I_5) - 10.$$
   - For a Weil sixfold ($\dim_K H^1_{\mathrm{par}} = 6$, signature $(3, 3)$), we need $\sum_{j=1}^r \mathrm{rk}(g_j - I_5) = 16$:
     - **Option 1A ($r = 14$, 2D fibers: $\dim \mathcal{M}_{0, 14} - 9 = 11 - 9 = 2$):** Take **$13$ order-2 reflections** ($\mathrm{rk} = 1$) plus **$1$ element $g_1 \in G_{33}$ with $\mathrm{rk}(g_1 - I_5) = 3$** (e.g., an order-3 element with eigenvalues $(\omega, \omega, \omega^2, 1, 1)$ or $(\omega, \omega, \omega, 1, 1)$, or an order-6 element). Because $13$ is **odd**, the reflections contribute $2^{13} \equiv 2 \pmod{N(K^\times)}$ — **automatically non-split** whenever $g_1$'s local determinant is a norm (e.g., $3 \in N(\mathbb{Q}(\sqrt{-3})^\times)$)!
     - **Option 1B ($r = 15$, 3D fibers: $\dim \mathcal{M}_{0, 15} - 9 = 12 - 9 = 3$):** Take **$14$ order-2 reflections** plus **$1$ element $g_1 \in G_{33}$ with $\mathrm{rk}(g_1 - I_5) = 2$** whose local determinant is non-norm (e.g., an order-6 element with eigenvalues $(-1, \omega, 1, 1, 1)$ contributing $2 \cdot 3 \equiv 2 \pmod{N(K^\times)}$).
3. **Why this directly bypasses the 1D-Fiber No-Go:**
   - A dominant map $\mathcal{P}: \mathcal{M}_{0, 14} \to \mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), -2)$ has **2-dimensional fibers** $B_t = \mathcal{P}^{-1}(t)$.
   - Over $B_t$, the universal minimal quotient curve $C_{H, s} = C_s / H$ (taking $H \subset G_{33}$ to be a maximal subgroup with $m_H = \dim V^H = 1$, e.g. a parabolic $W(D_4)$ or $2^4 : S_5$ of index $27$ or $40$, giving a **much smaller genus** than $G_{32}$'s $g = 487$!) sweeps out a **direct 3-fold** $\pi: \mathcal{T}_t \to B_t$ with an Abel–Jacobi morphism $\phi: \mathcal{T}_t \to A_t$.
   - The pushforward $\phi_*[\mathcal{T}_t] \in \mathrm{Hdg}^3(A_t, \mathbb{Q})$ does **not** factor through any Pontryagin product, so the Fourier–Mukai coniveau-4 obstruction of the 1D-Fiber No-Go **vanishes completely**.
4. **Bonus: Easier Boundary Clutching:** Because order-2 reflections satisfy $R_w^{-1} = R_w$, coalescing pairs $(R_{w_k}, R_{w_k})$ to nodes gives exact rank-1 unipotent transvections $T_k = \sigma^2$ automatically, allowing Slot 1's exact **Mehta–Seshadri + boundary clutching** dominance proof to port directly to $G_{33}$.

**Exact Next-Round Script for Slot 1 (`r5_g33_2d_fiber_scout.py`):**
1. Construct $G_{33} \subset \mathrm{U}(5, \mathbb{Q}(\sqrt{-3}))$ explicitly from its 45 roots (e.g., the $D_5$/Burkhardt root system over $\mathbb{Z}[\omega]$; verify $|G_{33}| = 51{,}840$ via Schreier–Sims).
2. Enumerate conjugacy classes of $g_1 \in G_{33}$ with $\mathrm{rk}(g_1 - I_5) \in \{2, 3\}$ and compute exact parabolic cohomology signature $(p, q)$ and `DomainMatrix` determinant $\det(H_{\mathrm{par}}) \pmod{N(\mathbb{Q}(\sqrt{-3})^\times)}$ for $r = 14$ (13 reflections + $g_1$) and $r = 15$ (14 reflections + $g_1$).
3. Identify the minimal-index subgroup $H \subset G_{33}$ with $\dim V^H = 1$ ($m_H = 1$) and compute the exact genus $g(C_s/H)$ via Riemann–Hurwitz.
4. Test local dominance ($\mathrm{rank}(d\mathcal{P}) = 9/9$) via boundary clutching of self-inverse pairs $(R_{w_k}, R_{w_k})$ onto a rank-2/rank-3 parabolic flat.

---

### Crossover 2: Stress-Testing `hexagon:2610.00246` ("51 Cyclic Quotients") & Schoen–Koike Generalized Prym 3-Cycles on a Single Fiber

**Target Bottleneck:** Can *any* algebraic 3-cycle on $A_t$ be extracted from the **already-proved** $G_{32}$ ($r = 13$) family without moving to $G_{33}$?

**Mathematical Diagnostic & Mechanism (combining Milne `2010.08857` + Koike `math/0211304` + Schoen generalized Prym `2506.13729` + Severn `hexagon:2610.00246` [UNVERIFIED]):**
1. **Epistemic Audit of `hexagon:2610.00246` (Severn):**
   - Severn's Hexagon preprint claims to prove algebraicity of $W_K(A_t)$ on the *exact same* $G_{32}$ ($r=13$) family using a *"Lefschetz-class correspondence (via Milne's theorem) from 51 cyclic intermediate quotients (governed by an integral identity among torus characters)."*
   - **Critical Obstruction Check:** For a $G_{32}$-cover $C_s$, the Jacobian decomposes up to isogeny as $J(C_s) \sim A_t^4 \times B_s$. If $\mathrm{Hom}(B_s, A_t) = 0$ (which holds for very general $s$ unless another irreducible $G_{32}$-representation $V'$ happens to have an isogenous factor — wait: $V$ has dimension 4 and is the *unique* faithful 4D representation up to complex conjugation $\bar{V}$ and scalar twists!), then $\mathrm{NS}(J(C_s)) = \mathrm{NS}(A_t^4) \oplus \mathrm{NS}(B_s)$. Consequently, pushing forward *any* **Lefschetz class** (polynomial in divisor classes) from $J(C_s)$ or any intermediate quotient $J(C_s/H_i)$ along a homomorphism $J(C_s/H_i) \to A_t$ **must land in $\mathrm{Lef}^*(A_t) = \mathbb{Q}\omega^3$** and **cannot** detect $W_K(A_t)$!
   - **The ONLY way a cyclic-quotient / Brauer-relation identity could bypass this** is if either (a) $B_s$ contains a factor whose Mumford–Tate group is entangled with $A_t$ via an *exceptional* (non-Lefschetz) correspondence, or (b) the 3-cycle is pushed forward from a **non-Lefschetz** 3-cycle on a *single* cyclic quotient $C_s/H_i$ (as in Schoen / Koike `math/0211304` and `2506.13729`, where $A_t$ is realized as a **Prym variety of an étale/ramified cyclic cover** $C' \to C_0$ of degree 3, and the 3-cycle is constructed from a **Brill–Noether / Abel–Prym locus** $W_d^r$ or **Schoen's fiber-product cycle** on $C'$, NOT from divisor intersections on $J(C')$!).
2. **Concrete Schoen / Koike Prym-Tower Test inside $G_{32}$:**
   - Because $Z(G_{32}) \cong \mu_3$ (order 3!), for any subgroup $H \subset G_{32}$ with $H \cap Z(G_{32}) = \{1\}$ and $m_H = \dim V^H = 1$ (e.g., $H = G_{25}$), the map
     $$C_s / H \longrightarrow C_s / (H \cdot Z(G_{32}))$$
     is a **cyclic degree-3 cover** (a **triple Prym**!) whose Prym variety contains $A_t$ as a direct factor!
   - Instead of pushing forward $\widetilde{\mathcal{S}}_t \times_{\widetilde{F}_t} \widetilde{\mathcal{S}}_t$ (which failed by the 1D-Fiber No-Go), test **Schoen's / Koike's (`math/0211304`) generalized Prym 3-cycle** on the **single** cyclic degree-3 cover $C_s/H \to C_s/(H \cdot \mu_3)$, specifically the **3-dimensional Abel–Prym / Brill–Noether determinantal locus** $W_d^r(C_s/H) \subset J(C_s/H)$ projected to $A_t$ (for $r \ge 1$, the class $[W_d^r]$ in $H^*(J(C_s/H))$ is a polynomial in $\theta$ on $J(C_s/H)$, wait — by Poincaré's formula $[W_d^r]$ IS a multiple of $\theta^{g-d+r}$ on $J$, so its pushforward to $A_t$ is STILL in $\mathrm{Lef}^*(A_t)$ UNLESS $C_s/H$ has a **special $g_d^r$ not of expected class**, i.e., a **Prym–Brill–Noether special locus** $V^r \subset \mathrm{Prym}$ whose class is NOT a multiple of $\theta_{\mathrm{Prym}}^k$, as in Mumford–Beauville–Welters–Schoen!).

**Exact Next-Round Test for Slot 1 (`r5_g32_prym_lefschetz_audit.py`):**
1. Compute the complete character table / irreducible decomposition of $\mathrm{Ind}_{H}^{G_{32}}(1)$ for cyclic and maximal subgroups $H \subset G_{32}$ to check whether ANY other irreducible representation $V' \not\cong V, \bar{V}$ has $\dim H^1_{\mathrm{par}}(\mathbb{V}_{V'}) \ge 6$ with $\mathrm{SU}(3,3)$-entangled Hodge group (this definitively resolves whether Severn's `2610.00246` Lefschetz-correspondence claim is blocked by $\mathrm{NS}$-splitting).
2. Compute the genus of $C_0 = C_s/(G_{25} \cdot \mu_3)$ and the ramification divisor of the degree-3 cover $C_s/G_{25} \to C_0$ to check whether Schoen's triple-Prym cycle construction (`math/0211304`, `2506.13729`) applies.

---

### Crossover 3: Brauer-Twisted Secant Sheaves & Hyperkähler Chern-Class Pullback (Extending Markman `2509.23403` + van Geemen–Rapagnetta `2607.18341`)

**Target Bottleneck:** Markman's secant-sheaf proof (`2502.03415`, `2509.23079`, `2509.23403`) proves algebraicity of Weil classes for **all** split Weil sixfolds ($d = -1$), and van Geemen–Rapagnetta (`2607.18341`) + Floccari–Fu (`2504.13607`) prove it for Weil fourfolds ($d = 1$) via $c_2(T_X)$ on $K3^{[3]}$ / singular OG6. Why do both stop at split/trivial discriminant?

**Mathematical Mechanism:**
1. **Why Markman's secant sheaves require $d = -1$:** Markman embeds $A_t$ into a moduli/Orlov-equivalent space built from an abelian 3-fold $B$ via a Mukai/spinor lattice $\Lambda = H^1(B, \mathbb{Z}) \oplus H^1(B^\vee, \mathbb{Z})$ with **split** hyperbolic signature $(3,3)$ and discriminant $-1$. The third Chern character $\mathrm{ch}_3(\mathcal{F})$ of a secant sheaf $\mathcal{F} \in D^b(B)$ transforms under Orlov's derived equivalence into the Weil class $W_K(A_t)$.
2. **The Brauer-Twist Crossover for $d = -2$:**
   - Replace $(B, 0)$ by a **twisted abelian 3-fold** $(B, \alpha)$ with a **2-torsion Brauer class** $\alpha \in \mathrm{Br}(B)[2]$ (or equivalently, a **non-split** Hermitian lattice $\Lambda_\alpha$ of discriminant $-2$ obtained as an index-2 sublattice of the Mukai lattice, via a $B$-field $B \in H^2(B, \frac{1}{2}\mathbb{Z})$).
   - By Huybrechts–Stellari / Markman's twisted derived-category theory, a **twisted coherent sheaf** $\mathcal{F} \in D^b(B, \alpha)$ (whose $2$-fold tensor / Azumaya-bundle pushforward is an *ordinary* algebraic cycle with $\mathbb{Q}$-coefficients!) has a twisted Chern character $\mathrm{ch}^\alpha(\mathcal{F}) = e^B \mathrm{ch}(\mathcal{F})$ whose degree-3 component $\mathrm{ch}_3^\alpha(\mathcal{F})$ lands in the **spinor representation of the non-split orthogonal/unitary lattice of discriminant $-2$**!
   - Parallel to van Geemen–Rapagnetta (`2607.18341`): on a **twisted** hyperkähler sixfold / OG10-type moduli space $M_v(S, \alpha)$ of $\alpha$-twisted sheaves on a K3 or abelian surface, pulling back $c_3$ (or $\mathrm{ch}_3$) of the universal twisted sheaf along a correspondence from $A_t$ provides a **completely orthogonal, non-Prym** route to non-split $W_K(A_t)$!

**Exact Next-Round Test (Lattice-Theoretic Feasibility Check):**
- Check whether the $\mathbb{Q}(\sqrt{-3})$-Hermitian lattice of signature $(3,3)$ and discriminant $d = -2$ embeds as the transcendental/Hodge lattice of a **twisted** Mukai lattice $\widetilde{H}(B, \alpha)$ for an abelian 3-fold $B$ with $\alpha \in \mathrm{Br}(B)[2]$, and whether the spinor representation $\Delta^+$ of $\mathrm{Spin}(\widetilde{H}(B, \alpha))$ still contains the $G$-invariant Weil line $W_K(A_t)$.

---

### Crossover 4: Boundary Clemens–Schmid / Kudla–Millson Degeneration Test for Non-Vanishing 3-Cycles (García `2301.08733` + Greer–Tayou `2507.13299`)

**Target Bottleneck:** Once Slot 1 constructs a candidate **direct 3-fold** $\phi: \mathcal{T}_t \to A_t$ (e.g., from $G_{33}$'s 2D fibers in Crossover 1), how do you **prove** that $\phi_*[\mathcal{T}_t] \in \mathrm{Hdg}^3(A_t, \mathbb{Q})$ has **nonzero** projection onto $W_K(A_t)$ (rather than landing in $\mathbb{Q}\omega^3$)?

**Mathematical Mechanism (combining García `2301.08733` + Greer–Tayou `2507.13299` + Slot 1's Round 4 boundary $\Delta_{\mathrm{node}}$):**
1. **Exploiting the Rank-1 Unipotent Transvections $T_k$ at $\Delta_{\mathrm{node}}$:**
   - In Slot 1's Round 4 proof, coalescing 4 inverse reflection pairs gives 4 commuting rank-1 unipotent transvections $T_k$ ($N_k = T_k - I_6$, $N_k^2 = 0$, $\mathrm{rk}(N_k) = 1$) on $H^1(A_t) \cong K^6$.
   - Let $N = \sum_{k=1}^4 \lambda_k N_k$ ($\lambda_k > 0$) be a generic log-monodromy operator in the monodromy cone. Because $N_k$ has rank $1$ over $K$ (rank $2$ over $\mathbb{Q}$), the limiting mixed Hodge structure $H^1_{\lim}(A_t)$ has weight filtration $W_0 \subset W_1 \subset W_2 = H^1_{\lim}$ with $\dim_K W_0 = \mathrm{rk}_K(N)$!
   - **Key Computational Fact:** On $H^6_{\lim}(A_t) = \bigwedge^6 H^1_{\lim}(A_t)$, the Weil class $W_K(A_t) = \bigwedge^3_K H^1(A_t)$ has a **completely explicit image** in the top graded piece $\mathrm{Gr}^W_{6 + 2r} H^6_{\lim}(A_t)$ under $N^r$!
   - Specifically, when $r = \mathrm{rk}_K(N) = 3$ (a **maximal unipotent boundary component** — 3 linearly independent rank-1 transvections on $K^6$!), $N^3$ maps $W_K(A_t)$ **isomorphically** onto the 1-dimensional $K$-line $\bigwedge^3_K (\mathrm{im}\, N) \subset \mathrm{Gr}^W_{12} H^6_{\lim}(A_t)$, whereas $\omega^3$ has a **different** (explicitly computable!) ratio against the polarization in $\mathrm{Gr}^W_{12} H^6_{\lim}$!
2. **Fast Non-Vanishing Certificate:**
   - Rather than computing period integrals over a smooth 6-fold $A_t$, one computes the **limit cycle** $[\mathcal{T}_0]$ at the nodal boundary curve $X_0$ (where $C_s$ degenerates to a union of rational/lower-genus components!) and evaluates its **monodromy-weight pairing** with $N^3(W_K)$ vs $N^3(\omega^3)$.
   - By Schmid's Nilpotent Orbit Theorem (and García `2301.08733` for Kudla–Millson/special cycle limits), **non-proportionality of the boundary limit $[\mathcal{T}_0]$ to $\omega^3$ in $\mathrm{Gr}^W_{12} H^6_{\lim}$ is an unconditional certificate that $\mathrm{proj}_{W_K}(\phi_*[\mathcal{T}_t]) \neq 0$**!

**Exact Next-Round Test for Slot 1:**
- Add a 30-line exact SymPy check to `r5_g33_2d_fiber_scout.py` computing $N^3(W_K)$ vs $N^3(\omega^3)$ in $\bigwedge^6(K^6)$ for 3 linearly independent rank-1 transvections $N_1, N_2, N_3$ in $G_{33}$ (and $G_{32}$), verifying that the ratio separates $W_K$ from $\mathbb{Q}\omega^3$ at the boundary.

---

## 3. Recommended Execution Priority for Slot 1

1. **Immediate (Round 5 primary):** Run **Crossover 1 (`r5_g33_2d_fiber_scout.py`)** — $G_{33}$ ($d=5$, $r=14$ or $15$) is the cleanest, highest-probability path to a **direct 3-fold** over $\mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), -2)$ that completely escapes the 1D-Fiber Relative-Square No-Go.
2. **Parallel diagnostic:** Run **Crossover 2 (`r5_g32_prym_lefschetz_audit.py`)** to decisively verify/refute the Lefschetz-correspondence mechanism in `hexagon:2610.00246` and check whether a Schoen triple-Prym cycle exists on $C_s/G_{25} \to C_s/(G_{25} \cdot \mu_3)$.
3. **Certification tool:** Pair Crossover 1 with **Crossover 4** (boundary $N^3$-projection test at $\Delta_{\mathrm{node}}$) so that as soon as a dominant $G_{33}$ 2D-fiber family is found, non-vanishing of $\mathrm{proj}_{W_K}(\phi_*[\mathcal{T}_t])$ can be tested purely algebraically at the nodal boundary.
4. **Orthogonal backup:** Keep **Crossover 3 (Brauer-twisted secant sheaves / twisted $K3^{[3]}$)** as the non-Prym backup if all $d \ge 5$ reflection-group 3-folds still cancel onto $\mathbb{Q}\omega^3$.
