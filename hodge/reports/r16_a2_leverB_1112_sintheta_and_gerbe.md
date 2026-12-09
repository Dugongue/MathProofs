# Round 16 (Slot 2) Report — Lever B Strike 3: Complete Audit of the $(1,1,1,2)$ $v = \sin\theta$ Escape Hatch, Determinant-Parity Floor Theorem, First-Order $\Delta_\theta(\Lambda^2 V)$ Gerbe Obstruction on $\mathcal{E}_{\mathrm{Prym}}$, Even-Rank $2v$, & Opposite-Slope $(E_B, E_B^\vee)$ Sign-Lock

**Verification Script:** `work/r16_leverB_1112_sintheta_and_gerbe.py` (all symbolic and exhaustive $\mathbb{F}_2^8$ assertions exit `0`).

---

## Executive Verdict: Four Ruthless Knockouts (`NO-GO`) & Exact Residual Boundary

We ruthlessly audit both surviving Lever B escape hatches from Round 15 plus both steering-update mechanisms. **All four are unconditionally closed by exact theorems**, revealing a new **mod-4 Determinant-Parity Floor** that kills even-rank $[-1]$-equivariant DT4 / Perry semiregularity on $(1,1,1,2)$, and an unconditional **rank $6/6$ first-order gerbe obstruction** on $\mathcal{E}_{\mathrm{Prym}}$:

| Mechanism Audited | Verdict | Sharp Mathematical Reason (`PROVED & VERIFIED BY SYMPY`) |
|:---|:---|:---|
| **1. Escape Hatch (B): $(1,1,1,2)$ $v = \sin\theta$ ($D=2, m=1, \mathrm{rk}=0$)** | **`NO-GO` for $[-1]$-DT4 & Perry $\sigma^+$** *(K-theory integral!)* | $v = \sin\theta \in K^0_{\mathrm{top}}(Y_4)$ IS integral with integral Chern classes $(c_1,c_2,c_3,c_4) = (\theta, \gamma_2, -\gamma_3, -14[\mathrm{pt}])$ and $f_*(\gamma_{3,Y_4}) = 2\gamma_{3,X_4}$ (consistent with EdGFS), though $f^{-1}(\widetilde{C})$ is irreducible (does not split). **HOWEVER**, our **Determinant-Parity Identity** $\epsilon_{\det(\mathcal{E})}(p) = (-1)^{\tau_p(\mathcal{E})/2}$ forces $\tau_p \equiv 2 \pmod 4$ at all $\ge 112$ minus-points of EVERY symmetric linearization in $\mathrm{Pic}^\theta(Y_4)$ (512 checked: $\{112: 64,\; 128: 384,\; 144: 64\}$), raising the floor to **$\mathrm{Tr}_{[-1]^*} \ge 28 > 12$**, **$\chi^+ \ge 22$**, **$\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+} \le -4 < 0$**, and **$\mathrm{ext}^{2,+} \ge 20 > 12$**! |
| **2. Even-Rank $2v = 2\cos\theta + 2\sin\theta$ on PPAV $X_4$** | **`NO-GO`** | $\chi(2v, 2v) = 64$ already forces $\chi^+ \ge 32$ ($\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+} \le -9$, $\mathrm{ext}^{2,+} \ge 30 > 12$) even with $\mathrm{Tr} \ge 0$. Moreover, Determinant-Parity for $\mathrm{rk} = 2 \equiv 2 \pmod 4$ forces $\mathrm{Tr}_{[-1]^*} \ge 32$ ($\chi \neq 0$) or $\ge 64$ ($\chi = 0$), raising the true floor to **$\chi^+ \ge 48$** ($\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+} \le -17$) or **$\chi^+ \ge 64$** ($\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+} \le -25$). |
| **3. Escape Hatch (A): First-Order Gerbe Obstruction on $\mathcal{E}_{\mathrm{Prym}}$** | **`NO-GO` (Full Rank $6/6$)** | On the secant-preserving gerbe locus $\Delta_\theta(\Lambda^2 V) = \{(\beta, 0, -\Delta_\theta(\beta))\}$, $\kappa_{L_0} = 2\alpha_\beta \cdot \mathrm{id}_{L_0}$ has rank $6/6$. Using $\mathrm{Ext}^2(j_*\mathcal{O}_{\widetilde{C}}, \mathcal{O}_{X_4}) = H^2(\widetilde{C}, \mathcal{O}_{\widetilde{C}})^\vee = 0$ and $\mathrm{Hom}(I_{\widetilde{C}}, i_* I_{Z_2/S}) = 0$ unconditionally, naturality on $I_{\widetilde{C}}(L_0) \xrightarrow{b} \mathcal{E}_{\mathrm{Prym}}$ proves **$\mathrm{rank}\big(\kappa_{\mathcal{E}_{\mathrm{Prym}}}|_{\Delta_\theta(\Lambda^2 V)}\big) = 6/6$** — obstructed at **first order** in all 6 noncommutative directions! |
| **4. Opposite-Slope Pairs $(E_B, E_B^\vee)$ in $D^b(X_4, \alpha)$** | **`NO-GO` for Secant Locus** | $E_B$ ($+\lambda\theta$) and $E_B^\vee$ ($-\lambda\theta$) share $\alpha = +\lambda^2\Delta_\theta(\beta)$ ONLY on the **hyperbolic** locus ($\mathrm{span}\{\cosh(\lambda\theta), \sinh(\lambda\theta)\}$, $\mathrm{ch}_2/\mathrm{ch}_0 = +\lambda^2 > 0$). On ANY **secant** locus ($\cos(c\theta), \sin(c\theta)$, $\alpha_\beta = -c^2\Delta_\theta(\beta)$), BOTH are locked at $\kappa = -(\lambda^2 + c^2)\Delta_\theta(\beta)\cdot\mathrm{Id}$ ($\det = (\lambda^2 + c^2)^6 > 0$, full rank $6/6$ sign-lock!). |

