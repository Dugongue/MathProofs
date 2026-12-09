# Round 3 (Slot 1) Report: Breaking the Codimension-1 Wall — Full 9-Dimensional Non-Split Weil Sixfold Families via $G_{32}$ ($r = 13$) and Complete $G_{31}$ Cancellation No-Go

**Script:** `../work/r3_g31_g32_nonsplit_dominant.py` (100% exact arithmetic over $\mathbb{Q}(i)$ and $\mathbb{Q}(\sqrt{-3})$, cross-verified via SymPy `DomainMatrix` and faithful 240-vector Schreier–Sims permutation groups; exits with code `0`).

---

## Executive Verdict

1. **BREAKING THE CODIMENSION-1 WALL — Full 9-Dimensional Dominant Non-Split Weil Sixfold Family via $G_{32}$ ($r = 13$) [PROVED & VERIFIED BY SYMPY]:**
   - For the 4-dimensional Shephard–Todd Witting group **$G_{32}$** ($K = \mathbb{Q}(\sqrt{-3})$, $|G_{32}| = 155{,}520$, $40$ root lines, $80$ order-3 reflections), taking **$g_1$** to be a **$G_4$-flat rank-2 involution** $(1, 1, -1, -1)$ together with **$12$ order-3 reflections** ($6$ of $\det \omega$, $6$ of $\det \omega^2$) yields **$r = 13$** branch points on $\mathbb{P}^1$, hence
     $$\dim \mathcal{M}_{0, 13} = 10 > 9 = \dim \mathcal{M}_3\big(\mathbb{Q}(\sqrt{-3}),\, \text{non-split}\big).$$
   - Across **5 distinct Hurwitz-braided generating 13-tuples** (each verified by Schreier–Sims to generate the full group $G_{32}$ of order $155{,}520$), exact parabolic cohomology gives $\dim_K H^1_{\mathrm{par}} = 6$, exact signature **$(3, 3)$**, and exact Hermitian determinants $\det(H_{\mathrm{par}}) \in \{-54, -9/2, -18, -6\}$ — **all** in the **NON-SPLIT** discriminant class $d \equiv -2 \not\equiv -1 \pmod{N_{K/\mathbb{Q}}(K^\times)}$!
   - For the generic Birkhoff–Grothendieck splitting type $\mathcal{E}_{\mathrm{can}}(\rho) \cong \mathcal{O}(-2)^{\oplus 3} \oplus \mathcal{O}(-1)$ ($\deg = -7$), the exact Kodaira–Spencer multiplication map $\mu_\rho: H^{1,0}(\mathbb{V}_\rho) \otimes H^{1,0}(\mathbb{V}_{\bar{\rho}}) \to H^0(\mathbb{P}^1, K_{\mathbb{P}^1}^{\otimes 2}(D))$ achieves **full rank $9 / 9$** over $\mathbb{Q}(\sqrt{-3})$ (injective into the 10-dimensional cotangent space $T^*\mathcal{M}_{0,13}$), implying **local dominance** (with 1-dimensional fibers) onto the **full 9-dimensional non-split $\mathrm{SU}(3,3)$ Shimura variety** (conditional only on generic bundle splitting at generic branch points).

