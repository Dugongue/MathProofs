# Tensor isomorphism on supports of girth at least five and graph isomorphism in UP

Fix a finite field $F$ and consider dense three-tensors as trilinear forms on three named positive-dimensional spaces. A frame is an unordered set of lines forming a direct sum decomposition into one-dimensional spaces. For three frames choose a nonzero vector on each line. The support consists of the triples of lines on which the value is nonzero. This definition does not depend on the choices of vectors.

Use the ordinary bipartite incidence graph of the support hypergraph. It has one part consisting of lines, distinguished by mode, and the other part consisting of nonzero triples. Write $\mathcal H$ for the tensors admitting frames with

* degree at least two at every line,
* incidence graph of girth at least ten.

The latter is hypergraph girth at least five, forbidding in particular two triples sharing two coordinates. We allow unequal mode dimensions, arbitrary nonzero weights and degrees varying from line to line. The input has **no given frames**.

**Theorem.** Over every fixed finite field the following are equivalent.

1. Graph isomorphism is in UP.
2. The total language of isomorphic tensor pairs with source in $\mathcal H$ is in UP.
3. The same statement with the second and third mode degrees required to be exactly two holds.

In fact the following sharper results hold.

* Recognition of $\mathcal H$ is unconditionally in UP. On acceptance the unique computation gives all three frames. The frames remain unique over any extension field.
* If in just **one** specified mode all degrees are bounded by a fixed $b$, there is deterministic polynomial-time recognition and frame recovery on this class. For $b\ge2$ its comparison language is polynomial-time many-one equivalent to GI.
* In the reverse reduction from GI, each graph isomorphism gives exactly one tensor isomorphism over $\mathbb F_2$. Over a general field the extra maps form a group of diagonal scalings described by the incidences.

