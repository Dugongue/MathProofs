# The universe on the edges of one graph

**Theorem in ZF.** There is a parameter-free definable simple undirected class graph $`G`$ and there are two parameter-free first-order formulas of its adjacency language, each taking two unordered edges, with the following properties.

1. $`G`$ is vertex-transitive, connected, and has diameter two.
2. Every edge is a code. The first formula identifies precisely edges in the same automorphism orbit. The second is invariant under this equivalence in each argument. The resulting quotient with the second relation is isomorphic to $`(V,\in)`$.
3. Every set has a representative incident to every vertex. Restricting the two formulas to edges incident to any one vertex still gives the whole universe, with the formulas evaluated in the ambient graph.
4. For each fixed finite tuple length there is also a parameter-free first-order test of whether two tuples of vertices are in the same orbit.

An unordered edge uses two vertex variables, with the formulas invariant under exchanging them. This length is minimal for a vertex-transitive graph. Any nonempty parameter-free domain of single vertices is the entire vertex class and its quotient still has a transitive action. Membership is rigid by set induction, so such a quotient could represent at most one set if it were rigid.

The word *class* is essential for the actual universe. A quotient of a set of finite tuples cannot map definably onto all sets by Replacement. Here vertices are sets and form a proper class. Statements about classes in ZF are read as formulas and schemes. For orbits it suffices to use class automorphisms definable with set parameters. The equivalence test itself has no parameters. Equivalently one may work in a class theory with replacement for class functions. The proof explicitly constructs the automorphisms needed for the forward existence statements.

## The graph

Use the class of all sets as a supply of distinct labels. Only equality of labels is used. Write $`B`$ for pairs $`t=(S,F)`$ where $`S`$ is a set of labels and $`F`$ is a set of unordered pairs of distinct labels. Write $`+`$ for componentwise symmetric difference and $`0`$ for the pair of empty sets. Impose no relation between $`S`$ and $`F`$ in $`B`$. Call $`t`$ a diagram if $`F\subseteq[S]^2`$, so a diagram is an ordinary simple graph with an explicit vertex set, including any isolated vertices. Put $`D`$ equal to the nonzero diagrams.

The vertex class is $`B\times B`$. Distinct vertices are adjacent exactly when their difference is of one of the forms
```math
(t,0),\qquad (0,t)\quad (t\ne0),\qquad (d,d)\quad(d\in D).
```
Translations act transitively. Two axial moves suffice between any two vertices, and unequal nonzero differences in the two coordinates give nonadjacent vertices. Neither the axes nor the group law is in the language.

Every set of labels has a disjoint copy avoiding any prescribed set of labels. For example, use ordered pairs with a fixed tag of rank above the ranks of the forbidden labels. Arbitrarily many fresh labels below will always mean set many, obtained this way. In ZFC one can instead use ordinals as labels, since every set can be relabeled on an ordinal. The version above needs no well-orderability hypothesis.

## Proof outline and dependencies

[Recovering labels and diagrams](Geometry.md) reconstructs $`B`$, its addition, and the individual entries of both components of every displacement solely from adjacency. It also determines the automorphisms. The key is that every displacement splits into two diagrams. Rectangles compare each diagram across the entire graph.

The next argument gives an auxiliary interpretation of sets from this geometry using tuples of a fixed finite length. [From diagrams to all edge orbits](Orbits.md) then uses those sets to assign an isomorphism invariant to each edge and to identify the range of invariants bijectively with the universe. This order of proof avoids any assumption that a set of codes can already be quantified over in the graph. [Locality and set-sized versions](Locality.md) proves the obstruction for unbounded diameter and the corresponding statements for bounded supports.

## An auxiliary copy of the universe

By the geometry proof one can quantify over labels, all sets of labels, and arbitrary simple graphs on those sets. These are interpreted objects, so all their variables stand for fixed finite tuples with definable equality. We first explain the resulting interpretation of arbitrary relations, including relations between overlapping domains.

