# Prescribing fixed points on a finite median graph

A nonexpansive map of a graph sends adjacent vertices to equal or adjacent vertices. On the Boolean cube the fixed sets of these maps are exactly the majority-closed sets. What changes if the ambient graph itself imposes logical constraints? And how many maps does one need?

Here are three answers for every finite median graph and every **nonempty** prescribed set. One map requires cubes. An arbitrary family requires only two internally disjoint paths in each of the relevant intervals. In that case two **retractions** always suffice. For one map the fixed set also forces a specific recurrent subgraph and determines the sharp minimum number of fixed points of **every** iterate at once.

The background on Boolean networks is [Feder's fixed point approach](https://doi.org/10.1016/0022-0000(92)90048-N) and his [work on several maps](https://doi.org/10.1137/S0895480103427734). For the classical cube results and the retraction theorem see [Gregor, Lecture 6](https://ktiml.mff.cuni.cz/~gregor/hypercube/hypercubes_lec6.pdf) and [Lecture 7](https://ktiml.mff.cuni.cz/~gregor/hypercube/hypercubes_lec7.pdf). We study realization inside a prescribed ambient graph.

## Statements

A graph is median if every triple has a unique vertex on shortest paths between each of the three pairs. Write $[a,b]$ for the interval of vertices on shortest paths from $a$ to $b$. In a subset $S$ call $a,b$ neighbors in $S$ if they are distinct and $[a,b]\cap S=\{a,b\}$. Their ambient distance may exceed one.

**Theorem 1.** A nonempty subset $S$ of a finite median graph $G$ is the fixed set of one nonexpansive self-map exactly when it is closed under medians and every interval between neighbors in $S$ is a cube.

**Theorem 2.** A nonempty $S$ is the common fixed set of a family of nonexpansive self-maps exactly when it is closed under medians and no interval between neighbors in $S$ has an internal vertex common to all shortest paths between its ends. Whenever this holds, $S$ is the intersection of the images of two nonexpansive retractions of $G$.

For example, take a three-vertex path times an edge and prescribe its opposite corners. The two boundary paths show that two retractions suffice. A single map cannot work since this six-vertex interval is not a cube.

**Theorem 3.** Suppose Theorem 1 applies. Let $H$ be the median closure of the union of all neighbor intervals and $S$. Every realizing map acts on $H$ by cyclically permuting the coordinate directions of each neighbor interval, one full cycle per parallel class of intervals as described below. In particular every point of $H$ is periodic. There exists a realizing map with image exactly $H$. For every $k\ge1$ the sharp minimum of $|\operatorname{Fix}(f^k)|$ is the number of points in $H$ invariant under the $k$th power of these cycles, independent of their cyclic orders. One map attains all minima. The least possible order of the permutation on the periodic points is the least common multiple of the distances between neighbors in $S$, with empty least common multiple one.

## Coordinate description

Use the classical isometric embedding of $G$ into a binary cube, omitting constant coordinates. The median is bitwise majority. We use Bandelt's retraction theorem in the form that every connected majority-closed subset of the cube is the image of a nonexpansive retraction of the cube. Such a retraction can be restricted to any intermediate subgraph with the inherited metric.

Flip coordinates so that some member of $S$ is zero. A majority-closed set is determined by its projections to one or two coordinates. Indeed, to match a prescribed pattern on $m\ge3$ coordinates take the majority of three witnesses, each matching all but one of three different positions, by induction. Thus, in the presence of zero, the only constraints needed are constant zeros, implications and prohibitions on simultaneous ones.

Discard coordinates constant on $S$ for now, keeping them zero in all constructions. Group the others into blocks by equality of their columns on $S$. On blocks write $A\preceq B$ if setting $B$ to one forces $A$ to one. This is a partial order. Call blocks conflicting if they never both take value one. Members of $S$ are precisely the downward closed sets of blocks containing no conflicting pair. Every principal ideal occurs, by taking a witness with the top block active and dropping the other blocks outside the ideal.

The neighbors in $S$ differ on exactly one block. Indeed the intersection of two ideals is a member between them, and in a strict inclusion one may add a minimal missing block. Each block occurs as such a difference by removing the top from its principal ideal.

For neighbors differing on $A$, the ambient interval is obtained by allowing the bits of $A$ to vary subject only to their internal implications in $G$. To see this, every pattern involving one outside bit and one inside bit is already witnessed at an endpoint for the chosen outside values. Both the full and the empty patterns on $A$ occur. The internal implications in $G$ give a partial order $P_A$ since no distinct coordinates can be identical on a connected graph where both vary. The interval is therefore the lattice of ideals of $P_A$. Its shortest paths between the endpoints correspond to linear extensions. It is a cube precisely when $P_A$ is an antichain, since otherwise some patterns are missing.

## Two retractions

Fixed sets are median closed since a nonexpansive map fixing two points preserves their interval and the distance to each end on that interval. It therefore fixes the unique median of three fixed points. A common internal vertex of all shortest paths must also be fixed since it is alone at its distance level in the interval. This gives necessity in Theorem 2.

For sufficiency choose, in each ideal lattice of size greater than two, two shortest paths with disjoint interiors. They exist by the directed vertex form of Menger's theorem, orienting edges by increasing cardinality. Use the same edge twice for a singleton block. This gives two linear extensions for every $P_A$.

In each of two constructions replace every block by the chain specified by its chosen extension, retaining all implications and conflicts between distinct blocks on **every** pair of their bits. In particular a nonempty upper block requires all lower blocks to be full. The resulting set is contained in $G$ by the projection description. Indeed between distinct blocks every pair constraint of $G$ holds on $S$, and within blocks the chains respect $P_A$. It is majority closed by the stated constraints and connected by successive deletion of maximal active bits. Hence it is a retract. In both sets at once each block must be full or empty, by disjointness of the path interiors. This proves Theorem 2.

## A single map and its powers

On an interval with both ends fixed, a realizing map preserves cardinality of ideals and therefore preserves inclusion. Indeed for nested ideals the distance equals the difference of their sizes, and any two ideals of those sizes at most that far apart are nested in the same direction.

The map takes singleton ideals to singleton ideals. Take a cycle of this finite function on the minimal elements. Their union is an ideal and its image contains every element of that cycle by monotonicity. By cardinality the union is fixed. When the endpoints are neighbors in the fixed set, this forces the union to be the entire block. Thus the order is an antichain, and the action on singletons is one cycle. Inclusion and cardinality now determine the action on all subsets. This proves the remaining necessity in Theorem 1.

Under the cube condition, expand the blocks as in the two-retraction construction but allow **all** subsets inside each block. Again the result is a connected majority-closed subset of $G$. It is precisely $H$. Indeed it contains the neighbor intervals, and every permitted pair pattern across blocks occurs already on $S$, while all patterns inside a block occur on a neighbor interval. Apply the projection characterization to the median closure.

Choose one full cycle in each block and act by their product on $H$. These permutations preserve all constraints and define an isometry whose fixed points are exactly $S$. Compose with a retraction onto $H$ to obtain the desired map on $G$.

Finally, for any realizing map, all the neighbor intervals are periodic pointwise by the cycle argument. The median of three periodic points is periodic by taking a common power. The map preserves their median since it is an isometry on periodic points, as is seen by iterating to a common return time. For each block choose just the interval below its principal ideal. These intervals together with $S$ already generate $H$ under medians by the same projection argument. On these generators the map agrees with the product of the corresponding cycles. Both preserve medians there and throughout the generated set, hence agree on $H$. In particular the cycles are consistent across intervals differing in the same block.

The $k$th power of a cycle of length $m$ partitions the block into $\gcd(m,k)$ orbits. In counting invariant patterns allow either empty, full or one of $2^{\gcd(m,k)}-2$ nonempty proper choices, enforcing the same conditions between blocks. This count is independent of the orders chosen. No point outside $H$ is periodic for the retraction construction. Each block forces its full cycle length on the singleton level of its interval. This proves Theorem 3. $\square$

## A class of count equations

Consider a finite box of integer vectors with the sum metric. Theorem 1 here reduces to majority closure and the requirement that neighbors differ by at most one in each coordinate, since intervals are products of integer paths. In particular the theorem applies to capped routing equations

$$
F_j(x)=\min\bigg\{K_j,\ b_j+\sum_i N_{ij}(x_i)\bigg\},
$$

where $0\le x_i\le K_i$, the $b_j$ are nonnegative integers, and $N_{ij}(t)$ counts letters $j$ in the first $t$ positions of a fixed word at $i$, with disposal letters allowed. A unit change affects at most one output by one. Fixed points exist by monotone iteration from zero. Thus the neighbor distances among **all** solutions force periods of the parallel count update, even when the least solution is the only one selected by iteration from zero.

This application concerns the count map associated with routing words as in [Kintali's ARRIVAL preprint](https://hexagonmath.org/2612.01534v1). The iterates are parallel evaluations of the count equations. They do not measure the token's travel time.
