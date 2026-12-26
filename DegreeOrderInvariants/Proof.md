# One copy of a countable lattice supporting all its extensions in three circuit degree orders

A universal order need not let us fix any nontrivial parameters before choosing what to embed. Here a countable bounded lattice can be positioned once. Even an uncountable system of constraints involving its elements then has a simultaneous solution whenever every finite part makes sense over the abstract lattice. We also give an exact rule for the infinite joins and meets of this copy.

## 1. Theorems

Use degrees of arbitrary binary languages under nonuniform oracle circuits. At input length $m$ some fixed positive integer $k$ bounds size by $(m+2)^k$ counting inputs, gates and wires. Use negation, constants, binary AND and OR, and oracle gates with ordered wires. Allow unrestricted depth, or depth at most $k\lceil\log_2(m+2)\rceil$ with at most $k$ oracle gates per path. A third model allows unbounded AND, OR and majority with depth at most $k$. Each gate costs one in depth. Use mutual reduction for equality. Tagged union gives joins.

Fix a language $B$, choose $R$ by independent fair bits and let $R_S$ be its restriction to lengths in $S$, zero elsewhere. All our results hold almost surely simultaneously for every interval
$$
[B\oplus R_S,B\oplus R_T],\qquad S\subseteq T,\qquad T\setminus S\text{ infinite}.
$$
All choices of representatives work for the three models simultaneously.

An embedding of bounded posets here preserves and reflects order, takes endpoints to endpoints and preserves every existing nonempty finite join and meet. We also require every missing nonempty finite meet to remain missing, but impose no such requirement for missing joins. The degree embeddings below even take each missing meet to a family with no countable cofinal set of common lower bounds.

**Theorem 1.** In each interval, each nontrivial finite or countable bounded lattice $P$ has a single embedding with the following properties.

1. The embedding extends to every bounded poset of cardinality at most $\aleph_1$ containing $P$ as a bounded sublattice, meaning that its named endpoints and finite lattice operations are preserved. Up to continuum many such extensions, allowing repetitions, may be embedded with images pairwise disjoint outside $P$.
2. For countable extensions on $P$ and extra points from a fixed countable set, the output languages can be chosen continuously from codes of the extensions. Each extra point can be assigned a different degree for every different code, even allowing an additional arbitrary binary sequence as a tag for the code.

Codes use membership of extra points, the order, graphs of nonempty finite joins and meets, and predicates for absence of such meets. Relations using an absent point are false. Use product topologies on bits, including the bits of the output languages. Continuity is on the space of valid codes. This is a redundant coding, Borel from ordinary order tables by countable quantification. We do not assert continuity from order tables alone.

**Theorem 2.** Use this copy of $P$ as constants. Take any system of quantifier-free formulas using at most $\aleph_1$ variables, order, equality, binary join, meet graphs and predicates of meet existence in all finite positive arities. The following are equivalent.

* Every finite subsystem is satisfiable in some bounded join-semilattice over $P$, preserving its endpoints and finite lattice operations.
* The whole system is simultaneously satisfiable in all three intervals with one choice of languages for the unknowns over the fixed representatives.

In particular finite satisfiability may be checked in different abstract extensions or different circuit models for different subsystems.

**Theorem 3.** A nonempty subset of the copy of $P$ has a meet in the interval exactly when some nonempty finite subfamily has a meet below every member. Dually, it has a join exactly when a nonempty finite join dominates the family. If either test fails, the respective cone of lower or upper bounds has no countable cofinal or coinitial subset. This concerns bounds in the entire interval, even though the given copy is countable.

For example take the countable Boolean algebra of clopen sets of Cantor space. Every descending chain of basic neighborhoods of a point with strictly increasing prefix lengths has meet zero in the abstract algebra, but has no meet in the interval. The cone of common lower degrees escapes every countable list.

## 2. Finite experiments used in the proof

We rely on *Prescribed endpoints for partial orders in random circuit degrees*, Sections 2–6. We state the version needed to clarify the uniformity and the behavior of parameters. A finite table consists of a bounded poset with distinct endpoints and some listed true equations giving nonempty finite meets. The closure of a nonempty subset is the least upset containing it and closed under those equations. We can run successive finite tables in successive finite blocks of active raw lengths $n\in T\setminus S$. Each block begins sufficiently late for its table, using repetitions in the preceding block to fill any delay. Only finitely many initial active lengths are skipped.