---

## 1. Ruthless Audit of Escape Hatch (B): $(1,1,1,2)$ Polarization & $v = \sin\theta$ (`PROVED & VERIFIED BY SYMPY`)

Let $(Y_4, \theta)$ be a very general $(1,1,1,2)$-polarized abelian fourfold, realized via a degree-$2$ étale isogeny $f: Y_4 \to X_4$ to a very general PPAV $(X_4, \theta_X)$ with $\theta = f^*\theta_X$. *(Literature hygiene note: Casalaina-Martin–Zhang `arXiv:2002.09861` studies Eckardt cubic threefolds / cubic surface pairs, a codimension-$3$ locus inside $\mathcal{A}_4^{(1,1,1,2)}$, not very general $Y_4 \in \mathcal{A}_4^{(1,1,1,2)}$.)*

### 1.1 Full $K^0_{\mathrm{top}}(Y_4)$-Integrality, Exact Chern Classes, & Curve-Class Parity (`PROVED & VERIFIED BY SYMPY`)

In a symplectic basis $u_i = e_i \wedge f_i \in H^2(Y_4, \mathbb{Z})$ ($u_i^2 = 0$, $u_1 u_2 u_3 u_4 = [\mathrm{pt}_{Y_4}]$), $\theta = u_1 + u_2 + u_3 + 2u_4$:
1. **Primitive integral basis along $\theta$:**
   - $\gamma_1 = \theta$ ($\gcd = 1$, primitive),
   - $\gamma_2 = \frac{\theta^2}{2!} = u_1 u_2 + u_1 u_3 + u_2 u_3 + 2(u_1 + u_2 + u_3)u_4$ ($\gcd = 1$, primitive),
   - $\gamma_3 = \frac{\theta^3}{3!} = u_1 u_2 u_3 + 2(u_1 u_2 + u_1 u_3 + u_2 u_3)u_4$ ($\gcd = 1$, **integral and primitive!**),
   - $\gamma_4 = \frac{\theta^4}{4!} = 2 u_1 u_2 u_3 u_4 = 2[\mathrm{pt}_{Y_4}]$ (divisibility $D = 2$).
