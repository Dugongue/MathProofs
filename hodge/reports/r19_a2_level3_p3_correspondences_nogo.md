# Round 19 (Slot 2) Report: Classification & Obstructions of Level-3 Weight-3 Correspondences $\Gamma \in \mathrm{CH}^3(Y \times A_6)$ Engaging $P^3(A_6)$

**Verification script:** `work/r19_level3_p3_correspondences.py` (100% exact SymPy exterior-algebra, quaternion-algebra, and $\mathfrak{sl}_6(\mathbb{C})$ representation-theoretic verification; exits `0`).  
**Epistemic status tags:** `PROVED`, `VERIFIED BY SYMPY`, `NO-GO`, `OPEN`.

---

## Executive Summary

Round 18 (Slot 2) proved the **Hodge-Level-3 Isotrivial Normal-Function No-Go Theorem** ($J_a(P^3(A_6)) = 0$), establishing that engaging the primitive third cohomology $P^3(A_6, \mathbb{Q})$ ($\dim_{\mathbb{Q}} = 208$) of a generic Weil sixfold $A_6$ via a fixed variety $Y$ requires a **codimension-$3$ correspondence** $\Gamma \in \mathrm{CH}^3(Y \times \hat{A}_6)_{\mathbb{Q}}$ on a $\ge 3$-fold $Y$ with $h^{3,0}(Y) > 0$.

This report classifies and systematically obstructs every standard class of weight-$3$ hosts $Y$ and codimension-$3$ correspondences $\Gamma \in \mathrm{CH}^3(Y \times \hat{A}_6)_{\mathbb{Q}}$, revealing an **exact Brauer/quaternion dichotomy** between split and non-split Weil sixfolds and a **general factorization trap**:

1. **Exact Endomorphism Quaternion Algebra & Split-vs-Non-Split Strict CY3 Dichotomy (`PROVED & VERIFIED BY SYMPY` — `NO-GO` for Non-Split Weil Sixfolds):**
   - For a generic Weil sixfold $A_6$ over $K = \mathbb{Q}(\sqrt{-D})$ with Hermitian form $H$ of signature $(3,3)$, the true Mumford–Tate group is $\mathrm{MT}(A_6) = \{g \in \mathrm{GU}(3,3) : \det_K(g) = \nu(g)^3\} = \mathbb{G}_m \cdot \mathrm{SU}(3,3)$ (strictly smaller than $\mathrm{GU}(3,3)$, because $\mathrm{Hg}(A_6) = \mathrm{SU}(3,3)$ fixes $W_K(A_6)$).
   - Under $\mathrm{MT}(A_6)$, the Weil-class-induced Hodge star $\Phi: \Lambda^3 V_+ \xrightarrow{\sim} \Lambda^3 V_-$ is $\mathrm{MT}(A_6)$-equivariant, preserves all $(p,q)$-types, and satisfies $i_K \Phi = -\Phi i_K$, $\Phi^2 = -\frac{1}{64 D^3 \det(H)} \mathrm{id}$. Thus the endomorphism algebra of $P^3(A_6, \mathbb{Q})^{\sigma=1}$ is the **exact quaternion algebra**
     $$D_{\mathrm{end}} := \mathrm{End}_{\mathrm{MT}(A_6)}\!\big(P^3(A_6, \mathbb{Q})^{\sigma=1}\big) \cong \big(-D,\, -\det(H)\big)_{\mathbb{Q}},$$
     which splits ($\cong M_2(\mathbb{Q})$) **if and only if** $-\det(H) \in N_{K/\mathbb{Q}}(K^\times)$ — **literally the exact definition of a split Weil sixfold!**
   - **Non-Split Strict CY3 No-Go (`NO-GO`):** For **every** generic non-split Weil sixfold (in particular our $G_{32}$, $r = 13$, $d = -2$, $K = \mathbb{Q}(\sqrt{-3})$ family, where $D_{\mathrm{end}} = (-3, 2)_{\mathbb{Q}}$ is a **division quaternion algebra** ramified at $\{2, 3\}$), $P^3(A_6, \mathbb{Q})^{\sigma=1}$ ($\dim 40$, Hodge numbers **$(2, 18, 18, 2)$**) and $P^3(A_6, \mathbb{Q})^{\sigma \neq 1}$ ($\dim 168$, Hodge numbers **$(18, 66, 66, 18)$**) are **both $\mathbb{Q}$-irreducible with $h^{3,0} \in \{2, 18\} > 1$**. Hence **NO strict Calabi–Yau $3$-fold** ($h^{3,0}(Y) = 1$, $h^{2,0}(Y) = h^{1,0}(Y) = 0$) admits **any** nonzero rational Hodge correspondence to $P^3(A_6, \mathbb{Q})$, and every non-circular Künneth product in $(\mathrm{pr}_{\hat{A}_6})_*(\Gamma^2)$ vanishes on $W_K(\hat{A}_6)$. *(In sharp contrast, on a **split** Weil sixfold, $D_{\mathrm{end}} \cong M_2(\mathbb{Q})$ splits $P^3(A_6, \mathbb{Q})^{\sigma=1} \cong M_{20} \oplus M_{20}$ into two CY3-type summands of Hodge numbers **$(1, 9, 9, 1)$**.)*
