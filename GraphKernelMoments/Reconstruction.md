# Recovering cycle lengths from two fields

Use $B_H,L_j,c_s$ as in [The first kernel moment that sees a short cycle](Cycles.md). The following refinement separates the odd and even lengths that enter a moment together.

**Theorem.** Let $b\ge2$, $h=2b+1$, and let $H,H'$ be $d$-regular graphs of the same order $n$ and girth at least $h$. Write $\Delta$ for the value at $H$ minus that at $H'$. Then $\Delta L_j=0$ for $0\le j<b$, and

$$
\Delta L_b =
2|\mathrm{GL}_b(\mathbb F_q)|(q-1)^h q^{n-h-1}
\left(hq^2\Delta c_h+\Delta c_{h+1}\right).
$$

The formula also holds when there are too few vertices for one or both lengths. A negative exponent of $q$ in the common factor is interpreted in the rationals.

**Consequence.** Among disjoint unions of simple cycles of lengths at least five, the distributions of the ranks of $M_x$ over **two distinct field sizes** determine the graph up to isomorphism. The fields may have the same characteristic. It suffices to know the order and moments through $\lfloor(n-1)/2\rfloor$. In particular taking all extensions of any single finite field suffices.

## The odd cycle matrix

We first prove a linear algebra fact. Let $P$ have undirected off-diagonal support exactly a chordless $h$-cycle and rank at most $b$. The diagonal is free. Then its rank is $b$, and the number of such matrices on a fixed cycle over $\mathbb F_q$ is

$$
2h q(q-1)^h .
$$

As in [the even proof](Cycles.md), independently scale rows and columns by indeterminates and add the transpose. The recurrence gives $2\operatorname{rank}P\ge h-2$, hence rank $b$. The same reasoning on a path of $2b$ vertices gives rank at least $b$, since a kernel vector for the symmetric path is determined by one coordinate.

There must be a nonzero diagonal. Otherwise the bipartite support between row and column copies is a subgraph of the cycle of length $2h$ obtained by taking both directions around the odd cycle. It uses at least $h$ edges. If proper it is a disjoint union of paths, and a path of $s$ edges gives rank at least $\lceil s/2\rceil$. Indeed a maximum matching on the path supplies a minor with a unique determinant term. If the whole cycle occurs, deleting one row and an adjacent column gives rank at least $h-1$. Both contradict the rank bound.

Choose a nonzero diagonal at $t$. If its row or column has no off-diagonal entry, pivoting there leaves the path on $2b$ vertices, which is impossible. Consequently we may name its distinct neighbors $p,r$ so that $P_{pt}$ and $P_{tr}$ are nonzero. Both neighbors must be covered, which guarantees this choice. Pivoting at $t$ now creates the shortcut $p\to r$. The Schur complement has support exactly the even cycle of length $2b$, rank $b-1$, and therefore the alternating orientation and zero diagonal of the even proof. The argument for that matrix classification works also at length four.

Write $a=P_{tt}$, $s=P_{pt}$, $t'=P_{tr}$. The shortcut has value $-st'/a$. At most one of $P_{tp}$ and $P_{rt}$ is nonzero, since otherwise the reverse shortcut occurs. All diagonals away from the pivot are determined by the vanishing diagonals in the Schur complement.

* With neither extra entry, only the pivot has nonzero diagonal. Its position and the choice of incoming neighbor give $2h$ possibilities. For each there are $(q-1)^{2b-1}$ choices for the even block. With its shortcut fixed there are $(q-1)^2$ choices for $a,s,t'$. This gives $2h(q-1)^h$ matrices.
* With one extra entry, the diagonal is nonzero at exactly two adjacent vertices. Choose their unordered edge. Either both endpoints send an edge to the outside or both receive one. These are the two possibilities, interchanged by transpose. Fix one endpoint deterministically as pivot so there is no double counting. In the outgoing case $p$ is the other endpoint, $P_{tp}$ is freely nonzero and $P_{pp}=sP_{tp}/a$. The incoming case follows by transpose. This gives $2h(q-1)^{h+1}$ matrices.

Conversely these choices lift the even matrix by one pivot and satisfy all requirements. Adding proves the count.

## Why collapsing vertices adds no correction

