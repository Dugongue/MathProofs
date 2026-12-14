# Every finitely presented group at the metric boundary of a highly connected smooth affine hypersurface

*Research note. Independent verification is pending.*

## 1. The result

For a Kobayashi hyperbolic manifold $U$ write $\partial_K U=\widehat U\setminus U$ for the points added in its intrinsic metric completion. The topology on this set is the subspace topology of the completion.

**Theorem.** Given a finite presentation of any group $G$ and an integer $n\ge11$, one can compute an equation over $\mathbf Q$ of a smooth affine hypersurface $U\subset\mathbf A^{n+1}$ of complex dimension $n$ such that

* $U$ is taut and Kobayashi hyperbolic,
* $U$ has the homotopy type of a wedge of $n$-spheres,
* $\partial_K U$ is compact, connected and homeomorphic to a projective complex surface with simple normal crossings,
* $\pi_1(\partial_K U)\simeq G$.

The projective closure and the divisor at infinity are both smooth. In particular, deciding whether the **metric boundary** is simply connected is undecidable even at a fixed dimension, with the stated properties promised. The ordinary affine variety itself is at least ten-connected. There is also one fixed equation for which testing null-homotopy of loops in its metric boundary is undecidable, with the loop inputs encoded by words in a fixed finite list of loops.

We use two constructions. The first makes a prescribed fundamental group occur on a projective surface sitting in a smooth hyperbolic manifold. The second makes the surface the space of distinct Cauchy limits at infinity. Its embedding in a hyperbolic manifold prevents extra identifications by short chains of holomorphic disks.

## 2. A projective hyperbolic surface with the prescribed fundamental group

From the presentation construct a connected finite simplicial complex $K$ of dimension at most two with fundamental group $G$. Use polygonal generator loops based at a common vertex, simplicial representatives of the relator maps and triangulated mapping cylinders capped by disks. We may add a triangle on new vertices meeting the rest in one vertex if necessary.

