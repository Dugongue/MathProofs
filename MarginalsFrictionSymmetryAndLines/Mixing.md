# Mixing of every order at prescribed entropy and fixed marginals

There are zero-entropy processes whose joint laws at any fixed number of times agree, at **every** choice of those times, with those of a mixing finite-state hidden Markov model. The model may change with the number of times. It can be prescribed in advance up to any chosen order. We show that word complexity under this constraint can grow arbitrarily slowly above polynomial growth. A quantitative relaxation gives polynomial growth together with mixing of every order.

## Theorems

Let $Z$ be a stationary Markov chain on a finite alphabet $E$ with primitive transition matrix $P$, and write $X_t=f(Z_t)$ for an observation. Fix $q\ge2$. A process $V$ on $E$ matches $Z$ to order $q$ if for all $t_1,\ldots,t_q\in\mathbb Z$,

$$
(V_{t_1},\ldots,V_{t_q})\stackrel{d}{=}(Z_{t_1},\ldots,Z_{t_q}).
$$

Let $p_V(n)$ count words of length $n$ of positive probability. For $s\ge2$ and $w\ge1$, write $D_{s,w}(V,t)$ for the supremum of the total variation distance between the joint law of $s$ blocks of width $w$ and the product of their laws, over starts with pairwise distances at least $t$.

**Theorem A.** For each $h\in[0,h(X)]$ there is a stationary $V$ matching $Z$ to order $q$, with $h(f(V))=h$. For every $m$ there is a single stationary observation of a finite primitive Markov chain having the same $m$-time laws as $V$ at all spacings. In particular, for each fixed $s,w$,

$$
D_{s,w}(V,t)\le C_{s,w} e^{-c_{s,w}t},\qquad c_{s,w}>0.
$$

At $h=0$ one can require, for any given $g(n)\to\infty$, that $p_V(n)\le n^{g(n)}$ eventually. Conversely, for any nonconstant stationary finite-alphabet process satisfying the displayed exponential bounds for all orders, $p_V(n)/n^a\to\infty$ for every fixed $a$.

**Theorem B.** Fix $\beta>0$. At $h=0$ one can instead achieve exact matching to order $q$ and

$$
D_{s,w}(V,t)=O_{s,w}(t^{-\beta})\quad\text{for every fixed }s,w,
\qquad p_V(n)\le n^{2q+3+8\beta+o(1)}.
$$

In both theorems the shift is mixing of every order in the measure-theoretic sense. The block bounds imply this first for cylinder events and then for arbitrary fixed measurable events by approximation in probability. They pass to $f(V)$. They give no uniform decay over unbounded block widths. Indeed, for a nonconstant zero-entropy finite-alphabet process, every present symbol is measurable from the entire future by the reverse entropy chain rule. Iterating, a nontrivial present event belongs modulo null sets to every remote future, precluding decay of the past–future strong mixing coefficient.

