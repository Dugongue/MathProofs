# Universal Degree-6 Bargmann-Holonomy Bounds, $O(\sqrt{\varepsilon})$ Stability, and Arithmetic Dimension Obstructions for Three $k$-Outcome Quantum Measurements

## Proofs

## 1. Proof of Theorem 1

(1) Taking traces in $A_a B_b A_a = \frac{1}{k} A_a$ and $B_b A_a B_b = \frac{1}{k} B_b$ gives $\frac{1}{k}\operatorname{Tr}(A_a) = \operatorname{Tr}(A_a B_b) = \frac{1}{k}\operatorname{Tr}(B_b)$, and symmetrically all projectors have equal rank $r$ with $\sum_{a=0}^{k-1} \operatorname{Tr}(A_a) = kr = d$.

(2) Define $U_{BA} := \sqrt{k}\,B_b A_a : \operatorname{ran}(A_a) \to \operatorname{ran}(B_b)$, $U_{CB} := \sqrt{k}\,C_c B_b : \operatorname{ran}(B_b) \to \operatorname{ran}(C_c)$, and $U_{AC} := \sqrt{k}\,A_a C_c : \operatorname{ran}(C_c) \to \operatorname{ran}(A_a)$. By pairwise unbiasedness, $U_{BA}^* U_{BA} = k A_a B_b A_a = A_a$ and $U_{BA} U_{BA}^* = k B_b A_a B_b = B_b$, so all three maps are unitary isometries; hence $W_{abc} = U_{AC} U_{CB} U_{BA} = k^{3/2} A_a C_c B_b A_a$ is unitary on $\operatorname{ran}(A_a)$.

(3) Let $\{|u_\ell\rangle\}_{\ell=1}^r$ be an orthonormal eigenbasis of $W_{abc}$ in $\operatorname{ran}(A_a)$ with $W_{abc}|u_\ell\rangle = e^{i\phi_{abc,\ell}}|u_\ell\rangle$, and set $|v_\ell\rangle := U_{BA}|u_\ell\rangle \in \operatorname{ran}(B_b)$, $|w_\ell\rangle := U_{CB}|v_\ell\rangle \in \operatorname{ran}(C_c)$. Then $\{|v_\ell\rangle\}$ and $\{|w_\ell\rangle\}$ are orthonormal bases of $\operatorname{ran}(B_b)$ and $\operatorname{ran}(C_c)$, with inner products $\langle u_\ell | v_m \rangle = k^{-1/2}\delta_{\ell m}$, $\langle v_\ell | w_m \rangle = k^{-1/2}\delta_{\ell m}$, and $\langle u_\ell | w_m \rangle = k^{-1/2}\langle u_\ell | W_{abc} | u_m \rangle = k^{-1/2} e^{i\phi_{abc,m}}\delta_{\ell m}$. Thus the subspaces $\mathcal{V}_\ell := \operatorname{span}\{|u_\ell\rangle, |v_\ell\rangle, |w_\ell\rangle\}$ are pairwise orthogonal, and the nonzero eigenvalues of $S_{abc}$ on $\mathcal{V}_\ell$ coincide with the nonzero eigenvalues of the Gram matrix $G_k(\phi_{abc,\ell})^T$ (same spectrum as $G_k(\phi_{abc,\ell})$).

(4) Expanding $\det(x I_3 - G_k(\phi))$ yields $(x - 1)^3 - \frac{3}{k}(x - 1) - \frac{2}{k^{3/2}}\cos\phi$. Setting $x - 1 = \frac{2}{\sqrt{k}}\cos\theta$ reduces the characteristic equation to $\cos(3\theta) = \cos\phi$, giving $\lambda_j(k, \phi) = 1 + \frac{2}{\sqrt{k}}\cos(\frac{\phi + 2\pi j}{3})$ ($j = 0, 1, 2$). At $k = 2$, $G_2(\phi) \ge 0$ forces $\det G_2(\phi) = -\frac{1}{2} + \frac{\cos\phi}{\sqrt{2}} \ge 0$, while $\dim\mathcal{H} = 2r$ and $\dim\mathcal{V}_\ell \ge 2$ force $\dim\mathcal{V}_\ell = 2$, hence $\det G_2(\phi) = 0$ and $\cos\phi = 2^{-1/2}$. $\square$

