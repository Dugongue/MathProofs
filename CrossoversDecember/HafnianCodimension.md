# Submaximal hafnians form a complete intersection in every odd size

Let $B$ be a generic symmetric $n\times n$ matrix with zero diagonal, with one independent variable per unordered pair. For an even vertex set $I$ write $H_I$ for the hafnian on $I$, the sum over perfect matchings of $I$ of the products of their edge variables, with $H_\varnothing=1$.

**Theorem.** Over every field of characteristic different from two, for $k\ge1$ and $n\ge2k+1$, the simultaneous zero locus of all $H_I$ with $|I|=2k$ has codimension at least $2n-2k-1$.

In particular for $n=2k+1$ the $n$ submaximal hafnians have codimension $n$. They form a regular sequence, and the resulting graded complete intersection has Hilbert series

$$
\frac{(1-z^k)^n}{(1-z)^{\binom n2}}.
$$

The related complete intersection for maximal permanents of a generic rectangular matrix was proved by Ying Xie in [Dimensions of permanental varieties in arbitrary size](https://arxiv.org/abs/2609.27320). The hafnian proof below removes a pair of vertices at once. Two cubic equations retain the information that would be lost simply by deleting their incident variables.

## Proof

Work over an algebraic closure and induct on $k$. For $k=1$ the locus is the origin and $\binom n2\ge2n-3$. For $k>1$ the origin itself also satisfies the desired dimension bound, so it suffices to consider each open chart with a specified edge nonzero. Denote its vertices by $a,b$ and normalize the edge to one. Scaling all edges incident to $a$ by a common nonzero scalar preserves the locus, so the open chart is the product of this normalized chart with the multiplicative group, in the ambient space as well as on the locus.

There are $n-2$ old vertices. Write $x_i,y_i$ for the edges joining old vertex $i$ to $a,b$ respectively. Substitute $t x_i,t y_i$ for these edges. At nonzero $t$ the resulting locus is an invertibly rescaled copy of the normalized chart. Take the closure of this family including $t=0$. Its zero fibre has dimension at least that of the original normalized locus. Indeed the equations at fixed nonzero $t$ are weighted homogeneous with weight two on old edges and weight one on $x_i,y_i$, the edge $ab$ being fixed at one. Each component thus contains the origin in these coordinates. The closure of a rescaled maximal component times the punctured parameter line meets $t=0$, and a single equation cuts its dimension by at most one.

For every old set $I$ of size $2k-2$, matchings on $I\cup\{a,b\}$ give

$$
H_I+t^2\sum_{\substack{i,j\in I\\i\ne j}}x_i y_j H_{I\setminus\{i,j\}}=0.
$$

In particular all $H_I$ of this size vanish on the zero fibre. For every old set $J$ of size $2k-1$, the equations using only $a$ or only $b$ among the two new vertices give, after division by $t$,

$$
\sum_{i\in J} x_i H_{J\setminus\{i\}}=
\sum_{i\in J} y_i H_{J\setminus\{i\}}=0.
$$

Substitute the first display and divide again by $t^2$ before specializing. The zero fibre therefore also satisfies

$$
\sum_{i,j,h\in J\ \mathrm{distinct}}x_i x_j y_h H_{J\setminus\{i,j,h\}}=
\sum_{i,j,h\in J\ \mathrm{distinct}}y_i y_j x_h H_{J\setminus\{i,j,h\}}=0 .
$$

The old equations of size $2k-2$ already cost at least $2(n-2)-2(k-1)-1=2n-2k-3$ dimensions by induction. If every old hafnian of size $2k-4$ vanishes, induction at $k-2$ gives the full bound $2n-2k-1$ even allowing all the new variables. This case is empty when $k=2$.

Otherwise fix the old edges and a set $U$ of size $2k-4$ with $H_U\ne0$. There are at least three other old vertices. Choose three of them, relabelled $1,2,3$, and take $J=U\cup\{1,2,3\}$. The two cubic equations cost at least two dimensions in $x,y$. Indeed restrict all new variables outside the three chosen vertices to zero. Up to the nonzero factor $2H_U$ the cubics become

$$
x_1 x_2 y_3+x_1 x_3 y_2+x_2 x_3 y_1,
\qquad
y_1 y_2 x_3+y_1 y_3 x_2+y_2 y_3 x_1.
$$

The first polynomial is irreducible since it is linear in the $y$'s with coprime coefficients in the $x$'s, by Gauss's lemma. The second has different bidegree and is likewise irreducible. Thus the two have no common factor. The original cubics cannot have a common factor either, since a homogeneous common factor of positive degree would restrict to a nonzero homogeneous common factor of positive degree, the specialized cubics both being nonzero. This proves the two-dimensional saving on every such fibre.

The two cases give the required codimension in the zero fibre and hence on the normalized chart, closing the induction. For $n=2k+1$ the height theorem gives equality since there are just $n$ generators. The regular-sequence and Hilbert-series conclusions follow in the polynomial ring, which is Cohen–Macaulay. $\square$
