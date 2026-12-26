# Persistence of point sets with equal short sides

Let $X$ be a finite subset of $\mathbb R^d$ in which the two shortest sides of every triangle are equal. Let $K_u$ be its Vietoris–Rips complex at scale $u$, whose simplices are the subsets of diameter at most $u$. Use homology over any field. For context on general metric filtrations see [Chubet, Raghvendra and Sheehy](https://arxiv.org/abs/2612.27430).

**Theorem.** For $0<u\le v$ and $q\ge1$, let $R$ be the rank of the map from $H_q(K_u)$ to $H_q(K_v)$. Positive rank requires $q+1\le d$. We have

$$
R\le (5/3)3^{d/3},\qquad
R\le 4\quad\text{if }v/u\ge\sqrt{3/2},\qquad
R=0\quad\text{if }v/u\ge\sqrt{2}.
$$

The first bound is attained in dimension six at every ratio below $\sqrt{8/7}$. At every fixed ratio below $\sqrt{3/2}$ exponentially large ranks occur in arbitrarily large dimensions. Thus $\sqrt{3/2}$ is the exact transition from possible exponential growth to a uniform bound of four.

## The filtration

At scale $u$ declare two points equivalent when they coincide or are farther than $u$ apart. Transitivity follows because a triangle cannot have a unique shortest side. Thus $K_u$ is the join of the discrete equivalence classes. If their sizes are $n_1,\ldots,n_g$, reduced homology is concentrated in degree $g-1$ with rank $\prod_i(n_i-1)$. Indeed an oriented face is a choice of an empty face or a vertex from each class in class order. With the empty face placed in degree zero and vertices in degree one, the augmented chains shifted up one degree are the tensor product of the two-term summation maps from the vertex spaces to the field. Each splits into its kernel in degree one and a contractible summand. Tensoring gives the formula.

The partitions refine as the scale grows. Any strict refinement changes the only possible nonzero degree, so the induced reduced homology map is zero. Otherwise it is the identity. This describes every persistence map. In particular positive $R$ requires $g=q+1$, all $n_i\ge2$, and every within-class distance strictly greater than $v$.

## Dimension and separation

All distances between any two fixed distinct classes are equal. Indeed two points in one class have distance greater than $u$ and both distances to a point in the other class are at most $u$, hence equal. Apply this in both classes. Subtracting squared distances shows the difference spaces of distinct classes are orthogonal.



Write $a_i$ for the dimension of the difference space of class $i$, so $\sum a_i\le d$. Each class lies on a sphere in its affine hull, centered at the orthogonal projection of any outside point onto that hull. Denote its radius by $r_i$. For two classes the squared cross distance is the sum of their squared radii and the squared distance between their centers, by orthogonality (the center difference is orthogonal to both difference spaces). In particular

$$
r_i^2+r_j^2\le u^2.
$$

We record two elementary size estimates.

1. A spherical set with the equal-short-sides property in affine dimension $a\ge1$ has at most $2a$ points. Induct on cardinality, partitioning at the smallest distance as above. There are at least two blocks. Nonsingleton blocks are spherical by projecting the original center and contribute at most twice their respective dimensions by induction. If there are $h\ge2$ singleton blocks, they form a regular simplex of dimension $h-1$, orthogonal to all the other difference spaces by constant cross distances. This pays for $h\le2(h-1)$ points. If there is just one singleton, its difference from the original sphere center is nonzero and orthogonal to every other block's differences, since distances to the singleton and to the center are constant on each block. This supplies one extra dimension. The case of no singletons follows by summing directly.
2. If $2r_i^2\le v^2$, the centered vectors in class $i$ have pairwise strictly negative inner products. They are affinely independent, since an affine dependence would equate two nonempty convex combinations on disjoint supports whose inner product is negative. Hence $n_i-1=a_i$.

At most one class can fail the second estimate. For positive integers $a$, one has $a\le3^{a/3}$ and $2a-1\le(5/3)3^{a/3}$ (check through four, then the ratios of consecutive left sides are at most $9/7<3^{1/3}$). Multiplying proves the first bound.

Averaging squared distances within each class gives

$$
r_i^2>\frac{n_i-1}{2n_i}v^2
$$

by the centroid identity, since the mean square distance to the centroid is at most the squared radius. Thus two classes require $u^2>v^2/2$. When $v^2\ge 3u^2/2$, at most one class has three or more points, and every radius satisfies $r_i^2<u^2-v^2/4\le5v^2/12$. All factors are therefore $a_i$, with at least $q$ of them equal to one. Moreover the radius lower bound now gives $(n_i-1)/(2n_i)<5/12$, so $n_i<6$. The only possible nonunit factor is at most four.

## Extremal examples

Take mutually orthogonal subspaces and center each block at the origin. For $d=6$, place a regular octahedron of squared radius $4/7$ in the first three-space and a regular tetrahedron of squared radius $3/7$ in the complementary three-space. Cross distances are at most one and all within-block squared distances are at least $8/7$. The equal-short-sides property holds inside each block and across two blocks by constant cross distances. At $u=1$ and $1\le v<\sqrt{8/7}$ the rank in degree one is $15$.

For $d=2m$, $m\ge2$, use $m$ equilateral triangles of squared radius $1/2$ in orthogonal planes. Cross distances are one and within-block distances are $\sqrt{3/2}$, giving rank $2^m$ in degree $m-1$ for $u=1$ and $1\le v<\sqrt{3/2}$. Orthogonal antipodal pairs of the same radius similarly attain rank one up to every ratio strictly below $\sqrt2$.

The uniform bound four at the transition is sharp. In orthogonal spaces of dimensions four and one take a regular simplex of five vertices of squared radius $8/13$ and an antipodal pair of squared radius $5/13$, centered at zero. Cross distances are one and both squared internal distances are $20/13>3/2$. Thus the rank in degree one is four at $u=1$, $v=\sqrt{3/2}$.

In fact for $v/u\ge\sqrt{3/2}$ and integer $k\ge1$, rank at least $k$ is possible in some dimension and positive degree exactly when

$$
(v/u)^2<\frac{4(k+1)}{3k+1}.
$$

Indeed some class then needs size at least $k+1$ because at most one factor exceeds one. Adding its radius lower bound to that for any other class gives the inequality. Conversely normalize $u=1$ and take a regular simplex on $k+1$ vertices and an antipodal pair in orthogonal spaces with common center and squared radii $2k/(3k+1)$ and $(k+1)/(3k+1)$. All cross distances are one and the squared distances within either block equal the displayed upper threshold. The rank is $k$ in degree one.
