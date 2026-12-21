# Arbitrary prescribed products with simultaneous exclusion of all lower-order interactions

We strengthen the construction in [Independent multipliers](IndependentMultipliers.md). A single set of excluded multipliers will work for every countable list of real targets, with any prescribed number of factors per target. In each factorization one can use every polynomial omitting at least one factor, even in combination with the other factorizations. The complete products can be arbitrary real numbers.

**Theorem.** In the independent multipliers theorem one can arrange the following additional property of the same field $K$ and multiplier space $G$. Given **any** sequence of nonzero real numbers $t_b$ and integers $d_b\ge2$, there are nonzero factors $z_{b,1},\ldots,z_{b,d_b}$ such that

$$
 \prod_{i=1}^{d_b} z_{b,i}=t_b .
$$

Whenever $S$ is a set of coordinates containing no complete block $\{(b,1),\ldots,(b,d_b)\}$, one has
$$
 K[z_{b,i}:(b,i)\in S]\subseteq G.
$$
Even the $K$-linear span of all these rings lies in $G$. The factors with $i<d_b$ can be chosen jointly algebraically independent over $K(t_1,t_2,\ldots)$. For any fixed $k$ of those free factors the set of attainable $k$-tuples has Hausdorff dimension $k$, even with this algebraic independence requirement.

For instance, every real $t\ne0$ has infinitely many factorizations $t=x_b y_b$ so that, after independently choosing $x_b$ or $y_b$ at each index, the entire polynomial ring on the selected numbers consists of admissible multipliers. This holds for all the choices at once. With the compact exhaustion in the proof, the exclusion of translated tails permits varying these choices from term to term for polynomials on any fixed finite collection of the factors, of bounded degree and with coefficients in a fixed compact level of the field, provided the resulting multipliers have a common positive lower bound in absolute value.

There is no statement that a complete product is excluded. In fact even the weaker assertion that every complete product in the theorem belongs to $G$ would force $G=\mathbb R$.

## The exponents that survive restriction to the fibres

Use a countable supply of blocks, infinitely many of each length $d\ge2$, in a fixed order beginning with a pair. In the compact space
$$
 \mathcal Z=\prod_b [1,2]^{d_b}
$$
call an exponent array $\nu$ admissible if its entries are nonnegative integers with finite support and their minimum in each block is zero. Use the monomials $Z^\nu$ with these exponents. The zero array gives the constant one.

For a vector of targets $\tau_b\in[2,5/2]$ parametrize the corresponding product fibres by free coordinates $X_{b,i}$ for $i<d_b$ and put
$$
 Z_{b,i}=X_{b,i}\quad(i<d_b),\qquad
 Z_{b,d_b}=\tau_b/\prod_{i<d_b} X_{b,i}.
$$
Take each $X_{b,i}$ in the interval $[(7/5)^{1/(d_b-1)},(3/2)^{1/(d_b-1)}]$, so all entries are inside $[1,2]$. Use normalized coordinates in $[0,1]$ for these intervals by increasing affine rescaling.

A monomial restricts to a Laurent monomial in the free coordinates with exponents
$$
 \nu_{b,i}-\nu_{b,d_b}\quad(i<d_b)
$$
and coefficient $\prod_b \tau_b^{\nu_{b,d_b}}$. The exponent map is injective on admissible arrays. Indeed the differences determine each row up to adding a constant, and the minimum fixes that constant. In particular, every nonconstant admissible monomial remains nonconstant, and every linear combination of such monomials is either identically zero for all targets or nonconstant for each target. The latter conclusion uses the nonvanishing of every $\tau_b$.

## Changes to the construction

Use the field construction and the requests of [Independent multipliers](IndependentMultipliers.md). When shrinking the intervals for the compact generator set $H$ of the field, also require Hausdorff dimension zero for every finite power $K^a$. Concretely include in the stage $m$ small-cover requirement all tuples of length at most $m$ of the first $m$ coefficient maps on products of the current children, using independent inputs. These are finitely many continuous maps on compact domains. Shrinking the finitely many children about their centres without moving the centres gives arbitrarily small covers of their images, as in that construction. The separation used for packing dimension is preserved.

Replace the powers $z^e$ at level $j$ by all admissible monomials of total degree at most $j$ in the first $j$ blocks, evaluated at $Z$ in a compact set $\mathcal P\subseteq\mathcal Z$ to be specified. In defining $G_j$, allow the at most $j$ summands to use different $Z\in\mathcal P$. The bounds on monomials remain $2^j$. Thus the rounding of coefficients, the finite list of constant terms and the upper bound $U$ on multipliers work as before. In each row impose
$$
 \|\lambda_i a_k c Z^\nu\|_{\mathbb R/\mathbb Z}\le\alpha
 \quad(k<i,\ c\in D,\ Z\in\mathcal P)
$$
for every nonconstant monomial at this level, with $D,\lambda_i,a_k,\alpha$ as in that proof. Define $\mathcal P$ by all these closed conditions. The finite lists have grown, but the bounds for the later coordinates of a single displacement still use at most $j$ summands. The random cube test is unchanged. Each $G_j$ is compact by compactness of $\mathcal P$, and their union is a $K$-vector space.

