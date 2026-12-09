# Round 2 (Slot 2) Report: Beyond Centered Divisors — Derived, Fourier–Mukai, and Higher-Codimension Sheaves on Split Weil Eightfolds & Non-Split Sixfolds

**Verification Script:** `work/r2_derived_ext2_and_eightfold.py` (all symbolic assertions exit `0`).

---

## Executive Verdict

We push strictly past Round 1's **Hard Semiregularity No-Go Theorem** for centered divisor sheaves ($c = 1$) and determine the exact $\mathrm{ext}^2$, Hochschild obstruction, and Weil-certificate landscape across codimensions $c = 0, 1, 2$ on abelian $2n$-folds ($A_4, A_6, A_8$):

1. **Fourier–Mukai Cannot Rescue Centered Divisors [PROVED / NO-GO]:** Because $\Phi_{\mathcal{P}}: D^b(A) \xrightarrow{\sim} D^b(\hat{A})$ preserves $\mathrm{Ext}^k(E,E)$, $\chi(E,E)$, and intertwines the Buchweitz–Flenner semiregularity map $\sigma_E$, any locally free bundle $\hat{E} = \Phi_{\mathcal{P}}(E)$ obtained as a Fourier–Mukai transform of a centered divisor sheaf inherits the exact same $\mathrm{ext}^2 \gg 28$ blowup.
2. **Codimension-2 Complete Intersections Die by a *New* Trace-Obstruction Blowup [PROVED & VERIFIED BY SYMPY / NO-GO]:** Passing from codimension $1$ to codimension $2$ ($E = i_* V$ on $Z^{2n-2} \subset A_{2n}$) does **not** escape semiregularity blowup for ample complete intersections $Z = D_1 \cap D_2$: because $\Lambda^2 N_{Z/A} \cong K_Z = \mathcal{O}_Z(D_1 + D_2)$ is now nonzero and ample, the **trace summand alone** $\mathrm{Ext}^2_A(i_* \mathcal{O}_Z, i_* \mathcal{O}_Z)$ blows up via $E_2^{0,2} = H^0(Z, K_Z)$:
   - **$A_4$ ($\dim\mathrm{codom}(\sigma) = 28$):** $\mathrm{ext}^2(i_*\mathcal{O}_Z, i_*\mathcal{O}_Z) \ge 57 > 28$ even for minimal $(1,2)$ (and $207$ for $(2,2)$).
   - **$A_6$ ($\dim\mathrm{codom}(\sigma) = 495$):** $\mathrm{ext}^2(i_*\mathcal{O}_Z, i_*\mathcal{O}_Z) \ge 664 > 495$ even for minimal $(1,2)$ (and Lefschetz forces $\mathrm{Pic}(Z) \cong \mathrm{Pic}(A_6)$, killing $P(\mathrm{ch}_3(i_*V)) = 0$ outright).
   - **$A_8$ ($\dim\mathrm{codom}(\sigma) = 8008$):** $\mathrm{ext}^2(i_*\mathcal{O}_Z, i_*\mathcal{O}_Z) \ge 64{,}933 \gg 8008$ for all $(m_1, m_2) \ge (2,2)$ (only the non-centered minimal pair $(1,2)$ sits below $8008$ at $6269$).
   - Non-complete-intersection small-degree surfaces $S \subset A_4$ escape the $O(d^4)$ blowup ($\chi(E,E) = s^2 \int_{A_4}[S]^2$), **but** $\mathrm{ch}_2(E) = s[S]$ makes $P(\mathrm{ch}_2(E)) \neq 0$ **circular** (it presupposes an algebraic Weil surface $S$).
