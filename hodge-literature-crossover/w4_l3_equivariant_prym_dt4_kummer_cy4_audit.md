# Wave 4 Slot L3 Deep Audit Report: $[-1]$-Equivariant Prym DT4, Lefschetz Fixed-Point $\mathrm{Tr}_{[-1]^*}$ No-Go Theorem, Terminal Kummer Fourfold $X_4/\pm 1$ & Shifted-Symplectic Obstructions

**Audit Target:** Wave 3 Slot L3 Proposal 1 (`w3_l3_prym_m2_bridgeland_modular_dt4.md`) — which proposed escaping `r10_a2`'s $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}} = -1$ barrier for the minimal surviving Prym $m=2$ Mukai vector $v = \cos\theta + \sin\theta$ on very general $X_4 = \mathrm{Prym}(\widetilde{C}/C_5) \in \mathcal{A}_4$ via $[-1]$-equivariant DT4 and a crepant Kummer CY4 resolution $\widetilde{X_4/\pm 1}$.

**Headline Verdict:** **KILLED BY THREE INDEPENDENT MATHEMATICAL OBSTRUCTIONS.**
1. **Universal Parity No-Go Theorem for Odd-Rank $[-1]$-Equivariant Complexes:** On $X_4$, $|X_4[2]| = 2^8 = \mathbf{256}$ (correcting `w3_l3`'s typo of $16$). For **any** $[-1]$-equivariant complex $\mathcal{E} \in D^b_{[-1]}(X_4)$ of odd rank (including **every** realization of $v = \cos\theta + \sin\theta$, which has $\mathrm{rk} = 1$), the local derived Lefschetz trace satisfies $\tau_p(\mathcal{E}) \equiv \mathrm{rk}(\mathcal{E}) \equiv 1 \pmod 2$ at all $256$ fixed points, forcing
   $$\mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E}) = \frac{1}{16}\sum_{p \in X_4[2]} \tau_p(\mathcal{E})^2 \ge \frac{256}{16} = \mathbf{16}, \qquad \Delta\mathrm{vdim} = \frac{1}{4}\big(\chi(\mathcal{E}, \mathcal{E}) - \mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E})\big) \le \mathbf{0}.$$
   For $\mathcal{E}_{\mathrm{Prym}}$ explicitly, $\#(S \cap X_4[2]) = \mathbf{56}$ (for *every* $a \in X_4[2] \setminus \{0\}$) and $j(\widetilde{C}) \cap X_4[2] = \emptyset$, yielding $\mathrm{Tr}_{[-1]^*}(\mathcal{E}_{\mathrm{Prym}}, \mathcal{E}_{\mathrm{Prym}}) = \mathbf{44}$ (canonical linearization $\sigma_S = +1$) or $\mathbf{100}$ ($\sigma_S = -1$), which **worsens** $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}}$ from $-1$ to **$-8$** (or **$-22$**).
2. **No Crepant Resolution & No BKR Equivalence for $X_4/\pm 1$:** Each of the $256$ isolated $\frac{1}{2}(1,1,1,1)$ singularities has Reid–Tai age $\mathrm{age}(-I_4) = \frac{1}{2}+\frac{1}{2}+\frac{1}{2}+\frac{1}{2} = \mathbf{2} > 1$ (discrepancy $+1$), so $X_4/\pm 1$ is **terminal** and admits **no crepant resolution**. The blowup $\widetilde{X_4/\pm 1}$ is **not Calabi–Yau** ($K_{\widetilde{X_4/\pm 1}} = \sum_{p \in X_4[2]} E_p$), BKR equivalence $D^b_{[-1]}(X_4) \simeq D^b(\widetilde{X_4/\pm 1})$ **fails**, and Cao–Kool–Monavari (`arXiv:2301.11629`) explicitly **excludes** quotients with $\mathrm{age}(g) > 1$.
3. **Semiregularity–Obstruction Conservation Law Unchanged & Cosection Audit:** Because $\mathrm{age}(-I_4) = 2$, the twisted sectors of the smooth CY4 Deligne–Mumford stack $[X_4/\pm 1]$ sit in $H^{2,2}_{\mathrm{CR}} \leftrightarrow HH^4$, giving $HH^2([X_4/\pm 1]) = HT^2(X_4)^+ = HT^2(X_4)$ with **zero** twisted deformations. Moreover, for $\mathrm{rk}(\mathcal{E}) = 1 \neq 0$, $H^2(\mathcal{O}_{X_4}) \cdot \mathrm{id}_{\mathcal{E}} \subset \mathrm{Ext}^2(\mathcal{E}, \mathcal{E})$ is **non-degenerate** of rank $6$ (maximal isotropic rank $3$, not $6$); achieving a $+6$ lift requires the full $12$-dimensional $HT^2(X_4)/\mathfrak{gl}_4$ obstruction quotient.

---

