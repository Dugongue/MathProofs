# High vertical connectivity, regular tournaments and a single negative certificate

These are informal mathematical proofs for review. The structural embeddings are unconditional. The complexity equivalences do not resolve the unrestricted membership questions.

Let $B$ be isomorphism of simple binary matroids given by matrices, and $T$ isomorphism of tournaments. Write $a(X)=|\operatorname{Aut}X|$. Fix any rational $0<\epsilon<1$. The following hold.

* Every simple binary matroid has a polynomial-size representation by a new simple binary matroid on $N$ elements with vertical connectivity at least $N^{1-\epsilon}$. For equal input sizes this construction preserves all isomorphisms bijectively.
* Every tournament can likewise be represented by a regular tournament of prime order with no proper nonsingleton module. This construction has linear size.
* For either $I=B$ or $I=T$ the following four conditions are equivalent.

1. $\overline I\in\mathsf{FewP}$.
2. $\mathsf P^I\subseteq\mathsf{FewP}\cap\mathsf{coFewP}$.
3. $\mathsf{FewP}^I=\mathsf{FewP}$.
4. The restricted promise below has a FewP verifier.

In the binary case, take simple binary matroids with the displayed vertical connectivity. Accept if $a(X)$ is a square and reject if it is twice a square. In the tournament case, take the stated regular tournaments of prime order $N$, with a supplied prime $p>N^{1-\epsilon}$. Accept for $a(X)=u^2$ and reject for $a(X)=pu^2$, where $p\nmid u$ on either side. Only promised inputs constrain the verifier. The same equivalences hold with UP in place of FewP and coUP in place of coFewP.

Condition 4 for binary matroids therefore suffices also for the corresponding simulation of **all adaptive graph isomorphism queries**. We give the reduction below.

## 1. Binary matroids of high vertical connectivity

