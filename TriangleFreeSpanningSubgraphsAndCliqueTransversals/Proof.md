# Triangle-free spanning subgraphs and clique transversals

## 0. Setting

All graphs are finite and simple. A clique is *nontrivial* if it has at least two vertices. For a graph $G$ on $n$ vertices let $\tau(G)$ be the least size of a vertex set meeting every nontrivial maximal clique of $G$ (maximal with respect to inclusion). Call $S\subseteq V(G)$ *free* if it contains no nontrivial maximal clique of $G$, and let $\beta(G)$ be the largest size of a free set. A set is free if and only if its complement meets every nontrivial maximal clique, so
$$\beta(G)=n-\tau(G).$$

Let $R(3,k)$ be the Ramsey number and
$$H(n)=\max\{k:\ R(3,k)\le n\},$$
the largest $k$ such that every triangle-free graph on $n$ vertices has an independent set of size $k$. Since $R(3,k+1)>R(3,k)$, we have $H(R(3,k))=k$.

**Problem (Erdős–Gallai; Erdős problem 151).** Is $\tau(G)\le n-H(n)$, that is, $\beta(G)\ge H(n)$, for every graph $G$ on $n$ vertices?

We call a graph $G$ with $\beta(G)<H(|V(G)|)$ a *counterexample*. For a vertex $v$, $N(v)$ is its neighbourhood, $d(v)=|N(v)|$, and $P_v$ is the graph $G[N(v)]$ with its isolated vertices removed. Let $t(v)$ be the least size of a set $D\subseteq N(v)$ meeting every maximal clique of $G[N(v)]$, where an isolated vertex of $G[N(v)]$ counts as a one-vertex maximal clique.

**Lemma 0.1.**
1. A subset of a free set is free.
2. If $U\subseteq V(G)$ then $\beta(G[U])\le\beta(G)$.
3. $\beta(G)\ge\alpha(G)$ and $\beta(G)\ge\Delta(G)$.
4. $t(v)=d(v)-\beta(P_v)$.
5. If some graph is a counterexample, then some graph on exactly $R(3,k)$ vertices, for some $k$, has $\beta\le k-1$; any such graph has maximum degree at most $k-1$.

*Proof.* (1) is clear. (2) Let $S\subseteq U$ be free in $G[U]$ and suppose $C\subseteq S$ is a nontrivial maximal clique of $G$. Then $C$ is a clique of $G[U]$, and it is maximal there because a larger clique of $G[U]$ would be a larger clique of $G$. This contradicts freeness of $S$ in $G[U]$; so $S$ is free in $G$.

(3) An independent set contains no nontrivial clique. The set $N(v)$ contains no maximal clique, since every clique inside $N(v)$ extends by $v$.

(4) A set $D\subseteq N(v)$ meets every maximal clique of $G[N(v)]$ if and only if it contains every isolated vertex of $G[N(v)]$ and meets every nontrivial maximal clique of $P_v$ (the nontrivial maximal cliques of $G[N(v)]$ and of $P_v$ coincide). Hence $t(v)=(d(v)-|V(P_v)|)+\tau(P_v)=d(v)-\beta(P_v)$.

(5) Let $G$ have $n$ vertices and $\beta(G)<H(n)=:k$. Then $n\ge R(3,k)$; let $U$ be any set of $R(3,k)$ vertices. By (2), $\beta(G[U])\le\beta(G)\le k-1<k=H(R(3,k))$. By (3), such a graph has $\Delta\le\beta\le k-1$. ∎

## 1. A criterion via triangle-free spanning subgraphs

**Theorem 1.1.** Let $F$ be a triangle-free spanning subgraph of $G$ that contains an edge of every nontrivial maximal clique of $G$. Then $\beta(G)\ge\alpha(F)\ge H(n)$.