3. **Locally Free Vector Bundles ($c = 0$, rank $r > 0$) Escape Both No-Go Theorems [PROVED & VERIFIED BY SYMPY]:**
   - Their trace obstruction is fixed at $h^2(\mathcal{O}_A) = \binom{2n}{2}$ ($6$ on $A_4$, $15$ on $A_6$, $28$ on $A_8$) against an exponentially larger semiregularity codomain $\binom{4n}{2n-2}$ ($28$, $495$, $8008$).
   - By our **Universal Generic-Weil Euler Characteristic Formula**, the top normalized Chern character $2r\kappa_{2n}D$ freely cancels $+q(w) > 0$ to achieve $\chi(E,E) = 0$ (the Markman modular/spinorial regime).
   - We compute the exact Hochschild obstruction rank on $v = \exp(\omega) + qw$ for all $n \ge 2$: $\mathrm{rank}(o) = 5n^2 - 2n$ and $\dim\ker(o) = 3n^2$ ($n^2$ classical Weil moduli $+ 2n^2$ noncommutative directions).
4. **Eightfold Derived Weil Certificate [PROVED & VERIFIED BY SYMPY]:** Plugging $\chi_m = \chi(E, (a^m)^*E)$ of a locally free bundle on $A_8$ into the 5-term cycle certificate causes $O(10^{11})$ contamination from off-middle $\omega$-modes $\beta_1,\dots,\beta_4$. We derive the **exact 6-term Derived Weil Certificate** $Q_{\mathrm{der}}(E) = \sum_{m=0}^5 \tilde{c}_m \chi(E, (a^m)^*E) = q(\mathrm{ch}_4(E))$ that kills all five $\omega$-modes and certifies any $E \in D^b(A_8)$ on a generic Weil eightfold.
5. **Exact Surviving Bottleneck for $n = 4$ [OPEN]:** The obstruction for locally free bundles on $A_8$ is no longer $\mathrm{ext}^2$ blowup; it is the **existence of a modular / projectively hyperholomorphic bundle** with $P(\mathrm{ch}_4(E)) \neq 0$ over the 16-dimensional $\mathrm{SU}(4,4)$ moduli space (which lacks any accidental orthogonal isomorphism).

---

## 1. Semiregularity Dimension Budgets & Fourier–Mukai Invariance

### 1.1 Exact Dimension Table Across Abelian $g$-Folds **[PROVED & VERIFIED BY SYMPY]**

On a complex abelian $g$-fold $A_g$, the second Hochschild cohomology $HT^2(A_g) = H^0(\Lambda^2 T_A) \oplus H^1(T_A) \oplus H^2(\mathcal{O}_A)$ and the codomain of the Buchweitz–Flenner semiregularity map $\sigma_E: \mathrm{Ext}^2_{A_g}(E,E) \to \bigoplus_{p=0}^{g-2} H^{p,p+2}(A_g)$ have exact dimensions (via Vandermonde's identity):
$$\dim HT^2(A_g) = \binom{2g}{2} = g(2g-1), \qquad \dim \mathrm{codom}(\sigma) = \sum_{p=0}^{g-2}\binom{g}{p}\binom{g}{p+2} = \binom{2g}{g-2}.$$

| $g = \dim A_g$ | $\dim HT^2(A_g) = \binom{2g}{2}$ | $\dim \mathrm{codom}(\sigma) = \binom{2g}{g-2}$ | Ratio $\mathrm{codom}(\sigma)/HT^2$ |
|---:|---:|---:|---:|
| $2$ | $6$ | $1$ | $0.1667$ |
| $3$ | $15$ | $6$ | $0.4000$ |
| $4$ | $28$ | $28$ | $1.0000$ |
| $6$ | $66$ | $495$ | $7.5000$ |
| $8$ | $120$ | $8{,}008$ | $66.7333$ |

Only at $g = 4$ do $\dim HT^2$ and $\dim\mathrm{codom}(\sigma)$ coincide ($28 = 28$). On Weil sixfolds ($g = 6$) and eightfolds ($g = 8$), the semiregularity codomain expands to $495$ and $8{,}008$ respectively.

### 1.2 Fourier–Mukai Invariance No-Go for Divisor-Derived Bundles **[PROVED / NO-GO]**

Let $\Phi_{\mathcal{P}}: D^b(A) \xrightarrow{\sim} D^b(\hat{A})$ be the Fourier–Mukai transform with Poincaré kernel $\mathcal{P}$. Because $\Phi_{\mathcal{P}}$ is a triangulated equivalence and its cohomological Fourier–Mukai transform $\Phi^H: H^*(A,\mathbb{Q}) \xrightarrow{\sim} H^*(\hat{A},\mathbb{Q})$ is a Hodge isometry intertwining the Atiyah–Chern character and Buchweitz–Flenner semiregularity maps:
$$\mathrm{Ext}^k_{\hat{A}}(\Phi_{\mathcal{P}}(E), \Phi_{\mathcal{P}}(E)) \cong \mathrm{Ext}^k_A(E, E) \quad (\forall k), \qquad \ker(\sigma_{\Phi_{\mathcal{P}}(E)}) \cong \ker(\sigma_E).$$
**Consequence:** Even when a centered divisor sheaf $E = i_*(V \otimes M)$ on $A_4$ is $\mathrm{IT}_0$ so that $\hat{E} = \Phi_{\mathcal{P}}(E)$ is a **locally free vector bundle** on $\hat{A}_4$, $\hat{E}$ still satisfies $\mathrm{ext}^2(\hat{E}, \hat{E}) \ge 140 + 1280q \gg 28$. **No derived autoequivalence in $\mathrm{Aut}(D^b(A))$ can cure an $\mathrm{ext}^2$ blowup.** To escape Round 1's No-Go Theorem, one must construct genuinely non-divisor-derived bundles (such as Markman's modular/spinorial bundles).

