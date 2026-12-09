# Round 5 (Slot 2) Report: Exact Integrality & Minimal Integral Multiple of `D2`, and Unconditional No-Go for Smoothing the Codimension-6 Wall on $A_4 \times \hat{A}_4$ via Semi-Homogeneous Extensions

**Verification Script:** `work/r5_d2_integrality_and_smoothing.py` (all symbolic assertions exit `0`).

---

## Executive Verdict

We determine the exact Chern classes and three-tier integrality thresholds of Round 3/4's 5-pure-spinor Mukai vector `D2`, and we prove an **unconditional all-orders No-Go Theorem** for smoothing the codimension-6 Siegel wall $\mathcal{A}_4 \subset \mathcal{M}_4(K, \mathrm{split})$ via extensions of line or semi-homogeneous bundles on $A_4 \times \hat{A}_4$:

1. **Exact Chern Classes & Three-Tier Integrality of `D2` [PROVED & VERIFIED BY SYMPY]:**
   In the integral basis $\gamma_k := \frac{\omega^k}{k!} \in H^{2k}(A_8, \mathbb{Z})$ ($D = \int_{A_8} \gamma_8 = 1$) and $w = w_0 = w_+ + w_-$ ($w^2 = 2\gamma_8$, $\omega \wedge w = 0$), the exact Chern classes of $v = m \cdot v(\mathrm{D2})$ (rank $r = 8m$) are $c_1 = c_3 = c_5 = c_7 = 0$ and
   $$c_2 = 2m\,\gamma_2, \qquad c_4 = 3m(4m-1)\,\gamma_4 - 6m\,w, \qquad c_6 = 15m(2m-1)(4m-1)\,\gamma_6,$$
   $$c_8 = \frac{3m}{2}\big(1120m^3 - 1680m^2 + 794m + 7035\big)\,\gamma_8.$$
   Because $\mathrm{ch}: K^0(A_8) \xrightarrow{\sim} H^{\mathrm{even}}(A_8, \mathbb{Z})$ is a ring isomorphism on a complex torus, **Chern-class integrality ($c_k \in H^{2k}(A_8, \mathbb{Z})$) is strictly weaker than topological $K$-theory / Riemann–Roch integrality**:
   - **Abstract $c_k \in \mathbb{Z}[\gamma, w]$:** minimal $m = 2$ (rank $16$), yet $\chi(2\cdot\mathrm{D2}) = -\frac{67}{16} \notin \mathbb{Z}$ (**impossible as any $K^0$-class or sheaf!**).
   - **True $\mathbb{Z}[i]$-lattice $c_k \in H^*(A_8, \mathbb{Z})$:** on a principally polarized split Weil eightfold ($\mathcal{O}_K = \mathbb{Z}[i]$), the primitive integral Weil class $w_{\mathrm{prim}} = \mathrm{Re}(\prod_{a=1}^4 z_a \wedge w_a) \in H^8(A_8, \mathbb{Z})$ has $q(w_{\mathrm{prim}}) = 128$ and $w_0 = \frac{1}{8} w_{\mathrm{prim}}$ ($q(w_0) = 2$), forcing $4 \mid m$ ($m = 4$, rank $32$) for $c_4 \in H^8(A_8, \mathbb{Z})$.
   - **Riemann–Roch & $K^0(A_8)$ integrality ($\chi(E \otimes \mathcal{O}(k\omega)) \in \mathbb{Z}\;\forall k \in \mathbb{Z} \iff \mathrm{ch}(E) \in H^{\mathrm{even}}(A_8, \mathbb{Z})$):**
     $$\chi(m\cdot\mathrm{D2}\otimes\mathcal{O}(k\omega)) = \frac{m}{32}\big(256k^8 - 1792k^6 + 1120k^4 - 112k^2 - 67\big)$$
     forces **$m_{\min} = 32$** (**minimal rank $r_{\min} = 256$**), which simultaneously makes $32 w_0 = 4 w_{\mathrm{prim}} \in H^8(A_8, \mathbb{Z})$, all $\mathrm{ch}_k$, all $c_k$, and all $\chi(E(k\omega))$ integral. *(For `D1`, $m_{\min} = 4$, rank $16$ abstractly, and $m_{\min} = 8$, rank $32$ on the true $\mathbb{Z}[i]$-lattice.)*

