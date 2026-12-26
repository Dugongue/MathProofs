# Mixed differences and growing translate covers in the Erdős similarity problem

Let $a_1,a_2,\ldots$ be **any distinct real numbers**. Write $C_n(t,E)$ for the least number of translates of $E$ needed to cover $\{ta_1,\ldots,ta_n\}$. All logarithms are natural, and statements using iterated logarithms concern sufficiently large indices.

**Theorem.** Let $X=(X_1,\ldots,X_d)$ have independent coordinates on standard probability spaces, $d\ge1$. Fix a measurable real function $F$ of these coordinates. For two independent copies of each coordinate put
$$
 \Delta F=\sum_{\omega\in\{0,1\}^d}(-1)^{|\omega|}F(X^\omega),
 \qquad X^\omega=(X_1^{\omega_1},\ldots,X_d^{\omega_d}).
$$
Suppose $\Pr(\Delta F=0)=0$. For every $\eta>0$ some compact $E\subset[0,1]$ of measure greater than $1-\eta$ satisfies
$$
 \liminf_{n\to\infty}\frac{C_n(T(X),E)\log\log\log n}{\log n}
 \ \ge\ 2^{-d-1}\quad\text{almost surely},
 \qquad T(X)=F(X)+\sum_{j=1}^d g_j(X_{\widehat j}).
$$
Here the $g_j$ are arbitrary measurable real functions omitting the indicated coordinate. The same $E$ works for every such choice and for any prescribed countable list of input data. The exceptional null set may depend on the functions. At each sufficiently large $n$ the probability bounds below are uniform even if the functions change with $n$.

* For $d=1$ this gives an eventual lower bound with limiting constant $1/4$ for every translate of any prescribed atomless probability law, including singular ones. The conclusion applies even to sequences shrinking faster than any specified rate.
* For $d=2$ one may take $T=XY+g(X)+h(Y)$ for independent atomless real $X,Y$. Indeed the mixed difference is $(X^0-X^1)(Y^0-Y^1)$. More generally use the product of $d$ independent atomless real variables. The perturbations need not be continuous, bounded or prescribed in advance.

