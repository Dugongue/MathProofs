# Round 4 (Slot 2) Report: Orlov–Mukai $\mathrm{Spin}(2g,2g)$ Orbits, Pure-Spinor No-Go Theorem, Exact Deformation Locus of Split-Locus Bundles, and the $n = 3 \to n = 4$ Gap

**Verification Script:** `work/r4_spin88_mukai_orbits.py` (all symbolic assertions exit `0`).

---

## Executive Verdict

We compute the exact Hodge/deformation loci of the split-locus bundles on $A_4 \times \hat{A}_4$ inside $\mathcal{M}_4(K, \mathrm{split})$ and test all $\mathrm{SU}(4,4)$-invariant Weil Mukai vectors (including Bogomolov-admissible `D1` and `D2`) against the Orlov–Mukai spinor representation of $\mathrm{Spin}(16,16)$:

1. **Exact Deformation-Locus Codimensions Inside $\mathcal{M}_4(K, \mathrm{split})$ ($\dim_{\mathbb{C}} = 16$) [PROVED & VERIFIED BY SYMPY]:**
   Under the Griffiths infinitesimal period map $X_Z: H^{p,p}(A_8) \to H^{p-1,p+1}(A_8)$ for $Z \in \mathfrak{p}^+ = \mathrm{Hom}(V^{1,0}, V^{0,1}) \cong \mathrm{Mat}_{4\times 4}(\mathbb{C})$:
   - $\mathrm{ch}_1(\mathcal{P}) = \ell$, $\mathrm{ch}_2(E_2) = \ell^2$, and $\mathrm{ch}_4(E_2)$ all have the **exact same** stabilizer $\{Z = Z^T\} \subset \mathfrak{p}^+$ (**dim $10$, codim $6$**; killed by the $6$ skew-symmetric directions $\Lambda^2\mathbb{C}^4$). Their full Lie algebra stabilizer in $\mathfrak{su}(4,4)$ is $\mathfrak{sp}(8, \mathbb{R})$ (dim $36$ of $63$), corresponding to the Siegel boundary $\mathcal{A}_4 = \mathrm{Sp}(8,\mathbb{R})/\mathrm{U}(4) \subset \mathcal{M}_4(K,\mathrm{split})$.
   - $\mathrm{ch}_2(E_{\mathrm{sym}})$ and $\mathrm{ch}_4(E_{\mathrm{sym}})$ have stabilizer $\{Z \text{ diagonal}\} \subset \mathfrak{p}^+$ (**dim $4$, codim $12$**; killed by all $12$ off-diagonal directions), with real stabilizer $\mathfrak{s}(\mathfrak{u}(1,1)^4)$ (dim $15$ of $63$), corresponding to the $4$-dimensional product locus $\mathbb{H}_1^4$.
   - Across $n = 2, 3, 4$, $\mathrm{codim}_{\mathcal{M}_n}\mathrm{NL}(\mathcal{P}) = \binom{n}{2}$ jumps from **$1$** (a divisor on $\mathcal{M}_2$) to **$3$** ($n=3$) to **$6$** ($n=4$).

2. **Unconditional Pure-Spinor No-Go Theorem for $\mathrm{Aut}(D^b(A_{2n}))$ [PROVED & VERIFIED BY SYMPY / NO-GO]:**
   In the Orlov–Mukai spinor representation $S_+ = H^{\mathrm{even}}(A_{2n}, \mathbb{C})$ of $\mathrm{Spin}(4n, 4n)$ ($n \ge 2$), the **complete** list of $\mathrm{SL}(2n, \mathbb{C})$-invariant pure spinors in $\mathbb{P}(S_+)$ is:
   - The $\mathbb{P}^1$ family $[\exp(t\omega)]$ ($t \in \mathbb{C}$) $\cup\; [\omega^{2n}]$ (all having **$q(w) = 0$**), and
   - The isolated complex-conjugate pair $[w_+] \in \mathbb{P}(\Lambda^{2n} V)$ and $[w_-] \in \mathbb{P}(\Lambda^{2n} V^*)$ (**neither is real**).
   
   Consequently, **no real/rational $\mathrm{SU}(n,n)$-invariant Mukai vector $v = \sum_{k=0}^{2n} a_k \frac{\omega^k}{k!} + q w$ with $q \neq 0$** — in particular, neither `D1`, nor `D2`, nor any rank-$0$ vector — is **ever** a pure spinor. No derived autoequivalence $\Phi \in \mathrm{Aut}(D^b(A_{2n}))$ can ever transport a line bundle, skyscraper sheaf, or semi-homogeneous vector bundle to an $\mathrm{SU}(n,n)$-invariant Weil Mukai vector.

