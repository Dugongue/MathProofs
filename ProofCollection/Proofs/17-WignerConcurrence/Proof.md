# Discrete Wigner Phase-Space Concurrence Formula, Exact Concurrent Spectrum {0, 2}, and Universal Incompatibility Bounds for Complete Sets of (p + 1) MUBs in Prime Dimensions d = p

## Proofs

---

## 1. Proof of Theorem 1

**(1) Exact Phase-Space Formula.** Summing $\Pi_{\ell_r} = \frac{1}{p}\sum_{\mathbf{x} \in \ell_r} A_{\mathbf{x}}$ over $r = 0, \dots, p$ and collecting the coefficient of each $A_{\mathbf{x}}$ yields
$$S_{\vec{\ell}} = \sum_{r=0}^p \Pi_{\ell_r} = \frac{1}{p}\sum_{r=0}^p \sum_{\mathbf{x} \in \ell_r} A_{\mathbf{x}} = \frac{1}{p}\sum_{\mathbf{x} \in \mathbb{F}_p^2} \mu_{\vec{\ell}}(\mathbf{x})\, A_{\mathbf{x}}.$$

**(2) Exact Concurrent Spectrum $\{0, 2\}$.** In the affine plane $\mathbb{F}_p^2$, the $p + 1$ lines passing through a fixed point $\mathbf{x}_0 \in \mathbb{F}_p^2$ intersect pairwise solely at $\mathbf{x}_0$ and therefore partition $\mathbb{F}_p^2 \setminus \{\mathbf{x}_0\}$ into $p + 1$ disjoint sets of size $p - 1$. Hence $\mu_{\vec{\ell}}(\mathbf{x}_0) = p + 1$ and $\mu_{\vec{\ell}}(\mathbf{x}) = 1$ for all $\mathbf{x} \ne \mathbf{x}_0$. Substituting into (1) and using $\sum_{\mathbf{x} \in \mathbb{F}_p^2} A_{\mathbf{x}} = p I_p$ gives
$$S_{\vec{\ell}} = \frac{1}{p}\left(p A_{\mathbf{x}_0} + \sum_{\mathbf{x} \in \mathbb{F}_p^2} A_{\mathbf{x}}\right) = A_{\mathbf{x}_0} + I_p.$$
Since $A_{\mathbf{x}_0}$ is Hermitian and involutory ($A_{\mathbf{x}_0}^2 = I_p$) with $\operatorname{Tr}(A_{\mathbf{x}_0}) = 1$, its eigenvalues are $+1$ (multiplicity $\frac{p+1}{2}$) and $-1$ (multiplicity $\frac{p-1}{2}$). Adding $I_p$ shifts the spectrum to $2$ (multiplicity $\frac{p+1}{2}$) and $0$ (multiplicity $\frac{p-1}{2}$).

**(3) Universal Hilbert–Schmidt Energy.** Squaring $S_{\vec{\ell}} = \frac{1}{p}\sum_{\mathbf{x}} \mu_{\vec{\ell}}(\mathbf{x}) A_{\mathbf{x}}$ and applying the orthogonality relation $\operatorname{Tr}(A_{\mathbf{x}} A_{\mathbf{y}}) = p\,\delta_{\mathbf{x}, \mathbf{y}}$ gives
$$\operatorname{Tr}(S_{\vec{\ell}}^2) = \frac{1}{p^2}\sum_{\mathbf{x}, \mathbf{y} \in \mathbb{F}_p^2} \mu_{\vec{\ell}}(\mathbf{x}) \mu_{\vec{\ell}}(\mathbf{y})\, p\,\delta_{\mathbf{x}, \mathbf{y}} = \frac{1}{p}\sum_{\mathbf{x} \in \mathbb{F}_p^2} \mu_{\vec{\ell}}(\mathbf{x})^2.$$
Combinatorially, any two lines from distinct parallel classes in $\mathbb{F}_p^2$ intersect in exactly one point, so
$$\sum_{\mathbf{x} \in \mathbb{F}_p^2} \mu_{\vec{\ell}}(\mathbf{x})^2 = \sum_{r=0}^p |\ell_r| + \sum_{r \ne s} |\ell_r \cap \ell_s| = (p + 1)p + (p + 1)p = 2p(p + 1).$$
Dividing by $p$ yields $\operatorname{Tr}(S_{\vec{\ell}}^2) = 2(p + 1)$.

