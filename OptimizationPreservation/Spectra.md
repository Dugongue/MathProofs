# Exact spectral realization and forced algebraic laws

For every finite dimension there are complementary graph pairs giving independent positive variables and their reciprocals in ordinary Shannon capacity minimization. They realize an entire optimization problem, including its minimizing vectors. A second construction forces any finite algebraic probability law in unrestricted codes. Even for a large alphabet that construction needs only one complementary pair.

Graphs are nonempty, finite and simple. We write $`\sqcup,\boxtimes,\vee`$ for disjoint union, strong product and join, respectively, and use strong powers. A code is an independent set. Let $`E_m`$ be the edgeless graph of order $`m`$. All logarithms are binary.

## The realization statement

Fix $`d\ge 1`$. Build expressions from positive rational constants and $`t_i,t_i^{-1}`$ for $`1\le i\le d`$ by addition, multiplication and maximum. For example any maximum of finitely many positive rational Laurent polynomials is allowed, with arbitrary signed integer exponent vectors and positive coefficients. In logarithmic coordinates $`x_i=\log t_i`$ the logarithms of these expressions are convex.

**Theorem 1.** There is a fixed list of $`2d`$ graphs with positive rational normalizations giving a translation of every such expression $`F`$ to a graph $`G_F`$ and positive integer $`D_F`$ with

```math
\Theta(G_F)/D_F=\min_{x\in[0,1]^d}F(2^x).
\tag{1}
```

Here $`2^x`$ is coordinatewise. A single continuous map $`\rho`$ from the graph spectrum to the cube works for every expression. Each spectral point $`f`$ satisfies

```math
f(G_F)/D_F\ge F(2^{\rho(f)}).
\tag{2}
```

For every $`x`$ there is a single $`f`$ with $`\rho(f)=x`$ giving equality simultaneously for **all** expressions. Thus the images under $`\rho`$ of all minimizing points are exactly all the desired minimizers. The same holds for arbitrary upper bounds on objective values, imposed simultaneously. The pairs may be chosen once in an infinite sequence and truncated at any dimension.

For any nonempty rational polytope $`K\subseteq[0,1]^d`$, the analogous statements hold on $`K`$ with an additional graph depending only on $`K`$, a map into $`K`$, and powers of this graph in the translation. The powers can be chosen so that all optimizing points project to the feasible region even before applying the map into $`K`$.

## Spectral facts

