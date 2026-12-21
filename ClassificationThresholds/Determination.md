# Classifying Boolean constraints with hidden parse trees

To refute a preservation law one needs several input rows and a forbidden output row on a common index. When the rows may use different parse trees, the crucial issue is whether tests on the trees can be made on the **same word**. This yields an exact criterion for classification. One parse per word always suffices. Two fixed, individually unambiguous parsers can make recognizing the hard branch computably enumerable complete, even though testing any single row takes polynomial time.

## 1. Inputs and conclusions

Fix a regular set $W$ of words of length at least three over a finite alphabet. Fix $b\ge 1$ regular languages of finite ordered trees of bounded rank, called parsers. For each $w\in W$, parser $j$ supplies exactly one tree $T_j(w)$ with leaf word $w$. Trees are unique, accepting runs need not be. This is a promise on the fixed parsers.

A library chooses a finite alphabet of extra index labels. The keys $z$ are words in $W$ decorated with one such label per position. All decorations are allowed. On parser $j$ the library specifies a finite bottom-up tree automaton $A_j$ reading the tree decorated by $z$ and a Boolean row $a$ on its leaves. Its relation is

$$
R_z=\{a\in\{0,1\}^{|z|}: \text{ some }A_j\text{ accepts on }T_j(w)\text{ with }(z,a)\}.
$$

Each decorated index letter carries a vector in $\mathbb N^d$. The cost of a key is the sum, with zero allowed. For a fixed inventory $x\in\mathbb N^d$, each occurrence of a constraint may use any key of cost at most $x$ coordinatewise. There is no summing across occurrences. One may also lift all bounds. Zero costs permit unbounded arity at fixed inventory.

An instance lists variables and a conjunction of such constraints, with keys and argument lists explicit, repetitions allowed. Consider ordinary satisfiability, truth with an arbitrary explicit quantifier prefix over the variables, and counting satisfying assignments to the listed variables. Invalid encodings give rejection or zero. The diagram gives the following structural branches at every inventory.

| Task | Easy if at least one common operation in the list preserves every enabled relation | Other branch |
|---|---|---|
| Satisfiability | unary constant zero, unary constant one, meet, join, majority, ternary parity | NP-complete |
| Quantified truth | meet, join, majority, ternary parity | PSPACE-complete |
| Counting | ternary parity | #P-complete |

Easy means polynomial time, with counting in FP. Counting hardness uses polynomial-time Turing reductions. Operations act coordinatewise on rows. Unary constants preserve empty relations vacuously. Branches are structural labels irrespective of possible complexity class collapses.

