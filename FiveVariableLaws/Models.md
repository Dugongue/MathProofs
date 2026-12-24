# One decidable pseudofinite theory

A complete theory with infinite models is pseudofinite here if each finite fragment has a finite model. We give one in the pure graph language. We distinguish isomorphism from elementary embeddability, where the embedding preserves every first-order formula on tuples. Compare [Peng on isomorphism spectra of complete theories](https://hexagonmath.org/2612.02781v1). Our construction gives both relations in one theory with finite approximations.

### Theorem 9. A single theory with universal isomorphism

There is a decidable complete pseudofinite theory $`T`$ whose models are triangle-free of diameter two and chromatic number four with 3-extension. Finite fragments have finite regular models with those properties. On countable graphs $`X`$ on the natural numbers there is a continuous map $`X\mapsto H_X\models T`$ with
```math
H_X\cong H_Y\quad\Longleftrightarrow\quad X\cong Y.
```
Thus isomorphism of countable models has the full degree of countable graph isomorphism under Borel reductions. The reverse reduction is inclusion.

**Construction.** Build $`C_X`$ with a core containing the vertices of $`X`$ with their exact edges. Call these old. Add auxiliary core vertices in stages $`j=0,1,\ldots`$. At stage $`j`$ take one vertex for every tuple $`(j,n,S,P)`$ with $`n\ge2`$, $`S`$ a finite set of old vertices and $`P`$ a finite set of earlier auxiliary vertices. Join it precisely to $`S`$ and $`P`$ among the earlier vertices, and use no joins within its stage. Attach $`n`$ private leaves to that vertex. Attach countably infinitely many leaves to each old vertex. Leaves are indexed starting at zero. All data except the old edges are independent of $`X`$. Take $`H_X=L(C_X)`$ using the [linear matrix](Base.md) on countable input. The whole countable domain admits a fixed enumeration, and each output edge depends on at most one input edge. This gives continuity for the product topology on labeled graphs.

An old vertex is a core vertex with infinitely many leaf neighbors. Degree one defines leaves and degree at least two defines the core. Isomorphisms must preserve old vertices, and every input isomorphism extends recursively by applying it to the finite sets in the tags and keeping leaf indices fixed. The linear interpretation preserves and reflects isomorphism, proving the equivalence.

**Finite approximation.** For $`r\ge1`$ compare core vertices by their number of attached leaves truncated at $`b=r+2`$, counting infinity as $`b`$. Every finite pattern of edges and nonedges to previously specified core vertices is realized by infinitely many new vertices of each truncated color $`2,\ldots,b`$. Choose $`n`$ equal to that color, prescribe the positive old vertices in $`S`$ and the positive auxiliaries in $`P`$, and choose a later stage.

For the finite comparison structure take $`N`$ core vertices of each such color, with precisely the indicated finite leaf counts. Put independent fair edges in the core. The probability of missing any prescription on at most $`r`$ core vertices in any color is bounded by
```math
\sum_{a=0}^r (b-1)((b-1)N)^a 2^a(1-2^{-a})^{N-r}
```
for $`N>r`$, by excluding the specified vertices from the candidates. This tends to zero. Hence finite structures exist meeting every such prescription with a fresh vertex.

In an $`r`$-round game retain every chosen core vertex and also the parent of every chosen leaf. Match their induced graph and truncated colors, and maintain the actual equalities and parent relation of the chosen leaves. Each move requires at most one new core vertex. The extension property just arranged supplies it. Small leaf counts match exactly, and the saturated count exceeds the total moves. Therefore these invariants maintain a partial isomorphism throughout. By induction on formulas all $`C_X`$ and a common finite approximation agree through rank $`r`$. The case $`r=0`$ is immediate.

The tag translation of the linear lift preserves rank, so all $`H_X`$ have the same complete theory $`T`$, with finite regular approximations for each rank. The finite prescriptions can be checked on finite graphs and the existence proof guarantees termination of a search at any given rank. This proves decidability. Every model of $`T`$ has the first-order distance, triangle and extension properties. A fixed finite obstruction to three colors in one $`H_X`$ is asserted by an existential sentence. Every finite subgraph of any model embeds into that same $`H_X`$ by its existential diagram, so compactness of four-coloring gives the upper bound. This proves Theorem 9.

### Theorem 10. Elementary embeddability and split symmetry

In this same theory,
```math
X\hookrightarrow_{\rm ind}Y
\quad\Longleftrightarrow\quad H_X\preccurlyeq_{\rm emb}H_Y,
```
where the right side means there exists an elementary embedding. Lifts of input embeddings respect composition and identities. The restriction homomorphism $`\operatorname{Aut}(H_X)\to\operatorname{Aut}(X)`$ has a continuous group section in the pointwise convergence topologies. Elementary embeddability of countable models is a complete analytic quasi-order, and mutual elementary embeddability is a complete analytic equivalence relation.

**Proof.** Given an induced embedding, transport the stage tags recursively by taking images of their finite sets. Preserve leaf indices. This is an induced embedding of the expanded graphs preserving all actual leaf counts including infinity. For any finite starting tuple and any number $`r`$ of further rounds apply the preceding game including the starting parents. Increase the truncation threshold beyond the sum of the tuple length and $`r`$. The auxiliary vertices still realize every prescription over the finite retained core. Thus the tuple and its image have the same full type. The elementary map lemma lifts this embedding to $`H_X\to H_Y`$.

Conversely any elementary embedding descends through the linear interpretation to an elementary map $`C_X\to C_Y`$. Having at least $`k`$ leaf neighbors is first-order for each $`k`$. The conjunction over all $`k`$ need only be preserved one formula at a time. Thus old vertices map to old vertices and give an induced embedding. This procedure respects composition. For automorphisms the recursive lift is a section, continuous since each finite tag depends recursively on finitely many old vertices. Restriction is continuous too by choosing representatives of old vertices in the interpretation.

Finally elementary embeddability is analytic since a witnessing map is subject to countably many Borel formula checks. [Louveau and Rosendal, Theorem 3.1](https://homepages.math.uic.edu/~rosendal/PapersWebsite/CompleteAnalytic.pdf) give completeness for embeddability of countable combinatorial trees. An injective edge-preserving map between trees is induced, since any extra edge would close a cycle. Apply the displayed continuous reduction. Taking both directions yields completeness for analytic equivalence relations by regarding any such relation as a quasi-order. Only these last completeness identifications use that external theorem. $`\square`$