## 1. Exact Lefschetz Fixed-Point Computation of $\mathrm{Tr}_{[-1]^*}(\mathrm{Ext}^*(\mathcal{E}, \mathcal{E}))$

### 1.1 General Formula and Universal Odd-Rank Parity No-Go Theorem

Let $X_4$ be a principally polarized abelian fourfold and $g = [-1]: X_4 \to X_4$.
- The fixed locus is $X_4^g = X_4[2] \cong (\mathbb{Z}/2\mathbb{Z})^8$, consisting of **$2^8 = 256$ isolated points**.
- At every $p \in X_4[2]$, $g^*$ acts as $-I_4$ on $T_p^* X_4$, so the Lefschetz denominator is
  $$\det\big(1 - g^* \mid T_p^* X_4\big) = (1 - (-1))^4 = 2^4 = 16.$$
- For any $g$-equivariant perfect complex $\mathcal{E} \in D^b_g(X_4)$, define its equivariant Euler characteristic and local derived Lefschetz traces at $p \in X_4[2]$ by:
  $$\mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E}) := \sum_{k=0}^4 (-1)^k \mathrm{Tr}\big(g^* \mid \mathrm{Ext}^k_{X_4}(\mathcal{E}, \mathcal{E})\big), \qquad \tau_p(\mathcal{E}) := \sum_{j \in \mathbb{Z}} (-1)^j \mathrm{tr}\big(g \mid H^j(\mathbf{L}i_p^* \mathcal{E})\big) \in \mathbb{Z}.$$
- By the equivariant Hirzebruch–Riemann–Roch / Atiyah–Bott / Thomason Lefschetz fixed-point theorem on the isolated fixed locus $X_4[2]$ (and using $\tau_p(\mathcal{E}^\vee) = \tau_p(\mathcal{E})$ since $g^2 = \mathrm{id}$ has eigenvalues $\pm 1$):
  $$\mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E}) = \sum_{p \in X_4[2]} \frac{\tau_p(\mathcal{E}^\vee)\,\tau_p(\mathcal{E})}{\det(1 - g^* \mid T_p^* X_4)} = \frac{1}{16} \sum_{p \in X_4[2]} \tau_p(\mathcal{E})^2 \ge 0.$$

**Sanity checks of the formula:**
1. **Structure sheaf $\mathcal{O}_{X_4}$:** $\tau_p(\mathcal{O}_{X_4}) = 1$ for all $256$ points $\implies \frac{256}{16} = 16$, matching $\sum_{k=0}^4 (-1)^k (-1)^k \binom{4}{k} = 16$.
2. **Skyscraper sheaf $\mathcal{O}_p$ at $p \in X_4[2]$:** $\mathbf{L}i_p^*\mathcal{O}_p \simeq \bigwedge^\bullet T_p^* X_4[\bullet]$, where $g$ acts as $(-1)^j$ in degree $-j$, so $\tau_p(\mathcal{O}_p) = \sum_{j=0}^4 (-1)^j (-1)^j \binom{4}{j} = 2^4 = 16$ $\implies \frac{16^2}{16} = 16$, matching $\sum_{k=0}^4 (-1)^k (-1)^k \binom{4}{k} = 16$.
3. **Smooth $[-1]$-invariant subvariety $Z \subset X_4$ of codimension $c$ passing through $p \in X_4[2]$:** $\mathbf{L}i_p^*(\mathcal{O}_Z) \simeq \bigwedge^\bullet N_{Z/X_4, p}^\vee[\bullet]$, giving
   $$\tau_p(i_{Z*}\mathcal{O}_Z) = \sum_{j=0}^c (-1)^j (-1)^j \binom{c}{j} = 2^c.$$

**Theorem 1 (Universal Odd-Rank Parity No-Go Theorem for $[-1]$-Equivariant DT4 on $X_4$):**
For **any** $[-1]$-equivariant perfect complex $\mathcal{E} \in D^b_{[-1]}(X_4)$:
1. At every $p \in X_4[2]$, each cohomology space $H^j(\mathbf{L}i_p^*\mathcal{E}) = W_j^+ \oplus W_j^-$ satisfies $\mathrm{tr}(g \mid W_j) = \dim W_j^+ - \dim W_j^- \equiv \dim W_j \pmod 2$. Hence
   $$\tau_p(\mathcal{E}) \equiv \sum_{j \in \mathbb{Z}} (-1)^j \dim H^j(\mathbf{L}i_p^*\mathcal{E}) = \mathrm{rk}(\mathcal{E}) \pmod 2 \qquad \forall p \in X_4[2].$$
2. Consequently, whenever $\mathrm{rk}(\mathcal{E})$ is **odd** (in particular, for **any** realization of $v = \cos\theta + \sin\theta$, where $\mathrm{rk} = 1$), $|\tau_p(\mathcal{E})| \ge 1$ at all $256$ fixed points, forcing:
   $$\mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E}) = \frac{1}{16}\sum_{p \in X_4[2]} \tau_p(\mathcal{E})^2 \ge \frac{256 \cdot 1^2}{16} = \mathbf{16}.$$
