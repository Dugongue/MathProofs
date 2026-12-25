# Induced trees, connectivity and Hamiltonian paths

## 1. Setting

All graphs are finite and simple. For a graph $G$ on $n$ vertices:

* $\operatorname{tree}(G)$ is the largest order of an induced subgraph of $G$ that is a tree;
* $\kappa(G)$ is the vertex connectivity: the least size of a set $Z$ with $G-Z$ disconnected, and $\kappa(K_n)=n-1$;
* $\alpha(G)$ is the independence number, $\delta(G)$ the minimum degree, and $c(H)$ the number of components of $H$;
* $G$ is *traceable* if it has a Hamiltonian path.

A set $S\subseteq V(G)$ is *scattering* if $c(G-S)\ge |S|+2$. A traceable graph has no scattering set, since deleting $S$ cuts a Hamiltonian path into at most $|S|+1$ pieces.

**Conjecture 199 of Graffiti.pc** (DeLaViña, *Written on the Wall II*). If $G$ is connected, $n\ge 2$, and $\operatorname{tree}(G)\le\kappa(G)+2$, then $G$ is traceable.

A *counterexample* is a connected non-traceable graph with $n\ge2$ and $\operatorname{tree}(G)\le\kappa(G)+2$. Note that an induced tree on $t$ vertices contains induced trees on every smaller number of vertices (delete leaves), so $\operatorname{tree}(G)\le t$ means that no induced tree has $t+1$ vertices.

We use three published results.

* **[CE]** (Chvátal–Erdős, path version.) If $\alpha(G)\le\kappa(G)+1$, then $G$ is traceable.
* **[S]** (Seinsche.) If $G$ has at least two vertices and no induced $P_4$, then $G$ or its complement is disconnected.
* **[MM]** (Moon–Moser.) A bipartite graph with both parts of size $N$ and minimum degree greater than $N/2$ is Hamiltonian.

## 2. The case $\operatorname{tree}(G)\le 3$

**Theorem 1.** Every connected graph $G$ with $n\ge 2$ and $\operatorname{tree}(G)\le 3$ is traceable. Consequently Conjecture 199 holds for all graphs with $\kappa(G)\le 1$.

*Proof.* The trees on four vertices are $P_4$ and $K_{1,3}$, so $G$ has neither as an induced subgraph. As $G$ is connected and $P_4$-free, [S] says that its complement is disconnected: $V=V_1\sqcup V_2$ with $V_1,V_2$ nonempty and every $V_1$–$V_2$ pair adjacent. An independent set cannot meet both $V_1$ and $V_2$. If an independent set $J$ of size $3$ lay in $V_1$, any vertex of $V_2$ together with $J$ would induce $K_{1,3}$; similarly for $V_2$. Hence $\alpha(G)\le 2\le\kappa(G)+1$, and [CE] applies.

For the consequence: a connected graph with $n\ge 2$ has $\kappa\ge 1$, and if $\kappa=1$ the hypothesis of the conjecture gives $\operatorname{tree}(G)\le 3$. ∎

## 3. Scattering sets

Let $S$ be a set with $c(G-S)=m$ and components $C_1,\dots,C_m$ of $G-S$, where $m\ge 2$. For a component $C$, $N(C)\subseteq S$ and $G-N(C)$ separates $C$ from the other components, so $|N(C)|\ge\kappa(G)$. For $v\in S$ let $T(v)$ be the set of components adjacent to $v$ and $t(v)=|T(v)|$. Counting incidences, $\sum_{v\in S}t(v)=\sum_{j}|N(C_j)|$.

**Lemma 2.** If $c(G-S)\ge |S|+2$ and $|S|\le 2\kappa(G)-1$, then $\operatorname{tree}(G)\ge\kappa(G)+3$.

*Proof.* Write $k=\kappa(G)$ and $m=c(G-S)$. Then $\sum_v t(v)=\sum_j|N(C_j)|\ge km\ge k(|S|+2)$. If $t(v)\le k+1$ for all $v\in S$, then $k(|S|+2)\le (k+1)|S|$, i.e. $|S|\ge 2k$, a contradiction. So some $v\in S$ touches $k+2$ components; one neighbour of $v$ in each of them gives, with $v$, an induced $K_{1,k+2}$. ∎

The complete bipartite graph $K_{k,k+2}$ (with $S$ the smaller side) shows that Lemma 2 is sharp.