2. **$\mathrm{SU}(4,4)$-Invariance Obstruction on Generic $A_4 \times \hat{A}_4$ [PROVED & VERIFIED BY SYMPY / NO-GO]:**
   On generic $A_4 \times \hat{A}_4$ ($\mathrm{NS}(A_8) = \mathbb{Z}\omega_1 \oplus \mathbb{Z}\omega_2 \oplus \mathbb{Z}\ell$), the $(6,2)_{V,\bar{V}}$-form $\ell_+^3 \wedge \ell_-$ is **linearly independent** of $\{\ell_+^2 \omega^2,\, \ell_+^2 \omega\delta,\, \ell_+^2 \delta^2\}$ in $H^8(A_8, \mathbb{C})$ ($\dim = 4$ vs $3$). Consequently, for **every** virtual combination $E_0 = \sum_i r_i [L_i] \in K^0(A_4 \times \hat{A}_4)$ of line or semi-homogeneous bundles, the coefficient of $\ell_+^3 \wedge \ell_-$ in $\mathrm{ch}_4(E_0)$ equals $4$ times the coefficient of $\ell_+^4/4!$. **No** direct sum, extension, or complex of line/semi-homogeneous bundles on generic $A_4 \times \hat{A}_4$ can ever have an $\mathrm{SU}(4,4)$-invariant $\mathrm{ch}_4$ with $P(\mathrm{ch}_4) \neq 0$ (and for actual bundles $r_i > 0$, even $\mathrm{ch}_2^{(4,0)} = (\sum r_i c_i^2)\frac{\ell_+^2}{2!} > 0$ never vanishes).

3. **All-Orders Mumford–Yoneda–Massey Smoothing No-Go on $A_4 \times \hat{A}_4$ and $(E \times E)^4$ [PROVED & VERIFIED BY SYMPY / NO-GO]:**
   - Along the $6$ skew-symmetric normal directions $\eta_Z \in \Lambda^2\mathbb{C}^4 \subset H^1(T_{A_8})$ to $\mathcal{A}_4 \subset \mathcal{M}_4(K, \mathrm{split})$, the Atiyah–Kodaira–Spencer map $\kappa_{\mathcal{P}}: \Lambda^2\mathbb{C}^4 \to H^{0,2}(A_8)$ is **injective** (rank $6/6$). For any direct sum $E_0 = \bigoplus_i L_i$ (e.g. $E_2 = \mathcal{P} \oplus \mathcal{P}^{-1}$ or $E_{\mathrm{sym}} = \bigoplus_{H_8} L_g$), even when $\mathrm{tr}(\kappa_{E_0}(\eta_Z)) = 0$, the full diagonal obstruction retains maximal rank ($6/6$ for $E_2$, $12/16$ for $E_{\mathrm{sym}}$).
   - Canceling $\kappa_{L_i}(\eta)$ via the Kuranishi / Yoneda bracket $\sum_{j \neq i} \alpha_{ij} \smile \alpha_{ji} \in \mathrm{Ext}^2(L_i, L_i)$ requires $\mathrm{Ext}^1(L_i[n_i], L_j[n_j]) \otimes \mathrm{Ext}^1(L_j[n_j], L_i[n_i]) \neq 0$. By **Mumford's Index Theorem** (and Mukai's isogeny pullback for semi-homogeneous bundles), this forces the Hermitian form $H(\mu_j - \mu_i)$ to have **rank $p + q \le 2$** (independent of the derived shifts $n_i, n_j$!).
   - On generic $A_4 \times \hat{A}_4$, every nonzero class $a\omega_1 + b\omega_2 + c\ell$ has Hermitian matrix $H(a,b,c) = I_4 \otimes \begin{pmatrix} a & ic \\ -ic & b \end{pmatrix}$ with all eigenvalue multiplicities divisible by $4$, so $p + q \in \{4, 8\} > 2$: **every** 2-cycle Yoneda pairing vanishes identically (even with arbitrary derived shifts!).
   - For unshifted line/semi-homogeneous bundles, $\mathrm{Ext}^1(L_i, L_j) \neq 0$ ($\mu_i \neq \mu_j$) forces signature $(4,0,4)$ ($H(\mu_j - \mu_i) \ge 0$ positive semidefinite, nonzero). Hence **no directed cycle of nonzero $\mathrm{Ext}^1$ of any length $k \ge 2$ exists**, and **all** diagonal Massey products $m_k(\alpha, \dots, \alpha)_{ii} \in \mathrm{Ext}^2(L_i, L_i)$ vanish identically.
   - Even on $(E \times E)^4$, every distinct pair $(L_g, L_{g'})$ in $E_{\mathrm{sym}}$ has signature $(2,2,4)$ or $(4,4,0)$, so $\mathrm{Ext}^1(E_{\mathrm{sym}}, E_{\mathrm{sym}})$ is **purely diagonal** ($\mathrm{Ext}^1(L_g, L_{g'}) = 0\;\forall g \neq g'$), and $p + q \in \{4, 8\} > 2$ kills all derived 2-cycles as well.