2. **Integrality of $v = \sin\theta = (0, \theta, 0, -\gamma_3, 0)$:**
   - Because $\mathrm{ch}: K^0_{\mathrm{top}}(Y_4) \xrightarrow{\sim} H^{\mathrm{even}}(Y_4, \mathbb{Z})$ is an isomorphism for every complex torus, $v = \sin\theta \in H^{\mathrm{even}}(Y_4, \mathbb{Z})$ admits an **integral topological $K$-theory lift**.
   - Exact Chern classes via Newton's identities ($\log c_t = \theta t + 2!(-\frac{\theta^3}{6})t^3$):
     $$c_1 = \theta, \qquad c_2 = \gamma_2, \qquad c_3 = -\gamma_3, \qquad c_4 = -7\gamma_4 = -14[\mathrm{pt}_{Y_4}],$$
     all strictly integral in $H^{2k}(Y_4, \mathbb{Z})$.
   - Exact Euler characteristics:
     $$\chi(\mathcal{E}(k\theta)) = \int_{Y_4} e^{k\theta}\sin\theta = 8k(k-1)(k+1) \in 48\mathbb{Z} \quad (\forall k \in \mathbb{Z}), \qquad \chi(\mathcal{E}, \mathcal{E}) = 16.$$
   - **Divisor twist obstruction:** For any divisor $D \in |\theta|$ and any line bundle $L \in \mathrm{Pic}(D) \cong \mathrm{Pic}(Y_4)$ (Lefschetz hyperplane theorem), $\mathrm{ch}_2(i_*\mathcal{O}_D(a\theta)) = (2a-1)\gamma_2 \neq 0$ (always odd!), so $v = \sin\theta$ cannot be realized by a pure line bundle on $D$; any realization differs from $i_*\mathcal{O}_D$ by an odd multiple of $\gamma_2 = \frac{\theta^2}{2}$ in $H^4$.
3. **Curve-class parity & Abel–Prym non-splitting:**
   - Under $f: Y_4 \to X_4$ ($\deg f = 2$), $f^*(\gamma_{3,X_4}) = \gamma_{3,Y_4}$ and $f_*(\gamma_{3,Y_4}) = 2\gamma_{3,X_4}$ (even on $X_4$), so EdGFS (`arXiv:2507.15704`) on $X_4$ does **not** directly forbid $\gamma_{3,Y_4}$ from being algebraic on $Y_4$.
   - **However, the Abel–Prym curve $\widetilde{C} \subset X_4$ does NOT split in $Y_4$:** The dual of the Abel–Prym map $\psi: \widetilde{C} \to X_4 = \mathrm{Prym}(\widetilde{C}/C_5)$ is the canonical **injective** inclusion $\psi^*: \widehat{X}_4 \cong P \hookrightarrow J(\widetilde{C})$. Hence for every nonzero 2-torsion bundle $\eta \in \widehat{X}_4[2] \setminus \{0\}$ defining $f: Y_4 \to X_4$, $\psi^*(\eta) \neq 0$ in $J(\widetilde{C})[2]$, so $f^{-1}(\widetilde{C})$ is an **irreducible** étale double cover of $\widetilde{C}$ of class $2\gamma_{3,Y_4}$. Whether $\gamma_{3,Y_4}$ itself is algebraic on very general $Y_4 \in \mathcal{A}_4^{(1,1,1,2)}$ remains `OPEN`, but we now prove it cannot rescue $[-1]$-equivariant DT4 or Perry semiregularity!

### 1.2 Theorem 1 (Determinant-Parity Floor Theorem on $(1,1,1,2)$ — Kills Escape Hatch B) (`PROVED & VERIFIED BY SYMPY / NO-GO`)

**Lemma 1 (Universal Determinant-Parity Identity).** *Let $A$ be any complex abelian fourfold and $\mathcal{E} \in D^b_{[-1]}(A)$ be any $[-1]$-equivariant complex (with ordinary linearization $\phi^2 = +\mathrm{id}$) of **even rank** $r = \mathrm{rk}(\mathcal{E}) \in 2\mathbb{Z}$. Then at every 2-torsion point $p \in A[2]$, the local eigenvalue $\epsilon_{\det(\mathcal{E})}(p) \in \{\pm 1\}$ of $[-1]$ on the fiber $\det(\mathcal{E})|_p$ satisfies:*
$$\epsilon_{\det(\mathcal{E})}(p) = (-1)^{(\tau_p(\mathcal{E}) - r)/2}.$$
*In particular, for any projective linearization $\phi^2 = \lambda\,\mathrm{id}$, rescaling $\widetilde{\phi} := \lambda^{-1/2}\phi$ preserves $\mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E})$ identically and satisfies the same identity.*

