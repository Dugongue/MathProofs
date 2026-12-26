# A Pólya urn estimate for generic forms

Let $R=k[x_1,\ldots,x_n]$ over an infinite field of arbitrary characteristic, $n\ge2$, and write $N_j=\binom{j+n-1}{n-1}$ for $j\ge0$ and $N_j=0$ otherwise. All generating degrees are positive. Brackets $[\ ]_+$ truncate a series at the first nonpositive coefficient, replacing that and all later coefficients by zero.

## Results

**Theorem 1.** Suppose $1\le h\le d$ and
$$
 \frac{N_{d-h}}{N_d}\le\frac{n}{2(d-h+n)}. \tag{1}
$$
For every finite degree list $d_i\ge d$, the multiplication map of general forms
$$
 M_T: \bigoplus_i R_{T-d_i}\longrightarrow R_T,
 \qquad (g_i)\longmapsto\sum_i f_i g_i
$$
has maximal rank simultaneously through degree $2d-h$. If $\sum_i N_{2d-h-d_i}\ge N_{2d-h}$ then
$$
 H_{R/(f_i)}(z)=\left[\frac{\prod_i(1-z^{d_i})}{(1-z)^n}\right]_+.
$$
In particular for common degree $d$ it suffices to have $r\ge N_{2d-h}/N_{d-h}$ generators.

* When $2d\le n$ one can take $h=1$.
* When $d=n-1\ge2$ one can take $h=2$. The sufficient generator count in this case is asymptotic to $\frac{8\sqrt3}{9}(27/16)^{n-1}$.
* Whenever $d/n$ stays bounded, the interval reaches $2d-O(1)$ with no restriction on the number of generators.

The theorem uses real probabilities only to count monomials. The proof in the polynomial ring does not use division by any integer in the ground field.

**Theorem 2.** For a finer test at $d\le T<2d$, keep only active indices $d_i\le T$ and put
$$
 e_i=T-d_i,\qquad x_i=N_{e_i}/N_{d_i},\qquad
 \rho_i=\frac{e_i}{e_i+n},\qquad
 \delta_i=\max\{0,\min(x_i,2x_i+\rho_i-1)\}.
$$
One may also replace $\delta_i$ by zero whenever the [scalar test](AllDegrees.md) holds, that is, when $e_i(n-2h_i)\le h_i(h_i-1)$ with $h_i=2d_i-T$. The following are sufficient conditions for the indicated ranks of $M_T$.
$$
 \sum_i\frac{N_{e_i}}{1-\delta_i}\le N_T
 \quad\Longrightarrow\quad\text{injective},
 \qquad
 \sum_i\frac{N_{e_i}}{1+\delta_i}\ge N_T
 \quad\Longrightarrow\quad\text{surjective}. \tag{2}
$$
In particular, in common degree with $e=T-d$, the only possible exceptions to maximal rank are strictly inside the interval centered at $N_T/N_e$ of half-width $\delta N_T/N_e\le N_T/N_d$.

## Compression and a joint distribution

Let $0\le e<d$, $T=d+e$, and let $U\subseteq R_e$, $V\subseteq R_d$ have the same codimension $q$. Write $p=q/N_e$, $x=N_e/N_d$, $\rho=e/(e+n)$. We prove
$$
 \frac{\operatorname{codim}_{R_T}(UV)}{N_T}
 \le p+\min(x,2x+\rho-1)p(1-p), \tag{3}
$$
where $UV$ is the span of all products.

Take bases with distinct leading monomials under a fixed monomial order, and denote their exponent sets by $A,B$. Then $\dim UV\ge|A+B|$. Simultaneously compress both sets on each pair of labels $i<j$ toward the smaller label. In each fiber with other coordinates fixed, replace the possible exponents of $x_j$ by an initial interval of the same cardinality. This cannot increase the sumset. For fixed remaining output coordinates each pair of nonempty input fibers of sizes $a,b$ gave at least $a+b-1$ sums by an increasing path. The compressed contributions are initial intervals of exactly those sizes, with union of size their maximum. Repeating terminates since every change lowers the total of the labels of all letters across the two sets. This is the [pair compression argument](Proof.md) with two different input spaces. We can therefore assume $A,B$ closed under replacing a label by any smaller one.

Choose a random probability vector $P=(P_1,\ldots,P_n)$ uniformly on the simplex, by taking the successive spacings of $n-1$ independent uniform points of $[0,1]$ put in increasing order and including the endpoints. Conditional on $P$ draw independent labels with those probabilities. For any $l$ draws the count vector is uniform on the degree-$l$ exponent vectors. In fact for $|u|=l$ its probability is
$$
 \frac{l!}{\prod_i u_i!}\,\mathbb E\prod_i P_i^{u_i}
 =\frac{l!(n-1)!}{(l+n-1)!}=1/N_l.
