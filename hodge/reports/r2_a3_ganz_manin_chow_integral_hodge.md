# Round 2 — Slot 3 Report: Ganz / Manin Bilinear & $R$-Equivalence Crossover into Integral Hodge, Decomposable Cycles, and Chow Groups

**Role:** Slot 3 (Round 2 — Ganz / Manin Decidability Crossover)  
**Context:** Follows Round 1 (`reports/MASTER_SYNTHESIS.md`, `reports/agent4_logic_obstructions.md`, `reports/agent1_literature_audit.md`).  
**Epistemic Rule:** Because the Hexagon preprints (`2612.00484v2`, `2612.00539v1`, `2612.00619v1`) are unrefereed AI prose without Lean verification, **zero results from them are used as black boxes**. Every theorem marked **PROVED** below is proved from scratch in this document using standard mathematics (MRDP, Grunewald–Segal, Wall, Roitman, Hilbert/Chow schemes).

---

## Executive Summary of Verdicts

1. **PROVED & VERIFIED BY SYMPY — Universal Manin-Style Bilinear Encoding into $H^*((\mathbb{P}^2)^m, \mathbb{Z})$:** Using a 3-line $(p,q)$-symmetrization gadget, **every** integer bilinear system (and hence a universal Diophantine equation / H10) embeds with zero spurious solutions into the symmetric cup product $\cup: H^2((\mathbb{P}^2)^m, \mathbb{Z}) \times H^2((\mathbb{P}^2)^m, \mathbb{Z}) \to H^4((\mathbb{P}^2)^m, \mathbb{Z})$ paired with fixed integral algebraic 2-cycles $S_1, \dots, S_c \in \mathrm{CH}_2((\mathbb{P}^2)^m)$. Explicitly verified in SymPy (`work/r2_bilinear_cup_encoding.py`) on the cubic Mordell family $y^2 - x^3 = e$ inside $(\mathbb{P}^2)^{10}$ with $17$ algebraic 2-cycles.
2. **NO-GO / PROVED DECIDABILITY — Exact $k$-Decomposable Cycles on $(\mathbb{P}^2)^m$:** On $X = (\mathbb{P}^2)^m$ (or any product of $\mathbb{P}^{n_i}$ with $n_i \ge 2$), the **unprojected** equation $\alpha = \sum_{s=1}^k D_s \cdot E_s$ in $H^4(X, \mathbb{Z})$ is **DECIDABLE** for every fixed $m, k$ — elementary for $k=1$ (factoring $a_i = x_i y_i$), and decidable for all $k \ge 1$ via Grunewald–Segal (1981) quadratic-form representation by the hyperbolic form $H_k$. Undecidability requires **relations in $H^4$** (quotienting $\mathrm{Sym}^2 H^2$).
3. **PROVED (Smooth 6-Manifolds) & OPEN (Smooth Projective Threefolds):** Lifting via $F(X,W) = \sum_r W_r (X^T M_r X)$ proves that **exact** $D_1 \cup D_2 = \alpha$ in $H^4(M^6, \mathbb{Z})$ is $\Sigma^0_1$-complete on a single fixed smooth closed 6-manifold $M^6$ (via Wall 1966). Realizing the same cubic form (with a Lorentzian ample direction) on a **smooth projective threefold** $X^3/\mathbb{Q}$ is **OPEN**.
4. **PROVED — The Structural Chasm (Rank-1 Integral vs. Unbounded Rational):** On our Mordell encoding in $(\mathbb{P}^2)^{10}$, the unsolvable instance $e = 7$ ($y^2 - x^3 = 7$ has no integer solutions) has **no** rank-1 solution $D_1 \cdot D_2$, yet is hit by an explicit **rank-2** sum $D_1 \cdot D_2 + (6h_4) \cdot h_8$ (and the unbounded span map $\Pi: H^4 \to \mathbb{Z}^{17}$ has Smith Normal Form $I_{17}$, collapsing $\Sigma^0_1$-completeness to $\mathrm{P}$).
5. **PROVED — The Bloch–Beilinson Barrier for $\mathrm{CH}_0(X_{\mathbb{C}})$ on $\overline{\mathbb{Q}}$-Points:** Parallel to Round 1's Post–Hodge Barrier for rational cohomology, we prove that **under the Bloch–Beilinson Conjecture over $\overline{\mathbb{Q}}$**, deciding $[p] - [q] = 0$ in $\mathrm{CH}_0(X_{\mathbb{C}})$ for $p, q \in X(\overline{\mathbb{Q}})$ collapses to $\mathrm{alb}_X(p) = \mathrm{alb}_X(q)$ in $\mathrm{Alb}(X)(\overline{\mathbb{Q}})$ and is **DECIDABLE in $\mathrm{P}$**. Thus Ganz-style $R$-equivalence undecidability (`2612.00539v1`) **cannot** transfer to $\mathrm{CH}_0(X_{\mathbb{C}})$ on $\overline{\mathbb{Q}}$-points without refuting Bloch–Beilinson!

---

## 1. Self-Contained Crossover: Manin Bilinear Systems $\to$ Integral Cup-Product Rings

### 1.1 From H10 to Asymmetric and Symmetric Integer Bilinear Systems

**Lemma 1.1 (Diophantine $\to$ Asymmetric Bilinear Reduction) [PROVED].**  
*Every Diophantine equation $P(e, z_1, \dots, z_\nu) = 0$ over $\mathbb{Z}$ (with integer parameter $e$) is equivalent to a fixed asymmetric integer bilinear system*
$$u^T A_k v = \gamma_k(e) \qquad (k = 1, \dots, c_0), \qquad u \in \mathbb{Z}^a,\; v \in \mathbb{Z}^b,$$
*where the matrices $A_k \in \mathbb{Z}^{a \times b}$ are independent of $e$, and $e$ appears only in the target vector $\gamma(e) \in \mathbb{Z}^{c_0}$.*

