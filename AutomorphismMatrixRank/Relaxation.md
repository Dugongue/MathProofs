# Large fractional spans on rigid graphs

Fix an integer $k\ge2$. For a graph $Z$ consider nonnegative real weights $w(f)$ for partial bijections of at most $k$ vertices of $Z$ to vertices of $Z$. Give the empty map weight one and maps violating adjacency or nonadjacency weight zero. At size below $k$, fixing an unused source vertex and summing the weights of all one-point extensions to unused targets must give the parent weight. Impose the reverse rule with an unused target fixed as well. Each solution gives a first-moment matrix of the singleton weights. Its linear span here means the span over all feasible solutions.

For arbitrarily large connected **rigid** graphs of order $N$, this span has dimension at least $(1-o(1))N^2$. The true action span has dimension one.

## The comparison inside a slot

Use the [seven-coordinate gadgets](../PrimeShiftCertificates/Rigidity.md) with $q=2$, one zero and one inconsistent right side. They are rigid and nonisomorphic. On the support coordinates of a partial placement, choose a uniform local translation from the [compatible affine spaces](../RigidModularObstruction/Pairs.md). Take the gadget parameter large enough for $7k$ coordinates.

More explicitly, variable vertices use a singleton support and row assignments use the seven row coordinates. For a partial map respecting the colors, take the union of these supports and use the probability that the chosen translations realize the map. Take weight zero for incompatible colors. For each row represented in this support the prescribed row equation holds, so the translation is a bijection on that row fiber. It preserves every tested incidence and every successor path. The local affine solution spaces project onto one another by surjective affine maps, so their uniform measures project to uniform measures. Extending by a source vertex therefore gives the required sum by its unique translated image. Extending by a target vertex works by the inverse translation. This supplies local weights for both directions.

For use in an uncolored ordinary graph, encode the positive colors by three private paths of lengths $1,2,3+c$ at each old vertex of color $c$. Original vertices have degree at least three. Colors and all path positions are recovered uniquely, preserving rigidity and nonisomorphism. The local weights lift too. A vertex on a path is represented by its owner, the path role and its distance. Require matching roles and distances, and assign the weight of the induced partial map of owners, using weight zero for inconsistencies. An added vertex with owner already present has a forced image. Otherwise the extension sum is the sum over possible images of its owner. Edges are respected since the owner map respects colors and edges. The two resulting ordinary graphs $A,B$ have equal size tending to infinity.

## Combining the slots

Apply the [grid construction](Gap.md) to $A,B$. It is rigid by the nonisomorphic case there. Fix arbitrary independent permutations of the $b$ roots on each of the $d$ axes. On tuple vertices use the corresponding product permutation. Carry along all root paths and ports in order. This prescribes a bijection on the skeleton and a pairing of copy slots.

Assign zero weight to maps violating the prescribed skeleton or slot destinations. Otherwise multiply the local weights in each paired slot, using deterministic identity identifications for like copies and the two preceding local systems for unlike copies. Unused slots contribute one. This respects edges between pieces since an entire copy is attached uniformly to its port. Each extension sum either has one possible skeleton image or factors into an extension sum for just one slot times the unaffected factors. The reverse extension sum works in the same way.

The first-moment matrix on tuple vertices is exactly the specified product permutation matrix. Varying the choices, their projected span has dimension at least $(b-1)^{2d}$ by the difference calculation in the gap proof. This proves the assertion. It concerns this local system at fixed level, with no restriction on other uses of the input graph.
