# Splitting edge-connectivity by preserving degrees on a random reserve

[DeVos's question](https://www.openproblemgarden.org/op/partitioning_edge_connectivity) asks whether a graph of edge-connectivity $k=a+b+2$ can be partitioned into two spanning graphs of edge-connectivities at least $a,b$ respectively. We prove this at the stated threshold for graphs with a gap above the minimum cut on large shores and a weak expansion bound. There is no bound on the number of vertices.

**Theorem.** Fix $0<\alpha<1/2$, $0<\epsilon\le1$ and $D\ge1$. There are constants $K,k_0$ depending only on these parameters with the following property. Let $a,b$ be positive integers, $k=a+b+2\ge k_0$ and $\min(a,b)\ge\alpha k$. Let $G$ be a finite simple graph with minimum degree at least $k$ and maximum degree at most $k^D$. For every vertex set $S$ with $k/2\le |S|\le |V(G)|/2$ assume
$$
|\delta(S)|\ge\max\left\{(1+\epsilon)k,\ K\frac{\log^2 k}{k}|S|\right\}.
\tag{1}
$$
Here $\delta(S)$ denotes the edges with exactly one end in $S$, and logarithms are natural. Then the required partition exists.

The hypothesis allows the expansion coefficient to tend to zero. The large shores will already have enough edges in both colours before we colour the reserve. On small shores we will use minimum degrees, so we must round degrees much more accurately than independent colouring permits.

## Counting sparse boundaries

Consider labellings $w$ by $0,1,-1$ with nonempty connected support $S$, meaning $G[S]$ is connected. Put $s=|S|$. In the signed version call an edge defective if $w_u+w_v\ne0$. In the ordinary version only use labels $0,1$ and call an edge defective if its ends differ. In either version write $h$ for the number of defective edges. In both versions $h\ge |\delta(S)|$.

For a fixed vertex $v$, the number of such labellings containing $v$ in their support with parameters $s,h$ is at most
$$
\exp\left(C_D\frac{s\log^2 k+h\log k}{k}\right).
\tag{2}
$$

To prove this, sample each vertex of $S$ independently with probability $p=100\log k/k$ and record its label. Predict a vertex's label by the majority among its sampled neighbours, reversing signs in the signed version. Predict zero on a tie or if there are fewer than $20\log k$ sampled neighbours. A vertex of $S$ with at most a tenth of its incident edges defective has at least $0.9d$ correct neighbours and at most $0.1d$ incorrect neighbours, where $d$ is its degree and correctness includes the sign reversal when applicable. By binomial tail bounds the probability that the correct sample count is below $0.45pd$ or the incorrect count reaches $0.45pd$ is at most $2k^{-4}$. There are at most $20h/k$ other vertices of $S$. Outside $S$ a mistaken prediction requires at least $20\log k$ sampled neighbours. Summing expectations over boundary edges gives at most $ph/(20\log k)$ expected outside errors.

Hence there is a sample for which its size plus the number of errors is $O((s\log k+h)/k)$. Record the error vertices with their correct labels as well. All recorded vertices are at distance at most one from $S$, and every member of $S$ is at distance at most one from a recorded vertex. Thus the nonempty set of records is connected in the third power of $G$ and has a member within distance one of $v$. Indeed one may follow paths in $S$ by replacing each vertex with a record at distance at most one, and each additional record is adjacent in the power to this connected set. The records determine the labelling by prediction followed by correction. A connected set of $j$ records has at most $(1+k^D)(1+k^D)^{6j}$ choices, by specifying the initial record and a walk tracing a spanning tree in the third power. The type and labels of the records cost only a constant factor per record. Summing over positive $j$ up to the size bound gives (2).

## A fractional completion criterion

Put $p_R=(a+1)/k$ and $p_B=1-p_R$. Independently mark each edge as red, blue or reserved with probabilities $(1-\rho)p_R,(1-\rho)p_B,\rho$, where $\rho=\epsilon/4$. Let $z_e$ be $1,0,1/2$ respectively, and $U$ the reserve. For signed labellings impose
$$
\sum_{uv\in E(G)}(w_u+w_v)(p_R-z_{uv})
\le s+\frac12\sum_{uv\in U}|w_u+w_v|.
\tag{3}
$$
Connected supports suffice, since for disjoint components of the support both sides add.

These inequalities guarantee a fractional red assignment $x$ on $U$ in $[0,1]$, agreeing with the fixed colours elsewhere, such that
$$
\left|\sum_{e\ni v}x_e-p_R d(v)\right|\le1
$$
at every vertex. Indeed the vector of desired changes from the incident sums of $z$ must lie in the sum of the box $[-1,1]^{V(G)}$ and the segments $[-1/2,1/2](\mathbf e_u+\mathbf e_v)$ for $uv\in U$, where $\mathbf e_u$ are coordinate vectors. By separation this is equivalent to (3) for all real $w$, with $s$ replaced by $\sum_v |w_v|$. To obtain these inequalities integrate those for the signed threshold vectors $\operatorname{sgn}(w_v)\mathbf 1_{|w_v|>t}$ over $t\ge0$. For each edge the integral of the absolute sum is exactly $|w_u+w_v|$, since opposite signs cancel on the common interval.

For a fixed signed labelling the probability of violating (3) is at most $\exp(-c(s+h))$ for some $c>0$ depending only on $\epsilon,\alpha$. Indeed subtract the reserve term from the left. The contribution of a defective edge with coefficient $l=w_u+w_v$ has expectation
$$
\rho\big(l(p_R-1/2)-|l|/2\big)\le-\rho\alpha|l|.
$$
These independent contributions each have range of length at most four. Hoeffding's bound gives $\exp(-(s+\rho\alpha h)^2/(8h))$ when $h>0$, and failure is impossible for $h=0$.

## Simultaneous cut guarantees

In addition to signed failures, forbid the following ordinary failures. For every connected $S$ with $\min(a,b)<s\le |V(G)|/2$, require its boundary to have at least $a$ fixed red and $b$ fixed blue edges. When $s<k/2$, simplicity gives
$$
h\ge s(k-s+1)\ge\alpha k^2/2,
$$
so (1) also holds in this range for sufficiently large $k$. In particular the expected fixed red count is at least $(1-\epsilon/4)(1+\epsilon)(a+1)\ge(1+\epsilon/2)(a+1)$, and likewise for blue. Since both probabilities are bounded away from zero, ordinary failure has probability at most $\exp(-ch)$ after decreasing $c$.

Here are details ensuring that the local lemma is uniform in the order. Give a signed event cost $m=s+h$ and an ordinary one cost $m=h$. Every cost is at least $k$ by (1) and the small-set cut bound, or by $s\ge k$ for large signed supports. Use local lemma weights $x=\exp(-cm/2)$. Choose $K$ so large that $C_D/K<c/16$, then take $k$ large. For either kind the exponent in (2) is at most $cm/8$, using $s\le kh/(K\log^2 k)$ in the ordinary case. At each cost $m$ there are at most $2(m+1)(km+1)$ choices of kind and parameters. Thus the total weight of events whose supports contain a fixed vertex is at most $\exp(-ck/4)$ for large $k$.

Join events whose supports are at distance at most one. This gives a dependency graph because each event depends only on edges touching its support. The sum of neighbouring weights is at most
$$
s(1+k^D)\exp(-ck/4)\le cm/4,
$$
using $s\le km$ in both cases. Every weight is at most $1/2$, so the product of the neighbouring $1-x$ factors is at least $\exp(-cm/2)$. Multiplying by the event's own weight bounds its probability from above. The asymmetric Lovász local lemma gives a marking without failures.

## Integral completion

The fractional assignment has incident red sums in $[a,d(v)-b]$, since $d(v)\ge k$. Choose an extreme point subject to these latter bounds, box constraints and the fixed colours. In each connected component of the strictly fractional edges the number of edges is at most the number of vertices with tight degree bounds, by linear independence of the corresponding columns restricted to tight rows. A leaf cannot be tight since the bounds are integral. A tree component would have at least two leaves and is therefore impossible. Every remaining component has as many edges as vertices and all vertices tight. It has no leaves, hence is a cycle. It must be odd since alternating perturbation works on even cycles. At every cycle vertex the two fractional values sum to one, so they are all halves.

Round alternately around each odd cycle, with one chosen vertex receiving both adjacent edges red if its red sum was at the lower bound and both blue if at the upper bound. The sum there changes by one in the permitted direction because the interval has width at least two. All other sums are unchanged.

Finally for a shore of size $s\le\min(a,b)$, red minimum degree gives at least $s(a-s+1)\ge a$ red boundary edges and the analogous bound holds for blue. Every larger connected shore of at most half the order has the required fixed counts. For a disconnected shore apply the estimates to its induced components and add. Taking the smaller shore of any cut finishes the proof.

The unrestricted question, in particular the case of many large shores with cuts close to $k$, remains open here.
