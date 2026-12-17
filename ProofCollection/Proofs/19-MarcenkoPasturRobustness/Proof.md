# Quantitative Robustness of Marcenko-Pastur Convergence Under delta-Approximate Unbiasedness and Exact Universal Visibility Bounds for Complete Prime-Dimensional MUBs

## Proofs

---

## 1. Proof of Theorem 1

**(1) Exact Non-Crossing and $\delta$-Robust Crossing Bounds.** For any non-crossing partition $\pi(w) \in \mathrm{NC}(L)$, the inductive evaluation $E(w) = k^{-b}$ ([18 Unbiased Measurement Limit](../18-UnbiasedMeasurementLimit/Proof.md), Lemma 1.1(1)) uses only idempotence $(A^{(r)}_a)^2 = A^{(r)}_a$ and completeness $\sum_{a=0}^{k-1} A^{(r)}_a = I_d$, never pairwise unbiasedness; hence $E(w) = k^{-b}$ holds identically for all $\delta \ge 0$.

For any crossing word $w$ ($\pi(w) \notin \mathrm{NC}(L)$), apply cyclic collapse of adjacent identical letters and singleton removal ([18 Unbiased Measurement Limit](../18-UnbiasedMeasurementLimit/Proof.md), Lemma 1.1(2)) until neither applies, obtaining a cyclically reduced crossing word $w' = (s_1, \dots, s_{L'})$ with $b' \ge 2$ distinct letters, $s_i \ne s_{i+1}$ cyclically, and $2b' \le L' \le L$. By Definition 1.1 and the triangle inequality, for all $r \ne s$ and all $a, b$,
$$\big\|A^{(r)}_a A^{(s)}_b\big\|_{\mathrm{op}}^2 = \big\|A^{(r)}_a A^{(s)}_b A^{(r)}_a\big\|_{\mathrm{op}} \le \frac{1}{k}\big\|A^{(r)}_a\big\|_{\mathrm{op}} + \frac{\delta}{k} \le \frac{1 + \delta}{k} \implies \big\|A^{(r)}_a A^{(s)}_b\big\|_{\mathrm{op}} \le \sqrt{\frac{1 + \delta}{k}}.$$
Using the trace factorization $\operatorname{Tr}(A^{(s_1)}_{a_{s_1}} \cdots A^{(s_{L'})}_{a_{s_{L'}}}) = \operatorname{Tr}(A^{(s_1)}_{a_{s_1}} \prod_{i=1}^{L'}(A^{(s_i)}_{a_{s_i}} A^{(s_{i+1})}_{a_{s_{i+1}}}))$, submultiplicativity of the operator norm, and $|\operatorname{Tr}(P M)| \le \operatorname{Tr}(P)\|M\|_{\mathrm{op}}$ for the orthogonal projection $P = A^{(s_1)}_{a_{s_1}}$, we obtain for every fixed outcome tuple $\vec{a}$:
$$\Big|\operatorname{Tr}\!\big(A^{(s_1)}_{a_{s_1}} \cdots A^{(s_{L'})}_{a_{s_{L'}}}\big)\Big| \;\le\; \operatorname{Tr}\!\big(A^{(s_1)}_{a_{s_1}}\big)\cdot \left(\frac{1 + \delta}{k}\right)^{L'/2}.$$
Averaging first over $a_{s_1} \in \{0, \dots, k-1\}$ uses the exact completeness identity $\frac{1}{k}\sum_{a_{s_1}=0}^{k-1}\operatorname{Tr}(A^{(s_1)}_{a_{s_1}}) = \frac{d}{k}$ (requiring neither equal projector ranks nor $\delta < 1$). Averaging over the remaining $b' - 1$ outcome indices, dividing by $d$, and using $2b' \le L' \le L$ yields
$$|E(w')| \;\le\; \frac{1}{k}\cdot\left(\frac{1 + \delta}{k}\right)^{L'/2} \le \frac{(1 + \delta)^{L/2}}{k^{b' + 1}}.$$
Multiplying back the factor $k^{-(b - b')}$ from the $b - b'$ removed singletons proves $|E(w)| \le \frac{(1 + \delta)^{L/2}}{k^{b + 1}}$.

**(2)–(3) Finite-$k$ Error and Asymptotic Spectral Lower Bound.** Grouping all $m^L$ words by their set partition $\pi \in \mathcal{P}(L)$, applying part (1), and bounding $(m)_{|\pi|} \le m^{|\pi|}$ on crossing partitions gives
$$\Big|\mu_L(m, k) - \sum_{b=1}^L N(L, b)\frac{(m)_b}{k^b}\Big| \;\le\; \frac{(1 + \delta)^{L/2}}{k}\sum_{\pi \notin \mathrm{NC}(L)}\left(\frac{m}{k}\right)^{|\pi|}.$$
Whenever $m/k \to \gamma > 0$ and $\delta_k = o(k^{2/L})$ for every fixed $L \ge 1$ (in particular, any bounded $\delta_k = O(1)$), the right-hand side vanishes as $k \to \infty$, so $\mu_L(m, k) \to M_L^{\mathrm{MP}}(\gamma)$ for every $L \ge 1$. Applying the $r \times r$ Chebyshev–Hankel pencil argument ([18 Unbiased Measurement Limit](../18-UnbiasedMeasurementLimit/Proof.md), Theorem 2) for each $r \ge 1$ and letting $r \to \infty$ proves $\liminf_{k \to \infty}\max_{\vec{a}}\|\sum_{r=1}^m A^{(r)}_{a_r}\| \ge (1 + \sqrt{\gamma})^2$. $\square$

---

## 2. Proof of Theorem 2

Let $\lambda_1 \ge \lambda_2 \ge \dots \ge \lambda_p \ge 0$ be the eigenvalues of $S_{\vec{\ell}} = \sum_{r=0}^p \Pi_{\ell_r} \succeq 0$. Then $T := \sum_{j=1}^p \lambda_j = \operatorname{Tr}(S_{\vec{\ell}}) = p + 1$, and by the universal concurrence second moment ([17 Wigner Concurrence](../17-WignerConcurrence/Proof.md), Theorem 1(3)), $Q := \sum_{j=1}^p \lambda_j^2 = \operatorname{Tr}(S_{\vec{\ell}}^2) = 2(p + 1)$. Applying Cauchy–Schwarz to $\lambda_2, \dots, \lambda_p$ gives
$$\frac{(T - \lambda_1)^2}{p - 1} \le \sum_{j=2}^p \lambda_j^2 = Q - \lambda_1^2 \implies p\lambda_1^2 - 2T\lambda_1 + \big(T^2 - (p - 1)Q\big) \le 0,$$
whence
$$\lambda_1 \;\le\; \frac{T + \sqrt{(p - 1)(p Q - T^2)}}{p}.$$
Since $p Q - T^2 = 2p(p + 1) - (p + 1)^2 = (p + 1)(p - 1)$, we have $\sqrt{(p - 1)(p Q - T^2)} = (p - 1)\sqrt{p + 1}$, proving
$$\|S_{\vec{\ell}}\| \;\le\; \frac{p + 1 + (p - 1)\sqrt{p + 1}}{p}.$$
Dividing by $m = p + 1$ yields the generalized-noise upper bound $\eta_{\mathrm{gen}}(\mathrm{MUB}_{p+1}) \le \frac{1}{p} + \frac{p - 1}{p\sqrt{p + 1}}$. Substituting $\Lambda \le \frac{p + 1 + (p - 1)\sqrt{p + 1}}{p}$ into the white-noise dual upper bound $\eta_{\mathrm{wn}} \le \frac{p\Lambda - (p + 1)}{(p + 1)(p - 1)}$ simplifies identically to
$$\eta_{\mathrm{wn}}(\mathrm{MUB}_{p+1}) \;\le\; \frac{(p - 1)\sqrt{p + 1}}{(p + 1)(p - 1)} = \frac{1}{\sqrt{p + 1}}. \quad \square$$

### Corrected Numerical Table for $p = 3, 5, 7, 11$

| Prime $p$ | Degree-6 Hankel LB $\Lambda_{\mathrm{deg6}}$ | Exact / Sampled $\max_{\vec{\ell}}\|S_{\vec{\ell}}\|$ | Cauchy–Schwarz UB | $\eta_{\mathrm{gen}}$ Window $[\eta_{\mathrm{deg2}},\, \text{UB}]$ |
| :---: | :---: | :---: | :---: | :---: |
| $3$ | $2.586257$ | $2.618034$ (exact, $\varphi^2$) | $2.666667$ | $[0.614357,\; 0.654509]$ |
| $5$ | $2.842193$ | $3.054190$ (exact) | $3.159592$ | $[0.420783,\; 0.509032]$ |
| $7$ | $2.981657$ | $\ge 3.417848$ (sampled) | $3.567223$ | $[0.319026,\; 0.445903]$ |
| $11$ | $3.125446$ | $\ge 3.789879$ (sampled) | $4.240092$ | $[0.214718,\; 0.353341]$ |

---

## 3. Proof of Theorem 3

**(1) Concurrent Wigner Phase-Space Parent POVM.** Since each Gross parity operator $A_{\mathbf{x}_0}$ has eigenvalues $\pm 1$, we have $\tilde{G}_{\vec{\ell}(\mathbf{x}_0)} = \frac{1}{p(p+1)}(I_p + A_{\mathbf{x}_0}) \succeq 0$. Using $\sum_{\mathbf{x}_0 \in \mathbb{F}_p^2} A_{\mathbf{x}_0} = p I_p$, the operators sum to
$$\sum_{\mathbf{x}_0 \in \mathbb{F}_p^2} \tilde{G}_{\vec{\ell}(\mathbf{x}_0)} = \frac{p^2 + p}{p(p + 1)} I_p = I_p.$$
For any fixed affine line $\ell \subset \mathbb{F}_p^2$, the concurrent tuples containing $\ell$ are precisely $\{\vec{\ell}(\mathbf{x}_0) : \mathbf{x}_0 \in \ell\}$, so the marginal along $\ell$ is
$$\sum_{\mathbf{x}_0 \in \ell} \frac{1}{p(p + 1)}(I_p + A_{\mathbf{x}_0}) = \frac{1}{p + 1} I_p + \frac{1}{p + 1}\Pi_\ell = \frac{1}{p + 1}\Pi_\ell + \left(1 - \frac{1}{p + 1}\right)\frac{I_p}{p},$$
directly proving $\eta_{\mathrm{wn}}(\mathrm{MUB}_{p+1}) \ge \frac{1}{p + 1}$. Rewriting this marginal as $\frac{2}{p + 1}\Pi_\ell + \left(1 - \frac{2}{p + 1}\right)\frac{I_p - \Pi_\ell}{p - 1}$ (where $N_\ell := \frac{I_p - \Pi_\ell}{p - 1} \succeq 0$ satisfies $\sum_{\ell} N_\ell = I_p$ on each parallel class) proves $\eta_{\mathrm{gen}}(\mathrm{MUB}_{p+1}) \ge \frac{2}{p + 1}$.

**(2) Optimal Degree-2 Collective Golden-Ratio Lower Bounds.** For any $(p + 1)$-tuple $(A^{(1)}, \dots, A^{(p+1)})$ of $p$-outcome PVMs on $\mathcal{H}$, consider $G_{\vec{a}}(\alpha) := \frac{1}{T(\alpha)}(\alpha I + S_{\vec{a}})^2 \succeq 0$. Expanding $(\alpha I + A^{(1)}_{a_1} + S')^2$ (where $S' = \sum_{r=2}^{p+1} A^{(r)}_{a_r}$) and averaging over $(a_2, \dots, a_{p+1})$ using $\mathbb{E}[S'] = \frac{p}{p} I = I$ and $\mathbb{E}[(S')^2] = \big(1 + \frac{p - 1}{p}\big) I$ gives the exact marginal
$$\tilde{M}^{(1)}_{a_1}(\alpha) = \frac{c_A(\alpha)}{c_A(\alpha) + p\, c_I(\alpha)} A^{(1)}_{a_1} + \frac{c_I(\alpha)}{c_A(\alpha) + p\, c_I(\alpha)} I,$$
where $c_A(\alpha) = 3 + 2\alpha$ and $c_I(\alpha) = \alpha^2 + 2\alpha + 2 - \frac{1}{p}$. This has white-noise form with $\eta_{\mathrm{wn}}(\alpha) = \frac{c_A(\alpha)}{c_A(\alpha) + p\, c_I(\alpha)}$ whenever $c_A(\alpha) \ge 0$ and $c_I(\alpha) \ge 0$, and corresponding generalized-noise visibility $\eta_{\mathrm{gen}}(\alpha) = \eta_{\mathrm{wn}}(\alpha) + \frac{1 - \eta_{\mathrm{wn}}(\alpha)}{p} = \frac{(p - 1)\eta_{\mathrm{wn}}(\alpha) + 1}{p}$ (using $N_a = \frac{I - A_a}{p - 1}$).

Maximizing $\eta_{\mathrm{wn}}(\alpha)$ occurs at $\alpha^* = -\frac{3}{2} + \frac{\sqrt{5p - 4}}{2\sqrt{p}}$, where
$$c_A(\alpha^*) = \frac{\sqrt{5p - 4}}{\sqrt{p}} > 0, \qquad c_I(\alpha^*) = \frac{5}{2} - \frac{2}{p} - \frac{\sqrt{5p - 4}}{2\sqrt{p}} > 0 \qquad (\forall p \ge 2).$$
Substituting $\alpha^*$ yields the exact closed-form lower bounds
$$\eta_{\mathrm{wn}}(p + 1, p) \;\ge\; \frac{p - 2 + \sqrt{5p^2 - 4p}}{2(p^2 - 1)} = \frac{\varphi}{p} + O(p^{-2}), \qquad \eta_{\mathrm{gen}}(p + 1, p) \;\ge\; \frac{3p + \sqrt{5p^2 - 4p}}{2p(p + 1)} = \frac{\varphi^2}{p} + O(p^{-2}),$$
completing the proof. $\square$
