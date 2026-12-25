# Entropy stability and a sharp small-frequency interval

All logarithms are natural except $\log_2$. Put $L=\ln 2$ and let $h$ be binary entropy in nats. Let $\mathcal S$ be a finite union-closed family of $m\ge2$ subsets of a finite set, and $X$ a random member, possibly giving zero probability to some rows. Let $p\le1/2$ be an upper bound on every element frequency under this law. Write $a=\log_2 m$.

**Theorem.** For each fixed $\epsilon\in(0,1)$, for all sufficiently large $m$, the sharp inequality

$$
H(X)\le a h(p) \tag{1}
$$

holds throughout
$$
0\le p\le (1-\epsilon)\frac{\ln a}{a}.
$$

In fact the upper endpoint may be taken to be $(\ln a-4\ln\ln a)/a$ for all sufficiently large $a$. At every $p_k=1-2^{-1/k}$, $k\ge2$, (1) holds at every size. Equality there occurs exactly on Boolean cubes of disjoint nonempty groups of elements, with groups independently included at rate $p_k$, ignoring unused elements.

We also obtain a stability statement uniform in $k$ and a size-sensitive neighborhood of every $p_k$. The proof combines a refinement of the variational method of [Sawin](https://arxiv.org/abs/2211.11504) with the [disjoint member theorem](Fibers.md). The entropy question and its connection with Frankl's conjecture are discussed in [The residual entropy curve of union-closed families](https://hexagonmath.org/abs/2612.07043v1). The interval here tends to zero, so these results do not establish Frankl's conjecture in general.

## 1. Sharp scalar comparison at fixed mean and entropy

Given a random variable $V$ in $[0,1]$ of mean $x\in(0,1)$, let $d=\mathbb E h(V)$. Choose $b\in[x,1]$ uniquely by
$$
d=x h(b)/b.
$$
Indeed $h(b)/b$ is strictly decreasing, with derivative $\ln(1-b)/b^2$, and Jensen's inequality gives $d\le h(x)$. For independent copies $V_1,\ldots,V_k$, $k\ge2$, one has
$$
\mathbb E h(V_1\cdots V_k)\ge (x/b)^k h(b^k). \tag{2}
$$
The distribution with mass $x/b$ at $b$ and remaining mass at zero attains equality.

To see this, first fix a number $y\in[0,1]$. At fixed $x,d$, the expectation $\mathbb E h(yV)$ is minimized by the same distribution. For $0<y<1$ the ratio
$$
\frac{(h(yv)/v)'}{(h(v)/v)'}=\frac{\ln(1-yv)}{\ln(1-v)}
$$
is decreasing in $v\in(0,1)$, being the running weighted average of $y(1-s)/(1-ys)$ on $0\le s\le v$ with weight $1/(1-s)$. Hence $h(yv)/v$ is a convex function of $h(v)/v$, including $v=1$ by continuity. Apply Jensen in the probability law reweighted by $V/x$ to obtain $\mathbb E h(yV)\ge x h(yb)/b$. The endpoints $y=0,1$ are immediate. Apply this replacement to one factor at a time, conditioning on the other independent factors. This proves (2).

## 2. A uniform gain away from the two endpoints

Write $x_0=1-p$ and assume
$$
0<p<1/2,\qquad 7L/8\le k\ln(1/x_0)\le9L/8. \tag{3}
$$
For $x\ge x_0$ and $r=d/h(p)$ we claim, with a numerical constant $\gamma>0$ independent of $k$,
$$
\mathbb E h(V_1\cdots V_k)\ \ge\
h(x_0^k)\big(r+\gamma r(1-r)\big). \tag{4}
$$
Here $r\in[0,1]$, and $x=1$ is trivial.

Set $U(s)=\ln s\,\ln(1-s)/h(s)$ and $\psi(s)=h(s^k)/(s^{k-1}h(s))$. The reciprocal of $U$ is
$$
\int_0^1 (s^t+(1-s)^t)\,dt .
$$
It is strictly concave and symmetric, so $U$ increases strictly with distance from $1/2$. Differentiating gives
$$
\frac{d\ln\psi(s)}{d\ln s}
=\frac{U(s)-U(s^k)}{\ln(1/s)}.
$$
For $s\in[x_0,1)$ the numerator is positive. In fact $s\ge2^{-9/16}>2/3$ and $s^k\ge2^{-9/8}>1/3$, so $1-s<s^k<s$. When $k\ln(1/s)\ge3L/4$ we also have $s^k\le 2^{-3/4}<2/3$. Thus the numerator in that range is bounded below by an absolute $\eta>0$, by the strict distance comparison and these fixed bounds.

If $d>0$, the right side of (2) divided by $d$ equals $x^{k-1}\psi(b)$. With $T=k\ln(1/x_0)$, $t=k\ln(1/b)$, integration gives
$$
\ln\frac{\psi(b)}{\psi(x_0)}
\ge \frac{\eta}{T}\min(T-t,L/8)
\ge \frac{\eta}{9}(1-t/T).
$$
Concavity of $h$ between $x_0$ and $1$ and of $1-e^{-u}$ for $u\ge0$ gives
$$
r\ge (x_0/b)\frac{1-b}{1-x_0}
\ge e^{-(T-t)/k}\frac{t}{T},
\qquad 1-r\le 2(1-t/T).
$$
Thus $x^{k-1}\psi(b)\ge x_0^{k-1}\psi(x_0)(1+\eta(1-r)/18)$. This proves (4) with $\gamma=\eta/18$, including $d=0$ directly.

## 3. Stability under any exposure order

Order the coordinates arbitrarily, let $X_i$ be the inclusion bits, and put
$$
r_i=H(X_i\mid X_{<i})/h(p),\quad
R=\sum_i r_i=H(X)/h(p),\quad
A=h(x_0^k),\qquad \Delta=\ln m-AR.
$$
Let $Y$ be the union of $k$ independent copies. Given their earlier bits, absence in coordinate $i$ has probability equal to a product of independent copies of $V=\Pr(X_i=0\mid X_{<i})$. Conditioning on the earlier output bits gives at least as much entropy. By (4),
$$
H(Y_i\mid Y_{<i})\ge A(r_i+\gamma r_i(1-r_i)).
$$
As $Y\in\mathcal S$, we deduce
$$
D(\mathcal L(Y)\Vert\operatorname{Unif}(\mathcal S))+
A\gamma\sum_i r_i(1-r_i)\le\Delta. \tag{5}
$$
Here $D$ denotes relative entropy. In particular $\Delta\ge0$.

Let $B=\{i:r_i\ge1/2\}$ and $l=|B|$. Write $J=2\Delta/(A\gamma)$. Then
$$
|l-R|\le\sum_{i\in B}(1-r_i)+\sum_{i\notin B}r_i\le J . \tag{6}
$$
Removing some conditioning can only increase the surviving increments, giving
$$
H(X\mid X_B)\le h(p)J,\qquad
D(\mathcal L(X_B)\Vert\operatorname{Ber}(p)^{\otimes l})\le h(p)J.
\tag{7}
$$
Indeed the cross entropy against the product law is at most $l h(p)$ since each marginal is at most $p<1/2$. Similarly
$$
D(\mathcal L(Y_B)\Vert\operatorname{Unif}(\{0,1\}^l))\le l(L-A)+AJ.
\tag{8}
$$

At $p=p_k$ we have $A=L$, proving (1). Equality gives $\Delta=0$, so $l=a$, $X_B$ has the full product law and every pattern of $B$ occurs on exactly one row. Union closure makes the inverse map from these patterns to rows preserve unions. The empty pattern has empty image, since otherwise a point is present surely. Every point belongs to at most one singleton image since otherwise its probability would be at least $1-(1-p)^2>p$. The images are therefore disjoint nonempty groups, and every row is their union over its pattern. Conversely the indicated product law attains equality.

## 4. When a small deficit forces disjoint members

Assume (3) and suppose (1) fails. Set
$$
\tau=a(L-A).
$$
Then $a<R\le aL/A$, $\Delta\le\tau$ and by (6)–(8) there is an absolute constant $C>0$ such that
$$
|l-a|\le C\tau,\qquad
D(\mathcal L(X_B)\Vert\operatorname{Ber}(p)^{\otimes l})\le C\tau h(p),
\qquad lL-H(Y_B)\le C\tau . \tag{9}
$$
Here $A$ is bounded below by a positive constant in (3). Constants may be enlarged in what follows.

For sufficiently small absolute $\tau$, if every singleton pattern on $B$ occurs, then (1) follows, a contradiction. Indeed take one row $G_i$ projecting to each such singleton. If $l=0$, $a\ge1$ contradicts (9) for small $\tau$. For $l\ge1$, all nonempty unions of these rows are distinct. If two chosen rows share a point, that point belongs to at least $3\cdot 2^{l-2}$ rows. Its probability under the uniform law on $\mathcal S$ is therefore at least $(3/4)2^{l-a}$. Under $Y$ it is at most $1-x_0^k\le1-2^{-9/8}<2/3$. By (5) and Pinsker's inequality these probabilities differ by at most $\sqrt{\tau/2}$. Since $|l-a|\le C\tau$, this is impossible for all sufficiently small $\tau$. Thus the rows are disjoint. Also $m+1\le 2^{l+1}$ when $\tau$ is sufficiently small, since $m=2^a$ and $l\ge1$. Apply the [disjoint member theorem](Fibers.md).

Two estimates now suffice to guarantee the singleton patterns. If a prescribed pattern is absent, relative entropy against any reference law is at least minus the logarithm of its reference probability of the complement, by the log-sum inequality. This is at least the reference probability of the missing pattern. Thus an absent singleton forces **both**
$$
2^{-l}\le C\tau,\qquad
p(1-p)^{l-1}\le C\tau h(p). \tag{10}
$$

Consequently there is a universal constant $c>0$ such that at every size, (1) holds whenever
$$
|p-p_k|\le \frac{c}{k\sqrt{ma}}\qquad(k\ge2).
$$
Indeed for small enough $c$ this implies (3) by the mean value theorem for $\ln(1/(1-p))$. Taylor expansion of $h$ about $1/2$ on the compact interval in (3) and $|(1-p)^k-1/2|\le k|p-p_k|$ give $\tau\le C c^2/m$. Then (9) gives $2^{-l}\ge1/(2m)$ and the first inequality of (10) fails. Also whenever $\operatorname{dist}(a,\mathbb Z)\ge\rho>0$, (9) alone yields (1) on the wider intervals $|p-p_k|\le c\sqrt{\rho}/(k\sqrt a)$ after decreasing $c$ if needed.

## 5. An interval extending from zero

Let $a$ tend to infinity, write $w=(\ln a-4\ln\ln a)/a$, and take $0<p\le w$. Choose $k$ nearest to $L/\ln(1/(1-p))$. Then $k\ge2$ and (3) holds for sufficiently large $a$, because the error in $k\ln(1/(1-p))$ is at most $\ln(1/(1-p))/2=O(p)$. Taylor expansion as before gives $\tau=O(ap^2)=o(1)$ uniformly.

If (1) failed, then $l=a+o(1)$ by (9), so
$$
(1-p)^{l-1}\ge \exp(-aw-o(1))
=(1-o(1))\frac{(\ln a)^4}{a}.
$$
But $C\tau h(p)/p=O(ap^2\ln(e/p))=O((\ln a)^3/a)$, using that $p^2\ln(e/p)$ increases up to $w$. This contradicts the second inequality of (10). The case $p=0$ is immediate and proves the asserted interval. In particular the argument does not require that the empty set originally belong to the family.
