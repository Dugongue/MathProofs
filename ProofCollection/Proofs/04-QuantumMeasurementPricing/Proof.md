# Min-Max Pricing Duality, Tensor-Product Bounds, and Direct-Sum Rigidity for Quantum Measurement Compatibility Visibility

## Proofs

## 1. Proofs of Theorem 2.1 and Corollary 2.2

### Proof of Theorem 2.1
(1) Consider the primal SDP (P) over $(\eta, G) \in \mathbb{R} \times \mathrm{Herm}(\mathcal{H})^{[k]^m}$:
$$\text{maximize } \eta \quad \text{s.t.} \quad 1 - \eta \ge 0,\quad G_{\vec{a}} \succeq 0,\quad \sum_{\vec{a}: a_x = a} G_{\vec{a}} = \eta M_{a|x} + (1 - \eta)\frac{1}{k} I_{\mathcal{H}}\ (\forall x, a).$$
Summing the marginal constraint over $a \in [k]$ yields $\sum_{\vec{a}} G_{\vec{a}} = I_{\mathcal{H}}$, so every feasible $G$ is a valid parent POVM. The point $(\eta_0, G^{(0)}) := (0, (k^{-m} I_{\mathcal{H}})_{\vec{a}})$ is strictly feasible ($1 - \eta_0 = 1 > 0$, $G^{(0)}_{\vec{a}} \succ 0$), so primal Slater's condition holds unconditionally.

Form the Lagrangian with dual variables $s \in \mathbb{R}_{\ge 0}$ and $W = (W_{a|x}) \in \mathrm{Herm}(\mathcal{H})^{m \times k}$:
$$L(\eta, G; s, W) = s + \frac{1}{k}\sum_{x,a} \mathrm{Tr}(W_{a|x}) + \eta\left[1 - s + \sum_{x,a} \mathrm{Tr}\!\left(W_{a|x}\Bigl(M_{a|x} - \frac{1}{k} I_{\mathcal{H}}\Bigr)\right)\right] - \sum_{\vec{a}} \mathrm{Tr}\!\left(\Bigl(\sum_{x=1}^m W_{a_x|x}\Bigr) G_{\vec{a}}\right).$$
Taking $\sup_{\eta \in \mathbb{R},\, G_{\vec{a}} \succeq 0} L$ is finite if and only if $\sum_{x=1}^m W_{a_x|x} \succeq 0$ for all $\vec{a} \in [k]^m$ and $s = 1 + \sum_{x,a} \mathrm{Tr}(W_{a|x}(M_{a|x} - \frac{1}{k} I_{\mathcal{H}})) \ge 0$, in which case the dual objective is $s + \frac{1}{k}\sum_{x,a}\mathrm{Tr}(W_{a|x}) = 1 + \sum_{x,a} \mathrm{Tr}(W_{a|x} M_{a|x})$. Dual Slater's condition holds unconditionally at $W^{(0)}_{a|x} := \varepsilon I_{\mathcal{H}}$ ($\varepsilon > 0$), since $\sum_x W^{(0)}_{a_x|x} = m\varepsilon I_{\mathcal{H}} \succ 0$ and $s^{(0)} = 1 > 0$. By conic strong duality, the duality gap is zero and both optima are attained.

(2) For any valid pricing $W$ with $\Delta(W) := \sum_{x,a}\mathrm{Tr}(W_{a|x}(\frac{1}{k}I_{\mathcal{H}} - M_{a|x})) > 0$, rescaling $\widetilde{W} := \Delta(W)^{-1} W$ gives $s = 0$ and dual objective $\frac{\frac{1}{k}\sum_{x,a}\mathrm{Tr}(W_{a|x})}{\Delta(W)}$. Conversely, when $\eta_{\mathrm{wn}}(\mathbf{M}) < 1$, complementary slackness gives $s^*(1 - \eta^*) = 0 \implies s^* = 0 \implies \Delta(W^*) = 1 > 0$, attaining the ratio minimum. $\square$

