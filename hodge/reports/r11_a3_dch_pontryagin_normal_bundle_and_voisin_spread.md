# Round 11 Slot 3 Report: Exact $\mathrm{DCH}^*(A_6)$ Pontryagin–Intersection Algebra, Smooth 3-Fold Normal-Bundle Obstructions, and Voisin Spread / Diagonal–Cobordism Reductions

**Epistemic Tags:** `PROVED` / `VERIFIED BY SYMPY` / `NO-GO` / `CONDITIONAL` / `OPEN`  
**Verification Script:** `work/r11_a3_dch_pontryagin_normal_bundle_and_voisin_spread.py` (all symbolic SymPy assertions pass in `2.3s`, exit code `0`)  
**Context:** Building on O'Sullivan's symmetrically distinguished Chow subalgebra $\mathrm{DCH}^*(A_6) \xrightarrow{\sim} \mathrm{CH}^*_{\mathrm{num}}(A_6)_{\mathbb{Q}}$, Voisin's universally defined cycles (`arXiv:2408.06893`, `2607.07053`), Huang's algebraic cobordism smoothing (`arXiv:2605.04347`), and Round 9–10's Fourier–Mukai and semiregularity bounds, this report derives the exact algebraic, topological, and moduli-theoretic constraints governing any cycle realization of the primitive Weil Hodge space $W_K(A_6)$ on a very general (including non-split $d = -2$) abelian sixfold of Weil type.

---

## Executive Summary

Let $A_6$ be a very general polarized abelian sixfold of Weil type for $K = \mathbb{Q}(\sqrt{-d_K})$ with polarization $L$, $c_1(L) = \omega \in \mathrm{NS}(A_6)_{\mathbb{Q}}$, $D := \chi(L) = \int_{A_6} \frac{\omega^6}{6!} = \prod_{i=0}^5 d_i \in \mathbb{Z}_{>0}$, $\mathrm{Hdg}^3(A_6) = \mathbb{Q}\omega^3 \oplus W_K(A_6)$, and $\mathrm{Hdg}^k(A_6) = \mathbb{Q}\omega^k$ for $k \in \{1, 2, 4, 5, 6\}$.

1. **`PROVED / VERIFIED BY SYMPY` — Exact $\mathrm{DCH}^3(A_6)$ Pontryagin–Intersection Algebra & Lower-Dimensional `NO-GO`:**
   - For arbitrary polarization $(d_0, \dots, d_5)$, the polarized Fourier–Mukai transform $\mathcal{F}_L := \phi_L^* \circ \mathcal{F}$ satisfies $\mathcal{F}_L(\omega^k/k!) = (-1)^k D\,\omega^{6-k}/(6-k)!$ and $\mathcal{F}_L|_{W_K(A_6)} = +D \cdot \mathrm{Id}$.
   - Using $\mathcal{F}_L(Z_1 * Z_2) = \mathcal{F}_L(Z_1) \cdot \mathcal{F}_L(Z_2)$ and $\mathcal{F}_L([A_6]) = D^2[0]$, the factor $D^2$ **cancels identically**, yielding the exact polarization-independent identity on $\mathrm{DCH}^3(A_6) = \mathbb{Q}\omega^3 \oplus W_K(A_6)$:
     $$Z_1 \cdot Z_2 = \left(\int_{A_6} Z_1 \cdot Z_2\right)[0], \qquad Z_1 * Z_2 = \left(\int_{A_6} Z_1 \cdot Z_2\right)[A_6] = \Big(720 D\,\alpha_1\alpha_2 - \langle w_1, w_2 \rangle\Big)[A_6],$$
     where $\langle u, v \rangle := -\int_{A_6} u \cdot v$ is strictly positive definite on $W_K(A_6, \mathbb{R})$.
   - For any pure nonzero Weil class $Z = w \in W_K(A_6) \setminus \{0\}$ ($c := \|w\|^2 > 0$): **$Z \cdot Z = -c[0]$** and **$Z * Z = -c[A_6]$**.
   - **Lower-Dimensional Pontryagin `NO-GO`:** On very general $A_6$, $\mathrm{Hdg}^4(A_6) = \mathbb{Q}\omega^4$ and $\mathrm{Hdg}^5(A_6) = \mathbb{Q}\omega^5$, forcing $\omega^4 * \omega^5 = 1440 D\,\omega^3 \perp W_K(A_6)$. Thus **no Pontryagin product** of 1-cycles and 2-cycles on $A_6$ (nor of lower-dimensional cycles on very general $A_8$) can ever hit $W_K$.

