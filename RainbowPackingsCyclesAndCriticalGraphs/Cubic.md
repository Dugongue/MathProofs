# Long cycles from a spanning family of disjoint cycles

Consider the question of a positive lower bound on the circumference divided by the order in 3-connected cyclically 4-edge-connected cubic graphs. For background on this ratio see [Lo, Schmidt, Van Cleemput and Zamfirescu](https://doi.org/10.37236/8440).

Let a finite simple cubic graph have a spanning family of $t\ge2$ pairwise disjoint cycles. Contract each cycle, discard loops and keep edge multiplicities, obtaining $Q$. Write $L_1\le\cdots\le L_t$ for the original cycle lengths.

**Theorem.** Suppose $Q$ is $d$-regular and $d$-edge-connected for some $d\ge4$. Then some simple cycle meets every member of the family in at least $\min(4,1+\lceil L_i/2\rceil)$ vertices. If in addition no pair in $Q$ has multiplicity greater than $d/4$, some such cycle has length at least
$$
\frac12\sum_{i=1}^{\lceil t/5\rceil}L_i.
$$

In particular if the family consists of induced cycles of a common length $d\ge4$ and the contraction is $d$-edge-connected with multiplicity at most $d/4$, the circumference is at least $n/10$ independently of $d$. More generally the second conclusion yields $n/(10K)$ if the longest member has length at most $K$ times the shortest.

In a cyclically 4-edge-connected cubic graph every such $Q$ is 4-edge-connected, since both sides of each cut contain original cycles. As a separate consequence of the proof, a spanning family of cycles of lengths at most five in this setting gives circumference at least $3n/4$ with no regularity assumption on $Q$. Indeed each cycle has length four or five and contributes at least three or four vertices respectively. If all lengths are five the bound is $4n/5$. The case of one spanning cycle is immediate. The unrestricted question remains open here.

## Two trees with a degree bound

Use $J=Q$ for the first assertion. When the multiplicity hypothesis holds, take $J$ to be the simplification of $Q$, retaining a representative edge per pair. Give each edge of $J$ capacity $u_e$ equal to $4/d$ times the number of edges it represents. Thus every capacity is at most one and the capacities at any vertex sum to at most four. For a partition into $p\ge2$ nonempty parts the crossing capacity is at least $2p$, by summing the $p$ cuts. The proof works more generally with any such capacities satisfying
$$
\sum_{e\text{ crossing}}u_e\ge 2(p-1).
\tag{1}
$$

Consider the union matroid $M$ of two copies of the graphic matroid on $J$, whose independent sets split into two forests. By the matroid union rank formula,
$$
r_M(X)=\min_{Y\subseteq X}\bigl(|X\setminus Y|+2(t-c(Y))\bigr),
$$
where $c(Y)$ counts components including isolated vertices. For each $Y\subseteq X$ the capacity outside $Y$ is at least $2(c(Y)-1)$ by (1). Since capacities are at most one, $r_M(X)+u(E(J)\setminus X)\ge 2(t-1)$. Consequently $M$ has rank $2(t-1)$ and its base polytope has a point below the capacities. Indeed maximize $x(E(J))$ subject to $0\le x\le u$ and $x(X)\le r_M(X)$ for every $X$. Each unsaturated coordinate belongs to a tight rank constraint. By submodularity the union $X$ of the tight sets is tight, so the maximum is $r_M(X)+u(E(J)\setminus X)$.

For clarity we include the upper-bound rounding argument of [Király, Lau and Singh, Theorem 2](https://real.mtak.hu/19505/1/kiraly_lau_singh_final.pdf). Take an extreme point of the base polytope with the vertex upper bounds four imposed. Delete zero elements, contract unit elements and reduce the corresponding degree budgets by the units taken. Repeat with the residual matroid. A budget can be dropped if the number of remaining elements it covers is at most the residual budget plus one. These operations preserve feasibility and allow a final violation of at most one.

Otherwise at a strictly fractional extreme point on $m>0$ remaining elements of rank $r$, tight rank constraints have linear span of dimension at most $r$. Indeed take a maximal chain of tight sets from the empty set to the whole ground set. Its successive differences have positive integral mass, and every tight set is a union of differences, since intersecting a tight set with a chain member and adjoining the preceding member gives a tight set. Thus at least $m-r$ tight degree constraints are needed independently of the rank constraints. Each such constraint contains at least two units of $1-x$ since its residual budget is integral and it cannot be dropped. Each element belongs to at most two constraints. Total available mass with multiplicity is at most $2(m-r)$, so equality forces every element to belong to exactly two of the selected constraints. Their sum is twice the whole-ground-set row, contradicting independence. This proves the rounding assertion.

The resulting basis consists of two edge-disjoint spanning trees of combined maximum degree at most five. For the separate case of a 4-edge-connected $Q$ of maximum degree at most five, simply use two edge-disjoint spanning trees by Nash-Williams and Tutte. In the second tree choose a subset of edges whose odd vertices are precisely the odd vertices of the first tree, by pairing them and taking symmetric differences of the joining paths. Together with the first tree this gives a connected spanning even graph $H$ of degrees two and four.

## Lifting a circuit

At each original cycle mark the vertices incident to the edges retained in $H$. These vertices are distinct by cubicity. At two marks connect them by the longer of the two arcs around the cycle. At four marks there are two choices of alternate arcs between consecutive marks, each choice giving two disjoint paths. These choices specify pairings at the vertices of $H$. They can be made to yield one Euler circuit. Indeed if there are several circuits, two meet at a degree-four vertex by connectivity. Changing its pairing to the other allowed pairing merges those two circuits. The lift of a single circuit is a simple cycle in the original graph, since the local paths are vertex-disjoint. This proves the first bound and the claim for lengths at most five.

## Paying for short local choices

Now $H$ is simple under the multiplicity hypothesis. Among the allowed single circuits choose one maximizing the order of its lift. Call a vertex good if at least half of its original cycle is covered. A bad vertex has degree four, and switching it strictly increases coverage there because the two choices together count all vertices and count the marks twice.

Place the visits of the circuit on a circle. Draw a chord between the two visits to each bad vertex. These chords cannot cross. Indeed switching one bad vertex must split the circuit into two, since otherwise it improves the lift. The two open intervals between its visits lie in different resulting circuits. A crossing chord therefore allows a second switch joining these circuits, with both switches increasing the order.

Let there be $b>0$ bad vertices and $g$ good ones. The chords divide the disk into $b+1$ regions. Each region contains on its boundary at least one of the $2b$ circular gaps between consecutive bad visits. At least $(b+3)/2$ regions have at most two gaps, by summing the gap counts. Each such region contains a good visit on a boundary gap. Otherwise a one-gap region gives a loop in $H$, while a two-gap region gives two distinct edges between the same two vertices. Indeed each gap without good visits is a single circuit step, and the boundary alternates gaps and chords. Both possibilities contradict simplicity. Since gaps belong to unique regions and each good vertex is visited at most twice, $2g\ge(b+3)/2$. Thus $g\ge t/5$, also true when $b=0$. Summing the covered lengths proves the theorem.
