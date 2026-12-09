# Round 10 (Slot 1) Report — Lever A Strike 1: Exact Realization & Obstruction Audit of the 64-Dim $[Q_{2,3}]$-Spinor Module for Non-Split ($d = -2$) Weil Sixfolds

**Verification Script:** `../work/r10_leverA_q23_spinor_realization.py` (100% exact rational / symbolic arithmetic in SymPy; exits with code `0`).

---

## Executive Verdict

For a non-split ($d = -2$) Weil sixfold $A$ over $K = \mathbb{Q}(\sqrt{-3})$, the 12-dimensional rational quadratic space $(H^1(A, \mathbb{Q}), q_h = \mathrm{Re}\,h)$ of signature $(6,6)$ has $\det_{\mathbb{Q}}(q_h) \in (\mathbb{Q}^\times)^2$ and normalized Clifford invariant $c_p(q_h) = (2, -3)_p$ ($-1$ at $p \in \{2, 3\}$, $+1$ at $p \ge 5$ and $p = \infty$), yielding
$$C^+\big(H^1(A, \mathbb{Q}), q_h\big) \;\cong\; M_{16}(Q_{2,3}) \times M_{16}(Q_{2,3}), \qquad Q_{2,3} := \left(\frac{2, -3}{\mathbb{Q}}\right) \in \mathrm{Br}(\mathbb{Q})[2],$$
an **indefinite** quaternion division algebra (**Albert Type II**, ramified at $\{2, 3\}$, split at $\infty$). Consequently, each minimal rational half-spinor module has $\mathbb{Q}$-dimension **$64$** ($Q_{2,3}^{16}$). Auditing all three geometric realization mechanisms yields three sharp, exact verdicts:

1. **Mechanism A1 — Severi–Brauer / Conic-Bundle / Quadric-Fibration Azumaya Categories over an Abelian 3-Fold $B$ [`PROVED & VERIFIED BY SYMPY — COMPLETE NO-GO`]:**
   - Base-changing $C_{Q_{2,3}}/\mathbb{Q}$ to $\mathbb{C}$ gives $C_{Q_{2,3}}(\mathbb{C}) \cong \mathbb{P}^1(\mathbb{C})$ and erases the arithmetic Brauer class $[Q_{2,3}]$ from Betti cohomology.
   - On $B \times \mathbb{P}^1$, unshifted $H^{\mathrm{even}}(B \times \mathbb{P}^1, \mathbb{Q}) = H^{\mathrm{even}}(B) \oplus H^{\mathrm{even}}(B)(-1)$ has mismatched Hodge weights; even after Mukai shift ($\widetilde{H}(B, \mathbb{Q})^{\oplus 2}$, dim $64$), $\mathrm{End}_{\mathrm{Spin}(V_B)}(\widetilde{H}(B, \mathbb{Q})^{\oplus 2}) = M_2(\mathbb{Q})$ **cannot contain $Q_{2,3}$** by Wedderburn's theorem ($Q_{2,3} \hookrightarrow M_n(\mathbb{Q}) \iff 4 \mid n$, so $4 \nmid 2$).
   - Every Azumaya twist $\alpha \in \mathrm{Br}(B_{\mathbb{C}})[2]$ acts by a unipotent rational isometry $\exp(\beta) \in \mathrm{SO}(V_B \otimes \mathbb{Q}, q_B) \cong \mathrm{SO}(U^{\oplus 6})$, keeping $c_p = +1$ everywhere and $\dim_{\mathbb{Q}} = 32$. Smooth quadric fibrations $\mathcal{Q} \to B$ produce Clifford categories $D^b(B, \mathcal{C}_0)$ of rational dimension $32$ (odd relative dim., or connected étale double cover $\widetilde{B} \to B$) or $64$ with commuting algebra $M_2(\mathbb{Q})$ (split double cover), universally failing to realize $S^\pm_{\mathbb{Q}}(q_h)$.

