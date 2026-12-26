# Growing matroid box targets and field-independent constructions

For each fixed number of parts we determine the sharp asymptotic price of blocking spanning boxes when the requested ranks grow. The regime includes uniform matroids with targets $r=o(n)$, even well beyond the point at which random sampling with replacement is likely to repeat an element. The upper examples can use uniform matroids and admit scalar representations over any infinite field. We also give one integral family of block representations working simultaneously in every characteristic.

## 1. Results

There are $d\ge2$ parts. Each carries a matroid on sites with positive masses, or on elements grouped into sites. Write $T_i$ for the total site mass and $D_i$ for the least mass whose deletion lowers full rank. Let $r_i\ge2$ be the requested rank in part $i$, at most the full rank there. A forbidden tuple costs the product of the endpoint masses. A box is a product of site subsets. We require every all-allowed box to fail the following goal:

> Some part spans its matroid and every other part has rank at least its target.

Write $w$ for the total forbidden cost and $z=1-w/\prod_iT_i$ for allowed density. Define
$$
 P_i=\prod_{j\ne i}r_j,\qquad
 \theta_i=\max_{\operatorname{rank}(S)<r_i}\frac{|S|}{T_i},
 \qquad
 \xi_i=\frac{\sum_{j\ne i}\theta_j}{\prod_{j\ne i}(1-\theta_j)},
$$
where $|S|$ denotes site mass.

**Theorem 1.** Every such obstruction satisfies
$$
 \frac{D_i}{T_i}\le 1-z^{P_i}+\xi_i P_i(1-z)
$$
for every orientation $i$.

**Theorem 2.** Fix $d$, let all targets equal $r\to\infty$, and assume $\max_i\theta_i\to0$. Then
$$
 \liminf r^{d-1}\frac{w}{\prod_i D_i}\ge
 C_d=\frac{u_d}{(1-\exp(-u_d))^d},\qquad
 \exp(u_d)=1+d u_d,\quad u_d>0.
$$
The constant is sharp using unit-mass uniform matroids on $n$ sites in each part for **every** sequence $r\to\infty$ with $r=o(n)$, with suitable choices of their ground ranks. At equality in the limit necessarily
$$
 r^{d-1}(1-z)\to u_d,\qquad D_i/T_i\to1-\exp(-u_d)
$$
for all parts.

**Theorem 3.** For fixed possibly unequal targets the limit
$$
 \min_{0\le z<1}\frac{1-z}{\prod_i(1-z^{P_i})}
$$
of [Matroid Box Threshold](../MatroidBoxThreshold/MatroidBoxes57.md) is attained asymptotically by uniform matroids as well. Their forbidden arrays can be built deterministically in polynomial time for fixed targets. Uniform matroids here can be realized over infinite fields by scalar Vandermonde matrices. For every $n$ there is also an integral block construction of block dimension $O(n^2)$ giving the required site ranks after normalization over **every** field.

The uniform construction proves linear realizability of the limiting constant independently of the representability of any prescribed paving matroid. Throughout the block realization, site rank is linear rank divided by the common block size, so a target of $r$ means absolute linear rank $r$ times that size.

## 2. Repairing repeats and dependent draws

Use probability proportional to mass in each part. Fix $i$ and initially draw $r_j$ independent sites in each other part $j$, all draws independent. For each site in part $i$ consider the event that its entire product with the sampled opposite box is allowed. Averaged over this site, the probability is at least $z^{P_i}$. Indeed for any fixed site with allowed proportion $p$ on the opposite product, the probability of all tuples being allowed is at least $p^{P_i}$. Starting with one draw in each coordinate, duplicate each coordinate in turn by independent draws. At each step the new probability is the mean of the conditional probability raised to the corresponding multiplicity, so convexity gives the assertion. Average again over the fixed site.

Now process the original random draws in each part one after another. Until rank $r_j$ is reached, if the new site lies in the closure of the corrected prefix, replace it by an independent mass-proportional draw conditioned to be outside that closure. After reaching target rank keep all remaining original draws. The corrected box necessarily reaches all opposite targets. Process distinct parts independently.

Conditionally on its corrected prefix, each indexed corrected draw in part $j$ has law dominated by the original site measure divided by $1-\theta_j$. Its subprobability law **on the event that this draw was replaced** is dominated by the original law times $\theta_j/(1-\theta_j)$. This follows since the rejected mass is at most $\theta_j$. The marginal bounds persist on removing the conditioning.

A given opposite tuple of draw positions together with an independent mass-proportional site in part $i$ has probability at most
$$
 (1-z)\frac{\theta_j}{\prod_{k\ne i}(1-\theta_k)}
$$
of being forbidden after correction and having its $j$th position replaced. This uses independence between parts and the two marginal bounds. If the original box was entirely allowed with that site and the corrected box is not, at least one of the $P_i$ tuples and one of its positions witness this event. Hence the average probability of full allowance after correction is at least $z^{P_i}-\xi_i P_i(1-z)$.

But the common allowed sites in part $i$ now cannot span, so they miss mass at least $D_i$. This proves Theorem 1. Charging only replacements that lead to a forbidden tuple is what avoids a factor of the target rank in the correction.

## 3. Asymptotics for growing targets

