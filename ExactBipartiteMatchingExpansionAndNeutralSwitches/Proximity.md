# Logarithmic proximity, the permutation model and a converse reduction

We use two-sided vertex expansion in a balanced bipartite graph of side size $n$. On either shore every set of at most $n/2$ vertices has at least $(1+\alpha)$ times its size in neighbors. Assume fixed $\alpha>0$. An edge is red or blue, with cost one or zero respectively, unless more general labels are specified. Write $a,b$ for the minimum and maximum red counts of perfect matchings. Ordinary matching handles initial feasibility.

## 1. Fixed groups need only logarithmic distance

**Proximity theorem.** Give edges arbitrary labels in an abelian group of fixed finite order $m$. For any perfect matchings $B,W$, one can in deterministic polynomial time find a matching of the same label sum as $W$ differing from $B$ in at most
$$
                         C_{\alpha,m}\log(2n)
$$
rows. Different parallel choices count as discrepancies. The implied constant here can grow exponentially with $m$.

We use the elementary distance fact in [Section 2 of the compression note](Compression.md), which has no dependence on a quasipolynomial algorithm. In coordinates of the current $W$, column $W(j)$ has index $j$, and an edge gives an arc $i\to j$. Write $D=O_\alpha(\log(2n))$ for its diameter bound after exceptions. After deleting $f=O_{\alpha,m}(D)$ indices, all but $2A(f)$ surviving indices have paths of length at most $D$ in both directions to each other, where $A(f)=\lceil 2f/\alpha\rceil+1$. We may assume $n>4A(f)^2$ for all the bounds below, since finitely many smaller orders satisfy the theorem on increasing $C_{\alpha,m}$.

Score an arc by the increase in the indicator of using the exact edge of $B$ in its row. Thus every arc of $B$ on a discrepancy has score one, and no arc scores below minus one. The discrepant rows split into permutation cycles under the arcs of $B$, including singletons for different parallel choices. If there are at least $m$ such cycles, the $m+1$ prefix sums of the label changes on any ordered list of $m$ give a nonempty consecutive sublist of total change zero. Switching this sublist strictly decreases the discrepancy count.

Otherwise there are fewer than $m$ cycles. We show how to handle a single long cycle. Put $L=2D+1$. Define lengths in reverse order, $i=m,m-1,\ldots,1$, by
$$
       f_i=mL+\sum_{j>i} b_j,\qquad
       b_i=D+2+4A(f_i).
$$
All these integers are $O_{\alpha,m}(D)$. If the long cycle has at least $\sum_i b_i$ vertices, choose disjoint consecutive intervals of vertices of lengths $b_1,\ldots,b_m$ in that order.

Process these intervals from first to last. Before using interval $i$, forbid **every vertex in each later interval**, and also the vertices of the improving cycles already chosen. At most $f_i$ indices are forbidden. The current interval is intact because each earlier choice avoided it. Within it there are $b_i-D-1>4A(f_i)$ starts of segments of $D+1$ consecutive arcs of $B$. Starts are distinct, as are endpoints. Thus at least one segment has both endpoints good. Close that segment by a return path of at most $D$ arcs avoiding the forbidden indices. The resulting walk has score at least one. Split at repetitions to obtain a positive-score simple cycle of length at most $L$. Retain just that cycle. The return path need not be internal to the interval.

After these $m$ steps the positive-score cycles are pairwise disjoint. Again the prefix-sum argument gives a nonempty subcollection of zero total label change, and switching strictly decreases discrepancies. Rebuild the coordinates of $W$ and repeat. At most $n$ improvements are possible. At termination there are fewer than $m$ discrepancy cycles, each shorter than $\sum_i b_i$, proving the bound. For $m=1$ take $B$ itself.

The sizes of the intervals are chosen backwards so that a large interval absorbs the cost of protecting **whole future intervals**. Once used, an interval costs only $L$ forbidden positions in every later step. This removes a factor of the diameter for fixed groups.