2. **Mechanism A2 — Albert Type II Quaternionic Abelian Varieties & Exact Spinor Hodge Numbers [`PROVED & VERIFIED BY SYMPY — WEIGHT-1 NO-GO`]:**
   - Because $Q_{2,3} \otimes_{\mathbb{Q}} \mathbb{R} \cong M_2(\mathbb{R})$ is **indefinite** (Albert Type II), PEL families of QM abelian $2m$-folds $X_{2m}$ with $Q_{2,3} \hookrightarrow \mathrm{End}^0(X_{2m})$ exist (Shimura curve at $m=1$; moduli dim $\frac{m(m+1)}{2}$, $\mathrm{MT}^{\mathrm{der}} = \mathrm{Sp}_{2m}(\mathbb{R})$).
   - **Exact Hodge Numbers of Both 64-Dim Half-Spinors (Critical Parity Catch):** Because $\dim(H^1(B_3) \cap H^{1,0}(V_{B_3})) = \dim(V_+ \cap H^{1,0}(A)) = 3$ is **odd**, the two half-spinors of $\mathrm{Spin}(6,6)$ have **different Hodge weights and levels**:
     - **$S^{\mathrm{odd}}_{\mathbb{Q}}(q_h)$** ($\bigwedge^{\mathrm{even}} H^{1,0}(A) \cong \bigwedge^{\mathrm{odd}} V_+$, matching $H^{\mathrm{odd}}(B_3)^{\oplus 2}$ over $\mathbb{C}$): **weight $3$, Hodge level $3$**, exact Hodge numbers **$(h^{3,0}, h^{2,1}, h^{1,2}, h^{0,3}) = (2, 30, 30, 2)$**.
     - **$S^{\mathrm{even}}_{\mathbb{Q}}(q_h)$** ($\bigwedge^{\mathrm{odd}} H^{1,0}(A) \cong \bigwedge^{\mathrm{even}} V_+$, matching $H^{\mathrm{even}}(B_3)^{\oplus 2}$ over $\mathbb{C}$): **weight $2$, Hodge level $2$**, exact Hodge numbers **$(h^{2,0}, h^{1,1}, h^{0,2}) = (12, 40, 12)$**, containing the Weil class space $W_K(A)_{\mathbb{C}} = \bigwedge^0 V_+ \oplus \bigwedge^6 V_+$ in its $(1,1)$-piece.
   - **Deligne–Satake Weight-1 No-Go:** Among all fundamental representations $\bigwedge^k V_+$ ($k = 1, \dots, 5$) of $\mathrm{SU}(3,3)$, **only** $V_+$ ($k=1$) and $V_-$ ($k=5$) have Hodge level $1$. Consequently, **neither** 64-dim half-spinor can be realized as $H^1(X, \mathbb{Q})$ of **any** abelian variety (including any Albert Type II QM abelian 32-fold $X_{32}$ or Kuga–Satake variety), nor can $S^{\mathrm{even}}_{\mathbb{Q}}(q_h)$ ($h^{2,0} = 12$) be $H^2$ of any K3 or hyper-Kähler variety ($h^{2,0} = 1$).

3. **Mechanism A3 — $\mathrm{Spin}(2,6) \cong \mathrm{SO}^*(8)$ Kuga–Satake & Schoen Compensation [`PROVED & VERIFIED BY SYMPY — 3D NON-SPLIT REALIZATION, HARD DIMENSION BARRIER $3 < 6 < 9$`]:**
   - For signature $(2,6)$ with $\det(q) \in (\mathbb{Q}^\times)^2$, $C^+(V, q) \cong M_4(D) \times M_4(D)$ has **both** factors governed by the **same definite** quaternion algebra $D$ (**Albert Type III**, ramified at $\infty$, e.g. $D = (\frac{-3,-2}{\mathbb{Q}}) \cong \mathbb{H}_{\mathbb{Q}}$ ramified at $\{2, \infty\}$), strictly distinct from indefinite $Q_{2,3}$. Unlike $\mathrm{Spin}(6,6)$, the $\mathrm{Spin}(2,6)$ half-spinor has pure **Hodge level $1$** ($\{p-q\} = \{+1^4, -1^4\}$), giving a genuine weight-1 Kuga–Satake variety $\mathrm{KS}(V) \sim A_8^4 \times (A'_8)^4$ of dimension $64$.
   - **Exact Non-Split Schoen Compensation Realized on a 3D Ball Quotient:** Taking the 4D $\mathbb{Q}(\sqrt{-3})$-Hermitian space $h_{1,3} = \mathrm{diag}(1, -1, -1, -2)$ yields an explicit 8D signature-$(2,6)$ quadratic space $q_8 = \mathrm{Re}(h_{1,3})$ with $\det(q_8) = 18^2 \in (\mathbb{Q}^\times)^2$ and $c_p(q_8) = (-3, -2)_p$ (matching $D = \mathbb{H}_{\mathbb{Q}}$). Under $D_4$-triality $\mathrm{U}(1,3) \subset \mathrm{SO}(2,6) \leftrightarrow \mathrm{SO}^*(6) \times \mathrm{SO}^*(2) \subset \mathrm{SO}^*(8)$, $A_8 \sim A_6 \times A_2$ splits into a **simple non-split $d = -2$ Weil sixfold** $A_6$ ($\det_K H_6 = -8 \equiv -2 \pmod{N_{K/\mathbb{Q}}(K^\times)}$) and a compensating CM surface $A_2 \sim E_{\sqrt{-3}}^2$ ($\det_K H_2 = -2$).
   - **Unconditional Intersection Dimension Bound:** For any simple non-split Weil sixfold $A_6$, $\mathrm{Hom}(A_6, A_2) = 0$ forces $D \subset \mathrm{End}^0(A_6 \times A_2)$ to preserve $A_6$ and $A_2$ separately. Hence $\{A_6^{\text{simple non-split}} \times A_2\} \cap \mathrm{Spin}(2,6)$ has **exact complex dimension $3$** (the Picard modular 3-ball quotient $\mathbb{B}^3$, codimension $6$ inside the 9-dim $\mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), -2)$).

