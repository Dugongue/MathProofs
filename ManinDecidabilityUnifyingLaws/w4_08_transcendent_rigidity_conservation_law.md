# The Quantitative Conservation Law of Mathematical Rigidity: Universal Pull-Back Proof Complexity, All-Dimension Birational Symmetry–Degree Uncertainty, Four-Axis Treewidth Conservation, and Nonnegative Matrix Factorization

**Status:** Self-contained research monograph with complete proofs, symbolic verification notes, and an adversarial Self-Audit & Kill Log. Every theorem states its exact status (**UNCONDITIONAL** vs. **CONDITIONAL**). Synthesizes and elevates the Computational Holography programme of [w4_01](w4_01_computational_holography_symmetry_weihrauch_pc.md)–[w4_07](w4_07_pioneer_distance_geometry_algebraic_statistics_and_matroid_holography.md), the Universal Ternary-Synthesis Law of [w1_01](w1_01_universal_arity_three_law.md)–[w1_03](w1_03_b2z_unimodular_plucker_and_commutative_pure_mult.md), and cross-pillar rigidity phenomena in [w2_08](w2_08_pure_math_sobolev_lavrentiev_brockett_and_padic_selection.md), [w3_01](w3_01_base_sensitivity_vs_geometric_immunity.md), and [w5_01](w5_01_transcendent_algorithmic_gromov_h_principle.md).

---

## Executive Summary: "Noether's Theorem" of Computational Holography

Across the entire Manin/decidability programme, one structural law recurs with uncanny quantitative uniformity: **mathematical rigidity is conserved under base change, algebraic projection, and geometric compression**.

- When a $\Sigma^0_1$-complete arithmetic problem over $\mathbb{Q}$ ($\Delta = 3$ incidences, $B_2(\mathbb{Q})$, $4$-nets, CP-rank-$2$ $3$-tensors, alternating $k = 1$ $3$-tensors, pure Lie brackets in $\mathfrak{aff}_1/\mathfrak{h}_3$, Euclidean distance geometry $\mathrm{EDM}_d$, latent-class $\mathrm{LC}_3(2)$, or rank-$3$ matroids $\mathrm{Mat}_3$) is base-changed to a *decidable* field ($\mathbb{C}$ or $\mathbb{R}$), undecidability vanishes—**yet its rigidity is quantitatively conserved** as $\Omega(N)$ Nullstellensatz/PC/Putinar-SoS proof degree, $\exp(\Omega(N))$ PC size, $\notin \mathrm{IFP+R}$, and $2^{\Omega(n)}$ symmetric circuits and LP/SDP lifts.
- When one attempts to compress the $(\mathbb{Z}/p^2\mathbb{Z})^r$-CFI gauge symmetry into a **fixed-dimension** smooth projective variety $Y \subset \mathbb{P}^N_{\mathbb{C}}$ of dimension $d \ge 1$ and degree $D$, **birational geometry pushes back**: Bertini, Castelnuovo, Fujita approximation, Khovanskii–Teissier log-concavity, Hacon–McKernan–Xu, Prokhorov–Shramov, and Birkar force **exponential projective degree $D = 2^{\Omega(n/(d+1))}$** (or forbid the birational class altogether).
- When one varies the combinatorial bottleneck of a $\mathbb{Z}/p^2\mathbb{Z}$-CFI family by **treewidth $w_n = \mathrm{tw}(G_n)$**, the symmetry gap is **quantitatively conserved** across all four complexity axes simultaneously: $N^{O(1)}$ asymmetric time and $S^1_2$ proof size vs. $\Omega(w_n)$ WL/$\mathrm{IFP+R}$ pebble-width and $2^{\Omega(w_n)}$ symmetric circuit and LP/SDP lift size.

We elevate these individual holographic shadows into **four self-contained, unconditional Master Conservation Laws**:

1. **Master Theorem 1 (The Universal Pull-Back Rigidity Conservation Law & $S_R$-Gate Converse — UNCONDITIONAL).**
   - For **any** $(\Delta_\sigma, \kappa_{\mathrm{eq}}, \kappa_{\mathrm{ineq}})$-bounded pull-back morphism $\sigma : K[\mathbf{y}] \to K[\mathbf{x}]$ from a target polynomial/semialgebraic system $\mathcal{P}_{\mathrm{tgt}}$ to a source system $\mathcal{P}_{\mathrm{src}}$:
     $$\max\bigl(\Delta_\sigma \cdot \deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{tgt}}),\; \gamma_{\max}\bigr) \;\ge\; \deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{src}}), \qquad \Delta_\sigma \cdot \deg_{\mathrm{NS}}(\mathcal{F}_{\mathrm{tgt}}) + \kappa_{\mathrm{eq}} \;\ge\; \deg_{\mathrm{NS}}(\mathcal{F}_{\mathrm{src}}),$$
     $$\Delta_\sigma \cdot \deg_{\mathrm{SoS}}^{\mathrm{Putinar}}(\mathcal{P}_{\mathrm{tgt}}) + \max(\kappa_{\mathrm{eq}}, \kappa_{\mathrm{ineq}}) \;\ge\; \deg_{\mathrm{SoS}}^{\mathrm{Putinar}}(\mathcal{P}_{\mathrm{src}}),$$
     and whenever $\sigma$ is **zero-anchored binary** ($\sigma(y_j)(\{0,1\}^n) \subseteq \{c_j\}$ or $\{0, c_j\}$), Impagliazzo–Pudlák–Sgall unconditionally yields
     $$\log \mathrm{size}_{\mathrm{PC}}(\mathcal{F}_{\mathrm{tgt}}) \;\ge\; \Omega\!\left(\frac{\bigl(\deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{src}})/\Delta_\sigma - d_0\bigr)^2}{N_{\mathrm{tgt}}}\right).$$
   - **Sharp Converse ($S_R$-Gate Automatic Conservation):** Any local algebraic gadget realizing the universal ring-synthesizing ternary gate $S_R(a, b, c) \iff a b + 1 = c$ of [w1_01](w1_01_universal_arity_three_law.md) with witness degree $\le \Delta_0$ and $O(1)$ auxiliary variables per gate **automatically conserves** $\Omega(N/\Delta_0)$ PC degree (every field $K$, via a $3$-gate $3$-CNF compiler) and $\Omega(N/\Delta_0)$ SoS degree (over $\mathbb{R}$, via a **degree-$1$-port $2$-gate $3$-XOR compiler** $S_R(y_i, y_j, s_r) \land S_R(\varepsilon_r, y_k, s_r)$), plus $\exp(\Omega(N/\Delta_0^2))$ PC size when zero-anchored binary.
   - **Grand Unification Fallout:** Derives **all nine** prior holographic lower-bound theorems ($\Delta = 3$ incidences, $B_2(K)$, $4$-nets, CP-rank-$2$ $3$-tensors, $\mathrm{Alt}_3(1)/\mathrm{Sym}_3(2)$, $\mathfrak{aff}_1/\mathfrak{h}_3$, $\mathrm{EDM}_d$, $\mathrm{LC}_3(2)$, $\mathrm{Mat}_3/\mathrm{OM}_3$) plus our new $\mathrm{PNMF}_2$ theorem as instant corollaries of one theorem, tabulated with exact $(\Delta_\sigma, \kappa_{\mathrm{eq}}, \kappa_{\mathrm{ineq}}, \beta)$.

2. **Master Theorem 2 (The Geometric–Symmetry Uncertainty Principle in ALL Fixed Dimensions $d \ge 1$ — UNCONDITIONAL).**
   - Let $Y \subset \mathbb{P}^N_{\mathbb{C}}$ be **any** smooth, projective, geometrically integral variety of **fixed dimension $d \ge 1$** and **degree $D = H^d \ge 1$** carrying an algebraic action of the $\mathbb{Z}/p^2\mathbb{Z}$-CFI gauge group $\Gamma_{\mathcal{T}} \cong (\mathbb{Z}/p^2\mathbb{Z})^r$ ($p \ge 2$ prime, $r = \frac{n}{2} + 1$) with kernel $K$ and effective $p$-rank $r_{\mathrm{eff}} := r_p(\Gamma_{\mathcal{T}}/K)$.
   - **(Universal Rank Ceilings):** $Y$ **cannot** be rationally connected / Fano ($r_{\mathrm{eff}} \le R_{\mathrm{RC}}(d)$, Prokhorov–Shramov + Birkar), abelian ($r_{\mathrm{eff}} \le 3d$), hyperkähler of $\mathrm{K3}^{[m]}$-type ($r_{\mathrm{eff}} \le 23$, Beauville) or $\mathrm{Kum}_m$-type ($r_{\mathrm{eff}} \le 12$, Boissière–Nieper-Wißkirchen–Sarti), a $\kappa = 0$ surface ($r_{\mathrm{eff}} \le 22$), or cohomologically faithful with Betti sum $B$ ($r_{\mathrm{eff}} \le B$).
   - **(All-Dimension General-Type Volume–Degree–Symmetry Conservation Law — Minimal OR Non-Minimal!):** A 5-line proof combining Bertini, iterated adjunction, Castelnuovo ($K_Y \cdot H^{d-1} \le D(D - d - 2)$), **Fujita approximation** ($\mu^* K_Y \equiv A_\varepsilon + E_\varepsilon$), **Khovanskii–Teissier log-concavity**, and **Hacon–McKernan–Xu** proves for **every** smooth projective variety $Y \subset \mathbb{P}^N_{\mathbb{C}}$ of general type (minimal or non-minimal) in **every fixed dimension $d \ge 1$**:
     $$\mathrm{vol}(Y, K_Y) \;\le\; D(D - d - 2)^d \;<\; D^{d+1}, \qquad r_{\mathrm{eff}} \;\le\; \frac{d + 1}{\log p}\log D \;+\; \frac{\log C(d)}{\log p}.$$
     In particular, any **faithful** $\Gamma_{\mathcal{T}}$-action on a general-type $d$-fold forces **exponential projective degree**
     $$D \;\ge\; C(d)^{-\frac{1}{d+1}}\, p^{\frac{2r}{d+1}} \;=\; 2^{\Omega(n/(d+1))},$$
     extending [w4_04](w4_04_fixed_dim_brauer_cfi_pure_algebra_holography_and_logdp4.md) and [w4_05](w4_05_all_odd_zero_cycles_transcendental_dp4_and_lie_holography.md) from $d \le 2$ to **every fixed dimension $d \ge 1$**.
   - **(Complete Threefold $d = 3$ Kodaira Stratification):** Resolves all $\kappa(Y) \in \{-\infty, 1, 2, 3\}$ and abelian $\kappa = 0$ unconditionally, isolating strict Calabi–Yau $3$-folds as the sole remaining class tied to Yau's boundedness conjecture.

3. **Master Theorem 3 (The Four-Axis Width–Symmetry–Proof Conservation Law — UNCONDITIONAL).**
   - For any prime $p \ge 2$ and any family of connected $2$-edge-connected bipartite $3$-regular graphs $\{G_n\}$ of treewidth $w_n := \mathrm{tw}(G_n)$, every target problem $\mathcal{L}$ admitting a width-$O(1)$ origin-free $\mathrm{FO}$-interpretation from $\mathbb{Z}/p^2\mathbb{Z}$-CFI (including rational points / $p \nmid I(Y)$ on $\{Y_{\mathcal{T}}^{(p)}\}$ of [w4_06](w4_06_prime_power_zero_cycles_nonsplit_dp4_and_five_tier_lie_holography.md) and flat $\mathbb{Z}/p^2\mathbb{Z}$-gerbe trivialization of [w5_01](w5_01_transcendent_algorithmic_gromov_h_principle.md)) satisfies the exact simultaneous four-axis scaling:
     $$\mathrm{Time}_{\mathrm{asym}} = N^{O(1)}, \quad \mathrm{Size}_{S^1_2} = N^{O(1)}, \qquad \mathrm{Width}_{\mathrm{WL/IFP+R}} = \Omega(w_n), \quad \log\mathrm{Size}_{\mathrm{sym\text{-}ckt/LP/SDP}} = \Omega(w_n),$$
     with simultaneous collapse to polynomial/constant on all four axes when $w_n = O(1)$.

