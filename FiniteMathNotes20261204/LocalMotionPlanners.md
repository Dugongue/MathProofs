# Local and monoidal motion planning on finite circles

Write $C_n$ for the face poset of the cycle with vertices $v_i$ and edges $e_i=[v_i,v_{i+1}]$, with indices modulo $n$. Use the topology of downsets and assume $n\geq3$. Regard a downset $U\subseteq C_n\times C_n$ as a subcomplex of the $n\times n$ square torus. Its vertex graph joins two distinct vertices whenever they belong to a common cell of $U$. This includes opposite vertices of each square of $U$. For an oriented graph edge $p\to q$, let $d_x(p,q)$ and $d_y(p,q)$ be the unique representatives in $\{-1,0,1\}$ of the coordinate differences modulo $n$. The sums of these differences around a closed walk, divided by $n$, are the two winding numbers.

**Theorem.** An open set $U\subseteq C_n\times C_n$ admits a continuous local motion planner if and only if:

1. Every closed walk in its vertex graph has equal winding numbers in the two coordinates.
2. For every $d\neq 0$ in $\mathbb Z/n$, at least one of the squares $e_i\times e_{i+d}$ is absent from $U$.

If $U$ contains the full diagonal of $C_n\times C_n$, every motion planner on $U$ assigns the constant path to every diagonal point.

The winding test requires only a graph traversal. On each component, propagate the integer difference $D(q)=D(p)+d_y(p,q)-d_x(p,q)$ along a spanning tree and check the same identity on the other edges. For the second test, keep a dictionary on the offsets that occur and reject if a nonzero offset occurs $n$ times. Given the graph and the list of squares explicitly, the two tests take linear time with direct indexing or expected linear time with hashing and sparse dictionaries.

## Necessity

A motion planner on $U$ is equivalent to a homotopy from the first coordinate projection to the second. The correspondence evaluates a path at time $t$ in one direction and uses the compact-open topology to take the adjoint in the other direction.

For any order map $F:U\to C_n$, assign each vertex $p$ of $U$ a target vertex of the cell $F(p)$. For adjacent vertices $p,q$ choose the signed difference of their target indices in $\{-1,0,1\}$. Such a difference exists because both target vertices lie in the image of the common cell. The sum of the signed differences around any fixed closed walk is independent of the choices, and invariant under replacing $F$ by any comparable order map. To see both assertions, take $F\leq G$, allowing $F=G$, and compare chosen target vertices for $F$ and $G$. At each $p$ let $\delta(p)$ be the signed difference of the chosen target for $G$ from that for $F$, with the sign positive for incrementing the index. All four chosen target vertices at $p,q$ lie in the same target cell, namely $G(Q)$ for a common cell $Q$. They therefore have integer representatives in a common interval of length at most one. The change in the signed difference along $p\to q$ is $\delta(q)-\delta(p)$, which sums to zero on a closed walk.

For a continuous homotopy $H$, write $H_t$ for its time slices. At any time $t$, the inequality $H_s\leq H_t$ holds pointwise for all $s$ sufficiently close to $t$. Indeed, for each point of the finite domain use continuity in time and the principal downset of its image at time $t$, then intersect these finitely many time neighborhoods. The signed sum for any fixed walk is consequently locally constant in time. Applying this to the projections proves condition 1.

If every square $e_i\times e_{i+d}$ belongs to $U$, then $U$ contains the graph of the rotation of $C_n$ by $d$. On this graph a homotopy of the projections would give a homotopy from the identity to this rotation. Every order map pointwise below the identity fixes the vertices and then fixes each edge. Every order map pointwise above the identity fixes the edges and then fixes each vertex, the only common lower bound of its two incident edges. The preceding time-neighborhood observation implies that the set of times at which a homotopy equals the identity is both open and closed. Any map homotopic to the identity is therefore the identity itself, giving condition 2. Restricting a planner to a full diagonal starts such a homotopy at the identity, so every diagonal point stays fixed.

## Sufficiency

Choose an integer potential $D$ on vertices by the propagation rule above, starting at each component with $D$ congruent to the difference of the $y$ and $x$ indices modulo $n$. Condition 1 makes the propagation path-independent. If all the squares $e_i\times e_i$ are present, their successive diagonal vertices form a single connected cycle and $D$ is constant along it. Normalize that component to make the constant zero, which is possible because it is a multiple of $n$.

