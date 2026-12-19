# Pillar 4: Rigorous Audit, Computational Verification, and New Crossovers

This report presents a line-by-line mathematical audit and symbolic/numerical verification ([`verify.py`](verify.py)) of Items **#3, #5, #6, #7, #8** covering Tanaka's quartics, lattice Yang-Mills, fractional suspension mapping spaces, Lu's exponential switching lower bound, the critical-dimension tidal inverse problem, and the quantum/stochastic channel forgetting hierarchy. Following the audit, we prove **three new publication-grade theorems** generalizing Items #7, #8, and the channel-forgetting hierarchy, and synthesize them under a unified **Invariant Blindness vs. Minimal Repair** framework.

---

## 1. Executive Audit Summary

| Item | Topic | Verdict | Key Verified Mechanics & Edge Cases |
| :--- | :--- | :--- | :--- |
| **#3** | Tanaka's quartics second eigenspace multiplicity $2 + \binom{k+2}{2}$ | **VERIFIED** (conditional on source Fourier surplus) | Mode-0 odd–odd Gram–Schmidt extension is rigorously bilinear & skew; even–even $Pf = -f \implies f = 0$ holds **iff $k \ge 1$** (confirmed by equatorial eigenvalue $-1/(k+1)$ on $\mathcal{H}_2(S^{k+1})$; fails at $k=0$ where $S^1$ has no orthonormal triple and $P|_{\mathcal{H}_2} = -1$). |
| **#5** | Lattice Yang–Mills volume-uniform Wilson-loop sign & weak-coupling crossing | **VERIFIED** (conditional on source leading coefficient) | Polymer expansion on bounded-degree link-sharing graph ($\Delta \le 4(2d-3)$) satisfies Kotecký–Preiss uniformly in $L$; weak-coupling Haar-ball restriction + convexity of $f_\Lambda(\beta)$ yields $\bar{d}(\beta) = O(\log\beta/\beta)$ and $\langle d(U_\gamma)\rangle \le A(\gamma)^2 \bar{d}(\beta) \to 0$ uniformly in $L$. |
| **#6** | Fractional suspension mapping spaces (Problem 8.1) | **VERIFIED** | Dold–Kan $H(G)$ is an $H\mathbb{Z}$-module; Carmeli's $\tau_{\ge 0}\mathrm{pic}^{\mathrm{str}}(\mathbb{S}) \simeq H\widehat{\mathbb{Z}}$ gives discrete $\mathrm{Hom}(\pi_0 G, \widehat{\mathbb{Z}})$ in degree $0$ (since $\mathrm{Hom}(\widehat{\mathbb{Z}}, \mathbb{Z}) = 0$); $L_{K(n)} H(G) \simeq 0$ for $n \ge 1$; unlocalized $\mathrm{Map}(\Sigma H\mathbb{Z}, \mathrm{pic}(\mathbb{S}_{K(1)})) \simeq \mu_{p-1}$ ($p-1$ components at odd $p$) via Rezk's height-1 logarithm fiber $\Sigma H\mu_{p-1}$. |
| **#7** | Exponential switching lower bound $\exp[(280/9 - o(1))/T^2]$ in Lu's 4D example | **VERIFIED** (all constants exact) | Completing-the-square bounds verified symbolically; Legendre $L^2$ projection $\min_{b,c}\int_0^\ell (at^2+bt+c)^2 dt = \frac{a^2}{180}\ell^5$ gives $\frac{5}{144}\ell^5$ for $|a|=5/2$; Jensen gives $K^{-4}$; $\frac{5}{4} \cdot \frac{224}{9} = \frac{280}{9}$ exact. |
| **#8** | Rotating tidal inverse problem, $d=4$ alias & quartic repair | **VERIFIED** (symbolically exact) | $E(u(z)) = \sqrt{u'(z)}\, I_d$ preserves phase $\gamma^{-1}du = I_d\,dz$ while yielding Schwarzian curvature $H = E_{uu}E^{-1} = \frac{\mathcal{S}(u)}{2(u')^2} I_d \not\equiv 0$ for any compact bump $\psi \not\equiv 0$; cubic amplitude weight $(u')^{1 - d/4} dz$ loses clock iff $d = 4$; quartic weight $(u')^{1 - d/2} dz = (u')^{-1} dz$ breaks alias. |
| **Supp.** | Quantum/stochastic forgetting bound $d^2 - 1$ & 4-state counterexample | **VERIFIED** (exact witness reconstructed) | Bell-return identity $F_{\mathrm{Bell}}(\Psi) = \frac{1}{d^2}(1 + \mathrm{Tr}_{V_0}(\Psi|_{V_0}))$ + Levitzki nilpotence gives sharp $d^2 - 1$ settling; $d \le 3$ mixtures force joint triangularization; explicit strictly positive doubly stochastic $4 \times 4$ pair $(P, Q)$ reconstructed with $(pP+(1-p)Q)^3 = J_4$, all words of length $\le 3$ having trace $1$, and $\mathrm{Tr}(PQPQ) = 83/81$, $\mathrm{Tr}(PPQQ) = 80/81$. |

---

## 2. Detailed Mathematical Audits

### 2.1 Audit of Item #3: Exact Multiplicity at Tanaka's Second Positive Eigenvalue

**Setting.** For the family of quartic hypersurfaces indexed by $k \ge 1$ in ambient space $\mathbb{R}^{k+2} \times \mathbb{R}^{k+2}$ with coordinates $(z, w)$, the Stiefel manifold $V_2(\mathbb{R}^{k+2}) = \{(e_1, e_2) \in S^{k+1} \times S^{k+1} : e_1 \perp e_2\}$ parametrizes the double cover. Conditional on the source paper's Fourier energy decomposition (strict surplus in modes $\ge 3$ and coordinate-orthogonal mode $1$, and exact equality in mode $2$ yielding the $2$-dimensional Clifford quadratic space), we audit the mode-$0$ equality classification:

1. **Mode-0 Odd–Odd Sector (Dimension $\binom{k+2}{2}$).**
   Suppose $F: V_2(\mathbb{R}^{k+2}) \to \mathbb{R}$ is fiberwise linear in $e_2 \in S(e_1^\perp)$ (i.e., $F(e_1, e_2) = L_{e_1}(e_2)$ for a linear functional $L_{e_1}$ on $e_1^\perp$) and invariant under oriented $SO(2)$-rotations of $(e_1, e_2)$. Define $\widetilde{F}: \mathbb{R}^{k+2} \times \mathbb{R}^{k+2} \to \mathbb{R}$ by $\widetilde{F}(u, v) = |u \wedge v|\, F(e_1, e_2)$ for linearly independent $u, v$ with Gram–Schmidt frame $(e_1, e_2)$, and $\widetilde{F}(u, v) = 0$ if $u, v$ are dependent.
   - *Linearity in $v$*: For fixed $u \neq 0$, write $v = \alpha e_1 + v_\perp$ with $v_\perp \in e_1^\perp$. Then $|u \wedge v| = \|u\|\|v_\perp\|$, and for $v_\perp \neq 0$, $e_2 = v_\perp / \|v_\perp\|$. Hence
     $$\widetilde{F}(u, v) = \|u\|\|v_\perp\|\, L_{e_1}(v_\perp / \|v_\perp\|) = \|u\|\, L_{e_1}(v - \langle v, e_1 \rangle e_1),$$
     which also vanishes when $v_\perp = 0$. Thus $v \mapsto \widetilde{F}(u, v)$ is linear on $\mathbb{R}^{k+2}$.
   - *Skew-symmetry*: The Gram–Schmidt frame $(e_1', e_2')$ of $(v, u)$ has opposite orientation to $(e_1, e_2)$ in $\mathrm{span}(u, v)$, hence lies in the $SO(2)$-orbit of $(e_1, -e_2)$. By $SO(2)$-invariance and oddness in the second slot (automatic from fiberwise linearity), $F(e_1', e_2') = F(e_1, -e_2) = -F(e_1, e_2)$. Since $|v \wedge u| = |u \wedge v|$, $\widetilde{F}(v, u) = -\widetilde{F}(u, v)$.
   - Skew-symmetry + linearity in the second argument implies bilinearity, so $\widetilde{F} \in \Lambda^2(\mathbb{R}^{k+2})^*$, spanned by $z_i w_j - z_j w_i$, of exact dimension $\binom{k+2}{2}$. **No gaps.**

2. **Mode-0 Even–Even Sector (Dimension $0$ for $k \ge 1$).**
   Decompose into swap-even $A_+(e_1, e_2) = A_+(e_2, e_1)$ and swap-odd $A_-(e_1, e_2) = -A_-(e_2, e_1)$. Equality imposes:
   $$\int_{S(e_1^\perp)} A_+(e_1, e_2)\, d\sigma(e_2) = 0 \quad \forall e_1 \in S^{k+1}, \qquad D_1(A_- - t A_+) = 0 \quad \left(t = \frac{c_2 - c_1}{c_1 + c_2} > 0\right).$$
   - *Edge-case audit on $k$*: For $k \ge 1$, the fiber $S(e_2^\perp) \cong S^k$ is **connected**, so $D_1(A_- - t A_+) = 0$ implies $A_-(e_1, e_2) - t A_+(e_1, e_2) = f(e_2)$ for a single function $f: S^{k+1} \to \mathbb{R}$. Swapping $e_1 \leftrightarrow e_2$ gives $-A_-(e_1, e_2) - t A_+(e_1, e_2) = f(e_1)$; adding yields $A_+(e_1, e_2) = -\frac{f(e_1) + f(e_2)}{2t}$.
   - Taking the fiberwise mean over $e_2 \in S(e_1^\perp)$ gives $f + Pf = 0$, where $(Pf)(x) = \int_{S(x^\perp)} f(y)\, d\sigma_x(y)$ is the equatorial (Funk) averaging operator on $S^{k+1}$.
   - By Jensen's inequality and symmetry of the invariant measure on $V_2(\mathbb{R}^{k+2})$,
     $$\|Pf\|_{L^2(S^{k+1})}^2 \le \|f\|_{L^2(S^{k+1})}^2,$$
     with equality iff $f$ is a.e. constant on each equatorial sphere $S(x^\perp)$, forcing $f(y) = -f(x)$ for all $x \perp y$. Since $k \ge 1 \iff k + 2 \ge 3$, an orthonormal triple $(x, y, z) \in \mathbb{R}^{k+2}$ exists, giving $f(x) = -f(y) = f(z) = -f(x) \implies f \equiv 0$.
   - *Spectral confirmation ([`verify.py`](verify.py))*: On degree-$2$ spherical harmonics $\mathcal{H}_2(S^{k+1})$, $P$ has eigenvalue $-\frac{1}{k+1}$. Thus $|{-1/(k+1)}| < 1$ for all $k \ge 1$, whereas at the degenerate boundary $k = 0$ ($S^1$, where $S^0$ is disconnected and no orthonormal triple exists), $P|_{\mathcal{H}_2(S^1)} = -1$ has a $2$-dimensional kernel ($\cos 2\theta, \sin 2\theta$). Thus $k \ge 1$ is both necessary and sufficient.

Total second eigenspace multiplicity: $2 + \binom{k+2}{2}$ ($5, 8, 12, 17, \dots$ for $k = 1, 2, 3, 4, \dots$). **Audit passed.**

---

### 2.2 Audit of Item #5: Volume-Uniform Wilson-Loop Sign and Weak-Coupling Crossing