---

## 2. Proof of Theorem 2

First, summing $\operatorname{Tr}(W_{abc})$ over all $k^3$ triples yields $\sum_{a,b,c}\operatorname{Tr}(W_{abc}) = k^{3/2}\operatorname{Tr}(I) = k^{3/2} d$; dividing by $k^3 r = k^2 d$ gives the exact mean
$$\overline{\cos\phi} := \frac{1}{k^2 d}\sum_{a,b,c=0}^{k-1}\sum_{\ell=1}^r \cos\phi_{abc,\ell} = \frac{1}{\sqrt{k}}. \tag{2.1}$$

Set $s := \sqrt{k}$ and $t := t_k$, so $t^3 = 3t + \frac{2}{s}$ and $\lambda_0(k) = 1 + \frac{t}{s}$.

(1) On a single block $G_k(\phi)$ with $u := \cos\phi$, the elementary symmetric polynomials of the three eigenvalues are $e_1 = 3$, $e_2 = 3 - \frac{3}{s^2}$, $e_3 = 1 - \frac{3}{s^2} + \frac{2u}{s^3}$, determining Newton's power sums $p_m(u) := \operatorname{Tr}(G_k(\phi)^m)$ for $1 \le m \le 6$ (with $p_6(u)$ quadratic in $u$, leading term $\frac{12}{s^6}u^2$). Dividing $p_3^{(k)}(x)$ by $x - (1 + \frac{t}{s})$ modulo $t^3 - 3t - \frac{2}{s}$ gives
$$q_k(x) := (x - \lambda_1(k))(x - \lambda_2(k)) = x^2 + \left(\frac{t}{s} - 2\right)x + \left(\frac{t^2}{s^2} - \frac{2t}{s} + 1 - \frac{3}{s^2}\right).$$
Substituting $x^m \mapsto p_m(u)$ into $-P_6^{(k)}(x; \lambda_0(k)) = x p_3^{(k)}(x) q_k(x)$, writing $u = \delta + \frac{1}{s}$, and reducing modulo $t^3 - 3t - \frac{2}{s}$ yields the exact identity
$$\operatorname{Tr}\!\Big(-P_6^{(k)}\big(G_k(\phi); \lambda_0(k)\big)\Big) = \frac{12}{s^6}\delta^2 + \frac{6\big(s^2(t^2 - 1) + 2st + 2\big)}{s^7}\delta, \tag{2.2}$$
with identically vanishing constant term! Summing over all $k^3 r$ blocks kills the $\delta^1$ term by (2.1), leaving $\frac{12}{k^3}\sum_{a,b,c,\ell}(\cos\phi_{abc,\ell} - \frac{1}{\sqrt{k}})^2$. Meanwhile, $A_a B_b C_c A_a + A_a C_c B_b A_a = k^{-3/2}(W_{abc}^* + W_{abc})$ has eigenvalues $\frac{2}{k^{3/2}}\cos\phi_{abc,\ell}$ on $\operatorname{ran}(A_a)$, so
$$\Big\|A_a B_b C_c A_a + A_a C_c B_b A_a - \frac{2}{k^2}A_a\Big\|_{\mathrm{HS}}^2 = \frac{4}{k^3}\sum_{\ell=1}^r \left(\cos\phi_{abc,\ell} - \frac{1}{\sqrt{k}}\right)^2.$$
Taking the ratio $\frac{12/k^3}{4/k^3} = 3$ proves (1).

(2) Since $R_5^{(k)}(x) = x q_k(x)^2$ has degree $5$, $\operatorname{Tr}(R_5^{(k)}(G_k(\phi)))$ is affine in $u$. Evaluating at the average $\overline{u} = \frac{1}{s}$ modulo $t^3 - 3t - \frac{2}{s}$ gives per-block average $\frac{9((s^2 + 2)(t^2 + 1) + 6st)}{s^6}$; multiplying by $k^2 d = s^4 d$ yields $C_5(k) d$.