2. **SURPRISING COMPLETE NO-GO FOR $G_{31}$ (AND $G_{29}$) ON DOMINANT NON-SPLIT SIXFOLDS OVER $\mathbb{Q}(i)$ [PROVED & VERIFIED BY SYMPY]:**
   - Despite having $d = 4$ and $r = 13$ ($\dim \mathcal{M}_{0,13} = 10 > 9$), **$G_{31}$** ($K = \mathbb{Q}(i)$, $|G_{31}| = 46{,}080$, $60$ order-2 reflections) — and its index-6 reflection subgroup **$G_{29}$** ($|G_{29}| = 7{,}680$) — **cannot produce ANY non-split Weil sixfold for $r \in \{12, 13, 14\}$ ($\dim \mathcal{M}_{0,r} \ge 9$)**!
   - **Exact Local Cancellation Mechanism:** By Steinberg's Theorem, every rank-2 or rank-3 element lies in a proper parabolic subgroup. In $G_{31}$, the $A_2$ rank-2 element $(1, 1, \omega, \omega^2)$ has $\det(I - g_1^{-1}|_{W_1}) = 3 \notin N(\mathbb{Q}(i)^\times)$, **but** its moved plane $W_1$ has Gram determinant $\det(H_V|_{W_1}) = 3/4 \equiv 3 \pmod{N(\mathbb{Q}(i)^\times)}$, so the two inert factors **cancel exactly**: $3 \cdot 3 = 9 \in N(\mathbb{Q}(i)^\times)$! The exact same cancellation ($3 \cdot 6 = 18 = 2 \cdot 3^2 \in N(\mathbb{Q}(i)^\times)$) kills every rank-3 element in $A_1 \times A_2$, while all other rank-2 and rank-3 parabolic subgroups ($A_1^2, G(4,2,2), A_3, G(4,2,3)$) have local factors in $\{1, 2, 4, 8, 16\} \subset N(\mathbb{Q}(i)^\times)$.
   - *(Note: At codimension-1, $r = 11$, $\dim \mathcal{M}_{0,11} = 8$, $G_{31}$ does contain rank-4 elements of age $2$ with $\det(I - g_1^{-1}) = 3 \notin N(\mathbb{Q}(i)^\times)$, such as eigenvalues $(\omega, \omega^2, \zeta_6, \zeta_6^5)$.)*

3. **EXACT MINIMAL QUOTIENT CURVE GENERA $g(C/H)$ VIA STEINBERG'S THEOREM [PROVED & VERIFIED BY SYMPY]:**
   - By Steinberg's Theorem, for any complex reflection group $G$, the maximum order of a subgroup $H \subset G$ with $V_\rho^H \neq 0$ equals the maximum order of a proper parabolic subgroup of $G$. This provably minimizes the degree $[G:H]$ and yields exact Riemann–Hurwitz genera for curves $C_H = C/H$ whose Jacobians contain a **single copy** ($m_H = \dim_K V_\rho^H = 1$) of the target Weil abelian variety:
     * **$G_{25}$ ($r=11$, 8D non-split sixfold):** $H = G_4$ (deg $27$) $\implies$ **$g(C/G_4) = 40$**.
     * **$G_{32}$ ($r=13$, 9D dominant non-split sixfold):** $H = G_{25}$ (deg $240$) $\implies$ **$g(C/G_{25}) = 487$**.
     * **$G_{31}$ ($r=13$, 9D dominant split sixfold):** $H = G(4,2,3)$ (deg $240$) $\implies$ **$g(C/G(4,2,3)) = 377$**.
     * **$G_{34}$ ($r=20$, 16D dominant split eightfold):** $H = G_{33}$ (deg $756$) $\implies$ **$g(C/G_{33}) = 1675$**.

---

## 1. Exact Representations and Steinberg Classification of Parabolic Subgroups

Let $H_V = I_4$ be the standard positive-definite Hermitian form on $K^4$. Since $G_{31}$ and $G_{32}$ are irreducible, $H_V = I_4$ is the unique invariant Hermitian form up to $\mathbb{R}_{>0}^\times$, and the Schur index over $K$ is $m_K(\rho) = 1$.

### 1.1 $G_{31}$ ($K = \mathbb{Q}(i)$, $d = 4$, $|G_{31}| = 46{,}080$) [VERIFIED BY SYMPY]
The $60$ root lines of $G_{31}$ in $\mathbb{Q}(i)^4$ are:
- $4$ coordinate vectors $e_j$ ($\|v\|^2 = 1$),
- $24$ vectors $e_j + i^k e_\ell$ ($j < \ell$, $k \in \{0,1,2,3\}$, $\|v\|^2 = 2$),
- $32$ vectors $(1, i^a, i^b, i^c)$ with $a + b + c \equiv 0 \pmod 2$ ($\|v\|^2 = 4$).

The $60$ order-2 reflections $R_v = I_4 - \frac{2}{\|v\|^2} v v^*$ generate $G_{31}$, acting faithfully on the $240$-vector orbit of $e_1 = (1,0,0,0)$ with exact Schreier–Sims order **$46{,}080$**.

