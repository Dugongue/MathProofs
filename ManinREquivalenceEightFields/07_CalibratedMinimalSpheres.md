# Calibrated Minimal $2$-Sphere Chains, Uncomputable Dirichlet Energy Thresholds, and Real-Involutive Equivariant Chains on Manin $R$-Equivalence Kähler Manifolds

## Preliminaries and Conventions

Let $(M, J, g, \omega)$ be a compact Kähler manifold ($\omega(X, Y) = g(JX, Y)$). For a smooth map $u \colon (S^2, j, h) \to (M, J, g)$, the **Lichnerowicz energy identity** (Lichnerowicz 1970; Eells–Lemaire 1978) states
$$E_g(u) = \int_{S^2} |\bar\partial u|_{h,g}^2 \, d\operatorname{vol}_h + \int_{S^2} u^*\omega = \int_{S^2} |\partial u|_{h,g}^2 \, d\operatorname{vol}_h - \int_{S^2} u^*\omega.$$
Call $u$ a **calibrated minimal $2$-sphere** if $E_g(u) = \left|\int_{S^2} u^*\omega\right|$ (equivalently, $\bar\partial u \equiv 0$ or $\partial u \equiv 0$). Write $x \sim_{\mathrm{cal}} y$ if $x, y$ are joined by a finite chain of calibrated minimal $2$-spheres, and let $\mathcal E_{\min}^g(x, y) \in [0, \infty]$ be the infimum of total Dirichlet energy $\sum_{i=1}^k E_g(u_i)$ over all such chains.

---

## Theorem 1: Calibrated Minimal $2$-Sphere Chain Connectivity and Kähler-Metric-Independent Rigidity on a Simply Connected Kähler–Einstein Manifold

### Statement
Let $Y/\mathbb Q$ be the unconditional smooth projective geometrically simply connected canonically polarized variety of `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix), with anchor $a = (b, O, O)$ and word-problem embedding $j \colon B_0 = E^8 \hookrightarrow Z \subset Y$ ($q \colon F_r \to G$ with universal c.e. word problem). Let $g_{\mathrm{FS}}$ be the Fubini–Study metric ($[\omega_{\mathrm{FS}}] = c_1(A)$) and $g_{\mathrm{KE}}$ the Aubin–Yau Kähler–Einstein metric ($[\omega_{\mathrm{KE}}] = c_1(K_Y)$). For **every** Kähler metric $(g, \omega)$ on $(Y(\mathbb C), J)$:

1. The calibrated component $\{x \in Y(\mathbb C) : a \sim_{\mathrm{cal}} x\}$ is independent of $g$ and equals $[a]_{R, Y(\mathbb C)} \subset Z(\mathbb C)$.
2. For words $w \in F_r$, $a \sim_{\mathrm{cal}} j(A_w b) \iff \mathcal E_{\min}^g(a, j(A_w b)) < \infty \iff q(w) = 1$ in $G$ (c.e.-complete, even though $Y(\mathbb C)$ is simply connected and every pair of points is joined by a smooth embedded $2$-sphere).
3. With $d_\Gamma$ the graph distance in $\Gamma$ on $B_0(\mathbb C)$ and $k_0 := ca_1 + \ell - m - 1 \ge 2$ the adjunction integer of $K_Y|_Z$:
   $$\mathcal E_{\min}^{g_{\mathrm{FS}}}(a, j(A_w b)) = 2 \, d_\Gamma(b, A_w b), \qquad \mathcal E_{\min}^{g_{\mathrm{KE}}}(a, j(A_w b)) = 2 k_0 \, d_\Gamma(b, A_w b),$$
   and for general Kähler $(g, \omega)$ with edge-conic areas $\alpha_s(\omega) = \langle [\omega], [C_s] \rangle > 0$, $\mathcal E_{\min}^g(a, j(A_w b))$ equals the exact weighted graph distance in $\Gamma$ with edge weights $\alpha_s(\omega)$.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix); Lichnerowicz (1970); Chow/GAGA; Aubin–Yau (1978).

### Proof
By Lichnerowicz, every nonconstant calibrated sphere $u_i$ is holomorphic or antiholomorphic; composing antiholomorphic $u_i$ with $\sigma([z_0:z_1]) = [\bar z_0:\bar z_1]$ yields a holomorphic map $v_i$ with the same image and the same Dirichlet energy $E_g(v_i) = \int v_i^*\omega = E_g(u_i)$. By Chow/GAGA, calibrated chains coincide with algebraic rational chains, proving (1). By induction along the chain and absence of rational curves in $D(\mathbb C)$ through $p$, every $v_i$ factors through $Z(\mathbb C)$, proving (2). Since $P = (3,5)$ has infinite order, no vertex in the $\Gamma$-component of $a$ is fixed by any nontrivial $s \in S$, so every nonconstant $v_i$ maps onto a smooth edge conic $C_{s_i, x_i}$ with degree $d_i \ge 1$ and energy $d_i \alpha_{s_i}(\omega) \ge \alpha_{s_i}(\omega)$, attained at $d_i = 1$. Since $\deg_{\mathbb P^m}(C_s) = 2$ and $K_Y|_Z \cong \mathcal O_{\mathbb P^m}(k_0)|_Z$, we get $\alpha_s(\omega_{\mathrm{FS}}) = 2$ and $\alpha_s(\omega_{\mathrm{KE}}) = 2 k_0$, proving (3). $\blacksquare$

### Why New
Establishes Kähler-metric-independent undecidability of calibrated minimal $2$-sphere chain connectivity on a single fixed simply connected Kähler–Einstein manifold with exact closed-form Dirichlet energy / area formulas.

### Weakest Step
Relies on exact Lichnerowicz calibration; arbitrary non-calibrated harmonic $2$-spheres break the trapping argument (Killed Candidate 1).

---

## Theorem 2: Non-Computable Total Dirichlet Energy, Area, and Squared-Lipschitz Cost Thresholds

### Statement
For $(Y(\mathbb C), J)$ and any Kähler metric $(g, \omega)$ as in Theorem 1, equip $S^2$ with the round unit-curvature metric $h_{\mathrm{std}}$ (area $4\pi$) and set $\mathcal L^2_{\min}(a, j(A_w b); g) := \inf \sum_{i=1}^k \operatorname{Lip}(u_i)^2$ over calibrated minimal $2$-sphere chains from $a$ to $j(A_w b)$. Put
$$\Phi_{Y, g}(n) := \max_{|w| \le n,\; a \sim_{\mathrm{cal}} j(A_w b)} \mathcal E_{\min}^g(a, j(A_w b)), \qquad \Psi_{Y, g}(n) := \max_{|w| \le n,\; a \sim_{\mathrm{cal}} j(A_w b)} \mathcal L^2_{\min}(a, j(A_w b); g).$$
Then:
1. There exists $c_2(g) \in (0, \infty)$ such that $\frac{1}{4\pi} \mathcal E_{\min}^g(a, j(A_w b)) \le \mathcal L^2_{\min}(a, j(A_w b); g) \le c_2(g) \mathcal E_{\min}^g(a, j(A_w b))$ for all $w \in F_r$.
2. Neither $\Phi_{Y, g}(n)$ nor $\Psi_{Y, g}(n)$ is bounded above by any total computable function $f \colon \mathbb N \to \mathbb N$.

### Sources Combined
- Theorem 1; `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix); crossover with `ManinTop20/ManinGeometry.md` (Theorems 1–2).