2. **`PROVED / VERIFIED BY SYMPY` — Signed-Cycle $Z = A - B$ Forced Intersection & Sharp Degree Lower Bounds:**
   - For any effective 3-cycles $A, B$ with $[A] = \alpha\omega^3 + w_A$, $[B] = \beta\omega^3 + w_B$, and $[A - B] = w \neq 0$:
     - $\alpha = \beta > 0$, $A^2 = \deg(A * A) \ge 0$, $B^2 = \deg(B * B) \ge 0$ (by Kleiman transversality on the homogeneous space $A_6$), and
       $$2(A \cdot B) = \|w\|^2 + A^2 + B^2 \ge \|w\|^2 > 0 \implies A \cap B \neq \emptyset \quad \text{UNCONDITIONALLY},$$
       with $A * B = (A \cdot B)[A_6] \ge \frac{1}{2}\|w\|^2 [A_6]$ (so $A + B = A_6$ surjectively of degree $\ge \frac{1}{2}\|w\|^2$).
     - The exact quadratic Hodge–Riemann identity $720 D\,\alpha^2 = \frac{1}{4}\|w\|^2 + \frac{1}{4}\|w_A + w_B\|^2 + \frac{1}{2}(A^2 + B^2)$ forces:
       $$\deg_\omega(A) = \deg_\omega(B) = 720 D\,\alpha \ge 6\sqrt{5 D}\,\|w\|$$
       (cutting in half the single-effective-cycle bound $\deg_\omega(A) \ge 12\sqrt{5 D}\,\|w\|$ when $w_B = 0$).

3. **`PROVED / VERIFIED BY SYMPY` — Smooth 3-Fold $Z_0 \subset A_6$ Normal-Bundle, Chern-Number, Miyaoka–Yau & Semiregularity Constraints:**
   - Since $T_{A_6}$ is trivial, $c(N_{Z_0/A_6}) = c(T_{Z_0})^{-1}$ gives the exact self-intersection and normal-bundle Euler characteristic identities (with $\tilde{c}_i := c_i(\Omega^1_{Z_0})$):
     $$[Z_0]^2_{A_6} = \int_{Z_0} c_3(N_{Z_0/A_6}) = \tilde{c}_1^3 - 2\tilde{c}_1 \tilde{c}_2 + \tilde{c}_3 = K_{Z_0}^3 + 48\,\chi(\mathcal{O}_{Z_0}) - \chi_{\mathrm{top}}(Z_0),$$
     $$\chi(Z_0, N_{Z_0/A_6}) = \frac{1}{2}[Z_0]^2_{A_6} + \chi(\mathcal{O}_{Z_0}) \in \mathbb{Z} \implies [Z_0]^2_{A_6} \in 2\mathbb{Z}_{\ge 0} \text{ (ALWAYS EVEN)},$$
     $$K_{Z_0}^3 - \chi_{\mathrm{top}}(Z_0) \equiv 720 D\,\alpha^2 - \|w\|^2 \pmod{48}.$$
   - Because $A_6$ is simple, $Z_0$ is of general type with $K_{Z_0}$ nef and big and $\Omega^1_{Z_0}$ globally generated. Combining Fulton–Lazarsfeld ($s_{(2,1)}(\Omega^1_{Z_0}) = \tilde{c}_1 \tilde{c}_2 - \tilde{c}_3 \ge 0$) with Miyaoka–Yau ($\tilde{c}_1 \tilde{c}_2 \ge \frac{3}{8} K_{Z_0}^3$) proves:
     $$0 \le 720 D\,\alpha^2 - \|w\|^2 = [Z_0]^2_{A_6} \le \frac{5}{8} K_{Z_0}^3 \implies K_{Z_0}^3 \ge \frac{8}{5}\big(720 D\,\alpha^2 - \|w\|^2\big).$$
   - By Bloch's semiregularity theorem and the exact rank-12 contraction $\nu \mapsto \nu \lrcorner w$ on $N_{\mathcal{M}_W/\mathcal{A}_6}$, any smooth 3-fold $Z_0 \subset A_6$ with $[Z_0]|_{W_K} \neq 0$ satisfies **$h^1(Z_0, N_{Z_0/A_6}) \ge 12$** unconditionally.

4. **`PROVED / VERIFIED BY SYMPY` — Universal Weil Family Leray Projection, Voisin Spread & $A_6 \times A_6$ Projector Equivalence:**
   - Over $B \in \{\mathcal{M}_9, \mathbb{B}^2 \times \mathbb{B}^2, \mathbb{B}^3\}$ (including the **irreducible non-split** $\mathbb{B}^3 = \mathrm{SU}(3,1)/S(\mathrm{U}(3)\times\mathrm{U}(1)) \hookrightarrow \mathcal{M}_9$ via $\bigwedge^2 \mathbb{C}^{3,1}$, whose Hermitian determinant satisfies $\det(\bigwedge^2 H) = (\det H)^3 \equiv \det H \pmod{\mathrm{Nm}(K^\times)}$ and realizes non-split $d = -2$), Deligne's Leray degeneration plus the Deninger–Murre $[m]^*$-projector $\Pi_6 = \sum_{m=1}^7 c_m [m]^*$ kills **every** higher Leray obstruction $\nu_p(\mathcal{Z}) \in H^p(B, R^{6-p}\pi_*\mathbb{Q})$ ($1 \le p \le 6$) identically. Thus Leray/normal-function obstructions cannot block rational relative cycles (`NO-GO` for Leray disproofs), while for geometric/effective families $\mathcal{Z} \subset \mathcal{A}_6$, $\nu_1(\mathcal{Z}) \in H^1(B, R^5\pi_*\mathbb{Q})$ measures the failure of $[-1]$-symmetry.
   - Because $h^{6,0}(A_6) = 1 \neq 0$, Bloch–Srinivas diagonal decomposition fails unconditionally on $A_6$ (`NO-GO`). Instead, algebraicity of $W_K(A_6)$ is **strictly equivalent** to the Weil projector $\pi_{W_K} = -\frac{1}{c_1}(w_1 \otimes w_1) - \frac{1}{c_2}(w_2 \otimes w_2) \in H^{12}(A_6 \times A_6, \mathbb{Q})$ ($\Delta^* \pi_{W_K} = 2[0]$) being represented by an algebraic 6-cycle supported on $Y_3 \times A_6$ for some 3-fold $Y_3 \subset A_6$, and is **strictly equivalent** to realizability in $\Omega_3(A_6)_{\mathbb{Q}}$ (with zero Steenrod/$MU^*$ integral cobordism obstruction).

