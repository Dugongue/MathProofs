# Membership on every edge

We complete the [theorem](Theorem.md) using the global interpretation of displacements and labels from [Diagrams](Diagrams.md), and the auxiliary copy of the universe from [Variables](Variables.md). No variable bound is imposed in this part. The aim is to define two relations on unordered edges in the pure graph, with no parameter for a point of reference.

## Finite data for the orbit of an edge

The sides and matrix indices were recovered in [Switching](Switching.md). Every within-side edge is a matching edge, and all matching edges lie in one orbit by translations. Give these edges a single special record. For any cross edge, take the two projected indices $`x,y`$, allowing $`x=y`$. Read the four coordinate displacements of $`x+y`$ by the hyperplane test in the diagram construction. Use them as a list up to permutation of the four positions. The order of the two endpoints is immaterial.

The record uses only the atoms appearing in that list. More precisely for each displacement $`(S,F)`$ take the labels in $`S\cup\bigcup F`$. Expand each label into its finite tree and decoration data. A path vertex is specified by its source tree, projection and position. A pendant vertex is specified by its core vertex, path length and distance along the path. Expand a tree at its internal nodes and include all atoms of each point, set or binary relation leaf. This gives a set of atoms, the underlying domain of the record, since the list is finite, each support is a set and each expansion has set size. The empty displacement list of four zeros uses the empty atom domain and retains the cross-edge tag.

Two cross records are considered isomorphic if a bijection on these atom domains, transported through leaves, trees and decorations, carries the four displacements to one another up to a single coordinate permutation. An isomorphism extends to a graph automorphism on the two edges. Extend the atom bijection by the two swaps of the variable proof and use the coordinate permutation. Translate one projected endpoint onto the intended one, which also matches the other projection because the sums agree. Choose the global side exchange and bit flip to match that endpoint. The other endpoint then agrees by the cross adjacency rule. Conversely the automorphism descriptions of the two preceding constructions force exactly these transformations. Thus record isomorphism is equivalent to orbit equivalence.

## Comparing records inside the auxiliary universe

Here are details ensuring that describing these data does not presume an external naming of the atoms. Abstract records are ordinary sets, with a specified set domain playing the role of atoms. Use finite tags and the same rules for trees and decorations, and require that the domain is exactly the atoms used. This definition includes the special matching record. Every abstract cross record occurs up to isomorphism. Use its domain as actual atoms, its four entries as coordinate displacements from zero, and choose the two bits satisfying the cross rule. In particular no restriction on the four displacements has been silently added by passing to edges.

There is a first-order comparison of an actual edge with an abstract record in the auxiliary universe. We detail the witnesses.

1. Order the four interpreted directions temporarily and take the four actual displacements. For the actual labels in their supports take a set of labels containing them and closed under the following dependencies. From a pendant vertex include its attachment core vertex. From a projection path vertex include the source tree. From a tree include its children, and from leaves include the participating atom vertices. All these dependencies are definable in the recovered label graph using the path tests, projections, and positive tests on pairs of leaves. Such a closed set exists by taking the union of the individual expansions. One can require the least such set by quantifying over sets of labels.
2. In the abstract record use the corresponding closure of its supports. Require a bijection from the actual closure onto this abstract set preserving the four support structures, the roles, the dependencies with positions, and the exact unary and binary leaf contents on the participating atoms. These requirements are first-order comparisons. For example, for a relation leaf check for each ordered pair of atom vertices in the closure whether the corresponding nested pair is positive, and compare with membership of their images in the abstract leaf relation. For each displacement check both the unary vertex predicate and the binary edge predicate. Require the sort tags even on empty sets and relations.
3. To quantify that bijection, represent the abstract closure by a rooted code in the auxiliary universe. Its root children are actual point vertices in the recovered label graph and correspond bijectively to the abstract elements by collapse. All cross relations between sets of labels are available by the fresh-witness construction in [Diagrams](Diagrams.md). Use such a relation to those children and their descendant codes to read the abstract values. Thus a single set bijection suffices, with no quantification over class maps.

Preservation of the dependencies forces the map on all expanded labels by induction from the atom map. Conversely any record isomorphism induces such a bijection. This proves the comparison. For the matching record simply check the matching edge predicate. The temporary ordering is existentially quantified, so the test is independent of all choices.

## Set-valued invariants

Inside ordinary set theory, take for each abstract record the collection of all isomorphic records of least rank, allowing the four positions to permute. This is Scott's trick. The least rank can be sought up to the given rank, and the collection at the minimum is a nonempty set by Separation in a rank segment. These sets, called keys, are equal exactly for isomorphic records. Write $`\mathcal K`$ for the parameter-free definable class of keys. The comparison above and the definition in the auxiliary universe give a graph formula saying that an edge has a specified key. Hence equality of keys defines the required orbit relation without quantification over automorphisms.

There is a direct injection $`j:V\to\mathcal K`$. For a set $`a`$ take $`U`$ to be the transitive closure of $`\{a\}`$ and $`E`$ actual membership on $`U`$, with child first. Make a displacement whose vertex set consists of exactly three labels, the point leaf for $`a`$, the set leaf for $`U`$ and the relation leaf for $`E`$. Give it no edges. Take the cross record with this one nonzero displacement and three zeros, and let $`j(a)`$ be its key. Isomorphic records match all three sorts and so give a rooted isomorphism of the membership diagrams, proving equality of the original sets by collapse. This includes the empty set. On just these orbits the rooted data already give the universe.

To include **all** other orbits define
```math
P=\{j^n(a):n\in\omega,\ a\notin\mathcal K\}.
```
This is a first-order class definition using finite sequences. Put $`b(a)=j(a)`$ on $`P`$ and $`b(a)=a`$ elsewhere. Non-keys lie in $`P`$, and $`j[P]\subseteq P`$, so the two branches land in $`\mathcal K`$ with disjoint images. Both are injective. A key outside $`P`$ is fixed, and a key in $`P`$ occurs at a positive iterate and has its preceding iterate as preimage. This is a definable Cantor–Bernstein bijection from $`V`$ to $`\mathcal K`$.

Let $`L(e,a)`$ mean that the edge $`e`$ has key $`b(a)`$, evaluated in the auxiliary universe. Equality of edge values is equality of keys. Define membership by
```math
\operatorname{Mem}(e,f)
\quad\Longleftrightarrow\quad
\exists a\,\exists c\
\bigl(L(e,a)\land L(f,c)\land a\in c\bigr).
```
The quantified variables on the right are auxiliary codes. Their equality, membership and the key comparison have already been defined independently of this last relation. Substitution thus gives first-order graph formulas with only the four endpoint variables free. Each edge has a unique value up to auxiliary equality, and all sets occur. This proves the asserted parameter-free interpretation. Every orbit meets the star of every vertex by transitivity, with the formulas still evaluated in the ambient graph.

Single vertices cannot replace edges. Any nonempty parameter-free unary domain is the whole vertex class by transitivity. Its quotient still carries a transitive action, while every automorphism of membership fixes each set by set induction. Thus the length of two representatives per edge, measured in graph vertices, is optimal.

## Fixed finite tuples

For any fixed positive tuple length retain the equality patterns of the side and bit coordinates separately. For each entry after the first take the four index displacements from the first. Use the combined record up to one common permutation of directions and one common atom bijection. The same support comparison tests isomorphism. The bijection extends as before, and translation, side exchange and bit flip can align the first entry and therefore all entries. This proves that orbit equivalence of vertex tuples is first-order definable for each fixed length.