*Proof.* Let $I$ be an independent set of $F$. If $I$ contained a nontrivial maximal clique $C$ of $G$, then $I$ would contain the $F$-edge lying inside $C$, which is impossible. So $I$ is free and $\beta(G)\ge\alpha(F)$. Since $F$ is triangle-free on $n\ge R(3,H(n))$ vertices, $\alpha(F)\ge H(n)$. ∎

Say that $G\to(3,3)^e$ if every colouring with colours red and blue of $E(G)$ has a monochromatic triangle, and $G\not\to(3,3)^e$ otherwise.

**Corollary 1.2.** If $G\not\to(3,3)^e$, then $\beta(G)\ge H(n)$. Equivalently, every counterexample satisfies $G\to(3,3)^e$.

*Proof.* Fix a colouring with colours red and blue of $E(G)$ without monochromatic triangles, and let $E_0$ be the set of edges of $G$ lying in no triangle of $G$. Put $F=(V(G),\ \mathrm{red}\cup E_0)$.

- $F$ is triangle-free. A triangle of $F$ is a triangle of $G$, so none of its edges is in $E_0$; it would then be a red triangle.
- $F$ meets every nontrivial maximal clique $C$. If $|C|=2$, then $C$ is an edge in no triangle, so it lies in $E_0$. If $|C|\ge3$, then $C$ contains a triangle, and this triangle has a red edge.

Now apply Theorem 1.1. ∎

**Corollary 1.3 ($K_4$-free graphs).** Let $G$ be $K_4$-free. Then a subgraph $F$ as in Theorem 1.1 exists if and only if $G\not\to(3,3)^e$. In particular a $K_4$-free counterexample satisfies $G\to(3,3)^e$.

*Proof.* "If" is the proof of Corollary 1.2. Conversely let $F$ be as in Theorem 1.1, and colour the edges of $F$ red and the other edges blue. There is no red triangle, as $F$ is triangle-free. Since $G$ is $K_4$-free, every triangle of $G$ is a maximal clique, so it contains an edge of $F$, which is red. Hence there is no blue triangle either. ∎

$K_4$-free graphs $G$ with $G\to(3,3)^e$ exist by Folkman's theorem [Fo], so Corollary 1.3 does not by itself settle the $K_4$-free case.

**Corollary 1.4 (vertex partitions).** Suppose $V(G)=A\sqcup B$ such that no maximal clique of size at least $3$ lies inside $A$ or inside $B$. Then $\beta(G)\ge H(n)$. In particular $\beta(G)\ge H(n)$ whenever $\chi(G)\le4$, hence for every planar graph and for every perfect graph with clique number at most $4$.

*Proof.* Let $E_0$ be as above and let $F$ consist of the edges between $A$ and $B$ together with $E_0$. A triangle of $F$ is a triangle of $G$, so it avoids $E_0$ and uses only $A$–$B$ edges, which is impossible since the $A$–$B$ edges form a bipartite graph. A maximal clique of size $2$ is an edge of $E_0$. A maximal clique $C$ of size at least $3$ meets both $A$ and $B$ by hypothesis, so it contains an $A$–$B$ edge. Theorem 1.1 applies.

If $\chi(G)\le4$, take a proper colouring with colours $1,2,3,4$, let $A$ be the vertices of colours $1,2$ and $B$ those of colours $3,4$. A clique of size at least $3$ uses at least three colours, so it is not inside $A$ or inside $B$. Planar graphs are $4$-colourable by the Four Colour Theorem [AH], and a perfect graph has $\chi=\omega$. ∎

**Remark 1.5.** For every graph, $\beta(G)=\max\alpha(F)$, the maximum taken over all spanning subgraphs $F$ containing an edge of every nontrivial maximal clique. Indeed "$\ge$" is the first half of the proof of Theorem 1.1. For "$\le$", let $S$ be a maximum free set and let $F$ be $G$ with the edges inside $S$ deleted. Then $S$ is independent in $F$, and every nontrivial maximal clique $C$ has a vertex $x\notin S$; an edge from $x$ to another vertex of $C$ is in $F$. So the problem asks whether some such $F$ may in addition be chosen triangle-free, at no cost in the bound $H(n)$.

