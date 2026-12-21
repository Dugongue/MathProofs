# Surviving scales for deletions of low conditional density

We study the doubly exponential cyclic model discussed by Coglizer in [Left to Solve, Erdős 120, notes 2866546, 2946144 and 2956128](https://lefttosolve.com/p/Erdos120.erdos_120). Instead of limiting the number of digits a deletion can inspect, we bound its density after fixing a long prefix. We allow arbitrary dependence on that prefix. The argument uses a one-sided version of the Lovász local lemma, with an additional family of forbidden prefixes to certify Hausdorff size.

## A criterion for real sequences

Use the circle $\mathbb R/\mathbb Z$ with normalized Lebesgue measure. Let $0<|a_i|\le1$ tend to zero and put
$$
 k_i=\lfloor\log_2(1/|a_i|)\rfloor,\qquad
 M(s)=\sup_{b\in\mathbb Z}\#\{i:b\le k_i<b+s\}
$$
for positive integers $s$. Assume $M(1)<\infty$. The sign of each $a_i$ is arbitrary.

Let $B$ be a countable union of sets $B_h$, each a union of half-open dyadic intervals at depth $d_h\ge1$. Choose integers $1\le s_h\le d_h$. Suppose inside **each** dyadic interval of depth $d_h-s_h$ the fraction occupied by $B_h$ is at most $\rho_h$. For $0<\theta\le1/8$ write
$$
 A_\theta=\sum_h \rho_h\exp(\theta M(s_h)).
$$

**Theorem 1.** Outside a set of base points $x$ of measure at most $C A_\theta/\theta$, where $C$ is absolute, $x\notin B$ and the scales
$$
 \{t\in[1,2]:x+t a_i\notin B\ \text{for all }i\}
$$
have the following property. For any cover of these scales by intervals $J$ of positive lengths at most $1/2$,
$$
 \sum_J |J|\exp\left(\theta M\left(\left\lceil\log_2(1/|J|)\right\rceil\right)\right)
 \ \ge\ 1/192 .
$$
Covers here are finite or countable. In particular if $M(s)=o(s)$ the surviving scales have Hausdorff dimension one.

For $a_i=2^{-2^i}$, $i\ge0$, we have $M(s)\le1+\log_2(1+s)$. Thus given any $\delta>0$ there are constants $C_\delta,c_\delta>0$ such that outside a set of base points of measure at most
$$
 C_\delta\sum_h \rho_h(1+s_h)^\delta,
$$
the surviving scales have Hausdorff measure at least $c_\delta$ for the gauge $r(1+\log(1/r))^\delta$ near zero. Use $\theta\le\min(1/8,\delta\log 2)$ in the theorem. To obtain ordinary, nonperiodic real copies inside $[0,1]$, for instance, restrict $x$ to $[1/4,3/4]$ and use displacements $|a_i|\le1/8$. The criterion is for the indicated structured deletions. General small-measure open sets need not come with a decomposition having small $A_\theta$.

## A one-sided avoidance rule

Use a sequence of independent fair bits and events $E_j$ determined by the first $m_j$ bits. For an integer $1\le l_j\le m_j$ assume that, conditional on **any** prefix of length $m_j-l_j$, the event probability is at most $p_j$. Suppose $0\le z_j\le1/2$ and
$$
 p_j\le z_j\prod_{k\ne j: \ m_j-l_j<m_k\le m_j}(1-z_k).
$$
Then some infinite bit string avoids all events.

Indeed, for any finite list order by nondecreasing $m_j$, breaking ties arbitrarily. The conditional probability of $E_j$ given avoidance of every earlier event is at most $z_j$, by induction. First condition on avoidance of those ending by $m_j-l_j$. This is a condition on the prefix, so the probability is at most $p_j$. The further conditioning on the rest of the earlier events costs at most the reciprocal product of their $1-z_k$ by induction. This proves the bound and positivity of joint avoidance by the chain rule. The infinite assertion follows by compactness since these events are finite unions of cylinders.

## Encoding the deletions

Put $\alpha=\theta/16$. It suffices to prove the assertion for $48 A_\theta\le\alpha$, since the exceptional-set estimate is otherwise vacuous with a large enough absolute constant.

Enlarge each $B_h$ to $B_h^+$ by taking all depth-$d_h$ cells at cyclic cell distance at most two from any selected cell. Its measure is at most $5\rho_h$. Discard every $x$ in any such enlargement. If $m=d_h-k_i\le0$, then $|t a_i|\le 2\cdot 2^{-d_h}$ and this row cannot hit $B_h$.

For $m>0$ write $t=1+0.\tau_1\tau_2\ldots$ in binary, allowing both expansions at dyadic points and the all-ones word for 2. Denote the truncation after $m$ digits by $t_m$. Use the event
$$
 E_{hi}=\{x+t_m a_i\text{ lies in a selected depth-}d_h\text{ cell or a neighboring cell of }B_h\}.
$$
Since $|a_i|2^{-m}\le2^{-d_h}$, every actual hit gives this event. On the event, the point $x+t a_i$ lies in $B_h^+$.

If $m\ge s_h$, condition on any prefix of length $m-s_h$. The $2^{s_h}$ equally likely positions $x+t_m a_i$ are spaced more than half a cell apart in an unwrapped interval of length at most $2^{s_h}$ cells. Each selected cell together with its two neighbors accounts for at most six positions. Only selected cells within one cell of the interval are relevant. They lie in at most four blocks of length $2^{s_h}$ cells. Thus a conditional bound of $24\rho_h$ suffices.

For these events use $l_{hi}=s_h$ and
$$
 z_{hi}=48\rho_h\exp(\theta M(s_h)).
$$
In any interval of $s$ consecutive ending depths, the sum of these $z_{hi}$ is at most $48 A_\theta M(s)\le\alpha M(s)$ by definition of $M$.

If $0<m<s_h$, use $l_{hi}=m$ and let $p_{hi}(x)$ be the probability of the event over all scale words. Its mean over $x$ is at most $3\rho_h$ by translation invariance. Set
$$
 z_{hi}=2p_{hi}(x)\exp(\theta M(m)/2).
$$
The expected sum of these short-event weights over $x$ is at most
$$
 \sum_h 6\rho_h M(s_h)e^{\theta M(s_h)/2}
 \le (12/\theta) A_\theta,
$$
using $u\le(2/\theta)e^{\theta u/2}$. Discard also the centers where this short-event sum exceeds $1/32$. Total discarded measure is at most $5 A_\theta+384 A_\theta/\theta$.

## Certifying the size of the set of scales

Fix an undiscarded center. We can freely add any family of cylinder events forbidding single words of lengths $m\ge1$ provided the sum of their weights
$$
 z=2\cdot 2^{-m}\exp(\theta M(m))
$$
does not exceed $1/32$. Take $l=m$ for each of these events.

Every weight is at most $1/2$. For a long event this follows directly from $48 A_\theta\le\alpha$, and for the other two kinds it follows from their total budgets. For an event of window length $l$ the sum of all weights ending in its last $l$ positions is at most
$$
 \alpha M(l)+1/16.
$$
Since $1-z\ge e^{-2z}$ on $[0,1/2]$, the product required in the one-sided rule is at least $\exp(-2\alpha M(l)-1/8)$. This is at least $\frac12\exp(-\theta M(l)/2)$, enough for each of the three kinds of events. Therefore there is a word avoiding every original and added event.

If the cover in the statement had sum below $1/192$, replace each interval of length $r$ by all binary cylinders at depth $m=\lceil\log_2(1/r)\rceil$ whose closed scale intervals intersect it. At most three cylinders are needed because $r<2\cdot 2^{-m}$. Their total added weight over the cover is less than $1/32$, yet they forbid every surviving scale. This contradiction proves the estimate. If $M(s)=o(s)$, the covering weight is bounded above by $r^b$ for every fixed $0<b<1$ and sufficiently small $r$. Hence the asserted dimension follows.

## Finite cyclic consequence

Take $N=2^n$ and the doubly exponential shifts. Let $B\subseteq\mathbb Z/N\mathbb Z$ be the union of lists $B_h$ determined by the first $d_h\le n$ digits, with the same conditional density bounds. For all but
$$
 C_\delta N \sum_h \rho_h (1+s_h)^\delta
$$
centers $X$, at least $c_\delta N/(1+n)^\delta$ integers $N\le T<2N$ have
$$
 X\notin B,\qquad X+\lfloor T/2^{2^i}\rfloor\notin B\pmod N
 \quad\text{for every }i\ge0.
$$

Indeed use the same proof at $x=X/N$ with uniform counting measure over the centers. Each depth-$d_h$ cell contains exactly the prescribed fraction of the translated grid points for any fixed shift, so all discarded-measure estimates hold. For $k_i\le d_h$ the truncation of $t=T/N$ after $m=d_h-k_i$ digits already determines the first $d_h$ digits of the displaced grid point up to a carry. More directly, at $k_i\le n$ the point on the grid is exactly $x+2^{-k_i}t_{n-k_i}$, taking $t_0=1$. This cannot hit a selected cell if its corresponding test was avoided or if the row was frozen. When $k_i>n$ the grid displacement is zero. Take as added cylinder events the length-$n$ words whose associated $T$ avoids all lists. They cannot have total weight at most $1/32$, since a word avoiding all events would have a good length-$n$ prefix. This gives the stated count.

If all $s_h\le s$ with $s$ common, take $\theta=1/(8 M(s))$ in the explicit theorem. Outside a fraction at most $C' M(s)\sum_h\rho_h$ of centers, at least
$$
 \frac{N}{64}\exp\left(-\frac{M(n)}{8M(s)}\right)
$$
scale words survive. This is uniform in the number of lists, the depth, and the dependence of each list on the earlier prefix.

The bound permits, for example, arbitrary selections within each long dyadic prefix, subject only to the local density in the remaining $s_h$ bits. It complements [the digit-support estimate](CyclicSupports.md), which uses independence of disjoint subsets of the scale digits and can handle separated groups of inspected positions.
