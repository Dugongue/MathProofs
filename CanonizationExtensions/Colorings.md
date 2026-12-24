[Proof guide](README.md)

# A symmetry-preserving passage from clauses to colorings

Each clause has three distinct unordered occurrence positions incident with signed variables. Repeated literals, repeated clauses and unused variables are allowed. Isomorphisms biject the variables, clauses and positions preserving signs and incidence. Write $`I(\varphi)`$ for the simple bipartite variable-clause incidence graph.

## Theorem

There is a linear-size assignment $`\varphi\mapsto G_\varphi`$ to connected uncolored simple graphs with the following properties.

1. Restriction gives bijections of isomorphism sets, compatible with composition, between the graphs and the formulas. The inverse bijection is explicit.
2. Proper 3-colorings are naturally the product of the satisfying assignments and the six palette bijections. Formula relabelings operate on the first factor and color permutations on the second. Quotienting by color permutations preserves the entire formula group action and the stabilizer of each assignment.
3. If $`I(\varphi)`$ excludes a subdivision of $`K_h`$, then $`G_\varphi`$ excludes one of $`K_{\max(h,131)+3}`$. Conversely $`I(\varphi)`$ is a minor of $`G_\varphi`$.
4. Subject to the [graph canonization theorem](../SharpGraphCanonization/Audit.md), the formula, or the formula with a given assignment, has a canonical copy and full labeling coset in $`2^{O(\log^2(h+2))}N^{O(1)}`$ time for written size $`N`$.

The size constant is large. Parsimonious 3-coloring reductions are classical, including [Barbanchon, 2004](https://doi.org/10.1016/j.tcs.2004.02.003). We prove the simultaneous symmetry, extension and subdivision assertions using projectivity of complete graphs.

## The local graph

On $`D^m`$, $`D=\{T,F,B\}`$, join words differing in every coordinate, $`m\ge1`$. Its adjacency matrix over the reals is the tensor power of that of $`K_3`$, with degree $`2^m`$ and least eigenvalue $`-2^{m-1}`$. The least eigenspace is the sum of the spaces of mean-zero functions of one coordinate. Subtract the density $`\alpha`$ of an independent set from its indicator. The indicator has adjacency quadratic form zero, so

```math
 0\ge 2^m\alpha^2-2^{m-1}\alpha(1-\alpha).
```

Thus $`\alpha\le1/3`$. Equality requires a constant plus a sum of functions of one coordinate. At most one summand can vary since two independent positive increments produce at least three values. Maximum independent sets are therefore exactly coordinate fibers. Disjoint fibers use the same coordinate, so a proper 3-coloring is a projection followed by a palette permutation. Automorphisms permute the coordinate partitions and then the three values in each. The intersections of fibers determine every word. After fixing the three constant words pointwise only coordinate permutations remain.

For a clause let $`R`$ be the seven maps from its positions to $`\{T,F\}`$ other than the constantly false one. In the word graph $`D^R`$ identify the constant words with the palette triangle and use the three evaluation words $`p_i(r)=r(i)`$ as ports. These are distinct nonconstant words adjacent to $`B`$. With the palette fixed there is exactly one extension for each allowed triple and none for the forbidden triple. A permutation of ports extends uniquely to an automorphism fixing the palette by relabeling the seven truth patterns. A coordinate permutation fixing all ports fixes each truth pattern since the three entries distinguish it.

## Construction and recognition

Use one palette triangle. Each variable has a vertex adjacent to $`B`$. Attach each word graph along exactly the palette. Connect each port to its variable by a private path of length two for a positive occurrence and three for a negative occurrence. Join all internal path vertices to $`B`$. Relative to the palette the endpoints are Boolean, so the path has a unique extension precisely for equality in the positive case and inequality in the negative case.

At each variable attach three private pendant paths of lengths $`1,2,3`$. At $`T`$ attach four of lengths $`1,2,3,4`$ and at $`F`$ five of lengths $`1,2,3,4,5`$. Join every new vertex on every pendant path to $`B`$. These paths extend uniquely. Count coincident palette edges just once. This graph is connected even with no clauses or no variables. The local extension rules prove the coloring assertion.

The unique common neighbor of all degree-two vertices is $`B`$. The terminals of the pendant paths have no other common neighbor, and all other vertices have degree at least three. Delete $`B`$ for the next steps. Word vertices now have degree at least $`127`$. Every variable has degree at least three. Follow each leaf through degree-two vertices to the first vertex of degree at least three. The numbers of tails distinguish variables, $`T`$ and $`F`$. Distinct lengths prohibit permutations of tails at one vertex.

The remaining chains through degree-two vertices connect variables to ports, with lengths recovering the signs. Delete the internal vertices of these chains, all tails, variables and remaining palette vertices. Each remaining component is one clause with its constants removed. Indeed the ordinary one-coordinate-change graph on nonconstant words of length seven is connected. Keep a pair of unequal entries fixed and set two temporary entries to $`T,F`$ outside both this pair and positions one and two. Use that temporary pair to set the first two entries to $`T,F`$, then set the remaining entries to $`T`$. Two words differing in one entry have $`2^6`$ common neighbors in the word graph, at most three constant. Replacing each one-coordinate step by a two-edge path proves the required connectivity.

Restoring the palette to each component recovers its word graph. Thus graph isomorphisms induce formula isomorphisms and conversely each formula isomorphism extends uniquely by the port rule and the lengths of all paths. This includes exchanges of identical occurrences.

## The subdivision bound

Outside the palette and variables every vertex has degree at most $`129`$. Delete the palette. In a subdivision of $`K_q`$ for $`q\ge131`$ every branch vertex must be a variable. Between two successive variables on a subdivided edge, the path passes through one clause by two distinct occurrence paths. Tails cannot be used. Two passages anywhere in the subdivision cannot use the same clause since that would require four distinct occurrence paths. Replacing every passage by its two incidence edges therefore gives a subdivision of the same clique in $`I(\varphi)`$. This also works when a subdivided edge passes through other variables internally.

Deleting three vertices from a clique subdivision costs at most three branch names. For a deleted internal vertex discard one endpoint of its subdivided edge, and for a deleted branch vertex discard that vertex. This proves the claimed bound upon restoring the palette. Conversely contract each clause interior and contract the occurrence paths toward it after deleting the palette and tails. Suppressing duplicate edges gives the incidence minor.

Canonize the graph and apply the recognition rules in the resulting order. Variables and clauses can be numbered by their vertices and the least vertices of their components, and positions by their ports. Restriction gives the full group. For an assigned formula give each variable its truth value as an additional vertex color. The procedure canonizes a specified assignment without choosing a satisfying assignment from a bare formula.
