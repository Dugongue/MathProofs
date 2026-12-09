# Round 5 Report (Agent 4): Effective Cancellation Complexity $M_{\min}(X, \alpha)$ & Exact Strongly Positive Cone ($\mathrm{SP}^{n,n}$) Bounds on Weil $2n$-Folds

**Role:** Agent 4 (Logic, Complexity & Obstruction Theorist — Round 5)  
**Companion Verification Script:** `work/r5_sp_cone_weil_bounds.py`  
**Prior Context:** Follows Round 4 (`reports/r4_a4_effective_cone_and_rc_hodge.md`), which proved that exact effective-cone membership $\alpha \in \mathrm{Eff}^p(X, \mathbb{Z})$ is **unconditionally decidable ($\Delta^0_1$)** on varying $X/\overline{\mathbb{Q}}$, established the quantifier decomposition $\alpha \in H^{2p}_{\mathrm{alg}}(X, \mathbb{Z}) \iff \exists M \in \mathbb{N},\; \alpha + M H^p \in \mathrm{Eff}^p(X, \mathbb{Z})$, and derived the Lorentzian Kleiman bound $\sqrt{c_1^2+c_2^2}/M \le \frac{3\sqrt{10}}{2}$ on Weil sixfolds. Every theorem marked `PROVED` below is proved from scratch; zero unreviewed preprints are used as black-box dependencies.

---

## Executive Verdict

This report resolves both Round 5 targets with sharp, closed-form theorems:

