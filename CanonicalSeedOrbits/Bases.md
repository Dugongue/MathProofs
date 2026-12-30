# A reduction using orbits of irredundant bases

An ordered irredundant base of a permutation group $G$ successively decreases the pointwise stabilizer strictly and ends when it is trivial. For the trivial group use the empty tuple. Write $r(G)$ for the number of $G$-orbits of such bases of all lengths. See [Cameron and Fon-Der-Flaass](https://research-portal.st-andrews.ac.uk/en/publications/bases-for-permutation-groups-and-matroids/) for background on irredundant bases.

## Theorem 3

Fix a polynomial bound on $r$ for both input groups. Isomorphism of graphs on this promise is smart polynomial-time Turing reducible to rigid GI, even without generators. With exact groups supplied one many-one reduction suffices. Thus the negative unique-certificate question on this domain is equivalent to that for rigid graphs, assuming the bound is at least one.

### One copy per orbit

Given generators, branch at a tuple over the nonsingleton orbits of its pointwise stabilizer, choosing the first point in each. Exactly these choices decrease the stabilizer. By induction on prefixes each orbit of irredundant bases appears once at the leaves. Every node extends to a leaf and depth is at most $n$, so there are at most $(n+1)r(G)$ nodes.

Take one connected copy of the graph for each leaf, with the tuple individually colored in order. Keep the original colors as part of the labels, and include the tuple length on a fresh-colored universal vertex. Each component is rigid. Distinct components on one side cannot be isomorphic since such an isomorphism would identify two base orbits. Thus their disjoint union is rigid. An original isomorphism gives a bijection on the two orbit families and maps the unions isomorphically after adjusting each representative by a target automorphism. Conversely any component match gives an original isomorphism. Encoding colors by three paths as in [Theorem 1](README.md) preserves rigidity.

### Removing the generators

If $H$ is obtained by fixing some points, delete from the pin sequence every step that did not decrease the current group. The resulting irredundant prefix $T$ has stabilizer $H$. Prepending $T$ to any irredundant base of $H$ gives one of $G$. Two such concatenations in one $G$-orbit must be identified by an element fixing $T$, hence by $H$. Consequently $r(H)\le r(G)$.

The two-pin procedure in Theorem 1 can now use the supplied-group construction at every step, keeping colors on the original vertex set until the rigid union has been formed. All queries after a correct prefix are on rigid pairs and the same polynomial bound controls their sizes. Rigid isomorphisms are unique, so unambiguous negative certificates on rigid pairs give a unique transcript. The converse includes rigid inputs.

In the natural action of $S_n$ the base length is $n-1$ but $r=1$. Thus the argument covers actions beyond [constant base size](../IsomorphismOnOverlaps/Rigid.md). It does not bound $r$ in general. For independent swaps of $m$ disjoint pairs, every ordering of the pairs gives a different base orbit, so $r=m!$.
