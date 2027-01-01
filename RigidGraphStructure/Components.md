# Comparing components with a common permutation of names

A name may occur in arbitrarily many places. One permutation must act on every occurrence. In particular, comparing components separately with independent permutations of their names would be unsound.

## 1. The assembly rule

Let $K$ act on a finite set of names. It may retain other coordinates on which it acts faithfully in combination. Allow an initial coset of identifications of the two naming systems, by first pulling the target back along a representative. Each side carries an unordered list of disjoint components. A component here is one piece of the specified decomposition. A component has internal relations, names on its vertices and possibly auxiliary data involving the name set. Once the names are aligned, comparison consists of independent component bijections. Components can have equal types and unrestricted internal automorphism groups.

**Proposition 1.** Suppose complete comparison of any specified pair of components, returning the full coset of joint maps on names and component vertices, is available. Suppose also that the multiset problem of [Cosets](Cosets.md) is available for $K$. Then complete comparison of the lists, including the joint group on names and vertices, has polynomial overhead and polynomially many calls to these operations.

**Proof.** Project each pair comparison to $K$. The resulting cosets identify exactly when two components have the same type up to motion of the names. Here a type means an isomorphism class with the names held fixed. The right action is renaming. The projection of a self-comparison is the stabilizer of its type. Thus the encoding in the first paragraph of [Cosets](Cosets.md) applies to the two lists of types, including their multiplicities. No canonical labeling of the components is required.

For a matching name permutation, the possible component pairings amount to independent bijections within matched types of equal multiplicity. For each chosen pair lift the permutation to a component comparison by membership with generator lifting in the projection. These lifts provide a representative, and the same procedure lifts each generator of the projected self-group. For the kernel use the internal groups with names fixed and exchanges of identical components via fixed-name isomorphisms and their inverses. Such exchanges generate every permutation of the copies, after which the remaining action is internal. This proves completeness even if a component or the list has no symmetry. $\square$

## 2. A comparison for a specified pair

Here are two parameter regimes. Use explicitly given permutation groups throughout.

* In the classical case $K$ is a subgroup of a product of groups of bounded order. Fix a constant branching bound $b$.
* In the second case $K$ is as in [Cosets, Corollary 3](Cosets.md), including a fixed transport series at parameter $t$. Allow $b\le t$. Use [Transport](../RigidGraphComparison/Transport.md) with its stated dependencies.

Use a directed auxiliary relation on each component. Each vertex has a primary name in the common set. For every vertex $x$ and name $a$, there are at most $b$ outgoing neighbors of $x$ bearing $a$. There can be arbitrarily many names. Suppose that at most a fixed number $r$ of starting vertices together reach the entire component along directed paths. Allow all additional relations of fixed arity on the component and the common parameter set, including dense ones. The direction and name conditions concern only the auxiliary relation. All these data must be carried under comparison.

**Proposition 2.** The comparison required by Proposition 1 can be performed in polynomial time in the classical case. In the second case its time is $2^{O_s(\log^2(t+2))}L^{O_{s,c,r}(1)}$ for fixed arity, with the parameters of Cosets, Corollary 3.

**Proof.** Find a reaching tuple in the source by trying all tuples of length at most $r$. Take distinct starts. Try all ordered images of this tuple. For fixed images use the layers of directed distance from the starting set. Begin with the prescribed tuple map and the group on names. Impose the primary names and all relations restricted to these vertices and the parameter set by string tests. Relations with several sorts use disjoint tagged tuples. A map inconsistent with any layer size is discarded.

Given a matched prefix, take slots $(x,a)$ for vertices $x$ of its last layer and all primary names $a$. Impose as a string the number of outgoing neighbors of name $a$ in the new layer. Each slot now has a matched size at most $b$. Introduce separate copies of its new neighbors, one occurrence for each incidence. Extend the coset to the copies by all independent bijections in matched slots. This is effective by arbitrary lifts of generators and generators of the internal symmetric groups. Impose as a binary string the equivalence relation that identifies occurrences of the same vertex. Every new vertex occurs since it lies at the next distance. Pass to the induced map on the classes, retaining all the earlier actions. Test the primary names and all the original and auxiliary relations on the enlarged prefix. A true extension preserves every test, and the occurrence construction includes its lift. Conversely the final predicates check the actual relations. At every stage one has a full coset for the imposed data.

The kernel over the original names and other parameter coordinates has all composition factors embeddable in $S_{\max(5,b)}$. This follows by induction from the internal symmetric groups, passage to subgroups and passage to images. The quotient is a subgroup of the initial $K$. Thus in the classical case [Luks's color automorphism algorithm](https://doi.org/10.1016/0022-0000(82)90009-5) applies. In the second case the entire kernel needs just one extra bottom term of the series in Transport. It can be computed by fixing the original parameter coordinates. There is no factor in the series length per distance layer. For transporting a string between two domains always pull one back by the current representative, then lift through the explicit action, keeping the kernel.

Finally combine all successful tuple trials. With a fixed representative of the union, take each trial's source subgroup and each trial representative followed by the inverse of the fixed representative. These elements generate the source group since the trials exhaust the transporter and each relative map is a self-map. Empty components can be handled by their parameter data alone. $\square$

The large kernel groups in Proposition 1 never need to satisfy the series test. They appear only **after** comparing the lists. A component group recovered by forgetting the starting tuple could already have large composition factors.

## 3. Movable color classes

For example, supply a graph with a named partition and a permissible name group $K$ as above. Suppose that for every ordered pair of cells $C,D$, the block on $C\times D$ is within $b$ exceptions **in each row** of a constant bit for that block, with the same bit on the transposed block. Include the diagonal as zero. One may supply an equivariant bit rule or use the following convention. Choose the bit minimizing the maximum number of exceptions in any row or column, breaking ties in favor of zero. Transpose preserves the rule.

Impose the bits as a string on ordered cell pairs and the cell sizes on names. Toggle the indicated blocks. The exception relation is symmetric, with loops permitted. Its connected components have one reaching start each, and each vertex has at most $b$ exceptional neighbors in **each** cell. Use Propositions 1 and 2. This computes all joint comparisons, even for unbounded total degree in the exception graph. If a name group is first restricted by the string tests it remains a subgroup of the original product, so the same coset algorithms apply.

One can reserve an arbitrary set of vertices already represented in the parameter action. Test their induced graph there and carry all edges from a component to those vertices as extra relations in Proposition 2. There is no exception bound on those edges.

More generally take any equivariant reference matrix on the names and any equivariant partition into components such that the original adjacency between different components equals that matrix on the corresponding names. Inside each component one may retain the entire original adjacency, regardless of density, if a reaching relation as in Proposition 2 is available. Include the reference matrix in the name tests. When these structures are extracted invariantly, every graph isomorphism preserves them. Conversely the compared data recover every adjacency bit.

For comparison, [Schweitzer](https://arxiv.org/abs/1411.1977) treats bounded generalized color valence with fixed colors. The common permutation of the names and its interaction with unboundedly many components are the issues here. No claim is made that arbitrary color permutations are covered.
