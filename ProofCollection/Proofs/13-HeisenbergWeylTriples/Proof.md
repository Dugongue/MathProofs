# Dimension-Free Quantitative Gap for $k = 3$, Exact Heisenberg–Weyl Extremality, and Complete Classification of All Prime-Power Weyl–Heisenberg Stabilizer $3$-Fold Unbiased Triples

## Proofs

## 1. Proof of Theorem 1

Pass to the canonical form of [10 Three Fold Unbiased Triples](../10-ThreeFoldUnbiasedTriples/Proof.md) Corollary 1.1 on $\mathbb{C}^{3r}$ with $X, Y, D_1, D_2 \in U(r)$, $X^2 + X + I_r = Y^2 + Y + I_r = 0$, $T_{bc} \in U(r)$, and $W_{abc} = V_{ac} T_{bc}^\dagger U_{ab}^\dagger \in U(r)$.

**Step 1 (Quantitative skew-Hermiticity and anticommutation of $D_1, D_2$):**
For $a \in \{0, 1, 2\}$ ($D_0 := I_r$), let $Q_a := W_{a00} = D_a T_{00}^\dagger \in U(r)$, $\Delta_a := Q_a + Q_a^\dagger - \frac{2}{\sqrt{3}}I_r$ ($\|\Delta_a\|_2 \le \tau$), and $J_a := \frac{1}{2i}\sqrt{\frac{3}{2}}(Q_a - Q_a^\dagger) = J_a^\dagger$. Then $Q_a = \tilde{Q}_a + \frac{1}{2}\Delta_a$ with $\tilde{Q}_a := \frac{1}{\sqrt{3}}I_r + i\sqrt{\frac{2}{3}}J_a$ and $\|\tilde{Q}_a\|_{\mathrm{op}} \le 1 + \frac{1}{\sqrt{3}}$. Since $Q_a^\dagger Q_a = I_r$,
$$\|J_a^2 - I_r\|_2 = \frac{3}{2}\Big\|\Big(\frac{Q_a + Q_a^\dagger}{2} + \frac{1}{\sqrt{3}}I_r\Big)\Big(\frac{Q_a + Q_a^\dagger}{2} - \frac{1}{\sqrt{3}}I_r\Big)\Big\|_2 \le \frac{3}{2}\left(1 + \frac{1}{\sqrt{3}}\right)\frac{\tau}{2} = \frac{3 + \sqrt{3}}{4}\tau.$$
From $Q_0 + Q_1 + Q_2 = \sqrt{3}\,I_r$, taking the skew-Hermitian part gives $J_0 + J_1 + J_2 = 0$ identically, so $J_0 J_1 + J_1 J_0 + I_r = (J_2^2 - I_r) - (J_0^2 - I_r) - (J_1^2 - I_r)$ has $\|\cdot\|_2 \le \frac{3(3+\sqrt{3})}{4}\tau$. Writing $D_1 = Q_1 Q_0^\dagger = \tilde{Q}_1 \tilde{Q}_0^\dagger + \frac{1}{2}\Delta_1 Q_0^\dagger + \frac{1}{2}\tilde{Q}_1 \Delta_0^\dagger$ gives $\|D_1 - \tilde{Q}_1 \tilde{Q}_0^\dagger\|_2 \le (1 + \frac{1}{2\sqrt{3}})\tau$, and since $\tilde{Q}_1 \tilde{Q}_0^\dagger + \tilde{Q}_0 \tilde{Q}_1^\dagger = \frac{2}{3}(J_1 J_0 + J_0 J_1 + I_r)$, $S_j := D_j + D_j^\dagger$ ($j = 1, 2$) satisfies
$$\|S_j\|_2 \le \frac{2}{3}\cdot\frac{3(3+\sqrt{3})}{4}\tau + 2\left(1 + \frac{1}{2\sqrt{3}}\right)\tau = \left(\frac{7}{2} + \frac{5\sqrt{3}}{6}\right)\tau = c_D \tau.$$
From $T_{00}^\dagger T_{00} = I_r$, $D_1^\dagger D_2 + D_2^\dagger D_1 = -(S_1 + S_2)$ has $\|\cdot\|_2 \le 2 c_D \tau$, and $D_1 D_2 + D_2 D_1 = -(D_1^\dagger D_2 + D_2^\dagger D_1) + S_1 D_2 + S_2 D_1$ has $\|D_1 D_2 + D_2 D_1\|_2 \le 4 c_D \tau$.

