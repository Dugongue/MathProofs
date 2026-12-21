# Uniform avoidance along graphs and unrectifiability of the copy parameters

The fixed-scale concentration argument and finite scale nets were given by lings520 in [Left to Solve, Erdős 120, R2.H2, note 2892200](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2). The main proof extends that argument to variable scales by controlling the number of discretized graphs and the multiplicity of their images. The appendix gives an alternative matching proof.

Write
$$
 \mathcal P_E(A)=\{(x,t):t\ne0,\ x+tA\subseteq E\}.
$$
For every bounded infinite $A\subset\mathbb R$ fix an accumulation point $a$. We work in coordinates $y=x+ta$, $t=t$. For compact $E$, the point $y$ necessarily lies in $E$ whenever $(x,t)\in\mathcal P_E(A)$.

**Theorem 1.** There is an increasing concave modulus of continuity $\omega$, depending on $A,a$, with $\omega(0)=0$ and $\omega(h)/h\to\infty$ as $h\downarrow0$, with the following property. For every $\eta>0$ there is a compact $E\subset[0,1]$ of Lebesgue measure greater than $1-\eta$ such that

1. For every function $f$ on $[0,1]$ satisfying $|f(y)-f(z)|\le C\omega(|y-z|)$ for some finite $C$, the set of $y$ with $(y-a f(y),f(y))\in\mathcal P_E(A)$ is null.
2. $\mathcal P_E(A)$ is purely 1-unrectifiable. Its intersection with every rectifiable curve has zero one-dimensional Hausdorff measure.

A single $E$ can serve countably many such patterns and choices of accumulation point, with their respective moduli. Unbounded patterns have no copies in $[0,1]$.

A planar null set can contain a whole graph, and even a null projection to the scale axis allows constant graphs. For comparison, [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734) treat exceptional scales and the plane of parameters by Fourier decay and Hausdorff gauges. We use the known nullity result for the scale axis in part 2.

## A spacing criterion

For a finite set $F$ of at least two distinct points write $\sigma(F)$ for the smallest distance between distinct points and $M(F)=\max_{u\in F}|u|$.

**Theorem 2.** Let $\omega$ be a nondecreasing concave modulus continuous at zero with $\omega(0)=0$ and $\omega(1)>0$. Theorem 1's conclusions hold for this modulus if for each fixed $n\ge2$ there exist $n$-point sets $F\subset A-a$ with $M(F)$ arbitrarily small along which
$$
 M(F)\frac{\omega(\sigma(F))}{\sigma(F)}\longrightarrow0.
$$

To produce a modulus for Theorem 1, choose sets $F_m\subset A-a$ of $m$ distinct points with $M(F_m)<2^{-m}$, $m\ge2$, and $\sigma_m=\sigma(F_m)$ decreasing by at least a factor two at each step. Set
$$
 \omega(h)=h+\sum_{m=2}^\infty\min(h,\sigma_m).
$$
This is increasing and concave, continuous at zero by summability, and $\omega(h)/h\to\infty$. For $h\ge\sigma_m$ the ratio is at most $m+2$. For fixed $n$ use any $n$-point subsets of $F_m$ for $m\ge n$ to verify Theorem 2's criterion.

For $\omega(h)=h^\alpha$, $0<\alpha\le1$, the criterion asks for $M(F)=o(\sigma(F)^{1-\alpha})$ along such sets. It holds simultaneously for every positive Hölder exponent at $a=0$ for the sequences $e^{-j^q}$ with fixed $q\ge1$ and $1/j!$. Indeed use $n$ consecutive terms from index $j$ onward. The last term bounds the spacing from below, and its logarithm divided by that of the first term tends to one for each fixed $n$. Taking countably many exponents tending to zero covers them all.

## Proof of Theorem 2

Fix positive integers $B,C$ and restrict attention to functions satisfying the modulus bound with constant $C$ and to points where $1/B\le |f(y)|\le B$. Truncate each function to $[-B,B]$ without changing any such points or increasing its modulus.

For any $0<\kappa,\epsilon<1$ we construct a relatively open deletion of measure less than $\epsilon$ after which the surviving set of $y$ has measure less than $\kappa$ for **every** such function. Choose $p=\epsilon/100$ and fix $n\ge2$ with $(1-p)^n<\kappa/2$. Take a large integer $W>10$ to be chosen below. For one of the $n$-point sets in the hypothesis abbreviate $M=M(F)$, $\sigma=\sigma(F)$ and put $\delta=\sigma/(100B)$. We take $M$ sufficiently small that $W\delta<1$ and
$$
 CM\omega(W\delta)\le\delta .
