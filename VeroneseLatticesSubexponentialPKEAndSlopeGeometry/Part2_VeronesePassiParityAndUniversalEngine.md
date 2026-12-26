# Part II: Veronese–Passi Architecture, Polynomial-Test Optimality, Parity Filtration, and Universal Engine

This part proves five theorems analyzing the Veronese lattice $\operatorname{Ver}_t(L) \cong I(L)/I(L)^{t+1}$, the one-variable integer-valued polynomial test, Gaussian hypercontractivity, parity-filtered degree supports, and the Universal Engine observation-quotient structure of Hair–Sahai (`arXiv:2612.40922`, Sections 3, 4, 6; cited as **[HS26]**), connecting directly to `../OneValueIntegralPairings/Scalar.md`.

---

## Theorem 2.1 (Three-Regime Polynomial-Test Sharpness, $q=2$ Hypercontractivity Optimality, and Single-Determinant Barrier)

For $h \ge 1$ and $R > 0$, let $\operatorname{Int}_0(\mathbb{Z})_{\le h} = \{ f(u) = \sum_{i=1}^h c_i u^i \in \mathbb{Q}[u] : f(\mathbb{Z}) \subseteq \mathbb{Z} \}$, $B_R(f) = \sum_{i=1}^h |c_i| R^i$, and
$$
\mu(h, R) := \min_{f \in \operatorname{Int}_0(\mathbb{Z})_{\le h} \setminus \{0\}} B_R(f), \qquad \Lambda_{h, R} := \big\{ (c_1 R, c_2 R^2, \dots, c_h R^h) : f \in \operatorname{Int}_0(\mathbb{Z})_{\le h} \big\} \subset \mathbb{R}^h.
$$

**(a) Exact Barnes-$G$ Determinant, Geometric-Mean Optimality, and Three-Regime Bounds.**
1. The exact normalized determinant of $\Lambda_{h, R}$ is
   $$
   \det(\Lambda_{h, R})^{1/h} = \left(\prod_{j=1}^h \frac{R^j}{j!}\right)^{1/h} = \frac{R^{(h+1)/2}}{G(h+2)^{1/h}} = \left(\frac{e^{3/2} R}{h}\right)^{(h+1)/2} \cdot \Theta\!\left(h^{-1/2}\right),
   $$
   where $G$ is the Barnes $G$-function. For **any** $h$ linearly independent polynomials $f_1, \dots, f_h \in \operatorname{Int}_0(\mathbb{Z})_{\le h}$,
   $$
   \left(\prod_{k=1}^h B_R(f_k)\right)^{1/h} \ge \det(\Lambda_{h, R})^{1/h} = \left(\frac{e^{3/2} R}{h}\right)^{(h+1)/2} \cdot \Theta\!\left(h^{-1/2}\right).
   $$
2. Unconditionally, for **every** nonzero $f \in \operatorname{Int}_0(\mathbb{Z})_{\le h}$ of exact degree $d \le h$ and every $R > 0$,
   $$
   B_R(f) \ge \max\!\left( \frac{R^d}{d!},\; \begin{cases} \left(\dfrac{R}{\lceil h/2 \rceil}\right)^h & \text{if } 0 < R \le \lceil h/2 \rceil, \\[8pt] \dfrac{R}{\lceil h/2 \rceil} & \text{if } R \ge \lceil h/2 \rceil. \end{cases} \right)
   $$
   Consequently, $\mu(h, R)$ exhibits three asymptotic regimes:
   - *Tiny-$R$* ($0 < R < h^{-(h+1)/(h-1)}$): $f(u) = u^h$ gives $\mu(h, R) \le R^h \ll (R/h)^{(h+1)/2}$.
   - *Large-$R$* ($R \ge \lceil h/2 \rceil$): $f(u) = u$ gives $\frac{R}{\lceil h/2 \rceil} \le \mu(h, R) \le R \ll (R/h)^{(h+1)/2}$.
   - *Intermediate ([HS26]) regime* ($1 \le R \ll h$): $\left(\frac{2R}{h+1}\right)^h \le \mu(h, R) \le C^h \left(\frac{R}{h}\right)^{(h+1)/2}$.

