# Rigid orbital diagrams from local extension

AI-assisted informal proofs. These are sufficient conditions for a reduction to rigid graph isomorphism. They leave open unambiguous verification of nonisomorphism even on rigid graphs.

Let a colored graph have supplied exact automorphism group $K$. Its orbitals are the orbits on ordered vertex pairs. Give each orbital a node marked with the endpoint colors, equality flag and adjacency flag. Add the ternary relation

$$
T(R,S,U)\iff \exists x,y,z\quad (x,y)\in R,\quad (x,z)\in S,\quad (y,z)\in U .
$$

Allow repetitions. There are at most $n^2$ nodes and at most $n^3$ realized relation tuples. Pair orbits are found by generator traversal. The diagonal orbitals identify the vertex orbits. The first diagonal endpoint of $R$ is the unique diagonal $D$ with $T(D,R,R)$, and the second has $T(R,R,D)$. Transposition is determined by $T(R,D,R^\top)$ for the first endpoint $D$.

## A polynomially testable condition

For each vertex orbit $O$ take all nonempty sets

$$
R(x)=\{z:(x,z)\in R\}\subseteq O
$$

over vertices $x$ and orbitals $R$ with second endpoint $O$. Require that every pairwise intersecting subfamily have common intersection.

This Helly condition is polynomially testable. For every triple of distinct points of $O$, intersect all sets containing at least two of them. These sets are pairwise intersecting, so an empty intersection refutes the condition. Conversely take a minimal pairwise intersecting family with empty intersection. It has at least three members. For each of the first three members take a point common to all the others. These points are distinct, and each member contains at least two of them. The triple test detects failure.

## Theorem

On pairs satisfying the condition, the two diagrams are rigid and isomorphic exactly when the graphs are isomorphic. Every diagram isomorphism lifts to a graph isomorphism.

Indeed a graph isomorphism conjugates the exact groups and induces a diagram map. Conversely fix a diagram isomorphism. Extend a partial map of vertices preserving the prescribed orbital of every ordered pair. To add $z$, use the required target orbit for its diagonal label. For every earlier $x$ with image $x'$ require the new image to lie in $S(x')$, where $S$ is the prescribed image of the orbital of $(x,z)$. Each such set is nonempty by transitivity on the first endpoint orbit. Any two intersect, since the ternary relation supplies a realizing triangle and a target automorphism moves its first ordered pair to the already chosen pair. The Helly condition supplies a simultaneous choice. Transposition gives the reverse constraints, and the equality flag ensures injectivity. This works from the empty map as well.

Equal vertex counts now give the desired bijection. Include the vertex count in the diagram, or handle unequal sizes separately. For a self-map the lift belongs to $K$, hence fixes every orbital setwise. The diagram map was the identity.

Encode the relation by one node per realized triple, with three position-colored incidence nodes to the arguments. Keep the orbital nodes distinguished by role and color. The extension to these nodes is unique even for repetitions. Private paths of lengths $1,2,3+c$ at each vertex of positive color $c$ remove colors without adding symmetry. All palette names must agree across inputs. This gives ordinary rigid graphs.

See [cyclic actions and an extension criterion](Cyclic.md) for a class with no bound on the number of orbits or on the size of a global base.
