# Recurrent witnesses and ladders across chains

This gives finite pattern tests for the minimal hereditary and escaping antichain branches of [the recurrent matrix reduction](../SeeseMinimal/Minimal.md). The local input can have arbitrarily long ladders and arbitrarily many incomparable neighborhoods. We work with ordinary vertex-set MSO with finite copying and unary parameters. Universality means that every finite simple graph can be produced by one fixed such transduction.

Let $M$ be a matrix with rows $B$ and columns $C$. Order the distinct column neighborhoods by inclusion. Keep one representative per neighborhood by a unary mark. Restoring equal columns preserves bounded clique-width by duplicating the corresponding leaves in an expression. A ladder of length $h$ has rows and columns indexed by $1,\ldots,h$ and bits $[i\le j]$. An antichain ladder here means only that its columns have pairwise incomparable neighborhoods on the **whole** row set. No restriction is imposed on comparability of the row neighborhoods.

## A criterion with auxiliary structure

Suppose a fixed transduction of a host class gives matrices of unbounded clique-width. Assume each of them admits a partition of its distinct columns into a fixed number of colors, with the following properties in each color.

* A fixed MSO formula with unary parameters gives an equivalence relation whose classes are chains under neighborhood inclusion.
* There is no ladder of a fixed length $h$ with all columns in this color and from distinct equivalence classes.

Then the host is universal. In particular its common MSO theory is undecidable by the [finite satisfiability argument](../SeeseBoundaries/Logic.md). Comparability between the different chains is allowed.

To prove this, take the chains as pieces on the row side of the transposed matrix. Each chain is linearly ordered by inclusion. We verify the stability requirement of [the gluing theorem](../SeeseOrders/Orders.md). For a chain $P$, each nonzero pattern class on $B$ has the form
$$
 Q=N(c)\setminus N(d),
$$
where $c$ is the first column with a one in that pattern and $d$ is its immediate predecessor in $P$. For the least column take the subtracted set empty. This formula follows because each row has a final segment of ones in the chain.

If the family of all these classes had unbounded Littlestone dimension, there would be arbitrarily large ladders $[b_j\in Q_i]=[i\le j]$ by the classical tree bound, see [Terry](https://arxiv.org/abs/2612.17912). Fix a representation of each class. The $Q_i$ are distinct and share the last point, so their chosen chains are distinct. Thin to one color and a common predecessor existence bit. For $i<j$ record the bits at $b_i$ of the column and predecessor representing $Q_j$. Finite Ramsey gives an arbitrarily long homogeneous sublist. The two bits at $b_j$ of the pair representing $Q_i$ are always $(1,0)$, and the vector in the reverse direction differs since $b_i$ is outside $Q_j$. Thus one fixed coordinate of the pair has opposite strict triangular values on this whole sublist. A missing predecessor cannot be that coordinate. From $2h$ indices one obtains a ladder of length $h$ by taking alternating row and column indices in the direction with ones above the diagonal. Its columns come from distinct chains of a single color. This contradiction proves the required bound and hence universality.

The same proof works for a partition into definable pieces of bounded width in the inclusion order if columns from distinct pieces of one color cannot form a ladder of length $h$. Apply Dilworth's theorem within each piece, marking the chain number by a bounded palette, and refine the color by this number. A rainbow choice of chains within the refined color uses different original pieces.

## A finite exclusion test

Fix integers $h,m\ge1$. Consider the following test on a matrix.

1. There is no antichain ladder of length $h$.
2. In the strict inclusion order there is no sequence
$$
 a_0<b_0>c_0,\quad a_1<b_1>c_1,\quad \ldots,\quad a_{m-1}<b_{m-1}>c_{m-1}
$$
with $a_i,c_i$ incomparable and $b_i\le a_{i+1}$ whenever the latter exists.

Require condition 2 also with the order reversed. In 2, incomparability of two elements remains incomparability upon expanding the row set, but strict inclusion can be destroyed. We therefore distinguish an intrinsic version from a hereditary finite test below.

Under 2 give a column $x$ the largest number of successive displayed forks with final top at most $x$, counting the empty sequence as zero. These ranks lie between zero and $m-1$ and are definable by bounded formulas. If $y,z\le x$ have the same rank as $x$, then they are comparable, as otherwise a longest sequence below $y$ extends by the fork with bottom pair $y,z$ and top $x$. Thus in each rank the principal ideals are chains.

Apply the same construction in the reverse direction. Color by both ranks. Within a color any two vertices with a common lower bound of that color are comparable, and the same holds for a common upper bound. Consequently comparability is transitive there. Indeed in a two-step comparison only the peak and valley cases need checking. Its equivalence classes are chains and different classes of the same color are incomparable. Condition 1 and the criterion prove universality at unbounded width.

For a hereditary test, require condition 1 and forbid **both** orientations of the displayed fork sequence as traces on at most $3m$ columns and $2\binom{3m}2$ rows. For each pair of the selected columns, retain one witness for each failed inclusion. This preserves the induced order exactly, including equality. Likewise for the ladder retain its $h$ rows and at most $2\binom h2$ additional witnesses. Hence bounded-size exclusions suffice. One must not infer the hereditary fork exclusion merely from absence of the fork in the full inclusion order. The fork sequence with all strict inclusions need not survive enlarging a row sample.

## A stronger branching test

Replace the bound on successive forks by a bound on balanced binary branching in both directions. Say that every point has depth at least zero. A point has depth at least $i+1$ if it has two incomparable strict predecessors of depth at least $i$. These need not be immediate predecessors. Require no point of depth $m$, and impose the same condition in reverse. A witness contains at most $2^{m+1}-1$ columns by recursion, with repetitions allowed across branches. This condition is weaker than forbidding the previous sequences since following one branch of such a witness and using the sibling at every step yields a fork sequence.

The forward and backward depths can replace the two ranks in the proof. If two incomparable points below $x$ have the forward depth of $x$, they force a higher depth there by definition. The dual step is identical. For hereditary exclusions replace $3m$ by $2^{m+1}-1$ in the sample bound. A rooted forest ordered by ancestry illustrates the distinction. A path with one additional leaf hanging at each internal node has arbitrarily many successive downward forks yet downward depth at most one and upward depth zero.

## Application to the recurrent class

If the eventual matrix family in the recurrence reduction satisfies these exclusions, then all sufficiently late witnesses pass the tests. Any failure would have a bounded witness as just proved and some such witness would recur, contradicting the exclusions in the eventual family. The argument applies equally to the transpose. It needs no uniform choice of a decomposition on the eventual class.

In fact a more useful test keeps the fork obstruction **on the actual witnesses**. A hereditary restriction must also consider traces that create spurious forks. On the full witnesses, ranks can be separately bounded and checked after adding a fixed finite coloring of the columns and using the induced inclusion orders within each color. One can even alternate the colors with a fixed number of eliminations by [the partial equation theorem](../SeeseOrders/Reduction.md). Under nonuniversality any chosen information set still has unbounded principal width along a sequence of widths tending to infinity, by applying that theorem to each putative bounded-width subsequence. The induced survivors are available by unary marks. Thus an antichain ladder or one of the two fork patterns must persist whenever the test would otherwise apply. This does not prove that one can always reach the stated exclusions.
