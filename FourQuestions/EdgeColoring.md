# Bandwidth and gaps in interval edge coloring

For a finite simple graph $G$, consider proper integer edge colorings. At a vertex with colors $a_1<\cdots<a_j$, the local cost is the total number of missing integers between the extremes, and the weak cost is the largest single gap $a_{i+1}-a_i-1$. Both costs are zero for $j\le1$. Write $L(G)$ and $W(G)$ for the respective minima of the maximum vertex cost. Globally unused colors may always be removed by compressing the order.

We address [Casselgren and Petrosyan, *Local measures of interval edge-uncolorability*, §6](https://arxiv.org/pdf/2609.15873#page=19).

* **Problem 6.1 and its order variant.** Both maxima grow linearly in the maximum degree, and both grow linearly in the number of vertices. This holds even for bipartite graphs. The authors already give linear lower bounds for the ordinary local cost. The essential point here is the weak lower bound.
* **Problem 6.6, weak version.** Every complete multipartite graph has $W\le1$. This leaves the ordinary local version separate.
* **Problem 6.4, asymptotic bounds.** The minimum order and minimum maximum degree are both $\Theta(k)$ for $W\ge k$, and likewise for $L=k$. We do not determine the exact minima.

## Subdivided edges and a hub

For a graph $H$ of maximum degree $d$, subdivide every edge once and join a new hub to every original vertex, producing a bipartite graph $G$. Let $b$ be the bandwidth of $H$, the least possible maximum edge length when its vertices occupy positions $1,\ldots,|V(H)|$. Use zero for the edgeless case. Then

$$
\frac{b}{2d+1}-1\ \le\ W(G)\ \le\ \lceil b/3\rceil+d.
$$

Indeed the spoke colors are all distinct. Their increasing order gives a layout in which rank differences never exceed color differences. If the weak cost is at most $w$, the entire span at an original vertex is at most $d(w+1)$ and at a subdivision vertex at most $w+1$. Along each subdivided edge the two spoke colors therefore differ by at most $(2d+1)(w+1)$. This lower bound survives adding any number of leaves to the hub.

Conversely give each spoke its position $i$ in a bandwidth-minimizing layout. For each edge $ij$ of $H$, color its half at $i$ by

$$
\left\lfloor(2i+j)/3\right\rfloor+u,\qquad u\in\{0,\ldots,d+1\}.
$$

Proceed in any order, avoiding the spoke, at most $d-1$ previously colored halves at $i$, and at most one color at the subdivision vertex. Every color at $i$ lies within $\lceil b/3\rceil+d+1$ of the spoke, which itself occurs, so consecutive differences are at most this bound. The same holds at the subdivision vertex by comparing the two floors and the two offsets. The hub has no gaps.

## Linear bandwidth at bounded degree

For each $m\ge1$ take nine independent uniform permutations of $3m$ points. Join each point to its images, discarding loops and repeated edges. For any disjoint $m$-sets $A,B$ the probability that one permutation maps $A$ entirely outside $B$ is at most $(2/3)^m$ by sampling without replacement. There are at most $3^{3m}$ ordered choices of the two sets, and

$$
3^{3m}(2/3)^{9m}<1.
$$

Hence there is a graph $H$ with an edge between every such pair. Taking the first and last $m$ points in any layout gives $b\ge m+1$. We have $d\le18$ and at most $27m$ edges. The associated bipartite graph has at most $30m+1$ vertices and

$$
W(G)\ge (m+1)/37-1.
$$

For prescribed large maximum degree $\Delta$ take $m=\lfloor\Delta/3\rfloor$ and pad the hub to degree $\Delta$, since every other degree is at most 19. For prescribed large order $N$ use $m=\lfloor(N-1)/30\rfloor$ and pad to order $N$. The matching upper bounds follow from $W\le L$ and greedy edge coloring with at most $2\Delta-1$ colors for $\Delta\ge1$.

For the inverse question take $m=37(k+1)$, giving both costs at least $k$ at order and maximum degree $O(k)$. Add missing cross edges one at a time until the graph is complete bipartite. At the end $L=0$ by coloring the edge between indices $i,j$ by $i+j$. At each step $L$ drops by at most one, since removing the new edge from an optimal coloring can increase the number of holes at each endpoint by at most one. Some intermediate graph therefore has $L=k$. The greedy bound gives the lower estimates in both inverse problems.

## Complete multipartite graphs

Let the largest part have size $t$ and the other parts together have size $s$. The edgeless case is immediate.

If $s\ge t$, put the $t$ vertices of a largest part on a circle. Order the remaining vertices in consecutive blocks by part and deal them cyclically into the $t$ gaps, continuing across block boundaries. Every gap receives a vertex and none receives two from the same part. The resulting circular order has no consecutive vertices in the same part.

Label the positions by residues modulo $s+t$. Color an edge by the sum of its labels modulo $s+t$, using representatives from $0$ to $s+t-1$. This is proper. The missing residues at any vertex are a translate of its own part, so no two are consecutive on the circle. In particular no internal gap has size two or more.

If $s<t$, write the largest part as $x_1,\ldots,x_t$ and list all remaining vertices as $h_1,\ldots,h_s$. Give $x_jh_i$ color $2(i+j)$ and every existing $h_ih_k$ color $2(i+k)-1$. Distinct sums at a fixed vertex and the parity separation ensure properness. Each $x_j$ sees an arithmetic progression of step two. Each $h_i$ sees every even integer from $2(i+1)$ to $2(i+t)$, and every additional odd color is inside this interval or one below it. Again the largest gap is at most one. This second argument even allows arbitrary edges among the $h_i$.
