# Round 10 (Slot 2) Report: 2-Torsion Brauer-Twisted Secant Sheaves, Gerbe Obstruction Sign-Lock, Dominant Prym Even-$m$ Realizations, and Reduced Oh–Thomas Virtual Dimensions

**Verification Script:** `work/r10_brauer_twisted_secant_x4.py` (all symbolic assertions exit `0`).

---

## Executive Verdict

Following Round 8's double wall on $v = A\cos\theta + B_0\sin\theta$ (Engel–de Gaay Fortman–Schreieder parity kill of all odd $m = A^2 + B_0^2$, Schottky normal obstruction $\kappa_{\mathcal{E}}(\xi_{\mathrm{Sch}}) \neq 0$, $5/6$ coupled Poisson+gerbe obstruction on $\Delta_\theta(\Lambda^2 V)$, and negative DT4 virtual dimension $\mathrm{vdim}_{\mathbb{C}} = 1 - 4Dm \le -7$), we ruthlessly test **Priority 1A** (2-torsion Brauer twists in $D^b(X_4, \alpha)$ and 1-twisted semi-homogeneous bundles) and **Priority 3** (dominant Prym locus $\mathcal{P}_5 \twoheadrightarrow \mathcal{A}_4$ and Kiem–Park / Bae–Kool–Park reduced Oh–Thomas virtual cycles). We establish four sharp results:

1. **2-Torsion Brauer Twist Parity Escape — Unconditional Topological $K$-Theory No-Go for Odd $m$ (`PROVED & VERIFIED BY SYMPY / NO-GO`):**
   - While $\mathcal{E}nd(\mathcal{E}) \in D^b(X_4)$ indeed satisfies $c_2(\mathcal{E}nd(\mathcal{E})) \cdot \theta = 6m\gamma_3 \equiv 0 \pmod{2\gamma_3}$ identically (and pulling back along a minimal trivializing isogeny $f : Y_4 \to X_4$ of degree $2^k$ multiplies pushforward cycles by $2^k$), **NO nontrivial 2-torsion Brauer class $\alpha = \exp(2\pi i B^{(0,2)}) \in \mathrm{Br}(X_4)[2] \setminus \{1\}$ can support ANY object $\mathcal{E} \in D^b(X_4, \alpha)$ with $v^B(\mathcal{E}) = A\cos\theta + B_0\sin\theta$ and odd $m = A^2 + B_0^2$**.
   - **Mechanism:** Because $H^3(X_4, \mathbb{Z})$ is torsion-free, $\mathrm{Br}_{\mathrm{top}}(X_4) = 0$, and $\mathrm{ch} : K^0_{\mathrm{top}}(T^8) \xrightarrow{\sim} H^{\mathrm{even}}(T^8, \mathbb{Z})$ is an isomorphism. Thus $e^B \cdot v^B(\mathcal{E}) \in H^{\mathrm{even}}(X_4, \mathbb{Z})$ is necessary. Writing $B = \frac{1}{2}\beta$ ($\beta \in H^2(X_4, \mathbb{Z})$), degree-2 integrality forces $A = 2a$ even (hence $B_0$ odd), and degree-4 integrality forces $a\frac{\beta^2}{2} + \beta \wedge \theta \equiv 0 \pmod{2 H^4(X_4, \mathbb{Z})}$. We prove over $\mathbb{F}_2$ (via $\ker(\cup\theta) = \mathbb{F}_2\cdot[\theta]$ and uniqueness of $\gamma \in \Lambda^2(\mathbb{F}_2^8)$ from $\frac{\gamma^2}{2} \equiv \frac{\theta^2}{2} \pmod 2$) that the **only** solutions are $\beta \equiv 0, \theta \pmod 2$, both of which have $\alpha = \exp(2\pi i B^{(0,2)}) = 1$ (trivial Brauer class), collapsing back to untwisted $D^b(X_4)$ where Engel–de Gaay Fortman–Schreieder kills odd $m$.

