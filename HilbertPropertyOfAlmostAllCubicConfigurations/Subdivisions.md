# Long subdivisions of the complete graph on four vertices in random cubic configurations

We work with the two-coloured incidence graphs of abstract $n_3$ configurations. The two parts have size $n$ each. The graph is simple and cubic with no four-cycles. Use any of the uniform distributions on labelled configurations, unlabelled types preserving the sorts, or types up to duality.

**Theorem.** Fix $0<\gamma<1$. With probability tending to one there are at least $\lfloor n^\gamma\rfloor$ vertex-disjoint induced subdivisions of $K_4$, with no edge between different subdivisions, satisfying the following conditions.

* Two branch vertices have each colour. The two same-colour paths have length $L$, the largest even integer at most $\frac12\log_2 n$, and the other four paths have length $L+1$.
* Every internal vertex has a different exterior neighbour, and these neighbours are independent.
* Deleting any one subdivision together with its exterior neighbours leaves a connected nonempty graph.

In fact replace $K_4$ by any fixed connected simple cubic graph $D$ on $r$ vertices. Designate half its vertices for either colour and use the same path-length rule. The statement holds with this choice in the two-sorted model. The conclusion allowing the two colours to be interchanged holds up to duality.

For each subdivision $T$ obtained here the restriction from the flag space of $G-T$ to the product of projective planes of its exterior neighbours is dominant, with generically surjective differential, with probability tending to one. Here $G$ denotes the full incidence graph. The algebraic argument at the end is independent of the counting argument.

## Counting in the pairing model

Use the bipartite pairing model of *Many induced thetas in almost every cubic configuration*, with its labelled stubs. Denote the prescribed subdivision by $F$. Its branch vertices have degree three and the others degree two. Write $e$ for its edge count and $t=e-r/2$ for its vertex count, both $O_D(\log n)$. Each side has $t/2$ vertices, since the degree sums on the two sides agree and each has $r/2$ branch vertices.

Count vertex injections respecting colours, with distinct stubs assigned to incident edges. Let $Z$ be the number realized by the matching. Its mean is
$$
 \mu=\frac{(n)_{t/2}^2\,6^t}{(3n)_e}
  \sim \frac{2^t}{(3n)^{r/2}}
  \asymp_D n^{r/4},
$$
where $(n)_j$ denotes a falling factorial. Indeed $e=(3r/2)L+O_D(1)$.

Condition on one realized embedding. For an overlapping second embedding let $J$ consist of the common vertices and precisely the common matched stub pairs. No common vertex is isolated in $J$, since two subsets of size at least two among its three stubs overlap and a matched stub has a unique partner. Sum over identifications, meaning isomorphisms between the corresponding subgraphs of the two abstract copies. This includes embeddings with the same image.

For an identification on $v$ vertices and $m$ edges with degrees $s_x$ in $J$, the conditional expected count divided by $\mu$ is bounded by
$$
 (1+O_D(t^2/n))\ n^{-v}(3n)^m
 \prod_{x\in J}\frac{1}{(3)_{s_x}} .
$$
Indeed at most $n^{t-v}$ vertex choices remain. At a shared vertex $s_x$ specified stubs reduce the six injection choices by a factor $(3)_{s_x}$. The matching probability for the remaining pairs is $1/(3n-e)_{e-m}$ if compatible, zero otherwise. Comparing falling factorials proves the estimate.

## Connected overlaps

