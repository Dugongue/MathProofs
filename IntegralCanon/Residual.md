# Finishing canonization when coordinates collide

The [coordinate proof](Coordinates.md) canonizes sets of distinct words. Here we first allow large classes of vertices with identical words. We then show why no fixed bound on the primary ranks, by itself, makes individual signatures separate all graphs.

## Canonical ordered cells from partial signatures

Compute the retained coordinates and local standard alphabets exactly as in the coordinate proof, including the simultaneous generating refinement. Include intrinsic vertex colors as a coordinate with trivial action. For each distinct word attach one more symbol, its vertex multiplicity. This is an ordered alphabet with trivial action. Canonize the resulting set of words by [the sparse lemma](Sparse.md), retaining the stabilizer of the output.

When that stabilizer acts trivially on the occupied words, their lexicographic order gives an intrinsic ordered partition of the vertices. Indeed any two choices of transport to the output differ by the stabilizer and hence agree on the cells. The test only requires checking the computed generators. One may use any other intrinsically ordered partition as well, for instance stable vertex colors obtained by iteratively sorting the old color and the multiset of neighbor colors. The following theorem needs just such a partition.

**Theorem.** Fix integers $`b,c\ge1`$. The following polynomial-time tests on an intrinsically ordered partition suffice for polynomial-time canonization.

1. In each cell some ordered list of at most $`b`$ distinct vertices, individualized by separate colors, gives stable refinement inside that cell whose final color classes consist of interchangeable vertices of the colored induced subgraph.
2. For every two cells the bipartite adjacency matrix between them has orbit size at most $`n^c`$ under the product of the two internal color-preserving automorphism groups.

The tests allow internal groups larger than every polynomial and impose no commutativity condition. They concern the orbit of each individual matrix. They require no simultaneous transporter as input.

### Local orders

Try all the lists in the first test. Use a deterministic color order in refinement, keeping the old color in each new signature, so that singleton marks and the resulting cell order correspond under every marked isomorphism. In each successful run any order inside an interchangeable final class gives the same ordered colored graph. Record the ordered adjacency matrix, original colors, the mark positions in order and the ordered final class sizes, with the length of the list. Choose the least successful record. It is intrinsic, and removing the auxiliary data gives a standard local colored graph.

Fix a realizing map temporarily. To generate the automorphism group in standard positions, take the relative permutations to one map from every minimizing list, together with all within-class transpositions for the fixed minimizing list. All are automorphisms of the underlying colored induced graph. Conversely every automorphism carries the fixed list to a minimizing list and transports its final classes in order. After composing with the corresponding relative map only within-class permutations remain. This proves generation, and all lists and maps used have polynomial total size for fixed $`b`$.

### Global compatibility

Transport all cross matrices by the fixed local orders. Initially the remaining group is the product of the local groups acting on disjoint position sets. Process cell pairs in their intrinsic order. At each step compute the orbit of the current matrix under the remaining group by generator traversal. It is a subset of its original product orbit up to the chosen transports, so it never exceeds $`n^c`$. The second test itself uses the original product group and may stop after discovering $`n^c+1`$ matrices.

Choose the lexicographically first matrix in this orbit and apply a transporter to the entire data. Restrict the group to the stabilizer of this matrix by the orbit and sifting operations of [the sparse proof](Sparse.md). Iterating is polynomial since the degree is $`n`$, every intermediate list compresses to at most $`n^2`$ generators and there are fewer than $`n^2`$ matrices to fix. Inductively the remaining choices are precisely the translates of the current data by the current group. All initial choices of local orders differ by the product group, so the final matrix is canonical. The final stabilizer gives the automorphism group in these coordinates.

One may also run the tests after every marking of a fixed number of vertices and minimize successful outputs after removing the marks. Thus only one successful marking is needed.

## A lower bound on the ranks needed for separation alone

For each fixed $`r`$ and $`b`$, there are graphs on which no intrinsic ordered list of abelian coordinates of primary ranks at most $`r`$ separates the vertices, even up to interchangeable twins, after any $`b`$ vertex marks. This statement places no bound on the length of the list or on the orders of the abelian groups. It concerns coordinates transported individually by group isomorphisms as in the coordinate theorem. In particular it applies to primary projections of much larger groups.

Take the graph on two-element subsets of an $`m`$-element set with adjacency given by intersection of distinct subsets. At least $`h=m-2b`$ underlying elements are untouched by the marks. Their alternating group acts on the marked graph. Take $`m`$ so large that $`h\ge 5`$ and $`h\ge4(r+1)`$.

In each coordinate replace the group by the subgroup generated by the occupied values. On this subgroup the action induced by each graph automorphism is unique, since its effect on the generators is prescribed. Thus even if the coordinate data only require existence of compatible maps, they give a genuine group action there. Each primary subgroup $`P`$ has rank at most $`r`$. The kernel of
```math
\operatorname{Aut}(P)\longrightarrow \operatorname{GL}(P/pP)
```
is a $`p`$-group. Indeed its elements are exactly $`1+u`$ with $`u(P)\subseteq pP`$. Each such $`u`$ is nilpotent by iteration, so $`1+u`$ is invertible, and the number of such $`u`$ is a power of $`p`$.

The simple nonabelian group $`A_h`$ cannot embed in $`\operatorname{GL}_r(\mathbb F_p)`$. If $`p\ne2`$, take $`r+1`$ disjoint double transpositions. If $`p=2`$, take $`r+1`$ disjoint three-cycles. They generate an elementary abelian subgroup of rank $`r+1`$ at a prime different from $`p`$. Over the algebraic closure its images are commuting diagonalizable matrices and hence simultaneously diagonalizable. The corresponding group of diagonal matrices of that exponent has rank at most $`r`$. This contradicts injectivity. By simplicity the induced action on $`P/pP`$ is trivial, and then so is the action on $`P`$ by the kernel observation. This holds at every prime and coordinate.

It follows that all pairs of untouched elements, a single alternating-group orbit, have identical coordinates and intrinsic colors. These vertices are not interchangeable twins. For instance the pairs $`\{1,2\}`$ and $`\{1,3\}`$ have different adjacencies to $`\{2,4\}`$ on four untouched elements.

This example admits a direct canonical form despite the failure of separation. To recognize these graphs for $`m\ge5`$, every four distinct pairwise intersecting pairs have a common endpoint, since a triangle admits no fourth pair meeting all three. The common **closed** neighborhood of such a four-clique therefore recovers the full star at the common endpoint. Enumerate the distinct stars this way. Check that every vertex lies in exactly two stars, every pair of stars specifies exactly one vertex, and adjacency is precisely sharing a star for distinct vertices. Passing these tests gives the standard graph on all unordered pairs, canonically specified by the number of stars. Thus the obstruction is specific to trying to separate individual vertices by low-rank coordinates. Canonizing the incidence geometry can succeed independently.