1. **Strong-Coupling Volume-Uniformity.**
   On the periodic torus $\Lambda_L = (\mathbb{Z}/L\mathbb{Z})^d$ with compact gauge group $G$ (e.g. $SU(N)$), expand $\prod_p (1 + w_p(U_p))$ with $w_p = e^{\beta \phi(U_p)} - 1$, $\|w_p\|_\infty \le C|\beta|$ for $|\beta| \le 1$. Under product Haar measure $\prod_e dU_e$, subsets of plaquettes sharing no link factorize, giving a polymer gas on the plaquette link-sharing graph $G_\Lambda$.
   - Every plaquette has $4$ links and each link belongs to $2(d-1)$ plaquettes, so the dependency graph has uniform maximum degree $\Delta \le 4(2d - 3)$ independent of $L$.
   - A connected polymer $\Gamma$ of size $j = |\Gamma|$ has activity $|z(\Gamma)| \le (C|\beta|)^j = \eta^j$, and at most $(e\Delta)^j$ connected polymers of size $j$ contain any fixed vertex.
   - For $|\beta| < \beta_0(d, G)$ (independent of $L$), the Kotecký–Preiss convergence criterion $\sum_{\Gamma \ni v} |z(\Gamma)| e^{a|\Gamma|} \le a$ holds uniformly in $L$. Introducing a source $\lambda$ coupled to the bounded observable $W_\gamma$ ($|W_\gamma| \le N$), $\log Z_\Lambda(\beta, \lambda)$ is analytic on a volume-uniform polydisk $|\beta| < \beta_0, |\lambda| < \lambda_0$, and $\langle W_\gamma \rangle_{\Lambda_L, \beta} = \partial_\lambda|_{\lambda=0} \log Z_\Lambda(\beta, \lambda)$ sums only over connected clusters intersecting $\gamma$.
   - By Cauchy's integral formula on $|\beta| = r < \beta_0$, the Taylor remainder of order $m+1$ is bounded by $C(\gamma, r)|\beta|^{m+1}$ uniformly in $L$. For $L$ exceeding the diameter of any size-$\le m$ connected support touching $\gamma$, the first $m$ Taylor coefficients coincide with their infinite-volume values. Hence a strictly negative leading coefficient $c_m < 0$ (from the source paper) forces $\langle W_\gamma \rangle_{\Lambda_L, \beta} < 0$ on a single interval $(0, \beta_1)$ for all $L \ge L_0$, and in the $L \to \infty$ limit.

2. **Weak-Coupling Positivity and Crossing.**
   Write the normalized plaquette defect $d_p = N - \mathrm{Re}\,\mathrm{Tr}(U_p) \ge 0$, so $Z_\Lambda(\beta) = \int \exp(-\beta \sum_p d_p)\, dU$. Restricting each link $U_e$ to a geodesic Haar ball $B_\epsilon(I) \subset G$ of radius $\epsilon = \beta^{-1/2}$ gives $\mathrm{Vol}(B_\epsilon(I)) \ge c_1 \beta^{-D/2}$ ($D = \dim G$) and $d_p \le c_2 \epsilon^2 = c_2/\beta$, hence
   $$f_\Lambda(\beta) := \frac{1}{|P|} \log Z_\Lambda(\beta) \ge \frac{|E|}{|P|} \log(c_1 \beta^{-D/2}) - c_2 = -C_1 \log \beta - C_2.$$
   Since $f_\Lambda(0) = 0$, $f_\Lambda'(\beta) = -\bar{d}(\beta) \le 0$, and $f_\Lambda''(\beta) \ge 0$ (convexity of log-partition function), the mean plaquette defect $\bar{d}(\beta)$ is nonincreasing in $\beta$. Therefore
   $$-f_\Lambda(\beta) = \int_0^\beta \bar{d}(s)\, ds \ge \beta\, \bar{d}(\beta) \implies \bar{d}(\beta) \le \frac{C_1 \log\beta + C_2}{\beta} = O\!\left(\frac{\log\beta}{\beta}\right)$$
   uniformly in $L$. By translation invariance on the periodic torus, $\langle d_p \rangle_{\Lambda_L, \beta} = \bar{d}(\beta)$ for every plaquette $p$.
   For any fixed contractible loop $\gamma$ bounding a discrete surface of $A(\gamma)$ plaquettes, $U_\gamma = \prod_{i=1}^{A(\gamma)} g_i U_{p_i}^{\pm 1} g_i^{-1}$. Using the bi-invariant Hilbert–Schmidt metric $\|I - U\|_2 = \sqrt{2 d(U)}$ and triangle inequality + Cauchy–Schwarz:
   $$\langle d(U_\gamma) \rangle_{\Lambda_L, \beta} \le \left\langle \left(\sum_{i=1}^{A(\gamma)} \sqrt{d(U_{p_i})}\right)^2 \right\rangle \le A(\gamma) \sum_{i=1}^{A(\gamma)} \langle d(U_{p_i}) \rangle = A(\gamma)^2 \bar{d}(\beta) = O\!\left(\frac{A(\gamma)^2 \log\beta}{\beta}\right) \to 0$$
   uniformly in $L$. Thus $\langle \mathrm{Re}\,\mathrm{Tr}(U_\gamma) \rangle_{\Lambda_L, \beta} > 0$ for all $\beta \ge \beta_2(\gamma)$ independent of $L$, forcing a sign crossing in $[\beta_1, \beta_2]$ on every sufficiently large finite periodic volume. **Audit passed.**

---

### 2.3 Audit of Item #6: Fractional Suspension Mapping Spaces (Problem 8.1)

1. **Ordinary Sphere ($R = \mathbb{S}$).**
   The associated connective spectrum of a simplicial abelian group $G$ is its Dold–Kan Eilenberg–MacLane spectrum $H(G) \in \mathrm{Mod}_{H\mathbb{Z}}^{\ge 0}$ (not $\Sigma^\infty_+ G$). By the adjunction $\mathrm{Mod}_{H\mathbb{Z}} \rightleftarrows \mathrm{Sp}$,
   $$\mathrm{Map}_{\mathrm{Sp}}(H(G), \mathrm{pic}(\mathbb{S})) \simeq \mathrm{Map}_{H\mathbb{Z}}(H(G), \tau_{\ge 0} F(H\mathbb{Z}, \mathrm{pic}(\mathbb{S}))) = \mathrm{Map}_{H\mathbb{Z}}(H(G), \tau_{\ge 0}\mathrm{pic}^{\mathrm{str}}(\mathbb{S})).$$
   By Carmeli's computation of the strict Picard spectrum of the sphere, $\tau_{\ge 0}\mathrm{pic}^{\mathrm{str}}(\mathbb{S}) \simeq H\widehat{\mathbb{Z}}$ concentrated in degree $0$. Because $\mathrm{Hom}_{\mathrm{Ab}}(\widehat{\mathbb{Z}}, \mathbb{Z}) = 0$ (each $\mathbb{Z}_p$ is $q$-divisible for every prime $q \neq p$), the canonical degree map $\pi_0 \mathrm{pic}^{\mathrm{str}}(\mathbb{S}) \to \pi_0 \mathrm{pic}(\mathbb{S}) = \mathbb{Z}$ is identically zero: every coherent suspension has degree $0$. Since $H(G)$ is connective and $H\widehat{\mathbb{Z}}$ is discrete,
   $$\mathrm{Map}_{\mathrm{Sp}}(H(G), \mathrm{pic}(\mathbb{S})) \simeq \mathrm{Hom}_{\mathrm{Ab}}(\pi_0 G, \widehat{\mathbb{Z}})$$
   is discrete.