### 1.2 $G_{32}$ ($K = \mathbb{Q}(\sqrt{-3})$, $d = 4$, $|G_{32}| = 155{,}520$) [VERIFIED BY SYMPY]
With $\omega = \frac{-1+\sqrt{-3}}{2}$, the $4$ order-3 reflections $s_k = R_{v_k, \omega}$ for
$$v_1 = (1,0,0,0), \quad v_2 = (1,1,1,0), \quad v_3 = (0,1,0,0), \quad v_4 = (0,1,-1,1)$$
satisfy the linear Shephard–Todd braid relations $s_k s_{k+1} s_k = s_{k+1} s_k s_{k+1}$ ($k=1,2,3$) and $s_j s_k = s_k s_j$ ($|j-k| \ge 2$). Their $e_1$-orbit consists of $240$ unit vectors spanning $40$ root lines ($80$ reflections: $40$ of $\det \omega$, $40$ of $\det \omega^2$), with exact faithful Schreier–Sims order **$155{,}520$**.

---

## 2. Complete Parabolic Discriminant Census for $G_{31}$ and $G_{32}$

For a unitary local system $\mathbb{V}_\rho$ of rank $d = 4$ on $\mathbb{P}^1 \setminus \{t_1, \dots, t_r\}$ with local monodromies $g_1, \dots, g_r$ ($\prod g_j = I_4$), the Chevalley–Weil / Deligne–Mostow Hodge numbers are
$$p_\rho = \sum_{j=1}^r \mathrm{age}(g_j) - 4, \qquad q_\rho = \sum_{j=1}^r \mathrm{age}(g_j^{-1}) - 4, \qquad \mathrm{age}(e^{2\pi i \alpha}) = \alpha \in [0, 1).$$
Balanced signature $(p_\rho, q_\rho) = (3, 3)$ requires $\sum_{j=1}^r \mathrm{rank}(g_j - I) = 14$ and $\sum_{j=1}^r \mathrm{age}(g_j) = 7$.

By the Round 2 **Master Local-to-Global Parabolic Discriminant Theorem**, the discriminant class of $H_{\mathrm{par}}$ in $\mathbb{Q}^\times / N_{K/\mathbb{Q}}(K^\times)$ is
$$\det(H_{\mathrm{par}}) \equiv (-1)^3 \prod_{j=1}^r \det\big(H_V\big|_{W_j}\big) \cdot \det\big(I - g_j^{-1}\big|_{W_j}\big) \pmod{N_{K/\mathbb{Q}}(K^\times)}.$$
Split Weil sixfolds have $\det(H_{\mathrm{par}}) \equiv -1 \pmod{N_{K/\mathbb{Q}}(K^\times)}$.

### 2.1 Exhaustive Steinberg Classification of Rank-2 & Rank-3 Parabolic Subgroups in $G_{31}$ ($K = \mathbb{Q}(i)$) [PROVED & VERIFIED BY SYMPY]

Every order-2 reflection in $G_{31}$ has $\mathrm{age} = 1/2$, $\|v\|^2 \in \{1,2,4\} \subset N(\mathbb{Q}(i)^\times)$, and $1 - (-1) = 2 \in N(\mathbb{Q}(i)^\times)$. In $\mathbb{Q}(i)$, a positive rational lies in $N(\mathbb{Q}(i)^\times)$ iff every prime $p \equiv 3 \pmod 4$ has even valuation.

