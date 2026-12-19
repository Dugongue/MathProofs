# A Universal Geometry–Logic Dictionary for Tensor Rank Charts, Positive-Characteristic Function Fields, the Tensor Hierarchy, and Topological Border-Rank Charts

## Abstract

We establish a unified, field- and ring-uniform dictionary between the geometry of tensor rank charts and existential definability, cross-combining algebraic complexity reductions, positive-characteristic function-field Diophantine geometry, analytic/geometric/partition rank theory, and topological border rank.

1. **Field- and Domain-Uniform Existential Definability (Section 1).** Using a self-contained pinned minrank construction (independent of `[Hexagon 2612.03193]`), we prove that over *every* field $K$ simultaneously, the sublevel 3-tensor rank charts $\{\theta \in K^p : \operatorname{rank}_K T(\theta) \le r\}$ of integer families are **exactly** the $\emptyset$-existentially definable subsets of $K^p$, and full 3-tensor rank charts $\{\theta : \operatorname{rank}_K T(\theta) \in S\}$ are **exactly** the Boolean combinations of $\emptyset$-existentially definable sets (over $\mathbb{Q}$, the $k$-c.e. sets, strictly inside $\Delta_2^0$). Over every integral domain $S$ ($\mathbb{Z}$, $\mathcal{O}_K$, $\mathbb{F}_q[t]$, subrings of global function fields), sublevel rank charts are exactly the Diophantine subsets (modulo Shitov's completion theorem). In sharp contrast, over fields and PIDs, *sublevel* matrix-rank charts are Zariski-closed (refuting the naive slogan that sublevel matrix charts equal quantifier-free sets), while *full* matrix charts are quantifier-free; over Dedekind domains $\mathcal{O}_K$ with class number $h_K > 1$, even the generic $2\times 2$ rank-$1$ chart fails to be quantifier-free. Over finite fields, the order-$2$/order-$3$ separation is strictly a *uniform-in-$q$* phenomenon.
2. **Positive-Characteristic Function Fields, Subring Matiyasevich, and Analytic/Geometric Rank Comparison (Section 2).** Cross-combining the uniform 3-tensor compiler with Goel's genus-bounded definability of $\mathbb{F}_p[u]$ (`[Hexagon 2612.04094]`), Artin–Schreier power predicates, and subring Matiyasevich over global function fields, we prove uniform $\Sigma_1^0$-completeness of fixed-format 3-tensor rank over every function field $k_0(C)$ of characteristic $p > 0$ (with a transcendental parameter), exact enumeration-degree classification $K_{R^\circ}$ for every infinite subring $R$ of a global function field (realizing every Turing degree $\ge 0'$), the parameter-free constant-field dichotomy, and the exact characteristic-$2$ Artin–Schreier nuances. Comparing tensor rank with geometric, slice, partition, and analytic rank over $\mathbb{F}_q$, we prove that geometric-rank sublevel charts are always **Zariski-closed** (via Chevalley's upper semicontinuity along the zero section of the bihomogeneous kernel cone), whereas analytic rank **oscillates** along finite-field extensions $\mathbb{F}_{q^m}$ already at $4 \times 4 \times 4$ order-$3$ tensors, breaking the monotone Frobenius-stable chart law of ordinary tensor rank.
3. **The Tensor-Native Arithmetical and Analytical Hierarchy & No-Go Boundary (Section 3).** We prove a field-independent computable inter-translation between $n$-block prenex sentences of $K$ and tensor-prenex sentences with $n - 1$ parameter quantifiers over a single 3-tensor rank predicate ($\Sigma_n^0$-complete over $\mathbb{Q}$, every number field, and every global function field; collapsing over $\mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \mathbb{F}_q$), a Rice-type transfer yielding natural complete problems at $\Pi_1^0, \Sigma_2^0, \Pi_2^0, \Sigma_3^0, \Sigma_4^0, \Sigma_{n+3}^0, \Sigma_{n+4}^0$, and three distinct $\Sigma_1^1$-complete realizations (low-rank chains over $\mathbb{Q}$ and global function fields; fixed-format 3-tensor rank over entire functions $\mathcal{O}(\mathbb{C}^2)$ with one computable coefficient; and Frobenius-coupled 3-tensor rank over Witt vectors $W(\mathbb{Z})$). We pair this with the exact **No-Go Theorem** that parameter-free asymptotic rank over $\mathbb{Q}$ equals complex asymptotic rank and therefore cannot climb the arithmetical hierarchy.
4. **Real and $p$-adic Topological Border-Rank Charts (Section 4).** Attacking the open question of whether topological border-rank charts realize all closed definable sets over $\mathbb{R}$ and $\mathbb{Q}_p$, we prove unconditionally that: (a) **every basic closed semialgebraic set** $\{f_1 \ge 0 \wedge \dots \wedge f_k \ge 0\} \subseteq \mathbb{R}^p$ is a real topological border-rank chart ($\operatorname{brank}_{\mathbb{R}} \le 2k$), and every finite intersection $\{f_1 \in (\mathbb{Q}_p)^2 \wedge \dots \wedge f_k \in (\mathbb{Q}_p)^2\}$ (and $P_m(\mathbb{Q}_p)$ when $p \equiv 1 \pmod m$) is a $p$-adic topological border-rank chart; (b) for any quadratic extensions $K_1, K_2 / K$ ($K = \mathbb{R}$ or $\mathbb{Q}_p$), $\operatorname{brank}_K(\langle K_1 \times K_2 \rangle_K) = 6$, proving that **every pairwise disjunction** $\{f_1 \ge 0 \vee f_2 \ge 0\} \subseteq \mathbb{R}^p$ (in general *not* basic closed) and $\{f_1 \in (\mathbb{Q}_p)^2 \vee f_2 \in (\mathbb{Q}_p)^2\} \subseteq \mathbb{Q}_p^p$ is a topological border-rank chart ($\operatorname{brank}_K \le 5$). We isolate the exact flag-degeneration obstruction at $M \ge 3$.

---

## Master Status Table

| # | Result | Status |
|---|---|---|
| 1.1 | Ja'Ja' slice lemma: $\operatorname{rank}_K T = \ell + \min_{V \in \operatorname{span}(S_1,\dots,S_\ell)} \operatorname{rank}_K T'$ | **ALREADY KNOWN** (Ja'Ja' 1979; proof included) |
| 1.2 | Field-uniform pinned minrank gadget: one single-occurrence $\{0,\pm 1,\theta\}$-tensor $T_\varphi(\theta)$ with $\operatorname{rank}_K T_\varphi(\theta) = n + \operatorname{minrank}_K A_\varphi(\theta) \in [n+2m, n+3m]$ and $= n+2m \iff K \models \varphi(\theta)$ for *every* field $K$ simultaneously | **PROVED** (self-contained; independent of `[Hexagon 2612.03193]`; parametric pinned form of Schaefer–Štefankovič) |
| 1.3 | Sublevel 3-tensor charts of integer families $= \emptyset$-$\exists$-definable sets over every field (order $d \ge 3$); with $K$-constants $= \exists$-definable with parameters | **PROVED** |
| 1.4 | Full 3-tensor charts $\{\theta : \operatorname{rank}_K T(\theta) \in S\} =$ Boolean closure of $\emptyset$-$\exists$-definable sets over every field; over $\mathbb{Q}$ and number fields, $\mathbb{N}$-traces $= \bigcup_k (k\text{-c.e.}) \subsetneq \Delta_2^0$ | **PROVED** (number-field $\mathbb{N}$-trace **PROVED MODULO** Bhargava–Burungale / Alpöge et al.) |
| 1.5 | Matrices over fields/PIDs: sublevel charts $=$ Zariski-closed sets over the prime ring; full charts $=$ quantifier-free $\emptyset$-definable sets; single-occurrence order-2 cannot cut out $\{0,1\}$ | **PROVED** (refutes "sublevel matrix charts $=$ qf" as **FALSE**) |
| 1.6 | Dedekind domains $\mathcal{O}_K$ with $h_K > 1$: generic $2 \times 2$ rank-$1$ chart is $\exists$-definable but not a Boolean combination of Zariski-closed sets, even with $K$-parameters | **PROVED** (Steinitz class obstruction) |
| 1.7 | Integral domains $S$ ($\mathbb{Z}, \mathcal{O}_K, \mathbb{F}_q[t], \dots$): sublevel 3-tensor rank charts $=$ Diophantine subsets of $S^p$ | **PROVED MODULO** Shitov (arXiv:1611.01559, Thm 2; pin check given) |
| 1.8 | Finite fields: over fixed $\mathbb{F}_q$, sublevel matrix $=$ sublevel tensor $=$ Frobenius-stable (integer families) and $=$ all subsets ($\mathbb{F}_q$-families); uniform-in-$q$ separation via squares $(\mathbb{F}_q)^2$; uniformly over large $\mathbb{F}_q$, full 3-tensor charts $=$ all uniformly definable families | **PROVED** (pseudofinite characterization **PROVED MODULO** Ax 1968) |
| 1.9 | Number fields $K$ and $\mathcal{O}_K$: integer-family 3-tensor charts $= \operatorname{Aut}(K)$-invariant c.e. sets; $K$-family charts $=$ all c.e. sets | **PROVED MODULO** $\mathbb{Z}$ Diophantine in $K$ / $\mathcal{O}_K$ |
| 1.10 | Symmetric 3-tensor / Waring rank charts of cubics $= \exists$-definable sets for $|K| \ge 9$ ($\operatorname{char} K \ne 2, 3$ for Waring) | **PROVED MODULO** Shitov (eq. (3)); $q < 9$ **OPEN** |
| 2.1 | Uniform char-$p$ function-field 3-tensor rank: one fixed-format $T_{p,g}(e,x,u)$ with $\operatorname{rank}_L T_{p,g}(u^e, u^n, u) \le r_{p,g} \iff n \in W_e$ for every curve function field $L/k_0$ of genus $\le g$ in char $p$ (including $\overline{\mathbb{F}}_p(t)$) | **PROVED MODULO** Goel (`[Hexagon 2612.04094]`, Thm A) & Demeyer (or `[MathProofs: ArtinSchreierH10]` + `[MathProofs: RecentResultsCheckedAndExtended]` for $g=0$) |
| 2.2 | Parameter-free char-$p$ dichotomy for integer-family 3-tensor rank: $\Sigma_1^0$-complete when $k_0 = L \cap \overline{\mathbb{F}}_p$ is finite ($L$ f.g. of $\operatorname{trdeg} \ge 1$ or in $M^{\mathrm{perf}}$); $\equiv_T \mathrm{Div}(N(k_0))$ (decidable for $\overline{\mathbb{F}}_p(t)$) when $k_0$ is infinite; genus-dependence & constant-field non-uniformity unavoidable | **PROVED MODULO** Goel (Cor B, Thm D) & `[MathProofs: DefinabilityBeyondFinitelyGeneratedFieldsAfterGoel]` / `[MathProofs: PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM]` |
| 2.3 | Every infinite subring $R$ of a global function field $K$: $R$-family sublevel 3-tensor rank charts $= \{Y : \ulcorner Y \urcorner \le_e R^\circ\}$; fixed-format 3-tensor rank $\cong K_{R^\circ}$ (all Turing degrees $\ge 0'$ realized); explicit char-$2$ Artin–Schreier denominator polynomial | **PROVED MODULO** Shitov Thm 2, Goel Thm A, Demeyer (cross-combining `[MathProofs: EveryGlobalFieldDecidabilityAtlasAndSubringMatiyasevichOverFunctionFields]`) |
| 2.4 | Geometric rank sublevel charts $\{\theta : \mathrm{GR}(T(\theta)) \le r\}$ are **Zariski-closed** over $\overline{K}$ in every characteristic (Chevalley upper semicontinuity along the zero section); analytic rank **oscillates** along $\mathbb{F}_{q^m}$ at $4 \times 4 \times 4$ (breaking monotone chart laws) | **PROVED** (GR closedness new here; AR oscillation from `[MathProofs: AnalyticRankOfBilinearMaps]` / Tanaka `[Hexagon 2612.03043]`; NP/#P-hardness from `[MathProofs: GeometricRankIsNPHard]`, `[MathProofs: AnalyticRankOverFTwoIsSharpPHardAndPartitionRankIsNPHard]`) |
| 3.1 | Field-independent prenex transfer: tensor-prenex $\Sigma_n(K) \equiv \Sigma_n(K)$ for every field $K$ and $n \ge 1$; $\Sigma_n^0$-complete over $\mathbb{Q}$, every number field, and every global function field; collapses over $\mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \mathbb{F}_q$ | **PROVED** (unconditional on `[Hexagon 2612.03193]`; completeness **PROVED MODULO** `[MathProofs: PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy]` and Goel Thm C) |
| 3.2 | Rice-type chart transfer over $\mathbb{Q}$: natural complete problems at $\Pi_1^0$ (empty), $\Sigma_2^0$ (finite / $\liminf > r$), $\Pi_2^0$ (infinite, total, $\operatorname{rank}_{\mathbb{Q}} \equiv \operatorname{rank}_{\mathbb{R}}$), $\Sigma_3^0$ (cofinite, convergent, decidable), $\Sigma_4^0$ (Turing-complete), $\Sigma_{n+3}^0/\Sigma_{n+4}^0$ ($\mathrm{low}_n/\mathrm{high}_n$) | **PROVED** (using Thm 1.2 + MRDP + Bhargava–Burungale; $\mathrm{low}_n/\mathrm{high}_n$ modulo Soare) |
| 3.3 | Analytical $\Sigma_1^1$/$\Pi_1^1$ completeness: (a) low-rank chains over $\mathbb{Q}$ and global function fields; (b) fixed-format 3-tensor rank over $\mathcal{O}(\mathbb{C}^2)$ with one entire coefficient; (c) Frobenius-coupled 3-tensor rank over $W(\mathbb{Z})$ (and exact $\Pi_1^0$/decidable dichotomy over $W(\mathbb{Z}_p)$) | **PROVED MODULO** Kleene (a), Shitov Thm 2 + `[MathProofs: OneEntireCoefficientForAnalyticCompleteness]` (b), Shitov Thm 2 + `[MathProofs: WittFrobeniusThresholdAndRandomConics]` (c) |
| 3.4 | No-Go Theorem: $\widetilde{R}_{\mathbb{Q}}(T) = \widetilde{R}_{\mathbb{C}}(T)$ for every rational tensor $T$; parameter-free asymptotic rank cannot carry $H10(\mathbb{Q})$ or climb the hierarchy | **PROVED** (**ALREADY KNOWN** in substance: Schönhage) |
| 4.1 | Algebraic border rank: sublevel charts $=$ Zariski-closed over prime ring, full charts $=$ qf, in every order $d \ge 2$; border chart strictly contains closure of rank chart in general | **PROVED** |
| 4.2 | Real & $p$-adic basic closed border-rank charts: every basic closed semialgebraic set $\bigcap_{i=1}^k \{f_i \ge 0\} \subseteq \mathbb{R}^p$ is a real topological border-rank chart ($\operatorname{brank}_{\mathbb{R}} \le 2k$); every $\bigcap_{i=1}^k \{f_i \in (\mathbb{Q}_p)^2\}$ (and $P_m(\mathbb{Q}_p)$ for $p \equiv 1 \pmod m$) is a $p$-adic topological border-rank chart | **PROVED** (new) |
| 4.3 | Non-basic disjunctions: $\operatorname{brank}_K(\langle K_1 \times K_2 \rangle_K) = 6$ for quadratic extensions $K_1, K_2 / K$ ($K = \mathbb{R}, \mathbb{Q}_p$); hence every pairwise union $\{f_1 \ge 0 \vee f_2 \ge 0\} \subseteq \mathbb{R}^p$ (not basic closed in general) and $\{f_1 \in (\mathbb{Q}_p)^2 \vee f_2 \in (\mathbb{Q}_p)^2\} \subseteq \mathbb{Q}_p^p$ is a topological border-rank chart ($\operatorname{brank}_K \le 5$) | **PROVED** (new) |
| 4.4 | Whether real (resp. $p$-adic) topological border-rank charts realize *every* closed semialgebraic (resp. closed definable) set, and whether $\operatorname{brank}_{\mathbb{R}}(\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus M}) = 3M$ for $M \ge 3$ | **OPEN** (flag-degeneration obstruction isolated) |

---

## Conventions and Notation

Throughout, $K$ is a field or a commutative unital ring, and $L_{\mathrm{ring}} = \{0, 1, +, -, \cdot\}$ is the language of rings. A **family of $d$-tensors** of fixed format $a_1 \times \dots \times a_d$ is a map $T(\theta)$ whose entries are polynomials in $\theta = (\theta_1, \dots, \theta_p)$. It is an **integer family** if all coefficients lie in $\mathbb{Z}$ (read in $K$ via the canonical homomorphism $\mathbb{Z} \to K$), and a **$K$-family** if coefficients lie in $K$. A family is **single-occurrence** if every parameter $\theta_j$ appears in exactly one entry (as the sole entry $\theta_j$) and every other entry lies in $\{0, \pm 1\}$.

Over a ring $R$, the **tensor rank** $\operatorname{rank}_R T$ is the least $r \ge 0$ such that $T = \sum_{t=1}^r u_t^{(1)} \otimes \dots \otimes u_t^{(d)}$ with $u_t^{(j)} \in R^{a_j}$. For matrices ($d = 2$), this is the least number of rank-$1$ matrices over $R$ summing to $M$, which coincides with determinantal rank over fields and PIDs, but can strictly exceed determinantal rank over Dedekind domains with nontrivial class group.

For a family $T(\theta)$ and threshold $r \in \mathbb{N}$, its **sublevel rank chart** over $K$ is
$$R_K(T, r) := \{\theta \in K^p : \operatorname{rank}_K T(\theta) \le r\},$$
and its **full rank chart** is the function $\theta \mapsto \operatorname{rank}_K T(\theta)$, generating the sets $\{\theta \in K^p : \operatorname{rank}_K T(\theta) \in S\}$ for $S \subseteq \mathbb{N}$.

A subset $A \subseteq K^p$ is **$\emptyset$-$\exists$-definable** (parameter-free existentially definable) if $A = \{\theta \in K^p : K \models \exists y \, \psi(\theta, y)\}$ for a quantifier-free $L_{\mathrm{ring}}$-formula $\psi$. Over any field $K$, every $\emptyset$-$\exists$-definable set is **$\mathbb{Z}$-Diophantine**: $A = \{\theta \in K^p : \exists y \in K^q \, F(\theta, y) = 0\}$ for a finite system $F = (F_1, \dots, F_k)$ over $\mathbb{Z}$, because $s \ne t \iff \exists z \, (s - t)z = 1$, conjunctions concatenate systems, and disjunctions take pairwise products $F_i G_j = 0$ on disjoint witness tuples.

---

## 1. Field-Uniform 3-Tensor Existential Definability and the Order-2 / Order-3 Dichotomy

### 1.1 Ja'Ja's Slice Lemma

**Lemma 1.1 (Ja'Ja' 1979; ALREADY KNOWN).** *Let $T \in K^a \otimes K^b \otimes K^k$ have third-factor slices $S_1, \dots, S_k \in K^{a \times b}$, where $S_1, \dots, S_\ell$ are linearly independent over $K$ and each has rank $1$. Then*
$$\operatorname{rank}_K T = \ell + \min\bigl\{ \operatorname{rank}_K T' : T' \text{ has slices } S_{\ell+j} - V_j, \; V_j \in \operatorname{span}_K(S_1, \dots, S_\ell) \text{ for } 1 \le j \le k - \ell \bigr\}.$$

*Proof.* ($\le$) Given $T' = \sum_{t=1}^R a_t \otimes b_t \otimes w'_t$ and $V_j = \sum_{i=1}^\ell c_{ji} S_i$, write
$$T = \sum_{i=1}^\ell S_i \otimes \Bigl(e_i + \sum_{j=1}^{k-\ell} c_{ji} e_{\ell+j}\Bigr) + \sum_{t=1}^R a_t \otimes b_t \otimes (0, w'_t),$$
which has $\ell + R$ rank-$1$ terms.

($\ge$) Let $T = \sum_{t=1}^R a_t \otimes b_t \otimes w_t$, and let $W \in K^{R \times k}$ have rows $w_t$, so $S_i = \sum_{t=1}^R W_{ti} a_t b_t^\top$. Since $S_1, \dots, S_\ell$ are linearly independent, the first $\ell$ columns of $W$ are linearly independent. Choose a row subset $I \subseteq \{1, \dots, R\}$ of size $\ell$ such that the $\ell \times \ell$ submatrix $W_{I, [\ell]}$ is invertible. For each $1 \le j \le k - \ell$, set $c_j := W_{I, [\ell]}^{-1} W_{I, \ell+j} \in K^\ell$. Then for every $t \in I$, $W_{t, \ell+j} - \sum_{i=1}^\ell c_{ji} W_{ti} = 0$, so
$$S_{\ell+j} - \sum_{i=1}^\ell c_{ji} S_i = \sum_{t \notin I} \Bigl(W_{t, \ell+j} - \sum_{i=1}^\ell c_{ji} W_{ti}\Bigr) a_t b_t^\top.$$
Thus the corresponding tensor $T'$ has rank $\le R - \ell$. $\blacksquare$

When $k = \ell + 1$, Lemma 1.1 yields $\operatorname{rank}_K T = \ell + \min_{V \in \operatorname{span}(S_1, \dots, S_\ell)} \operatorname{rank}_K(S_{\ell+1} - V)$.

### 1.2 The Field-Uniform Pinned Minrank Gadget

We now give a completely self-contained proof of the field-uniform existential definability theorem for 3-tensors, independent of `[Hexagon 2612.03193]`, by adding parameter pins to the minrank construction of Schaefer–Štefankovič (arXiv:1612.04338, Lemmas 3.2 and 3.4, building on Buss–Frandsen–Shallit).

Let $\varphi(\theta)$ be any $\emptyset$-$\exists$-formula in $L_{\mathrm{ring}}$, rewritten uniformly over all fields as $\exists y \in K^q \, \bigwedge_{i=1}^k F_i(\theta, y) = 0$ with $F_i \in \mathbb{Z}[\theta, y]$. Convert this system into a **quadratic system** whose equations have the forms $c = a + b$, $c = ab$, $c = a$, or $c = \kappa$ (with $\kappa = 1$ or $\kappa = \theta_j$):
- Treat $\theta_1, \dots, \theta_p$ initially as ordinary variables, name every intermediate sum and product, express subtraction as $c = a + b$ solved for $a$, obtain $0$ via $z = z + z$, and obtain integer constants from $1$ by doubling and adding.
- Enforce the three structural conditions of Schaefer–Štefankovič by inserting fresh copy equations $v' = v$:
  - **(A1)** no variable occurs twice in the same equation;
  - **(A2)** any two distinct equations share at most one variable;
  - **(A3)** in every product equation $c = ab$, the variable $b$ occurs exactly twice in the entire system: here, and as the left-hand side of a copy equation $b = z$.
- **Parameter pins:** For each $j = 1, \dots, p$, add one pin equation $c_j = \theta_j$, where $c_j$ is a fresh copy of the variable $\theta_j$ and the right-hand side $\theta_j$ is treated as a *constant*.

Let $\mathcal{S}_\theta$ be the resulting system of $m$ equations. For every field $K$ and every $\theta \in K^p$, $\mathcal{S}_\theta$ is solvable over $K$ if and only if $K \models \varphi(\theta)$.

Build a $3m \times 3m$ matrix $A(\theta, \xi)$ whose $\ell$-th diagonal $3 \times 3$ block $B^\ell$ is:
- for $c = a + b$: $\begin{pmatrix} 1 & 0 & a \\ 0 & 1 & b \\ 1 & 1 & c \end{pmatrix}$, with $\det B^\ell = c - a - b$;
- for $c = ab$: $\begin{pmatrix} 1 & 0 & c \\ 0 & 1 & a \\ -1 & b & 0 \end{pmatrix}$, with $\det B^\ell = c - ab$;
- for $c = a$: the sum block with $b := 0$, with $\det B^\ell = c - a$;
- for $c = \kappa$ ($\kappa \in \{1, \theta_j\}$): the sum block with $b := 0$ and $a := \kappa$, with $\det B^\ell = c - \kappa$.

For each variable $u$ of $\mathcal{S}_\theta$, let $R_u = (r_1, \dots, r_d)$ and $C_u = (c_1, \dots, c_d)$ be the lists of row and column indices of its occurrences inside the diagonal blocks (of equal length by (A1)). For all $j \ne k$ in $\{1, \dots, d\}$, introduce a new variable $u_j$ and place the entry $u - u_j$ at position $(r_j, c_k)$. Let $n$ be the total number of variables $\xi = (u, u_j)$. Write $A(\theta, \xi) = A_0(\theta) + \sum_{x=1}^n \xi_x A_x$.

Observe three field-independent properties:
- **(O1)** The coefficient matrix $A_u$ of $u$ is the all-ones matrix on $R_u \times C_u$, hence of rank $1$; the coefficient matrix $A_{u_j}$ of $u_j$ is $-1$ on $\{r_j\} \times (C_u \setminus \{c_j\})$ and $0$ elsewhere, also of rank $1$. Every $A_u$ has a diagonal-block entry not touched by any other coefficient matrix, and every $A_{u_j}$ has an off-block entry not touched by any $A_{u'_k}$ ($k \ne j$ or $u' \ne u$). Thus $A_1, \dots, A_n$ are linearly independent rank-$1$ matrices over every field $K$.
- **(O2)** Every variable occurs only in third block-columns, except the $b$ of a product block, which sits in a third block-row; by (A3) its only other occurrence is as the left-hand side of a copy block, also in a third block-row. Hence every off-block entry lies in a third block-row or a third block-column. Deleting all third block-rows and third block-columns leaves $I_{2m}$.
- **(O3)** The constant part $A_0(\theta)$ has entries in $\{0, \pm 1, \theta_1, \dots, \theta_p\}$, and each $\theta_j$ occurs exactly once, in its pin block.

**Lemma 1.2 (PROVED).** *For every field $K$ and every $\theta \in K^p$, $\operatorname{minrank}_K A(\theta) := \min_{\xi \in K^n} \operatorname{rank}_K A(\theta, \xi)$ lies in $[2m, 3m]$, and equals $2m$ if and only if $\mathcal{S}_\theta$ is solvable over $K$.*

*Proof.* By (O2), $A(\theta, \xi)$ contains $I_{2m}$ as a submatrix, so $\operatorname{minrank}_K A(\theta) \ge 2m$. If $\sigma$ solves $\mathcal{S}_\theta$ in $K$, set $\xi(u) = \xi(u_j) = \sigma(u)$. All off-block entries vanish, and every diagonal block $B^\ell$ has an $I_2$ minor and $\det B^\ell = 0$, so $\operatorname{rank}_K A(\theta, \xi) = 2m$.

Conversely, suppose $\operatorname{rank}_K A(\theta, \xi) \le 2m$. Fix $\ell \in \{1, \dots, m\}$ and let $\widehat{A}$ be the $(2m+1) \times (2m+1)$ principal submatrix indexed by all non-third indices together with $3\ell$. Then
$$\widehat{A} = \begin{pmatrix} I_{2m} & \beta \\ \gamma^\top & \delta \end{pmatrix}, \qquad \det \widehat{A} = \delta - \gamma^\top \beta.$$
The terms of $\gamma^\top \beta$ coming from block $\ell$ give $\delta - (\gamma_\ell^\top \beta_\ell) = \det B^\ell$. For any $i \ne \ell$, the contribution from block $i$ is $A_{3\ell, 3i-2} A_{3i-2, 3\ell} + A_{3\ell, 3i-1} A_{3i-1, 3\ell}$. The first product vanishes identically because first block-columns carry no variable. For the second product to be nonzero, row $3\ell$ must contain an entry in column $3i-1$ (so block $i$ is a product block whose variable $b$ also occurs in row $3\ell$), and column $3\ell$ must contain an entry in row $3i-1$ (so the variable $a$ of block $i$ also occurs in column $3\ell$). Then equations $i$ and $\ell$ share two distinct variables $a$ and $b$, contradicting (A2). Hence $\det \widehat{A} = \det B^\ell$ identically as polynomials. Since $\operatorname{rank}_K A(\theta, \xi) \le 2m$, $\det \widehat{A}(\theta, \xi) = 0$, so $\det B^\ell(\theta, \xi) = 0$ for every $\ell$. Because $B^\ell$ depends only on the original variables, the restriction of $\xi$ solves $\mathcal{S}_\theta$. $\blacksquare$

**Theorem 1.3 (Field-Uniform 3-Tensor Existential Definability; PROVED).** *Let $T_\varphi(\theta) \in K^{3m} \otimes K^{3m} \otimes K^{n+1}$ be the single-occurrence integer tensor family whose slices are $A_1, \dots, A_n, A_0(\theta)$. Then for **every** field $K$ and every $\theta \in K^p$:*
$$\operatorname{rank}_K T_\varphi(\theta) = n + \operatorname{minrank}_K A(\theta) \in [n + 2m, n + 3m], \qquad \operatorname{rank}_K T_\varphi(\theta) = n + 2m \iff K \models \varphi(\theta).$$
*The family $T_\varphi$ is computable in polynomial time from $\varphi$ and has entries in $\{0, \pm 1, \theta_1, \dots, \theta_p\}$, with each $\theta_j$ occurring once.*

*Proof.* Apply Lemma 1.1 with $\ell = n$ (justified by (O1)) and $k = n + 1$ (extra slice $A_0(\theta)$), then apply Lemma 1.2. $\blacksquare$

**Corollary 1.4 (Sublevel Charts over Every Field; PROVED).** *Over every field $K$ and in every order $d \ge 3$, the sublevel rank charts $R_K(T, r)$ of integer families are **exactly** the $\emptyset$-$\exists$-definable subsets of $K^p$ (already with single-occurrence families). Allowing $K$-entries gives exactly the $\exists$-definable subsets with parameters.*

*Proof.* ($\subseteq$) $\operatorname{rank}_K T(\theta) \le r \iff \exists (u_t^{(1)}, \dots, u_t^{(d)}) \sum_{t=1}^r u_t^{(1)} \otimes \dots \otimes u_t^{(d)} = T(\theta)$, an integer polynomial system. ($\supseteq$) Theorem 1.3 with $r = n + 2m$, padded by $\otimes e_1^{\otimes(d-3)}$ for $d > 3$. For parameters, place $\kappa \in K$ in pin blocks. $\blacksquare$

*Remark (Comparison with `[Hexagon 2612.03193]`).* An alternative construction in `[MathProofs: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams]` (Theorem 1.3) pins the sparse binary gate gadget of `[Hexagon 2612.03193]`, obtaining $\le 4$ nonzero entries per slice, constant algebraic border rank $r$, and a rank gap of at most $1$ ($\operatorname{rank}_K T(\theta) \in \{r, r+1\}$), together with a scheme retraction over commutative rings. Theorem 1.3 above shows that the definability dictionary itself is completely independent of `[Hexagon 2612.03193]`, while giving an exact additive minrank formula needed for Theorem 1.5 below.

### 1.3 Full 3-Tensor Charts: The Boolean Closure of $\exists$

**Theorem 1.5 (Full 3-Tensor Charts; PROVED).** *Over every field $K$, the sets $\{\theta \in K^p : \operatorname{rank}_K T(\theta) \in S\}$ for integer 3-tensor families $T$ and $S \subseteq \mathbb{N}$ are **exactly** the finite Boolean combinations of $\emptyset$-$\exists$-definable subsets of $K^p$. One family serves every field simultaneously.*

*Proof.* ($\subseteq$) $\{\operatorname{rank}_K T(\theta) \in S\} = \bigcup_{s \in S} \bigl(R_K(T, s) \setminus R_K(T, s - 1)\bigr)$, a finite union since $\operatorname{rank}_K T(\theta)$ is bounded by the format of $T$.

($\supseteq$) Let $D_1, \dots, D_k$ be $\emptyset$-$\exists$-definable sets with minrank gadgets $A_j(\theta, \xi^{(j)})$ ($m_j$ diagonal blocks) from Section 1.2, and put $g_j(\theta) := \operatorname{minrank}_K A_j(\theta) - 2m_j \in [0, m_j]$, so $g_j(\theta) = 0 \iff \theta \in D_j$. Choose integer weights $w_1 = 1$ and $w_{j+1} > \sum_{i=1}^j w_i m_i$. Form the block-diagonal matrix $A(\theta, \xi)$ consisting of $w_j$ disjoint copies of $A_j$ for each $j = 1, \dots, k$, on pairwise disjoint variable sets (with $\theta$ entered in every copy). Property (O1) persists, so Lemma 1.1 applies to the resulting 3-tensor $T_A(\theta)$ with a single constant slice. Because minimization separates over disjoint variable sets and matrix rank is additive on block-diagonal matrices,
$$\operatorname{rank}_K T_A(\theta) = c + \sum_{j=1}^k w_j g_j(\theta)$$
for a constant $c$ independent of $\theta$ and $K$. By the choice of weights, $(g_1, \dots, g_k) \mapsto \sum_j w_j g_j$ is injective on $\prod_{j=1}^k [0, m_j]$, so every Boolean combination $\beta(D_1, \dots, D_k)$ equals $\{\theta : \operatorname{rank}_K T_A(\theta) \in S_\beta\}$ for a finite set $S_\beta \subseteq \mathbb{N}$. $\blacksquare$

*Remark.* Although tensor rank is not additive under direct sums in general (Shitov's counterexample to Strassen's additivity conjecture), additivity is forced here because all blocks share a single constant slice.

**Corollary 1.6 ($\mathbb{Q}$ and Number Fields; PROVED MODULO Bhargava–Burungale / Alpöge et al.).** *Assuming $\mathbb{Z}$ is Diophantine in $K$ (Bhargava–Burungale arXiv:2611.16130 for $\mathbb{Q}$; Bhargava–Burungale arXiv:2612.08971 and Alpöge et al. for every number field $K$), the traces on $\mathbb{N}^p$ of sublevel 3-tensor charts are exactly the $\Sigma_1^0$ sets, and the traces of full 3-tensor charts are exactly the $k$-c.e. sets ($k \ge 1$), strictly inside $\Delta_2^0$. Moreover, for $R \in \{K, \mathcal{O}_K\}$ (using Koymans–Pagano for $\mathcal{O}_K$ and Theorem 1.9 below), the sublevel rank charts of integer families over $R$ are **exactly** the $\operatorname{Aut}(K)$-invariant c.e. subsets of $R^p$, and those of $R$-families are **exactly** all c.e. subsets of $R^p$.*

*Proof.* The $\mathbb{N}^p$-trace statements follow immediately from Corollary 1.4, Theorem 1.5, and MRDP. For the $\operatorname{Aut}(K)$ characterization, write $K = \mathbb{Q}(\omega)$ with $\omega \in \mathcal{O}_K$ of minimal polynomial $g \in \mathbb{Z}[x]$ of degree $d$. Code $x \in K$ by $(a, b) \in \mathbb{Z}^d \times (\mathbb{Z} \setminus \{0\})$ with $bx = \sum_{i=0}^{d-1} a_i \omega^i$. Any c.e. $A \subseteq R^p$ has a c.e. code set, which is Diophantine over $\mathbb{Z}$ (MRDP), hence over $R$ with parameter $\omega$, giving a set $D_\omega$. For $\sigma \in \operatorname{Aut}(K)$, $D_{\sigma(\omega)} = \sigma(D_\omega) = \sigma(A)$. If $A$ is $\operatorname{Aut}(K)$-invariant, then $A = \{x : \exists \omega' \in K \, (g(\omega') = 0 \wedge x \in D_{\omega'})\}$ is $\emptyset$-Diophantine because the roots of $g$ in $K$ are precisely $\{\sigma(\omega) : \sigma \in \operatorname{Aut}(K)\}$. $\blacksquare$

### 1.4 Sharp Contrast with Matrices (Order 2) and Failure over Non-PID Dedekind Domains

**Theorem 1.7 (Order 2 over Fields and PIDs; PROVED).** *Let $K$ be a field or a principal ideal domain.*
*(a) The sublevel matrix-rank charts $R_K(M, s) = \{\theta \in K^p : \operatorname{rank}_K M(\theta) \le s\}$ of integer matrix families are **exactly** the Zariski-closed sets $Z(F)(K) = \{\theta \in K^p : F_1(\theta) = \dots = F_k(\theta) = 0\}$ ($F_i \in \mathbb{Z}[\theta]$).*
*(b) The full matrix-rank charts $\{\theta : \operatorname{rank}_K M(\theta) \in S\}$ are **exactly** the quantifier-free $\emptyset$-definable subsets of $K^p$.*
*(c) With single-occurrence parameters, $R_K(M, s)$ is cut out by multi-affine polynomials; for $p = 1$, it can only be $\emptyset$, a prime-field point, or $K$ (never $\{0, 1\}$).*

*Proof.* Over a PID, Smith normal form ensures tensor rank of a matrix equals determinantal rank, so $\operatorname{rank}_K M(\theta) \le s$ iff all $(s+1)$-minors vanish, giving ($\subseteq$) in (a) and (b). For (a, $\supseteq$), each $F_i \in \mathbb{Z}[\theta]$ is computed by an algebraic branching program (weighted DAG from $v_0$ to $v_n$ with edge weights in $\mathbb{Z} \cup \{\theta_j\}$ and strictly upper triangular adjacency matrix $W$). Then $(I - W)^{-1}_{0, n} = F_i$, so by Cramer's rule $F_i = \pm \det N_i$ where $N_i$ deletes row $n$ and column $0$ from $I - W$. Deleting row $0$ and column $n$ leaves a unitriangular $(n-1) \times (n-1)$ block, so $\operatorname{rank}_K N_i(\theta) = n - 1$ if $F_i(\theta) = 0$ and $n$ otherwise (factoring through the unimodular minor over a PID). Take $M = \operatorname{diag}(N_1, \dots, N_k)$. For (b, $\supseteq$), for a Boolean combination of $Z(F_1), \dots, Z(F_k)$, put $M = \bigoplus_{j=1}^k N_{F_j} \otimes I_{2^j}$; the bits $[F_j(\theta) \ne 0]$ are read off $\operatorname{rank}_K M(\theta)$ in binary. For (c), each minor is multi-affine in $\theta_1, \dots, \theta_p$, hence linear in $\theta_1$ when $p = 1$. $\blacksquare$

Thus the naive claim "sublevel matrix-rank charts are exactly the quantifier-free definable sets" is **FALSE** (over any infinite field, $\{\theta \ne 0\}$ is never a sublevel matrix chart, though it is a sublevel 3-tensor chart via $\exists z \, \theta z = 1$). Moreover, over a computable field, matrix rank is always polynomial-time decidable (Gaussian elimination).

**Theorem 1.8 (Failure of Order-2 Quantifier-Freeness over Dedekind Domains; PROVED).** *Let $\mathcal{O}_K$ be the ring of integers of a number field with class number $h_K > 1$, and $M(\theta) = \begin{pmatrix} \theta_1 & \theta_2 \\ \theta_3 & \theta_4 \end{pmatrix}$. Then $X = \{\theta \in \mathcal{O}_K^4 : \operatorname{rank}_{\mathcal{O}_K} M(\theta) \le 1\}$ is $\exists$-definable, but is **not** a Boolean combination of Zariski-closed sets, even with parameters from $K$.*

*Proof.* Let $V = \{\theta_1 \theta_4 = \theta_2 \theta_3\}$, an irreducible 3-fold. $X \subseteq V(\mathcal{O}_K)$ contains the image of $\mathcal{O}_K^2 \times \mathcal{O}_K^2$ under $(x, y) \mapsto x y^\top$, which is Zariski-dense in $V$. Pick a nonprincipal fractional ideal $\mathfrak{a} = (\alpha_1, \alpha_2)$ and write $\mathfrak{a}^{-1} = (\gamma_1, \gamma_2)$. For $g, h \in \mathrm{SL}_2(\mathcal{O}_K)$, set $w = (\alpha_1, \alpha_2)g$ and $z = (\gamma_1, \gamma_2)h$; then $M = w z^\top$ has entries in $\mathfrak{a}\mathfrak{a}^{-1} = \mathcal{O}_K$. If $M = x y^\top$ with $x, y \in \mathcal{O}_K^2$, then $x = \lambda w$ and $y = \lambda^{-1} z$ for some $\lambda \in K^\times$; integrality forces $\lambda \in \mathfrak{a}^{-1}$ and $\mathfrak{a}^{-1} \subseteq \lambda \mathcal{O}_K$, so $\mathfrak{a}^{-1} = (\lambda)$ is principal, a contradiction. Thus $Y = \{w z^\top : g, h \in \mathrm{SL}_2(\mathcal{O}_K)\} \subseteq V(\mathcal{O}_K) \setminus X$. Since $\mathrm{SL}_2(\mathcal{O}_K) \supseteq \mathrm{SL}_2(\mathbb{Z})$ is Zariski-dense in $\mathrm{SL}_2$, $Y$ is also Zariski-dense in $V$. No constructible subset of $V$ can contain a Zariski-dense set $X$ while missing a Zariski-dense set $Y$. $\blacksquare$

### 1.5 Integral Domains and Symmetric / Waring Rank

**Theorem 1.9 (Every Integral Domain; PROVED MODULO Shitov arXiv:1611.01559, Thm 2).** *Let $S$ be any integral domain with prime ring $R \in \{\mathbb{Z}, \mathbb{F}_p\}$. For every system $F(\theta, y) = 0$ over $\mathbb{Z}$, there exist a single-occurrence $R$-tensor family $T(\theta)$ and $r \in \mathbb{N}$ such that for all $\theta \in S^p$:*
$$\operatorname{rank}_S T(\theta) \le r \iff \exists y \in S^q \, F(\theta, y) = 0.$$
*Hence sublevel 3-tensor rank charts over $S$ are exactly the Diophantine subsets of $S^p$.*

*Proof (Pin check on Shitov).* Shitov (arXiv:1611.01559, §4) constructs from $F(x)$ an incomplete matrix $B$ indexed by $H \subset R[x]^3$ containing $e_3 = (0,0,1)$ and $(1, 0, x_j)$ for each variable, such that rank-$3$ completions of $B$ over $S$ correspond to solutions of $F = 0$ over $S$ (his Lemma 11 and Corollary 12), with the normalized completion $P^\top L$ having entry $y_j$ at the $*$ position $(e_3, (1, 0, x_j))$. Replacing this $*$ by $\theta_j$ for each parameter coordinate $x_j = \theta_j$ yields an incomplete matrix $B_\theta$ whose rank-$3$ completions over $S$ are precisely those with $y_j = \theta_j$. Shitov's tensor $T(B_\theta)$ places the $*$-free part of $B_\theta$ (containing each $\theta_j$ once) in the zeroth slice and one matrix unit per remaining $*$. His proof that $\operatorname{rank}_S T(B) = \ell + 3 \iff B$ has a rank-$3$ completion (Lemmas 13–16) uses only the identity $E$-block and Lemma 11, both of which survive unchanged from $B$ to $B_\theta$. $\blacksquare$

**Theorem 1.10 (Symmetric and Waring Rank; PROVED MODULO Shitov eq. (3)).** *For every field $K$ with $|K| \ge 9$, the sublevel symmetric-rank charts of integer families of symmetric 3-tensors are exactly the $\emptyset$-$\exists$-definable subsets of $K^p$. In characteristic $\ne 2, 3$, these coincide with Waring-rank charts (with coefficients, $f = \sum \lambda_t \ell_t^3$) of integer families of cubic forms.*

*Proof.* Compose Theorem 1.3 with Shitov's linear symmetrization $T \mapsto \mathcal{T}(S(T))$ (arXiv:1611.01559, §6, eq. (3)), which satisfies $\operatorname{srank}_K \mathcal{T}(S(T)) = \operatorname{rank}_K T + \frac{9}{2}(n^2 + n)$ whenever $|K| \ge 9$. $\blacksquare$

### 1.6 Finite Fields: Reconciliation and Uniform-in-$q$ Separation

**Proposition 1.11 (Single Finite Field; PROVED).** *Over any fixed finite field $\mathbb{F}_q$:*
*(i) Every Frobenius-stable subset of $\mathbb{F}_q^p$ is $Z(F)(\mathbb{F}_q)$ for an integer system $F$.*
*(ii) Consequently, for integer families, sublevel matrix charts, full matrix charts, sublevel 3-tensor charts, and full 3-tensor charts all coincide with the **Frobenius-stable** subsets of $\mathbb{F}_q^p$.*
*(iii) With $\mathbb{F}_q$-entries allowed, **every** subset of $\mathbb{F}_q^p$ is already a sublevel matrix chart.*

*Proof.* The vanishing ideal $I \subseteq \mathbb{F}_q[\theta]$ of a Frobenius-stable finite set is stable under coefficientwise Frobenius, hence generated by $I \cap \mathbb{F}_p[\theta]$; lift generators to $\mathbb{Z}[\theta]$. Combine with Theorems 1.7 and Corollary 1.4. For (iii), use the vanishing ideal over $\mathbb{F}_q$. $\blacksquare$

**Theorem 1.12 (Uniform-in-$q$ Separation; PROVED; Corollary PROVED MODULO Ax 1968).**
*(a) There is no integer matrix family $M(\theta)$ (one parameter) and $S \subseteq \mathbb{N}$ such that $\{\theta \in \mathbb{F}_q : \operatorname{rank}_{\mathbb{F}_q} M(\theta) \in S\} = (\mathbb{F}_q)^2$ for infinitely many odd $q$.*
*(b) One single-occurrence integer 3-tensor family $T(\theta)$ has $R_{\mathbb{F}_q}(T, r) = (\mathbb{F}_q)^2$ for every $q$ (and every field).*
*(c) Uniformly over all sufficiently large finite fields (equivalently, over pseudofinite fields), full 3-tensor charts are exactly all uniformly definable families (via Ax's theorem, every formula is equivalent to a Boolean combination of $\exists y \, f(\theta, y) = 0$), whereas full matrix charts give only uniformly quantifier-free families.*

*Proof.* (b) Theorem 1.3 applied to $\exists y \, (\theta = y^2)$. (a) For a matrix family with $N$ minors of degree $\le D$, over $\mathbb{F}_q$ with $q > D$ each nonzero minor has $\le D$ roots, so any Boolean combination of their zero sets has size $\le ND$ or $\ge q - ND$, never $(q+1)/2 = |(\mathbb{F}_q)^2|$ for large $q$. (c) Combine Theorem 1.5 with Ax's quantifier elimination for pseudofinite fields. $\blacksquare$

### 1.7 Complete Field-by-Field Dictionary

| Field / Ring $K$ | Sublevel 3-Tensor Charts ($\mathbb{Z}$-families) | Full 3-Tensor Charts | Full Matrix Charts | Complexity / Decidability |
|---|---|---|---|---|
| $\mathbb{C}$ (any ACF) | Constructible over prime field (Chevalley) | Same | Same | Decidable (**PSPACE** / **EXPTIME**) |
| $\mathbb{R}$ (any RCF) | Semialgebraic over $\mathbb{Q}$ (Tarski) | Same | Boolean comb. of zero sets (no $\{\theta > 0\}$) | Decidable (**$\exists\mathbb{R}$**-complete) |
| $\mathbb{Q}_p$ | All $\emptyset$-definable sets (Macintyre) | Same | Boolean comb. of zero sets | Decidable (Ax–Kochen–Ershov) |
| Fixed $\mathbb{F}_q$ | Frobenius-stable subsets (all with $\mathbb{F}_q$-entries) | Same | Same (uniform-in-$q$ gap!) | Finite / **NP**-complete (varying format) |
| $\mathbb{Q}$, number fields $K$ | $\operatorname{Aut}(K)$-invariant c.e. sets | Boolean comb. of c.e. ($k$-c.e. on $\mathbb{N}^p$) | qf sets | $\Sigma_1^0$-complete |
| $\mathbb{Z}$, $\mathcal{O}_K$ | $\operatorname{Aut}(K)$-invariant c.e. sets | Boolean comb. of c.e. | qf (PID); fails if $h_K > 1$ | $\Sigma_1^0$-complete |
| $\mathbb{F}_q(C)$ (global function field) | $\operatorname{End}(K)$-stable c.e. sets ($g \ge 2$: $\operatorname{Aut} + p$-power closed) | Boolean comb. of $\exists$ | qf sets | $\Sigma_1^0$-complete (even parameter-free) |
| $\overline{\mathbb{F}}_p(C)$ | $\exists$-sets over $\mathbb{F}_p$ (with $t$: $\mathbb{F}_p[t]$ definable) | Boolean comb. of $\exists$ | qf sets | Parameter-free: **decidable**; with $t$: $\Sigma_1^0$-complete |
| $\mathbb{C}((t))$ | $\emptyset$-$\exists$ sets | Boolean closure | qf sets | Decidable (AKE) |
| $\mathbb{F}_q((t))$ | $\emptyset$-$\exists$ sets | Boolean closure | qf sets | Parameter-free: decidable (Anscombe–Fehm); with $t$: **OPEN** (decidable under resolution) |
| $\mathbb{C}(t)$ | $\emptyset$-$\exists$ sets | Boolean closure | qf sets | Parameter-free: decidable; with $t$: **OPEN** ($H10(\mathbb{C}(t))$) |

*(Note on $\mathbb{Q}_p$: by Macintyre's quantifier elimination in $L_{\mathrm{ring}} \cup \{P_n\}$, $P_n(x) \iff \exists y \, x = y^n$ and $\neg P_n(x) \iff \bigvee_\lambda \exists y \, (y \ne 0 \wedge x = \lambda y^n)$ over integer coset representatives $\lambda$, so every $\emptyset$-definable set is $\emptyset$-$\exists$-definable.)*

---

## 2. Positive-Characteristic Function Fields, Subring Matiyasevich, and Analytic/Geometric/Partition Rank

### 2.1 Fixed-Format 3-Tensor Rank over Every Function Field of Characteristic $p > 0$

Let $\mathcal{C}_{p,g}$ denote the class of function fields $L = k_0(C)$ of smooth projective geometrically integral curves $C$ of genus $\le g$ over *arbitrary* constant fields $k_0$ of characteristic $p > 0$. By Goel (`[Hexagon 2612.04094]`, Theorem A), for each prime $p$ and genus bound $g \ge 0$ there is a single parameter-free existential formula $\varphi_{p,g}(x, u)$ defining $\mathbb{F}_p[u]$ in every $L \in \mathcal{C}_{p,g}$ for every $u \in L$ transcendental over $k_0$, with witnesses for $x \in \mathbb{F}_p[u]$ lying in $\mathbb{F}_p(u)$. (For $g = 0$, i.e. $k_0(t)$ over any constant field $k_0$ of char $p$, an independent positive-existential interpretation of $\mathbb{F}_p[t]$ is also obtained via the three-condition Artin–Schreier power predicate of `[MathProofs: ArtinSchreierH10]` as repaired in `[MathProofs: RecentResultsCheckedAndExtended]`, and for $\mathbb{F}_q(t)$ by Fehm arXiv:2612.11560.)

**Theorem 2.1 (Uniform Positive-Characteristic Function-Field Tensor Rank; PROVED MODULO Goel Thm A & Demeyer).** *For every prime $p$ and every $g \ge 0$, there exist one fixed-format single-occurrence integer 3-tensor family $T_{p,g}(x, y, u)$ and threshold $r_{p,g} \in \mathbb{N}$ such that for **every** $L \in \mathcal{C}_{p,g}$ (including $\overline{\mathbb{F}}_p(C)$ and $k_0(t)$ for arbitrary $k_0$ of characteristic $p$), every $u \in L$ transcendental over $k_0$, and all $e, n \in \mathbb{N}$:*
$$\operatorname{rank}_L T_{p,g}(u^e, u^n, u) \le r_{p,g} \iff n \in W_e.$$
*Consequently, for every computable $L \in \mathcal{C}_{p,g}$ with a named transcendental $u$, fixed-format 3-tensor rank over $L$ is $\Sigma_1^0$-complete (and undecidable for every $L \in \mathcal{C}_{p,g}$).*

*Proof.* By Demeyer (Invent. Math. 170, 2007), the c.e. relation $\{(T^e, T^n) : n \in W_e\} \subseteq \mathbb{F}_p[T]^2$ is Diophantine over $\mathbb{F}_p[T]$ via a system $E(x, y, \bar{y}, T) = 0$ over $\mathbb{Z}[T]$. Form the parameter-free existential formula
$$\Psi_{p,g}(x, y, u) := \varphi_{p,g}(x, u) \wedge \varphi_{p,g}(y, u) \wedge \exists \bar{y} \Bigl( \bigwedge_i \varphi_{p,g}(y_i, u) \wedge E(x, y, \bar{y}, u) = 0 \Bigr).$$
Since $T \mapsto u$ is an isomorphism $\mathbb{F}_p[T] \cong \mathbb{F}_p[u]$, we have $L \models \Psi_{p,g}(u^e, u^n, u) \iff n \in W_e$ for every $L \in \mathcal{C}_{p,g}$ simultaneously. Apply Theorem 1.3 to $\Psi_{p,g}(x, y, u)$ to obtain $T_{p,g}(x, y, u)$ and $r_{p,g}$. $\blacksquare$

**Theorem 2.2 (Parameter-Free Dichotomy and Uniformity Obstructions in Characteristic $p$; PROVED MODULO Goel Cor B, Thm D & cited MathProofs packages).** *Let $L$ be a field of characteristic $p > 0$ with algebraic part $k_0 := L \cap \overline{\mathbb{F}}_p$, and let $N(k_0)$ be the Steinitz number of $k_0$.*
*(a) **Infinite algebraic part:** If $k_0$ is infinite, then $\operatorname{Th}_\exists(L) = \operatorname{Th}_\exists(k_0) \equiv_T \operatorname{Div}(N(k_0))$ (`[MathProofs: FunctionFieldHilbertTenthFrontierAfterGoel]`, Thm 2). Hence parameter-free fixed-format 3-tensor rank over $\overline{\mathbb{F}}_p(C)$ is **decidable**, whereas naming one transcendental parameter $t$ makes it $\Sigma_1^0$-complete (Theorem 2.1).*
*(b) **Finite algebraic part:** If $k_0 = \mathbb{F}_q$ is finite and $L$ is finitely generated of $\operatorname{trdeg} \ge 1$ (or $M \subseteq L \subseteq M^{\mathrm{perf}}$ for such $M$, or a bounded-genus directed union such as $\mathbb{F}_q(t_1, t_2, \dots)$ or an elliptic isogeny tower), then parameter-free 3-tensor rank over $L$ is $\Sigma_1^0$-complete (via Goel's $\exists u \, (u^q \ne u \wedge \dots)$ trick; `[MathProofs: DefinabilityBeyondFinitelyGeneratedFieldsAfterGoel]`, Cor 2d).*
*(c) **Two sharp non-uniformities:** (i) No single computable reduction from an undecidable set to parameter-free 3-tensor rank works uniformly across all $\mathbb{F}_{p^n}(t)$ for $n$ in a divisibility-cofinal set (since the limit $\overline{\mathbb{F}}_p(t)$ has decidable $\operatorname{Th}_\exists$; `[MathProofs: PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM]`, Thm 3); (ii) No single 3-tensor family $T(x, u)$ can cut out $\mathbb{F}_p[t]$ uniformly across all finite extensions of $\mathbb{F}_p(t)$ inside $\mathbb{F}_p(t)^h \subset \mathbb{F}_p((t))$ (because in any henselian nontrivially valued field, no infinite existentially definable set is discrete, `[MathProofs: DefinabilityBeyondFinitelyGeneratedFieldsAfterGoel]`, Thm 6–7; also by Wood's stability of separably closed fields).*

### 2.2 Every Infinite Subring of a Global Function Field & Characteristic-2 Nuances

Cross-combining pinned Shitov (Theorem 1.9) with `[MathProofs: EveryGlobalFieldDecidabilityAtlasAndSubringMatiyasevichOverFunctionFields]` (Theorems 1–3) yields the complete subring theory for 3-tensor rank in positive characteristic:

**Theorem 2.3 (Subring Tensor-Rank Matiyasevich over Global Function Fields; PROVED MODULO Shitov Thm 2, Goel Thm A, Demeyer).**
*(a) **Uniform subring definition of $\mathbb{F}_p[u]$:** For every prime $p$ and $g \ge 0$, there is a single single-occurrence $\mathbb{F}_p$-tensor family $T_{p,g}^{\mathrm{ring}}(x, u)$ and $r$ such that for every $K \in \mathcal{C}_{p,g}$, **every** subring $R \subseteq K$, and all $x, u \in R$ with $u$ transcendental:*
$$\operatorname{rank}_R T_{p,g}^{\mathrm{ring}}(x, u) \le r \iff x \in \mathbb{F}_p[u].$$
*(b) **Exact enumeration-degree classification:** For every infinite subring $R$ of a global function field $K$ (with code set $R^\circ$), the sublevel 3-tensor rank charts of $R$-families are **exactly** the subsets $Y \subseteq R^m$ with $\ulcorner Y \urcorner \le_e R^\circ$. Fixed-format 3-tensor rank over $R$ is computably isomorphic to the enumeration jump $K_{R^\circ}$: in particular, it is $\Sigma_1^0$-complete for every c.e. subring (including $\mathcal{O}_{K,S}$ for c.e. $S$), satisfies $\operatorname{rank}_{\mathcal{O}_{K,S}} \cong K_{S^\circ}$, and as $R$ varies over infinite subrings of a fixed $K$, the Turing degrees of fixed-format 3-tensor rank over $R$ are **exactly** the cone of all degrees $\ge 0'$.*
*(c) **Parameter-free curve rings & genus $\ge 2$:** If $A$ is a 1-dimensional finitely generated domain of char $p$ containing the constant field $\mathbb{F}_q$ of $\operatorname{Frac}(A)$, then parameter-free 3-tensor rank over $A$ is decidable if $A$ has a maximal ideal with residue field $\mathbb{F}_q$, and $\Sigma_1^0$-complete otherwise (`[MathProofs: PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM]`, Thm 1). For a global function field $K$ of genus $g \ge 2$, the sublevel 3-tensor rank charts of integer families are **exactly** the c.e., $\operatorname{Aut}(K)$-invariant, $p$-th-power-closed subsets of $K^m$.*

*Proof sketch of (a)–(b) and Characteristic-2 / Artin–Schreier Nuances.* To descend Goel's field-level formula $\varphi_{p,g}(x, u)$ to arbitrary subrings $R \subseteq K$, one writes field witnesses as $a_i / b_i$ ($a_i, b_i \in R$) and enforces $b_i \ne 0$ via $b_i c_i = \Gamma(u, s_i)$ using a denominator polynomial $\Gamma(T, s) \in \mathbb{F}_p[T, s]$ that has no root in any $K \in \mathcal{C}_{p,g}$ (by Riemann–Hurwitz) yet has a root modulo every nonzero $\beta \in \mathbb{F}_p[T]$ (by Hensel lifting + CRT). Here characteristic $2$ requires a genuinely distinct algebraic mechanism:
- **Odd $p$:** Choose monic irreducibles $a, b \in \mathbb{F}_p[T]$ of degrees $\ge 2g + 3$ with $\deg a$ even and $a \equiv 1 \pmod b$ (Dirichlet/Kornblum); quadratic reciprocity in $\mathbb{F}_p[T]$ gives $(b/a) = (a/b) = 1$, so $\Gamma(T, s) := (s^2 - a)(s^2 - b)(s^2 - ab)$ has a simple root modulo every irreducible $\pi$. Finite systems combine into one equation via $P^2 - a(u)Q^2 = 0 \iff P = Q = 0$.
- **Characteristic $p = 2$:** Quadratic reciprocity fails, and is replaced by **Artin–Schreier trace additivity**: choose $a, b \in \mathbb{F}_2[T]$ of distinct odd degrees $\ge 2g + 3$ and put
$$\Gamma(T, s) := (s^2 + s + a(T))(s^2 + s + b(T))(s^2 + s + a(T) + b(T)).$$
Each factor defines an Artin–Schreier curve of genus $(\deg c - 1)/2 > g$ (no $K$-point with transcendental $u$), while modulo any irreducible $\pi$ with residue field $F$, $\operatorname{Tr}_{F/\mathbb{F}_2}(a) + \operatorname{Tr}_{F/\mathbb{F}_2}(b) = \operatorname{Tr}_{F/\mathbb{F}_2}(a + b)$ forces at least one trace to vanish, giving a simple root (derivative $1$) that Hensel-lifts. Finite systems combine via the Artin–Schreier norm form $P^2 + PQ + a(u)Q^2 = 0 \iff P = Q = 0$. Similarly, in $\mathbb{F}_q((t))$ the valuation ring uses $y^2 + y = tx^2$ for $p = 2$ in place of $y^2 = 1 + tx^2$ for odd $p$.

Applying Theorem 1.9 to the resulting subring Diophantine definitions yields (a)–(c). $\blacksquare$

### 2.3 Tensor Rank Charts vs. Analytic, Geometric, Slice, and Partition Rank Charts over $\mathbb{F}_q$

Over a finite field $\mathbb{F}_q$ (and its extensions $\mathbb{F}_{q^m}$), 3-tensors carry four other prominent rank notions:
- **Geometric rank** $\mathrm{GR}(T) := \operatorname{codim}_{\overline{\mathbb{F}}_q^{n_1} \times \overline{\mathbb{F}}_q^{n_2}} Z_T$, where $Z_T = \{(x, y) : T(x, y, \cdot) = 0\}$ is the bilinear kernel variety (Kopparty–Moshkovitz–Zuiddam arXiv:2002.09472);
- **Slice rank** $\mathrm{SR}_K(T)$ and **partition rank** $\mathrm{PR}_K(T)$ (minimal decomposition into tensors of the form $u \otimes M$ in any mode);
- **Analytic rank** $\mathrm{AR}_{\mathbb{F}_q}(T) := -\log_q \operatorname{bias}_{\mathbb{F}_q}(T) = -\log_q \bigl( q^{-(n_1 + n_2)} |Z_T(\mathbb{F}_q)| \bigr)$.

Comparing their **chart geometry** (fixed format, varying parameters $\theta$) and **extension behavior** against ordinary tensor rank reveals a sharp structural split:

**Theorem 2.4 (Geometric Rank Charts are Zariski-Closed; PROVED).** *Let $T(\theta)$ be any integer (or $K$-polynomial) family of $n_1 \times n_2 \times n_3$ tensors over an algebraically closed field $\overline{K}$ of any characteristic. For every $r \in \mathbb{N}$, the sublevel geometric-rank chart*
$$\{\theta \in \overline{K}^p : \mathrm{GR}(T(\theta)) \le r\}$$
*is **Zariski-closed** in $\overline{K}^p$ (defined over the prime field for integer families). Consequently, full geometric-rank charts are quantifier-free definable and never $\Sigma_1^0$-hard in fixed format over any field.*

*Proof.* Consider the incidence variety $\mathcal{Z} = \{(\theta, x, y) \in \mathbb{A}^p \times \mathbb{A}^{n_1} \times \mathbb{A}^{n_2} : T(\theta)(x, y, \cdot) = 0\}$ with projection $\pi: \mathcal{Z} \to \mathbb{A}^p$ and zero section $s(\theta) = (\theta, 0, 0)$. For every $\theta \in \overline{K}^p$, the fibre $Z_{T(\theta)} = \pi^{-1}(\theta)$ is defined by bilinear equations, so it is a **bihomogeneous cone**: if $(x, y) \in Z_{T(\theta)}$, then $(\lambda x, \mu y) \in Z_{T(\theta)}$ for all $\lambda, \mu \in \overline{K}$. Therefore every irreducible component of $Z_{T(\theta)}$ passes through $(0, 0)$, which implies that the global dimension equals the local dimension at the origin:
$$\dim Z_{T(\theta)} = \dim_{(0,0)} Z_{T(\theta)} = \dim_{s(\theta)} \pi^{-1}(\theta).$$
By Chevalley's upper semicontinuity theorem for fibre dimension (EGA $\mathrm{IV}_3$, Thm 13.1.3), the map $\theta \mapsto \dim_{s(\theta)} \pi^{-1}(\theta)$ is upper semicontinuous in the Zariski topology on $\mathbb{A}^p$. Hence for every $r \in \mathbb{N}$,
$$\{\theta \in \overline{K}^p : \mathrm{GR}(T(\theta)) \le r\} = \{\theta \in \overline{K}^p : \dim_{s(\theta)} \pi^{-1}(\theta) \ge n_1 + n_2 - r\}$$
is Zariski-closed in $\mathbb{A}^p$ (and stable under $\operatorname{Aut}(\overline{K})$, hence defined over the prime field when $T$ is an integer family). $\blacksquare$

**Theorem 2.5 (Analytic Rank Oscillation Breaks Monotone Chart Laws; Cross-Combined from Tanaka `[Hexagon 2612.03043]` & `[MathProofs: AnalyticRankOfBilinearMaps]`).**
*(a) Ordinary tensor rank charts are **monotone** along field extensions: for $K \subseteq L$, $\operatorname{rank}_L T \le \operatorname{rank}_K T$, so $R_K(T, r) \subseteq R_L(T, r) \cap K^p$. Geometric rank is **constant** along field extensions.*
*(b) By contrast, **analytic rank** is neither monotone nor convergent along finite-field extensions $\mathbb{F}_{q^m}$: extending Tanaka (`[Hexagon 2612.03043]`) to order $3$, `[MathProofs: AnalyticRankOfBilinearMaps]` exhibits an explicit $4 \times 4 \times 4$ tensor $T_0$ over every $\mathbb{F}_q$ whose analytic rank $\mathrm{AR}_{\mathbb{F}_{q^m}}(T_0)$ converges to $4$ along odd $m$ and to $3$ along even $m$. Convergence of $\mathrm{AR}_{\mathbb{F}_{q^m}}(T)$ as $m \to \infty$ holds if and only if a top-dimensional irreducible component of $Z_T$ is defined over $\mathbb{F}_q$ (and always holds if $\mathrm{GR}(T) \le 2$ or some side is $\le 3$). Moreover, for integer 3-tensors, $\limsup_p \mathrm{AR}_{\mathbb{F}_p}(T) - \liminf_p \mathrm{AR}_{\mathbb{F}_p}(T)$ can reach $\mathrm{GR}(T)/3$ (`[MathProofs: GeometricRankIsNPHard]`).*

| Rank Invariant | Fixed-Format Sublevel Chart Geometry | Behavior along $K \subseteq L$ | Varying-Format Complexity |
|---|---|---|---|
| **Tensor rank** $\operatorname{rank}_K$ | $\exists$-definable (universal over every $K$) | Monotone non-increasing | $\exists K$-complete ($\Sigma_1^0$ over $\mathbb{Q}$, **NP** over $\mathbb{F}_q$) |
| **Border rank** $\operatorname{brank}_{\overline{K}}$ | Zariski-closed (quantifier-free) | Constant (over $\overline{K}$) | Decidable over $\overline{K}$ (**PSPACE**); over $\mathbb{Q}$: $\Sigma_1^0$ |
| **Geometric rank** $\mathrm{GR}$ | **Zariski-closed** (Theorem 2.4) | Constant (over $\overline{K}$) | **NP**-hard & **APX**-hard over every field (`[MathProofs: GeometricRankIsNPHard]`) |
| **Slice / Partition rank** $\mathrm{SR}_K, \mathrm{PR}_K$ | $\exists$-definable (c.e. over $\mathbb{Q}$; universality **OPEN**) | Monotone non-increasing | **NP**-hard & **APX**-hard over every field (`[MathProofs: AnalyticRankOverFTwoIsSharpPHardAndPartitionRankIsNPHard]`) |
| **Analytic rank** $\mathrm{AR}_{\mathbb{F}_q}$ | Frobenius-stable over fixed $\mathbb{F}_q$; real-valued | **Oscillates** along $\mathbb{F}_{q^m}$ at $4 \times 4 \times 4$ (Thm 2.5) | **#P**-complete (exact); **NP**-hard ($\mathrm{AR} \le t$ & approx.) |

---

## 3. The Tensor-Native Arithmetical and Analytical Hierarchy & No-Go Boundary

### 3.1 Field-Independent Prenex Transfer

Define a **tensor-prenex $\Sigma_n$-sentence** over a field $K$ to be a sentence of the form
$$\exists c_1 \, \forall c_2 \, \exists c_3 \cdots Q_{n-1} c_{n-1} \, \mathcal{M}(c_1, \dots, c_{n-1}),$$
where each $c_j$ is a finite tuple of variables ranging over $K$, $T(c_1, \dots, c_{n-1})$ is a single-occurrence integer 3-tensor family, and the matrix $\mathcal{M}$ is $[\operatorname{rank}_K T(c) \le r]$ when $n$ is odd and $[\operatorname{rank}_K T(c) > r]$ when $n$ is even (so the last parameter quantifier always alternates with the quantifier hidden inside $\mathcal{M}$). Tensor-prenex $\Pi_n$-sentences are the negations.

**Theorem 3.1 (Field-Independent Prenex Transfer; PROVED, unconditional on `[Hexagon 2612.03193]`).** *For every $n \ge 1$, there are computable maps $\tau$ (prenex $\Sigma_n$-sentences of $L_{\mathrm{ring}} \to$ tensor-prenex $\Sigma_n$-sentences) and $\sigma$ (inverse), **independent of $K$**, such that for every field $K$:*
$$K \models \varphi \iff K \models \tau(\varphi), \qquad K \models \psi \iff K \models \sigma(\psi).$$
*The same holds for $\Pi_n$.*

*Proof.* For $\sigma$, expand $\operatorname{rank}_K T(c) \le r$ as $\exists (u, v, w) \, \sum_{t=1}^r u_t \otimes v_t \otimes w_t = T(c)$ and $\operatorname{rank}_K T(c) > r$ as its negation $\forall (u, v, w) \, [\dots]$. The added quantifier block is opposite to $Q_{n-1}$, yielding a prenex $\Sigma_n$-sentence.

For $\tau$, let $\varphi = \exists x_1 \forall x_2 \dots Q_n x_n \, \psi(x)$ with $\psi$ quantifier-free. If $n$ is odd ($Q_n = \exists$), then $\exists x_n \, \psi(c, x_n)$ is $\emptyset$-$\exists$-definable in $c = (x_1, \dots, x_{n-1})$, so Theorem 1.3 produces $T_\psi(c)$ and $r$ (depending only on $\psi$) such that $K \models \exists x_n \, \psi(c, x_n) \iff \operatorname{rank}_K T_\psi(c) \le r$ for every field $K$. If $n$ is even ($Q_n = \forall$), write $\forall x_n \, \psi \iff \neg \exists x_n \, \neg \psi$ and apply Theorem 1.3 to $\exists x_n \, \neg \psi$, yielding $\operatorname{rank}_K T_{\neg \psi}(c) > r'$. $\blacksquare$

**Corollary 3.2 (Climbing vs. Collapse; PROVED MODULO cited prenex theorems).**
*(a) **Number fields & $\mathbb{Q}$:** For $K = \mathbb{Q}$ or any number field, true tensor-prenex $\Sigma_n$-sentences over $K$ are $\Sigma_n^0$-complete (and $\Pi_n$ are $\Pi_n^0$-complete) for every $n \ge 1$, by Theorem 3.1 and `[MathProofs: PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy]` (Thm 2.1, resting on Bhargava–Burungale and Koenigsmann). Over $\mathbb{Q}$, the same holds with parameters quantified over $\mathbb{N}$ (since both $\mathbb{N}$ and $\mathbb{Q} \setminus \mathbb{N}$ are Diophantine in $\mathbb{Q}$, so relativizations absorb into the existential or universal matrix without adding quantifier alternations).*
*(b) **Global function fields:** For every global function field $K = \mathbb{F}_q(C)$, true tensor-prenex $\Sigma_n$-sentences over $K$ are $\Sigma_n^0$-complete for every $n \ge 1$, by Theorem 3.1 and `[MathProofs: PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM]` (Thm 7, modulo Goel Thm C). Notably, parameter-free $\Sigma_n$-definable subsets of $K^m$ jump from $\operatorname{End}(K)$-stable c.e. sets at $n = 1$ to $\operatorname{Aut}(K)$-invariant $\Sigma_n^0$ sets for all $n \ge 2$.*
*(c) **Collapse:** Over $\mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \mathbb{F}_q$ (and any ACF, RCF, or $p$-adically closed field), every tensor-prenex level is decidable (Tarski, Ax–Kochen–Ershov, finiteness).*

### 3.2 Rice-Type Chart Transfer and Explicit Natural Complete Problems

For a 1-parameter integer 3-tensor family $T(x)$ and $r \in \mathbb{N}$, set $\mathrm{Ch}(T, r) := \{x \in \mathbb{N} : \operatorname{rank}_{\mathbb{Q}} T(x) \le r\}$.

**Theorem 3.3 (Rice-Type Chart Transfer; PROVED MODULO MRDP & Bhargava–Burungale).** *There is a fixed-format single-occurrence integer 3-tensor family $T_U(e, x)$ and $r_U \in \mathbb{N}$ such that $\operatorname{rank}_{\mathbb{Q}} T_U(e, x) \le r_U \iff x \in W_e$ for all $e, x \in \mathbb{N}$. Consequently, for every property $\mathcal{P}$ of c.e. subsets of $\mathbb{N}$,*
$$\{(T, r) : \mathrm{Ch}(T, r) \in \mathcal{P}\} \equiv_m \{e \in \mathbb{N} : W_e \in \mathcal{P}\},$$
*with hardness already on the single family $x \mapsto T_U(e, x)$.*

*Proof.* By MRDP, Lagrange's four-square theorem, and Bhargava–Burungale ($\mathbb{Z}$ Diophantine in $\mathbb{Q}$), $\{(e, x) \in \mathbb{N}^2 : x \in W_e\}$ is $\mathbb{Z}$-Diophantine in $\mathbb{Q}^2$. Apply Theorem 1.3 to get $T_U(e, x)$ and $r_U$. The upper bound $\le_m$ is immediate since $\mathrm{Ch}(T, r)$ is uniformly c.e. from $(T, r)$. $\blacksquare$

**Corollary 3.4 (Natural Complete Problems across the Arithmetical Hierarchy; PROVED, $\mathrm{low}_n/\mathrm{high}_n$ modulo Soare).** *The following tensor-rank chart problems over $\mathbb{Q}$ are many-one complete for the stated classes:*
- **$\Pi_1^0$-complete:** $\mathrm{Ch}(T, r) = \emptyset$ ("the family never attains rank $\le r$ over $\mathbb{Q}$").
- **$\Sigma_2^0$-complete:** $\mathrm{Ch}(T, r)$ is finite, equivalently $\liminf_{x \to \infty} \operatorname{rank}_{\mathbb{Q}} T(x) > r$.
- **$\Pi_2^0$-complete:** $\mathrm{Ch}(T, r)$ is infinite ($\liminf \le r$); $\mathrm{Ch}(T, r) = \mathbb{N}$ (total); and **field-dependence throughout a family**, $\{T : \operatorname{rank}_{\mathbb{Q}} T(x) = \operatorname{rank}_{\mathbb{R}} T(x) \text{ for all } x \in \mathbb{N}\}$.
  *(Proof of field-dependence: upper bound is $\forall x \, [\operatorname{rank}_{\mathbb{Q}} T(x) \le \operatorname{rank}_{\mathbb{R}} T(x)]$, where $\operatorname{rank}_{\mathbb{R}} T(x)$ is computable by Tarski, hence $\Pi_2^0$. Hardness from $\mathrm{Tot}$: apply Theorem 1.3 to $G_e(x, y, z) = F_e(x, y)(z^2 - 2) = 0$, where $F_e(x, y) = 0$ defines $x \in W_e$ over $\mathbb{Q}$. Over $\mathbb{R}$, $z = \sqrt{2}$ always solves $G_e = 0$, so $\operatorname{rank}_{\mathbb{R}} T(x) = r$, whereas over $\mathbb{Q}$, $\operatorname{rank}_{\mathbb{Q}} T(x) = r \iff x \in W_e$.)*
- **$\Sigma_3^0$-complete:** $\mathrm{Ch}(T, r)$ is cofinite ($\limsup_{x \to \infty} \operatorname{rank}_{\mathbb{Q}} T(x) \le r$); $\mathrm{Ch}(T, r)$ is decidable; and **convergence of the rank sequence** $\{T : \lim_{x \to \infty} \operatorname{rank}_{\mathbb{Q}} T(x) \text{ exists}\}$ (hardness from $\mathrm{Cof}$ via $W_{e'} = \{2x\} \cup \{2x+1 : x \in W_e\}$).
- **$\Sigma_4^0$-complete:** $\mathrm{Ch}(T, r) \equiv_T \emptyset'$ (Turing-complete rank chart).
- **$\Sigma_{n+3}^0$-complete / $\Sigma_{n+4}^0$-complete (all $n \ge 0$):** $\mathrm{Ch}(T, r)$ is $\mathrm{low}_n$ / $\mathrm{high}_n$.

### 3.3 The Analytical Level $\Sigma_1^1$: Three Distinct Tensor Realizations

**Theorem 3.5 (Low-Rank Chains over $\mathbb{Q}$ and Global Function Fields; PROVED MODULO MRDP, Bhargava–Burungale / Goel Thm C, Kleene).** *Over $K = \mathbb{Q}$ (or any global function field), there exist a fixed single-occurrence integer family $T_*(k, a, x, y)$ and $r_*$ such that for a fixed $k_0$, the low-rank chain problem*
$$\{a \in \mathbb{N} : \exists c_0, c_1, c_2, \dots \in K \text{ with } \operatorname{rank}_K T_*(k_0, a, c_i, c_{i+1}) \le r_* \text{ for all } i \ge 0\}$$
*is **$\Sigma_1^1$-complete**, and its complement (well-foundedness of the low-rank step relation) is **$\Pi_1^1$-complete**. Moreover, there exist solvable instances with no hyperarithmetical chain, while every solvable instance admits a chain of hyperdegree $< \mathcal{O}$ (Gandy basis).*

*Proof.* Upper bound: a sequence $(c_i) \in K^{\mathbb{N}}$ is coded by $f \in \mathbb{N}^{\mathbb{N}}$, and $\forall i \, \exists (\text{rank-}r_* \text{ decomposition})$ is arithmetical in $f$. For hardness, by Kleene's chain normal form, every $\Sigma_1^1$ set has the form $\{a : R_{k,a} \text{ has an infinite chain}\}$ where $R_{k,a} = \{(x, y) \in \mathbb{N}^2 : \langle a, x, y \rangle \in W_k\}$ (coding one-step extensions in a computable tree $\mathrm{Tr}_a$). Over $\mathbb{Q}$, $A = \{(k, a, x, y) \in \mathbb{N}^4 : \langle a, x, y \rangle \in W_k\}$ is $\mathbb{Z}$-Diophantine in $\mathbb{Q}^4$; Theorem 1.3 gives $T_*$ and $r_*$, forcing any low-rank chain in $\mathbb{Q}$ to lie in $\mathbb{N}$ and trace an $R_{k,a}$-chain. (Over a global function field, use Theorem 2.1 with $x = u^{c_i}$ and `[MathProofs: PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM]`, Thm 7.) Chains and sequences of decompositions are computably interconvertible, transferring Kleene's non-hyperarithmetical branch theorem and Gandy's basis theorem. $\blacksquare$

Cross-combining pinned Shitov (Theorem 1.9) with analytic-complete rings yields two *single-tensor* (chain-free!) $\Sigma_1^1$-complete realizations:

**Theorem 3.6 (Single-Tensor $\Sigma_1^1$-Completeness over Entire Functions and Witt Vectors; PROVED MODULO Shitov Thm 2 & cited MathProofs packages).**
*(a) **Entire functions $\mathcal{O}(\mathbb{C}^2)$:** Since $\mathcal{O}(\mathbb{C}^2)$ is an integral domain and Hilbert's tenth problem over $\mathcal{O}(\mathbb{C}^2)$ with a single explicit computable entire coefficient (e.g., a sum of three linear exponentials) is $\Sigma_1^1$-complete (`[MathProofs: OneEntireCoefficientForAnalyticCompleteness]`, `[MathProofs: ThreeLinearExponentialsForAnalyticCompleteness]`), fixed-format 3-tensor rank over $\mathcal{O}(\mathbb{C}^2)$ with one named entire coefficient is **$\Sigma_1^1$-complete**.*
*(b) **Witt vectors $W(\mathbb{Z})$ and $W(\mathbb{Z}_p)$ with a single Frobenius operator $F_m$ ($m \ge 2$):** Both $W(\mathbb{Z})$ and $W(\mathbb{Z}_p)$ are integral domains. By `[MathProofs: WittFrobeniusThresholdAndRandomConics]` (closing `[MathProofs: FrobeniusAloneOverWittVectors]`), Diophantine solvability with a single Frobenius operator $F_m$ ($m \ge 2$) is $\Sigma_1^1$-complete over $W(\mathbb{Z})$, decidable over $W(\mathbb{Z}_p)$ when $m = p^k$, and $\Pi_1^0$-complete over $W(\mathbb{Z}_p)$ otherwise. Applying Theorem 1.9 to the algebraic equations coupled with $y = F_m(x)$ shows that deciding $\exists x \, [\operatorname{rank}_{W(R)} T(x, F_m(x)) \le r]$ is **$\Sigma_1^1$-complete** over $W(\mathbb{Z})$, **decidable** over $W(\mathbb{Z}_p)$ if $m = p^k$, and **$\Pi_1^0$-complete** over $W(\mathbb{Z}_p)$ otherwise.*

### 3.4 The No-Go Theorem for Parameter-Free Asymptotic Rank and Vacuity

**Theorem 3.7 (No-Go Theorem for Asymptotic Rank over $\mathbb{Q}$; PROVED, ALREADY KNOWN in substance via Schönhage).** *For every rational 3-tensor $T \in \mathbb{Q}^a \otimes \mathbb{Q}^b \otimes \mathbb{Q}^c$, the asymptotic rank $\widetilde{R}_K(T) := \lim_{n \to \infty} \operatorname{rank}_K(T^{\otimes n})^{1/n}$ is identical for $K = \mathbb{Q}$, every number field $L$, $\overline{\mathbb{Q}}$, and $\mathbb{C}$:*
$$\widetilde{R}_{\mathbb{Q}}(T) = \widetilde{R}_L(T) = \widetilde{R}_{\overline{\mathbb{Q}}}(T) = \widetilde{R}_{\mathbb{C}}(T).$$
*Consequently, no parameter-free question about asymptotic rank of rational tensors can encode $H10(\mathbb{Q})$ or climb the arithmetical hierarchy. Its placement is $\widetilde{R}(T) < q \in \Sigma_1^0$ and $\widetilde{R}(T) \le q \in \Pi_2^0$ (decidability **OPEN**).*

*Proof.* By submultiplicativity and Fekete's lemma, $\widetilde{R}_K(T) = \inf_n \operatorname{rank}_K(T^{\otimes n})^{1/n}$.
1. Let $L/\mathbb{Q}$ be a number field of degree $d$ with $\mathbb{Q}$-basis $\omega_1, \dots, \omega_d$. Given $T = \sum_{i=1}^s u_i \otimes v_i \otimes w_i$ over $L$, expand $u_i = \sum_\alpha \omega_\alpha u_{i\alpha}$ ($u_{i\alpha} \in \mathbb{Q}^a$), and similarly for $v_i, w_i$. Applying $\operatorname{Tr}_{L/\mathbb{Q}}$ entrywise yields $d \cdot T = \sum_{i=1}^s (U_i \otimes V_i \otimes W_i)(t_L)$, where $(t_L)_{\alpha\beta\gamma} = \operatorname{Tr}_{L/\mathbb{Q}}(\omega_\alpha \omega_\beta \omega_\gamma)$ and $U_i e_\alpha = u_{i\alpha}$. Hence $\operatorname{rank}_{\mathbb{Q}}(T) \le c_L \operatorname{rank}_L(T)$ with $c_L := \operatorname{rank}_{\mathbb{Q}}(t_L)$. Applying this to $T^{\otimes n}$ and taking $n$-th roots gives $\widetilde{R}_{\mathbb{Q}}(T) \le \widetilde{R}_L(T) \le \widetilde{R}_{\mathbb{Q}}(T)$.
2. For each $n$, an optimal $\overline{\mathbb{Q}}$-decomposition of $T^{\otimes n}$ lives over some finite extension $L_n / \mathbb{Q}$, so $\widetilde{R}_{\mathbb{Q}}(T) = \widetilde{R}_{L_n}(T) \le \operatorname{rank}_{\overline{\mathbb{Q}}}(T^{\otimes n})^{1/n}$; taking $\inf_n$ gives $\widetilde{R}_{\mathbb{Q}}(T) = \widetilde{R}_{\overline{\mathbb{Q}}}(T)$.
3. For a $\overline{\mathbb{Q}}$-tensor, the variety of rank-$s$ decompositions is defined over $\overline{\mathbb{Q}}$, so it has a $\overline{\mathbb{Q}}$-point iff it has a $\mathbb{C}$-point (Nullstellensatz); thus $\operatorname{rank}_{\overline{\mathbb{Q}}}(T^{\otimes n}) = \operatorname{rank}_{\mathbb{C}}(T^{\otimes n})$.
4. Finally, $\widetilde{R}(T) < q \iff \exists n \, \operatorname{rank}_{\mathbb{C}}(T^{\otimes n}) < q^n$ ($\Sigma_1^0$, since each $\operatorname{rank}_{\mathbb{C}}$ test is decidable), and $\widetilde{R}(T) \le q \iff \forall k \, \widetilde{R}(T) < q + 1/k$ ($\Pi_2^0$). $\blacksquare$

*Remark (Vacuity Boundary).* Theorems 3.1, 3.3, and 3.5 hold verbatim for *any* problem class with a field-uniform, parameter-preserving $\exists$-compiler (rank-$3$ matrix completion, point-degree-$3$ incidence realizability, or H10 itself). The arithmetical and analytical climbing belongs to the ground field or ring, not to tensors per se.

---

## 4. Algebraic Border Rank and Real / $p$-adic Topological Border-Rank Charts

### 4.1 Algebraic Border Rank

Let $\operatorname{brank}_{\overline{K}} T \le r$ mean membership in the Zariski-closed secant variety $\sigma_r \subseteq \overline{K}^{a_1 \times \dots \times a_d}$.

**Theorem 4.1 (Algebraic Border-Rank Charts; PROVED).** *Over every field $K$ and in every order $d \ge 2$:*
*(a) Sublevel algebraic border-rank charts of integer families are **exactly** the Zariski-closed sets $Z(F)(K)$ over the prime ring; full algebraic border-rank charts are **exactly** the quantifier-free $\emptyset$-definable sets.*
*(b) For every family $T(\theta)$, $\{\theta : \operatorname{brank}_{\overline{K}} T(\theta) \le r\} \supseteq \overline{R_K(T, r)}^{\mathrm{Zar}}$, and the inclusion can be strict (e.g. $W = e_2 e_1 e_1 + e_1 e_2 e_1 + e_1 e_1 e_2$ has $\operatorname{rank}_K W = 3$ and $\operatorname{brank}_{\overline{K}} W = 2$, so at $r = 2$ the rank chart is $\emptyset$ while the border chart is all of $K^p$; similarly $T(\theta) = W + \theta e_2 e_2 e_2$ has real rank-$2$ chart $\{\theta > 0\}$ and complex border-rank-$2$ chart $\mathbb{R}$).*

*Proof.* (a, $\subseteq$) Pull back $\sigma_r$, which is defined over the prime field. (a, $\supseteq$) Pad Theorem 1.7 with $\otimes e_1^{\otimes(d-2)}$, since $\operatorname{brank}_{\overline{K}}(M \otimes e_1^{\otimes(d-2)}) = \operatorname{rank}_K M$. (b) Immediate from the examples. $\blacksquare$

Thus algebraic border-rank charts are *not* closures of rank charts; the existential quantifier of order-$3$ tensor rank lives precisely in the gap $\operatorname{rank}_K T - \operatorname{brank}_{\overline{K}} T$.

### 4.2 Real and $p$-adic Topological Border-Rank Charts

Now let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ equipped with its Euclidean (resp. $p$-adic) topology. Define the **topological border rank** $\operatorname{brank}_K T$ to be the least $r \in \mathbb{N}$ such that $T$ lies in the topological closure of $\{S \in K^{a \times b \times c} : \operatorname{rank}_K S \le r\}$. Since the set of rank-$\le r$ tensors is $\emptyset$-definable over $K$, its topological closure is a closed $\emptyset$-definable set (closed semialgebraic over $\mathbb{Q}$ when $K = \mathbb{R}$, by Tarski–Seidenberg; closed $\emptyset$-definable when $K = \mathbb{Q}_p$, by Macintyre). Consequently, every sublevel topological border-rank chart $\{\theta \in K^p : \operatorname{brank}_K T(\theta) \le r\}$ of an integer family is a **closed $\emptyset$-definable subset of $K^p$**.

Previously, it was known only that single sets $\{f(\theta) \ge 0\}$ (over $\mathbb{R}$) and $\{f(\theta) \in (\mathbb{Q}_p)^2\}$ (over $\mathbb{Q}_p$) are topological border-rank charts (via the $2 \times 2 \times 2$ family with slices $I_2$ and $\begin{pmatrix} 0 & 1 \\ f(\theta) & 0 \end{pmatrix}$), while intersections and unions were left open because border rank is not additive under direct sums in general. We now resolve **all finite intersections (all basic closed semialgebraic sets)** and **all pairwise disjunctions (producing non-basic closed semialgebraic sets)** over both $\mathbb{R}$ and $\mathbb{Q}_p$.

**Lemma 4.2 (Closedness of Split Polynomials; PROVED).** *For $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ and any $d \ge 1$, the set $\mathcal{S}_d(K) \subseteq K^d$ of coefficient tuples $(a_0, \dots, a_{d-1})$ of monic polynomials $\lambda^d + \sum_{j=0}^{d-1} a_j \lambda^j \in K[\lambda]$ that split completely into linear factors over $K$ is **closed** in the topology of $K^d$.*

*Proof.* Let $P_n(\lambda) = \prod_{j=1}^d (\lambda - \alpha_{n,j}) \to P(\lambda)$ in $K[\lambda]$ with $\alpha_{n,j} \in K$. Since the coefficients of $P_n$ converge, they are uniformly bounded in $|\cdot|_K$. By the standard root bound ($|\alpha_{n,j}|_K \le 1 + \max_i |a_{n,i}|_K$ over $\mathbb{R}$, and $|\alpha_{n,j}|_p \le \max(1, \max_i |a_{n,i}|_p)$ over $\mathbb{Q}_p$), all roots $\alpha_{n,j}$ lie in a fixed closed ball of $K$, which is **compact** (Heine–Borel for $\mathbb{R}$; compactness of $p^{-N}\mathbb{Z}_p$ for $\mathbb{Q}_p$). Passing to a subsequence, $(\alpha_{n,1}, \dots, \alpha_{n,d}) \to (\alpha_1, \dots, \alpha_d) \in K^d$, and by continuity of the Vieta map, $P(\lambda) = \prod_{j=1}^d (\lambda - \alpha_j)$ splits completely over $K$. $\blacksquare$

**Theorem 4.3 (All Basic Closed Semialgebraic Sets and $p$-adic Intersections are Topological Border-Rank Charts; PROVED).**
*(a) Over $K = \mathbb{R}$, **every basic closed semialgebraic set** defined over $\mathbb{Q}$,*
$$S = \{\theta \in \mathbb{R}^p : f_1(\theta) \ge 0 \wedge \dots \wedge f_k(\theta) \ge 0\} \qquad (f_1, \dots, f_k \in \mathbb{Z}[\theta]),$$
*is a real topological border-rank chart $\{\theta \in \mathbb{R}^p : \operatorname{brank}_{\mathbb{R}} T(\theta) \le 2k\}$ of an explicit $2k \times 2k \times 2k$ integer 3-tensor family $T(\theta)$.*
*(b) Over $K = \mathbb{Q}_p$, the **exact same** family $T(\theta)$ satisfies*
$$\{\theta \in \mathbb{Q}_p^p : \operatorname{brank}_{\mathbb{Q}_p} T(\theta) \le 2k\} = \{\theta \in \mathbb{Q}_p^p : f_1(\theta) \in (\mathbb{Q}_p)^2 \wedge \dots \wedge f_k(\theta) \in (\mathbb{Q}_p)^2\}.$$
*More generally, for any $m \ge 2$ with $p \equiv 1 \pmod m$ (so $\mu_m \subset \mathbb{Q}_p$), replacing each $2 \times 2$ block by the $m \times m$ companion matrix of $\lambda^m - f_i(\theta)$ realizes every finite intersection $\bigcap_{i=1}^k \{f_i(\theta) \in P_m(\mathbb{Q}_p)\}$ as $\{\theta : \operatorname{brank}_{\mathbb{Q}_p} T(\theta) \le mk\}$.*

*Proof.* For $i = 1, \dots, k$, let $T_i(\theta) \in K^2 \otimes K^2 \otimes K^2$ have the two slices
$$A_i = I_2 = \begin{pmatrix} 1 & 0 \\ 0 & 1 \end{pmatrix}, \qquad B_i(\theta) = \begin{pmatrix} 0 & 1 \\ f_i(\theta) & 0 \end{pmatrix},$$
and define the block-diagonal direct sum $T(\theta) := \bigoplus_{i=1}^k T_i(\theta) \in K^{2k} \otimes K^{2k} \otimes K^{2k}$, with slices $X_1, Y_1, \dots, X_k, Y_k$, where $X_i$ has $I_2$ in block $i$ and $Y_i$ has $B_i(\theta)$ in block $i$.

($\supseteq$) Suppose $f_i(\theta) \in K^2$ for all $i$ (meaning $f_i(\theta) \ge 0$ for $K = \mathbb{R}$, and $f_i(\theta) \in (\mathbb{Q}_p)^2$ for $K = \mathbb{Q}_p$). If $f_i(\theta) \ne 0$, then $B_i(\theta)$ has two distinct eigenvalues $\pm \sqrt{f_i(\theta)} \in K$, so $B_i(\theta)$ is $K$-diagonalizable and $\operatorname{rank}_K T_i(\theta) = 2$. If $f_i(\theta) = 0$, then $B_i(\theta) = \lim_{n \to \infty} \begin{pmatrix} 0 & 1 \\ \varepsilon_n^2 & 0 \end{pmatrix}$ (with $\varepsilon_n = 1/n$ over $\mathbb{R}$, $\varepsilon_n = p^n$ over $\mathbb{Q}_p$), each of rank $2$, so $\operatorname{brank}_K T_i(\theta) \le 2$. By subadditivity of topological border rank under direct sums (if $T_i^{(n)} \to T_i$ with $\operatorname{rank}_K T_i^{(n)} \le 2$, then $\bigoplus_i T_i^{(n)} \to \bigoplus_i T_i$ with rank $\le 2k$), we obtain $\operatorname{brank}_K T(\theta) \le 2k$.

($\subseteq$) Suppose $\operatorname{brank}_K T(\theta) \le 2k$, so there is a sequence $T^{(n)} \to T(\theta)$ in $K^{2k \times 2k \times 2k}$ with $\operatorname{rank}_K T^{(n)} \le 2k$. Let $X_1^{(n)}, Y_1^{(n)}, \dots, X_k^{(n)}, Y_k^{(n)}$ be the slices of $T^{(n)}$, and put $S_0^{(n)} := \sum_{i=1}^k X_i^{(n)}$. Since $S_0^{(n)} \to \sum_{i=1}^k X_i = I_{2k}$, for all sufficiently large $n$ the matrix $S_0^{(n)}$ is invertible. Write $T^{(n)} = \sum_{j=1}^{2k} a_j^{(n)} \otimes b_j^{(n)} \otimes c_j^{(n)}$ over $K$, and form the $2k \times 2k$ matrices $P_n = [a_1^{(n)}, \dots, a_{2k}^{(n)}]$ and $Q_n = [b_1^{(n)}, \dots, b_{2k}^{(n)}]$. Every slice $M^{(n)}$ in the span of the slices of $T^{(n)}$ has the form $P_n D^{(n)} Q_n^\top$ with $D^{(n)}$ diagonal over $K$. Since $S_0^{(n)} = P_n D_0^{(n)} Q_n^\top$ is invertible ($2k \times 2k$), the $2k \times 2k$ matrices $P_n, D_0^{(n)}, Q_n^\top$ are all invertible! Therefore, for every $i = 1, \dots, k$,
$$(S_0^{(n)})^{-1} Y_i^{(n)} = Q_n^{-\top} (D_0^{(n)})^{-1} D_{Y_i}^{(n)} Q_n^\top$$
is $K$-diagonalizable, so its characteristic polynomial lies in $\mathcal{S}_{2k}(K)$. As $n \to \infty$, $(S_0^{(n)})^{-1} Y_i^{(n)} \to I_{2k}^{-1} Y_i = Y_i$. By Lemma 4.2, the characteristic polynomial $\chi_{Y_i}(\lambda) = \lambda^{2k-2}(\lambda^2 - f_i(\theta))$ lies in $\mathcal{S}_{2k}(K)$. Hence $\lambda^2 - f_i(\theta)$ splits over $K$, i.e., $f_i(\theta) \in K^2$, for every $i = 1, \dots, k$.

The $m \times m$ companion-matrix version for $P_m(\mathbb{Q}_p)$ when $p \equiv 1 \pmod m$ follows identically, since $\lambda^m - f_i(\theta)$ splits completely over $\mathbb{Q}_p$ iff $f_i(\theta) \in P_m(\mathbb{Q}_p)$ when $\mu_m \subset \mathbb{Q}_p$. $\blacksquare$

We now go **strictly beyond basic closed sets** by proving exact additivity of topological border rank on pairs of quadratic field extensions:

**Theorem 4.4 (Pairwise Non-Basic Disjunctions via $\operatorname{brank}_K(K_1 \times K_2) = 6$; PROVED).**
*(a) Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, and let $K_1 = K(\sqrt{d_1})$ and $K_2 = K(\sqrt{d_2})$ be quadratic field extensions of $K$ ($d_1, d_2 \in K \setminus K^2$). Then the multiplication tensor $\langle K_1 \times K_2 \rangle_K \in K^4 \otimes K^4 \otimes K^4$ satisfies*
$$\operatorname{brank}_K\bigl(\langle K_1 \times K_2 \rangle_K\bigr) = 6.$$
*(b) Consequently, for any $f_1, f_2 \in \mathbb{Z}[\theta]$, the $4 \times 4 \times 4$ integer family $T(\theta) = T_1(f_1(\theta)) \oplus T_2(f_2(\theta))$ has topological border-rank-$5$ chart*
$$\{\theta \in \mathbb{R}^p : \operatorname{brank}_{\mathbb{R}} T(\theta) \le 5\} = \{\theta \in \mathbb{R}^p : f_1(\theta) \ge 0 \vee f_2(\theta) \ge 0\}$$
*over $\mathbb{R}$ (realizing non-basic closed semialgebraic sets such as $\{x \ge 0 \vee y \ge 0\} \subset \mathbb{R}^2$), and*
$$\{\theta \in \mathbb{Q}_p^p : \operatorname{brank}_{\mathbb{Q}_p} T(\theta) \le 5\} = \{\theta \in \mathbb{Q}_p^p : f_1(\theta) \in (\mathbb{Q}_p)^2 \vee f_2(\theta) \in (\mathbb{Q}_p)^2\}$$
*over $\mathbb{Q}_p$.*

*Proof.* (a) Clearly $\operatorname{brank}_K(\langle K_1 \times K_2 \rangle_K) \le \operatorname{rank}_K(\langle K_1 \rangle_K) + \operatorname{rank}_K(\langle K_2 \rangle_K) = 3 + 3 = 6$. Suppose for contradiction that there is a sequence $T^{(n)} \to T := \langle K_1 \times K_2 \rangle_K$ in $K^{4 \times 4 \times 4}$ with $\operatorname{rank}_K T^{(n)} \le 5$. Write $T^{(n)} = \sum_{j=1}^5 u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)}$.

For each $n$, choose a $3$-dimensional $K$-subspace $H_n \subseteq \ker(w_5^{(n)}) \subset (K^4)^*$. Since $K \in \{\mathbb{R}, \mathbb{Q}_p\}$ is locally compact, the Grassmannian $\mathrm{Gr}(3, 4)(K) \cong \mathbb{P}^3(K)$ is **compact**. Passing to a subsequence, $H_n \to H \in \mathrm{Gr}(3, 4)(K)$.

Identify $(K^4)^* \cong K_1 \times K_2$ so that the slice of $T$ at $\xi = (\xi_1, \xi_2) \in K_1 \times K_2$ is the $4 \times 4$ multiplication matrix $T(\xi) = \operatorname{diag}(M_{\xi_1}, M_{\xi_2})$. Since $\operatorname{char} K = 0$, the trace pairing $(\alpha, \xi) \mapsto \operatorname{Tr}_{K_1/K}(\alpha_1 \xi_1) + \operatorname{Tr}_{K_2/K}(\alpha_2 \xi_2)$ is nondegenerate on $K_1 \times K_2$. Thus the $K$-hyperplane $H$ has the form
$$H = \{(\xi_1, \xi_2) \in K_1 \times K_2 : \operatorname{Tr}_{K_1/K}(\alpha_1 \xi_1) + \operatorname{Tr}_{K_2/K}(\alpha_2 \xi_2) = 0\}$$
for some $(\alpha_1, \alpha_2) \ne (0, 0)$. We exhibit $s_0, y \in H$ such that $T(s_0)$ is invertible (i.e., $s_{0,1} \ne 0$ and $s_{0,2} \ne 0$) and $T(s_0)^{-1} T(y)$ has a characteristic polynomial that does **not** split completely over $K$:
- **Case 1 ($\alpha_1 = 0, \alpha_2 \ne 0$):** Take $s_0 = (1, \alpha_2^{-1}\sqrt{d_2}) \in H$ (since $\operatorname{Tr}(\sqrt{d_2}) = 0$) and $y = (\sqrt{d_1}, 0) \in H$. Then $s_0^{-1} y = (\sqrt{d_1}, 0)$, so $\chi_{T(s_0)^{-1} T(y)}(\lambda) = \lambda^2 (\lambda^2 - d_1) \notin \mathcal{S}_4(K)$.
- **Case 2 ($\alpha_2 = 0, \alpha_1 \ne 0$):** Symmetrically, take $s_0 = (\alpha_1^{-1}\sqrt{d_1}, 1)$ and $y = (0, \sqrt{d_2})$.
- **Case 3 ($\alpha_1 \ne 0$ and $\alpha_2 \ne 0$):** Take $s_0 = (\alpha_1^{-1}\sqrt{d_1}, \alpha_2^{-1}\sqrt{d_2}) \in H$ (both coordinates nonzero, traces $0$) and $y = (\alpha_1^{-1}, -\alpha_2^{-1}) \in H$ (since $\operatorname{Tr}(1) + \operatorname{Tr}(-1) = 2 - 2 = 0$). Then
  $$s_0^{-1} y = \Bigl(\frac{\sqrt{d_1}}{d_1}, \; -\frac{\sqrt{d_2}}{d_2}\Bigr),$$
  whose multiplication matrix $T(s_0)^{-1} T(y)$ has characteristic polynomial $(\lambda^2 - d_1^{-1})(\lambda^2 - d_2^{-1}) \notin \mathcal{S}_4(K)$ (as $d_1, d_2 \notin K^2$).

Since $H_n \to H$, choose $s_0^{(n)}, y^{(n)} \in H_n$ with $s_0^{(n)} \to s_0$ and $y^{(n)} \to y$. Because $w_5^{(n)}$ vanishes on $H_n$, both $T^{(n)}(s_0^{(n)})$ and $T^{(n)}(y^{(n)})$ are $K$-linear combinations of the **four** rank-$1$ matrices $u_j^{(n)} (v_j^{(n)})^\top$ ($j = 1, 2, 3, 4$). For all sufficiently large $n$, $T^{(n)}(s_0^{(n)}) \to T(s_0)$ is invertible ($4 \times 4$), so $\{u_1^{(n)}, \dots, u_4^{(n)}\}$ and $\{v_1^{(n)}, \dots, v_4^{(n)}\}$ are bases of $K^4$, and $(T^{(n)}(s_0^{(n)}))^{-1} T^{(n)}(y^{(n)})$ is **$K$-diagonalizable**. Hence its characteristic polynomial lies in $\mathcal{S}_4(K)$. Passing to $n \to \infty$, Lemma 4.2 forces $\chi_{T(s_0)^{-1} T(y)} \in \mathcal{S}_4(K)$, a contradiction.

(b) If $f_1(\theta) \in K^2$, then $\operatorname{brank}_K T_1(f_1(\theta)) \le 2$ and $\operatorname{brank}_K T_2(f_2(\theta)) \le 3$, so $\operatorname{brank}_K T(\theta) \le 5$; symmetrically if $f_2(\theta) \in K^2$. If neither $f_1(\theta)$ nor $f_2(\theta)$ is a square in $K$, then $T(\theta) \cong \langle K(\sqrt{f_1(\theta)}) \times K(\sqrt{f_2(\theta)}) \rangle_K$, which has topological border rank $6 > 5$ by (a). $\blacksquare$

### 4.3 The Remaining Obstruction for General Closed Semialgebraic / $p$-adic Sets

By the Finiteness Theorem of real algebraic geometry (Delzell; Bochnak–Coste–Roy, Thm 2.7.2), every closed semialgebraic set $S \subseteq \mathbb{R}^p$ defined over $\mathbb{Q}$ is a finite union of basic closed sets $\bigcup_{a=1}^M \bigcap_{j=1}^{k_a} \{f_{a,j} \ge 0\}$. Theorems 4.3 and 4.4 realize every single basic closed set ($M = 1$, arbitrary $k$) and every pairwise disjunction ($M = 2, k = 1$), leaving two sharply isolated open problems:

1. **Higher-rank additivity ($\operatorname{brank}_{\mathbb{R}}(\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus M}) = 3M$ for $M \ge 3$):** Extending the Grassmannian proof of Theorem 4.4 to $M \ge 3$ requires choosing $M - 1$ vectors $w_j^{(n)}$ from a $(3M-1)$-term decomposition whose limiting span $V = \lim \operatorname{span}\{w_j^{(n)} : j \in K_n\}$ does not contain any $\mathbb{C}_i$. However, in a degenerate basis of the form $v_j^{(n)} = e_1 + \varepsilon j e_2 + \varepsilon^2 \tilde{v}_j$, *every* pair $(v_j^{(n)}, v_k^{(n)})$ has limiting span $\mathbb{C}_1$, so the naive codimension-$(M-1)$ restriction hits an explicit flag-degeneration obstruction.
2. **General DNF closed sets:** Even if $\operatorname{brank}_K$ were additive on $\langle K_i \rangle_K$ blocks, direct sums of $2 \times 2 \times 2$ blocks realize only symmetric threshold functions $\#\{i : f_i \in K^2\} \ge t$, not arbitrary finite unions of basic closed sets $\bigcup_{a=1}^M \bigcap_{j=1}^{k_a} \{f_{a,j} \ge 0\}$. Realizing general closed semialgebraic (and general closed $\emptyset$-definable $\mathbb{Q}_p$) sets therefore requires a non-direct-sum topological border-rank gadget — or a new obstruction showing that topological border-rank charts form a strict subclass of closed definable sets.

---

## Summary of Open Questions

1. **Topological border-rank completeness (Section 4.3):** Do real (resp. $p$-adic) topological border-rank charts realize *every* closed semialgebraic (resp. closed $\emptyset$-definable) set? In particular, does $\operatorname{brank}_{\mathbb{R}}(\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus M}) = 3M$ hold for $M \ge 3$?
2. **Pairs of rank and border charts:** Over $\mathbb{C}$, is every pair $(D, Z)$ with $D$ constructible, $Z$ Zariski-closed, and $\overline{D} \subseteq Z$ realized as $(R_{\mathbb{C}}(T, r), \{\operatorname{brank}_{\mathbb{C}} T \le r\})$ of a single integer family $T$?
3. **Slice and partition rank charts:** Are fixed-format slice-rank or partition-rank sublevel charts over $\mathbb{Q}$ $\Sigma_1^0$-universal (equivalently, do they realize every $\emptyset$-$\exists$-definable set)?
4. **Symmetric 3-tensor charts over small finite fields:** Does Theorem 1.10 extend to $\mathbb{F}_q$ for $q \in \{4, 5, 7, 8\}$?
5. **Characteristic-0 function fields and local fields:** Identify the $\emptyset$-$\exists$-definable sets (and hence 3-tensor rank charts) of $\mathbb{C}(t)$ (with $t$) and $\mathbb{F}_q((t))$ (with $t$).
6. **Low-rank chains over $\mathbb{R}$ and $\mathbb{C}$:** Determine the exact descriptive complexity of the low-rank chain problem over $\mathbb{R}$ and $\mathbb{C}$, and the decidability of $\widetilde{R}_{\mathbb{Q}}(T) \le q$ and fixed-format algebraic border rank over $\mathbb{Q}$.

---

## References and Credits

- M. Schaefer and D. Štefankovič, *The Complexity of Tensor Rank*, arXiv:1612.04338 (minrank gadget behind Section 1.2).
- Y. Shitov, *How hard is the tensor rank?*, arXiv:1611.01559 (integral domains, rank-$3$ matrix completion, symmetric rank; counterexample to Strassen's additivity conjecture).
- J. Ja'Ja' (SIAM J. Comput. 1979); J. Håstad (1990); J. F. Buss, G. S. Frandsen, J. O. Shallit (1999); H. Derksen (2016); A. Schönhage (1981); A. Alder and V. Strassen (1981); V. de Silva and L.-H. Lim (2008).
- D. Goel, *Hilbert's tenth problem is undecidable for every function field of positive characteristic*, `[Hexagon 2612.04094]`.
- Tanaka, `[Hexagon 2612.03043]`; S. Kopparty, G. Moshkovitz, J. Zuiddam, arXiv:2002.09472.
- `[Hexagon 2612.03193]` (sparse four-entries-per-slice binary gadget with constant border rank and scheme retraction).
- A. Fehm (arXiv:2612.11560); N. Daans (arXiv:2509.02290); J. Demeyer (Invent. Math. 170, 2007); J. Denef (1979); T. Pheidas; C. Videla; S. Anscombe and A. Fehm (2016); J. Denef and H. Schoutens (2003); C. Wood (1979).
- M. Bhargava and A. Burungale (arXiv:2611.16130, arXiv:2612.08971); L. Alpöge et al.; P. Koymans and C. Pagano; J. Koenigsmann; Y. Matiyasevich, J. Robinson, M. Davis, H. Putnam.
- C. Chevalley; A. Tarski and A. Seidenberg; A. Macintyre; J. Ax (1968); J. Ax, S. Kochen, Yu. Ershov; J. Bochnak, M. Coste, M.-F. Roy (*Real Algebraic Geometry*); S. C. Kleene; R. O. Gandy; R. I. Soare.
- MathProofs packages cross-combined: `[MathProofs: TensorRankChartsAreExactlyTheExistentiallyDefinableSets]`, `[MathProofs: TensorLadderRealisesTheArithmeticalAndAnalyticHierarchy]`, `[MathProofs: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams]`, `[MathProofs: EveryGlobalFieldDecidabilityAtlasAndSubringMatiyasevichOverFunctionFields]`, `[MathProofs: FunctionFieldHilbertTenthFrontierAfterGoel]`, `[MathProofs: DefinabilityBeyondFinitelyGeneratedFieldsAfterGoel]`, `[MathProofs: PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM]`, `[MathProofs: ArtinSchreierH10]`, `[MathProofs: RecentResultsCheckedAndExtended]`, `[MathProofs: TensorRankOverFunctionFieldsOfPositiveCharacteristic]`, `[MathProofs: AnalyticRankOfBilinearMaps]`, `[MathProofs: GeometricRankIsNPHard]`, `[MathProofs: AnalyticRankOverFTwoIsSharpPHardAndPartitionRankIsNPHard]`, `[MathProofs: PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy]`, `[MathProofs: OneEntireCoefficientForAnalyticCompleteness]`, `[MathProofs: ThreeLinearExponentialsForAnalyticCompleteness]`, `[MathProofs: WittFrobeniusThresholdAndRandomConics]`.