**Proof.** At $p \in A[2]$, let $H^j(\mathbf{L}i_p^*\mathcal{E}) = V_j^+ \oplus V_j^-$ with $\dim V_j^+ = a_j$, $\dim V_j^- = b_j$. Then $r = \sum_j (-1)^j(a_j + b_j)$ and $\tau_p(\mathcal{E}) = \sum_j (-1)^j(a_j - b_j) = r - 2\sum_j (-1)^j b_j$, so $\frac{\tau_p(\mathcal{E}) - r}{2} = -\sum_j (-1)^j b_j$. Meanwhile, $[-1]$ acts on $\det(\mathbf{L}i_p^*\mathcal{E}) = \bigotimes_j (\det H^j)^{(-1)^j}$ by $\prod_j (-1)^{(-1)^j b_j} = (-1)^{\sum_j (-1)^j b_j} = (-1)^{(\tau_p(\mathcal{E}) - r)/2}$. $\blacksquare$

**Theorem 1 (No-Go for Escape Hatch B on $(1,1,1,2)$).** *Let $(Y_4, \theta)$ be a $(1,1,1,2)$-polarized abelian fourfold and let $\mathcal{E} \in D^b_{[-1]}(Y_4)$ be **any** $[-1]$-equivariant (ordinary or projective) complex with $\mathrm{rk}(\mathcal{E}) = 0$ and $c_1(\mathcal{E}) = \theta$ (in particular, $v(\mathcal{E}) = \sin\theta$, $\chi(\mathcal{E}, \mathcal{E}) = 16$). Then:*
$$\mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E}) \ge \mathbf{28} > 12, \qquad \chi^+(\mathcal{E}, \mathcal{E}) \ge \mathbf{22}, \qquad \mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+}\big(\mathcal{M}^{[-1]}_{Y_4}(\sin\theta)\big) \le \mathbf{-4 < 0},$$
$$\mathrm{ext}^{2,+}(\mathcal{E}, \mathcal{E}) \ge \mathbf{20} > \mathbf{12} = \mathrm{rank}(o_v^+), \qquad \dim\ker(\sigma_{\mathcal{E}}^+) + \mathrm{rank}\big(\kappa_{\mathcal{E}}^+|_{\mathfrak{m}_4}\big) \ge \mathbf{8 > 0}.$$

**Proof.**
1. Since $c_1(\mathcal{E}) = \theta = f^*\theta_X$, the determinant $L := \det(\mathcal{E}) \in \mathrm{Pic}^\theta_{[-1]}(Y_4)$ is a symmetric line bundle of type $(1,1,1,2)$, hence $L \cong (f^* L_0) \otimes P_\chi$ for some character $\chi \in \widehat{Y}_4[2] = \mathrm{Hom}(Y_4[2], \{\pm 1\})$, with linearization $\epsilon_L(p) = \pm \epsilon_{L_0}(f(p))\,\chi(p)$.
2. On $X_4[2] \cong \mathbb{F}_2^8$, $W := f(Y_4[2]) = c^\perp$ is a hyperplane of size $128$ ($c \in X_4[2] \setminus \{0\}$). Exhaustive verification over all $255$ nonzero $c \in \mathbb{F}_2^8$ confirms:
   - $q_0(c) = 0$ ($135$ choices): $W$ has $(72\text{ even}, 56\text{ odd}) \implies Y_4[2]$ has $(144^+, 112^-)$ ($\mathrm{Tr}(H^0(L)) = +2$, type $2^+ \oplus 0^-$).
   - $q_0(c) = 1$ ($120$ choices): $W$ has $(64\text{ even}, 64\text{ odd}) \implies Y_4[2]$ has $(128^+, 128^-)$ ($\mathrm{Tr}(H^0(L)) = 0$, type $1^+ \oplus 1^-$).
   - For the $128$ characters $\chi$ with $\chi(\ker f) = -1$, translation by $\ker f$ swaps $\pm 1$ on $Y_4[2]$, forcing $(128^+, 128^-)$ identically.
3. Exhaustive check over all $256 \times 2 = 512$ symmetric linearizations of $\mathrm{Pic}^\theta(Y_4)$ (for both $q_0(c)=0$ and $q_0(c)=1$) gives the exact distribution of $\#\{p \in Y_4[2] : \epsilon_L(p) = -1\}$:
   $$\{112:\; 64,\qquad 128:\; 384,\qquad 144:\; 64\}.$$
   Hence $\#\{\epsilon_L(p) = -1\} \ge \mathbf{112}$ universally!