$$
The integral identity follows by integrating on the simplex with constant density $(n-1)!$, successively using $\int_0^1 t^a(1-t)^b\,dt=a!b!/(a+b+1)!$ for nonnegative integers. This last formula follows by integration by parts.

Let $X,Y,Z$ be the count vectors of three disjoint blocks of $e,e,d-e$ draws respectively. Then $X+Y+Z$ is uniform in degree $T$. Write $\alpha=|A|/N_e=1-p$ and $\beta=|B|/N_d=1-xp$. We claim
$$
 \Pr(X\in A,\ Y+Z\in B)\ge\alpha\beta. \tag{4}
$$
Conditional on $P$ these events are independent. Both conditional probabilities are increasing functions of the independent uniform points used to construct $P$. Indeed increasing any point can only increase every ordered cut weakly, so inverse distribution sampling using the same uniforms can only lower the sampled labels. Membership in either compressed set is preserved. Increasing functions of independent real variables have nonnegative covariance. For a single variable this follows by taking the expectation of the product of differences at two independent copies, and the general assertion follows by induction using conditional covariance. This proves (4).

## A second chance to split the monomial

For the two equal blocks the following correlation estimate is useful,
$$
 \Pr(X\in A,\ Y\in A)\le \alpha^2+\rho\alpha(1-\alpha). \tag{5}
$$
We include the calculation of the Dirichlet-multinomial spectrum. Let $Kf(u)=\mathbb E[f(Y)\mid X=u]$ on degree-$e$ count vectors. Symmetry of the joint law makes $K$ self-adjoint for the uniform measure. Denote falling and rising factorials by $(a)_{\underline j}$ and $(a)_{\overline j}$. For $b_i\ge0$ with integer sum $j\le e$ and integer entries, put $f_b(u)=\prod_i(u_i)_{\underline{b_i}}$. Conditional multinomial moments count ordered choices of distinct positions, and conditioning on $X=u$ weights the simplex density by $\prod P_i^{u_i}$. The same integral as above gives
$$
 Kf_b(u)=\frac{(e)_{\underline j}}{(e+n)_{\overline j}}
                   \prod_i(u_i+1)_{\overline{b_i}}.
$$
Thus $K$ preserves polynomials of degree at most $j$ and acts modulo lower degrees by the scalar $(e)_{\underline j}/(e+n)_{\overline j}$. Indeed the falling factorial products span the filtered polynomial spaces by their leading terms. At $j=e$ they include nonzero multiples of every point indicator. Self-adjointness therefore gives the same scalar on each successive orthogonal difference, with all nonconstant eigenvalues at most $e/(e+n)$. Apply this to the centered indicator of $A$ to obtain (5). For $e=0$ the space consists of constants alone.

Both events
$$
 \{X\in A,\ Y+Z\in B\},\qquad \{Y\in A,\ X+Z\in B\}
$$
force the total count vector into $A+B$. Each has probability at least $\alpha\beta$, and their intersection is contained in $\{X,Y\in A\}$. Hence the relative size of the sumset is at least
$$
 \max\{\alpha\beta,\ 2\alpha\beta-\alpha^2-\rho\alpha(1-\alpha)\}
 =1-p-\min(x,2x+\rho-1)p(1-p).
$$
This proves (3).

## Complementary kernels and ranks

Work over an algebraic closure. For $0\ne\lambda\in R_T^*$ and $0\le j\le T$, let
$$
 K_j=\{a\in R_j: \lambda(aR_{T-j})=0\}.
$$
The spaces $K_{e_i},K_{d_i}$ have equal codimension $q_i$ by transposition. Stratify the punctured space of functionals by all these ranks simultaneously. Write $cN_T$ for the dimension of one nonempty stratum and put $p_i=q_i/N_{e_i}$.

A tangent vector $\psi$ to that stratum annihilates $K_{e_i}K_{d_i}$ for every active $i$. Indeed in bases exhibiting an invertible block of size $q_i$ and zeros elsewhere, border that block by a kernel row and column. Differentiating the vanishing determinant gives the block determinant times the corresponding entry of $\psi$. It follows from (3) that
$$
 c\le p_i+\delta_i p_i(1-p_i).
$$
The replacement of $\delta_i$ by zero under the scalar test is valid by [the normalized downset argument](AllDegrees.md), using $K_{e_i}R_{h_i}\subseteq K_{d_i}$ as in [the product reduction](Proof.md). Since $0\le\delta_i\le x_i<1$, we have
$$
 c\le(1+\delta_i)p_i,\qquad 1-c\ge(1-\delta_i)(1-p_i).
$$

Let $a$ be the dimension of the space of generator tuples and $L=\sum_i N_{e_i}$. The incidence of tuples and projective functionals on the stratum annihilating $M_T$ has dimension at most
$$
 a-1+cN_T-\sum_i q_i,
