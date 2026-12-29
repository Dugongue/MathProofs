# Unambiguous verification using two different subgroups of a table action

Consider a permutation group $L$ acting on the rows and columns of a finite array $A$. Write $J$ for the stabilizer of the array. A larger group $C$ can leave the row-block action unchanged while dropping the requirement that the columns match. We show that polynomially many double cosets

$$
 J\backslash L/C
$$

suffice for unambiguous certification of $J$ under a generating-list hypothesis. A simple regular bipartite graph exhibits polynomial cost here while both $[L:C]$ and $|J\backslash L/J|$ grow faster than every polynomial. The proof combines the equal-row and equal-column reduction of *Unambiguous graph isomorphism from local permutation actions* with the exact-size certificate of *Unambiguous double coset tables and graph isomorphism*. We give all steps.

## The subgroups

All groups act on the left and are represented on polynomially many points. Include the row and column actions as additional, possibly nonfaithful, actions. Let $P,Q$ be the partitions into identical rows and identical columns respectively. Put

$$
 D=\{g\in L:gP=P,\ gQ=Q\}, \qquad
 J=\{g\in L:A(gr,gs)=A(r,s)\text{ for all }r,s\},
$$
$$
 C=\{g\in D:g^P\in J^P\}.
$$

Here $g^P$ is the induced permutation of row blocks, and $J^P$ is the induced group. We have $J\le C\le D\le L$. We will never need generators for $D$. Even its index may be exponential.

Suppose an ordered generating list $S$ of $L$ is fixed in advance by a deterministic polynomial-time rule. Require the set of generators in the list to be closed under conjugation by $C$. One sufficient choice for a product of symmetric groups is the set of all transpositions within factors. One can also run the construction with rows and columns interchanged, using a fixed choice in advance.

**Theorem.** For a fixed polynomial $p$ in the input length, the predicate that the generating-list requirement holds and $|J\backslash L/C|\le p$ is in UP. The unique certificate gives generators for $J$ and $C$. The input contains no generators for either of these unknown groups.

Use [standard deterministic permutation group methods](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). For each guessed group insist on the following canonical encoding on its ordered domain. At level $i$, take the subgroup fixing all earlier points and record the lexicographically least element sending $i$ to each reachable point in increasing order. These elements generate by peeling off successive images. From arbitrary generators the encoding is recomputed in polynomial time. After any prescribed initial images the possible permutations form a coset, and the next least image can be chosen by an orbit computation in the remaining point stabilizer. Use fixed delimiters, lengths and padding with no unused choices. Reject guessed groups that fail the recomputation.

## An exact partition test

First guess canonical groups $U\le V\le L$. Test $U\le J$ on generators, and test

$$
 V\le C(U)=\{g\in D:g^P\in U^P\}
$$

on generators. Check that $S$ generates $L$ and is closed under conjugation by $V$ by testing its elements' conjugates under the generators of $V$. The following unambiguous test is for the supplied $U,V$.

Guess representatives $g_1=1,\ldots,g_b$ in $L$, with $1\le b\le p$, and canonical groups $N_i\le U\cap g_i Vg_i^{-1}$. Check these inclusions. For every $i$ and $s\in S$ require a transition

$$
 g_i s=a g_j v,\qquad a\in U,\quad v\in V.
$$

Use the least $a$ in $aN_j$, with $v$ determined. Discover the rows in breadth-first order, scanning $S$ in its given order. The first occurrence of an unused index must introduce the next row with $g_j=g_i s$. All rows must be discovered. Require

$$
 \sum_{i=1}^b \frac{|U|\,|V|}{|N_i|}=|L|.
$$

The union of $Ug_iV$ contains $1$ and is closed under right multiplication by $S$, since $v s=(v s v^{-1})v$ and the conjugated generator is in the list. This proves coverage. The size of each double coset is at most its summand by the checked inclusion. Equality forces all double cosets to be disjoint and all $N_i$ to be the true intersections. The actual partition then forces the discovery order and representatives. The possible left factors of a transition are exactly $aN_j$, so every choice in the table is forced. Conversely, when the count fits the bound the true table always passes.

## Recovering both unknown groups

Membership in $C(U)$ can be checked directly even without generators for it. Require that no $g_i$ for $i>1$ lie in $C(U)$. Since $U\le V\le C(U)$, membership is constant on each double coset. The identity cell is $V$, so the test forces $V=C(U)$.