At each block choose a point of its table for each representative. The language at observation lengths $3n$ reports its label bits at all addresses and includes the common lower endpoint by a tag. Eventual comparisons, endpoints, joins and listed meets in the tables hold in degree. A failed comparison in infinitely many blocks gives a nonreduction. Nonprincipal closure in infinitely many blocks gives no countable cofinal family of common lower bounds. Indeed the probability estimates in the cited proof hold simultaneously for all finite sequences of small equivalence tables and circuits at accessible lengths. Run every experiment of each table in its block. The choice of late starts depends only on the tables. Representatives can be chosen afterwards.

At each table comparison $a\le b$, the label bits of $a$ can be computed from those of $b$ at the same level by a uniformly bounded polynomial size and constant depth, or logarithmic binary depth with one oracle layer. Labels are coordinatewise class names on sets of size at most $\log_2 n$, with polynomially many coordinates. Each class of $b$ lies in a unique class of $a$. Choose recoding tables independently at each length, with common size and depth bounds regardless of the names. Inactive observations are constant.

## 3. Amalgamation over a lattice

Take arbitrarily many bounded posets containing the same bounded lattice $P$ with its operations preserved. Make them disjoint off $P$. Keep internal comparisons and compare points from different pieces by
$$
x\le y\quad\Longleftrightarrow\quad
x\le p\le y\text{ for some }p\in P.
$$
This is a partial order. A finite chain passing between pieces can be shortened by replacing each portion between points of $P$ by the corresponding comparison in $P$. Hence there are no new internal comparisons. Opposite comparisons through $P$ force both points to equal an intervening base point.

Let $A$ be a nonempty finite subset of one piece. Every lower bound $y$ outside it lies below a lower bound in $P$. Choose $p_a\in P$ between $y$ and each $a\in A$ and use the meet in $P$ of the $p_a$. That meet is still above $y$ in its own piece. Thus existing meets of $A$ persist and a greatest lower bound cannot first arise outside the piece. The dual statement holds for joins. This argument uses only finitely many operations at a time, without assuming local finiteness of $P$.

For a finite induced subposet of this amalgam containing the endpoints, list exactly the meet equations true in the amalgam on its points. Existing operations with both arguments and result present remain valid as order assertions. If a tuple lacks a meet in the amalgam, its closure in the finite table is nonprincipal. In fact every lower bound in the amalgam has a principal upset whose trace contains the tuple and is closed under the listed equations. A principal closure would therefore exhibit a greatest lower bound even in the amalgam.

## 4. A common finite table at each stage

Exhaust $P$ by increasing finite sets $P_i$ containing the endpoints. At stage $i$ consider all possible diagrams over $P_i$ with at most $i$ additional named points, with all names distinct. Record order, all joins and meets whose values are named, all missing meets, and membership in $P$. Record these data on nonempty **subsets** of the names so the possible diagrams form a finite set. Use those realized somewhere in a bounded poset containing $P$ as a bounded sublattice. Extra names can represent elements of $P$ outside $P_i$. This is an existence construction with no effectivity assumption.

For each diagram and each binary string of length $i$, choose a separate realizing piece together with witnesses. Amalgamate all these pieces over $P$ by Section 3. Keep just $P_i$ and all chosen witnesses in the common finite table, with the inherited list of meet equations. Now use Section 2. Each $p\in P$ has a fixed sequence of representatives, choosing itself when present in $P_i$ and bottom earlier. By exhaustion and preservation this gives the required copy of $P$.

For a countable extension with the stated coding, use the diagram on $P_i$ and the present extra points among the first $i$ possible extra names. Use a tag string given by the first $i$ bits of a fixed interleaving of the code and any extra binary tag. Each present extra point takes its representative from this piece when included in the diagram and uses bottom earlier. Every fixed finite subdiagram is recorded eventually. Thus all claims about order, joins, meets and absence follow from Sections 2 and 3. Distinct codes or tags eventually give distinct pieces and all the points marked outside $P$ are disjoint across them. Inequality at every sufficiently late stage gives distinct degrees, since at least one direction of comparison fails infinitely often. Each fixed output bit uses just a finite diagram and finite tag prefix, proving continuity.