*Proof.* By introducing auxiliary variables for subexpressions (Tseitin / Skolem degree reduction), $P(e, z_1, \dots, z_\nu) = 0$ is equivalent to a system of quadratic and linear equations in $z_0, z_1, \dots, z_N \in \mathbb{Z}$ of the form $z_0 = 1$, $z_1 = e$, $z_r = z_i + z_j$, $z_r = z_i z_j$, and $z_N = 0$. Set $a = b = N + 1$ and impose:
1. $u_0 v_0 = 1$ (forcing $u_0 = v_0 = \varepsilon \in \{\pm 1\}$; simultaneous sign flip $(u, v) \mapsto (-u, -v)$ normalizes $u_0 = v_0 = 1$);
2. $u_i v_0 - u_0 v_i = 0$ for $1 \le i \le N$ (forcing $u_i = v_i =: z_i$);
3. $u_0 v_1 = e$, $u_0 v_N = 0$, $u_0 (v_r - v_i - v_j) = 0$ for addition gates, and $u_i v_j - u_0 v_r = 0$ for multiplication gates.

Every equation is of the form $u^T A_k v = \gamma_k(e)$, and $(u, v)$ solves the system iff $u = v = \pm(1, z_1, \dots, z_N)$ with $P(e, z_1, \dots, z_\nu) = 0$. $\square$

Cup products on $H^2(X, \mathbb{Z}) \times H^2(X, \mathbb{Z}) \to H^4(X, \mathbb{Z})$ are **symmetric** ($D_1 \cup D_2 = D_2 \cup D_1$), so one cannot write skew-symmetric equations like $u_i v_0 - u_0 v_i = 0$ directly. The following 3-line gadget eliminates this obstruction completely.

**Theorem 1.2 (Exact $(p,q)$-Symmetrization) [PROVED].**  
*Let $A_1, \dots, A_{c_0} \in \mathbb{Z}^{a \times b}$ and $\gamma \in \mathbb{Z}^{c_0}$. Set $m := 2 + a + b$ and $c := 3 + a + b + c_0$. Define $c$ symmetric $m \times m$ integer matrices $M_1, \dots, M_c \in \mathrm{Sym}_m(\mathbb{Z})$ and target vector $\tilde\gamma \in \mathbb{Z}^c$ on coordinates $X = (p, q, u, v) \in \mathbb{Z}^m$ and $Y = (p', q', u', v') \in \mathbb{Z}^m$ by:*
1. *(Anchor gadget, 3 equations):* $p p' = 0$, $q q' = 0$, $p q' + q p' = 1$.
2. *(Sector zeroing, $a+b$ equations):* $p u'_i + u_i p' = 0$ ($1 \le i \le a$) and $q v'_j + v_j q' = 0$ ($1 \le j \le b$).
3. *(Symmetrized payload, $c_0$ equations):* $u^T A_k v' + (u')^T A_k v = \gamma_k$ ($1 \le k \le c_0$).

*Then $X^T M_r Y = \tilde\gamma_r$ ($1 \le r \le c$) has an integer solution $(X, Y) \in \mathbb{Z}^m \times \mathbb{Z}^m$ if and only if $u^T A_k v = \gamma_k$ ($1 \le k \le c_0$) has an integer solution $(u, v) \in \mathbb{Z}^a \times \mathbb{Z}^b$. Moreover, every solution $(X, Y)$ is of the form $(\pm(1,0,u,0), \pm(0,1,0,v))$ or its swap $X \leftrightarrow Y$.*

