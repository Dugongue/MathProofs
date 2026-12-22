# A logarithmic threshold for automatic structures in their given order

A cut can be crossed by many constraints that convey exactly the same information. We count different continuations of tuples, including continuations arbitrarily far away. This gives an effective characterization of which binary automatic structures on the natural numbers come from labeling the same ordered positions and applying monadic second-order formulas. At the first possible unbounded growth rate, even a fixed graph of maximum degree three supports universal finite-pin problems.

## 1. Ordered continuations

Take finitely many binary automatic relations of fixed finite arities on the natural numbers. Automatic means recognized on synchronized binary expansions with zero padding on the left. The order is the usual numerical order. Replace each relation by its finitely many order types, identifying equal entries and putting the remaining coordinates in increasing order. For a resulting relation $R$ of arity $k$, a cut after $n$, and $0<i<k$, put two increasing $i$-tuples from $[0,n]$ in the same class when

$$
 R(\bar x,\bar z)\iff R(\bar y,\bar z)
 \quad\text{for every increasing }(k-i)\text{-tuple above }n.
$$

Let $w(n)$ be the maximum number of classes over all these choices at the cut, counting at least one. For graphs this counts distinct neighborhoods on the right among vertices on the left. A complete graph has bounded width here despite having infinitely many edges across each cut.

**Theorem 1.** The following conditions are equivalent.

1. The widths are bounded.
2. Every relation is definable by monadic second-order formulas on a single finite labeling of the same ordered positions. The labeling may initially be entirely arbitrary.
3. Such a labeling can be chosen binary automatic, with the relations first-order definable using order, labels and finitely many tests of regular languages on intervals.
4. $w(n)=o(\log(n+2))$.

These conditions are decidable from presentations. In the negative case there are fixed digit words $u,v,z$, with $v$ nonempty, such that the cut with binary representation $uv^jz$ has at least $j$ classes for every positive $j$.

**Proof.** From 2 mark the arguments of a formula by extra unary predicates, one singleton per argument. By Büchi's theorem a deterministic parity automaton recognizes the resulting marked words. The state after the cut, with only the first $i$ markers seen, determines every continuation since the underlying labeling is fixed. This proves 1. Regular interval tests have monadic definitions by marking the states of a finite run. Hence 3 implies 2.

Assume 1 with bound $B$. The equivalence test above is automatic by first-order closure. Number the classes at each cut by the lexicographic order of their least representatives. For each fixed number up to $B$, membership is automatic by quantifying over the finitely many earlier representatives.

Scan the positions of the word, treating each as marked or unmarked for a proposed increasing tuple. Keep the number of marks and the class of the past tuple. At the empty prefix of marks use a single state. Skipping a position restricts the possible continuations. Marking it fixes the next argument before restricting. Thus both actions are well defined on classes, including evaluation at the last mark. Record the two transition tables at each position, assigning defaults on unavailable states. Initial and terminal states use the obvious empty-prefix and Boolean conventions, with a separate rule at zero. The tables are automatic by the representative description, successor and projection. Their finite product is the required labeling. Between consecutive marked positions unmarked transitions compose in a finite monoid, so each possible transition product is a regular interval test. This proves 3.

For effectiveness, take a deterministic finite automaton for the relation between a canonical cut word and a least tuple representative. All tuple entries fit into the cut width in digits and must be padded to exactly that width. Forget the tuple digits, retaining distinct transition choices. The number of accepting paths on a cut word is exactly the number of classes for this split. One can eliminate parallel edges by storing the guessed tuple digit in the destination state. Trim inaccessible and dead states.