We give the details because counting just the injective images of cycles would miss possible dependencies from embeddings of trees.

Take any label list from the labeling formula and a homomorphism of its support graph to $H$ whose image contains a cycle. Use the independent row and column indeterminates and a shortest image cycle as in the even proof. Its length is either $h$ or $h+1$, since the rank bound excludes larger lengths. In either case the compressed cycle matrix uses the whole rank $b$. Thus $j=b$. For length $h+1$ the earlier argument rules out a forest preimage. An outside vertex in an injective image cannot meet two active positions of a row or column on this cycle. Those positions are on the same parity class, at distance at most $2\lfloor(b+1)/2\rfloor$, and adding two gives a length strictly less than $h$ for $b\ge2$.

For length $h$ we record the needed properties of the odd matrix. With one diagonal the nonzero block between active rows and active columns has bipartite support a cycle of length $h+1$. It arises by separating the pivot into a row and column connected by the diagonal edge. With two diagonals and both outside edges outgoing, the extra column at $p$ is proportional to the column at $t$, by $P_{pp}=sP_{tp}/a$. Deleting it leaves the preceding bipartite cycle. In the incoming case there is a duplicated row instead. The square block for the bipartite cycle has one-dimensional left and right kernels with every coordinate nonzero, by successive substitution around the cycle. In particular neither the row nor column space contains a vector supported at just one position. This remains true after duplicating a proportional column or row. It excludes outside vertices in an injective image, since two neighbors of an outside vertex on an odd cycle would give a cycle of length at most $b+2<h$. As in the even proof, rank exhaustion and the use of nonzero labels then exclude all other vertices.

For a possibly noninjective map, temporarily undo row compression and keep columns compressed to the cycle. Each resulting row is in the row space of the compressed block. The corresponding statement holds for columns. By independence of the indeterminates every indicated support is exact. Each original row over a vertex is supported within the support of its compressed row, and likewise for columns.

With one diagonal, each active row and column on the bipartite cycle uses both its available positions, since singletons are impossible. For the pivot fiber, a row meeting the diagonal position must actually use its own diagonal, because distinct vertices in a fiber are nonadjacent. Its column is then active too. Thus every original vertex incident to an edge over the cycle meets both neighboring fibers.

In the outgoing two-diagonal case, the two proportional columns force any row using one of the two positions to use both. A row over either endpoint, when active, must also meet its outside neighbor. Indeed after dropping the duplicate column it is a nonzero vector on the bipartite cycle and cannot be a singleton. An active column over either endpoint must use both endpoint positions, so it uses its own diagonal and makes the corresponding row active. Away from these endpoints, active rows and columns use both their available positions as before. Transposition handles the incoming case. Hence again the edges over the cycle have minimum degree at least two on their incident vertices. Their preimage cannot be a forest.

This proves that all contributions from forest lists are universal by the quotient and covering-tree argument in [the even proof](Cycles.md). For nonforests only injective images equal to a single cycle can contribute. The odd matrix count is multiplied by $|\mathrm{GL}_b(\mathbb F_q)|q^{n-h}$, from factorizations and unused vertices. The even count has multiplier $|\mathrm{GL}_b(\mathbb F_q)|q^{n-h-1}$. These give the stated formula.

## Removing common short components

Suppose now that the two graphs are unions of cycles of lengths at least five, with identical multiplicities through length $2b$. Split off these common components, leaving two regular remainders of the same order and girth at least $h$. In the labeling formula fix a labeling of the common part. Every remaining label must satisfy the same orthogonality conditions against those fixed labels, since there are no graph edges between the two parts. The forest comparison on the remainders still applies list by list. A nonforest contribution in the remainders uses the entire rank $b$, so both its vector families span. All labels on the common part must then vanish. The weight of that unique choice is $q$ per common vertex. Thus the difference formula holds with the original $n$ even in the presence of these common components.

Starting with $b=2$, equality of the moments at two field sizes forces both coefficients of the linear polynomial in $q^2$ to vanish. Repeating recovers the multiplicities at every odd length $2b+1$ and the following even length. These determine a union of cycles. Finally the rank distribution gives every moment because $|\ker M_x|=q^{2n-\operatorname{rank}M_x}$.