2. **1-Twisted Semi-Homogeneous Gerbe Cancellation — Sign-Lock No-Go (`PROVED & VERIFIED BY SYMPY / NO-GO`):**
   - For **any** (twisted or untwisted) semi-homogeneous vector bundle $E_B$ on a very general PPAV $X_4$ ($\mathrm{NS}(X_4)_{\mathbb{Q}} = \mathbb{Q}\theta$), its slope is $\mu = c\theta$ with $c \in \mathbb{Q}$ and $v^B(E_B) = r e^{c\theta}$.
   - Computing $o_{e^{c\theta}}$ against $\Delta_\theta(\Lambda^2 V) = \ker(o_{\cos\theta}) \cap (\Lambda^2 V \oplus \Lambda^2 \bar{V})$ with exact signs shows that the literature-crossover ansatz had a **sign error** relative to $\cos\theta = 1 - \frac{1}{2}\theta^2 + \dots$: the true obstruction is
     $$\kappa_{E_B}(\beta, 0, \alpha_\beta) \;=\; (1 + c^2)\,\alpha_\beta \cdot \mathrm{id}_{E_B}.$$
   - Since $c \in \mathbb{Q} \subset \mathbb{R}$, we have $1 + c^2 \ge 1 > 0$, so $\kappa_{E_B}|_{\Delta_\theta(\Lambda^2 V)}$ has **full rank $6/6$** (vanishing only at the non-algebraic pure-spinor slopes $c = \pm i$). Furthermore, the **Semiregularity–Obstruction Conservation Law** $\dim\ker\sigma + \mathrm{rank}(\kappa|_{\mathfrak{m}_4}) = \mathrm{ext}^2 - 12 \ge 8Dm + 2$ holds **identically** in $D^b(X_4, \alpha)$ because $\chi_{X_4, \alpha}(\mathcal{E}, \mathcal{E}) = \int_{X_4} \mathrm{ch}(\mathcal{E}nd(\mathcal{E})) = 8Dm$ is independent of $B$ and Serre duality is unaffected by $\alpha$.

3. **Dominant Prym Realization of Even-$m$ Secant Vectors (`PROVED & VERIFIED BY SYMPY`):**
   - On **every** PPAV $(X_4, \theta) \in \mathcal{A}_4$, the smooth complete intersection surface $S := \Xi \cap \Xi_a$ ($[S] = \theta^2 = 2\gamma_2$, $K_S = 2\theta|_S$, $\chi(S, L_0|_S) = 2$) realizes $v = 2\cos\theta$ ($m = 4$) via $\mathrm{Cone}(\mathcal{O}_{X_4}^{\oplus 2} \to i_* I_{Z_4/S}(L_0))[-1]$.
   - On **every very general** PPAV $X_4 = \mathrm{Prym}(\widetilde{C}/C_5) \in \mathcal{A}_4$ (dominant Prym map $\mathcal{P}_5 \twoheadrightarrow \mathcal{A}_4$), combining $S = \Xi \cap \Xi_a$ with the Abel–Prym curve $j : \widetilde{C} \hookrightarrow X_4$ ($g(\widetilde{C}) = 9$, $[\widetilde{C}] = 2\gamma_3$, $\mathcal{L}_{\widetilde{C}} = \psi^*\theta$ of degree $8$, $\chi(\widetilde{C}, \mathcal{L}_{\widetilde{C}}) = 0$) explicitly realizes the minimal surviving even-$m$ vector **$v = \cos\theta + \sin\theta$ ($m = 2$)** via
     $$v(L_0) - v\big(i_* I_{Z_2/S}(L_0)\big) - v\big(j_* \mathcal{L}_{\widetilde{C}}\big) \;=\; (1, \theta, -\gamma_2, -\gamma_3, \gamma_4) \;=\; \cos\theta + \sin\theta,$$
     completely eliminating the Schottky obstruction $\xi_{\mathrm{Sch}}$ ($\kappa|_{T_{[X_4]}\mathcal{A}_4} = 0$).

4. **Reduced Oh–Thomas Virtual Dimension via Kiem–Park / Bae–Kool–Park Cosections (`PROVED & VERIFIED BY SYMPY / NO-GO FOR HT^2 COSECTIONS`):**
   - We compute the exact $12 \times 12$ Serre duality Gram matrix $G_B$ on $W^2 = \Lambda^2 L_+ \oplus \Lambda^2 L_-$ ($\det G_B = (64m)^6 \neq 0$, split orthogonal, maximal isotropic dimension $= 6$) and prove that $H^2(\mathcal{O}_{X_4}) = \Lambda^2 \bar{V}$ has $\det(G_{H^{0,2}}) = -A^6$ (isotropic iff $A = 0$, non-degenerate of rank $6$ if $A \neq 0$).
   - Because $K^2 = \ker(\sigma_{\mathcal{E}'})$ is the exact kernel of the **entire** $HT^2(X_4)$ semiregularity map, the maximum isotropic cosection rank obtainable from all Hodge/Hochschild cosections is $r_{\mathrm{iso}}^{\max}(HT^2) = 6$, yielding
     $$\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}}\big(\mathcal{M}_{X_4}(v)\big) \;=\; 7 - 4Dm, \qquad \mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}}\big(\overline{\mathcal{M}}_{X_4}(v)\big) \;=\; -4Dm - 1.$$
   - For $D = 1, m = 1$, $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}} = +3 > 0$, but $m = 1$ is dead on very general PPAVs. For **every** surviving even $m \ge 2$ (and every $D \ge 1$), $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}}(\mathcal{M}_{X_4}(v)) \le -1 < 0$ ($-1$ for $D=1, m=2$; $-9$ modulo $X_4 \times \hat{X}_4$). Thus $HT^2$-cosections alone **cannot** lift $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}}$ to $\ge 0$ for any surviving even $m \ge 2$.

