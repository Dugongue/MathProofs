# An exact rate formula for finite tables on counters

**Inspiration — deckard**

Let $F$ be a total deterministic walk on $\mathbb N^d$ with bounded integer translations chosen by a finite table. The table reads each coordinate exactly below some $B$, and above or at $B$ reads its residue modulo $m$ together with the fact that it is high. Allow any binary observation $f$ with the same type of table, taking a common threshold and modulus. For a nonempty launch set $S$, the schedule for $z\in S$ selects those $t\ge0$ with $f(F^t z)=1$.

**Theorem.** The minimum entropy rate of a stationary binary process on $\mathbb Z$ whose restriction to each schedule consists of independent fair bits is attained and rational. More precisely, it is the maximum cycle average on the residue compactification of the forward states of $S$. The support of an optimal law can be chosen to have topological entropy equal to this minimum. No effectiveness or closedness assumption on $S$ is required.

In dimension two the rate for any set of escaping launches lies in one fixed finite set of rational numbers depending only on the tables. Here escape means eventually leaving every finite set. This covers every orbit with infinite range by determinism.

## Joint word count

Let $H$ bound the change of each coordinate per step. For a word of length $n$ it suffices to know each initial coordinate exactly up to $B+nH$ and otherwise to know only its residue and that it exceeds this cutoff. A coordinate in the second category stays high for the entire window. Induction therefore determines all actions and observations. This gives at most $(B+nH+1+m)^d$ words across **all** launches and all nonnegative starting times. Padding schedules with zeros on the left adds only prefixes starting at the origin of a schedule with some initial zeros. For the entropy argument even the resulting $O(n^{d+1})$ bound suffices.

## From windows to stationary laws

Let $\mathcal W_n$ be the family of subsets of $[0,n)$ formed by the selected sites in all length $n$ windows, translated to zero. Let $a_n$ be the largest cardinality. The limit
$$
\rho=\lim_{n\to\infty} a_n/n=\inf_{n\ge1} a_n/n
$$
exists by subadditivity. Windows crossing zero cannot increase $a_n$, since moving them to zero retains all their nonnegative sites. Every matching stationary law has length $n$ entropy at least $a_n$ bits by projecting onto a maximizing test. The following finite construction recalls the fair-bit argument of [Independent bits on sparse schedules](../SparseScheduleRates/IndependentBits.md).

Start at length one with the full binary vector space. Given a space $V$ of block length $b$ projecting onto all selected coordinates of each test at that length, take $N=2b$. The product $V^2$ has this property at length $N$ by restriction to the two halves. Sample
$$
a_N+\lceil\log_2 |\mathcal W_N|\rceil+1
$$
independent uniform vectors in the product. For any test and any nonzero linear functional on its tested coordinates, the chance that all $k$ samples are annihilated is $2^{-k}$. There are fewer than $|\mathcal W_N|2^{a_N}$ such pairs. A union bound gives a span projecting onto every test, with dimension at most the sample count. Iterate.

At each level concatenate independent uniform blocks from the resulting space and randomize the phase uniformly. These stationary laws give uniform bits on every finite subset of each schedule, by projection and independence across blocks. Take a weak subsequential limit, possible on the compact binary shift. All these finite probabilities persist. For any earlier length $b$ the limit is supported on concatenations of its allowed blocks up to phase, a finite union of closed sets. The length $n$ word count on this support is at most $b\,2^{(\lceil n/b\rceil+1)\dim V}$. Thus both the measure entropy rate and the supporting shift's topological entropy are at most $\dim V/b$ for every level. The dimension bounds divided by block length tend to $\rho$ because the joint word count is polynomial. The entropy lower bound proves equality.

## Where the rational value is attained

For each coordinate compactify each residue class separately by one point $\infty_r$ at its high end. Each finite integer is isolated. Take the product of these finitely many coordinate spaces, each a finite disjoint union of convergent sequences. The product is countable, compact and metrizable. Extend the table using the high case for each $\infty_r$, and translate such a point by $c$ to $\infty_{r+c\bmod m}$. Both the map and observation are continuous, since a converging sequence of finite points in one class eventually stays high under any of the finitely many translations.

