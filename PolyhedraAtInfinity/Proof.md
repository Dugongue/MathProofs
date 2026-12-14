# Finite polyhedra as Lipschitz retracts of metric boundaries of affine hypersurfaces

*Research note. Independent verification is pending.*

## The statement

For a Kobayashi hyperbolic complex manifold $U$ write $\partial_K U=\widehat U\setminus U$ for its metric boundary with the distance induced by the completion. Give a finite connected simplicial complex $K$ its usual piecewise Euclidean length metric, using regular coordinate simplices.

**Theorem.** There exists a smooth affine hypersurface $U$ over $\mathbf Q$ of arbitrarily high prescribed connectivity, taut and Kobayashi hyperbolic, for which there are Lipschitz maps

$$
|K|\ \xrightarrow{\ j\ }\ \partial_K U\ \xrightarrow{\ r\ }\ |K|,
\qquad rj=\operatorname{id}.
$$

One can take the metric boundary compact and connected. The projective closure and its hyperplane section at infinity can both be smooth.

In fact the same polyhedron is a Lipschitz retract of a compact projective hyperbolic space, which may be singular. The retraction is an actual retraction on points. In particular integral cohomology of the polyhedron is a split subring of the cohomology of the metric boundary, with the splitting compatible with natural cohomology operations. Every finite simplicial obstruction to extending a map can also occur there. More precisely, for a subcomplex $A\subset K$ and a continuous map $g:|A|\to T$, the corresponding map on $j(|A|)$ extends to the metric boundary if and only if $g$ extends to $|K|$. One implication is restriction and the other uses $r$.

## 1. A real section through a hyperbolic projective space

Index the vertices by $0,\dots,m$ and let $P_K\subset\mathbf P^m$ be the union of the projective coordinate spaces of the simplices. The continuous map

$$
[x]\longmapsto
\frac{(|x_0|,\ldots,|x_m|)}{\sum_i|x_i|}
$$

takes values in $|K|$ and is the identity on the nonnegative real simplex representatives with sum one. It is Lipschitz for the ambient Fubini–Study distance on the source and the piecewise Euclidean distance on the target. Indeed on unit vectors align the phases of two representatives to minimize their Euclidean distance. Taking coordinate moduli and normalizing by the sum costs a bounded factor. To compare the length metric to Euclidean chord distance, if the supports overlap, use the normalized coordinatewise minimum as an intermediate point in the common face. Its $\ell^1$ distance from each endpoint is at most the $\ell^1$ distance of the two endpoints, by the triangle inequality before and after normalization. For disjoint supports the chord distance has a positive lower bound by finiteness, and the length metric has finite diameter.

Use the Segre embedding of $P_K\times\mathbf P^2$ into some $\mathbf P^M$, enlarged linearly as necessary. On this product the linear forms

$$
T_0=(\textstyle\sum_i x_i)y_0,\qquad
T_1=(\textstyle\sum_i x_i)y_1
$$

are restrictions of ambient linear forms. We claim there is a smooth hyperbolic hypersurface $Z$ in this ambient projective space, with rational coefficients, such that the intersection
$B=Z\cap(P_K\times\mathbf P^2)$
has a section over $|K|$ of the form

$$
t\longmapsto ([t],[1:z(t):0])
\tag{1}
$$

which extends holomorphically to a neighborhood of each point of each coordinate simplex inside the corresponding complex projective face.

Use the moving Fermat equations of *Prescribing the zero class of the Kobayashi pseudodistance on a smooth hypersurface* with a single prescribed rational point outside the Segre product and with $T_1$ vanishing there. Take coordinates so that the point is not a coordinate vertex and $T_0$ is a coordinate. At any large admissible degree $d$ the linear system contains the form $T_0^{d-1}T_1$. Indeed use the pure powered monomial in $T_0$ with its coefficient equal to the remaining power of $T_0$ times $T_1$. Choose the ideal generators of the point to span its space of linear equations. The disk construction gives a nonempty Zariski open set of smooth hyperbolic members, since no pair of distinct points can lie in the prescribed singleton. Impose also smooth transverse cutting on every product of a complex coordinate face with $\mathbf P^2$, which is possible by Bertini since the point is outside the product.

We can approximate $T_0^{d-1}T_1$ arbitrarily closely in real coefficient space by rational choices meeting these open conditions. In fact the parameter space is a rational affine space, and a proper algebraic closed subset cannot contain a real open ball. On the compact set $\sum t_i=1$, $t_i\ge0$, $|z|=1/2$ with $[y]=[1:z:0]$, the starting equation is exactly $z$. Take the approximation error less than $1/4$ there. By Rouché, for every $t$ there is a unique simple root in $|z|<1/2$. The implicit function theorem gives (1) and the asserted local holomorphic extensions. On a complex face the extensions land in $B$. The variety $B$ is connected. Each maximal face times $\mathbf P^2$ has dimension at least two, hence its smooth ample divisor is connected, and common faces likewise have nonempty sections. The incidence of maximal faces is connected.

The space $B$ is Kobayashi hyperbolic since its inclusion into $Z$ separates points. The map $B\to |K|$ obtained by forgetting $y$ and using coordinate moduli is Lipschitz for its intrinsic distance. Indeed the ambient metric on the Segre product controls the Fubini–Study metric of its first factor, and the Kobayashi distance of the compact hyperbolic manifold $Z$ dominates a constant times its ambient metric by the uniform disk derivative bound. The section (1) is Lipschitz into $B$ for the intrinsic distance as well. Locally on each closed real simplex, its extension is a holomorphic map from a fixed-size open coordinate ball in the corresponding complex face. The intrinsic distance of that ball on a smaller concentric ball is bounded above by a constant times Euclidean distance by affine disks. Use a finite subcover, then subdivide line segments in each simplex and take piecewise linear paths. This proves the projective assertion.

## 2. Passage to the metric boundary

Use the same hypersurface construction as in *Every finitely presented group at the metric boundary of a highly connected smooth affine hypersurface*, Sections 3–4, with the present $B\subset Z$. No projection to fixed dimension is needed. Embed $S=B\times\mathbf P^1$ in a sufficiently large projective space inside the hyperplane at infinity, and use the map to the smooth hyperbolic manifold $Z$ given by projection onto $B$ and inclusion. Theorem 1 of *Prescribing all Kobayashi zero classes on a simply connected hypersurface* applies to this reduced, possibly singular $S$. Choose a smooth section at infinity as there. The resulting affine hypersurface $U$ is taut and of arbitrarily high connectivity. Its full metric boundary consists of one point $\xi_b$ for each ruling over $b\in B$, and this parameterization is a homeomorphism.

For clarity, the two distance comparisons in that construction give

$$
c\, d_Z(b,b')\le d_{\widehat U}(\xi_b,\xi_{b'})\le d_B(b,b').
$$

The lower bound uses the controlled smooth projection near $S$. For the upper bound lift any disk of $B$ into $S$ by fixing the ruling coordinate. It is then a disk in the smooth hyperplane section at infinity. On compact subdisks one may perturb transversely off this divisor, as in Section 5 of *Every projective Kobayashi quotient occurs as the metric boundary of a taut smooth affine variety*. Let the perturbation tend to zero and the radii tend to one, then sum over disk chains. This uses smoothness of the ambient divisor, including above singular points of $B$.

Now the coordinate-modulus projection is Lipschitz even for the restricted distance of $Z$, and (1) is Lipschitz even for the intrinsic distance of $B$. The two bounds therefore give the required Lipschitz retraction on the metric boundary. The initial rational choices permit all subsequent algebraic choices over $\mathbf Q$.
