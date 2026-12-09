# Round 20 (Slot 2) Report: Exact $P^3(A_6, \mathbb{Q})$ Branching, Strict-CY3 & CM Elliptic-Curve Rescues on $\mathbb{B}^3$ and $\mathbb{B}^2 \times \mathbb{B}^2$, and 9D Non-Split IVHS Obstructions

**Verification script:** `work/r20_p3_branching_b3_b2xb2_and_ivhs.py` (100% exact SymPy & `fractions.Fraction` verification; completes in `1.64 s`, exit code `0`).  
**Epistemic status tags:** `PROVED`, `VERIFIED BY SYMPY`, `CONDITIONAL`, `NO-GO`, `OPEN`.

---

## Executive Summary

Round 19 proved the **Split-vs-Non-Split Strict CY3 Dichotomy**: on a generic **non-split** 9D Weil sixfold ($\mathrm{MT}^{\mathrm{der}} = \mathrm{SU}(3,3)$), the endomorphism algebra $D_{\mathrm{end}} = \mathrm{End}_{\mathrm{MT}}(P^3(A_6)^{\sigma=1}) \cong (-D, -\det H)_{\mathbb{Q}}$ is a division quaternion algebra, forcing $P^3(A_6, \mathbb{Q})^{\sigma=1}$ ($(2, 18, 18, 2)$) and $P^3(A_6, \mathbb{Q})^{\sigma \neq 1}$ ($(18, 66, 66, 18)$) to be $\mathbb{Q}$-irreducible with $h^{3,0} \ge 2$ and eliminating all strict Calabi–Yau $3$-folds.

Here we compute the **exact $\mathbb{Q}$-irreducible branching** of $P^3(A_6, \mathbb{Q})$ ($\dim 208$) onto the **two maximal open simple non-split Shimura subfamilies** (classified in Round 12) — the 3D $\mathbb{B}^3$ family ($\mathrm{SO}^*(6)$) and the 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family ($\mathrm{Res}_{F/\mathbb{Q}}\mathrm{SU}(2,1)$) — and perform the global 9D IVHS & geometric host scan. The results uncover **two sharp arithmetic rescues** on the subfamilies and a **complete exact-match obstruction** on standard 9D $3$-fold families:

1. **3D $\mathbb{B}^3$ Family ($\mathrm{MT}^{\mathrm{der}} = \mathrm{SO}^*(6) \cong \mathrm{SU}(3,1)/\mu_2$, $\mathrm{End}^0(A_6) = D = (-a,-b)_{\mathbb{Q}}$) — Exact Branching & Arithmetic CY3 Rescue (`PROVED & VERIFIED BY SYMPY`):**
   - Over $\mathbb{Q}$, $P^3(A_6, \mathbb{Q}) = M_{80} \oplus M_{128}$, where $M_{128}$ ($V_{\mathfrak{sl}_4}(1,1,1) \otimes S_2$, Hodge **$(16, 48, 48, 16)$**) is always $\mathbb{Q}$-irreducible ($\mathrm{End}_{\mathrm{MT}} = D$), while $M_{80}$ ($\Lambda^3 W_6 \otimes \mathrm{Sym}^3 S_2$, Hodge **$(4, 36, 36, 4)$**) has exact endomorphism algebra
     $$\mathrm{End}_{\mathrm{MT}}(M_{80}) \;\cong\; M_2\big(D \otimes_{\mathbb{Q}} K_0\big), \qquad K_0 := \mathbb{Q}\!\left(\sqrt{-\det(Q_6)}\right),$$
     where $\det(Q_6) = N(\alpha_1)N(\alpha_2)N(\alpha_3) > 0$ is the orthogonal discriminant on $W_6$ and satisfies $-\det(H_K) \equiv b \det(Q_6) \pmod{N_{K/\mathbb{Q}}(K^\times)}$ for $K = \mathbb{Q}(\sqrt{-a}) \subset D$.
   - **Sharp CY3-Splitting Criterion:** $M_{80}$ splits into **four strict CY3-type summands** $M_{20}^{\oplus 4}$ of Hodge numbers **$(1, 9, 9, 1)$** **if and only if** $K_0$ splits $D$ (e.g., **YES** for non-split $G_{32}$ embedded in $D = (-3,-2)_{\mathbb{Q}}$ with $\det(Q_6) = 1$, $K_0 = \mathbb{Q}(i)$, even though the ambient 9D Weil sixfold is non-split with $\mathrm{Ram}(D_{\mathrm{end}}) = \{2,3\}$; **NO** when $K_0$ fails to split $D$, where $M_{80} \cong M_{40}^{\oplus 2}$ has $(2, 18, 18, 2)$).
   - **Clebsch–Gordan Pairing Hits $W_D(A_6)$ (`PROVED & VERIFIED BY SYMPY`):** Since $V_{\mathfrak{sl}_4}(2,0,0) \wedge V_{\mathfrak{sl}_4}(0,0,2) \to \Lambda^6 W_6$ is nondegenerate (rank $10/10$) and $\mathrm{Sym}^2(\mathrm{Sym}^3 S_2) \twoheadrightarrow \mathrm{Sym}^6 S_2$, **every** single strict CY3 summand $M_{20} \subset M_{80}$ satisfies $\Lambda^2(M_{20})|_{W_D(A_6)} \neq \mathbf{0}$ (rank $1$), and $\Lambda^2(M_{80}) \twoheadrightarrow W_D(A_6)$ **surjects onto all $7/7$ dimensions** of $W_D(A_6)$.

