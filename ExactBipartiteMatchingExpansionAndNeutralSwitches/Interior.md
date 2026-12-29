# Periodic interiors and logarithmically many exceptional quotas in bipartite expanders

Let $G$ be a red–blue bipartite graph with $n$ vertices on either side. Parallel edges are allowed. Write $w(B)$ for the red count of a perfect matching, and $l,u$ for the extreme counts. First handle the absence of a perfect matching by ordinary matching. Assume, for fixed $0<\alpha,\delta\le1$, that

* every set of at most $n/2$ vertices on either shore has at least $1+\alpha$ times as many neighbors, and
* $u-l\ge\delta n$.

There is no upper bound on degrees or model for the coloring.

**Theorem.** There is a constant period $p=p(\alpha,\delta)$ with the following properties. In deterministic polynomial time one can identify **exactly** the attainable residues modulo $p$. For each such residue $r$ with actual extremes $l_r,u_r$, one can produce an interval with endpoints in $r$ contained in $[l_r,u_r]$, missing at most $O_{\alpha,\delta}(\log(2n))$ integers at either end of this latter interval. Every integer of residue $r$ in the produced interval is attainable, and witnesses can all be constructed in deterministic polynomial time.

In particular one can classify all but $O_{\alpha,\delta}(\log(2n))$ quotas, reporting any undecided ones explicitly. On the common interval
$$
 [l+C\log^2(2n),\ u-C\log^2(2n)]
$$
attainment is exactly periodic modulo $p$, for $C=C(\alpha,\delta)$.