### Proof of Corollary 2.2
Linearize the primal problem for $\eta_{\mathrm{gen}}(\mathbf{M})$ via $\widetilde{N}_{a|x} := (1 - \eta) N_{a|x} \succeq 0$:
$$\text{maximize } \eta \quad \text{s.t.} \quad 1 - \eta \ge 0,\ G_{\vec{a}} \succeq 0,\ \widetilde{N}_{a|x} \succeq 0,\ \sum_{a=1}^k \widetilde{N}_{a|x} = (1 - \eta)I_{\mathcal{H}},\ \sum_{\vec{a}: a_x = a} G_{\vec{a}} = \eta M_{a|x} + \widetilde{N}_{a|x}.$$
Primal strict feasibility holds at $(\eta = 0, G_{\vec{a}} = k^{-m} I_{\mathcal{H}}, \widetilde{N}_{a|x} = k^{-1} I_{\mathcal{H}})$. Introducing dual variables $s \ge 0$, $Y_x \in \mathrm{Herm}(\mathcal{H})$, and $W_{a|x} \in \mathrm{Herm}(\mathcal{H})$, the Lagrangian is
$$L = s + \sum_{x=1}^m \mathrm{Tr}(Y_x) + \eta\Bigl[1 - s + \sum_{x,a}\mathrm{Tr}(W_{a|x} M_{a|x}) - \sum_{x=1}^m \mathrm{Tr}(Y_x)\Bigr] - \sum_{\vec{a}} \mathrm{Tr}\!\Bigl(\bigl(\sum_x W_{a_x|x}\bigr) G_{\vec{a}}\Bigr) - \sum_{x,a}\mathrm{Tr}\!\bigl((Y_x - W_{a|x})\widetilde{N}_{a|x}\bigr).$$
Taking $\sup_{\eta \in \mathbb{R},\, G_{\vec{a}} \succeq 0,\, \widetilde{N}_{a|x} \succeq 0} L$ yields the dual constraints $\sum_x W_{a_x|x} \succeq 0$, $Y_x \succeq W_{a|x}$, and $s = 1 + \sum_{x,a}\mathrm{Tr}(W_{a|x} M_{a|x}) - \sum_x \mathrm{Tr}(Y_x) \ge 0$, with dual objective $s + \sum_x \mathrm{Tr}(Y_x) = 1 + \sum_{x,a}\mathrm{Tr}(W_{a|x} M_{a|x})$. Dual strict feasibility holds at $W^{(0)}_{a|x} := \varepsilon I_{\mathcal{H}}$ and $Y^{(0)}_x := 2\varepsilon I_{\mathcal{H}}$ for any $0 < \varepsilon < \frac{1}{md}$, since $\sum_x W^{(0)}_{a_x|x} = m\varepsilon I_{\mathcal{H}} \succ 0$, $Y^{(0)}_x - W^{(0)}_{a|x} = \varepsilon I_{\mathcal{H}} \succ 0$, and $s^{(0)} = 1 - md\varepsilon > 0$. By conic strong duality, zero duality gap and attainment hold; when $\eta_{\mathrm{gen}}(\mathbf{M}) < 1$, complementary slackness forces $s^* = 0$, giving $\sum_x \mathrm{Tr}(Y_x) - \sum_{x,a}\mathrm{Tr}(W_{a|x} M_{a|x}) = 1$ and dual objective $\sum_x \mathrm{Tr}(Y_x)$. The ratio upper bound follows by rescaling any feasible $(W, Y)$ with positive denominator. $\square$

---

## 2. Proofs of Theorem 3.1 and Corollary 3.2