**(b) Exact Optimality of $q = 2$ in Gaussian Hypercontractivity.** Replacing $a^2 \le a^4$ in [HS26, Lemma 3.5] by $|a|^2 \le |a|^{2q}$ ($q > 1$) via Nelson–Bonami hypercontractivity $\|U\|_{L^{2q}} \le (2q-1)^{t/2}\|U\|_{L^2}$ gives
$$
\|Z(\tau \mathbf{X})\|_{L^2} \ge \left(\frac{1 - e^{-10n}}{1 + e^{-10n}}\right)^{\frac{1}{2(q-1)}} \phi(q)^{-t}, \qquad \phi(q) := (2q - 1)^{\frac{q}{2(q-1)}},
$$
with smoothing scale $\tau \ge 8\sqrt{\max(n, qt)}/\lambda_1(L)$ (for integer $q \ge 2$). The base $\phi(q)$ is **strictly increasing** on $(1, \infty)$ with $\lim_{q \to 1^+} \phi(q) = e$. Thus among all integers $q \ge 2$, **$q = 2$ ($\phi(2) = 3$) is uniquely optimal**, and even $q \to 1^+$ improves the base at most from $3$ to $e$, leaving the degree exponent $\beta$ unchanged.

**(c) Unconditional Barrier for the Single-Determinant Projection Method.** If a one-variable test $f \in \operatorname{Int}_0(\mathbb{Z})_{\le t} \setminus \{0\}$ achieves $B_R(f) \le C^t (R/t)^{\gamma t}$ at $R = \Theta(\sqrt{(n + qt)t}/n^\kappa)$ (fixed $q \ge 2$), then the single-determinant check $\ln \lambda_1(\pi_S \operatorname{Ver}_t(L)) > \ln \operatorname{rk}(\pi_S \operatorname{Ver}_t(L)) + t$ succeeds at $t = \Theta(n^\beta)$ iff $\beta \ge \beta(\gamma) := 1 - \frac{2\gamma}{2+\gamma}\kappa$. For $\gamma = 1/2$, no fixed $q \ge 2$ changes $\beta(1/2) = 1 - \frac{2}{5}\kappa$; and unconditionally across all nonzero $f \in \operatorname{Int}_0(\mathbb{Z})_{\le t}$, Part (a) forces $\gamma \le 1$, hence
$$
\beta \ge \beta(1) = 1 - \frac{2}{3}\kappa > 1 - \kappa \qquad \text{for every } \kappa \in (0, 1).
$$
Thus no single-determinant one-variable projection test can ever reach the $\beta = 1 - \kappa$ frontier of [HS26, Section 6].

### Proof
**(a)** In the binomial basis $\{\binom{u}{j}\}_{j=1}^h$, $\Lambda_{h, R}$ is triangular with diagonal entries $R^j/j!$, so $\det(\Lambda_{h, R}) = R^{h(h+1)/2}/G(h+2)$. Using Stirling's formula and Euler–Maclaurin,
$$
\sum_{j=1}^h \ln(j!) = \sum_{j=1}^h \Bigl(\bigl(j+\tfrac{1}{2}\bigr)\ln j - j + \tfrac{1}{2}\ln(2\pi) + O(1/j)\Bigr) = \frac{h(h+2)}{2}\ln h - \frac{3}{4}h^2 + O(h),
$$
so $\frac{1}{h}\ln\det(\Lambda_{h, R}) = \frac{h+1}{2}\ln(e^{3/2}R/h) - \frac{1}{2}\ln h + O(1)$, giving the $\Theta(h^{-1/2})$ factor. Hadamard's inequality with $\|w_k\|_2 \le \|w_k\|_1 = B_R(f_k)$ yields the geometric-mean lower bound. For the pointwise lower bound: $d! c_d = \Delta^d f(0) \in \mathbb{Z}\setminus\{0\}$ gives $B_R(f) \ge R^d/d!$; and letting $S_h \subset \mathbb{Z}\setminus\{0\}$ be the $h$ smallest-magnitude nonzero integers ($|u| \le \lceil h/2\rceil$), $f$ cannot vanish on $\{0\}\cup S_h$ (degree $\le h$), so $|f(u_0)| \ge 1$ for some $u_0 \in S_h$, whence $1 \le |f(u_0)| \le B_R(f)\max_{1\le i\le h}(|u_0|/R)^i$.

