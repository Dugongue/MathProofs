# Spanning lattice grids by flats of arbitrary dimension

## The result

Let $1\le k<d$, $2\le r\le n$, and $X\subseteq [n]^d$, with $[n]=\{1,\ldots,n\}$. A selection $S\subseteq X$ covers itself and all points of $X$ on a $k$-flat containing an affine copy in $S$ of the grid

$$
\{0,\ldots,r-1\}^k.
$$

The linear part of the affine map must have rank $k$. In the **ordinary problem**, a flat needs only $k+1$ affinely independent selected points. Write

$$
D=d+dk-k,\qquad a=\frac{d(d-k)}D,\qquad
b=\frac{kd^2}D,\qquad W=n^a r^b .
$$

In particular $a+b=d$.

**Theorem.** Fix $d,k$. The following bounds hold uniformly in $n,r$.

1. Covering at least $\tau n^d$ points, for fixed $\tau>0$, requires $\gg_{d,\tau} W$ selected points. In the ordinary problem the lower bound is $\gg_{d,\tau} n^a$.
2. Suppose $X$ contains all the integer points of a Euclidean ball of radius $\rho n$ contained in $[1,n]^d$, for some fixed $\rho>0$. For every integer $m\ge1$ a selection of size $O_{d,\rho}(m W)$ leaves at most $2^{-m}|X|$ points uncovered. A selection of size
   $$
   O_{d,\rho}\big(W\log(2n/r)\big)
   $$
   covers all of $X$. In the ordinary problem take $r=2$ in these upper bounds.

Thus the order for covering any fixed fraction strictly between zero and one is sharp for large $n$, even for sets with arbitrary additional points outside the ball. The conclusion applies after translation and constant rescaling of the ambient box to lattice points in dilates of any fixed full-dimensional bounded convex body.

For ordinary plane domination of the three-dimensional grid this gives

$$
c n^{3/7}\le D^{\mathrm{pl}}(n)\le C n^{3/7}\log(2n).
$$