4. By Lemma 1 ($r = 0$), at every point $p \in Y_4[2]$ with $\epsilon_L(p) = -1$, we have $(-1)^{\tau_p(\mathcal{E})/2} = -1 \implies \tau_p(\mathcal{E}) \equiv 2 \pmod 4 \implies \tau_p(\mathcal{E})^2 \ge 4$. Therefore:
   $$\mathrm{Tr}_{[-1]^*}(\mathcal{E}, \mathcal{E}) = \frac{1}{16}\sum_{p \in Y_4[2]} \tau_p(\mathcal{E})^2 \ge \frac{112 \cdot 4}{16} = \mathbf{28}.$$
5. Consequently, $\chi^+ = \frac{16 + \mathrm{Tr}_{[-1]^*}}{2} \ge 22$, $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+} = 7 - \frac{1}{2}\chi^+ \le -4 < 0$, and $\mathrm{ext}^{2,+} = \chi^+ + 2\,\mathrm{ext}^{1,+} - 2 \ge 20 > 12 = \mathrm{rank}(o_v^+)$. $\blacksquare$

*(Remark: The same floor $\mathrm{Tr}_{[-1]^*} \ge 28$ holds for EVERY even-rank, odd-$c_1$ complex on $(1,1,1,2)$, since $\#\{\epsilon_L = +1\} \in \{112, 128, 144\}$ as well!)*

---

## 2. Steering Check 1: Even-Rank $2v = 2\cos\theta + 2\sin\theta$ on PPAV $X_4$ (`PROVED & VERIFIED BY SYMPY / NO-GO`)

For $2v = 2\cos\theta + 2\sin\theta$ on a very general PPAV $X_4 \in \mathcal{A}_4$ ($A = 2$, $B_0 = 2$, $m = 8$, $\chi(2v, 2v) = 64$, $\mathrm{rk} = 2$ = even):
- **Naive even-rank floor ($\mathrm{Tr}_{[-1]^*} \ge 0$):** $\chi^+ \ge \frac{64 + 0}{2} = \mathbf{32} \implies \mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+} \le \mathbf{-9}$, $\mathrm{ext}^{2,+} \ge \mathbf{30} > 12$.
- **Sharp Determinant-Parity floor (Lemma 1 with $r = 2 \equiv 2 \pmod 4$):** Since $c_1 = 2\theta$, $\det(\mathcal{E}) \cong L_0^{\otimes 2} \otimes P_\chi$ has $\epsilon_{\det(\mathcal{E})}(p) = \chi(p)$ (as $\epsilon_{L_0}(p)^2 = +1$). By Lemma 1, $\chi(p) = (-1)^{(\tau_p - 2)/2} = -(-1)^{\tau_p/2}$, so wherever $\chi(p) = +1$, $\tau_p(\mathcal{E}) \equiv 2 \pmod 4 \implies \tau_p(\mathcal{E})^2 \ge 4$:
  - **Nontrivial $\chi \neq 0$ ($128$ points with $\chi(p) = +1$):** $\mathrm{Tr}_{[-1]^*} \ge \frac{128 \cdot 4}{16} = \mathbf{32} \implies \chi^+ \ge \mathbf{48}$, $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+} \le \mathbf{-17}$, $\mathrm{ext}^{2,+} \ge \mathbf{46} > 12$.
  - **Trivial $\chi = 0$ ($256$ points with $\chi(p) = +1$):** $\mathrm{Tr}_{[-1]^*} \ge \frac{256 \cdot 4}{16} = \mathbf{64} \implies \chi^+ \ge \mathbf{64}$, $\mathrm{vdim}_{\mathbb{C}}^{\mathrm{red},+} \le \mathbf{-25}$, $\mathrm{ext}^{2,+} \ge \mathbf{62} > 12$.

Doubling $v \mapsto 2v$ strictly worsens both DT4 virtual dimension and the Perry semiregularity obstruction gap.

---

## 3. Exact First-Order Gerbe Obstruction on $\mathcal{E}_{\mathrm{Prym}}$ (Escape Hatch A) (`PROVED & VERIFIED BY SYMPY / NO-GO`)

