# Convex sets of optimal graph bounds and all mixed product lengths

Use the graph spectrum, base-two logarithms and strong products as in [A Hilbert cube of globally minimal graph bounds](Minimal.md). For a graph $H$ write $\mathcal O(H)$ for all spectral points attaining $\Theta(H)$ there, and $\mathcal M(H)$ for those among them that are minimal on all graphs.

**Theorem.** Let $K$ be any nonempty compact convex set in the nonnegative orthant of $\mathbb R^d$. For any $\epsilon>0$ there exist a connected graph $H$ with $\alpha(H)=\Theta(H)$ and some spectral points outside $\mathcal O(H)$, graphs $G_1,\ldots,G_d$ that are Cayley graphs on one common binary group, and a positive integer $B$ such that both sets

$$
\left\{B^{-1}(\log f(G_1),\ldots,\log f(G_d))\mid f\in\mathcal A\right\},
\quad\mathcal A=\mathcal O(H),\ \mathcal M(H),
$$

are within Hausdorff distance $\epsilon$ of $K$ in the maximum norm. Distance to a set is by infimum, without requiring the minimal subset to be closed.

Moreover, put $G(n)=\boxtimes_i G_i^{\boxtimes n_i}$ for any vector of nonnegative integer multiplicities. Simultaneously at every length,

$$
\left| B^{-1}\log C(G(n))-\min_{a\in K} n\cdot a\right|
\le \epsilon\|n\|_1,\qquad C=\alpha,\ \Theta .
\tag{1}
$$

In particular the approximation of the complete optimizer image sees more than the nonnegative directions in (1). Taking ratios $f(G(n))/f(G(m))$ at the same optimizer and then taking the infimum gives the corresponding estimate for the signed direction $n-m$, with error $\epsilon\|n-m\|_1$ after log normalization.

The scale $B$ is a common logarithmic scale, independent of the multiplicities. It need not be the logarithm of the common order. The product statements concern actual independent sets as well as asymptotic capacity. For context see [Chen and collaborators on product laws](https://arxiv.org/abs/2612.24294) and the earlier finite-table results in *Universal inequalities for zero-error codes, capacity and linear bounds*.

## 1. A simplex from a common optimizer condition

Approximate $K$ within $\epsilon/3$ by the convex hull of nonnegative rational columns $a_1,\ldots,a_r$ using a finite net. Repeat a column if necessary so $r\ge2$. Choose a common positive denominator $D$. Choose distinct fixed primes $p_1,\ldots,p_r$ greater than three.

On the $m$-bit cube of order $N=2^m$ use the distance graphs of [Section 2 of the minimality proof](Minimal.md). Let $X_j$ have edges where a positive distance is divisible by one of the selected prime powers **other than** the $j$th. Here each power is the least power at least $m^{2/3}$. For sufficiently large $m$ a positive distance can be divisible by at most one of them. Thus $Y=\boxtimes_j X_j$ has an independent diagonal of size $N$, since a differing pair is nonadjacent in at least one coordinate.

For $h_i$ the fractional Haemers point in characteristic $p_i$, we have $h_i(X_j)\le L$ whenever $j\ne i$, with $L$ an integer satisfying $\log L=o(m)$. Indeed one may take the largest of the degree-sum rank bounds proved there. The same prime-power argument applies with any finite list of fixed characteristics. Also $h_i(X_i)\le N$.

Set $R=NL^{r-1}$ and take $H=Y+E_R$, the join with an independent set of size $R$. Since every $h_i$ takes value $R$ there, $\alpha(H)=\Theta(H)=R$. On writing $x_j(f)=m^{-1}\log f(X_j)$ we get exactly

$$
f\in\mathcal O(H)\quad\Longleftrightarrow\quad
1\le\sum_j x_j(f)\le1+(r-1)\log L/m .
\tag{2}
$$

The lower bound holds everywhere by the diagonal. The upper bound is a proper constraint for large $m$. Indeed the fractional clique cover spectral point dominates all spectral points by the fractional covering bound (equivalently the maximal point in [Zuiddam's spectrum](https://arxiv.org/abs/1807.00169)). At coordinate $i$ it therefore has value at least $h_i(X_i)\ge N/L^{r-1}$. Summing the normalized logs gives at least $r-o(1)$.

Let $\lambda$ be any probability vector of length $r$. Mix the $h_i$ with weights $\lambda_i$ in [Vrana's refinement coordinates](https://arxiv.org/abs/1903.01857). The resulting point is optimal on $H$ by log convexity, and $x_j\le\lambda_j+\log L/m$ by transitivity of the distance graphs. Choose any globally minimal point below this mixture, for example by the strictly increasing objective in [Section 3](Minimal.md). It too is optimal on $H$ and retains all these upper bounds. By (2) its $j$th coordinate is at least $\lambda_j-(r-1)\log L/m$. Thus even the minimal optimizer image approaches the whole simplex, while the entire optimizer image stays close to it.

## 2. Prescribing the image

Form

$$
G_i=\boxtimes_{j=1}^r X_j^{\boxtimes D a_{ij}},\qquad B=Dm ,
$$

where $a_{ij}$ is entry $i$ of column $a_j$. Empty products have one vertex. Each is a Cayley graph on a binary group. Equalize their orders to $N^{\max_i\sum_j D a_{ij}}$ by strong products with complete graphs of the requisite orders, which are also binary Cayley graphs. This only replaces vertices by cliques. Neither spectral evaluations nor independent set sizes in any mixed products change, by projection and the inclusion of one representative from each clique.

Normalized log evaluation is now exactly $\sum_j x_j(f)a_j$. By (2), normalizing the $x_j$ to have sum one changes this vector uniformly by $o(1)$ with the columns fixed. Conversely every convex combination is approached by minimal optimizers by Section 1. This proves the two Hausdorff estimates for sufficiently large $m$. Taking infima of linear functionals gives the signed assertion.

## 3. A single construction for every mixed length

Ignoring complete factors, $G(n)$ has $t_j=D\,n\cdot a_j$ copies of $X_j$. Group them into $\min_j t_j$ complete copies of $Y$, using any fixed vertices elsewhere. Their independent diagonals give

$$
m\min_j t_j\le\log\alpha(G(n))\le\log\Theta(G(n))
\le m\min_j t_j+(\log L)\sum_j t_j .
$$

For the upper bound evaluate at the field point indexed by a minimizing column. After division by $B$ the error from the last term is at most $(\log L/m)\max_i\sum_j a_{ij}$ times $\|n\|_1$. Taking $m$ sufficiently large and using the polytope approximation proves (1) uniformly.

**Consequence.** Every nonnegative continuous concave positively homogeneous function $F$ on the nonnegative orthant can replace the minimum in (1), with the same simultaneous conclusion for $\alpha,\Theta$. Indeed $F$ is superadditive and hence nondecreasing. At any interior point it admits a supporting linear majorant, with zero constant term by homogeneity and nonnegative coefficients by monotonicity. At a boundary point $x$ of the unit simplex take a support at $x+\eta\mathbf1$. Its value at $x$ lies between $F(x)$ and $F(x+\eta\mathbf1)$. Thus at each simplex point some support is arbitrarily close. Continuity and compactness give a finite subfamily whose minimum approximates uniformly. Apply the theorem to the convex hull of its slopes and use homogeneity. This argument allows unbounded slopes near the boundary.