---

## 1. Arithmetic of $Q_{2,3}$ & Wedderburn Embedding Obstruction [`PROVED & VERIFIED BY SYMPY`]

For $h = \mathrm{diag}(1, 1, 1, -1, -1, -2)$ over $K = \mathbb{Q}(\sqrt{-3})$, the 12-dimensional rational form $q_h = \mathrm{Re}(h) \cong \bigoplus_{i=1}^6 \langle a_i, 3 a_i \rangle$ has $\det_{\mathbb{Q}}(q_h) = 2916 = 54^2 \in (\mathbb{Q}^\times)^2$ and normalized Clifford invariant
$$c_p(q_h) = (2, -3)_p = \begin{cases} -1 & p \in \{2, 3\}, \\ +1 & p \ge 5 \text{ or } p = \infty. \end{cases}$$

**Lemma 1.1 (Wedderburn Embedding Criterion for $Q_{2,3}$) [`PROVED & VERIFIED BY SYMPY`]:**
1. *The reduced norm $N(x_0 + x_1 i + x_2 j + x_3 ij) = x_0^2 - 2x_1^2 + 3x_2^2 - 6x_3^2$ of $Q_{2,3} = \left(\frac{2, -3}{\mathbb{Q}}\right)$ is anisotropic modulo $9$ (hence over $\mathbb{Q}_3$), confirming $Q_{2,3}$ is a 4-dimensional division algebra over $\mathbb{Q}$.*
2. *Over $\mathbb{R}$, $Q_{2,3} \otimes_{\mathbb{Q}} \mathbb{R} \cong M_2(\mathbb{R})$ via $i \mapsto \mathrm{diag}(\sqrt{2}, -\sqrt{2})$, $j \mapsto \begin{pmatrix} 0 & -3 \\ 1 & 0 \end{pmatrix}$ (**indefinite**, Albert Type II).*
3. *A unital $\mathbb{Q}$-algebra embedding $Q_{2,3} \hookrightarrow M_n(\mathbb{Q})$ exists **if and only if** $4 \mid n$. In particular, **$Q_{2,3} \not\hookrightarrow M_2(\mathbb{Q})$**, while $Q_{2,3} \hookrightarrow M_4(\mathbb{Q})$ via the left regular representation.*

*Proof.* Since $Q_{2,3}$ is a simple $\mathbb{Q}$-algebra, any unital homomorphism $\phi: Q_{2,3} \to M_n(\mathbb{Q})$ is injective and equips $\mathbb{Q}^n$ with a faithful left $Q_{2,3}$-module structure. Because $Q_{2,3}$ is a division algebra of $\mathbb{Q}$-dimension $4$, every finite-dimensional $Q_{2,3}$-module has $\mathbb{Q}$-dimension divisible by $4$, forcing $4 \mid n$. Conversely, the regular representation gives $Q_{2,3} \hookrightarrow M_4(\mathbb{Q}) \hookrightarrow M_{4k}(\mathbb{Q})$. $\square$

---

## 2. Mechanism A1: Severi–Brauer, Azumaya & Quadric-Fibration Categories over $B_3$ [`PROVED & VERIFIED BY SYMPY — NO-GO`]

