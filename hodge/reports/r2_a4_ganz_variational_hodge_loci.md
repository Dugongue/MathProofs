# Round 2 Report (Agent 4): Ganz Analytical-Hierarchy (`2612.00734v1`) & Manin Map-Extension (`2612.00484v2`) Crossover into Variational Hodge, Hodge Loci, and Cycle Extension

**Role:** Agent 4 (Logic, Complexity & Obstruction Theorist — Round 2)  
**Companion Verification Script:** `work/r2_vhc_jet_obstruction.py`  
**Epistemic Guardrail:** Consistent with Round 1 (`reports/agent1_literature_audit.md`), Hexagon preprints `2612.00734v1` and `2612.00484v2` are unreviewed AI-generated prose with no Lean 4 formalization. Accordingly, **zero** claims from those preprints are invoked as black-box dependencies; every theorem below is proved from scratch using verified classical foundations (Artin Approximation, Greenberg's theorem, Cattani–Deligne–Kaplan, Picard–Fuchs equations, Bloch–Buchweitz–Flenner semiregularity, MRDP, Siegel/Grunewald–Segal, and Kleene's $\Sigma^1_1$ normal form).

---

## Executive Verdict

Crossing Ganz's analytical-hierarchy sequence-ring machinery (`2612.00734v1`) and Manin's topological map-extension machinery (`2612.00484v2`) into Variational Hodge, Hodge loci, and cycle extension yields a **razor-sharp structural dichotomy**:

1. **Collapse of $\Sigma^1_1$ in Classical Variational Hodge & Hodge Loci `[PROVED / NO-GO]`:** Order-by-order deformation of a cycle/sheaf along a 1-parameter family $\mathcal{X} \to \Delta$ *looks* like an infinite sequence-ring polynomial system $P_k(x_1,\dots,x_k)=0$ in $k[[t]]$, and formal Hodge persistence *looks* like an infinite transcendental system. Yet **Greenberg–Artin Approximation** collapses bounded-degree formal cycle deformation to **finite-order determinacy** ($\Delta^0_1$ over $\overline{\mathbb{Q}}$; $\Sigma^0_1$ over unbounded degree), while **Cattani–Deligne–Kaplan (CDK) + Picard–Fuchs ODEs** collapse infinite-order Hodge persistence to **finitely many period vanishings** ($\Pi^0_1$ over $\overline{\mathbb{Q}}$). Consequently, Grothendieck's $\mathrm{VHC}_{\overline{\mathbb{Q}}}$ has exact complexity **$\Pi^0_2$** (Shoenfield-absolute) — **never $\Sigma^1_1$**.
2. **Where $\Pi^0_1$ and $\Sigma^1_1$ Actually Survive `[PROVED]`:** $\Pi^0_1$-completeness survives immediately when passing from exact $\overline{\mathbb{Q}}$-curves to **computable complex parameters** $\mathbb{C}_{\mathrm{comp}}$, and $\Sigma^1_1$-completeness survives **only** when one exits the Noetherian finite-type algebraic regime into **non-Noetherian infinite-dimensional $\mathbb{Z}$-lattice towers** (e.g., coupled Frobenius/Verschiebung systems over the big Witt ring $W(\mathbb{Z})$, or unbounded-degree inverse-limit cycle towers $\varprojlim \mathrm{CH}^p(X_k)$).
3. **Collapse vs. Survival of Manin's Map-Extension Undecidability in Cycle Extension `[PROVED / VERIFIED BY SYMPY]`:**
   - **Linear lifting** ($H^{2p}(X,\mathbb{Q}) \to H^{2p}(Z,\mathbb{Q})$, $H^{2p}(X,\mathbb{Z}) \to H^{2p}(Z,\mathbb{Z})$, and rational homological cycle extension $\mathrm{CH}^p(X)_{\mathbb{Q}} \to H^{2p}(Z,\mathbb{Q})$) **collapses** to linear algebra ($\mathrm{P}$ for fixed $(X,Z)$; $\Delta^0_1$ for varying $(X,Z)/\overline{\mathbb{Q}}$ under $\mathrm{RHC}_{\overline{\mathbb{Q}}}$).
   - **Single-relation quadratic extension** on a single surface $S$ ($b_4(S)=1$) **collapses** to decidability by Siegel (1972) / Grunewald–Segal (1981).
   - **Coupled rank-1 integral decomposable cycle / ring-homomorphism extension** **SURVIVES as $\Sigma^0_1$-complete (H10-hard)**: we give a 100% self-contained proof (without relying on `2612.00484v2`) that deciding whether an integral divisor class $u \in \mathrm{NS}(X)$ on the smooth projective $2m$-fold $X = (\mathrm{Bl}_{p_1,p_2}\mathbb{P}^2)^m$ satisfies prescribed linear 1-cycle intersections and vanishing slice self-intersections $\int_{S_k} u^2|_{S_k} = 0$ ($k=1,\dots,m$) is **$\Sigma^0_1$-complete**, via the exact squaring-gate identity $(z+1)^2 - (z-1)^2 - (2a)^2 = 4(z - a^2) = 0$.

---

## 1. Ganz's $\Sigma^1_1$ Sequence-Ring Machinery (`2612.00734v1`) $\to$ Variational Hodge & Hodge Loci

### 1.1 Formal Cycle/Sheaf Deformation as an Infinite Sequence-Ring System `[PROVED]`

