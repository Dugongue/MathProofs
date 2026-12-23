# Consecutive hole lengths from a distance-two layer

A hole is an induced cycle of length at least four in a finite simple graph. [Scott and Seymour, Conjecture 1.8](https://arxiv.org/pdf/1705.04609) ask whether large chromatic number and bounded clique number force holes of arbitrarily many consecutive lengths. They prove the two-length case in that paper and the [triangle-free case](https://arxiv.org/abs/1509.06563) separately.

We prove a sufficient condition for any number of lengths. It concerns the incidence between two successive distance layers. We also obtain an unconditional statement about induced paths with a common pair of endpoints.

**Theorem.** For integers $r,m\ge 1$ there exists $F(r,m)$ with the following properties.

1. In every graph of clique number at most $r$ and chromatic number greater than $F(r,m)$, there are two vertices joined by at least $\binom mj$ distinct induced paths of length $a+j$ for each $0\le j\le m$, for a common integer $a\ge 2m$.
2. Let $Z$ induce a nonempty connected subgraph of a graph $G$. Let $C$ consist of vertices at distance two from $Z$, possibly only a subset of that layer. Suppose $\omega(G[C])\le r$. For each $x\in C$ suppose there exists a neighbour $p_x$ of $x$ in the first distance layer with at most $d$ neighbours in $C$, where $d\ge 1$. If
   $$
   \chi(G[C])>(2d-1)F(r,m),
   $$
   then for some $b\ge 2m+3$ there are at least $\binom mj$ distinct holes of length $b+j$ for every $0\le j\le m$. All these holes share the same path outside $C$ joining two fixed vertices of $C$.

Only the chosen neighbours need satisfy the degree bound into $C$. The first layer may have arbitrary internal edges and the remainder of the graph may have arbitrarily large cliques. In particular the conclusion applies when the chromatic number of $C$ tends to infinity with fixed clique bound and $d=o(\chi(G[C]))$.

## Adding a choice of one extra edge

Write $\chi(Y)$ for the chromatic number of the subgraph induced by $Y$. Fix $\tau\ge 1$. Suppose every induced subgraph of a graph $H$ with clique number strictly below $\omega(H)$ has chromatic number at most $\tau$. In particular each open neighbourhood has chromatic number at most $\tau$.

We use the following special case of [Scott and Seymour, Lemma 4.2](https://arxiv.org/pdf/1705.04609). Suppose disjoint sets $B,D$ satisfy that each vertex of $D$ has a neighbour in $B$. Order $B$ arbitrarily and assign each vertex $w$ of $D$ its first neighbour $p(w)$ in this order. If
$$
\chi(D)>\tau^2(2c+3\tau),
$$
there are adjacent $u,v$ in $D$ and a connected set $X\subseteq D$ of chromatic number greater than $c$ such that

* $p(u)$ and $p(v)$ both precede all $p(x)$ for $x\in X$,
* $p(u)$ misses $v$ and $p(v)$ misses $u$,
* $v$ has a neighbour in $X$ and $u$ has none.

Indeed, grade $D$ by its first neighbours. This is a compatible grading in their terminology, and each part is contained in an open neighbourhood. The second condition is their square-edge property.

Define
$$
T_0(\tau)=1,\qquad
T_i(\tau)=2\tau^2\bigl(2T_{i-1}(\tau)+3\tau\bigr)\quad(i\ge 1).
$$

**Rooted claim.** Under the preceding lower-clique hypothesis on $H$, let $R$ be a connected vertex set and $z\in R$. If $\chi(R)>T_m(\tau)$, then the paths in assertion 1 can be found in $H[R]$ with one endpoint $z$.

Take distance layers in $H[R]$ from $z$. The even layers are pairwise anticomplete, as are the odd layers. Thus some layer $D$ at distance $h$ has chromatic number at least $\chi(R)/2$. Since the first two layers have chromatic number at most $\tau$ each, $h\ge 2$. Apply the lemma with $B$ the preceding layer and $c=T_{m-1}(\tau)$.

There are two induced paths from $z$ to $v$. For the first take a shortest path to $p(v)$ and append $v$. For the second take a shortest path to $p(u)$ and append $u,v$. Their lengths are $h$ and $h+1$. The second path has no chord because $p(u)$ misses $v$ and the earlier layers through distance $h-2$ miss $D$. Both paths avoid $X$, and only $v$ on either path has any neighbour in $X$. Indeed, the two first neighbours precede those of all points in $X$.

For $m=1$ these two paths suffice. For $m>1$ use the claim inductively inside the connected set $X\cup\{v\}$ rooted at $v$, retaining $H$ as the ambient graph for the lower-clique hypothesis. Either initial path can be followed by any of the resulting paths. All concatenations are induced, and the initial segment can be recovered by stopping at $v$. Thus the two choices multiply the length enumerator by $t^h(1+t)$, where $t$ records edges. After $m$ steps the selected paths have enumerator $t^a(1+t)^m$ with $a\ge 2m$, proving the claim.

## Removing the lower-clique hypothesis

Set $F(1,m)=1$. Recursively, for $r\ge 2$ put
$$
F(r,m)=\max\{F(r-1,m),T_m(F(r-1,m))\}.
$$

If some induced subgraph with clique number at most $r-1$ has chromatic number greater than $F(r-1,m)$, assertion 1 follows by induction. Otherwise a graph above the threshold in assertion 1 has clique number $r$ and satisfies the rooted claim's hypothesis with $\tau=F(r-1,m)$. Take a component of maximum chromatic number and any root there. This proves assertion 1.

## Closing the paths at both ends

Choose one witness $p_x$ for each $x\in C$. On $C$ draw an arc from $x$ to each other vertex adjacent to $p_x$. The outdegree is at most $d-1$. Every induced subgraph of the underlying undirected graph therefore has average degree at most $2(d-1)$, so it can be greedily coloured with $2d-1$ colours by successively removing a vertex of small degree and colouring in reverse order.

Some colour class $Y$ has $\chi(G[Y])>F(r,m)$, since otherwise disjoint palettes would colour $G[C]$ within the stated threshold. For every $x\in Y$, the only neighbour of $p_x$ in $Y$ is $x$.

Apply assertion 1 inside $G[Y]$ with resulting endpoints $s,t$. Their witnesses $p_s,p_t$ are distinct. Take a shortest path between the witnesses inside $G[Z\cup\{p_s,p_t\}]$, which exists by connectedness of $Z$. Appending $s$ and $t$ at the two ends gives an induced path of length at least three. Indeed $s,t$ are nonadjacent because there is an induced path of length at least two between them in $Y$. All vertices of $Z$ miss $Y$, and each witness sees just its respective endpoint there. Consequently this one exterior path closes every selected path into a hole. Distinct paths remain distinct on restriction to $Y$, giving the claimed multiplicities.

## A covering formulation

Let $W$ be any subset of vertices at distance at least two from a connected set $Z$. Suppose $C$ is an inclusion-minimal subset of $W$ within distance two of every member of a prescribed set $U\subseteq Z$, meaning that every $u\in U$ has distance at most two to some $x\in C$. Each $x\in C$ has a witness $u\in U$ within distance two of $x$ and farther than two from all other members of $C$, by minimality. The middle vertex of a shortest $x$–$u$ path sees no other member of $C$. Hence assertion 2 applies with $d=1$. This gives the consecutive holes whenever $\omega(G[C])\le r$ and $\chi(G[C])>F(r,m)$, regardless of the sizes of the two distance layers.

The general conjecture without a boundary hypothesis remains unresolved by this argument.