**(b)** For $Q = Z^q$ (degree $\le qt$), directional derivatives have Gaussian $L^2$ norm $\le \sqrt{qt}$, so Poisson summation holds with error $e^{-10n}$ for $\tau \ge 8\sqrt{\max(n,qt)}/\lambda_1(L)$. Combining $|Z|^2 \le |Z|^{2q}$ with Nelson–Bonami $\|Z\|_{L^{2q}}^{2q} \le (2q-1)^{qt} A^q$ yields the lower bound with base $\phi(q)$. Substituting $x = 2q-1 > 1$, $2\ln\phi(q) = \frac{x+1}{x-1}\ln x =: g(x)$ has derivative $g'(x) = \frac{x^2-1-2x\ln x}{x(x-1)^2} > 0$ (since $h(x)=x^2-1-2x\ln x$ has $h(1)=h'(1)=0$ and $h''(x)=2-2/x > 0$), with $\lim_{x\to 1^+}g(x)=2$.

**(c)** Comparing $\ln\lambda_1 \ge \gamma t((\kappa-\frac{1}{2})\ln n + \frac{1}{2}\ln t) - O_q(t)$ against $\ln p \le t\ln(2en/t)$ at $t = \Theta(n^\beta)$ gives $\gamma(\kappa - \frac{1}{2} + \frac{\beta}{2}) > 1 - \beta \iff \beta > 1 - \frac{2\gamma}{2+\gamma}\kappa$; Part (a) forces $\gamma \le 1$. $\square$

---

## Theorem 2.2 (Parity-Filtered Veronese Lattices & Bhargava–Dirichlet Uniqueness of $d = 2$)

Let $\operatorname{Int}_{\mathrm{even}, 0}(\mathbb{Z})_{\le 2m} = \{ f(u) = \sum_{k=1}^m c_{2k} u^{2k} \in \operatorname{Int}(\mathbb{Z}) \}$ and $\operatorname{Int}_{\mathrm{odd}}(\mathbb{Z})_{\le 2m-1} = \{ f(u) = \sum_{k=1}^m c_{2k-1} u^{2k-1} \in \operatorname{Int}(\mathbb{Z}) \}$, with scaled coefficient lattices $\Lambda^{\mathrm{even}}_{2m, R}, \Lambda^{\mathrm{odd}}_{2m-1, R} \subset \mathbb{R}^m$. For any $d \ge 1$, let $\Lambda^{(d)}_{md, R} \subset \mathbb{R}^m$ be the scaled coefficient lattice of $d$-step polynomials $f(u) = \sum_{k=1}^m c_{kd} u^{kd} \in \operatorname{Int}_0(\mathbb{Z})_{\le md}$.

**(a) Exact Central Binomial Bases and Index-$2^m$ Parity Splitting.**
1. The polynomials
   $$
   E_k(u) := \binom{u+k-1}{2k} + \binom{u+k}{2k} = \frac{2}{(2k)!}\, u^2 \prod_{j=1}^{k-1} (u^2 - j^2), \qquad O_k(u) := \binom{u+k-1}{2k-1} = \frac{1}{(2k-1)!}\, u \prod_{j=1}^{k-1} (u^2 - j^2)
   $$
   ($1 \le k \le m$) form $\mathbb{Z}$-bases of $\operatorname{Int}_{\mathrm{even}, 0}(\mathbb{Z})_{\le 2m}$ and $\operatorname{Int}_{\mathrm{odd}}(\mathbb{Z})_{\le 2m-1}$ respectively.