2. **Product $3$-Fold $Y = S \times C$ No-Go Theorem (`PROVED & VERIFIED BY SYMPY` — `NO-GO`):**
   - For any smooth surface $S$ and smooth curve $C$, $H^3(S)$ and $H^1(S)(-1)$ have Hodge level $1$ (killed by $J_a(P^3(A_6)) = 0$), so any Hodge morphism $H^3(S \times C, \mathbb{Q}) \to P^3(A_6, \mathbb{Q})$ factors through $H^2(S, \mathbb{Q}) \otimes H^1(C, \mathbb{Q})$.
   - Using the exact Hodge-cocharacter spread formula $\mathrm{spread}_\mu(V(a_1,a_2,a_3,a_4,a_5)) = a_1 + 2a_2 + 3a_3 + 2a_4 + a_5$ for $\mathfrak{sl}_6(\mathbb{C})$ and complete Pieri decompositions:
     * Under **independent** $\mathrm{MT}(S \times C) = \mathrm{MT}(S) \times \mathrm{MT}(C)$, the simple ideal $\mathfrak{sl}_6(\mathbb{C})$ acts trivially on one factor, capping $\mathrm{spread}_\mu \le 2 < 3 = \mathrm{spread}_\mu(V(\varpi_3)) = \mathrm{spread}_\mu(V(\varpi_2+\varpi_5))$: **zero** rational Hodge morphism to $P^3(A_6, \mathbb{Q})$ exists!
     * Even under a **diagonal** subgroup $\mathrm{MT}(S \times C) \subsetneq \mathrm{MT}(S) \times \mathrm{MT}(C)$, hitting $P^3(A_6, \mathbb{Q})^{\sigma=1}$ forces **BOTH** $A_6 \subset \mathrm{Jac}(C)$ (up to isogeny) **AND** $(\Lambda^2 V_+ \oplus \Lambda^2 V_-) \subset H^2(S, \mathbb{C})$ (completely circular!).
3. **Symmetric-Cube $C^{(3)}$ Correspondence Trap & Level-3 Square-Correspondence Factorization Theorem (`PROVED & VERIFIED BY SYMPY` — `NO-GO`):**
   - For **any** smooth projective $3$-fold $Y$ with a morphism $f: Y \to A_6$, pulling back the canonical identity correspondence $\mathcal{P}_3 = \mathcal{P}^3 / 3! \in \mathrm{CH}^3(A_6 \times \hat{A}_6)_{\mathbb{Q}}$ via $\Gamma_3 = (f \times \mathrm{id}_{\hat{A}_6})^*(\mathcal{P}^3 / 3!)$, squaring, and pushing forward obeys the **exact factorization identity**
     $$(\mathrm{pr}_{\hat{A}_6})_*(\Gamma_3^2) = 20 \cdot \mathcal{F}_{A_6}\big(f_*[Y]\big) \in \mathrm{CH}^3(\hat{A}_6)_{\mathbb{Q}},$$
     where $\mathcal{F}_{A_6}$ is an isomorphism preserving $\mathbb{Q}\omega^3 \xrightarrow{\sim} \mathbb{Q}\hat{\omega}^3$ and $W_K(A_6) \xrightarrow{\sim} W_K(\hat{A}_6)$. Thus $(\mathrm{pr}_{\hat{A}_6})_*(\Gamma_3^2)$ hits $W_K(\hat{A}_6)$ **if and only if** $f_*[Y]$ *already* hits $W_K(A_6)$!
   - On $Y = C^{(3)}$ (including our unconditionally dominant $G_{32}$, $r = 13$ curve $C_s / G_{25}$ of genus $g = 487$ with $\Sigma_3: C^{(3)} \to A_6$), $(\Sigma_3)_*[C^{(3)}] = \frac{1}{6}\alpha_*[C]^{*3} \in \mathbb{Q}\omega^3 \perp W_K(A_6)$, so **every** correspondence $\Gamma \in \mathrm{CH}^3(C^{(3)} \times \hat{A}_6)_{\mathbb{Q}}$ generated by divisors/diagonals on $C^3 \times \hat{A}_6$ (and pullbacks of $\mathcal{P}, \mathcal{P}_K, \omega, \hat{\omega}$) is **$\mathrm{U}(1)_K$-invariant** (weight $0$), hence $(\mathrm{pr}_{\hat{A}_6})_*(\Gamma^2)$ has **EXACT ZERO** projection onto $W_K(\hat{A}_6)$ ($\mathrm{U}(1)_K$-weights $\pm 6$).
4. **Minimal Requirements for a Non-Factoring Level-3 Host $Y$ (`PROVED`):** Any non-circular level-$3$ host $Y$ for a generic non-split Weil sixfold must satisfy $h^{3,0}(Y) \ge 2$, $b_3(Y) \ge 40$, $h^{2,1}(Y) \ge 18$, indecomposable $\mathrm{MT}^{\mathrm{der}}(H^3(Y)) \twoheadrightarrow \mathrm{SU}(3,3)/\mu_3$, and carry a **non-factoring, $\mathrm{GU}(3,3)$-breaking** correspondence $\Gamma \in \mathrm{CH}^3(Y \times \hat{A}_6)_{\mathbb{Q}}$.

---

## 1. Exact Endomorphism Quaternion Algebra of $P^3(A_6, \mathbb{Q})^{\sigma=1}$ & The Strict CY3 No-Go Theorem (`PROVED & VERIFIED BY SYMPY`)

### 1.1 True Mumford–Tate Group $\mathrm{MT}(A_6) = \mathbb{G}_m \cdot \mathrm{SU}(3,3)$ and Exact Quaternion Algebra $D_{\mathrm{end}}$

Let $A_6$ be a generic Weil sixfold for an imaginary quadratic field $K = \mathbb{Q}(\sqrt{-D})$ ($D \in \mathbb{Z}_{>0}$ squarefree), with $V = H^1(A_6, \mathbb{Q})$ ($\dim_{\mathbb{Q}} V = 12$), $K$-action $J \in \mathrm{End}_{\mathbb{Q}}(V)$ ($J^2 = -D\,\mathrm{id}$), and polarization symplectic form $E: V \times V \to \mathbb{Q}$ satisfying $E(Ju, Jv) = D \cdot E(u, v)$. The associated $K$-Hermitian form of signature $(3, 3)$ is
$$H(u, v) := E(Ju, v) + \sqrt{-D}\, E(u, v),$$
whose discriminant $\det(H) \in \mathbb{Q}^\times / N_{K/\mathbb{Q}}(K^\times)$ is negative ($\det(H) < 0$). Recall that $A_6$ is a **split** Weil sixfold iff $-\det(H) \in N_{K/\mathbb{Q}}(K^\times)$ (e.g. $\det(H) = -1$), and **non-split** otherwise (e.g. our $G_{32}$, $r = 13$ family with $K = \mathbb{Q}(\sqrt{-3})$ and $\det(H) = -2$).

