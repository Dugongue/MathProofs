# A multiscale bound for Ramsey size-linearity

[Erdős problem 568](https://www.erdosproblems.com/568) asks whether linear Ramsey bounds against trees and quadratic bounds against cliques imply a linear bound in the number of edges against every graph without isolated vertices. Here $R(G,H)$ forces a red $G$ or a blue $H$ in a two-coloured complete graph. Copies need not be induced.

We prove a sufficient condition on the target $H$ using just the clique hypothesis. It allows both the sizes of dense pieces and the numbers of earlier vertices to which they attach to grow. The argument uses the number of vertices whose deletion makes the fixed graph $G$ a forest.

## The bound

Suppose $G$ has $g\ge 2$ vertices and $R(G,K_t)\le A t^2$ for all positive integers $t$, with $A\ge 1$. Fix a set of $r\ge 1$ vertices whose deletion leaves a nonempty forest.

Take any ordered partition $B_1,\ldots,B_k$ of a nonempty graph $H$ into nonempty sets. Write

$$
b_i=|B_i|,\qquad p_i=\sum_{j\le i} b_j,\qquad
a_i=\left|N_H(B_i)\cap\bigcup_{j<i}B_j\right|.
$$

Thus $a_i$ counts distinct earlier vertices adjacent to at least one vertex of $B_i$. Set

$$
d_i=\max(1,a_i,a_{i+1},\ldots,a_k),\qquad
M=\max_{1\le i\le k} \left(d_i^r p_i+A d_i^{r-1} b_i^2\right).
$$

**Theorem.** We have

$$
R(G,H)\le \left\lceil 4^{r+1}g M\right\rceil.
$$

In particular the desired linear bound holds on any family of $m$-edge targets with partitions satisfying $M=O(m)$. The square of the piece size carries one fewer power of $d_i$ than the prefix size because the final restriction of the host gives a blue clique directly.

## Nested sets

Consider a colouring on $N$ vertices without a red $G$. We claim there are sets

$$
S_1\subseteq S_2\subseteq\cdots\subseteq S_k
$$

satisfying

$$
|S_i|\ge \frac{N}{g(4d_i)^r},
\qquad
\Delta_{\rm red}(S_i)\le \frac{|S_i|}{4d_i},
$$

where the degree counts only neighbours inside the set.

Start with the whole vertex set $U$ and no selected vertices. Process $i=k,k-1,\ldots,1$. When fewer than $r$ vertices have been selected and some vertex of $U$ has more than $|U|/(4d_i)$ red neighbours in $U$, select it and replace $U$ by those neighbours. Repeat at the same index. If the degree bound holds before $r$ selections, record $S_i=U$ and proceed to the next index, keeping the selected vertices.

If the number of selections reaches $r$, the selected vertices form a red clique and all their edges to $U$ are red. The red graph on $U$ therefore avoids the forest $F$ left by the prescribed deletion in $G$. Indeed, the selected clique can play the deleted vertices, regardless of which edges among them are required.

Any graph of minimum degree at least $|F|-1$ contains $F$. Embed the vertices in parent-before-child order, choosing any unused vertex for each root and an unused neighbour of its parent for each other vertex. At most $|F|-2$ neighbours of the parent can have been used. Consequently every nonempty induced subgraph of the red graph on $U$ has a vertex of degree below $|F|-1$. For $|F|=1$ this forces $U$ empty, impossible since each selection retains a nonempty set. Otherwise repeated deletion and greedy colouring in reverse order give a proper red-graph colouring with at most $|F|-1$ colours. Take a largest colour class and use it as $S_i$ and for every remaining smaller index. It is a blue clique of size at least $|U|/g$.

All sets are nested by construction. At the moment $S_i$ is recorded, every selection so far occurred at an index $j\ge i$, where $d_j\le d_i$. Thus each selection retained at least a fraction $1/(4d_i)$ of the then current set. There are at most $r$ selections **in total**, and the colour-class step costs a factor of at most $g$ once. This proves the claim. Moreover, whenever $S_i$ is not a blue clique, at most $r-1$ selections have occurred by that index and hence $|S_i|\ge N/(4d_i)^{r-1}$.

## Embedding

Take $N=\lceil 4^{r+1}g M\rceil$. Embed the pieces in forward order, mapping $B_i$ into $S_i$. All earlier images lie in $S_i$ by nesting. We always have $|S_i|\ge 4p_i$, so if $S_i$ is a blue clique we may simply choose any $b_i$ unused vertices there. Otherwise remove the used vertices and the red neighbourhoods in $S_i$ of the images of the $a_i$ earlier neighbours. The number of remaining choices is at least

$$
|S_i|-p_i-a_i\frac{|S_i|}{4d_i}
\ge \frac34|S_i|-p_i
\ge A b_i^2,
$$

since in this case $|S_i|\ge N/(4d_i)^{r-1}\ge 4(p_i+A b_i^2)$. The clique hypothesis gives a blue $K_{b_i}$ among these choices. Any bijection from the piece to this clique supplies every required edge within the piece and to earlier pieces. This completes the proof.

## Consequences

**One deletion.** If deleting one vertex leaves a forest, all targets without isolated vertices satisfy the linear bound. In fact the clique hypothesis follows directly in this case. In a red $G$-free colouring every red neighbourhood avoids the forest and hence contains a blue clique of at least a $1/g$ fraction of its size, by the argument above. A red degree of at least $gt$ gives a blue $K_t$. Otherwise the red graph is properly colourable with $gt$ colours, so $gt^2$ vertices suffice.

Now order the vertices of $H$ by nonincreasing degree and take singleton pieces. At position $i$ every later degree, including the current one, is at most $2m/i$ by summing degrees. As $i\le 2m$, we obtain $d_i\le 2m/i$ and $d_i(i+A)\le 2m(1+A)$. This recovers the linear conclusion for this class.

**Several deletions.** For $r\ge 2$ the singleton version applies whenever the degrees in decreasing order satisfy $\deg_H(v_i)\le C(m/i)^{1/r}$ and $H$ has no isolated vertices. Indeed $d_i^r\le \max(1,C^r m/i)$ and $i\le 2m$. The partition version also allows a first piece of order $\sqrt m$ inducing an arbitrary graph, followed by pieces of order at most $\sqrt m$ with uniformly bounded earlier boundaries.

Here is a family illustrating why the varying boundary is useful. For $r\ge 2$ take vertices $1,\ldots,n$ and join each $i$ to its nearest

$$
\min\left(i-1,\left\lfloor(n/i)^{1/r}\right\rfloor\right)
$$

predecessors. There are at least $n-1$ edges and at most $n^{1/r}\sum_{i=1}^n i^{-1/r}=O_r(n)$ by integral comparison. In the displayed order, singleton pieces have $d_i\le (n/i)^{1/r}$, so the theorem applies.

In contrast, fix any positive integer $D$ and any constant $L>0$. For large $n$ no ordered partition of this graph into pieces of size at most $L\sqrt n$ has every earlier boundary at most $D$. To see this, the first $\lfloor n/(D+1)^r\rfloor$ vertices contain the $(D+1)$-st power of a path in their natural order. Deleting at most $D$ vertices leaves this path power connected, since successive surviving indices differ by at most $D+1$. Consider the last piece meeting this prefix. More than $D$ prefix vertices lie in earlier pieces. Removing its at most $D$ earlier boundary vertices would separate its prefix vertices from the surviving earlier prefix vertices inside the path power, a contradiction.

## Scope

The bound gives a sufficient condition for individual targets and families. For $r\ge 2$ the degree sum alone gives only $2m/i$ in the singleton argument. No partition bound for unrestricted targets is proved here, so the general implication in problem 568 remains unresolved by this argument. For background on Ramsey size-linear graphs and results for specific fixed graphs, see D. Bradač, L. Gishboliner and B. Sudakov, [On Ramsey Size-Linear Graphs and Related Questions](https://doi.org/10.1137/22M1481713), SIAM Journal on Discrete Mathematics 38 (2024), 225–242.