**Theorem 3.** Let $G$ be connected, not complete, with $\kappa(G)=k\ge 1$ and $\operatorname{tree}(G)\le k+2$. Then every $S\subseteq V(G)$ with $|S|\le 2k+3$ satisfies $c(G-S)\le |S|+1$.

*Proof.* Suppose $S$ has $s=|S|\le 2k+3$ and $m=c(G-S)\ge s+2$, with components $C$ of $G-S$ and $d_C=|N(C)|$. Then $k\le d_C\le s$. Call $u,w\in S$ *linked* if $u\sim w$ or $T(u)\cap T(w)\ne\varnothing$, and let $L$ be the graph on $S$ whose edges are the linked pairs.

*Step 1 (local bounds).* (a) $t(v)\le k+1$ for every $v\in S$: otherwise one neighbour of $v$ in each of $k+2$ components gives an induced $K_{1,k+2}$.

(b) If $u\ne w$ are linked, then $|T(u)\triangle T(w)|\le k$. For each $C\in T(u)\triangle T(w)$ choose $r_C\in C$ adjacent to the one of $u,w$ that touches $C$; it is not adjacent to the other, which does not touch $C$. Distinct $r_C$ lie in distinct components and are non-adjacent. If $u\sim w$, then $\{u,w\}\cup\{r_C\}$ induces a double star on $2+|T(u)\triangle T(w)|$ vertices. If $u\not\sim w$, they have a common component $C_0$; let $Q$ be a shortest $u$–$w$ path in $G[C_0\cup\{u,w\}]$. It is an induced path of $G$ with at least $3$ vertices, its interior lies in $C_0$, and each $r_C$ (with $C\ne C_0$) is adjacent to exactly one endpoint of $Q$ and to nothing else in $Q$. So $Q\cup\{r_C\}$ induces a tree on at least $3+|T(u)\triangle T(w)|$ vertices. In both cases the bound $\operatorname{tree}(G)\le k+2$ gives $|T(u)\triangle T(w)|\le k$. Consequently, for linked $u,w$,
$$|T(u)\cap T(w)|=\tfrac12\bigl(t(u)+t(w)-|T(u)\triangle T(w)|\bigr)\ge\tfrac12\bigl(t(u)+t(w)-k\bigr).$$

*Step 2 (a transitivity).* If $u$ and $w$ are both linked to $v$ and $t(u)+t(w)\ge 2k+1$, then $u$ and $w$ are linked. Indeed, $T(u)\cap T(v)$ and $T(w)\cap T(v)$ are subsets of $T(v)$, so
$$|T(u)\cap T(w)|\ge|T(u)\cap T(v)|+|T(w)\cap T(v)|-t(v)\ge\tfrac12\bigl(t(u)+t(w)\bigr)-k>0 .$$

*Step 3 ($L$ is connected).* If $S=S_1\sqcup S_2$ with no linked pair across, then there is no edge between $S_1$ and $S_2$, and no component touches both. Every component touches $S$ (as $d_C\ge k\ge1$). So $V$ splits into $S_1$ with the components touching it, and $S_2$ with the components touching it, with no edges between the two parts; both are nonempty, contradicting connectivity.

*Step 4 (deficiency).* Put $\operatorname{def}(v)=k+1-t(v)\ge 0$ and $D=\sum_{v\in S}\operatorname{def}(v)$. Then $km\le\sum_C d_C=\sum_v t(v)=(k+1)s-D$, and $m\ge s+2$ gives
$$D\le s-2k .$$
In particular $s\ge 2k$, and $D\le 3$ because $s\le 2k+3$.

*Step 5 (non-linked pairs).* Let $u,w\in S$ be non-linked and let $u=p_0,p_1,\dots,p_r=w$ be a shortest path in $L$ (Step 3), so $r\ge 2$. For $1\le i\le r-1$, the vertices $p_{i-1},p_{i+1}$ are non-linked with the common $L$-neighbour $p_i$, so by Step 2, $t(p_{i-1})+t(p_{i+1})\le 2k$, i.e. $\operatorname{def}(p_{i-1})+\operatorname{def}(p_{i+1})\ge 2$. If $r\ge 3$, applying this for $i=1,2$ to the four distinct vertices $p_0,\dots,p_3$ gives $D\ge 4$, which is excluded. Hence $r=2$ and $\operatorname{def}(u)+\operatorname{def}(w)\ge 2$.

