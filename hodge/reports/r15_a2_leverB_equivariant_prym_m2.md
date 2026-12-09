# Round 15 (Slot 2) Report — Lever B Strike 1: Exact $[-1]$-Equivariant Prym $m = 2$ Complex $\mathcal{E}_{\mathrm{Prym}} \in D^b_{[-1]}(X_4)$, Lefschetz Fixed-Point Trace $\mathrm{Tr}_{[-1]^*}$, Perry's Equivariant Semiregularity (`arXiv:2604.00511`), & Equivariant DT4 Virtual Dimension

**Verification Script:** `work/r15_leverB_equivariant_prym_dt4.py` (all symbolic and exhaustive $\mathbb{F}_2^8$ assertions exit `0`).

---

## Executive Verdict

We execute Lever B Strike 1 on the minimal surviving even-$m$ Prym Mukai vector $v = \cos\theta + \sin\theta$ ($m = 2$, $\mathrm{rk} = 1$, $\chi(v,v) = 16$) on a very general principally polarized abelian fourfold $X_4 = \mathrm{Prym}(\widetilde{C}/C_5) \in \mathcal{A}_4$. We establish **one positive explicit construction** and **two sharp universal No-Go theorems** showing that $[-1]$-equivariance does **not** break either the DT4 $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}} = -1$ wall or the Round 7 Semiregularity–Obstruction Conservation Law on $X_4$, while pinpointing the exact surviving non-virtual and even-rank escape hatches:

1. **Unconditional Simple $[-1]$-Equivariant 2-Term Complex $\mathcal{E}_{\mathrm{Prym}} \in D^b_{[-1]}(X_4)$ (`PROVED & VERIFIED BY SYMPY`):**
   - Choosing an even symmetric theta divisor $\Xi$ ($L_0 = \mathcal{O}_{X_4}(\Xi)$), $a \in X_4[2] \setminus \{0\}$ ($S = \Xi \cap \Xi_a$), a free $[-1]$-orbit $Z_2 = \{q, -q\} \subset S \setminus X_4[2]$, and the Abel–Prym curve $j: \widetilde{C} \hookrightarrow X_4$ (where $\iota = [-1]|_{\widetilde{C}}$ and $\mathcal{L}_{\widetilde{C}} = L_0|_{\widetilde{C}}$), the canonical $[-1]$-equivariant surjection $L_0 \twoheadrightarrow j_*(L_0|_{\widetilde{C}})$ has kernel $I_{\widetilde{C}}(L_0)$.
   - Correcting the shift typo in `w3_l3` ($B[1] \to B[-1]$), a nonzero class $\eta \in \mathrm{Ext}^2_{X_4}(i_* I_{Z_2/S}(L_0), I_{\widetilde{C}}(L_0))^+$ ($\dim = 13$ when $S \cap \widetilde{C} = \emptyset$, and $\ge 9 > 0$ unconditionally) defines a **non-split $[-1]$-equivariant 2-term complex in degrees $[0,1]$**:
     $$I_{\widetilde{C}}(L_0) \longrightarrow \mathcal{E}_{\mathrm{Prym}} \longrightarrow i_* I_{Z_2/S}(L_0)[-1] \xrightarrow{\;\eta[-1]\;} I_{\widetilde{C}}(L_0)[1]$$
     with $v(\mathcal{E}_{\mathrm{Prym}}) = \cos\theta + \sin\theta$ and **unconditional non-equivariant simplicity** $\mathrm{Hom}_{X_4}(\mathcal{E}_{\mathrm{Prym}}, \mathcal{E}_{\mathrm{Prym}}) = \mathbb{C}$.