---

## 1. Exact Chern Classes, Riemann–Roch, and Three-Tier Integrality of `D2` **[PROVED & VERIFIED BY SYMPY]**

### 1.1 Exact Newton-Identity Chern Classes of $m \cdot v(\mathrm{D2})$

Recall from Rounds 3–4 the 5-pure-spinor Bogomolov-admissible Mukai vector `D2` on a principally polarized Weil eightfold $(A_8, \omega)$ ($D = \int_{A_8} \frac{\omega^8}{8!} = 1$):
$$v(\mathrm{D2}) = 4e^{i\omega/2} + 4e^{-i\omega/2} - \frac{17}{8}\frac{\omega^8}{8!} + w_+ + w_- = 8 - 2\gamma_2 + \frac{1}{2}\gamma_4 + w - \frac{1}{8}\gamma_6 - \frac{67}{32}\gamma_8,$$
where $\gamma_k := \frac{\omega^k}{k!} \in H^{2k}(A_8, \mathbb{Z})$ is the primitive integral basis of the $\omega$-algebra ($\gamma_a \gamma_b = \binom{a+b}{a}\gamma_{a+b}$ for $a+b \le 8$), $\gamma_a \cdot w = 0$ ($a \ge 1$), and $w^2 = 2\gamma_8$.

Applying Newton's identities $k\,c_k = \sum_{j=1}^k (-1)^{j-1} j!\, c_{k-j} \mathrm{ch}_j$ to $v = m \cdot v(\mathrm{D2})$ (cross-checked in SymPy by exact inverse Newton recovery of $\mathrm{ch}_0, \dots, \mathrm{ch}_8$) gives $c_1 = c_3 = c_5 = c_7 = 0$ and:
$$c_2(m\cdot\mathrm{D2}) = 2m\,\gamma_2,$$
$$c_4(m\cdot\mathrm{D2}) = 3m(4m - 1)\,\gamma_4 - 6m\,w,$$
$$c_6(m\cdot\mathrm{D2}) = 15m(2m - 1)(4m - 1)\,\gamma_6,$$
$$c_8(m\cdot\mathrm{D2}) = \frac{3m}{2}\big(1120m^3 - 1680m^2 + 794m + 7035\big)\,\gamma_8.$$

### 1.2 Why $c_k \in H^{2k}(A_8, \mathbb{Z})$ Is Strictly Weaker Than $K^0(A_8)$ / Riemann–Roch Integrality

Since $A_8 \cong (S^1)^{16}$ is a complex torus, $H^*(A_8, \mathbb{Z})$ is torsion-free and generated by $H^1(A_8, \mathbb{Z})$, so by the Künneth theorem in topological $K$-theory the Chern character
$$\mathrm{ch}: K^0(A_8) \xrightarrow{\;\sim\;} H^{\mathrm{even}}(A_8, \mathbb{Z})$$
is an **isomorphism of rings**. Every actual vector bundle or complex $E \in D^b(A_8)$ must therefore satisfy $\mathrm{ch}(E) \in H^{\mathrm{even}}(A_8, \mathbb{Z})$ — which is strictly stronger than $c_k(E) \in H^{2k}(A_8, \mathbb{Z})$.

Indeed, the Hirzebruch–Riemann–Roch Hilbert polynomial of $m \cdot v(\mathrm{D2})$ ($\mathrm{td}(A_8) = 1$) is:
$$\chi\big(m\cdot\mathrm{D2} \otimes \mathcal{O}(k\omega)\big) = \int_{A_8} m\cdot v(\mathrm{D2}) \cdot e^{k\omega} = \frac{m}{32}\big(256k^8 - 1792k^6 + 1120k^4 - 112k^2 - 67\big).$$
At $k = 0$, $\chi(m\cdot\mathrm{D2}) = -\frac{67m}{32} \in \mathbb{Z} \iff 32 \mid m$ (since $\gcd(67, 32) = 1$). Conversely, at $m = 32$, $\chi(32\cdot\mathrm{D2} \otimes \mathcal{O}(k\omega)) \in \mathbb{Z}$ for **all** $k \in \mathbb{Z}$, and every $\mathrm{ch}_k$ is integral.

