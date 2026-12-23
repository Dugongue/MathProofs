# Realizing the test algebra on cycles

Let $A$ be any computably presented countable nontrivial Boolean algebra. We construct a set $U$ of integers at least 3 such that membership in unary is in logarithmic space and the ultimately periodic tests restricted to $U$, modulo finite differences, give $A$ with computable translations in both directions. Finite traces are effectively listable.

## Arithmetic representation

List the elements $a_0,a_1,\ldots$ allowing repetitions. A fixed machine prints in succession the complete tables of possible truth vectors on the first $k$ elements. A vector is possible if the meet of its signed literals is nonzero, with a positive bit indicating the element and a negative bit indicating its complement. The initial table admits the empty vector. Projections of later tables onto earlier positions are exact by distributivity. Write $k(n)$ for the last table completed after $n$ steps, using a sequential output convention with $k(n)\leq n$. This nondecreasing function is unbounded.

For $n\geq3$ take the band
$$
M_n=\prod_{1\leq j\leq n,\ j\text{ odd}}j,\qquad
t=M_n(2^n+c),\qquad 0\leq c<2^n .
$$
The bands are disjoint since $M_n$ is nondecreasing. Keep $t$ if its low $n$ bits, starting with the least significant, form a vector of table $k(n)$ followed by zeros. Since $M_n$ is odd, every bit vector occurs exactly once before filtering. Use capped arithmetic at $t+1$ to find the candidate band and check divisibility. As $n\leq\log_2 t$, simulating $n$ steps and storing the output uses logarithmic space.

For any eventual period $2^r d$ with $d$ odd and threshold $h$, take the bands from the first $n$ satisfying $n\geq r,d$, $2^n\geq h$ and $k(n)\geq r$. This cutoff can be found effectively. All lengths there are divisible by $d$. By the Chinese remainder theorem a test in the tail therefore depends only on the first $r$ bits. Map the test to the join of the signed meets accepted at table $r$. If this is zero only earlier bands contribute, and they can be fully searched. If nonzero the test succeeds in every later band by exact projection. The map preserves Boolean operations by passing to a common table. Bit $i$ represents $a_i$ modulo finite sets. This proves the representation and the finite extraction claim.

## From lengths to satisfiability

Use all finite linear forests (disjoint unions of paths, including isolated vertices) and the individual cycles of lengths in $U$. Every proper subgraph of a cycle is a linear forest. Degrees and component checks are in logarithmic space by [Reingold's theorem](https://doi.org/10.1145/1391289.1391291). Recovering a cycle length requires just a counter on an explicit graph input.

On a cycle, MSO₂ sentences give effectively ultimately periodic tests. Interpret the vertices as a finite linear order closed by an edge between the extremes and represent each edge by its cyclic tail. The [finite-word theorem](https://www.cmi.ac.in/~madhavan/courses/logic2008/thomas-mso-finite-words.pdf) gives a unary automaton, whose state sequence is ultimately periodic. Conversely MSO₁ suffices to test a single connected 2-regular graph and impose any periodic length test with finite exceptions. Ignore a chosen edge, order the path from an end by separation using vertex sets, and color successive positions cyclically. Fixed finite sizes can be tested directly.

Every downward closed subfamily of the forests has decidable monadic satisfiability. Lists of path lengths are well-quasi-ordered by Higman's lemma, and list embedding with componentwise length bounds implies subgraph containment. The upward complement in the forests therefore has a finite forbidden basis. Code each path by a block of positions, with separators between paths. The codes are regular, vertices and edges interpretable by positions and the forbidden tests expressible in first-order logic. Automaton emptiness gives a decider. This is nonuniform in the chosen subfamily.

Consequently the degree on a fixed computable subfamily is exactly the hit degree of its chosen cycle lengths under ultimately periodic tests. Add all forests to realize any unary selection while preserving its space bound. Apply [Theorem B](Finite.md) with finite extraction. The ambient satisfiability problem is decidable, since one can test nonemptiness of a trace by deciding finiteness and listing its elements when finite. ∎