Following [Kollár's construction of simple normal crossing varieties](https://arxiv.org/abs/1301.1089), start with rational planes in $\mathbf P^3$ indexed by the vertices, in linear general position. Blow up the triple points for missing triangles, then the strict transforms of the double lines for missing edges. The latter centers are disjoint after the first step. Let $Y$ be the union of the strict transforms of the planes in the resulting smooth projective threefold $T$. These are planes blown up at finitely many points. A line blowup does not change a component containing the line since it is Cartier there, and a nonincident component has become disjoint from it. Thus the components are simply connected, the remaining double curves are projective lines and the triple intersections for retained triangles are single points.

Consider $Y\times\mathbf P^1\subset T\times\mathbf P^1$ and embed the ambient smooth fourfold in some $\mathbf P^M$ over $\mathbf Q$, enlarging linearly if needed. Cut by a smooth Kobayashi hyperbolic hypersurface $Z\subset\mathbf P^M$ meeting the fourfold and all product strata transversely. This can be done effectively by the construction in *Prescribing the zero class of the Kobayashi pseudodistance on a smooth hypersurface*, using as prescribed locus a single rational point outside the fourfold. The resulting hypersurface is hyperbolic by separation outside the prescribed point. On the fourfold the linear system has no base point, so Bertini on the fourfold and the finitely many smooth strata closures imposes only finitely many extra nonempty open conditions. These can be checked by elimination.

Write

$$
B=Z\cap(Y\times\mathbf P^1).
$$

It is a projective surface with simple normal crossings inside the smooth threefold $Z\cap(T\times\mathbf P^1)$. Each component is a smooth ample divisor in a simply connected smooth projective threefold, and so is connected and simply connected by Lefschetz. Each nonempty double curve is connected, being a smooth ample divisor on the product of two projective lines. Each required triple meets in a nonempty finite set since the cutting equation has positive degree on the corresponding copy of $\mathbf P^1$.

These statements imply $\pi_1(B)=\pi_1(K)$. For detail, triangulate compatibly with the components. In the edge-path description, subdivide paths into pieces in single components and record the successive component changes across double curves. Each crossing can be moved to a chosen point of the double curve by its connectedness, and paths within a component with given endpoints are unique up to homotopy there. A triangle relation holds for each triple because one may use a common triple point. Conversely elementary homotopies in the triangulation give only edge cancellations and these triangle relations in the recorded walk. Equivalently one uses the van Kampen theorem on open stars of the subcomplexes in a barycentric subdivision. Multiple points realizing the same triple impose the same relation. This proves the claim. Since $B$ sits inside the hyperbolic manifold $Z$, its points are separated by the restriction of $d_Z$.

## 3. Returning to fixed dimension

Re-embed $B$ in $\mathbf P^5$ by generic linear projection if necessary. The secant closure has dimension at most five and the union of embedded tangent spaces has dimension at most five, since $B$ lies in a smooth threefold. Avoiding both by the center separates points and tangent vectors, giving a closed embedding. Then $B\times\mathbf P^1$ has a Segre embedding into $\mathbf P^{11}$. Project again to $\mathbf P^7$. The secant closure has dimension at most seven and the union of embedded tangent spaces has dimension at most seven, since every tangent space has dimension at most four. Rational centers satisfying these open conditions can be found by enumeration and elimination.

Set $S=B\times\mathbf P^1$ with this last embedding. Keep the morphism $p:S\to Z$ obtained by projection to $B$ and the original inclusion of $B$ into $Z$. Apply Theorem 1 of *Prescribing all Kobayashi zero classes on a simply connected hypersurface* to $p$, with $\mathbf P^7$ placed linearly in $\mathbf P^{n+1}$ inside a fixed hyperplane $L$. The theorem allows singular reduced $S$, and its target here is the smooth hyperbolic manifold $Z$. We obtain a smooth hypersurface $H$ containing $S$. As usual we require $D=H\cap L$ smooth by Bertini and the normal derivative count on $S$, using $n-7>3$. In particular

$$
d_Z(p(x),p(y))\le C d_H(x,y)\qquad(x,y\in S).
\tag{1}
$$

One detail concerning effectivity is useful here. In the proof of that theorem a sufficiently large exponent of the highest Wronskian is chosen using a power inequality $\sigma\ge c\rho^\ell$, where $\rho$ is distance to $S$ and $\sigma$ the norm of the homogeneous generators on unit representatives. The exponent can be found by enumerating integers and testing existence of a positive constant via quantifier elimination over the real closed field of real algebraic numbers. Use Euclidean distance on the unit sphere to the inverse image of $S$ there. This distance is comparable to projective distance and gives exactly a semialgebraic test. The remaining degree thresholds and coefficient tests are effective as in the disk construction. Analytic constants in (1) and the metric of $Z$ need never be computed.

## 4. Identifying the metric boundary

Take $U=H\setminus L$. The tautness proof of *Every projective Kobayashi quotient occurs as the metric boundary of a taut smooth affine variety*, Section 3, applies to this affine hypersurface because the prescribed locus lies in the smooth section at infinity. In choosing the generators one includes the equation of $L$ times every monomial of the complementary degree. The argument uses no smoothness of the prescribed locus. The ordinary topology follows by deforming the smooth transverse pair to the Fermat pair as in *Testing affine hyperbolicity on simply connected smooth hypersurfaces*, Section 2.

We spell out the identification to handle singular points of $B$. By the normal-coordinate comparison in *An affine hyperbolic hypersurface whose completion adds one point and admits no holomorphic realization*, Lemmas 1 and 2, every ruling line in $S$ gives one completion point $\xi_b$ for $b\in B$. Indeed that comparison uses only the line in a smooth hyperplane section. Every sequence in $U$ tending in $H$ to any point of the line converges to $\xi_b$ in the metric completion, including sequences approaching over the double and triple loci. Such points are outside $U$ since the metric induces the ordinary topology there.

The derivative estimate off $S$ rules out Cauchy sequences approaching $D\setminus S$ by the punctured-coordinate argument of Lemma 3 in the same note. Compactness of $H$ then shows that the points $\xi_b$ exhaust the metric boundary. From $d_U\ge d_H$ and continuity of the latter, (1) gives

$$
d_Z(b,b')\le C d_{\widehat U}(\xi_b,\xi_{b'}).
$$

Here $b,b'$ are taken in their original embedding in $Z$. Hence distinct lines give distinct points.

The map $B\to\partial_K U$ is continuous. If $b_j\to b$, fix a point of the ruling factor and choose $u_j\in U$ within ordinary distance $1/j$ of that point on the line over $b_j$ and within completion distance $1/j$ of $\xi_{b_j}$. Such a choice is possible by the convergence along a transverse punctured disk. Then $u_j$ tends ordinarily to the chosen point over $b$, so it converges to $\xi_b$ in the completion. The triangle inequality proves continuity. Compactness and the Hausdorff property now give a homeomorphism.

Finally apply [the Adian–Rabin theorem](https://arxiv.org/abs/2208.08560) to the effective construction, since triviality of finitely presented groups is undecidable. For the fixed-equation version take a group with unsolvable word problem by the Novikov–Boone theorem. Fix generator loops on a compatible triangulation of $B$ and transport them by the homeomorphism just proved. A word gives a concatenation of these loops and their reversals. Null-homotopy in the boundary is precisely triviality of the word.