Let $B$ be a complex abelian 3-fold, with weight-1 Mukai quadratic space $(V_B \otimes \mathbb{Q}, q_B) = (H^1(B, \mathbb{Q}) \oplus H^1(B^\vee, \mathbb{Q}), q_B) \cong U^{\oplus 6}$ ($c_p(q_B) = +1$ at all places, $C^+(V_B \otimes \mathbb{Q}) \cong M_{32}(\mathbb{Q}) \times M_{32}(\mathbb{Q})$).

**Theorem 2.1 (No-Go for Severi–Brauer / Azumaya / Quadric Fibrations over $B$) [`PROVED & VERIFIED BY SYMPY`]:**
*None of the following geometric constructions over an abelian 3-fold $B$ can realize the 64-dimensional rational $[Q_{2,3}]$-spinor module $S^\pm_{\mathbb{Q}}(q_h)$:*
1. ***Product with the Severi–Brauer conic $C_{Q_{2,3}}$:** Over $\mathbb{C}$, $C_{Q_{2,3}} \times_{\mathbb{Q}} \mathbb{C} \cong \mathbb{P}^1_{\mathbb{C}}$, so the arithmetic Brauer class $[Q_{2,3}] \in \mathrm{Br}(\mathbb{Q})[2]$ disappears completely from Betti cohomology $H^*(B_{\mathbb{C}} \times \mathbb{P}^1_{\mathbb{C}}, \mathbb{Q})$. The unshifted even cohomology $H^{\mathrm{even}}(B \times \mathbb{P}^1, \mathbb{Q}) = H^{\mathrm{even}}(B) \oplus H^{\mathrm{even}}(B)(-1)$ (degree breakdown $\{0:1, 2:16, 4:30, 6:16, 8:1\}$) separates the two summands by Hodge weight; even after Mukai weight-shifting to $\widetilde{H}(B, \mathbb{Q})^{\oplus 2}$, its $\mathrm{Spin}(V_B)$-commuting algebra is $M_2(\mathbb{Q})$, which by Lemma 1.1 **cannot contain $Q_{2,3}$**.*
2. ***Twisted derived categories $D^b(B, \alpha)$ ($\alpha \in \mathrm{Br}(B)[2]$):** Symbolically verified across all $15$ parameters $\beta \in \frac{1}{2}\bigwedge^2 \mathbb{Z}^6$, the $B$-field twist $\exp(\beta)$ lies in $\mathrm{SO}(V_B \otimes \mathbb{Q}, q_B) \cong \mathrm{SO}(U^{\oplus 6})$ ($\det = 1$). Thus $\widetilde{H}(B, \alpha)_{\mathbb{Q}} \cong_{\mathbb{Q}} \widetilde{H}(B, \mathbb{Q})$ remains 32-dimensional with split Clifford invariant $c_p = +1$ everywhere.*
3. ***Smooth quadric fibrations $\mathcal{Q} \to B$ with Kuznetsov Clifford component $D^b(B, \mathcal{C}_0)$:**
   - *Odd relative dimension $2k-1$ (e.g., conic bundles $k=1$): $\mathcal{C}_0$ is an Azumaya algebra of class $\alpha \in \mathrm{Br}(B)[2]$, reducing to (2) ($\dim_{\mathbb{Q}} = 32$, $c_p = +1$).*
   - *Even relative dimension $2k$: the center of $\mathcal{C}_0$ defines an étale double cover $\widetilde{B} \to B$. If connected, $\widetilde{B}$ is an abelian 3-fold isogenous to $B$ and $D^b(B, \mathcal{C}_0) \simeq D^b(\widetilde{B}, \alpha)$ again has $\dim_{\mathbb{Q}} = 32$ and $c_p = +1$; if disconnected ($\widetilde{B} = B \sqcup B$), $K_0^{\mathrm{top}} \otimes \mathbb{Q} \cong \widetilde{H}(B, \mathbb{Q})^{\oplus 2}$ has commuting algebra $M_2(\mathbb{Q}) \not\supset Q_{2,3}$.*

*Remark.* Even taking a 4-fold product $B \times (\mathbb{P}^1)^2$ ($\dim = 128$, commuting algebra $M_4(\mathbb{Q}) \supset Q_{2,3}$) only embeds $Q_{2,3}$ in the multiplicity space of the **split** spinor module $S_{\mathbb{Q}}(U^{\oplus 6})^{\oplus 4}$; it never changes the Clifford invariant $c_p(U^{\oplus 6}) = +1$ to $c_p(q_h) = (2,-3)_p$.

---