$$
This is possible because $\omega(ch)\le\max(1,c)\omega(h)$ for $c>0$.

### Discretizing the graphs

Use consecutive domain intervals of length $W\delta$, shortening the last interval as necessary. Round the value of the truncated function at each left endpoint to the nearest multiple of $\delta/M$. Let $g$ be the step function given by those rounded values. Assign endpoints consistently with the interval on the right, apart from 1. Then
$$
 M|g(y)-f(y)|\le 2\delta,
 \qquad M|g_{\ell+1}-g_\ell|\le 2\delta
$$
where $g_\ell$ are successive values. The number of possible step functions is at most
$$
 (3+2BM/\delta)\,5^{1/(W\delta)} .
$$
Only the first value requires a choice from the full range. Each further rounded value has at most five possibilities.

### A random deletion and concentration

Mark independently with probability $p$ each half-open cell $[j\delta,(j+1)\delta)$ meeting $[-1,2]$. Delete the open $3\delta$-neighborhood of every marked cell, intersected with $[0,1]$. The expected cost is at most $35p$ for $\delta<1$.

For fixed $g$, let $Z_g$ be the measure of the $y\in[0,1]$ for which
$$
 |g(y)|\ge1/(2B)
 \quad\text{and every } y+u g(y),\ u\in F,\text{ lies in an unmarked tested cell}.
$$
At eligible $y$ the $n$ positions are separated by at least $\sigma/(2B)=50\delta$, so $\mathbb E Z_g\le(1-p)^n<\kappa/2$. If a true copy survives with $1/B\le|f(y)|\le B$, then $|g(y)|\ge1/(2B)$ since $\sigma\le2M$. Each approximate position lies within $2\delta$ of its actual position in $[0,1]$, hence is in a tested cell which could not have been marked.

Changing a single mark changes $Z_g$ by at most $3n\delta$. Indeed, for any given $u$, the map $y\mapsto y+u g(y)$ is a translation on each domain interval, and the left endpoint images of successive intervals are separated in increasing order by at least $(W-2)\delta$. The images have length at most $W\delta$. A cell therefore meets at most three such images, with total preimage length at most $3\delta$.

There are at most $5/\delta$ marks. The bounded differences inequality yields
$$
 \Pr(Z_g\ge\kappa)\le
 \exp\left(-\frac{\kappa^2}{90n^2\delta}\right).
$$
Indeed the sum of squares of the change bounds is at most $45n^2\delta$. The inequality follows by exposing marks successively, applying Hoeffding's lemma to each martingale difference with its conditional range of length at most the corresponding change bound, and optimizing the exponential moment.

Choose $W$ so large that $(\log 5)/W<\kappa^2/(180 n^2)$. Now let $M$ tend to zero along the available sets, so $\delta\to0$. The logarithm of $3+2BM/\delta$ is $o(1/\delta)$. A union bound shows that with probability tending to one, $Z_g<\kappa$ for all the step functions at once. By Markov's inequality the chance of cost at least $\epsilon$ is at most $35p/\epsilon<1/2$. A suitable deletion exists.

### Assembly and curves

Take a countable union of these open deletions with total budget below $\eta/2$, over $B,C$ and $\kappa=1/j$ for integers $j\ge2$. The compact complement has the graph conclusion.

By the exceptional-scale theorem of Kolountzakis, recalled in [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734), there is a measurable set of positive measure for which the scales of copies of $A$ form a Lebesgue null set. Restrict to a sufficiently dense interval, normalize affinely to $[0,1]$ and pass to a compact subset of measure greater than $1-\eta/2$. These operations preserve nullity of the scale set. Intersect this compact subset with the graph construction.

To verify pure unrectifiability it suffices to work in $(y,t)$ coordinates since the coordinate change is bi-Lipschitz. A rectifiable curve admits a Lipschitz parametrization $s\mapsto(Y(s),T(s))$. At differentiability points where $Y'(s)\ne0$ partition into countably many pieces on each of which $Y$ is bi-Lipschitz. Indeed, for suitable integers $j,k\ge1$ we have $|Y(r)-Y(s)|\ge |r-s|/j$ for all $|r-s|<1/k$ in the domain. Group points by such bounds and intersect with intervals shorter than $1/k$. On each piece $T$ is a Lipschitz function of $Y$ and extends with the same Lipschitz constant to the whole line. It meets the graph hypothesis because $\omega(h)\ge h\omega(1)$ on $[0,1]$. The surviving $Y$ values are null and therefore their graph has zero length.