*Proof.* ($\Leftarrow$) Set $X = (1, 0, u, 0)$ and $Y = (0, 1, 0, v)$; all $c$ equations hold identically.  
($\Rightarrow$) From $p p' = 0$, either $p' = 0$ or $p = 0$.
- If $p' = 0$: then $p q' + q p' = p q' = 1 \implies p = q' = \varepsilon \in \{\pm 1\}$. Then $q q' = 0 \implies q = 0$. The sector-zeroing equations become $\varepsilon u'_i = 0$ and $\varepsilon v_j = 0$, forcing $u' = 0$ and $v = 0$. The payload equations reduce to $u^T A_k v' + 0 = \gamma_k$, so $(u, v')$ solves the original system.
- If $p = 0$: symmetrically, $q = p' = \varepsilon \in \{\pm 1\}$, $q' = 0$, $u = 0$, $v' = 0$, and $(u')^T A_k v = \gamma_k$, so $(u', v)$ solves the original system. $\square$

*(Remark: The same $(p,q)$-symmetrization works verbatim over $\mathbb{N} = \mathbb{Z}_{\ge 0}$, since $(p,q)=(1,0)$ and $(p',q')=(0,1)$ are non-negative and any $\mathbb{Z}$-variable splits as $z = z^+ - z^-$ with $z^+, z^- \ge 0$.)*

---

### 1.2 Realization in $H^*((\mathbb{P}^2)^m, \mathbb{Z})$ with Algebraic 2-Cycles

Let $X = (\mathbb{P}^2)^m$ (a smooth projective rational toric $2m$-fold over $\mathbb{Q}$). By Künneth,
$$H^*(X, \mathbb{Z}) \cong \mathbb{Z}[h_1, \dots, h_m] / (h_1^3, \dots, h_m^3), \qquad \deg(h_i) = 2.$$
Every class in $H^2(X, \mathbb{Z}) = \mathrm{Pic}(X) \cong \mathbb{Z}^m$ and $H^4(X, \mathbb{Z}) = \mathrm{CH}^2(X) \cong \mathbb{Z}^{\binom{m+1}{2}}$ is an integral $(p,p)$-Hodge class and algebraic. For $D_1 = \sum_{i=1}^m X_i h_i$ and $D_2 = \sum_{j=1}^m Y_j h_j$:
$$D_1 \cup D_2 = \sum_{i=1}^m (X_i Y_i)\, h_i^2 \;+\; \sum_{1 \le i < j \le m} (X_i Y_j + X_j Y_i)\, h_i h_j.$$
By Poincaré duality, the dual basis of $H_4(X, \mathbb{Z}) = \mathrm{CH}_2(X)$ consists of the effective coordinate surfaces $[\mathbb{P}^2_i]$ (dual to $h_i^2$) and $[\mathbb{P}^1_i \times \mathbb{P}^1_j]$ (dual to $h_i h_j$ for $i < j$). Given any symmetric matrix $M_r \in \mathrm{Sym}_m(\mathbb{Z})$, define the explicit integral algebraic 2-cycle
$$S_r := \sum_{i=1}^m (M_r)_{ii}\, [\mathbb{P}^2_i] \;+\; \sum_{1 \le i < j \le m} (M_r)_{ij}\, [\mathbb{P}^1_i \times \mathbb{P}^1_j] \;\in\; \mathrm{CH}_2((\mathbb{P}^2)^m).$$
Then **exact equality holds with no factor-of-2 discrepancy**:
$$(D_1 \cup D_2) \cdot S_r = \sum_{i=1}^m (M_r)_{ii} X_i Y_i + \sum_{1 \le i < j \le m} (M_r)_{ij} (X_i Y_j + X_j Y_i) = X^T M_r Y.$$

**Theorem 1.3 (Fixed-Variety $\Sigma^0_1$-Completeness of Projected Divisor Intersections on $(\mathbb{P}^2)^m$) [PROVED].**  
*There exists a fixed integer $m$ (arising from a universal Diophantine equation $U(e, z_1, \dots, z_\nu) = 0$) and $c$ fixed integral algebraic 2-cycles $S_1, \dots, S_c \in \mathrm{CH}_2((\mathbb{P}^2)^m)$ such that, on the single fixed smooth projective variety $X = (\mathbb{P}^2)^m$ over $\mathbb{Q}$, deciding for an input vector $\gamma \in \mathbb{Z}^c$ whether*
$$\exists\, D_1, D_2 \in \mathrm{Pic}(X) = H^2(X, \mathbb{Z}) \quad \text{such that} \quad (D_1 \cdot D_2) \cdot S_r = \gamma_r \quad (\forall r = 1, \dots, c)$$
*is **$\Sigma^0_1$-complete (H10-equivalent, undecidable)**. The same holds verbatim when $D_1, D_2$ are restricted to the **effective/nef cone** $\mathrm{Eff}(X) = \mathbb{Z}_{\ge 0}^m$.*

*Proof.* Apply Lemma 1.1 and Theorem 1.2 to a universal Diophantine equation $U(e, z_1, \dots, z_\nu) = 0$ (MRDP 1970). Since $e$ enters only in $\tilde\gamma(e) \in \mathbb{Z}^c$, $(X, S_1, \dots, S_c)$ is completely fixed independent of $e$. Existence of $(D_1, D_2)$ is clearly $\Sigma^0_1$ (unbounded search over $\mathbb{Z}^m \times \mathbb{Z}^m$), and by Theorem 1.2 it is equivalent to $e \in K$. For the effective cone, replace each $\mathbb{Z}$-variable by $z^+ - z^-$ with $z^+, z^- \in \mathbb{Z}_{\ge 0}$. $\square$

---

### 1.3 Totally Symmetric 3-Tensor Lift: Smooth 6-Manifolds vs. Smooth Projective Threefolds

What if we eliminate the projection $S_1, \dots, S_c$ and ask for the **exact** cup-product equation $D_1 \cup D_2 = \alpha$ in $H^4(X, \mathbb{Z})$?

**Theorem 1.4 (Exact Cup-Product Undecidability on a Smooth 6-Manifold) [PROVED].**  
*Let $M_1, \dots, M_c \in \mathrm{Sym}_m(\mathbb{Z})$ be the universal H10-encoding matrices from Theorem 1.2. Define the totally symmetric cubic form on $\mathbb{Z}^{m+c}$ (with variables $X \in \mathbb{Z}^m$, $W \in \mathbb{Z}^c$):*
$$F(X, W) := \sum_{r=1}^c W_r\, (X^T M_r X).$$
*Its polarized symmetric bilinear map $\beta_F: \mathbb{Z}^{m+c} \times \mathbb{Z}^{m+c} \to (\mathbb{Z}^{m+c})^\vee$ is:*
$$\beta_F\big((X, W), (Y, W')\big) = \left( \sum_{r=1}^c \big(W_r M_r Y + W'_r M_r X\big),\;\; \big(X^T M_r Y\big)_{r=1}^c \right).$$
1. *For every $\tilde\gamma \in \mathbb{Z}^c$, $\exists (X, W), (Y, W') \in \mathbb{Z}^{m+c}$ with $\beta_F((X,W),(Y,W')) = (0, \tilde\gamma)$ **if and only if** $\exists (X, Y) \in \mathbb{Z}^m \times \mathbb{Z}^m$ with $X^T M_r Y = \tilde\gamma_r$ ($\forall r$).*
2. *By Wall's classification of simply connected 6-manifolds (Wall 1966, Invent. Math. 1), there exists a single fixed simply connected smooth closed 6-manifold $M^6$ with $H^2(M^6, \mathbb{Z}) \cong \mathbb{Z}^{m+c}$, $H^4(M^6, \mathbb{Z}) \cong (\mathbb{Z}^{m+c})^\vee$, and cup-product cubic $6 F$ (scaling by $6$ satisfies the spin/parity congruence). On this single fixed $M^6$, deciding whether $\alpha \in H^4(M^6, \mathbb{Z})$ satisfies $\alpha = D_1 \cup D_2$ ($D_1, D_2 \in H^2(M^6, \mathbb{Z})$) is **$\Sigma^0_1$-complete**.*

