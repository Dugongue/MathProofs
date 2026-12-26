# Part I: Padding, Weak-ETH, Irregular-Rank Phase Transitions, and Subexponential Canonization

This part establishes four theorems analyzing the quantitative complexity-theoretic boundary of Hair–Sahai (`arXiv:2612.40922`, cited as **[HS26]**), integrating it with our Weak-ETH equivalence class (`../WeakETHClassAndCountingBarriersAfterSubexponentialTSP/README.md`, cited as **[WETH]**) and the unbounded-padding canonization equivalence (`../CanonicalFormsAndPNP/PROOF.md`, cited as **[CF]**).

---

## Preliminaries & Exact Quantifier Conventions

- **PKE security ([HS26, §1.1]):** Regev's subset-sum PKE scheme ([HS26, §3]) is **secure** if no uniform PPT adversary achieves distinguishing advantage $\ge M^{-B}$ for *infinitely many* security parameters $M$ (for any fixed integer $B \ge 1$). It is **i.o.-secure** if no uniform PPT adversary achieves advantage $\ge M^{-B}$ for *all sufficiently large* $M$.
  - Breaking **secure** PKE yields an adversary succeeding at *infinitely many* $M$, so [HS26, Theorem 6.2] yields a classical randomized one-sided-error algorithm for $\mathsf{GapSVP}_{n^\kappa}$ (never accepting a NO instance) succeeding with probability $\ge 1 - 2^{-P}$ on every YES instance of rank $n \in [x, a x^\rho]$ for *infinitely many* powers of two $x$, in time $2^{O(n^{\rho(1-\kappa)}(\ln n)^{C_0+3})}\operatorname{poly}(b, P)$ (where $\kappa \in (0,1)$ and $\rho \ge 1$ are rationals with $\rho(1-\kappa) < 1$, $a \ge 2$ is an integer, and $C_0$ is the constant of [HS26, Theorem 7.1]).
  - Breaking **i.o.-secure** PKE yields an adversary succeeding at *all sufficiently large* $M$, so [HS26, Theorem 6.1] yields the same algorithm at *all sufficiently large* ranks $n$.
- **Weak-ETH ([WETH, §0]):** For a problem $P$ with size parameter $s$ and input bit length $b$:
  - $\mathrm{rWETH}(P)$: for every $\delta > 0$, no bounded-error randomized algorithm running in time $2^{O(s^{1-\delta})}\operatorname{poly}(b)$ decides $P$ on *all sufficiently large* $s$.
  - $\mathrm{ae\text{-}rWETH}(P)$: for every $\delta > 0$, no bounded-error randomized algorithm running in time $2^{O(s^{1-\delta})}\operatorname{poly}(b)$ decides $P$ on *infinitely many* $s$.
- **Regular vs. Irregular Rank Blowup:** A polynomial-time Karp reduction $R : P \to \mathsf{GapSVP}_{n^\kappa}$ has **rank blowup in $[u_1, u_2]$** ($0 < u_1 \le u_2$) if there exist constants $0 < c_1 \le c_2$ such that every size-$s$ instance $I$ of $P$ maps to a rational Gram matrix of rank $n(I) \in [c_1 s^{u_1}, c_2 s^{u_2}]$. When $u_1 = u_2 = u$, we call $R$ **regular of blowup exponent $u$**.

---

## Theorem 1.1 (Honest-Padding & Non-Vacuity Theorem; Sharp Reduction-Blowup Threshold Law)

**(a) Exact Vacuous-Padding Criterion.** Let $L$ be any promise problem with size parameter $s$ decidable unconditionally in worst-case (randomized) time $2^{O(T_0(s))}\operatorname{poly}(b)$ (e.g., $T_0(s) = s$ for $3\text{-}\mathsf{SAT}$ on $s$ variables, or $T_0(s) = s^{\gamma_0}$ for any $\mathsf{PromiseNP}$ problem with $O(s^{\gamma_0})$-bit witnesses). For any non-decreasing, polynomial-time computable padding length $f : \mathbb{Z}_{\ge 1} \to \mathbb{Z}_{\ge 1}$ with $f(s) \ge s$, define the padded problem
$$
L_f = \bigl\{(x, 0^{f(s) - s}) : x \in L \text{ has parameter } s\bigr\}
$$
with new parameter $N = f(s)$. Then $L_f$ is unconditionally decidable in time $2^{O(T_0(f^{-1}(N)))}\operatorname{poly}(b, N)$ (where $f^{-1}(N) = \max\{s : f(s) \le N\}$). Consequently, for any target exponent $\beta \in (0, 1)$, the hypothesis "$L_f$ is hard for time $2^{N^\beta}$" is:
1. **Unconditionally FALSE (vacuous)** whenever $T_0(f^{-1}(N)) = o(N^\beta)$. In particular, when $T_0(s) = \Theta(s^{\gamma_0})$ and $f(s) = \Theta(s^u)$, it is unconditionally false iff $u\beta > \gamma_0$. For instance, padding $3\text{-}\mathsf{SAT}$ ($\gamma_0 = 1$) with $s^3$ zeroes ($u = 3$) at target $\beta = 1/2$ ($2^{\sqrt{N}}$) gives $u\beta = 3/2 > 1$ and $T_0(f^{-1}(N)) = \Theta(N^{1/3}) = o(N^{1/2})$, so the hypothesis is unconditionally false and any cryptographic primitive (including PKE and $i\mathcal{O}$) follows vacuously.
2. **Non-vacuous (Weak-ETH equivalent)** whenever $T_0(s) = \Theta(s)$ and $1 \le u < 1/\beta$, in which case hardness of $L_f$ for time $2^{N^\beta}$ is equivalent to hardness of $L$ for time $2^{\Theta(s^{1-\delta})}$ with $\delta = 1 - u\beta > 0$.
3. **At the ETH boundary** when $T_0(s) = \Theta(s)$ and $u = 1/\beta$.