4. **Master Theorem 4 (Pioneer Application: Complete Holographic Phase Transition for Partial Nonnegative Matrix Factorization $\mathrm{PNMF}_1 \to \mathrm{PNMF}_2$ — UNCONDITIONAL).**
   - **Rank $k = 1$ ($\mathrm{PNMF}_1$):** $\mathsf{P} \cap \mathrm{IFP+R}$ (nonnegativity kills sign $3$-XOR via log-linear cycle consistency).
   - **Rank $k = 2$ ($\mathrm{PNMF}_2$, specified entries in $\{0, 1, 2, 4, 5\}$):**
     - **$\exists\mathbb{R}$-complete** via exact nonnegative division ($a/b = c$) and division-plus-one ($a/b + 1 = t$) gates synthesizing both multiplication and addition $a + b = (a/b + 1)b$;
     - **$\Omega(N)$ Putinar-SoS (Lasserre) degree** (with full nonnegativity constraints $U, V \ge 0$) derived directly from Master Theorem 1 via the symbolically verified exact square identity $4 - (1 + \ell_1)(1 + \ell_2)(1 + \ell_3) + 4\ell_1\ell_2\ell_3 \equiv R(\ell)^2 \pmod{\langle x_i^2 - x_i \rangle}$;
     - **$\mathrm{PNMF}_2 \notin \mathrm{IFP+R}$**, failure of $o(n)$-WL, and **$2^{\Omega(n)}$ symmetric circuits & LP/SDP lifts** via an origin-free $\mathbb{Z}/4\mathbb{Z}$-CFI $\mathrm{FO}$-interpretation.

---

## Summary Table of Master Conservation Laws

| Result | Conservation Inequality / Structural Law | Scope | Status |
| :--- | :--- | :--- | :--- |
| **Master Thm 1(1)** | $\max(\Delta_\sigma \deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{tgt}}), \gamma_{\max}) \ge \deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{src}})$; $\Delta_\sigma \deg_{\mathrm{SoS}}^{\mathrm{Putinar}}(\mathcal{P}_{\mathrm{tgt}}) + \kappa \ge \deg_{\mathrm{SoS}}^{\mathrm{Putinar}}(\mathcal{P}_{\mathrm{src}})$; $\log \mathrm{size}_{\mathrm{PC}} \ge \Omega((\deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{src}})/\Delta_\sigma - d_0)^2 / N_{\mathrm{tgt}})$ (zero-anchored binary) | All polynomial & semialgebraic pull-backs | **UNCONDITIONAL** |
| **Master Thm 1(2)–(3)** | Any $S_R$-gate ($ab + 1 = c$) gadget of witness degree $\Delta_0$ automatically conserves $\Omega(N/\Delta_0)$ PC/SoS degree & $\exp(\Omega(N/\Delta_0^2))$ PC size; unifies all $10$ holographic domains | All $S_R$-synthesizing algebraic domains | **UNCONDITIONAL** |
| **Master Thm 2(1)–(2)** | **All-Dimension Geometric–Symmetry Uncertainty:** $r_{\mathrm{eff}} \le R_{\mathrm{RC}}(d)$ (RC/Fano), $\le 3d$ (abelian), $\le 23$ ($\mathrm{K3}^{[m]}$), $\le 12$ ($\mathrm{Kum}_m$); for **every** smooth general-type $d$-fold $Y \subset \mathbb{P}^N_{\mathbb{C}}$ (minimal or non-minimal), $\mathrm{vol}(Y, K_Y) \le D(D - d - 2)^d < D^{d+1}$ and $r_{\mathrm{eff}} \le \frac{d+1}{\log p}\log D + O_d(1)$, forcing $D \ge 2^{\Omega(n/(d+1))}$ | **All fixed dimensions $d \ge 1$**, all primes $p \ge 2$ | **UNCONDITIONAL** |
| **Master Thm 2(3)** | **Complete Threefold ($d = 3$) Stratification:** Resolves $\kappa = -\infty, 1, 2, 3$ and abelian $\kappa = 0$ unconditionally; isolates strict CY $3$-folds | All smooth projective $3$-folds | **UNCONDITIONAL** |
| **Master Thm 3** | **Four-Axis Treewidth Conservation:** $\mathrm{Time}_{\mathrm{asym}}, \mathrm{Size}_{S^1_2} = N^{O(1)}$ vs. $\mathrm{Width}_{\mathrm{WL/IFP+R}} = \Omega(w_n)$, $\log \mathrm{Size}_{\mathrm{sym\text{-}ckt/LP/SDP}} = \Omega(w_n)$ (exact collapse at $w_n = O(1)$) | All treewidth-$w_n$ $\mathbb{Z}/p^2\mathbb{Z}$-CFI interpretations | **UNCONDITIONAL** |
| **Master Thm 4** | **$\mathrm{PNMF}_1 \to \mathrm{PNMF}_2$ Phase Transition:** $k = 1 \in \mathsf{P} \cap \mathrm{IFP+R}$; $k = 2$ is $\exists\mathbb{R}$-complete, $\deg_{\mathrm{SoS}}^{\mathrm{Putinar}} = \Omega(N)$ (entries in $\{0,1,2,4,5\}$), $\notin \mathrm{IFP+R}$, $2^{\Omega(n)}$ symmetric circuits & LP/SDP lifts | Partial Nonnegative Matrix Factorization | **UNCONDITIONAL** |

---

## 1. Master Theorem 1: The Universal Pull-Back Rigidity Conservation Law & $S_R$-Gate Converse

### 1.1 Formal Framework: Bounded Pull-Back Morphisms

Let $K$ be a field, and let $\mathcal{P}_{\mathrm{src}} = (\mathcal{F}_{\mathrm{src}}, \mathcal{H}_{\mathrm{src}})$ in variables $\mathbf{x} = (x_1, \dots, x_n)$ and $\mathcal{P}_{\mathrm{tgt}} = (\mathcal{F}_{\mathrm{tgt}}, \mathcal{H}_{\mathrm{tgt}})$ in variables $\mathbf{y} = (y_1, \dots, y_N)$ be two polynomial systems, where $\mathcal{F} \subset K[\cdot]$ are equality axioms ($f = 0$) and $\mathcal{H} \subset \mathbb{R}[\cdot]$ are inequality axioms ($h \ge 0$, empty when $K \neq \mathbb{R}$ or for pure-ideal SoS).

- A **degree-$D$ Nullstellensatz (NS) refutation** of $\mathcal{F}$ is $-1 = \sum_{g \in \mathcal{F}} Q_g g$ with $\deg(Q_g g) \le D$.
- A **degree-$D$ Polynomial Calculus (PC) refutation** of $\mathcal{F}$ derives $1$ from $\mathcal{F}$ via $K$-linear combinations ($\alpha P + \beta Q$) and variable multiplications ($y_j \cdot P$) such that every derived polynomial has degree $\le D$; its **monomial size** $\mathrm{size}_{\mathrm{PC}}$ is the minimum total number of monomials across all lines of a PC refutation.
- Over $K = \mathbb{R}$, a **degree-$D$ Putinar-SoS refutation** of $\mathcal{P} = (\mathcal{F}, \mathcal{H})$ is a polynomial identity
  $$-1 \;=\; \sum_{g \in \mathcal{F}} Q_g g \;+\; \sum_{t} P_t^2 \;+\; \sum_{h \in \mathcal{H}} \left(\sum_{u} U_{h, u}^2\right) h$$
  with $\deg(Q_g g) \le D$, $2\deg(P_t) \le D$, and $2\deg(U_{h, u}) + \deg(h) \le D$.

**Definition 1.1 (Bounded Pull-Back Morphism & Zero-Anchored Binary Property).**
A $K$-algebra homomorphism $\sigma : K[\mathbf{y}] \to K[\mathbf{x}]$ is a **$(\Delta_\sigma, \kappa_{\mathrm{eq}}, \kappa_{\mathrm{ineq}})$-bounded pull-back** from $\mathcal{P}_{\mathrm{tgt}}$ to $\mathcal{P}_{\mathrm{src}}$ (with parameters $\Delta_\sigma \ge 1$ and $\kappa_{\mathrm{eq}}, \kappa_{\mathrm{ineq}} \ge 0$) if:
1. *(Substitution degree):* $\deg(\sigma(y_j)) \le \Delta_\sigma$ for every $j \in [N]$.
2. *(Ideal conservation):* For every $g \in \mathcal{F}_{\mathrm{tgt}}$ with $\sigma(g) \neq 0$, $\sigma(g)$ admits an ideal certificate $\sigma(g) = \sum_{f \in \mathcal{F}_{\mathrm{src}}} A_{g, f}(\mathbf{x}) f(\mathbf{x})$ with $\deg(A_{g, f} f) \le \Delta_\sigma \deg(g) + \kappa_{\mathrm{eq}}$ (and denote $\gamma_{\max} := \max_{g \in \mathcal{F}_{\mathrm{tgt}}} \deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{src}} \vdash \sigma(g))$, which satisfies $\gamma_{\max} \le \Delta_\sigma \max_{g \in \mathcal{F}_{\mathrm{tgt}}} \deg(g) + \kappa_{\mathrm{eq}}$).
3. *(Semialgebraic cone conservation, when $K = \mathbb{R}$):* For every $h \in \mathcal{H}_{\mathrm{tgt}}$, $\sigma(h)$ lies in the Putinar quadratic module plus ideal of $\mathcal{P}_{\mathrm{src}}$ with degree bound $\Delta_\sigma \deg(h) + \kappa_{\mathrm{ineq}}$:
   $$\sigma(h) \;=\; \sum_a R_{h, a}^2 \;+\; \sum_{h' \in \mathcal{H}_{\mathrm{src}}} \left(\sum_b T_{h, h', b}^2\right) h' \;+\; \sum_{f \in \mathcal{F}_{\mathrm{src}}} B_{h, f} f,$$
   where every summand on the right has degree $\le \Delta_\sigma \deg(h) + \kappa_{\mathrm{ineq}}$.

When $\mathcal{F}_{\mathrm{src}}$ contains the Boolean axioms $\{x_i^2 - x_i : i \in [n]\}$, we say $\sigma$ is **zero-anchored binary** if for every $j \in [N]$, there exists $c_j \in K$ such that either $\sigma(y_j) = c_j$ identically or $\sigma(y_j)(\{0, 1\}^n) \subseteq \{0, c_j\}$ (with $c_j \neq 0$) and $\sigma(y_j)$ depends on $O(1)$ variables of $\mathbf{x}$.

### 1.2 Statement of Master Theorem 1

**Master Theorem 1 (The Universal Pull-Back Rigidity Conservation Law & $S_R$-Gate Converse — UNCONDITIONAL).**

1. **(Universal Proof-Complexity Conservation Inequalities.)**
   Let $\sigma : K[\mathbf{y}] \to K[\mathbf{x}]$ be a $(\Delta_\sigma, \kappa_{\mathrm{eq}}, \kappa_{\mathrm{ineq}})$-bounded pull-back from $\mathcal{P}_{\mathrm{tgt}}$ to $\mathcal{P}_{\mathrm{src}}$. Then:
   - *(Polynomial Calculus Degree):*
     $$\max\Bigl(\Delta_\sigma \cdot \deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{tgt}}),\;\; \gamma_{\max}\Bigr) \;\ge\; \deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{src}}).$$
   - *(Nullstellensatz Degree):*
     $$\Delta_\sigma \cdot \deg_{\mathrm{NS}}(\mathcal{F}_{\mathrm{tgt}}) \;+\; \kappa_{\mathrm{eq}} \;\ge\; \deg_{\mathrm{NS}}(\mathcal{F}_{\mathrm{src}}).$$
   - *(Putinar Sum-of-Squares Degree, $K = \mathbb{R}$):*
     $$\Delta_\sigma \cdot \deg_{\mathrm{SoS}}^{\mathrm{Putinar}}(\mathcal{P}_{\mathrm{tgt}}) \;+\; \max(\kappa_{\mathrm{eq}}, \kappa_{\mathrm{ineq}}) \;\ge\; \deg_{\mathrm{SoS}}^{\mathrm{Putinar}}(\mathcal{P}_{\mathrm{src}}).$$
   - *(Polynomial Calculus Monomial Size — Zero-Anchored Binary Pull-Back):* If $\mathcal{F}_{\mathrm{src}}$ contains $\{x_i^2 - x_i\}$, $\mathcal{F}_{\mathrm{tgt}}$ has initial axiom degree $\le d_0$, $\sigma$ is zero-anchored binary, and $\deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{src}}) > \max(\gamma_{\max}, \Delta_\sigma \max(d_0, 2))$, then
     $$\log \mathrm{size}_{\mathrm{PC}}(\mathcal{F}_{\mathrm{tgt}}) \;\ge\; \Omega\!\left(\frac{\bigl(\deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{src}})/\Delta_\sigma - \max(d_0, 2)\bigr)^2}{N_{\mathrm{tgt}}}\right).$$
     In particular, whenever $N_{\mathrm{tgt}} = O(n)$ and $\deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{src}}) = \Omega(n)$, we obtain $\deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{tgt}}) = \Omega(N_{\mathrm{tgt}} / \Delta_\sigma)$ and $\mathrm{size}_{\mathrm{PC}}(\mathcal{F}_{\mathrm{tgt}}) = \exp\bigl(\Omega(N_{\mathrm{tgt}} / \Delta_\sigma^2)\bigr)$.