---

## 1. 2-Torsion Brauer Twists in $D^b(X_4, \alpha)$: Parity Escape, Sign-Lock, and Conservation Law

### 1.1 Parity Escape Audit & Topological $K$-Theory No-Go (`PROVED & VERIFIED BY SYMPY / NO-GO`)

Let $(X_4, \theta)$ be a PPAV and $\alpha \in \mathrm{Br}(X_4)[2]$. Because $H^3(X_4, \mathbb{Z})$ is torsion-free, the exponential sequence $H^2(X_4, \mathbb{Z}) \to H^2(X_4, \mathcal{O}_{X_4}) \to \mathrm{Br}(X_4) \to 0$ lifts $\alpha$ to a rational $B$-field $B = \frac{1}{2}\beta$ with $\beta \in H^2(X_4, \mathbb{Z})$ and $\alpha = \exp(2\pi i B^{(0,2)})$. Note that $\alpha = 1 \iff B \in H^2(X_4, \mathbb{Z}) + \mathrm{NS}(X_4)_{\mathbb{Q}}$ (so on a very general PPAV with $\mathrm{NS}(X_4) = \mathbb{Z}\theta$, $\alpha = 1 \iff \beta \equiv 0 \text{ or } \theta \pmod{2 H^2(X_4, \mathbb{Z})}$).

1. **Untwisted $\mathcal{E}nd(\mathcal{E})$ Parity (`VERIFIED BY SYMPY`):**
   For any $\mathcal{E} \in D^b(X_4, \alpha)$ with $v^B(\mathcal{E}) = A\cos\theta + B_0\sin\theta$, the internal endomorphism complex $\mathcal{E}nd(\mathcal{E}) = \mathcal{E} \otimes^L \mathcal{E}^\vee \in D^b(X_4)$ is untwisted with Chern character
   $$\mathrm{ch}\big(\mathcal{E}nd(\mathcal{E})\big) = v^B(\mathcal{E}) \cdot v^B(\mathcal{E})^\vee = A^2 \cos^2\theta - B_0^2\sin^2\theta = (A^2,\; 0,\; -2m\gamma_2,\; 0,\; 8m\gamma_4),$$
   where $m := A^2 + B_0^2$. Since $c_1(\mathcal{E}nd(\mathcal{E})) = 0$, we obtain $c_2(\mathcal{E}nd(\mathcal{E})) = 2m\gamma_2$ and
   $$c_2\big(\mathcal{E}nd(\mathcal{E})\big) \cdot \theta \;=\; 6m\gamma_3 \;\equiv\; 0 \pmod{2\gamma_3} \qquad (\forall\, A, B_0 \in \mathbb{Z}).$$
   Likewise, pulling back along a minimal trivializing isogeny $f : Y_4 \to X_4$ of degree $2^k$ ($k \ge 1$) produces an untwisted object $f^*\mathcal{E} \in D^b(Y_4)$ whose pushforward 1-cycle $f_*(c_2(f^*\mathcal{E}) \cdot f^*\theta)$ is automatically divisible by $\deg(f) = 2^k$ (hence even). Thus $\mathcal{E}nd$ and isogeny pushforwards do not trigger the Engel–de Gaay Fortman–Schreieder parity wall.