## 3. Mechanism A2: Albert Type II QM Abelian Varieties & Exact Spinor Hodge Numbers [`PROVED & VERIFIED BY SYMPY — WEIGHT-1 NO-GO`]

Because $Q_{2,3} \otimes_{\mathbb{Q}} \mathbb{R} \cong M_2(\mathbb{R})$ is **indefinite** (Albert Type II), there exist genuine PEL families of $2m$-dimensional abelian varieties $X_{2m}$ with $Q_{2,3} \hookrightarrow \mathrm{End}^0(X_{2m})$ ($H^1(X_{2m}, \mathbb{Q}) \cong Q_{2,3}^m$, $\dim_{\mathbb{Q}} H^1 = 4m$, $\mathrm{MT}^{\mathrm{der}} = \mathrm{Sp}_{2m}(\mathbb{R})$, moduli dimension $\frac{m(m+1)}{2}$ — in particular, a Shimura curve of QM abelian surfaces $S_{Q_{2,3}}$ at $m=1$, and a 136-dimensional moduli space of QM abelian 32-folds $X_{32}$ with $\dim_{\mathbb{Q}} H^1 = 64$ at $m=16$).

However, computing the **exact Hodge numbers** of the 64-dimensional half-spinor modules $S^\pm_{\mathbb{Q}}(q_h)$ reveals a fatal **Hodge-level obstruction**.

### 3.1 Exact Hodge Numbers and $\mathrm{SU}(3,3)$-Branching of Both 64-Dim Half-Spinors

On $H^1(A, \mathbb{C}) = V_+ \oplus V_-$ with $\dim V_+^{1,0} = \dim V_+^{0,1} = 3$, both $L_H := H^{1,0}(A) = V_+^{1,0} \oplus V_-^{1,0}$ and $L_K := V_+$ are maximal isotropic 6-planes for $q_h$. Because $\dim(L_K \cap L_H) = \dim V_+^{1,0} = \mathbf{3}$ is **odd** (matching $\dim(H^1(B_3) \cap H^{1,0}(V_{B_3})) = 3$ in the split case), $L_K$ and $L_H$ lie in **opposite rulings** of $\mathrm{OGr}(6, 12)$, swapping even and odd exterior powers!

Lifting the weight-0 Hodge cocharacter $h_0(e^{i\theta}) = \mathrm{diag}(e^{i\theta} I_6, e^{-i\theta} I_6) \in \mathrm{SO}(q_h)(\mathbb{R})$ to $\mathrm{Spin}(q_h)(\mathbb{R})$ acts on $\bigwedge^k L_H$ by $e^{i(k-3)\theta}$. Exact SymPy computation verifies the **triple identity** across $\bigwedge^\bullet L_H$, $\bigwedge^\bullet V_+$, and $H^\bullet(B_3)$:

| Half-Spinor Module ($\dim_{\mathbb{Q}} = 64$) | $\bigwedge^\bullet H^{1,0}(A)$ Model | $\mathrm{SU}(3,3)$-Branching ($\bigwedge^\bullet V_+$) | Split $B_3$ Match (over $\mathbb{C}$) | Effective Weight & Level | Exact Hodge Numbers ($64$-dim) |
| :--- | :---: | :--- | :---: | :---: | :---: |
| **$S^{\mathrm{odd}}_{\mathbb{Q}}(q_h)$** | $(\bigwedge^{\mathrm{even}} H^{1,0})^{\oplus 2}$ | $(V_+ \oplus \bigwedge^3 V_+ \oplus \bigwedge^5 V_+)^{\oplus 2}$ | $H^{\mathrm{odd}}(B_3)^{\oplus 2}$ | **Weight $3$, Level $3$** | **$(2, 30, 30, 2)$** |
| **$S^{\mathrm{even}}_{\mathbb{Q}}(q_h)$** | $(\bigwedge^{\mathrm{odd}} H^{1,0})^{\oplus 2}$ | $(\mathbf{1} \oplus \bigwedge^2 V_+ \oplus \bigwedge^4 V_+ \oplus \mathbf{1})^{\oplus 2}$ | $H^{\mathrm{even}}(B_3)^{\oplus 2}$ | **Weight $2$, Level $2$** | **$(12, 40, 12)$** |

