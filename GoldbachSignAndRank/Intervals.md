# A sharp deletion threshold for the prime phase in every short interval

For each sufficiently large $X$ and every interval $(X,X+H]$ with $X^{2/15+\varepsilon}\le H=o(X)$, the prime phase summed over its even integers is negative. The sign survives arbitrary removal of up to $\alpha X/\log X$ primes for any fixed $\alpha<0.4881754$. We give the exact limiting threshold and the full extremal value, allowing an adversary to choose primes after seeing the interval. This proves a uniform statement about intervals. It leaves the sign at a prescribed even integer open.

## Statement

For even $n\ge4$ put

$$
D_n=16\left\lceil\log_2(\lfloor\log_2 n\rfloor+1)\right\rceil,\qquad
z_n=(D_n+i)/D_n^2,\qquad
w_j(n)=\operatorname{Im}((2D_n-i)z_n^j).
$$

Let $\Omega(m)$ count prime factors with multiplicity. For a set $B$ of deleted primes, define

$$
C_n(B)=\sum_{\substack{p+m=n,\ p\ {\rm prime},\ m\ge2\\
q\nmid pm\ \text{for every }q\in B}} w_{\Omega(m)-1}(n).
$$

Thus a deletion excludes a prime in the first slot and every multiple of that prime in the second slot. Write $R_n(B)$ for the number of surviving ordered prime pairs. Their weight is $w_0=-1$. All other terms of fixed index eventually have positive weight.

Take integer $X,H$, write $L=\log X$, $\ell=\log L$, and put

$$
t=\frac{\log 2}{16},\quad
\kappa=(1-2t)e^t=0.95379435\ldots,\quad
W=\frac{HX}{L^2},\qquad I=(X,X+H]\cap 2\mathbb Z .
$$

**Theorem.** For each fixed $\varepsilon>0$ and $\alpha\ge0$, uniformly for $X^{2/15+\varepsilon}\le H=o(X)$,

$$
\max_{|B|\le \alpha X/L}\frac1W\sum_{n\in I} C_n(B)
=-\kappa+(1+\kappa)\min(\alpha,1/2)+o(1). \tag{1}
$$

The normalization $W$ uses the full interval length. For $\alpha<\alpha_*=\kappa/(1+\kappa)=0.488175407\ldots$, there is a constant $c_\alpha>0$ such that every allowed $B$ leaves at least $c_\alpha H$ even integers in the interval satisfying

$$
C_n(B)\le-c_\alpha X/L^2,\qquad
R_n(B)\ge c_\alpha X/L^2. \tag{2}
$$

For $\alpha>\alpha_*$ some deletion makes the total phase positive for all sufficiently large $X$ in this range. At equality (1) gives a vanishing normalized maximum. The theorem makes no assertion on its sign there.

## A count uniform under selection of the first prime

We first take $X^{2/15+\eta}\le H\le X^{1/4}$ for fixed $0<\eta<1/20$. For odd primes $p\le X$ let

$$
F_k(p)=\#\{m\ge2\text{ odd}: X-p<m\le X+H-p,\ \Omega(m)=k\}.
$$

For each fixed $k\ge1$ we claim

$$
\sum_{\substack{p\le X\\p\ \text{odd prime}}}
\left|F_k(p)-\frac{H}{L}\frac{\ell^{k-1}}{(k-1)!}\right|
=o(W\ell^{k-1}). \tag{3}
$$