## 2. Exact periodicity outside two logarithmic strips

**Theorem.** With fixed $\delta>0$ suppose that $b-a\ge\delta n$. For the fixed period $p$ of the [periodic interior theorem](Interior.md), the attainable counts on
$$
                [a+C\log(2n),\ b-C\log(2n)]                       \tag{1}
$$
are precisely those whose residues are attainable anywhere. These residues and witnesses at every such count can be computed deterministically in polynomial time. The constant depends on $\alpha,\delta$.

Indeed for each occurring residue $r$, apply Section 1 to any matching of that residue with reference a global minimum, then with reference a global maximum. Each row change affects the count by at most one. Hence the true extremes $a_r,b_r$ of that residue satisfy
$$
               a_r-a=O_{\alpha,p}(\log(2n)),\qquad
               b-b_r=O_{\alpha,p}(\log(2n)).
$$
Section 5 of the interior theorem constructs an interval missing at most a logarithmic strip at each end **relative to these individual extremes**. Increasing $C$ gives (1). No minimum-cost modular oracle is used here. In [the endpoint alternative](Endpoints.md), the same substitution improves the reported surplus bound from $O(\log^2(2n))$ to $O(\log(2n))$.

### Direct construction from proximity

One may bypass Sections 4 and 5 of the interior proof. Here is a second proof using only its first three sections and the small-count determinant below.

First find a witness in each feasible residue modulo the fixed $p$. Fix one ordinary perfect matching, order its matched pairs consecutively and mark **all other edges**. By Section 1 each feasible residue has a witness with $O_{\alpha,p}(\log(2n))$ marked edges. The determinant in Section 3, tested for every marked count up to this bound and every cost, therefore suffices. This argument also gives a direct polynomial-time test for labels in any fixed finite abelian group. Replace the powers of $x$ by the basis elements of the rational group algebra, whose multiplication adds the labels. Its fixed dimension leaves the bit bounds unchanged.