2. **Exact Lefschetz Fixed-Point Trace $\mathrm{Tr}_{[-1]^*}$, Sign-Positivity, & Universal Even-$m$ Floor (`PROVED & VERIFIED BY SYMPY / NO-GO FOR [-1]-DT4 ON X_4`):**
   - Over all $2^8 = 256$ fixed points $X_4[2] \cong \mathbb{F}_2^8$ and all $255$ choices of $a \in X_4[2] \setminus \{0\}$ ($135$ even, $120$ odd), we confirm $\#(S \cap X_4[2]) = 56$ and $\widetilde{C} \cap X_4[2] = \emptyset$ (since $\widetilde{C} \to C_5$ is étale), giving:
     $$\mathrm{Tr}_{[-1]^*}(\mathcal{E}_{\mathrm{Prym}}, \mathcal{E}_{\mathrm{Prym}}) = \begin{cases} \mathbf{44} & (\sigma_S = +1 \implies \chi^+ = \mathbf{30},\; \mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+} = \mathbf{-8}), \\ \mathbf{100} & (\sigma_S = -1 \implies \chi^+ = \mathbf{58},\; \mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+} = \mathbf{-22}). \end{cases}$$
   - **Projective / $\mu_4$-linearizations ($\phi^2 = -\mathrm{id}$):** Since $\tau_p(\mathcal{E}^\vee) = \overline{\tau_p(\mathcal{E})}$, the Atiyah–Bott numerator is $|\tau_p(\mathcal{E})|^2 = n_p^2 \ge 0$ (in fact rescaling $\phi \mapsto i^{-1}\phi$ reduces immediately to $\phi^2 = +\mathrm{id}$), so projective linearizations cannot alter $\mathrm{Tr}_{[-1]^*}$.
   - **Universal Floor Theorem across ALL surviving even-$m$ secant vectors on very general $X_4 \in \mathcal{A}_4$:** For any $v = A\cos\theta + B_0\sin\theta$ with even $m = A^2 + B_0^2 \ge 2$:
     - **Odd rank ($A$ odd $\implies B_0$ odd, $m \ge 2$):** $\tau_p \equiv 1 \pmod 2$ at all $256$ points $\implies \mathrm{Tr}_{[-1]^*} \ge 16 \implies \chi^+ = \frac{1}{2}(8m + \mathrm{Tr}_{[-1]^*}) \ge 4m + 8 \ge \mathbf{16}$.
     - **Even rank ($A$ even $\implies B_0$ even, $4 \mid m$, $m \ge 4$):** $\mathrm{Tr}_{[-1]^*} \ge 0 \implies \chi^+ \ge 4m \ge \mathbf{16}$.
     Hence **$\chi^+(\mathcal{E}, \mathcal{E}) \ge 16$ universally**, capping $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+} = 7 - \frac{1}{2}\chi^+ \le \mathbf{-1 < 0}$ for every surviving secant vector on very general $X_4$.

3. **Perry's $[-1]$-Equivariant Semiregularity Conservation Law (`arXiv:2604.00511`) (`PROVED & VERIFIED BY SYMPY / NO-GO FOR [-1]-INJECTIVITY ON X_4`):**
   - Although $[-1]$-equivariance excises the entire 8-dimensional translation/Picard orbit $X_4 \times \hat{X}_4$ into $\mathrm{Ext}^{1,-}$ (allowing $\mathrm{ext}^{1,+} = 0$ and tightening $\mathrm{ext}^{2,+} = \chi^+ + 2\,\mathrm{ext}^{1,+} - 2$), the universal bound $\chi^+ \ge 16$ forces:
     $$\mathrm{ext}^{2,+}(\mathcal{E}, \mathcal{E}) \ge \mathbf{14} > \mathbf{12} = \mathrm{rank}(o_v^+), \qquad \dim\ker(\sigma_{\mathcal{E}}^+) + \mathrm{rank}\big(\kappa_{\mathcal{E}}^+|_{\mathfrak{m}_4}\big) = \chi^+ + 2\,\mathrm{ext}^{1,+} - 14 \ge \mathbf{2} > 0.$$
     For $\mathcal{E}_{\mathrm{Prym}}$ ($\sigma_S = +1$), $\mathrm{ext}^{2,+} \ge 28$ and $\dim\ker(\sigma^+) + \mathrm{rank}(\kappa^+|_{\mathfrak{m}_4}) \ge 16$. Thus **Perry's $[-1]$-equivariant semiregularity map $\sigma^+$ cannot be injective on $\mathrm{Ext}^{2,+}$** for any surviving secant vector on very general $X_4 \in \mathcal{A}_4$.

4. **Two Crisp Surviving Escape Hatches (`OPEN`):**
   - **(A) Non-Virtual Higher-Obstruction / Formality Deformation of $\mathcal{E}_{\mathrm{Prym}}$:** Because $\mathcal{E}_{\mathrm{Prym}}$ is now an explicit simple complex in $D^b_{[-1]}(X_4)$ with $\kappa|_{T\mathcal{A}_4} = 0$, deform it along $\Delta_\theta(\Lambda^2 V)$ via dg-Lie formality / vanishing Massey products (bypassing both DT4 virtual dimension and injectivity of $\sigma^+$).
   - **(B) Even-Rank Non-Principal $(1,1,1,2)$ Exception ($D = 2, m = 1, v = \sin\theta, \mathrm{rk} = 0$):** On a $(1,1,1,2)$-polarized abelian fourfold $Y_4$, $v = \sin\theta$ has $\chi = 16$ and **even rank $0$**, bypassing the Odd-Rank Parity No-Go Theorem ($\mathrm{Tr}_{[-1]^*}$ floor drops from $16$ to $0 \implies \chi^+ \ge 8$, $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+} \le +3$, $\mathrm{ext}^{2,+} \ge 6 \le 12$ whenever $\mathrm{Tr}_{[-1]^*} \le 12$).

