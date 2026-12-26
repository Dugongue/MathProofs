# Finite-field rigidity at growing target rank

The high-rank limit for a fixed approximation rank does not give bounds uniform in a growing target rank. We give a finite-parameter inequality over finite fields. It yields a positive constant fraction of the support product even for logarithmically growing target rank, and a logarithmic improvement on the inverse-rank scale for polynomially growing sublinear targets.

## 1. Result

Let $L$ have rank $k$ over $\mathbb F_q$, with scalar rows and columns of arbitrary positive masses. Every nonzero column combination has support of mass at least $D$ and every nonzero row combination has support of mass at least $E$. For matrices $N$ let $w(N)$ sum the products of endpoint masses over nonzero entries. Let $M$ be any matrix of rank at most $l<k$.

**Theorem 1.** Choose integers $1\le b\le t\le k$. Write
$$
 c=\frac{q}{q-1},\quad \rho=c(1-q^{-(k-t+1)}),\quad
 H=\binom tb(q-1)^b,\quad
 K_b=1-\left(1-\frac1{2b}\right)2^{-1/(2b-1)} .
$$
Then
$$
 \boxed{\displaystyle
 \frac{w(L-M)}{DE}\ge
 \frac{\rho^2 K_b/c-\rho q^l/(bH)}{1+2(b-1)/t}.}
$$
A second bound, including when $H$ only barely exceeds $q^l$, is
$$
 H>q^l\quad\Longrightarrow\quad \frac{w(L-M)}{DE}\ge \frac{\rho}{2b}.
$$

In particular take fixed $q$, $k\to\infty$ and $t=\lfloor k/2\rfloor$. If $b=o(k)$ and $q^l=o(H)$ then
$$
 \frac{w(L-M)}{DE}\ge cK_b-o(1/b).
$$
For $l\le(1-\delta)\log_q k$ with fixed $0<\delta<1$, one may take $b=1$ and obtain $3c/4-o(1)$. More generally if $l/\log k\to\infty$ and $l=o(k)$, then
$$
 \liminf_{k\to\infty}
 \frac{w(L-M)}{DE}\frac{l}{\log_q(k/l)}
 \ \ge\ \frac q{q-1}\frac{1+\log 2}{2},
$$
where $\log$ without a base denotes the natural logarithm. For example at $l=\lfloor k^\alpha\rfloor$, $0<\alpha<1$, this gains a factor of order $\log k$ over the general bound $(2l+1)/(l+1)^2$ of [Exact Rank Distance](../ExactRankDistance/RankDistance46.md).

For fixed $l$ the stronger constant $27c/32$ is available from [High-Rank Rigidity](../HighRankRigidity/HighRankRigidity50.md). Here all parameters in the first two bounds are explicit and $l$ is free to grow.

## 2. Packing independent sets into the site masses

Let $v_j$ denote the scalar columns of $L$ with masses $m_j$. If a subspace of their span has dimension less than $t$, the columns outside that subspace have total mass at least $\rho E$. Indeed the annihilator has dimension $d\ge k-t+1$. Average the support of a uniform nonzero functional from this annihilator. Every such functional gives a nonzero row combination of $L$, and each column outside the subspace is seen with probability
$$
 \frac{q^d-q^{d-1}}{q^d-1}\le 1/\rho.
$$
This proves the assertion.

There is a random independent $t$-set of columns such that the distribution of a uniform member, averaged over the random set, is bounded coordinatewise by $m_j/(\rho E)$. To prove this, take the convex hull of the uniform probability vectors of all independent $t$-sets and add the nonnegative orthant. If the proposed upper-bound vector were outside, separation from this closed convex set would give a nonnegative linear price vector $p$ such that every independent $t$-set has average price strictly larger than $\sum_j m_j p_j/(\rho E)$. Nonnegativity follows because the set is closed under coordinatewise increases. But scanning in increasing price and keeping independent columns until $t$ are obtained, the last price $\lambda$ has all strictly cheaper columns in a span of dimension below $t$. Thus at least $\rho E$ mass has price at least $\lambda$. The selected average price is at most $\lambda\le \sum_jm_jp_j/(\rho E)$, a contradiction.

By scaling the averaged distribution by $\rho E$ obtain a column submeasure $\nu$ of mass $C=\rho E$ bounded by the original column masses. Transpose for a row submeasure $\mu$ of mass $R=\rho D$.

For the second bound of Theorem 1 simply choose prices equal to the column weights of $N=L-M$ on the row side. The same greedy argument gives $t$ independent $L$ columns whose corresponding $N$ columns each have weight at most $w(N)/(\rho E)$. Among combinations using $b$ distinct chosen indices and nonzero coefficients, two different combinations have the same image under $M$ when $H>q^l$. Their difference is a nonzero column combination of $L$ equal to the corresponding combination of $N$, involving at most $2b$ columns. This gives $D\le2b w(N)/(\rho E)$.

## 3. Pairing random combinations

Draw the independent column set in the packing. Conditional on this set let $X$ be a uniform coefficient vector supported on exactly $b$ of its indices with all selected coefficients nonzero. There are $H$ equally likely choices. Partition them by the value of $MX$. Draw one cell with probability proportional to size and then draw two independent vectors $X,X'$ uniformly within that cell. Both marginals are unchanged. The probability of equality conditional on the chosen independent set is the number of cells divided by $H$, at most $q^l/H$.