---

## 1. Exact $\mathrm{DCH}^*(A_6)$ Pontryagin–Intersection Algebra & Signed-Cycle Lower Bounds

### 1.1 Polarized Fourier–Mukai & Pontryagin–Intersection Identity (`PROVED / VERIFIED BY SYMPY`)

Let $x_0, \dots, x_5, y_0, \dots, y_5$ be a symplectic basis of $H^1(A_6, \mathbb{Q})$ in which $\omega = \sum_{i=0}^5 d_i (x_i \wedge y_i)$ ($d_i > 0$, $D = \prod_{i=0}^5 d_i = \chi(L) = \int_{A_6} \omega^6/6!$). The polarization isogeny $\phi_L: A_6 \to \widehat{A}_6$ has degree $\deg(\phi_L) = D^2$, and the pulled-back Poincaré class is $\phi_L^* c_1(\mathcal{P}) = \sum_{i=0}^5 d_i (x_i \otimes y_i - y_i \otimes x_i)$. Define the polarized Fourier–Mukai transform $\mathcal{F}_L := \phi_L^* \circ \mathcal{F}: \mathrm{CH}^*(A_6)_{\mathbb{Q}} \to \mathrm{CH}^*(A_6)_{\mathbb{Q}}$.

By O'Sullivan's theorem (2011) and Lieberman's Standard Conjecture $B$ on abelian varieties, $\mathrm{DCH}^*(A_6) \xrightarrow{\sim} \mathrm{CH}^*_{\mathrm{num}}(A_6)_{\mathbb{Q}} = \mathrm{CH}^*_{\mathrm{hom}}(A_6)_{\mathbb{Q}}$ is a graded $\mathbb{Q}$-subalgebra stable under $\cdot$, $*$, $\mathcal{F}_L$, and all $K$-endomorphisms. On $\mathrm{DCH}^*(A_6)$, Beauville's identities take the form:
$$\mathcal{F}_L(x * y) = \mathcal{F}_L(x) \cdot \mathcal{F}_L(y), \qquad \mathcal{F}_L(x \cdot y) = \frac{1}{D^2} \mathcal{F}_L(x) * \mathcal{F}_L(y), \qquad \mathcal{F}_L([A_6]) = D^2[0].$$

**Theorem 1.1 (Exact $\mathrm{DCH}^3(A_6)$ Pontryagin–Intersection Algebra).** `PROVED / VERIFIED BY SYMPY`
1. **Exact $\mathcal{F}_L$-Eigenvalues:** For completely arbitrary polarization $(d_0, \dots, d_5)$ and $K = \mathbb{Q}(\sqrt{-d_K})$:
   $$\mathcal{F}_L\left(\frac{\omega^k}{k!}\right) = (-1)^k D\,\frac{\omega^{6-k}}{(6-k)!} \quad (0 \le k \le 6), \qquad \mathcal{F}_L\big|_{W_K(A_6)} = +D \cdot \mathrm{Id}_{W_K(A_6)}.$$
   In particular, $\mathcal{F}_L(\omega^3) = -D\,\omega^3$ while $\mathcal{F}_L(w) = +D\,w$ for all $w \in W_K(A_6)$.
2. **Exact Polarization-Independent Identity:** For any $Z_1 = \alpha_1 \omega^3 + w_1$ and $Z_2 = \alpha_2 \omega^3 + w_2$ in $\mathrm{DCH}^3(A_6) = \mathbb{Q}\omega^3 \oplus W_K(A_6)$:
   $$Z_1 \cdot Z_2 = \Big(720 D\,\alpha_1\alpha_2 - \langle w_1, w_2 \rangle\Big)[0], \qquad Z_1 * Z_2 = \Big(720 D\,\alpha_1\alpha_2 - \langle w_1, w_2 \rangle\Big)[A_6],$$
   where $\langle u, v \rangle := -\int_{A_6} u \cdot v$ is strictly positive definite on $W_K(A_6, \mathbb{R})$ (explicitly $\int w_1^2 = -32 d_K^3 < 0$, $\int w_2^2 = -32 d_K^2 < 0$, $\int w_1 w_2 = 0$ in our SymPy basis).
3. **Pure Weil Self-Products:** For any nonzero $Z = w \in W_K(A_6) \setminus \{0\}$ with $c := \|w\|^2 = -\int_{A_6} w^2 > 0$:
   $$Z \cdot Z = -c\,[0], \qquad Z * Z = -c\,[A_6].$$
