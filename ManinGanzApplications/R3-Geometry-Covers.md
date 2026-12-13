# Rational bounds of arbitrary precision for two planar covering constants

**Catalogue 302 and 303.** Let $W$ be the least area of a convex cover of all planar rectifiable curves of length one, and $L$ the least area of a convex cover of all sets of diameter at most one. Each object may be placed independently by a Euclidean isometry. For the classical formulations and recent finite test families see [E. Keller, *Improved bounds for universal convex covers of unit arcs*](https://arxiv.org/abs/2609.21968) and [U. Mishra, *Curves of constant width and Lebesgue's covering problem*](https://arxiv.org/abs/2608.30538).

We use the catalogue's rectifiable-curve convention, allowing a continuous parametrized path to cross itself or retrace a segment. Length counts the traversal.

The following gives an effective determination of the two real numbers by rational intervals, together with guaranteed near-optimal polygonal covers. It does not identify the exact minimizing shapes or claim an improvement of existing numerical records.

**Theorem.** For either $A=W$ or $A=L$ and each integer $n\ge4$, a finite search using rational arithmetic and signs at real quadratic roots produces a rational number $M_n$ with
$$
 \frac{M_n}{(1+16/n)^2}\le A\le M_n(1+32/n)^2 .
 \tag{1}
$$
The upper endpoint is attained by an explicitly constructible universal polygonal cover. The search takes at most $\exp(O(n\log n))$ bit operations for $W$ and $\exp(O(n))$ for $L$. Thus $M_n\to A$ with a certified relative error of order $1/n$.

## 1. Uniform bounds on the covers

Use as a common test the three vertices of the right triangle with legs of length $1/2$. These are covered in the first problem by taking the path along both legs and in the second because their diameter is below one. A convex cover therefore contains a disk of radius
$$
                  (2-\sqrt2)/4>1/8 .
$$
If $C$ contains a disk of radius $1/8$ with center $p$ and $B$ denotes the closed Euclidean unit disk, then for $s\ge0$ convexity gives
$$
                C+sB\subset p+(1+8s)(C-p).
                \tag{2}
$$
The area of $C$ is at least $D/8$ for any segment of length $D$ contained in it. Indeed the triangles on that base with third vertices at the two opposite normal extremes of the disk give this bound if the base line lies between the extremes. If both extremes are on the same side, the farther triangle suffices.

The square $[-1,1]^2$ covers both classes by translation. It suffices to consider closed covers of area at most four, since taking the closure of a bounded convex body does not change its area, and the segment bound excludes unbounded finite-area covers. After centering the test disk these covers lie in $[-32,32]^2$.

For clarity the least areas exist. Take a minimizing sequence with these bounds. Distance functions in a fixed enclosing ball are uniformly bounded and 1-Lipschitz, so a subsequence converges uniformly. The zero set of the limit is the Hausdorff limit, as seen by extracting convergent subsequences of nearest points. It is convex and contains the common centered disk. Area convergence follows by applying (2) in both directions to the Hausdorff inclusions. For each fixed object use compactness of the orthogonal group and boundedness of the translations placing one chosen point to extract a limiting placement. The subsequence of placements may depend on the object. Thus the limit remains universal.

## 2. The finite tests

In both searches include the test triangle. The additional tests are as follows.

* **Curves.** Use every list $p_0=0,p_1,\ldots,p_n$ on the grid $n^{-2}\mathbb Z^2$ with $|p_i-p_{i-1}|\le1/n$. Test containment of its vertices up to isometry. Their polygonal path has length at most one and can be extended by a straight segment to attain length one. Thus these are necessary tests.
* **Diameter.** Use the extreme points of every nonempty grid polygon in $[-2,2]^2$ with vertices in $n^{-1}\mathbb Z^2$ and diameter at most one, including segments and singletons. These are necessary tests by definition.

Any convex body $P$ passing the relevant tests becomes universal upon enlargement to $P+(4/n)B$. To prove this for curves, translate the initial point to zero and sample at arclengths $i/n$. Shrink these points about zero by factor $1-2/n$ and round each to a nearest grid point. Each rounding moves a point by at most $1/n^2$. The rounded step lengths are at most
$$
                     (1-2/n)/n+2/n^2=1/n .
$$
Each point of the original curve is within $1/n$ of a sample, and each sample is within $2/n+1/n^2$ of its rounded version. Apply the isometry for the resulting list to the original curve.

For the diameter problem translate a point of the given set to zero and again shrink by $1-2/n$. Round every point to the coarser grid with errors at most $1/n$. This gives a finite set of diameter at most one. Its convex hull has the same diameter, by convexity of the norm in each argument. The tested extreme points suffice to place the whole hull, and each original point is within $3/n$ of its corresponding rounded point. This argument applies to arbitrary subsets without any regularity hypothesis.

## 3. Searching the polygons

Take $M_n$ to be the minimum area of a convex polygon passing the finite tests with vertices in $n^{-1}\mathbb Z^2\cap[-34,34]^2$. The square is available. Every such polygon contains a disk of radius $1/8$ by the test triangle. By (2), expanding a minimizing polygon about any center of such a disk by factor $1+32/n$ produces a universal polygon, proving the upper bound. A rational center can be found by enumerating rational points and testing strict distance greater than $1/8$ from each supporting line inside the polygon. The strict inradius margin guarantees termination. Alternatively use the incenter of a placed test triangle.

For the lower bound, take a centered optimal cover $C$ from Section 1 and form the convex hull of all corners of closed grid squares of side $1/n$ meeting $C$. It contains $C$, lies in the search box and is contained in $C+(\sqrt2/n)B$ by convexity. It passes all tests. By (2) its area is at most $(1+16/n)^2 A$, proving (1).

## 4. Exact comparisons and cost

For a rational test list $p_i$ and a candidate polygon given by rational half-planes $a_j\cdot x\le b_j$, one must decide whether some orthogonal matrix $Q$ and translation $t$ satisfy
$$
             a_j\cdot t\le b_j-a_j\cdot Qp_i\qquad\text{for all }i,j.
$$
For any feasible $Q$ the region of translations is a nonempty bounded polygon, possibly a segment or point. It has an extreme point, where two constraints with independent normals are tight. Otherwise a small segment through the point perpendicular to all active normals would be feasible. Enumerate all such constraint pairs, solve their equalities for $t$ and substitute. All remaining inequalities are affine in the entries of $Q$.

Allow a fixed reflection or the identity followed by a rotation. Parametrize the latter by cosine $(1-z^2)/(1+z^2)$ and sine $2z/(1+z^2)$ and also test the missing half-turn. Clearing the positive denominator leaves univariate inequalities of degree at most two. Sorting their real roots and checking the roots and intervening intervals decides feasibility, including isolated placements. The operations take polynomial time in the list sizes and coefficient bit lengths. For example, each root is rational or of the form $a+b\sqrt c$ with rational data. Comparison of two such roots reduces to sign checks and a bounded number of squarings after separating terms of known sign.

To count the polygons, scale a grid box to integer coordinates. Any convex polygon in $[-34n,34n]^2$ has total edge length in the $\ell_1$ norm at most $272n$. Each coordinate increases from minimum to maximum along one boundary chain and decreases along the other. Encode a polygon by its starting vertex and the directed edge vectors, each written as a shortest string of coordinate steps with separators between edges. This uses $O(n)$ symbols over a fixed finite alphabet, apart from the starting vertex of $O(\log n)$ bits. Enumeration followed by convexity and box checks therefore takes $\exp(O(n))$ time. The same bound applies to the diameter tests. There are at most $(2n+1)^{2n}$ curve lists, by counting possible steps in the finer grid. Areas are rational by the polygon area formula. These counts and the placement test prove the asserted complexity for $M_n$. A quadratic-root placement of the test triangle also gives the center for the upper construction in polynomial additional time.