For $`R\subseteq A\times C`$ choose fresh labels $`W`$ with one label $`w`$ per ordered pair $`(a,c)`$ of $`R`$. In one diagram put the edges $`\{w,a\}`$ and in another put the edges $`\{w,c\}`$, on the respective unions of the domains with $`W`$. Read $`(a,c)`$ by existence of a common witness $`w\in W`$ for the two edge tests. This also handles loops and the empty relation. Conversely any such data define a set relation by Separation. In particular one can test bijections between any two domains.

Use a set of labels $`U`$, a relation $`E`$ on it and a root $`r\in U`$. Require the following by first-order conditions on the codes.

* Every nonempty subset of $`U`$ has an $`E`$-minimal element.
* Distinct points have distinct sets of children, where $`uEv`$ means that $`u`$ is a child of $`v`$.
* Every subset containing $`r`$ and closed under children is all of $`U`$.

For each vertex $`v`$ its descendant domain including itself is definable by belonging to every child-closed subset containing $`v`$. Well-founded recursion gives
```math
c(v)=\{c(u):uEv\}.
```
If two values coincide, induction on their common rank identifies children of equal value, hence the two child sets and then the two vertices. Thus $`c`$ is injective. Its image is the transitive closure of $`\{c(r)\}`$ by the third condition. Equality of root values is exactly rooted isomorphism, expressible with a cross relation. Membership amounts to rooted isomorphism with the restriction at some child of the other root. Every set $`a`$ occurs by taking the actual transitive closure of $`\{a\}`$ with membership and root $`a`$, or a relabeling of it.

This yields a parameter-free interpretation of $`(V,\in)`$ even before the reduction to edges. In the course of the proof it also gives a useful way to compare label data to interpreted sets. If $`a`$ is represented by a rooted code, its elements are in bijection with the children of the root. A label domain can therefore be put in bijection with $`a`$ by a coded relation to those children. Membership tests involving each child value use its descendant code. In particular actual graphs on labels can be compared with abstract graphs given inside the interpreted universe. No choice of a representative for each set in the universe is needed.

## Logical scope

All constructions use a fixed number of first-order variables per sort and definable tests invariant under the indicated equalities. Each new sort can be eliminated by substituting its tuple definitions, restricting quantifiers to valid representatives and replacing equality by the specified equivalence formula. The final two tests have only the endpoints of the two input edges free.

The isomorphism to membership gives a translation of each formula of set theory, including formulas with free variables represented at unrelated vertices. Conversely the displayed definition of $`G`$ translates each graph formula into set theory. This does not define a truth predicate for the universe. It also does not give a bi-interpretation with both composites definably isomorphic to the identity. Such a bi-interpretation would force every graph automorphism to be trivial, since its action on the interpreted universe and hence on every object reconstructed from that universe would be trivial. The translations of $`G`$ already contradict this.

## Uniformity in models

The construction also applies internally to each model of ZF. For such a model $`M`$, form the ordinary graph whose vertices are its elements satisfying the displayed vertex definition in $`M`$, with adjacency evaluated there. The edge quotient by the two fixed formulas recovers $`(M,\in^M)`$ externally up to isomorphism. Indeed the definable relation between an edge and its set value is provably total, single-valued, surjective and compatible with equality and membership in ZF. Interpreting these statements in $`M`$ supplies the external isomorphism of the quotient. In particular, if the model is countable its graph is countable. This assertion concerns the model's own universe. For a general model the orbit assertion is internal, since external automorphisms of the model may move its sets.

In fact the action of the external graph automorphism group on the interpreted model gives a split surjection onto the external automorphism group of $`M`$. Each automorphism of $`M`$ restricts to a graph automorphism by the parameter-free definition. This restriction is a group homomorphism, and its induced action on the quotient is the original automorphism because the edge-to-value relation is parameter-free in $`M`$.