Let $\mathrm{NL}$ be the set of non-linked pairs. We claim $|\mathrm{NL}|\le s-1$. If some vertex $v_0$ has $\operatorname{def}(v_0)\ge 2$, it is unique and all other deficiencies sum to at most $1$, so every pair with deficiency sum $\ge 2$ contains $v_0$: at most $s-1$ pairs. If all deficiencies are at most $1$, at most three vertices have deficiency $1$, and the pairs with deficiency sum $\ge2$ are pairs among them: at most $3$ pairs, which is at most $s-1$ when $s\ge 4$. If $s\le 3$, then $L$ is connected on $s$ vertices, so it has at least $s-1$ edges and $|\mathrm{NL}|\le\binom s2-(s-1)\le s-1$. This proves the claim. Moreover, for a non-linked pair, $t(u)+t(w)-k=k+2-\operatorname{def}(u)-\operatorname{def}(w)\le k$.

*Step 6 (counting).* Let $g(d)=\dfrac ds+\dfrac{d(s-d)}{ks}$. Then $g(d)-1=\dfrac{(d-k)(s-d)}{ks}\ge 0$ for $k\le d\le s$, so
$$m\le\sum_C g(d_C)=\frac1s\sum_C d_C+\frac1{ks}\sum_C d_C(s-d_C).$$
Here $\sum_C d_C=(k+1)s-D$. Further, $d_C(s-d_C)$ is the number of pairs $\{u,w\}\subseteq S$ such that exactly one of $u,w$ touches $C$; hence $\sum_C d_C(s-d_C)=\sum_{\{u,w\}}|T(u)\triangle T(w)|$. For linked pairs $|T(u)\triangle T(w)|\le k$ (Step 1); for non-linked pairs $T(u)\cap T(w)=\varnothing$ and $|T(u)\triangle T(w)|=t(u)+t(w)=k+(t(u)+t(w)-k)$. Therefore
$$\sum_C d_C(s-d_C)\le k\binom s2+\sum_{\mathrm{NL}}\bigl(t(u)+t(w)-k\bigr)\le k\binom s2+k\,|\mathrm{NL}| .$$
Combining,
$$m\le (k+1)+\frac{s-1}2+\frac{|\mathrm{NL}|-D}{s}<k+2+\frac{s-1}{2}\le s+2,$$
using $|\mathrm{NL}|\le s-1<s$ and, in the last step, $s\ge 2k-1$. This contradicts $m\ge s+2$. ∎

## 4. Counterexamples

**Proposition 4.** Let $G$ be a counterexample with $\kappa(G)=k$. Then:

1. $k\ge 2$ and $\operatorname{tree}(G)\ge 4$;
2. $\delta(G)\ge k$ and $\alpha(G)\ge k+2\ge\operatorname{tree}(G)$;
3. no vertex has $k+2$ pairwise non-adjacent neighbours; in particular no vertex is adjacent to every vertex of a maximum independent set;
4. for every edge $uv$, every independent subset of $(N(u)\triangle N(v))\setminus\{u,v\}$ has at most $k$ vertices;
5. every induced path has at most $k+2$ vertices, so $\operatorname{diam}(G)\le k+1$;
6. every scattering set has at least $2k+4$ vertices.

*Proof.* (1) is Theorem 1. (2): $\delta\ge\kappa$ always, and $\alpha\le k+1$ would make $G$ traceable by [CE]. (3): $k+2$ pairwise non-adjacent neighbours of $v$ would give an induced $K_{1,k+2}$. (4): an independent set $J$ there, together with $u,v$, induces a double star on $|J|+2$ vertices. (5): an induced path is an induced tree, and a shortest path between two vertices at distance $\operatorname{diam}(G)$ is induced. (6) is Theorem 3, since $G$ is not complete. ∎

**Lemma 5 (a Hamiltonian path lemma).** Let $H$ be a bipartite graph with parts $I$ and $R$, $|I|=q+1$, $|R|=q\ge 3$. Suppose every vertex of $I$ is non-adjacent to at most one vertex of $R$, every vertex of $R$ is non-adjacent to at most two vertices of $I$, and at most one vertex of $R$ is non-adjacent to two vertices of $I$. Then $H$ has a Hamiltonian path.

