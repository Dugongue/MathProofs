# Hidden bijections between Johnson graphs

The vertices of the Johnson graph $J(m,k)$ are the $k$-subsets of an $m$-element set. Two vertices are adjacent when their intersection has size $k-1$. Call the underlying elements letters. Throughout $2\le k<m/2$. Begin with an ordered or unordered partition of a graph into layers, each inducing $J(m,k)$. Section 6 gives an intrinsic version.

A **link** between layers is a partial bijection of their letters. Its reverse is the inverse. Our links are determined by the observed graph. They impose necessary conditions on isomorphisms, so every original edge must still be checked unless a formula recovers the whole graph.

## 1. Results

Let $c$ be the number of layers, $n=c\binom{m}{k}$ and $N$ the input length. Form a graph $F$ on the disjoint union of the letter sets by joining corresponding letters of each extracted link. Color each letter by its layer name. Two components have the same type if they are isomorphic with these names fixed.

**Theorem 1.** The following deterministic canonization bounds hold. In the first two cases the cross tables are arbitrary.

1. If $F$ is connected, canonization takes $2^{O(c)}N^{O(1)}$ time for unordered layers and polynomial time for ordered layers.
2. If each component type occurs at most a fixed $b$ times, canonization takes $N^{O_b(1)}$ time for ordered layers. For unordered layers the bound is $c!N^{O_b(1)}$.
3. Suppose each cross table is constant or has entries $M_{ij}(A,B)=f_{ij}(|\sigma_{ij}(A)\cap B|)$ for an unknown bijection of letters $\sigma_{ij}$ and an unknown nonconstant Boolean function $f_{ij}$. Then the bounds of part 1 hold without any restriction on components.

In parts 1 and 3 one may replace $c$ in the exponent by the largest orbit size of a palette giving distinct equivariant layer names, as specified below. Section 5 shows why recovering all letter correspondences alone does not suffice in part 2.

## 2. Finding the letters

In $J(m,h)$ with $2\le h\le k$ every maximal clique is a star of sets containing a fixed $(h-1)$-set or a top of sets contained in an $(h+1)$-set. Indeed two adjacent sets are $S\cup\{x\},S\cup\{y\}$. A common neighbor either contains $S$ or contains both $x,y$ and all but one element of $S$. A member of the star outside the union of the original pair cannot coexist with a member of the second kind. Both families are maximal and have different sizes $m-h+1>h+1$.

Each triangle belongs to just one such clique, and every vertex adjacent to the whole triangle belongs to that clique. Try all triangles and collect their common neighbors. Adjacency of distinct stars by nonempty intersection gives $J(m,h-1)$. Continue to $h=1$ to obtain the letters. At each upward step recover a set as the union of its constituent subsets. The layer sizes decrease on descent. For recognition cap each intermediate family by the original size and verify the ground set, the complete list of distinct $k$-sets and the original adjacency table. Every layer isomorphism acts on the recovered letters and every letter permutation is allowed internally.

## 3. Finding links, including in the presence of errors

For one cross table $M$ and two transpositions $\tau,\nu$ on the respective letter sets put

$$
d_M(\tau,\nu)=\max_B
\left|\{A\mid M(A,B)\ne M(\tau A,\nu B)\}\right|.
$$

For each $\tau$ take the unique minimizing $\nu$ if it exists. If the whole assignment is conjugation by one bijection $\sigma$, retain that bijection as a candidate. Test this by intersecting the images of $(a\,b)$ and $(a\,c)$ for distinct $a,b,c$ to recover $\sigma(a)$ and checking all transpositions. Perform the test in both directions, inverting the reverse candidate. Use the link if there is at least one candidate and all agree. This rule respects interchange of the two layers. Reindexing conjugates the transpositions and preserves the discrepancy counts in the corresponding direction.

**Separation estimate.** Suppose the ideal table has the form in part 3, with $f(j)\ne f(j-1)$ for some $1\le j\le k$. Any two of its columns differ in at least

$$
\Delta_j=\binom{k-1}{j-1}\binom{m-k-1}{k-j}
$$

