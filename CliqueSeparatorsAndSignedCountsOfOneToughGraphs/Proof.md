# Clique separators and signed counts of 1-tough graphs

For a set $\mathcal P$ of graphs on $[n]=\{1,\dots,n\}$ we write
$$\chi(\mathcal P)=\sum_{G\in\mathcal P}(-1)^{e(G)},$$
the number of members with an even number of edges minus the number with an odd number. For a monotone property $\mathcal P$ (closed under adding edges) this is the reduced Euler characteristic of the simplicial complex of graphs on $[n]$ not in $\mathcal P$ (Remark 7.1).

It is known that the 2-connected graphs on $[n]$ have $\chi=-(n-2)!$. We prove a cancellation lemma for graphs with a clique separator, use it to reduce the signed count of 2-connected graphs that are not 1-tough to a sum over very restricted graphs ("atoms"), show by hand that there are no atoms on fewer than nine vertices, and conclude that the 1-tough graphs on $[n]$ also have $\chi=-(n-2)!$ for $3\le n\le8$, together with finer statements for each value of the scattering number and of the toughness. A last section studies a related signed count $I(m)$ of 1-tough graphs with a prescribed vertex of degree two.

## 1. Notation

Graphs are finite and simple, and a graph on a vertex set $V$ is identified with its edge set. $c(G)$ is the number of components (the graph on the empty vertex set has $0$ components), and $G-S$ is the subgraph induced on $V\setminus S$. A graph on $n\ge3$ vertices is **2-connected** if it is connected and has no cut vertex; by convention the single edge $K_2$ is the only 2-connected graph on $2$ vertices, and there is none on $1$ vertex.

* $\mathcal K_n$, $\mathcal B_n$, $\mathcal T_n$: the connected, 2-connected, and 1-tough graphs on $[n]$. A graph $G$ is **1-tough** (Chvátal [Ch]) if $c(G-S)\le|S|$ for every $S\subseteq V$ with $c(G-S)\ge2$.
* For a graph $H$ on $V$, $B(H)=\sum(-1)^{e(G)}$ over the 2-connected spanning subgraphs $G\subseteq H$. So $B(K_n)=\chi(\mathcal B_n)$.
* A **witness** of $G$ is a set $S\subseteq V$ with $|S|\ge2$ and $c(G-S)\ge|S|+1$; $W(G)$ is the set of witnesses.
* For a non-complete $G$, the **scattering number** is $\operatorname{sc}(G)=\max\{c(G-S)-|S|: c(G-S)\ge2\}$ and the **toughness** is $\tau(G)=\min\{|S|/c(G-S):c(G-S)\ge2\}$.
* A **clique separator** of $H$ is a set $K\subseteq V$ that is a clique of $H$ (possibly empty, or a single vertex) such that $H-K$ is disconnected (so $H-K$ has at least two vertices).

**Lemma 1.1.** Let $n\ge3$.
1. Every 1-tough graph on $[n]$ is 2-connected.
2. If $G$ is 2-connected and $c(G-S)\ge2$, then $|S|\ge2$. Hence a 2-connected $G$ is 1-tough if and only if $W(G)=\emptyset$, and $\operatorname{sc}(G)\ge1$ if and only if $G$ is not 1-tough.
3. If $H\subseteq G$ are graphs on the same vertex set, then $c(G-S)\le c(H-S)$ for all $S$, so $W(G)\subseteq W(H)$.

*Proof.* (1) $S=\emptyset$ shows that $G$ is connected, and $S=\{v\}$ shows that $v$ is not a cut vertex. (2) $S=\emptyset$ and $|S|=1$ give $c(G-S)\le1$ by 2-connectivity; the rest follows from the definitions. (3) Adding edges can only merge components. ∎

So, with $\mathcal P_n=\{G\in\mathcal B_n: W(G)\neq\emptyset\}=\mathcal B_n\setminus\mathcal T_n$, we have $\chi(\mathcal T_n)=\chi(\mathcal B_n)-\chi(\mathcal P_n)$.

## 2. The known values for connected and 2-connected graphs

**Theorem 2.1 (known).** $\chi(\mathcal K_n)=(-1)^{n-1}(n-1)!$ for $n\ge1$, and $\chi(\mathcal B_n)=-(n-2)!$ for $n\ge2$.

