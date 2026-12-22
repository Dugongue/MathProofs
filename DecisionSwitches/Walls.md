# A modular criterion for finite graph satisfiability

A pattern is a finite simple graph H with a unary regular language of positive lengths per edge. An occurrence is a subdivision as a subgraph using an allowed length for each replacement path. All path interiors are fresh and disjoint. Extra edges are immaterial.

**Theorem 1.** Given a finite forbidden list, satisfiability of input MSO₂ sentences (allowing vertex and edge sets) on avoiding finite simple graphs is decidable exactly when some listed pattern passes these tests.

* H is planar of maximum degree at most three with nonempty edge languages.
* Split at vertices of degree other than two. For each resulting chain between degree-three vertices, including returns, and each cycle component, concatenate the edge languages. The length set must contain all sufficiently large multiples of some positive integer.

Leaf chains need only nonemptiness. For eventual period p the multiple test amounts to acceptance of the eventual zero residue modulo p by taking common multiples. Thus the criterion is effective. Two odd edges in series pass together while a single odd edge between branch vertices fails. Finite unions of products of regular languages are allowed by expanding the list.

Use the Robertson–Seymour grid theorem, [Thomassen's divisible wall theorem as stated in Packing A-paths of length zero modulo four](https://www.sciencedirect.com/science/article/pii/S0195669821001153) and [the logic results surveyed by Kreutzer, Theorems 3.32–3.34](https://www.cs.ox.ac.uk/stephan.kreutzer/Publications/amt-survey.pdf). Decidable MSO₂ theory implies bounded treewidth, and satisfiability at any specified exact width is decidable. Validity and satisfiability interconvert by negation.

Suppose H passes. Choose a common multiple M of the periods larger than all thresholds and all sums of minimum lengths on individual chains. Sufficiently large treewidth forces a wall large enough to contain a subdivision of a prescribed elementary wall with every replacement length divisible by M. Choose the elementary wall large enough to contain a subdivision of H. Indeed elementary walls have unbounded treewidth so contain H as a minor by planarity. In each branch set connect the at most three attachments by a tree. For three take their median as center, allowing repetitions. For two take any point on their connecting path, for one the attachment and for zero any vertex. Arms meet only at the center.

Lifting through the divisible wall gives each tested chain a positive multiple of M. Reposition its internal marks to realize an allowed decomposition of that total, choosing a starting mark on a cycle component as needed. On leaf chains retain only the minimum required length from the branch end or any such segment on path components. This produces the forbidden occurrence.

Conversely discard patterns with empty languages. For every remaining planar subcubic pattern failing the test one tested chain omits all sufficiently large multiples of its period. Uniformly subdivide every edge of arbitrarily large elementary walls into L edges for a common multiple beyond all thresholds (one if there are no tests). Degree-three vertices must map to original vertices. Every path between such vertices and every cycle has length divisible by L. This excludes each failing pattern. Planarity and degree exclude the others. Contraction recovers the walls, so width is unbounded.

Avoidance is MSO₂ definable. Quantify images and path edge sets, test connectivity and path degrees, impose disjointness and label each path by automaton states. Order from a designated start is definable by vertex separation. In the bounded case search successive nonnegative exact widths for an empty width using the exact-width theorem. Vertex deletion preserves avoidance and decreases width by at most one by adding the vertex to every bag in reverse. A missing width excludes all larger widths. Check smaller widths with the requested sentence conjoined, treating the empty graph separately. In the unbounded case Seese's theorem rules out decidability.

**Corollary 2.** In the failing case every class containing the displayed uniformly subdivided walls has undecidable MSO₂ satisfiability by unbounded width. In the passing case any further MSO₂-definable restriction preserves decidability by conjunction.

**Theorem 3.** Instead allow length n when a supplied primitive recursive predicate holds at every integer from 1 through $n-1$. The set of lists yielding decidable satisfiability is $\Pi^0_1$-complete.

The lengths form initial intervals containing one, regular for each fixed description. A tested chain passes precisely when some edge is unbounded. This gives a finite positive Boolean formula in universal computable conditions, hence an effectively universal condition. For hardness forbid a triangle with two lengths forced to one and the third testing nonhalting through each indicated step. Nonhalting forbids every cycle. Halting forbids only a bounded range of cycle lengths and the test fails.

**Theorem 4.** There is an effective family with constant affirmative classification and width at most two where uniform satisfiability is $\Sigma^0_1$-complete for one fixed sentence.

Also forbid unrestricted subdivisions of the complete graph on four vertices. This excludes exactly that minor by the subcubic argument. The classical characterization of partial 2-trees gives the width bound. Alternatively impose the width bound explicitly. Ask for a cycle. Upon halting a sufficiently long chordless cycle works, and otherwise none works. Finite host enumeration suffices since each host needs only bounded length tests.
