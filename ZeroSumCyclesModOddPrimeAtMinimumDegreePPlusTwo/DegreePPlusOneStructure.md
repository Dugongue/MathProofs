# Structure of a hypothetical counterexample at minimum degree $p+1$

We keep the conventions of [Cycles of weight divisible by an odd prime $p$ at minimum degree $p+2$](Proof.md): $p$ is an odd prime, graphs are finite and simple, every edge carries a weight in $\mathbb{Z}_p$ (vertex weights have been absorbed by Lemma 1.1 there), and a *zero cycle* is a cycle of weight $0$. Diwan's conjecture for $k = p$ [D] says that every such graph of minimum degree at least $p+1$ has a zero cycle. We prove an induction lemma that needs no degree condition on the vertices attached to the "closed" part of the graph, and derive two saturation properties that any counterexample must have.

Throughout, $G$ is a **2-connected** edge-weighted graph **with no zero cycle**. Its zero edges form a forest.

## Section 1. Definitions

A *state* $(T, s, U)$ is as in Section 2 of the main proof: $G[T]$ connected, $s \in T$, $U$ a component of $G - T$, and $s$ has a neighbour in $U$. In this file we always assume $|T| \ge 2$. For $x \in U$ put

* $R_U(x)$: the set of weights of $s$–$x$ paths whose vertices other than $s$ lie in $U$;
* $d(x) = |N(x) \cap (U \cup \{s\})|$ and $t(x) = |N(x) \cap (T \setminus \{s\})|$, so that $\deg(x) = d(x) + t(x)$;
* $C_T(x)$: the set of weights of $x$–$s$ paths whose vertices other than $x$ lie in $T$ (the edge $xs$ counts if present); we call these *closings*;
* $\varepsilon(x) = 1$ if $x \sim s$ and $w(xs) = 0$, and $\varepsilon(x) = 0$ otherwise;
* $A = \{x \in U : t(x) \ge 1\}$, the vertices of $U$ attached to $T \setminus \{s\}$.

Two vertices of $U$ are *zero-linked* if they are joined by a path of zero edges inside $G[U]$. The classes of this relation are the vertex sets of the trees of the forest of zero edges of $G[U]$; we call them the *zero trees of $U$*.

**Fact 1.1.** For every state and every $x \in U$, $\;|R_U(x)| \le p - |C_T(x)| + \varepsilon(x)$.

*Proof.* Let $a \in R_U(x)$ and $c \in C_T(x)$ with $a + c = 0$, realised by paths $P$ (through $U$) and $Q$ (through $T$). They meet only in $s$ and $x$. If they are not both the single edge $xs$, their union is a cycle of weight $0$, which is excluded. If both are the edge $xs$, then $2w(xs) = 0$, so $w(xs) = 0$, $\varepsilon(x) = 1$ and $a = c = 0$. Hence $R_U(x) \cap (-C_T(x))$ has at most $\varepsilon(x)$ elements, and $|R_U(x)| + |C_T(x)| - \varepsilon(x) \le p$. ∎

## Section 2. The induction lemma

**Lemma 2.1.** Let $(T, s, U)$ be a state with $|T| \ge 2$ such that

* **(H1)** $\deg_G(x) \ge p+1$ for every $x \in U \setminus A$, and
* **(H2)** $|C_T(x)| \ge 2$ for every $x \in A$.

Then there is a *unit*, namely either

* a *single*: some $x \in A$ with $|R_U(x)| \ge d(x)$, or
* a *pair*: two distinct zero-linked vertices $x, y \in A$ with $|R_U(x)| \ge d(x) - 1$ and $|R_U(y)| \ge d(y) - 1$.

No degree condition is imposed on the vertices of $A$.

*Proof.* First, $A \neq \emptyset$: otherwise every neighbour of $U$ outside $U$ is $s$, so $s$ separates $U$ from the nonempty set $T \setminus \{s\}$, contradicting 2-connectivity. We use induction on $|U|$.