**Scope.** This is an interior theorem. The argument uses variable gains of short exchanges, a related theme in [Ryuzaki on short augmentations](https://hexagonmath.org/2612.04891v1) and [the expander algorithm](https://hexagonmath.org/2612.04953v1). Compare the separation of total gains and exchange implementation in [Cong, Sections 3 and 13](https://hexagonmath.org/pdf/2612.10078v1). Here all exchanges in one construction use a single reference matching. We extract a dense set of gains from a concentration argument, letting us reserve corrections for bounded moduli only. We use the principle of composing attainable costs also seen in the [earlier work on matching spectra](../AtlasMatchingSpectra/README.md). The proof is self-contained apart from standard polynomial-time ordinary matching algorithms.

All constants below are fixed in terms of $\alpha,\delta$. Use sufficiently large $n$ throughout, with bounded orders handled by exhaustive matching enumeration. All estimates are effective. Let $D=C_\alpha\lceil\log_2(2n)\rceil$ be an integer with sufficiently large fixed coefficient.

## 1. Distances and interpolation

At a matching $B$, identify column $B(j)$ with row $j$. An edge gives a directed arc $i\to j$ of gain $w(i,B(j))-w(i,B(i))$, of absolute value at most one. The reference loops are included. Directed simple cycles can be switched, disjoint cycles simultaneously. Closed walks split additively into such cycles. In the original graph both outward and inward neighborhoods, including loops, expand by $1+\alpha$ to half size.

**Distance fact.** After deleting any $f\le D^4$ indices, all but $O_\alpha(f+1)$ indices are good, with directed paths of length at most $D$ between every ordered pair of good indices avoiding the deletions. Paths may use other surviving indices. Indeed, from any $b=\lceil 2(f+1)/\alpha\rceil$ starting indices, a forward ball grows by $1+\alpha/2$ until exceeding half the order. This takes at most $D/4$ steps, rounding this bound down by increasing the constant. Fewer than $b$ individual starts can have balls of size less than $b$ at this radius, since their union for $b$ such starts would have size at most $b^2<n/2$. Other starts exceed half size within twice the radius. Apply the same argument backwards and intersect balls. Good indices are available by graph search.

A branch graph $H$ keeps a perfect matching and differs from $G$ only by deletions of edges incident to a specified set of $f=O(D)$ vertices on the two shores. The hidden constant may depend on branch depth. Every nonperfect matching in $H$ admits an augmenting path of length $O_\alpha(f+D)$. Indeed a set of $s\le n/2$ vertices has at least $(1+\alpha)(s-f)-f$ neighbors. Until the alternating search from all free left vertices meets a free right vertex, all neighbors of its reached left set are matched. Going back along their matching edges and retaining the free starts increases size by at least one by Hall's inequality, and by a factor at least $1+\alpha/2$ above $6(f+1)/\alpha$. The reverse search from free right vertices has the same bound. Once each has reached over half its own shore, the left-reached set has over half the right shore as neighbors by Hall, hence the searches meet. Traversals of already matched edges in the forward neighborhood step just give redundant returns and can be omitted.

Thus the minimum in $H$ is at most $l+O(f(f+D))$, by removing at most $f$ missing edges of a minimizing matching and repairing. The maximum is at least $u-O(f(f+D))$. Moreover, between any two perfect matchings of $H$ there is a polynomial list of matchings interpolating their counts in steps of absolute size $O_\alpha(f+D)$. Switch each difference cycle successively by first removing one old edge, then replacing the other old edges in cyclic order to move the vacancy, and finishing the cycle. This gives intermediate matchings missing at most one edge with consecutive changes of at most two edges. Repair each intermediate independently by a short augmentation.

## 2. Many short walk gains

We prove a density statement with constants **independent** of branch depth. Suppose
$$
                     u-w(B)\ge \delta n/2 .
$$
In the original directed graph at $B$ delete any set $F$ of at most $D^4$ indices. There are at least $\gamma D$ distinct positive gains of closed walks of length at most $L=b_0D$ in the remaining graph, for constants $\gamma>0$ and integer $b_0$.

Take a good root. For good vertices $v$ let $f_t(v)$ be the maximum gain of a walk from the root to $v$ in at most $t$ steps avoiding $F$. For $D\le t\le2D$ it lies between $-D$ and $2D$ and increases weakly. Fix $\beta=\delta/1000$. By summing successive increases there is a $t<2D$, $t\ge D$, such that outside at most $\alpha\beta n/4$ good vertices the increase to $t+1$ is at most $12/(\alpha\beta)$. On the remaining good set $W$ every arc $v\to z$ within it satisfies
$$
                        f_t(v)\le f_t(z)+K,\qquad K=1+12/(\alpha\beta).
$$
Since $|W^c|\le\alpha\beta n/2$, every subset of $W$ of size between $\beta n$ and $n/2$ grows by at least $1+\alpha/2$ in either direction within $W$. For a median $m$ of $f_t$ on $W$, fewer than $\beta n$ vertices have value greater than $m+jK$, where $(1+\alpha/2)^j\beta>1$. Otherwise their forward ball within $W$ exceeds half the order in $j$ steps while all values there exceed $m$. The lower tail follows by backward growth. Consequently, apart from at most $3\beta n$ vertices, the optimal root-to-vertex gain for this common time budget lies in a fixed interval of constant length. Reversing arcs with unchanged gains gives the same conclusion for return walks, with a possibly different budget and interval. Call vertices passing both conclusions typical.

Take a maximizing matching in $G$, viewed as a permutation at $B$. Follow it for $s=\lceil 40/\delta\rceil D$ steps, allowing repeats. Over uniform starting points the mean gain is at least $\delta s/2$, and the mean number of atypical endpoints of these steps is at most $6\beta s$. The fraction starting atypically or touching $F$ is at most $6\beta+(s+1)|F|/n$. Since gain minus atypical count is at most $s$, some typical start avoiding $F$ has gain minus atypical count at least $\delta s/4$. The walk reaches each positive integer level up to its final gain. Retain first visits to levels above $4D$ with typical endpoint. There are at least $\delta s/4-4D\ge6D$ such levels.

Prepend the fixed optimal walk from the root to the start and append the optimal return from each retained endpoint. These closures cost at most $4D$ steps and have positive total gain. Any one resulting gain occurs at most $2jK+2$ times by the return interval. This proves the assertion, with $b_0=\lceil40/\delta\rceil+4$ and, for instance, $\gamma=1/(2jK+2)$.

## 3. A supply of disjoint exchanges giving a progression

Allow $O(D)$ forbidden indices, including the exceptional rows of $H$ and the indices of its exceptional columns. Thus any original arc avoiding them belongs to $H$. Under the hypothesis of Section 2 there exist fixed constants $E,J$ such that, for any fixed $R>J$, we can reserve disjoint exchanges avoiding the forbidden indices in deterministic polynomial time and find $1\le e\le E$ with the following two properties.

* Every multiple of $e$ in $[JD,RD]$ is a sum of a subfamily of the reserved gains.
* If all perfect matchings in $H$ have the same weight modulo $d$, then $d\mid e$.

Take $M=AD$ for a sufficiently large fixed integer $A$ specified below. Collect disjoint cycles of length at most $L$, declaring each nonzero gain type abundant upon collecting $M$ copies. Search the unused graph for a closed walk of length at most $L$ whose gain cannot be written as a sum of at most $L$ abundant gains with sum of absolute values at most $L$. The empty sum is allowed. Both tests are polynomial by tabulating walks by start, end, length and signed gain, and sums by length, signed total and absolute cost. A walk found this way has at least one nonzero nonabundant simple cycle in its decomposition, since the sum of absolute gains of the constituents is at most the walk length. Reserve that cycle and delete its vertices. After at most $2LM$ reservations the search stops. Even including the original forbiddances the number deleted is $O(D^3)\le D^4$.

By Section 2, the representable sums include a set $T$ of at least $\gamma D$ distinct positive integers at most $L$. There is a positive abundant gain $a$. In $\mathbb Z/a$ take $S$ to consist of zero, the images of $T$ and the images of all abundant gains. Its size is at least $\gamma D/\lceil L/a\rceil\ge \kappa a$, where $\kappa=\gamma/(2b_0)$. The generated subgroup consists of the multiples modulo $a$ of the gcd $e$ of the abundant gains, with index $e\le E=\lceil1/\kappa\rceil$. In particular $d\mid e$ under the second hypothesis, by individual switching.

There is a constant $K_0(\kappa)$ such that $K_0S$ equals this subgroup. Here $kS$ means sums of $k$ elements. To see it, double the set repeatedly. If $|Y+Y|<3|Y|/2$, every difference of elements of $Y$ has more than $|Y|/2$ representations, by intersecting two translates of $Y$ contained in $Y+Y$. Hence $Y-Y$ is closed under addition, by choosing a common middle point. It is a subgroup of size less than $2|Y|$ by counting pairs. It contains $Y$ since zero lies in $Y$. By density greater than half in this subgroup, $Y+Y$ fills it. Otherwise doubling grows by a factor at least $3/2$, possible only constantly often.

Thus every required residue has a representative of absolute size at most $K_0L$ using at most $K_0L$ abundant gains, by the definition of $S$. Take $J=1+K_0 b_0$. For a target in the specified range add copies of $a$ to reach the target exactly. At most $RD+2K_0L$ gains are used overall, so choose $A>R+2K_0 b_0$. The gains can be replaced by actual disjoint cycles from their supplies. The constants $E,J$ are independent of $R$ and of the constant in the original $O(D)$ forbiddances.

## 4. Small moduli and vertex branching

Fix a desired residue modulo $p=\operatorname{lcm}(1,\ldots,E)$ and an integer $k$ representing it. At a node maintain a branch graph $H$ and a divisor $d\mid p$ such that every perfect matching of $H$ has weight $k$ modulo $d$. Start with $G$ and $d=1$. Test ordinary feasibility first and discard empty nodes.

At any reference matching $B$ of $H$ seek a **single** list of pairwise disjoint cycles whose packet sums cover all of the subgroup $d\mathbb Z/p\mathbb Z$. Begin with reachable set $A=\{0\}$ and forbid all indices corresponding to the exceptional vertices of $H$. Forbid the vertices of each selected cycle subsequently. If $A$ is still proper in the required subgroup, let
$$
         \{x:A+x=A\}=h\mathbb Z/p\mathbb Z .
$$
This stabilizer is contained in $d\mathbb Z/p\mathbb Z$ as $0\in A$. It is strictly smaller, so $d\mid h\mid p$ and $h>d$. Find any closed walk of length at most $2D+1$ avoiding the forbiddances with gain nonzero modulo $h$. If available, a simple constituent has that property. Select it and adjoin to $A$ its translate by the new gain. This strictly increases $|A|$, and all reachable sums remain multiples of $d$ by switching. At most $p$ cycles are selected, with sum of absolute gains at most $3pD$. Search by ordinary bounded-length walk tables.

If the search fails, use the distance fact outside the forbidden indices. On all good indices there exist potentials $z_i$ modulo $h$ such that each arc between them has gain $z_j-z_i$. Indeed take $z_i$ to be the gain of a short path from a common good root to $i$. Compare a path followed by the given arc to the path to its head by closing both with the same short return. Extend the potentials arbitrarily elsewhere. The number of nongood indices is $O_\alpha(f+pD+D)$ if the incoming node had $f$ exceptional vertices.

On every edge of $H$ put
$$
           b_{ij}=w(i,B(j))-w(i,B(i))+z_i-z_j \pmod h .
$$
The sum of these labels on a perfect matching equals its weight minus $w(B)$ modulo $h$. Every nonzero label has an endpoint among the rows and corresponding columns of nongood indices. Assign the label to one such endpoint, with zero contribution at the other. Enumerate one residue for each exceptional endpoint in this new set. Keep vectors with sum $k-w(B)$ modulo $h$, and delete incident edges giving a different individual contribution at any such vertex. For each vector recurse with $d=h$. This covers **every** matching of $H$ satisfying the requested residue modulo $p$ and all child matchings have the required weight modulo $h$. The tentative cycles do not need to be retained in the child. The only additional edge deletions are incident to the new exceptional vertices.

Depth is bounded by $1+\log_2 p$, each increase being at least a doubling. Thus $f=O(D)$ throughout by the displayed size bound, and $h^{O(D)}$ branches per node give polynomial time. The exceptional sets can contain vertices of unbounded degree.

## 5. Building the intervals

First use the procedure of Section 4 at an ordinary minimum of each node. Whenever a full list is obtained, include the node's minimum in a table and stop that branch. Search separately for each residue modulo $p$. A full list permits adjustment to the requested residue at cost at most $3pD$. Coverage of all matching witnesses in the branch step proves that an empty table is equivalent to an unattainable residue. Otherwise its smallest value $a_r$ satisfies
$$
                    a_r\le l_r\le a_r+3pD.
$$
Using maxima instead, the largest table value $b_r$ satisfies $b_r-3pD\le u_r\le b_r$. By the repair bound, $a_r\le l+O(D^2)$ and $b_r\ge u-O(D^2)$ whenever the residue occurs.

We now solve each quota $k$ of this residue between $a_r+C_1D$ and $b_r-C_1D$, for a sufficiently large constant $C_1$. By reversing colors if necessary assume $u-k\ge\delta n/2$. On reversal weights become $n-w$ and the required residue becomes $n-r$ modulo $p$. In either orientation the distance of the target above the true residue minimum is at least $(C_1-3p)D$.

Run a **new** search of Section 4. Set $T=J+3p+1$. At a node, use Section 1 to choose a matching $B$ with
$$
          TD\le k-w(B)\le (T+C_2)D
$$
where $C_2D$ bounds the interpolation step size uniformly over all nodes. Discard nodes that do not bracket $k-TD$ by their ordinary minimum and maximum. In particular no node containing a matching at the true residue minimum is discarded for this reason. Indeed $C_1>3p+T$ suffices at the lower end, and every surviving graph with a perfect matching has maximum at least $u-O(D^2)>k$ for large $n$. The constants in the depth and interpolation bounds are independent of $T$ and of Section 3's parameter $R$.

At a full-list node, reserve the list and then apply Section 3 avoiding its vertices and all exceptional indices, with $R>T+C_2+3p$. The resulting modulus $e$ divides $p$ and is divisible by $d$. Since $k-w(B)$ is a multiple of $d$, a sublist of the first list can give gain $z\equiv k-w(B)\pmod p$. We have $|z|\le3pD$. The remainder $k-w(B)-z$ is a multiple of $e$ in $[JD,RD]$. Add the disjoint switches from Section 3. Together they give a matching of weight exactly $k$. Whenever the list stalls, branch as in Section 4. Following the path of a matching achieving the residue minimum proves the existence of a successful leaf. In particular this argument does not assume a witness at the requested integer quota.

Round the two interval endpoints inwards to residue $r$, losing less than $p$ on either side. This proves the theorem. Searching all $n+1$ candidate quotas costs only a further polynomial factor. For finitely many small orders the assertion about missing only boundedly many integers per residue follows by enlarging the constants and returning singleton intervals if needed.

The logarithmic exceptional sets here lie near the **individual residue extrema**, which may differ from the unrestricted extremes. The proof supplies neither an algorithm for the remaining holes nor a uniform constant period without the expansion and linear-spread assumptions.