Set $P=r^{d-1}$, $u=P(1-z)$ and $\xi=\max_i\xi_i$. Every obstruction has $u>0$. Theorem 1 gives
$$
 P\frac{w}{\prod_iD_i}\ \ge\
 \frac{u}{\min\{1,\,1-(1-u/P)^P+\xi u\}^{d}} .
$$
Along a sequence of bounded left sides, $u$ is bounded above and stays away from zero. Indeed the denominator is at most one and also at most $((1+\xi)u)^d$. Passing to a subsequence on which $u$ converges gives the lower bound by minimizing $u/(1-\exp(-u))^d$ over positive $u$. Differentiation gives the stated equation, with a unique positive root by strict convexity of the exponential, and the objective diverges at both ends. At limiting equality every subsequence therefore gives the same $u_d$, and each of the $d$ upper bounds on $D_i/T_i$ must be asymptotically saturated. This proves the lower and stability assertions of Theorem 2.

## 4. Uniform matroids attain the constants

Use $n$ sites in each part with unit masses. Choose each tuple independently to be allowed with probability $z_0$. For any opposite product of exactly $r_j$ distinct sites per part $j\ne i$, the number of common allowed neighbors is binomial with $n$ trials and success probability $z_0^{P_i}$. There are at most
$$
 H=\sum_i\prod_{j\ne i}\binom n{r_j}
$$
such tests. Take $v>0$ with $v\to0$ and $H\exp(-nv^2/2)\to0$. This is possible whenever $\log H=o(n)$. Indeed one may use $v=\sqrt{4\log(2nH)/n}$. With probability tending to one all counts are below $n(z_0^{P_i}+v)$, by the exponential bound for sums of independent indicators and a union bound. That bound follows by applying the exponential moment estimate $\cosh t\le \exp(t^2/2)$ to centered indicators using convexity.

Choose the uniform matroid in part $i$ with rank
$$
 k_i=\lfloor n(z_0^{P_i}+v)\rfloor+1 .
$$
In our applications $z_0^{P_i}$ has a limit strictly between zero and one, and $r_i=o(n)$, so eventually $r_i\le k_i\le n$. Each tested neighborhood is now nonspanning. This blocks all the required boxes and gives $D_i=n-k_i+1$.

For equal growing targets choose $z_0=1-u_d/P$. The estimate $\binom nr\le(\exp(1)n/r)^r$ gives $\log H=o(n)$ when $r=o(n)$. The expected forbidden count is $n^d u_d/P\to\infty$ and its variance is at most its mean. Thus we can realize the required bounds and forbidden count asymptotic to its expectation simultaneously. Now $D_i/n\to1-\exp(-u_d)$ and $\theta_i=(r-1)/n\to0$, giving sharpness.

For fixed targets take $z_0$ tending to the interior minimizer of the objective in Theorem 3. The same proof applies. To construct deterministically, approximate that minimum on the rational grid of mesh $1/n$ by comparing objective values for grid points in $[0,1)$. The minimizers stay away from the endpoints and the grid minima converge by continuity. Choose an integer deviation margin $h=\lceil n^{2/3}\rceil$, with $v=h/n$. Count violations of the common-neighborhood tests and of a total allowed-count deviation by more than $h n^{d-1}$. Their expected number is below one for all sufficiently large $n$. Reveal tuple states one at a time choosing a value not increasing this conditional expected number. Each common-neighborhood count conditionally remains a sum of independent indicators over the candidate neighbors, with probabilities zero or powers of $z_0$ according to fixed and unrevealed incidences. Its distribution is computed by multiplying the corresponding degree-one probability polynomials. The total count test is a shifted binomial. All numbers have polynomial bit length at fixed targets. The final integer count of violations is zero. This proves the deterministic construction.

## 5. An integral realization over all fields

For an infinite field take the usual $k$ by $n$ Vandermonde array on distinct arguments. To work simultaneously in all characteristics use the following free ring over the integers. For $n\ge2$ let $2^a,3^b$ be the least powers of two and three respectively at least $n$. Put
$$
 m=2^{a-1}3^{b-1},\qquad
 R=\mathbb Z[X]/(X^{2m}-X^m+1),\qquad x=X\bmod(X^{2m}-X^m+1).
$$
It is free of rank $2m=O(n^2)$ on the monomials of degree below $2m$. We have $x^{3m}=-1$ and $x^m(1-x^m)=1$. For every $1\le j<n$, $\gcd(j,6m)$ divides $m$, since $j$ is smaller than both $2^a$ and $3^b$. Hence $ju\equiv m\pmod{6m}$ for some positive $u$. The identity
$$
 1-x^m=(1-x^j)(1+x^j+\cdots+x^{j(u-1)})
$$
makes $1-x^j$ a unit. Thus $1,x,\ldots,x^{n-1}$ have pairwise unit differences.

Build the $k$ by $n$ Vandermonde array over $R$ at these arguments. Every $k$-column determinant is a unit by the Vandermonde identity, so the corresponding square matrix is invertible by its adjugate. Represent every entry by the integer matrix of multiplication on the displayed free basis. The resulting integer block matrix has a two-sided integral inverse on every selection of $k$ column blocks. After passing to any field each such selection is invertible, and every $j$-block selection has rank $2m\min(j,k)$ by extending to or containing an invertible selection. This is precisely the uniform rank function on the sites after division by $2m$. The argument uses only integral identities and works also in characteristics two and three. $\square$