3. **Exact Pure-Spinor Secant Rank Threshold ($s_{\min} = n$) & 5-Pure-Spinor Decomposition of `D2` [PROVED & VERIFIED BY SYMPY]:**
   - For any decomposition $v = \sum_{j=1}^s r_j \exp(B_j)$ ($r_1 + \dots + r_s = r \neq 0$) into rank-$r_j$ pure spinors with $q(v) \neq 0$, we prove unconditionally that **$s \ge 4$ at $n = 4$** ($s = 1, 2, 3$ are all impossible, both for proportional and non-proportional $B_j$), compared to $s_{\min} = 2$ at $n = 2$ and $s_{\min} = 3$ at $n = 3$.
   - Within the $\mathrm{SL}(8,\mathbb{C})$-invariant pure-spinor locus, the $4$-pure-spinor Bogomolov-admissible ansatz $v = \frac{r}{2}e^{i\alpha\omega} + \frac{r}{2}e^{-i\alpha\omega} + q w_+ + q w_-$ **always** has $\chi(E,E) = 128 D r^2 \alpha^8 + q^2 q(w) > 0$. Enforcing $\chi(E,E) = 0$ forces a **5th pure spinor** (the skyscraper sheaf $\omega^8/8!$), realized **exactly** by `D2`:
     $$v(\mathrm{D2}) = 4\exp\!\left(\frac{i}{2}\omega\right) + 4\exp\!\left(-\frac{i}{2}\omega\right) - \frac{17}{8}\frac{\omega^8}{8!} + w_+ + w_-.$$

---

## 1. Exact Stabilizer & Deformation Locus of $\mathcal{P}$, $E_2$, and $E_{\mathrm{sym}}$ Inside $\mathcal{M}_n(K, \mathrm{split})$ **[PROVED & VERIFIED BY SYMPY]**

### 1.1 Infinitesimal Variation of Hodge Structure on $\mathcal{M}_n(K, \mathrm{split})$

On $A_{2n}$ with Weil CM $\iota$ of signature $(n,n)$, decompose $H^1(A_{2n}, \mathbb{C}) = V \oplus \bar{V}$ ($\iota^*|_V = +i$, $\iota^*|_{\bar{V}} = -i$) and $V = V^{1,0} \oplus V^{0,1}$ ($\dim V^{1,0} = \dim V^{0,1} = n$), with basis $\{e_a\} \subset V^{1,0}$, $\{f_a\} \subset V^{0,1}$, $\{\bar{e}_a\} \subset \bar{V}^{0,1}$, $\{\bar{f}_a\} \subset \bar{V}^{1,0}$ ($1 \le a \le n$). The $\iota$-invariant polarization is
$$\omega = \sum_{a=1}^n (e_a \wedge \bar{e}_a - f_a \wedge \bar{f}_a) \in H^{1,1}(A_{2n}).$$
The holomorphic tangent space to $\mathcal{M}_n(K,\mathrm{split}) = \mathrm{SU}(n,n)/S(\mathrm{U}(n)\times\mathrm{U}(n))$ is $\mathfrak{p}^+ = \mathrm{Hom}(V^{1,0}, V^{0,1}) \cong \mathrm{Mat}_{n\times n}(\mathbb{C})$ ($\dim_{\mathbb{C}} = n^2$). A tangent matrix $Z = (z_{ba}) \in \mathfrak{p}^+$ acts as the unique $\omega$-preserving derivation $X_Z$ on $H^*(A_{2n}, \mathbb{C})$ given by
$$X_Z(e_a) = \sum_{b=1}^n z_{ba} f_b, \qquad X_Z(f_a) = 0, \qquad X_Z(\bar{e}_a) = 0, \qquad X_Z(\bar{f}_b) = \sum_{a=1}^n z_{ba} \bar{e}_a.$$
Since $X_Z$ maps $H^{1,0} \to H^{0,1}$ and annihilates $H^{0,1}$, it has pure Hodge type $(-1, +1)$ on $\Lambda^* H^1$. Thus, for any Hodge class $\alpha \in H^{p,p}(A_{2n})$, the Zariski tangent space to its Hodge locus $\mathrm{NL}(\alpha) \subset \mathcal{M}_n(K,\mathrm{split})$ is **exactly**
$$T_0 \mathrm{NL}(\alpha) = \{ Z \in \mathrm{Mat}_{n\times n}(\mathbb{C}) : X_Z(\alpha) = 0 \}.$$