## A common construction on every product fibre

Order the frequency rows by $h$ as in the original proof. At a given row the vector $V$ of functions $a_k c Z^\nu$ has a known finite length $D_h$. Write $\alpha_h$ for the current tolerance. Over any fixed positive-volume rectangular box of the relevant free coordinates, all sufficiently large $\lambda$ give
$$
 \|\lambda V\|_\infty\le\alpha_h/2 \pmod 1
$$
on at least a fraction $c_h=\tfrac12\lceil4/\alpha_h\rceil^{-D_h}$ of the box, uniformly over the finitely many relevant targets in their compact ranges.

Here are details of uniformity. Every integral combination of coordinates of $V$ is either trivial for all target values or nonconstant for every choice by the exponent calculation. For a nonconstant combination and a sequence of frequencies tending to infinity, pass to a subsequence with convergent targets. The phases converge with their first two derivatives to a nonconstant Laurent polynomial in the original free coordinates. Some partial derivative of this limit is nonzero almost everywhere, since after clearing denominators its numerator is a nonzero polynomial. The polynomial zero-set assertion follows by induction using one-variable root counts and Fubini. Outside a set of arbitrarily small volume, finitely many disjoint grid boxes up to their boundaries suffice on which that derivative is bounded away from zero. This follows by taking fine grids in the open set where the derivative is nonzero. For all sufficiently late terms, integration by parts in the selected variable on each box gives convergence of the averaged exponential to zero. This proves uniform convergence by contradiction. The fixed trivial characters determine a common Haar limit as in the independent multipliers proof. Two independent points with that Haar law lie in a common cube of side $1/\lceil4/\alpha_h\rceil$ with probability at least $2c_h$, and their difference has the same Haar law. The continuous cutoff argument gives the stated fraction, also valid for an empty list.

Use normalized free coordinates in their natural order block by block. Start with mesh $r_0=1$. At row $h$ use the first $N_h$ free coordinates, where $N_h$ increases to infinity and includes every block used so far in full. Any coordinates added since the previous row are first subdivided into intervals of length $r_{h-1}$. Each new interval in each added coordinate receives mass equal to its length, independently of the earlier choices. Choose the frequency sufficiently large for the preceding fraction bound over every box of this finite grid. Take the next subdivision mesh $r_h$ dividing $r_{h-1}$ with $r_h<2^{-h}$ and so small that variation of each phase including the frequency across a child is at most $\alpha_h/2$, uniformly over target values. Set $C_h=\prod_{i\le h}c_i^{-1}$ and also require
$$
 C_{h+1} r \le \min\{g(r)/(30), r^{1-1/(h+1)}\}
 \qquad (0<r\le r_h).
$$
The gauge $g$ is as in the independent multipliers theorem. As there, if the current request ends at this row, determine the next request's list sizes before fixing $r_h$. They depend on the field centres and the request but not on the product-fibre grid. Frequencies have no upper constraint.

Now fix all targets. Retain the children meeting the stricter good set and split each parent's mass equally among them, so the full conditions hold throughout the retained boxes. At level $h$ every box has path mass at most $C_h r_h^{N_h}$ by the relative volume bound, including the independent subdivisions for added dimensions. Infinite paths give a probability on the fibre in $\mathcal P$. For any fixed $k$ selected free coordinates, once introduced, each mesh cell in those coordinates has path mass at most $C_h r_h^k$ by summing over the remaining coordinates. Here and below path mass counts the chosen cells and the covering estimates include all adjacent cells at endpoints. A box of side $r_{h+1}\le r\le r_h$ therefore has projected mass at most
$$
 3^k C_{h+1} r^k\le 3^k r^{k-1/(h+1)} .
$$
Thus every such projection gives zero mass to sets of dimension below $k$. Affine rescaling back to the original free variables preserves this conclusion. For the first pair the free interval has length $1/10$. The same counting argument gives mass at most $30 C_{h+1}r$ on an interval of original length $r$ when $r_{h+1}\le r\le r_h$, proving the original positive $g$-measure claim. The projection of $\mathcal P$ onto that pair's first coordinate and its projection onto the second need not coincide. Take their union for $P$ in the original statement. Both are available as degree-one monomials in the first block.

## Independence and arbitrary targets

Let $L$ be the field obtained from $K$ by adjoining the countably many prescribed targets. Each finite power of $L$ has Hausdorff dimension zero. Indeed tuples are given by countably many rational maps of finite tuples in $K$, with the targets as additional fixed constants. On compact boxes avoiding poles these maps are Lipschitz, and the domains admit countable covers by such boxes.

