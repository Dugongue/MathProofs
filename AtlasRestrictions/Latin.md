# Two successive binary extensions with a single omitted block

ProofAtlas 444 asks for a partial transversal of size $n-1$ in every Latin square of order $n$. For the sufficiently large order result and counting refinements see [Counting Near-Spanning Matchings](https://arxiv.org/abs/2609.11006). We build on the [connected 2-plex method](https://itsdavis.com/solved-conjectures/results/ryser-brualdi-stein/) and its [Hamiltonian transfer](https://itsdavis.com/solved-conjectures/results/ryser-brualdi-stein/transfer/). We treat a case in which the first extension can fail to support any connected 2-plex above the designated blocks. The general problem remains open here.

A 2-plex $D$ in order $m$ selects two cells per row, column and symbol. Its graph $G$ joins selected cells sharing one coordinate. This simple cubic graph has three perfect matchings, one of each coordinate type. A binary extension replaces every coordinate by a pair and each cell $v$ by the four triples satisfying

$$
x+y+z=t_v\quad\text{over }\mathbb F_2.
$$

Every Latin square of order two has this form. All twists are independent choices at both levels.

**Theorem.** Suppose $G$ is connected and bipartite, equivalently $D$ is the union of two disjoint transversals whose union is connected. Every twice iterated binary extension has at least

$$
2m\,2^{3m+2}
$$

near-transversals of length $4m-1$. No Hamiltonian cycle or parity hypothesis is required. One may prescribe the original cell to be skipped anywhere in $D$.

## Why an intermediate full plex can fail

A connected 2-plex supported over $D$ in the first extension exists exactly when either

* $G$ has a Hamiltonian cycle, or
* $G$ is bipartite and $\sum_{v\in D}t_v=0$ in the binary field.

Indeed let $k_v$ count cells used over $v$. Then $k_v+k_w=4$ on every edge. If all counts are even, the alternating zero and four case disconnects the selected full blocks from one another. Here $m\ge2$. Otherwise in the even case all counts are two. The two triples agree on exactly one coordinate. Edges for that coordinate must be paired with another agreement at the other endpoint using the opposite bit. These edges form a perfect matching. Over the complementary cycles both bits occur in each passing coordinate. At each vertex the two selected triples are adjacent through the agreement coordinate, and no adjacency connects different cycles. This proves the Hamiltonian condition and conversely constructs a lift by assigning opposite bits along the unused matching and taking both triples with that bit at each vertex.

Odd counts force a bipartition with counts one and three. Label a singleton by its triple and a triple of cells by the unique missing cell. At the latter vertex each coordinate of the missing cell occurs once among the retained cells and its opposite occurs twice. Hence labels must agree along edges in the corresponding coordinate. The edge variables must sum to $t_v$ at each vertex. In a connected graph this is solvable precisely for even total demand, since the only dependence of binary incidence rows is their total sum. Each three-cell block forms a triangle, with one external adjacency per cell to a neighboring singleton. Contracting the triangles recovers $G$, proving connectivity.

## Carrying a defect through both levels

Fix $w$ and give its bipartition side singleton counts, except give $w$ count zero. Use three on the other side. Keep the same edge variables, imposing the sum equation at every vertex except $w$. The remaining rows are independent, giving exactly

$$
2^{3m-(2m-1)}=2^{m+1}
$$

assignments. Retain singleton cells and complements of missing cells as before. The assignments give distinct selections since every edge touches a constrained vertex.

These $4m-1$ cells use each refined coordinate twice except for one row, one column and one symbol used once each. In fact each edge at $w$ leaves a double occurrence of one bit and a single occurrence of the other. The shared-coordinate graph of this selection is connected. Contract the triangles to obtain $G-w$. Every edge of $G$ lies on a two-color cycle, so there are no bridges. A cut vertex of a connected cubic graph would have a single edge to some component of its deletion, giving a bridge.

In the second extension select one descendant of each retained cell. Assign opposite bits at the two occurrences of each doubled coordinate and a free bit at each singleton coordinate. This gives $6m$ variables, one for each refined row, column or symbol. At the $4m-1$ retained cells impose the new block equations, moving the constants for opposite endpoints to the right. A dependence among rows has equal coefficients along every shared coordinate. A singleton coordinate forces one coefficient zero, hence connectivity forces all zero. Thus there are exactly

$$
2^{6m-(4m-1)}=2^{2m+1}
$$

descendant choices per selection. They use no coordinate twice and are distinguishable by their triples. Projection recovers the first selection and its unique empty block within $D$, giving the stated count. In each fixed first selection, adding the same even-parity bit triple to every final choice also gives four disjoint near-transversals.

The two missing consistency equations are handled differently. The first system omits a row, while the second has columns with a single occurrence. This is why the sum of the first twists can be arbitrary. The proof supplies no such pair of starting transversals for a general square.