2. **(Sharp Converse: Automatic Rigidity Conservation of $S_R$-Gate Gadgets.)**
   Let $\mathcal{C}$ be any polynomial (or semialgebraic) problem class over a field $K$ admitting a **local algebraic $S_R$-gate realization**: a fixed finite polynomial gadget $\mathcal{G}_S(u, v, w; \mathbf{z})$ of degree $\le d_0 = O(1)$ with $O(1)$ auxiliary variables $\mathbf{z}$, constant-wire pinning for $\{0, 1\}$, and a canonical witness polynomial map $\mathbf{z} = \mathbf{z}^*(a, b, c)$ of degree $\le \Delta_0$ such that:
   - *(Soundness):* $\exists \mathbf{z}\; \mathcal{G}_S(a, b, c; \mathbf{z}) = 0 \implies a b + 1 = c$;
   - *(Ideal-exact completeness):* Every $g \in \mathcal{G}_S(a, b, c; \mathbf{z}^*(a, b, c))$ lies in $\langle a b + 1 - c \rangle \subset K[a, b, c]$ with ideal-membership degree $\le \Delta_1 = O(1)$ (and over $\mathbb{R}$ with inequalities $\mathcal{H}$, every $h(a, b, c; \mathbf{z}^*(a, b, c))$ lies in the Putinar quadratic module of $\langle a b + 1 - c \rangle$ with degree $\le \Delta_1$).

   Then **$\mathcal{C}$ automatically conserves linear proof-complexity rigidity**:
   - Over **every** field $K$, compiling sparse unsatisfiable $3$-CNFs $\varphi$ into $O(n)$ $S_R$-gates yields instances of $\mathcal{C}$ on $N = O(n)$ variables with $\Delta_\sigma \le 2\Delta_0$, forcing **$\deg_{\mathrm{PC}} = \Omega(N / \Delta_0)$** (and **$\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N / \Delta_0^2))$** whenever $\mathbf{z}^*$ is zero-anchored binary on the finite gate-value set);
   - Over **every** field $K$ with $\mathrm{char}(K) \neq 2$ (and over $K = \mathbb{R}$ for Putinar-SoS), compiling sparse unsatisfiable $3$-XOR systems $\psi$ into $O(n)$ $S_R$-gates via the **degree-$1$-port compiler** $S_R(y_i, y_j, s_r) \land S_R(\varepsilon_r, y_k, s_r)$ yields instances on $N = O(n)$ variables with **$\Delta_\sigma = \Delta_0$**, forcing **$\deg_{\mathrm{PC}} = \Omega(N / \Delta_0)$** and (over $\mathbb{R}$) **$\deg_{\mathrm{SoS}}^{\mathrm{Putinar}} = \Omega(N / \Delta_0)$**!

3. **(Grand Unification of Ten Holographic Domains.)**
   All nine previously established holographic lower-bound theorems—$\Delta = 3$ projective incidences ([w4_01](w4_01_computational_holography_symmetry_weihrauch_pc.md)), CP-rank-$2$ $3$-tensors and pure Lie brackets in $\mathfrak{aff}_1, \mathfrak{h}_3$ ([w4_02](w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md)), rank-$2$ matrix completion $B_2(K)$ and $4$-nets ([w4_03](w4_03_full_brauer_cfi_b2_holography_and_del_pezzo.md)), $\mathrm{AltComp}_3(1)$, $\mathrm{SymComp}_3(2)$, commutative nilpotent algebras $K[\varepsilon]/(\varepsilon^2)$, and $\mathrm{SU}(2)/\mathbb{H}/\mathbb{O}$ ([w4_04](w4_04_fixed_dim_brauer_cfi_pure_algebra_holography_and_logdp4.md)), Euclidean distance geometry $\mathrm{EDM}_d$, $2$-state latent-class models $\mathrm{LC}_3(2)$, and rank-$3$ matroids/chirotopes $\mathrm{Mat}_3/\mathrm{OM}_3$ ([w4_07](w4_07_pioneer_distance_geometry_algebraic_statistics_and_matroid_holography.md))—together with $\mathrm{PNMF}_2$ (Master Theorem 4 below) are **immediate corollaries** of Part (1) with the exact conservation parameters tabulated in Section 1.4.

### 1.3 Proof of Master Theorem 1

#### Proof of Part (1)
Let $\sigma : K[\mathbf{y}] \to K[\mathbf{x}]$ be a $(\Delta_\sigma, \kappa_{\mathrm{eq}}, \kappa_{\mathrm{ineq}})$-bounded pull-back.
- **PC degree:** Let $\Pi = (P_1, \dots, P_L = 1)$ be a PC refutation of $\mathcal{F}_{\mathrm{tgt}}$ of degree $D$. We derive $\sigma(P_1), \dots, \sigma(P_L) = 1$ from $\mathcal{F}_{\mathrm{src}}$ sequentially:
  1. If $P_\ell = g \in \mathcal{F}_{\mathrm{tgt}}$ is an axiom: if $\sigma(g) = 0$, nothing is needed; otherwise derive $\sigma(g)$ from $\mathcal{F}_{\mathrm{src}}$ in PC-degree $\le \gamma_{\max}$. Once derived, the polynomial $\sigma(g)$ itself has degree $\deg(\sigma(g)) \le \Delta_\sigma \deg(g) \le \Delta_\sigma D$.
  2. If $P_\ell = \alpha P_a + \beta P_b$, then $\sigma(P_\ell) = \alpha \sigma(P_a) + \beta \sigma(P_b)$ stays in degree $\le \Delta_\sigma D$.
  3. If $P_\ell = y_j \cdot P_a$ (so $\deg(P_a) \le D - 1$), then $\sigma(P_\ell) = \sigma(y_j) \cdot \sigma(P_a)$ is obtained by multiplying $\sigma(P_a)$ (of degree $\le \Delta_\sigma(D - 1)$) by each monomial of $\sigma(y_j)$ (of degree $\le \Delta_\sigma$) one variable at a time and taking the $K$-linear combination. Every intermediate line has degree $\le \Delta_\sigma(D - 1) + \Delta_\sigma = \Delta_\sigma D$.
  Thus $\deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{src}}) \le \max(\Delta_\sigma D, \gamma_{\max})$.
- **NS degree:** Applying $\sigma$ to $-1 = \sum_{g} Q_g g$ ($\deg(Q_g g) \le D$) and substituting $\sigma(g) = \sum_f A_{g, f} f$ gives $-1 = \sum_{g : \sigma(g) \neq 0} \sum_f (\sigma(Q_g) A_{g, f}) f$, where every term has degree
  $$\deg(\sigma(Q_g)) + \deg(A_{g, f} f) \;\le\; \Delta_\sigma \deg(Q_g) + \Delta_\sigma \deg(g) + \kappa_{\mathrm{eq}} \;=\; \Delta_\sigma \deg(Q_g g) + \kappa_{\mathrm{eq}} \;\le\; \Delta_\sigma D + \kappa_{\mathrm{eq}}.$$
- **Putinar-SoS degree ($K = \mathbb{R}$):** Applying $\sigma$ to $-1 = \sum_g Q_g g + \sum_t P_t^2 + \sum_{h \in \mathcal{H}_{\mathrm{tgt}}} (\sum_u U_{h, u}^2) h$:
  1. Each $\sigma(P_t)^2$ is a square of degree $\le 2\Delta_\sigma \deg(P_t) \le \Delta_\sigma D$.
  2. Each $\sigma(Q_g)\sigma(g) = \sum_f (\sigma(Q_g) A_{g, f}) f$ has degree $\le \Delta_\sigma D + \kappa_{\mathrm{eq}}$.
  3. Each $\sigma(U_{h, u})^2 \sigma(h)$ expands to
     $$\sum_a \bigl(\sigma(U_{h, u}) R_{h, a}\bigr)^2 \;+\; \sum_{h' \in \mathcal{H}_{\mathrm{src}}} \sum_b \bigl(\sigma(U_{h, u}) T_{h, h', b}\bigr)^2 h' \;+\; \sum_{f \in \mathcal{F}_{\mathrm{src}}} \bigl(\sigma(U_{h, u})^2 B_{h, f}\bigr) f,$$
     where every term has degree $\le 2\Delta_\sigma \deg(U_{h, u}) + \Delta_\sigma \deg(h) + \kappa_{\mathrm{ineq}} \le \Delta_\sigma D + \kappa_{\mathrm{ineq}}$.
  Hence $\deg_{\mathrm{SoS}}^{\mathrm{Putinar}}(\mathcal{P}_{\mathrm{src}}) \le \Delta_\sigma D + \max(\kappa_{\mathrm{eq}}, \kappa_{\mathrm{ineq}})$.
- **PC monomial size (Zero-Anchored Binary Pull-Back):** Let $\Pi$ be a PC refutation of $\mathcal{F}_{\mathrm{tgt}}$ of monomial size $S$. Partition $[N]$ into constant variables $J_0 := \{j : \sigma(y_j) = c_j \in K\}$ and binary variables $J_1 := \{j : \sigma(y_j)(\{0,1\}^n) \subseteq \{0, c_j\},\; c_j \in K^\times\}$.
  1. Substituting $y_j \leftarrow c_j$ for all $j \in J_0$ maps every monomial $y_j^k M \mapsto c_j^k M$ (a single monomial!), yielding a PC refutation $\Pi'$ of $\mathcal{F}'_{\mathrm{tgt}} := \mathcal{F}_{\mathrm{tgt}}|_{y_{J_0} = c_{J_0}}$ of monomial size $\le S$.
  2. Rescaling $z_j := y_j / c_j$ for all $j \in J_1$ is a monomial-count-preserving bijection, and adding the sound Boolean axioms $\{z_j^2 - z_j : j \in J_1\}$ can only decrease or preserve the minimum PC size:
     $$\mathrm{size}_{\mathrm{PC}}(\mathcal{F}_{\mathrm{tgt}}) \;\ge\; \mathrm{size}_{\mathrm{PC}}\bigl(\mathcal{F}'_{\mathrm{tgt}}(c \cdot \mathbf{z}) \cup \{z_j^2 - z_j : j \in J_1\}\bigr).$$
  3. Because $\sigma(z_j)(\{0, 1\}^n) \subseteq \{0, 1\}$ and $\sigma(z_j)$ depends on $O(1)$ variables, $\sigma(z_j^2 - z_j)$ vanishes on $\{0, 1\}^n$, hence is derivable from $\{x_i^2 - x_i\}$ in constant PC-degree $O(1)$. By the PC degree inequality above, $\mathcal{F}^+ := \mathcal{F}'_{\mathrm{tgt}}(c \cdot \mathbf{z}) \cup \{z_j^2 - z_j\}$ still requires PC degree $D^+ \ge \deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{src}}) / \Delta_\sigma$.
  4. Since $\mathcal{F}^+$ contains the explicit Boolean axioms $\{z_j^2 - z_j : j \in J_1\}$ and has initial axiom degree $\le \max(d_0, 2)$ in $|J_1| \le N_{\mathrm{tgt}}$ variables, **Impagliazzo–Pudlák–Sgall (1999, Theorem 6.2)** applies verbatim, yielding
     $$\log \mathrm{size}_{\mathrm{PC}}(\mathcal{F}_{\mathrm{tgt}}) \;\ge\; \log \mathrm{size}_{\mathrm{PC}}(\mathcal{F}^+) \;\ge\; \Omega\!\left(\frac{(D^+ - \max(d_0, 2))^2}{N_{\mathrm{tgt}}}\right). \qquad \square$$

#### Proof of Part (2): Sharp $S_R$-Gate Converse
We give two exact compilers into $S_R(a, b, c) \iff a b + 1 = c$:

1. **All-Field $3$-CNF Compiler (port degree $\le 2$, $3$ gates per clause):**
   Given a sparse $3$-CNF $\varphi$ on $n$ variables and $m = O(n)$ clauses ($\mathcal{P}_\varphi = \{x_i^2 - x_i,\; \ell_{r,1} \ell_{r,2} \ell_{r,3}\}$):
   - Pin $m_{-1} = -1$ via $S_R(1, m_{-1}, 0)$ ($1 \cdot m_{-1} + 1 = 0$).
   - For each variable $x_i$: create $\bar{x}_i := 1 - x_i$ via $S_R(x_i, m_{-1}, \bar{x}_i)$ (port degree $1$), and enforce Booleanity $x_i(1 - x_i) = 0$ via $S_R(x_i, \bar{x}_i, 1)$ (port degree $1$).
   - For each $3$-clause $\ell_1 \ell_2 \ell_3 = 0$ ($\ell_j \in \{x_i, \bar{x}_i\}$):
     $$S_R(\ell_1, \ell_2, t_r) \quad (t_r := \ell_1 \ell_2 + 1), \qquad S_R(t_r, m_{-1}, w_r) \quad (w_r := -\ell_1 \ell_2), \qquad S_R(w_r, \ell_3, 1) \quad (-\ell_1 \ell_2 \ell_3 = 0).$$
   Every port variable has degree $\le 2$ in $\mathbf{x}$. Composing with the gadget witness map $\mathbf{z}^*(a, b, c)$ of degree $\le \Delta_0$ gives a bounded pull-back $\sigma$ of degree $\Delta_\sigma \le 2\Delta_0$ on $N = O(n + m) = O(n)$ target variables. Taking sparse $3$-CNFs with $\deg_{\mathrm{PC}}(\mathcal{P}_\varphi) = \Omega(n)$ over every field $K$ (Ben-Sasson–Impagliazzo; Alekhnovich–Razborov), Part (1) yields $\deg_{\mathrm{PC}} = \Omega(N / \Delta_0)$ (and $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N / \Delta_0^2))$ when zero-anchored binary).

