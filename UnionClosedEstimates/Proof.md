# Sharp entropy for union-closed families on an absolute interval

Use natural logarithms. Put $L=\log 2$ and let $h$ be binary entropy. For a law of a random subset $X$ of a finite set assume
$$
\Pr(i\in X)\le p,\qquad 0<p\le 1/100 .
$$
In any ordering of the coordinates put
$$
r_i=\frac{H(X_i\mid X_{<i})}{h(p)}.
$$
Here $X_i$ is the inclusion bit. Each $r_i$ lies in $[0,1]$.

**Theorem 1.** There is a coupling of $\lfloor L/\log(1/(1-p))\rfloor+1$ copies of $X$ whose union $Y$ satisfies, in every ordering,
$$
\frac{H(Y)}L\ \ge\ \frac{H(X)}{h(p)}
 +\frac1{1000}\sum_i\min(r_i,1-r_i).
\tag{1}
$$
One can use a coupling constructed for the ordering maximizing the sum.

Consequently if $X$ takes values in a union-closed family $\mathcal F$ of size $M$ then
$$
H(X)\le h(p)\log_2 M.
\tag{2}
$$
Equality holds precisely for the cube of all unions of disjoint nonempty groups, chosen independently with probability $p$ per group, ignoring unused points and allowing the empty list of groups. This includes laws that are not required to have full support.

