# Elliptic fibrations from three paths

## Statement

Let a connected cubic Levi graph have $n$ point vertices and $n$ line vertices. Use exact injective incidences over $\mathbb Q$ and allow further projectively invariant open conditions. Consider the positive-dimensional geometric component of moduli that is not uniruled, **if such a component exists**. By *Birational involutions from separated cycles* this component is unique for $n\ge9$ and descends to $\mathbb Q$. Write $Y$ for its reduced form over $\mathbb Q$.

A theta consists of three internally vertex-disjoint paths between two distinct vertices. Assume the theta is induced and the exterior contains a projective frame of point labels or, dually, line labels at the general point of $Y$. Normalizing a frame of four lines with no three concurrent removes exactly the same projectivity factor as normalizing a point frame.

**Theorem.** Forgetting this theta gives a dominant rational map from $Y$ to a stably rational base over $\mathbb Q$ of dimension $n-9$. Its generic fibre is birational to a smooth plane cubic with a rational point over the function field of the base. In particular a smooth projective model of the generic fibre is an elliptic curve. A theta satisfying these hypotheses exists whenever $n\ge9$.

The rational point that supplies the origin can correspond to a degenerate configuration. If the generic elliptic curve has a point of infinite order over the base function field, then legal rational realizations are Zariski dense in the component. Below we give a sufficient test using a single specialization.

## Forgetting the theta

Write $t$ for the number of its vertices. The theta contains $t+1$ edges and has $t-2$ edges to the exterior, one at each internal path vertex. Thus deleting it removes $2t-1$ incidences. The exterior realization space is nonempty and rational before quotienting by the 2-degeneracy construction. Its dimension is

$$
2(2n-t)-(3n-2t+1)=n-1 .
$$

Fix a generically valid exterior frame. Normalization removes the same rational projectivity factor from source and target, leaving a stably rational exterior base $B$ of dimension $n-9$.

At most one path is a single edge. Include that path if present in a cycle made of two paths. This cycle is induced, and its exterior contains the frame. By the one-cycle argument in *Birational involutions from separated cycles*, the projection from $Y$ to the cycle exterior is dominant and generically of degree two. The cycle exterior is the theta exterior with the internal vertices of the third path added. The first such vertex is free in a pencil determined by its one exterior neighbour. Each successive internal vertex is determined by its predecessor and its exterior neighbour. Distinctness and remaining exclusions are open, so this is a nonempty open of a projective-line bundle over an open of $B$. In particular $Y$ dominates $B$ with generic fibre of dimension one.

## The endpoint equations

Put $F=\mathbb Q(B)$. Let $U,V$ denote the objects at the two endpoints. Each ranges over a projective plane, possibly a dual plane. Every internal vertex is constrained to a fixed projective line in its plane of objects by its prescribed exterior neighbour. Between consecutive internal vertices the incidence condition gives a projectivity of these lines. In point and line coordinates this sends a variable point on a fixed line to the join with a fixed point, or sends a variable line through a fixed point to its intersection with a fixed line. The required fixed point is off the fixed line. Otherwise the two consecutive distinct labelled points would belong to two distinct labelled lines. The operators are linear isomorphisms on the corresponding two-dimensional vector spaces up to scale.

For a path of length at least two, the first internal object is the join or meet of $U$ and its fixed exterior neighbour. This is a rank-two linear map to the first pencil, undefined projectively only at that neighbour. After the internal projectivities, the last internal object is therefore a linear function of $U$ of rank two. Its incidence with $V$ is a bilinear equation. A single edge gives the ordinary perfect pairing. Consequently the three paths give

$$
m_i(U) V=0 \qquad (i=1,2,3),
$$

where each $m_i$ is a linear map into row vectors of length three. Its rank is two for a path with an internal vertex and three otherwise. On the legal open, reconstructing all internal objects gives the inverse to the endpoint description. All extra restrictions are open there.

## Why the cubic is smooth

Take the determinant $D(U)$ of the three rows $m_i(U)$. Its degree is three if it is not identically zero. Work first with the whole endpoint locus on the legal open. Our generic-fibre component has dimension one and cannot be swept out by rational curves after a finite extension of $F$. Indeed such a family spreads out over a generically finite cover of $B$ and dominates $Y$ by rational curves, contradicting the hypothesis. The same argument applies to any geometric component of its generic fibre, since these components are conjugate over $F$.

If the rows have rank at most one at the general point of this component, then keeping $U$ fixed leaves at least a projective line of choices of $V$ through that point. The legal conditions cut out just an open. At a general point off the other components these motions stay on our component, a contradiction. Thus the rank is two generically. On the rank-two patch, $V$ is recovered uniquely by crossing two independent rows. The endpoint locus on the patch is therefore an open of $D(U)=0$ in the endpoint plane. If the determinant vanished identically this patch would have dimension two, which is impossible.