A spectral point is additive on disjoint unions, multiplicative on strong products, normalized by $`f(E_m)=m`$ and monotone under maps preserving distinct nonadjacent pairs. We use [Zuiddam's duality and fractional Haemers examples](https://arxiv.org/abs/1807.00169) and [the join identity of Vrana as recalled in Lemma 4.2](https://arxiv.org/pdf/2512.05357#page=5),

```math
\alpha(G)\le\Theta(G)=\lim_n\alpha(G^n)^{1/n}=\min_f f(G),
\qquad f(G\vee H)=\max(f(G),f(H)).
```

For each field its fractional Haemers parameter is a spectral point bounded above by the rank of any matrix over the field with diagonal one and zero entries at distinct nonadjacent pairs.

We also use the following consequence of [Vrana's probabilistic refinement, Theorems 1.1 and 1.2](https://arxiv.org/abs/1903.01857). For finitely many spectral points $`f_j`$ and nonnegative weights $`\lambda_j`$ summing to one, a single point $`f`$ satisfies

```math
\log f(H)=\sum_j\lambda_j\log f_j(H)
```

on every vertex-transitive graph $`H`$. Indeed the logarithmic refinements obey the four convex conditions in those theorems. Their weighted average is again the logarithmic refinement of a spectral point. The maximum over probability measures gives log evaluation. On transitive graphs each refinement attains its maximum at the uniform law by concavity and averaging automorphisms.

For a transitive graph $`H`$ on $`N`$ vertices with a clique of size $`c`$ one has $`f(H)\le N/c`$ for every point. To see this, cover $`H^n`$ by translates of the product clique. Taking $`\lceil (N/c)^n(1+n\ln N)\rceil`$ independent uniform translates leaves in expectation fewer than one vertex uncovered. Assigning each vertex to one covering clique gives a map to an edgeless graph preserving distinctions. Take $`n`$th roots.

## Independent opposing prices

We use the complementary graph construction in [Chen, Chen, Liang, Mao and Zuoning, Section 22 and Appendix B](https://arxiv.org/pdf/2612.24294#page=33), recording details for the choice of parameters and the spectral conclusions.

For distinct sufficiently large odd primes $`p_i`$ take $`q_i=p_i^4`$. Suppress the index for one pair. Put

```math
m=4q-1,\quad N=2^{m-1},\quad a=\sum_{j=0}^{q-1}\binom mj,\quad b=4q .
```

On the even binary words of length $`m`$ let $`P`$ have edges at Hamming distance $`2q`$ and let $`Q`$ be its complement. Both are transitive under translations. The diagonal gives a code of size $`N`$ in $`P\boxtimes Q`$.

* $`Q`$ has an $`a`$-clique given by the even words of weight at most $`q-1`$ and the complements of odd words of weight at most $`q-1`$. Distances within the two groups are less than $`2q`$ and those across them are greater.
* $`P`$ has a $`b`$-clique. Use [Yu Qing Chen's Hadamard difference set theorem](https://www.sciencedirect.com/science/article/pii/S1071579797901842) with $`h=p^2`$. The resulting difference set of size $`2h^2-h`$ in a group of order $`4h^2`$ has translates meeting pairwise in $`h^2-h`$ points. Their sign rows are orthogonal. Make the first row and column positive by sign changes. Delete that column and convert signs to bits. The first word is zero and all pairwise distances are $`2q`$.
* Over characteristic $`p`$, at distance $`D`$ use the matrix entry $`\binom{D+q-1}{q-1}`$. Since $`(1+X)^q=1+X^q`$, its value as a coefficient of degree $`q-1`$ is one at multiples of $`q`$ and zero elsewhere. Among the allowed even distances only $`0,2q`$ are multiples of $`q`$. For a fixed row word $`u`$ this coefficient comes from $`(1+X)^{q-1}\prod_j(1+X\mathbf1_{u_j\ne v_j})`$, so it has multilinear degree at most $`q-1`$ in the column bits $`v`$. The matrix fits $`P`$ and has rank at most $`a`$.
* In characteristic zero or any other odd prime characteristic, append a positive sign to each sign word and take their Gram matrix divided by $`4q`$. It fits $`Q`$ and has rank at most $`b`$.

Choose the primes so that $`\delta_i=\log(N_i/(a_i b_i))>2^i`$, starting at $`i=1`$. This is possible since $`a\le 3^{q-1}(1+1/3)^m`$. Write

```math
U_i(f)=f(Q_i)/b_i,\qquad V_i(f)=b_i f(P_i)/N_i.
```

Then $`U_i\ge1`$ by the clique in $`P_i`$, and $`U_i V_i\ge1`$ by the diagonal code. At the fractional Haemers point $`f_0`$ over the rationals, and at the points $`f_j`$ over the prime fields of orders $`p_j`$ with $`j\ne i`$, one has $`U_i=V_i=1`$. Indeed the rank bound on $`Q_i`$ and the clique upper bound on $`P_i`$ multiply to $`N_i`$. At $`f_i`$ the other two bounds multiply to $`N_i`$, giving

```math
(\log U_i,\log V_i)=(\delta_i,-\delta_i).
```

Interpolate the logarithmic refinements of $`f_i`$ with weights $`x_i/\delta_i`$ for $`1\le i\le d`$ and give $`f_0`$ all remaining weight. These weights are valid throughout the cube. Transitivity gives $`U_i=2^{x_i}`$ and $`V_i=2^{-x_i}`$ at the resulting point.

For arbitrary $`f`$ set $`\rho_i(f)=\min(1,\log U_i(f))`$. The normalized graph prices

```math
U_i(f)\ge 2^{\rho_i(f)},\qquad
\max(V_i(f),1/2)\ge 2^{-\rho_i(f)}
\tag{3}
```

are simultaneously equalities at the interpolated points. Use these two prices for each variable and inverse. Rational normalization means representing a price by $`f(G)/D`$ for a positive integer $`D`$. Integer multiples are obtained by disjoint copies, so positive rationals are available and denominators can be cleared before each operation. Use disjoint union, strong product and join for addition, multiplication and maximum. Monotonicity of all three numerical operations proves (2), and equality throughout at each interpolated point proves (1). In fact the minimal vectors under componentwise comparison for the $`2d`$ normalized prices are precisely the tuple of variables and reciprocals on the cube, since no two distinct such tuples dominate one another.

## Exact constraints and stability

Write $`K`$ using integer inequalities $`a_j\cdot x\le b_j`$ and include the cube bounds. Put

```math
v(x)=\max(0,\max_j(a_j\cdot x-b_j)).
```

There is a constant $`C>0`$ with $`\operatorname{dist}_2(x,K)\le C v(x)`$ throughout the cube. For a direct proof split the cube into finitely many polytopes according to a maximizing affine form in $`v`$. Take the maximum of one and $`\sqrt d/v(u)`$ over all their vertices with positive violation. On each polytope the estimate extends from vertices by convexity of distance and affinity of $`v`$.

Let $`\pi`$ denote the Euclidean nearest point projection onto $`K`$, continuous by compactness and uniqueness. Each $`\log F(2^x)`$ is Lipschitz with a finite bound $`L`$ obtained recursively. Variables and inverses use bound one, products add bounds, and sums and maxima take the larger bound by comparing ratios. Since $`2^{v(x)}`$ is an allowed expression, one extra normalized graph represents it. Translate $`F`$ and multiply by the $`m`$th power of this extra graph, for an integer $`m>LC`$. Its normalized log price at $`f`$ is at least

```math
\log F(2^{\pi(x)})+(m-LC)v(x),\qquad x=\rho(f).
\tag{4}
```

For each $`x\in K`$ the interpolated point attains equality with zero violation. This gives Theorem 1 on $`K`$ with map $`\pi\circ\rho`$. A log price within $`\epsilon`$ of optimal yields violation at most $`\epsilon/(m-LC)`$ and a projected objective within $`\epsilon`$ of optimal in log scale. The argument works for lower-dimensional polytopes, including points.

For a finite list of translated objectives on the same $`K`$, any further expression in their normalized prices using the three operations has minimum exactly the minimum of the same expression on the original objectives evaluated at a **common** $`x\in K`$. This follows directly from simultaneous domination and simultaneous equality. In particular products and sums allow full reoptimization of the shared variables. Individual minima need not be compatible.

The same construction realizes every continuous convex objective on the cube to arbitrary uniform precision in normalized log price on the interpolated points, with the lower estimate (2) in log scale on the entire spectrum up to that precision. Indeed uniformly approximate the objective from below by maxima of finitely many affine minorants. For each point, strictly separate its vertical translate down by a prescribed tolerance from the closed convex epigraph. The separating functional must have nonzero vertical coefficient since the point lies above the same horizontal coordinate as a point of the epigraph. The affine minorant works on a neighborhood, so compactness suffices. Approximate all coefficients by rationals and clear a common denominator by scaling the objective. Exponentiating then uses only monomials and maximum. This last conclusion involves a graph for each precision. The finite expression and rational polytope theorems are exact.

## Forcing arbitrary algebraic laws in ordinary codes

**Theorem 2.** Let $`\mu`$ be any probability vector on a finite alphabet with real algebraic coordinates. There exist a finite graph $`G`$, a deterministic reading of its vertices, and $`A=\Theta(G)`$ with the following properties.

1. Under a uniform word of any nonempty code $`C`$ of length $`n`$, the observed word $`Y`$ satisfies for every event $`B`$
```math
\Pr(Y\in B)\le \frac{A^n}{|C|}\mu^{\otimes n}(B).
\tag{5}
```
2. There is a constant $`c>0`$ with $`\alpha(G^n)\sim cA^n/\sqrt n`$. Every positive length has strict loss. In **every** maximum code, on any prescribed $`o(n)`$ distinct sites the observed joint law approaches the independent law in total variation.
3. In every sequence of codes with normalized log size tending to $`\log A`$, the empirical observed frequencies converge in probability to $`\mu`$, and every fixed block read cyclically from a uniform origin tends in distribution to the corresponding independent block.

Only letters of positive probability need be used. To see the third statement from the first, empirical deviations have exponentially small probability for independent letters by the exponential moment bound, and the cost in (5) is subexponential. For the cyclic statement the full relative entropy from the independent law is at most $`n\log A-\log|C|`$. The average over all cyclic windows of length $`k\le n`$ of their relative entropies from the product is at most $`k/n`$ times this bound. Indeed apply the entropy chain rule to each subset in the original coordinate order, conditioning on fewer letters than in the full chain. Each site is counted $`k`$ times, and the cross entropy terms are additive. Convexity gives the same bound after averaging origins.

### A positive Laurent polynomial with a prescribed splitting

We first prove a purely algebraic assertion. There are positive rational coefficients $`c_{\ell j}`$ for each positive-probability letter $`\ell`$ and $`0\le j\le 2k`$, for some $`k\ge1`$, such that

```math
F_\ell(t)=\sum_{j=0}^{2k}c_{\ell j}t^{j-k},\qquad F(t)=\sum_\ell F_\ell(t)
```

satisfy the following. The unique minimum of $`F`$ on $`t>0`$ is at some $`1<t_*<2`$, and $`F_\ell(t_*)/F(t_*)=\mu_\ell`$ for every $`\ell`$.

By the primitive element theorem write $`\mu_\ell=h_\ell(\theta)`$ for a single real algebraic $`\theta`$, with rational polynomials $`h_\ell`$ of degree below the degree $`r`$ of $`\theta`$. For rational probabilities take $`\theta=0`$. Their sum is identically one by minimality of the degree. Choose a rational minimal polynomial $`p`$ with $`p'(\theta)>0`$. Take an even $`D=2k\ge 2r+2`$. Choose rational endpoints $`a<\theta<b`$ shrinking to $`\theta`$ so that $`t_*=(\theta-a)/(b-\theta)`$ tends to one from above. We prove that any sufficiently late choice works.

Consider the rational polynomial
```math
M(t)=(1+t)^{D-1}p\left(\frac{a+bt}{1+t}\right).
```
After division by $`(b-a)p'(\theta)/2`$, it tends coefficientwise to $`(t-1)(1+t)^{D-2}`$. This follows by expanding about $`\theta`$ and using $`D-1\ge r`$. In that limit the coefficients of degrees $`k-1,k`$ are nonzero, opposite in sign and equal in magnitude by binomial symmetry. Write $`M_j`$ for the coefficients. Set
```math
u=-M_k/M_{k-1},\qquad H(t)=(1+ut)M(t).
```
Then $`u`$ is rational, positive and tending to one. The middle coefficient $`H_k`$ vanishes exactly. With the same positive normalization, $`H`$ tends to $`(t-1)(1+t)^{D-1}`$, whose coefficients are $`(j-k)\binom Dj/k`$.

Form a rational polynomial $`B`$ of degree at most $`D`$ by $`B_j=H_j/(j-k)`$ for $`j\ne k`$, and choose $`B_k`$ by $`B(-1)=0`$. Thus $`tB'-kB=H`$. With the same normalization $`B`$ tends to $`(1+t)^D/k`$, including the middle coefficient by the condition at $`-1`$. Hence all coefficients are positive. Also $`(1+t)^{D-1-r}`$ divides $`H`$, so $`(1+t)^{D-r}`$ divides $`B`$. Indeed a zero of order $`s\ge1`$ at $`-1`$ in $`B`$ gives order exactly $`s-1`$ in $`tB'-kB`$.

Consequently
```math
B_\ell(t)=B(t)h_\ell\left(\frac{a+bt}{1+t}\right)
```
are polynomials of degree at most $`D`$. Under the same normalization they converge coefficientwise to $`\mu_\ell(1+t)^D/k`$, since division by a fixed power of $`1+t`$ is continuous on polynomials divisible by it. All their coefficients are therefore positive rationals for sufficiently late choices. Set $`F_\ell=t^{-k}B_\ell`$. Their sum is $`t^{-k}B`$, and $`tF'(t)=t^{-k}H(t)`$ vanishes at $`t_*`$. Strict convexity in $`\log t`$ follows from positive coefficients on nonzero exponents of both signs. The claimed proportions follow by substitution. This proves the algebraic assertion.

### Translation and precise finite loss

Use a single pair $`P,Q`$ of the preceding construction with constants $`N,b`$. For exponent $`s=j-k`$ use the raw graph $`L_s=Q^s`$ if $`s\ge0`$, or $`L_s=P^{-s}`$ otherwise, with zeroth power $`E_1`$. Its spectral price on the interpolated interval $`1\le t\le2`$ is $`d_s t^s`$, where $`d_s=b^s`$ for $`s\ge0`$ and $`d_s=(N/b)^{-s}`$ otherwise. Take an integer $`R`$ making all $`R c_{\ell j}/d_s`$ positive integers. Let $`G`$ be the disjoint union of that many copies of $`L_s`$ for each $`(\ell,j)`$, and read $`\ell`$ on them.

At the interpolated point corresponding to $`t_*`$ the sum of prices is $`A=RF(t_*)`$. At every other point $`f`$, put $`t=U(f)`$. The inequality $`V(f)\ge1/t`$ and the global minimality of $`F(t_*)`$ give $`f(G)\ge RF(t)\ge A`$. This uses the raw pair, without clipping. Thus $`\Theta(G)=A`$. The components of any fixed observed word form a product of the corresponding letter subgraphs. Their independence number is at most the product of their prices at $`t_*`$, yielding (5).

To prove the second conclusion, first retain the entire component label, including its copy number. Give each component of exponent $`s`$ independent sampling probability $`d_s t_*^s/A`$ at each site. Under this product law the exponent has mean zero by $`F'(t_*)=0`$, positive variance $`\sigma^2`$, and full integer support from $`-k`$ to $`k`$. Write $`u,v`$ for the total positive and absolute negative exponents of a word, $`S_n=u-v`$. With component string fixed its independence number divided by the product of component prices is
```math
g(u,v)=\frac{\alpha(Q^u\boxtimes P^v)}{b^u(N/b)^v t_*^{u-v}}.
```
Distinct component strings distinguish. Every maximum code uses all their individual independence numbers, so
```math
\alpha(G^n)/A^n=\mathbb E g(u,v).
```
The distribution of component strings in any uniform maximum code has density $`g/\mathbb E g`$ relative to the product law.

For fixed integer $`s=u-v`$ the ratio increases weakly as $`\min(u,v)`$ increases, by the diagonal $`N`$-code. It has a positive limit $`g_\infty(s)`$ since it starts positive and is bounded above by $`2^{-\eta |s|}`$ with $`\eta=\min(\log t_*,1-\log t_*)>0`$. This last bound follows by pricing the same product at $`t=1`$ for $`s\ge0`$ and $`t=2`$ for $`s<0`$. Strict loss holds at every positive length since some words have nonzero sum.

For completeness, Fourier inversion gives uniformly in integer $`s`$
```math
\sqrt n\,\Pr(S_n=s)=
\frac{\exp(-s^2/(2n\sigma^2))}{\sqrt{2\pi\sigma^2}}+o(1).
```
Indeed on $`[-\pi,\pi]`$ the characteristic function has modulus below one away from zero by consecutive support. Near zero it is $`1-\sigma^2 t^2/2+O(|t|^3)`$. Scaling by $`\sqrt n`$ gives convergence in the inversion integral by Gaussian domination near zero and exponential decay elsewhere, uniformly because the phase has modulus one.

Conditional on $`S_n=s`$ for fixed $`s`$, both $`u,v`$ tend to infinity in probability, since their lower tails below half their positive means are exponentially small before conditioning. Therefore $`g`$ converges in conditional mean absolute deviation from $`g_\infty(s)`$ to zero. The exponential upper bound and the uniform local estimate permit summing over $`s`$, giving
```math
\sqrt n\,\alpha(G^n)/A^n\ \longrightarrow\
\frac{\sum_{s\in\mathbb Z}g_\infty(s)}{\sqrt{2\pi\sigma^2}}>0.
```
They also give uniform exponential tails for the endpoint in a uniform maximum code. At each fixed endpoint the conditional component law of that code approaches the product law conditioned on the same endpoint in total variation by the conditional convergence of the density. On any $`l=o(n)`$ prescribed sites the latter conditional law has density
```math
\frac{\Pr(S_{n-l}=s-w)}{\Pr(S_n=s)}
```
relative to the unconditioned product on those sites, where $`w`$ is their exponent subtotal. It is uniformly bounded for large $`n`$ and tends in probability to one by the local estimate and $`w/\sqrt n\to0`$ in probability under the product. This gives convergence in total variation. Truncate the uniform endpoint tails and then forget the extra labels. The product reading has precisely law $`\mu`$, as required.

The finite expression translation optimizes a semialgebraic function of positive variables on a semialgebraic set, since rational affine inequalities in the logarithms become monomial inequalities after clearing denominators. Its optimal value is algebraic by real closed field quantifier elimination. The forced laws above are algebraic as well. Neither result transfers arbitrary infinite descriptions to one ordinary graph.