### 1.3 True $\mathbb{Z}[i]$-Lattice Normalization of $w_0 \in H^8(A_8, \mathbb{Q})$

On a principally polarized split Weil eightfold $A_8 = A_4 \times \hat{A}_4$ with $\mathcal{O}_K = \mathbb{Z}[i]$, let $\{p_a, q_a, \hat{p}_a, \hat{q}_a\}_{a=1}^4$ be a $\mathbb{Z}$-basis of $H^1(A_8, \mathbb{Z})$ with $\iota(p_a) = \hat{p}_a$, $\iota(q_a) = \hat{q}_a$, $\omega = \sum_{a=1}^4 (p_a \wedge q_a + \hat{p}_a \wedge \hat{q}_a)$, and $\ell = c_1(\mathcal{P}) = \sum_{a=1}^4 (p_a \wedge \hat{q}_a - q_a \wedge \hat{p}_a)$. Setting $z_a = p_a - i\hat{p}_a$ and $z_{a+4} = q_a - i\hat{q}_a$ (an integral $\mathbb{Z}[i]$-basis of the $+i$-eigenspace $V$), we have $\ell_+ = \frac{i}{2}\sum_{a=1}^4 z_a \wedge z_{a+4}$, hence
$$w_0 = \frac{\ell_+^4}{4!} + \frac{\ell_-^4}{4!} = \frac{1}{8}\,\mathrm{Re}\!\left(\prod_{a=1}^4 (z_a \wedge z_{a+4})\right) = \frac{1}{8}\, w_{\mathrm{prim}}.$$
SymPy explicitly expands $w_{\mathrm{prim}}$ ($128$ exterior monomials with $\gcd = 1$, hence **primitive integral** in $H^8(A_8, \mathbb{Z})$) and verifies $q(w_{\mathrm{prim}}) = \int_{A_8} w_{\mathrm{prim}}^2 = 128$, recovering $q(w_0) = 128/64 = 2$.

| Candidate | Tier 1: $c_k \in \mathbb{Z}[\gamma, w]$ (abstract $w$) | Tier 2: $c_k \in H^*(A_8, \mathbb{Z})$ ($w_0 = \frac{1}{8}w_{\mathrm{prim}}$) | Tier 3: $\chi(E(k\omega)) \in \mathbb{Z}\;\forall k$ & $\mathrm{ch} \in H^{\mathrm{even}}(A_8, \mathbb{Z})$ |
|---|:---:|:---:|:---:|
| **`D2`** ($r = 8m$) | $m = 2$ ($r = 16$) | $m = 4$ ($r = 32$) | **$m = 32$ ($r = 256$)** |
| **`D1`** ($r = 4m$) | $m = 1$ ($r = 4$) | $m = 4$ ($r = 16$) | **$m = 8$ ($r = 32$)** ($m = 4$ abstractly) |

At the minimal $K^0$-integral multiple $m = 32$ ($r = 256$), `D2` has exact integral Chern character and Chern classes:
$$\mathrm{ch}(32\cdot\mathrm{D2}) = 256 - 64\gamma_2 + 16\gamma_4 + 4 w_{\mathrm{prim}} - 4\gamma_6 - 67\gamma_8,$$
$$c_2 = 64\gamma_2, \quad c_4 = 12{,}192\gamma_4 - 24 w_{\mathrm{prim}}, \quad c_6 = 3{,}840{,}480\gamma_6, \quad c_8 = 1{,}680{,}589{,}584\gamma_8.$$

---

## 2. $\mathrm{SU}(4,4)$-Invariance Obstruction on Generic $A_4 \times \hat{A}_4$ **[PROVED & VERIFIED BY SYMPY / NO-GO]**

On a generic split Weil eightfold $A_8 = A_4 \times \hat{A}_4$, the Néron–Severi group is 3-dimensional:
$$\mathrm{NS}(A_4 \times \hat{A}_4) = \mathbb{Z}\omega_1 \oplus \mathbb{Z}\omega_2 \oplus \mathbb{Z}\ell = \mathrm{span}_{\mathbb{Z}}\!\left(\tfrac{\omega+\delta}{2},\, \tfrac{\omega-\delta}{2},\, \ell\right),$$
where $\omega = \omega_1 + \omega_2$ and $\delta = \omega_1 - \omega_2$ have $(V, \bar{V})$-bidegree $(1,1)$, while $\ell = \ell_+ + \ell_-$ splits into $(2,0)$ and $(0,2)$ components.

