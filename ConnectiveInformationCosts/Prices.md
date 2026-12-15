# Simultaneous prices for binary contradictions

Consider a finite simple graph $G$ with an edge. A binary table chooses one bit per vertex. A prohibition excludes one bit pair on one edge. For a minimal inconsistent set of prohibitions let $m_e$ count its prohibitions on edge $e$. Can we compare these multiplicities before knowing which prices will be charged?

For an edge $e$ let $\mathbf1_e$ denote its incidence vector, and write $\chi_W$ for the vector of edge traversal counts of a walk $W$. Use the following list $\mathcal D$ of nonnegative vectors.

* $4\mathbf1_e$ for a single edge.
* $2\chi_C$ for a simple cycle.
* $\chi_A+\chi_P+\chi_B$ for two vertex-disjoint rooted loops joined at their roots by a simple path $P$ meeting the loops only at its endpoints. A loop here is either a simple cycle or one edge traversed out and back.

**Price theorem.** Every vector in $\mathcal D$ occurs as the count vector of a minimal inconsistent family. Conversely each minimal inconsistent count vector is bounded coordinatewise by an average of at most four members of $\mathcal D$. In particular the downward closed convex hulls coincide.

**Realizability.** Use the four forbidden pairs on one edge or a cycle of parity constraints with inconsistent total parity for the first two types. For the last type, choose assertions $r,s$ at the roots, one assertion being one prescribed bit at one vertex. Put implications on the two loops in order from $\bar r$ to $r$ and from $\bar s$ to $s$. Use one arbitrary assertion at each other loop vertex. Direct the path as implications from $r$ to $\bar s$ using arbitrary assertions at the internal vertices. Each implication forbids exactly one pair. The two loops force $r,s$, and the path prevents both.

On deleting a path implication, set both roots as forced and choose the path assertions true before the gap and false after it. Each loop can satisfy all its implications when its root is set as forced, by setting all interior assertions true. On deleting a loop implication, set its root opposite to its forced value and all other loop assertions true before the gap and false after it. Set the other root as forced. All path assertions may be taken false when $r$ fails and true when $s$ fails. Thus every prohibition is necessary, including for the two-step loops.

**Domination.** We use the structural reduction in Sections 2 and 3 of *The exact obstruction size of every binary pair game*. In a minimal family, take two simple forcing loops $A,B$ and a shortest connector $P$ from the assertion forced by $A$ to the opposite of the assertion forced by $B$. Every prohibition occurs on these three walks. At positive connector length the projected path is simple and meets the loops only at its endpoints, the two distinct private roots. For positive connector length, on the common vertices of the loops, let $J$ have the common prohibitions as edges. Its components are paths including possible singletons. When there are several components they occur in reverse order along suitably oriented loops, with the same direction inside each common path. This last order property follows from the deletion argument in Section 3 of that result. Write $v=\chi_A+\chi_B+\chi_P$. Then $m\le v$. With a length-zero connector the average of $2\chi_A$ and $2\chi_B$ suffices, since doubling a two-step loop gives $4\mathbf1_e$. With disjoint loops $v$ itself is on the list.

In the intersecting case with a positive connector, if $J$ is connected the two cycles obtained by exchanging the prefixes and suffixes have total traversal vector $v+\chi_P$. This is the average of their two doubled cycle vectors.

If $J$ has at least two components, the reverse-order argument works at every component $D$. Write $\chi_D$ for the edge vector of that common path, zero for a single vertex. The two cycles formed by the prefixes and by the suffixes at $D$ have total traversal vector
$$
 v+\chi_P-2\chi_D .
$$
Average these sums at two distinct components $D,D'$. The resulting average of four doubled cycles is $v+\chi_P-\chi_D-\chi_{D'}$. This dominates $m$ since each prohibition on the two disjoint common paths was counted twice in $v$. This proves the theorem.

**Prices.** For arbitrary nonnegative edge prices $w_e$, the greatest possible minimum price of refuting a losing family, paying once for each retained prohibition, is precisely
$$
 \max_{u\in\mathcal D} \sum_e w_e u_e .
$$
Indeed one can restrict to an inclusion-minimal inconsistent subfamily without increasing cost, and each listed extremizer is already minimal. More generally any coordinatewise nondecreasing convex objective on count vectors has its largest attainable minimum on this same list, by monotonicity and Jensen's inequality. This includes the maximum of several additive prices. A play bundling multiple prohibitions at a discount would require a separate pricing rule.

**A limit of the price theorem.** A nondecreasing concave objective can distinguish these count vectors from the entire list. Take two triangles meeting in exactly one vertex and maximize $\min_e m_e$. Put a forcing loop on each triangle, forcing opposite values at the shared vertex. Deleting any prohibition admits a table by satisfying the intact loop and breaking the other at the gap, just as above. Every edge occurs once. By contrast every vector on the list misses at least one edge. Indeed its support contains at most one cycle or two vertex-disjoint cycles. Thus the best objective value on the list is zero, while an actual minimal family attains one.