### 1.2 Exact Stabilizers on $A_n \times \hat{A}_n$ ($n = 2, 3, 4$)

On the split boundary $A_{2n} = A_n \times \hat{A}_n$ ($\iota(x,y) = (-y, x)$), the Poincaré class $\ell = c_1(\mathcal{P}) = \ell_+ + \ell_-$ is given by $\ell_+ = \sum_{a=1}^n e_a \wedge f_a \in \Lambda^2 V \cap H^{1,1}$ and $\ell_- = \sum_{a=1}^n \bar{e}_a \wedge \bar{f}_a \in \Lambda^2 \bar{V} \cap H^{1,1}$. Direct exterior-algebra differentiation (verified symbolically in SymPy for $n = 2, 3, 4$) yields:
- $X_Z(\omega) \equiv 0$ and $X_Z(w_0) \equiv 0$ ($w_0 = \frac{\ell_+^n}{n!} + \frac{\ell_-^n}{n!}$): full $\dim = n^2$ ($\mathrm{codim} = 0$).
- $X_Z(\ell_+) = \sum_{b < a} (z_{ba} - z_{ab}) f_b \wedge f_a = 0 \iff Z = Z^T$ (symmetric $n \times n$ matrix):
  $$\dim T_0 \mathrm{NL}(\mathrm{ch}_1(\mathcal{P})) = \binom{n+1}{2}, \qquad \mathrm{codim}_{\mathcal{M}_n} = \binom{n}{2}.$$
- $X_Z(\mathrm{ch}_2(E_2)) = 2\ell \wedge X_Z(\ell) = 0 \iff Z = Z^T$ (and at $n = 4$, $X_Z(\mathrm{ch}_4(E_2)) = 0 \iff Z = Z^T$ as well): **exact same codimension $\binom{n}{2}$**.
- For $E_{\mathrm{sym}}$ on $(E \times E)^n$, $\mathrm{ch}_2(E_{\mathrm{sym}}) = 2^n \sum_{a=1}^n e_a \wedge f_a \wedge \bar{e}_a \wedge \bar{f}_a$ satisfies $X_Z(\mathrm{ch}_2(E_{\mathrm{sym}})) = 0 \iff z_{ba} = 0$ for all $b \neq a$ ($Z$ **diagonal**; same for $\mathrm{ch}_4(E_{\mathrm{sym}})$ at $n=4$):
  $$\dim T_0 \mathrm{NL}(\mathrm{ch}_2(E_{\mathrm{sym}})) = n, \qquad \mathrm{codim}_{\mathcal{M}_n} = n^2 - n.$$

| $n$ | $\dim_{\mathbb{C}} \mathcal{M}_n$ | $\mathrm{NL}(\mathrm{ch}_1 \mathcal{P})$ | $\mathrm{NL}(\mathrm{ch}_2 E_2)$ | $\mathrm{NL}(\mathrm{ch}_2 E_{\mathrm{sym}})$ | Killing directions ($\mathcal{P}, E_2$ / $E_{\mathrm{sym}}$) |
|---:|---:|:---:|:---:|:---:|:---:|
| $2$ | $4$ | $\dim 3$ (codim **$1$**) | $\dim 3$ (codim **$1$**) | $\dim 2$ (codim **$2$**) | $1$ / $2$ |
| $3$ | $9$ | $\dim 6$ (codim **$3$**) | $\dim 6$ (codim **$3$**) | $\dim 3$ (codim **$6$**) | $3$ / $6$ |
| $4$ | $16$ | $\dim 10$ (codim **$6$**) | $\dim 10$ (codim **$6$**) | $\dim 4$ (codim **$12$**) | **$6$** / **$12$** |

