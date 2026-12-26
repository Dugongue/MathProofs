# Inclusion matchings at reflected thresholds in directed graphs

We give weighted tail and matching theorems for the rooted-set systems of [Hachimori and Kashiwabara, Conjecture 6.1](https://arxiv.org/abs/2511.19833). They apply to arbitrary increasing vertex costs, to upward families, and to certain systems with several rules per root. The proof uses a simultaneous inequality for sets hitting a prescribed target. All arguments are included.

## 1. A matching theorem

Let $G$ be a finite directed graph on $V$ without sinks, allowing loops. A subset $X$ is viable if every vertex in $X$ has a successor in $X$. An upward family $\mathcal A$ of viable sets contains every viable superset of each of its members. Suppose
$$
w_v\ge0,\qquad w_u\le w_v\quad\text{for each edge }u\to v .
$$
Write $w(X)=\sum_{v\in X}w_v$ and $C=w(V)$.

**Theorem 1.** Fix $k<C/2$. There is an injection from the members $X$ of $\mathcal A$ with $w(X)\le k$ to members $Y$ of $\mathcal A$ with $w(Y)\ge C-k$, such that $X\subseteq Y$.

There is also a version requiring the images to hit any prescribed nonempty $I\subseteq V$. Put $q=\min_{v\in I}w_v$. For this version take as domain all members with $w(X)\le k$ satisfying at least one of
$$
X\cap I\ne\varnothing,\qquad w(X)>k-q .
$$
Every image must satisfy $Y\cap I\ne\varnothing$, in addition to the original conditions.

The injection can depend on $k$. In a graph consisting of a loop and a separate directed two-cycle with unit costs, both the empty set and the loop singleton would have to go to $V$ if a single inclusion matching were required to work for every threshold on the entire viable family.

## 2. Tail inequalities

Write $\mathcal A(I)$ for the members meeting $I$. For real $x$ define
$$
D_C(\mathcal A;x)=
\sum_{X\in\mathcal A}
\left(\mathbf1_{\{w(X)>x\}}-\mathbf1_{\{C-w(X)>x\}}\right),
\qquad
J_a(X;x)=\mathbf1_{[C-a-w(X),\,C-w(X))}(x).
$$
We keep $C$ fixed in the notation $J$ within each induction step.

**Theorem 2.** Under the hypotheses on $G,w,\mathcal A$, at every real $x$,
$$
D_C(\mathcal A;x)\ge0,\qquad
D_C(\mathcal A(I);x)\ge
\sum_{X\in\mathcal A\setminus\mathcal A(I)}J_q(X;x).
\tag{1}
$$
The second assertion assumes $I$ nonempty.

**Proof.** Use induction on the number of vertices. At zero vertices the first inequality is immediate. Write $\mathcal A$ as the viable members of an upward family $\mathcal U$ in the Boolean lattice, by taking its upward closure. For the first inequality choose any vertex $v$ and for the second choose $v\in I$. Put $c=w_v$.

Delete $v$. Write $W$ for all vertices from which a cycle can still be reached, $b=C-w(W)$, and $\mathcal P$ for the viable members on the induced graph on $W$ belonging to $\mathcal U$. This induced graph has no sinks. Every viable set avoiding $v$ is contained in $W$, by following successors. Thus the sets avoiding $v$ in the family being evaluated are $\mathcal B=\mathcal P$ in the first case and $\mathcal B=\mathcal P(I\cap W)$ in the second. In either case $\mathcal B$ is upward within the viable sets on $W$. Its contribution is
$$
D_C(\mathcal B;x)=D_{C-b}(\mathcal B;x)-\sum_{X\in\mathcal B}J_b(X;x)
\ \ge\ -\sum_{X\in\mathcal B}J_b(X;x).
\tag{2}
$$

For sets containing $v$, instead use the whole graph on $V\setminus\{v\}$ with a loop added at every former predecessor of $v$ among those vertices. Again there are no sinks, and costs still increase weakly along edges. Let $\mathcal Q$ be the viable sets $Y$ of this graph with $Y\cup\{v\}\in\mathcal U$. Put $\mathcal R=\mathcal Q$ if $v$ has a loop in $G$ and $\mathcal R=\mathcal Q(N^+(v))$ otherwise, where $N^+(v)$ denotes its original set of successors. Then the sets counted that contain $v$ are precisely the $Y\cup\{v\}$ with $Y\in\mathcal R$.

Their contribution equals
$$
D_{C-c}(\mathcal R;x-c)+\sum_{Y\in\mathcal R}J_c(Y;x)
\ \ge\ \sum_{Y\in\mathcal Q}J_c(Y;x).
\tag{3}
$$
Indeed $\mathcal Q$ is upward among viable sets of the smaller graph. In the loop case the first inductive inequality suffices. Otherwise the minimum cost $a$ of a successor of $v$ satisfies $a\ge c$. The second inductive inequality at $x-c$ supplies, after translation to $x$, the interval $[C-a-w(Y),C-w(Y))$ for each $Y\in\mathcal Q\setminus\mathcal R$. This contains the interval needed for $J_c$.

Finally,
$$
\sum_{Y\in\mathcal Q}J_c(Y;x)\ \ge\ \sum_{X\in\mathcal P}J_b(X;x).
\tag{4}
$$
Each vertex outside $W\cup\{v\}$ has a path to $v$ because it cannot reach a cycle avoiding $v$. A shortest path stays outside $W$ and implies that its starting vertex has cost at most $c$. Order these vertices by increasing distance to $v$, so each has an edge to $v$ or to an earlier vertex. For each $X\in\mathcal P$, adjoining any initial segment of this list gives a member $Y\in\mathcal Q$. These sets are distinct across all choices since their intersection with $W$ recovers $X$. The added cost advances from zero to $b-c$ in steps of at most $c$. Thus the intervals of length $c$ ending at $C-w(Y)$ cover the interval of length $b$ ending at $C-w(X)$. If $c=0$ then $b=0$ and the required interval is empty.

Adding (2)–(4) gives at least the sum of $J_b(X;x)$ over $\mathcal P\setminus\mathcal B$. This proves the first case. In the second case $\mathcal P\setminus\mathcal B$ is precisely $\mathcal A\setminus\mathcal A(I)$ and $b\ge c\ge q$. This proves (1). $\square$

**Proof of Theorem 1.** Take the left limit in (1) at $x=C-k$. The first assertion compares the number of sets of cost at least $C-k$ to the number of cost at most $k$. The second compares the same counts within $\mathcal A(I)$, with the extra demand on the low side from sets avoiding $I$ with $k-q<w(X)\le k$.

Apply the appropriate inequality to the upward closure within $\mathcal A$ of any subcollection of the desired domain. Every member of the subcollection contributes to the low count including the extra demand when applicable. The high count is precisely the number of possible images of the subcollection. Hall's marriage theorem gives the required injection. $\square$

## 3. Additional rules

Consider solutions of rules $B\subseteq Z\Rightarrow v\in Z$ on $V$, with nonempty $B\subseteq V\setminus\{v\}$. Select at most one rule per root $v$. In the graph give $v$ edges to all of its selected stem $B$, or a loop if no rule was selected. The viable sets are exactly the complements of solutions to the selected rules.

For each further rule with stem $B$ and root $v$, let $W_B$ be the vertices from which a cycle can be reached in the graph with $B$ deleted. Assume for every such rule that
$$
v\notin W_B\quad\text{or}\quad w(W_B)\le C/2 .
\tag{5}
$$
In particular the cost bound holds whenever $w(B)\ge C/2$.

**Corollary.** Both matchings of Theorem 1 hold on the complements of solutions of *all* the rules, including on every upward subfamily within those complements. Under any nonnegative inclusion-nondecreasing weight on this family of complements, its weighted mean cost is at least $C/2$ if the total weight is positive. If $C>0$, some positive-cost coordinate belongs to at least half the complements by weight.

Indeed a viable set violating a further rule on the complemented side contains $v$ and avoids $B$, so lies inside $W_B$. Thus no set with cost greater than $C/2$ was deleted. Take the upward closure of the subfamily in the original viable sets and apply the matchings there. Restricting the domain to the surviving sets works because every high image survives and belongs to the subfamily.

For the mean assertion, summing the weights over the basic matching gives the tail comparison with weights at every $k<C/2$. Integrate over $0\le k<C/2$. A set of cost $s$ contributes its weight times $s-C/2$ to the integrated difference of the high and low tails. The coordinate assertion follows by averaging over the costs. $\square$

For example, take unit costs, two equally sized disjoint directed cycles, each of length at least two, and add rules requiring selected vertices of the first cycle to hit specified singletons in the second. Deleting any such singleton destroys the entire second cycle and leaves only the first in $W_B$, so (5) permits arbitrarily many such rules. The unrestricted union-closed sets conjecture remains open here.
