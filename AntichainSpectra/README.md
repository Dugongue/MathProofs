# Query traces and the degrees of downward closed families

Which structural property lets a class of finite objects support every computably enumerable degree of satisfiability, even when recognizing its members is easy?

There are two separate requirements. The order must permit independent choices. The query language must be able to distinguish infinitely many groups of choices, with room inside each group for an arbitrarily late decision. The second requirement can be stated exactly using a Boolean algebra.

## The classification in brief

Let $X$ be a decidably presented countable poset and $Q_0,Q_1,\ldots$ uniformly decidable predicates on its elements. For a downward closed $K\subseteq X$, write
$$H(K)=\{i:K\cap Q_i\ne\varnothing\}.$$
Its spectrum as $K$ ranges over a specified collection is the set of Turing degrees of these hit problems. For computable $K$ the degrees are computably enumerable (c.e.). For graphs, a predicate asks whether a graph satisfies the given sentence. For words or ranked trees, it can instead ask whether a finite automaton accepts the object.

**Theorem 1 (transfer).** Suppose a class of ordered universes has the following properties.

1. On a well-quasi-ordered universe, hits are decidable after excluding the upward cones of any finite list of objects.
2. Every universe that is not well-quasi-ordered contains a computably indexed infinite antichain $a_t$ and a computable downset $B$ disjoint from it containing all its strict predecessors. Antichain membership and index recovery are computable. Hits on $B$ are decidable.
3. On this antichain the query traces $T_i=\{t:a_t\in Q_i\}$ form an effective Boolean algebra containing effective singletons. One can test finiteness and list finite traces, and effectively restrict a query to the antichain so that it misses $B$ without changing its trace. Modulo finite sets, there is a computable sequence of pairwise disjoint nonzero elements.

Then the spectrum on computable downsets is exactly
$$
\begin{cases}
\{\mathbf 0\} & X\text{ well-quasi-ordered},\\
\text{all c.e. degrees} & \text{otherwise}.
\end{cases}
$$

A well-quasi-order (wqo) has an increasing pair in every infinite sequence. Its upward closed sets have finite bases, so condition 1 proves the first case, even for arbitrary downsets. In the other case take $K=B\cup\{a_t:t\in S\}$. This is downward closed for every computable $S$. Hits on $K$ and hits on $S$ by the traces are Turing equivalent by the background decision and restriction operations. The [exact trace theorem](Boolean.md) proves the result and characterizes **every degree** on these choices when the last sentence of condition 3 is dropped. This necessity concerns the displayed family of choices, not other ways a larger universe might encode information.

### A practical test and a resource bound

A sufficient way to verify condition 3 is to compute an ultimately periodic description of each trace and realize every ultimately periodic test by a query missing the background. Disjoint infinite traces are then given by the integers congruent to $2^i$ modulo $2^{i+1}$. A slightly weaker variant needs only single residue tests for the following direct construction.

Assume membership in the background and antichain and recovery of $t$ use deterministic logarithmic space, with $t$ at most polynomial in object size. The entire dichotomy then holds on **logspace downsets** in the periodic setting. Here is a proof giving a particularly simple upper reduction.

Given a c.e. set $W$, activate every even row $n\geq2$ permanently and activate row $2x+3$ as soon as $x$ enters $W$. Include exactly the indices
$$t=s!+n!,\qquad 2\leq n<s,\quad n\text{ active by step }s.$$
Since $s!<t<(s+1)!$, both indices can be recovered by capped arithmetic. As $s!\geq2^{s-1}$, the bounded simulation uses logarithmic space.

Among these indices row $r$ is picked out by $t\equiv r!\pmod{(r+1)!}$. If $s<r$ the sum is too small. If $s=r$ it lies strictly between $r!$ and $(r+1)!$. If $s>r$ the larger factorial disappears and the smaller gives the target residue exactly for $n=r$. Thus $W$ many-one reduces to hits.

For the reverse direction test $B$ first. Compute the trace threshold $h$ and period $p$. For $m=\max(3,h,p)$ inspect $s<m$ directly. At later stages each row $n<m$ has constant truth determined by $n!\bmod p$ in the periodic tail. Each such accepting row contributes a constant yes or one query to $W$, since activation persists. All rows $n\geq m$ have residue zero, attained by an even row. This is a disjunction of finitely many nonadaptive queries and computable constants. Weaker tests with effectively eventually constant traces and decidable background have decidable hits on the same witnesses because the selected indices are unbounded.

The construction is uniform in a standard c.e. index. Deciding whether the resulting hit problem is computable is therefore exactly the [classical third-level complete index problem REC](https://hep.tsinghua.edu.cn/~liwj/lecture_06_04.pdf) on this sequence.

## Where it applies

| Universe and order | Queries | Structural reason for the large case |
|---|---|---|
| MSO₂-definable subgraph ideals | MSO₁ or MSO₂ | An arithmetic progression of cycles or double-ended forks |
| Regular languages closed under contiguous factors | Word automata or MSO | A repeated block with two incompatible ends |
| Well-founded injective word- or ranked-tree-automatic orders | All regular tests on names | A single iterated one-hole context |

[Graphs and words](Examples.md) verifies the hypotheses. [Automatic orders](Automatic.md) proves the one-hole pumping result. All three conclusions hold with logarithmic-space membership. For automatic orders the regular queries are on the given presentation, so changing the presentation can change what is observable.

## Why the trace condition matters

[The exact theorem](Boolean.md) shows that a nonzero c.e. degree occurs on a computable selection precisely when that degree computes a disjoint sequence in the trace algebra modulo finite sets. [Sparse cycles](Cycles.md) realizes every computably presented countable nontrivial Boolean algebra as such a quotient. In particular a logspace subgraph ideal with decidable monadic satisfiability can have a subclass spectrum containing the halting degree but omitting a nonzero c.e. degree below it. An infinite antichain alone cannot explain the phase transition.

These are written mathematical proofs. The cited structural and automata results are prior work. The claims here concern how their hypotheses combine with the degree classification. No claim of priority or full formal verification is made.

## Comparison with prior results

[Regular realizability](https://arxiv.org/abs/2311.15381) studies nonempty intersection with a fixed filter. The present hit problem has that form on the antichain, with a computable selection as filter. Theorem 2 asks which degrees can occur as this selection varies for one fixed family of tests. It uses the ability to extract finite traces. [Ramsey quantifiers for automatic structures](https://arxiv.org/abs/2205.09015) decide the existence of infinite cliques. Theorem 4 uses that decision and proves the regular one-context witness under order hypotheses. The sparse cycle application uses the [tree antichain avoidance theorem](https://ludovicpatey.com/media/research/cac-for-trees.pdf) through a Boolean algebra of finite splittings. These distinctions specify which results are taken as inputs and which implications are proved here.