*Proof.* Call $x\in I$ and $r\in R$ *partners* if they are non-adjacent. Each $x$ has at most one partner. Let $r_q\in R$ be a vertex with the largest number of partners and label the other vertices of $R$ as $r_1,\dots,r_{q-1}$; each of these has at most one partner. Label vertices of $I$ as follows: the partner of $r_j$ ($j\le q-1$), if it exists, receives the label $x_j$; the partners of $r_q$ (at most two) receive labels among $x_q,x_{q+1}$; the remaining vertices of $I$ receive the remaining labels from $x_1,\dots,x_{q+1}$. This is consistent because distinct vertices of $R$ have distinct partners. Now $r_j$ ($j\le q-1$) is adjacent to every $x_i$ with $i\ne j$, and $r_q$ is adjacent to every $x_i$ with $i\le q-1$. Hence
$$x_1\,r_q\,x_2\,r_1\,x_3\,r_2\,x_4\cdots x_q\,r_{q-1}\,x_{q+1}$$
is a Hamiltonian path: $r_q$ sits between $x_1$ and $x_2$, and $1,2\le q-1$ since $q\ge 3$; each $r_j$ with $j\le q-1$ sits between $x_{j+1}$ and $x_{j+2}$, and $j\notin\{j+1,j+2\}$. ∎

**Theorem 6 (order of a counterexample).** A counterexample with $\kappa(G)=k$ has $n\ge 2k+4$.

*Proof.* By Proposition 4, $k\ge 2$ and $\alpha\ge k+2$. Let $I$ be a maximum independent set and $R=V\setminus I$; $R\ne\varnothing$ since $G$ is connected and $n\ge 2$. If $|I|\ge|R|+2$, then $R$ is scattering, so $|R|\ge 2k+4$ by Proposition 4(6) and $n\ge 3k+6$. Otherwise $\alpha\le n-\alpha+1$, so $n\ge 2\alpha-1\ge 2k+3$.

Suppose $n=2k+3$. Then $2\alpha-1\le 2k+3$ gives $\alpha=k+2$ and $|R|=k+1$. Every $x\in I$ has $N(x)\subseteq R$ and $\deg x\ge k=|R|-1$, so $x$ is non-adjacent to at most one vertex of $R$. Every $r\in R$ has at most $k+1$ neighbours in $I$ by Proposition 4(3), so $r$ is non-adjacent to at least one vertex of $I$. The number of non-adjacent pairs $(x,r)\in I\times R$ is thus at most $|I|=k+2$ and at least $|R|=k+1$; hence every $r\in R$ is non-adjacent to at most two vertices of $I$, and at most one $r$ to two. Lemma 5 with $q=k+1\ge 3$ gives a Hamiltonian path of the bipartite graph between $I$ and $R$, which spans $G$. This contradicts non-traceability. ∎

**Corollary 7.** A counterexample $G$ satisfies $\kappa(G)\ge 2$, $\alpha(G)\ge\kappa(G)+2$, $n\ge 2\kappa(G)+4$, $\operatorname{diam}(G)\le\kappa(G)+1$, and has no scattering set with at most $2\kappa(G)+3$ vertices.

## 5. Split graphs

Let $G$ be a connected split graph, $V=S\sqcup X$ with $S$ a clique, $X$ independent, $|S|=s\ge 2$, $|X|=m\ge 2$ (the partition need not be maximal). For $v\in S$ put $A(v)=N(v)\cap X$, and for $x\in X$ put $d_x=\deg x=|N(x)|$, so $N(x)\subseteq S$ and $1\le d_x\le s$.