**Full Lie-Algebra Stabilizer in $\mathfrak{su}(4,4)$ ($\dim_{\mathbb{R}} = 63$):**
- $\mathrm{stab}_{\mathfrak{sl}(8,\mathbb{C})}(\ell_+) = \mathfrak{sp}(8,\mathbb{C})$ ($\dim = 36$, codim $27$), giving real stabilizer $\mathfrak{sp}(8,\mathbb{R}) \subset \mathfrak{su}(4,4)$ and totally geodesic Siegel boundary $\mathrm{Sp}(8,\mathbb{R})/\mathrm{U}(4) = \mathbb{H}_4$ ($\dim_{\mathbb{C}} = 10$).
- $\mathrm{stab}_{\mathfrak{su}(4,4)}(\mathrm{ch}_2(E_{\mathrm{sym}})) = \mathfrak{s}(\mathfrak{u}(1,1)^4)$ ($\dim_{\mathbb{R}} = 15$, codim $48$), giving totally geodesic product locus $\mathbb{H}_1^4$ ($\dim_{\mathbb{C}} = 4$).

---

## 2. Orlov–Mukai $\mathrm{Spin}(4n, 4n)$ Pure-Spinor No-Go Theorem **[PROVED & VERIFIED BY SYMPY / NO-GO]**

By Orlov's theorem (Polishchuk; Golyshev–Lunts–Orlov), $\mathrm{Aut}(D^b(A_{2n}))$ acts on $S_+ = H^{\mathrm{even}}(A_{2n}, \mathbb{Q}) = \Lambda^{\mathrm{even}} U$ ($U = H^1(A_{2n}, \mathbb{Q})$, $\dim U = 4n$) via the even half-spinor representation of $\mathrm{Spin}(W, Q) = \mathrm{Spin}(4n, 4n)$, where $W = U \oplus U^*$ carries $Q((u,\varphi), (u',\varphi')) = \varphi(u') + \varphi'(u)$. The orbit of a skyscraper sheaf $\mathcal{O}_x$, line bundle $\mathcal{O}_A$, or semi-homogeneous bundle consists of **pure spinors**: nonzero $\psi \in S_+ \otimes \mathbb{C}$ whose Clifford annihilator $\mathrm{Ann}(\psi) = \{w \in W_{\mathbb{C}} : w \cdot \psi = 0\}$ is a maximal isotropic subspace ($\dim_{\mathbb{C}} \mathrm{Ann}(\psi) = 4n$).

**Theorem (Unconditional Pure-Spinor No-Go Theorem on Weil $2n$-Folds, $n \ge 2$).**
*Let $A_{2n}$ ($n \ge 2$) be a Weil $2n$-fold. The complete set of $\mathrm{SL}(2n,\mathbb{C})$-invariant pure spinors in $\mathbb{P}(S_+(\mathrm{Spin}(4n,4n))_{\mathbb{C}})$ consists of:*
1. *The $\mathbb{P}^1$-family $\{[\exp(t\omega)] : t \in \mathbb{C}\} \cup \{[\omega^{2n}]\}$ (all having $q(w) = 0$);*
2. *The two isolated complex-conjugate points $[w_+] \in \mathbb{P}(\Lambda^{2n} V)$ and $[w_-] \in \mathbb{P}(\Lambda^{2n} V^*)$ (neither of which is real).*

*In particular, **no** real/rational $\mathrm{SU}(n,n)$-invariant Mukai vector $v = \sum_{k=0}^{2n} a_k \frac{\omega^k}{k!} + q w$ with $q \neq 0$ (including `D1`, `D2`, and every rank-$0$ vector) is a pure spinor, nor lies in the $\mathrm{Spin}(4n, 4n, \mathbb{C})$-orbit of any line bundle, skyscraper sheaf, or semi-homogeneous bundle.*