Decompose $V_{\mathbb{C}} = V_+ \oplus V_-$ into $\pm\sqrt{-D}$-eigenspaces of $J$ ($\dim_{\mathbb{C}} V_\pm = 6$, each of Hodge signature $(3,3)$). On $\Lambda^6 V_+ \subset H^6(A_6, \mathbb{C})$, the Hodge cocharacter $h(u)$ ($u \in \mathbb{C}^\times$) acts by $u^3 \bar{u}^3 = |u|^6 = \nu(h(u))^3$. Hence the **true** Mumford–Tate group of a generic Weil sixfold is
$$\mathrm{MT}(A_6) = \big\{g \in \mathrm{GU}(V, H) : \det_K(g) = \nu(g)^3\big\} = \mathbb{G}_m \cdot \mathrm{SU}(3,3) \subsetneq \mathrm{GU}(3,3),$$
with Hodge group $\mathrm{Hg}(A_6) = \mathrm{SU}(3,3)$ (fixing $W_K(A_6)_{\mathbb{C}} = \Lambda^6 V_+ \oplus \Lambda^6 V_-$).

**Theorem 1.1 (Exact Quaternion Algebra & Split-vs-Non-Split Dichotomy — `PROVED & VERIFIED BY SYMPY`).**
*Let $A_6$ be a generic Weil sixfold for $K = \mathbb{Q}(\sqrt{-D})$ with Hermitian form $H$ of signature $(3,3)$. Then:*
1. *The primitive cohomology $P^3(A_6, \mathbb{Q})^{\sigma \neq 1}$ ($\dim_{\mathbb{Q}} = 168$, complexification $V(\varpi_2 + \varpi_5) \oplus V(\varpi_1 + \varpi_4)$) is **always** $\mathbb{Q}$-irreducible under $\mathrm{MT}(A_6)$, with Hodge numbers **$(18, 66, 66, 18)$**.*
2. *On $P^3(A_6, \mathbb{Q})^{\sigma = 1}$ ($\dim_{\mathbb{Q}} = 40$, complexification $\Lambda^3 V_+ \oplus \Lambda^3 V_- \cong V(\varpi_3)^{\oplus 2}$), the endomorphism algebra of rational Hodge structures is the central simple quaternion algebra*
   $$D_{\mathrm{end}} := \mathrm{End}_{\mathrm{MT}(A_6)}\!\big(P^3(A_6, \mathbb{Q})^{\sigma = 1}\big) \cong \big(-D,\, -\det(H)\big)_{\mathbb{Q}}.$$
3. *(Exact Split-vs-Non-Split Dichotomy):*
   - *If $A_6$ is **non-split** ($-\det(H) \notin N_{K/\mathbb{Q}}(K^\times)$), then $D_{\mathrm{end}}$ is a **division quaternion algebra** over $\mathbb{Q}$, and $P^3(A_6, \mathbb{Q})^{\sigma = 1}$ is **$\mathbb{Q}$-irreducible** of dimension $40$ with Hodge numbers **$(2, 18, 18, 2)$**.*
   - *If $A_6$ is **split** ($-\det(H) \in N_{K/\mathbb{Q}}(K^\times)$), then $D_{\mathrm{end}} \cong M_2(\mathbb{Q})$, and $P^3(A_6, \mathbb{Q})^{\sigma = 1} \cong M_{20} \oplus M_{20}$ splits over $\mathbb{Q}$ into two isomorphic $20$-dimensional $\mathbb{Q}$-irreducible rational Hodge structures, each of CY3-type Hodge numbers **$(1, 9, 9, 1)$**.*

*Proof.*
Choose a $K$-orthogonal $\mathbb{Q}$-basis $\{x_i, y_i = J x_i\}_{i=1}^6$ of $V$ with $E(x_i, y_i) = h_i \in \mathbb{Q}^\times$, so $H = \mathrm{diag}(-h_1, \dots, -h_6)$ and $\det(H) = \prod_{i=1}^6 h_i$. Set $e_i = \sqrt{-D}\, x_i + y_i \in V_+$ and $f_i = \overline{e_i} = -\sqrt{-D}\, x_i + y_i \in V_-$, so $E(e_i, f_j) = 2\sqrt{-D}\, h_i \delta_{ij}$. Let $B = \Lambda^3 E$ be the induced skew-symmetric pairing on $\Lambda^3 V$ and $\Omega_+ = e_1 \wedge \dots \wedge e_6 \in \Lambda^6 V_+$. Define $\Phi_+: \Lambda^3 V_+ \to \Lambda^3 V_-$ by
$$B(\Phi_+(\alpha), \beta) = \frac{\alpha \wedge \beta}{\Omega_+} \qquad (\forall\, \alpha, \beta \in \Lambda^3 V_+),$$
explicitly $\Phi_+(e_I) = \frac{\mathrm{sgn}(I, I^c)}{-8(\sqrt{-D})^3 \prod_{j \in I^c} h_j} f_{I^c}$, and define $\Phi_-: \Lambda^3 V_- \to \Lambda^3 V_+$ as its $\mathrm{Gal}(K/\mathbb{Q})$-conjugate. Then $\Phi := \Phi_+ + \Phi_-$ is $\mathbb{Q}$-rational on $P^3(A_6, \mathbb{Q})^{\sigma=1}$, commutes with $\mathrm{MT}(A_6) = \mathbb{G}_m \cdot \mathrm{SU}(3,3)$ (since $g^*\Omega_+ = \det_K(g)\Omega_+ = \nu(g)^3\Omega_+$ cancels the scaling $\nu(g)^3$ of $B$; explicitly checked on all $10$ Chevalley generators of $\mathfrak{sl}_6(\mathbb{C})$ in `work/r19_level3_p3_correspondences.py`), preserves all $(p,q)$-Hodge types (mapping $(3,0) \to (3,0)$ since $E$ pairs $V_+^{1,0}$ with $V_-^{0,1}$), anti-commutes with the $K$-action $i_K$ ($i_K^2 = -D$, $i_K \Phi = -\Phi i_K$), and satisfies
$$\Phi^2 = \frac{-1}{64 D^3 \det(H)} \cdot \mathrm{id}_{40}.$$
Hence $D_{\mathrm{end}} = \left(-D,\, -\frac{1}{64 D^3 \det(H)}\right)_{\mathbb{Q}} \cong (-D,\, -D\det(H))_{\mathbb{Q}} \cong (-D,\, -\det(H))_{\mathbb{Q}}$ (using $D = N_{K/\mathbb{Q}}(\sqrt{-D})$). By the norm criterion for quaternion algebras, $(-D, -\det(H))_{\mathbb{Q}} \cong M_2(\mathbb{Q})$ iff $-\det(H) \in N_{K/\mathbb{Q}}(K^\times)$. For $P^3(A_6, \mathbb{Q})^{\sigma \neq 1}$, $V(\varpi_2 + \varpi_5)$ and $V(\varpi_1 + \varpi_4)$ are non-isomorphic even over $\mathrm{SL}_6(\mathbb{C})$, so it is always $\mathbb{Q}$-irreducible. $\blacksquare$