A line, a geometrically irreducible conic and a singular geometrically irreducible plane cubic are all rational over an algebraic closure. In the cubic case project from a singular point. Any such geometric component here would again give uniruledness by spreading out. Only a smooth geometrically integral plane cubic is left. It exhausts the determinant degree and is defined over $F$.

At least two of the paths have internal vertices. For each such path the one-dimensional kernel of $m_i$ gives an $F$-point on the cubic, since its row vanishes there. The kernel points are distinct, since two vanishing rows would make all first derivatives of the determinant vanish. These rational points lie in the projective model and need not be legal. Choosing one as origin gives the elliptic curve.

## A rational-density criterion

If there is a point of infinite order, its multiples meet every nonempty open of the generic cubic. Given a nonempty open of $Y$, choose a multiple whose generic point lies in this open under reconstruction. It defines a rational section on a nonempty open of $B$. The base has dense rational points since its product with the projectivity group is rational. Specialization there gives a rational point of the requested open of $Y$. Applying rational projectivities also gives density in the corresponding unnormalized component.

For a simple sufficient check, use one of the other kernel points, or any rational point constructed on the cubic. If at one rational base value with good specialization the first seventeen multiples $0,P,\ldots,16P$ are distinct, then $P$ has infinite order generically. Indeed any finite cyclic subgroup of the generic elliptic curve specializes injectively on a nonempty open by preserving the finitely many defining addition equalities and distinctions there. Rational points of the base meet this open. By Mazur's torsion theorem the generic order, if finite, is at most sixteen. At a smooth specialization where the section is defined, an equality $dP=0$ persists because multiplication is a morphism of the elliptic scheme. The stated check excludes every possible finite order. For the torsion bound see [A. Sutherland, Introduction to Arithmetic Geometry, Lecture 24](https://ocw.mit.edu/courses/18-782-introduction-to-arithmetic-geometry-fall-2013/f37bbbd7fb8c7ee4e077cc5aa1d2a220_MIT18_782F13_lec24.pdf).

## Every such graph has a suitable theta

The graph has girth at least six by exactness. There is a theta. Indeed the $n+1$ fundamental cycles of a spanning tree cannot be edge-disjoint, since they would use at least $6(n+1)$ edges. Two cycles sharing an edge contain a theta. One has a subpath outside the other with distinct endpoints on the other, and these endpoints divide the latter into two paths.

A shortest theta in the whole graph is induced. An extra edge cannot touch either degree-three endpoint. A chord within a path would shorten that path. A chord between interiors of distinct paths makes a subdivision of $K_4$ with the two endpoints and the two chord ends as branch vertices. At least one of the six branches has length at least two, since the graph is bipartite. Deleting this branch and its internal vertices leaves a theta strictly shorter than the original one, even counting the added chord.

We claim $t\le n+1$. Suppose first that some exterior vertex has two neighbours in the theta. Both neighbours are internal vertices. If they lie on the same path, their distance along it is at least four by the girth bound. Replacing the subpath by the two-edge detour shortens the theta. Otherwise the detour between two paths gives a subdivision of $K_4$. None of its six branches can have length greater than two, since deleting such a branch would save more than the added two edges and leave a shorter theta. Thus the original theta has at most ten edges and $t\le9$. If instead every exterior vertex has at most one neighbour in the theta, the $t-2$ edges to the exterior require $t-2\le2n-t$, proving the claim.

The two vertex classes inside a theta have sizes differing by at most one. This follows by alternating along the three paths, treating equal-colour and opposite-colour endpoints separately. Hence the larger exterior class has size $a= n-\lfloor t/2\rfloor$ and the smaller has size $b=n-\lceil t/2\rceil$. The number of exterior incidences satisfies
$$
(3n-2t+1)-b = 2n-2t+1+\lceil t/2\rceil
\ \ge\ \lceil(n+1)/2\rceil-1>3 .
$$

When $a\ge5$, regard the larger class as points by dualizing if necessary. A frame-free set of at least five points lies on a line except possibly for one point. Indeed, relative to any noncollinear triangle, further points must lie on its sides. Extra points on different sides, together with the two vertices opposite those sides, would give a frame. A line containing at least four points cannot be labelled by exactness. Thus a frame-free set would give at most one of its collinear points per labelled line and at most three more incidences at the exceptional point, contradicting the bound.

The only case with $a<5$ is $n=9$, $t=10$. Every exterior vertex then has at most one neighbour in the theta, and all eight have exactly one by counting. The exterior is therefore 2-regular on eight vertices, hence a single eight-cycle by the girth bound. Its four point labels form a frame, because every triple contains a consecutive pair whose labelled joining line excludes the third point. This proves the assertion for all $n\ge9$.
