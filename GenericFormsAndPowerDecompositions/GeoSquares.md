# Freiman dimension and the first Koszul degree of generic forms

**Theorem.** Fix $m\ge1$ and $1\le r<2^m$. Let $R$ be the polynomial ring in $m+1$ variables, in any characteristic. For general degree-$d$ forms $f_1,\ldots,f_r$ and every sufficiently large $d$ depending only on $m$, the kernel of
$$
              R_d^r\longrightarrow R_{2d},
              \qquad (g_i)\longmapsto\sum_i f_i g_i
$$
consists precisely of the $\binom r2$ independent Koszul relations and their linear combinations.

Consequently in characteristic zero the closure of sums of $r$ squares of degree-$d$ forms has affine dimension
$$
              r\binom{m+d}{m}-\binom r2
$$
for all sufficiently large $d$. Indeed the displayed multiplication map gives the differential of the sum-of-squares map up to a factor of two. This settles the subcritical secant dimensions in the large-degree range. For $r\ge 2^m$ dominance is already known from [Fröberg, Ottaviani and Shapiro](https://arxiv.org/abs/1112.1371). See also [the secant dimension problem for powers](https://staff.math.su.se/shapiro/ProblemSolving/secant_of_powers.pdf).

The key fact is that sparse restrictions on the generators can force a doubling inequality for **every** larger space containing them. We first prove this in the exponent lattice.

## 1. An additive construction

There exist $r$ marked points $p_1,\ldots,p_r$ in $\mathbb N^m$ with the following property for every finite $A\subset\mathbb Z^m$ containing them:
$$
                       |A+A|\ge r|A|-\binom r2.                 \tag{1}
$$
For $r=1$ this is immediate. We use the Freiman–Bilu doubling theorem, for example in the form recalled in [Sets in $\mathbb Z^k$ with doubling $2^k+\delta$ are near convex progressions](https://arxiv.org/abs/2004.07264). For fixed $m$ and $r<2^m$ there is a bound $M$ such that if $|A+A|<r|A|$, the set is covered by at most $M$ parallel proper affine hyperplanes. We may enlarge $M$ to cover small sets as well.

Let
$$
           E=\{c\in\mathbb Q^r: \ \sum_i c_i=0\}.
$$
For each $1\le b\le M$ and each assignment $\tau:[r]\to[b]$, consider all spaces $L\subset\mathbb Q^b$ spanned by subsets of the vectors $e_i+e_j-e_k-e_l$ with indices in $[b]$. Form the finite collection of subspaces
$$
          V(\tau,L)=\{c\in E: \ \sum_i c_i e_{\tau(i)}\in L\}.
$$
Choose distinct nonnegative integer points $p_i$ such that $\pi(c)=\sum_i c_i p_i$ has rank $\min(m,\dim V)$ on every listed $V$. Indeed the $p_i$ specify an arbitrary linear map on $E$, and these finitely many nonempty open conditions hold simultaneously by Zariski density of integer points. All ranks in this construction are over the rationals independently of the characteristic of the polynomial ring.

Consider $A$ with $|A+A|<r|A|$. Let $W$ be the rational span of differences between points lying in the same covering hyperplane, of dimension $w<m$. Project $A$ modulo $W$ to a set of at most $M$ distinct points $b_1,\ldots,b_b$. Let $\tau$ record the projected marked points. Use for $L$ the span of the equality relations $e_i+e_j-e_k-e_l$ for which $b_i+b_j=b_k+b_l$. Then $\pi(V(\tau,L))\subseteq W$, so $\dim V(\tau,L)\le w$ by construction.

A Freiman function on a finite set is a rational-valued function preserving all pair-sum equalities. The pullbacks of Freiman functions on the projected set have dimension at least $r-w$. Indeed on the marked points their dimension is $r-\dim V(\tau,L)$, by duality with the map from $\mathbb Q^r$ into $\mathbb Q^b/L$ (its kernel automatically has coordinate sum zero). In addition take $w$ linear functionals restricting to a basis of $W^*$. They are independent modulo these pullbacks, since a pullback vanishes on differences of points in the same projected fiber and such differences span $W$.

Thus the Freiman function space of $A$ has dimension $h+1\ge r$. Map $A$ into $\mathbb Q^h$ by the nonconstant members of a basis including the constant one. The image affinely spans, and has the same size and sumset size as $A$, since all original coordinate functions are in this span together with constants. Freiman's dimension lemma now gives
$$
 |A+A|\ge(h+1)|A|-\binom{h+1}{2}\ge r|A|-\binom r2 .
$$
For clarity the first bound follows by triangulating the convex hull with the given points as vertices. Edge sums and doubles are all distinct since their midpoints are distinct in the triangulation. There are at least $h|A|-\binom{h+1}{2}$ edges, by traversing the facet-connected top simplices starting with one simplex and counting at least $h$ edges to previously seen vertices for each new vertex. The second bound uses $h+1\le |A|$. This proves (1).

## 2. A generic subspace forces growth in all larger spaces

Take $d$ at least the maximum coordinate sum of the marks. Homogenize their monomials to degree $d$ by a final variable. Every subspace $U\subset R_d$ containing their span satisfies
$$
                         \dim U^2\ge r\dim U-\binom r2,          \tag{2}
$$
where $U^2$ denotes the linear span of products. Indeed take the leading exponent vectors of a row echelon basis, omitting the homogenizing coordinate. They include the marks, and the leading monomials of products include every pair sum. Apply (1).

This property holds also for the span of general $f_1,\ldots,f_r$. For each possible dimension of $U$, the condition that $U$ contains all $f_i$ and violates (2) is closed on the product of the parameter space with the Grassmannian of such $U$, by incidence and minors. The projection to the parameters is closed by properness. Excluding the finite union of these closed images gives an open containing the marked monomial example.

## 3. Twice using the differential of multiplication

Work over the function field of independent coefficients of all $f_i$ over the chosen base. Write
$$
 W=\langle f_i\rangle,\qquad I=W R_d,\qquad U=\{a\in R_d:aR_d\subseteq I\}.
$$
In particular $W\subseteq U$. All vector spaces now use this function field. Differentiate coefficientwise by an arbitrary derivation over the base field. The formal derivatives $\dot f_i$ can be assigned independently, also in positive characteristic, by the independent indeterminates.

First, if $\sum f_i g_i=0$, then $\sum\dot f_i g_i\in I$. Varying one $\dot f_i$ arbitrarily gives $g_i\in U$ for each $i$. Therefore the full relation space already occurs in $U^r$.

Second, take $a,b\in U$. We can write $ab=\sum f_i g_i$ with $g_i\in R_d$. Its derivative on the left still belongs to $I$ since both $a,b$ belong to $U$. Thus again $\sum \dot f_i g_i\in I$, giving $g_i\in U$ for all $i$. We have proved
$$
                            U^2=WU.
$$
By (2) the relation space inside $U^r$ has dimension at most $\binom r2$. The Koszul relations are independent because the $f_i$ are linearly independent, proving equality. The generic matrix rank over the function field holds on a nonempty open in the original parameters.

## Consequences

A nonzero relation at smaller degree can be multiplied up to degree $2d-1$, and multiplying its coefficients by all variables must give vectors in $W$. The preceding theorem then shows the relation is a Koszul combination after each multiplication. For general $f_i$ this is impossible: restriction of $W$ to one fixed coordinate hyperplane is injective for $d$ sufficiently large and $m\ge2$, by independence of the restrictions. Thus multiplying once by its equation forces the coefficients to vanish. When $m=1$ the subcritical case has $r=1$.

Together with [the critical case](GeoCriticalFroberg.md) and [the range above it](GeoAsymptoticFroberg.md), this proves Fröberg's Hilbert series through degree $2d$, for each fixed number of variables at least five in characteristic zero, uniformly for every number of equal-degree generators as $d$ grows. For subcritical counts this includes the first positive Koszul correction.
