# Reconstructing a graph from a small locating set and an unlabeled deck

[ProofAtlas 246](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks whether the vertex-deleted deck determines every finite simple graph of order at least three. We give a sufficient condition. It applies even if the locating set occurs many times and its induced graph has many automorphisms.

For a graph $G$ of order $n$, its $k$-deck is the multiset of induced graphs on $k$ vertices, up to isomorphism. Fix an ordered tuple of $t$ distinct vertices and let $A$ be the labeled graph on these positions. The tuple **locates** if the remaining $r=n-t$ vertices have pairwise distinct neighborhoods in the tuple. The empty neighborhood is allowed. Write $M$ for the number of induced embeddings of $A$ in $G$, counting all orders that realize its labels. Only the chosen tuple needs to locate.

**Theorem.** Put $h=\lfloor\log_2(2M)\rfloor$, $a=2h$. A locating tuple guarantees reconstruction up to isomorphism from the $k$-deck for

$$
 k=t+\min\{r,\ 2a+\sum_{j\ge 0,\ 2^j a<r}
 \lceil 4a\sqrt{r/(2^j a)}\rceil\}.
$$

In particular $k=t+O(\sqrt{r\log(2M)})$ for $r>0$. If every embedding of $A$ locates in $G$, the simpler bound $k=t+\min(r,2h)$ suffices. Both conclusions allow arbitrary rivals.

**Consequences.** Any sequence of graphs with locating sets of size $o(n/\log n)$ is reconstructible from decks of order $o(n)$, since $M\le n^t$. If every two vertices have at least $\delta$ other vertices adjacent to exactly one of them, a random list of $\lceil 3n\ln n/\delta\rceil$ vertices locates with positive probability. Each pair fails with probability at most $n^{-3}$, and repeats can be discarded. Thus $\delta\gg(\log n)^2$ in the sense of a divergent ratio suffices. When $\delta$ is linear, $k=O(\sqrt n\log n)$ suffices.

More strongly, there are absolute constants $C,c>0$ such that every sufficiently large counterexample to ordinary reconstruction contains at least $cn/\ln n$ **disjoint pairs** with at most $C\ln^2 n$ such distinguishing vertices each. Indeed the bound on $k$ gives a constant $\eta>0$ for which $t\le\eta n/\ln n$ suffices for $k<n$ at large $n$. Use a maximal matching of close pairs. Outside its endpoints the random list argument, still sampling from all vertices, separates all remaining pairs. Adjoin the endpoints to that list. Taking $3/C<\eta/3$ and $2c<\eta/3$ proves the claim.

For context see [Farhadian on anchors and shadows](https://arxiv.org/abs/1611.01609), [Kostochka and West on smaller decks](https://dwest.web.illinois.edu/pubs/krecsurv.pdf), and the [survey of group reconstruction in Pebody, Radcliffe and Scott](https://people.maths.ox.ac.uk/scott/Papers/plane.pdf). Our method combines separation by a few Boolean observations with a polynomial that suppresses repeated neighborhoods. The proof is for review. No general closure or priority is claimed.

## 1. Separating a small population

For each induced embedding, label each outside vertex by the subset of positions to which it is adjacent. Record one bit per possible label indicating occurrence exactly once. For each pair of different labels record whether both occur exactly once and their representatives are adjacent. A word with $r$ singleton labels describes the whole graph including its internal and external edges.

Suppose a rival $H$ has the same deck. All smaller induced counts agree, by counting inside the cards and dividing by the number of cards containing a fixed subset. In particular the two populations of words have size $M$ each. If the graphs are nonisomorphic, the word from the locating tuple is missing on the other side.

Take the signed difference of word multiplicities. After dropping zero entries there are at most $2M$ words. A coordinate splitting the survivors always exists while there are at least two. Restrict to its smaller nonempty side and repeat. Within $h$ decisions one survivor remains. Thus some product of at most $h$ bits or their complements has unequal totals. Expanding the complements shows that **one product of positive bits** already has unequal totals, by at least one.

## 2. Observing a product

That product requires a set of $b\le a$ labels to occur exactly once, with prescribed edges among some of them. We may assume $b>0$ since populations have equal size. For each embedding let $s$ count the outside vertices with one of these labels. Let $W$ count choices of a representative of each specified label realizing those edges, with no uniqueness requirement. Thus $W\le\binom{s}{b}$, and the bit product is precisely $W[ s=b ]$.

For any polynomial $P$ of degree $d$, the total of $W P(s-b)$ over embeddings is determined by the $(t+b+d)$-deck when that order is at most $n$. Indeed expand in the basis $\binom{s-b}{j}$. A term chooses $j$ extra vertices in the specified labels after choosing the representatives. All requirements are visible on those $t+b+j$ vertices. Terms with $W=0$ contribute zero throughout.

If every embedding in $G$ locates, the same holds in $H$. The total number of pairs of equal labels across embeddings is zero, visible at order $t+2$ whenever $r\ge2$. Then $W$ already equals the bit product, proving the simpler bound. If $r<2$, the stated deck is the full graph.

## 3. A polynomial for crowded labels

It remains to treat $a<r$. Put $X_j=2^j a$, $d_j=\lceil4a\sqrt{r/X_j}\rceil$, and let $T_m$ be the Chebyshev polynomial of the first kind. Use

$$
 P(x)=\prod_{\ell=1}^a(1-x/\ell)
 \prod_{X_j<r}
 \frac{T_{d_j}((r+X_j-2x)/(r-X_j))}
 {T_{d_j}((r+X_j)/(r-X_j))}.
$$

This polynomial is one at zero and vanishes at integers $1$ through $a$. On $[0,r]$ every Chebyshev ratio has absolute value at most one. On $[X_j,r]$ it is at most $2e^{-8a}$, since the inverse hyperbolic cosine at the denominator argument equals $2\operatorname{artanh}\sqrt{X_j/r}\ge2\sqrt{X_j/r}$.

For integers $a<x=s-b<r$ choose $i$ with $2^ia\le x<2^{i+1}a$. The first product has magnitude $\binom{x-1}{a}$. Consequently

$$
 W |P(x)| \le
 \binom{x+a}{a}\binom{x-1}{a}(2e^{-8a})^{i+1}
 \le (2e^2\,4^{i+1})^a (2e^{-8a})^{i+1}
 < e^{-3a}.
$$

The last inequality uses $a\ge2$. Since $2M<2^{h+1}$, the aggregate error over both populations is strictly less than one. The two exact polynomial totals agree by Section 2, contradicting the integer discrepancy. This proves the bound. The degree estimate follows by summing the geometric progression of square roots and absorbing the ceilings. When the formula chooses $k=n$ the result is immediate.

## 4. Arithmetic tensor measurements of the deck

Here is an exact implementation of the counting step using the fixed-scale coloring calculation from *Counting colorings at fixed prime, scale and accuracy*. The change needed is to allow arbitrary lists and arbitrary binary compatibility relations. For each card use one variable per ordered root, representative and extra vertex. Domains are the card vertices. Require injectivity, the induced root graph, the specified representative labels and the required edges. Sum over the label assignments for the ordered extra vertices, then divide by $j!$. When summing over $k$-cards divide also by $\binom{n-t-b-j}{k-t-b-j}$. The resulting integer is exactly the moment used above.

For completeness consider any such system with $m\ge3$ nonempty parts. Its solution count is $C$. Make a graph on the options with edges between compatible choices in distinct parts. Mark three pairs of parts. If one has no compatible edge then $C=0$ directly. Otherwise form a symmetric matrix of linear forms indexed by an extra zero and all options. Write $X_{00}=c$, $X_{0i}=X_{ii}=u_i$, $X_{ij}=v_{ij}$ on edges and zero on remaining off-diagonals between options. Impose $\sum u_i=c$ in each part and $\sum v_{ij}=c$ over all edges of the three marked pairs together. Eliminate by unit pivots. Let $B$ list the two-by-two minors multiplied by all monomials bringing them to degree $D=\lceil m/2\rceil+1$, as columns in the degree-$D$ monomial basis of size $N$.

Then $\operatorname{coker} B\cong(\mathbb Z/2)^C$. Indeed before imposing the sums, reduction by minors identifies all pairings of a list of indices by exchanging partners, kills incompatible labels and collapses repeated options by $X_{ii}=X_{0i}$. This gives a spanning set indexed by cliques, padding each list with zeros. In degrees $D-1,D$ all cliques fit. Evaluation on the outer squares of indicators of zero together with a clique gives the inclusion matrix, unit triangular, so both groups are the full integer function spaces on cliques. The sums multiply pointwise. Missing parts give a unit residual and full cliques give residual two from the marked pairs. This proves the claim, since eliminating the linear forms first gives the same quotient.

Thus the sum of $2^{-v_2(z)}$ over the nonzero Smith entries $z$ is $N-C/2$. One exact scalar measurement per system suffices. For fewer than three parts one can add forced singleton parts. The matrices may be very large. The finite check uses the Universal Engine's graph elimination to count compatible assignments and an independent rank calculation modulo two to test the reduction on small systems. The deck bound concerns information, with no polynomial-time assertion.

## 5. The edge deck

The same locating-set consequence applies to [ProofAtlas 407](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) for graphs with at least four edges. We give the transfer to avoid any assumption about isolated vertices. The edge deck determines the number of injective, edge-preserving maps of every labeled pattern with $e<m$ edges, where $m$ is the number of cards. Sum those counts on the cards and divide by $m-e$. Unless all edges meet at one vertex, no vertex has degree $m$. The exceptional case is recognized from the count of adjacent edge pairs being $\binom m2$, since a pairwise intersecting family of at least four distinct pairs has a common vertex. It is determined by its order and edge count. Otherwise counting maps of stars with zero through $m-1$ leaves gives all falling factorial moments of the degrees through order $m-1$, hence their multiplicities by triangular inversion.

Thus we may remove the known number of original isolates from each card, retaining any *new* isolates, and obtain the edge deck of the graph on its $n'$ nonisolated vertices. For every pattern on at most $n'-1$ vertices with at least $m$ edges there are zero injective edge-preserving maps into this reduced graph, since every vertex meets an edge. Inclusion-exclusion over missing edges therefore gives the counts of all proper induced patterns. Apply the vertex theorem if its bound for the reduced graph is less than $n'$, then restore the isolates. In particular, locating sets of size $o(n/\log n)$ again suffice asymptotically. At most one isolate lies outside a locating set, and removing all isolates gives a locating set on $n'=n-o(n)$ vertices. The general edge question also remains open here.

## 6. When neighborhoods occur in pairs

There is another way to relax uniqueness. Suppose **every** embedding of the root graph $A$ in $G$ has at most two outside vertices with any one neighborhood label. Let $d$ be the largest number of doubletons across the embeddings. With $h$ as in the opening theorem, the following deck suffices:

$$
 k=\min(n,\ t+d+3+8h).
$$

In particular a family with $t=o(n/\log n)$ and this multiplicity condition needs cards of size at most $n/2+o(n)$. Actual locating tuples are unnecessary. The edge transfer of Section 5 also applies on the graph with its isolates removed.

**Proof.** Suppose $k<n$. A rival has the same multiplicity bound, by counting triples in a common cell at order $t+3$. A cell is the set of outside vertices with a particular label. First record the following local data of each embedding as a binary word, using indicators for all possible values.

1. Record each cell size and its internal edge count. For each cell $U$ and each other cell $V$ record the multiset of degrees from members of $U$ into $V$.
2. For each $U$ and two other cells $V,W$, record the multiset of ordered degree pairs from members of $U$ into $V,W$.

Every single bit has an exact expression by counts on the root and at most six further vertices. Indeed, for at most three specified cells, count induced subgraphs formed by choosing subsets of these cells, with their cell names retained. The entire named graph has at most six vertices. The matrix of subobject counts on possible named graphs, ordered by size, is triangular with diagonal one. Thus any function of the full named graph is a linear combination of these counts. Products of $j$ such bits require at most $6j$ extra vertices, by listing the identifications among the samples and all unspecified edges. Every such rooted count summed over embeddings follows from the deck by the same double counting as in Section 2.

On the set of local words occurring on either side, all functions are spanned by products of at most $h$ bits. Otherwise a nonzero signed measure on that set would annihilate these products. Applying the smaller-side argument of Section 1 to its support gives an isolating product of bits or complements, a contradiction. Thus we can condition any additional summed observation on a chosen local word at a cost of at most $6h$ vertices. In particular the two populations have the same local words with the same multiplicities, so they have the same maximum $d$.

Fix one local word. In each doubleton with unequal degrees into some other cell, order its members by their degrees into the first such cell in a fixed order. Call this doubleton pinned. The degree-pair data determine all its other degrees in this order. An unpinned doubleton has equal degrees into each other cell. Between two cells the row and column sums now determine the incidence matrix except in the two-by-two case with all sums one. Indeed a zero or full row or column forces that line and leaves at most one unknown row or column. Thus only perfect matchings between doubletons remain to be aligned.

Make a graph on the doubletons with these matchings as edges. Temporarily assign opposite signs to the vertices of each doubleton, using the prescribed order at pins. Give a matching edge the sign $+1$ for like-to-like and $-1$ otherwise. The products around simple cycles and along simple paths between pins determine the signs up to swaps at unpinned vertices. To see this, divide one signing by another. If the indicated products agree, the quotient has path-independent products from a chosen root of each component, by the cycle condition. Choose a pin as root if present. The path products are then one at every pin, and swapping at the negative vertices realizes the quotient. The local word together with these products therefore determines the rooted graph.

Use the same signed-measure argument on the populations of sign records for the fixed local word. If multiplicities differ, a product of at most $h$ cycle or path signs distinguishes them in sum. This holds for signs as well as bits since indicators are affine in a sign. Cancel repeated edges in pairs. In the remaining edge set $F$ only pins may have odd degree, with at most $2h$ such pins.

Sample **one** member of each incident doubleton. For each edge of $F$ multiply by $+1$ if its sampled members are adjacent and $-1$ otherwise. For every odd-degree pin multiply also by the sign of its selected member, taking the larger-degree member as positive. This latter sign on the fixed local word is an affine function of the degree into the cell defining the pin, so it costs at most one additional sampled neighbor by summation. The selected member signs cancel, leaving precisely the required product. Summing over samples and dividing by two for each incident doubleton recovers it. Outside the chosen local word the same count expression can take arbitrary values since the local filter annihilates them. Overlaps of any sampled vertices are allowed for by the identification argument above. The total number of outside vertices needed is at most $6h+d+2h$. Thus all these aggregates agree, forcing identical sign populations. This proves reconstruction.

The [checks](Checks.md) include two signings of a cycle of doubletons with different cycle products. They have identical local degree data. The graph solver counts consistent choices around each cycle.
