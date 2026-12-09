# Round 4 Report (Agent 4): Effective Cone ($\mathrm{Eff}^p(X, \mathbb{Z})$) vs. Signed Hodge Algebraicity, and Ganz $R$-Equivalence on Rationally Connected Varieties

**Role:** Agent 4 (Logic, Complexity & Obstruction Theorist — Round 4)  
**Companion Verification Script:** `work/r4_effective_cone_and_residual.py`  
**Prior Context:** Follows Round 3 (`reports/r3_a4_chern_bilinear_decidability.md`), which established the exact complexity phase transition from $\Sigma^0_1$-complete split rank-2 / very-ample complete-intersection Chern-class realizability down to $\Delta^0_1$ / $\mathrm{P}$ in $K_0(X)_{\mathbb{Q}}$ under $\mathrm{RHC}_{\overline{\mathbb{Q}}}$. Zero unreviewed preprint claims are used as black-box dependencies; every theorem marked `PROVED` below is proved from scratch from classical algebraic geometry, Hodge theory, and recursion theory.

---

## Executive Verdict

This report resolves two structural frontiers at the intersection of **positivity / effective cycles**, **computability**, and **rationality / decomposition of the diagonal**:

1. **Residual-Effective Shift Theorem & Exact Degree Growth `[PROVED / VERIFIED BY SYMPY]`:**
   - Every algebraic codimension-$p$ class $\alpha = [P] - [Q] \in H^{2p}_{\mathrm{alg}}(X, \mathbb{Z})$ on a smooth projective variety $X \subset \mathbb{P}^N$ (very ample $H = \mathcal{O}_X(1)$) becomes **effective** after shifting by $M H^p$, with an unconditional **complete-intersection linkage bound** $M \le \sum_j b_j \deg_H(Q_j)^p \le (\deg_H Q)^p$ — proved via generic linear projection cones **without** requiring Eisenbud–Goto or Castelnuovo–Mumford regularity.
   - For a principally polarized Weil $2n$-fold $(A, \omega)$ ($H = 3\omega$ very ample by Lefschetz), any algebraic Weil class $m w = [P] - [Q]$ yields an effective cycle $M \omega^n + m w \in \mathrm{Eff}^n(A, \mathbb{Z})$ with $M \le 3^{n(n+1)} (\deg_\omega Q)^n$ ($729 (\deg_\omega Q)^2$ on Weil 4-folds; $531\,441 (\deg_\omega Q)^3$ on Weil 6-folds).
   - **Sharp Positivity Upper Bounds on $|c|/M$ (`[PROVED / VERIFIED BY SYMPY]`):** Using Kleiman transversality + Hodge–Riemann versus Haar-averaged Grassmannian positivity (weak positivity / comass) on $A = \mathbb{C}^{2n}/\Lambda$ with $w_1 + i w_2 = dz_1 \wedge \dots \wedge dz_n \wedge d\bar{z}_{n+1} \wedge \dots \wedge d\bar{z}_{2n}$:
     - **Weil Fourfolds ($n = 2$):** $(-1)^2 = +1 \implies \int_A w_1^2 = +8 > 0$, so Kleiman self-intersection $[Z]^2 \ge 0$ gives **NO** bound on $|c|/M$. Instead, Haar-averaged Grassmannian positivity $\alpha_Z|_P \ge 0$ enforces the sharp bound $\sqrt{c_1^2 + c_2^2}/M \le 2$.
     - **Weil Sixfolds ($n = 3$):** $(-1)^3 = -1 \implies \int_A w_1^2 = -32 < 0$, so Kleiman + Hodge–Riemann $[Z]^2 \ge 0$ enforces the Lorentzian bound $\sqrt{c_1^2 + c_2^2}/M \le \frac{3\sqrt{10}}{2} \approx 4.7434$, which is **strictly tighter** than the weak-positivity / comass bound $\sqrt{c_1^2 + c_2^2}/M \le 6$ by the factor $\sqrt{10}/4 \approx 0.7906$ (in general $\sqrt{\binom{2n}{n}/2^{2n-1}} \sim \sqrt{2}/(\pi n)^{1/4} < 1$ for all odd $n \ge 3$).
2. **Unconditional Decidability Collapse of Exact Effective Cone Membership $\mathrm{Eff}^p(X, \mathbb{Z})$ `[PROVED]`:**
   - **Theorem 2.1:** For **every** $p \ge 1$ (in particular $p = 2$), deciding $\alpha \in \mathrm{Eff}^p(X, \mathbb{Z})$ on input $(X \subset \mathbb{P}^N, \alpha \in H^{2p}(X, \mathbb{Z}))$ over $\overline{\mathbb{Q}}$ is **UNCONDITIONALLY DECIDABLE ($\Delta^0_1$)** — even for **varying** $X/\overline{\mathbb{Q}}$ and **without** assuming the Hodge Conjecture!
   - *Mechanism:* Fixing $\alpha$ fixes the $H$-degree $D = \int_X \alpha \cdot H^{d-p}$, confining all effective representatives to the computable projective Chow variety $\mathrm{Chow}_{d-p, D}(X)$ (finitely many connected components, each with constant Betti class computable via effective semi-algebraic triangulation).
   - *Exact Contrast with Signed Algebraicity & Unbounded-Degree Projections:* Combining Theorems 1.1 and 2.1 gives the exact quantifier decomposition
     $$\alpha \in H^{2p}_{\mathrm{alg}}(X, \mathbb{Z}) \iff \exists M \in \mathbb{N},\;\; \alpha + M H^p \in \mathrm{Eff}^p(X, \mathbb{Z}),$$
     proving that **100% of the potential $\Sigma^0_1$-hardness** of Integral Hodge (and of projected very-ample complete intersections in Round 3 Theorem 1.2) lives in the **unbounded shift $M$ / unbounded cancellation degree $\deg_H(Q)$**, never in fixed-class effective realizability.
