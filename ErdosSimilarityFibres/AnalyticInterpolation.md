# Simultaneous interpolation of analytic functions modulo the excluded scales

The independent choice of multipliers is compatible with a strong interpolation property. The space of multipliers can be fixed **before** either the analytic functions or their target values are given.

**Theorem.** Under the hypotheses of [Independent multipliers](IndependentMultipliers.md), there are $K,G,G_j$ with the independent exclusion of assertion 1 and the field properties there, such that the following holds. Write $\pi:\mathbb R\to\mathbb R/G$ for the quotient map of $K$-vector spaces.

Let $\Omega$ be a connected open subset of $\mathbb R^d$, $d\ge1$. Take any finite or countable family $f_1,f_2,\ldots$ of real analytic functions on $\Omega$ linearly independent over $\mathbb R$ modulo the constants. For arbitrary $T_i\in\mathbb R/G$, the solutions of
$$
 \pi(f_i(z))=T_i\quad\text{for every }i
$$
have Hausdorff dimension $d$ in every nonempty open subset of $\Omega$. For $d=1$ they also have positive measure for the prescribed gauge $g$ in each such subset. The space $G$ is Lebesgue null and proper.

For example, in any open box we can prescribe every nonconstant monomial of every degree independently modulo $G$. Taking the linear targets zero places the coordinates in $G$. Assigning the square-free mixed monomials gives arbitrary finite tensors of all orders on those coordinates, subject to equality of entries representing the same monomial. One can simultaneously prescribe the values of exponentials $\exp(a\cdot z)$ for countably many distinct nonzero vectors $a$. Indeed restrict any putative finite relation to a line on which the exponential rates are distinct and nonzero, and take enough derivatives to kill its polynomial part. The exponential terms are independent by the Vandermonde determinant. See [Partial fields](PartialFields.md) for a different conclusion about adjoining inverses and controlling infinitely many variables.

## 1. One set of homogeneous tests

Use the countable list of requests, coefficient field construction and notation in [Independent multipliers](IndependentMultipliers.md). Index requests by $m\ge1$. At each request use its $D$ of rounded field coefficients. Number its rows globally by $h$, preserving their order. Write $\lambda_h$ for the frequency, $\alpha_h$ for the tolerance, and $B_h$ for the vector of all $a_k b$ with $k$ earlier in this request and $b\in D$. For $j\ge1$ put
$$
 W_j=\{w\in[-1,1]:\|\lambda_h B_h w\|_\infty\le\alpha_h
 \text{ for every row of requests }m\ge j\}.
$$
Here the norm is maximum distance to the integers. The $W_j$ are increasing compact sets. Define $G_j$ by sums of at most $j$ terms $c w$, $c\in K_j$, $w\in W_j\cup\{1\}$. Their union $G$ is a $K$-vector space containing $K$.

For a request at level $j$ use only occurrences with $m\ge j$, keeping arbitrarily small available costs. Compute $U$ by bounding the summands using $|w|\le1$. Constant terms $w=1$ give the same finite list $C$ as before. Every remaining term obeys the required later-coordinate estimate by the definition of $W_j$ and the rounding bound. Thus the arc and cube argument gives assertion 1 unchanged. The frequency choices below are possible because that argument puts no upper limit on a frequency after previous rows are fixed.

Include an auxiliary sequence if needed. If any $G_j$ had positive measure it would contain a positive-measure compact subset bounded away from zero. Take a Lebesgue density point $x$ of a positive-measure host from assertion 1. The translate of this subset by $x$ after scaling by $u_i$ must meet the host eventually, because it has length proportional to $|u_i|$ inside an interval of radius $O(|u_i|)$ around $x$. This contradicts assertion 1 at a sufficiently large fixed exhaustion index. Hence $G$ is null.

## 2. Uniform tests on analytic families

On a closed cube with rational vertices and nonempty interior, consider tuples of $l$ analytic functions defined on a neighborhood of the cube, independent modulo constants. They are covered by countably many compact families in $C^2$ consisting of tuples analytic on the interior with the same independence property. To see this, impose
$$
 \sup|\partial^\nu f_i|\le M^{|\nu|+1}|\nu|!
$$
for all multi-indices, and require the Gram matrix of $1,f_1,\ldots,f_l$ for normalized volume on the cube to have smallest eigenvalue at least $1/M$. Each original tuple qualifies for some integer $M$ by compactness and local convergent power series, or local complex extension and Cauchy estimates. Take the closure in $C^2$. Arzelà–Ascoli applied successively to all derivatives gives compactness and the same bounds in the limit. Taylor's formula along segments shows convergence to the Taylor expansion at interior points for displacements of $\ell^1$ norm below $1/M$ staying inside the cube. The Gram bound persists. By the identity theorem, independence persists on every open subcube. Enumerate the families over all dimensions, cubes, lengths and $M$.