Use the diameter scale $D$ from the interior proof. For a quota $k$ of an occurring residue, reverse colors if necessary so that $b-k\ge\delta n/2$, changing the requested residue accordingly. Write $JD$ for the lower threshold of the progression in Section 3 of that proof. Fix $K$ so Section 1 above changes at most $KD$ rows. Interpolate from the minimum to the maximum by the short steps in Section 1 of the interior proof, each changing the count by at most $K'D$. Choose a matching $B$ with
$$
            (J+K)D\le k-w(B)\le (J+K+K')D
$$
by stopping just before the first strict upcrossing of $k-(J+K)D$. This is possible in (1) with sufficiently large $C$.

Shorten the residue witness toward $B$ by Section 1 above to get $W$. Now $k-w(W)$ is a multiple of $p$ between $JD$ and $(J+2K+K')D$. Apply the disjoint-exchange progression at $B$ with the discrepant rows forbidden and upper parameter $R>J+2K+K'$. Its step divides $p$. The selected cycles only use rows on which $B,W$ agree, hence also use the same matched columns. Apply them to $W$ to reach $k$. The order here matters because the disjoint-exchange construction is allowed to avoid an arbitrary constant multiple of $D$ forbidden rows.

## 3. All quotas on expanding unions of two sparse colors

Suppose that **each color has maximum degree at most two and has a perfect matching**, and the whole graph has fixed positive two-sided expansion. Then the entire spectrum and witnesses are obtainable deterministically in polynomial time.

More generally suppose that there are two supplied vertex orders, possibly unrelated. In one order no two disjoint blue edges interleave, and in the other no two disjoint red edges interleave. It suffices that
$$
                a=O(\log(2n)),\qquad n-b=O(\log(2n)).               \tag{2}
$$
These conditions already imply linear spread for large $n$. For degree at most two the orders can be obtained by listing each monochromatic path or cycle in sequence, concatenating components. The degree bounds alone need not give (2).

In particular, take a blue Hamiltonian cycle and a red perfect matching specified by a permutation in the blue order. If their union has constant two-sided expansion, **every quota** is covered. Indeed $a=0,b=n$. The same result holds for a blue union of disjoint even cycles covering the vertices and a red union of paths and cycles having a perfect matching, subject to the expansion assumption.

### The small-count test

Here is the part of the [earlier exterior determinant method](../AtlasMatchingSpectra/Algebra.md) needed for this application. Fix an order where the unmarked edges have no interleaving disjoint pair. Mark a set of edges and require exactly $j$ of them, with an optional additional red-count constraint. Number all vertex positions $1,\ldots,2n$. At a marked edge with endpoint positions $s<t$ put the factor
$$
     v(s)\wedge v(t),\qquad v(s)=(1,s,\ldots,s^{2j-1})
$$
in the even exterior algebra of a $2j$-dimensional rational space. These factors commute. For $j=0$ delete the marked edges. Give red edges the additional variable $x$ if the red count is tracked.

Take the bipartite determinant, summing parallel entries. Use sign $+1$ for an edge whose row occurs first and $-1$ otherwise. Multiply each unmarked edge also by $(-1)^{t-s-1}$. Multiply the determinant by the fixed sign of the list alternating the first row and first column, second row and second column, and so on, relative to the given vertex order.

Before the extra unmarked signs, the term sign is the parity sign of the number of interleaving matched pairs. Indeed the determinant permutes columns, edge signs sort the ends of each pair, and two sorted pairs give an odd number of inversions exactly when they interleave. For each unmarked edge the parity of its interior size equals that of the number of matched edges crossing it. The extra signs therefore remove the mixed crossings. Only crossings between marked edges remain. Their sign is cancelled by the sign of sorting the selected exterior factors into increasing endpoint order, leaving the positive Vandermonde product on those positions. Taking the top exterior coordinate selects exactly $j$ marked edges. Hence the coefficient at the desired red count is positive precisely for feasibility.

One may evaluate this determinant by the Newton identities for the coefficients of $\det(I+zA)$ from the traces of powers of $A$ up to order $n$. These identities use only rational scalar divisions. Exterior multiplication takes at most $3^{2j}$ ordered pairs of disjoint coordinate subsets. The polynomial degrees in $x$ are at most $n$, and the powers and sums of minors have polynomial bit size by expansion into products of at most $n$ entries with integer coordinates of polynomial bit size. This gives $9^j\operatorname{poly}(|G|)$ bit time. Repeatedly deleting edges whenever feasibility survives recovers a witness in the same orders.

With (2), use the small-count test on red at the lower end and on blue at the upper end. Section 2 covers all intervening counts.

### A reduced-cost refinement

For the minimum-red assignment take nonnegative integral slacks as in [Section 2 of the endpoint proof](Endpoints.md). Every matching of count $a+t$ uses at most $t$ positive-slack edges. Mark them, try every marked count from zero to $t$, and simultaneously track the original red count. The small-count proof applies if the entire zero-slack graph admits a supplied order without interleaving disjoint edges. Use the analogous condition for minimum blue. Thus for linear spread and constant expansion the two order conditions on **tight graphs** suffice, with no bound on $a$ or $n-b$. The tight graphs can contain edges of both colors. A condition on just the union of optimal matchings would require additional justification if the chosen dual has further tight edges. One can also use the insertion criterion at one end and the determinant criterion at the other.

## 4. The converse reduction

The logarithmic strips on general expanders retain an unrestricted sparse-quota problem. The statement below concerns deterministic polynomial-time decision and search. All constants in the promises are fixed and algorithms are allowed to depend on them.

**Equivalence.** The following two assertions imply one another.

1. On arbitrary bipartite inputs with an all-blue perfect matching, every prescribed red count $t=O(\log(2n))$ can be solved in deterministic polynomial time.
2. On bipartite graphs with fixed positive two-sided expansion and linear spread, every prescribed red count can be solved in deterministic polynomial time.

In assertion 1 the input is unrestricted apart from the blue matching and quota. The directional reduction from 1 to instances of type 2 can even use a single fixed positive expansion bound and spread at least half the new order.

**Using 1 to obtain 2.** Apply Section 2. For a remaining quota near $a$, take integral nonnegative slacks and target $t=k-a$. Delete edges of slack greater than $t$. For an edge of slack $w$ substitute a private path of length $2w+1$ with exactly $w$ odd-position edges red, all others blue. An unused path covers its interior by even-position edges, and a used path takes the odd-position edges and covers both old endpoints. These are the only choices by forced alternation. An optimal matching gives an all-blue perfect matching and the new red count equals the original total slack. The new order is polynomial in input length and at least $n$. Interchange colors for the upper strip. Decode the resulting matching.

**Reducing 1 to 2.** Start with a blue perfect matching, index its pairs by old positions, and view edges as directed arcs, rows to column indices. In this model a perfect matching is a permutation, and the blue reference consists of loops. Add a disjoint directed graph on $N$ fresh positions with the following properties.

* Its indegree and outdegree are a common constant $d$, and its directed girth is greater than $t+1$.
* The number of distinct exterior out-neighbors and also exterior in-neighbors of every set $Y$ is at least $\lambda\min(|Y|,N-|Y|)$, for some absolute $\lambda>0$.
* $N>4n(1+d)^{t+2}$, with $N$ polynomial in $n$ for a fixed logarithmic quota bound.

For completeness, take the explicit [Lubotzky–Phillips–Sarnak graphs](https://doi.org/10.1007/BF02126799) with fixed degree six, so $d=3$. Use the family with auxiliary primes $q\equiv 1\bmod 4$ for which $5$ is a quadratic nonresidue, for example $q\equiv13\bmod20$. The orders are $q(q^2-1)$, the girth is $\Omega(\log q)$, and the second largest adjacency eigenvalue is at most $2\sqrt5$. Choose $q$ above a sufficiently large fixed power of $2n(1+d)^{t+2}$ by scanning that progression and testing primality. The prime number theorem for a fixed progression supplies a prime within twice the starting size for sufficiently large sizes. This is deterministic polynomial time, including explicit generation by the Cayley construction. Orient an Euler tour of the connected even-regular graph. Each vertex has indegree and outdegree three. The girth bound persists. For any cut, the numbers crossing in each direction are equal. Applying the adjacency bound to the indicator of $Y$ minus its mean gives at least $(6-2\sqrt5)|Y|(N-|Y|)/N$ undirected cut edges. Dividing by two and then by the degree gives the required positive constant.

Make all fresh arcs red and add blue loops on the fresh positions. Choose $n$ fresh positions $A$ arbitrarily. Choose another $n$ positions $B$ outside the union of forward balls of radius $t$ of $A$ in the fresh graph. The size bound ensures availability. Add red arcs by a bijection from old positions to $A$ and by a bijection from $B$ to old positions. Return to the bipartite model.

A permutation cycle entirely on fresh positions, other than a loop, costs more than $t$. Every mixed cycle has a visit from $A$ to $B$ inside the fresh graph and also costs more than $t$. Consequently all perfect matchings at cost at most $t$ restrict to old perfect matchings of the same cost, and all such old matchings extend by the blue loops. Meanwhile the fresh regular directed graph has a permutation by Hall's theorem on its bipartite representation. Thus the enlarged instance has minimum zero and maximum at least $N$.

To verify expansion, take $x$ old and $y$ fresh indices with $x+y\le (n+N)/2$. Loops supply their own neighbors. Among exterior neighbors the fresh arcs give at least $\lambda y/2$, since $N\ge 4n$ implies $N-y\ge y/2$. The added bijection gives at least $x-y$ exterior neighbors. The maximum of these bounds is at least a fixed positive multiple of $x+y$, by considering $x\ge2y$ and $x<2y$. The reverse direction uses the other bijection. This proves both expansion requirements and the equivalence.

This last construction uses polynomial size **because the quota is logarithmic**. For arbitrary quotas its growth can be exponential. The equivalence leaves open both assertions. In particular the unrestricted single-permutation reduction discussed in [the earlier permutation work](../AtlasPermutationMatching/README.md) does not guarantee expansion, and the construction above does not preserve the two sparse color classes.

## 5. Sharpness of the logarithmic order

The additive order of magnitude in Sections 1 and 2 cannot be reduced in general, even on bounded-degree examples. Use just the Euler-oriented graphs in Section 4, without old vertices or attachments. Put red on every arc except for one arc $e$, which is blue. Add one blue loop at each position. Regard these as bipartite edges. The directed expansion and the loops give two-sided vertex expansion. The loop matching has count zero, and Hall on the regular directed graph before adding loops gives a matching of count at least $N-1$.

Every different matching contains a nontrivial directed cycle and has cost at least $\operatorname{girth}-1=\Omega(\log N)$. In particular for **any** fixed period $p$, some positive multiple of $p$ of order $\log N$ lies below the first positive cost, even though the residue of zero occurs. Thus excluding only $o(\log N)$ counts at the two ends cannot make the support agree with all globally occurring residues in the middle. Even if the active residues are defined only within the middle, the obstruction persists. Apply Section 2 with its period $p_0$ on a central interval. Since zero occurs globally, this interval contains attainable multiples of $\operatorname{lcm}(p,p_0)$ for large $N$.

For proximity modulo two, the chosen family of undirected graphs is bipartite. Every directed cycle is therefore even, and $e$ lies on such a cycle by the Euler orientation. Switching that cycle from the loop matching produces an odd cost. Every odd-cost matching must differ from the loop matching on at least the girth many rows. This gives the logarithmic lower bound for a fixed group already of order two.

## 6. Uniform random permutations

The expanding case of the permutation model includes a fraction $1-o(1)$ of all permutations. This statement concerns a fixed blue Hamiltonian cycle and uniformly permuted red perfect matching, allowing the two colors to be parallel. For this claim the input distribution is used only to count instances. The algorithm is deterministic.

Index the rows and columns cyclically so row $i$ has blue neighbors $i,i+1$. A nonempty set of $s\le n/2$ rows in $r$ circular runs has $s+r$ blue neighbors. Take $\epsilon=1/100$. A failure of expansion $1+\epsilon$ requires $r\le\epsilon s$ and at most $\epsilon s$ red images outside the set of blue neighbors. Specifying the run boundaries and which side is in the set gives at most
$$
 2\sum_{j\le 2\epsilon s}\binom nj
 \le 2\left(\frac{en}{2\epsilon s}\right)^{2\epsilon s}
$$
candidates, by the binomial tail bound. For each, choose the possible exceptional rows in at most $(e/\epsilon)^{\epsilon s}$ ways. Sampling without replacement, the probability that the rest land inside is at most $((1+\epsilon)s/n)^{(1-\epsilon)s}$. Indeed after each successful placement the remaining favorable fraction can only decrease.

Multiplying the bounds gives at most
$$
  2\left[e^{1/5}(s/n)^{1-3\epsilon}\right]^s
$$
for a failure at this size, since $2\epsilon\log(e/(2\epsilon))+\epsilon\log(e/\epsilon)+(1-\epsilon)\log(1+\epsilon)<1/5$. The sum over $s\le n/2$ tends to zero by a summable geometric majorant and convergence to zero for each fixed $s$. The inverse permutation gives the column bound. This proves the claim. It gives a high-probability input promise, without a worst-case time guarantee for a fallback on exceptional inputs.