These results adapt the low-rank minor method of David Ganz, [Invariants versus Canonical Forms, version 2](https://hexagonmath.org/2612.00981v2), in the section on tensors from edge-colored cubic graphs. Here the key observation for unbounded degrees is that it suffices to certify the frames. One need not construct the large minor spaces. For bounded degrees in one mode we instead recover the lines in successive ranks by contracting spaces of quadratic forms. See also [partial lists of slices](SliceLists.md) for other ways to turn lists of vectors into graph structures.

## 1. A rank test intrinsic to a single vector

Work first in the given hidden frames, taking coordinates $x_i$ in the first slot. The matrix $M(x)$ on the other two slots has entries zero or nonzero multiples of single variables $x_i$. The $d_i$ occurrences of $x_i$ form a matching of rows to columns. The submatrix on those rows and columns is diagonal after ordering. An extra entry connecting two different matched pairs would give a cycle of length six in the incidence graph through the vertex $i$.

Fix $j\ne i$. At most one occurrence of $x_j$ meets the rows or columns used by $x_i$. Indeed two such occurrences must meet at distinct line vertices, by the matching property. Following these vertices from the two $j$-triples to the corresponding $i$-triples gives a cycle through $j$, of length six if the latter triples coincide, and of length eight through $i$ otherwise. Since $d_j\ge2$, there is an occurrence of $x_j$ in a new row and column.

Enlarge the diagonal submatrix by that row and column. Its determinant is
$$
                     c\, x_i^{d_i}x_j,\qquad c\in F^\times .
$$
The only possible other permutation term would swap the extra position with a single diagonal position. But the two cross entries of that swap together with the two diagonal entries give an incidence cycle of length eight, using their two rows and two columns. This proves the formula. The original diagonal submatrix also gives a minor equal to a nonzero multiple of $x_i^a$ for each $1\le a\le d_i$.

Let $U$ be the first slot and define
$$
            U_r=\operatorname{span}\{x\in U : \operatorname{rank} M(x)\le r\}.
$$
Then $U_r$ is precisely the span of the frame lines of degree at most $r$. Indeed the diagonal minors exclude any higher degree coordinate, and every indicated line qualifies. Moreover, the rank-at-most-$r$ vectors outside $U_{r-1}$ consist precisely of the nonzero vectors on the lines of degree $r$. A nonzero coordinate of degree $r$ precludes every other coordinate by the enlarged minor. This description recovers the actual lines, even in the presence of lower degree lines whose span might contain many vectors of rank $r$.

The same proof works in every slot and over every extension. It also proves conciseness. A UP verifier guesses each frame in the input coordinates, taking the first nonzero entry of each vector equal to one and sorting the resulting vectors lexicographically in a fixed field ordering. It verifies the bases, support degrees and girth. The intrinsic description forces a single accepting word on every member, with fixed encoding lengths and no other guesses.

## 2. Recovering a frame in bounded degree

Suppose every $d_i\le b$ in the first slot, for constant $b$. For $r=1,\ldots,b$ let $I_r$ be the homogeneous ideal generated by the $(r+1)$-rowed minors of $M(x)$. Choose a fixed power $P$ of the characteristic with $P\ge b+1$. In the space of formal quadratic polynomials on $U$ find
$$
                Q_r=\{f:f^P\in (I_r)_{2P}\}.
$$
The minor span is intrinsic under row and column operations by the minor expansion formula. Monomial multiples of the minors span the indicated component in polynomial dimension. The Frobenius power is additive and semilinear over the field, so these spaces are obtained by linear equations, undoing Frobenius on coefficients. All identities here concern polynomials, even for the smallest field.

Regard $Q_r^\perp$ as a space of symmetric matrices via the duality in which the entry $ij$ is evaluation of the functional on the monomial $x_i x_j$. This uses no factor of two. Intrinsically each matrix maps $U^*$ to $U$ by contraction with products of two linear forms. In hidden coordinates the space has the following properties.

* It contains each diagonal coordinate matrix of degree at most $r$, meaning the matrix of evaluation at the corresponding frame vector. All generators of $I_r$ vanish there.
* Every row and column of higher degree is zero, since $x_i^{r+1}\in I_r$ for $d_i>r$ puts every quadratic monomial containing $x_i$ in $Q_r$.
* All off-diagonal entries involving a degree-$r$ coordinate vanish, since $x_i^r x_j\in I_r$ for $d_i=r$ and $j\ne i$ puts $x_i x_j$ in $Q_r$.

Starting with $U_0=0$, take the span of the images of the annihilator of $U_{r-1}$ under these matrices. The three properties show this gives exactly the span $V_r$ of the new lines, and $U_r=U_{r-1}+V_r$. To separate the lines, restrict the symmetric matrices to forms on $U_{r-1}^\perp$ and pass to the quotient by $U_r^\perp$. On this quotient, identified with $V_r^*$, we get the full space of diagonal forms in the hidden dual frame. Solve the linear equations for $A\in\operatorname{End}(V_r)$ with
$$
                           AD=DA^t
$$
for all the resulting matrices $D: V_r^*\to V_r$. Testing on the diagonal coordinate matrices shows the solution space is all diagonal endomorphisms. Their simultaneous eigenspaces are the required lines. They can be found by successively splitting on the field eigenvalues of a basis. Empty grades can be skipped.

For each resulting first-mode vector use the column and row spaces of its slice. They are the spans in the two dual slots of the neighbors of its line. In either slot any two distinct first-mode lines have at most one common neighbor. Two such neighbors would give a cycle of length at most eight by following the two paths between the first-mode lines, shortening at a common triple if necessary. More explicitly in the same other slot these two paths have distinct internal triples since a triple has only one line of that slot. Every other-slot line has at least two distinct first-mode neighbors by degree and the ban on repeated pairs. Thus the nonzero intersections of pairs of column spaces recover precisely the dual frame there, and likewise for row spaces. Dualize the two bases to get the primal frames.

On arbitrary inputs reject failures of the indicated linear operations or expected dimension and splitting checks. Require the final frames to pass the original degree and girth conditions, including the given bound. This ensures soundness without any promise. If exact degrees in further slots are required, check them on those frames.

## 3. From frames to graph comparison

For each slot retain every nonzero vector on each frame line as a vertex. Record the slot, the relations $v\mapsto av$ for each named $a\in F^\times$, and the value of the form on every triple of such vectors, one per slot. A comparison of this structure is exactly a tensor isomorphism. In one direction every isomorphism preserves the recovered lines. In the other, preserving scalar multiplication gives a linear comparison on each line, hence on their direct sum, and trilinearity gives equality everywhere.

The relational structure gives a colored simple graph by a vertex per distinct record with ordered position vertices linking it to its arguments. All colors are from a fixed list. The extension to the new vertices is unique. Colors may be erased by attaching three disjoint pendant paths of lengths $1,2,3+c$ to each vertex of positive integer color $c$. Old vertices are exactly those of degree at least three. The path lengths at each old vertex distinguish them and record its color.

In the bounded-mode case this gives a deterministic reduction to GI, with failed recognition sent to a fixed negative pair. In the general case require both frame certificates and then a UP verifier for the graph pair under hypothesis 1. If the source qualifies and is isomorphic to the target, the target also qualifies. Both graph encodings are forced by the two respective unique certificates. This proves the implication from 1 to 2. Since the extra degree restriction is invariant and can be checked during this same verification, 1 also implies 3. More directly, 2 implies 3 by adjoining the unique certificate and testing the extra degrees there.

## 4. From any graph to supports of high girth

First transform an arbitrary finite simple graph into a simple graph $B$ of minimum degree at least two with a bijection on comparisons. Adjoin a universal vertex of a new color, giving all old vertices a common second color. At each vertex of color $c\in\{1,2\}$ add two fresh endpoints. To the first endpoint attach from the vertex three internally disjoint paths of lengths $2,3,4$, and to the second three paths of lengths $2,3,4+c$. Erase colors. Old and universal vertices have degree at least six, all others at most three. The paths and colors are recovered uniquely, even when starting from the empty graph.

We need a fixed connected graph with edges of three colors $X,Y,Z$, having two distinguished vertices missing their $X$ edges. Take cycles
$$
                   A_0,\ldots,A_{11}\qquad B_0,\ldots,B_9
$$
of lengths twelve and ten with alternating edge colors $Y,Z$. Use $X$ for the chord $A_0A_6$ and for the following matching. In the ordered list
$$
             A_1,A_2,A_3,A_4,A_5,A_7,A_8,A_9,A_{10},A_{11}
$$
join the entry in position $t$, starting at zero, to $B_{3t\bmod 10}$.

Before removing an edge, the girth is at least five. Within the first cycle the chord closes only cycles of length seven. A short cycle using crossing edges would have to use two, separated on each side by a single edge, as the crossing edges form a matching. The chord has no end incident to a crossing edge. Consecutive matched positions on the first cycle that are adjacent there map to positions differing by three on the second, excluding such a square.

Remove $A_1B_0$. The remaining graph $K$ is connected, the two deficient vertices have distance at least four, and they are distinguished by the lengths of their $Y,Z$ cycles. A color-preserving automorphism fixes both and is the identity by propagation from either along the unique incident edge of each available color.

Use a fresh copy of $K$ for **each ordered adjacent pair** $(u,v)$ of $B$. Its vertices are to be nonzero triples of the tensor.

* For every edge of $K$ make a fresh line of the edge color, present in its two endpoint triples.
* Make one further $X$ line for each vertex of $B$. Put the line of $u$ at the deficient vertex $A_1$ of the copy for $(u,v)$ and the line of $v$ at $B_0$.

Give every triple weight one in the coordinate bases of these lines. All $Y,Z$ lines have degree two, as do all internal $X$ lines. The remaining $X$ lines have degrees twice their degrees in $B$, hence at least four.

Deleting those high-degree lines from the incidence graph leaves the subdivided copies of $K$. Cycles inside them have length at least ten. A simple cycle passing through a high-degree line must traverse a copy between distinct deficient vertices, as each deficient vertex is attached to just one high-degree line. This already takes at least eight internal incidence edges, plus the two incidences at the ends. Thus the girth condition holds throughout.

The high-degree lines recover the vertices of $B$. Each remaining component reads an ordered pair of these lines, since its two ends are distinguishable. The component has no automorphisms respecting the three colors, and there is just one component per ordered adjacent pair. Hence support comparisons are in bijection with isomorphisms of $B$ and thus of the original graphs.

By Section 1 every tensor comparison is monomial in these frames. Every support comparison lifts by the indicated permutation matrices. The remaining choices are precisely one scalar per line, with the product on each triple equal to one. In the binary field these choices are trivial. The construction has polynomial size even in dense tensor encoding. This proves the reverse reductions and finishes the theorem.

## 5. Unconditional uses and limits

Here is a source condition giving an unconditional UP comparison theorem while permitting large degrees in all three slots. Fix $a,b$. On the **unweighted**, mode-colored incidence graph require that there exist at most $a$ individually marked vertices after which ordinary color refinement leaves all color classes of size at most $b$. This is a deterministic test once the unique frames have been supplied. Try all ordered choices of the marks. Color refinement repeatedly refines a color by the multiset of neighboring colors until stable.

For an actual comparison choose the first successful source marking in a fixed order and try every corresponding target marking. Compare refinement colors consistently, rejecting incompatible counts for this marking. In the vector structure of Section 3 use the resulting colors on lines, extended to all vectors belonging to a line. Every cell has size at most $b(|F|-1)$. A marking on triples is respected by requiring their constituent lines, in slot order, to correspond. Impose these extra requirements by further colors. In the remaining product of symmetric groups on cells, test the relation tables on ordered tuples by the bounded composition factor string algorithm of [Luks](https://doi.org/10.1016/0022-0000(82)90009-5). The arities are bounded, and these products and their subgroups have bounded nonabelian composition factors. A genuine comparison is tried by its images of the marks. A successful comparison is valid by the vector relations. This is a deterministic test, so even multiple successful markings contribute no extra words. The source condition is invariant. With it imposed on both inputs the same argument also gives an unambiguous negative test.

The proof singles out a comparison problem inside TI with the same UP question as GI. It does not supply an unrestricted unambiguous verifier for either problem.
