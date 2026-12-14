# Indicated domination on every finite projective plane

## Result

Let $\Pi$ be a finite projective plane of order $q\ge 2$, with $v=q^2+q+1$ points and equally many lines. Each line has $q+1$ points and each point lies on $q+1$ lines. Two distinct points determine one line, and two distinct lines meet in one point. Write $H_\Pi$ for its bipartite incidence graph.

In the [indicated domination game of Brešar, Bujtás, Iršič, Rall and Tuza](https://doi.org/10.1016/j.disc.2024.114060), Dominator indicates a vertex outside the union of the closed neighborhoods of the vertices selected so far. Staller then selects that vertex or a neighbor. This counts as one turn. Dominator minimizes and Staller maximizes the number of turns until the union covers the graph. The optimal number is $\gamma_i$.

**Theorem.** For every such plane,
$$
\gamma_i(H_\Pi)=
\begin{cases}
8 & q=2,\\
q^2+q+1 & q\ge3.
\end{cases}
$$

This answers [Yu, Romaniello, Liu and Hao, Question 5.3](https://arxiv.org/pdf/2611.38026#page=11). They proved the order-two case and the bounds $v\le \gamma_i\le v+1$ for all planes in Theorem 2.2 and Proposition 4.1. We give a strategy for the sharper upper bound for $q\ge3$. It uses only the incidence axioms, so applies to non-Desarguesian planes as well. The proof requires no computation. Section 5 extends the strategy to a condition on common neighbors and determines the value for every symmetric design.

## 1. Two counts of dominated vertices

Staller can select points exclusively. An indicated point can be selected directly, and an indicated line has a point on it. This forces at least $v$ turns because each point must itself be selected.

For the upper bound suppose $q\ge3$. Let $S$ be the selected points and $T$ the selected lines. Put $s=|S|$, $t=|T|$, and let $U,V$ count the dominated points and dominated lines, respectively. All selections are distinct. At any time, the game can be finished in at most
$$
 s+t+2v-U-V
$$
turns in total because each future turn covers at least one new vertex.

A set of $k$ points meets at least $b(k)=k(q+1)-\binom{k}{2}$ lines. Indeed the $i$th point shares at most $i-1$ lines with the previous ones. Equality holds exactly when no three points in the set are collinear, since a line meeting $d>0$ points contributes an overlap of $d-1$ instead of the pair count $\binom d2$. The dual bound applies to the union of $k$ lines.

Dominator begins with arbitrary legal indications until one of $s,t$ reaches $q$. If the game ends sooner its length is already at most $2q-2$. By interchanging the words point and line in what follows, we may suppose that $s=q$ and $t<q$. At this moment
$$
 U\ge s+t,\qquad V\ge b(q).
$$
The first inequality follows from $U\ge q$ for $t=0$ and from $b(t)\ge q+t$ for $1\le t<q$.

Dominator now indicates an **undominated point on an undominated line** whenever $t<q$ and an undominated line remains. The precise choice is given below. Such a line contains no selected point. Each of the $t$ selected lines covers only one of its points, so a legal choice always exists.

This rule maintains the two inequalities
$$
 U\ge s+t,\qquad
 E:=V-b(q)-(s-q)\ge0.
$$
Every turn covers the indicated point. A point selection also covers at least one new line, so $E$ never decreases. If all lines are dominated, the first inequality suffices to finish within $v$ turns.

Otherwise, when $t=q$ we have $U\ge b(q)$, whence
$$
 U+V-(s+t)\ge 2b(q)-2q+E=v-1+E.
$$
Consequently we finish within $v$ turns if $E>0$ or $U>b(q)$. In the equality case it suffices to force **one** further turn covering at least two new vertices.

## 2. Keeping equality rigid

We give the precise indication rule. When $E>0$ use any choice allowed above. While $E=0$ we shall maintain $s=q$. Then $S$ has no collinear triple and all lines of $T$ meet $S$, since $V=b(q)$. Call a line joining two points of $S$ a secant.

**Claim.** If $s=q$, $E=0$ and $t<q$, some secant contains an undominated point $z$ outside $S$.

For $t\le q-2$, take a secant outside $T$, which exists since $\binom q2>t$. At most $t$ of its $q-1$ points outside $S$ are covered by $T$. When $t=q-1$, take a secant outside $T$ with an endpoint on some line of $T$. To see that this is possible, start with a point $A\in S$ on such a line. If all $q-1$ secants through $A$ belong to $T$, the secant joining two other points of $S$ works. On the chosen secant at least one intersection with $T$ is an endpoint, leaving an uncovered point outside $S$. This proves the claim.

At most $q-1$ lines through $z$ meet $S$, since two points of $S$ lie together on the secant through $z$. Thus **at least two lines through $z$ are undominated**. Indicate $z$. A point selection now increases $E$ strictly. A line selection keeps $s=q$. This proves the promised invariant.

For $q=3$ we specify a tie-breaking rule. A triple of lines will be called exceptional relative to the triangle $S$ if it consists of a side $AB$ and the two lines through the opposite vertex $C$ that avoid both $A$ and $B$. Each line meeting $S$ belongs to exactly one such triple. When $T$ is nonempty and contained in an exceptional triple, indicate a point of $AC$ other than $A,C$. Each line of that triple meets $AC$ only at an endpoint. This choice therefore satisfies the claim and lies outside all three lines of the triple. If Staller selects a line, the enlarged $T$ cannot be contained in any exceptional triple.

At the start of this phase $t<q$. Hence if we reach $t=q=3$ with $E=0$, the last line selection was made when $t=2$ and the final triple cannot be exceptional.

## 3. Forcing the extra gain

We only need to treat $s=t=q$, $E=0$, $U=b(q)$. Then $S$ has no collinear triple, $T$ has no concurrent triple, every line in $T$ meets $S$, and every point in $S$ is on a line of $T$. There are
$$
 v-b(q)=1+\binom q2
$$
undominated points. Each lies on at least one undominated line, since the $q$ selected points meet at most $q$ lines through it and all selected lines already meet $S$. Selecting the indicated point itself therefore has gain at least two.

Which lines could give a reply of gain one to an indication at such a point? The line must already be dominated, hence meet $S$. Its intersections with the $q$ lines of $T$ must be distinct, for those intersections are exactly its dominated points. Call a line outside $T$ satisfying both conditions a candidate. Each candidate gives a reply of gain one for just one undominated point.

A candidate cannot pass through an intersection of two selected lines. Consequently it must pass through a point $P\in S$ on exactly one selected line $L$. Through such a point there are at most
$$
 q-\left\lceil\frac{\binom{q-1}2}{\lfloor(q-1)/2\rfloor}\right\rceil
 =
 \begin{cases}
  1& q\text{ even},\\
  2& q\text{ odd}
 \end{cases}
$$
candidates. Indeed the $q-1$ other selected lines have $\binom{q-1}2$ distinct pairwise intersections outside $L$. Each of these rules out the line joining it to $P$. A line through $P$ can contain at most $\lfloor(q-1)/2\rfloor$ such intersections, since two pairs sharing a selected line would force that line to pass through $P$.

For even $q\ge4$ the resulting bound $q$ is strictly below $1+\binom q2$. For odd $q\ge5$ the bound $2q$ is also strictly below this number.

For $q=3$ there are four undominated points. If at most one point of $S$ is on exactly one selected line, we have at most two candidates. If two points of $S$ lie each on just one selected line and these lines differ, the line joining those two points is a candidate counted twice. Indeed it meets two selected lines at those two points and the third at a different point. If all three points are on exactly one selected line each, the three selected lines must be distinct because each meets $S$. All three joining lines are then counted twice, leaving at most $6-3=3$ candidates. If exactly two points are on just one selected line each and these lines differ, we have at most $4-1=3$. The only remaining case has the two points on the same selected line and the third on both other selected lines. This is precisely the excluded exceptional triple.

In every case some undominated point has no candidate. Dominator indicates it and every response has gain at least two. This proves the theorem for $q\ge3$.

## 4. The exceptional order

For completeness, the following arguments give the order-two result and the general upper bound of Yu et al. Let $A$ be the point-by-line incidence matrix. Since $A^{\mathsf T}A=qI+J$, with $J$ all ones, the real matrix
$$
 M=\begin{pmatrix}I&A\\ A^{\mathsf T}&qI\end{pmatrix}
$$
has rank $v+1$ by elimination of the first block. The indicated vertices index rows and the selected vertices index columns in order of play. The resulting submatrix is upper triangular with nonzero diagonal, since each indication is still undominated. Thus every play has length at most $v+1$.

For $q=2$, by exchanging the two parts if necessary, Staller first selects the indicated point $P$. On the second turn Staller selects a line $L$ avoiding it. This can be the indicated line, or a line through the indicated point. Six undominated vertices remain. For each remaining point $X$ the line $PX$ has only $X$ newly covered, since its third point lies on $L$. For each remaining line $m$ the point $m\cap L$ has only $m$ newly covered, since its third incident line passes through $P$. These replies continue to work until their respective indications disappear. This forces eight turns.

## 5. A sufficient condition using common neighbors

The two-phase strategy extends to graphs where the final counting argument already has a strict margin.

**Proposition.** Let $G$ be a bipartite graph with two parts of size $v$, minimum degree at least $k$, and at most $\lambda$ common neighbors for any two distinct vertices on the same side. Suppose $2\le\lambda<k$. Put $m=\lceil k/\lambda\rceil$. If
$$
 v\le 2m(k-1)-\lambda m(m-1),
$$
then $\gamma_i(G)=v$.

**Proof.** Use the notation of Section 1, calling the two sides points and lines. The point-only strategy gives the lower bound. Let $c(j)=jk-\lambda\binom j2$. The union of the open neighborhoods of $j$ vertices on the same side has size at least $c(j)$ by adding one neighborhood at a time.

Start with arbitrary indications until one side has $m$ selections. If the game ends earlier, at most $2m-2\le k\le v$ turns have been used. By symmetry take $s=m$, $t<m$. Then $V\ge c(m)$ and $U\ge m+t$. The latter holds because for $t\ge1$ the first selected line covers at least $k\ge m+1$ points and each further line adds at least one to the union of the lines, as $\lambda(m-1)<k$.

Until $t=m$ or all lines are dominated, indicate an undominated point on an undominated line. Such a line has no selected point and at most $t\lambda<k$ neighbors on the selected lines. The strategy preserves $U\ge s+t$ and $V\ge c(m)+s-m$. If all lines are dominated this suffices. At $t=m$ we also have $U\ge c(m)$, so $U+V-(s+t)\ge 2c(m)-2m\ge v$. The bound on the number of remaining turns proves the proposition.

**Corollary.** For a symmetric $2$-$(v,k,\lambda)$ design with $2\le k<v$ and $\lambda\ge1$, the indicated domination number of the incidence graph is $v$ except at $(v,k,\lambda)=(7,3,1)$, where it is eight.

Indeed there are $v$ blocks of size $k$, and each point pair occurs together in $\lambda$ blocks. Counting other points in blocks through each point gives constant replication, which is $k$ by counting all incidences. Hence $k(k-1)=\lambda(v-1)$ and $\lambda<k$. The square incidence matrix satisfies $AA^{\mathsf T}=(k-\lambda)I+\lambda J$ and is therefore invertible. Its row and column sums are $k$, so it commutes with $J$ and conjugation gives the same identity for $A^{\mathsf T}A$. Thus every pair of blocks intersects in $\lambda$ points.

When $\lambda\ge2$ write $d=\lambda m-k$, with $0\le d\le\lambda-1$. Then
$$
 2m(k-1)-\lambda m(m-1)-(v-1)
 =m(\lambda-1)-\frac{d(d+1)}{\lambda}
 \ge (m-1)(\lambda-1)\ge1.
$$
The proposition applies. When $\lambda=1$ and $k\ge3$, the incidence axioms of the theorem hold with $q=k-1$. The remaining case $k=2$, $\lambda=1$ gives the six-cycle. After one turn the three undominated vertices form a path. Indicating its middle forces gain at least two, so three turns suffice.

## 6. A separate transfer criterion for cubic graphs

[Question 5.2 in the same paper](https://arxiv.org/pdf/2611.38026#page=11) asks whether $\gamma_i(G)-|V(G)|/2$ is unbounded on cyclically four-edge-connected cubic bipartite graphs. Here is a sufficient condition, motivated by the three-port construction in Section 2 of that paper. We leave the existence question open.

Let $F$ be a connected bridgeless bipartite graph with all degrees two or three. Call the degree-two vertices ports and let $D$ be their set. Assume $|D|\ge4$. For each subset $S$ inducing a subgraph with a cycle, assume
$$
 |\delta_F(S)|+|S\cap D|\ge4,
$$
where $\delta_F(S)$ denotes the edges with just one endpoint in $S$.

Consider a local game on the undominated set $W\subseteq V(F)$. Between turns the minimizing player may erase arbitrary remaining ports from $W$ for free. Indications and responses stay inside $F$, and each selection removes its closed neighborhood. The game ends when all nonports have disappeared. Let $r(W)$ be its value. It vanishes for $W\subseteq D$ and otherwise satisfies
$$
 r(W)=\min\left\{
 \min_{p\in W\cap D}r(W\setminus\{p\}),\quad
 1+\min_{x\in W}\max_{y\in N_F[x]}r(W\setminus N_F[y])
 \right\},
$$
with an empty minimum equal to $+\infty$. This is an exact finite test by induction on $|W|$, since any free erasures can be made one at a time.

**Transfer criterion.** If $2r(V(F))>|V(F)|$ then Question 5.2 has a positive answer.

**Proof.** Split the ports into two sets, each of size at least two. Place $2h\ge4$ copies of $F$ around a cycle. At each successive interface join identically labeled ports in consecutive copies, using the two sets alternately. Every copy uses each port once, and reversing the bipartition in alternating copies makes the resulting cubic graph bipartite.

A cut of size at most three cannot separate whole copies without splitting one, since two interfaces cost at least four edges. Since $F$ is bridgeless, splitting two copies also costs at least four edges. If just one copy splits, at most one external edge crosses the cut and the other copies are connected along the remaining path of interfaces after deleting this edge. They therefore all lie on one side. The opposite side is confined to the split copy and induces no cycle by the boundary assumption. Thus no cut of size at most three separates two sides both containing cycles.

Staller responds in the copy where each indication occurs. Plays elsewhere can remove only ports in that copy, already allowed for in $r$. So at least $2h\,r(V(F))$ turns are required, proving the assertion as $h$ grows.

Two small modifications of the order-two incidence graph illustrate a limitation. Deleting an incident point and line gives local value six on twelve vertices. Deleting one point and then removing an edge between two remaining degree-three vertices in the companion check gives local value six on thirteen vertices. Neither inequality is strict in the required direction. These local tests allow the opponent to dominate ports for free, so they give no upper bound on the true game on an assembly. A strategy coordinating neighboring copies could exploit the cost of those dominations.

## Reproducible small checks

The companion [check_graph.py](Checks.md) evaluates the entire game by the recurrence on undominated sets for the coordinate planes of orders two and three. It also checks the exceptional-triple calculation as a finite constraint problem for a fixed triangle in the order-three plane. The binary variables specify the chosen lines meeting that triangle. Conditions on the selected lines, coverage of the triangle and possible gain-one replies are imposed separately. The three feasible assignments are exactly the exceptional triples. These computations illustrate the proof and carry no assumption about uniqueness of small planes.

The same script evaluates the local recurrence of Section 6. In its affine coordinates for the order-two plane, the first modification deletes the origin and the horizontal line through it. The second deletes the origin and removes the incidence of $(0,1)$ with the horizontal line through $(0,1)$.