2. **Degree-$1$-Port $3$-XOR Compiler ($\mathrm{char}(K) \neq 2$ and $K = \mathbb{R}$, $2$ gates per constraint):**
   Given a sparse unsatisfiable $3$-XOR system $\psi$ ($\mathcal{I}_{\mathrm{3XOR}} = \{y_i^2 - 1,\; y_i y_j y_k - \varepsilon_r\}$ with $\varepsilon_r \in \{\pm 1\}$):
   - Pin $2$ via $S_R(1, 1, 2)$ and $-1$ via $S_R(1, -1, 0)$.
   - For each variable $y_i$: enforce $y_i^2 = 1$ via $S_R(y_i, y_i, 2)$ ($y_i^2 + 1 = 2$, port degree $1$).
   - For each constraint $y_i y_j y_k = \varepsilon_r$: introduce $s_r := \varepsilon_r y_k + 1$ (**degree $1$ in $\mathbf{y}$!**) and impose
     $$S_R(y_i, y_j, s_r) \qquad \land \qquad S_R(\varepsilon_r, y_k, s_r).$$
     Notice $y_i y_j + 1 - s_r = y_i y_j - \varepsilon_r y_k = y_k(y_i y_j y_k - \varepsilon_r) - y_i y_j(y_k^2 - 1) \in \langle \mathcal{I}_{\mathrm{3XOR}} \rangle$ (degree $4$), while $\varepsilon_r y_k + 1 - s_r = 0$ identically!
   Because **every** port variable has degree $\le 1$ in $\mathbf{y}$, composing with $\mathbf{z}^*(a, b, c)$ gives $\Delta_\sigma = \Delta_0$ and $N = O(n)$. Taking random/expander $3$-XOR with $\deg_{\mathrm{PC}}, \deg_{\mathrm{SoS}} = \Omega(n)$ (Grigoriev 2001; Schoenebeck 2008), Part (1) yields $\deg_{\mathrm{PC}} = \Omega(N / \Delta_0)$ and (over $\mathbb{R}$) $\deg_{\mathrm{SoS}}^{\mathrm{Putinar}} = \Omega(N / \Delta_0)$. $\square$

### 1.4 Grand Unification Table of Ten Holographic Domains

| Domain (Target System $\mathcal{P}_{\mathrm{tgt}}$) | Source $\mathcal{P}_{\mathrm{src}}$ | $\Delta_\sigma$ | $\kappa_{\mathrm{eq}}$ | $\kappa_{\mathrm{ineq}}$ | Blowup $\beta$ ($N = O(n^\beta)$) | Proof Systems Conserved | Source Report |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- | :--- |
| $\Delta = 3$ projective incidences ($\mathcal{I}_{\mathrm{loc}}$) | 3-CNF (all $K$) | $6$ | $12$ | — | $1$ | PC deg $\Omega(N)$, PC size $\exp(\Omega(N))$, SoS $\Omega(N)$ | [w4_01](w4_01_computational_holography_symmetry_weihrauch_pc.md), [w4_02](w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md) |
| CP-rank-$2$ $3$-tensors ($\mathrm{TC}_3(2; K)$) | 3-XOR ($\mathrm{char}\neq 2$) / 3-CNF | $1$ / $2$ | $1$ / $2$ | — | $1$ | PC/SoS deg $\Omega(N)$, PC size $\exp(\Omega(N))$ | [w4_02](w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md) |
| Pure Lie brackets in $\mathfrak{aff}_1(K), \mathfrak{h}_3(K)$ | 3-XOR / 3-CNF | $1$ / $2$ | $2$ / $2$ | — | $1$ | PC/SoS deg $\Omega(N)$, PC size $\exp(\Omega(N))$ | [w4_02](w4_02_sos_holography_z4_brauer_cfi_and_del_pezzo_weihrauch.md) |
| Rank-$2$ matrix completion $B_2(K)$ (and $B_2(\mathbb{Z})$) | 3-XOR / 3-CNF | $1$ / $2$ | $2$ / $2$ | — | $1$ | PC/SoS deg $\Omega(N)$, PC size $\exp(\Omega(N))$ | [w4_03](w4_03_full_brauer_cfi_b2_holography_and_del_pezzo.md) |
| Strictly faithful $4$-nets in $\mathbb{P}^2(K)$ | 3-CNF | $2$ | $4$ | — | $1$ | PC/SoS deg $\Omega(N)$, PC size $\exp(\Omega(N))$ | [w4_03](w4_03_full_brauer_cfi_b2_holography_and_del_pezzo.md) |
| $\mathrm{AltComp}_3(1; K)$ & $\mathrm{SymComp}_3(2; K)$ | 3-XOR / 3-CNF | $1$ / $2$ | $1$ / $2$ | — | $1$ | PC/SoS deg $\Omega(N)$, PC size $\exp(\Omega(N))$ | [w4_04](w4_04_fixed_dim_brauer_cfi_pure_algebra_holography_and_logdp4.md) |
| Commutative nilpotent $K[\varepsilon]/(\varepsilon^2)$ & $\mathrm{SU}(2)$ | $1$-in-$3$-SAT / 3-XOR | $2$ / $1$ | $2$ / $2$ | — | $1$ | PC/SoS deg $\Omega(N)$, PC size $\exp(\Omega(N))$ | [w4_04](w4_04_fixed_dim_brauer_cfi_pure_algebra_holography_and_logdp4.md) |
| Euclidean distance geometry $\mathrm{EDM}_d$ ($d \ge 2$) | 3-XOR ($\ell^2 \in \{1,2,3,4\}$) | $1$ | $2$ | — | $1$ | Lasserre/SoS & PC deg $\Omega(N)$, PC size $\exp(\Omega(N))$ | [w4_07](w4_07_pioneer_distance_geometry_algebraic_statistics_and_matroid_holography.md) |
| $2$-state latent-class tables $\mathrm{LC}_3(2)$ | 3-CNF ($\lambda, p, q, s \ge 0$) | $2$ | $0$ | $2$ | $1$ | **Putinar-SoS** & PC deg $\Omega(N)$, PC size $\exp(\Omega(N))$ | [w4_07](w4_07_pioneer_distance_geometry_algebraic_statistics_and_matroid_holography.md) |
| Rank-$3$ matroids $\mathrm{Mat}_3(K)$ & chirotopes $\mathrm{OM}_3(\mathbb{R})$ | 3-CNF ($\chi\det \ge \delta$) | $9$ | $18$ | $18$ | $1$ | **Putinar-SoS** $\Omega(N)$, PC deg $\Omega(|E|)$ | [w4_07](w4_07_pioneer_distance_geometry_algebraic_statistics_and_matroid_holography.md) |
| **Partial Nonnegative Matrix Fact. $\mathrm{PNMF}_2$** | 3-CNF ($U, V \ge 0$) | $3$ | $3$ | $6$ | $1$ | **Putinar-SoS** deg $\Omega(N)$ | **Master Thm 4 (this report)** |

---

## 2. Master Theorem 2: The Geometric–Symmetry Uncertainty Principle in ALL Fixed Dimensions $d \ge 1$

In [w4_04](w4_04_fixed_dim_brauer_cfi_pure_algebra_holography_and_logdp4.md) (Theorem 1(2)) and [w4_05](w4_05_all_odd_zero_cycles_transcendental_dp4_and_lie_holography.md) (Theorem 1(2)), we proved that smooth projective curves ($d = 1$) and surfaces ($d = 2$) carrying an action of the $\mathbb{Z}/4\mathbb{Z}$-CFI gauge group must have exponential degree $D = 2^{\Omega(n)}$ or massive kernel collapse. We now extend this **to ALL fixed dimensions $d \ge 1$ and ALL primes $p \ge 2$** via a 5-line Fujita–Khovanskii–Teissier–HMX conservation inequality that holds for **both minimal and non-minimal** varieties of general type, together with universal rank ceilings and a complete threefold ($d = 3$) stratification.

### 2.1 Statement of Master Theorem 2

**Master Theorem 2 (The All-Dimension Geometric–Symmetry Uncertainty Principle — UNCONDITIONAL).**
Let $p \ge 2$ be any prime, let $\Gamma_{\mathcal{T}} \cong (\mathbb{Z}/p^2\mathbb{Z})^r$ ($r = \frac{n}{2} + 1$) be the gauge automorphism group of a connected $2$-edge-connected bipartite $3$-regular $\mathbb{Z}/p^2\mathbb{Z}$-CFI structure $\mathcal{T}$, and let $Y \subset \mathbb{P}^N_{\mathbb{C}}$ be **any** smooth, projective, geometrically integral variety of **fixed dimension $d \ge 1$** and **projective degree $D := \deg_{\mathbb{P}^N}(Y) = H^d \ge 1$** carrying an algebraic action $\rho : \Gamma_{\mathcal{T}} \to \mathrm{Aut}(Y)$. Set $K := \ker(\rho)$, $\overline{\Gamma} := \Gamma_{\mathcal{T}} / K \hookrightarrow \mathrm{Aut}(Y)$, and let
$$r_{\mathrm{eff}} \;:=\; r_p(\overline{\Gamma}) \;=\; \dim_{\mathbb{F}_p}\bigl(\overline{\Gamma}[p]\bigr)$$
denote the effective $p$-rank (so $p^{r_{\mathrm{eff}}} \le |\overline{\Gamma}| \le p^{2 r_{\mathrm{eff}}}$, with $|\overline{\Gamma}| = p^{2r}$ when $\rho$ is faithful). Then:

1. **(Universal Birational & Geometric Rank Ceilings — All Fixed Dimensions $d \ge 1$.)**
   - *(Rationally Connected / Fano / Rational / Unirational):* There exists a constant $R_{\mathrm{RC}}(d)$ depending only on $d$ such that if $r_{\mathrm{eff}} > R_{\mathrm{RC}}(d)$, then $Y$ **cannot** be rationally connected.
   - *(Abelian Varieties):* If $r_{\mathrm{eff}} > 3d$, then $Y$ **cannot** be an abelian variety.
   - *(Hyperkähler Varieties):* If $r_{\mathrm{eff}} > 23$, then $Y$ **cannot** be a hyperkähler variety of $\mathrm{K3}^{[m]}$-type ($d = 2m$, any $m \ge 1$); if $r_{\mathrm{eff}} > 12$, then $Y$ **cannot** be of generalized Kummer type $\mathrm{Kum}_m$ ($d = 2m$, any $m \ge 2$).
   - *(All $\kappa = 0$ Surfaces, $d = 2$):* If $r_{\mathrm{eff}} > 22$, then $Y$ **cannot** be a surface of Kodaira dimension $0$ (abelian, K3, Enriques, or bielliptic).
   - *(Cohomologically Faithful Actions):* For any $Y$ on which $\overline{\Gamma}$ acts faithfully on $H^*(Y, \mathbb{Q})$ (e.g., any $\mathrm{K3}^{[m]}$-type variety or any variety with trivial cohomological kernel), $r_{\mathrm{eff}} \le \sum_{i=0}^{2d} b_i(Y)$.

