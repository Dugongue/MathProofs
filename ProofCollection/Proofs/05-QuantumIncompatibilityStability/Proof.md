# Quantitative Stability (Robust Self-Testing), Dimension-Gap Obstructions, and Multi-Measurement Generalization of Universal Quantum Incompatibility

## Proofs

## 1. Proofs of Lemma 1.1 and Proposition 1.3

### Proof of Lemma 1.1
Primal strict feasibility for (1.1) holds at $\eta = 0$, $G_{a_1,\dots,a_m} = k^{-m} I > 0$, and the primal feasible set is bounded ($\eta \le 1$, $0 \le G \le I$). By Slater's theorem, strong duality holds and the dual minimum (1.2) is attained. For projective measurements, choosing $X^{(r)}_a := \frac{1}{md} M^{(r)}_a \ge 0$ and $W := \frac{\lambda}{md} I$ with $\lambda := \max_{a_1,\dots,a_m}\|\sum_r M^{(r)}_{a_r}\|$ satisfies $W \ge \sum_r X^{(r)}_{a_r}$ and $\sum_{r,a}\operatorname{Tr}(X^{(r)}_a M^{(r)}_a) = \frac{1}{md}\sum_{r,a}\operatorname{Tr}(M^{(r)}_a) = 1$, whence $\eta \le \operatorname{Tr}(W) = \frac{\lambda}{m}$. $\square$

### Proof of Proposition 1.3
The non-identity elements of the three commuting groups are $\mathcal{G}_A \setminus \{I_8\} = \{ZII, IZI, ZZI\}$, $\mathcal{G}_B \setminus \{I_8\} = \{XII, IXI, XXI\}$, and $\mathcal{G}_C \setminus \{I_8\} = \{IYX, YXY, YZZ\}$. Every non-identity element of one group anticommutes with two of the three non-identity elements of each other group, so for any projector $P$ from $\mathcal{G}_1$ and $h \in \mathcal{G}_2 \setminus \{I_8\}$ we have $P h P = 0$, proving (R2).

For (R3), $A_a B_b C_c A_a + A_a C_c B_b A_a = \frac{1}{16}\sum_{h \in \mathcal{G}_B,\, k \in \mathcal{G}_C} \chi_B(h)\chi_C(k) A_a (hk + kh) A_a$. A term with $(h, k) \ne (I_8, I_8)$ can survive only if $h$ and $k$ commute and $hk$ commutes with all of $\mathcal{G}_A$. The only three commuting non-identity pairs $(h, k) \in \mathcal{G}_B \times \mathcal{G}_C$ have products $(XII)(IYX) = XYX$, $(IXI)(YXY) = YIY$, and $(XXI)(YZZ) = ZYY$, each of which has an $X$ or $Y$ on qubit $1$ or $2$ and therefore anticommutes with $ZII$ or $IZI \in \mathcal{G}_A$. Thus only $(I_8, I_8)$ survives, giving $A_a B_b C_c A_a + A_a C_c B_b A_a = \frac{1}{8} A_a$. By Lemma 2.4 below, $S_{abc}$ decomposes into $r = d/4 = 2$ blocks with spectrum $\{\lambda_1, \lambda_2, \lambda_0\}$ plus a $2$-dimensional kernel, so $\max\|S_{abc}\| = \lambda_0 = 3\eta^*$ and Lemma 1.1 yields $\eta(A, B, C) \le \eta^*$. $\square$

---

## 2. Proofs of Theorems 2.1, 2.2, 2.3 and Lemma 2.4

