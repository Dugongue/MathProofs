# Planar bounded-degree realization by one Boolean operation

Use the pair of local tests of [Operation.md](Operation.md). Count the two tests on one designated ordered triple as a pair. The primal graph has one vertex per site and joins any two sites in a common triple.

**Theorem.** The realization theorem of [Operation.md](Operation.md) holds with planar primal graph, at most five pairs per site and maximum primal degree at most ten. For either comparison convention existence of rules remains complete for the existential theory of the reals under these restrictions.

The geometric assertion includes the entire space of solutions of a rational polynomial system in a compact box, with weak inequalities allowed. Its metric is preserved up to bi-Lipschitz equivalence once rules differing at ties are identified. We give the details of planarization, since mere preservation of satisfiability would leave the uniqueness of auxiliary thresholds open.

## Planar pieces

Write a triple equation as $(1-ab)z=1/2$. When drawing an incidence diagram, draw one trivalent node per *pair*, with its three arms going to the three site vertices. A planar such diagram gives a planar primal graph. Replace the node and its arms by a triangle with sides following the two sides of each arm, meeting at the corresponding site. Parallel edges can be suppressed. A piece attached at a single site can also be drawn directly in the primal graph.

In the constant construction with variables $x,y,h,b,c$ in [Operation.md](Operation.md) the primal graph is a complete graph on $x,h,b,c$ with $y$ joined to $x,h$. It is planar with $x$ on the exterior. Its counts at $x,h,y,b,c$ are respectively $4,5,2,2,2$. Draw a separate copy at every need for the unit $x$, with just one additional pair using it. Obtain an ordinary half $v$ using $(1-xv)y=1/2$ with *two independent* unit devices for $x,y$. These attachments fit in arbitrarily small sectors. They add no connections between distinct ordinary sites.

After ignoring these private constant leaves, the multiplication piece $u=ab$ has one triple on $a,b,z$ and one on $u,1,z$. Thus it can be drawn as a tree with the three ports on the boundary. Equality and complementation each have two ports and the same tree property. In each case an individual port is used in just one internal pair. Reflections and rotations permit any cyclic order of up to three ports.

For $x+y=s$ use the following pieces, with primes denoting complements.

$$
y=x'q,\qquad b=x'/2,\qquad d=s'/2,\qquad d=bq'.
$$

The incidence diagram, with the preceding pieces treated as nodes, contains a cycle through the following vertices in order.

$$
x',\quad (y=x'q),\quad q,\quad (q'=1-q),\quad q',
\quad(d=bq'),\quad b,\quad (b=x'/2),\quad x'.
$$

Attach the path to $x$ from $x'$, the edge to $y$ from its multiplication node, and the path through $d,s'$ to $s$ from the multiplication node defining $d=bq'$, all outside the cycle. Expanding the nodes now gives a disk with the three ports on its boundary. All ordinary internal sites have at most three pairs, including $x'$ which is used in three pieces. Bound constraints $l=xv,\ x=uw$ use private factors $v,w$ and private constants $l,u$. They fit at a single port with two incident pairs. A port for such a bound will use just one external connection. Dyadic constants can always be generated privately by trees of products and sums, duplicating leaves as needed.

## Drawing the connections

Arrange that all quantities to be transmitted lie in $(0,1/8]$. For compact polynomial sets use $x=(1+X)/16$ with $X\in[0,1]$ as in the realization theorem. Scale each positive and negative coefficient sum below $1/32$ and add $1/32$ to both sides. Products, positive partial sums and the resulting expressions then obey this size bound. Larger values used inside local devices, including those used to generate small dyadics, need no transmission. For complexity use [ETR-INV](https://arxiv.org/pdf/1704.06969#page=7) on $[1/2,2]$ with $x=X/16$. The bounds become $1/32\le x\le1/8$ and the equations become $x=1/16$, $x+y=z$, $xy=1/256$.

Give every occurrence at a port a separate site. Link all uses of the same scalar by equalities, for example by creating a path of distinct sites carrying that scalar and attaching one port by an equality to each path site. Thus each port needs only one outside edge and each path vertex at most three. This also handles repeated inputs in an equation. The resulting disks and junctions can be drawn disjointly, initially permitting transverse crossings only among the connecting edges. A drawing with quadratically many crossings suffices. Place the disk centers and junctions in generic position, draw straight edges, then take the disks sufficiently small and match their ports to the incident orders. Parallel edges, if needed, run in adjacent narrow strips. Each crossing can be isolated in a small disk with four distinct boundary sites.

Transmit $x,y$ through such a crossing with boundary order $x,y,x_{\rm out},y_{\rm out}$ by the three equations

$$
x+y=s,\qquad x_{\rm out}+y=s,\qquad x+y_{\rm out}=s.
$$

Place $s$ centrally and the three addition pieces around it in the displayed order. Place $y$ between the first and second pieces, and $x$ between the third and first. The second and third pieces have the respective output ports facing outward. This is planar in the prescribed order. Each input port has two internal uses and one outside edge, each output port one internal use and one outside edge. The central site has three uses. Put an equality piece on every remaining segment of each original connecting edge.

## Exactness

Every assignment to the triple equations satisfies the multiplication and complement identities by elimination. The addition identity follows from $x'(1-q)=s'$ and $x'q=y$, even without assuming the small input range beforehand. Thus any solution of the drawing transmits the original numbers unchanged across every crossing. It satisfies the original constraints, including the bounds that ensure the intended range. Conversely the new sum at a crossing lies in $(0,1/4]$ on every original solution. All the additions therefore satisfy the strict size restriction of the original construction. Each inserted site is uniquely determined by rational formulas with nonzero denominators on the solution set.

The same positive-factor and constant arguments in [Operation.md](Operation.md) force all rules to be thresholds, and its supported tie choices realize every solution. The additional coordinates are Lipschitz on the compact solution set by their rational formulas, and the original affine decoding still works. No site uses more than five pairs, giving degree at most ten. The construction has polynomial size on ETR-INV and membership follows from [Endpoint.md](Endpoint.md), since the alphabet and arity are fixed.