2. **Theorem 1 (Topological $K$-Theory No-Go for Odd $m$ in $D^b(X_4, \alpha)$) (`PROVED & VERIFIED BY SYMPY / NO-GO`):**
   *Let $(X_4, \theta)$ be a PPAV and $\alpha = \exp(2\pi i B^{(0,2)}) \in \mathrm{Br}(X_4)[2]$ with $B = \frac{1}{2}\beta$, $\beta \in H^2(X_4, \mathbb{Z})$. If there exists $\mathcal{E} \in D^b(X_4, \alpha)$ with $v^B(\mathcal{E}) = A\cos\theta + B_0\sin\theta$ and $m = A^2 + B_0^2$ **odd**, then $\beta \equiv 0 \text{ or } \theta \pmod{2 H^2(X_4, \mathbb{Z})}$, and hence **$\alpha = 1 \in \mathrm{Br}(X_4)$ is the trivial Brauer class**.*

   **Proof:**
   - Since $H^3(X_4, \mathbb{Z})_{\mathrm{tors}} = 0$, the topological Brauer group $\mathrm{Br}_{\mathrm{top}}(X_4)$ vanishes, so a $C^\infty$ trivialization of $\alpha$ corresponding to $B$ maps $\mathcal{E}$ to a topological $K$-theory class $\mathcal{E}_{\mathrm{top}} \in K^0_{\mathrm{top}}(X_4)$ with $\mathrm{ch}(\mathcal{E}_{\mathrm{top}}) = e^B \cdot v^B(\mathcal{E})$. Because $X_4 \cong T^8$, $\mathrm{ch} : K^0_{\mathrm{top}}(X_4) \xrightarrow{\sim} H^{\mathrm{even}}(X_4, \mathbb{Z})$ is an isomorphism, forcing $e^B \cdot v^B(\mathcal{E}) \in H^{\mathrm{even}}(X_4, \mathbb{Z})$.
   - **Degree 0 & 2:** $A = \mathrm{rk}(\mathcal{E}) \in \mathbb{Z}$, and $\mathrm{ch}_1(\mathcal{E}_{\mathrm{top}}) = \frac{A}{2}\beta + B_0\theta \in H^2(X_4, \mathbb{Z})$. If $\beta \notin 2H^2(X_4, \mathbb{Z})$, then $\det(\mathcal{E})$ being $\alpha^A$-twisted (or degree-2 integrality) forces $A = 2a$ to be **even**, and consequently $B_0 \in \mathbb{Z}$ must be **odd** (since $m = 4a^2 + B_0^2$ is odd).
   - **Degree 4:** Expanding $\mathrm{ch}_2(\mathcal{E}_{\mathrm{top}}) = 2a\frac{B^2}{2} + B_0(B \wedge \theta) - 2a\gamma_2 \in H^4(X_4, \mathbb{Z})$ gives
     $$a\,\frac{\beta^2}{2} + \beta \wedge \theta \;\equiv\; 0 \pmod{2 H^4(X_4, \mathbb{Z})}.$$
     - **Case $a$ even** (including $v^B = \sin\theta$, $A = 0, B_0 = 1$): $\beta \wedge \theta \equiv 0 \pmod 2$. Over $\mathbb{F}_2$, SymPy verifies $\mathrm{rank}(\cup\theta : \Lambda^2(\mathbb{F}_2^8) \to \Lambda^4(\mathbb{F}_2^8)) = 27/28$ with unique nonzero kernel vector $\theta \bmod 2$. Hence $\beta \equiv 0$ or $\theta \pmod 2$, giving $\alpha = 1$.
     - **Case $a$ odd** (e.g. $v^B = 2\cos\theta + \sin\theta$, $m = 5$): Setting $\gamma := \beta + \theta \in \Lambda^2(\mathbb{F}_2^8)$, we have $\frac{\gamma^2}{2} = \frac{\beta^2}{2} + \beta \wedge \theta + \frac{\theta^2}{2} \equiv \frac{\theta^2}{2} \pmod 2$. For every $v \in \mathbb{F}_2^8 \setminus \{0\}$, the identity $\iota_v(\frac{\omega^2}{2}) \equiv (\iota_v \omega) \wedge \omega \pmod 2$ holds for all alternating 2-forms $\omega$ over $\mathbb{F}_2$. Hence $(\iota_v \gamma) \wedge \iota_v(\frac{\theta^2}{2}) = (\iota_v \gamma) \wedge (\iota_v \gamma) \wedge \gamma = 0$. SymPy verifies that $\mathrm{ann}_{(\mathbb{F}_2^8)^*}(\iota_{e_0}(\frac{\theta^2}{2})) = \mathbb{F}_2 \cdot (\iota_{e_0}\theta)$ is 1-dimensional; by $\mathrm{Sp}(8, \mathbb{F}_2)$-transitivity on $\mathbb{F}_2^8 \setminus \{0\}$, $\iota_v \gamma \in \mathbb{F}_2 \cdot (\iota_v \theta)$ for every $v \neq 0$. Since $\iota_v(\frac{\gamma^2}{2}) = \iota_v(\frac{\theta^2}{2}) \neq 0$, we must have $\iota_v \gamma = \iota_v \theta$ for all $v$, forcing $\gamma = \theta \in \Lambda^2(\mathbb{F}_2^8)$, i.e. $\beta \equiv 0 \pmod 2$ and $\alpha = 1$. $\blacksquare$

   **Conclusion:** 2-torsion Brauer twisting **cannot** escape the Engel–de Gaay Fortman–Schreieder parity wall for ANY odd $m = A^2 + B_0^2$.

---

### 1.2 Exact Computation of $\kappa_{E_B}(\beta, 0, \alpha_\beta)$ on $\Delta_\theta(\Lambda^2 V)$ (`PROVED & VERIFIED BY SYMPY / NO-GO`)

