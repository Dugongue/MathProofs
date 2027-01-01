# Geometric domination in every dimension, with multiplicities

For a finite set $X\subset\mathbb R^d$, write $D^{(k)}(X)$ for the least size of $S\subseteq X$ such that every point of $X\setminus S$ lies on a line containing at least $k$ distinct points of $S$. Write $[n]=\{1,\dots,n\}$.

**Theorem.** For every fixed $d\ge3$, uniformly for integers $2\le k\le n$,

$$
D^{(k)}([n]^d)\asymp_d k^{d^2/(2d-1)}n^{d(d-1)/(2d-1)}.
$$

For $k=2$ this removes the logarithm in Alon's upper bound. For $d=3$ the order is $k^{9/5}n^{6/5}$, so the proposed exponent $7/5$ of $k$ fails. These conclusions answer Problems 15.1 and 15.2 in [*Geometric domination in lattice grids*, Hexagon 2612.07591v1](https://hexagonmath.org/pdf/2612.07591v1). The final section also answers the three-dimensional lattice polytope part of Problem 15.8 in full dimension.

The upper bound uses the short directions of Lemma 3.1 of that paper. We stop the box recursion while every side is still long and pay for several translates of a lattice only at the last level. For the lower bound, polynomial partitioning confines all but a controlled number of rich lines to a hypersurface that covers few grid points.

## Lower bound

Put $s=|S|$ for a $k$-dominating set. A nonzero real polynomial of total degree $D$ vanishes on at most $D n^{d-1}$ points of $[n]^d$. Indeed, if its degree in the last variable is $j$, the leading coefficient has degree at most $D-j$. Induction bounds the number of exceptional fibers by $(D-j)n^{d-2}$, and every other fiber contains at most $j$ zeros. The base case is the univariate root bound.

In particular, $s\ge\binom{k-1+d}{d}$. Otherwise some nonzero polynomial of degree at most $k-1$ vanishes on $S$ by linear algebra. Its restriction to each line with at least $k$ points of $S$ vanishes identically. This gives a polynomial vanishing on the entire grid, impossible since $k\le n$.

### Counting rich lines away from a hypersurface

