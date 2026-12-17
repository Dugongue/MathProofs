# Spontaneous m-k Symmetry Breaking Between (3, 4) and (4, 3), Exact Golden-Ratio Extremality of Complete C^3 MUBs, and General (m, k) Degree-6 O(sqrt(epsilon)) Stability

## Proofs

---

## 1. Proof of Theorem 1

**(1) Exact General-$(m, k)$ Degree-6 Quadrature Identity.** Let $\mathbb{E}_0[\cdot]$ denote the linear functional on polynomials of degree $\le 6$ defined by $\mathbb{E}_0[x^L] := \mu_L^{(0)}$ ($1 \le L \le 6$), and consider the inner product $\langle f, h \rangle_0 := \mathbb{E}_0[x f(x) h(x)]$ on polynomials of degree $\le 2$. In the monomial basis $\{1, x, x^2\}$, its Gram matrix is $H_0^{(3)} \succ 0$ and the matrix of multiplication by $x$ is $H_1^{(3)}$. The monic degree-$3$ orthogonal polynomial $p_3^{(m,k)}(x) := (x - \Lambda_0)(x - \Lambda_1)(x - \Lambda_2) = (x - \Lambda_0) g_{m,k}(x)$ is orthogonal to all polynomials of degree $\le 2$ with respect to $\langle \cdot, \cdot \rangle_0$:
$$\mathbb{E}_0\!\big[x^{j+1}(x - \Lambda_0) g_{m,k}(x)\big] = \langle x^j, p_3^{(m,k)} \rangle_0 = 0 \qquad (j = 0, 1, 2).$$
In coordinates $c := (c_0, c_1, 1)^T \in \mathbb{R}^3$ of $g_{m,k}(x)$, this reads $(H_1^{(3)} - \Lambda_0 H_0^{(3)}) c = 0$, and therefore
$$\mathbb{E}_0\!\Big[-P_6^{(m,k)}(x; \Lambda_0)\Big] = \mathbb{E}_0\!\big[x(x - \Lambda_0) g_{m,k}(x)^2\big] = c^T\big(H_1^{(3)} - \Lambda_0 H_0^{(3)}\big) c = 0.$$
Now let $\mathbb{E}[f(S)] := \frac{1}{k^m d}\sum_{\vec{a} \in \{0,\dots,k-1\}^m}\operatorname{Tr}(f(S_{\vec{a}}))$. By the exact moment formulas for pairwise unbiased $(m, k)$-tuples ([15 Degree Six Hankel](../15-DegreeSixHankel/Proof.md), Lemma 1.1), $\mathbb{E}[S^L] = \mu_L^{(0)}$ for $L = 1, \dots, 5$ and $\mathbb{E}[S^6] = \mu_6^{(0)} + \frac{3}{k^3 d}\mathcal{D}_3$. Since $-P_6^{(m,k)}(x; \Lambda_0) = x(x - \Lambda_0) g_{m,k}(x)^2$ is monic of degree $6$, its expectation differs from $\mathbb{E}_0[-P_6^{(m,k)}(x; \Lambda_0)]$ solely in the degree-$6$ term:
$$\mathbb{E}\!\Big[-P_6^{(m,k)}(S; \Lambda_0)\Big] = \mathbb{E}_0\!\Big[-P_6^{(m,k)}(x; \Lambda_0)\Big] + \big(\mu_6 - \mu_6^{(0)}\big) = \frac{3}{k^3 d}\,\mathcal{D}_3.$$