The finite Boolean classifications used here are classical. See [Creignou, Khanna and Sudan, Chapter 6](https://epubs.siam.org/doi/abs/10.1137/1.9780898718546.ch6), [Creignou and Hermann](https://www.sciencedirect.com/science/article/pii/S0890540196900164) and [the quantified classifications](https://arxiv.org/abs/cs/0406006). A direct predecessor on automata presentations is [Bulatov, Gong, Khoussainov and Wang, Automatic constraint satisfaction problem](https://arxiv.org/abs/2604.19266). Here the concern is alternative tree presentations of the same index, weighted diagrams and the exact decision problem governing their recovery.

## 2. Why the branches hold even with hidden trees

For a key one can test in polynomial time whether some row satisfies prescribed bits and, optionally, a prescribed parity on a subset of positions. Intersect the parser and row automata, allowing undecided bits as alternatives. Compute attainable states on each contiguous interval of positions by trying all splittings among children, also keeping one bit for partial parity. Unary rules use finite saturation. For a fixed library, rank is bounded, so the table is polynomial. Successive bit fixing gives an actual row. A complete assignment can be checked efficiently.

For unary constants, first detect any empty relation, then use the common constant. For meet, start all variables at zero. In each constraint restrict to rows with ones at occurrences of already forced ones. Reject on emptiness. Force every coordinate equal to one throughout those rows. At stabilization the current assignment in each constraint is the meet of its surviving rows, so satisfies it even with repeated variables. Prescribed ones can be forced initially and prescribed zeros checked at the end. Join is dual.

For majority, tabulate all forbidden unary and pair projections as clauses. These suffice since a candidate locally extending on each pair extends on every larger subset by induction. Choose three distinct coordinates of that subset, extend after omitting each in turn and take the majority. This yields a polynomial 2-CNF representation.

For ternary parity, a nonempty relation is affine by translating by one row. Build its affine hull from that row by testing the individual defining equations of the current hull for counterexamples using the parity table. Each successful extension increases dimension. Solve the joint affine system and, for counting, return zero or two to the dimension of its solution space.

For quantified truth work from the inside out. Existential elimination in an affine system eliminates a column. Universal elimination intersects the two substitutions. Keep independent equations only, retaining inconsistencies. In 2-CNF existential elimination resolves all opposite pairs on the variable and deletes clauses mentioning it, since only contradictory forced values prevent extension. Universal elimination takes both substitutions. There are polynomially many distinct clauses.

For meet, take one universal assignment of all ones and one for each single zero. Seek simultaneous satisfying plays with those universal assignments, identifying existential answers on equal earlier universal histories for each existential variable. This is a polynomial meet instance with pins. Any strategy gives such plays. Conversely for an arbitrary universal history, use the meet of the all-ones answer and the answers from each single zero already seen. Future single zeros have the all-ones history so far. The resulting full play is the meet of the selected complete plays, proving correctness. Use the dual strategy for join.

Finally, if every operation in a list fails, choose one enabled relation per failure. This fixed finite sublanguage already has the hard branch by the cited finite classifications. Replace each of its relation symbols by its fixed explicit key. The polynomial row test proves matching upper bounds. This proves the table for every parser family in the model, independently of whether the branches can be recognized.

## 3. Exact criterion for a fixed family of parsers

**Theorem 1.** The following tasks are equivalent under effective oracle reductions for the fixed family.

1. Given any decoration alphabet and regular tree tests $B_j$ on the decorated parsings, decide whether a common decorated word passes all $b$ tests.
2. Compute the minimal inventories of failure for each of the six operations, with witnessing keys and rows, and all three diagrams.
3. Decide the structural branch of any one of the three tasks at zero inventory, even when all letters have cost zero.

In item 3 each task individually suffices. One may replace item 3 by deciding failure of any one of the listed operations.

**Proof.** For an operation of arity $k$, decorate each position by the original index information and $k$ proposed row bits. Choose a parser for each input row in all $b^k$ ways. The test on parser $j$ requires acceptance of each row assigned to it and rejection of the computed output row. All are regular tests by closure under Boolean operations. The common word enforces equality of the input rows across all checks. Existence of such a word in one of the choices is precisely failure.

One can restrict the key by any regular word condition, since a finite word automaton can be run on the leaves by recording the state transformation on each subtree. In particular any finite Boolean combination of comparisons of cost coordinates with constants is available by saturating each sum just beyond the largest constant used.

Keep a list of discovered failure vectors. Test whether a failure occurs outside the union of their upper orthants. On success enumerate words and rows to find a witness and append its cost. This terminates by Dickson's lemma, since no later vector dominates an earlier one. Indeed, each coordinate in an infinite sequence admits an infinite nondecreasing subsequence, so successively extract for all coordinates. Prune dominated vectors. For each task take coordinatewise maxima of one minimum per listed operation and minimize again, with no combinations if any list is empty. This computes the hard region and supplies finite hard sublanguages. From an inventory $x$, all maximal easy subinventories can also be recovered. For each hard minimum $m\le x$, choose a positive coordinate $i$ of $m$ to cap at $m_i-1$, take all chosen caps together with $x$, and retain maximal results over the choices. No choice is possible for a zero hard minimum. This proves 1 implies 2. Item 2 gives 3.

Given the tests in item 1, on each parser allow all rows when its test fails. When it passes, require the first three bits to belong to

$$
E=\{100,010,001\}.
$$

Thus the relation is full unless all tests pass, in which case it is $E$ with free extra coordinates. The latter fails every operation in the table. For meet and join use distinct units, for majority and parity use all three. The two constant triples are absent. All costs can be zero. This proves the converse and the assertion for individual operations. $\square$

With a single parser, item 1 is ordinary tree automaton emptiness by a product. The same holds for several parsers on one shared shape carrying distinct finite decorations if those decorations can be guessed jointly and verified by regular tests. The number of runs alone does not explain a failure of determination.

## 4. Two parsers suffice, both fixed

**Theorem 2.** There exist two fixed total parsers on a regular set of keys for which recognizing the hard side of each diagram is computably enumerable complete, even with zero costs, no extra labels and deterministic tree tests. This holds under a further restriction in which every individual parser supplies only nonempty affine relations and their union always has at most three distinct allowed prefixes of length three. The unrestricted recognition problem for failure of any one of the six operations is also computably enumerable complete on this pair.

**Proof.** Use words

$$
C_0\ \#\ C_1^{\rm rev}\ \#\ C_2\ \#\ C_3^{\rm rev}\ \#\ \cdots
$$

with any positive number of blocks of length at least three. Each block is a tape segment over a fixed alphabet with one marked position carrying a state of a fixed deterministic universal machine. This format is regular. The machine uses a one-sided tape, accepting exactly when the simulated computation halts. A transition beyond the supplied right endpoint is forbidden.

Parser one pairs consecutive blocks starting at block zero, and parser two starts at block one. Unpaired blocks are simple fixed combs. For a pair $u\#v$ build a tree from the central separator outwards. At each layer take one symbol from the left and one from the right, nearest first. Once one side is exhausted, append the remaining single symbols in the same outward order using one-sided nodes. Thus a double layer has children (left leaf, inner tree, right leaf). Layers are first double, then possibly single on just one side, a regular tree condition. Combine the pairs and unpaired blocks by a fixed comb with the remaining separators, tagging node types distinctly. This is a regular grammar with exactly one tree per word for each parser. Indeed, parity fixes the pairing and the inner layers consume exactly the shorter block length in double steps. The external comb may carry a distinct parser tag.

A regular test on this tree can demand no single layers in pairs, and verify the machine successor relation simultaneously on all its pairs. Each pair presents aligned cells either in forward or reverse order. A finite automaton checks the update by a sliding window of three old cells and the corresponding new middle cell, with boundary symbols and a check forbidding outward moves. Initial block equal to a specified finite input followed by blanks and final block accepting are regular word conditions. Require both on both parsers. These checks can all be deterministic. Simultaneous success now means a genuine accepting history. Conversely pad any finite accepting computation to a common sufficiently long tape width. This is the alternating-history argument for intersection of context-free languages, here implemented by two fixed parses. See also [lecture notes on intersection emptiness](https://ac.informatik.uni-freiburg.de/teaching/ws16_17/tcs/lecturenotes.pdf).

For the strengthened result, parser one always allows prefix $100$ and adds $010$ if its test passes. Parser two always allows $100$ and adds $001$ if its test passes. All remaining bits are free. Each parser therefore describes affine constraints. If the machine never accepts, every union relation is still affine, as any singleton or two-point set over the binary field is affine. Otherwise some key has prefix relation $E$ and all three hard branches apply. Enumerating keys and rows semidecides every hard branch by the finite failures of Section 2. The last claim about each individual operation follows instead from the full-or-$E$ construction in Theorem 1. $\square$

In particular even under the affine restriction, no computable function of the library description can bound the shortest key exposing a hard branch whenever one exists. Checking all shorter keys and the bound itself would decide halting. Each individual hard library nevertheless has a finite certificate. This separates existence of a finite determining witness from uniform effective recovery.

## 5. The cost of classification when the tree is visible

Consider instead a key given directly as a ranked tree with at least three leaves. A single input automaton reads this tree with bits attached to leaves. All costs are zero. All such trees are allowed. The same three classifications hold by Section 2 with direct tree evaluation.

**Theorem 3.** For each structural hard branch, recognition is P-complete with a deterministic bottom-up input automaton and EXPTIME-complete with a nondeterministic one. These are worst-case bounds over finite ranked signatures of rank at most two. The same bounds hold for detecting failure of each individual operation.

**Proof.** For a deterministic automaton, synchronize at most three copies for inputs and one for output and track leaf count capped at three. Emptiness of the product is decided by marking reachable states from leaves upwards until stable. The number of copies is constant, so this takes polynomial time. Nondeterministic input admits subset determinization, giving the exponential upper bound.

For the deterministic lower bound use monotone circuit value with assigned Boolean inputs. Make a state per gate. True inputs are reachable by their own leaf symbols. An AND symbol accepts exactly the specified pair of predecessor states and produces its gate state, an OR symbol produces its gate state from either predecessor in a unary step. Send every other transition to a sink. Induction in circuit order gives reachability of the output state exactly for a true output. Wrap a prospective tree by a fresh binary root with a fixed left subtree of three fresh leaves, imposing $E$ on those bits exactly when the right subtree reaches the output state. All other keys give the full relation. A deterministic bottom-up automaton checks the wrapper and carries the constant-size prefix information along with the circuit state. The construction uses logarithmic workspace.

For the nondeterministic lower bound start with nonuniversality of a nondeterministic bottom-up tree automaton, EXPTIME-complete by [Comon et al., Tree Automata Techniques and Applications, Section 1.7](https://www.eecs.harvard.edu/shieber/Projects/Transducers/Papers/comon-tata.pdf) and closure under complement for the time class. Bounded rank two suffices since higher-arity symbols can be encoded by binary chains, checking a guessed transition along each chain and accepting malformed encodings separately. Use the same wrapper, allowing on valid wrappers the union of the $E$ condition and arbitrary rows whenever the original automaton accepts the right subtree. The right subtree must be over the original alphabet for a valid wrapper. Invalid wrappers give full relations. Thus a restricted relation occurs exactly for nonuniversality. This polynomial reduction proves all claimed lower bounds. $\square$

These are costs of recognizing **structural branches** from presentations. They do not assert that the associated time or counting classes are distinct.

