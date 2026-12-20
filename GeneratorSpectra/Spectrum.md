# A complete local test for succinct folds on finite chains

## Interface

Let $D$ be any fixed finite chain with at least two elements. Fix any finite library of tables $f:D^r\to D$ of fixed positive arities. A program is a rooted tree of polynomial explicit depth, with its potentially exponential set of node labels given by a Boolean circuit on addresses. The input includes the depth in unary. Each internal node applies a library table to its children. Leaves are addressed constants of $D$. An address can also specify a nondecreasing unary map on the output of a node, including the root. All such maps are available. Equivalently wires may pin constants, copy levels and apply thresholds or ordered two-value encodings. For definiteness use the full nondecreasing map convention.

Use a maximum fan-in address alphabet, stop early at leaves and ignore unused children. At the depth bound read a leaf. Unrecognized local codes can be assigned a fixed default. The question is whether the root reaches a specified threshold. There is no sharing assumption across subtrees. The circuit labels nodes without access to the values computed below them. The depth and address convention are essential to the theorem.

## The spectrum

For every table, every nontrivial output threshold and every two distinct **input ports**, fix the remaining ports and choose two ordered levels at each of the two ports. Read the resulting two by two Boolean square. Also take all one-port ordered sections. Retain the following flags, taking their union over the entire library.

* $N$: some one-port section decreases from one to zero.
* $P$: some square has alternating corners, XOR or equivalence.
* $C$: some square has an odd number of ones.
* $A,O$: among the odd squares, record the ordinary increasing AND and OR squares respectively.

Here $P$ names a parity witness, not a complexity class. We distinguish the two orientations of $C$ when $N$ is absent.

| Spectrum | Classification |
|---|---|
| Neither $C$ nor $P$ | Polynomial time |
| $P$ and no $C$ | $\oplus\mathrm P$-complete |
| $C$, no $N$, only $O$ | NP-complete |
| $C$, no $N$, only $A$ | coNP-complete |
| $C$ and either $N$ or both $A,O$ | PSPACE-complete |

Completeness uses polynomial-time many-one reductions. These are algorithm and reduction statements, independent of class separations. The test is finite for arbitrary finite tables. It is polynomial in the size of explicitly tabulated operations: the number of squares at a threshold is at most the square of the table size times the number of port pairs.

## Upper bounds

For a thresholded table $b(x)=[f(x)\ge t]$, absence of odd squares gives a decomposition over the two-element field:
$$
 b(x)=b(0)+\sum_i\big(b(0,\ldots,x_i,\ldots,0)+b(0)\big)\pmod2.
$$
Here zero denotes the least element. Indeed the change from resetting a port to zero is independent of every other port by evenness of each square. Telescope. If two summands vary then the corresponding square is a checkerboard. Hence without $P$ each threshold depends on at most one child. Every unary Boolean predicate on a chain is an XOR of a constant and upper thresholds, by recording its changes. In particular the decomposition with no $C$ lets arbitrary predicates propagate downwards by linear expansion.

For the first row one needs a stronger fact to avoid branching on several thresholds. Any two nonconstant threshold predicates of the same table must depend on the same child: they are nested and predicates on independent coordinates cannot be nested unless one is constant. Thus the whole table depends on at most one child. Follow a single path and compose its unary functions in polynomial time.

For the second row, start with the output threshold. A wire map simply changes the incoming predicate. Expand at each table into a constant plus single-child thresholds by the preceding identity. This produces an implicit parity sum of constant and leaf contributions. A polynomial-length witness designates one derivation path, recording the selected summand at each step, with fixed canonical padding after stopping. Check that it ends in a one. Keep multiple derivations separate even when they reach the same address. Their parity equals the answer. This is the witness definition of $\oplus\mathrm P$.

If $N$ is absent all tables are monotone. An increasing Boolean predicate on the product of chains that is not a disjunction of single-port thresholds has a minimal true point with at least two nonzero coordinates, unless it is constant. Lower either of those two coordinates by one step. Both neighbors are false by minimality, giving an AND square. Dually the absence of OR squares forces a conjunction of single-port thresholds by maximal false points. If both are absent the predicate is constant or a single threshold. Therefore the third row admits a single path certifying truth, and the fourth a single path certifying falsehood. Nondecreasing wires pull thresholds back to thresholds or constants. The general upper bound is depth-first evaluation using polynomial space.

## Constructing the lower bounds

Represent a bit by bottom and top. An ordered pair of input levels is selectable from this encoding by a nondecreasing wire. A nondecreasing threshold at the output restores the bit encoding. Thus a witnessed square really is a two-input operation, with all other children pinned. A decreasing section implements negation.

An odd Boolean square is AND on independently signed inputs, possibly followed by a complement. With $N$ it yields ordinary AND and OR. Without $N$, only ordinary AND or OR can be odd. Having both likewise suffices. A checkerboard yields XOR up to a final sign, corrected by the decreasing section already present in that square. Pure OR and AND trees implement existential and universal evaluation of a circuit on assignment bits. XOR trees compute parity of its accepting assignments. Both AND and OR implement arbitrary quantified Boolean truth.

To see succinctness, replace each desired gate by the corresponding fixed finite tree with pinned leaves. A new address can be scanned through copies of these constant templates, recording the old assignment bit on entering the associated recursive child. If the path leaves the active computation, output the prescribed constant. At the bottom evaluate the original verifier circuit on the recovered address. A polynomial-size circuit implements this scan, and depth grows by at most a constant factor. No exponentially long tree or table of witnesses is supplied. This completes all rows.

## What is minimal?

Any library in the unrestricted compilation row has a sufficient subset of size at most two. Choose one witness for $C$ and one for $N$, or one for each of $A,O$. A witness can serve both roles. The two-table bound is sharp as a structural statement: the pair min and max on a nontrivial chain reaches the unrestricted row and each singleton has a one-polarity upper bound. This makes no claim of unconditional separation of the corresponding complexity classes.

Only the table portions of the lemma use the chain internally. Closure under ordered encoders and threshold readouts is a genuine interface assumption. A visible section without such access need not be a reusable gate.
