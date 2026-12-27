# One face-lattice orbit beyond the projective hierarchy

All isomorphisms are abstract order isomorphisms, with no continuity, measurability or affine extension required. Work in classical set theory with choice. Write $C=2^{\mathbb N}$.

**Theorem.** A computably compact convex body $K\subset\mathbb R^4$ admits a computable Cantor embedding $x\mapsto v_x$ into its extreme points and a computable distinguished point $v_*$ among them such that:

1. Every boldface projective equivalence relation on $C$ continuously reduces to being in the same face-order automorphism orbit of point faces of $K$. The reducing maps can be embeddings.
2. Every projective subset of $C$ continuously reduces to membership in the **one** orbit of $v_*$. That orbit, even restricted to the embedded Cantor set, is not projective.
3. A computably continuous family $K_x$ of bodies in the same dimension has isomorphic face orders exactly for pairs $x,x'$ whose points lie in the same orbit in $K$. Thus one fixed computably compact body has a nonprojective isomorphism class in the Hausdorff space of convex bodies.

All nonempty proper faces here are exposed points or exposed segments.

## 1. A uniform list of tests

Enumerate prenex formulas $P_n(a,y)$ with quantifiers over $C$ and $\mathbb N$, primitive recursive number functions, number comparisons and bit queries at number terms. With all numbers fixed the terminal tests are effectively clopen.

Every projective relation $E(z,y)$ has the form $P_n(\langle r,z\rangle,y)$ with a fixed real parameter $r$, using bit interleaving. Indeed a closed set is coded by a tree of allowed finite prefixes, with membership tested at every length by arithmetic. Baire witnesses are coded by binary sequences with infinitely many separators using lengths of successive runs. Starting with projections of closed sets for analytic sets, projections and complements use quantification and negation.

Let $x$ code a sequence $(a_n)$ of reals and one switch bit per row by a computable pairing. Put $R_x(n,y)=P_n(a_n,y)$ on enabled rows and constant true elsewhere. Take $*$ with all rows disabled. Given a projective equivalence relation $E$, enable just its row with input $\langle r,z\rangle$. Equality of the sections $E(z,\cdot)$ and $E(z',\cdot)$ is equivalent to $z E z'$ by the equivalence axioms. For membership in a projective set use its row ignoring $y$ and compare with $*$. Both maps retain the input and are continuous.

## 2. Trees that forget the witnesses

Use rooted trees with countably many colors. A quantifier suffix has two canonical rooted isomorphism types for its truth values. At a terminal test use two distinct colors. At an existential quantifier make a child subtree for every possible witness, repeated with multiplicity continuum by a spare Cantor parameter. Add continuum many copies of the canonical false child type. Thus the false parent has only false children and the true parent has both types, each with multiplicity continuum. For a universal quantifier add true children instead, interchanging the roles. This recursion also defines the constant trees used for padding, with one Cantor parameter per included child type. Their intermediate colors agree with the corresponding evaluation trees. Witness and repetition parameters are addresses only, never colors. Induction gives precisely the asserted two distinct types. A disabled row simply forces every terminal test true in its evaluation, leaving padding unchanged.

For each $x$ make a component with a root of a special color. Attach one child for each $(n,y)$ with row color $n$ from a separate alphabet. To this child attach the evaluation tree for $R_x(n,y)$ and, for each $j$, a leaf of color $(j,y(j))$ from a third alphabet. These leaves force any rooted isomorphism to match exactly the same $y$. Roots have isomorphic colored components exactly for equal tables. All components are disjoint, so an isomorphism between distinct components extends by swapping them and fixing all others.

## 3. Compact incidence

Replace each color by a distinct even number of private leaves, at least two, then forget colors. The private leaves are exactly the vertices of degree one. Counting such neighbors recovers the color of every original vertex.

Separate the vertices into countably many blocks by their finite construction addresses, including row number, all number choices so far, evaluation or padding instructions, and any private leaf index. Within each block the coordinates are the root real and finitely many real choices along that path. They range over a finite Cantor product, possibly restricted by a clopen condition for a terminal color or bit label. This applies also to private leaves. Empty blocks are decidable by finite bit tests. Each child block has a parent block given by deleting its last instruction. The parent map is a projection on remaining coordinates. Thus all edges between fixed blocks are compact with effective compact names. The root block is a full Cantor space.

Place block $i$ in the Cantor cylinder $1^i0$ using interleaving and add the point $h=1^\infty$. Use ternary Cantor digits to embed this compact space into $[0,1/4]$. Join $h$ to every other vertex. It is the unique universal vertex since each component misses the others. Deleting it recovers the preceding graph.

The family of all singletons and edges is Hausdorff closed. A limit with neither endpoint at $h$ stays in fixed blocks, and every other limit is included by the star and the singletons. The family is computably compact. Discard sufficiently late blocks, replacing their points by $h$. An edge with one discarded endpoint has a valid star replacement, and one with two has the singleton replacement. On retained blocks use the finite clopen descriptions and projections.

## 4. Convex realization and a fixed isomorphism class

Apply [Exact realization of compact families of simplices](../IntrinsicUniversality/Faces.md), §4, with $k=2$. Use the unit ball variant of [Arithmetic and classification](../IntrinsicUniversality/Lattices.md), §2. The marked moment curve lies strictly inside the ball, and where its continuation crosses the sphere away from the marks all tuple inequalities are uniformly strict. A spherical patch survives, so there are exactly continuum many additional isolated vertices. All marked vertices have neighbors. An abstract face-order isomorphism preserves atoms and adjacency (existence of a common proper upper bound), and every edge-graph isomorphism extends uniquely to the face order by mapping endpoint pairs. Thus the component calculation proves the orbit assertions.

For $K_x$ add a single extra private leaf at the root indexed by $x$, also joining it to $h$. After removal of the universal vertex exactly one original vertex has an odd number of leaf neighbors, and its old color is recovered by subtracting one. Undoing the mark, or extending an isomorphism to the new leaf, gives both directions of (3). The new leaf occupies one fixed separate block. The family of compact edge data varies computably continuously since only its marked pair varies. Effective realization uses common curve, ball and penalty constants, so gives computable continuity in Hausdorff distance. The isolated vertices match by the patch argument.

If the indicated fixed orbit or fixed isomorphism class were projective, its continuous preimages would belong to a single finite projective level. At each positive level there is a universal $\Sigma^1_m$ set of pairs of Cantor reals, by coding closed trees as above for the first level and taking complements and projections successively. Negating membership on its diagonal gives a projective set outside $\Sigma^1_m$, since representation by any section contradicts evaluation at its own parameter. This works with arbitrary real parameters allowed in the alleged upper bound.

## 5. Finite descriptions

For a sentence of full second-order arithmetic use its prenex test ignoring $a,y$, with set quantifiers represented by Cantor reals. Enable only that row. This computably produces a point of the fixed body and a name of a body in (3). Truth is equivalent both to membership in the fixed orbit and to isomorphism with $K_*$.

Rescale $K$ into the four-cube. By [the sharp flag theorem](../IntrinsicUniversality/Flags.md) the same fixed orbit occurs in the intrinsic face order of the minimizing face in six nested observations on five subspaces over every field. By [unweighted rank realization](../UnweightedRankUniversality/Proof.md) it occurs on the sum-optimal face of a single finite vector-linear index coding instance over every field of characteristic different from two. Only automorphisms of the indicated faces are asserted.

These are informal arguments. The geometric and finite-description transfers use the indicated earlier theorems.