### Proof of Theorem 2.1
(1) Take an optimal dual witness $(W, \{X_a\}, \{Y_b\}, \{Z_c\})$ with $\operatorname{Tr}(W) = \eta(A, B, C) \le \eta^* + \varepsilon$, $W \ge X_a + Y_b + Z_c$, and $\sum_a \operatorname{Tr}(X_a A_a) + \sum_b \operatorname{Tr}(Y_b B_b) + \sum_c \operatorname{Tr}(Z_c C_c) = 1$. Since $\sum_{a,b,c} G_{abc} = I$,
$$\operatorname{Tr}(W) = \sum_{a,b,c}\operatorname{Tr}\!\big(G_{abc}(W - X_a - Y_b - Z_c)\big) + \sum_a \operatorname{Tr}\!\Big(X_a \sum_{b,c} G_{abc}\Big) + \sum_b \operatorname{Tr}\!\Big(Y_b \sum_{a,c} G_{abc}\Big) + \sum_c \operatorname{Tr}\!\Big(Z_c \sum_{a,b} G_{abc}\Big).$$
Subtracting $\eta^* = \eta^*(\sum_a \operatorname{Tr}(X_a A_a) + \sum_b \operatorname{Tr}(Y_b B_b) + \sum_c \operatorname{Tr}(Z_c C_c))$ gives (1).

(2) Every term is a trace of a product of PSD operators, hence nonnegative; rewriting $\operatorname{Tr}(X_a (S^{(A)}_{\alpha,a})^* S^{(A)}_{\alpha,a}) = \|S^{(A)}_{\alpha,a} X_a^{1/2}\|_{\mathrm{HS}}^2$ and $\operatorname{Tr}(G_{abc}(W - X_a - Y_b - Z_c)) = \|G_{abc}^{1/2}(W - X_a - Y_b - Z_c)^{1/2}\|_{\mathrm{HS}}^2$ yields (2).

(3) Expanding $X_a = \sum_j \mu_{a,j}|\psi_{a,j}\rangle\langle\psi_{a,j}|$ ($\mu_{a,j} > 0$) and similarly for $Y_b, Z_c$, we have $\sum_{a,j} \mu_{a,j}\langle\psi_{a,j}|\Delta^{(A)}_a|\psi_{a,j}\rangle + (B, C) \le \varepsilon (\sum_{a,j} \mu_{a,j}\langle\psi_{a,j}|A_a|\psi_{a,j}\rangle + (B, C))$ where the parenthesized sum equals $1 > 0$. Thus at least one eigenstate $|\psi\rangle$ has $\langle\psi|A_{a_0}|\psi\rangle > 0$ (up to relabeling $A, B, C$) and $\langle\psi|\Delta^{(A)}_{a_0}|\psi\rangle \le \varepsilon\langle\psi|A_{a_0}|\psi\rangle \le \varepsilon$.

(4) By triangle inequality, submultiplicativity $\|U_\alpha Y\|_{\mathrm{HS}} \le \|U_\alpha\|\|Y\|_{\mathrm{HS}}$, and Cauchy–Schwarz, $\|D X_a^{1/2}\|_{\mathrm{HS}} \le (\sum_\alpha \|U_\alpha\|^2)^{1/2}(\sum_\alpha \|S^{(A)}_{\alpha,a} X_a^{1/2}\|_{\mathrm{HS}}^2)^{1/2} \le \sqrt{\varepsilon/\kappa}$. $\square$

### Proof of Theorem 2.2
(1) Expanding $S_{abc}^p$ and reducing cyclically using $A_a^2 = A_a$, $B_b^2 = B_b$, $C_c^2 = C_c$ and $\sum_a A_a = \sum_b B_b = \sum_c C_c = I$:
- $p = 1$: $3 \times 16d = 48d$;
- $p = 2$: $3 \times 16d + 6 \times 4d = 72d$;
- $p = 3$: $3 \times 16d + 18 \times 4d + 6 \times d = 126d$;
- $p = 4$: among $81$ words, $3$ single-letter ($48d$), $36$ two-letter ($144d$), $24$ three-letter ($24d$), $12$ type-$ABAC$ ($\sum_{a,b,c}\operatorname{Tr}(A_a B_b A_a C_c) = d$, total $12d$), and $6$ alternating ($2$ each of $ABAB, BCBC, CACA$). Using $\sum_{a,b}\|A_a B_b A_a - \frac{1}{4}A_a\|_{\mathrm{HS}}^2 = \sum_{a,b}\operatorname{Tr}(A_a B_b A_a B_b) - \frac{d}{4}$, the alternating words contribute $6d + 8\mathcal{D}_2(A, B, C)$, totaling $234d + 8\mathcal{D}_2(A, B, C)$.