3. Because $\chi_+(\mathcal{E}, \mathcal{E}) = \frac{1}{2}\big(\chi(\mathcal{E}, \mathcal{E}) + \mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E})\big)$ and $[-1]^*$ acts as $+1$ on both $\Omega_{X_4}$ and all of $HT^2(X_4)$, the virtual dimension shift from passing to $[-1]$-equivariant moduli is:
   $$\Delta\mathrm{vdim} := \mathrm{vdim}_{\mathbb{C}}\big(\mathcal{M}^{[-1]}_{X_4}(v)\big) - \mathrm{vdim}_{\mathbb{C}}\big(\mathcal{M}_{X_4}(v)\big) = \frac{1}{4}\Big(\chi(\mathcal{E}, \mathcal{E}) - \mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E})\Big).$$
   For $v = \cos\theta + \sin\theta$ ($\chi(v,v) = 16$, $\mathrm{rk}(v) = 1$), this gives **unconditionally**:
   $$\Delta\mathrm{vdim} = \frac{1}{4}\big(16 - \mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E})\big) \le \mathbf{0}, \qquad \mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}, HT^2}\big(\mathcal{M}^{[-1]}_{X_4}(v)\big) = 3 - \frac{1}{4}\mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E}) \le \mathbf{-1}.$$
   Twisting the $[-1]$-linearization of $\mathcal{E}$ by the sign character $\chi_-$ flips $\tau_p(\mathcal{E}) \mapsto -\tau_p(\mathcal{E})$ and leaves $\tau_p(\mathcal{E})^2$ invariant. Furthermore, any $[-1]$-equivariant derived autoequivalence (such as $\Phi_{\mathcal{P}} \circ (\otimes L_0)$, which maps $v$ to an even-rank vector of rank $-4$) preserves $\mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E})$ identically and therefore cannot escape the bound $\mathrm{Tr}_{[-1]^*} \ge 16$. Finally, within $\mathrm{span}_{\mathbb{Z}}(\cos\theta, \sin\theta)$, $\chi(a\cos\theta + b\sin\theta) = 8(a^2+b^2) = 16$ has **only** odd-rank integer solutions $a = \pm 1, b = \pm 1$.

---

### 1.2 Explicit Evaluation of $\mathrm{Tr}_{[-1]^*}(\mathcal{E}_{\mathrm{Prym}}, \mathcal{E}_{\mathrm{Prym}})$ Building Block by Building Block

Let $X_4 = \mathrm{Prym}(\widetilde{C}/C_5)$ be a very general PPAV (no vanishing even thetanulls), $\Xi$ a symmetric **even** theta divisor with $L_0 = \mathcal{O}_{X_4}(\Xi)$, $a \in X_4[2] \setminus \{0\}$, $\Xi_a = t_a^* \Xi$, $S = \Xi \cap \Xi_a$, and $[\mathcal{E}_{\mathrm{Prym}}] = [L_0] - [i_* I_{Z_2/S}(L_0)] - [j_* \mathcal{L}_{\widetilde{C}}]$.

1. **Symmetric theta bundle $L_0 = \mathcal{O}_{X_4}(\Xi)$:**
   Let $q_0: X_4[2] \cong \mathbb{F}_2^8 \to \mathbb{F}_2$ be the non-degenerate even quadratic form associated to $\Xi$ (with Weil pairing $\langle x, y \rangle = q_0(x+y) + q_0(x) + q_0(y) \pmod 2$). On a very general $X_4$:
   - $q_0(p) = 0$ at $2^{g-1}(2^g+1) = \mathbf{136}$ even points ($p \notin \Xi$), where $\epsilon_{L_0}(p) = +1$;
   - $q_0(p) = 1$ at $2^{g-1}(2^g-1) = \mathbf{120}$ odd points ($p \in \Xi$, smooth), where $\epsilon_{L_0}(p) = -1$.
   Check: $\mathrm{Tr}_{[-1]^*}(H^*(L_0)) = \frac{136 - 120}{16} = +1 = \mathrm{tr}(g^*|_{H^0(L_0)})$, and $\mathrm{Tr}_{[-1]^*}(L_0, L_0) = \frac{256}{16} = 16$.

