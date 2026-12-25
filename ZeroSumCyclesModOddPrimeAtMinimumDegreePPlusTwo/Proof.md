# Cycles of weight divisible by an odd prime $p$ at minimum degree $p+2$

All graphs are finite, simple and undirected. A *weighting* of a graph $G$ assigns an integer $w(v)$ to every vertex and an integer $w(e)$ to every edge. The weight $w(H)$ of a subgraph $H$ is the sum of the weights of its vertices and edges.

Diwan [D, Theorem 2] proved that for every $k \ge 2$, every weighted graph of minimum degree at least $2k-1$ has a cycle whose weight is divisible by $k$ (in fact for weights in any abelian group of order $k$). He conjectured that minimum degree $k+1$ suffices [D, abstract and Question 2], and showed by examples that minimum degree $k$ does not. We prove the following.

**Theorem 1.** Let $p$ be an odd prime. Every weighted graph of minimum degree at least $p+2$ has a cycle whose weight is divisible by $p$.

For $p = 3$ this is Diwan's bound $2p-1 = 5$; for every prime $p \ge 5$ it improves $2p-1$ to $p+2$, one more than the conjectured value $p+1$. Theorem 1 is a special case of a sharper statement, Theorem 2 below, which allows minimum degree $p+1$ provided the zero-weight edges can be oriented with small in-degrees.

---

## Section 1. Reduction to edge weights in $\mathbb{Z}_p$

Let $p$ be an odd prime and let $h = (p+1)/2$, so that $2h \equiv 1 \pmod p$.

**Lemma 1.1.** For a weighting $w$ of $G$ define, for every edge $uv$,
$$w'(uv) = w(uv) + h\,\bigl(w(u) + w(v)\bigr) \pmod p .$$
Then $w'(C) \equiv w(C) \pmod p$ for every cycle $C$ of $G$, where $w'(C)$ is the sum of $w'$ over the edges of $C$.

*Proof.* Every vertex of a cycle lies on exactly two edges of the cycle. Hence $\sum_{uv \in E(C)} h(w(u)+w(v)) = 2h \sum_{v \in V(C)} w(v) \equiv \sum_{v\in V(C)} w(v)$. ∎

From now on in this file, a *weighted graph* is a graph with a weight $w(e) \in \mathbb{Z}_p$ on every edge and no vertex weights. The weight of a path or cycle is the sum of the weights of its edges. A *zero cycle* is a cycle of weight $0$, and a *zero edge* is an edge of weight $0$. We write $Z$ for the set of zero edges. By Lemma 1.1, Theorem 1 follows once we show that every edge-weighted graph of minimum degree at least $p+2$ has a zero cycle.

If $G$ has no zero cycle, then $Z$ contains no cycle, so $(V(G), Z)$ is a forest.

---

## Section 2. States and the main lemma

Throughout this section $G$ is an edge-weighted graph (weights in $\mathbb{Z}_p$, $p$ an odd prime) **with no zero cycle**, and $O$ is a fixed orientation of the forest $Z$. For a vertex $x$ let $c(x)$ be the in-degree of $x$ in $O$. For $X \subseteq V(G)$ let $N(X)$ be the set of vertices outside $X$ having a neighbour in $X$.

**Definition (state).** A *state* is a triple $(T, s, U)$ where $T \subseteq V(G)$ is nonempty and $G[T]$ is connected, $s \in T$, $U$ is the vertex set of a connected component of $G - T$, and $s$ has a neighbour in $U$. For $x \in U$ we define:

* $R_U(x) \subseteq \mathbb{Z}_p$, the set of weights of the $s$–$x$ paths all of whose vertices other than $s$ lie in $U$. Since $G[U]$ is connected and $s$ has a neighbour in $U$, this set is nonempty.
* $c_U(x)$, the number of edges of $Z$ with both ends in $U$ that $O$ orients towards $x$.
* $d_U(x) = |N(x) \cap (U \cup \{s\})| - c_U(x)$.

Note that $U \cap N(T) \neq \emptyset$, because $s$ has a neighbour in $U$.

**Lemma 2.1 (main lemma).** Let $(T, s, U)$ be a state such that $\deg_G(u) - c(u) \ge p+1$ for every $u \in U$. Then some $x \in U \cap N(T)$ satisfies $|R_U(x)| \ge d_U(x)$.

*Proof.* Induction on $|U|$.

*Base, $|U| = 1$.* Then $U = \{x\}$ and $x$ is adjacent to $s$. We have $R_U(x) = \{w(sx)\}$, $|N(x) \cap (U \cup \{s\})| = 1$ and $c_U(x) = 0$, so $|R_U(x)| = 1 = d_U(x)$, and $x \in N(T)$.

