# Uniform bounds for preperiodic points of rational maps factoring through a large power

**Status.** This is an informal deduction from the many-term radical inequality of [An effective many-term abc inequality and a two-point bound for diagonal curves](ManyTermABC.md). It depends on the geometric argument there and the claimed [OpenAI, *Vojta’s conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). We give the interpolation and rank arguments in full. The arithmetic input remains subject to verification. No priority claim is intended.

## A family in the Morton–Silverman problem

For a rational map $f$ of degree at least two, write $\operatorname{PrePer}(f,K)$ for the points of $\mathbb P^1(K)$ having finite forward orbit. [Morton and Silverman](https://doi.org/10.1155/S1073792894000127) ask for uniformity with the degree of the map and the degree of the ground field fixed. See [Doyle and Hindes, Conjecture 1.1](https://arxiv.org/pdf/2408.14657#page=1) for the precise version on the line.

For $m\ge1$ put
$$N_m=2m^2+m+2,\qquad B_m(w)=2+(N_m-1)mw.$$
For a number field $K$ write $w_K=\#\mu(K)$, the number of roots of unity in $K$.

**Theorem.** Given $m,D\ge1$ one can compute a threshold $k_0(m,D)\ge2$. For every number field of degree at most $D$, every $R\in K(z)$ of degree exactly $m$ and every $k\ge k_0(m,D)$,
$$
g(z)=R(z^k)\quad\Longrightarrow\quad
\#\operatorname{PrePer}(g,K)\le B_m(w_K)\le B_m(2D^2).
$$
More precisely, on the nonzero finite preperiodic points, either $g$ takes at most $N_m-1$ values or every ratio of two such points is a root of unity. The threshold and bound are independent of the heights of all coefficients and of the field discriminant.

Here are three consequences.

1. **Bicritical maps.** Let $f\in K(z)$ have degree $k$ and exactly two distinct geometric critical points. For $k\ge k_0(1,2D)$ one has
   $$\#\operatorname{PrePer}(f,K)\le 32D^2+2.$$
   If both critical points are $K$-rational, $k_0(1,D)$ suffices and the bound is $8D^2+2$.
2. **Bounded outer and inner degrees.** For rational $U,V$ over $K$ of degrees $a,b\ge1$, the map $f(z)=U(V(z)^k)$ has at most $b B_{ab}(2D^2)$ preperiodic points over $K$ for $k\ge k_0(ab,D)$. Neither factor needs to be invertible.
3. **Simultaneous bounded-degree points.** For $g$ in the theorem, fix $L\ge1$. For $k$ above an effective threshold depending on $m,D,L$, even the union of all preperiodic points $x$ with $[K(x):K]\le L$ has size at most $B_m(T(T+1)/2)$, where $T=2D^2 L^4$.

The proof starts from an inequality about arbitrary finite sets. It compares the input ratios with the output cross ratios. Neither the orbits of the critical points nor a bound on bad reduction appears.

## Interpolation with no coefficient heights

Use absolute logarithmic Weil height $h$. For finite $X\subset K^\times$ write $H(X)=\max_{x,x'\in X} h(x/x')$. For $Y\subset\mathbb P^1(K)$ containing at least four points, let $J(Y)$ be the maximum height of a cross ratio of an ordered quadruple of distinct points in $Y$. We use the usual determinant definition, so a Möbius change of coordinates preserves $J$.

**Expansion estimate.** If $\#g(X)\ge N_m$ then
$$
kH(X)\le C(m,D)\big(1+H(X)+J(g(X))\big) \tag{1}
$$
with computable $C$. In particular the estimate tolerates an arbitrary change of output coordinates.

Choose $N=N_m$ inputs $x_i$ with distinct outputs. Divide the inputs by a common $x_1$, writing $u_i=x_i/x_1$ and $t_i=u_i^k$. The $t_i$ are distinct. Normalize the outputs by a Möbius transformation taking the first three to $0,1,\infty$. Write the results as $y_i=[p_i:q_i]$ with finite points represented by $[y_i:1]$ and infinity by $[1:0]$. Thus $h(u_i)\le H=H(X)$ and each coordinate of $y_i$ has height at most $J=J(g(X))$. There is a rational function of degree exactly $m$ sending the $t_i$ to the $y_i$, since input scaling and the output transformation preserve degree.

For every subset $I$ of $2m+2$ indices take the matrix with row $i\in I$ given by
$$
\big(q_i,-p_i,\ t_iq_i,-t_ip_i,\ \ldots,\ t_i^m q_i,-t_i^m p_i\big).
$$
The coefficients of the interpolating numerator and denominator give a nonzero kernel vector. Expand its zero determinant, collecting terms with the same exponents. The resulting relation is
$$
\sum_{\nu} c_{\nu}\left(\prod_{i\in I}u_i^{\nu_i}\right)^k=0. \tag{2}
$$
Here $\nu$ runs over the assignments of $0,0,1,1,\ldots,m,m$ to $I$. Extend $\nu$ by zero on other indices. For each assignment the coefficient, up to sign, is the product of the $m+1$ two-by-two determinants of the output coordinates paired by equal exponent. This follows by grouping the two columns at each exponent in the determinant expansion. Every coefficient is nonzero by distinctness of the outputs, and its height is at most $(m+1)(4J+\log 2)$.

Partition (2) into minimal nonempty zero subsums, independently for every $I$. For any $\nu,\nu'$ in a common block,
$$
k h\left(\prod_i u_i^{\nu_i-\nu'_i}\right)
\le C_1(m,D)(1+H+J). \tag{3}
$$
Here are the arithmetic details. Let $P$ be the projective vector of the terms of the block, $F=\mathbb Q(P)$, and $E$ the field generated by the $u_i$ and normalized output coordinates on $I$. We have $F\subseteq E\subseteq K$. For block size $r\ge3$ the many-term bound with tolerance one reads
$$
h(P)\le \left(\binom{r-1}{2}+1\right)(R_F(P)+\delta_F)+C_2(r,D).
$$
Here $R_F$ counts finite primes where coordinate valuations differ, with weight $\log N\mathfrak p/[F: \mathbb Q]$, and $\delta_F=\log|\operatorname{Disc}F|/[F: \mathbb Q]$. We have $r\le (2m+2)!/2^{m+1}$. Every contact prime lifts to a prime of $E$ supporting a zero or pole of some $u_i$ or some $c_\nu$. The exponent $k$ adds no primes. Summing both signs of the valuations and allowing a factor $[E:F]\le D$ for normalization bounds $R_F$ by twice $D$ times the sum of the heights of these numbers.

Also $\delta_F\le\delta_E\ll_{m,D}1+H+J$ effectively. Indeed a linear combination of the generators of $E$ with integer coefficients in $[0,D^2]$ separates all embeddings for some choice, since each distinct pair excludes at most a fraction $1/(D^2+1)$ of the grid. Its height is at most the sum of the generator heights plus $O_{m,D}(1)$. Multiply this primitive element by the leading coefficient of its primitive integral minimal polynomial to obtain an integral generator of at most $D+1$ times the height. Its polynomial discriminant bounds the field discriminant and is bounded using the product of squared conjugate differences. This gives the estimate without any height attached to $K$ itself. For $r=2$ one has $h(P)=0$. Bounding the height of a coordinate ratio by $h(P)$ and removing the coefficient ratio now proves (3).

## Why the block differences span

Let $W\subset\mathbb Q^N$ be the span of all the differences $\nu-\nu'$ in (3), over all subsets and blocks. These vectors have coordinate sum zero. Take $v\in W^\perp$. On each subset $I$, the weights $\nu\cdot v$ are constant inside each block. Every block contains at least two terms. Thus no subset can have a unique maximizing assignment.

* There are at most $2m+1$ distinct coordinate values of $v$. Otherwise choose $2m+2$ indices of distinct values. In increasing order, the unique maximizing assignment is $0,0,1,1,\ldots,m,m$ by the strict gain from removing any inversion.
* At most $m$ distinct values can each occur twice or more. Otherwise take two occurrences each of $m+1$ distinct values. Again the maximizing assignment is unique, since each equal pair must receive the same exponent.

If all multiplicities were at most $2m$, these restrictions would give at most $2m\cdot m+(m+1)=N-1$ coordinates. Thus some value occurs at least $2m+1$ times. Suppose there is an outlier $v_j$. Take $2m+1$ indices of the common value together with $j$. Since $\sum_i\nu_i=m(m+1)$, equal weights within blocks force equal $\nu_j$ within blocks. Replacing $t_j$ by an indeterminate leaves every block identically zero, by factoring out the common power of $t_j$ before replacement. Here $t_j\ne0$.

This is impossible. The $2m+1$ rows apart from $j$ have one-dimensional kernel. Indeed, a polynomial pair of degree at most $m$ in that kernel must have zero cross product with the true interpolating pair at $2m+1$ distinct inputs. The cross product has degree at most $2m$, so it vanishes identically. Coprimality and exact degree $m$ of the true pair imply scalar proportionality. If the full determinant vanished for every $t_j$, the true interpolant would take the fixed value $y_j$ identically, contradicting $m\ge1$. Thus $v$ is constant and $W$ is the entire coordinate-sum-zero hyperplane.

Choose $N-1$ independent differences and delete their last coordinate. The resulting integer matrix is invertible. Express each $e_i-e_j$ using these differences by Cramer’s rule. The denominator has absolute value at least one and the numerators at most $(N-1)!\,m^{N-1}$. Clearing denominators in the monomial identities and using (3) proves
$$ k h(x_i/x_j)\le C_3(m,D)(1+H+J) $$
for each pair chosen. Any two inputs with distinct outputs can be included. For a pair with coinciding outputs use a third input with a different output and the triangle inequality for heights of products. This proves (1).

## Closing the orbit argument

Let $S$ be any finite forward-invariant subset of $\mathbb P^1(K)$ and $X=S\setminus\{0,\infty\}$. If $\#g(X)<N_m$, each image has at most $m$ possible $k$th powers above it, and each nonzero power has at most $w_K$ roots in $K$. This gives $\#S\le B_m(w_K)$.

Otherwise $g(X)\subseteq S$. Divide all finite points of $S$ by one member of $X$. All resulting projective heights are at most $H(X)$, including zero and infinity. The determinant formula for a cross ratio gives
$$J(g(X))\le 8H(X)+4\log 2.$$
Indeed each of four determinants has height at most $2H(X)+\log 2$ in the usual finite or infinite representatives. Hence $kH(X)\le C_4(m,D)(1+H(X))$.

For nonzero algebraic numbers of degree at most $D$, every positive height is at least an effective $\eta(D)>0$. Enumerate a superset of the numbers of height at most one by coefficient bounds on their minimal polynomials, discard zero and roots of unity, and take certified positive lower bounds for the remaining heights by Kronecker’s theorem and approximation. Include one in the minimum. Thus a threshold exceeding $C_4(m,D)(1+1/\eta(D))$ forces $H(X)=0$. All ratios in $X$ are then roots of unity and $\#S\le w_K+2$.

Every finite set of preperiodic points generates a finite forward-invariant set. This proves the bound for the entire preperiodic set, and the dichotomy follows by including witnesses to both failures. Finally $w_K\le2D^2$ since $\varphi(w_K)\le D$ and $\varphi(n)^2\ge n/2$ by the prime-power formula.

## Consequences and scope

For the bicritical case, the pair of critical points splits over a field $E$ of degree at most two over $K$. Conjugate them to zero and infinity over $E$. Riemann–Hurwitz forces total ramification at both, so their images are distinct. A separate output transformation sending those images to zero and infinity gives a map with divisor $k[0]-k[\infty]$, hence $c z^k$. Undoing only that output transformation puts the conjugated map in the form $R(z^k)$ with $\deg R=1$. Apply the theorem over $E$, using $N_1=5$. This also handles invariant critical pairs. Compare [Göksel and Jones, Theorems 1.1 and 3.1](https://arxiv.org/pdf/2601.20122) for field of definition and finer normal forms.

For the second consequence set $g(z)=(V\circ U)(z^k)$. The identity $V\circ f=g\circ V$ sends preperiodic points to preperiodic points and each fiber of $V$ contains at most $b$ points. Apply the theorem with $m=ab$.

For the third consequence work with a finite union of forward orbits of points of relative degree at most $L$. Every point still has that degree bound. For each selected $N_m$ inputs, their compositum over $K$ has absolute degree at most $D L^{N_m}$. All calculations proving (1) are on such selected inputs. They therefore hold with this degree bound even if the entire set generates a larger field. Ratios of any two finite nonzero inputs have degree at most $DL^2$, sufficient for the height gap. Any torsion ratio then has order at most $T$ and there are at most $\sum_{j=1}^{T}j=T(T+1)/2$ possibilities. This count applies both in a fiber of the power map and in the case of height zero.

[Doyle and Hindes, Theorem 1.4](https://arxiv.org/pdf/2408.14657#page=2) obtain finer information for $z^k+c$ over a fixed number field assuming abc. [Zhang, Theorem A and Corollary 1](https://arxiv.org/pdf/2609.13431#page=2) gives unconditional results for $z^k+c$ for each fixed number field and $k\ge4$, and for $k=3$ when the field excludes $\sqrt{-3}$. The argument here allows arbitrary rational outer maps of bounded degree, varies the number field, and gives a single bound throughout the large-power range. It uses the stronger many-term input. The full Morton–Silverman problem for arbitrary rational maps of fixed degree, including general quadratic maps, is outside this argument.
