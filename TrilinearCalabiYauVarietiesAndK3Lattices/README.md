# A uniform quadratic Hilbert property for trilinear Calabi–Yau complete intersections

## Theorem

Let $D$ be any connected simple cubic graph on $2d$ vertices. Thus $d\ge2$ and there are $3d$ edges. Give every edge its own projective-line coordinate. At each vertex $v$ prescribe one trilinear equation $q_v$ in the three coordinates there. Write
$$
 Z=\{q_v=0\text{ for all }v\}\subset(\mathbb P^1)^{3d}.
$$

There is a nonempty Zariski open $U$ of the product of the $2d$ coefficient spaces $\mathbb P^7$, defined over $\mathbb Q$, with the following properties for every number field $k$ and every coefficient tuple in $U(k)$.

* $Z$ is a smooth projective geometrically integral Calabi–Yau $d$-fold. Its canonical bundle is trivial, $H^i(Z,\mathcal O_Z)=0$ for $0<i<d$, and its complex points are simply connected.
* There is an extension $k'/k$ of degree at most two such that $Z_{k'}$ has the Hilbert property. In particular $Z(k')$ is Zariski dense.
* Choose a subdivision of $K_4$ in the graph and fix one of its branch vertices. One may take $k'$ to be the splitting field of the binary quadratic determinant of the trilinear form at that vertex. If this quadratic splits over $k$, the Hilbert property already holds over $k$.

For every such graph, rational coefficient tuples in $U$ with **no real point** are Zariski dense in the coefficient space. Thus a uniform bound of one is impossible, even after further shrinking the open.

The Hilbert property means that rational points are not contained in a finite union of proper closed sets and rational images of generically finite dominant covers of degree greater than one from integral varieties.

## The complete intersection

Over an algebraically closed field of characteristic zero the general complete intersection has dimension $d$ and is smooth by Bertini. To check nonemptiness, choose a distinct incident edge for each vertex. This is possible by the marriage theorem since a set of $a$ vertices touches at least $3a/2$ edges. Thus the product of equation classes contains a square-free monomial with positive coefficient in the edge classes, giving a nonzero intersection product. The canonical bundle is trivial by adjunction since each edge occurs twice.

The Koszul resolution computes the cohomology of $\mathcal O_Z$. Every nonempty proper subset of vertices contributes a line bundle of degree $-1$ on a factor crossing the associated cut, hence acyclic. The full subset contributes the bundle of degree $-2$ on every factor. Its only cohomology is in degree $3d$ before the shift by $2d$. The empty subset gives only degree zero. This proves geometric connectedness and the intermediate vanishings. Smoothness gives geometric integrality.

## Isolating a surface over a rational base

By [Dirac's subdivision theorem](https://www.cse.iitb.ac.in/~aad/postscript/mader.pdf), a finite simple graph of minimum degree at least three contains a subdivision of $K_4$. Fix one such subdivision $T$ with branch vertices $A,B,C,D_0$. It need not be induced. Let $m$ be its number of vertices, so it uses $m+2$ edges.

For each vertex outside $T$, select one edge pointing towards $T$ along a shortest path. These $2d-m$ selected edges are distinct and outside the edge set of $T$. The remaining edges outside $T$ number
$$
 (3d-m-2)-(2d-m)=d-2.
$$
Use their coordinates freely, giving a base $B_0=(\mathbb P^1)^{d-2}$. An edge outside $T$ joining two of its internal vertices is among these free parameters.

Process vertices outside $T$ in decreasing distance from $T$. At each such vertex the two coordinates other than its selected edge are known. Its equation is linear in the selected coordinate and solves it uniquely on a nonempty open. This works generically since the coefficients at the current vertex are independent of everything used so far.

At every internal vertex of a subdivided path, the off-path edge now has a fixed coordinate. The equation specializes to a bilinear form in the two consecutive path coordinates. Generically it has rank two by independence of the coefficients at this vertex. Hence it gives a projectivity along the path. Retain one coordinate for each of the six paths and eliminate the others by these projectivities.

The four branch equations become trilinear forms in the six retained coordinates with the pattern of the unsubdivided $K_4$. Conditional on every coefficient and parameter used in the elimination, the changes to these four forms are invertible projective coordinate changes on their factors. The four branch forms are still independent general forms.

## Just one quadratic extension

We use the geometric fibre calculations in *Picard and Mordell–Weil lattices of the four-vertex surface*. On a nonempty open of the four-form systems the surface is a smooth K3. Each coordinate projection is a genus-one fibration. For the projection on $BC$ the only reducible geometric fibres are four of type $I_2$. These open conditions follow from the complete-intersection, distinguished-fibre and dimension calculations in that proof. In particular we use no assumption about the Picard number of a specialized surface.

Slice the form at $A$ in one factor to get a pencil of two-by-two matrices. Its determinant is a separable binary quadratic on this open. Over the splitting field the two singular slices give a basis of rank-one matrices, with independent left and right factors. Thus the form is a sum of two products of linear forms, with each pair on the same coordinate independent. Write these coordinates as $(a_e,b_e)$ on the three incident edges $e$. The two curves on the surface obtained by imposing
$$
 a_{AB}=b_{AC}=0,\qquad\text{or}\qquad b_{AB}=a_{AC}=0
$$
are distinct sections for the projection on $BC$, by the component description in the same proof. Take one as origin. The other has height at least $4-4/2=2$ by [the elliptic surface height formula](https://arxiv.org/abs/0907.0298), since the only corrections come from four fibres of type $I_2$. Its multiples are dense on the generic elliptic curve. They therefore give Zariski dense rational points on the surface over the splitting field whenever that field is a number field, by evaluating sections on the rational parameter line.

The six coordinate fibrations together embed the surface into the product of six lines, so they have no common vertical curve. A complex K3 surface is simply connected. [Demeio's Theorem 1.2](https://arxiv.org/abs/1808.09808) now gives the Hilbert property on this surface over the stated splitting field, or any number field containing it.

The elimination and surface conditions above hold on a nonempty open in the product of coefficient space and $B_0$, since all hold at its geometric generic point. They are algebraic conditions over $\mathbb Q$. One can take the indicated open by discarding elimination denominators and closures of the exceptional constructible loci in the four-form calculation. Project it to coefficient space and intersect with the smooth complete-intersection open. Projection from the product is open. We obtain $U$ as required, with a nonempty base open for each tuple. If desired intersect the finitely many resulting opens over the choices of subdivision and branch vertex.

For any such tuple over $k$, choose $k'$ by splitting the original form at $A$ as above. The changes of pencil coordinates along the paths preserve the splitting over $k'$ at **every** rational point of the remaining base open, since those changes are defined there over $k'$. The elimination describes the whole surface fibre over this open. Each solved linear equation has a unique projective solution and each rank-two bilinear relation is a projective graph. Consequently each such fibre over a $k'$-point has the Hilbert property. The base is rational and has the Hilbert property by Hilbert irreducibility. The [fibration theorem of Bary-Soroker, Fehm and Petersen](https://doi.org/10.5802/aif.2899) gives the Hilbert property on $Z_{k'}$. For $d=2$ the surface argument alone applies.

## Simple connectedness

Over $\mathbb C$ the smooth K3 family on a base open has a rational section. Indeed one of the two sections just constructed on the generic surface over $\mathbb C(B_0)$ gives a rational point by evaluation at a general constant parameter. Shrink the base open to make this section regular. The smooth proper family has connected and simply connected fibres, so its fundamental group is generated by the image of the section by the homotopy sequence. Inclusion of this family into $Z$ surjects on fundamental groups, since loops can avoid proper complex subvarieties. But the section, viewed as a rational map from $B_0$ to the projective variety $Z$, extends off a subset of complex codimension at least two by properness and smoothness of the source. This larger domain is simply connected since $B_0$ is a product of projective lines and removal in complex codimension at least two preserves the fundamental group. Thus the image of the section in $\pi_1(Z)$ is trivial, as required.

## Sharpness

Orient the edges arbitrarily. For real homogeneous coordinates $[x_e:y_e]$ put $z_e=x_e+i y_e$. At vertex $v$ take the real part of
$$
 c_v\prod_{e\ {\rm outgoing}}z_e\prod_{e\ {\rm incoming}}\overline{z_e}
$$
as its trilinear form, where all $c_v=1$ except for one equal to $i$. These forms have integer coefficients. At a simultaneous real solution every displayed complex number would be nonzero and purely imaginary. The product of the $2d$ numbers would be real, whereas it equals $i\prod_e |z_e|^2$. This is impossible. The absence of real points persists on a Euclidean open by compactness of the ambient real product. Its rational tuples in $U$ are Zariski dense, proving sharpness.