2. Their exact determinants satisfy
   $$
   \det(\Lambda^{\mathrm{even}}_{2m, R}) = 2^m \frac{R^{m(m+1)}}{\prod_{k=1}^m (2k)!}, \qquad \det(\Lambda^{\mathrm{odd}}_{2m-1, R}) = \frac{R^{m^2}}{\prod_{k=1}^m (2k-1)!}, \qquad \bigl[\Lambda_{2m, R} : \Lambda^{\mathrm{even}}_{2m, R} \oplus \Lambda^{\mathrm{odd}}_{2m-1, R}\bigr] = 2^m.
   $$

**(b) Strict Improvement and Degree-Support Halving via Even Parity.** For $h = 2m$,
$$
\frac{\det(\Lambda^{\mathrm{even}}_{2m, R})^{1/m}}{\det(\Lambda_{2m, R})^{1/(2m)}} = \sqrt{2}\left(\frac{R}{(m!)^{1/m}}\right)^{1/2} \sim 2\sqrt{\frac{e R}{h}}.
$$
Whenever $R < \frac{h}{4e}$ (including the entire [HS26] regime $R/h = o(1)$), Minkowski's theorem on $\Lambda^{\mathrm{even}}_{2m, R}$ produces a nonzero **even** polynomial $f_{\mathrm{even}} \in \operatorname{Int}_{\mathrm{even}, 0}(\mathbb{Z})_{\le h}$ with $B_R(f_{\mathrm{even}}) \le C^h (R/h)^{(h+2)/2}$ (strictly improving [HS26, Lemma 4.5] by $\Theta(\sqrt{R/h})$) while halving the degree support to $S_{\mathrm{even}} \subseteq \{2, 4, \dots, h\}$ and making $\pi_{S_{\mathrm{even}}}\operatorname{Ver}_h(L)$ invariant under $v \mapsto -v$.

**(c) Bhargava–Dirichlet Uniqueness of $d = 2$.** For any integer $d \ge 1$, $\det(\Lambda^{(d)}_{md, R}) = \prod_{k=1}^m R^{kd}/k!_{A_d}$, where $k!_{A_d}$ is the $k$-th Bhargava factorial of $A_d = \{n^d : n \in \mathbb{Z}\}$. As $k \to \infty$, $\ln(k!_{A_d}) = (\alpha_d + o(1)) k \ln k$, where
$$
\alpha_d := \frac{1}{\phi(d)} \sum_{a \in (\mathbb{Z}/d\mathbb{Z})^\times} \gcd(d, a - 1).
$$
Thus for $h = md$, $\frac{1}{m}\ln\det(\Lambda^{(d)}_{md, R}) = \frac{h+d}{2}\ln R - (\frac{\alpha_d}{2d} + o(1))h\ln h$. Moreover,
$$
\frac{\alpha_d}{d} = 1 \iff d \in \{1, 2\}, \qquad \text{and for every } d \ge 3,\quad \frac{\alpha_d}{d} \le \frac{1}{2}\left(1 + \frac{1}{\phi(d)}\right) \le \frac{3}{4}
$$
(with equality iff $d = 4$). Hence $d = 2$ is the **unique** nontrivial arithmetic progression preserving the full $(R/h)^{h/2}$ factorial gain.

### Proof
**(a)** $E_k(j) = 0$ for $|j| < k$ and $E_k(\pm k) = 1$, so inductive evaluation at $k = 1, \dots, m$ uniquely expresses any $f \in \operatorname{Int}_{\mathrm{even},0}(\mathbb{Z})_{\le 2m}$ as an integer combination of $E_1, \dots, E_m$ (a degree-$\le 2m$ remainder vanishing at $2m+1$ points $0, \pm 1, \dots, \pm m$ is zero); similarly for $O_k$. Triangularity in the even/odd monomial bases gives the exact determinants and index $2^m$.