4. **Lower-Dimensional Pontryagin Factorization `NO-GO`:** On a very general Weil sixfold $A_6$, $\mathrm{Hdg}^4(A_6) = \mathbb{Q}\omega^4$ and $\mathrm{Hdg}^5(A_6) = \mathbb{Q}\omega^5$, and $\omega^4 * \omega^5 = 1440 D\,\omega^3 \in \mathbb{Q}\omega^3 \perp W_K(A_6)$. Hence **no Pontryagin product** of 1-cycles and 2-cycles on $A_6$ can have a nonzero $W_K(A_6)$ component (the same `NO-GO` applies to lower-dimensional Pontryagin products $Z_3 * C_1$ and $Z_2 * Z_2'$ on very general Weil eightfolds $A_8$).

*Proof:* Direct computation gives $\mathcal{F}_L(Z_1) \cdot \mathcal{F}_L(Z_2) = D^2(-\alpha_1\omega^3 + w_1)\cdot(-\alpha_2\omega^3 + w_2) = D^2(720 D\,\alpha_1\alpha_2 - \langle w_1, w_2\rangle)[0]$. Comparing with $\mathcal{F}_L(Z_1 * Z_2) = \lambda\,\mathcal{F}_L([A_6]) = \lambda D^2[0]$ cancels $D^2$ identically. Geometrically, this also reflects $Z_1 * Z_2 = (\int_{A_6} Z_1 \cdot [-1]^* Z_2)[A_6]$ and $[-1]^*|_{H^6(A_6)} = +1$. For (4), $\mathcal{F}_L(\omega^4) = 12 D \omega^2$ and $\mathcal{F}_L(\omega^5) = -120 D \omega$, so $\mathcal{F}_L(\omega^4 * \omega^5) = -1440 D^2 \omega^3 = \mathcal{F}_L(1440 D\,\omega^3)$. $\square$

### 1.2 Signed-Cycle $Z = A - B$ Forced Intersection & Sharp Degree Lower Bounds (`PROVED / VERIFIED BY SYMPY`)

Suppose $Z = A - B$ realizes a nonzero Weil class $w = [A] - [B] \in W_K(A_6) \setminus \{0\}$, where $A, B$ are **effective** 3-cycles on $A_6$ with cohomology decompositions $[A] = \alpha\omega^3 + w_A$ and $[B] = \beta\omega^3 + w_B$.

**Theorem 1.2 (Forced Intersection & Quadratic Hodge–Riemann Degree Bound).** `PROVED / VERIFIED BY SYMPY`
1. **Equal Polarized Degrees & Nonnegative Self-Intersections:** Since $\omega^3 \perp W_K(A_6)$, $\alpha = \beta > 0$ and $\deg_\omega(A) = \deg_\omega(B) = 720 D\,\alpha > 0$. By Kleiman's transversality theorem on the homogeneous space $A_6$, for any effective 3-cycles $A, B$, $A * A = A^2 [A_6]$ and $B * B = B^2 [A_6]$ are effective, so:
   $$A^2 = 720 D\,\alpha^2 - \|w_A\|^2 \ge 0, \qquad B^2 = 720 D\,\alpha^2 - \|w_B\|^2 \ge 0.$$
2. **Unconditional Forced Intersection ($A \cap B \neq \emptyset$):** Expanding $(A - B)^2 = -\|w\|^2$ yields the exact identity:
   $$2(A \cdot B) = \|w\|^2 + A^2 + B^2 \ge \|w\|^2 > 0.$$
   Therefore **$A \cap B \neq \emptyset$ unconditionally**, with topological intersection number $A \cdot B \ge \frac{1}{2}\|w\|^2 > 0$, and Pontryagin sum $A * B = (A \cdot B)[A_6] \ge \frac{1}{2}\|w\|^2 [A_6]$ (in particular, $A + B = A_6$ surjectively of degree $\ge \frac{1}{2}\|w\|^2$).
3. **Exact Quadratic Degree Identity & Sharp Minimum Degree:**
   $$720 D\,\alpha^2 = \frac{1}{4}\|w\|^2 + \frac{1}{4}\|w_A + w_B\|^2 + \frac{1}{2}(A^2 + B^2) \ge \frac{1}{4}\|w\|^2,$$
   which yields the sharp degree lower bound:
   $$\deg_\omega(A) = \deg_\omega(B) = 720 D\,\alpha \ge 6\sqrt{5 D}\,\|w\|.$$
   Equality holds if and only if $A^2 = B^2 = 0$ (both $A, B$ degenerate under addition, $\dim(A+A) \le 5$, $\dim(B+B) \le 5$) and $w_A = -w_B = \frac{1}{2} w$. By contrast, if $B$ is a pure polarization cycle ($w_B = 0$, $w_A = w$), then $A^2 = 720 D\,\alpha^2 - \|w\|^2 \ge 0$ doubles the minimum degree to $\deg_\omega(A) \ge 12\sqrt{5 D}\,\|w\|$. $\square$

### 1.3 Smooth 3-Fold $Z_0 \subset A_6$ Normal-Bundle, Chern-Number, Miyaoka–Yau & Semiregularity Constraints (`PROVED / VERIFIED BY SYMPY`)

Now suppose $Z_0 \subset A_6$ is a **smooth** projective 3-fold with cohomology class $[Z_0] = \alpha\omega^3 + w \in H^6(A_6, \mathbb{Z})$ ($\alpha > 0$, $w \in W_K(A_6)$). Let $c_i := c_i(T_{Z_0})$ and $\tilde{c}_i := c_i(\Omega^1_{Z_0}) = (-1)^i c_i$, so $\tilde{c}_1 = K_{Z_0}$, $\tilde{c}_2 = c_2(T_{Z_0})$, and $\tilde{c}_3 = -\chi_{\mathrm{top}}(Z_0)$.

**Theorem 1.3 (Chern-Number, Miyaoka–Yau, Parity, and Semiregularity Constraints on Smooth $Z_0 \subset A_6$).** `PROVED / VERIFIED BY SYMPY`
1. **Exact Normal-Bundle Self-Intersection & HRR Identities:** Because $T_{A_6} \cong \mathcal{O}_{A_6}^{\oplus 6}$ is trivial, $c(N_{Z_0/A_6}) = c(T_{Z_0})^{-1}$ gives $c_1(N) = \tilde{c}_1$, $c_2(N) = \tilde{c}_1^2 - \tilde{c}_2$, and $c_3(N) = \tilde{c}_1^3 - 2\tilde{c}_1\tilde{c}_2 + \tilde{c}_3$. By the self-intersection formula and Hirzebruch–Riemann–Roch ($\chi(\mathcal{O}_{Z_0}) = -\frac{1}{24}\tilde{c}_1\tilde{c}_2$, $\chi(N_{Z_0/A_6}) = 6\chi(\mathcal{O}_{Z_0}) - \chi(T_{Z_0})$):
   $$[Z_0]^2_{A_6} = \tilde{c}_1^3 - 2\tilde{c}_1 \tilde{c}_2 + \tilde{c}_3 = K_{Z_0}^3 + 48\,\chi(\mathcal{O}_{Z_0}) - \chi_{\mathrm{top}}(Z_0) = 720 D\,\alpha^2 - \|w\|^2,$$
   $$\chi(Z_0, N_{Z_0/A_6}) = \frac{1}{2}\tilde{c}_1^3 - \frac{25}{24}\tilde{c}_1\tilde{c}_2 + \frac{1}{2}\tilde{c}_3 = \frac{1}{2}[Z_0]^2_{A_6} + \chi(\mathcal{O}_{Z_0}) \in \mathbb{Z}.$$
2. **Exact Parity & Mod-48 Congruence:** Since $\chi(Z_0, N_{Z_0/A_6})$ and $\chi(\mathcal{O}_{Z_0})$ are integers:
   $$[Z_0]^2_{A_6} = 720 D\,\alpha^2 - \|w\|^2 \in 2\mathbb{Z}_{\ge 0} \quad (\text{ALWAYS EVEN}), \qquad K_{Z_0}^3 - \chi_{\mathrm{top}}(Z_0) \equiv 720 D\,\alpha^2 - \|w\|^2 \pmod{48}.$$
3. **Combined Fulton–Lazarsfeld & Miyaoka–Yau Bound:** Because $A_6$ is simple (no proper abelian subvarieties), Ueno–Kawamata's theorem implies $Z_0$ is of general type with $K_{Z_0}$ nef and big ($K_{Z_0}^3 > 0$), while $\Omega^1_{A_6}|_{Z_0} \twoheadrightarrow \Omega^1_{Z_0}$ implies $\Omega^1_{Z_0}$ is globally generated (nef). Hence Fulton–Lazarsfeld positivity ($s_{(2,1)}(\Omega^1_{Z_0}) = \tilde{c}_1\tilde{c}_2 - \tilde{c}_3 \ge 0$, $\tilde{c}_3 = -\chi_{\mathrm{top}}(Z_0) > 0$) and Miyaoka–Yau ($\tilde{c}_1\tilde{c}_2 \ge \frac{3}{8} K_{Z_0}^3$) yield:
   $$0 \le 720 D\,\alpha^2 - \|w\|^2 = [Z_0]^2_{A_6} \le K_{Z_0}^3 - \tilde{c}_1\tilde{c}_2 \le \frac{5}{8} K_{Z_0}^3 \implies K_{Z_0}^3 \ge \frac{8}{5}\big(720 D\,\alpha^2 - \|w\|^2\big),$$
   $$\frac{3}{8} K_{Z_0}^3 \le -24\,\chi(\mathcal{O}_{Z_0}) \le K_{Z_0}^3 - \big(720 D\,\alpha^2 - \|w\|^2\big).$$
4. **Bloch Semiregularity Lower Bound ($h^1(Z_0, N_{Z_0/A_6}) \ge 12$):** If $w = [Z_0]|_{W_K} \neq 0$, then by Bloch's semiregularity theorem (1972) the map $\nu \mapsto \pi(\mathrm{obs}_\nu(Z_0)) = \nu \lrcorner w \in H^{2,4}(A_6)$ factors through $H^1(Z_0, N_{Z_0/A_6})$. Since $\nu \mapsto \nu \lrcorner w$ has exact rank $12$ on the 12-dimensional normal bundle $N_{\mathcal{M}_W/\mathcal{A}_6} \cong \mathrm{Sym}^2(V_+^{1,0})^\vee \oplus \mathrm{Sym}^2(V_-^{1,0})^\vee$ (and vanishes identically on the 9-dimensional Weil tangent space $T_0\mathcal{M}_W$), we obtain unconditionally:
   $$h^1(Z_0, N_{Z_0/A_6}) \ge 12.$$
   In particular, **no unobstructed smooth 3-fold $Z_0 \subset A_6$** (with $h^1(Z_0, N_{Z_0/A_6}) < 12$) can ever carry a nonzero Weil class. $\square$

| Smooth 3-Fold Benchmark $Z_0 \subset A_6$ | $[Z_0]$ | $[Z_0]^2_{A_6}$ | $K_{Z_0}^3$ | $\tilde{c}_1\tilde{c}_2 = -24\chi(\mathcal{O})$ | $\tilde{c}_3 = -\chi_{\mathrm{top}}$ | $\chi(Z_0, N_{Z_0/A_6})$ | Status |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Complete intersection $D_1 \cap D_2 \cap D_3 \in |m\Theta|^3$ | $m^3\omega^3$ | $720 D m^6$ | $27 \cdot 720 D m^6$ | $18 \cdot 720 D m^6$ | $10 \cdot 720 D m^6$ | $-180 D m^6$ | `VERIFIED BY SYMPY` |
| Symmetric cube $W_3(C) \subset J(C)$ (generic $g=6$, $D=1$) | $\frac{1}{6}\omega^3$ | $20$ | $380$ | $240$ ($\chi(\mathcal{O})=-10$) | $120$ ($\chi_{\mathrm{top}}=-120$) | $0$ | `VERIFIED BY SYMPY` |

---

## 2. Voisin's Spread / Universal Family Leray Obstruction & Diagonal–Cobordism Reductions

### 2.1 Universal Non-Split Weil Families & Exact Leray Projection (`PROVED / VERIFIED BY SYMPY`)

Consider the universal abelian sixfold $\pi: \mathcal{A}_6 \to B$ over a smooth quasi-projective neat level cover $B$ of the three Weil Shimura bases:
1. $B = \mathcal{M}_9$ ($\Gamma \backslash \mathrm{SU}(3,3)/S(\mathrm{U}(3)\times\mathrm{U}(3))$, $\dim = 9$, arbitrary discriminant $d$, including non-split $d = -2$);
2. $B = \mathbb{B}^2 \times \mathbb{B}^2$ ($\mathrm{SU}(2,1) \times \mathrm{SU}(1,2) \subset \mathrm{SU}(3,3)$, $\dim = 4$, split fiberwise as $A_3 \times A_3'$);
3. $B = \mathbb{B}^3$ ($\mathrm{SU}(3,1)/S(\mathrm{U}(3)\times\mathrm{U}(1))$, $\dim = 3$). Crucially, $\mathbb{B}^3$ embeds into $\mathcal{M}_9$ not only via the split $(3,1) \oplus (0,2)$ locus ($A_4 \times E_K^2$), but also **irreducibly and non-split** via the exterior-square representation $\bigwedge^2 \mathbb{C}^{3,1}$: for $H = \mathrm{diag}(h_1, h_2, h_3, -h_4)$ ($h_i > 0$), $\bigwedge^2 H$ has exact signature $(3, 3)$ and determinant $\det(\bigwedge^2 H) = (\det H)^3 \equiv \det H \pmod{\mathrm{Nm}(K^\times)}$, realizing **every** discriminant (including non-split $d = -2$).

**Theorem 2.1 (Deligne–Deninger–Murre Leray Splitting & Exact Griffiths–Voisin Spread Criterion).** `PROVED / VERIFIED BY SYMPY`
1. **Canonical Cohomological Lift:** By Deligne's Leray degeneration theorem and the $[m]^*$-action on the abelian scheme $\pi: \mathcal{A}_6 \to B$ (where $[m]^*$ acts on $H^{6-q}(B, R^q\pi_*\mathbb{Q})$ by $m^q$), the Leray filtration splits canonically:
   $$H^6(\mathcal{A}_6, \mathbb{Q}) = \bigoplus_{q=0}^{6} H^{6-q}(B, R^q\pi_*\mathbb{Q}).$$
   Hence the global Weil section $w \in H^0(B, R^6\pi_*\mathbb{Q})$ lifts **unconditionally and uniquely** to a pure $(3,3)$-Hodge class $\widetilde{w}_{\mathrm{coh}} \in W_6 H^6(\mathcal{A}_6, \mathbb{Q})$ satisfying $[m]^*\widetilde{w}_{\mathrm{coh}} = m^6\widetilde{w}_{\mathrm{coh}}$.
2. **Exact Spread Equivalence & Vanishing of Rational Leray Obstructions (`NO-GO` for Leray Disproofs):** The Weil class $w_{\bar{\eta}}$ is algebraic on the geometric generic fiber $A_{6,\bar{\eta}}$ **if and only if** there exists a global relative cycle $\mathcal{Z} \in \mathrm{CH}^3(\mathcal{A}_6)_{\mathbb{Q}}$ restricting to $w_t$ on every fiber (obtained by spreading out to a generically finite cover $B' \to B$, pushing forward with $\frac{1}{\deg(B'/B)}$, and extending across $B \setminus U$ by localization). Applying the exact Deninger–Murre Lagrange-interpolation projector:
   $$\Pi_6 := \sum_{m=1}^{7} c_m [m]^*, \qquad (c_1, \dots, c_7) = \left(\frac{1}{720},\; -\frac{1}{120},\; \frac{1}{48},\; -\frac{1}{36},\; \frac{1}{48},\; -\frac{1}{120},\; \frac{1}{720}\right)$$
   produces a relative cycle $\mathcal{Z}_{(0)} := \Pi_6(\mathcal{Z}) \in \mathrm{CH}^3(\mathcal{A}_6)_{\mathbb{Q}}$ whose cohomology class satisfies $[\mathcal{Z}_{(0)}] = \widetilde{w}_{\mathrm{coh}}$ with **all higher Leray obstructions vanishing identically**:
   $$\nu_p(\mathcal{Z}_{(0)}) = 0 \in H^p(B, R^{6-p}\pi_*\mathbb{Q}) \qquad \forall\, 1 \le p \le 6.$$
   In particular, neither $\nu_1 \in H^1(B, R^5\pi_*\mathbb{Q})$ nor $\nu_2 \in H^2(B, R^4\pi_*\mathbb{Q})$ can ever obstruct the existence of a rational relative cycle $\mathcal{Z} \in \mathrm{CH}^3(\mathcal{A}_6)_{\mathbb{Q}}$.