**Step 2 (Unitary Clifford identity and anticommutator bounds):**
Define the exact unitaries $E_1 := i D_1$, $E_2 := i D_2$, $E_3 := i D_1 D_2 = -i E_1 E_2 \in U(r)$, and write $X = -\frac{1}{2}I_r + i\frac{\sqrt{3}}{2} K$ ($K = K^\dagger \in U(r)$). Using $D_j^\dagger = -D_j + S_j$:
1. $\sqrt{3}(T_{10} + T_{10}^\dagger) - 2I_r = \frac{\sqrt{3}}{2}(\{K, E_2\} - \{K, E_1\}) + S_1 X + S_2 X^\dagger \implies \|\{K, E_2\} - \{K, E_1\}\|_2 \le (2 + \frac{4}{\sqrt{3}}c_D)\tau =: c_A \tau$.
2. $\sqrt{3}(W_{110} + W_{110}^\dagger) - 2I_r = -\frac{\sqrt{3}}{2}(\{K, E_1\} + \{K, E_3\}) + X S_1 + D_1 S_2 X + X^\dagger D_2 S_1 - X^\dagger(D_1 D_2 + D_2 D_1) \implies \|\{K, E_1\} + \{K, E_3\}\|_2 \le (2 + \frac{14}{\sqrt{3}}c_D)\tau =: c_B \tau$.
3. Symmetrically from $W_{210}$: $\|\{K, E_2\} - \{K, E_3\}\|_2 \le c_B \tau$.

By triangle inequality, $\|\{K, E_3\}\|_2 \le \frac{c_A + 2c_B}{2}\tau$ and $\|\{K, E_1\}\|_2, \|\{K, E_2\}\|_2 \le \frac{c_A + 4c_B}{2}\tau$. Applying the exact unitary identity $2 K E_3 = \{K, E_3\} - i\{K, E_1\} E_2 + i E_1\{K, E_2\}$ (since $E_3 = -i E_1 E_2$) and $\|2 K E_3\|_2 = 2$ gives
$$2 \le \frac{3 c_A + 10 c_B}{2}\tau = \left(13 + \frac{76}{\sqrt{3}}\, c_D\right)\tau = C_{\mathrm{Cliff}}\,\tau \implies \tau \ge \frac{2}{C_{\mathrm{Cliff}}} \approx 8.6991 \times 10^{-3}.$$

**Step 3 (Transfer to $\lambda - \lambda_0(3)$):**
On $\operatorname{ran}(A_a)$, $W_{abc} + W_{abc}^\dagger - \frac{2}{\sqrt{3}}I_r = 3^{3/2}(A_a B_b C_c A_a + A_a C_c B_b A_a - \frac{2}{9}A_a)$, so
$$\tau^2 \le \frac{1}{r}\sum_{a,b,c}\Big\|W_{abc} + W_{abc}^\dagger - \frac{2}{\sqrt{3}}I_r\Big\|_{\mathrm{HS}}^2 = \frac{81}{d}\sum_{a,b,c}\Big\|A_a B_b C_c A_a + A_a C_c B_b A_a - \frac{2}{9}A_a\Big\|_{\mathrm{HS}}^2 \le 27\, C_5(3)(\lambda - \lambda_0(3))$$
by [06 Bargmann Holonomy](../06-BargmannHolonomy/Proof.md) Theorem 2 at $k = 3$ (with $\varepsilon = \frac{\lambda - \lambda_0(3)}{3}$), yielding $\lambda - \lambda_0(3) \ge \frac{4}{27\, C_5(3)\, C_{\mathrm{Cliff}}^2} \approx 2.1839 \times 10^{-8}$. $\square$

---

## 2. Proof of Theorem 2

