# Graphs with few vertices at even distance: structural lemmas and an order bound

## 1. Setting

All graphs are finite and simple. For a connected graph $G$ and a vertex $v$, let $L_i(v)$ be the set of vertices at distance exactly $i$ from $v$, and let
$$E(v)=\#\{w\in V(G):\ d(v,w)\ \text{is even}\},$$
so that $v$ itself is counted ($d(v,v)=0$). Let $d_1\le d_2\le\dots\le d_n$ be the degree sequence of $G$, and write $s=d_2$ for the second smallest degree. At most one vertex has degree less than $s$, and some vertex has degree exactly $s$.

**Hypothesis (H).** $G$ is connected, $n\ge 2$, and $E(v)\le s+1$ for every vertex $v$, where $s=d_2$.

**Conjecture 189 of Graffiti.pc** (DeLaViña, *Written on the Wall II*): every graph satisfying (H) has a Hamiltonian path.

We call a graph satisfying (H) an *H-graph*.

## 2. Local lemmas

**Lemma 1 (eccentricity).** In an H-graph, $\operatorname{ecc}(v)\le 2E(v)-1\le 2s+1$ for every vertex $v$. In particular $\operatorname{diam}(G)\le 2s+1$.

*Proof.* Let $e=\operatorname{ecc}(v)$ and take a shortest path from $v$ to a vertex at distance $e$. Its vertices at distances $0,2,\dots,2\lfloor e/2\rfloor$ from $v$ are distinct and lie at even distance from $v$, so $\lfloor e/2\rfloor+1\le E(v)$, which gives $e\le 2E(v)-1$. ∎

**Lemma 2 (edge identity; Easwar–Johari).** Let $uv$ be an edge of a connected graph on $n$ vertices. Partition $V$ into $S_{\ne}=\{w: d(u,w)\ne d(v,w)\}$, $S_{=}^{\mathrm{ev}}=\{w: d(u,w)=d(v,w)\text{ even}\}$ and $S_{=}^{\mathrm{odd}}=\{w: d(u,w)=d(v,w)\text{ odd}\}$. Then
$$E(u)+E(v)=|S_{\ne}|+2|S_{=}^{\mathrm{ev}}|,\qquad n=E(u)+E(v)+|S_{=}^{\mathrm{odd}}|-|S_{=}^{\mathrm{ev}}|.$$
If $uv$ is a bridge, then $S_{=}^{\mathrm{ev}}=S_{=}^{\mathrm{odd}}=\varnothing$ and $n=E(u)+E(v)$.

*Proof.* Since $u\sim v$, $|d(u,w)-d(v,w)|\le 1$ for every $w$. A vertex of $S_{\ne}$ is at even distance from exactly one of $u,v$; a vertex of $S_=^{\mathrm{ev}}$ from both; a vertex of $S_=^{\mathrm{odd}}$ from neither. Summing gives the first identity, and subtracting it from $n=|S_{\ne}|+|S_=^{\mathrm{ev}}|+|S_=^{\mathrm{odd}}|$ gives the second. If $uv$ is a bridge, every $w$ lies on the $u$-side or the $v$-side of the bridge, and accordingly $d(v,w)=d(u,w)+1$ or $d(u,w)=d(v,w)+1$. ∎

**Corollary 3.** Let $G$ be an H-graph. If $G$ has a bridge, or if $G$ is bipartite, then $n\le 2s+2$. Consequently an H-graph with $n\ge 2s+3$ is bridgeless and non-bipartite, and every vertex $v$ then has more than $n/2$ vertices at odd distance.

*Proof.* For a bridge $uv$, Lemma 2 gives $n=E(u)+E(v)\le 2s+2$. If $G$ is bipartite with sides $A,B$, then $E(v)$ is the size of the side containing $v$ (distances within a side are even, across sides odd), so $|A|,|B|\le s+1$. Finally, if $n\ge 2s+3$ then the number of vertices at odd distance from $v$ is $n-E(v)\ge n-s-1\ge (n+1)/2$. ∎

**Lemma 4 (degree Lipschitz property).** In an H-graph, every edge $ay$ satisfies
$$|N(y)\setminus N[a]|\le E(a)-1\le s,\qquad\text{hence}\qquad \deg(a)\ge\deg(y)-s .$$
Moreover, for every vertex $y$, the induced subgraph $G[N(y)]$ has minimum degree at least $\deg(y)-1-s$.

*Proof.* A vertex of $N(y)\setminus N[a]$ is distinct from $a$, not adjacent to $a$, and adjacent to the neighbour $y$ of $a$; so it is at distance exactly $2$ from $a$. These vertices are at even distance from $a$ and differ from $a$, so there are at most $E(a)-1\le s$ of them. Now $N(y)$ is the disjoint union of $\{a\}$, $N(y)\cap N(a)$ and $N(y)\setminus N[a]$, so $|N(a)\cap N(y)|\ge\deg(y)-1-s$; this is the degree of $a$ in $G[N(y)]$, and $\deg(a)\ge 1+|N(a)\cap N(y)|\ge\deg(y)-s$ because $y\in N(a)$. ∎