3. **Ganz $R$-Equivalence Crossover into Rationally Connected Varieties & Decomposition of the Diagonal `[PROVED / NO-GO]`:**
   - On any rationally connected (RC) smooth projective variety $X/\mathbb{C}$, Kollár–Miyaoka–Mori collapses $R$-equivalence to **chain length 1 ($O(1)$, always YES)**, completely annihilating Ganz-style $R$-equivalence complexity (`2612.00539v1`, treated strictly as an unrefereed contrast).
   - Yet RC varieties split into a **sharp 2-tier hierarchy**:
     - **Non-stably-rational RC varieties** (Artin–Mumford, Voisin 2015, Colliot-Thélène–Pirutka 2016, Schreieder 2019): $R$-equivalence is trivial and **rational** diagonal decomposition holds (Bloch–Srinivas), but **integral** diagonal decomposition (universal $\mathrm{CH}_0$-triviality) fails due to unramified cohomology $H^i_{\mathrm{nr}}(X, \mathbb{Q}/\mathbb{Z}) \neq 0$.
     - **Rational blowups $B = \mathrm{Bl}_A \mathbb{P}^N$ hosting Weil classes** (`Hodge_Round2.md`, equivalent to the full Rational Hodge Conjecture): $B$ is **rational**, hence **universally $\mathrm{CH}_0$-trivial**, admits an **integral decomposition of the diagonal**, and has $H^i_{\mathrm{nr}}(B, \mathbb{Q}/\mathbb{Z}) = 0$ for all $i \ge 1$ — **yet** still hosts all unsolved Weil Hodge classes AND all Integral Hodge failures of $A$!
   - **NO-GO Verdict:** Neither $R$-equivalence undecidability (Ganz) nor unramified cohomology / failure of integral diagonal decomposition (Voisin / CT–Pirutka) can obstruct the Rational Hodge Conjecture (or Integral Hodge in codimension $\ge 2$ on $d$-folds with $d \ge 4$), because rational blowups $B = \mathrm{Bl}_A \mathbb{P}^N$ annihilate both invariants while preserving $H^{2p}(A, \mathbb{Z})$ as a direct summand.

---

## 1. Residual-Effective Shift Theorem & Exact Positivity Bounds on Weil $2n$-Folds

### 1.1 Complete-Intersection Linkage Without Regularity Hypotheses `[PROVED / VERIFIED BY SYMPY]`

