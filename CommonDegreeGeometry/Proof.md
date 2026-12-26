# The finite laws of joins and existence of meets in nonuniform degrees

A join equation imposes a real constraint on an encoding by partitions. Whenever two observers together recover a third, the third observer must conceal every distinction concealed jointly by the first two. Nevertheless **no extra laws for existence of finite meets follow from join equations** beyond eliminating redundant arguments. This holds even for uncountably many simultaneous requirements.

## The assertions

Use degrees of binary languages under any of the following nonuniform oracle reductions. Count inputs, gates and wires against $(m+2)^k$ on length $m$ for a fixed positive integer $k$. Use constants, negation, binary AND and OR, and oracle gates with ordered query wires. Allow arbitrary depth, or impose depth $k\lceil\log_2(m+2)\rceil$ and at most $k$ oracle gates on each path. A third model allows unbounded AND, OR and majority and imposes depth $k$. These are the polynomial-size, bounded-round NC¹ and TC⁰ models. Finite nonempty joins are tagged unions. Base languages and representatives may be arbitrary sets of words.

Fix a language $B$. Draw a language $R$ by independent fair bits and write $R_S$ for its restriction to lengths in $S$, zero off them. Consider all intervals
$$
[B\oplus R_S,B\oplus R_T],\qquad S\subseteq T,\qquad T\setminus S\text{ infinite}.
$$

**Theorem 1.** Almost surely, in every such interval, the following holds simultaneously. Let $L$ be any nonempty join-semilattice of cardinality at most $\aleph_1$. Mark any collection of its finite antichains of size at least two. There are representatives $X_a$ strictly inside the interval inducing a join-embedding of $L$ in all three models at once. For a nonempty finite antichain $A$ write
$$
I_A=\{d\mid d\le X_a\text{ for every }a\in A\}.
$$

* For unmarked $A$, the ideal $I_A$ has a greatest element with the same representative in all three models.
* For marked $A$, it has no countable cofinal subset.
* For any two such antichains,
$$
I_A\subseteq I_C \quad\Longleftrightarrow\quad
(\forall c\in C)(\exists a\in A)\ a\le c .
$$

These assertions hold both in the full order and relative to the interval. Only nonempty joins in $L$ must be preserved. Even if a pair has a meet in $L$, the pair of images can lack an ambient meet. If their ambient meet exists and they are incomparable, the comparison formula puts it strictly above the image of any common lower bound in $L$.

**Theorem 2.** In the language of order, equality, binary join and a predicate of each arity $j\ge 2$ saying that the arguments have a greatest lower bound, the existential and universal theories of these intervals and the three full orders coincide, almost surely, and are decidable. There are no named constants. An exact finite test for an existential sentence on $s\ge1$ variables uses join-semilattices with at most $2^s-1$ elements and arbitrary Boolean values on nonsingleton antichains. Reduce each predicate's arguments to their distinct minimal elements and use true for singletons.

Indeed, any $s$ witnesses generate a join-semilattice of that size at most. Record the actual truth values on antichains in the ambient order. Conversely apply Theorem 1 marking precisely the false values. This proves the test by finite enumeration. Negation gives the universal part. For a tuple in an interval every full-order meet belongs to the interval, and a relative meet dominates all full-order lower bounds by first adjoining the lower endpoint. This proves Theorem 2 given Theorem 1.

## A partition construction respecting joins

Let $F$ be a **finite** join-semilattice and $A=\{a_1,\ldots,a_r\}$ an antichain of size $r\ge2$. We construct a finite set of letters, some heavy and the rest light, with equivalences $E_x$ for $x\in F$ such that

1. $E_{x\vee y}=E_x\cap E_y$.
2. For a nonempty antichain $C$, join the letters by all equivalences $E_c$ with $c\in C$. Two heavy letters are connected but cease to be connected upon deleting the light letters, for some pair, exactly when $C=A$.

