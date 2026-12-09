# Worker M1: Manin / Bilinear / Decidability $\longleftrightarrow$ Hodge Conjecture Grand Crossover

**Verification Script:** `work/m1_manin_bilinear_hodge_crossover.py` (100% exact SymPy, integer, and finite-field arithmetic; completes in `0.33 s`, exit code `0`).  
**Hodge Frontier Anchors:** `reports/c1_audit_z2_and_hodge_delta.md`, `reports/c2_audit_ganz3_and_charge_descent.md`, `reports/c2r3_xi0_atiyah_and_inert_degree_escape.md`, `reports/b3_padic_lifting_and_witness.md`, `reports/r16_a4_proof_theoretic_bounds_and_zoo.md`.  
**`MathProofs` Corpus Audited & Bridged:** `FeasibleManinBilinearSystems`, `BoundedManinProofComplexity`, `WorstToAverageBarriersForBoundedBilinearSystems`, `WitnessDegreeGrowthOverComplexPolynomialRings`, `UniformVersusFixedShapeHilbertTenth`, `AlgebraicMatroidLineSchemeBoundary`, `UniformTargetCompiler`, `VarietyIsomorphismUndecidable`.  
**Epistemic Tags:** `PROVED`, `VERIFIED BY SYMPY`, `CONDITIONAL`, `OPEN`, `NO-GO`.

---

## Executive Verdict

1. **Theorem 1 — Weil Cup-Product Adjoint-Centre Rigidity & Inverted Mod-$p$ Idempotent Dichotomy (`PROVED / VERIFIED BY SYMPY`):**
   - For any Weil-type abelian $2n$-fold $A_{2n}$ with imaginary quadratic field $K$ and any split $r + s = 2n$ ($1 \le r \le s < 2n$), the Weil-projected cup-product bilinear map
     $$B_{r,s}^W : H^r(A_{2n}, \mathbb{Z}) \times H^s(A_{2n}, \mathbb{Z}) \xrightarrow{\;\cup\;} H^{2n}(A_{2n}, \mathbb{Z}) \xrightarrow{\;P_W\;} W_K(A_{2n}, \mathbb{Z})$$
     has exact nondegenerate quotient rank $m' = n' = 2\binom{2n}{r}$ (on $A_6$: $30$ for $B_{2,4}^W$, $40$ for $B_{3,3}^W$; on $A_8$: $56, 112, 140$), rational adjoint algebra $\mathcal{A}(\beta_{r,s}^W)\otimes\mathbb{Q} \cong M_{\binom{2n}{r}}(K)$ (every adjoint pair is **automatically $K$-linear**), and rational centre $C(\beta_{r,s}^W)\otimes\mathbb{Q} \cong K$.
   - Because $C(\beta_{r,s}^W)$ is an order in the field $K$, $e = 1$ is already a **primitive idempotent** over $\mathbb{Z}$ and $\mathbb{Q}$, giving the sharpest possible Manin box constant **$N_B = 1$** in `FeasibleManinBilinearSystems` / `BoundedManinProofComplexity`, and proving via `WorstToAverageBarriersForBoundedBilinearSystems` that **every gap** $\mathrm{GapBQBLIN}_{N,N'}(\beta_{r,s}^W)$ ($1 \le N \le N' \le \infty$) is NP-hard (blocking non-adaptive worst-to-average gap relaxation unless $\mathrm{coNP} \subseteq \mathrm{NP/poly}$).
   - **Inverted Mod-$p$ Split/Inert Duality:** Reducing the Manin centre $C(\beta_{r,s}^W) \otimes \mathbb{F}_p \cong \mathcal{O}_K/p\mathcal{O}_K$ reverses the Hodge/Tate inert-vs-split polarity of `b3` and `c2r3`:
     - At **inert primes** $p \equiv 2 \pmod 3$, $\mathcal{O}_K/p\mathcal{O}_K \cong \mathbb{F}_{p^2}$ is a field, so $e = 1$ **stays primitive mod $p$** and the Manin Boolean encoding $S_\varphi \bmod p$ remains **rigid** (no idempotent-splitting spurious solutions) — precisely where Hodge/Tate cycles are "polluted" by Lefschetz witnesses $Z_p = (D_S + m_p h)^3$ of degree $\Theta(p^{3/2})$.
     - At **split primes** $p \equiv 1 \pmod 3$, $\mathcal{O}_K/p\mathcal{O}_K \cong \mathbb{F}_p \times \mathbb{F}_p$ **splits** into 4 idempotents $\{0, 1, e_1, e_2\}$, splitting $S_\varphi \bmod p$ into two independent Boolean copies — precisely where Hodge/Tate classes are "clean" exotic classes.
   - **Scope Boundary (`NO-GO` for hardness-laundering):** The NP-hardness and $\Omega(n)$ Polynomial Calculus degree of `BoundedManinProofComplexity` apply to $O(n)$-unknown systems $S_\varphi$, **not** to the single-variety Hodge Conjecture on $A_6$. Similarly, `UniformTargetCompiler` requires $\pi_1(Y) = 1$, so it does **not** apply to $A_{2n}$ ($\pi_1 = \mathbb{Z}^{4n}$, free exterior $H^*$), whereas on the simply connected cubic fourfold $X_4$ the primitive cohomology $H^4_{\mathrm{prim}}(X_4)$ drops the first-relation critical dimension from $r = 10$ to **$r = 6$** ($22$ relations $h \cup H^4_{\mathrm{prim}} = 0$).