2. **Surface $S = \Xi \cap \Xi_a$ ($a \in X_4[2] \setminus \{0\}$):**
   A point $p \in X_4[2]$ lies on $S = \Xi \cap \Xi_a$ iff $q_0(p) = 1$ and $q_0(p+a) = 1$, i.e.:
   $$q_0(p) = 1 \quad \text{and} \quad \langle p, a \rangle \equiv q_0(a) \pmod 2.$$
   - **If $q_0(a) = 0$ ($135$ choices):** On $a^\perp/\langle a \rangle \cong \mathbb{F}_2^6$, $q_0$ induces a non-degenerate even quadratic form with $2^2(2^3-1) = 28$ odd cosets, giving $2 \times 28 = \mathbf{56}$ points.
   - **If $q_0(a) = 1$ ($120$ choices):** On $a^\perp$, $q_0(p+a) = q_0(p)+1$ splits $a^\perp$ into $64$ even and $64$ odd points, leaving $120 - 64 = \mathbf{56}$ odd points on the affine hyperplane $\langle p, a \rangle = 1$.
   Thus **for EVERY $a \in X_4[2] \setminus \{0\}$**, $\#(S \cap X_4[2]) = \mathbf{56}$.

   From the $[-1]$-equivariant Koszul resolution $0 \to L_0^{-1} \otimes L_a^{-1} \to L_0^{-1} \oplus L_a^{-1} \to \mathcal{O}_{X_4} \to i_* \mathcal{O}_S \to 0$:
   $$\tau_p(i_* \mathcal{O}_S) = \big(1 - \epsilon_{L_0}(p)\big)\big(1 - \epsilon_{L_a}(p)\big) = \begin{cases} +4 & p \in S \cap X_4[2] \text{ (56 pts)}, \\ 0 & p \notin S \cap X_4[2] \text{ (200 pts)}. \end{cases}$$
   *Cross-check:* $\mathrm{Tr}_{[-1]^*}(H^*(\mathcal{O}_S)) = \frac{56 \cdot 4}{16} = \mathbf{14}$. Independently, from Koszul: $16 - 1 - 1 + \frac{56 - 128 + 72}{16} = 14$ (exact match; since $h^0(\mathcal{O}_S) = 1$ is even and $h^1(\mathcal{O}_S) = 4$ is odd, $H^2(\mathcal{O}_S)$ of dimension $17$ splits into **$13$ even $+ 4$ odd** dimensions!).

   Twisting by $L_0$ (where $\epsilon_{L_0}(p) = -1$ on $S \cap X_4[2]$) and allowing a relative sign twist $\sigma_S \in \{+1, -1\}$ (both realizable since $\dim \mathrm{Ext}^2(i_*\mathcal{O}_S(L_0), L_0)^+ = 13 > 0$ and $\dim \mathrm{Ext}^2(i_*\mathcal{O}_S(L_0), L_0)^- = 4 > 0$):
   $$\tau_p\big(i_* \mathcal{O}_S(L_0) \otimes \chi_{\sigma_S}\big) = \begin{cases} -4\,\sigma_S & p \in S \cap X_4[2] \text{ (56 pts)}, \\ 0 & p \notin S \cap X_4[2] \text{ (200 pts)}. \end{cases}$$

3. **Length-2 subscheme $Z_2 \subset S$:**
   - **Free orbit $Z_2 = \{q, -q\}$ ($q \notin X_4[2]$):** $Z_2 \cap X_4[2] = \emptyset \implies \tau_p(\mathcal{O}_{Z_2}(L_0)) = \mathbf{0}$ for all $p$.
   - **Invariant fat point at $p_0 \in S \cap X_4[2]$:** $0 \to \mathcal{O}_{p_0} \otimes \chi_- \to \mathcal{O}_{Z_2} \to \mathcal{O}_{p_0} \to 0 \implies \tau_{p_0}(\mathcal{O}_{Z_2}) = 16 - 16 = \mathbf{0}$.
   - **Two fixed points $Z_2 = \{p_1, p_2\} \subset S \cap X_4[2]$:** $\tau_{p_i}(\mathcal{O}_{p_i}) = \pm 16$, strictly increasing $\sum \tau_p^2$ (making $\mathrm{Tr}_{[-1]^*}$ even worse!).

4. **Abel–Prym curve $j: \widetilde{C} \hookrightarrow X_4$:**
   Because $\pi: \widetilde{C} \to C_5$ is an **étale** double cover, its deck involution $\iota = [-1]|_{\widetilde{C}}$ is **fixed-point-free**. For general $C_5$ (where $j$ is an embedding), $j(x) \in X_4[2] \implies j(\iota(x)) = -j(x) = j(x) \implies \iota(x) = x$, impossible! Therefore:
   $$j(\widetilde{C}) \cap X_4[2] = \emptyset \quad \Longrightarrow \quad \tau_p(j_* \mathcal{L}_{\widetilde{C}}) = \mathbf{0} \quad \forall p \in X_4[2], \qquad \mathrm{Tr}_{[-1]^*}(j_*\mathcal{L}_{\widetilde{C}}, j_*\mathcal{L}_{\widetilde{C}}) = \mathbf{0}.$$

