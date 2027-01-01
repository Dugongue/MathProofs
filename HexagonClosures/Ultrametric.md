# Extremal strictly reverse-ultrametric sets

Call a finite Euclidean set **strictly reverse-ultrametric** if the three distances in every triple, in increasing order, satisfy $s_1=s_2<s_3$. We classify the sets of $d+3$ points in $\mathbb R^d$, answering [Problem 5 of *Strictly isosceles sets in Euclidean space*, Hexagon 2612.07593v1, p. 50](https://hexagonmath.org/pdf/2612.07593v1#page=50).

The classification uses the binary partition at the minimum distance and the circumradius inequality in Theorem 11.3(c) of the cited paper. We give the geometric arguments, the exact parameter ranges and a realization of every allowed tree.

## Classification

**Theorem.** Let $d\ge2$. The types are the unordered rooted full binary trees on $d+3$ leaves with one marked internal vertex strictly below the root. Both children of the marked vertex must have at least two leaves. There are no other combinatorial restrictions.

Each vertex represents the set of its descendant leaves. At an internal vertex the two children are spherical sets in mutually orthogonal directions, and the line joining their circumcenters, if distinct, is perpendicular to both directions. Exactly two joins have coincident circumcenters.

* At the marked vertex the two radii agree. Scale them to one.
* At the root the radii differ. The larger child radius belongs to the side containing the mark.

Every set in the classification spans $\mathbb R^d$ and is nonspherical. All subtrees branching off the path from the mark to the root, including the two children of the mark, are simplices. The parameter rules below give all similarity classes, uniquely up to isomorphism of the decorated tree. Each fixed marked type has a nonempty path-connected parameter domain of dimension $d-2$ before finite relabeling. Different marked types give different connected components of the similarity space.

## Why there are exactly two joins with coincident centers

The squared cross distance of a join will be denoted by $D$. Within a set of at least two points let $\delta$ be the smallest distance. The relation $x=y$ or $|x-y|>\delta$ is an equivalence relation. Transitivity follows because otherwise some triple would have a unique shortest side. There are at least two classes and there cannot be three, since three representatives would form an equilateral triangle. Hence the two children are canonical. All cross distances are $\delta$ and every within-child distance is larger. Iteration gives a full binary tree in which the squared cross distances increase strictly on descent between internal vertices. Conversely any such distance tree satisfies the triple condition, since in a triple two points lie together below the first split.

Consider a split $A,B$. Projecting any point of $B$ onto the affine span of $A$ gives a point equidistant from all of $A$, by the constant cross distance. It is unique in that span, since the difference of any two such centers is perpendicular to all differences in $A$. Write $c_A$ for this circumcenter, and $r_A$ for its radius. For a singleton take its point and radius zero. The same argument applies to $B$. Thus every proper subtree is spherical in its affine span.

The span of the differences in $A$ is perpendicular to every $b-c_A$ with $b\in B$. In particular the two difference spaces are orthogonal and $c_B-c_A$ is perpendicular to both, by symmetry. With $t=|c_A-c_B|$ we obtain

$$
D=r_A^2+r_B^2+t^2,\qquad
\dim(A\cup B)=\dim A+\dim B+\mathbf 1_{t>0},
\tag{1}
$$

using affine dimension. These formulas also construct the join from its children, using a fresh perpendicular axis when $t>0$. If $t=0$, the union is spherical precisely when the two radii are equal. Indeed, any center in the affine span must project to both child centers, and in this case must be their common center. If $t>0$, the union is spherical with center at signed distance $z$ from $c_A$ toward $c_B$ and squared radius $R^2$, where

$$
z=\frac{t^2+r_B^2-r_A^2}{2t},\qquad R^2=r_A^2+z^2.
\tag{2}
$$

For a nonsingleton spherical set $X$, let $\mu(X)$ be its minimum squared distance divided by its squared circumradius. A nonroot join with $t=0$ has children of equal positive radius, so its $\mu$ is exactly two. Both children have $\mu>2$ by strictness.

Suppose a join has a child $A$ with $\mu(A)\le2$. Then

$$
D<\mu(A)r_A^2\le2r_A^2,\qquad r_B^2+t^2<r_A^2.
\tag{3}
$$

Thus if $B$ is not a singleton, its $\mu$ exceeds two since its minimum squared distance exceeds $D>2r_B^2$. The join cannot have two children with $\mu\le2$. If the join is spherical then $t>0$, and its own $\mu=D/R^2<2$ by (2) and (3).

Consequently there is at most one nonroot join with $t=0$. Two such joins on one path would contradict the requirement $\mu>2$ for each child of the higher one, by propagation of $\mu\le2$ up from the lower one. Two on separate paths would give two children with $\mu\le2$ at their least common ancestor.

A tree on $d+3$ leaves has $d+2$ internal vertices. Its affine dimension is the number with $t>0$ by (1). Hence at least two have $t=0$, which forces exactly the root and one other vertex, the mark. The dimension is $d$. The mark has two nonsingleton children, and (3) at the root gives unequal radii and nonsphericity. Every subtree off the marked path has only positive separations, so its dimension is its number of leaves minus one. Each such nonsingleton simplex has $\mu>2$ by the marked split or by (3).

## Parameters and construction

We first choose the shapes of the subtrees attached to the path. We then describe the joins along the path, starting at the mark. All distances used as tree labels are squared distances.

### Simplex shapes

For each nonsingleton attached tree on $m$ leaves, give its internal vertices positive labels increasing strictly along descent. Normalize its top label to one. Form a symmetric matrix $H$ with zero diagonal whose entry for distinct leaves is the label of their least common ancestor.

Take precisely the labels satisfying both of the following conditions.

1. The matrix $G$ of size $m-1$ with entries $(H_{im}+H_{jm}-H_{ij})/2$ is positive definite.
2. The squared circumradius
   $$
   r^2(H)=\max_{\sum_i u_i=1}\frac12 u^{\mathsf T}Hu
   $$
   is less than $1/2$. The coefficients $u_i$ here are real, of either sign.

The first condition realizes the simplex by taking the last point as origin and $G$ as the Gram matrix of the others. Conversely any affinely independent realization has this positive definite Gram matrix. To verify the radius formula, center the simplex at its circumcenter and denote its vectors by $x_i$. For $\sum_i u_i=1$ the displayed quadratic form is $r^2-|\sum_i u_i x_i|^2$, with equality to $r^2$ attained because the center is in the affine span. The second condition is exactly $\mu>2$ in this normalization.

These labels range over a nonempty open convex domain of dimension $m-2$. Positive definiteness is open and convex, and the squared radius is convex as a supremum of linear functions of $H$. It is continuous on the positive definite domain, since the center is obtained by solving the nonsingular linear equations for its inner products with the simplex vectors. For nonemptiness, all labels one give a regular simplex of squared radius $(m-1)/(2m)<1/2$. This follows by maximizing $(1-\sum_i u_i^2)/2$ at equal coefficients. A sufficiently small perturbation increasing strictly by depth preserves the two conditions. A singleton requires no parameters.

### The marked join

Rescale the two chosen child simplices to radius one and put their centers together in orthogonal spaces. The cross label is two, strictly below both internal minima. The resulting set has radius one and $\mu=2$.

### Joins strictly between the mark and the root

At each such vertex let $A$ be the child already constructed on the path, of radius $r>0$ and ratio $\mu=\mu(A)\le2$. Let $B$ be the attached simplex, initially given only up to scale. Write

$$
w=D/r^2,\qquad y=r_B^2/r^2.
$$

If $B$ is a singleton take $y=0$ and $1<w<\mu$. Otherwise write $\nu=\mu(B)>2$ and choose

$$
1<w<\mu,\qquad w/\nu<y<w-1.
\tag{4}
$$

Scale $B$ to the indicated radius. In either case take the positive separation $t=r\sqrt{w-1-y}$. These are exactly the conditions for positive separation and for the cross label to be strictly smaller than each available internal minimum. By (2), the new ratio is

$$
\mu_{\mathrm{new}}
=\frac{w}{1+(2-w)^2/(4(w-1-y))}.
\tag{5}
$$

The new radius is determined by (2).

### The root

Use the same notation for the last join. Take $t=0$, so $w=1+y$. For a singleton $B$ take $y=0$ and require $\mu>1$. For a nonsingleton $B$ choose precisely

$$
\frac{1}{\nu-1}<y<\mu-1.
\tag{6}
$$

These are exactly the two strict cross-distance inequalities. They also imply $y<1$. The orthogonal construction now yields all the specified distances. Each triple has the required two equal shortest sides by the binary tree property, and (1) gives the required dimension.

The choices make no reference to an orientation of the ambient space. The squared distances recover the tree, the child radii and all separations by projection and (1). Conversely the distances determine the configuration up to isometry by the Gram formula, which works also for an affinely dependent configuration. The marked radius fixes the overall scale. This proves uniqueness up to tree isomorphisms preserving the data.

## Realizability and components

There can be constraints on the earlier choices if the later intervals are to be nonempty. We verify that every allowed tree has feasible parameters and that all feasible parameters of a given type belong to one path component.

For a nonsingleton attachment in (4) write

$$
y=(1-\lambda)w/\nu+\lambda(w-1),\qquad 0<\lambda<1.
$$

The interval is nonempty exactly when $w>\nu/(\nu-1)$. For a singleton retain $y=0$. In either case, at fixed shape and fixed $\lambda$ when present, $w-1-y$ is positive and strictly increasing with $w$ on the feasible interval. In (5) the numerator increases and the denominator decreases for $w<2$. Thus the outgoing ratio increases with $w$. Parameterize a nonsingleton root attachment by the analogous open interpolation fraction $\lambda$ in (6).

Number the intermediate joins from the mark upward by $i=1,\ldots,h$. With the simplex shapes and interpolation fractions fixed, take

$$
w_i=2-i\epsilon
$$

for sufficiently small $\epsilon>0$. In (4) the lower threshold $\nu/(\nu-1)$ is strictly below two. Also $w_i-1-y_i$ tends to a positive limit, namely $1$ for a singleton or $(1-\lambda_i)(1-2/\nu_i)$ otherwise. By (5) each outgoing ratio is $2-i\epsilon-O(\epsilon^2)$, strictly larger than the next $w_{i+1}$ for sufficiently small $\epsilon$. The first $w_1$ is strictly below the marked ratio two. The last ratio tends to two, so the root condition holds as well. If $h=0$, the root already receives ratio two. This proves realizability.

For path connectedness, take two realizations on the same labeled tree. Interpolate their normalized simplex labels and their fractions $\lambda$ linearly. These data remain in compact subsets of the allowed open shape and fraction domains. Hence the preceding small-$\epsilon$ choice works uniformly along this interpolation, by the positive lower bounds on the limiting denominators and the finitely many strict thresholds below two. Choose $\epsilon$ also small enough that each $2-i\epsilon$ exceeds the corresponding $w_i$ at both endpoints. Starting from either endpoint, raise its $w_i$ one at a time to these values, beginning nearest the mark, keeping the shapes and fractions fixed. Each target value is allowed by the preceding joins already adjusted. Increasing $w_i$ only improves the incoming bound for the next join, by monotonicity of (5). The root interval stays feasible. We can therefore join the given parameters to the interpolated path at both ends.

For the dimension count, the $h+3$ attached subtrees consist of the two marked children and one sibling at each of the $h+1$ higher joins. Suppose $b$ of the latter siblings are nonsingletons. The simplex shapes contribute

$$
(d+3)-(h+3)-(2+b)=d-h-2-b
$$

parameters, since each subtree contributes its leaf count minus one, with one further subtraction for each nonsingleton. The joins contribute $h$ values $w_i$ and $b$ fractions. All constraints in these coordinates are strict, giving the claimed $d-2$ parameters.

Finally, use the topology of squared distance matrices normalized by their least positive entry, modulo permutation of the leaves. The binary tree is locally constant within this space. At each split all within-child distances strictly exceed all cross distances, so under sufficiently small perturbations retaining the triple rule each original child stays together, and the two classes must still be those children. Iterate this argument.

The mark is locally constant as well. All subtrees disjoint from, or strictly below, the old mark are simplices, which remain simplices under small perturbations by positive definiteness. None can become the marked subtree since a marked join gives an affine dependence by (1).

For any possible new mark at a nonroot ancestor strictly above the old mark, its two child radii would agree and both children would be simplices. At the original configuration, the child on the old marked path has strictly larger radius than its sibling by (3). The sibling remains a simplex with continuously varying radius. The path child's squared circumradius cannot drop by a fixed positive amount under perturbation through spherical configurations. Indeed the same supremum formula used for simplices holds for every spherical set in its affine span, by the identical affine combination argument. Keeping a maximizing affine combination fixed gives a continuous lower bound agreeing at the original configuration. Thus the two radii stay unequal. This rules out every change of mark. Since there are finitely many marked types, each is open and closed, and the paths already constructed prove the component assertion.