The first value is classical. The second is equivalent to the value of the reduced Euler characteristic of the complex of not 2-connected graphs, which Babson, Björner, Linusson, Shareshian and Welker [BBLSW] showed to be homotopy equivalent to a wedge of $(n-2)!$ spheres of dimension $2n-5$.

*Proof.* *Connected graphs.* For a family of graph sets $(\mathcal A_n)_{n\ge0}$ write $\hat A(x)=\sum_n\chi(\mathcal A_n)x^n/n!$ in $\mathbb Q[[x]]$. Over all graphs, $\sum_{G\text{ on }[n]}(-1)^{e(G)}=(1-1)^{\binom n2}$, which is $1$ for $n\le1$ and $0$ for $n\ge2$; so the series for all graphs is $1+x$. A graph is the disjoint union of its components, placed on the blocks of a set partition of $[n]$, and $(-1)^{e(G)}$ is the product over the components. By the exponential formula [St2, Corollary 5.1.6], $1+x=\exp\hat K(x)$, so $\hat K(x)=\log(1+x)$ and $\chi(\mathcal K_n)=(-1)^{n-1}(n-1)!$.

*2-connected graphs.* For $n=2$ the only 2-connected graph is $K_2$ (by our convention), so $\chi(\mathcal B_2)=-1=-0!$. For $n\ge3$ the value $\chi(\mathcal B_n)=-(n-2)!$ is Theorem A of the package *The signed count of Hamiltonian graphs and Wilson's theorem*, where it is proved by a short self-contained argument: deleting a vertex $v$ and summing over the neighbourhood of $v$ shows that the contribution of each graph on the remaining vertices is $n-2$ if it is 2-connected and $0$ otherwise, so $\chi(\mathcal B_n)=(n-2)\chi(\mathcal B_{n-1})$ for $n\ge4$, with $\chi(\mathcal B_3)=-1$. It also follows from [BBLSW] via Remark 7.1. ∎

## 3. The clique-separator lemma

**Lemma 3.1.** Let $H$ be 2-connected and $e=ab$ an edge of $H$. If $H-e$ contains two internally disjoint $a$–$b$ paths, then $H-e$ is 2-connected.

*Proof.* $H-e$ is connected, since it contains an $a$–$b$ path. Let $v$ be a vertex. If $v\in\{a,b\}$, then $(H-e)-v=H-v$ is connected. Otherwise $H-v$ is connected, and one of the two paths avoids $v$, so $a$ and $b$ are joined in $(H-v)-e$; deleting $e$ from the connected graph $H-v$ therefore keeps it connected. ∎

**Theorem 3.2 (clique-separator lemma).** Let $V$ be finite, $K\subseteq V$ with $|K|\ge2$, and let $G_0$ be a graph on $V$ with no edge inside $K$ such that $G_0-K$ is disconnected. Then
$$\sum_{X\subseteq\binom K2}(-1)^{|X|}\,[\,G_0\cup X\text{ is 2-connected}\,]=0 .$$

*Proof.* Induction on $k=|K|$. Let $C_1,\dots,C_r$ ($r\ge2$) be the components of $G_0-K$. Say that $a\in K$ *sees* $C_i$ if $a$ has a neighbour in $C_i$. Adding edges inside $K$ does not change who sees what, and the neighbours of $C_i$ outside $C_i$ always lie in $K$.

*Case 1: some $a\in K$ does not see some component $C$.* If $k=2$, say $K=\{a,b\}$. For every $X$, the neighbours of $C$ in $(G_0\cup X)-b$ lie in $\{a\}$, and $a$ does not see $C$; since $a\notin C$, the graph $(G_0\cup X)-b$ is disconnected, so no term is nonzero. If $k\ge3$, split $X=X_a\sqcup X'$, where $X_a$ consists of the pairs containing $a$ and $X'\subseteq\binom{K\setminus\{a\}}2$. Fix $X_a$ and put $G'=G_0\cup X_a$, $K'=K\setminus\{a\}$. Then $|K'|\ge2$, $G'$ has no edge inside $K'$, and $G'-K'$ is $G_0-K$ together with the vertex $a$ and its $G_0$-edges (the edges of $X_a$ go into $K'$). Since $a$ does not see $C$, $C$ is still a component of $G'-K'$ not containing $a$, so $G'-K'$ is disconnected. By induction the inner sum over $X'$ vanishes for every $X_a$.