**Theorem (No $\mathrm{SU}(4,4)$-Invariant Semi-Homogeneous Sum on Generic $A_4 \times \hat{A}_4$).**
*Let $E_0 = \sum_{i=1}^s r_i [L_i] \in K^0(A_4 \times \hat{A}_4)$ be any finite virtual combination (in particular, any direct sum, extension, or complex) of line or semi-homogeneous bundles on a generic split Weil eightfold $A_4 \times \hat{A}_4$, with slopes $B_i = t_i \omega + u_i \delta + c_i \ell \in \mathrm{NS}(A_8)_{\mathbb{Q}}$. Then:*
1. *If $E_0$ is an actual direct sum ($r_i > 0$), then $\mathrm{ch}_2(E_0)^{(4,0)} = \left(\sum_i r_i c_i^2\right)\frac{\ell_+^2}{2!} = 0 \implies c_i = 0\;\forall i \implies P(\mathrm{ch}_4(E_0)) = 0$.*
2. *Even allowing arbitrary signed ranks $r_i \in \mathbb{Q}$ (virtual bundles / complexes), if $\mathrm{ch}_4(E_0)$ is $\mathrm{SU}(4,4)$-invariant, then $P(\mathrm{ch}_4(E_0)) = 0$.*

**Proof.**
In $\mathrm{ch}_4(E_0) = \sum_i r_i \frac{(t_i\omega + u_i\delta + c_i\ell_+ + c_i\ell_-)^4}{4!}$, the $(8,0)_{V,\bar{V}}$-component is $\left(\sum_i r_i c_i^4\right)\frac{\ell_+^4}{4!}$, while the $(6,2)_{V,\bar{V}}$-component is
$$\mathrm{ch}_4(E_0)^{(6,2)} = \left(\sum_i r_i c_i^4\right)\frac{\ell_+^3}{3!}\wedge \ell_- \;+\; \frac{\ell_+^2}{2!}\wedge \sum_i r_i c_i^2 \frac{(t_i\omega + u_i\delta)^2}{2!}.$$
Direct exterior-algebra rank computation in $\Lambda^6 V \otimes \Lambda^2 \bar{V} \subset H^8(A_8, \mathbb{C})$ (verified in SymPy) proves:
$$\dim\mathrm{span}\big(\ell_+^2\omega^2,\; \ell_+^2\omega\delta,\; \ell_+^2\delta^2\big) = 3, \qquad \dim\mathrm{span}\big(\ell_+^3\ell_-,\; \ell_+^2\omega^2,\; \ell_+^2\omega\delta,\; \ell_+^2\delta^2\big) = 4.$$
Hence $\ell_+^3 \wedge \ell_-$ is **linearly independent** of all $(\omega, \delta)$-generated $(6,2)$-forms. Because $\mathrm{SU}(4,4)$-invariance of $\mathrm{ch}_4(E_0)$ requires $\mathrm{ch}_4(E_0)^{(6,2)} = 0$, it forces $\sum_i r_i c_i^4 = 0$, hence $P(\mathrm{ch}_4(E_0)) = 0$. $\blacksquare$

---

## 3. Exact Atiyah–Kodaira–Spencer Obstruction Along the 6 Normal Directions $\Lambda^2\mathbb{C}^4$ **[PROVED & VERIFIED BY SYMPY]**

Inside $\mathcal{M}_4(K, \mathrm{split})$ ($\dim_{\mathbb{C}} = 16$, tangent space $\mathfrak{p}^+ = \mathrm{Mat}_{4\times 4}(\mathbb{C})$), the Siegel locus $\mathcal{A}_4$ has tangent space $\mathrm{Sym}^2\mathbb{C}^4$ ($\dim = 10$) and normal bundle $N_{\mathcal{A}_4/\mathcal{M}_4} \cong \Lambda^2\mathbb{C}^4$ ($\dim = 6$), spanned by the $6$ skew-symmetric Kodaira–Spencer classes $\eta_{pq} \in H^1(A_8, T_{A_8})$ corresponding to $Z_{pq} = E_{pq} - E_{qp}$ ($1 \le p < q \le 4$).