Recall our explicit simple $[-1]$-equivariant complex $\mathcal{E}_{\mathrm{Prym}} \in D^b_{[-1]}(X_4)$ ($v = \cos\theta + \sin\theta$) from Round 15:
$$A \xrightarrow{\;b\;} \mathcal{E}_{\mathrm{Prym}} \xrightarrow{\;a\;} B[-1] \xrightarrow{\;\eta[-1]\;} A[1], \qquad A := I_{\widetilde{C}}(L_0), \quad B := i_* I_{Z_2/S}(L_0),$$
with $0 \to A \xrightarrow{\iota} L_0 \to j_*(L_0|_{\widetilde{C}}) \to 0$.

### 3.1 Exact Secant Gerbe Direction & Rank $6/6$ on $L_0$
Under HKR, $HH^2(X_4) = H^0(\Lambda^2 T_{X_4}) \oplus H^1(T_{X_4}) \oplus H^2(\mathcal{O}_{X_4})$, with $\iota_\beta(\gamma_2) = -\Delta_\theta(\beta) \in H^2(\mathcal{O}_{X_4})$:
- For $v = \cos\theta + \sin\theta = (1, \theta, \mathbf{-\gamma_2}, -\gamma_3, \gamma_4)$, vanishing of $o_v(\beta, 0, \alpha) = \iota_\beta(-\gamma_2) + \alpha + \cdots = \Delta_\theta(\beta) + \alpha + \cdots$ fixes the 6-dimensional secant-preserving gerbe subspace:
  $$\Delta_\theta(\Lambda^2 V) := \big\{u_\beta = (\beta, 0, \alpha_\beta) \in HH^2(X_4) : \alpha_\beta = -\Delta_\theta(\beta)\big\}.$$
- For $L_0 = \mathcal{O}_{X_4}(\Xi)$ (slope $\lambda = +1$, $\mathrm{At}(L_0) = \theta$),
  $$\kappa_{L_0}(u_\beta) = \big(-\Delta_\theta(\beta) + \alpha_\beta\big)\cdot\mathrm{id}_{L_0} = \mathbf{2\alpha_\beta \cdot \mathrm{id}_{L_0}} \in H^2(\mathcal{O}_{X_4})\cdot\mathrm{id}_{L_0} = \mathrm{Ext}^2(L_0, L_0),$$
  which has **full rank $6/6$** on $\Delta_\theta(\Lambda^2 V)$ (Jacobian $-2I_6$).

### 3.2 Theorem 2: Unconditional Full-Rank ($6/6$) First-Order Obstruction of $\mathcal{E}_{\mathrm{Prym}}$ (`PROVED / NO-GO`)

**Theorem 2.** *For every nonzero $u_\beta = (\beta, 0, \alpha_\beta) \in \Delta_\theta(\Lambda^2 V)$, $\kappa_{\mathcal{E}_{\mathrm{Prym}}}(u_\beta) \neq 0$ in $\mathrm{Ext}^2_{X_4}(\mathcal{E}_{\mathrm{Prym}}, \mathcal{E}_{\mathrm{Prym}})$. That is:*
$$\mathrm{rank}\Big(\kappa_{\mathcal{E}_{\mathrm{Prym}}}\big|_{\Delta_\theta(\Lambda^2 V)}\Big) = \mathbf{6/6}.$$
*In particular, $\mathcal{E}_{\mathrm{Prym}}$ admits **zero** first-order noncommutative/gerbe deformations along $\Delta_\theta(\Lambda^2 V)$ (killing Escape Hatch A for $\mathcal{E}_{\mathrm{Prym}}$ at first order, before Massey products or formality even enter).*