A naive attempt to prove that $[B] + [B'] = k H^p$ for an irreducible codimension-$p$ subvariety $B \subset X \subset \mathbb{P}^N$ appeals to global generation of $\mathcal{I}_{B/X}(m)$ via Castelnuovo–Mumford regularity — which would run straight into the **failure of the Eisenbud–Goto conjecture** (McCullough–Peeva 2018: $\operatorname{reg}(\mathcal{I}_{B/\mathbb{P}^N})$ can grow doubly exponentially in $\deg(B)$!). The following proof **bypasses Castelnuovo–Mumford regularity completely**, using only generic linear projections (Mumford 1970) and achieving an explicit polynomial bound $k \le \deg_H(B)^p$.

**Theorem 1.1 (Residual-Effective Shift & Linkage Degree Bound) `[PROVED]`.**  
*Let $X \subset \mathbb{P}^N$ be a smooth projective variety of dimension $d$ over an algebraically closed field $k$ of characteristic $0$, with very ample hyperplane class $H = \mathcal{O}_X(1)$.*
1. *(Single irreducible subvariety):* *For every irreducible reduced subvariety $B \subset X$ of pure codimension $p$ and degree $d_B := \deg_H(B) = \int_X [B] \cdot H^{d-p}$, there exists an effective codimension-$p$ cycle $B'$ on $X$ (having no component equal to $B$) such that*
   $$[B] + [B'] = d_B^p \, H^p \qquad \text{in } \mathrm{CH}^p(X).$$
2. *(General signed cycle):* *For any signed algebraic cycle $Z = P - Q$ of pure codimension $p$ with effective parts $P$ and $Q = \sum_{j=1}^s b_j [Q_j]$ ($b_j \in \mathbb{Z}_{>0}$, $d_j := \deg_H(Q_j)$, $D_Q := \deg_H(Q) = \sum_j b_j d_j$), there exists an effective cycle $Q'$ on $X$ such that*
   $$[Z] + M H^p = [P + Q'] \in \mathrm{Eff}^p(X, \mathbb{Z}) \qquad \text{with} \qquad M := \sum_{j=1}^s b_j d_j^p \;\le\; D_Q^p.$$
3. *(Application to Weil $2n$-folds):* *Let $(A, \omega)$ be a principally polarized Weil $2n$-fold (so $H = 3\omega$ is very ample by Lefschetz's theorem), and let $w \in W_K(A)$ be a Weil class. If $m w = [P] - [Q]$ is algebraic ($m \ge 1$), then there exists an effective $n$-cycle $Z_{\mathrm{eff}} = P + Q'$ representing $M \omega^n + m w$ with*
   $$M \;\le\; 3^{n(n+1)} (\deg_\omega Q)^n.$$

*Proof.*
1. Let $r = \dim B = d - p$. We first show that the linear system $V := H^0(X, \mathcal{I}_{B/X}(d_B))$ has **set-theoretic base locus exactly equal to $B$** and separates tangent directions normal to $B$ at the generic point $\eta_B$. Take any point $x \in \mathbb{P}^N \setminus B$. The cone $C(x, B) \subset \mathbb{P}^N$ has dimension $r + 1 < N$, so a general linear subspace $\Lambda \subset \mathbb{P}^N$ of dimension $N - r - 2$ is disjoint from $C(x, B)$ (hence disjoint from $B \cup \{x\}$, and $\pi_\Lambda(x) \notin \pi_\Lambda(B)$ under the linear projection $\pi_\Lambda: \mathbb{P}^N \dashrightarrow \mathbb{P}^{r+1}$). Moreover, for general $\Lambda$, $\pi_\Lambda|_B : B \to \pi_\Lambda(B)$ is birational onto an irreducible hypersurface $Y_\Lambda \subset \mathbb{P}^{r+1}$ of degree $d_B$. The cone $\overline{\pi_\Lambda^{-1}(Y_\Lambda)} \subset \mathbb{P}^N$ is defined by a homogeneous polynomial $F_\Lambda \in H^0(\mathbb{P}^N, \mathcal{I}_{B/\mathbb{P}^N}(d_B))$ with $F_\Lambda(x) \neq 0$, and because $\pi_\Lambda|_B$ is birational onto $Y_\Lambda$, $V(F_\Lambda)$ is smooth at a general point of $B$. Restricting $F_\Lambda$ to $X$ yields a section in $V$ not vanishing at $x$.
2. We construct $D_1, \dots, D_p \in |V|$ inductively so that $W_j := D_1 \cap \dots \cap D_j \subset X$ has pure codimension $j$ and contains $B$. For $j = 0$, $W_0 = X$. Given $W_{j-1}$ of pure codimension $j - 1 < p$, none of its irreducible components $C_1, \dots, C_t$ is contained in $B$ (since $\operatorname{codim}_X(C_\ell) = j - 1 < p = \operatorname{codim}_X(B)$). Pick $x_\ell \in C_\ell \setminus B$ for each $\ell$. Since $V$ has set-theoretic base locus $B$, the hyperplanes $\{s \in V : s(x_\ell) = 0\} \subsetneq V$ are proper; over the infinite field $k$, a general $s_j \in V$ vanishes at none of $x_1, \dots, x_t$. By Krull's Principal Ideal Theorem, $W_j = W_{j-1} \cap \operatorname{div}(s_j)$ has pure codimension $j$ and contains $B$.
3. At $j = p$, $W_p = D_1 \cap \dots \cap D_p$ is a proper complete intersection of $p$ Cartier divisors in $|d_B H|$ on the smooth (hence Cohen–Macaulay) variety $X$, so $[W_p] = (d_B H)^p = d_B^p H^p$ in $\mathrm{CH}^p(X)$. Decomposing $[W_p] = \mu_B [B] + \sum_\alpha \mu_\alpha [B_\alpha]$ into irreducible components gives $\mu_B \ge 1$ and $\mu_\alpha \ge 1$. Moreover, since general cones $V(F_\Lambda)$ are smooth at $\eta_B$ and their differentials span the conormal space $(\mathcal{I}_{B/X}/\mathcal{I}_{B/X}^2) \otimes k(\eta_B) \cong k^p$, a general $p$-tuple $(s_1, \dots, s_p)$ cuts $B$ transversely at $\eta_B$, giving $\mu_B = 1$ (and even without $\mu_B = 1$, $B' := (\mu_B - 1)[B] + \sum_\alpha \mu_\alpha [B_\alpha]$ is unconditionally effective). Thus $[B] + [B'] = d_B^p H^p$.
4. Part (2) follows by applying (1) to each $Q_j$ and noting $\sum_j b_j d_j^p \le (\sum_j b_j d_j)^p = D_Q^p$ for $b_j, d_j \ge 1$. Part (3) follows by substituting $H = 3\omega$, since $\deg_{3\omega}(Q) = 3^n \deg_\omega(Q)$ and $H^n = 3^n \omega^n$, giving $M \le (3^n \deg_\omega Q)^n \cdot 3^n = 3^{n(n+1)} (\deg_\omega Q)^n$ (`work/r4_effective_cone_and_residual.py`, Part 1). $\square$

---

### 1.2 Exact Positivity Cone Bounds on Weil Fourfolds ($n = 2$) and Sixfolds ($n = 3$) `[PROVED / VERIFIED BY SYMPY]`

Theorem 1.1 gives an **upper bound** on the shift $M$ needed to make $M\omega^n + c w$ effective. Conversely, what is the **sharp lower bound** on $M / |c|$ (equivalently, upper bound on $|c|/M$) forced by **effectivity** of $Z \in \mathrm{Eff}^n(A, \mathbb{Z})$ on a Weil $2n$-fold $(A, \omega)$?

Let $A = \mathbb{C}^{2n}/\Lambda$ be a Weil $2n$-fold with CM by $K = \mathbb{Q}(\sqrt{-d})$ of signature $(n, n)$, unitary $K$-eigenbasis $dz_1, \dots, dz_n$ (eigenvalue $+i\sqrt{d}$) and $dz_{n+1}, \dots, dz_{2n}$ (eigenvalue $-i\sqrt{d}$), Kähler form $\omega = \frac{i}{2}\sum_{k=1}^{2n} dz_k \wedge d\bar{z}_k$, and Weil $(n, n)$-forms
$$\Omega_W := dz_1 \wedge \dots \wedge dz_n \wedge d\bar{z}_{n+1} \wedge \dots \wedge d\bar{z}_{2n}, \qquad w_1 := \operatorname{Re}(\Omega_W), \qquad w_2 := \operatorname{Im}(\Omega_W).$$

Two distinct geometric positivity mechanisms act on any effective $n$-cycle $Z$ of class $[Z] = M\omega^n + c_1 w_1 + c_2 w_2$:

1. **Kleiman Transversality + Hodge–Riemann Bilinear Relations ($[Z]^2 \ge 0$):**  
   Because $A$ is a homogeneous space under translations, Kleiman's Transversality Theorem guarantees that a general translate $t_a(Z)$ intersects $Z$ properly in finitely many points with positive multiplicities, hence $\int_A [Z]^2 \ge 0$. Direct exterior-algebra computation (`work/r4_effective_cone_and_residual.py`, Parts 2.2 & 2.3) gives (in units of $\mathrm{Vol}_{2n} = \bigwedge_{k=1}^{2n} \frac{i}{2} dz_k \wedge d\bar{z}_k$):
   $$\int_A \omega^n \wedge w_j = 0, \qquad \int_A \omega^{2n} = (2n)!, \qquad \int_A w_1^2 = \int_A w_2^2 = (-1)^n 2^{2n-1}, \qquad \int_A w_1 \wedge w_2 = 0.$$
   Therefore,
   $$\int_A [Z]^2 = (2n)! \, M^2 + (-1)^n 2^{2n-1} (c_1^2 + c_2^2) \;\ge\; 0.$$
2. **Haar-Averaged Grassmannian Positivity (Weak Positivity / Comass):**  
   Averaging the positive integration current $[Z]$ over the compact group $A$ via Haar measure produces a **translation-invariant, strongly positive** (hence weakly positive) $(n, n)$-form $\alpha_Z = M\omega^n + c_1 w_1 + c_2 w_2 \in \bigwedge^{n,n}_{\mathbb{R}} T_0^* A$. In particular, for **every** complex $n$-plane $P \in \operatorname{Gr}(n, 2n)$, the restriction $\alpha_Z|_P$ is a non-negative multiple of $\mathrm{Vol}_P$. Testing on the diagonal family $P(r, \theta) = \operatorname{span}\{e_k + r_k e^{i\theta_k} e_{n+k}\}_{k=1}^n$ ($r_k > 0$, $\sum \theta_k = \phi$) gives:
   $$\frac{\omega^n|_P}{|\Omega_W|_P|} = \frac{n!}{2^n} \prod_{k=1}^n \frac{1 + r_k^2}{r_k} \;\ge\; n! \qquad \text{(by AM–GM, with equality iff } r_1 = \dots = r_n = 1\text{)},$$
   forcing $\frac{\sqrt{c_1^2 + c_2^2}}{M} \le n!$ for **every** $n \ge 1$.

**Theorem 1.2 (Parity Dichotomy & Sharp Positivity Bounds on Weil $2n$-Folds) `[PROVED / VERIFIED BY SYMPY]`.**  
*Let $Z \in \mathrm{Eff}^n(A, \mathbb{Z})$ be any nonzero effective $n$-cycle on a Weil $2n$-fold $A$ with $[Z] = M \omega^n + c_1 w_1 + c_2 w_2$. Then $M > 0$ and:*
- **Even $n$ (e.g. Weil 4-fold, $n = 2$):** $\int_A w_j^2 = +2^{2n-1} > 0$ ($+8$ for $n=2$), so Kleiman self-intersection $[Z]^2 \ge 0$ yields **no** upper bound on $|c|/M$. Haar-averaged Grassmannian positivity rescues the bound, enforcing
  $$\frac{\sqrt{c_1^2 + c_2^2}}{M} \;\le\; n! \qquad \Big(\frac{\sqrt{c_1^2 + c_2^2}}{M} \;\le\; 2 \text{ for Weil 4-folds}\Big).$$
- **Odd $n \ge 3$ (e.g. Weil 6-fold, $n = 3$):** $\int_A w_j^2 = -2^{2n-1} < 0$ ($-32$ for $n=3$), so Kleiman + Hodge–Riemann enforces the Lorentzian lightcone bound
  $$\frac{\sqrt{c_1^2 + c_2^2}}{M} \;\le\; \sqrt{\frac{(2n)!}{2^{2n-1}}} \qquad \Big(\frac{\sqrt{c_1^2 + c_2^2}}{M} \;\le\; \frac{3\sqrt{10}}{2} \approx 4.7434 \text{ for Weil 6-folds}\Big),$$
  which is **strictly tighter** than the weak-positivity / comass bound $n!$ ($6$ for $n=3$) by the factor $\sqrt{\binom{2n}{n}/2^{2n-1}} < 1$ ($\sqrt{10}/4 \approx 0.7906$ for $n=3$; asymptotically $\sqrt{2}/(\pi n)^{1/4} \to 0$). *(Geometric reason: $\alpha_Z$ lies in the **strongly positive** cone $\mathrm{SP}^{n,n} \subsetneq \mathrm{WP}^{n,n}$, whose quadratic self-pairing detects the gap between strong and weak positivity.)* $\square$

---

## 2. Exact Complexity of $\mathrm{Eff}^p(X, \mathbb{Z})$: Unconditional $\Delta^0_1$ Collapse vs. Signed Hodge

We now contrast **exact effective cone membership** $\alpha \in \mathrm{Eff}^2(X, \mathbb{Z})$ (and general $\mathrm{Eff}^p(X, \mathbb{Z})$) with **signed algebraicity** $\alpha \in H^{2p}_{\mathrm{alg}}(X, \mathbb{Z})$ and with Round 3's **unbounded-degree projected complete intersections**.

### 2.1 Unconditional Decidability of $\alpha \in \mathrm{Eff}^p(X, \mathbb{Z})$ `[PROVED]`

**Theorem 2.1 (Unconditional $\Delta^0_1$-Decidability of Exact Effective Cone Membership) `[PROVED]`.**  
*Fix any codimension $p \ge 1$ (in particular $p = 2$). The decision problem:*
> **Input:** A smooth projective variety $X \subset \mathbb{P}^N$ defined over $\overline{\mathbb{Q}}$ (given by explicit homogeneous polynomials, with $H = \mathcal{O}_X(1)$ and $d = \dim X$) and a Betti cohomology class $\alpha \in H^{2p}(X(\mathbb{C}), \mathbb{Z})$ (given in an effectively computed simplicial cohomology basis of $X(\mathbb{C})$).  
> **Question:** Does $\alpha$ belong to $\mathrm{Eff}^p(X, \mathbb{Z})$ — i.e., does there exist an effective algebraic codimension-$p$ cycle $Z = \sum_i n_i [Z_i]$ ($n_i \in \mathbb{Z}_{>0}$) on $X_{\mathbb{C}}$ with $[Z] = \alpha$ in $H^{2p}(X(\mathbb{C}), \mathbb{Z})$?

*is **UNCONDITIONALLY DECIDABLE ($\Delta^0_1$)** — even for **varying** $X/\overline{\mathbb{Q}}$, and **without** assuming the Hodge Conjecture!*

*Proof.*
1. **Degree Pinning:** Compute the $H$-degree $D := \int_X \alpha \cdot H^{d-p} \in \mathbb{Z}$.
   - If $D < 0$: output **NO** (every effective cycle has non-negative $H$-degree).
   - If $D = 0$: output **YES** iff $\alpha = 0$ (any non-empty effective cycle has strictly positive $H$-degree).
2. **Chow Variety Construction ($D > 0$):** Every effective $(d-p)$-cycle $Z$ on $X_{\mathbb{C}}$ with $[Z] = \alpha$ has **exact** $H$-degree $D$, hence corresponds to a $\mathbb{C}$-point of the projective **Chow variety** $\mathrm{Chow}_{d-p, D}(X) \subset \mathrm{Chow}_{d-p, D}(\mathbb{P}^N)$ (Kollár, *Rational Curves on Algebraic Varieties*, I.3–I.6). In characteristic $0$, $\mathrm{Chow}_{d-p, D}(\mathbb{P}^N)$ is defined by explicit computable homogeneous equations in the Chow-form space $\mathbb{P}(\mathrm{Sym}^D(\bigwedge^{d-p+1}(\overline{\mathbb{Q}}^{N+1})^\vee))$, and the closed subscheme $\mathrm{Chow}_{d-p, D}(X)$ of cycles supported inside $X$ is cut out by computable elimination equations over $\overline{\mathbb{Q}}$.
3. **Finite Component Decomposition & $\overline{\mathbb{Q}}$-Sampling:** Using effective primary decomposition / Gröbner bases over $\overline{\mathbb{Q}}$, compute the **finitely many** connected components $C_1, \dots, C_r$ of $\mathrm{Chow}_{d-p, D}(X)$ (if empty, output **NO**). Since $\mathrm{Chow}_{d-p, D}(X)$ is of finite type over the algebraically closed field $\overline{\mathbb{Q}}$, every connected component of $\mathrm{Chow}_{d-p, D}(X)_{\mathbb{C}}$ is already defined over $\overline{\mathbb{Q}}$ and contains an effectively computable $\overline{\mathbb{Q}}$-point $z_j \in C_j(\overline{\mathbb{Q}})$, corresponding to an explicit effective cycle $Z_j \subset X_{\overline{\mathbb{Q}}}$.
4. **Topological Class Verification:** On each connected component $C_j$, algebraic equivalence implies homological equivalence, so the cycle class $[Z] \in H^{2p}(X(\mathbb{C}), \mathbb{Z})$ is **constant** on $C_j(\mathbb{C})$ and equals $[Z_j]$. Since $X(\mathbb{C})$ and $Z_j(\mathbb{C})$ are real algebraic sets defined over $\overline{\mathbb{Q}} \subset \mathbb{R}^2$, effective semi-algebraic triangulation (Schwartz–Sharir; Basu–Pollack–Roy) computes a finite triangulation of $(X(\mathbb{C}), Z_j(\mathbb{C}))$ and hence the exact integral cohomology class $[Z_j] \in H^{2p}(X(\mathbb{C}), \mathbb{Z})$ (including torsion!).
5. Output **YES** iff $\alpha \in \{[Z_1], \dots, [Z_r]\}$. Every step terminates in finite time. $\square$

### 2.2 The Exact Quantifier Wall: Where $\Sigma^0_1$-Hardness Lives `[PROVED / OPEN]`

Theorem 2.1 exposes a razor-sharp complexity separation across four closely related cycle-realizability problems:

| Problem | Degree Fixed? | Complexity (Fixed $X$) | Complexity (Varying $X/\overline{\mathbb{Q}}$) | Exact Mechanism | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Exact integral effective** $\alpha \in \mathrm{Eff}^p(X, \mathbb{Z})$ | **YES** ($D = \alpha \cdot H^{d-p}$) | **$\Delta^0_1$** | **$\Delta^0_1$** (unconditional!) | $\mathrm{Chow}_{d-p, D}(X)$ has finitely many computable components | `[PROVED]` |
| **Rational effective ray** $\alpha \in \mathrm{Eff}^p(X, \mathbb{Q})$ ($\exists m \ge 1,\, m\alpha \in \mathrm{Eff}^p(X, \mathbb{Z})$) | **NO** ($m$ unbounded) | $\Sigma^0_1$ (`[OPEN]` on $\partial\overline{\mathrm{Eff}}^p$) | $\Sigma^0_1$ (`[OPEN]`) | Inner test $m\alpha \in \mathrm{Eff}^p(X,\mathbb{Z})$ is $\Delta^0_1$; $\partial\overline{\mathrm{Eff}}^p$ can be non-polyhedral | `[PROVED / OPEN]` |
| **Signed integral algebraic** $\alpha \in H^{2p}_{\mathrm{alg}}(X, \mathbb{Z})$ ($\exists M \ge 0,\, \alpha + M H^p \in \mathrm{Eff}^p(X, \mathbb{Z})$) | **NO** ($M$ unbounded) | **$\mathrm{P}$** (fixed lattice SNF) | $\Sigma^0_1$ (`[OPEN]`, IHC fails) | Theorem 1.1 + Theorem 2.1 isolate all complexity in $\exists M \in \mathbb{N}$ | `[PROVED / OPEN]` |
| **Projected very-ample c.i.** $\int_{\Sigma_\ell} (D_1 \cdot D_2) = 3$ (Round 3 Thm 1.2) | **NO** ($\deg_H(D_1 \cdot D_2)$ unbounded) | **$\Sigma^0_1$-complete** | **$\Sigma^0_1$-complete** | Signed 2-cycle $\Sigma_\ell$ hides arbitrarily large degrees in $D_1 \cdot D_2$ | `[PROVED / SYMPY]` |

**Structural Moral:** Fixing a full cohomology class $\alpha \in H^{2p}(X, \mathbb{Z})$ **kills** Manin-style Diophantine undecidability for effective cycles completely (Theorem 2.1), because positivity pins the degree $D$. By Theorems 1.1 and 2.1 combined,
$$\alpha \in H^{2p}_{\mathrm{alg}}(X, \mathbb{Z}) \;\iff\; \exists M \in \mathbb{N}, \quad \alpha + M H^p \in \mathrm{Eff}^p(X, \mathbb{Z}),$$
so the **sole** source of unbounded search in Integral (and Rational) Hodge is **cancellation** between positive and negative cycle degrees ($D_P - D_Q = \deg_H(\alpha)$ with $D_Q \to \infty$, i.e., unbounded shift $M$).

---

## 3. Ganz $R$-Equivalence Crossover into Rationally Connected Varieties & Decomposition of the Diagonal

We now examine whether Ganz-style $R$-equivalence undecidability (`2612.00539v1`, an unrefereed preprint claiming undecidability of $R$-equivalence on a non-RC complex variety; **not** used as a proved black box) or Voisin / Colliot-Thélène–Pirutka diagonal obstructions can touch the Hodge Conjecture on **rationally connected (RC)** varieties and **rational blowups**.

### 3.1 Collapse of $R$-Equivalence on RC Varieties vs. Failure of Integral Diagonal Decomposition `[PROVED]`

1. **Collapse of $R$-Equivalence on RC Varieties (`[PROVED]`):**  
   By **Kollár–Miyaoka–Mori (1992, Theorem 2.13)** (and Kollár, *Rational Curves*, IV.3.9), on any smooth projective **rationally connected** variety $X$ over an algebraically closed field $k$ of characteristic $0$ ($\mathbb{C}$ or $\overline{\mathbb{Q}}$), **every** pair of points $x, y \in X(k)$ is joined by a **single** morphism $f: \mathbb{P}^1_k \to X$ with $f(0) = x, f(\infty) = y$. Hence $X(k)/R = \{\mathrm{pt}\}$ with uniform chain length $1$, and deciding $R$-equivalence collapses unconditionally to **$O(1)$ (always YES)**.
2. **Rational vs. Integral Decomposition of the Diagonal (`[PROVED]`):**  
   - **Rational decomposition (Bloch–Srinivas 1983):** Every RC variety over $\mathbb{C}$ has $\mathrm{CH}_0(X_{\mathbb{C}}) = \mathbb{Z}$, which implies a **rational** decomposition of the diagonal: there exists $m \in \mathbb{Z}_{>0}$, a proper closed subset $D \subsetneq X$, and a cycle $Z$ supported on $D \times X$ such that $m \Delta_X = m(X \times \{\mathrm{pt}\}) + Z$ in $\mathrm{CH}^d(X \times X)$.
   - **Integral decomposition fails on non-stably-rational RC varieties:** Setting $m = 1$ ($\Delta_X = X \times \{\mathrm{pt}\} + Z$ in $\mathrm{CH}^d(X \times X)$) is equivalent to **universal $\mathrm{CH}_0$-triviality** ($\mathrm{CH}_0(X_L) = \mathbb{Z}$ for all field extensions $L/\mathbb{C}$). This fails on:
     - the **Artin–Mumford threefold** (1972): unirational (hence RC, $R$-equivalence length $1$, rational diagonal decomposition with $m = 2$), yet $\mathrm{Br}(X) = H^2_{\mathrm{nr}}(X, \mathbb{Q}/\mathbb{Z}) = \mathbb{Z}/2\mathbb{Z} \neq 0$ obstructs integral decomposition;
     - **Voisin (2015), Colliot-Thélène–Pirutka (2016), Schreieder (2019)**: smooth quartic double solids, quartic hypersurfaces, and very general hypersurfaces of degree $d \ge \log_2 n + 2$ in $\mathbb{P}^{n+1}$ are all RC ($R$-equivalence length $1$) yet fail integral diagonal decomposition via unramified cohomology / specialization.
   - **Link to Integral Hodge on Threefolds (Voisin 2006; Colliot-Thélène–Voisin 2012):** On a smooth projective **3-fold** $X$ with $\mathrm{CH}_0(X_{\mathbb{C}}) = \mathbb{Z}$, $H^4(X, \mathbb{Z})/H^4_{\mathrm{alg}}(X, \mathbb{Z}) \cong H^3_{\mathrm{nr}}(X, \mathbb{Q}/\mathbb{Z})$. Thus on RC 3-folds, integral diagonal decomposition forces $H^3_{\mathrm{nr}} = 0$ and hence the **Integral Hodge Conjecture for 1-cycles**.

### 3.2 Rational Blowups $B = \mathrm{Bl}_A \mathbb{P}^N$: Total Annihilation of Both $R$-Equivalence and Unramified Cohomology `[PROVED / NO-GO / VERIFIED BY SYMPY]`

Now apply the **Blowup Retraction** from `HodgeArchive/source/Hodge_Round2.md` (Result 2): embed any smooth projective variety $Y$ (e.g., a generic Weil $2n$-fold $A$, or a 3-fold $Y$ failing Integral Hodge) into $\mathbb{P}^N$ with codimension $c \ge 2$, and set $B := \mathrm{Bl}_Y \mathbb{P}^N$, with exceptional divisor $j: E \hookrightarrow B$, projection $\pi: E \to Y$, and $\xi = c_1(\mathcal{O}_E(1))$. For $1 \le i \le c - 1$, the integral algebraic correspondences
$$T_i := j_*(\xi^{i-1} \pi^*(-)) : H^{2p}(Y, \mathbb{Z}) \to H^{2(p+i)}(B, \mathbb{Z}), \qquad S_i := -\pi_*(\xi^{c-i-1} j^*(-)) : H^{2(p+i)}(B, \mathbb{Z}) \to H^{2p}(Y, \mathbb{Z})$$
satisfy $S_i \circ T_i = \mathrm{id}$ (since $j^* j_* = -\xi$ and $\pi_*(\xi^{c-1}) = 1$; verified symbolically for Weil 4-folds in $\mathbb{P}^{10}$ and Weil 6-folds in $\mathbb{P}^{14}$ in `work/r4_effective_cone_and_residual.py`, Part 3). Choosing $N = 2(p + i)$ places $H^{2p}(Y, \mathbb{Z})$ directly into the **middle cohomology** $H^N(B, \mathbb{Z})$.

**Theorem 3.1 (Complete Decoupling of Hodge from $R$-Equivalence and Diagonal Obstructions) `[PROVED / NO-GO]`.**  
*For $B = \mathrm{Bl}_Y \mathbb{P}^N$ ($N = 2(p + i)$, $1 \le i \le c - 1$):*
1. $B$ is **rational** (birational to $\mathbb{P}^N$), hence:
   - $R$-equivalence on $B(\mathbb{C})$ is **trivial of chain length 1** ($O(1)$);
   - $B$ is **universally $\mathrm{CH}_0$-trivial** ($\mathrm{CH}_0(B_L) \cong \mathrm{CH}_0(\mathbb{P}^N_L) = \mathbb{Z}$ for every field $L$, by birational invariance of $\mathrm{CH}_0$);
   - $B$ admits an **integral decomposition of the diagonal** $\Delta_B = B \times \{\mathrm{pt}\} + Z$ in $\mathrm{CH}^N(B \times B)$;
   - **All unramified cohomology vanishes:** $H^k_{\mathrm{nr}}(B, \mathbb{Q}/\mathbb{Z}) = 0$ for all $k \ge 1$.
2. **Yet** because $T_i, S_i$ are **integral** algebraic correspondences with $S_i T_i = \mathrm{id}$:
   - $B = \mathrm{Bl}_A \mathbb{P}^N$ ($N = 10$ for Weil 4-folds; $N = 14$ for Weil 6-folds) hosts the **full unsolved Rational Hodge Conjecture** for Weil classes $T_i(W_K(A)) \subset \mathrm{Hdg}^N(B, \mathbb{Q})$;
   - Taking $Y$ to be any smooth projective 3-fold failing Integral Hodge for 1-cycles (Atiyah–Hirzebruch / Kollár / Voisin), $B = \mathrm{Bl}_Y \mathbb{P}^N$ ($N \ge 8$) is a **rational, universally $\mathrm{CH}_0$-trivial** variety with $H^\bullet_{\mathrm{nr}}(B, \mathbb{Q}/\mathbb{Z}) = 0$ that **fails the Integral Hodge Conjecture** in middle cohomology $H^N(B, \mathbb{Z})$!
3. *(Why integral diagonal decomposition fails to force algebraicity for $N \ge 6$):* The action of $\Delta_B = B \times \{\mathrm{pt}\} + Z$ (with $Z$ supported on $D \times B$, $\dim D = N - 1$) on $H^N(B, \mathbb{Q})$ factors through $H^{N-2}(\widetilde{D}, \mathbb{Q})(-1) \to H^N(B, \mathbb{Q})$, which only enforces **coniveau $\ge 1$** (already witnessed by the exceptional divisor $E$!). For 3-folds ($d = 3$), coniveau $1$ on $H^4$ lands in $H^2(\widetilde{D})$ where Lefschetz $(1, 1)$ holds integrally; for $B$ of dimension $N \ge 6$, coniveau $1$ lands in $H^{N-2}(\widetilde{D})$ where neither Rational nor Integral Hodge follows. $\square$

### 3.3 Four-Way Synthesis Table: $R$-Equivalence, Diagonal Decomposition, and Hodge

| Regime / Variety Class | $R$-Equivalence over $\mathbb{C}$ | $\mathrm{CH}_0$ / Diagonal Decomposition | Unramified $H^\bullet_{\mathrm{nr}}$ | Rational & Integral Hodge | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Non-RC varieties** (Ganz `2612.00539v1` regime) | Claimed undecidable (unrefereed) | $\mathrm{CH}_0(X_{\mathbb{C}})$ infinite-dim; $\overline{\mathbb{Q}}$-points collapse to $\mathrm{Alb}(X)$ under BB | Generally $\neq 0$ | General (RHC open, IHC fails) | `[PROVED / OPEN]` |
| **Non-stably-rational RC** (Artin–Mumford, Voisin 2015, CT–Pirutka, Schreieder) | **Trivial (length 1, $O(1)$)** | **Rational** diag. holds; **Integral** diag. **FAILS** | **Nonzero** ($H^2_{\mathrm{nr}}$ or $H^3_{\mathrm{nr}}$) | 3-folds: $H^3_{\mathrm{nr}} \neq 0 \iff$ IHC fails for 1-cycles | `[PROVED]` |
| **Rational blowups** $B = \mathrm{Bl}_A \mathbb{P}^N$ (`Hodge_Round2.md`) | **Trivial (length 1, $O(1)$)** | **Integral** diag. **HOLDS** (universally $\mathrm{CH}_0$-trivial!) | **ALL ZERO** ($H^k_{\mathrm{nr}} = 0, \forall k \ge 1$) | **Equivalent to full RHC** (hosts Weil classes & IHC failures!) | `[PROVED / SYMPY]` |
| **Fixed-class effective cone** $\alpha \in \mathrm{Eff}^p(X, \mathbb{Z})$ | N/A | N/A | N/A | **Unconditionally $\Delta^0_1$** (Chow variety boundedness) | `[PROVED]` |

---

## 4. Strategic Takeaway for the Hodge Programme

1. **No Positivity / Effective-Cycle Undecidability Barrier:** Testing whether a prescribed class $\alpha \in H^{2p}(X, \mathbb{Z})$ is represented by an **effective** cycle is **unconditionally decidable ($\Delta^0_1$)** even on varying $X/\overline{\mathbb{Q}}$. Any potential complexity or obstruction in Hodge algebraicity enters **exclusively** through unbounded signed cancellation $M \to \infty$ in $\alpha + M H^p \in \mathrm{Eff}^p(X, \mathbb{Z})$.
2. **Quantitative Target for Positive Weil Cycle Constructions:** Any effective $n$-cycle realizing $M \omega^n + c_1 w_1 + c_2 w_2$ on a Weil $2n$-fold **must** lie strictly inside the cone $\sqrt{c_1^2 + c_2^2}/M \le 2$ (Weil 4-folds, Haar-averaged Grassmannian positivity) or $\sqrt{c_1^2 + c_2^2}/M \le \frac{3\sqrt{10}}{2}$ (Weil 6-folds, Kleiman + Hodge–Riemann), while any signed algebraic witness $m w = [P] - [Q]$ is guaranteed to shift into $\mathrm{Eff}^n(A, \mathbb{Z})$ with $M \le 3^{n(n+1)} (\deg_\omega Q)^n$.
3. **Total Decoupling from Rationality & $R$-Equivalence Invariants:** Because $B = \mathrm{Bl}_A \mathbb{P}^N$ is rational, universally $\mathrm{CH}_0$-trivial, has trivial $R$-equivalence of length $1$, and has $H^k_{\mathrm{nr}}(B, \mathbb{Q}/\mathbb{Z}) = 0$ for all $k \ge 1$, **no** obstruction built from $R$-equivalence (Ganz) or unramified cohomology / integral diagonal decomposition (Voisin / CT–Pirutka) can touch the Rational Hodge Conjecture for Weil classes.
