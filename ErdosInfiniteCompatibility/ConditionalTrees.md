# A common scale for countably many hosts with sparse local deletions

The following embedding theorem permits simultaneous motions that have unrelated base points and that need not be affine. Even the special case of one host includes the dyadic sequence $2^{-i}$, for which unrestricted positive-measure hosts can fail to contain a copy. The hypothesis here controls the distribution of the holes at their own scales.

## 1. Statement

Let $k_i$ be nonnegative integers, with repetitions allowed, and write
$$
 r(L)=1+\sup_{u\in\mathbb R}\#\{i:u\le k_i\le u+L\}.
$$
Suppose $r(0)<\infty$. Thus $r(L)=O(1+L)$.

Consider finitely or countably many hosts $E_h\subset[0,1)$. Each host is obtained by a countable family of deletions $D_{hn}$. A deletion consists of half-open dyadic intervals of depth $e_{hn}$, and in **every** dyadic interval of depth $d_{hn}<e_{hn}$ it has relative measure at most $p_{hn}$. The numbers $d_{hn}$ are nonnegative integers. Put $L_{hn}=e_{hn}-d_{hn}$. The deletions, and the associated blocks of binary positions, may overlap. Assume
$$
 \sum_{h,n}p_{hn}\exp(c\,r(L_{hn}))<\infty
 \qquad\text{for some }c>0.
 \tag{1}
$$
Let $(X_h)_h$ be random base points supported on the respective hosts. Assume their marginal densities are bounded by a common constant $M$. There is no independence requirement.