[Flaminio](https://doi.org/10.1090/S0002-9939-1993-1154245-2) constructed mixing, $k$-wise independent processes of zero entropy for each fixed $k$. [Courbage and Hamdan](https://doi.org/10.4064/cm90-2-2) studied alternatives to Markov chains and their projections at fixed marginal order. [Hamdan](https://doi.org/10.1016/S0019-3577(02)80028-3) obtained positive-entropy ergodic alternatives to Markov chains. Here we prescribe the entropy of the observation and control multiple mixing and word growth.

## 1. Renewal bridges

A stage is given by a finite-support law $\rho$ of positive integer lengths and, for each allowed length $l$ and endpoint pair $a,b$ with $(P^l)_{ab}>0$, a conditional law $K_l(a,b)$ of a path $z_0,\ldots,z_l$ from $a$ to $b$. Use a stationary renewal partition with gap law $\rho$. Take the left-closed right-open gap containing zero with length-biased distribution $l\rho(l)/\mathbb E_\rho l$, put zero uniformly at one of its $l$ offsets, and draw independent ordinary gaps in both directions. Independently take a copy of $Z$ and retain its states at the gap boundaries. Given these states and lengths draw the paths independently using $K$. Emit $z_0,\ldots,z_{l-1}$ from each gap.

With $\pi$ the stationary distribution of $P$, the current path and offset form a finite Markov chain. Its stationary mass at path $z$ of length $l$ and each offset $0\le j<l$ is

$$
\frac{\rho(l)\pi(z_0)(P^l)_{z_0 z_l}K_l(z_0,z_l)(z)}{\mathbb E_\rho l}.
$$

The offset advances deterministically until the gap ends, then one chooses the next length by $\rho$, the terminal state by the corresponding power of $P$ from $z_l$, and the path by its bridge law. These rules verify the mass formula directly. If the lengths have greatest common divisor one, the chain on positive-mass states is primitive. Every sufficiently large integer is a sum of supported lengths, since modulo one supported length the others generate all residues by nonnegative sums. Between the end of a given path and the start of a desired path, any sufficiently large duration $u$ therefore has positive probability with the required endpoints by positivity of $P^u$. Prescribing the paths and offsets at the two ends proves the assertion.

Start with length one and the original one-step paths. Group a random number $B$ of gaps, taking $b$ or $b+1$ with equal probabilities independently in successive groups, with $b\ge2$. The new length law is that of the sum of $B$ independent lengths of law $\rho$. Its support still has greatest common divisor one, since for each old length $l$ it contains $bl$ and $(b+1)l$.

The provisional new bridge, given total length $N$ and endpoints, draws the subdivision conditional on $N$, takes internal boundary states from the Markov bridge of $P$ at those sites, and fills the subintervals by the old independent bridges conditional on the boundary states. It gives precisely the old stationary law. To check the partition, a bounded test of the fine gaps seen from zero is averaged by summing over all offsets in an ordinary central group and dividing by $\mathbb E B\cdot\mathbb E_\rho l$, with independent ordinary groups on both sides. Conditional on the group counts, the fine lengths are independent with common law $\rho$ before the offset sum. Each central child contributes the same expected sum over its own offsets, irrespective of its index. The factor $\mathbb E B$ cancels, giving the old stationary view. Conditional on the subdivision, the Markov bridge rule restores the sampled boundary states of $Z$, so the same equality holds for the emitted process.

## 2. Preserving tests at every spacing

Each provisional bridge law is replaced separately given length and endpoints, using only paths of positive provisional probability. Preserving all joint probabilities of up to $m$ positions within each bridge preserves all $m$-time laws of the stationary process. Indeed, condition on the outer partition and its boundary states, assign each requested site to its half-open gap, and use conditional independence. If the total variation error on each such subtuple is at most $\epsilon$, the unconditional error is at most $m\epsilon$ by summing over the occupied gaps.

In a bridge of length $N$, positions of order at most $m$ use at most

$$
A_m(N)=\sum_{j=0}^{m}\binom{N+1}{j}|E|^j
$$

word indicators. By Carathéodory's theorem their expectations are preserved by a distribution on at most $1+A_m(N)$ paths. Convex interpolation with the provisional distribution still preserves these expectations.

At a fixed enlargement the observed entropy rate varies continuously with the interpolation parameter. The finite Markov description has a common bound $M$ on its number of states, and finite-word probabilities are continuous by the mass and transition formulas. For any such observation $Y$,

$$
0\le H(Y_1,\ldots,Y_n)-nh(Y)\le\log M.
$$

Indeed the difference is mutual information of the block with its infinite past by the conditional entropy chain rule, and the intervening hidden state separates past and future. This gives uniform approximation by continuous functions.

With old stage and $m$ fixed, the sparse replacement has rate tending to zero as $b\to\infty$. The minimum gap is at least $b$, the maximum is $O(b)$, and the total number of paths over lengths and endpoints is $O_m(b^{m+1})$. A word of length $n$ is specified by an initial offset and at most $2+n/b$ paths, giving rate $O_m(\log b/b)$.

## 3. Exact agreement at increasing orders

For $0<h<h(X)$ start at the original chain. At stage $i\ge1$ let the current observed rate be $h_i$. Choose $m_i\ge\max(q,i)$ increasing so that the current normalized observed block entropy at length $m_i$ is at most $h_i+1/i$. Enlarge sufficiently far that the sparse replacement matching order $m_i$ has rate below $h$. Interpolate to rate $(h_i+h)/2$ by continuity. For $h=h(X)>0$ the original chain suffices.

Every finite marginal eventually stabilizes, defining a stationary limit by consistency. At each order the limiting marginals at every spacing agree exactly with one primitive finite-state observation. The exponential estimates follow from exponential convergence of powers of a finite primitive transition matrix, applied across the $s-1$ gaps between blocks with $m\ge sw$. Concretely, a positive power has a common positive subprobability in every row, giving geometric contraction by coupling. For the limiting entropy, each normalized observed block entropy is at least $h$ since it eventually stabilizes at a stage of rate at least $h$. The preserved blocks of lengths $m_i$ give the reverse inequality on taking the infimum, since $h_i\to h$.

### Lengths and word counts at zero rate

For both zero-rate constructions start by grouping lengths one in twos or threes without changing the original bridges. Denote stage $i$ minimum and maximum lengths by $l_i,L_i$, with $l_1=2$, $L_1=3$. Thereafter take $b_i=(i+1)^2$. Then

$$
l_{i+1}=b_i l_i,\qquad L_{i+1}=(b_i+1)L_i,\qquad
L_i/l_i=O(1),\qquad \log L_i\sim 2i\log i.
$$

The bounded ratio follows from convergence of $\prod_i(1+1/b_i)$. Let $S_i$ count paths over all lengths and endpoint pairs at stage $i$. Every later path is a concatenation of these, since replacements use only provisional support. For $l_{i-1}<n\le l_i$ every word in a later process, hence also in any limit, fits in two consecutive stage-$i$ paths and

$$
p_V(n)\le L_i S_i^2,\qquad L_i=n^{1+o(1)}. \tag{1}
$$

For Theorem A at zero rate use exact sparse replacements, preserving $m_i$ positions in the enlargement from $i$ to $i+1$. Choose $m_i\ge q$ nondecreasing, diverging as slowly as necessary with $m_i\le q+i$. Then

$$
S_{i+1}\le |E|^2 L_{i+1}(1+A_{m_i}(L_{i+1}))\le L_{i+1}^{m_i+1+o(1)}.
$$

Here $O(m_i+\log(m_i+1))=o(\log L_{i+1})$ absorbs the alphabet factors. Eventually impose $10(m_i+2)\le \inf_{n>l_i} g(n)$ as well, possible because this infimum tends to infinity. Formula (1) gives the promised word bound and $\log p_V(n)=o(n)$ because $m_i\le q+i$. Thus both state and observed entropy vanish. Exact stabilization proves all the marginal and mixing assertions as before.

### Why the word growth must be superpolynomial

Choose a real centered one-symbol function $u$ of variance one. For any fixed $k\ge1$, take a grid in a length-$n$ word of spacing $\lceil C_k\log n\rceil$. Form the products of $u$ over all $k$-subsets of this grid. Their $L^2$ Gram entries differ by $O(n^{-k-1})$ from those for independent symbols, by the exponential estimates for up to $2k$ distinct sites and sufficiently large $C_k$. Repeated sites in an entry use $u^2$. The independent Gram matrix is the identity. There are at most $n^k$ rows, so strict diagonal dominance gives linear independence. Their ambient dimension is $p_V(n)$, hence at least the number of $k$-subsets, of order $(n/\log n)^k$. Taking $k>a$ proves Theorem A.

### An infinite family of observation sets

Suppose a family $\mathcal S$ of subsets of $\mathbb Z$ has uniformly zero upper Banach density, meaning

$$
r(N)=\sup_{S\in\mathcal S,\;a\in\mathbb Z}|S\cap[a,a+N)|=o(N).
$$

**Corollary.** There is a stationary $V$ matching $Z$ to order $q$, with the finite-model property of Theorem A at every order, whose support has zero topological entropy and for which $V|_S$ and $Z|_S$ have the same law for every $S\in\mathcal S$.

In the zero-rate exact construction preserve $\max(q,i,r(N))$ positions within each new bridge of length $N$. Every finite test on $S$ is therefore preserved across the occupied gaps. The required order $m$ is uniformly $o(N)$ as the stage tends to infinity. Hence $\log A_m(N)=o(N)$ by $\binom{N+1}{j}\le(e(N+1)/j)^j$, and $\log S_i=o(L_i)$. By (1) at $n=l_i$, $\log p_V(l_i)=o(l_i)$. Subadditivity of $\log p_V$ proves zero topological entropy. The earlier stabilization argument still gives the finite models.

For a full-support independent reference, every assignment on each $S$ occurs in the support by compactness, since all its finite restrictions have positive probability. Compare [Pavlov's theorem](https://arxiv.org/abs/2308.08013) on minimal zero-entropy subshifts unrestricted on a sparse set. The conclusion here specifies the projected laws for a family under one mixing measure. We make no minimality assertion.

## 4. Polynomial complexity with quantitative mixing

We keep the same lengths and exactly match $q$-time laws throughout. Two estimates allow us to relax preservation at larger orders.

### Uniform mixing at one stage

For the stage-$i$ path and offset chain with maximum length $L=L_i$, there are constants $c,C>0$ independent of the stage and bridge kernels such that the total variation distance between the laws at time $t$ from any two starting states is at most

$$
C\exp(-ct/L^2). \tag{2}
$$

Start with arbitrary current paths and offsets. Their next boundaries are at times $d_1,d_2\in[1,L]$. In each chain consider the next $L$ complete gaps after these boundaries. Their total duration, before conditioning on their lengths, is a random sum of $K$ independent copies of $2+\operatorname{Bin}(1,1/2)$. Indeed, sample all grouping counts down to stage one first. These determine $K$ independently of the stage-one lengths. Since one stage-$i$ gap has between $l_i/2$ and $L_i/3$ such constituents, $c_0L^2\le K\le L^2$ with an absolute $c_0>0$.

Use identical grouping counts for both chains. Conditional on these counts the two final boundary times have laws

$$
d_j+2K+\operatorname{Bin}(K,1/2),\qquad j=1,2.
$$

Their overlap is bounded below by a positive constant for large $L$. Indeed, the displacement is at most $L\le c_0^{-1/2}\sqrt K$. On an interval of $\lfloor\sqrt K\rfloor$ integers about the first mean both masses are at least $c_1/\sqrt K$ by Stirling's formula in a fixed multiple of the standard deviation. Couple to equality with at least this total overlap and draw the detailed lengths conditionally on the sums.

Given these lengths, from the prescribed terminal state of the initial path the final boundary state has law given by a row of $P^{u_j}$, where $u_j$ is the sum of the $L$ new lengths. Both powers converge uniformly to stationarity since $u_j\ge L l_i$. When boundary times agree we can couple the two final states to coincide with probability at least $1/2$ for large $L$. Sample intermediate boundary states and bridge paths conditionally. On success use identical paths thereafter. This construction has the correct marginal laws by conditioning in the stated order. Both boundaries are reached by time $T=L+L^2$. Continuing to that deterministic time on success or failure gives a coupling of the time-$T$ states with success probability bounded away from zero uniformly. Iteration proves (2). For the finitely many small stages the time and success bound can be adjusted uniformly over bridge kernels by using longer batches of complete gaps. Equivalently, require renewal at a common large deterministic time in both chains using the greatest-common-divisor argument and couple the boundary states there. The length laws and $P$ alone bound the success probability from below.

It follows by conditioning successively across the gaps and comparing to the stationary law that for fixed $s,w$ the stage-$i$ output $V^{(i)}$ satisfies

$$
D_{s,w}(V^{(i)},t)\le (s-1)C\exp(-c(t-w)/L_i^2),\qquad t\ge w.
$$

### Exact small tests and approximate larger tests

On enlarging stage $i$ put $L=L_{i+1}$ and $\epsilon=L^{-2\beta}(\log L)^{-\beta-1}$. For each provisional bridge of length $N$, consider the polytope of probabilities on its support with the prescribed $q$-time laws. Every extreme point has support size at most $1+A_q(N)$, since otherwise a linear dependence allows a small perturbation in both directions preserving normalization and every indicated probability.

Express the provisional law as a convex combination of extreme points. Sample $R$ extreme points independently from this combination, and use their average as the new bridge law. For each indicator on at most $i$ positions, the probability of deviation greater than $\delta=\epsilon |E|^{-i}$ from its provisional expectation is at most $2\exp(-2R\delta^2)$ by Hoeffding's inequality for independent variables in $[0,1]$. Thus some choice with

$$
R=\left\lceil\delta^{-2}\log(2+2A_i(L))\right\rceil=L^{4\beta+o(1)}
$$

matches all these indicators within $\delta$ by the union bound. The estimate uses $i=o(\log L)$. This gives total variation error at most $\epsilon$ on any such tuple, while retaining the exact order-$q$ laws. Choose separately for each bridge. Consequently

$$
S_{i+1}\le |E|^2 L R(1+A_q(L))\le L^{q+1+4\beta+o(1)}.
$$

By (1) this gives the asserted complexity and zero entropy.

For any fixed number $m$ of sites the total variation change from stage $i\ge m$ to stage $i+1$ is uniformly at most $m L_{i+1}^{-2\beta}(\log L_{i+1})^{-\beta-1}$. The sum over all subsequent changes is bounded by a constant times this expression since lengths grow at least geometrically. Thus the stationary limit exists and its marginals at $m$ sites have this same error bound relative to stage $i$, uniformly in the positions.

Fix $s,w$ and take $i$ largest with $A L_i^2\log L_i\le t$, where $A$ is a sufficiently large constant depending only on $c,\beta$. For large $t$ we have $i\ge sw$. Replacing the joint and product laws by their stage-$i$ versions costs at most

$$
O_{s,w}\big(L_{i+1}^{-2\beta}(\log L_{i+1})^{-\beta-1}\big)=O_{s,w}(t^{-\beta}),
$$

using $t<A L_{i+1}^2\log L_{i+1}$. The stage estimate also gives $O_{s,w}(t^{-\beta})$, since $t^\beta\exp(-ct/L_i^2)$ decreases beyond $A L_i^2\log L_i$ and is bounded there if $cA>2\beta+1$. This proves Theorem B. $\square$

