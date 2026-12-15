# Sharp stability of Gaussian estimates and finite changes of Witsenhausen policies

This note concerns [ProofAtlas problem 359](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). We use the policy convention and finite tables of [A series for the Witsenhausen value and a convergent selection of optimal controllers](AtlasControl.md). The first result is independent of that construction. It bounds the change in the **realized posterior means** of two signals observed with the same Gaussian noise. The logarithmic exponent is sharp. It yields an effective bound on fluctuations of both controllers in the limit construction, even when there are multiple optima.

## 1. A sharp modulus under common noise

Let $F_0,F_1$ be any coupled square-integrable real signals. Let $V$ be a standard Gaussian independent of the pair. Put
$$
 Y_i=F_i+V,\qquad M_i=\mathbb E[F_i\mid Y_i],\qquad
 \delta=\|F_1-F_0\|_2.
$$
Write $\omega(0)=0$ and $\omega(t)=t(1+\log_+(1/t))^{3/4}$ for $t>0$, with natural logarithms and $\log_+u=\max(0,\log u)$.

**Theorem 1.** Uniformly over the signals and their coupling,
$$
 \|M_1-M_0\|_2\le256\,\omega(\delta).
$$
No smaller logarithmic power works with a universal constant, even for increasing two-valued functions of a common standard Gaussian. In particular the same upper bound holds for the quadratic Wasserstein distance between the output laws with the input Wasserstein distance in place of $\delta$, by using an optimal coupling. The logarithmic exponent is sharp also for the distance between output laws.

### 1.1. Changes bounded by one

Suppose $|D|\le1$ almost surely, with $D=F_1-F_0$. We can assume $0<\delta\le1$. Interpolate by $F=F_0+sD$, $Y=F+V$ for $0\le s\le1$. Use the posterior functions
$$
 g(y)=\mathbb E[F\mid Y=y],\quad
 b(y)=y-g(y),\quad H(y)=\mathbb E[V^2\mid Y=y].
$$
The Gaussian ratio has positive denominator everywhere. Differentiating it first at fixed observation and then along the path gives
$$
 g'(y)=\operatorname{Var}(V\mid Y=y)\le H(y),\qquad
 \frac{d}{ds}g(Y)
 =\mathbb E[D(1-V^2+b(Y)V)\mid Y]+Dg'(Y).
 \tag{1}
$$
Indeed the fixed-observation derivative of the likelihood is $D(y-F)$ times that likelihood. Subtracting the denominator contribution introduces $F-g(y)=b(y)-(y-F)$. All derivatives here are justified locally by bounded $D$ and Gaussian decay in the integral over the coupled signals. In particular $g$ is nondecreasing.

For $T\ge1$ there are two distinct controls on the large derivative. First, Jensen gives $\mathbb E e^{H(Y)/4}\le\mathbb E e^{V^2/4}=\sqrt{2}$. Thus
$$
 \mathbb E[H(Y)^2\,\mathbf 1_{\{H(Y)>T\}}]\le512e^{-T/8},
 \tag{2}
$$
using $u^2\le256 e^{u/8}$ for $u\ge0$.

Second, with $\phi$ the standard Gaussian density, uniformly in the shift $x$,
$$
 \int_{\{H\le T\}} g'(y)^2\phi(y-x)\,dy\le 6T^{3/2}. \tag{3}
$$
On the integration set $|g(y)-y|\le\sqrt T$. In each interval $[x+j,x+j+1]$, $j\in\mathbb Z$, the integral of $g'$ over the good portion is at most $1+2\sqrt T$. This follows by monotonicity, taking the first and last good points, or their limits. One more factor $g'$ costs at most $T$. The sum over these intervals of the suprema of the shifted Gaussian density is at most $2\phi(0)+1<2$ by the integral test. This proves (3). Bounding both factors separately by $T$ would lose the sharp exponent.