For any line bundle $L$ on $A_8$, the first-order obstruction to deforming $L$ along $\eta_Z \in H^1(A_8, T_{A_8})$ is the Atiyah–Kodaira–Spencer contraction
$$\kappa_L(\eta_Z) = \mathrm{At}(L) \cup \eta_Z = X_Z(c_1(L)) \in H^{0,2}(A_8) = \mathrm{Ext}^2(L, L).$$
Direct symbolic computation on the $6$ basis directions $Z_{pq}$ ($1 \le p < q \le 4$) yields:
- **Poincaré bundle $\mathcal{P}$:** $\kappa_{\mathcal{P}}(\eta_{pq}) = X_{Z_{pq}}(\ell) = 2(f_p \wedge f_q - \bar{e}_p \wedge \bar{e}_q) \in H^{0,2}(A_8)$ (up to sign). The $6$ classes are linearly independent, so $\kappa_{\mathcal{P}}: \Lambda^2\mathbb{C}^4 \to H^{0,2}(A_8)$ is **injective (rank $6/6$)**.
- **Direct sum $E_0 = \bigoplus_{i=1}^s L_i$:** The Atiyah class is purely block-diagonal in $\mathrm{Ext}^2(E_0, E_0) = \bigoplus_i H^{0,2}(A_8) \oplus \bigoplus_{i \neq j} \mathrm{Ext}^2(L_j, L_i)$:
  $$\kappa_{E_0}(\eta_Z) = \mathrm{diag}\big(\kappa_{L_1}(\eta_Z), \dots, \kappa_{L_s}(\eta_Z)\big), \qquad \ker(\kappa_{E_0}) = \bigcap_{i=1}^s \ker(\kappa_{L_i}).$$
  In particular:
  - For $E_2 = \mathcal{P} \oplus \mathcal{P}^{-1}$, $\mathrm{tr}(\kappa_{E_2}(\eta_Z)) = X_Z(c_1(E_2)) = 0$ (unobstructed determinant), yet $\kappa_{E_2}(\eta_Z) = (\kappa_{\mathcal{P}}(\eta_Z), -\kappa_{\mathcal{P}}(\eta_Z))$ has **full rank $6/6$** on $\Lambda^2\mathbb{C}^4$.
  - For $E_{\mathrm{sym}} = \bigoplus_{g \in H_8} L_g$ on $(E \times E)^4$, $\mathrm{tr}(\kappa_{E_{\mathrm{sym}}}) = 0$, yet $\kappa_{E_{\mathrm{sym}}}: \mathfrak{p}^+ \to \bigoplus_{H_8} H^{0,2}(A_8)$ has **rank $12/16$** (kernel = the $4$ diagonal matrices only).

This reproduces and sharpens the obstruction-kernel principle of the archive (`technical_tracks.md` §1): taking direct sums can cancel the trace/determinant obstruction, but **never** removes the obstruction of any constituent summand.

---

## 4. Mumford's Index Theorem & All-Orders Yoneda–Massey Smoothing No-Go **[PROVED & VERIFIED BY SYMPY / NO-GO]**

To deform a direct sum $E_0 = \bigoplus_{i=1}^s L_i$ (or a shifted sum $\bigoplus_i L_i[n_i] \in D^b(A_8)$) off the codimension-6 wall $\mathcal{A}_4$ along $\eta \in \Lambda^2\mathbb{C}^4$, one must turn on non-diagonal extension classes $\alpha = (\alpha_{ij})_{i \neq j} \in \bigoplus_{i \neq j} \mathrm{Ext}^1(L_j[n_j], L_i[n_i])$ so that the diagonal Kuranishi / Massey obstruction equation
$$\kappa_{L_i}(\eta) + \sum_{j \neq i} \alpha_{ij} \smile \alpha_{ji} + \sum_{k \ge 3} m_k(\alpha, \dots, \alpha)_{ii} = 0 \qquad \text{in } \mathrm{Ext}^2(L_i, L_i) = H^{0,2}(A_8)$$
is solved for all $i$. We prove that **this mechanism fails unconditionally** on generic $A_4 \times \hat{A}_4$ (and on $E_{\mathrm{sym}}$).

### 4.1 Mumford–Mukai Index Criterion for Nonzero Yoneda Brackets