**(b) Sharp Reduction-Blowup Threshold Law for [HS26].** Let $P$ be a promise problem with unconditional upper bound $2^{O(s^{\gamma_0})}\operatorname{poly}(b)$, and let $R : P \to \mathsf{GapSVP}_{n^\kappa}$ (fixed rational $\kappa \in (0, 1)$) be a polynomial-time Karp reduction with regular rank blowup $u > 0$. Composing $R$ with [HS26, Theorem 6.2] at rational $\rho \ge 1$ ($\rho(1-\kappa) < 1$) and $a = \lceil 2 c_2 / c_1 \rceil$ yields, from any PPT adversary breaking Regev's PKE, a randomized one-sided-error algorithm for $P$ running in time
$$
2^{O\bigl(s^{u\rho(1-\kappa)}(\ln s)^{C_0+3}\bigr)}\operatorname{poly}(b)
$$
on infinitely many $s$ (and on all large $s$ if i.o.-PKE is broken). Therefore, the composed implication strictly beats the $2^{O(s^{\gamma_0})}$ upper bound by a polynomial factor in the exponent **if and only if**
$$
u \rho (1-\kappa) < \gamma_0.
$$
For $\gamma_0 = 1$ ($3\text{-}\mathsf{SAT}$ and the entire Weak-ETH class) and optimal $\rho = 1$, this threshold is
$$
u(1-\kappa) < 1 \iff u < \frac{1}{1-\kappa}.
$$
In the NP-hard regime $\kappa = 1/2 - \varepsilon$ ($0 < \varepsilon < 1/2$), this requires $u < \frac{2}{1+2\varepsilon} < 2$ (approaching $u < 2$ as $\varepsilon \to 0^+$). By contrast, the NP-hardness construction cited in [HS26, Theorem 8.6] has rank $n > (s+2)^{144}$, i.e., $u \ge 144$, giving composed exponent $u(1-\kappa) > 144(1/2+\varepsilon) > 72$, exceeding the non-vacuity threshold by a factor of $> 72$.

**(c) Non-Vacuity of $\mathsf{GapSVP}_{n^{1/2-\varepsilon}}$ vs. Polynomial Zero-Padding.** For $\mathsf{GapSVP}_{n^\kappa}$ in rank $n$ ($\kappa \in (0, 1)$), BKZ-$k$ achieves Hermite factor $\delta_k^n$ with $\delta_k = k^{1/(2k) + o(1/k)}$. Achieving $\delta_k^n \le n^\kappa$ requires $\frac{n \ln k}{2k} \le \kappa \ln n (1 + o(1))$, hence block size $k \ge \frac{n}{2\kappa}(1 - o(1)) = \Theta(n)$. With $2^{\Theta(k)}$ SVP sieving, the best known running time is $2^{\Theta(n)}$ (or $2^{\Theta(\sqrt{b})}$ in bit length $b = \tilde\Theta(n^2)$), whereas [HS26, Theorem 1.2] requires hardness only for time $2^{n^{1-\kappa}(\ln n)^C} = 2^{b^{(1-\kappa)/2 + o(1)}}$. Thus there is a strict polynomial exponent gap ($1$ vs. $1-\kappa$ in rank, or $1/2$ vs. $(1-\kappa)/2$ in bit length) between known algorithms and [HS26]'s hypothesis.
- *Corollary (Rank-Compression Obstruction):* Under the hypothesis of [HS26, Theorem 1.2] at factor $n^\kappa$, no randomized polynomial-time (or $2^{n^{1-\kappa-\eta}}$-time) algorithm can compress arbitrary rank-$n$ $\mathsf{GapSVP}_{n^\kappa}$ instances to equivalent instances of any $2^{O(s)}$-solvable problem of effective size $s = O(n^{1-\kappa-\eta})$ for any $\eta > 0$.

### Proof
**(a)** On input $(x, 0^{f(s)-s})$ of parameter $N = f(s)$, strip the trailing zeroes in $O(N)$ time to recover $x$ of parameter $s \le f^{-1}(N)$, and run the unconditional $2^{O(T_0(s))}\operatorname{poly}(b)$ algorithm. The total time is $O(N) + 2^{O(T_0(f^{-1}(N)))}\operatorname{poly}(b) = 2^{O(T_0(f^{-1}(N)))}\operatorname{poly}(b, N)$. When $T_0(f^{-1}(N)) = o(N^\beta)$, this is $o(2^{N^\beta})$ for all sufficiently large $N$, falsifying hardness for time $2^{N^\beta}$ unconditionally. When $T_0(s) = \Theta(s)$ and $f(s) = \Theta(s^u)$, $N^\beta = \Theta(s^{u\beta})$, so $u\beta > 1$ gives $T_0(f^{-1}(N)) = \Theta(N^{1/u}) = o(N^\beta)$, while $1 \le u < 1/\beta$ gives $2^{N^\beta} = 2^{\Theta(s^{1-\delta})}$ with $\delta = 1 - u\beta > 0$.

