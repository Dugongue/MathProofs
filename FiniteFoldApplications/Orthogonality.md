# The large-scale geometry of integral orthogonality graphs

Fix a totally real number field $K$ and its ring of integers $R$. We combine the incidence questions of [Ganz, The decidability frontier of Diophantine problems](https://hexagonmath.org/pdf/2612.00860v1) with the finite-fold theorem of Truth Mines, contribution 404, merged 14 December 2026. We use as input that every computably enumerable (c.e.) relation in integral basis coordinates on a fixed finite power of $R$ is the projection of a polynomial zero set over $R$ with finitely many witnesses above each tuple.

## Theorem 1. Universal orthogonality with finite fibers

There is one sum of squares $F(t,X)$ of polynomials of total degree at most two over $R$ in fixed dimension with the following property. At $t=e$ join distinct integral solutions by an edge exactly when their ordinary dot product in the $X$ coordinates is zero. Every connected locally finite c.e. simple graph $G$ with at least one edge and natural number labels has an effectively assigned natural parameter $e$ for which this graph is the barycentric subdivision of $G$ with vertices replaced by finite nonempty independent sets and edges by complete bipartite graphs between the corresponding sets. All vectors are primitive and no two are proportional.

The graph remains connected and locally finite. Projection to the subdivision is a proper rough isometry with additive error two, independently of witness counts.

**Proof.** Take a universal enumeration of edges $a<b$ indexed by $e$. Apply the input to the relations of being an endpoint $x$ and being an edge $(a,b)$, including the parameter. Turn each polynomial into quadratic equations by uniquely recording intermediate sums and products. The shared triple of coordinates for an endpoint is $(1,x,x^2)$, and for an edge it is $(ab,-a-b,1)$. Their pairing is $(x-a)(x-b)$.

Use two disjoint private coordinate blocks, one for each kind. Each holds a selector $s$, private data including labels, witnesses, intermediate variables and a private copy of its triple, and a final coordinate. Require the selectors to sum to one and be idempotent. Require $su=u$ for each private datum $u$. Impose the respective quadratic equations including the triple formulas with constants multiplied by $s$ and a private parameter equal to $st$. Thus the inactive data vanish and satisfy every equation. The shared triple is the sum of the private copies.

For $v$ comprising the selector and private data, require the final coordinate of its block to equal $s+\|v\|^2+\|\text{private triple}\|^2$, using sums of squares. Across kinds only the common triple pairs. Within one kind, in a real embedding, let $A,B$ be the norms omitting the final coordinates. The full dot product is at least $(1+A^2)(1+B^2)-AB>0$. Selectors guarantee primitivity and exclude distinct proportional vectors. Sum the squares of all equations, which works by the real embedding.

Finite-fold representation and uniqueness of the added data give the stated fibers. Paths between distinct projected endpoints lift with arbitrary endpoint representatives. Distinct representatives of one vertex have a common neighbor. ∎

## Theorem 2. Prescribing the end space

Every nonempty subset of Cantor space effectively closed relative to the halting problem occurs as the space of ends of such a graph. In a uniformly given subfamily of infinite connected locally finite fibers the one-end test is $\Pi^0_3$-complete.

**Proof.** An end specifies compatible infinite components outside finite vertex deletions, with the topology of fixing finitely many choices. Passing to the finite replacements preserves ends homeomorphically since unions of whole fibers are cofinal among finite deletions and the infinite components correspond exactly. Subdivision likewise preserves ends by deleting finite vertex sets together with their incident midpoints.

Write the given set as the paths of a binary tree decidable relative to the halting problem, by excluding prefixes witnessing an enumerated forbidden cylinder by the stage equal to their length. Approximate tree membership by ordinary finite stages, answering halting queries by bounded waiting and allowing increasing running time. Each fixed answer stabilizes because the true decision uses only finitely many queries. At stage $s$ include all strings of length at most $s$ whose prefixes including themselves currently test positive. Keep everything ever included. Every true path survives in this c.e. tree. A false prefix eventually fails permanently, so only finitely many of its descendants can have been admitted. Ends of this tree are precisely the desired paths with their cylinder topology. Apply Theorem 1.

For completeness use a ray with a tooth at position $i$ whose length is the number of distinct elements enumerated in row $i$ of a uniformly c.e. array. One end means every row is finite, a $\Pi^0_3$ condition. Given any predicate $\forall i\exists j\forall k\,P(e,i,j,k)$ with decidable matrix, enumerate into row $i$ all $m$ for which every $j<m$ has acquired a counterexample. The row is finite exactly when a good $j$ exists. This gives hardness and the matching upper bound on this indexed family. ∎

## Theorem 3. Quasi-isometry of one-ended fibers

There is a uniformly parametrized family of one-ended fibers $H_e$ such that for the standard enumeration $W_e$ of c.e. sets

$$
H_e\simeq_{\rm qi}H_f\quad\Longleftrightarrow\quad W_e\triangle W_f\ \text{is finite}.
$$

In particular even quasi-isometry to a fixed member is $\Sigma^0_3$-complete in this family. All the graphs are within bounded additive distance of subdivisions of graphs of maximum degree four.

**Proof.** At vertex $n$ of a ray attach a simple cycle of length $L_n=2^{2^{n+1}}$ meeting the ray only there if $n\in W_e$. This is a c.e. graph by reserving distinct labels. Its end is unique. Apply Theorem 1. Since subdivision and finite replacement are quasi-isometries we may compare the original graphs. Finitely many differing attachments can be collapsed with bounded error.

Conversely suppose there are quasi-inverse maps between the two original graphs. They take neighbors to points at distance at most a common integer $C\ge1$ and their composites move vertices by at most $C$. Replace images of edges by chosen shortest paths consistently in both orientations. On finite binary edge cycles this gives linear maps $f,g$ between cycle spaces, each increasing length by a factor at most $C$.

For a cycle $z$, the difference $gf(z)-z$ is a sum of closed walks of length at most $C^2+2C+1$. Indeed join each vertex to its composite image by a fixed short path and use the resulting quadrilateral for each edge. The joining paths cancel in pairs. Every finite binary cycle in either graph is a sum of whole attached circles, since ray edges are bridges and the remaining edges of any circle force one another.

Take a source circle of length $L_n>C^2+2C+1$. Its coefficient in the composite must be one. Thus some target circle in its image maps back with that coefficient. Its length lies between $L_n/C$ and $CL_n$. For large $n$ the only available index is $n$ since successive length ratios tend to infinity. Interchange the two graphs for the converse inclusion on tails.

Equality of c.e. sets on some tail is $\Sigma^0_3$ by requiring beyond a cutoff that every enumeration event on either side eventually be matched. Taking the fixed member corresponding to all natural numbers gives cofiniteness. For clarity, reduce $\exists i\forall j\exists k\,P(e,i,j,k)$ with decidable matrix to cofiniteness. Keep distinct markers indexed by $m$, introducing one at each stage. Whenever the verified initial segment of row $i$ grows, move every existing marker $m\ge i$ to a fresh larger number, enumerating each vacated number. Here segment lengths and searches are bounded by the stage and only rows up to that stage are processed. Enumerate all unmarked numbers up to the stage and choose fresh markers above the stage and every previously used value. The complement consists exactly of final resting places. A successful row leaves at most finitely many stable markers. If every row fails then every marker moves only finitely often, giving infinite complement. ∎