For a fixed finite set of $k$ free coordinates the tuples algebraically dependent over $L$ have dimension at most $k-1$. To verify this, fix a degree bound and regard polynomial coefficients as additional variables ranging in a finite power of $L$. At a root of a nonzero polynomial, some partial derivative of the polynomial, possibly of order zero, vanishes there and has a nonzero first partial derivative in one of the $k$ variables. Indeed take a nonvanishing derivative of smallest order and remove its last differentiation. Use the implicit function theorem on this vanishing equation, with coefficients also treated as variables. Countably many local Lipschitz charts suffice by second countability and restriction to smaller boxes. Their domains are subsets of a product of the coefficient set and $\mathbb R^{k-1}$. Such a product has dimension at most $k-1$ by covering bounded portions of the second factor by $O(r^{-(k-1)})$ boxes for each coefficient ball of radius $r$. Taking the countable union over degree bounds proves the assertion.

Every such dependence set has projected measure zero by the mass bounds. Removing all of them still leaves probability one, since finite coordinate selections form a countable family. If needed one can use Borel null supersets of the dependence sets. The remaining points give simultaneous algebraic independence and still have full-dimensional projections.

Finally assign the desired targets to distinct blocks of the required lengths, scaling each by a nonzero rational to land in $[2,5/2]$ and using arbitrary fixed rational targets on unused blocks. Undo the scaling on the last factor of each assigned block. This preserves all polynomial inclusions because rational coefficients belong to $K$. Monomials on any selection omitting a factor from each block are admissible, proving the theorem. $\square$

## Size of the quotient

The construction can and will make $G$ Lebesgue null. At request number $m$, enlarge $n$ if needed so that $\delta |C|<2^{-m}$ and take the second frequency so large that $|\lambda_2 a_1|>1/\delta$. For every $s\in G_j$, even for small $s$, the rounding and the first lower-triangular estimate give
$$
 \|\lambda_2 a_1(s-c)\|\le\delta\quad\text{for some }c\in C.
$$
On $[-U,U]$ these conditions cover length at most $|C|(4U\delta+2/|\lambda_2 a_1|)$. For each fixed $j$, the bound $U$ can be fixed across requests, and requests occur arbitrarily late. This proves nullity by countable union.

In fact $\mathbb R/G$ has dimension continuum over $K$. First it cannot have finite dimension. Otherwise choose representatives of a finite basis. The first coefficient in the resulting unique expansion modulo $G$ defines an additive Borel function on the line. Indeed preimages of open intervals are countable unions of compact sets, using the compact exhaustions of $G,K$ and the restriction of one coefficient to the interval. Every measurable additive function is linear over the reals. This one vanishes on $K$ and takes the value one on the first representative, a contradiction.

For each $m$, the relation of $K$-linear dependence modulo $G$ on $m$ real arguments is a countable union of closed sets. Exhaust the coefficients and the element of $G$ in the dependence equation by compact sets, normalizing one coefficient to one, and project out those compact variables. The relation has empty interior, since one independent tuple and all its translates by the dense group $G^m$ remain independent. A binary nested-interval construction gives a perfect set of independent representatives. At each level choose two disjoint closed children with interiors inside each parent, diameters tending uniformly to zero. Require every ordered tuple of distinct children to miss the first finitely many closed relations of matching arity in a common enumeration, increasing the cutoff at every level. This is possible by choosing all centres simultaneously outside finitely many closed nowhere dense sets in the product of parent interiors, then shrinking the children. Any finite list of distinct limit points eventually occupies distinct children. This proves the dimension assertion.


## Arbitrary finite tensors from ordinary multiplication

Write $\pi:\mathbb R\to\mathbb R/G$ for the quotient of $K$-vector spaces. We use no multiplication on the quotient. For every $d\ge2$ the $K$-multilinear map
$$
 (x_1,\ldots,x_d)\longmapsto\pi(x_1\cdots x_d),\qquad x_i\in G,
$$
realizes **every** finite $d$-dimensional array with entries in $\mathbb R/G$ by restriction to finite lists of inputs, with all proper partial products in $G$. More precisely, given an array $T_{i_1,\ldots,i_d}$ choose $v_{j,i}\in G$ so that
$$
 \pi\left(\prod_{j=1}^d v_{j,i_j}\right)=T_{i_1,\ldots,i_d}.
$$
The ring over $K$ generated by all the inputs from any proper subset of the $d$ modes lies inside $G$.

To see this, assign a block of length $d$ to each array entry and choose as its target a nonzero representative of that entry, using $1$ for zero. Let $v_{j,i}$ be the sum of the $j$th factors from all blocks whose $j$th index is $i$. The product expansion has exactly one term from a complete block, giving the desired representative. Every other term omits at least one factor of each block and belongs to $G$. Omitting a mode excludes every complete block even in arbitrary polynomials, which proves the ring assertion. This construction works simultaneously for any countable list of finite arrays, of possibly different orders, by using disjoint blocks.

In particular select a nonzero quotient vector and multiply it by the entries of any finite scalar tensor over $K$. This realizes arbitrary scalar tables along the corresponding one-dimensional subspace of the quotient. The conclusion describes how much freedom remains in the first product order beyond the partial operations controlled by the avoidance argument. It does not require deciding whether a particular pattern is measure universal.
