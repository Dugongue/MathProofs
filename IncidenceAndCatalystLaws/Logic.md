# Simultaneous chromatic spectra under single-edge insertions

For each nonnegative integer $n$ insert edge $e_n$ in one fixed graph. Which index sets can occur together for ordinary, computable and automatic three-colorability, finiteness of the space of three-colorings, and continuum many three-colorings?

[Cha Zhengxuan](https://hexagonmath.org/pdf/2612.03970v1) studies exact ordinary and regular chromatic profiles under regular restrictions, including high odd girth. Here there are triangles and just two possible chromatic numbers. The freedom lies in programming the five predicates **simultaneously**, with only one edge changing. We use the triangular verifier of [Cuts](../CubicSectionsAndQuadraticFlows/Cuts.md) and the unique-extension construction of [Coloring](../CubicIncidenceAndDecisionProblems/Coloring.md). The individual index levels for closed sets have classical precedents, see [Cenzer and Remmel on effectively closed classes](https://www.sciencedirect.com/science/article/pii/S0168007297000523).

## 1. A compact selector with two outcomes

**Theorem 1.** Given a $\Sigma^0_3$ set $C$, there are uniformly effectively closed nonempty classes $P_n$ of binary streams that are finite when $n\in C$ and have no computable member otherwise.

**Proof.** Write $n\in C$ as existence of $i$ with infinitely many events on channel $i$. Given $\exists i\ \forall j\ \exists k\ R(n,i,j,k)$ with computable matrix, report an event when the verified initial segment of the universal test grows. Process only channels through the stage number, using witnesses bounded by that number.

At stage $s$ expose coordinate $s$. Assign it to the least unassigned requirement in the list of partial computable binary functions. Each requirement holds one coordinate until injured. When its function converges on that coordinate, prescribe the opposite bit there, using bounded simulation at successive stages. An event on channel $i$ cancels all assignments of index at least $i$, freezing every affected bit to its prescribed value if already prescribed and to zero otherwise. Do not reuse cancelled coordinates. Process events before new assignment at each stage. All prescriptions are permanent, independent and consistent, defining a nonempty effectively closed product.

If channel $i$ acts infinitely often, at most $i$ coordinates can remain forever free since each must belong permanently to an index below $i$. Otherwise, when every channel is finite, each requirement eventually holds a permanent coordinate, by induction on the index. Thus every total computable stream is excluded. $\square$

## 2. Controlling the size independently

**Theorem 2.** Write $N,C,F,U$ for nonempty, computably inhabited, finite (including empty), and uncountable. Uniformly effectively closed binary classes realize exactly the quadruples

$$
 N\in\Pi^0_1,\quad C,F\in\Sigma^0_3,\quad U\in\Sigma^1_1,
 \qquad C\subseteq N,\quad N\setminus C\subseteq U\subseteq \overline F\subseteq N .
$$

**Proof.** Nonemptiness follows the finite-level test on computable binary trees. Existence of a total path program adds an existential program quantifier to a universal finite-prefix test with existential time bound. Infinitude means for each $k$ there are $k$ incompatible extendible prefixes, a $\Pi^0_3$ condition. Uncountability is equivalent to containing a perfect subtree. A nonempty countable compact class has an isolated path, computable by searching for dead branches above its isolating prefix. This proves necessity.

For sufficiency put $I=\overline F$. Write membership in $I$ as $\forall j\ \exists b\ \forall s\ R(n,j,b,s)$ with decidable matrix. For each $j$ a canonical certificate consists of the least working $b$ together with the first counterexample for each smaller value. Validity is uniformly $\Pi^0_1$, and there is at most one certificate per $j$. Use unique finite encodings. Also choose a uniform recursive tree on natural numbers with a branch exactly on $U$ by the analytic tree normal form, and include the empty node.

Construct a second binary class $B_n$ by encoding finite or infinite lists of numbers, each number $a$ written $0^a1$, with finite lists followed by zeros forever. Each completed number encodes a record. At depth $j$ starting at zero require a valid certificate for $j$. There are two modes, chosen in the first record and unchanged. In the first mode no further data are stored. In the second mode include one natural number and one free bit per record, requiring the successive natural numbers to form a tree node. Crucially, in the second mode at depth $j$ require also that each natural number recorded through that depth has a corresponding valid certificate for **every** index up to its value, including those certificates in that record. This last check bounds branching before the first failed certificate. All failures are enumerable on completed records. The empty list always works.

Outside $I$ the first failed certificate bounds both depth and branching, making $B_n$ finite. On $I$ the first mode ensures infinitely many finite lists. On $I\setminus U$ the second mode also gives only finite lists, so the entire class is countable. On $U$ the free bits along a branch supply continuum many streams. Take the interleaved product $P_n\times B_n$ with Theorem 1, killing the whole class if nonmembership in $N$ is witnessed. The empty list ensures that the computable-member test is unchanged on $N$. When $n\in N\setminus C$ the product is uncountable as required. In all other nonempty cases $P_n$ is finite. $\square$

## 3. The full graph classification

Binary automatic means regular on parallel padded binary representations. The computable and automatic chromatic numbers minimize the number of colors subject to that condition on the coloring. Use the ordinary product topology on colorings.

**Theorem 3.** Add a fifth set $A$ to the data in Theorem 2. Exactly one further requirement is needed to realize the five predicates by proper three-colorings of binary automatic graphs indexed by a computable sequence of single-edge insertions, namely

$$
 A\in\Sigma^0_1,\qquad A\subseteq C ,
$$

where $A$ tests for an automatic three-coloring. Indeed for each rational $\epsilon>0$ one can take a connected fixed graph $G$ on an integer tail, with an automatic matching of absent edges numbered in increasing order of smaller endpoint. Even with the entire matching present, maximum degree is at most five, edges $i<j$ satisfy $j\le(1+\epsilon)i$, and at most $O(\log(n+2))$ edges cross cut $n$. The ordinary, computable and automatic chromatic numbers of $G+e_n$ are three on $N,C,A$ respectively and four otherwise.

**Proof.** Necessity follows from Theorem 2 since the coloring space is effectively closed. Automatic candidates have enumerable finite descriptions and their validity is decidable by regular emptiness.

For sufficiency denote the classes from Theorem 2 by $D_n$. Implement the triangular verifier of [Cuts, Theorem 3](../CubicSectionsAndQuadraticFlows/Cuts.md), with one Boolean leaf at every row. Pinning the $n$th leaf to true fixes the stream prefix $0^n1$. Use the next bit to choose one of two branches. The main branch verifies membership of the remaining stream in $D_n$, rejecting just when some forbidden prefix is found. Before the first one the machine simply scans. With no pin the all-zero stream is therefore allowed.

On the auxiliary branch run the same verification in stages alongside the enumeration test for $n\in A$. More precisely let $D_{n,s}$ be the clopen supersets obtained by enforcing just the first $s$ steps of forbidden-prefix enumeration. Check successively each stage using the required finite input prefix. If entry into $A$ is detected at stage $s$, retain exactly one stream in $D_{n,s}$, choosing the lexicographically first allowed prefix at the maximum length tested so far and all zeros afterwards. This is possible because $A\subseteq N$. That stream passed every earlier check. Verify this prefix and scan the rest for zeros forever. No membership test beyond stage $s$ is needed. Hence the auxiliary class duplicates $D_n$ off $A$ and is a computable singleton on $A$. This sum with the main branch leaves all four predicates unchanged.

Use an independent shuttle on both branches until the terminal zero scan, including while decoding the index. It makes excursions from the origin, extending its range by one at each return. Its return pulses at the origin have unbounded gaps. When preparing for the terminal scan return the verifier head to the origin, wait there for the shuttle and stop the shuttle. Restart the verifier to check the selected prefix, and then move its unique head rightward **one cell per row**, with no further tape changes. All earlier heads use the slowed timing of Cuts. Ensure at least two blank positions of margin before starting full speed. The new diagonal cell always exists ahead of the scan since the row also grows by one. During that scan a finite-state test rejects any nonzero bit. These are deterministic local updates with a fixed number of tracks.

On every infinite shuttle run an automatic coloring is impossible. The addresses of the origin at successive rows have a fixed prefix and suffix separated by a growing block of zeros, so any automatic output there is ultimately periodic. On the selected auxiliary stream after entry, the coloring is automatic. Outside finitely many rows there are only a static finite work pattern, an eventually zero input, boundary and flag data and a head at fixed distance behind the diagonal. All these predicates, including the neighbors used by the cell windows, are automatic on the one-hot suffix of Cuts. In particular a column at distance $c$ behind the diagonal has its one after precisely $c$ zero digits of that suffix. The head can use one constant state in the terminal scan. Thus the auxiliary branch gives exactly the required automatic existence test. Every valid stream fixes its entire computation, computably and continuously, with the stream read back from the diagonal.

Apply [Coloring, Theorem 1](../CubicIncidenceAndDecisionProblems/Coloring.md) with this verifier in place of the original one. The finite tables, palette propagation and strips preserve automaticity and computability both ways and add precisely six permutations. Each leaf supplies exactly one optional edge in its own block, so their order is preserved. The degree, tolerance and crossing estimates are unchanged.

There is a single automatic four-coloring even with all optional edges. In each strip give positions congruent to one and two modulo three the colors two and three respectively. Give all ports colors zero and one, orienting each former edge between ports from the lesser endpoint to the greater and coloring its endpoints zero and one respectively. Each port is used at most once for such an edge. Give unused ports zero. The extra edges from position one to ports are automatically proper. All rules are automatic. The fixed triangle gives the lower bound three. $\square$

**Theorem 4.** The same classification holds at maximum degree four when $F,U$ count colorings modulo independently interchanging specified adjacent true twins. In particular the three chromatic thresholds still have exactly the same unrestricted simultaneous classification. Degree four is optimal for the latter assertion, and logarithmic crossing growth cannot be replaced by little-oh of logarithm.

**Proof.** Use the terminal chains of [Coloring, Theorem 2](../CubicIncidenceAndDecisionProblems/Coloring.md). Their ordered-pair centers are the twins. Color every center pair two and three in the fixed four-coloring, and color the exposed ports zero and one by orientation as before, giving all shared terminals zero. This respects the whole matching. For three colors the terminals of each chain agree, and the center order is independently free per unit. Modding out removes precisely these choices. The quotient is homeomorphic to the compact terminal-color image and admits an automatic rule for choosing center orders. No quotient is needed for existence in any of the three effectiveness classes. Before quotienting, nonemptiness already gives continuum many colorings in this construction.

At maximum degree three ordinary three-colorability is decidable by the four-clique test, Brooks' theorem and compactness. For a sublogarithmic crossing count the automatic continuation width is bounded by [Cuts, Theorem 1](../CubicSectionsAndQuadraticFlows/Cuts.md). Adding a single edge increases the count by at most one. Thus automatic and ordinary existence coincide and are decidable by the selection theorem there. $\square$

## 4. Decidability of unions, independently in four channels

For a finite set $B$ of labels use the edges in consecutive blocks of size $|B|$, writing them $e_{n,i}$ for $i\in B$. For any one of the tests $A,C,F,U$ a selection $V\subseteq B$ asks, on input $n$, whether **some** edge $e_{n,i}$ with $i\in V$ passes that test when inserted alone.

**Theorem 5.** For each test independently prescribe any union-closed family of selections containing the empty selection. One graph as in Theorem 3, with every single insertion three-colorable, has exactly the four prescribed families as its decidable selections. Every other selection can simultaneously be made complete for the corresponding class $\Sigma^0_1,\Sigma^0_3,\Sigma^0_3,\Sigma^1_1$ respectively.

More generally for each test independently specify a finite list of triples $(i,J,S)$ with $i\in J\subseteq B$ and $S$ in its corresponding class. The query for $V$ is equivalent under many-one reductions allowing constant answers to the tagged join

$$
 \bigoplus_{(i,J,S):\,i\in V\subseteq J} S .
$$

This extends the selection construction of [Palettes](../DecisionSwitches/Palettes.md) in a different input model. Here the selectors are fixed residue classes of edge indices and the test refers to an infinite coloring space.

**Proof.** Necessity of union closure follows by taking disjunctions. For the converse divide $n$ into disjoint computable channels for all triples of all four tests, each carrying a free integer $x$. On the channel for $(i,J,S)$ set the designated test true at labels outside $J$, equal to $[x\in S]$ at $i$, and false elsewhere. At each channel the other three tests are constants, chosen according to this table, with $N$ always true.

| Channel | $A$ | $C$ | $F$ | $U$ |
|---|---|---|---|---|
| automatic | varies | yes | yes | no |
| computable | no | varies | no | yes |
| finite | no | yes | varies | no |
| uncountable | no | yes | no | varies |

Use a constant compatible row for unused channels. Every combination satisfies Theorem 3. A selection on the designated channel gives a constant unless $i\in V\subseteq J$, and then answers precisely $S(x)$. This proves the two reductions.

For each desired undecidable selection $J$, take the union of all desired decidable subsets of $J$. It is a proper subset by union closure, so choose $i$ outside it but in $J$. Add the triple with a complete set of the specified class. No desired decidable selection activates it. Every other selection activates its own triple, and finite joins remain in the class. $\square$

## 5. One host with regular submatchings

**Theorem 6.** For fixed tolerance, the graphs and matchings in Theorems 3 and 4 may be fixed once and for all. Every compatible quintuple occurs in increasing enumeration on a regular submatching. In fact the retained indices can be one residue class modulo a power of two, effectively specified from descriptions of the five predicates. Consequently Theorem 5 works on this same host by changing just regular selectors.

**Proof.** Use a fixed universal machine and index the leaves by $t=2^p(2n+1)-1$. After decoding $t$, compute $p,n$ on the work tracks. Code in $p$ descriptions of the five predicates by the normal forms used in the proofs. There is no need to recognize compatibility. Use syntactically total stage procedures, with bounded simulations for all finite approximations. Equivalently, take universal primitive recursive matrices in the number quantifier normal forms, with computation histories in the last quantifier, and uniformly recursive trees for the analytic predicates via the usual witness-history coding. If the auxiliary halt branch needs an allowed prefix but none exists, reject. For compatible indices the proofs apply unchanged. For any other indices the verifier still has fixed local rules. The unpinned scan still allows the all-zero stream.

For fixed $p$, the retained $t$ have one residue modulo $2^{p+1}$. A unary counter modulo any fixed integer can count the variable length of the row suffix in the leaf address. Hence any ultimately periodic set of row indices selects an automatic submatching. The fixed block and slot recodings preserve this by first-order projection. The additional finite blocks of labels in Theorem 5 merely refine the modulus. This proves the uniform claim. $\square$

No step asserts that a given automatic graph can be classified by first detecting which machine it simulates. The last theorem runs in the constructive direction, from descriptions of predicates to restrictions of a fixed graph.
