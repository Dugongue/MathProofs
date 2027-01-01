# The Sidon constant for grids without non-degenerate parallelograms

Let $F_d(n)$ be the largest size of $P\subseteq[n]^d$, where $[n]=\{1,\ldots,n\}$, with no four distinct points $a,b,a',b'$ satisfying $a-b=a'-b'$ unless all four lie on a line. Let $s_d(n)$ be the largest size of a Sidon subset, meaning that sums of two elements, allowing repetition, determine their unordered pair.

**Theorem.** For every fixed $d\ge3$,

$$
\lim_{n\to\infty}\frac{F_d(n)}{n^{d/2}}
=\lim_{n\to\infty}\frac{F_d(n)}{s_d(n)}=1.
$$

More precisely, writing $L=\log(2n)$ for $d=3$ and $L=1$ for $d\ge4$, we have

$$
F_d(n)\le n^{d/2}
\left(1+O_d\left(n^{-(d-2)/(4d)}L^{(d-2)/(2d^2)}\right)\right).
$$

This answers both questions in [Problem 15.12 of *Geometric domination in lattice grids*, Hexagon 2612.07591v1, p. 48](https://hexagonmath.org/pdf/2612.07591v1#page=48). The argument combines the single-line observation of Lemma 11.1 there with additive energy and the classical translate method for Sidon sets. A repeated difference in a direction with large primitive coordinates forces a collinear triple with small integer coefficients. This lets us bound the cost of allowing degeneracies.

## Differences and energy

Fix an admissible $P$ of size $s$. Write

$$
r_P(w)=\#\{(x,y)\in P^2:x-y=w\},\qquad
E(P)=\sum_{w\in\mathbb Z^d}r_P(w)^2.
$$

All pairs giving the same nonzero difference lie on a single line. Two distinct parallel lines supporting such pairs would give a forbidden parallelogram. Write $w=mv$ uniquely with $m$ a positive integer and $v$ a signed primitive vector, meaning that the coordinates have greatest common divisor one. Put $h=\lVert v\rVert_\infty$. Every lattice point on the line through $y$ in direction $v$ has the form $y+jv$ with $j\in\mathbb Z$, by Bézout's identity. Consequently

$$
r_P(mv)\le 1+(n-1)/h,\qquad
r_P(mv)=0\quad\text{if }mh>n-1.
$$

There are $O_d(h^{d-1})$ choices of $v$ of height $h$, by counting the boundary points of the integer cube. Summing first over $m$ and then over $h$ gives

$$
s(s-1)\ll_d n^2\sum_{h\le n}h^{d-3}\ll_d n^d.
$$

In particular $s\ll_d n^{d/2}$. Squaring the bound for each multiplicity before summing yields

$$
E(P)\ll_d s^2+n^3\sum_{h\le n}h^{d-4}\ll_d n^d L.
$$

For any three nonzero integers $a,b,c$, the number of triples in $P^3$ satisfying $ax+by=cz$ is at most

$$
\sqrt{s E(P)}\ll_d n^{3d/4}L^{1/2}.
\tag{1}
$$

Indeed, put $f(u)=\#\{(x,y)\in P^2:ax+by=u\}$. Since the $cz$ are distinct, Cauchy–Schwarz bounds the triple count by $(s\sum_u f(u)^2)^{1/2}$. Counting pairs with equal sums and applying Cauchy–Schwarz again gives

$$
\sum_u f(u)^2
=\sum_w r_{aP}(w)r_{bP}(w)
\le\sqrt{E(aP)E(bP)}=E(P),
$$

where $aP=\{ax:x\in P\}$ and similarly for $bP$.

## Repeated differences in a small cube

For $1\le H\le n$, let $T(H)$ count ordered pairs $(x,y)\in P^2$ with $0<\lVert x-y\rVert_\infty\le H$ and $r_P(x-y)\ge2$. Set $\rho=H/n$ and let $1\le K\le n$ be real.

For primitive heights $h\le n/K$, there are at most $H/h$ positive multiples to consider per vector, each contributing at most $2n/h$ pairs. Even counting all pairs at these heights costs only

$$
O_d\left(Hn\sum_{h\le n/K}h^{d-3}\right)
=O_d(\rho n^d K^{2-d}).
$$

For $h>n/K$, fix a counted pair with $x-y=mv$. A second representation of its difference supplies a point $z\in P\setminus\{x,y\}$ on the same line. Thus $z-y=jv$ with $j\ne0,m$ an integer. We have

$$
1\le m\le H/h\le \rho K,\qquad
0<|j|\le(n-1)/h\le K,\qquad
jx+(m-j)y=mz.
$$

There are at most $2\rho K^2$ choices of $(m,j)$. All three coefficients are nonzero, so (1) gives

$$
T(H)\ll_d \rho\left(n^d K^{2-d}+K^2 n^{3d/4}L^{1/2}\right).
$$

Choose $K=n^{1/4}L^{-1/(2d)}$, which lies in the prescribed range for sufficiently large $n$. Then

$$
T(H)\ll_d \rho n^d K^{2-d}.
\tag{2}
$$

## Averaging translates

Put $\eta=K^{-(d-2)/d}$ and take $H=\lceil\eta n\rceil$, so $\rho\asymp\eta$ and $\eta\to0$. Write $U=[H]^d$. The sums of elements of $P$ and $U$ take at most $(n+H)^d$ values. Cauchy–Schwarz on their multiplicities gives

$$
\frac{s^2|U|^2}{(n+H)^d}
\le\sum_w r_P(w)r_U(w)
\le s|U|+|U|^2+T(H)|U|.
$$

The zero difference contributes $s|U|$. For nonzero differences the first representation costs at most $\sum_w r_U(w)=|U|^2$ altogether. Additional representations can matter only within the cube of radius $H$, each with weight at most $|U|$.

By (2),

$$
\frac{T(H)}{|U|}
\ll_d \rho^{1-d}K^{2-d}\ll_d\eta,
$$

since $\eta^d=K^{2-d}$. Also $s/|U|\ll_d n^{-d/2}K^{d-2}\ll_d\eta$ because $K\le n^{1/4}$. Dividing the translate estimate by $|U|^2$ yields $s^2\le n^d(1+O_d(\eta))$. Substituting $K$ proves the quantitative upper bound.

## Matching lower bound

We include the [Bose–Chowla construction](https://arxiv.org/abs/2104.12711) and its transfer to the grid. By the prime number theorem we may take a prime $p\le n^{d/2}$ with $p=(1-o(1))n^{d/2}$. Let $\theta$ generate the multiplicative group of $\mathbb F_{p^2}$. In particular $\theta\notin\mathbb F_p$. For each $t\in\mathbb F_p$ there is a unique integer $a_t$ with $0\le a_t<p^2-1$ and $\theta^{a_t}=\theta+t$. These $p$ integers are distinct.

An equality $a_t+a_u=a_v+a_w$ implies

$$
(\theta+t)(\theta+u)=(\theta+v)(\theta+w).
$$

Comparing coefficients of $1$ and $\theta$ gives $t+u=v+w$ and $tu=vw$, so the two unordered pairs agree with multiplicities. Thus the integers form a Sidon set in $[0,n^d-1]$.

Send each integer to its $d$ base-$n$ digits, padded by zeros, and add one to every coordinate. Equality of two vector sums implies equality of the original sums by subtracting the common translation and taking the weighted sum of coordinates with weights $1,n,\ldots,n^{d-1}$. Hence the image is Sidon. We conclude

$$
(1-o(1))n^{d/2}\le s_d(n)\le F_d(n)\le(1+o(1))n^{d/2},
$$

which gives both limits.
