# Every filtration of proper faces occurs for one polynomial

Work over an algebraically closed field of characteristic zero. Fix $n\ge1$ and **any** finite strictly increasing chain
$$
 \varnothing=\Delta_0\subsetneq\Delta_1\subsetneq\cdots\subsetneq\Delta_s
 \subseteq 2^{[n]}\setminus\{[n]\}
$$
of downward closed families. Here $\Delta_0$ is void and the first nonvoid family contains the empty face. For each family let $K_\Delta$ be its Stanley–Reisner ideal in $k[x_1,\ldots,x_n]$, taking $K_{\varnothing}=(1)$.

**Theorem.** There is an integer $b\ge3$ and a single polynomial $f$ of individual degrees at most $b$ whose multiplier ideals for $0\le c<2/b$ run through exactly
$$
 K_{\Delta_0}, K_{\Delta_1},\ldots,K_{\Delta_s}
$$
in this order. All changes can be placed in the range $( (2-\epsilon)/b,2/b )$ for any prescribed $\epsilon>0$. In particular the [upper bound of $2^n-1$ jumps](../MultiplierIdealComplex/README.md) is sharp for a principal ideal, even within an arbitrarily short relative interval. The construction also realizes all these chains on the product of projective lines by taking the closures of the coordinate subspaces.

## Encoding the chain

For every nonempty $T\subseteq[n]$ let $l(T)$ be the first stage at which its complement is a face, or $\infty$ if never. Thus $l(U)\le l(T)$ when $T\subseteq U$.

Choose rational numbers $r_1<\cdots<r_s<r_\infty=1/2$ positive and so close to $1/2$ that
$$
 n\min r_i>(n-1)/2,\qquad 1/(1-\min r_i)>2-\epsilon .
$$
Take $b\ge3$ clearing denominators and write $d_T=b r_{l(T)}$. Consider the monomial ideal with one generator for each nonempty $T$,
$$
 g_T=\prod_{i\in T}x_i^{b-d_T}\prod_{i\notin T}x_i^b .
$$
The deficits have been chosen so that for all nonempty $T,U$
$$
 |T\cap U|d_T\le |U|d_U .
$$
Indeed if $T$ contains $U$, then $d_T\le d_U$. Otherwise use $(|U|-1)b/2<|U|d_U$.

## Determining the multiplier schemes

Homogenize each generator to degree $b$ in every variable pair and let $\mathfrak a$ be the resulting base ideal on $X=(\mathbf P^1)^n$. Let $U$ be the set of coordinates equal to zero at a point. If $U$ is nonempty, the local log canonical threshold there is precisely
$$
 \frac1{b-d_U}.
$$
Indeed $g_U$ is locally the product of the zero coordinates to power $b-d_U$ times a unit, even if other coordinates are infinite. Its simple normal crossings formula gives the lower bound. For the reverse bound, the order along the coordinate subspace given by vanishing on $U$ is exactly $|U|(b-d_U)$ by the deficit inequality, with equality from $g_U$. Blowing up this smooth center gives log discrepancy $|U|$, using the divisor itself in codimension one.

If there are no zero coordinates, one singleton generator has at worst a power of a local coordinate at infinity of exponent at most $b/2$. Thus the threshold there is at least $2/b$.

It follows that at every $c<2/b$ the multiplier scheme is supported on precisely the union of the coordinate subspaces indexed by the faces that have entered by time $c$, using entry times
$$
 c_i=1/(b(1-r_i)).
$$
The subspace indexed by a face has the coordinates outside it equal to zero. The scheme is reduced by the [radicality theorem](../MultiplierIdealComplex/README.md), so the affine ideal is exactly the indicated Stanley–Reisner ideal. Equivalently, a monomial vanishes on this union precisely when its support is contained in no face.

## A single equation

On a log resolution of the base ideal the moving system is basepoint-free. A general member is smooth and transverse to every stratum of the normal crossings boundary by Bertini, with empty moving divisor allowed. Hence its total pullback is the fixed divisor of the ideal plus this reduced moving divisor. For all $c<1$ the latter contributes nothing to the rounded-down multiple. By the log resolution formula the multiplier ideals agree simultaneously in this entire range. Restricting a general member to the affine chart gives the required $f$ since $2/b<1$. See also [Howald on general polynomials](https://arxiv.org/abs/math/0303203).

Finally order the proper subsets by any linear extension of inclusion and add one at a time. This attains the stated maximum. $\square$
