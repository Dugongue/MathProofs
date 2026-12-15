# The exact obstruction size of every binary pair game

A simple graph $G$ specifies which pairs of table variables may be checked together. Each variable takes one of two values. A legal play forbids a list of pairs of values at adjacent vertices, and a table must avoid all prohibitions on all plays. Write $H(G)$ for the largest possible minimum number of actual plays needed to refute a table in a losing game, with zero for an edgeless graph. We allow arbitrary payoffs. The lower bounds use just one hidden integer giving the play index, one participant per vertex and no observed signals.

Let $L$ be the greatest number of vertices of a simple path and $C$ the greatest number of vertices of a simple cycle, using zero when there is no cycle.

**Theorem.** For every finite simple graph containing an edge,
$$
 H(G)=\max\{4,\ L+1,\ 2C\}.
$$
In particular on $n\ge3$ vertices the largest possible value $2n$ occurs exactly for Hamiltonian graphs. The formula applies to the entire graph, including extra edges joining the paths and cycles in the proof.

It suffices to maximize the size of an inclusion-minimal inconsistent family of individual forbidden pairs. In one direction, retain a play witnessing each member of a minimal inconsistent family in the finite union of all prohibitions. In the other direction give each prohibition its own play. This works with linear integer payoffs by excluding a specified integer for the prohibited local assignment.

## 1. Three lower bounds

Forbid all four pairs on one edge. On a path with $L\ge3$ vertices, let each interior variable's two actions point to its two incident path edges, one action each. At a leaf both actions point to its only path edge. Forbid each pair pointing to the same edge. There are $L+1$ such pairs. Some edge must be chosen twice since there are more vertices than edges. Removing any single prohibition, assign its two endpoint bits and direct all other choices toward this edge. This proves minimality.

On a longest cycle prescribe equality along every edge except one, on which the bits must differ. Each edge uses two prohibitions. Removing one prohibition allows the deleted pair on its edge and a consistent extension along the complementary path, whose parity demands exactly the opposite of the removed edge's condition. This gives $2C$ whenever there is a cycle.

## 2. Reducing a contradiction to two loops and a path

For an assertion $x$ that a specified vertex has a specified bit, write $\bar x$ for the opposite assertion. Forbidding the simultaneous assertions $x,y$ is equivalent to the implications $x\to\bar y$ and $y\to\bar x$. Draw both arrows. Every directed path gives a reversed complementary path using the same prohibitions.

A table exists exactly when no directed closed walk visits both $x$ and $\bar x$ for some $x$. Such a walk is plainly impossible in a valid table. Conversely, order the strongly connected components topologically, so arrows weakly increase the order. In the absence of such a walk, opposite assertions have distinct components. Choose the later of each opposite pair to be true. An arrow $x\to y$ with $x$ true and $y$ false would put the components in the impossible order
$$
 \bar x < x\le y<\bar y\le\bar x.
$$

Call an assertion $r$ forced by a simple loop if there is an implication path from $\bar r$ to $r$ in which no underlying variable repeats except at the two ends. Its projection is a simple cycle or an edge traversed twice. Either orientation, with all signs complemented when reversing, forces $r$.

Take an inclusion-minimal inconsistent family. We claim there are assertions $r,s$ each forced by a simple loop and a directed path $P$ from $r$ to $\bar s$, possibly of length zero. Indeed take simple directed paths from $x$ to $\bar x$ and back, simple here meaning no assertion repeats. On the first, stop at the first repeated variable. This gives a prefix $x\to u$ and a simple loop $u\to\bar u$. Similarly the other path gives a prefix $\bar x\to v$ and a simple loop $v\to\bar v$. Reverse and complement the second prefix and join it to the first. This gives the required connection $\bar v\to x\to u$.

Choose a shortest such connection $P$ over all forced endpoints. Let $A$ and $B$ be the two forcing loops, of lengths $a,b$ respectively, and let $p$ be the length of $P$. Together they contradict every table, so their prohibitions comprise the entire minimal family. If $p=0$, the size is at most $a+b\le 2\max(2,C)$, as desired.