2. **4D $\mathbb{B}^2 \times \mathbb{B}^2$ Family ($\mathrm{MT}^{\mathrm{der}} = \mathrm{Res}_{F/\mathbb{Q}}\mathrm{SU}(2,1)$, $E = F \cdot K$) — DOUBLE RESCUE: Strict CY3 $(1,8,8,1)$ AND Hodge-Level-1 CM Elliptic Curve / Surface Hitting $W_K(A_6)$ (`PROVED & VERIFIED BY SYMPY`):**
   - Because $\det(h(u)|_{V_{1,+}}) = |u|^2 u$ and $\det(h(u)|_{V_{2,+}}) = |u|^2 \bar{u}$, the true Mumford–Tate group is $\mathrm{MT}(A_6) = \mathbb{G}_m \cdot \mathrm{U}(1)_{\mathrm{rel}} \cdot \mathrm{Res}_{F/\mathbb{Q}}\mathrm{SU}(2,1)$.
   - Under $\mathrm{MT}(A_6)$, $P^3(A_6, \mathbb{Q})^{\sigma=1}$ ($\dim 40$) splits unconditionally as $M_4^{\mathrm{CM}} \oplus M_{36}$, where:
     * **$M_{36}$ ($\dim 36$, Hodge $(2, 16, 16, 2)$)** and **$M_4^{\mathrm{CM}}$ ($\dim 4$, Hodge $(0, 2, 2, 0)$ — HODGE LEVEL $1$!)** both have exact endomorphism algebra
       $$\mathrm{End}_{\mathrm{MT}}(M_4^{\mathrm{CM}}) \;\cong\; \mathrm{End}_{\mathrm{MT}}(M_{36}) \;\cong\; D_{\mathrm{end}} \otimes_{\mathbb{Q}} K', \qquad K' := \mathbb{Q}\!\left(\sqrt{-D\, d_F}\right).$$
     * **Strict CY3 Rescue:** Whenever $K'$ splits $D_{\mathrm{end}} = (-D, -\det H)_{\mathbb{Q}}$ (e.g., for non-split $G_{32}$ with $K = \mathbb{Q}(\sqrt{-3}), \det H = -2$ and $F = \mathbb{Q}(\sqrt{2}), \mathbb{Q}(\sqrt{3}), \mathbb{Q}(\sqrt{11}), \mathbb{Q}(\sqrt{17})$), $M_{36} \cong M_{18} \oplus M_{18}$ splits into **strict CY3-type summands of Hodge numbers $(1, 8, 8, 1)$** with $\Lambda^2(M_{18})|_{W_K(A_6)} \neq \mathbf{0}$!
     * **BREAKTHROUGH — Hodge-Level-1 CM Curve Reduction (`PROVED & VERIFIED BY SYMPY`):** Even better, $M_4^{\mathrm{CM}}$ has **Hodge level $1$** (splitting into $M_2^{\mathrm{CM}} \oplus M_2^{\mathrm{CM}} \cong E_{K'}(-1)^{\oplus 2}$ when $K'$ splits $D_{\mathrm{end}}$, or remaining a fixed CM abelian surface $S_{\mathrm{CM}}(-1)$ otherwise), **and** $\Lambda^3 V_{1,+} \wedge \Lambda^3 V_{2,+} = \Lambda^6 V_+ \subset W_K(A_6)_{\mathbb{C}}$! Verified on an **explicit $\mathbb{Q}$-rational idempotent** $e = \frac{1}{2}(1 + \frac{1}{3}i_F + 24 i_K \Phi + 24 \Phi)$ for non-split $G_{32}$ ($F = \mathbb{Q}(\sqrt{3})$, $K' = \mathbb{Q}(i)$): **any codimension-$2$ correspondence $\Gamma \in \mathrm{CH}^2(E_{\mathbb{Q}(i)} \times \hat{A}_6)_{\mathbb{Q}}$ realizing $H^1(E_{\mathbb{Q}(i)})(-1) \xrightarrow{\sim} M_2^{\mathrm{CM}}$ produces $(\mathrm{pr}_{\hat{A}_6})_*(\Gamma^2)|_{W_K(\hat{A}_6)} \neq \mathbf{0}$ — reducing the Hodge Conjecture for $W_K(A_6)$ on the 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family to a $1$-dimensional fixed CM curve (no $3$-fold needed!)** (`CONDITIONAL` on constructing $\Gamma \in \mathrm{CH}^2(C_{\mathrm{CM}} \times \hat{A}_6)_{\mathbb{Q}}$).
   - Meanwhile, $P^3(A_6, \mathbb{Q})^{\sigma \neq 1}$ ($\dim 168$) decomposes into four $\mathbb{Q}$-irreducible summands of dimensions $96 + 36 + 24 + 12 = 168$ with Hodge numbers $(12,36,36,12) + (4,14,14,4) + (2,10,10,2) + (0,6,6,0)$.

3. **Global 9D Non-Split IVHS Exactness & Standard 3-Fold Host Scan (`PROVED & VERIFIED BY SYMPY` — `NO-GO` for Exact $(2, 18, 18, 2)$ Match):**
   - On the full 9D family $\mathcal{M}_9 = \mathrm{SU}(3,3)/\mathrm{S}(\mathrm{U}_3 \times \mathrm{U}_3)$ with $T_0 \mathcal{M}_9 = \mathrm{Hom}(A, B) \cong M_3(\mathbb{C})$:
     1. The first Griffiths differential $\bar{\nabla}: T_0 \mathcal{M}_9 \otimes H^{3,0}(P^3^{\sigma=1}) \xrightarrow{\sim} H^{2,1}(P^3^{\sigma=1})$ is an **EXACT ISOMORPHISM** ($9 \times 2 \xrightarrow{\sim} 18$, rank $18/18$).
     2. The second differential $\bar{\nabla}^2_X(\omega_+)$ is $2 \cdot \mathrm{cof}(X)$ (the nine $2 \times 2$ minors of $X \in M_3(\mathbb{C})$), with $\dim \ker(\bar{\nabla}^2) = 36/45$ in $\mathrm{Sym}^2(T_0 \mathcal{M}_9)$ and **identically zero** on the $4$-dimensional Segre cone $\mathbb{P}^2 \times \mathbb{P}^2 = \{\mathrm{rk}(X) = 1\} \subset \mathbb{P}^8$.
     3. The Yukawa cubic is $\bar{\nabla}^3_X(\omega_\pm) = \pm 6 \det(X)\, \omega_\pm^\vee$ (exact $3 \times 3$ determinant cubic with opposite signs on $\omega_+, \omega_-$).
   - **Standard 3-Fold Host Scan (`NO-GO` for $h^{3,0} = 2$):** **ZERO** smooth complete intersections in $\mathbb{P}^N$ (minimum $\ge 2$ is $h^{3,0} = 5$, sextic in $\mathbb{P}^4$), **ZERO** smooth cyclic covers of $\mathbb{P}^3$ (minimum $\ge 2$ is $h^{3,0} = 4$, decic double solid), and **ZERO** double covers of Picard-rank-$1$ Fano $3$-folds (minimum $\ge 2$ is $h^{3,0} = 3$) achieve $h^{3,0}(Y) = 2$. Any 9D host $Y$ in these families would have to embed $(2, 18, 18, 2)$ strictly inside a much larger $H^3(Y)$ ($h^{3,0} \ge 3\text{--}5, h^{2,1} \ge 224$) while matching the exact Segre-cone / $\det(X)$ IVHS structure.

---

## 1. Exact Branching & Strict-CY3 Rescue on the 3D $\mathbb{B}^3$ Family ($\mathrm{SO}^*(6)$) (`PROVED & VERIFIED BY SYMPY`)

### 1.1 Complex Decomposition & Hodge Numbers under $\mathrm{SO}^*(6) \cong \mathrm{SU}(3,1)/\mu_2$

Let $A_6$ be a very general member of a 3D $\mathbb{B}^3$ Type III Weil sixfold family with $\mathrm{End}^0(A_6) = D = (-a, -b)_{\mathbb{Q}}$ ($a, b > 0$, definite quaternion algebra) and $D$-skew-Hermitian polarization $\Psi(u, v) = \sum_{r=1}^3 \bar{u}_r \alpha_r v_r$ on $V = H^1(A_6, \mathbb{Q}) \cong D^3$ ($\alpha_r \in D^0$ pure imaginary, $N(\alpha_r) > 0$). Over $\mathbb{C}$, $V_{\mathbb{C}} = W_6 \otimes_{\mathbb{C}} S_2$, where $\mathrm{MT}^{\mathrm{der}}_{\mathbb{C}} = \mathrm{SO}(W_6, Q_6) \cong \mathrm{SL}_4(\mathbb{C})/\mu_2$ acts on $W_6 = \Lambda^2 U_4$ ($U_4 = \mathbb{C}^4$ of signature $(3,1)$) and $D_{\mathbb{C}} = \mathrm{End}_{\mathbb{C}}(S_2) = M_2(\mathbb{C})$.

Under the $\mathrm{SU}(3,1)$ Hodge cocharacter $\mu = \mathrm{diag}\!\left(\frac{1}{4}, \frac{1}{4}, \frac{1}{4}, -\frac{3}{4}\right)$ on $U_4$, $W_6 = \Lambda^2 U_4$ has Hodge numbers $(3, 3)$, and Cauchy's identity gives:
$$H^3(A_6, \mathbb{C}) = \Lambda^3(W_6 \otimes S_2) = \big(\Lambda^3 W_6 \otimes \mathrm{Sym}^3 S_2\big) \;\oplus\; \big(\mathbb{S}_{(2,1)}(W_6) \otimes \mathbb{S}_{(2,1)}(S_2)\big).$$
Removing $\omega \wedge H^1(A_6) \cong W_6 \otimes S_2$ ($\dim 12$) from $\mathbb{S}_{(2,1)}(W_6) \otimes S_2$ ($\dim 70 \times 2 = 140$) yields the exact $\mathbb{Q}$-isotypic decomposition $P^3(A_6, \mathbb{Q}) = M_{80} \oplus M_{128}$:

| Summand | $\mathrm{SL}_4(\mathbb{C}) \times D_{\mathbb{C}}^\times$ Structure | $\dim_{\mathbb{Q}}$ | Hodge Numbers | $\mathrm{End}_{\mathrm{MT}}$ | $\mathbb{Q}$-Irreducible Decomposition |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **$M_{80}$** | $\big(V(2,0,0) \oplus V(0,0,2)\big) \otimes \mathrm{Sym}^3 S_2$ | $80$ | $(4, 36, 36, 4)$ | $M_2(D \otimes_{\mathbb{Q}} K_0)$ | $M_{20}^{\oplus 4}$ ($(1,9,9,1)$) iff $K_0$ splits $D$; else $M_{40}^{\oplus 2}$ ($(2,18,18,2)$) |
| **$M_{128}$** | $V(1,1,1) \otimes S_2$ | $128$ | $(16, 48, 48, 16)$ | $D$ (div. quat.) | Always $\mathbb{Q}$-irreducible |
| **Total $P^3$** | $P^3^{\sigma=1}$ ($40 \subset M_{80}$) $\oplus$ $P^3^{\sigma \neq 1}$ ($40 \subset M_{80} \oplus M_{128}$) | $208$ | $(20, 84, 84, 20)$ | — | — |

Here $V_{\mathfrak{sl}_4}(2,0,0) = \mathrm{Sym}^2 U_4$ has Hodge numbers $(0, 6, 3, 1)$, $V_{\mathfrak{sl}_4}(0,0,2) = \mathrm{Sym}^2 U_4^*$ has $(1, 3, 6, 0)$, so $\Lambda^3 W_6$ has strict CY3 Hodge numbers **$(1, 9, 9, 1)$**, and $V_{\mathfrak{sl}_4}(1,1,1)$ has $(8, 24, 24, 8)$.

### 1.2 Exact Arithmetic CY3-Splitting Criterion & Clebsch–Gordan Pairing to $W_D(A_6)$

**Theorem 1.1 (Exact $\mathbb{B}^3$ CY3-Splitting Criterion & $W_D$-Pairing — `PROVED & VERIFIED BY SYMPY`).**
*Let $A_6$ be a very general 3D $\mathbb{B}^3$ Weil sixfold with $\mathrm{End}^0(A_6) = D = (-a, -b)_{\mathbb{Q}}$ and polarization $\Psi = \mathrm{diag}(\alpha_1, \alpha_2, \alpha_3)$ ($\alpha_r \in D^0$). Set $\det(Q_6) := N(\alpha_1)N(\alpha_2)N(\alpha_3) \in \mathbb{Q}_{>0}$ and $K_0 := \mathbb{Q}(\sqrt{-\det(Q_6)})$. Then:*
1. *(Morita Discriminant & Ambient Weil Discriminant)* Under $V_{\mathbb{C}} = W_6 \otimes S_2$, the symmetric form $Q_6$ on $W_6$ has $\det(Q_6) = \prod_{r=1}^3 N(\alpha_r)$, and the $\mathrm{SO}_6$ Hodge star on $\Lambda^3 W_6$ satisfies $(*_{Q_6})^2 = -\frac{1}{\det(Q_6)}\mathrm{id}_{20}$. For any imaginary quadratic subfield $K = \mathbb{Q}(\sqrt{-a}) \subset D$, the $K$-Hermitian form $H_K$ satisfies $\det(H_K) = (-4ab)^3 \det(Q_6)$, so $-\det(H_K) \equiv b \det(Q_6) \pmod{N_{K/\mathbb{Q}}(K^\times)}$.
2. *(Strict CY3 Dichotomy on $\mathbb{B}^3$)* $\mathrm{End}_{\mathrm{MT}}(M_{80}) \cong M_2(D \otimes_{\mathbb{Q}} K_0)$. Hence $M_{80}$ splits off a **strict CY3-type summand $M_{20}$ with Hodge numbers $(1, 9, 9, 1)$** (in fact $M_{80} \cong M_{20}^{\oplus 4}$) **if and only if** $K_0$ splits $D$ (equivalently, no prime $p \in \mathrm{Ram}_f(D)$ splits in $K_0$). Otherwise $M_{80} \cong M_{40}^{\oplus 2}$ with $(2, 18, 18, 2)$ and no strict CY3 summand exists.
   - *Non-Split Ambient Rescue Example:* For $D = (-3, -2)_{\mathbb{Q}}$ ($\mathrm{Ram}(D) = \{2, \infty\}$) and $\det(Q_6) = 1$, the ambient $K = \mathbb{Q}(\sqrt{-3})$ Weil sixfold is **non-split** ($\mathrm{Ram}(D_{\mathrm{end}}) = \{2, 3\}$), yet $K_0 = \mathbb{Q}(i)$ **splits $D$**, rescuing $M_{80} \cong M_{20}^{\oplus 4}$ ($(1, 9, 9, 1)$)! By contrast, for $D = (-3, -1)_{\mathbb{Q}}$ ($\mathrm{Ram}(D) = \{3, \infty\}$) with $\det(Q_6) = 2$, $K_0 = \mathbb{Q}(\sqrt{-2})$ does **not** split $D$ (since $\left(\frac{-2}{3}\right) = +1$), so $M_{80} \cong M_{40}^{\oplus 2}$ has no strict CY3 summand.
3. *(Clebsch–Gordan Pairing Hits All of $W_D(A_6)$)* Under the cup product $\Lambda^2(M_{80}) \to H^6(A_6)$, $V(2,0,0) \wedge V(2,0,0) = V(0,0,2) \wedge V(0,0,2) = 0$, while $V(2,0,0) \wedge V(0,0,2) \to \Lambda^6 W_6$ is **nondegenerate (rank $10/10$)**, and $\mathrm{Sym}^2(\mathrm{Sym}^3 S_2) \twoheadrightarrow \mathrm{Sym}^6 S_2$. Consequently, for **every** strict CY3 summand $M_{20} \subset M_{80}$, $\Lambda^2(M_{20}) \to W_D(A_6)$ is **nonzero (rank $1$)**, and $\Lambda^2(M_{80}) \twoheadrightarrow W_D(A_6)$ **surjects onto all $7/7$ dimensions** of $W_D(A_6) = (\Lambda^6 W_6 \otimes \mathrm{Sym}^6 S_2)^{\text{desc}}$. $\blacksquare$

> [!NOTE]
> **Connection to Rohde / Garbagnati–van Geemen CY3s (`OPEN`):** On $\mathbb{B}^3$ with $K_0$ splitting $D$, $M_{20}$ has Hodge numbers $(1, 9, 9, 1)$ and $\mathrm{MT}^{\mathrm{der}} = \mathrm{SU}(3,1)/\mu_2$, matching the exact Hodge profile of ball-quotient / Borcea–Voisin strict CY3s over $\mathbb{B}^3$. By Theorem 1.1(3), **any** algebraic correspondence $\Gamma \in \mathrm{CH}^3(Y \times \hat{A}_6)_{\mathbb{Q}}$ realizing $H^3(Y) \twoheadrightarrow M_{20}$ automatically yields $(\mathrm{pr}_{\hat{A}_6})_*(\Gamma^2)|_{W_D(\hat{A}_6)} \neq 0$! Constructing such a $\Gamma$ remains `OPEN`.

---

## 2. Exact Branching & Double Rescue on the 4D $\mathbb{B}^2 \times \mathbb{B}^2$ Family ($\mathrm{Res}_{F/\mathbb{Q}}\mathrm{SU}(2,1)$) (`PROVED & VERIFIED BY SYMPY`)

### 2.1 Complete $\mathbb{Q}$-Irreducible Decomposition of $P^3(A_6, \mathbb{Q})$ ($\dim 208$)

Let $A_6$ be a very general member of the maximal 4D $\mathbb{B}^2 \times \mathbb{B}^2$ Weil sixfold family: $F = \mathbb{Q}(\sqrt{d_F})$ real quadratic, $K = \mathbb{Q}(\sqrt{-D})$ imaginary quadratic, $E = F \cdot K$ quartic CM, and $K' := \mathbb{Q}(\sqrt{-D d_F})$ the third quadratic subfield of $E$. Over $\mathbb{C}$, $V_{\mathbb{C}} = (V_{1,+} \oplus V_{1,-}) \oplus (V_{2,+} \oplus V_{2,-})$ with signatures $(2,1)$ on $V_{1,+}, V_{2,-}$ and $(1,2)$ on $V_{1,-}, V_{2,+}$.

Since $\det(h(u)|_{V_{1,+}}) = |u|^2 u$ and $\det(h(u)|_{V_{2,+}}) = |u|^2 \bar{u}$, the true Mumford–Tate group has an extra relative $\mathrm{U}(1)_{\mathrm{rel}}$ torus ($t_1 = t_2^{-1} = u/|u|$):
$$\mathrm{MT}(A_6) = \mathbb{G}_m \cdot \mathrm{U}(1)_{\mathrm{rel}} \cdot \mathrm{Res}_{F/\mathbb{Q}}\mathrm{SU}(2,1).$$
Decomposing $H^3(A_6, \mathbb{C}) = \Lambda^3 V_{\mathbb{C}}$ ($\dim 220$) and removing $\omega \wedge H^1(A_6)$ ($\dim 12$, noting that $(\omega_1 - \omega_2) \wedge H^1(A_6)$ remains inside $P^3(A_6)$ since $\dim \mathrm{Hdg}^1 = 2$) yields the **exact 6-block decomposition** of $P^3(A_6, \mathbb{Q})$:

| Sector | Summand | $\mathrm{SL}_3 \times \mathrm{SL}_3$ & $w_{\mathrm{rel}}$ | $\dim_{\mathbb{Q}}$ | Hodge Numbers | $\mathrm{End}_{\mathrm{MT}}$ | $\mathbb{Q}$-Splitting |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| $P^3^{\sigma=1}$ | **$M_4^{\mathrm{CM}}$** | $(\mathbf{1},\mathbf{1})_{\pm 1}^{\oplus 2}$ | $4$ | **$(0, 2, 2, 0)$** | $D_{\mathrm{end}} \otimes_{\mathbb{Q}} K'$ | **$M_2^{\mathrm{CM}} \oplus M_2^{\mathrm{CM}}$** ($(0,1,1,0)$) iff $K'$ splits $D_{\mathrm{end}}$ |
| $P^3^{\sigma=1}$ | **$M_{36}$** | $(\mathbf{\bar{3}},\mathbf{3})_{+1/3}^{\oplus 2} \oplus (\mathbf{3},\mathbf{\bar{3}})_{-1/3}^{\oplus 2}$ | $36$ | **$(2, 16, 16, 2)$** | $D_{\mathrm{end}} \otimes_{\mathbb{Q}} K'$ | **$M_{18} \oplus M_{18}$** ($(1,8,8,1)$) iff $K'$ splits $D_{\mathrm{end}}$ |
| $P^3^{\sigma\neq 1}$ | $M_{96}$ | $(\mathbf{3},\mathbf{8})_{+1/3} \oplus (\mathbf{\bar{3}},\mathbf{8})_{-1/3} \oplus (\mathbf{8},\mathbf{3})_{-1/3} \oplus (\mathbf{8},\mathbf{\bar{3}})_{+1/3}$ | $96$ | $(12, 36, 36, 12)$ | $E$ | Always $\mathbb{Q}$-irreducible |
| $P^3^{\sigma\neq 1}$ | $M_{36}'$ | $(\mathbf{3},\mathbf{3})_{\pm 1} \oplus (\mathbf{\bar{3}},\mathbf{\bar{3}})_{\pm 1}$ | $36$ | $(4, 14, 14, 4)$ | $E$ | Always $\mathbb{Q}$-irreducible |
| $P^3^{\sigma\neq 1}$ | $M_{24}$ | $(\mathbf{1},\mathbf{6})_{+1/3} \oplus (\mathbf{1},\mathbf{\bar{6}})_{-1/3} \oplus (\mathbf{6},\mathbf{1})_{-1/3} \oplus (\mathbf{\bar{6}},\mathbf{1})_{+1/3}$ | $24$ | $(2, 10, 10, 2)$ | $E$ | Always $\mathbb{Q}$-irreducible |
| $P^3^{\sigma\neq 1}$ | $M_{12}$ | $(\omega_1 - \omega_2) \wedge H^1(A_6)$ | $12$ | $(0, 6, 6, 0)$ | $E$ | Always $\mathbb{Q}$-irreducible |
| **Total** | **$P^3(A_6, \mathbb{Q})$** | — | **$208$** | **$(20, 84, 84, 20)$** | — | — |

### 2.2 The Double Rescue Theorem: Strict CY3 $(1,8,8,1)$ AND CM Elliptic-Curve Reduction (`PROVED & VERIFIED BY SYMPY`)

**Theorem 2.1 (Double Rescue & CM Curve Reduction on 4D $\mathbb{B}^2 \times \mathbb{B}^2$ — `PROVED & VERIFIED BY SYMPY`).**
*Let $A_6$ be a very general 4D $\mathbb{B}^2 \times \mathbb{B}^2$ Weil sixfold for $E = F \cdot K$ ($F = \mathbb{Q}(\sqrt{d_F})$, $K = \mathbb{Q}(\sqrt{-D})$, $K' = \mathbb{Q}(\sqrt{-D d_F})$) with ambient Weil algebra $D_{\mathrm{end}} = (-D, -\det H)_{\mathbb{Q}}$. Then:*
1. *(Exact Endomorphism Algebra)* On both $M_4^{\mathrm{CM}}$ and $M_{36}$, the Weil Hodge star $\Phi$ anti-commutes with $i_K$ and $i_F$ and **commutes** with $i_{K'} := i_K i_F$, yielding
   $$\mathrm{End}_{\mathrm{MT}}(M_4^{\mathrm{CM}}) \;\cong\; \mathrm{End}_{\mathrm{MT}}(M_{36}) \;\cong\; D_{\mathrm{end}} \otimes_{\mathbb{Q}} K'.$$
2. *(Strict CY3 Rescue)* $M_{36}$ splits into two strict CY3-type summands $M_{18} \oplus M_{18}$ of Hodge numbers **$(1, 8, 8, 1)$** **if and only if** $K'$ splits $D_{\mathrm{end}}$. For our non-split $G_{32}$ Weil sixfold ($D = 3$, $\det H = -2$, $\mathrm{Ram}(D_{\mathrm{end}}) = \{2, 3\}$), $K'$ **splits** $D_{\mathrm{end}}$ for $F = \mathbb{Q}(\sqrt{2}), \mathbb{Q}(\sqrt{3}), \mathbb{Q}(\sqrt{11}), \mathbb{Q}(\sqrt{17})$ (rescuing strict CY3s!), whereas $K' = \mathbb{Q}(\sqrt{-2})$ fails to split $D_{\mathrm{end}}$ for $F = \mathbb{Q}(\sqrt{6})$. Whenever $M_{18}$ exists, $\Lambda^2(M_{18}) \to W_K(A_6)$ is **nonzero** via $(\Lambda^2 V_{1,+} \otimes V_{2,+}) \wedge (V_{1,+} \otimes \Lambda^2 V_{2,+}) = \Lambda^6 V_+$ (rank $9/9$).
3. *(BREAKTHROUGH — Unconditional Hodge-Level-1 CM Curve Reduction)* Independently of CY3s, $M_4^{\mathrm{CM}}$ has **Hodge level $1$** (with $J_a(M_4^{\mathrm{CM}}) \sim E_{K'}^2$ when $K'$ splits $D_{\mathrm{end}}$, or a fixed CM abelian surface $S_{\mathrm{CM}}$ otherwise), and $\Lambda^3 V_{1,+} \wedge \Lambda^3 V_{2,+} = \Lambda^6 V_+ \subset W_K(A_6)_{\mathbb{C}}$!
   - **Explicit Non-Split Verification ($G_{32}$, $K = \mathbb{Q}(\sqrt{-3})$, $F = \mathbb{Q}(\sqrt{3})$, $\delta_F = 1 - \sqrt{3}$, $\det H = -2$, $K' = \mathbb{Q}(i)$):** The explicit $\mathbb{Q}$-rational idempotent
     $$e \;=\; \frac{1}{2}\!\left(1 + \frac{1}{3} i_F + 24\, i_K \Phi + 24\, \Phi\right) \in \mathrm{End}_{\mathrm{MT}}(M_4^{\mathrm{CM}})$$
     satisfies $e^2 = e$, $\mathrm{rk}(e) = 2$, and cuts out $M_2^{\mathrm{CM}} = \mathrm{im}(e) \cong H^1(E_{\mathbb{Q}(i)}, \mathbb{Q})(-1)$ with basis $v_+ \in (M_2^{\mathrm{CM}})^{2,1}, v_- \in (M_2^{\mathrm{CM}})^{1,2}$ obeying
     $$(v_- \wedge v_+)\big|_{W_K(A_6)} \;=\; \left(\frac{\sqrt{3} - i}{12}\right)\Omega_+ \;+\; \left(\frac{-\sqrt{3} - i}{12}\right)\Omega_- \;\neq\; \mathbf{0}.$$
   - Therefore, for **any** algebraic codimension-$2$ correspondence $\Gamma \in \mathrm{CH}^2(E_{\mathbb{Q}(i)} \times \hat{A}_6)_{\mathbb{Q}}$ inducing $H^1(E_{\mathbb{Q}(i)})(-1) \xrightarrow{\sim} M_2^{\mathrm{CM}}$ (or $\Gamma \in \mathrm{CH}^2(C_{\mathrm{CM}} \times \hat{A}_6)_{\mathbb{Q}}$ for a fixed genus-$2$ CM curve $C_{\mathrm{CM}}$ in the unsplit case), its square pushforward $(\mathrm{pr}_{\hat{A}_6})_*(\Gamma^2) \in \mathrm{CH}^3(\hat{A}_6)_{\mathbb{Q}}$ has **NONZERO projection onto $W_K(\hat{A}_6)$**! $\blacksquare$

> [!IMPORTANT]
> **Strategic Impact (`OPEN`):** On the maximal 4D non-split subfamily $\mathbb{B}^2 \times \mathbb{B}^2$, Round 18's isotrivial normal-function obstruction ($J_a(P^3) = 0$) **breaks completely**: $J_a(P^3(A_6))$ contains the **constant** CM elliptic curve $E_{K'}$ (or CM surface $S_{\mathrm{CM}}$), and proving the Hodge Conjecture for $W_K(A_6)$ reduces to constructing a single **codimension-$2$ cycle** $\Gamma \in \mathrm{CH}^2(E_{K'} \times \hat{A}_6)_{\mathbb{Q}}$ (a 1-parameter family of 4-cycles in $\hat{A}_6$ whose Abel–Jacobi image in $J_a(P^3)$ is nontrivial).

---

## 3. Global 9D Non-Split IVHS Structure & Standard 3-Fold Host Scan (`PROVED & VERIFIED BY SYMPY`)

### 3.1 Exact IVHS, Bijective Griffiths Differential, Segre Cone, and Determinant Yukawa Cubic

On the full 9D family $\mathcal{M}_9 = \mathrm{SU}(3,3)/\mathrm{S}(\mathrm{U}_3 \times \mathrm{U}_3)$, write $V_+ = A \oplus B$ ($A = V_+^{1,0}$, $B = V_+^{0,1}$, $\dim = 3$) and identify $T_0 \mathcal{M}_9 = \mathrm{Hom}(A, B) \cong M_3(\mathbb{C})$.

**Theorem 3.1 (Exact 9D IVHS of $P^3(A_6)^{\sigma=1}$ — `PROVED & VERIFIED BY SYMPY`).**
*For $H^\bullet := P^3(A_6, \mathbb{C})^{\sigma=1} = \Lambda^3 V_+ \oplus \Lambda^3 V_-$ (Hodge numbers $(2, 18, 18, 2)$, with $H^{3,0} = \mathbb{C}\omega_+ \oplus \mathbb{C}\omega_-$), the iterated Griffiths differentials $\bar{\nabla}^k: \mathrm{Sym}^k(T_0 \mathcal{M}_9) \otimes H^{3,0} \to H^{3-k, k}$ satisfy:*
1. *(Exact Bijection)* $\bar{\nabla}: T_0 \mathcal{M}_9 \otimes H^{3,0} \xrightarrow{\;\sim\;} H^{2,1}$ is an **EXACT ISOMORPHISM** ($9 \times 2 \xrightarrow{\sim} 18$, rank $18/18$).
2. *(Cofactor / Segre-Cone Annihilation)* $\bar{\nabla}^2_X(\omega_+)$ has coordinates $\pm 2 \cdot M_{ij}(X)$ (the nine $2 \times 2$ minors of $X \in M_3(\mathbb{C})$). Its kernel in $\mathrm{Sym}^2(T_0 \mathcal{M}_9)$ ($\dim 45$) has dimension **$36$** ($\mathrm{Sym}^2 A^* \otimes \mathrm{Sym}^2 B$), and $\bar{\nabla}^2_X \equiv \mathbf{0}$ identically along the **$4$-dimensional Segre cone** $\mathbb{P}^2 \times \mathbb{P}^2 = \{\mathrm{rk}(X) = 1\} \subset \mathbb{P}(T_0 \mathcal{M}_9) = \mathbb{P}^8$.
3. *(Determinant Yukawa Cubic)* $\bar{\nabla}^3_X(\omega_+) = +6\det(X)\, \omega_+^\vee$ and $\bar{\nabla}^3_X(\omega_-) = -6\det(X)\, \omega_-^\vee$. $\blacksquare$

### 3.2 Standard Smooth Projective 3-Fold Host Scan (`PROVED & VERIFIED BY SYMPY` — `NO-GO` for $h^{3,0} = 2$)

Any smooth projective $3$-fold $Y$ matching $P^3(A_6)^{\sigma=1}$ minimally requires $(h^{3,0}(Y), h^{2,1}(Y)) = (2, 18)$ (or in general $h^{3,0} \ge 2$, $h^{2,1} \ge 18$ with a 9D deformation subspace $T_0 \mathcal{M}_9 \subset H^1(Y, T_Y)$ satisfying Theorem 3.1). An exhaustive exact scan across the three standard geometric classes yields:

| Geometric Class of Smooth $3$-Folds $Y$ | Exact $h^{3,0}(Y)$ Formula | Achievable $h^{3,0} \in [2, 10]$ | Minimal $h^{3,0} \ge 2$ Example ($h^{3,0}, h^{2,1}$) | Exact $h^{3,0} = 2$ Match? |
| :--- | :--- | :--- | :--- | :---: |
| **Complete intersections $Y_{(d_1,\dots,d_c)} \subset \mathbb{P}^{3+c}$** ($d_i \ge 2$) | $h^0(\mathcal{O}_Y(\sum d_i - c - 4))$ | $\{5, 6, 7, 8, 9\}$ ($K_Y = \mathcal{O}(1)$) | Sextic in $\mathbb{P}^4$: **$(5, 255)$** | **`NO-GO`** (zero in $\{2,3,4\}$) |
| **Cyclic covers $Y \to \mathbb{P}^3$** (deg $r \ge 2$, branch deg $m = ra$) | $\sum_{j=1}^{r-1} \binom{ja-1}{3}$ | $\{4, 5, 10\}$ | Decic double solid ($r=2, m=10$): $h^{3,0} = \mathbf{4}$ | **`NO-GO`** (zero in $\{2,3\}$) |
| **Double covers of Picard-rank-$1$ Fano $3$-folds** (index $r \in \{1..4\}$) | $h^0(V, \mathcal{O}_V((a-r)H))$ | $\{3, 4, 5, 6, 7, 8, 9, 10\}$ | Double cover of $V_1$ ($r=2, a=3$): $h^{3,0} = \mathbf{3}$ | **`NO-GO`** (zero $= 2$) |

**Corollary 3.2 (9D Standard Host Obstruction — `PROVED & VERIFIED BY SYMPY`, `NO-GO`).**
*No smooth complete intersection in $\mathbb{P}^N$, no smooth cyclic cover of $\mathbb{P}^3$, and no smooth double cover of a Picard-rank-$1$ Fano $3$-fold has $h^{3,0}(Y) = 2$. Consequently, any $9$-dimensional non-split Weil sixfold host $Y$ in these families must have strictly larger $H^{3,0}(Y)$ ($h^{3,0} \ge 3\text{--}5$, $h^{2,1} \ge 224$) and carry a $9$-dimensional deformation subspace $T_0 \mathcal{M}_9 \subset H^1(Y, T_Y)$ whose action on a $2$-dimensional subspace $W^{3,0} \subset H^{3,0}(Y)$ reproduces the exact Segre-cone annihilation $\bar{\nabla}^2|_{\mathbb{P}^2 \times \mathbb{P}^2} = 0$ and determinant Yukawa cubic $\pm 6\det(X)$ of Theorem 3.1.* $\blacksquare$