For two simple semi-homogeneous bundles $L_i, L_j$ on $A_8$ with slopes $\mu_i, \mu_j \in \mathrm{NS}(A_8)_{\mathbb{Q}}$, Mukai's theorem implies $L_i^\vee \otimes L_j$ is semi-homogeneous of slope $\delta_{ij} = \mu_j - \mu_i$, pulling back under an isogeny $\pi: \tilde{A}_8 \to A_8$ to $M^{\oplus r_i r_j}$ for a line bundle $M$ with $c_1(M) = N^2 \delta_{ij}$. Let $(p, q, z)$ ($p + q + z = 8$) be the signature (positive, negative, zero eigenvalue counts) of the Hermitian form $H(\delta_{ij})$ on $H^{1,0}(A_8) \cong \mathbb{C}^8$. By **Mumford's Index Theorem**:
$$H^k(A_8, L_i^\vee \otimes L_j) \neq 0 \implies q \le k \le q + z, \qquad H^k(A_8, L_j^\vee \otimes L_i) \neq 0 \implies p \le k \le p + z.$$

Now let $d := n_j - n_i \in \mathbb{Z}$ be any derived shift. For the Yoneda pairing
$$\mathrm{Ext}^1(L_i[n_i], L_j[n_j]) \otimes \mathrm{Ext}^1(L_j[n_j], L_i[n_i]) = H^{1+d}(L_i^\vee \otimes L_j) \otimes H^{1-d}(L_j^\vee \otimes L_i) \xrightarrow{\;\smile\;} H^{0,2}(A_8)$$
to be nonzero, we must simultaneously have $q \le 1 + d$ and $p \le 1 - d$. **Adding the two inequalities eliminates the shift $d$ completely:**
$$\mathrm{Ext}^1(L_i[n_i], L_j[n_j]) \otimes \mathrm{Ext}^1(L_j[n_j], L_i[n_i]) \neq 0 \implies \mathrm{rank}_{\mathbb{C}}\, H(\mu_j - \mu_i) = p + q \le 2.$$

### 4.2 Exhaustive Signature Table on Generic $A_4 \times \hat{A}_4$ and $E_{\mathrm{sym}}$

On generic $A_4 \times \hat{A}_4$, every class $a\omega_1 + b\omega_2 + c\ell \in \mathrm{NS}(A_8)_{\mathbb{Q}}$ has Hermitian matrix $H(a, b, c) = I_4 \otimes \begin{pmatrix} a & ic \\ -ic & b \end{pmatrix}$ on $\mathbb{C}^4 \oplus \mathbb{C}^4$, so **every eigenvalue has multiplicity divisible by $4$**. The $5$ exhaustive nonzero regimes are:

| Regime in $\mathrm{NS}(A_4 \times \hat{A}_4)_{\mathbb{Q}} \setminus \{0\}$ | Signature $(p, q, z)$ | $H^k(M) \neq 0$ | $H^k(M^{-1}) \neq 0$ | $p + q \le 2$? | $\mathrm{Ext}^1(M) \otimes \mathrm{Ext}^1(M^{-1})$ |
|---|:---:|:---:|:---:|:---:|:---:|
| $ab - c^2 > 0,\; a + b > 0$ | $(8, 0, 0)$ | $[0, 0]$ | $[8, 8]$ | **NO** ($8$) | **$0$** |
| $ab - c^2 > 0,\; a + b < 0$ | $(0, 8, 0)$ | $[8, 8]$ | $[0, 0]$ | **NO** ($8$) | **$0$** |
| $ab - c^2 < 0$ (e.g. $\mathcal{P}$, $c \neq 0$) | $(4, 4, 0)$ | $[4, 4]$ | $[4, 4]$ | **NO** ($8$) | **$0$** |
| $ab - c^2 = 0,\; a + b > 0$ (PSD) | $(4, 0, 4)$ | $[0, 4]$ | $[4, 8]$ | **NO** ($4$) | **$0$** |
| $ab - c^2 = 0,\; a + b < 0$ (NSD) | $(0, 4, 4)$ | $[4, 8]$ | $[0, 4]$ | **NO** ($4$) | **$0$** |