2. **$K(n)$-Localized Mapping Space ($n \ge 1$).**
   Since $K(n)_*(H\mathbb{Z}) = 0$ for all $n \ge 1$, every $H\mathbb{Z}$-module $H(G)$ is $K(n)$-acyclic ($L_{K(n)} H(G) \simeq 0$). Hence $\mathrm{Map}_{\mathrm{Sp}_{K(n)}}(L_{K(n)} H(G), L_{K(n)}\mathrm{pic}(R)) \simeq *$.

3. **Unlocalized Maps into $\mathrm{pic}(\mathbb{S}_{K(1)})$ at Odd Primes $p$.**
   For odd $p$, Rezk's height-$1$ logarithm $\log_{K(1)}: \mathrm{gl}_1(\mathbb{S}_{K(1)}) \to \mathbb{S}_{K(1)}$ is an equivalence on $\tau_{\ge 1}$ and on the pro-$p$ factor $1 + p\mathbb{Z}_p \subset \mathbb{Z}_p^\times = \pi_0 \mathrm{gl}_1(\mathbb{S}_{K(1)})$, with kernel the Teichmüller roots of unity $\mu_{p-1}$. Shifting to $B\mathrm{gl}_1(\mathbb{S}_{K(1)}) = \tau_{\ge 1}\mathrm{pic}(\mathbb{S}_{K(1)})$, the connective fiber of $B\log_{K(1)}: B\mathrm{gl}_1(\mathbb{S}_{K(1)}) \to B\mathbb{S}_{K(1)}$ is $\Sigma H\mu_{p-1}$. Since $B\mathbb{S}_{K(1)}$ is $K(1)$-local and $H(G)$ is $K(1)$-acyclic, $\mathrm{Map}_{\mathrm{Sp}}(H(G), B\mathbb{S}_{K(1)}) \simeq *$, leaving
   $$\mathrm{Map}_{\mathrm{Sp}}(H(G), B\mathrm{gl}_1(\mathbb{S}_{K(1)})) \simeq \mathrm{Map}_{\mathrm{Sp}}(H(G), \Sigma H\mu_{p-1}).$$
   For $G = S^1 = K(\mathbb{Z}, 1)$, we have $H(S^1) \simeq \Sigma H\mathbb{Z}$. Moreover, because $\pi_0(\Sigma H\mathbb{Z}) = 0$, every map $\Sigma H\mathbb{Z} \to \mathrm{pic}(\mathbb{S}_{K(1)})$ automatically lifts uniquely to $B\mathrm{gl}_1(\mathbb{S}_{K(1)})$ (no degree-$0$ obstruction), yielding
   $$\mathrm{Map}_{\mathrm{Sp}}(\Sigma H\mathbb{Z}, \mathrm{pic}(\mathbb{S}_{K(1)})) \simeq \mathrm{Map}_{H\mathbb{Z}}(H\mathbb{Z}, H\mu_{p-1}) \simeq \mu_{p-1},$$
   a discrete space with **exactly $p - 1$ components**. **Audit passed.**

---

### 2.4 Audit of Item #7: Exponential Switching Lower Bound in Lu's 4D Example

Every algebraic inequality and numerical constant was symbolically verified in [`verify.py`](verify.py):
1. **Energy retention inequalities**:
   - Outside cutoff: $q^2 + wyq - \left(\frac{1}{4}q^2 - \frac{1}{3}w^2 y^2\right) = \frac{3}{4}\left(q + \frac{2}{3}wy\right)^2 \ge 0$. **Exact.**
   - Inside cutoff ($u = +1$, $w = -1/2$, $y = q - 2xh$): $q^2 - \frac{1}{2}yq - \left(\frac{3}{8}q^2 - 2x^2 h^2\right) = \frac{1}{8}(q + 4xh)^2 \ge 0$; subtracting $x^2 y^2 = x^2(q-2xh)^2 \le 2\delta_a^2 q^2 + 8\delta_a^4 h^2$ retains $q^2/4 - 3\delta_a^2 h^2$ for small $\delta_a$. **Exact.**
2. **Legendre $L^2$-projection bound**:
   $$\min_{b, c \in \mathbb{R}} \int_0^\ell (a t^2 + b t + c)^2\, dt = \frac{a^2}{180}\,\ell^5.$$
   At $|a| = 5/2$, $\frac{(5/2)^2}{180} = \frac{25}{720} = \frac{5}{144}$. **Exact.**
3. **Jensen and exponential constant**:
   Summing over the $K_+ \le K$ arcs of $u = +1$ (total length $\tau/2$):
   $$\int_0^\tau Q \ge \sum_{i=1}^{K_+} \frac{5}{144}\ell_i^5 \ge \frac{5}{144}\frac{(\tau/2)^5}{K_+^4} \ge \frac{5}{144}\frac{(\tau/2)^5}{K^4}.$$
   Comparing with $\int_0^\tau Q \le C_\varepsilon \tau^{-2} \delta(\tau)^5 + O(e^{-c/\tau^3})$ where $\tau^2 \log \delta(\tau) \to -\frac{224(1-\varepsilon)}{9}$ (and noting $e^{-c/\tau^3} = o(\delta(\tau)^5)$ as $\tau \to 0^+$):
   $$K^{-4} \le C_\varepsilon' \tau^{-7} \delta(\tau)^5 \implies \liminf_{T \to 0^+} T^2 \log K_{\min}(T) \ge \frac{5}{4} \cdot \frac{224(1-\varepsilon)}{9} = \frac{280(1-\varepsilon)}{9}.$$
   Letting $\varepsilon \to 0^+$ yields $\liminf_{T \to 0^+} T^2 \log K_{\min}(T) \ge \frac{280}{9}$. **Audit passed.** *(Minor sharpening: since consecutive $u=+1$ arcs are separated by other controls, $K_+ \le \lceil K/2 \rceil$, improving the prefactor by $2^4 = 16$ without altering the exponent $280/9$.)*

---

### 2.5 Audit of Item #8: Tidal Inverse Problem, Critical Dimension $4$ Alias, and Quartic Repair