**(b)** $\frac{\det(\Lambda^{\mathrm{even}}_{2m,R})^2}{\det(\Lambda_{2m,R})} = 2^m \prod_{k=1}^m \frac{2 R^{2k}/(2k)!}{R^{2k-1}/(2k-1)!} = \frac{2^m R^m}{m!}$; taking $2m$-th roots gives the identity.

**(c)** By Bhargava's $P$-ordering theorem, $\Lambda^{(d)}_{md,R}$ has diagonal entries $R^{kd}/k!_{A_d}$. For prime $p \nmid d$, $x \mapsto x^d$ on $(\mathbb{Z}/p\mathbb{Z})^\times$ is $g_p$-to-$1$ with $g_p = \gcd(d, p-1)$, so $A_d \bmod p$ has $1 + (p-1)/g_p$ classes, yielding $v_p(k!_{A_d}) = \frac{g_p k}{p} + O(k/p^2)$ for $d < p \le k$. Summing $\ln p \cdot v_p(k!_{A_d})$ via Mertens' theorem in arithmetic progressions gives $\ln(k!_{A_d}) = (\alpha_d + o(1)) k \ln k$. For $d \ge 3$, $\phi(d) \ge 2$ and every $a \in (\mathbb{Z}/d\mathbb{Z})^\times \setminus \{1\}$ has $\gcd(d, a-1) \le d/2$, giving $\alpha_d/d \le \frac{1}{2}(1+1/\phi(d)) \le 3/4$ with equality iff $\phi(d)=2$ and $\gcd(d,a-1)=d/2$, i.e. $d = 4$. $\square$

---

## Theorem 2.3 (Universal Engine Formulation: Coupled Multi-Degree Observation Functors & Passi–Veronese Lifting)

Let $L \cong \mathbb{Z}^n$ be a Euclidean lattice with basis $\mathbf{b}_1, \dots, \mathbf{b}_n$, and let $I(L) = \ker(\varepsilon: \mathbb{Z}[L] \to \mathbb{Z})$ be its augmentation ideal.

**(a) Coupled Section vs. Decoupled Projection & Exact Coupling Index.** Define the coupled observation lattice $\operatorname{Ver}_t(L) \cong I(L)/I(L)^{t+1}$, the decoupled lattice $\mathcal{D}_{\mathrm{ind}}(L, t) := \bigoplus_{j=1}^t \pi_{\{j\}}(\operatorname{Ver}_t(L))$, and the ambient monomial-sum lattice $\mathcal{M}_t(L) := \bigoplus_{j=1}^t \bigoplus_{|\boldsymbol{\alpha}|=j} \mathbb{Z}\, e_{\boldsymbol{\alpha}}$. Then $\operatorname{Ver}_t(L) \subseteq \mathcal{D}_{\mathrm{ind}}(L, t) \subseteq \mathcal{M}_t(L)$ are full-rank inclusions with:
1. Exact coupling index $[\mathcal{M}_t(L) : \operatorname{Ver}_t(L)] = \prod_{1 \le |\boldsymbol{\alpha}| \le t} \boldsymbol{\alpha}!$ (for $n=1$, $[\mathcal{D}_{\mathrm{ind}}(\mathbb{Z}, t) : \operatorname{Ver}_t(\mathbb{Z})] = \prod_{j=1}^t j! = G(t+2)$);
2. Dual test collapse: $\operatorname{Ver}_t(L)^* = \operatorname{Int}_0(\mathbb{Z}^n)_{\le t} \supsetneq \mathcal{D}_{\mathrm{ind}}(L, t)^* = \bigoplus_{j=1}^t \operatorname{Int}_{\mathrm{hom}, j}(\mathbb{Z}^n) \supseteq \mathcal{M}_t(L)^* = \mathbb{Z}[x_1,\dots,x_n]_{0,\le t}$, so decoupling destroys every fractional one-variable test and eliminates the Passi $\sqrt{j!}$ gain.