*Case 2: every $a\in K$ sees every component.* Fix a pair $e=ab\subseteq K$. For $X\not\ni e$, the graph $G_0\cup X$ contains two internally disjoint $a$–$b$ paths avoiding $e$, one through $C_1$ and one through $C_2$. So by Lemma 3.1, $G_0\cup X\cup\{e\}$ is 2-connected if and only if $G_0\cup X$ is (the converse direction holds because adding an edge preserves 2-connectivity). Thus $X\mapsto X\triangle\{e\}$ is a sign-reversing involution preserving the indicator. ∎

**Corollary 3.3.** If $H$ has a clique separator, then $B(H)=0$. In particular, for $n\ge3$:
1. $B(H)=0$ if $H$ is not 2-connected;
2. $B(H)=0$ if $H$ is chordal and not complete;
3. if $B(H)\neq0$, then $H=K_n$ or $H$ is a 2-connected graph without a clique separator.

*Proof.* Let $K$ be a clique separator. If $|K|\le1$, then $G-K$ is disconnected for every spanning subgraph $G\subseteq H$, so no spanning subgraph is 2-connected. If $|K|\ge2$, write each spanning $G\subseteq H$ as $G_0\cup X$ with $G_0=G\setminus\binom K2$ and $X=G\cap\binom K2$. Since $K$ is a clique of $H$, $X$ ranges over all subsets of $\binom K2$ independently of $G_0$, and $G_0-K\subseteq H-K$ is disconnected. Theorem 3.2 applied to each $G_0$ gives $B(H)=0$. For (1): a disconnected graph has the clique separator $\emptyset$, and a cut vertex is a clique separator. For (2): by Dirac's theorem [Dir] every minimal vertex separator of a chordal graph is a clique, and a non-complete graph has a separator. For (3): a graph on $n\ge3$ vertices without a clique separator is complete or 2-connected, by (1). ∎

**Corollary 3.4 (one prescribed edge).** Let $n\ge3$ and let $xy$ be a pair of vertices of $[n]$. Then
$$\sum_{G\in\mathcal B_n,\ xy\in G}(-1)^{e(G)}=-(n-2)!,\qquad\sum_{G\in\mathcal B_n,\ xy\notin G}(-1)^{e(G)}=0 .$$
More generally, $B(K_n-F)=0$ for every graph $F$ on $[n]$ that contains the edge $xy$ and all of whose edges meet $\{x,y\}$.

*Proof.* The set $[n]\setminus\{x,y\}$ is a clique of $K_n-F$, and deleting it leaves the two non-adjacent vertices $x,y$. By Corollary 3.3, $B(K_n-F)=0$. With $F=\{xy\}$ this is the second sum, and the first is $B(K_n)-B(K_n-xy)=-(n-2)!$ by Theorem 2.1. ∎

## 4. Reduction to atoms

