# How often a constraint system has a rational witness over a finite field

A dimension count over the algebraic closure alone can miss all rational witnesses. For the simultaneous tests of [Logic, Section 1](Logic.md) we can compute the order of the **actual** success probability by a second moment. With a strict dimension margin we can decide a typical instance before seeing its coefficients, and with an additional fibre hypothesis we get a leading constant even for rare events.

## 1. Statement

Fix data over a finite field, and take $q$ through powers of its size. Let $X$ be geometrically integral and projective. Use morphisms $\phi_i:X\to\mathbf P(V_i)$ and closed nonempty cones $C_i\subseteq W_i$. All dimensions are geometric. Write $c_i$ for the codimension of $C_i$. Assume that each cone has at least one geometrically integral component of top dimension defined over the ground field. Define

$$
 \rho(J)=\dim\phi_J(X),\quad
 c(J)=\sum_{i\in J}c_i,\quad
 d(J)=c(J)-\rho(J),\quad
 \delta=\max_J d(J).
$$

The empty set has deficiency zero. Draw the linear maps $A_i:V_i\to W_i$ independently and uniformly over $\mathbf F_q$. Success means that **one** $x\in X(\mathbf F_q)$ satisfies every $A_i\phi_i(x)\in C_i$, using any nonzero vector representative.

**Theorem.**

1. The probability of success is $\Theta(q^{-\delta})$.
2. If every nonempty $J$ has $d(J)\le -a$ for a positive integer $a$, the failure probability is $O(q^{-a})$. On a fixed dense open of $X$ the solution count divided by its expectation converges to one in mean square with error $O(q^{-a})$ for the mean squared deviation.
3. Suppose the maximum is attained by a unique nonempty set $K$. Assume that the cones indexed by $K$ each have just one geometric top component and that the generic fibre of $X\to\phi_K(X)$ is geometrically integral. Then
$$
 \Pr(\text{success})=q^{-\delta}(1+O(q^{-1/2})).
$$
With conditional probability tending to one, every successful rational choice gives the same tuple of images on $K$.

In particular for **any product of projective spaces with observations given by Segre embeddings of arbitrary subproducts**, the fibre assumption is automatic. These conclusions also work through growing characteristics for these product data and fixed determinantal tests below. Constants then depend on the fixed dimensions and number of tests.

## 2. Collision calculation

