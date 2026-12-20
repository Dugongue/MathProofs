# Elliptic RH, Symmetric-Power RH, and the Triangular Prime-Sum Explicit Formula $T_L$ Applied to Global-to-Local $\mathrm{TI}_{\mathrm{SL}}$ and Effective Complexity over $\mathbb{Q}$

> **Epistemic Status & Conditional Attribution.**
> Throughout this note, we strictly separate **unconditional** theorems (modularity of elliptic curves over $\mathbb{Q}$, Newton–Thorne symmetric-power automorphy, Weil's explicit formula, Beauville's determinantal correspondence, and the Grunwald–Wang obstruction) from results **conditional on the unrefereed OpenAI Family 386 preprints** (Dec 19, 2026, claiming BSD rank equality $r_{\mathrm{an}}(E) = \operatorname{rank} E(\mathbb{Q})$, the Riemann Hypothesis for $L(E, s)$, and the Riemann Hypothesis for all symmetric powers $\operatorname{Sym}^k L(E, s)$ for every elliptic curve $E/\mathbb{Q}$). Every conditional statement is explicitly labeled.

---

## 1. Setup: OpenAI's Triangular Prime Sum $T_L(E)$ and $3 \times 3 \times 3$ Determinantal Cubics

Let $E/\mathbb{Q}$ be an elliptic curve of conductor $N = N_E$. By modularity (Wiles, Breuil–Conrad–Diamond–Taylor), its Hasse–Weil $L$-function (in arithmetic normalization, with central point $s = 1$)
$$L(E, s) = \prod_{p \nmid N} \bigl(1 - a_p p^{-s} + p^{1-2s}\bigr)^{-1} \prod_{p \mid N} \bigl(1 - a_p p^{-s}\bigr)^{-1}$$
has analytic continuation to $\mathbb{C}$ and satisfies the functional equation
$$\Lambda(E, s) := N^{s/2} (2\pi)^{-s} \Gamma(s) L(E, s) = w_E \Lambda(E, 2-s), \qquad w_E \in \{+1, -1\}.$$
For each prime $p \nmid N$ of good reduction and $j \ge 1$, set
$$A(p^j) := 1 + p^j - \#E(\mathbb{F}_{p^j}) = \alpha_p^j + \beta_p^j,$$
where $\alpha_p + \beta_p = a_p$, $\alpha_p \beta_p = p$, and $|\alpha_p| = |\beta_p| = p^{1/2}$ (Hasse's bound). For bad primes $p \mid N$, set $A(p^j) := a_p^j$ with $a_p \in \{-1, 0, +1\}$. In $\operatorname{Re}(s) > 3/2$,
$$-\frac{L'(E, s)}{L(E, s)} = \sum_{p,\, j \ge 1} A(p^j) \log p \cdot p^{-js}.$$

In the OpenAI Family 386 preprint, the central order of vanishing $r_{\mathrm{an}}(E) := \operatorname{ord}_{s=1} L(E, s)$ is probed by the **triangular-weighted prime sum** over good primes:
$$T_L(E) := -\frac{2}{L^2} \sum_{\substack{p \nmid N,\; j \ge 1 \\ p^j < e^L}} (L - j\log p) \frac{A(p^j)\log p}{p^j} \qquad (L > 0). \tag{1.1}$$
We also define the **full** triangular prime sum $T_L^{\mathrm{full}}(E)$ (including bad primes $p \mid N$):
$$T_L^{\mathrm{full}}(E) := -\frac{2}{L^2} \sum_{\substack{p,\, j \ge 1 \\ p^j < e^L}} (L - j\log p) \frac{A(p^j)\log p}{p^j}. \tag{1.2}$$

### Association to $3 \times 3 \times 3$ Tensors over $\mathbb{Q}$

Given a tensor $T = (A_1, A_2, A_3) \in \mathbb{Z}^{3 \times 3 \times 3}$ of height $H(T) := \max_{i,j,k} |T_{ijk}|$ and bit-length $b := \log(H(T) + 2)$, let
$$f_T(X, Y, Z) := \det(X A_1 + Y A_2 + Z A_3) \in \mathbb{Z}[X, Y, Z].$$
Whenever $C_T := V(f_T) \subset \mathbb{P}^2$ is smooth (Aronhold discriminant $\Delta(f_T) \ne 0$), its Jacobian $E_T := \operatorname{Jac}(C_T)$ is an elliptic curve over $\mathbb{Q}$.

**Proposition 1.1 (Unconditional $\mathrm{GL}_3(\mathbb{Q})^3$-invariance and Beauville fiber dichotomy).**
1. *(Unconditional)* For every $L > 0$, $T_L(E_T)$ is an exact $\mathrm{GL}_3(\mathbb{Q})^3$-invariant of smooth tensors $T \in \mathbb{Q}^{3 \times 3 \times 3}$.
2. *(Conditional on the unrefereed OpenAI Family 386 preprints: BSD rank equality + Elliptic RH)* The limit $\lim_{L \to \infty} T_L(E_T) = r_{\mathrm{an}}(E_T) = \operatorname{rank} E_T(\mathbb{Q})$ distinguishes finite from infinite Beauville fibers: the set of $\mathrm{PGL}_3(\mathbb{Q}) \times \mathrm{PGL}_3(\mathbb{Q})$-equivalence classes of determinantal representations of $f_T$ (parameterized by non-effective degree-$0$ line bundles in $\operatorname{Pic}^0(C_T)(\mathbb{Q}) \setminus \{0\} \cong E_T(\mathbb{Q}) \setminus \{O\}$ when $C_T(\mathbb{Q}) \ne \emptyset$) is infinite if and only if $\lim_{L \to \infty} T_L(E_T) \ge 1$.

*Proof.* An element $(g_1, g_2, g_3) \in \mathrm{GL}_3(\mathbb{Q})^3$ acts on the matrix pencil $M(X, Y, Z) = X A_1 + Y A_2 + Z A_3$ by left/right multiplication by $g_1, g_2$ and linear change of coordinates $g_3$ on $(X, Y, Z)$, transforming $f_T \mapsto \det(g_1)\det(g_2)\,(f_T \circ g_3)$. This induces a $\mathbb{Q}$-isomorphism of plane cubics $C_T \cong C_{T'}$, hence a $\mathbb{Q}$-isomorphism of Jacobians $E_T \cong E_{T'}$, preserving $N_{E_T}$, all Frobenius traces $a_p(E_T)$, and $T_L(E_T)$. Part (2) follows from Beauville's correspondence between determinantal representations of $f_T$ and $\operatorname{Pic}^0(C_T)(\mathbb{Q}) \setminus \{0\}$ combined with the Family 386 rank equality $r_{\mathrm{an}}(E_T) = \operatorname{rank} E_T(\mathbb{Q})$. $\square$

---

## 2. Exact Explicit Formula for $T_L(E)$ and Conductor-Explicit Error Bounds

### 2.1. Exact Weil Explicit Formula with the Fejér Tent Function

For $L > 0$, define the normalized triangular (Fejér) tent function
$$F_L(x) := \left(1 - \frac{|x|}{L}\right)_+ = \max\left(0,\, 1 - \frac{|x|}{L}\right).$$
Its Fourier transform is the nonnegative Fejér kernel:
$$\widehat{F}_L(\gamma) := \int_{-\infty}^{\infty} F_L(x) e^{i\gamma x}\,dx = L \left(\frac{\sin(\gamma L/2)}{\gamma L/2}\right)^2 = L\,\operatorname{sinc}^2\!\left(\frac{\gamma L}{2}\right), \qquad \widehat{F}_L(0) = L. \tag{2.1}$$

**Theorem 2.1 (Exact explicit formula for $T_L(E)$, unconditional).**
Write the nontrivial zeros of $L(E, s)$ (counted with multiplicity) as $\rho = 1 + i\gamma$ with $\gamma \in \mathbb{C}$, $|\operatorname{Im}\gamma| < 1/2$. For every $L > 0$:
$$T_L^{\mathrm{full}}(E) = r_{\mathrm{an}}(E) + \sum_{\gamma \ne 0} \operatorname{sinc}^2\!\left(\frac{\gamma L}{2}\right) - \frac{\log(N / 4\pi^2)}{L} - \frac{I_\Gamma(L)}{L}, \tag{2.2}$$
where the Archimedean integral is
$$I_\Gamma(L) := \frac{1}{\pi}\int_{-\infty}^{\infty} \widehat{F}_L(t)\,\operatorname{Re}\frac{\Gamma'}{\Gamma}(1 + it)\,dt = -2\gamma_{\mathrm{EM}} + 2\int_0^\infty \frac{1 - F_L(x)}{e^x - 1}\,dx, \tag{2.3}$$
with $\gamma_{\mathrm{EM}} = 0.5772156\ldots$ the Euler–Mascheroni constant. Moreover, $I_\Gamma(L)$ satisfies the exact uniform bound
$$I_\Gamma(L) = -2\gamma_{\mathrm{EM}} + \frac{\pi^2}{3 L} + O\!\left(L^{-2}\right) \qquad (L \ge 1), \tag{2.4}$$
and the raw prime sum $T_L(E)$ differs from $T_L^{\mathrm{full}}(E)$ by the bad-prime term
$$T_L(E) - T_L^{\mathrm{full}}(E) = \frac{2}{L^2}\sum_{\substack{p \mid N,\; j \ge 1 \\ p^j < e^L}} (L - j\log p)\frac{a_p^j \log p}{p^j}, \qquad \bigl|T_L(E) - T_L^{\mathrm{full}}(E)\bigr| \le \frac{2}{L}\sum_{p \mid N}\frac{\log p}{p - 1} \le \frac{C_{\mathrm{bad}} \log\log(N + 3)}{L}. \tag{2.5}$$

*Proof.* Set $\Phi(s) := \int_{-\infty}^{\infty} F_L(x) e^{(s-1)x}\,dx = \widehat{F}_L(-i(s-1))$, so $\Phi(1 + i\gamma) = \widehat{F}_L(\gamma)$ and $\Phi(2-s) = \Phi(s)$ because $F_L$ is even. Integrating $\frac{1}{2\pi i}\Phi(s)\frac{\Lambda'}{\Lambda}(E, s)$ along $\operatorname{Re}(s) = c > 3/2$, shifting to $\operatorname{Re}(s) = 2-c$, and applying the functional equation $\frac{\Lambda'}{\Lambda}(E, 2-s) = -\frac{\Lambda'}{\Lambda}(E, s)$ yields Weil's explicit formula:
$$\sum_{\gamma} \widehat{F}_L(\gamma) = \frac{2}{2\pi i}\int_{(c)} \Phi(s)\left(\frac{1}{2}\log N - \log(2\pi) + \frac{\Gamma'}{\Gamma}(s) + \frac{L'}{L}(E, s)\right)ds.$$
Evaluating term by term via Fourier inversion $\frac{1}{2\pi i}\int_{(c)} \Phi(s) e^{-(s-1)u}\,ds = F_L(u)$:
- the constant term gives $F_L(0)\log(N / 4\pi^2) = \log(N / 4\pi^2)$;
- the prime term gives $-2\sum_{p, j \ge 1} \frac{A(p^j)\log p}{p^j} F_L(j\log p) = L \cdot T_L^{\mathrm{full}}(E)$;
- the Gamma term gives $I_\Gamma(L)$, and substituting the Gauss/Binet representation $\frac{\Gamma'}{\Gamma}(1+it) = -\gamma_{\mathrm{EM}} + \int_0^\infty \frac{1 - e^{-itx}}{e^x - 1}\,dx$ yields the time-domain formula (2.3).

For (2.4), split the integral in (2.3) at $x = L$:
$$\int_0^\infty \frac{1 - F_L(x)}{e^x - 1}\,dx = \frac{1}{L}\int_0^L \frac{x\,dx}{e^x - 1} + \int_L^\infty \frac{dx}{e^x - 1} = \frac{1}{L}\left(\frac{\pi^2}{6} - O(L e^{-L})\right) + O(e^{-L}) = \frac{\pi^2}{6L} + O(e^{-L}),$$
giving $I_\Gamma(L) = -2\gamma_{\mathrm{EM}} + \frac{\pi^2}{3L} + O(e^{-L})$ (even sharper than $O(L^{-2})$!). Dividing Weil's identity by $L = \widehat{F}_L(0)$ and separating the $\gamma = 0$ term (multiplicity $r_{\mathrm{an}}(E)$) yields (2.2). Finally, $|a_p^j| \le 1$ for $p \mid N$ gives (2.5), since $\sum_{p \mid N} \frac{\log p}{p-1} \le \sum_{p \le \log N} \frac{\log p}{p-1} + O(1) \ll \log\log(N+3)$. $\square$

### 2.2. Conductor-Corrected Mestre–Bober Estimator and Explicit Zero-Sum Bounds under Elliptic RH

Define the **conductor-corrected (Mestre–Bober) estimator**:
$$\widetilde{T}_L(E) := T_L^{\mathrm{full}}(E) + \frac{\log(N / 4\pi^2)}{L} + \frac{I_\Gamma(L)}{L} = r_{\mathrm{an}}(E) + Z_L(E), \qquad Z_L(E) := \sum_{\gamma \ne 0} \operatorname{sinc}^2\!\left(\frac{\gamma L}{2}\right). \tag{2.6}$$

**Theorem 2.2 (Conductor-explicit error bounds, conditional on Elliptic RH from OpenAI Family 386).**
Assume the Riemann Hypothesis for $L(E, s)$ (all nontrivial zeros $\rho = 1 + i\gamma$ have $\gamma \in \mathbb{R}$). Let $\gamma_1(E) := \min\{|\gamma| : L(E, 1+i\gamma) = 0,\, \gamma \ne 0\} > 0$ be the lowest nonzero zero ordinate. Then:

1. **One-sided positivity:** For every $L > 0$,
   $$Z_L(E) = \sum_{\gamma \ne 0} \operatorname{sinc}^2\!\left(\frac{\gamma L}{2}\right) \ge 0, \qquad \text{so } \widetilde{T}_L(E) \ge r_{\mathrm{an}}(E).$$
   In particular, $\lfloor \widetilde{T}_L(E) \rfloor$ is a rigorous upper bound on $r_{\mathrm{an}}(E)$ for every $L > 0$.

2. **Explicit global zero-sum bound:** There is an absolute computable constant $C_0 \le 12$ such that
   $$\sum_{\gamma} \frac{1}{1 + \gamma^2} \le \frac{1}{2}\log N + C_0, \tag{2.7}$$
   and consequently, for every $L > 0$,
   $$0 \le Z_L(E) \le \frac{2\bigl(1 + \gamma_1(E)^{-2}\bigr)}{L^2}\bigl(\log N + 2 C_0\bigr). \tag{2.8}$$

3. **Explicit error for OpenAI's raw $T_L(E)$:** For every $L \ge 1$,
   $$T_L(E) - r_{\mathrm{an}}(E) = -\frac{\log(N / 4\pi^2) - 2\gamma_{\mathrm{EM}}}{L} + O\!\left(\frac{\log\log(N + 3)}{L}\right) + Z_L(E). \tag{2.9}$$
   In particular, for a fixed curve $E$ as $L \to \infty$, $Z_L(E) = O_E(L^{-2})$ while the conductor term $-\frac{\log(N/4\pi^2)}{L}$ dominates at rate $\Theta(\frac{\log N}{L})$.

4. **Typical zero-spacing regime:** Near $s = 1$, the Riemann–von Mangoldt zero density is $\frac{\log N}{2\pi}$ (mean spacing $\delta_N := \frac{2\pi}{\log N}$). For a uniform zero grid $\gamma_k = k \delta_N$ ($k \in \mathbb{Z} \setminus \{0\}$), Poisson summation gives the exact identity
   $$Z_L^{\mathrm{grid}}(N) = 2\sum_{k=1}^{\infty} \operatorname{sinc}^2\!\left(\frac{k \pi L}{\log N}\right) = \begin{cases} \dfrac{\log N}{L} - 1, & 0 < L \le \log N, \\[8pt] O\!\left(\dfrac{(\log N)^2}{L^2}\right), & L > \log N. \end{cases} \tag{2.10}$$

*Proof.*
(1) Under Elliptic RH, $\gamma \in \mathbb{R}$, so $\operatorname{sinc}^2(\gamma L/2) \ge 0$.

(2) Apply Weil's explicit formula to $F(x) = e^{-|x|}$, whose Fourier transform is $\widehat{F}(\gamma) = \frac{2}{1 + \gamma^2} > 0$:
$$\sum_{\gamma} \frac{2}{1 + \gamma^2} = \log\!\left(\frac{N}{4\pi^2}\right) + I_\Gamma(e^{-|x|}) - 2\sum_{p,\, j \ge 1} \frac{A(p^j)\log p}{p^{2j}}.$$
By Hasse's bound $|A(p^j)| \le 2 p^{j/2}$, the prime sum is bounded absolutely independently of $E$:
$$2\sum_{p,\, j \ge 1} \frac{|A(p^j)|\log p}{p^{2j}} \le 4\sum_{p} \frac{\log p}{p^{3/2} - 1} < 8,$$
and $I_\Gamma(e^{-|x|}) = -2\gamma_{\mathrm{EM}} + 2\int_0^\infty \frac{1 - e^{-x}}{e^x - 1}\,dx = -2\gamma_{\mathrm{EM}} + 2 < 1$. Dividing by $2$ yields (2.7). Since $\operatorname{sinc}^2(\gamma L/2) \le \frac{4}{\gamma^2 L^2}$ and $\frac{1}{\gamma^2} \le \frac{1 + \gamma_1(E)^{-2}}{1 + \gamma^2}$ for every $|\gamma| \ge \gamma_1(E)$, summing over $\gamma \ne 0$ yields (2.8).

(3) Combine (2.2), (2.4), and (2.5).

(4) For $0 < \alpha \le \pi$, the Fejér identity $\sum_{k \in \mathbb{Z}} \operatorname{sinc}^2(k\alpha) = \frac{\pi}{\alpha}$ (via Poisson summation on $F_1$) with $\alpha = \frac{\pi L}{\log N}$ gives $1 + Z_L^{\mathrm{grid}}(N) = \frac{\log N}{L}$, proving (2.10). $\square$

---

## 3. Optimality of the Triangular Weight and Exact Separation Thresholds

### 3.1. Why OpenAI's Triangular Weight $(L - j\log p)_+$ Beats a Sharp Cutoff

Compare OpenAI's triangular weight $F_L(x) = (1 - |x|/L)_+$ against the sharp cutoff $G_L(x) = \mathbf{1}_{[-L, L]}(x)$ (whose normalized prime sum is $T_L^{\mathrm{sharp}}(E) := -\frac{1}{L}\sum_{p \nmid N,\, p^j < e^L} \frac{A(p^j)\log p}{p^j}$):

| Property | Triangular weight $F_L(x) = (1 - \|x\|/L)_+$ | Sharp cutoff $G_L(x) = \mathbf{1}_{[-L, L]}(x)$ |
| :--- | :--- | :--- |
| Spectral kernel $\widehat{F}(\gamma)/\widehat{F}(0)$ | $\operatorname{sinc}^2(\gamma L/2)$ (**Fejér kernel**) | $\operatorname{sinc}(\gamma L)$ (**Dirichlet kernel**) |
| Positivity under Elliptic RH | **Strictly $\ge 0$** (yields $\widetilde{T}_L \ge r_{\mathrm{an}}$) | **Oscillates in sign** (no one-sided bound) |
| Tail decay as $\|\gamma\| \to \infty$ | $O((\gamma L)^{-2})$ (**absolutely convergent** zero sum) | $O(\|\gamma L\|^{-1})$ (only **conditionally convergent**, Gibbs oscillations) |
| Zero-sum decay for fixed $E$ | $O_E(L^{-2})$ | $O_E(L^{-1})$ with wild oscillations |

Furthermore, $F_L$ is **variationally optimal** among all positive-definite test functions supported on $[-L, L]$:

**Theorem 3.1 (Fejér–Cauchy–Schwarz optimality of the triangular weight, unconditional).**
Let $\mathcal{F}_L^+$ be the class of all positive-definite continuous functions $F = g * \tilde{g}$ (where $\tilde{g}(x) = \overline{g(-x)}$) with $g \in L^2([-L/2, L/2])$ nontrivial, so that $\operatorname{supp}(F) \subseteq [-L, L]$ and $\widehat{F}(\gamma) = |\widehat{g}(\gamma)|^2 \ge 0$ for all $\gamma \in \mathbb{R}$. Then the conductor-to-rank error coefficient $\frac{F(0)}{\widehat{F}(0)}$ in Weil's explicit formula satisfies
$$\frac{F(0)}{\widehat{F}(0)} \ge \frac{1}{L},$$
with **unique equality** (up to scaling) achieved by $g = L^{-1/2}\mathbf{1}_{[-L/2, L/2]}$, i.e., **OpenAI's triangular weight** $F = F_L(x) = (1 - |x|/L)_+$.

*Proof.* By Cauchy–Schwarz,
$$\widehat{F}(0) = \left|\int_{-L/2}^{L/2} g(x)\,dx\right|^2 \le \left(\int_{-L/2}^{L/2} 1^2\,dx\right)\left(\int_{-L/2}^{L/2} |g(x)|^2\,dx\right) = L \cdot \|g\|_2^2 = L \cdot F(0),$$
with equality if and only if $g$ is constant a.e. on $[-L/2, L/2]$, in which case $g * \tilde{g} = F(0) \cdot F_L$. $\square$

### 3.2. Exact Lower Bounds on $L$ to Separate Rank $r$ from $r+1$

**Theorem 3.2 (Rank separation thresholds, conditional on Elliptic RH from OpenAI Family 386).**
Let $E/\mathbb{Q}$ have conductor $N \ge 40$ and lowest nonzero zero ordinate $\gamma_1(E) > 0$.
1. **Necessary lower bound for conductor-corrected $\widetilde{T}_L(E)$:** Because nonzero zeros occur in conjugate pairs $\pm \gamma_1(E)$, achieving $\widetilde{T}_L(E) - r_{\mathrm{an}}(E) < 1/2$ requires
   $$2\operatorname{sinc}^2\!\left(\frac{\gamma_1(E) L}{2}\right) < \frac{1}{2} \implies L > \frac{c_0}{\gamma_1(E)}, \qquad c_0 \approx 3.79099,$$
   where $c_0$ is the unique positive root of $\operatorname{sinc}(c_0/2) = 1/2$ (and $L > \frac{2.783}{\gamma_1(E)}$ is necessary even for the weaker one-sided separation $\widetilde{T}_L(E) - r_{\mathrm{an}}(E) < 1$).
2. **Necessary lower bound for raw $T_L(E)$:** Even when $Z_L(E) \ll L^{-2}$ is negligible, achieving $|T_L(E) - r_{\mathrm{an}}(E)| < 1/2$ requires the conductor term to satisfy $\frac{\log(N/4\pi^2) - 2\gamma_{\mathrm{EM}}}{L} < \frac{1}{2} + o(1)$, i.e.,
   $$L \ge 2\log N - 2\log(4\pi^2) - 4\gamma_{\mathrm{EM}} - o(1) = 2\log N - 9.660 - o(1). \tag{3.1}$$
3. **Typical-spacing threshold:** On the mean-spacing grid $\gamma_k = \frac{2\pi k}{\log N}$, separating $r$ from $r+1$ to error $< 1/2$ via $\widetilde{T}_L(E)$ requires $Z_L^{\mathrm{grid}}(N) = \frac{\log N}{L} - 1 < 1/2$, i.e.,
   $$L > \frac{2}{3}\log N. \tag{3.2}$$

### 3.3. Algorithmic Complexity of $T_L(E_T)$ for $3 \times 3 \times 3$ Tensors over $\mathbb{Q}$

**Theorem 3.3 (Exponential bit-complexity of rank determination via $T_L(E_T)$).**
Let $T \in \mathbb{Z}^{3 \times 3 \times 3}$ be a smooth integer tensor of height $H(T)$ and bit-length $b = \log(H(T) + 2)$.
1. *(Unconditional conductor bound)* The ternary cubic $f_T(X, Y, Z) = \det(X A_1 + Y A_2 + Z A_3)$ has coefficients of size $\le 6 H(T)^3$. Its Aronhold invariants $S(f_T), T_{\mathrm{Aron}}(f_T)$ have degrees $4, 6$ in the coefficients of $f_T$ (hence degrees $12, 18$ in $T$), and the discriminant $\Delta(E_T) = \Delta(f_T)$ has degree $36$ in $T$. Thus the conductor satisfies
   $$N_{E_T} \le |\Delta(E_T)| \ll H(T)^{36}, \qquad \log N_{E_T} \le 36 b + O(1). \tag{3.3}$$
   Generically (on a positive-density set of $T \in \mathbb{Z}^{3 \times 3 \times 3}$ where $\Delta(f_T)$ is nearly squarefree), $\log N_{E_T} = \Theta(b)$.
2. *(Conditional on Elliptic RH from OpenAI Family 386)* To determine $r_{\mathrm{an}}(E_T)$ to error $< 1/2$ via $T_L(E_T)$ (or via $\widetilde{T}_L(E_T)$ for typical curves with $\gamma_1(E_T) \asymp 1/\log N_{E_T}$), one must choose $L = \Theta(\log N_{E_T})$. The prime sum $T_L(E_T)$ ranges over all prime powers $p^j < X := e^L = N_{E_T}^{\Theta(1)}$, which contains
   $$\pi(X) \sim \frac{N_{E_T}^{\Theta(1)}}{\log N_{E_T}}$$
   primes. Even with optimal point-counting algorithms (Schoof–Elkies–Atkin per prime, or Harvey's average polynomial-time algorithm), evaluating $T_L(E_T)$ to error $< 1/2$ takes time
   $$\widetilde{\Theta}\!\left(N_{E_T}^{\Theta(1)}\right) = 2^{\Theta(b)},$$
   which is **polynomial in the conductor $N_{E_T}$** and **exponential in the tensor bit-length $b$**.

*Structural contrast.* Although $T_L(E_T)$ is an **unconditional $\mathrm{GL}_3(\mathbb{Q})^3$-invariant** (Proposition 1.1) and its limit distinguishes finite vs. infinite Beauville fibers (conditionally on Family 386), evaluating $T_L(E_T)$ accurately enough to read off that integer invariant is exponentially expensive in $b$ — in sharp contrast to polynomial-time classical invariants like $S(f_T), T_{\mathrm{Aron}}(f_T), j(E_T)$, and matching the $N_E^{1/2+\varepsilon} = 2^{\Theta(b)}$ complexity of computing $L^{(r)}(E_T, 1)$ via the approximate functional equation.

---

## 4. Sharp Comparison with Global-to-Local $\mathrm{TI}_{\mathrm{SL}}$ Transfer (`GlobalSpecialLinearTensorIsomorphismByReductionModPrimes`)

In our package `GlobalSpecialLinearTensorIsomorphismByReductionModPrimes`, the reduction from global special-linear tensor isomorphism $\mathrm{TI}_{\mathrm{SL}}$ to $\mathrm{TI}$ over $\mathbb{Q}$ relies on reducing modulo primes $p \le B$ to detect whether a rational scaling charge $\alpha \in \mathbb{Q}^\times$ lies in $(\mathbb{Q}^\times)^n$. Bounding $B = \operatorname{poly}(\log H(\alpha), n)$ required **GRH for Kummer/Dedekind $L$-functions** of $K = \mathbb{Q}(\zeta_n, \alpha^{1/n})$.

We now establish cleanly what Elliptic RH + Symmetric-Power RH (conditional on Family 386) **does** and **does not** buy for this program.

### 4.1. What Elliptic RH + Symmetric-Power RH DOES Buy: Effective Sato–Tate & Good-Prime Selection

For a non-CM elliptic curve $E/\mathbb{Q}$ of conductor $N_E$ and a good prime $p \nmid N_E$, write $a_p(E) = 2\sqrt{p}\cos\theta_p$ with $\theta_p \in [0, \pi]$. Let $\mu_{\mathrm{ST}}(d\theta) = \frac{2}{\pi}\sin^2\theta\,d\theta$ be the Sato–Tate measure, and let $U_k(\cos\theta) = \frac{\sin((k+1)\theta)}{\sin\theta}$ ($k \ge 0$) be the orthonormal Chebyshev characters of $\mathrm{SU}(2)$.

**Theorem 4.1 (Effective Sato–Tate and poly-logarithmic good-prime selection, conditional on Symmetric-Power RH from OpenAI Family 386).**
Let $E/\mathbb{Q}$ be a non-CM elliptic curve of conductor $N_E$. By Newton–Thorne (2021), $\operatorname{Sym}^k L(E, s)$ is unconditionally automorphic and entire for every $k \ge 1$, with analytic conductor satisfying $\log \mathfrak{q}(\operatorname{Sym}^k E) \ll k \log(N_E (k+2))$. Assuming the Riemann Hypothesis for $\operatorname{Sym}^k L(E, s)$ for all $k \ge 1$ (OpenAI Family 386):

1. **Chebyshev moments and smooth observables:** For every $k \ge 1$ and $X \ge 2$,
   $$\sum_{\substack{p \le X \\ p \nmid N_E}} U_k(\cos\theta_p)\log p \ll k\, X^{1/2} \log(N_E k X). \tag{4.1}$$
   Consequently, for any smooth test function $f : [0, \pi] \to \mathbb{R}$ with $\sum_{k \ge 1} k |\hat{f}(k)| < \infty$ (where $\hat{f}(k) = \int_0^\pi f(\theta) U_k(\cos\theta)\,d\mu_{\mathrm{ST}}$),
   $$\frac{1}{\pi(X)} \sum_{\substack{p \le X \\ p \nmid N_E}} f(\theta_p) = \int_0^\pi f\,d\mu_{\mathrm{ST}} + O_f\!\left(X^{-1/2} \log(N_E X)\right). \tag{4.2}$$

2. **Sharp interval discrepancy (Rouse–Thorner bound):** Applying the degree-$K$ Beurling–Selberg majorant/minorant to $\mathbf{1}_{[\alpha, \beta]}$ (whose Chebyshev coefficients decay as $1/k$) and optimizing $K = \lfloor X^{1/4}(\log(N_E X))^{-1/2}\rfloor$ yields
   $$D_{\mathrm{ST}}(E; X) := \sup_{[\alpha, \beta] \subseteq [0, \pi]} \left|\frac{\#\{p \le X,\, p \nmid N_E : \theta_p \in [\alpha, \beta]\}}{\pi(X)} - \mu_{\mathrm{ST}}([\alpha, \beta])\right| \ll X^{-1/4}\sqrt{\log(N_E X)}. \tag{4.3}$$

3. **Effective $\operatorname{poly}(\log N_E)$ least good prime with prescribed Frobenius angle:** For any fixed nonempty open interval $I \subseteq [0, \pi]$ (with $\mu_{\mathrm{ST}}(I) > 0$), choosing a smooth nonnegative bump $0 \le \phi \le \mathbf{1}_I$ with $\int \phi\,d\mu_{\mathrm{ST}} > 0$ in (4.2) shows that the least prime $p \nmid N_E$ with $\theta_p \in I$ satisfies
   $$p_{\min}(E; I) \ll_I (\log N_E)^2 (\log\log(N_E + 3))^2. \tag{4.4}$$
   In particular, for a smooth $3 \times 3 \times 3$ tensor $T \in \mathbb{Z}^{3 \times 3 \times 3}$ of bit-length $b$ with non-CM Jacobian $E_T$, taking $I = [\pi/6, \pi/3]$ guarantees a prime
   $$p = O\!\left(b^2 (\log b)^2\right)$$
   at which $E_T \bmod p$ is simultaneously **smooth** ($p \nmid N_{E_T}$), **ordinary** ($a_p \not\equiv 0 \pmod p$), and **non-anomalous** ($a_p \ne 1$, so $p \nmid \#E_T(\mathbb{F}_p)$), and more generally allows prescribing any open interval for $a_p(E_T)/(2\sqrt{p})$ (and hence for $\#E_T(\mathbb{F}_p)$) within $\widetilde{O}(b^2)$.

*(Remark on CM curves.)* If $E_T/\mathbb{Q}$ has CM by an imaginary quadratic field $K_0$, then $a_p = 0$ for inert primes $p$, while for split primes $p$ the curve is automatically ordinary; since $K_0$ is one of only $9$ class-number-1 fields ($|D_{K_0}| \le 163$), the least split good prime is bounded unconditionally by $O(\log N_{E_T})$ (simply avoiding the $O(\log N_{E_T})$ bad primes in a fixed Chebotarev progression of density $1/2$).

### 4.2. What Elliptic RH + Symmetric-Power RH Does NOT Buy: Sharp Obstruction to Discharging Kummer/Dedekind GRH

**Theorem 4.2 (Representation-theoretic separation and persistence of the Kummer/Dedekind GRH hypothesis, unconditional).**
The Riemann Hypothesis for $L(E, s)$ and all $\operatorname{Sym}^k L(E, s)$ ($k \ge 1$) across all elliptic curves $E/\mathbb{Q}$ does **not** imply GRH for the Dedekind/Artin $L$-functions of Kummer extensions $K = \mathbb{Q}(\zeta_n, \alpha^{1/n})/\mathbb{Q}$, and therefore does **not** discharge the GRH hypothesis in `GlobalSpecialLinearTensorIsomorphismByReductionModPrimes`.

*Proof.* We analyze the exact Galois representations and $L$-function factorizations covered by $\operatorname{Sym}^k L(E, s)$ ($k \ge 1$):

1. **Motivic weight separation (non-CM curves):** For any non-CM elliptic curve $E/\mathbb{Q}$ and every $k \ge 1$, the $\ell$-adic representation $\operatorname{Sym}^k \rho_{E,\ell} : G_\mathbb{Q} \to \mathrm{GL}_{k+1}(\mathbb{Q}_\ell)$ is irreducible, has Zariski-dense image in $\mathrm{GL}_{k+1}$ (via $\operatorname{Sym}^k(\mathrm{GL}_2)$), and has motivic weight $k$ with distinct Hodge–Tate weights $\{0, 1, \dots, k\}$. By Newton–Thorne (2021), $\operatorname{Sym}^k L(E, s)$ is the $L$-function of a **cuspidal** automorphic representation of $\mathrm{GL}_{k+1}(\mathbb{A}_\mathbb{Q})$, hence is primitive and shares **no** Euler-product factor with any Artin $L$-function $L(s, \rho)$ (which has motivic weight $0$, finite image, and all Hodge–Tate weights equal to $0$).

2. **Exact CM boundary (at most 9 quadratic Dirichlet $L$-functions):** If $E/\mathbb{Q}$ has CM by an imaginary quadratic field $K_0 = \mathbb{Q}(\sqrt{-D})$, then $\rho_{E,\ell} \cong \operatorname{Ind}_{G_{K_0}}^{G_\mathbb{Q}} \psi_\ell$ for an algebraic Hecke character $\psi$ of infinity type $(1, 0)$. For $k = 2$,
   $$\operatorname{Sym}^2 L(E, s) = L(s, \psi^2) \cdot L(s, \chi_{K_0}) \qquad (\text{unitary normalization}),$$
   where $\chi_{K_0}$ is the quadratic Dirichlet character of $K_0/\mathbb{Q}$. (For all other $k \ge 1$, the irreducible constituents are Hecke $L$-functions of positive weight $k$, plus $\zeta(s)$ when $4 \mid k$ and $L(s, \chi_{K_0})$ when $k \equiv 2 \pmod 4$.) Crucially:
   - Because $E$ is defined over $\mathbb{Q}$, $K_0$ must have class number $1$, so there are **only $9$ such fields** ($D \in \{3, 4, 7, 8, 11, 19, 43, 67, 163\}$).
   - Twisting $E$ by an arbitrary quadratic character $\chi$ yields $\operatorname{Sym}^2(\rho_E \otimes \chi) = \operatorname{Sym}^2(\rho_E) \otimes \chi^2 = \operatorname{Sym}^2(\rho_E)$, so quadratic twists of CM curves **never** generate new Dirichlet characters!
   - Thus, across **all** elliptic curves $E/\mathbb{Q}$ and all $k \ge 1$, the only nontrivial Artin $L$-functions dividing any $\operatorname{Sym}^k L(E, s)$ are those **9 fixed quadratic Dirichlet $L$-functions** $L(s, \chi_{-D})$.

3. **Missing $L$-functions required by `GlobalSpecialLinearTensorIsomorphismByReductionModPrimes`:** Detecting $\alpha \in \mathbb{Q}^\times \setminus (\mathbb{Q}^\times)^n$ via reduction mod $p$ requires effective Chebotarev bounds for:
   - arbitrary quadratic Dirichlet $L$-functions $L(s, \chi_\alpha)$ of unbounded conductor (already needed for $n = 2$),
   - Dirichlet $L$-functions of order $n \ge 3$, and
   - non-abelian Artin $L$-functions of $\operatorname{Gal}(\mathbb{Q}(\zeta_n, \alpha^{1/n})/\mathbb{Q}) \hookrightarrow \mathbb{Z}/n\mathbb{Z} \rtimes (\mathbb{Z}/n\mathbb{Z})^\times$ for $n \ge 3$.
   None of these appear in $\{\operatorname{Sym}^k L(E, s) : E/\mathbb{Q},\, k \ge 1\}$ outside the 9 fixed quadratic fields above.

4. **Absolute local-global barrier (Grunwald–Wang $n = 8$):** Even under full GRH for all Artin $L$-functions, no prime-reduction test over odd primes $p$ can detect $\alpha = 16 = 2^4 \in \mathbb{Q}^\times \setminus (\mathbb{Q}^\times)^8$: for every odd prime $p$, one of $2, -2, -1$ is a square in $\mathbb{F}_p^\times$, so $16 = (2)^4 = (-2)^4 = (-1)^2 \cdot 2^4$ is always an $8$-th power in $\mathbb{F}_p^\times$ (equivalently, $\operatorname{Gal}(\mathbb{Q}(\zeta_8, 16^{1/8})/\mathbb{Q}) = \operatorname{Gal}(\mathbb{Q}(\zeta_8)/\mathbb{Q}) \cong (\mathbb{Z}/2\mathbb{Z})^2$ has no cyclic quotient of order $8$, so every unramified Frobenius has order $\le 2$ and $\alpha = 16$ is locally an $8$-th power at every place $v \ne 2$). $\square$

---

## 5. Computational Verification on Explicit $3 \times 3 \times 3$ Determinantal Cubics

The companion script `verify_elliptic_rh_transfer.py` constructs three explicit non-CM $3 \times 3 \times 3$ integer tensors $T_0, T_1, T_2 \in \mathbb{Z}^{3 \times 3 \times 3}$ of exact ranks $0, 1, 2$ via the exact determinantal identity:
$$\det\begin{pmatrix} X & 0 & Y \\ 0 & Z & X \\ Y & -X & a X + b Z \end{pmatrix} = X^3 + a X^2 Z + b X Z^2 - Y^2 Z.$$

### 5.1. Curves, Conductors, and Unconditional Rank Verification

| Tensor | Curve $E_{T_r} : y^2 = x(x^2 + ax + b)$ | $j(E_{T_r})$ (non-CM) | Exact $N_{E_r}$ | $w_{E_r}$ | Exact $\operatorname{rank} E_{T_r}(\mathbb{Q})$ |
| :--- | :--- | :---: | :---: | :---: | :---: |
| $T_0$ | $E_0 : y^2 = x(x^2 + x - 2)$ | $21952/9 \notin \mathbb{Z}$ | $96 = 2^5 \cdot 3$ | $+1$ | $0$ |
| $T_1$ | $E_1 : y^2 = x(x^2 + x - 4)$ | $35152/17 \notin \mathbb{Z}$ | $136 = 2^3 \cdot 17$ | $-1$ | $1$ (gen. $(2, 2)$) |
| $T_2$ | $E_2 : y^2 = x(x^2 + 10x + 8)$ | $438976/17 \notin \mathbb{Z}$ | $1088 = 2^6 \cdot 17$ | $+1$ | $2$ (gens. $(-1, 1), (2, 8)$) |

- **Exact Fricke verification:** All three conductors and root numbers match $S(1/t)/(t^2 S(t)) = w_{E_r}$ to $8$ decimal places (`+1.00000000`, `-1.00000000`, `+1.00000000`).
- **Unconditional exact 2-isogeny descent for $E_2$:** On $E_2 : y^2 = x(x^2 + 10x + 8)$, $\phi(E_2(\mathbb{Q})) \subseteq \{\pm 1, \pm 2\}$ is hit completely by $O, T=(0,0), P_1=(-1,1), P_1+T=(-8,-8)$ ($|\operatorname{im}\phi| = 4$). On the dual curve $E'_2 : y^2 = x(x^2 - 20x + 68)$, $x'^2 - 20x' + 68 > 0$ for all $x' < 0$, forcing $\psi(E'_2(\mathbb{Q})) \subseteq \{1, 2, 17, 34\}$, which is hit completely by $O', T'=(0,0), Q'=(2,8), Q'+T'$ ($|\operatorname{im}\psi| = 4$). By the exact $2$-isogeny rank formula, $2^{\operatorname{rank} E_2(\mathbb{Q}) + 2} = 4 \cdot 4 = 16$, proving unconditionally that $\operatorname{rank} E_2(\mathbb{Q}) = 2$.

### 5.2. Convergence of $T_L$, $\widetilde{T}_L$, and $T_L^{\mathrm{sharp}}$ ($p \le 5000$, $L \le 8.5$)

Cross-check of the Archimedean integral (2.3) at $L = 5.0$: time-domain Simpson quadrature gives $I_\Gamma(5.0) = -0.499157$, matching frequency-domain quadrature $-0.499157$ to $6$ decimal places.

**$E_0$ (rank $0$, $N = 96$):**

| $L$ | $e^L$ | $T_L$ (raw) | $T_L - 0$ | $-\frac{\log(N/4\pi^2)}{L}$ | $\widetilde{T}_L$ (corrected) | $\widetilde{T}_L - 0$ | $T_L^{\mathrm{sharp}}$ |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 4.0 | 54.6 | 0.1814 | +0.1814 | -0.2221 | 0.1543 | **+0.1543** | -0.1245 |
| 5.0 | 148.4 | 0.1151 | +0.1151 | -0.1777 | 0.0451 | **+0.0451** | +0.2229 |
| 6.0 | 403.4 | 0.1364 | +0.1364 | -0.1481 | 0.0504 | **+0.0504** | +0.1985 |
| 7.0 | 1096.6 | 0.1325 | +0.1325 | -0.1269 | 0.0416 | **+0.0416** | -0.2917 |
| 8.0 | 2981.0 | 0.1075 | +0.1075 | -0.1111 | 0.0167 | **+0.0167** | +0.2936 |
| 8.5 | 4914.8 | 0.1195 | +0.1195 | -0.1045 | 0.0296 | **+0.0296** | +0.2266 |

**$E_1$ (rank $1$, $N = 136$):**

| $L$ | $e^L$ | $T_L$ (raw) | $T_L - 1$ | $-\frac{\log(N/4\pi^2)}{L}$ | $\widetilde{T}_L$ (corrected) | $\widetilde{T}_L - 1$ | $T_L^{\mathrm{sharp}}$ |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 4.0 | 54.6 | 0.8566 | -0.1434 | -0.3092 | 1.0562 | **+0.0562** | 1.2486 |
| 5.0 | 148.4 | 0.9408 | -0.0592 | -0.2474 | 1.0595 | **+0.0595** | 0.6257 |
| 6.0 | 403.4 | 0.9528 | -0.0472 | -0.2062 | 1.0283 | **+0.0283** | 0.9704 |
| 7.0 | 1096.6 | 0.9852 | -0.0148 | -0.1767 | 1.0352 | **+0.0352** | 1.0235 |
| 8.0 | 2981.0 | 0.9843 | -0.0157 | -0.1546 | 1.0184 | **+0.0184** | 1.1366 |
| 8.5 | 4914.8 | 0.9938 | -0.0062 | -0.1455 | 1.0222 | **+0.0222** | 1.0020 |

**$E_2$ (rank $2$, $N = 1088$):**

| $L$ | $e^L$ | $T_L$ (raw) | $T_L - 2$ | $-\frac{\log(N/4\pi^2)}{L}$ | $\widetilde{T}_L$ (corrected) | $\widetilde{T}_L - 2$ | $T_L^{\mathrm{sharp}}$ |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 4.0 | 54.6 | 1.3803 | **-0.6197** | -0.8291 | 2.1484 | **+0.1484** | 1.2933 |
| 5.0 | 148.4 | 1.4737 | **-0.5263** | -0.6633 | 2.0660 | **+0.0660** | 1.8410 |
| 6.0 | 403.4 | 1.5945 | -0.4055 | -0.5527 | 2.0752 | **+0.0752** | 1.7183 |
| 7.0 | 1096.6 | 1.6223 | -0.3777 | -0.4738 | 2.0261 | **+0.0261** | 1.9331 |
| 8.0 | 2981.0 | 1.6909 | -0.3091 | -0.4145 | 2.0388 | **+0.0388** | 1.8248 |
| 8.5 | 4914.8 | 1.7040 | -0.2960 | -0.3902 | 2.0293 | **+0.0293** | 1.7474 |

**Key empirical confirmations:**
1. **Fejér positivity:** $\widetilde{T}_L(E_r) - r > 0$ at **every single $L$** for all three curves, decaying cleanly toward $0$ (to $+0.0296, +0.0222, +0.0293$ at $L = 8.5$).
2. **Conductor-term bottleneck for raw $T_L$:** On $E_2$ ($N = 1088$), raw $T_L$ fails to separate rank $2$ from rank $1$ at $L = 4.0$ ($T_L = 1.3803$) and $L = 5.0$ ($T_L = 1.4737$) precisely because $-\frac{\log(N/4\pi^2)}{L} = -0.6633 < -0.5$, crossing the threshold only near $L \approx 2\log(N/4\pi^2) \approx 6.63$ (Theorem 3.2(2)).
3. **Dirichlet oscillation of sharp cutoff:** $T_L^{\mathrm{sharp}}$ oscillates by $\pm 0.29$ on $E_0$ even at $L = 8.0$ (17× worse than $\widetilde{T}_L = +0.0167$), illustrating Theorem 3.1.
4. **Sato–Tate & Grunwald–Wang:** Over the $667$ good primes $p \le 5000$, all three non-CM curves show KS discrepancies $D_{\mathrm{ST}}(E_r; 5000) \in [0.0256, 0.0397]$, Chebyshev moments $|U_k| < 0.05$, and least good ordinary non-anomalous prime $p_{\min} = 5$. Meanwhile, $\alpha = 16$ is verified to be an $8$-th power modulo all $668$ odd primes $p \le 5000$, confirming the Grunwald–Wang $n = 8$ obstruction.
