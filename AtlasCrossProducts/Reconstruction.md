# Edge reconstruction by compatibility of two-edge restorations

For [Atlas v36](https://www.proofatlas.ai/) release rank 401, the [ordinary edge reconstruction conjecture](https://arxiv.org/abs/2402.14986) asks whether the unlabeled single-edge deletion deck, with multiplicities and isolated vertices retained, determines every finite simple graph with at least four edges. We prove sufficient conditions. The general case remains open.

## The test

Let $G$ have $m\ge4$ edges and $n$ nonisolated vertices. Strip isolated vertices for the test. For each pair of distinct edges $e,f$, keep the vertices labeled and delete both edges. Let $t_{ef}$ count the distinct unordered pairs of absent edges whose addition restores a graph isomorphic to $G$. Count the original pair once. Isomorphisms themselves do not contribute multiplicity.

**Theorem.** If every $t_{ef}\le2$, then $G$ is edge reconstructible.

Here is a stronger version allowing unrestricted counts at many pairs. Any count of one suffices by itself. Form a graph $T$ whose vertices are the edges of $G$, joining $e,f$ exactly when $t_{ef}=2$. At any such pair, if the alternative restoration shares an edge with the original pair, reconstruction follows. Otherwise write $R_{ef}$ for the alternative pair.

Suppose $T$ has an edge. Let $L$ be its largest component order. Let $s$ be the minimum over adjacencies of the size of the union of the two closed neighborhoods. The following two conditions together suffice.

1. Either $L+s>m+2$, or the pairs $R_{ef}$ are not constant over the edges of some component.
2. Either $T$ has a clique of order at least $n-1$, or the following finite assignment problem has no solution. At each nonisolated vertex $e$ of $T$ choose a nonedge $u_e$ of $G$. For each adjacency $ef$ require

$$
\{u_e,u_f\}=R_{ef},\qquad
\langle b(u_e)-b(e), b(u_f)-b(f)\rangle=0,
$$

where $b(ab)$ denotes the sum of the two standard basis vectors at the endpoints of an edge $ab$.

The assignments admit a small direct test. In each component choose one adjacency and try the two orders of its alternative pair. Knowing one endpoint choice forces the other across any adjacency. Propagate on a spanning tree and check all constraints, including the remaining edges. Separate components can be solved independently. This is a statement about the assignment stage only. Computing the restoration counts can require many isomorphism tests.

## What the deck fixes

For any spanning graph with $j<m$ edges, sum its numbers of edge-preserving vertex bijections into the cards and divide by $m-j$. Each bijection into the original graph survives that many deletions. Smaller patterns can be counted by adjoining isolated vertices and dividing by the number of ways to map the extra vertices. This is the edge counting argument used in [classical reconstruction tests](https://kostochk.web.illinois.edu/math582/582Lec15-F24.pdf).

In particular the deck gives the number of adjacent edge pairs. If all pairs are adjacent then $G$ is a star with possible isolates. Indeed a pair with common endpoint can be met away from that endpoint only by closing a triangle, and no fourth distinct edge meets all three triangle edges. Otherwise every degree is at most $m-1$. Star counts give $\sum_v\binom{\deg v}{j}$ for $1\le j\le m-1$, and the vertex count gives the term for $j=0$. Descending triangular inversion determines the degree histogram. Thus isolates agree with any rival. Removing the common number of isolates from each card gives the deck on the remaining vertices, even when the deletion created extra isolates.

If the remaining graph is disconnected, a connected rival is impossible. For $m<n-1$ it lacks enough edges. For $m\ge n$ a spanning tree is a detectable proper pattern. For $m=n-1$ the disconnected graph contains a cycle, necessarily proper since there are at least two components with edges, whereas a connected rival is a tree. Among disconnected graphs without isolates every component is a proper pattern. Counting connected subgraphs, in decreasing order of edge count, determines component multiplicities by subtracting occurrences inside larger components. A connected pattern with the same edge count as its host component can occur there only as the whole component. We may therefore assume connectivity.

## Two-edge moments and the two possible ratios

Suppose $H$ is a nonisomorphic rival. On labeled $m$-edge sets put weight $a=|\operatorname{Aut}G|$ on copies of $G$, weight $-c=-|\operatorname{Aut}H|$ on copies of $H$, and zero elsewhere. For any specified proper set of fewer than $m$ edges the sum of weights over supersets vanishes by the bijection count. These are precisely the square-free incidence moments through degree $m-1$.

For $n\le4$ this is already impossible. Inclusion-exclusion counting weighted sets avoiding every edge of $G$ gives $(-1)^m a$, from the only nonvanishing term, but $2m>\binom n2$. Hence assume $n\ge5$.

Condition on the $m-2$ edges left after deleting $e,f$. On the remaining possible edges the weights form a signed table on unordered pairs with zero row sums. The positive pairs are the restorations counted by $t_{ef}$. Every coordinate used negatively must occur positively. If the only positive pair is $ef$, no negative pair is possible. If two positive pairs share a coordinate, that coordinate has no possible negative partner. Thus at a $T$ adjacency the positive pairs are disjoint, say $\{e,f\}$ and $\{g,h\}$. In particular $g,h$ are nonedges of $G$.

Negative pairs must cross between these two pairs. Each of the four coordinates has negative degree $a/c$, so this common ratio is either one or two. The same ratio holds throughout every labeled copy of $G$. For a copy $X$ and edge $e$ write $D_X(e)$ for the nonedges $u$ such that $X-e+u$ is a copy of $H$. This set is independent of which second edge was used to form the table. The row at $f$ lists exactly these substitutes for $e$.

## Excluding ratio two

All four cross pairs occur negatively. Therefore $D_G(e)=D_G(f)=R_{ef}$ along each adjacency, forcing the alternative pair to be constant on each nontrivial component. Take a largest component $C$, an adjacency $ef$ in it, and its alternative pair $\{g,h\}$. Put $X=G-e-f+g+h$, another copy of $G$.

In the restoration graph for $X$, the vertices $g,h$ are adjacent by the very same table. The union of their closed neighborhoods has size at least $s$, since the restoration graph is invariant up to isomorphism. Throughout their component the alternative pair is $\{e,f\}$. No $k\in C\setminus\{e,f\}$ can be adjacent to $g$ there. Otherwise replacing $g,k$ by $e,f$ in $X$ gives $G-k+h$, a copy of $G$. Yet $D_G(k)=\{g,h\}$ says this is a copy of $H$. The same argument excludes adjacency to $h$. The neighborhood union in $X$ therefore avoids $L-2$ unchanged edges, giving $s+L\le m+2$. This excludes ratio two under condition 1.

## Excluding ratio one

The negative pairs form a perfect matching across the two positive pairs. Thus each $D_G(e)$ at a nonisolated vertex of $T$ is a singleton $\{u_e\}$, and $\{u_e,u_f\}=R_{ef}$. Write $v_e=b(u_e)-b(e)$. For each adjacency the four degree vectors are

$$
d,\quad d+v_e,\quad d+v_f,\quad d+v_e+v_f,
$$

where $d$ is the degree vector of $G$. They have equal squared norm by the degree histogram. Taking the mixed difference yields $2\langle v_e,v_f\rangle=0$. The assignment is therefore necessary for this ratio.

A clique of order $n-1$ would give an orthogonal basis of the space perpendicular to the all-ones vector $\mathbf1$. Each vector is integral of squared norm two or four, depending on whether the switched edges meet. The orthogonal projection identity

$$
\sum_{e\text{ in the clique}}\frac{v_ev_e^\top}{\|v_e\|^2}
=I-\frac{\mathbf1\mathbf1^\top}{n}
$$

would make every off-diagonal entry $-1/n$ an integer multiple of $1/4$, impossible for $n\ge5$. This proves condition 2 excludes ratio one and completes the stronger test.

When every count is at most two and no immediate test applies, $T$ is complete. Then $s=L=m$, so condition 1 holds. Connectivity gives $m\ge n-1$, so condition 2 holds as well. This proves the theorem.

## Relation to the larger completion test

A local test can certify adjacency in $T$ without directly enumerating every two-edge restoration. Suppose some labeled spanning subgraph $A$ of $G$ omits $e,f$ and perhaps other edges. Suppose its completions back to copies of $G$ consist of every choice of one edge from each of $r\ge3$ disjoint pairs of edge positions with a prescribed total parity. The original completion chooses $e,f$ from different pairs. Fixing all its remaining choices leaves exactly two possibilities by parity. These are precisely the restorations of $G-e-f$. Thus a family of such subgraphs covering all edge pairs suffices. No single subgraph needs to work everywhere.

The [earlier completion argument](../AtlasTensorReturns/Deck.md) supplies a way to find such local tests. The present proof uses only two-edge tables and does not require that argument. It combines signed moment cancellation, independent component assignments, and an integral restriction on the projection onto a common space. These are written proofs with no assertion of priority.