5. **Total $\mathrm{Tr}_{[-1]^*}(\mathcal{E}_{\mathrm{Prym}}, \mathcal{E}_{\mathrm{Prym}})$ and Reduced Virtual Dimension:**
   For optimal $Z_2$ (free orbit or invariant fat point), $\tau_p(\mathcal{E}_{\mathrm{Prym}}) = \tau_p(L_0) - \sigma_S \tau_p(i_*\mathcal{O}_S(L_0))$:
   - On $S \cap X_4[2]$ ($56$ pts): $\tau_p = (-1) - (-4\sigma_S) = +3$ ($\sigma_S = +1$) or $-5$ ($\sigma_S = -1$).
   - Outside $S \cap X_4[2]$ ($200$ pts): $\tau_p = \epsilon_{L_0}(p) \in \{\pm 1\}$, so $\tau_p^2 = 1$.

   | Linearization $\sigma_S$ | $\sum_{p \in X_4[2]} \tau_p^2$ | $\mathrm{Tr}_{[-1]^*}(\mathcal{E}_{\mathrm{Prym}}, \mathcal{E}_{\mathrm{Prym}})$ | $\chi_+(\mathcal{E}_{\mathrm{Prym}}, \mathcal{E}_{\mathrm{Prym}})$ | $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{unred}}$ | $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}, \mathrm{det}}$ ($+3$) | $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}, HT^2}$ ($+6$) |
   | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
   | **Un-equivariant** | — | — | $\chi = 16$ | $-7$ | $-4$ | $-1$ |
   | **Odd-rank theoretical floor** | $256$ | $16$ | $16$ | $-7$ | $-4$ | $-1$ |
   | **$[-1]$-equivariant ($\sigma_S = +1$)** | $56 \cdot 9 + 200 = 704$ | $\mathbf{44}$ | $\mathbf{30}$ | **$-14$** | **$-11$** | **$-8$** |
   | **$[-1]$-equivariant ($\sigma_S = -1$)** | $56 \cdot 25 + 200 = 1600$ | $\mathbf{100}$ | $\mathbf{58}$ | **$-28$** | **$-25$** | **$-22$** |

   *Independent bilinear cross-check for $\sigma_S = +1$:* $\mathrm{Tr}_{[-1]^*}(L_0, L_0) - 2\,\mathrm{Tr}_{[-1]^*}(i_*\mathcal{O}_S(L_0), L_0) + \mathrm{Tr}_{[-1]^*}(i_*\mathcal{O}_S, i_*\mathcal{O}_S) = 16 - 2(14) + \frac{56 \cdot 16}{16} = 16 - 28 + 56 = \mathbf{44}$. Exact match.

---

## 2. Failure of Crepant Resolution / BKR on $X_4/\pm 1$, Hodge Numbers, & Equivariant Orientations

### 2.1 Terminal Singularities $\frac{1}{2}(1,1,1,1)$: No Crepant Resolution, No BKR

- At each of the $256$ singular points of $X_4/\pm 1$, the local model is $\mathbb{C}^4 / \langle -I_4 \rangle$, i.e. cyclic quotient singularity $\frac{1}{2}(1,1,1,1)$.
- In local blowup coordinates $z_1 = u_1, z_j = u_1 v_j$ ($j=2,3,4$) with invariant coordinate $w_1 = u_1^2$ defining the exceptional divisor $E \cong \mathbb{P}^3$ ($N_{E/\widetilde{X_4/\pm 1}} \cong \mathcal{O}_{\mathbb{P}^3}(-2)$):
  $$dz_1 \wedge dz_2 \wedge dz_3 \wedge dz_4 = u_1^3\,du_1 \wedge dv_2 \wedge dv_3 \wedge dv_4 = \frac{1}{2} w_1^{+1}\,dw_1 \wedge dv_2 \wedge dv_3 \wedge dv_4.$$
  The discrepancy is $\frac{n-2}{2} = \mathbf{+1}$ (equivalently, $\mathrm{age}(-I_4) = \frac{1}{2}+\frac{1}{2}+\frac{1}{2}+\frac{1}{2} = \mathbf{2} > 1$).
- **Consequences:**
  1. $X_4/\pm 1$ is a **terminal** $\mathbb{Q}$-factorial Gorenstein singular CY4; it admits **NO crepant resolution** (unlike the Kummer K3 surface $X_2/\pm 1$ where $\frac{2-2}{2} = 0$).
  2. The blowup $\pi: \widetilde{X_4/\pm 1} \to X_4/\pm 1$ is **NOT Calabi–Yau**: $K_{\widetilde{X_4/\pm 1}} = \sum_{p \in X_4[2]} E_p \neq 0$.
  3. **BKR equivalence (`arXiv:math/9908027`) FAILS:** By Kawamata's DK-hypothesis (`arXiv:math/0205287`) and stacky blowup semiorthogonal decompositions, $D^b([X_4/\pm 1]) = D^b_{[-1]}(X_4)$ embeds only as a **proper admissible subcategory** of $D^b(\widetilde{X_4/\pm 1})$, with $512 = 2 \times 256$ orthogonal exceptional objects ($\mathcal{O}_{E_p}(-1), \mathcal{O}_{E_p}(-2)$ for $p \in X_4[2]$).
  4. **Cao–Kool–Monavari (`arXiv:2301.11629`) explicitly excludes $\mathbb{C}^4/\pm 1$:** Their DT4 crepant resolution conjecture is restricted to finite subgroups $G \subset \mathrm{SU}(4)$ whose elements all have $\mathrm{age}(g) \le 1$.

