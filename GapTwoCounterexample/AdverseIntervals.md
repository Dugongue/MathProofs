# Relative counts on short segments of an adverse progression

This note shows that [the pointwise upper bound](RareClass.md) has the correct order on many targets in each sufficiently long segment of an adverse progression. The mean is relative even when the density of the rarer prime class tends to zero.

Let $\chi$ be primitive real of conductor $r$ with a real zero $\beta$ of $L(s,\chi)$. Take an even class $a$ modulo $l=[2,r]$ such that $\chi(u)\chi(v)=-1$ for every pair of units modulo $r$ with $u+v\equiv a\bmod r$. These are exactly the adverse classes in the pointwise theorem. Set

$$
\mathcal A=\{n\in(x,x+h]:n\equiv a\bmod l\},\qquad
X/2\le x<x+h\le X,\qquad \eta=(1-\beta)\log X .
$$

Write $R(n)$ for the number of ordered prime pairs of sum $n$ and $B_n=n\mathfrak S(n)/(\log n)^2$ for the usual Goldbach prediction.

**Theorem.** For fixed $0<\varepsilon<1-32/37$ and $\epsilon>0$ there is $A=A(\varepsilon,\epsilon)$ such that for sufficiently large $r$, if

$$
X\ge r^A,\qquad 0<\eta<c,\qquad h\ge X^{32/37+\varepsilon},
$$

with $c$ a sufficiently small absolute constant, then

$$
\left|\frac{\sum_{n\in\mathcal A}R(n)}
{(1-e^{-2\eta})\sum_{n\in\mathcal A}B_n}-1\right|\le\epsilon . \tag{1}
$$

In particular for $A$ sufficiently large depending on $\varepsilon$, a fixed positive proportion of this class in **each** such interval satisfies
$R(n)\asymp\eta B_n$. If also $\eta<c_K/\log\log X$ with a sufficiently small constant, all the fixed filters through order $K$ in [RareClass.md](RareClass.md) are positive there. This last claim only uses the adverse half of the sign classification, which has no upper restriction on $\log n/\log r$.

## Arithmetic normalization

Let $M$ count pairs of units modulo $r$ summing to $a$. Then

$$
M=\phi(r)\prod_{p\mid r,\ p\nmid a}\frac{p-2}{p-1},\qquad
M\asymp\phi(r).
$$

Here $p$ denotes a prime. The formula counts the allowed first residue at each prime. The only possible missing odd prime of $r$ is 3, since otherwise the average character product has magnitude less than one. Let $V=(r/\phi(r))X/\log^2 X$. We have uniformly

$$
\sum_{\mathcal A}B_n=(1+o(1))\frac{M}{\phi(r)^2}
\frac{xh+h^2/2}{\log^2 X}\asymp |\mathcal A| V,\qquad
\sum_{\mathcal A}B_n^2\ll |\mathcal A| V^2 . \tag{2}
$$

To see this, write
$\mathfrak S(n)=2C_2\prod_{p>2,\ p\mid n}(1+1/(p-2))$ with $C_2=\prod_{p>2}(1-1/(p-1)^2)$. The factors from $p\mid r$ are fixed in the class. For $k=1,2$ expand the remaining $k$th power in squarefree odd divisors $d$ coprime to $r$, with multiplicative coefficients
$b_k(p)=(1+1/(p-2))^k-1=O(1/p)$.
The average of these factors over the class is
$\prod_{p\nmid 2r}(1+b_k(p)/p)+o(1)$.
Indeed counting multiples gives $h/(ld)+O(1)$ and the total error from $d\le X$ is at most a fixed power of $\log X$ by the Euler product, negligible against $h/l$. The same calculation applies with weight $n$ by partial summation, replacing $h$ by $xh+h^2/2$ and multiplying the absolute error by $O(X)$. For $k=1$, the factors at primes outside $2r$ cancel those in $C_2$. At an odd $p\mid r$ the remaining factor is $p/(p-1)$ if $p\mid a$ and $p(p-2)/(p-1)^2$ otherwise. Including $2/l$ gives exactly $M/\phi(r)^2$. For $k=2$ the product is bounded, and the fixed divisibility factors cost $O((r/\phi(r))^2)$. This proves (2).

## Relative prime estimates

Fix small auxiliary constants $\tau,\rho>0$ and take $A$ large after fixing them and $\varepsilon$. For any unit $v\bmod r$ put $b_v=1-\chi(v)e^{-\eta}$. Uniformly for intervals $J\subset[\tau X,X]$ of length at least $X^{32/37+\varepsilon}$ we have