(2) Since $0 \le S_{abc} \le \lambda I$, $P_4(x; \lambda, \mu) := x(\lambda - x)(x - \mu)^2 \ge 0$ on $[0, \lambda]$ gives $\sum_{a,b,c}\operatorname{Tr}(P_4(S_{abc}; \lambda, \mu)) \ge 0$, i.e.,
$$8\mathcal{D}_2(A, B, C) \le d\big[\lambda(48\mu^2 - 144\mu + 126) - (72\mu^2 - 252\mu + 234)\big].$$
Maximizing $L(\mu) := \frac{3(4\mu^2 - 14\mu + 13)}{8\mu^2 - 24\mu + 21}$ gives $\mu^* = \frac{5 - \sqrt{7}}{4}$, where $L(\mu^*) = \frac{5 + \sqrt{7}}{4}$ and $48(\mu^*)^2 - 144\mu^* + 126 = 6(7 + \sqrt{7})$. Dividing by $8d$ yields both bounds. $\square$

### Proof of Lemma 2.4
(1) Taking traces in (R2) gives $\frac{1}{4}\operatorname{Tr}(A_a) = \operatorname{Tr}(A_a B_b) = \frac{1}{4}\operatorname{Tr}(B_b)$, so all projectors have equal rank $r$ with $4r = d$.

(2) Define $U_{BA} := 2 B_b A_a : \operatorname{ran}(A_a) \to \operatorname{ran}(B_b)$, $U_{CB} := 2 C_c B_b : \operatorname{ran}(B_b) \to \operatorname{ran}(C_c)$, and $U_{AC} := 2 A_a C_c : \operatorname{ran}(C_c) \to \operatorname{ran}(A_a)$. By (R2), each is a unitary isometry between $r$-dimensional subspaces, so $W_{abc} = U_{AC} U_{CB} U_{BA} = 8 A_a C_c B_b A_a$ is unitary on $\operatorname{ran}(A_a)$. Let $\{|u_\ell\rangle\}_{\ell=1}^r$ be an orthonormal eigenbasis of $W_{abc}$ in $\operatorname{ran}(A_a)$ with $W_{abc}|u_\ell\rangle = e^{i\phi_{abc,\ell}}|u_\ell\rangle$, and set $|v_\ell\rangle := U_{BA}|u_\ell\rangle$, $|w_\ell\rangle := U_{CB}|v_\ell\rangle$. Then $\langle u_\ell | v_m \rangle = \frac{1}{2}\delta_{\ell m}$, $\langle v_\ell | w_m \rangle = \frac{1}{2}\delta_{\ell m}$, and
$$\langle u_\ell | w_m \rangle = \langle u_\ell | A_a C_c | w_m \rangle = \frac{1}{2}\langle u_\ell | U_{AC} | w_m \rangle = \frac{1}{2}\langle u_\ell | W_{abc} | u_m \rangle = \frac{1}{2} e^{i\phi_{abc,m}} \delta_{\ell m}.$$
Hence the $r$ subspaces $\mathcal{V}_\ell = \operatorname{span}\{|u_\ell\rangle, |v_\ell\rangle, |w_\ell\rangle\}$ are pairwise orthogonal, and the nonzero spectrum of $S_{abc}$ on $\mathcal{V}_\ell$ coincides with that of the $3 \times 3$ Gram matrix $G(\phi_{abc,\ell})$ (up to complex conjugation of off-diagonal phases).

(3) $\det(x I_3 - G(\phi)) = (x - 1)^3 - \frac{3}{4}(x - 1) - \frac{1}{4}\cos\phi = x^3 - 3x^2 + \frac{9}{4}x - \frac{1 + \cos\phi}{4}$, whose roots are $1 + \cos(\frac{\phi + 2\pi j}{3})$ ($j = 0, 1, 2$). Summing $\operatorname{Tr}(W_{abc} + W_{abc}^*) = 2\sum_\ell \cos\phi_{abc,\ell}$ over all $64$ triples using $\sum_{a,b,c}\operatorname{Tr}(A_a C_c B_b A_a) = \operatorname{Tr}(I) = d$ gives $\sum_{a,b,c,\ell}\cos\phi_{abc,\ell} = 8d = 32r$. $\square$