**(b) General Passi–Veronese Lifting Theorem.** Let $\Phi: L \to \Lambda \subset V$ be any polynomial map of degree $d \ge 1$ with $\Phi(0) = 0$ into a Euclidean lattice $\Lambda$, and let $\operatorname{Ver}_t(\Phi; L) := \sum_{x \in L} \mathbb{Z}(\Phi(x), \dots, \Phi(x)^{\otimes t})$.
1. $\operatorname{Ver}_t(\Phi; L)$ factors through $I(L)/I(L)^{dt+1}$ and embeds in $\operatorname{Ver}_t(\Lambda)$, so its degree-$j$ eliminated piece unconditionally satisfies $E_j(\operatorname{Ver}_t(\Phi; L)) \le \sqrt{j!}\,\operatorname{Symm}^j(\Lambda)$, preserving the full $\sqrt{j!}$ gain.
2. For the bilinear Segre map $\Phi(u,v) = u \otimes v \in L_1 \otimes L_2$ ($\operatorname{rk} L_i = n_i$), $\operatorname{Ver}_t^{\mathrm{bil}}(L_1, L_2)$ has exact rank $\sum_{j=1}^t \binom{n_1+j-1}{j}\binom{n_2+j-1}{j} \ll \binom{n_1 n_2 + t}{t} - 1$. For any integral bilinear form $B \in (L_1 \otimes L_2)^*$ with Smith normal form $\operatorname{diag}(d_1, \dots, d_r)$ ($d_1 \mid \cdots \mid d_r$, as in `../OneValueIntegralPairings/Scalar.md`), $B(L_1 \times L_2) \subseteq d_1 \mathbb{Z}$, so every $f(u) = \sum_{j=1}^t c_j u^j \in \operatorname{Int}_0(\mathbb{Z})_{\le t}$ yields an integer-valued dual test $Z_{f, B}(T) = \sum_{j=1}^t (c_j/d_1^j) T_j[B^j] \in \mathbb{Z}$, scaling $R \mapsto R/d_1$ and amplifying the minimum bound by $d_1^{(t+1)/2}$.

### Proof
**(a)** By [HS26, Lemma 4.3], the basis $\{\partial^{\boldsymbol{\alpha}} F(\mathbf{0})\}$ is triangular in $\{e_{\boldsymbol{\alpha}}\}$ with diagonal entries $\boldsymbol{\alpha}!$, giving the exact index. Dual pairing characterization follows by evaluating $Z$ on generators. **(b)** Polynomiality of degree $dt$ gives factorization through $I(L)/I(L)^{dt+1}$; $\Phi(L) \subseteq \Lambda$ gives $\operatorname{Ver}_t(\Phi; L) \le \operatorname{Ver}_t(\Lambda)$, so $E_j \le E_j(\operatorname{Ver}_t(\Lambda)) = \sqrt{j!}\,\operatorname{Symm}^j(\Lambda)$. For Segre, $(u\otimes v)^{\otimes j} = u^{\otimes j}\otimes v^{\otimes j}$ spans $\operatorname{Sym}^j(L_1)\otimes\operatorname{Sym}^j(L_2)$ over $\mathbb{Q}$, giving the exact rank; $B(u,v)/d_1 \in \mathbb{Z}$ gives integrality of $Z_{f,B}$ on generators and hence on $\operatorname{Ver}_t^{\mathrm{bil}}(L_1, L_2)$. $\square$

---

## Theorem 2.4 (Symmetry-vs.-Alternation Obstruction & Complete Exterior Decoupling)