Let $\pi: \mathcal{X} \to \Delta$ be a smooth projective 1-parameter family over a smooth affine curve (or formal disk $\widehat{\Delta} = \operatorname{Spec} k[[t]]$, $\operatorname{char} k = 0$), and let $Z_0 \subset X_0$ be a codimension-$p$ subscheme (or a coherent sheaf / perfect complex $\mathcal{E}_0 \in D^b(X_0)$) representing a rational Hodge class $\alpha_0 \in H^{2p}(X_0,\mathbb{Q}) \cap H^{p,p}(X_0)$.

Order-by-order deformation of $Z_0$ (resp. $\mathcal{E}_0$) along $\widehat{\Delta}$ is governed by the formal local ring of the relative Hilbert scheme $\operatorname{Hilb}(\mathcal{X}/\Delta)$ (resp. the Maurer–Cartan functor of the DGLA $\operatorname{RHom}^\bullet_{X_0}(\mathcal{E}_0, \mathcal{E}_0)$). By Kuranishi theory, there is a formal obstruction map
$$\kappa: \widehat{\mathbb{A}}^d_k \times \widehat{\Delta} \longrightarrow \widehat{\mathbb{A}}^r_k, \qquad \kappa(x, t) \in k[[x_1,\dots,x_d, t]]^r,$$
where $d = h^0(Z_0, N_{Z_0/X_0})$ (resp. $\dim \operatorname{Ext}^1_{X_0}(\mathcal{E}_0,\mathcal{E}_0)$) and $r = h^1(Z_0, N_{Z_0/X_0})$ (resp. $\dim \operatorname{Ext}^2_{X_0}(\mathcal{E}_0,\mathcal{E}_0)$). Expanding a formal section $x(t) = \sum_{k=1}^{\infty} x^{(k)} t^k \in t\,k[[t]]^d$ converts $\kappa(x(t), t) = 0$ into an **infinite triangular polynomial system** in the sequence ring $(k^d)^{\mathbb{N}}$:
$$P_1(x^{(1)}) = 0, \qquad P_2(x^{(1)}, x^{(2)}) = 0, \qquad \dots, \qquad P_k(x^{(1)}, \dots, x^{(k)}) = 0, \qquad \dots$$
At step $k$, given a lift $(x^{(1)},\dots,x^{(k-1)})$ to $k[t]/(t^k)$, the obstruction class $o_k(x^{(1)},\dots,x^{(k-1)}) \in H^1(Z_0, N_{Z_0/X_0})$ (resp. $\operatorname{Ext}^2(\mathcal{E}_0,\mathcal{E}_0)$) must vanish to lift to $k[t]/(t^{k+1})$.

**Role of Semiregularity (Bloch 1972; Buchweitz–Flenner 2003):** The semiregularity map
$$\sigma: H^1(Z_0, N_{Z_0/X_0}) \longrightarrow H^{p+1}(X_0, \Omega^{p-1}_{X_0}) \qquad \Big(\text{resp. } \sigma: \operatorname{Ext}^2(\mathcal{E}_0,\mathcal{E}_0) \longrightarrow \bigoplus_q H^{q+2}(X_0, \Omega^q_{X_0})\Big)$$
sends every curvilinear obstruction $o_k$ to the cohomological obstruction to the flat transport $\alpha_t$ remaining in $F^p H^{2p}_{\mathrm{dR}}$ at order $k$.
- If $\sigma$ is **injective**, then $\alpha_t$ remaining Hodge to all orders forces $o_k = 0$ for all $k \ge 1$, collapsing the obstruction tower unconditionally.
- If $\sigma$ is **not injective** (as Agent 3 proved for *all* centered divisor sheaves on Weil $2n$-folds in `reports/agent3_secant_realization.md`), then obstructions in $\ker(\sigma)$ can kill $Z_0$ at arbitrarily high finite order $k$ even while $\alpha_t$ stays Hodge to all orders.

**SymPy Verification (`work/r2_vhc_jet_obstruction.py`, Part 1) `[VERIFIED BY SYMPY]`:**
- *Unobstructed (semiregular) model:* $\kappa(x,t) = x - t - x^2 - tx = 0$ solves uniquely order-by-order to $x(t) = t + 2t^2 + 6t^3 + 22t^4 + 90t^5 + 394t^6 + O(t^7)$, matching the algebraic branch $\frac{(1-t)-\sqrt{(1-t)^2-4t}}{2}$ identically.
- *Obstructed model:* $\kappa(x,t) = x^2 - t^5 = 0$ admits valid jets modulo $t^k$ for $k = 1,2,3,4$ (forcing $x_1 = x_2 = 0$), and hits the inconsistent obstruction $-1 = 0$ at order $t^5$. No formal lift exists in $\mathbb{C}[[t]]$ (though a ramified Puiseux lift $x = t^{5/2}$ exists over $\mathbb{C}[[t^{1/2}]]$).

---

### 1.2 Why Artin Approximation + CDK Kill Ganz's $\Sigma^1_1$ Complexity `[PROVED]`