### Proof of Theorem 2.3
(1) For a single block $G(\phi)$ with $u := \cos\phi$, elementary symmetric polynomials $e_1 = 3$, $e_2 = \frac{9}{4}$, $e_3 = \frac{1+u}{4}$ give Newton power sums $p_1 = 3$, $p_2 = \frac{9}{2}$, $p_3 = \frac{3}{4}u + \frac{15}{2}$, $p_4 = 3u + \frac{105}{8}$, $p_5 = \frac{135}{16}u + \frac{189}{8}$, $p_6 = \frac{3}{16}u^2 + \frac{165}{8}u + \frac{1383}{32}$. Dividing $p_3(x) = x^3 - 3x^2 + \frac{9}{4}x - \frac{3}{8}$ by $x - \lambda_0 = x - 1 - \frac{t}{2}$ modulo $t^3 - 3t - 1 = 0$ gives $q(x) = (x - \lambda_1)(x - \lambda_2) = x^2 + (\frac{t}{2} - 2)x + (\frac{t^2}{4} - \frac{t}{2} + \frac{1}{4})$. Expanding $-P_6(x; \lambda_0) = x p_3(x) q(x)$, substituting $x^m \mapsto p_m(u)$, and reducing modulo $t^3 - 3t - 1$ yields
$$\operatorname{Tr}(-P_6(G(\phi); \lambda_0)) = \frac{3}{16}\left(u - \frac{1}{2}\right)^2 + \frac{3(t^2 + t - 1/2)}{16}\left(u - \frac{1}{2}\right).$$
Summing over all $64r$ blocks cancels the linear term identically by Lemma 2.4(3). Since $A_a B_b C_c A_a + A_a C_c B_b A_a = \frac{1}{8}(W_{abc}^* + W_{abc})$ has eigenvalues $\frac{1}{4}\cos\phi_{abc,\ell}$ on $\operatorname{ran}(A_a)$, we have $\|A_a B_b C_c A_a + A_a C_c B_b A_a - \frac{1}{8}A_a\|_{\mathrm{HS}}^2 = \frac{1}{16}\sum_{\ell=1}^r (\cos\phi_{abc,\ell} - \frac{1}{2})^2$, proving (1).

(2) Expanding $R_5(x) = x q(x)^2$ modulo $t^3 - 3t - 1$ and substituting $p_1(u), \dots, p_5(u)$ yields $\operatorname{Tr}(R_5(G(\phi))) = (\frac{9t^2}{16} + \frac{3t}{4} - \frac{3}{16})u + (\frac{9t^2}{16} + \frac{21t}{16} + \frac{15}{16})$. Averaging over all $64r = 16d$ blocks at average $u = \frac{1}{2}$ gives $16d \cdot \frac{27}{32}(t + 1)^2 = \frac{27}{2}(1 + 2\cos(\pi/9))^2 d$.

(3) Since $P_6(S_{abc}; \lambda) = P_6(S_{abc}; \lambda_0) + (\lambda - \lambda_0)R_5(S_{abc}) \ge 0$, taking traces and summing gives
$$3\sum_{a,b,c}\Big\|A_a B_b C_c A_a + A_a C_c B_b A_a - \frac{1}{8}A_a\Big\|_{\mathrm{HS}}^2 \le (\lambda - \lambda_0)\cdot \frac{27}{2}(t + 1)^2 d.$$
This yields $\lambda \ge \lambda_0$ with equality iff $(A, B, C)$ is $3$-fold unbiased, and substituting $\lambda - \lambda_0 \le 3\varepsilon$ yields the explicit stability bound. $\square$

---

## 3. Proofs of Theorems 3.1 and 3.2