This strengthens the path construction in *Prescribing exactly which finite meets of joins exist*. A family of arbitrary partitions for free generators would give no guarantee of the first property on a semilattice with relations.

Take internally disjoint paths between $s$ and $t$. One path has edge labels $a_1,\ldots,a_r$ repeated four times. Its internal vertices are the only light letters. For every maximal $b$ in $F$ outside the upward closure of $A$, take a path labelled $a_1,\ldots,a_r,b$ repeated four times. The letters are all vertices. For $x$, retain the edges whose label dominates $x$, and let $E_x$ be connectivity there.

Call $x$ central if $x\le a_i$ for every $i$. A noncentral $x$ misses at least one edge per period on every path. Between two distinct equivalent vertices there is then a simple route of length at most $2r$, since a run has length at most $r$ and one can cross at most one terminal. There is at most one such short simple route in the whole graph, by the cycle lengths.

Suppose $u,v$ are equivalent for both $x,y$ and $x$ is noncentral. The short route for $x$ works for $y$ by uniqueness if $y$ is noncentral. For central $y$ the only missing edges are the four copies of $b$ on certain paths. If the short route uses such an edge, its symmetric difference with a route for $y$ contains the entire path carrying it, by even degree at all internal vertices. All four copies would therefore be in the short route, impossible by their span. Hence every edge of the short route dominates $x\vee y$.

For central $x,y$ their join is central. Collapse the entire first path, which is common to both equivalences. Each remaining path becomes a loop at the collapsed vertex. For each of $x,y$ the loop is either wholly connected or cut at the four copies of $b$. On one loop intersection gives exactly the cut partition if either cuts it, which is the rule for $x\vee y$. Across different loops equivalence holds just when both letters reach the collapsed vertex, so the same conclusion holds there. This proves property 1 since the reverse containment follows from order.

If $C$ contains a central element, all light letters are joined to both terminals. Any equivalence connecting a heavy letter to a light one connects that heavy letter to a terminal in the same equivalence, since every route enters the first path through a terminal. Thus heavy connectivity cannot change. Otherwise the short routes show that connectivity is exactly by path edges with labels in the upward closure of $C$, both before and after deletion. Indeed a short route between heavy vertices cannot traverse the first path. Deletion changes connectivity just when every $a_i$ is in that upward closure and no listed $b$ is in it. By maximality this means the two upward closures agree. Their minimal elements agree, and $A$ itself has no central member. This proves property 2.

Combine one disjoint copy for each marked antichain, keeping components of different copies separate in every partition. Include also, for each $b\in F$, a separate pair of heavy letters identified by $E_x$ just when $x\le b$. Add a heavy pair identified by everyone. Each addition respects property 1. Property 2 now detects precisely the marks.

## Finite models for simultaneous prescriptions

There is a sequence $F_i$ of finite marked join-semilattices containing every fixed finite marked join-semilattice as an induced copy eventually. Take disjoint copies of the first $i$ isomorphism types in a list, append a new top for joins across copies and inherit only the marks inside copies.

View marks as symmetric relations of all finite arities at least two, false on repetitions and non-antichains. We assign each $a\in L$ a sequence $a(i)\in F_i$ so that **every fixed finite diagram holds eventually**, including the absence of marks. We include details since it is important that the assignments work beyond countable $L$.

Well order $L$ in type at most $\omega_1$. Maintain eventual truth for each true existential formula with quantifier-free matrix and previously assigned parameters. At the start this holds because finitely many witnesses generate a finite join-semilattice with induced marks. At a successor stage the true requirements involving the new element and old parameters form a countable list. Every finite initial segment is feasible eventually by existentially quantifying the new element in its conjunction and using the invariant. In $F_i$ choose a value realizing the longest feasible initial segment of length at most $i$. Thus every fixed requirement holds eventually. Limit stages use only finite tuples of parameters, completing the recursion. In particular this applies to join identities, inequalities and their negations.