Fix $n\ge3$ and $V=[n]$. Let $f(G)=[W(G)\neq\emptyset]$ for graphs $G$ on $V$. By Lemma 1.1(3), $f$ is monotone decreasing. Define, for every graph $H$ on $V$,
$$c_H=\sum_{G\supseteq H}(-1)^{|G\setminus H|}f(G).$$
Then $f(G)=\sum_{H\supseteq G}c_H$ for every $G$: indeed $\sum_{H\supseteq G}c_H=\sum_{G'\supseteq G}f(G')\sum_{G\subseteq H\subseteq G'}(-1)^{|G'\setminus H|}$, and the inner sum is $[G'=G]$.

**Lemma 4.1.** $\chi(\mathcal P_n)=\sum_H c_H\,B(H)$, the sum over all graphs $H$ on $V$.

*Proof.* $\chi(\mathcal P_n)=\sum_{G\in\mathcal B_n}(-1)^{e(G)}f(G)=\sum_{G\in\mathcal B_n}(-1)^{e(G)}\sum_{H\supseteq G}c_H=\sum_Hc_H\sum_{G\in\mathcal B_n,\,G\subseteq H}(-1)^{e(G)}$. ∎

A non-edge $uv$ of $H$ is **separated** by $S\in W(H)$ if $u,v\notin S$ and $u,v$ lie in different components of $H-S$. A graph $H$ is **closed** if $W(H)\neq\emptyset$ and every non-edge of $H$ is separated by some witness of $H$.

**Lemma 4.2.** If $c_H\neq0$, then $H$ is closed.

*Proof.* If $W(H)=\emptyset$, then $f(G)=0$ for all $G\supseteq H$ by Lemma 1.1(3), so $c_H=0$. Otherwise let $e=uv$ be a non-edge of $H$ separated by no witness of $H$. We claim $W(G+e)=W(G)$ for every $G\supseteq H$ with $e\notin G$. The inclusion $\subseteq$ is Lemma 1.1(3). Let $S\in W(G)$; then $S\in W(H)$. If $u\in S$ or $v\in S$, then $(G+e)-S=G-S$. Otherwise, as $S$ does not separate $uv$ in $H$, the vertices $u,v$ lie in one component of $H-S$, hence of $G-S$, and adding $e$ merges nothing. In both cases $S\in W(G+e)$. So $f(G)=f(G+e)$, and pairing $G$ with $G+e$ shows $c_H=0$. ∎

**Definition.** An **atom** on $V$ is a graph that is 2-connected, closed, and has no clique separator.

**Theorem 4.3.** $\chi(\mathcal P_n)=\sum_{H\text{ atom on }[n]}c_H\,B(H)$. In particular, if there is no atom on $[n]$, then $\chi(\mathcal T_n)=-(n-2)!$.

*Proof.* By Lemma 4.1, only graphs $H$ with $c_H\neq0$ and $B(H)\neq0$ contribute. By Lemma 4.2 such $H$ is closed, and by Corollary 3.3 it is $K_n$ or 2-connected without a clique separator. $K_n$ has no witness, so it is not closed. Hence every contributing $H$ is an atom. The last statement follows from $\chi(\mathcal T_n)=\chi(\mathcal B_n)-\chi(\mathcal P_n)$ and Theorem 2.1. ∎

**Theorem 4.4 (finer forms).** Let $\mathcal R$ be a set of pairs $(S,k)$ with $S\subseteq V$ and $k\ge2$ an integer, such that $(S,k)\in\mathcal R$ and $k'\ge k$ imply $(S,k')\in\mathcal R$, and such that every $(S,k)\in\mathcal R$ with $|S|\ge2$ has $k\ge|S|+1$. Put $W_{\mathcal R}(G)=\{S:(S,c(G-S))\in\mathcal R\}$, $f_{\mathcal R}(G)=[W_{\mathcal R}(G)\neq\emptyset]$, and define $c^{\mathcal R}_H$ from $f_{\mathcal R}$ as above. Then
$$\sum_{G\in\mathcal B_n,\ W_{\mathcal R}(G)\neq\emptyset}(-1)^{e(G)}=\sum_{H\text{ atom}}c^{\mathcal R}_H\,B(H).$$

*Proof.* The upward closure in $k$ and Lemma 1.1(3) give $W_{\mathcal R}(G)\subseteq W_{\mathcal R}(H)$ for $H\subseteq G$, so $f_{\mathcal R}$ is monotone decreasing, and the proofs of Lemmas 4.1 and 4.2 apply verbatim with $W_{\mathcal R}$ in place of $W$ (the proof of Lemma 4.2 only used that $c(G-S)$ does not change). So a contributing $H$ has $W_{\mathcal R}(H)\neq\emptyset$, every non-edge of $H$ is separated by a member of $W_{\mathcal R}(H)$, and $B(H)\neq0$. Since $k\ge2$ in every pair, $W_{\mathcal R}(K_n)=\emptyset$; so $H$ is 2-connected without a clique separator. For 2-connected $H$, every $S\in W_{\mathcal R}(H)$ has $c(H-S)\ge2$, hence $|S|\ge2$ (Lemma 1.1(2)) and $c(H-S)\ge|S|+1$; so $W_{\mathcal R}(H)\subseteq W(H)$, and $H$ is closed. ∎

The relevant choices are:
* $\mathcal R_d=\{(S,k):k\ge2,\ k-|S|\ge d\}$ for an integer $d\ge1$; then $W_{\mathcal R_d}(G)\neq\emptyset\iff\operatorname{sc}(G)\ge d$.
* $\mathcal R^{<t}=\{(S,k):k\ge2,\ |S|<tk\}$ for real $0<t\le1$, and $\mathcal R^{\le t}=\{(S,k):k\ge2,\ |S|\le tk\}$ for $0<t<1$; then $W\neq\emptyset$ means $\tau(G)<t$, respectively $\tau(G)\le t$.