In the exact exterior algebra conventions of `work/r8_e_schottky_and_linfty.py` ($\theta = \sum_{i=0}^3 dz_i \wedge d\bar{z}_i$, $\beta_{ij} = \iota_{\partial_j}\iota_{\partial_i}$, $\alpha_{ij} = (d\bar{z}_i \wedge d\bar{z}_j)\wedge$), SymPy verifies:
1. On $v = \cos\theta = 1 - \frac{\theta^2}{2} + \frac{\theta^4}{24}$, the coupled Poisson+gerbe subspace $\Delta_\theta(\Lambda^2 V) \subset \mathfrak{m}_4 = \ker(o_{\cos\theta})$ is spanned by
   $$\eta_{ij} := \beta_{ij} - \alpha_{ij} \qquad (0 \le i < j \le 3),$$
   corresponding to the degree-$(0,2)$ cancellation $\alpha_\beta - \frac{1}{2}\beta \lrcorner (\theta \wedge \theta) = 0$ (where the minus sign comes directly from the $-\frac{1}{2}\theta^2$ term in $\cos\theta$).
2. For **any** 1-twisted (or untwisted) semi-homogeneous vector bundle $E_B \in D^b(X_4, \alpha)$ on a very general PPAV $X_4$ ($\mathrm{NS}(X_4)_{\mathbb{Q}} = \mathbb{Q}\theta$), its twisted Mukai vector is $v^B(E_B) = r e^{c\theta} = r(1 + c\theta + \frac{c^2}{2}\theta^2 + \dots)$ for a **rational** slope $c \in \mathbb{Q}$, and its obstruction $\kappa_{E_B}(\eta) \in H^2(\mathcal{O}_{X_4}) \cdot \mathrm{id}_{E_B}$ is the degree-$(0,2)$ component of $o_{e^{c\theta}}(\eta)$.
3. Evaluating $o_{e^{c\theta}}(\eta_{ij})$ in SymPy yields the exact $(0,2)$-component:
   $$\kappa_{E_B}(\eta_{ij}) \;=\; -(1 + c^2)\, d\bar{z}_i \wedge d\bar{z}_j \cdot \mathrm{id}_{E_B} \quad \Longleftrightarrow \quad \kappa_{E_B}(\beta, 0, \alpha_\beta) \;=\; (1 + c^2)\,\alpha_\beta \cdot \mathrm{id}_{E_B}.$$

**Theorem 2 (Gerbe Obstruction Sign-Lock) (`PROVED & VERIFIED BY SYMPY / NO-GO`):**
*On a very general PPAV $X_4$, for every 1-twisted or untwisted semi-homogeneous bundle $E_B$ with slope $\mu = c\theta$ ($c \in \mathbb{Q}$), we have $1 + c^2 \ge 1 > 0$, so $\kappa_{E_B}|_{\Delta_\theta(\Lambda^2 V)}$ has **full rank $6/6$** and vanishes **only** at the non-algebraic pure-spinor slopes $c = \pm i$. Replacing $\mathcal{O}_{X_4}$ ($c = 0$) by $E_B$ ($c \in \mathbb{Q}$) strictly **increases** the factor $(1 + c^2) \ge 1$ and cannot cancel any direction of $\Delta_\theta(\Lambda^2 V)$.*

---

### 1.3 Semiregularity–Obstruction Conservation Law in $D^b(X_4, \alpha)$ (`PROVED & VERIFIED BY SYMPY`)

For any simple object $\mathcal{E} \in D^b(X_4, \alpha)$ with $v^B(\mathcal{E}) = A\cos\theta + B_0\sin\theta$:
1. Serre duality $\mathrm{Ext}^k_{X_4, \alpha}(\mathcal{E}, \mathcal{E}) \cong \mathrm{Ext}^{4-k}_{X_4, \alpha}(\mathcal{E}, \mathcal{E})^\vee$ is unaffected by $\alpha \in \mathrm{Br}(X_4)$ (Căldăraru), and $HH^2(X_4, \alpha) \cong HT^2(X_4)$ ($\dim = 28$).
2. The twisted Mukai pairing is **strictly independent of $B$**:
   $$\chi_{X_4, \alpha}(\mathcal{E}, \mathcal{E}) = \int_{X_4} \mathrm{ch}(\mathcal{E}nd(\mathcal{E})) = \int_{X_4} v^B(\mathcal{E}) \cdot v^B(\mathcal{E})^\vee = 8Dm.$$
3. Since $\mathrm{rank}(o_{v^B}) = 12$ and $\Phi^1 : V \oplus \bar{V} \hookrightarrow \mathrm{Ext}^1_{X_4, \alpha}(\mathcal{E}, \mathcal{E})$ remains injective ($\mathrm{ext}^1 \ge 8$), the exact Round 7 Conservation Law holds verbatim in $D^b(X_4, \alpha)$:
   $$\dim\ker(\sigma_{\mathcal{E}}) + \mathrm{rank}\big(\kappa_{\mathcal{E}}|_{\mathfrak{m}_4}\big) \;=\; \mathrm{ext}^2_{X_4, \alpha}(\mathcal{E}, \mathcal{E}) - 12 \;\ge\; 8Dm + 2.$$

---

## 2. Dominant Prym Realizations ($\mathcal{P}_5 \twoheadrightarrow \mathcal{A}_4$) & Reduced Oh–Thomas Virtual Dimensions