**Proposition 8.** (i) $\kappa(G)=\min_{x\in X}d_x$.
(ii) $\operatorname{tree}(G)=\max\bigl(2,\ 1+\max_v|A(v)|,\ 2+\max_{v\ne v'}|A(v)\triangle A(v')|\bigr)$.
(iii) With $k=\kappa(G)$: $\operatorname{tree}(G)\le k+2$ if and only if
**(H1)** $|A(v)|\le k+1$ for all $v\in S$, and **(H2)** $|A(v)\triangle A(v')|\le k$ for all $v\ne v'$ in $S$.

*Proof.* (i) Let $x\in X$. If $N(x)\ne S$, deleting $N(x)$ isolates $x$ from the nonempty set $S\setminus N(x)$. If $N(x)=S$, deleting $S$ leaves $m\ge 2$ isolated vertices. Either way $\kappa\le d_x$ ($G$ is not complete since $X$ contains two non-adjacent vertices). Conversely let $G-Z$ be disconnected. If $S\subseteq Z$ then $|Z|\ge s\ge\min d_x$. Otherwise $S\setminus Z$ is a nonempty clique, and if every $x\in X\setminus Z$ had a neighbour in $S\setminus Z$, $G-Z$ would be connected; so some $x\notin Z$ has $N(x)\subseteq Z$ and $|Z|\ge d_x$.

(ii) An induced tree contains at most two vertices of the clique $S$. With none, it is a single vertex. With one, $v$, every other vertex lies in $X$ and must be adjacent to $v$, so it is a star inside $\{v\}\cup A(v)$, and $\{v\}\cup A(v)$ itself induces a star. With two, $v\sim v'$, every other vertex $x\in X$ has all its tree-neighbours in $\{v,v'\}$, needs at least one, and cannot have both (that would close a triangle); so the tree lies in $\{v,v'\}\cup(A(v)\triangle A(v'))$, which itself induces a double star.

(iii) follows from (ii). ∎

**Theorem 9.** Let $G$ be as above with $k=\kappa(G)$, and assume $\operatorname{tree}(G)\le k+2$.

1. **(Counting bound.)** $m\le k+1+\dfrac{s-1}{2}$.
2. **(No scattering by the clique.)** $m\le s+1$.
3. **(Tight case $m=s+1$.)** Then $k\le s\le 2k-1$, and $G$ is traceable if and only if the bipartite graph between $S$ and $X$ has a Hamiltonian path. This holds when $s=k$, when $s=k+1$, and when $s=2k-1$. In the case $s=2k-1$, $k$ must be even.