If $|U| = 1$, then $U = \{x\}$ with $x \sim s$, $x \in A$ (as $A \ne \emptyset$), $R_U(x) = \{w(sx)\}$ and $d(x) = 1$: a single.

Let $|U| \ge 2$ and suppose there is no unit. In particular
$$|R_U(x)| \le d(x) - 1 \qquad \text{for all } x \in A. \tag{3}$$

**Case I: $s$ has exactly one neighbour $u_0$ in $U$, and $u_0 \in A$.** Let $U'$ be a component of $G[U] - u_0$ and consider the state $(T \cup \{u_0\}, u_0, U')$ with root $u_0$. A vertex $x \in U'$ is not adjacent to $s$. Hence its attachment to $(T \cup\{u_0\}) \setminus \{u_0\} = T$ equals $t(x)$, so the new attached set is $A \cap U'$, (H1) is inherited, and the new value of $d$ is $|N(x) \cap (U' \cup \{u_0\})| = d(x)$. Any closing $x \cdots s$ of $x$ extended by the edge $su_0$ is an $x$–$u_0$ path whose vertices other than $x$ lie in $T \cup \{u_0\}$; so the new closing set contains $C_T(x) + w(su_0)$ and (H2) holds. Prepending $su_0$ to a $u_0$–$x$ path inside $U' \cup \{u_0\}$ gives an $s$–$x$ path inside $U \cup \{s\}$, so $R_U(x)$ contains a translate of the new path set. Zero-linked vertices of $U'$ are zero-linked in $U$. By induction the new state has a unit, and by the above it is a unit of $(T, s, U)$. Contradiction.

**Case II: otherwise.** Then for every $u \in A$ some component of $G[U] - u$ contains a neighbour of $s$: either $s$ has two neighbours in $U$, or its only neighbour $u_0$ in $U$ is not in $A$, so $u_0 \ne u$.

Fix $u \in A$ and such a component $U'$, and consider the state $(T \cup \{u\}, s, U')$. Its attached set is $A' = (A \cap U') \cup (N(u) \cap U')$. (H1) holds since $U' \setminus A' \subseteq U \setminus A$. (H2) holds: for $x \in A \cap U'$ the closing set only grows, and for $x \in N(u) \cap U'$ it contains $w(xu) + C_T(u)$, which has at least two elements by (H2) for $u$. For $x \in U'$ the new values are $d'(x) = d(x) - [x \sim u]$ and $R'(x) := R_{U'}(x) \subseteq R_U(x)$. By induction the new state has a unit.

*Step 1: every vertex of this unit lies in $A$.* Let $x$ be a vertex of the unit with $x \notin A$. Then $x \in N(u)$, $\deg(x) \ge p+1$ by (H1), and all neighbours of $x$ lie in $U \cup \{s\}$, so $d'(x) = \deg(x) - 1 \ge p$ and the unit gives $|R'(x)| \ge d'(x) - 1 \ge p - 1$. On the other hand the new closing set $C'(x)$ contains the two values $w(xu) + C_T(u)$. If $x \not\sim s$ or $w(xs) \ne 0$, Fact 1.1 gives $|R'(x)| \le p - 2$. If $x \sim s$ and $w(xs) = 0$, then $C'(x)$ also contains $0 = w(xs)$, and $0 \notin w(xu) + C_T(u)$, since otherwise $x$, $u$, a closing of $u$, and the edge $sx$ would form a zero cycle; so $|C'(x)| \ge 3$ and Fact 1.1 gives $|R'(x)| \le p - 3 + 1 = p - 2$. Both cases contradict $|R'(x)| \ge p-1$.

*Step 2: an arc out of $u$.* Call $x \in A$ *strong* if $|R_U(x)| = d(x) - 1$. Two zero-linked strong vertices would form a pair unit of $(T,s,U)$, so each zero tree of $U$ contains at most one strong vertex. Say that $z \in A \cap U'$ *qualifies* if $z \sim u$ and $R_U(z) = R_{U'}(z)$, i.e. every value of $R_U(z)$ is realised by an $s$–$z$ path avoiding $u$.

* If the unit is a single $x$, then $d(x) - [x\sim u] = d'(x) \le |R'(x)| \le |R_U(x)| \le d(x) - 1$ by (3). Hence $x \sim u$, $|R'(x)| = |R_U(x)| = d(x) - 1$, so $x$ is strong and qualifies.
* If the unit is a pair $x, y$ (zero-linked in $U'$, hence in $U$), then not both are strong. If, say, $|R_U(x)| \le d(x) - 2$, then $d(x) - [x \sim u] - 1 \le |R'(x)| \le |R_U(x)| \le d(x) - 2$, so $x \sim u$ and $R'(x) = R_U(x)$: every non-strong member of the pair qualifies.

So some vertex qualifies. Choose one, $z$, as follows: if the unit is a pair and some qualifying member has an edge of nonzero weight to $u$, choose such a member; otherwise choose any qualifying vertex. Write $u \to z$, and fix one such arc for each $u \in A$. Note that if both members of a pair are adjacent to $u$, not both edges are zero edges, for otherwise these two edges and the zero path between the members inside $U'$ would form a zero cycle.

*Step 3: zero arcs point towards the strong vertex.* Suppose $u \to z$ and $w(uz) = 0$. Then $u$ and $z$ lie in one zero tree $\tau$ of $U$. If the unit was a single, $z$ is strong, so $z$ is the strong vertex $\sigma$ of $\tau$. If the unit was a pair $\{z, y\}$, then $y$ does not qualify: otherwise $w(uy) \ne 0$ (not both edges are zero) and the rule would have chosen $y$. Since non-strong members qualify, $y$ is strong, so $y = \sigma$ is the strong vertex of $\tau$; moreover the zero path from $z$ to $y$ lies in $U'$ and avoids $u$, so the path from $u$ to $\sigma$ in the tree $\tau$ starts with the edge $uz$. In both cases $u \ne \sigma$ and $z$ is the neighbour of $u$ on the $\tau$-path from $u$ to $\sigma$. Consequently there are no two arcs $u \to z$ and $z \to u$ with $w(uz) = 0$: the distance to $\sigma$ in $\tau$ would have to decrease in both directions.

*Step 4: a directed cycle.* Every $u \in A$ has an arc to some $z \in A \setminus \{u\}$ with $z \sim u$, so there is a directed cycle $v_0 \to v_1 \to \dots \to v_{L-1} \to v_0$ with $L \ge 2$. Appending the edge $v_{i+1}v_i$ to $s$–$v_{i+1}$ paths avoiding $v_i$ gives $R_U(v_i) \supseteq R_U(v_{i+1}) + w(v_iv_{i+1})$. As in the proof of Lemma 2.1 of the main proof, all these inclusions are equalities and $R_U(v_0) = R_U(v_0) + W$ with $W = \sum_i w(v_iv_{i+1})$. If $W = 0$ and $L \ge 3$, the directed cycle is a zero cycle of $G$. If $W = 0$ and $L = 2$, then $w(v_0v_1) = 0$ ($p$ odd) and we have two opposite zero arcs, excluded by Step 3. If $W \ne 0$, then $R_U(v_0) = \mathbb{Z}_p$ ($p$ prime), and every value is $w(P') + w(v_1v_0)$ with $P'$ an $s$–$v_1$ path inside $U \cup \{s\}$ avoiding $v_0$. Take $t \in N(v_0) \cap (T \setminus \{s\})$ (it exists as $v_0 \in A$) and a $t$–$s$ path $Q$ in $G[T]$. Choosing $w(P') + w(v_1v_0) = -(w(v_0t) + w(Q))$, the cycle $P' \cup \{v_1v_0, v_0t\} \cup Q$ has weight $0$. Contradiction. ∎

## Section 3. Consequences

**Corollary 3.1 (rich states do not exist).** Suppose $G$ has a state $(T, s, U)$ with $|T| \ge 2$ such that $\deg(x) \ge p+1$ for all $x \in U$, and for every $x \in A$
$$|C_T(x)| \ge 2 \quad\text{and}\quad |C_T(x)| \ge t(x) + \varepsilon(x),$$
and no two zero-linked vertices $x \ne y$ of $A$ both satisfy $|C_T(x)| = t(x) + \varepsilon(x)$. Then we have a contradiction; that is, such a state (a *rich state*) does not exist.

*Proof.* Lemma 2.1 applies and gives a unit. For a single $x$: $|R_U(x)| \ge d(x) = \deg(x) - t(x) \ge p + 1 - t(x)$, but Fact 1.1 gives $|R_U(x)| \le p - |C_T(x)| + \varepsilon(x) \le p - t(x)$. For a pair, one member $x$ has $|C_T(x)| \ge t(x) + \varepsilon(x) + 1$, so $|R_U(x)| \le p - t(x) - 1$, while $d(x) - 1 \ge p - t(x)$. Both contradict the unit. ∎

**Remark 3.2 (a sufficient condition for the conjecture).** Suppose that every 2-connected zero-cycle-free edge-weighted graph $B$ in which all vertices except possibly one vertex $z$ have degree at least $p+1$ has a rich state with $z \in T$ (any $T$ if there is no exceptional vertex). Then Diwan's conjecture holds for $k = p$. Indeed, let $G$ be a counterexample of minimum degree at least $p+1$, with vertex weights absorbed. Take an end block $B$ of a component of $G$ (a block with at most one cut vertex $z$). It is not a single edge, since a vertex of degree $1$ would then exist, so $B$ is 2-connected; every vertex of $B$ other than $z$ has all its neighbours in $B$, hence degree at least $p+1$ in $B$; and $B$ has no zero cycle. A rich state of $B$ with $z \in T$ contradicts Corollary 3.1 (only vertices of $U$ need degree $p+1$). Whether rich states always exist is open.

**Theorem 3.3 (many path weights).** Let $x \ne y$ be vertices of $G$ such that every vertex other than $x, y$ has degree at least $p+1$ and $\deg(x) \ge p$. Then the set $R^x(y)$ of weights of $x$–$y$ paths in $G$ satisfies
$$|R^x(y)| \ge \min\bigl(p-1, \deg(y)\bigr).$$
In particular, if $G$ has minimum degree at least $p+1$, any two vertices are joined by paths of at least $p-1$ distinct weights.

*Proof.* Suppose not. Then $R^x(y)$ misses two distinct values $\beta_1, \beta_2$, and $|R^x(y)| \le \deg(y) - 1$. Choose $e \in \mathbb{Z}_p$ with $\beta_1 + \beta_2 + 2e \ne 0$ (possible since $2$ is invertible) and put $q_i = -\beta_i - e$. Build $G'$ from $G$ by adding new vertices $a, m_1, m_2, b$ and edges $xa$ (weight $e$), $am_1, am_2$ (weight $0$), $m_1b$ (weight $q_1$), $m_2b$ (weight $q_2$), $by$ (weight $0$).

$G'$ is 2-connected: it arises from $G$ by adding the ear $x\,a\,m_1\,b\,y$ between the distinct vertices $x, y$ and then the ear $a\,m_2\,b$ between the distinct vertices $a, b$.

$G'$ has no zero cycle. The new vertices are entered from $G$ only through the edges $xa$ and $by$. So a cycle of $G'$ not in $G$ is either the 4-cycle $a\,m_1\,b\,m_2$, of weight $q_1 + q_2 = -(\beta_1+\beta_2+2e) \ne 0$, or consists of $x\,a\,m_i\,b\,y$ (weight $e + q_i = -\beta_i$) and an $x$–$y$ path $P$ of $G$, with total weight $w(P) - \beta_i \ne 0$ because $w(P) \in R^x(y)$.

Consider the state $(T, s, U) = (\{a, m_1, m_2, b\}, a, V(G))$ of $G'$. Here $A = \{y\}$. (H1) holds: $\deg_{G'}(x) = \deg(x) + 1 \ge p+1$, and other vertices of $U \setminus A$ keep their degrees $\ge p+1$. (H2) holds: $C_T(y) = \{q_1, q_2\}$ and $q_1 \ne q_2$. By Lemma 2.1 there is a unit, necessarily a single since $|A| = 1$: $|R_U(y)| \ge d(y) = \deg_G(y)$. But $R_U(y) = e + R^x(y)$, so $|R^x(y)| \ge \deg(y)$, a contradiction. ∎

**Theorem 3.4 (cycle weights through an edge).** Suppose $G$ has minimum degree at least $p+1$, and let $vx$ be an edge. Then every nonzero element of $\mathbb{Z}_p$ is the weight of a cycle of $G$ through the edge $vx$.

*Proof.* Let $\mathcal{W}$ be the set of weights of cycles through $vx$; $0 \notin \mathcal{W}$. Suppose $\gamma \ne 0$ and $\gamma \notin \mathcal{W}$. Let $N_2 = N(v) \setminus \{x\}$, which is nonempty. Build $G'$ from $G - v$ by adding new vertices $s, b, m_1, m_2$ and edges $sx$ (weight $w(vx)$), $by$ for every $y \in N_2$ (weight $w(vy)$), $sm_1, sm_2, m_1b$ (weight $0$) and $m_2b$ (weight $-\gamma$).

$G'$ has no zero cycle. The neighbours of $s$ are $x, m_1, m_2$; those of $m_i$ are $s, b$. A cycle through $s$ either is $s\,m_1\,b\,m_2$, of weight $-\gamma \ne 0$, or uses the edge $sx$ and one $m_i$: it is $s\,x\,P\,y\,b\,m_i\,s$ with $P$ a path in $G - v$ and $y \in N_2$, and its weight is $\omega + w(m_ib)$, where $\omega = w(vx) + w(P) + w(yv) \in \mathcal{W}$ is the weight of the cycle $v\,x\,P\,y\,v$ of $G$. This is $\omega \ne 0$ for $i = 1$ and $\omega - \gamma \ne 0$ for $i = 2$. A cycle through $b$ but not $s$ avoids $m_1, m_2$, so it is $b\,y\,P\,y'\,b$ with $y, y' \in N_2$, of the same weight as the cycle $v\,y\,P\,y'\,v$ of $G$, hence nonzero. Other cycles are cycles of $G - v$.

$G'$ is 2-connected. $G - v$ is connected. Deleting $s$, $b$ or some $m_i$ leaves $G - v$ with the remaining new vertices attached to it. Deleting $z \in V(G) \setminus \{v\}$: every component $K$ of $G - v - z$ contains a neighbour of $v$ (as $G - z$ is connected), hence is joined to $s$ or to $b$, and $s$, $b$ are joined through $m_1$.

Consider the state $(\{s, m_1, m_2, b\}, s, V(G) \setminus \{v\})$ of $G'$. Its attached set is $A = N_2$. (H1) holds: vertices outside $N_2$ have the same degree in $G'$ as in $G$ (for $x$, the edge $xv$ is replaced by $xs$). (H2) holds: for $y \in N_2$, the closings $y\,b\,m_1\,s$ and $y\,b\,m_2\,s$ have the distinct weights $w(vy)$ and $w(vy) - \gamma$. Lemma 2.1 gives a unit. For $y \in N_2$ we have $y \not\sim s$, $\varepsilon(y) = 0$, and $d(y) = \deg_G(y) - 1 \ge p$, while Fact 1.1 gives $|R_U(y)| \le p - 2$. A single needs $|R_U(y)| \ge p$ and a pair needs $|R_U(y)| \ge p - 1$. Contradiction. ∎

Theorems 3.3 and 3.4 say that a 2-connected counterexample at minimum degree $p+1$ is *saturated*: between any two vertices almost all path weights occur, and every edge lies on cycles of every nonzero weight. These properties do not by themselves give a contradiction.

## References

* [D] A. A. Diwan, *Cycles of weight divisible by $k$*, arXiv:2407.01198 (2024).