Whenever $X\ne X'$, independence gives
$$
 0\ne L(X-X')=N(X-X'),
$$
so the expected mass of differing row entries between $NX$ and $NX'$ is at least $D(1-q^l/H)$.

We need an upper estimate within the row submeasure $\mu$. For a fixed scalar row and a fixed independent set let $p$ be the fraction of its $N$ entries on that set which are nonzero. Conditioning the pair to lie in a common cell can only reduce its disagreement probability at this row compared to two independent draws without the cell constraint. Indeed the agreement probability is the sum of squares of the probabilities of the field values, a convex function of that probability vector.

Set
$$
 f(p)=\frac{1-(1-cp)^{2b}}{c}.
$$
For uncoupled draws made with replacement of indices and fresh independent nonzero coefficients, the disagreement probability is $f(p)$. Here are details including the correction for distinct indices. Given an ordered choice of $b$ indices, let $a_j$ be the corresponding $N$ entries and set $\phi(a)=1-c\,1_{a\ne0}$. The random linear combination has a law invariant under multiplication by every nonzero scalar. Its mean value of $\phi$ is $\prod_j\phi(a_j)$. Indeed adding an independent uniform nonzero scalar to a fixed value $u$ multiplies $\phi(u)$ in expectation by $-1/(q-1)$, directly by counting. A zero summand leaves it unchanged. For two independent choices the corresponding mean for the difference is therefore the square of the mean product over the index choices, by concatenating the two independent lists with signed coefficients. With replacement this gives $(1-cp)^{2b}$.

To pass to a uniform sequence of distinct indices, start with independent draws from the $t$ positions. At step $j$ keep the draw if unused in the corrected prefix, otherwise replace it by a uniform unused position. The resulting sequence is uniform without replacement. The chance of replacement is $(j-1)/t$. Conditional on replacement the old and new position each have uniform marginal by permutation symmetry. Thus the expected change in the product of the $\phi$ values in absolute value is bounded by
$$
 \sum_{j=1}^b 2cp\frac{j-1}{t}=\frac{cp\,b(b-1)}{t}
$$
by telescoping, since every factor has absolute value at most one. Squaring the mean product costs at most twice this error. Dividing by $c$ shows that the disagreement probability in the actual paired experiment is at most
$$
 f(p)+\frac{2p\,b(b-1)}{t}.
$$

## 4. Charging the two directions jointly

Write $W_0$ for the weight of $N$ using the two submeasures, and $\delta=W_0/(RC)$. Let $W_1$ be its weight under the remaining row mass and column submeasure, and $W_2$ its weight under the row submeasure and remaining column mass. These are disjoint in the measure decomposition, so $w(N)\ge W_0+W_1+W_2$.

The mean of $p$ under the random independent column set and a $\mu$-weighted row is $\delta$. The function $f$ is concave on $[0,1]$, since an even power of an affine function is convex. The expected disagreement mass on the row submeasure is at most
$$
 R\left(f(\delta)+\frac{2\delta b(b-1)}t\right).
$$
On the remaining row mass use the union bound on the $2b$ terms. Each index has marginal $\nu/C$ after averaging over the independent set, so the additional disagreement mass is at most $2b W_1/C$. Hence
$$
 DC(1-q^l/H)\le RC\left(f(\delta)+\frac{2\delta b(b-1)}t\right)+2b W_1 .
$$
The transposed argument uses the very same two submeasures and gives the analogous bound with $ER$ and $W_2$. Adding, dividing by $2b$, and accounting for $W_0$ yields
$$
 \left(1+\frac{2(b-1)}t\right)\frac{w(N)}{DE}
 \ge \rho^2\left(\delta-\frac{f(\delta)}b\right)
       +\frac{\rho}{b}(1-q^l/H).
$$
Here we used $W_0\le w(N)$ for the correction term. Since $\rho\le c$, the right side is at least
$$
 \frac{\rho^2}{c}\left(u+\frac{(1-u)^{2b}}b\right)-\frac{\rho q^l}{bH},
 \qquad u=c\delta.
$$
The parenthesis is convex with minimum $K_b$ at $u=1-2^{-1/(2b-1)}$. This proves the first inequality.

## 5. Passage to growing targets

We have $\rho\to c$ for $t=\lfloor k/2\rfloor$, and $bK_b\to (1+\log 2)/2$ by the first-order expansion of the exponential. The claimed estimate for $b=o(k)$ and $q^l=o(H)$ follows immediately.

When $l/\log k\to\infty$ and $l=o(k)$, fix any $\xi>0$ and take
$$
 b=\left\lceil \frac{(1+\xi)l}{\log_q(k/l)}\right\rceil.
$$
Then $b\to\infty$, $b=o(k)$ and $\log_q(t/b)/\log_q(k/l)\to1$. Since $\binom tb\ge(t/b)^b$, the logarithm of $H$ to base $q$ is at least $(1+\xi/2)l$ eventually. Apply the estimate and let $\xi$ decrease to zero to obtain the stated limit inferior. $\square$