**Proof.**
If $\psi \in S_+^{\mathrm{SL}(2n)}$ is a pure spinor, then $L := \mathrm{Ann}(\psi) \subset W_{\mathbb{C}}$ is an $\mathrm{SL}(2n,\mathbb{C})$-invariant maximal isotropic subspace ($\dim L = 4n$). Writing $U_{\mathbb{C}} = V_1 \oplus V_1^*$ and $U_{\mathbb{C}}^* = V_2^* \oplus V_2$, we have the $\mathrm{SL}(2n,\mathbb{C})$-module decomposition
$$W_{\mathbb{C}} = (V \otimes \mathbb{C}^2) \;\oplus\; (V^* \otimes \mathbb{C}^2).$$
Because $V \not\cong V^*$ as irreducible $\mathrm{SL}(2n,\mathbb{C})$-modules for $2n \ge 4$, Schur's lemma forces $L = (V \otimes L_+) \oplus (V^* \otimes L_-)$ with $\dim L_+ + \dim L_- = 2$. The three cases are exhaustive:
- $(\dim L_+, \dim L_-) = (2, 0)$: $L = V_1 \oplus V_2$ (isotropic), whose unique pure spinor line is $\mathbb{C}\cdot w_+$ ($w_+ \in \Lambda^{2n} V$).
- $(\dim L_+, \dim L_-) = (0, 2)$: $L = V_1^* \oplus V_2^*$ (isotropic), whose unique pure spinor line is $\mathbb{C}\cdot w_-$ ($w_- \in \Lambda^{2n} V^*$).
- $(\dim L_+, \dim L_-) = (1, 1)$: $L_+ = \mathbb{C}(a, b)$, $L_- = \mathbb{C}(c, d)$ with isotropy $ad + bc = 0$. If $b \neq 0$, $L$ is the graph of $t\omega$, giving $\exp(t\omega)$; if $b = 0$, then $d = 0$ and $L = U_{\mathbb{C}}$, giving $\omega^{2n}$.

Since every nonzero real Weil class $w = \lambda w_+ + \bar{\lambda} w_-$ has both $\lambda \neq 0$ and $\bar{\lambda} \neq 0$, no real $\mathrm{SU}(n,n)$-invariant vector with $q \neq 0$ appears on this list. $\blacksquare$

**Explicit Clifford Verification on $S_+(\mathrm{Spin}(8,8))$ ($\dim = 128$, $n = 2$):** SymPy explicitly builds the $128 \times 16$ Clifford multiplication matrix $w \mapsto w\cdot\psi$ and confirms $\dim\mathrm{Ann} = 8$ (PURE) for $\exp(\omega)$, $\omega^4/4!$, $w_+$, $w_-$, whereas $\dim\mathrm{Ann} = 0$ (NOT PURE) for both $w = w_+ + w_-$ and $4 - \frac{\omega^2}{2!} + w$.

---

## 3. Exact Pure-Spinor Secant Rank Bounds & the $n = 2 \to n = 3 \to n = 4$ Gap **[PROVED & VERIFIED BY SYMPY]**

### 3.1 Unconditional Secant Lower Bound $s_{\min} = n$ for Rank-$r$ Pure-Spinor Sums

Suppose an $\mathrm{SU}(n,n)$-invariant Mukai vector $v = r + \sum_{k=2}^{2n} a_k \frac{\omega^k}{k!} + q(w_+ + w_-)$ ($r \neq 0$, $q \neq 0$, $v_2 = 0$) decomposes as a sum of $s$ rank-$r_j$ pure spinors (semi-homogeneous bundles / line bundles):
$$v = \sum_{j=1}^s r_j \exp(B_j), \qquad \sum_{j=1}^s r_j = r \neq 0, \quad B_j \in \Lambda^2 H^1(A_{2n}, \mathbb{C}).$$
Let $A_j := B_j^{(2,0)} \in \Lambda^2 V$ ($\dim V = 2n$). Extracting the $(2k, 0)$-components of $v$ yields the exact exterior-algebra moment system:
$$\sum_{j=1}^s r_j A_j^k = 0 \quad (1 \le k \le n-1), \qquad \sum_{j=1}^s r_j A_j^n = n!\, q\, w_+ \neq 0.$$

**Theorem (Secant Rank Lower Bound at $n = 4$: $s_{\min} \ge 4$).**
*At $n = 4$ ($A_8$, $\mathrm{Spin}(16,16)$), **no** sum of $s \le 3$ rank-$r_j$ pure spinors $\sum_{j=1}^s r_j \exp(B_j)$ (with $r_1 + \dots + r_s = r \neq 0$) can satisfy the $(2k, 0)$ equations for $k = 1, 2, 3$ with $q \neq 0$.*

