# The exact rank of entropy minimizers for product sign measurements

At Rényi order $1/2$, qutrit factors permit high-rank entangled minimizers. In a product of arbitrary local dimensions, **the maximum rank is exactly $2^r$, where $r$ is the number of factors of dimension three**. We also determine the largest dimension of a subspace on which every state minimizes the entropy difference. The proof has no local dimension limit.

## Measurements and theorem

On $\mathbb C^d$ take the coordinate measurement $X$ and the sign measurement $Y$ with effects $2^{-d}\varepsilon\varepsilon^*$ indexed by all real sign columns $\varepsilon\in\{-1,1\}^d$. These sum to the identity. Antipodal outcomes have separate labels. Set

$$
 b_d=\frac{1}{d}\mathbb E\left|\sum_{j=1}^d\varepsilon_j\right|,\qquad
 H_{1/2}(p)=2\log\sum_j\sqrt{p_j},
$$

using independent uniform signs. For the product measurements on $\bigotimes_i\mathbb C^{d_i}$,

$$
 \min_\rho\big[H_{1/2}(Y)-H_{1/2}(X)\big]
   =2\sum_i\log\big(2^{d_i/2}b_{d_i}\big). \tag{1}
$$

All minimizers have rank at most $2^r$. There exists a subspace of this dimension on which every density operator attains (1). In particular the rank bound is sharp and the subspace dimension cannot be increased, as seen by taking the maximally mixed state on any such subspace.

The proof gives an exact test for equality. In the absence of qutrit factors every minimizer is pure. When every factor is a qutrit, any state of one logical qubit per site, with arbitrary entanglement, can be embedded by a fixed local isometry into the minimizers.

## One-coordinate inequality and equality

For any vectors $v_j$ in a real Hilbert space,

$$
 \mathbb E\left\|\sum_j\varepsilon_j v_j\right\|
 \ge b_d\sum_j\|v_j\|. \tag{2}
$$

Use the underlying real space for complex vectors. In the scalar case assume the coefficients are nonnegative by sign symmetry. The convex symmetric function $a\mapsto\mathbb E|\sum\varepsilon_j a_j|$ is minimized at the mean vector when the sum is fixed, by averaging all permutations. Equality in this averaging requires for each sign pattern that all the permuted signed sums have one weak sign. For even $d$ this forces equality of all coefficients, since patterns with equally many positive and negative signs have zero mean under permutation. For odd $d=2m+1$ it is equivalent to the sum of the largest $m$ coefficients being at most half the total. Indeed the smallest possible strict majority must carry at least half the mass, and the comparison for larger majorities then follows.

Apply the scalar inequality to projections on a standard Gaussian in the finite-dimensional real span. The expected absolute projection of any vector is the same positive constant times its norm, giving (2). Equality holds precisely when the absolute projections obey the scalar equality rule in every direction. Necessity follows from continuity and full support of the Gaussian.

We record the resulting vector classification.

* If $d$ is even, all vectors agree up to real signs. Equality of the absolute values of two linear forms everywhere implies that the forms agree up to sign, by factoring their difference of squares.
* If $d$ is odd, a collinear family attains equality exactly when its lengths obey the scalar rule. For $d=1$ this covers all families.
* A noncollinear family can attain equality only when $d=3$. In this case it attains equality exactly when some choice of three signs gives $\sum_j\varepsilon_j v_j=0$.

Here is the proof of the last assertion. If one entry of a nonnegative scalar equality tuple of odd length $2m+1\ge3$ is zero, the other $2m$ are equal, by comparison of their largest and smallest halves. Thus an identically zero vector would force collinearity of the rest by projection. For a noncollinear family, project now orthogonally onto the perpendicular of any $v_i$ in the real span. Every direction there makes the $i$th scalar entry zero. The projections of all remaining vectors therefore agree up to sign and are nonzero, since otherwise the family would be collinear. The real span is consequently a plane, and for each $i$ the absolute determinants $|\det(v_i,v_j)|$ are constant over $j\ne i$. By symmetry the constant is common to all pairs and positive.

Take $v_1,v_2$ as a basis. Every other vector has both coefficients of absolute value one. Two such extra vectors have determinant zero or twice the common magnitude. Hence there is at most one extra vector, and it yields a signed relation. Conversely a signed relation among three vectors implies the scalar triangle inequalities after every projection, exactly the odd equality rule for three.

Two consequences will be useful. Every nonzero equality tuple has at most one zero entry. Outside dimension three, each equality tuple has real span of dimension at most one.

## Product inequality

Write the density matrix as the Gram matrix of vectors $v_{j_1,\ldots,j_k}$. Its rank is the complex dimension of their span. The square roots of coordinate probabilities are the vector lengths. Applying the sign measurement along one axis replaces each vector list along that axis by the vectors

$$
 2^{-d/2}\sum_j\varepsilon_j v_j
$$

indexed by signs. This follows by the Gram identity, and transformations on different axes commute. Thus the sum of lengths grows by a factor of at least $2^{d/2}b_d$ at that step by (2). Iterating and taking twice the logarithm proves the lower bound in (1). Products of uniform real vectors attain it by the scalar equality rule.

For any chosen order, equality in (1) is equivalent to equality in the local classification for every list at every step of this transformation. This is also a test for arbitrary mixed inputs. Necessity holds in every order, since all factors are positive and all losses nonnegative. In particular one can process any axis first, so every initial coordinate list along every axis is a local equality tuple.

## The rank bound

First hold all qutrit coordinates fixed. We claim that the vectors in this slice of the array span a real space of dimension at most one. Ignore one-dimensional axes. In the remaining axes, every nonempty line of the support contains strictly more than half the positions in that line. Indeed at most one position is missing, and in dimension two both must be present. Here the support consists of entries with nonzero vectors.

Any nonempty subset of a finite Cartesian product with this strict-majority property on each nonempty coordinate line is connected by changes of one coordinate at a time. To see this, induct on the number of axes. Project away the last axis. A nonempty line in the projection inherits a strict majority by taking one lift of one of its points and varying the line coordinate in the original set. The projection is therefore connected by induction, with the one-axis case immediate. The last-axis fibres above adjacent projected points intersect in a common last-coordinate value by strict majority. Consequently each step in a projected path lifts after a possible change within the current fibre. This proves connectivity.

On each nonempty line the corresponding vectors are collinear over the reals. Connectivity along nonzero entries propagates this relation, proving the slice claim.

Now retain just two fixed symbols in every qutrit coordinate. Along a three-entry line the omitted vector belongs to the real span of the two retained vectors. This follows from the signed relation in the noncollinear case. In the collinear case a nonzero list cannot have both retained entries zero. Eliminating the omitted symbols one axis at a time preserves the entire real span. Only $2^r$ slices remain, each of real dimension at most one. The complex dimension is no larger, as claimed.

## A subspace attaining the bound

On each qutrit use the complex two-plane

$$
 \{(z_1,z_2,z_3):z_1+z_2+z_3=0\}.
$$

On each other factor use the line spanned by the uniform vector. Let $V$ be their tensor product. For any density operator supported on $V$, its positive square root annihilates the orthogonal complement of $V$. Taking its columns as Gram vectors gives a zero sum along every qutrit line and identical entries along every other line. These linear relations persist on the remaining axes under every sign transformation. All local lists therefore attain (2), giving equality in (1) throughout $V$. Its dimension is $2^r$.
