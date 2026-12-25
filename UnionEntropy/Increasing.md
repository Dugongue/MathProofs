# Increasing families with an optional empty row

Let $U$ be a nonempty increasing family on $[n]$, $n\ge1$. Every superset of any member is a member. Put $S=U\cup\{\varnothing\}$. For **either** $T=S$ or $T=U$, every law on $T$ satisfies

$$
H(X)\le (\log_2 |T|)h(p),\qquad p=\max_i\Pr(i\in X)\le 1/2,
$$

where $h$ denotes binary entropy in nats. The empty row is significant because its mass can be increased without increasing any marginal. The Boolean cube with independent bits shows sharpness.

We prove the stronger simultaneous certificate for $S$, with $m=|S|$ and $a=\log_2 m$. There exist nonnegative weights of sum $a$ such that

$$
Z(q)=\sum_{A\in S}q^{\sum_{i\in A}w_i}\le(1+q)^a,\qquad 0<q\le1. \tag{1}
$$

Relative entropy against the normalized summands gives $H(X)\le a\ln(1+q)-ap\ln q$. Take $q=p/(1-p)$ or the limit for zero. The result for $U$ follows by [deletion of the empty row](Synchronization.md). Assume $\varnothing\notin U$, the full cube being immediate.

## The product measure estimate

For an increasing event on independent bits with probabilities $r_j\in(0,1)$ write $f$ for its probability. Then

$$
\sum_j r_j\ln(1/r_j)\partial_j f\ \ge\ f\ln(1/f).
\tag{2}
$$

Indeed entropy $\mathbb E[Z\ln Z]-(\mathbb E Z)\ln(\mathbb E Z)$ is bounded by the sum of expected one-coordinate entropies. Split off one coordinate and apply induction to the conditional average, using convexity by the log-sum inequality. For an indicator the contribution comes precisely from pivotal assignments of the other bits, of probability $\partial_j f$. At common bias $r\le1/2$, integrating (2) gives $f(r)\le r^{-\log_2 f(1/2)}$, since $\ln f(r)/\ln r$ is nonincreasing. Trivial events are interpreted directly.

## A sparse case

Write $b=\log_2 |U|$, $e=n-b$. When $ae\ge n$, take $w_i=a/n$, $x=q^{a/n}$, $v=x/(1+x)$ and $p_0=q/(1+q)$. Applying (2) at common bias gives

$$
Z(q)-1\le x^e(1+x)^b.
$$

At $q=1$ the right side equals $(1+q)^a-1$. Its logarithmic derivative with respect to $\ln q$ is

$$
a(e+bv)/n\ge ap_0+1-p_0
\ge \frac{ap_0}{1-(1-p_0)^a}.
$$

The first inequality uses $v\ge p_0$ and $ae\ge n$. The second uses $(1+q)^a-1\ge aq$. The last expression is the logarithmic derivative of $(1+q)^a-1$. Integration back from one proves (1).

## A comparison of derivatives for unequal weights

Suppose $n\ge2$. Let $d_i$ be the density of the increasing link $\{A\subseteq[n]\setminus\{i\}:A\cup\{i\}\in U\}$ in its cube. It is positive. Write $\delta_i=-\log_2 d_i$.

**Lemma.** It suffices to find weights with sum $a$, all in $[1/2,1]$, satisfying

$$
1-w_i\le (\min_j w_j)\delta_i. \tag{3}
$$

Put $r_j=q^{w_j}/(1+q^{w_j})$ and let $f_i$ be the probability of the link at these biases. The contribution of coordinate $i$ to $qZ'(q)$ is

$$
w_i q^{w_i}\prod_{j\ne i}(1+q^{w_j}) f_i.
$$

Fix $i$ and set $c=\min_{j\ne i} w_j$, $R=\max_{j\ne i} r_j=q^c/(1+q^c)$. By monotonicity and the common-bias estimate, $f_i\le R^{\delta_i}$. Also $w/\ln(1+q^{-w})$ increases in $w>0$, since $\ln(1+q^{-w})/w=\ln(1/q)+\ln(1+q^w)/w$. Thus (2) and $dr_j/d\ln q=w_jr_j(1-r_j)$ give

$$
\frac{d\ln f_i}{d\ln q}\ge
\frac{c(1-R)}{\ln(1/R)}\ln(1/f_i)
\ge c(1-R)\delta_i.
$$

Divide the coordinate contribution by $q(1+q)^{a-1}$. The logarithmic derivative of this ratio is at least

$$
-(1-w_i)(1-p_0)+\sum_{j\ne i} w_j(r_j-p_0)+c(1-R)\delta_i.
$$

The sum is at least $c(R-p_0)$, which is at least $(1-w_i)(R-p_0)$. Together with (3) this proves nonnegativity. Hence $Z'(q)/(a(1+q)^{a-1})$ is nondecreasing. Regarding $Z$ as a function of $(1+q)^a$ gives a convex function agreeing with the identity at both endpoints $q=0,1$. Its chord proves (1).

## Constructing the weights

A full cube is immediate. If every nonempty row has size at least $n/2$, use [the fractional cover inequality](Certificates.md) with the uniform vector. For $n\le2$ this suffices. Now assume $n\ge3$, some nonempty row has size below $n/2$, and $ae<n$. Let

$$
M=2^n-m>0,\quad \epsilon=M/2^n,\quad k=n-a=-\log_2(1-\epsilon).
$$

Let $D$ be the mean size of the $M$ missing rows, all nonempty. Put $z_i=1-d_i$, $z=\max_i z_i$. Counting incidences and using the fact that $U$ is increasing gives

$$
\sum_i z_i=2\epsilon D,\qquad z\le\epsilon+2^{-n},\qquad
D\ge\max(1,2-n/M).
$$

Indeed the missing rows together with the empty set form a downset, at most half of which contain any specified coordinate. At most $n$ missing rows are singletons.

Take $\lambda=k/(2\epsilon D)$ and $w_i=1-\lambda z_i$. Their sum is $a$. Since $\delta_i\ge z_i/\ln 2$, (3) and the required range follow from

$$
\lambda z\le1/2,\qquad \lambda(\ln 2+z)\le1. \tag{4}
$$

Here are the details of the elementary bounds. The function $k/(2\epsilon)$ increases by convexity and is at most one for $\epsilon\le1/2$. We use $\ln 2<7/10$.

* If $n\ge5$ and $\epsilon\le1/4$, then $z\le9/32$ and $\lambda\le1$.
* If $n\ge5$ and $1/4<\epsilon\le1/2$, then $z\le17/32$ and $D\ge2-5/8=11/8$.
* If $n\ge5$ and $\epsilon>1/2$, a row of size below $n/2$ supplies at least eight supersets, so $a>3$. Since $e>k$ and $ae<n=a+k$, we have $k<a/(a-1)<3/2$. Thus $\epsilon<1-2^{-3/2}<13/20$, $k/(2\epsilon)\le 3/(4-\sqrt2)<6/5$, $z<13/20+1/32$ and $D\ge2-5/16=27/16$.
* For $n=3,4$ the small row is a singleton. Thus $M<2^{n-1}$ and $z\le1/2$. If $\epsilon\le1/4$ then $k/(2\epsilon)\le2\log_2(4/3)<5/6$ by $2^{19}<3^{12}$. Otherwise for $n=4$ one has $M\ge5$ and $D\ge6/5$. For $n=3$ one has $M=3$. Either all three missing rows are singletons, giving $z=1/4$, or $D\ge4/3$.

Each case gives (4), proving the theorem. The proof uses the increasing property on the links. Union closure alone does not imply that property.