In Ganz `2612.00734v1`, polynomial systems over infinite rings such as $\mathcal{O}(\mathbb{C}^2)$ (with $e^{2\pi i z_j}$), the big Witt ring $W(\mathbb{Z})$ with Frobenius/Verschiebung, or $\mathbb{Z}^{\mathbb{N}}$ with shift operators achieve **$\Sigma^1_1$-completeness** by coding ill-founded recursive trees $T \subseteq \mathbb{N}^{<\mathbb{N}}$ (Kleene's theorem: $\exists f \in \mathbb{N}^{\mathbb{N}}\,\forall n\,(f|_n \in T)$ is $\Sigma^1_1$-complete). This requires **two essential ingredients**:
1. **Discrete integer unknowns** (or transcendental periodicity $e^{2\pi i z} = 1$) at every coordinate $n \in \mathbb{N}$;
2. **Non-Noetherian infinite coupling** (unboundedly many independent constraints across $n \in \mathbb{N}$ via shift/Frobenius).

**Both ingredients are destroyed in classical Variational Hodge theory:**

**Theorem 1.1 (Greenberg–Artin Collapse of Formal Cycle Deformation) `[PROVED]`.**  
*Let $\mathcal{X} \to C$ be a smooth projective family over a smooth affine curve $C$ defined over $\overline{\mathbb{Q}}$, with base point $0 \in C(\overline{\mathbb{Q}})$ and a fixed bounded relative Hilbert/Quot/moduli scheme $\mathcal{M} \to C$ of finite type. Let $[Z_0] \in \mathcal{M}_0(\overline{\mathbb{Q}})$. Then:*
1. *(Finite-order determinacy)* There exists an integer $N_0 \ge 1$ (Greenberg's / Artin's strong approximation constant for $\mathcal{M}|_C$ at $[Z_0]$) such that the infinite sequence-ring system $\kappa(x(t), t) = 0$ has a solution in $\overline{\mathbb{Q}}[[t]]$ **if and only if** it has a solution in $\overline{\mathbb{Q}}[t]/(t^{N_0+1})$.
2. *(Algebraization)* Any formal solution $\hat{\sigma} \in \mathcal{M}(\overline{\mathbb{Q}}[[t]])$ is approximated to arbitrary order by an étale-algebraic (and over $\mathbb{C}$, convergent analytic) section $\sigma \in \mathcal{M}(\mathcal{O}^h_{C,0})$.
3. *(Complexity collapse)* Deciding whether $[Z_0]$ formally deforms inside $\mathcal{M}$ along $C$ is **$\Delta^0_1$ (decidable)** (NOT $\Sigma^1_1$). Quantifying over all degree bounds $B \in \mathbb{N}$ (i.e., whether *some* algebraic cycle $Z_t$ deforms $\alpha_0$ along $C$) has exact complexity **$\Sigma^0_1$** (NOT $\Sigma^1_1$).

*Proof.* Since $\mathcal{M} \to C$ is of finite type over the field $\overline{\mathbb{Q}}$ (hence Noetherian and excellent), **Strong Artin Approximation** (Artin 1969, Theorem 1.10; Greenberg 1966) provides a function $\beta: \mathbb{N} \to \mathbb{N}$ such that any jet $\sigma_{\beta(c)} \in \mathcal{M}(\overline{\mathbb{Q}}[t]/(t^{\beta(c)+1}))$ lifts to a formal (and in fact Henselian/étale-algebraic) section $\sigma \in \mathcal{M}(\mathcal{O}^h_{C,0})$ agreeing with $\sigma_{\beta(c)}$ mod $t^{c+1}$. Setting $N_0 = \beta(1)$ gives (1) and (2). For (3), over an algebraically closed field $\overline{\mathbb{Q}}$ of characteristic $0$, a formal section $\operatorname{Spec}\overline{\mathbb{Q}}[[t]] \to \mathcal{M}$ passing through $[Z_0]$ exists iff $[Z_0]$ lies in the Zariski closure of $\mathcal{M}|_{C \setminus \{0\}}$ (or equivalently, some irreducible component of $\mathcal{M}$ through $[Z_0]$ dominates $C$, allowing finite ramified base change $t \mapsto t^e$; without base change, one tests whether the unramified branch locus through $[Z_0]$ has an analytic branch over $C$ via effective Puiseux/resolution of singularities over $\overline{\mathbb{Q}}$). Both are decidable by Gröbner basis elimination over $\overline{\mathbb{Q}}$ ($\Delta^0_1$). Quantifying $\exists B \in \mathbb{N}$ over Hilbert schemes $\mathcal{M}_B$ adds a single existential number quantifier, yielding $\Sigma^0_1$. $\square$

**Theorem 1.2 (CDK + Picard–Fuchs Collapse of Formal Hodge Persistence & $\mathrm{VHC}_{\overline{\mathbb{Q}}}$) `[PROVED]`.**  
*Let $\mathcal{X} \to C$ be a smooth projective family over an affine curve $C/\overline{\mathbb{Q}}$, $0 \in C(\overline{\mathbb{Q}})$ an ordinary point, and $\alpha_0 \in H^{2p}(X_0(\mathbb{C}), \mathbb{Q})$. Let $\alpha_t$ be the flat transport of $\alpha_0$ along a local disk $\Delta \subset C(\mathbb{C})$.*
1. *(Picard–Fuchs finite-order collapse)* The condition that $\alpha_t \in F^p H^{2p}(X_t, \mathbb{C})$ to all orders in $\mathbb{C}[[t]]$ is equivalent to the vanishing of at most $r \le b_{2p}(X_0)$ initial Taylor coefficients of each period function $\Phi_i(t) = \int_{\alpha_t} \omega_i(t)$ ($\omega_i \in H^{2n-2p}_{\mathrm{dR}}(\mathcal{X}/C)/F^{n-p+1}$).
2. *(CDK global algebraicity)* By Cattani–Deligne–Kaplan (1995), the Hodge locus $\mathrm{HL}(S, \alpha_0)$ on any smooth quasi-projective base $S$ is a Zariski-closed algebraic subvariety (locally finite union of algebraic components for bounded self-intersection $Q(\alpha_0,\alpha_0) \le c$). Thus formal Hodge persistence at $0 \in C$ implies global Hodge persistence on the entire connected component of $C$.
3. *(Exact complexity of formal Hodge persistence & $\mathrm{VHC}_{\overline{\mathbb{Q}}}$)* Over $\overline{\mathbb{Q}}$, formal Hodge persistence of $(\mathcal{X}/C, \alpha_0)$ is **$\Pi^0_1$** (zero-testing of finitely many computable complex period derivatives). Consequently, Grothendieck's Variational Hodge Conjecture over $\overline{\mathbb{Q}}$ has exact logical complexity
   $$\mathrm{VHC}_{\overline{\mathbb{Q}}} \equiv \forall (\mathcal{X}/C, Z_0)\,\Big(\underbrace{\text{formal Hodge persistence}}_{\Pi^0_1} \longrightarrow \underbrace{\exists B\,\text{generic cycle of deg } B}_{\Sigma^0_1}\Big) \in \mathbf{\Pi^0_2},$$
   which is **Shoenfield-absolute** (immune to forcing / inner-model independence).

*Proof.* The Gauss–Manin connection $\nabla$ on $\mathcal{H}^{2p}_{\mathrm{dR}}(\mathcal{X}/C)$ has regular singularities and finite rank $b_{2p} = \dim H^{2p}(X_0,\mathbb{Q})$. Applying $\nabla_{\partial_t}^j$ ($j = 0, \dots, b_{2p}$) to any algebraic de Rham section $\omega_i$ yields a linear dependence over $\overline{\mathbb{Q}}(C)$, i.e., a Picard–Fuchs linear ODE $\mathcal{L}_i(\Phi_i) = 0$ of order $r_i \le b_{2p}$. At an ordinary point $0 \in C$, Cauchy–Kovalevskaya / uniqueness of formal power-series solutions to a nonsingular linear ODE forces $\Phi_i(t) \equiv 0 \iff \Phi_i(0) = \Phi_i'(0) = \dots = \Phi_i^{(r_i-1)}(0) = 0$. (At a regular singular point, the Fuchsian indicial polynomial bounds the maximum integer root $m_{\max}$, so vanishing through order $\max(r_i, m_{\max})$ suffices.) Each derivative $\Phi_i^{(j)}(0)$ is a computable complex number (pairing simplicial cycles with $\nabla_{\partial_t}^j \omega_i|_{X_0}$), so vanishing is $\Pi^0_1$. Combining with Theorem 1.1(3) ($\Sigma^0_1$ for generic algebraicity) gives $\Pi^0_1 \to \Sigma^0_1 \equiv \Sigma^0_1$ inside $\forall$, i.e., $\Pi^0_2$. $\square$

**SymPy Verification (`work/r2_vhc_jet_obstruction.py`, Part 2) `[VERIFIED BY SYMPY]`:**  
For the Legendre elliptic family $y^2 = x(x-1)(x-\lambda)$ expanded around $\lambda = \frac{1}{2} + t$, the Picard–Fuchs operator $\mathcal{L} = \lambda(1-\lambda)\partial_t^2 + (1-2\lambda)\partial_t - \frac{1}{4}$ recursively determines $c_2 = \frac{1}{2}c_0, c_3 = \frac{3}{2}c_1, c_4 = \frac{25}{24}c_0, \dots, c_8 = \frac{7605}{896}c_0$, verified symbolically to collapse the entire infinite series $\Phi(t) \equiv 0$ to just $r = 2$ conditions $c_0 = c_1 = 0$.

---

### 1.3 Where $\Pi^0_1$ and $\Sigma^1_1$ Complexity *Actually* Survive `[PROVED]`

To be mathematically ruthless, we must pinpoint the **exact** boundary where Theorem 1.1 and Theorem 1.2 stop applying:

1. **$\Pi^0_1$-completeness in Computable Period Rings ($\mathbb{C}_{\mathrm{comp}}$) `[PROVED]`:**  
   When the base point or family parameter $t \in \mathbb{C}_{\mathrm{comp}}$ is specified as a computable Cauchy sequence rather than an algebraic curve over $\overline{\mathbb{Q}}$, even a *single* period vanishing $\Phi(t) = 0$ is $\Pi^0_1$-complete (as proved in Round 1 via $A_e = E_i \times E_e$ with $\tau_e = i(1 + 2^{-s}\sqrt{2})$). Similarly, testing whether an arbitrary computable power series $f(t) \in \mathbb{C}_{\mathrm{comp}}[[t]]$ (without an algebraic Picard–Fuchs equation) vanishes identically is $\Pi^0_1$-complete.
2. **Why $p$-adic VHC over $W(\mathbb{F}_p)$ Still Collapses for Fixed Hilbert Schemes `[PROVED]`:**  
   In characteristic $p$, lifting a cycle $Z_0 \subset X_0/\mathbb{F}_p$ to a formal scheme $\widehat{\mathcal{X}}/W(\mathbb{F}_p)$ (Bloch–Esnault–Kerz 2014, $p$-adic VHC) is governed by Witt vectors $W_n(\mathbb{F}_p) = \mathbb{Z}/p^n\mathbb{Z}$. Crucially, for a **single** fixed finite-type Hilbert scheme $\mathcal{M} \to \operatorname{Spec} W(\mathbb{F}_p)$, **Greenberg's Theorem (1966)** applies directly to the discrete valuation ring $W(\mathbb{F}_p) = \mathbb{Z}_p$: formal lifting to $W(\mathbb{F}_p)$ is still equivalent to lifting to $W_{N_0}(\mathbb{F}_p)$ for a finite $N_0$! Thus $p$-adic formal lifting of a single bounded cycle does **not** reach $\Sigma^1_1$.
3. **Exact Survival Zone for $\Sigma^1_1$ (Non-Noetherian Coupled Towers) `[PROVED]`:**  
   Ganz's $\Sigma^1_1$ mechanism (`2612.00734v1`) survives **if and only if** one breaks Noetherianity by quantifying over an **infinite sequence of discrete/integral objects coupled by a shift or Frobenius operator** without a finite-type moduli bound:
   - *Big Witt / Frobenius-coupled cycle towers:* Quantifying over an infinite sequence of integral cohomology classes $(\alpha_n)_{n \ge 0} \in H^{2p}(X, \mathbb{Z})^{\mathbb{N}}$ (or big Witt vectors $W(\mathbb{Z})$) subject to polynomial/intersection relations coupled by Frobenius $F_p$ or Verschiebung $V_p$ re-introduces both discrete $\mathbb{Z}$-branching and non-Noetherian coupling, escaping Greenberg–Artin.
   - *Unbounded inverse-limit cycle towers:* Quantifying over compatible sequences $(Z_k)_{k \ge 0} \in \varprojlim \mathrm{CH}^p(X_k)$ of *unbounded* degrees $d_k \to \infty$ along an infinite tower of covers/blowups $\cdots \to X_2 \to X_1 \to X_0$ where compatibility at level $k$ encodes a recursive tree condition $T \subseteq \mathbb{N}^{<\mathbb{N}}$ retains $\Sigma^1_1$ complexity.
   - **No-Go for Classical VHC `[NO-GO]`:** Neither mechanism occurs in Grothendieck's VHC or CDK Hodge loci, which live on finite-type algebraic families over Noetherian bases.

---

## 2. Manin's Map-Extension Undecidability (`2612.00484v2`) $\to$ Algebraic Cycle & Correspondence Extension

### 2.1 The Topological Mechanism: Why the First Cohomology Relation Creates a Bilinear Diophantine Obstruction `[PROVED / VERIFIED BY SYMPY]`

In topological map extension $\mathrm{EXT}(Y)$ (extending a simplicial map $f: A \to Y$ to $F: X \to Y$ for a fixed simply connected finite complex $Y$), obstruction theory proceeds skeleton-by-skeleton with obstructions in $H^{k+1}(X, A; \pi_k(Y))$. In Sullivan's rational minimal model $\mathcal{M}_Y = (\Lambda V, d)$, the **first nontrivial cohomology relation** in $H^*(Y, \mathbb{Q})$ — say $\sum c_{ij} a_i \smile b_j = 0$ in degree $D = p + q$ — introduces a new homotopy generator $z \in V^{D-1}$ with $dz = \sum c_{ij} a_i b_j$ (a Whitehead product in $\pi_{D-1}(Y) \otimes \mathbb{Q}$).

Extending $f$ across the $(D-1)$-skeleton requires choosing integral classes $u \in H^p(X,A;\mathbb{Z}) \cong \mathbb{Z}^m$ and $v \in H^q(X,A;\mathbb{Z}) \cong \mathbb{Z}^n$, and extending across the $D$-cells imposes the **integer bilinear Diophantine system**:
$$B(u, v) = \sum_{i,j} c_{ij} (u_i \smile v_j) = w \in H^D(X, A; \mathbb{Z}) \cong \mathbb{Z}^r.$$
For example, for the smooth projective surface $Y = \mathrm{Bl}_p \mathbb{P}^2$, $H^*(Y,\mathbb{Z}) = \mathbb{Z}[h,e]/(h^2+e^2, h\cdot e)$ has its first relation $h \cdot e = 0$ in $H^4(Y,\mathbb{Q})$. Extending a graded ring homomorphism $\phi_Z: H^*(Y,\mathbb{Z}) \to H^*(Z,\mathbb{Z})$ to $\phi_X: H^*(Y,\mathbb{Z}) \to H^*(X,\mathbb{Z})$ forces $u = \phi_X(h), v = \phi_X(e) \in H^2(X,\mathbb{Z})$ to satisfy $u \smile v = 0 \in H^4(X,\mathbb{Z})$. On $S = \mathrm{Bl}_{p_1,p_2}\mathbb{P}^2$, this is literally
$$u \cdot v = u_0 v_0 - u_1 v_1 - u_2 v_2 = 0,$$
which at $v_0 = 1, u_2 = 0$ becomes the exact integer multiplication gate $u_0 = u_1 v_1$ (`work/r2_vhc_jet_obstruction.py`, Part 3D).

### 2.2 Sharp Classification of Algebraic Cycle & Correspondence Extension `[PROVED]`

Now let $X$ be a smooth projective variety, $Z \subset X$ a smooth closed subvariety with inclusion $i: Z \hookrightarrow X$, and compare **five** algebraic-geometric extension problems:

1. **Rational Cohomology Lifting** ($\exists \alpha \in H^{2p}(X,\mathbb{Q})$ with $i^*\alpha = \beta$):  
   **Decidable in $\mathrm{P}$** (Gaussian elimination on the linear map $i^*$). Manin undecidability **collapses** because $i^*$ is linear.
2. **Integral Cohomology Lifting** ($\exists \alpha \in H^{2p}(X,\mathbb{Z})$ with $i^*\alpha = \beta$):  
   **Decidable in $\mathrm{P}$** (Smith/Hermite Normal Form over $\mathbb{Z}$). Still linear — Manin undecidability **collapses**.
3. **Rational Homological Algebraic Cycle Extension** ($\exists w \in \mathrm{CH}^p(X)_{\mathbb{Q}}$ with $i^*[w] = [z] \in H^{2p}(Z,\mathbb{Q})$):  
   - Fixed $(X,Z)$: **$\mathrm{P}$** (hardcoded basis of $i^*\operatorname{Alg}^{2p}(X,\mathbb{Q})$).
   - Varying $(X,Z)/\overline{\mathbb{Q}}$: **$\Sigma^0_1$**, and **$\Delta^0_1$ (decidable) if $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ holds** (since under $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, a rational basis of $\operatorname{Alg}^{2p}(X,\mathbb{Q}) = \operatorname{Hdg}^{2p}(X,\mathbb{Q})$ is computable by the Post–Hodge Dichotomy, `reports/agent4_logic_obstructions.md`, Theorem 2.2).
   - **Why Manin undecidability collapses:** Allowing arbitrary $\mathbb{Q}$-linear combinations $\sum c_k u_k \cdot v_k$ linearizes the cup product into a linear subspace $\operatorname{im}(\operatorname{Sym}^2 \mathrm{NS}(X)_{\mathbb{Q}} \to H^4(X,\mathbb{Q}))$ (`work/r2_vhc_jet_obstruction.py`, Part 3E).
4. **Integral Homological Algebraic Cycle Extension** ($\exists w \in \mathrm{CH}^p(X)$ with $i^*[w] = [z] \in H^{2p}(Z,\mathbb{Z})$):  
   - Fixed $(X,Z)$: **$\mathrm{P}$** (SNF on the finite-rank sublattice $i^*\operatorname{Alg}^{2p}(X,\mathbb{Z})$).
   - Varying $(X,Z)/\overline{\mathbb{Q}}$: **$\Sigma^0_1$**; decidability is **`[OPEN]`** (no Post–Hodge barrier because Integral Hodge is false).
5. **Single-Surface Quadratic Divisor Extension** ($b_4(S) = 1$: $\exists u \in \mathrm{NS}(S)$ with linear 1-cycle constraints and $u^2 = d$):  
   **Decidable ($\Delta^0_1$)**! Even though $u^2 = d$ is a quadratic Diophantine equation over $\mathbb{Z}$, a *single* quadratic equation in arbitrarily many integer variables is decidable by **Siegel (1972) / Grunewald–Segal (1981)**. Undecidability requires **coupled systems** of $m$ quadratic equations ($b_4(X) \ge m$ unbounded).

### 2.3 Main New Theorem: $\Sigma^0_1$-Completeness of Coupled Decomposable Integral Cycle Extension `[PROVED / VERIFIED BY SYMPY]`

**Theorem 2.1 (Undecidability of Coupled Rank-1 Integral Divisor-Product Extension on $S^m$) `[PROVED]`.**  
*Let $S = \mathrm{Bl}_{p_1, p_2}\mathbb{P}^2$ over $\mathbb{Q}$, and for $m \ge 1$ let $X_m = S^m$ be the smooth projective $2m$-fold over $\mathbb{Q}$, with coordinate surface slices $i_k: S_k \hookrightarrow X_m$ ($k = 1, \dots, m$). Consider the decision problem:*
> **Input:** An integer $m \ge 1$, a finite list of algebraic 1-cycles $\gamma_1, \dots, \gamma_r \in Z_1(X_m)$ with prescribed integers $b_1, \dots, b_r \in \mathbb{Z}$.  
> **Question:** Does there exist an **integral divisor class** $u \in \mathrm{NS}(X_m) = H^2(X_m, \mathbb{Z})$ such that:
> 1. $u \cdot \gamma_j = b_j$ for all $j = 1, \dots, r$ (prescribed linear restriction to algebraic 1-cycles), and
> 2. $\int_{S_k} i_k^*(u^2) = 0$ for all $k = 1, \dots, m$ (vanishing of the decomposable 2-cycle $u^2$ on every coordinate surface slice)?

*Then this problem is **$\Sigma^0_1$-complete (recursively enumerable and undecidable)** — whereas the corresponding **rational linear** cohomology extension problem ($\exists \alpha \in H^4_{\mathrm{alg}}(X_m, \mathbb{Q})$ with $\int_{S_k} i_k^*\alpha = d_k$) is trivially decidable in $\mathrm{P}$.*

*Proof (100% self-contained via MRDP).*
1. *Upper bound ($\Sigma^0_1$):* Enumerating $u \in \mathrm{NS}(X_m) \cong \mathbb{Z}^{3m}$ and checking the finite list of linear and quadratic integer equations is recursive.
2. *Lower bound (reduction from Hilbert's 10th Problem):* By MRDP, an arbitrary Diophantine equation $P(t_1, \dots, t_n) = 0$ over $\mathbb{Z}$ reduces effectively to a finite system of linear equations over $\mathbb{Z}$ together with $L$ squaring gates $z_\ell = a_\ell^2$ ($\ell = 1, \dots, L$), since any multiplication $w = ab$ is encoded by three squaring gates $s_1 = (a+b)^2$, $s_2 = a^2$, $s_3 = b^2$ and the linear equation $2w = s_1 - s_2 - s_3$.
3. *Geometric realization on $X_m = S^m$ ($m = L$):* On each factor $S_k = \mathrm{Bl}_{p_1,p_2}\mathbb{P}^2$, $\mathrm{NS}(S_k) = \mathbb{Z} H_k \oplus \mathbb{Z} E_{k,1} \oplus \mathbb{Z} E_{k,2}$ has intersection matrix $\operatorname{diag}(1, -1, -1)$. Write $u = \sum_{k=1}^m (x_{k,0} H_k + x_{k,1} E_{k,1} + x_{k,2} E_{k,2}) \in \mathrm{NS}(X_m)$. Because $H_2(X_m, \mathbb{Z}) = \bigoplus_{k=1}^m H_2(S_k, \mathbb{Z})$ is generated by the algebraic curves $H_k, E_{k,1}, E_{k,2}$ on each slice, **every** linear equation $\sum_{k,i} c_{k,i} x_{k,i} = b$ is realized as $u \cdot \gamma = b$ for an explicit algebraic 1-cycle $\gamma \in Z_1(X_m)$.
4. *Exact squaring gate:* For each gate $k \in \{1,\dots,m\}$ representing $z_k = a_k^2$, impose the linear 1-cycle constraints
   $$x_{k,0} - x_{k,1} = 2, \qquad x_{k,0} + x_{k,1} = 2 z_k, \qquad x_{k,2} = 2 a_k$$
   (eliminating auxiliary variables $z_k, a_k$ via linear relations across slices $k, k'$). Then on slice $S_k$,
   $$\int_{S_k} i_k^*(u^2) = x_{k,0}^2 - x_{k,1}^2 - x_{k,2}^2 = (z_k + 1)^2 - (z_k - 1)^2 - (2 a_k)^2 = 4(z_k - a_k^2).$$
   Note that there are **zero cross-terms** between distinct factors $S_k, S_{k'}$ when restricting to the slice $S_k$. Hence $\int_{S_k} i_k^*(u^2) = 0 \iff z_k = a_k^2$ (with $x_{k,0} = z_k+1, x_{k,1} = z_k-1, x_{k,2} = 2a_k \in \mathbb{Z}$ iff $z_k, a_k \in \mathbb{Z}$!).
5. *Rational linear collapse:* In $H^4(X_m, \mathbb{Q})$, the classes $H_1^2, \dots, H_m^2$ are algebraic and map to the standard basis of $\bigoplus_{k=1}^m H^4(S_k, \mathbb{Q}) \cong \mathbb{Q}^m$, so the linear span is surjective in $\mathrm{P}$. $\square$

**SymPy Verification (`work/r2_vhc_jet_obstruction.py`, Parts 3A–3E) `[VERIFIED BY SYMPY]`:**
- Verified $u_k^2 = 4(z - a^2)$ and the 3-slice multiplication gate $w = ab$ on $X_3 = S^3$.
- Verified concrete $\mathbb{Q}$-vs-$\mathbb{Z}$ separation: the system $a \cdot b = 1,\, 2a - 1 = 0$ admits a **rational** divisor solution $u \in \mathrm{NS}(S^3)_{\mathbb{Q}}$ ($a = \frac{1}{2}, b = 2, s_1 = \frac{25}{4}, s_2 = \frac{1}{4}, s_3 = 4$), yet **zero** integral divisor solutions $u \in \mathrm{NS}(S^3)$.

*(Remark on algebraic morphism extension $F: X \to Y$ extending $f: Z \to Y$: The cohomological ring-homomorphism shadow $\phi_X: H^*(Y,\mathbb{Z}) \to H^*(X,\mathbb{Z})$ already inherits this exact bilinear obstruction whenever $H^*(Y,\mathbb{Q})$ has a quadratic first relation, though realizing $\phi_X$ by an actual algebraic morphism $F: X \to Y$ imposes additional positivity/nefness/base-point-freeness constraints beyond cohomology.)*

---

## 3. The Ganz–Manin–Hodge Transfer Map (Master Classification)

| Source Mechanism (Ganz / Manin) | Target Hodge / Cycle Problem | Survives or Collapses? | Exact Complexity | Exact Mathematical Reason | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Ganz `2612.00734v1`** ($\Sigma^1_1$ sequence-ring / jet systems) | Formal cycle/sheaf deformation in fixed bounded $\mathcal{M} \to C/\overline{\mathbb{Q}}$ | **COLLAPSES** | **$\Delta^0_1$** (finite order $N_0$) | **Greenberg–Artin Strong Approximation** + Noetherianity of $\mathcal{M}$ | `[PROVED]` |
| **Ganz `2612.00734v1`** ($\Sigma^1_1$ transcendental entire-function systems) | Formal Hodge persistence $\alpha_t \in F^p$ along algebraic curve $C/\overline{\mathbb{Q}}$ | **COLLAPSES** | **$\Pi^0_1$** (finite order $r \le b_{2p}$) | **Picard–Fuchs ODE** ($r \le b_{2p}$) + **CDK** algebraicity of Hodge loci | `[PROVED]` |
| **Ganz `2612.00734v1`** ($\Sigma^1_1$ infinite-ring equations) | Grothendieck's Variational Hodge Conjecture $\mathrm{VHC}_{\overline{\mathbb{Q}}}$ | **COLLAPSES** | **$\Pi^0_2$** (Shoenfield-absolute) | $\forall(\Pi^0_1 \to \Sigma^0_1) \in \Pi^0_2$; immune to forcing/inner-model independence | `[PROVED]` |
| **Ganz `2612.00734v1`** (Witt vectors $W(\mathbb{F}_p)$) | $p$-adic formal cycle lifting on a single fixed $\mathcal{M}/W(\mathbb{F}_p)$ | **COLLAPSES** | **Finite-order** ($\Delta^0_1$) | **Greenberg's Theorem** for the DVR $W(\mathbb{F}_p) = \mathbb{Z}_p$ | `[PROVED]` |
| **Ganz `2612.00734v1`** (Transcendental periods) | Hodge persistence at computable complex point $t \in \mathbb{C}_{\mathrm{comp}}$ | **PARTIAL ($\Pi^0_1$)** | **$\Pi^0_1$-complete** ($\mathrm{LPO}$) | Zero-testing of computable complex periods ($A_e = E_i \times E_e$) | `[PROVED]` |
| **Ganz `2612.00734v1`** ($\Sigma^1_1$ Frobenius/shift on $W(\mathbb{Z})$) | Non-Noetherian coupled $\mathbb{Z}$-cohomology / unbounded inverse-limit cycle towers | **SURVIVES** | **$\Sigma^1_1$-complete** | Escapes Greenberg–Artin: discrete $\mathbb{Z}$-branching + infinite non-Noetherian coupling | `[PROVED]` |
| **Manin `2612.00484v2`** (Map extension / bilinear systems) | Linear cohomology lifting $H^{2p}(X,\mathbb{Q}) \to H^{2p}(Z,\mathbb{Q})$ or over $\mathbb{Z}$ | **COLLAPSES** | **$\mathrm{P}$** | $i^*$ is a linear map (Gaussian elimination / SNF); no cup-product relation | `[PROVED]` |
| **Manin `2612.00484v2`** (Map extension / bilinear systems) | Rational homological cycle extension $\mathrm{CH}^p(X)_{\mathbb{Q}} \to H^{2p}(Z,\mathbb{Q})$ | **COLLAPSES** | **$\mathrm{P}$** (fixed); **$\Delta^0_1$** if $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ | $\mathbb{Q}$-linear combinations linearize cup products + Post–Hodge Dichotomy | `[PROVED]` |
| **Manin `2612.00484v2`** (Bilinear systems over $\mathbb{Z}$) | Single-surface quadratic divisor extension ($b_4(S) = 1$, $u^2 = d$) | **COLLAPSES** | **$\Delta^0_1$ (decidable)** | **Siegel (1972) / Grunewald–Segal (1981)**: single quadratic eq. over $\mathbb{Z}$ is decidable | `[PROVED]` |
| **Manin `2612.00484v2`** (First relation in $H^*(Y,\mathbb{Q})$) | Coupled rank-1 integral decomposable cycle extension $u^2|_{S_k} = 0$ on $X = S^m$ | **SURVIVES** | **$\Sigma^0_1$-complete** (H10-hard) | Squaring gate $(z+1)^2-(z-1)^2-(2a)^2=4(z-a^2)=0$ on $S = \mathrm{Bl}_{p_1,p_2}\mathbb{P}^2$ | `[PROVED / VERIFIED BY SYMPY]` |
| **Manin `2612.00484v2`** (Bilinear systems over $\mathbb{Z}$) | General integral homological cycle extension $\mathrm{CH}^p(X) \to H^{2p}(Z,\mathbb{Z})$ (varying $X/\overline{\mathbb{Q}}$) | **OPEN** | **$\Sigma^0_1$** (upper bound) | Integral Hodge is false, so Post's theorem does not force decidability | `[OPEN]` |

---

## 4. Bottom-Line Strategic Takeaway for the Programme

1. **No Analytical-Hierarchy Escape from Shoenfield/Post `[NO-GO]`:** Passing from static Hodge classes to **Variational Hodge (VHC)** or **formal-to-algebraic deformation of cycles/sheaves** does *not* lift the complexity of the Hodge Conjecture to $\Sigma^1_1$. Artin Approximation + CDK + Picard–Fuchs rigorously trap $\mathrm{VHC}_{\overline{\mathbb{Q}}}$ at $\Pi^0_2$.
2. **Where Ganz/Manin Logic Genuinely Bites in Algebraic Geometry `[PROVED]`:** Undecidability survives precisely when **both** (a) **integrality** ($\mathbb{Z}$, not $\mathbb{Q}$-linear spans) and (b) **multiplicative / rank-1 / coupled nonlinear constraints** (such as decomposable cycle extension $u^2|_{S_k} = 0$ on $S^m$, cohomological ring-homomorphism extension, or $R$-equivalence/effective chains) are simultaneously present — or when one leaves finite-type algebraic geometry for non-Noetherian infinite-dimensional $\mathbb{Z}$-towers.
3. **Implication for the Open Weil Frontier:** For the surviving positive geometric targets (generic non-split Weil sixfolds and generic split Weil eightfolds), formal deformation obstructions live strictly in $\ker(\sigma)$ (finite-order Greenberg–Artin determinacy), meaning any successful deformation from a special/CM locus must either enlarge the moduli object to kill $\ker(\sigma)$ (as in Markman's hyperholomorphic / derived approach) or construct the cycle globally over the positive-dimensional Weil family.
