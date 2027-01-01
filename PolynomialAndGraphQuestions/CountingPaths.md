# A direct exponential lower bound for counting simple paths

**Theorem.** In the complete graph on $s,t$ and $n$ other vertices, a monotone arithmetic circuit counting the simple $s$–$t$ paths on bit inputs has size $2^{\Omega(n)}$. This holds both for undirected edge variables and for separate directed arc variables. Nonnegative real constants and arbitrary strictly positive weights on the paths are allowed. Size counts binary additions and multiplications.

This answers [Jukna, Problem 2](https://arxiv.org/pdf/1502.01865#page=19) directly and strengthens the exponent in his Theorem 4. The proof uses only incidences at individual vertices and a counting argument for permutations. The connection with monotone projections of path polynomials is discussed in [Grochow, §5](https://arxiv.org/pdf/1510.08417#page=9).

In fact, consider a circuit on edge sets where addition takes union of families and multiplication forms all pairwise unions of one set from each family. Inputs are single edges, the family consisting of the empty set, or the empty family. Suppose the output contains all Hamiltonian $s$–$t$ paths, and **every** output set gives degree zero or two at each vertex other than $s,t$. The conclusion still holds. No connectedness condition on these other sets is required.

To reduce counting to this statement, expand the arithmetic circuit, discard zero terms and replace each monomial by its set of variables. Every set produced this way has positive coefficient after replacing all positive powers by first powers. The multilinear polynomial agreeing with a given function on the cube is unique by triangular evaluation on subsets. Thus the sets are exactly the supports of the target monomials. For directed paths first perform this step with distinct arcs, then forget orientations. Every resulting set is a simple undirected path, and all Hamiltonian orders occur.

## Expansions and contexts

Prune gates that produce no sets and discard unused gates. An expansion tree chooses one child at a sum and both at a product, making separate choices at different occurrences of a shared gate. At a gate $g$ let $\mathcal A_g$ be the sets it can produce. Let $\mathcal B_g$ consist of the sets produced outside one occurrence of $g$ in an output expansion, taking the union over all possible occurrences and outside choices. These are called contexts. The two families are nonempty and

$$
A\cup B\text{ is an output set for every }A\in\mathcal A_g,\ B\in\mathcal B_g.
\tag{1}
$$

Indeed the hole in any context accepts any expansion of $g$.

At an internal graph vertex $v$ write $A_g(v)$ and $B_g(v)$ for the incident edges that occur somewhere in the respective families. Say a side is large at $v$ if its list has at least three edges. Write $H_g$ for the vertices where the first side is large.

If both sides are large, every choice on either side contains exactly one incident edge. Two edges on one side could be combined with a third from the other, violating the degree bound. Thus at most one is possible on either side, and an empty choice could be combined with a nonempty one to give degree one. Also the lists are disjoint, since using a common edge twice would give degree one. Hence a Hamiltonian path produced through $g$ has one incident edge in each of two prescribed disjoint lists at every such vertex.

## Three rare events

Take a uniformly random ordering of the $n$ internal vertices between $s$ and $t$. We use the following elementary concentration estimate. If a statistic $Z$ of this ordering changes by at most $b$ under a transposition, then

$$
\Pr\{|Z-\mathbb E Z|\ge u\}\le 2\exp\big(-u^2/(2nb^2)\big).
$$

Indeed reveal one position at a time and consider the successive conditional means. Completions for any two choices at a position correspond by swapping their two values, so each increment has absolute value at most $b$ and conditional mean zero. Convexity on $[-b,b]$ bounds its conditional exponential moment at $\theta$ by $\cosh(\theta b)\le\exp(\theta^2b^2/2)$. Iteration and Markov's inequality at $\theta=u/(nb^2)$ give the upper tail, and negation gives the lower tail.

Fix $\eta=1/32$. Each of the following requirements has probability at most $2^{-\Omega(n)}$, uniformly over the specified sets and lists.

1. At least $\eta n$ specified vertices must each use an edge from a specified list of at most six incident edges. Count the vertices complying. Each possible incident edge has probability at most $2/n$, so the expectation is at most twelve. A swap changes at most six vertex neighborhoods.
2. At least $\eta n$ specified vertices must each use one edge from each of two disjoint incident lists. Count the complying vertices. Conditional on a vertex being away from both ends of the internal ordering, its neighbors are two uniform distinct other internal vertices. The success probability then is at most $(n-1)/(2(n-2))$, by maximizing the product of the two list sizes among those neighbors. Allowing the two end positions adds at most $2/n$. Thus the expectation is at most three quarters of the number specified for large $n$. Again a swap affects at most six neighborhoods.
3. For two specified disjoint sets $X,Y$ of at least $n/8$ internal vertices each, all path edges between them must lie in a specified list of at most $2n$ edges. Count the edges between them outside the list. Their expected number is at least $2(|X||Y|-2n)/n$, linear in $n$, whereas the requirement makes it zero. A swap changes at most four adjacencies.

In each case the deviation required is linear, proving the estimates.

## Covering all Hamiltonian paths by few such events

At each gate divide the internal vertices into four classes according to which sides are large. If at least $\eta n$ have neither side large, use event 1 with lists $A_g(v)\cup B_g(v)$. If at least $\eta n$ have both sides large, use event 2 by (1). Either event covers every Hamiltonian path realized through that gate. Otherwise call the gate regular.

At a regular gate with $n/4\le |H_g|\le 3n/4$, let $X$ be the vertices large only on the first side and $Y$ those large only on the second. Both sets have size at least $n/8$. Any edge between them produced through $g$ occurs either on the first side, hence in the short list at its $Y$ endpoint, or on the second side, hence in the short list at its $X$ endpoint. Those short lists together contain at most $2n$ edges. Use event 3.

Finally consider a regular gate with $|H_g|>3n/4$ whose two children $g_1,g_2$ satisfy $|H_{g_i}|<n/4$. At more than $(3/4-1/2-\eta)n$ vertices the first side of $g$ is large, its context is small, and both child lists on the first side are small. At each such vertex all path edges must come from

$$
A_{g_1}(v)\cup A_{g_2}(v)\cup B_g(v),
$$

a list of size at most six, even if $g$ is a sum. This is event 1.

At the output every internal vertex has a large first side for large $n$, by the Hamiltonian paths. At a leaf none does. In any expansion of a Hamiltonian path choose a lowest occurrence with $|H_g|\ge n/4$. If it is a sum, its unused child might also have a large first side. In this case use just the chosen child in the last argument. Indeed when $|H_g|>3n/4$ and $g$ is regular, removing $H_{\rm chosen}$ and the vertices large on both sides still leaves more than $\eta n$ vertices, and the chosen child and the context supply at most four possible edges there. Allow one event for each choice of a sum child. For a product both children occur, so the preceding argument applies unchanged.

Thus a constant number of events per gate covers all Hamiltonian orders. Each event has probability $2^{-\Omega(n)}$, proving the size lower bound by the union bound. In fact a circuit of size $S$ obeying the degree condition can cover at most an $O(S)2^{-\Omega(n)}$ fraction of the Hamiltonian orders when the root has large first side everywhere. Without that assumption, a root with fewer than $n/4$ large vertices is already covered by event 1 using its empty context, and otherwise the same lowest-occurrence proof applies.

The exponential scale is attainable. For each subset of internal vertices and prescribed last vertex, sum the path weights with exactly that visited set, starting with the empty path at $s$. Deleting the last edge partitions these paths by the previous vertex. This recurrence for unit weights costs $O(n^2 2^n)$ arithmetic operations including the final edges into $t$.
