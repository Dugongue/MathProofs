# Short multiplicative gaps for Ramsey numbers of connected graphs

Write $R_q(G)$ for the least order of a complete graph in which every $q$-edge-colouring gives a monochromatic copy of $G$, with extra edges allowed. Write $R=R_2$. [Ahme and Scott, Conjecture 10](https://arxiv.org/abs/2311.01887) ask for asymptotic realisation of every target between $n$ and $R(K_n)$ by Ramsey numbers of graphs of order $n$. We prove the following range with prescribed connectivity.

**Theorem.** Fix an integer $q\ge2$. Let $N=N(n)\ge qn$ be an integer with $\log N=o(\sqrt n)$. Write

$$
d=\lfloor\log_q(N/n)\rfloor,\qquad k=d+2.
$$

For all sufficiently large $n$ there are bipartite graphs $G_-,G_+$ on $n$ vertices of diameter three and vertex connectivity exactly $d$ with

$$
R_q(G_-)\le N<R_q(G_+),\qquad
\frac{R_q(G_+)}{R_q(G_-)}
\le 1+O_q\left(\frac{k\log N}{n}\right).
$$

The graphs differ by a single edge. Any smaller positive prescribed connectivity also works with the same estimate. The result does not cover the full exponential range of the conjecture.

## Interpolation family

Choose $1\le a\le d$. On one side place $k$ vertices in a fixed order. On the other side place $m=n-k$ vertices, called pages. In $H_t$ exactly $t$ pages see all $k$ vertices, one special page sees the first $a$ only, and the remaining $m-t-1$ see the first $d$ only. There are no other edges. For $d\le t\le m-1$ and $m>a$, deleting the first $a$ vertices disconnects the graph. After fewer than $a$ deletions one of the first $a$ and a full page remain, and their edge connects the surviving graph. The diameter is three. Interpolate between $H_t$ and $H_{t+1}$ by adding the two edges to one ordinary partial page one at a time, in order. The intermediate graph $H_{t+1/2}$ has the same connectivity and diameter by the same argument.

## Starting below the target

We show that $R_q(H_{t_0})\le N$ for $t_0=\lfloor n/(100q^3)\rfloor$. It suffices to treat $a=d$. All estimates below are for sufficiently large $n$, so $k=o(\sqrt n)$.

For $d=1$, at least $N/q$ vertices have degree at least $(N-1)/q$ in the same colour, by selecting a most frequent colour at each vertex. Write $S$ for this set. A uniformly chosen triple of distinct vertices of $S$ has at least $N/(2q^3)$ common neighbours in that colour in expectation. Indeed, if $D_v$ counts neighbours of $v$ in $S$ in this colour, this expectation is at least

$$
\sum_v \left(\frac{(D_v-2)_+}{|S|}\right)^3
\ge N\left(\frac{N-1}{Nq}-\frac2{|S|}\right)^3
$$

by convexity and the sum of the degrees from $S$. Choose such a triple. Its first vertex has at least $n-1$ neighbours in the colour, enough for all $n-3$ pages even after excluding the other two vertices of the triple.

For $d\ge2$, take a colour of average degree at least $(N-1)/q$ and write $D_v$ for its degrees. Call a vertex eligible if $D_v\ge N/(2q)$. A uniformly chosen $d$-set has at least $n-d$ eligible common neighbours in expectation. To verify this, set $x_v=(D_v-d+1)_+/N$. The probability of lying in the neighbourhood of $v$ is at least $x_v^d$. The tangent line to $x^d$ at $1/q$ is nonpositive for $x\le1/(2q)$. Thus even when we count only eligible vertices the sum is at least

$$
\sum_v q^{-d}(1+d(qx_v-1))
\ge Nq^{-d}-d(1+q(d-1))q^{-d}
\ge n-d,
$$

using $1+q(d-1)\le q^d$.

Fix a $d$-set attaining this bound. Choose two extra vertices uniformly without replacement outside it. Each eligible common neighbour sees both with probability at least $1/(16q^2)$, since it retains at least $N/(2q)-d$ neighbours there. Some choice therefore gives at least $t_0$ full pages. Even after losing two vertices we retain at least $m$ eligible common neighbours of the first $d$, as required.

## Crossing and controlling the gap

Colour the edges of $K_N$ independently and uniformly. For each $k$-set and colour the common neighbour count is binomial of mean at most $N/q^k<n/q$. Its probability of reaching $m-1$ is exponentially small in $n$, by the binomial upper tail since $m-1\ge 3n/4$. There are at most $qN^k=\exp(o(n))$ choices. Thus $R_q(H_{m-1})>N$ since $H_{m-1}$ contains $K_{k,m-1}$.

Take the last graph $H_u$ of this half-step sequence with $R_q(H_u)\le N$ and put $t=\lfloor u\rfloor$. Put $r=R_q(H_u)$ and $M=R_q(H_{u+1/2})-1$, so $r\le N\le M$. Fix a colouring of $K_M$ avoiding $H_{u+1/2}$. In **every** monochromatic copy of $H_u$ the $k$ vertices of the ordered side have exactly $t$ common neighbours in that colour in the whole host. Indeed an extra one would give even $H_{t+1}$. Reserve the $t$ full pages and use that extra vertex as the next full page. If it was outside the copy, discard one nonspecial remaining page. If it was the special page, designate any remaining page as special. This works because $t\le m-2$ and all remaining nonspecial pages see at least the first $d$ vertices.

Every $r$-set contains a copy of $H_u$. For each colour and $k$-set with exactly $t$ common neighbours, a uniform $r$-set contains those neighbours with probability at most $(r/M)^t$. Consequently

$$
1\le q M^k(r/M)^t,\qquad
\log(M/r)\le\frac{\log q+k\log r}{t-k}.
$$

Since $t\ge t_0$, the right side is $O_q(k\log N/n)=o(1)$. Adding one to $M$ costs at most $1/n$ in the ratio. Taking $G_-=H_u$ and $G_+=H_{u+1/2}$ proves the theorem.

## The remaining linear range for two colours

For $n\le N<2n$, take a star with $\lfloor N/2\rfloor$ leaves and pad to order $n$ with isolated vertices. The Ramsey number of a star with $s$ leaves lies between $2s-1$ and $2s$. For the upper bound use a most frequent colour at one vertex. For the lower bound colour $K_{2s-2}$ by dividing a one-factorisation equally up to rounding. Padding takes the maximum of $n$ and the original Ramsey number. Thus all targets in this interval are realised to additive error at most two.

If connectivity is required, every target from $4n/3$ to $2n$ can be attained with error $o(n)$. Fix $\eta>0$ small. For $N\le(2-\eta)n$ take $b=\lfloor N/2\rfloor$ and $c=n-b$. Start with an alternating path using $c$ vertices of the smaller class and $c-1$ of the larger. Distribute the remaining $b-c+1$ leaves as evenly as possible over the smaller class. The degree is bounded in terms of $\eta$, as is the bandwidth by listing each group of leaves just after its parent. By [Mota, Sárközy, Schacht and Taraz, Theorem 1.2](https://arxiv.org/pdf/1602.05972), the Ramsey number is at most

$$
(1+o_\eta(1))\max(2c+b,2b)=N+o_\eta(n).
$$

It is at least $2b-1$ by taking two red cliques of order $b-1$ with blue cross edges, using connectedness and uniqueness of the bipartition. Above $(2-\eta)n$ use the star of order $n$. Taking the limsup of the worst normalised error and then letting $\eta$ tend to zero proves the assertion.

Together these arguments give relative error tending to zero for every target $N\ge n$ with $\log N=o(\sqrt n)$, with connected graphs whenever $N\ge 4n/3$.