**(4) Strict Separation from Concurrent Norm $2$.** Because every degree-$4$ nonnegative test polynomial $x(\Lambda - x)(c_0 + c_1 x)^2$ is a special case ($c_2 = 0$) of the degree-$6$ test polynomials $x(\Lambda - x)(c_0 + c_1 x + c_2 x^2)^2$, the degree-$6$ Hankel lower bound dominates the degree-$4$ Hankel lower bound: $(p + 1)\eta_{\mathrm{Hankel}}^{(6)}(p + 1, p) \ge \Lambda_{\mathrm{deg4}}(p + 1, p)$. Evaluating $\Lambda_{\mathrm{deg4}}(m, k) = 1 + \frac{m - 2 + \sqrt{(k - 1)(m - 1) + 1}}{k}$ at $(m, k) = (p + 1, p)$ yields
$$\max_{\vec{\ell}} \|S_{\vec{\ell}}\| \;\ge\; (p + 1)\eta_{\mathrm{Hankel}}^{(6)}(p + 1, p) \;\ge\; \Lambda_{\mathrm{deg4}}(p + 1, p) = 2 - \frac{1}{p} + \sqrt{1 - \frac{1}{p} + \frac{1}{p^2}} > 2$$
for every $p \ge 3$, since $1 - \frac{1}{p} + \frac{1}{p^2} \ge \frac{7}{9} > \frac{1}{9} \ge \frac{1}{p^2}$. The limit $\lim_{p \to \infty}(p + 1)\eta_{\mathrm{Hankel}}^{(6)}(p + 1, p) = 2 + \sqrt{2}$ follows immediately from Theorem 3 below. $\square$

---

## 2. Proof of Theorem 2

By Weyl–Heisenberg translation covariance $T(\mathbf{v}) \Pi_\ell T(\mathbf{v})^\dagger = \Pi_{\ell + \mathbf{v}}$ ($\mathbf{v} \in \mathbb{F}_5^2$), every line tuple $\vec{\ell} = (\ell_0, \ell_1, \ell_2, \ell_3, \ell_4, \ell_\infty)$ is unitarily equivalent to a unique tuple whose horizontal line is $\ell_0 = \{y = 0\}$ and whose vertical line is $\ell_\infty = \{x = 0\}$ (by translating the unique intersection point $\ell_0 \cap \ell_\infty$ to $\mathbf{0}$). Thus the $5^6 = 15,625$ tuples partition into $25$-element unitary orbits indexed by the $5^4 = 625$ intercepts $(c_1, c_2, c_3, c_4) \in \mathbb{F}_5^4$ of the four remaining slopes.

Exhaustive numerical diagonalization of all $625$ Hermitian $5 \times 5$ matrices $S_{\vec{\ell}}$ confirms:
1. Exactly $9$ distinct spectra occur across all $625$ reduced tuples (hence all $15,625$ tuples).
2. The unique reduced concurrent tuple $(0, 0, 0, 0)$ (representing $25$ total tuples) achieves the minimum operator norm $2$ with spectrum $\{0, 0, 2, 2, 2\}$.
3. Exactly $80$ reduced tuples (representing $80 \times 25 = 2,000$ total tuples) achieve the maximum operator norm $\lambda_{\max}(5) \approx 3.0541903$. Every maximizing tuple has point-concurrence multiplicity profile $\{0: 7,\; 1: 9,\; 2: 6,\; 3: 3\}$ (no point lies on $4$ or more lines), and its eigenvalues satisfy the exact $\mathbb{Q}(\sqrt{5})$ characteristic polynomial
   $$(x - 1)\left(x^4 - 5 x^3 + 7 x^2 - \frac{27 + 3\sqrt{5}}{10} x + \frac{15 + 3\sqrt{5}}{50}\right) = 0$$
   (verified to accuracy $< 10^{-13}$ on all $80$ reduced tuples). Applying the standard dual upper bound $\eta \le \frac{1}{6}\max_{\vec{\ell}}\|S_{\vec{\ell}}\|$ gives $\eta(M^{(0)}, \dots, M^{(5)}) \le 0.5090317$. $\square$

