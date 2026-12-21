# Sparse digit supports in the cyclic model for doubly exponential scales

Consider the cyclic problem discussed by Coglizer in [Left to Solve, Erdős 120, notes 2946144 and 2956128](https://lefttosolve.com/p/Erdos120.erdos_120). Compare in particular note 2866546 on disjoint digit positions and carries. Here we allow overlapping sets of scale digits by using a dependency graph. All estimates below are for the finite cyclic model.

Take $n\ge1$, $N=2^n$ and $k_i=2^i$ for integers $i\ge0$. The case $n=2^r$ gives the usual $N=2^{2^r}$. For $B\subseteq\mathbb Z/N\mathbb Z$ put $p=|B|/N$. Call $X$ blocked if every integer $N\le T<2N$ satisfies
$$
 X+\lfloor T/2^{k_i}\rfloor\in B\pmod N
$$
for some $i$. For $k_i>n$ this just tests $X\in B$. Let $F(B)$ be the set of blocked centers.

**Theorem.** Number the binary digits from 1 at the most significant to $n$ at the least significant. Suppose membership in $B$ depends only on digits in the union of $K\ge1$ intervals of positions, each of length at most $s\ge1$. Then
$$
 |F(B)|\le C\big(K^2+\log(2+s)\big)|B|
$$
for an absolute constant $C$. The test on those digits is arbitrary, with no restriction on how many patterns are marked. In particular its dependence on different intervals need not factor.

The intervals can be extremely far apart. For example, if $s\le n^\theta$ and $K$ is bounded, the bound is $O((1+\theta\log n)|B|)$ uniformly in $0<\theta<1$. For a fixed number of intervals of bounded lengths the estimate is uniform in the depth. It does not give a constant independent of the complexity of the digit support.

## Conditional probabilities

Assume $0<p<1$, since the other cases are immediate. Take $T=N+\tau$ with $\tau$ uniform in $\{0,\ldots,N-1\}$. For fixed $X$ the test at $k=k_i\le n$ is uniform on a cyclic interval of $N/2^k$ points starting at $X+N/2^k$. Its probability is bounded by twice the uncentered interval maximal function $M1_B(X)$, by extending the interval back to $X$. The center test is also bounded by this maximal function. We use
$$
 |\{X:M1_B(X)>\alpha\}|\le3|B|/\alpha.
$$
Indeed, select disjoint witnessing arcs greedily in order of decreasing cardinality. Each discarded arc meets a selected arc at least as long and lies in its triple enlargement. Summing the lengths of the selected arcs proves the bound.

## Carries and the dependency graph

Put $L=\lceil\log_2(4K/p)\rceil$. For a digit interval $[l,r]$ in the hypothesis, we will use only the $\tau$ digits in
$$
 [l-k,r+2L-k]\cap[1,n].
$$
First consider $k>r+L$. The prefix through $r$ is unchanged by the shift unless $X$ is within $2N/2^k$ sites **before** a multiple of $N/2^r$ (including the cyclic wrap). For each $k,r$ the fraction of potentially exceptional $X$ is at most $2^{1+r-k}$. Discarding such centers over all intervals and all such $k$ costs at most $2K2^{-L}N$ by the geometric series, even summing over all integer $k>r+L$.

Otherwise, truncate the shifted addend
$$
 2^{n-k}+\lfloor\tau/2^k\rfloor
$$
after digit $r+2L$ if that is before $n$. Add it to $X$ modulo $N$. The output on $[l,r]$ is determined by the stated $\tau$ digits, since digits more significant than $l$ cannot affect that interval. The discarded tail can only add a carry of one into the retained prefix. If both carry alternatives give the same block, that output is certified. If they differ declare uncertainty. With no discarded digits take the output exactly and never declare uncertainty.

For the alternatives to differ, the sum digits $r+1,\ldots,r+2L$ after truncation must all be one. At least the last $L$ of these are uniform independent bits as a vector, since $k\le r+L$ and the corresponding addend bits come from independent fair digits of $\tau$, followed by addition of a fixed residue. Thus uncertainty has probability at most $2^{-L}$ for each block at each fixed $X$.

For each row enlarge the bad event to include all uncertainty and otherwise use the certified test for $B$. Outside the discarded centers this is a superset of the original bad event of probability at most
$$
 2M1_B(X)+K2^{-L},
$$
depending only on digits in $(S-k)\cap[1,n]$, where $S$ is the union of the intervals $[l,r+2L]$. This argument allows every possible carry and makes no independence assumption about the original row tests.

Let $D$ be the maximum degree when two distinct active rows are joined if their indicated digit sets intersect. Put $R=s+2L$. For fixed $i$, a neighbor $j$ must have $k_j-k_i$ in one of at most $K^2$ difference intervals of length at most $2R$. There are at most $1+\log_2(2R)$ powers of two up to $2R$. The larger powers have successive gaps greater than $2R$, so each translated difference interval contains at most one of them. Hence
$$
 D\le 1+\log_2(2R)+K^2.
$$
A nonempty digit test has density at least $2^{-Ks}$. Thus $\log_2(1/p)\le Ks$, and $D+1\le C_0(K^2+\log(2+s))$ for an absolute $C_0$.

## Finding a surviving scale

Put $\alpha=1/(32(D+1))$. If $p>\alpha$ the estimate follows from $|F(B)|\le N$. Otherwise discard also the centers with $M1_B(X)>\alpha$. For each remaining $X$ the center test is clear and each enlarged event has probability at most $3\alpha$.

We include the short local lemma argument. Set $z=1/(2(D+1))$. We have $3\alpha\le z(1-z)^D$ since $(1-z)^D\ge1-Dz\ge1/2$. Conditional on avoiding any subset of the other enlarged events, each event still has probability at most $z$. To see this, induct on the number conditioned on. First condition on avoidance of nonneighbors in that subset. They collectively use disjoint digits from the event in question, so this leaves its probability unchanged. Conditioning further on avoidance of the neighbors gives the upper bound
$$
 3\alpha/(1-z)^D\le z.
$$
Indeed the joint conditional probability in the denominator is at least $(1-z)^D$ by multiplying successive factors and using the induction hypothesis. This argument also proves positivity of each conditioning event by the chain rule, starting with the empty set.

Consequently the fraction of surviving scale words at this center is at least $(1-z)^{1+\lfloor\log_2 n\rfloor}>0$. The blocked centers are among the discarded ones, so
$$
 |F(B)|\le 2K2^{-L}N+3|B|/\alpha\le(1+96(D+1))|B|.
$$
This proves the theorem. The sharper bound in terms of the actual digit-intersection degree can be used even when the interval count overestimates that degree.

For an arbitrary list the interval $[1,n]$ always suffices as support, yielding a logarithmic factor in $n$. In that unrestricted regime the analytic bounds in the cited notes give stronger information. The gain here concerns overlapping, noncontiguous supports of limited complexity.

## Many separate tests with unrestricted joint support

Here is a version where the union of the digit supports can fill **every** position. Suppose $B=\bigcup_{\nu=1}^M B_\nu$ and each $B_\nu$ is tested on at most $K$ intervals of length at most $s$ as above. These intervals may depend on $\nu$. Then
$$
 |F(B)|\le C (K^2+\log(2+s))K\sum_\nu |B_\nu|.
$$
The number $M$ of tests does not appear separately. In particular for single-window tests of width $s=O(\log n)$, even with arbitrary overlaps and locations, blocking half the centers requires total density at least a constant times $1/\log\log n$ for large $n$.

**Proof.** Ignore empty components and assume none is full. Use the construction above separately for each $\nu$, with $p_\nu=|B_\nu|/N$, $L_\nu=\lceil\log_2(4K/p_\nu)\rceil$, and discard the union of the carry exceptions. Also discard the centers of $B$ itself. The total discarded fraction at this step is at most $2\sum_\nu p_\nu$. Since $p_\nu\ge2^{-Ks}$ we have $L_\nu\le L_*=Ks+\lceil\log_2(4K)\rceil$.

For each fixed center not discarded, form the graph on pairs $(i,\nu)$ of active rows and component tests, joining pairs whose indicated $\tau$ digit sets overlap. For any vertex and any fixed $\nu$, at most
$$
 H=2+\lceil\log_2(2(s+2L_*))\rceil+K^2
$$
neighbors have that component, by the difference interval count, allowing also the same row.

Call a row special if $k_i$ lies in any of the component's intervals $[l,r+L_\nu]$. At most $1+\log_2(2(s+L_*))+K$ rows are special, since sufficiently large powers of two have gaps longer than these intervals. The actual conditional probability of any one such row has mean $p_\nu$ over all centers by translation invariance. The uncertainty adds at most $K2^{-L_\nu}\le p_\nu/4$ at each nondiscarded center. Let $P_{i,\nu}(X)$ be the conditional probability of the enlarged event, defined as zero at discarded centers. Thus
$$
 \mathbb E_X\sum_{(i,\nu)\text{ special}} P_{i,\nu}(X)\le 2H\sum_\nu p_\nu.
$$

In every other row the digits of each consulted interval lying before $k_i$ are unchanged from $X$, by exclusion of the carry exceptions. All consulted digits after $k_i$ are jointly uniform conditional on $X$, because the low $n-k_i$ bits of the addend are uniform and the addition there is a permutation. Thus the actual conditional probability equals the density of the test after fixing the digits of the preceding consulted intervals to those of $X$. There are at most $K+1$ such choices of preceding intervals, by sorting their right endpoints. Each of these density functions has mean $p_\nu$ over all centers. Writing $q_\nu(X)$ for the maximum of $P_{i,\nu}(X)$ over nonspecial rows (zero for an empty family), we get
$$
 \mathbb E_X q_\nu(X)\le (K+2)p_\nu
$$
by bounding the maximum by a sum and allowing for uncertainty.

Discard additionally those centers where
$$
 \sum_{(i,\nu)\text{ special}} P_{i,\nu}(X)+H\sum_\nu q_\nu(X)>1/8.
$$
By Markov's inequality and the two expectations the total number discarded satisfies the announced estimate. For the rest assign each vertex $(i,\nu)$ the value $z_{i,\nu}=2 P_{i,\nu}(X)$. Its neighbors have total assigned value at most $1/4$, so the product of one minus their values is at least $3/4$. The conditional event probability before revealing any digits of $\tau$ is at most
$$
 z_{i,\nu}\prod_{(j,\mu)\sim(i,\nu)}(1-z_{j,\mu}).
$$
The same induction as above, using the individual $z_{i,\nu}$ in place of the common $z$, gives positive probability of avoiding all enlarged events. This proves the estimate.