3. **Geometric/Effective Spread Interpretation & Generalized Franchetta (`CONDITIONAL`):** For an **effective** family of subvarieties $\mathcal{Z} \subset \mathcal{A}_6$ (where $\Pi_6$ is not effective), $\nu_1(\mathcal{Z}) \in H^1(B, R^5\pi_*\mathbb{Q})$ is the exact normal-function obstruction measuring the failure of $[-1]$-symmetry ($\mathcal{Z}_t - [-1]^*\mathcal{Z}_t \in \mathrm{CH}^3_{\mathrm{hom}}(A_{6,t})$). By Voisin's *Universally Defined Cycles* (`arXiv:2408.06893`), because $T_{A_6}$ is trivial, no cycle universally defined on all smooth 6-folds can produce a nonzero class on $A_6$ (`NO-GO`). Under the Generalized Franchetta Conjecture for $\mathcal{A}_6 \to B$, any global relative cycle $\mathcal{Z}_{(0)} \in \mathrm{CH}^3(\mathcal{A}_6)_{\mathbb{Q}}$ lifting $w$ would restrict fiberwise to O'Sullivan's unique canonical lift $\widetilde{w}_t \in \mathrm{DCH}^3(A_{6,t})$ identically in $\mathrm{CH}^3(A_{6,t})_{\mathbb{Q}}$. $\square$