1. **Exact Four-Regime Computability Dichotomy for Effective Cancellation Complexity $M_{\min}(X, \alpha)$ and $M_{\min}^{\mathbb{Q}}(X, \alpha)$ `[PROVED / VERIFIED BY SYMPY / OPEN]`:**
   - **(a) Fixed $X/\overline{\mathbb{Q}}$ (`[PROVED]`):** Both $M_{\min}(X, \cdot)$ and $M_{\min}^{\mathbb{Q}}(X, \cdot)$ are **nonuniformly computable**, with sharp linear growth $M_{\min}(X, \alpha) \le C_X \|\alpha\|_1$ on $H^{2p}_{\mathrm{alg}}(X, \mathbb{Z})$ (and $\Omega(\|\alpha\|_1)$ along every ray outside $\overline{\mathrm{Eff}}^p(X, \mathbb{R})$).
   - **(b) Varying $X/\overline{\mathbb{Q}}$, Rational $M_{\min}^{\mathbb{Q}}(X, \alpha)$ (`[PROVED / OPEN]`):**
     - If $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ holds, then $M_{\min}^{\mathbb{Q}}(X, \alpha)$ is **finite and computable** on all Hodge classes $\mathrm{Hdg}^p(X/\overline{\mathbb{Q}}, \mathbb{Z})$, AND $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}} = \mathrm{Hdg}^p_{\overline{\mathbb{Q}}}$ collapses to **$\Delta^0_1$** (combining the unconditional $\Sigma^0_1$ search via $\mathrm{Eff}^p$ with the unconditional $\Pi^0_1$ period-vanishing test for $\mathrm{Hdg}^p$).
     - **Unconditional equivalence (independent of $\mathrm{RHC}_{\overline{\mathbb{Q}}}$):** $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}} \in \Delta^0_1 \iff$ there exists a total computable upper bound $B(X, \alpha)$ on $M_{\min}^{\mathbb{Q}}(X, \alpha)$ over all rationally algebraic classes $\alpha \in H^{2p}_{\mathrm{alg}}(X, \mathbb{Q}) \cap H^{2p}(X, \mathbb{Z})$. *(Ruthless caveat: $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}} \in \Delta^0_1$ alone does **not** logically imply $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, whereas finiteness of $M_{\min}^{\mathbb{Q}}$ on all $\mathrm{Hdg}^p_{\overline{\mathbb{Q}}}$ is tautologically equivalent to $\mathrm{RHC}_{\overline{\mathbb{Q}}}$.)*
   - **(c) Varying $X/\overline{\mathbb{Q}}$, Integral $M_{\min}(X, \alpha)$ (`[PROVED / OPEN]`):**
     - **Atiyah–Hirzebruch torsion obstruction over $\overline{\mathbb{Q}}$:** Yields smooth $X/\overline{\mathbb{Q}}$ and $\alpha \in H^4(X, \mathbb{Z})_{\mathrm{tors}}$ with $M_{\min}^{\mathbb{Q}}(X, \alpha) = \operatorname{ord}(\alpha) < \infty$ while $M_{\min}(X, \alpha) = +\infty$ (computably certified by $\mathrm{Sq}^3(\alpha) \neq 0$).
     - **Kollár torsion-free degree-$d$ hypersurface obstruction ($p^3 \mid d$, $\gcd(p,6)=1$):** For very general $X_d \subset \mathbb{P}^4_{\mathbb{C}}$, $M_{\min}^{\mathbb{Q}}(X_d, \gamma) \le d$ while $M_{\min}(X_d, \gamma) = +\infty$. Over **$\overline{\mathbb{Q}}$**, Zariski-density of $\overline{\mathbb{Q}}$-points outside the closed Chow locus $Z_{\le D}$ forces smooth $X_{d,D}/\overline{\mathbb{Q}}$ of **fixed** degree $d$ with $M_{\min}(X_{d,D}, \gamma) > (D-1)/d$ for every $D \in \mathbb{N}$ — proving that **no** bound depending only on discrete/topological invariants $(d, \|\gamma\|_1)$ can bound $M_{\min}(X, \gamma)$. Even assuming $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, decidability of $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Z}}$ (equivalently, a computable bound on $M_{\min}$ over $H^{2p}_{\mathrm{alg}}(X,\mathbb{Z})$) remains **`[OPEN]`**.
   - **(d) Computable Periods $X/\mathbb{C}_{\mathrm{comp}}$ (`[PROVED / VERIFIED BY SYMPY]`):** On the **constant-rank** ($\rho \equiv 4$) Lefschetz-$(1,1)$ family $A'_e = E_i \times E'_e$ with computable period $\tau_e = i + \varepsilon_e$ ($\varepsilon_e = 2^{-T(e)}$ if $\Phi_e(e)\downarrow$ in $T(e)$ steps, $0$ otherwise), where **both RHC and IHC hold**, the primitive off-diagonal $(1,1)$-class $\gamma_e$ satisfies the **exact** formulas
     $$M_{\min}(A'_e, \gamma_e) = N_e, \qquad M_{\min}^{\mathbb{Q}}(A'_e, \gamma_e) = N_e + 1, \qquad N_e := \begin{cases} 2^{T(e)} & \text{if } \Phi_e(e)\downarrow \text{ in } T(e) \text{ steps}, \\ 1 & \text{if } \Phi_e(e)\uparrow. \end{cases}$$
     Hence $M_{\min}$ dominates $2^{\mathrm{BB}(e)}$ (no computable upper bound in $e$), and on the fixed topological class $\gamma_0 = dx_1\wedge dy_2 - dy_1\wedge dx_2$, $M_{\min}(A'_e, \gamma_0) \in \{1, \infty\}$ is **$\Pi^0_1$-complete**.
2. **Exact Strongly Positive Cone ($\mathrm{SP}^{n,n}$) Bound on Weil $2n$-Folds & Saturation by $\Delta^n$ `[PROVED / VERIFIED BY SYMPY]`:**
   - **Theorem 2.1 (Closed-Form $\mathrm{SP}^{n,n}$ Sharp Bound for All $n \ge 1$):** For **every** $n \ge 1$, a Weil-slice $(n,n)$-form $\alpha = M\omega^n + c_1 w_1 + c_2 w_2$ lies in the **strongly positive cone** $\mathrm{SP}^{n,n}$ if and only if $M \ge 0$ and
     $$\frac{\sqrt{c_1^2 + c_2^2}}{M} \;\le\; \rho_{\max}^{\mathrm{SP}}(n) \;=\; \frac{n!}{2^{n-1}} \qquad \Big(n=2:\; \mathbf{1},\quad n=3:\; \mathbf{\tfrac{3}{2}},\quad n=4:\; \mathbf{3}\Big).$$
   - This **exponentially tightens** the weakly positive ($\mathrm{WP}^{n,n}$) bound $n!$ by the exact factor $2^{-(n-1)}$, and on **Weil sixfolds ($n = 3$)** it crushes the Round 4 Kleiman bound $\frac{3\sqrt{10}}{2} \approx 4.7434$ by a factor of $\sqrt{10} \approx 3.1623$ (from $4.7434$ down to $\mathbf{1.5}$)!
   - **Exact Saturation by Split-Locus Algebraic Cycles (`[PROVED / VERIFIED BY SYMPY]`):** On $A = (E \times E)^n$ ($E = \mathbb{C}/(\mathbb{Z}+i\mathbb{Z})$), the decomposable split-locus cycle $[\Delta^n]$ (phase-aligned for odd $n$ via $\Gamma_i \times \Delta^{n-1}$) satisfies $\langle [\Delta^n_{\mathrm{aligned}}], \beta_* \rangle = 0$ identically against the dual Wirtinger/AM–GM wall $\beta_* = \omega_+^n + \omega_-^n \mp \frac{n!}{2^{n-1}} w_1 \in \mathrm{WP}^{n,n}$. Averaging over the finite algebraic automorphism group $G_{\mathrm{fin}} = \{(\sigma, \zeta) \in S_n \times \mu_4^n : \prod \zeta_k = \operatorname{sgn}(\sigma)\}$ and adding effective coordinate cycles yields an **explicit effective algebraic cycle** $Z_{\mathrm{Weil}} \in \mathrm{Eff}^n((E\times E)^n, \mathbb{Z})$ in the exact Weil slice with
     $$[Z_{\mathrm{Weil}}] = \frac{1}{n!} \omega^n \pm \frac{1}{2^{n-1}} w_1 \quad\Longrightarrow\quad \frac{\|c(Z_{\mathrm{Weil}})\|}{M(Z_{\mathrm{Weil}})} = \frac{n!}{2^{n-1}} = \rho_{\max}^{\mathrm{SP}}(n),$$
     proving that split-locus algebraic cycles **exactly saturate $\partial \mathrm{SP}^{n,n}$ for every $n \ge 1$**. *(In contrast, the naive orthogonal projection of $[\Delta^n]$ onto $\mathbb{R}\omega^n + \mathbb{R} w_1$ has ratio $\frac{(2n)!}{n!\,2^{2n-1}}$ — $3/2$ for $n=2$, $15/4$ for $n=3$, $105/8$ for $n=4$ — lying strictly outside $\mathrm{SP}^{n,n}$ because orthogonal projection does not preserve strong positivity.)*

---

## 1. Effective Cancellation Complexity $M_{\min}(X, \alpha)$: Four-Regime Computability Dichotomy

Let $X \subset \mathbb{P}^N$ be a smooth projective variety of dimension $d$ over $\mathbb{C}$ (with very ample hyperplane class $H = \mathcal{O}_X(1)$), and fix $p \ge 1$. For any $\alpha \in H^{2p}(X(\mathbb{C}), \mathbb{Z})$, define:
$$M_{\min}(X, \alpha) := \min \{ M \in \mathbb{N} : \alpha + M H^p \in \mathrm{Eff}^p(X, \mathbb{Z}) \} \;\in\; \mathbb{N} \cup \{+\infty\},$$
$$M_{\min}^{\mathbb{Q}}(X, \alpha) := \min \{ M + m : m \in \mathbb{Z}_{\ge 1},\; M \in \mathbb{N},\; m\alpha + M H^p \in \mathrm{Eff}^p(X, \mathbb{Z}) \} \;\in\; \mathbb{Z}_{\ge 1} \cup \{+\infty\}.$$
By Round 4 Theorem 1.1 (Residual-Effective Shift), $M_{\min}(X, \alpha) < \infty \iff \alpha \in H^{2p}_{\mathrm{alg}}(X, \mathbb{Z})$, and $M_{\min}^{\mathbb{Q}}(X, \alpha) < \infty \iff \alpha \in H^{2p}_{\mathrm{alg}}(X, \mathbb{Q}) \cap H^{2p}(X, \mathbb{Z})$.

### 1.1 Regime (a): Fixed $X/\overline{\mathbb{Q}}$ — Sharp Linear Growth & Nonuniform Computability `[PROVED]`

**Theorem 1.1 (Fixed-$X$ Linear Growth & Computability) `[PROVED]`.**  
*Fix a smooth projective variety $X \subset \mathbb{P}^N$ over $\overline{\mathbb{Q}}$ and $p \ge 1$, and fix a $\mathbb{Z}$-generating set $e_1, \dots, e_r$ of the finitely generated abelian group $L := H^{2p}_{\mathrm{alg}}(X, \mathbb{Z}) \subset H^{2p}(X, \mathbb{Z})$. Then:*
1. *Setting $C_X := \max_{1 \le i \le r} \max(M_{\min}(X, e_i),\, M_{\min}(X, -e_i)) < \infty$, every $\alpha = \sum_{i=1}^r a_i e_i \in L$ satisfies*
   $$M_{\min}(X, \alpha) \;\le\; C_X \|\alpha\|_1, \qquad M_{\min}^{\mathbb{Q}}(X, \alpha) \;\le\; C_X \|\alpha\|_1 + 1.$$
   *For any $\alpha \in L_{\mathbb{Q}} \cap H^{2p}(X, \mathbb{Z})$, setting $\Delta_X := [L_{\mathbb{Q}} \cap H^{2p}(X,\mathbb{Z}) : L] < \infty$, we have $M_{\min}^{\mathbb{Q}}(X, \alpha) \le \Delta_X (C_X \|\alpha\|_1 + 1)$.*
2. *Linear growth is sharp: for every $\alpha \in L$ whose image in $H^{2p}(X, \mathbb{R})$ lies outside the closed pseudoeffective cone $\overline{\mathrm{Eff}}^p(X, \mathbb{R})$, there exists $\kappa_\alpha > 0$ such that $M_{\min}(X, k\alpha) \ge \kappa_\alpha k$ for all $k \ge 1$.*
3. *Both $M_{\min}(X, \cdot)$ and $M_{\min}^{\mathbb{Q}}(X, \cdot)$ are **nonuniformly computable** (total computable functions $H^{2p}(X, \mathbb{Z}) \to \mathbb{N} \cup \{\infty\}$ for each fixed $X/\overline{\mathbb{Q}}$).*

*Proof.* (1) Since $\mathrm{Eff}^p(X, \mathbb{Z})$ is an additive submonoid and $\pm e_i + C_X H^p \in \mathrm{Eff}^p(X, \mathbb{Z})$, summing $|a_i|$ copies of $\operatorname{sgn}(a_i) e_i + C_X H^p$ yields $\alpha + (C_X \sum_i |a_i|) H^p \in \mathrm{Eff}^p(X, \mathbb{Z})$. For $\alpha \in L_{\mathbb{Q}} \cap H^{2p}(X, \mathbb{Z})$, $\Delta_X \alpha \in L$ gives $m = \Delta_X$. (2) By Hahn–Banach separation on the closed convex cone $\overline{\mathrm{Eff}}^p(X, \mathbb{R})$, there exists a linear functional $\ell$ with $\ell \ge 0$ on $\overline{\mathrm{Eff}}^p$, $\ell(H^p) > 0$, and $\ell(\alpha) < 0$; hence $k\alpha + M H^p \in \mathrm{Eff}^p \implies M \ge \frac{|\ell(\alpha)|}{\ell(H^p)} k$. (3) Hard-coding a finite basis of $L$ (resp. $L_{\mathbb{Q}}$) decides membership in $L$ (resp. $L_{\mathbb{Q}}$) via Smith Normal Form; when $\alpha \in L$ (resp. $L_{\mathbb{Q}}$), searching $M = 0, 1, \dots$ (resp. $S = M+m = 1, 2, \dots$) using the unconditional $\Delta^0_1$ oracle for $\mathrm{Eff}^p(X, \mathbb{Z})$ (Round 4 Theorem 2.1) halts at the exact minimum. $\square$

### 1.2 Regime (b): Varying $X/\overline{\mathbb{Q}}$, Rational $M_{\min}^{\mathbb{Q}}(X, \alpha)$ `[PROVED / OPEN]`

Let $\mathrm{Hdg}^p_{\overline{\mathbb{Q}}} := \{(X/\overline{\mathbb{Q}}, \alpha \in H^{2p}(X, \mathbb{Z})) : \alpha_{\mathbb{C}} \in H^{p,p}(X)\}$ and $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}} := \{(X/\overline{\mathbb{Q}}, \alpha \in H^{2p}(X, \mathbb{Z})) : \alpha \in H^{2p}_{\mathrm{alg}}(X, \mathbb{Q})\}$.