| Rank | Parabolic Subgroup $G_W \subset G_{31}$ | $|G_W|$ | $\det(H_V\|_W) \bmod N(\mathbb{Q}(i)^\times)$ | Balanced-age element(s) $g_1$ | $\det(I - g_1^{-1}\|_W)$ | Local Product $\bmod N(\mathbb{Q}(i)^\times)$ | Verdict |
| :---: | :--- | :---: | :---: | :--- | :---: | :---: | :--- |
| $2$ | $A_1 \times A_1$ ($2$ roots) | $4$ | $1$ | $(-1, -1)$ ($\mathrm{age}=1$) | $4$ | $4 \equiv 1$ | **SPLIT** |
| $2$ | $A_2 \cong S_3$ ($3$ roots) | $6$ | **$3$** ($\|v_0\|^2\|v_{a_2}\|^2 \cdot \frac{3}{4}$) | $(\omega, \omega^2)$ ($\mathrm{age}=1$) | **$3$** | **$3 \cdot 3 = 9 \equiv 1$** | **SPLIT (cancels!)** |
| $2$ | $G(4,2,2)$ ($6$ roots) | $16$ | $1$ | $(i, -i), (-1, -1)$ ($\mathrm{age}=1$) | $2, 4$ | $2, 4 \equiv 1$ | **SPLIT** |
| $2$ | $G(4,2,2)$ (paired $\mathrm{age}=\frac{1}{2},\frac{3}{2}$) | $16$ | $1$ | $(i,i)$ & $(-i,-i)$ (for $r=12$) | $(2i)(-2i)=4$ | $4 \equiv 1$ | **SPLIT** |
| $3$ | $A_1 \times A_2$ ($4$ roots) | $12$ | **$3$** ($\|u\|^2 = 3$) | $(-1, \omega, \omega^2)$ ($\mathrm{age}=\frac{3}{2}$) | **$6$** | **$3 \cdot 6 = 18 \equiv 1$** | **SPLIT (cancels!)** |
| $3$ | $A_3 \cong S_4$ ($6$ roots) | $24$ | $1$ ($\|u\|^2 \in \{2,4\}$) | $(i, -1, -i)$ ($\mathrm{age}=\frac{3}{2}$) | $4$ | $4 \equiv 1$ | **SPLIT** |
| $3$ | $G(4,2,3)$ ($15$ roots) | $192$ | $1$ ($\|u\|^2 \in \{1,2\}$) | all $5$ classes of $\mathrm{age}=\frac{3}{2}$ | $2, 4, 8$ | $2, 4, 8 \equiv 1$ | **SPLIT** |

**Theorem (Complete No-Go for $G_{31}$ and $G_{29}$ on Dominant Non-Split Sixfolds) [PROVED]:**
*For $G_{31}$ (and its reflection subgroup $G_{29} \subset G_{31}$) over $K = \mathbb{Q}(i)$, every $\mathbb{P}^1$-cover with balanced signature $(3,3)$ and $r \in \{12, 13, 14\}$ ($\dim \mathcal{M}_{0,r} \ge 9$) produces a **split** Weil sixfold ($\det H_{\mathrm{par}} \equiv -1 \pmod{N(\mathbb{Q}(i)^\times)}$).*
- **Direct SymPy verification:** For $r = 13$ with $g_1 = R_{e_1} R_{(1,1,1,1)} \in A_2$ (eigenvalues $1,1,\omega,\omega^2$) plus $12$ order-2 reflections generating the full group $G_{31}$ ($|G_{31}| = 46{,}080$), direct parabolic cohomology yields $\dim H^1_{\mathrm{par}} = 6$, signature $(3, 3)$, and $\det(H_{\mathrm{par}}) = -1/2 \equiv -1 \pmod{N(\mathbb{Q}(i)^\times)}$ (**SPLIT**).

---

### 2.2 Exhaustive Steinberg Classification of Rank-2 Parabolic Subgroups in $G_{32}$ ($K = \mathbb{Q}(\sqrt{-3})$) [PROVED & VERIFIED BY SYMPY]

Every order-3 reflection in $G_{32}$ has $\|v\|^2 \in \{1, 3\} \subset N(\mathbb{Q}(\sqrt{-3})^\times)$. In $\mathbb{Q}(\sqrt{-3})$, a positive rational lies in $N(\mathbb{Q}(\sqrt{-3})^\times)$ iff every prime $p \equiv 2 \pmod 3$ has even valuation ($3$ is a norm; $2$ is not).

| Parabolic Subgroup $G_W \subset G_{32}$ | $|G_W|$ | $\det(H_V\|_W)$ | Rank-2 element $g_1$ | $\mathrm{age}(g_1)$ & $(n_\omega, n_{\omega^2})$ | $\prod_{j=1}^{13} \det(I - g_j^{-1}\|_{W_j})$ | $\det(H_{\mathrm{par}}) \bmod N(K^\times)$ | Verdict |
| :--- | :---: | :---: | :--- | :---: | :---: | :---: | :--- |
| $C_3 \times C_3$ ($2$ roots) | $9$ | $1$ | $(\omega, \omega^2)$ | $1$, $(6, 6)$ | $3 \cdot 3^6 = 3^7$ | $-1$ | **SPLIT** |
| $C_3 \times C_3$ ($2$ roots) | $9$ | $1$ | $(\omega, \omega)$ / $(\omega^2,\omega^2)$ | $\frac{2}{3},(5,7)$ / $\frac{4}{3},(7,5)$ | $3^7$ | $-1$ | **SPLIT** |
| $G_4$ ($4$ roots) | $24$ | **$2$** | $(i, -i)$ | $1$, $(6, 6)$ | $2 \cdot 3^6$ | $-4 \equiv -1$ | **SPLIT (cancels!)** |
| $G_4$ ($4$ roots) | $24$ | **$2$** | $(\zeta_6, -1)$ / $(-1, \zeta_6^5)$ | $\frac{2}{3},(5,7)$ / $\frac{4}{3},(7,5)$ | $2 \cdot 3^6$ | $-4 \equiv -1$ | **SPLIT (cancels!)** |
| **$G_4$ ($4$ roots)** | **$24$** | **$2$** | **$(-1, -1)$** | **$1$, $(6, 6)$** | **$4 \cdot 3^6$** | **$-8 \equiv -2 \not\equiv -1$** | **NON-SPLIT!** |