**Proof.** Every $u \in HH^2(X_4)$ defines a natural transformation $\kappa(u): \mathrm{id}_{D^b(X_4)} \Rightarrow [2]$, so $f[2] \circ \kappa_{\mathcal{F}}(u) = \kappa_{\mathcal{G}}(u) \circ f$ for every morphism $f: \mathcal{F} \to \mathcal{G}$.
1. **Step 1 ($\kappa_A|_{\Delta_\theta(\Lambda^2 V)}$ has rank $6/6$):** Naturality on $\iota: A \hookrightarrow L_0$ gives $\iota[2] \circ \kappa_A(u_\beta) = \kappa_{L_0}(u_\beta) \circ \iota = 2\alpha_\beta \cdot \iota$ in $\mathrm{Ext}^2(A, L_0)$. Applying $\mathrm{Hom}(-, L_0)$ to $0 \to A \xrightarrow{\iota} L_0 \to j_*(L_0|_{\widetilde{C}}) \to 0$ gives:
   $$\mathrm{Ext}^2_{X_4}(j_* L_0|_{\widetilde{C}}, L_0) \longrightarrow \mathrm{Ext}^2_{X_4}(L_0, L_0) \xrightarrow{\;-\circ\iota\;} \mathrm{Ext}^2_{X_4}(A, L_0).$$
   By Serre duality on $X_4$ ($\omega_{X_4} \cong \mathcal{O}_{X_4}$), $\mathrm{Ext}^2_{X_4}(j_* L_0|_{\widetilde{C}}, L_0) \cong \mathrm{Ext}^2_{X_4}(j_*\mathcal{O}_{\widetilde{C}}, \mathcal{O}_{X_4}) \cong H^2(\widetilde{C}, \mathcal{O}_{\widetilde{C}})^\vee = 0$ (since $\dim \widetilde{C} = 1$). Thus $-\circ\iota$ is **injective**, so $\kappa_A(u_\beta) \neq 0$ for all $\alpha_\beta \neq 0$.
2. **Step 2 ($b[2] \circ - : \mathrm{Ext}^2(A, A) \hookrightarrow \mathrm{Ext}^2(A, \mathcal{E}_{\mathrm{Prym}})$ is injective):** Shifting the triangle $A \xrightarrow{b} \mathcal{E}_{\mathrm{Prym}} \xrightarrow{a} B[-1] \xrightarrow{\eta[-1]} A[1]$ gives $B \xrightarrow{\eta} A[2] \xrightarrow{b[2]} \mathcal{E}_{\mathrm{Prym}}[2] \to B[1]$. Applying $\mathrm{Hom}(A, -)$ yields:
   $$\mathrm{Hom}_{X_4}(A, B) \xrightarrow{\;\eta\circ -\;} \mathrm{Ext}^2_{X_4}(A, A) \xrightarrow{\;b[2]\circ -\;} \mathrm{Ext}^2_{X_4}(A, \mathcal{E}_{\mathrm{Prym}}).$$
   We claim $\mathrm{Hom}_{X_4}(A, B) = \mathrm{Hom}_{X_4}(I_{\widetilde{C}}, i_* I_{Z_2/S}) = 0$ unconditionally (choosing $Z_2 \cap \widetilde{C} = \emptyset$): applying $\mathrm{Hom}(-, i_* I_{Z_2/S})$ to $0 \to I_{\widetilde{C}} \to \mathcal{O}_{X_4} \to j_*\mathcal{O}_{\widetilde{C}} \to 0$ gives
   $$H^0(S, I_{Z_2/S}) \longrightarrow \mathrm{Hom}_{X_4}(I_{\widetilde{C}}, i_* I_{Z_2/S}) \longrightarrow \mathrm{Ext}^1_{X_4}(j_*\mathcal{O}_{\widetilde{C}}, i_* I_{Z_2/S}).$$
   Here $H^0(S, I_{Z_2/S}) = 0$ ($S$ connected, $Z_2 \neq \emptyset$). When $S \cap \widetilde{C} = \emptyset$ (general $C_5$), $\mathrm{Ext}^1 = 0$ trivially; even if $S \cap \widetilde{C}$ is a nonempty 0-dimensional scheme (disjoint from $Z_2$), $\mathcal{O}_S$ is Cohen–Macaulay of dimension $2$ so $\mathrm{depth}_{I_{\widetilde{C}}}(\mathcal{O}_S) = 2$, forcing $\mathcal{H}om(\mathcal{O}_{\widetilde{C}}, \mathcal{O}_S) = \mathcal{E}xt^1(\mathcal{O}_{\widetilde{C}}, \mathcal{O}_S) = 0$ and hence $\mathrm{Ext}^1(j_*\mathcal{O}_{\widetilde{C}}, i_* I_{Z_2/S}) = 0$ by the local-to-global Ext spectral sequence.
3. **Step 3 (Conclusion):** By naturality on $b: A \to \mathcal{E}_{\mathrm{Prym}}$, $\kappa_{\mathcal{E}_{\mathrm{Prym}}}(u_\beta) \circ b = b[2] \circ \kappa_A(u_\beta) \neq 0$ for every nonzero $u_\beta \in \Delta_\theta(\Lambda^2 V)$. Hence $\kappa_{\mathcal{E}_{\mathrm{Prym}}}|_{\Delta_\theta(\Lambda^2 V)}$ has full rank $6/6$. $\blacksquare$