In particular the supremum of $H(X)/\log M$ for $M\ge2$ at frequency cap $p$ is exactly $h(p)/L$ throughout this interval. This answers the low-frequency part of the sharp inequality question in [Ganz, Section 9](https://hexagonmath.org/pdf/2612.07043v1). In the notation there, the limiting normalized residual entropy is $1-h(p)/L$. The unrestricted question and the half-frequency conjecture remain open here.

The construction extends the entropy method of [Gilmer](https://arxiv.org/abs/2211.09055) and [Sawin](https://arxiv.org/abs/2211.11504). At integer values of $L/\log(1/(1-p))$ the independent-copy argument already yields (2), as in *The residual entropy curve of union-closed families: exact values and the small-frequency limit*. An earlier correlated construction in *An inverse cube root interval for the sharp union-closed entropy law* required $p\le c(\log_2 M)^{-1/3}$. We isolate the adjustment in just two copies. A separate independent block provides a relative entropy bound even for arbitrarily rare conditional choices. No control of the likelihood of a long history is required.

**Theorem 2.** Suppose $X$ is as in (2) and
$$
\eta=1000\left(\log_2 M-H(X)/h(p)\right)\le 1/100.
$$
There is a set $B$ of $b$ coordinates with $|b-\log_2 M|\le2\eta$ satisfying the following.

* At least a fraction $1-4\eta$ of all $2^b$ patterns on $B$ occur on exactly one member of $\mathcal F$.
* For every ground element its incidence column agrees with the zero column or a column indexed by $B$ except on at most a fraction $50\eta$ of the rows under the uniform law. Under the original law the disagreement probability is at most $22p\eta$.

The error estimate is per column. There is no dependence on the number of columns in either bound.

## 1. The independent block and the pair

Write $x=1-p$, $K=L/\log(1/x)$, $m=\lfloor K\rfloor-1$. Take $m$ independent copies. Independently of these construct a pair of further copies. Put
$$
y=1/(2x^m),\qquad y=\theta x+(1-\theta)x^2.
$$
Here $x^2\le y\le x$, so $\theta\in[0,1]$. Use a fixed ordering of the coordinates. At each step expose the next bits of the pair with their correct conditional probabilities given their own histories. With probability $\theta$ use one shared uniform number to sample the two absence indicators by thresholds, and otherwise use independent uniform numbers. Use fresh randomness at each step. Each word has the required law.

For a given step let $V$ denote the conditional probability of absence in one copy. Thus $\mu=\mathbb EV\ge x$, $d=\mathbb E h(V)=rh(p)$ where $r=r_i$. Write $V,W$ for the corresponding quantities in the pair. Let $P$ be the product of the $m$ conditional absence probabilities from the independent block and put
$$
B_*=\theta\min(V,W)+(1-\theta)VW .
$$
Conditional on all previous input bits, the union has absence probability $PB_*$. The random variables $P$ and $B_*$ are independent. We will show
$$
\mathbb E h(PB_*)/L\ge r+0.001\min(r,1-r).
\tag{3}
$$
Summing by the chain rule gives (1), since previous union bits are functions of the previous input bits.

One property of the pair will be used. For statistics $f,g$ of their respective histories,
$$
|\operatorname{Cov}(f,g)|\le\theta\sqrt{\operatorname{Var}(f)\operatorname{Var}(g)} .
\tag{4}
$$
Decompose each statistic into martingale differences in its own word. These remain differences in the joint history, since the two conditional marginals of the next bits depend only on their respective histories. Distinct times have zero cross term. At the same time, conditional on the joint past, the independent part gives zero and the shared part gives at most the product of the conditional standard deviations. Average and sum by Cauchy–Schwarz to obtain (4).

## 2. Steps of smaller conditional entropy

Assume $0<r\le0.82$, the case $r=0$ being immediate. We recall the scalar estimate in a form keeping its surplus. Choose $b\in[\mu,1)$ by $d=\mu h(b)/b$, possible by concavity and strict decrease of $h(b)/b$. For $0<z<1$ the function $h(zv)/v$ is convex as a function of $h(v)/v$. Indeed the derivative ratio is $\log(1-zv)/\log(1-v)$, decreasing in $v$ as a running weighted average of $z(1-t)/(1-zt)$ with weight $1/(1-t)$. Jensen under the reweighting $V/\mu$ gives
$$
\mathbb E h(zV)\ge(\mu/b)h(zb).
$$
This holds also at $z=0,1$. Applying it successively to the independent factors yields
$$
\mathbb E h(P)\ge(\mu/b)^m h(b^m)
\ge r h(x^m)\frac{\psi(b)}{\psi(x)},\qquad
\psi(s)=\frac{h(s^m)}{s^{m-1}h(s)}.
\tag{5}
$$

Put $U(s)=\log s\log(1-s)/h(s)$. The identity
$$
1/U(s)=\int_0^1\big(s^t+(1-s)^t\big)\,dt
$$
shows that $U$ increases on $[1/2,1)$ by symmetry and concavity of its reciprocal. Direct differentiation gives
$$
\frac{d\log\psi(s)}{d\log s}=
\frac{U(s)-U(s^m)}{\log(1/s)}.
$$
This is nonnegative for $s\ge x$ since $s^m\ge1/2$. Write $T=\log(1/x)$. Concavity gives
$$
r\ge\frac{x}{b}\frac{1-b}{1-x}
\ge x\frac{\log(1/b)}{T},
$$
where the last inequality uses concavity of $1-e^{-t}$. Thus $\log(1/b)\le0.829T$. For $0.829T\le\log(1/s)\le T$ we have
$$
1/2\le s^m\le (1/(2x^2))^{0.829}<0.58 .
$$
On this interval $U(s)-U(s^m)\ge U(0.99)-U(0.58)>0.12$. Integration gives $\log(\psi(b)/\psi(x))\ge0.12\log(1/0.829)>0.12\cdot0.187$.

For any $a\in[0,1]$ we have $h(a)\ge L(1-(2a-1)^2)$. Indeed the even power series for $L-h((1+u)/2)$ has nonnegative coefficients $1/(2j(2j-1))$ at powers $2j$, $j\ge1$, summing to $L$. By concavity $h(PB_*)\ge B_* h(P)$ and $\mathbb E B_*\ge1-2p$. Therefore the ratio of the left side of (3) to $r$ is at least
$$
0.98\big(1-(0.99^{-2}-1)^2\big)(1+0.12\cdot0.187)>1.001 .
$$
This proves (3) in this range.

## 3. Steps of larger conditional entropy

Let $D=1-r\le0.18$, $\sigma^2=\operatorname{Var}V$, and $\delta=(\mu-x)/p$. We use
$$
\delta+\mathbb E(V-x)^2/p\le cD,\qquad c=1.22.
\tag{6}
$$
Indeed $h(p)D=p\delta\log(x/p)+\mathbb E D_{\rm KL}(\operatorname{Ber}(1-V)\Vert\operatorname{Ber}(p))$. For a Bernoulli parameter $u$ the divergence to $p$ is at least
$$
\frac{\log(x/p)}{1-2p}(u-p)^2 .
$$
Subtract the right side from the divergence. The difference is symmetric around $1/2$, vanishes at $p$ and has derivative zero at $p$ and $1/2$. Its derivative is strictly concave on $(0,1/2)$ since the second derivative of the difference is $1/(u(1-u))$ minus a constant. Thus the minimum there is at $p$. Finally $h(p)/(p\log(x/p))=1+\log(1/x)/(p\log(x/p))<1.22$ using $\log(1/x)\le p/x$. This proves (6).

Use $R=P/x^m$ and $A=\exp(0.864D)$. Independence gives
$$
1\le\mathbb E R\le A,\qquad
\frac{\mathbb E R^2}{\mathbb E R}
=\left(\frac{\mu}{x}+\frac{\sigma^2}{x\mu}\right)^m\le A .
$$
Indeed $mp\le L$, $cL/x^2<0.864$ and (6) bounds $\delta+\sigma^2/p$. Since $A<1.169<2$,
$$
\mathbb E(R-1)^2\le (A-2)\mathbb E R+1\le A-1,\qquad
0\le\mathbb E(R^2-R)\le A(A-1).
\tag{7}
$$

For the pair write $Z=B_*-y$. We have
$$
\mathbb E Z\le 2pcD,\qquad
\mathbb E Z^2\le 2.5pcD+2(pcD)^2 .
\tag{8}
$$
For the mean use $\mathbb E\min(V,W)\le\mu$ and $\mathbb E VW\le\mu^2+\sigma^2$ with (6). For the square put $u=V-x$ and $v=W-x$. The squared deviation of the minimum from $x$ is at most $u^2+v^2$. Also
$$
(VW-x^2)^2\le u^2+v^2+2x^2uv.
$$
Indeed upon expanding, the terms beyond $x^2(u+v)^2$ are $2xuv(u+v)+u^2v^2$. If both deviations are negative these terms sum to a nonpositive number since $|u|,|v|\le x$. Otherwise $uv(u+v)\le p(u^2+v^2)$ and $u^2v^2\le p^2(u^2+v^2)$ since a nonnegative deviation is at most $p$. Use $x^2+2xp+p^2=1$. Convexity of the square now gives
$$
\mathbb E Z^2\le2\mathbb E u^2+2(1-\theta)x^2\mathbb E uv .
$$
By (4), $\mathbb E uv\le\theta\sigma^2+p^2\delta^2$. Inequality (8) follows from $\theta(1-\theta)\le1/4$ and (6).

Since $2PB_*=R(1+Z/y)$, independence gives
$$
\mathbb E(2PB_*-1)^2
=\mathbb E(R-1)^2+\frac{2\mathbb E(R^2-R)\mathbb E Z}{y}
 +\frac{\mathbb E R^2\,\mathbb E Z^2}{y^2}.
$$
The terms on the right are respectively at most $0.939D$, $0.010D$, $0.044D$. Indeed use (7)–(8), $y\ge0.99^2$, $A\le1.169$ and $A-1\le0.169D/0.18$ by convexity. Thus the binary entropy bound of Section 2 gives $\mathbb E h(PB_*)/L\ge 1-0.993D$. This proves (3) and hence (1).

All rounded numerical bounds here can for example be verified by
$$
\log w=2\sum_{j\ge0}\frac{t^{2j+1}}{2j+1},\qquad t=(w-1)/(w+1),
$$
using the first 600 terms and bounding the remaining absolute error by $2|t|^{1201}/(1201(1-t^2))$ on the numerical arguments in Sections 2 and 3.

## 4. Rigidity

Use the ordering attaining the maximum in (1) and its union law. Since $Y$ takes values in $\mathcal F$ we have (2). In **every** ordering,
$$
\sum_i\min(r_i,1-r_i)\le\eta .
\tag{9}
$$
Take $B$ to be the coordinates with $r_i>1/2$ for the maximizing order, and let $b=|B|$. The difference of $b$ from $\sum r_i$ is at most $\eta$, giving the stated size estimate. By (3) and the chain rule restricted to the indices in $B$,
$$
H(Y_B)\ge (b-\eta)L .
$$
Consequently at least $2^{b-\eta}\ge(1-\eta)2^b$ patterns occur. The number of extra rows beyond one per occurring pattern is at most $(2^{2\eta}-1+\eta)2^b\le3\eta\,2^b$. This proves the first assertion of Theorem 2.

For the second, fix a coordinate $j$ outside $B$. Putting it first in (9) shows that $h(\Pr(X_j=1))/h(p)$ is at most $\eta$ or at least $1-\eta$. In the former case concavity bounds its probability by $p\eta$. Otherwise expose the coordinates of $B$ in their selected order before $j$. At the end,
$$
H(X_j\mid X_B)\le H(X_{B^c}\mid X_B)\le\eta h(p)
$$
by (9) in the maximizing order and dropping conditioning for the entropy of $B$. At every prefix of $B$ the conditional entropy of $X_j$ in units of $h(p)$ is either at least $1-\eta$ or at most $\eta$, by inserting $j$ immediately after that prefix in (9). Take the first drop and let $i$ be the responsible bit, with $C$ the preceding prefix. Both $X_i$ and $X_j$ have conditional entropy at least $(1-\eta)h(p)$ given $C$, since $X_i$ had this bound even with the preceding nonbasis bits included. We have
$$
H(X_j\mid X_i,C)\le\eta h(p),\qquad H(X_i\mid X_j,C)\le2\eta h(p).
\tag{10}
$$

Write $a,b'$ for the two conditional probabilities of inclusion given $C$, and $\ell=\log(1/p)$. Each probability has expected Bernoulli divergence to $p$ at most $\eta h(p)$ by the same identity as in (6). For $u>\sqrt p$ that divergence is at least $u(\ell/2-1)$, by $u\log(u/p)-u+p$. By convexity, on $a+b'>2\sqrt p$ the sum of the divergences is at least $(a+b')(\ell/2-1)$, by applying this estimate to their average. The contribution to disagreement on that event is at most $2\eta h(p)/(\ell/2-1)$.

For each remaining context the probability of the union of the two bits is at most $2\sqrt p$. Joint entropy dominates the entropy of this union. Its excess over $h(a)$ is at least $h'(2\sqrt p)$ times the conditional probability that $X_j=1,X_i=0$. The reverse excess over $h(b')$ gives the other direction. Since $h'(2\sqrt p)\ge0.3\ell$, (10) gives a total disagreement bound
$$
\Pr(X_i\ne X_j)
\le \frac{2\eta h(p)}{\ell/2-1}+\frac{3\eta h(p)}{0.3\ell}
\le22p\eta ,
$$
using $\ell\ge\log 100$ and $h(p)\le p(\ell+1)$.

The corresponding disagreement under $Y$ is at most $(m+2)22p\eta\le22\eta$ by the union bound. The same holds for a small column compared to zero. Let $U$ be uniform on $\mathcal F$. We have
$$
D_{\rm KL}(Y\Vert U)=\log M-H(Y)\le L\eta/1000.
$$
For any event $E$, the squared difference of the square roots of its probabilities is at most this divergence, by grouping into $E,E^c$ and using $-\log t\ge2(1-\sqrt t)$. Thus $U(E)\le2\Pr(Y\in E)+2L\eta/1000$. This proves Theorem 2.

At equality $\eta=0$ every pattern on $B$ occurs exactly once and every column equals zero or one of the basis columns on all rows. The entropy bound for $X_B$ must be attained, forcing independent bits of parameter $p$. This is exactly the asserted cube. The converse follows by additivity of entropy. $\square$
