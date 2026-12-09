# Round 6 (Slot 2) Report: Dissecting Markman's $A_n \to A_{2n}$ Secant-Sheaf Machine at $n = 3$ vs. $n = 4$

**Verification Script:** `work/r6_markman_n3_vs_n4_secant.py` (all symbolic assertions exit `0`).

---

## Executive Verdict

We dissect Eyal Markman's $A_n \to A_{2n}$ secant-sheaf machine (`arXiv:2502.03415`) side-by-side at $n = 3$ (split Weil sixfolds) and $n = 4$ (split Weil eightfolds) via exact Spin representation theory, universal Fourier–Mukai convolution, Hochschild cohomology $HT^2(X_n)$, and Buchweitz–Flenner semiregularity. **The sharp answer to the Round 6 question is:**

1. **The $Q_6 \subset \mathbb{P}^7$ Mukai Quadric $q(v) = \chi(v, v)$ IS the Exact Structural Wall Separating $n = 3$ from $n = 4$ [PROVED & VERIFIED BY SYMPY]:**
   - At **$n = 3$**, $\mathbb{S}_+(\mathrm{Spin}(6)) = \mathbb{P}^3$ has **no** quadratic equation, and in the full Orlov–Mukai group $\mathrm{Spin}(6,6)$ on $H^{\mathrm{even}}(X_3)$ ($\dim = 32$), $\mathrm{Sec}_2(\mathbb{S}_+) = \mathbb{P}^{31}$ (**codimension $0$**) and $\Lambda^0 W \subset \Lambda^2(S_+)$ (the Mukai pairing is **skew-symmetric**, so $\chi(v,v) \equiv 0$ identically).
   - At **$n = 4$**, $\mathbb{S}_+(\mathrm{Spin}(8)) = Q_6 \subset \mathbb{P}^7$ is defined by the unique split-$(4,4)$ Pfaffian quadric $q(v) = 0$; in the full Orlov–Mukai group $\mathrm{Spin}(8,8)$ on $H^{\mathrm{even}}(X_4)$ ($\dim = 128$), $\mathrm{Sec}_2(\mathbb{S}_+)$ drops to **codimension $70$** ($\dim 57 \subset \mathbb{P}^{127}$), and **the scalar Mukai quadric $q(v) = \chi(v,v) \in \Lambda^0 W$ enters $\mathrm{Sym}^2(S_+)$** (restricting to the $Q_6$ quadric on $H^0 \oplus H^4 \oplus H^8 \cong S_+(\mathrm{Spin}(8))$).

2. **Exact Universal Convolution Produces $\mathrm{SU}(n,n)$-Invariant Weil Classes at BOTH $n = 3$ and $n = 4$ [PROVED & VERIFIED BY SYMPY]:**
   For any object $\mathcal{E} \in D^b(X_n)$ with 2-secant Mukai vector $v = e^{i\theta} + e^{-i\theta} = 2\cos(\theta)$ (rank $2$) or $v = \frac{1}{i}(e^{i\theta} - e^{-i\theta}) = 2\sin(\theta)$ (rank $0$), the symmetric translation-and-twist convolution $\mathcal{K}_{\mathcal{E}}^{\mathrm{sym}}$ on $X_n \times \hat{X}_n$ realizes the $\mathrm{Spin}(2n,2n)$-equivariant intertwiner $S_+ \otimes S_+ \to H^{\mathrm{even}}(X_n \times \hat{X}_n)$ and automatically yields a **real, $\mathrm{SU}(n,n)$-invariant** Chern character with **nonzero Weil class** $w_0 = w_+ + w_-$ in $\mathrm{ch}_n$:
   - **$n = 3$:** $\mathrm{ch}(\mathcal{K}_{\mathcal{E}}^{\mathrm{sym}}) = 8\gamma_1 - 2\gamma_3 + \frac{1}{2}\gamma_5 \pm (w_+ + w_-)$.
   - **$n = 4$:** $\mathrm{ch}(\mathcal{K}_{\mathcal{E}}^{\mathrm{sym}}) = 32\gamma_0 - 8\gamma_2 + 2\gamma_4 - \frac{1}{2}\gamma_6 + \frac{1}{8}\gamma_8 \pm (w_+ + w_-)$ (precisely $16e^{i\omega/2} + 16e^{-i\omega/2} \pm (w_+ + w_-)$!).