Both satisfy the hypotheses (for $|S|\ge2$: $k\ge|S|+d$, respectively $|S|\le tk<k$ or $|S|<tk\le k$). Taking differences, the signed count of 2-connected graphs with $\operatorname{sc}(G)=d$, or with $\tau(G)=t$ for a given $t<1$, is also a combination of the values $B(H)$ over atoms $H$.

## 5. There is no atom on fewer than nine vertices

**Lemma 5.1.** Let $H$ be a 2-connected graph on $n$ vertices and $S$ a witness.
1. $n\ge2|S|+1$.
2. Every component $C$ of $H-S$ has at least two neighbours, all in $S$.
3. If $H$ has no clique separator, then $S$ contains two non-adjacent vertices.
4. A graph with $p$ vertices and at least $q$ components has at most $2(p-q)$ non-isolated vertices.

*Proof.* (1) $H-S$ has at least $|S|+1$ components on $n-|S|$ vertices. (2) The neighbours of $C$ outside $C$ lie in $S$. If there were at most one, it would be a cut vertex (or $H$ would be disconnected), because $H-S$ has a component other than $C$. (3) $H-S$ is disconnected, so $S$ is not a clique. (4) If the non-singleton components have $x$ vertices in total and there are $j$ of them, then $x\ge2j$ and $q\le(p-x)+j$, so $p-q\ge x-j\ge x/2$. ∎

**Theorem 5.2.** Every atom has at least $9$ vertices.

*Proof.* Let $H$ be an atom on $n\le8$ vertices. It has a witness, so $n\ge5$ by Lemma 5.1(1). Recall that a 2-connected graph has minimum degree at least $2$.

*Case A: $H$ has a witness $S=\{u,v\}$ of size $2$.* By Lemma 5.1(3), $uv$ is a non-edge; since $H$ is closed, some witness $T$ with $u,v\notin T$ separates $u$ from $v$. Let $C_1,\dots,C_r$ ($r\ge3$) be the components of $H-S$. By Lemma 5.1(2) each $C_i$ is adjacent to both $u$ and $v$, so it contains the interior of a $u$–$v$ path; hence $T$ meets every $C_i$, and $|T|\ge r\ge3$. By Lemma 5.1(1), $n\ge7$. If $n\in\{7,8\}$, then $|T|\le3$, so $|T|=r=3$ and $T=\{t_1,t_2,t_3\}$ with $t_i\in C_i$. Let $U=V\setminus(S\cup T)$, so $|U|=n-5$. A vertex $w\in U$ lies in some $C_i$; its neighbours lie in $C_i\cup\{u,v\}$, so its only possible neighbour in $T$ is $t_i$. As $w$ has degree at least $2$, it is not isolated in $H-T$. But $H-T$ has $n-3$ vertices and at least $4$ components, so by Lemma 5.1(4) it has at most $2(n-7)$ non-isolated vertices, which is less than $|U|=n-5$ for $n\in\{7,8\}$. Contradiction.

*Case B: every witness of $H$ has at least $3$ vertices.* By Lemma 5.1(1), $n\in\{7,8\}$ and every witness has exactly $3$ vertices. Take a witness $S$; by Lemma 5.1(3) write $S=\{u,v,z\}$ with $uv$ a non-edge, and let $T$ be a witness with $u,v\notin T$ separating $u$ from $v$; $|T|=3$. Let $A=V\setminus S$, so $|A|=n-3$. The graph $H[A]=H-S$ has at least $4$ components, so by Lemma 5.1(4) it has at most $2(n-7)$ non-isolated vertices: no edge if $n=7$, at most one edge if $n=8$. In particular each $a\in A$ has at most one neighbour in $A$, and $N(a)\subseteq S\cup N_A(a)$. Likewise $H-T$ has $n-3$ vertices, at least $4$ components, and at most $2(n-7)$ non-isolated vertices.

