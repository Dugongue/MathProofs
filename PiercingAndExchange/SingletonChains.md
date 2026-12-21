# A population cutoff for EFX exchanges with bounded chains of envy

A local step in fair division may rearrange a few bundles while any number of agents hold single goods. Even a holder far from the changed bundles can object to a new pair of goods left by a deletion. We prove a finite cutoff for these tests. Neither the number of types of individual goods nor the number of different valuation rows is bounded.

The setting is motivated by the inside bundles, outside singletons and spare goods of [Cui, Wang and Wei, *The Exact Threshold for EFX with Monotone Valuations*](https://arxiv.org/abs/2612.20620), especially their seven-good lemma. That paper proves existence through four extra goods. This note concerns a local question for [additive EFX](https://www.proofatlas.ai/open-problems/). It does not assume that a general EFX solution preserves the old singleton utilities.

## The question

Let $S$ consist of $s$ goods. There are $t$ inside agents and a set $O$ of outside agents. Each $i\in O$ initially holds the single good $h_i$ outside $S$, all distinct. These and $S$ are all the goods. Each agent has a nonnegative additive valuation. Assume that for outside agents the values of the outside goods are distinct within each row. Require that each outside owner values her singleton at least as much as each good of $S$.

Draw $i\to j$ on $O$ when $i$ strictly prefers $h_j$ to $h_i$. Assume the graph is acyclic with at most $L$ **vertices** on a directed path. An outside allocation by successive favorite choices has the acyclicity property, since each preference points to an earlier choice. We do not assume any agreement between rankings.

A menu consists of $t$ nonempty disjoint bundles in $S$, possibly leaving spares. Reassign these bundles and **all** outside singletons bijectively among the agents. Require

* each original outside owner receives at least her old utility,
* every agent covers every individual good in $S$ with her assigned utility,
* every agent covers the remainder of every bundle after any one deletion, including a deletion of a good worth zero.

The last requirement is EFX. Let $b$ be an integer from zero through the number of spares. Ask if such a reassignment exists with at least $b$ outside goods **unenvied**, meaning every agent covers the value of each such good. The goods need not have their original owners. In a positive answer one can immediately append $b$ different spares to these $b$ singletons. The possible remainders of each new pair are covered by the two singleton tests. All recipients weakly gain, so every old test persists.

## Simultaneous reduction

**Theorem.** Let $N$ be the number of menu and $b$ pairs being tested, $R=tL$, and
$$
 C=(2^s(R+1)+N(R+s))\sum_{j=0}^{L}(R+1)^j.
$$
One can keep at most $C$ outside agents with their own goods, keeping all inside agents and $S$, and preserve the answers to **all** the tests. In fact the reduction below can be chosen so that every solution on the reduced instance lifts by giving the deleted agents their original singletons. For a cutoff on counterexamples to a disjunction of tests the witness selection for positive answers is unnecessary.

**Proof.** In any reassignment in any induced instance, at most $R$ outside agents can change goods. Indeed, for each changed outside agent taking another outside good, follow the arrow to its original owner. Each such owner must also change, and each vertex has at most one predecessor. The paths must end with agents receiving inside bundles, of whom there are at most $t$. Counting the final vertices as well gives the bound.

For every subset $D\subseteq S$ keep up to $R+1$ outside agents with $v_i(D)>v_i(h_i)$, keeping all when there are fewer. For every positive test choose one solution and also keep all changed outside agents and the original owners of $b$ witnessing unenvied goods. This costs at most $R+b$ per test.

For each retained owner $j$ keep up to $R+1$ of the agents pointing to $j$, again keeping all when there are fewer. Repeat for each newly added owner. Every newly reached vertex has a directed path to one of the initially kept agents, so after at most $L$ rounds this procedure stops. This proves the stated count.

Take any reduced solution. For each deletion remainder $D$ required by its menu, every outside agent originally objecting to $D$ would have to change if present. If we omitted even one such agent, at least $R+1$ such agents are present, impossible. For each currently unenvied $h_j$ the same reasoning applies to the agents pointing to $j$. Hence original singletons for the omitted agents pass all tests and preserve every currently unenvied outside good. Conversely, each chosen positive solution restricts to the retained instance, since only unchanged owners were removed in that solution and its designated witnesses remain. This proves the assertion. $\square$

## Deciding a universal local rule

Fix $s,t,L$. Fix the initial inside bundles and spares in $S$, impose the covering and EFX requirements on the initial state, and specify any finite list of acceptable tests. It is decidable whether **every** such initial state, with any finite number of outside agents, passes at least one test.

Indeed a failure restricts to a failure with at most $C$ outside agents by the theorem. The initial allocation still satisfies the conditions after these deletions. At bounded size enumerate the graphs and all signs of the finitely many linear comparisons defining the initial state and the tests, including every bijection and choice of unenvied goods. The graph condition and all answers are determined by the signs. Realizability of the signs with nonnegative valuations is rational linear feasibility. Strict inequalities can be scaled to margins at least one since the comparisons are homogeneous. Thus a failure, if present, also has an integral witness by clearing denominators. This is a mathematical decision procedure, with no claim that the bound is small.

In particular one may ask for a complete menu, or a menu with a spare and one unenvied outside good enabling growth of $S$. The cutoff applies to that disjunction even though the good to be brought into $S$ has no prescribed identity. Bounding the size of $S$ alone does not bound $L$ in this argument.