**(2) Exact Degree-5 Normalization Constant.** Since $R_5^{(m,k)}(x) = x g_{m,k}(x)^2$ has degree $5$ and $\mu_1, \dots, \mu_5$ are universal, we have $\mathbb{E}[R_5^{(m,k)}(S)] = c^T H_0^{(3)} c$, where $c = (c_0, c_1, 1)^T$ is uniquely determined by the first two rows of $(H_1^{(3)} - \Lambda_0 H_0^{(3)}) c = 0$. Expanding $\frac{m k^3}{3} c^T H_0^{(3)} c$ in terms of $(m, k, y_0)$ and reducing modulo $y_0^3 - p y_0 - q = 0$ yields the exact closed-form expression
$$C_6(m, k) = \frac{m^2}{3 k^2}\Big((mk + 6)y_0^2 + (8mk - 6m - 6k + 18)y_0 + 2m^2 k^2 - 7m^2 k - 7mk^2 + 6m^2 + 29mk + 6k^2 - 18m - 18k\Big).$$
Substituting $m = 3$ and $y_0 = \sqrt{k}\, t_k$ gives
$$C_6(3, k) = \frac{3}{k^2}\Big((3k + 6) k t_k^2 + 18 k \sqrt{k}\, t_k + 3k^2 + 6k\Big) = \frac{9\big((k + 2)(t_k^2 + 1) + 6\sqrt{k}\, t_k\big)}{k} = C_5(k).$$

**(3) Universal $(m, k)$ $O(\sqrt{\varepsilon})$ Stability Bound.** Because $0 \preceq S_{\vec{a}} \preceq \Lambda I$ for all $\vec{a}$ and $P_6^{(m,k)}(x; \Lambda) = x(\Lambda - x) g_{m,k}(x)^2 \ge 0$ on $[0, \Lambda]$, we have $\mathbb{E}[P_6^{(m,k)}(S; \Lambda)] \ge 0$. Using the algebraic identity
$$P_6^{(m,k)}(x; \Lambda) = P_6^{(m,k)}(x; \Lambda_0) + (\Lambda - \Lambda_0) R_5^{(m,k)}(x)$$
and taking $\mathbb{E}[\cdot]$ via parts (1) and (2) gives
$$0 \le -\frac{3}{k^3 d}\,\mathcal{D}_3 + (\Lambda - \Lambda_0)\cdot\frac{3}{m k^3} C_6(m, k).$$
Whenever $\frac{\Lambda}{m} \le \eta_{\mathrm{Hankel}}^{(6)}(m, k) + \varepsilon$, we have $\Lambda - \Lambda_0 \le m\varepsilon$, and multiplying by $\frac{k^3}{3}$ yields $\frac{\mathcal{D}_3}{d} \le C_6(m, k)\,\varepsilon$. $\square$

---

## 2. Proof of Theorem 2

By the dimension-free Clifford quantitative gap theorem for $k = 3$ ([13 Heisenberg Weyl Triples](../13-HeisenbergWeylTriples/Proof.md), Theorem 1), with $c_D = \frac{7}{2} + \frac{5\sqrt{3}}{6}$ and $C_{\mathrm{Cliff}} = 13 + \frac{76}{\sqrt{3}} c_D \approx 229.908505$, *every* pairwise unbiased triple $(A^{(i)}, A^{(j)}, A^{(\ell)})$ of $3$-outcome projective measurements on $\mathbb{C}^{3r}$ satisfies
$$\frac{\mathcal{D}_3(A^{(i)}, A^{(j)}, A^{(\ell)})}{d} \;\ge\; \frac{4}{81\, C_{\mathrm{Cliff}}^2}.$$
Summing this lower bound over all $\binom{m}{3}$ unordered triples $1 \le i < j < \ell \le m$ yields
$$\frac{\mathcal{D}_3}{d} = \sum_{1 \le i < j < \ell \le m} \frac{\mathcal{D}_3(A^{(i)}, A^{(j)}, A^{(\ell)})}{d} \;\ge\; \binom{m}{3}\frac{4}{81\, C_{\mathrm{Cliff}}^2}.$$
Setting $\varepsilon := \frac{1}{m}\max_{\vec{a}}\|S_{\vec{a}}\| - \eta_{\mathrm{Hankel}}^{(6)}(m, 3) \ge 0$ and combining with Theorem 1(3) ($\frac{\mathcal{D}_3}{d} \le C_6(m, 3)\,\varepsilon$) gives
$$\varepsilon \;\ge\; \frac{\mathcal{D}_3}{d\, C_6(m, 3)} \;\ge\; \binom{m}{3}\frac{4}{81\, C_{\mathrm{Cliff}}^2\, C_6(m, 3)} = \Delta_{m, 3} > 0.$$
For $(m, k) = (4, 3)$, we have $\binom{4}{3} = 4$ and $C_6(4, 3) \approx 353.743330$, giving
$$\Delta_{4, 3} = \frac{16}{81 \cdot (229.908505)^2 \cdot 353.743330} \approx 1.056420 \times 10^{-8}.$$
By contrast, for $(3, 4)$, the $3$-qubit ($d = 8$) stabilizer triple (and its tensor amplifications with $I_r$ in every dimension $d = 8r$, $r \ge 1$) attains $\frac{1}{3}\max_{a,b,c}\|A_a + B_b + C_c\| = \frac{1 + \cos(\pi/9)}{3} = \eta_{\mathrm{Hankel}}^{(6)}(3, 4)$ exactly ([05 Quantum Incompatibility Stability](../05-QuantumIncompatibilityStability/Proof.md)). $\square$