## 2. A Rado-type colouring lemma and graphs with few triangles per edge

A family $\mathcal F$ of $3$-element subsets of a set $X$ is *connected* if the graph on $\mathcal F$ in which two members are adjacent when they intersect is connected. Write $\bigcup\mathcal F$ for the union of its members.

**Lemma 2.1.** Let $\mathcal H$ be a finite family of $3$-element subsets of a set $X$ such that every nonempty connected subfamily $\mathcal F\subseteq\mathcal H$ satisfies $|\bigcup\mathcal F|\ge|\mathcal F|+1$. Then there is a colouring $X\to\{1,2\}$ under which no member of $\mathcal H$ is monochromatic.

*Proof.* Consider the graphic matroid $M$ of the complete graph on $X$: its ground set is the set of pairs from $X$, and a set of pairs is independent if it forms a forest. For $e\in\mathcal H$ let $A_e$ be the set of the three pairs inside $e$. For a subfamily $\mathcal J\subseteq\mathcal H$, the pairs in $\bigcup_{e\in\mathcal J}A_e$ form a graph whose vertex set is $\bigcup\mathcal J$ and whose connected components are exactly the vertex sets $\bigcup\mathcal J_1,\dots,\bigcup\mathcal J_c$ of the connected components $\mathcal J_1,\dots,\mathcal J_c$ of $\mathcal J$; these vertex sets are pairwise disjoint. Hence its rank is
$$r\Bigl(\bigcup_{e\in\mathcal J}A_e\Bigr)=\sum_{i=1}^{c}\bigl(|\textstyle\bigcup\mathcal J_i|-1\bigr)\ \ge\ \sum_{i=1}^c|\mathcal J_i|=|\mathcal J|.$$
By Rado's theorem [Ra] (Hall's theorem for matroids), the family $(A_e)_{e\in\mathcal H}$ has an independent transversal: distinct pairs $p_e\in A_e$ forming a forest. A forest is bipartite; colour its vertices properly with two colours, and colour the remaining points of $X$ arbitrarily. Every $e\in\mathcal H$ contains the pair $p_e$, whose ends have different colours. ∎

For a graph $G$, let $\mathcal T(G)$ be the family of edge sets of triangles of $G$, viewed as $3$-element subsets of $E(G)$. A colouring of $E(G)$ with two colours having no monochromatic triangle is exactly a colouring of $E(G)$ under which no member of $\mathcal T(G)$ is monochromatic.

**Theorem 2.2.** If every edge of $G$ lies in at most two triangles, then $G\not\to(3,3)^e$, and hence $\beta(G)\ge H(n)$.

*Proof.* Let $\mathcal J\subseteq\mathcal T(G)$ be nonempty with $U=\bigcup\mathcal J$. Counting incidences, $3|\mathcal J|=\sum_{e\in U}d_{\mathcal J}(e)\le2|U|$, where $d_{\mathcal J}(e)$ is the number of members of $\mathcal J$ containing $e$. So $|U|\ge\frac32|\mathcal J|\ge|\mathcal J|+1$ when $|\mathcal J|\ge2$, and $|U|=3$ when $|\mathcal J|=1$. Lemma 2.1 gives the colouring, and Corollary 1.2 gives the bound. ∎

Call a connected component $\mathcal K$ of $\mathcal T(G)$ *closed* if every edge of $G$ lying in a member of $\mathcal K$ lies in exactly three triangles of $G$.

**Proposition 2.3.** Suppose every edge of $G$ lies in at most three triangles. Then $G\not\to(3,3)^e$ if and only if, for every closed component $\mathcal K$ of $\mathcal T(G)$, the edges covered by $\mathcal K$ can be coloured with two colours so that no triangle of $\mathcal K$ is monochromatic. If this holds, $\beta(G)\ge H(n)$.