A simple binary matroid is a spanning set $X$ of distinct nonzero vectors of a binary space $V$. Its matroid isomorphisms are exactly linear isomorphisms of the spans carrying one set onto the other. Indeed a basis maps to a basis and each other vector is the sum of the basis elements in its fundamental circuit. A matroid of rank $R$ is vertically $d$-connected if every partition into two nonspanning sets has rank sum at least $R+d-1$. See [Geelen, Gerards and Whittle](https://ir.cwi.nl/pub/23103/23103B.pdf) for this convention.

### A set with full projections and rigid markings

Let $m=|X|\ge1$. Choose an even $\ell\ge4$ with $n=2^\ell>m$, to be specified further below. Put $b=3\ell+6$, $k=n/4$, and let $E$ be the binary dual of the space of polynomials of degree below $k$ over $\mathbb F_{2^b}$. Its binary dimension is $d=bk$. Fix $n$ distinct evaluation points. The duals of the evaluations embed $n$ spaces $E_j$ of dimension $b$ into $E$. Any three lie in direct sum by interpolation, and all together span $E$ by injectivity of evaluation.

In each $E_j$ fix coordinates and take the vectors of weights one and two, written as edges of a complete graph on $b+1$ vertices. Edges from a distinguished vertex represent basis vectors, and other edges represent their pair sums. Equivalently these are all weight-two vectors in the even subspace on $b+1$ coordinates. Let $S$ be the union of the edge sets together with zero. Then
$$
 |S|=1+n\binom{b+1}{2},\qquad \sum_{s\in S}s=0 .
$$
The sum follows from even $b$, and the cardinality is odd.

Every binary linear surjection $E\to\mathbb F_2^2$ maps $S$ onto all four values. Its two coordinates are independent polynomials $F,G$ in the binary sense. Since $3(k-1)<n$, some evaluation point avoids the roots of $F,G,F+G$. There the two evaluation values are binary independent, so two basis vectors of this block already map to a basis. Their sum and zero give the other values. This projection argument is related to concatenation constructions for [strong blocking sets](https://arxiv.org/abs/2109.00584).

Choose a spanning tree in each complete graph. Use a path with $2\ell+7$ vertices numbered in order and add one leaf for each $i=1,\ldots,\ell$ at either $2i+1$ or $2i+2$, encoding the corresponding bit of $j$ for $0\le j<n$. The path is the unique diameter since all added leaves are attached at least two steps from either end. Its orientation is recoverable since the first attachment is within three steps of the initial end and the last is at least five steps from the terminal end. Thus the trees are rigid, pairwise nonisomorphic and have maximum degree three. Their edge vectors together form a set $Z$ spanning $E$, of size $nb$.

A linear automorphism preserving $S$ and $Z$ is the identity. In $S\setminus\{0\}$ the connected components under chains of triangles (triples of distinct vectors summing to zero) are precisely the individual complete edge sets. Triple independence excludes mixed triangles. Within a component two edges share a vertex exactly when they lie together in a triangle. The largest pairwise incident families are the vertex stars since any such family outside a star has size at most three. Hence any isomorphism acts by vertex maps of the complete graphs. The marked trees fix every block and every vertex.

### Exact recovery

In $V\oplus E$ use the simple configuration
$$
 Y=(X\times S)\ \cup\ (\{0\}\times Z).
$$
It spans the ambient space. For $y\in Y$ count ordered representations $y=y_1+y_2$ with $y_i\in Y$. For any edge $w$ of one complete graph, the number of ordered representations $w=s+t$ with $s,t\in S$ is $C=2b$. Two use zero and the others use one intermediate vertex. There are no contributions from other blocks by triple independence.

* For $(0,w)$ with $w\in Z$ the count is $mC$. There are no marked triangles since the markings are trees.
* For $(x,0)$ with $x\in X$ it is at least $2nb>mC$, using the marked edges.
* For $(x,w)$ with $x\in X$, $w\ne0$, the count is at most $(m-1)C+12<mC$. At most $m-1$ first coordinates $x'$ in $X$ satisfy $x+x'\in X$. A summand in the marked set must use an edge equal or incident to $w$ in the same block. At most six marked edges meet its endpoints, and either summand can be marked.

Consequently the marked vectors and their span are intrinsic for comparisons of the same size. An isomorphism must induce a linear isomorphism $f$ of the quotient carrying $X$ to the other input. On the fiber over $x$ it has form $s\mapsto g(s)+h(x)$ with $g$ its restriction to $E$. Summing over the fiber gives $h(x)=0$ by the odd cardinality and zero sum of $S$. Thus $g$ preserves both $S$ and $Z$ and is the identity. Every original isomorphism extends by the identity on $E$, proving bijective preservation, including the group law.

### Connectivity and size

Partition $Y$ into two nonspanning sides. Each side contains points in at least one fiber over $X$, since a side containing all those fibers would span. If one whole fiber belongs to each side, their spans both contain $E$. If no fiber is split, this settles the claim. In a split fiber, consider the affine spans of the two parts inside $E$. Either both have dimension at least $d-1$, or one is all of $E$. More precisely, whenever both are proper, any two nonzero linear forms constant respectively on the two parts must coincide. Independent forms would miss a value pair, contrary to the full projection property. Hence the two direction spaces in this case are the same hyperplane.

If some split fiber has both affine spans proper, the two global spans therefore share at least $d-1$ dimensions. Otherwise each fiber gives the whole direction space $E$ to at least one side, including unsplit fibers. If only one side ever receives $E$, it meets every fiber over $X$ and spans $Y$, a contradiction. This proves vertical $d$-connectivity.

Here $N=m|S|+nb=O(mn\ell^2)$ and $d=nb/4$. Choose the least even $\ell\ge4$ with $n>m$ and $d\ge N^{1-\epsilon}$. Such $\ell=O_\epsilon(\log(m+2))$ exists since $n^\epsilon$ dominates every fixed power of $\ell$, and taking $n$ a sufficiently large fixed power of $m+2$ suffices. The field can be presented uniformly by testing monic polynomials of degree $b$ for irreducibility, even by trial division, since $2^b$ is polynomially bounded. Fix all coordinate and enumeration choices by size alone. The empty input may use a singleton with trivial group.

## 2. Prime regular tournaments

A module is a vertex set to which every outside vertex has uniform orientation. A tournament is prime if no proper module has more than one vertex. Write $[A,B]$ for the ordered concatenation with every arc from $A$ to $B$. Comparisons with corresponding part sizes fixed preserve these parts since strongly connected components are totally ordered and the cut is between components. This also gives a direct product for automorphisms.

For $s\ge5$ let $R_s$ be the transitive tournament on $1,\ldots,s$ with each consecutive arc reversed. It is strongly connected by the cycle $1,s,s-1,\ldots,2,1$. It is rigid since the only outdegree ties are the first two and the last two, each resolved by its arc. It has no twins, meaning a pair with identical orientation toward every other vertex. For $i<j$ a vertex just before $i$ or just after $j$ distinguishes them whenever available. For the two endpoints use vertex $3$.

Replace each vertex of a tournament $U$ by $R_5$ with all interblock arcs following $U$. The blocks are exactly the modules of size five. A module meeting two blocks cannot cut a strongly connected block, since a vertex in the module from the other block would force uniform orientation across the cut. Consequently the replacement preserves all isomorphisms bijectively. It is twin-free as no pair within a block is twin and a vertex in a strongly connected block has neighbors in both directions there. To encode colors $1,\ldots,c$ one can instead use blocks $R_{c+5+i}$ for color $i$. They are the maximal modules under inclusion among those of size at most $2c+5$, by the same argument. This removes colors with polynomial cost.

For the linear-size construction on an uncolored $U$, bracket the replacement by $R_5$ on the left and $R_s$ on the right in ordered concatenation, with $s\ge5$. The resulting $W$ is twin-free and has no source or sink. By Bertrand's postulate choose $s$ so $2|W|+1$ is prime and $O(|U|+1)$, making the same choice for equal input sizes. These steps preserve isomorphisms bijectively.

Double every vertex $i$ of $W$ to $i^+,i^-$ and add $\infty$ with
$$
 \infty\to i^+\to i^-\to\infty .
$$
For distinct indices follow $W$ on like signs and reverse it on opposite signs. Every vertex has outdegree $|W|$. The pairs distinguished by every outside vertex are precisely $(i^+,i^-)$.

Indeed, like signs have a common neighbor in the same direction at $\infty$. An opposite-sign pair with different indices is excluded by a vertex distinguishing those indices in $W$. For $\infty$ paired with a plus, use a positive outneighbor of that plus within the positives. For $\infty$ paired with a minus, use a negative inneighbor within the negatives. Thus $\infty$ is the unique unpaired vertex, and signs and matching are recoverable. The isomorphisms are exactly the simultaneous copies of the isomorphisms of $W$.

A proper nonsingleton module would induce a regular tournament since all outside contributions to outdegree agree. It would have at least three vertices and contain no matched pair. It cannot contain two positives because their negative companions would each have to lose to both, forcing opposite orientations of the same edge of $W$. Two negatives are excluded by the reverse argument. Finally a positive and $\infty$ cannot both belong since the negative companion distinguishes them. This proves primeness.

## 3. Packing negative comparisons

In either problem, a polynomial list of comparisons can be combined in polynomial size into a pair isomorphic exactly when **some** comparison succeeds. We use balanced binary trees with constant replication per level. Trivial comparisons, empty objects and mismatched cardinalities can be settled directly, using fixed nonempty yes or no pairs where necessary.

**Tournaments.** For three nonempty tournaments let $\mathcal C$ denote substitution around a directed triangle. Its three children are precisely the maximal proper modules. A module meeting two must contain the third block in full, since that block distinguishes them, and then contains all three by the same reasoning. Thus children are compared up to cyclic shift.

For comparisons $A\cong B$ and $C\cong D$ take lists $(P_i)=(A,A,B)$ and $(Q_i)=(C,C,D)$. Compare
$$
 \mathcal C\big(([P_i,Q_i])_{i\in\mathbb Z/3}\big)
 \quad\text{and}\quad
 \mathcal C\big(([P_i,Q_{i+1}])_{i\in\mathbb Z/3}\big).
$$
Assume corresponding inputs have the same order. The zero shift succeeds exactly if $C\cong D$. A nonzero shift requires $A\cong B$, which also suffices by the shift $i\mapsto i-1$. This is a variant of the cyclic gate construction in [Wagner, Lemma 3.14](https://www.uni-ulm.de/fileadmin/website_uni_ulm/iui.inst.190/Mitarbeiter/wagner/TourIsoLB030907.pdf). Colors may be removed first as above.

**Binary matroids.** Work temporarily with colored simple configurations. For an ordered pair $[A,B]$ use independent spans for $A,B$ and a fresh vector $t$ independent of both. Include $t$, every old vector $x$, and $t+x$. Use fresh role colors for $t$, the translated vectors, and each combination of old color with left or right position. This is simple, connected by triangles through $t$, and every ordered pair of component isomorphisms has exactly one extension. The direct sum of two such ordered pairs therefore compares them up to exchange, since triangle connectivity recovers the two children. Now compare
$$
 [A,C]\oplus[B,D]\quad\text{and}\quad [A,D]\oplus[B,C].
$$
The two matchings give exactly the desired disjunction. Role labels are compressed jointly at each level.

Remove colors once at the end. For an old configuration of size $h$ and each vector $x$ of positive color $i$, attach $r_i=(h+1)i$ pairs $e,x+e$ with a fresh independent coordinate $e$ for every pair. A new point lies in just one triangle and an old one in $r_i$ plus at most $h$ old triangles, so both old points and their colors are recovered. Every colored isomorphism extends, and the multiplier on automorphism orders is
$$
 \prod_{x} 2^{r_{i(x)}}r_{i(x)}! .
$$
Indeed the pairs at each point permute freely and each pair may flip independently. All these maps extend linearly by the independent coordinates. Use common palettes within comparisons.

This also proves that binary permutation code equivalence and $B$ are polynomial-time many-one equivalent. Use full-row-rank generators, compare zero column counts, and collapse identical nonzero columns to a single column colored by multiplicity. A coordinate permutation equivalence amounts to an invertible row map matching columns with multiplicities. In the reverse direction use the row codes directly. Graph isomorphism reduces to $B$ by taking basis vectors for vertices and their pair sums for edges, with the two roles colored separately. For background see [Rao and Sarma on represented matroid isomorphism](https://arxiv.org/abs/0811.3859).

## 4. From one witness to adaptive simulation

First assume condition 1. Guess a transcript of a deterministic polynomial-time oracle computation, with a clock on every answer path. For each claimed yes answer give an isomorphism $f$, checked directly. For each position $i$ and each unused target $j<f(i)$, ask in the negative list whether an isomorphism agrees with $f$ on the earlier positions and sends $i$ to $j$. These are ordinary colored comparisons by assigning matched pins distinct colors. Add every claimed no query to the same list. Use the disjunction of Section 3 and require a single witness of its nonisomorphism. For an empty list use a fixed negative pair. Handle malformed queries deterministically.

Every successful transcript is truthful and uses exactly the lexicographically first positive maps. Conversely these choices always give a negative disjunction. With unique encodings and padding, only the final negative witness varies, giving a polynomial bound on every input. Filtering by the output gives condition 2. Starting instead from an accepting branch of a FewP oracle computation gives between one and polynomially many witnesses per true accepting branch and none for any other branch. This gives condition 3. Both 2 and 3 imply 1 by a single complemented oracle call. The same proof preserves uniqueness.

For either problem $a(X)$ is computable in deterministic polynomial time with the isomorphism oracle. Multiply the successive orbit sizes along the pointwise stabilizer chain, using colored pins to test each candidate image. The product has polynomial bit length. This also recovers a deterministic generating list by finding least representatives via further pins. Compare the stabilizer approach in [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002). Thus condition 2 implies condition 4 simply by deciding squareness.

## 5. The restricted order tests suffice

**Binary case.** Given an equal-size comparison $A,B$, form the direct sum $[A,B]\oplus[B,A]$ with the colored ordered pairs of Section 3. The two summands have the same automorphism order $a(A)a(B)$. They are isomorphic precisely when $A\cong B$. Thus the order is $(a(A)a(B))^2$ times a factor of two exactly in the isomorphic case. The color-removal multiplier is a square because the two summands have identical color counts, taking the inputs initially uncolored. Apply Section 1, which leaves the order unchanged. The result always lies on one of the promised sides, and the square case is precisely nonisomorphism.

**Tournament case.** For nonempty $A,B$ of the same size form the ordered concatenations
$$
 U=[A,B,A,B],\qquad V=[B,A,B,A].
$$
Both have order of automorphisms $h^2$ with $h=a(A)a(B)$, and they are isomorphic exactly if $A\cong B$. Replace each of $U,V$ by a cyclic triangle of children consisting of that tournament and two singletons in fixed cyclic order. Since the large child is distinguished, these new blocks retain the same orders of automorphisms and comparison, and are strongly connected.

Take an odd prime $p$ larger than their common size $s$. On $\mathbb Z/p$ direct arcs forward by differences $1,\ldots,(p-1)/2$. This tournament has exactly the rotations as automorphisms. For an arc of forward difference $j$ the common outneighbor count is $(p-1)/2-j$, so the directed successor relation is intrinsic. Substitute the first strong block at $p-1$ positions and the second at one. The blocks are exactly the modules of size $s$ by the strong-block argument of Section 2. Thus the order of automorphisms is
$$
 h^{2p}\quad\text{if }A\not\cong B,\qquad
 p h^{2p}\quad\text{if }A\cong B.
$$
Indeed the kernel acts independently in the blocks, and every rotation lifts precisely in the uniform case, with only the identity allowed otherwise. Here $p\nmid h$.

Apply Section 2 to the resulting tournament. It preserves the group and gives prime size $N=O(ps)$. Choose $p$ between a sufficiently large fixed power of $s$ and twice that power by Bertrand's postulate, increasing the exponent depending only on $\epsilon$ so $p^\epsilon>(N/p)^{1-\epsilon}$. This is polynomial in the original size, and the promised large-prime condition follows. Nonisomorphism is again exactly the square case.

In both reductions the promise holds for every nontrivial comparison. Consequently condition 4 implies condition 1 without relying on verifier behavior outside the promise.


## 6. Preserving graph isomorphisms individually

The graph reduction in Section 3 can be made bijective on isomorphisms, without introducing any permutation of indistinguishable attachments. Thus for every fixed $\epsilon>0$ as above, ordinary simple graphs of the same order and size embed in simple binary matroids of vertical connectivity at least $N^{1-\epsilon}$ with **exactly the same comparison counts and isomorphic automorphism groups**.

Subdivide every edge of a simple graph once. At each original vertex $v$ add two private endpoints. Join $v$ to the first by three internally disjoint paths of lengths $2,3,4$, and to the second by three of lengths $2,3,5$. Use no other edges and take all new interiors disjoint. The result $H$ is triangle-free of minimum degree at least two for nonempty inputs. Original vertices have degree at least six, the endpoints have degree three, and every other vertex has degree two. Vertices of degree two with two original neighbors are exactly the original edge subdivisions. Deleting those subdivisions leaves the private structures with their roots. The path lengths distinguish the endpoints and each path at a given endpoint. Consequently every isomorphism descends to the original graph and extends uniquely from it.

Use the binary configuration
$$
    \{e_v:v\in V(H)\}\ \cup\
    \{e_v+e_w:vw\in E(H)\}.
$$
Its only triangles are the two endpoint vectors together with their edge vector. Indeed three edge vectors summing to zero would require a triangle of the graph, and the other possibilities follow by parity of weights and independence of the basis. Thus a basis vector occurs in at least two triangles while an edge vector occurs in exactly one. Isomorphisms are exactly the linear extensions of graph isomorphisms. Apply Section 1, using the same choices for equal sizes. Empty graphs can be handled separately. All the bijections respect composition.

In particular a verifier for isomorphism on this high-connectivity promise with at most $f(N)$ accepting words gives one for all GI with at most $\max_{j\le P_\epsilon(n)}f(j)$ accepting words for a fixed polynomial $P_\epsilon$. The analogous statement holds for nonisomorphism. Unequal input orders or edge counts can be settled first. Polynomial and quasipolynomial ambiguity bounds both survive.