Apply the finite ambiguity criterion of [Weber and Seidl](https://doi.org/10.1016/0304-3975(91)90381-B). Unbounded ambiguity gives states $p\ne q$ and a common nonempty word $v$ labeling paths from $p$ to $p$, $p$ to $q$, and $q$ to $q$. In the equivalent formulation allowing two different loops at one state, repeating those loops already gives the required lower bound. Take an access word $u$ and an exit word $z$. Switching on any one repetition gives the claimed $j$ paths. The words are canonical by acceptance. This contradicts 4, while 1 plainly implies 4. The criterion is effective. Once boundedness is known, a bound can also be found by testing for any cut with more than $B$ pairwise inequivalent past tuples for successive $B$. $\square$

**Theorem 2.** Under these equivalent conditions the full monadic second-order theory is decidable. For any formula with finitely many free set variables the exact size of its solution set can be classified as a finite integer, countable infinity or continuum. In the countable cases every solution is automatic, with an effective finite list of representatives up to eventual equality. In the continuum case a Cantor family can be selected by independent changes on disjoint finite intervals with automatic endpoint sets.

Conversely, if the width is unbounded, even quantifier-free atomic tests, with their arguments supplied by singleton tracks, cannot all be recognized by finite omega-automata with any one fixed advice word on these positions.

**Proof.** Translate through Theorem 1. Encode a tuple of sets by the word of membership vectors. The translated formula on the fixed label word and these vectors is omega-regular. Apply the selection and cardinality arguments of [Locality, Theorems 2–3](../UniformRealizationTheorems/Local.md), taking the automatic labels as descriptors and the vectors as the free colors. With no free tracks this decides truth. The converse is the cut-state argument in Theorem 1. It concerns the given order and representation. It does not imply undecidability for each structure of unbounded width. $\square$

## 2. Universality at the first unbounded scale

A constraint system below uses one finite color alphabet, automatic unary lists and finitely many automatic types of directed edges with a fixed allowed color table per type. Degree counts distinct neighbors in the underlying undirected graph. A pin prescribes one color at one site.

**Theorem 3.** For every rational $\epsilon>0$ there is a single such system with the following properties.

* Maximum degree three, with at most $O(\log(n+2))$ edges across cut $n$. Each edge $i<j$ satisfies $j\le(1+\epsilon)i$.
* For each effectively closed binary class a computably chosen **single pin** gives a solution space computably homeomorphic to that class, uniformly in an enumeration index for its forbidden prefixes.
* The maximum over cuts up to $N$ of the continuation width is $\Theta(\log(N+2))$. The same holds for the number of crossing edges.

**Proof.** Use triangular rows $(t,i)$ for $0\le i\le t$. At the new diagonal cell of each row introduce a fresh stream bit, copied vertically forever after. On the diagonal also store a bit saying whether any earlier stream bit was one. At the old diagonal pass the OR of this flag and the current bit vertically to the penultimate cell of the new row, then horizontally to the new diagonal. At row zero initialize the flag to false. Use a designated Boolean leaf on each diagonal to report whether this is the first one.

A deterministic one-sided machine reads this stream on a read-only track, interprets the first one at index $e$ as program $e$, and checks the suffix against the forbidden prefixes enumerated by that program. On finding a match it enters a forbidden state. Before the first one it just scans. Slow the machine by a fixed factor of three, including two initial waiting steps. Hence when it makes a move the right boundary is beyond its head. The work tape starts blank with the head in the initial state at zero. Each new cell beyond the old boundary starts blank. A head record including a clock phase suffices to update each old cell from the three adjacent records in its old row, with exterior blanks. Thus all work data are determined, and any rejection prevents extension.

A cell stores its record and copies of the two neighboring records, using sentinel symbols at the ends. Horizontal edges check the overlaps and the horizontal flag transfer. Vertical edges check the local update, preservation of the input bit and the vertical flag transfer. The record has separate fields for diagonal flag and received flag, with unused fields prescribed blank. Only center records are copied into a window. Unary boundary lists implement initialization and exclude rejection. Split each cell into horizontal and vertical twins with equality between them. Each twin has at most two line neighbors. The diagonal horizontal twin has room for the Boolean leaf whose color is uniquely determined by that twin. Distinct roles use tagged colors. Thus one pin setting leaf $e$ to true forces exactly $0^e1$ before the free suffix. Every extension has unique auxiliary data, and finite initial computations give the uniform inverse to suffix reading.

Choose a power of two $K\ge 2$ with $2/K<\epsilon$. At level $t$ use bins with leading integer $K\le b<2K$ and addresses

$$
 b\,2^{t+1+T}+2^{i+T}+a,\qquad 0\le i\le t,\quad 0\le a<2^T.
$$

The low tag $a$ distinguishes roles. Put all twins and leaves in the first bin. Route each vertical edge through one relay per remaining bin of its starting level, copying the entire old vertical color until the final edge tests the transition. Use fixed tags and prescribe a unique dummy color at every unused address. The level boundary is between consecutive bins since $2K$ at one level is $K$ at the next. Within or between successive bins the ratio is at most $1+2/K$, using $(2K+2)/(2K-1)\le 1+2/K$ at a level boundary.

All tests on addresses are regular. After the fixed prefix the one-hot suffix records the column by the position of its one above the low tag. A row change increases the suffix length by one, a horizontal step shifts the one by one place, and the diagonal puts it at the top. The active addresses in a level number $O(t+1)$ and edges only reach the next level. At the cut immediately after its last bin the $t+1$ final relays have distinct singleton neighborhoods in the next row for the transition relation. This proves both lower estimates and completes the proof. $\square$

## 3. Four decision levels on a single graph

**Theorem 4.** One fixed system in Theorem 3 admits the following complete problems with just the index of the true leaf as input. The reductions are computable many-one reductions.

| Property of the pinned space | Completeness |
|---|---|
| Has a binary automatic coloring | $\Sigma^0_1$ |
| Is nonempty | $\Pi^0_1$ |
| Has a computable coloring | $\Sigma^0_3$ |
| Is uncountable | $\Sigma^1_1$ |

The first and third lower bounds hold on nonempty spaces, and the last even on spaces with a computable member.

**Proof.** Reserve even indices for the universal verifier, using the index divided by two. The nonemptiness and computable-member assertions follow by [the effective closed classes in Theorem 2 here](../QuadraticFibresAndSecantSections/Logic.md). Nonemptiness uses compactness and the computable-member upper bound quantifies over total programs satisfying all local tests. For the last assertion, take a recursive tree on natural numbers containing the empty word. Parse the suffix as blocks of zeros terminated by a one and then a free bit. Require the lengths of the zero runs in all completed blocks to be a node of the tree. All zeros works. Without an infinite branch there are only countably many possibilities, since after finitely many complete blocks only zeros can remain. A branch permits arbitrary free bits. The upper bound follows from the perfect set theorem for closed sets, since existence of a binary splitting subtree can be expressed by an existential function quantifier followed by arithmetic tests.

Automatic colorings can be enumerated and checked for violations by regular emptiness. For hardness at odd index $2e+1$, simulate machine $e$ on blank input in parallel with a work track emitting pulses at the left endpoint with gaps increasing to infinity. A shuttle returning to the origin after extending a marked interval by one cell at each excursion suffices. Ignore the suffix. If the simulation halts, freeze all mutable data permanently, suppressing further pulses. Use independent slowed heads on separate tracks. Have the simulation head return to the origin after halting, wait there for the returning shuttle, and stop both.

If halting occurs, choose the suffix all zero. Beyond a finite time there is a static finite work pattern and blank extension. Testing fixed columns, the diagonal and its neighbors is automatic, and the finitely many earlier rows have finite support outside the dummy color. Thus the entire coloring is automatic. Otherwise reading pulse colors at column zero on successive rows gives infinitely many pulses with unbounded gaps. The addresses here have a fixed prefix, a varying run of zeros and a fixed suffix. Any automatic coloring restricted to these addresses is ultimately periodic in the row number. This rules out every automatic extension. $\square$