3. **Unconditional Rigidity of $\mathfrak{m}_n$-Invariant Mukai Vectors & Positive-Definiteness of $q(v)$ at $n = 4$ [PROVED & VERIFIED BY SYMPY]:**
   The $n^2$-dimensional Hochschild subspace $\mathfrak{m}_n = \mathrm{Sym}^2\mathbb{C}^n \oplus \Lambda^2\mathbb{C}^n \subset HT^2(X_n)$ tangent to $\mathcal{M}_n(K, \mathrm{split})$ (combining the $\binom{n+1}{2}$ polarized deformations of $(X_n,\theta)$ with the $\binom{n}{2}$ coupled bivector–gerbe twisted deformations) has an **exact 2-dimensional** simultaneous invariant subspace inside $\bigoplus_{p=0}^n H^{p,p}(X_n)$ (dim $20$ at $n=3$, dim $70$ at $n=4$):
   $$\Big(\bigoplus_{p=0}^n H^{p,p}(X_n)\Big)^{\mathfrak{m}_n} = \mathrm{span}_{\mathbb{C}}\big(\cos(\theta),\; \sin(\theta)\big).$$
   On this unique 2-dimensional space $v_{A,B} = A\cos(\theta) + B\sin(\theta)$ ($A, B \in \mathbb{Z}$ for $K^0$-integrality, $D = \int_{X_n}\frac{\theta^n}{n!} \ge 1$):
   - **At $n = 3$:** $q(v_{A,B}) \equiv 0$, so a semi-rigid sheaf ($\mathrm{ext}^1 = 2n = 6$) has $\mathrm{ext}^2 = \mathrm{ext}^1 = 6 = \dim(H^{0,2} \oplus H^{1,3}) = \mathrm{rank}(o_v)$: Buchweitz–Flenner semiregularity $\sigma: \mathbb{C}^6 \xrightarrow{\sim} \mathbb{C}^6$ is an **isomorphism** (unobstructed across all $9$ directions of $\mathcal{M}_3(K,\mathrm{split})$).
   - **At $n = 4$:** $q(v_{A,B}) = \chi(v_{A,B}, v_{A,B}) = 8 D (A^2 + B^2) > 0$ is **strictly positive definite**, forcing
     $$\mathrm{ext}^2(\mathcal{E}, \mathcal{E}) = 8 D (A^2 + B^2) + 2\,\mathrm{ext}^1(\mathcal{E}, \mathcal{E}) - 2 \;\ge\; 8 D (A^2 + B^2) + 14$$
     for every simple object $\mathcal{E} \in D^b(X_4)$.
     - For **every** $m := A^2 + B^2 \ge 2$ (all rank $|r| \ge 2$ bundles, all rank-$s \ge 2$ divisor sheaves) and **every** $D \ge 2$: $\mathrm{ext}^2 \ge 30 > 28 = \dim(H^{0,2} \oplus H^{1,3} \oplus H^{2,4})$, **unconditionally killing Buchweitz–Flenner semiregularity** **[NO-GO]**.
     - **Only the minimal $m = 1, D = 1$ micro-window** ($v = \cos(\theta)$ or $\sin(\theta)$, $\chi = 8$, $\mathrm{ext}^2 \ge 22 \le 28$) survives numerically — and neither vector is realizable by a rank-1 sheaf on a smooth codim-2 surface or a line bundle on a smooth divisor $S \in |\theta|$ **[OPEN micro-window for exotic objects in $D^b(X_4)$]**.

4. **No Escape via $\mathrm{Spin}(8)$ Triality, 3-Secant Vectors, or Indefinite $(3,1)$ Polarizations [PROVED & VERIFIED BY SYMPY / NO-GO]:**
   - **3-secant escape fails:** Adding $c\,[\mathrm{pt}]$ ($c = -8$) to $2\cos(\theta)$ kills $q(v) = 0$, but immediately leaves the 2-dimensional $\mathfrak{m}_4$-invariant plane, jumping $\mathrm{rank}(BG)$ from $6$ to **$12$** and killing all $6$ normal directions $\Lambda^2\mathbb{C}^4$ ($\dim\ker o_v: 16 \to 10$).
   - **$\mathrm{Spin}(8)$ triality fails:** Triality permutes $(V_8, q_V) \leftrightarrow (S_+, q_+) \leftrightarrow (S_-, q_-)$ by **isometries** preserving $Q_6 \subset \mathbb{P}^7$ and the positive-definiteness of $q$ on $\mathrm{span}(\cos\theta, \sin\theta)$.
   - **Indefinite $(3,1)$ escape fails:** Choosing $\theta = t_1 + t_2 + t_3 - t_4$ flips $\chi(v,v) = -32 < 0$, **but** $\mathrm{ch}(\mathcal{K}_{\mathcal{E}}^{\mathrm{sym}}) = -32\cos(\tilde{\omega}/2) + w_+ + w_-$ depends on the **indefinite** signature-$(6,2)$ class $\tilde{\omega} = \omega_1 + \omega_2 + \omega_3 - \omega_4$, which leaves the polarized moduli space $\mathcal{M}_4(K, \mathrm{split}, \omega)$ (intersecting it only in codimension $6$, $\dim = 3^2 + 1^2 = 10$).

---

## 1. Exact Comparison of $\mathbb{S}_+(\mathrm{Spin}(2n))$ and $\mathbb{S}_+(\mathrm{Spin}(2n, 2n))$ at $n = 2, 3, 4$ **[PROVED & VERIFIED BY SYMPY]**