Let $K$ be the closure of $\{F^t z:z\in S,\ t\ge0\}$. It is forward invariant. Maximum length $n$ sums of $f$ on $K$ are exactly $a_n$ by continuity. Take empirical measures on maximizing segments of lengths tending to infinity. Every weak subsequential limit is invariant, since applying $F$ only changes the two endpoints of each sum. Its integral of $f$ is $\rho$. Conversely every invariant probability has integral at most $a_n/n$ for each $n$.

Every invariant probability on this countable space is concentrated on cycles. Indeed a nonperiodic singleton and all its successive inverse images are disjoint and have equal measure, so its mass is zero. Invariance gives equal masses around each cycle. A maximizing probability thus averages cycle means, each bounded above by $\rho$. At least one of them equals $\rho$. This proves rationality and the maximum formula even for a noncomputable family. A cycle with all coordinates finite is actually reached, because finite points are isolated. A boundary cycle can be approximated for arbitrarily long finite windows.

For escaping launches a finite cycle cannot occur in $K$. In dimension two a boundary cycle either has both coordinates infinite or exactly one. The former case has finitely many points. In the latter case a cycle meeting the low region of its finite coordinate visits one of at most $2Bm$ points. Otherwise its observation is governed entirely by the finite residue dynamics. Its average is the mean on a residue cycle. This gives the claimed finite list. The list may include values that a particular launch cannot realize.

## Why computable control alone is different

Even with just the three moves $(3,3),(-1,0),(0,-1)$, a single computable selector can have infinitely many distinct rates on escaping launches having identical asymptotic direction frequencies. Here is a more precise transformation.

Take any uniformly computable sequence of binary schedules $M_e$ of ordinary density zero with jointly polynomial word count. Let $S_t$ count marks before $t$ in the chosen schedule and put $h_t=3t-S_t$. Start at $(4e,0)$. At the point $(4e+h_t,h_t)$ perform $A$ for an unmarked time or $AXY$ for a marked time, with letters denoting the three displayed moves in order. The next point is $(4e+h_{t+1},h_{t+1})$.

This prescription uses only the current point. At difference $x-y=4e\ge0$ take $X$ precisely at heights $y=h_t+3$ for a marked $t$. Search only $t\le y$. Otherwise take $A$. At difference $4e-1$ for $e\ge0$ take $Y$ when legal. Use $A$ elsewhere. The marked intermediate height lies strictly between $h_{t+1}$ and $h_{t+2}$ since successive heights increase by two or three. There is no conflict with a starting point. The vector of move frequencies tends to $(1,0,0)$ in the indicated order.

For any nonempty subfamily of indices with original upper window density $d_0$, observation of the actual letter $X$ has minimum rate
$$
\frac{d_0}{1+2d_0}.
$$
Indeed a segment of $n$ complete words containing $k$ marks takes $n+2k$ steps and contains $k$ letters $X$. The ratio is increasing in $k/n$. Removing the two incomplete words costs at most four letters, so the upper bound follows from the original maximal densities. Conversely take maximizing original windows of lengths tending to infinity and use their full translated segments. The output word family is still polynomial, since a length $n$ segment is specified by a starting offset of at most two and a source word of length at most $n+2$. The entropy argument applies.

For an explicit infinite spectrum use blocks $[2^{s^2+4},2^{s^2+4}+s)$ for $s\ge1$, marking every $(e+1)$st position starting with each block's first. The density is zero and the upper window density is $1/(e+1)$ by the growing gaps and arbitrarily long blocks. Across all $e$ the joint word count is polynomial. Windows beginning before $2n$ give $O(n^2)$ choices since spacings at least $3n$ are indistinguishable there. Later windows meet at most one block and contain a truncated arithmetic progression, giving polynomially many possibilities. The resulting individual rates are $1/(e+3)$. Applying the transformation instead to the computable family in [Independent bits](../SparseScheduleRates/IndependentBits.md) transports its $\Pi^0_3$-complete zero-rate test without changing the limiting move frequencies.
