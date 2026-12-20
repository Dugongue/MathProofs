# Internal Boolean generators under unrestricted wiring

Each terminal operation is a fixed Boolean support tensor $R\subseteq\{0,1\}^r$. An occurrence tests one tuple of wires. Conjunction, equality, constants, repeated wires and arbitrary placement are permitted. A closed program folds the terminal conjunction along a prefix of Boolean variables, E for OR over both values and U for AND over both values. There are no external moves during evaluation. The finite library is fixed for each restricted problem.

This is a version of the Boolean quantified constraint satisfaction setting. See [Hemaspaandra on bounded alternation](https://arxiv.org/abs/cs/0406006) and [Chen on collapsibility](https://arxiv.org/abs/cs/0607106). We give the proofs needed for the generator and graph tests, without claiming the underlying dichotomies as new.

## A one- or two-table test

For each tensor compute the subset of these four operations preserving its support coordinatewise:
$$
 \mathsf M=\wedge,\quad \mathsf J=\vee,\quad
 \mathsf T=\operatorname{majority},\quad
 \mathsf X(x,y,z)=x\oplus y\oplus z.
$$
Preservation means that applying the operation to any appropriate list of supported tuples produces a supported tuple. Constants and equality pass all four tests. Call the subset the preservation set.

**Theorem.** Either the whole library has a common preserving operation and every prefix is decidable in polynomial time, or one or two tables already suffice to express every fixed Boolean relation using conjunction, wiring and existential auxiliary bits. The latter case permits all the lower bounds in [the graph theorem](Graph.md). The test accounts for arbitrary compositions of the permitted kind.

In fact $\mathsf M,\mathsf J$ generate majority, and $\mathsf M,\mathsf X$ generate join by $\mathsf X(x,y,x\wedge y)$, with the dual rule for $\mathsf J,\mathsf X$. Consequently any table missing majority preserves at most one of the other three. If there is no common operation, choose such a table. Either its set is empty or a second table misses its one survivor. Conversely an empty intersection for a pair precludes a global survivor. The [Lean lemma](Checks.md) verifies this intersection argument. The bound two is sharp. The ternary support excluding only $111$ preserves just meet. The support excluding only $000$ preserves just join. For the first, join fails on $110,001$, majority on $110,101,011$, and parity on the three unit vectors. Complement gives the dual. The exact-one ternary support alone fails all four.

## Why a common operation gives a full upper bound

For meet, every preserved relation has a Horn definition. For a forbidden tuple let $S$ be its one coordinates. If no supported tuple contains those ones, forbid their conjunction. Otherwise intersect all supported tuples containing them. The result is supported, so it has a further one outside $S$. The implication from $S$ to that bit excludes the tuple. Take these clauses for all forbidden tuples. Costs are constant per table occurrence.

Consider just the universal histories with at most one zero over the entire play, including the all-one history. Copy the Horn constraints on each such path, substituting universal bits and identifying existential responses whenever their preceding universal histories coincide. There are polynomially many copies and Horn feasibility is polynomial by forward chaining. Any winning strategy passes. Conversely, for an arbitrary universal history take the meet of responses on the all-one path and the paths with one zero at each zero seen so far. Future single-zero paths coincide with the all-one path until their zero, so the response is causal. At the end the full tuple is the meet of satisfying tuples. This proves sufficiency. Complement bits for join.

For majority, every support is defined by its unary and binary projections, with the empty support separately false. Indeed if every pair of prescribed coordinates can be matched, inductively match any larger set by taking the majority of three tuples each missing at most one of three distinct designated coordinates in that set. Thus a 2-CNF suffices. Eliminate inside out. Universal elimination conjoins the two substitutions. Existential elimination keeps clauses without the bit and resolves all opposite occurrences, discarding tautologies. This is exact since conflicting requirements on the eliminated bit are the only obstruction. Deduplication bounds the number of clauses quadratically.

For parity, translating any nonempty support by one of its tuples gives a linear subspace over the two-element field. Solve by linear elimination, projecting existential variables and intersecting the two sections at universal variables. Row reduction bounds every intermediate system polynomially.

## Why failure supplies actual gadgets

A preserving Boolean operation of any positive arity must be idempotent because the two unary pins are available. Operations preserving every table are closed under composition, identification and permutation of arguments. If there is a nonprojection then one of the four operations above preserves every table, as follows.

A binary idempotent nonprojection is meet or join. Otherwise every binary minor is a projection, so a given preserving operation $f$ is self-dual by grouping the inputs into two parts. If every ternary minor is also a projection, call a coordinate set winning when $f$ takes value one on its indicator. In every partition into three parts exactly one part wins, allowing empty parts. Comparing with the partition merging two parts gives finite additivity on disjoint sets. Exactly one singleton wins and its membership determines the outcome, making $f$ a projection. Otherwise take a ternary self-dual idempotent nonprojection. Its three singleton outputs determine it. Weight zero gives majority, three gives parity, one gives a projection. For weight two, order the outputs as $110$. Then $g(x,y,z)$ equals $x$ when $x=y$ and $\neg z$ otherwise. The composite $g(x,y,g(x,y,z))$ is majority.

Thus in the failed case only projections preserve all tables. To define a nonempty target support with $t$ tuples, write its rows in a matrix. Introduce one bit $v_a$ for every column vector $a\in\{0,1\}^t$. Impose every library constraint on these bits whose columns satisfy it row by row, including the pins. Assignments are exactly the preserving $t$-ary operations, hence projections. Read out the variables indexed by the target matrix columns. Projections give precisely its rows. Identify equal columns or use equality. Inconsistent pins define the empty support. The definition has constant size for each fixed target such as a signed ternary clause. No search for an unspecified gadget remains.

## Optimal deletion in the table layer

For nonnegative independent table removal costs, the minimum cost restoring a common operation is the minimum over the four operations of the total cost of tables failing that test. Every successful deletion must remove all failures of some survivor, and doing so suffices. With shared resource labels or several alternative realizations use the minimal supporting sets and [the transversal rule](Removal.md) instead.