(3) Since $0 \le S_{abc} \le \lambda I$, $P_6^{(k)}(S_{abc}; \lambda) = P_6^{(k)}(S_{abc}; \lambda_0(k)) + (\lambda - \lambda_0(k)) R_5^{(k)}(S_{abc}) \ge 0$. Taking traces, summing over $(a, b, c)$, and applying (1)–(2) gives
$$3\sum_{a,b,c}\Big\|A_a B_b C_c A_a + A_a C_c B_b A_a - \frac{2}{k^2}A_a\Big\|_{\mathrm{HS}}^2 \le (\lambda - \lambda_0(k)) C_5(k) d,$$
proving $\lambda \ge \lambda_0(k)$ (with equality iff $3$-fold unbiased) and the stability bound for $\lambda - \lambda_0(k) \le 3\varepsilon$. Moreover, $t_k = 2\cos(\frac{1}{3}\arccos(k^{-1/2}))$ is strictly positive and strictly decreasing in $k \ge 2$, so $C_5(k) = 9\big((1 + \frac{2}{k})(t_k^2 + 1) + \frac{6 t_k}{\sqrt{k}}\big)$ is a sum of products of strictly positive, strictly decreasing functions of $k$, hence strictly decreasing with $\lim_{k\to\infty} C_5(k) = 9(3 + 1) = 36$.

(4) As $k \to \infty$, $\frac{1}{3}\phi^*(k) = \frac{\pi}{6} - \frac{1}{3\sqrt{k}} + O(k^{-3/2})$, so $t_k = \sqrt{3} + \frac{1}{3\sqrt{k}} + O(k^{-1})$, yielding $\lambda_0(k) = 1 + \frac{\sqrt{3}}{\sqrt{k}} + \frac{1}{3k} + O(k^{-3/2})$. $\square$

---

## 3. Proof of Theorem 3

(1) Fix $a, b$ and sum $\operatorname{Tr}(W_{abc})$ over $c$: $\sum_{c=0}^{k-1}\operatorname{Tr}(W_{abc}) = k^{3/2}\operatorname{Tr}(A_a B_b A_a) = r\sqrt{k} \in \mathbb{R}$. Under $3$-fold unbiasedness, every eigenvalue of $W_{abc}$ has $\cos\phi_{abc,\ell} = k^{-1/2}$ and $\sin\phi_{abc,\ell} = \pm\sqrt{(k-1)/k} \ne 0$. Vanishing of the imaginary part forces equal counts $p = q$ of $+$ and $-$ signs among the $rk$ eigenvalues, so $2 \mid rk$. When $k$ is odd, $2 \mid r$, hence $2k \mid d$.

(2)–(3) For $n_0 + n_+ + n_- = k$ ($n_i \in \mathbb{Z}_{\ge 0}$), set $Z := n_0 + n_+ e^{2i\phi^*(k)} + n_- e^{-2i\phi^*(k)}$. Using $\cos(2\phi^*(k)) = -\frac{k-2}{k}$ and $\sin(2\phi^*(k)) = \frac{2\sqrt{k-1}}{k} > 0$:
- If $n_+ \ne n_-$, then $|Z| \ge |\operatorname{Im}(Z)| \ge \frac{2\sqrt{k-1}}{k} > \frac{1}{k}$ for all $k \ge 3$.
- If $n_+ = n_-$, then $n_0 = k - 2n_+$ and
  $$Z = (k - 2n_+) - 2n_+\frac{k - 2}{k} = \frac{k^2 - 4n_+(k - 1)}{k}. \tag{3.1}$$
  Since $k^2 = (k - 1)(k + 1) + 1 \equiv 1 \pmod{k - 1}$, for every $k \ge 3$ ($k - 1 \ge 2$) the integer numerator $k^2 - 4n_+(k - 1) \equiv 1 \pmod{k - 1}$ is nonzero, hence $|Z| \ge \frac{1}{k}$.