### 2.2 Diagonal Decomposition, $A_6 \times A_6$ Weil Projector & Cobordism Reduction (`PROVED / VERIFIED BY SYMPY`)

**Theorem 2.2 (Diagonal `NO-GO`, Weil Projector Equivalence, and Cobordism Filter on $A_6$).** `PROVED / VERIFIED BY SYMPY`
1. **Bloch–Srinivas / Voisin Diagonal Decomposition `NO-GO`:** Because $h^{6,0}(A_6) = 1 \neq 0$, the diagonal $\Delta_{A_6} \in \mathrm{CH}^6(A_6 \times A_6)_{\mathbb{Q}}$ admits **no** decomposition $\Delta_{A_6} = Z_1 + Z_2$ with $\mathrm{supp}(Z_1) \subset D \times A_6$ ($\dim D \le 5$) and $\mathrm{supp}(Z_2) \subset A_6 \times W$ ($\dim W \le 5$), since both $[Z_1]_*$ and $[Z_2]_*$ annihilate $H^{6,0}(A_6)$.
2. **Exact $A_6 \times A_6$ Weil Projector Equivalence:** In the Beauville–Deninger–Murre Chow–Künneth decomposition $\Delta_{A_6} = \sum_{i=0}^{12} \pi_i$, the middle projector decomposes orthogonally as $[\pi_6] = \frac{1}{720 D}(\omega^3 \otimes \omega^3) + \pi_{W_K} + \pi_{T^6}$, where (for an orthogonal $\mathbb{Q}$-basis $w_1, w_2$ of $W_K(A_6)$ with $\int w_i^2 = -c_i < 0$):
   $$\pi_{W_K} = -\frac{1}{c_1}(w_1 \otimes w_1) - \frac{1}{c_2}(w_2 \otimes w_2) \in H^{6,6}(A_6 \times A_6, \mathbb{Q}), \qquad \pi_{W_K} \circ \pi_{W_K} = \pi_{W_K}, \qquad \Delta^*(\pi_{W_K}) = 2[0].$$
   - **Equivalence:** $W_K(A_6)$ is algebraic **if and only if** $\pi_{W_K}$ is represented by an algebraic 6-cycle $\Pi \in \mathrm{CH}^6(A_6 \times A_6)_{\mathbb{Q}}$ **supported on $Y_3 \times A_6$** for some closed 3-fold $Y_3 \subset A_6$.
   - **0-Cycle / 1-Cycle Blindness:** On $\mathrm{CH}_*(A_6)_{\mathbb{Q}}$, any product correspondence $\Pi_{W_K} = -\frac{1}{c_1}(Z_1 \times Z_1) - \frac{1}{c_2}(Z_2 \times Z_2)$ acts as **$0$** on $\mathrm{CH}_k(A_6)$ for every $k \neq 3$ (in particular on 0-cycles and 1-cycles, since $\dim(\gamma) + 3 < 6$ for $\dim \gamma \in \{0, 1, 2\}$). Thus algebraicity of $W_K(A_6)$ is **not** captured by a 0-cycle or 1-cycle relation on $A_6 \times A_6$, only by a codimension-6 (middle-dimensional) correspondence factoring through a 3-fold $Y_3 \subset A_6$.