**(b)** Let $R$ map every size-$s$ instance $I$ of $P$ to a $\mathsf{GapSVP}_{n^\kappa}$ instance of rank $n(I) \in [c_1 s^u, c_2 s^u]$ and bit length $b' = \operatorname{poly}(b, s)$. Apply [HS26, Theorem 6.2] with rational $\rho \ge 1$ ($\rho(1-\kappa) < 1$), $a = \lceil 2 c_2 / c_1 \rceil$, and $P_0 = 2$. From a PPT adversary breaking Regev's PKE, we obtain a randomized one-sided-error algorithm $\mathcal{B}$ succeeding on all ranks in $[x, a x^\rho]$ for infinitely many powers of two $x$. For each sufficiently large such $x$, set $s_x := \lceil (x/c_1)^{1/u} \rceil$. Then for every size-$s_x$ instance $I$ of $P$:
$$
c_1 s_x^u \ge x, \qquad c_2 s_x^u \le c_2 \bigl((x/c_1)^{1/u} + 1\bigr)^u = \frac{c_2}{c_1}(1+o(1))x \le a x \le a x^\rho
$$
for all large $x$. Thus $n(I) \in [x, a x^\rho]$, so $\mathcal{B}(R(I))$ decides $I$ with error $\le 1/4$ (zero false positives) in time
$$
2^{O\bigl(n(I)^{\rho(1-\kappa)}(\ln n(I))^{C_0+3}\bigr)}\operatorname{poly}(b') = 2^{O\bigl(s_x^{u\rho(1-\kappa)}(\ln s_x)^{C_0+3}\bigr)}\operatorname{poly}(b).
$$
Since $x \to \infty$, $\{s_x\}$ is infinite (and if i.o.-PKE is broken, every large $x$ is good, so every large $s$ is covered). The exponent $u\rho(1-\kappa)$ is strictly less than $\gamma_0$ iff $u\rho(1-\kappa) < \gamma_0$. Conversely, if $u\rho(1-\kappa) \ge \gamma_0$, the time bound is $\Omega(2^{s^{\gamma_0}})$, which does not beat the unconditional $2^{O(s^{\gamma_0})}$ bound.

**(c)** Immediate from the BKZ Hermite factor relation $\delta_k^n \le n^\kappa \iff \frac{n \ln k}{2k}(1+o(1)) \le \kappa \ln n$; since $k = o(n)$ would give $\frac{n\ln k}{2k} = \omega(\ln n)$, we must have $k = \Omega(n)$, whence $\ln k = \ln n + O(1)$ and $k \ge \frac{n}{2\kappa}(1-o(1))$. The Rank-Compression Corollary follows by composing the hypothetical compressor with the $2^{O(s)}$ solver to obtain a $2^{O(n^{1-\kappa-\eta})}\operatorname{poly}(b)$ solver contradicting [HS26, Theorem 1.2]. $\square$

---

## Theorem 1.2 (Quantitative Weak-ETH-to-PKE Transfer across $\mathcal{W}^+$ & Fine-Grained Trilemma)

Let $\mathcal{W}$ be the Weak-ETH equivalence class of [WETH, Theorems 1 & 1W]:
$$
\mathcal{W} = \bigl\{\,3\text{-}\mathsf{SAT},\; \mathsf{DirHam},\; \mathsf{UndirHam},\; \mathsf{TSP}_{\mathrm{arb}},\; \mathsf{MinWt}\text{-}3\text{-}\mathsf{SAT}_{\mathrm{arb}},\; k\text{-}\mathsf{SetCover}\ (k \ge 3),\; \mathsf{X3C},\; \mathsf{LightSparseCSP}\,\bigr\},
$$
and let $\mathcal{W}^+ = \mathcal{W} \cup \{\mathsf{SubsetSum}\}$ (Weak-ETH-hard by [WETH, Proposition 1S]). Let $C_{\mathrm{sp}} > 0$ denote the density exponent of the Calabro–Impagliazzo–Paturi sparsification lemma (a $3$-CNF on $N$ variables decomposes into $\le 2^{N^{1-\alpha}}$ $3$-CNFs of $\le N^{1+C_{\mathrm{sp}}\alpha}$ clauses).

**Lemma 1.2.1 (Exact-Size Paddability of $\mathcal{W}^+$).** Every problem $P \in \mathcal{W}^+$ admits a deterministic linear-time padding map taking any instance $I$ of parameter $s$ and any target $s' \ge s$ (with $s' \equiv s \pmod 3$ for $\mathsf{X3C}$) to an equivalent instance $I'$ of exact parameter $s'$.