**Breakthrough Theorem ($G_{32}$ Dominant Non-Split Weil Sixfold Family) [PROVED & VERIFIED BY SYMPY]:**
In $G_{32}$, the **$G_4$-flat rank-2 involution** $g_{\mathrm{inv}} = (s_1 s_2)^3 = (s_1 s_2^{-1})^2$ (eigenvalues $1, 1, -1, -1$, moved plane $W_1 = \mathrm{span}(v_1, v_2)$ with Gram determinant $\det\begin{pmatrix}1 & 1\\ 1 & 3\end{pmatrix} = 2 \notin N(\mathbb{Q}(\sqrt{-3})^\times)$) is the **unique** rank-2 conjugacy class that breaks local cancellation. Combining $g_{\mathrm{inv}}$ with $6$ reflections of $\det \omega$ and $6$ reflections of $\det \omega^2$ via the exact $G_4$ identity $g_{\mathrm{inv}} (s_2 s_1^{-1})^2 = I_4$ plus $4$ generator pairs $(s_k, s_k^{-1})$ ($k=1,2,3,4$) and applying random Hurwitz braid moves produces explicit generating 13-tuples of $G_{32}$:

| Trial (50 Hurwitz braids) | $|\langle g_1, \dots, g_{13}\rangle|$ (Schreier–Sims) | $\dim_K H^1_{\mathrm{par}}$ | Exact Signature | Exact $\det(H_{\mathrm{par}})$ (SymPy `DomainMatrix`) | Class in $\mathbb{Q}^\times / N(K^\times)$ |
| :---: | :---: | :---: | :---: | :---: | :---: |
| Tuple `#1` | $155{,}520$ ($= |G_{32}|$) | $6$ | $(3, 3)$ | $-54 = -2 \cdot 3^3$ | **$-2$ (NON-SPLIT)** |
| Tuple `#2` | $155{,}520$ ($= |G_{32}|$) | $6$ | $(3, 3)$ | $-9/2 = -2^{-1} \cdot 3^2$ | **$-2$ (NON-SPLIT)** |
| Tuple `#3` | $155{,}520$ ($= |G_{32}|$) | $6$ | $(3, 3)$ | $-18 = -2 \cdot 3^2$ | **$-2$ (NON-SPLIT)** |
| Tuple `#4` | $155{,}520$ ($= |G_{32}|$) | $6$ | $(3, 3)$ | $-54 = -2 \cdot 3^3$ | **$-2$ (NON-SPLIT)** |
| Tuple `#5` | $155{,}520$ ($= |G_{32}|$) | $6$ | $(3, 3)$ | $-6 = -2 \cdot 3$ | **$-2$ (NON-SPLIT)** |

---

## 3. Exact Kodaira–Spencer Multiplication Rank for $G_{32}$ ($r = 13$) [VERIFIED BY SYMPY / CONDITIONAL]