Thus $\mu(k) \ge \frac{1}{k} > 0$ for all $k \ge 3$. For any rank-$1$ MUB triple $(A, B, C)$ in $\mathbb{C}^k$ ($A_a = |e_a\rangle\langle e_a|$, $B_b = |f_b\rangle\langle f_b|$, $C_c = |g_c\rangle\langle g_c|$) with $e^{i\phi_{abc}} = k^{3/2}\langle e_a|f_b\rangle\langle f_b|g_c\rangle\langle g_c|e_a\rangle$, fixing $c$ and $a \ne a'$ gives $w_b := e^{i(\phi_{abc} - \phi_{a'bc})}$ satisfying
$$\sum_{b=0}^{k-1} w_b = k\frac{\langle g_c|e_a\rangle}{\langle g_c|e_{a'}\rangle}\sum_{b=0}^{k-1}\langle e_a|f_b\rangle\langle f_b|e_{a'}\rangle = k\frac{\langle g_c|e_a\rangle}{\langle g_c|e_{a'}\rangle}\langle e_a|e_{a'}\rangle = 0. \tag{3.2}$$
If the triple were $3$-fold unbiased, every $w_b \in \{1, e^{2i\phi^*(k)}, e^{-2i\phi^*(k)}\}$, contradicting $|Z| \ge \mu(k) > 0$. Conversely, at $k = 2$, the Pauli triple $(X, Y, Z)$ on $\mathbb{C}^2$ attains $\lambda_0(2) = \frac{3+\sqrt{3}}{2}$.

(4) For $\theta \in [0, \pi]$ and $\phi^* = \phi^*(k) \in (0, \pi/2)$, $\frac{\theta + \phi^*}{2} \in [\frac{\phi^*}{2}, \frac{\pi + \phi^*}{2}]$, on which $\sin\frac{\theta+\phi^*}{2} \ge \sin\frac{\phi^*}{2} = \sqrt{\frac{\sqrt{k}-1}{2\sqrt{k}}}$. Hence
$$|e^{i\theta} - e^{i\phi^*}| = 2\sin\frac{|\theta - \phi^*|}{2} = \frac{|\cos\theta - k^{-1/2}|}{\sin((\theta + \phi^*)/2)} \le \sqrt{\frac{2\sqrt{k}}{\sqrt{k}-1}}\left|\cos\theta - \frac{1}{\sqrt{k}}\right|.$$
Choosing $s_{abc} \in \{\pm 1\}$ matching the sign of $\phi_{abc}$, setting $e_{abc} := |e^{i\phi_{abc}} - e^{is_{abc}\phi^*}|$ and $\xi_b := e^{i(s_{abc} - s_{a'bc})\phi^*}$, we have $\mu(k) \le |\sum_{b=0}^{k-1}\xi_b| = |\sum_{b=0}^{k-1}(\xi_b - w_b)| \le \sum_{b=0}^{k-1}(e_{abc} + e_{a'bc})$. Summing over all $\binom{k}{2}$ pairs $\{a, a'\}$ gives $\sum_{a,b} e_{abc} \ge \frac{k}{2}\mu(k)$ for each $c$, hence $\sum_{a,b,c}|\cos\phi_{abc} - k^{-1/2}| \ge \frac{k^2\mu(k)}{2}\sqrt{\frac{\sqrt{k}-1}{2\sqrt{k}}}$. Cauchy–Schwarz over $k^3$ triples yields $\sum_{a,b,c}(\cos\phi_{abc} - k^{-1/2})^2 \ge \frac{\sqrt{k}(\sqrt{k}-1)}{8}\mu(k)^2$, and substituting into Theorem 2 at $d = k$ gives $\lambda - \lambda_0(k) \ge \frac{3(\sqrt{k}-1)\mu(k)^2}{2 k^{7/2} C_5(k)} \ge \frac{3(\sqrt{k}-1)}{2 k^{11/2} C_5(k)}$. $\square$