At row $h$ consider the first $h$ families. For any of their tuples, any real constants $t_i$, and any designated positive-volume subcube, we require a fraction at least
$$
 c_h=\tfrac12\lceil4/\alpha_h\rceil^{-L_h |B_h|}
$$
of that subcube to satisfy simultaneously
$$
 \|\lambda_h B_h(f_i(z)-t_i)\|_\infty\le\alpha_h/2
 \quad (1\le i\le l).
$$
Here $L_h$ bounds the lengths of all tuples considered and $|B_h|$ is list length. At a given row only finitely many subcubes per family will be designated.

This holds for all sufficiently large available frequencies. Every integer character tests a linear combination of $f_i-t_i$ with coefficients given by integer combinations of $B_h$. If the coefficients vanish, the constants cancel as well. Otherwise the absolute value of the oscillatory integral is independent of the $t_i$ and tends uniformly to zero. For if uniformity fails take a subsequence with the functions converging in $C^2$. The limiting combination without the constants is nonconstant and analytic on the interior. A partial derivative nonzero somewhere is nonzero almost everywhere. For the last fact on a box, slice along one coordinate. The identically zero slices of a nonzero analytic function are contained in the zero set of its evaluation at one fixed coordinate chosen so that this evaluation is nontrivial. Induction in dimension and the one-variable isolated-zero property prove the claim.

Outside arbitrarily small volume choose finitely many boxes with disjoint interiors where this derivative is bounded away from zero, by fine grid approximation in the open nonvanishing set. Integrate by parts along that coordinate on each box, using the uniform lower bound and bounded second derivatives. This contradicts failure of decay. Thus the same Haar averaging and cube difference argument as in section 3 of [Independent multipliers](IndependentMultipliers.md) applies with at most $L_h |B_h|$ coordinates. The limiting subgroup for a tuple length depends only on the integer relations among $B_h$, since the functions are independent modulo constants. This proves the uniform fraction bound.

## 3. Delayed activation of the interpolation conditions

Use nested grids on every Euclidean space with the same mesh $r_h$, starting with $r_0=1$. At row $h$ designate for each of the first $h$ families all closed cubes of the previous grid contained in its domain. After the frequency choice subdivide to a mesh $r_h$ dividing $r_{h-1}$, less than $2^{-h}$, on which every tested phase varies by at most $\alpha_h/2$ per child by the uniform first derivative bounds. This is independent of the shifts $t_i$. As in the coefficient construction, determine the next list sizes before choosing this mesh. With $C_h=\prod_{a=1}^h c_a^{-1}$ require
$$
 C_{h+1} r\le\min\{g(r),r^{1-1/(h+1)}\}\quad(0<r\le r_h).
$$
All choices up to here are independent of the interpolation data.

Now choose a closed rational cube inside the requested open region. By analytic continuation each finite initial segment of the given functions belongs on this cube to one of our families. Pick real representatives $t_i$ of the targets. Before locating the families in the enumeration, replace $f_i,t_i$ by $f_i/m_i,t_i/m_i$ for a positive integer $m_i$ greater than $\sup |f_i|+|t_i|$ on the chosen cube. The scaled tuples retain independence. Start at a row $H$ when the first segment has become available and a whole parent grid cell fits. At every row from then on test the longest initial segment of length at most $h$ whose family and all preceding segment families have appeared. In the finite case stop increasing at the last segment. Each individual condition is tested eventually at every row.

In each retained parent keep all children meeting the stricter good set for that tuple and those representatives. They occupy at least fraction $c_h$ of its volume and satisfy the inequalities with tolerance $\alpha_h$ throughout. Every limiting point $z$ satisfies the eventual inequalities for each scaled difference. Hence $(f_i(z)-t_i)/m_i\in W_j$ for some $j$ depending on $i$, by starting at a request after activation. Multiplication by $m_i\in K$ gives the desired coset.

Distribute probability equally among retained children in each parent. A level $h$ path cylinder has mass at most $C_h(r_h/r_{H-1})^d$. Counting grid cells at level $h+1$, any box of side $r_{h+1}\le r\le r_h$ has mass at most $3^d C_{h+1}(r/r_{H-1})^d$. This gives dimension $d$ and, for $d=1$, the specified gauge conclusion. $\square$

## What this permits in the similarity problem

For the scale $t$ of any proposed affine copy, one can choose $z\in G$ in any open interval with $z^2-t\in G$, by interpolating the functions $z,z^2$. This applies simultaneously to a whole list of powers with unrelated targets. It explains why elimination using only dimension or nonlinear images of the allowed multipliers is difficult. A proper null space of excluded multipliers can realize every such prescription in its quotient. The argument does not put $z^2$ in $G$ for every $z\in G$, and does not exclude all real dilations.