On an abelian $n$-fold $X_n$, the Orlov–Mukai orthogonal space is $W_n = H^1(X_n, \mathbb{Q}) \oplus H^1(\hat{X}_n, \mathbb{Q}) = H^1(X_n \times \hat{X}_n, \mathbb{Q})$ ($\dim = 4n$, signature $(2n, 2n)$). Its Spin group $\mathrm{Spin}(2n, 2n)$ acts on $S_+ = H^{\mathrm{even}}(X_n, \mathbb{Q})$ ($\dim = 2^{2n-1}$), while the small Spin group $\mathrm{Spin}(2n)$ acts on $\Lambda^{\mathrm{even}} \mathbb{C}^n$ ($\dim = 2^{n-1}$; at $n = 4$, also realized on the diagonal subalgebra $H^0 \oplus H^4 \oplus H^8 \subset \mathbb{Q}[t_1,t_2,t_3,t_4]/(t_i^2)$).

For two transverse pure spinors $v_1, v_2 \in \mathbb{S}_+(\mathrm{Spin}(4n))$ with maximal isotropic annihilators $W_{\mathbb{C}} = L_1 \oplus L_2$, the stabilizer of $\{[v_1], [v_2]\}$ in $\mathrm{Spin}(4n, \mathbb{C})$ is $\mathrm{SL}(2n, \mathbb{C})$ (up to $\mathbb{Z}/2$, $\dim = 4n^2 - 1$), giving $\dim \mathrm{Sec}_2(\mathbb{S}_+) = \binom{4n}{2} - (4n^2 - 1) = 4n^2 - 2n + 1$ for $n \ge 3$.

| Invariant | $n = 2$ ($X_2$, Weil 4-folds) | $n = 3$ ($X_3$, Weil 6-folds) | $n = 4$ ($X_4$, Weil 8-folds) |
|---|:---:|:---:|:---:|
| Small $\mathbb{S}_+(\mathrm{Spin}(2n)) \subset \mathbb{P}(S_+)$ | $\mathbb{P}^1 \subset \mathbb{P}^1$ (codim $0$) | $\mathbb{P}^3 \subset \mathbb{P}^3$ (codim $0$, linear) | **$Q_6 \subset \mathbb{P}^7$ (codim $1$, quadric)** |
| Full Orlov–Mukai group $\mathrm{Spin}(2n,2n)$ | $\mathrm{Spin}(4,4)$ ($\dim 28$) | $\mathrm{Spin}(6,6)$ ($\dim 66$) | $\mathrm{Spin}(8,8)$ ($\dim 120$) |
| $\mathbb{P}(H^{\mathrm{even}}(X_n))$ | $\mathbb{P}^7$ ($\dim S_+ = 8$) | $\mathbb{P}^{31}$ ($\dim S_+ = 32$) | $\mathbb{P}^{127}$ ($\dim S_+ = 128$) |
| $\mathbb{S}_+ = \mathrm{OG}^+(2n, 4n)$ | $\dim 6$ (codim $1$) | $\dim 15$ (codim $16$) | $\dim 28$ (codim $99$) |
| $\mathrm{Sec}_2(\mathbb{S}_+) \subset \mathbb{P}(S_+)$ | $\dim 7$ (**codim $0$**) | $\dim 31$ (**codim $0$, exact fill**) | $\dim 57$ (**codim $70$**) |
| $\mathrm{Sym}^2(S_+)$ decomposition | $\Lambda^4_+(35) \oplus \Lambda^0(1)$ | $\Lambda^6_+(462) \oplus \Lambda^2(66)$ | $\Lambda^8_+(6435) \oplus \Lambda^4(1820) \oplus \mathbf{\Lambda^0(1)}$ |
| $\Lambda^2(S_+)$ decomposition | $\Lambda^2(28)$ | $\Lambda^4(495) \oplus \mathbf{\Lambda^0(1)}$ | $\Lambda^6(8008) \oplus \Lambda^2(120)$ |
| Scalar Mukai quadric $q(v)=\chi(v,v)$ | **Present** ($q \in \mathrm{Sym}^2$) | **ABSENT** ($\chi \equiv 0$, skew!) | **PRESENT** ($q \in \mathrm{Sym}^2$, restricts to $Q_6$) |

