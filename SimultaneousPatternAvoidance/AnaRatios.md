# One compact set avoids every geometric ratio

**Theorem.** Let $\varepsilon_n\ge0$ tend to zero at any prescribed rate and let $\eta>0$. There exists a compact $E\subset[0,1]$ of measure greater than $1-\eta$ such that for **every** $q\in(0,1)$, $s\ne0$ and $x\in\mathbb R$, infinitely many of the intervals
$$
            x+s q^n[1-\varepsilon_n,1+\varepsilon_n]
$$
are disjoint from $E$. The same $E$ can be required to exclude the tails of all positive sequences $b_n$ translated by $x$ and multiplied by $s$ whenever $|b_{n+1}/b_n-q|\le\varepsilon_n$ eventually for some $q\in(0,1)$.

The [geometric-case exposition by Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454) records the dependence on the ratio in the original geometric theorem. [Jiang and Xi](https://arxiv.org/abs/2610.11449) handle any countable family under a lower ratio bound. We use the same selector mechanism but count a **joint** record for a continuum of possible ratios, and start the observation arbitrarily late without increasing this count.

## Uniform finite test

Use the [finite deletion lemma](AnaWindows.md). Fix $0<a<b<1$, a cost $p$, and consider all $q\in[a,b]$. For a large starting depth $J$ use the normalized list
$$
        y_l=2^{-J}zq^l,\qquad 0\le l\le H,\quad a/2\le z\le1.
$$
Choose an integer $F> 4+\log_2(2/a)$. The occupied dyadic indices $j=\lfloor-\log_2 y_l\rfloor$ start below $J+F$ and have jumps at most $F$. Choose $\delta=1/(2F)$ and fix $M,d,B,g$ from the lemma. Use an interval of length $N=B^d R$ starting at $J$, where $R$ is a sufficiently large integer depending only on $a,b,p$. At each vertex split the interval into $B$ equal parts, using odd parts as edge intervals and even parts for the respective child subtrees. Take
$$
        H=\left\lceil (N+2)/\log_2(1/b)\right\rceil.
$$
All edge lengths are at least $R$. After discarding the first $g$ levels of each, choose the first exponent at each occupied index and then keep a largest residue class of indices modulo three, breaking ties by the least residue. There are at least $\delta r/12$ probes on an edge of length $r$ for all sufficiently large $R$.

For a fixed center $x$, we bound how often the joint record of a vertex can change over $(q,z)$. For each exponent and each outgoing edge $[u,u+r)$, record the inequalities for the dyadic bins in that edge and for the grid cell at depth $u+2r+5$ containing $x+y_l$ modulo one when $y_l$ is in the edge's displacement range. In that range $0<y_l\le 2^{-u}$, so there are at most $2^{2r+5}+2$ relevant cell boundaries, independently of $J$. Each positive threshold is a curve
$$
                        z=c q^{-l}
$$
for a positive constant $c$. Include the two horizontal boundaries for $z$. With duplicates removed there are at most
$$
             P=2+M(H+1)(2^{2r+5}+r+5)
$$
curves. Two distinct curves cross at most once. Partition the $q$ interval at all crossing abscissae, treating the abscissae separately. On each piece the vertical order, including ties, is fixed, giving at most $(P^2+3)(2P+1)$ sign patterns in total. This count determines the whole selection and record including boundary cases. Since $H=O_{a,b,p}(R)$ and $r\ge R$, it is at most $\exp(10r)$ for sufficiently large $R$. All choices made so far are independent of $J$.

To avoid any issue with parameter boundaries, apply the lemma to a finite net in $(q,z)$ so fine that the sup distance of the normalized vectors $(zq^l)_{0\le l\le H}$ to their representatives is below
$$
                    \xi=p\,2^{-N-10}.
$$
Continuity and compactness suffice. With $D\le J+N+5$, the open enlargement in the lemma covers errors strictly greater than $2\xi\,2^{-J}$. Consequently there is a periodic deletion of measure at most $5p$ per period such that every center outside the deletion has, for each $q,z$, at least one $l$ for which the entire closed interval of radius $\xi\,2^{-J}$ around $x+y_l$ lies inside the deletion. The position $l$ may depend on the parameters.

## Late starts

For positive scales $s$ in any fixed compact subinterval of $(0,\infty)$ take the first $n$ with $s q^n\le 2^{-J}$. Then $z=2^J s q^n\in[a,1]$ and $n\to\infty$ uniformly as $J\to\infty$. Choose $J$ so late that all relative errors from $n$ onward are below $\xi$. The finite test now deletes an entire interval from the theorem at an arbitrarily late index whenever the center survives.

For the second assertion absorb the positive magnitude of the scale into the sequence. Use countably many classes by choosing an integer $n_0$ from which the ratio control holds and $\varepsilon_n<\min(a/2,(1-b)/2)$, and an integer $K$ with $b_{n_0}\in[1/K,K]$. Here $b_n$ denotes the rescaled sequence. In a fixed class its first crossing of $2^{-J}$ after $n_0$ occurs at an index $n$ tending uniformly to infinity, since the ratios are in $[a/2,(1+b)/2]$. At that crossing $z=2^J b_n\in[a/2,1]$. The product telescoping inequality gives
$$
        |2^J b_{n+l}-zq^l|\le H\sup_{k\ge n}\varepsilon_k
              \qquad(0\le l\le H).
$$
Take $J$ so late that this is below $\xi$. The test again removes a point.

Use rational compact bands exhausting $(0,1)$ and positive scales, negative scales by reflection, all indicated classes and arbitrarily late lower thresholds. Choose the positive costs so that $\sum 5p<\eta$. The compact complement in $[0,1]$ works. Centers outside it lose every sufficiently late point or interval by closedness.

## Applications and the quantifier on convergence

The same set may handle countably many prescribed error envelopes. In particular use $\varepsilon_n=1/n$. It excludes images of all geometric sequences under every map with nonzero derivative and a power-saving first-order remainder at zero. It also excludes a nonstationary orbit converging to a hyperbolic attracting fixed point of a $C^{1+\alpha}$ real map with derivative of magnitude strictly between zero and one. Indeed the distances to the limit decay at least geometrically by local contraction, so their consecutive ratios converge exponentially to the derivative magnitude. For a negative derivative use an even subsequence and the second iterate. Here the orbit is assumed never to reach the fixed point.

One cannot omit the prescribed rate entirely. For every measurable positive-measure host, at a density point $x$ belonging to the host and for each $0<q<1$, one can choose points $x+q^n(1+o(1))$ in the host for all large $n$. Indeed on $[x,x+2q^n]$ the missing measure is $o(q^n)$, so intervals about $x+q^n$ of suitably vanishing relative radius contain such points. Even a $C^1$ image exists. Choose disjoint neighborhoods of $q^n$ of radius $c_q q^n$ and add to $t\mapsto x+t$ smooth rescaled bumps supported there, taking the prescribed corrections at the centers. Their derivatives are $o(1)$, so after dropping an initial segment the result is a $C^1$ local diffeomorphism at zero. This explains the difference between choosing the rate first and allowing the host to determine it.
