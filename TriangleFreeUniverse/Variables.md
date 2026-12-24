# The exact jump from four to five variables

The [diagram interpretation](Diagrams.md) works for a broad class of label graphs $`R`$. Here we specify one such graph. Its labels encode points, sets of points and arbitrary binary relations, together with finite ordered binary trees over these objects. The trees permit a single variable to carry a finite assignment. The membership relation of the ambient universe is never used between two points.

## The label graph

Use the class of all sets as points, treated as distinct atoms for this construction. The three kinds of leaves are a point $`a`$, a set $`U`$ of points and a set $`W`$ of ordered pairs of points, with separate tags even for coincident underlying sets. Include every finite ordered binary tree over such leaves, including leaves themselves. Each internal tree has a left and a right projection to its immediate subtrees. Give the trees five colors according to the three leaf kinds and the following two kinds of internal node. Color an internal node positive if it is of either form
```math
(a,U)\ \text{with }a\in U,\qquad ((a,b),W)\ \text{with }(a,b)\in W,
```
with the indicated leaf tags. Give all other internal nodes the remaining color. Here a set leaf records a collection of atoms and a relation leaf a collection of pairs. An arbitrary permutation of the atoms transporting sets both ways preserves these tests when applied to the collections too.

Make an undirected graph $`T`$ as follows. Keep the tree vertices. For each of the two projections from a tree $`t`$ to a child $`u`$, use a path
```math
t\;-\;p\;-\;q\;-\;u
```
with new private internal vertices, colored by their positions and the chosen projection. There are thus nine colors in all on the core of tree and path vertices. Use the listed order for the leaf colors, then positive and other internal nodes, then the two positions on the left path followed by the two on the right. At a core vertex of color $`j\in\{1,\ldots,9\}`$ attach three otherwise disjoint pendant paths of lengths $`1,2,j+2`$. These are all the vertices and edges of $`T`$, using ordinary finite tags for the data. Take $`X`$ to be its vertex class and $`R`$ its simple complement.

This graph satisfies the freshness condition of the [construction](Theorem.md). For any set of forbidden vertices take atom labels outside all the atom data involved, indexed by the required set via fresh rank tags. The length-one tips attached to these atom vertices are distinct, and their only $`T`$-neighbors are their private core vertices outside the forbidden set. Thus in $`R`$ they form a clique joined to the forbidden set.

The core is defined in $`T`$ by having at least three neighbors. The lengths of its pendant paths recover its colors. For a fixed length check the existence of a walk starting there, with internal vertices of degree two and final vertex of degree one, excluding immediate reversals. After the first step into a pendant path there is no further choice. These are four-variable definitions. Degree at least three needs the tested vertex and three witnesses. For the length check keep the previous and current vertex and quantify the next, rebinding earlier names. The path colors then recover each projection with two endpoints and two internal witnesses. All references to $`T`$ use inequality and nonadjacency in $`R`$.

Every automorphism of $`R`$ is induced by a permutation of the atoms. Indeed its action on atoms determines the action on set and relation leaves by the positive tests and uniqueness of the tree with specified children. Induction determines the action on all trees. Path positions and the distinct lengths determine the remaining vertices uniquely. Conversely each permutation carrying sets to sets in both directions extends by the displayed rules. In particular a bijection between two sets of atoms extends to such a permutation. Swap the first domain with a fresh disjoint copy and then swap that copy with the target according to the prescribed bijection. This works even for overlapping domains and requires no choice.

## A four-variable translation into the label graph

Use the three-sorted language of points, sets of points and binary relations on points, with equality in each sort and the two application predicates. For now allow unrestricted finite formulas in this language. Their quantifiers range over individual points and all set-sized collections of the indicated kinds.

Represent an assignment by a tree, pushing the latest leaf on the left and the previous assignment on the right. Begin with a fixed dummy leaf, for instance the empty set leaf defined by absence of elements. One can instead existentially choose any point leaf as the ignored initial tail. For a fixed variable occurrence, repeated right projections and a left projection give a binary lookup relation from assignment to value. A path of any prescribed finite length requires only three names by composition of binary relations. Its individual projection tests use four names locally.

More explicitly, an expression selecting a leaf or pairing two expressions has a binary evaluation relation $`E(t,u)`$ from assignment to output. For a pairing use
```math
\exists v\,\exists w\
(E_1(t,v)\land E_2(t,w)\land L(u,v)\land R_{\rm child}(u,w)),
```
where $`L,R_{\rm child}`$ are the projections. Each conjunct uses just two free arguments and may shadow the other names. This proves the four-name bound by induction. The positive test on the evaluated pair or nested pair reads the application predicates. Equality compares two evaluations at one common output.

An existential quantifier asks for a new tree whose right projection is the current assignment and whose left projection is a leaf of the required kind. Evaluate the body at that new tree, rebinding the name of the old assignment freely inside the body. Boolean operations preserve the bound. Induction proves correctness with at most four names, including for formulas originally having arbitrarily many bound variables. There is no symbol for a function producing a tree in the final language.

## Recovering set theory

In the three-sorted language a set is represented by a set $`U`$ of points, a binary relation $`E\subseteq U^2`$ and a root $`r\in U`$. Require all of the following.

1. Each nonempty subset of $`U`$ has an $`E`$-minimal member.
2. Distinct points of $`U`$ have distinct sets of children, with $`uEv`$ meaning that $`u`$ is a child of $`v`$.
3. No proper subset containing $`r`$ is closed under taking children.

All subsets are available as individual set leaves. The descendants of a point including itself are defined by membership in every child-closed subset containing it. By well-founded recursion put
```math
c(v)=\{c(u):uEv\}.
```
Equal values have equal sets of children by induction on their common rank, hence arise at equal points. The image is exactly the transitive closure of $`\{c(r)\}`$. Thus equality of represented sets is rooted isomorphism, using a binary relation between the two domains. Membership is rooted isomorphism with the restriction to the descendants of some child of the second root. These are formulas of the three-sorted language. Every set $`a`$ is realized by the transitive closure of $`\{a\}`$ with actual membership and root $`a`$, since its elements can be used as point labels. This is where the full supply of labels matters in ZF.

Translate a set-theoretic sentence by these codes and then by assignment trees. This gives a four-variable sentence about $`R`$. The [local diagonal construction](Diagrams.md) adds one name for the temporary origin in $`A`$. The [matrix translation](Switching.md) requires at most five names in all, since its new tests locally rebind unused names. Thus the resulting sentence about $`G`$ uses at most five distinct variable names. Conversely any graph sentence translates into set theory by the parameter-free definitions of its vertices and adjacency.

The global copy of $`R`$ from the diagram construction also yields an auxiliary interpretation of the universe without any origin. For this purpose one can simply use unrestricted formulas on the three sorts. We will use this copy in [the edge interpretation](Orbits.md).

## Why four variables cannot suffice

For any formula with at most four variable names its truth is determined by the equality and adjacency pattern of the free variables. Induct on formulas. Atomic tests and Boolean operations are immediate. On binding one name at most three other names remain free. For that name all identifications with existing vertices are available. For a distinct vertex the possible neighbor sets among the existing vertices are exactly the independent subsets by the [extension proof](Theorem.md). This gives a finite syntactic elimination by disjunction over possible patterns. For sentences the result is a truth value.

Consequently the four-variable theory is decidable. The five-variable theory already receives all set-theoretic sentences. In particular it receives ordinary arithmetic truth by relativizing to the natural numbers with their definable operations. Decidability of arithmetic truth would give an arithmetical truth definition and contradict diagonalization. This proves the strict threshold. No uniform satisfaction predicate for the ambient universe is involved.