For each $h,i$ let $F_{hi}(x,v)$ be a continuous real function on $[0,1]^2$ with $F_{hi}(x,0)=x$. Take integer offsets $\ell_h$ with $\sum_h 2^{-\ell_h}<\infty$. Suppose uniformly in $h,i,x,x',v,v'$ that
$$
 \begin{aligned}
 |F_{hi}(x,v)-F_{hi}(x',v)|&\ge a |x-x'|,\\
 a\,2^{-\ell_h-k_i}|v-v'|&\le
 |F_{hi}(x,v)-F_{hi}(x,v')|\le
 b\,2^{-\ell_h-k_i}|v-v'|
 \end{aligned}
$$
for constants $0<a\le b$. For instance one may take $F_{hi}(x,v)=x+c_h a_i v$ for nonzero coefficients with $|c_h|\asymp2^{-\ell_h}$, $|a_i|\asymp2^{-k_i}$.

**Theorem.** For every $\eta>0$ there are measurable sets $G_K$ of base vectors with $\Pr(X\in G_K)\to1$ as the positive integer $K\to\infty$. For each $x\in G_K$ the common scale set
$$
 T_K(x)=\{t\in[1,2]: F_{hi}(x_h,2^{-K}t)\in E_h
           \text{ for every } h,i\}
$$
has Hausdorff dimension one. Every countable dyadic cover in $[1,2]$ with interval lengths $2^{-s_j}$ satisfies
$$
 \sum_j2^{-s_j}\exp(\eta r(s_j))\ge1/4.
 \tag{2}
$$
Choosing a subsequence of $K$ with summable exceptional probabilities gives the conclusion in infinitely many bands for almost every base vector.

**Binary tree interpretation.** At a test with depths $d,e$, each prefix of length $d$ may forbid its own arbitrary list of at most $p2^{e-d}$ continuations. For disjoint blocks and $p<1$ at each test, (1) gives positive host measure by the product lower bound $\prod_n(1-p_{hn})$. For a single host one can sample its normalized Lebesgue measure. If $k_i=2^i$, it suffices that $\sum p_{hn} L_{hn}^{\epsilon}<\infty$ for some $\epsilon>0$. Even if $k_i=i$, it suffices that $\sum p_{hn} \exp(\epsilon L_{hn})<\infty$. The positions $d_{hn}$ can be arbitrarily large without incurring a cost in either criterion.

## 2. A prefix estimate

Take fair independent bits. Suppose a finite or countable family of forbidden events $A_a$ is given. Each event is determined by the bits through time $t_a\ge1$ and has conditional probability at most $b_a$ given any prefix through $s_a$, where $0\le s_a<t_a$. No independence from bits through $s_a$ is required.

Let $0\le w_t<1$, $Q_0=1$, $Q_t=\prod_{u=1}^t(1-w_u)$, with
$$
 \sum_{a:t_a=t} b_a Q_{s_a}/Q_{t-1}\le w_t,\qquad
 \sup_{u\ge1}\ \sum_{a:s_a<u<t_a} b_a Q_{s_a}/Q_{t_a}\le1/2.
 \tag{3}
$$
Then every cover of the surviving infinite paths by prefix cylinders of fair measures $2^{-j}$ has total cost at least $1/2$ when the cost of each cylinder is $2^{-j}/Q_j$.

Indeed, add the covering cylinders as extra forbidden events, taking $c_t$ to be the sum of their measures at each depth $t$. If no infinite path survives both types of events, compactness of the space of bit sequences gives a finite subcover by cylinders and forbidden events, so it suffices to consider finite families. If a depth-zero cylinder was used the conclusion already holds. Let $F_t$ be the probability of surviving through $t$, with $F_0=1$. Then
$$
 F_t\ge F_{t-1}-\sum_{a:t_a=t}b_a F_{s_a}-c_t,
$$
since eligibility through $s_a$ is determined by that prefix. Put $V_t=F_t/Q_t$, $D_t=(V_{t-1}-V_t)_+$. Using the first inequality of (3) to bound the coefficient of $V_{t-1}$ gives
$$
 D_t\le\sum_{a:t_a=t}b_a\frac{Q_{s_a}}{Q_t}
                    \sum_{s_a<u<t}D_u+\frac{c_t}{Q_t}.
$$
Summation up to the last time and the second inequality of (3) give $1\le\sum D_t\le2\sum c_t/Q_t$. This proves the prefix estimate.

## 3. Reading the deletions along the motions

Fix $x$ and write $t=1+U$ with $U$ encoded by the fair bits. Represent a numerical prefix by its closed interval, which can only enlarge an event. Ignore a finite initial segment of an enumeration of the tests $(h,n)$ for now. For a remaining test abbreviate $d=d_{hn}, e=e_{hn}, p=p_{hn}, L=e-d$. For row $i$ set
$$
 w=K+\ell_h+k_i,\qquad s=d-w,\qquad t'=e-w.
$$
The image of a prefix interval of depth $j$ under $U\mapsto F_{hi}(x_h,2^{-K}(1+U))$ has length between $a2^{-w-j}$ and $b2^{-w-j}$. These maps are strictly monotone by continuity and injectivity.

When $s\ge0$, forbid any prefix through $t'$ whose image meets the deletion in this test. The event has conditional probability at most $C p$ after any prefix through $s$, with $C$ depending only on $a,b$. The image of the latter prefix meets at most $\lceil b\rceil+2$ depth-$d$ cells. Inside each there are at most $p 2^L$ forbidden words. Each word meets at most $\lceil1/a\rceil+2$ of the $2^L$ equal-depth image subintervals, since they have disjoint interiors and lengths at least $a2^{-e}$. This proves the bound, allowing arbitrary dependence of the test on the earlier digits.

Apply (3) to these regular events. Choose $0<\alpha<\min(c,\eta)$ and write
$$
 z_{hn}=C p_{hn}\exp(\alpha r(L_{hn})),\qquad
 Z=\sum_{(h,n)\text{ remaining}} z_{hn},\qquad
 w_j=\sum_{\text{regular events with } t'=j}z_{hn}.
$$
The last sum counts each row separately. For $0\le u<v$,
$$
 \sum_{u<j\le v} w_j\le r(v-u)Z,
$$
by counting the possible $k_i$ for each test. Take the initial segment large enough that $r(1)Z<1/2$ and $2Z<\alpha$. Then
$$
 Q_u/Q_v\le\exp(\alpha r(v-u)).
 \tag{4}
$$
Hence $Cp_{hn}Q_s/Q_{t'}\le z_{hn}$, proving the first part of (3). For each time $j$ there are at most $r(L_{hn})$ rows with $s<j<t'$ in test $(h,n)$. The second part follows by increasing the initial segment further, since the remaining sum of $r(L_{hn})z_{hn}$ tends to zero by (1). These choices were uniform in $x,K$.

We also have $w_j\to0$ as $j\to\infty$ for each fixed $K$. Each fixed test contributes only up to time $e_{hn}-K-\ell_h$, and the summable bounds $r(0)z_{hn}$ permit passage to the limit. Thus $Q_j^{-1}=\exp(o(j))$, even when $r(j)$ grows linearly.

## 4. The other rows and the base points

If $t'\le0$ then the entire motion moves the base point by at most $2b\cdot2^{-e}$. Exclude $x_h$ within that distance of the deletion. The probability cost is at most $M(1+4b)p_{hn}$ for all such rows of this test together.

If $s<0<t'$, take the same event through $t'$ as for the regular rows, now counting its cylinders as part of a cover. Its fair measure averaged over the base points is at most $C' p_{hn}$ for a uniform constant $C'$. Indeed, for a fixed prefix the image of its left endpoint must be within $b2^{-e}$ of a forbidden cell if the event occurs. That image has density at most $M/a$ by the bound in $x$, and the enlarged cells have total length at most $(1+2b)p_{hn}$. There are at most $r(L_{hn})$ such rows in the test and $t'\le L_{hn}$. By (4) the expected total cylinder cost over these rows is at most
$$
 C'\sum_{(h,n)\text{ remaining}} r(L_{hn})p_{hn}\exp(\alpha r(L_{hn})).
$$
Exclude the base vectors where this cost exceeds $1/4$. By Markov's inequality the combined probabilities of both exclusions tend to zero as the initial segment grows, uniformly in $K$.

Require in addition that $x_h$ be farther than $2^{1-K-\ell_h}b$ from $0,1$ and from every endpoint of the initial tests in host $h$. For a fixed finite initial segment, this costs $o_{K\to\infty}(1)$ by the summability of $2^{-\ell_h}$ and the marginal density bound. It guarantees all initial tests and no motion beyond the host interval. Letting the initial segment grow sufficiently slowly with $K$ gives the claimed measurable sets $G_K$, restricted throughout to the product of the hosts.

For $x\in G_K$ any dyadic cover of $T_K(x)$, together with the other prefix events of cost at most $1/4$, covers all survivors of the regular events. The countable set of endpoint encodings can be covered at arbitrarily small cost since $Q_j^{-1}=\exp(o(j))$. Thus the prefix estimate gives $\sum_j 2^{-s_j}/Q_{s_j}\ge1/4$, which implies (2) by (4). The same bound gives full dimension by $Q_j^{-1}=\exp(o(j))$ and replacement of each short interval by at most three comparable dyadic intervals.

## 5. Example with divergent row losses

With a single host, $k_i=2^i$, $d_n=2^{n^3}$ and $L_n=3+\lceil 2\log_2(n+1)\rceil$, forbid one word in each block as an arbitrary function of the entire prefix. These trees satisfy (1). For every fixed $x,K$, the point $x+2^{-K-k_i}t$ ranges over an interval of length at least $2\cdot 2^{-d_n}$ whenever $K+k_i\le d_n-1$ and $t$ ranges from one to two. At least half that interval consists of complete depth-$d_n$ cells, each with forbidden fraction $2^{-L_n}$ inside the unit interval. Outside the unit interval every point fails. Taking the least such $n$ for each row gives order $n^2$ rows for test $n$, so the sum of individual row failure probabilities diverges. The conclusion applies to every choice of the forbidden word functions.