---

## 2. Universal Generic-Weil Euler Characteristic & Locally Free Bundles

### 2.1 Universal Generic-Weil $\chi(E, E)$ Formula **[PROVED & VERIFIED BY SYMPY]**

On a **generic** abelian $2n$-fold $A_{2n}$ of Weil type ($\mathrm{MT}(A) = \mathrm{GU}(n,n)$), Schur's lemma on $\bigwedge^{2k}(V \oplus V^\vee)$ gives $\mathrm{Hdg}^k(A_{2n}) = \mathbb{Q}\cdot\omega^k$ for all $k \neq n$ and $\mathrm{Hdg}^n(A_{2n}) = \mathbb{Q}\cdot\omega^n \oplus W_K(A_{2n})$. Hence **every** object $E \in D^b(A_{2n})$ has Chern character of the exact form
$$\mathrm{ch}(E) = \sum_{k=0}^{2n} a_k \frac{\omega^k}{k!} + w, \qquad a_k \in \mathbb{Q},\; w \in W_K(A_{2n}).$$
Let $D = \int_{A_{2n}} \frac{\omega^{2n}}{(2n)!} \in \mathbb{Z}_{>0}$. Since $\omega \wedge w = 0$ and Hodge–Riemann gives $(-1)^n \int_{A_{2n}} w^2 = q(w) \ge 0$ (strictly positive iff $w \neq 0$), we obtain the **Universal Generic-Weil Euler Characteristic Identity**:
$$\chi(E, E) = \int_{A_{2n}} \mathrm{ch}(E)^\vee \mathrm{ch}(E) = D \sum_{k=0}^{2n} (-1)^k \binom{2n}{k} a_k a_{2n-k} \;+\; q(w).$$
Explicitly:
- **$A_4$ ($n=2$):** $\chi(E,E) = D(2a_0 a_4 - 8a_1 a_3 + 6a_2^2) + q(w)$.
- **$A_6$ ($n=3$):** $\chi(E,E) = D(2a_0 a_6 - 12a_1 a_5 + 30a_2 a_4 - 20a_3^2) + q(w)$.
- **$A_8$ ($n=4$):** $\chi(E,E) = D(2a_0 a_8 - 16a_1 a_7 + 56a_2 a_6 - 112a_3 a_5 + 70a_4^2) + q(w)$.

*(Note: on any odd-dimensional abelian variety $A_{2m+1}$, Serre duality forces $\chi(E,E) \equiv 0$ identically.)*

### 2.2 Locally Free Vector Bundles ($c = 0$, $r = a_0 > 0$) Escape the $\chi$-Blowup **[PROVED & VERIFIED BY SYMPY]**