**Theorem 1.2 (Rational Cancellation Complexity vs. $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ and $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}}$) `[PROVED]`.**
1. *Unconditional arithmetical bounds:* $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}} \in \Sigma^0_1$ and $\mathrm{Hdg}^p_{\overline{\mathbb{Q}}} \in \Pi^0_1$.
2. *Under $\mathrm{RHC}_{\overline{\mathbb{Q}}}$:* If $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ holds ($\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}} = \mathrm{Hdg}^p_{\overline{\mathbb{Q}}}$), then:
   - $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}} = \mathrm{Hdg}^p_{\overline{\mathbb{Q}}}$ is **decidable ($\Delta^0_1$)**;
   - $M_{\min}^{\mathbb{Q}}(X, \alpha)$ is a **total computable function** on all $(X/\overline{\mathbb{Q}}, \alpha \in H^{2p}(X, \mathbb{Z}))$ (finite on $\mathrm{Hdg}^p_{\overline{\mathbb{Q}}}$, and $+\infty$ outside $\mathrm{Hdg}^p_{\overline{\mathbb{Q}}}$).
3. *Unconditional characterization of $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}} \in \Delta^0_1$:* Without assuming $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, the following are equivalent:
   - (i) $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}} \in \Delta^0_1$;
   - (ii) There exists a total computable function $B(X, \alpha) \in \mathbb{N}$ such that $M_{\min}^{\mathbb{Q}}(X, \alpha) \le B(X, \alpha)$ for all $(X, \alpha) \in \mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}}$.