*Induction step.* Let $|U| \ge 2$ and suppose, for a contradiction, that
$$|R_U(x)| \le d_U(x) - 1 \quad\text{for every } x \in U \cap N(T). \tag{1}$$
Fix any $u \in U \cap N(T)$ and put $T' = T \cup \{u\}$. Then $G[T']$ is connected. Every component $U'$ of $G[U] - u$ is a component of $G - T'$, and $u$ has a neighbour in $U'$ because $G[U]$ is connected. For $x \in U'$ the neighbours of $x$ in $U$ lie in $U' \cup \{u\}$, so
$$|N(x)\cap(U\cup\{s\})| = |N(x)\cap(U'\cup\{s\})| + [x \sim u], \qquad c_{U'}(x) = c_U(x) - [\,ux \in Z \text{ and } O \text{ orients } ux \text{ towards } x\,], \tag{2}$$
where $[\cdot]$ is $1$ if the condition holds and $0$ otherwise. In particular $c_{U'}(x) \le c_U(x) \le c(x)$. The hypothesis of the lemma holds for every vertex of $U'$, since $U' \subseteq U$.

*Case (a): $s$ has no neighbour in $U \setminus \{u\}$.* Let $U'$ be any component of $G[U] - u$. Then $(T', u, U')$ is a state (with root $u$). By induction there is $v \in U' \cap N(T')$ with $|R'(v)| \ge |N(v)\cap(U'\cup\{u\})| - c_{U'}(v)$, where $R'(v)$ is the set of weights of $u$–$v$ paths with all vertices other than $u$ in $U'$. Prepending the edge $su$ to such a path gives an $s$–$v$ path with all vertices other than $s$ in $U$, so $R_U(v) \supseteq w(su) + R'(v)$ and $|R_U(v)| \ge |R'(v)|$. Since $v \ne u$ is not adjacent to $s$, we have $|N(v)\cap(U\cup\{s\})| = |N(v) \cap U| = |N(v)\cap (U' \cup\{u\})|$. Together with $c_{U'}(v) \le c_U(v)$ this gives $|R_U(v)| \ge d_U(v)$.
If $v \in N(T)$, this contradicts (1). Otherwise $v$ has no neighbour in $T$, so all neighbours of $v$ lie in $U' \cup \{u\}$, and then $|R'(v)| \ge \deg_G(v) - c(v) \ge p+1$. This is impossible because $R'(v) \subseteq \mathbb{Z}_p$.

*Case (b): some component $U'$ of $G[U] - u$ contains a neighbour of $s$.* Then $(T', s, U')$ is a state. By induction there is $v \in U' \cap N(T')$ with $|R_{U'}(v)| \ge d_{U'}(v)$.

* Suppose $v \notin N(T)$. Then $v \sim u$, $v$ is not adjacent to $s$, and all neighbours of $v$ lie in $U' \cup \{u\}$. Hence $|N(v) \cap (U' \cup\{s\})| = \deg_G(v) - 1$ and $|R_{U'}(v)| \ge \deg_G(v) - 1 - c(v) \ge p$, so $R_{U'}(v) = \mathbb{Z}_p$. Since $u \in N(T)$ and $G[T]$ is connected, there is a $u$–$s$ path $Q$ with all vertices other than $u$ in $T$. Choose an $s$–$v$ path $P$ with all vertices other than $s$ in $U'$ and $w(P) = -\bigl(w(vu) + w(Q)\bigr)$. The paths $P$ and $Q$ meet only in $s$, and $u \notin U'$, so $P \cup \{vu\} \cup Q$ is a cycle (it has at least three edges). Its weight is $0$, a contradiction.
* Hence $v \in N(T)$, and (1) applies to $v$. Since $R_{U'}(v) \subseteq R_U(v)$, (2) gives
$$d_{U'}(v) \le |R_{U'}(v)| \le |R_U(v)| \le d_U(v) - 1 = d_{U'}(v) + [v\sim u] - [\,uv \in Z \text{ oriented towards } v\,] - 1 .$$
Therefore $v \sim u$, the edge $uv$ is not a zero edge oriented towards $v$, and $|R_{U'}(v)| = |R_U(v)|$, so $R_U(v) = R_{U'}(v)$. Thus *every value in $R_U(v)$ is the weight of an $s$–$v$ path with all vertices other than $s$ in $U$ that avoids $u$.*

In case (b) we write $u \to v$. Case (a) always gives a contradiction, so every $u \in U \cap N(T)$ has an arc $u \to v$ to some $v \in U \cap N(T)$ with $v \ne u$ and $v \sim u$; fix one such arc for each $u$. The resulting digraph on the nonempty finite set $U \cap N(T)$ has all out-degrees at least $1$, so it contains a directed cycle $v_0 \to v_1 \to \dots \to v_{L-1} \to v_0$ with $L \ge 2$ (indices modulo $L$).

Because $v_i \to v_{i+1}$, every value of $R_U(v_{i+1})$ is the weight of a path from $s$ to $v_{i+1}$ inside $U \cup \{s\}$ avoiding $v_i$; appending the edge $v_{i+1}v_i$ gives an $s$–$v_i$ path inside $U \cup \{s\}$. Hence
$$R_U(v_i) \supseteq R_U(v_{i+1}) + w(v_iv_{i+1}) \qquad (0 \le i < L).$$
Going once around the cycle, all the sets $R_U(v_i)$ have the same size, so all these inclusions are equalities, and $R_U(v_0) = R_U(v_0) + W$ where $W = \sum_{i} w(v_iv_{i+1})$.

* If $W = 0$ and $L \ge 3$, then $v_0v_1\cdots v_{L-1}$ is a zero cycle of $G$.
* If $W = 0$ and $L = 2$, then $2w(v_0v_1) = 0$, so $w(v_0v_1) = 0$ because $p$ is odd. Thus $v_0v_1 \in Z$, and $O$ orients it towards one of its ends, say $v_1$. But the arc $v_0 \to v_1$ requires that $v_0v_1$ is not a zero edge oriented towards $v_1$. Contradiction.
* If $W \ne 0$, then $W$ generates $\mathbb{Z}_p$ because $p$ is prime, and the nonempty set $R_U(v_0)$ is invariant under adding $W$, so $R_U(v_0) = \mathbb{Z}_p$. Since $R_U(v_0) = R_U(v_1) + w(v_0v_1)$ and every value of $R_U(v_1)$ is realised by a path avoiding $v_0$, every element of $\mathbb{Z}_p$ equals $w(P') + w(v_1v_0)$ for some $s$–$v_1$ path $P'$ inside $U \cup \{s\}$ that avoids $v_0$. Pick $t \in N(v_0) \cap T$ and a $t$–$s$ path $Q$ in $G[T]$ (trivial if $t = s$). Choose $P'$ with $w(P') + w(v_1v_0) = -\bigl(w(v_0t) + w(Q)\bigr)$. Then $P' \cup \{v_1v_0, v_0t\} \cup Q$ is a cycle: $P'$ lies in $U \cup \{s\}$ and avoids $v_0$, and $Q$ lies in $T$. (If $t = s$, the edge $sv_0$ is not on $P'$ because $P'$ avoids $v_0$.) It has at least three edges and weight $0$. Contradiction.

All cases are contradictory, so (1) fails, which proves the lemma. ∎

---

## Section 3. The theorems

**Theorem 2.** Let $p$ be an odd prime and let $G$ be a graph with integer vertex and edge weights. Let $w'$ be the edge weighting of Lemma 1.1 and $Z$ the set of edges with $w'(e) \equiv 0 \pmod p$. If $Z$ has an orientation in which every vertex $x$ satisfies
$$\deg_G(x) - \mathrm{indeg}(x) \ge p+1,$$
then $G$ has a cycle whose weight is divisible by $p$.

More precisely, it suffices that there are a vertex $s$ with at least one neighbour and a component $U$ of $G - s$ containing a neighbour of $s$ such that the inequality holds for every $x \in U$.

*Proof.* By Lemma 1.1 it suffices to find a cycle of $w'$-weight $0$ in $\mathbb{Z}_p$. Suppose there is none. Then $Z$ is a forest; let $O$ be the given orientation and $c$ its in-degree function. With $s$ and $U$ as in the second paragraph (any vertex with a neighbour works under the first hypothesis), $(\{s\}, s, U)$ is a state satisfying the hypothesis of Lemma 2.1. So some $x \in U \cap N(s)$ has $|R_U(x)| \ge d_U(x)$. All neighbours of $x$ lie in $U \cup \{s\}$, hence
$$d_U(x) = \deg_G(x) - c_U(x) \ge \deg_G(x) - c(x) \ge p+1,$$
while $|R_U(x)| \le p$. This contradiction proves the theorem. ∎

To apply Theorem 2 we need orientations of forests with bounded in-degrees.

**Lemma 3.1 (orienting a forest).** Let $F$ be a forest and $b : V(F) \to \mathbb{Z}_{\ge 0}$. Then $F$ has an orientation with $\mathrm{indeg}(x) \le b(x)$ for all $x$ if and only if every subtree $S$ of $F$ (a connected subgraph, identified with its vertex set) satisfies $\sum_{x \in S} b(x) \ge |S| - 1$.

*Proof.* Necessity: the $|S| - 1$ edges of a subtree $S$ point into vertices of $S$. Sufficiency, by induction on $|V(F)|$; we may treat each tree separately and assume $F$ is a tree with at least two vertices. Let $\ell$ be a leaf with neighbour $m$. If $b(\ell) \ge 1$, orient $m\ell$ towards $\ell$ and apply induction to $F - \ell$ with $b$ restricted; the condition holds for subtrees of $F - \ell$, which are subtrees of $F$. If $b(\ell) = 0$, orient $\ell m$ towards $m$ and apply induction to $F - \ell$ with $b'(m) = b(m) - 1$ and $b' = b$ elsewhere. Here $b'(m) \ge 0$ because the subtree $\{\ell, m\}$ gives $b(m) = b(\ell) + b(m) \ge 1$. A subtree $S'$ of $F - \ell$ not containing $m$ is unaffected; if $m \in S'$, then $S' \cup \{\ell\}$ is a subtree of $F$, so $\sum_{S'} b = \sum_{S' \cup \{\ell\}} b \ge |S'|$, i.e. $\sum_{S'} b' \ge |S'| - 1$. Adding back the edge at $\ell$ raises the in-degree of $m$ by one, which is within $b(m)$. ∎

(This is the forest case of Hakimi's orientation theorem [H].)

**Corollary 3.2.** Let $p$ be an odd prime and $G$ a weighted graph, with $w'$ and $Z$ as in Theorem 2. Then $G$ has a cycle of weight divisible by $p$ in each of the following cases.

1. (Theorem 1.) $G$ has minimum degree at least $p+2$.
2. $G$ has minimum degree at least $p+1$ and $Z = \emptyset$, i.e. $w(uv) + h(w(u)+w(v)) \not\equiv 0 \pmod p$ for every edge $uv$.
3. $G$ has minimum degree at least $p+1$, $Z$ is a forest, and every subtree $S$ of $Z$ satisfies $\sum_{x \in S} (\deg_G(x) - p - 1) \ge |S| - 1$. For instance, this holds when every tree of $Z$ contains at most one vertex of degree exactly $p+1$.

*Proof.* If $Z$ contains a cycle, that cycle has weight $\equiv 0$ by Lemma 1.1. Otherwise $Z$ is a forest. In case 1, orient each tree of $Z$ away from a chosen root; every vertex then has in-degree at most $1$, and $\deg_G(x) - 1 \ge p+1$. In case 2 there is nothing to orient. In case 3, Lemma 3.1 with $b(x) = \deg_G(x) - p - 1 \ge 0$ gives an orientation with $\deg_G(x) - \mathrm{indeg}(x) \ge p+1$; in the special case, root each tree of $Z$ at its vertex of degree $p+1$ (if any) and orient away from the root. Theorem 2 finishes the proof. ∎

**Remarks.**

* *Where primality and oddness are used.* That $p$ is odd is used in Lemma 1.1 and in the case $L = 2$ of Lemma 2.1 ($2a = 0 \Rightarrow a = 0$); that $p$ is prime is used in the case $W \neq 0$ (a nonempty subset of $\mathbb{Z}_p$ invariant under a nonzero translation is all of $\mathbb{Z}_p$). For composite odd $k$ the last step only shows that $R_U(v_0)$ is a union of cosets of the subgroup generated by $W$, and the argument does not go through.
* *The only obstruction at degree $p+1$.* At minimum degree $p+1$ the proof of Theorem 2 fails only because a zero edge may have to be oriented into a vertex of degree exactly $p+1$. By Corollary 3.2(3), a counterexample to Diwan's conjecture for $k = p$ must contain a tree of zero edges (after Lemma 1.1) with at least two vertices of degree $p+1$; more precisely some subtree $S$ of $Z$ violates $\sum_{x\in S}(\deg(x)-p-1) \ge |S|-1$. Diwan's examples of minimum degree $k$ without zero cycles [D] indeed consist of a tree of zero edges completely joined to a clique.

---

## References

* [D] A. A. Diwan, *Cycles of weight divisible by $k$*, arXiv:2407.01198 (2024). Theorem 2 (minimum degree $2k-1$, weights in an abelian group of order $k$); Question 2 and the conjecture of minimum degree $k+1$; examples of minimum degree $k$ without zero cycles.
* [H] S. L. Hakimi, *On the degrees of the vertices of a directed graph*, J. Franklin Inst. 279 (1965), 290–308.