$$
\#\{p\in J:p\equiv v\bmod r\}
=(1+O(\rho)+o_\tau(1))\frac{b_v|J|}{\phi(r)\log X}. \tag{3}
$$

We will also use the upper bound $O(b_v\tau X/(\phi(r)\log X))$ for primes through $\tau X$, with absolute constant for sufficiently large $X$.

Apply [Thorner and Zaman, Theorem 1.1 and Remark 1.2](https://arxiv.org/pdf/2108.10878#page=1) at the right endpoint $t$, with margin $\varepsilon/4$. Choose $c$ small enough that the stipulated zero is in their exceptional region. For $y$ in $J$,
$1-\chi(v)y^{\beta-1}=b_v+O_\tau(\eta/\log X)$, and $b_v\gg\eta$. For the interval from zero through $\tau X$, the analogous integrated mean factor is $1-\chi(v)(\tau X)^{\beta-1}/\beta=b_v+O_\tau(\eta/\log X)$. Their expected logarithmically weighted count in either case is $\gg |J|r^{-3/2}$ using $1-\beta\gg r^{-1/2}$, hence above $t^{32/37+\varepsilon/4}$ for large enough $A$. Their relative error is bounded by a constant depending on $\varepsilon$ times

$$
\exp\!\left(-\frac{c_\varepsilon\log t}
{\log r+O((\log X)^{2/3}(\log\log X)^{1/3})}\right).
$$

This is below $\rho$ for large enough $A,X$. Divide by $\log X+O_\tau(1)$ in (3). For the initial interval bound remove primes through $\sqrt X$ trivially and divide by at least $(\log X)/2$ for the rest. The removed count is negligible even with the smaller $b_v$.

## Counting pairs

Fix an allowed ordered pair of unit classes $u,v$. In particular
$b_u b_v=1-e^{-2\eta}$. We count the pairs $p\equiv u$, $q\equiv v$ with $x<p+q\le x+h$. Such primes are odd except for the possible prime 2, so their sum automatically lies in $\mathcal A$ after removing that prime.

For $\tau X\le p\le x-\tau X$ the interval $(x-p,x+h-p]$ lies in $[\tau X,X]$ and has length $h$. This range gives the main rectangle, but when $h$ is comparable to $X$ we must count the triangle with $p>x$ as well. The following calculation covers both. Restrict first to $p,q\ge\tau X$. Write $b=32/37+\varepsilon/2$ and put

$$
w(t)=\max(0,x+h-t-\max(x-t,\tau X)),\qquad t\ge\tau X.
$$

Use (3) with margin $\varepsilon/2$ for the $q$ interval whenever $w(p)\ge X^b$. Smaller intervals contribute at most $O(XX^b)$ pairs trivially, negligible relative to $b_u b_v Xh/(\phi(r)\log X)^2$ by $1-\beta\gg r^{-1/2}$ and $r\le X^{1/A}$, enlarging $A$ if necessary. Endpoint rounding costs $O(X)$. To evaluate $\sum_{p\equiv u,\ p\ge\tau X}w(p)$ use the integral of counts on its upper level sets over $0<s<h$. Each set $\{t\ge\tau X:w(t)>s\}$ is an interval of length at least $x-2\tau X$. Apply (3) on these intervals. Consequently the count with both primes at least $\tau X$ is

$$
(1+O(\rho)+o_\tau(1))\frac{b_u b_v}{(\phi(r)\log X)^2}
\left(xh+h^2/2-2\tau X h\right).
$$

The area follows by integrating the line lengths $s-2\tau X$ over $x<s\le x+h$. Pairs with one prime smaller cost $O(\tau b_u b_v Xh/(\phi(r)\log X)^2)$ by the initial interval upper bound and (3) for the other prime.

Sum over $M$ classes. Pairs with a prime dividing $2r$ cost $O(h\log(2r))$ and are negligible even on the relative scale. Comparing with (2) and taking $\tau,\rho$ sufficiently small proves (1).

Finally take $\epsilon=1/2$. The left numerator in (1) is $\gg\eta|\mathcal A|V$, and [the pointwise bound](RareClass.md) gives $R(n)\ll\eta B_n$ throughout the class. Therefore the subset with $R(n)\ge c'\eta B_n$ for a sufficiently small constant $c'>0$ carries a sum of $B_n$ of size $\gg|\mathcal A|V$. The second moment in (2) and Cauchy–Schwarz give positive relative density, as claimed.
