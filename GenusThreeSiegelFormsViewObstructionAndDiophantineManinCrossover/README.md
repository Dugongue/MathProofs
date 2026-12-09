# Genus-3 Siegel Modular Forms, View-Obstruction Thresholds, and Diophantine Approximation in the Manin Hierarchy

> **Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00901` or `hexagon:2612.00906`.
>
> **Standing arithmetic and complexity inputs (treated as proved):** Bhargava–Burungale (`arXiv:2611.16130`: $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$, hence $\mathrm{H10}(\mathbb{Q})$ is $\Sigma^0_1$-complete; `arXiv:2612.08971`: $\mathbb{Z}$ is Diophantine in every totally real number field), Cléry–van der Geer (`arXiv:2612.13191`), Kahlon (`arXiv:2612.13569`), and prior Manin-programme results (`ExistentialRankAndIsolatedPointsManinCrossover`, `KroneckerWeberFunctionFieldsAndAbelianSurfaceManinCrossover`).
>
> **Conditional provenance:** `hexagon:2612.00901` (Litsey, *Löwner determinants with moving poles and irrationality measures*; status: published, no human author claimed, unaudited) and `hexagon:2612.00906` (Pineda Montoya, *Stationary digit transfer for factorial ratios and supercongruences at double Hasse roots*; status: published, mixed authorship, unaudited) are AI-assisted preprints that have not been independently audited. Every theorem below that invokes a claim from either work is explicitly labelled **Conditional on `hexagon:2612.00901`** or **Conditional on `hexagon:2612.00906`**.

---

## Overview

This package develops four crossovers between recent arithmetic-geometric, Diophantine-approximation, and $p$-adic congruence results and the Manin Diophantine decidability hierarchy:

1. **Genus-$3$ hyperelliptic vs. Siegel modular forms (`arXiv:2612.13191`, Cléry–van der Geer) $\times$ Manin genus-$3$ moduli stratification:** We link the Igusa–Tsuyumine hyperelliptic divisor $\{\chi_{18} = 0\} \subset \mathcal{A}_3$ and Cléry–van der Geer's $26$-generator Cohen–Macaulay presentation of $M(\mathcal{H}_3)$ to the unconditional degree-$2$ $\mathrm{G1}_K$ equivalence on pointed non-hyperelliptic genus-$3$ curves (`ExistentialRankAndIsolatedPointsManinCrossover`, Theorem 4(2)). This yields an explicit canonical/modular decidability dichotomy across $\chi_{18} = 0$, a finite-flat projective complexity bound for $\overline{\mathcal{H}}_3^{\mathrm{Sat}}$, an exact Hilbert-series transfer from $M(\mathcal{H}_3)$ to $M(\Gamma_3)$, and a sharp contrast with the $303$-equation $\mathbb{P}^8$ universal abelian-surface family (`KroneckerWeberFunctionFieldsAndAbelianSurfaceManinCrossover`, Theorem 3).
2. **View-obstruction for spheres in dimensions $8 \le n \le 16$ (`arXiv:2612.13569`, Kahlon) $\times$ Manin finite-box and inhomogeneous Diophantine walls:** Via the Lagrange identity, we translate the sphere view-obstruction functional $\Phi(v)$ into an exact inhomogeneous quadratic-defect Diophantine system over odd integers, prove a tight positive odd finite-box certificate $y_i \in [1, v_i] \cap (2\mathbb{Z}+1)$, prove monotonicity $\Delta_{n+1} \ge \Delta_n$ for all $n \ge 1$, establish **$n = 15$ as the exact unit-ball phase transition** ($\Delta_n < 1 \iff n \le 14$, $\Delta_n > 1 \iff n \ge 15$), and derive a three-regime complexity transition in dimensions $8 \le n \le 16$ together with projected-lattice covering-radius lower bounds.
3. **Moving-pole Löwner determinants and irrationality measures (`hexagon:2612.00901`, Litsey — Conditional) $\times$ linear-form period decidability:** Conditional on `hexagon:2612.00901`, we deduce $\mathbb{Q}$-linear independence of $\{1, \pi^2, L(2, \chi_{-3})\}$, $\{1, \pi^2, \zeta(3)\}$, and $\{1, \pi^2, \psi'(a/5)\}$ ($1 \le a \le 4$), proving unconditional decidability of the exact zero/sign problem on these three-dimensional period spaces, together with uniform super-threshold rational-approximation finiteness walls.
4. **Stationary digit transfer at double Hasse roots (`hexagon:2612.00906`, Pineda Montoya — Conditional) $\times$ $p$-adic congruence stabilization:** Conditional on `hexagon:2612.00906`, we translate the $\mathbb{Z}_p$-conjugacy of the stationary digit operator to $J \oplus C_p$ (rank-$3$ involution plus $Q(x) \mapsto p^2 Q(px)$) into $p$-adic convergence along parities, explicit height-stabilization compression ($A_0(k) = \lceil (k-1)/2 \rceil$, collapsing to period $1$ and $A_0(k) = \lceil (k-2)/2 \rceil$ for the discriminant-$-7$ CM affine weights), and rank-$3$ finite-state local certificates for supersingular polynomial moments.

---

## Summary of Results

| # | Result | Status / Dependencies | Core Statement |
|---|---|---|---|
| **Theorem 1** | Genus-$3$ Moduli Stratification and $\chi_{18}$ Decidability Dichotomy | **Unconditional** (Igusa 1967, `ExistentialRankAndIsolatedPointsManinCrossover` Thm 4(2)) | Over any number field $K$, membership in $\mathcal{H}_{3,1}(K)$ vs. $\mathcal{M}_{3,1}^{\mathrm{nh}}(K)$ is decidable via the canonical quadratic-relation certificate (equivalently $\chi_{18}(J(C)) = 0$ on $j(\mathcal{M}_3) \subset \mathcal{A}_3$). On $\mathcal{H}_{3,1}(K)$, $|C(\le 2; K)| = \infty$ identically (degree $\mathbf{0}$); on $\mathcal{M}_{3,1}^{\mathrm{nh}}(K)$, finiteness of $C(\le 2; K)$ is $\equiv_T \mathrm{G1}_K$ (with $\mathrm{G1}_K \le_m \mathrm{INF}_{3,2}(K)$). |
| **Theorem 2** | Cohen–Macaulay Projective Complexity of $\overline{\mathcal{H}}_3^{\mathrm{Sat}}$ and Hilbert-Series Transfer to $\mathcal{A}_3^{\mathrm{Sat}}$ | **Unconditional modulo `arXiv:2612.13191`** (Cléry–van der Geer) and `arXiv:2611.16130` | $\overline{\mathcal{H}}_3^{\mathrm{Sat}}$ embeds into $\mathbb{P}(w_1, \dots, w_{26})$ ($\dim = 25$) and admits a finite flat morphism $\overline{\mathcal{H}}_3^{\mathrm{Sat}} \to \mathbb{P}(d_1, \dots, d_6)$ of constant fiber length $r$ over any $6$-element HSOP. The exact sequence $0 \to M(\Gamma_3)[-18] \xrightarrow{\cdot \chi_{18}} M(\Gamma_3) \to \operatorname{im}(\mathrm{res}) \subseteq M(\mathcal{H}_3)$ gives $H_{M(\Gamma_3)}(t) = H_{\operatorname{im}(\mathrm{res})}(t)/(1 - t^{18})$ and $\dim M_k(\Gamma_3) \le \sum_{j=0}^{\lfloor k/18 \rfloor} \dim M_{k-18j}(\mathcal{H}_3)$. Moduli-varying families over $\overline{\mathcal{H}}_3^{\mathrm{Sat}}$ remain $\Sigma^0_1$-complete. |
| **Theorem 3** | Positive Odd Finite-Box Certificate and Exact Unit-Ball Phase Transition at $n = 15$ | **Unconditional modulo `arXiv:2612.13569`** (Kahlon) | $\Phi(v) = \min_{y \in (2\mathbb{Z}+1)^n} \frac{1}{4\|v\|_2^2} \sum_{i<j}(v_i y_j - v_j y_i)^2$, with an optimal witness always lying in the positive odd box $\prod_{i=1}^n ([1, v_i] \cap (2\mathbb{Z}+1))$. Moreover $\Delta_{n+1} \ge \Delta_n$ for all $n \ge 1$, and $n = 15$ is the exact unit-ball threshold: $\Delta_n < 1 \iff n \le 14$ and $\Delta_n > 1 \iff n \ge 15$ (so $Q_v(y) \le 4\|v\|_2^2$ is universally solvable over $\mathbb{Z}_{>0}^n$ iff $n \le 14$). |
| **Theorem 4** | Three-Regime Complexity Transition and Covering-Radius Bounds in Dimensions $8 \le n \le 16$ | **Unconditional modulo `arXiv:2612.13569`** (Kahlon) | For $8 \le n \le 16$, $\mathrm{VO}_n(\tau)$ is trivially YES ($O(1)$) for $\tau \ge \Delta_n$, and YES for all primitive $v \in \mathbb{Z}_{>0}^n$ except permutations of the unique maximizer $v^{(n)}$ (decidable in $O(n\log n)$ operations; exactly $16!$ obstructions at $n=16$) for $\Delta_n - 10^{-6} < \tau < \Delta_n$. Dually, projected integer lattices $\Lambda_v = \pi_{v^\perp}(\mathbb{Z}^n)$ satisfy $\sup_v \mu(\Lambda_v) \ge \sqrt{\Delta_n}$ ($> 1$ for $n = 15, 16$). |
| **Theorem 5** | Linear-Form Zero/Sign Decidability and Uniform Rational-Approximation Walls for Period Spaces | **Conditional on `hexagon:2612.00901`** (Litsey) | $\{1, \pi^2, \theta\}$ is $\mathbb{Q}$-linearly independent for $\theta \in \{L(2, \chi_{-3}), \zeta(3), \psi'(1/5), \dots, \psi'(4/5)\}$, making $\operatorname{sgn}(a + b\pi^2 + c\theta)$ decidable for all $(a,b,c) \in \mathbb{Q}^3$ (and likewise on $\operatorname{span}_{\mathbb{Q}}\{1, \alpha\}$ for $24G \pm 13\pi^2/6$, $G \pm 5\pi^2/48$, $\psi'(a/7) - \pi^2/6$). For every $\kappa > \mu_0$, $|q\alpha - p| \le q^{1-\kappa}$ has only finitely many integer solutions (uniformly in $(u,v) \neq (0,0)$ with $\mu_0 = 16.720$ for $u L(2,\chi_{-3}) + v\pi^2$ and $\mu_0 = 149.965$ for $u\zeta(3) + v\pi^2$). |
| **Theorem 6** | $p$-Adic Parity Convergence, Stabilization-Height Compression, and Rank-$3$ Local Certificates at Double Hasse Roots | **Conditional on `hexagon:2612.00906`** (Pineda Montoya) | Normalized blocks $B_a$ at a double Hasse root converge $p$-adically along each parity to $B_\infty^{(0)}, B_\infty^{(1)} \in \mathbb{Z}_p$ with $|B_a - B_\infty^{(a \bmod 2)}|_p \le p^{-(2a+1)}$ (collapsing to a single limit with rate $p^{-(2a+2)}$ for discriminant-$-7$ CM affine weights $65x+8, 63x+8$, $p > 7$). Any polynomial congruence $F(B_A) \equiv 0 \pmod{p^k}$ stabilizes at height $A_0(k) = \lceil (k-1)/2 \rceil$ (resp. $\lceil (k-2)/2 \rceil$) with period $\le 2$ (resp. $1$), compressing naive $O(p^A)$ sums to height $O(k/2)$; at inert primes, $3$ initial moments certify all polynomial moments at branch precision (and $p^3$ at height $1$). |

---

## 1. Preliminaries and Imported Statements

We record the exact statements imported from the four primary sources and standing results.

1. **Cléry–van der Geer (`arXiv:2612.13191`):** Let $\mathcal{H}_3$ be the moduli space of hyperelliptic curves of genus $3$ ($\dim \mathcal{H}_3 = 5$), and let $M(\mathcal{H}_3) = \bigoplus_{k \ge 0} M_k(\mathcal{H}_3)$ be the graded ring of scalar-valued modular forms on $\mathcal{H}_3$. Cléry and van der Geer determine $M(\mathcal{H}_3)$ explicitly, exhibit $26$ generators, and prove that $M(\mathcal{H}_3)$ is a **Cohen–Macaulay ring**, which in turn can be used to determine the ring $M(\Gamma_3)$ of Siegel modular forms of degree $3$ ($\Gamma_3 = \mathrm{Sp}_6(\mathbb{Z})$, $\dim \mathcal{A}_3 = 6$).
2. **Igusa (1967) and Tsuyumine (1986):** Let $\chi_{18} \in S_{18}(\Gamma_3)$ be the weight-$18$ Siegel cusp form given (up to a nonzero scalar) by the product of the $36$ even theta constants of degree $3$. On the Siegel upper half-space $\mathbb{H}_3$, $\chi_{18}$ vanishes to order $1$ along the hyperelliptic locus (and also vanishes on the reducible locus $\mathcal{A}_{1,2}$). In particular, for a smooth curve $C$ of genus $3$ with Jacobian $J(C)$ (an irreducible principally polarized abelian threefold), $\chi_{18}(J(C)) = 0$ if and only if $C$ is hyperelliptic. Moreover, the kernel of the restriction homomorphism $\mathrm{res} \colon M(\Gamma_3) \to M(\mathcal{H}_3)$ is the principal ideal $(\chi_{18})$.
3. **Kahlon (`arXiv:2612.13569`):** For $n \ge 1$ and $v = (v_1, \dots, v_n) \in \mathbb{Z}_{>0}^n$, define
   $$\Phi(v) := \min_{t \in \mathbb{R}} \sum_{i=1}^n \|t v_i - 1/2\|^2, \qquad \Delta_n := \sup_{v \in \mathbb{Z}_{>0}^n} \Phi(v),$$
   where $\|x\| := \min_{m \in \mathbb{Z}} |x - m|$. For every dimension $n \in \{8, 9, \dots, 16\}$, Kahlon determines $\Delta_n$ exactly and proves uniqueness of the primitive attaining direction $v^{(n)} \in \mathbb{Z}_{>0}^n$ up to coordinate permutation, with an explicit isolation gap of $10^{-6}$ (i.e., $\Phi(v) \le \Delta_n - 10^{-6}$ for every primitive $v \in \mathbb{Z}_{>0}^n$ that is not a permutation of $v^{(n)}$). In particular, Kahlon independently recovers the values for $n = 8, 9, 10$ with uniqueness, proves
   $$\Delta_{11} = \frac{83}{119}, \quad \Delta_{12} = \frac{109}{141}, \quad \Delta_{13} = \frac{205}{241}, \quad \Delta_{14} = \frac{7589}{8180}, \quad \Delta_{15} = \frac{343}{338},$$
   and (adjoining the published Korkine–Zolotarev inequalities of Pendavingh and van Zwam) proves
   $$\Delta_{16} = \frac{1007}{924},$$
   uniquely attained by permutations of $v^{(16)} = (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23)$, via exact rational Farkas certificates and a modular prime-divisibility and binary-lifting sieve.
4. **Litsey (`hexagon:2612.00901` — unaudited, conditional):** Proves that $1, \pi^2, \psi'(a/5)$ are linearly independent over $\mathbb{Q}$ for $a = 1, 2, 3, 4$; that $24G \pm 13\pi^2/6 \notin \mathbb{Q}$ ($G$ Catalan's constant); and the irrationality-exponent upper bounds $\mu(L(2, \chi_{-3})) \le 12.839$, $\mu(L(2, \chi_{-3}) \pm \pi^2/9) \le 8.649$, $\mu(u L(2, \chi_{-3}) + v \pi^2) \le 16.720$ for all $(u, v) \in \mathbb{Q}^2 \setminus \{(0,0)\}$, $\mu(G \pm 5\pi^2/48) \le 18.856$, $\mu(\psi'(a/5) - \pi^2/6) \le 15.607$ ($1 \le a \le 4$), $\mu(\psi'(a/7) - \pi^2/6) \le 43.937$ ($1 \le a \le 6$), and $\mu(u \zeta(3) + v \pi^2) \le 149.965$ for all $(u, v) \in \mathbb{Q}^2 \setminus \{(0,0)\}$.
5. **Pineda Montoya (`hexagon:2612.00906` — unaudited, conditional):** Constructs a stationary digit operator for balanced factorial ratios in the four elliptic hypergeometric signatures. At a double Hasse root (where the first truncation vanishes), the normalized operator is conjugate over $\mathbb{Z}_p$ to the direct sum of a rank-$3$ involution and the contraction $Q(x) \mapsto p^2 Q(px)$, yielding two-step block congruences modulo $p^{2a+1}$ (and $p^{2a+2}$ for affine weights) at every height $a \ge 1$ and every offset. For two parameters of discriminant $-7$, the affine weights $65x + 8$ and $63x + 8$ satisfy a one-step block congruence modulo $p^{2a+2}$ at every height $a$ and offset for all primes $p > 7$ (and $p = 5$ in the quartic family). At inert primes, height-$1$ precision reaches $p^3$ (improving $p^2$), and three initial moments determine every polynomial moment at branch precision via an auxiliary central binomial Frobenius coefficient.

---

## 2. Genus-3 Moduli Stratification and Siegel Modular Complexity (Theorems 1–2)

### Theorem 1 (Genus-$3$ Moduli Stratification and $\chi_{18}$ Decidability Dichotomy — Unconditional)

Let $K$ be a number field, and let $\mathcal{M}_{3,1}(K)$ denote the set of isomorphism classes of pointed smooth projective geometrically integral curves $(C, P_0)$ of genus $3$ over $K$ (given by an effective projective presentation). Partition $\mathcal{M}_{3,1}(K) = \mathcal{H}_{3,1}(K) \sqcup \mathcal{M}_{3,1}^{\mathrm{nh}}(K)$ into the hyperelliptic divisor and the open non-hyperelliptic stratum.

1. **(Effective Algebraic and Modular Stratum Certificate)** Membership in $\mathcal{H}_{3,1}(K)$ versus $\mathcal{M}_{3,1}^{\mathrm{nh}}(K)$ is unconditionally decidable: computing a $K$-basis $\omega_0, \omega_1, \omega_2$ of $H^0(C, \Omega^1_C)$ gives the canonical morphism $\phi_{|K_C|} \colon C \to \mathbb{P}^2_K$, and
   $$(C, P_0) \in \mathcal{H}_{3,1}(K) \;\Longleftrightarrow\; \ker\!\left(\operatorname{Sym}^2 H^0(C, \Omega^1_C) \to H^0(C, (\Omega^1_C)^{\otimes 2})\right) \neq 0 \;\Longleftrightarrow\; \chi_{18}(J(C)) = 0.$$
   When this kernel is nonzero, it is $1$-dimensional and defines a smooth conic $Q \subset \mathbb{P}^2_K$ containing $\phi_{|K_C|}(P_0) \in Q(K)$, yielding an effective $K$-isomorphism $Q \cong \mathbb{P}^1_K$ and an explicit degree-$2$ cover $C \to \mathbb{P}^1_K$. When the kernel is zero, $\phi_{|K_C|}$ embeds $C$ as a smooth plane quartic in $\mathbb{P}^2_K$.
2. **(Sharp Degree-$2$ Decidability Dichotomy across $\chi_{18} = 0$)** Consider the degree-$2$ finiteness problem $\mathrm{INF}_{3,2}(K) := \{(C, P_0) \in \mathcal{M}_{3,1}(K) : |C(\le 2; K)| = \infty\}$:
   - On the **hyperelliptic divisor** $\mathcal{H}_{3,1}(K) = \{\chi_{18}(J(C)) = 0\}$, every curve satisfies $|C(\le 2; K)| = \infty$ identically; hence $\mathrm{INF}_{3,2}(K) \cap \mathcal{H}_{3,1}(K)$ is decidable in $O(1)$ time (Turing degree $\mathbf{0}$).
   - On the **non-hyperelliptic complement** $\mathcal{M}_{3,1}^{\mathrm{nh}}(K) = \{\chi_{18}(J(C)) \neq 0\}$, $\mathrm{INF}_{3,2}(K) \cap \mathcal{M}_{3,1}^{\mathrm{nh}}(K)$ is unconditionally **Turing-equivalent to the elliptic positive-rank oracle $\mathrm{G1}_K$** (with a many-one reduction $\mathrm{G1}_K \le_m \mathrm{INF}_{3,2}(K) \cap \mathcal{M}_{3,1}^{\mathrm{nh}}(K)$).

**Proof.**
1. By Riemann–Roch for a smooth projective curve $C$ of genus $g = 3$, $\dim_K H^0(C, \Omega^1_C) = 3$ and $\dim_K H^0(C, (\Omega^1_C)^{\otimes 2}) = 3g - 3 = 6$, while $\dim_K \operatorname{Sym}^2 H^0(C, \Omega^1_C) = \binom{3+1}{2} = 6$. By Max Noether's theorem on the canonical ring of a smooth curve of genus $g \ge 3$, the multiplication map $\mu_2 \colon \operatorname{Sym}^2 H^0(C, \Omega^1_C) \to H^0(C, (\Omega^1_C)^{\otimes 2})$ is surjective (hence an isomorphism, as both spaces have dimension $6$) if and only if $C$ is non-hyperelliptic; in that case $\phi_{|K_C|}$ is a closed embedding onto a smooth plane quartic. If $C$ is hyperelliptic, $\phi_{|K_C|}$ factors as the degree-$2$ hyperelliptic cover $C \to Q \subset \mathbb{P}^2_K$ onto a smooth conic $Q$, so $\ker(\mu_2)$ is the $1$-dimensional space spanned by the defining quadratic form of $Q$. Since $H^0(C, \Omega^1_C)$, $H^0(C, (\Omega^1_C)^{\otimes 2})$, and the $6 \times 6$ linear map $\mu_2$ are effectively computable over $K$ from any projective presentation of $C$, checking $\det(\mu_2) = 0$ decides $C \in \mathcal{H}_3$ unconditionally. The equivalence with $\chi_{18}(J(C)) = 0$ on the Torelli image $j(\mathcal{M}_3) \subset \mathcal{A}_3$ is Igusa's theorem (1967), since $J(C)$ is an irreducible principally polarized abelian threefold. Finally, if $C \in \mathcal{H}_{3,1}(K)$, then $\phi_{|K_C|}(P_0) \in Q(K)$ gives a $K$-rational point on the smooth conic $Q$, so stereographic projection from $\phi_{|K_C|}(P_0)$ produces an explicit $K$-isomorphism $Q \xrightarrow{\sim} \mathbb{P}^1_K$ and a degree-$2$ $K$-morphism $\pi \colon C \to \mathbb{P}^1_K$.
2. On $\mathcal{H}_{3,1}(K)$, the degree-$2$ $K$-morphism $\pi \colon C \to \mathbb{P}^1_K$ from Part (1) maps $C(\le 2; K)$ surjectively onto $\mathbb{P}^1(K)$ (every $t \in \mathbb{P}^1(K)$ has fiber $\pi^{-1}(t)$ consisting of either one closed point of degree $2$ or one or two $K$-rational points). Since $\mathbb{P}^1(K)$ is infinite, $|C(\le 2; K)| = \infty$ for every $(C, P_0) \in \mathcal{H}_{3,1}(K)$. On $\mathcal{M}_{3,1}^{\mathrm{nh}}(K)$, the Turing equivalence $\mathrm{INF}_{3,2}(K) \cap \mathcal{M}_{3,1}^{\mathrm{nh}}(K) \equiv_T \mathrm{G1}_K$ (with $\mathrm{G1}_K \le_m \mathrm{INF}_{3,2}(K) \cap \mathcal{M}_{3,1}^{\mathrm{nh}}(K)$) is `ExistentialRankAndIsolatedPointsManinCrossover`, Theorem 4(2). $\square$

---

### Theorem 2 (Cohen–Macaulay Projective Complexity of $\overline{\mathcal{H}}_3^{\mathrm{Sat}}$ and Hilbert-Series Transfer to $\mathcal{A}_3^{\mathrm{Sat}}$ — Unconditional modulo `arXiv:2612.13191`)

Let $M(\mathcal{H}_3) = \bigoplus_{k \ge 0} M_k(\mathcal{H}_3)$ be the graded ring of scalar-valued modular forms on $\mathcal{H}_3$ with the $26$ homogeneous generators $g_1, \dots, g_{26}$ of weights $w_1, \dots, w_{26}$ constructed by Cléry–van der Geer (`arXiv:2612.13191`), and let $M(\Gamma_3) = \bigoplus_{k \ge 0} M_k(\Gamma_3)$ be the graded ring of Siegel modular forms of degree $3$.

1. **(Weighted Projective Embedding and Constant-Fiber-Length Finite Flat Cover)**
   - The Satake compactification $\overline{\mathcal{H}}_3^{\mathrm{Sat}} = \operatorname{Proj} M(\mathcal{H}_3)$ embeds as a closed $5$-dimensional subvariety of the $25$-dimensional weighted projective space $\mathbb{P}(w_1, \dots, w_{26})$ (and via the $W$-th Veronese map, $W = \operatorname{lcm}(w_1, \dots, w_{26})$, into an ordinary projective space $\mathbb{P}^N$ of fixed dimension).
   - Because $M(\mathcal{H}_3)$ is Cohen–Macaulay of Krull dimension $\dim \mathcal{H}_3 + 1 = 6$, for any homogeneous system of parameters $f_1, \dots, f_6 \in M(\mathcal{H}_3)$ of weights $d_1, \dots, d_6$, $M(\mathcal{H}_3)$ is a **free graded module of finite rank $r$** over the polynomial subring $S := \mathbb{C}[f_1, \dots, f_6]$, inducing a **finite flat** morphism
     $$\pi \colon \overline{\mathcal{H}}_3^{\mathrm{Sat}} \longrightarrow \mathbb{P}(d_1, \dots, d_6)$$
     whose scheme-theoretic fibers all have constant length $r$ (with no embedded components and no jumping fiber dimension).
2. **(Exact Hilbert-Series Transfer to $M(\Gamma_3)$ and Degree-$3$ Growth Bound)**
   Let $I_{\mathrm{res}} := \operatorname{im}\bigl(\mathrm{res} \colon M(\Gamma_3) \to M(\mathcal{H}_3)\bigr) \subseteq M(\mathcal{H}_3)$ be the image of restriction. Then the sequence of graded $M(\Gamma_3)$-modules
   $$0 \longrightarrow M(\Gamma_3)[-18] \xrightarrow{\;\cdot\,\chi_{18}\;} M(\Gamma_3) \xrightarrow{\;\mathrm{res}\;} I_{\mathrm{res}} \longrightarrow 0$$
   is exact, whence the Poincaré–Hilbert series satisfy
   $$H_{M(\Gamma_3)}(t) = \frac{H_{I_{\mathrm{res}}}(t)}{1 - t^{18}}, \qquad \dim_{\mathbb{C}} M_k(\Gamma_3) = \sum_{j=0}^{\lfloor k/18 \rfloor} \dim_{\mathbb{C}} (I_{\mathrm{res}})_{k - 18j} \;\le\; \sum_{j=0}^{\lfloor k/18 \rfloor} \dim_{\mathbb{C}} M_{k - 18j}(\mathcal{H}_3)$$
   for every weight $k \ge 0$. In particular, the dimension growth and generator-degree complexity of $\mathcal{A}_3^{\mathrm{Sat}} = \operatorname{Proj} M(\Gamma_3)$ are controlled by the $26$-generator Cohen–Macaulay ring $M(\mathcal{H}_3)$ together with the single weight-$18$ hyperelliptic divisor $\chi_{18} = 0$.
3. **(Moduli-Varying $\Sigma^0_1$-Completeness vs. Fiber Collapse)**
   In contrast to the $303$-equation universal $(3,3)$-polarized abelian-surface family in $\mathbb{P}^8$ (`KroneckerWeberFunctionFieldsAndAbelianSurfaceManinCrossover`, Theorem 3) and the fiberwise collapse of $\mathrm{INF}_{3,2}(K)$ on $\mathcal{H}_{3,1}(K)$ (Theorem 1(2)), the Cohen–Macaulay regularity of $\overline{\mathcal{H}}_3^{\mathrm{Sat}}$ does **not** tame parameter-varying Diophantine solvability: for any c.e. subset $D \subseteq \mathbb{Q}^n$, there is an explicit projective family of genus-$3$ hyperelliptic curves (equivalently, rational sections over $\overline{\mathcal{H}}_3^{\mathrm{Sat}} \times \mathbb{A}^n$) whose fiberwise $K$-rational point existence over $\mathbb{Q}$ is $\Sigma^0_1$-complete.

**Proof.**
1. By `arXiv:2612.13191`, $M(\mathcal{H}_3) = \mathbb{C}[g_1, \dots, g_{26}] / \mathfrak{a}$ is generated by $26$ homogeneous elements of positive weights $w_1, \dots, w_{26}$, giving a graded surjection $\mathbb{C}[X_1, \dots, X_{26}] \twoheadrightarrow M(\mathcal{H}_3)$ ($\deg X_i = w_i$) and hence a closed immersion $\operatorname{Proj} M(\mathcal{H}_3) \hookrightarrow \mathbb{P}(w_1, \dots, w_{26})$. Since $\mathcal{H}_3$ is irreducible of dimension $2g - 1 = 5$, $\dim M(\mathcal{H}_3) = 6$. By Noether normalization for positively graded $\mathbb{C}$-algebras, there exists a homogeneous system of parameters $f_1, \dots, f_6 \in M(\mathcal{H}_3)$ such that $M(\mathcal{H}_3)$ is a finitely generated module over $S = \mathbb{C}[f_1, \dots, f_6]$. Because `arXiv:2612.13191` proves that $M(\mathcal{H}_3)$ is Cohen–Macaulay, the Auslander–Buchsbaum / Miracle Flatness characterization for graded modules over polynomial rings implies that $M(\mathcal{H}_3)$ is a **free** graded $S$-module of finite rank $r \ge 1$. Taking $\operatorname{Proj}$ yields the finite flat morphism $\pi \colon \overline{\mathcal{H}}_3^{\mathrm{Sat}} \to \mathbb{P}(d_1, \dots, d_6)$ of constant fiber length $r$.
2. Because $M(\Gamma_3)$ is an integral domain and $\chi_{18} \neq 0$, multiplication by $\chi_{18}$ is injective of degree $+18$. By Igusa (1967) and Tsuyumine (1986), $\ker(\mathrm{res} \colon M(\Gamma_3) \to M(\mathcal{H}_3)) = (\chi_{18})$, giving the stated short exact sequence of graded vector spaces. Taking dimensions in weight $k$ gives $\dim M_k(\Gamma_3) - \dim M_{k-18}(\Gamma_3) = \dim (I_{\mathrm{res}})_k$, i.e., $(1 - t^{18}) H_{M(\Gamma_3)}(t) = H_{I_{\mathrm{res}}}(t)$. Expanding $(1 - t^{18})^{-1} = \sum_{j \ge 0} t^{18j}$ and using $(I_{\mathrm{res}})_m \subseteq M_m(\mathcal{H}_3)$ yields the exact identity and upper bound.
3. By Bhargava–Burungale (`arXiv:2611.16130`), any c.e. $D \subseteq \mathbb{Q}^n$ is Diophantine in $\mathbb{Q}$, and by `ExistentialRankAndIsolatedPointsManinCrossover` Theorem 1, $D$ is defined by $V_{\mathbf{x}}(\mathbb{Q}) \neq \emptyset$ for a projective hypersurface family $V_{\mathbf{x}} \subset \mathbb{P}^{N_{\mathrm{proj}}}_{\mathbb{Q}}$. Taking the product family $\mathcal{C}_{\mathbf{x}} := H_0 \times V_{\mathbf{x}}$ with any fixed smooth genus-$3$ hyperelliptic curve $H_0/\mathbb{Q}$ with $H_0(\mathbb{Q}) \neq \emptyset$ (e.g. $y^2 = x^7 + 1$, having $(0,1) \in H_0(\mathbb{Q})$), or varying the branch locus of $H_t \colon y^2 = (x^7 - 1) + t(x - 1)$ along a rational curve in $\mathcal{H}_3$ fibred over $V_{\mathbf{x}}$, gives $\mathcal{C}_{\mathbf{x}}(\mathbb{Q}) \neq \emptyset \iff V_{\mathbf{x}}(\mathbb{Q}) \neq \emptyset \iff \mathbf{x} \in D$, realizing every $\Sigma^0_1$-complete set. $\square$

---

## 3. View-Obstruction Finite-Box Certificates and Complexity Walls in Dimensions 8–16 (Theorems 3–4)

### Theorem 3 (Positive Odd Finite-Box Certificate and Exact Unit-Ball Phase Transition at $n = 15$ — Unconditional modulo `arXiv:2612.13569`)

For $n \ge 1$ and $v = (v_1, \dots, v_n) \in \mathbb{Z}_{>0}^n$, define the inhomogeneous quadratic-defect form on odd integer vectors $y = (y_1, \dots, y_n) \in (2\mathbb{Z} + 1)^n$ by
$$Q_v(y) := \sum_{1 \le i < j \le n} (v_i y_j - v_j y_i)^2.$$
1. **(Exact Diophantine Equivalence and Positive Odd Finite-Box Certificate)** For every $v \in \mathbb{Z}_{>0}^n$,
   $$\Phi(v) = \min_{t \in \mathbb{R}} \sum_{i=1}^n \|t v_i - 1/2\|^2 = \min_{y \in (2\mathbb{Z}+1)^n} \frac{Q_v(y)}{4 \|v\|_2^2} = \min_{y \in \mathcal{B}_{\mathrm{odd}}(v)} \frac{Q_v(y)}{4 \|v\|_2^2},$$
   where $\mathcal{B}_{\mathrm{odd}}(v)$ is the explicit finite positive odd box
   $$\mathcal{B}_{\mathrm{odd}}(v) := \prod_{i=1}^n \bigl([1, v_i] \cap (2\mathbb{Z} + 1)\bigr) = \prod_{i=1}^n \{1, 3, \dots, 2\lceil v_i/2 \rceil - 1\}.$$
2. **(Monotonicity of $\Delta_n$)** For every $n \ge 1$, $\Delta_{n+1} \ge \Delta_n$.
3. **(Exact Unit-Ball Phase Transition at $n = 15$)** The dimension $n = 15$ is the exact critical threshold for unit-radius Euclidean view obstruction:
   $$\Delta_n < 1 \;\Longleftrightarrow\; 1 \le n \le 14, \qquad \Delta_n > 1 \;\Longleftrightarrow\; n \ge 15.$$
   Equivalently, the inhomogeneous quadratic-defect Diophantine inequality
   $$Q_v(y) \;\le\; 4 \|v\|_2^2, \qquad y \in (2\mathbb{Z} + 1)^n,$$
   is universally solvable over all $v \in \mathbb{Z}_{>0}^n$ (always with a witness in $\mathcal{B}_{\mathrm{odd}}(v)$) **if and only if $n \le 14$**.

**Proof.**
1. By definition of $\|x\| = \min_{m \in \mathbb{Z}} |x - m|$, writing $y_i = 2m_i + 1 \in 2\mathbb{Z} + 1$ gives
   $$\Phi(v) = \min_{t \in \mathbb{R}} \min_{y \in (2\mathbb{Z}+1)^n} \sum_{i=1}^n \left(t v_i - \frac{y_i}{2}\right)^2 = \min_{y \in (2\mathbb{Z}+1)^n} \min_{t \in \mathbb{R}} \frac{1}{4} \|2 t v - y\|_2^2.$$
   For fixed $y \in (2\mathbb{Z}+1)^n$, the inner minimum over $t \in \mathbb{R}$ is attained at $2t = \langle y, v \rangle / \|v\|_2^2$ and equals
   $$\frac{1}{4} \left(\|y\|_2^2 - \frac{\langle y, v \rangle^2}{\|v\|_2^2}\right) = \frac{1}{4 \|v\|_2^2} \sum_{1 \le i < j \le n} (v_i y_j - v_j y_i)^2 = \frac{Q_v(y)}{4 \|v\|_2^2}$$
   by Lagrange's identity.

   To restrict $y$ to $\mathcal{B}_{\mathrm{odd}}(v)$, observe that the function $f_v(t) := \sum_{i=1}^n \|t v_i - 1/2\|^2$ is $1$-periodic (since $v_i \in \mathbb{Z}$) and satisfies the reflection symmetry $f_v(1 - t) = f_v(t)$: indeed, for each $i$,
   $$(1 - t) v_i - \frac{1}{2} = v_i - \left(t v_i + \frac{1}{2}\right) \equiv -\left(t v_i - \frac{1}{2}\right) \pmod{\mathbb{Z}},$$
   so $\|(1-t)v_i - 1/2\| = \|t v_i - 1/2\|$. Because $f_v$ is continuous, it attains its global minimum at some $t^* \in [0, 1/2]$. For each $i \in \{1, \dots, n\}$, we have $x_i := t^* v_i \in [0, v_i/2]$. Let $y_i \in 2\mathbb{Z} + 1$ minimize $|x_i - y_i/2|$:
   - Since $x_i \ge 0$, we have $|x_i - 1/2| \le |x_i - y_i/2|$ for every $y_i \le -1$, so we may choose $y_i \ge 1$.
   - If $v_i$ is odd, then $v_i/2$ is a half-integer, so the nearest half-integer to $x_i \in [0, v_i/2]$ satisfies $y_i/2 \le v_i/2$, i.e. $y_i \le v_i = 2\lceil v_i/2 \rceil - 1$.
   - If $v_i$ is even, then $v_i/2$ is an integer; for $x_i \in [0, v_i/2)$ we have $|x_i - (v_i - 1)/2| < |x_i - (v_i + 1)/2|$, and at $x_i = v_i/2$ both $(v_i - 1)/2$ and $(v_i + 1)/2$ achieve distance $1/2$. Hence we may always choose $y_i \le v_i - 1 = 2\lceil v_i/2 \rceil - 1$.

   Thus $y = (y_1, \dots, y_n) \in \mathcal{B}_{\mathrm{odd}}(v)$ satisfies
   $$\Phi(v) = f_v(t^*) = \sum_{i=1}^n \left(t^* v_i - \frac{y_i}{2}\right)^2 \ge \min_{t \in \mathbb{R}} \sum_{i=1}^n \left(t v_i - \frac{y_i}{2}\right)^2 = \frac{Q_v(y)}{4\|v\|_2^2} \ge \Phi(v),$$
   proving equality.
2. Given any $v = (v_1, \dots, v_n) \in \mathbb{Z}_{>0}^n$, define $\tilde{v} := (v_1, \dots, v_n, v_n) \in \mathbb{Z}_{>0}^{n+1}$. For every $t \in \mathbb{R}$,
   $$\sum_{i=1}^{n+1} \|t \tilde{v}_i - 1/2\|^2 = \sum_{i=1}^n \|t v_i - 1/2\|^2 + \|t v_n - 1/2\|^2 \ge \sum_{i=1}^n \|t v_i - 1/2\|^2.$$
   Taking $\min_{t \in \mathbb{R}}$ yields $\Phi(\tilde{v}) \ge \Phi(v)$, and taking $\sup_{v \in \mathbb{Z}_{>0}^n}$ gives $\Delta_{n+1} \ge \Delta_n$.
3. By Kahlon (`arXiv:2612.13569`),
   $$\Delta_{14} = \frac{7589}{8180} < 1 < \frac{343}{338} = \Delta_{15}.$$
   By Part (2), $\Delta_n \le \Delta_{14} < 1$ for all $1 \le n \le 14$, and $\Delta_n \ge \Delta_{15} > 1$ for all $n \ge 15$. By Part (1), $Q_v(y) \le 4\|v\|_2^2$ has a solution $y \in (2\mathbb{Z}+1)^n$ for every $v \in \mathbb{Z}_{>0}^n$ if and only if $\Phi(v) \le 1$ for all $v \in \mathbb{Z}_{>0}^n$, i.e. $\Delta_n \le 1$, which holds if and only if $n \le 14$. $\square$

---

### Theorem 4 (Three-Regime Complexity Transition and Covering-Radius Bounds in Dimensions $8 \le n \le 16$ — Unconditional modulo `arXiv:2612.13569`)

For $n \ge 1$ and a rational threshold $\tau > 0$, let $\mathrm{VO}_n(\tau)$ be the decision problem: given a primitive vector $v \in \mathbb{Z}_{>0}^n$, decide whether there exists $y \in (2\mathbb{Z} + 1)^n$ such that $Q_v(y) \le 4 \tau \|v\|_2^2$ (equivalently, $\Phi(v) \le \tau$). For each $8 \le n \le 16$, let $\Delta_n \in \mathbb{Q}$ and $v^{(n)} \in \mathbb{Z}_{>0}^n$ be Kahlon's exact view-obstruction constant and unique (up to permutation) primitive maximizer (`arXiv:2612.13569`).

1. **(Universal Solvability Regime, $\tau \ge \Delta_n$)** $\mathrm{VO}_n(\tau)$ is trivially YES for every primitive $v \in \mathbb{Z}_{>0}^n$ (decidable in $O(1)$ time), and a witness $y$ always exists in $\mathcal{B}_{\mathrm{odd}}(v)$.
2. **(Isolated-Obstruction Regime, $\Delta_n - 10^{-6} < \tau < \Delta_n$)** For every $8 \le n \le 16$ and every rational $\tau \in (\Delta_n - 10^{-6}, \Delta_n)$, $\mathrm{VO}_n(\tau)$ is YES for every primitive $v \in \mathbb{Z}_{>0}^n$ **except** the coordinate permutations of $v^{(n)}$. Consequently, $\mathrm{VO}_n(\tau)$ is decidable in $O(n \log n)$ comparisons (sort $v$ and test equality with $v^{(n)}$). In dimension $n = 16$, where $\Delta_{16} = 1007/924$ and $v^{(16)} = (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23)$ has $16$ pairwise distinct entries, the obstruction set of $\mathrm{VO}_{16}(\tau)$ has cardinality **exactly $16! = 20{,}922{,}789{,}888{,}000$**.
3. **(Dual Projected-Lattice Covering-Radius Lower Bounds)** For any primitive $v \in \mathbb{Z}_{>0}^n$, let $\Lambda_v := \pi_{v^\perp}(\mathbb{Z}^n) \subset v^\perp \cong \mathbb{R}^{n-1}$ be the orthogonal projection of $\mathbb{Z}^n$ onto $v^\perp$ (a lattice of rank $n - 1$ and covolume $\det(\Lambda_v) = \|v\|_2^{-1}$), and let $\mu(\Lambda_v) := \max_{x \in v^\perp} \operatorname{dist}_2(x, \Lambda_v)$ be its Euclidean covering radius. Then
   $$\sup_{v \in \mathbb{Z}_{>0}^n \text{ prim.}} \mu(\Lambda_v) \;\ge\; \sqrt{\Delta_n} \qquad \text{for all } n \ge 1,$$
   and in particular $\sup_v \mu(\Lambda_v) \ge \sqrt{343/338} > 1$ at $n = 15$ and $\sup_v \mu(\Lambda_v) \ge \sqrt{1007/924} > 1$ at $n = 16$ (attained at $\Lambda_{v^{(16)}}$ of covolume $\|v^{(16)}\|_2^{-1} = 1/\sqrt{2079} = 1/(3\sqrt{231})$).

**Proof.**
1. Immediate from $\Phi(v) \le \Delta_n \le \tau$ and Theorem 3(1).
2. By Kahlon (`arXiv:2612.13569`), for every $8 \le n \le 16$, $\Phi(v^{(n)}) = \Delta_n > \tau$, while every primitive $v \in \mathbb{Z}_{>0}^n$ that is not a coordinate permutation of $v^{(n)}$ satisfies $\Phi(v) \le \Delta_n - 10^{-6} < \tau$. Hence $v$ is a NO-instance of $\mathrm{VO}_n(\tau)$ if and only if the sorted tuple of $v$ equals the sorted tuple of $v^{(n)}$, which is tested in $O(n \log n)$ comparisons. For $n = 16$, the $16$ coordinates of $v^{(16)} = (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23)$ are pairwise distinct, so its $S_{16}$-orbit has cardinality exactly $16!$.
3. Because $\mathbb{Z}^n$ has covolume $1$ and the primitive sublattice $\mathbb{Z} v \subset \mathbb{Z}^n$ has covolume $\|v\|_2$, the projected lattice $\Lambda_v = \pi_{v^\perp}(\mathbb{Z}^n)$ has covolume $\det(\Lambda_v) = 1 / \|v\|_2$. For $c := \frac{1}{2}\mathbf{1} = (1/2, \dots, 1/2) \in \mathbb{R}^n$, the distance from $\pi_{v^\perp}(c) \in v^\perp$ to $\Lambda_v$ is
   $$\operatorname{dist}_2\bigl(\pi_{v^\perp}(c), \Lambda_v\bigr) = \min_{m \in \mathbb{Z}^n} \|\pi_{v^\perp}(c - m)\|_2 = \min_{m \in \mathbb{Z}^n} \min_{t \in \mathbb{R}} \|t v - (m - c)\|_2 = \sqrt{\Phi(v)}.$$
   By definition of the covering radius, $\mu(\Lambda_v) \ge \operatorname{dist}_2(\pi_{v^\perp}(c), \Lambda_v) = \sqrt{\Phi(v)}$. Taking the supremum over primitive $v \in \mathbb{Z}_{>0}^n$ yields $\sup_v \mu(\Lambda_v) \ge \sqrt{\Delta_n}$. For $n = 16$,
   $$\|v^{(16)}\|_2^2 = \sum_{k=1}^{11} k^2 + 13^2 + 15^2 + 17^2 + 19^2 + 23^2 = 506 + 169 + 225 + 289 + 361 + 529 = 2079 = 9 \cdot 231,$$
   so $\det(\Lambda_{v^{(16)}}) = 1/(3\sqrt{231})$. $\square$

**Remark (Contrast with Manin $\mathrm{BLIN}$ / Finite-Box Complexity Walls):** For fixed $n \in \{8, \dots, 16\}$ and $\tau > \Delta_n - 10^{-6}$, Kahlon's Farkas certificates and modular sieve collapse $\mathrm{VO}_n(\tau)$ into $O(1)$ or $O(n \log n)$ time. By contrast, when $n$ varies as part of the input, deciding $\min_{m \in \mathbb{Z}^n} \|\pi_{v^\perp}(c - m)\|_2 \le \sqrt{\tau}$ is an inhomogeneous closest-vector problem in projected lattices, illustrating the sharp fixed-dimension vs. variable-dimension complexity wall in linear-form / finite-box Diophantine systems.

---

## 4. Conditional Crossover Theorems (`hexagon:2612.00901` and `hexagon:2612.00906`)

### Theorem 5 (Linear-Form Zero/Sign Decidability and Uniform Rational-Approximation Walls for Period Spaces — Conditional on `hexagon:2612.00901`)

**Conditional on `hexagon:2612.00901` (Litsey).**

1. **($\mathbb{Q}$-Linear Independence and Exact Sign/Zero Decidability)**
   - For every $\theta \in \{L(2, \chi_{-3}),\; \zeta(3),\; \psi'(1/5),\; \psi'(2/5),\; \psi'(3/5),\; \psi'(4/5)\}$, the triple $\{1, \pi^2, \theta\}$ is linearly independent over $\mathbb{Q}$. Consequently, the three-variable linear-form zero and sign problem
     $$\text{Given } (a, b, c) \in \mathbb{Q}^3, \quad \text{compute } \operatorname{sgn}(a + b \pi^2 + c \theta) \in \{-1, 0, +1\}$$
     is **decidable**.
   - Likewise, for every $\alpha \in \{24G \pm 13\pi^2/6,\; G \pm 5\pi^2/48,\; \psi'(a/7) - \pi^2/6 \;(1 \le a \le 6)\}$, the pair $\{1, \alpha\}$ is linearly independent over $\mathbb{Q}$, so the two-variable linear-form sign problem $\operatorname{sgn}(a + b\alpha)$ ($(a, b) \in \mathbb{Q}^2$) is **decidable**.
2. **(Uniform Super-Threshold Rational-Approximation Finiteness Walls)**
   Let $(\alpha, \mu_0)$ be any of the pairs from `hexagon:2612.00901`:
   - $\bigl(L(2, \chi_{-3}),\; 12.839\bigr)$, $\bigl(L(2, \chi_{-3}) \pm \pi^2/9,\; 8.649\bigr)$,
   - $\bigl(u L(2, \chi_{-3}) + v \pi^2,\; 16.720\bigr)$ for any $(u, v) \in \mathbb{Q}^2 \setminus \{(0,0)\}$,
   - $\bigl(G \pm 5\pi^2/48,\; 18.856\bigr)$,
   - $\bigl(\psi'(a/5) - \pi^2/6,\; 15.607\bigr)$ ($1 \le a \le 4$), $\bigl(\psi'(a/7) - \pi^2/6,\; 43.937\bigr)$ ($1 \le a \le 6$),
   - $\bigl(u \zeta(3) + v \pi^2,\; 149.965\bigr)$ for any $(u, v) \in \mathbb{Q}^2 \setminus \{(0,0)\}$.

   Then for every real $\kappa > \mu_0$, the inhomogeneous Diophantine approximation inequality
   $$|q \alpha - p| \;\le\; \frac{1}{q^{\kappa - 1}}, \qquad (p, q) \in \mathbb{Z} \times \mathbb{Z}_{\ge 1},$$
   has only **finitely many solutions** (and for the two parameterized families, the exponent wall $\mu_0 = 16.720$ resp. $\mu_0 = 149.965$ is **uniform** across all nonzero rational directions $(u, v) \in \mathbb{Q}^2 \setminus \{(0,0)\}$). For any integer $\kappa > \mu_0$, whenever an explicit denominator threshold $q_0(\alpha, \kappa)$ is supplied (from the closed-form Löwner-determinant denominators of `hexagon:2612.00901`), the full solution set is effectively computable by testing the finite box $1 \le q < q_0(\alpha, \kappa)$ and $|p - q\alpha| < 1$ via computable-real interval arithmetic.

**Proof.**
1. For $\theta = \psi'(a/5)$ ($1 \le a \le 4$), `hexagon:2612.00901` directly states that $1, \pi^2, \psi'(a/5)$ are linearly independent over $\mathbb{Q}$. For $\theta \in \{L(2, \chi_{-3}), \zeta(3)\}$, suppose $a + b \pi^2 + c \theta = 0$ with $a, b, c \in \mathbb{Q}$ not all zero. If $(b, c) = (0, 0)$ then $a = 0$, a contradiction. If $(b, c) \neq (0, 0)$, then $c \theta + b \pi^2 = -a \in \mathbb{Q}$, contradicting the irrationality-measure theorem of `hexagon:2612.00901`, which proves that $u\theta + v\pi^2$ is irrational (with $\mu(u\theta + v\pi^2) \le 16.720$ resp. $149.965$) for all $(u, v) \in \mathbb{Q}^2 \setminus \{(0,0)\}$. Hence $\{1, \pi^2, \theta\}$ is $\mathbb{Q}$-linearly independent.

   Given $(a, b, c) \in \mathbb{Q}^3$, first test syntactically whether $a = b = c = 0$; if so, output $0$. Otherwise, by $\mathbb{Q}$-linear independence, $\xi := a + b \pi^2 + c \theta \neq 0$. Because $\pi^2$, $L(2, \chi_{-3}) = \sum_{n=1}^\infty \chi_{-3}(n) n^{-2}$, $\zeta(3) = \sum_{n=1}^\infty n^{-3}$, and $\psi'(a/5) = \sum_{n=0}^\infty (n + a/5)^{-2}$ are computable real numbers (with explicit tail bounds), for $k = 1, 2, 3, \dots$ we compute a rational dyadic approximation $\xi_k \in \mathbb{Q}$ with $|\xi - \xi_k| < 2^{-k}$. Because $|\xi| > 0$, there exists $k$ with $|\xi_k| > 2^{-k}$; at the first such $k$, the algorithm halts and outputs $\operatorname{sgn}(\xi_k) = \operatorname{sgn}(\xi)$. The identical argument applies to $\{1, \alpha\}$ for each irrational $\alpha$ in the second list (using the irrationality of $24G \pm 13\pi^2/6$ and the finite irrationality measures of $G \pm 5\pi^2/48$ and $\psi'(a/7) - \pi^2/6$ from `hexagon:2612.00901`, together with the computability of $G$ and $\psi'(a/7)$).
2. By definition of the irrationality exponent $\mu(\alpha) \le \mu_0$, for any $\kappa > \mu_0$ (setting $\varepsilon := \kappa - \mu_0 > 0$), there exist only finitely many pairs $(p, q) \in \mathbb{Z} \times \mathbb{Z}_{\ge 1}$ with $|\alpha - p/q| \le q^{-\kappa}$, i.e., $|q \alpha - p| \le q^{1 - \kappa}$. Given an integer $\kappa > \mu_0$ and an explicit threshold $q_0 = q_0(\alpha, \kappa)$ such that $|\alpha - p/q| > q^{-\kappa}$ for all $q \ge q_0$, every solution satisfies $1 \le q < q_0$ and $|p - q\alpha| \le q^{1-\kappa} \le 1$, leaving at most $2$ candidate integers $p$ per $q$. Since $\alpha$ is irrational and $q^{1-\kappa} \in \mathbb{Q}$ for integer $\kappa$, we have $|q\alpha - p| \neq q^{1-\kappa}$ for every $(p, q)$, so computable-real interval refinement halts on every candidate pair $(p, q)$ and outputs the exact finite solution set. $\square$

---

### Theorem 6 ($p$-Adic Parity Convergence, Stabilization-Height Compression, and Rank-$3$ Local Certificates at Double Hasse Roots — Conditional on `hexagon:2612.00906`)

**Conditional on `hexagon:2612.00906` (Pineda Montoya).**

Let $p$ be an odd prime and let $\{B_a\}_{a \ge 1}$ be the sequence of normalized factorial-ratio blocks at a double Hasse root in one of the four elliptic hypergeometric signatures of `hexagon:2612.00906` (for a fixed offset and weight).

1. **($p$-Adic Parity Convergence and CM One-Step Collapse)**
   - For every height $a \ge 1$ and every $m \ge 0$,
     $$B_{a + 2m} \equiv B_a \pmod{p^{2a + 1}}$$
     (and modulo $p^{2a + 2}$ for affine weights). Consequently, the two parity subsequences $\{B_{2m}\}_{m \ge 1}$ and $\{B_{2m-1}\}_{m \ge 1}$ are Cauchy in $\mathbb{Z}_p$ and converge to $p$-adic limits $B_\infty^{(0)}, B_\infty^{(1)} \in \mathbb{Z}_p$ satisfying
     $$\left|B_a - B_\infty^{(a \bmod 2)}\right|_p \;\le\; p^{-(2a + 1)} \qquad (\text{resp. } p^{-(2a+2)} \text{ for affine weights}).$$
   - For the two discriminant-$-7$ complex multiplication parameters (affine weights $65x + 8$ and $63x + 8$) and every prime $p > 7$ (and also $p = 5$ in the quartic family), the one-step congruence $B_{a+1} \equiv B_a \pmod{p^{2a+2}}$ implies $B_\infty^{(0)} = B_\infty^{(1)} =: B_\infty \in \mathbb{Z}_p$ with $|B_a - B_\infty|_p \le p^{-(2a+2)}$ for all $a \ge 1$.
2. **(Uniform-in-Height $p$-Adic Congruence Decidability and Stabilization-Height Compression)**
   Let $F \in \mathbb{Z}_p[X]$ be any polynomial and $k \ge 1$ any precision. Define the stabilization height
   $$A_0(k) := \left\lceil \frac{k - 1}{2} \right\rceil \qquad \left(\text{resp. } A_0^{\mathrm{aff}}(k) := \max\!\left(1,\, \left\lceil \frac{k - 2}{2} \right\rceil\right) \text{ for affine weights}\right).$$
   Then for every $A \ge A_0(k)$, the congruence predicate $F(B_A) \equiv 0 \pmod{p^k}$ depends only on $A \bmod 2$ (and is **constant** in $A \ge A_0^{\mathrm{aff}}(k)$ in the discriminant-$-7$ CM one-step case). In particular, deciding $F(B_A) \equiv 0 \pmod{p^k}$ for arbitrary height $A$ compresses from a naive $O(p^A)$-term hypergeometric sum to evaluating a single block at height at most $A_0(k) + 1 = O(k/2)$ (independent of $A$), and the set $\{A \ge 1 : F(B_A) \equiv 0 \pmod{p^k}\}$ is effectively computable (finite or co-periodic of period $\le 2$).
3. **(Rank-$3$ Finite-State Local Certificate at Inert Primes)**
   At inert primes $p$ for the supersingular elliptic models of `hexagon:2612.00906`, the height-$1$ affine congruence holds modulo $p^3$ (strictly improving the $p^2$ barrier of Chisholm–Deines–Long–Nebe–Swisher), and every polynomial moment at branch precision is determined by the three initial moments via the auxiliary central binomial Frobenius coefficient, yielding a $3$-parameter local certificate matching the rank-$3$ involution summand $J$ of the stationary digit operator.

**Proof.**
1. By `hexagon:2612.00906`, at a double Hasse root the normalized stationary digit operator is conjugate over $\mathbb{Z}_p$ to $J \oplus C_p$ ($J^2 = I_3$, $C_p(Q)(x) = p^2 Q(px)$), giving $B_{j+2} \equiv B_j \pmod{p^{2j+1}}$ for all $j \ge 1$ (and $\pmod{p^{2j+2}}$ for affine weights). By induction on $m \ge 0$, since $2(a + 2r) + 1 \ge 2a + 1$ for all $r \ge 0$, telescoping gives
   $$B_{a + 2m} - B_a = \sum_{r=0}^{m-1} \bigl(B_{a + 2r + 2} - B_{a + 2r}\bigr) \equiv 0 \pmod{p^{2a+1}}$$
   (and $\pmod{p^{2a+2}}$ for affine weights). Hence for each $\epsilon \in \{0, 1\}$, $\{B_{2m+\epsilon}\}_{m \ge 1}$ is Cauchy in the complete ring $\mathbb{Z}_p$, converging to $B_\infty^{(\epsilon)} \in \mathbb{Z}_p$ with $|B_a - B_\infty^{(a \bmod 2)}|_p \le p^{-(2a+1)}$ (resp. $p^{-(2a+2)}$). In the discriminant-$-7$ CM case, `hexagon:2612.00906` gives $B_{j+1} \equiv B_j \pmod{p^{2j+2}}$ for all $j \ge 1$, so telescoping yields $B_{a+m} \equiv B_a \pmod{p^{2a+2}}$ for all $m \ge 0$, forcing $B_\infty^{(0)} = B_\infty^{(1)} = B_\infty$ with $|B_a - B_\infty|_p \le p^{-(2a+2)}$.
2. For $a \ge A_0(k) = \lceil (k-1)/2 \rceil$, we have $2a + 1 \ge k$. Given any $A \ge A_0(k)$, let $a^* \in \{A_0(k), A_0(k) + 1\}$ be the unique height with $a^* \equiv A \pmod{2}$. By Part (1), $B_A \equiv B_{a^*} \pmod{p^{2a^*+1}}$, hence $B_A \equiv B_{a^*} \pmod{p^k}$. Since $F \in \mathbb{Z}_p[X]$ is a polynomial with $p$-adic integral coefficients, $F(B_A) \equiv F(B_{a^*}) \pmod{p^k}$. Thus $F(B_A) \equiv 0 \pmod{p^k}$ depends only on $A \bmod 2$ for $A \ge A_0(k)$ (and in the CM one-step case, taking $a^* = A_0^{\mathrm{aff}}(k)$ gives $2a^* + 2 \ge k$ and $F(B_A) \equiv F(B_{a^*}) \pmod{p^k}$ for all $A \ge a^*$). Checking the finitely many heights $1 \le A \le A_0(k) + 1$ determines the entire set $\{A \ge 1 : F(B_A) \equiv 0 \pmod{p^k}\}$ effectively.
3. Direct consequence of `hexagon:2612.00906`'s inert-prime evaluations (raising the height-$1$ modulus from $p^2$ to $p^3$ and expressing all polynomial moments at branch precision from the three initial moments and the auxiliary central binomial Frobenius coefficient). $\square$

---

## Open Questions

1. **Exact Betti / Generator Complexity of $M(\Gamma_3)$ via `arXiv:2612.13191`:** Can the $26$-generator Cohen–Macaulay presentation of $M(\mathcal{H}_3)$ be lifted to a minimal-generator presentation of $M(\Gamma_3)$ improving Tsuyumine's $34$-generator bound, and what is the minimal ambient dimension $N$ of a uniform projective model of the universal principally polarized abelian threefold (analogous to the $303$-equation $\mathbb{P}^8$ model for $\mathcal{A}_2$ in `arXiv:2612.13041`)?
2. **Higher-Dimensional View-Obstruction Phase Transitions ($n \ge 17$):** Theorem 3 identifies $n = 15$ as the exact threshold where $\Delta_n$ crosses $1$. At what exact dimension $n$ does $\Delta_n$ cross $2$, and does the isolation-gap uniqueness property of `arXiv:2612.13569` persist for all $n \ge 17$, or do competing primitive maximizers eventually collide?
3. **Effective Denominator Thresholds for `hexagon:2612.00901`:** Assuming `hexagon:2612.00901` is independently audited, what are the sharpest explicit constants $q_0(\alpha, \kappa)$ for $\alpha = u L(2, \chi_{-3}) + v \pi^2$ and $\alpha = u \zeta(3) + v \pi^2$, and can they be made uniform in the height of $(u, v)$?
4. **Higher-Genus Hasse-Root Digit Transfer (`hexagon:2612.00906`):** Does an analogous finite-rank involution plus $p^2$-contraction decomposition hold for genus-$2$ or genus-$3$ hyperelliptic Picard–Fuchs / Siegel-modular congruences at supersingular loci, and if so, what is the corresponding stabilization height $A_0(k)$?

---

## References and Credits

- **Fabien Cléry and Gerard van der Geer**, *"Rings of hyperelliptic and Siegel modular forms of genus three"*, `arXiv:2612.13191` (2026).
- **Vineet Kahlon**, *"The View-Obstruction Problem for Spheres in Dimensions Eight Through Sixteen"*, `arXiv:2612.13569` (2026).
- **Sean Litsey**, *"Löwner determinants with moving poles and irrationality measures"*, `hexagon:2612.00901` (2026; unaudited AI-assisted preprint).
- **Santiago Pineda Montoya**, *"Stationary digit transfer for factorial ratios and supercongruences at double Hasse roots"*, `hexagon:2612.00906` (2026; unaudited AI-assisted preprint).
- **Manjul Bhargava and Ashay A. Burungale**, *"$\mathbb{Z}$ is Diophantine in $\mathbb{Q}$"*, `arXiv:2611.16130` (2026), and *"Hilbert's Tenth Problem for totally real number fields"*, `arXiv:2612.08971` (2026).
- **Jun-ichi Igusa**, *"Modular forms and projective invariants"*, Amer. J. Math. 89 (1967), 817–855.
- **Shigeaki Tsuyumine**, *"On Siegel modular forms of degree three"*, Amer. J. Math. 108 (1986), 755–862.
- **Companion Manin-programme packages:** `ExistentialRankAndIsolatedPointsManinCrossover`, `KroneckerWeberFunctionFieldsAndAbelianSurfaceManinCrossover`.
