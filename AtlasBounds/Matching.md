# Five hidden pools in random-order online matching

**Theorem.** For unweighted one-sided bipartite matching with uniform random arrival order the supremum competitive ratio is at most $0.81652297$. This holds even for balanced graphs admitting a perfect matching, of bounded degree on both sides and girth at least $\gamma\log n$ for some $\gamma>0$. Even a sufficiently small positive linear rate of advice cannot guarantee this ratio on the class.

The ratio uses expected matching size divided by maximum matching size on a fixed graph. We allow arbitrary randomized policies. Advice may encode information about the graph and realized order. Determining the exact supremum in ProofAtlas problem 499 remains open.

[Chierichetti, Giacchini, Panconesi and Vattani](https://arxiv.org/abs/2504.14251) proved an upper bound of $1-\exp(1-e)$. We use the exponential allocation theorem of [Dütting, Feldman and Molina](https://arxiv.org/pdf/2610.19866), who also proved a strict improvement for unknown distributions and reported a numerical estimate near $0.816$. Our upper bound is above that estimate. It improves the certified $0.8169$ of the [three-pool analysis](https://itsdavis.com/solved-conjectures/results/random-order-online-matching/). We build on [Cinna Davis](https://itsdavis.com/) and OpenAI Codex’s [optimal policy](https://itsdavis.com/solved-conjectures/results/random-order-online-matching/policy/) and [perfect matching extension](https://itsdavis.com/solved-conjectures/results/random-order-online-matching/perfect/). The additional ingredients are a triangular recursion for arbitrary depth, stationary-point certification of zero limiting deficiency and an optimized five-pool law.

## Distribution and policy

Let $n$ be a multiple of $B=10^8$. Partition the $n$ offline names uniformly at random into strata with proportions

$$
B(a_1,a_2,a_3,a_4,a_5)=(89637263,4822820,3535460,1599437,405020).
$$

Pool $i$ is the union through stratum $i$, of mass $L_i=\sum_{j\le i}a_j$. Independently conditional on this partition generate $n$ requests. A term $p x^k$ of $F_i$ means probability $p$ of a request with $k$ independent uniform draws from pool $i$. Duplicate names give a single neighbor. Set

$$
\begin{aligned}
B F_1(x)&=43992377x^2+19646385x^3+813005x^4+15733827x^6,\\
B F_2(x)&=11309063x^{15},\\
B F_3(x)&=5774209x^{42},\\
B F_4(x)&=2199470x^{140}.
\end{aligned}
$$

With remaining probability $p_0=531664/B$ the request offers every name. The order may equivalently be randomized after generation. Online identities in arrival order are independent of ordered observations. We grant the policy the pool and draw count.

The cap of a name is the smallest pool index that has offered it, initially five. Update before deciding. Among free neighbors match one of largest cap, using uniform ties. This maximizes the probability of reaching **each** prescribed size. Here are details extending the cited policy argument.

Fix any schedule of pool indices and draw counts. Consider posteriors on assignments with fixed stratum counts, constrained by caps on free names, with a nonnegative weight depending only on unavailable names' types. They include all histories because draw likelihoods are constant on compatible assignments. Matching moves a cap constraint into the weight.

Induct jointly on remaining horizon to prove optimality for every threshold and the following comparison. With two free names $u,v$ of caps $i\le j$, removing $v$ gives at least as high an optimal success probability as removing $u$, retaining both constraints. At horizon zero this holds. The shorter comparison after the current draw implies optimality of largest cap at the current horizon. Matching now dominates passing since one may simulate the continuation after passing and forgo at most one later match.

To prove comparison at this horizon, reveal whether $v$ lies in pool $i$, and otherwise its precise type $s>i$. In the first case the names are exchangeable. In the second, a policy keeping $u$ can simulate one keeping $v$ by transposing these names in future observations from pools of index at least $s$, leaving other observations unchanged. This preserves the sample law conditional on the assignment. Replace simulated uses of $v$ by uses of $u$, possible because only high pools offer $v$. The policy keeping $u$ can discard the revelation without loss. Indeed $v$ is unavailable, so the revelation only changes the weight and the already proved optimal rule is common to all those cases. Removing information cannot help the other policy. This completes induction. The same rule works for every schedule.

## Recursion for arbitrary depth

Use $K$ finite sampling pools followed by one universal pool, here $K=4$. In time units of $n$ requests write $z$ for matches divided by $n$ and $y_j$ for the matched fraction within stratum $j$ for $2\le j\le K+1$. Define

$$
E_i(t)=\exp(-tF_i'(1)/L_i),\qquad
M_1=a_1,\qquad M_{i+1}=a_{i+1}+M_i E_i .
$$

For $2\le i\le k\le K$ put

$$
R_{i,k}=M_i(1-y_i)+\sum_{j=i+1}^k a_j(1-y_j),\qquad
R_{k+1,k}=0 .
$$

The limiting system starts at zero, with derivatives evaluated from highest stratum down.

$$
\begin{aligned}
y_{K+1}'&=p_0/M_{K+1},\\
y_i'&=E_i y_{i+1}'+
\frac1{M_i}\sum_{k=i}^K
\left[
F_k(1-R_{i+1,k}/L_k)-F_k(1-R_{i,k}/L_k)
\right],\\
z'&=1-\sum_{k=1}^K F_k\left(
\frac{z-\sum_{j=k+1}^{K+1}a_jy_j}{L_k}\right).
\end{aligned}
$$

Let $D_i$ be names of pool $i$ unseen by requests of index below $i$. Except with exponentially small probability its mass is within any fixed tolerance of $M_i$, simultaneously over the time grid. Indeed a fixed name in pool $i$ escapes exposure by index $i$ on one step with probability $1-F_i'(1)/(nL_i)+O(n^{-2})$. Exposure types are disjoint on one step. Multiplying over steps and summing by stratum gives the recursion. Bounded differences applies conditional on the partition since changing one request affects at most twice the maximum finite draw count.

Conditional on observations, coins and the identities of strata above $i$, stratum $i$ is uniform within $D_i$ at its given size. Permuting $D_i$ preserves all likelihoods. Thus for any fixed such observable subset of $D_i$ its count from stratum $i$ equals its size times $a_i/M_i$ to arbitrarily small fixed error in units of $n$, by hypergeometric concentration. In particular the free mass of $D_i$ is $M_i(1-y_i)$ to that accuracy.

For a draw from pool $k$ the free candidates of updated cap at least $i\le k$ have mass $R_{i,k}$ before sampling, since these are free $D_i$ and the free higher strata through $k$. The mass of free members of $D_i$ avoiding exposures through $l-1$ is

$$
M_i E_i\cdots E_{l-1}(1-y_l)
$$

for $l>i$. Start with free $D_l$ and successively remove strata $l,l-1,\ldots,i+1$. At removal of $j$, the remaining subset is observable given the observations and higher strata and lies in $D_j$, so multiply by $1-a_j/M_j$. This telescopes to the formula.

Consequently among candidates of cap at least $l$, masses from strata $i$ and $i+1$ divided by their own stratum sizes are in proportion $E_i$ to one whenever $l\ge i+1$. This persists by subtraction for exact caps, allowing additive errors. Within an exact cap the selected name is uniform by symmetry. Small classes cause no division problem since a class of mass $s$ is hit with probability at most $ds/L$ for $d$ draws from mass $L$. A universal request chooses uniformly from free $D_{K+1}$ while nonempty.

This accounts for $E_i y_{i+1}'$. For updated cap exactly $i$, the proportion from stratum $i$ is $a_i/M_i$ by the same symmetry, valid also when the request has index $i$. The probability of choosing that cap is the difference of avoidance probabilities in the sum. Lower caps cannot use stratum $i$. A failure requires every sampled name to be matched. This proves the conditional drifts up to arbitrarily small errors, conditioning for fresh draws on the partition and past.

Stop if any tracked coordinate reaches $0.95$. The certificate below keeps the deterministic solution below $0.9$. Before stopping the free mass of $D_{K+1}$ is at least $0.05a_{K+1}$ up to the chosen tolerance. The normalized increments are bounded by a constant times $1/n$. Azuma's inequality and a union bound control centered partial sums to any fixed positive accuracy with exponentially small failure probability. The drift functions are Lipschitz on the compact time and state box. Comparing to Euler steps of the solution, the accumulated local error is $O(1/n)$, and iteration amplifies total drift and martingale errors by at most the exponential of a fixed Lipschitz constant. Taking tolerances sufficiently small excludes stopping except with exponentially small probability and gives the same concentration about $z(1)$ for every fixed accuracy.

## Offline optimum

Define $\Psi(x)=x+(1-x)\log(1-x)$ with continuous endpoint values. With $m_i=\sum_{j\le i}a_j x_j/L_i$ let

$$
D(x)=\sum_{i=1}^K F_i(m_i)-\sum_{i=1}^K a_i\Psi(x_i).
$$

The expected maximum matching divided by $n$ tends to $1-\max_{[0,1]^K}D$. Indeed Poissonizing the request count at mean $n$ costs at most $\sqrt n$ in expectation by coupling. Conditional on the partition the resulting neighborhood counts are independent Poisson variables. By the cited Dütting–Feldman–Molina Theorem 3.1 the expected optimum equals that for divisible neighborhood capacities equal to those means and independent unit exponential demands at the labels. By a flow cut, deficiency from $n$ is the maximum over subsets of labels of contained capacity minus demand there. For a proper subset the universal capacity does not count. At fixed fractions $x_i$ take the lowest demands in each stratum and omit stratum $K+1$. The normalized demand sums converge uniformly in mean to $\sum a_i\Psi(x_i)$ by integration of exponential quantiles. Indeed truncate at a fixed height, use uniform empirical distribution convergence and the area identity for absolute differences of distribution and quantile functions, then let the height increase since expected excess decays exponentially. The whole-set cut has normalized excess tending to zero in mean absolute value. The grids become dense and $D(0)=0$, proving the formula.

## Integer certificates

The companion program proves $\max D=0$. No maximum coordinate is one because the entropy derivative diverges. At a zero coordinate the marginal gain is nonnegative, hence zero at a maximum. Thus at every maximum

$$
h_i=\sum_{j=i}^K F'_j(m_j)/L_j,\quad x_i=1-e^{-h_i},\quad
D=\sum_i(F_i(m_i)-m_i F'_i(m_i))+
\sum_i a_i(h_i-1+e^{-h_i}).
$$

On each box evaluate these expressions by intervals and intersect with the coordinate image. An empty intersection or nonpositive upper bound finishes the box. If all upper endpoints are at most $1/32$, Jensen's inequality gives $m_i^2\le\sum_{j\le i}a_jx_j^2/L_i$. The code checks $\sum_{i,k}[x^k]F_i/(32^{k-2}L_i)<1/2$, so $\Psi(x)\ge x^2/2$ suffices there. For an additional upper bound replace each $m_i$ in the displayed expression and in $h_i$ by its interval midpoint $c_i$ rounded down, and add $\sum_i F_i''(u_i)(u_i-c_i)^2/2$ for upper endpoints $u_i$. Indeed Taylor majorization makes each polynomial affine up to that error and $\max_{0\le x\le1}(hx-\Psi(x))=h-1+e^{-h}$ for $h\ge0$. After four unsuccessful contraction passes split a widest coordinate in half. The complete search visits 901 boxes.

For the online system the program uses 128 steps of size $1/128$. It computes Taylor coefficients in local step units through degree four from the current endpoint intervals. The fifth coefficient for the Taylor remainder is bounded by the same recurrence with initial time ranging over the step and coordinates enlarged by $4/128$ in each direction. The first coefficient on this box is strictly smaller in absolute value than $4/128$, guaranteeing containment by first exit. Every box stays below $0.9$. Coefficients follow by truncated convolution and inversion, integrating each right side coefficient of degree $j-1$ by division by $128j$, including for $E_i'=-F_i'(1)E_i/L_i$. The resulting enclosure is

$$
0.8165229521 < z(1) < 0.8165229634.
$$

Intervals use integer endpoints in units of $10^{-22}$ with outward rounding. Negative exponentials at endpoints use the alternating series through degree 22 on the argument divided by 128, with one lower unit for the remainder since $23!>10^{22}$, followed by seven squarings. All certificate decisions use integers or rational arithmetic.

## Perfect matchings with bounded degrees and logarithmic girth

Fix $\tau$ strictly between $0.8165229634$ and $0.81652297$. Every policy without advice has probability at most $\exp(-cn)$ of reaching $\tau n$ for some common $c>0$ and large $n$, by the threshold comparison and concentration. We give details to keep this exponent independent of a degree cutoff.

Choose $\epsilon>0$ sufficiently small that $\tau/(1-5\epsilon)<0.81652297$ and $2H(5\epsilon)<c/4$, where $H$ is binary entropy in natural units. Restrict each universal request to $d$ independent uniform draws from all names, independently across requests. This cannot increase the probability bound, since a policy in the original experiment can simulate the restriction. Choose the fixed integer $d$ so large that $d\epsilon^2>\log 4$. With probability tending to one, every set of at least $\epsilon n$ universal requests hits every set of at least $\epsilon n$ names, by a union bound over at most $4^n$ pairs. Before restriction a matching of size at least $(1-\epsilon)n$ exists with probability tending to one by the offline calculation. Keep its nonuniversal edges and greedily rematch its universal requests to the remaining labels until maximal. Fewer than $\epsilon n$ of those requests can remain unmatched.

The online degree is now bounded. Conditional on the partition, a given offline label is hit by each request independently with probability at most $C/n$ for a fixed $C$. Choose a fixed degree cutoff with expected number above cutoff below $\epsilon n/4$ using Markov's inequality twice to ensure that with probability at least $3/4$ fewer than $\epsilon n$ labels exceed it. Also the probability a request hits two specified distinct names is at most $C'/n^2$ for a constant $C'>1$. The expected number of cycles of length $2j$ is at most $(C')^j$ by listing ordered vertex choices. For small fixed $\gamma>0$ the expected number of cycles shorter than $\gamma\log n$ is $o(n)$. With probability bounded away from zero remove high-degree labels and one label per short cycle, losing at most $2\epsilon n$ matched edges. Retaining endpoints of remaining matched edges yields an induced perfect-matchable graph of size $m\ge (1-5\epsilon)n$ per side. All these choices may precede the random order.

For a proposed algorithm, simulate it on each possible pair of retained sets and each fixed advice word. For fixed choices, ignoring deleted requests and labels is an online policy in the restricted experiment. Canonical relabeling of retained names is permitted. The number of simulations for advice of at most $\eta m$ bits is at most

$$
\exp\big(n(2H(5\epsilon)+\eta\log 2+o(1))\big).
$$

For sufficiently small $\eta>0$ a union bound still gives exponentially small probability of reaching $\tau n$. Conditioning on successful graph selection costs only a constant factor. Hence some fixed selected graph has exponentially small probability of reaching $\tau n$ even with advice. Its induced order is uniform and its expected ratio is at most $\tau/(1-5\epsilon)+o(1)$. This proves the theorem along unbounded sizes.

[Back to overview](README.md)
