# Counting invariant families of rank-decomposition cuts

[Siebertz, Theorem 1.1](https://doi.org/10.5281/zenodo.25768006) gives a canonization bound of $2^{O(k^2)}n^{O(1)}$ at rank-width $k$. The [second version of the preprint contributed by Curticapean](https://hexagonmath.org/pdf/2612.07401v2) gives an isomorphism bound of $2^{O(k\log k)}n^{O(1)}$. Consider a specific requirement one might impose on invariant data. A family of **unordered bipartitions** of the vertex set must be invariant under automorphisms and contain every edge cut of at least one binary decomposition tree. How many individual cuts must it contain?

This requirement does not apply to implicit descriptions or to invariant decompositions with unrestricted branching. The result gives no lower bound on general isomorphism or canonization algorithms.

## 1. The incidence graphs

Take $P=\mathbf F_2^a$ and let $Q$ consist of all nonzero affine functions $x\mapsto ux+b$ on $P$, including the constant one. Join $x\in P$ to $f\in Q$ just when $f(x)=1$. Write $G_a$ for this uncolored graph of order $3\cdot2^a-1$. It is connected and twin-free. Write
$$
 F_a=\sum_{d=0}^a 2^{a-d}{a\brack d}_2
$$
for the number of nonempty affine subspaces of $P$. Here $\smash{{a\brack d}_2}$ counts linear $d$-subspaces.

**Theorem.** For all sufficiently large $a$, the rank-width of $G_a$ is $k=a+1$. The least size of an invariant family as above is
$$
 (2+O(2^{-c a}))F_a=\Theta(2^{k^2/4})
$$
for an absolute $c>0$. The estimate remains true if the family must include the cuts of some width-optimal tree. If one counts entire rooted binary trees instead of cuts, the smallest nonempty invariant family of trees has exactly
$$
 \prod_{i=1}^a(2^i-1)
$$
members, again even if optimal width is required for all of them. Rooted trees have unordered children with leaves labeled by the graph vertices.

The bipartition is fixed by all automorphisms since its two sizes differ. The group on $P$ is the full affine group, acting on functions by precomposition with the inverse. Indeed this action works, and conversely pullbacks of the coordinate functions under any automorphism must be affine. Distinct functions have different neighborhoods, giving faithfulness.

Regard a point as the augmented vector $(x,1)$ and a function as $(u,b)$. All edges are evaluated by the ordinary bilinear pairing of these spaces of dimension $k$. A tree grouping the shores separately has width at most $k$. For the lower bound suppose a tree has width at most $a$. Suppress the root. At a centroid of the leaves in $Q$ each of the three branches contains at most $2^a-1$ functions. Such a vertex exists by moving toward a majority while possible. Opposite each branch the functions span the full space, since there are at least $2^a$ distinct nonzero vectors. Thus each branch contains at most half the points, as a larger set of points has full augmented span. At least two branches then contain at least one quarter of the points each.

For either such branch, both it and its complement have augmented point span of dimension at least $a-1$. In the crossing matrix its points against opposite functions give rank at least $a-1$. The functions of the branch against opposite points can therefore contribute at most one, since the two ranks add in a bipartite graph. Their vector space has dimension at most three, as the kernel of evaluation on the opposite points has dimension at most two. So each of two branches contains at most seven functions. This is impossible since the third has at most $2^a-1$.

## 2. Upper bounds

Fix a complete flag of linear subspaces on $P$. Build a binary hierarchy on the points by bisecting affine flats into cosets of the next smaller subspace along the flag. Group the two functions with each nonzero linear part together. On their directions use the corresponding construction with the annihilator flag in the dual space, removing the zero direction and suppressing unary nodes. Attach the constant function separately on the function side. Use the two shores as children of the root.

Taking all images of this tree under the affine group gives an invariant family. Point cuts use at most $F_a$ possibilities. Direction cuts use at most another $F_a$, since they are obtained from affine flats by removing zero and taking both functions for each remaining direction. Single functions and the additional attaching cuts cost $O(2^a)$.

The group preserving the flag, together with all translations, preserves the entire tree. It has order $2^{a(a-1)/2+a}$. This is the largest power of two dividing the affine group order, by counting ordered bases. The stabilizer of **any** rooted binary tree in the affine group is a 2-group, by induction on the tree using at most a swap at each fork. Orbit-stabilizer now proves the exact tree count.

Counting ordered bases also gives
$$
 {a\brack d}_2=\Theta(2^{d(a-d)})
$$
uniformly in $d$, since $\prod_{i\ge1}(1-2^{-i})$ is positive. Write $M=(a+1)^2/4$. The exponent of a point-flat term in $F_a$ is
$$
 (d+1)(a-d)=M-(d-(a-1)/2)^2 .
$$
Consequently $F_a=\Theta(2^M)$. The same sum can be written $\sum_d 2^d{a\brack d}_2$ by replacing $d$ by $a-d$. In both sums the terms outside the window
$$
 |d-a/2|\le \sqrt a/20
 \tag{1}
$$
contribute $O(2^{M-ca})$ for some absolute $c>0$. We may decrease $c$ from line to line.

## 3. Rigidity of point projections

Fix an invariant family and one binary tree it contains in the sense of containing all cuts. Root the tree on any edge. We may suppose the family size is at most $3F_a$, since otherwise the lower bound holds already. The orbit of any oriented side of a displayed cut has size at most $6F_a$ since each unordered cut has only two orientations. In particular this bounds the orbit size of its intersection with the point shore.

We use one elementary observation. In a doubly transitive permutation group on $m$ points, every nonconstant nonnegative real vector has orbit of size at least $m$. Indeed sum the outer products of the orbit vectors. The resulting matrix has constant diagonal and constant off-diagonal entries. On the all-ones line it has positive eigenvalue by nonnegativity. On the orthogonal complement it acts by a scalar, positive since the original vector is not constant. So the matrix has full rank.

Suppose the point set $D$ below some node has size $s$ with
$$
 |\log_2 s-a/2|\le \sqrt a/20+4 .
 \tag{2}
$$
Then $D$ is an affine flat. To prove this put $j=\dim\operatorname{aff}(D)$ and $z=\log_2 s\le j$. Images of an affinely independent $(j+1)$-tuple from $D$ number at least a constant times $2^{a(j+1)}$, by the ordered-basis count. Each image of $D$ accounts for at most $s^{j+1}$ tuples. Thus its orbit size is at least a constant times
$$
 2^{(j+1)(a-z)}.
$$
Since $(z+1)(a-z)=M-(z-(a-1)/2)^2$, the orbit bound excludes $j\ge z+1$ for sufficiently large $a$. Hence $j$ itself is in the range of (2) enlarged by one. If $D$ were a proper subset of its affine span, inside each image of that span it would have at least $2^j$ images by double transitivity of the affine group there. This gives at least
$$
 2^{a-j}{a\brack j}_2\,2^j
$$
images, again contradicting the bound.

We next control which functions can occur on the same side of a cut as such a flat $D$. Set aside the constant function. The nonconstant affine functions fall into three classes according as their restriction on $D$ is zero, one, or nonconstant. **Each class is either entirely present or entirely absent.**

Indeed the stabilizer of $D$ has orbit of size at most $O(2^{M-(j+1)(a-j)})$ on the accompanying function set, by multiplying with the number of possible images of $D$. This is less than $2^{\min(j,a-j)-1}$ in the indicated range for large $a$. Use coordinates $(x,y)$ with $D$ defined by $y=0$. For a fixed constant restriction, the nonconstant functions are indexed by the nonzero linear forms on $y$. Their general linear group acts doubly transitively, proving the assertion for those classes by the observation above.

For nonconstant restrictions write a function as $u x+v y+b$ with $u\ne0$. The counts in the fibers indexed by $u$ are all equal, by double transitivity on nonzero $u$. If each fiber contains a proper nonempty subset of the pairs $(v,b)$, consider $j$ linearly independent values of $u$. The transformations $x\mapsto x+Ty+t$ give arbitrary independent translations of the pairs $(v,b)$ in these $j$ fibers. Each proper nonempty subset has at least two translates. This gives orbit size at least $2^j$, again impossible. This proves the assertion.

## 4. Cuts from the point side

For each $d$ in (1), there exist two disjoint nodes with point sets that are parallel $d$-flats, with neither node containing any function having nonconstant restriction to its point set. Here and below a node stands for the set of leaves below it.

We justify this claim. Starting at the root, descend while a child contains at least $2^{d+2}$ points. On stopping, the size in points is in $[2^{d+2},2^{d+3})$, so (2) forces it to equal $2^{d+2}$. At the next split with points in both children, the larger child has point count at least $2^{d+1}$ and strictly below $2^{d+2}$, so again (2) gives exactly $2^{d+1}$. Thus both children have point sets of this size. Repeating at their next splits with points in both children gives two pairs of siblings with $d$-flat point sets. The members of a pair partition an affine $(d+1)$-flat into two parallel halves.

For a $d$-flat, more than half of all functions have nonconstant restriction. Therefore at most one of the four disjoint nodes can contain this class in full. By Section 3 the other nodes contain none of the class for their respective flats. This proves the claim.

For the two nodes so obtained, at least one contains **no nonconstant affine functions at all**. Otherwise each contains a whole class of functions having a prescribed constant restriction. There is a nonconstant affine function satisfying both prescriptions. For unlike prescriptions use an affine coordinate distinguishing the parallel halves, and for like prescriptions use a nonconstant affine function constant on their parent flat. This contradicts disjointness.

This node gives a cut whose one side consists of a $d$-flat of points, possibly accompanied by the constant function. Its orbit as an unordered cut has size at least $2^{a-d}{a\brack d}_2$. Indeed the side is recognized by its smaller number of points, and every flat is attained. Different $d$ in (1) give disjoint orbits. This accounts for at least $F_a-O(2^{M-ca})$ cuts.

## 5. Cuts from the function side

For a node take the set $W$ of its nonconstant affine functions, and let $j$ be the dimension of the span of their linear parts. We claim each value $d$ in (1) is attained as such a dimension.

Start at the root and descend while some child has dimension larger than $d$. At the stopping node $j\ge d+1$, but both child dimensions are at most $d$. Suppose both are at most $d-1$. Then $s=|W|\le2^{d+1}$ since each direction allows two functions. Take $j$ functions in $W$ with independent directions. Their images under the affine group realize all ordered independent lists of linear parts and all independent choices of constant terms, since a translation realizes arbitrary prescribed evaluations on an independent list. Thus the orbit size of $W$ is at least a constant times
$$
 2^{j(a+1-\log_2 s)} .
$$
For $j\ge d+2$ this exponent is at least $(d+2)(a-d)$, exceeding $M$ by a positive linear function of $a$ in window (1). This contradicts the $6F_a$ bound.

If $j=d+1$, the union of the two direction spaces has size at most $2^d-2^{d-3}$, by extending each within the parent to dimension $d-1$ and using intersection dimension at least $d-3$. Thus $s\le(7/8)2^{d+1}$. The same exponent bound is at least
$$
 (d+1)(a-d)+(d+1)\log_2(8/7),
$$
again exceeding $M$ by a positive linear function. So one child really has dimension $d$.

Descend from such a child while possible without decreasing the dimension. At the final node the two child direction spaces are proper subspaces of the $d$-space. Since their union cannot cover it, some nonzero direction is missing. Multiplicities of the functions of $W$ over the nonzero directions of that space therefore form a nonconstant nonnegative vector. Its orbit has size at least $2^d-1$ by double transitivity of the binary general linear group. This group on the span is induced by its ambient stabilizer. The span itself has $\smash{{a\brack d}_2}$ images. Hence this cut contributes at least
$$
 (2^d-1){a\brack d}_2
$$
images. Again the count holds for unordered cuts. The complementary side has directions spanning the full dual space since it includes every direction outside this proper subspace, whereas the chosen side has dimension $d$.

These cut orbits are distinct for different $d$ and disjoint from those in Section 4, whose two direction dimensions are zero and $a$. Summing gives at least $F_a-O(2^{M-ca})$ further cuts since
$$
 \sum_{d=0}^a {a\brack d}_2=O(2^{a^2/4}).
$$
Together with Section 2 this proves the theorem.