$$
since each generator independently satisfies $q_i$ linear constraints. Under the surjectivity hypothesis in (2), $\sum_i q_i\ge cN_T$, so a general tuple has no projective annihilator. Under the injectivity hypothesis, $L-\sum_i q_i\le (1-c)N_T$, giving an incidence dimension at most $a-1+N_T-L$. Here $L\le N_T$. If $L<N_T$ there is always an annihilator and the general projective fiber has dimension at most $N_T-L-1$, by the fiber dimension theorem, proving injectivity. When $L=N_T$ the bound directly excludes a general projective annihilator. There are only finitely many strata. This proves Theorem 2.

Under (1), for every $T\le2d-h$ and every active $i$ we have $e_i\le d-h$ and $d_i\ge d$. Therefore $2x_i+\rho_i\le1$ and $\delta_i=0$. One of the tests in (2) always applies. The ranks hold simultaneously on a nonempty open since there are finitely many degrees and each condition is given by minors. The open has points over every infinite ground field. Before degree $2d$ the formal series coefficients are $N_T-\sum_i N_{T-d_i}$. Once the quotient vanishes it stays zero by generation in degree one. This proves Theorem 1.

## Proportional degrees and generator counts

For $h=1$ the ratio in (1) is $d/(d+n-1)$, giving the stated case $2d\le n$. For $d=n-1=m\ge2$, $h=2$ gives the ratio $(m-1)/(2(2m-1))$, while the right hand side is $(m+1)/(2(2m-1))$. The count at this cutoff is
$$
 \frac{N_{2m-2}}{N_{m-2}}=
 \frac{\binom{3m}{m}}{\binom{2m}{m}}
 \frac{(2m)^2(2m-1)^2}{(3m)(3m-1)m(m-1)}
 \sim \frac{8\sqrt3}{9}\left(\frac{27}{16}\right)^m
$$
by Stirling's formula.

In general one may take
$$
 h=\min\left(d,\left\lceil
 \frac{\log(2(d+n)/n)}{\log(1+(n-1)/d)}
 \right\rceil\right).
$$
Indeed $N_{d-h}/N_d\le(d/(d+n-1))^h$ by successive ratios. At the cap $h=d$ use $N_d\ge2$ directly. Thus if $d/n$ stays bounded, $h$ stays bounded as well.

More precisely, suppose $d/(n-1)\to\kappa\in(0,\infty)$. Put $\Phi(u)=(1+u)\log(1+u)-u\log u$. For the sufficient count $r_0=\lceil N_{2d-h}/N_{d-h}\rceil$,
$$
 \frac{\log r_0}{n-1}\longrightarrow \Phi(2\kappa)-\Phi(\kappa)<\log2.
$$
The limit follows by Stirling's formula. The difference has derivative $\log((1+1/(2\kappa))^2/(1+1/\kappa))>0$ and tends to $\log2$ as $\kappa\to\infty$. In this regime $r_0$ is within a bounded factor of the smallest possible count for vanishing before degree $2d$. Indeed that vanishing forces $r\ge N_{2d-1}/N_{d-1}$ by dimension, and the shift from $1$ to $h$ changes the ratio by only boundedly many consecutive factors bounded in terms of $\kappa$. This comparison concerns early vanishing, not the smallest count for which the series is correct.

## Comparison with earlier results

The incidence and compression framework is given in [the critical-count proof](Proof.md), drawing on V. Vojdanovski, [Fröberg’s Conjecture in Four Variables](https://hexagonmath.org/2612.00504v3), Appendix A, and [Fröberg’s Conjecture in Large Degree](https://hexagonmath.org/2612.06320v1). The [all-degree count](AllDegrees.md) is independent of degree and remains useful for fixed $n$ and very large $d$. The present argument treats the two complementary kernels separately, using their equal codimensions, and permits two different ways to split the same random monomial.

G. Nenashev, [A note on Fröberg’s conjecture for forms of equal degrees](https://arxiv.org/abs/1512.04324), gives a window of half-width $N_e$ at degree $d+e$ in characteristic zero for a class of generating families. For unrestricted general forms, $N_{d+e}/N_d\le N_e$ by monomial factorization, so the window above is no wider and can disappear. For the regime of fixed generating degree and sufficiently many variables see [Boij, Dannetun and Lundqvist](https://arxiv.org/abs/2605.03872) and [Vojdanovski](https://hexagonmath.org/2610.00195v1). The bounded ratio $d/n$ here allows both parameters to grow.

The spectrum in (5) is classical. See K. Khare and H. Zhou, [Rates of convergence of some multivariate Markov chains with polynomial eigenfunctions](https://arxiv.org/abs/0906.4242), on the Dirichlet-multinomial Gibbs sampler. The calculation above establishes the particular inequality needed without importing a spectral theorem about that sampler.