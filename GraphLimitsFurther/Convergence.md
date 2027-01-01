# Convergence of graph normalization and the role of flatness at zero

Let $G$ be a finite simple graph with $n$ vertices, let $C=I+A$ for its adjacency matrix $A$, and iterate

$$
y_i=F_i(x)=h\left(\frac{x_i}{(Cx)_i}\right).
$$

A nonnegative vector is normalizable if all entries of $Cx$ are positive. We consider continuous activations in [Guigues, Definition 2.3](https://arxiv.org/abs/2012.07764). The map $h$ takes $[0,1]$ into itself, fixes both endpoints and is either strictly convex throughout or strictly convex on the lower half and strictly concave on the upper half with $h(1/2)=1/2$.

[Guigues, Conjecture 1.1](https://arxiv.org/abs/2012.07764) asks for convergence. The first remark on page 4 of [*Distinct weights do not force iterative graph normalization to reach a maximal independent set*](https://hexagonmath.org/pdf/2612.09013v1) (Yufeng Liu, responsible person) asks whether the exceptional positive, pairwise distinct starts always have measure zero. A start is exceptional if it fails to converge to the indicator of a maximal independent set.

**Theorem 1.** If $h$ is definable in an o-minimal expansion of the real field, every normalizable start converges as a vector. This includes semialgebraic activations, activations real analytic on a neighborhood of the closed interval, and all real powers $h(t)=t^a$ with $a>1$. For the standard examples of o-minimal structures see [Kurdyka, Section 1](https://doi.org/10.5802/aif.1638).

**Theorem 2.** Under the hypotheses of Theorem 1, assume also that for some $a\ge 1$ and $c_1,c_2>0$,

$$
c_1 t^a\le h(t)\le c_2 t^a
\quad\text{for all sufficiently small }t>0.
\tag{1}
$$

Then every strictly positive start converges to a normalizable fixed point. If in addition $h$ is $C^1$ and strictly convex throughout, the exceptional set is empty on disjoint unions of cliques and has Hausdorff dimension exactly $n-1$ on every other graph.

**Theorem 3.** There is a definable, smooth, strictly convex activation for which a nonempty open set of positive pairwise distinct starts on the three-vertex path converges to a non-normalizable vector. In particular the measure-zero assertion fails even for strictly convex activations.

The proofs distinguish convergence in the closed cube from convergence to a fixed point of the original map. They leave open vector convergence for arbitrary continuous activations outside the definability hypothesis.

## A scalar energy increment

An activation as above is strictly increasing. On the convex part this follows from the minimum at zero and strict convexity, and on the concave part from the maximum at one and strict concavity. Write

$$
g=h^{-1},\qquad f(u)=\frac{1}{g(u)},\qquad
P(v)=\int_0^v u f(u)\,du.
$$

Here $f$ is strictly decreasing on $(0,1]$. Near zero $h(t)\le t$, so $u f(u)\le 1$ there and $P$ is bounded. For positive $x,y$ in the unit interval define

$$
B(x,y)=P(y)-P(x)-\frac{y^2-x^2}{2}f(y)
=\int_x^y u\big(f(u)-f(y)\big)\,du.
$$

It is positive whenever $x\ne y$. We need a bound that still works when some weights approach zero.

**Lemma.** Fix $0<q<1$ and $M>0$. For $0<x,y\le q$ with $x f(y)\le M$ there is a constant $c>0$ depending only on $h,q,M$ such that

$$
B(x,y)\ge c x^3 \big(f(x)-f(y)\big)^2.
\tag{2}
$$

**Proof.** On $(0,q]$ the function $f$ is locally absolutely continuous and satisfies $|f'(u)|\le K/u^2$ almost everywhere. Indeed, on the initial concave part of $g$, we have $g'(u)\le g(u)/u$ where differentiable and $g(u)\ge u$. In the two-piece case $g$ is convex on $[1/2,1]$, so its derivative is bounded on $[1/2,q]$ when that interval occurs. These convexity statements also give the required local absolute continuity, including across the join.

Put $\Delta=|f(x)-f(y)|$. Since $u f(u)$ is bounded, $x\Delta$ is bounded by a constant depending only on the stated data. Choose $\eta>0$ small enough that $\ell=\eta x^2\Delta\le x/2$ and $4K\eta\le 1/2$. When $\Delta>0$, along the segment from $x$ towards $y$ the first length $\ell$ fits inside the segment. Otherwise the derivative bound would give $\Delta\le 4K\ell/x^2\le\Delta/2$. Throughout that initial length we have $u\ge x/2$ and $|f(u)-f(y)|\ge\Delta/2$. This gives (2), with the case $\Delta=0$ immediate.

## Convergence

We may restrict to the induced subgraph on the positive coordinates of the initial vector. Zeros stay zero and positives stay positive, so normalizability persists at every finite step. After one step the weights belong to $(0,1]$ on this subgraph. Write them as $x^j$.

### Vertices that approach one

Every vertex $i$ with $\limsup_j x_i^j=1$ tends to one and all its neighbors tend to zero at least geometrically. Indeed, along a subsequence with $x_i^{j+1}\to1$ we have $x_k^j/x_i^j\to0$ for every neighbor $k$, so $x_k^{j+1}\to0$ too. Strict convexity near zero gives $h(t)\le\rho t$ for $0\le t\le t_0$ with some $\rho<1$. Choose $\rho<d<1$. When $x_i\ge d$ and all its neighbors are at most $\varepsilon$, their next weights are at most $\rho/d$ times their current weights if $\varepsilon/d\le t_0$. Taking $\varepsilon$ smaller if needed gives $h(d/(d+n\varepsilon))\ge d$, preserving the region. The vanishing neighbors then force $x_i^j\to1$. This is the local trapping argument of [Lemma 3 in the Hexagon note](https://hexagonmath.org/pdf/2612.09013v1).

Remove these vertices and their neighbors from consideration. If the remaining set $R$ is empty we are done. On $R$ all weights eventually lie in $(0,q]$ for some $q<1$. With $C_R$ the principal restriction, write $x=x^j_R$ and $y=x^{j+1}_R$. The discarded vertices adjacent to $R$ have geometrically small weights. Thus

$$
(C_R x)_i+e_i^j=x_i f(y_i),\qquad
0\le e_i^j\le K\theta^j,\qquad 0<\theta<1.
\tag{3}
$$

Constants denoted by $K$ may increase. In particular $x_i f(y_i)\le n$.

### The energy and its gradient

Set

$$
E(x)=\sum_{i\in R}P(x_i)-\tfrac12 x^\mathsf{T} C_R x,\qquad
\mathcal E(z)=E\big((z_i^2)_{i\in R}\big).
$$

For $\delta=y-x$, the inequality $2\delta_i\delta_k\le (x_k/x_i)\delta_i^2+(x_i/x_k)\delta_k^2$ gives

$$
\delta^\mathsf{T} C_R\delta\le
\sum_i\frac{(C_Rx)_i}{x_i}\delta_i^2.
$$

Consequently

$$
\begin{aligned}
E(y)-E(x)
&\ge\sum_i\left(P(y_i)-P(x_i)-
\frac{(C_Rx)_i}{2x_i}(y_i^2-x_i^2)\right)\\
&=\sum_i\left(B(x_i,y_i)+
e_i^j\frac{y_i^2-x_i^2}{2x_i}\right)
\ge B_j-K\theta^j,
\end{aligned}
$$

where $B_j=\sum_i B(x_i,y_i)$. In the last step use $(y_i^2-x_i^2)/(2x_i)\ge-x_i/2$. On the other hand, at $z_i=\sqrt{x_i}$,

$$
\partial_i\mathcal E(z)
=2\sqrt{x_i}\left(x_i(f(x_i)-f(y_i))+e_i^j\right).
$$

Equations (2) and (3) give $\|\nabla\mathcal E(z)\|^2\le K(B_j+\theta^j)$. The square-root coordinates supply precisely the third power of $x_i$ in (2).

Introduce one scalar to absorb the decaying error. Let $s_j=\theta^{j/2}$ and $H(z,s)=\mathcal E(z)-L s^2$ with $L$ so large that $L(1-\theta)\ge K+1$ in the energy bound. At $Z_j=(\sqrt{x^j_R},s_j)$, for all sufficiently large $j$,

$$
D_j=H(Z_{j+1})-H(Z_j)\ge B_j+\theta^j,\qquad
\|\nabla H(Z_j)\|\le K\sqrt{D_j}.
\tag{4}
$$

In particular $H(Z_j)$ increases to a finite $H_*$.

### Summation and coordinate limits

Definability enters only here. We allow real parameters. By the [antiderivative corollary in Speissegger's Pfaffian closure theorem](https://arxiv.org/abs/math/9710220), $P$ on $(0,1)$ is definable in an o-minimal extension. The integral from zero differs from a primitive with interior basepoint by a constant. The same extension therefore defines $H$.

Use [Kurdyka's gradient inequality, Theorem 1](https://doi.org/10.5802/aif.1638) on the bounded open set where $0<z_i<1$, $0<s<1$ and $H_*-H>0$. Applied to $H_*-H$, it yields, for small positive gaps $t=H_*-H$, an increasing function $\varphi$ with

$$
\varphi'(t)\|\nabla H\|\ge 1.
$$

We may take $\varphi$ concave with a finite limit at zero. Indeed the positive increasing definable function in that theorem has a finite lower limit and its derivative is eventually monotone by o-minimality. If the derivative is nondecreasing near zero, replace it by a constant upper bound and use a linear function. Rescale to obtain the displayed inequality.

With $t_j=H_*-H(Z_j)$, concavity and (4) give

$$
\varphi(t_j)-\varphi(t_{j+1})
\ge \varphi'(t_j)D_j\ge K^{-1}\sqrt{D_j}.
$$

Hence $\sum_j\sqrt{B_j}<\infty$. This already forces convergence coordinate by coordinate. For any $0<\varepsilon<q$, truncate $f$ to $f_\varepsilon(u)=f(\max(u,\varepsilon))$. When $x_i\ge\varepsilon/2$, (2) bounds $|f_\varepsilon(y_i)-f_\varepsilon(x_i)|$ by a constant times $\sqrt{B_j}$. When $x_i<\varepsilon/2$ the difference vanishes unless $y_i>\varepsilon$. That crossing costs at least

$$
\int_{\varepsilon/2}^{3\varepsilon/4}u(f(u)-f(\varepsilon))\,du>0
$$

in $B_j$ and can occur only finitely often. Thus every truncated sequence has finite variation. If a coordinate had two different subsequential limits, taking $\varepsilon$ below the larger one would separate them under the truncated function, a contradiction. This proves Theorem 1. The argument only requires definability of each restriction of $h$ to $[0,r]$ with $r<1$. Indeed in the energy argument one can restrict $z_i^2$ to a fixed interval $(0,q')$ with $q<q'<1$ and use only $h$ up to $g(q')$.

## Normalizability under a power bound

Now start with all coordinates positive and assume (1). Let $S$ be the support of the limit. Vertices outside $S$ adjacent to it form a set $T$. Suppose $U=V\setminus(S\cup T)$ is nonempty. For $i\in U$ we have $(Cx^j)_i\to0$ and $x_i^j/(Cx^j)_i\to0$ because $x_i^{j+1}\to0$. If $a=1$, the lower bound in (1) would give $x_i^{j+1}\ge 2x_i^j$ eventually, impossible.

Suppose $a>1$. At every vertex $k\in T$ the denominator stays bounded below, so $x_k^{j+1}\le K(x_k^j)^a$ eventually. Applying this to $K^{1/(a-1)}x_k^j$ once it falls below one gives $x_k^j\le\exp(-c a^j)$ for some common $c>0$ and all sufficiently large $j$. If $T$ is empty take any $c>0$.

Write $M_j=\max_{i\in U}x_i^j$. At a maximizing vertex the denominator is at most $n\max(M_j,\exp(-c a^j))$. Since $M_{j+1}\to0$, the normalized share there tends to zero, so eventually $M_j<\exp(-c a^j)$. The lower bound in (1) now gives

$$
M_{j+1}\ge c_1\left(\frac{M_j}{n\exp(-c a^j)}\right)^a,\qquad
\frac{-\log M_{j+1}}{a^{j+1}}
\le\frac{-\log M_j}{a^j}-c+\frac{a\log n-\log c_1}{a^{j+1}}.
$$

The last inequality contradicts nonnegativity after iteration. Hence $U$ is empty. The limit is normalizable and continuity makes it a fixed point. Positivity of the start matters here. On a path of three vertices with the last weight initially zero and the first larger than the second, the first two vertices compete on a single edge and the limit is $(1,0,0)$.

## The exceptional set under strict convexity

Assume the additional hypotheses of Theorem 2. We first work on a connected graph with at least two vertices. A normalizable fixed point $p$ whose support $S$ is independent is the indicator of a maximal independent set. Indeed each supported vertex then has normalized share one and the support dominates the graph.

### An expanding direction at every other limit

Suppose $i,k\in S$ are adjacent. Put $u_j=p_j/(Cp)_j$ and $e_j=h'(u_j)u_j/p_j$ for $j\in S$. Strict convexity gives $e_j>1$ by comparison with the secant from zero. The Jacobian of $F$ at $p$ has a diagonal block on $S$ given by

$$
J_S=\operatorname{diag}(e_j)-T C_S,\qquad T=\operatorname{diag}(e_j u_j).
$$

Each zero coordinate has only its own column possibly nonzero in its row. Thus all eigenvalues of $J_S$ occur in the full Jacobian. Conjugation by $T^{1/2}$ gives the symmetric matrix $\operatorname{diag}(e_j)-T^{1/2}C_S T^{1/2}$. Test its Rayleigh quotient on $T^{-1/2}(\mathbf e_i-\mathbf e_k)$ with $\mathbf e_i,\mathbf e_k$ the coordinate vectors. The second term contributes zero since both diagonal entries and the two mutual entries of $C_S$ equal one. The quotient is greater than one.

### Removing common scaling

On the simplex $\sum_i x_i=1$ use the map $Q(x)=F(x)/\sum_i F_i(x)$. Its iterates are the normalized iterates of $F$, by scale invariance. At the fixed point $\widehat p=p/\sum_i p_i$, the tangent derivative is the action of $DF(p)$ modulo the line spanned by $p$. Indeed its formula on vectors of sum zero is $(I-\widehat p\mathbf 1^\mathsf{T})DF(p)$, and $DF(p)p=0$. In particular the eigenvalue greater than one persists. These derivatives are available even at the boundary by extending $h$ linearly past its endpoints, since all denominators at $p$ are positive.

On the open simplex $Q$ is a local $C^1$ diffeomorphism. To see injectivity of the tangent derivative let $x$ be an interior point, $v$ a tangent vector and $w_i=v_i/x_i$. Set $u_i=x_i/(Cx)_i$. Then

$$
DF(x)v=\operatorname{diag}(u_i h'(u_i))(I-P)w,\qquad
P_{ij}=\frac{C_{ij}x_j}{(Cx)_i}.
$$

The diagonal entries of the first factor are positive. The matrix $P$ is row stochastic and its positive entries follow the closed neighborhoods. If $DQ(x)v=0$, then $DF(x)v$ is a multiple of $F(x)$. A nonzero multiple would make $(I-P)w$ strictly of one sign, impossible at the maximum and minimum of $w$. A zero multiple forces $w$ constant by propagating a maximum along edges. Then tangency forces $v=0$.

### A local dimension bound

For clarity, consider any $C^1$ map near a fixed point in dimension $m$ whose derivative has an eigenvalue of modulus greater than one. Split into the real generalized eigenspaces $E_u$ for moduli greater than one and $E_c$ for the rest. Choose norms giving minimum expansion $\lambda>1$ on $E_u$ and operator norm at most $\mu<\lambda$ on $E_c$. This follows by rescaling Jordan chains, applying the norm bound to the inverse on $E_u$. Use the maximum of these two norms on the direct sum.

In a sufficiently small convex ball, the difference between any two images differs from the linearized difference by at most $\delta$ times the distance between the points, where $\lambda-\delta>\max(1,\mu+\delta)$. This follows by integrating the derivative on the segment. If a nonzero difference has unstable component at least as large in norm as its other component, the same holds after one step and its norm grows by a factor at least $\lambda-\delta$. Thus no two distinct points whose orbits remain forever in that ball can have such a difference. Those points lie on a Lipschitz graph over a subset of $E_c$, of Hausdorff dimension at most $m-1$.

Apply this argument in the affine hull of the simplex to $Q$ at every fixed point $\widehat p$ obtained from a nonindependent support. The open balls admit a countable subcover of these points by second countability. Each orbit converging to such a point stays in one of the selected balls after a finite time. The inverse images of the trapped sets under any finite iterate on the open simplex have dimension at most $n-2$, since local $C^1$ inverse charts are locally Lipschitz and countably many suffice. Taking the countable union and restoring the one positive scale parameter gives dimension at most $n-1$ in the positive orthant. More precisely these sets are covered by countably many Lipschitz images of subsets of Euclidean spaces of dimension at most $n-1$.

A singleton component reaches one immediately. For a disconnected graph, the iteration acts independently on components. An exceptional orbit fails on at least one component. Taking the product of that component's Lipschitz covers with the unconstrained coordinates on the other components gives the same upper bound $n-1$.

### Sharpness

In a clique the unique largest coordinate wins. In fact the ratio of any rival to the winner decreases strictly since $h(t)/t$ increases strictly on $(0,1]$. The normalized share of the winner is the reciprocal of one plus the sum of these ratios. Taking limits in the ratio update excludes any positive limiting rival ratio by the same strict inequality. This proves the claim for unions of cliques.

For every other graph the matching lower bound follows from the projection argument in the [first remark on page 4 of the Hexagon note](https://hexagonmath.org/pdf/2612.09013v1). We include the argument. Choose an induced path with center $b$ and endpoints $a,c$, and extend the endpoints to a maximal independent set $I$. Begin at the auxiliary vector with ones on $I\cup\{b\}$ and zeros elsewhere. All finite iterates are normalizable. The vertices of $I$ not adjacent to $b$ stay at one and those adjacent to $b$ have a common weight $v$. Write $w$ for the weight at $b$ and $k\ge2$ for the number of these neighbors. Starting with $w/v=1$, the ratio updates by

$$
r\longmapsto\frac{h(r/(r+k))}{h(1/(1+r))}.
$$

For $0<r\le1$ this is less than $r(1+r)/(r+k)\le 2r/3$. Thus the weight at $a$ tends to one and all its neighbors tend to zero. A finite iterate enters the strict trapping region above.

By continuity there is a nonempty open set of positive weights off $b$ such that, with $b$ assigned a fixed weight slightly above one, it is strictly largest and $a$ still enters the trapping region. Shrink the open set to make the other weights pairwise distinct. Keeping them fixed, increase the initial weight at $b$ without bound. For sufficiently large values $b$ itself enters its trapping region at the first step. If every point of this parameter interval converged to a maximal independent set, the interval would be covered by two disjoint nonempty relatively open sets. One consists of starts eventually entering the strict trap for $b$, the other of starts eventually entering such a trap for a neighbor of $b$. Disjointness follows from the incompatible limits and coverage from maximality. This contradicts connectedness. Hence projection of the exceptional set off $b$ contains an open set in $n-1$ dimensions, proving sharpness and completing Theorem 2.

## A smooth activation with a non-normalizable limit

Take $h(0)=0$ and $h(t)=\exp(2-2/t)$ for $t>0$. This function is smooth at zero with all derivatives zero there, and $h''(t)=4(1-t)h(t)/t^4>0$ for $0<t<1$. It is definable in the real exponential field.

On a three-vertex path write the successive weights as $x,y,z$. Their updates are

$$
x'=\exp(-2y/x),\qquad y'=\exp(-2(x+z)/y),\qquad z'=\exp(-2y/z).
$$

The open region $1/2<x<1$, $0<y<1/10$, $0<z<y^3$ is forward invariant. Indeed $x'>\exp(-4y)>1/2$ and $y'<\exp(-1/y)<y/2$, the last inequality following from $\exp(1/y)>1/(2y^2)$. Also

$$
z'<\exp(-2/y^2)<\exp(-12/y)<(y')^3,
$$

since $x+z<2$. Thus $y,z\to0$ and $x\to1$. The limiting vector $(1,0,0)$ has zero closed-neighborhood sum at the last vertex. Every point of the displayed region has positive pairwise distinct coordinates. This proves Theorem 3.

## Bipartite graphs without a definability assumption

**Theorem 4.** Let $G$ be bipartite and $h$ continuous and strictly convex on $[0,1]$, with the same endpoint values. Outside a set of Hausdorff dimension at most $n-1$, all positive starts converge to binary vectors. Under (1) these limits are maximal independent set indicators. In particular, under (1) the exceptional set has dimension exactly $n-1$ unless every component is complete, in which case it is empty.

First, every positive orbit is asymptotically regular, meaning $x^{j+1}-x^j\to0$. The energy calculation with $R=V$ and zero errors gives $\sum_{j,i}B(x_i^j,x_i^{j+1})<\infty$. A step crossing any fixed interval $[a,b]\subset(0,1)$ costs at least

$$
\min\left(
\int_a^b u(f(u)-f(b))\,du,\ 
\int_a^b u(f(a)-f(u))\,du
\right)>0
$$

in that coordinate. Any subsequence of steps bounded away from zero would have a further subsequence crossing one such interval. Consequently, if $x^{j_k}\to p$, then $x^{j_k+l}\to p$ for every fixed integer $l\ge0$. At each positive coordinate of $p$ the update is continuous and fixes that coordinate.

Write the bipartition as $X,Y$, with all edges oriented from $X$ to $Y$. We may assume there is an edge. For two positive starts $x,\widetilde x$ define their gap to be

$$
s=\min_{ij\in E,\ i\in X,\ j\in Y}
\log\left(\frac{\widetilde x_i/x_i}{\widetilde x_j/x_j}\right).
$$

For $s>0$ put

$$
L_s(u)=\frac{\exp(s)u}{1+(\exp(s)-1)u}.
$$

Write $u_i=x_i/(Cx)_i$ and use tildes for the other start. At every $i\in X$, each neighbor's multiplier $\widetilde x_j/x_j$ is at most $\exp(-s)\widetilde x_i/x_i$, hence $\widetilde u_i\ge L_s(u_i)$. At every $j\in Y$ we likewise have $\widetilde u_j\le L_{-s}(u_j)$. For an edge $ij$, the unperturbed shares $u=u_i$ and $v=u_j$ satisfy $u+v\le1$, by retaining just the two endpoints in each denominator. Since $h(t)/t$ is strictly increasing,

$$
\frac{h(L_s(u))/h(u)}{h(L_{-s}(v))/h(v)}
>
\frac{L_s(u)/u}{L_{-s}(v)/v}
=
\exp(s)\frac{v+(1-v)\exp(s)}{1+(\exp(s)-1)u}
\ge \exp(s).
\tag{5}
$$

Thus a positive gap persists and increases at every step. In particular from the first step onward the tilded orbit dominates the original orbit on $X$ and is dominated by it on $Y$.

We claim that if $p$ is a cluster point of the original orbit with $p_i,p_j>0$ on an edge $ij$, $i\in X$, then $\widetilde x_i^k\to1$ for **every** start with positive gap. Here and below superscripts denote the time of the orbit. To prove this, take $x^{j_k}\to p$ and pass to a diagonal subsequence on which $\widetilde x^{j_k+l}\to q^l$ for every integer $l\ge0$. We have $q^l\ge p$ on $X$ and $q^l\le p$ on $Y$. Work in the connected component $W$ of $i$ in the subgraph induced by the positive entries of $p$. Each vertex in $W$ has a neighbor there. Write $u_a=p_a/(Cp)_a$ on $W$, so $0<u_a<1$ and $h(u_a)=p_a$.

Let $\Psi(t)$ be the minimum over the oriented edges $ab$ of $W$ of the logarithm of the leftmost ratio in (5) at $u=u_a$, $v=u_b$, $s=t$. This is a continuous function with $\Psi(t)>t$ for $t>0$. Set $t_0=s$ and $t_{l+1}=\Psi(t_l)$. Then $t_l\to\infty$. We show by induction that

$$
\frac{q_b^l}{p_b}\le\exp(-t_l)\frac{q_a^l}{p_a}
\qquad (ab\text{ an oriented edge in }W).
$$

This holds initially by the gap bound along the subsequence. For $a\in W\cap X$, neighbors outside $W$ have vanishing entries in $p$ and also in $q^l$ by domination on $Y$. For $b\in W\cap Y$, additional neighbors outside $W$ can only decrease its normalized share. All relevant denominators at $q^l$ are positive because the $X$ entries on $W$ are positive. Thus the same comparison of neighbor sums gives

$$
q_a^{l+1}\ge h(L_{t_l}(u_a)),\qquad
q_b^{l+1}\le h(L_{-t_l}(u_b)).
$$

This proves the induction by the definition of $\Psi$, even if $q_b^l=0$. In particular $q_i^{l+1}\to1$ as $l\to\infty$. Each such value is a subsequential limit of the tilded orbit at $i$. The trapping argument for vertices with limsup one proves the claim.

For each $i\in X$, let $A_i$ be the set of positive starts with a cluster point positive on $i$ and on some neighbor of $i$. No two starts in $A_i$ can have positive gap in either order. Indeed the claim would force one orbit to tend to one at $i$ and to zero at all its neighbors. In log coordinates put $v_a=1$ on $X$ and $v_a=-1$ on $Y$. Decompose the difference of two log starts in $A_i$ as $w+\lambda v$ with $w\perp v$. If $|\lambda|>\|w\|_\infty$, the appropriate ordering gives a positive gap on all edges. Thus $|\lambda|\le\|w\|_\infty$, making the log starts in $A_i$ a Lipschitz graph over a subset of $v^\perp$. Exponentiation is locally Lipschitz, so $\dim_{\mathrm H} A_i\le n-1$.

Outside the finite union of these sets every cluster point has independent support. Its positive coordinates must equal one, so all cluster points belong to the finite binary cube. A bounded asymptotically regular sequence with finitely many cluster points converges. Indeed it eventually stays in the union of small separated balls around them and cannot jump between the balls. Under (1) the normalizability argument above now applies, giving maximality. The sharp lower bound and the clique assertion used only strict convexity and continuity and apply unchanged.


## Two extensions of the convergence theorem

**Theorem 5.** Vector convergence from every normalizable start holds also for the identity activation and for every definable activation satisfying Guigues's shape conditions even when continuity is omitted.

For the identity, retain all positive coordinates in the energy argument, with no discarded-neighbor error. Here $f(u)=1/u$ and $P(u)=u$. The estimate (2) holds up to and including one by the same derivative bound. The energy in the square-root coordinates is polynomial, so the gradient inequality can be applied on a larger bounded open box containing those coordinates, again intersected with the positive-gap region. The proof of (4) and the summation argument are unchanged. For a strictly positive start the limit is also normalizable by the $a=1$ argument following (4).

For the other assertion, strict increase still holds. A jump is possible only at one in the strictly convex case and only at $1/2$ in the two-piece case. Use the completed inverse

$$
g(u)=\inf\{t\in[0,1]: h(t)\ge u\}.
$$

It is continuous, nondecreasing, definable and satisfies $g(h(t))=t$. It is constant on the closed gap between the two one-sided values at a jump, taking the endpoint value of $h$ as the right-hand value at one. Elsewhere it is the usual inverse. As before $f=1/g$ on the positive interval. In the two-piece case $g$ remains concave on the lower half and convex on the upper half, with the constant pieces adjoining the midpoint. In the strictly convex case the constant extension to one preserves concavity. Thus the derivative estimate for $f$ in (2) is unchanged. The proof of (2) only needs monotonicity, including when $\Delta=0$.

If there is a jump at one, remove isolated vertices of the positive subgraph. Every other share is strictly below one at every finite step, so all subsequent weights are bounded away from one by the jump. If the jump is at the midpoint, the trapping argument at one still applies, since it uses only the behavior near zero and one. This gives the same reduction to (3) in both cases. The energy and gradient estimates, definability of the primitive, and summability of $\sqrt{B_j}$ still follow. The proof for the truncated functions only needs a small modification. Choose $\varepsilon$ below the bottom of the jump gap, where $f$ is strictly decreasing. The crossing integral is then strictly positive and $f_\varepsilon(x_i^j)$ has a limit for every such $\varepsilon$.

Two distinct subsequential limits of a coordinate must therefore be in the same closed jump gap. Inside that gap the closure of the range of $h$ consists of at most the two ends and the actual value at the jump. To rule out repeated transitions, retain the remainder from the quadratic inequality in the energy proof. In addition to $B_j-K\theta^j$ we obtain the nonnegative term

$$
\frac12\sum_{\{i,k\}\in E(G[R])}
x_i x_k\left(\frac{y_i}{x_i}-\frac{y_k}{x_k}\right)^2 .
$$

This is the difference of the two quadratic forms divided by two, by expansion. Hence it tends to zero. If a coordinate with multiple limits existed, its finite cluster set in the gap would require steps of size bounded below infinitely often. Pass to a subsequence of such steps with $x\to p$, $y\to q$ in the remaining coordinates. For the changing coordinate $i$, both limits are positive and distinct. On its connected component in the positive support of $p$, the remainder implies $q_j/p_j=\lambda=q_i/p_i\ne1$ at every vertex $j$. Every coordinate there has two distinct positive limits and thus lies in the same jump gap at both limits. In particular $g(p_j)=g(q_j)$.

A jump at one is already ruled out, since after removing isolated vertices all weights lie at or below its left-hand limit. For a midpoint jump, (3) now gives $p_j=\sum_{k\sim j}p_k$ on the component. Each adjacent pair must have equal weights and no further positive neighbors. Thus the component is a single edge. Its two endpoints have equal limiting weights in $p$, and also in $q$. At any finite time the two input shares on this edge sum to at most one. Hence an equal pair of output limits in the gap can only be the lower endpoint or $1/2$. In order to have two distinct such pairs, the lower endpoint must be strictly below $1/2$, and one pair of limits must be $1/2,1/2$.

But convergence of both outputs along a subsequence to $1/2$ then forces both corresponding shares to be at least $1/2$ eventually on that subsequence. They must be exactly $1/2$. This requires equal positive input weights and no further positive neighbors at that finite step. The edge then stays forever at $1/2,1/2$, a contradiction. This completes the extension. The arbitrary nondefinable case of vector convergence remains separate.