---

## 3. Proof of Theorem 3

Let $B_0 = I_3$, $B_1 = F_3$, $B_2 = \operatorname{diag}(1, 1, \omega) F_3$, and $B_3 = \operatorname{diag}(1, 1, \omega^2) F_3$ ($\omega = e^{2\pi i/3}$). Direct inner-product verification confirms that these four unitary matrices form a complete set of $4$ mutually unbiased bases in $\mathbb{C}^3$: for every pair of distinct bases, every pair of basis vectors satisfies $|\langle u | v \rangle|^2 = \frac{1}{3}$.

For every quadruple $(a, b, c, d) \in \{0, 1, 2\}^4$, the four rank-$1$ projections $A_a, B_b, C_c, D_d$ satisfy
$$\operatorname{Tr}(S_{abcd}) = 4, \qquad \operatorname{Tr}(S_{abcd}^2) = 4 + 12 \cdot \frac{1}{3} = 8.$$
Hence the first two elementary symmetric polynomials of the three eigenvalues of $S_{abcd}$ are identically
$$e_1 = 4, \qquad e_2 = \frac{e_1^2 - \operatorname{Tr}(S_{abcd}^2)}{2} = \frac{16 - 8}{2} = 4,$$
so every characteristic polynomial has the exact form
$$\det(x I_3 - S_{abcd}) = x^3 - 4x^2 + 4x - \det(S_{abcd}).$$
Direct evaluation over all $3^4 = 81$ quadruples shows that $\det(S_{abcd}) \in \{0, 1\}$, taking $\det(S_{abcd}) = 0$ on exactly $9$ quadruples and $\det(S_{abcd}) = 1$ on the remaining $72$ quadruples:
- When $\det(S_{abcd}) = 0$: $x^3 - 4x^2 + 4x = x(x - 2)^2$, giving spectrum $\{0, 2, 2\}$.
- When $\det(S_{abcd}) = 1$: $x^3 - 4x^2 + 4x - 1 = (x - 1)(x^2 - 3x + 1)$, giving exact roots $1$ and $\frac{3 \pm \sqrt{5}}{2}$, i.e., $\{\varphi^{-2}, 1, \varphi^2\}$ where $\varphi = \frac{1 + \sqrt{5}}{2}$.

Consequently, $\max_{a,b,c,d}\|S_{abcd}\| = \varphi^2 = \frac{3 + \sqrt{5}}{2}$, and the standard dual upper bound on compatibility visibility yields
$$\eta(A, B, C, D) \;\le\; \frac{1}{4}\max_{a,b,c,d}\|S_{abcd}\| = \frac{\varphi^2}{4} = \frac{3 + \sqrt{5}}{8} \approx 0.65450850. \quad \square$$