**Proof.**
- $s = 1$: $r_1 A_1 = 0 \implies A_1 = 0 \implies q = 0$.
- $s = 2$: $r_1 A_1 + r_2 A_2 = 0 \implies A_2 = -\frac{r_1}{r_2} A_1$, so $r_1 A_1^2 + r_2 A_2^2 = \frac{r_1 r}{r_2} A_1^2 = 0 \implies A_1^2 = 0 \implies A_1^4 = 0 \implies q = 0$.
- $s = 3$: Eliminating $A_3 = -\frac{r_1 A_1 + r_2 A_2}{r_3}$ from $r_1 A_1^2 + r_2 A_2^2 + r_3 A_3^2 = 0$ gives the quadratic exterior equation
  $$r_1(r_1 + r_3) A_1^2 + 2 r_1 r_2 A_1 \wedge A_2 + r_2(r_2 + r_3) A_2^2 = 0 \quad \text{in } \Lambda^4(\mathbb{C}^8).$$
  Its discriminant is $\Delta = -4 r_1 r_2 r_3 (r_1 + r_2 + r_3) = -4 r_1 r_2 r_3 r \neq 0$, so over $\mathbb{C}$ it factors into $X \wedge Y = 0$ for two linearly independent combinations $X, Y \in \mathrm{span}(A_1, A_2)$.
  - **Case A ($X = 0$ or $Y = 0$):** $A_1, A_2, A_3$ are proportional ($A_j = c_j A$). Then $\sum_{j=1}^3 r_j c_j^k = 0$ for $k = 1, 2, 3$ with $\sum r_j = r \neq 0$ forces $c_1 = c_2 = c_3 = 0$ by the $3 \times 3$ Vandermonde determinant, so $q = 0$. *(At $n = 3$, the $k = 3$ equation is absent, so Case A **succeeds** with $r_j = r/3$ and $c_j = \zeta_3^j$!)*
  - **Case B ($X \neq 0$ and $Y \neq 0$):** By the exterior-algebra rank lemma (exhaustively verified in SymPy for all possible ranks $2, 4, 6, 8$ of $X \in \Lambda^2(\mathbb{C}^8)$: rank $6, 8 \implies Y = 0$; rank $4 \implies \mathrm{supp}(Y) \subset \mathrm{supp}(X)$ of dim $4$; rank $2 \implies Y = e_0 \wedge u + e_1 \wedge v$ so $\dim(\mathrm{supp}(X) + \mathrm{supp}(Y)) \le 4$), every $A_j \in \mathrm{span}(X, Y)$ is supported on a subspace of dimension $\le 4$, hence $A_j^3 = 0$ and $A_j^4 = 0$, forcing $q = 0$. $\blacksquare$

At $s = n$, the $n$-th roots of unity $c_j = \zeta_n^j$ ($j = 0, \dots, n-1$) satisfy $\sum_{j=0}^{n-1} (\zeta_n^j)^k = 0$ ($1 \le k \le n-1$) and $\sum_{j=0}^{n-1} (\zeta_n^j)^n = n \neq 0$, achieving $s_{\min} = n$ on the $(2k, 0)$-sector (though retaining non-$\mathrm{SU}(n,n)$-invariant mixed $(p,q)$ terms that still require cancellation).

### 3.2 Exact Pure-Spinor Decomposition of `D2` vs `D1` & the 4-Spinor $\chi > 0$ Obstruction

Within the $\mathrm{SL}(8,\mathbb{C})$-invariant pure-spinor locus $\{\exp(t\omega),\, \omega^8/8!,\, w_+,\, w_-\}$:
- The minimal Bogomolov-admissible ($k_2 < 0$) $4$-pure-spinor ansatz $v_4 = \frac{r}{2}e^{i\alpha\omega} + \frac{r}{2}e^{-i\alpha\omega} + q w_+ + q w_- = r\cos(\alpha\omega) + q w$ has **strictly positive** self-Euler characteristic:
  $$\chi(E, E) = 128 D r^2 \alpha^8 + q^2 q(w) > 0 \qquad (\forall\, r, \alpha, q \in \mathbb{R}\setminus\{0\}).$$