For a locally free bundle $E$ of rank $r > 0$, pass to the slope-normalized Chern character $\kappa(E) = \mathrm{ch}(E)\exp(-c_1(E)/r) = r + \sum_{k=2}^{2n} \kappa_k \frac{\omega^k}{k!} + w$ (so $\kappa_1 = 0$, preserving $\chi(E,E)$):
- **$A_4$:** $\chi(E,E) = D(2r\kappa_4 + 6\kappa_2^2) + q(w)$.
- **$A_6$:** $\chi(E,E) = D(2r\kappa_6 + 30\kappa_2\kappa_4 - 20\kappa_3^2) + q(w)$.
- **$A_8$:** $\chi(E,E) = D(2r\kappa_8 + 56\kappa_2\kappa_6 - 112\kappa_3\kappa_5 + 70\kappa_4^2) + q(w)$.

**Key Structural Opening:**
1. Unlike divisor sheaves ($a_0 = 0$) where $-2v_1v_3$ forces $\chi \gg 0$, the top degree term $2r\kappa_{2n}D$ is **free of either sign** and can cancel $+q(w) > 0$ to achieve **$\chi(E,E) = 0$** (the exact Mukai-vector condition for Markman's modular/spinorial bundles).
2. The trace summand $\mathrm{Ext}^2_A(\mathcal{O}_A, \mathcal{O}_A) = H^2(\mathcal{O}_A)$ has fixed dimension $\binom{2n}{2}$ ($6$ on $A_4$, $15$ on $A_6$, $28$ on $A_8$), which is tiny compared to $\dim\mathrm{codom}(\sigma) \in \{28, 495, 8008\}$.
3. Furthermore, on $A_6$ and $A_8$, Serre duality gives:
   - $A_6$: $2\,\mathrm{ext}^2 = \chi(E,E) - 2\,\mathrm{ext}^0 + 2\,\mathrm{ext}^1 + \mathrm{ext}^3$,
   - $A_8$: $2\,\mathrm{ext}^2 + \mathrm{ext}^4 = \chi(E,E) - 2\,\mathrm{ext}^0 + 2\,\mathrm{ext}^1 + 2\,\mathrm{ext}^3$,
   so $\chi(E,E) = 0$ imposes no lower-bound blowup on $\mathrm{ext}^2(E,E)$.

### 2.3 Exact Hochschild Obstruction Ranks on Weil $2n$-Folds **[PROVED & VERIFIED BY SYMPY]**

Acting with $HT^2(A_{2n}) = H^0(\Lambda^2 T_A) \oplus H^1(T_A) \oplus H^2(\mathcal{O}_A)$ on a Weil-perturbed exponential Mukai vector $v = \exp(\omega) + q w$ ($q \neq 0$, $w = u + \bar{u} \in W_K(A_{2n})$), exact symbolic matrix-rank computations yield the uniform formula for all $n \ge 2$:

| $n$ ($A_{2n}$) | $\dim HT^2$ | $\mathrm{rank}(o)$ | $\dim\ker(o)$ | Classical $\dim\ker(o_{\mathrm{ord}})$ | Noncommutative extra kernel |
|---:|---:|---:|---:|---:|---:|
| $2$ ($A_4$) | $28$ | $16$ | $12$ | $4 = 2^2$ | $8 = 2 \cdot 2^2$ |
| $3$ ($A_6$) | $66$ | $39$ | $27$ | $9 = 3^2$ | $18 = 2 \cdot 3^2$ |
| $4$ ($A_8$) | $120$ | $72$ | $48$ | $16 = 4^2$ | $32 = 2 \cdot 4^2$ |
| General $n$ | $8n^2 - 2n$ | **$5n^2 - 2n$** | **$3n^2$** | **$n^2$** ($\dim\mathcal{M}_n(K,D)$) | **$2n^2$** |

**Proof of the $3n^2$ law:** Decomposing $H^{1,0} = V_1 \oplus V_2$ ($\dim n + n$), the same-block parameters $(P_{11}, P_{22}, X_{11}, X_{22}, B_{11}, B_{22})$ ($4n^2 - 2n$ dims) are completely killed by $w = u + \bar{u}$ (disjoint bidegrees for $n \ge 3$, and still full rank $12$ with overlaps at $n = 2$). The cross-block parameters $(P_{12}, X_{12}, X_{21}, B_{12})$ ($4n^2$ dims) annihilate $w$ identically and are constrained solely by the $n^2$ equations $\phi_{12}(\pi, \xi, \beta) = 0$ from $\exp(\omega)$, leaving $4n^2 - n^2 = 3n^2$. $\blacksquare$

---

## 3. Codimension-2 Sheaves $E = i_* V$ on $Z^{2n-2} \subset A_{2n}$

### 3.1 Exact GRR, Centered Twist, and Local-to-Global $\chi(E, E)$ **[PROVED & VERIFIED BY SYMPY]**

Let $i: Z \hookrightarrow A_{2n}$ be a smooth codimension-2 subvariety with rank-2 normal bundle $N = N_{Z/A}$ ($n_1 = c_1(N) = K_Z$, $n_2 = c_2(N)$). Since $\mathrm{td}(A) = 1$, $\mathrm{td}(Z) = \mathrm{td}(N)^{-1}$ has exact expansion:
$$\mathrm{td}(N)^{-1} = 1 - \frac{n_1}{2} + \frac{2n_1^2 - n_2}{12} - \frac{n_1(n_1^2 - n_2)}{24} + \frac{6n_1^4 - 9n_1^2 n_2 + 2n_2^2}{720} - \cdots$$
For a **centered** bundle $V = V_0 \otimes K_Z^{1/2}$ ($c_1(V_0) = 0$, $\mathrm{rk}(V_0) = s$), the centered Todd factor
$$e^{n_1/2}\mathrm{td}(N)^{-1} = \frac{2\sinh(\alpha/2)}{\alpha}\frac{2\sinh(\beta/2)}{\beta} = 1 + \frac{n_1^2 - 2n_2}{24} + \frac{3n_1^4 - 12n_1^2 n_2 + 16n_2^2}{5760} + \cdots$$
is **strictly even** (all odd-degree terms vanish identically). Hence $\mathrm{ch}_0(E) = \mathrm{ch}_1(E) = 0$, $\mathrm{ch}_2(E) = s[Z]$, $\mathrm{ch}_3(E) = 0$, and $\mathrm{ch}_4(E) = i_*(\frac{s}{24}(n_1^2 - 2n_2) - c_2(V_0))$.

In the local-to-global spectral sequence $E_2^{p,q} = H^p(Z, \mathcal{E}nd(V_0) \otimes \Lambda^q N) \Rightarrow \mathrm{Ext}^{p+q}_A(E, E)$ ($q \in \{0, 1, 2\}$), the HRR integrand $K(N) = \mathrm{ch}(\mathcal{O}_Z - N + \det N)\cdot\mathrm{td}(N)^{-1}$ is:
$$K(N) = n_2 + \frac{n_2(n_1^2 - 2n_2)}{12} + \frac{n_2(2n_1^4 - 8n_1^2 n_2 + 9n_2^2)}{720} + \cdots$$
Writing $\mathrm{ch}(V_0) = s + v_2 + v_3 + v_4 + \cdots$, this yields exact $\chi(E, E)$ formulas:
- **$A_4$ ($\dim Z = 2$):** $\chi(E, E) = s^2 \int_Z n_2 = s^2 \int_{A_4} [Z]^2$, with **identically zero** traceless Euler characteristic $\chi_0(E, E) \equiv 0$ (completely independent of $V_0$!).
- **$A_6$ ($\dim Z = 4$):** $\chi(E, E) = \int_Z \left[\frac{s^2}{12} n_2(n_1^2 - 2n_2) + 2s n_2 v_2\right]$.
- **$A_8$ ($\dim Z = 6$):** $\chi(E, E) = \int_Z \left[\frac{s^2}{720} n_2(2n_1^4 - 8n_1^2 n_2 + 9n_2^2) + \frac{s}{6} n_2(n_1^2 - 2n_2)v_2 + 2s n_2 v_4 + n_2 v_2^2\right]$.

For a smooth complete intersection $Z = D_1 \cap D_2$ ($n_1 = d_1+d_2$, $n_2 = d_1 d_2$, $[Z] = d_1 d_2$):
$$\chi(i_*\mathcal{O}_Z, i_*\mathcal{O}_Z) = \begin{cases} \int_{A_4} d_1^2 d_2^2 & (A_4), \\ \frac{1}{12}\int_{A_6} d_1^2 d_2^2(d_1^2 + d_2^2) & (A_6), \\ \frac{1}{720}\int_{A_8} d_1^2 d_2^2(d_1^2 + 2d_2^2)(2d_1^2 + d_2^2) & (A_8). \end{cases}$$

### 3.2 New No-Go Theorem: Trace-Obstruction Blowup for Codimension-2 Complete Intersections **[PROVED & VERIFIED BY SYMPY / NO-GO]**

**Theorem (Codimension-2 Trace-Obstruction Blowup).**
*Let $Z = D_1 \cap D_2 \subset A_g$ ($g \ge 4$) be a smooth ample complete intersection of $D_1 \in |m_1\Theta|$, $D_2 \in |m_2\Theta|$ ($m_1 \le m_2$, principal polarization $D=1$), and let $E = i_* V$ for any vector bundle $V$ on $Z$. Since $\mathcal{E}nd(V) = \mathcal{O}_Z \oplus \mathcal{E}nd_0(V)$ splits $\mathrm{Ext}^2_A(E, E)$ with trace summand $\mathrm{Ext}^2_A(i_*\mathcal{O}_Z, i_*\mathcal{O}_Z)$, the local-to-global spectral sequence $E_2^{p,q} = H^p(Z, \Lambda^q N)$ gives the **unconditional** lower bound (valid regardless of $d_2$-differentials):*
$$\mathrm{ext}^2_A(E, E) \ge \mathrm{ext}^2_A(i_*\mathcal{O}_Z, i_*\mathcal{O}_Z) \ge \max\!\big(0,\, h^0(Z, K_Z) - h^2(Z, N)\big) + h^1(Z, N),$$
*where $h^0(Z, K_Z) = (m_1 + m_2)^g - m_1^g - m_2^g + 1 - g + \binom{g}{2}$ by the Koszul resolution and Kodaira vanishing.*

| $g$ ($A_g$) | $(m_1, m_2)$ | $h^0(Z, K_Z)$ | $h^1(Z, N)$ | $h^2(Z, N)$ | Lower Bound on $\mathrm{ext}^2(i_*\mathcal{O}_Z)$ | $\dim\mathrm{codom}(\sigma)$ | Verdict |
|---:|:---:|---:|---:|---:|---:|---:|:---:|
| $4$ | $(1,2)$ | $67$ | $12$ | $22$ | **$57$** | $28$ | **NO-GO** |
| $4$ | $(2,2)$ | $227$ | $24$ | $44$ | **$207$** | $28$ | **NO-GO** |
| $6$ | $(1,2)$ | $674$ | $30$ | $40$ | **$664$** | $495$ | **NO-GO** |
| $6$ | $(2,2)$ | $3{,}978$ | $60$ | $80$ | **$3{,}958$** | $495$ | **NO-GO** |
| $8$ | $(1,2)$ | $6{,}325$ | $56$ | $112$ | $6{,}269$ | $8{,}008$ | tight ($1{,}739$ left) |
| $8$ | $(2,2)$ | $65{,}045$ | $112$ | $224$ | **$64{,}933$** | $8{,}008$ | **NO-GO** |
| $8$ | $(2,3)$ | $383{,}829$ | $56$ | $112$ | **$383{,}773$** | $8{,}008$ | **NO-GO** |

**Codimension-2 Dichotomy Summary:**
- **On $A_4$:** Every ample complete intersection fails semiregularity by the trace summand alone ($\ge 57 > 28$). Non-CI small-degree surfaces $S \subset A_4$ escape the $O(d^4)$ blowup ($\chi(E,E) = s^2(6Da_2^2 + q([S]))$), **but** $\mathrm{ch}_2(E) = s[S]$ means $P(\mathrm{ch}_2(E)) \neq 0 \iff P([S]) \neq 0$, which is **circular** (it already assumes $S$ is an algebraic Weil surface).
- **On $A_6$:** Every ample complete intersection fails semiregularity ($\ge 664 > 495$) **and** fails Lefschetz ($\mathrm{Pic}(A_6) \xrightarrow{\sim} \mathrm{Pic}(Z) \implies P(\mathrm{ch}_3(i_*V)) = 0$).
- **On $A_8$:** All centered/even complete intersections $(m_1, m_2) \ge (2,2)$ fail semiregularity catastrophically ($\ge 64{,}933 \gg 8{,}008$). Only the non-centered minimal pair $(1,2)$ ($Z = \Theta \cap 2\Theta$, $K_Z = 3\Theta|_Z$ odd) leaves $1{,}739$ dimensions of room for the traceless $\mathrm{ext}^2_0(E,E)$ (which itself contains $H^0(Z, \mathcal{E}nd_0(V)(3\Theta))$).

---

## 4. Gaussian Eightfold Weil Certificate & Exact 6-Term Derived Certificate

### 4.1 Verification of the 5-Term Cycle Certificate & Contamination Warning **[PROVED & VERIFIED BY SYMPY]**

For the Gaussian eightfold ($n = 4$, $K = \mathbb{Q}(i)$, $a = 2+i$, $|a|^2 = 5$), the eigenvalues of $S = (a^* + \bar{a}^*)/5^4$ are $s_0 = -\frac{1054}{625}, s_1 = -\frac{234}{125}, s_2 = -\frac{14}{25}, s_3 = \frac{6}{5}, s_4 = 2$. SymPy independently confirms the exact 5-term certificate:
$$q(C) = \frac{9765625}{142737408} I_0 - \frac{15625}{60960768} I_1 + \frac{125}{162562048} I_2 + \frac{5}{1767862272} I_3 - \frac{1}{169714778112} I_4,$$
yielding $q(\Delta^4) = 2$ on $(E \times E)^4$ with $(I_0, I_1, I_2, I_3, I_4) = (0,\, 256,\, 16777216,\, 54875873536,\, 28179280429056)$.

**Critical Contamination Theorem for Derived Objects:** For a general object $E \in D^b(A_8)$ on a generic Weil eightfold ($\mathrm{ch}(E) = \sum_{k=0}^8 a_k \frac{\omega^k}{k!} + w$), the derived Euler pairings are
$$\chi_m := \chi\big(E, (a^m)^* E\big) = \beta_0 5^{4m} + \sum_{r=1}^4 \beta_r \big(5^{(4-r)m} + 5^{(4+r)m}\big) + \mathrm{Re}\!\big((2+i)^{8m}\big)\,q(w),$$
where $\beta_0 = 70 D a_4^2$, $\beta_1 = -56 D a_3 a_5$, $\beta_2 = 28 D a_2 a_6$, $\beta_3 = -8 D a_1 a_7$, $\beta_4 = D a_0 a_8$.
Plugging $\chi_m$ directly into the 5-term cycle certificate kills $\beta_0$ (the $k=4$ mode) **but leaves massive contamination from $\beta_1, \dots, \beta_4$**:
$$\sum_{m=0}^4 c_m \chi_m = q(w) - \frac{2158203125}{4603808}\beta_1 - \frac{1687890625}{4961}\beta_2 - \frac{1004319336353125}{4603808}\beta_3 - \frac{16579502235218}{121}\beta_4.$$
Thus the 5-term certificate equals $q(\mathrm{ch}_4(E))$ on $\chi_m$ **only** when $\beta_1 = \beta_2 = \beta_3 = \beta_4 = 0$ (e.g., pure codimension-4 sheaves $\mathcal{O}_Z$).

### 4.2 New Result: Exact 6-Term Derived Weil Certificate on $A_8$ **[PROVED & VERIFIED BY SYMPY]**

Because $\chi_m$ on a generic Weil eightfold is a linear combination of exactly $6$ modes ($5$ symmetric $\omega$-modes $\beta_0, \dots, \beta_4$ plus the Weil mode $\mathrm{Re}((2+i)^{8m})$), inverting the $6 \times 6$ Vandermonde-type mode matrix yields the **Exact 6-Term Derived Weil Certificate**:
$$Q_{\mathrm{der}}(E) := \sum_{m=0}^5 \tilde{c}_m\,\chi\big(E, (a^m)^* E\big) \equiv q\big(\mathrm{ch}_4(E)\big) \qquad \forall E \in D^b(A_8),$$
with exact rational coefficients:
$$\begin{aligned}
\tilde{c}_0 &= \frac{5830001707115234375}{12231923630975483904}, &
\tilde{c}_1 &= -\frac{235005488168103125}{256870396250485161984}, &
\tilde{c}_2 &= \frac{16267852132675}{64217599062621290496}, \\
\tilde{c}_3 &= -\frac{381347461}{24463847261950967808}, &
\tilde{c}_4 &= \frac{244453}{1284351981252425809920}, &
\tilde{c}_5 &= -\frac{1}{2568703962504851619840}.
\end{aligned}$$

### 4.3 Candidate Mukai Vector Tests on $A_8$ ($D = 1$, $q(w) = 2$, $\chi(E,E) = 0$) **[VERIFIED BY SYMPY]**

| Candidate $E \in D^b(A_8)$ | Mukai Vector $\mathrm{ch}(E)$ | $\chi_0, \chi_1$ | Naive 5-Term on $\chi_m$ (Contaminated) | Exact 6-Term $Q_{\mathrm{der}}(E)$ |
|---|---|---|---:|---:|
| **A (Minimal Spinorial)** | $4 + w - \frac{1}{4}\frac{\omega^8}{8!}$ | $0,\; -391{,}680$ | $+1.3702 \times 10^{11}$ | **$2$** |
| **B (Twisted Exponential)** | $2e^\omega + w - \frac{1}{2}\frac{\omega^8}{8!}$ | $0,\; -129{,}536$ | $-4.0412 \times 10^{11}$ | **$2$** |
| **C (Centered Codim-2)** | $\frac{\omega^2}{2!} + \frac{1}{6}\frac{\omega^4}{4!} + w - \frac{71}{1008}\frac{\omega^6}{6!}$ | $0,\; -30{,}704$ | $+6.7101 \times 10^{5}$ | **$2$** |

---

## 5. Exact Cohomological / Geometric Obstruction for $n = 4$ (Split Weil Eightfolds) **[OPEN]**

Our calculations sharpen the exact frontier for $n = 4$ (whose resolution would unconditionally close **all non-split Weil sixfolds** via Universal Discriminant Compensation):

1. **What is NO LONGER the obstruction:** Unlike centered divisors ($c=1$) and codimension-2 complete intersections ($c=2$), **locally free vector bundles ($c=0$) on $A_8$ have NO $\mathrm{ext}^2$ semiregularity blowup**: their trace obstruction is $28 \ll 8{,}008$, $\chi(E,E) = 0$ is freely achievable with $q(w) > 0$, the Hochschild obstruction rank is a clean $72/120$ (leaving the exact $16$-dim Weil moduli $+ 32$ noncommutative directions), and any candidate $E \in D^b(A_8)$ can be certified cleanly via the 6-term derived certificate $Q_{\mathrm{der}}(E) > 0$.
2. **The True Remaining Obstruction [OPEN]:** Constructing an actual **modular / projectively hyperholomorphic locally free bundle** (or Bridgeland-stable object) $E \in D^b(A_8)$ with $\chi(E,E) = 0$ and $P(\mathrm{ch}_4(E)) \neq 0$ over the 16-dimensional $\mathrm{SU}(4,4)$ moduli space $\mathcal{M}_4(K, \text{split})$. Because $\mathrm{SU}(4,4)$ admits no accidental orthogonal isomorphism (unlike $\mathrm{SU}(2,2) \sim \mathrm{SO}(2,4)$) and its exterior/spinor representations exceed the $H^2$-geometry of known hyper-Kähler deformation types, **existence of a single unobstructed/modular sheaf with $Q_{\mathrm{der}}(E) > 0$ on a special point of $\mathcal{M}_4(K, \text{split})$ that deforms across all $16$ classical Weil directions** remains the exact razor's edge of the open problem.
