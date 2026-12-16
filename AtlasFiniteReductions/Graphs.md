# Strong edge coloring through weighted subdivisions

**Scope.** This proves a family of cases of the [Erdős–Nešetřil strong edge coloring conjecture](https://arxiv.org/pdf/1806.07012#page=1), rank 494 in the December 13, 2026 ProofAtlas top 500. For comparison, [Runze Wang](https://arxiv.org/abs/2611.22031v2) gives a general upper bound of $1.6388\Delta^2$ for sufficiently large maximum degree. The result here gives the conjectured parity bound at every degree under a structural hypothesis.

Replace each vertex $v$ of a finite simple graph $H$ by an independent set of arbitrary positive integer size $x_v$. Replace every edge by all edges between the corresponding sets. Write $G$ for this blow-up, $D$ for its maximum degree, and
$$
 k=\lfloor D/2\rfloor,\qquad B=D^2+k^2.
$$
In a strong edge coloring, two edges must receive different colors whenever they meet or another edge joins their endpoints.

**Theorem.** Suppose each block of $H$ is of one of the following forms.

* A graph with a perfect elimination order, meaning each vertex has pairwise adjacent later neighbors.
* A graph obtained from a multigraph by replacing every edge by a path of length at least three, with distinct new internal vertices. A loop becomes a cycle.

Then $G$ has a strong edge coloring with at most $B$ colors. This includes arbitrary unequal blow-ups of cacti and of twice-subdivided graphs with no restriction on the original degrees. For a single subdivision piece with all lengths at least four, even arbitrary lists of $B$ colors per edge suffice.

Here blocks are the maximal 2-connected pieces and the individual bridges. Isolated vertices require no colors.

The bound equals $5D^2/4$ for even $D$ and $(5D^2-2D+1)/4$ for odd $D$. It is tight in the family. In a five-cycle blow-up all edges conflict. Sizes $(k,k,k,k,k)$ attain the even bound and $(k+1,k+1,k,k,k)$ attain the odd bound for $k\ge1$.

## Peeling entire bundles

Each edge $uv$ of $H$ represents a bundle of $x_u x_v$ mutually conflicting edges. Two distinct bundles conflict completely if their base edges meet or an edge of $H$ joins their endpoints. Otherwise they do not conflict. Keep these conflict relations fixed throughout peeling, even when the joining bundle has been removed.

For a set of active bundles, let the load of an active bundle be its size plus the total sizes of all conflicting active bundles. Repeatedly remove any active bundle of load at most $B$. Any strong coloring of what remains extends in reverse removal order, one edge at a time, since each edge then has at most $B-1$ colored conflicts. This argument also works with lists.

Write $N(u)$ for the neighbors in $H$. All bundles touching vertices of $N(u)$ together have size at most
$$
 \sum_{w\in N(u)}x_w\sum_{y\in N(w)} x_y \le D\sum_{w\in N(u)}x_w\le D^2. \tag{1}
$$
For $uv$, all conflicts touch $N(u)$ or $N(v)$. If $v$ has pairwise adjacent neighbors then all conflicts touch $N(u)$, since every neighbor of $v$ other than $u$ belongs to $N(u)$ and every edge at $u$ touches $N(u)$. This peels the bundles of a perfect elimination order. Once all bundles at a vertex are gone it can be deleted, as no joining edge for two remaining bundles uses that vertex.

## A four-edge path cannot survive

Consider a path with consecutive vertices numbered $0,\ldots,t$, internal vertices of degree two, and write $q_i=x_{i-1}x_i$ for bundle $i$. Allow the end vertices to coincide. Work in the final active set, where every load exceeds $B$.

**Propagation.** If bundle $i$ is active and $i+2\le t$, bundle $i+2$ must be active and have size greater than $k^2$. In fact (1) at $i-1$ covers the whole load except possibly bundle $i+2$, since vertex $i$ and the next vertex both have degree two. The reversed assertion holds in the other direction.

Take $t=4$. A surviving parity of indices must have both its bundles active and both sizes above $k^2$. Both parities cannot survive together. Indeed $q_1,q_2>k^2$ imply $x_1>k$ since $x_0+x_2\le D$. Likewise $q_3,q_4>k^2$ imply $x_3>k$, contradicting $x_1+x_3\le D$.

Suppose just the odd parity survives, reversing the path if necessary. The load of bundle 3 is at most
$$
 q_1+q_3+x_4(D-x_3)
 \le x_2 x_3+2(D-x_2)(D-x_3).
$$
Indeed only the two active path bundles and edges at vertex 4 other than bundle 4 can contribute. The inequality uses $x_0,x_4\le D-x_2$ and $x_1\le D-x_3$. Put $r=\sqrt{x_2x_3}>k$. By the arithmetic-geometric mean inequality this bound is at most $r^2+2(D-r)^2$. Its maximum on $[k,D]$ is at an endpoint and is at most $B$, since $2(D-k)^2\le D^2$ for $D\ge2$. This contradiction excludes any active bundle on any such four-edge path. Longer paths are covered by their four-edge segments.

## The three-edge case reduces to bipartite edge coloring

Consider a whole subdivision piece. Only length-three paths can have active bundles. Call their first and last bundles outer. If either outer bundle of a path survives then both do, and
$$
 x_0 x_1>k^2,\quad x_2 x_3>k^2,\quad x_0+x_2\le D,\quad x_1+x_3\le D.
$$
Consequently $x_1=x_2=h$ and $x_0=x_3=D-h$. For instance if $x_1<x_2$ then $x_0 x_1\le x_1(D-1-x_1)\le k^2$. Symmetry excludes the other inequality, and the same estimate excludes slack in either degree bound.

At vertex 0, every incident bundle must now be active and $\sum_{w\in N(0)}x_w=D$. Indeed, omitting even one such bundle reduces the bound (1) on active mass by at least $D-h$, since it removes a contribution of at least $x_0$. Slack in the neighbor sum saves at least $D$. Either saving is enough, because the only possible extra bundle has size
$$
 h(D-h) \le k^2+(D-h)
$$
by $(h-1)(D-h)\le k^2$. This would contradict the survival of bundle 1.

A surviving middle bundle must see an active outer bundle since different middle bundles do not conflict, and one bundle has size at most $D^2$. Thus if anything survives, propagation from one outer bundle through the connected piece forces every path to have length three, with common sizes $D-h$ at original vertices and $h$ at internal vertices. At every original vertex there are precisely $d=D/h$ incidences, counting both ends of a loop, and $d\ge2$.

Form the bipartite incidence multigraph between original vertices and paths, with an edge for each incidence. Its maximum degree is $d$. It admits a proper edge coloring with $d$ labels. To see this, add isolated vertices to equalize the sides and pair unused degree slots across the sides to make it regular. Counting edges from any subset on one side gives Hall's condition, so removing perfect matchings successively gives the labels.

Allocate a disjoint palette of $h(D-h)$ colors to each label and use it bijectively on each outer bundle with that label. Outer bundles can conflict only at a common original vertex or on opposite ends of one path. Give all middle bundles a common fresh palette of $h^2$ colors, used bijectively within each. This colors even the full piece with
$$
 d h(D-h)+h^2=D(D-h)+h^2\le D^2.
$$
If no bundles survive, reverse peeling suffices. This also proves the list assertion for lengths at least four.

## Gluing blocks

In each block, represent each incident edge from outside the block by a fresh pendant neighbor at the same vertex, of size equal to the missing neighbor's size. The maximum degree bound is preserved. Peel these pendant bundles first using (1) at their attachment vertices, then apply the block argument and restore the pendants. The same proof works with $D$ as an upper bound throughout.

Root the block decomposition of each connected component at a block. When attaching a child at $v$, permute its palette to match the already prescribed colors on the entire star at $v$, identifying pendant copies with the corresponding actual bundles edge by edge. This is possible because all edges of that star conflict and thus have distinct colors in both assignments. Use the resulting prescriptions also for the other blocks incident at $v$. For two disjoint base edges joined by a third, the block of the joining edge represents both of them, either directly or by their pendant copies. Incident base edges are covered by their common star. Hence all conflicts are respected, proving the theorem.