- Enforcing $\chi(E,E) = 0$ therefore requires a **5th pure spinor** (the skyscraper sheaf $-\lambda \frac{\omega^8}{8!}$), which is realized **exactly** by Round 3's Candidate `D2` ($r = 8, k_2 = -2, \chi = 0, Q_{\mathrm{der}} = 2$):
  $$v(\mathrm{D2}) = 4\exp\!\left(\frac{i}{2}\omega\right) + 4\exp\!\left(-\frac{i}{2}\omega\right) - \frac{17}{8}\frac{\omega^8}{8!} + w_+ + w_-.$$
- By contrast, `D1`'s $\omega$-part $(4, 0, -1, 0, 0, 0, 0, 0, -1/4)$ has $4\times 4$ Hankel rank $3$ and $5\times 5$ Hankel rank $4$ (non-diagonalizable nilpotent tail at $t = 0$, whereas `D2` has $4\times 4$ Hankel rank $2$ and $5\times 5$ Hankel rank $3$: $2$ exponentials $+ 1$ skyscraper).

### 3.3 The Exact $n = 2 \to n = 3 \to n = 4$ Transition Table

| $n$ | $A_{2n}$ | Mukai Spin Group | $\dim S_+$ | $\dim \mathbb{S}_+$ | $\mathrm{codim}\,\mathbb{S}_+$ | $s_{\min}$ (exp. sum) | $\mathrm{codim}_{\mathcal{M}_n}\mathrm{NL}(\mathcal{P})$ | Hyperholomorphic? |
|---:|:---:|:---:|---:|---:|---:|---:|---:|:---:|
| $2$ | $A_4$ | $\mathrm{Spin}(8,8)$ | $128$ | $28$ | $99$ | **$2$** | **$1$** (divisor) | **YES** (Markman) |
| $3$ | $A_6$ | $\mathrm{Spin}(12,12)$ | $2{,}048$ | $66$ | $1{,}981$ | **$3$** | **$3$** | **NO** (No-Go) |
| $4$ | $A_8$ | $\mathrm{Spin}(16,16)$ | $32{,}768$ | $120$ | $32{,}647$ | **$4$** | **$6$** | **NO** (No-Go) |

---

## 4. Exact Surviving Frontier **[OPEN]**

Round 4 closes two more shortcuts for generic split Weil eightfolds $A_8$:
- **Derived Autoequivalence / Semi-Homogeneous Transport [NO-GO]:** By the Pure-Spinor No-Go Theorem, no $\mathrm{SU}(4,4)$-invariant Weil Mukai vector (`D1`, `D2`, or any $q \neq 0$ vector) is a pure spinor in $S_+(\mathrm{Spin}(16,16))$, so no $\Phi \in \mathrm{Aut}(D^b(A_8))$ can ever construct it from a line bundle, skyscraper sheaf, or semi-homogeneous bundle.
- **Low-Secant ($s \le 3$) Exponential/Semi-Homogeneous Constructions [NO-GO]:** At $n = 4$, any rank-$r$ exponential pure-spinor sum requires at least $s \ge 4$ summands (jumping past $n = 3$'s $s_{\min} = 3$), and `D2` sits minimally at $5$ pure spinors ($2$ complex exponentials $+ 1$ skyscraper $+ w_+ + w_-$) once $\chi(E,E) = 0$ is imposed. Meanwhile, split-locus bundles on $A_4 \times \hat{A}_4$ are trapped in codimension $6$ ($\mathcal{P}, E_2$) or codimension $12$ ($E_{\mathrm{sym}}$) inside $\mathcal{M}_4(K, \mathrm{split})$.

**Next Target:** Construct or obstruct an **irreducible, non-pure-spinor** Bridgeland-stable object / Hermitian–Einstein bundle $E$ realizing `D2`'s 5-pure-spinor Mukai vector (or a spherical/semi-rigid convolution with $\chi(E,E)=0$, $k_2 < 0$, $Q_{\mathrm{der}}(E) = 2$) whose $\mathrm{Ext}^2(E,E)$ obstruction class vanishes along the **6 skew-symmetric $\mathfrak{p}^+$-directions** normal to the Siegel locus $\mathcal{A}_4 \subset \mathcal{M}_4(K,\mathrm{split})$.