Two structural phenomena emerge simultaneously at $n = 4$:
1. **Codimension explosion of $\mathrm{Sec}_2(\mathbb{S}_+)$:** At $n = 3$, $\mathrm{Sec}_2(\mathbb{S}_+) = \mathbb{P}^{31}$ fills the entire projective Mukai space (generic vectors are uniquely 2-secant, off the Igusa quartic hypersurface $J_4 = 0$). At $n = 4$, $\mathrm{Sec}_2(\mathbb{S}_+) \subset \mathbb{P}^{127}$ has **codimension $70$**.
2. **Re-emergence of the scalar Mukai quadric $q(v) = \chi(v,v) \in \Lambda^0 W \subset \mathrm{Sym}^2(S_+)$:** Because the Mukai pairing $\langle v, w \rangle = \int_{X_n} v^\vee \wedge w$ has parity $(-1)^n$, it is **skew-symmetric** at $n = 3$ ($\chi(v,v) \equiv 0$) and **symmetric** at $n = 4$ (restricting on the 8-dimensional diagonal even space $H^0 \oplus H^4 \oplus H^8(X_4) \cong S_+(\mathrm{Spin}(8))$ to the exact split-signature $(4,4)$ quadric $Q_6 \subset \mathbb{P}^7$, verified by SymPy eigenvalues $\{-1:4, +1:4\}$).

---

## 2. Exact Universal Convolution $\mathcal{K}_{\mathcal{E}}^{\mathrm{sym}}$ on $X_n \times \hat{X}_n$ ($n = 3$ vs. $n = 4$) **[PROVED & VERIFIED BY SYMPY]**

Let $(X_n, \theta)$ be a principally polarized abelian $n$-fold with symplectic basis $\{x_j, y_j\}_{j=1}^n$ of $H^1(X_n, \mathbb{Z})$ ($\theta = \sum_{j=1}^n x_j \wedge y_j$), and let $\{a_j, b_j, \xi_j, \eta_j\}_{j=1}^n$ be the induced basis of $H^1(X_n \times \hat{X}_n, \mathbb{Z})$ with Poincaré class $c_1(\mathcal{P}) = \sum_{j=1}^n (x_j \wedge \eta_j - y_j \wedge \xi_j)$.

For any object $\mathcal{E} \in D^b(X_n)$ with Mukai vector $v = v(\mathcal{E})$, the translation-and-twist orbit $(a, \xi) \mapsto T_a^* \mathcal{E} \otimes \mathcal{P}_\xi$ defines the universal convolution object $\mathcal{K}_{\mathcal{E}} := \mathbf{R}p_{23*}\mathcal{R}\mathcal{H}om(p_1^*\mathcal{E},\, m_{12}^*\mathcal{E} \otimes p_{13}^*\mathcal{P}) \in D^b(X_n \times \hat{X}_n)$. Applying the symmetric Weyl/Heisenberg twist $\mathcal{K}_{\mathcal{E}}^{\mathrm{sym}} := \mathcal{K}_{\mathcal{E}} \otimes \mathcal{P}_{a,\xi}^{1/2}$ (equivalently using the symmetric shift $x \mapsto x \pm a/2$) gives by Grothendieck–Riemann–Roch:
$$\mathrm{ch}\big(\mathcal{K}_{\mathcal{E}}^{\mathrm{sym}}\big) = \exp\!\Big(\tfrac{1}{2} c_1(\mathcal{P}_{a,\xi})\Big) \int_{X_n} p_1^* v^\vee \wedge m_{12}^* v \wedge p_{13}^* \exp(c_1(\mathcal{P})).$$

### 2.1 Exact 1-Factor Integrals and Automatic $\mathrm{SU}(n,n)$-Invariance

On each 2-torus factor $(x_j, y_j)$ with pure spinors $v_\pm = e^{\pm i\theta}$, SymPy computes the four exact 1-factor integrals in terms of $\omega_j = a_j \wedge b_j + \xi_j \wedge \eta_j$:
$$I(+,+) = (a_j - i\xi_j) \wedge (b_j - i\eta_j) \in \Lambda^2 L_1, \qquad I(-,-) = (a_j + i\xi_j) \wedge (b_j + i\eta_j) \in \Lambda^2 L_2,$$
$$I(+,-) = -2i\,\exp\!\Big(-\frac{i}{2}\omega_j\Big), \qquad I(-,+) = +2i\,\exp\!\Big(+\frac{i}{2}\omega_j\Big).$$
Here $L_1 = \mathrm{span}_{\mathbb{C}}\{a_j - i\xi_j,\, b_j - i\eta_j\}_{j=1}^n$ and $L_2 = \overline{L_1}$ are the transverse maximal isotropic annihilators of $e^{i\theta}$ and $e^{-i\theta}$, defining the split Weil complex multiplication $\iota$ on $X_n \times \hat{X}_n$ with Weil classes $w_+ = \prod_{j=1}^n (a_j - i\xi_j)\wedge(b_j - i\eta_j)$ and $w_- = \overline{w_+}$.

Multiplying over $j = 1, \dots, n$ yields the **exact** Chern characters on $X_n \times \hat{X}_n$ ($\gamma_k := \omega^k/k!$):

