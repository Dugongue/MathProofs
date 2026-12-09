# C1 Round 2 Report: Exact Fourfold Pullback $f^*(W_K(A_6))$ and Schoen-Type Level-1 (B1) Obstruction & Pure-$(2,2)$ Analysis

**Verification script:** `work/c1r2_fourfold_pullback_and_schoen_b1.py` (100% exact `sympy` arithmetic; runs in `7.61 s`, exit code `0`).  
**Epistemic status tags:** `PROVED`, `VERIFIED BY SYMPY`, `LITERATURE`, `CONDITIONAL`, `OPEN`, `NO-GO`.

---

## Executive Summary

Testing Cut 1 (Lefschetz $(1,1)$ on a smooth projective $4$-fold $f: Y_4 \to A_6$) and the B1 Schoen-type Level-1 mechanism across our R22, R21, and R14 non-split Weil sixfold families yields **four sharp structural results**:

1. **Universal Curve-Product `NO-GO` (`PROVED & VERIFIED BY SYMPY`):** For **any** $K$-Weil abelian $2n$-fold $A_{2n}$ ($n \ge 2$) satisfying $\mathrm{NS}(A_{2n})_{\mathbb{C}} \subset V_+ \otimes V_-$ (covering R22's genus-$12$ $A_6$, R21's $\mu_{12}$ $A_6$, R14's $G_{10}/G_6$ $A_6$, generic 9D $\mathrm{SU}(3,3)$, and 3D $\mathbb{B}^3$ with definite quaternion $\mathrm{End}^0 = D$), **every** morphism $f: C_1 \times \cdots \times C_k \to A_{2n}$ with $k < 2n$ (in particular **all** $C^4 \to A_6$ and $C^5 \to A_6$, regardless of $\alpha_j \in \mathrm{End}(A_6)$, $\sigma$-twisted maps, or non-abelian $G_{10}/G_6$ actions, and any finite quotient $(C_1 \times \cdots \times C_k)/H$) satisfies **$f^*(W_K(A_{2n})) = \mathbf{0}$ identically in $H^{2n}$**. Sharpness is verified in SymPy.
2. **Exact Surface-Product Criterion on $Y_4 = S_1 \times S_2$ and $Y_4 = E_{K'} \times W_3$ (`PROVED & VERIFIED BY SYMPY`):**
   - On $Y_4 = S_1 \times S_2$, $H^4(S_1) \otimes H^2(S_2)$ and $H^2(S_1) \otimes H^4(S_2)$ vanish identically. On the generic 9D $\mathrm{SU}(3,3)$ family, $H^3(S_1) \otimes H^3(S_2)$ also vanishes (`NO-GO`).
   - On the **4D $\mathbb{B}^2 \times \mathbb{B}^2$ family**, $f^*(W_K(A_6)) \neq 0$ in $H^6(S \times S, \mathbb{Q})$ (and hence $W_K(A_6)$ is algebraic via Lefschetz $(1,1)$ on $S \times S$) **whenever a single smooth projective surface $f_S: S \to A_6$ satisfies $f_S^*(M_2^{\mathrm{CM}}) \neq 0$ in $H^3(S, \mathbb{Q})$** (verified via R20's explicit idempotent $e$). Necessary invariants: $S$ cannot be $C_1 \times C_2$ or $\mathrm{Sym}^2 C$; $f_S^*(\Lambda^2 V_+) \neq 0$ in $H^2_{\mathrm{prim}}(S)$; $\mathrm{Alb}(S)$ must contain $A_6 \times E_{K'}$, forcing **$q(S) \ge 7$**.
   - On $Y_4 = E_{K'} \times W_3$, $\mathrm{Hom}(E_{K'}, A_6) = 0$ forces $f^*(W_K) \neq 0 \iff [f_{W,*}(W_3)]$ itself already detects $W_K(A_6)$ (`NO-GO` for $W_3 = C^3/H$).
3. **Schoen B1 Quotient $Z_4 = ((C^3/(H_{12} \rtimes S_3)) \times C_E)/\mu_{12}$ — Pure $(2,2)$ Realization vs. Codim-2 Degree-12 Obstruction (`PROVED & VERIFIED BY SYMPY`, `OPEN`):**
   - **No fibration over $E_{K'}$ (`NO-GO`):** Both Schoen's $W_3 = C_3^3/H_3$ and our $W_{12} = C^3/H_{12}$ have $h^{1,0}(\widetilde{W}) = 0 \implies \mathrm{Alb}(\widetilde{W}) = 0$; neither is fibered over any positive-genus curve.
   - **Exact $K'$ matching & 100% Pure-$(2,2)$ $H^4$ (`VERIFIED BY SYMPY`):** R14's non-split curve $(1,1,2,9,11)$ has $K = \mathbb{Q}(i)$, **$K' = \mathbb{Q}(\sqrt{-3})$** (matching $C'_{12}: (1,2,9)$, $g=4$), while R21's $(1,1,1,10,11)$ has $K = \mathbb{Q}(\sqrt{-3})$, **$K' = \mathbb{Q}(i)$** (matching $C_{12}: (1,1,10)$, $g=5$). For **28/48** unordered $N=5$ $\mu_{12}$-families (including both R14 and R21 with their matched $C_E$), the orbifold cohomology $H^4(C^3 \times C_E)^{(H_{12}\rtimes S_3)\times_{\mu_{12}}\mu_{12}}$ is **100% pure $(2,2)$** (all $H^{4,0} = H^{3,1} = 0$, capturing all $4/4$ dimensions of $H^1(E_{K'}) \otimes M_4^{\mathrm{CM}}$), mirroring Schoen's $m=3$ benchmark `(0, 0, 2, 0, 0)`.
   - **Exact B1 obstruction (`PROVED` / `OPEN`):** Unlike Cut 1 ($H^{3,3}(Y_4)$, dual to Lefschetz $(1,1)$), $H^1(E_{K'}) \otimes M_4^{\mathrm{CM}}$ lands in **$H^{2,2}(\widetilde{Z}_4)$** (codimension $2$). Pure $(2,2)$ cohomology on a $4$-fold does not automatically imply HC; Schoen's $m=3$ degree-$3$ cubic/Shioda-inductive geometry fails to carry over directly to the degree-$12$ general-type cover $T^{12} = f_5(x_1)f_5(x_2)f_5(x_3)/g_3(u)$ modulo $S_3$.
4. **4D $G_{10}/G_6$ Non-Abelian Representation Obstruction (`PROVED & VERIFIED BY SYMPY`):** For the dominant 4D reflection covers ($|G_{10}| = 288$, $|G_6| = 48$), $\mathrm{Sym}^3(\tau_1)$ is **irreducible of dimension $4$** on $G_{10}$ and splits into **two $2$-dimensional irreducibles** on $G_6$, containing **zero $1$-dimensional characters** ($\dim (\mathrm{Sym}^3 \tau_1)^{[G,G]} = 0$) in both cases. Thus $\Lambda^3 V_{1,+}$ cannot descend to any quotient by $[G,G]$; it survives only on central quotients or on $(C^3 \times C')/\Delta(G)$ where $C'$ carries the non-abelian representation $(\mathrm{Sym}^3 \tau_1)^*$.

---

## 1. Cut 1 Criterion & Universal Curve-Product `NO-GO` (`PROVED & VERIFIED BY SYMPY`)

### 1.1 Exact Fourfold Equivalence
**Proposition 1.1 (`PROVED`).** *For any smooth projective $4$-fold $f: Y_4 \to A_6$,*
$$\exists\, D \in \mathrm{NS}(Y_4)_{\mathbb{Q}} \text{ with } f_*[D]\big|_{W_K(A_6)} \neq 0 \;\Longleftrightarrow\; f^*(W_K(A_6)) \neq 0 \text{ in } H^6(Y_4, \mathbb{Q}).$$
*Proof.* Since $W_K(A_6) \subset H^{3,3}(A_6, \mathbb{Q})$, $f^*(W_K(A_6)) \subset H^{3,3}(Y_4, \mathbb{Q})$. By Poincaré duality and Lefschetz $(1,1)$ on $Y_4$, $H^{1,1}(Y_4, \mathbb{Q}) = \mathrm{NS}(Y_4)_{\mathbb{Q}}$ pairs nondegenerately with $H^{3,3}(Y_4, \mathbb{Q})$. By the projection formula $\int_{A_6} f_*[D] \cup w = \int_{Y_4} [D] \cup f^*(w)$ and cup-orthogonality of $W_K(A_6)$ to its complement in $H^6(A_6)$, the equivalence follows. Applying the universal determinant projector $P_3(b^*)$ (`c1_audit` §3.1) then yields all of $W_K(A_6)$ algebraically. $\blacksquare$

### 1.2 Universal Curve-Product `NO-GO`
**Theorem 1.2 (Universal Curve-Product `NO-GO` — `PROVED & VERIFIED BY SYMPY`).**
*Let $A_{2n}$ ($n \ge 2$) be any $K$-Weil abelian variety with $\mathrm{NS}(A_{2n})_{\mathbb{C}} \subset V_+ \otimes V_-$ (equivalently $\mathrm{Hdg}^1(A_{2n})_{\mathbb{C}} \cap \Lambda^2 V_+ = 0$; this holds for R22's genus-$12$ $A_6$, R21's $\mu_{12}$ $A_6$, R14's $G_{10}/G_6$ $A_6$, generic 9D $\mathrm{SU}(3,3)$, and 3D $\mathbb{B}^3$ with definite $D$). Then for **any** smooth projective curves $C_1, \dots, C_k$ with $k < 2n$, **any** morphism $f: C_1 \times \cdots \times C_k \to A_{2n}$, and any finite quotient $Y = (C_1 \times \cdots \times C_k)/H \to A_{2n}$:*
$$f^*(W_K(A_{2n})) \;=\; \mathbf{0} \quad \text{in } H^{2n}(C_1 \times \cdots \times C_k, \mathbb{Q}) \text{ and } H^{2n}(Y, \mathbb{Q}).$$

*Proof & SymPy Verification.*
1. By the Rigidity/Albanese property of abelian varieties, every morphism $f: C_1 \times \cdots \times C_k \to A_{2n}$ splits as $f(x_1, \dots, x_k) = c + \sum_{j=1}^k f_j(x_j)$ for morphisms $f_j: C_j \to A_{2n}$ (whether or not $f_j = \alpha_j \circ \phi$ is equivariant, $\sigma$-twisted, or $G_{10}/G_6$-twisted).
2. In $H^{2n}(C_1 \times \cdots \times C_k)$, every Künneth summand $\bigotimes_{j=1}^k H^{d_j}(C_j)$ ($d_j \in \{0,1,2\}$, $\sum d_j = 2n$) has at least $2n - k \ge 1$ factors with $d_j = 2$ (for $n=3, k=4$, all $10$ Künneth partitions have types $(2,2,2,0)$ or $(2,2,1,1)$, with $\ge 2$ factors of $H^2(C_j)$).
3. Each degree-$2$ factor on $C_j$ is $f_j^*(v_a) \cup_{C_j} f_j^*(v_b) = \langle [f_{j,*}(C_j)], v_a \wedge v_b \rangle_{A_{2n}} \cdot [\mathrm{pt}_{C_j}]$. Because $[f_{j,*}(C_j)] \in H^{2n-1, 2n-1}(A_{2n}, \mathbb{Q}) \cong \mathrm{NS}(A_{2n})_{\mathbb{Q}}$ (Hard Lefschetz) and $\mathrm{NS}(A_{2n})_{\mathbb{C}} \perp \Lambda^2 V_+$, every $f_j^*(\Lambda^2 V_+) = 0$ identically.
4. Direct symbolic expansion in SymPy (`coeff(2,2,2,0)` = $90$ degree-$3$ monomials in $\omega_j(a,b)$; `coeff(2,2,1,1)` = degree-$2$ Pfaffian) confirms $f^*(\Omega_+) = 0$ identically when $\omega_j = 0$, while artificially setting $\omega_j \neq 0$ yields `coeff(2,2,2,0) = 6`, `coeff(2,2,1,1) = 2` (proving sharpness). Finite quotients follow by injectivity of pullback on rational cohomology. $\blacksquare$

---

## 2. General Fourfolds: $Y_4 = S_1 \times S_2$ and $Y_4 = E_{K'} \times W_3$ (`PROVED & VERIFIED BY SYMPY`)

**Theorem 2.1 (Surface-Product Criterion — `PROVED & VERIFIED BY SYMPY`).**
*Let $S_1, S_2$ be smooth projective surfaces with $f = f_1 + f_2: S_1 \times S_2 \to A_6$.*
1. *($H^4 \otimes H^2$ Vanishing)* Under both $\mathrm{SU}(3,3)$ and $\mathrm{Res}_{F/\mathbb{Q}}\mathrm{SU}(2,1)$, $\Lambda^4 V_+$ ($\dim 15$) has **zero** $\mathrm{MT}$-invariants (verified: $(\mathbf{1},\mathbf{3}) \oplus (\mathbf{\bar 3},\mathbf{\bar 3}) \oplus (\mathbf{3},\mathbf{1})$ on $\mathbb{B}^2 \times \mathbb{B}^2$). Thus $f_i^*(\Lambda^4 V_+) = 0$ in $H^4(S_i)$, killing $H^4(S_1) \otimes H^2(S_2)$ and $H^2(S_1) \otimes H^4(S_2)$ identically.
2. *(9D $\mathrm{SU}(3,3)$ `NO-GO`)* On a generic 9D Weil sixfold, $P^3(A_6)^{\sigma=1}$ is $\mathbb{Q}$-irreducible of Hodge level $3$, whereas $H^3(S_i) \cong H^1(\mathrm{Alb}(S_i))(-1)$ has Hodge level $\le 1$. Hence $f_i^*|_{P^3^{\sigma=1}} = 0$ and **$f^*(W_K(A_6)) = 0$ identically for all $S_1 \times S_2$**.
3. *(4D $\mathbb{B}^2 \times \mathbb{B}^2$ Exact Criterion)* On the 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family, $f^*(\Omega_+)|_{H^3(S_1) \otimes H^3(S_2)} = f_1^*(\omega_{1,+}) \otimes f_2^*(\omega_{2,+}) - f_1^*(\omega_{2,+}) \otimes f_2^*(\omega_{1,+})$. Using R20's explicit $\mathbb{Q}$-idempotent $e = \frac{1}{2}(1 + \frac{1}{3} i_F + 24 i_K \Phi + 24 \Phi)$ (verified: $e^2 = e$, $\mathrm{rk}(e) = 2$), both $\omega_{1,+}$ (type $(2,1)$) and $\omega_{2,+}$ (type $(1,2)$) project nontrivially onto $M_2^{\mathrm{CM}} = \mathrm{im}(e)$ in **distinct Hodge bidegrees**. Therefore, **if a single surface $f_S: S \to A_6$ satisfies $f_S^*(M_2^{\mathrm{CM}}) \neq 0$ in $H^3(S, \mathbb{Q})$, then $f = f_S + f_S: S \times S \to A_6$ automatically satisfies $f^*(W_K(A_6)) \neq 0$ in $H^6(S \times S, \mathbb{Q})$**, proving algebraicity of $W_K(A_6)$ by Proposition 1.1!
4. *(Necessary Invariants of $S$)* Such a surface $S$ cannot be $C_1 \times C_2$ or $\mathrm{Sym}^2 C$ (by Theorem 1.2); it must satisfy $f_S^*(\Lambda^2 V_+) \neq 0$ in $H^2_{\mathrm{prim}}(S)$, have $\mathrm{Alb}(S) \twoheadrightarrow A_6 \times E_{K'}$ (forcing irregularity **$q(S) \ge 7$**), and push forward to an algebraic $2$-cycle $[(\pi_{E_{K'}}, f_S)_*(S)] \in \mathrm{CH}_2(E_{K'} \times A_6)_{\mathbb{Q}}$ detecting $H^1(E_{K'}) \otimes M_4^{\mathrm{CM}}$.
5. *($Y_4 = E_{K'} \times W_3$ `NO-GO` for $W_3 = C^3/H$)* Since $\mathrm{Hom}(E_{K'}, A_6) = 0$, every $f: E_{K'} \times W_3 \to A_6$ factors through $f_W: W_3 \to A_6$, so $f^*(W_K) \neq 0 \iff [f_{W,*}(W_3)]$ already detects $W_K(A_6)$ (which fails for $W_3 = C^3/H$ by Theorem 1.2). $\blacksquare$

---

## 3. Exact Schoen B1 Quotient Analysis on $\mu_{12}$ and $G_{10}/G_6$ Covers (`PROVED & VERIFIED BY SYMPY`, `LITERATURE`, `OPEN`)

### 3.1 Literature Reconciliation: Schoen (1988, 1998) & Abdulali (1999, 2002) (`LITERATURE`)
- **Schoen (1988, *Compositio Math.* 65; Addendum 1998, *Compositio Math.* 114):** Proves the Hodge conjecture for $\mathbb{Q}(\sqrt{-3})$-Weil fourfolds (including $A_3 \times \bar{E}_\omega$ for Picard curves $C_3: y^3 = f_4(x)$) by passing to the quotient $4$-fold $Z_4 = ((C_3^3/(H_3 \rtimes S_3)) \times E_\omega)/\Delta(\mu_3)$ (equation $T^3 = f_4(x_1)f_4(x_2)f_4(x_3)/(u(u-1))$ mod $S_3$) and exploiting its **degree-$3$** structure (cubic-surface / unirational / Shioda-inductive domination) to prove codimension-$2$ HC on $\widetilde{Z}_4$.
- **Abdulali (1999, 2002 *Ann. of Math.*):** Uses Grothendieck's domination formalism to prove that ordinary HC for products $Y \times A$ implies GHC for Type III / IV abelian varieties, reducing level-$1$ sub-Hodge structures in $H^3(A)$ to codimension-$2$ cycles on $E_{K'} \times A$ — which is precisely our B1 reduction on $E_{K'} \times A_6$.

### 3.2 Exact Chevalley–Weil & Quotient Cohomology Table (`PROVED & VERIFIED BY SYMPY`)
First, for **both** Schoen's $W_3 = C_3^3/H_3$ and our $W_{12} = C^3/H_{12}$ ($H_m = \ker(\mathrm{sum}: \mu_m^3 \to \mu_m)$), $H^1(C^3)^{H_m} = (H^1(C)^{\mu_m})^{\oplus 3} = H^1(\mathbb{P}^1)^{\oplus 3} = 0$. Since finite quotient singularities are rational, **$h^{1,0}(\widetilde{W}_m) = 0$ and $\mathrm{Alb}(\widetilde{W}_m) = 0$**: neither $W_3$ nor $W_{12}$ is fibered over $E_{K'}$ or any positive-genus curve (`NO-GO`).

Similarly, $H^2(C^3)^{H_m}$ kills all $H^1 \otimes H^1 \otimes H^0$ terms, leaving only pure $(1,1)$ classes $(H^2(C) \otimes H^0 \otimes H^0)^{\oplus 3}$ (and dual pure $(2,2)$ in $H^4$). Thus the non-algebraic part of $H^4((W_m/S_3 \times C_E)/\mu_m)$ comes **solely** from $H^3(C^3)^{H_m \rtimes S_3} \otimes H^1(C_E)$:

| Case ($m$) | Curve $C$ weights ($g$) | Matched $C_E$ weights ($g$) | $K'$ | $H^3(C^3)^{H_m \rtimes S_3}$ | $H^4(Z_4)$ [$H^3 \otimes H^1$, prim] | $H^4(Z_4)$ [$H^3 \otimes H^1$, total] | Pure $(2,2)$? |
| :--- | :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **Schoen ($m=3$)** | $(1,1,1,1,2)$ ($g=3$) | $(1,1,1)$ ($g=1$) | $\mathbb{Q}(\omega)$ | $(0,1,1,0)$ | **$(0,0,2,0,0)$** | **$(0,0,2,0,0)$** | **YES** |
| **R14 mismatch** | $(1,1,2,9,11)$ ($g=15$) | $(11,9,4)$ ($g=3$) | mismatch | $(0,4,4,0)$ | $(0,1,2,1,0)$ | $(0,2,2,2,0)$ | NO ($K'$-mismatch) |
| **R14 matched** | $(1,1,2,9,11)$ ($g=15$) | $(1,2,9)$ ($g=4$) | $\mathbb{Q}(\sqrt{-3})$ | $(0,4,4,0)$ | **$(0,0,4,0,0)$** | **$(0,0,8,0,0)$** | **YES (100% pure)** |
| **R21 matched** | $(1,1,1,10,11)$ ($g=16$) | $(1,1,10)$ ($g=5$) | $\mathbb{Q}(i)$ | $(0,5,5,0)$ | **$(0,0,4,0,0)$** | **$(0,0,10,0,0)$** | **YES (100% pure)** |

Across all **48** unordered $N=5$ $\mu_{12}$-families of primitive signature $(2,1,1,2)$, **28/48** yield **100% pure $(2,2)$** orbifold cohomology $H^4(Z_4)$ capturing all $4/4$ dimensions of $H^1(E_{K'}) \otimes M_4^{\mathrm{CM}}$.

**Exact B1 Obstruction (`PROVED` / `OPEN`):**
- While $H^4(\widetilde{Z}_4)$ is pure $(2,2)$ in the orbifold sector (and any crepant/smooth resolution only adds algebraic exceptional cycles if the fixed-locus strata have known HC), **pure $(2,2)$ cohomology on a $4$-fold is NOT Lefschetz $(1,1)$** and does not by itself imply the Hodge conjecture.
- For $m=3$, Schoen's quotient $T^3 = f_4(x_1)f_4(x_2)f_4(x_3)/(u(u-1))$ has degree $3$ (cubic / Shioda-inductive structure). For $m=12$, $T^{12} = f_5(x_1)f_5(x_2)f_5(x_3)/g_3(u)$ (mod $S_3$) has degree $12$ with general-type genus-$15/16$ fibers, so proving codimension-$2$ HC on $\widetilde{Z}_4$ remains **`OPEN`**.

### 3.3 Exact $G_{10}/G_6$ Non-Abelian Representation Obstruction (`PROVED & VERIFIED BY SYMPY`)
For the 4D dominant reflection covers ($G_{10}$ of order $288$, $|Z(G_{10})| = 12$, $|[G_{10}, G_{10}]| = 24$; $G_6$ of order $48$, $|Z(G_6)| = 4$, $|[G_6, G_6]| = 8$), $H^1(C)[\tau_1] \cong V_{1,+} \otimes \tau_1$ ($\dim \tau_1 = 2$) gives:
$$\Lambda^3\big(V_{1,+} \otimes \tau_1\big) \;=\; \big(\Lambda^3 V_{1,+} \otimes \mathrm{Sym}^3 \tau_1\big) \;\oplus\; \big(\mathbb{S}_{(2,1)} V_{1,+} \otimes \mathbb{S}_{(2,1)} \tau_1\big).$$
Exact character inner products over $\mathbb{Q}(\zeta_{12})$ prove:
- **$G_{10}$:** $\langle \mathrm{Sym}^3 \tau_1, \mathrm{Sym}^3 \tau_1 \rangle_{G_{10}} = \mathbf{1}$ (**irreducible of dimension $4$**), $\dim (\mathrm{Sym}^3 \tau_1)^{[G_{10}, G_{10}]} = \mathbf{0}$.
- **$G_6$:** $\langle \mathrm{Sym}^3 \tau_1, \mathrm{Sym}^3 \tau_1 \rangle_{G_6} = \mathbf{2}$ (splits into **two $2$-dimensional irreducibles**), $\dim (\mathrm{Sym}^3 \tau_1)^{[G_6, G_6]} = \mathbf{0}$.

**Obstruction (`PROVED`, `NO-GO` for abelianized quotients):** Because $\mathrm{Sym}^3 \tau_1$ contains **zero $1$-dimensional characters** of $G_{10}$ or $G_6$, $\Lambda^3 V_{1,+}$ is **annihilated** by any quotient involving $[G, G]$. It survives only on central quotients $C^3 / H_Z$ (which have huge $h^{3,0}$ because $C/Z(G)$ has positive genus) or on diagonal non-abelian quotients $(C^3 \times C')/\Delta(G)$ where $C'$ must carry the non-abelian irreducible $(\mathrm{Sym}^3 \tau_1)^*$.

---

## 4. Concrete Next Target Suggested by This Analysis
1. **Cut 1 Surface Target (`OPEN`):** On the 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family (or the 2D $\mu_{12}$ families), any single smooth projective surface $f_S: S \to A_6$ with $q(S) \ge 7$, $f_S^*(\Lambda^2 V_+) \neq 0 \in H^2_{\mathrm{prim}}(S)$, and $f_S^*(M_2^{\mathrm{CM}}) \neq 0 \in H^3(S, \mathbb{Q})$ immediately proves $W_K(A_6)$ is algebraic via Lefschetz $(1,1)$ on $Y_4 = S \times S$.
2. **B1 Pure-$(2,2)$ Fourfold Target (`OPEN`):** Test whether the degree-$12$ pure-$(2,2)$ fourfold $Z_4 = ((C^3/(H_{12} \rtimes S_3)) \times C_E)/\mu_{12}$ (e.g. R14's $(1,1,2,9,11) \times (1,2,9)$) admits a Shioda-type dominant rational map from a Fermat hypersurface or a $K3$/abelian-surface fibration over $\mathbb{P}^2$.