### 2.1 Explicit Even-$m$ Objects on Very General PPAVs (`PROVED & VERIFIED BY SYMPY`)

Abandoning odd $m$, we construct explicit objects realizing the two smallest surviving even-$m$ Mukai vectors on **very general** PPAVs $(X_4, \theta) \in \mathcal{A}_4$, completely eliminating the Schottky obstruction $\xi_{\mathrm{Sch}}$:

1. **Complete Intersection Surface $S := \Xi \cap \Xi_a \subset X_4$ (Exists on ALL PPAVs in $\mathcal{A}_4$):**
   For a general PPAV $(X_4, \theta)$ (where $\Xi$ is smooth) and general $a \in X_4 \setminus \{0\}$, let $L_0 = \mathcal{O}(\Xi)$, $L_a = \mathcal{O}(\Xi_a) = L_0 \otimes P_a$ ($P_a \in \mathrm{Pic}^0(X_4) \setminus \{0\}$), and $i : S = \Xi \cap \Xi_a \hookrightarrow X_4$. Then $[S] = \theta^2 = 2\gamma_2$, $K_S = 2\theta|_S$, and tensoring the Koszul resolution by $L_0$ gives
   $$0 \to L_a^{-1} \to \mathcal{O}_{X_4} \oplus P_a^{-1} \to L_0 \to i_*(L_0|_S) \to 0.$$
   Since $H^*(X_4, P_a^{-1}) = 0$, we obtain $h^*(S, L_0|_S) = (4, 6, 4)$, $\chi(S, L_0|_S) = 2$, and
   $$\mathrm{ch}\big(i_* L_0|_S\big) \;=\; (0,\; 0,\; 2\gamma_2,\; 0,\; 2\gamma_4).$$
   - **Realization of $v = 2\cos\theta$ ($m = 4$) on EVERY PPAV $X_4 \in \mathcal{A}_4$:** Choosing a length-$4$ subscheme $Z_4 \subset S$ gives $\mathrm{ch}(i_* I_{Z_4/S}(L_0)) = (0, 0, 2\gamma_2, 0, -2\gamma_4)$, so $\mathrm{Cone}(\mathcal{O}_{X_4}^{\oplus 2} \to i_* I_{Z_4/S}(L_0))[-1]$ has Mukai vector **$2\cos\theta = (2, 0, -2\gamma_2, 0, 2\gamma_4)$**.

2. **Realization of $v = \cos\theta + \sin\theta$ ($m = 2$) on the Dominant Prym Locus $\mathcal{P}_5 \twoheadrightarrow \mathcal{A}_4$:**
   Every very general PPAV $X_4 \in \mathcal{A}_4$ is a Prym variety $X_4 = \mathrm{Prym}(\widetilde{C}/C_5)$ of an étale double cover $\widetilde{C} \to C_5$ ($g(C_5) = 5$, $g(\widetilde{C}) = 9$). The Abel–Prym embedding $j : \widetilde{C} \hookrightarrow X_4$ has class $[\widetilde{C}] = 2\gamma_3$ and $\deg(\psi^*\theta) = \theta \cdot 2\gamma_3 = 8$ (a theta characteristic on $\widetilde{C}$, since $2 \cdot 8 = 16 = 2g(\widetilde{C}) - 2$). Taking $\mathcal{L}_{\widetilde{C}} := \psi^*\theta$ gives $\chi(\widetilde{C}, \mathcal{L}_{\widetilde{C}}) = 8 + 1 - 9 = 0$, so $\mathrm{ch}(j_* \mathcal{L}_{\widetilde{C}}) = (0, 0, 0, 2\gamma_3, 0)$. Choosing a length-$2$ subscheme $Z_2 \subset S$ gives $\mathrm{ch}(i_* I_{Z_2/S}(L_0)) = (0, 0, 2\gamma_2, 0, 0)$, and hence:
   $$v(L_0) - v\big(i_* I_{Z_2/S}(L_0)\big) - v\big(j_* \mathcal{L}_{\widetilde{C}}\big) \;=\; (1,\; \theta,\; -\gamma_2,\; -\gamma_3,\; \gamma_4) \;=\; \cos\theta + \sin\theta \qquad (m = 2).$$
   Because $\mathcal{P}_5 \twoheadrightarrow \mathcal{A}_4$ is dominant, every first-order deformation in $T_{[X_4]} \mathcal{A}_4 = \mathrm{Sym}^2(V)$ lifts to a deformation of $(C_5, \eta, S, Z_2, \mathcal{L}_{\widetilde{C}})$, so **$\kappa|_{T_{[X_4]}\mathcal{A}_4} = 0$** (zero Schottky obstruction!). Furthermore, by Lefschetz Hyperplane on $S = \Xi \cap \Xi_a$, $H^2(X_4, \mathcal{O}_{X_4}) \hookrightarrow H^2(S, \mathcal{O}_S)$ is injective, so the dual map $\phi^* : \mathrm{Ext}^2(i_*\mathcal{O}_S, \mathcal{O}_{X_4}) \twoheadrightarrow H^2(X_4, \mathcal{O}_{X_4})$ is surjective; thus the simple naturality argument $a_* \circ \kappa$ from Round 8 Theorem 2 does **not** automatically kill $\Delta_\theta(\Lambda^2 V)$ here (`OPEN` whether a simple stable representative at $m = 2$ has $\kappa|_{\Delta_\theta} = 0$).