(2) Expanding $T_{b0}^\dagger T_{b0} = I_r$ ($b = 0, 1, 2$) for $X = \omega I_r$ gives three equations whose coefficients of $(D_1 + D_2^\dagger + D_1^\dagger D_2)$ are $(1, \omega^2, \omega)$ and of $(D_1^\dagger + D_2 + D_2^\dagger D_1)$ are $(1, \omega, \omega^2)$. Multiplying by $(1, \omega, \omega^2)$ and summing yields $3(D_1 + D_2^\dagger + D_1^\dagger D_2) = 0$.

(1) For $r = 1$, $X \in \{\omega, \omega^2\}$ is scalar (conjugating if needed, $X = \omega$), and $D_1 = x, D_2 = y \in \mathbb{T}$ satisfy $x + \bar{y} + \bar{x} y = 0$ by (2). Three unit-modulus complex numbers sum to $0$ iff $\{x, \bar{y}, \bar{x} y\} = \{\zeta, \omega\zeta, \omega^2\zeta\}$; taking their product gives $\zeta^3 = 1$, so $\{x, \bar{y}, \bar{x} y\} = \{1, \omega, \omega^2\}$, every solution being a relabeling of $(x, y) = (1, \omega)$ (the Heisenberg–Weyl triple). Its $27$ Bargmann cosines are $\frac{\sqrt{3}}{2}$ ($18$ times) and $0$ ($9$ times), giving $\lambda_{\mathrm{HW}}(3) = 1 + \frac{2}{\sqrt{3}}\cos(\pi/18) \approx 2.1371580426$. $\square$

---

## 3. Proof of Theorem 3

The case $p = 2$ is [10 Three Fold Unbiased Triples](../10-ThreeFoldUnbiasedTriples/Proof.md) Theorem 3 ($m \in \{1, 2\}$). Now let $p \ge 3$ be an **odd prime**, and suppose $(G_A, G_B, G_C)$ is a $3$-fold unbiased triple of $m$-dimensional isotropic subspaces of $\mathbb{F}_p^{2n}$. By pairwise unbiasedness and symplectic Gram–Schmidt over $\mathbb{F}_p$, we may take
$$G_A = \{(0, 0 \mid z, 0)\}, \qquad G_B = \{(x, 0 \mid 0, 0)\}, \qquad G_C = \{(v, v P_X \mid v S, v P_Z)\}$$
with $S \in \mathrm{GL}_m(\mathbb{F}_p)$. Fix any $v_0 \in \mathbb{F}_p^m \setminus \{0\}$ and set $u_0 := (-v_0, 0 \mid 0, 0) \in G_B \setminus \{0\}$. For fixed $a, c$, consider
$$\sum_{b \in \widehat{G_B}} \overline{\chi_b(u_0)}\, A_a (B_b C_c + C_c B_b) A_a. \tag{3.1}$$
- By $3$-fold unbiasedness, $A_a(B_b C_c + C_c B_b)A_a = \frac{2}{p^{2m}} A_a$ is independent of $b$, so (3.1) equals $0$ by character orthogonality ($u_0 \ne 0$).
- By Fourier inversion on $G_B$, $\sum_{b \in \widehat{G_B}} \overline{\chi_b(u_0)} B_b = \hat{u}_0$, so (3.1) equals
  $$p^{-m}\sum_{v \in \mathbb{F}_p^m} \chi_c(v)\, A_a(\hat{u}_0 \hat{c}_v + \hat{c}_v \hat{u}_0) A_a.$$
  A term survives only if $u_0 + c_v \in G_A^\perp \iff -v_0 + v = 0 \iff v = v_0$, collapsing the sum to the single term
  $$p^{-m}\chi_c(v_0)\bigl(1 + \omega_p^{\langle u_0, c_{v_0} \rangle}\bigr) A_a \hat{c}_{v_0}\hat{u}_0 A_a.$$
  Since $u_0 + c_{v_0} \in G_A^\perp$, the unitary $\hat{c}_{v_0}\hat{u}_0$ commutes with $A_a \ne 0$, so $A_a \hat{c}_{v_0}\hat{u}_0 A_a \ne 0$. Since $p$ is odd, $\omega_p^j \ne -1$ for all $j \in \mathbb{F}_p$, so $1 + \omega_p^{\langle u_0, c_{v_0} \rangle} \ne 0$. Thus (3.1) $\ne 0$, contradiction! $\square$