### 2.2 Exact Hodge Diamond of $\widetilde{X_4/\pm 1}$ vs. Chen–Ruan Cohomology of $[X_4/\pm 1]$

Since $[-1]^*$ acts as $(-1)^{p+q}$ on $H^{p,q}(X_4)$, $H^*(X_4)^+ = H^{\mathrm{ev}}(X_4)$ ($h^{0,0}=h^{4,4}=1$, $h^{2,0}=h^{0,2}=6$, $h^{1,1}=h^{3,3}=16$, $h^{4,0}=h^{0,4}=1$, $h^{3,1}=h^{1,3}=16$, $h^{2,2}=36$, all odd $h^{p,q}=0$, total $b = 128$).

| Invariant | $\widetilde{X_4/\pm 1}$ (Blowup, NOT CY4) | $[X_4/\pm 1]$ (Chen–Ruan Orbifold CY4 Stack) | Remark |
| :--- | :---: | :---: | :--- |
| $h^{4,0} = h^{0,4}$ | $1$ | $1$ | $p_g = 1$ (preserving $\Omega_{X_4}$) |
| $h^{2,0} = h^{0,2}$ | $6$ | $6$ | All $6$ dimensions of $H^2(\mathcal{O}_{X_4})$ survive |
| $h^{3,1} = h^{1,3}$ | $\mathbf{16}$ | $\mathbf{16}$ | $0$ from the $256$ $\mathbb{P}^3$'s ($10$ polarized + $6$ non-polarized) |
| $h^{1,1} = h^{3,3}$ | $16 + 256 = \mathbf{272}$ | $\mathbf{16}$ | Blowup adds $256$ divisor classes $E_p$ |
| $h^{2,2}$ | $36 + 256 = \mathbf{292}$ | $36 + 256 = \mathbf{292}$ | Twisted sector has $\mathrm{age}(-I_4) = 2 \implies (2,2)$ |
| $h^{\text{odd}}$ | $0$ | $0$ | All odd cohomology killed by $[-1]^*$ |
| Total Betti / $e_{\mathrm{top}}$ | $\mathbf{896}$ | $\mathbf{384}$ | Difference $= 896 - 384 = 512 = 2 \times 256$ |

*Topological surgery check:* $e(\widetilde{X_4/\pm 1}) = \frac{e(X_4) - 256}{2} + 256 \cdot e(\mathbb{P}^3) = -128 + 1024 = \mathbf{896}$. Exact match.

### 2.3 Equivariant Oh–Thomas Orientations & Citation Audit

- **Citation Hygiene Correction:** `arXiv:2008.05953` is Andrew Zimmer (*Compactness of the $\bar{\partial}$-Neumann problem...*), **NOT** Joyce–Upmeier. The verified CY4 orientation references are:
  - Cao–Gross–Joyce–Upmeier, `arXiv:1811.09658` (note v3 erratum on $SU(4)$ topology maps),
  - Bojko, `arXiv:2008.08441` (*Orientations for DT invariants on quasi-projective Calabi-Yau 4-folds*),
  - Oh–Thomas, `arXiv:2009.05542` & `arXiv:2305.16441`,
  - Joyce–Upmeier, `arXiv:2503.20456` (*Bordism categories and orientations of moduli spaces*, 2025 monograph resolving the `1811.09658` v3 erratum).
- **Stacky Orientability:** Even without a crepant resolution, $[X_4/\pm 1]$ is a smooth, proper, Calabi–Yau 4-dimensional Deligne–Mumford stack. Because $-I_4 \in \mathrm{SU}(4)$ has weights $(\frac{1}{2},\frac{1}{2},\frac{1}{2},\frac{1}{2})$ summing to $2 \in 2\mathbb{Z}$, $[X_4/\pm 1]$ is a spin orbifold and $\mathcal{M}^{[-1]}_{X_4}(v)$ is $(-2)$-shifted symplectic, with $\mathrm{Ext}^2(\mathcal{E}, \mathcal{E}) = \mathrm{Ext}^2_+ \perp \mathrm{Ext}^2_-$ orthogonally split. However, because $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}} \le -1$ (and $-8$ for $\mathcal{E}_{\mathrm{Prym}}$), the Oh–Thomas virtual cycle vanishes identically by dimension count.

