# Existential Rank of $\mathbb{Q}$, Uniform Isolated Points on Curves, and the Manin Decidability Hierarchy

> **Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00905`.
>
> **Standing arithmetic inputs (treated as proved):** Bhargava–Burungale (`arXiv:2611.16130`: $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$, hence $\mathrm{H10}(\mathbb{Q})$ is $\Sigma^0_1$-complete; `arXiv:2612.08971`: $\mathbb{Z}$ is Diophantine in every totally real number field) and Fehm–Hu (`arXiv:2612.13457`: $\operatorname{rk}^{\exists}(\mathbb{Q}) \le 1 + \operatorname{rk}^{\exists,3}(\mathbb{Q}) < \infty$).
>
> **Conditional provenance:** `hexagon:2612.00905` (Goel, *Isolated Points on Curves Are Uniformly Bounded with Effective Heights in Every Degree*) is an AI-assisted preprint that has not been independently audited. Every theorem below that invokes a claim from `hexagon:2612.00905` is explicitly labelled **Conditional on `hexagon:2612.00905`** together with the exact theorem used.

---

## Overview

Two recent developments sharpen opposite ends of the Diophantine decidability hierarchy over number fields:

1. **Finite existential rank of $\mathbb{Q}$ (`arXiv:2612.13457`, Fehm–Hu):** Every Diophantine (equivalently, computably enumerable) subset $D \subseteq \mathbb{Q}^n$, for *arbitrary* arity $n \ge 1$, admits an existential ring definition with at most $R_{\mathbb{Q}} := \operatorname{rk}^{\exists}(\mathbb{Q}) \le 1 + \operatorname{rk}^{\exists,3}(\mathbb{Q}) < \infty$ existential quantifiers (with the unoptimized explicit upper bound $R_{\mathbb{Q}} \le 2801$). The proof bypasses Harvey Friedman's open question on injective polynomials $\mathbb{Q}^2 \to \mathbb{Q}$ by constructing polynomial maps $g_n \colon \mathbb{Q}^n \to \mathbb{Q}$ with *computably finite fibers* from the radical height estimate of Bhargava–Burungale (`arXiv:2611.16130`, Proposition 3.1).
2. **Uniform boundedness and effective heights for isolated points on curves (`hexagon:2612.00905`, Goel):** Conditional on the 2026 uniform Lang, uniform torsion, effective Faltings, and hyperbolic height framework, every smooth projective curve $C/K$ of genus $g \ge 2$ over a number field $K$ of degree $\le D$ has at most $B_{\mathrm{iso}}^{\le d}(g, d, D)$ isolated closed points of degree $\le d$, all satisfying an explicit computable Weil height bound $H_{\mathrm{eff}}(g, d, D, \Gamma, |\Delta_{K_1}|)$ with no restriction on $\operatorname{rk} \operatorname{Jac}(C)(K)$ (including Ueno points in rank-$0$ abelian translates), together with higher-dimensional bounded-degree Bombieri–Lang bounds.

This package develops the crossover between these two results and the Manin Diophantine decidability programme (projective-scheme solvability, bilinear solvability `hexagon:2612.00484`, closing loci, and the genus-one/special-core hierarchy):

- **Unconditionally (Theorems 1–2):** We upgrade Fehm–Hu's finite existential rank of $\mathbb{Q}$ to a **uniform-dimension projective-hypersurface compression theorem** (every c.e. $D \subseteq \mathbb{Q}^n$, for arbitrary $n$, is the rational-point locus of a family of projective hypersurfaces $V_{\mathbf{x}} \subset \mathbb{P}^{N_{\mathrm{proj}}}_{\mathbb{Q}}$ of fixed ambient dimension $N_{\mathrm{proj}} = 8(R_{\mathbb{Q}} + 1)$ disjoint from $\{Z_0 = 0\}$), via an explicit pair of $\mathbb{Q}$-anisotropic quaternary quadratic forms covering $\mathbb{Q} = 12(\mathbb{Z}_{(2)} \cap \mathbb{Z}_{(3)}) + 65(\mathbb{Z}_{(5)} \cap \mathbb{Z}_{(13)})$. We also prove a **quantifier-degree trade-off**: existential degree collapses uniformly in all but one existential variable $y$ (where $\deg_y = O(n)$), contrasting with the quadratic decidability wall and showing that Harvey Friedman's injective-polynomial conjecture eliminates the remaining $O(n)$ degree growth.
- **Conditionally on `hexagon:2612.00905` (Theorems 3–6):** We show that the Fermat-type family $g_2(X,Y) = X^5 - a Y^5$ ($a \in K^\times \setminus (K^\times)^5$) yields **uniformly bounded computably finite fibers** over *every* number field $K$, extending Fehm–Hu's finite existential rank theorem to **every number field $K$ with the DPRM property**—and in particular to **every totally real number field** (via `arXiv:2612.08971`). On the geometric side, we establish the **bounded-degree decidability and genus-one re-entry dichotomy** for curves of genus $g \ge 2$ (showing unconditionally that finiteness of quadratic points on non-hyperelliptic genus-$3$ curves is Turing-equivalent to the elliptic-rank oracle $\mathrm{G1}$, and conditionally on `hexagon:2612.00905` that non-emptiness and exact enumeration reduce to $\mathrm{G1}$), prove a **fiber-dimension $\ge 2$ wall** for $\Sigma^0_1$-complete projective families without assuming $abc$, and derive a **bounded-degree special-core obstruction** for general-type projective families.

---

## Summary of Results

| # | Result | Status / Dependencies | Core Statement |
|---|---|---|---|
| **Theorem 1** | Uniform-Dimension Projective-Hypersurface Compression over $\mathbb{Q}$ | **Unconditional** (`arXiv:2612.13457`, `arXiv:2611.16130`) | Every c.e. $D \subseteq \mathbb{Q}^n$ ($n \ge 1$ arbitrary) is defined by a single affine equation in $\le R_{\mathbb{Q}}+1$ unknowns and by $V_{\mathbf{x}}(\mathbb{Q}) \neq \emptyset$ for a projective hypersurface family $V_{\mathbf{x}} \subset \mathbb{P}^{N_{\mathrm{proj}}}_{\mathbb{Q}}$ of fixed ambient dimension $N_{\mathrm{proj}} = 8(R_{\mathbb{Q}}+1)$ (independent of $n, D$) with $V_{\mathbf{x}}(\mathbb{Q}) \cap \{Z_0 = 0\} = \emptyset$. |
| **Theorem 2** | Universal Existential-Degree Collapse & Friedman Separation | **Unconditional** (`arXiv:2612.13457`, `arXiv:2611.16130`) | There exist absolute $R_0, d_0$ independent of $n, D$ such that every c.e. $D \subseteq \mathbb{Q}^n$ has a single-equation definition $\exists y \in \mathbb{Q}\, \exists \mathbf{u} \in \mathbb{Q}^{R_0}\, P_D(\mathbf{x}, y, \mathbf{u}) = 0$ with $\deg_{\mathbf{u}}(P_D) \le d_0$ and $\deg_y(P_D) = O(n)$. Contrasts with the quadratic wall ($\deg_{\mathbf{y}} \le 2$ always decidable) and degree-$4$ unbounded-unknown capture; an injective polynomial $\mathbb{Q}^2 \to \mathbb{Q}$ removes the $O(n)$ growth in $\deg_y$. |
| **Theorem 3** | Uniformly Bounded Computably Finite Fibers & Finite Existential Rank for DPRM Number Fields | **Conditional on `hexagon:2612.00905`** (Theorems 1 & 2) | For every number field $K$ of degree $D$ and $a \in K^\times \setminus (K^\times)^5$, $g_2(X,Y) = X^5 - a Y^5$ and its iterates $g_n \colon K^n \to K$ have computably finite fibers with $|g_n^{-1}(z)| \le B_{\mathrm{iso}}^{\le 1}(6,1,D)^{n-1}$ uniformly in $z \in K$. Hence every number field $K$ with the DPRM property—including every totally real number field (`arXiv:2612.08971`)—satisfies $\operatorname{rk}^{\exists}(K) \le 1 + \operatorname{rk}^{\exists,3}(K) < \infty$. |
| **Theorem 4** | Bounded-Degree Curve Decidability & Genus-One Re-Entry at $d = 2$ | **Parts (1) & (3) Conditional on `hexagon:2612.00905`** (Theorems 1 & 2); **Part (2) Unconditional** | (1) For $g \ge 2$ and $d < \min(\gamma_{\overline{K}}(C), \mu_K(\operatorname{Jac}(C)))$, $C(\le d; K)$ is effectively computable and uniformly bounded. (2) Unconditionally, finiteness of $C(\le 2; K)$ on pointed non-hyperelliptic genus-$3$ curves over $K$ is Turing-equivalent to the elliptic positive-rank oracle $\mathrm{G1}_K$ (via an explicit plane-quartic reduction). (3) Conditionally on `hexagon:2612.00905` Theorem 2, exact enumeration when finite reduces to $\mathrm{G1}_K$ on pointed curves (and non-emptiness + exact enumeration reduce to $\mathrm{H10}_{g=1}(K) \oplus \mathrm{G1}_K$ on unpointed curves). |
| **Theorem 5** | Fiber-Dimension Wall for Curve-Fibered Closing Loci | **Conditional on `hexagon:2612.00905`** (Theorems 1 & 2) | In any family $\pi \colon \mathcal{X} \to S$ over $K$ with smooth genus-$\ge 2$ curve fibers, $K$-rational solvability ($d=1$) and sub-threshold degree-$\le d$ solvability are decidable with uniformly bounded fiber size. No $\Sigma^0_1$-complete projective closing locus can have genus-$\ge 2$ curve fibers; with finite $\Sha[p^\infty]$ for genus $1$, $\Sigma^0_1$-completeness forces fiber dimension $\ge 2$ without assuming $abc$. |
| **Theorem 6** | Bounded-Degree Special-Core Obstruction for General-Type Families | **Conditional on `hexagon:2612.00905`** (Theorem 4) | For projective families $\{X_s \subset \mathbb{P}^N_K\}$ of general type ($\dim \ge 2$, degree $\le \sigma$) whose symmetric powers $\operatorname{Sym}^e (X_s)_{\mathbb{C}}$ ($1 \le e \le d$) are Brody hyperbolic, degree-$\le d$ point existence is decidable and uniformly bounded. Any projective family realizing a $\Sigma^0_1$-complete set (including Theorem 1's uniform-dimension family) must fail Brody hyperbolicity on infinitely many solvable fibers. |

---

## 1. Preliminaries and Notation

For a field $k$ and a subset $D \subseteq k^n$, following Daans–Dittmann–Fehm and Fehm–Hu (`arXiv:2612.13457`), the *existential rank* $\operatorname{rk}^{\exists}_k(D)$ is the infimum over $m \ge 0$ such that
$$D = \bigl\{\mathbf{x} \in k^n : k \models \exists y_1, \dots, y_m \, \theta(\mathbf{x}, \mathbf{y})\bigr\}$$
for a quantifier-free formula $\theta$ in the ring language $\{+, -, \cdot, 0, 1\}$ with parameters from $k$. We set $\operatorname{rk}^{\exists, n}(k) := \sup \{\operatorname{rk}^{\exists}_k(D) : D \subseteq k^n \text{ Diophantine}\}$ and $\operatorname{rk}^{\exists}(k) := \sup_{n \ge 1} \operatorname{rk}^{\exists, n}(k)$.

A field $k$ (equipped with a computable presentation) has the **DPRM property** if every computably enumerable subset $D \subseteq k^n$ ($n \ge 1$) is Diophantine in $k$. By Bhargava–Burungale (`arXiv:2611.16130`, `arXiv:2612.08971`), $\mathbb{Q}$ and every totally real number field $K$ have the DPRM property.

A polynomial map $g \colon k^n \to k$ has **computably finite fibers** if there is an algorithm that, on input $z \in k$, outputs the finite list $F_z := \{\mathbf{x} \in k^n : g(\mathbf{x}) = z\}$ and halts. By Fehm–Hu (`arXiv:2612.13457`, Proposition 2.1 and Remark 2.3), if an infinite computable field $k$ with the DPRM property admits a polynomial map $g_2 \colon k^2 \to k$ with computably finite fibers, then iterating $g_{n+1}(X_1, \dots, X_{n+1}) := g_2(g_n(X_1, \dots, X_n), X_{n+1})$ yields computably finite fibers for every $n \ge 2$, and
$$\operatorname{rk}^{\exists}(k) \;\le\; 1 + \operatorname{rk}^{\exists, 3}(k) \;<\; \infty.$$

For a smooth projective geometrically integral curve $C$ of genus $g \ge 2$ over a number field $K$:
- $C(\le d; K) := \{x \in C \text{ closed} : [K(x) : K] \le d\}$ denotes the set of closed points of degree at most $d$ over $K$.
- A closed point $x \in C$ of degree $e = [K(x) : K]$ is **$K$-isolated** (in the sense of Bourdon–Ejder–Liu–Odumodu–Viray and `hexagon:2612.00905`) if the effective divisor $[x] \in \operatorname{Sym}^e C(K)$ does not belong to any positive-dimensional $K$-rational complete linear system $|D| \cong \mathbb{P}^r_K \subseteq \operatorname{Sym}^e C$ ($r \ge 1$) and its image in $W_e^{\operatorname{Pic}^e}(C)$ does not lie in any positive-rank $K$-abelian-subvariety translate $[E] + A \subseteq W_e^{\operatorname{Pic}^e}(C)$ ($\dim A \ge 1$, $\operatorname{rk} A(K) \ge 1$).
- $\gamma_{\overline{K}}(C)$ denotes the geometric gonality of $C$ (the minimal degree of a non-constant morphism $C_{\overline{K}} \to \mathbb{P}^1_{\overline{K}}$).
- $\mu_K(\operatorname{Jac}(C)) := \min\{\dim A : 0 \neq A \subseteq \operatorname{Jac}(C) \text{ is a $K$-abelian subvariety}\}$.
- $\mathrm{G1}_K$ denotes the decision problem of determining, given a Weierstrass elliptic curve $E/K$, whether $\operatorname{rk} E(K) \ge 1$.

---

## 2. Unconditional Crossover Theorems (`arXiv:2612.13457` × Manin Programme)

### Lemma 2.1 (Explicit Anisotropic Quaternary Quadric Covering of $\mathbb{Q}$)

Define the rings $R_1 := \mathbb{Z}_{(2)} \cap \mathbb{Z}_{(3)}$ and $R_2 := \mathbb{Z}_{(5)} \cap \mathbb{Z}_{(13)}$, and the two quaternary quadratic forms over $\mathbb{Z}$:
$$Q_1(A, U, V, W) := A^2 + U^2 - 3 V^2 - 3 W^2,$$
$$Q_2(B, U', V', W') := B^2 + 5 (U')^2 - 13 (V')^2 - 65 (W')^2.$$
Then:
1. $Q_1$ is anisotropic over $\mathbb{Q}_3$ (hence over $\mathbb{Q}$), and $Q_2$ is anisotropic over $\mathbb{Q}_{13}$ (hence over $\mathbb{Q}$).
2. For every $t \in R_1$, the equation $Q_1(12 t, u, v, w) = 1$ has a solution $(u, v, w) \in \mathbb{Q}^3$.
3. For every $s \in R_2$, the equation $Q_2(65 s, u', v', w') = -13$ has a solution $(u', v', w') \in \mathbb{Q}^3$.
4. Every $y \in \mathbb{Q}$ can be written as $y = 12 t + 65 s$ with $t \in R_1$ and $s \in R_2$.

**Proof.**
1. *Anisotropy of $Q_1$ over $\mathbb{Q}_3$:* Suppose $Q_1(A, U, V, W) = 0$ with $(A, U, V, W) \in \mathbb{Z}_3^4$ primitive. Reducing modulo $3$ gives $A^2 + U^2 \equiv 0 \pmod{3}$. Since $-1$ is a non-square modulo $3$, we have $3 \mid A$ and $3 \mid U$. Then $9 \mid (A^2 + U^2)$, so $3 \mid (V^2 + W^2)$, forcing $3 \mid V$ and $3 \mid W$, contradicting primitivity.
   *Anisotropy of $Q_2$ over $\mathbb{Q}_{13}$:* Suppose $Q_2(B, U', V', W') = 0$ with $(B, U', V', W') \in \mathbb{Z}_{13}^4$ primitive. Reducing modulo $13$ gives $B^2 + 5(U')^2 \equiv 0 \pmod{13}$. The Legendre symbol satisfies
   $$\left(\frac{-5}{13}\right) = \left(\frac{8}{13}\right) = \left(\frac{2}{13}\right) = (-1)^{(13^2 - 1)/8} = -1,$$
   so $13 \mid B$ and $13 \mid U'$. Dividing by $13$ yields $(V')^2 + 5(W')^2 \equiv 0 \pmod{13}$, forcing $13 \mid V'$ and $13 \mid W'$, contradicting primitivity.

2. *Solvability of $Q_1(12 t, u, v, w) = 1$ for $t \in R_1$:* Rewrite the equation as $u^2 - 3 v^2 - 3 w^2 = 1 - 144 t^2$. By the Hasse–Minkowski theorem, it suffices to check solvability at every place of $\mathbb{Q}$:
   - Over $\mathbb{R}$: the ternary form $u^2 - 3 v^2 - 3 w^2$ is indefinite, hence universal.
   - Over $\mathbb{Q}_\ell$ for $\ell \notin \{2, 3\}$: the form has discriminant $9 \in \mathbb{Z}_\ell^\times$, so it is nondegenerate modulo $\ell$; by Chevalley–Warning and Hensel's lemma it is isotropic over $\mathbb{Q}_\ell$, hence universal.
   - Over $\mathbb{Q}_2$: since $t \in \mathbb{Z}_{(2)}$, $1 - 144 t^2 \equiv 1 \pmod{8}$, so by Hensel's lemma $1 - 144 t^2$ is a square in $\mathbb{Q}_2$; setting $u = \sqrt{1 - 144 t^2}$ and $v = w = 0$ solves the equation.
   - Over $\mathbb{Q}_3$: since $t \in \mathbb{Z}_{(3)}$, $1 - 144 t^2 \equiv 1 \pmod{3}$, so $1 - 144 t^2$ is a square in $\mathbb{Q}_3$; again $v = w = 0$ gives a solution.

3. *Solvability of $Q_2(65 s, u', v', w') = -13$ for $s \in R_2$:* Rewrite as $5 (u')^2 - 13 (v')^2 - 65 (w')^2 = -13 - (65 s)^2$.
   - Over $\mathbb{R}$: the ternary form is indefinite, hence universal.
   - Over $\mathbb{Q}_\ell$ for $\ell \notin \{2, 5, 13\}$: the discriminant $5 \cdot (-13) \cdot (-65) = 65^2 \in \mathbb{Z}_\ell^\times$ is a unit, so by Chevalley–Warning and Hensel's lemma the form is isotropic and universal over $\mathbb{Q}_\ell$.
   - Over $\mathbb{Q}_2$: since $5 \cdot 13 = 65 \equiv 1 \pmod{8}$, $\sqrt{65} \in \mathbb{Q}_2$ by Hensel's lemma; hence $(u', v', w') = (\sqrt{65}, 5, 0)$ satisfies $5(65) - 13(25) = 0$, showing that $5 (u')^2 - 13 (v')^2 - 65 (w')^2$ is isotropic (and therefore universal) over $\mathbb{Q}_2$.
   - Over $\mathbb{Q}_5$: $-13 - (65 s)^2 = -13(1 + 5 \cdot 65 s^2)$. Because $s \in \mathbb{Z}_{(5)}$, $1 + 5 \cdot 65 s^2 \equiv 1 \pmod{5}$ is a square in $\mathbb{Q}_5$; setting $u' = w' = 0$ and $v' = \sqrt{1 + 5 \cdot 65 s^2}$ solves the equation.
   - Over $\mathbb{Q}_{13}$: $-13 - (65 s)^2 = -13(1 + 13 \cdot 25 s^2)$. Because $s \in \mathbb{Z}_{(13)}$, $1 + 13 \cdot 25 s^2 \equiv 1 \pmod{13}$ is a square in $\mathbb{Q}_{13}$; setting $u' = w' = 0$ and $v' = \sqrt{1 + 13 \cdot 25 s^2}$ solves the equation.

4. *Additive covering:* Write any $y \in \mathbb{Q}$ as $y = m / (q_1 q_2)$ with $m \in \mathbb{Z}$, $q_2 = 2^{e_2} 3^{e_3}$ ($e_2, e_3 \ge 0$), and $\gcd(q_1, 6) = 1$. Then $\gcd(12 q_2, 65 q_1) = 1$ (since $q_1$ is coprime to $2, 3$ and $q_2$ is coprime to $5, 13$). By Bézout's identity there exist $p_1, p_2 \in \mathbb{Z}$ with $12 q_2 p_1 + 65 q_1 p_2 = m$. Setting $t := p_1 / q_1 \in R_1$ and $s := p_2 / q_2 \in R_2$ gives $y = 12 t + 65 s$. $\square$

---

### Theorem 1 (Single-Equation & Uniform-Dimension Projective-Hypersurface Compression over $\mathbb{Q}$ — Unconditional)

Let $R_{\mathbb{Q}} := \operatorname{rk}^{\exists}(\mathbb{Q}) \le 1 + \operatorname{rk}^{\exists, 3}(\mathbb{Q}) < \infty$ (`arXiv:2612.13457`, Theorem 1.1; explicit bound $R_{\mathbb{Q}} \le 2801$ from Remark 1.3), and set
$$M_{\mathrm{aff}} := R_{\mathbb{Q}} + 1, \qquad N_{\mathrm{proj}} := 8 M_{\mathrm{aff}} = 8(R_{\mathbb{Q}} + 1).$$
Then for **every** arity $n \ge 1$ and **every** computably enumerable subset $D \subseteq \mathbb{Q}^n$:
1. **(Uniform Affine Single-Equation Compression)** There exists a single polynomial $P_D \in \mathbb{Z}[X_1, \dots, X_n, Y_1, \dots, Y_{M_{\mathrm{aff}}}]$ such that for all $\mathbf{x} \in \mathbb{Q}^n$,
   $$\mathbf{x} \in D \;\Longleftrightarrow\; \exists \mathbf{y} \in \mathbb{Q}^{M_{\mathrm{aff}}}, \quad P_D(\mathbf{x}, \mathbf{y}) = 0.$$
2. **(Uniform Projective-Hypersurface Dimension Collapse)** There exists a single polynomial $F_D \in \mathbb{Z}[X_1, \dots, X_n][Z_0, Z_1, \dots, Z_{N_{\mathrm{proj}}}]$, homogeneous in the projective coordinates $\mathbf{Z} = (Z_0, \dots, Z_{N_{\mathrm{proj}}})$, defining a family of projective hypersurfaces $V_{\mathbf{x}} = \{F_D(\mathbf{x}; \mathbf{Z}) = 0\} \subset \mathbb{P}^{N_{\mathrm{proj}}}_{\mathbb{Q}}$ of **fixed ambient dimension $N_{\mathrm{proj}}$ independent of $n$ and $D$**, such that for all $\mathbf{x} \in \mathbb{Q}^n$:
   $$\mathbf{x} \in D \;\Longleftrightarrow\; V_{\mathbf{x}}(\mathbb{Q}) \neq \emptyset, \qquad \text{and} \qquad V_{\mathbf{x}}(\mathbb{Q}) \cap \{Z_0 = 0\} = \emptyset.$$

**Proof.**
1. By Bhargava–Burungale (`arXiv:2611.16130`), $D$ is Diophantine in $\mathbb{Q}$. By Fehm–Hu (`arXiv:2612.13457`, Theorem 1.1), there is a quantifier-free ring formula $\theta(\mathbf{x}, y_1, \dots, y_m)$ with $m \le R_{\mathbb{Q}}$ (clearing rational denominators so all polynomials have coefficients in $\mathbb{Z}$) defining $D$ via $\exists y_1, \dots, y_m \, \theta(\mathbf{x}, \mathbf{y})$. Put $\theta$ into disjunctive normal form. In each disjunct, a conjunction of equalities $\bigwedge_i (f_i = 0)$ is equivalent over the formally real field $\mathbb{Q}$ to $A_r := \sum_i f_i^2 = 0$, and a conjunction of inequalities $\bigwedge_j (h_j \neq 0)$ is equivalent to $B_r := \prod_j h_j \neq 0$ (with empty product $B_r = 1$). Thus $\theta(\mathbf{x}, \mathbf{y})$ is equivalent to $\bigvee_{r=1}^s (A_r(\mathbf{x}, \mathbf{y}) = 0 \land B_r(\mathbf{x}, \mathbf{y}) \neq 0)$. Introducing a single extra existential variable $t \in \mathbb{Q}$, define
   $$P_D(\mathbf{x}, \mathbf{y}, t) := \prod_{r=1}^s \Bigl(A_r(\mathbf{x}, \mathbf{y})^2 + \bigl(B_r(\mathbf{x}, \mathbf{y}) t - 1\bigr)^2\Bigr).$$
   If $A_r = 0$ and $B_r \neq 0$ for some $r$, choosing $t = B_r^{-1} \in \mathbb{Q}$ makes the $r$-th factor vanish. Conversely, if $P_D(\mathbf{x}, \mathbf{y}, t) = 0$, some factor vanishes; because $\mathbb{Q}$ is formally real, $A_r = 0$ and $B_r t = 1$, hence $B_r \neq 0$. Padding with dummy variables if $m < R_{\mathbb{Q}}$ gives $M_{\mathrm{aff}} = R_{\mathbb{Q}} + 1$ existential variables.

2. Let $P_D(\mathbf{x}, y_1, \dots, y_M) = 0$ ($M = M_{\mathrm{aff}}$) have total degree $e \ge 1$ in $\mathbf{y}$. Introduce $8M + 1$ homogeneous variables
   $$\mathbf{Z} = \bigl(Z_0,\; A_j, U_j, V_j, W_j,\; B_j, U'_j, V'_j, W'_j\bigr)_{j=1}^M$$
   on $\mathbb{P}^{8M}_{\mathbb{Q}} = \mathbb{P}^{N_{\mathrm{proj}}}_{\mathbb{Q}}$. Substitute $y_j = (A_j + B_j)/Z_0$ into $P_D$ and multiply by $Z_0^e$ to obtain the polynomial $\widetilde{P}_D(\mathbf{x}; Z_0, \mathbf{A}, \mathbf{B})$, homogeneous of degree $e$ in $(Z_0, \mathbf{A}, \mathbf{B})$. Using the forms $Q_1, Q_2$ of Lemma 2.1, set for each $1 \le j \le M$:
   $$H_{1,j}(\mathbf{Z}) := Q_1(A_j, U_j, V_j, W_j) - Z_0^2, \qquad H_{2,j}(\mathbf{Z}) := Q_2(B_j, U'_j, V'_j, W'_j) + 13 Z_0^2,$$
   each homogeneous of degree $2$ in $\mathbf{Z}$. Define the single homogeneous polynomial of degree $4e$ in $\mathbf{Z}$:
   $$F_D(\mathbf{x}; \mathbf{Z}) := \widetilde{P}_D(\mathbf{x}; Z_0, \mathbf{A}, \mathbf{B})^4 + \sum_{j=1}^M \Bigl(H_{1,j}(\mathbf{Z})^{2e} + H_{2,j}(\mathbf{Z})^{2e}\Bigr).$$
   Because $\mathbb{Q}$ is formally real and every exponent $4, 2e$ is even, $F_D(\mathbf{x}; \mathbf{Z}) = 0$ over $\mathbb{Q}$ holds if and only if $\widetilde{P}_D(\mathbf{x}; Z_0, \mathbf{A}, \mathbf{B}) = 0$ and $H_{1,j}(\mathbf{Z}) = H_{2,j}(\mathbf{Z}) = 0$ for all $1 \le j \le M$.
   - *No rational points at infinity ($Z_0 = 0$):* If $Z_0 = 0$, then $Q_1(A_j, U_j, V_j, W_j) = 0$ and $Q_2(B_j, U'_j, V'_j, W'_j) = 0$ for every $j$. By Lemma 2.1(1), both forms are anisotropic over $\mathbb{Q}$, forcing $A_j = U_j = V_j = W_j = B_j = U'_j = V'_j = W'_j = 0$ for all $j$. Hence no point of $\mathbb{P}^{N_{\mathrm{proj}}}(\mathbb{Q})$ with $Z_0 = 0$ lies on $V_{\mathbf{x}}$.
   - *Equivalence on the affine chart ($Z_0 \neq 0$):* If $V_{\mathbf{x}}(\mathbb{Q}) \neq \emptyset$, scale so that $Z_0 = 1$; then $y_j := A_j + B_j \in \mathbb{Q}$ satisfies $P_D(\mathbf{x}, \mathbf{y}) = \widetilde{P}_D(\mathbf{x}; 1, \mathbf{A}, \mathbf{B}) = 0$, so $\mathbf{x} \in D$. Conversely, if $\mathbf{x} \in D$, pick $\mathbf{y} \in \mathbb{Q}^M$ with $P_D(\mathbf{x}, \mathbf{y}) = 0$. By Lemma 2.1(4), write each $y_j = 12 t_j + 65 s_j$ with $t_j \in R_1, s_j \in R_2$, and set $A_j := 12 t_j$, $B_j := 65 s_j$, $Z_0 := 1$. By Lemma 2.1(2)–(3), there exist $U_j, V_j, W_j, U'_j, V'_j, W'_j \in \mathbb{Q}$ solving $H_{1,j} = H_{2,j} = 0$, yielding a point of $V_{\mathbf{x}}(\mathbb{Q})$. $\square$

**Remark (Interaction with Manin's Master Programme `hexagon:2612.00484`):** In Manin's projective-scheme and bilinear solvability framework (`hexagon:2612.00484`), parameterized solvability problems of growing parameter arity $n$ (such as $n$-tuple output vectors for a fixed bilinear map $B \colon \mathbb{Q}^m \times \mathbb{Q}^p \to \mathbb{Q}^q$, or families of boundary maps into a simply connected target at the cohomology-relation cutoff) all compress via Theorem 1 into rational-point existence on a family of projective hypersurfaces of *fixed* ambient dimension $N_{\mathrm{proj}}$, independent of $n$.

---

### Theorem 2 (Universal Existential-Degree Collapse in All But One Variable & Friedman Separation — Unconditional)

1. **(Uniform Existential Degree Except in One Variable)** There exist absolute constants $R_0 \ge 1$ and $d_0 \ge 1$ (independent of $n$ and $D$) such that for every $n \ge 1$ and every computably enumerable subset $D \subseteq \mathbb{Q}^n$, there exists a polynomial $P_D \in \mathbb{Z}[\mathbf{X}, Y, U_1, \dots, U_{R_0}]$ satisfying
   $$D = \bigl\{\mathbf{x} \in \mathbb{Q}^n : \exists y \in \mathbb{Q}, \; \exists \mathbf{u} \in \mathbb{Q}^{R_0}, \; P_D(\mathbf{x}, y, \mathbf{u}) = 0\bigr\}$$
   with
   $$\deg_{\mathbf{u}}(P_D) \;\le\; d_0 \qquad \text{and} \qquad \deg_y(P_D) \;\le\; d_0 n.$$
2. **(Quadratic Decidability Wall vs. Degree-$4$ Unbounded-Unknown Capture)** For every $m, n \ge 1$ and every polynomial $P(\mathbf{X}, \mathbf{Y}) \in \mathbb{Q}[\mathbf{X}, \mathbf{Y}]$ with $\deg_{\mathbf{Y}}(P) \le 2$, the set $\{\mathbf{x} \in \mathbb{Q}^n : \exists \mathbf{y} \in \mathbb{Q}^m, \, P(\mathbf{x}, \mathbf{y}) = 0\}$ is **decidable**. By contrast, every c.e. $D \subseteq \mathbb{Q}^n$ is definable by a single equation of degree $\deg_{\mathbf{Y}}(P) \le 4$ when the number of existential unknowns $m = m(n, D)$ is allowed to grow.
3. **(Elimination of $O(n)$ Existential-Degree Growth under Friedman's Conjecture)** If Harvey Friedman's conjecture holds—that is, if there exists an injective polynomial map $h \colon \mathbb{Q}^2 \to \mathbb{Q}$—then there exist absolute constants $R_1, d_1$ independent of $n$ and $D$ such that every c.e. $D \subseteq \mathbb{Q}^n$ is defined by $\exists \mathbf{u} \in \mathbb{Q}^{R_1}, \, P_D(\mathbf{x}, \mathbf{u}) = 0$ with **total existential degree** $\deg_{\mathbf{u}}(P_D) \le d_1$ uniformly bounded independently of $n$ and $D$.

**Proof.**
1. Fix a computable Gödel numbering of all c.e. subsets of $\mathbb{Q}^3$ and consider the single universal c.e. set
   $$\mathcal{U} := \bigl\{(e, w, y, z) \in \mathbb{Q}^4 : e \in \mathbb{Z}_{\ge 0} \text{ and } (w, y, z) \in W_e^{(3)}\bigr\} \subseteq \mathbb{Q}^4.$$
   By Bhargava–Burungale (`arXiv:2611.16130`), $\mathcal{U}$ is Diophantine in $\mathbb{Q}$. By the single-equation reduction in the proof of Theorem 1(1), there exists a **single fixed** polynomial $U_0 \in \mathbb{Z}[E, W, Y, Z, U_1, \dots, U_{R_0}]$ (with some fixed $R_0 \ge 1$ and total degree $d_0 := \deg(U_0) \ge 1$) such that
   $$(e, w, y, z) \in \mathcal{U} \;\Longleftrightarrow\; \exists \mathbf{u} \in \mathbb{Q}^{R_0}, \quad U_0(e, w, y, z, \mathbf{u}) = 0.$$
   Now let $n \ge 1$ and let $D \subseteq \mathbb{Q}^n$ be any c.e. set. Let $g_n \in \mathbb{Z}[X_1, \dots, X_n]$ be Fehm–Hu's polynomial with computably finite fibers (`arXiv:2612.13457`, Lemmas 3.2–3.3), and let $L_y(\mathbf{x}) := \sum_{i=1}^n y^{i-1} x_i$. As in Fehm–Hu (`arXiv:2612.13457`, Proposition 2.1), the set
   $$D' := \bigl\{(w, y, z) \in \mathbb{Q}^3 : L_y \text{ is injective on } F_z = g_n^{-1}(z), \text{ and } w = L_y(\mathbf{x}) \text{ for some } \mathbf{x} \in F_z \cap D\bigr\}$$
   is computably enumerable, hence $D' = W_{e(D)}^{(3)}$ for some index $e(D) \in \mathbb{Z}_{\ge 0}$, and $\mathbf{x} \in D \iff \exists y \in \mathbb{Q} \, (L_y(\mathbf{x}), y, g_n(\mathbf{x})) \in D'$. Setting
   $$P_D(\mathbf{x}, y, \mathbf{u}) := U_0\bigl(e(D),\, L_y(\mathbf{x}),\, y,\, g_n(\mathbf{x}),\, \mathbf{u}\bigr),$$
   we observe that $g_n(\mathbf{x})$ is independent of $(y, \mathbf{u})$ and $L_y(\mathbf{x})$ is independent of $\mathbf{u}$ and has degree $n - 1$ in $y$. Consequently, $\deg_{\mathbf{u}}(P_D) \le \deg_{\mathbf{u}}(U_0) \le d_0$, while substituting $W \mapsto L_y(\mathbf{x})$ of $y$-degree $n-1$ into $U_0$ of total $(W, Y)$-degree at most $d_0$ yields $\deg_y(P_D) \le d_0 \max(n - 1, 1) \le d_0 n$.

2. For $\deg_{\mathbf{Y}}(P) \le 2$, for each input $\mathbf{x} \in \mathbb{Q}^n$ the equation $P(\mathbf{x}, \mathbf{y}) = 0$ defines an affine quadric (or linear hyperplane) over $\mathbb{Q}$. Diagonalizing the quadratic part over $\mathbb{Q}$ effectively reduces existence of a $\mathbb{Q}$-point to Hasse–Minkowski (local solvability over $\mathbb{R}$ and finitely many primes $\mathbb{Q}_p$, each decidable). For $\deg_{\mathbf{Y}}(P) \le 4$: any single polynomial equation $P_D(\mathbf{x}, \mathbf{y}) = 0$ is equivalent to a system of quadratic equations $q_1 = \dots = q_k = 0$ by introducing auxiliary variables for intermediate monomials/products, and over $\mathbb{Q}$ this system is equivalent to the single degree-$4$ equation $\sum_{i=1}^k q_i^2 = 0$.

3. If $h \in \mathbb{Q}[X, Y]$ is injective on $\mathbb{Q}^2$, iterating $h_1(X_1) = X_1$, $h_{n+1}(X_1, \dots, X_{n+1}) = h(h_n(X_1, \dots, X_n), X_{n+1})$ yields an injective polynomial map $h_n \colon \mathbb{Q}^n \to \mathbb{Q}$. Fix a universal c.e. set $\mathcal{U}_1 \subseteq \mathbb{Z}_{\ge 0} \times \mathbb{Q}$ defined by $\exists \mathbf{u} \in \mathbb{Q}^{R_1} \, U_1(e, z, \mathbf{u}) = 0$ of degree $d_1 := \deg_{\mathbf{u}}(U_1)$. For any c.e. $D \subseteq \mathbb{Q}^n$, the image $h_n(D) \subseteq \mathbb{Q}$ is c.e. with some index $e(D)$, and because $h_n$ is injective, $\mathbf{x} \in D \iff h_n(\mathbf{x}) \in h_n(D) \iff \exists \mathbf{u} \in \mathbb{Q}^{R_1} \, U_1(e(D), h_n(\mathbf{x}), \mathbf{u}) = 0$. Here $h_n(\mathbf{x})$ is independent of $\mathbf{u}$, so both $R_1$ and $\deg_{\mathbf{u}} = d_1$ are independent of $n$ and $D$. $\square$

---

## 3. Crossover with Uniform Isolated Points on Curves (`hexagon:2612.00905`)

Every theorem in this section that uses a claim from `hexagon:2612.00905` is explicitly labelled **Conditional on `hexagon:2612.00905`**, citing the exact theorem(s) invoked.

### Theorem 3 (Uniformly Bounded Computably Finite Fibers & Finite Existential Rank over Every DPRM Number Field — Conditional on `hexagon:2612.00905`)

**Conditional on `hexagon:2612.00905` (Theorems 1 and 2 / Theorems 5 and 6).**
Let $K$ be any number field of degree $D = [K : \mathbb{Q}]$, and choose any element $a \in K^\times \setminus (K^\times)^5$ (for example, any rational prime $p$ unramified in $K$). Define $g_2(X, Y) := X^5 - a Y^5 \in K[X, Y]$, and inductively
$$g_{n+1}(X_1, \dots, X_{n+1}) := g_2\bigl(g_n(X_1, \dots, X_n),\, X_{n+1}\bigr) \in K[X_1, \dots, X_{n+1}] \qquad (n \ge 2).$$
Then:
1. **(Uniformly Bounded Computably Finite Fibers)** For every $n \ge 2$, the polynomial map $g_n \colon K^n \to K$ has **computably finite fibers** of **uniformly bounded cardinality**:
   $$\bigl|g_n^{-1}(z)\bigr| \;\le\; B_{\mathrm{iso}}^{\le 1}(6, 1, D)^{n-1} \qquad \text{for all } z \in K,$$
   where $B_{\mathrm{iso}}^{\le 1}(6, 1, D)$ is the explicit computable constant of `hexagon:2612.00905` Theorem 1.
2. **(Finite Existential Rank for Every DPRM Number Field)** If $K$ has the DPRM property, then $K$ has finite existential rank:
   $$\operatorname{rk}^{\exists}(K) \;\le\; 1 + \operatorname{rk}^{\exists, 3}(K) \;<\; \infty.$$
3. **(Corollary for Totally Real Number Fields)** Combining Part (2) with Bhargava–Burungale (`arXiv:2612.08971`), **every totally real number field $K$ has finite existential rank** (conditional on `hexagon:2612.00905` Theorem 2).

**Proof.**
1. First consider $n = 2$ and an arbitrary $z \in K$.
   - *Case $z = 0$:* If $x^5 - a y^5 = 0$ with $x, y \in K$ and $y \neq 0$, then $(x/y)^5 = a$, contradicting $a \notin (K^\times)^5$. Thus $g_2^{-1}(0) = \{(0, 0)\}$, of cardinality $1 \le B_{\mathrm{iso}}^{\le 1}(6, 1, D)$ (note $B_{\mathrm{iso}}^{\le 1}(6,1,D) \ge 1$).
   - *Case $z \neq 0$:* Consider the projective plane curve
     $$C_z \colon \quad X^5 - a Y^5 - z Z^5 = 0 \;\subset\; \mathbb{P}^2_K.$$
     Its partial derivatives $(5 X^4, -5 a Y^4, -5 z Z^4)$ vanish simultaneously only at $(0, 0, 0)$ (since $\operatorname{char} K = 0$ and $a, z \neq 0$), so $C_z$ is smooth and geometrically integral of genus $g = \binom{5-1}{2} = 6 \ge 2$. Moreover, at $Z = 0$ the equation becomes $X^5 = a Y^5$, which has no $K$-rational points since $a \notin (K^\times)^5$; hence the affine fiber $g_2^{-1}(z) \subset K^2$ is in exact bijection with $C_z(K)$.
     Now let $d = 1$. Since $g(C_z) = 6 \ge 2$, the curve $W_1^{\operatorname{Pic}^1}(C_z) \cong C_z$ admits no non-constant morphism from $\mathbb{P}^1$ and contains no positive-dimensional abelian subvariety (any positive-dimensional subvariety of $C_z$ is $C_z$ itself, which has genus $6 \neq 1$). Therefore **every point of $C_z(K)$ is $K$-isolated**, and $W_1^{\operatorname{Pic}^1}(C_z)$ contains no positive-dimensional $K$-abelian translates.
     From the input $z \in K^\times$, we effectively construct a presented curve-and-Jacobian model $(C_z \subset \mathbb{P}^2_K, \operatorname{Jac}(C_z) \subset \mathbb{P}^r_K, P_0 \in C_z(K_1))$: take $K_1 := K(z^{1/5})$ of degree $[K_1 : K] \le 5 \le 6g - 6 = 30$ with basepoint $P_0 = [z^{1/5} : 0 : 1] \in C_z(K_1)$ (whose discriminant $|\Delta_{K_1}|$ is effectively computable from $K$ and $z$), and compute a projective model of $\operatorname{Jac}(C_z)$ together with its addition laws and complexity bound $\Gamma(z)$ effectively from the defining equation of $C_z$ (via the Chow embedding of $\operatorname{Sym}^6 C_z$ / Riemann–Roch linear systems $|4\Theta|$).
     By `hexagon:2612.00905` Theorem 2 (`thm:effective-heights`), the effective algorithm computes the exact finite set $C_z(K) = g_2^{-1}(z)$ and halts. By `hexagon:2612.00905` Theorem 1 (`thm:curves-uniform`), $|g_2^{-1}(z)| = |C_z(K)| \le B_{\mathrm{iso}}^{\le 1}(6, 1, D)$.
   - *Induction on $n \ge 2$:* For $g_{n+1}(X_1, \dots, X_{n+1}) = g_2(g_n(X_1, \dots, X_n), X_{n+1})$, to enumerate $g_{n+1}^{-1}(z)$ we first compute the finite list $g_2^{-1}(z) = \{(w_1, y_1), \dots, (w_r, y_r)\}$ ($r \le B_{\mathrm{iso}}^{\le 1}(6,1,D)$), and for each $i$ compute $g_n^{-1}(w_i)$ by the inductive hypothesis. This halts with the exact fiber $g_{n+1}^{-1}(z)$ of cardinality at most $r \cdot B_{\mathrm{iso}}^{\le 1}(6,1,D)^{n-1} \le B_{\mathrm{iso}}^{\le 1}(6,1,D)^n$.

2. Let $K$ be any number field with the DPRM property. Since $K$ is an infinite computable field with the DPRM property and admits $g_n \colon K^n \to K$ with computably finite fibers for all $n \ge 2$, Fehm–Hu's Proposition 2.1 and Remark 2.3 (`arXiv:2612.13457`) apply verbatim: for any Diophantine $D \subseteq K^n$, defining $D' := \{(w, y, z) \in K^3 : L_y \text{ is injective on } g_n^{-1}(z) \text{ and } w = L_y(\mathbf{x}) \text{ for some } \mathbf{x} \in g_n^{-1}(z) \cap D\}$ yields a c.e. (hence Diophantine) subset of $K^3$, and $\mathbf{x} \in D \iff \exists y \in K \, (L_y(\mathbf{x}), y, g_n(\mathbf{x})) \in D'$, giving $\operatorname{rk}^{\exists}_K(D) \le 1 + \operatorname{rk}^{\exists, 3}(K)$. Finally, $\operatorname{rk}^{\exists, 3}(K) < \infty$ follows from the DPRM property for $K$ via a universal c.e. subset of $K^3$.

3. By Bhargava–Burungale (`arXiv:2612.08971`), $\mathbb{Z}$ is Diophantine in every totally real number field $K$. Fixing a $\mathbb{Q}$-basis $\omega_1, \dots, \omega_D$ of $K$, $\mathbb{Q}$ is Diophantine in $K$ as ratios of elements of $\mathbb{Z}$, and the coordinate bijection $K \cong \mathbb{Q}^D$ transfers DPRM from $\mathbb{Z}$ to $K$. Part (2) then yields $\operatorname{rk}^{\exists}(K) < \infty$. $\square$

**Remark (Fiber-Size Uniformity vs. Fehm–Hu over $\mathbb{Q}$):** Over $\mathbb{Q}$, Fehm–Hu's unconditional polynomial $g(X,Y) = f(X^2+c)(Y^2+1)^2$ has computably finite fibers whose size bound depends on $\operatorname{rad}'(z)$. Under `hexagon:2612.00905` Theorems 1–2, $g_2(X,Y) = X^5 - 2 Y^5$ achieves *uniformly bounded* fiber sizes $|g_2^{-1}(z)| \le B_{\mathrm{iso}}^{\le 1}(6,1,1)$ independent of $z \in \mathbb{Q}$.

---

### Theorem 4 (Bounded-Degree Curve Decidability & Genus-One Re-Entry Dichotomy)

Let $K$ be a number field of degree $D = [K : \mathbb{Q}]$, and consider smooth projective geometrically integral curves $C/K$ of genus $g \ge 2$ (given with an effective projective presentation).

1. **(Sub-Threshold Effective Decidability — Conditional on `hexagon:2612.00905` Theorems 1 & 2)**
   Suppose $1 \le d < \min\bigl(\gamma_{\overline{K}}(C),\, \mu_K(\operatorname{Jac}(C))\bigr)$ (for example, $d = 1$ for any $g \ge 2$; or any $1 \le d \le g-1$ when $\operatorname{Jac}(C)$ is $K$-simple and $d < \gamma_{\overline{K}}(C)$). Then every closed point of $C$ of degree $\le d$ over $K$ is $K$-isolated, $W_e^{\operatorname{Pic}^e}(C)$ contains no positive-dimensional $K$-abelian translates for $1 \le e \le d$, and there is an effective algorithm computing the **exact finite set** $C(\le d; K)$, which satisfies $|C(\le d; K)| \le B_{\mathrm{iso}}^{\le d}(g, d, D)$.

2. **(Genus-One Re-Entry at Degree $d = 2$ — Unconditional)**
   Let $\mathcal{F}_{3,\mathrm{nh}}^0(K)$ be the class of pointed smooth projective non-hyperelliptic curves $(C, P_0)$ of genus $3$ over $K$ ($P_0 \in C(K)$, equivalently smooth plane quartics $C \subset \mathbb{P}^2_K$ with a marked $K$-point). Then the finiteness problem
   $$\mathrm{INF}_{3,2}(K) := \bigl\{(C, P_0) \in \mathcal{F}_{3,\mathrm{nh}}^0(K) : |C(\le 2; K)| = \infty\bigr\}$$
   is **Turing-equivalent to the elliptic positive-rank problem $\mathrm{G1}_K$** (with a many-one reduction $\mathrm{G1}_K \le_m \mathrm{INF}_{3,2}(K)$).

3. **(Exact Enumeration and Non-Emptiness on $\mathcal{F}_{3,\mathrm{nh}}^0(K)$ mod $\mathrm{G1}_K$ — Conditional on `hexagon:2612.00905` Theorem 2)**
   Given an oracle for $\mathrm{G1}_K$, there is an effective algorithm that, on input $(C, P_0) \in \mathcal{F}_{3,\mathrm{nh}}^0(K)$, decides whether $C(\le 2; K)$ is finite or infinite, and whenever $C(\le 2; K)$ is finite, outputs the **exact finite set** $C(\le 2; K)$ (including all Ueno points coming from rank-$0$ bielliptic quotients). More generally, for *unpointed* smooth plane quartics $C \in \mathcal{F}_{3,\mathrm{nh}}(K)$ given an oracle for $\mathrm{H10}_{g=1}(K) \oplus \mathrm{G1}_K$ (genus-one solvability plus elliptic rank), the algorithm decides $C(\le 2; K) \neq \emptyset$ and outputs the exact finite set whenever $C(\le 2; K)$ is finite.

**Proof.**
1. Since $d < \gamma_{\overline{K}}(C)$, for every $1 \le e \le d$ the curve $C_{\overline{K}}$ admits no non-constant morphism to $\mathbb{P}^1_{\overline{K}}$ of degree $\le e$, so $\operatorname{Sym}^e C$ contains no positive-dimensional complete linear systems $|D| \cong \mathbb{P}^r_K$ ($r \ge 1$). Since $d < \mu_K(\operatorname{Jac}(C))$, any positive-dimensional $K$-abelian subvariety $A \subseteq \operatorname{Jac}(C)$ has $\dim A > d \ge e = \dim W_e^{\operatorname{Pic}^e}(C)$, so $W_e^{\operatorname{Pic}^e}(C)$ cannot contain any translate of $A$. Hence every point in $C(\le d; K)$ is $K$-isolated, and the exact-output hypothesis of `hexagon:2612.00905` Theorem 2 holds. Applying `hexagon:2612.00905` Theorems 1 and 2 yields the effective computation of $C(\le d; K)$ and the uniform bound $|C(\le d; K)| \le B_{\mathrm{iso}}^{\le d}(g, d, D)$.

2. *Upper bound $\mathrm{INF}_{3,2}(K) \le_T \mathrm{G1}_K$ (unconditional):* Let $(C, P_0) \in \mathcal{F}_{3,\mathrm{nh}}^0(K)$. Because $C$ is non-hyperelliptic of genus $3$, $\operatorname{Sym}^2 C \xrightarrow{\sim} W_2^{\operatorname{Pic}^2}(C) \subset \operatorname{Pic}^2(C)$ is an isomorphism onto an irreducible surface of geometric genus $p_g(\operatorname{Sym}^2 C) = \binom{3}{2} = 3$. In particular, $\operatorname{Sym}^2 C$ contains no $\mathbb{P}^1$ and cannot be a translate of a $2$-dimensional abelian surface ($p_g = 1$). By Faltings (1991) and Abramovich–Harris (1991), $C(\le 2; K)$ is infinite if and only if $W_2^{\operatorname{Pic}^2}(C)$ contains a positive-rank $K$-rational translate of a $1$-dimensional $K$-abelian subvariety $E \subseteq \operatorname{Jac}(C)$; moreover, every elliptic curve $E \subset \operatorname{Sym}^2 C$ on a non-hyperelliptic curve of genus $3$ is the pullback locus of a degree-$2$ morphism $\pi \colon C \to E$ (since $E$ cannot have a common basepoint $Q_0$, as $g(C) = 3 \neq 1$), corresponding to a $K$-rational bielliptic involution $\tau \in \operatorname{Aut}_K(C)$.
   Because $C \subset \mathbb{P}^2_K$ is a smooth plane quartic, $\operatorname{Aut}_{\overline{K}}(C)$ is a finite subgroup of $\operatorname{PGL}_3(\overline{K})$ (of order at most $168$) whose elements are effectively computable from the defining quartic via Gröbner bases over $\overline{K}$. We effectively list all $K$-rational involutions $\tau_1, \dots, \tau_r \in \operatorname{Aut}_K(C)$ whose quotient $E_i := C / \langle \tau_i \rangle$ has genus $1$. Because $C$ carries the marked $K$-point $P_0$, each quotient $E_i$ inherits the $K$-rational point $\pi_i(P_0) \in E_i(K)$ and is therefore an elliptic curve over $K$ whose Weierstrass model is effectively computable. Querying $\mathrm{G1}_K$ on $E_1, \dots, E_r$ determines whether some $E_i$ has $\operatorname{rk} E_i(K) \ge 1$, which holds if and only if $|C(\le 2; K)| = \infty$.

   *Lower bound $\mathrm{G1}_K \le_m \mathrm{INF}_{3,2}(K)$ (unconditional):* Given an elliptic curve $E/K \colon y^2 = x^3 + A x + B$ ($4A^3 + 27B^2 \neq 0$), set $F_4(x, y) := y(x^3 + A x y^2 + B y^3)$ and, for parameters $(c, d) \in \mathbb{Z}^2$, set $Q_{c,d}(x, y) := -x^2 + c x y + d y^2$. Consider the plane quartic
   $$C_{E,c,d} \colon \quad z^4 + 2 Q_{c,d}(x, y) z^2 + \bigl(Q_{c,d}(x, y)^2 - F_4(x, y)\bigr) = 0 \;\subset\; \mathbb{P}^2_K.$$
   - At $y = 0$, $F_4(1, 0) = 0$ and $Q_{c,d}(1, 0) = -1$, so the equation becomes $(z^2 - 1)^2 = 0$, giving the $K$-rational point $P_0 := [1 : 0 : 1] \in C_{E,c,d}(K)$.
   - The involution $\tau([x:y:z]) = [x:y:-z]$ has quotient $(z^2 + Q_{c,d}(x,y))^2 = F_4(x,y)$, which is a smooth genus-$1$ curve with the $K$-rational point $[x:y:w] = [1:0:0]$, hence is $K$-isomorphic to $E$.
   - Smoothness of $C_{E,c,d}$ and the condition $\operatorname{Aut}_{\overline{K}}(C_{E,c,d}) = \{1, \tau\}$ are both Zariski-open conditions on $(c, d) \in \mathbb{A}^2$, and both are non-empty:
     - *Smoothness:* At $z = 0$, $Q_{c,d}^2 - F_4 = 0$ has no repeated roots for generic $(c, d)$ because $F_4$ is separable and $Q_{c,d}(x,y) = -x^2 + cxy + dy^2$ moves freely away from the $4$ roots of $F_4$; where $z \neq 0$, $\partial_z = 4 z (z^2 + Q_{c,d}) = 0 \implies z^2 = -Q_{c,d} \implies F_4(x,y) = 0$, and then $\partial_x, \partial_y$ vanish only if $F_4$ has a multiple root, impossible since $4A^3 + 27B^2 \neq 0$.
     - *Unique involution:* Any other involution in $\operatorname{Aut}_{\overline{K}}(C_{E,c,d})$ either commutes with $\tau$ (descending to an automorphism of $E$ fixing the branch locus $\{Q_{c,d} = \pm \sqrt{F_4}\}$ of $C \to E$, which is impossible for generic $(c,d)$ since $\operatorname{Aut}_{\overline{K}}(E)$ is finite and the $4$ branch points move in a $2$-dimensional family) or does not commute with $\tau$ (forcing $\operatorname{Aut}_{\overline{K}}(C_{E,c,d})$ to contain a non-abelian dihedral group $D_{2k}$, $k \ge 3$, which is a proper closed sublocus of the $3$-dimensional moduli space of bielliptic genus-$3$ curves, and for fixed $E$ imposes a nontrivial algebraic relation on the cross-ratio of the $4$ branch points of $C_{E,c,d} \to E$).
   - Because both conditions are decidable over $\overline{K}$ via Gröbner bases, a bounded search over $(c, d) \in \mathbb{Z}^2$ halts and outputs a pointed smooth plane quartic $(C_E, P_0)$ with $\operatorname{Aut}_{\overline{K}}(C_E) = \{1, \tau\}$ and $C_E / \langle \tau \rangle \cong E$.
   - Since $\tau$ is the unique bielliptic involution on $C_E$, $W_2^{\operatorname{Pic}^2}(C_E)$ contains a unique positive-dimensional abelian-subvariety translate (namely $\pi^*(E) \cong E$). Therefore $|C_E(\le 2; K)| = \infty \iff \operatorname{rk} E(K) \ge 1$.

3. Given a pointed smooth plane quartic $(C, P_0) \in \mathcal{F}_{3,\mathrm{nh}}^0(K)$ and an oracle for $\mathrm{G1}_K$:
   - Effectively compute all $K$-rational bielliptic quotients $E_1, \dots, E_r$ of $C$ (each is an elliptic curve over $K$ with origin $\pi_i(P_0)$).
   - Query $\mathrm{G1}_K$ on each $E_i$. If some $E_i$ has $\operatorname{rk} E_i(K) \ge 1$, then $C(\le 2; K)$ is infinite (hence non-empty).
   - If every $E_i$ has $\operatorname{rk} E_i(K) = 0$, then $W_2^{\operatorname{Pic}^2}(C)$ contains no positive-rank $K$-abelian translates (and no $\mathbb{P}^1$ since $C$ is non-hyperelliptic). Thus **every** point $x \in C(\le 2; K)$ is $K$-isolated (including any Ueno points in $\pi_i^*(E_i(K)_{\mathrm{tors}})$). By `hexagon:2612.00905` Theorem 2 (`thm:effective-heights`), every $x \in C(\le 2; K)$ satisfies the explicit computable Weil height bound $h_{\mathbb{P}^2}(x) \le H_{\mathrm{eff}}(3, 2, D, \Gamma, |\Delta_{K_1}|)$. Enumerating all algebraic points of degree $\le 2$ over $K$ in $\mathbb{P}^2(\overline{K})$ up to height $H_{\mathrm{eff}}$ and testing membership in $C$ yields the **exact finite set** $C(\le 2; K)$.
   - For an unpointed smooth plane quartic $C \in \mathcal{F}_{3,\mathrm{nh}}(K)$ with an oracle for $\mathrm{H10}_{g=1}(K) \oplus \mathrm{G1}_K$, we first use $\mathrm{H10}_{g=1}(K)$ to determine which $K$-bielliptic quotients $E_i$ have $E_i(K) \neq \emptyset$, and then query $\mathrm{G1}_K$ on the Jacobians of those that do; if any has positive rank then $C(\le 2; K)$ is infinite (hence non-empty), and otherwise every point of $C(\le 2; K)$ is $K$-isolated and computed via $H_{\mathrm{eff}}$ as above, deciding $C(\le 2; K) \neq \emptyset$. $\square$

---

### Theorem 5 (Fiber-Dimension Wall for Curve-Fibered Closing Loci — Conditional on `hexagon:2612.00905`)

**Conditional on `hexagon:2612.00905` (Theorems 1 and 2).**
Let $K$ be a number field of degree $D = [K : \mathbb{Q}]$, and let $\pi \colon \mathcal{X} \to S$ be a projective morphism of varieties over $K$ whose fibers $C_s := \pi^{-1}(s)$ over a computable parameter set $S_0 \subseteq S(K)$ are smooth geometrically integral curves of genus $g \ge 2$.
1. **(Decidability of $K$-Rational and Sub-Threshold Degree-$\le d$ Fiber Solvability)**
   - The $K$-rational fiber solvability set $\{s \in S_0 : C_s(K) \neq \emptyset\}$ is **decidable**, with $|C_s(K)| \le B_{\mathrm{iso}}^{\le 1}(g, 1, D)$ uniformly for all $s \in S_0$.
   - For any $d \ge 1$, on the computable locus $S_0^{(d)} := \{s \in S_0 : d < \min(\gamma_{\overline{K}}(C_s), \mu_K(\operatorname{Jac}(C_s)))\}$, the bounded-degree fiber solvability set $\{s \in S_0^{(d)} : C_s(\le d; K) \neq \emptyset\}$ is **decidable**, with $|C_s(\le d; K)| \le B_{\mathrm{iso}}^{\le d}(g, d, D)$ uniformly for all $s \in S_0^{(d)}$.
2. **(Fiber-Dimension $\ge 2$ Wall Without $abc$)**
   No $\Sigma^0_1$-complete Diophantine problem over $K$ can be realized as $K$-rational fiber solvability (or sub-threshold degree-$\le d$ fiber solvability) of a family of smooth genus-$\ge 2$ curves (nor of genus-$0$ curves, which are decidable by Hasse–Minkowski). Combining this with the genus-one layer equivalence (where finiteness of $\Sha(E/K)[p^\infty]$ for some prime $p$, or weak BSD, renders the genus-$1$ curve layer decidable), any projective family $\pi \colon \mathcal{X} \to S$ over $K$ whose $K$-rational fiber solvability is $\Sigma^0_1$-complete must have **generic fiber dimension at least $2$**—recovering the fiber-dimension wall of the Manin programme *without assuming the $abc$ conjecture*.

**Proof.**
1. For each $s \in S_0$, the fiber $C_s$ is effectively presented from the coordinates of $s$ and the defining equations of $\pi \colon \mathcal{X} \to S$. For $d = 1$, $W_1^{\operatorname{Pic}^1}(C_s) \cong C_s$ has genus $g \ge 2$, so it contains neither a $\mathbb{P}^1$ nor any positive-dimensional abelian subvariety (regardless of $\mu_K(\operatorname{Jac}(C_s))$). Hence `hexagon:2612.00905` Theorems 1–2 directly decide $C_s(K) \neq \emptyset$ and bound $|C_s(K)| \le B_{\mathrm{iso}}^{\le 1}(g, 1, D)$ for every $s \in S_0$. For $d \ge 2$ and $s \in S_0^{(d)}$, Theorem 4(1) applies directly.
2. Since decidable sets cannot be $\Sigma^0_1$-complete, neither smooth genus-$0$ curve families (decidable by Hasse–Minkowski) nor smooth genus-$\ge 2$ curve families (decidable by Part (1)) can realize a $\Sigma^0_1$-complete set. Under finiteness of $\Sha[p^\infty]$ (or weak BSD), smooth genus-$1$ curve families are also decidable. Hence every $\Sigma^0_1$-complete projective family over $K$ has generic fiber dimension $\ge 2$. $\square$

---

### Theorem 6 (Bounded-Degree Special-Core Obstruction for General-Type Projective Families — Conditional on `hexagon:2612.00905`)

**Conditional on `hexagon:2612.00905` (Theorem 4 / `thm:higher-dim-bl`).**
Let $K$ be a number field of degree $D = [K : \mathbb{Q}]$, and let $\{X_s \subset \mathbb{P}^N_K\}_{s \in S_0}$ be an effectively presented family of projective geometrically integral varieties of general type of dimension $m \ge 2$, each cut out in degree $\le \sigma$.
1. **(Bounded-Degree Hyperbolic Decidability)** If for every $s \in S_0$ and every $1 \le e \le d$, the symmetric power $\operatorname{Sym}^e (X_s)_{\mathbb{C}}$ is Brody hyperbolic, then the degree-$\le d$ solvability set $\{s \in S_0 : X_s(\le d; K) \neq \emptyset\}$ is **decidable**, and
   $$\bigl|X_s(\le d; K)\bigr| \;\le\; \sum_{e=1}^d (eN + 1)\, B_e(N, \sigma, D) \qquad (\forall s \in S_0),$$
   where $B_e(N, \sigma, D)$ are the explicit constants of `hexagon:2612.00905` Theorem 4.
2. **(Structural Obstruction for Uniform-Dimension $\Sigma^0_1$-Complete Families)** Let $\{V_{\mathbf{x}} \subset \mathbb{P}^{N_{\mathrm{proj}}}_{\mathbb{Q}}\}_{\mathbf{x} \in \mathbb{Q}^n}$ be *any* effectively presented family of projective varieties of bounded defining degree $\le \sigma$ realizing a $\Sigma^0_1$-complete subset $D \subseteq \mathbb{Q}^n$ (in particular, the uniform-dimension hypersurface family of Theorem 1). Then for every $d \ge 1$, there exist infinitely many $\mathbf{x} \in D$ such that either $V_{\mathbf{x}}$ is not geometrically integral of general type, or $\operatorname{Sym}^e (V_{\mathbf{x}})_{\mathbb{C}}$ fails to be Brody hyperbolic for some $1 \le e \le d$ (and for $d = 1$, $(V_{\mathbf{x}})_{\mathbb{C}}$ fails to be Brody hyperbolic).

**Proof.**
1. By `hexagon:2612.00905` Theorem 4(3)–(4) (`thm:higher-dim-bl`), if $\operatorname{Sym}^e (X_s)_{\mathbb{C}}$ is Brody hyperbolic for $1 \le e \le d$, then $\operatorname{Sp}(\operatorname{Sym}^e X_s) = \emptyset$ (every positive-dimensional subvariety not of general type is ruled out by Brody hyperbolicity—in fact Brody hyperbolicity of $\operatorname{Sym}^e (X_s)_{\mathbb{C}}$ directly yields the explicit effective Chow height bound of Theorem 4(4) on every $y \in \operatorname{Sym}^e X_s(K)$). By Northcott's theorem on the Chow variety $\operatorname{Sym}^e X_s \hookrightarrow \mathbb{P}^{\binom{N+e}{e}-1}_K$, enumerating all $K$-rational points up to this effective Chow height bound and checking membership in $\operatorname{Sym}^e X_s$ computes the exact finite set $\operatorname{Sym}^e X_s(K)$ for each $1 \le e \le d$, hence decides $X_s(\le d; K) \neq \emptyset$. The uniform cardinality bound follows from Theorem 4(3).
2. Suppose for contradiction that there exists a finite set $F \subset D$ such that for every $\mathbf{x} \in D \setminus F$, $V_{\mathbf{x}}$ is geometrically integral of general type and $\operatorname{Sym}^e (V_{\mathbf{x}})_{\mathbb{C}}$ is Brody hyperbolic for $1 \le e \le d$. In particular (taking $e = 1$), for every $\mathbf{x} \in D \setminus F$ the variety $(V_{\mathbf{x}})_{\mathbb{C}}$ is Brody hyperbolic of general type. By `hexagon:2612.00905` Theorem 4(4), every rational point $P \in V_{\mathbf{x}}(\mathbb{Q})$ satisfies an explicit computable height bound $h(P) \le H_{\mathrm{Chow}}(\mathbf{x})$, where $H_{\mathrm{Chow}}(\mathbf{x})$ is computable from $\mathbf{x}$, $N_{\mathrm{proj}}$, and $\sigma$. Now consider the algorithm that, on input $\mathbf{x} \in \mathbb{Q}^n$:
   - if $\mathbf{x} \in F$, outputs YES;
   - otherwise, enumerates all $P \in \mathbb{P}^{N_{\mathrm{proj}}}(\mathbb{Q})$ of height $\le H_{\mathrm{Chow}}(\mathbf{x})$ and outputs YES if and only if some such $P$ lies on $V_{\mathbf{x}}$.
   If $\mathbf{x} \in D \setminus F$, then $V_{\mathbf{x}}(\mathbb{Q}) \neq \emptyset$ and every point of $V_{\mathbf{x}}(\mathbb{Q})$ has height $\le H_{\mathrm{Chow}}(\mathbf{x})$, so the algorithm outputs YES. If $\mathbf{x} \notin D$, then $V_{\mathbf{x}}(\mathbb{Q}) = \emptyset$, so no point of height $\le H_{\mathrm{Chow}}(\mathbf{x})$ lies on $V_{\mathbf{x}}$ and the algorithm outputs NO. Thus $D$ would be decidable, contradicting $\Sigma^0_1$-completeness. $\square$

---

## 4. Open Questions

1. **Unconditional Finite Existential Rank for Totally Real Number Fields:** Can Fehm–Hu's `arXiv:2612.13457` construction of a polynomial with computably finite fibers be carried out unconditionally over every totally real number field $K$ (using a number-field analogue of Bhargava–Burungale's radical height estimate in `arXiv:2612.08971`), removing the dependence on `hexagon:2612.00905` in Theorem 3(3)?
2. **Simultaneous Uniform Quantifier Count and Uniform Existential Degree:** Theorem 2(1) achieves uniform quantifier count $1 + R_0$ and uniform degree $d_0$ in all but one existential variable $y$ (with $\deg_y = O(n)$), while Theorem 2(3) shows that an injective polynomial $\mathbb{Q}^2 \to \mathbb{Q}$ removes the $O(n)$ degree growth. Does simultaneous uniform boundedness of quantifier count and total existential degree over $\mathbb{Q}$ *imply* the existence of a polynomial map $\mathbb{Q}^2 \to \mathbb{Q}$ with uniformly bounded finite fibers, or can it be established without Harvey Friedman's conjecture?
3. **Sharp Ambient Dimension $N_{\mathrm{proj}}$ in Theorem 1:** Theorem 1 gives $N_{\mathrm{proj}} = 8(R_{\mathbb{Q}} + 1) \le 22416$ uniformly for all $n$ and all c.e. $D \subseteq \mathbb{Q}^n$, while Theorem 5 shows that under `hexagon:2612.00905` plus finite $\Sha[p^\infty]$ the minimal fiber dimension is $\ge 2$ (so $N_{\mathrm{proj}} \ge 3$ for hypersurfaces). What is the true minimal uniform projective-hypersurface dimension $N_{\mathrm{proj}}^*$ over $\mathbb{Q}$?
4. **Degree-$2$ Points on Unpointed Smooth Plane Quartics:** In Theorem 4(2), passing to pointed smooth plane quartics $(C, P_0)$ guarantees that every $K$-bielliptic quotient $E_i$ has a $K$-point. For unpointed smooth plane quartics, is $\mathrm{INF}_{3,2}(K)$ still Turing-equivalent to $\mathrm{G1}_K$ alone, or does it genuinely require the genus-$1$ torsor solvability oracle $\mathrm{H10}_{g=1}(K)$?

---

## 5. References and Provenance

- **A. Fehm and G. Hu**, *The field of rational numbers has finite existential rank*, `arXiv:2612.13457` (2026). (Refereed-track preprint; Theorem 1.1, Proposition 2.1, Remark 2.3, Lemmas 3.2–3.3.)
- **M. Bhargava and A. Burungale**, *Hilbert's tenth problem over $\mathbb{Q}$* (`arXiv:2611.16130`, 2026) and *Totally real number fields* (`arXiv:2612.08971`, 2026). (Standing proved arithmetic inputs.)
- **D. Goel**, *Isolated Points on Curves Are Uniformly Bounded with Effective Heights in Every Degree*, `hexagon:2612.00905v1` (2026). (AI-assisted preprint, not independently audited; Theorems 1, 2, and 4 explicitly isolated as conditional hypotheses in Theorems 3–6.)
- **Manin's Bilinear Conjecture and Map Extension**, `hexagon:2612.00484` (2026).
- **D. Abramovich and J. Harris**, *Abelian varieties and curves in $W_d(C)$*, Compositio Math. 78 (1991), 227–238.
- **G. Faltings**, *Diophantine approximation on abelian varieties*, Ann. of Math. 133 (1991), 549–576.
- **J. Harris and J. H. Silverman**, *Bielliptic curves and symmetric products*, Proc. Amer. Math. Soc. 112 (1991), 347–356.