## Passing to degrees

We use the two-mass consequence of the bottleneck theorem of *When do noisy observations have a greatest common circuit degree?*, in the simultaneous interval form proved in Section 3 of *Prescribing exactly which finite meets of joins exist*. Here is the precise input.

Choose a parity $e$ with infinitely many active $n$, meaning $2n+e\in T\setminus S$. At each sufficiently large active $n$, use the first $n2^n$ bits of that length of $R$ in lexicographic order, in $2^n$ consecutive words of length $n$. Each word supplies one letter, indexed uniformly among $h=2^{\lfloor\log_2 n\rfloor}$ possibilities by its first $\log_2 h$ bits and declared light if the next $\lfloor n/2\rfloor$ bits are zero, heavy otherwise. There are $h$ letters of each kind. Each observer sees a partition label at each address, encoded as the language testing a proposed $n$-bit label at an $n$-bit address. Include the common base $B\oplus R_S$ in each language. Use constant partitions at inactive and initial levels. All observers reduce to the upper endpoint by polynomial tables and parallel word extraction.

Almost surely simultaneously over all masks and all finite lists of sequences of partitions, a meet exists with a common representative unless at infinitely many active levels deleting light letters disconnects some previously connected heavy pair in the union of the equivalences. In that exceptional case there is no countable cofinal family of common lower bounds. Indeed the two masses are $p_H=(1-2^{-\lfloor n/2\rfloor})/h$ and $p_L=2^{-\lfloor n/2\rfloor}/h$. The bottleneck quantity in that theorem is at most one when deletion makes no difference, and is $\min(2^n p_L,p_H/p_L)$ otherwise.

At each late active level use the combined construction for $F_i$, where $i=i(n)$ tends to infinity slowly enough that both kinds of letters fit. Fill remaining places by singletons. For $X_a$ use the partition $E_{a(i)}$. Finite exceptions cost only finitely many hardwired tables. The equivalence intersection identity and eventual join equations give precisely the required joins, since a tuple of labels and the corresponding intersection label are interconvertible by polynomial lookup tables. The marking assertion follows from property 2 and the simultaneous meet criterion.

For clarity we give the additional separation argument for comparisons. Almost surely at all sufficiently large active levels no circuit of a fixed polynomial budget with access to the base and a fixed number of observers identifying a specified heavy pair can recover the table indicating the first letter of this pair. Here the claim is uniform over all such choices. Fix the circuits, accessible partitions, pair and mask prefixes, and condition on the data at all other raw lengths. At the active length reveal all letters except for the distinction within the pair. The observer oracles and the base cannot see that distinction. With $K$ occurrences of the pair the probability of complete success is at most $2^{-K}$. Averaging gives
$$
(1-p_H)^{2^n}\le \exp(-p_H 2^n).
$$
There are at most $2^{\mathrm{poly}(n)}$ descriptions at fixed budget and tuple size since queries have polynomial length and the alphabets have polynomial size. The union bound is summable. Intersect over all budgets and tuple sizes. The same argument applies with no observers besides the base. In particular no independence after an adaptive choice of masks is needed.

If $c\in C$ dominates no $a\in A$, on each late active level take the heavy pair assigned to $b=c(i)$. Every $a(i)$ for $a\in A$ eventually distinguishes its two letters and sees them separately from everything else. The first-letter indicator on these levels, zero elsewhere, joined with the base, lies below each $X_a$ but not below $X_c$. This proves the difficult implication in the comparison formula and gives order reflection. Each observer can compute the indicator of membership in the whole pair identified by everyone. It is strictly above the base since the same estimate applies to this indicator by hiding one heavy letter from this pair and one from a different pair. The pair identified by everyone witnesses strictness below the upper endpoint. In both arguments the indicator is available from the upper endpoint. Finally, adjoining the lower endpoint to any escaping common lower bound preserves escape. This proves the relative claims and finishes Theorem 1. $\square$