Suppose $p>0$. Then $P$ has no repeated variable. A repeated assertion shortens the path directly, and a first repeated variable with opposite signs gives a simple forcing loop whose final assertion can replace the initial endpoint, shortening the connection. Also $P$ meets $A$ only at its start. Otherwise let $z$ be the assertion at its first subsequent visit to a variable of $A$. One of the two orientations of $A$ contains a path $\bar z\to r$. Follow it by the initial segment of $P$ from $r$ to $z$. This forces $z$ by a simple loop and shortens the connection. Reverse and complement $P$ to get the same conclusion for $B$ at the other end. In particular the two root variables are distinct and neither occurs on the other loop.

If the loops have no common variable, traverse all variables of $A$ ending at its root without returning to the initial vertex, follow $P$, and then traverse all variables of $B$ starting at its root without returning. This simple path has $a+p+b-1$ vertices, even when a loop uses a single edge twice. Hence the family has size at most $L+1$.

## 3. Why intersections of the loops are controlled

Suppose now that $A,B$ meet. On their common variables form a graph $J$ whose edges are their common prohibitions, drawn between the corresponding variables. The root variables are absent, so $J$ consists of vertex-disjoint paths, allowing isolated vertices. Each component occupies a contiguous interval in both loops. In particular, common graph edges carrying different prohibitions do not count as edges of $J$. A loop using a single edge twice can share only the nonroot variable.

If $J$ is connected, orient the two loops to traverse the common path in the same direction, reversing and complementing a loop if necessary. The prefix of $A$ up to the common path, the common path itself, the suffix of $B$ and the connection $P$ form an undirected simple cycle. Here and below the projected paths may be traversed in either direction. Exchanging $A$ and $B$ gives another simple cycle. Their total length is $a+b+2p$, bounding the family size by $2C$.

Now let $J$ have $k\ge2$ components. We show that after orienting $B$ appropriately, the components occur in reverse order on the two loops. The proof uses the fact that each individual prohibition is indispensable.

Take assertions $u,v$ in this order along $A$ whose variables belong to different components of $J$. There is a prohibition exclusive to $A$ before $u$, one between $u$ and $v$, and one after $v$. The first and last follow from the private root. The middle one follows from the definition of the components. No edge of $A$ is used by $P$.

Deleting any one of those exclusive prohibitions allows a table by minimality. In that table $s$ is true since $B$ remains intact, so $r$ must be false by $P$. Thus all assertions on $A$ before the deleted arrow are true by propagation from $\bar r$, and all those after it are false by backward propagation from $r$. The three deletions give respectively
$$
 (u,v)=(0,0),\ (1,0),\ (1,1).
$$
All three pairs must obey the implication along $B$ between these two variables. This implication excludes one pair, necessarily $(0,1)$. Hence the two occurrences on $B$ must be $v$ followed by $u$, or $\bar u$ followed by $\bar v$.

It follows that the signs on $B$ relative to $A$ agree for every pair of variables from different components. They therefore agree globally, since variables in the same component can be compared with a variable in another. Reverse and complement $B$ if needed so that the signs match $A$. The components then occur in reverse order, while every common prohibition inside a component is traversed in the same direction. Indeed its reverse implication would complement both signs.

Choose a component with fewest edges, say $h$. The two prefixes ending at its first vertex meet only at that vertex, by the reversed component order. Together with $P$ they form a simple cycle. Likewise the two suffixes starting at its last vertex and $P$ form a simple cycle. These cycles each contain the distinct roots and a common nonroot vertex. Their total length is $a+b-2h+2p$. The family has size at most $a+b+p-|E(J)|$, since every shared prohibition was counted twice. As $|E(J)|\ge2h$, this size is at most the total length of the two simple cycles and hence at most $2C$. This proves the theorem. $\square$

The quantity counted is the smallest number of plays needed for a refutation in the worst losing game. It is unrelated to the number of plays sampled by a particular procedure. Computing the exact extremal size even distinguishes Hamiltonian graphs, although consistency of an individual finite set of prohibitions is characterized simply by the directed components above.