In particular the exponent in [Ganz, Problem 15.13](https://hexagonmath.org/pdf/2612.07591v1#page=48) is exactly $3/7$. The constant-factor order of full coverage remains open here. For the stronger requirement of an affine $r$ by $r$ grid in each witnessing plane the corresponding power law is $n^{3/7}r^{18/7}$, again up to the stated logarithm for full coverage.

[Alon's lattice covering problem](https://web.math.princeton.edu/~nalon/PDFS/lattice.pdf) is the ordinary line case. The prime arrays in [Ganz](https://hexagonmath.org/2612.07591v1) and the inward direction regions in [Clawdrave](https://hexagonmath.org/2701.01424v1) motivate the construction. The additional difficulty for higher-dimensional flats is that a small determinant can coexist with a very long last successive minimum. We count and discard precisely these shapes. This permits all selected points in the nontrivial range of the construction to be placed inside a single ball, regardless of the positions of the targets.

## Rational directions

For a rational linear $k$-space $V\subset\mathbb R^d$ let $\Gamma_V=V\cap\mathbb Z^d$, let $h(V)$ be its Euclidean covolume in $V$, and write $\lambda_i(V)$ for the successive minima of $\Gamma_V$ with respect to the unit ball of $V$. We use Minkowski's second theorem in the form $\prod_i\lambda_i(V)\asymp_k h(V)$. We have $h(V)\ge1$ by the integral minors of a lattice basis.

The first bound below is a weak form of classical rational Grassmannian counting estimates, for which see [Kim](https://arxiv.org/abs/1908.01245). We include the argument for both to make the second estimate uniform in the height.

**Lemma 1.** For $H\ge1$ there are $O_d(H^d)$ spaces $V$ of height at most $H$. Among them the number with $\lambda_k(V)>A H^{1/k}$ is at most $\epsilon_d(A) H^d$ with $\epsilon_d(A)\to0$ as $A\to\infty$.

**Proof.** Group spaces by $2^{m_i}\le\lambda_i<2^{m_i+1}$ with $0\le m_1\le\cdots\le m_k$. Write $L_i=2^{m_i}$. Choose independent $v_i\in\Gamma_V$ with $\|v_i\|<2 L_i$. For each $i$ replace $v_i$ by

$$
v_i+\sum_{j<i}c_{ij}v_j,\qquad
0\le c_{ij}\le\lfloor L_i/L_j\rfloor,\quad c_{ij}\in\mathbb Z,
$$

using the original vectors on the right. These choices give distinct ordered frames of the same space, with each new vector of length at most $2k L_i$. Frames belonging to different spaces are disjoint. Counting all integer frames in these balls and dividing by the multiplicity bounds the number in the group by

$$
O_d\left(2^{d\sum_i m_i}
 2^{-\sum_{i=1}^{k-1}i(k-i)(m_{i+1}-m_i)}\right).
$$

We have $2^{\sum m_i}\le C_d H$. For fixed nonnegative gaps $m_{i+1}-m_i$, sum first over $m_1$ by a geometric series. Then the sum over the gaps converges, giving the first bound. If $\lambda_k>A H^{1/k}$ then $2^{m_k-m_1}>A/(2C_d^{1/k})$. This restricts the sum to a tail tending to zero. For $k=1$ the exceptional set is empty for large $A$. $\square$

**Lemma 2.** An affine translate of $V$ spanned by points of $[n]^d$ meets the grid in $O_d(n^k/h(V))$ points.

**Proof.** Differences from one spanning point furnish $k$ independent vectors in $\Gamma_V$ of length at most $\sqrt d\,n$. Their integral span has a fundamental parallelepiped of diameter $O_d(n)$, hence $\Gamma_V$ has covering radius $O_d(n)$. The Voronoi cells in the affine flat of the grid points there, taken for the whole translated lattice, have disjoint interiors, volume $h(V)$, and lie in a $k$-ball of radius $O_d(n)$. $\square$

## The lower bound

Write $s=|S|$. We can assume $s<\tau n^d/4$. We first bound the number of witnessing flats after discarding flats in a single hypersurface.

For $r$ sufficiently large choose $L=\lfloor c r\rfloor$, with $c>0$ sufficiently small in terms of $d,\tau$. By the [polynomial partition theorem for points](https://arxiv.org/pdf/1410.8871#page=1) there is a nonzero real polynomial $P$ of degree at most $L$ such that every component of the complement of its zero set contains at most $O_d(s/L^d)$ selected points. The zero set contains at most $Ln^{d-1}\le \tau n^d/4$ grid points. Here we use the elementary product-grid zero bound for a nonzero polynomial of total degree $L$ on a grid of side $n$. It follows by induction, splitting off the leading coefficient of degree at most $L-j$ when the last variable has degree $j$.

For each witnessing flat not contained in the zero set, take one affine copy of the required grid in it. In its coordinates the restriction of $P$ is nonzero. Of the $r^{k-1}$ axis lines in a given direction at most $L r^{k-2}$ can be identically zero when $k\ge2$, by applying the product-grid bound to one nonzero coefficient. For $k=1$ there are no such lines. These exceptional lines contribute at most $Lr^{k-1}$ unit edges meeting the zero set per direction. Each other line has at most $L$ roots and each root belongs to at most two closed unit edges. Thus at most $3kL r^{k-1}$ axis edges meet the zero set.

At each of the $(r-1)^k$ possible starting vertices consider the ordered tuple consisting of that vertex and its $k$ forward neighbors. Each edge spoils at most one such tuple. Taking $3kc<2^{-k-1}$ leaves $\gg_d r^k$ tuples lying wholly in a single component apiece, since their edges connect all their vertices. Every tuple spans its flat. The total number of ordered tuples in common components is at most $s\cdot O_d(s/L^d)^k$. Consequently the number of witnessing flats outside the hypersurface is

$$
O_{d,\tau}(s^{k+1}/r^{k(d+1)}).
$$

For bounded $r$ use $P=1$ and count spanning tuples directly. The same estimate applies to the ordinary problem with $r=2$, by counting arbitrary affinely independent tuples. For each fixed direction the parallel flats are disjoint and hence there are at most $O_d(s/r^k)$ witnessing flats of that direction, with the same convention for the ordinary problem.

At least $\tau n^d/2$ points must be covered by the counted flats. Splitting at height $H\ge1$, Lemmas 1 and 2 give

$$
n^{d-k}\ll_{d,\tau}
\frac{s}{r^k} H^{d-1}+\frac{s^{k+1}}{r^{k(d+1)} H}.
\tag{1}
$$

Indeed the sum of $1/h(V)$ for $h(V)\le H$ is $O_d(H^{d-1})$ by dyadic summation.

We have $s\gg_{d,\tau}r^d$. Otherwise a nonzero polynomial of total degree at most $\lfloor c r\rfloor$ vanishes on $S$, by counting monomials, for large $r$. It then vanishes on each entire witnessing flat by the product-grid zero bound in its affine coordinates. This contradicts the lower bound on the number of covered points. Bounded $r$ is immediate from $s\ge1$. Taking $H=\max(1,s^{k/d}/r^k)$ in (1) now yields

$$
n^{d-k}\ll_{d,\tau} s^{1+k-k/d} r^{-kd}.
$$

This is the claimed estimate.

## A direction through a prescribed residue

**Lemma 3.** Fix a unit vector $e\in\mathbb R^d$ and $0<\eta<1$. For every sufficiently large prime $p$, at least half the residues $q\in\mathbb F_p^d$ have a rational $k$-space $V$ satisfying all three conditions

* $q$ belongs to the reduction of $\Gamma_V$ modulo $p$,
* some unit vector in $V$ lies within distance $\eta$ of $e$,
* $\lambda_k(V)\le C_{d,\eta}p^{(d-k)/(dk)}$.

The constants are uniform in $e$.

**Proof.** For nonzero $q$ put $\Lambda_q=\mathbb Z^d+\mathbb Z\widetilde q/p$, where $\widetilde q$ is any integer lift. This lattice has determinant $1/p$. Except for at most a quarter of all residues, including the discarded zero residue, its shortest length is at least $c_d p^{-1/d}$. Indeed a shorter vector multiplied by $p$ is a nonzero integer vector of length less than $c_d p^{1-1/d}$ and reduces to a nonzero multiple of $q$. Each such vector allows at most $p-1$ residues $q$, and there are $O_d(c_d^d p^{d-1})$ vectors for large $p$. Choose $c_d$ small.

Minkowski's second theorem now gives $d$ independent vectors of lengths $\le B_d p^{-1/d}$, so the covering radius of $\Lambda_q$ is at most $dB_d p^{-1/d}$ by rounding in their span. Choose a lattice vector $w_1$ within this distance of $T p^{-1/d} e$, where $T>4dB_d/\eta$. Its normalization is within $\eta$ of $e$. Extend it to $k$ independent vectors using the short vectors above and let $V$ be their real span. For large $p$ we have $0<\|w_1\|<1$, so $w_1$ generates $\Lambda_q/\mathbb Z^d$. In particular $pw_1\in\Gamma_V$ reduces to a nonzero multiple of $q$ and $[\Lambda_q\cap V : \Gamma_V]=p$. The $k$ chosen vectors span a sublattice of $\Lambda_q\cap V$. Hence

$$
h(V)\le C_{d,\eta} p^{1-k/d}=:H.
$$

By Lemma 1 the number of such spaces with $\lambda_k(V)>A H^{1/k}$ is at most $\epsilon_d(A)H^d$. Each admits at most $p^k$ residues, since $\Gamma_V$ has rank $k$. As $H^d p^k=C_{d,\eta}^d p^d$, a sufficiently large fixed $A$ makes the union of these exceptional residues have size at most $p^d/4$. The remaining residues give the conclusion. $\square$

## The construction

Let $B$ be the prescribed ball, with center $z$. Put $x=n/r$. When $x$ is bounded in terms of $d,\rho$, take all of $X$, at cost $O_{d,\rho}(W)$. Otherwise choose by Bertrand's postulate a prime

$$
c x^{dk/D}\le p\le 2c x^{dk/D}
$$

for $c=c(d,\rho)>0$ sufficiently small, taking the threshold for $x$ large after choosing $c$.

Fix a finite $\eta$-net of unit vectors for $\eta<\rho/(8\sqrt d)$, also taking $\eta<1$. For a uniformly random residue $u\in\mathbb F_p^d$ select the points of $B\cap(\widetilde u+p\mathbb Z^d)$. The cost is $O_d((n/p)^d)=O_{d,\rho}(W)$. For each target $Q\in X$, take a net point $e$ approximating the direction from $Q$ to $z$, or any net point if $Q=z$. With probability at least $1/2$, Lemma 3 applies to $q=\overline Q-u$ and $e$.

On success the affine flat $Q+V$ passes within $2\eta\sqrt d\, n<\rho n/4$ of $z$ by moving distance $\|z-Q\|$ along the unit vector of the lemma. It contains a point of $\widetilde u+p\mathbb Z^d$, since one can subtract from $Q$ a vector of $\Gamma_V$ reducing to $q$. From such a point one can move by the integral span of $k$ independent vectors of $p\Gamma_V$ of lengths at most

$$
R=C_{d,\eta}p^{1+(d-k)/(dk)}=C_{d,\eta}p^{D/(dk)}.
$$

Rounding in that basis gives a point of the translate within $kR$ of the closest point of the flat to $z$. Starting there and adding $0$ through $r-1$ multiples of each basis vector independently gives an affine grid lying within $krR$ of that closest point. Choose $c$ small enough that $krR\le\rho n/2$. The whole witness lies in $B$ and is selected.

With $m$ independent translates the expected number of uncovered points is at most $2^{-m}|X|$. For full coverage, success in Lemma 3 depends only on the residue of $Q$ and the net point $e$. There are at most $O_{d,\rho}(p^d)$ such cases. Choosing $m=O_{d,\rho}(\log(2x))$ makes the union bound for any failure less than one, proving the theorem. $\square$