places. Identify the alphabets by the ideal bijection. For distinct columns $B,B'$ choose $x\in B\setminus B'$ and $y$ outside their union. Consider all $A$ containing $x$, omitting $y$ and meeting $B$ in $j$ points. There are $\Delta_j$ such sets. Pair each with its image under $(x\,y)$. The pairs are disjoint. Column $B$ changes and $B'$ stays constant on each pair. This proves the estimate. The same argument separates rows.

With at most $e$ changes per column the true mate of every $\tau$ has discrepancy at most $2e$. A false mate differs from the true one on some $k$-set, by faithfulness of the letter action. At that column the ideal discrepancy is at least $\Delta_j$, so the observed discrepancy is at least $\Delta_j-2e$. Thus $4e<\Delta_j$ suffices for recovery in this direction. With the same error bound per row and column the two directions agree. In the exact case a nonconstant mask always has such a jump, and all values of $f$ can be read since every intersection size occurs. Verify the complete formula before using part 3.

**Additional partial links.** If the total-link rule fails, one can still use exact symmetries. Make a bipartite graph of pairs $(\tau,\nu)$ simultaneously preserving $M$. Retain just the edges with both endpoints of degree one in this graph. These give a partial bijection of transpositions closed under conjugation by any retained pair, since such conjugation preserves the graph and degrees.

View each side of this correspondence as edges among letters. Each nontrivial connected component is a clique, since $(a\,b)$ and $(b\,c)$ give $(a\,c)$ by conjugation. Commutation is preserved in both directions by conjugation and injectivity. Thus intersecting pairs correspond to intersecting pairs and edge components match. On a clique of size at least three, images of $(a\,b),(a\,c)$ determine three image letters by their common endpoint and the other two endpoints. The image of $(b\,c)$ is forced by conjugation. For any further $d$, the image of $(a\,d)$ meets both initial images and differs from the image of $(b\,c)$, so it contains the common endpoint. Conjugation gives all other images. Discard isolated letters and two-letter components. The remaining bijections combine into a unique partial link. All tests take polynomial time.

## 4. Putting the layers together

Each letter has **at most one neighbor in any specified layer** in $F$. With layer names fixed, distinguishing a root makes color refinement discrete throughout its component. Indeed a singleton's neighbor in a given layer is unique when present and becomes a singleton at the next round. Consequently an automorphism of a component fixing a letter is the identity.

For part 1, try every root of $F$ and use the symbolic refinement of [Palettes, §§1–2](Palettes.md). For a successful trial, use each letter's distinct final expression as its identifier. Record the colored letter graph, and record each original vertex as the set of its $k$ letter identifiers. Include all original edges on these sets and any additional fixed vertex marks. Keep the multiset of trial descriptions. An isomorphism matches these trials. Conversely even one matched trial identifies all letters and vertices, and preserves the recorded edges. The palette principle proves the bound.

For part 3, constant tables give no link because every transposition has multiple mates. All other tables give the exact total links. Keep the constant bits or masks on the corresponding pairs of layer names. Canonize the colored letter graph together with these records by trying each root **separately inside its own component** and combining the component descriptions as a multiset, using one palette permutation throughout. This describes the exact structure on letters, since an isomorphism of the letter graph carries every total link to its counterpart. Additional fixed marks on letters can be included in the descriptions. Thus the marking argument of [Palettes, Proposition 1](Palettes.md) canonizes the letter structure. Use the induced ordering of subsets to recover a canonical copy of the input. This avoids any assumption about vertex marks on subsets crossing different components.

Both arguments use one palette element per layer in the unordered case, and fixed names in the ordered case. More generally one can substitute distinct expressions over a smaller palette if the admissible layer movements are exactly those realized by palette movements preserving the naming data. Include these data with the descriptions. For example an intrinsic relation on the layers might itself be $J(u,h)$ with $2h<u$. Its recovered $u$ letters give distinct names for $\binom uh$ layers at cost $2^{O(u)}N^{O(1)}$.