The main product factors over connected components. For a component with $v'$ vertices and $m'$ edges its contribution is at most
$$
 C_D\, n^{m'-v'} 2^{-m'}.
$$
The number of degree-three vertices is at most $r$, and there are at most $r+2$ leaves by connectedness. Every degree-two vertex has stub denominator six, and $m'-v'$ is bounded in terms of $D$.

For a tree this is $O_D(1/n)$. Otherwise remove pendant trees repeatedly. The core left has minimum degree two. It consists of full subdivided edges, since at an interior vertex both path edges must be present. If the corresponding subgraph of $D$ has $a$ vertices and $b$ edges, then
$$
 m'-v'=b-a,\qquad m'\ge bL.
$$
Thus the contribution is $O_D(n^{b/2-a})$. This is $O_D(1/n)$ since $b\le 3a/2$ for $a\ge4$ and a cyclic simple graph on three vertices has just three edges.

There are only $t^{O_D(1)}$ possibilities for a connected identification. In a connected subgraph the part along each subdivided edge consists of at most two intervals, since an interior interval detached from both ends cannot join the rest. Thus its positions are specified by boundedly many indices. Between two such connected subgraphs the number of isomorphisms is at most polynomial as well. Choose the image of a vertex, then the ordering of its neighbours, and continue outwards. Only at the boundedly many degree-three vertices can new choices arise.

The sum of component bounds is therefore $O_D(t^{C_D}/n)$ for some constant $C_D$. Summing over ordered lists of components by a geometric series gives the same order for nonempty overlaps, even ignoring disjointness restrictions in the upper bound. Disjoint pairs contribute at most $(1+O_D(t^2/n))\mu^2$ to the second moment by the same falling-factorial comparison. Thus
$$
 \operatorname{Var} Z=o(\mu^2),\qquad
 \mathbb E[\#\text{ ordered overlapping pairs}]=O_D(\mu^2 t^{C_D}/n).
$$

## Keeping the required exterior and packing the copies

Given one embedding, expose all remaining stubs of internal vertices to distinct fresh vertices and then the unused stubs there to further distinct fresh vertices. Failure has probability $O_D(t^2/n)$. After success the subdivision is induced and its exterior neighbours are independent. On deleting both sets the remaining pairing has balanced sides and all degrees three except for $O_D(\log n)$ degrees two on each side. The connectivity estimate in *Many induced thetas in almost every cubic configuration* gives failure probability $O_D(n^{-1/3})$. Thus the expected number of bad embeddings is $o(\mu)$. By Markov and the variance bound there are at least $\mu/2$ good embeddings with probability tending to one.

Put $\eta=(1-\gamma)/2$. By Markov, with probability tending to one the number of ordered overlapping pairs, including the diagonal, is at most $\mu^2 n^{-1+\eta}$. Form a graph on the good embeddings with adjacency for overlap. It has an independent set of size at least $n^{1-\eta}/4$. Indeed the expected number of vertices preceding all their neighbours in a random order is $\sum_v 1/(1+\deg v)$, bounded below by the square of the vertex count divided by the ordered overlap count. These embeddings are vertex-disjoint. Greedily discarding also those joined to a chosen one by a single edge costs a further factor of at most $3t+1$. This leaves at least $n^\gamma$ copies for large $n$.

Conditioning on simplicity and absence of four-cycles, and passage to uniform types by the expected-automorphism bound, are justified in *Many induced thetas in almost every cubic configuration*. For types up to duality use the invariant version of the conclusion allowing colour interchange.

## Dominance of the boundary projection

For any retained subdivision $T$, choose a theta $T'$ disjoint from and not adjacent to $T$, satisfying the three boundary conditions of *Independent boundary coordinates for separated thetas*. This can be done simultaneously for every such $T$, allowing reuse of $T'$. Indeed by *Many induced thetas in almost every cubic configuration* there are with high probability $\lfloor n^{1/8}\rfloor$ disjoint candidates and $T$ excludes at most $4t$ of them. The cut condition in that note also holds.

The proof of *Independent boundary coordinates for separated thetas* works unchanged with this $T$. To spell out the graph requirements, $H=G-T$ is a proper induced subgraph so its flag space is nonempty, smooth and rational. The boundary $B$ of neighbours of $T$ is independent and $H-B$ is connected. The cycle $C$ from two of the paths of $T'$ and its exterior neighbours $P$ are disjoint from $T$, and $G-(C\cup P)$ is connected. Hence every component of $H-(C\cup P)$ touches $T$, so the cycle and its leaves vary generically by the same construction order. A nonzero relation among the incidence differentials with $B$ fixed would propagate through $H-B$, forcing the ratio product around $C$ to equal one. Varying one leaf excludes this. This proves dominance.

*Status.* Written proof. The packing exponent is a sufficient bound.