> [!IMPORTANT]
> **Application to our $G_{32}$ ($r = 13$, $d = -2$, $K = \mathbb{Q}(\sqrt{-3})$) Family (`VERIFIED BY SYMPY`):**
> Here $D = 3$ and $\det(H) = -2$, so $D_{\mathrm{end}} = (-3, 2)_{\mathbb{Q}}$. Its local Hilbert symbols are $(-3, 2)_3 = \left(\frac{2}{3}\right) = -1$ and $(-3, 2)_2 = (-1)^{(9-1)/8} = -1$ (and $+1$ at all other places). Thus $D_{\mathrm{end}}$ is the **division quaternion algebra ramified at $\{2, 3\}$**, forcing $P^3(A_6, \mathbb{Q})^{\sigma=1}$ to be **$\mathbb{Q}$-irreducible** of Hodge numbers **$(2, 18, 18, 2)$**. (Note also that Round 18's $J_a(P^3(A_6)) = 0$ holds unconditionally for *both* split and non-split Weil sixfolds, since $h^{3,0} \in \{1, 2, 18\}$ is always strictly positive.)

### 1.2 The Strict Calabi–Yau $3$-Fold No-Go Theorem (`PROVED & VERIFIED BY SYMPY` — `NO-GO`)

**Theorem 1.2 (Strict CY3 No-Go for Generic Non-Split Weil Sixfolds — `PROVED & VERIFIED BY SYMPY`, `NO-GO`).**
*Let $A_6$ be a generic **non-split** Weil sixfold (e.g., $G_{32}$ with $K = \mathbb{Q}(\sqrt{-3})$, $d = -2$), and let $Y$ be **any** smooth projective variety with $h^{3,0}(Y) \le 1$ — in particular, **any strict Calabi–Yau $3$-fold** ($h^{3,0}(Y) = 1$, $h^{1,0}(Y) = h^{2,0}(Y) = 0$) or any Fano/uniruled $3$-fold ($h^{3,0}(Y) = 0$). Then:*
1. *Every rational Hodge morphism $\Phi: H^3(Y, \mathbb{Q}) \to P^3(A_6, \mathbb{Q})$ is **identically zero**.*
2. *When $Y$ is a **strict Calabi–Yau $3$-fold** and $\Gamma \in \mathrm{CH}^3(Y \times \hat{A}_6)_{\mathbb{Q}}$ is **any** codimension-$3$ correspondence whose fiber restriction $\Gamma_{0,6} \in H^0(Y) \otimes \mathrm{Hdg}^3(\hat{A}_6)$ is non-circular (i.e., $\Gamma_{0,6}|_{W_K(\hat{A}_6)} = 0$), the pushforward $(\mathrm{pr}_{\hat{A}_6})_*(\Gamma^2) \in \mathrm{CH}^3(\hat{A}_6)_{\mathbb{Q}}$ satisfies*
   $$\mathrm{cl}\big((\mathrm{pr}_{\hat{A}_6})_*(\Gamma^2)\big) \in \mathbb{Q}\hat{\omega}^3, \qquad \mathrm{cl}\big((\mathrm{pr}_{\hat{A}_6})_*(\Gamma^2)\big)\big|_{W_K(\hat{A}_6)} = \mathbf{0}.$$

*Proof.*
1. By Theorem 1.1(3), every nonzero rational sub-Hodge structure $W \subseteq P^3(A_6, \mathbb{Q})$ has $h^{3,0}(W) \in \{2, 18, 20\}$, so $h^{3,0}(W) \ge 2 > 1 \ge h^{3,0}(Y)$. Since $\Phi_{\mathbb{C}}$ surjects $H^{3,0}(Y) \twoheadrightarrow W^{3,0}$, we must have $W = 0$.
2. On a strict CY3 $Y$, $H^1(Y) = H^5(Y) = 0$ and $H^2(Y), H^4(Y)$ are pure of Hodge level $0$ (types $(1,1)$ and $(2,2)$). Thus in the Künneth decomposition $\mathrm{cl}(\Gamma) = \sum_{p+q=6} \Gamma_{p,q}$:
   - $\Gamma_{1,5} = \Gamma_{5,1} = 0$;
   - $\Gamma_{4,2} \in H^4(Y) \otimes \mathrm{Hdg}^1(\hat{A}_6) = H^4(Y) \otimes \mathbb{Q}\hat{\omega}$ and $\Gamma_{2,4} \in H^2(Y) \otimes \mathrm{Hdg}^2(\hat{A}_6) = H^2(Y) \otimes \mathbb{Q}\hat{\omega}^2$, so $\Gamma_{2,4} \cup \Gamma_{4,2} \in H^6(Y) \otimes \mathbb{Q}\hat{\omega}^3 \perp W_K(\hat{A}_6)$;
   - By (1), $\Gamma_{3,3} \in H^3(Y) \otimes (\hat{\omega} \wedge H^1(\hat{A}_6))$, so $\Gamma_{3,3} \cup \Gamma_{3,3} \in H^6(Y) \otimes (\hat{\omega}^2 \wedge H^2(\hat{A}_6)) \perp W_K(\hat{A}_6)$;
   - Finally, $\Gamma_{6,0} \cup \Gamma_{0,6} \in H^6(Y) \otimes \mathbb{Q}\hat{\omega}^3$ by the non-circularity hypothesis $\Gamma_{0,6}|_{W_K} = 0$.
   Integrating over $Y$ gives $\mathrm{cl}((\mathrm{pr}_{\hat{A}_6})_*(\Gamma^2)) \in \mathbb{Q}\hat{\omega}^3 \perp W_K(\hat{A}_6)$. $\blacksquare$

*(Note: Hyper-Kähler $3$-folds do not exist since holomorphic symplectic manifolds have even complex dimension.)*

---

## 2. The Product $3$-Fold $Y = S \times C$ No-Go Theorem (`PROVED & VERIFIED BY SYMPY` — `NO-GO`)

Let $Y = S \times C$ be the product of any smooth projective surface $S$ and any smooth projective curve $C$. By Künneth,
$$H^3(S \times C, \mathbb{Q}) = \big(H^2(S, \mathbb{Q}) \otimes H^1(C, \mathbb{Q})\big) \oplus H^3(S, \mathbb{Q}) \oplus H^1(S, \mathbb{Q})(-1).$$
Since $H^3(S, \mathbb{Q}) \cong H^1(S, \mathbb{Q})(-1)$ by Hard Lefschetz on $S$, **both** $H^3(S, \mathbb{Q})$ and $H^1(S, \mathbb{Q})(-1)$ have Hodge level $1$ (type $(2,1) \oplus (1,2)$), so Round 18 Theorem 2.1 ($J_a(P^3(A_6)) = 0$) kills every rational Hodge morphism from those two summands to $P^3(A_6, \mathbb{Q})$. Any nonzero morphism $H^3(S \times C, \mathbb{Q}) \to P^3(A_6, \mathbb{Q})$ therefore factors **purely** through $H^2(S, \mathbb{Q}) \otimes H^1(C, \mathbb{Q})$.

**Theorem 2.1 (Product $3$-Fold $S \times C$ No-Go & Circularity Theorem — `PROVED & VERIFIED BY SYMPY`, `NO-GO`).**
*Let $A_6$ be a generic Weil sixfold (split or non-split), $S$ any smooth projective surface, and $C$ any smooth projective curve. Let $G = \mathrm{MT}(S \times C \times A_6)$, with derived Lie algebra $\mathfrak{g}_{\mathbb{C}} \subseteq \mathfrak{g}_S \oplus \mathfrak{g}_C$ surjecting onto $\mathfrak{sl}_6(\mathbb{C}) = \mathrm{Lie}(\mathrm{SU}(3,3))_{\mathbb{C}}$. Then:*
1. *(Exact Hodge-Spread Formula)* Under the Hodge cocharacter $\mu = \mathrm{diag}(\tfrac{1}{2}, \tfrac{1}{2}, \tfrac{1}{2}, -\tfrac{1}{2}, -\tfrac{1}{2}, -\tfrac{1}{2})$ of $A_6$ on $V_+ = \mathbb{C}^6$, the eigenvalue spread (maximum minus minimum) on any irreducible $\mathfrak{sl}_6(\mathbb{C})$-module $V(\lambda)$ ($\lambda = \sum_{i=1}^5 a_i \varpi_i$) is
   $$\mathrm{spread}_\mu\big(V(\lambda)\big) = a_1 + 2a_2 + 3a_3 + 2a_4 + a_5.$$
   Every irreducible $\mathfrak{sl}_6(\mathbb{C})$-summand $U \subset H^1(C, \mathbb{C})$ has $\mathrm{spread}_\mu(U) \le 1$ (forcing $U \in \{\mathbf{1}, \mathbf{6}, \mathbf{\bar{6}}\}$), and every irreducible $\mathfrak{sl}_6(\mathbb{C})$-summand $W \subset H^2(S, \mathbb{C})$ has $\mathrm{spread}_\mu(W) \le 2$ (forcing $W \in \{\mathbf{1}, \mathbf{6}, \mathbf{\bar{6}}, \mathbf{15}, \mathbf{\overline{15}}, \mathbf{21}, \mathbf{\overline{21}}, \mathbf{35}\}$).
2. *(Independent Product MT No-Go)* If $\mathrm{MT}(S \times C) = \mathrm{MT}(S) \times \mathrm{MT}(C)$ (so $\mathfrak{g}_{\mathbb{C}} = \mathfrak{g}_S \oplus \mathfrak{g}_C$ acts as an external tensor product $W \boxtimes U$ on $H^2(S) \otimes H^1(C)$), then **NO** nonzero rational Hodge morphism $H^3(S \times C, \mathbb{Q}) \to P^3(A_6, \mathbb{Q})$ exists!
3. *(Diagonal MT Circularity Theorem)* Even if $\mathrm{MT}(S \times C) \subsetneq \mathrm{MT}(S) \times \mathrm{MT}(C)$ is a proper diagonal subgroup, a nonzero rational Hodge morphism $H^2(S, \mathbb{Q}) \otimes H^1(C, \mathbb{Q}) \to P^3(A_6, \mathbb{Q})^{\sigma=1}$ exists **only if BOTH**:
   - $U \in \{\mathbf{6}, \mathbf{\bar{6}}\}$ occurs in $H^1(C, \mathbb{C})$ — i.e., **$A_6$ is ALREADY an isogeny factor of $\mathrm{Jac}(C)$**; **AND**
   - $W \in \{\mathbf{15} = \Lambda^2 V_+, \, \mathbf{\overline{15}} = \Lambda^2 V_-\}$ occurs in $H^2(S, \mathbb{C})$ — i.e., **$S$ ALREADY contains the transcendental weight-$2$ motive $(\Lambda^2 V_+ \oplus \Lambda^2 V_-)^{\mathrm{Gal}(K/\mathbb{Q})} \subset H^2(A_6, \mathbb{Q})$**!
   *(Similarly, hitting $P^3(A_6, \mathbb{Q})^{\sigma \neq 1}$ forces $A_6 \subset \mathrm{Jac}(C)$ AND $H^2(S)$ to contain $\Lambda^2 V_+ \oplus \Lambda^2 V_-$ or $(V_+ \otimes V_-)_{\mathrm{prim}} = \mathbf{35} \subset H^2(A_6)$.)*

*Proof.*
Since $\mathfrak{g}_{\mathbb{C}}$ is semisimple and surjects onto the **simple** Lie algebra $\mathfrak{sl}_6(\mathbb{C})$, it contains a simple ideal $\mathfrak{h} \cong \mathfrak{sl}_6(\mathbb{C})$ mapping isomorphically onto $\mathrm{Lie}(\mathrm{SU}(3,3))_{\mathbb{C}}$. Restricting $\mathfrak{g}_{\mathbb{C}} \hookrightarrow \mathfrak{g}_S \oplus \mathfrak{g}_C$ to $\mathfrak{h}$ yields $(\rho_S, \rho_C): \mathfrak{h} \to \mathfrak{g}_S \oplus \mathfrak{g}_C$, where each component is either $0$ or injective.
- Because the Hodge cocharacter of $S \times C \times A_6$ is diagonal $(h_S, h_C, h_{A_6})$, its projection to $\mathfrak{h}$ is $\mu$ (up to central scalars, which do not alter the eigenvalue spread on any irreducible $\mathfrak{h}$-module). Since $H^1(C)$ has Hodge types $(1,0), (0,1)$ (spread $1$) and $H^2(S)$ has $(2,0), (1,1), (0,2)$ (spread $2$), every irreducible $\mathfrak{h}$-summand $U \subset H^1(C, \mathbb{C})$ has $\mathrm{spread}_\mu(U) \le 1$ and every $W \subset H^2(S, \mathbb{C})$ has $\mathrm{spread}_\mu(W) \le 2$.
- Meanwhile, **both** target irreps $V(\varpi_3) = \Lambda^3 V_+$ ($\dim 20$) and $V(\varpi_2 + \varpi_5)$ ($\dim 84$) have $\mathrm{spread}_\mu = \mathbf{3}$.
- If $\rho_S = 0$ (resp. $\rho_C = 0$), every $\mathfrak{h}$-summand of $H^2(S) \otimes H^1(C)$ has $\mathrm{spread}_\mu \le 1$ (resp. $\le 2$), strictly less than $3$. In particular, when $\mathrm{MT}(S \times C) = \mathrm{MT}(S) \times \mathrm{MT}(C)$, the simple ideal $\mathfrak{h}$ MUST lie in a single factor $\mathfrak{g}_S$ or $\mathfrak{g}_C$ (so one of $\rho_S, \rho_C$ is zero), proving (2).
- If both $\rho_S, \rho_C$ are injective (diagonal embedding), exhaustive Pieri decomposition of all $8 \times 3 = 24$ pairs $(W, U)$ with $\mathrm{spread}_\mu(W) \le 2$, $\mathrm{spread}_\mu(U) \le 1$ (verified in `work/r19_level3_p3_correspondences.py`, Part 2) shows that $V(\varpi_3)$ occurs **exclusively** in $\mathbf{15} \otimes \mathbf{6}$ and $\mathbf{\overline{15}} \otimes \mathbf{\bar{6}}$, and $V(\varpi_2 + \varpi_5)$ occurs **exclusively** in $\mathbf{15} \otimes \mathbf{\bar{6}}$ and $\mathbf{35} \otimes \mathbf{6}$, proving (3). $\blacksquare$

---

## 3. The Symmetric-Cube $C^{(3)}$ Correspondence Trap & The Level-3 Square-Correspondence Factorization Theorem (`PROVED & VERIFIED BY SYMPY` — `NO-GO`)

Theorem 2.1(3) shows that the only way a product-like construction engages $P^3(A_6)$ is when $A_6$ already sits inside $\mathrm{Jac}(C)$ — which *does* occur on our unconditionally dominant $G_{32}$ ($r = 13$) curve $C_s / G_{25}$ ($g = 487$, with $A_6 \subset \mathrm{Jac}(C_s / G_{25})$)! There, the symmetric cube $Y = C^{(3)} = \mathrm{Sym}^3(C)$ is a smooth projective $3$-fold with $h^{3,0}(C^{(3)}) = \binom{g}{3} \gg 2$, and the Abel–Jacobi sum morphism $\Sigma_3: C^{(3)} \to A_6$ induces a **genuinely surjective** Hodge morphism $H^3(C^{(3)}, \mathbb{Q}) \cong \Lambda^3 H^1(C, \mathbb{Q}) \twoheadrightarrow P^3(A_6, \mathbb{Q})$.

We now prove that **this entire route is a closed trap** — governed by a general factorization theorem and an exact $\mathrm{U}(1)_K$-weight obstruction.

### 3.1 The Level-3 Square-Correspondence Factorization Theorem (`PROVED & VERIFIED BY SYMPY`)

Let $\mathcal{P} = c_1(\mathcal{P}_{A_6}) \in \mathrm{CH}^1(A_6 \times \hat{A}_6)_{\mathbb{Q}}$ be the Poincaré divisor class. Its cube $\mathcal{P}_3 := \mathcal{P}^3 / 3! \in \mathrm{CH}^3(A_6 \times \hat{A}_6)_{\mathbb{Q}}$ lies purely in $H^3(A_6, \mathbb{Q}) \otimes H^3(\hat{A}_6, \mathbb{Q})$ and induces the canonical isomorphism $H^3(A_6, \mathbb{Q}) \xrightarrow{\sim} H^3(\hat{A}_6, \mathbb{Q})^\vee$.

**Theorem 3.1 (Level-3 Square-Correspondence Factorization Theorem — `PROVED & VERIFIED BY SYMPY`, `NO-GO`).**
*Let $Y$ be **any** smooth projective $3$-fold equipped with a morphism $f: Y \to A_6$, and let $\Gamma = (f \times \mathrm{id}_{\hat{A}_6})^*(\Xi) \in \mathrm{CH}^3(Y \times \hat{A}_6)_{\mathbb{Q}}$ be **any** codimension-$3$ correspondence factoring through $f \times \mathrm{id}_{\hat{A}_6}$. Then:*
1. *(General Projection Formula)*
   $$(\mathrm{pr}_{\hat{A}_6})_*(\Gamma^2) = (\mathrm{pr}_{\hat{A}_6}^{A_6 \times \hat{A}_6})_*\!\Big(\big(f_*[Y] \times [\hat{A}_6]\big) \cdot \Xi^2\Big) = [\Xi^2]_*\big(f_*[Y]\big) \in \mathrm{CH}^3(\hat{A}_6)_{\mathbb{Q}}.$$
2. *(Canonical Identity Correspondence $\Xi = \mathcal{P}^3 / 3!$)* Because $(\mathcal{P}^3 / 3!)^2 = \binom{6}{3} (\mathcal{P}^6 / 6!) = 20 \cdot \mathrm{ch}_6(\mathcal{P})$ (verified on all $924$ terms in `work/r19_level3_p3_correspondences.py`),
   $$(\mathrm{pr}_{\hat{A}_6})_*\!\left((f \times \mathrm{id}_{\hat{A}_6})^*\!\left(\frac{\mathcal{P}^3}{3!}\right)^2\right) = 20 \cdot \mathcal{F}_{A_6}\big(f_*[Y]\big) \in \mathrm{CH}^3(\hat{A}_6)_{\mathbb{Q}},$$
   where $\mathcal{F}_{A_6}: H^6(A_6, \mathbb{Q}) \xrightarrow{\sim} H^6(\hat{A}_6, \mathbb{Q})$ maps $\omega^3 \mapsto \hat{\omega}^3$ and $\Omega_\pm \mapsto \hat{\Omega}_\pm$. Hence $(\mathrm{pr}_{\hat{A}_6})_*(\Gamma_3^2)$ has nonzero projection onto $W_K(\hat{A}_6)$ **if and only if** $f_*[Y] \in \mathrm{CH}^3(A_6)_{\mathbb{Q}}$ **ALREADY** has nonzero projection onto $W_K(A_6)$!
3. *(Arbitrary Divisor-Generated $\Xi$)* For **every** $\Xi \in \mathbb{Q}[\mathrm{NS}(A_6 \times \hat{A}_6)_{\mathbb{Q}}]_3$ (any cubic polynomial in $\mathrm{pr}_1^*\omega, \mathrm{pr}_2^*\hat{\omega}, \mathcal{P}, \mathcal{P}_K$), $\Xi$ is invariant under the **full** $\mathrm{GU}(3,3)$ (in particular, has weight $0$ under $T_K = \mathrm{U}(1)_K \subset \mathrm{U}(3,3)$). Thus $[\Xi^2]_*$ maps $\mathbb{Q}\omega^3 \to \mathbb{Q}\hat{\omega}^3 \perp W_K(\hat{A}_6)$ unconditionally!

*Proof.*
(1) is immediate from the projection formula for $f \times \mathrm{id}_{\hat{A}_6}: Y \times \hat{A}_6 \to A_6 \times \hat{A}_6$ composed with $\mathrm{pr}_{\hat{A}_6}^{A_6 \times \hat{A}_6}$. (2) follows from $\frac{1}{(3!)^2} = \frac{20}{6!}$ and the exact SymPy verification $\mathcal{F}_{A_6}(\omega^3) = \hat{\omega}^3$, $\mathcal{F}_{A_6}(\Omega_\pm) = \hat{\Omega}_\pm$. (3) follows because every divisor class in $\mathrm{NS}(A_6 \times \hat{A}_6)_{\mathbb{Q}} = \mathrm{span}_{\mathbb{Q}}\{\omega_1, \omega_2, \mathcal{P}, \mathcal{P}_K\}$ lies in $(V_+ \otimes V_-) \oplus (V_+ \otimes \hat{V}_-) \oplus (V_- \otimes \hat{V}_+) \oplus (\hat{V}_+ \otimes \hat{V}_-)$, which has $T_K$-weight $0$, whereas $W_K(\hat{A}_6)_{\mathbb{C}} = \Lambda^6 \hat{V}_+ \oplus \Lambda^6 \hat{V}_-$ has $T_K$-weights $\pm 6 \neq 0$. $\blacksquare$

### 3.2 Unconditional Collapse of the Symmetric-Cube $C^{(3)}$ Correspondence Trap (`PROVED & VERIFIED BY SYMPY` — `NO-GO`)

**Corollary 3.2 (Symmetric-Cube $C^{(3)}$ Correspondence Trap — `PROVED & VERIFIED BY SYMPY`, `NO-GO`).**
*Let $C$ be any smooth projective curve with a morphism $\alpha: C \to A_6$ (in particular, the $G_{32}$, $r = 13$ curve $C_s / G_{25}$ of genus $487$), and let $\Sigma_3: C^{(3)} \to A_6$ be the Abel–Jacobi sum morphism. Then:*
1. *In $\mathrm{CH}^3(A_6)_{\mathbb{Q}}$, $(\Sigma_3)_*[C^{(3)}] = \frac{1}{6}\,\alpha_*[C]^{*3}$ satisfies $\mathcal{F}_{A_6}((\Sigma_3)_*[C^{(3)}]) = \frac{1}{6}(\mathcal{F}_{A_6}(\alpha_*[C]))^{\cup 3} \in \mathbb{Q}\hat{\omega}^3 \perp W_K(\hat{A}_6)$ (connecting directly to the Round 1 Product No-Go Theorem). Hence $\Gamma_3 = (\Sigma_3 \times \mathrm{id}_{\hat{A}_6})^*(\mathcal{P}^3/3!)$ has full rank $40$ on $P^3(A_6)^{\sigma=1}$, **yet** $(\mathrm{pr}_{\hat{A}_6})_*(\Gamma_3^2)|_{W_K(\hat{A}_6)} = \mathbf{0}$ identically.*
2. *More generally, for **EVERY** codimension-$3$ correspondence $\Gamma \in \mathrm{CH}^3(C^{(3)} \times \hat{A}_6)_{\mathbb{Q}}$ in the tautological subring generated by divisors on $C^3 \times \hat{A}_6$ (pullbacks of points/divisors on $C$, diagonals $\Delta_{ij} \subset C^3$, $(\alpha \times \mathrm{id})^*\mathcal{P}$, $(\alpha \times \mathrm{id})^*\mathcal{P}_K$, and $\hat{\omega}$), we have*
   $$\mathrm{cl}\big((\mathrm{pr}_{\hat{A}_6})_*(\Gamma^2)\big)\big|_{W_K(\hat{A}_6)} = \mathbf{0}.$$

*Proof.*
(1) Since $A_6$ is a generic Weil sixfold, $\mathrm{Hdg}^1(\hat{A}_6, \mathbb{Q}) = \mathbb{Q}\hat{\omega}$, so $\mathcal{F}_{A_6}(\alpha_*[C]) \in \mathbb{Q}\hat{\omega}$; because $\mathcal{F}_{A_6}$ converts Pontryagin product into cup product, $\mathcal{F}_{A_6}((\Sigma_3)_*[C^{(3)}]) \in \mathbb{Q}\hat{\omega}^3$. Equivalently, directly on $C^3 = C_1 \times C_2 \times C_3$, $\Sigma_3^*(\Omega_+) = \prod_{k=0}^5 (e_k^{(1)} + e_k^{(2)} + e_k^{(3)}) = 0$ in $H^6(C^3)$ because every degree-$(2,2,2)$ term pairs two elements of $V_+$ on each curve factor $C_r$, and $E(V_+, V_+) = 0$ in $H^2(C_r)$ (verified directly in `work/r19_level3_p3_correspondences.py`, Part 3).  
(2) Decompose $H^1(C, \mathbb{C}) = V_+ \oplus V_- \oplus H^1(B, \mathbb{C})$ and let $T_K = \mathrm{U}(1)_K$ act by $u$ on $V_+, \hat{V}_+$, by $u^{-1}$ on $V_-, \hat{V}_-$, and trivially on $H^1(B)$ and $H^2(C)$. Because $E(V_+, V_+) = E(V_-, V_-) = 0$, the cup product $H^1(C) \otimes H^1(C) \to H^2(C)$ is strictly $T_K$-invariant (weight $0$). Every generator listed in (2) has $T_K$-weight $0$, hence $\Gamma$, $\Gamma^2$, and $(\mathrm{pr}_{\hat{A}_6})_*(\Gamma^2)$ all have $T_K$-weight $0$, forcing exact zero projection onto $W_K(\hat{A}_6)$ ($T_K$-weights $\pm 6$). $\blacksquare$

---

## 4. Exact Minimal Requirements for a Non-Factoring Level-3 Host $Y$ (`PROVED` / `OPEN`)

Combining Theorems 1.1, 1.2, 2.1, 3.1, and Corollary 3.2 yields the **exact, irreducible checklist** that ANY smooth projective $3$-fold $Y$ and codimension-$3$ correspondence $\Gamma \in \mathrm{CH}^3(Y \times \hat{A}_6)_{\mathbb{Q}}$ must satisfy in order to produce a non-zero Weil class $(\mathrm{pr}_{\hat{A}_6})_*(\Gamma^2)|_{W_K(\hat{A}_6)} \neq 0$ on a **generic non-split Weil sixfold** $A_6$ (without circularly embedding a Weil class in $\Gamma_{0,6}$ or $f_*[Y]$):

| Invariant / Structural Property | Exact Necessary Condition (Generic Non-Split $A_6$) | Eliminated Families (`NO-GO`) |
| :--- | :--- | :--- |
| **Holomorphic $3$-forms $h^{3,0}(Y)$** | **$h^{3,0}(Y) \ge 2$** *(Brauer obstruction $D_{\mathrm{end}} = (-D, -\det H)_{\mathbb{Q}} \neq 0$)* | All strict CY3s ($h^{3,0} = 1$), all Fano/uniruled $3$-folds ($h^{3,0} = 0$) |
| **Third Betti & Hodge numbers** | **$b_3(Y) \ge 40$**, **$h^{2,1}(Y) \ge 18$** *(since $P^3^{\sigma=1}$ has $(2, 18, 18, 2)$)* | All small-$b_3$ $3$-folds |
| **Mumford–Tate group** | **Indecomposable $\mathrm{MT}^{\mathrm{der}}(H^3(Y)) \twoheadrightarrow \mathrm{SU}(3,3)/\mu_3$** *(kernel on $\Lambda^3\mathbb{C}^6$ is $\mu_3$)* | All independent products $S \times C$; all non-circular dependent products $S \times C$ |
| **Correspondence factorization** | **Non-factoring $\Gamma \in \mathrm{CH}^3(Y \times \hat{A}_6)_{\mathbb{Q}}$** *(not pulled back via $f: Y \to A_6$ from $\mathbb{Q}[\mathrm{NS}(A_6 \times \hat{A}_6)]_3$)* | All Abel–Jacobi $C^{(3)}$ correspondences; all divisor/diagonal correspondences on $C^3 \times \hat{A}_6$ |
| **$\mathrm{GU}(3,3)$-Symmetry Breaking** | **$\Gamma_{3,3} = \Gamma_+ + \Gamma_-$ MUST break $T_K = \mathrm{U}(1)_K$** *(so $\int_Y \Gamma_+ \cup \Gamma_+ \neq 0$ in $\Lambda^6 \hat{V}_+$)* | Every $\mathrm{GU}(3,3)$-invariant correspondence (which forces $\int_Y \Gamma_+ \cup \Gamma_+ = 0$ by $T_K$-weight!) |

*(SymPy contrast verified in Part 3 of `work/r19_level3_p3_correspondences.py`: a $\mathrm{GU}(3,3)$-breaking correspondence coupling both $V_+$ and $V_-$ to $\Lambda^3 \hat{V}_+$ via the $\mathrm{SU}(3,3)$-isomorphism $\Phi$ produces a nonzero projection onto $\hat{\Omega}_+$. Constructing such a non-factoring, $\mathrm{GU}(3,3)$-breaking algebraic correspondence $\Gamma \in \mathrm{CH}^3(Y \times \hat{A}_6)_{\mathbb{Q}}$ for a generic non-split Weil sixfold remains `OPEN` — and is now proved to be strictly equivalent in symmetry-breaking depth to constructing the Weil class itself.)*