Use a graph above the vertex graph in which a lifted vertex is a pair $(p,x)$ with $x$ an integer representative of the first coordinate of $p$. An edge step $p\to q$ lifts to a step from $(p,x)$ to $(q,x+d_x(p,q))$. On this graph set $X(p,x)=x$ and $Y(p,x)=x+D(p)$. On an edge their increments are $d_x$ and $d_y$. Translation $x\mapsto x+n$ raises both heights by $n$, and each point of the original graph corresponds to one translation orbit.

An admissible height changes by at most one along each lifted edge and increases by $n$ under translation by $n$. It defines an order map on $U$. To see this, lift the corners of any cell coherently from a chosen corner. The signed coordinate increments on that cell agree with the actual increments of its unit square, edge, or vertex in the integer grid, so all pairs of corners belong to the appropriate lifted edges. Their heights form an interval consisting of one integer or two consecutive integers. Send the cell to the target vertex or edge with those indices, reduced modulo $n$. A different starting lift shifts all heights by a multiple of $n$, so the map is well defined. On a face the height interval can only shrink, and therefore the map is order-preserving. The maps for $X$ and $Y$ are the coordinate projections.

Let $M=\max(X,Y)$, an admissible height. Starting at either $X$ or $Y$, raise one vertex orbit by one whenever it still lies below $M$ and has no lower neighbor. A raise preserves admissibility, since every neighbor differs by at most one and no graph edge has both endpoints in the same orbit. Suppose every pending orbit had a lower neighbor. From a pending vertex $v$ follow a neighbor $u$ of height $h(u)=h(v)-1$. It is pending since $M(u)\geq M(v)-1\geq h(v)>h(u)$. Continue and stop when an orbit repeats. If the repeated segment has $L>0$ steps, its starting and ending lifts differ by a translation of $-L$, since the height falls by one at every step. The $X$ and $Y$ displacements on the segment are both $-L$, because the endpoints represent the same vertex and have the same $D$. Their increments are at least $-1$, so every step has increments $(-1,-1)$. Each step traverses opposite corners of a square of $U$. These squares lie on one constant-offset diagonal, and $L$ is a positive multiple of $n$, so every square on that diagonal belongs to $U$. By condition 2 it must be the zero-offset diagonal, where the normalization gives $X=Y=M$. These orbits cannot be pending, a contradiction.

Each raise decreases the finite sum of the deficits from $M$ by one. When one vertex orbit is raised, the old and new heights of all corners of each cell together still lie in an interval of length at most one. Assigning the corresponding target cells gives an order map pointwise above both maps before and after the raise. Comparable order maps $A\leq B$ into a downset topology are homotopic by using $A$ at times $t<1$ and $B$ at $t=1$. Continuity follows because the preimage of a downset $W$ is

$$(A^{-1}(W)\times[0,1))\;\cup\;(B^{-1}(W)\times[0,1]).$$

Concatenate these steps from $X$ to $M$ and reverse the steps from $Y$ to $M$. This gives the required homotopy.

## An application to diagonal-preserving motion planning