For a given possibly uncountable extension $E$ of size at most $\aleph_1$ we need a different way to select finite diagrams. Use a countable language with constants for $P$, the indicated relations for order and operations and a unary predicate for membership in $P$. Enumerate the true existential sentences with quantifier-free matrix in $E$. Take a finite table of points from $E$ including $P_i$ and at most $i$ further points, with witnesses for an initial segment of the list whose length tends to infinity. This is possible since each fixed initial segment has finitely many constants and witnesses. Only use segments whose constants belong to $P_i$. The relational diagram of these points has a corresponding piece at stage $i$. Use prefixes of an assigned binary tag.

First assign the constants their existing representatives. Then enumerate the remaining points in order type at most $\omega_1$. Inside the selected tables from $E$ maintain eventual satisfaction of each true existential formula with quantifier-free matrix on assigned parameters. Constants need only be interpreted once present, which is eventual for every formula. At a successor the countably many new requirements are feasible in every fixed finite conjunction eventually, by existentially binding the new point and using the invariant. Take a representative satisfying the longest feasible initial segment of length at most $i$ at stage $i$. Finite parameter lists suffice at limits. Now transfer these choices from the selected tables to the corresponding pieces in the common finite tables. The eventual atomic diagrams suffice for Section 2. Membership in $P$ was recorded, so different tags again yield disjoint copies off $P$. This proves Theorem 1.

## 5. Constraints over the fixed copy

Assume finite satisfiability as in Theorem 2. Take the first-order axioms of bounded join-semilattices with the diagram of $P$ including distinctness, endpoints and preservation of meets and joins. Use constants for all unknowns. Define each meet graph by the greatest-lower-bound formula and existence by existentially binding its value. Every finite part of these axioms and the translated system has a model. By first-order compactness and downward Löwenheim–Skolem the whole theory has a model of size at most $\aleph_1$, since the language has that bound. Theorem 1 embeds this model over the existing copy, preserving and reflecting every atom used in the constraints. The converse follows because an interval itself is a bounded join-semilattice over the copy. This proves Theorem 2. The embedding need not be elementary.

## 6. Countable bounds

Consider a nonempty subset of $P$, now identified with its copy. A finite meet already below the whole family gives the required meet, and likewise for joins. Otherwise enumerate the family $a_1,a_2,\ldots$ and work in one model. For the lower-bound case let $p_s$ be the meet in $P$ of the first $s$ elements. In the upper-bound case use their join. Suppose the respective finite test fails.

Take any countable list $Y_i$ of languages for common lower bounds, respectively upper bounds. In the lower case $p_s$ cannot reduce to any $Y_i$ since that would put $p_s$ below the whole family. In the upper case no $Y_i$ can reduce to $p_s$ by the dual argument. Write $X_p$ for the fixed language representing $p$.

Construct a language $Z$ by copying $X_{p_s}$ on a successive finite interval of input lengths at each stage $s$. Copy the lower endpoint's representative on any finite initial segment. Maintain that at the start of stage $s$ the comparisons between $p_s$ and the first $s$ terms hold at the table level thereafter. At this stage provisionally copy $X_{p_s}$ forever from that start.

Schedule all pairs of an index $i$ and a positive budget $k$. The provisional language differs only finitely from $X_{p_s}$. Thus at arbitrarily large input lengths $m$ there is no budget-$k$ circuit for the provisional language from $Y_i$ in the lower case, or for $Y_i$ from the provisional language in the upper case. Indeed eventual success would give a reduction by hardwiring finitely many exceptions. Take one such $m$ beyond the current start. Take the next start beyond $(m+2)^k$ and sufficiently late for the next stage's comparisons. All answers accessible to this test are now fixed, since query lengths are bounded by the wire count.

The final $Z$ is in the interval and is a common bound in the required direction. It retains the common base and reduces to the top by the same-level recoding of Section 2. For each fixed $a_j$, beyond stage $j$ the relevant comparison is implemented by that uniform recoding at each length despite the changing choice of $p_s$. Finitely many earlier lengths can be hardwired. The protected failures defeat cofinality in the lower case and coinitiality in the upper case. This proves Theorem 3. $\square$