Where $T'(s)\ne0$ the analogous decomposition over the scale axis gives zero intersection length by the nullity of the scale projection. The remaining points either form a null set of nondifferentiability, or have both derivatives zero. Their image has zero length by the length formula for Lipschitz curves. This proves the result.

The graph estimate controls exceptional points simultaneously across a prescribed regularity class. It gives no assertion that every measurable selection of surviving scales is regular on a set of positive measure.


## Graphs of bounded variation of higher order

If Theorem 2's criterion holds for every positive Hölder exponent at most one, one compact set can exclude positive-measure selections of **any finite $p$-variation**, for all $1\le p<\infty$ simultaneously. Indeed for such a function $f$ let
$$
 V(y)=\sup_{0=s_0<\cdots<s_m=y}\sum_i |f(s_i)-f(s_{i-1})|^p
$$
with $V(0)=0$. Finiteness on $[0,1]$ makes this a bounded increasing function, and appending a point to a partition gives $|f(y)-f(z)|^p\le V(y)-V(z)$ for $y>z$. At almost every $z$, $V$ has finite derivative and admits a local bound $|V(y)-V(z)|\le L_z |y-z|$. Group points by integer upper bounds on $L_z$ and a common validity radius $1/j$ with $j$ a positive integer. Splitting further into intervals of length less than $1/j$ gives countably many pieces with $1/p$-Hölder control. Each restriction extends to $[0,1]$ with the same bound by the Lipschitz extension formula for the metric $|y-z|^{1/p}$. Apply the simultaneous graph theorem on these pieces.


## Appendix. Disjoint addresses and a second proof

Here is an independent finite lemma that also applies to parameter sets without a graph representation. It gives an alternative proof of Theorem 1 together with the direct null-scale argument below. In this appendix $b=a$ denotes the accumulation point, $x$ denotes the base coordinate $y$ of the main text and $D(E,A)=\mathcal P_E(A)$ uses the original translation and dilation coordinates. The modulus constructed here may differ from the first one.
### A uniform finite estimate

Normalize to $1\le|t|\le2$. Let $U$ contain nonzero numbers arbitrarily close to zero. Let $N(K,s)$ count the half-open squares of the standard dyadic grid of side $s$ meeting $K$.

**Lemma.** Given $0<p<1/4$ and $k\ge2$, one can take arbitrarily large $n$, choose a power of two $L$, choose $n$ distinct probes $u_i\in U$ with $|u_i|\le1/(kL)$, and take arbitrarily small dyadic $R>0$. Put $r=R/L$. There is a compact $E_0\subset[0,1]$ of measure greater than $1-4p$ with this property.

Let $K\subset[0,1]\times\{1\le|t|\le2\}$ have all $x+t u_i\in E_0$ and
$$
 N(K,s)\le k/s\qquad (R\le s\le1,\ s\ \text{dyadic}).
$$
Then there is **no** Borel probability supported on $K$ giving mass at most $n^4 r$ to every strip $x+t u_i\in J$ with $J$ an interval of length $10r$.

**Proof.** Possible lists of occupied $R$-squares number at most $\exp(C k/R)$ with an absolute constant $C$. The initial unit squares are drawn from a fixed finite set. Each occupied square at a coarser level specifies a subset of four children. The total number of occupied squares over the levels is at most $2k/R$. Encoding in breadth-first order gives the bound.

Choose $n$ so large that $pn/2>2\log(4e k n^6)+2$. Choose $L>10(C+1)n^6k$ a power of two and choose the probes as stated. Take $R<1/2$ sufficiently small that $r$ is less than one hundredth the minimum probe separation and $1/(n^6r)>4$.

Mark each grid interval of length $r$ meeting $[-2,3]$ independently with probability $p/2$. Delete the marked intervals expanded by $2r$ in both directions, intersecting with $[0,1]$. The expected measure is at most $3p$.

For a given list, split each occupied $R$-square into $L$ vertical strips of width $r$. There are at most $k/r$ candidates. Each candidate has $n$ addresses given by the length-$r$ intervals containing $x_0+t_0 u_i$ at its lower left corner $(x_0,t_0)$. These are distinct since $|t_0|\ge1-R$. Every actual observation is within $r+R/(kL)\le2r$ of its address point. Every candidate meeting a surviving $K$ therefore has all addresses unmarked.

