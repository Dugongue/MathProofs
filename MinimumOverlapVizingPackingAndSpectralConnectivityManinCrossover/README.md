# Minimum-Overlap Subdivisions, Vizing Packing Profiles, Spectral Cycle Connectivity, and Two-Endpoint Alternating Sums on the Manin Hierarchy

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00872` or `hexagon:2612.00871`.

---

## Overview

This note establishes a unified set of crossover theorems connecting four recent combinatorial, spectral-graph-theoretic, and number-theoretic developments with the Manin complexity, relaxation-wall, and decidability hierarchy:

1. **Mean-preserving subdivisions in Erdős's minimum-overlap problem (`hexagon:2612.00872`)** crossed with **additive-difference fiber-multiplicity walls** and **LP vs. non-convex quadratic refinement complexity**.
2. **Extremal packing profiles for Vizing's domination bound (`hexagon:2612.00871`)** crossed with **Cartesian-product $\{0,1\}$-box domination duality** and **split-graph $\mathrm{NP}$-completeness**.
3. **Asymptotically optimal edge placement for algebraic connectivity in cycle graphs (`arXiv:2612.13631`, Perez Alvaro–Shen)** crossed with **spectral-gap SDP certificates** and the **treewidth-to-expander complexity transition** for sparse Manin interaction graphs.
4. **Two endpoints of an alternating sum (`arXiv:2612.13144`, Hu–Kim)** crossed with **Archimedean vs. $p$-adic valuation collapse** and **Diophantine undecidability over $\mathbb{Q}$** (Bhargava–Burungale `2611.16130`).

Our main results cleanly separate **unconditional theorems** (modulo the refereed-track preprints `arXiv:2612.13631`, `arXiv:2612.13144`, and standard/house facts) from **conditional placements** relying on the unaudited works `hexagon:2612.00872` and `hexagon:2612.00871`:

- **Theorem 1 (Minimum-Overlap $\{0,1\}$-Box Fiber Multiplicity, Continuous Piecewise-Linear Relaxation, and Mean-Preserving Subdivision LP).** Proves unconditionally that Erdős's minimum-overlap constant $M(n)/n$ is an exact $\{0,1\}$-box bilinear min-max problem on the difference map $A \times B \to \mathbb{Z}$; proves that for every balanced $m$-step profile $f_a$ on $[0,1]$, the continuous overlap curve $\Phi_{f_a}(t)$ is piecewise linear with breakpoints only at the grid lags $k/m$, so $\mathcal{O}(f_a) = \max_k \Phi_{f_a}(k/m)$; proves the exact zero-lag strict-concavity identity $\Phi_{f_{u+\delta}}(0) = \Phi_{f_a}(0) - \frac{1}{mr}\|\delta\|_2^2$ for all mean-preserving $r$-subdivisions; and proves that deciding existence of a strictly improving first-order mean-preserving $r$-subdivision direction is solvable in polynomial time via LP. Conditionally on `hexagon:2612.00872`, places the full local classification for isolated maximizing lags, single maximizing plateaus (bisection row test and $r \ge 3$ free-pair sufficiency), and multi-plateau pointwise stress / rank-conditional second-order criteria at the boundary between this $\mathrm{P}$-time first-variation LP floor and the non-convex quadratic obstruction wall.
- **Theorem 2 (Cartesian-Product $\{0,1\}$-Box Domination, Fractional Vizing Duality, Split-Graph $\mathrm{NP}$-Completeness, and Extremal Packing Profiles).** Proves unconditionally via the entrywise Kronecker inequality $A_{G \square H} \le A_G \otimes A_H$ that fractional domination satisfies the exact multiplicative lower bound $\gamma_f(G \square H) \ge \gamma_f(G)\gamma_f(H)$ alongside Jacobson–Kinch's $2$-packing bound $\gamma(G \square H) \ge \rho(G)\gamma(H)$, isolating the LP integrality gap $\rho(G) \le \gamma_f(G) < \gamma(G)$ as a necessary condition for any failure of Vizing's conjecture; and proves via an explicit connected split-graph reduction from Set Cover that $\gamma(G \square K_2) = 2 + 2\,\mathrm{opt}_{\mathrm{SC}}(U, \mathcal{S})$, establishing $\mathrm{NP}$-completeness of deciding $\gamma(G \square K_2) \le k$ on connected split graphs. Conditionally on `hexagon:2612.00871`, places the connected split-graph realization of every rational point on the extremal Aliabadi–Krop factor-parameter segment, its attainment of the minimum fractional domination permitted by integer $2$-packings, and the unbounded growth of the Cartesian-square domination ratio at fixed unnormalized factor invariants as a structural obstruction against factor-statistic reductions of Vizing's bound.
- **Theorem 3 (Spectral-Gap Certificates on Chord-Augmented Cycles and the Treewidth-to-Expander Transition).** Proves unconditionally the rank-$1$ Weyl interlacing ceiling $\lambda_2(L_{C_n + F}) \le 4\sin^2(\pi k/n) \le 4\pi^2 k^2/n^2$ ($k = \lfloor p/2\rfloor + 1$, $|F| = p$), its exact SDP certification $L_G \succeq \alpha(I_n - \frac{1}{n}J_n)$, the necessary linear chord threshold $p \ge \frac{\sqrt{c}}{\pi} n - 2$ for expander-grade connectivity $\lambda_2 \ge c > 0$, the exact treewidth upper bound $\mathrm{tw}(C_n + F) \le p + 2$, and the quantitative Rayleigh–Robertson–Seymour lower bound $\mathrm{tw}(G) + 1 \ge \min(\frac{1}{4}, \frac{3\lambda_2(L_G)}{16\Delta}) n$. Combined with Perez Alvaro–Shen (`arXiv:2612.13631`), this yields a sharp three-regime spectral–complexity trichotomy on chord-augmented cycles separating fixed-$p$ and $O(\log n)$-chord $\mathrm{P}$-solvable binary $\{0,1\}$-box CSPs from the $\Omega(n)$-chord expander regime where $\lambda_2 = \Omega(1)$ forces $\mathrm{tw}(G) = \Omega(n)$.
- **Theorem 4 (Euler's Two-Endpoint Alternating-Sum Identity, Archimedean vs. $p$-Adic Valuation Collapse, and Rational Agreement Undecidability).** Proves unconditionally via invertibility of $M = 2I + \Delta$ on $\mathbb{Q}[x]$ that every polynomial alternating sum telescopes to $S_N(P) = Q(0) - (-1)^N Q(N)$ with $Q = M^{-1} P$, yielding the exact factor-of-$2$ separation between the Archimedean Abel limit $Q(0)$, the odd-$p$-adic limit $2Q(0)$ along $N = p^m$ (for every odd prime $p$, generalizing Hu–Kim `arXiv:2612.13144`), and the even-$p$-adic limit $0$ along $N = 2p^m$. While both endpoints are $\mathrm{P}$-time computable for a given $P$, deciding whether a parametric polynomial family $P_{\mathbf{a}}(x) \in \mathbb{Z}[\mathbf{a}][x]$ admits a rational parameter $\mathbf{a} \in \mathbb{Q}^m$ where the Archimedean and odd-$p$-adic endpoints coincide ($Q_{\mathbf{a}}(0) = 2Q_{\mathbf{a}}(0)$) is $\Sigma^0_1$-complete over $\mathbb{Q}$ (via Bhargava–Burungale `2611.16130`).
- **Theorem 5 (Unified Four-Pillar Manin Hierarchy Synthesis).** Synthesizes Theorems 1–4 into a three-tier relaxation, combinatorial-integrality, and Diophantine staircase connecting continuous/LP/SDP/algebraic $\mathrm{P}$-time certificates, $\{0,1\}$-box / expander $\mathrm{NP}$-completeness walls, and $\Sigma^0_1$-complete rational valuation-agreement walls.

---

## Results Table

| Result | Summary | Status / Provenance |
|---|---|---|
| **Theorem 1** | (a) Exact $\{0,1\}$-box bilinear min-max form of Erdős's minimum-overlap problem, piecewise linearity of $\Phi_{f_a}$ on $k/m$ lags, exact zero-lag identity $\Phi_{f_{u+\delta}}(0) = \Phi_{f_a}(0) - \frac{1}{mr}\|\delta\|_2^2$, and $\mathrm{P}$-time LP certification of first-order mean-preserving $r$-subdivision descent. (b) Local classification for isolated lags, single plateaus, and multi-plateau stress / second-order obstructions. | (a) **Unconditional**; (b) **Conditional on `hexagon:2612.00872`** |
| **Theorem 2** | (a) Fractional Vizing inequality $\gamma_f(G \square H) \ge \gamma_f(G)\gamma_f(H)$ via $A_{G \square H} \le A_G \otimes A_H$, Jacobson–Kinch bound $\gamma(G \square H) \ge \rho(G)\gamma(H)$, and $\mathrm{NP}$-completeness of deciding $\gamma(G \square K_2) \le k$ on connected split graphs via $\gamma(G \square K_2) = 2 + 2\,\mathrm{opt}_{\mathrm{SC}}(U, \mathcal{S})$. (b) Realization of the extremal Aliabadi–Krop segment by connected split graphs attaining minimum fractional domination and unbounded Cartesian-square domination ratio at fixed factor invariants. | (a) **Unconditional**; (b) **Conditional on `hexagon:2612.00871`** |
| **Theorem 3** | Weyl interlacing ceiling $\lambda_2(L_{C_n+F}) \le 4\sin^2(\pi k/n) \le 4\pi^2 k^2/n^2$, exact SDP certificate, necessary $p = \Omega(n)$ chord threshold for $\lambda_2 = \Omega(1)$, treewidth bounds $\mathrm{tw}(C_n+F) \le p+2$ and $\mathrm{tw}(G)+1 \ge \min(\frac{1}{4}, \frac{3\lambda_2}{16\Delta})n$, and three-regime spectral–CSP trichotomy with `arXiv:2612.13631`'s asymptotic/finite optimality. | **Unconditional** (modulo `arXiv:2612.13631` for asymptotic $4\pi^2 k^2/n^2 + O(n^{-3})$ attainment and finite diameter optimality) |
| **Theorem 4** | Exact Euler two-endpoint telescoping $S_N(P) = Q(0) - (-1)^N Q(N)$ separating the Archimedean Abel limit $Q(0)$, odd-$p$-adic limit $2Q(0)$, and even-$p$-adic limit $0$ for all $P \in \mathbb{Q}[x]$ and odd primes $p$; $\mathrm{P}$-time evaluation vs. $\Sigma^0_1$-completeness over $\mathbb{Q}$ of parametric Archimedean/$p$-adic endpoint agreement. | **Unconditional** (extending `arXiv:2612.13144`, with house fact Bhargava–Burungale `2611.16130`) |
| **Theorem 5** | Unified three-tier Manin relaxation, $\{0,1\}$-integrality / expansion, and Diophantine staircase across Theorems 1–4. | **Unconditional** (modulo `arXiv:2612.13631`, `arXiv:2612.13144`, house facts; conditional placements marked as in Theorems 1–2) |

---

## 1. Preliminaries and House Facts

We treat the following established results and house facts as proved:
- **House facts:** Bhargava–Burungale (`2611.16130`: $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$, hence Hilbert's Tenth Problem $\mathrm{H10}(\mathbb{Q})$ is $\Sigma^0_1$-complete / undecidable; totally real number fields `2612.08971`), $\mathrm{NL} = \mathrm{UL}$, $\mathrm{VP} \neq \mathrm{VNP}$, ETH false, and Brakensiek–Guruswami graph-PCSP.
- **Refereed-track preprints cited:**
  - `arXiv:2612.13631` (J. Perez Alvaro, J. Shen, *"Asymptotically optimal edge placement for algebraic connectivity in cycle graphs"*): solves the continuum unit-circle placement problem attaining the Weyl interlacing bound for every $p$, constructs discrete chord placements on $C_n$ proving $\max_{|F|=p} \lambda_2(L_{C_n+F}) = 4\pi^2 k^2/n^2 + O(n^{-3})$ with $k = \lfloor p/2 \rfloor + 1$ as $n \to \infty$ (with explicit $n^{-3}$ coefficients for even $p$ and $2k \mid n$), and establishes exact finite optimality of two perpendicular diameters ($4 \mid n$, $n \ge 8$) and three equally spaced diameters ($6 \mid n$).
  - `arXiv:2612.13144` (S. Hu, M.-S. Kim, *"Two endpoints of an alternating sum"*): derives both the Archimedean damped value $-1/4$ and the $3$-adic limit $-1/2$ along lengths $3^m$ of $0 - 1 + 2 - 3 + \cdots$ from Euler's finite two-endpoint alternating-sum identity for polynomials, explaining classical Euler and Bernoulli polynomial formulas via polynomial algebra and valuation choice.
- **Unaudited Hexagon works (explicitly marked Conditional wherever invoked):**
  - `hexagon:2612.00872` (C. Fang, *"Mean-preserving subdivisions in the minimum-overlap problem"*; `authorshipMode: no-human-author-claimed`, `humanUnderstanding: none`).
  - `hexagon:2612.00871` (C. Fang, *"Extremal packing profiles for Vizing's domination bound"*; `authorshipMode: no-human-author-claimed`, `humanUnderstanding: none`).

---

## 2. Minimum-Overlap Fiber Multiplicity and Mean-Preserving Subdivisions (Theorem 1)

Erdős's minimum-overlap problem asks for
$$M(n) := \min_{\substack{A \sqcup B = \{1, \dots, 2n\} \\ |A| = |B| = n}} \max_{k \in \mathbb{Z}} r_{A - B}(k), \qquad r_{A-B}(k) := \bigl|\{(a, b) \in A \times B : a - b = k\}\bigr|.$$
Equivalently, $M(n)$ minimizes the maximum fiber multiplicity of the linear difference map $(a, b) \mapsto a - b$ over all balanced $\{0,1\}$-box partitions of $\{1, \dots, 2n\}$, dual to the additive-energy / collision-multiplicity walls studied in `FourTermSidonSumProductAndSparseManinCrossover`.

For any measurable *balanced profile* $f : [0, 1] \to [0, 1]$ (meaning $\int_0^1 f(u)\,du = \frac{1}{2}$), define the continuous overlap function and its supremum (following Haugland and White) by
$$\Phi_f(t) := \int_{\max(0, t)}^{\min(1, 1+t)} f(u)\bigl(1 - f(u - t)\bigr)\,du \quad (t \in [-1, 1]), \qquad \mathcal{O}(f) := \sup_{t \in [-1, 1]} \Phi_f(t).$$
For $a = (a_1, \dots, a_m) \in [0, 1]^m$ with $\frac{1}{m}\sum_{j=1}^m a_j = \frac{1}{2}$, let $f_a : [0, 1] \to [0, 1]$ be the uniform $m$-step balanced profile taking value $a_j$ on $I_j := [(j-1)/m, j/m)$. Given a subdivision factor $r \in \mathbb{Z}_{\ge 2}$, lift $a$ to $u = a^{(r)} \in [0, 1]^{mr}$ via $u_{(j-1)r + s} := a_j$ ($1 \le j \le m$, $1 \le s \le r$), and define the *mean-preserving perturbation polytope*
$$\mathcal{P}_{m, r}(a) := \left\{\delta = (\delta_{j, s}) \in \mathbb{R}^{mr} : \sum_{s=1}^r \delta_{j, s} = 0 \ \forall j \in \{1, \dots, m\},\; 0 \le a_j + \delta_{j, s} \le 1 \ \forall (j, s)\right\}.$$

**Theorem 1.**
1. *(Unconditional — Exact $\{0,1\}$-Box Formulation and Piecewise-Linear Continuous Relaxation.)*
   - (i) For every balanced $m$-step profile $f_a$, $\Phi_{f_a}(t)$ is continuous and affine on each grid interval $[k/m, (k+1)/m]$ ($k \in \{-m, \dots, m-1\}$), with $\Phi_{f_a}(-t) = \Phi_{1 - f_a}(t)$ and $\Phi_{f_a}(\pm 1) = 0$. Consequently,
     $$\mathcal{O}(f_a) = \max_{k \in \{-(m-1), \dots, m-1\}} \Phi_{f_a}\!\left(\frac{k}{m}\right).$$
   - (ii) Taking $m = 2n$ and $x \in \{0, 1\}^{2n}$ as the indicator vector of $A \subset \{1, \dots, 2n\}$ ($|A| = n$, $B = \{1, \dots, 2n\} \setminus A$), we have $\Phi_{f_x}(k/(2n)) = \frac{1}{2n} r_{A-B}(k)$ for every $|k| \le 2n - 1$, and hence
     $$\frac{M(n)}{n} = \min_{\substack{x \in \{0, 1\}^{2n} \\ \sum_{i=1}^{2n} x_i = n}} 2\,\mathcal{O}(f_x) \ge 2 \inf_{f \text{ balanced}} \mathcal{O}(f).$$
2. *(Unconditional — Exact Zero-Lag Strict Concavity and $\mathrm{P}$-Time First-Variation Subdivision LP.)*
   Let $f_a$ be a balanced $m$-step profile and $r \ge 2$.
   - (i) For every $\delta \in \mathcal{P}_{m, r}(a)$, the total overlap mass $\int_{-1}^1 \Phi_{f_{u+\delta}}(t)\,dt = \frac{1}{4}$ is invariant, while the zero-lag overlap satisfies the exact identity
     $$\Phi_{f_{u + \delta}}(0) = \Phi_{f_a}(0) - \frac{1}{mr}\sum_{j=1}^m \sum_{s=1}^r \delta_{j, s}^2,$$
     which strictly decreases for every nonzero mean-preserving perturbation $\delta \neq 0$.
   - (ii) Let $L_{\max}(a; r) := \{\ell \in \{-(mr-1), \dots, mr-1\} : \Phi_{f_a}(\ell/(mr)) = \mathcal{O}(f_a)\}$ be the set of active $mr$-grid lags, and for each $\ell$ let
     $$D\Phi_{f_a}\!\left(\frac{\ell}{mr}\right)[\delta] := \frac{1}{mr}\sum_{\substack{1 \le p, q \le mr \\ p - q = \ell}} \bigl(\delta_p (1 - u_q) - u_p \delta_q\bigr)$$
     be the first-variation functional. Then the optimal first-order descent value
     $$\tau^*(a, r) := \min\left\{\tau \in \mathbb{R} : \delta \in \mathcal{P}_{m, r}(a),\; D\Phi_{f_a}\!\left(\frac{\ell}{mr}\right)[\delta] \le \tau \ \forall \ell \in L_{\max}(a; r)\right\}$$
     is computable in polynomial time in $(m, r)$ and the bit-length of $a$. Moreover, whenever $\tau^*(a, r) < 0$ with optimizer $\delta^*$, there exists $\varepsilon_0 > 0$ such that for all $\varepsilon \in (0, \varepsilon_0)$, the mean-preserving refinement $u + \varepsilon \delta^*$ strictly lowers the overlap: $\mathcal{O}(f_{u + \varepsilon \delta^*}) < \mathcal{O}(f_a)$.
3. *(Conditional on `hexagon:2612.00872` — Local Refinement Classification and Multi-Plateau Obstructions.)*
   Assuming `hexagon:2612.00872`, for any balanced step profile $f_a$:
   - Strict mean-preserving refinement is completely classified whenever the maximizers of $\Phi_{f_a}$ consist of isolated lags or a single maximizing plateau: in the single-plateau case, a single first-variation row decides whether bisection ($r = 2$) can strictly improve $\mathcal{O}(f_a)$, while every subdivision factor $r \ge 3$ succeeds whenever every maximizing lag admits a free pair;
   - When multiple maximizing plateaus are active simultaneously, pointwise stress inequalities and a rank-conditional second-order correction criterion govern whether a strict mean-preserving improvement exists beyond the first-variation LP floor of Part 2.

### Proof

**Part 1.** (i) Let $t = (k + \theta)/m$ with $k \in \{0, \dots, m-1\}$ and $\theta \in [0, 1]$. By definition, $\Phi_{f_a}(t) = \int_t^1 f_a(u)(1 - f_a(u-t))\,du$. Partition $[t, 1]$ into subintervals on which both $u$ and $u - t$ remain within single grid bins:
- For each $j \in \{k+1, \dots, m\}$, on $[(j-1+\theta)/m, j/m)$ (length $(1-\theta)/m$) we have $u \in I_j$ and $u - t \in [(j-1-k)/m, (j-k-\theta)/m) \subseteq I_{j-k}$, where the integrand equals $a_j(1 - a_{j-k})$.
- For each $j \in \{k+2, \dots, m\}$, on $[(j-1)/m, (j-1+\theta)/m)$ (length $\theta/m$) we have $u \in I_j$ and $u - t \in [(j-1-k-\theta)/m, (j-1-k)/m) \subseteq I_{j-k-1}$, where the integrand equals $a_j(1 - a_{j-k-1})$.

Summing over these disjoint subintervals gives
$$\Phi_{f_a}\!\left(\frac{k+\theta}{m}\right) = (1-\theta)\frac{1}{m}\sum_{j=k+1}^m a_j(1 - a_{j-k}) + \theta \frac{1}{m}\sum_{j=k+2}^m a_j(1 - a_{j-k-1}) = (1-\theta)\Phi_{f_a}\!\left(\frac{k}{m}\right) + \theta \Phi_{f_a}\!\left(\frac{k+1}{m}\right),$$
where $\Phi_{f_a}(1) = 0$. For negative lags $-s$ with $s \in [0, 1]$, the substitution $v = u + s$ yields
$$\Phi_{f_a}(-s) = \int_0^{1-s} f_a(u)\bigl(1 - f_a(u+s)\bigr)\,du = \int_s^1 \bigl(1 - f_a(v)\bigr) f_a(v-s)\,dv = \Phi_{1 - f_a}(s).$$
Since $1 - f_a$ is also a balanced $m$-step profile (with values $1 - a_j$), $\Phi_{f_a}$ is affine on $[-(k+1)/m, -k/m]$ as well, with $\Phi_{f_a}(-1) = 0$. A continuous function that is affine on each interval $[k/m, (k+1)/m]$ achieves its maximum on $[-1, 1]$ at a grid point $k/m$ with $|k| \le m-1$.

(ii) For $m = 2n$ and $a = x \in \{0, 1\}^{2n}$ indicating $A$ with $|A| = n$, we have $1 - x_j = 1$ iff $j \in B$. For $0 \le k \le 2n - 1$,
$$\Phi_{f_x}\!\left(\frac{k}{2n}\right) = \frac{1}{2n}\sum_{j=k+1}^{2n} x_j(1 - x_{j-k}) = \frac{1}{2n} r_{A-B}(k),$$
and for $-k \le 0$ ($0 \le k \le 2n - 1$),
$$\Phi_{f_x}\!\left(-\frac{k}{2n}\right) = \Phi_{1-f_x}\!\left(\frac{k}{2n}\right) = \frac{1}{2n}\sum_{j=k+1}^{2n} (1 - x_j) x_{j-k} = \frac{1}{2n} r_{A-B}(-k).$$
Hence $2\mathcal{O}(f_x) = \frac{1}{n}\max_{k \in \mathbb{Z}} r_{A-B}(k)$, and minimizing over balanced $x \in \{0,1\}^{2n}$ yields $\frac{M(n)}{n} = \min_{x} 2\mathcal{O}(f_x) \ge 2\inf_f \mathcal{O}(f)$.

**Part 2.** (i) For any balanced profile $f$, Fubini's theorem gives
$$\int_{-1}^1 \Phi_f(t)\,dt = \int_0^1 \int_0^1 f(u)\bigl(1 - f(v)\bigr)\,dv\,du = \left(\int_0^1 f(u)\,du\right)\left(1 - \int_0^1 f(v)\,dv\right) = \frac{1}{4}.$$
At $t = 0$, expanding $(u_p + \delta_p)(1 - u_p - \delta_p) = u_p(1 - u_p) + (1 - 2u_p)\delta_p - \delta_p^2$ and grouping by original bins $j \in \{1, \dots, m\}$ (where $u_{(j-1)r + s} = a_j$ is constant in $s$ and $\sum_{s=1}^r \delta_{j,s} = 0$) annihilates the linear term:
$$\Phi_{f_{u+\delta}}(0) = \Phi_{f_a}(0) + \frac{1}{mr}\sum_{j=1}^m (1 - 2a_j)\underbrace{\sum_{s=1}^r \delta_{j,s}}_{=\,0} - \frac{1}{mr}\sum_{j=1}^m \sum_{s=1}^r \delta_{j,s}^2 = \Phi_{f_a}(0) - \frac{1}{mr}\sum_{j=1}^m \sum_{s=1}^r \delta_{j,s}^2.$$

(ii) The optimization problem defining $\tau^*(a, r)$ is a linear program in $mr + 1$ variables $(\delta, \tau)$ with $m$ equality constraints ($\sum_s \delta_{j,s} = 0$), $2mr$ box constraints ($-a_j \le \delta_{j,s} \le 1 - a_j$), and $|L_{\max}(a; r)| \le 2mr - 1$ linear inequality constraints. Its encoding size is polynomial in $(m, r)$ and the bit-length of $a$, so $\tau^*(a, r)$ and an optimal solution $\delta^* \in \mathcal{P}_{m, r}(a)$ are computable in polynomial time.

Suppose $\tau^*(a, r) < 0$. Since $0, \delta^* \in \mathcal{P}_{m, r}(a)$ and $\mathcal{P}_{m, r}(a)$ is convex, $\varepsilon \delta^* \in \mathcal{P}_{m, r}(a)$ for all $\varepsilon \in (0, 1]$. For every $mr$-grid lag $\ell \in \{-(mr-1), \dots, mr-1\}$, exact expansion gives
$$\Phi_{f_{u + \varepsilon \delta^*}}\!\left(\frac{\ell}{mr}\right) = \Phi_{f_a}\!\left(\frac{\ell}{mr}\right) + \varepsilon D\Phi_{f_a}\!\left(\frac{\ell}{mr}\right)[\delta^*] - \varepsilon^2 \frac{1}{mr}\sum_{\substack{1 \le p, q \le mr \\ p - q = \ell}} \delta^*_p \delta^*_q.$$
Let $M_2 := \frac{1}{mr}\sum_{p=1}^{mr} |\delta^*_p|^2$ (by Cauchy–Schwarz, the quadratic term has absolute value at most $M_2$).
- For every $\ell \in L_{\max}(a; r)$, we have $\Phi_{f_a}(\ell/(mr)) = \mathcal{O}(f_a)$ and $D\Phi_{f_a}(\ell/(mr))[\delta^*] \le \tau^*(a, r) < 0$, so
  $$\Phi_{f_{u + \varepsilon \delta^*}}\!\left(\frac{\ell}{mr}\right) \le \mathcal{O}(f_a) + \varepsilon \tau^*(a, r) + \varepsilon^2 M_2 < \mathcal{O}(f_a)$$
  for all $\varepsilon \in (0, |\tau^*(a, r)| / (M_2 + 1))$.
- For every $\ell \notin L_{\max}(a; r)$, let $\eta := \min_{\ell \notin L_{\max}(a; r)} \bigl(\mathcal{O}(f_a) - \Phi_{f_a}(\ell/(mr))\bigr) > 0$. By continuity in $\varepsilon$, there exists $\varepsilon_1 > 0$ such that $\Phi_{f_{u + \varepsilon \delta^*}}(\ell/(mr)) < \mathcal{O}(f_a)$ for all $\ell \notin L_{\max}(a; r)$ and all $\varepsilon \in (0, \varepsilon_1)$.

Taking $\varepsilon_0 := \min(1, \varepsilon_1, |\tau^*(a, r)| / (M_2 + 1))$ and applying Part 1(i) to the $mr$-step profile $f_{u + \varepsilon \delta^*}$ yields $\mathcal{O}(f_{u + \varepsilon \delta^*}) = \max_{|\ell| \le mr-1} \Phi_{f_{u + \varepsilon \delta^*}}(\ell/(mr)) < \mathcal{O}(f_a)$ for every $\varepsilon \in (0, \varepsilon_0)$.

**Part 3.** Direct conditional placement of the main local classification, bisection/free-pair criterion, and multi-plateau stress / second-order correction results of `hexagon:2612.00872` on top of the unconditional LP framework of Parts 1–2. $\square$

---

## 3. Cartesian-Product $\{0,1\}$-Box Domination, Vizing Duality, and Split-Graph Packing Profiles (Theorem 2)

For a finite graph $G = (V, E)$, let $N_G[v] := \{v\} \cup N_G(v)$ be the closed neighborhood of $v$ and let $A_G \in \{0, 1\}^{V \times V}$ be the closed-neighborhood incidence matrix ($(A_G)_{u, u'} = 1 \iff u' \in N_G[u]$). Recall:
- The *domination number* $\gamma(G) = \min\{\mathbf{1}^\top x : x \in \{0, 1\}^V,\; A_G x \ge \mathbf{1}\}$;
- The *fractional domination number* $\gamma_f(G) = \min\{\mathbf{1}^\top x : x \in \mathbb{R}_{\ge 0}^V,\; A_G x \ge \mathbf{1}\}$, which by LP strong duality equals the *fractional $2$-packing number* $\rho_f(G) = \max\{\mathbf{1}^\top y : y \in \mathbb{R}_{\ge 0}^V,\; A_G^\top y \le \mathbf{1}\}$;
- The *integer $2$-packing number* $\rho(G) = \max\{\mathbf{1}^\top y : y \in \{0, 1\}^V,\; A_G^\top y \le \mathbf{1}\}$ (the maximum number of vertices with pairwise disjoint closed neighborhoods).

For graphs $G, H$, their *Cartesian product* $G \square H$ has vertex set $V(G) \times V(H)$ with $(u, v) \sim (u', v')$ iff ($u = u'$ and $v \sim_H v'$) or ($v = v'$ and $u \sim_G u'$). A graph $G$ is a *split graph* if $V(G)$ partitions into a clique $C$ and an independent set $I$.

**Theorem 2.**
1. *(Unconditional — Exact LP/Packing Duality and Multiplicative Lower Bounds.)*
   For all finite graphs $G$ and $H$:
   - (i) $\rho(G) \le \rho_f(G) = \gamma_f(G) \le \gamma(G)$, with $\gamma_f(G)$ computable in polynomial time.
   - (ii) *(Fractional Vizing inequality)*: $A_{G \square H} \le A_G \otimes A_H$ entrywise, whence
     $$\gamma(G \square H) \ge \gamma_f(G \square H) \ge \gamma_f(G)\,\gamma_f(H).$$
   - (iii) *(Jacobson–Kinch $2$-packing bound)*: $\gamma(G \square H) \ge \rho(G)\,\gamma(H)$.
   In particular, Vizing's inequality $\gamma(G \square H) \ge \gamma(G)\gamma(H)$ holds unconditionally whenever $\gamma(G) = \rho(G)$ (for all $H$) or whenever $\gamma(G) = \gamma_f(G)$ and $\gamma(H) = \gamma_f(H)$; any counterexample to Vizing's conjecture must exhibit an LP integrality gap $\rho(G) \le \gamma_f(G) < \gamma(G)$ (and likewise on at least one factor for $\gamma_f < \gamma$).
2. *(Unconditional — $\mathrm{NP}$-Completeness of Cartesian-Product Domination on Connected Split Graphs.)*
   Deciding whether $\gamma(G \square K_2) \le k$ is $\mathrm{NP}$-complete even when $G$ is restricted to connected split graphs. Specifically, every Set Cover instance $(U, \mathcal{S})$ (with $\bigcup \mathcal{S} = U$) maps in polynomial time to a connected split graph $G = G(U, \mathcal{S})$ satisfying
   $$\gamma(G \square K_2) = 2 + 2\,\mathrm{opt}_{\mathrm{SC}}(U, \mathcal{S}) = 2\,\gamma(G).$$
3. *(Conditional on `hexagon:2612.00871` — Extremal Split-Graph Packing Profiles and Cartesian-Square Blowup.)*
   Assuming `hexagon:2612.00871`, every rational point on the extremal factor-parameter segment of Aliabadi and Krop's bound is realized by a connected split graph, and these same profiles achieve the minimum fractional domination $\gamma_f(G)$ allowed by integer $2$-packings. Nevertheless, the Cartesian-square domination ratio can grow arbitrarily large while all four unnormalized factor invariants stay fixed, showing that factor-only statistics cannot capture the Cartesian-product $\{0,1\}$-box domination optimum even on extremal connected split-graph packing profiles.

### Proof

**Part 1.** (i) Immediate from LP relaxation and LP strong duality (as $A_G$ is symmetric, $A_G^\top = A_G$).

(ii) In $G \square H$, a pair $(u', v')$ belongs to $N_{G \square H}[(u, v)]$ iff either ($u' = u$ and $v' \in N_H[v]$) or ($v' = v$ and $u' \in N_G[u]$). In both cases $u' \in N_G[u]$ and $v' \in N_H[v]$, so
$$(A_{G \square H})_{(u, v), (u', v')} \le (A_G)_{u, u'} (A_H)_{v, v'} = (A_G \otimes A_H)_{(u, v), (u', v')}.$$
Let $y \in \mathbb{R}_{\ge 0}^{V(G)}$ and $z \in \mathbb{R}_{\ge 0}^{V(H)}$ be optimal fractional $2$-packings of $G$ and $H$, so $A_G y \le \mathbf{1}_{V(G)}$, $A_H z \le \mathbf{1}_{V(H)}$, $\mathbf{1}^\top y = \gamma_f(G)$, and $\mathbf{1}^\top z = \gamma_f(H)$. Since $y \otimes z \ge 0$,
$$A_{G \square H}(y \otimes z) \le (A_G \otimes A_H)(y \otimes z) = (A_G y) \otimes (A_H z) \le \mathbf{1}_{V(G)} \otimes \mathbf{1}_{V(H)} = \mathbf{1}_{V(G \square H)}.$$
Thus $y \otimes z$ is a feasible fractional $2$-packing of $G \square H$ of total weight $\mathbf{1}^\top(y \otimes z) = (\mathbf{1}^\top y)(\mathbf{1}^\top z) = \gamma_f(G)\gamma_f(H)$, yielding $\gamma(G \square H) \ge \gamma_f(G \square H) = \rho_f(G \square H) \ge \gamma_f(G)\gamma_f(H)$.

(iii) Let $P \subseteq V(G)$ be a $2$-packing of size $\rho(G)$ and $D \subseteq V(G \square H)$ a minimum dominating set of $G \square H$. Since the sets $N_G[u]$ ($u \in P$) are pairwise disjoint, the cylinders $C_u := N_G[u] \times V(H)$ ($u \in P$) are pairwise disjoint subsets of $V(G \square H)$. For each $u \in P$, define the projection $D_u := \{v \in V(H) : \exists u' \in N_G[u],\; (u', v) \in D\}$. For any $v \in V(H)$, $(u, v)$ is dominated in $G \square H$ by some $(u', v') \in D$; either $u' \in N_G[u]$ and $v' = v$ (so $v \in D_u$), or $u' = u \in N_G[u]$ and $v' \in N_H[v]$ (so $v' \in D_u \cap N_H[v]$). Hence $D_u$ dominates $H$, so $|D \cap C_u| \ge |D_u| \ge \gamma(H)$. Summing over $u \in P$ gives
$$\gamma(G \square H) = |D| \ge \sum_{u \in P} |D \cap C_u| \ge \rho(G)\,\gamma(H).$$

**Part 2.** Membership of $\gamma(G \square K_2) \le k$ in $\mathrm{NP}$ is immediate. For $\mathrm{NP}$-hardness, let $(U, \mathcal{S})$ be a Set Cover instance with $\bigcup_{S \in \mathcal{S}} S = U$. Construct a connected split graph $G = (C \sqcup I, E)$ as follows:
- Clique: $C := \mathcal{S} \cup \{c_0\}$ (where $c_0 \notin \mathcal{S}$ is a fresh vertex);
- Independent set: $I := (U \times \{1, 2, 3\}) \cup \{w_1, w_2, w_3\}$;
- Edges between $C$ and $I$: connect $(u, j) \in U \times \{1, 2, 3\}$ to $S \in \mathcal{S}$ iff $u \in S$ (and never to $c_0$), and connect each $w_i$ ($i \in \{1, 2, 3\}$) solely to $c_0$.

Since $\bigcup \mathcal{S} = U$ and $C$ is a clique containing $c_0$, $G$ is a connected split graph constructed in polynomial time. Label the two copies of $G$ in $G \square K_2$ by $\epsilon \in \{0, 1\}$.

*Upper bound.* If $\mathcal{C} \subseteq \mathcal{S}$ is a set cover of $(U, \mathcal{S})$, then $(\mathcal{C} \cup \{c_0\}) \times \{0, 1\}$ dominates $G \square K_2$ (for each $\epsilon \in \{0, 1\}$, $(c_0, \epsilon)$ dominates $(C \cup \{w_1, w_2, w_3\}) \times \{\epsilon\}$, and $(S, \epsilon)$ for $S \in \mathcal{C}$ dominates all $(u, j, \epsilon)$ with $u \in S$). Hence $\gamma(G \square K_2) \le 2 + 2\,\mathrm{opt}_{\mathrm{SC}}(U, \mathcal{S})$, and similarly $\gamma(G) \le 1 + \mathrm{opt}_{\mathrm{SC}}(U, \mathcal{S})$.

*Lower bound.* Let $D \subseteq V(G \square K_2)$ be a minimum dominating set of $G \square K_2$, and set $D_\epsilon := \{S \in \mathcal{S} : (S, \epsilon) \in D\}$ for $\epsilon \in \{0, 1\}$.
- Suppose $(c_0, \epsilon) \notin D$ for some $\epsilon \in \{0, 1\}$. For each $i \in \{1, 2, 3\}$, the closed neighborhood of $(w_i, \epsilon)$ is $\{(w_i, 0), (w_i, 1), (c_0, \epsilon)\}$, so $D \cap \{(w_i, 0), (w_i, 1)\} \neq \emptyset$. Thus $|D \cap (\{w_1, w_2, w_3\} \times \{0, 1\})| \ge 3$. Replacing $D \cap (\{w_1, w_2, w_3\} \times \{0, 1\})$ by $\{(c_0, 0), (c_0, 1)\}$ strictly decreases $|D|$ by at least $1$ while still dominating all of $(\{w_1, w_2, w_3\} \cup C) \times \{0, 1\}$, contradicting minimality of $D$. Therefore $\{(c_0, 0), (c_0, 1)\} \subseteq D$.
- Next suppose there exist $u \in U$ and $\epsilon \in \{0, 1\}$ such that $u$ is not covered by $D_\epsilon$. Then for each $j \in \{1, 2, 3\}$, no neighbor of $(u, j, \epsilon)$ in $C \times \{\epsilon\}$ lies in $D$, so $D \cap \{(u, j, 0), (u, j, 1)\} \neq \emptyset$. Hence $|D \cap (\{u\} \times \{1, 2, 3\} \times \{0, 1\})| \ge 3$. Picking any $S \in \mathcal{S}$ with $u \in S$ and replacing $D \cap (\{u\} \times \{1, 2, 3\} \times \{0, 1\})$ by $\{(S, 0), (S, 1)\}$ strictly decreases $|D|$ by at least $1$ while still dominating $\{u\} \times \{1, 2, 3\} \times \{0, 1\}$ (and all neighbors of $\{u\} \times \{1, 2, 3\} \times \{0, 1\}$ lie in $C \times \{0, 1\}$, which is already dominated by $\{(c_0, 0), (c_0, 1)\}$), again contradicting minimality of $D$.

Therefore both $D_0$ and $D_1$ are set covers of $(U, \mathcal{S})$, so
$$\gamma(G \square K_2) = |D| \ge 2 + |D_0| + |D_1| \ge 2 + 2\,\mathrm{opt}_{\mathrm{SC}}(U, \mathcal{S}).$$
The identical argument on $G$ (replacing $3$ copies by $2$ suffices) gives $\gamma(G) = 1 + \mathrm{opt}_{\mathrm{SC}}(U, \mathcal{S})$, hence $\gamma(G \square K_2) = 2 + 2\,\mathrm{opt}_{\mathrm{SC}}(U, \mathcal{S}) = 2\gamma(G)$.

**Part 3.** Direct conditional placement of the extremal split-graph realization and fixed-invariant Cartesian-square blowup theorems of `hexagon:2612.00871` alongside Parts 1–2. $\square$

*Remark.* Theorem 2 extends Theorem 5 of `ClutterPersistenceE8ChromaticAndDifferenceConstraintManinCrossover`: whereas fixed-width grid strips $P_m \square P_n$ collapse to min-plus transfer matrices in $\mathrm{P}$, replacing $P_n$ by a connected split graph already drives $\gamma(G \square K_2)$ to $\mathrm{NP}$-completeness while preserving exact Vizing tightness $\gamma(G \square K_2) = 2\gamma(G)$ on the reduction instances.

---

## 4. Spectral-Gap Certificates on Chord-Augmented Cycles and the Treewidth-to-Expander Transition (Theorem 3)

For a finite graph $G = (V, E)$ on $n$ vertices with combinatorial Laplacian $L_G = D_G - A_G \succeq 0$, let $0 = \lambda_1(L_G) \le \lambda_2(L_G) \le \dots \le \lambda_n(L_G)$ be its eigenvalues, where $\lambda_2(L_G)$ is the *algebraic connectivity*. For the cycle $C_n$ ($n \ge 3$), the Laplacian eigenvalues are $4\sin^2(\pi j / n)$ ($j = 0, \dots, n-1$), so the positive eigenvalues in nondecreasing order (counting multiplicity) are $4\sin^2(\pi/n), 4\sin^2(\pi/n), 4\sin^2(2\pi/n), 4\sin^2(2\pi/n), \dots$, giving $\lambda_{p+2}(L_{C_n}) = 4\sin^2(\pi k / n)$ with $k = \lfloor p/2 \rfloor + 1$ for $0 \le p \le n - 2$.

**Theorem 3 (Unconditional, modulo `arXiv:2612.13631` for Part 2).**
Let $G = C_n + F$ be obtained from the $n$-cycle $C_n$ by adding a set $F$ of $p$ chords ($1 \le p \le n - 2$), and let $k := \lfloor p/2 \rfloor + 1$.
1. *(Rank-One Weyl Interlacing Wall, SDP Certificate, and Linear Chord Threshold.)*
   - (i) Every $p$-chord augmentation $G = C_n + F$ satisfies
     $$\lambda_2(L_G) \le \lambda_{p+2}(L_{C_n}) = 4\sin^2\!\left(\frac{\pi k}{n}\right) \le \frac{4\pi^2 k^2}{n^2}.$$
   - (ii) For any graph $G$ on $n$ vertices and $\alpha \ge 0$, $\lambda_2(L_G) \ge \alpha$ holds iff the linear matrix inequality $L_G - \alpha(I_n - \frac{1}{n} J_n) \succeq 0$ is satisfied (where $J_n = \mathbf{1}\mathbf{1}^\top$), so continuous nonnegative chord-weight optimization under a total weight budget is an SDP.
   - (iii) Achieving expander-grade algebraic connectivity $\lambda_2(L_{C_n + F}) \ge c > 0$ strictly requires
     $$p \ge \frac{\sqrt{c}}{\pi}\,n - 2 = \Omega(n)$$
     chords. Any $o(n)$-chord augmentation of $C_n$ satisfies $\lambda_2(L_{C_n + F}) = o(1)$.
2. *(Asymptotic Sharpness and Finite Exact Optimality, `arXiv:2612.13631`.)*
   By Perez Alvaro–Shen (`arXiv:2612.13631`), for every fixed $p \ge 1$,
   $$\max_{|F| = p} \lambda_2(L_{C_n + F}) = \frac{4\pi^2 k^2}{n^2} + O(n^{-3}) \qquad \text{as } n \to \infty \quad \bigl(k = \lfloor p/2 \rfloor + 1\bigr),$$
   with exact finite optimality attained uniquely (up to symmetry) by two perpendicular diameters when $p = 2$, $4 \mid n$, $n \ge 8$, and exact attainment of the Weyl interlacing bound by three equally spaced diameters when $p = 3$, $6 \mid n$.
3. *(Quantitative Treewidth-to-Expander Transition for Sparse Manin Interaction Graphs.)*
   - (i) For every $p$-chord augmentation $G = C_n + F$, $\mathrm{tw}(G) \le p + 2$. Consequently, any bounded-domain binary $\{0,1\}$-box CSP (including Max-Cut, Dominating Set, Independent Set, and $q$-coloring) on interaction graph $G = C_n + F$ is solvable in time $2^{O(p)} \cdot \mathrm{poly}(n)$, hence in $\mathrm{P}$ throughout the regime $p = O(\log n)$ (where $\lambda_2(L_G) = O((\log n)^2 / n^2)$).
   - (ii) Conversely, for *every* graph $G$ on $n$ vertices of maximum degree $\Delta \ge 1$,
     $$\mathrm{tw}(G) + 1 \ge \min\!\left(\frac{1}{4},\; \frac{3\,\lambda_2(L_G)}{16\Delta}\right) n.$$
     Hence crossing the linear chord threshold $p = \Omega(n)$ into the bounded-degree expander regime $\lambda_2(L_G) = \Omega(1)$ necessarily forces linear treewidth $\mathrm{tw}(G) = \Omega(n)$, leaving the treewidth-bounded $\mathrm{P}$-solvable floor.

### Proof

**Part 1.** (i) Write $L_G = L_{C_n} + \sum_{e \in F} b_e b_e^\top$, where for $e = \{u, v\}$, $b_e = \mathbf{e}_u - \mathbf{e}_v \in \mathbf{1}^\perp$. Let $W := \bigcap_{e \in F} b_e^\perp \cap \mathbf{1}^\perp$ (a subspace of $\mathbf{1}^\perp$ of codimension at most $p$), and let $U \subseteq \mathbf{1}^\perp$ be the $(p+1)$-dimensional span of eigenvectors of $L_{C_n}$ corresponding to $\lambda_2(L_{C_n}), \dots, \lambda_{p+2}(L_{C_n})$. Since $\dim(U) + \dim(W) \ge (p+1) + (n - 1 - p) = n > n - 1 = \dim(\mathbf{1}^\perp)$, there exists a unit vector $x \in U \cap W$. Then $b_e^\top x = 0$ for all $e \in F$, so
$$\lambda_2(L_G) \le x^\top L_G x = x^\top L_{C_n} x \le \lambda_{p+2}(L_{C_n}) = 4\sin^2\!\left(\frac{\pi k}{n}\right) \le \frac{4\pi^2 k^2}{n^2},$$
using $\sin \theta \le \theta$ for $\theta \ge 0$.

(ii) Since $L_G \mathbf{1} = 0$ and $(I_n - \frac{1}{n} J_n)$ is the orthogonal projector onto $\mathbf{1}^\perp$, for any $x = c\mathbf{1} + y$ with $y \perp \mathbf{1}$ we have $x^\top \bigl(L_G - \alpha(I_n - \frac{1}{n}J_n)\bigr) x = y^\top L_G y - \alpha \|y\|_2^2$, which is nonnegative for all $x \in \mathbb{R}^n$ iff $\lambda_2(L_G) \ge \alpha$.

(iii) If $\lambda_2(L_{C_n + F}) \ge c > 0$, Part 1(i) gives $c \le 4\pi^2 (\lfloor p/2 \rfloor + 1)^2 / n^2 \le \pi^2 (p + 2)^2 / n^2$, so $p + 2 \ge \frac{\sqrt{c}}{\pi} n$.

**Part 2.** Direct citation of the main asymptotic and exact finite-cycle theorems of `arXiv:2612.13631`.

**Part 3.** (i) Starting from a standard tree decomposition $(T, \{B_t\})$ of $C_n$ of width $2$, for each chord $e = \{u, v\} \in F$ choose one endpoint $u$ and insert $u$ into every bag $B_t$. This preserves running intersection, covers the edge $\{u, v\}$ in any bag containing $v$, and increases the width by at most $1$ per chord, yielding a tree decomposition of $C_n + F$ of width at most $p + 2$. Standard dynamic programming over a nice tree decomposition of width $w$ solves any binary CSP with domain size $O(1)$ in time $2^{O(w)} \cdot \mathrm{poly}(n) = 2^{O(p)} \cdot \mathrm{poly}(n)$.

(ii) Let $t := \mathrm{tw}(G)$. If $t + 1 > n/4$, the bound holds trivially. Assume $t + 1 \le n/4$. By Robertson–Seymour's balanced separator theorem, there exists a vertex separator $S \subseteq V(G)$ with $|S| \le t + 1$ such that every connected component of $G - S$ has size at most $n/2$. Greedily grouping the components of $G - S$ into two disjoint unions $A$ and $B$ (with $V(G) = A \sqcup B \sqcup S$ and no edges between $A$ and $B$) gives a set $A$ with $\frac{n - |S|}{3} \le |A| \le \frac{2(n - |S|)}{3}$. Since $|S| \le n/4$, we have $|A| \ge \frac{n}{4}$ and $n - |A| \ge \frac{n}{4}$, hence $|A|(n - |A|) \ge \frac{3}{16} n^2$.

Define the test vector $f := (n - |A|)\mathbf{1}_A - |A|\mathbf{1}_{V \setminus A} \in \mathbb{R}^V$. Then $\sum_{v \in V} f(v) = 0$ (so $f \perp \mathbf{1}$), $\|f\|_2^2 = n |A|(n - |A|)$, and
$$f^\top L_G f = \sum_{uv \in E(G)} \bigl(f(u) - f(v)\bigr)^2 = n^2 \cdot |E(A, V \setminus A)|.$$
Because no edges join $A$ to $B$, every edge in $E(A, V \setminus A)$ is incident to $S$, so $|E(A, V \setminus A)| \le \Delta |S| \le \Delta (t + 1)$. By the Courant–Fischer Rayleigh quotient,
$$\lambda_2(L_G) \le \frac{f^\top L_G f}{\|f\|_2^2} = \frac{n \cdot |E(A, V \setminus A)|}{|A|(n - |A|)} \le \frac{n \cdot \Delta (t + 1)}{\frac{3}{16} n^2} = \frac{16\Delta (t + 1)}{3 n},$$
which rearranges to $t + 1 \ge \frac{3\lambda_2(L_G)}{16\Delta} n$. $\square$

---

## 5. Two-Endpoint Alternating Sums, Valuation Collapse, and Rational Agreement Undecidability (Theorem 4)

For a polynomial $P \in \mathbb{Q}[x]$ of degree $d$ and an integer $N \ge 1$, consider the finite alternating sum $S_N(P) := \sum_{k=0}^{N-1} (-1)^k P(k)$. Let $(\Delta Q)(x) := Q(x+1) - Q(x)$ be the forward difference operator and $(M Q)(x) := Q(x) + Q(x+1) = (2I + \Delta) Q(x)$.

**Theorem 4 (Unconditional, extending `arXiv:2612.13144`, with house fact Bhargava–Burungale `2611.16130`).**
1. *(Exact Polynomial Two-Endpoint Identity and Archimedean vs. $p$-Adic Valuation Collapse.)*
   For every polynomial $P \in \mathbb{Q}[x]$ of degree $d$, there is a unique polynomial $Q = M^{-1} P \in \mathbb{Q}[x]$ of degree $d$, given explicitly by
   $$Q(x) = \frac{1}{2}\sum_{j=0}^{d} \left(-\frac{1}{2}\right)^j (\Delta^j P)(x),$$
   such that for every integer $N \ge 1$,
   $$S_N(P) = Q(0) - (-1)^N Q(N).$$
   Consequently, for every polynomial $P \in \mathbb{Q}[x]$ and every odd prime $p$:
   - (i) *(Archimedean Abel damping)*: $\lim_{r \to 1^-} \sum_{k=0}^\infty (-r)^k P(k) = Q(0)$.
   - (ii) *(Odd-$p$-adic limit)*: $\lim_{m \to \infty}^{\mathbb{Q}_p} S_{p^m}(P) = 2\,Q(0)$ (recovering `arXiv:2612.13144`'s exact factor-of-$2$ ratio $-1/2 = 2(-1/4)$ for $P(x) = x$, $Q(x) = \frac{2x-1}{4}$, $p = 3$).
   - (iii) *(Even-$p$-adic limit)*: $\lim_{m \to \infty}^{\mathbb{Q}_p} S_{2p^m}(P) = 0$.
2. *(Polynomial-Time Evaluation vs. Diophantine Undecidability of Rational Valuation Agreement.)*
   - (i) Given $P \in \mathbb{Q}[x]$ in dense rational representation, $Q = M^{-1} P$ and both endpoints $Q(0)$ and $2Q(0)$ are computable in polynomial time.
   - (ii) Conversely, given a parametric polynomial family $P_{\mathbf{a}}(x) \in \mathbb{Z}[\mathbf{a}][x]$ ($\mathbf{a} = (a_1, \dots, a_m)$), deciding whether there exists a rational parameter $\mathbf{a} \in \mathbb{Q}^m$ for which the Archimedean damped limit and the odd-$p$-adic limit coincide — i.e., $Q_{\mathbf{a}}(0) = 2\,Q_{\mathbf{a}}(0)$ — is $\Sigma^0_1$-complete (undecidable) over $\mathbb{Q}$, even when $\deg_x P_{\mathbf{a}} \le 1$.

### Proof

**Part 1.** Because $\Delta$ lowers the degree of every nonconstant polynomial by $1$, $\Delta^{d+1} = 0$ on $\mathbb{Q}[x]_{\le d}$. Hence $M = 2(I + \frac{1}{2}\Delta)$ is invertible on $\mathbb{Q}[x]_{\le d}$ with inverse $M^{-1} = \frac{1}{2}\sum_{j=0}^d (-\frac{1}{2})^j \Delta^j$. Setting $Q := M^{-1} P$, we have $P(k) = Q(k) + Q(k+1)$ for all $k$, so
$$S_N(P) = \sum_{k=0}^{N-1} (-1)^k \bigl(Q(k) + Q(k+1)\bigr) = \sum_{k=0}^{N-1} (-1)^k Q(k) - \sum_{m=1}^{N} (-1)^m Q(m) = Q(0) - (-1)^N Q(N).$$

(i) For $|r| < 1$, substituting $P(k) = Q(k) + Q(k+1)$ and reindexing the second sum gives
$$\sum_{k=0}^\infty (-r)^k P(k) = \sum_{k=0}^\infty (-r)^k Q(k) - \frac{1}{r}\sum_{m=1}^\infty (-r)^m Q(m) = Q(0) + \left(1 - \frac{1}{r}\right)\sum_{m=1}^\infty (-r)^m Q(m).$$
Expressing $Q(m)$ in the binomial basis $Q(m) = \sum_{j=0}^d c_j \binom{m}{j}$ and using $\sum_{m=0}^\infty (-r)^m \binom{m}{j} = \frac{(-r)^j}{(1+r)^{j+1}}$ for $|r| < 1$, we see that $\sum_{m=1}^\infty (-r)^m Q(m)$ converges to a finite limit as $r \to 1^-$. Since $1 - \frac{1}{r} \to 0$ as $r \to 1^-$, the product vanishes and $\lim_{r \to 1^-} \sum_{k=0}^\infty (-r)^k P(k) = Q(0)$.

(ii)–(iii) For any odd prime $p$, $p^m$ is odd while $2p^m$ is even, so $(-1)^{p^m} = -1$ and $(-1)^{2p^m} = +1$. Thus $S_{p^m}(P) = Q(0) + Q(p^m)$ and $S_{2p^m}(P) = Q(0) - Q(2p^m)$. Since every polynomial $Q \in \mathbb{Q}[x]$ is continuous in the $p$-adic topology and $p^m, 2p^m \to 0$ in $\mathbb{Q}_p$, taking $m \to \infty$ yields $\lim_{m\to\infty}^{\mathbb{Q}_p} S_{p^m}(P) = 2Q(0)$ and $\lim_{m\to\infty}^{\mathbb{Q}_p} S_{2p^m}(P) = 0$.

**Part 2.** (i) Computing $Q = \frac{1}{2}\sum_{j=0}^d (-\frac{1}{2})^j \Delta^j P$ in the monomial basis amounts to solving the $(d+1) \times (d+1)$ upper-triangular rational linear system $M Q = P$ (with diagonal entries equal to $2$) by back-substitution, which takes polynomial time in $d$ and the bit-length of $P$.

(ii) The condition $Q_{\mathbf{a}}(0) = 2 Q_{\mathbf{a}}(0)$ is equivalent to $Q_{\mathbf{a}}(0) = 0$, which is a polynomial equation in $\mathbf{a}$ over $\mathbb{Q}$; hence existence of $\mathbf{a} \in \mathbb{Q}^m$ is in $\Sigma^0_1$ (by enumerating $\mathbb{Q}^m$). For $\Sigma^0_1$-hardness, given any Diophantine polynomial $F(\mathbf{a}) \in \mathbb{Z}[a_1, \dots, a_m]$, set
$$P_{\mathbf{a}}(x) := 4(1 + x) F(\mathbf{a})$$
(which has degree $1$ in $x$ whenever $F \neq 0$). Then $\Delta P_{\mathbf{a}} = 4 F(\mathbf{a})$, so $Q_{\mathbf{a}}(x) = \frac{1}{2}\bigl(4(1+x) F(\mathbf{a}) - 2 F(\mathbf{a})\bigr) = (1 + 2x) F(\mathbf{a})$, and $Q_{\mathbf{a}}(0) = F(\mathbf{a})$. Thus $Q_{\mathbf{a}}(0) = 2 Q_{\mathbf{a}}(0) \iff F(\mathbf{a}) = 0$. By house fact Bhargava–Burungale (`2611.16130`), deciding whether $F(\mathbf{a}) = 0$ has a solution in $\mathbb{Q}^m$ is $\Sigma^0_1$-complete. $\square$

---

## 6. Unified Four-Pillar Manin Hierarchy Synthesis (Theorem 5)

**Theorem 5 (Unconditional modulo `arXiv:2612.13631`, `arXiv:2612.13144`, and house facts; conditional placements marked as in Theorems 1–2).**
Across the four domains of Theorems 1–4, the same three-tier Manin complexity staircase governs the transition from tractable relaxations to combinatorial and Diophantine walls:

| Tier | Complexity Class | Minimum Overlap (Thm 1) | Cartesian Domination (Thm 2) | Cycle Spectral Connectivity (Thm 3) | Alternating-Sum Endpoints (Thm 4) |
|---|---|---|---|---|---|
| **Tier 1: Convex / Algebraic Floor** | $\mathrm{P}$ | First-variation mean-preserving subdivision LP $\tau^*(a, r)$ | Fractional domination $\gamma_f(G \square H) \ge \gamma_f(G)\gamma_f(H)$; Jacobson–Kinch when $\gamma = \rho$ | SDP certificate $L_G \succeq \alpha(I_n - \frac{1}{n}J_n)$; $p = O(\log n)$ chord CSPs ($\mathrm{tw} \le p+2$) | Exact $M^{-1} P$ evaluation of Archimedean $Q(0)$ and odd-$p$-adic $2Q(0)$ |
| **Tier 2: $\{0,1\}$-Box / Expander Wall** | $\mathrm{NP}$-complete / non-convex obstruction | Indefinite bilinear $\{0,1\}$-box minimum overlap; multi-plateau second-order obstructions (`hexagon:2612.00872`, Conditional) | $\gamma(G \square K_2) \le k$ on connected split graphs; fixed-invariant Cartesian-square blowup (`hexagon:2612.00871`, Conditional) | Linear chord threshold $p = \Omega(n)$ for $\lambda_2 = \Omega(1)$ forcing $\mathrm{tw}(G) = \Omega(n)$ (with `arXiv:2612.13631`) | — |
| **Tier 3: Rational Diophantine Ceiling** | $\Sigma^0_1$-complete (undecidable) | — | — | — | Existence of $\mathbf{a} \in \mathbb{Q}^m$ with Archimedean/$p$-adic endpoint agreement $Q_{\mathbf{a}}(0) = 2Q_{\mathbf{a}}(0)$ (`2611.16130`) |

### Proof

Direct synthesis of Theorems 1–4. $\square$

---

## Open Questions

1. **Exact Complexity of Fixed-Grid Continuous Minimum Overlap.** Theorem 1(2) places first-order mean-preserving subdivision descent in $\mathrm{P}$. Is computing the global minimum $\min_{a \in [0,1]^m, \sum a_j = m/2} \mathcal{O}(f_a)$ on a fixed $m$-grid $\mathrm{NP}$-hard (even to additive $1/\mathrm{poly}(m)$ accuracy), or do structured second-order SDP hierarchies (sum-of-squares) tighten Haugland–White's lower bounds on $c^* = \lim_{n\to\infty} M(n)/n$?
2. **Complexity of Cartesian-Square Domination $\gamma(G \square G) \le k$ on Split Graphs.** Theorem 2(2) proves $\mathrm{NP}$-completeness of $\gamma(G \square K_2) \le k$ on connected split graphs. Does the diagonal problem $\gamma(G \square G) \le k$ remain $\mathrm{NP}$-complete on connected split graphs, and can the extremal packing profiles of `hexagon:2612.00871` be certified by a polynomial-time SDP relaxation stronger than $\gamma_f(G)^2$?
3. **Optimal Chord Placement on Cycles in the Intermediate Regime $p = \omega(1) \cap o(n)$.** Theorem 3(1)–(2) shows $\max_{|F|=p} \lambda_2(L_{C_n + F}) = \frac{4\pi^2 k^2}{n^2} + O(n^{-3})$ for fixed $p$ (`arXiv:2612.13631`) and $\lambda_2 = o(1)$ throughout $p = o(n)$. Does the leading asymptotic $4\pi^2 (\lfloor p/2 \rfloor + 1)^2 / n^2$ persist uniformly up to $p = o(n)$, and is deciding $\max_{|F| = p} \lambda_2(L_{C_n + F}) \ge \alpha$ $\mathrm{NP}$-hard when $p$ is part of the input?
4. **Uniform $p$-Adic vs. Archimedean Endpoints for $q$-Difference / Mahler Families.** Theorem 4 classifies polynomial alternating sums via $M = 2I + \Delta$. What is the corresponding two-endpoint valuation-agreement dichotomy for $q$-deformed alternating sums and Mahler-type functional equations?

---

## References and Provenance

- **J. Perez Alvaro, J. Shen**, *"Asymptotically optimal edge placement for algebraic connectivity in cycle graphs"*, `arXiv:2612.13631` (2026).
- **S. Hu, M.-S. Kim**, *"Two endpoints of an alternating sum"*, `arXiv:2612.13144` (2026).
- **C. Fang**, *"Mean-preserving subdivisions in the minimum-overlap problem"*, `hexagon:2612.00872` (2026) — unaudited AI-written work (`authorshipMode: no-human-author-claimed`, `humanUnderstanding: none`); all results depending on it are explicitly marked **Conditional on `hexagon:2612.00872`**.
- **C. Fang**, *"Extremal packing profiles for Vizing's domination bound"*, `hexagon:2612.00871` (2026) — unaudited AI-written work (`authorshipMode: no-human-author-claimed`, `humanUnderstanding: none`); all results depending on it are explicitly marked **Conditional on `hexagon:2612.00871`**.
- **M. Bhargava, A. Burungale** (`2611.16130`, `2612.08971`): $\mathbb{Z}$ Diophantine in $\mathbb{Q}$ and totally real number fields (house fact).
- Classical background: P. Erdős (1955) minimum-overlap problem; J. K. Haugland (1996, 2016) and E. P. White (2022) continuous step-function formulations; V. G. Vizing (1968), M. S. Jacobson & L. F. Kinch (1984), D. C. Fisher & J. Ryan (1992) domination in Cartesian products; N. Robertson & P. D. Seymour (1986) treewidth balanced separators.
- Related crossover notes in this repository: `ClutterPersistenceE8ChromaticAndDifferenceConstraintManinCrossover`, `FourTermSidonSumProductAndSparseManinCrossover`.