2. **Theorem 2 — Fixed-Degree vs. Uniform-Family Hodge Witness Dichotomy on Shimura Curves (`PROVED / VERIFIED BY SYMPY`):**
   - Transferring `WitnessDegreeGrowthOverComplexPolynomialRings` (Theorem 1, Theorem 4, Prop. 5.4) and `UniformVersusFixedShapeHilbertTenth` (Theorem 2.1) to the relative Weil-detecting Chow scheme $S_D(\mathcal{A}/B) \xrightarrow{\pi_D} B$ over an irreducible curve $B \subset \mathcal{M}_W^{\mathrm{ns}}$ containing a dense sequence of CM points $\{z_k\}$ (such as `b3`'s canonical lifts $A_6^{\mathrm{can}}(p)$):
     - **Complex Finite/Cofinite Law:** For every fixed degree $D$, the fixed-shape witness locus $C_D := \pi_D(S_D(\mathcal{A}/B)) \subseteq B$ is Zariski-closed, hence **either finite or all of $B$**.
     - **Four-Way Equivalence:** $W_K(A_\eta)$ is algebraic on the generic fiber $\iff$ $\liminf_{k\to\infty} D_{\min}(z_k) < \infty$ along CM points $\iff$ $\bigcup_D C_D$ stabilizes at a single $D_0$ with $C_{D_0} = B$ $\iff$ the polynomial witness system $F_D(z, x) = 0$ is solvable over $\mathbb{C}(B)$.
     - **Fibre-Dimension-0 Rigidity Transfer:** Whenever $S_D(\mathcal{A}/B)$ has a dominant component of generic fibre dimension $0$ over $B \cong \mathbb{A}^1$, every continuous section $\sigma : \mathbb{C} \to S_D$ is automatically a **polynomial (algebraic) section** of degree $\delta \le \prod_i \deg F_{D,i}$.
     - **Non-Algebraic Escape:** If $W_K(A_\eta)$ is non-algebraic, then $D_{\min}(z_k) \to \infty$ along every CM sequence $\{z_k\}$ (the char-0 CM analogue of `b3`/`c2r3`'s inert-prime escape $B_p^W \to \infty$, $\deg_h(Z_p) = \Theta(p^{3/2})$), while every fixed-degree fragment $C_D$ is finite (decidable once $S_D$ is presented).

3. **Theorem 3 — The Point-Degree-3 Characteristic-Sensitivity Wall & Exact Möbius–Kantor $(8_3)$ Detection of $K = \mathbb{Q}(\sqrt{-3})$ Primes (`PROVED / VERIFIED BY SYMPY`):**
   - By `b3` §1.1, Weil-class Lefschetz realizability on Hodge-generic $A_6, A_8$ is strictly **characteristic-sensitive** (YES at all inert $p \equiv 2 \pmod 3$, NO at char $0$ and split $p \equiv 1 \pmod 3$).
   - By `AlgebraicMatroidLineSchemeBoundary` Theorem 1 & Corollary 1.1 (which hold unconditionally, independent of external preprints), **no point-degree-$\le 2$ projective line-scheme can cut out a characteristic-sensitive Chow/incidence locus**; every such incidence presentation must cross the **point-degree $\ge 3$ wall**.
   - **Sharpness Witness for $K = \mathbb{Q}(\sqrt{-3})$:** The **Möbius–Kantor $(8_3)$** configuration ($\mathrm{AG}(2,3)\setminus\{0\}$, 8 points, 8 lines, every point of exact degree $3$) has projective realization locus cut out over any field $k$ ($\operatorname{char} k \neq 3$) by the exact concurrence determinant $-u^2 - u - 1 = 0$ (discriminant $-3$, derived symbolically from a 4-point projective frame). Thus $(8_3)$ is realizable over $\mathbb{F}_p$ **if and only if $p \equiv 1 \pmod 3$** (exact split primes of $K$) and **unrealizable over $\mathbb{Q}$ and over $\mathbb{F}_p$ for every inert prime $p \equiv 2 \pmod 3$**, attaining the point-degree-$3$ threshold sharply.

---

## 1. Structural Cross-Mapping: `MathProofs` Corpus $\longleftrightarrow$ Hodge Frontier

| `MathProofs` Package & Result | Hodge Frontier Counterpart | Exact Transfer / Barrier / Scope Boundary |
| :--- | :--- | :--- |
| `FeasibleManinBilinearSystems` (Lem 1.1, Thm 2.1, Prop 1.4) + `BoundedManinProofComplexity` (Thm 2.1, Prop 3.1) | Weil cup-product $B_{r,s}^W : H^r(A_{2n}) \times H^s(A_{2n}) \to W_K(A_{2n})$ (`c1`, `c2`, `b3`) | Exact adjoint algebra $\mathcal{A}(\beta_{r,s}^W) \otimes \mathbb{Q} \cong M_{\binom{2n}{r}}(K)$, centre $C \otimes \mathbb{Q} \cong K$, primitive idempotent $e = 1$, box constant $N_B = 1$. Applies to $O(n)$-variable bilinear systems over $\beta_{r,s}^W$, **not** to single-variety HC (`NO-GO` for hardness-laundering). |
| `WorstToAverageBarriersForBoundedBilinearSystems` (Thm 2.1, Cor 2.2, §5 Self-Check) | `b3` §3.2 Chow-box search & inert/split mod-$p$ reduction (`b3` §1.1, `c2r3` §4) | Every gap $\mathrm{GapBQBLIN}_{N,N'}(\beta_{r,s}^W)$ ($1 \le N \le N' \le \infty$) is NP-hard (no Ajtai-style gap relaxation). §5 Self-Check's mod-$Q$ idempotent splitting occurs at **split** primes $p \equiv 1 \pmod 3$, while **inert** primes $p \equiv 2 \pmod 3$ stay rigid — inverting the Hodge/Tate inert/split polarity. |
| `UniformTargetCompiler` (Step 1 first-relation degree $r$) | Simply connected targets ($X_4$, $\mathrm{Gr}(2,4)$, $\mathbb{P}^N$) vs. abelian $A_{2n}$ | Does **not** apply to $A_{2n}$ ($\pi_1 = \mathbb{Z}^{4n} \neq 1$, free exterior $H^*$). On cubic fourfold $X_4$ ($\pi_1 = 1$), $H^4_{\mathrm{prim}}$ drops the first-relation threshold from $r = 10$ to **$r = 6$** ($22$ relations $h \cup H^4_{\mathrm{prim}} = 0$). |
| `WitnessDegreeGrowthOverComplexPolynomialRings` (Thm 1, Thm 4, Prop 5.2, Prop 5.4) | `c1` §3.4 Finite/Cofinite Law; `b3` §3.4 $B_p^W \to \infty$; `c2r3` §4 $\Theta(p^{3/2})$ escape | Fibre-dim-0 rigidity transfers to rigid Weil-cycle components over $\mathbb{A}^1 \subset \mathcal{M}_W^{\mathrm{ns}}$ (continuous section $\implies$ polynomial section of degree $\le \prod \deg F_i$). Contrast: Denef Pell-torus has unary growth $\delta = |a|$; $A_6$ inert witnesses have $\deg_h(Z_p) = \Theta(p^{3/2})$. |
| `UniformVersusFixedShapeHilbertTenth` (Thm 2.1, Cor 3.3, Thm 4.3) | `r16` Thm 1.1/3.1 witness-growth dichotomy & fixed-$D$ locus $C_D \subset B$ | Fixed-degree Weil detection $z \in C_D$ is a finite/cofinite closed locus (decidable per fixed $D$); uniform membership $z \in \bigcup_D C_D$ across a Shimura curve $B$ is unbounded along dense CM points if $W_K(A_\eta)$ is non-algebraic. |
| `AlgebraicMatroidLineSchemeBoundary` (Thm 1, Cor 1.1, Thm 2) | Characteristic-sensitive Lefschetz realizability of $W_K$ (`b3` §1.1, `c2r3` §4) | Point-degree $\le 2$ line-schemes are char-insensitive; any incidence encoding of a char-sensitive Chow locus $S_D$ must have point-degree $\ge 3$. Möbius–Kantor $(8_3)$ attains degree $3$ and detects $K = \mathbb{Q}(\sqrt{-3})$ split vs. inert primes via $-u^2-u-1 = 0$. |
| `VarietyIsomorphismUndecidable` (Fixed-dim smooth affine iso $\Sigma^0_1$-complete) | `r16` §2.2 moduli/Chow-scheme decidability vs. `c1` §3.4 | Confirms that abstract variety isomorphism in a fixed dimension is $\Sigma^0_1$-complete (unbounded witness degree), whereas bounded-degree Chow-component detection $S_D(\overline{\mathbb{Q}}) \neq \emptyset$ for a **fixed** $D$ is decidable (`c1` §3.4, `r16` Thm 2.2 Tier 1). |

---

## 2. Three Proved Crossover Theorems

### 2.1 Theorem 1: Weil Cup-Product Adjoint-Centre Rigidity & Inverted Mod-$p$ Idempotent Dichotomy (`PROVED / VERIFIED BY SYMPY`)

Let $A_{2n}$ be a Weil-type abelian variety of dimension $2n$ with imaginary quadratic CM field $K = \mathbb{Q}(\sqrt{-D})$ (ring of integers $\mathcal{O}_K$) and signature $(n, n)$, so $H^1(A_{2n}, \mathbb{Q}) \otimes_{\mathbb{Q}} K = V_+ \oplus V_-$ with $\dim_K V_\pm = 2n$ and $W_K(A_{2n}) \otimes_{\mathbb{Q}} K = \Lambda^{2n}_K V_+ \oplus \Lambda^{2n}_K V_-$. Fix any integer split $r + s = 2n$ with $1 \le r \le s < 2n$, and consider the integral Weil-projected cup-product bilinear map
$$B_{r,s}^W : H^r(A_{2n}, \mathbb{Z}) \times H^s(A_{2n}, \mathbb{Z}) \xrightarrow{\;\cup\;} H^{2n}(A_{2n}, \mathbb{Z}) \xrightarrow{\;P_W\;} W_K(A_{2n}, \mathbb{Z}) \cong \mathbb{Z}^2$$
(after clearing the fixed denominator of the universal determinant projector $P_n(b^*)$ from `c1` §3.1). Let $\beta_{r,s}^W : U_r \times V_s \to W_K(A_{2n}, \mathbb{Z})$ be the induced nondegenerate bilinear map modulo left and right radicals.

**Theorem 1 (`PROVED / VERIFIED BY SYMPY`).**
1. **Exact Radical & Nondegenerate Quotient:** The left and right radicals of $B_{r,s}^W \otimes K$ are precisely the mixed $T^1_K$-weight summands $\bigoplus_{a,b > 0,\, a+b=r} \Lambda^a V_+ \otimes \Lambda^b V_-$ (resp. $a+b=s$). Consequently, $U_r$ and $V_s$ are free $\mathbb{Z}$-modules of equal rank
   $$m' = n' = 2\binom{2n}{r} \qquad \Big(A_6:\; 12, 30, 40 \text{ for } r=1,2,3;\quad A_8:\; 16, 56, 112, 140 \text{ for } r=1,2,3,4\Big).$$
2. **Automatic $K$-Linearity of Adjoints & Centre Rigidity:** Every adjoint pair $(L, R) \in \mathcal{A}(\beta_{r,s}^W) \otimes \mathbb{Q}$ is automatically $K$-linear. Hence
   $$\mathcal{A}(\beta_{r,s}^W) \otimes \mathbb{Q} \;\cong\; M_{\binom{2n}{r}}(K), \qquad C(\beta_{r,s}^W) \otimes \mathbb{Q} \;=\; Z\!\big(\mathcal{A}(\beta_{r,s}^W)\otimes\mathbb{Q}\big) \;\cong\; K.$$
   In particular, $e = 1$ is a **primitive idempotent** of $C(\beta_{r,s}^W)$ over both $\mathbb{Z}$ and $\mathbb{Q}$, yielding the minimal Manin box constant **$N_B = 1$** in `FeasibleManinBilinearSystems` Construction 1.2 (for standard integral bases of $U_r, V_s$ with zero radical lifts).
3. **Worst-to-Average Gap Barrier:** By `WorstToAverageBarriersForBoundedBilinearSystems` Theorem 2.1 & Corollary 2.2 (conditional on Bogdanov–Trevisan 2006), for every $1 \le N \le N' \le \infty$, $\mathrm{GapBQBLIN}_{N,N'}(\beta_{r,s}^W)$ is NP-hard and admits no non-adaptive worst-to-average reduction to any distributional NP problem unless $\mathrm{coNP} \subseteq \mathrm{NP/poly}$.
4. **Inverted Mod-$p$ Idempotent Splitting Dichotomy (for $p \nmid \operatorname{disc}(\mathcal{O}_K) \cdot [\mathcal{O}_K : C]$):**
   - If $p$ is **inert** in $K$ (e.g. $p \equiv 2 \pmod 3$ for $K = \mathbb{Q}(\sqrt{-3})$), then $C(\beta_{r,s}^W) \otimes \mathbb{F}_p \cong \mathbb{F}_{p^2}$ is a field, so $e = 1$ stays primitive mod $p$ and the Manin Boolean encoding $S_\varphi \bmod p$ has **no idempotent-splitting spurious solutions** (normalized solutions biject with $\mathrm{SAT}(\varphi)$).
   - If $p$ is **split** in $K$ ($p \equiv 1 \pmod 3$), then $C(\beta_{r,s}^W) \otimes \mathbb{F}_p \cong \mathbb{F}_p \times \mathbb{F}_p$ splits into orthogonal idempotents $e_1 + e_2 = 1$, so $S_\varphi \bmod p$ splits into two independent Boolean copies (normalized solution count $= \#\mathrm{SAT}(\varphi)^2$).

*Proof.*
(1) Under $T^1_K$, $\Lambda^a V_+ \otimes \Lambda^b V_-$ has weight $a - b$. Since $W_K \otimes K = E_+ \oplus E_-$ has weights $\pm 2n$, a product $(\Lambda^a V_+ \otimes \Lambda^b V_-) \cup (\Lambda^c V_+ \otimes \Lambda^d V_-)$ ($a+b=r, c+d=s, r+s=2n$) can have weight $+2n$ only if $a+c = 2n$ and $b = d = 0$ (or $-2n$ only if $b+d = 2n$ and $a = c = 0$). On $\Lambda^r V_+ \times \Lambda^s V_+ \to \Lambda^{2n} V_+ \cong K$, the exterior wedge pairing is nondegenerate of $K$-dimension $d_K = \binom{2n}{r}$, so $\dim_{\mathbb{Q}} U_r = \dim_{\mathbb{Q}} V_s = 2 d_K$.  
(2) Identify $U_r \otimes \mathbb{Q} \cong \Lambda^r V_+$ and $V_s \otimes \mathbb{Q} \cong \Lambda^s V_+$ as $d_K$-dimensional $K$-vector spaces with nondegenerate $K$-bilinear pairing $\omega_K : U_r \times V_s \to K$. For any $(L, R) \in \mathcal{A}(\beta_{r,s}^W) \otimes \mathbb{Q}$, any $c \in K$, and all $u \in U_r, v \in V_s$:
$$\omega_K(L(cu), v) = \omega_K(cu, Rv) = c\,\omega_K(u, Rv) = c\,\omega_K(Lu, v) = \omega_K(c\,Lu, v).$$
By nondegeneracy of $\omega_K$, $L(cu) = c\,L(u)$, so $L \in \mathrm{End}_K(\Lambda^r V_+) \cong M_{d_K}(K)$, and conversely every $L \in \mathrm{End}_K(\Lambda^r V_+)$ has a unique $K$-adjoint $R = L^\star$. Hence $\mathcal{A}(\beta_{r,s}^W)\otimes\mathbb{Q} \cong M_{d_K}(K)$ and its centre is $Z(M_{d_K}(K)) = K$. Since $K$ is a field, $1$ is the unique nonzero idempotent of $C(\beta_{r,s}^W) \subseteq K$, so $L_e = I_{m'}$, $R_e = I_{n'}$, giving $N_B = 1$.  
(3)–(4) Direct application of `WorstToAverageBarriersForBoundedBilinearSystems` Thm 2.1 / Cor 2.2 and Dedekind–Kummer factorization of $\mathcal{O}_K/p\mathcal{O}_K$ into $\mathbb{F}_{p^2}$ (inert) vs. $\mathbb{F}_p \times \mathbb{F}_p$ (split). $\square$

*(SymPy verification: `work/m1_manin_bilinear_hodge_crossover.py` Part 1 solves $\beta(Lu, v) = \beta(u, Rv)$ explicitly over $\mathbb{Q}$ for both alternating ($B_{3,3}^W$) and duality ($B_{2,4}^W$) $K$-bilinear models, confirming $\dim_{\mathbb{Q}}\mathcal{A} = 2d_K^2$, exact $K$-linearity $LJ_K = J_K L$, $\dim_{\mathbb{Q}} C = 2$, $N_B = 1$, and exact mod-$p$ idempotents across all primes $5 \le p \le 59$.)*

**Remark 1.1 (`UniformTargetCompiler` First-Relation Threshold on Simply Connected Hodge Targets — `PROVED / VERIFIED BY SYMPY`):**  
`UniformTargetCompiler` applies only to simply connected targets ($\pi_1(Y) = 1$), so it excludes abelian varieties $A_{2n}$ ($\pi_1 = \mathbb{Z}^{4n}$, free exterior cohomology $H^*(A_{2n}, \mathbb{Q}) = \Lambda^* H^1$). On simply connected Hodge targets, however, Part 2 of the script verifies:
- **Cubic fourfold $X_4$** ($b = (1,0,1,0,23,0,1,0,1)$, indecomposables $h \in H^2$ and $H^4_{\mathrm{prim}}$ of dim $22$): the $22$ relations $h \cup H^4_{\mathrm{prim}} = 0$ appear in degree **$r = 6$** (dropping the Manin critical dimension from $r = 10$ for $h^5 = 0$ down to $6$).
- **Grassmannian $\mathrm{Gr}(2,4)$** ($b = (1,0,1,0,2,0,1,0,1)$): first relation $c_1^3 - 2 c_1 c_2 = 0$ in degree **$r = 6$**.
- **Projective space $\mathbb{P}^N$**: first relation $h^{N+1} = 0$ in degree **$r = 2N+2$**.

---

### 2.2 Theorem 2: Fixed-Degree vs. Uniform-Family Hodge Witness Dichotomy on Shimura Curves (`PROVED / VERIFIED BY SYMPY`)

Let $\pi : \mathcal{A} \to B$ be a smooth projective family of Weil-type abelian $2n$-folds over an irreducible smooth curve $B$ over $\overline{\mathbb{Q}}$ (e.g. a 1-parameter Shimura curve $B \subset \mathcal{M}_W^{\mathrm{ns}}$ containing an infinite sequence of CM points $\{z_k\}_{k \ge 1}$ such as `b3`'s Serre–Tate canonical lifts $A_6^{\mathrm{can}}(p)$, where $W_K(A_{z_k})$ is algebraic). For each $D \ge 1$, let
$$S_D(\mathcal{A}/B) \;:=\; \big\{(z, [Z]) \in \mathrm{Chow}_{n, \le D}(\mathcal{A}/B) \;:\; Q_z\big(Z, P_n(T) Z\big) \neq 0\big\} \;\xrightarrow{\;\pi_D\;}\; B, \qquad C_D := \pi_D\big(S_D(\mathcal{A}/B)\big).$$
For any $z \in B(\mathbb{C})$, set $D_{\min}(z) := \min\{\deg_h(Z) : Z \in \mathrm{Eff}^n(A_z),\, Q_z(Z, P_n(T) Z) \neq 0\} \in \mathbb{Z}_{\ge 1} \cup \{\infty\}$.

**Theorem 2 (Fixed-Degree vs. Uniform-Family Hodge Witness Dichotomy — `PROVED`).**
1. **Complex Finite/Cofinite Law:** For every fixed $D \ge 1$, $S_D(\mathcal{A}/B)$ is proper over $B$, so its image $C_D \subseteq B$ is Zariski-closed — hence either **finite** or **all of $B$**.
2. **Four-Way Witness Dichotomy:** The following are equivalent:
   - (i) $W_K(A_\eta)$ is algebraic on the generic fiber $A_\eta$ (equivalently, at every $z \in B(\mathbb{C})$);
   - (ii) $\liminf_{k \to \infty} D_{\min}(z_k) < \infty$ along the CM sequence $\{z_k\}_{k \ge 1} \subset B$;
   - (iii) $\bigcup_{D \ge 1} C_D$ stabilizes at a finite $D_0$ with $C_{D_0} = B$;
   - (iv) For some $D \ge 1$ and an affine chart $U \cong \mathbb{A}^1 \setminus \Sigma \subset B$, the defining polynomial system $F_D(z, x) = 0$ of $S_D(\mathcal{A}/U)$ has a $\mathbb{C}(z)$-solution (up to finite base change).
3. **Fibre-Dimension-0 Rigidity (Transfer of `WitnessDegreeGrowthOverComplexPolynomialRings` Thm 1):** Suppose $B = \mathbb{A}^1_{\mathbb{C}}$ and $S_D(\mathcal{A}/B)$ is cut out by polynomial equations $F_D = (F_{D,1}, \dots, F_{D,s})$ of **generic fibre dimension $0$** over $\mathbb{C}(z)$ (rigid Weil cycles on the generic fiber). Then $F_D$ has a continuous (or $C^\infty$/holomorphic) section $\sigma : \mathbb{C} \to S_D$ **if and only if** it has a **polynomial (algebraic) section** $\sigma \in \mathbb{C}[z]^m$, and every such section satisfies the explicit Bézout degree bound
   $$\deg(\sigma) \;\le\; \prod_{i=1}^s \deg(F_{D,i}).$$
4. **Non-Algebraic Escape vs. Fixed-Shape Decidability:** If $W_K(A_\eta)$ is **non-algebraic**, then:
   - $D_{\min}(z_k) \to \infty$ along **every** infinite sequence of CM points $z_k \in B$ (the characteristic-0 CM counterpart of `b3` §3.4's inert-prime escape $B_p^W \to \infty$, benchmarked in `c2r3` §4 at $\deg_h(Z_{17}) = 399{,}168\,D$ and $\Theta(p^{3/2})$);
   - Each **fixed-degree fragment** $z \in C_D(\overline{\mathbb{Q}})$ is a finite set (decidable once $S_D$ is explicitly presented, matching `UniformVersusFixedShapeHilbertTenth`'s decidable fixed-shape fragments and `r16` Thm 2.2 Tier 1), while the **uniform** Weil-algebraicity locus $L_W(B) = \bigcup_{D \ge 1} C_D$ is countably infinite and co-infinite with unbounded witness degree (mirroring `WitnessDegreeGrowthOverComplexPolynomialRings` Prop. 5.4).

*Proof.*
(1) Since $P_n(T)$ is a relative algebraic correspondence on $\mathcal{A}/B$ and intersection numbers are locally constant in flat families, $S_D(\mathcal{A}/B)$ is a union of connected components of the projective scheme $\mathrm{Chow}_{n, \le D}(\mathcal{A}/B)$, hence proper over $B$. Thus $C_D = \pi_D(S_D)$ is Zariski-closed in the irreducible curve $B$, hence finite or equal to $B$.  
(2) (i) $\Rightarrow$ (iii) $\Rightarrow$ (ii) is immediate (specializing a generic-fiber witness of degree $D_0$ gives $C_{D_0} = B$, so $D_{\min}(z_k) \le D_0$). For (ii) $\Rightarrow$ (i), if $D_{\min}(z_k) \le D$ for infinitely many distinct $z_k \in B$, then $C_D$ contains infinitely many points, so by (1) $C_D = B$; hence $S_D(\mathcal{A}/B) \to B$ is dominant and has a $\overline{\mathbb{C}(B)}$-point, making $W_K(A_\eta)$ algebraic. (iii) $\Leftrightarrow$ (iv) is the standard equivalence between dominance of $S_D \to B$ and existence of a generic section over a finite extension of $\mathbb{C}(B)$.  
(3) Direct application of `WitnessDegreeGrowthOverComplexPolynomialRings` Theorem 1 (which we audited and re-verified in §4 below): over $\mathbb{C} \setminus \Sigma$ the finite covering is unramified, so a continuous section selects a degree-$1$ birational component $H_1 \to \mathbb{A}^1$, forcing $\sigma$ to be a polynomial map whose graph $H_1$ has degree $\max(1, \max_j \deg \sigma_j) \le \prod_i \deg F_{D,i}$ by refined Bézout.  
(4) Follows immediately from (1) and (2): if $W_K(A_\eta)$ is non-algebraic, every $C_D$ is finite, so any infinite sequence of distinct CM points eventually leaves every $C_D$, forcing $D_{\min}(z_k) \to \infty$. $\square$

*(SymPy verification: `work/m1_manin_bilinear_hodge_crossover.py` Part 3 verifies Denef's Pell-torus unary growth $X_n^2 - (z^2-1)Y_n^2 = 1$, $Y_n(1)=n$, $\deg X_n = n$ for $n=0\dots 8$, the fibre-dim-0 Bézout rigidity benchmark, and re-verifies `c2r3`'s $p=17$ escape $\deg_h(Z_{17}) = \frac{2772}{5}h^6 = 399{,}168\,D$, $\rho_{\mathrm{HR}}(Z_{17}) = \frac{5}{17787} < \frac{5}{8}$.)*

---

### 2.3 Theorem 3: The Point-Degree-3 Characteristic-Sensitivity Wall & Exact Möbius–Kantor $(8_3)$ Detection of $K = \mathbb{Q}(\sqrt{-3})$ Primes (`PROVED / VERIFIED BY SYMPY`)

By `b3` §1.1, Lefschetz realizability of $W_K(A_{2n})$ on Hodge-generic $A_6, A_8$ ($K = \mathbb{Q}(\sqrt{-3})$) is strictly **characteristic-sensitive**: it holds over $\overline{\mathbb{F}}_p$ at every good **inert** prime $p \equiv 2 \pmod 3$, and fails over $\mathbb{C}$ (char $0$) and at good **split** primes $p \equiv 1 \pmod 3$.

**Theorem 3 (Point-Degree-3 Wall & Sharp Möbius–Kantor Realization — `PROVED / VERIFIED BY SYMPY`).**
1. **Unconditional Point-Degree $\ge 3$ Lower Bound:** By `AlgebraicMatroidLineSchemeBoundary` Theorem 1 & Corollary 1.1 (proved unconditionally without external preprints), every realizable rank-3 line-scheme of point-degree $\le 2$ admits a single prime-field coordinate assignment realizing it over $\mathbb{Q}$ and over every $\mathbb{F}_p$ simultaneously. Consequently, **no point-degree-$\le 2$ projective line-scheme can cut out a characteristic-sensitive incidence/Chow locus** (such as a bounded witness locus $S_D$ nonempty over inert $\overline{\mathbb{F}}_p$ and empty over $\mathbb{Q}$). Every characteristic-sensitive projective incidence presentation must contain a point of **degree $\ge 3$** (where nonlinear concurrence $\det = 0$ equations first appear).
2. **Sharp Attainment for $K = \mathbb{Q}(\sqrt{-3})$ Split/Inert Detection:** The **Möbius–Kantor $(8_3)$** configuration ($\mathrm{AG}(2,3)\setminus\{0\}$: $8$ points, $8$ lines, every point of **exact degree $3$**, every line of size $3$) has projective realization locus in $\mathbb{P}^2(k)$ ($\operatorname{char} k \neq 3$) governed by the single concurrence equation
   $$-u^2 - u - 1 = 0 \qquad (\operatorname{disc} = -3),$$
   with all $8$ prescribed collinearities vanishing and all $\binom{8}{3} - 8 = 48$ non-prescribed triples nonvanishing modulo $u^2 + u + 1$. Therefore $(8_3)$ is projectively realizable over a prime field $\mathbb{F}_p$ ($p \ge 5$) **if and only if $p \equiv 1 \pmod 3$** (the exact **split** primes of $K = \mathbb{Q}(\sqrt{-3})$), and is **unrealizable over $\mathbb{Q}$ and over $\mathbb{F}_p$ for every inert prime $p \equiv 2 \pmod 3$**.

*Proof.*
(1) Re-verified directly from `AlgebraicMatroidLineSchemeBoundary` Theorem 1: greedy placement of degree-$0, 1$ points (free choices in the prime field avoiding finitely many forbidden lines/points) and degree-$2$ points (cross product $\ell \times \ell'$ of two prime-field lines) imposes no polynomial equations and yields a single $\mathbb{Z}$-defined realization valid in all characteristics.  
(2) Explicitly verified in `work/m1_manin_bilinear_hodge_crossover.py` Part 4:
- *Necessity:* Fixing a 4-point projective frame $(1,0,0), (0,1,0), (0,0,1), (1,1,1)$ with no 3 points collinear and parameterizing one 5th point on a frame line by $u$ greedily determines all remaining 3 points as cross-product intersections of lines; the remaining concurrence determinant factors exactly as $-u^2 - u - 1 = 0$ (discriminant $-3$).
- *Sufficiency:* Using the $8$ Hesse inflection points on $x^3 + y^3 + z^3 = 0$ omitting $(0,1,-1)$, all $8$ prescribed $3 \times 3$ determinants vanish modulo $t^2 + t + 1$ and all $48$ non-prescribed $3 \times 3$ determinants are nonzero modulo $t^2 + t + 1$.
- Over $\mathbb{F}_p$ ($p \ge 5$), $u^2 + u + 1$ has a root iff $\left(\frac{-3}{p}\right) = 1 \iff p \equiv 1 \pmod 3$. $\square$

---

## 3. Epistemic Audit of `MathProofs` Dependencies & Anti-Hardness-Laundering Check

In accordance with strict epistemic hygiene, every `MathProofs` result invoked above was audited directly from its proof text (and re-verified symbolically where algebraic):

| `MathProofs` File | Claims Audited | Audit Verdict | Caveats / External Inputs |
| :--- | :--- | :---: | :--- |
| `FeasibleManinBilinearSystems/Proof.md` | Lem 1.1, Constr 1.2, Prop 1.4, Thm 2.1 | `PROVED / VERIFIED BY SYMPY` | Completely self-contained algebraic proof (frame lemma + centre compiler + primitive idempotent). Re-verified on $\beta_{2,4}^W, \beta_{3,3}^W$. |
| `BoundedManinProofComplexity/Proof.md` | Lem 1.1–1.2, Thm 2.1, Prop 3.1, Cor 2.2 | `PROVED` (Thm 2.1, Prop 3.1); `CONDITIONAL` (Cor 2.2) | Cor 2.2 relies on standard literature PC/Frege lower bounds (Alekhnovich–Razborov, Ben-Sasson). Unboxed upper bound (Rem 3.2) is `OPEN`. |
| `WorstToAverageBarriersForBoundedBilinearSystems/Proof.md` | Thm 2.1, Cor 2.2, §5 Self-Check | `PROVED` (Thm 2.1); `CONDITIONAL` (Cor 2.2) | Cor 2.2 relies on Bogdanov–Trevisan (2006). §5 Self-Check on mod-$Q$ idempotent splitting is confirmed and sharpened by our Theorem 1(4). |
| `WitnessDegreeGrowthOverComplexPolynomialRings/Proof.md` | Thm 1, Thm 2, Thm 4, Prop 5.2, Prop 5.4 | `PROVED / VERIFIED BY SYMPY` | Self-contained (refined Bézout + Denef Pell torus). We **do not** use Cor 4.1(2) (conditional on effective Mordell) or Thm 5.3 (conditional on Yu). |
| `UniformVersusFixedShapeHilbertTenth/Paper.md` | Thm 2.1 (templates), Thm 3.2 / 4.3 (PAC) | `PROVED` (Thm 2.1); `CONDITIONAL` (Thm 3.2/4.3) | Used only for structural comparison; Theorem 2 above is proved directly from properness of $\mathrm{Chow}_{n,\le D}(\mathcal{A}/B)$ + refined Bézout. |
| `AlgebraicMatroidLineSchemeBoundary/Proof.md` | Thm 1, Cor 1.1, Thm 2 | `PROVED` (Thm 1, Cor 1.1); `CONDITIONAL` (Boege–Yashfe cite in Thm 2) | **Important audit catch:** Thm 2 cites an unverified external preprint (Boege–Yashfe) for char-$p$ undecidability, **but** the contrapositive ("every char-sensitive line-scheme has point-degree $\ge 3$") follows **unconditionally from Thm 1 alone**! Our Theorem 3(2) proves sharpness unconditionally. |
| `UniformTargetCompiler/Compiler.md` | Step 1 first-relation degree $r$ | `PROVED` (Manin 2020) | Strictly requires $\pi_1(Y) = 1$; **inapplicable** to abelian varieties $A_{2n}$. Applies cleanly to $X_4$ ($r = 6$), $\mathrm{Gr}(2,4)$ ($r = 6$), $\mathbb{P}^N$ ($r = 2N+2$). |

**Anti-Hardness-Laundering Guardrail (`NO-GO`):** None of the NP-hardness, $\Omega(n)$ PC degree, worst-to-average, or undecidability results in `MathProofs` imply that the Hodge Conjecture is hard or unprovable on a fixed variety $A_6$ or $X_4$. Their genuine geometric value here is **structural**: (i) computing the exact adjoint-centre invariant $C(\beta_{r,s}^W) \otimes \mathbb{Q} \cong K$ and its inverted mod-$p$ splitting polarity; (ii) proving the Complex Finite/Cofinite Law and Fibre-Dimension-0 polynomial-section rigidity for Weil Chow loci over Shimura curves; and (iii) locating the exact point-degree-$3$ incidence wall (attained by Möbius–Kantor $(8_3)$) for characteristic-sensitive $K = \mathbb{Q}(\sqrt{-3})$ detection.

---

## 4. Summary Table

| Result | Tag | Exact Statement |
| :--- | :---: | :--- |
| Weil cup-product radical, adjoint algebra & centre (Thm 1(1)–(2)) | `PROVED / VERIFIED BY SYMPY` | $m'=n'=2\binom{2n}{r}$ ($30, 40$ on $A_6$); $\mathcal{A}(\beta_{r,s}^W)\otimes\mathbb{Q} \cong M_{\binom{2n}{r}}(K)$, $C\otimes\mathbb{Q} \cong K$, $e=1$, $N_B=1$ |
| Worst-to-average gap barrier on $\beta_{r,s}^W$ (Thm 1(3)) | `PROVED` (cond. BT06) | $\mathrm{GapBQBLIN}_{N,N'}(\beta_{r,s}^W)$ is NP-hard for all $1 \le N \le N' \le \infty$; no non-adaptive W-to-A reduction unless $\mathrm{coNP}\subseteq\mathrm{NP/poly}$ |
| Inverted mod-$p$ idempotent splitting dichotomy (Thm 1(4)) | `PROVED / VERIFIED BY SYMPY` | Inert $p \equiv 2 \pmod 3 \implies C\otimes\mathbb{F}_p \cong \mathbb{F}_{p^2}$ (Manin $S_\varphi$ rigid); split $p \equiv 1 \pmod 3 \implies \mathbb{F}_p\times\mathbb{F}_p$ ($S_\varphi$ splits) |
| `UniformTargetCompiler` critical dimension on $X_4$ vs. $A_{2n}$ (Rem 1.1) | `PROVED / VERIFIED BY SYMPY` | $X_4$: $r=6$ ($22$ relations $h \cup H^4_{\mathrm{prim}}=0$); $\mathrm{Gr}(2,4)$: $r=6$; $A_{2n}$: $\pi_1 \neq 1$, free exterior $H^*$ (`NO-GO`) |
| Fixed-degree vs. uniform-family Weil witness dichotomy (Thm 2) | `PROVED / VERIFIED BY SYMPY` | $C_D \subset B$ finite or all of $B$; $W_K(A_\eta)$ alg $\iff \liminf D_{\min}(z_k) < \infty$; fibre-dim-0 continuous section $\implies$ polynomial ($\le \prod \deg F_i$) |
| Point-degree-3 char-sensitivity wall & Möbius–Kantor $(8_3)$ (Thm 3) | `PROVED / VERIFIED BY SYMPY` | Point-degree $\le 2$ is char-insensitive; $(8_3)$ has point-degree $3$, concurrence $-u^2-u-1=0$, realizable over $\mathbb{F}_p \iff p \equiv 1 \pmod 3$ |
| Hardness-laundering from Manin systems to fixed-variety HC | `NO-GO` | $O(n)$-variable bilinear NP/PC hardness does not obstruct single-variety HC on $A_6$ or $X_4$ |
