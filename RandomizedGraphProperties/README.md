# A quadratic randomized query lower bound from balanced degree sequences

**Theorem.** Every nonconstant monotone graph property determined by the degree sequence has bounded-error randomized adjacency-query complexity $\Omega(n^2)$, with an absolute constant. This proves the randomized Aanderaa–Karp–Rosenberg bound on that class. Even the promise of degrees differing by at most one suffices.

More precisely, suppose a Boolean function on labelled graphs takes opposite constant values on the empty and complete graphs and, on graphs of any one edge count with degrees differing by at most one, is constant. No information about its values off this promise is needed. The same lower bound holds on the promise, without monotonicity.

The proof uses two hidden matching tests. The transition at odd order from a single low-degree vertex to a single high-degree vertex uses a rectangular matching, since no regular graph of odd degree exists then. For the general randomized conjecture see [Sun and Wang on the general lower bound](https://arxiv.org/abs/2612.06110).

## Hidden matchings

Each of the following distinctions on binary arrays requires $\Omega(r^2)$ entry queries with error at most $1/3$.

1. In an $r$ by $r$ array, an arbitrary permutation matrix versus the same kind of matrix with one 1 erased.
2. In an $r$ by $r+1$ array, an injection matrix (one 1 per row in distinct columns) versus such a matrix with one additional 1 in the unused column.

For the first, choose a uniform random permutation. For the second, use a uniform random permutation of size $r+1$ and hide its last row. Consider a deterministic algorithm querying at most $\delta r^2$ positions with no repetitions, for a sufficiently small absolute $\delta>0$. Under these base distributions reveal only queried entries, keeping the hidden row unavailable. A hit is a queried 1. Remove the row and column of each hit from the residual permutation.

We first bound the expected number of hits. Stop temporarily when $\lfloor r/4\rfloor$ hits have been made. Each query whose row or column already received at least $r/16$ queries can give a hit at most once per such row or column, yielding at most $32\delta r$ such hits. At every other query before stopping, the conditional probability of a hit is at most $2/r$ for large $r$. Indeed, given the transcript the residual permutation is uniform subject to the previously queried zeros. If it contains the queried pair, swap that row's image with another residual row. Of at least $3r/4-1$ choices at most $2r/16$ violate a previous zero, and the resulting permutations with that pair absent have unique inverse swap since the new owner of the queried column is determined. Already removed rows and columns yield no new hit. This proves the bound. The stopped expectation is at most $34\delta r$ and the probability of reaching the stop is at most $170\delta$ for large $r$.

In the square case couple by erasing a uniform 1. Seeing the changed entry requires querying it in the base run. The probability is at most $34\delta+170\delta$ by the stopped estimate and the chance of reaching the stop.

In the rectangular case couple by adding a 1 in a uniform visible row of the hidden column, meaning the column matched to the hidden row. When a column first reaches $\lfloor r/16\rfloor$ queries before stopping, the conditional probability that it is hidden is at most $2/r$. Apply the same swap argument to the hidden row and this column after the query. A removed column cannot be hidden. There are at most $17\delta r$ such crossings for large $r$, so with probability at most $34\delta+170\delta$ the hidden column reaches that load or the stop occurs. Otherwise the uniform added position has probability at most $1/16$ of being queried, since its row is independent of the base run.

Take for instance $\delta=10^{-4}$. In either coupling the probability of different transcripts is less than $1/3$. The same holds on averaging over any shared private randomness, whereas correct classification with error at most $1/3$ on each input forces the output probabilities to differ by at least $1/3$. This proves both tests. Truncating and choosing smaller $\delta$ gives the same order for worst-case expected queries, since a truncation event of probability at most $1/16$ on each side cannot account for the gap.

## Finding a transition

Call a graph balanced if its largest and smallest degrees differ by at most one. A balanced degree multiset at a specified edge count is uniquely determined by the sum of degrees. Such graphs exist at every count. Among graphs with a given count minimize the sum of squared degrees. If two degrees differ by at least two, move an edge from the larger vertex to the smaller one, keeping the other endpoint, possible because of the degree difference. This strictly improves the sum.

Thus there are consecutive counts $j-1,j$ with different answers on balanced graphs. By complementing the inputs if necessary we can arrange $j-1\le\binom n2/2$. It remains to realize this transition with a hidden matching of linear size. We work for sufficiently large $n$ and set $r=\lfloor n/100\rfloor$.

Use cyclic vertex labels modulo $n$. Let the step $g$ be $(n-1)/2$ for odd $n$, $n/2-1$ for $4\mid n$, and $n/2-2$ for $n\equiv2\bmod 4$. In all cases $g$ is coprime to $n$, so the steps give a spanning cycle. We use a regular background of degree $d\le(n-1)/2$ with $nd$ even, consisting of the difference pairs at cyclic distances $1,\ldots,\lfloor d/2\rfloor$ and also the antipodal matching when $d$ is odd. The edges of the step-$g$ cycle are free.

For even $n$ take $d=\lfloor 2(j-1)/n\rfloor$. Starting with the background, add the edges of an alternating matching of the cycle one at a time. Both desired counts are reached and every step is balanced.

For odd $n$ take $d$ the largest even integer at most $2(j-1)/n$. Starting at the vertex zero, write $v_i=ig$ for the cyclic order. Put $a=(n-1)/2$. The first stage adds the matching
$$
            v_1v_2,\ v_3v_4,\ldots,\ v_{2a-1}v_{2a}.
$$
Next add the single edge $v_0v_1$. Finally add the matching
$$
            v_2v_3,\ v_4v_5,\ldots,\ v_{2a}v_0 .
$$
The two matching stages may each use any order. The first leaves just one vertex of degree $d$ among vertices of degree $d+1$. The single edge turns this into one vertex of degree $d+2$ among vertices of degree $d+1$. Every step is balanced, and the interval from the background to the completed cycle includes both required counts.

## Hiding the transition

First suppose the transition occurs within a matching stage of length $a$ (take $a=n/2$ in the even case), at its $h$th addition. We exhibit a submatching of $r$ edges whose two endpoint sets form an entirely unused rectangle before the stage. List the stage in cycle order and take every second edge among its first $2r$ edges. Separate the first endpoints from the second. All cross differences are odd multiples $lg$ with $|l|\le4r+1$. They have cyclic distance greater than $n/4$ and are not antipodal. Indeed $g=n/2-c$ with $c\in\{1/2,1,2\}$ and $0<|lc|< n/4$. Thus the background misses the rectangle. The only step-cycle edges within the rectangle are the chosen pairs, by the gaps between them and coprimality. In particular all earlier stages miss it.

If $h\ge r$, add $h-r$ of the remaining stage edges as fixed edges. In the rectangle use the square hidden matching test, contributing $r-1$ or $r$ edges. These graphs still have the required balanced degrees, since all endpoints of the stage had equal degree before it began. If $h<r$, instead fix any $h-1$ stage edges outside the rectangle. Distinguish the empty rectangle from a single 1 in an arbitrary cell. This also costs $\Omega(r^2)$ by placing the 1 uniformly. Every choice increases two unused degrees, as required.

Finally consider the single middle edge in the odd case. Keep the first matching except for every second edge starting with the first among its first $2r$ edges, and omit the middle edge itself. Use the removed first endpoints as rows and the removed second endpoints together with $v_0$ as columns. The same odd-multiple calculation applies since $v_0$ has an even index. This entire rectangle is free. The rectangular hidden matching test now yields exactly the two degree multisets on either side of the middle addition.

Each graph query uses at most one array query, since outside the selected rectangle all entries are fixed. The lower bound follows.

## A second uniform class, between vertex connectivity and minimum degree

For every $1\le k<n$, any decision accepting all $k$-vertex-connected graphs and rejecting all graphs of minimum degree below $k$ likewise needs $\Omega(n^2)$ randomized adjacency queries, uniformly in $k$. This includes vertex and edge connectivity. Neither symmetry nor monotonicity is required here.

For $k\le n/2$, take an independent set $A$ of size $r=\lfloor n/5\rfloor$ and a clique on all other vertices. Join every vertex of $A$ to the same $k-1$ clique vertices. In the rectangle between $A$ and another $r$ clique vertices insert the square hidden matching test. A missing match gives degree $k-1$. With a full matching each surviving vertex of $A$ retains a clique neighbor after any deletion of fewer than $k$ vertices, so the graph is $k$-vertex-connected.

For $k>n/2$, use a complete multipartite graph with parts of size $n-k$ and possibly one smaller part. After fewer than $k$ deletions at least two parts are still represented, so this graph is $k$-vertex-connected. More than half the vertices have degree $k$, hence at least $nk/4$ edges touch one of them. Removing any one such edge leads to rejection by the degree condition, so placing the deletion uniformly forces $\Omega(n^2)$ queries as before.