---

## 3. Proof of Theorem 3

**(Degree-4 Expansion)** Substituting $m = p + 1, k = p$ into $\eta_{\mathrm{Hankel}}^{(4)}(m, k) = \frac{k + m - 2 + \sqrt{(k - 1)(m - 1) + 1}}{mk}$ and writing $u := p^{-1}$ gives
$$\begin{aligned}
\eta_{\mathrm{Hankel}}^{(4)}(p + 1, p)
&= \frac{2p - 1 + \sqrt{p^2 - p + 1}}{p(p + 1)}
= \frac{u\big(2 - u + \sqrt{1 - u + u^2}\big)}{1 + u} \\
&= u\Big(3 - \frac{3}{2} u + \frac{3}{8} u^2 + O(u^3)\Big)\big(1 - u + u^2 + O(u^3)\big) \\
&= 3 u - \frac{9}{2} u^2 + \frac{39}{8} u^3 + O(u^4),
\end{aligned}$$
proving the first expansion.

**(Degree-6 Expansion)** At $m = p + 1, k = p$, the depressed degree-$6$ Hankel cubic $y^3 - (2mk - 3m - 3k + 9) y - 2(m + k - 3) = 0$ ([15 Degree Six Hankel](../15-DegreeSixHankel/Proof.md), Theorem 1) becomes
$$y^3 - (2p^2 - 4p + 6) y - 4(p - 1) = 0.$$
Writing $z := y / p = u y$, this reads
$$z^3 - (2 - 4u + 6u^2) z - 4u^2(1 - u) = 0.$$
Expanding the largest root as $z(u) = c_0 + c_1 u + c_2 u^2 + O(u^3)$ and equating powers of $u$:
- $u^0$: $c_0^3 - 2 c_0 = 0 \implies c_0 = \sqrt{2}$ (largest root);
- $u^1$: $(3 c_0^2 - 2) c_1 + 4 c_0 = 0 \implies 4 c_1 = -4\sqrt{2} \implies c_1 = -\sqrt{2}$;
- $u^2$: $(3 c_0^2 - 2) c_2 + 3 c_0 c_1^2 + 4 c_1 - 6 c_0 - 4 = 0 \implies 4 c_2 = 4 + 4\sqrt{2} \implies c_2 = 1 + \sqrt{2}$.

Thus $z(u) = \sqrt{2} - \sqrt{2}\, u + (1 + \sqrt{2}) u^2 + O(u^3)$. Substituting into $\eta_{\mathrm{Hankel}}^{(6)}(p + 1, p) = \frac{2p - 2 + p z(u)}{p(p + 1)} = \frac{u(2 - 2u + z(u))}{1 + u}$ yields
$$\begin{aligned}
\eta_{\mathrm{Hankel}}^{(6)}(p + 1, p)
&= u\big((2 + \sqrt{2}) - (2 + \sqrt{2}) u + (1 + \sqrt{2}) u^2 + O(u^3)\big)\big(1 - u + u^2 + O(u^3)\big) \\
&= (2 + \sqrt{2}) u - (4 + 2\sqrt{2}) u^2 + (5 + 3\sqrt{2}) u^3 + O(u^4).
\end{aligned}$$
Dividing the leading coefficients yields $\lim_{p \to \infty} \frac{\eta_{\mathrm{Hankel}}^{(6)}(p + 1, p)}{\eta_{\mathrm{Hankel}}^{(4)}(p + 1, p)} = \frac{2 + \sqrt{2}}{3} \approx 1.13807119$. $\square$
