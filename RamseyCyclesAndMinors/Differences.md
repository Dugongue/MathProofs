# Symmetric differences of graphs by identifying vertices

[Alon, Question 1.1](https://arxiv.org/abs/2301.13305) asks whether every fixed graph $H$ with a positive even number of edges occurs, up to isolated vertices, as the symmetric difference of two members of every positive-density family of labelled graphs for sufficiently large order.

We give polynomial density bounds and a count of forced pairs for a class that includes every even-edge three-colorable graph and every even-decomposable graph. The families need not be linear. By a theorem of Janzer and Yip, the class includes all but an $\exp(-\Omega(v^2))$ fraction of the even-edge graphs on $v$ labelled vertices. The general question remains open here, including for $K_4$.

## A reduction and the bounds

Use finite simple graphs. One step chooses two disjoint ordered lists of vertices of equal positive length $s$, with **no edges between the lists**. Identify corresponding vertices and cancel every pair of coincident edges modulo two. Edges within either list are allowed. Isolated vertices can always be discarded.

Let $\mathcal F$ be a family of graphs on $[n]$ with density $\alpha$ among all $2^{\binom n2}$ graphs. Write $+$ for edgewise symmetric difference. For a graph $J$, let

$$
p_J=\Pr\big(G\in\mathcal F,\ G+\phi(J)\in\mathcal F\big),
$$

where $G$ is a uniform graph on $[n]$ and $\phi$ is an independent uniform injection from $V(J)$ to $[n]$. For an edgeless $J$ this is $\alpha$. Discarding isolates preserves $p_J$.

**Theorem.** Suppose $H$ has $v$ vertices and at least one edge and can be reduced to an edgeless graph in $t$ steps. For $n\ge v$,

$$
p_H \ge \alpha^{2^t}-(2^t-1)\frac vn .
$$

Moreover, every family avoiding $H$ as a difference has

$$
\alpha \le 4\left(\frac vn\right)^{1/2^{t-1}}.
$$

In particular, for fixed $\alpha>0$ and all sufficiently large $n$, the number of ordered pairs in $\mathcal F^2$ realizing the difference is at least

$$
\frac{\alpha^{2^t}}{2}
\frac{(n)_v}{|\operatorname{Aut}(H)|}
\,2^{\binom n2}
$$

when $H$ has no isolates. Here $(n)_v$ is the falling factorial. Indeed each difference then has exactly $|\operatorname{Aut}(H)|$ labellings by injections from $H$.

### Proof

Consider a step from $J$ to $J'$. Let $R$ consist of the $r$ vertices outside the two lists. Take a uniform random injection into $[n]$ of $R$ and of $m$ disjoint ordered blocks of size $s$, where

$$
m=\left\lfloor\frac{n-r}{s}\right\rfloor\ge 2.
$$

Let $C$ be the image of the edges inside $R$. For each block $i$ let $L_i$ be the image of all edges touching the first list when that list occupies block $i$. Define $M_i$ analogously for the second list. There are no edges needing both lists. Thus

* $C+L_i+M_j$ for $i\ne j$ is a uniformly labelled copy of $J$,
* $C+L_i+M_i$ is a uniformly labelled copy of $J'$.

Take an independent uniform graph $Z$ and set

$$
U_i=1_{\mathcal F}(Z+L_i),\qquad
V_i=1_{\mathcal F}(Z+C+M_i),\qquad
D=\sum_{i=1}^m U_iV_i .
$$

Conditionally on the injection, $Z+L_i$ is uniform. The two graphs in the product $U_iV_j$ have difference $C+L_i+M_j$. Averaging over everything gives

$$
\mathbb E D=m p_{J'},\qquad
\mathbb E\sum_{i\ne j}U_iV_j=m(m-1)p_J .
$$

Whenever two distinct indices contribute to $D$, both cross products are one. Consequently

$$
m(m-1)p_J\ge\mathbb E[D(D-1)]
\ge m^2p_{J'}^2-mp_{J'} .
$$

This uses no independence among the events for different blocks. Rearranging gives

$$
p_{J'}^2\le (1-1/m)p_J+p_{J'}/m . \tag{1}
$$

Since $n<r+(m+1)s\le m(r+2s)\le mv$, we have $1/m\le\eta:=v/n$. Hence $p_J\ge p_{J'}^2-\eta$. Starting with the edgeless graph and lifting the steps in reverse gives the first bound, since squaring on $[0,1]$ multiplies absolute errors by at most two.

For the second bound start with $p_H=0$. Formula (1) gives $p_{J'}\le\eta$ after the first step. At every subsequent step it gives $p_{J'}\le\sqrt{p_J}+\eta$ by the quadratic formula. Inductively after $j\ge1$ steps the probability is at most $4\eta^{1/2^{j-1}}$, since $\eta\le1$. The last probability equals $\alpha$. $\square$

## Which graphs does this cover?

**A binary partition criterion.** Suppose the vertices are the leaves of a rooted binary tree with two children at each internal node. Suppose also that the vertices below every node induce an even number of edges. Process the nodes from the leaves upwards. At each merger the two current vertices have no edge between them, because its multiplicity before reduction modulo two equals the edge count below the parent minus the counts below its two children. More explicitly, between any two current blocks the edge indicator is the parity of their original crossing count, an invariant preserved by identification. Thus the graph reduces in at most $v-1$ steps.

A graph is *even-decomposable* if one can repeatedly delete independent sets, ending with the empty graph, while keeping the number of remaining edges even throughout. At each deletion split the current set into the independent set and its remainder. Subdivide the independent sets arbitrarily down to singletons, omitting empty remainders. This gives exactly a tree of the type above. [Janzer and Yip, Definition 1.2 and Theorem 1.7](https://arxiv.org/abs/2409.11152) show that the probability a uniform graph on $v$ vertices has even edge count but fails this decomposition is $\exp(-\Omega(v^2))$. Conditioning on even edge count costs a factor of two for $v\ge2$. This yields the claimed typical-graph conclusion for arbitrary families, complementing the linear-code application of [Versteegen](https://arxiv.org/abs/2310.19891).

**Color classes.** A proper coloring allows each independent color class of size $a$ to be merged to a single vertex in $\lceil\log_2 a\rceil$ steps. In each round pair off vertices in the class, putting the first members of the pairs in one list and the second members in the other. This leaves $\lceil a/2\rceil$ vertices after the first round and preserves independence. The final graph on the colors records the parities of the edge counts between classes.

For at most three colors and even edge count this final graph is empty or a two-edge path. Identifying the path endpoints finishes the reduction. With nonempty color class sizes $a_1,\ldots,a_q$ this gives

$$
t\le 1+\sum_{i=1}^{q}\lceil\log_2 a_i\rceil \qquad(q\le 3).
$$

The same argument covers any proper four-coloring with an even edge count between at least one pair of colors. Merge that nonadjacent pair in the parity graph before applying the three-vertex argument. More generally the theorem applies whenever the parity graph of a proper coloring admits a reduction.

**Growing patterns.** One can save a factor of the largest color class size in the exponent. For three colors, collapse only the two smaller classes, of sizes $a,b$, to single vertices, in at most $\lceil\log_2 a\rceil+\lceil\log_2 b\rceil$ steps. Vertices of the third class now have only three possible nonempty neighborhoods. Within each type, pair up as many vertices as possible. All these pairs can be identified in **one** step since the third class is independent. Each merged vertex becomes isolated because the two neighborhoods were equal. Discarding isolates leaves at most three vertices in that class, which can be merged to one in at most two further steps. One last step suffices for the parity graph. Thus

$$
2^{t-1}\le 8(2a)(2b)\le 32v^2.
$$

For two colors, collapse only the smaller class, of size $a$, to a vertex. The remaining nonisolated leaves form an even star and all pairs of leaves can be identified in one step. Thus $2^{t-1}\le 2a\le v$.

In particular, for every fixed positive density threshold, all families meeting it on $[n]$ simultaneously realize all positive even-edge three-colorable differences of order at most $v(n)$ whenever $v(n)^2=o(\log n)$ and $n$ is sufficiently large. Indeed the logarithm of the avoidance bound is at most

$$
\log 4-\frac{\log(n/v(n))}{32v(n)^2},
$$

which tends to $-\infty$. For bipartite differences the same holds for $v(n)=o(\log n)$. Similarly, every even-decomposable difference of positive edge count and order at most $(1-\varepsilon)\log_2\log n$ occurs for fixed $0<\varepsilon<1$, since then $2^{t-1}\le(\log n)^{1-\varepsilon}$. These conclusions are simultaneous because the same density cutoff works for every pattern of the indicated size.

**Scope.** Two copies of a graph glued along an independent set with no other edges between the two sets of unshared vertices cancel in a single step, recovering the order of the bound in [Alon, Proposition 1.5](https://arxiv.org/abs/2301.13305). Successive steps allow asymmetric patterns. For example, in a triangle with one pendant edge, identifying the leaf with a triangle vertex other than its neighbor leaves a two-edge path. This gives density $O(n^{-1/2})$ for families avoiding that difference.

The exponents are general bounds. [Bshouty, Theorem 1.1](https://arxiv.org/abs/2610.35136) gives sharp exponents for complete bipartite graphs. A clique has no legal first identification. In fact [Zhang, Theorem 1.2 and its consequence for graph codes](https://arxiv.org/abs/2612.11800) gives clique-avoiding families of density at least $n^{-o(1)}$, so a polynomial upper bound cannot extend to all even-edge graphs.