Squaring (1) and applying conditional Jensen gives an upper bound on the squared $L^2$ norm of the derivative of
$$
 6\mathbb E[D^2(1+V^4+H(Y)V^2)]+2\mathbb E[D^2g'(Y)^2].
$$
The first two terms in parentheses cost $24\delta^2$ after the factor 6 since $D$ and $V$ are independent. Where $H\le T$ the remaining terms cost at most $(6T+12T^{3/2})\delta^2$, using (3) conditionally on the two signals. Where $H>T$ use $D^2\le1$, (2) and conditioning on $Y$ to replace $V^2$ by $H$. This costs at most $4096e^{-T/8}$. Take $T=64(1+\log(1/\delta))$. Integration in $s$ and Cauchy–Schwarz now give $\|M_1-M_0\|_2\le 100\,\omega(\delta)$.

### 1.2. Large changes on rare inputs

Suppose two signals agree off an event $B$ determined by the signals or by underlying randomness independent of the observation noise. Put $q=\Pr(B)$ with $0<q<1$. Their observations coincide off $B$, and conditional on $B^c$ they have a common noise regression $u(y)=\mathbb E[V\mid Y=y,B^c]$.

For either signal write $\theta(Y)=\Pr(B\mid Y)$, $w(Y)=\mathbb E[V\mid Y,B]$ and $b(Y)=\mathbb E[V\mid Y]$. Then
$$
 \|b(Y)-\mathbf 1_{B^c}u(Y)\|_2^2
 =\mathbb E[\theta b^2+(1-\theta)\theta^2(w-u)^2]
 \le 3\mathbb E[\theta H]+2q .
$$
Here $\mathbb E[\theta w^2]\le\mathbb E[\mathbf 1_B V^2]=q$ and $(1-\theta)u^2\le H$. With $T=64(1+\log(1/q))$, (2) gives $\mathbb E[\theta H]\le qT+q$. Hence the last bound is at most $200q(1+\log(1/q))$. The two approximants $\mathbf 1_{B^c}u(Y)$ coincide on the coupled space.

For general $0<\delta<1$ use the intermediate signal $F_0+D\mathbf 1_{\{|D|\le1\}}$. The first change is handled by Section 1.1 since $\omega$ is increasing. The second has norm at most $\delta$ and is supported on a set of probability $q\le\delta^2$. If $q=0$ there is nothing to add. Otherwise use the last estimate twice and $M=Y-b(Y)$. Since $q(1+\log(1/q))$ increases for $q\le1$, the additional norm is at most
$$
 \delta+2\sqrt{200}\,\delta\sqrt{1+2\log(1/\delta)}.
$$
This proves the stated bound. For $\delta\ge1$, the triangle inequality and $\|b(Y)\|_2\le1$ give $\delta+2$. The zero case is immediate.

### 1.3. Sharpness

Take $a\ge2$, $p=(1+e^{a^2/2})^{-1}$ and an event $B$ of probability $p$ given by an upper tail of a standard Gaussian independent of $V$. Let $F_0=a\mathbf 1_B$ and $F_1=(a+1/a)\mathbf 1_B$. Then $\delta=\sqrt p/a$. Write $L(t)=1/(1+e^{-t})$. For the signal $r\mathbf 1_B$, on $B$ the realized estimate is
$$
 r L(rV+(r^2-a^2)/2).
$$
On $|V|\le1/a$ the two arguments of $L$ lie in $[-1,3]$ and the second exceeds the first by at least $7/8$. Since $L'\ge1/32$ there, the estimates differ by at least $a/40$. The Gaussian interval has probability at least $1/(2a)$, so
$$
 \|M_1-M_0\|_2^2\ge pa/3200=\delta^2 a^3/3200 .
$$
As $\log(1/\delta)\sim a^2/4$, this proves sharpness. These are admissible input functions, with no claim that they are optimal first states.

The same example gives sharpness for the **output laws**. For distributions on the line matching quantiles minimizes squared distance. One way to see this is to truncate both variables to bounded intervals and shift them to be nonnegative. Matching quantiles maximizes every joint upper-tail probability, hence maximizes the expected product by integration. Pass to the limit in $L^2$. The chosen input coupling is a quantile coupling, so the input distance is $\delta$.

Match the quantiles $y,y'$ of $Y_0,Y_1$. Since both posterior functions are increasing, the corresponding estimates also match quantiles. The common-noise coupling shows $y\le y'\le y+1/a$. On $a\le y\le a+1/a$ the distribution function of $Y_0$ exceeds that of $Y_1$ by at least $p/(4a)$, since the shifted component moves by $1/a$ and $\phi\ge1/4$ on $[-1/2,1/2]$. The density of $Y_1$ to the right of $a$ is at most $(1-p)\phi(a)+p\phi(0)=2p\phi(0)<p$. Therefore $y'-y\ge1/(4a)$. The two posterior log odds at these quantiles differ by
$$
 a(y'-y)+(y'-a)/a-1/(2a^2)\ge1/8.
$$
Both log odds lie in $[0,3]$, since the first is $a(y-a)$ and the second is $(a+1/a)(y'-a)-1/(2a^2)$. The estimates differ by at least $a/256$. The interval for $y$ has probability at least $p/(4a)$ from the shifted component alone. Hence the squared output Wasserstein distance is at least $pa/(4\cdot256^2)$, proving the same sharp power. In particular no alternative coupling can remove the logarithmic loss.

## 2. Consequence for near-optimal pairs

Let $X=\sigma U$ with $U,V$ independent standard Gaussians, $\sigma,k>0$, and use the cost
$$
 J(f,g)=\mathbb E\big[k(f(X)-X)^2+(f(X)-g(f(X)+V))^2\big].
$$
For two pairs with excesses at most $e_0,e_1$ above the global infimum, set $F_i=f_i(X)$ and $G_i=g_i(F_i+V)$. Then
$$
 \|G_1-G_0\|_2\le\sqrt{e_1}+\sqrt{e_0}+256\,\omega(\|F_1-F_0\|_2). \tag{4}
$$
Indeed every decoder can be replaced by its own conditional mean, and the saving is exactly $\|G_i-M_i\|_2^2$. Apply Theorem 1 and the triangle inequality. This also bounds the change in the actual second controls, which have the opposite sign. In particular an effective rate of convergence of the first states and of the excesses implies an effective rate on both actions. The bound needs no density lower bound on the observations.

## 3. Uniform bounds on fluctuations of the selected sequence

Use the tables and binary order in Sections 2–5 of [the series construction](AtlasControl.md). Measure pairs on the coupled run by the maximum of the two $L^2$ distances of the actions. The following result applies to the lexicographically selected sequence itself. It requires no assumption that this sequence has already found a prefix of an optimal code.

**Theorem 2.** For fixed positive rational parameters there is an effective bound of $2^{O_{k,\sigma}((q+1)^2)}$ on the number of successive disjoint intervals of indices containing two selected pairs at distance greater than $2^{-q}$. This includes any short initial segment. Thus for any prescribed finite test window $[j,h(j)]$, with computable integer $h(j)\ge j$, there is an effective finite search for a window of diameter less than $2^{-q}$. There is no assertion here about a last possible index of change.

Here are the table properties used. The stage $i$ has error unit $\eta_i=2^{-i}/32$, code rectangle $0\le j\le m_i$, $1\le r\le l_i$, noise cutoff $R_i$, action bound $T_i$ and residual bound $W_i$. Its selected pair has excess at most $2^{-i}$. At $|x|\le\sigma R_i$ the selected action is within $4\eta_i$ in conditional loss of optimal for that stage's decoder. Every action satisfies
$$
 |f_i(x)|\le 2|x|+C,\qquad C=\sqrt{(D+4)/k},
$$
where $D$ is the common risk bound at zero. This follows by comparing with zero on the grid, and the action is zero off it. The same envelope holds for exact minimizing actions against any representative decoder.

Fix a comparison stage $t$ and omit its subscript from $\eta,m,l,R,T,W$. Let
$$
 H=(m+l)(m+l+1)/2.
$$
The first $H$ bits include the whole comparison rectangle in the diagonal ordering. Choose an integer $N$ at least $t,m,l,R^2/4,1$ and large enough that $4\eta_N<k$. For $i\ge N$, the construction forces $m_i,l_i\ge i$ by its separate Taylor and coefficient error inequalities, and $R_i^2/4\ge i$ by its tail inequality. Thus every such stage includes the comparison rectangle and covers its central input interval. On that interval $|f_i(x)|\le 2|x|+\sqrt{(D+4\eta_i)/k}<T$, by the extra unit of slack in $T$.

Suppose two selected strings at indices $i,j\ge N$ agree on their first $H$ bits. Their representative decoder codes lie inside the same comparison rectangle, since the midpoint convention preserves the specified coarser intervals. For $|a|\le T$ their conditional risks differ by at most $2\eta$. The difference on $|V|\le R$ is at most $\eta$ by the decoder comparison of Section 3 of the series construction. The omitted nonnegative tails each lie in $[0,\eta]$. Both exactly minimizing actions lie in $[-T,T]$ for $|x|\le\sigma R$. Thus $f_i(x),f_j(x)$ both have conditional loss at most $8\eta$ above optimal **against the same decoder**, say $g_i$.

Let $f$ be its smallest exact minimizing response. Put $s=\sqrt{\eta/k}$ and $A=2(\sigma R+s)+C$. For either approximate response $a$ the two comparisons at $x$ and $x+s$ give
$$
 2ks(a-f(x+s))\le 8\eta.
$$
The other comparison gives $a\ge f(x-s)-4s$. Consequently
$$
 |f_i(x)-f_j(x)|\le f(x+s)-f(x-s)+8s.
$$
The right side has integral under the input law on the central interval at most $4As/\sigma+8s$, by translation of the integrals and the Gaussian density bound. The difference on the left is bounded by $2A$. Using the common envelope on the tails gives
$$
 \|f_i(X)-f_j(X)\|_2\le r_t,\qquad
 r_t^2=2A(4As/\sigma+8s)+(96\sigma^2+16C^2)2^{-R^2/4}.
$$
Indeed the squared difference outside is at most $32\sigma^2 U^2+8C^2$. Thus (4) bounds both action distances by
$$
 b_t=2^{1-N/2}+256\,\omega(r_t).
$$
For fixed parameters $R=O(\sqrt{t+1})$, hence $r_t=O((t+1)^{1/2}2^{-t/4})$ and $b_t=O((t+1)^{5/4}2^{-t/4})$. All bounds are effective. One can take the least $N$ satisfying the given conditions. To select $t$, use upper enclosures of $b_t$ of width at most $2^{-t}$ until below the desired tolerance. This needs $t=O_{k,\sigma}(q+1)$.

The infinite strings obtained by filling unspecified bits with zeros are lexicographically nondecreasing. At a given stage such a string is the least extension satisfying the tests so far, and subsequent tests only remove possibilities. The first $H$ bits therefore change at most $2^H-1$ times. Any interval beginning at or after $N$ containing two pairs farther apart than $b_t$ must include such a change. This proves the fluctuation bound $N+2^H$ since $m,l=O(t+1)$.

For the window assertion choose $b_t<2^{-q-1}$ and form successive disjoint windows by starting the next at one beyond the preceding end. Among the first $N+2^H+1$ windows one has diameter at most $2^{-q-1}$. Distances on finite lists are computable by Gaussian truncation and quadrature, subdividing at the row boundaries. Approximating the diameters with error below $2^{-q-3}$ suffices to identify a window certifiably below $2^{-q}$. This procedure allows later departures from the window.

## 4. What can be selected effectively?

Here computable means computable in mean square on the coupled Gaussian space, with a prescribed error, for computable positive parameters. The representation uses simple functions on rational boxes, which are dense in this space. A computable first state of an optimal pair is enough to compute both controls. Indeed approximate it in $L^2$ by simple functions of $U$. Their laws are finite, with computable Gaussian weights. Their posterior means on the coupled run are computable by the finite Gaussian ratio, truncating the noise and using the largest absolute signal value to bound the tails. Theorem 1 transfers the approximation to the exact posterior. Conversely the first control determines the first state by adding $X$.

**Isolated optima.** Every isolated optimal pair is computable, even if other optima exist. This is nonuniform in the choice of isolated point. In particular a nonempty countable set of optima has at least one computable member. If there are finitely many optima each is computable in this sense.

To justify these statements, keep the full finite lists of surviving table pairs. Their covering radii for the true optimal set tend effectively to zero by Section 7 of the series construction, or by its first-state bound combined with (4). Every sequence of list members with indices tending to infinity has a subsequence converging to an optimum. In fact extract a coordinatewise converging subsequence of decoder codes. The risks converge uniformly on compact action sets and the limiting code is minimizing by the vanishing excess and continuity of the minimized value. The common envelope and the conditional row estimate force first-state convergence in $L^2$ since ties for the limiting response occur at most countably often. Equation (4) then gives convergence of the second action. The same compactness argument with exact minimizing codes proves that the optimal set is compact.

Fix a computable center and rational radius of an open ball containing the isolated optimum and no other optimum in its closure. Such a ball exists by density. At stage $i$ retain members with estimated distance to the center at most the radius, using errors at most $2^{-i}$. For all sufficiently large $i$ the list contains an approximant within the stated covering radius of the isolated point. Its diameter tends to zero by the subsequence argument. To avoid an unknown starting index, fix also a positive rational margin smaller than the distance of the chosen optimum to the boundary. Use only indices where the covering radius plus estimation error is below this margin. One can now search until the covering radius plus a certified upper bound on the retained diameter is below the requested error. The extra fixed data need not be recognizable from the parameters. A nonempty countable compact metric space has an isolated point by the Baire category theorem.

**Without isolation.** The binary tests give an infinite recursive binary tree. At length $n$ impose all tests among stages $1,\ldots,n$ whose required positions lie inside the prefix. Infinite paths are precisely the passing strings. Relative to the halting problem one can choose the least infinite path by deciding at each prefix whether its zero child has a finite subtree. Finiteness is detected by searching for an empty level. The path gives an effective mean square name by using its own stage rectangles and the certified radii.

One can even choose a *low* path, meaning that its own oracle halting problem is computable from the ordinary halting problem. For completeness, apply the [Jockusch–Soare low basis argument](https://www.cambridge.org/core/journals/bulletin-of-symbolic-logic/article/computably-compact-metric-spaces/7CBF8F73F29599F80A0C7A677729B2E0). At step $e$ restrict the current tree by excluding any string witnessing that oracle program $e$ halts on input $e$ within the string length and consulting only bits in the string. The restricted tree is recursive. With the halting oracle check whether it remains infinite. If so retain the restriction, otherwise retain the preceding tree. Compactness gives a common path through all retained trees. The decision at step $e$ tells exactly whether the program halts along this path, so the path is low. The corresponding optimizer has a mean square name computable from that path.

These results give distinct guarantees. Finite cost certificates and bounded fluctuations require no oracle. Choosing the least exact path to prescribed accuracy is justified with a halting oracle. Isolation gives computability for that optimizer with suitable finite identifying data. No step proves that an unperturbed Gaussian problem has only countably many optima, or that an oracle is necessary.