4. *Logical precision:* Finiteness of $M_{\min}^{\mathbb{Q}}$ on $\mathrm{Hdg}^p_{\overline{\mathbb{Q}}}$ is tautologically equivalent to $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ (and by (1)–(2), finiteness automatically upgrades to computability). Conversely, (3)(i)–(ii) alone do **not** imply $\mathrm{RHC}_{\overline{\mathbb{Q}}}$: if $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ were false, $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}}$ could still hypothetically be $\Delta^0_1$ with $M_{\min}^{\mathbb{Q}} = +\infty$ on non-algebraic Hodge classes.

*Proof.* (1) $\alpha \in H^{2p}_{\mathrm{alg}}(X, \mathbb{Q}) \iff \exists (m, M) \in \mathbb{Z}_{\ge 1} \times \mathbb{N},\; m\alpha + M H^p \in \mathrm{Eff}^p(X, \mathbb{Z})$, which is $\Sigma^0_1$ by Round 4 Theorem 2.1. For $\mathrm{Hdg}^p_{\overline{\mathbb{Q}}} \in \Pi^0_1$: compute an algebraic basis $\eta_1, \dots, \eta_k$ of $F^{d-p+1} H^{2d-2p}_{\mathrm{dR}}(X/\overline{\mathbb{Q}})$ via hypercohomology of $\Omega^\bullet_{X/\overline{\mathbb{Q}}}$; by Hodge symmetry, $\alpha \notin \mathrm{Hdg}^p(X, \mathbb{Z}) \iff \exists j,\; \int_X \alpha \wedge \eta_j \neq 0$, which is $\Sigma^0_1$ via certified interval arithmetic on an effective semi-algebraic triangulation of $X(\mathbb{C})$. (2) Under $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}} = \mathrm{Hdg}^p_{\overline{\mathbb{Q}}} \in \Sigma^0_1 \cap \Pi^0_1 = \Delta^0_1$ (Post's Theorem), and searching $S = M+m = 1, 2, \dots$ computes $M_{\min}^{\mathbb{Q}}$ whenever $\alpha \in \mathrm{Hdg}^p$. (3) ($\Leftarrow$) Bounded search over $M+m \le B(X, \alpha)$ using Round 4 Theorem 2.1 decides $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}}$. ($\Rightarrow$) Given a decider for $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}}$, define $B(X, \alpha) := M_{\min}^{\mathbb{Q}}(X, \alpha)$ if $(X, \alpha) \in \mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}}$ (found by $\Sigma^0_1$ search) and $0$ otherwise. $\square$

### 1.3 Regime (c): Varying $X/\overline{\mathbb{Q}}$, Integral $M_{\min}(X, \alpha)$ — Torsion & Kollár Obstructions `[PROVED / OPEN]`

In contrast to $M_{\min}^{\mathbb{Q}}$, the **Integral Hodge Conjecture (IHC) is FALSE**, creating two fundamentally distinct obstructions to bounding integral $M_{\min}(X, \alpha)$:

**Theorem 1.3 (Exact Obstructions to Bounding Integral $M_{\min}(X, \alpha)$) `[PROVED]`.**
1. *(Atiyah–Hirzebruch Torsion Obstruction over $\overline{\mathbb{Q}}$):* There exist explicit smooth projective varieties $X/\overline{\mathbb{Q}}$ (Atiyah–Hirzebruch 1962; Totaro 1997) and torsion classes $\alpha \in H^4(X, \mathbb{Z})_{\mathrm{tors}} \subset \mathrm{Hdg}^2(X, \mathbb{Z})$ with $\mathrm{Sq}^3(\alpha) \neq 0$. For these classes,
   $$M_{\min}^{\mathbb{Q}}(X, \alpha) = \operatorname{ord}(\alpha) < \infty, \qquad \text{while} \qquad M_{\min}(X, \alpha) = +\infty.$$
   Moreover, $\mathrm{Sq}^3(\alpha) \neq 0$ is **computably certifiable** from an effective triangulation of $X(\mathbb{C})$.
2. *(Kollár Torsion-Free Degree-$d$ Hypersurface Obstruction):* Let $d \ge 1$ be divisible by $p^3$ for a prime $p$ with $\gcd(p, 6) = 1$ (e.g., $d = 125$), and let $U_d \subset \mathbb{P}(H^0(\mathbb{P}^4, \mathcal{O}(d)))$ be the parameter space of smooth degree-$d$ hypersurfaces $X_d \subset \mathbb{P}^4$. For every $X_d \in U_d$, $H^4(X_d, \mathbb{Z}) \cong \mathbb{Z} \cdot \gamma$ ($\gamma \cdot H = 1$, $H^2 = d \gamma$), so $d\gamma = H^2 \in \mathrm{Eff}^2(X_d, \mathbb{Z})$ gives the **unconditional** rational bound $M_{\min}^{\mathbb{Q}}(X_d, \gamma) \le d$. By Kollár (1992, *Trento Examples*):
   - *(Very general $X_d/\mathbb{C}$):* Every curve $C \subset X_d$ has $p \mid \deg_H(C)$. Since $\deg_H(\gamma + M H^2) = 1 + M d \equiv 1 \not\equiv 0 \pmod p$ for all $M \in \mathbb{N}$, we have **$M_{\min}(X_d, \gamma) = +\infty$** while $M_{\min}^{\mathbb{Q}}(X_d, \gamma) \le d$.
   - *(Unboundedness over $\overline{\mathbb{Q}}$ in a fixed family):* For every $D \in \mathbb{N}$, the locus $Z_{\le D} \subset U_d$ of smooth hypersurfaces containing a curve of degree $\le D$ with $p \nmid \deg_H(C)$ is a **proper Zariski-closed** subset of $U_d$ (avoided by very general $X_d/\mathbb{C}$). Since $U_d(\overline{\mathbb{Q}})$ is Zariski-dense in $U_d$, for **every** $D \in \mathbb{N}$ there exists a smooth $X_{d, D} \subset \mathbb{P}^4_{\overline{\mathbb{Q}}}$ outside $Z_{\le D}$, forcing
     $$M_{\min}(X_{d, D}, \gamma) \;>\; \frac{D - 1}{d} \qquad \text{(either finite and }> (D-1)/d\text{, or } +\infty\text{)}.$$
     Hence **no** function of the discrete/topological invariants $(d, \|\gamma\|_1)$ can upper-bound $M_{\min}(X, \gamma)$ over smooth $X \subset \mathbb{P}^4_{\overline{\mathbb{Q}}}$.
3. *(Exact Complexity Status `[PROVED / OPEN]`):* $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Z}} \in \Sigma^0_1$ unconditionally, and $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Z}} \in \Delta^0_1 \iff$ there exists a total computable bound $B_{\mathbb{Z}}(X, \alpha)$ on $M_{\min}(X, \alpha)$ over $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Z}}$. Even assuming $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, whether $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Z}} \in \Delta^0_1$ remains **`[OPEN]`**. $\square$