Compare [Yi Yu's selected-prefix result](https://aixiv.online/abs/2612.00808) for arbitrary sublogarithmic budgets and [exceptional parameters](https://arxiv.org/abs/2611.15734). Here we use a particular growing budget to control **all** sufficiently long prefixes, with mixed perturbations. The argument combines the cancellation of lower interactions in [mixed similarity](../MixedSimilarity/README.md) with the Fourier averaging principle in [translated menus](../CriticalSimilarity/TranslatedMenus.md). This informal proof does not rule out individual exceptional slopes.

## One open set for many translates

For $0<p<1/4$ and an integer $k$ we want an open subset $U$ of the circle of length less than $p$ such that every intersection of $k$ translates of $U$ contains an arc of radius $\delta$. Fix any $\epsilon>0$. In the range used below, $p\to0$, $k\to\infty$, we can take
$$
 m=\lceil(10/p)^{(1+\epsilon)k}\rceil,\qquad \delta=1/(2m).
$$
Indeed mark residues modulo $m$ independently with probability $p/10$. For a given tuple of $k$ residues, there are at least $m/k^2$ disjoint translates of its underlying set by greedy selection, since each selected translate blocks at most $k^2$ shifts. The probability some tuple has no fully marked translate is bounded by
$$
 m^k\exp(-(m/k^2)(p/10)^k)=o(1).
$$
The expected number of marks is $mp/10$, so some successful marking has fewer than $mp/4$ marks. Take open arcs of radius $2/m$ around the marked grid points. Rounding any $k$ shifts to the nearest grid points gives the asserted common arc, with room to spare.

## The box estimate

Write $e(t)=\exp(2\pi it)$ and $q=2^d$. For $|b|\le1$ on the product and $|u_j|\le1$ omitting coordinate $j$,
$$
 \left|\mathbb E b(X)\prod_j u_j(X_{\widehat j})\right|^q
 \le\mathbb E\prod_{\omega}\mathcal C^{|\omega|} b(X^\omega)
$$
where $\mathcal C$ denotes conjugation. To see this, average first in coordinate one, drop its outside factor by Cauchy–Schwarz in the other coordinates and expand the square with two independent first coordinates. Repeat for each next coordinate, with all previously doubled variables among the outside variables. This also shows the final expression is real and nonnegative.

Fix $n,k,p$ and the preceding arc. For a real frequency $L>1/p$ discard $z\in[0,1]$ if $Lz\bmod1\in U$. The cost is at most $p+1/L<2p$, and the remainder $E_L$ is compact. If $C_n(T(X),E_L)\le k$, there is an arc of radius $\delta$ avoided by all $L a_i T(X)$ modulo one. Indeed a cover by shifts $b_j+E_L$ implies avoidance of the intersection of $Lb_j+U$. Let $B$ be the event of such a missed open arc. Choose its center $c(X)$ measurably on $B$, for instance by sorting the finite phases and taking the midpoint of a largest circular gap with fixed tie breaking.

The tent $\psi(t)=\max(1-\|t\|/\delta,0)$, with circular distance $\|t\|$, has nonnegative Fourier coefficients of sum one and constant term $\delta$ by self-convolution of an interval. For every $i$,
$$
 0=\mathbb E\,\mathbf1_B\psi(L a_i T(X)-c(X)).
$$
Expand, average in $i$, then use the triangle inequality and the power mean inequality with weights $\widehat\psi(l)$. Applying the box estimate separately at each $i,l\ne0$ removes the factors involving $g_j$. The doubled indicator and center phases have modulus at most one and are independent of $i$, so
$$
 (\delta\Pr(B))^q
 \le\sum_{l\ne0}\widehat\psi(l)\,
 \mathbb E\left|\frac1n\sum_{i=1}^n e(lL a_i\Delta F)\right|.
 \tag{1}
$$
Explicitly the function doubled here is $\mathbf1_B e(lL a_i F-lc)$, so its product over corners contains exactly the displayed oscillatory factor times the common multiplier. This is why the center of the missed arc may be chosen using the entire tuple.

Average the right side over $L$ uniform on $[R,2R]$. For each fixed nonzero $l$ the mean square of the inner exponential average, also averaged in $X^\omega$, tends to $1/n$. Every off-diagonal frequency $l(a_i-a_j)\Delta F$ is nonzero almost surely, so this follows by direct integration and bounded convergence. Cauchy–Schwarz and summability of the Fourier weights give a choice of $L$ with right side at most $2/\sqrt n$, independently of every lower interaction. Thus
$$
 \Pr(C_n(T(X),E_L)\le k)\le 2^{1/q}\delta^{-1}n^{-1/(2q)} .
$$
Cover events are measurable since finitely many assignments of the points to translates suffice, and feasibility for any fixed assignment is closed by compactness after dropping empty classes.

## All prefix lengths

Fix $0<c<1/(2q)$. Choose $R>1$ close to one and $\epsilon>0$ small with $cR(1+\epsilon)^2<1/(2q)$. Use
$$
 n_j=\lfloor\exp(R^j)\rfloor,\qquad p_j=c_0 j^{-1-\epsilon},\qquad
 k_j=\left\lceil c\,\frac{\log n_{j+1}}{\log\log\log n_j}\right\rceil
$$
for large $j$, taking $c_0$ small for the total budget. Then $\log\log\log n_j=\log j+O(1)$ and
$$
 \log(1/\delta_j)\le (cR(1+\epsilon)^2+o(1))\log n_j .
$$
Consequently the failure probabilities for $(n_j,k_j)$ are summable, uniformly over the perturbations. Intersect the compact remainders. Shrinking the set cannot reduce its covering numbers. Borel–Cantelli gives $C_{n_j}>k_j$ eventually almost surely for each choice of perturbations. Monotonicity in prefix length gives the required lower bound with constant $c$ between successive $n_j$. The same endpoint estimate bounds the probability of failure at any fixed intermediate $n$, uniformly over its perturbations. Finally take countably many $c$ increasing to $1/(2q)$ and countably many data sets, splitting the deletion budget. $\square$