- **At $n = 3$ (split Weil sixfold $X_3 \times \hat{X}_3$):**
  - $v = 2\cos(\theta) = 2 - \theta^2$ (rank $2$): $\mathrm{ch}(\mathcal{K}_{\mathcal{E}}^{\mathrm{sym}}) = 8\gamma_1 - 2\gamma_3 + \frac{1}{2}\gamma_5 + (w_+ + w_-)$.
  - $v = 2\sin(\theta) = 2\theta - \frac{1}{3}\theta^3$ (rank $0$): $\mathrm{ch}(\mathcal{K}_{\mathcal{E}}^{\mathrm{sym}}) = 8\gamma_1 - 2\gamma_3 + \frac{1}{2}\gamma_5 - (w_+ + w_-)$.
- **At $n = 4$ (split Weil eightfold $X_4 \times \hat{X}_4$):**
  - $v = 2\cos(\theta) = 2 - \theta^2 + \frac{1}{12}\theta^4$ (rank $2$):
    $$\mathrm{ch}(\mathcal{K}_{\mathcal{E}}^{\mathrm{sym}}) = 32\gamma_0 - 8\gamma_2 + 2\gamma_4 - \frac{1}{2}\gamma_6 + \frac{1}{8}\gamma_8 + (w_+ + w_-) = 16e^{i\omega/2} + 16e^{-i\omega/2} + w_+ + w_-.$$
  - $v = 2\sin(\theta) = 2\theta - \frac{1}{3}\theta^3$ (rank $0$):
    $$\mathrm{ch}(\mathcal{K}_{\mathcal{E}}^{\mathrm{sym}}) = 32\gamma_0 - 8\gamma_2 + 2\gamma_4 - \frac{1}{2}\gamma_6 + \frac{1}{8}\gamma_8 - (w_+ + w_-) = 16e^{i\omega/2} + 16e^{-i\omega/2} - (w_+ + w_-).$$

**Key Takeaway:** Markman's convolution machine **succeeds algebraically at both $n = 3$ and $n = 4$** in producing an $\mathrm{SU}(n,n)$-invariant class with nonzero Weil component $w_0 = w_+ + w_-$ in $\mathrm{ch}_n(\mathcal{K}_{\mathcal{E}}^{\mathrm{sym}}) \in H^{2n}(X_n \times \hat{X}_n, \mathbb{Q})$. Notice that at $n = 4$, it lands **directly** on the exact 4-pure-spinor $\mathrm{SU}(4,4)$-invariant family $r e^{i\omega/2} + r e^{-i\omega/2} \pm (w_+ + w_-)$ analyzed in Rounds 3–5.

---

## 3. Exact Hochschild Obstruction Map $o_v$ and Unconditional Rigidity of $\mathfrak{m}_n$-Invariants **[PROVED & VERIFIED BY SYMPY]**

The second Hochschild cohomology $HT^2(X_n) = H^0(\Lambda^2 T_{X_n}) \oplus H^1(T_{X_n}) \oplus H^2(\mathcal{O}_{X_n})$ ($\dim = \binom{2n}{2}$: $15$ at $n = 3$, $28$ at $n = 4$) acts on $v \in \bigoplus_{p=0}^n H^{p,p}(X_n)$ via the obstruction map
$$o_v : HT^2(X_n) \longrightarrow H^{\mathrm{even}}_{q-p=2}(X_n) = \bigoplus_{p=0}^{n-2} H^{p, p+2}(X_n).$$
Explicit matrix computation in SymPy for $v = 2\cos(\theta)$ and $v = 2\sin(\theta)$ establishes an exact orthogonal block decomposition at both $n = 3$ and $n = 4$:

| $n$ | $\dim HT^2(X_n)$ | $\dim H^{\mathrm{even}}_{q-p=2}$ | $\mathrm{rank}(o_v|_{H^1(T)})$ | $\mathrm{rank}(o_v|_{BG})$ | Total $\mathrm{rank}(o_v)$ | $\dim\ker(o_v)$ | Decomposition of $\ker(o_v) = \mathfrak{m}_n$ |
|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---|
| $3$ | $15$ | $6$ | $3$ | $3$ | **$6$** (surjective!) | **$9 = \dim\mathcal{M}_3$** | $\mathrm{Sym}^2\mathbb{C}^3\;(6) \;\oplus\; \Lambda^2\mathbb{C}^3\;(3)$ |
| $4$ | $28$ | $28$ | $6$ | $6$ | **$12$** (not surjective) | **$16 = \dim\mathcal{M}_4$** | $\mathrm{Sym}^2\mathbb{C}^4\;(10) \;\oplus\; \Lambda^2\mathbb{C}^4\;(6)$ |