*Proof of Lemma 1.2.1.* For $3\text{-}\mathsf{SAT}$, $\mathsf{MinWt}\text{-}3\text{-}\mathsf{SAT}_{\mathrm{arb}}$, and $\mathsf{LightSparseCSP}$, add $s' - s$ unconstrained dummy variables of weight $0$. For $\mathsf{DirHam}$ / $\mathsf{TSP}_{\mathrm{arb}}$, replace one vertex $v$ by a directed path $v_1 \to \cdots \to v_{s'-s+1}$ of weight $0$, transferring in-arcs to $v_1$ and out-arcs to $v_{s'-s+1}$. For $\mathsf{UndirHam}$, subdivide an edge incident to a forced degree-$2$ vertex $s'-s$ times (or replace a vertex by a $3$-vertex gadget with a degree-$2$ middle vertex when $s'-s \ge 2$). For $k$-$\mathsf{SetCover}$ ($k \ge 3$), add $s'-s$ fresh elements covered by $\lceil(s'-s)/k\rceil$ disjoint $k$-sets and increase the budget by $\lceil(s'-s)/k\rceil$; for $\mathsf{X3C}$, add $(s'-s)/3$ disjoint $3$-sets of fresh elements. For $\mathsf{SubsetSum}$, add $s'-s$ zero-valued items. $\square$

**Theorem 1.2.** Fix a rational $\kappa \in (0, 1)$. Suppose **some** problem $P \in \mathcal{W}^+$ admits a polynomial-time Karp reduction to $\mathsf{GapSVP}_{n^\kappa}$ with regular rank blowup $u$ satisfying $u(1-\kappa) < 1$, and set $\delta_P := 1 - u(1-\kappa) > 0$. Then:
1. **(Security from Weak-ETH):** $\mathrm{ae\text{-}rWETH}(3\text{-}\mathsf{SAT})$ implies that Regev's PKE scheme ([HS26, §3]) is **secure**; and $\mathrm{rWETH}(3\text{-}\mathsf{SAT})$ implies that Regev's PKE scheme is **i.o.-secure**.
2. **(Exact Quantitative Exponent Map):** If Regev's PKE is not secure (resp., not i.o.-secure), then **every** problem $Q \in \mathcal{W}$ admits a bounded-error randomized algorithm running in time $2^{s^{1 - \delta_Q + o(1)}}\operatorname{poly}(b)$ on infinitely many $s$ (resp., all sufficiently large $s$), where first $3\text{-}\mathsf{SAT}$ achieves
   $$
   \delta_{\mathrm{3SAT}} = \begin{cases} \delta_P & \text{if } P \in \{3\text{-}\mathsf{SAT},\; \mathsf{MinWt}\text{-}3\text{-}\mathsf{SAT}_{\mathrm{arb}}\}, \\[4pt] \dfrac{\delta_P}{1 + C_{\mathrm{sp}}(1-\delta_P)} & \text{otherwise}, \end{cases}
   $$
   and from $\delta := \delta_{\mathrm{3SAT}}$, every target $Q \in \mathcal{W}$ achieves:

   | Target problem $Q \in \mathcal{W}$ | Exact saving exponent $\delta_Q$ | Running time |
   |---|---|---|
   | $3\text{-}\mathsf{SAT}$ ($N$ vars) | $\delta$ | $2^{N^{1-\delta + o(1)}}$ |
   | $\mathsf{LightSparseCSP}$ ($N$ vars) | $\delta$ | $2^{N^{1-\delta + o(1)}}$ |
   | $\mathsf{DirHam}$ / $\mathsf{UndirHam}$ ($n$ vertices) | $\dfrac{\delta}{2-\delta}$ | $2^{n^{1-\delta/(2-\delta) + o(1)}}$ |
   | $k$-$\mathsf{SetCover}$ ($k \ge 3$, universe $n$) | $\dfrac{\delta}{1 + (k-1)(1-\delta)}$ | $2^{n^{1-\delta/(1+(k-1)(1-\delta)) + o(1)}}$ |
   | $\mathsf{X3C}$ (universe $n$) | $\dfrac{\delta}{3 - 2\delta}$ | $2^{n^{1-\delta/(3-2\delta) + o(1)}}$ |
   | $\mathsf{MinWt}\text{-}3\text{-}\mathsf{SAT}_{\mathrm{arb}}$ ($N$ vars, wt $W$) | $\dfrac{\delta}{4 - 3\delta}$ | $\operatorname{poly}(N, \log W)\,2^{N^{1-\delta/(4-3\delta) + o(1)}}$ |
   | $\mathsf{TSP}_{\mathrm{arb}}$ ($n$ vertices, wt $W$) | $\dfrac{\delta}{8 - 7\delta}$ | $\operatorname{poly}(n, \log W)\,2^{n^{1-\delta/(8-7\delta) + o(1)}}$ |

   *(Remark: Substituting $\tau = \delta/(4-3\delta)$ into $\tau/(2-\tau)$ yields $\frac{\delta}{8-7\delta}$, refining the prose expression $\delta/(8-\delta)$ in [WETH]'s summary.)*

**Corollary 1.2.2 (The Weak-ETH–PKE–Blowup Fine-Grained Trilemma).** For every rational $\kappa \in (0, 1)$, at least one of the following holds: (1) Regev's PKE ([HS26, §3]) is secure; (2) $\mathrm{ae\text{-}rWETH}(3\text{-}\mathsf{SAT})$ is false; (3) every polynomial-time Karp reduction from any $P \in \mathcal{W}^+$ to $\mathsf{GapSVP}_{n^\kappa}$ with regular rank blowup $u$ satisfies $u \ge \frac{1}{1-\kappa}$ (approaching $u \ge 2$ as $\kappa \to (1/2)^-$).

### Proof
Suppose Regev's PKE is not secure (the i.o.-PKE case replaces "infinitely many" by "all sufficiently large"). By Theorem 1.1(b) with $\rho = 1$, $P$ has a randomized one-sided-error algorithm $\mathcal{A}_P$ running in time $2^{O(s^{1-\delta_P}(\ln s)^{C_0+3})}\operatorname{poly}(b)$ succeeding on an infinite set $S_P \subseteq \mathbb{Z}_{\ge 1}$.

**Step 1 ($P \to 3\text{-}\mathsf{SAT}$).** If $P \in \{3\text{-}\mathsf{SAT}, \mathsf{MinWt}\text{-}3\text{-}\mathsf{SAT}_{\mathrm{arb}}\}$, setting weights to $0$ gives $\delta_{\mathrm{3SAT}} = \delta_P$. Otherwise set $\alpha^* := \frac{\delta_P}{1 + C_{\mathrm{sp}}(1-\delta_P)}$, so $1 - \alpha^* = (1 + C_{\mathrm{sp}}\alpha^*)(1-\delta_P)$. For each large $s \in S_P$, choose $N$ maximal so that the linear-size reduction from a sparse $3$-CNF with $N$ variables and $\le N^{1+C_{\mathrm{sp}}\alpha^*}$ clauses to $P$ ([WETH, Theorem 1 & Proposition 1S]) produces parameter $\le s$ (for $k$-$\mathsf{SetCover}$ with $k > 3$, add $k-3$ shared dummy elements to every $3$-set of $\mathsf{X3C}$). Given a $3$-CNF $\Phi$ on $N$ variables, apply CIP sparsification at $\alpha = \alpha^*$ to obtain $\le 2^{N^{1-\alpha^*}}$ sparse $3$-CNFs, reduce each to $P$, pad to exact size $s$ by Lemma 1.2.1 (for $\mathsf{X3C}$, pad to $\{s-2,s-1,s\}$, all lying in the same good interval $[x, ax]$), and run $\mathcal{A}_P$ amplified to error $\le 2^{-2N}$. Total time is $2^{N^{1-\alpha^*+o(1)}}$ on infinitely many $N$.

**Step 2 ($3\text{-}\mathsf{SAT} \to Q \in \mathcal{W}$).** For each large good $N \in S_{\mathrm{3SAT}}$, choose $n_Q$ maximal so that every $3$-CNF query produced by the reductions of [WETH, Theorems 1 & 1W] on a size-$n_Q$ instance of $Q$ has $\le N$ variables, pad every query to exact size $N$ via Lemma 1.2.1, and invoke the amplified $3\text{-}\mathsf{SAT}$ solver:
- $\mathsf{LightSparseCSP}$: Tseitin gives $N_0 = n_Q(\log n_Q)^{O(1)} \le N$, time $2^{n_Q^{1-\delta+o(1)}}$.
- $\mathsf{DirHam}$ / $\mathsf{UndirHam}$: $2^{\tilde O(n_Q^{1-\eta})}$ sparse subgraphs encoded on $O(n_Q^{1+\eta}\log n_Q) \le N$ variables; balancing $1-\eta = (1+\eta)(1-\delta)$ gives $\eta = \delta/(2-\delta)$.
- $k$-$\mathsf{SetCover}$ (and $\mathsf{X3C}$ at $k=3$): $2^{\tilde O(n_Q^{1-\eta})}$ subfamilies encoded on $O_k(n_Q^{1+(k-1)\eta}) \le N$ variables; balancing gives $\eta = \delta/(1+(k-1)(1-\delta))$.
- $\mathsf{MinWt}\text{-}3\text{-}\mathsf{SAT}_{\mathrm{arb}}$: queries of size $O(t^3 n_Q \log t) \le N$ ($t = n_Q^\tau$); balancing $1-\tau = (1+3\tau)(1-\delta)$ gives $\tau = \delta/(4-3\delta)$.
- $\mathsf{TSP}_{\mathrm{arb}}$: combine sparse-subgraph enumeration at $r = n_Q^\eta$ with $\mathsf{MinWt}\text{-}3\text{-}\mathsf{SAT}_{\mathrm{arb}}$; balancing $1-\eta = (1+\eta)(1-\tau)$ gives $\eta = \tau/(2-\tau) = \delta/(8-7\delta)$. $\square$

---

## Theorem 1.3 (Irregular-Rank Phase Transition: Orthogonal Lattice Padding vs. Interval-Stretching)

Suppose a Karp reduction $R : P \to \mathsf{GapSVP}_{n^\kappa}$ (fixed rational $\kappa \in (0, 1)$) has **irregular rank blowup** $n(I) \in [c_1 s^{u_1}, c_2 s^{u_2}]$ with $0 < u_1 < u_2$. Consider the continuous family of **hybrid strategies** parameterized by $v \in [u_1, u_2]$: pad every output lattice of rank $n < n_{\mathrm{mid}} := \lceil c_1 s^v \rceil$ up to rank $n_{\mathrm{mid}}$ by adjoining $n_{\mathrm{mid}} - n$ mutually orthogonal vectors of length $2 n_{\mathrm{mid}}$ perpendicular to $L$ ([HS26, Remark 6.3]), leave lattices of rank $\ge n_{\mathrm{mid}}$ unchanged, and run [HS26, Theorem 6.2] with interval exponent $\rho = u_2 / v$ and effective approximation exponent $\kappa' = \kappa (u_1 / v) - \eta$.

**(a) Exact Hybrid Cost Function & Extremal Optimality.** The running time of the hybrid strategy at $v \in [u_1, u_2]$ is $2^{s^{E(v) + o(1)}}\operatorname{poly}(b)$, where
$$
E(v) \;=\; u_2 \cdot \frac{u_2}{v} \left(1 - \kappa \frac{u_1}{v}\right) \;=\; \frac{u_2^2}{v} - \frac{\kappa u_1 u_2^2}{v^2}.
$$
$E(v)$ is strictly increasing on $(0, 2\kappa u_1)$ and strictly decreasing on $(2\kappa u_1, \infty)$, with a unique global maximum at $v = 2\kappa u_1$. Therefore, **no interior hybrid $v \in (u_1, u_2)$ is ever optimal**:
$$
E^* \;=\; \min\bigl(E(u_1),\; E(u_2)\bigr) \;=\; \min\!\left(\frac{u_2^2}{u_1}(1-\kappa),\;\; u_2 - \kappa u_1\right),
$$
with exact gap $E(u_1) - E(u_2) = \frac{(u_2 - u_1)(u_2(1-\kappa) - \kappa u_1)}{u_1}$.

**(b) Sharp Regime Phase Transition.**
1. **Entire NP-hard regime ($\kappa \in (0, 1/2]$):** Since $2\kappa u_1 \le u_1 < u_2$, $E(v)$ is strictly decreasing on $[u_1, u_2]$. Hence **pure Orthogonal Lattice Padding ($v = u_2$, $\rho = 1$)** strictly beats both pure Interval-Stretching ($v = u_1$) and every hybrid, achieving $E^* = u_2 - \kappa u_1$ (non-vacuity threshold $u_2 - \kappa u_1 < 1$).
2. **$\mathsf{NP}\cap\mathsf{coNP}$ regime ($\kappa \in (1/2, 1)$):** There is a sharp phase transition at $\frac{u_2}{u_1} = \frac{\kappa}{1-\kappa} > 1$:
   - If $1 < \frac{u_2}{u_1} < \frac{\kappa}{1-\kappa}$, **pure Interval-Stretching ($v = u_1$, $\rho = u_2/u_1$)** is strictly optimal with $E^* = \frac{u_2^2}{u_1}(1-\kappa)$ (and automatically satisfies $\rho(1-\kappa) < \kappa < 1$).
   - If $\frac{u_2}{u_1} > \frac{\kappa}{1-\kappa}$, **pure Orthogonal Lattice Padding ($v = u_2$, $\rho = 1$)** is strictly optimal with $E^* = u_2 - \kappa u_1$.

### Proof
Adjoining $n_{\mathrm{mid}} - n$ orthogonal vectors of length $2 n_{\mathrm{mid}}$ yields $L'$ of rank $n_{\mathrm{mid}}$ with $\lambda_1(L') = \min(\lambda_1(L), 2 n_{\mathrm{mid}})$. YES instances retain $\lambda_1(L') \le 1$; NO instances have $\lambda_1(L') > (c_1 s^{u_1})^\kappa > n_{\mathrm{mid}}^{\kappa'}$ for any fixed rational $\kappa' < \kappa u_1/v$ and large $s$, while unpadded lattices ($n \ge n_{\mathrm{mid}}$) satisfy $\lambda_1(L) > n^\kappa \ge n^{\kappa'}$. Applying [HS26, Theorem 6.2] with rational $\rho \to (u_2/v)^+$ and $a = \lceil 2c_2/c_1^\rho \rceil$ puts $[c_1 s_x^v, c_2 s_x^{u_2}] \subseteq [x, ax^\rho]$ at $s_x = \lceil (x/c_1)^{1/v}\rceil$, yielding exponent $E(v) = \frac{u_2^2}{v} - \frac{\kappa u_1 u_2^2}{v^2}$. Since $E'(v) = \frac{u_2^2(2\kappa u_1 - v)}{v^3}$, $E$ increases on $(0, 2\kappa u_1)$ and decreases on $(2\kappa u_1, \infty)$, so its minimum over $[u_1, u_2]$ lies at $\{u_1, u_2\}$. Comparing $E(u_1)$ and $E(u_2)$ gives the stated exact gap and phase transition. $\square$

---

## Theorem 1.4 (Subexponential Canonization-vs.-PKE Dichotomy & Padding-Invariance Obstruction)

For any oracle $A$, let $\mathsf{Ker}^A$ be the equivalence relations on $\{0,1\}^*$ with a polynomial-time complete invariant relative to $A$, and $\mathsf{PEq}^A$ the polynomial-time decidable equivalence relations ([CF]). Write $\mathsf{CF}_{O(m^k)}^A(T)$ (resp. $\mathsf{rCF}_{O(m^k)}^A(T)$) for relations having a deterministic (resp. per-input $2/3$-success randomized) canonical form computable in time $T(m)$ with output length $|c(z)| \le C(m+1)^k$, and $\mathsf{CF}_{\mathrm{len}}^A(T)$ (resp. $\mathsf{rCF}_{\mathrm{len}}^A(T)$) for length-nonincreasing canonical forms ($|c(z)| \le |z|$).

**(a) Subexponential Anchor-Escape Threshold for [CF].** Fix an oracle $A$ and $L \in \mathsf{NP}^A$ with verifier $V^A(x, w)$ and witness length $|w| \le (|x|+2)^e$ ($e \ge 1$). Define the **unbounded-rational-padding anchor relation** $R_L^{\mathbb{Q}} \in \mathsf{Ker}^A$ with classes indexed by $(x, p, q)$ ($p, q \in \mathbb{Z}_{\ge 1}$):
- Anchor: $a(x, p, q) = 0 \gamma(x) 1^p 0 1^q 0\, 0^{\lceil (|x|+2)^{p/q} \rceil}$;
- Witness strings: $b(x, p, q, w) = 1 \gamma(x) 1^p 0 1^q 0 w$ for $V^A(x, w) = 1$;
- All other strings are singletons.

Then:
1. *(Unrestricted subexponential output breaks polynomial anchors):* If $c^A$ runs in time $2^{C m^\alpha}$ ($\alpha \in (0, 1)$) without a polynomial output-length bound, forcing $|a| > 2^{C m_w^\alpha}$ requires $p/q = \Theta\bigl(n^{e\alpha/(1-\alpha)}/(\log n)^{1/(1-\alpha)}\bigr)$, making $|a|$ superpolynomial and $c^A(a)$ doubly exponential.
2. *(Exact polynomial-output threshold):* If $R_L^{\mathbb{Q}} \in \mathsf{CF}_{O(m^k)}^A(2^{O(m^\alpha)})$ (resp. $\mathsf{rCF}_{O(m^k)}^A(2^{O(m^\alpha)})$), then for every $\varepsilon > 0$, $L \in \mathsf{DTIME}^A(2^{O(n^{(ek+\varepsilon)\alpha})})$ (resp. $\mathsf{RTIME}^A(2^{O(n^{(ek+\varepsilon)\alpha})})$). This beats $2^n$ (at $e=1$) **if and only if** $ek\alpha < 1 \iff \alpha < \frac{1}{ek}$.
3. *(Length-nonincreasing & $\mathsf{SUBEXP}$ equivalences):* For $|c^A(z)| \le |z|$ ($k=1$), a single anchor of length $O(n^e)$ gives $L \in \mathsf{DTIME}^A(2^{O(n^{e\alpha})})$. Moreover, for every oracle $A$,
   $$
   \mathsf{NP}^A \subseteq \bigcap_{\beta > 0} \mathsf{DTIME}^A(2^{n^\beta}) \iff \mathsf{Ker}^A \subseteq \bigcap_{\alpha > 0} \bigcup_{k \ge 1} \mathsf{CF}_{O(m^k)}^A(2^{m^\alpha}) \iff \mathsf{PEq}^A \subseteq \bigcap_{\alpha > 0} \mathsf{CF}_{\mathrm{len}}^A(2^{m^\alpha})
   $$
   (and analogously for $\mathsf{RTIME}^A$ vs. $\mathsf{rCF}^A$).

**(b) Linear Certificate Length of Integer Gram-Matrix SVP & Canonization-vs.-PKE Dichotomy.** Let $\mathsf{SVP}_{\mathbb{Z}\text{-Gram}}$ decide, given a positive definite integer Gram matrix $\mathbf{G} \in \mathbb{Z}^{n \times n}$ and integer $s^2 \ge 1$ (bit length $b$), whether $\exists \mathbf{0} \ne \mathbf{z} \in \mathbb{Z}^n$ with $\mathbf{z}\mathbf{G}\mathbf{z}^\top \le s^2$.
- *Linear Certificate Length:* Every YES instance of $\mathsf{SVP}_{\mathbb{Z}\text{-Gram}}$ of bit length $b$ has a certificate $\mathbf{z} \in \mathbb{Z}^n \setminus \{\mathbf{0}\}$ of bit length $|\mathbf{z}| = O(b)$ ($e_{\mathrm{cert}} = 1$).
- *Dichotomy:* Let $R_{\mathrm{SVP}} \in \mathsf{Ker}$ be the rational-padding anchor relation for $\mathsf{SVP}_{\mathbb{Z}\text{-Gram}}$. Fix rational $\kappa \in (0, 1)$ and $\gamma \ge 2$. If $\mathsf{GapSVP}_{n^\kappa}$ is hard for time $2^{n^{1-\kappa}(\ln n)^C}\operatorname{poly}(b)$ ([HS26, Theorem 1.2]) on integer Gram matrices of bit length $b = O(n^\gamma)$, then **simultaneously**:
  1. Regev's PKE scheme ([HS26, §3]) is **secure**; and
  2. $R_{\mathrm{SVP}} \notin \mathsf{rCF}_{O(m^k)}(2^{O(m^\alpha)})$ for every $k \ge 1$ and $\alpha < \frac{1-\kappa}{\gamma k}$ (in particular, $R_{\mathrm{SVP}} \notin \mathsf{rCF}_{\mathrm{len}}(2^{O(m^\alpha)})$ for every $\alpha < \frac{1-\kappa}{\gamma}$).

**(c) Padding-Invariance Obstruction for $\mathsf{PromiseBPP} \ne \mathsf{PromiseNP}$.** For every $\Pi \in \mathsf{PromiseNP}$ (with $O(s^e)$-bit witnesses) and every $\beta > 0$, let $p(s) = s^u$ with $u = \lceil (e+1)/\beta \rceil$. Then $\Pi_p = \mathrm{Pad}_p(\Pi)$ is deterministic polynomial-time Karp-equivalent to $\Pi$ (hence $\mathsf{PromiseNP}$-complete iff $\Pi$ is, and outside $\mathsf{PromiseBPP}$ iff $\Pi$ is), yet $\Pi_p$ is **unconditionally decidable** in deterministic time $2^{O(N^{e/u})}\operatorname{poly}(N) = 2^{o(N^\beta)}$. Consequently, no hypothesis invariant under polynomial-time Karp equivalence (including $\mathsf{PromiseBPP} \ne \mathsf{PromiseNP}$, $\mathsf{P} \ne \mathsf{NP}$, $\mathsf{NP} \ne \mathsf{RP}$, and $\mathsf{Ker} \not\subseteq \mathsf{rCF}$) can imply [HS26]'s subexponential hardness assumption via any Karp reduction whose blowup is merely polynomial.

### Proof
**(a)** A complete invariant outputs $0\gamma(x)1^p01^q0$ on valid anchors/witnesses and $1z$ otherwise; checking whether the trailing zero run $r \le |z|$ equals $\lceil(|x|+2)^{p/q}\rceil$ reduces to testing $(r-1)^q < (|x|+2)^p \le r^q$ with values capped at $|z|^q + 1$, in $\operatorname{poly}(|z|)$ time since $p,q \le |z|$. Part (1) follows from solving $(p/q)\log_2(n+2) > C(p+q+n^e)^\alpha$. For (2), pick rational $p/q \in (ek, ek+\varepsilon)$; then $|c^A(b(x,p,q,w))| \le C C_1^k (n+2)^{ek} < (n+2)^{p/q} \le |a(x,p,q)|$ for large $n$, so running $c^A(a(x,p,q))$ and verifying any returned witness decides $L$ in time $2^{O(n^{(p/q)\alpha})} \le 2^{O(n^{(ek+\varepsilon)\alpha})}$. Part (3) uses a single anchor of length $(n+2)^e + 2n + 3$ for $(\Leftarrow)$ and shortlex prefix search ([CF, §3]) for $(\Rightarrow)$.

**(b)** Let $(\mathbf{G}, s^2)$ have rank $n$, max entry bit length $L$, and total length $b = \Theta(n^2 L + \log s^2)$. If $s^2 \ge \min_i G_{ii} = G_{i^*i^*}$, then $\mathbf{z} = \mathbf{e}_{i^*}$ has length $O(n) = O(b)$. Otherwise $s^2 < 2^L$, and Cauchy–Schwarz in the $\mathbf{G}$-inner product gives $z_i^2 \le (\mathbf{G}^{-1})_{ii} s^2$. Since $\det(\mathbf{G}) \ge 1$ is a positive integer, Cramer's rule and Hadamard's inequality give $(\mathbf{G}^{-1})_{ii} = \det(\mathbf{G}^{(i)})/\det(\mathbf{G}) \le \prod_{j\ne i} G_{jj} \le 2^{(n-1)L}$, hence $|z_i| < 2^{nL/2}$ and $|\mathbf{z}| = O(n^2 L) = O(b)$. Thus $e_{\mathrm{cert}} = 1$. If $R_{\mathrm{SVP}} \in \mathsf{rCF}_{O(m^k)}(2^{O(m^\alpha)})$ with $\alpha < \frac{1-\kappa}{\gamma k}$, choose $\varepsilon > 0$ with $(k+\varepsilon)\gamma\alpha < 1-\kappa$; Part (a)(2) solves $\mathsf{SVP}_{\mathbb{Z}\text{-Gram}}$ (and hence $\mathsf{GapSVP}_{n^\kappa}$ on bit-length $O(n^\gamma)$ integer Gram matrices) in time $2^{O(n^{(k+\varepsilon)\gamma\alpha})} = o(2^{n^{1-\kappa}(\ln n)^C})$, contradiction.

**(c)** Brute-forcing $O(s^e)$-bit witnesses decides $\Pi$ in deterministic time $2^{O(s^e)}\operatorname{poly}(s)$, so $\Pi_p$ is unconditionally decidable in deterministic time $2^{O(N^{e/u})}\operatorname{poly}(N) = 2^{o(N^\beta)}$ since $e/u \le \frac{e}{e+1}\beta < \beta$, while padding/unpadding are deterministic polynomial-time Karp reductions. $\square$