---

## 3. Semiregularity–Obstruction Conservation Law & Cosection Rank Audit

1. **Zero Twisted Deformations:** By orbifold HKR, the twisted sector of $HH^k([X_4/\pm 1])$ at each isolated fixed point $p \in X_4[2]$ (codimension $4$) sits in degree $k = 4$, **not** $k = 2$. Since $[-1]^*$ acts as $+1$ on all $28$ dimensions of $HT^2(X_4) = \Lambda^2 \bar{V} \oplus (V \otimes \bar{V}) \oplus \Lambda^2 V$:
   $$HH^2([X_4/\pm 1]) = HT^2(X_4)^+ = HT^2(X_4).$$
   Thus the $[-1]$-equivariant obstruction map $\chi_{\mathcal{E}}^+: HT^2(X_4)^+ \to \mathrm{Ext}^2(\mathcal{E}, \mathcal{E})^+$ is **identical** to the un-equivariant obstruction map $\chi_{\mathcal{E}}$ (whose image already lies in $\mathrm{Ext}^2_+$). The Semiregularity–Obstruction Conservation Law is **completely unchanged** on $\mathcal{M}^{[-1]}_{X_4}(v)$, and $[-1]$-equivariance opens **no** new non-commutative or Weil deformation window.
2. **Correction to `w3_l3`'s Cosection Rank Claim:** For any object with $\mathrm{rk}(\mathcal{E}) \neq 0$, the Serre duality quadratic form on $H^2(\mathcal{O}_{X_4}) \cdot \mathrm{id}_{\mathcal{E}} \subset \mathrm{Ext}^2(\mathcal{E}, \mathcal{E})$ is $\mathrm{rk}(\mathcal{E})^2 \int_{X_4} \alpha \wedge \beta \wedge \Omega_{X_4}$, which is **non-degenerate** of rank $6$ (maximal isotropic rank **$3$**, not $6$!). Thus determinant/trace cosection localization alone lifts $\mathrm{vdim}_{\mathbb{C}}$ by only **$+3$** (to $-4$ un-equivariant, $-11$ for $\mathcal{E}_{\mathrm{Prym}}^{[-1]}$). The $+6$ lift used in `r10_a2`/`w3_l3` (giving $-1$ un-equivariant, $-8$ for $\mathcal{E}_{\mathrm{Prym}}^{[-1]}$) already uses the **maximal** isotropic subspace (rank $6$) of the full $12$-dimensional non-degenerate obstruction quotient $HT^2(X_4)/\mathfrak{gl}_4(\mathbb{C})$.

---

## 4. Verified Literature Table

| Authors | Title | Verified ID | Audit Role |
| :--- | :--- | :--- | :--- |
| T. Bridgeland, A. King, M. Reid | *Mukai implies McKay: the McKay correspondence as an equivalence of derived categories* | `arXiv:math/9908027` `[Verified]` | Requires crepant resolution; fails for terminal $\frac{1}{2}(1,1,1,1)$. |
| Y. Kawamata | *D-equivalence and K-equivalence* | `arXiv:math/0205287` `[Verified]` | Governs proper embedding $D^b([X_4/\pm 1]) \hookrightarrow D^b(\widetilde{X_4/\pm 1})$ under positive discrepancy. |
| Y. Cao, M. Kool, S. Monavari | *A Donaldson-Thomas crepant resolution conjecture on Calabi-Yau 4-folds* | `arXiv:2301.11629` `[Verified]` | Explicitly requires $\mathrm{age}(g) \le 1$ for all $g \in G \subset \mathrm{SU}(4)$; excludes $X_4/\pm 1$. |
| D. Burek | *Higher dimensional Calabi-Yau manifolds of Kummer type* | `arXiv:1810.11084` `[Verified]` | Crepant Kummer-type CY4s exist for higher-order age-1 quotients (on special loci), not $[-1]$. |
| J. Oh, R. P. Thomas | *Counting sheaves on Calabi-Yau 4-folds, I & II* | `arXiv:2009.05542`, `2305.16441` `[Verified]` | $(-2)$-shifted symplectic virtual cycles and localization. |
| Y. Cao, J. Gross, D. Joyce, M. Upmeier; D. Joyce, M. Upmeier | *Orientability of moduli spaces...*; *Bordism categories and orientations of moduli spaces* | `arXiv:1811.09658`, `2503.20456` `[Verified]` | Replaces erroneous `2008.05953` (A. Zimmer); resolves v3 erratum for CY4 orientations. |
| A. Bojko | *Orientations for DT invariants on quasi-projective Calabi-Yau 4-folds*; *Wall-crossing...* | `arXiv:2008.08441`, `2102.01056` `[Verified]` | Orientation bundles and wall-crossing on CY4s. |
| Y. Bae, M. Kool, H. Park | *Counting surfaces on Calabi-Yau 4-folds I & II* | `arXiv:2208.09474`, `2402.06526` `[Verified]` | $\mathrm{PT}_0$ surface counting & variational Hodge conjecture (requires $\mathrm{vdim}^{\mathrm{red}} \ge 0$). |
| H. Park; Y.-H. Kiem, H. Park | *Shifted symplectic pushforwards*; *Cosection localization via shifted symplectic geometry* | `arXiv:2406.19192`, `2504.19542` `[Verified]` | Shifted-symplectic cosection localization & family pushforwards. |