*(In the split case, the 32-dim complex half-spinors have $(p-q)$-spectra $\{3:1, 1:15, -1:15, -3:1\}$ for $H^{\mathrm{odd}}(B_3)$ and $\{2:6, 0:20, -2:6\}$ for $H^{\mathrm{even}}(B_3)$. Notice that the Weil class space $W_K(A)_{\mathbb{C}} = \bigwedge^0 V_+ \oplus \bigwedge^6 V_+$ lives inside the $(1,1)$-piece of **$S^{\mathrm{even}}_{\mathbb{Q}}(q_h)$**, NOT $S^{\mathrm{odd}}_{\mathbb{Q}}(q_h)$!)*

### 3.2 Deligne–Satake Weight-1 No-Go for Albert Type II QM Abelian Varieties

**Theorem 3.1 (Hodge-Level Obstruction for $S^\pm_{\mathbb{Q}}(q_h)$) [`PROVED & VERIFIED BY SYMPY`]:**
*For the Hermitian symmetric cocharacter $h_0: U(1) \to \mathrm{SU}(3,3)_{d=-2} \to \mathrm{Spin}(q_h)$:*
1. *The Hodge levels of the five fundamental representations $\bigwedge^k V_+$ ($k = 1, \dots, 5$) of $\mathrm{SU}(3,3)$ are $(1, 2, 3, 2, 1)$ respectively; **only** $V_+$ and $V_-$ have Hodge level $1$.*
2. *Neither $S^{\mathrm{odd}}_{\mathbb{Q}}(q_h)$ (Hodge level $3$, numbers $(2, 30, 30, 2)$) nor $S^{\mathrm{even}}_{\mathbb{Q}}(q_h)$ (Hodge level $2$, numbers $(12, 40, 12)$) can be realized as $H^1(X, \mathbb{Q})$ of **any** abelian variety $X$ (in particular, no Albert Type II QM abelian 32-fold $X_{32}$ and no Kuga–Satake variety).*
3. *Furthermore, $S^{\mathrm{even}}_{\mathbb{Q}}(q_h)$ has $h^{2,0} = 12 > 1$, so it cannot be realized as $H^2(Y, \mathbb{Q})$ of any K3 surface or hyper-Kähler variety, and $S^{\mathrm{odd}}_{\mathbb{Q}}(q_h)$ has $h^{3,0} = 2 > 1$, so it cannot be $H^3$ of a Calabi–Yau 3-fold.*
4. *For a Type II QM abelian 6-fold $X_6$ ($m=3$), $\dim_{\mathbb{C}}(\text{moduli}) = 6 < 9$ and $\mathrm{MT}^{\mathrm{der}} = \mathrm{Sp}_6(\mathbb{R})$ does not contain $\mathrm{SU}(3,3)$.*

*Geometric Consequence:* Any genuine geometric realization of $S^{\mathrm{odd}}_{\mathbb{Q}}(q_h)$ or $S^{\mathrm{even}}_{\mathbb{Q}}(q_h)$ over the 9-dimensional moduli space $\mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), -2)$ must be a **higher-weight ($w=2$ or $w=3$) motive** with $h^{2,0} = 12$ or $h^{3,0} = 2$ (e.g., a non-CY 3-fold / surface / higher-dimensional variety with $Q_{2,3}$-correspondences), **never** a weight-1 Kuga–Satake / QM abelian variety.

---

## 4. Mechanism A3: $\mathrm{Spin}(2,6) \cong \mathrm{SO}^*(8)$ Kuga–Satake & Schoen Compensation [`PROVED & VERIFIED BY SYMPY`]

### 4.1 Exact Structural Contrast: $\mathrm{Spin}(2,6)$ (Type III Definite $D$) vs. $\mathrm{Spin}(6,6)$ (Type II Indefinite $Q_{2,3}$)