* *$z\in T$.* Then $T=\{z,a,a'\}$ with $a,a'\in A$, and $A'=A\setminus T$ has $n-5$ vertices. Let $b\in A'$. Its neighbours in $T$ lie in $\{z\}\cup N_A(b)$. If $b$ is isolated in $H-T$, its degree is at least $2$, so $N_A(b)$ is a vertex of $T$: $b$ is an end of the edge of $H[A]$ whose other end lies in $T$. Since $H[A]$ has at most one edge, at most one $b\in A'$ is isolated in $H-T$, and if one is, then every other $b'\in A'$ has $N_A(b')=\emptyset$ and therefore a neighbour in $\{u,v\}$. For $n=7$: $|A'|=2$, so some vertex of $A'$ is not isolated in $H-T$, contradicting that $H-T$ has no non-isolated vertices. For $n=8$: $|A'|=3$; either all three vertices of $A'$ are non-isolated in $H-T$, or two of them are non-isolated and have neighbours in $\{u,v\}$, which gives at least three non-isolated vertices; both contradict the bound $2$.
* *$z\notin T$.* Then $T\subseteq A$, $S\cap T=\emptyset$, and $A'=A\setminus T$ has $n-6$ vertices. Each $b\in A'$ has at most one neighbour in $T$ (namely in $N_A(b)$), so it is not isolated in $H-T$. For $n=7$ this contradicts that $H-T$ is edgeless. For $n=8$, $A'=\{b,b'\}$ and these are the only non-isolated vertices of $H-T$; so all neighbours of $b$ outside $T$ equal $b'$, and $b$ has no neighbour in $S$. Then $N(b)\subseteq A$ and $|N(b)|\le1$, a contradiction. ∎

**Corollary 5.3.** Let $3\le n\le8$. Then:
1. $\chi(\mathcal T_n)=-(n-2)!$; equivalently, the 2-connected graphs on $[n]$ that are not 1-tough have signed count $0$;
2. for every integer $d\ge1$, the 2-connected graphs on $[n]$ with scattering number exactly $d$ have signed count $0$;
3. for every real $t<1$, the 2-connected graphs on $[n]$ with toughness exactly $t$ have signed count $0$.

*Proof.* There is no atom on $[n]$ by Theorem 5.2. Apply Theorem 4.3 for (1), and Theorem 4.4 with $\mathcal R_d$ and $\mathcal R_{d+1}$ for (2), and with $\mathcal R^{\le t}$ and $\mathcal R^{<t}$ for (3) (for $t\le0$ there is nothing to prove). ∎

## 6. A signed count with a subdivided edge

Let $m\ge1$, let $W=\{x,y\}\cup M$ with $|M|=m$, and let $b$ be a further vertex. Let $\mathcal G_m$ be the set of graphs $G^\circ$ on $W\cup\{b\}$ in which $N(b)=\{x,y\}$ and $xy\notin G^\circ$; all other pairs inside $W$ are free. Put
$$I(m)=\sum_{G^\circ\in\mathcal G_m,\ G^\circ\text{ 1-tough}}(-1)^{e(G^\circ)},\qquad J(m)=\sum_{G^\circ\in\mathcal G_m,\ G^\circ\text{ 2-connected}}(-1)^{e(G^\circ)} .$$
So $I(m)$ is the signed count of 1-tough graphs on $m+3$ vertices in which a prescribed vertex has degree two with two prescribed, non-adjacent neighbours.

A set $S$ of vertices of a graph $G$ is **tight** if $|S|\ge2$ and $c(G-S)=|S|$. An edge $uv$ of $G$ is **free** if no tight set contains both $u$ and $v$.

**Proposition 6.1.** Let $H'$ be a graph on $W$ containing $xy$, and let $G^\circ\in\mathcal G_m$ be obtained from $H'$ by subdividing $xy$ with $b$. Then $G^\circ$ is 1-tough if and only if $H'$ is 1-tough and $xy$ is free in $H'$. Consequently
$$I(m)=-\sum_{H'\text{ on }W,\ xy\in H',\ H'\text{ 1-tough},\ xy\text{ free}}(-1)^{e(H')} .$$