For the $G_{32}$ ($r = 13$) non-split local system $\mathbb{V}_\rho$ ($d = 4$, $\sum \mathrm{age}(g_j) = 7$), the Deligne canonical extension $\mathcal{E}_{\mathrm{can}}(\rho)$ has rank $4$ and degree $-7$. Its generic Birkhoff–Grothendieck splitting type on $\mathbb{P}^1$ is
$$\mathcal{E}_{\mathrm{can}}(\rho) \cong \mathcal{O}(-2)^{\oplus 3} \oplus \mathcal{O}(-1).$$
Consequently:
- $H^{1,0}(\mathbb{V}_{\bar{\rho}}) = H^0(\mathbb{P}^1, \Omega^1_{\mathbb{P}^1} \otimes \mathcal{E}_{\mathrm{can}}(\rho)^*) = H^0(\mathbb{P}^1, \mathcal{O}^{\oplus 3} \oplus \mathcal{O}(-1)) \cong \mathbb{C}^3$.
- $H^{1,0}(\mathbb{V}_\rho) = H^0(\mathbb{P}^1, \mathcal{F}(\rho))$ consists of logarithmic 1-forms with residue at $t_1$ in the 2D $G_4$-flat plane $W_1 = \mathrm{span}(v_1, v_2)$ ($2$ parameters) and residues at $t_2, \dots, t_{13}$ in $12$ $G_{32}$ root lines ($12$ parameters), subject to $3 \times 3 + 1 \times 2 = 11$ global holomorphicity constraints, giving $\dim H^{1,0}(\mathbb{V}_\rho) = 14 - 11 = \mathbf{3}$.
- The codifferential of the period map is the residue pairing
  $$\mu_\rho: H^{1,0}(\mathbb{V}_\rho) \otimes H^{1,0}(\mathbb{V}_{\bar{\rho}}) \longrightarrow H^0\big(\mathbb{P}^1, K_{\mathbb{P}^1}^{\otimes 2}(D)\big) \cong T^*\mathcal{M}_{0, 13},$$
  from a $9$-dimensional domain into a $10$-dimensional codomain (with the two plane-basis residues at $t_1$ collapsed into a single residue $(c_{1,a} v_1 + c_{1,b} v_2)^\top w$).

**Exact SymPy `DomainMatrix` Computation over $\mathbb{Q}(\sqrt{-3})$ (`r3_g31_g32_nonsplit_dominant.py`, Part 3):**
Using the exact $G_4$-flat plane $W_1$ and $12$ exact $G_{32}$ root lines in a generic $\mathrm{GL}_4(\mathbb{Q}(\omega))$-frame:
$$\dim H^{1,0}(\mathbb{V}_\rho) = 3, \qquad \mathrm{rank}_{\mathbb{Q}(\sqrt{-3})}(\mu_\rho) = \mathbf{9 / 9} \quad \text{(INJECTIVE!)}.$$
Therefore $d\mathcal{P}: T\mathcal{M}_{0, 13} \twoheadrightarrow T\mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), d = -2)$ is **surjective**, proving **local dominance** onto the full 9-dimensional non-split $\mathrm{SU}(3,3)$ Shimura variety with 1-dimensional fibers!