The monoidal topological complexity of a space counts the least number of open planning domains when each domain must contain the full diagonal and each rule must assign the constant path to every diagonal point. This uses the covering requirement of Iwase and Sakai. Give $C_2$ two vertices and two different edges with those same endpoints. [Iwase and Sakai, Definition 1.3](https://doi.org/10.1016/j.topol.2009.04.056)

In this unnormalized convention,

$$
\mathrm{TC}^M(C_n)=
\begin{cases}
\infty & n=2,3,4,\\
3 & n=5,6,\\
2 & n\geq7.
\end{cases}
$$

### Lower bounds

For the lower bounds, work in the square grid in the plane. For each integer $r$, let $D_r$ consist of all squares at offset $rn$ and their faces, where *offset* of a square means the lower left corner's $y$ coordinate minus its $x$ coordinate. If a planning domain contains the diagonal, its periodic lift contains every $D_r$. A vertex path in the lifted domain from $D_0$ to $D_1$ is impossible. Extend the path at its ends inside $D_0$ and $D_1$ to points with $y-x=0$ and $y-x=n$ respectively. Project to the torus and return to the starting point along the diagonal. The winding numbers of this closed walk differ by one, contradicting condition 1.

For $n=2$, consider the off-diagonal square $(e_0,e_1)$. It lies above both $(v_0,v_0)$ and $(v_1,v_1)$. A diagonal-preserving homotopy between the projections would send the square at each time to a common upper bound of $v_0,v_1$. These upper bounds form the discrete subspace $\{e_0,e_1\}$, so the homotopy cannot change its value from $e_0$ to $e_1$.

For $n=3$ any square of offset $1$ meets both $D_0$ and $D_1$. Its lower right corner lies on $y-x=0$ and its upper left corner has $y-x=2$ and lies in $D_1$. For $n=4$ any square of offset $2$ also meets both. Its lower right corner has $y-x=1$ and lies in $D_0$, and its upper left corner has $y-x=3$ and lies in $D_1$. In each case there is therefore a square that no planning domain containing the diagonal can contain.

For $n=5$, an offset-$2$ square meets $D_0$ at its lower right corner. An offset-$3$ square meets $D_1$ at its upper left corner. Let $A_i$ be the offset-$2$ square in column $i$, and let $B_i$ be the offset-$3$ square in column $i$, with subscripts modulo $5$. The square $A_i$ shares a grid edge with each of $B_i$ and $B_{i-1}$ between the lifted diagonal strips $D_0$ and $D_1$. Neither pair may belong to a single domain containing the diagonal. If two domains covered the torus, give each $A_i$ and each $B_i$ the color of a domain containing it. The forced inequalities of colors make $A_i$ and $A_{i+1}$ the same color because both have color different from $B_i$. Thus all the $A_i$ belong to one domain, contradicting condition 2.

For $n=6$, write $L_i,M_i,R_i$ for the squares in column $i$ at offsets $2,3,4$ respectively. The squares $L_i$ and $R_{i-1}$ touch, with $L_i$ meeting $D_0$ and $R_{i-1}$ meeting $D_1$. In any assignment of these squares to two domains, the colors of $L_i$ and $R_{i-1}$ must therefore differ. Now $M_i$ touches $L_i,L_{i+1},R_i,R_{i-1}$. If the colors of $L_i$ and $L_{i+1}$ differ, each color also occurs on one of $R_i,R_{i-1}$. Either choice of color for $M_i$ would join $D_0$ to $D_1$. Thus the colors of all the $L_i$ coincide, which again contradicts condition 2.

For $n\geq 7$, the entire product cannot be a single planning domain because it contains complete nonzero offset diagonals.

### Three domains for $n=5,6$

Include all offset-$0$ squares in each domain and set $m=\lfloor n/2\rfloor$. Take the downset generated by those squares and by the additional squares in the table.

| Domain | Additional square offsets and columns |
| --- | --- |
| First | Offsets $1$ through $m$ in every column except column $0$ |
| Second | Offsets $m+1$ through $n-1$ in every column except column $2$ |
| Third | Offsets $1$ through $m$ in column $0$, and offsets $m+1$ through $n-1$ in column $2$ |

Each domain satisfies condition 2. To check the winding condition, lift the included squares using actual integer offsets $d$ for residues $0\leq d\leq m$ and $d-n$ for $m<d<n$. In the first domain the lifted vertices have $y-x$ in $[-1,m+1]$, and in the second they have $y-x$ in $[m-n,1]$. Both intervals have length less than $n$ for $n=5,6$. Neither lifted domain meets its nonzero vertical translates by multiples of $n$. In the third domain each group of exceptions lies in the corresponding interval from the first two domains, so it cannot intersect its own nonzero translates or the nonzero translates of $D_0$. The two groups of exceptional squares cannot meet one another or any translate of one another because their closed column ranges $[0,1]$ and $[2,3]$ are disjoint modulo $n$. Thus the third domain also avoids all intersections with its nonzero vertical translates.

These lifts are invariant under $(n,n)$ translation. Each vertex walk in a projected domain therefore lifts from a chosen representative, with endpoint in the same lift. If the walk is closed, the endpoint must differ from the starting point by $(nk,nk)$ for some integer $k$, since the lifts avoid their nonzero vertical translates. This proves condition 1. The theorem gives a constant-on-the-diagonal planner on each domain.

### Two domains for $n\geq 7$

Include all offset-$0$ squares in both domains. For $n=7$, assign the other squares using the table. The symbols $R,r$ denote the first domain, and $B,b$ the second. Uppercase means to lift the square at actual integer offset $d$. Lowercase means to lift it at offset $d-n$.

| Column | $d=1$ | $2$ | $3$ | $4$ | $5$ | $6$ |
| --- | --- | --- | --- | --- | --- | --- |
| $0$ | R | R | B | B | r | r |
| $1$ | R | R | B | r | r | r |
| $2$ | R | B | r | r | r | r |
| $3$ | B | B | r | r | r | r |
| $4$ | B | B | r | r | b | b |
| $5$ | B | B | r | r | r | r |
| $6$ | B | B | B | B | r | r |

For $n>7$, replace column $0$ by $n-6$ consecutive copies and replace offset $1$ by $n-6$ consecutive copies. Renumber the columns as $0,\ldots,n-1$ and the nonzero offsets as $1,\ldots,n-1$. In both domains take the downsets generated by the indicated squares. Each nonzero offset has both colors in the base table, and repetition preserves this property, so condition 2 holds.

To check the chosen lifts, consider horizontally equal or consecutive grid columns. In a single column, two squares can touch only if the signed difference of offsets modulo $n$ is $-1$, $0$, or $1$. From a column to its successor, the allowable differences are $-2$, $-1$, and $0$, because the first coordinate increases by one and the second coordinate differs by at most one. For each color in the table, all uppercase offsets are smaller than every lowercase offset of that color. The smallest opposite-case gap within a column, comparing the positive table indices, is at least $2$. From any column to its successor, a lowercase offset exceeds any same-color uppercase offset in the next column by at least $3$ whenever both are present. The latter check also holds for a column of type $0$ followed by another of type $0$. Repeating offset $1$ preserves these gaps, since it replaces a level used only by uppercase symbols. Thus any two touching nonzero squares of the same color whose offset difference stays within the unwrapped range $1,\ldots,n-1$ have the same case, and the chosen lifts touch with the correct integer difference.

Contact across the wrap in the offset index can only involve the first two and last two offsets. The first two are uppercase and the last two are lowercase for both the base and expanded tables. The actual offsets chosen for a pair touching across the wrap therefore also have the required integer difference. The same observation checks contact with an offset-$0$ square, lifted at actual offset $0$. It follows that whenever any two projected squares in one domain touch, their chosen lifts in neighboring grid columns implement the same contact. Consequently the lifted domains, which are invariant under $(n,n)$ translation, avoid their nonzero vertical translates. As with the three-domain cover, closed walks then satisfy condition 1. The criterion completes the upper bound.

## The antipodal cover

Example 2.1 of Kandola's paper suggests using the complement of the upward closure of the antipodal pairs and the downward closure of that upward closure. Realize $C_n$ by placing the vertex samples at the even integers modulo $2n$ and the edge-midpoint samples at the odd integers, so the antipodal map on samples is addition of $n$. Write $D$ for the upward closure of its graph. For $n\geq5$, the complement of $D$ contains every square $e_i\times e_{i+1}$. Indeed, the samples below $e_i$ are its midpoint and the two adjacent samples, so the difference between a sample below $e_{i+1}$ and one below $e_i$ ranges from $0$ to $4$. Such a difference cannot equal $n$ modulo $2n$. In the other domain, $D$ itself contains every square $e_i\times e_{i+d}$ with $d=\lfloor n/2\rfloor$. If $n$ is even, the midpoint pair exhibits the antipodal pair below the square. If $n$ is odd, the midpoint of $e_i$ and the right endpoint of $e_{i+d}$ do so. Both domains contain a complete nonzero offset diagonal, so each fails the criterion in this realization of the antipodal cover. [Kandola, Example 2.1](https://arxiv.org/abs/1812.07604)

## Comparison with prior work

Yoshise computed the ordinary topological complexity of all Khalimsky circles. In the unnormalized convention it is $4$, $3$, and $2$ for $n=2$, $n=3,4$, and $n\geq5$, respectively. His upper bound for $n\geq5$ uses two chosen domains that retract to longer Khalimsky circles. The criterion here tests any given open domain directly from its squares and vertex graph. The argument uses winding and immovable cycles, which also occur in graph homomorphism reconfiguration. [Yoshise](https://doi.org/10.2206/kyushujm.79.93) · [Wrochna](https://doi.org/10.4230/LIPIcs.STACS.2015.730)

The monoidal and ordinary complexities are unequal on the finite $T_0$ spaces $C_2,\ldots,C_6$. The Iwase–Sakai conjecture on equality concerns geometric realizations of locally finite simplicial complexes. [Conjecture 2.27 in *Monoidal and symmetrized parametrized topological complexity*](https://arxiv.org/abs/2608.08737)