For part 2 first fix the layer order. Within each component try each root and traverse in order of distance, breaking ties by the least sequence of layer names on a shortest path from the root. Each sequence has at most one endpoint. Sort the resulting numbered colored graphs and take the first. All maps to this copy arise in the trials, since an isomorphism fixing a root is unique. Sort component types and put copies in consecutive slots, retaining every interchange of equal copies. Thus the remaining freedom on letters is the product over types of the component automorphism group acting independently on its copies and the symmetric group permuting those copies. The former group acts semiregularly by the singleton argument.

In these coordinates represent each ordered edge by the two subsets of letters giving its endpoints. At each type take their restrictions to that type, including all its copies. Each word has weight $2k$. Apply the [sparse word theorem](Sparse.md) to the whole family, including both orientations. The weight factor is polynomial since

$$
\binom mk=\prod_{i=0}^{k-1}\frac{m-i}{k-i}\ge(m/k)^k\ge 2^k.
$$

The resulting edge set gives a canonical graph on the numbered subset vertices. Changing the preliminary numbering amounts to an element of the retained product, and all these elements respect the layers. For unordered layers try all $c!$ orders and select the least resulting copy. This proves Theorem 1. $\square$

## 5. A single defect per row and column can encode arbitrary graphs

**Theorem 2.** Even with two distinguished triangular layers $J(m,2)$, testing isomorphism for a fixed intersection mask with at most one change per row and per column is GI-complete. The hidden letter bijection is recoverable in polynomial time on the instances used here.

Take an arbitrary graph $X$ on $m\ge 8$ points. Join pairs $A,B$ in opposite layers when $|A\cap B|=1$. Additionally join $A$ to its opposite copy exactly when $A\in E(X)$. There is at most one change per row and per column. At $j=1$ the estimate in Section 3 gives $\Delta_1=m-3>4$. Therefore the recovered correspondence is the identity in these coordinates. Any layer-preserving isomorphism must use the same letter permutation on both sides. The diagonal now requires precisely an isomorphism of $X$. Conversely every isomorphism of $X$ works on both layers. The bounded initial range can be handled separately.

This is a polynomial reduction. To remove colors attach one leaf to every vertex of the first layer and two to every vertex of the second. The base is exactly the set of nonleaves, and leaf counts recover the layers. This also gives membership in GI. In this construction $F$ has $m$ identical two-letter components. The uncontrolled freedom to permute them is essential.

## 6. Finding a partition without colors

Here is a sufficient condition based on adjacency rows in the original graph. Write $s=\binom mk$, $d=k(m-k)$. Suppose each cross table misses at most $a$ entries per row and column from the all-ones matrix. Vertices in the same layer have row distance at most $2d+2(c-1)a$. Vertices in different layers have row distance at least $2(s-d-a)$, by just their two layers. Hence

$$
2d+ca<s
$$

separates the two cases. All row distances include the diagonal zeros.

No parameters need be supplied to use this criterion. Try all integer distance thresholds from zero through $n$, retaining equivalence relations given by distance at most the threshold. Try all feasible $m,k$ at each partition and verify the Johnson layers and the desired condition of Theorem 1. The collection of successes is invariant. For example, for part 1 choose a success minimizing $c$, breaking ties by threshold and then $m,k$. Every isomorphism preserves the chosen partition up to permutation. Costs before canonization are polynomial. The ordered version needs a separate invariant ordering or fixed names.

For a concrete dense family let $k=3$ and take the cross mask that accepts intersections of size zero or one. It misses $3(m-3)+1$ entries per row and column. Allow up to $e<(m-4)/2$ arbitrary changes in each row and column. Here $\Delta_2=2(m-4)$, so every link is recovered. Take $3\le c=O(\log m)$, use identity bijections on all but one layer pair, and use an $m$-cycle there. Walking around a triangle through that pair moves a letter by the cycle or its inverse, so $F$ is connected. For large $m$ the separation condition holds with $a=3(m-3)+1+e$. Part 1 now canonizes these uncolored graphs in polynomial time even when the changes destroy all symmetry.