We use the [Guth–Katz polynomial partition theorem for points](https://arxiv.org/pdf/1410.8871#page=1). For any integer $D\ge1$ there is a nonzero polynomial $P$ of degree at most $D$ such that every connected component of $\mathbb R^d\setminus Z(P)$ contains at most $C_d s/D^d$ points of $S$.

Here is the argument. Any $m$ finite point sets can be simultaneously bisected by the signs of one nonzero polynomial of degree $O_d(m^{1/d})$, allowing points on its zero set to go uncounted. Choose a polynomial space of dimension $m+1$ in this degree range, possible by counting monomials. On its coefficient unit sphere, form the odd continuous map to $\mathbb R^m$ whose coordinate for each set is the sum over its points $u$ of

$$
\max(-1,\min(1,P(u)/\varepsilon)).
$$

Borsuk–Ulam gives a zero. Taking a convergent subsequence as $\varepsilon\downarrow0$ gives a unit polynomial with at most half of each set on either strict side. Indeed, points of strictly positive limiting value eventually contribute $1$ each, and the others contribute at least $-1$, with the analogous argument for negative values.

Bisect the strict sign classes successively, using one polynomial at stage $i$ for at most $2^i$ classes, starting with $i=0$. After $t$ stages the product has degree at most $A_d 2^{t/d}$ by geometric summation, and each component off its zero set has fixed signs, hence at most $s/2^t$ points. Taking the largest $t$ allowed by $A_d 2^{t/d}\le D$ gives the partition estimate. For bounded smaller $D$ use the constant polynomial and enlarge $C_d$.

For $k\ge4$ take $D=\lfloor k/4\rfloor$. Each line containing at least $k$ points of $S$ and not contained in $Z(P)$ has at most $D$ points on $Z(P)$. The remaining points lie on at most $D+1$ open intervals of the line off $Z(P)$. Consecutive points of $S$ within each such interval supply at least

$$
(k-D)-(D+1)\ge k/4
$$

unordered pairs in common components altogether. Summing over components, the available pairs number at most $C_d s^2/(2D^d)$, and each pair determines just one line. Therefore at most $O_d(s^2/k^{d+1})$ such lines lie outside the family contained in $Z(P)$. For $k=2,3$ the same estimate follows by counting all pairs and taking $P=1$.

### Counting directions

Assume $s<n^d/4$, since otherwise the desired bound follows from $k\le n$. At least $n^d/2$ points remain outside $S\cup Z(P)$, and they must be covered by the lines just counted.

Give each line its primitive integer direction up to sign. A direction of sup norm $h$ contributes at most $s/k$ parallel rich lines. Each meets the grid in at most $1+(n-1)/h\le2n/h$ points, since successive lattice points differ by the primitive direction and $h\le n-1$. There are $O_d(h^{d-1})$ directions at height $h$ by counting the boundary of an integer cube. Splitting at $H=\max(1,s^{1/d}/k)$ gives

$$
n^d\ll_d \frac{sn}{k}H^{d-1}
       +\frac{s^2 n}{k^{d+1}H}.
$$

The first term sums the direction bound up to $H$. The second uses the total rich-line bound above $H$. Since $s\gg_d k^d$, we have $H\asymp_d s^{1/d}/k$. Thus $n^{d-1}\ll_d s^{(2d-1)/d}/k^d$, as required.

## Upper bound

Write

$$
x=n/k,\qquad b=\frac{d-1}{2d-1},\qquad
W(B)=k^d\left(\frac{V(B)}{k^d}\right)^b
$$

for a lattice box $B$ of $V(B)=\prod_i a_i$ points, a product of intervals of $a_i$ consecutive integers. The target is $O_d(W([n]^d))$. For bounded $x$ take the entire grid. In the rest of the proof $x$ is sufficiently large in terms of $d$ alone.

Choose $0<\delta<1/4$ with $2d\delta^b\le1/2$. Starting with the cube, at each stage form $2d$ children, one at each end of each axis. The child at an end of axis $i$ consists of the first or last $\lfloor\delta a_i\rfloor$ layers in that coordinate with all other intervals unchanged. Overlaps are harmless. The sum of the children's weights is at most $W(B)/2$.

Stop at depth $L=\lceil\log_2(\log x)\rceil$, with natural logarithm inside. Up to this depth,

$$
x(\delta/2)^L\le a_i/k\le x.
$$

Indeed the lower endpoint tends to infinity, so at each step the floor leaves at least a $\delta/2$ fraction of the side. Thus uniformly over all boxes, $a_i/k=x^{1+o(1)}$ as $x\to\infty$.

Choose a fixed $c>0$ so small that $(2c)^{2d-1}<\delta^d$. For each box choose a prime $p$ by Bertrand's postulate with

$$
c(V(B)/k^d)^{1/(2d-1)}\le p\le 2c(V(B)/k^d)^{1/(2d-1)}.
$$

Put $r_i=\lfloor\delta a_i/(kp)\rfloor$ and $R=\prod_i r_i$. Uniformly,

$$
p=x^{d/(2d-1)+o(1)},\qquad r_i=p^{1-1/d+o(1)},\qquad
R\asymp_d p^{d-1}.
$$

The last estimate follows by multiplying the unfloored quantities, each of which tends to infinity. In particular $1\le r_i<p$, and

$$
\prod_i(r_i+1)>\delta^d V(B)/(kp)^d>p^{d-1}.
$$

Any translate of $p\mathbb Z^d$ restricted to $B$ costs at most $\prod_i(1+a_i/p)\ll_d V(B)/p^d\ll_d W(B)$.

### Interior points

At each nonterminal box include $B\cap p\mathbb Z^d$. For $Q$ outside the children and not already selected, its residue $\bar Q$ is nonzero. Project $\prod_i\{0,\ldots,r_i\}$ into $\mathbb F_p^d/\langle\bar Q\rangle$. The pigeonhole principle gives a difference $v$ of distinct vectors with $\bar v=\sigma\bar Q$ for some nonzero scalar $\sigma$, since $r_i<p$. Each of $Q+tv$ for $1\le t\le kp$ belongs to the box because the distances to both ends in coordinate $i$ are at least $\lfloor\delta a_i\rfloor\ge kp r_i$. Exactly $k$ of these points have $t\equiv-\sigma^{-1}\pmod p$, so are selected.

### Many directions in a prescribed orthant

For terminal boxes we show that the vectors in $\prod_i[r_i]$ represent $\gg_d p^{d-1}$ distinct one-dimensional subspaces modulo $p$. Changing any coordinate signs preserves this conclusion.

For $\lambda\in\mathbb F_p^\times$, let $\ell_\lambda$ be the shortest nonzero sup norm in the lattice of pairs $(u,w)\in\mathbb Z^2$ with $w\equiv\lambda u\pmod p$. Two vectors in $\{0,\ldots,\lfloor\sqrt p\rfloor\}^2$ agree under $(u,w)\mapsto w-\lambda u$ modulo $p$, so $\ell_\lambda\le\sqrt p$. For $1\le T<p$ there are $O(T^2)$ scalars with $\ell_\lambda\le T$ since any witnessing pair has $u\not\equiv0\pmod p$ and determines the scalar.

Write $N_\lambda(r)$ for the number of lattice pairs in $[r]^2$. We have

$$
N_\lambda(r)\ll r^2/p+r/\ell_\lambda.
$$

It vanishes for $r<\ell_\lambda$. Otherwise, the determinant of a shortest vector and a counted pair is a multiple of $p$ of magnitude at most $2r\ell_\lambda$. Each fixed determinant restricts the pairs to a line on which they are separated by at least $\ell_\lambda$ in sup norm. Multiplying $O(1+r\ell_\lambda/p)$ by $O(r/\ell_\lambda)$ proves the estimate.

The number of ordered pairs representing the same subspace equals

$$
\sum_\lambda\prod_i N_\lambda(r_i)
\ll_d \frac{R^2}{p^d}
\sum_\lambda\prod_i\left(1+\frac{p}{r_i\ell_\lambda}\right).
$$

The final sum is $O_d(p)$. Indeed, summing by dyadic ranges of $\ell_\lambda$ gives

$$
\sum_\lambda \ell_\lambda^{-j}
\ll_d
\begin{cases}
\sqrt p & j=1,\\
\log p & j=2,\\
1 & 3\le j\le d.
\end{cases}
$$

In the expansion, a term using $j$ nonconstant factors has coefficient $p^{j/d+o(1)}$ before that sum. For $1\le j<d$ the product is $o(p)$ since $d\ge3$. For $j=d$ the coefficient is $p^d/R=O_d(p)$, and the constant term contributes $p-1$. The collision count is therefore $O_d(R^2/p^{d-1})$. Cauchy–Schwarz gives the asserted number of directions.

### Terminal boxes and total cost

For a point $Q$ choose signs toward the farther ends of the coordinate intervals. Every vector $v$ in the corresponding signed product satisfies $Q+tv\in B$ for $1\le t\le kp$, because $kp r_i\le\delta a_i\le(a_i-1)/2$.

Choose $z$ uniformly modulo $p$ in $d$ coordinates. With probability at least a constant $\eta_d>0$, the residue $z-\bar Q$ is a nonzero multiple of one of the signed vectors. Indeed, each represented subspace supplies $p-1$ distinct nonzero residues disjoint from those of the other subspaces. On success the translate $z+p\mathbb Z^d$ contains $k$ of the indicated points on a line through $Q$.

Success depends only on $\bar Q$ and the chosen signs. With $m$ independent translates the probability that any of the at most $2^d p^d$ cases fails is at most $2^d p^d(1-\eta_d)^m$. Taking $m=O_d(\log p)$ makes this less than one. Hence each terminal box admits a covering at cost $O_d(W(B)\log x)$.

At level $j$ the sum of weights is at most $2^{-j}W([n]^d)$. Thus the union of all selected sets has size

$$
\ll_d W([n]^d)\left(\sum_{0\le j<L}2^{-j}+2^{-L}\log x\right)
\ll_d W([n]^d).
$$

Every point is covered at a nonterminal stage or belongs to a terminal box, completing the proof.

## Lattice polytopes

For every fixed full-dimensional lattice polytope $P\subset\mathbb R^d$ with $d\ge3$,

$$
D^{(2)}(nP\cap\mathbb Z^d)\asymp_P n^{d(d-1)/(2d-1)}.
$$

For the lower bound the set contains $\gg_P n^d$ points, since $P$ contains a cube of positive side length. It lies in a translate of a grid of side $O_P(n)$. Counting directions as above with $k=2$ and the elementary bound $\binom{s}{2}$ on lines gives the stated lower bound.

For the upper bound, cover $P$ by finitely many full-dimensional simplices with vertices among its vertices. Such a cover follows by writing points as convex combinations, eliminating affine dependencies among the vertices with positive coefficients, then extending to an affine basis if necessary.

Fix one simplex and a vertex $u$ and let $A$ be the matrix of edge vectors from $u$ to the other vertices. Write a point of the dilated simplex as $nu+At$ with $t_i\ge0$ and $\sum_i t_i\le n$. Each point admits a choice of $u$ with barycentric weight at least $1/(d+1)$, so we need only cover $\sum_i t_i\le n-n/(d+1)$ for each choice. For lattice points the vector $t$ lies in $A^{-1}\mathbb Z^d$, a union of finitely many cosets $\theta+\mathbb Z^d$ with $\theta\in[0,1)^d$, since $A^{-1}$ is rational.

For each coset write $t=\theta+m$, where $m\in\mathbb Z_{\ge0}^d$. Group each coordinate of $m$ into consecutive blocks of length $q=\lfloor n/(d(d+1))\rfloor$ starting at zero, for sufficiently large $n$. Keep every product of blocks meeting the required region in that coset. Throughout such a product, the coordinate sum of $t$ increases from a witnessing point by at most $d(q-1)\le n/(d+1)$, so all its images remain inside the dilated simplex. There are $O_P(1)$ products because $q\asymp_d n$. Each maps to an invertible affine image of $[q]^d$ consisting of lattice points, hence can be dominated by the cube theorem. Taking their union proves the claim.

This gives order $n^{6/5}$ for full-dimensional lattice polytopes in three dimensions. Full dimension matters, since a lattice segment with at least two grid points is dominated by its endpoints. The assertion about arbitrary planar convex bodies in Problem 15.8 is separate.