### Proof of Theorem 3.1
Lemma 2.4(1) forces $4 \mid d$, eliminating $d \in \{1, 2, 3, 5, 6, 7\}$. For $d = 4$ ($r = 1$), write $A_a = |e_a\rangle\langle e_a|$, $B_b = |f_b\rangle\langle f_b|$, $C_c = |g_c\rangle\langle g_c|$. By (R2), all pairwise overlaps have modulus $\frac{1}{2}$; by (R3), $e^{i\phi_{abc}} := 8\langle e_a|f_b\rangle\langle f_b|g_c\rangle\langle g_c|e_a\rangle \in \{e^{i\pi/3}, e^{-i\pi/3}\}$. Fixing $c = 0$ and $a \ne a'$, set $w_b := e^{i(\phi_{ab0} - \phi_{a'b0})} \in \{1, \omega, \omega^2\}$ ($\omega = e^{2\pi i/3}$). Using $\frac{1}{\langle e_{a'}|f_b\rangle} = 4\langle f_b|e_{a'}\rangle$ and $\sum_b |f_b\rangle\langle f_b| = I_4$ yields
$$\sum_{b=0}^3 w_b = 4\frac{\langle g_0|e_a\rangle}{\langle g_0|e_{a'}\rangle}\langle e_a|e_{a'}\rangle = 0.$$
Writing $n_0 + n_1\omega + n_2\omega^2 = 0$ with $n_i \in \mathbb{Z}_{\ge 0}$ and $n_0 + n_1 + n_2 = 4$ forces $n_0 = n_1 = n_2$, so $3 \mid 4$, contradiction. $\square$

### Proof of Theorem 3.2
(1) Compactness of POVM triples on $\mathbb{C}^d$ and continuity of $\eta$ imply attainment; if $\eta = \eta^*$, a nonzero reducing subspace of dimension $d' \le d < 8$ would carry a $4$-outcome $3$-fold unbiased triple, contradicting Theorem 3.1.

(2)–(3) On $\mathbb{C}^2$ (resp. $\mathbb{C}^3$), every $4$-outcome PVM has at most $2$ (resp. $3$) nonzero orthogonal projectors; padding with zero projectors preserves $\eta$, so Theorem 4.1 at $(3, 2)$ and $(3, 3)$ gives $\eta \ge \frac{1 + 1/\sqrt{3}}{2}$ and $\eta \ge \frac{2}{3}$.

(4) For $\theta \in [0, \pi]$, $\sin\frac{\theta + \pi/3}{2} \ge \frac{1}{2}$ gives $|e^{i\theta} - e^{i\pi/3}| = 2\sin\frac{|\theta - \pi/3|}{2} \le 4\sin\frac{\theta + \pi/3}{2}\sin\frac{|\theta - \pi/3|}{2} = 2|\cos\theta - \frac{1}{2}|$. Choosing $s_{abc} \in \{\pm 1\}$ matching the sign of $\phi_{abc}$, $e_{abc} := |e^{i\phi_{abc}} - e^{is_{abc}\pi/3}| \le 2|\cos\phi_{abc} - \frac{1}{2}|$. For fixed $c$ and $a \ne a'$, $\xi_b := e^{i(s_{abc} - s_{a'bc})\pi/3} \in \{1, \omega, \omega^2\}$ sums to a nonzero Eisenstein integer ($3 \nmid 4$), hence $|\sum_{b=0}^3 \xi_b| \ge 1$. Since $\sum_{b=0}^3 w_b = 0$ and $|w_b - \xi_b| \le e_{abc} + e_{a'bc}$, we get $1 \le \sum_{b=0}^3 (e_{abc} + e_{a'bc})$. Summing over all $\binom{4}{2} = 6$ pairs $\{a, a'\}$ gives $\sum_{a,b} e_{abc} \ge 2$ for each $c$, so $\sum_{a,b,c}|\cos\phi_{abc} - \frac{1}{2}| \ge 4$. Cauchy–Schwarz yields $\sum_{a,b,c}(\cos\phi_{abc} - \frac{1}{2})^2 \ge \frac{16}{64} = \frac{1}{4}$. Applying Theorem 2.3 at $d = 4$ gives $\frac{3}{64} \le (\lambda - \lambda_0) \cdot 54(1 + 2\cos(\pi/9))^2$, whence $\lambda - 3\eta^* \ge \frac{1}{1152(1 + 2\cos(\pi/9))^2} \approx 1.04700 \times 10^{-4}$. $\square$

---

## 4. Proofs of Theorems 4.1 and 4.3

### Proof of Theorem 4.1
Under $S_m$, $\operatorname{span}\{I, M^{(1)}_{a_1}, \dots, M^{(m)}_{a_m}\} = \mathcal{V}_{\mathrm{triv}} \oplus \mathcal{V}_{\mathrm{std}}$, so every $S_m$-invariant degree-2 parent is a conic combination of $G_{\mathrm{triv}}(\alpha) = (\alpha I + \sum_r M^{(r)}_{a_r})^2$ and $G_{\mathrm{std}} = \sum_{r < s}(M^{(r)}_{a_r} - M^{(s)}_{a_s})^2$. For $G_{\mathrm{triv}}(\alpha)$, summing over all outcomes gives $T(\alpha) I$ with $T(\alpha) = k^{m-2}(\alpha^2 k^2 + (2\alpha+1)mk + m(m-1))$, and the $r = 1$ marginal is $(A(\alpha) + I_0(\alpha))M^{(1)}_{a_1} + I_0(\alpha)(I - M^{(1)}_{a_1})$ with $A(\alpha) = k^{m-2}((2\alpha+1)k + 2(m-1))$ and $I_0(\alpha) = k^{m-3}(\alpha^2 k^2 + (2\alpha+1)(m-1)k + (m-1)(m-2))$. Maximizing $\eta(\alpha) = (A(\alpha) + I_0(\alpha))/T(\alpha)$ gives $\alpha^* = \frac{2 - k - 2m + D}{2k}$ ($D = \sqrt{(k-2)^2 + 4m(k-1)}$), where $I_0(\alpha^*) = k^{m-3}\frac{D(D-k)}{2} > 0$ (as $D^2 - k^2 = 4(m-1)(k-1) > 0$) and $\eta(\alpha^*) = \frac{k + 2m - 2 + D}{2mk} = \eta_{\mathrm{deg2}}(m, k)$. For $G_{\mathrm{std}}$, the ratio is $\eta_{\mathrm{std}}(m, k) = \frac{k + m - 2}{mk} < \eta_{\mathrm{deg2}}(m, k)$ strictly for all $m, k \ge 2$, so the unique cone optimum occurs at $\gamma = 0$. $\square$

### Proof of Theorem 4.3
First, the operator Cauchy–Schwarz identity $\sum_{b=0}^{k-1} B_b A_a B_b - \frac{1}{k} A_a = \frac{1}{2k}\sum_{b,b'} (A_a(B_b - B_{b'}))^* (A_a(B_b - B_{b'})) \ge 0$ holds by direct expansion. Expanding $H_{a_1,\dots,a_m}(x) = \sum_{r \ne s} (M^{(r)}_{a_r} M^{(s)}_{a_s} + x M^{(r)}_{a_r})^*(M^{(r)}_{a_r} M^{(s)}_{a_s} + x M^{(r)}_{a_r}) \ge 0$, its total sum is $m(m-1)k^{m-2}(1 + 2x + kx^2) I$, and applying the Cauchy–Schwarz identity to the $r = 1$ marginal yields
$$\eta(x) = \frac{(k^2 + k)x^2 + 4kx + k + 1 + (m - 2)(kx^2 + 2x + 1)}{mk(kx^2 + 2x + 1)},$$
uniquely maximized on $x > 0$ at $x^* = \frac{1}{\sqrt{k}}$ with value $\eta_{\mathrm{pw}}(m, k) = \frac{1}{m}(1 + \frac{1}{\sqrt{k}} + \frac{m-2}{k})$. For $m = 2$, $\eta_{\mathrm{pw}}(2, k) = \frac{1 + 1/\sqrt{k}}{2}$ matches two $k$-dimensional MUBs and strictly exceeds $\eta_{\mathrm{deg2}}(2, k)$ for all $k \ge 3$. $\square$