---

## 1. Explicit Non-Virtual Realization of $v = \cos\theta + \sin\theta$ as a Simple $[-1]$-Equivariant Complex $\mathcal{E}_{\mathrm{Prym}} \in D^b_{[-1]}(X_4)$ (`PROVED & VERIFIED BY SYMPY`)

Let $X_4 = \mathrm{Prym}(\widetilde{C}/C_5) \in \mathcal{A}_4$ be a very general PPAV, with $\gamma_k := \theta^k/k!$ ($\theta^4 = 24\gamma_4$).

### 1.1 Equivariant Building Blocks and Chern Characters
1. **Symmetric even theta bundle $L_0 = \mathcal{O}_{X_4}(\Xi)$:** Choose an even symmetric theta divisor $\Xi = [-1]^*\Xi$ with canonical $[-1]$-linearization $\phi_{L_0}$ ($\phi_{L_0}^2 = +\mathrm{id}$, acting as $+1$ on $H^0(X_4, L_0) = \mathbb{C}$). Its Chern character is $\mathrm{ch}(L_0) = e^\theta = (1, \theta, \gamma_2, \gamma_3, \gamma_4)$.
2. **Twisted ideal sheaf $I_{\widetilde{C}}(L_0)$ of the Abel–Prym curve $j: \widetilde{C} \hookrightarrow X_4$:**
   - The Abel–Prym map $\psi: \widetilde{C} \to X_4$, $x \mapsto [x - \iota(x)]$, satisfies $\psi(\iota(x)) = -\psi(x)$, so $j(\widetilde{C})$ is $[-1]$-invariant with $[-1]|_{\widetilde{C}} = \iota$.
   - Since $g(\widetilde{C}) = 9$ and $[\widetilde{C}] = 2\gamma_3$, GRR gives $\mathrm{ch}(j_* \mathcal{O}_{\widetilde{C}}) = (0, 0, 0, 2\gamma_3, -8\gamma_4)$. Setting $\mathcal{L}_{\widetilde{C}} := L_0|_{\widetilde{C}}$ (degree $\theta \cdot 2\gamma_3 = 8$, $\chi(\widetilde{C}, \mathcal{L}_{\widetilde{C}}) = 0$), we obtain
     $$\mathrm{ch}\big(j_* (L_0|_{\widetilde{C}})\big) = e^\theta \cdot (0, 0, 0, 2\gamma_3, -8\gamma_4) = (0, 0, 0, 2\gamma_3, 0).$$
   - The canonical restriction $L_0 \twoheadrightarrow j_*(L_0|_{\widetilde{C}})$ is surjective and $[-1]$-equivariant, so its kernel is the $[-1]$-equivariant rank-1 torsion-free sheaf $I_{\widetilde{C}}(L_0)$ with
     $$\mathrm{ch}\big(I_{\widetilde{C}}(L_0)\big) = (1,\; \theta,\; \gamma_2,\; -\gamma_3,\; \gamma_4).$$
3. **Equivariant surface ideal sheaf $i_* I_{Z_2/S}(L_0)$:**
   - Fix $a \in X_4[2] \setminus \{0\}$. Then $\Xi_a = t_a^*\Xi$ is symmetric ($[-1]^*\Xi_a = \Xi_{-a} = \Xi_a$), so $S := \Xi \cap \Xi_a$ is $[-1]$-invariant with $[S] = 2\gamma_2$ and $\mathrm{ch}(i_* L_0|_S) = e^\theta - 2 + e^{-\theta} = (0, 0, 2\gamma_2, 0, 2\gamma_4)$.
   - Choose a free $[-1]$-orbit $Z_2 = \{q, -q\} \subset S \setminus X_4[2]$. Then $i_* I_{Z_2/S}(L_0)$ is $[-1]$-equivariant (with relative sign choice $\sigma_S \in \{+1, -1\}$) and $\mathrm{ch}(i_* I_{Z_2/S}(L_0)) = (0, 0, 2\gamma_2, 0, 0)$.