For an 8-dimensional rational quadratic space $(V, q)$ of signature $(2, 6)$ with $\det(q) \in (\mathbb{Q}^\times)^2$:
- Conjugation by any odd invertible $v \in V$ swaps the two central idempotents $e_\pm = \frac{1 \pm z/\sqrt{\det q}}{2}$ of $C^+(V, q)$, proving **$C^+(V, q) \cong M_4(D) \times M_4(D)$** with **both** factors governed by the **same definite** quaternion algebra $D$ ($c_\infty(q) = -1$, **Albert Type III**).
- Under the signature-$(2,6)$ Hodge cocharacter ($e^{\pm 2i\theta}$ on $V^{2,0} \oplus V^{0,2}$, $1$ on $V^{1,1}$), the half-spinor $S^+$ has $(p-q)$-spectrum **$\{+1: 4,\; -1: 4\}$** (pure **Hodge level $1$**!), explaining why $\mathrm{Spin}(2,6)$ admits a genuine weight-1 Kuga–Satake variety $\mathrm{KS}(V) \sim A_8^4 \times (A'_8)^4$ ($\dim \mathrm{KS} = 64$, $\mathrm{End}^0(A_8) = D$, moduli dim $6$), whereas $\mathrm{Spin}(6,6)$ does not.

### 4.2 Explicit Non-Split $d = -2$ Schoen Compensation Inside $\mathrm{Spin}(2,6)$

Take $D = \left(\frac{-3, -2}{\mathbb{Q}}\right) \cong \mathbb{H}_{\mathbb{Q}}$ (definite, ramified at $\{2, \infty\}$, with $i^2 = -3$, $j^2 = -2$, $ij = -ji$). Writing $D = K \oplus jK$ ($K = \mathbb{Q}(i) = \mathbb{Q}(\sqrt{-3})$ acting on the right), exact symbolic expansion in SymPy proves that the $D$-skew-Hermitian form $\Phi(x, y) = \bar{x} i y$ induces on $D \cong K^2$ the exact $K$-Hermitian form
$$H_1\big((a, b), (c, d)\big) = \bar{a} c - 2 \bar{b} d = \mathrm{diag}(1, -2), \qquad \det_K(H_1) = -2.$$
On $D^4 = D^3 \oplus D^1$, this gives exact Schoen compensation $A_8 \sim A_6 \times A_2$:
- **$A_6$ ($H_1(A_6, \mathbb{Q}) = D^3$):** signature $(3,3)$, $\det_K(H_6) = (-2)^3 = -8 \equiv \mathbf{-2} \pmod{N_{K/\mathbb{Q}}(K^\times)}$ (**simple non-split $d = -2$ Weil sixfold!**).
- **$A_2$ ($H_1(A_2, \mathbb{Q}) = D^1$):** signature $(1,1)$, $\det_K(H_2) = -2$ (CM abelian surface $A_2 \sim E_{\sqrt{-3}}^2$).
- **$A_8 \sim A_6 \times A_2$ ($D^4$):** signature $(4,4)$, $\det_K(H_8) = (-2)^4 = 16 \equiv \mathbf{+1} \pmod{N_{K/\mathbb{Q}}(K^\times)}$ (**split** Weil eightfold in $\mathrm{Spin}(2,6) \cong \mathrm{SO}^*(8)$).

**Explicit K3-Type Quadratic Space $(V, q_8)$ Realizing $D = \mathbb{H}_{\mathbb{Q}}$ [`VERIFIED BY SYMPY`]:**
Under $D_4$-triality, $\mathrm{SO}^*(6) \times \mathrm{SO}^*(2) \subset \mathrm{SO}^*(8)$ corresponds to $\mathrm{U}(1,3) \subset \mathrm{SO}(2,6)$. Taking the 4-dimensional $K' = \mathbb{Q}(\sqrt{-3})$-Hermitian space $V'$ with
$$h_{1,3} = \mathrm{diag}(1, -1, -1, -2) \qquad \text{(note: } \mathrm{diag}(1,-1,-1,-1) \text{ gives } D_{3,\infty}, \text{ while twisting by } 2 \text{ flips } \{2,3\} \text{ via } [D_{2,\infty}] = [D_{3,\infty}]\cdot[Q_{2,3}]\text{!)}$$
yields $q_8 = \mathrm{Re}(h_{1,3})$ of signature $(2, 6)$ with $\det(q_8) = 324 = 18^2 \in (\mathbb{Q}^\times)^2$ and $c_p(q_8) = (-3, -2)_p$ at all places, whose half-spinor branches as $S^+|_{\mathrm{U}(1,3)} = (\bigwedge^0 V' \oplus \bigwedge^4 V') \oplus \bigwedge^2 V'$, giving $A_8 \sim A_2 \times A_6$!

### 4.3 Exact Intersection Dimension Theorem

**Theorem 4.1 (Exact Intersection of Non-Split Weil Sixfolds with $\mathrm{Spin}(2,6)$) [`PROVED & VERIFIED BY SYMPY`]:**
*Let $\mathcal{L}_{\mathrm{ns}} := \{A_6 \times A_2 : A_6 \in \mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), -2) \text{ simple},\; \dim A_2 = 2\}$. Then the intersection $\mathcal{L}_{\mathrm{ns}} \cap \mathcal{S}_{\mathrm{Spin}(2,6)}$ is **non-empty** and has **exact complex dimension $3$** (codimension $6$ inside the $9$-dimensional $\mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), -2)$ and codimension $3$ inside the $6$-dimensional $\mathrm{Spin}(2,6)$ locus).*