*Proof.* "Only if" is clear. Distinct components of $\mathcal T(G)$ cover disjoint sets of edges, so colourings of the components can be combined. Let $\mathcal H$ be the union of the components that are not closed. We claim $\mathcal H$ satisfies the hypothesis of Lemma 2.1. Let $\mathcal J\subseteq\mathcal H$ be nonempty and connected, with $U=\bigcup\mathcal J$. Then $3|\mathcal J|=\sum_{e\in U}d_{\mathcal J}(e)\le3|U|$. If $|U|=|\mathcal J|$, every $e\in U$ lies in three members of $\mathcal J$, which are then all triangles of $G$ containing $e$. So every triangle of $G$ sharing an edge with a member of $\mathcal J$ is in $\mathcal J$; as $\mathcal J$ is connected, $\mathcal J$ is a whole component of $\mathcal T(G)$, and it is closed. This contradicts $\mathcal J\subseteq\mathcal H$. Hence $|U|\ge|\mathcal J|+1$, Lemma 2.1 colours $\mathcal H$, and the closed components are coloured by assumption. The last sentence is Corollary 1.2. ∎

For example $K_5$ is closed (every edge lies in exactly three triangles), and colouring the edges of two edge-disjoint $5$-cycles of $K_5$ red and blue gives a colouring with no monochromatic triangle.

## 3. Deletion lemmas and minimal counterexamples

For each vertex $w$ fix a set $D_w\subseteq N(w)$ with $|D_w|=t(w)$ meeting every maximal clique of $G[N(w)]$ (isolated vertices of $G[N(w)]$ count as one-vertex cliques). If $C$ is a nontrivial maximal clique of $G$ containing $w$, then $C\setminus\{w\}$ is a maximal clique of $G[N(w)]$, so $D_w\cap C\neq\emptyset$.

**Lemma 3.1 (independent sets).** Let $W$ be an independent set of $G$ and $G'=G-W-\bigcup_{w\in W}D_w$. Then $\beta(G)\ge|W|+\beta(G')$.

*Proof.* Note $D_w\cap W=\emptyset$ since $W$ is independent. Let $S$ be a free set of $G'$; we show $S\cup W$ is free in $G$. Let $C\subseteq S\cup W$ be a nontrivial maximal clique of $G$. As $W$ is independent, $|C\cap W|\le1$. If $C\cap W=\emptyset$, then $C\subseteq S$ is a clique of $G'$, maximal in $G'$ because it is maximal in $G$; this contradicts freeness of $S$. If $C\cap W=\{w\}$, then $C$ meets $D_w$, but $C\setminus\{w\}\subseteq S$ and $S\cap D_w=\emptyset$, a contradiction. ∎