In both dimensions, $\ker(o_v) = \mathfrak{m}_n$ matches $T_0 \mathcal{M}_n(K, \mathrm{split})$ **exactly**: $\mathrm{Sym}^2\mathbb{C}^n \subset H^1(T_{X_n})$ gives the polarized deformations of $(X_n, \theta)$ ($\dim \mathcal{A}_n = \binom{n+1}{2}$), while the $\binom{n}{2}$ coupled (bivector + gerbe) classes $\iota_{dz_a}\iota_{dz_b} + (d\bar{z}_a \wedge d\bar{z}_b)\wedge$ ($\Lambda^2\mathbb{C}^n$) provide the exact $\binom{n}{2}$ twisted normal directions off the Siegel wall $\mathcal{A}_n \subset \mathcal{M}_n(K, \mathrm{split})$.

### Theorem (Unconditional Rigidity of $\mathfrak{m}_n$-Invariant Mukai Vectors) **[PROVED & VERIFIED BY SYMPY]**
*Inside the entire Hodge $(p,p)$-cohomology $\bigoplus_{p=0}^n H^{p,p}(X_n, \mathbb{C})$ ($\dim = 20$ at $n = 3$, $\dim = 70$ at $n = 4$), the simultaneous kernel of all $n^2$ generators of $\mathfrak{m}_n \subset HT^2(X_n)$ is **strictly 2-dimensional**:*
$$\Big(\bigoplus_{p=0}^n H^{p,p}(X_n, \mathbb{C})\Big)^{\mathfrak{m}_n} = \mathrm{span}_{\mathbb{C}}\big(\cos(\theta),\; \sin(\theta)\big) = \mathrm{span}_{\mathbb{C}}\big(e^{i\theta},\; e^{-i\theta}\big).$$
*Moreover, on the real $\mathfrak{m}_n$-invariant plane $v_{A,B} = A\cos(\theta) + B\sin(\theta)$ ($A, B \in \mathbb{R}$, principally polarized $D = \int_{X_n}\frac{\theta^n}{n!} = 1$):*
$$q(v_{A,B}) = \chi(v_{A,B}, v_{A,B}) = \begin{cases} 0 & (n = 3), \\ 8D\,(A^2 + B^2) > 0 & (n = 4,\; (A,B) \neq (0,0)). \end{cases}$$

**Proof:** Exact nullspace computation over $\mathbb{Q}$ in SymPy (`compute_mn_invariants(3)` and `compute_mn_invariants(4)` in `work/r6_markman_n3_vs_n4_secant.py`). $\blacksquare$

---

## 4. The Crucial Semiregularity Test & Why Every Escape at $n = 4$ Fails **[PROVED & VERIFIED BY SYMPY / NO-GO]**

### 4.1 Why $n = 3$ Succeeds vs. Why $n = 4$ Hits the $Q_6$ Quadric Wall

For any simple object $\mathcal{E} \in D^b(X_n)$ ($\mathrm{ext}^0(\mathcal{E}, \mathcal{E}) = 1$), translations and $\mathrm{Pic}^0$-twists always force $\mathrm{ext}^1(\mathcal{E}, \mathcal{E}) \ge 2n$.