### 1.2 Theorem 1: Existence and Unconditional Simplicity of $\mathcal{E}_{\mathrm{Prym}} \in D^b_{[-1]}(X_4)$ (`PROVED & VERIFIED BY SYMPY`)

Let $A := I_{\widetilde{C}}$ and $B := i_* I_{Z_2/S}$ (twisting by $L_0^\vee$, an equivariant autoequivalence).

**Theorem 1.** *On a very general $X_4 = \mathrm{Prym}(\widetilde{C}/C_5) \in \mathcal{A}_4$ and any $a \in X_4[2] \setminus \{0\}$:*
1. $\mathrm{Ext}^1_{X_4}(B, A) = 0$ *unconditionally, and* $\dim \mathrm{Ext}^2_{X_4}(B, A)^+ \ge 9 > 0$ *(equal to $13$ when $S \cap \widetilde{C} = \emptyset$).*
2. *For any nonzero $\eta \in \mathrm{Ext}^2_{X_4}(B, A)^+ = \mathrm{Hom}_{D^b_{[-1]}(X_4)}(B[-1], A[1])$, the distinguished triangle (in degrees $[0, 1]$, correcting `w3_l3`'s shift typo $B[1] \to B[-1]$)*
   $$I_{\widetilde{C}}(L_0) \longrightarrow \mathcal{E}_{\mathrm{Prym}} \longrightarrow i_* I_{Z_2/S}(L_0)[-1] \xrightarrow{\;\eta[-1]\;} I_{\widetilde{C}}(L_0)[1]$$
   *defines a $[-1]$-equivariant 2-term complex $\mathcal{E}_{\mathrm{Prym}} \in D^b_{[-1]}(X_4)$ with Mukai vector*
   $$v(\mathcal{E}_{\mathrm{Prym}}) = \mathrm{ch}(I_{\widetilde{C}}(L_0)) - \mathrm{ch}(i_* I_{Z_2/S}(L_0)) = (1,\; \theta,\; -\gamma_2,\; -\gamma_3,\; \gamma_4) = \cos\theta + \sin\theta$$
   *that is **unconditionally simple** in $D^b(X_4)$: $\mathrm{Hom}_{X_4}(\mathcal{E}_{\mathrm{Prym}}, \mathcal{E}_{\mathrm{Prym}}) = \mathbb{C}$.*

**Proof.**
- Since $\bigcap_{a \in X_4[2]} \Xi_a = \emptyset$ and $O^+(8, \mathbb{F}_2)$ acts transitively on even theta divisors, $\widetilde{C} \not\subset \Xi$ (hence $\widetilde{C} \not\subset S$ and $S \cap \widetilde{C}$ is 0-dimensional of length $\le \theta \cdot 2\gamma_3 = 8$, empty for general $C_5$). Because $j_* \mathcal{O}_{\widetilde{C}}$ is pure of dimension $1$, $\mathrm{Hom}_{X_4}(B, j_* \mathcal{O}_{\widetilde{C}}) = 0$.
- Applying $\mathrm{Hom}(B, -)$ to $0 \to A \to \mathcal{O}_{X_4} \to j_* \mathcal{O}_{\widetilde{C}} \to 0$ and using Serre duality $\mathrm{Ext}^k(B, \mathcal{O}_{X_4}) \cong H^{4-k}(S, I_{Z_2/S})^\vee$:
  - $\mathrm{Ext}^1(B, \mathcal{O}_{X_4}) = H^3(S, I_{Z_2/S})^\vee = 0 \implies \mathrm{Ext}^1(B, A) = 0$.
  - From $0 \to I_{Z_2/S} \to \mathcal{O}_S \to \mathcal{O}_{Z_2} \to 0$, $H^2(S, I_{Z_2/S}) \cong H^2(S, \mathcal{O}_S)$ has dimension $17$ with $[-1]$-splitting $13^+ \oplus 4^-$ (verified in §2). Since $\widetilde{C} \cap X_4[2] = \emptyset$, any intersection $S \cap \widetilde{C}$ consists of $\le 4$ free $[-1]$-orbits, so $\dim \mathrm{Ext}^2(B, j_* \mathcal{O}_{\widetilde{C}})^+ \le 4$, yielding $\dim \mathrm{Ext}^2(B, A)^+ \ge 13 - 4 = 9 > 0$ (and $= 13$ when $S \cap \widetilde{C} = \emptyset$).
- **Simplicity:** Let $\mathcal{E}' := \mathcal{E}_{\mathrm{Prym}} \otimes L_0^\vee$, fitting in $A \to \mathcal{E}' \to B[-1] \xrightarrow{\eta[-1]} A[1]$.
  1. Applying $\mathrm{Hom}(A, -)$: since $\mathrm{Hom}(A, B[-2]) = \mathrm{Ext}^{-2}(A, B) = 0$ and $\mathrm{Hom}(A, B[-1]) = \mathrm{Ext}^{-1}(A, B) = 0$, we get $\mathrm{Hom}(A, \mathcal{E}') \cong \mathrm{Hom}(A, A) = \mathbb{C}$.
  2. Applying $\mathrm{Hom}(B[-1], -)$: since $\mathrm{Hom}(B[-1], A) = \mathrm{Ext}^1(B, A) = 0$ and the connecting map $\mathbb{C} = \mathrm{Hom}(B[-1], B[-1]) \xrightarrow{\eta[-1]\circ -} \mathrm{Ext}^2(B, A)$ is injective (as $\eta \neq 0$), we get $\mathrm{Hom}(B[-1], \mathcal{E}') = 0$.
  3. Applying $\mathrm{Hom}(-, \mathcal{E}')$ to $A \to \mathcal{E}' \to B[-1]$ gives $0 \to \mathrm{Hom}(\mathcal{E}', \mathcal{E}') \to \mathrm{Hom}(A, \mathcal{E}') = \mathbb{C}$. Since $\mathrm{id}_{\mathcal{E}'} \neq 0$, $\mathrm{Hom}_{X_4}(\mathcal{E}_{\mathrm{Prym}}, \mathcal{E}_{\mathrm{Prym}}) = \mathbb{C}$. $\blacksquare$

*(Note: Had one used $B[1]$ as in `w3_l3`, the connecting map would lie in $\mathrm{Hom}(B[1], A[1]) = \mathrm{Hom}(B, A) = 0$, forcing the triangle to split; using $B[-1]$ fixes the shift and makes simplicity completely unconditional.)*

---

## 2. Exact Lefschetz Fixed-Point Trace $\mathrm{Tr}_{[-1]^*}$, Sign-Positivity, & Universal Even-$m$ Floor (`PROVED & VERIFIED BY SYMPY / NO-GO`)

### 2.1 Atiyah–Bott / Woods Hole Formula and Sign-Positivity Audit
On $X_4$, the fixed locus of $g = [-1]$ is $X_4[2] \cong \mathbb{F}_2^8$ of cardinality $2^8 = 256$, with $\det(1 - g^* \mid T_p^* X_4) = 2^4 = 16$ at every $p \in X_4[2]$. For any $\mathcal{E} \in D^b_{[-1]}(X_4)$ with local derived trace $\tau_p(\mathcal{E}) := \sum_j (-1)^j \mathrm{tr}(g \mid H^j(\mathbf{L}i_p^*\mathcal{E}))$:
$$\mathrm{Tr}_{[-1]^*}(\mathbf{R}\mathrm{Hom}_{X_4}(\mathcal{E}, \mathcal{E})) = \frac{1}{16} \sum_{p \in X_4[2]} \tau_p(\mathcal{E}) \cdot \tau_p(\mathcal{E}^\vee).$$

1. **Ordinary linearization ($\phi^2 = +\mathrm{id}$):** All eigenvalues of $g$ on $H^j(\mathbf{L}i_p^*\mathcal{E})$ lie in $\{\pm 1\}$, so $\tau_p(\mathcal{E}) = \tau_p(\mathcal{E}^\vee) \in \mathbb{Z}$, giving $\mathrm{Tr}_{[-1]^*} = \frac{1}{16}\sum_p \tau_p(\mathcal{E})^2 \ge 0$, with $\tau_p(\mathcal{E}) \equiv \mathrm{rk}(\mathcal{E}) \pmod 2$.
2. **Projective / $\mu_4$-linearization ($\phi^2 = -\mathrm{id}$, or general $\phi^2 = \lambda\,\mathrm{id}$, $\lambda \in \mathbb{C}^*$):** At each $p \in X_4[2]$, eigenvalues of $\phi|_p$ lie in $\{\pm i\}$, so $\tau_p(\mathcal{E}) = i\,n_p$ ($n_p \in \mathbb{Z}$, $n_p \equiv \mathrm{rk}(\mathcal{E}) \pmod 2$). On the dual $\mathcal{E}^\vee$, the induced action $(\phi^{-1})^T$ has inverse eigenvalues $(\pm i)^{-1} = \mp i$, so $\tau_p(\mathcal{E}^\vee) = \overline{\tau_p(\mathcal{E})} = -i\,n_p$. Hence
   $$\tau_p(\mathcal{E}) \cdot \tau_p(\mathcal{E}^\vee) = |\tau_p(\mathcal{E})|^2 = n_p^2 \ge 0$$
   is **still nonnegative and $\ge 1$ for odd rank**. Equivalently, over $\mathbb{C}$ rescaling $\phi \mapsto \lambda^{-1/2}\phi$ reduces any projective linearization to $\phi^2 = +\mathrm{id}$ without affecting $\mathbf{R}\mathrm{Hom}(\mathcal{E}, \mathcal{E})$.

### 2.2 Exact Evaluation on $\mathcal{E}_{\mathrm{Prym}}$ over All $256$ Fixed Points (`VERIFIED BY SYMPY`)
Let $q_0: \mathbb{F}_2^8 \to \mathbb{F}_2$ be the even quadratic form of $\Xi$ ($136$ even points $q_0(p) = 0$ with $\epsilon_{L_0}(p) = +1$; $120$ odd points $q_0(p) = 1$ with $\epsilon_{L_0}(p) = -1$):
- **Surface $S = \Xi \cap \Xi_a$:** Exhaustive SymPy verification over all $255$ choices of $a \in X_4[2] \setminus \{0\}$ ($135$ even, $120$ odd) confirms $\#(S \cap X_4[2]) = \mathbf{56}$ identically, with $\tau_p(i_* \mathcal{O}_S) = (1 - \epsilon_{L_0}(p))(1 - \epsilon_{L_a}(p)) = +4$ on $S \cap X_4[2]$ and $0$ outside. Thus $\mathrm{Tr}_{[-1]^*}(H^*(S, \mathcal{O}_S)) = \frac{56 \cdot 4}{16} = 14$, forcing $H^2(S, \mathcal{O}_S) = \mathbf{13^+ \oplus 4^-}$ (since $h^0 = 1^+$, $h^1 = 4^-$).
- **Abel–Prym curve $\widetilde{C}$:** Because $\widetilde{C} \to C_5$ is **étale**, $\iota = [-1]|_{\widetilde{C}}$ is fixed-point-free, so $\widetilde{C} \cap X_4[2] = \emptyset$ and $\tau_p(j_* L_0|_{\widetilde{C}}) = \mathbf{0}$ for all $p \in X_4[2]$.
- **Subscheme $Z_2$:** For a free orbit $Z_2 = \{q, -q\}$ ($q \notin X_4[2]$), $\tau_p(\mathcal{O}_{Z_2}) = 0$ (and likewise for an invariant fat point at $p_0 \in S \cap X_4[2]$, $\tau_{p_0} = 16 - 16 = 0$; two fixed points $Z_2 = \{p_1, p_2\} \subset S \cap X_4[2]$ add $\pm 16$ at $p_i$, strictly increasing $\sum \tau_p^2$).
- **Total trace:** On $S \cap X_4[2]$ ($56$ pts), $\tau_p(\mathcal{E}_{\mathrm{Prym}}) = (-1) - \sigma_S(-4) = +3$ ($\sigma_S = +1$) or $-5$ ($\sigma_S = -1$); on the remaining $200$ points, $\tau_p = \pm 1$. Hence:
  $$\mathrm{Tr}_{[-1]^*}(\mathcal{E}_{\mathrm{Prym}}, \mathcal{E}_{\mathrm{Prym}}) = \begin{cases} \dfrac{56 \cdot 9 + 200}{16} = \mathbf{44} & (\sigma_S = +1), \\[6pt] \dfrac{56 \cdot 25 + 200}{16} = \mathbf{100} & (\sigma_S = -1), \end{cases}$$
  matching the bilinear expansion $16 - 28\sigma_S + 56$ identically.

### 2.3 Theorem 2: Universal Floor $\chi^+ \ge 16$ for All Surviving Even-$m$ Secant Vectors on Very General $X_4$ (`PROVED & VERIFIED BY SYMPY / NO-GO`)

**Theorem 2.** *Let $X_4 \in \mathcal{A}_4$ be a very general PPAV, and let $\mathcal{E} \in D^b_{[-1]}(X_4)$ be ANY $[-1]$-equivariant (ordinary or projective) complex realizing a surviving secant vector $v = A\cos\theta + B_0\sin\theta$ ($A, B_0 \in \mathbb{Z}$, $m = A^2 + B_0^2 \ge 2$ even by Engel–de Gaay Fortman–Schreieder, $\chi(v,v) = 8m$). Then:*
$$\chi^+(\mathcal{E}, \mathcal{E}) = \frac{1}{2}\Big(8m + \mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E})\Big) \ge \mathbf{16}, \qquad \mathrm{vdim}_{\mathbb{C}}^{\mathrm{red}, +}\big(\mathcal{M}^{[-1]}_{X_4}(v)\big) = 7 - \frac{1}{2}\chi^+(\mathcal{E}, \mathcal{E}) \le \mathbf{-1 < 0}.$$

**Proof.**
- **Case 1 ($A$ odd):** Since $m = A^2 + B_0^2$ is even, $B_0$ is also odd, so $m \ge 2$. Because $\mathrm{rk}(\mathcal{E}) = A$ is odd, $|\tau_p(\mathcal{E})| \ge 1$ at all $256$ points of $X_4[2]$, giving $\mathrm{Tr}_{[-1]^*} \ge \frac{256}{16} = 16$ and $\chi^+ \ge \frac{1}{2}(8m + 16) = 4m + 8 \ge 16$.
- **Case 2 ($A$ even):** Since $m = A^2 + B_0^2$ is even, $B_0$ must also be even, so $4 \mid m$ and $m \ge 4$. By sign-positivity $\mathrm{Tr}_{[-1]^*} \ge 0$, we obtain $\chi^+ \ge \frac{1}{2}(8m + 0) = 4m \ge 16$.
In both cases $\chi^+ \ge 16$, so even with the maximal $+6$ isotropic $HT^2$-cosection lift, $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+} = 7 - \frac{1}{2}\chi^+ \le -1$. $\blacksquare$

*(Note: Any $[-1]$-equivariant derived autoequivalence preserves $\mathrm{Tr}_{[-1]^*}$ and $\chi^+$ identically, so FM transforms to even-rank vectors cannot evade Theorem 2.)*

---

## 3. Perry's $[-1]$-Equivariant Semiregularity Conservation Law (`arXiv:2604.00511`) (`PROVED & VERIFIED BY SYMPY / NO-GO`)

Because $[-1]^*$ acts as $+1$ on $\Omega_{X_4} \in H^{4,0}(X_4)$, on all $28$ dimensions of $HT^2(X_4)$, and on all $128$ dimensions of $H^{\mathrm{even}}(X_4)$:
1. Equivariant Serre duality gives $\mathrm{ext}^{k,+} = \mathrm{ext}^{4-k,+}$ ($\mathrm{ext}^{0,+} = \mathrm{ext}^{4,+} = 1$ for any simple complex, $\mathrm{ext}^{1,+} = \mathrm{ext}^{3,+} \ge 0$).
2. The 8-dimensional translation/Picard orbit $H^1(\mathcal{O}_{X_4}) \oplus H^0(T_{X_4})$ is **purely $[-1]$-anti-invariant** (sits in $\mathrm{Ext}^{1,-}$), removing the non-equivariant lower bound $\mathrm{ext}^1 \ge 8$ and yielding:
   $$\mathrm{ext}^{2,+}(\mathcal{E}, \mathcal{E}) = \chi^+(\mathcal{E}, \mathcal{E}) + 2\,\mathrm{ext}^{1,+}(\mathcal{E}, \mathcal{E}) - 2.$$
3. Since $HH^2([X_4/\pm 1]) = HT^2(X_4)^+ = HT^2(X_4)$ (twisted sectors at $X_4[2]$ have Reid–Tai age $2$, sitting in $HH^4$, not $HH^2$), the equivariant semiregularity map $\sigma_{\mathcal{E}}^+: \mathrm{Ext}^{2,+}(\mathcal{E}, \mathcal{E}) \to H^{\mathrm{even}}(X_4)$ still has $\mathrm{rank}(o_v^+) = 12$.

**Theorem 3 (Perry $[-1]$-Equivariant Semiregularity Conservation Law on $X_4$).** *For any simple $[-1]$-equivariant complex $\mathcal{E} \in D^b_{[-1]}(X_4)$ realizing a surviving even-$m$ secant vector $v = A\cos\theta + B_0\sin\theta$ on a very general PPAV $X_4 \in \mathcal{A}_4$:*
$$\dim\ker\big(\sigma_{\mathcal{E}}^+\big) + \mathrm{rank}\big(\kappa_{\mathcal{E}}^+|_{\mathfrak{m}_4}\big) = \mathrm{ext}^{2,+}(\mathcal{E}, \mathcal{E}) - 12 = \chi^+(\mathcal{E}, \mathcal{E}) + 2\,\mathrm{ext}^{1,+}(\mathcal{E}, \mathcal{E}) - 14 \ge \mathbf{2} > 0.$$
*In particular, Perry's $[-1]$-equivariant semiregularity map $\sigma_{\mathcal{E}}^+$ (`arXiv:2604.00511`, Thm. 1.1) can **never** be injective on $\mathrm{Ext}^{2,+}(\mathcal{E}, \mathcal{E})$.*

| Realization on Very General $X_4 \in \mathcal{A}_4$ | $\mathrm{Tr}_{[-1]^*}$ | $\chi^+$ | Min $\mathrm{ext}^{2,+}$ ($\mathrm{ext}^{1,+}=0$) | Min $\dim\ker(\sigma^+) + \mathrm{rk}(\kappa^+|_{\mathfrak{m}_4})$ | $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+}$ ($+6$ $HT^2$) |
|:---|:---:|:---:|:---:|:---:|:---:|
| **Un-equivariant $v = \cos\theta + \sin\theta$** (`r10_a2`) | — | $\chi = 16$ | $30$ ($\mathrm{ext}^1 \ge 8$) | $18$ | $-1$ |
| **Universal $[-1]$-equivariant floor** (all even $m \ge 2$) | $\ge 16$ (odd rk) / $\ge 0$ (even rk) | $\ge 16$ | $\ge \mathbf{14}$ | $\ge \mathbf{2}$ | $\le \mathbf{-1}$ |
| **Explicit $\mathcal{E}_{\mathrm{Prym}}$ ($\sigma_S = +1$)** | $\mathbf{44}$ | $\mathbf{30}$ | $\ge \mathbf{28}$ | $\ge \mathbf{16}$ | $\mathbf{-8}$ |
| **Explicit $\mathcal{E}_{\mathrm{Prym}}$ ($\sigma_S = -1$)** | $\mathbf{100}$ | $\mathbf{58}$ | $\ge \mathbf{56}$ | $\ge \mathbf{44}$ | $\mathbf{-22}$ |
| **Bonus: Non-principal $(1,1,1,2)$ $v = \sin\theta$** ($D=2, m=1, \mathrm{rk}=0$) | $\ge 0$ (even rk!) | $\ge \mathbf{8}$ | $\ge \mathbf{6} \le 12$ | $\mathbf{0}$ (if $\mathrm{Tr} \le 12$) | $\le \mathbf{+3}$ |

