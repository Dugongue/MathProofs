# Extending strong edge colorings across a damaged five-cycle

## Scope

ProofAtlas 447 asks for $B=D^2+\lfloor D/2\rfloor^2$ colors for every simple graph of maximum degree $D$. A color class must be an induced matching. [Garcia, Lidický and Methuku](https://hexagonmath.org/pdf/2612.03776v1) announce the result for sufficiently large degree. We adapt their Section 7 pairing and common forbidden color argument to give explicit finite thresholds on a family of regions. [Liu, Wang and Shao](https://arxiv.org/abs/2612.33441) address maximum degree four. The [December 25 degree-five report](https://itsdavis.com/solved-conjectures/history/) gives 31 colors where the target is 29. The all-degree question remains unresolved here.

## Extension theorem

Let $D=2q+\epsilon$, $q\ge2$, $\epsilon\in\{0,1\}$. In a graph of maximum degree at most $D$, suppose a vertex set $R$ induces the following graph. Start with independent parts of sizes

$$
q+\epsilon,\quad q+\epsilon,\quad q,\quad q,\quad q
$$

in cyclic order, with complete bands between consecutive parts only. Delete $m$ edges, at most $s$ at each vertex. No restrictions are placed on edges leaving $R$ beyond the degree bound.

**Any** strong coloring of the induced exterior $G-R$ from a palette of $B$ colors extends without changing any of its colors in each of these cases.

* $m\le1$ at any of the stated degrees.
* $s\ge1$ and $q\ge18s$ for even degree or $q\ge29s$ for odd degree.

Thus a vertex-minimal counterexample for this fixed palette contains no such induced region. In particular the one-deletion conclusion applies to the 29-color question in degree five. The exterior may meet several parts through a single vertex.

## Pairing

The nominal band count is $B$. In odd degree the fourth part $A$ alone has one free degree per vertex before deletions. In even degree take $A$ empty. There are at most $2m+\epsilon q$ boundary edges, meaning edges with just one end in $R$. Call vertices incident with no deletion clean.

In odd degree reserve a matching of $(q-m)_+$ clean edges in the band between the first two parts. Each part there has at least $q+1-m$ clean vertices. Pair as many boundary edges from $A$ as possible with these reserved edges, one to one. These pairs are induced matchings since the clean endpoints are saturated and neither part neighbors $A$. In even degree reserve nothing.

At each deleted edge $uv$ pair $k$ edges at $u$ from its other band with $k$ edges at $v$ from its other band. The four parts involved are consecutive and the two outer parts are nonadjacent, so each pair is an induced matching. For the large thresholds use $k=3$ in even degree and $k=6$ in odd degree. To choose these edges disjointly as resources, orient the surviving edges of each band after removing reserved edges so each outdegree is at least half the remaining degree rounded down. This follows by adjoining a dummy vertex joined to odd-degree vertices, orienting along Euler tours and discarding dummy edges. Each endpoint has at least $\lfloor(q-s-1)/2\rfloor\ge ks$ outgoing choices in the required band. Assign distinct choices to its demands. Opposite endpoints cannot claim the same edge.

For $m=1$ use instead $k=1$ in even degree and $k=2$ in odd degree. Each required other band supplies at least $q$ choices directly at the affected vertex, since reserved edges have clean ends. For $m=0$ no such step is needed.

Keep all remaining edges meeting $R$ as singleton blocks. Let $N$ be the total number of blocks. In odd degree at most $2m$ boundary edges originate outside $A$, and after the reserved pairings there are at most $3m$ unpaired boundary edges in total. Indeed the total before pairing is at most $2m+q$, and either all edges from $A$ were paired or $(q-m)_+$ were paired. Hence

$$
N\le B-(k-1)m\quad(\epsilon=0),\qquad
N\le B-(k-2)m\quad(\epsilon=1).
$$

## Lists and the single-deletion case

Each block is allowed all colors except those of conflicting exterior edges. We seek distinct representatives. A boundary edge $vx$ with $x$ exterior loses at most $D(D-1)$ colors from exterior edges incident to $x$ or its exterior neighbors. Indeed there are at most $D-1$ such neighbors, each contributing at most $D-1$ further edges. Each other exterior neighbor of $v$ costs at most $D-1$ more. A reserved partner adds no losses. Thus the list size is at least

$$
B-D(D-1)-(s+\epsilon-1)(D-1).
$$

For $m\le1$ use $s=1$. This gives at least $q^2+1\ge2+\epsilon q$ colors. For the large thresholds this is at least $q^2-2qs$, which exceeds the number of boundary blocks since $2m+\epsilon q\le(5q+2)s+q$. Therefore a Hall violation must contain an interior block.

Suppose $m\le1$. An interior singleton loses at most $2(D-1)$ colors, since its two endpoints together have at most two exterior neighbors counted with multiplicity. In fact when there is a deletion its two ends are no longer adjacent. A deletion pair loses at most $3(D-1)$ colors since its four endpoints lie in distinct parts and at most two are affected by deletion.

Count full singleton lists by retaining clean saturated endpoints. In even degree at least $5q^2-2D$ such edges remain after discarding every edge incident with an affected vertex. This already discards all deletion pairings. In odd degree the chain of the four parts outside $A$ has $2q(q+1)+(q+1)^2$ nominal edges. Discard at most $2D$ incident to affected vertices and at most $q$ reserved edges. Again all deletion pairings have disappeared. In both cases at least $2(D-1)$ full singleton lists remain, including when $q=2$.

A violating family must omit all full lists since $N\le B$. Thus it has size at most $B-2(D-1)$ and cannot contain an interior singleton. This leaves at most two deletion pairs and $2+\epsilon q$ boundary blocks. The family must contain a deletion pair by the boundary estimate, but $B-3(D-1)>4+\epsilon q$ for $q\ge2$. This settles $m\le1$.

## Common forbidden colors for larger defects

Use the large thresholds and suppose some family $S$ violates Hall. Let $b$ be the number of colors forbidden on every block of $S$. Then $|S|>B-b$ and $b>0$. Since $S$ contains an interior block and a deletion pair uses four distinct parts,

$$
b\le(4s+\epsilon)(D-1).
$$

For each common forbidden color $c$, let $J_c$ be the vertices of $R$ with an exterior neighbor incident to an exterior edge of color $c$. Every singleton interior edge of $S$ meets $J_c$, and at least one of the two edges of every interior pair in $S$ meets $J_c$. The number of nominal edges avoiding $J_c$ is therefore at most

$$
m+km+\epsilon q+(N-|S|)<(1+k)m+\epsilon q+b .
$$

Indeed charge one for each deletion, one per deletion pair even if absent, one per reserved pairing and one extra per absent block. This counts the joint constraint on both members of each pair.

If $|J_c|\le D-1\le2q$, restrict to $q$ vertices per part. Each removed vertex destroys at most $2q$ nominal edges there, leaving at least $q^2$. This contradicts the preceding bound. In even degree the right side is at most $4(5qs/2)+4s(2q-1)\le q^2$. In odd degree it is at most

$$
7(5q+2)s/2+q+(4s+1)2q\le q^2
$$

by $q\ge29s$ and $s\ge1$. Thus $|J_c|\ge D$ for every such color.

Each exterior vertex with $f$ neighbors in $R$ can witness at most $f(D-f)$ incidences of a vertex and a color. Summing yields

$$
Db\le\sum_x f_x(D-f_x)\le(D-1)(2m+\epsilon q).
$$

In even degree this gives $b\le2m$. In odd degree the existence of even one $J_c$ of size $D$ implies $2m+q\ge D$ and hence $b\le4m$. In either case $N\le B-b$, contradicting the supposed violation. Hall's theorem now assigns one distinct color per block and proves extension.

The argument depends on the five prescribed parts. Graphs with no such induced region still require a separate coloring argument.