**(a) Schur–Weyl Vanishing.** For any $j \ge 2$ and any $S_j$-isotypic projection $\Pi_\lambda$ with $\lambda \ne (j)$, $\Pi_\lambda(v^{\otimes j}) = 0$ for every $v \in L$. Thus every non-symmetric single-vector Veronese lift truncates at $I(L)/I(L)^2 \cong L$.

**(b) Complete Decoupling of Multi-Vector Exterior Lifts.** For $F_\wedge(v_1, \dots, v_t) := (v_1, v_1 \wedge v_2, \dots, v_1 \wedge \cdots \wedge v_t)$ and $X_\wedge := \sum_{(v_1,\dots,v_t)\in L^t} \mathbb{Z}\, F_\wedge(v_1, \dots, v_t)$, we have exact equality
$$
X_\wedge = \bigoplus_{j=1}^t \bigwedge^j L.
$$
Hence the coupling index is $1$, eliminating degrees $< j$ yields $\bigwedge^j L$ with zero factorial gain, and $X_\wedge^* = \bigoplus_{j=1}^t \bigwedge^j L^*$ admits no fractional multi-degree tests.

### Proof
**(a)** $v^{\otimes j} \in W_{(j)}$ is $S_j$-invariant, so $\Pi_\lambda(v^{\otimes j}) = 0$ for $\lambda \ne (j)$ by Schur–Weyl orthogonality. **(b)** For any basis wedge $b_{i_1}\wedge\cdots\wedge b_{i_j}$, subtracting $F_\wedge(b_{i_1},\dots,b_{i_{j-1}},0,\dots,0)$ from $F_\wedge(b_{i_1},\dots,b_{i_j},0,\dots,0)$ isolates $(0,\dots,0, b_{i_1}\wedge\cdots\wedge b_{i_j}, 0, \dots, 0) \in X_\wedge$. $\square$

---

## Theorem 2.5 (Root-Filtered Even Sublattice Sharpening at $R = \Theta(h)$)

Let $h = 2m$, $1 \le R < m$, and $r := \lfloor R \rfloor$.
1. Every $f \in \operatorname{Int}_{\mathrm{even}, 0}(\mathbb{Z})_{\le 2m}$ with $B_R(f) < 1$ vanishes at all $2r+1$ integers $0, \pm 1, \dots, \pm r$, and hence lies in the codimension-$r$ sublattice $\Lambda^{\mathrm{even}, (r)}_{2m, R} := \operatorname{span}_{\mathbb{Z}}\{E_{r+1}, \dots, E_m\}$ of rank $m - r$.
2. Its exact determinant is $\det(\Lambda^{\mathrm{even}, (r)}_{2m, R}) = \prod_{k=r+1}^m \frac{2 R^{2k}}{(2k)!}$. When $r = \theta m$ ($0 < \theta < 1$, i.e., $R = \frac{\theta}{2}h$), Minkowski's theorem yields a nonzero $f \in \operatorname{Int}_{\mathrm{even}, 0}(\mathbb{Z})_{\le h}$ with
   $$
   B_R(f) \le C^h \left(\frac{R}{h}\right)^{\frac{1+\theta}{2}h + 1} e^{-\Omega(\theta h)},
   $$
   strictly improving Theorem 2.2(b) by $(R/h)^{\theta h/2}$ in the linear-radius regime $R = \Theta(h)$.

### Proof
For $|k| \le R$, $|f(k)| \le \sum_{i=1}^m |c_{2i}| R^{2i} = B_R(f) < 1$ and $f(k) \in \mathbb{Z} \implies f(k) = 0$. By Theorem 2.2(a), the vanishing sublattice is $\operatorname{span}_{\mathbb{Z}}\{E_{r+1},\dots,E_m\}$ with triangular determinant $\prod_{k=r+1}^m \frac{2 R^{2k}}{(2k)!}$. Since $\frac{1}{m-r}\sum_{k=r+1}^m 2k = m + r + 1 = \frac{1+\theta}{2}h + 1$, Minkowski's theorem gives the stated bound. $\square$