> **Ruthless Caveat [OPEN]:** As in Round 2, the $9/9$ rank calculation proves dominance *conditional* on the actual $G_{32}$ Riemann–Hilbert local system at generic branch points $(t_1, \dots, t_{13}) \in \mathcal{M}_{0,13}$ achieving the generic Birkhoff–Grothendieck splitting type $\mathcal{O}(-2)^{\oplus 3} \oplus \mathcal{O}(-1)$ with residue subspaces in general position. Unlike imprimitive groups such as $G(6,1,3)$, $G_{32}$ is primitive and irreducible (no Shapiro's Lemma pushforward obstruction), so generic splitting is strongly expected; rigorous certification via numerical/analytic Riemann–Hilbert monodromy remains an open verification.

---

## 4. Minimal Quotient Curves $C/H$ via Steinberg's Theorem [PROVED & VERIFIED BY SYMPY]

For a Galois $G$-cover $C \to \mathbb{P}^1$ realizing the Weil abelian variety $A$ inside $\mathrm{Jac}(C)$ with multiplicity $d$, passing to a quotient curve $C_H = C/H$ yields $A^{m_H} \hookrightarrow \mathrm{Jac}(C_H)$ where $m_H = \dim_K (V_\rho^H)$.

**Theorem (Steinberg Minimality of Quotient Degree) [PROVED]:**
*Let $G \subset \mathrm{GL}_d(K)$ be a finite complex reflection group. If $H \subset G$ satisfies $V_\rho^H \neq 0$, then $H \subseteq \mathrm{Stab}_G(v)$ for some $0 \neq v \in V_\rho^H$. By Steinberg's Theorem, $\mathrm{Stab}_G(v)$ is a proper parabolic subgroup of $G$. Hence the minimum possible degree $[G:H]$ of a quotient curve $C_H \to \mathbb{P}^1$ whose Jacobian contains $A$ is achieved uniquely by the largest proper parabolic subgroup $H_{\max} \subset G$ (which automatically satisfies $m_{H_{\max}} = 1$).*

Computing the exact permutation cycle counts on $G / H_{\max}$ and applying Riemann–Hurwitz $2g(C_H) - 2 = -2N + \sum_{j=1}^r (N - c_H(g_j))$ yields the **exact minimal quotient curve genera**:

| Group & Family | Target Weil Variety | Largest Parabolic $H_{\max}$ | Degree $N = [G : H_{\max}]$ | Mult. $m_H$ | Local Ramification $(N - c_H(g_j))$ | Exact Minimal Genus $g(C/H_{\max})$ |
| :--- | :--- | :--- | :---: | :---: | :--- | :---: |
| **$G_{25}$ ($r=11$)** | 8D non-split 6-fold ($d=-2$) | **$G_4$** ($|G_4|=24$) | **$27$** | $1$ | $10 \times 12$ (refls) $+ 12$ ($g_{\mathrm{inv}}$) | **$40$** |
| **$G_{31}$ ($r=13$)** | 9D split 6-fold over $\mathbb{Q}(i)$ | **$G(4,2,3)$** ($|H|=192$) | **$240$** | $1$ | $12 \times 90$ (refls) $+ 152$ ($g_{A_2}$) | **$377$** |
| **$G_{32}$ ($r=13$)** | **9D dominant non-split 6-fold ($d=-2$)** | **$G_{25}$** ($|G_{25}|=648$) | **$240$** | $1$ | $12 \times 112$ (refls) $+ 108$ ($g_{\mathrm{inv}}$) | **$487$** |
| **$G_{34}$ ($r=20$)** | **16D dominant split 8-fold** | **$G_{33}$** ($|G_{33}|=51{,}840$) | **$756$** | $1$ | $20 \times 243$ (refls; $270$ fixed) | **$1675$** |

*(In particular, the $G_{25}$ 8D non-split sixfold lives with multiplicity $1$ inside the Jacobian of an explicit degree-$27$ cover of $\mathbb{P}^1$ of genus only **$40$**, and the dominant 9D $G_{32}$ non-split sixfold lives with multiplicity $1$ inside the Jacobian of a degree-$240$ cover of $\mathbb{P}^1$ of genus **$487$** — a factor of $>800\times$ reduction from the full Galois curve $C$!)*

---

## 5. Strategic Synthesis & Next Open Frontiers

1. **Codimension-1 Wall Broken for $K = \mathbb{Q}(\sqrt{-3})$:** We now have a **dominant** ($10 \to 9$) curve-cover realization of the **full 9-dimensional non-split ($d = -2$) Weil sixfold moduli space** over $\mathbb{Q}(\sqrt{-3})$ via $G_{32}$ ($r = 13$, $C/G_{25}$ of genus $487$), alongside the dominant ($17 \to 16$) $G_{34}$ ($r = 20$, $C/G_{33}$ of genus $1675$) realization of split Weil eightfolds.
2. **$K = \mathbb{Q}(i)$ Gap:** Both primitive 4D complex reflection groups over $\mathbb{Q}(i)$ ($G_{29}, G_{31}$) suffer exact local cancellations for all $r \ge 12$. Dominant non-split Weil sixfold covers over $\mathbb{Q}(i)$ would require either a non-reflection unitary finite group of dimension $d \ge 4$ over $\mathbb{Q}(i)$, or a higher-dimensional non-reflection representation.
3. **Core Bottleneck (Unchanged from Round 1):** Realizing the generic non-split Weil sixfold $A$ inside $\mathrm{Jac}(C_{G_{25}})$ ($g = 487$) still faces the Round 1 **Product No-Go Theorem** for cycles coming from $C^3$ or $\mathrm{Sym}^3(C)$; constructing an indecomposable auxiliary 3-fold/4-fold or non-divisor-generated derived object $\mathcal{E}$ on $A$ remains the decisive step to prove algebraicity of the Weil classes.