### Proof of Theorem 3.1
By induction, let $r = 2$ and $\mathbf{M} = \mathbf{M}^{(1)} \oplus \mathbf{M}^{(2)}$ on $\mathcal{H} = \mathcal{H}_1 \oplus \mathcal{H}_2$, with isometric inclusions $V_j : \mathcal{H}_j \hookrightarrow \mathcal{H}$ ($V_j^\dagger V_j = I_{\mathcal{H}_j}$, $V_j^\dagger (A_1 \oplus A_2) V_j = A_j$).

($\ge$) Let $\eta_0 := \min(\eta(\mathbf{M}^{(1)}), \eta(\mathbf{M}^{(2)}))$. For each $j \in \{1, 2\}$, let $\eta_j = \eta(\mathbf{M}^{(j)}) \ge \eta_0$ with optimal parent $G^{(j)}$ (and noise $\mathbf{N}^{(j)}$ for $\eta_{\mathrm{gen}}$). If $\eta_0 < \eta_j$: in the white-noise case, $\frac{\eta_0}{\eta_j} G^{(j)} + (1 - \frac{\eta_0}{\eta_j}) k^{-m} I_{\mathcal{H}_j}$ realizes visibility $\eta_0$; in the generalized case, $G^{(j)}$ itself realizes visibility $\eta_0$ with noise $\widetilde{N}^{(j)}_{a|x} := \frac{\eta_j - \eta_0}{1 - \eta_0} M^{(j)}_{a|x} + \frac{1 - \eta_j}{1 - \eta_0} N^{(j)}_{a|x} \succeq 0$. Taking direct sums $G^{(1)} \oplus G^{(2)}$ (and $\widetilde{\mathbf{N}}^{(1)} \oplus \widetilde{\mathbf{N}}^{(2)}$) yields feasibility at $\eta_0$, so $\eta(\mathbf{M}) \ge \eta_0$.

($\le$) For any feasible parent $G$ (and noise $\mathbf{N}$) for $\mathbf{M}$ at visibility $\eta$, compressing via $G^{(j)}_{\vec{a}} := V_j^\dagger G_{\vec{a}} V_j \succeq 0$ and $N^{(j)}_{a|x} := V_j^\dagger N_{a|x} V_j \succeq 0$ preserves positivity, unitality, and marginals, proving $\eta \le \eta(\mathbf{M}^{(j)})$ for $j = 1, 2$. $\square$

### Proof of Corollary 3.2
For $d_2 > d_1$ and any $\mathbf{M}^{(1)}$ on $\mathbb{C}^{d_1}$, $\mathbf{M}_{\mathrm{triv}}$ on $\mathbb{C}^{d_2 - d_1}$ has $\eta(\mathbf{M}_{\mathrm{triv}}) = 1$, so Theorem 3.1 gives $\eta(\mathbf{M}^{(1)} \oplus \mathbf{M}_{\mathrm{triv}}) = \eta(\mathbf{M}^{(1)})$. Taking the infimum yields $\eta^*_{d_2}(m, k) \le \eta^*_{d_1}(m, k)$, and substituting $\mathbf{M}^{(1)} = \mathbf{M}_0$ gives (2). $\square$

---

## 3. Proofs of Theorems 4.1 and 4.2

### Proof of Theorem 4.1
(1) Given a parent $G$ (and noise $\mathbf{N}$) for $\mathbf{M} \otimes \mathbf{M}'$ at visibility $\eta$, fix any density operator $\rho_2$ on $\mathcal{H}_2$ and set $\widetilde{G}_{\vec{a}} := \mathrm{Tr}_{\mathcal{H}_2}[(\sum_{\vec{b}} G_{(\vec{a},\vec{b})})(I_1 \otimes \rho_2)] \succeq 0$, $\widetilde{N}_{a|x} := \mathrm{Tr}_{\mathcal{H}_2}[(\sum_b N_{(a,b)|x})(I_1 \otimes \rho_2)] \succeq 0$. Its $x$-th marginal is $\eta M_{a|x} + (1 - \eta)\widetilde{N}_{a|x}$ (with $\widetilde{N}_{a|x} = k^{-1} I_1$ in the white-noise case), proving $\eta \le \eta(\mathbf{M})$. Symmetrically $\eta \le \eta(\mathbf{M}')$.