---

## 4. Strategic Conclusion for Lever B

1. **Closed (`NO-GO`):** $[-1]$-equivariant DT4 virtual cycles AND $[-1]$-equivariant Perry semiregularity injectivity on very general PPAVs $X_4 \in \mathcal{A}_4$ are both unconditionally blocked by the **Universal Floor $\chi^+ \ge 16$** (Theorem 2 & Theorem 3).
2. **Sharpest Open Lever B Strikes:**
   - **Strike 2A (Non-Virtual Higher-Obstruction / Formality Deformation of $\mathcal{E}_{\mathrm{Prym}}$):** We now have an **explicit, unconditionally simple** 2-term complex $\mathcal{E}_{\mathrm{Prym}} \in D^b_{[-1]}(X_4)$ realizing $v = \cos\theta + \sin\theta$ with $\kappa|_{T\mathcal{A}_4} = 0$. Test whether $\kappa_{\mathcal{E}_{\mathrm{Prym}}}|_{\Delta_\theta(\Lambda^2 V)}$ vanishes (or deforms unobstructedly via dg-Lie formality / vanishing Massey products in $\mathbf{R}\mathrm{Hom}(\mathcal{E}_{\mathrm{Prym}}, \mathcal{E}_{\mathrm{Prym}})^+$, where $\mathrm{vdim}^{\mathrm{red}} < 0$ and $\ker\sigma^+ \neq 0$ are harmless!).
   - **Strike 2B (Even-Rank Non-Principal $(1,1,1,2)$ Test):** Test whether an integral $[-1]$-equivariant complex realizing the even-rank vector $v = \sin\theta$ ($D = 2, m = 1, \mathrm{rk} = 0$) exists on a very general $(1,1,1,2)$-polarized abelian fourfold $Y_4$ with $\mathrm{Tr}_{[-1]^*} \le 12$ (which is the **unique** loophole to Theorem 2 & Theorem 3!).