*Proof.* Write $H=H'-xy=G^\circ[W]$. For $S\subseteq W$:
* if $\{x,y\}\not\subseteq S$, then $c(G^\circ-S)=c(H'-S)$: when $x,y\notin S$ the path $x\,b\,y$ connects what the edge $xy$ connects, and when exactly one of them is in $S$, $b$ is a pendant vertex and $H'-S=H-S$;
* if $\{x,y\}\subseteq S$, then $b$ is isolated in $G^\circ-S$ and $c(G^\circ-S)=c(H'-S)+1$.

Now consider $S=S'\cup\{b\}$ with $S'\subseteq W$, assuming that the toughness condition holds in $G^\circ$ for all subsets of $W$.
* Exactly one of $x,y$ in $S'$: $b$ is a pendant vertex of $G^\circ-S'$, so $c(G^\circ-S)=c(G^\circ-S')$ and $|S|>|S'|$; no violation.
* Both in $S'$: $b$ is isolated in $G^\circ-S'$, so $c(G^\circ-S)=c(G^\circ-S')-1$; if this is $\ge2$, then $c(G^\circ-S')\ge3$, so $c(G^\circ-S)\le|S'|-1$.
* Neither in $S'$ and $S'\neq\emptyset$: $G^\circ-S=H-S'$, so $c(G^\circ-S)\le c(H'-S')+1\le|S'|+1=|S|$, because $c(H'-S')=c(G^\circ-S')$ is at most $|S'|$ (by assumption if it is $\ge2$, trivially otherwise).
* $S'=\emptyset$: a violation would mean that $H$ is disconnected. Since $G^\circ$ is connected (condition for $S=\emptyset$), $H$ then has exactly two components $X\ni x$ and $Y\ni y$, and as $m\ge1$ we may assume $|X|\ge2$. Then $\{x\}$ violates the condition in $G^\circ$, because $X-x$ and $Y\cup\{b\}$ are separated; this is excluded.

Hence $G^\circ$ is 1-tough if and only if (i) $c(H'-S)\le|S|$ for every $S\subseteq W$ with $\{x,y\}\not\subseteq S$ and $c(H'-S)\ge2$, and (ii) $c(H'-S)\le|S|-1$ for every $S$ with $\{x,y\}\subseteq S\subsetneq W$. Condition (ii) implies the toughness condition of $H'$ for these $S$, so $G^\circ$ is 1-tough if and only if $H'$ is 1-tough and (ii) holds. If $H'$ is 1-tough, (ii) fails exactly when some $S\supseteq\{x,y\}$ has $c(H'-S)\ge|S|\ge2$, that is (by toughness) $c(H'-S)=|S|$: a tight set containing $x$ and $y$.

For the formula: $H'\mapsto G^\circ$ is a bijection from the graphs on $W$ containing $xy$ onto $\mathcal G_m$, with $e(G^\circ)=e(H')+1$. ∎

**Corollary 6.2.** $J(m)=m!$ for every $m\ge1$.

*Proof.* Subdividing an edge of a graph on at least $3$ vertices preserves 2-connectivity in both directions. (If $H'$ is 2-connected, then $G^\circ-b=H'-xy$ is connected, because a 2-connected graph has no bridge, and $G^\circ-v$ for $v\in W$ is a subdivision of $H'-v$, possibly with $b$ pendant. If $H'$ is disconnected or $H'-v$ is disconnected, the same holds for $G^\circ$ or $G^\circ-v$.) As in Proposition 6.1, $J(m)=-\sum_{G\in\mathcal B_{m+2},\,xy\in G}(-1)^{e(G)}$ on the vertex set $W$, and this equals $m!$ by Corollary 3.4. ∎

**Proposition 6.3.** $I(1)=I(2)=1$.

*Proof.* Recall that 1-tough graphs on at least $3$ vertices are 2-connected, hence have minimum degree at least $2$.

$m=1$, $M=\{w\}$: $w$ must be adjacent to $x$ and $y$, and then $G^\circ$ is the 4-cycle $x\,b\,y\,w$, which is 1-tough, with $4$ edges. So $I(1)=1$.

$m=2$, $M=\{w,z\}$: write $N_w=N(w)\cap\{x,y\}$ and $N_z=N(z)\cap\{x,y\}$. The set $\{x,y\}$ forces $wz\in G^\circ$ (otherwise $b,w,z$ are three components); minimum degree forces $N_w\neq\emptyset\neq N_z$; and $S=\{x\}$, respectively $S=\{y\}$, forces $y\in N_w\cup N_z$, respectively $x\in N_w\cup N_z$. Conversely, under these conditions we can choose $x'\in N_w$ and $y'\in N_z$ with $\{x',y'\}=\{x,y\}$, and $x'\,w\,z\,y'\,b\,x'$ is a Hamiltonian cycle, so $G^\circ$ is 1-tough. There are seven admissible pairs $(N_w,N_z)$, and the number of edges is $3+|N_w|+|N_z|$. The pairs $(\{x\},\{y\})$, $(\{y\},\{x\})$, $(\{x,y\},\{x,y\})$ contribute $-1$ each and the four pairs with one singleton and one $\{x,y\}$ contribute $+1$ each. So $I(2)=1$. ∎

**Theorem 6.4.** For every prime $p$, $I(p)\equiv-1\pmod p$.

*Proof.* Identify $M$ with $\mathbb Z_p$ and let $\mathbb Z_p$ act by translation on $M$, fixing $x$, $y$ and $b$. This permutes $\mathcal G_p$ and preserves 1-toughness and the number of edges. Orbits have size $1$ or $p$, so $I(p)$ is congruent modulo $p$ to the signed count of the 1-tough fixed graphs.

A fixed $G^\circ$ is determined by $\alpha=[x\text{ is adjacent to all of }M]$, $\beta=[y\text{ is adjacent to all of }M]$ (otherwise $x$, respectively $y$, has no neighbour in $M$), and the set $C$ of classes $\{g,-g\}$ ($g\neq0$) for which all pairs $\{d,d+g\}$ inside $M$ are present. If $\alpha=0$, then $x$ is a leaf attached to $b$, and $S=\{y\}$ separates $\{x,b\}$ from $M$; so $G^\circ$ is not 1-tough. The same holds if $\beta=0$. If $\alpha=\beta=1$ and $C=\emptyset$, then $S=\{x,y\}$ leaves the $p+1\ge3$ isolated vertices $b$ and $M$. If $\alpha=\beta=1$ and $C$ contains the class of $g$, then $0,g,2g,\dots,(p-1)g$ is a Hamiltonian path $u_1\dots u_p$ of $G^\circ[M]$ ($g$ generates $\mathbb Z_p$), and $x\,b\,y\,u_1\dots u_p\,x$ is a Hamiltonian cycle, so $G^\circ$ is 1-tough.

For $p$ odd each class accounts for $p$ pairs, so $e(G^\circ)=2+2p+p|C|\equiv|C|\pmod2$, and the fixed 1-tough graphs contribute $\sum_{C\neq\emptyset}(-1)^{|C|}=0-1=-1$. For $p=2$ the only fixed 1-tough graph has $2+4+1=7$ edges and contributes $-1$. ∎

By Wilson's theorem $(p-1)!\equiv-1\pmod p$, so Theorem 6.4 and Proposition 6.3 agree with the possibility that $I(m)=(m-1)!$ for all $m$, which we leave open. Compare $J(m)=m!$.

## 7. Remarks

**Remark 7.1 (topology).** If $\mathcal P$ is a monotone property of graphs on $[n]$, $n\ge2$, the graphs not in $\mathcal P$ form a simplicial complex $\Delta$ on the vertex set $\binom{[n]}2$, and its reduced Euler characteristic is $\tilde\chi(\Delta)=-\sum_{G\notin\mathcal P}(-1)^{e(G)}=\chi(\mathcal P)$, because the sum over all graphs vanishes. So Corollary 5.3(1) says that for $3\le n\le8$ the complex of graphs that are not 1-tough has the same reduced Euler characteristic, $-(n-2)!$, as the complex of graphs that are not 2-connected.

**Remark 7.2 (evasiveness).** By the criterion of Rivest and Vuillemin [RV], a monotone property $\mathcal P$ with $\chi(\mathcal P)\neq0$ is evasive. Theorem 2.1 therefore shows that 2-connectivity is evasive for every $n\ge2$, and Corollary 5.3 that 1-toughness is evasive for $3\le n\le 8$. The latter is a special case of the theorem that every monotone graph property between Hamiltonicity and 1-toughness is evasive for every $n\ge3$, which is proved by a group-action argument in the package *Every graph property between Hamiltonicity and 1-toughness is evasive*.

## References

* [BBLSW] E. Babson, A. Björner, S. Linusson, J. Shareshian, V. Welker, *Complexes of not $i$-connected graphs*, Topology 38 (1999), 271–299.
* [Ch] V. Chvátal, *Tough graphs and hamiltonian circuits*, Discrete Math. 5 (1973), 215–228.
* [Dir] G. A. Dirac, *On rigid circuit graphs*, Abh. Math. Sem. Univ. Hamburg 25 (1961), 71–76.
* [RV] R. L. Rivest, J. Vuillemin, *On recognizing graph properties from adjacency matrices*, Theoret. Comput. Sci. 3 (1976), 371–384.
* [St2] R. P. Stanley, *Enumerative Combinatorics*, Vol. 2, Cambridge University Press, 1999.