*Proof.* For (1): ($\Leftarrow$) set $W = W' = 0$; then the first component vanishes identically and the second is $(X^T M_r Y)_r = \tilde\gamma$. ($\Rightarrow$) the second component $(X^T M_r Y)_r = \tilde\gamma$ is completely independent of $W, W'$, so forgetting $W, W'$ yields a valid solution $(X, Y)$! (Zero infinite regress.) For (2): $6F$ is an integral symmetric trilinear form with $6F(v,v,w) \equiv 6F(v,w,w) \equiv 0 \pmod 2$, so Wall's theorem realizes $6F$ as $\int_{M^6} x \cup y \cup z$ on a simply connected spin 6-manifold $M^6$ with $H^3 = 0$, and $D_1 \cup D_2 = (0, 6\tilde\gamma) \iff \beta_F((X,W),(Y,W')) = (0, \tilde\gamma)$. $\square$

**Status for Smooth Projective Threefolds [OPEN]:**  
On a smooth projective threefold $X^3/\mathbb{Q}$ with $H^1 = 0$ and torsion-free $H^2 \cong \mathbb{Z}^N$, Poincaré duality gives $H^4(X^3, \mathbb{Z}) \cong (\mathbb{Z}^N)^\vee$, so $D_1 \cup D_2 = \alpha$ is again $\beta_F(X, Y) = \alpha$ for the intersection cubic $F(D) = \int_{X^3} D^3$. Note that the Hodge–Riemann signature constraint (existence of an ample $h$ whose Hessian $Q_h(x,y) = \int_{X^3} h x y$ has Lorentzian signature $(1, N-1)$) is **not** an algebraic obstruction: adding an ample variable $h$ via $\widetilde{F}(h, X, W) = A h^3 - B h (\|X\|^2 + \|W\|^2) + F(X, W)$ ($A, B \gg 0$) has Lorentzian Hessian at $(1,0,0)$. However, realizing $\widetilde{F}$ (or any H10-universal cubic) as the actual intersection cubic of a **smooth projective threefold** remains **OPEN** (iterated blowups of $\mathbb{P}^3$ along curves only produce monomials $E_k^3$ and $E_k^2 E_j$ with $j < k$, lacking free $E_i E_j E_k$ triples).

---

### 1.4 Explicit SymPy Verification: Cubic Mordell Family $y^2 - x^3 = e$ in $(\mathbb{P}^2)^{10}$ [VERIFIED BY SYMPY]

The script `work/r2_bilinear_cup_encoding.py` constructs and verifies the complete encoding of the cubic Mordell Diophantine family $y^2 - x^3 = e$ ($x, y \in \mathbb{Z}$) into $X = (\mathbb{P}^2)^{10}$ ($b_2 = 10$, $b_4 = 55$):
- **Asymmetric stage ($a = b = 4, c_0 = 6$):** Variables $(u_0, u_1, u_2, u_3) = (1, x, y, x^2)$ and $(v_0, v_1, v_2, v_3) = (1, x, y, x^2)$ with 6 bilinear equations: $u_0 v_0 = 1$, $u_i v_0 - u_0 v_i = 0$ ($i = 1,2,3$), $u_1 v_1 - u_0 v_3 = 0$, and $u_2 v_2 - u_1 v_3 = e$.
- **Symmetrized stage ($m = 10, c = 17$):** Coordinates $X = (p, q, u_0, u_1, u_2, u_3, v_0, v_1, v_2, v_3) \in H^2((\mathbb{P}^2)^{10}, \mathbb{Z})$ and $17$ explicit algebraic 2-cycles $S_1, \dots, S_{17} \in \mathrm{CH}_2((\mathbb{P}^2)^{10})$, with target $\tilde\gamma(e) = (0, 0, 1, 0^{8}, 1, 0, 0, 0, 0, e)$.
- **Verified Outputs (`work/r2_bilinear_cup_encoding.py`, exit code 0):**
  1. Symbolic identity $(D_1 \cup D_2) \cdot S_r \equiv X^T M_r Y$ verified for all $r = 1, \dots, 17$.
  2. Symbolic elimination on Branch A ($p=1, q=0, p'=0, q'=1, u_0=v'_0=1$) forces $u' = 0, v = 0$ and reduces the 17 equations **identically** to $-x^3 + y^2 - e = 0$.
  3. Solvable instances $e = -2$ ($(x,y) = (3,5)$), $e = 1$ ($(2,3)$), and $e = -7$ ($(2,1)$) explicitly satisfy $(D_1 \cup D_2) \cdot S_r = \tilde\gamma_r(e)$ for all 17 cycles.
  4. **Rank-1 vs. Rank-2 / Unbounded Collapse:** The linear projection matrix $\Pi: H^4((\mathbb{P}^2)^{10}, \mathbb{Z}) \to \mathbb{Z}^{17}$ has **Smith Normal Form $I_{17}$** (surjective onto $\mathbb{Z}^{17}$!). For the famously **unsolvable** Mordell instance $e = 7$ (Lebesgue 1869: $y^2 - x^3 = 7$ has **no** integer solutions, hence **no** rank-1 solution $D_1 \cdot D_2$), the explicit **rank-2** integral cycle
     $$(D_1 \cdot D_2)\big|_{e=1} + (6 h_4) \cdot h_8 \;\in\; H^4((\mathbb{P}^2)^{10}, \mathbb{Z})$$
     hits $\tilde\gamma(7)$ identically!
  5. The totally symmetric 3-tensor lift $F(X, W)$ on $\mathbb{Z}^{27}$ is symbolically verified symmetric with $\beta_F((X,W), (Y,W')) = (0, \tilde\gamma(e)) \iff y^2 - x^3 = e$.

---

## 2. Exact Decidability Boundary for Decomposable Cycles & the Chasm with Rational Hodge

### 2.1 Why Exact $k$-Decomposable Cycles on $(\mathbb{P}^2)^m$ Are DECIDABLE [NO-GO / PROVED]

A naive extrapolation from Manin's bilinear conjecture might guess that testing $\alpha = D_1 \cdot D_2$ or $\alpha = \sum_{s=1}^k D_s \cdot E_s$ in $H^4((\mathbb{P}^2)^m, \mathbb{Z})$ is undecidable. **This is FALSE.**

**Theorem 2.1 (Decidability of Exact $k$-Decomposable Cycles When $\mathrm{Sym}^2 H^2 \hookrightarrow H^4$) [PROVED / NO-GO].**  
*Let $X = \prod_{i=1}^m \mathbb{P}^{n_i}$ with all $n_i \ge 2$ (in particular $X = (\mathbb{P}^2)^m$). For any fixed $m \ge 1$ and any fixed $k \ge 1$, the following problems are **DECIDABLE** on input $\alpha \in H^4(X, \mathbb{Z})$:*
1. *(Signed integral $k$-decomposability):* Does there exist $D_1, E_1, \dots, D_k, E_k \in H^2(X, \mathbb{Z})$ such that $\alpha = \sum_{s=1}^k D_s \cup E_s$?
2. *(Effective $k$-decomposability):* Same with $D_s, E_s \in \mathrm{Eff}(X) = \mathbb{Z}_{\ge 0}^m$.

*Proof.* Because $n_i \ge 2$, $\mathrm{Sym}^2 H^2(X, \mathbb{Z}) \xrightarrow{\sim} H^4(X, \mathbb{Z})$ is an isomorphism. Write $\alpha = \sum_i a_i h_i^2 + \sum_{i < j} b_{ij} h_i h_j$, and form the symmetric $m \times m$ integer matrix $B(\alpha)$ with diagonal entries $2 a_i$ and off-diagonal entries $b_{ij}$. Let $X, Y \in \mathbb{Z}^{m \times k}$ have columns $D_s, E_s$, and set $M = [X \mid Y] \in \mathbb{Z}^{m \times 2k}$. Then:
$$\alpha = \sum_{s=1}^k D_s \cup E_s \;\Longleftrightarrow\; X Y^T + Y X^T = B(\alpha) \;\Longleftrightarrow\; M \begin{pmatrix} 0 & I_k \\ I_k & 0 \end{pmatrix} M^T = B(\alpha).$$
- For (1) with $k = 1$: $x_i y_i = a_i$ leaves finitely many divisor pairs $(x_i, y_i)$ whenever $a_i \neq 0$; if $a_i = 0$ and some $a_j \neq 0$ (or $b_{ij} \neq 0$), the remaining coordinates are fixed linearly from $x_i y_j + x_j y_i = b_{ij}$. Hence elementary decidable.
- For (1) with arbitrary fixed $k \ge 1$: $M H_k M^T = B(\alpha)$ is literally the problem of deciding whether the integral quadratic form $B(\alpha)$ is represented over $\mathbb{Z}$ by the hyperbolic quadratic form $H_k = \begin{pmatrix} 0 & I_k \\ I_k & 0 \end{pmatrix}$. By the **Grunewald–Segal Theorem (1980/1981)** (*Some general algorithms. I: Arithmetic groups*, Ann. of Math. 112; *How to solve a quadratic equation in integers*, Math. Proc. Camb. Phil. Soc. 89), representation of an integral quadratic form by an integral quadratic form over $\mathbb{Z}$ is **DECIDABLE**.
- For (2) (effective $D_s, E_s \in \mathbb{Z}_{\ge 0}^m$): every term in $a_i = \sum_{s=1}^k x_i^{(s)} y_i^{(s)}$ and $b_{ij} = \sum_{s=1}^k (x_i^{(s)} y_j^{(s)} + x_j^{(s)} y_i^{(s)})$ is non-negative, bounding all nonzero entries of $X, Y$ by $\max(\max_i a_i, \max_{i<j} b_{ij})$ (any $s$ with all $x_i^{(s)} = 0$ or all $y_i^{(s)} = 0$ contributes $0$ and can be dropped), so finite search decides (2). $\square$

*(Contrast with multi-equation systems:)*
**Proposition 2.2 (Multi-Equation Cup-Product Systems on Any Variety of $\dim \ge 2$) [PROVED].**  
*For **every** fixed smooth projective variety $X/\overline{\mathbb{Q}}$ of dimension $\ge 2$ (even $X = \mathbb{P}^2$), deciding solvability of a finite system $\{D_1^{(r)} \cup D_2^{(r)} = \alpha_r\}_{r=1}^R$ subject to affine-linear relations among the $D_1^{(r)}, D_2^{(r)} \in H^2(X, \mathbb{Z})$ is **$\Sigma^0_1$-complete**.*

*Proof.* Fix an ample divisor $H \in H^2(X, \mathbb{Z})$; since $\int_X H^{\dim X} > 0$, $H^2 \neq 0$ in $H^4(X, \mathbb{Z})/\mathrm{tors}$. Restricting to $\mathbb{Z} H \subset H^2(X, \mathbb{Z})$ gives $(x H) \cup (y H) = (xy) H^2$, realizing integer multiplication directly; MRDP completes the proof. $\square$

---

### 2.2 The Two-Stage Structural Chasm Between Manin Bilinear Undecidability and the Rational Hodge Conjecture

Why does Manin bilinear undecidability ($\Sigma^0_1$-complete) **collapse completely to polynomial time $\mathrm{P}$** when passing to the Rational Hodge Conjecture? There are **two independent algebraic collapses**:

1. **Collapse 1 — Determinantal Nonlinearity (Fixed Rank $k=1$) $\longrightarrow$ Linear Span ($k$ Unbounded):**
   - Any bilinear map $\beta: \mathbb{Z}^a \times \mathbb{Z}^b \to \mathbb{Z}^c$ factors through the tensor product as a **linear** map $\tilde\beta: \mathbb{Z}^a \otimes \mathbb{Z}^b \to \mathbb{Z}^c$.
   - Restricting to rank-$1$ products $D_1 \cup D_2$ intersects the affine linear fiber $\tilde\beta^{-1}(\gamma)$ with the **nonlinear Segre determinantal variety** $\{\mathrm{rank}(T) \le 1\}$ (cut out by $2 \times 2$ minors $T_{ij} T_{kl} - T_{il} T_{kj} = 0$). Over $\mathbb{Z}$, this intersection encodes arbitrary Diophantine systems ($\Sigma^0_1$-complete, Theorem 1.3).
   - Allowing **unbounded sums** $\sum_{s=1}^k D_s \cup E_s$ destroys the Segre nonlinearity: the set of all sums of rank-1 tensors is the **entire ambient lattice** $\mathrm{Sym}^2 H^2(X, \mathbb{Z})$. Membership in $\Pi(\mathrm{Sym}^2 H^2(X, \mathbb{Z})) \subseteq \mathbb{Z}^c$ reduces to **Smith Normal Form** (integer linear algebra, **$\mathrm{P}$**). As verified in `work/r2_bilinear_cup_encoding.py`, even passing from $k = 1$ to $k = 2$ destroys the Mordell obstruction at $e = 7$.

2. **Collapse 2 — Integrality & Effectivity ($\mathbb{Z}, \mathbb{Z}_{\ge 0}$) $\longrightarrow$ Rationality ($\mathbb{Q}$) & the Post–Hodge Barrier:**
   - The Rational Hodge Conjecture allows **both** unbounded sums **and** $\mathbb{Q}$-coefficients. On any fixed variety $X$, rational algebraicity is membership in a fixed $\mathbb{Q}$-subspace $H^{2p}_{\mathrm{alg}}(X, \mathbb{Q}) \subseteq H^{2p}(X, \mathbb{Q})$ (Gaussian elimination, **$\mathrm{P}$**).
   - Even over *varying* $X/\overline{\mathbb{Q}}$, Round 1's Post–Hodge Dichotomy (`reports/agent4_logic_obstructions.md`, Thm 2.2) forces $\mathrm{Alg}_{\overline{\mathbb{Q}}} = \mathrm{Hdg}_{\overline{\mathbb{Q}}} \in \Sigma^0_1 \cap \Pi^0_1 = \Delta^0_1$ if $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ holds.
   - By contrast, the **Integral Hodge Conjecture** ($\mathrm{IHC}$) is **FALSE** (Atiyah–Hirzebruch 1962, Kollár 1992, Totaro 1997, Voisin 2006), so $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}} \in \Sigma^0_1$ has **NO Post barrier**; whether $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$ is decidable or $\Sigma^0_1$-complete over varying $X/\overline{\mathbb{Q}}$ remains **OPEN**.

### 2.3 Master Decidability Table for Cup-Product & Cycle Problems

| Problem | Host $X$ | Rank $k$ | Coeffs | Complexity | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Exact $D_1 \cdot D_2 = \alpha$ in $H^4(X, \mathbb{Z})$ | Fixed $(\mathbb{P}^2)^m$ | $k=1$ | $\mathbb{Z}$ or $\mathbb{Z}_{\ge 0}$ | **Decidable** (elementary) | **PROVED / NO-GO** |
| Exact $\sum_{s=1}^k D_s \cdot E_s = \alpha$ in $H^4(X, \mathbb{Z})$ | Fixed $(\mathbb{P}^2)^m$ | Fixed $k \ge 1$ | $\mathbb{Z}$ | **Decidable** (Grunewald–Segal) | **PROVED / NO-GO** |
| Projected $(D_1 \cdot D_2) \cdot S_r = \gamma_r$ ($\forall r$) | Fixed $(\mathbb{P}^2)^m$ | $k=1$ | $\mathbb{Z}$ or $\mathbb{Z}_{\ge 0}$ | **$\Sigma^0_1$-complete (H10)** | **PROVED & SYMPY** |
| Projected $\sum_{s=1}^k (D_s \cdot E_s) \cdot S_r = \gamma_r$ | Fixed $(\mathbb{P}^2)^m$ | Unbounded $k$ | $\mathbb{Z}$ or $\mathbb{Q}$ | **$\mathrm{P}$** (SNF / Gauss elim.) | **PROVED & SYMPY** |
| Multi-equation $\{D_1^{(r)} \cdot D_2^{(r)} = \alpha_r\}$ + linear | Any fixed $X$ ($\dim \ge 2$) | $k=1$ / eq | $\mathbb{Z}$ | **$\Sigma^0_1$-complete (H10)** | **PROVED** |
| Exact $D_1 \cup D_2 = \alpha$ in $H^4(M^6, \mathbb{Z})$ | Fixed smooth 6-manifold $M^6$ | $k=1$ | $\mathbb{Z}$ | **$\Sigma^0_1$-complete (H10)** | **PROVED** (Wall 1966) |
| Exact $D_1 \cup D_2 = \alpha$ in $H^4(X^3, \mathbb{Z})$ | Fixed smooth proj. 3-fold $X^3$ | $k=1$ | $\mathbb{Z}$ | **OPEN** (projective cubic real.) | **OPEN** |
| Integral algebraicity $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$ | Varying $X/\overline{\mathbb{Q}}$ | Unbounded | $\mathbb{Z}$ | **$\Sigma^0_1$** (no Post barrier!) | **OPEN** |
| Rational algebraicity $\mathrm{Alg}_{\overline{\mathbb{Q}}}$ | Varying $X/\overline{\mathbb{Q}}$ | Unbounded | $\mathbb{Q}$ | **$\Delta^0_1$ if $\mathrm{RHC}_{\overline{\mathbb{Q}}}$** | **PROVED** (Round 1) |

---

## 3. Ganz $R$-Equivalence (`2612.00539v1`) $\to$ $\mathrm{CH}_0(X)$ & the Bloch–Beilinson Barrier

For a smooth projective variety $X/\overline{\mathbb{Q}}$ and algebraic points $p, q \in X(\overline{\mathbb{Q}})$, we have the strict hierarchy:
$$p \sim_{R, \mathbb{C}} q \;\Longrightarrow\; [p] - [q] = 0 \text{ in } \mathrm{CH}_0(X_{\mathbb{C}}) \;\Longrightarrow\; \mathrm{alb}_X(p) = \mathrm{alb}_X(q) \text{ in } \mathrm{Alb}(X)(\mathbb{C}) \;\Longrightarrow\; [p] - [q] = 0 \text{ in } H^{2n}(X, \mathbb{Z}).$$

### 3.1 Exact $\Sigma^0_1$ Upper Bounds (No Homological Post Barrier) [PROVED]

**Proposition 3.1 ($\Sigma^0_1$ Classification of $R$-Equivalence and $\mathrm{CH}_0$-Equality on $X(\overline{\mathbb{Q}})$) [PROVED].**  
*For any fixed smooth projective variety $X/\overline{\mathbb{Q}}$:*
1. $\mathcal{R}(X) := \{(p, q) \in X(\overline{\mathbb{Q}})^2 : p \sim_{R, \mathbb{C}} q\} \in \mathbf{\Sigma^0_1}$.
2. $\mathcal{C}(X) := \{(p, q) \in X(\overline{\mathbb{Q}})^2 : [p] - [q] = 0 \text{ in } \mathrm{CH}_0(X_{\mathbb{C}})\} \in \mathbf{\Sigma^0_1}$.

*Proof.* For (1), $p \sim_{R, \mathbb{C}} q$ iff $\exists L \ge 1, \exists d_1, \dots, d_L \ge 1$ such that the $\overline{\mathbb{Q}}$-constructible incidence locus in $\prod_{i=1}^L \mathrm{Hom}_{d_i}(\mathbb{P}^1, X)$ of rational-curve chains connecting $p$ to $q$ has a $\mathbb{C}$-point. By Hilbert's Nullstellensatz (decidable over $\overline{\mathbb{Q}}$ via Gröbner bases), nonemptiness for each fixed $(L, d_1, \dots, d_L)$ is decidable ($\Delta^0_0$).  
For (2), $[p] - [q] = 0$ in $\mathrm{CH}_0(X_{\mathbb{C}})$ iff there exists an effective 0-cycle $Z$ of some degree $d \ge 0$ and a morphism $\mathbb{P}^1 \to \mathrm{Sym}^{d+1}(X)$ (equivalently, a bounded-degree 1-cycle in $X \times \mathbb{P}^1$ flat over $\mathbb{P}^1$) with fiber $p + Z$ over $0$ and $q + Z$ over $\infty$. Again, for each fixed degree bound $(d, m)$, nonemptiness of the corresponding $\overline{\mathbb{Q}}$-constructible locus in the relative Hilbert/Chow scheme is decidable by Nullstellensatz, placing $\mathcal{C}(X) \in \Sigma^0_1$. $\square$

### 3.2 Roitman's Theorem and the Bloch–Beilinson Barrier [PROVED / CONDITIONAL NO-GO]

Does undecidability of $p \sim_{R, \mathbb{C}} q$ (as claimed in Ganz `2612.00539v1`) transfer to $[p] - [q] = 0$ in $\mathrm{CH}_0(X_{\mathbb{C}})$? **Over $\overline{\mathbb{Q}}$, there is a lethal conjectural barrier analogous to the Post–Hodge Barrier!**

**Theorem 3.2 (Unconditional Specialization Injectivity & The Bloch–Beilinson Barrier) [PROVED].**  
*Let $X/\overline{\mathbb{Q}}$ be any smooth projective variety of any dimension $n \ge 1$.*
1. *(Unconditional Roitman Injectivity):* The base-change map $\mathrm{CH}_0(X_{\overline{\mathbb{Q}}}) \hookrightarrow \mathrm{CH}_0(X_{\mathbb{C}})$ is **injective**. In particular, for $p, q \in X(\overline{\mathbb{Q}})$:
   $$[p] - [q] = 0 \text{ in } \mathrm{CH}_0(X_{\mathbb{C}}) \;\Longleftrightarrow\; [p] - [q] = 0 \text{ in } \mathrm{CH}_0(X_{\overline{\mathbb{Q}}}).$$
2. *(Collapse When $T(X_{\overline{\mathbb{Q}}}) = 0$):* Let $T(X_K) := \ker\big(\mathrm{alb}_X: \mathrm{CH}_0(X_K)_{\mathrm{hom}} \to \mathrm{Alb}(X)(K)\big)$ be the Albanese kernel. Whenever $T(X_{\overline{\mathbb{Q}}}) = 0$, the predicate $\mathcal{C}(X)$ collapses to $\mathrm{alb}_X(p) = \mathrm{alb}_X(q)$ in $\mathrm{Alb}(X)(\overline{\mathbb{Q}})$, which is **DECIDABLE in polynomial time**.
3. *(The Bloch–Beilinson Barrier):* The **Bloch–Beilinson Conjecture** over $\overline{\mathbb{Q}}$ predicts that $\mathrm{Gr}^r_F \mathrm{CH}_0(X_{\overline{\mathbb{Q}}}) = 0$ for all $r \ge 2$ (since $\mathrm{Ext}^r_{\mathcal{MM}(\overline{\mathbb{Q}})}(\mathbb{Q}, h^r(X)(r)) = 0$ for $r \ge 2$), and hence **$T(X_{\overline{\mathbb{Q}}}) = 0$ for EVERY smooth projective variety $X/\overline{\mathbb{Q}}$**! Consequently:
   $$\text{Bloch–Beilinson over }\overline{\mathbb{Q}} \;\Longrightarrow\; \mathcal{C}(X) \text{ is DECIDABLE in }\mathrm{P}\text{ for every smooth projective } X/\overline{\mathbb{Q}}.$$

*Proof.* For (1): By a standard spreading-out / specialization argument (Bloch 1980, *Lectures on Algebraic Cycles*, App. to Lecture 1), $\ker(\mathrm{CH}_0(X_{\overline{\mathbb{Q}}}) \to \mathrm{CH}_0(X_{\mathbb{C}}))$ is a **torsion** group (any rational equivalence over $\mathbb{C}$ is defined over a finitely generated $\overline{\mathbb{Q}}$-algebra $R$, and specializing to a closed point of $\mathrm{Spec}\,R$ over $\overline{\mathbb{Q}}$ after finite base change kills the cycle up to the degree of the specialization). By **Roitman's Theorem (1980)**, $\mathrm{alb}_X$ induces isomorphisms on torsion subgroups over both $\overline{\mathbb{Q}}$ and $\mathbb{C}$:
$$\mathrm{CH}_0(X_{\overline{\mathbb{Q}}})_{\mathrm{tors}} \xrightarrow{\;\sim\;} \mathrm{Alb}(X)(\overline{\mathbb{Q}})_{\mathrm{tors}} = \mathrm{Alb}(X)(\mathbb{C})_{\mathrm{tors}} \xleftarrow{\;\sim\;} \mathrm{CH}_0(X_{\mathbb{C}})_{\mathrm{tors}}.$$
Hence the torsion kernel vanishes, proving injectivity of $\mathrm{CH}_0(X_{\overline{\mathbb{Q}}}) \hookrightarrow \mathrm{CH}_0(X_{\mathbb{C}})$.  
For (2): If $T(X_{\overline{\mathbb{Q}}}) = 0$, then by (1) $[p] - [q] = 0$ in $\mathrm{CH}_0(X_{\mathbb{C}}) \iff \mathrm{alb}_X(p) = \mathrm{alb}_X(q)$ in $\mathrm{Alb}(X)(\overline{\mathbb{Q}})$. Since $\mathrm{alb}_X: X \to \mathrm{Alb}(X)$ is a fixed algebraic morphism over $\overline{\mathbb{Q}}$, testing equality of images of $\overline{\mathbb{Q}}$-points is decidable in polynomial time. (3) follows immediately from the Bloch–Beilinson vanishing of $\mathrm{Gr}^{\ge 2}_F \mathrm{CH}_0(X_{\overline{\mathbb{Q}}})$. $\square$

### 3.3 Why $R$-Equivalence Escapes the Bloch–Beilinson Barrier (and Where Undecidability Actually Lives)

Theorem 3.2 exposes a **sharp bifurcation** between $R$-equivalence and $\mathrm{CH}_0$:
- **$R$-equivalence ($p \sim_{R, \mathbb{C}} q$) is NOT killed by Bloch–Beilinson or Roitman:** $p \sim_R q$ requires a *direct* chain of rational curves in $X$ (an effective-geometry constraint, without Grothendieck-group cancellation $p + Z \sim_{\mathrm{rat}} q + Z$). Even on surfaces with $p_g = q = 0$ and $\mathrm{CH}_0(X_{\mathbb{C}}) = \mathbb{Z}$ (e.g. Enriques or Godeaux surfaces, where $T(X_{\mathbb{C}}) = 0$ unconditionally!), $p \sim_{R, \mathbb{C}} q$ is nontrivial and generically false.
- **$\mathrm{CH}_0(X_{\mathbb{C}})$ on $\overline{\mathbb{Q}}$-points IS killed by Bloch–Beilinson:** Any proof that $\mathcal{C}(X)$ is undecidable on $X(\overline{\mathbb{Q}})$ for a smooth projective variety $X/\overline{\mathbb{Q}}$ would **unconditionally refute the Bloch–Beilinson Conjecture**! (Just as proving $\mathrm{Alg}_{\overline{\mathbb{Q}}}$ is undecidable would unconditionally refute $\mathrm{RHC}_{\overline{\mathbb{Q}}}$.)
- **Where $\mathrm{CH}_0$ / Cycle Undecidability Can Still Live Without Colliding with Bloch–Beilinson:**
  1. **Transcendental / computable-complex points** $p, q \in X(\mathbb{C}_{\mathrm{comp}})$ on a surface $S$ with $p_g(S) > 0$, where **Mumford's Theorem (1968)** guarantees $T(S_{\mathbb{C}})$ is unconditionally infinite-dimensional (analogous to Round 1's Theorem 3.1 over $\mathbb{C}_{\mathrm{comp}}$).
  2. **Arithmetic $\mathrm{CH}_0(X_{\mathbb{Q}})$ over $\mathbb{Q}$** (not $\overline{\mathbb{Q}}$), where the Galois/Brauer–Manin kernel $\ker(\mathrm{CH}_0(X_{\mathbb{Q}}) \to \mathrm{CH}_0(X_{\overline{\mathbb{Q}}}))$ is nontrivial and governed by H10 over $\mathbb{Q}$ / rational-point arithmetic.
  3. **Integral Hodge $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$** (no Post barrier, since IHC is false) and **bounded-rank / projected integral cup-product decomposability** (Theorem 1.3, unconditionally $\Sigma^0_1$-complete!).