### Proof
For any $C^1$ map $u \colon (S^2, h_{\mathrm{std}}) \to (Y(\mathbb C), g)$, $|du|^2 \le 2\operatorname{Lip}(u)^2$, so $E_g(u) \le 4\pi \operatorname{Lip}(u)^2$, giving the lower bound in (1). For the upper bound, equipping each compact $\mathbb P^1$-bundle $P_s = \mathbb P(L^\vee \oplus s^*L^\vee) \to B(\mathbb C)$ with a smooth Hermitian metric induces a uniform Lipschitz bound $M_s = \sup_{P_s} \|d\Phi_s^{\mathrm{vert}}\| < \infty$ on all edge-conic parameterizations, giving $\mathcal L^2_{\min} \le (M(g)^2 / \alpha_{\min}(\omega)) \mathcal E_{\min}^g$. For (2), if $\Phi_{Y, g}(n) \le f(n)$ for a computable $f$, then $q(w) = 1$ in $G$ iff $(w, 1)$ equals a word of length $\le C_0 f(|w|)$ in $S_H^{\pm 1}$ inside $F_r \times F_r$ (by the scalar-commutation determinant identity $l = m'$ along walks in $\Gamma$), which would decide the word problem of $G$. $\blacksquare$

### Why New
Transfers Fedor Manin's uncomputable metric-homotopy thresholds (`ManinTop20/ManinGeometry.md`) to Dirichlet energy, area, and squared-Lipschitz cost of calibrated minimal $2$-sphere chains on a single fixed simply connected Kähler manifold for *every* Kähler metric $g$.

### Weakest Step
The single-sphere maximum $\max_i \operatorname{Lip}(u_i)$ is uniformly bounded by $M(g)$; the uncomputable growth lives strictly in the *total* energy / squared-Lipschitz sum.

---

## Theorem 3: Real-Involutive Calibrated Minimal $2$-Sphere Chains on $Y^N(\mathbb R)$: Junction Rigidity and $\Sigma^1_1$-Completeness

### Statement
On $(Y^N(\mathbb C), g_{\mathrm{KE}}^{\oplus N}, \tau^N)$, call a smooth map $u \colon (S^2, j) \to Y^N(\mathbb C)$ a *real-involutive calibrated minimal $2$-sphere* if $u \circ \sigma = \tau^N \circ u$ and $E_{g_N}(u) = |\int_{S^2} u^*\omega_N|$.

1. **(Equator-vs-arbitrary-real-junction rigidity):** For any $x \in Y^N(\mathbb R)$, the following are equivalent: (a) $x$ is joined to $a^N$ by a chain of real-involutive calibrated minimal $2$-spheres with all junctions on equators $S^1 = \operatorname{Fix}(\sigma)$; (b) $x$ is joined to $a^N$ by a chain of real-involutive calibrated minimal $2$-spheres with arbitrary real junctions in $Y^N(\mathbb R)$; (c) $x \in [a^N]_{R, Y^N(\mathbb R)}$. Denote this common set by $\mathcal C^{\mathbb R}(a^N)$.
2. **($\Sigma^1_1$-complete calibrated torus-incidence closure):** For the smooth proper family $L_{t,s}(\mathbb C) \cong E(\mathbb C)^{2d}$ of `EightManinClassTheorems.md` (Theorem 1), with real tori $L_{t,s}(\mathbb R) \cong (S^1)^{2d} \subset Y^N(\mathbb R)$: $L_{eP, nP}(\mathbb R) \cap \mathcal C^{\mathbb R}(a^N) \neq \varnothing \iff n \in W_e$, and letting $\mathcal I_e^{\mathbb R} := \{s \in E(\mathbb R) : L_{eP, s}(\mathbb R) \cap \mathcal C^{\mathbb R}(a^N) \neq \varnothing\}$, the set $\{e \in \mathbb N : \overline{\mathcal I_e^{\mathbb R}}^{\,E(\mathbb R)} \text{ is uncountable}\}$ is **$\Sigma^1_1$-complete**.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Theorem 1, Section 6, Appendix); Lichnerowicz identity + Galois descent.