---

### 2.2 Exact Serre Quadratic Form on $W^2$ & Reduced Oh–Thomas Virtual Dimension (`PROVED & VERIFIED BY SYMPY / NO-GO FOR HT^2 COSECTIONS`)

Let $\mathcal{E}' \in D^b(X_4)$ be any simple object with $v(\mathcal{E}') = A\cos\theta + B_0\sin\theta$ and $\kappa_{\mathcal{E}'}|_{\mathfrak{m}_4} = 0$.
In $HT^*(X_4) = \Lambda^*(V \oplus \bar{V})$, SymPy verifies that the two pure-spinor annihilator 4-planes are
$$L_+ = \mathrm{span}\{v_k - i\bar{v}_k\}_{k=0}^3 \quad (\text{annihilates } e^{+i\theta}), \qquad L_- = \mathrm{span}\{v_k + i\bar{v}_k\}_{k=0}^3 \quad (\text{annihilates } e^{-i\theta}),$$
with $R^* = \Lambda^*(V \oplus \bar{V})/\langle\mathfrak{m}_4\rangle \cong \Lambda^*(L_+) \times_{\mathbb{C}} \Lambda^*(L_-)$ and $\mathrm{Ext}^2(\mathcal{E}', \mathcal{E}') = W^2 \oplus_\perp K^2$, where $W^2 = \Lambda^2 L_+ \oplus \Lambda^2 L_-$ ($\dim = 12$) and $K^2 = \ker(\sigma_{\mathcal{E}'})$ ($\dim = 2d + 8Dm + 2$, $d = \mathrm{ext}^1 - 8 \ge 0$).

1. **Exact $12 \times 12$ Serre Gram Matrix on $W^2$ (`VERIFIED BY SYMPY`):**
   Evaluating the trace map $\Phi^4 : R^4 = \Lambda^4 L_+ \oplus \Lambda^4 L_- \to \mathrm{Ext}^4(\mathcal{E}', \mathcal{E}') \cong \mathbb{C}$ gives $\mathrm{tr}(\mathrm{vol}_+) = 8(A + iB_0)$ and $\mathrm{tr}(\mathrm{vol}_-) = 8(A - iB_0)$ (verified against $\mathrm{tr}(\bar{v}_0\wedge\bar{v}_1\wedge\bar{v}_2\wedge\bar{v}_3 \cdot \mathrm{id}) = \frac{1}{16}(\mathrm{tr}(\mathrm{vol}_+) + \mathrm{tr}(\mathrm{vol}_-)) = A$). The $12 \times 12$ Gram matrix $G_B$ of the Serre duality quadratic form $B(x, y) = \mathrm{tr}(x \cup y)$ on $W^2 = \Lambda^2 L_+ \oplus_\perp \Lambda^2 L_-$ is block-diagonal ($6 \oplus 6$) with
   $$\det(G_B) \;=\; (64m)^6 \;\neq\; 0 \qquad (\forall\, m = A^2 + B_0^2 \ge 1),$$
   so $W^2$ is split orthogonal of rank $12$ with **maximal isotropic subspace dimension $r_{\mathrm{iso}} = 6$**.
2. **Isotropy Test on $H^2(\mathcal{O}_{X_4}) = \Lambda^2 \bar{V} \subset W^2$ (`VERIFIED BY SYMPY`):**
   Embedding $\Lambda^2 \bar{V} \hookrightarrow W^2$ via $\bar{v}_i \wedge \bar{v}_j \equiv -\frac{1}{4}(e^+_i \wedge e^+_j + e^-_i \wedge e^-_j) \pmod{\mathfrak{m}_4}$ gives the $6 \times 6$ restricted Gram matrix $G_{H^{0,2}}$ with
   $$\det(G_{H^{0,2}}) \;=\; -A^6.$$
   Thus $H^2(\mathcal{O}_{X_4}) \cdot \mathrm{id}$ is isotropic **if and only if** rank $A = 0$, and non-degenerate of rank $6$ whenever $A \neq 0$.
3. **Exact Reduced Oh–Thomas Virtual Dimensions (`PROVED & VERIFIED BY SYMPY`):**
   By Kiem–Park (`arXiv:2012.13167`) and Bae–Kool–Park (`arXiv:2208.09474`), an isotropic cosection $\mathrm{Ext}^2 \twoheadrightarrow \mathcal{O}^{\oplus r_{\mathrm{iso}}}$ raises the Oh–Thomas complex virtual dimension by $+r_{\mathrm{iso}}$. Because $K^2 = \ker(\sigma_{\mathcal{E}'})$ is the exact kernel of the **entire** $HT^2(X_4)$ semiregularity map, **no** Hodge/Hochschild cosection from $HT^2(X_4)$ can be nonzero on $K^2$. Hence the maximal $HT^2$-isotropic cosection rank is $r_{\mathrm{iso}}^{\max}(HT^2) = 6$ (a Lagrangian subspace of $W^2$), yielding:
   $$\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}}\big(\mathcal{M}_{X_4}(v)\big) \;=\; (1 - 4Dm) + 6 \;=\; 7 - 4Dm, \qquad \mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}}\big(\overline{\mathcal{M}}_{X_4}(v)\big) \;=\; (7 - 4Dm) - 8 \;=\; -4Dm - 1,$$
   where $\overline{\mathcal{M}}_{X_4}(v) := \mathcal{M}_{X_4}(v)/(X_4 \times \hat{X}_4)$ quotients by the free 8-dimensional translation+Picard orbit.

   | $(D, m)$ | Mukai Vector / Status | Naive $\mathrm{vdim}_{\mathbb{C}} = 1 - 4Dm$ | Reduced $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}}(\mathcal{M}_{X_4})$ | Quotient $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}}(\overline{\mathcal{M}}_{X_4})$ |
   |:---:|:---|:---:|:---:|:---:|
   | $(1, 1)$ | $\cos\theta, \sin\theta$ (**NO-GO** on very general PPAV) | $-3$ | **$+3$** | $-5$ |
   | $(1, 2)$ | $\cos\theta + \sin\theta$ (smallest surviving even $m$) | $-7$ | **$-1$** | **$-9$** |
   | $(1, 4)$ | $2\cos\theta$ (realized on all PPAVs) | $-15$ | $-9$ | $-17$ |
   | $(2, 1)$ | Non-principal $(1,1,1,2)$, $m=1$ | $-7$ | $-1$ | $-9$ |
   | $(2, 2)$ | Non-principal $(1,1,1,2)$, $m=2$ | $-15$ | $-9$ | $-17$ |

   **Verdict:** For **every** surviving even $m \ge 2$ on a very general PPAV (and every non-principal polarization $D \ge 2$), $HT^2$-cosection localization leaves $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}}(\mathcal{M}_{X_4}(v)) \le -1 < 0$ (missing non-negativity at $D=1, m=2$ by $1$, and by $9$ modulo $X_4 \times \hat{X}_4$). Applying the Bae–Kool–Park variational Hodge theorem at $m = 2$ would require an **extra non-$HT^2$ isotropic cosection inside $K^2 = \ker(\sigma)$** of rank $\ge 1$ (or $\ge 9$ on $\overline{\mathcal{M}}_{X_4}$), which remains `OPEN`.