3. **Algebraic & Topological Cobordism Reduction (Huang `arXiv:2605.04347`):**
   - **Rationally:** $\Omega_3(A_6)_{\mathbb{Q}} \cong \bigoplus_{k=0}^3 \mathrm{CH}_{3-k}(A_6)_{\mathbb{Q}} \otimes_{\mathbb{Q}} \mathbb{L}_{k,\mathbb{Q}}$ (split by Hironaka resolutions), so algebraicity of $W_K(A_6)$ in $\mathrm{CH}_3(A_6)_{\mathbb{Q}}$ is **strictly equivalent** to realizability in $\Omega_3(A_6)_{\mathbb{Q}}$.
   - **Integrally:** $H^*(A_6, \mathbb{Z}) = \bigwedge^* H^1(A_6, \mathbb{Z})$ is torsion-free and generated in degree $1$, so all Steenrod/Milnor operations vanish identically on $H^*(A_6, \mathbb{Z}/\ell)$ and Totaro's $MU^* \to H^*$ Atiyah–Hirzebruch differentials vanish (`NO-GO` for cobordism/Steenrod obstructions).
   - **Whitney-Range Boundary:** Middle-dimensional 3-cycles on $A_6$ satisfy $2d = 6 = \dim A_6$, sitting precisely one dimension above Huang's smoothability range $2d < \dim X$. By Theorem 1.1(4), smoothing 1-cycles and 2-cycles in $\Omega_*(A_6)$ cannot feed into $W_K(A_6)$ via Pontryagin products; any constructive use of Huang's theorem must smooth a 3-cycle inside a higher-dimensional ambient variety $Y \to A_6$ ($\dim Y \ge 7$) *before* pushing forward to $A_6$. $\square$