---

## 4. Steering Check 2: Opposite-Slope Pairs $(E_B, E_B^\vee)$ vs. Round 10 $(\lambda^2 + c^2)$ Sign-Lock (`PROVED & VERIFIED BY SYMPY / NO-GO`)

For $\alpha \in \mathrm{Br}(X_4)[2]$ ($\alpha^{-1} = \alpha$) and a 1-twisted semi-homogeneous bundle $E_B \in D^b(X_4, \alpha)$ of slope $+\lambda\theta$, its dual $E_B^\vee \in D^b(X_4, \alpha)$ has slope $-\lambda\theta$, and both satisfy:
$$\kappa_{E_B}(\beta, 0, \alpha') = \big(-\lambda^2 \Delta_\theta(\beta) + \alpha'\big)\cdot\mathrm{Id}_{E_B}, \qquad \kappa_{E_B^\vee}(\beta, 0, \alpha') = \big(-\lambda^2 \Delta_\theta(\beta) + \alpha'\big)\cdot\mathrm{Id}_{E_B^\vee}.$$
1. **Hyperbolic locus ($\alpha' = +\lambda^2\Delta_\theta(\beta)$):** Both $\kappa_{E_B}$ and $\kappa_{E_B^\vee}$ vanish identically on all $6/6$ dimensions, because any combination $p\cdot\mathrm{ch}^B(E_B) + q\cdot\mathrm{ch}^B(E_B^\vee) = r(p+q)\cosh(\lambda\theta) + r(p-q)\sinh(\lambda\theta)$ lies in the **hyperbolic** sector ($\mathrm{ch}_2/\mathrm{ch}_0 = +\lambda^2 > 0$, $\chi = 32 p q r^2 \lambda^4$), NOT the secant sector.
2. **Secant locus ($\alpha' = -c^2\Delta_\theta(\beta)$, preserving $A\cos(c\theta) + B_0\sin(c\theta)$ with $\mathrm{ch}_2/\mathrm{ch}_0 = -c^2 < 0$):** Substituting $\alpha' = -c^2\Delta_\theta(\beta)$ yields
   $$\kappa_{E_B}(\beta, 0, -c^2\Delta_\theta(\beta)) = -(\lambda^2 + c^2)\Delta_\theta(\beta)\cdot\mathrm{Id}_{E_B}, \qquad \det = (\lambda^2 + c^2)^6 > 0 \quad (\forall \lambda \in \mathbb{R},\; c \neq 0).$$
   Thus opposite-slope pairs $(E_B, E_B^\vee)$ **cannot** bypass the Round 10 $(\lambda^2 + c^2) > 0$ sign-lock: they are obstructed at full rank $6/6$ along the secant gerbe locus!

---

## 5. Strategic Synthesis for Lever B

**All $[-1]$-equivariant DT4 virtual-cycle routes, Perry equivariant semiregularity injectivity routes (both PPAV $X_4$ and $(1,1,1,2)$ $Y_4$), opposite-slope semi-homogeneous pairs, and first-order noncommutative deformations of $\mathcal{E}_{\mathrm{Prym}}$ are now unconditionally closed (`NO-GO`).**

The **only** remaining Lever B mechanism not killed by either the Determinant-Parity Floor or the $(\lambda^2 + c^2)$ Sign-Lock is:
- **Genuine non-semi-homogeneous / twisted deformation in $D^b(X_4, \alpha)$** ($\alpha \in \mathrm{Br}(X_4)[2]$, $\mathrm{rank}(\omega \bmod 2) = 2$) realizing the integral twisted vector $\mathrm{ch}^B(\mathcal{E}) = (2, 0, 0, \gamma_{\min}, \frac{1}{2}\mathrm{pt})$ (bypassing EdGFS via $f^*\mathcal{E}$ on $Y_4$), **deformed purely along the commutative moduli $T\mathcal{A}_4$ (NOT along $\Delta_\theta(\Lambda^2 V)$!)** via specialization to $A_3 \times E$ and Hotchkiss–Perry's CY3 reduced DT theory (`arXiv:2405.03315`) on $A_3$ — **or** pivoting away from $D^b(X_4)$ secant complexes toward a genuinely new geometric source of Weil classes.