### Proof
For (1), (a) $\implies$ (b) and (c) $\implies$ (a) are immediate. For (b) $\implies$ (c), replacing any antiholomorphic $u_i$ by $v_i = u_i \circ \sigma$ preserves real-involutivity ($v_i \circ \sigma = u_i = \tau^N \circ v_i$) and gives $\mathbb R$-morphisms $v_i \colon \mathbb P^1_{\mathbb R} \to Y^N_{\mathbb R}$ by Chow/GAGA and Galois descent. By induction on chain step $i$ and coordinate $r$, each nonconstant component $v_{i, r}$ maps onto a **smooth** $\mathbb R$-defined conic $C_{i, r} \subset Z$ containing the smooth real point $(x_{i-1})_r$, hence $C_{i, r} \cong \mathbb P^1_{\mathbb R}$ over $\mathbb R$; since $(x_i)_r \in C_{i, r}(\mathbb C) \cap Y(\mathbb R) = C_{i, r}(\mathbb R)$, $(x_{i-1})_r \sim_R (x_i)_r$ in $Y(\mathbb R)$ even if $v_{i,r}$ hit $(x_i)_r$ off $\mathbb{RP}^1$. Part (2) follows from (1), Theorem 1 of `EightManinClassTheorems.md`, and Section 6 via the compact $2$-to-$1$ map $x \colon E(\mathbb R) \to \mathbb{RP}^1$. $\blacksquare$

### Why New
Proves equator-vs-arbitrary-real-junction rigidity (using smoothness of every edge conic in $Z$, which fails for nodal real rational curves with isolated real nodes) and lifts calibrated minimal $2$-sphere chain undecidability to $\Sigma^1_1$-completeness.

### Weakest Step
Depends essentially on smoothness of all edge conics in $Z$ for (b) $\implies$ (c).

---

## Candidates Examined and Killed

| Candidate | Reason Killed |
|---|---|
| Arbitrary harmonic $2$-sphere chains on $(Y(\mathbb C), g_{\mathrm{FS}})$ | $\pi_D$ is not totally geodesic, so non-calibrated harmonic maps need not project to harmonic maps in $D(\mathbb C)$. |
| Calibrated minimal $2$-sphere undecidability on `UniversalRChains.md` over $\mathbb R, \mathbb C$ | Auxiliary components $\operatorname{Spec}\mathbb Q(\sqrt 2) \times A^2$ have $\mathbb R, \mathbb C$-points, connecting every pair with energy $4$. |
| Single calibrated $2$-sphere connectivity / homotopy obstruction on $Y(\mathbb C)$ | $Y(\mathbb C)$ is simply connected ($\dim_{\mathbb R} \ge 4$), so every pair is joined by a smooth embedded $2$-sphere; undecidability is strictly a *chain* phenomenon. |
| Super-computable threshold for $\max_i \operatorname{Lip}(u_i)$ alone | Compactness of $P_s$ bounds $\max_i \operatorname{Lip}(u_i) \le M(g)$ uniformly. |