If a probability as in the lemma existed, we could greedily select
$$
 m=\lfloor 1/(2n^6r)\rfloor
$$
surviving candidates with pairwise disjoint address lists. After selecting a candidate exclude all candidates sharing any address with it. Each of its $n$ addresses can occur in any of the $n$ positions, and actual points in such a candidate satisfy the corresponding strip condition with interval length at most $5r$. Each step excludes mass at most $n^6r$.

For a fixed selection with disjoint addresses the probability of survival is at most $\exp(-pnm/2)$. The probability of any such selection in any admissible list is at most
$$
 \exp(C k/R)\left(\frac{e k}{r m}\right)^m \exp(-pnm/2).
$$
Because $m\ge1/(4n^6r)$, the stated choices make this less than $1/4$ for small $R$. The probability that the deletion costs at least $4p$ is at most $3/4$. Choose an outcome avoiding both events and take a compact subset of the remainder of measure greater than $1-4p$. $\square$

### Graphs

At stages $k=2,3,\ldots$ schedule integers $j$ so every integer occurs infinitely often. Use the lemma with $U=2^j(A-b)$ and positive budgets satisfying $\sum_k4p_k<\eta/2$. Require $n_k\ge k$ and scales $R_k$ with $R_{k+1}\le R_k/4$. Intersect the compact sets obtained. Define a modulus by
$$
 \omega(s)=s+\sum_{\ell=2}^\infty
 (\sqrt\ell-\sqrt{\ell-1})\min(s,R_\ell).
$$
The sum converges uniformly, is concave and increasing, and $\omega(s)/s\to\infty$ at zero. For $R_k\le s\le1$ one has $\omega(s)\le(\sqrt k+1)s$ by geometric decay.

Suppose the claimed graph conclusion fails on a set of $x$ of positive measure $\alpha$ in one band $2^j\le |f(x)|\le2^{j+1}$. Put $g=2^{-j}f$ and let $K$ be the graph of $g$ over those $x$. This is compact by the closed point conditions. At every sufficiently large stage scheduled for $j$, its occupied count at $s\ge R_k$ is bounded by
$$
 (1/s+1)(2+C_g(\sqrt k+1))\le k/s
$$
for dyadic $s\le1$, by bounding vertical oscillation in each width-$s$ column. All probe observations belong to the chosen compact set at that stage.

Push normalized Lebesgue measure on that domain to the graph. In a strip of the lemma, write $d$ for the distance of any two domain points in the strip. Then
$$
 d\le 10r+|u_i| C_g\omega(d).
$$
If $d\ge R_k$ this gives $d\le20r$ for large $k$. Otherwise the last term is at most $C_g(\sqrt k+1)R_k/(kL)\le r$. The strip mass is thus at most $20r/\alpha\le n_k^4r$, contradicting the lemma.

### A direct proof of nullity for scales

Here is a direct argument to spend the other half of the budget on exceptional scales. For one normalized band choose $n$ distinct probes and set $Q=n^4$. Take a random frequency $\lambda$ uniform on $[0,H]$. Uniformly for $1\le|t|\le2$, the chance that any pair of phases $\lambda t u_i$ modulo one is within $2/Q$ is $O(n^2/Q)$ for sufficiently large $H$. This follows by counting periods for each nonzero difference. Independently mark each of the $Q$ equal half-open circle arcs with probability $p$ and delete from $[0,1]$ points with $\lambda x$ modulo one in a marked arc. At a separated $t$, the $n$ arc indices of $y+\lambda t u_i$ change only at at most $nQ$ breakpoints as $y$ moves on the circle. At every position the indices are distinct. The probability of any surviving position is at most $2nQ(1-p)^n$ by testing breakpoints and complementary intervals.

The expected deletion is $p$ and the expected measure of scales admitting a surviving copy is $o(1)$ as $n\to\infty$ with $p$ fixed, by integration of the finite tests. One can therefore make the sum of these costs smaller than $3p$ and take a compact subset of the remainder with loss less than another $p$. Run this on every dyadic band infinitely often with summable budgets totaling less than $\eta/2$, using probes in $2^j(A-b)$ as before. The intersection with the previous compact set gives $E$. Its exceptional scales are null.

The curve argument in the main text completes this second proof of Theorem 1.
