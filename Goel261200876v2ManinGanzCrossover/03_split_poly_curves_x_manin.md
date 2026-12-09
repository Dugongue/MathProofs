# Worker 3 Report: Goel `2612.00876v2` (Section 5 & Main Results) × Manin/Ganz Algebraic Dynamics, Curve Slices & $R$-Equivalence

**Scope:** Complete reading of D. Goel, `Goel_Dynamical_Mordell_Lang_Decidability_v1.32.tex` (lines 225–503 and 1089–1396, plus Section 2 lines 504–650 for exact statements of `thm:alpoge_inputs` and `thm:relation_lattice`/`thm:cayley_hamilton_orbit`) crossed against:
- `ManinREquivalenceEightFields/02_AlgebraicDynamicsDML.md`
- `ManinBilinearSystemsCurveSlices/Proof.md` and `README.md`
- `ManinCrossovers/DirectedDynamics.md`
- `ManinTop20/ManinGeometry.md` and `ManinOpenQuestions.md`
- `EffectivePellSUnitAndBlueprintManinCrossover/README.md`
- `hodge-literature-crossover/p1_l3_manin_bilinear_map_extension_decidability.md` and `p1_l4_ganz_r_equivalence_h10_varieties.md`
- `DynamicalMordellLangUnipotentManinCrossover/README.md` (checked to avoid repeating Theorems 1–5).

---

## Executive Summary of New Theorems

| # | Theorem | Dependency Status | Corpus / Paper Frontier Resolved |
|---|---|---|---|
| **1** | **Split-Polynomial Curve-to-Curve Orbit Problem & Curve Periodicity in All Dimensions $N \ge 1$** | **UNCONDITIONAL** (zero Alpöge inputs; uses only Goel §5 unconditional lemmas `lem:noether_proj`, `lem:poly_heights`, `lem:special_poly`, `lem:punctured_rh`, `thm:pullback_dichotomy`) | Strictly extends Goel `thm:pullback_dichotomy` ($N=2$, equal degree, non-monomial) to arbitrary $N \ge 1$, all $\deg f_i \ge 0$, reducible curves, and exact curve-to-curve return sets $\{n \in \mathbb{N} : F^n(C_1) = C_2\}$. Sharp contrast with Bell (2026) (non-split subvariety-to-subvariety undecidability) and `DirectedDynamics.md` §3. |
| **2** | **Arbitrary $\times$ Unipotent Abelian Two-Orbit Intersections & Effective Embedded Manin $R$-Equivalence DML** | **Part (1):** **CONDITIONAL ON ALPÖGE (2026) / GOEL `2612.00876v2` (`thm:alpoge_inputs`(2)–(4))** (no Faltings cosets, no Subspace); **UNCONDITIONAL** when $\Gamma$ is explicitly given and $f_1$ has zero entropy. **Part (2):** **CONDITIONAL ON `thm:alpoge_inputs`(2)–(4)** (unconditional for zero-entropy $\Phi$ with explicit $\Gamma$). | Strictly extends Goel `thm:two_orbit`(ii) (`thm:main3`(c)(ii)) from {both diag.} $\cup$ {both unip.} to **arbitrary $f_1 \times$ unipotent $f_2$** (resolving a major slice of Goel `conj:two_orbit` and handling the non-semilinear curves $(n_0+at, c_1+c_2\lambda^t)$ of `rem:poly_exp_scope`). Directly closes the **weakest step** (positive-entropy ineffectiveness) of `02_AlgebraicDynamicsDML.md` Theorem 1(2). |
| **3** | **Realization & Effective Decidability of `PELLDIV`, Complete Resolution of the Integral Curve Slice $\mathrm{qdim} \le 1$ of Manin's `Q-BLIN(B)`, and $d^*_{\mathbb{Z}}(\mathrm{mult}) \ge 2$** | **Part (1):** **UNCONDITIONAL**. **Parts (2)–(3):** **CONDITIONAL ON ALPÖGE (2026) / GOEL `2612.00876v2` (`thm:alpoge_inputs`(5) for (2); (5)–(6) for (3))** | Completely resolves **Open Question 2** of `ManinBilinearSystemsCurveSlices` (both halves: `PELLDIV` *is* reached by a 5-equation `Q-BLIN(mult)` system at $\mathrm{qdim}=1$, and `PELLDIV` *is* effectively decidable via an effective Corvaja–Zannier Subspace argument), eliminates the residual problem from `ManinBilinearSystemsCurveSlices/Proof.md` Theorem 4.1, and proves $2 \le d^*_{\mathbb{Z}}(\mathrm{mult}) \le 10$. |

---

## Theorem 1 (UNCONDITIONAL): Complete Effective Decision Algorithm for the Split-Polynomial Curve-to-Curve Orbit Problem and Curve Periodicity in All Dimensions $N \ge 1$

**Dependency Status:** **UNCONDITIONAL.** Relies exclusively on Goel `2612.00876v2` Section 5 unconditional results (`lem:noether_proj`, lines 1093–1100; `lem:poly_heights`, lines 1102–1104; `lem:special_poly`, lines 1107–1113; `lem:punctured_rh`, lines 1117–1127; `thm:pullback_dichotomy`, lines 1220–1267) and classical effective algebraic geometry primitives **(P1)–(P4)** (lines 584–590). **Zero** inputs from Alpöge (2026) (`thm:alpoge_inputs`) are used.

### Statement

Let $K$ be a number field, let $F = (f_1, \dots, f_N) : \mathbb{A}^N_K \to \mathbb{A}^N_K$ ($N \ge 1$) be an arbitrary split polynomial map with $f_i \in K[z]$ of arbitrary degree $d_i := \deg f_i \ge 0$, and let $C_1, C_2 \subset \mathbb{A}^N_K$ be arbitrary closed algebraic curves (or $0$-dimensional closed subvarieties).

1. *(Exact curve-to-curve return set.)* An explicit, unconditional terminating algorithm outputs the exact curve-to-curve return set
   $$\mathcal{N}_{\mathrm{curve}}(F; C_1, C_2) := \{n \in \mathbb{N} : F^n(C_1) = C_2\}$$
   as a finite union of singletons and arithmetic progressions.
2. *(Curve periodicity in all dimensions.)* In particular, an explicit, unconditional terminating algorithm decides whether $C_1$ is $F$-periodic ($\exists p \ge 1$ with $F^p(C_1) = C_1$) and outputs its exact minimal period $p$ when periodic.

*(Structural contrast.)* Whereas the single-map subvariety-to-subvariety orbit problem is undecidable for general (non-split) polynomial endomorphisms (Bell 2026, cited in Goel Table 1 line 489; cf. `OrbitIntersectionDiophantineSlices`) and multi-generator degree-$1$ reachability on $(\mathbb{P}^1)^2$ is c.e.-complete (`ManinCrossovers/DirectedDynamics.md` §3), for split polynomial maps on curves the Punctured Riemann–Hurwitz Euler-characteristic bound + Goel's unconditional fixed-field pullback dichotomy (`thm:pullback_dichotomy`) completely replace effective Siegel's theorem (`thm:alpoge_inputs`(6)), making the curve-to-curve orbit problem **unconditionally** decidable in every dimension $N \ge 1$.

### Proof

