# Isomorphic test algebras with different satisfiability spectra

A test specifies a set of objects. The hit problem asks whether a given test meets a fixed selection. For tests given by logical sentences, this is satisfiability on the selection.

**Theorem A.** For every low oracle $P$ there are two subgraph-closed classes of finite simple graphs, each consisting of all linear forests and some individual cycles, with the following properties.

* Both have logarithmic-space membership and decidable MSO₂ satisfiability.
* Their Boolean algebras of definable sets of objects up to isomorphism are isomorphic by a bijection of objects, for MSO₁ and for MSO₂. On the cycles alone both quotients by finite sets are isomorphic to the algebra of finite and cofinite subsets of the naturals.
* On the first class, logarithmic-space subgraph-closed subclasses realize every computably enumerable (c.e.) Turing degree of satisfiability.
* On the second, the halting degree occurs but no nonzero degree below or equal to that of $P$ occurs, even allowing all computable subgraph-closed subclasses.

Low means that the jump of $P$ has the degree of the halting problem. Taking a noncomputable low c.e. set makes the spectra different. The bijection need not preserve the subgraph order, formula syntax or effective names of tests. The distinction already occurs among the cycles, where distinct objects are incomparable.

## Proof

Use the [tree construction](Trees.md) to obtain a computable copy of the finite-cofinite Boolean algebra in which no infinite sequence of pairwise disjoint nonzero elements is computable in $P$. The halting oracle can enumerate its atoms since existence of a proper nonzero subelement is c.e. Compare this copy with the ordinary presentation where the singleton atoms are effectively listed. Apply the [cycle realization](Realization.md) to both. The [degree criterion](Finite.md) gives the claimed spectra.

It remains to match the full algebras of tests. For two countable fields of subsets of countably infinite sets containing all singletons, every isomorphism of their quotients by finite sets lifts to an isomorphism of the fields.

Maintain corresponding finite partitions into nonempty cells. Finite matching cells have equal sizes, and infinite pairs correspond under the quotient isomorphism. Refine one partition by the next set on its side. Split a matched finite cell by the same sizes. When an infinite cell splits into two infinite pieces, intersect a representative of the quotient image of the first piece with the matched cell and take its relative complement for the other piece. Both are infinite. If one piece is finite, carve out exactly that many points on the opposite side. Omit empty pieces. Alternate sides through enumerations of both fields. The resulting isomorphism matches singleton atoms, so it is induced by a bijection.

Apply this to the cycle tests and extend by the identity on linear forests. Being a single cycle is definable, so tests on the two parts can be combined independently. ∎

## Further results

The [finite-test decomposition](Finite.md) isolates the extra degrees possible when one can recognize finite tests but cannot list their members. The [automatic order result](Automatic.md) treats presentations with repeated names. [Proof checks and prior work](Scope.md) identifies the hypotheses and the literature behind these results. All main results are proved by hand.
