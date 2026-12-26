# The off-diagonal law for complete interval minors at every ratio

A complete interval minor of order $s$ consists of $s$ disjoint nonempty intervals in a linearly ordered graph with an edge between every pair of intervals. Let $I(x,y)$ be the least order of a red-blue coloured complete ordered graph forcing a red complete interval minor of order $x$ or a blue one of order $y$. Let $J(x,y)$ be the corresponding threshold when the blue target is a clique of order $y$.

**Theorem.** Uniformly for integers $2\le x\le y$, with absolute implied constants,

$$
\log I(x,y)\asymp\log J(x,y)
\asymp \log y\left(1+\log^+\frac{x}{\log y}\right),
\qquad \log^+ u=\max(0,\log u).
$$

Here logarithms are natural unless indicated otherwise. More precisely, for $j=\lceil\log_2 y\rceil$ one has

$$
y\le I(x,y)\le J(x,y)\le 2^j\binom{x+j-2}{j}.
$$

In particular if $x=o(\log y)$ and $y\to\infty$, then both logarithms are asymptotic to $\log y$.

The lower estimate is [Theorem 1 of the two-scale construction](Range.md). The upper estimate below sharpens the equal-part splitting argument of [Bourneuf, Cocquet, Tang and Thomassé, Lemma 22](https://doi.org/10.4230/LIPIcs.APPROX/RANDOM.2025.15) when the larger target is very large compared with the smaller one. It uses the neighborhood of a prefix in order to reduce the minor size by one while keeping the blue target unchanged.

## A binomial bound

Write $G(x,j)=J(x,2^j)$, with $G(x,0)=1$ and $G(2,j)=2^j$. For $x\ge3$ and $j\ge1$ we claim

$$
G(x,j)\le 2G(x,j-1)+G(x-1,j)-1.
$$

Proceed by induction on $x+j$. Take the number of vertices on the right and suppose neither target appears. The first $G(x,j-1)$ vertices form an interval $P$ containing a blue clique of size $2^{j-1}$. Divide the remaining vertices into two sets.

* Let $A$ consist of the vertices with a red neighbor in $P$. The induced order on $A$ cannot contain a red complete interval minor of order $x-1$. Indeed, in the original order the interval hulls of its witness sets would still be disjoint and would all lie after $P$. Each has a red edge to $P$, so prepending $P$ gives the forbidden red minor. Thus $|A|\le G(x-1,j)-1$.
* Every vertex of the complementary suffix set $B$ is joined in blue to all of $P$. A blue clique of size $2^{j-1}$ in $B$ would therefore complete the forbidden blue clique. A red minor in the induced order on $B$ would again lift by taking hulls. Thus $|B|\le G(x,j-1)-1$.

Adding $|P|$, $|A|$ and $|B|$ contradicts the chosen order. Dividing by $2^j$ and using Pascal's identity gives $G(x,j)/2^j\le\binom{x+j-2}{j}$ by induction. A clique witnesses a complete interval minor by singletons, and the all-blue colouring on $y-1$ vertices gives the elementary lower bound.

## Estimates and consequences

The estimate $\binom{x+j-2}{j}\le(\mathrm e(1+x/j))^j$ gives the asserted logarithmic upper bound. Conversely the cited construction gives $\log I(x,y)\gg\log y(1+\log^+(x/\log y))$. This proves the two uniform comparisons. If $x=o(\log y)$, use the other side of the binomial coefficient. For $x>2$,

$$
\log\binom{x+j-2}{j}
\le (x-2)\left(1+\log\left(1+\frac{j}{x-2}\right)\right)=o(j).
$$

For $x=2$ the binomial coefficient is one. Since $2^j<2y$, the logarithmic asymptotics follow.

For example, if $\log y\sim x/(\log x)^c$ with fixed $c>0$, then $\log I(x,y)$ and $\log J(x,y)$ have order $\log y\log\log x$. If $\log y\ge c x$ for fixed $c>0$, both thresholds are polynomially bounded in $y$.

More generally, let $H$ be any ordered matching on $x$ vertices, possibly with isolated vertices, and let $F$ be any ordered graph on $y$ vertices. A red complete interval minor of order $x$ contains a red ordered copy of $H$, since each interval supplies at most one required edge endpoint. A blue clique of order $y$ contains a blue ordered copy of $F$. Hence

$$
r_<(H,F)\le J(x,y).
$$

This is an upper bound for ordinary order-preserving, non-induced copies. The two-sided comparison at every ratio proved here concerns $I$ and $J$. It does not give that same comparison for arbitrary matchings.