We use [Lang–Weil](https://doi.org/10.2307/2372655) and the elementary upper bound $O(q^b)$ for a bounded-degree set of dimension at most $b$ in fixed ambient dimension. For the latter one may cover by affine charts and induct on dimension over geometric components. Slice each positive-dimensional component by a nonconstant coordinate, using the degree bound on the sum of the degrees of the components of each hyperplane section. Points of a zero-dimensional set are bounded by its degree. The same estimates hold uniformly for varieties of bounded presentation in fixed projective or affine coordinates. For Lang–Weil on an open set take its closure and subtract the lower-dimensional boundary.

For a single evaluation the success probability is
$$
 p_i=|C_i(\mathbf F_q)|/q^{\dim W_i}\asymp q^{-c_i}.
$$
This uses a top component for the lower bound. For a unique top component the leading coefficient is one with relative error $O(q^{-1/2})$. For a set $J$, any solution produces a rational point in the joint image. There are $O(q^{\rho(J)})$ candidates and each passes the tests in $J$ with probability $\prod_{i\in J}p_i$. The union bound at a maximizing $J$ gives the upper bound in part 1.

Write $D=\dim X$. Remove from $X$ the inverse images of the closed loci where any joint projection has fibre dimension greater than $D-\rho(J)$. This leaves a fixed dense open $U$ by the fibre dimension theorem and properness. For a fixed $x\in U(\mathbf F_q)$, the number of $y\in U(\mathbf F_q)$ with $\phi_J(y)=\phi_J(x)$ is $O(q^{D-\rho(J)})$. The relevant fibres have bounded presentations, from the fixed maps. Put $N=|U(\mathbf F_q)|\asymp q^D$, $p=\prod p_i$, and let $Z$ count successes in $U$.

For a pair $x,y$ let $J$ be exactly the indices of coincidence of the observed lines. On every other index the two representing vectors are independent, so their images under a uniform linear map are independent uniform vectors. On $J$ the two tests coincide. The pair probability is therefore $p^2/\prod_{i\in J}p_i$. In particular pairs with empty $J$ give zero covariance. Summing over the remaining pairs gives

$$
 \frac{\operatorname{Var}Z}{(\mathbf E Z)^2}
 \ \ll\ \sum_{J\ne\varnothing} q^{c(J)-\rho(J)},
 \qquad \mathbf E Z=Np .
$$

Cauchy–Schwarz gives $\Pr(Z>0)\ge(\mathbf E Z)^2/\mathbf E Z^2$, proving part 1. Chebyshev gives part 2. Over products with Segre observations one can take $U=X$, since all the fibres have the expected dimensions.

## 3. A unique maximizing subset

Let $Y=\phi_K(X)$ with its reduced structure and $r=\dim Y$. It is geometrically integral. Shrink to a dense open $V$ of $Y$ so the projections to each $J\subseteq K$ have the generic fibre dimensions at points coming from $V$. Require also that over each $v\in V$ the fibre $X_v$ be geometrically integral of dimension $D-r$ and that, for $I$ disjoint from $K$, the image of $X_v$ under $\phi_I$ have dimension $\rho(K\cup I)-r$. This is possible by generic flatness and constructibility of geometric integrality, and by applying generic fibre dimension to the projections of the joint images onto $Y$. The images in the last assertion are the indicated fibres set-theoretically by properness.

The expected number of passing $K$-tuples in $V(\mathbf F_q)$ is $q^{-\delta}(1+O(q^{-1/2}))$. Outside $V$ their expected number is $O(q^{-\delta-1})$. For distinct tuples in $V$ the coincidence set is a proper subset $J\subsetneq K$. The collision estimate, now including the empty set, bounds the expected number of ordered distinct passing pairs by

$$
 O\left(q^{-2\delta}\sum_{J\subsetneq K}q^{d(J)}\right)
 =O(q^{-\delta-1}).
$$

The first two inclusion-exclusion bounds therefore give the asserted leading term for existence of a passing $K$-tuple, with multiple tuples negligible.

For each such $v$ in the good open the remaining coefficients are still independent of the $K$ tests. For nonempty $I$ disjoint from $K$ their deficiency on $X_v$ is $d(K\cup I)-d(K)\le-1$. Part 2 applies uniformly. Indeed the fibres and maps are from fixed presentations. In the collision proof the exceptional high-dimensional fibres can be removed uniformly by restricting to the open of the joint image where the fibres of $X\to\phi_{K\cup I}(X)$ have the generic dimension, for every $I$. Each inverse image is dense open on the generic $K$-fibre, hence on all fibres over a further shrink of $V$ by constructibility and integrality. The resulting open fibres have bounded presentations. Thus a passing tuple fails to extend with probability $O(1/q)$. Multiplying by the expected number of passing tuples proves part 3.

## 4. An exact exponent for adaptive matrix tests

Take the product and Segre observations above. Test $i$ evaluates to $\ell_i$ matrices of shape $m_i\times n_i$, with $m_i\ge n_i>r_i\ge0$. Require every linear combination to have kernel dimension at least $n_i-r_i$. Equivalently an adversary chooses the coefficients of the combination after seeing the shared parameters and one may then choose the kernel plane. For $q>r_i+1$ all rational combinations suffice to detect the geometric condition, since the minors as polynomials in the coefficients have degree at most $r_i+1$ and interpolation applies. A rational matrix of deficient rank has a rational kernel plane.

By [Logic, Theorem 2](Logic.md) the costs are $c_i=(\ell_i m_i-r_i)(n_i-r_i)$ and the stacked common-kernel locus always supplies a geometrically integral component of that codimension. The actual probability is thus of order $q^{-\delta}$, also when each kernel must be chosen in advance. For $m_i>n_i$ the top component is unique. In fact when all matrices are strictly tall, **conditional on adaptive success**, with probability $1-O(1/q)$ there is a choice with precommitted kernels. To see this last assertion, simply comparing leading exponents is insufficient. Couple all tests using the same coefficients. For any test with an adaptive value outside the common-kernel cone, the exceptional value lies in a closed cone of codimension at least $c_i+1$ after taking closure, by uniqueness of the top component. If $i$ lies in a maximizing subset, the union bound on that subset costs an additional power of $q$. For an index outside every maximizing subset a different argument is needed.

Indeed take the union $K$ of all maximizing subsets. It is maximizing by submodularity of $\rho$ (the rank of a union of coordinate lists in an algebraic matroid) and additivity of $c$. For $i\in K$ the preceding bound shows that with probability $1-O(q^{-\delta-1})$ no passing rational $K$-tuple has an exceptional value. Given a passing rational $K$-tuple, all remaining observed parameters are free on the product of unobserved factors. This uses the Segre embedding, whose inverse on its image recovers the individual rational points. The remaining maps, restricted at that tuple, give independent uniform linear maps on the remaining tensor factors, by linear restriction along injections. Their costs for precommitted kernels satisfy strict inequalities since $K$ is the largest maximizer. Part 2 gives failure probability $O(1/q)$ conditionally on any such tuple. Sum over its expected count $O(q^{-\delta})$. This also covers empty $K$, for which the single empty tuple passes. Dividing by part 1 proves the conditional claim. It concerns existence of some successful choice with precommitted kernels, allowing the shared parameters to change.