In Brinkmann/Rosen coordinates on a plane-wave spacetime of dimension $D = d + 2$ ($d$ transverse dimensions), let $E(u) \in GL(d, \mathbb{R})$ solve $E''(u) = H(u) E(u)$ with zero Wronskian $E^T E' - (E')^T E = 0$, and Rosen metric $\gamma(u) = E(u)^T E(u)$.
- **Reparametrization alias**: For a smooth compactly supported bump $\psi \in C_c^\infty(\mathbb{R}) \setminus \{0\}$ with $|\varepsilon|$ small so $u'(z) = 1 + \varepsilon \psi'(z) > 0$, set $u(z) = z + \varepsilon \psi(z)$ and $E(u(z)) = \sqrt{u'(z)}\, I_d$.
  - *Phase matching*: $\gamma(u(z))^{-1}\, du = (u'(z))^{-1} I_d \cdot u'(z)\, dz = I_d\, dz$, matching the flat phase history identically.
  - *Non-flatness via Schwarzian derivative* (verified symbolically in [`verify.py`](verify.py)):
    $$H(u(z)) = E_{uu} E^{-1} = \frac{1}{2 (u'(z))^2} \mathcal{S}(u)(z)\, I_d, \qquad \mathcal{S}(u)(z) := \frac{u'''}{u'} - \frac{3}{2}\left(\frac{u''}{u'}\right)^2.$$
    Since $u(z) \equiv z$ outside a compact interval, $\mathcal{S}(u) \equiv 0$ would force $u$ to be a Möbius transformation equal to $z$ on an open interval, hence $u(z) \equiv z$, contradicting $\psi \not\equiv 0$. Thus $H \not\equiv 0$ (curved, non-vacuum since $\mathrm{Tr}\, H = \frac{d}{2(u')^2}\mathcal{S}(u) \not\equiv 0$).
  - *Amplitude weight*: Each massless scalar mode carries the WKB-exact prefactor $|\det E(u)|^{-1/2}$, while the volume element is $\sqrt{|g|} = |\det E(u)|$. For a cubic ($p=3$) interaction, the weight is $|\det E(u)|^{1 - 3/2} du = (u'(z))^{1 - d/4} dz$, which becomes $dz$ (clock-blind!) at $d = 4$ ($D = 6$). For a quartic ($p=4$) sweep at $d = 4$, the weight is $|\det E(u)|^{1 - 4/2} du = (u'(z))^{-1} dz$, immediately recovering $u'(z)$ and breaking the alias. **Audit passed.**

---

### 2.6 Audit of Quantum/Stochastic Channel Forgetting ($d^2 - 1$) & 4-State Counterexample

1. **Trace-Zero Quotient & Levitzki Nilpotence**: For any CPTP map $\Psi$ on $M_d(\mathbb{C})$, the entanglement fidelity (Bell-return probability) with $|\Omega\rangle = d^{-1/2}\sum_{i=1}^d |ii\rangle$ satisfies $F_{\mathrm{Bell}}(\Psi) = \frac{1}{d^2}\mathrm{Tr}_{M_d}(\Psi) = \frac{1}{d^2}(1 + \mathrm{Tr}_{V_0}(\Psi|_{V_0}))$, where $V_0 = \{X \in M_d(\mathbb{C}) : \mathrm{Tr}(X) = 0\}$ has dimension $d^2 - 1$. Thus $F_{\mathrm{Bell}}(W) = 1/d^2$ for every nonempty word $W$ in a channel library $\mathcal{F}$ iff $\mathrm{Tr}_{V_0}(A) = 0$ for every element $A$ of the associative subalgebra $\mathcal{A} \subset \mathrm{End}(V_0)$ generated by $\{\Phi|_{V_0} : \Phi \in \mathcal{F}\}$. In characteristic $0$, trace-vanishing on $\mathcal{A}$ implies every element is nilpotent, hence by Levitzki's theorem $\mathcal{A}$ is simultaneously strictly upper-triangularizable and $\mathcal{A}^{d^2 - 1} = 0$.
2. **Exact Reconstruction of the 4-State Counterexample ([`verify.py`](verify.py))**: On $V_0 \cong \mathbb{R}^3$ ($d=4$), the explicit matrices
   $$A = \begin{pmatrix} 0 & 1 & 0 \\ 0 & 0 & 1 \\ 0 & 0 & 0 \end{pmatrix}, \qquad B_0 = \begin{pmatrix} 0 & 0 & 0 \\ 1 & 0 & 0 \\ 0 & -1 & 0 \end{pmatrix}$$
   satisfy $(sA + tB_0)^3 = 0$ identically for all $s, t \in \mathbb{R}$, yet $\mathrm{Tr}(AB_0AB_0) = 2$ and $\mathrm{Tr}(A^2 B_0^2) = -1$. Lifting via the orthogonal Hadamard basis $U$ of $1^\perp \subset \mathbb{R}^4$ with $\varepsilon = 1/3$ produces the **strictly positive doubly stochastic** matrices
   $$P = \frac{1}{12} \begin{pmatrix} 5 & 3 & 1 & 3 \\ 3 & 1 & 3 & 5 \\ 3 & 5 & 3 & 1 \\ 1 & 3 & 5 & 3 \end{pmatrix}, \qquad Q = \frac{1}{12} \begin{pmatrix} 3 & 1 & 5 & 3 \\ 5 & 3 & 3 & 1 \\ 3 & 5 & 1 & 3 \\ 1 & 3 & 3 & 5 \end{pmatrix},$$
   which satisfy $(pP + (1-p)Q)^3 = J_4$ for all $p \in [0, 1]$, $\mathrm{Tr}(W) = 1$ for every word $W$ of length $\le 3$, and exact fourth-order traces $\mathrm{Tr}(PQPQ) = \frac{83}{81}$ and $\mathrm{Tr}(PPQQ) = \frac{80}{81}$. **Audit passed.**

---

## 3. New Theorems and Crossovers

### Theorem 1 (General Degree-$m$ Legendre-Projection Switching-Count Lower Bound)
*Let $x(t)$ be a piecewise-constant-control trajectory on $[0, \tau]$ with $K$ constant-control arcs, of which $K_+ \le K$ active arcs have total duration $\sum_{i=1}^{K_+} \ell_i = \theta \tau$ ($\theta \in (0, 1]$). Suppose that on each active arc $I_i$ of length $\ell_i$, an active energy coordinate $q(t)$ is a polynomial of exact degree $m \ge 1$ with leading coefficient $|a_i| \ge a > 0$ (equivalently, $|q^{(m)}(t)| \ge m!\, a$ on $I_i$). Then:*
1. *(Sharp Single-Arc & Multi-Arc Energy Floor)*
   $$\int_0^\tau q(t)^2\, dt \ge a^2 C_m \frac{(\theta \tau)^{2m+1}}{K_+^{2m}} \ge a^2 C_m \frac{(\theta \tau)^{2m+1}}{K^{2m}}, \qquad C_m := \frac{1}{(2m+1)\binom{2m}{m}^2} = \frac{(m!)^4}{(2m+1)((2m)!)^2}.$$
   *Equality on each arc is attained uniquely by the shifted monic Legendre polynomial $q(t) = a_i \ell_i^m \widetilde{P}_m((t - t_i)/\ell_i)$, where $\widetilde{P}_m(s) = \frac{(m!)^2}{(2m)!} P_m(2s - 1)$.*
2. *(Universal Exponential Switching Scaling)* *If every admissible trajectory reaching a target set in time $\tau \le T$ satisfies an energy upper bound*
   $$\int_0^\tau q(t)^2\, dt \le C_\varepsilon \tau^{-\gamma} \delta(\tau)^\beta + o(\delta(\tau)^\beta), \qquad \lim_{\tau \to 0^+} \tau^\alpha \log \delta(\tau) = -\kappa(1 - \varepsilon)$$
   *for constants $\alpha, \beta, \kappa > 0$, $\gamma \in \mathbb{R}$, and arbitrarily small $\varepsilon > 0$, then the minimal arc count $K_{\min}(T)$ satisfies*
   $$\liminf_{T \to 0^+} T^\alpha \log K_{\min}(T) \ge \frac{\beta}{2m}\,\kappa.$$

**Proof.**
1. On an arc $[0, \ell]$ of length $\ell$, reparametrize $t = \ell s$ ($s \in [0, 1]$). Writing $q(\ell s) = a_i \ell^m (s^m + r(s))$ with $\deg r < m$, the unique $L^2[0, 1]$-orthogonal projection of $s^m$ onto $\mathrm{span}\{1, s, \dots, s^{m-1}\}^\perp$ is the monic shifted Legendre polynomial $\widetilde{P}_m(s) = \frac{(m!)^2}{(2m)!} P_m(2s - 1)$ (since the leading coefficient of $P_m(u)$ is $\frac{(2m)!}{2^m (m!)^2}$, hence the leading coefficient of $P_m(2s-1)$ is $\frac{(2m)!}{(m!)^2}$). Using $\int_{-1}^1 P_m(u)^2\, du = \frac{2}{2m+1}$, we obtain
   $$\min_{\deg r < m} \int_0^1 (s^m + r(s))^2\, ds = \left(\frac{(m!)^2}{(2m)!}\right)^2 \int_0^1 P_m(2s-1)^2\, ds = \frac{1}{\binom{2m}{m}^2} \cdot \frac{1}{2m+1} = C_m.$$
   Scaling back to $[0, \ell]$ multiplies by $a_i^2 \ell^{2m+1} \ge a^2 \ell^{2m+1}$. Summing over the $K_+$ active arcs and applying Jensen's inequality to the strictly convex function $\ell \mapsto \ell^{2m+1}$ on $[0, \infty)$ gives
   $$\int_0^\tau q(t)^2\, dt \ge a^2 C_m \sum_{i=1}^{K_+} \ell_i^{2m+1} \ge a^2 C_m K_+ \left(\frac{\theta \tau}{K_+}\right)^{2m+1} = a^2 C_m \frac{(\theta \tau)^{2m+1}}{K_+^{2m}}.$$
2. Comparing the lower and upper bounds for $\tau \le T$ yields $K^{-2m} \le C'_\varepsilon \tau^{-(\gamma + 2m + 1)} \delta(\tau)^\beta (1 + o(1))$. Taking logarithms, multiplying by $-\frac{\tau^\alpha}{2m}$, and using $T^\alpha \ge \tau^\alpha$ gives
   $$T^\alpha \log K \ge \tau^\alpha \log K \ge -\frac{\beta}{2m} \tau^\alpha \log \delta(\tau) - O(\tau^\alpha \log(1/\tau)) \xrightarrow{\tau \to 0^+} \frac{\beta}{2m} \kappa (1 - \varepsilon).$$
   Sending $\varepsilon \to 0^+$ completes the proof. $\blacksquare$

*Special cases verified in [`verify.py`](verify.py)*: $C_1 = \frac{1}{12}$, $C_2 = \frac{1}{180}$ (recovering Lu's $\frac{5}{144}$ and $\frac{5}{4} \cdot \frac{224}{9} = \frac{280}{9}$), $C_3 = \frac{1}{2800}$, $C_4 = \frac{1}{44100}$, $C_5 = \frac{1}{698544}$, with Stirling asymptotic $C_m \sim \frac{\pi}{2 \cdot 16^m}$.

---

### Theorem 2 (Complete Classification of Critical Dimensions for $p$-Point Tidal Sweeps & Universal Two-Sweep Repair)
*Consider a plane-wave spacetime of dimension $D = d + 2$ ($d \ge 1$ transverse dimensions) with Rosen frame $E(u) \in GL(d, \mathbb{R})$, zero Wronskian, and phase curve $M(u) = \int^u (E(s)^T E(s))^{-1}\, ds$. For any integer interaction order $p \ge 3$, the $p$-point massless scalar sweep amplitude is*
$$\mathcal{A}_p \propto \int_{-\infty}^\infty |\det E(u)|^{1 - p/2} \exp\big(i \Phi(M(u))\big)\, du.$$
*Then:*
1. *(Clock-Weight Law)* *Under any smooth reparametrization $u = u(z)$ ($u'(z) > 0$) of the recovered phase curve $M(z)$, the $p$-point amplitude measure transforms as*
   $$|\det E(u)|^{1 - p/2}\, du = \left(\det \frac{dM}{dz}\right)^{\frac{p-2}{4}} \left(u'(z)\right)^{\alpha(p, d)}\, dz, \qquad \alpha(p, d) := 1 - \frac{d(p - 2)}{4}.$$
2. *(Complete Classification of Critical Aliases)* *A $p$-point sweep admits a conformally-flat reparametrization alias $E(u(z)) = \sqrt{u'(z)}\, I_d$ ($u(z) = z + \varepsilon \psi(z)$, $\psi \in C_c^\infty(\mathbb{R}) \setminus \{0\}$) with identical free endpoints, identical phase history, identical $p$-point sweeps, and nonzero Schwarzian curvature $H(u(z)) = \frac{\mathcal{S}(u)(z)}{2(u'(z))^2} I_d \not\equiv 0$ **if and only if** $\alpha(p, d) = 0$, i.e.,*
   $$d = d_{\mathrm{crit}}(p) := \frac{4}{p - 2}.$$
   *Across all integers $p \ge 3$ and $d \ge 1$, there are **precisely three** critical pairs:*
   $$(p, d) \in \{(3, 4),\; (4, 2),\; (6, 1)\} \qquad (\text{spacetime dimensions } D = 6,\; 4,\; 3).$$
   *In particular, quintic ($p = 5$) and all higher-order ($p \ge 7$) sweeps have **no** critical alias in any integer dimension.*
3. *(Universal Two-Sweep Repair)* *In every transverse dimension $d \ge 1$, any two distinct sweep orders $p_1 \neq p_2$ ($p_1, p_2 \ge 3$) satisfy $\alpha(p_1, d) \neq \alpha(p_2, d)$, so at least one of the two exponents is nonzero and the combined $(p_1, p_2)$ sweep uniquely determines the physical clock $u(z)$.*

**Proof.**
1. Since $M'(u) = (E(u)^T E(u))^{-1}$, we have $\det M'(u) = |\det E(u)|^{-2}$. By the chain rule, $M'(u) = \frac{1}{u'(z)} \frac{dM}{dz}$, so $\det M'(u) = (u'(z))^{-d} \det \frac{dM}{dz}$, hence $|\det E(u)| = (u'(z))^{d/2} (\det \frac{dM}{dz})^{-1/2}$. Raising to the power $1 - p/2 = -\frac{p-2}{2}$ and multiplying by $du = u'(z)\, dz$ yields
   $$|\det E(u)|^{1 - p/2}\, du = \left(\det \frac{dM}{dz}\right)^{\frac{p-2}{4}} \left(u'(z)\right)^{1 - \frac{d(p-2)}{4}}\, dz.$$
2. When $\alpha(p, d) \neq 0$, knowing $M(z)$ (hence $\det \frac{dM}{dz} > 0$) and the amplitude density as a function of $z$ recovers $(u'(z))^{\alpha(p, d)}$, hence $u'(z) > 0$, hence $u(z)$ uniquely from its endpoint normalization. When $\alpha(p, d) = 0 \iff d(p-2) = 4$, $u'(z)$ cancels identically. Setting $E(u(z)) = \sqrt{u'(z)}\, I_d$ with $u(z) = z + \varepsilon \psi(z)$ gives $M(z) = z I_d$, exact flat $p$-point sweeps, and curvature $H(u(z)) = E_{uu} E^{-1} = \frac{\mathcal{S}(u)(z)}{2(u'(z))^2} I_d \not\equiv 0$ (since $\psi \not\equiv 0$ is compactly supported, $u$ cannot be Möbius). The positive integer divisors of $4$ are $p - 2 \in \{1, 2, 4\}$, yielding the exact list $(p, d) \in \{(3, 4), (4, 2), (6, 1)\}$.
3. For fixed $d \ge 1$, $p \mapsto \alpha(p, d) = 1 - \frac{d}{4}(p - 2)$ is strictly decreasing in $p$, so $\alpha(p_1, d)$ and $\alpha(p_2, d)$ cannot both vanish for $p_1 \neq p_2$. $\blacksquare$

*(Remark: Notice that $(p, d) = (4, 2)$ corresponds to $4$-dimensional spacetime $D = 4$ with quartic $\phi^4$ interaction—the exact conformal-invariance dimension of massless $\phi^4$ theory! Likewise $(3, 4)$ is conformal $\phi^3$ in $D = 6$, and $(6, 1)$ is conformal $\phi^6$ in $D = 3$. The tidal reparametrization alias is precisely the plane-wave manifestation of classical conformal invariance of $\phi^p$ theory in $D = \frac{2p}{p-2}$ spacetime dimensions!)*

---

### Theorem 3 (Exact Quantum vs. Classical Nilpotent Forgetting Hierarchy & Minimal Ordered-vs-Mixture Obstruction)
*Let $\mathcal{F}$ be a finite library of channels acting on a $d$-level classical register (stochastic matrices, $\dim V_0 = d - 1$) or a $d$-dimensional quantum register (CPTP maps on $M_d(\mathbb{C})$, $\dim V_0 = d^2 - 1$).*
1. *(Sharp Quadratic Separation in Exact Forgetting)* *Every nonempty word $W \in \mathcal{F}^+$ satisfies $F_{\mathrm{Bell}}(W) = 1/d^2$ (classically, $\mathrm{Tr}(W) = 1$) if and only if every word of length $L_{\max}$ is completely forgetful (a replacer channel), where*
   $$L_{\max}^{\mathrm{classical}}(d) = d - 1, \qquad L_{\max}^{\mathrm{quantum}}(d) = d^2 - 1.$$
   *Both bounds are sharp even for a single strictly interior channel: for any $d \ge 2$, choosing a real $(d^2-1) \times (d^2-1)$ single-Jordan-block nilpotent operator $N$ on the traceless Hermitian subspace $V_0^{\mathrm{Herm}}$ and setting $\Phi_\varepsilon(\rho) = \frac{I}{d}\mathrm{Tr}(\rho) + \varepsilon N(\rho - \frac{I}{d}\mathrm{Tr}(\rho))$ yields a strictly interior CPTP channel (for sufficiently small $\varepsilon > 0$, since $C(\Phi_0) = \frac{1}{d^2} I_{d^2} \succ 0$) satisfying $F_{\mathrm{Bell}}(\Phi_\varepsilon^k) = 1/d^2$ for all $k \ge 1$, $\Phi_\varepsilon^{d^2-2}|_{V_0} \neq 0$, and $\Phi_\varepsilon^{d^2-1}|_{V_0} = 0$.*
   *(Contrast with Wielandt's bound for primitive channels: primitive full-rank settling scales as $(d-1)^2 + 1$ classically vs. $(d^2 - d + 1)d^2 = O(d^4)$ quantumly [Sanz–Pérez-García–Wolf–Cirac], whereas exact nilpotent forgetting drops to $d - 1$ vs. $d^2 - 1$, preserving the quadratic classical-to-quantum state-space dimension separation.)*
2. *(Exact Dimension Threshold for Mixture Blindness)* *Testing all convex mixtures $\sum_i p_i \Phi_i$ at all powers forces joint nilpotence on $V_0$ **if and only if** $\dim V_0 \le 2$ (i.e., $d \le 3$ classically, and no nontrivial quantum dimension since $d^2 - 1 \ge 3$ for all $d \ge 2$). At the minimal threshold $\dim V_0 = 3$ ($d = 4$ classically; $d = 2$ qubit quantumly), there exist strictly interior pairs $(P, Q)$ (and entanglement-breaking qubit channels $(\Phi_P, \Phi_Q)$ via Bloch-sphere identification $V_0^{\mathrm{Herm}}(M_2) \cong \mathbb{R}^3$) such that every convex mixture forgets in $3$ steps, every ordered word of length $\le 3$ has trace $1$ (Bell-return $1/4$), and yet ordered length-$4$ words fail with exact universal ratio*
   $$\mathrm{Tr}_{V_0}(ABAB) = -2\,\mathrm{Tr}_{V_0}(A^2 B^2) \neq 0.$$

**Proof.**
1. Necessity and sufficiency follow from $F_{\mathrm{Bell}}(W) = \frac{1}{d^2}(1 + \mathrm{Tr}_{V_0}(W|_{V_0}))$ and Levitzki's theorem as audited in Section 2.6. For sharpness, the Choi matrix $C(\Phi_\varepsilon) = \frac{1}{d^2} I_{d^2} + \varepsilon C(N)$ is Hermitian and strictly positive definite for $|\varepsilon| < (d^2 \|C(N)\|_{\mathrm{op}})^{-1}$, so $\Phi_\varepsilon$ is a strictly interior CPTP map with $\Phi_\varepsilon|_{V_0} = \varepsilon N$ of exact nilpotency index $d^2 - 1$. (Verified numerically for $d = 2$, $\varepsilon = 0.2$ in [`verify.py`](verify.py).)
2. For $\dim V_0 \le 2$, if $A, B \in M_2(\mathbb{C})$ are nilpotent and every $pA + (1-p)B$ is nilpotent, then $0 = \det(pA + (1-p)B) = -p(1-p)\mathrm{Tr}(AB)$, so $\mathrm{Tr}(AB) = 0$. Putting $A \neq 0$ in Jordan form $\left(\begin{smallmatrix} 0 & 1 \\ 0 & 0 \end{smallmatrix}\right)$ forces $B_{21} = \mathrm{Tr}(AB) = 0$, and $\det(B) = -B_{11}^2 = 0$ forces $B$ to be strictly upper-triangular in the same basis, hence $\langle A, B \rangle^2 = 0$.
   For $\dim V_0 = 3$, if $(sA + tB)^3 = 0$ identically, then $(sA + tB)^4 = 0$ identically; extracting the $s^2 t^2$ coefficient of $\mathrm{Tr}((sA+tB)^4) = 0$ gives $4\mathrm{Tr}(A^2 B^2) + 2\mathrm{Tr}(ABAB) = 0$, forcing the exact ratio $\mathrm{Tr}(ABAB) = -2\mathrm{Tr}(A^2 B^2)$. The explicit pair $(A, B_0)$ from Section 2.6 realizes $\mathrm{Tr}(AB_0AB_0) = 2$, $\mathrm{Tr}(A^2 B_0^2) = -1$, lifting both to the strictly positive doubly stochastic $4 \times 4$ matrices $(P, Q)$ with traces $83/81$ and $80/81$, and to entanglement-breaking qubit channels on the Bloch ball for small $\varepsilon > 0$. $\blacksquare$

---

## 4. Crossover Synthesis: The Universal Principle of Invariant Blindness vs. Minimal Repair

Across all six audited results, a single structural duality emerges: **a reduced invariant or local test is maximally informative precisely when its blind spot (kernel/alias) is completely classified, revealing the minimal additional probe that repairs it.**

| Domain / Item | Reduced Test / Invariant | Exact Blind Spot (Obstruction) | Sharp Threshold | Minimal Repair |
| :--- | :--- | :--- | :--- | :--- |
| **#3 Spectral Geometry** | Equatorial averaging $Pf = -f$ on $S^{k+1}$ | Degree-$2$ harmonics $\mathcal{H}_2(S^1)$ | $k = 0$ vs. $k \ge 1$ | Orthonormal triple ($k + 2 \ge 3$) kills kernel |
| **#5 Lattice Gauge Theory** | Finite-volume strong-coupling Taylor jet | Wrap-around clusters / weak-coupling sign | $|\beta| < \beta_0(d, G)$ | Polymer locality (strong) + Haar-ball convexity (weak) |
| **#6 Chromatic Homotopy** | $K(1)$-localized mapping space | Teichmüller roots $\mu_{p-1} = \ker(\log_{K(1)})$ | Odd prime $p$ | Unlocalized height-1 logarithm fiber $\Sigma H\mu_{p-1}$ |
| **#7 Sub-Riemannian Control** | Small-excursion energy ceiling $\int Q$ | Degree-$m$ polynomial drift on constant arcs | $\ell^{2m+1}$ ($m = 2 \Rightarrow \frac{280}{9}$) | Legendre $L^2$-projection + Jensen ($K^{-2m}$) |
| **#8 Plane-Wave Inverse** | Single $p$-point scalar sweep | Conformal clock alias $E = \sqrt{u'} I_d$ | $d = \frac{4}{p-2} \in \{4, 2, 1\}$ | Second sweep order $p_2 \neq p_1$ or vacuum ODE $\mathcal{S}(u)=0$ |
| **Supp. Channel Forgetting** | All fixed convex mixtures $(pP+(1-p)Q)^k$ | Noncommutative length-$4$ words ($ABAB$ vs $A^2B^2$) | $\dim V_0 = 3$ ($d=4$ class., $d=2$ quant.) | Ordered word algebra trace / span closure ($L_{\max} = d^2 - 1$) |