## 3. The order bound

For a graph $F$ write $\bar e(F)$ for the number of non-adjacent pairs of distinct vertices of $F$.

**Theorem 5 (order bound).** Let $G$ be an H-graph with $s=d_2$, and let $v$ be a vertex of degree $s$. Then
$$n\ \le\ 1+s+\bigl(E(v)-1\bigr)+\sum_{u\in N(v)}\Bigl(E(u)-1-|N(v)\setminus N[u]|\Bigr)\ \le\ (s+1)^2-2\,\bar e\bigl(G[N(v)]\bigr).$$
In particular $n\le (d_2+1)^2$ for every H-graph.

*Proof.* Write $L_i=L_i(v)$, so $|L_1|=s$. Let $Y=\bigcup_{j\ge1}L_{2j}$ and $X=\bigcup_{j\ge1}L_{2j+1}$. Then $V=\{v\}\sqcup L_1\sqcup Y\sqcup X$ and $|Y|=E(v)-1$.

For each $w\in X$ fix a shortest $v$–$w$ path and let $u(w)\in L_1$ be its second vertex. Then $d(u(w),w)=d(v,w)-1$, which is even and at least $2$; so $w$ lies at even distance from $u(w)$ and $w\ne u(w)$.

Fix $u\in L_1$. Every vertex of $L_1\setminus N[u]$ is at distance exactly $2$ from $u$ (through $v$), hence at even distance from $u$; these vertices lie in $L_1$, not in $X$, and differ from $u$. Therefore the set $\{w\in X: u(w)=u\}$, the set $L_1\setminus N[u]$ and $\{u\}$ are disjoint subsets of the vertices at even distance from $u$, and
$$\#\{w\in X \mid u(w)=u\}\ \le\ E(u)-1-|L_1\setminus N[u]|.$$
Summing over $u\in L_1$ and using $n=1+|L_1|+|Y|+|X|$ gives the first inequality. For the second, use $E(v)-1\le s$, $E(u)-1\le s$, and $\sum_{u\in L_1}|L_1\setminus N[u]|=2\bar e(G[L_1])$; this yields $n\le 1+s+s+s^2-2\bar e(G[L_1])$. ∎

**Corollary 6.** For each fixed value of $d_2$ there are only finitely many H-graphs, so Conjecture 189 restricted to graphs with a given second smallest degree is a finite problem. (Proposition 8 below improves the bound to $n\le (d_2+1)^2-1$ when $d_2\ge 2$.)

**Corollary 7 (the case $d_2=1$).** Every H-graph with $d_2=1$ has a Hamiltonian path.

*Proof.* By Theorem 5, $n\le 4$. Every connected graph on at most $4$ vertices has a Hamiltonian path except the star $K_{1,3}$ (the connected graphs on $4$ vertices are $P_4$, $K_{1,3}$, $C_4$, the triangle with a pendant edge, $K_4$ minus an edge, and $K_4$; all but the star contain a spanning path). In $K_{1,3}$ we have $d_2=1$, and a leaf is at distance $0$ from itself and at distance $2$ from the two other leaves, so its value of $E$ is $3>d_2+1$. Hence $K_{1,3}$ is not an H-graph. ∎

**Proposition 8 (equality is impossible for $s\ge 2$).** Every H-graph with $d_2=s\ge 2$ has $n\le (s+1)^2-1$.

*Proof.* Suppose $n=(s+1)^2$, and use the notation of the proof of Theorem 5. Equality forces $G[L_1]$ to be complete, $|Y|=s$, and, for every $u\in L_1$, that the vertices at even positive distance from $u$ are exactly the $s$ vertices $w\in X$ with $u(w)=u$. If $X=\varnothing$ then $n=1+s+|Y|\le 2s+1<(s+1)^2$; so $X\ne\varnothing$, and then $L_2\ne\varnothing$ and $L_3\neq\varnothing$. Let $a\in L_2$ and let $u\in L_1$ be a neighbour of $a$. Any $u'\in L_1\setminus\{u\}$ is adjacent to $u$, so $d(u',a)\le 2$; if $d(u',a)=2$, then $a$ would be a vertex at even positive distance from $u'$ outside $X$, which is excluded. Hence every vertex of $L_2$ is adjacent to every vertex of $L_1$. Now take $w\in L_3$; it has a neighbour in $L_2$ and no neighbour in $L_1$, so $d(u',w)=2$ for every $u'\in L_1$. Since $s\ge 2$, there is $u'\in L_1$ with $u'\ne u(w)$, and $w$ is a vertex at even positive distance from $u'$ with $u(w)\ne u'$, which is excluded. ∎

We do not know whether the order of an H-graph is bounded by a linear function of $d_2$.