Taking absolute values here allows an arbitrary selection of first primes later. The input on primes is [Guth and Maynard, Corollary 1.4](https://arxiv.org/pdf/2405.20552#page=3). For $U^{2/15+\eta/2}\le y\le U^{0.99}$, the count in $(v,v+y]$ is $y/\log v+O_\eta(y\exp(-c(\log U)^{1/4}))$ except at $O_\eta(U\exp(-c(\log U)^{1/4}))$ integer endpoints $v\in[U,2U]$. We also use the prime number theorem and Mertens' estimate $\sum_{q\le u,\ q\ {\rm prime}}1/q=\log\log u+O(1)$.

Put $Y=\exp(L/\ell^2)$. First take $u=X-p\ge X/L^6$. The excluded endpoints cost $O_k((X/L^6+1)H(1+\ell^{k-1}))$ in (3). Count $m=dr$ with $d$ odd, $\Omega(d)=k-1$, all its prime factors at most $Y$, and $r$ prime larger than $Y$. The case $k=1$ uses $d=1$. There is no overcount since $r$ is uniquely determined. For all such $d$ we have $d\le Y^{k-1}=X^{o(1)}$ and $u/d>Y$.

For each $d$ apply the cited estimate at $v=\lfloor u/d\rfloor$ and $y=\lfloor H/d\rfloor$. Changing the upper endpoint to $(u+H)/d$ costs at most one. On the dyadic ranges meeting these $v$ we have $\log U\sim L$ and the required bounds on $y$, uniformly for fixed $k$. Each integer $v$ occurs for at most $d$ values of $p$. The total number of exceptional $p$ for this $d$ is therefore $O_\eta(X\exp(-c' L^{1/4}))$, by summing the dyadic lengths up to $X/d$. The count there is at most $H/d+1$. Off these exceptions the count is

$$
(1+o(1))\frac{H}{dL}+O(1).
$$

Rounding errors over all $d,p$ are $O(XY^{k-1})=o(W)$. The reciprocal sum over these $d$ equals

$$
(1+o(1))\frac{\ell^{k-1}}{(k-1)!}.
$$

Indeed the ordered expansion uses the reciprocal sum of odd primes up to $Y$, equal to $\ell-2\log\ell+O(1)$. Terms with a repeated prime for $k\ge3$ cost $O_k((1+\ell)^{k-3})$ by summing reciprocal squares. This proves (3) for the selected products.

We record a useful bound for the remaining ones. For any set $\mathcal M$ of integers $2\le m\le X+H$, the total number of pairs $p+m\in(X,X+H]$ with $p$ prime and $m\in\mathcal M$ is

$$
O_\eta\!\left(\frac H L|\mathcal M|+\frac{HX}{L^6}\right). \tag{4}
$$

For $X-m\ge X/L^6$ apply the same prime estimate with $d=1$ and use the trivial bound $H$ at exceptional endpoints. The remaining $O(X/L^6+H)$ values cost at most $H$ each.

For $k\ge2$ the missing products above $X/L^6$ must have at least two prime factors above $Y$, counted with multiplicity, since $Y^k<X/L^6$. Removing a largest prime $r$ leaves $d$ with a factor above $Y$. Since $r\ge(X/L^6)^{1/k}$, the prime number theorem bounds the choices of $r$ by $O_k(X/(dL))$. Summing over ordered prime factors of $d$ gives at most

$$
O_k\!\left(\frac X L(1+\ell)^{k-2}\sum_{Y<q\le2X,\ q\ {\rm prime}}\frac1q\right)
=o\!\left(\frac X L\ell^{k-1}\right).
$$

Now (4) proves that the missing products cost $o(W\ell^{k-1})$. This completes (3).

## From counts to the phase

Uniformly over the interval, $D_n=\ell/t+O(1)$. For fixed $j$ we have

$$
w_j(n)=D_n^{-j}(2j-1+O_j(D_n^{-2})).
$$

This follows by expanding $(2D_n-i)(1+i/D_n)^j$. For arbitrary $j$, telescoping the difference between $(1+i/D_n)^j$ and $1$ gives

$$
|w_j(n)|\le(2j+1)(2/D_n)^j .
$$

We justify summing the fixed-index formulas. The number of integers $m\in[\sqrt X,2X]$ with $\Omega(m)=j+1$ is at most

$$
C(j+1)\frac{X}{L}(\ell+C)^j.
$$

Indeed the largest prime $r$ is at least $X^{1/(2j+2)}$. Given $d=m/r$, the bound $\pi(2X/d)\ll (j+1)X/(dL)$ applies whenever such an $r$ is possible. Sum $1/d$ using ordered prime factors. The remaining $m<\sqrt X$ cost $O(H\sqrt X)$ over all indices, since the weights are uniformly bounded. By (4), the total absolute contribution divided by $W$ from $j\ge J$ is thus at most

$$
C'\sum_{j\ge J}(j+1)^2(3t)^j+o(1)
$$

for large $X$, as $2(\ell+C)/\min_{n\in I} D_n\le3t<1$. The bound also holds after arbitrary deletions. In particular all negative contributions from composite $m$ together are $o(W)$ in absolute value, since every fixed positive index has positive weight eventually.

Put $b=|B\cap[2,X]|L/X$. Pairs with $p>X$ or $p=2$ cost $O(H^2+H)=o(W)$. By (3), the prime-pair count before deletion is $(1+o(1))W$, and excluding first primes in $B$ removes $(b+o(1))W$ such pairs. The composite contribution with only the first prime restricted to lie outside $B$ is

$$
\left((1-b)\sum_{j\ge1}(2j-1)\frac{t^j}{j!}+o(1)\right)W
=\big((1-b)(1-\kappa)+o(1)\big)W .
$$

Let $J_B W$ count ordered prime pairs in the interval with both primes deleted. Let $K_B W$ sum the positive weights of composite terms with first prime retained but some prime divisor of $m$ deleted. Inclusion-exclusion on the prime pairs and the composite tail estimate give

$$
\frac1W\sum_{n\in I} C_n(B)
=-\kappa+(1+\kappa)b-J_B-K_B+o(1). \tag{5}
$$

Both losses are nonnegative. Also $J_B\ge 2b-1-o(1)$ by nonnegativity of the surviving prime-pair count. Thus the right side of (5) is bounded by $-\kappa+(1+\kappa)b+o(1)$ until $b=1/2$, then by $(1-\kappa)(1-b)+o(1)$. This proves the upper bound of (1).

All estimates just proved extend to $X^{2/15+\varepsilon}\le H=o(X)$. Choose $\eta<\min(\varepsilon,1/20)$. If $H>X^{1/4}$, partition into consecutive integer intervals of lengths between $X^{1/4}/3$ and $X^{1/4}$ by taking $\lceil H/X^{1/4}\rceil$ nearly equal parts. Their initial points $X'$ satisfy $X'\sim X$, and their normalizations sum to $(1+o(1))W$. The local values of $b$ differ from the global one by $o(1)$ uniformly in $B$ since $\pi(X+H)-\pi(X)=o(X/L)$. The unnormalized losses add exactly, proving (5) and the same upper bound throughout the stated range.

For sharpness take $a=\min(\alpha,1/2)>0$ and fix $0<\delta<a$. Delete all primes from $\delta X$ through $aX$. The prime number theorem gives $b=a-\delta+o(1)$ and ensures the budget is respected. Then $J_B=0$ since two such primes sum to at most $X$. A composite $m$ affected by this deletion must be $qr$ with $q\ge\delta X$ prime and $2\le r\le2/\delta$. There are $O_\delta(X/L)$ such integers and their weights are $O(1/\ell)$. Bound (4) on each interval of the partition shows $K_B=o(1)$. Taking $\delta$ arbitrarily small proves the lower bound of (1). At $\alpha=0$ use $B=\varnothing$ directly.

## Many negative values in each interval

We give the upper sieve argument needed to turn the mean into (2). For each even $n\in I$ put

$$
g(n)=\prod_{\substack{q\mid n\\q>2,\ q\ {\rm prime}}}\frac{q-1}{q-2}.
$$

We claim

$$
R_n(\varnothing)\ll g(n)X/L^2,\qquad
\sum_{n\in I}g(n)^2\ll H. \tag{6}
$$

For the first bound sieve $1\le u\le n-1$ by odd primes $q\le Z=X^{1/10}$ dividing $u(n-u)$. Prime pairs involving any prime at most $Z$ contribute $O(Z)$. There are $\nu_q=2-[q\mid n]$ forbidden residue classes. On odd squarefree integers define multiplicative functions $f(q)=\nu_q/q$, $b(q)=f(q)/(1-f(q))$. Use real coefficients $\lambda_d$ on such $d\le Z$, with $\lambda_1=1$. Summing the square of $\sum_{d\mid u(n-u)}\lambda_d$ over $u$ majorizes the survivors. The Chinese remainder theorem gives main term

$$
(n-1)\sum_{d,e}\lambda_d\lambda_e f(\operatorname{lcm}(d,e))
=(n-1)\sum_{j\le Z}\frac{y_j^2}{b(j)},\qquad
y_j=\sum_{j\mid d}\lambda_d f(d),
$$

by expanding $1/f(\gcd(d,e))=\sum_{j\mid\gcd(d,e)}1/b(j)$. The absolute error is at most $\sum_{d,e}|\lambda_d\lambda_e|de$, since the number of forbidden classes modulo the least common multiple is at most $de$. Put $G=\sum_{j\le Z} b(j)$ and take $y_j=\mu(j)b(j)/G$, with all sums restricted to odd squarefree indices. Möbius inversion gives $\lambda_1=1$ and $|\lambda_d|\le 1/f(d)\le d$. The result is at most $n/G+O(Z^6)$.

For a sufficiently small constant $\sigma>0$, the product $\prod_{2<q\le Z^\sigma}(1+b(q))$ over primes is at most $2G$. Indeed, under its normalized weights the expected logarithm of the squarefree product is $\sum_{2<q\le Z^\sigma}f(q)\log q\ll\sigma\log Z$ by partial summation and the prime number theorem, so at least half the weight lies below $Z$. Taking logarithms of the product and using Mertens' estimate now gives $G\gg L^2/g(n)$. This proves the first bound.

For the second bound expand $g(n)^2=\sum_{d\mid n}c_d$ on odd squarefree $d$, with nonnegative multiplicative coefficients $c_q=((q-1)/(q-2))^2-1=O(1/q)$. Summation over the interval bounds the total by

$$
H\prod_{q>2}(1+c_q/q)+\prod_{2<q\le 2X}(1+c_q)\ll H+L^{O(1)}\ll H,
$$

again by Mertens' estimate. This proves (6).

Finally the negative composite tail at each $n$ is $o(X/L^2)$ uniformly. For $1\le j\le3D_n$, the angle $j\arctan(1/D_n)-\arctan(1/(2D_n))$ lies in $(0,3)$, giving positive weight. Beyond that range each weight has absolute value at most $3D_n(2/D_n)^{3D_n+1}=o(L^{-2})$. Thus

$$
(-C_n(B))_+\le R_n(B)+o(X/L^2)\le R_n(\varnothing)+o(X/L^2).
$$

When $\alpha<\alpha_*$ the sum of these positive parts is $\gg_\alpha W$ by (1). Removing values below a sufficiently small fixed multiple of $X/L^2$ retains at least half this mass. By (6) their sum of squares is $O(HX^2/L^4)$, so Cauchy–Schwarz gives $\gg_\alpha H$ remaining values. The same pointwise estimate gives the representation bound in (2) after reducing the constant.
