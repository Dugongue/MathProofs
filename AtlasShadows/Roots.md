# Real roots of two products at separated groups of scales

Take a nonzero difference of two products with a total of $p\ge1$ powered factors $(1\pm x^d)^k$, with $d,k$ positive integers. Allow a real constant times a monomial on each side. The bound ignores the sizes of $k$ and also holds under common nonzero real rescaling of $x$.

**Theorem.** Sort the distinct numbers in the union of the pairs $\{d,2d\}$ over all factors. Put $N=100+2p$. Cut at every successive ratio exceeding $N^{24}$. Let $R$ be the largest last-to-first ratio within any resulting group, with singleton ratio one. The number of distinct real roots is at most
$$
(NR)^{O(1)}
$$
with an absolute exponent. Polynomial within-group ratios suffice for a polynomial root bound. There is **no charge for the size of the gaps between groups**.

For instance use $B^j$ and $B^j+1$ at each of many levels $j\ge1$, with integer $B>4N^{24}$. Each group has ratio at most four although the overall ratio can exceed any prescribed function of $p$. The exponents need not divide one another. Both signs may occur freely.

This treats part of [Koiran's real tau problem](https://arxiv.org/abs/1205.1015). We build on the logarithmic derivative and Wronskian tail argument of [Davis, *A polynomial upper bound for comparable unit-binomial gaps*](https://itsdavis.com/solved-conjectures/results/koiran-real-tau/comparable/), which gives a better estimate for a single group. See also the [successive-scale theorem](https://itsdavis.com/solved-conjectures/results/koiran-real-tau/proof/) for positive binomial bases with variable constants and its dyadic application. Here we estimate a determinant with small and large arguments simultaneously, then continue that determinant across a group with uniform control even for nearly coincident parameters. Unrestricted groups, general coefficients and the general sum of products remain open here.

## Reduction

Write $x=e^{2z}$. Off $z=0$ use $1+x^d=(1-x^{2d})/(1-x^d)$. The logarithmic derivative of the absolute ratio has the form $c+\sum b_i u_i\coth(u_i z)$ with distinct $u_i$ from the list. Constant ratios are harmless by polynomial identity, as is an identically zero side. Reflection treats negative $x$. Count $0,1,-1$ separately.

Differentiate again and apply Rolle twice on each half-axis. By evenness it suffices to count zeros of nontrivial combinations of $g_u(z)=u^2/\sinh^2(uz)$ on $z>0$. For a prefix of $m$ parameters use rows $0\le r<m$ and columns $i$ with entries
$$
z^{r+2}g_{u_i}^{(r)}(z)=F_r(u_i z),\qquad F_r(t)=t^{r+2}(d/dt)^r(\sinh^{-2}t).
$$
The determinant is the Wronskian times nonzero row factors. Between zeros of all prefix determinants, a nontrivial combination of $m$ functions has at most $m-1$ zeros. Divide by the first function and differentiate. The new prefix Wronskians are the next original ones divided by the corresponding powers of the first function, by the product rule. Induct with Rolle, treating a lone first term separately. Thus polynomial counts for each determinant suffice, allowing their zeros as extra subdivision points.

## A determinant between groups

For any $m\le2p$ parameters suppose at $z_0>0$ each $t_i=u_i z_0$ is at most $N^{-12}$ or at least $N^{12}$. Put the $a$ small columns first and $b=m-a$ large ones last. Use nodes $s_i=t_i^2$ on small columns and $w_i=(2t_i)^{-1}$ on large ones. Divide each large column by $4t_i^2 e^{-2t_i}(-2t_i)^{m-1}$ and the determinant by $V(s)V(w)$, with $V$ the Vandermonde product in the given order. We claim the result has magnitude at least
$$
B_a/2,\qquad B_a=\left|\prod_{j=0}^{a-1} c_j\right| V((2j-2)_{0\le j<a}),                 \tag{1}
$$
using empty products one. Here $c_j$ are the series coefficients of $t^2/\sinh^2t$ in $t^{2j}$. By differentiating the logarithmic derivative of Euler's product for $\sinh t/t$,
$$
c_0=1,\qquad c_j=2(-1)^j(2j-1)\zeta(2j)/\pi^{2j}\quad(j\ge1).
$$
Thus $|c_{j+1}/c_j|\le1$ and $B_a\ge e^{-4N^2}$. Writing $(x)_{\underline r}$ for the falling factorial, small entries and normalized large entries respectively are
$$
\sum_{j\ge0} c_j(2j-2)_{\underline r}s_i^j,\qquad
(-w_i)^{m-1-r}\left(1+\sum_{\ell\ge2}\ell^{r+1} e^{-(\ell-1)/w_i}\right).
$$
First omit the exponential sums.

### Minors

For increasing nonnegative exponents $j_0<\cdots<j_{a-1}$ of excess $L=\sum_i(j_i-i)$, use
$$
|\det(y_i^{j_k})/V(y)|\le (a\max_i|y_i|)^L.
$$
Indeed the quotient is a Schur polynomial of degree $L$. Its tableau expansion has at most $a^L$ terms counted with multiplicity. The estimate extends to coincident arguments. Evaluating at all ones by Taylor expansion also gives $V(j)/V(0,\ldots,a-1)\le a^L$.

Expand along the small columns, selecting rows $r_0<\cdots<r_{a-1}$ of excess $h=\sum_i(r_i-i)$. The complementary rows, read backwards in the large columns, give powers of excess $h$ since the total row sum is fixed. Their minor divided by $V(w)$ is bounded by $(N\max w_i)^h$. For the small minor use multilinearity grouped by increasing indices $j_i$ in the convergent power series. A term after division by $V(s)$ is
$$
\left(\prod_i c_{j_i}\right)
\frac{\det(s_i^{j_k})}{V(s)}
\det\left[(x_k)_{\underline{r_i}}\right]_{i,k},\qquad x_k=2j_k-2 .
$$

For the last determinant divide by $V(x)$. Expand each falling factorial into powers. Decreasing degree by $d$ costs at most $N^{2d}$ in coefficient magnitude, by elementary symmetric sums. Only distinct degrees survive, so the total decrease $D$ is at most $h$. There are at most $(2N)^h$ choices of decreases by distributing $h$ units among $a$ rows and a slack variable.

After reordering, the remaining alternant quotient has degree $h-D$. Each label in a tableau occurs at most the first row length, at most $m$ since all surviving degrees are below $m$. Since $|x_i|\le 2N(1+(j_i-i)/N)$ each monomial is bounded by
$$
(2N)^{h-D}\prod_i (1+(j_i-i)/N)^m\le (2N)^{h-D}e^L .
$$
Counting tableaux as before bounds the falling factorial determinant divided by $V(x)$ by $(8N^3)^h e^L$.

Relative to $B_a$ the Vandermonde $V(x)$ costs at most $N^L$. The series coefficients cost at most one in ratio. Thus each absolute contribution divided by $B_a$ is at most
$$
(eN^2\max s_i)^L(8N^4\max w_i)^h .
$$
An absent block contributes one. There are at most $2^L$ index choices and $2^h$ row choices since the increments form partitions. At $L=h=0$ the magnitude is exactly $B_a$ by monicity. Summing the geometric series, the other contributions total less than $B_a/8$.

### Restoring the exponential sums

Within each block replace column $i$ by the divided difference on the nodes of that block through $i$. This incorporates both Vandermonde divisions. An order $j$ divided difference is bounded by the supremum of the $j$th derivative divided by $j!$ on the node interval, by the simplex integral formula, also for complex values.

For real $0<w\le 1/(2N^{12})$, on the circle $|v-w|=w/2$ the real part of $1/v$ exceeds $1/(2w)$. Using $\ell^{r+1}\le2^{N(\ell-1)}$, the omitted term including its monomial is bounded there by $2e^{-1/(3w)}$. Cauchy's estimate up to order $N$ therefore bounds all divided differences of the errors by
$$
2(2/w)^N e^{-1/(3w)}\le e^{-N^{10}}
$$
uniformly in the evaluation point $w$. The polynomial parts have divided differences at most $2^N$ by the binomial formula. The small entries as functions of $s$ have modulus at most $e^{N^3}$ on $|s|\le1/2$ by the series above (use $|(2j-2)_{\underline r}|\le(2j+N+2)^N$ and sum against $2^{-j}$). Cauchy on radii $1/4$ bounds their divided differences by $4^N e^{N^3}$. Hence the determinant error is at most
$$
m!2^m(4^N e^{N^3})^m e^{-N^{10}}<B_a/8.
$$
This proves (1), uniformly in both spacings.

## Continuation across one group

A group with endpoints $l\le h$ contributes the interval
$$
[z_0,z_1]=[N^{-12}/h,N^{12}/l].
$$
These intervals are disjoint by the cut rule. Outside them, including their endpoints, the preceding estimate applies to every prefix. On this interval put $z=z_0e^y$, $0\le y\le T=\log(z_1/z_0)$. Freeze both blocks and node sets at $z_0$. In the large column factors use the current argument $t_i e^y$. Let $A(y)$ denote this normalized determinant. We have
$$
|A(0)|\ge e^{-5N^2},\qquad
\log^+|A(y)|\le C N^5(1+T)
\quad(-1\le\Re y\le T+1,\ |\Im y|\le1/2) .                 \tag{2}
$$
The entries are analytic there because the arguments have positive real part.

To check the upper bound keep the divided differences on the original nodes. For the large block replace $w$ by $we^{-y}$ in its formula. On $|v-w|=w/8$ we have $\Re(e^y/v)\ge1/(5w)$ in this rectangle. The exponential sums have uniformly bounded divided differences by the same Cauchy estimate with this smaller constant. The polynomial parts cost at most $e^N2^N$.

For the small block consider $F_r(\sqrt{s} e^y)$ as a function of $s$. Use circles of radius $\rho=10^{-3}e^{-2(T+1)}$ around the real nodes and all intervening points. At centres $s\le 10\rho$ the series in $se^{2y}$ gives the preceding bound $e^{N^3}$. At larger centres the arguments $t$ on these disks satisfy $|\operatorname{arg} t|<0.6$ and $|t|\le 2e^{T+1}$. For $|t|\le1/2$ again use the series. Otherwise on a circle of radius $|t|/4$ around $t$ the reciprocal squared hyperbolic sine has bounded modulus, since the real part is at least $|t|/2$. Cauchy in $t$ gives $|F_r(t)|\le C r!4^r |t|^2$. Cauchy in the node variable now costs at most $\rho^{-N}$ for the divided differences. The determinant expansion gives (2).

Here are details of how much continuation costs. Divide $A$ by the exponential of the right side of (2), obtaining an analytic function bounded by one. Use centres $j/32$ from zero through the first centre at or past $T$. If the maximum modulus on radius $1/32$ at one centre is at least $e^{-D}$, the maximum on radius $2/32$ at the next is at least that large by containment. Hadamard's three-circles theorem there at radii $1,2,4$ in units of $1/32$ gives a lower bound $e^{-2D}$ on the smallest disk. Initially $D=CN^5(1+T)+5N^2$ suffices.

At each centre take a maximizing point in the smallest disk. Jensen's formula about that point with outer radius $4/32$ bounds the number of zeros within $2/32$ by the current $D/\log 2$, using a limit if necessary. This covers the real interval within $1/32$ of the centre. All these disks lie in (2). Thus the sum of the counts is $O(N^5(1+T)2^{32T+2})$. Since $T\le\log(N^{24}R)$, this is polynomial in $N,R$. There are at most $2p$ groups and as many prefixes. The reduction proves the theorem.

## Finite checks

The [verification listing](Checks.md) tests the two series identities, the leading determinant and row complement rules, and the alternant evaluation at coincident arguments. It also uses exact interpolation on small examples to test cancellation after Vandermonde division. These checks do not replace the uniform estimates.

[Back to overview](README.md)
