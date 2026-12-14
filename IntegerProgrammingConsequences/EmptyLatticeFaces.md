# Empty lattice polytopes with nearly as many facets as the upper bound theorem allows

An empty lattice polytope has lattice vertices and contains no other lattice points. Let $F(r)$ be the maximum number of facets of such a polytope in dimension $r$.

**Theorem 1.** As $r$ tends to infinity,

$$
\log_2 F(r)=\tfrac12r^2+O(r\log r).
$$

The same estimate holds for the maximum total number of faces. Both lower bounds hold even if the number of vertices must be exactly $2^r$, the parity maximum.

Indeed, vertices in one parity class would have a lattice midpoint, so there are at most $2^r$ vertices. The [upper bound theorem of McMullen](https://doi.org/10.1112/S0025579300002850) bounds the number of facets by the cyclic polytope value on $2^r$ vertices, at most $2^{r^2/2+O(r)}$. Since the cyclic polytope is simplicial, its total face count is at most one plus $2^r$ times its number of facets. The same theorem bounds each face count of the original polytope by the cyclic one. We prove the lower bound.

## 1. A configuration meeting every parity class

Let $s=\lceil\log_2 r\rceil$, $d=r-s-4$ and $k=\lfloor d/2\rfloor$. Take $r$ sufficiently large. Use a group of points for each binary vector $x$ of length $s$, identified with an integer $X$ from $0$ to $2^s-1$.

Within a group take all bits $b_0,\ldots,b_d$ and $z_2,z_3,z_4$. Define

$$
T=\sum_{j=0}^d2^j b_j,\qquad W_i=T^i+(-1)^i z_i\quad (i=2,3,4),\qquad
b=(b_1,\ldots,b_d)^{\mathsf T}.
$$

Call a point active when $z_2=z_3=z_4=0$. Choose an integral unimodular $d$ by $d$ matrix $G_X$ for each group and a positive integer $M$. The global coordinates are

$$
(x,T,W_2,W_3,W_4,Y_1,\ldots,Y_d),
$$

where

$$
Y_j=(G_X b)_j + M^3 X^j
+ M^2 j X^{j-1}T
+ M\binom j2 X^{j-2}W_2 .
$$

Omit the last term for $j=1$. Let $P$ be the convex hull. It is full dimensional. At fixed $x$, the change from $(b_0,b,W_2,W_3,W_4)$ to the new coordinates is integral affine unimodular. The local points span this whole fiber since the bits $b_0,b$ run over the cube and the three $W$ coordinates vary independently at fixed bits. The $x$ coordinates span their own space.

Any lattice point of $P$ must have binary $x$, so all points in a convex representation of it have the same $x$. Inverting the change of coordinates forces the bits $b_0,b$ to be integral, so those bits too are constant throughout the convex representation. For fixed bits each $W_i$ is in a unit interval with integral endpoints and hence must also be an endpoint. Thus the lattice points are precisely our $2^r$ points, each a vertex since the same argument applies to its convex representations.

## 2. Exposed sets using distinct groups

For any fixed choice of the matrices, all sufficiently large $M$ have the following property. Every nonempty set of at most $k$ active points in distinct groups is the full vertex set of an exposed face.

Fix such a selection of $h$ points with parameters $(X_i,T_i)$ and set

$$
a_i=X_i+T_i/M,\qquad H(Z)=\prod_{i=1}^h(Z-a_i)^2.
$$

For a polynomial $Q(Z)=\sum_{j=0}^d Q_jZ^j$ let $\mathcal L(Q)=M^3Q_0+\sum_{j\ge1}Q_jY_j$. The degree of $H$ is at most $d$. Its coefficients stay bounded as $M\to\infty$, with $r$ and the matrices fixed. Taylor expansion gives, uniformly on this finite configuration,

$$
\mathcal L(H)
= M^3 H(X+T/M)+\tfrac12 M H''(X)z_2+O(1).
$$

Use the form

$$
\mathcal L(H)-W_3+W_4+g_0+\sum_{j=1}^{h-1} g_jY_j/M^3.
$$

Choose the $g_j$ to make its value zero at the selected points. The right sides stay bounded by the Taylor formula there, and the coefficient matrix tends to a Vandermonde matrix at distinct $X_i$. Thus the correction exists and remains bounded throughout the configuration.

In an unselected group the main term has order $M^3$ with positive leading coefficient. At a selected group $X_i$, we have $H''(X_i)\to 2\prod_{l\ne i}(X_i-X_l)^2>0$. For $T\ne T_i$ the first term in the Taylor formula grows at least linearly in $M$, by the factor $(T-T_i)^2/M^2$ and separation from the other roots. The second term also grows positively when $z_2=1$. If $T=T_i$ and $z_2=0$, the only difference from the selected point is exactly $z_3+z_4$ in the form. Thus it is strictly positive off the selected points. There are finitely many selections, so one large $M$ works for all.

We record a further property useful for toric homology enumeration. Within one group every pair of active points is exposed as well. For distinct nonnegative labels $a,b$ use $(T-a)^2(T-b)^2$ on the active points, replacing powers $T^i$ by $W_i$ for $i=2,3,4$. Their coefficients are $a^2+4ab+b^2,-2(a+b),1$. The alternating signs in the definition of $W_i$ ensure that every inactive point has strictly positive value. Add a large multiple of Hamming distance in $x$ from the chosen group to ensure positivity elsewhere.

## 3. Ensuring many distinct facets

Fix $k$ distinct groups whose binary labels affinely span $\mathbb R^s$, possible since $k\ge s+1$ for large $r$. By Section 2 every choice of one active vertex in each of them spans a proper face. There are

$$
2^{(d+1)k}=2^{r^2/2-O(r\log r)}
$$

such choices. We choose $G_X$ so that each facet contains at most $2^{O(r)}$ choices.

Here is the generic property we need. Choose $d+4$ differences of active points, each difference taken within one of the fixed groups. Require that at most $d-1$ differences come from any one group, and that within each group their differences in $b$ are linearly independent. Form the $(d+4)$ by $4$ matrix $U$ of their differences in $T,W_2,W_3,W_4$, and the $(d+4)$ by $d$ matrix $V$ of their differences in $Y$. We require

$$
\operatorname{rank}[U\ V]=\operatorname{rank}U+d
$$

for every such choice and all sufficiently large $M$.

To prove existence, first put $M=0$ formally. Then the rows of $V$ are transposes of $G_X$ times the respective differences in $b$. Over the reals we can prescribe their images in each group as any independent list of the same length, even imposing determinant one on $G_X$, since the lists have length less than $d$. A generic real matrix $V$ has this independence in every group and adds $d$ independent columns modulo the columns of $U$, since $\operatorname{rank} U\le4$. Thus a suitable minor for each choice is a nonzero polynomial on a product of real special linear groups.

For clarity we justify simultaneous integral choices. Each individual witness tuple of real matrices can be written as products of elementary transvections by Gaussian elimination. For each group concatenate all such words of transvections over the finitely many witnesses, with a separate real parameter in every transvection. This parameterization contains every witness by setting the unused parameters to zero. The product of the chosen minor polynomials in these parameters is therefore a nonzero polynomial. It is nonzero at some integral tuple, by induction on the number of variables using the univariate root bound. This gives integral unimodular matrices satisfying all tests at $M=0$. For those matrices the minors are polynomials in $M$ with nonzero constant terms. All remain nonzero for sufficiently large $M$, as required.

Now consider a facet containing at least one choice of vertices from the fixed groups. Write its supporting equation in the coordinates above. If the coefficients on $Y$ vanish, some coefficient among $T,W_2,W_3,W_4$ is nonzero because the fixed $x$ labels affinely span. On active vertices within each group the equation is then a nonconstant polynomial in $T$ of degree at most four. There are at most $4^k$ choices in the facet.

Otherwise let $d_i$ be the affine dimension of the $b$ vectors of active facet vertices in fixed group $i$. If $\sum_i\min(d_i,d-1)\ge d+4$, choose $d+4$ differences as in the rank property. The supporting equation gives a nontrivial linear combination of columns of $V$ in the span of $U$, a contradiction. Therefore $\sum_i d_i\le d+3+k$. An affine space of dimension $d_i$ contains at most $2^{d_i}$ binary vectors, by projecting injectively onto independent coordinates. Each such vector permits at most two values of $b_0$. Thus the number of choices in the facet is at most

$$
2^{\sum_i(d_i+1)}\le 2^{d+3+2k}.
$$

Every proper face belongs to a facet. Dividing the total number of choices by the larger of these two bounds proves Theorem 1.