- **At $n = 3$ (Why Markman's Proof Works):**
  Because $q(v) = \chi(v, v) \equiv 0$, Serre duality on $X_3$ gives $\mathrm{ext}^2(\mathcal{E}, \mathcal{E}) = \mathrm{ext}^1(\mathcal{E}, \mathcal{E})$. A semi-rigid (modular) sheaf on $X_3$ attains $\mathrm{ext}^1(\mathcal{E}, \mathcal{E}) = 2(3) = 6$, hence
  $$\mathrm{ext}^2(\mathcal{E}, \mathcal{E}) = 6 = \dim\big(H^{0,2}(X_3) \oplus H^{1,3}(X_3)\big) = \mathrm{rank}(o_v).$$
  Therefore, the Buchweitz–Flenner semiregularity map $\sigma: \mathrm{Ext}^2(\mathcal{E}, \mathcal{E}) \xrightarrow{\sim} H^{0,2}(X_3) \oplus H^{1,3}(X_3)$ is an **isomorphism $\mathbb{C}^6 \xrightarrow{\sim} \mathbb{C}^6$**, guaranteeing unobstructed deformation of $\mathcal{E}$ across all $9$ directions of $\mathcal{M}_3(K, \mathrm{split})$.

- **At $n = 4$ (The $Q_6$ Quadric Wall):**
  By Serre duality on $X_4$, $\chi(\mathcal{E}, \mathcal{E}) = 2\,\mathrm{ext}^0 - 2\,\mathrm{ext}^1 + \mathrm{ext}^2$. By the Rigidity Theorem above, any integral $\mathfrak{m}_4$-invariant Mukai vector has the form $v_{A,B} = A\cos(\theta) + B\sin(\theta)$ with $A, B \in \mathbb{Z}$ (since $\gamma_k = \theta^k/k! \in H^{2k}(X_4, \mathbb{Z})$ is primitive integral) and $m := A^2 + B^2 \in \mathbb{Z}_{\ge 1}$. Hence **every** simple object $\mathcal{E} \in D^b(X_4)$ realizing $v_{A,B}$ obeys the unconditional lower bound:
  $$\mathrm{ext}^2(\mathcal{E}, \mathcal{E}) = 8 D m + 2\,\mathrm{ext}^1(\mathcal{E}, \mathcal{E}) - 2 \;\ge\; 8 D m + 14.$$
  Comparing against the $28$-dimensional semiregularity codomain $H^{0,2}(X_4) \oplus H^{1,3}(X_4) \oplus H^{2,4}(X_4)$ ($6 + 16 + 6 = 28$):
  1. **Unconditional Semiregularity No-Go for $D m \ge 2$ [NO-GO]:** Whenever $m = A^2 + B^2 \ge 2$ (which covers **every** bundle of rank $|r| \ge 2$, **every** divisor sheaf of rank $s \ge 2$, and **every** mixed $(A \neq 0, B \neq 0)$ vector) OR whenever the polarization has degree $D \ge 2$:
     $$\mathrm{ext}^2(\mathcal{E}, \mathcal{E}) \ge 16 + 14 = 30 > 28 \implies \dim\ker(\sigma) \ge 8 D m - 14 \ge 2.$$
     Buchweitz–Flenner semiregularity **fails unconditionally** — strictly because the scalar Mukai quadric $q(v) = 8Dm > 0$ inflates $\mathrm{ext}^2(\mathcal{E}, \mathcal{E})$ past the $28$-dimensional codomain!
  2. **The Minimal $m = 1, D = 1$ Micro-Window [OPEN]:** Only two integral vectors on a principally polarized $X_4$ ($D = 1$) fit below $\dim = 28$:
     - $v = \cos(\theta) = 1 - \frac{\theta^2}{2} + \frac{\theta^4}{24}$ ($r = 1$, $\chi = 8$, $\mathrm{ext}^2 \ge 22$);
     - $v = \sin(\theta) = \theta - \frac{\theta^3}{6}$ ($r = 0$, $c_1 = \theta$, $\chi = 8$, $\mathrm{ext}^2 \ge 22$).
     Neither is realizable by standard rank-1 geometry: a smooth divisor $S \in |\theta|$ with a centered line bundle $M$ ($c_1(M) = \theta/2$) has $\mathrm{ch}_3(i_* M) = +\frac{1}{24}\theta^3 \neq -\frac{1}{6}\theta^3$ (wrong sign), and a smooth complete-intersection surface $Z$ has $\mathrm{ch}_4(\mathcal{I}_Z) = -\chi(\mathcal{O}_Z)[\mathrm{pt}] < 0 \neq +[\mathrm{pt}]$ (wrong sign). Thus any realization of the $m = 1, D = 1$ micro-window requires an **exotic simple object $\mathcal{E} \in D^b(X_4)$** (a non-trivial complex or singular/non-reduced sheaf) with $\mathrm{ext}^1 \in \{8, 9, 10, 11\}$ and injective $\sigma: \mathrm{Ext}^2(\mathcal{E}, \mathcal{E}) \hookrightarrow H^{0,2} \oplus H^{1,3} \oplus H^{2,4}$.

### 4.2 Why 3-Secant Vectors, $\mathrm{Spin}(8)$ Triality, and Indefinite $(3,1)$ Polarizations Do Not Open a Loophole **[PROVED & VERIFIED BY SYMPY / NO-GO]**

1. **3-Secant Escape ($q(v) = 0$) Kills All 6 Normal Directions [NO-GO]:**
   Trying to kill the Mukai quadric $q(v) = 32$ of $v = 2\cos(\theta)$ by adding a 3rd pure spinor (skyscraper sheaf) $v_{\mathrm{3sec}} = e^{i\theta} + e^{-i\theta} + c\,[\mathrm{pt}]$ solves $q(v_{\mathrm{3sec}}) = 4c + 32 = 0$ at $c = -8$. However, by our Rigidity Theorem, $v_{\mathrm{3sec}} \notin \mathrm{span}(\cos\theta, \sin\theta)$ cannot be $\mathfrak{m}_4$-invariant. Explicit SymPy computation confirms that for **any** $c \neq 0$, $\mathrm{rank}(o_v|_{BG})$ jumps from $6$ to **$12$** (full rank on $H^0(\Lambda^2 T) \oplus H^2(\mathcal{O})$), destroying all $6$ twisted normal directions $\Lambda^2\mathbb{C}^4$ and collapsing $\dim\ker(o_v)$ from $16$ to **$10$** (trapping the object on the Siegel wall $\mathcal{A}_4$). Furthermore, the convolution terms involving $[\mathrm{pt}]$ produce $[pt_{X_4}] = \prod_{j=1}^4 a_j \wedge b_j$, breaking $\mathrm{SU}(4,4)$-invariance on $X_4 \times \hat{X}_4$.

2. **$\mathrm{Spin}(8)$ Triality Preserves the Quadric Wall [NO-GO]:**
   The outer automorphism group $S_3$ of $\mathrm{Spin}(8)$ permutes the three 8-dimensional representations $(V_8, q_V)$, $(S_+, q_+)$, and $(S_-, q_-)$ as **isometric** quadratic spaces. Triality maps the quadric $Q_6 \subset \mathbb{P}(S_+)$ onto the isomorphic quadrics in $\mathbb{P}(V_8)$ and $\mathbb{P}(S_-)$; it **never** eliminates the quadratic invariant $q(v) = \chi(v, v) = 8D(A^2+B^2) > 0$ on the $\mathfrak{m}_4$-invariant plane, nor does it extend to an automorphism of the full Orlov–Mukai group $\mathrm{Spin}(8,8)$ (whose Dynkin diagram $D_8$ has only $\mathbb{Z}/2$ outer automorphism $S_+ \leftrightarrow S_-$, not $S_3$).

3. **Indefinite $(3,1)$ Polarization Escape Leaves the Polarized Moduli Space [NO-GO]:**
   Replacing $\theta$ by the indefinite $(3,1)$ class $\theta_{3,1} = x_1 \wedge y_1 + x_2 \wedge y_2 + x_3 \wedge y_3 - x_4 \wedge y_4$ on $X_4$ flips $\mathrm{Pf}(\theta_{3,1}) = -1$, yielding $q(2\cos\theta_{3,1}) = -32 < 0$ (which removes the $\mathrm{ext}^2 > 28$ lower bound!) while preserving $\dim\ker(o_v) = 16$. However, exact 1-factor SymPy integration shows $I(+,-; s=-1) = (+2i)\exp(+\frac{i}{2}\omega_4)$, so the convolution produces
   $$\mathrm{ch}(\mathcal{K}_{\mathcal{E}}^{\mathrm{sym}}) = -32\cos(\tilde{\omega}/2) + (w_+ + w_-), \qquad \tilde{\omega} := \omega_1 + \omega_2 + \omega_3 - \omega_4.$$
   Because $\tilde{\omega}$ has **indefinite** signature $(6,2)$ rather than positive-definite signature $(8,0)$, the 16-dimensional deformation family preserving $\tilde{\omega}$ leaves the projective/polarized locus (deforming into non-algebraic complex tori), intersecting the polarized moduli space $\mathcal{M}_4(K, \mathrm{split}, \omega)$ only in the **codimension-6** block-diagonal locus ($\dim = 3^2 + 1^2 = 10$).

---

## 5. Exact Surviving Frontier **[OPEN]**

Round 6 sharply pinpoints the **exact** reason Markman's $A_n \to A_{2n}$ secant-sheaf machine works at $n = 3$ and stalls at $n = 4$:
- **It is NOT the algebraic convolution step** (which works cleanly at $n = 4$ and hits $16e^{i\omega/2} + 16e^{-i\omega/2} \pm (w_+ + w_-)$), **NOR the Hochschild kernel dimension** ($\dim\ker o_v = 16 = \dim\mathcal{M}_4$ holds at $n = 4$).
- **It IS the re-emergence of the scalar Mukai quadric $q(v) = \chi(v,v) \in \Lambda^0 W \subset \mathrm{Sym}^2(S_+)$** (the $Q_6 \subset \mathbb{P}^7$ equation), which is strictly positive definite ($q = 8Dm > 0$) on the unique 2-dimensional $\mathfrak{m}_4$-invariant plane $\mathrm{span}(\cos\theta, \sin\theta)$ and forces $\mathrm{ext}^2(\mathcal{E}, \mathcal{E}) \ge 8Dm + 14 > 28$ for every $Dm \ge 2$.
- **Exact Surviving Micro-Window:** Within Markman's $X_4 \to X_4 \times \hat{X}_4$ framework, the **only** surviving candidate for Buchweitz–Flenner semiregularity is a **simple exotic derived object $\mathcal{E} \in D^b(X_4)$** on a principally polarized $X_4$ ($D = 1$) with minimal Mukai vector $v = \cos(\theta) = 1 - \frac{\theta^2}{2} + \frac{\theta^4}{24}$ or $v = \sin(\theta) = \theta - \frac{\theta^3}{6}$ ($\chi = 8$), $\mathrm{ext}^1(\mathcal{E}, \mathcal{E}) \in \{8, 9, 10, 11\}$, and injective semiregularity map $\sigma: \mathrm{Ext}^2(\mathcal{E}, \mathcal{E}) \hookrightarrow H^{0,2} \oplus H^{1,3} \oplus H^{2,4}$. Beyond that micro-window, any $n = 4$ extension must bypass Buchweitz–Flenner semiregularity (e.g., via higher-order unobstructedness / $L_\infty$-formality of $\mathrm{RHom}(\mathcal{E}, \mathcal{E})$ on the kernel of $\sigma$).