(2) Let $G^{(1)}, \mathbf{N}^{(1)}$ and $G^{(2)}, \mathbf{N}^{(2)}$ be optimal for $\eta_1 = \eta_{\mathrm{gen}}(\mathbf{M})$ and $\eta_2 = \eta_{\mathrm{gen}}(\mathbf{M}')$. If $\eta_1 \eta_2 = 1$, $G^{(1)} \otimes G^{(2)}$ proves $\eta_{\mathrm{gen}}(\mathbf{M} \otimes \mathbf{M}') = 1$. Otherwise $G^{(1)} \otimes G^{(2)}$ has marginal $\eta_1 \eta_2 (M_{a|x} \otimes M'_{b|x}) + (1 - \eta_1 \eta_2) N_{(a,b)|x}$ with valid POVM noise
$$N_{(a,b)|x} := \frac{\eta_1(1-\eta_2) M_{a|x} \otimes N^{(2)}_{b|x} + (1-\eta_1)\eta_2 N^{(1)}_{a|x} \otimes M'_{b|x} + (1-\eta_1)(1-\eta_2) N^{(1)}_{a|x} \otimes N^{(2)}_{b|x}}{1 - \eta_1 \eta_2} \succeq 0,$$
giving $\eta_{\mathrm{gen}}(\mathbf{M} \otimes \mathbf{M}') \ge \eta_1 \eta_2$.

(3) For $k = k' = 2$, write $\bar{a} := 3 - a$ and $D := 3 - \eta_1 - \eta_2 \ge 1$. For optimal white-noise parents $G^{(1)}, G^{(2)}$, define
$$G_{(\vec{a}, \vec{b})} := \frac{1}{D} G^{(1)}_{\vec{a}} \otimes G^{(2)}_{\vec{b}} + \frac{1 - \eta_2}{D} G^{(1)}_{\overline{\vec{a}}} \otimes \frac{I_2}{2^m} + \frac{1 - \eta_1}{D} \frac{I_1}{2^m} \otimes G^{(2)}_{\overline{\vec{b}}} \succeq 0.$$
Since $M_{\bar{a}|x} = I_1 - M_{a|x}$ and $M'_{\bar{b}|x} = I_2 - M'_{b|x}$, the cross-terms $\frac{\eta_1(1-\eta_2)}{D} M_{a|x} \otimes \frac{I_2}{2}$ and $\frac{(1-\eta_1)\eta_2}{D} \frac{I_1}{2} \otimes M'_{b|x}$ cancel identically, leaving marginal $\frac{\eta_1 \eta_2}{D}(M_{a|x} \otimes M'_{b|x}) + (1 - \frac{\eta_1 \eta_2}{D})\frac{I_1 \otimes I_2}{4}$. Thus $\eta_{\mathrm{wn}}(\mathbf{M} \otimes \mathbf{M}') \ge \frac{\eta_1 \eta_2}{3 - \eta_1 - \eta_2}$. $\square$

### Proof of Theorem 4.2
(1) Let $d \ge 2$ and $|\langle e_a | f_b \rangle| = d^{-1/2}$. Choose phases $\theta_{ab}$ with $e^{i\theta_{ab}} \langle e_a | f_b \rangle = d^{-1/2} > 0$, set $|\psi_{a,b}\rangle := |e_a\rangle + e^{i\theta_{ab}} |f_b\rangle$, and $G_{a,b} := \frac{1}{2(d+\sqrt{d})} |\psi_{a,b}\rangle\langle\psi_{a,b}| \succeq 0$. Since $e^{-i\theta_{ab}} = \sqrt{d}\langle e_a|f_b\rangle$, we have $\sum_{b=1}^d e^{-i\theta_{ab}} |e_a\rangle\langle f_b| = \sqrt{d} |e_a\rangle\langle e_a|$, so
$$\sum_{b=1}^d G_{a,b} = \frac{(d + 2\sqrt{d})|e_a\rangle\langle e_a| + I_d}{2(d + \sqrt{d})} = \frac{\sqrt{d}+2}{2(\sqrt{d}+1)} |e_a\rangle\langle e_a| + \left(1 - \frac{\sqrt{d}+2}{2(\sqrt{d}+1)}\right)\frac{I_d}{d},$$
and symmetrically in $a$, giving $\eta_{\mathrm{wn}}(\mathbf{M}_{\mathrm{MUB}(d)}) \ge \frac{\sqrt{d}+2}{2(\sqrt{d}+1)}$. With anti-aligned noise $N_{a|1} := \frac{1}{d-1}(I_d - |e_a\rangle\langle e_a|)$ and $N_{b|2} := \frac{1}{d-1}(I_d - |f_b\rangle\langle f_b|)$, solving $\frac{d\eta - 1}{d-1} = \frac{\sqrt{d}+2}{2(\sqrt{d}+1)}$ gives $\eta_{\mathrm{gen}}(\mathbf{M}_{\mathrm{MUB}(d)}) \ge \frac{1}{2}(1 + \frac{1}{\sqrt{d}})$.

For matching dual upper bounds, set $W_{a|1} := \alpha I_d - |e_a\rangle\langle e_a|$ and $W_{b|2} := \alpha I_d - |f_b\rangle\langle f_b|$ with $\alpha := \frac{1}{2}(1 + \frac{1}{\sqrt{d}})$. Since $\| |e_a\rangle\langle e_a| + |f_b\rangle\langle f_b| \|_{\mathrm{op}} = 1 + |\langle e_a|f_b\rangle| = 2\alpha$, we have $W_{a|1} + W_{b|2} \succeq 0$. Then $\frac{1}{d}\sum_{x,a}\mathrm{Tr}(W_{a|x}) = d + \sqrt{d} - 2$ and $\sum_{x,a}\mathrm{Tr}(W_{a|x} M_{a|x}) = \sqrt{d} - d$, so Theorem 2.1(2) yields $\eta_{\mathrm{wn}} \le \frac{d + \sqrt{d} - 2}{2d - 2} = \frac{\sqrt{d}+2}{2(\sqrt{d}+1)}$. Taking $Y_1 = Y_2 = \alpha I_d \succeq W_{a|x}$ in Corollary 2.2 gives $\eta_{\mathrm{gen}} \le \frac{2\alpha d}{2d} = \alpha$.

(2) Immediate by evaluating (1) at $d = 2$ and $d = 4$, since the eigenbases of $X \otimes X$ and $Z \otimes Z$ are mutually unbiased in $\mathbb{C}^4$.

(3) On $\mathbb{C}^2 \otimes \mathbb{C}^2$, write $M_{a|1} = \frac{I_2 + aX}{2}$, $M_{a|2} = \frac{I_2 + aZ}{2}$ ($a \in \{\pm 1\}$), and $M'_{b|x} = |b\rangle\langle b|$ ($b \in \{0, 1\}$). Define
$$W_{(a, 0)|x} := \bigl(\alpha I_2 - (2 M_{a|x} - I_2)\bigr) \otimes |0\rangle\langle 0|, \qquad W_{(a, 1)|x} := \gamma I_2 \otimes |0\rangle\langle 0|,$$
with $\alpha := \frac{1}{\sqrt{2}}$ and $\gamma := 1 - \frac{1}{\sqrt{2}} > 0$. Checking all four pairs $(b_1, b_2)$:
- $(0, 0)$: $\sqrt{2} I_2 - (a_1 X + a_2 Z) \succeq 0$ (since $(a_1 X + a_2 Z)^2 = 2 I_2$);
- $(0, 1), (1, 0)$: $I_2 - a_1 X \succeq 0$ and $I_2 - a_2 Z \succeq 0$;
- $(1, 1)$: $2\gamma I_2 \succeq 0$.
Thus $W$ is a valid pricing. With $k_{\mathrm{tot}} = 4$, $\frac{1}{4}\sum_{x,a,b}\mathrm{Tr}(W_{(a,b)|x}) = 2$ and $\sum_{x,a,b}\mathrm{Tr}(W_{(a,b)|x}(M_{a|x}\otimes |b\rangle\langle b|)) = 4(\alpha - 1) = 2\sqrt{2} - 4$. By Theorem 2.1(2),
$$\eta_{\mathrm{wn}}(\mathbf{M}_{XZ} \otimes \mathbf{M}_{ZZ}) \le \frac{2}{6 - 2\sqrt{2}} = \frac{1}{3 - \sqrt{2}} = \frac{3 + \sqrt{2}}{7} < \frac{1}{\sqrt{2}}. \qquad \square$$

---

## 4. Proof of Theorem 5.1

(1) Let $w = (w_S)_{S \in \mathcal{C}(\mathbf{M})}$ be an optimal fractional compatibility cover of weight $W = \tau^*(\mathcal{C}(\mathbf{M})) \ge 1$. Since $\mathcal{C}(\mathbf{M})$ is downward-closed, if $\sum_{S \ni x} w_S = 1 + \delta > 1$ for some $x$, choose $S \ni x$ with $w_S > 0$, set $\varepsilon := \min(w_S, \delta)$, decrease $w_S$ by $\varepsilon$, and increase $w_{S \setminus \{x\}}$ by $\varepsilon$. This preserves $W$ and all other vertex coverages while decreasing excess at $x$ (note $|S| \ge 2$ by optimality of $W$, and $\widetilde{G}^{(\emptyset)}_{\vec{a}} = k^{-m}I_{\mathcal{H}}$ even if $\emptyset$ is included), terminating in at most $|\mathcal{C}(\mathbf{M})|$ steps with $\sum_{S \ni x} w_S = 1$ for all $x \in [m]$.

For each $S$ with $w_S > 0$, extend a parent POVM $G^{(S)}$ for $\mathbf{M}_S$ to $\widetilde{G}^{(S)}_{\vec{a}} := k^{-(m - |S|)} G^{(S)}_{\vec{a}|_S} \succeq 0$, whose $x$-th marginal is $M_{a|x}$ ($x \in S$) and $k^{-1} I_{\mathcal{H}}$ ($x \notin S$). Then $G_{\vec{a}} := \sum_S \frac{w_S}{W} \widetilde{G}^{(S)}_{\vec{a}}$ has $x$-th marginal $\frac{1}{W} M_{a|x} + (1 - \frac{1}{W})\frac{1}{k} I_{\mathcal{H}}$, proving $\eta_{\mathrm{wn}}(\mathbf{M}) \ge 1/W = 1/\tau^*(\mathcal{C}(\mathbf{M}))$. Equality $\tau^* = \alpha^*$ is finite-dimensional LP strong duality.

(2) Set $w_{S_j} = 1$ ($1 \le j \le s$) and $0$ otherwise.

(3) Independent sets of $G_{\mathrm{incompat}}(\mathbf{M})$ are pairwise compatible subsets of $[m]$. For projective measurements, pairwise compatibility is equivalent to pairwise commutativity, which is equivalent to joint measurability (via product of projections $G_{\vec{a}} = \prod_x M_{a_x|x}$). Hence $\mathcal{C}(\mathbf{M})$ is the independence complex of $G_{\mathrm{incompat}}(\mathbf{M})$, so $\tau^*(\mathcal{C}(\mathbf{M})) = \chi_f(G_{\mathrm{incompat}}(\mathbf{M}))$. $\square$