2. **(Universal General-Type Volume–Degree–Symmetry Conservation Law — All $d \ge 1$, Minimal OR Non-Minimal.)**
   If $Y \subset \mathbb{P}^N_{\mathbb{C}}$ is of **general type** ($\kappa(Y) = d$, minimal or non-minimal), then its canonical volume and projective degree $D = H^d$ satisfy the universal geometric bound
   $$\mathrm{vol}(Y, K_Y) \;\le\; \frac{(K_Y \cdot H^{d-1})^d}{D^{d-1}} \;\le\; D(D - d - 2)^d \;<\; D^{d+1},$$
   and hence the **Symmetry–Degree Uncertainty Inequality**:
   $$p^{r_{\mathrm{eff}}} \;\le\; |\overline{\Gamma}| \;\le\; C(d) \cdot \mathrm{vol}(Y, K_Y) \;<\; C(d) \cdot D^{d+1} \qquad \Longrightarrow \qquad r_{\mathrm{eff}} \;<\; \frac{d + 1}{\log p} \log D \;+\; \frac{\log C(d)}{\log p},$$
   where $C(d) > 0$ is the universal Hacon–McKernan–Xu constant depending only on $d$ ($C(1) = 42$, $C(2) = 42^2$). Consequently:
   - **Exponential-Degree Wall (Faithful Actions):** Any smooth projective general-type $d$-fold $Y \subset \mathbb{P}^N_{\mathbb{C}}$ carrying a faithful $\Gamma_{\mathcal{T}}$-action must have degree
     $$D \;\ge\; C(d)^{-\frac{1}{d+1}}\, p^{\frac{2r}{d+1}} \;=\; p^{\frac{n + 2}{d + 1} - O_d(1)} \;=\; 2^{\Omega(n / (d + 1))}.$$
   - **Subexponential-Degree Kernel Collapse:** Any smooth projective general-type $d$-fold $Y \subset \mathbb{P}^N_{\mathbb{C}}$ of subexponential degree $D = 2^{o(n)}$ (in particular, polynomial degree $D = n^{O(1)}$ in arbitrarily large $\mathbb{P}^{N(n)}$) forces $r_{\mathrm{eff}} \le O_d(\log D) = o(n)$ (and bounded index $[\Gamma_{\mathcal{T}} : K] = O_d(1)$, triggering Kernel Collapse on all but $O_d(\log D)$ edges of an expander $G$ whenever $D = O(1)$).