### 1.4 Regime (d): Computable Periods $X/\mathbb{C}_{\mathrm{comp}}$ — Exact Formula on $A'_e = E_i \times E'_e$ `[PROVED / VERIFIED BY SYMPY]`

Let $E_i := \mathbb{C}/(\mathbb{Z} + i\mathbb{Z})$. For each Turing machine index $e \in \mathbb{N}$, define the **uniformly computable** period $\tau_e \in \mathbb{H}$ by
$$\tau_e := i + \varepsilon_e, \qquad \varepsilon_e := \begin{cases} 2^{-T(e)} & \text{if } \Phi_e(e)\downarrow \text{ in exactly } T(e) \text{ steps}, \\ 0 & \text{if } \Phi_e(e)\uparrow. \end{cases}$$
Let $E'_e := \mathbb{C}/(\mathbb{Z} + \tau_e\mathbb{Z})$ and $A'_e := E_i \times E'_e$ with product principal polarization $H = F_1 + F_2 = dx_1 \wedge dy_1 + dx_2 \wedge dy_2$ ($H^2 = 2$).

**Theorem 1.4 (Busy-Beaver Uncomputability of $M_{\min}$ in a Constant-Rank Lefschetz-$(1,1)$ Family) `[PROVED / VERIFIED BY SYMPY]`.**
1. *(Constant Néron–Severi Rank):* For **every** $e \in \mathbb{N}$, $E'_e$ is isogenous to $E_i$, so $\operatorname{rank} \mathrm{NS}(A'_e) \equiv 4$ is **constant** (and both RHC and IHC hold on $A'_e$ by Lefschetz $(1,1)$).
2. *(Exact Off-Diagonal $(1,1)$-Lattice):* Set $N_e := 2^{T(e)}$ if $\Phi_e(e)\downarrow$ in $T(e)$ steps, and $N_e := 1$ if $\Phi_e(e)\uparrow$. An off-diagonal integral class $P = p_{11} dx_1\wedge dx_2 + p_{12} dx_1\wedge dy_2 + p_{21} dy_1\wedge dx_2 + p_{22} dy_1\wedge dy_2$ lies in $\mathrm{NS}(A'_e)$ iff $-i\tau_e p_{11} + i p_{12} + \tau_e p_{21} - p_{22} = 0$. When $\Phi_e(e)\downarrow$, the exact integer solution lattice is parameterized by $(u, v) \in \mathbb{Z}^2$:
   $$p_{11} = N_e u, \quad p_{21} = N_e v, \quad p_{12} = u - N_e v, \quad p_{22} = N_e u + v, \qquad P^2 = -2 N_e^2 (u^2 + v^2).$$
   (When $\Phi_e(e)\uparrow$, $p_{11}=p_{22}=u$, $p_{12}=-p_{21}=v$, with $P^2 = -2(u^2+v^2) = -2 N_e^2(u^2+v^2)$.)
3. *(Exact Formula for $M_{\min}$ and $M_{\min}^{\mathbb{Q}}$):* On any abelian surface $A$, a divisor class $D \in \mathrm{NS}(A)$ satisfies $D \in \mathrm{Eff}^1(A, \mathbb{Z}) \iff D = 0$ or $(D \cdot H > 0 \text{ and } D^2 \ge 0)$ (by Riemann–Roch $\chi(D) = \frac{1}{2}D^2$, Nakai–Moishezon, and translation homogeneity). For the primitive off-diagonal class $\gamma_e$ ($(u,v)=(1,0)$, so $\gamma_e \cdot H = 0$ and $\gamma_e^2 = -2 N_e^2$), we have $(\gamma_e + M H)^2 = 2(M^2 - N_e^2)$ and $(m\gamma_e + M H)^2 = 2(M^2 - m^2 N_e^2)$, giving the **exact** formulas (`work/r5_sp_cone_weil_bounds.py`):
   $$M_{\min}(A'_e, \gamma_e) \;=\; N_e \;=\; \begin{cases} 2^{T(e)} & \text{if } \Phi_e(e)\downarrow \text{ in } T(e) \text{ steps}, \\ 1 & \text{if } \Phi_e(e)\uparrow, \end{cases} \qquad M_{\min}^{\mathbb{Q}}(A'_e, \gamma_e) \;=\; N_e + 1.$$
4. *(Uncomputability Verdict):* No computable function $B(e)$ can upper-bound $M_{\min}(A'_e, \gamma_e)$ (otherwise running $\Phi_e(e)$ for $\lfloor \log_2 B(e) \rfloor$ steps would decide the Halting Problem). Moreover, on the **fixed** topological class $\gamma_0 = dx_1\wedge dy_2 - dy_1\wedge dx_2$, $M_{\min}(A'_e, \gamma_0) = 1$ iff $\Phi_e(e)\uparrow$ and $+\infty$ iff $\Phi_e(e)\downarrow$, so $M_{\min}(A'_e, \gamma_0)$ is **$\Pi^0_1$-complete**. $\square$

### 1.5 Master Four-Regime Comparison Table

| Regime | Domain / Input | $M_{\min}^{\mathbb{Q}}(X, \alpha)$ | Integral $M_{\min}(X, \alpha)$ | Exact Bottleneck / Status |
| :--- | :--- | :--- | :--- | :--- |
| **(a) Fixed $X/\overline{\mathbb{Q}}$** | Fixed $X$, varying $\alpha \in H^{2p}(X,\mathbb{Z})$ | **Computable**, $\Theta(\|\alpha\|_1)$ | **Computable**, $\Theta(\|\alpha\|_1)$ | Nonuniform SNF + $\Delta^0_1$ $\mathrm{Eff}^p$ `[PROVED]` |
| **(b) Varying $X/\overline{\mathbb{Q}}$ (Rational)** | Exact polynomials over $\overline{\mathbb{Q}}$ | **Computable on $\mathrm{Hdg}^p$ if $\mathrm{RHC}_{\overline{\mathbb{Q}}}$**; bounded $\iff \mathrm{Alg}^{\mathbb{Q}}_{\overline{\mathbb{Q}}} \in \Delta^0_1$ | See (c) | $\mathrm{RHC}_{\overline{\mathbb{Q}}} \implies \Sigma^0_1 \cap \Pi^0_1 = \Delta^0_1$ `[PROVED / OPEN]` |
| **(c) Varying $X/\overline{\mathbb{Q}}$ (Integral)** | Exact polynomials over $\overline{\mathbb{Q}}$ | Bounded on $X_d$ ($\le d$) & AH ($\operatorname{ord}(\alpha)$) | **$+\infty$ on AH & Kollár**; unbounded in fixed $d$ over $\overline{\mathbb{Q}}$ | IHC fails; $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}} \in \Delta^0_1$ `[OPEN]` even under $\mathrm{RHC}$ |
| **(d) Computable Periods $X/\mathbb{C}_{\mathrm{comp}}$** | Cauchy periods $\tau_e = i + \varepsilon_e$ | **Uncomputable** ($N_e + 1 \sim 2^{\mathrm{BB}(e)}$) | **Uncomputable** ($N_e = 2^{T(e)}$; $\Pi^0_1$-complete on $\gamma_0$) | Constant rank $\rho \equiv 4$; RHC & IHC hold `[PROVED / SYMPY]` |

---

## 2. Exact Strongly Positive Cone ($\mathrm{SP}^{n,n}$) vs. $\mathrm{WP}^{n,n}$ vs. Kleiman vs. $\Delta^n$ on Weil $2n$-Folds

Let $A = \mathbb{C}^{2n}/\Lambda$ be a Weil $2n$-fold with unitary $K$-eigenbasis $dz_1, \dots, dz_n$ ($+i\sqrt{d}$) and $dz_{n+1}, \dots, dz_{2n}$ ($-i\sqrt{d}$). Set:
$$\omega_+ := \frac{i}{2}\sum_{k=1}^n dz_k \wedge d\bar{z}_k, \qquad \omega_- := \frac{i}{2}\sum_{k=n+1}^{2n} dz_k \wedge d\bar{z}_k, \qquad \omega := \omega_+ + \omega_-,$$
$$\Omega_W := dz_1 \wedge \dots \wedge dz_n \wedge d\bar{z}_{n+1} \wedge \dots \wedge d\bar{z}_{2n}, \qquad w_1 := \operatorname{Re}(\Omega_W), \qquad w_2 := \operatorname{Im}(\Omega_W),$$
and normalize the top pairing $\langle \alpha, \beta \rangle := (\alpha \wedge \beta)/\mathrm{Vol}_{2n}$ where $\mathrm{Vol}_{2n} = \bigwedge_{k=1}^{2n}(\frac{i}{2} dz_k \wedge d\bar{z}_k) = \omega^{2n}/(2n)!$.
By $U(1)$-symmetry ($z_1 \mapsto e^{i\theta} z_1$), membership of $\alpha = M\omega^n + c_1 w_1 + c_2 w_2$ in $\mathrm{WP}^{n,n}$, $\mathrm{SP}^{n,n}$, and the Kleiman cone depends only on $M > 0$ and $\rho := \|c\|/M = \sqrt{c_1^2 + c_2^2}/M$.

### 2.1 Closed-Form Exact $\mathrm{SP}^{n,n}$ Theorem for All $n \ge 1$ `[PROVED / VERIFIED BY SYMPY]`

Recall (Demailly, *Complex Analytic and Differential Geometry*, Ch. III, §1.1) that $\mathrm{SP}^{n,n} \subset \bigwedge^{n,n}_{\mathbb{R}}(\mathbb{C}^{2n})^*$ is the closed convex cone generated by decomposable forms $\bigwedge_{j=1}^n (\frac{i}{2}\ell_j \wedge \bar{\ell}_j)$, and $\mathrm{SP}^{n,n} = (\mathrm{WP}^{n,n})^\vee$ under the wedge pairing $\langle \cdot, \cdot \rangle$.

**Theorem 2.1 (Exact $\mathrm{SP}^{n,n}$ Cone Bound on Weil $2n$-Folds) `[PROVED / VERIFIED BY SYMPY]`.**  
*For every $n \ge 1$, a Weil-slice form $\alpha = M\omega^n + c_1 w_1 + c_2 w_2$ lies in $\mathrm{SP}^{n,n}$ if and only if $M \ge 0$ and*
$$\frac{\sqrt{c_1^2 + c_2^2}}{M} \;\le\; \rho_{\max}^{\mathrm{SP}}(n) \;=\; \frac{n!}{2^{n-1}}.$$
*In particular, **every** effective algebraic $n$-cycle $Z \in \mathrm{Eff}^n(A, \mathbb{Z})$ on **any** Weil $2n$-fold $A$ with $[Z] = M\omega^n + c_1 w_1 + c_2 w_2$ has Haar-averaged form $\alpha_Z \in \mathrm{SP}^{n,n}$ and therefore obeys $\frac{\sqrt{c_1^2+c_2^2}}{M} \le \frac{n!}{2^{n-1}}$.*

*Proof.* By $U(1)$-rotation, assume $c_1 = c \ge 0$, $c_2 = 0$.
1. **Dual Upper Bound (1-Line AM–GM Calibration Wall):** Consider the $S(U(n)\times U(n))$-invariant $(n,n)$-form
   $$\beta_* := \omega_+^n + \omega_-^n - (-1)^n \frac{n!}{2^{n-1}} w_1.$$
   We prove $\beta_* \in \mathrm{WP}^{n,n}$. Let $P \in \mathrm{Gr}(n, 2n)$ be any complex $n$-plane with orthonormal basis $(A, B) \in M_{n\times n}(\mathbb{C})^2$ satisfying $A^* A + B^* B = I_n$, and let $\lambda_1, \dots, \lambda_n \in [0, 1]$ be the eigenvalues of $A^* A$ (so $1 - \lambda_1, \dots, 1 - \lambda_n$ are the eigenvalues of $B^* B$). By simultaneous SVD:
   $$\omega_+^n|_P = n! \left(\prod_{j=1}^n \lambda_j\right) \mathrm{Vol}_P, \qquad \omega_-^n|_P = n! \left(\prod_{j=1}^n (1 - \lambda_j)\right) \mathrm{Vol}_P,$$
   $$|w_1|_P| \;\le\; |\Omega_W|_P| = 2^n |\det A|\,|\det B|\,\mathrm{Vol}_P = 2^n \left(\prod_{j=1}^n \sqrt{\lambda_j(1 - \lambda_j)}\right) \mathrm{Vol}_P.$$
   Therefore, by AM–GM on the two non-negative products $\prod \lambda_j$ and $\prod(1 - \lambda_j)$:
   $$\frac{\beta_*|_P}{\mathrm{Vol}_P} \;\ge\; n! \left(\prod_{j=1}^n \lambda_j + \prod_{j=1}^n (1 - \lambda_j) - 2 \prod_{j=1}^n \sqrt{\lambda_j(1 - \lambda_j)}\right) = n! \left(\sqrt{\prod_{j=1}^n \lambda_j} - \sqrt{\prod_{j=1}^n (1 - \lambda_j)}\right)^2 \;\ge\; 0.$$
   Hence $\beta_* \in \mathrm{WP}^{n,n}$. Pairing $\alpha = M\omega^n + c w_1 \in \mathrm{SP}^{n,n}$ against $\beta_* \in \mathrm{WP}^{n,n}$ using $\langle \omega^n, \omega_+^n \rangle = \langle \omega^n, \omega_-^n \rangle = (n!)^2$, $\langle \omega^n, w_1 \rangle = 0$, and $\langle w_1, w_1 \rangle = (-1)^n 2^{2n-1}$ gives:
   $$0 \;\le\; \langle \alpha, \beta_* \rangle \;=\; 2 (n!)^2 M - c \cdot (-1)^n \frac{n!}{2^{n-1}} \cdot (-1)^n 2^{2n-1} \;=\; 2 (n!)^2 M - n! \, 2^n c \;\iff\; \frac{c}{M} \;\le\; \frac{n!}{2^{n-1}}.$$
2. **Primal Saturation (Exact Realization by Split-Locus Algebraic Cycles):** Proved explicitly in Theorem 2.2 below, which constructs an effective algebraic cycle $Z_{\mathrm{Weil}} \in \mathrm{Eff}^n((E\times E)^n, \mathbb{Z})$ with $[Z_{\mathrm{Weil}}] = \frac{1}{n!}\omega^n \pm \frac{1}{2^{n-1}} w_1 \in \mathrm{SP}^{n,n}$, achieving $|c|/M = n!/2^{n-1}$. $\square$

### 2.2 Split-Locus Algebraic Cycles $Z = \Delta^n \subset (E \times E)^n$ Saturate $\partial\mathrm{SP}^{n,n}$ `[PROVED / VERIFIED BY SYMPY]`

Let $E = \mathbb{C}/(\mathbb{Z} + i\mathbb{Z})$ and $A = (E \times E)^n$ with CM $+i$ on $z_1, \dots, z_n$ and $-i$ on $z_{n+1}, \dots, z_{2n}$. Let $\Delta_k = \{z_k = z_{n+k}\} \subset E \times E$ and $\Gamma_i = \{z_1 = i z_{n+1}\} \subset E \times E$. Define the phase-aligned split cycle
$$\Delta^n_{\mathrm{aligned}} := \begin{cases} \Delta_1 \times \Delta_2 \times \dots \times \Delta_n & (n \text{ even}), \\ \Gamma_i \times \Delta_2 \times \dots \times \Delta_n & (n \text{ odd}), \end{cases}$$
so that its Weil component lies purely along $w_1$ (with $w_2$-coefficient $0$).

**Theorem 2.2 (Exact Saturation of $\partial\mathrm{SP}^{n,n}$ by $\Delta^n$ and $Z_{\mathrm{Weil}}$) `[PROVED / VERIFIED BY SYMPY]`.**
1. *(Extreme-Ray Calibration of $[\Delta^n_{\mathrm{aligned}}]$):* $[\Delta^n_{\mathrm{aligned}}]$ is a decomposable strongly positive $(n,n)$-form ($\lambda_1 = \dots = \lambda_n = \frac{1}{2}$) satisfying
   $$\langle [\Delta^n_{\mathrm{aligned}}],\, \beta_* \rangle \;=\; 0, \qquad \|c(\Delta^n_{\mathrm{aligned}})\| = \frac{1}{2^{n-1}}, \qquad \int_A [\Delta^n_{\mathrm{aligned}}] \wedge \omega^n = n! \, 2^n.$$
2. *(Finite-Group Orbit & Effective Weil-Slice Completion):* Let $G_{\mathrm{fin}} := \{(\sigma, \zeta_1, \dots, \zeta_n) \in S_n \times \mu_4^n : \prod_{k=1}^n \zeta_k = \operatorname{sgn}(\sigma)\}$ act on $(E \times E)^n$ by algebraic automorphisms $(z_k, z_{n+k}) \mapsto (z_k, \zeta_k z_{n+\sigma(k)})$ (preserving $\omega_+, \omega_-, \Omega_W$). Averaging $[\Delta^n_{\mathrm{aligned}}]$ over $G_{\mathrm{fin}}$ produces an effective $\mathbb{Q}$-cycle $Z_{\mathrm{avg}}$ with exact class
   $$[Z_{\mathrm{avg}}] = \frac{1}{n!} \sum_{k=0}^n \omega_+^k \wedge \omega_-^{n-k} \pm \frac{1}{2^{n-1}} w_1.$$
   Adding the effective coordinate cycles $\frac{1}{n!}\sum_{k=1}^{n-1} \left(\binom{n}{k} - 1\right) \omega_+^k \wedge \omega_-^{n-k}$ yields an **explicit effective algebraic cycle** $Z_{\mathrm{Weil}}$ (integral after clearing $n! \cdot |G_{\mathrm{fin}}|$) in the exact Weil slice:
   $$[Z_{\mathrm{Weil}}] = \frac{1}{n!} \omega^n \pm \frac{1}{2^{n-1}} w_1 \;\in\; \partial\mathrm{SP}^{n,n}, \qquad \frac{\|c(Z_{\mathrm{Weil}})\|}{M(Z_{\mathrm{Weil}})} \;=\; \frac{n!}{2^{n-1}} \;=\; \rho_{\max}^{\mathrm{SP}}(n).$$
3. *(Pitfall of Orthogonal Projection):* The orthogonal projection of $[\Delta^n_{\mathrm{aligned}}]$ onto $\mathbb{R}\omega^n + \mathbb{R} w_1$ has $M_{\mathrm{proj}} = \frac{n!\,2^n}{(2n)!}$ and ratio $\rho_{\mathrm{proj}}(\Delta^n) = \frac{(2n)!}{n!\,2^{2n-1}}$, which **strictly exceeds** $\rho_{\max}^{\mathrm{SP}}(n)$ for all $n \ge 2$ because orthogonal projection onto $\mathbb{R}\omega^n + \mathbb{R} w_1$ does **not** preserve $\mathrm{SP}^{n,n}$. $\square$

### 2.3 Exact Quantitative Comparison Table ($n = 1, 2, 3, 4$) `[VERIFIED BY SYMPY]`

All entries below are verified symbolically in `work/r5_sp_cone_weil_bounds.py` (full exterior-algebra expansion for $n = 1, 2, 3$; exact SVD/AM–GM symbolic verification for $n = 4$):

| Dimension | $\rho_{\max}^{\mathrm{WP}}(n) = n!$ | $\rho_{\max}^{\mathrm{Kleiman}}(n)$ | $\rho_{\max}^{\mathrm{SP}}(n) = \frac{n!}{2^{n-1}}$ | $Z_{\mathrm{Weil}}$ ($\Delta^n$ completion) | $\rho_{\mathrm{proj}}(\Delta^n) = \frac{(2n)!}{n! 2^{2n-1}}$ | $\mathrm{SP}/\mathrm{WP}$ |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **$n = 1$** ($2$-fold) | $1$ | $1$ | **$1$** | **$1$ (saturates $\partial\mathrm{SP}^{1,1}$)** | $1$ | $1$ |
| **$n = 2$** (Weil $4$-fold) | $2$ | $+\infty$ (NONE) | **$1$** | **$1$ (saturates $\partial\mathrm{SP}^{2,2}$)** | $3/2 = 1.5$ *(outside $\mathrm{SP}$)* | $1/2$ |
| **$n = 3$** (Weil $6$-fold) | $6$ | $\frac{3\sqrt{10}}{2} \approx 4.7434$ | **$3/2 = 1.5$** | **$3/2$ (saturates $\partial\mathrm{SP}^{3,3}$)** | $15/4 = 3.75$ *(outside $\mathrm{SP}$)* | $1/4$ |
| **$n = 4$** (Weil $8$-fold) | $24$ | $+\infty$ (NONE) | **$3$** | **$3$ (saturates $\partial\mathrm{SP}^{4,4}$)** | $105/8 = 13.125$ *(outside $\mathrm{SP}$)* | $1/8$ |

---

## 3. Strategic Synthesis for the Hodge Programme

1. **Exact Location of Complexity in Hodge Algebraicity:** On varying $X/\overline{\mathbb{Q}}$, exact effective-cone membership $\mathrm{Eff}^p(X, \mathbb{Z})$ is unconditionally $\Delta^0_1$, and $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ collapses both $\mathrm{Alg}_{\overline{\mathbb{Q}}}^{\mathbb{Q}}$ and $M_{\min}^{\mathbb{Q}}$ to $\Delta^0_1$. By contrast, integral $M_{\min}(X, \alpha)$ is obstructed by Atiyah–Hirzebruch torsion and Kollár degree-$d$ hypersurfaces (unbounded even in fixed degree $d$ over $\overline{\mathbb{Q}}$), and computable-period $M_{\min}$ is Busy-Beaver uncomputable even in constant-rank Lefschetz-$(1,1)$ families.
2. **Tightest Possible Positivity Wall for Effective Weil Cycles:** The exact strongly positive cone bound $\|c\|/M \le n!/2^{n-1}$ (`1` for Weil 4-folds, `3/2` for Weil 6-folds, `3` for Weil 8-folds) is **unconditionally sharp** — saturated by explicit split-locus effective cycles $Z_{\mathrm{Weil}} \subset (E \times E)^n$ — and beats both $\mathrm{WP}^{n,n}$ (exponentially by $2^{-(n-1)}$) and odd-$n$ Kleiman self-intersection (by $\sqrt{10} \approx 3.162$ on Weil 6-folds). Any future effective Weil-cycle construction on a generic Weil $2n$-fold $A$ must therefore live inside the exact cone $\|c\|/M \le n!/2^{n-1}$, with $\partial\mathrm{SP}^{n,n}$ already attained at the split locus.
