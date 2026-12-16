# Paying for information after unlimited free observations

A device may take any **finite** number of free measurements and pay for some others. Every question returns one bit. The choice of the next measurement can use all earlier bits. Suppose each measurement and reply comes from a semialgebraic family with real parameters. Must we specify a limit on the number of free measurements in order to decide whether a paid budget suffices?

**Theorem.** For any nonnegative integer budget, the successful global designs form an effectively semialgebraic set, even without a free-query cap. One can decide whether any finite strategy exists, compute the minimum worst-case price when possible, and recover a finite strategy attaining that price with algebraic parameters. The number of free probes can depend on the chosen design.

The hypotheses are those of [adaptive real probes](../AdaptiveRealProbes/AdaptiveReal.md) with nonnegative integer prices by probe type. Require nonempty legal worlds. Each query domain depends on the design alone. Each query and answer validity predicate may also depend on the hidden world. Prices count all paid probes on a branch. This is a mathematical proof with an [implementation and tests](Source.md).

## A compact game

Fix an allowed design with legal worlds $S$. Record for each $x\in S$ the bit of every permitted query **and** the validity bit of every permitted reply. Take the closure $K$ of these records in the product of discrete two-point spaces. It is compact. A fixed finite tree succeeds on a clopen subset of $K$, since success uses only finitely many coordinates. It succeeds everywhere on $K$ precisely when it succeeds on the original records.

Let $\pi$ forget everything except the free-query bits. The following are equivalent.

1. A finite strategy succeeds at cost at most $b$.
2. For every $v\in K$ there exists a finite tree using only paid queries, of cost at most $b$, succeeding throughout $\pi^{-1}(\pi(v))$.

Indeed, fix the free bits in the original tree and prune free nodes. Conversely, for a particular paid tree $T$ let $F_T$ be its failure set in $K$. The image $\pi(F_T)$ is compact and therefore closed. Whenever $T$ works on the entire fiber of a free word, there is a basic neighborhood of that word disjoint from $\pi(F_T)$. Such a neighborhood tests only finitely many free bits. Cover the compact space $\pi(K)$ by finitely many of these neighborhoods. Read the union of the indicated free bits up front, then use the tree for any matching neighborhood. On unrealized prefixes one can reuse an arbitrary available reply. This proves the equivalence. It works for arbitrary sets of probes, replies and worlds. The discrete coordinates for reply validity matter even when no query distinguishes two limiting records.

## Elimination

Use [finite sign flags](../FiniteRealStrategies/README.md) for the world monomials in legality, all query predicates and all reply predicates. These finite lists encode all of $K$. Indeed, a limiting record can be lifted to an ultrafilter of legal worlds by taking the finite-coordinate neighborhoods as a filter base on their preimages. The flag construction applied to the ultrafilter gives every coordinate. Conversely every legal realizable flag matches any finite list of coordinates on some legal world. The same argument works with the one-dimensional germ shortcut.

For each legal flag $v$, restrict the possible flags $w$ to legal ones satisfying

$$
\forall q\in Q_0\quad B_q(w)=B_q(v).
$$

Here $Q_0$ denotes all allowed free questions. Write $H(w)$ for this restriction conjoined with the transcript of earlier paid queries on a branch. Recursively define $P_b(H)$ as a disjunction of two possibilities.

* Some permitted answer $a$ satisfies $\forall w\ (H(w)\Rightarrow G_a(w))$.
* Some permitted paid question $q$ of cost $c\le b$ satisfies both $P_{b-c}(H\land B_q)$ and $P_{b-c}(H\land\neg B_q)$.

A paid move strictly decreases the budget. Induction on the budget gives precisely the paid-tree predicate. Each witness to a paid query is shared across both branches, while the answers can be chosen separately. Query and reply types are finite disjunctions. Quantify over every legal $v$ outside this recursion. Together with allowed design and existence of a legal world this is a real closed field formula. Eliminate leaving the design variables free. Although two flags can encode the same record, the paid tree for either must work on the whole free fiber.

## Exact optimization and extraction

Replace zero prices by one and apply the [uncapped test](../FiniteRealStrategies/README.md) to decide existence of any finite tree. If it succeeds, try nonnegative paid budgets in increasing order. For the first successful $b$, use the following bounded synthesis problems for $n=0,1,2,4,\ldots$. Give free queries cost one, multiply all positive prices by $n+1$, and use cap $(n+1)b+n$. Every resulting strategy has original paid price at most $b$, since one further paid unit would exceed the cap. Conversely any finite successful tree fits once $n$ exceeds its maximum number of free queries on a branch. The [bounded solver](../AdaptiveRealProbes/AdaptiveReal.md) then supplies a tree. Its algebraic parameters may include a selected design. The scaled price alone is not the original price.

## Boundary examples

For hidden $x\in\mathbb R$, give every equality query $x=q$ price zero and every threshold $x\ge q$ price three. Determining $x\ge0$ costs exactly three. All ordinary worlds have distinct free words, yet after finitely many equalities the all-negative transcript retains points of both signs. In the compact game the all-zero free word has limiting records from both sides. Pricing that fiber is essential.

For hidden $x\in[0,1]$ and free thresholds, a real estimate within any fixed positive tolerance costs zero, with a finite tree depending on the tolerance. Exact recovery still fails. These two examples explain why both unlimited free price and actual finiteness must be modeled.

Elimination can be expensive even with one world variable. The result gives decidability and synthesis without an efficiency claim.
