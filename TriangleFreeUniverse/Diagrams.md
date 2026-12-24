# Local and global recovery of the label graph

Use the [matrix interpretation](Switching.md) on $`A=B^4`$. We give two constructions. The first saves variables for a sentence translation. The second compares arbitrary representatives without fixing an origin.

## Lines and the local construction

Alignment is available on any two indices by using representatives on the same side in the preceding test. Equivalently in the matrix use three distinct common $`M`$-neighbors. For aligned distinct $`x,y`$, the points aligned with both are exactly their full line. Otherwise three nonzero steps in three distinct directions would sum to zero, contrary to independence. The line is a coordinate line precisely when all its points are $`M`$-incident with $`x`$. Indeed $`D_0\ne B`$, since an edge of $`R`$ with empty vertex set is not a diagram.

Fix an arbitrary index $`p`$ temporarily. The distinct indices $`M`$-incident with it along its diagonal are exactly
```math
p+(d,d,d,d),\qquad d\in D.
```
On these representatives the relation $`M`$ is compatibility of diagrams, meaning $`d+e\in D_0`$. All we need locally is this binary relation. We give a four-variable recovery of $`R`$ in it, with $`p`$ outside this budget.

Two diagrams are compatible precisely when any connected component of the first and any connected component of the second are identical or have disjoint vertex sets. At every shared vertex the vertex cancels, so all its incident edges must agree. This propagates along finite paths and suffices as well, since no edge survives with an endpoint that cancels. Isolates count as components.

Write $`K(d)`$ for the diagrams in $`D`$ compatible with $`d`$, including itself. Then
```math
d\preceq e\quad\Longleftrightarrow\quad K(e)\subseteq K(d)
```
means that every component of $`d`$ occurs in $`e`$. The component condition immediately implies the inclusion. Conversely $`e`$ itself tests compatibility. A missing component of $`d`$ must therefore be disjoint from $`e`$. Join one of its points to a fresh label by an allowed edge of $`R`$ outside $`e`$ and with the fresh endpoint also outside $`d`$. This single-edge diagram is compatible with $`e`$ and incompatible with $`d`$.

The minimal elements of this order are connected diagrams. On these elements compatibility together with inequality means disjointness. Reverse containment of the families of disjoint connected diagrams gives inclusion of vertex sets, witnessed in the failure case by a singleton diagram in the difference. Minimal vertex sets for this preorder are singletons, each represented by exactly one diagram. These are the labels. For a connected diagram the test that it contains a given label is the vertex-set comparison just obtained. Two distinct labels are adjacent in $`R`$ exactly when some connected diagram has precisely those two labels as its vertex set.

Here is the variable count. The two comparisons each use the two inputs and one test diagram. Minimality uses its input and a second variable with binary comparisons. The last test takes the two labels, a connected diagram, and a universally quantified label for the assertion that there are no others. All are formulas with at most four names in the compatibility structure. Relativizing to the diagonal neighborhood adds $`p`$. Matrix tests such as alignment and the coordinate-line test use at most five names on their own and shadow unused names locally. Thus every four-variable sentence about $`R`$ lifts to a five-variable sentence about $`G`$ by existentially binding $`p`$. Every $`p`$ works.

## All directions at once

We now work without a variable bound. A coordinate line is coded by two distinct points on it, with the foregoing definition of its point set. Write $`J`$ for the graph of coordinate steps on the indices. Parallelism of coordinate lines is definable. In an induced four-cycle of $`J`$ opposite edges have the same direction, because each changed coordinate must change at least twice and chords exclude using only one coordinate. Take as one move between lines the occurrence of edges on them as opposite sides of such a square. Parallel lines are joined by at most three moves, changing their other three fixed coordinates in turn. This gives exactly the four directions as a quotient.

For a given direction its hyperplanes of constant coordinate are the equivalence classes of reachability by at most three steps in other coordinate directions. Four hyperplanes of different directions meet in exactly one point. All these tests are bounded first-order conditions. Directions may be quantified over in temporary lists without naming an ordering of them.

A pair of hyperplanes of one direction has displacement the sum in $`B`$ of their coordinate values. This is zero exactly for coincident hyperplanes. Choose one pair per direction. Between the intersections of the four first and four second hyperplanes there is a nonidentity diagonal $`M`$-step precisely when all four displacements coincide and belong to $`D`$. Thus a hyperplane pair represents a member of $`D`$ if it participates in this test. Two such pairs of different directions represent the same value exactly when they can be completed to a successful test. Two of the same direction are compared via a third pair of a different direction.

Every $`t\in B`$ is the sum of two members of $`D_0`$ by the decomposition in [the matrix proof](Switching.md). To compare arbitrary pairs, split each by an intermediate hyperplane of its own direction into two steps in $`D_0`$ and demand equality of corresponding steps. Correctness follows by addition, and any prescribed decomposition can be used starting at any hyperplane. This gives the whole group $`B`$ as a quotient, with addition represented by three successive hyperplanes of one direction and the three differences between them. It also recovers $`D_0`$.

We can now apply the compatibility construction globally in this copy of $`B`$. It gives $`R`$ without a parameter. Membership of a label in a diagram is membership in some component, and the edgeless diagrams are those with only singleton components, including zero. Thus all sets of labels are available.

## Reading arbitrary displacements and comparing supports

For $`t=(S,F)`$ read $`S`$ as the symmetric difference of the vertex sets in any decomposition into two diagrams. For distinct labels $`x,y`$,
```math
\{x,y\}\notin F
\quad\Longleftrightarrow\quad
t=d_1+d_2+d_3
```
for some diagrams with $`x`$ absent from $`d_1`$, $`y`$ absent from $`d_2`$, and $`d_3`$ edgeless. No edge $`xy`$ can survive such a sum. Conversely assign all edges avoiding $`x`$ to the first diagram and the rest to the second, using their endpoints. The latter edges avoid $`y`$. Correct the vertex set by the edgeless summand.

All binary relations between sets of labels are available, even with overlap. Take a disjoint fresh witness set with one label per ordered pair, joined in $`R`$ to every label of the two domains. Use two diagrams to join each witness respectively to the first and second entry. A common witness tests the relation, including loops. Conversely any such presentation yields a set relation. In particular one can quantify bijections between sets of labels.

## Automorphisms

Any automorphism of the matrix permutes the directions, acts on the globally recovered labels by an automorphism of $`R`$, and acts on displacements by this relabeling by the entry tests. These actions on labels and their inverses send sets to sets by the edgeless diagrams. Undo the direction permutation, the simultaneous relabeling in all four coordinates and a translation. The resulting automorphism fixes zero and each direction and preserves every displacement. Each zero hyperplane is fixed, and all its parallels are determined by their displacements from it. Hence every index is fixed. Conversely all the transformations just used preserve $`M`$. This classifies the matrix automorphisms and, by the matrix proof, the graph automorphisms.
