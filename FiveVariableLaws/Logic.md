# Satisfiability and presentations

### Theorem 5. A sharp threshold on finite binary Cayley graphs

Consider finite Cayley graphs on elementary abelian 2-groups with triangle-freeness, diameter two, chromatic number four and 3-extension. Satisfiability is decidable at width four and computably enumerable complete at width five. The lower bound holds even with the promise that a positive instance has a [polynomial realization](Cayley.md) and a negative instance has no finite graph model whatsoever. The positive orders can all be restricted to $`2^{8r+2}`$ for integers $`r`$.

**Proof.** Four names admit the pattern elimination of the [support lemma](Base.md) on the entire class. The class is nonempty. Finite enumeration gives the upper bound even if the ambient group is forgotten, by trying finite connection sets. For hardness we give the translation.

Represent a blank-start deterministic machine with a one-sided tape by a finite strict linear order indexing both times and positions. The left boundary blocks leftward moves, halting is absorbing, and a rightward exit in a nonfinal row is forbidden. Use binary predicates for symbols, including versions with a state marking the head. Require a unique cell label per pair, one head per row, the blank initial row with the initial head at the least position and halting in the last row. At time $`t`$ and position $`x`$ the label at the next time is prescribed by the current left, center and right labels, using boundary markers at missing neighbors. Write one implication per local triple according to the transition rule. The center determines any write and a neighboring head can move in. Successor uses three names. A test of the left label has form
```math
\exists y\,(\operatorname{Succ}(y,x)\land P(t,y)).
```
Test the right label and next-time label in separate subformulas, rebinding unused names. All conditions use four names. A finite model is a genuine halting computation by induction. Conversely any halting run fits by extending the order and padding at halt.

To encode any finite binary vocabulary in a simple graph use one color for the domain, and for each predicate two private colors for the two internal positions of a length-three path from the first argument to the second for every true pair. A loop uses a triangle. Give each core color a distinct positive number $`j`$ and attach to every core vertex of that color pendant paths of lengths $`1,2,j+2`$. Core vertices have degree at least three. Read the paths by nonreversing walks through degree-two vertices ending at degree one. Four names suffice as in Theorem 1. Read a predicate by the two internal colored witnesses. Require a nonempty domain and relativize all quantifiers. On any graph the tests define a structure and on the constructed graph they recover the intended one.

Use Theorem 1 at an existentially bound origin. Guard the local domain by nonemptiness, equality being an equivalence, and adjacency being symmetric, irreflexive and invariant on equivalent representatives. These checks use at most four names besides the origin. Thus every finite graph satisfying the translation yields a finite model of the tableau, even for malformed inputs. For the other direction use Theorem 1 with the specified equal dimensions of the two spaces, so that $`q=2^{2r}`$. The standard halting reduction proves the assertion. $`\square`$

### Theorem 6. A weak monadic upper bound and automatic realization

Write $`F(X)`$ for the free-label construction of Theorem 3, with the binary space consisting of **finite** subsets, for finite or countable $`X`$. There are uniform effective translations
```math
\mathrm{FO}^4(X)\ \longrightarrow\ \mathrm{FO}^5(F(X)),
\qquad
\mathrm{FO}(F(X))\ \longrightarrow\ \mathrm{WMSO}(X).
```
Here arrows preserve sentence truth and weak monadic logic quantifies only over finite subsets. If $`X`$ has an injective unary word-automatic presentation, $`F(X)`$ has an injective word-automatic presentation. In particular there is a single effectively presented family of countably infinite word-automatic vertex-transitive graphs of diameter two, chromatic number four and 3-extension, all with decidable theories, for which existence of a member satisfying a sentence is computably enumerable complete at width five and decidable at width four.

**Proof.** The first translation is Theorem 1. Each index in $`R`$ is an input vertex with one of ten tags. Every vector in the free space is ten finite subsets of $`X`$. Thus a graph vertex consists of forty finite sets and two bits. Addition is symmetric difference, tests of zero or equality are extensional, and membership in $`D`$ says singleton or pair at adjacent tagged positions. These are weak monadic formulas. Quantify sets and take finite disjunctions over bits, proving the second translation.

In a unary word presentation, possible input vertices are lengths and the input edge relation is recognized by a finite automaton reading two padded unary words synchronously. Store the forty sets as bit tracks indexed by length, including length zero, trimming trailing all-zero columns and using an initial symbol for the two bits. The support condition is regular by tracking the unary domain automaton. Equality, addition and testing for singletons are regular on zero-padded tracks. For a pair test, mark the two positions on auxiliary tracks, possibly at the same length with different tags. The corresponding unary prefixes can be supplied synchronously to the edge automaton, using a marker at length $`j`$ to end the prefix of length $`j`$. Equivalently guess the two padded unary words and check their end positions. Stop the simulated run when both words end. Finite-state projection forgets the auxiliary tracks. This proves automaticity. First-order theories are decidable uniformly here since regular languages are effectively closed under Boolean operations and padded projection, including removal of excess padding.

Take as inputs all nonempty finite graphs with countably many additional isolated vertices. They have uniform unary presentations by an initial segment and a tail. For the lower bound in Theorem 5 restrict the graph interpretation of the tableau to the nonisolated vertices of the input. Every finite encoding there has no isolates and the restricted domain is always finite in this family. The same translation therefore gives the claimed hardness. Enumeration of presentations and uniform sentence decision give the upper bound. The infinite graphs have the symmetries and extension properties by the same line and support arguments. $`\square`$

The distinction between decision on one presentation and existence over a family matters here. Compare [Cha Zhengxuan on chromatic profiles of automatic graphs](https://hexagonmath.org/2612.03970v1) and [Lu on two variables with a partial order](https://hexagonmath.org/2612.02787v1). Here the palette is fixed and the signature contains just adjacency.
