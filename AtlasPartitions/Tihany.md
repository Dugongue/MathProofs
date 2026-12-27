# Tihany partitions when stable triples intersect

**Theorem.** Let $G$ be a finite simple graph with $\chi(G)=k>\omega(G)$. If no two stable triples (independent sets of size three) are disjoint then for every $2\le s\le t$ with $s+t=k+1$ there is a partition into induced subgraphs requiring at least $s$ and $t$ colors.

The unrestricted [Erdős–Lovász Tihany conjecture](https://arxiv.org/abs/2607.20376) remains open here. The independence-number-two case is due to [Balogh, Kostochka, Prince and Stiebitz](https://www.sciencedirect.com/science/article/pii/S0012365X08006523). We reproduce the edge argument from the Graph Theory LLM Proofs project, *Double-critical graph conjecture*, Phase 2, November 2026. The issue at larger sizes is to force several simultaneous singleton colors.

## Reduction

Induct on order. We may assume vertex criticality, since we can work inside an induced subgraph of the same chromatic number and distribute the extra vertices arbitrarily. Thus minimum degree is at least $k-1$. We may assume connected complement. Otherwise $G$ is a complete join, with some factor of chromatic number $h$ exceeding its clique number by additivity. Apply induction in that factor to $s'=\max(2,h+1-t)$ and $t'=h+1-s'$, interchanging them if necessary. Both are at least two, $s'\le s$ and $t'\le t$. Divide an optimal coloring of the other factors into groups of $s-s'$ and $t-t'$ colors. Each induces exactly that many colors by optimality, so joining corresponding sides works.

We use Gallai's theorem that a vertex-critical graph of chromatic number $h$ with connected complement has order at least $2h-1$. Thus $n=|V(G)|\ge2k-1$.

## Edge case

If $s=2$ and splitting fails, deleting both ends of each edge leaves exactly $k-2$ colors. For any maximal stable set $J$, the graph $G-J$ has chromatic number $k-1$ by criticality and is itself vertex-critical. Each remaining vertex has a neighbor in $J$, so this follows by deleting the pair.

In $F=\overline G$ no edge $ab$ has $N_F[a]\subseteq N_F[b]$, since then $b$ could take the color of $a$ in $G-b$. On a longest induced path $v_0,\ldots,v_m$ in $F$ choose a neighbor of $v_0$ outside $N_F[v_1]$. It must hit the path again or it extends the path. Its first further contact yields an induced cycle of length at least four.

Choose nonconsecutive $x,y$ on this cycle. In a $(k-2)$-coloring of $G-\{x,y\}$ some class has size at least three by the order bound. Both endpoints see this class in $G$, since otherwise one could take its color and the other a fresh color. Extend it to a maximal stable set $J$ excluding both. The clique $J$ in $F$ cannot meet the interiors of both cycle arcs between $x,y$ since these are anticomplete. Thus $x,y$ remain in one component of $F-J$.

Each component of $F-J$ induces a critical join factor in $G-J$. In the factor containing $x,y$, of chromatic number $h$, the inherited coloring after deleting $x,y$ uses at most $h-2$ colors. Indeed deleting $J$ erased a whole class and the other factors need $k-1-h$ disjoint colors. By Gallai this leaves at least $2h-3$ vertices on $h-2$ colors, forcing another stable triple disjoint from $J$.

## Forcing a clique for larger sizes

Take $s\ge3$. Put $a=\alpha(G)$. By the known case and the packing hypothesis assume $3\le a\le5$. Fix a stable $I$ of size $a$ and put $R=G-I$. Then $\chi(R)=k-1$ and $\alpha(R)\le2$. A $q$-colorable induced subgraph has at most $2q+a-2$ vertices since only one class can have size above two. Thus $2t+a-3$ vertices suffice for the second side.

Suppose $\omega(G)<s$. Choose a critical induced subgraph $R_0$ of $R$ of chromatic number $k-1$. Write $c$ for its number of complementary components. Each is a critical join factor, and one of chromatic number $h$ has exactly $2h-1$ vertices by Gallai and coloring after deleting one vertex. Thus
$$
 n_0=|R_0|=2(k-1)-c,\qquad c\le\omega(R_0)\le s-1.
$$
We have $n_0\ge3s-3$ and $n_0\le n-a$, so $r=\max(1,2k+a-2-n)\le c$.

Choose one vertex from each of $r$ different factors. They form a clique. The nonneighbors in $R_0$ of each selected vertex, excluding itself, lie in its own factor and form a clique because $\alpha(R_0)\le2$. Across the factors these cliques join completely. Thus at most $s-1$ vertices are excluded from the common neighborhood besides the $r$ chosen vertices. At least $2s-2-r\ge2(s-r)-1$ common neighbors remain.

Take the chosen clique and exactly $2(s-r)-1$ common neighbors in $R_0$. The neighbors require at least $s-r$ colors disjoint from the clique palette. This side has size $2s-r-1$, leaving
$$
 n-2s+r+1\ge2t+a-3
$$
as required.

## When an $s$-clique exists

If $s\ge a$, deleting the clique leaves at least $2t+a-3$ vertices. Only three cases remain. Observe that when $a\ge4$ every stable triple meets $I$ at least $a-2$ times, since otherwise three unused members of $I$ give a disjoint triple.

* For $a=4,s=3$ there is a vertex $x$ common to all stable four-sets. Indeed two such sets meet in at least three vertices or there are disjoint triples. If two sets differ, write them as a common triple with alternative fourth vertices $u,v$. These alternatives are adjacent since $a=4$. Any further four-set missing a member of the common triple would therefore need both $u,v$, impossible. Choose $x$ in the common triple, or arbitrarily in $I$ if unique. Its neighborhood lies in $R$ and has at least four vertices, so contains an edge. Removing the resulting triangle leaves independence number at most three and at least $2t$ vertices, sufficient by the same class count.
* For $a=5,s=4$ every stable triple lies in $I$. Choose $x\in I$. Its neighborhood in $R$ has at least six vertices and contains a triangle by $R(3,3)=6$ (the Ramsey number). Remove the resulting four-clique. The remainder has independence number at most four and at least $2t+1$ vertices, sufficient again.
* For $a=5,s=3$ every vertex of $R$ misses at most one vertex of $I$ since every stable triple lies in $I$. Thus every edge $yz$ of $R$ forms a triangle with some $x\in I$. Failure of the split implies $\chi(R-\{y,z\})\le t-1=k-3$ for every such edge. But $\chi(R)=k-1$, so the independence-number-two theorem applied at sizes $2,k-2$ forces $\omega(R)=k-1$ (the complete case is immediate). Let $L$ be such a clique. Each $x\in I$ misses some vertex of $L$ since $\omega(G)<k$. Choose any $x$ and let $D$ be its missed set there. Since these missed sets are pairwise disjoint and $|L|=k-1$, a smallest missed set has size at most $(k-1)/5$. If every missed set has size at least two then $k\ge11$, so every vertex of $R$ has a neighbor in $R$ by minimum degree. No edge of $R$ can meet a vertex outside $L$, since deleting it leaves at least $k-2$ clique vertices. Hence $R=L$, contradicting the degree requirement on $I$. Otherwise some $x$ misses exactly one clique vertex $y$. Choose a clique edge $yz$. Complete it to a triangle with a member of $I$ other than $x$. The remaining clique together with $x$ has size $k-2=t$, giving the split.

This proves the theorem.

## A bound for larger packings

There is a further sufficient condition for a graph with several disjoint stable triples. Assume here that $G$ is vertex-critical with connected complement, as well as $\chi(G)=k>\omega(G)$ and $2\le s\le t$, $s+t=k+1$. Let
$$
 Q=\max\sum_{i=1}^h(|I_i|-2)
$$
over disjoint stable sets of size at least three, allowing the empty family. Among maximizers minimize $h$. Then the prescribed split exists whenever
$$
 s\ge\max(Q+2,2h).
$$
If $\omega(G)<s$, only $s\ge2h$ is needed. In particular, if the maximum packing of disjoint stable triples has size $b$, then $s\ge3b+2$ suffices. Indeed $h\le b$ and $|I|-2\le3\lfloor |I|/3\rfloor$.

For the proof, any induced subgraph colorable with $t-1$ colors has order at most $2(t-1)+Q$. When there is an $s$-clique, its removal leaves at least $2k-1-s=2t+s-3$ vertices, enough if $s\ge Q+2$.

Otherwise delete the maximizing family. The remainder has independence number at most two by maximality of $Q$, and chromatic number at least $k-h$. Take a critical induced subgraph $R_0$ of that same remaining chromatic number. As before, with $c$ complementary components,
$$
 c\le s-1,\qquad n_0\ge 2(k-h)-c,\qquad n\ge n_0+Q+2h\ge2k+Q-c .
$$
Choose one vertex from every component. They form a clique of size $c$ whose excluded nonneighbors in $R_0$ form a clique of size at most $s-1$ by the previous argument. The number of common neighbors is at least
$$
 n_0-c-(s-1)\ge 3s-1-2h-2c\ge 2(s-c)-1.
$$
Adjoin exactly $2(s-c)-1$ common neighbors to the clique. This forces at least $s$ colors and leaves at least $2k+Q-c-(2s-c-1)=2t+Q-1$ vertices, proving the claim.

In a counterexample of minimum order across all splits the criticality and complement assumptions follow by the initial reduction. Such a counterexample must therefore have at least two disjoint stable triples and strictly more than $(s-2)/3$ of them in a maximum packing. The unrestricted case remains open.