**Lemma 3.2 (adjacent pairs).** Let $va$ be an edge lying in a triangle. Let $M$ be a maximum free set of $P_v$ with $a\in M$, and put $D_v^{M}=N(v)\setminus M$. Let $D'_a=D_a\setminus\{v\}$. Then, with $G'=G-\{v,a\}-D^M_v-D'_a$,
$$\beta(G)\ge2+\beta(G').$$
Moreover $|D^M_v|=t(v)$ and $|D'_a|\le t(a)$.

*Proof.* First, $a\in V(P_v)$ because $va$ lies in a triangle. $|D_v^M|=d(v)-\beta(P_v)=t(v)$ by Lemma 0.1(4). The set $D_v^M$ contains every isolated vertex of $G[N(v)]$ and meets every nontrivial maximal clique of $P_v$, because $M$ is free in $P_v$; so it meets every maximal clique of $G[N(v)]$. Also $D'_a$ meets every maximal clique of $G[N(a)]$ not containing $v$.

Let $S$ be free in $G'$ and let $C\subseteq S\cup\{v,a\}$ be a nontrivial maximal clique of $G$.
- If $v,a\notin C$: $C\subseteq S$ is a maximal clique of $G'$, a contradiction.
- If $v\in C$, $a\notin C$: $C\setminus\{v\}\subseteq S$ is a maximal clique of $G[N(v)]$, so it meets $D_v^M$, which is disjoint from $S$; a contradiction.
- If $a\in C$, $v\notin C$: $C\setminus\{a\}\subseteq S$ is a maximal clique of $G[N(a)]$ not containing $v$, so it meets $D'_a$; a contradiction.
- If $v,a\in C$: since $va$ lies in a triangle, $\{v,a\}$ is not a maximal clique, so $|C|\ge3$. Then $C'=C\setminus\{v\}$ is a maximal clique of $G[N(v)]$ with $|C'|\ge2$, hence a nontrivial maximal clique of $P_v$, so $C'\not\subseteq M$. Since $a\in M$, some vertex of $C'\setminus\{a\}\subseteq S$ lies in $D^M_v$; a contradiction.

So $S\cup\{v,a\}$ is free in $G$. ∎

Lemma 3.1 with $|W|=1$ is the familiar estimate $\beta(G)\ge1+\beta(G-v-D_v)$.

**Proposition 3.3 (minimal counterexamples).** Suppose counterexamples exist, let $G$ be one with the least number $n_0$ of vertices, and let $k=H(n_0)\ge3$. Then:
1. $n_0=R(3,k)$, $\beta(G)\le k-1$ and $\Delta(G)\le k-1$;
2. $t(v)\ge n_0-R(3,k-1)$ for every vertex $v$;
3. $t(u)+t(w)\ge n_0-1-R(3,k-2)$ for all non-adjacent $u\neq w$;
4. $t(v)+t(a)\ge n_0-1-R(3,k-2)$ whenever $va$ is an edge lying in a triangle and $a$ lies in some maximum free set of $P_v$;
5. the vertices $v$ with $2t(v)\le n_0-2-R(3,k-2)$ form a clique.

*Proof.* First, $k\ge3$: if $H(n)=1$ then $n\ge1$ and $\beta\ge\alpha\ge1$; if $H(n)=2$ then $n\ge3$, and either $\alpha\ge2$ or $G=K_n$ with $\beta(K_n)=n-1\ge2$. (1) By Lemma 0.1(5) and minimality, $n_0=R(3,k)$; the rest is Lemma 0.1(3). Every graph with fewer than $n_0$ vertices is not a counterexample.

(2) $G'=G-v-D_v$ has $n_0-1-t(v)$ vertices. If this were at least $R(3,k-1)$, then $\beta(G')\ge H(|V(G')|)\ge k-1$, and Lemma 3.1 would give $\beta(G)\ge k$, contrary to (1).

(3) Here $u\notin D_w$ and $w\notin D_u$. The graph $G'=G-\{u,w\}-D_u-D_w$ has at least $n_0-2-t(u)-t(w)$ vertices. If this were at least $R(3,k-2)$, Lemma 3.1 with $W=\{u,w\}$ would give $\beta(G)\ge2+(k-2)=k$.

(4) The same argument with Lemma 3.2, since $|G'|\ge n_0-2-t(v)-t(a)$.

(5) If two such vertices were non-adjacent, their $t$-values would sum to at most $n_0-2-R(3,k-2)$, contradicting (3). ∎

## References

- [AH] K. Appel and W. Haken, Every planar map is four colorable, Illinois J. Math. 21 (1977), 429–567 (with J. Koch).
- [EGT] P. Erdős, T. Gallai and Zs. Tuza, Covering the cliques of a graph with vertices, Discrete Math. 108 (1992), 279–289.
- [Fo] J. Folkman, Graphs with monochromatic complete subgraphs in every edge coloring, SIAM J. Appl. Math. 18 (1970), 19–24.
- [Ra] R. Rado, A theorem on independence relations, Quart. J. Math. Oxford 13 (1942), 83–89.