**Theorem (All-Orders Smoothing No-Go on Generic $A_4 \times \hat{A}_4$ & $E_{\mathrm{sym}}$).**
1. *For **any** pair of simple semi-homogeneous bundles $L_i, L_j$ with distinct slopes on generic $A_4 \times \hat{A}_4$, and **any** derived shifts $n_i, n_j \in \mathbb{Z}$, $\mathrm{Ext}^1(L_i[n_i], L_j[n_j]) \otimes \mathrm{Ext}^1(L_j[n_j], L_i[n_i]) = 0$. No first-order Yoneda bracket can cancel $\kappa_{L_i}(\eta)$.*
2. *For **unshifted** bundles ($n_i = 0$), $\mathrm{Ext}^1(L_i, L_j) \neq 0$ with $\mu_i \neq \mu_j$ forces signature $(4, 0, 4)$, i.e., $H(\mu_j - \mu_i) \ge 0$ (positive semidefinite, nonzero). Around any directed cycle $L_{i_1} \to L_{i_2} \to \dots \to L_{i_k} \to L_{i_1}$, $\sum_{r=1}^k H(\mu_{i_{r+1}} - \mu_{i_r}) = 0$ forces every $H(\mu_{i_{r+1}} - \mu_{i_r}) = 0$ (contradiction). Thus **no directed cycle of nonzero $\mathrm{Ext}^1$ of any length $k \ge 2$ exists** among distinct slopes: every iterated extension is strictly acyclic, and all diagonal Massey products $m_k(\alpha, \dots, \alpha)_{ii} \in \mathrm{Ext}^2(L_i, L_i)$ vanish identically. (Within a constant-slope block $\mu_i = \mu$, $\mathrm{tr}([\alpha, \beta]) = 0$ while $\mathrm{tr}(\kappa(\eta)) = r\cdot X_Z(\mu) \neq 0$.)*
3. *For $E_2 = \mathcal{P} \oplus \mathcal{P}^{-1}$ on $A_4 \times \hat{A}_4$ (signature $(4,4,0)$) and $E_{\mathrm{sym}} = \bigoplus_{g \in H_8} L_g$ on $(E \times E)^4$ (all distinct pairs have signature $(2,2,4)$ or $(4,4,0)$, verified over all $56$ ordered pairs in SymPy), $\mathrm{Ext}^1(L_i, L_j) = 0$ for **all** $i \neq j$ — the deformation space $\mathrm{Ext}^1(E_0, E_0)$ is **purely diagonal** — and $p + q \in \{4, 8\} > 2$ kills all derived-shifted 2-cycles as well.* $\blacksquare$

*(Remark on higher derived cycles: for a derived cycle of length $k$ with shifts $d_r = n_{r+1} - n_r$ summing to $0$, Mumford's bound gives $\sum_{r=1}^k q_r \le k$. Since $q_r \in \{0, 4, 8\}$ on generic $A_4 \times \hat{A}_4$, cycles of length $k = 2, 3$ are unconditionally impossible, while $k = 4$ requires three positive-semidefinite steps along a single rank-4 ray $M_0$ and one $(0,4,4)$ step — which still cannot achieve $\mathrm{SU}(4,4)$-invariance by Section 2.)*

---

## 5. Exact Surviving Frontier **[OPEN]**

Round 5 closes the entire split-locus extension/smoothing pathway on $A_4 \times \hat{A}_4$:
- **Minimal Integral Realization of `D2`:** Any topological $K^0$-class / sheaf realizing a multiple of `D2` requires at least **$m = 32$ (rank $r = 256$)**, with $\mathrm{ch}(32\cdot\mathrm{D2}) = 256 - 64\gamma_2 + 16\gamma_4 + 4 w_{\mathrm{prim}} - 4\gamma_6 - 67\gamma_8$; `D1` requires **$m = 8$ (rank $32$)** on the true $\mathbb{Z}[i]$-lattice.
- **No-Go for Semi-Homogeneous Gluing on $A_4 \times \hat{A}_4$ [NO-GO]:** Neither direct sums, nor unshifted iterated extensions of any length, nor derived-shifted 2-cycles of line/semi-homogeneous bundles on generic $A_4 \times \hat{A}_4$ (nor on $E_{\mathrm{sym}} \subset (E \times E)^4$) can cancel the Atiyah–Kodaira–Spencer obstruction along the $6$ normal directions $\Lambda^2\mathbb{C}^4$ or achieve $\mathrm{SU}(4,4)$-invariance of $\mathrm{ch}_4$.

**Next Target:** Any vector-bundle or derived-category realization of `D2` (at rank $\ge 256$) or `D1` (at rank $\ge 32$) must abandon semi-homogeneous constituents on $A_4 \times \hat{A}_4$ entirely and instead test **non-semi-homogeneous** objects (e.g., Fourier–Mukai transforms of **ideal sheaves / torsion sheaves supported on singular or higher-codimension subvarieties** of $A_4 \times \hat{A}_4$, or **non-abelian Yang–Mills / Hermitian–Einstein connections** with holonomy in $\mathrm{SU}(r)$ directly on a non-split or generic Weil eightfold).