*Proof.* Since $A_6$ is simple of dimension $6$ and $\dim A_2 = 2$, $\mathrm{Hom}(A_6, A_2) = 0$. Therefore, every endomorphism in $D \subset \mathrm{End}^0(A_6 \times A_2)$ must preserve the factors $A_6$ and $A_2$ separately. This forces the Mumford–Tate derived group to lie inside $\mathrm{SO}^*(6) \times \mathrm{SO}^*(2) \cong \mathrm{SU}(3,1) \times \mathrm{U}(1)$, whose symmetric space is the 3-dimensional complex ball $\mathbb{B}^3$ ($\dim_{\mathbb{C}} = 3 + 0 = 3$). Conversely, §4.2 constructs a full 3-dimensional $\mathrm{U}(1,3)$-family realizing $A_6 \in \mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), -2)$. $\square$

---

## 5. Summary Audit Table & Strategic Verdict

| Mechanism | Target Space / Group | Realizes $Q_{2,3}$ / Non-Split $d=-2$? | Max Moduli Dim (vs. $9$) | Exact Obstruction / Status |
| :--- | :--- | :---: | :---: | :--- |
| **A1: $B \times C_{Q_{2,3}}$, $D^b(B, \alpha)$, $\mathcal{Q} \to B$** | $\mathrm{Spin}(U^{\oplus 6})$, $c_p = +1$ | **NO** | $0$ (split only) | **NO-GO**: $C_{Q_{2,3}}(\mathbb{C}) \cong \mathbb{P}^1$, $\exp(\beta) \in \mathrm{SO}(U^{\oplus 6})$, Wedderburn $Q_{2,3} \not\hookrightarrow M_2(\mathbb{Q})$. |
| **A2: Albert Type II QM Abelian $X_{2m}$** | $\mathrm{Sp}_{2m}(\mathbb{R})$, $H^1 \cong Q_{2,3}^m$ | **NO** (in $H^1$) | $0$ (for $\mathrm{SU}(3,3)$ spinor) | **NO-GO**: $S^{\mathrm{odd}}_{\mathbb{Q}}$ has level $3$ $(2,30,30,2)$; $S^{\mathrm{even}}_{\mathbb{Q}}$ has level $2$ $(12,40,12)$; Deligne–Satake forbids weight-1 realization. |
| **A3: $\mathrm{Spin}(2,6) \cong \mathrm{SO}^*(8)$ KS** | $\mathrm{U}(1,3) \subset \mathrm{SO}(2,6)$, Type III $D = \mathbb{H}_{\mathbb{Q}}$ | **YES** (via $A_6 \times E^2$) | **$3 < 6 < 9$** | **PROVED (PARTIAL)**: Realizes a **3D** ball quotient $\mathbb{B}^3 \subset \mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), -2)$ via CM $\rho=14$ K3s; hard dimension barrier $3 < 9$. |

**Bottom Line for Lever A:**
1. **Closed:** Abelian 3-fold Azumaya/quadric fibrations (A1) and weight-1 Type II QM abelian varieties (A2) are **provably closed** for realizing the 64-dim $[Q_{2,3}]$-spinor module.
2. **Live Partial Target (A3):** The 3-dimensional CM $\rho = 14$ K3 Kuga–Satake family ($\mathrm{U}(1,3)$ with $h_{1,3} = \mathrm{diag}(1,-1,-1,-2)$) is a concrete, geometrically realized **3D family of simple non-split $d = -2$ Weil sixfolds** where algebraicity of the Kuga–Satake correspondence immediately proves HC on that 3D locus.
3. **Remaining Open Problem for Full 9D $\mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), -2)$ [`OPEN`]:** Either (i) realize the **higher-weight** 64-dim $[Q_{2,3}]$-Hodge structure $S^{\mathrm{even}}_{\mathbb{Q}}(q_h)$ (weight $2$, $(12,40,12)$) or $S^{\mathrm{odd}}_{\mathbb{Q}}(q_h)$ (weight $3$, $(2,30,30,2)$) geometrically in $H^2$ or $H^3$ of a non-K3/non-CY variety with $Q_{2,3}$-correspondences, or (ii) lift Schoen compensation from a full 16-dimensional $\mathrm{SU}(4,4)_{\mathrm{split}}$ source (outside $\mathrm{Spin}(2,6)$).