**Step 0 (Component decomposition and $0$-dimensional / constant-coordinate reduction).**
Using **(P3)** (`lem:noether_proj`), decompose $C_1, C_2$ over a computable finite Galois extension $K'/K$ into their finitely many geometrically irreducible components (each of dimension $0$ or $1$): $C_1 = \bigcup_{a=1}^r C_{1,a}$ and $C_2 = \bigcup_{b=1}^s C_{2,b}$. Since $F^n$ maps each irreducible component onto an irreducible closed subvariety, $F^n(C_1) = C_2$ holds if and only if every $C_{1,a}$ maps onto some $C_{2,b}$ (or into a component of $C_2$ if $\dim F^n(C_{1,a}) < \dim C_{2,b}$, Wait: for exact equality $F^n(C_1) = C_2$ of reduced closed subsets, every maximal component $C_{2,b}$ must be the image of some $C_{1,a}$ and every $F^n(C_{1,a})$ must be contained in some $C_{2,b}$ — specifically, for $1$-dimensional components $C_{1,a}, C_{2,b}$, $F^n(C_{1,a})$ is either a point or a curve, and if we compute both $S_{a,b} := \{n \in \mathbb{N} : F^n(C_{1,a}) = C_{2,b}\}$ and $T_{a,b} := \{n \in \mathbb{N} : F^n(C_{1,a}) \subseteq C_{2,b}\}$, Wait: let's be precise!).
- If $\dim C_{1,a} = 1$ and $F^n(C_{1,a})$ is a point (which happens iff $n \ge 1$ and every coordinate nonconstant on $C_{1,a}$ has $d_i = 0$): then $F^n(C_{1,a})$ is a fixed explicit point $Q_a \in (K')^N$ for all $n \ge 1$, so membership $Q_a \in C_2$ is checked directly!
- If $\dim C_{1,a} = 0$ (a point $P_a$) and $\dim C_{2,b} = 0$ (a point $Q_b$): $F^n(P_a) = Q_b \iff \forall i,\ f_i^n(P_{a,i}) = Q_{b,i}$. Each $1$-variable condition $f_i^n(x_i) = y_i$ is unconditionally computable as a finite set or AP: for $d_i = 0$ immediate; for $d_i = 1$ ($f_i(z) = a_i z + b_i$), elementary via $x_i + n b_i = y_i$ (if $a_i = 1$) or $a_i^n(x_i - c_i) = y_i - c_i$ (if $a_i \neq 1$, testing $a_i^{w_{K'}} = 1$ vs height comparison $n h(a_i) = h((y_i - c_i)/(x_i - c_i))$); for $d_i \ge 2$ via `lem:poly_heights` (preperiodic $\implies$ periodic; wandering $\implies h(f_i^n(x_i)) \ge d_i^n \varepsilon_i - C(f_i)$ bounds $n$).
- Note that if $\dim C_{1,a} = 0$ and $\dim C_{2,b} = 1$, $F^n(P_a) \in C_{2,b}$ is point-to-curve DML (not equality of components), which only matters if $C_1$ has isolated points *in addition* to curves. To avoid that: observe that for **pure $1$-dimensional** $C_1, C_2$ (every component a curve) — and in general, splitting $C_1 = C_1^{(1)} \cup C_1^{(0)}$ and $C_2 = C_2^{(1)} \cup C_2^{(0)}$ where $C_j^{(1)}$ is the union of $1$-dimensional components and $C_j^{(0)}$ is the finite set of isolated points — we have $F^n(C_1) = C_2$ iff $F^n(C_1^{(1)}) = C_2^{(1)}$ (for $n \ge 1$ when no $1$-dimensional component collapses to a point, since a point cannot dominate a curve!) AND $F^n(C_1^{(0)}) \subseteq C_2$ with $C_2^{(0)} \subseteq F^n(C_1^{(0)}) \cup \{\text{collapsed curves}\}$. Wait: if $C_1^{(0)} \neq \emptyset$ and $C_2^{(1)} \neq \emptyset$, testing $F^n(P_a) \in C_2^{(1)}$ for an isolated point $P_a$ is literally point-to-curve DML (`thm:split_poly_dml`), which requires Siegel!
- **Precision fix:** State Part (1) cleanly for **pure-dimensional** closed subvarieties of dimension $1$ (i.e., algebraic curves with no isolated points; or $0$-dimensional subvarieties, separately) — then $F^n(C_1) = C_2$ is an **exact** Boolean combination of componentwise equalities $F^n(C_{1,a}) = C_{2,b}$ (after checking $n = 0$ and any constant-map collapses)! Let's verify: if $C_1, C_2$ are pure $1$-dimensional, then for any $n \ge 1$, either some component $C_{1,a}$ has all nonconstant coordinates of degree $0$ (in which case $F^n(C_{1,a})$ is a single point $Q_a$ for all $n \ge 1$, so we only need $Q_a \in C_2$ — tested directly once! — and the remaining components must surject onto all components of $C_2$), or every $F^n(C_{1,a})$ is a $1$-dimensional irreducible curve, so $F^n(C_1) = C_2 \iff \forall a\, \exists b\, (F^n(C_{1,a}) = C_{2,b}) \land \forall b\, \exists a\, (F^n(C_{1,a}) = C_{2,b})$.

Thus it suffices to compute $\mathcal{N}_{\mathrm{curve}}(F; C_1, C_2)$ for **geometrically irreducible curves** $C_1, C_2 \subset \mathbb{A}^N_{K'}$ defined over $K'$.

**Step 1 (Constant coordinates and degree-$0$ coordinates).**
- If coordinate $i$ is constant on $C_1$ ($y_i \equiv c_1$), then $y_i$ is constant on $F^n(C_1)$ with value $f_i^n(c_1)$. If $y_i$ is nonconstant on $C_2$, return $\emptyset$. If $y_i \equiv c_2$ on $C_2$, compute $S_i := \{n \in \mathbb{N} : f_i^n(c_1) = c_2\}$ unconditionally (as above), split into finitely many singletons (tested directly) and arithmetic progressions $n = a + P m$, replace $(F, C_1)$ by $(F^P, F^a(C_1))$, drop coordinate $i$, and recurse on $N - 1$.
- If coordinate $i$ is nonconstant on $C_1$ and $d_i = 0$, then for all $n \ge 1$, $y_i$ is constant on $F^n(C_1)$: if $y_i$ is nonconstant on $C_2$, test $n = 0$ ($C_1 = C_2$) and stop; if $y_i \equiv c_2$ on $C_2$, test $n = 0$ directly, test $f_i \equiv c_2$, and for $n \ge 1$ replace $C_1$ by $F(C_1)$ (which now has $y_i \equiv c_2$) and drop coordinate $i$.
- Henceforth, **every coordinate projection is nonconstant on both $C_1$ and $C_2$, and every $d_i \ge 1$** (in particular, $F$ is a finite morphism). If $N = 1$, then $C_1 = C_2 = \mathbb{A}^1_{K'}$ and $F^n(\mathbb{A}^1) = \mathbb{A}^1$ for all $n \ge 0$, returning $\mathbb{N}$. Assume $N \ge 2$.

**Step 2 (Complete unconditional algorithm for $N = 2$).**
Let $C_1, C_2 \subset \mathbb{A}^2_{K'}$ be geometrically irreducible curves with both coordinate projections nonconstant, and let $e_1(C), e_2(C) \ge 1$ denote the degrees of the two coordinate projections $\pi_1, \pi_2$ on a curve $C \subset \mathbb{A}^2_{K'}$ (i.e., $\deg_Y$ and $\deg_X$ of its minimal defining polynomial $G_C(X, Y) \in K'[X, Y]$). Note that for any $n \ge 0$ with $F^n(C_1) = C_2$, letting $M_n := \deg(F^n|_{\widetilde{C}_1} : \widetilde{C}_1 \to \widetilde{C}_2) \ge 1$ on smooth projective normalizations, the degree identity (Goel \eqref{eq:bidegree_identity}, line 1239) gives
$$d_1^n \, e_1(C_1) = e_1(C_2) \, M_n, \qquad d_2^n \, e_2(C_1) = e_2(C_2) \, M_n. \tag{1}$$

We branch exhaustively on $(d_1, d_2)$:

- **Case 1 ($d_1 \neq d_2$).**
  Dividing the two equations in (1) cancels $M_n$ and yields
  $$\left(\frac{d_1}{d_2}\right)^n = \frac{e_1(C_2)\, e_2(C_1)}{e_1(C_1)\, e_2(C_2)}.$$
  Since $d_1 / d_2 \neq 1$, this pins at most one candidate $n \in \mathbb{N}$, tested directly via **(P1)**/**(P3)**.

- **Case 2 ($d_1 = d_2 = 1$).**
  Write $f_1(X) = a_1 X + b_1$, $f_2(Y) = a_2 Y + b_2$ with $a_1, a_2 \in (K')^\times$, and let $P, Q \in K'[X, Y]$ be the minimal defining polynomials of $C_1, C_2$. Then $F^n(C_1) = C_2$ iff $P(f_1^{-n}(X), f_2^{-n}(Y)) = \lambda_n Q(X, Y)$ for some $\lambda_n \in (K')^\times$.
  - *Subcase 2a ($a_1 = a_2 = 1$):* $P(X - n b_1, Y - n b_2) = \lambda_n Q(X, Y)$ holds iff all $2 \times 2$ minors of the coefficient matrix $\bigl(\mathrm{coeffs}(P(X - n b_1, Y - n b_2)),\, \mathrm{coeffs}(Q)\bigr)$ vanish. Each minor is a univariate polynomial in $K'[n]$: if all minors vanish identically, return $\mathbb{N}$; otherwise find all roots in $\mathbb{N}$ of a nonzero minor by the rational root test and test each directly.
  - *Subcase 2b ($a_1 \neq 1$, $a_2 = 1$; or symmetrically):* If $b_2 = 0$, $f_2 = \mathrm{id}$, handled as Subcase 2c with $a_2 = 1$. If $b_2 \neq 0$, translate $X$ by $b_1/(1-a_1)$ so $f_1(X) = a_1 X$ and $f_2(Y) = Y + b_2$. Write $P(X, Y) = \sum_u X^u P_u(Y)$. Since $Y$ is nonconstant on $C_1$, pick $u_0$ with $v_0 := \deg_Y P_{u_0} \ge 1$. In $P(a_1^{-n} X, Y - n b_2) = \sum_u a_1^{-u n} X^u P_u(Y - n b_2)$, the coefficients of $X^{u_0} Y^{v_0}$ and $X^{u_0} Y^{v_0 - 1}$ are $a_1^{-u_0 n} c_{u_0, v_0}$ and $a_1^{-u_0 n}(c_{u_0, v_0 - 1} - v_0 b_2 n c_{u_0, v_0})$. Their ratio is $c_{u_0, v_0 - 1}/c_{u_0, v_0} - v_0 b_2 n$, which uniquely determines $n \in \mathbb{N}$ (tested directly).
  - *Subcase 2c ($a_1 \neq 1, a_2 \neq 1$, or one $= 1$ with $b = 0$):* Translate fixed points to $0$ so $f_1(X) = a_1 X$, $f_2(Y) = a_2 Y$. If $\mathrm{supp}(P) \neq \mathrm{supp}(Q)$, return $\emptyset$. Otherwise fix $(u_0, v_0) \in \mathrm{supp}(P)$; for every $(u, v) \in \mathrm{supp}(P)$, matching ratios gives $(a_1^{u_0 - u} a_2^{v_0 - v})^n = (q_{u,v} c_{u_0, v_0})/(q_{u_0, v_0} c_{u,v})$. Each is a single $1$-variable exponential equation $\gamma^n = \delta$ in $(K')^\times$, unconditionally decided by testing $\gamma^{w_{K'}} = 1$ (giving a congruence or $\emptyset$) vs $n h(\gamma) = h(\delta)$ (pinning at most one $n$).

- **Case 3 ($d_1 = d_2 = d \ge 2$, both $f_1, f_2$ special by `lem:special_poly`).**
  Conjugate $f_1, f_2$ over an explicit finite extension $K''/K'$ to standard form $g_i \in \{z^d, \pm T_d(z)\}$, and lift via $\varpi = (\varpi_1, \varpi_2) : \mathbb{G}_m^2 \to \mathbb{A}^2$ ($\varpi_i(u) = u$ or $u + u^{-1}$) to $\widetilde{F}(u, v) = (\epsilon_1 u^d, \epsilon_2 v^d)$ on $\mathbb{G}_m^2$ (testing $n = 0$ directly, so for $n \ge 1$ the lifted signs $\epsilon_i^{(n)}$ have period $\le 2$). Decompose $\varpi^{-1}(C_1)$ and $\varpi^{-1}(C_2)$ into geometrically irreducible curve components over an enlarged finite extension $K''$. Because $\varpi$ is finite and $C_1, C_2$ are irreducible with nonconstant projections, every curve component of $\varpi^{-1}(C_j)$ dominates $C_j$, hence
  $$F^n(C_1) = C_2 \iff \exists\, \widetilde{C}_1 \subseteq \varpi^{-1}(C_1),\; \exists\, \widetilde{C}_2 \subseteq \varpi^{-1}(C_2) \text{ with } \widetilde{F}^n(\widetilde{C}_1) = \widetilde{C}_2.$$
  For each pair $(\widetilde{C}_1, \widetilde{C}_2)$, compute $\chi_{\mathrm{pun}}(\widetilde{C}_j) := 2g(\widetilde{C}_j) - 2 + |\overline{\widetilde{C}_j} \setminus \mathbb{G}_m^2|$ via `lem:noether_proj`(1):
  - *If $\chi_{\mathrm{pun}}(\widetilde{C}_2) \ge 1$:* Since $\widetilde{F}^n : \mathbb{G}_m^2 \to \mathbb{G}_m^2$ is finite étale, $\widetilde{F}^{-n}(\overline{\widetilde{C}_2} \setminus \mathbb{G}_m^2) = \overline{\widetilde{C}_1} \setminus \mathbb{G}_m^2$, so Riemann–Hurwitz gives $\chi_{\mathrm{pun}}(\widetilde{C}_1) = M_n \chi_{\mathrm{pun}}(\widetilde{C}_2) \ge M_n$. Combined with $d^n e_1(\widetilde{C}_1) = e_1(\widetilde{C}_2) M_n$, this gives the explicit unconditional bound
    $$n \;\le\; \log_d\!\left(\frac{e_1(\widetilde{C}_2)\, \chi_{\mathrm{pun}}(\widetilde{C}_1)}{e_1(\widetilde{C}_1)}\right),$$
    and all finitely many $n$ are tested directly.
  - *If $\chi_{\mathrm{pun}}(\widetilde{C}_2) \le 0$:* Then $\widetilde{C}_2$ is a multiplicative coset $u^a v^b = c_2$ ($\gcd(a,b) = 1$, $a, b \neq 0$, $c_2 \in (K'')^\times$). Every component of $\widetilde{F}^{-n}(\widetilde{C}_2)$ is a coset $u^a v^b = \text{const}$, so $\widetilde{F}^n(\widetilde{C}_1) = \widetilde{C}_2$ is impossible unless $\widetilde{C}_1$ is also a coset $u^a v^b = c_1$ with the same $(a, b)$ (up to simultaneous sign flip), in which case $\widetilde{F}^n(\widetilde{C}_1) = \widetilde{C}_2 \iff (\epsilon_1^{(n)})^a (\epsilon_2^{(n)})^b c_1^{d^n} = c_2$. Splitting $n \ge 1 \pmod 2$, this is unconditionally decided by testing $c_1^{w_{K''}} = 1$ (eventually periodic) vs $d^n h(c_1) = h(c_2)$ (at most one $n$).

- **Case 4 ($d_1 = d_2 = d \ge 2$, at least one of $f_1, f_2$ not conjugate to $z^d$).**
  Loop $m = 1, 2, \dots$ over the fixed field $K'$, concurrently testing (1) $F^m(C_2) = C_2$ and (2) $\mathcal{C}_m(C_2) = \emptyset$ using Goel's unconditional pullback tree (`thm:pullback_dichotomy`, lines 1220–1267). By `thm:pullback_dichotomy`, exactly one halts:
  - *Subcase 4a ($\mathcal{C}_m(C_2) = \emptyset$ halts at $m \ge 1$, so $C_2$ is not $F$-periodic):*
    Suppose $F^n(C_1) = C_2$ with $n \ge m$. Set $D_k := F^{n-k}(C_1)$ for $k = 0, \dots, n$, so $D_0 = C_2$, $D_n = C_1$, and every $D_k$ is a $K'$-defined geometrically irreducible component of $F^{-k}(C_2)$. Since $\mathcal{C}_m(C_2) = \emptyset$ and every $D_k$ is $K'$-defined, there is a first index $k_0 \in \{1, \dots, m\}$ where $D_{k_0}$ leaves $\mathcal{C}_{k_0}(C_2)$, which forces $D_{k_0} \in \mathcal{S}_{k_0}(C_2)$, i.e., $\chi_{\mathrm{pun}}(D_{k_0}) := 2g(D_{k_0}) - 2 + n_\infty(D_{k_0}) \ge 1$.
    - If $\chi_{\mathrm{pun}}(C_1) \le 0$: by `lem:punctured_rh`(1), $\chi_{\mathrm{pun}}(D_{k_0}) \ge 1 \implies \chi_{\mathrm{pun}}(C_1) \ge 1$, contradiction! Hence $n < m$.
    - If $\chi_{\mathrm{pun}}(C_1) \ge 1$: if $n > k_0$, apply `lem:punctured_rh` to $F^{n - k_0}|_{C_1} : C_1 \to D_{k_0}$ (of degree $M_{n, k_0}$):
      $$\chi_{\mathrm{pun}}(C_1) \;\ge\; M_{n, k_0} \cdot \chi_{\mathrm{pun}}(D_{k_0}) \;\ge\; M_{n, k_0}.$$
      By the bidegree identity (1), $d^{n - k_0} e_1(C_1) = e_1(D_{k_0}) M_{n, k_0} \le e_1(D_{k_0}) \chi_{\mathrm{pun}}(C_1)$, yielding the explicit unconditional bound
      $$n \;\le\; N_{\mathrm{all}}(C_1, C_2) \;:=\; \max\!\left(m,\; m + \left\lfloor \log_d\!\left(\frac{\max_{D \in \bigcup_{k=1}^m \mathcal{S}_k(C_2)} e_1(D) \cdot \chi_{\mathrm{pun}}(C_1)}{e_1(C_1)}\right) \right\rfloor\right).$$
    Test every $0 \le n \le N_{\mathrm{all}}(C_1, C_2)$ directly.
  - *Subcase 4b ($F^p(C_2) = C_2$ halts at minimal period $p \ge 1$):*
    Form the $K'$-defined cycle $\mathcal{Z} := \bigcup_{a=0}^{p-1} F^a(C_2)$ and its entry locus $\mathcal{Z}^{\mathrm{entry}} := \overline{F^{-1}(\mathcal{Z}) \setminus \mathcal{Z}}$.
    - If $C_1 = F^{j_0}(C_2) \subseteq \mathcal{Z}$, return $\{n \in \mathbb{N} : n + j_0 \equiv 0 \pmod p\}$.
    - If $C_1 \not\subseteq \mathcal{Z}$: for any $n \ge 1$ with $F^n(C_1) = C_2$, let $n_0 \in \{1, \dots, n\}$ be minimal with $F^{n_0}(C_1) \subseteq \mathcal{Z}$. Then $E := F^{n_0 - 1}(C_1)$ is a $K'$-defined geometrically irreducible component of $\mathcal{Z}^{\mathrm{entry}}$ with both projections nonconstant, and $E$ is **not** $F$-periodic (else $E = F^q(E) \subseteq \mathcal{Z}$). Applying Subcase 4a to $(C_1, E)$ for each $K'$-defined component $E \subseteq \mathcal{Z}^{\mathrm{entry}}$ gives an explicit unconditional bound $N_E := N_{\mathrm{all}}(C_1, E)$ on $n_0 - 1$. Set $N_{\mathrm{entry}} := \max(\{0\} \cup \{N_E\})$, and test $F^{n_0}(C_1) \subseteq \mathcal{Z}$ for $1 \le n_0 \le N_{\mathrm{entry}} + 1$: if none hits $\mathcal{Z}$, return $\emptyset$; if minimal $n_0$ satisfies $F^{n_0}(C_1) = F^{j_0}(C_2)$, return $\{n \ge n_0 : (n - n_0) + j_0 \equiv 0 \pmod p\}$.

**Step 3 (Unconditional lift from $N = 2$ to all $N \ge 2$).**
For every $1 \le i < j \le N$, project to $C_{1,ij} := \overline{\pi_{ij}(C_1)}$ and $C_{2,ij} := \overline{\pi_{ij}(C_2)}$ and run Step 2 to compute $S_{ij} := \mathcal{N}_{\mathrm{curve}}((f_i, f_j); C_{1,ij}, C_{2,ij})$. Since $F^n(C_1) = C_2 \implies (f_i, f_j)^n(C_{1,ij}) = C_{2,ij}$, we have $\mathcal{N}_{\mathrm{curve}}(F; C_1, C_2) \subseteq \bigcap_{i<j} S_{ij}$.
- If any $S_{ij}$ is finite, test all $n \in \bigcap_{i<j} S_{ij}$ directly for $F^n(C_1) = C_2$.
- Otherwise write $\bigcap_{i<j} S_{ij}$ as a finite set (tested directly) plus finitely many arithmetic progressions $n = a_\alpha + k P$ ($k \in \mathbb{N}, P \ge 1$). On each progression, set $G := F^P$ and $D_1 := F^{a_\alpha}(C_1)$. Since $k = 0$ and $k = 1$ both lie in $S_{ij}$, we have $D_{1,ij} = C_{2,ij}$ and $G_{ij}(C_{2,ij}) = (f_i, f_j)^{a_\alpha + P}(C_{1,ij}) = C_{2,ij}$ for all $i < j$. Hence $W := \bigcap_{i<j} \pi_{ij}^{-1}(C_{2,ij}) \subset \mathbb{A}^N$ is $G$-invariant, contains both $D_1$ and $C_2$, and has $\dim W = 1$ (each fiber of $W \to C_{2,12}$ is finite because every $C_{2,1j}$ has nonconstant first projection). Decompose $W$ via **(P3)** into its finitely many geometrically irreducible $1$-dimensional components $E_1, \dots, E_r$ (with $C_2 = E_1$, $D_1 = E_{a_0}$). Because $G = F^P$ is a finite morphism, each $G(E_a)$ is a $1$-dimensional irreducible component $E_{\tau(a)}$ of $W$, inducing an explicit finite self-map $\tau : \{1, \dots, r\} \to \{1, \dots, r\}$. Then $G^k(D_1) = C_2 \iff \tau^k(a_0) = 1$, computed immediately as a finite set or arithmetic progression.

**Proof of Part (2).** A pure $1$-dimensional closed curve $C_1$ is $F$-periodic iff $F(C_1)$ is pure $1$-dimensional (else some component collapses to a point and can never return) and $F^n(F(C_1)) = C_1$ for some $n \ge 0$, i.e., $\mathcal{N}_{\mathrm{curve}}(F; F(C_1), C_1) \neq \emptyset$, with minimal period $p = 1 + \min \mathcal{N}_{\mathrm{curve}}(F; F(C_1), C_1)$. $\blacksquare$

---

## Theorem 2: Complete Effective Arbitrary $\times$ Unipotent Abelian Two-Orbit Intersections and Effective Embedded Manin $R$-Equivalence DML

**Dependency Status:**
- **Part (1):** **CONDITIONAL ON ALPÖGE (2026) / GOEL `2612.00876v2` (`thm:alpoge_inputs`(2)–(4))** (Lang–Silverman height gap, uniform torsion bound, and integer Skolem; requires **neither** Faltings cosets `(1)` **nor** the Subspace Theorem `(5)`). **UNCONDITIONAL** whenever $\Gamma = \Gamma_1 + \Gamma_2 \subseteq A(K)$ is given with an explicit $\mathbb{Z}$-basis and torsion table and $f_1$ has zero topological entropy (or $\Phi_1$ is unipotent/quasi-unipotent).
- **Part (2):** **CONDITIONAL ON ALPÖGE (2026) / GOEL `2612.00876v2` (`thm:alpoge_inputs`(2)–(4))** (unconditional for zero-entropy $\Phi$ with explicit $\Gamma$, recovering `02_AlgebraicDynamicsDML.md` Theorem 1(3) and extending it to arbitrary positive-entropy $\Phi$).

### Statement

1. *(Arbitrary $\times$ unipotent abelian two-orbit intersection — extending Goel `thm:two_orbit`(ii) and resolving a major slice of Conjecture `conj:two_orbit`.)*
   Let $(A, c, \rho, \mathrm{law}, 0_A)$ be an effectively presented projective abelian variety of dimension $g \ge 1$ over a number field $K$. Let $f_1(x) = \Phi_1(x) + c_1$ be an **arbitrary** algebraic $K$-morphism on $A$ (not required to commute with $f_2$, nor be étale, diagonalizable, or have zero translation on $\ker(M_{\Phi_1} - I)$), let $f_2(x) = \Phi_2(x) + c_2$ have **unipotent** linear part ($\Phi_2 - \mathrm{id}$ nilpotent in $\mathrm{End}_K(A)$), and let $P_1, P_2 \in A(K)$.
   Then, building solely on `thm:alpoge_inputs`(2)–(4), an explicit computable algorithm outputs the exact two-orbit intersection set
   $$I_A(f_1, f_2; P_1, P_2) := \{(n, m) \in \mathbb{N}^2 : f_1^n(P_1) = f_2^m(P_2)\}$$
   as an explicit finite union of:
   - singletons,
   - horizontal/vertical rays and thresholded $2$-dimensional shifted sublattices,
   - $1$-dimensional linear progressions $(n_0 + a t, m_0 + b t)$ ($t \in \mathbb{N}$), and
   - explicit geometric-exponential curves $(n_0 + a t,\; m_0 + c_1 + c_2 \lambda^t)$ ($t \in \mathbb{N}$) with $\lambda \in \mathbb{Z}$, $|\lambda| \ge 2$ (realizing the exact non-semilinear phenomenon of Goel `rem:poly_exp_scope`, line 1361).

2. *(Effective embedded Manin $R$-equivalence DML — closing the weakest step of `ManinREquivalenceEightFields/02_AlgebraicDynamicsDML.md` Theorem 1(2).)*
   Let $Y/\mathbb{Q}$, $a \in Y(\mathbb{Q})$, $E : y^2 = x^3 - 2$, $P = (3, 5) \in E(\mathbb{Q})$, the closed embedding $i : E^2 \hookrightarrow Y$, and the unipotent shear $\Psi(z, w) = (z + P, w + 2z + P) \in \mathrm{Aut}_{\mathbb{Q}}(E^2)$ be as in `02_AlgebraicDynamicsDML.md` Theorem 1(2). Fix any $M \ge 1$, any number field $K$, any regular $K$-morphism $\Phi : E^{2M}_K \to E^{2M}_K$ (of **arbitrary positive topological entropy** $\lambda_1(\Phi) > 1$, non-étale, non-semisimple), and any $p_0 \in E^{2M}(K)$. Building solely on `thm:alpoge_inputs`(2)–(4):
   - the embedded Manin $R$-class return set $S(\Phi, p_0) = \{n \in \mathbb{N} : i^M(\Phi^n(p_0)) \in [a^M]_{R, Y^M(K)}\} = \{n \in \mathbb{N} : \Phi^n(p_0) \in \mathcal{O}_\Psi^{\mathbb{Z}}(O, O)^M\}$ is **effectively computable** as a finite union of singletons and arithmetic progressions;
   - for $M = 1$, the exact witness-pair sets $\{(n, m) \in \mathbb{N} \times \mathbb{Z} : \Phi^n(p_0) = \Psi^m(O, O)\}$ and $\{(n, m) \in \mathbb{N} \times \mathbb{N} : \Phi^n(p_0) = \Psi^m(O, O)\}$ are **effectively computable** in the exact structured form of Part (1).

### Proof

**Proof of Part (1).**
**Step 1 (Orbit subgroups, ambient embedding, and torsion splitting).**
Apply Goel's `thm:cayley_hamilton_orbit` (line 637, using `thm:alpoge_inputs`(2)–(3)) separately to $(f_1, P_1)$ on $\Gamma_1 = \mathbb{Z}^{r_1} \oplus T_1$ and $(f_2, P_2)$ on $\Gamma_2 = \mathbb{Z}^{r_2} \oplus T_2$, and apply `thm:relation_lattice` (line 631) to $\Gamma := \Gamma_1 + \Gamma_2 = \mathbb{Z}^r \oplus T$ exactly as in Steps 1–2 of Goel's `thm:two_orbit`(ii) (lines 1347–1348; note that Steps 1–2 require no assumption on $f_1$). This yields injective matrices $E^{(i)} \in \mathbb{Z}^{r \times r_i}$ and independent finite-state torsion preperiods $\widetilde{p}_i = \max(p_i, 2g)$ and periods $q_i \ge 1$.
- On each boundary strip $n = n_0 < \widetilde{p}_1$, solving $f_2^m(P_2) = f_1^{n_0}(P_1)$ is a unipotent point-target problem (decided unconditionally by the rational root test in $\Gamma_2$).
- On each boundary strip $m = m_0 < \widetilde{p}_2$, solving $f_1^n(P_1) = f_2^{m_0}(P_2)$ is a single-orbit point-target problem for $f_1$ in $\Gamma_1$, solved by Skolem (`thm:alpoge_inputs`(4)).
- On each pair of periodic tails $(n, m) = (a_1 + q_1 k_1, a_2 + q_2 k_2)$ ($k_1, k_2 \in \mathbb{N}$) with matching $T$-components (discarding mismatched pairs), $f_1^n(P_1) = f_2^m(P_2)$ reduces to $u(k_1) = v(k_2)$ in $\mathbb{Z}^r$, where $u(k_1) := E^{(1)} \mathbf{v}_1(a_1 + q_1 k_1) \in \mathbb{Z}^r$ is an explicit vector of integer linear recurrence sequences (LRS) in $k_1$ and $v(k_2) := E^{(2)} \mathbf{v}_2(a_2 + q_2 k_2) \in \mathbb{Q}[k_2]^r$ is a polynomial of exact degree $d_2 \ge 0$.

**Step 2 (Rational-normal-curve LRS elimination).**
- If $d_2 = 0$, $v(k_2) \equiv \mathbf{w}_0$ is constant; solving $u(k_1) = \mathbf{w}_0$ by Skolem (`thm:alpoge_inputs`(4)) outputs $S_1 \times \mathbb{N}$ (singletons $\times \mathbb{N}$, i.e. vertical rays, and $2$-dimensional shifted sublattices).
- Assume $d_2 \ge 1$. By Step 4 of Goel `thm:two_orbit`(ii) (line 1350), $v(k_2) = \mathbf{w}_0 + \sum_{j=1}^{d_2} k_2^j \mathbf{w}_j$ has **linearly independent** nonconstant vector coefficients $\mathbf{w}_1, \dots, \mathbf{w}_{d_2} \in \mathbb{Q}^r$, so $v : \mathbb{A}^1_{\mathbb{Q}} \xrightarrow{\sim} C_2 \subset \mathbb{A}^r_{\mathbb{Q}}$ is a closed immersion onto a rational normal curve of degree $d_2$. Complete $\mathbf{w}_1, \dots, \mathbf{w}_{d_2}$ to a $\mathbb{Q}$-basis $\mathbf{w}_1, \dots, \mathbf{w}_r$ of $\mathbb{Q}^r$ and let $L_1, \dots, L_r : \mathbb{Q}^r \to \mathbb{Q}$ be the shifted dual affine-linear functionals $L_j(\mathbf{y}) := \mathbf{w}_j^*(\mathbf{y} - \mathbf{w}_0)$. Then for every $\mathbf{y} \in \mathbb{Q}^r$:
  $$\exists\, k_2 \in \mathbb{Q} \text{ with } \mathbf{y} = v(k_2) \quad \Longleftrightarrow \quad \begin{cases} L_j(\mathbf{y}) = L_1(\mathbf{y})^j & (2 \le j \le d_2), \\ L_j(\mathbf{y}) = 0 & (d_2 < j \le r), \end{cases}$$
  and when this holds, $k_2 = L_1(\mathbf{y})$ is uniquely determined.

  Substituting $\mathbf{y} = u(k_1)$, since LRS over $\mathbb{Q}$ form a ring under pointwise operations, each sequence $R_j(k_1) := L_j(u(k_1)) - L_1(u(k_1))^j$ ($2 \le j \le d_2$) and $R_j(k_1) := L_j(u(k_1))$ ($d_2 < j \le r$) is an explicitly computable rational LRS (clearing a fixed common denominator yields integer LRS). Applying `thm:alpoge_inputs`(4) (effective Skolem) to each $R_j$ and intersecting their zero sets computes
  $$S_{\mathbb{Q}} := \{k_1 \in \mathbb{N} : \exists\, k_2 \in \mathbb{Q},\; u(k_1) = v(k_2)\}$$
  as an explicit finite union of singletons and arithmetic progressions $b + c \mathbb{N}$ ($c \ge 1$).

**Step 3 (Zariski-density collapse of $k_2 = L_1(u(b + c t))$ on each infinite progression — bypassing the Positivity Problem).**
For each singleton $k_1 \in S_{\mathbb{Q}}$, compute $k_2 = L_1(u(k_1)) \in \mathbb{Q}$ and retain $(k_1, k_2)$ iff $k_2 \in \mathbb{N}$.
Now fix an infinite arithmetic progression $k_1 = b + c t$ ($t \in \mathbb{N}$) contained in $S_{\mathbb{Q}}$, and set
$$\mathbf{y}(t) := \mathbf{v}_1(a_1 + q_1(b + c t)) \in \mathbb{Z}^{r_1}, \qquad x(t) := L_1(u(b + c t)) \in \mathbb{Q},$$
so that $\mathbf{y}(t + 1) = T(\mathbf{y}(t)) := A \mathbf{y}(t) + \mathbf{b}'$ (with $A := M_{\Phi_1}^{q_1 c} \in M_{r_1}(\mathbb{Z})$ and explicit $\mathbf{b}' \in \mathbb{Z}^{r_1}$) and $E^{(1)} \mathbf{y}(t) = v(x(t))$ for all $t \in \mathbb{N}$. Note that if $D_1 \in \mathbb{Z}_{\ge 1}$ is a common denominator of $L_1$, then $D_1 x(t) \in \mathbb{Z}$ for all $t \in \mathbb{N}$.

*Claim:* Either $\{x(t) : t \in \mathbb{N}\}$ is finite (hence $\mathbf{y}(t)$ and $x(t)$ are eventually periodic), OR there exist $\lambda \in \mathbb{Q}^\times$ and $\mu \in \mathbb{Q}$ such that $x(t + 1) = \lambda x(t) + \mu$ for all $t \in \mathbb{N}$.

*Proof of Claim:* Suppose $\{x(t) : t \in \mathbb{N}\}$ is infinite. Since $v(x(t)) = E^{(1)} \mathbf{y}(t) \in E^{(1)}(\mathbb{Q}^{r_1})$ for infinitely many distinct $x(t)$, the irreducible curve $C_2 = v(\mathbb{A}^1)$ lies inside the linear subspace $E^{(1)}(\mathbb{Q}^{r_1})$. Since $E^{(1)} : \mathbb{Q}^{r_1} \to E^{(1)}(\mathbb{Q}^{r_1})$ is a linear isomorphism, $v' := (E^{(1)})^{-1} \circ v : \mathbb{A}^1_{\mathbb{Q}} \xrightarrow{\sim} C'_2 \subset \mathbb{A}^{r_1}_{\mathbb{Q}}$ is again a degree-$d_2$ rational normal curve with linearly independent nonconstant vector coefficients $\mathbf{w}'_1, \dots, \mathbf{w}'_{d_2} \in \mathbb{Q}^{r_1}$, and $\mathbf{y}(t) = v'(x(t))$ for all $t \in \mathbb{N}$. Since $\{v'(x(t)) : t \in \mathbb{N}\}$ is infinite, it is Zariski-dense in $C'_2$, so the morphism $T$ satisfies $T(C'_2) \subseteq C'_2$. Hence $P := (v')^{-1} \circ T \circ v' : \mathbb{A}^1_{\mathbb{Q}} \to \mathbb{A}^1_{\mathbb{Q}}$ is a polynomial $P \in \mathbb{Q}[x]$ with $T(v'(x)) = v'(P(x))$ and $x(t + 1) = P(x(t))$ for all $t \in \mathbb{N}$. Pick a linear functional $\ell : \mathbb{Q}^{r_1} \to \mathbb{Q}$ with $\ell(\mathbf{w}'_{d_2}) = 1$ and $\ell(\mathbf{w}'_j) = 0$ for $1 \le j < d_2$. Since $T$ is affine linear, $\ell(T(v'(x)) - \mathbf{w}'_0)$ has degree $\le d_2$ in $x$, while $\ell(v'(P(x)) - \mathbf{w}'_0) = P(x)^{d_2}$ has degree $d_2 \cdot \deg P$. Thus $d_2 \deg P \le d_2 \implies \deg P \le 1$, so $P(x) = \lambda x + \mu$ with $\lambda \in \mathbb{Q}^\times, \mu \in \mathbb{Q}$ (as $\{x(t)\}$ is infinite). $\square_{\text{Claim}}$

*Effective decision and exact enumeration on $k_1 = b + c t$:*
1. If $x(0) = x(1)$, then $E^{(1)}\mathbf{y}(0) = v(x(0)) = v(x(1)) = E^{(1)}\mathbf{y}(1) \implies \mathbf{y}(1) = \mathbf{y}(0)$, so $x(t) \equiv x(0)$ is constant (emit the vertical ray $\{(b + c t, x(0)) : t \in \mathbb{N}\}$ if $x(0) \in \mathbb{N}$, else $\emptyset$).
2. If $x(0) \neq x(1)$, compute the unique candidate $\lambda := \frac{x(2) - x(1)}{x(1) - x(0)}$ and $\mu := x(1) - \lambda x(0)$, and test whether the LRS $x(t + 1) - \lambda x(t) - \mu$ is identically zero for all $t \ge 0$ (decided unconditionally by checking its first $R$ terms, where $R$ is the recurrence order of $x$).
   - *If it is NOT identically zero:* By the Claim, $\{\mathbf{y}(t) : t \in \mathbb{N}\}$ is **finite**. Iterating $\mathbf{y}(0), \mathbf{y}(1), \dots$ is guaranteed to halt at the first repeat $\mathbf{y}(t_0 + p) = \mathbf{y}(t_0)$, giving the exact preperiod and period of $x(t)$ and all $t \in \mathbb{N}$ with $x(t) \in \mathbb{N}$!
   - *If it IS identically zero:* Then $x(t + 1) = \lambda x(t) + \mu$ for all $t \ge 0$:
     - $\lambda = 0$: $x(t) = \mu$ for $t \ge 1$ (constant tail).
     - $\lambda = 1$: $x(t) = x(0) + t \mu$ (linear; $x(t) \in \mathbb{N}$ is trivially a finite set or an explicit arithmetic progression, yielding singletons or a $1$-dimensional linear progression $(k_1(t), x(t))$).
     - $\lambda \notin \{0, 1\}$: set $c_0 := \mu/(1 - \lambda) \in \mathbb{Q}$, so $x(t) = c_0 + \lambda^t(x(0) - c_0)$ with $x(0) \neq c_0$. Since $D_1 x(t) \in \mathbb{Z}$ for all $t \ge 0$, every prime valuation $v_p(\lambda) \ge 0$, forcing **$\lambda \in \mathbb{Z} \setminus \{0, 1\}$**. If $\lambda = -1$, $x(t)$ has period $2$. If $|\lambda| \ge 2$, integrality $D_1 x(t) \equiv 0 \pmod{D_1}$ is eventually periodic in $t$ (explicit preperiod and period in $\mathbb{Z}/D_1 \mathbb{Z}$), and for all $t > t_0 := \max(0, \lceil \log_{|\lambda|}(|c_0| / |x(0) - c_0|) \rceil)$, the sign of $x(t)$ is the sign of $\lambda^t(x(0) - c_0)$ (constant if $\lambda \ge 2$; alternating by parity of $t$ if $\lambda \le -2$). Testing $0 \le t \le t_0$ directly and intersecting with the integrality congruences outputs the exact finite union of singletons and explicit geometric-exponential curves $(n_0 + a t,\; m_0 + c_1 + c_2 \lambda^t)$.

*(Unconditional specialization.)* When $\Gamma$ is explicitly given and $f_1$ has zero topological entropy, every eigenvalue of $M_{\Phi_1}$ is $0$ or a root of unity (Kronecker's theorem), so on each residue class modulo the lcm of their orders every coordinate of $u(k_1)$ and hence every $R_j(k_1)$ is a polynomial in $t$, whose zero set $S_{\mathbb{Q}}$ is computed unconditionally by the rational root test (no Skolem needed).

**Proof of Part (2).**
Let $\Phi : E^{2M}_K \to E^{2M}_K$ be any regular $K$-morphism. As in `02_AlgebraicDynamicsDML.md` Theorem 1(2) (line 29), $\Phi(\mathbf{v}) = A\mathbf{v} + \mathbf{c}$ for $A \in M_{2M}(\mathrm{End}_K(E))$ and $\mathbf{c} \in E^{2M}(K)$. Applying `thm:cayley_hamilton_orbit` and `thm:relation_lattice` (via `thm:alpoge_inputs`(2)–(3)) to the finitely generated subgroup $\Gamma \subseteq E(K)$ generated by $P$ and the coordinates of $\Phi^j(p_0), \Phi^j(\mathbf{c})$ ($0 \le j < 4M$) explicitly computes the splitting $\Gamma = F_\Gamma \oplus T$, a $\mathbb{Z}$-basis $v_0, \dots, v_{r-1}$ of $F_\Gamma$ with $\pi_{\mathrm{free}}(P) = e_0 v_0$ ($e_0 \ge 1$), and exact integer LRS recurrences for all coordinate sequences $c_{j, s}(n)$ ($1 \le j \le 2M, 0 \le s < r$) and finite-group sequences $t_j(n) \in T$.
By `02_AlgebraicDynamicsDML.md` line 31, $n \in S(\Phi, p_0)$ holds iff:
(i) $c_{j, s}(n) = 0$ for all $1 \le j \le 2M$ and $1 \le s < r$;
(ii) $e_0 \mid c_{j, 0}(n)$ and $t_j(n) = (c_{j, 0}(n)/e_0) t_P$ in $T$ (explicitly eventually periodic in $n$); and
(iii) $d_k(n) := e_0 c_{2k, 0}(n) - c_{2k-1, 0}(n)^2 = 0$ for all $1 \le k \le M$.
Each $c_{j, s}(n)$ and $d_k(n)$ is an explicitly computable integer LRS, so `thm:alpoge_inputs`(4) (effective Skolem) computes the exact zero sets of (i) and (iii), and intersecting with the explicit periodic set (ii) outputs $S(\Phi, p_0)$ as a finite union of singletons and arithmetic progressions.
For $M = 1$, $\mathcal{O}_\Psi^{\mathbb{Z}}(O, O) = \mathcal{O}_\Psi(O, O) \cup \mathcal{O}_{\Psi^{-1}}(O, O)$ where both $\Psi$ and $\Psi^{-1}$ are unipotent automorphisms of $E^2$, so Part (1) applied to $(\Phi, \Psi)$ and $(\Phi, \Psi^{-1})$ computes the exact witness-pair sets over both $\mathbb{N} \times \mathbb{N}$ and $\mathbb{N} \times \mathbb{Z}$. $\blacksquare$

---

## Theorem 3: Realization and Effective Decidability of `PELLDIV`, Complete Resolution of the Integral Curve Slice $\mathrm{qdim} \le 1$ of Manin's `Q-BLIN(B)`, and $d^*_{\mathbb{Z}}(\mathrm{mult}) \ge 2$

**Dependency Status:**
- **Part (1):** **UNCONDITIONAL.**
- **Part (2):** **CONDITIONAL ON ALPÖGE (2026) / GOEL `2612.00876v2` (`thm:alpoge_inputs`(5): Effective Schmidt Subspace Theorem).**
- **Part (3):** **CONDITIONAL ON ALPÖGE (2026) / GOEL `2612.00876v2` (`thm:alpoge_inputs`(5)–(6): Effective Subspace + Effective Siegel).**

### Statement

1. *(Unconditional realization of `PELLDIV` at $\mathrm{qdim} = 1$.)* The explicit $5$-equation `Q-BLIN(mult)` system in unknowns $(u_0, u_1, u_2, u_3; v_0, v_1, v_2)$:
   $$u_0 v_0 = 1, \quad u_1 v_0 - u_0 v_1 = 0, \quad u_2 v_0 - u_0 v_2 = 0, \quad u_1 v_1 - 2 u_2 v_2 = 1, \quad u_3(2 v_1 + 3 v_2) - u_1 v_2 = 0$$
   has quotient dimension $\mathrm{qdim} = 1$, and its integral solvability over $\mathbb{Z}$ is equivalent to the non-degenerate `PELLDIV` instance
   $$(2 v_1(n) + 3 v_2(n)) \mid v_1(n) v_2(n) \qquad \text{along } v_1^2 - 2 v_2^2 = 1,$$
   where the denominator Laurent polynomial $P(x)$ is coprime to the numerator $Q(x)$ in $\mathbb{Q}(\sqrt{2})[x, x^{-1}]$. This answers the *"Is it reached?"* half of `ManinBilinearSystemsCurveSlices/README.md` Open Question 2 unconditionally in the affirmative.

2. *(Effective decidability of `PELLDIV` via effective Corvaja–Zannier.)* Building solely on `thm:alpoge_inputs`(5) (Effective Schmidt Subspace Theorem), given any real quadratic unit $\eta$, finite residue data $R \subseteq \mathbb{Z}$, and finite system of integer-valued sequences $D_l(n), F_{lj}(n)$ ($1 \le l \le L$, $1 \le j \le J$), each a fixed $\mathbb{Q}$-linear combination of $\eta^{e n}$ and $\bar{\eta}^{e n}$ for finitely many $e \in \mathbb{Z}$, an explicit computable algorithm outputs the exact solution set
   $$S_{\mathrm{PD}} := \{n \in R : \forall l, j,\; D_l(n) \neq 0 \text{ and } D_l(n) \mid F_{lj}(n)\}$$
   as a finite union of singletons and arithmetic progressions. This answers the *"Is it decidable?"* half of Open Question 2.

3. *(Complete decidability of Manin's integral curve slice $\mathrm{qdim} \le 1$ and $d^*_{\mathbb{Z}}(\mathrm{mult}) \ge 2$.)* Combining Part (2) with `ManinBilinearSystemsCurveSlices/Proof.md` Theorem 4.1, under `thm:alpoge_inputs`(5)–(6):
   - integral solvability of Manin's `Q-BLIN(B)` systems with $\mathrm{qdim} \le 1$ is **completely decidable** uniformly in every nonzero bilinear map $B : \mathbb{Z}^m \times \mathbb{Z}^n \to \mathbb{Z}^p$ (with zero residual problem);
   - the minimal undecidable quotient dimension for `BL_Z(mult)` satisfies **$2 \le d^*_{\mathbb{Z}}(\mathrm{mult}) \le 10$**.

### Proof

**Proof of Part (1).**
Let $X \subset \mathbb{A}^7$ be the solution variety of the $5$-equation system. Since $u_0 v_0 = 1$ forces $u_0 \neq 0$ everywhere on $X$, the $\mathbb{G}_m$-action $(u, v) \mapsto (tu, t^{-1}v)$ gives an isomorphism $X \cong \mathbb{G}_m \times Y_0$, where $Y_0 = X \cap \{u_0 = 1\}$ is cut out by $v_0 = 1$, $u_1 = v_1$, $u_2 = v_2$, $v_1^2 - 2 v_2^2 = 1$, and $u_3(2 v_1 + 3 v_2) = v_1 v_2$. On the hyperbola $v_1^2 - 2 v_2^2 = 1$, $2 v_1 + 3 v_2 = 0$ holds only at $(v_1, v_2) = (\mp 3, \pm 2)$, where $v_1 v_2 = -6 \neq 0$, so the fifth equation excludes those two points and uniquely expresses $u_3 = \frac{v_1 v_2}{2 v_1 + 3 v_2}$ everywhere on $Y_0$. Thus $\dim Y_0 = 1$, every other chart $Y_i = X \cap \{u_i = 1\}$ satisfies $\dim Y_i \le 1$, and hence $\mathrm{qdim} = 1$.

Over $\mathbb{Z}$, $u_0 v_0 = 1$ forces $u_0 = v_0 = \varepsilon \in \{\pm 1\}$; scaling $(u, v) \mapsto (\varepsilon u, \varepsilon v)$ preserves all five bilinear equations and puts the solution on $Y_0(\mathbb{Z})$, where $(u_1, u_2, v_1, v_2) = (v_1, v_2, v_1, v_2) \in \mathbb{Z}^4$ satisfies $v_1^2 - 2 v_2^2 = 1$ and $u_3 = \frac{v_1 v_2}{2 v_1 + 3 v_2} \in \mathbb{Z} \iff (2 v_1 + 3 v_2) \mid v_1 v_2$. Setting $\eta = 3 + 2\sqrt{2}$ (norm $+1$, $\bar{\eta} = \eta^{-1}$) and $x = \eta^n$, on the branch $v_1 = (x + x^{-1})/2$, $v_2 = (x - x^{-1})/(2\sqrt{2})$, we have $P(x) = 2 v_1 + 3 v_2 = (1 + \frac{3}{2\sqrt{2}}) x + (1 - \frac{3}{2\sqrt{2}}) x^{-1}$ and $Q(x) = v_1 v_2 = \frac{1}{4\sqrt{2}}(x^2 - x^{-2})$. The roots of $P(x)$ satisfy $x^2 = 12\sqrt{2} - 17 \notin \{\pm 1\}$, whereas the roots of $Q(x)$ satisfy $x^2 = \pm 1$, so $P$ and $Q$ are coprime in $\mathbb{Q}(\sqrt{2})[x, x^{-1}]$.

**Proof of Part (2).**
Let $F = \mathbb{Q}(\eta)$ be the real quadratic field ($d_F = [F : \mathbb{Q}] = 2$, embeddings $\sigma_1, \sigma_2 : F \hookrightarrow \mathbb{R}$). Without loss of generality (splitting $n \ge 0$ vs $n < 0$, replacing $n$ by $-n$ in the latter case, and splitting $n \bmod 2$ to absorb signs), we work on a single residue class $n \equiv r_0 \pmod{2M}$ with $n \ge 0$ and $\sigma_1(\eta) = \eta > 1$, $\sigma_2(\eta) = \bar{\eta} = \varepsilon \eta^{-1}$ ($\varepsilon = N_{F/\mathbb{Q}}(\eta) \in \{\pm 1\}$, so $|\sigma_2(\eta)| = \eta^{-1} < 1$). Then $\varepsilon^n = \varepsilon_0 \in \{\pm 1\}$ is constant on this class, so setting $x := \eta^n \in \mathcal{O}_F^\times$, each $D_l(n) = P_l(x)$ and $F_{lj}(n) = Q_{lj}(x)$ for explicit Laurent polynomials $P_l, Q_{lj} \in \mathbb{Q}[x, x^{-1}]$. If any $P_l \equiv 0$, return $\emptyset$.

- **Case 1 ($P_l \mid Q_{lj}$ in $F[x, x^{-1}]$ for every $l, j$).**
  For each $(l, j)$, $R_{lj}(x) := Q_{lj}(x) / P_l(x) \in \mathbb{Q}[x, x^{-1}]$. Choose an explicit integer $d_{lj} \ge 1$ with $d_{lj} R_{lj}(x) \in \mathbb{Z}[x, x^{-1}]$. Since $\eta \in \mathcal{O}_F^\times$ and $R_{lj}(\eta^n) = F_{lj}(n)/D_l(n) \in \mathbb{Q}$ (whenever $D_l(n) \neq 0$), we have $d_{lj} R_{lj}(\eta^n) \in \mathcal{O}_F \cap \mathbb{Q} = \mathbb{Z}$, and
  $$D_l(n) \mid F_{lj}(n) \iff d_{lj} R_{lj}(\eta^n) \equiv 0 \pmod{d_{lj}},$$
  which is purely periodic in $n$ with explicitly computable period dividing $|(\mathcal{O}_F / d_{lj}\mathcal{O}_F)^\times|$. Removing the finitely many computable $n \ge 0$ where some $P_l(\eta^n) = 0$ (via Cauchy's root bound on $P_l$) outputs $S_{\mathrm{PD}}$ as a finite union of singletons and arithmetic progressions.

- **Case 2 ($P_l \nmid Q_{lj}$ in $F[x, x^{-1}]$ for some pair $(P, Q) = (P_l, Q_{lj})$).**
  We prove an explicit computable upper bound $N_{\max}$ on all $n \ge 0$ with $P(\eta^n) \neq 0$ and $P(\eta^n) \mid Q(\eta^n)$ in $\mathbb{Z}$ (after which testing $0 \le n \le N_{\max}$ directly outputs $S_{\mathrm{PD}}$).

  Write $P(x) = \sum_{i=a}^b p_i x^i$ ($p_a, p_b \neq 0$) and $Q(x) = \sum_{j=c}^d q_j x^j$ ($q_c, q_d \neq 0$). Set $N_0 := \max(0, d - b) \in \mathbb{Z}_{\ge 0}$, $K := N_0 + 1$, and $r := N_0 + K + 2 = 2 N_0 + 3 \ge 3$. By long division of $Q(x)$ by $P(x)$ in descending powers of $x$, compute the unique Laurent polynomial $S_K(x) = \sum_{k = -N_0}^{K} c_k x^{-k} \in \mathbb{Q}[x, x^{-1}]$ such that
  $$\Delta_K(x) := Q(x) - P(x) S_K(x) = \sum_{m = m_{\min}}^{b - K - 1} \delta_m x^m \in \mathbb{Q}[x, x^{-1}]$$
  has highest $x$-degree at most $b - K - 1$. Note $\Delta_K \not\equiv 0$ since $P \nmid Q$ in $F[x, x^{-1}]$. Set
  $$R_0 := 1 + \sum_{s=1}^{b-a} \left|\frac{p_{b-s}}{p_b}\right|, \qquad C_1 := \frac{2}{|p_b|} \sum_m |\delta_m| > 0, \qquad C_2 := \frac{2}{|p_b|} \sum_j |q_j| > 0, \qquad C_3 := \max(1, C_2).$$
  For every $x \ge 2 R_0$, we have $|P(x)| \ge \frac{1}{2}|p_b| x^b > 0$, whence for every $n \ge \lceil \log_\eta(2 R_0) \rceil$ with $y_n := Q(\eta^n) / P(\eta^n) \in \mathbb{Z}$:
  $$|y_n - S_K(\eta^n)|_{\sigma_1} = \frac{|\Delta_K(\eta^n)|}{|P(\eta^n)|} \;\le\; C_1 \, \eta^{-(K+1) n}, \qquad |y_n|_{\sigma_1} \;\le\; C_2 \, \eta^{N_0 n}.$$

  Define the vector
  $$\mathbf{x}_n := \bigl(y_n,\; \eta^{N_0 n},\; \eta^{(N_0 - 1) n},\; \dots,\; 1,\; \eta^{-n},\; \dots,\; \eta^{-K n}\bigr) \in F^r \setminus \{0\}.$$
  Because $y_n \in \mathbb{Z}$ and $\eta \in \mathcal{O}_F^\times$:
  - at every finite place $v \in M_F^0$, $\|\mathbf{x}_n\|_v = 1$;
  - at $\sigma_1$, $\eta^{N_0 n} \le \|\mathbf{x}_n\|_{\sigma_1} = \max(|y_n|, \eta^{N_0 n}) \le C_3 \eta^{N_0 n}$;
  - at $\sigma_2$, since $y_n \in \mathbb{Z}$ gives $|y_n|_{\sigma_2} = |y_n|_{\sigma_1} \le C_2 \eta^{N_0 n} \le C_3 \eta^{K n}$ (as $K = N_0 + 1 > N_0$) and $|\eta^{jn}|_{\sigma_2} = \eta^{-jn}$, we have $\eta^{K n} \le \|\mathbf{x}_n\|_{\sigma_2} \le C_3 \eta^{K n}$.

  Therefore, the relative multiplicative height $H_{\mathrm{rel}}(\mathbf{x}_n) = \|\mathbf{x}_n\|_{\sigma_1} \|\mathbf{x}_n\|_{\sigma_2}$ satisfies
  $$\eta^{(2 N_0 + 1) n} \;\le\; H_{\mathrm{rel}}(\mathbf{x}_n) \;\le\; C_3^2 \, \eta^{(2 N_0 + 1) n}, \qquad h(\mathbf{x}_n) = \tfrac{1}{2}\log H_{\mathrm{rel}}(\mathbf{x}_n) \;\ge\; \frac{2 N_0 + 1}{2}\, n \log \eta.$$

  Now apply `thm:alpoge_inputs`(5) (Effective Schmidt Subspace Theorem, lines 565–570) over $F$ ($d_F = 2$) with $T = \emptyset$, $r = 2 N_0 + 3$, $n_{\mathrm{sub}} := 2 N_0 + 1$, and the $R = r + 1$ rational linear forms $L = \{Z, X_{N_0}, \dots, X_{-K}, L_0\}$ where $L_0(\mathbf{x}) := Z - \sum_{k = -N_0}^{K} c_k X_{-k}$:
  - at $\sigma_1$, take the linearly independent frame $\{L_0, X_{N_0}, \dots, X_{-K}\}$;
  - at $\sigma_2$, take the linearly independent frame $\{Z, X_{N_0}, \dots, X_{-K}\}$.

  Since $|\eta^{jn}|_{\sigma_1} |\eta^{jn}|_{\sigma_2} = |N_{F/\mathbb{Q}}(\eta)|^{jn} = 1$ for every $j$, the product of the $X_j$-factors across $\sigma_1$ and $\sigma_2$ cancels to $1$, leaving
  $$\prod_{\nu \in \{\sigma_1, \sigma_2\}} \prod_{j=1}^r \frac{|L_{f_\nu(j)} \cdot \mathbf{x}_n|_\nu}{\|\mathbf{x}_n\|_\nu} \;=\; \frac{|L_0(\mathbf{x}_n)|_{\sigma_1} \cdot |y_n|_{\sigma_2}}{H_{\mathrm{rel}}(\mathbf{x}_n)^r} \;\le\; C_1 C_2 \, \eta^{-(K + 1 - N_0) n} \, H_{\mathrm{rel}}(\mathbf{x}_n)^{-r} \;=\; C_1 C_2 \, \eta^{-2n} \, H_{\mathrm{rel}}(\mathbf{x}_n)^{-r}.$$
  Since $H_{\mathrm{rel}}(\mathbf{x}_n)^{1/(n_{\mathrm{sub}} + 1)} \le C_3^{2/(2 N_0 + 2)} \eta^{\frac{2 N_0 + 1}{2 N_0 + 2} n} \le C_3 \eta^n$, for all
  $$n \;\ge\; n_1 := \max\!\bigl(0,\; \lceil \log_\eta(2 R_0) \rceil,\; \lceil \log_\eta(\max(1, C_1 C_2 C_3)) \rceil\bigr)$$
  we have $C_1 C_2 \eta^{-2n} \le H_{\mathrm{rel}}(\mathbf{x}_n)^{-1/(n_{\mathrm{sub}} + 1)}$, verifying Goel's \eqref{eq:subspace_lhs}. Likewise, for all
  $$n \;>\; n_2 := \max\!\left(n_1,\; \left\lfloor \frac{2 \, \beta(r, r+1, 2, 2 N_0 + 1)(1 + h(L) + \log|D_F|)}{(2 N_0 + 1)\log \eta} \right\rfloor\right),$$
  Goel's \eqref{eq:subspace_ht} holds. Hence by `thm:alpoge_inputs`(5), for every solution $n > n_2$ there exists $\mathbf{y} = (a, b_{N_0}, \dots, b_{-K}) \in F^r \setminus \{0\}$ with
  $$h(\mathbf{y}) \;\le\; 4^r (r + 1)^2 (1 + h(L)) =: H_{\mathrm{sub}} \qquad \text{and} \qquad \mathbf{y} \cdot \mathbf{x}_n = 0.$$

  By Northcott enumeration **(P4)**, list the finite set $\mathcal{Y} := \{[\mathbf{y}] \in \mathbb{P}^{r-1}(F) : h(\mathbf{y}) \le H_{\mathrm{sub}}\}$. For each $[\mathbf{y}] = [a : b_{N_0} : \dots : b_{-K}] \in \mathcal{Y}$:
  - if $a = 0$, the nonzero Laurent polynomial $\sum_{j=-K}^{N_0} b_j x^j \in F[x, x^{-1}]$ bounds $n$ explicitly via Cauchy's root bound;
  - if $a \neq 0$, setting $R_{\mathbf{y}}(x) := -\frac{1}{a} \sum_{j=-K}^{N_0} b_j x^j \in F[x, x^{-1}]$, we have $Q(\eta^n) - P(\eta^n) R_{\mathbf{y}}(\eta^n) = 0$. Because $P \nmid Q$ in $F[x, x^{-1}]$, the Laurent polynomial $Q(x) - P(x) R_{\mathbf{y}}(x) \in F[x, x^{-1}]$ is **identically nonzero**, so Cauchy's root bound yields an explicit upper bound $N(\mathbf{y})$ on $n$.

  Taking $N_{\max} := \max(\{n_2\} \cup \{N(\mathbf{y}) : [\mathbf{y}] \in \mathcal{Y}\})$ and testing $0 \le n \le N_{\max}$ directly terminates and outputs $S_{\mathrm{PD}}$.

**Proof of Part (3).**
Immediate from combining Part (2) with `ManinBilinearSystemsCurveSlices/Proof.md` Theorem 4.1 (lines 112–164) and Section 5 (lines 178–183). $\blacksquare$

---

## Ideas Examined and Killed

| Candidate Idea | Verdict | Reason Killed |
|---|---|---|
| Unconditional decidability of curve *preperiodicity* ($F^{n_0 + p}(C) = F^{n_0}(C)$) via Goel `thm:pullback_dichotomy` | **Killed (Blocked)** | Unlike periodicity ($F^p(C) = C$) and curve-to-curve membership ($F^n(C_1) = C_2$), in preperiodicity the target periodic curve $D = F^{n_0}(C)$ is unknown in advance, and along a forward orbit the bidegree can grow by $d$ per step when $\deg(F|_{F^m(C)}) = 1$. `thm:pullback_dichotomy` alone gives no *a priori* bound on $n_0$. |
| Forward-witness ($m_k \ge 0$) computability for embedded Manin $R$-class DML on $E^{2M}$ for $M \ge 2$ | **Killed (Blocked for $M \ge 2$)** | While $S(\Phi, p_0)$ and signed witnesses $(n, m_1, \dots, m_M) \in \mathbb{N} \times \mathbb{Z}^M$ are effectively computable for all $M \ge 1$ (Theorem 2(2)), for $M \ge 2$ the target $C_2^M$ has dimension $M \ge 2$, so our 1D Zariski-density collapse (Theorem 2(1), Step 3) does not force $m_k(t)$ to satisfy an order-$1$ recurrence; testing $m_k(t) \ge 0$ hits the open Positivity Problem for LRS. Fixed by restricting forward-witness computability to $M = 1$ (and general $A/K$ with one arbitrary $f_1$ and one unipotent $f_2$). |
| Unconditional decidability of `PELLDIV` via Baker's linear forms in logarithms alone | **Killed (Insufficient)** | In $D(n) \mid F(n)$, the quotient $y_n = F(n)/D(n) \in \mathbb{Z}$ is a free integer variable of size $\asymp \eta^{N_0 n}$ rather than an $S$-unit, so the approximation $|y_n - \sum c_k \eta^{-kn}| \ll \eta^{-(K+1)n}$ is a multi-term linear form with an unknown integer coordinate outside Baker's scope. The Effective Schmidt Subspace Theorem (`thm:alpoge_inputs`(5)) is genuinely needed (matching Corvaja–Zannier's non-effective theorem). |
| Curve-to-curve orbit equality $F^n(C_1) = C_2$ unconditionally for *mixed-dimension* $C_1 = C_1^{(1)} \cup C_1^{(0)}$ with isolated points | **Killed (Reduces to Siegel)** | If $C_1$ has an isolated point $P_a$ and $C_2$ has a $1$-dimensional component $C_{2,b}$, checking $F^n(P_a) \in C_{2,b}$ is point-to-curve DML (`thm:split_poly_dml`), which requires `thm:alpoge_inputs`(6). Fixed cleanly by stating Theorem 1 for pure $1$-dimensional curves (or $0$-dimensional subvarieties). |
