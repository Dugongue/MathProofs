# Finding all roots on a cyclic subgroup

Let $K=\mathbb F_p[T]/(F)$, where $F$ is monic irreducible of degree $m$. Give $g\in K^\times$ with its order $N$, and a nonzero dense polynomial $f\in K[Y]$ of degree $s$. Take the trivial subgroup separately by evaluation at one and repeated division. Write $L_N[c]=\exp((c+o(1))\sqrt{\ln N\ln\ln N})$ as $N\to\infty$.

**Theorem.** One can list all $0\le i<N$ with $f(g^i)=0$, together with the roots and multiplicities, deterministically in
$$
 L_N[2\sqrt 6]\,(1+s+m+\log p)^{O(1)}
$$
bit time and polynomial working space in the input length. The bound uses the order of the supplied element, even when the ambient field is much larger. No factorization of the order is required.

We use the analytic estimate in Kaiyi Zhang, [*Deterministic discrete logarithms in finite fields via lattice Gaussian sums*](https://hexagonmath.org/2612.01628v1), preprint v2.2, 13 December 2026, Proposition 4.1. We adapt the arithmetic from Sections 2–4 to two successive quotients. The second quotient may have zero divisors. Each short multiplier either produces a proper factor immediately or is invertible, in which case we recover a whole idempotent.

## Prefixes separate the roots

Compute $H=\gcd(f,Y^N-1)$ by modular powering. It is split and squarefree since the $N$ distinct powers of $g$ exhaust the roots. Ignore constant factors. At any stage let $H$ denote a current monic factor of degree $k$ and put $D=mk$. In $K[Y]/H$ form
$$
 Z_U=\sum_{0\le i<U}\sum_{0\le j<N}(g^iY^{-1})^j,\qquad 0\le U\le N.
$$
At each root $g^a$ of $H$ this equals $N$ if $a<U$ and zero otherwise. Thus $Z_U/N$ is the prefix idempotent. There is no characteristic wraparound because each root occurs at most once and $p\nmid N$.

Start with $[0,N)$. Bisect each nonempty interval using $U$ at its midpoint. The gcd with $Z_U$ gives the right part and division gives the left. If the procedure below returns a proper factor instead, recurse on the two factors at the *same* interval. There are at most $s-1$ extra such splits and $O(s(1+\log N))$ calls altogether, by charging bisections to roots. A singleton gives the exponent. Repeated division of the original polynomial by each resulting linear factor gives the multiplicity.

## Two shifts at the cost of one search

Put $n=\lceil\log_2(N+1)\rceil$, choose $1\le d\le n$, and set $B=2^{\lceil n/d\rceil}$. Write $i,j$ in $d$ radix-$B$ digits $x_a,y_b$, starting at position zero. Take integer representatives of
$$
 U_{ab}=g^{B^{a+b}},\qquad V_b=(Y^{-1})^{B^b}
$$
in the basis $T^uY^v$ for $0\le u<m,0\le v<k$, with coefficients in $[0,p)$. These are nonzero. Lift $Z_U$ to the sum $Z$ of the products $\prod_{a,b}U_{ab}^{x_ay_b}\prod_bV_b^{y_b}$ before any reductions. Each product has at most $E=d^2B^2+dB$ factors with repetition.

Set $M=64+D+n+\lceil\log_2 p\rceil$, $R=(E+1)M^{20}$. If $N\le M$, simply enumerate. Otherwise $\log R=O(n)$. Lift $F,H$ with lower coefficients in $[0,p)$ in the same basis, keeping them monic in $T,Y$ respectively. For shifts $0\le\nu,\eta<R$ reduce in the free integer algebra
$$
 \mathcal A=\mathbb Z[T,Y]/(F-p\nu,H-p\eta).
$$
These shifts preserve the target modulo $p$. Write $A=1+Dp(R+1)$, $C=A^D$. In the coefficient $\ell^1$ norm multiplication by $T$ has operator norm at most $A$. Multiplication by $Y$ has norm at most $A^m$, by reducing $Y^k$ and then the powers of $T$ from its coefficients. Thus multiplication by any basis monomial costs at most $C$ in norm. It follows that
$$
 \|uv\|_1\le C\|u\|_1\|v\|_1,\qquad
 \|Z\bmod\mathcal A\|_1<2^J,\qquad
 J=1+2n+E\lceil\log_2(CDp)\rceil .
$$
Use blocks of $h=2D(D+\lceil\log_2 C\rceil)$ distinct primes each, for $\lceil 2D(J+3)/h\rceil$ blocks.

Here is a deterministic way to supply them. Among odd primes $r\le R$, discard $p$, primes $\le 2(d^2+d)D$, and those killing any digit base identically. For the last test one nonzero coefficient per base rules out at most $\log_2 p$ primes. At least $R/(4\log_2 R)$ primes remain by the elementary central binomial coefficient bound $\pi(R)\ge R/(2\log_2 R)$ for these $R$ (Zhang, Lemma 3.2).

For each remaining prime at least half the $t\in\mathbb F_r$ leave every base nonzero as a polynomial in $Y$, by avoiding zeros of one nonzero coefficient in $T$ per base. As $F(t)/p$ has fibers of size at most $m$, at least a fraction $1/(4m)$ of the $R$ shifts $\nu$ admit such a $t$ with $F(t)=p\nu\bmod r$. Here each residue occurs at least $R/(2r)$ times. Choose the shift maximizing the count, using the least admissible $t_r$ per retained prime. With those choices fixed, at least half the $y$ avoid all base zeros at $t_r$. The same argument for $H(t_r,y)/p$ gives a shift $\eta$ retaining at least
$$
 R/(64D\log_2 R)>2D(J+3)+h
$$
primes with usable pairs $(t_r,y_r)$. The inequality follows from $\log_2 R\le 24M$, $\log_2 A\le 27M$, $J\le 32(E+1)M^2$ and $h\le 60M^3$. Take the least eligible $y_r$. The two maximizations are successive scans, each costing $R^3\operatorname{poly}(M)$ bit time by trial division and direct evaluation. Retain the shifts and regenerate the pairs in increasing prime order when needed, in $R^2\operatorname{poly}(M)$ time per pass. No prime list is stored.

## An invertible multiplier or a factor

For each block let $W$ be the product of its primes. Modulo each $r\mid W$ form the polynomial
$$
 Q_r=\frac{F(T)-F(t_r)}{T-t_r}\,
       \frac{H(t_r,Y)-H(t_r,y_r)}{Y-y_r}.
$$
These are polynomial divided differences. In $\mathcal A/r$ both $T-t_r$ and $Y-y_r$ annihilate $Q_r$. For the second assertion the first factor permits replacing $t_r$ by $T$ in $H(t_r,Y)$. The coefficient at $T^{m-1}Y^{k-1}$ is one, even at repeated roots. Combine coefficients by CRT into $Q_W$ keeping that coefficient one.

Take the integer lattice generated by $Q_W$ and $W$ times all basis monomials except the indicated top monomial. Its determinant is $W^{D-1}$. The first vector $U_W$ of a deterministic $3/4$-LLL reduced basis has
$$
 C\|U_W\|_1\le C\sqrt D\,2^{(D-1)/4}W^{1-1/D}\le W^{1-1/(2D)}
$$
by the Gram–Schmidt length inequalities and $W\ge 2^h$. Block bit lengths are polynomial in $M$, so the integer lattice step takes polynomial time per block. Since $p\nmid W$, no reduced basis vector vanishes modulo $p$. Compute $\gcd(H,U_W\bmod p)$ over $K$. A nonconstant gcd is proper by the degree bounds and yields the alternative split above.

Otherwise every multiplier is a unit modulo $p$. Let $P=\prod_W W$, $V=\prod_W U_W$ and $L=VZ$ in $\mathcal A$ for the last two products. Then
$$
 \|L\|_1<2^JP^{1-1/(2D)}\le P/8,
 \qquad L\equiv V Z(t_r,y_r)\pmod r .
$$
The congruence follows from the two annihilators. Thus **one scalar evaluation** per prime supplies the residues of all $D$ coefficients. For each coefficient $c$ let $P_r=P/r$ and $u_r=[(c\bmod r)P_r^{-1}]_r$ in $[0,r)$. Then $\sum_r u_r/r=w+c/P$ for an integer $w$. Truncate each fraction downward at $\lceil\log_2(8R)\rceil$ binary places and round the sum to the nearest integer to get $w$. Accumulate $\sum_r u_rP_r-wP$ modulo $p$ to recover $c\bmod p$. Rescanning the blocks per prime gives $P_r$ modulo $r,p$ and $V$ modulo $r$ using fixed LLL tie choices. The first pass already gives $P,V$ modulo $p$. Total arithmetic outside scalar evaluations costs $R^3\operatorname{poly}(M)$ and polynomial space. Invert $V$ modulo $p$ in $K[Y]/H$ to obtain $Z_U$.

## Scalar evaluations and time

At $(t_r,y_r)$ all digit bases are nonzero. Find a generator of $\mathbb F_r^\times$ and logs of the bases by scanning powers, in $O(r^2+r(d^2+d))$ modular operations. On each of at most $d^2$ digit boxes obtained by splitting both prefixes at the most significant differing digit, the product is a generator power with exponent $x^t\alpha y+\beta^t y$. Fourier inversion modulo $r-1$ now applies exactly as in Zhang, Section 4. The box has at most $N^2$ points. With $b=n+\lceil\log_2 r\rceil$, absolute errors $2^{-20b}$ in the Fourier weights and box sums suffice for rounding by the bounds $2^{2b}$ on both magnitudes. More explicitly, for a generator $a$ let $w_j=\sum_{z=0}^{r-2}[a^z]_r\exp(-2\pi\mathrm i jz/(r-1))$ using least nonnegative residues. Multiply each positive-frequency box sum (including frequency zero) by its $w_j$, sum and divide by $r-1$. This recovers the integer sum of the representatives before reduction modulo $r$. The error is at most $2^{2b+1}2^{-20b}+2^{-40b}$ per box after division. Round each box separately. The weights take $O(r^2)$ polynomial-bit operations by direct summation for all frequencies. Proposition 4.1 applies in dimension $2d$ with $b=O(n)$ and rational phases of $O(n)$ bits.

Put $X=\sqrt{n\log_2 n}$ and $d\sim c\sqrt{n/\log_2 n}$. The proposition gives at most $2^{O(d)}X^{3d}\operatorname{poly}(n)$ bit operations per box and frequency, with polynomial space. There are at most $R^2d^2$ such calls per prefix. Since $R=2^{2n/d}M^{O(1)}$, the leading coefficient in units of $X$ after extracting a polynomial in $M$ is at most $\max(6/c,4/c+3c/2)$. Taking $c=\sqrt{8/3}$ proves the theorem.

## Consequence for complete factorization

Given a primitive element of **the prime field** $\mathbb F_p$, complete dense factorization over $K$ takes $L_p[2\sqrt6]\,(1+s+m+\log p)^{O(1)}$ deterministic bit time and polynomial space. This is a sufficient input condition. A candidate base can be checked by Zhang's Theorem 1.1 since the least logarithm of its inverse is its order minus one.

For a squarefree monic input $h$, compute the fixed algebra of $x\mapsto x^p$ on $K[Y]/h$ by $\mathbb F_p$-linear algebra. By CRT it has one copy of $\mathbb F_p$ per irreducible factor. If its dimension exceeds one, take a nonscalar element and compute its minimal polynomial over $\mathbb F_p$ by the first linear dependence of its powers. This polynomial is split with at least two distinct roots. Separate zero directly and apply the theorem with $N=p-1$ to find the other roots. Taking gcds with the element minus each root splits $h$. Recurse until each fixed algebra has dimension one. For repeated factors first split off a proper nonconstant gcd with the derivative whenever possible. If the derivative vanishes, take a $p$th root by dividing exponents by $p$ and applying inverse Frobenius to coefficients, then multiply the resulting multiplicities by $p$. All recursion and linear algebra add polynomial overhead. This last reduction is the classical Berlekamp fixed-algebra method.

## Finding the order from a common multiple

Suppose $B_0$ divides $q-1$ and $g^{B_0}=1$, where $q=p^m$. The same bound with $B_0$ replacing $N$ suffices to find the order and solve any least logarithm to that base. For a single target $h$ with $h^{B_0}=1$ take $H=Y-h$ and use the arithmetic above with the inner sum of length $B_0$. Division by $B_0$ gives the prefix count modulo $p$. The arithmetic used only the exponent bound and the unit digit bases. There is no proper factor alternative in degree one.

To find the unknown order $u$, choose $h=g^{-1}$. Its matching exponents are $u-1,2u-1,\ldots$, so the count is $\lfloor U/u\rfloor$. Query at $1,2,4,\ldots$, capping the last step at $B_0$. The **first** queried length at least $u$ is strictly below $2u$. The count there is one and all earlier counts were zero, even in characteristic two. Bisect within this first interval to get $u$. For a general nonzero target first reject if $h^u\ne1$. On $0\le U\le u$ the prefix count again cannot wrap, so bisection gives the least exponent. For the polynomial root problem run the original procedure with the recovered order. If $B_0\le M$ in the notation of the arithmetic procedure, direct enumeration also suffices. Polynomially many prefix calls and the smaller order respect the bound.

In the [bounded systems](Sections.md) and their [simultaneous tensor thresholds](Adjacent.md), suppose every multiplicative input and target has $B_0$th power one. Every intermediate subgroup generator has this property too. Using this procedure in the merging and linearization steps replaces the $L_q$ term by $L_{B_0}$, leaving the box cost unchanged. Taking $B_0=q-1$ always works and uses only Proposition 4.1 as the analytic input. Testing a long prefix for an arbitrary target without first controlling the number of matches would not justify bisection.