---

### 2.3 Sanity Check on `hexagon:2612.00468v1` ($\mathcal{A}_4(\zeta_3) \setminus \mathcal{J}_4$) (`OPEN / UNVERIFIED HEURISTIC`)

- The 4-dimensional ball-quotient locus $\mathcal{A}_4(\zeta_3) \subset \mathcal{A}_4$ consists of PPAVs with an order-3 automorphism $\rho^2 + \rho + 1 = 0$ of signature $(2, 2)$ on $H^{1,0}(X_4)$ (note: cyclic triple covers $y^3 = f_6(x)$ have signature $(3, 1)$, whereas signature $(2, 2)$ curves $y^3 = \prod_{i=1}^3(x-a_i)\prod_{j=1}^3(x-b_j)^2$ form a 3-dimensional divisor $\mathcal{J}_4 \cap \mathcal{A}_4(\zeta_3) \subset \mathcal{A}_4(\zeta_3)$, so $\xi_{\mathrm{Sch}}$ is tangent to $\mathcal{A}_4(\zeta_3)$).
- Whether $\gamma_3 = \theta^3/6$ is algebraic on $\mathcal{A}_4(\zeta_3) \setminus \mathcal{J}_4$ is **not** independently verified here (`hexagon:2612.00468v1` is an unrefereed preprint and must remain tagged `OPEN / UNVERIFIED HEURISTIC`). Moreover, $\mathcal{A}_4(\zeta_3)$ is already a special 4-dimensional Weil-type locus with $K = \mathbb{Q}(\sqrt{-3})$ whose Weil classes are known by Schoen (1988), so even a positive resolution on $\mathcal{A}_4(\zeta_3)$ would **not** unblock Markman's $A_4 \to A_8$ program for very general PPAVs in $\mathcal{A}_4$.
