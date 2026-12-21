# Joint cost of accuracy and girth

Use [the finite hypergraph quotient](Hypergraphs.md) at its optimal threshold $\Gamma$. Require the bipartite incidence graph to have girth greater than an integer $g\ge1$. Write $N(\varepsilon,g)$ for the minimum number of vertices of an admissible hypergraph with this property and quotient at least $1-\varepsilon$.

**Theorem.** For each fixed test system,

$$
N(\varepsilon,g)\le \exp\big(C(g+\varepsilon^{-1/2})\big)
\qquad (0<\varepsilon<1/2).
$$

There is **one** fixed two-site system with four letters at each site and five unit-price tests for which

$$
N(\varepsilon,g)\ge \exp\big(c(g+\varepsilon^{-1/2})\big)
$$

for all sufficiently small $\varepsilon>0$ and all $g\ge1$, with $c>0$ absolute.

## Raising girth with a bounded number of copies

Let a finite simple graph have maximum degree at most $D$. There is a graph cover of girth greater than $g$ with at most $\exp(C_D g)$ copies of each vertex. Start with $m$ disjoint copies, with $m$ larger than twice the maximum size of a ball of radius $g+1$ in a graph of degree at most $D$. A bound $2(1+D)^{g+2}+1$ for $m$ suffices.

While the shortest cycle has length $h\le g$, choose an edge $uv$ of that cycle. Among the $m$ lifts of its base edge there is another $u'v'$ whose endpoints are both at distance greater than $g$ from $u,v$. Indeed the lifts of this base edge form a matching and at most the size of the two balls can meet them. Match the notation so that $u,u'$ lie over the same base vertex. Switch the two edges to $uv'$ and $u'v$. This preserves the covering property and simplicity.

A new cycle of length at most $h$ using just one switched edge would give an old short path between the two distant neighborhoods. If it uses both switched edges, the two old paths either cross between the neighborhoods or join $u$ to $v$ and $u'$ to $v'$. In the latter case each path has length at least $h-1$ by the old girth, even if one removed edge was a bridge and the corresponding path does not exist. Thus any such new cycle has length at least $2h$. The number of shortest cycles strictly decreases without creating shorter ones. Finitely many switches suffice at each length.

Apply this to the incidence graph in [SizeLaw.md](SizeLaw.md), where $D$ is bounded by the fixed alphabets and arities. A cover retains all local letter and type conditions. Copying the masses preserves the quotient exactly. Multiplication of the size bounds proves the upper estimate.

## A single example requiring both resources

Use two sites, each with letters $I,O_1,O_2,H$. For each $j=1,2$ take the tests $(O_j,I)$ and $(I,O_j)$, and also take $(H,H)$. Put $B=2\sqrt2+1$. The law

$$
p(I)=\sqrt2/B,\qquad
p(O_j)=1/(\sqrt2 B),\qquad p(H)=1/B
$$

at both sites gives all five products $B^{-2}$.

An admissible graph has an oriented part, directing each $O_j,I$ edge toward $I$, of indegree at most one and outdegree at most two. Its $H$ edges form a matching. For masses $z_v=x_v^2$ with $\|x\|_2=1$, the numerator before multiplying by the square root of the threshold is the ordinary adjacency Rayleigh quotient. The matching contributes at most one. The oriented part contributes at most $2\sqrt2$ by the contraction estimate of [SizeLaw.md](SizeLaw.md).

This bound is attained in the limit. Take two identical depth-$l$ complete binary trees with opposite choices of root site and orient them away from their roots. Use one outgoing letter per child and match corresponding vertices of the two trees by $H$ edges. The level-sine vectors of [SizeLaw.md](SizeLaw.md) with identical amplitudes on the two copies give Rayleigh quotient

$$
1+2\sqrt2\cos(\pi/(l+2)).
$$

Thus $\Gamma=B^{-2}$ by [Hypergraphs.md](Hypergraphs.md).

Suppose an admissible graph on $N$ vertices gives quotient at least $1-\varepsilon$. The raw Rayleigh quotient is then at least $B(1-\varepsilon)$. The oriented part contributes at least $2\sqrt2-B\varepsilon$. Applying the incoming-letter estimate of [SizeLaw.md](SizeLaw.md) with error $B\varepsilon/(2\sqrt2)$ gives $\log N\ge c_1/\sqrt\varepsilon$ for small $\varepsilon$.

## The same graph must be large at high girth

The underlying graph has maximum degree four. For $g\ge4$ its edges are simple, because parallel edges would give an incidence cycle of length four. Its graph girth exceeds $g/2$. Put $l=\lfloor g/4\rfloor$. Every closed walk of length $2l$ reduces to the empty walk by erasing consecutive backtracks. Otherwise the residual walk contains a cycle of length at most $2l$.

The number of such walks from any one vertex is at most $(2\sqrt3)^{2l}$. To see this, unfold the graph at that vertex into the rooted tree of nonbacktracking paths, where moving to the parent erases the last edge. All the indicated walks lift to returns to the root. The tree has maximum degree four and can be truncated at depth $2l$. Its adjacency norm is at most $2\sqrt3$. Indeed, orient this finite tree away from a leaf, so every vertex has at most three children. The sum-over-children operator divided by $\sqrt3$ is a contraction and the adjacency operator is $\sqrt3$ times its sum with its transpose. Isolated vertices are immediate.

Taking the trace of the $2l$-th adjacency power therefore gives

$$
\big(B(1-\varepsilon)\big)^{2l}\le N(2\sqrt3)^{2l}.
$$

Because $B>2\sqrt3$, this yields $\log N\ge c_2g$ for all small enough $\varepsilon$ and $g\ge4$, after decreasing $c_2$ if necessary. Combining with the accuracy bound proves the asserted joint order, also absorbing $g<4$ into the constants.