Put $V_0=\ker(V\to V^P)$ and $N=\ker(V_0\to\operatorname{Sym}(Q))$. These are available by point stabilizers in the block actions. Then $V=V_0 U$. Moreover

$$
 J\cap V_0=N.
$$

Indeed a table symmetry fixing the row blocks individually must fix each column block, since the columns on the reduced table are distinct. Conversely fixing all blocks on both sides preserves every entry. Require $N\le U$, giving $J\cap V=U$.

It remains to exclude an element of $J$ from a cell $U g_i V$ with $i>1$. Write an arbitrary member as $u g_i v_0 u'$ with $u,u'\in U$ and $v_0\in V_0$. Since $U\le J$, the question is whether $g_i v_0\in J$ for some $v_0$. If $g_i\notin D$, this is impossible. Otherwise pull back $A$ by $g_i$ and reduce both the original and pulled-back table to the row and column blocks $P,Q$. The row blocks must stay fixed under $v_0$. Every original column therefore specifies at most one target column by equality of vectors on the row blocks. Check that this assignment exists, is bijective and lies in $V_0^Q$. Exactly when all three conditions hold, the cell meets $J$ and we reject.

These tests prove $U=J$ and therefore $V=C$. The groups, the partition certificate and all choices are forced. The genuine groups pass exactly under the stated conditions. The order arithmetic has polynomial bit length, all groups have polynomial permutation degree, and the number of transitions is at most $p|S|$. This proves the theorem.

## Graph consequence

For graphs or bounded-arity relations take a deterministic ordered list of source arrays defining the automorphism group within a known ambient permutation group. For instance, in a vertex-colored graph take the product of the symmetric groups on the colors and the adjacency arrays on ordered pairs of colors. Start at the ambient group. For each array verify its full stabilizer in the current group by the theorem, then take that stabilizer as the next group. Use a deterministic generating-list rule on the canonical encoding of each current group.

The predicate that every step meets the hypotheses and the source is isomorphic to a given target belongs to UP. The chain of groups and certificates is forced inductively. Guess one isomorphism and check that it is the lexicographically least in its coset modulo the verified final source group. No target group is required. If a deterministic rule fails to provide the required generating list or a step exceeds the bound, the predicate is false. This does not establish unrestricted GI in UP.

## A regular bipartite example separating the parameters

Take two named sides, each a copy of $2s$ points with $s\ge3$. For construction only, split the points into two halves of size $s$. Join a row to a column if they are in opposite halves or if they are copies of the same point. The bipartite graph is regular of degree $s+1$. Use the single adjacency array with ambient group $L=S_{2s}\times S_{2s}$ and all within-side transpositions.

Two distinct rows in one half have $s$ common neighbors. Rows in opposite halves have two. Thus every automorphism respecting the sides preserves the partition into halves separately on rows and columns. The complete rectangles and matching rectangles force the same permutation of halves, and the two matchings force the same point permutation. Conversely all such permutations work. Write $W=S_s\wr S_2$ in its action on the two halves. The twin partitions are discrete and we have

$$
 J=\operatorname{diag}(W), \qquad C=W\times S_{2s}.
$$

Consequently

$$
 [L:C]=\tfrac12\binom{2s}{s},\qquad
 |J\backslash L/C|=|W\backslash S_{2s}/W|=\lfloor s/2\rfloor+1 .
$$

For the last equality a second unordered split is classified under $W$ by intersecting one of its halves with a fixed half and taking the smaller of the intersection and its complement in that fixed half. All sizes occur, and within-half permutations realize every equivalence with the same smaller size.

By contrast $|J\backslash L/J|$ is at least the number of integer partitions of $2s$. For $(a,b)\in L$ the cycle type of $ab^{-1}$ is unchanged by diagonal multiplication on either side and all cycle types occur. This lower bound grows superpolynomially even by taking arbitrary subsets of the parts $2,\ldots,\lfloor\sqrt{2s}\rfloor$ and filling the remaining weight with ones. Thus a single asymmetric table has polynomial size while enumeration by the unilateral index or by all stabilizer double cosets does not. This comparison concerns certificate parameters. The example itself has an elementary description of its symmetries.