---

## 3. Strategic Synthesis (`PROVED` / `OPEN`)

1. **Exact Quantitative Blueprint for Any Weil 3-Cycle on $A_6$:** Any realization $Z = A - B$ of $w \in W_K(A_6) \setminus \{0\}$ must have $A \cap B \neq \emptyset$, $A \cdot B \ge \frac{1}{2}\|w\|^2$, and $\deg_\omega(A) = \deg_\omega(B) \ge 6\sqrt{5 D}\,\|w\|$. Any smooth 3-fold component $Z_0 \subset A_6$ carrying $w \neq 0$ must satisfy $[Z_0]^2 = K_{Z_0}^3 + 48\chi(\mathcal{O}_{Z_0}) - \chi_{\mathrm{top}}(Z_0) = 720 D\,\alpha^2 - \|w\|^2 \in 2\mathbb{Z}_{\ge 0}$, $K_{Z_0}^3 \ge \frac{8}{5}(720 D\,\alpha^2 - \|w\|^2)$, and $h^1(Z_0, N_{Z_0/A_6}) \ge 12$.
2. **Eliminated Obstruction & Construction Channels (`NO-GO`):** Lower-dimensional Pontryagin products ($S_2 * C_1$), Leray/normal-function obstructions ($\nu_1, \dots, \nu_6$) for rational relative cycles over $\mathcal{M}_9$ / $\mathbb{B}^2 \times \mathbb{B}^2$ / $\mathbb{B}^3$, Voisin universal smooth-6-fold cycles, Bloch–Srinivas diagonal decompositions, and Steenrod/$MU^*$ cobordism obstructions are all rigorously closed.
3. **Surviving Non-Split Frontier (`OPEN`):** Constructing an irreducible non-split family of cycles over the $\bigwedge^2 \mathbb{C}^{3,1}$ 3-ball $\mathbb{B}^3 \hookrightarrow \mathcal{M}_9$ (which realizes $d = -2$) — or factoring a 3-cycle through a higher-dimensional ambient variety $Y \to A_6$ ($\dim Y \ge 7$, where Huang's cobordism smoothing applies) — remains the sharpest surviving geometric avenue.