*Proof.* (1) Let $g(d)=d/s+d(s-d)/(ks)$; as in Step 6 of Theorem 3, $g(d)\ge 1$ for $k\le d\le s$, and $k\le d_x\le s$ by Proposition 8(i). So $m\le\sum_x g(d_x)$. Now $\sum_x d_x=\sum_v|A(v)|\le s(k+1)$ by (H1), and $\sum_x d_x(s-d_x)=\sum_{\{v,v'\}}|A(v)\triangle A(v')|\le k\binom s2$ by (H2). Hence $m\le (k+1)+(s-1)/2$.

(2) Suppose $m\ge s+2$. Then $k(s+2)\le km\le\sum_x d_x\le s(k+1)$ gives $s\ge 2k$, while (1) gives $s+2\le k+1+(s-1)/2$, i.e. $s\le 2k-3$. Contradiction.

(3) From (1) with $m=s+1$ we get $s\le 2k-1$, and $k\le s$ by Proposition 8(i). Since $G-S$ consists of $s+1$ isolated vertices, a Hamiltonian path must alternate between $X$ and $S$, starting and ending in $X$, and uses only $S$–$X$ edges; conversely such a path of the bipartite graph is a Hamiltonian path of $G$.

*$s=k$.* Every $d_x=s$, so the bipartite graph is $K_{s,s+1}$, which is traceable.

*$s=k+1$.* Then $k\ge 2$ (as $s\le 2k-1$), so $q=s\ge 3$. Each $x$ has $d_x\ge k=s-1$, so it is non-adjacent to at most one vertex of $S$; each $v$ has $|A(v)|\le k+1=m-1$, so it is non-adjacent to at least one vertex of $X$. Counting non-adjacent pairs as in Theorem 6, every $v$ is non-adjacent to at most two vertices of $X$ and at most one $v$ to two. Lemma 5 with $I=X$, $R=S$ applies.

*$s=2k-1$.* Then $m=2k=k+1+(s-1)/2$, so every inequality in (1) is an equality: $g(d_x)=1$ for all $x$, i.e. $d_x\in\{k,s\}$; $|A(v)|=k+1$ for all $v$; and $|A(v)\triangle A(v')|=k$ for all $v\ne v'$. Let $a$ be the number of $x$ with $d_x=s$. From $\sum_x d_x=s(k+1)$: $a(2k-1)+(2k-a)k=(2k-1)(k+1)$, i.e. $a(k-1)=k-1$, so $a=1$ (note $k\ge 2$). Call this vertex $z$; it is adjacent to all of $S$. Every other $x\in X$ has $d_x=k$. For $v\ne v'$, both $A(v)$ and $A(v')$ contain $z$, and $|A(v)\cap A(v')|=\tfrac12(2(k+1)-k)=\tfrac{k+2}2$; so $k$ is even. The bipartite graph $B_0$ between $S$ and $X\setminus\{z\}$ has both parts of size $2k-1$ and is $k$-regular (each $v$ has $|A(v)\setminus\{z\}|=k$, each $x\ne z$ has $d_x=k$). Since $k>(2k-1)/2$, [MM] gives a Hamiltonian cycle of $B_0$; deleting one of its edges gives a Hamiltonian path of $B_0$ from a vertex of $X\setminus\{z\}$ to a vertex of $S$, and appending $z$ gives the required path. ∎

So among split graphs satisfying the hypothesis of Conjecture 199, the only possible counterexamples have $m=s+1$ with $k+2\le s\le 2k-2$ (hence $k\ge 4$), or $m\le s$. In particular every split graph with $m=s+1$ and $\kappa\le 3$ satisfying the hypothesis is traceable.

## 6. The hypothesis does not bound $\alpha-\kappa$

If every connected non-complete graph had $\operatorname{tree}(G)\ge\alpha(G)+1$, Conjecture 199 would follow from [CE]. This fails badly.

**Proposition 10.** For every $a\ge 2$ there is a connected traceable graph $G_a$ on $2^{a+1}-1$ vertices with $\kappa(G_a)=k$, $\operatorname{tree}(G_a)=k+2$ and $\alpha(G_a)=2k$, where $k=2^{a-1}$. In particular the hypothesis of Conjecture 199 holds with equality while $\alpha-\kappa=k$ is unbounded.

*Proof.* Let $V=\mathbb F_2^a\setminus\{0\}$ and use the standard dot product. For $y\in V$ let $B_y=\{x\in V: x\cdot y=1\}$. Then $|B_y|=2^{a-1}=k$; for $y\ne y'$ in $V$ the two linear functionals are linearly independent, so $|B_y\cap B_{y'}|=2^{a-2}=k/2$; and each $x\in V$ lies in exactly $2^{a-1}=k$ of the sets $B_y$. Let $G_a$ have a clique $S=\{b_y:y\in V\}$ of size $2k-1$ and an independent set $X=\{z\}\cup\{p_x:x\in V\}$ of size $2k$, with $b_y\sim z$ for all $y$ and $b_y\sim p_x$ iff $x\in B_y$.

This is a split graph with $s=2k-1$ and $m=2k$. By Proposition 8(i), $\kappa=\min_x d_x=k$ (each $p_x$ has degree $k$, and $z$ has degree $2k-1$). We have $|A(b_y)|=k+1$ and $|A(b_y)\triangle A(b_{y'})|=2(k-k/2)=k$, so by Proposition 8(ii) $\operatorname{tree}=k+2$. An independent set contains at most one clique vertex; $X$ has size $2k$, and $\{b_y\}\cup(X\setminus A(b_y))$ has size $1+2k-(k+1)=k$; so $\alpha=2k$. Finally $G_a$ satisfies (H1), (H2) with $m=s+1$ and $s=2k-1$, so it is traceable by Theorem 9(3). ∎

For $a=2$ this is the $7$-vertex graph formed by a triangle $\{b_1,b_2,b_3\}$, a vertex $z$ joined to the triangle, and three vertices each joined to a different pair of triangle vertices.

## 7. A natural strengthening is false

One might hope that $c(G-S)-|S|=d\ge 2$ always forces $\operatorname{tree}(G)\ge\kappa(G)+d+1$; this would exclude all scattering sets under the hypothesis. It fails for $d=4$. Let $G$ consist of a clique $K=\{0,1,2,3\}$ together with, for each of the three pairs $\{i,j\}\subseteq\{0,1,2\}$, two new vertices adjacent exactly to $i$ and $j$ ($n=10$). With $S=\{0,1,2\}$, the graph $G-S$ consists of $7$ isolated vertices (the vertex $3$ and the six new vertices), so $d=7-3=4$. The graph is split with clique $K$ and independent side the six new vertices; by Proposition 8, $\kappa=2$, and $|A(i)|=4$ for $i\le 2$, $A(3)=\varnothing$, $|A(i)\triangle A(j)|=4$ for distinct $i,j\le 2$ and $|A(i)\triangle A(3)|=4$; hence $\operatorname{tree}(G)=6<\kappa+d+1=7$.