---

## 5. Strategic Pivot & SymPy Verification Spec for Slot 2 Round 11

### 5.1 Strategic Pivot
With $[-1]$-equivariant DT4 on $X_4$ **unconditionally closed** for $v = \cos\theta + \sin\theta$ ($\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}} \le -1$ for all odd-rank complexes, $-8$ for $\mathcal{E}_{\mathrm{Prym}}$), Round 11 should:
1. **Drop** all $[-1]$-equivariant DT4 / crepant Kummer CY4 virtual-cycle routes on very general $X_4 \in \mathcal{A}_4$.
2. **Focus on Non-Virtual Formality / Secant-Sheaf Obstruction Vanishing:** Deforming $\mathcal{E}_{\mathrm{Prym}}$ (or an opposite-slope Markman 2-secant sheaf, `arXiv:2502.03415`, `2509.23403`) across $\mathcal{A}_4$ via dg-Lie formality of $\mathrm{RHom}(\mathcal{E}, \mathcal{E})$ (where negative $\mathrm{vdim}^{\mathrm{red}} = -1$ is harmless because excess obstructions in $\mathrm{Ext}^2$ vanish identically on the smooth locus).
3. *(Optional special-locus test):* Only on special subloci of $\mathcal{A}_4$ admitting an $\mathrm{age} = 1$ automorphism $g \in \mathrm{SU}(4)$ (order $3, 4, 6$; cf. Burek `1810.11084`) does a crepant CY4 resolution exist.

### 5.2 SymPy-Ready Verification Spec for Slot 2 Round 11

```python
import itertools
import sympy as sp

# 1. Enumerate X_4[2] = F_2^8 with standard even quadratic form q0(x) = sum_{i=0..3} x_i * x_{i+4} mod 2
F2_8 = list(itertools.product([0, 1], repeat=8))
assert len(F2_8) == 256

def q0(p):
    return sum(p[i] * p[i + 4] for i in range(4)) % 2

def add(p, q):
    return tuple((p[i] + q[i]) % 2 for i in range(8))

even_pts = [p for p in F2_8 if q0(p) == 0]
odd_pts  = [p for p in F2_8 if q0(p) == 1]
assert len(even_pts) == 136 and len(odd_pts) == 120

# 2. Verify #(S cap X_4[2]) == 56 and Tr_{[-1]*} == 44 (sigma_S=+1), 100 (sigma_S=-1) for ALL nonzero a in X_4[2]
for a in F2_8:
    if a == (0,)*8:
        continue
    eps_L0 = {p: (1 if q0(p) == 0 else -1) for p in F2_8}
    eps_La = {p: (1 if q0(add(p, a)) == 0 else -1) for p in F2_8}
    tau_OS = {p: (1 - eps_L0[p]) * (1 - eps_La[p]) for p in F2_8}
    S_pts  = [p for p in F2_8 if tau_OS[p] != 0]
    assert len(S_pts) == 56
    assert sp.Rational(sum(tau_OS.values()), 16) == 14          # Tr(H*(O_S))
    assert sp.Rational(sum(eps_L0[p]*eps_La[p] for p in F2_8), 16) == 0  # Tr(H*(L0 \otimes La))

    for sigma_S, expected_Tr, expected_vdim_HT2 in [(1, 44, -8), (-1, 100, -22)]:
        tau_E = {p: eps_L0[p] - sigma_S * (eps_L0[p] * tau_OS[p]) for p in F2_8}
        assert all(tau_E[p] % 2 == 1 for p in F2_8)             # Parity No-Go Theorem
        Tr_val = sp.Rational(sum(v**2 for v in tau_E.values()), 16)
        assert Tr_val == expected_Tr
        assert 3 - sp.Rational(Tr_val, 4) == expected_vdim_HT2

# 3. Verify Hodge diamond & Euler characteristic of blowup vs Chen-Ruan orbifold [X_4/+-1]
e_blowup = 2*(1) + 2*(6 + 272 + 6) + (1 + 16 + 292 + 16 + 1)
e_surgery = (0 - 256)//2 + 256 * 4
b_CR = 128 + 256
assert e_blowup == e_surgery == 896 and e_blowup - b_CR == 512 == 2 * 256
print("ALL WAVE 4 SLOT L3 AUDIT IDENTITIES VERIFIED.")
```