3. **(Complete Threefold $d = 3$ Kodaira Stratification.)**
   Let $Y \subset \mathbb{P}^N_{\mathbb{C}}$ be a smooth projective threefold ($d = 3$) carrying $\overline{\Gamma}$ of $p$-rank $r_{\mathrm{eff}} > \max(R_{\mathrm{RC}}(3), 26)$. Then:
   - *$\kappa(Y) = 3$ (General Type):* $\mathrm{vol}(Y, K_Y) \ge C(3)^{-1} p^{r_{\mathrm{eff}}}$ and $D \ge C(3)^{-1/4} p^{r_{\mathrm{eff}}/4}$;
   - *$\kappa(Y) = 2$ (Elliptic Iitaka Fibration $Y \dashrightarrow Z$ over surface $Z$):* $\max\bigl(q(Z),\, K^2_{Z, \min}\bigr) = p^{\Omega(r_{\mathrm{eff}})}$;
   - *$\kappa(Y) = 1$ ($\kappa = 0$ Surface Iitaka Fibration $Y \dashrightarrow C$ over curve $C$):* $q(Y) \ge g(C) \ge \frac{p^{r_{\mathrm{eff}} - 22}}{84} + 1$;
   - *$\kappa(Y) = -\infty$ (Uniruled):* $Y$ cannot be rationally connected; its MRC fibration $Y \dashrightarrow Z$ ($\dim Z \in \{1, 2\}$, $\kappa(Z) \ge 0$) satisfies $\max\bigl(q(Z),\, K^2_{Z, \min}\bigr) = p^{\Omega(r_{\mathrm{eff}})}$;
   - *$\kappa(Y) = 0$:* $Y$ cannot be abelian ($r_{\mathrm{eff}} \le 9$); the sole remaining class is strict Calabi–Yau threefolds (whose uniform boundedness is Yau's open conjecture).

### 2.2 Proof of Master Theorem 2

#### Proof of Part (1)
- **Rationally connected:** By Prokhorov–Shramov (2016, *Jordan property for Cremona groups*, Theorem 1.8(ii)) combined with Birkar's unconditional resolution of the BAB conjecture (2021, *Singularities of linear systems and boundedness of Fano varieties*, Theorem 1.1), every finite abelian subgroup of $\mathrm{Bir}(Y)$ for any rationally connected $d$-fold $Y$ is generated by at most $R_{\mathrm{RC}}(d)$ elements. Hence $r_{\mathrm{eff}} \le R_{\mathrm{RC}}(d)$.
- **Abelian varieties:** Every $\phi \in \mathrm{Aut}(A)$ decomposes as translation plus group automorphism, yielding an exact sequence $1 \to G_{\mathrm{trans}} \to \overline{\Gamma} \to G_{\mathrm{lin}} \to 1$. Since $G_{\mathrm{trans}} \le A[p^2] \cong (\mathbb{Z}/p^2\mathbb{Z})^{2d}$ has $p$-rank $\le 2d$ and $G_{\mathrm{lin}} \hookrightarrow \mathrm{GL}(T_0 A) \cong \mathrm{GL}_d(\mathbb{C})$ is a finite abelian subgroup (hence simultaneously diagonalizable over $\mathbb{C}$, of $p$-rank $\le d$), applying $\mathrm{Hom}(-, \mathbb{F}_p)$ gives $r_{\mathrm{eff}} \le r_p(G_{\mathrm{trans}}) + r_p(G_{\mathrm{lin}}) \le 2d + d = 3d$.
- **Hyperkähler varieties:** For $\mathrm{K3}^{[m]}$-type ($m \ge 1$), $\mathrm{Aut}(Y) \to \mathrm{O}(H^2(Y, \mathbb{Z}))$ is injective (Beauville 1983, Prop. 10) with $b_2(Y) \le 23$, so $\overline{\Gamma} \hookrightarrow \mathrm{GL}_{23}(\mathbb{C})$ is diagonalizable, forcing $r_{\mathrm{eff}} \le 23$. For $\mathrm{Kum}_m$-type ($m \ge 2$), $b_2(Y) = 7$ and $\ker(\mathrm{Aut}(Y) \to \mathrm{O}(H^2(Y, \mathbb{Z}))) \cong (\mathbb{Z}/(m+1)\mathbb{Z})^4 \rtimes \mathbb{Z}/2\mathbb{Z}$ (Boissière–Nieper-Wißkirchen–Sarti 2011, Cor. 5) has $p$-rank $\le 5$, forcing $r_{\mathrm{eff}} \le 5 + 7 = 12$.
- **$\kappa = 0$ surfaces ($d = 2$):** Abelian ($r_p \le 6$), K3 ($r_p \le 22$ via Torelli on $H^2 \cong \mathbb{Z}^{22}$), Enriques (lifting to the K3 double cover gives $r_p \le 22$), bielliptic (elliptic fibration over an elliptic curve gives $r_p \le 3 + 3 = 6$).
- **Cohomologically faithful actions:** A finite abelian subgroup of $\mathrm{GL}_{\sum b_i}(\mathbb{Q}) \subset \mathrm{GL}_{\sum b_i}(\mathbb{C})$ is simultaneously diagonalizable, so $r_{\mathrm{eff}} \le \sum_{i=0}^{2d} b_i(Y)$. $\square$

#### Proof of Part (2): The 5-Line Fujita–Khovanskii–Teissier–HMX Conservation Proof
Let $Y \subset \mathbb{P}^N_{\mathbb{C}}$ be any smooth, projective, geometrically integral variety of dimension $d \ge 1$ and degree $D = H^d \ge 1$ with $K_Y$ big ($\kappa(Y) = d$).

1. **Bertini + Iterated Adjunction + Castelnuovo:** Intersecting $Y$ with $d - 1$ general hyperplanes $H_1, \dots, H_{d-1} \in |H|$ yields a smooth irreducible curve $C = Y \cap H_1 \cap \cdots \cap H_{d-1}$ of degree $\deg(C) = H^d = D$. By Castelnuovo's bound, $g(C) \le \binom{D - 1}{2}$, so $2g(C) - 2 \le D(D - 3)$. Iterated adjunction $(K_Y + (d - 1)H) \cdot H^{d-1} = 2g(C) - 2$ then yields
   $$0 \;<\; K_Y \cdot H^{d-1} \;=\; (2g(C) - 2) - (d - 1)D \;\le\; D(D - d - 2) \;<\; D^2,$$
   where $K_Y \cdot H^{d-1} > 0$ because $K_Y$ is big and $H$ is very ample (forcing $D \ge d + 3$).
2. **Fujita Approximation:** By Fujita's Approximation Theorem (Fujita 1994; Lazarsfeld, *Positivity in Algebraic Geometry II*, Theorem 11.4.4), for every $\varepsilon > 0$ there exists a birational morphism $\mu : \widetilde{Y} \to Y$ from a smooth projective $d$-fold $\widetilde{Y}$ and a decomposition $\mu^* K_Y \equiv A_\varepsilon + E_\varepsilon$ with $A_\varepsilon$ an **ample** $\mathbb{Q}$-divisor, $E_\varepsilon$ an **effective** $\mathbb{Q}$-divisor, and $A_\varepsilon^d > \mathrm{vol}(Y, K_Y) - \varepsilon$.
3. **Positivity Monotonicity:** Set $\widetilde{H} := \mu^* H$. Then $\widetilde{H}$ is nef and big with $\widetilde{H}^d = H^d = D \ge 1$. Since $E_\varepsilon$ is effective and $\widetilde{H}$ is nef, $E_\varepsilon \cdot \widetilde{H}^{d-1} \ge 0$ (by Kleiman's theorem on each component of $E_\varepsilon$). By the projection formula,
   $$A_\varepsilon \cdot \widetilde{H}^{d-1} \;\le\; (A_\varepsilon + E_\varepsilon) \cdot \widetilde{H}^{d-1} \;=\; \mu^* K_Y \cdot (\mu^* H)^{d-1} \;=\; K_Y \cdot H^{d-1}.$$
4. **Khovanskii–Teissier Log-Concavity:** Since $A_\varepsilon$ and $\widetilde{H}$ are nef $\mathbb{Q}$-divisors on $\widetilde{Y}$, the sequence $s_k := A_\varepsilon^k \cdot \widetilde{H}^{d-k}$ ($0 \le k \le d$, all $> 0$) is log-concave ($s_k^2 \ge s_{k-1} s_{k+1}$; Lazarsfeld, *Positivity I*, Theorem 1.6.1). Concavity of $k \mapsto \log s_k$ at $1 = \frac{d-1}{d}\cdot 0 + \frac{1}{d}\cdot d$ yields $\log s_1 \ge \frac{d-1}{d}\log s_0 + \frac{1}{d}\log s_d$, i.e.,
   $$A_\varepsilon^d \;\le\; \frac{(A_\varepsilon \cdot \widetilde{H}^{d-1})^d}{(\widetilde{H}^d)^{d-1}} \;\le\; \frac{(K_Y \cdot H^{d-1})^d}{D^{d-1}} \;\le\; \frac{D^d (D - d - 2)^d}{D^{d-1}} \;=\; D(D - d - 2)^d \;<\; D^{d+1}.$$
   Letting $\varepsilon \to 0^+$ gives $\mathrm{vol}(Y, K_Y) \le D(D - d - 2)^d < D^{d+1}$.
5. **Hacon–McKernan–Xu:** By Hacon–McKernan–Xu (2013, *ACC for log canonical thresholds*, Corollary 1.4), $|\mathrm{Aut}(Y)| \le C(d)\cdot \mathrm{vol}(Y, K_Y)$. Therefore
   $$p^{r_{\mathrm{eff}}} \;\le\; |\overline{\Gamma}| \;\le\; |\mathrm{Aut}(Y)| \;\le\; C(d)\cdot \mathrm{vol}(Y, K_Y) \;<\; C(d)\cdot D^{d+1}.$$
   Taking logarithms yields $r_{\mathrm{eff}} < \frac{d+1}{\log p}\log D + \frac{\log C(d)}{\log p}$; for faithful actions ($|\overline{\Gamma}| = p^{2r}$), $D \ge C(d)^{-1/(d+1)} p^{2r/(d+1)} = 2^{\Omega(n/(d+1))}$; and for $D = O(1)$, $[\Gamma_{\mathcal{T}} : K] = |\overline{\Gamma}| \le C(d) D^{d+1} = O_d(1)$, triggering Kernel Collapse (Theorem 1(3) of [w4_04](w4_04_fixed_dim_brauer_cfi_pure_algebra_holography_and_logdp4.md)). $\square$

#### Proof of Part (3): Complete Threefold ($d = 3$) Stratification
Note that for all primes $p \ge 2$: any finite abelian $p$-subgroup of $\mathrm{PGL}_2(\mathbb{C})$ has $p$-rank $\le 2$; of $\mathrm{Aut}(E)$ ($E$ elliptic) has $p$-rank $\le 3$; of $\mathrm{Cr}_2(\mathbb{C})$ has $p$-rank $\le 4$ (Beauville 2007, Theorem 1.2: $r_2 = 4, r_3 = 3, r_p = 2$ for $p \ge 5$); and of $\mathrm{Bir}(F)$ for any $\kappa = 0$ surface $F$ has $p$-rank $\le 22$.
- **$\kappa(Y) = 3$:** Immediate from Part (2).
- **$\kappa(Y) = 2$:** $\mathrm{Aut}(Y)$ preserves the Iitaka fibration $\phi : Y \dashrightarrow Z$ ($\dim Z = 2$, general fiber $F$ a smooth elliptic curve), giving $1 \to K_F \to \overline{\Gamma} \to \overline{\Gamma}_Z \to 1$ with $K_F \hookrightarrow \mathrm{Aut}(F)$ ($r_p(K_F) \le 3$) and $\overline{\Gamma}_Z \hookrightarrow \mathrm{Bir}(Z)$ of $p$-rank $\ge r_{\mathrm{eff}} - 3 > 22$. Passing to a $\overline{\Gamma}_Z$-equivariant smooth model of $Z$ (and applying the $d = 2$ Enriques–Kodaira + Beauville + Hurwitz + Xiao argument of [w4_04](w4_04_fixed_dim_brauer_cfi_pure_algebra_holography_and_logdp4.md) uniformly for all primes $p$) forces $\max(q(Z), K^2_{Z, \min}) = p^{\Omega(r_{\mathrm{eff}})}$.
- **$\kappa(Y) = 1$:** The Iitaka fibration $\phi : Y \dashrightarrow C$ ($\dim C = 1$) has general fiber $F$ a smooth $\kappa = 0$ surface, so $r_p(K_F) \le 22$. Hence $\overline{\Gamma}_C \hookrightarrow \mathrm{Aut}(C)$ has $p$-rank $\ge r_{\mathrm{eff}} - 22 \ge 4$, so Hurwitz yields $q(Y) \ge g(C) \ge \frac{p^{r_{\mathrm{eff}} - 22}}{84} + 1$.
- **$\kappa(Y) = -\infty$:** Since $r_{\mathrm{eff}} > R_{\mathrm{RC}}(3)$, $Y$ is not rationally connected; its maximally rationally connected (MRC) fibration $Y \dashrightarrow Z$ (preserved by $\mathrm{Bir}(Y)$) has non-uniruled base $Z$ of dimension $1$ or $2$ (Graber–Harris–Starr) and rationally connected general fiber $F$ of dimension $2$ or $1$ ($r_p(K_F) \le 4$ by Beauville). Hence $\overline{\Gamma}_Z \hookrightarrow \mathrm{Bir}(Z)$ has $p$-rank $\ge r_{\mathrm{eff}} - 4 > 22$, forcing $\max(q(Z), K^2_{Z, \min}) = p^{\Omega(r_{\mathrm{eff}})}$.
- **$\kappa(Y) = 0$:** Abelian $3$-folds are blocked by $r_{\mathrm{eff}} \le 9$. $\square$

---

## 3. Master Theorem 3: The Four-Axis Width–Symmetry–Proof Conservation Law

We now unify the treewidth-dependent symmetry gaps across finite model theory, bounded arithmetic, symmetric circuits, and symmetric LP/SDP extended formulations into a single **Four-Axis Conservation Law**.

### 3.1 Statement and Proof of Master Theorem 3

**Master Theorem 3 (Four-Axis Width–Symmetry–Proof Conservation Law — UNCONDITIONAL).**
Let $p \ge 2$ be any prime, and let $\{G_n\}$ be any family of connected $2$-edge-connected bipartite $3$-regular graphs on $n$ vertices with treewidth $w_n := \mathrm{tw}(G_n)$. Let $\mathcal{L}$ be **any** decision problem admitting a width-$a$ ($a = O(1)$) origin-free, automorphism-preserving $\mathrm{FO}$-interpretation $\Psi : \mathcal{T}(G_n, \mathbb{Z}/p^2\mathbb{Z}; b) \mapsto I_{\mathcal{T}}$ (of size $N = n^{O(1)}$) such that $I_{\mathcal{T}} \in \mathcal{L} \iff \mathcal{T} \in \mathrm{SOLV}_{p^2}$. Then on the image family $\{I_{\mathcal{T}}\}$, all four complexity axes are **simultaneously governed by the single conservation parameter $w_n$**:

1. **(Asymmetric Tractability & $S^1_2$ Proof Feasibility):**
   $\mathcal{L}$ on $\{I_{\mathcal{T}}\}$ is decidable in deterministic polynomial time $N^{O(1)}$, and both YES-instances and NO-instances admit **polynomial-size $S^1_2$-formalizable (hence Extended Frege) proofs**.
2. **(Weisfeiler–Leman / Finite-Variable Logic Pebble-Width Conservation):**
   No $C^k_{\infty\omega}$ sentence—and hence no $k$-WL test, $k$-higher-order GNN, or $k$-pebble $\mathrm{IFP+R}$ / $\mathrm{FPC}$ formula—can decide $\mathcal{L}$ on $\{I_{\mathcal{T}}\}$ for $k < \frac{1}{3a} w_n$. Thus $\mathrm{Width}_{\mathrm{WL/IFP+R}}(\mathcal{L}) = \Omega(w_n)$.
3. **(Symmetric Circuit & Symmetric LP/SDP Lift Size Conservation):**
   Every family of $\mathrm{Aut}(I_{\mathcal{T}})$-symmetric Boolean, threshold, or arithmetic circuits—and every symmetric LP or SDP extended formulation—deciding $\mathcal{L}$ on $\{I_{\mathcal{T}}\}$ requires size $2^{\Omega(w_n)}$.
4. **(Sharp Collapse at Bounded Treewidth $w_n = O(1)$):**
   Conversely, whenever $w_n = O(1)$, **all four axes collapse simultaneously**: $\mathrm{SOLV}_{p^2}$ on $\{G_n\}$ is definable in $C^{O(w_n)}_{\infty\omega}$ (hence in $\mathrm{IFP+R}$ and $O(w_n)$-WL) and decidable by polynomial-size symmetric circuits.

*Immediate Instantiations:* Taking $\{G_n\}$ to be $3$-regular expanders ($w_n = \Theta(n)$) or $w_n \times (n/w_n)$ brick graphs (any prescribed $1 \le w_n \le \Theta(n)$), Master Theorem 3 applies simultaneously to:
- **Arithmetic Geometry ([w4_06](w4_06_prime_power_zero_cycles_nonsplit_dp4_and_five_tier_lie_holography.md)):** $Y_{\mathcal{T}}^{(p)}(\mathbb{Q}) \neq \emptyset \iff p \nmid I(Y_{\mathcal{T}}^{(p)}) \iff Y_{\mathcal{T}}^{(p)}(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}} \neq \emptyset$ on smooth projective varieties over $\mathbb{Q}$;
- **Algebraic Topology ([w5_01](w5_01_transcendent_algorithmic_gromov_h_principle.md)):** Flat $\mathbb{Z}/p^2\mathbb{Z}$-gerbe trivialization on finite $3$-complexes and flat $\mathbb{Z}/p^2\mathbb{Z}$-bundle extension on $2$-complexes;
- **All Ten Holographic Algebraic Domains** of Section 1.4 (with $p = 2$).

#### Proof of Master Theorem 3
1. **Asymmetric time & $S^1_2$:** Given $I_{\mathcal{T}}$, recovering the bipartition $V_+ \sqcup V_-$ and solving the linear system $\sum_{e \ni v} x_e \equiv b_v \pmod{p^2}$ by Gaussian elimination over $\mathbb{Z}/p^2\mathbb{Z}$ runs in $O(n^3)$ time. On YES-instances, the explicit assignment $x \in (\mathbb{Z}/p^2\mathbb{Z})^E$ is an $O(n)$-bit witness; on NO-instances, the alternating sum $\sum_{v \in V_+} (\sum_{e \ni v} x_e - b_v) - \sum_{v \in V_-} (\sum_{e \ni v} x_e - b_v) \equiv \sum_{v \in V_-} b_v - \sum_{v \in V_+} b_v \not\equiv 0 \pmod{p^2}$ is a linear dual refutation verifiable in $S^1_2$ (and $O(N)$-size Frege).
2. **Pebble-width $\Omega(w_n)$:** By Seymour–Thomas (1993), on any graph $G_n$ of treewidth $w_n$, the robber has a winning strategy against $\lfloor w_n / 3 \rfloor$ cops in the Cops-and-Robber game. By the CFI bijective-pebble game theorem (Cai–Fürer–Immerman 1992; Grädel–Pakusa 2019; Lichter 2023), $\mathcal{T}_0 = \mathcal{T}(G_n, \mathbb{Z}/p^2\mathbb{Z}; 0)$ and $\mathcal{T}_1 = \mathcal{T}(G_n, \mathbb{Z}/p^2\mathbb{Z}; b)$ ($\sum b_v \not\equiv 0 \pmod{p^2}$) satisfy $\mathcal{T}_0 \equiv_{C^{\lfloor w_n / 3 \rfloor}_{\infty\omega}} \mathcal{T}_1$. Because a width-$a$ $\mathrm{FO}$-interpretation $\Psi$ pulls back any $C^k_{\infty\omega}$ sentence on $I_{\mathcal{T}}$ to a $C^{ak}_{\infty\omega}$ sentence on $\mathcal{T}$, we have $\Psi(\mathcal{T}_0) \equiv_{C^k_{\infty\omega}} \Psi(\mathcal{T}_1)$ for all $k < w_n / (3a)$.
3. **Symmetric circuits & LP/SDP lifts $2^{\Omega(w_n)}$:** By the support theorem for $\Gamma_{\mathcal{T}}$-symmetric circuits (Anderson–Dawar 2017; Dawar–Wilsenach 2020; Lichter 2023) and symmetric LP/SDP extended formulations (Chan–Lee–Raghavendra–Steurer 2016; Atserias–Dawar 2019), any symmetric circuit or LP/SDP lift of size $S = 2^{o(w_n)}$ has stabilizer index $\le S$ at every gate, hence support size $O(\log S) = o(w_n)$ on $\mathcal{T}$, and therefore compiles into a $C^{o(w_n)}_{\infty\omega}$ formula separating $\mathcal{T}_0$ from $\mathcal{T}_1$—contradicting (2).
4. **Collapse at $w_n = O(1)$:** On graphs of treewidth $w_n = O(1)$, dynamic programming over a tree decomposition of width $w_n$ expresses $\sum_{v \in V} b_v \equiv 0 \pmod{p^2}$ via $O(w_n)$-variable counting formulas in $C^{O(w_n)}_{\infty\omega}$ (hence in $\mathrm{IFP+R}$ and polynomial-size symmetric circuits). $\square$

---

## 4. Master Theorem 4: Pioneer Application — Complete Holographic Phase Transition for Partial Nonnegative Matrix Factorization ($\mathrm{PNMF}_1 \to \mathrm{PNMF}_2$)

As a crisp demonstration of Master Theorem 1 in action, we resolve the exact complexity, Putinar-SoS proof complexity, and symmetry barrier of **Partial Nonnegative Matrix Factorization ($\mathrm{PNMF}_k$)**—the fundamental nonnegative counterpart to $B_2(K)$ ([w1_02](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md), [w4_03](w4_03_full_brauer_cfi_b2_holography_and_del_pezzo.md)) and matrix counterpart to $\mathrm{LC}_3(k)$ ([w4_07](w4_07_pioneer_distance_geometry_algebraic_statistics_and_matroid_holography.md)).

### 4.1 Problem Formulation

Given a partial nonnegative rational matrix $M : \Omega \to \mathbb{Q}_{\ge 0}$ ($\Omega \subseteq [m] \times [n]$), **$\mathrm{PNMF}_k$** asks whether there exist nonnegative factor matrices $U \in \mathbb{R}_{\ge 0}^{m \times k}$ and $V \in \mathbb{R}_{\ge 0}^{n \times k}$ such that
$$(U V^T)_{i j} \;=\; \sum_{r=1}^k U_{i r} V_{j r} \;=\; M_{i j} \qquad \forall (i, j) \in \Omega.$$
Its canonical semialgebraic system $\mathcal{P}_{\mathrm{PNMF}_k}(M) = (\mathcal{F}_{\mathrm{PNMF}_k}, \mathcal{H}_{\mathrm{PNMF}_k})$ in $N = k(m + n)$ variables consists of the quadratic equalities $\sum_{r=1}^k U_{i r} V_{j r} - M_{i j} = 0$ ($(i, j) \in \Omega$) and the nonnegativity inequalities $U_{i r} \ge 0$, $V_{j r} \ge 0$.

### 4.2 Statement of Master Theorem 4

**Master Theorem 4 (Complete Holographic Phase Transition for $\mathrm{PNMF}_1 \to \mathrm{PNMF}_2$ — UNCONDITIONAL).**

1. **($k = 1$, Rank-$1$ Nonnegative Completion — Tractable & $\mathrm{IFP+R}$-Definable.)**
   $\mathrm{PNMF}_1 \in \mathsf{P} \cap \mathrm{IFP+R}$: nonnegativity eliminates sign-$3$-XOR obstructions, and realizability reduces to a monotone zero-propagation check coupled with multiplicative cycle consistency over $\mathbb{Q}_{>0}$ (linear algebra over $\mathbb{Q}$ in prime-factor exponents).
2. **($k = 2$, Rank-$2$ Nonnegative Completion — $\exists\mathbb{R}$-Complete, $\Omega(N)$ Putinar-SoS, $\notin \mathrm{IFP+R}$, $2^{\Omega(n)}$ Symmetric Lifts.)**
   Already at rank $k = 2$:
   - **($\exists\mathbb{R}$-Completeness):** $\mathrm{PNMF}_2$ is unconditionally **$\exists\mathbb{R}$-complete**.
   - **(Full Putinar-SoS / Lasserre Lower Bound via Master Theorem 1):** Using **only** specified entries in **$\{0, 1, 2, 4, 5\}$**, every sparse unsatisfiable $3$-CNF $\varphi$ compiles in linear time into a $\mathrm{PNMF}_2$ instance $M_\varphi$ on $N = O(n)$ variables admitting a $(3, 3, 6)$-bounded Putinar pull-back to $\mathcal{P}_\varphi$, proving
     $$\deg_{\mathrm{SoS}}^{\mathrm{Putinar}}\bigl(\mathcal{P}_{\mathrm{PNMF}_2}(M_\varphi)\bigr) \;\ge\; \frac{1}{3}\bigl(\deg_{\mathrm{SoS}}(\mathcal{P}_\varphi) - 6\bigr) \;=\; \Omega(N).$$
   - **(Symmetry, WL, and Symmetric Lift Barrier):** $\mathrm{PNMF}_2$ (with entries in $\{0, 1, 2, 4, 5\}$) admits an origin-free, automorphism-preserving $\mathrm{FO}$-interpretation from $\mathbb{Z}/4\mathbb{Z}$-CFI, proving **$\mathrm{PNMF}_2 \notin \mathrm{IFP+R}$**, failure of $o(n)$-WL, and **$2^{\Omega(n)}$ symmetric circuits and symmetric LP/SDP lifts**.

### 4.3 Proof of Master Theorem 4

#### Proof of Part (1) ($k = 1$)
Let $\Omega_+ := \{(i, j) \in \Omega : M_{ij} > 0\}$. Every row $i$ and column $j$ incident to $\Omega_+$ must have $u_i > 0, v_j > 0$. If any $(i, j) \in \Omega$ with $M_{ij} = 0$ connects an $\Omega_+$-incident row $i$ to an $\Omega_+$-incident column $j$, the instance is UNSAT; otherwise setting $u_i = 0$ (resp. $v_j = 0$) for all non-incident indices satisfies all zero entries. On $\Omega_+$, $u_i v_j = M_{ij} > 0$ is solvable in $\mathbb{R}_{>0}$ iff every cycle in the bipartite graph $\Omega_+$ has alternating ratio product $1$, i.e. iff the linear system $\alpha_i + \beta_j = v_q(M_{ij})$ is consistent over $\mathbb{Q}$ for every prime $q$ dividing any numerator/denominator of $M_{ij}$—decidable in $\mathsf{P} \cap \mathrm{IFP+R}$. $\square$

#### Proof of Part (2) ($k = 2$)
**Step 1 (Nonnegative Frame & Division-Plus-One Gates):**
Pin the $2 \times 2$ identity submatrix $I_2$ on basis rows $e_1, e_2$ and basis columns $f_1, f_2$ ($e_1 \cdot f_1 = e_2 \cdot f_2 = 1$, $e_1 \cdot f_2 = e_2 \cdot f_1 = 0$). Because all coordinates are $\ge 0$, $e_1 \cdot f_2 = 0$ forces $e_1$ and $f_2$ to have disjoint supports; up to the unique symmetry of $\mathbb{R}_{\ge 0}^2$ (swapping coordinates $1 \leftrightarrow 2$ and diagonal rescaling $\mathrm{diag}(\lambda_1, \lambda_2)$ with $\lambda_1, \lambda_2 > 0$), we may fix
$$e_1 = (1, 0), \quad e_2 = (0, 1), \quad f_1 = (1, 0), \quad f_2 = (0, 1),$$
and pin constant rows $u_{\mathbf{1}} = (1, 1)$, $u_{2, 1} = (2, 1)$, $R_1 = (1, 1)$ and column $c_{\mathbf{1}} = (1, 1)$ via their dot products with $f_1, f_2, e_1, e_2$.

Represent any scalar variable $x \in (0, 5)$ by a row $R_x = (x, 1)$ (enforced by $R_x \cdot f_2 = 1$). Given $R_b = (b, 1)$ ($b > 0$) and $R_c = (c, 1)$ ($0 < c < 5$):
- *Inversion wire:* Column $I_b = (b^{-1}, 0)$ ($e_2 \cdot I_b = 0,\; R_b \cdot I_b = 1$) and row $U_b = (b, 0)$ ($U_b \cdot f_2 = 0,\; U_b \cdot I_b = 1$).
- *Shift-inversion wire:* Column $\bar{C}_c = (1, 5 - c)$ ($e_1 \cdot \bar{C}_c = 1,\; R_c \cdot \bar{C}_c = 5$) and row $J_c = (0, (5 - c)^{-1})$ ($J_c \cdot f_1 = 0,\; J_c \cdot \bar{C}_c = 1$).
- *Assembly column:* Column $M_{b, c} = (b^{-1}, 5 - c)$ ($U_b \cdot M_{b, c} = 1,\; J_c \cdot M_{b, c} = 1$).
- **Exact Division Gate ($a / b = c$):** $R_a \cdot M_{b, c} = 5 \iff a/b + (5 - c) = 5 \iff a/b = c$.
- **Exact Division-Plus-One Gate ($a / b + 1 = c$):** $R_a \cdot M_{b, c} = 4 \iff a/b + (5 - c) = 4 \iff a/b + 1 = c$.

**Step 2 ($\exists\mathbb{R}$-Completeness):**
Every real polynomial system reduces in polynomial time to a system of multiplication and addition gates on $(1, 1 + \varepsilon)$ (for small $\varepsilon = 1/10$). On $(1, 1 + \varepsilon)$, all intermediate values stay in $(1/2, 4) \subset (0, 5)$:
- *Inversion:* $b_{\mathrm{inv}} = 1 / b$ via $R_1 \cdot M_{b, b_{\mathrm{inv}}} = 5$;
- *Multiplication:* $a \cdot b = c$ via $R_a \cdot M_{b_{\mathrm{inv}}, c} = 5$;
- *Addition:* $a + b = c \iff (a / b + 1) \cdot b = c$, realized in two gates by $t := a / b + 1$ ($R_a \cdot M_{b, t} = 4$) followed by $c := t \cdot b$.
All coordinates are strictly positive, proving $\mathrm{PNMF}_2$ is $\exists\mathbb{R}$-complete.

**Step 3 (Exact Putinar-SoS Lower Bound via Master Theorem 1):**
Given a sparse $3$-CNF $\varphi$ on $n$ variables and $m = O(n)$ clauses ($\mathcal{P}_\varphi = \{x_i^2 - x_i,\; \ell_{r,1} \ell_{r,2} \ell_{r,3}\}$):
1. *Booleanity & Negation ($x_i \in \{0, 1\}$):* Create row $R_{x_i} = (x_i, 1 - x_i)$ ($R_{x_i} \cdot c_{\mathbf{1}} = 1$), column $C_{x_i} = (1 - x_i, x_i)$ ($u_{\mathbf{1}} \cdot C_{x_i} = 1$), and impose **$R_{x_i} \cdot C_{x_i} = 0$** (forcing $x_i \in \{0, 1\}$!). Create complement row $R_{\bar{x}_i} = (1 - x_i, x_i)$ ($R_{\bar{x}_i} \cdot c_{\mathbf{1}} = 1,\; R_{\bar{x}_i} \cdot C_{x_i} = 1$).
2. *Positive Lift ($S_{\ell} = (1 + \ell, 1) \in \{(1, 1), (2, 1)\}$):* For each literal $\ell \in \{x_i, \bar{x}_i\}$, create column $K_\ell = (\ell, 2(1 - \ell))$ via $u_{2, 1} \cdot K_\ell = 2$ and $R_{\bar{\ell}} \cdot K_\ell = 0$, and row $S_\ell = (1 + \ell, 1)$ via $S_\ell \cdot f_2 = 1$, $S_\ell \cdot C_\ell = 1$, and $S_\ell \cdot K_\ell = 2$.
3. *Clause Gadget ($\ell_1 \ell_2 \ell_3 = 0 \iff (1 + \ell_1)(1 + \ell_2)(1 + \ell_3) + s_r = 4,\; s_r \ge 0$):*
   - Compute $q_2 = (1 + \ell_2)^{-1} = 1 - \frac{1}{2}\ell_2$ and $q_3 = (1 + \ell_3)^{-1} = 1 - \frac{1}{2}\ell_3$ via the inversion gate $R_1 \cdot M_{1+\ell_j, q_j} = 5$.
   - Compute $w_r = (1 + \ell_1)(1 + \ell_2) \in \{1, 2, 4\}$ via $R_{1+\ell_1} \cdot M_{q_2, w_r} = 5$.
   - Create column $Q_{\ell_3, s_r} = (1 + \ell_3, s_r)$ via $U_{q_3} \cdot Q_{\ell_3, s_r} = 1$ (leaving $s_r \ge 0$ free!) and impose **$R_{w_r} \cdot Q_{\ell_3, s_r} = 4$**!
   All specified entries of $M_\varphi$ lie in $\{0, 1, 2, 4, 5\}$.
4. *Soundness:* On any nonnegative realization, $x_i \in \{0, 1\}$ and $w_r(1 + \ell_3) + s_r = 4$ with $s_r \ge 0$. If $\ell_1 = \ell_2 = \ell_3 = 1$, then $(1 + \ell_1)(1 + \ell_2)(1 + \ell_3) = 8 > 4$, contradicting $s_r \ge 0$; hence $\ell_1 \ell_2 \ell_3 = 0$.
5. *Bounded Putinar Pull-Back $\sigma$ ($\Delta_\sigma = 3, \kappa_{\mathrm{eq}} = 3, \kappa_{\mathrm{ineq}} = 6$):*
   Define $\sigma$ by sending each coordinate to its exact multilinear polynomial in $\mathbf{x}$: $x_i, 1 - x_i$ (deg $1$), $1 + \ell$ (deg $1$), $q_j = 1 - \frac{1}{2}\ell_j$ (deg $1$), $(5 - q_j)^{-1} = \frac{1}{4} - \frac{1}{36}\ell_j$ (deg $1$), $w_r = (1 + \ell_1)(1 + \ell_2)$ (deg $2$), $(5 - w_r)^{-1}$ (deg $2$), and $s_r = 4 - (1 + \ell_1)(1 + \ell_2)(1 + \ell_3)$ (deg $3$). Direct symbolic verification (SymPy) confirms:
   - Every equality generator pulls back to $0$ identically or into $\langle x_i^2 - x_i \rangle$ in degree $\le 4$ ($\kappa_{\mathrm{eq}} \le 3$);
   - Every nonnegativity inequality $U_{ir}, V_{jr} \ge 0$ other than $s_r \ge 0$ is strictly nonnegative on $\{0, 1\}^2$ (depending on $\le 2$ variables), hence equals an exact square $R(\mathbf{x})^2$ modulo $\langle x_i^2 - x_i \rangle$ of degree $\le 4$;
   - For $s_r \ge 0$, we have the **exact symbolically verified Putinar identity**:
     $$s_r + 4 \ell_1 \ell_2 \ell_3 \;\equiv\; \Bigl(\sqrt{3}(1 - \ell_1)(1 - \ell_2)(1 - \ell_3) + \sqrt{2}\bigl[\ell_1(1 - \ell_2)(1 - \ell_3) + (1 - \ell_1)\ell_2(1 - \ell_3) + (1 - \ell_1)(1 - \ell_2)\ell_3\bigr]\Bigr)^2 \pmod{\langle x_i^2 - x_i \rangle}$$
     (degree $6$, giving $\kappa_{\mathrm{ineq}} \le 6$).
   Applying **Master Theorem 1(1)** yields $\deg_{\mathrm{SoS}}^{\mathrm{Putinar}}(\mathcal{P}_{\mathrm{PNMF}_2}(M_\varphi)) \ge \frac{1}{3}(\deg_{\mathrm{SoS}}(\mathcal{P}_\varphi) - 6) = \Omega(N)$!

**Step 4 (Symmetry, WL, and Symmetric Lift Barrier):**
Compiling the automorphism-invariant Boolean $\mathbb{Z}/4\mathbb{Z}$-CFI system of [w4_01](w4_01_computational_holography_symmetry_weihrauch_pc.md) (replicating each unordered $k$-clause across all $k! \le 24$ orderings, all attached symmetrically to the fixed $2 \times 2$ frame $I_2$) into the $\mathrm{PNMF}_2$ $3$-CNF gadget of Step 3 is an origin-free, automorphism-preserving $\mathrm{FO}$-interpretation with entries in $\{0, 1, 2, 4, 5\}$. By **Master Theorem 3**, $\mathrm{PNMF}_2 \notin \mathrm{IFP+R}$, fails $o(n)$-WL, and requires $2^{\Omega(n)}$ symmetric circuits and symmetric LP/SDP lifts. $\square$

---

## 5. Cross-Pillar Synthesis: The Four Currencies of Mathematical Rigidity

Our Quantitative Conservation Laws (Pillar 2) fit directly alongside the Algorithmic Gromov $h$-Principle (Pillar 1, [w5_01](w5_01_transcendent_algorithmic_gromov_h_principle.md)), Ind-Scheme Witness Trapping ([w3_01](w3_01_base_sensitivity_vs_geometric_immunity.md)), and Analytic Defect Energy (Pillar 5, [w2_08](w2_08_pure_math_sobolev_lavrentiev_brockett_and_padic_selection.md)) as four faces of a single conservation principle:

| Compression / Base-Change Channel | Lost Obstruction | Conserved Quantitative Currency | Exact Conservation Inequality | Reference |
| :--- | :--- | :--- | :--- | :--- |
| $\mathbb{Q} \to \mathbb{C}$ / $\mathbb{R}$ (decidable base change) | $\Sigma^0_1$ undecidability | Proof-complexity degree & size | $\Delta_\sigma \deg_{\mathrm{PC/SoS}}(\mathcal{P}_{\mathrm{tgt}}) + \kappa \ge \deg_{\mathrm{PC/SoS}}(\mathcal{P}_{\mathrm{src}})$ | **Master Thm 1** |
| $\dim \Theta(n) \to$ fixed dim $d$ (birational compression) | Ambient dimension | Projective degree $D$ & canonical volume $\mathrm{vol}(K_Y)$ | $r_{\mathrm{eff}} \le \frac{d+1}{\log p}\log D + O_d(1) \implies D \ge 2^{\Omega(n/(d+1))}$ | **Master Thm 2** |
| Global symmetry $\Gamma_{\mathcal{T}}$ vs. treewidth $w_n$ | Asymmetric hardness ($\in \mathsf{P}$) | WL/$\mathrm{IFP+R}$ width & symmetric circuit/lift size | $\mathrm{Width}_{\mathrm{WL}} = \Omega(w_n),\; \log \mathrm{Size}_{\mathrm{sym}} = \Omega(w_n)$ | **Master Thm 3** |
| Witness-functor ind-scheme $\varinjlim_d \mathcal{W}_{w,d}$ | Finite-type $\mathrm{ACF}$-collapse | Minimal witness degree $\delta(w)$ over $\overline{\mathbb{Q}}$ | $\delta(w) > f(|w|)$ for every computable $f$ | [w3_01](w3_01_base_sensitivity_vs_geometric_immunity.md) Thm 2 |
| Topological $\pi_1$-obstruction $\to W^{1,2}(B^d)$ | Discontinuous $W^{1,1}$ collapse | Local Dirichlet energy / BMO oscillation | $\int_{B_\delta} |\nabla u|^2 \ge c > 0$ | [w2_08](w2_08_pure_math_sobolev_lavrentiev_brockett_and_padic_selection.md) Thm 2.1 |

---

## 6. Adversarial Self-Audit & Kill Log

Every theorem in this monograph was subjected to adversarial stress-testing before inclusion. Five flawed drafts were caught, killed, and replaced:

- **K1 (KILLED — Unconditional IPS Monomial-Size Lower Bound for Arbitrary Non-Boolean Polynomial Systems):**
  *Draft:* Claimed $\log \mathrm{size}_{\mathrm{PC}}(\mathcal{F}_{\mathrm{tgt}}) \ge \Omega((\deg_{\mathrm{PC}}(\mathcal{F}_{\mathrm{src}})/\Delta_\sigma)^2 / N_{\mathrm{tgt}})$ for *every* bounded pull-back $\sigma : K[\mathbf{y}] \to K[\mathbf{x}]$.
  *Fatal flaw:* Impagliazzo–Pudlák–Sgall (1999, Theorem 6.2) requires explicit Boolean axioms $z_j^2 - z_j = 0$ (or twin variables in PCR) so that setting $z_j = 0$ kills high-degree monomials while deriving $1 - z_j$ allows substituting $z_j \leftarrow 1$ without degree blowup. If $\sigma(y_j)$ takes $\ge 3$ values (or $2$ nonzero values $\{a_j, b_j\}$ with $0 \notin \{a_j, b_j\}$), naive restriction or affine shifting can blow up monomial count by $2^k$.
  *Repair:* Isolated the exact **Zero-Anchored Binary Pull-Back** condition ($\sigma(y_j) = c_j$ or $\sigma(y_j)(\{0,1\}^n) \subseteq \{0, c_j\}$), under which constant substitution ($y_j \leftarrow c_j$) and rescaling ($z_j = y_j / c_j$) preserve monomial count $1$-to-$1$, enabling IPS Theorem 6.2 with 100% rigor.

- **K2 (KILLED — Erroneous Non-Faithful Order Formula $|\Gamma_{\mathcal{T}} / K| = p^{2(r - \mathrm{rank}_p(K))}$):**
  *Draft:* Defined $r_{\mathrm{eff}} := r - \mathrm{rank}_p(K)$ and wrote $|\Gamma_{\mathcal{T}} / K| \ge p^{2 r_{\mathrm{eff}}}$ for arbitrary $K \le (\mathbb{Z}/p^2\mathbb{Z})^r$.
  *Fatal flaw:* Taking $K = p \Gamma_{\mathcal{T}} \cong (\mathbb{Z}/p\mathbb{Z})^r$ gives $\mathrm{rank}_p(K) = r$ (so $r - \mathrm{rank}_p(K) = 0$) even though $\Gamma_{\mathcal{T}} / K \cong (\mathbb{Z}/p\mathbb{Z})^r$ has order $p^r$ and $p$-rank $r$!
  *Repair:* Defined $r_{\mathrm{eff}} := r_p(\Gamma_{\mathcal{T}} / K) = \dim_{\mathbb{F}_p}((\Gamma_{\mathcal{T}} / K)[p])$ directly, giving the exact two-sided bound $p^{r_{\mathrm{eff}}} \le |\Gamma_{\mathcal{T}} / K| \le p^{2 r_{\mathrm{eff}}}$ (and $|\Gamma_{\mathcal{T}}| = p^{2r}$ when faithful).

- **K3 (KILLED — Unconditional $d$-Only Rank Ceiling for Strict Calabi–Yau $d$-Folds, $d \ge 3$):**
  *Draft:* Claimed a uniform $d$-only ceiling $r_{\mathrm{eff}} \le R_{\mathrm{CY}}(d)$ for all strict Calabi–Yau $d$-folds ($d \ge 3$).
  *Fatal flaw:* Uniform boundedness of strict Calabi–Yau $3$-folds is Yau's famous open conjecture, and faithfulness of $\mathrm{Aut}(Y) \to \mathrm{GL}(H^*(Y, \mathbb{Q}))$ is not known uniformly across all strict CY $d$-folds.
  *Repair:* Restricted Part (1) of Master Theorem 2 to **100% unconditional** ceilings (rationally connected via Prokhorov–Shramov + Birkar, abelian $\le 3d$, $\mathrm{K3}^{[m]} \le 23$, $\mathrm{Kum}_m \le 12$, all $\kappa = 0$ surfaces $\le 22$, and cohomologically faithful actions $\le \sum b_i(Y)$), and explicitly isolated strict CY $3$-folds in Part (3).

- **K4 (KILLED — Naive Pure Unit-Distance $\mathbb{R}^2$ Gadget Without $\neq$):**
  *Draft:* Attempted to build rigid $\ell^2 = 3$ bars in pure $\mathrm{UDG}_2$ (allowing vertices to coincide, no $\neq$) by gluing two unit equilateral triangles along an edge.
  *Fatal flaw:* Two glued equilateral triangles fold flat ($C = D$), and in fact every $3$-colorable graph has a trivial unit-distance realization onto a single equilateral triangle.
  *Repair:* Pivoted Master Theorem 4 to **Partial Nonnegative Matrix Factorization ($\mathrm{PNMF}_1 \to \mathrm{PNMF}_2$)**, where $I_2$ is rigidly pinned up to $\mathrm{GL}_2(\mathbb{R}_{\ge 0})$ without any $\neq$ constraints.

- **K5 (KILLED — Pure-Equality PC Claim on the Slack-Only $\mathrm{PNMF}_2$ Clause):**
  *Draft:* Claimed $\deg_{\mathrm{PC}} = \Omega(N)$ on the slack-only $\mathrm{PNMF}_2$ system $w_r(1 + \ell_3) + s_r = 4$ without nonnegativity.
  *Fatal flaw:* Ignoring $s_r \ge 0$, setting $s_r = -4$ satisfies the equality over $\mathbb{C}$ even when $\ell_1 = \ell_2 = \ell_3 = 1$, so the pure equality ideal is satisfiable!
  *Repair:* Stated the $\mathrm{PNMF}_2$ proof-complexity lower bound precisely for **Putinar-SoS** ($\deg_{\mathrm{SoS}}^{\mathrm{Putinar}} = \Omega(N)$, which is the exact semialgebraic proof system for nonnegative factorization $U, V \ge 0$).
