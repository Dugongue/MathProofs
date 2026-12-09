# Round 4 — Slot 3 Report: Complete Intersection Threefolds $X^3 \subset (\mathbb{P}^1)^m$, Generic Singularity Obstructions for $D^2 = \alpha$, & the Fourfold $X^4 \subset (\mathbb{P}^2)^m$ No-Go

**Role:** Slot 3 (Round 4 — Unprojected Exact $D_1 \cup D_2 = \alpha$ / $D^2 = \alpha$ on CICY Threefolds & Fourfolds)  
**Context:** Follows Round 3 (`reports/r3_a3_threefold_cubic_and_ihc.md`), which proved the Rank-$\le 2$ Blowup Flag Obstruction ($\mu(F_{X^3}) \le 2$ for every blowup threefold vs $\mu(\widetilde{F}) \ge 3$ for the Round 2 universal Lorentzian H10 cubic).  
**Epistemic Rule:** Every theorem marked **PROVED** is proved from scratch below, and all symbolic computations are verified in `work/r4_cicy_threefold_h10.py` (exit code 0).

---

## Executive Summary of Verdicts

1. **PROVED & VERIFIED BY SYMPY (CICY Threefolds Break the Blowup Obstruction $\mu \le 2$):**
   - For a smooth complete intersection threefold $X^3 = D_1 \cap \dots \cap D_{m-3} \subset (\mathbb{P}^1)^m$ ($m \ge 4$) of ample divisors $D_a$ of multidegree $(d_{a,1}, \dots, d_{a,m}) \in \mathbb{Z}_{>0}^m$, the Lefschetz Hyperplane Theorem and Poincaré duality yield $H^2(X^3, \mathbb{Z}) \cong \mathbb{Z}^m$, $H^4(X^3, \mathbb{Z}) \cong \mathbb{Z}^m$, and cubic intersection form
     $$F_{X^3}(x_1, \dots, x_m) = 6 \sum_{1 \le i < j < k \le m} c_{ijk}\, x_i x_j x_k, \qquad c_{ijk} = \mathrm{perm}\!\big(D_{\widehat{\{i,j,k\}}}\big) \ge (m-3)! > 0.$$
   - **Sharp Dichotomy for $\mu(F_{X^3}) := \min_{v \in \mathbb{C}^m \setminus \{0\}} \mathrm{rank}(\mathrm{Hess}(\partial_v F_{X^3}))$:**
     * Every $m = 4$ hypersurface $X^3 \subset (\mathbb{P}^1)^4$ and every **symmetric/rank-$1$** CICY $X^3_{(1,\dots,1)} \subset (\mathbb{P}^1)^m$ ($m \ge 4$) still has $\mu(F_{X^3}) = 2$.
     * Already at **$m = 5$**, the smooth CICY $X^3 = D_1 \cap D_2 \subset (\mathbb{P}^1)^5$ with $D_1 = (1,1,1,1,1)$ and $D_2 = (1,2,3,5,7)$ satisfies **$\mu(F_{X^3}) \ge 3$ over $\mathbb{C}$** (proved rigorously by Hilbert's Nullstellensatz: the ideal of $3 \times 3$ minors of $\mathrm{Hess}(\partial_v F_{X^3})$ has Gröbner basis `[1]` on all 5 affine charts $v_i = 1$), and achieves **full rank $m = 5$** with Lorentzian signature $(1, 4)$ at the ample class $v = (1,1,1,1,1)$. Hence CICY threefolds **completely escape the Round 3 Rank-$\le 2$ Blowup Obstruction** (and are birational-minimal).

2. **PROVED & VERIFIED BY SYMPY (Positivity $c_{ijk} > 0$ Does NOT Block Squaring Gates, But $D^2 = \alpha$ Hits the Generic 0-Dimensional Singularity Obstruction):**
   - **Signed-Variable Squaring Gate [PROVED & VERIFIED BY SYMPY]:** Strict positivity $c_{ijk} > 0$ does *not* by itself obstruct encoding a negative-sign squaring gate $z = a^2$ when $x_i \in \mathbb{Z}$ are signed integers (e.g., on $X^3_{(1,1,1,1)} \subset (\mathbb{P}^1)^4$, setting $x_2 = a, x_3 = 1 - a, x_4 = z$ turns $x_2 x_3 + x_2 x_4 + x_3 x_4 = 0$ into $z = a^2 - a$; moreover, a unimodular basis change in $\mathrm{GL}_m(\mathbb{Z})$ produces mixed signs and zeros in the cubic tensor).
   - **General Threefold Dominance & Projective Singularity Bound for $D^2 = \alpha$ [PROVED]:** On **any** smooth projective threefold $X^3$ with $H^{2,0}(X^3) = 0$ (or restricted to $N^1(X^3) \cong \mathbb{Z}^\rho$), the squaring map $\Phi : D \mapsto D^2 = \frac{1}{3} \nabla F_{X^3}(D)$ is **dominant and generically finite** (by the Hodge Index Theorem at an ample $H$). Therefore:
     1. The positive-dimensional fiber locus $\Delta_{\mathrm{pos}}(X^3) := \{\alpha \in \mathbb{C}^\rho : \dim_{\mathbb{C}} \Phi^{-1}(\alpha) \ge 1\}$ has **codimension $\ge 2$** ($\dim \Delta_{\mathrm{pos}} \le \rho - 2$), and on $\mathbb{Z}^\rho \setminus \Delta_{\mathrm{pos}}(X^3)$, $D^2 = \alpha$ is **unconditionally decidable** (via 0-dimensional Gröbner basis elimination + Rational Root Theorem).
     2. Every fiber satisfies $\dim_{\mathbb{C}} \Phi^{-1}(\alpha) \le \dim_{\mathbb{C}} \mathrm{Sing}(\{F_{X^3} = 0\} \subset \mathbb{P}^{\rho-1}) + 1$.
   - **Complete NO-GO for $D^2 = \alpha$ on Symmetric CICYs & Generic Curve-Only Obstruction [PROVED & VERIFIED BY SYMPY]:**
     * For **every** $m \ge 4$, the symmetric CICY $X^3_{(1,\dots,1)} \subset (\mathbb{P}^1)^m$ satisfies $\mathrm{Sing}(\{F_{X^3} = 0\}) = \{e_1, \dots, e_m\}$ (0-dimensional), and **$D^2 = \alpha$ is unconditionally decidable for ALL $\alpha \in \mathbb{Z}^m$** (every $\alpha \neq 0$ has only finitely many explicitly bounded integer solutions).
     * By Chevalley's Upper Semicontinuity Theorem applied to the proper family of singular loci over the multidegree space $\mathbb{A}^{m(m-3)}$, for a **Zariski-open dense set** of multidegree matrices $D$ in **every** dimension $m \ge 4$ (verified on all 5 charts for $m = 5$, $D = [[1,1,1,1,1],[1,2,3,5,7]]$, and even for degenerate block-positive $D = [[1,1,1,1,1],[1,1,2,2,2]]$), we have $\dim_{\mathbb{C}} \mathrm{Sing}(\{F_{X^3_D} = 0\}) = 0$, so **every fiber $\Phi^{-1}(\alpha)$ of $D^2 = \alpha$ has $\dim_{\mathbb{C}} \Phi^{-1}(\alpha) \le 1$** (at most algebraic curves, never a high-dimensional Diophantine variety).

3. **PROVED & VERIFIED BY SYMPY (NO-GO for Smooth Complete Intersection Fourfolds $X^4 \subset (\mathbb{P}^2)^m$):**
   - For **every** smooth complete intersection fourfold $X^4 \subset (\mathbb{P}^2)^m$ of ample divisors (more generally, every smooth ample complete intersection $X^n \subset \prod_{r=1}^m \mathbb{P}^{a_r}$ with $n = \dim_{\mathbb{C}} X \ge 4$ and $a_r \ge 2$), the **Lefschetz Hyperplane Theorem** forces the restriction map $H^4(\prod \mathbb{P}^{a_r}, \mathbb{Z}) \hookrightarrow H^4(X^n, \mathbb{Z})$ to be **injective** (with torsion-free cokernel).
   - Hence there are **ZERO quotient relations** among $\{h_i^2, h_i h_j\}$ in $H^4(X^n, \mathbb{Z})$! Consequently:
     * **$D^2 = \alpha$** on $X^4 \subset (\mathbb{P}^2)^m$ is decidable in **$\mathbf{P}$** (integer square roots + sign checks).
     * **$D_1 \cup D_2 = \alpha$** on $X^4 \subset (\mathbb{P}^2)^m$ is **UNCONDITIONALLY DECIDABLE** (finite branching over $2^m$ zero-support partitions + integer factorization of a single nonzero entry $\alpha_{ij}$, verified in `work/r4_cicy_threefold_h10.py`).

4. **OPEN (Exact Unprojected $D_1 \cup D_2 = \alpha$ on a Fixed Smooth Projective Threefold $X^3/\mathbb{Q}$):**
   - Unlike $D^2 = \alpha$, the polarized cup product $\Psi : (D_1, D_2) \mapsto D_1 \cup D_2$ on a threefold $X^3$ has $2m$ variables and $m$ equations, so every fiber has $\dim_{\mathbb{C}} \Psi^{-1}(\alpha) \ge m$ and escapes the 0-dimensional singularity obstruction.
   - However, for symmetric CICYs $X^3_{(1,\dots,1)} \subset (\mathbb{P}^1)^m$, $D_1 \cup D_2 = \alpha$ decouples into $(2x_i - X)(2y_i - Y) = T + 2(\alpha_i - B)$ with a single scalar parameter $T$; and for general CICYs $X^3_D \subset (\mathbb{P}^1)^m$, the multidegree matrix $D$ has only $m(m-3) \sim m^2$ parameters versus $\binom{m}{3} \sim m^3/6$ cubic coefficients. Whether a fixed smooth projective threefold $X^3/\mathbb{Q}$ (CICY, toric, or birational-minimal) makes exact unprojected $D_1 \cup D_2 = \alpha$ $\Sigma^0_1$-complete remains **OPEN**.

---

## 1. Complete Intersection Threefolds $X^3 \subset (\mathbb{P}^1)^m$: Cohomology & $\mu(F_{X^3}) \ge 3$

### 1.1 Exact Cubic Form & Permanent Formula [PROVED]

Let $X^3 = D_1 \cap \dots \cap D_{m-3} \subset (\mathbb{P}^1)^m$ ($m \ge 4$) be a smooth complete intersection of ample divisors $D_a \in |\mathcal{O}_{(\mathbb{P}^1)^m}(d_{a,1}, \dots, d_{a,m})|$ ($d_{a,\ell} \in \mathbb{Z}_{>0}$).

- By the **Lefschetz Hyperplane Theorem** ($\dim_{\mathbb{C}} X^3 = 3$), the restriction $H^k((\mathbb{P}^1)^m, \mathbb{Z}) \to H^k(X^3, \mathbb{Z})$ is an isomorphism for $k < 3$ and $\pi_1(X^3) = 1$. Thus $H^2(X^3, \mathbb{Z}) \cong \mathbb{Z}^m$ with basis $h_1, \dots, h_m$ ($h_i^2 = 0$), and $H^{2,0}(X^3) = 0$.
- By **Poincaré duality** (since $H_1(X^3, \mathbb{Z}) = 0$, $H^2$ and $H^4$ are torsion-free), $H^4(X^3, \mathbb{Z}) \cong \mathbb{Z}^m$ with dual basis $e_1, \dots, e_m$ ($\int_{X^3} h_i \cup e_j = \delta_{ij}$).
- In $H^*((\mathbb{P}^1)^m, \mathbb{Z}) = \mathbb{Z}[h_1, \dots, h_m]/(h_1^2, \dots, h_m^2)$, $[X^3] = \prod_{a=1}^{m-3} \left(\sum_{\ell=1}^m d_{a,\ell} h_\ell\right)$. For distinct $1 \le i < j < k \le m$,
  $$c_{ijk} := \int_{X^3} h_i h_j h_k = \left[\prod_{\ell \notin \{i,j,k\}} h_\ell\right] \prod_{a=1}^{m-3} \left(\sum_{\ell=1}^m d_{a,\ell} h_\ell\right) = \mathrm{perm}\!\big(D_{\widehat{\{i,j,k\}}}\big) \ge (m-3)! > 0,$$
  where $D_{\widehat{\{i,j,k\}}}$ is the $(m-3) \times (m-3)$ submatrix of $D = (d_{a,\ell})$ obtained by deleting columns $i, j, k$.
- Thus $F_{X^3}(x_1, \dots, x_m) = 6 \sum_{1 \le i < j < k \le m} c_{ijk} x_i x_j x_k$, and in the dual basis $\{e_i\}$ of $H^4(X^3, \mathbb{Z})$:
  $$\big(D^2\big)_i = 2 \sum_{\substack{1 \le j < k \le m \\ j,k \neq i}} c_{ijk} x_j x_k = \frac{1}{3} \frac{\partial F_{X^3}}{\partial x_i}(x), \qquad \big(D_1 \cup D_2\big)_i = \sum_{\substack{j \neq k \\ j,k \neq i}} c_{ijk} x_j y_k.$$

### 1.2 Breaking the Blowup Obstruction: $\mu(F_{X^3}) \ge 3$ at $m = 5$ [PROVED & VERIFIED BY SYMPY]

**Theorem 1.1 (Exact $\mu$-Dichotomy for CICY Threefolds in $(\mathbb{P}^1)^m$) [PROVED & VERIFIED BY SYMPY].**
1. *For every $m \ge 4$ and every ample CICY $X^3 \subset (\mathbb{P}^1)^m$, $\mu(F_{X^3}) \ge 2$ (since $\mathrm{Hess}(\partial_v F_{X^3})$ has zero diagonal for every $v \in \mathbb{C}^m$, so no nonzero $\mathrm{Hess}(\partial_v F_{X^3})$ can have rank $1$).*
2. *For every $m = 4$ hypersurface $X^3 \subset (\mathbb{P}^1)^4$ of ample multidegree $(d_1, d_2, d_3, d_4)$, and for every symmetric (or rank-$1$ multidegree matrix) CICY $X^3 \subset (\mathbb{P}^1)^m$ ($m \ge 4$), $\mu(F_{X^3}) = 2$.*
3. *For $m = 5$ with $D = \begin{pmatrix} 1 & 1 & 1 & 1 & 1 \\ 1 & 2 & 3 & 5 & 7 \end{pmatrix}$, the smooth CICY threefold $X^3 = D_1 \cap D_2 \subset (\mathbb{P}^1)^5$ satisfies **$\mu(F_{X^3}) \ge 3$ over $\mathbb{C}$**, and achieves full rank $5$ with Lorentzian signature $(1, 4)$ at the ample class $v = (1,1,1,1,1)$.*

*Proof.*
- **(1):** A nonzero symmetric matrix with all diagonal entries $0$ cannot be of the form $u u^T$, hence has rank $\ge 2$. (And $\partial_v F_{X^3} \equiv 0 \implies v = 0$ because $\mathrm{Hess}(\partial_{h_i} F_{X^3})$ has rank $m - 1$ by the Hodge Index Theorem on the smooth complete intersection surface $S_i = X^3 \cap (\{p_i\} \times (\mathbb{P}^1)^{m-1})$.)
- **(2):** When $D$ has rank $1$ (in particular for all $m = 4$), scaling $y_i = x_i / d_{1,i}$ reduces $F_{X^3}$ to a scalar multiple of $e_3(y_1, \dots, y_m)$. At $v_y = (1, -1, 0, \dots, 0)$, $\partial_{v_y} e_3(y) = (y_2 - y_1)(y_3 + \dots + y_m)$ is a product of two independent linear forms, hence has Hessian rank $2$.
- **(3):** For $D = [[1,1,1,1,1],[1,2,3,5,7]]$, `work/r4_cicy_threefold_h10.py` computes the 55 distinct nonzero $3 \times 3$ minors of $\frac{1}{6}\mathrm{Hess}(\partial_v F_{X^3})$ and verifies that on **every** affine chart $v_i = 1$ ($i = 1, \dots, 5$), the Gröbner basis of the ideal generated by these $3 \times 3$ minors over $\mathbb{Q}$ is `[1]`. By Hilbert's Nullstellensatz, no $v \in \mathbb{C}^5 \setminus \{0\}$ has $\mathrm{rank}(\mathrm{Hess}(\partial_v F_{X^3})) \le 2$, proving $\mu(F_{X^3}) \ge 3$ over $\mathbb{C}$. At $v = (1,1,1,1,1)$, direct eigenvalue verification confirms rank $5$ and signature $(1, 4)$ (and similarly rank $6$, signature $(1, 5)$ for $m = 6$). $\square$

*(Geometric Corollary:)* By Round 3 Theorem 1.1, $X^3 = D_1 \cap D_2 \subset (\mathbb{P}^1)^5$ is **birational-minimal** (not a blowup of any smooth threefold along a point or smooth curve) and removes the Rank-$\le 2$ Blowup Obstruction.

---

## 2. Exact $D^2 = \alpha$ on Smooth Projective Threefolds & the Generic 0-Dimensional Singularity Obstruction

### 2.1 Positivity $c_{ijk} > 0$ Does NOT Block Signed-Variable Squaring Gates [PROVED & VERIFIED BY SYMPY]

Before diagnosing the true obstruction for $D^2 = \alpha$, we rule out the naive objection that $c_{ijk} > 0$ forbids negative-sign squaring gates:
- Because $x_i \in \mathbb{Z}$ are **signed** integers, on $X^3_{(1,1,1,1)} \subset (\mathbb{P}^1)^4$ ($c_{ijk} = 1 > 0$), setting $x_2 = a$, $x_3 = 1 - a$, $x_4 = z$ in the first equation $q_1(x) = x_2 x_3 + x_2 x_4 + x_3 x_4 = 0$ yields
  $$q_1(x) = a(1 - a) + a z + (1 - a) z = z - a^2 + a = 0 \;\Longleftrightarrow\; z = a^2 - a,$$
  which is algebraically equivalent to squaring (verified in `work/r4_cicy_threefold_h10.py`).
- Furthermore, applying any unimodular basis change $A \in \mathrm{GL}_m(\mathbb{Z})$ to $H^2(X^3, \mathbb{Z})$ transforms $F_{X^3}$ to $F_{X^3}(Ax)$ with both positive and negative coefficients (and zeros), without changing the integer solvability of $D^2 = \alpha$ or $D_1 \cup D_2 = \alpha$.

### 2.2 General Threefold Dominance & Projective Singularity Bound for $D^2 = \alpha$ [PROVED]

The **true** obstruction to H10 in $D^2 = \alpha$ on generic CICY threefolds is geometric-dimensional, governed by the singular locus of the projective cubic hypersurface $\{F_{X^3} = 0\} \subset \mathbb{P}^{\rho-1}$.

**Theorem 2.1 (Threefold Dominance, Codimension-2 Fiber Locus, & Singularity Bound for $D^2 = \alpha$) [PROVED].**  
*Let $X^3/\mathbb{C}$ be any smooth projective threefold with $H^{2,0}(X^3) = 0$ (or restrict to $N^1(X^3) \cong \mathbb{Z}^\rho$), and let $\Phi : \mathbb{C}^\rho \to \mathbb{C}^\rho$ be the squaring map $D \mapsto D^2 = \frac{1}{3} \nabla F_{X^3}(D)$. Then:*
1. *(Dominance):* For any ample class $H \in N^1(X^3)_{\mathbb{R}}$, the Jacobian $J_\Phi(H) = \frac{1}{3}\mathrm{Hess}(F_{X^3})(H)$ has Lorentzian signature $(1, \rho - 1)$ by the Hodge Index Theorem, so $\det(J_\Phi(H)) \neq 0$. Thus $\Phi$ is **dominant and generically finite**.
2. *(Codimension-$\ge 2$ Positive-Fiber Locus & Generic Decidability):* The locus $\Delta_{\mathrm{pos}}(X^3) := \{\alpha \in \mathbb{C}^\rho : \dim_{\mathbb{C}} \Phi^{-1}(\alpha) \ge 1\}$ has Zariski closure of dimension **$\le \rho - 2$**. On the dense open complement $\mathbb{Z}^\rho \setminus \Delta_{\mathrm{pos}}(X^3)$, deciding $\exists D \in \mathbb{Z}^\rho : D^2 = \alpha$ is **unconditionally decidable** (compute a lex Gröbner basis of the 0-dimensional ideal $(\Phi(x) - \alpha)$, extract the univariate elimination polynomials $f_i(x_i) \in \mathbb{Z}[x_i]$, and test all finitely many integer roots via the Rational Root Theorem).
3. *(Projective Singularity Bound):* For **every** $\alpha \in \mathbb{C}^\rho$,
   $$\dim_{\mathbb{C}} \Phi^{-1}(\alpha) \;\le\; \dim_{\mathbb{C}} \mathrm{Sing}\big(\{F_{X^3} = 0\} \subset \mathbb{P}^{\rho-1}\big) + 1.$$
   In particular, if $\{F_{X^3} = 0\}$ is smooth ($\mathrm{Sing} = \emptyset$), then $\Phi$ is a **finite morphism** and $D^2 = \alpha$ is unconditionally decidable for **all** $\alpha \in \mathbb{Z}^\rho$.

*Proof.*
- **(1):** Standard from $\mathrm{Hess}(F_{X^3})(H) = 6 Q_H$ and the Hodge Index Theorem on a smooth ample surface $S \in |kH|$.
- **(2):** Let $Z$ be an irreducible component of $\overline{\Delta_{\mathrm{pos}}(X^3)}$. By Chevalley's theorem on fiber dimensions, $\dim \Phi^{-1}(Z) \ge \dim Z + 1$. Since $\Phi$ is dominant and $Z \subsetneq \mathbb{C}^\rho$ is proper, $\Phi^{-1}(Z) \subsetneq \mathbb{C}^\rho$, so $\dim \Phi^{-1}(Z) \le \rho - 1$, giving $\dim Z \le \rho - 2$. For $\alpha \notin \Delta_{\mathrm{pos}}(X^3)$, $\Phi^{-1}(\alpha)$ is 0-dimensional, so elimination yields nonzero univariate polynomials $f_i(x_i) \in \mathbb{Z}[x_i]$ whose integer roots bound all solutions.
- **(3):** Homogenize $\Phi(x) = \alpha t^2$ in $\mathbb{P}^\rho$ to get the projective closure $\overline{V_\alpha}$ of $V_\alpha = \Phi^{-1}(\alpha)$. Intersecting with the hyperplane at infinity $\{t = 0\}$ reduces dimension by at most $1$, and $\overline{V_\alpha} \cap \{t = 0\} \subseteq \{[x] \in \mathbb{P}^{\rho-1} : \nabla F_{X^3}(x) = 0\} = \mathrm{Sing}(\{F_{X^3} = 0\})$. Hence $\dim V_\alpha \le \dim \mathrm{Sing}(\{F_{X^3} = 0\}) + 1$. $\square$

### 2.3 Complete Decidability for Symmetric CICYs & Generic Curve-Only Obstruction for $X^3_D \subset (\mathbb{P}^1)^m$ [PROVED & VERIFIED BY SYMPY]

**Theorem 2.2 (NO-GO for $D^2 = \alpha$ on Symmetric CICYs & Generic CICY Singularity Obstruction) [PROVED & VERIFIED BY SYMPY].**
1. *(Symmetric CICYs — Complete Decidability):* For **every** $m \ge 4$, on the symmetric CICY threefold $X^3_{(1,\dots,1)} \subset (\mathbb{P}^1)^m$ ($F_{X^3} = 6(m-3)!\, e_3(x_1, \dots, x_m)$):
   - $\mathrm{Sing}(\{e_3(x_1, \dots, x_m) = 0\} \subset \mathbb{P}^{m-1}) = \{e_1, \dots, e_m\}$ (exactly $m$ isolated points, dimension $0$).
   - **The exact equation $D^2 = \alpha$ ($\alpha \in \mathbb{Z}^m$) is unconditionally decidable for ALL $\alpha \in \mathbb{Z}^m$** (every $\alpha \neq 0$ has only finitely many explicitly bounded integer solutions).
2. *(Generic CICYs — Curve-Only Obstruction):* For **every** $m \ge 4$, there is a nonempty **Zariski-open dense subset** $U_m \subset \mathbb{A}^{m(m-3)}$ of multidegree matrices $D$ such that for every smooth CICY $X^3_D \subset (\mathbb{P}^1)^m$ with $D \in U_m$:
   $$\dim_{\mathbb{C}} \mathrm{Sing}\big(\{F_{X^3_D} = 0\} \subset \mathbb{P}^{m-1}\big) = 0 \implies \forall \alpha \in \mathbb{C}^m,\; \dim_{\mathbb{C}} \Phi^{-1}(\alpha) \le 1.$$
   (Verified explicitly on all 5 affine charts in `work/r4_cicy_threefold_h10.py` for $m = 5$ with $D = [[1,1,1,1,1],[1,2,3,5,7]]$ and even for degenerate block-positive $D = [[1,1,1,1,1],[1,1,2,2,2]]$: in every case $\mathrm{Sing}(\{F_{X^3_D} = 0\}) = \{e_1, \dots, e_5\}$.)

*Proof.*
- **(1, Singularity locus):** Let $S = e_1(x)$ and $P = e_2(x)$. Then $\partial_{x_i} e_3(x) = e_2(\hat x_i) = P - x_i(S - x_i) = x_i^2 - S x_i + P = 0$ for all $i = 1, \dots, m$. Thus every $x_i$ is one of the at most two roots $r_1, r_2$ of $t^2 - St + P = 0$ ($r_1 + r_2 = S$, $r_1 r_2 = P$).
  * If $r_1 = r_2$: $m r_1 = 2 r_1 \implies (m - 2)r_1 = 0 \implies r_1 = 0 \implies x = 0$.
  * If $r_1 \neq r_2$ with $a$ coordinates equal to $r_1$ and $b = m - a$ equal to $r_2$: $(a - 1)r_1 + (b - 1)r_2 = 0$. If $a = 1$, then $(m-2)r_2 = 0 \implies r_2 = 0$, giving a coordinate point $e_i$ (similarly for $b = 1$). If $a, b \ge 2$, substituting $r_2 = -\frac{a-1}{b-1} r_1$ into $e_2(x) = r_1 r_2$ yields $-\frac{m}{2}(a-1)(b-1) = -(a-1)(b-1) \implies m = 2$, contradiction since $m \ge 4$.
  Hence $\mathrm{Sing}(\{e_3 = 0\}) = \{e_1, \dots, e_m\}$.
- **(1, Unconditional decidability of $D^2 = \alpha$):** Rescaling $\alpha$ by $2(m-3)!$, the system is $x_i^2 - S x_i + (P - \alpha_i) = 0$ ($i = 1, \dots, m$). Summing over $i = 1, \dots, m$ and using $\sum x_i^2 = S^2 - 2P$ yields
  $$(m - 2) P = \sum_{i=1}^m \alpha_i \implies P = \frac{1}{m-2}\sum_{i=1}^m \alpha_i \quad \text{(uniquely fixed by $\alpha$!)}.$$
  Each discriminant $\Delta_i := S^2 - 4(P - \alpha_i)$ must be an integer square $d_i^2$ ($d_i \ge 0$).
  * *Case A ($\exists i, j$ with $\alpha_i \neq \alpha_j$):* Then $d_i^2 - d_j^2 = 4(\alpha_i - \alpha_j) \neq 0$, which has only finitely many integer solutions $(d_i, d_j)$, immediately bounding $S^2 = d_i^2 + 4(P - \alpha_i)$ and hence every $x_k = (S \pm d_k)/2$.
  * *Case B ($\alpha_1 = \dots = \alpha_m = c$):* If $c = 0$, $x = (1, 0, \dots, 0)$ is a solution. If $c \neq 0$, then $P = \frac{m}{m-2}c$, so every $x_i$ is an integer root of $t^2 - St + \frac{2c}{m-2} = 0$; hence $x_i \mid \frac{2c}{m-2}$ (finitely many divisors!), bounding all solutions.
- **(2):** The universal singular locus $\mathcal{S} = \{(D, [x]) \in \mathbb{A}^{m(m-3)} \times \mathbb{P}^{m-1} : \nabla_x F_D(x) = 0\} \to \mathbb{A}^{m(m-3)}$ is a projective (hence proper) morphism. By Chevalley's Upper Semicontinuity Theorem, the set $U_m := \{D : \dim \mathcal{S}_D \le 0\}$ is Zariski-open in $\mathbb{A}^{m(m-3)}$. By (1), $D_0 = \mathbf{1}_{(m-3)\times m} \in U_m$, so $U_m$ is nonempty and dense. Applying Theorem 2.1(3) gives $\dim_{\mathbb{C}} \Phi^{-1}(\alpha) \le 1$ for all $D \in U_m$ and all $\alpha \in \mathbb{C}^m$. $\square$

---

## 3. Polarized $D_1 \cup D_2 = \alpha$ on CICY Threefolds $X^3 \subset (\mathbb{P}^1)^m$ [OPEN]

Unlike $D^2 = \alpha$, the polarized cup product $\Psi : (D_1, D_2) \mapsto D_1 \cup D_2$ maps $\mathbb{C}^m \times \mathbb{C}^m \to \mathbb{C}^m$, so **every** fiber $\Psi^{-1}(\alpha)$ has $\dim_{\mathbb{C}} \Psi^{-1}(\alpha) \ge m$, completely bypassing Theorem 2.1–2.2!

- **Symmetric CICYs $X^3_{(1,\dots,1)} \subset (\mathbb{P}^1)^m$ [PROVED Identity / Verified by SymPy]:** Writing $X = \sum x_i$, $Y = \sum y_i$, $B = \sum_{j \neq k} x_j y_k$, the system $\sum_{j \neq k,\, j,k \neq i} x_j y_k = \beta_i$ satisfies
  $$(m - 2) B = \sum_{i=1}^m \beta_i, \qquad (2 x_i - X)(2 y_i - Y) = T + 2(\beta_i - B) \quad (i = 1, \dots, m),$$
  where $T := X Y - 2 B$ is a single scalar parameter (verified in `work/r4_cicy_threefold_h10.py` for $m = 4, 5, 6$). Because all $m$ equations couple only through the single scalar $T$ and global sums $X, Y$, there are no pairwise variable-to-variable squaring gates.
- **Non-Symmetric CICYs $X^3_D \subset (\mathbb{P}^1)^m$ [OPEN]:** The multidegree matrix $D$ supplies $m(m-3) \sim m^2$ parameters to generate $\binom{m}{3} \sim m^3/6$ permanent coefficients $c_{ijk} > 0$. Whether a fixed non-symmetric CICY threefold $X^3 \subset \prod \mathbb{P}^{n_r}$ (or a minimal toric / Calabi–Yau threefold) admits an exact unprojected H10 encoding into $D_1 \cup D_2 = \alpha$ remains **OPEN**.

---

## 4. Alternative Route — Complete Intersection Fourfolds $X^4 \subset (\mathbb{P}^2)^m$ [PROVED NO-GO]

We now ruthlessly evaluate the fourfold route $X^4 \subset (\mathbb{P}^2)^m$ and prove it **fails unconditionally** for exact $D^2 = \alpha$ and $D_1 \cup D_2 = \alpha$, because the Lefschetz Hyperplane Theorem *forbids* quotient relations in middle cohomology $H^4(X^4, \mathbb{Z})$.

**Theorem 4.1 (Lefschetz Injectivity No-Go for Ample Complete Intersection $n$-Folds, $n \ge 4$) [PROVED & VERIFIED BY SYMPY].**  
*Let $X^n = D_1 \cap \dots \cap D_c \subset \prod_{r=1}^m \mathbb{P}^{a_r}$ be any smooth complete intersection of ample divisors with $n = \dim_{\mathbb{C}} X^n \ge 4$ and $a_r \ge 2$ for all $r$ (in particular, any smooth complete intersection fourfold $X^4 \subset (\mathbb{P}^2)^m$). Then:*
1. *(Zero Quotient Relations in $H^4$):* The restriction map $H^4\!\left(\prod_{r=1}^m \mathbb{P}^{a_r}, \mathbb{Z}\right) \longrightarrow H^4(X^n, \mathbb{Z})$ is **injective** with torsion-free cokernel. Hence the $\binom{m+1}{2}$ classes $\{h_i^2 : 1 \le i \le m\} \cup \{h_i h_j : 1 \le i < j \le m\}$ are **linearly independent** in $H^4(X^n, \mathbb{Z})$.
2. *($D^2 = \alpha$ in $\mathbf{P}$):* On input $\alpha \in H^4(X^n, \mathbb{Z})$, deciding $\exists D \in H^2(X^n, \mathbb{Z}) : D^2 = \alpha$ is in **$\mathbf{P}$**.
3. *($D_1 \cup D_2 = \alpha$ Unconditionally Decidable):* On input $\alpha \in H^4(X^n, \mathbb{Z})$, deciding $\exists D_1, D_2 \in H^2(X^n, \mathbb{Z}) : D_1 \cup D_2 = \alpha$ is **unconditionally decidable** (solvable in $\mathbf{NP}$ / integer-factoring time for fixed $m$).

*Proof.*
- **(1):** By the Lefschetz Hyperplane Theorem applied inductively to each ample hyperplane section, since $n = \dim_{\mathbb{C}} X^n \ge 4$, the restriction map $H^k(\prod \mathbb{P}^{a_r}, \mathbb{Z}) \to H^k(X^n, \mathbb{Z})$ is an isomorphism for $k < n$ (in particular for $k = 2$, so $H^2(X^n, \mathbb{Z}) = \bigoplus_{i=1}^m \mathbb{Z} h_i$) and **injective with torsion-free cokernel** for $k = n$ (so injective for $k = 4 \le n$). Since $a_r \ge 2$, $h_i^2 \neq 0$ and $\{h_i^2, h_i h_j\}$ is a $\mathbb{Z}$-basis of $H^4(\prod \mathbb{P}^{a_r}, \mathbb{Z})$, hence linearly independent in $H^4(X^n, \mathbb{Z})$.
- **(2):** If $\alpha \notin \mathrm{im}(H^4(\prod \mathbb{P}^{a_r}, \mathbb{Z}))$, answer NO (checked in $\mathbf{P}$ via fixed lattice coordinates). Otherwise write $\alpha = \sum_i \alpha_{ii} h_i^2 + \sum_{i<j} \alpha_{ij} h_i h_j$. Then $D^2 = \alpha \iff x_i^2 = \alpha_{ii}$ and $2 x_i x_j = \alpha_{ij}$ for all $i, j$. Taking integer square roots $s_i = \sqrt{\alpha_{ii}}$ and checking the signs $\epsilon_i \in \{\pm 1\}$ via $2 (\epsilon_i s_i)(\epsilon_j s_j) = \alpha_{ij}$ (connected components of the nonzero graph) runs in polynomial time.
- **(3):** $D_1 \cup D_2 = \alpha$ is equivalent to $x_i y_i = \alpha_{ii}$ ($1 \le i \le m$) and $x_i y_j + x_j y_i = \alpha_{ij}$ ($1 \le i < j \le m$).
  * *Case 1 ($\exists i_0$ with $\alpha_{i_0 i_0} \neq 0$):* There are finitely many divisor pairs $(x_{i_0}, y_{i_0})$ with $x_{i_0} y_{i_0} = \alpha_{i_0 i_0}$. For each such pair and each $j \neq i_0$: if $\alpha_{jj} = 0$, then $(x_j, y_j) \in \{(0, \alpha_{i_0 j}/x_{i_0}), (\alpha_{i_0 j}/y_{i_0}, 0)\}$ (at most $2$ integer candidates); if $\alpha_{jj} \neq 0$, substituting $y_j = \alpha_{jj}/x_j$ into $x_{i_0} y_j + y_{i_0} x_j = \alpha_{i_0 j}$ gives the quadratic $(y_{i_0} x_j)^2 - \alpha_{i_0 j}(y_{i_0} x_j) + \alpha_{i_0 i_0}\alpha_{jj} = 0$ (at most $2$ integer candidates). Checking at most $2^{m-1}$ combinations per divisor of $\alpha_{i_0 i_0}$ decides existence.
  * *Case 2 ($\alpha_{ii} = 0$ for all $i$):* Then for every $i$, $x_i = 0$ or $y_i = 0$. Branch over all $2^m$ partitions $\{1, \dots, m\} = I_x \sqcup I_y$ ($y_i = 0$ on $I_x$, $x_j = 0$ on $I_y$). Within $I_x$ and $I_y$ we must have $\alpha_{ij} = 0$; across $I_x \times I_y$ we need $x_i y_j = \alpha_{ij}$. If all cross entries are $0$, $x = y = 0$ works; otherwise pick any nonzero $\alpha_{i_0 j_0}$, iterate over all finitely many divisors $x_{i_0} \mid \alpha_{i_0 j_0}$, which uniquely determines $y_j = \alpha_{i_0 j}/x_{i_0}$ ($\forall j \in I_y$) and $x_i = \alpha_{i j_0}/y_{j_0}$ ($\forall i \in I_x$), and verify all remaining equations.
  This complete decision algorithm is implemented and tested in `work/r4_cicy_threefold_h10.py`. $\square$

*(Structural Lesson — The Dimension-3 Sweet Spot:)* To obtain nontrivial quotient relations in $H^4(X, \mathbb{Z})$ from an ample complete intersection $X \subset \prod \mathbb{P}^{a_r}$, one **must** have $\dim_{\mathbb{C}} X = 3$. On a fourfold $X^4$, any nontrivial degree-2 relations in $H^4(X^4, \mathbb{Z})$ must come from non-complete-intersection geometry (e.g., Stanley–Reisner relations of a smooth toric fourfold, blowups, or products $X^3 \times \mathbb{P}^1$).

---

## 5. Updated Round 4 Master Status Table

| Problem / Route | Host $X$ | Verdict / Complexity | Status |
| :--- | :--- | :--- | :--- |
| Breaking Blowup Obstruction ($\mu(F_{X^3}) \ge 3$) | $X^3 = D_1 \cap D_2 \subset (\mathbb{P}^1)^5$ ($D = [[1^5],[1,2,3,5,7]]$) | **$\mu(F_{X^3}) \ge 3$ over $\mathbb{C}$**, full rank $5$, sig $(1,4)$ | **PROVED & SYMPY** |
| Signed-variable squaring gate with $c_{ijk} > 0$ | $X^3 \subset (\mathbb{P}^1)^m$ ($m \ge 4$) | **POSSIBLE** ($z = a^2 - a$ via $x_2=a, x_3=1-a, x_4=z$) | **PROVED & SYMPY** |
| Exact $D^2 = \alpha$ on symmetric CICYs | $X^3_{(1,\dots,1)} \subset (\mathbb{P}^1)^m$ ($\forall m \ge 4$) | **UNCONDITIONALLY DECIDABLE** ($\forall \alpha \in \mathbb{Z}^m$) | **PROVED (NO-GO)** |
| Exact $D^2 = \alpha$ on generic CICYs | $X^3_D \subset (\mathbb{P}^1)^m$ ($D \in U_m$ Zariski-open) | **$\dim \mathrm{Sing}(F=0) = 0 \implies \dim \Phi^{-1}(\alpha) \le 1$** (curves only) | **PROVED & SYMPY** |
| Exact $D^2 = \alpha$ & $D_1 \cup D_2 = \alpha$ on fourfolds | $X^4 \subset (\mathbb{P}^2)^m$ (any ample CICY, $n \ge 4$) | **$D^2 \in \mathbf{P}$; $D_1 \cup D_2$ DECIDABLE** (Lefschetz injectivity) | **PROVED (NO-GO)** |
| Exact unprojected $D_1 \cup D_2 = \alpha$ | Fixed smooth proj. 3-fold $X^3/\mathbb{Q}$ (non-sym CICY / toric / minimal) | **$\dim \Psi^{-1}(\alpha) \ge m$** (escapes Sing-dim obstruction) | **OPEN** |
