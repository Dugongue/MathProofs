# Comparing two solvers on every answer contract

A world $x\in X$ may admit several answers. An observation protocol can be adaptive, and a single world may generate several legal transcripts. We assume at least one legal transcript for each world and finitely many leaves for each protocol. The set $C_\ell$ of worlds compatible with a leaf $\ell$ is its cell. Cells cover $X$ but may overlap. A protocol solves an answer contract when each nonempty cell has one answer accepted throughout it. Empty cells can be dropped. All systems below admit the zero-cost strategy with one cell. Assume $X$ nonempty.

Given systems $P,Q$ on the same worlds, write $P[b]$ for the protocols permitted at price at most $b$. The question is whether every contract solvable with $P[b]$ is solvable with $Q[c]$. This is an existence comparison under the stated observations. It assumes no effective recognition of the cells.

## The canonical task associated with a protocol

For a finite cover $\mathcal C$, let its task ask for any member of $\mathcal C$ containing the actual world. Say a cover refines another if each of its members is contained in some member of the other.

**Comparison theorem.** The following are equivalent.

1. Every answer contract solvable with $P[b]$ is solvable with $Q[c]$.
2. $Q[c]$ solves the cover task of every protocol in $P[b]$.
3. Each cover arising from $P[b]$ is refined by a cover arising from $Q[c]$.

*Proof.* The original protocol returns its own cell. A second protocol solves that task precisely when its leaves can be labeled by enclosing cells of the first. Transfer the first protocol's answers by those labels. $\square$

This is a complete test even for infinite output spaces. If every source protocol has at most $L$ leaves, at most $L$ answer symbols are needed to exhibit failure of comparison. In particular, the least universal simulation cost with integer prices is
$$
 \sup_{T\in P[b]} \min\{c: Q[c]\text{ solves the cover task of }T\},
$$
with an empty minimum interpreted as infinity. Composition of comparisons follows from transitivity of containment.

**Sharpness.** For $L\ge2$ take $X=\{1,\ldots,L\}$. Give the first system a single observation which can return any $i\ne x$, and the second no information. The first cover consists of $X\setminus\{i\}$. Its cover task separates the systems. Yet for every contract with fewer than $L$ output symbols, answers on two distinct cells must coincide. Their union is $X$, so the second system can return that answer unconditionally. For $L\ge3$, even all single-valued contracts together miss this separation. All pairs of worlds belong to some common cell, so every single-valued solvable task is constant.

## When does it suffice to compare one question at a time?

With deterministic questions, unrestricted reuse and additive worst-case prices, a multiplicative comparison at **all** budgets is equivalent to being able to compute every source readout with the corresponding scaled price. Necessity tests the readout itself. For sufficiency replace each question by the decision tree for its readout, which preserves the actual path and the price bound.

More generally, suppose every legal next reply depends only on the world and the question, and every succession of individually legal replies is legal. If every question can be simulated by returning some legal reply within the scaled price, substitution again works by induction. The same assumption on the simulating system permits reusing subprotocols after any previous transcript. Necessity again uses the one-question task.

This fails with a shared allowance of corrupted replies. Let one world bit be observed three times with at most one lie in total. Each individual question can be simulated without information, since either answer is individually legal. Majority recovers the world bit and cannot be simulated without information. The cover comparison still applies to the whole protocol.

## Exact addition for independent tasks

Take two finite observation games with finite histories and nonnegative prices. A state contains the entire local history, determines the available questions and replies, and has a nonempty set of compatible worlds. A terminal answer may be issued whenever the current set has a common answer. Assume finite horizon and feasibility at the initial states. In their product, worlds and compatible histories are independent, queries act on exactly one coordinate and both answers must be correct. Interleaving is unrestricted.

**Direct sum theorem.** The optimal worst-case cost in the product is the sum of the separate optimal costs.

*Proof.* Run the two optimal protocols successively for the upper bound. Write $D_i(h)$ for the remaining optimum in game $i$, allowing infinity. At any query of price $p$ in game $i$, there is a possible reply with
$$
 p+D_i(h')\ge D_i(h).
$$
Otherwise taking this query first would improve the optimum. At a solved state the inequality holds by nonnegativity. Thus the adversary can maintain total price already paid plus both remaining optima at least the initial sum. Both local states must be solved on termination, since a pair valid on a nonempty product is valid on each factor separately. Every such path is realizable by independence. This proves the lower bound. $\square$

In particular, for a fixed finite cover task, the least cost of realizing its $r$-fold independent product is exactly $r$ times the original least cost. This holds even for overlapping cells. The same statement with the same world repeated can fail, since one observation of that world may answer all copies.

## The smallest alphabet that separates two systems

For a source cover $\mathcal C$, color its members with $k$ colors and replace each nonempty color class by the union of its members. The smallest number of outputs witnessing failure of comparison is the minimum number of colors for which some source cover admits a coloring whose unions are refined by **no** target cover. Indeed, a separating contract colors the source leaves by their chosen answers. A target refinement of these unions would solve the same contract. Conversely the cover task for the unions separates. Repetitions of identical cells can be dropped, since one may always use the same correct answer for both.

If the target has no information, there is a second exact formula for a fixed source protocol. Write $T(x)$ for the leaves possible at $x$. The smallest separating alphabet has size
$$
 \kappa=\min\{|W|: W\subseteq X,\ \bigcap_{x\in W}T(x)=\varnothing\}.
$$
A nontrivial separating coloring has some world outside each color union. These selected worlds cannot all reach one leaf. Conversely, color each leaf by any selected world unable to reach it. No color union covers all worlds. The minimum, when finite, is attained by selecting at most one world per leaf.

For independent product protocols, $\kappa$ is the **minimum** of the individual values. For any family of product worlds the intersection of the reachable leaf sets is the product of the intersections for the projected families. One projection must already fail. A minimizing family in that factor lifts by fixing the other coordinates. Thus the number of outputs needed merely to detect an information advantage stays fixed under identical independent repetition, even though the price of reproducing all the information adds.
