# A uniform positive interval for the sharp union-closed entropy law

Let $X$ be a random subset of a finite set and assume $\Pr(i\in X)\le p$ for every element. Write $h$ for binary entropy, use natural logarithms for entropy and put $L=\ln 2$.

**Theorem.** For $0<p\le 2^{-20}$ one can couple $k$ copies of $X$, where $k$ is the ceiling of $L/(-\ln(1-p))$, so that their union $Y$ satisfies
$$
 H(Y)\ \ge\ \frac{L}{h(p)}H(X)
 + c\sum_i \min(r_i,1-r_i),\qquad
 r_i=\frac{H(X_i\mid X_{<i})}{h(p)}
$$
with $c=L/256$ and any prescribed coordinate order. Here $X_i$ denotes the indicator bit. In particular for every union-closed family $\mathcal S$ of size $m$ supporting $X$,
$$
 H(X)\le h(p)\log_2 m .
$$
Equality at positive caps in this interval holds precisely for all unions of disjoint nonempty blocks selected independently at rate $p$, up to unused elements. Allow zero blocks for the family containing only the empty set. At cap zero the inequality is immediate.

The proof is informal. The interval is independent of the number of coordinates and of $m$. This proves a small-cap case of the question in [The residual entropy curve of union-closed families](https://hexagonmath.org/abs/2612.07043v1). It leaves larger caps and the general Frankl conjecture open. The independent-copy comparison builds on [Sawin's entropy method](https://arxiv.org/abs/2211.11504).

The key is to reserve almost all copies as independent paths. A single coupled pair suffices to correct the rounding error at the fair union. At low conditional entropy, concavity lets the reserve pay the entire required entropy even when a rare history in the coupled group gives strong information about its partners. At high conditional entropy a variance estimate suffices. There is no stopping error to sum over the ground set.

## 1. A uniform scalar gain

We take $p\to0$ throughout. All asymptotic estimates below are uniform in the law and the histories. Let $a=1-p$ and let $V\in[0,1]$ have mean $x\ge a$ and $\mathbb E h(V)=r h(p)$. Then $0\le r\le1$. For independent copies and $n p\to L$,
$$
 \mathbb E h(V_1\cdots V_n)\ge h(a^n)\big(r+\gamma r(1-r)\big)
$$
for some absolute $\gamma>0$ and sufficiently small $p$ along that sequence.

For positive entropy choose $b\in[x,1)$ with $x h(b)/b=r h(p)$ by concavity and strict decrease of $h(b)/b$. For fixed $0<y<1$ the ratio of derivatives of $h(yv)/v$ and $h(v)/v$ is
$$
 \frac{\ln(1-yv)}{\ln(1-v)} .
$$
This decreases in $v$ as a running weighted average of $y(1-u)/(1-yu)$ with weight $1/(1-u)$. Hence the first function is convex as a function of the second. Jensen under the law weighted by $V/x$ gives $\mathbb E h(yV)\ge x h(yb)/b$, including endpoint cases by continuity. Replacing each independent variable by a two-point variable on $\{0,b\}$ with the same mean gives the lower bound $(x/b)^n h(b^n)$.

Define
$$
 \psi(s)=\frac{h(s^n)}{s^{n-1}h(s)},\qquad
 U(s)=\frac{\ln s\ln(1-s)}{h(s)} .
$$
The reciprocal of $U$ is $\int_0^1(s^t+(1-s)^t)\,dt$, strictly concave and symmetric. Differentiation gives
$$
 \frac{d\ln\psi(s)}{d\ln s}=\frac{U(s)-U(s^n)}{\ln(1/s)} .
$$
For $a\le s<1$ the numerator is positive eventually since $1-s<s^n<s$. Put $T=n\ln(1/a)$ and $t=n\ln(1/b)$. On the portion where $n\ln(1/s)\ge3T/4$, the numerator is bounded below by an absolute positive constant since $T\to L$ and $U(s)\to1$ uniformly while $s^n$ stays in a compact subinterval of $(0,1)$. Integrating gives $\ln(\psi(b)/\psi(a))\ge c_1(1-t/T)$ with absolute $c_1>0$.

Concavity gives $r\ge(a/b)(1-b)/(1-a)\ge e^{-(T-t)/n}t/T$, whence $1-r\le2(1-t/T)$ eventually. The lower bound already obtained is $r h(p)x^{n-1}\psi(b)$, proving the scalar gain. Zero entropy is immediate.

## 2. One coupled pair

Take $k=\lceil L/(-\ln a)\rceil$. Thus $a^k\le1/2\le a^{k-1}$ and $(k-2)p\to L$. Take $\theta\in[0,1]$ giving
$$
 a^{k-2}\big((1-\theta)a^2+\theta a\big)=1/2 .
$$
Reserve $k-2$ independent paths, independent also of the first two paths. Generate the first pair one coordinate at a time, with each bit having the conditional bias prescribed by its own history. With probability $\theta$ use the same fresh uniform random number to sample both bits by thresholding, and otherwise use two independent fresh uniforms. Use fresh choices at each step. Each path has the required law.

At a fixed step write $u_j$ for the conditional inclusion probability on path $j$ given its own past, $V_j=1-u_j$, and
$$
 W=\prod_{j=3}^k V_j,\qquad
 C=(1-\theta)V_1 V_2+\theta\min(V_1,V_2),\qquad Z=CW .
$$
Given all histories, $Z$ is the probability of a zero in the union. The pair and the reserve are independent, irrespective of any dependence accumulated within the pair. Put $r=r_i$.

For $r\le1/2$, concavity gives $h(CW)\ge C h(W)$. By the union bound $\mathbb E C\ge1-2p$. The scalar estimate with $n=k-2$ gives
$$
 \mathbb E h(Z)\ge(1-2p)h(a^{k-2})(1+\gamma/2)r\ge(L+c_2)r
$$
for some absolute $c_2>0$ and all sufficiently small $p$.

## 3. High conditional entropy

Suppose $r\ge1/2$. Write $D=1-r$, $\mu=\mathbb E u_j$, $\xi=(p-\mu)/p$ and $v=\operatorname{Var}(u_j)/p$. For any one bias $u=u_j$ we have
$$
 D h(p)=h'(p)(p-\mu)+\mathbb E D_{\rm KL}(\operatorname{Ber}(u)\Vert\operatorname{Ber}(p)).
$$
For $p<1/2$ the pointwise divergence is at least $h'(p)(u-p)^2/(1-2p)$. Indeed subtract the proposed quadratic. The difference is symmetric about $1/2$, vanishes with zero derivative at $p$ and $1-p$, and its derivative is strictly concave on $(0,1/2)$ since its second derivative there is $1/(u(1-u))-2h'(p)/(1-2p)$, strictly decreasing. The derivative therefore has zeros at $p,1/2$, is positive between them and negative before $p$. This proves the estimate by symmetry.

For $0<p\le 2^{-20}$, $h'(p)>12/(1-p)$ and $h(p)=p h'(p)-\ln(1-p)$. Thus
$$
 \xi+v\le \xi+\mathbb E(u-p)^2/p\le \frac{h(p)}{p h'(p)}D\le\frac{13}{12}D .
$$

Let $n=k-2$ and $C_0=(1-\theta)a^2+\theta a$. Since $|C-C_0|\le |u_1-p|+|u_2-p|$, the error from replacing $Z$ by $C_0 W$ has mean square at most $5pD$. Now $C_0 a^n=1/2$. Independence gives
$$
 \mathbb E[W/a^n]=(1+p\xi/a)^n,\qquad
 \mathbb E[(W/a^n)^2]=\big((1+p\xi/a)^2+pv/a^2\big)^n .
$$

Write $A=np/a^2$ and $B=np$. Since $np\le L$, we have $A\le7/10$ and $A-B\le3p$. As $\mu\ge0$, $\ln(1+p\xi/a)\ge p\xi$. Thus
$$
 \mathbb E[(W/a^n-1)^2]
 \le e^{A(2\xi+v)}-2e^{B\xi}+1
 \le e^{A(\xi+v)}-1+2(e^{A\xi}-e^{B\xi}).
$$
Indeed $e^{A(\xi+v)}<2$. The last difference including factor two is at most $12pD$ by the mean value theorem using $\xi\le13D/12$ and $e^{A\xi}<3/2$. Also $A(\xi+v)\le(91/120)D$ and convexity on $[0,1/2]$ gives $e^{(91/120)D}-1\le (14/15)D$ since $e^{91/240}<22/15$. For this last numerical inequality use $e^x\le 1+x+x^2/(2(1-x/3))$ for $0<x<3$, by the exponential series. Hence
$$
 2\|Z-1/2\|_2\le(\sqrt{0.94}+2\sqrt{5p})\sqrt D
 \le 0.98\sqrt D .
$$
The entropy series
$$
 L-h((1-z)/2)=\sum_{j\ge1}\frac{z^{2j}}{2j(2j-1)}
$$
has coefficients summing to $L$, so $\mathbb E h(Z)\ge L(1-0.98^2 D)$. This gives a strict linear gain over $Lr$ whenever $D>0$.

## 4. Explicit constants and equality

Here are details making the small-cap estimates in Sections 1 and 2 effective for $p\le 2^{-20}$, $n=k-2$. We have $L-3p\le T\le L$. For $s\ge a$, putting $w=1-s$ gives
$$
 1/U(s)=w/\ln(1/s)+s/\ln(1/w)\le1+1/12.
$$
When $n\ln(1/s)\ge3T/4$ we have $1/2\le s^n\le 3/5$. By concavity of $1/U$ and its chord from $1/2$ to $1$, $U(s^n)\le3/4$ (use $0.69<L<0.70$). Thus the derivative numerator in Section 1 is at least $1/8$ there. Integrating in the variable $n\ln(1/s)$ from $\max(t,3T/4)$ to $T$ with denominator at most $T$ gives $c_1=1/32$. Since $1-r\le 2(1-t/T)$, one may take $\gamma=1/64$. As $0\le a^n-1/2\le2p$, the entropy series gives $h(a^n)\ge L(1-16p^2)$. Consequently both steps give
$$
 \mathbb E h(Z)\ge Lr+(L/256)\min(r,1-r).
$$

The earlier union bits are determined by the input histories. Conditioning on those histories and using the chain rule proves the stated entropy bound. If the family is union-closed, $H(Y)\le \ln m$. Equality in the sharp law forces every $r_i$ to be zero or one. A unit increment means the bias equals $p$ almost surely by strict concavity and the marginal cap. A zero increment means the bit is determined by earlier ones. Thus the unit positions are independent Bernoulli bits, and all others are functions of them.

If there are $l$ unit positions then $m=2^l$ by equality, so each pattern has exactly one representative in the whole family. Union closure forces the map from patterns to representatives to preserve joins. Its zero pattern maps to the empty set, since any point there would occur surely. Each point therefore records the OR of a subset of the unit positions. A subset of size at least two would give frequency at least $2p-p^2>p$. This proves the classification, and direct substitution proves the converse. $\square$
